# Review: agy-PR #1012 (Richtlinien R1 Teil 3, Bestandsaufnahme)

Stand 14. 12. 2026. Bezieht sich auf `konzepte/bmf-richtlinien.md`, Abschnitt R1. Inoffiziell, keine Rechtsauskunft.

## Was der PR tut

- Das Register `quellen/richtlinien/bmf-findok.json` wächst von 4 auf 18 Einträge (EStR 2000, InvFR 2018, LStR 2002, PV-Erlass, UmgrStR 2002), alle Stellen, die Lean-Dateien bisher zitieren.
- `tools/richtlinien_findok.py`: HTML-Tags im Dokumenttitel werden entfernt.
- `verify/richtlinien_gate.py`: PV-Erlass als bekanntes Kürzel, Alias-Tabelle für Kurz- und Langformen, auch die umgekehrte Schreibweise „Rz N der/des Kürzel“.
- `verify/richtlinien_bestand.json`: Ratchet von 6 auf 0 (alle bisherigen Fundstellen sind registriert).
- 27 Tests (vorher 25). Keine Änderung an Lean, `site/`, `AGENTS.md`.

## Prüfung

- **Hashes:** alle 18 Einträge unabhängig mit `tools/richtlinien.py rz` neu berechnet: 18 von 18 gleich.
- **Gate:** build 0, Quellen 0 (Richtlinien: 18 Einträge, 0 ungeregistrierte Fundstellen), Axiome 0, RIS-Tests 0, Richtlinien-Tests 0, Snapshots 0, Links 0, Kernlogik 0, Seitengröße 0, Dot 0, Negativkontrollen 0 (24).
- **Mutationstests auf einer Kopie, alle vom Gate abgelehnt:** erfundene Fundstelle `EStR Rz 9999` in einer Lean-Datei; umgekehrte Schreibweise „Rz 9998 der EStR 2000“ ohne Registereintrag; alle EStR-Einträge aus dem Register entfernt (7 ungeregistrierte Fundstellen); Abrufdatum in der Zukunft. Eine veränderte Hash-Ziffer bleibt im Offline-Gate erlaubt, weil das Gate nur das Format prüft; der Inhalt wird von Hand mit `pruefen` gegen Findok geprüft (so gewollt).

## Abweichungen, die der PR dokumentiert und die ich bestätige

- EStR Rz 6225a ist in Fassung 24 zu Rz 6225b geworden; `Wertpapiere.lean` zitiert noch die alte Nummer.
- Leerzeichen vor „)“ im Zitat in `GeerbteWohnung.lean`.
- Der Hinweis „Rz 6620 nicht lesbar“ in `Unentgeltlich.lean` ist überholt.
- AL-1000 hat keine Randzahlen: Lücke im Werkzeug, Thema für R4.

## Issue-Kandidaten

- Zitat `EStR Rz 6225a` in `Wertpapiere.lean` auf `6225b` ändern (kommt mit R3).
- Überholten Hinweis in `Unentgeltlich.lean` streichen.
- R4: Werkzeug für Richtlinien ohne Randzahlen (AL-1000).

## CORRECTIONS.md-Kandidat

Keiner.
