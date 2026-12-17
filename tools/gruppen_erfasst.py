#!/usr/bin/env python3
"""Welche Vorschriften die formal erfassten Gruppen kleiner Vorschriften im Modell haben (für Karte und Zahlen).

Eine Gruppe ist formal erfasst, wenn `tools/gruppen_formal.py` sie in `GRUPPEN` führt: Schema und Instanzen in
`AustrianLawLean/Gruppen/<Name>Daten.lean` (AGENTS.md 3.2). Jede Instanz ist eine Vorschrift (Rechtskreis, Gesetzesnummer) und
trägt die Dokumentnummern ihrer Dokumente im RIS: `nor`, weitere Felder `nor…` (etwa `norGrad`, `norKopf`), `bestimmungen` und
Nummern, die positional stehen (etwa `Nachtrag` bei den Kaufkraftzulagen). Gelesen wird darum **jede** Zeichenkette `"NOR…"` im Block
einer Instanz; ausgenommen sind nur die Dokumente der Rechtsgrundlagen (`Beleg.fassung "NOR…"`) und die Abbildungen der Münzen
(`abbildung := some "NOR…"`): beides sind Verweise auf Dokumente, die die Instanz nicht als ihre führt. Das ist robuster als eine Liste
der Felder: ein neues Feld mit einer Dokumentnummer zählt von selbst.
Dieses Werkzeug liest sie aus den erzeugten Dateien (offline, ohne RIS, ohne den Zwischenspeicher). Eine neue Gruppe kommt mit ihrem
Eintrag in `GRUPPEN` von selbst dazu; Gruppen, die nur Navigation sind (`site/gesetzesgruppen.json`), haben keine Datei und zählen nicht.

Den Rechtskreis einer Instanz liest man nicht aus der Datei, sondern aus der Regel der Gruppe auf `site/umfang.json`
(`tools/gesetzesgruppen.py`), weil dieselbe Gesetzesnummer in mehreren Rechtskreisen vorkommt. Eine Instanz, die dort nicht steht
(zum Beispiel nach dem Stichtag der Zählung), hat Rechtskreis `None` und zählt nicht.

    python3 tools/gruppen_erfasst.py      # je Gruppe: Instanzen und Dokumente

Nur Standardbibliothek.
"""
from __future__ import annotations

import json
import re
import sys
from dataclasses import dataclass
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gesetzesgruppen  # noqa: E402
import gruppen_formal  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent

_INSTANZ = re.compile(r"(?m)^  \{ ")              # eine Instanz beginnt mit „  { “ (Einrückung der erzeugten Listen)
_NUMMER = re.compile(r'\bgesetzesnummer\s*:=\s*"(\d+)"')
# Jede Dokumentnummer als Zeichenkette; Gruppe 1 hält, was davor steht, wenn es ein Verweis ist (zählt nicht).
# Landesrecht führt seine Dokumente als `LBG…`, `LNI…` usw. (zwei Großbuchstaben nach dem L, wie in `stand/`), Bundesrecht als `NOR…`.
_NOR = re.compile(r'(Beleg\.fassung\s+|\babbildung\s*:=\s*(?:some\s+)?)?"((?:NOR|L[A-Z]{2})\d+)"')
_GESETZESNUMMER_ZEILE = re.compile(r'\bgesetzesnummer\s*:=\s*"\d+"')


@dataclass(frozen=True)
class Instanz:
    gruppe: str                    # ID der Gruppe (`site/gesetzesgruppen.json`)
    kreis: str | None              # Rechtskreis, `None` wenn die Vorschrift nicht in `site/umfang.json` steht
    gesetzesnummer: str
    dokumente: frozenset[str]      # Dokumentnummern (`NOR…` im Bund, `LBG…` usw. im Land)


def lesen(text: str) -> list[tuple[str, frozenset[str]]]:
    """Die Instanzen einer erzeugten Datei `…Daten.lean`: je (Gesetzesnummer, Dokumentnummern). Blöcke ohne `gesetzesnummer` (etwa die
    Rechtsgrundlagen der Scheidemünzen) sind keine Instanzen."""
    aus = []
    for block in _INSTANZ.split(text)[1:]:
        m = _NUMMER.search(block)
        if not m:
            continue
        nors = {nor for verweis, nor in _NOR.findall(block) if not verweis}
        aus.append((m.group(1), frozenset(nors)))
    return aus


def dateien() -> dict[str, str]:
    """Gruppen-ID → Pfad der Daten (relativ zur Wurzel), aus `GRUPPEN` in `tools/gruppen_formal.py`."""
    return {gid: datei for gid, (datei, _) in gruppen_formal.GRUPPEN.items()}


def _kreise(gruppe: dict, umfang: list[dict]) -> dict[str, str | None]:
    """Gesetzesnummer → Rechtskreis der Einträge der Gruppe in `site/umfang.json` (`None`, wenn die Nummer in mehreren Rechtskreisen
    zur Gruppe passt: dann lässt sich der Rechtskreis nicht sagen)."""
    kreise: dict[str, str | None] = {}
    for e in umfang:
        if gesetzesgruppen.passt(gruppe["regel"], e):
            nr = e["gesetzesnummer"]
            kreise[nr] = e["kreis"] if kreise.get(nr, e["kreis"]) == e["kreis"] else None
    return kreise


def instanzen(root: Path = ROOT, umfang: list[dict] | None = None) -> list[Instanz]:
    """Alle Instanzen aller formal erfassten Gruppen, in der Reihenfolge der Dateien."""
    if umfang is None:
        umfang = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    gruppen = {g["id"]: g for g in gesetzesgruppen.laden(root)}
    aus: list[Instanz] = []
    for gid, datei in dateien().items():
        if gid not in gruppen:
            raise ValueError(f"Gruppe {gid} steht in tools/gruppen_formal.py, aber nicht in site/gesetzesgruppen.json")
        pfad = root / datei
        if not pfad.exists():
            raise ValueError(f"Gruppe {gid}: {datei} fehlt (python3 tools/gruppen_formal.py)")
        kreise = _kreise(gruppen[gid], umfang)
        text = pfad.read_text(encoding="utf-8")
        gelesen = lesen(text)
        erwartet = len(_GESETZESNUMMER_ZEILE.findall(text))
        if not gelesen or len(gelesen) != erwartet or not all(nors for _, nors in gelesen):
            raise ValueError(f"Gruppe {gid}: {datei} liefert {len(gelesen)} Instanzen (mit Dokumenten: {sum(bool(n) for _, n in gelesen)}), "
                             f"erwartet {erwartet} (Zeilen `gesetzesnummer :=`); hat sich das Format der erzeugten Datei geändert? "
                             f"(`_INSTANZ` und `_NOR` in tools/gruppen_erfasst.py)")
        for nr, nors in gelesen:
            aus.append(Instanz(gid, kreise.get(nr), nr, nors))
    return aus


def je_gesetz(liste: list[Instanz]) -> dict[tuple[str, str], tuple[str, frozenset[str]]]:
    """(Rechtskreis, Gesetzesnummer) → (Gruppe, Dokumentnummern); Instanzen ohne Rechtskreis fehlen. Dieselbe Vorschrift in zwei Gruppen
    (oder zweimal in einer) kann nicht sein, ein Gesetz gehört höchstens einer Gruppe an (`gesetzesgruppen.zuordnen`)."""
    aus: dict[tuple[str, str], tuple[str, frozenset[str]]] = {}
    for i in liste:
        if i.kreis is None:
            continue
        k = (i.kreis, i.gesetzesnummer)
        if k in aus:
            raise ValueError(f"{k} kommt in den Daten der Gruppen mehrfach vor ({aus[k][0]}, {i.gruppe})")
        aus[k] = (i.gruppe, i.dokumente)
    return aus


def main() -> int:
    liste = instanzen()
    for gid, datei in dateien().items():
        meine = [i for i in liste if i.gruppe == gid]
        print(f"{gid:28} {len(meine):4} Instanzen, {sum(len(i.dokumente) for i in meine):5} Dokumente "
              f"(ohne Rechtskreis: {sum(i.kreis is None for i in meine)})  {datei}")
    je_gesetz(liste)
    return 0


if __name__ == "__main__":
    sys.exit(main())
