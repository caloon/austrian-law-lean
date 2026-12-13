# Review: agy-PR #1006 (Richtlinien R1, Teil 2: Prüfwerkzeug und Gate)

Prüfer: Claude Sonnet 5.5, 13. 12. 2026. Geprüft wurde der PR nach dem Merge von `main` (`8a21869a`).

## Umfang

`tools/richtlinien.py` (Unterbefehl `pruefen`, `--uebernehmen`), `tools/richtlinien_findok.py`, neues `verify/richtlinien_gate.py` samt Ratchet `verify/richtlinien_bestand.json` (Bestand 6 in 4 Dateien), Anschluss in `verify/check_sources.sh`, `tools/zitate.py` (Abgleich gegen das Register), `verify/test_richtlinien.py` (25 Tests), zwei Negativkontrollen in `verify/check_negative.sh`, Regeltext in `AGENTS.md` und `PAKET.md`. Keine Änderung an `AustrianLawLean/**`, `site/`, `PLAN.md`, `CORRECTIONS.md`, `paper/`. Die `--xml`-Gegenprobe fehlt (im PR ausdrücklich offen gelassen); sie ist kein Gate-Bestandteil.

## Ergebnis

- **Mutationstests auf einer Kopie** (alle vom Gate abgelehnt, Basis grün): Datei in `dateien` existiert nicht; URL mit fremdem Host; `status = geaendert`; Pflichtfeld `hash` entfernt; neue Fundstelle „LStR 2002 Rz 1234“ in einer Lean-Datei ohne Registereintrag; Ratchet-Datei geleert (Altbestand wird sichtbar). Dazu die zwei neuen Negativkontrollen (Fundstelle ohne Register, Abrufdatum in der Zukunft).
- **Regeltext:** Richtlinien als Auslegungsbehelf ohne Bindungswirkung, Abrufdatum und Register, `pruefen` sparsam und nie im Gate. Keine internen Abläufe im öffentlichen Text.
- **Netz:** `pruefen` ruft nur Findok, nicht im Gate und nicht im CI. 40 Anfragen je Lauf, 3 Sekunden Pause. Im PR 2 Live-Anfragen als Probe.
- **Grenze:** Das Fundstellenmuster erkennt nur „<Kürzel> Rz <Nr>“; andere Schreibweisen („Rz … der EStR“) bleiben unsichtbar. Das prüft Teil 3 bei der Bestandsaufnahme.

## Issue-Kandidaten

Keine.

## CORRECTIONS.md-Kandidat

Keiner.
