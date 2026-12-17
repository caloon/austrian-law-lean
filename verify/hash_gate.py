#!/usr/bin/env python3
"""Offline-Gate für die Hashes des Normtextes in stand.json (Issue #912).

Wird von `verify/check_sources.sh` aufgerufen (ohne Netzzugriff). Eigener Aufruf aus dem Repo-Wurzelverzeichnis:

    python3 verify/hash_gate.py                  prüfen (Exit 1 bei Fehlern)
    python3 verify/hash_gate.py --aktualisieren  Ratchet-Bestand senken (nur Senken; nie Erhöhen)
    python3 verify/hash_gate.py --erzeugen       Ratchet-Datei einmalig anlegen (nur wenn sie fehlt)

Geprüft wird, ob jede Norm mit Hash das richtige Format hat (`hash` als `sha256:<64 Hex-Zeichen>`, `hash_art` eine bekannte
Art, `hash_stand` ein ISO-Datum nicht in der Zukunft; alle drei Felder gehören zusammen) und ob ein Vermerk `ohne_normtext` ein
ISO-Datum nicht in der Zukunft ist und nicht neben einem Hash steht.

Normen ohne Hash zählen getrennt (`gesamtfassung.hash_ausschluss`):
* nicht gezählt, weil es keinen Hash geben kann: Anlagen, Normen mit `gilt_ab` in der Zukunft oder seit höchstens
  `NACHFRIST_TAGE` Tagen (Zeit, den Hash nachzutragen, damit das Gate am Tag des Inkrafttretens nicht rot wird), außer Kraft
  getretene Normen und Normen, die die Gesamtfassung ohne Normtext führt (`ohne_normtext`, gesetzt nur von
  `ris.py stand --hash-nachtragen`, nachgeprüft von `--hash-pruefen`; außer bei einem Gesetzeskopf „§ 0“ verlangt das Gate
  dazu eine `notiz`, die den Grund nennt, etwa den Aufhebungsvermerk);
* `bekannt`: eine neuere Fassung ist bekannt, die gespeicherte NOR nicht sicher die geltende (eine offene Aktualisierung;
  ab ihrem Inkrafttreten zieht `ris.py stand --nachziehen` sie nach, Reihenfolge in AGENTS.md, „Rechtsstand“);
* `ohne_grund`: alle übrigen, also echte Lücken.
Die beiden gezählten Gruppen haben je einen Bestand in `verify/hash_bestand.json`, der nur sinken darf (Ratchet).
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
from gesamtfassung import BEKANNTE_HASH_ARTEN, HASH_RE, hash_ausschluss_art  # noqa: E402

BESTAND = ROOT / "verify" / "hash_bestand.json"
DATUM_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")


ZAEHLER = ("bekannt", "ohne_grund")
NACHFRIST_TAGE = 30


def _datum(s) -> datetime.date | None:
    if not isinstance(s, str) or not DATUM_RE.match(s):
        return None
    try:
        return datetime.date.fromisoformat(s)
    except ValueError:
        return None


def pruefe(normen: list[dict], heute: str) -> tuple[list[str], dict[str, int]]:
    """(Fehler, Zahl der Normen ohne Hash je gezählter Gruppe `bekannt` und `ohne_grund`)."""
    fehler: list[str] = []
    zahl = {k: 0 for k in ZAEHLER}
    for n in normen:
        wo = f"stand.json {n.get('kurz')} {n.get('art')} {n.get('nummer')}"
        felder = [k for k in ("hash", "hash_art", "hash_stand") if k in n]
        for feld in ("gilt_ab", "ausser_kraft"):
            if feld in n and _datum(n[feld]) is None:
                fehler.append(f"{wo}: {feld} {n[feld]!r} ist kein gültiges ISO-Datum")
        if "ohne_normtext" in n:
            ont = n["ohne_normtext"]
            if felder:
                fehler.append(f"{wo}: ohne_normtext und hash schließen sich aus")
            if _datum(ont) is None or ont > heute:
                fehler.append(f"{wo}: ohne_normtext {ont!r} ist kein ISO-Datum oder liegt in der Zukunft")
            if n.get("nummer") != "0" and not str(n.get("notiz") or "").strip():
                fehler.append(f"{wo}: ohne_normtext außerhalb eines Gesetzeskopfs § 0 braucht eine notiz mit dem Grund")
        if not felder:
            try:
                art = hash_ausschluss_art(n, heute)
            except (TypeError, KeyError):
                continue   # Formfehler sind oben gemeldet
            if art is None:
                ab = _datum(n.get("gilt_ab"))
                if ab is not None and (datetime.date.fromisoformat(heute) - ab).days <= NACHFRIST_TAGE:
                    continue   # gerade in Kraft getreten: Nachfrist für den Hash
                zahl["ohne_grund"] += 1
            elif art[0] == "bekannt":
                zahl["bekannt"] += 1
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
    return fehler, zahl


def _schreiben(zahl: dict[str, int]) -> None:
    BESTAND.write_text(json.dumps(zahl, indent=2) + "\n", encoding="utf-8")


def main(argv: list[str]) -> int:
    modus = argv[0] if argv else ""
    if modus not in ("", "--aktualisieren", "--erzeugen"):
        print(f"unbekannte Option {modus}; erlaubt: --aktualisieren, --erzeugen")
        return 2
    normen = stand_daten.laden(ROOT)["normen"]
    fehler, zahl = pruefe(normen, datetime.date.today().isoformat())
    if modus == "--erzeugen":
        if BESTAND.exists():
            print(f"{BESTAND.relative_to(ROOT)} gibt es schon; mit --aktualisieren senken")
            return 1
        _schreiben(zahl)
        print(f"{BESTAND.relative_to(ROOT)} angelegt: {zahl}")
        return 0
    if not BESTAND.exists():
        print(f"{BESTAND.relative_to(ROOT)} fehlt (einmalig: python3 verify/hash_gate.py --erzeugen)")
        return 1
    bestand = json.loads(BESTAND.read_text(encoding="utf-8"))
    if sorted(bestand) != sorted(ZAEHLER):
        print(f"{BESTAND.relative_to(ROOT)}: erwartet sind genau die Schlüssel {', '.join(ZAEHLER)}")
        return 1
    zu_hoch = [k for k in ZAEHLER if zahl[k] > bestand[k]]
    if modus == "--aktualisieren":
        if fehler or zu_hoch:
            print("Bestand wird nur gesenkt, nie erhöht; erst die Fehler beheben")
            return 1
        _schreiben(zahl)
        print(f"{BESTAND.relative_to(ROOT)} gesenkt: {bestand} -> {zahl}")
        return 0
    for f in fehler:
        print(f)
    hilfe = {"bekannt": "die neuere Fassung nachziehen (`python3 tools/ris.py stand --nachziehen`, dann `--hash-nachtragen`) und den Hash eintragen",
             "ohne_grund": "neue Normen mit `python3 tools/ris.py stand --hash-nachtragen --gesetz <KURZ>` mit Hash eintragen"}
    for k in zu_hoch:
        print(f"stand.json: {zahl[k]} Normen ohne Hash in der Gruppe {k}, erlaubt sind höchstens {bestand[k]} "
              f"({BESTAND.relative_to(ROOT)}); {hilfe[k]}")
    if zu_hoch:
        return 1
    if any(zahl[k] < bestand[k] for k in ZAEHLER):
        print(f"Bestand kann gesenkt werden: {bestand} -> {zahl}; `python3 verify/hash_gate.py --aktualisieren` und die Datei mitcommitten")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
