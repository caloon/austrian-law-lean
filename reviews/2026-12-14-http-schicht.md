# Review: agy-PR #1014 (gemeinsame höfliche HTTP-Schicht für RIS und Findok)

Stand 14. 12. 2026. Auftrag: Haralds Wunsch nach einer Pause von 1 Sekunde, Backoff bei Fehlerantworten und gemeinsamer Logik für beide Abfragen. Inoffiziell, keine Rechtsauskunft.

## Was der PR tut

- Neu `tools/hoeflich.py` (nur Standardbibliothek): fester User-Agent, sequenziell (Sperre), Mindestpause je Host (Standard 1,0 s), Obergrenze und Zähler, Timeout 30 s; Backoff bei 429, 500, 502, 503, 504 und Netzfehlern (bis zu 4 Wiederholungen, ab 3 s verdoppelt bis 60 s, kleiner Zufallsanteil); `Retry-After` (Sekunden oder Datum) hat Vorrang und wird nie unterschritten; nach einem Backoff mindestens 3 s Pause, bis 20 Anfragen in Folge fehlerfrei waren; keine Wiederholung bei anderen 4xx.
- `tools/ris.py`, `tools/richtlinien_findok.py`, `tools/gesamtfassung.py`, `tools/verweise.py` nutzen die Schicht (Standardpause jetzt 1 s statt 3 s; `--pause` und `--max-abfragen` bleiben); in `gesamtfassung.laden` keine zweite Wiederholungsschleife mehr.
- `verify/test_hoeflich.py`: 15 Offline-Tests (lokaler Server auf 127.0.0.1, deterministischer Backoff). In AGENTS.md und `lean.yml` als Prüfung eingetragen.

## Prüfung

- Code vollständig gelesen. Fehlerwege der Aufrufer geprüft: `AbrufFehler` und `AbfragelimitFehler` sind `RuntimeError`; der Findok-Adapter fängt `RuntimeError` an den Stellen, an denen vorher `URLError` gefangen wurde, ein Netzfehler macht den Lauf also nicht zum Absturz, sondern die Stelle zu „unlesbar“. Ein echter Abruf über die neue Schicht (RIS, ErdgasAbgG § 2) funktioniert.
- **Gate, alle Exitcode 0:** build `--wfail`, Quellen, Axiome, RIS-, Richtlinien-, Verweise- und HTTP-Tests, Snapshots, Links, Kernlogik, Seitengröße, Dot, Negativkontrollen.
- **Mutationstests auf Kopien, alle von den Tests abgelehnt:** Mindestpause nach Backoff auf 0; 404 als wiederholbar; `Retry-After` ignoriert; Erholung schon nach einer fehlerfreien Anfrage.

## Offene Punkte

- Der Backoff ist nur mit lokalem Server getestet, nicht gegen echte 429-Antworten des RIS oder der Findok (die es bisher nicht gab; im Gesamtlauf keine Fehlerantwort bei 580 Abfragen).
- Die Regel „1 Sekunde Pause, Backoff, Obergrenze“ steht im Code und in den Tests, nicht als Absatz in AGENTS.md 3.3. Optional ergänzen.

## Issue-Kandidaten, CORRECTIONS.md-Kandidat

Keine.
