#!/usr/bin/env python3
"""Gate für Issue #903: Dokumenttext (`formularText`) neuer Prüfungsseiten wird aus dem Lean-Wert erzeugt.

Für jede Seite in `site/pruefungen.json` wird geprüft:
* Neue Prüfungsseiten definieren `def formularText` mit mindestens einem Parameter (z. B.
  `def formularText (e : Entwurf) : String :=`) statt eines handgeschriebenen, parameterlosen
  Strings `def formularText : String :=`, damit Dokumenttext und geprüfter Lean-Wert nicht
  auseinanderlaufen können (Mutant V37).
* Bestehende Altfälle (`ALT_BESTAND`) sind geduldet, dürfen aber nicht wachsen; wird ein Altfall
  umgestellt, meldet das Gate, dass er aus `ALT_BESTAND` gestrichen werden kann.

Aufruf:
    python3 verify/pruefungen_formular_gate.py
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Bestehende Prüfungsseiten von vor #903 mit parameterlosem `def formularText : String :=`.
# Neue Seiten dürfen hier nicht eingetragen werden; umgestellte Seiten sind zu streichen.
ALT_BESTAND: frozenset[str] = frozenset({
    "AustrianLawLean/Pruefungen/Arbeitsvertragscheck.lean",
    "AustrianLawLean/Pruefungen/Mietvertragscheck.lean",
    "AustrianLawLean/Pruefungen/Rechnung.lean",
    "AustrianLawLean/Pruefungen/Vereinsstatuten.lean",
})

# `def formularText : String` ohne Parameter vor `:` (auch mit Zeilenumbruch)
PARAMETERLOS_RE = re.compile(r"(?m)^\s*(?:private\s+)?def\s+formularText\s*:\s*String\b")
# `def formularText (x : …)` mit mindestens einem Parameter
MIT_PARAM_RE = re.compile(r"(?m)^\s*(?:private\s+)?def\s+formularText\s+\S")


def pruefe_datei(pfad: Path) -> str:
    """Gibt `'mit_param'`, `'parameterlos'` oder `'fehlt'` zurück."""
    text = pfad.read_text(encoding="utf-8")
    if PARAMETERLOS_RE.search(text):
        return "parameterlos"
    if MIT_PARAM_RE.search(text):
        return "mit_param"
    return "fehlt"


def pruefen(wurzel: Path = ROOT, alt_bestand: frozenset[str] = ALT_BESTAND) -> tuple[list[str], list[str]]:
    """Liefert `(fehler, hinweise)` für alle Seiten in `site/pruefungen.json`."""
    cfg_pfad = wurzel / "site" / "pruefungen.json"
    seiten = json.loads(cfg_pfad.read_text(encoding="utf-8")).get("seiten", [])
    fehler: list[str] = []
    hinweise: list[str] = []
    gesehen: set[str] = set()
    for s in seiten:
        rel = s["datei"]
        gesehen.add(rel)
        pfad = wurzel / rel
        if not pfad.is_file():
            fehler.append(f"{rel}: Datei aus site/pruefungen.json fehlt")
            continue
        art = pruefe_datei(pfad)
        if art == "fehlt":
            fehler.append(f"{rel}: `def formularText` fehlt")
        elif art == "parameterlos":
            if rel not in alt_bestand:
                fehler.append(
                    f"{rel}: parameterloses `def formularText : String` ist für neue Prüfungsseiten nicht erlaubt "
                    "(Issue #903: `formularText` als Funktion aus dem Lean-Wert erzeugen)"
                )
        elif rel in alt_bestand:
            hinweise.append(f"{rel}: bereits auf parametrisiertes `formularText` umgestellt — aus ALT_BESTAND entfernen")
    for alt in sorted(alt_bestand - gesehen):
        hinweise.append(f"{alt}: steht in ALT_BESTAND, aber nicht in site/pruefungen.json")
    return fehler, hinweise


def main() -> int:
    fehler, hinweise = pruefen()
    for h in hinweise:
        print("HINWEIS:", h)
    for f in fehler:
        print("FEHLER:", f, file=sys.stderr)
    if fehler:
        return 1
    print(f"OK: formularText-Gate ({len(ALT_BESTAND)} Altfälle im Bestand)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
