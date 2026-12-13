# Review: agy-PR #1005 (Richtlinien R1, Teil 1)

Prüfer: Claude Sonnet 5.5, 13. 12. 2026. Geprüft wurde der PR gegen `main` (`0451bf47`).

## Umfang

Nur die beauftragten Dateien: `.gitignore` (Cache-Ordner), `quellen/richtlinien/` (Gruppen und vier Registereinträge), `tools/richtlinien.py`, `tools/richtlinien_findok.py`, `verify/test_richtlinien.py` samt Fixtures. Keine Änderung an Gate, AGENTS.md, `site/` oder Lean-Modulen.

## Ergebnis

- **Findok-Abruf unabhängig wiederholt:** Für alle vier Randzahlen (EStR 2000 Rz 6103e, 6639, 6644, 2518b) liefert das Werkzeug mit derselben Fassung (Nr. 24, gültig ab 21. 4. 2026, GZ 2026-0.265.879) denselben Hash `rz-text-v1` wie im Register. Der gespeicherte Wortlaut ist vollständig.
- **Dateibezüge:** Die genannten Lean-Dateien (Wertpapiere, GeerbteWohnung, WegzugBetrieb) gibt es.
- **Höflichkeit:** feste Kennung ohne persönliche Angaben, 3 Sekunden Pause, Obergrenze 40 Anfragen je Lauf, Tagescache, nur Standardbibliothek. Der Cache-Ordner steht in `.gitignore`.
- **Lizenz:** CC0 1.0 laut data.gv.at, Namensnennung „Quelle: Bundesministerium für Finanzen, Findok“ steht in jeder Ausgabe.
- **Tests:** 14 Offline-Tests grün, keine Netzzugriffe.
- **Gate (Teile ohne Lean-Änderung):** Quellen, RIS-Tests, Schnappschüsse, Verweise, Kernlogik (Bestand 1457) grün.

## Offen für Teil 2

Unterbefehl „pruefen“, XML-Weg, Anschluss an `check_sources.sh` samt Ratchet, AGENTS-Text.

## Issue-Kandidaten

Keine.

## CORRECTIONS.md-Kandidat

Keiner.
