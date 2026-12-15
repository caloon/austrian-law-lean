#!/usr/bin/env python3
"""Linkprüfung der gebauten Webseite (`web/dist`, Bau mit Astro): Jeder Link, jedes Bild, jedes Skript und jeder Stil einer
HTML-Seite, der auf die eigene Seite zeigt, muss ein Ziel haben.

    python3 verify/check_links.py VERZEICHNIS [--api-index TSV] [--basis /austrian-law-lean/]

Geprüft wird je HTML-Seite (ohne `docs/`, `leanviz/` und `_astro/`, die Astro und doc-gen4 selbst erzeugen):

* relative und wurzelrelative Ziele (`/austrian-law-lean/…`): die Datei gibt es (ein Verzeichnis mit `index.html`); ein
  wurzelrelatives Ziel außerhalb von `--basis` ist ein Fehler (GitHub Pages liefert die Seite unter dieser Basis aus);
* Anker (`seite.html#anker`, `#anker`): die Zielseite hat ein Element mit dieser `id` (oder `name`);
* Ziele in der API-Dokumentation (`docs/<Modul>.html#<Name>`): liegt `docs/` im Verzeichnis (Bau in CI), müssen Datei und
  Anker dort stehen; sonst müssen Modul und Deklaration im Index aus `verify/ApiIndex.lean` (`--api-index`) stehen;
* Ziele in der Deklarationskarte (`leanviz/…`): nur, wenn `leanviz/` im Verzeichnis liegt (sonst gezählt, nicht geprüft).

Links auf fremde Seiten (`https:`, `mailto:` usw.) werden nicht abgerufen. Lädt eine Seite selbst etwas von einem fremden
Server (Skript, Stil, Bild, Rahmen: `<script src>`, `<link href>`, `<img src>` …), ist das ein Fehler (AGENTS.md 3c: nichts von
fremden Servern; für `docs/` sorgt `docs_lokal` in `site/build.py`). Ausgang 0, wenn alles ein Ziel hat, sonst 1 mit
einer Liste. `verify/check_links.sh` baut die Seite und ruft dieses Skript auf.
"""
from __future__ import annotations

import argparse
import html
import posixpath
import re
import sys
from collections import defaultdict
from pathlib import Path
from urllib.parse import unquote, urlsplit

AUSGENOMMEN = ("docs", "leanviz", "_astro")
# Ziele in Attributen, die der Browser lädt oder ansteuert
ZIEL = re.compile(r"""<(a|link|script|img|source|iframe|area|video|audio|embed)\b[^>]*?\s(?:href|src)=(?:"([^"]*)"|'([^']*)')""", re.I)
# Seiten von doc-gen4, die kein Modul sind (ohne `docs/` im Verzeichnis gelten sie als vorhanden)
DOCGEN_SEITEN = {"docs/index.html"}
ANKER = re.compile(r"""\s(?:id|name)=(?:"([^"]*)"|'([^']*)')""")


def anker_von(datei: Path, cache: dict[Path, set[str]]) -> set[str]:
    if datei not in cache:
        text = datei.read_text(encoding="utf-8", errors="replace")
        cache[datei] = {html.unescape(a or b) for a, b in ANKER.findall(text)}
    return cache[datei]


def api_index_laden(tsv: Path) -> tuple[set[str], dict[str, str]]:
    """Module und Deklaration → Modul aus der Ausgabe von `verify/ApiIndex.lean`."""
    module: set[str] = set()
    dekl: dict[str, str] = {}
    for zeile in tsv.read_text(encoding="utf-8").splitlines():
        name, _, rest = zeile.partition("\t")
        modul, _, art = rest.partition("\t")
        if name and modul and art == "modul":
            module.add(name)
        elif name and modul:
            dekl[name] = modul
    return module, dekl


def pruefen(wurzel: Path, basis: str, api: tuple[set[str], dict[str, str]] | None) -> tuple[list[str], dict[str, int]]:
    fehler: list[str] = []
    zaehler: dict[str, int] = defaultdict(int)
    cache: dict[Path, set[str]] = {}
    hat_docs = (wurzel / "docs").is_dir()
    hat_leanviz = (wurzel / "leanviz").is_dir()
    seiten = [p for p in sorted(wurzel.rglob("*.html")) if p.relative_to(wurzel).parts[0] not in AUSGENOMMEN]
    for seite in seiten:
        rel = seite.relative_to(wurzel).as_posix()
        text = seite.read_text(encoding="utf-8", errors="replace")
        for tag, a, b in ZIEL.findall(text):
            roh = html.unescape(a or b).strip()
            if not roh:
                fehler.append(f"{rel}: leeres Linkziel")
                continue
            teile = urlsplit(roh)
            if teile.scheme or teile.netloc:
                if tag.lower() not in ("a", "area") and teile.scheme not in ("data",):
                    fehler.append(f"{rel}: <{tag.lower()}> lädt {roh} von einem fremden Server (AGENTS.md 3c)")
                zaehler["fremd"] += 1
                continue
            anker = unquote(teile.fragment)
            pfad = unquote(teile.path)
            if not pfad:  # Anker auf derselben Seite
                ziel_rel = rel
            elif pfad.startswith("/"):
                if not pfad.startswith(basis):
                    fehler.append(f"{rel}: {roh} liegt außerhalb von {basis}")
                    continue
                ziel_rel = posixpath.normpath(pfad[len(basis):] or ".")
            else:
                ziel_rel = posixpath.normpath(posixpath.join(posixpath.dirname(rel), pfad))
            if ziel_rel.startswith("../") or ziel_rel == "..":
                fehler.append(f"{rel}: {roh} zeigt aus der Seite hinaus")
                continue
            if pfad.endswith("/") or ziel_rel == ".":
                ziel_rel = posixpath.join(ziel_rel, "index.html") if ziel_rel != "." else "index.html"
            erster = ziel_rel.split("/", 1)[0]
            if erster == "docs" and not hat_docs:
                zaehler["docs (Index)"] += 1
                if api is None:
                    fehler.append(f"{rel}: {roh}: ohne docs/ und ohne --api-index nicht prüfbar")
                    continue
                module, dekl = api
                if ziel_rel in DOCGEN_SEITEN and not anker:
                    continue
                m = re.fullmatch(r"docs/(.+)\.html", ziel_rel)
                modul = m.group(1).replace("/", ".") if m else ""
                if modul not in module:
                    fehler.append(f"{rel}: {roh}: Modul {modul or ziel_rel} gibt es in der API nicht")
                elif anker and dekl.get(anker) != modul:
                    fehler.append(f"{rel}: {roh}: {anker} ist keine Deklaration des Moduls {modul}")
                continue
            if erster == "leanviz" and not hat_leanviz:
                zaehler["leanviz (nicht gebaut)"] += 1
                continue
            ziel = wurzel / ziel_rel
            if ziel.is_dir():
                ziel = ziel / "index.html"
            if not ziel.is_file():
                fehler.append(f"{rel}: {roh}: Ziel {ziel_rel} fehlt")
                continue
            zaehler["intern"] += 1
            if anker and ziel.suffix == ".html":
                zaehler["mit Anker"] += 1
                if anker not in anker_von(ziel, cache):
                    fehler.append(f"{rel}: {roh}: Anker #{anker} fehlt in {ziel.relative_to(wurzel).as_posix()}")
    zaehler["Seiten"] = len(seiten)
    return fehler, zaehler


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("verzeichnis", type=Path)
    p.add_argument("--api-index", type=Path, default=None)
    p.add_argument("--basis", default="/austrian-law-lean/")
    a = p.parse_args(argv)
    if not a.verzeichnis.is_dir() or not (a.verzeichnis / "index.html").is_file():
        print(f"FEHLER: {a.verzeichnis} ist keine gebaute Webseite (index.html fehlt)")
        return 2
    api = api_index_laden(a.api_index) if a.api_index else None
    fehler, z = pruefen(a.verzeichnis, a.basis, api)
    print(f"{z['Seiten']} Seiten geprüft: {z['intern']} Ziele auf der Seite (davon {z['mit Anker']} mit Anker), "
          f"{z['docs (Index)']} in die API (gegen den Index), {z['fremd']} fremde (nicht abgerufen), "
          f"{z['leanviz (nicht gebaut)']} in die Deklarationskarte (nicht gebaut).")
    if fehler:
        eindeutig = sorted(set(fehler))
        print(f"FEHLER: {len(eindeutig)} Linkziele fehlen:")
        for f in eindeutig[:200]:
            print("  " + f)
        if len(eindeutig) > 200:
            print(f"  … und {len(eindeutig) - 200} weitere")
        return 1
    print("OK: jedes Linkziel auf der Seite existiert")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
