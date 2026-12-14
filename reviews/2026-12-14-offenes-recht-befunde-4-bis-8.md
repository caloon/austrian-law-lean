# Review: Befunde 4 bis 8 von Offenes Recht (14. 12. 2026)

Offenes Recht (offenesrecht.at, Bereich „Law as Code“) führt 13 Befunde der Art „Mehrdeutigkeit“. Die Befunde 1 bis 3 waren hier schon umgesetzt; ein Sonnet-Agent hat die Befunde 4 bis 8 bearbeitet (die Befunde 9 bis 13 folgen in einem zweiten Lauf). Quelle der Anregung ist jeweils nur der Link auf die Plattform; Wortlaut und Prüfung sind hier eigene.

| Nr | Norm | Modul | Ergebnis |
|---|---|---|---|
| 4 | ZustG § 13 Abs 1 und 3 | `ZustG/Empfaenger.lean` | echte Lücke im Wortlaut; Rechtsprechung stützt „Ersetzung zuerst“ (VwGH 90/16/0187, Ra 2023/13/0048, OGH RS0083681), zum Zusammentreffen selbst keine Entscheidung |
| 5 | StGB § 19 Abs 3 | `StGB/Ersatzfreiheitsstrafe.lean` | echt; Ab- und Aufrunden unterscheiden sich bei ungerader Zahl um genau einen Tag; keine Entscheidung |
| 6 | AVG § 73 Abs 3 | `AVG/Entscheidungsfrist.lean` | formal offen; gestützt nur „Tag des Einlangens nicht mitgezählt“ (§ 32 Abs 2 AVG, VwGH 2001/17/0207, 2012/12/0138) |
| 7 | StGB § 33 Abs 2 | `StGB/Erschwerungsgruende.lean` | echt; Vorgängerfassung und Parallele § 39a sprechen für „vorsätzlich“ auch bei sonstigen Gewalttaten; keine Entscheidung |
| 8 | ZustG § 25 Abs 1 | `ZustG/OeffentlicheBekanntmachung.lean` | echt; Lesarten unterscheiden sich immer um einen Tag und schlagen auf Folgefristen durch; keine Entscheidung |

Register der Befunde: jetzt 16 Einträge (11 Mehrdeutigkeiten, 8 davon von Offenes Recht angeregt), drei neue Fragen in `Fragen/Befunde.lean`, `stand.json` um 11 Normen mit Hash erweitert, `site/verwandte.md` und `site/module.md` ergänzt.

## Eigene Prüfung
* **Gesetzestext am RIS** für § 19 Abs 3 StGB, § 33 Abs 2 StGB, § 73 Abs 2 und 3 AVG, § 25 Abs 1 ZustG gelesen: Die Mehrdeutigkeiten (Rundung bei ungerader Tagessatzzahl, Bezug von „vorsätzliche“, Tag des Einlangens, Fristende oder Tag danach) sind im Wortlaut tatsächlich offen.
* **Entscheidungen** VwGH 90/16/0187, Ra 2023/13/0048, 2001/17/0207, 2012/12/0138 und OGH RS0083681 über das RIS gefunden; Normbezug (ZustG § 13 Abs 3, AVG § 73 Abs 3) stimmt.
* **Gate:** alle 15 Schritte grün (auf dem Review-Branch nach dem Merge mit `main`).
* **Mutationstests:** Der Agent meldet 37 abgelehnte Mutationen. Zwei habe ich selbst wiederholt (Satz in `Ersatzfreiheitsstrafe.lean` verfälscht: `omega` scheitert; Satz in `OeffentlicheBekanntmachung.lean` verfälscht: Typfehler): beide abgelehnt.
* **Nicht geprüft:** die Befundtexte von Offenes Recht selbst (nur die Titel und die Normen), und die Entscheidungstexte von VwGH 2001/17/0207 und 90/16/0187 sind nur über Treffer, nicht im Volltext verglichen.

## Hinweis
Zu keiner der fünf Kernfragen gibt es eine Entscheidung. Die Module nennen die Lesarten und zeigen, wann sie auseinandergehen; sie entscheiden nichts. `tools/zitate.py` meldet bei wörtlichen Urteilszitaten erwartungsgemäß „nicht gefunden“ (die Zitate sind aus Rechtssätzen, nicht aus Gesetzestexten).
