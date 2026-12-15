#!/usr/bin/env python3
"""Gleichstand-Prüfung für den Umstieg auf Astro (konzepte/astro-umstieg.md, Abschnitt 5): vergleicht den Bau mit
`site/build.py` (ALT) und den Bau mit Astro (NEU) Seite für Seite.

    python3 verify/gleichstand.py ALT NEU [--basis /austrian-law-lean/] [--zeigen 20]

Verglichen werden:

* die Menge der Dateien (ohne `docs/`, `leanviz/` und die gebündelten Dateien unter `_astro/`),
* je HTML-Seite der sichtbare Text (ohne Skripte und Stile, Leerraum zusammengefasst) und der Seitentitel,
* je HTML-Seite die Ziele aller Links, Bilder, Skripte und Stile, aufgelöst zu Pfaden ab der Wurzel der Seite
  (ALT schreibt relative Links, NEU wurzelrelative mit `--basis`; aufgelöst sind beide gleich),
* je HTML-Seite die Anker (`id`), damit kein Sprungziel verloren geht.

Gewollte Abweichungen (ab U4) stehen einzeln mit Grund in `ERWARTET`; sie zählen nicht als Unterschied, werden aber gezählt
und ausgegeben.

Ausgang 0, wenn alles gleich ist, sonst 1 mit einer Liste der Unterschiede. Ändert keine Datei.
"""
from __future__ import annotations

import argparse
import posixpath
import re
import sys
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit

AUSGENOMMEN = ("docs/", "leanviz/", "_astro/")

# Gewollte Abweichungen zwischen ALT und NEU, je mit Grund (konzepte/astro-umstieg.md, ab Abschnitt 17).
ERWARTET = {
    # U4: Statt `seite.js` auf jeder Seite lädt NEU ein gebündeltes Grundmodul aus `_astro/` (web/src/scripts/grund.ts), das
    # Suche, Tabellen, Bildansicht und Rechner erst bei Bedarf nachlädt.
    "datei nur in ALT": {"seite.js"},
    "skript nur in ALT": {"seite.js"},
    "skript nur in NEU": {"_astro/"},  # Präfix: Dateinamen mit Hash
    # U4: Die Daten der Umfangskarte (karte.html) stehen in NEU nicht in der Seite, sondern als eigene Datei, die
    # web/src/scripts/umfangkarte.ts erst lädt, wenn die Karte sichtbar wird.
    # Gruppen kleiner Gesetze (tools/gesetzesgruppen.py): neue Seiten, die nur Astro baut (der alte Bau entfällt mit U6).
    "datei nur in NEU": {"umfang-karte.json", "gesetze/gruppen.html", "gesetze/gruppen/"},
    "anker nur in ALT": {"uk-daten"},  # das <script id="uk-daten"> mit den eingebetteten Daten
}


def erwartet(art: str, ziel: str) -> bool:
    return any(ziel == e or (e.endswith("/") and ziel.startswith(e)) for e in ERWARTET.get(art, ()))


class Leser(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.text: list[str] = []
        self.titel: list[str] = []
        self.ziele: list[tuple[str, str]] = []
        self.anker: list[str] = []
        self._still = 0
        self._im_titel = False

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if tag in ("script", "style"):
            self._still += 1
        if tag == "title":
            self._im_titel = True
        for name, wert in attrs:
            if name == "id" and wert is not None:
                self.anker.append(wert)
            if name in ("href", "src") and wert is not None:
                self.ziele.append((tag, wert))

    def handle_endtag(self, tag: str) -> None:
        if tag in ("script", "style") and self._still:
            self._still -= 1
        if tag == "title":
            self._im_titel = False

    def handle_data(self, data: str) -> None:
        if self._im_titel:
            self.titel.append(data)
        elif not self._still:
            self.text.append(data)


def dateien(wurzel: Path) -> set[str]:
    return {p.relative_to(wurzel).as_posix() for p in wurzel.rglob("*")
            if p.is_file() and not p.relative_to(wurzel).as_posix().startswith(AUSGENOMMEN)}


def aufloesen(seite: str, ziel: str, basis: str) -> str:
    """Ziel eines Links als Pfad ab der Wurzel der Seite; fremde Adressen und Anker bleiben, wie sie sind."""
    teile = urlsplit(ziel)
    if teile.scheme or teile.netloc or ziel.startswith(("#", "mailto:")):
        return ziel
    if teile.path.startswith("/"):
        pfad = teile.path[len(basis):] if teile.path.startswith(basis) else "!" + teile.path
    else:
        pfad = posixpath.normpath(posixpath.join(posixpath.dirname(seite), teile.path)) if teile.path else seite
    pfad = "" if pfad == "." else pfad
    return pfad + (f"#{teile.fragment}" if teile.fragment else "")


def lesen(wurzel: Path, seite: str, basis: str) -> tuple[str, str, list[str], list[str]]:
    leser = Leser()
    leser.feed((wurzel / seite).read_text(encoding="utf-8"))
    text = re.sub(r"\s+", " ", "".join(leser.text)).strip()
    titel = re.sub(r"\s+", " ", "".join(leser.titel)).strip()
    return titel, text, [(tag, aufloesen(seite, z, basis)) for tag, z in leser.ziele], leser.anker


def unterschied(a: str, b: str, umfeld: int = 60) -> str:
    i = next((k for k, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
    return f"ALT …{a[max(0, i - umfeld):i + umfeld]!r}… | NEU …{b[max(0, i - umfeld):i + umfeld]!r}…"


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("alt", type=Path)
    p.add_argument("neu", type=Path)
    p.add_argument("--basis", default="/austrian-law-lean/", help="`base` aus web/astro.config.mjs")
    p.add_argument("--zeigen", type=int, default=20, help="höchstens so viele Unterschiede je Art ausgeben")
    a = p.parse_args()

    alt, neu = dateien(a.alt), dateien(a.neu)
    gewollt: dict[str, int] = {}

    def zaehlen(art: str) -> bool:
        gewollt[art] = gewollt.get(art, 0) + 1
        return True

    nur_alt = sorted(d for d in alt - neu if not (erwartet("datei nur in ALT", d) and zaehlen("datei nur in ALT")))
    nur_neu = sorted(d for d in neu - alt if not (erwartet("datei nur in NEU", d) and zaehlen("datei nur in NEU")))
    befunde: dict[str, list[str]] = {"nur in ALT": nur_alt, "nur in NEU": nur_neu,
                                     "Titel": [], "Text": [], "Links": [], "Anker": []}
    gleich = 0
    for seite in sorted(alt & neu):
        if not seite.endswith(".html"):
            if (a.alt / seite).read_bytes() != (a.neu / seite).read_bytes():
                befunde["Text"].append(f"{seite}: Datei unterschiedlich")
            continue
        t_alt, x_alt, z_alt, i_alt = lesen(a.alt, seite, "")
        t_neu, x_neu, z_neu, i_neu = lesen(a.neu, seite, a.basis)
        l_alt = [f"{t}:{z}" for t, z in z_alt if not (t == "script" and erwartet("skript nur in ALT", z) and zaehlen("skript nur in ALT"))]
        l_neu = [f"{t}:{z}" for t, z in z_neu if not (t == "script" and erwartet("skript nur in NEU", z) and zaehlen("skript nur in NEU"))]
        ok = True
        if t_alt != t_neu:
            befunde["Titel"].append(f"{seite}: {t_alt!r} | {t_neu!r}")
            ok = False
        if x_alt != x_neu:
            befunde["Text"].append(f"{seite}: {unterschied(x_alt, x_neu)}")
            ok = False
        if l_alt != l_neu:
            fehlt, neu_da = sorted(set(l_alt) - set(l_neu)), sorted(set(l_neu) - set(l_alt))
            befunde["Links"].append(f"{seite}: nur ALT {fehlt[:3]}, nur NEU {neu_da[:3]}"
                                    + (" (nur Reihenfolge)" if not fehlt and not neu_da else ""))
            ok = False
        i_alt = [i for i in i_alt if not (erwartet("anker nur in ALT", i) and zaehlen("anker nur in ALT"))]
        if i_alt != i_neu:
            befunde["Anker"].append(f"{seite}: nur ALT {sorted(set(i_alt) - set(i_neu))[:3]}, "
                                    f"nur NEU {sorted(set(i_neu) - set(i_alt))[:3]}")
            ok = False
        gleich += ok
    seiten = sum(1 for s in alt & neu if s.endswith(".html"))
    print(f"Gleichstand: {gleich} von {seiten} gemeinsamen Seiten gleich; "
          f"{len(befunde['nur in ALT'])} Dateien nur in ALT, {len(befunde['nur in NEU'])} nur in NEU.")
    if gewollt:
        print("Gewollte Abweichungen (ERWARTET): " + ", ".join(f"{art} {n}" for art, n in sorted(gewollt.items())))
    fehler = False
    for art, liste in befunde.items():
        if liste:
            fehler = True
            print(f"\n{art}: {len(liste)}")
            for zeile in liste[:a.zeigen]:
                print("  " + zeile)
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
