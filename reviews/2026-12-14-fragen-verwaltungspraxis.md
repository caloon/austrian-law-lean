# Review: Fragen zur Verwaltungspraxis (R3 Teil 3)

Stand 14. 12. 2026. Arbeit: Sonnet-Agent im eigenen Worktree, Review und Gate von mir. Inoffiziell, keine Rechtsauskunft.

## Was neu ist

Acht Alltagsfragen in drei Dateien (eine Datei hätte die Seitengrenze von 60 KB überschritten, deshalb nach AGENTS.md 3b geteilt): `Fragen/VerwaltungspraxisWohnung` (36 Monate Wohnzeit: Gesetz befreit in beiden Lesarten, Richtlinie nicht, `enger`; Besitzzeit der Erblasserin; Zeit vor dem Erwerb, Rz 6642 und 6644; ohne Aufgabe des Hauptwohnsitzes, Rz 6643), `Fragen/VerwaltungspraxisWertpapiere` (Teilverkauf von Alt- und Neubestand: das Gesetz regelt die Zuordnung nicht, die Richtlinie sagt FIFO oder dokumentierte Zuordnung, `ergaenzt`; dokumentierter Bestand), `Fragen/VerwaltungspraxisWegzug` (Raten bei Überführung an einen Verbundenen: `deckt`; innerhalb des Betriebes: die Richtlinie sagt nichts, `offen`). Jede Frage nennt zuerst, ob die Antwort auf dem Gesetz, auf einer Richtlinie (Auslegungsbehelf, bindet Gerichte nicht) oder auf beidem beruht; die Antworten kommen nur aus den vorhandenen Modulen, mit Beweis oder `decide`. Eingehängt in `AustrianLawLean.lean`, `site/module.md` und `FRAGEN_GRUPPE` in `site/build.py`.

## Prüfung

- Alle acht Fragen und Antworten gelesen (Wohnung vollständig, die übrigen gegen die Module R3 Teil 1 und 2): keine neue Rechtsaussage, die Vorbehalte (Lesart A oder B nicht entschieden, Frist als Eingabe, Dokumentation nicht geprüft) stehen in den Antworten.
- **Gate, alle Exitcode 0:** build `--wfail`, Quellen, Axiome, RIS-, Richtlinien-, Verweise- und HTTP-Tests, Snapshots, Links, Kernlogik, Seitengröße, Dot, Negativkontrollen (25).
- **Mutationstests:** vier des Agenten (alle abgelehnt), dazu einer von mir (Ergebnis der Lesart B bei der 36-Monate-Frage verändert: `decide` schlägt fehl).

## Offene Punkte

- **Lücke im Richtlinien-Gate:** `verify/richtlinien_gate.py` erkennt Fundstellen nur in der Schreibweise „EStR 2000 Rz …“, nicht in „EStR 2000 (Rz …, Fassung ab …)“ oder „EStR 2000, Rz 6639, 6642“ (so in den neuen Fragen). Die Randzahlen stehen alle im Register, aber die drei neuen Dateien stehen nicht in deren `dateien`-Listen. Issue-Kandidat: Muster erweitern und die Dateien eintragen.
- Antworten bei gemischtem Ergebnis beginnen mit „Nach dem Gesetz …“; `site/build.py` färbt sie neutral („offen“), ein Stilunterschied zu den übrigen Fragen-Seiten.

## CORRECTIONS.md-Kandidat

Keiner.
