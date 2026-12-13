# Review: Richtlinien R3 Teil 1 (Lean-Ebene `Grundlagen/Richtlinie.lean`, Anwendung auf `EStG/GeerbteWohnung.lean`)

Stand 14. 12. 2026. Bezieht sich auf `konzepte/bmf-richtlinien.md`, Abschnitt 5d. Arbeit: Sonnet-Agent im eigenen Worktree, Review und Gate von mir. Inoffiziell, keine Rechtsauskunft.

## Was neu ist

- `AustrianLawLean/Grundlagen/Richtlinie.lean`: `Stelle` (Register-Id, Richtlinie, Rz, Fassung, Abrufdatum), `Verhaeltnis` (deckt, ergaenzt, enger, weiter, weichtAb, offen), `Beurteilung α` (`nachGesetz`, `nachRichtlinie : Option α`, `verhaeltnis`). Das Verhältnis wird aus einer Wirkungsordnung berechnet (`Beurteilung.aus`), nicht von Hand gesetzt. Ohne Regelung der Richtlinie ist es `offen`, nie `deckt`. Sätze: `aus_ohne_regelung`, `aus_ohne_regelung_nicht_deckt`, `aus_deckt_iff`, `aus_enger_iff`, `aus_weiter_iff`, `aus_nicht_weiter_iff`, `stelle_einordnung`, `stelle_ohne_rang`, `stelle_bindet_nicht`. Kein `sorry`, kein Axiom.
- `EStG/GeerbteWohnung.lean`: `nachRichtlinie` (EStR 2000 Rz 6639, 6642, 6644; Fassung 24 ab 21. 4. 2026), `beurteileMitPraxis`, `folgtLesart`, Sätze `richtlinie_nicht_weiter_als_lesart_b` (die Richtlinie befreit nie mehr als Lesart B), `richtlinie_nicht_weiter`, `praxis_deckt_oder_enger`, `richtlinie_ohne_erblasserzeit`, `richtlinie_enger_nur_wegen_lit_a`, Beispiele `richtlinie_enger_beispiel`, `praxis_beispiele`, `beispiel_rz_6644`. Die Lesarten A und B und `beurteile` sind unverändert. Spannung mit `**Art:** Verwaltungspraxis` (kommt in AGENTS.md Punkt 8 schon vor; `site/build.py` kannte den Wert nicht, eine Zeile in `SPANNUNG_ARTEN`).
- Gate: `verify/richtlinien_gate.py` liest jetzt jede Lean-`Stelle` und gleicht Id, Richtlinie, Rz, Fassung, Abrufdatum und Dateien mit dem Register ab (4 neue Tests, 31 gesamt; Negativkontrolle, jetzt 25). Neuer Pflegeschritt: ändert `tools/richtlinien.py pruefen --speichern` ein Abrufdatum, muss die Lean-`Stelle` nachgezogen werden.

## Prüfung

- **Inhalt gegen das Register gelesen:** Rz 6639 (lit a kommt bei unentgeltlichem Erwerb „niemals“ zur Anwendung), Rz 6642 (Zeiten vor dem Eigentumserwerb zählen für den zweiten Tatbestand), Rz 6644 (Hauptwohnsitzerfordernis „vom Veräußerer selbst“; zweiter Tatbestand beim Rechtsnachfolger unter Einrechnung der Zeit vor dem Erwerb; Beispiel K). `nachRichtlinie` gibt das wieder und lässt offen (`none`), wo die Randzahlen schweigen (altes Recht, Eigenheimeigenschaft, Aufgabe des Hauptwohnsitzes). Die Sonderfälle der Rz 6644 (Verlassenschaft, Verpflichtungsgeschäft vor dem Tod, Miteigentum) und der teilweise entgeltliche Erwerb sind im Kopf unter „Nicht modelliert“ genannt.
- **Gate (alle Exitcode 0):** build `--wfail`, Quellen (3 Stellen in Lean, 0 Fehler), Axiome, RIS-Tests, Richtlinien-Tests, Snapshots, Links, Kernlogik (Bool-Bestand 1457 unverändert), Seitengröße, Dot, Negativkontrollen (25).
- **Mutationstests:** sechs des Agenten (alle abgelehnt), dazu drei eigene auf Kopien: (1) 24 statt 60 Monate in `nachRichtlinie` → `richtlinie_nicht_weiter_als_lesart_b` bricht; (2) `enger` → `deckt` im Beispiel → `decide` schlägt fehl; (3) Fassungsdatum in der Lean-`Stelle` um einen Tag verändert → Gate meldet 3 Fehler.

## Offene Punkte und Issue-Kandidaten

- Die Wirkungsordnung vergleicht nur „befreit ja/nein“, nicht die Grundlage (bei 72 Monaten befreit B nach lit a, die Richtlinie nach lit b: `deckt`). Optional: die Grundlage als eigenes Verhältnis sichtbar machen.
- R3 Teil 2: weitere EStR-Randzahlen ins Register (Toleranzfrist Rz 6641/6643, Eigenheimeigenschaft, Aufgabe des Hauptwohnsitzes), damit `nachRichtlinie = none` weniger oft vorkommt.
- R3 Teil 3: `Wertpapiere.lean` (FIFO, EStR Rz 6225a → 6225b) und `WegzugBetrieb.lean` (Rz 2518b) mit `Beurteilung`.
- `check_seitengroesse.sh` meldet, dass Grenzen gesenkt werden können (6 Byte); kein Fehler.

## CORRECTIONS.md-Kandidat

Keiner. Zwei Prosa-Korrekturen im Kopf von `GeerbteWohnung.lean` (Leerzeichen vor der Klammer in Zitaten, Docstring lit a statt lit b) berühren keine Aussage.
