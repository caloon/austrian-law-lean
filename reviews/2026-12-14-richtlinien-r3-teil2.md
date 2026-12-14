# Review: Richtlinien R3 Teil 2 (Wertpapiere, WegzugBetrieb, geerbte Wohnung mit weiteren Randzahlen)

Stand 14. 12. 2026. Bezieht sich auf `konzepte/bmf-richtlinien.md`, Abschnitt 5d, und `reviews/2026-12-14-richtlinien-r3-teil1.md`. Arbeit: Sonnet-Agent im eigenen Worktree, Review und Gate von mir. Inoffiziell, keine Rechtsauskunft.

## Was neu ist

- **`EStG/Wertpapiere.lean`:** Zitate nach dem Register berichtigt (Rz 6103e, 6225a, 6225b; InvFR Rz 149, 154), fünf `Stelle`-Werte. „Nach Gesetz / nach Richtlinie“ für die Aufteilung eines Teilverkaufs auf Alt- und Neubestand: das Gesetz regelt sie nicht, die Richtlinie sagt FIFO oder die vom Steuerpflichtigen dokumentierte Zuordnung; Verhältnis `ergaenzt` (vom Modul gesetzt, `Beurteilung.aus` kann es nicht liefern) oder `offen`, nie `deckt`. Die Voreinstellung FIFO bleibt, jetzt mit Stütze aus der Richtlinienquelle (`annahme_fifo_nur_auslegung`). Zwei Behauptungen im Kopf waren nicht belegt und sind als solche gekennzeichnet beziehungsweise gestrichen (Einfügung von Rz 6103e durch einen Wartungserlass; „InvFG-Fonds immer 27,5 %“ hing an der falschen Randzahl und hängt jetzt an InvFR Rz 149 und 154).
- **`EStG/WegzugBetrieb.lean`:** Rz 2518b als `deckt` nur für die Überführung an einen anderen Rechtsträger (keine Raten); zu EU/EWR, Antrag und lit b schweigt die Randzahl (`none`, `offen`). Sätze `rz_2518b_deckt_verbundenen`, `rz_2518b_schweigt_sonst`, `rz_2518b_deckt_oder_offen`, `rz_2518b_nicht_weiter`, `rz_2518b_beispiele`.
- **`EStG/GeerbteWohnung.lean` und Register:** vier neue Registereinträge (EStR 2000 Rz 6632, 6633, 6641, 6643; Fassung 24, abgerufen 14. 12. 2026). `nachRichtlinie` liefert ohne Aufgabe des Hauptwohnsitzes jetzt `some .nichtBefreit` (Rz 6643: der Hauptwohnsitz muss mit der Veräußerung oder grundsätzlich spätestens ein Jahr danach aufgegeben werden); Eigenheimeigenschaft bleibt `none`, weil Rz 6632 und 6633 den Begriff auslegen, aber nicht sagen, was folgt, wenn er fehlt. Rz 6641 ändert nichts, sie betrifft nur lit a. Neue Sätze `richtlinie_ohne_aufgabe_nicht_befreit`, `nachRichtlinie_none_iff`; die bisherigen Sätze gelten mit umgeschriebenen Beweisen.

## Prüfung

- **Hashes der vier neuen Registereinträge** mit `tools/richtlinien.py rz` neu berechnet: 4 von 4 gleich (der Abruf lag im Tagescache, die Prüfung ist deshalb keine zweite Abfrage der Findok).
- **Wortlaut gelesen** (Register): Rz 6643 und 6641 tragen die Aussage „ohne rechtzeitige Aufgabe nicht befreit“ und die Beschränkung auf lit a; Rz 6632 und 6633 sagen zur fehlenden Eigenheimeigenschaft nichts Ausdrückliches, `none` ist richtig.
- **Gate, alle Exitcode 0:** build `--wfail`, Quellen (22 Registereinträge, 13 Lean-Stellen, 0 Fehler), Axiome, RIS-, Richtlinien-, Verweise- und HTTP-Tests, Snapshots, Links, Kernlogik (Bool-Bestand 1457), Seitengröße, Dot, Negativkontrollen (25).
- **Mutationstests:** sechs des Agenten (vier Lean-Sätze gebrochen, zwei Gate-Änderungen an `Stelle`, alle abgelehnt), dazu einer von mir (`.ausgeschlossen` → `.moeglich` in `WegzugBetrieb`: `decide` schlägt fehl).

## Offene Punkte und Issue-Kandidaten

- Das Wort `aufgegeben` bedeutet jetzt „rechtzeitig aufgegeben im Sinn der Rz 6643“; die Frist ist weiter nur Eingabe, kein Zeitfeld (hätte den Bool-Ratchet berührt).
- Die Wirkungsordnung der Hauptwohnsitzbefreiung vergleicht weiter nur „befreit ja/nein“, nicht die Grundlage (lit a oder lit b).
- Zwei Aussagen in den Köpfen (Einfügung von Rz 6103e und Rz 2518b durch Wartungserlasse) sind nicht belegt; klären könnte das ein `tools/richtlinien.py pruefen --xml`-Lauf (die XML-Gegenprobe ist aus R1 offen).
- Keine „Spannung“ für Wertpapiere und WegzugBetrieb: dort ergänzt oder deckt die Richtlinie das Gesetz, sie weicht nicht ab. Ob auch die „Ergänzung durch Verwaltungspraxis“ eine Spannung sein soll, wäre eine Formatfrage (AGENTS.md Punkt 8).
- `tools/zitate.py` meldet in den drei Dateien weiter alte Fehlalarme (Materialien, VwGH-Zitate, Suchbegriffe); die Zahl hat nicht zugenommen.

## CORRECTIONS.md-Kandidat

Keiner (die Korrekturen betreffen Quellenangaben im Dateikopf, keine Aussage des Modells).
