#!/usr/bin/env python3
"""Offline-Gate für die Hashes des Normtextes in stand.json (Issue #912).

Wird von `verify/check_sources.sh` aufgerufen (ohne Netzzugriff). Eigener Aufruf aus dem Repo-Wurzelverzeichnis:

    python3 verify/hash_gate.py                  prüfen (Exit 1 bei Fehlern)
    python3 verify/hash_gate.py --aktualisieren  Ratchet-Bestand senken (nur Senken; nie Erhöhen)
    python3 verify/hash_gate.py --erzeugen       Ratchet-Datei einmalig anlegen (nur wenn sie fehlt)

Geprüft wird, ob jede Norm mit Hash das richtige Format hat (`hash` als `sha256:<64 Hex-Zeichen>`, `hash_art` eine bekannte
Art, `hash_stand` ein ISO-Datum nicht in der Zukunft; alle drei Felder gehören zusammen) und ob die Zahl der Normen ohne Hash
den Bestand in `verify/hash_bestand.json` nicht übersteigt. Ob der Hash zum heutigen RIS-Text passt, prüft nur von Hand
`python3 tools/ris.py stand --hash-pruefen` (braucht das Netz und gehört nie ins Gate).
"""

from __future__ import annotations

import datetime
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402
sys.path.insert(0, str(ROOT / "tools"))
from gesamtfassung import BEKANNTE_HASH_ARTEN, HASH_RE  # noqa: E402

BESTAND = ROOT / "verify" / "hash_bestand.json"
DATUM_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")


def pruefe(normen: list[dict], heute: str) -> tuple[list[str], int]:
    """(Fehler, Zahl der Normen ohne Hash)."""
    fehler: list[str] = []
    ohne = 0
    for n in normen:
        wo = f"stand.json {n.get('kurz')} {n.get('art')} {n.get('nummer')}"
        felder = [k for k in ("hash", "hash_art", "hash_stand") if k in n]
        if not felder:
            ohne += 1
            continue
        if len(felder) != 3:
            fehler.append(f"{wo}: hash, hash_art und hash_stand gehören zusammen (vorhanden: {', '.join(felder)})")
            continue
        if not isinstance(n["hash"], str) or not HASH_RE.match(n["hash"]):
            fehler.append(f"{wo}: hash hat nicht das Format 'sha256:<64 Hex-Zeichen>'")
        if n["hash_art"] not in BEKANNTE_HASH_ARTEN:
            fehler.append(f"{wo}: unbekannte hash_art {n['hash_art']!r} (bekannt: {', '.join(sorted(BEKANNTE_HASH_ARTEN))})")
        st = n["hash_stand"]
        if not isinstance(st, str) or not DATUM_RE.match(st) or st > heute:
            fehler.append(f"{wo}: hash_stand {st!r} ist kein ISO-Datum oder liegt in der Zukunft")
    return fehler, ohne


def main(argv: list[str]) -> int:
    modus = argv[0] if argv else ""
    if modus not in ("", "--aktualisieren", "--erzeugen"):
        print(f"unbekannte Option {modus}; erlaubt: --aktualisieren, --erzeugen")
        return 2
    normen = stand_daten.laden(ROOT)["normen"]
    fehler, ohne = pruefe(normen, datetime.date.today().isoformat())
    if modus == "--erzeugen":
        if BESTAND.exists():
            print(f"{BESTAND.relative_to(ROOT)} gibt es schon; mit --aktualisieren senken")
            return 1
        BESTAND.write_text(json.dumps({"normen_ohne_hash": ohne}, indent=2) + "\n", encoding="utf-8")
        print(f"{BESTAND.relative_to(ROOT)} angelegt: {ohne} Normen ohne Hash")
        return 0
    if not BESTAND.exists():
        print(f"{BESTAND.relative_to(ROOT)} fehlt (einmalig: python3 verify/hash_gate.py --erzeugen)")
        return 1
    bestand = json.loads(BESTAND.read_text(encoding="utf-8"))["normen_ohne_hash"]
    if modus == "--aktualisieren":
        if fehler or ohne > bestand:
            print("Bestand wird nur gesenkt, nie erhöht; erst die Fehler beheben")
            return 1
        BESTAND.write_text(json.dumps({"normen_ohne_hash": ohne}, indent=2) + "\n", encoding="utf-8")
        print(f"{BESTAND.relative_to(ROOT)} gesenkt: {bestand} -> {ohne}")
        return 0
    for f in fehler:
        print(f)
    if ohne > bestand:
        print(f"stand.json: {ohne} Normen ohne Hash, erlaubt sind höchstens {bestand} ({BESTAND.relative_to(ROOT)}); "
              f"neue Normen mit `python3 tools/ris.py stand --hash-nachtragen --gesetz <KURZ>` mit Hash eintragen")
        return 1
    if ohne < bestand:
        print(f"Bestand kann gesenkt werden: {bestand} -> {ohne}; `python3 verify/hash_gate.py --aktualisieren` und die Datei mitcommitten")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
