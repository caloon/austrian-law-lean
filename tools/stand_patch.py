#!/usr/bin/env python3
"""Ändert Einträge im Rechtsstand (`stand/`, je Gesetz eine Datei) gezielt, auch wenn mehrere Agenten gleichzeitig arbeiten.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/stand_patch.py patch.json

`patch.json` ist eine Liste von Änderungen. Jede Änderung ist eine der beiden Formen:

    {"dokumentnummer": "NOR40258537",                 # Norm, wie sie in stand/ steht
     "setzen": {"befristet": "2028-12-31", "notiz": "…"},   # Felder überschreiben (optional)
     "bekannt_dazu": ["NOR40280838"],                   # bekannte weitere Fassungen (optional)
     "dateien_dazu": ["AustrianLawLean/…lean"]}         # optional

    {"judikatur": {"norm": "UStG 1994 §12", "gericht": "Vwgh"},
     "gesichtet_dazu": ["JWR_2023150056_20260902L01@2026-12-07"]}   # Schlüssel aus der Ausgabe von ris.py stand

Der Stand wird unter einer Sperre auf dem Verzeichnis `stand/` gelesen und geschrieben (flock); geschrieben werden nur
geänderte Dateien, im Format `json.dumps(…, ensure_ascii=False, indent=2)` mit Zeilenende (`tools/stand_daten.py`). Eine Änderung, die ihr Ziel nicht findet, bricht ab (nichts wird
geschrieben).
"""

from __future__ import annotations

import fcntl
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402


def anwenden(s: dict, patch: list[dict]) -> int:
    n_geaendert = 0
    for p in patch:
        if "dokumentnummer" in p:
            ziele = [n for n in s["normen"] if n.get("dokumentnummer") == p["dokumentnummer"]]
            if len(ziele) != 1:
                raise SystemExit(f"Norm {p['dokumentnummer']}: {len(ziele)} Treffer in stand/ (erwartet 1)")
            z = ziele[0]
            z.update(p.get("setzen", {}))
            if p.get("bekannt_dazu"):
                z["bekannt"] = sorted(set(z.get("bekannt", [])) | set(p["bekannt_dazu"]))
            if p.get("dateien_dazu"):
                z["dateien"] = sorted(set(z.get("dateien", [])) | set(p["dateien_dazu"]))
        elif "judikatur" in p:
            j = p["judikatur"]
            ziele = [x for x in s["judikatur"] if x["norm"] == j["norm"] and x["gericht"] == j["gericht"]]
            if len(ziele) != 1:
                raise SystemExit(f"Judikatur {j}: {len(ziele)} Treffer in stand/ (erwartet 1)")
            z = ziele[0]
            z["gesichtet"] = sorted(set(z.get("gesichtet", [])) | set(p.get("gesichtet_dazu", [])))
            if p.get("dateien_dazu"):
                z["dateien"] = sorted(set(z.get("dateien", [])) | set(p["dateien_dazu"]))
        else:
            raise SystemExit(f"Änderung ohne dokumentnummer oder judikatur: {p}")
        n_geaendert += 1
    return n_geaendert


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print(__doc__)
        return 2
    patch = json.loads(Path(argv[1]).read_text(encoding="utf-8"))
    import os
    fd = os.open(ROOT / stand_daten.VERZEICHNIS, os.O_RDONLY)
    try:
        fcntl.flock(fd, fcntl.LOCK_EX)
        s = stand_daten.laden(ROOT)
        n = anwenden(s, patch)
        geschrieben = stand_daten.speichern(s, ROOT)
    finally:
        os.close(fd)
    print(f"{n} Änderungen in stand/ ({len(geschrieben)} Dateien geschrieben)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
