# Review: Befunde 9 bis 13 von Offenes Recht (14. 12. 2026)

Zweiter Lauf zu den 13 Befunden der Art „Mehrdeutigkeit“ auf offenesrecht.at (Bereich „Law as Code“); die Befunde 1 bis 8 waren schon umgesetzt. Ein Sonnet-Agent hat die Befunde 9 bis 13 bearbeitet. Wortlaut und Prüfung sind eigen, die Plattform ist nur als Quelle der Anregung verlinkt.

| Nr | Norm | Modul | Ergebnis |
|---|---|---|---|
| 9 | StGB § 50 Abs 2 („Z 1 bis 2“ ohne Z 2a) | `StGB/Bewaehrungshilfe.lean` | **geklärt:** OGH 11 Os 154/17g (RS0131914): bei Z 2a gibt es kein Absehen bei günstiger Prognose; Materialien (ErläutRV 678 BlgNR 23. GP) „obligatorisch anzuordnende Bewährungshilfe“ |
| 10 | ABGB § 219 Abs 1 („oder“) | `ABGB/MuendelsichereLiegenschaften.lean` | im Wortlaut offen; Vorgängerfassung („und“ bis 30. 6. 2001) und Materialien sprechen für kumulativ; keine Entscheidung |
| 11 | ABGB § 345 | `ABGB/UnechterBesitz.lean` | im Wortlaut offen; nur Parallelstelle § 1464 und Lehre; keine Entscheidung zur Satzstruktur |
| 12 | ABGB § 413 („Ueberhaupt“) | `ABGB/Uferbefestigung.lean` | **geklärt:** OGH 1 Ob 31/79 (RS0011056) und WRG § 41 Abs 3; Folgerung „Befestigung braucht keine Erlaubnis“ als eigene Folgerung gekennzeichnet |
| 13 | ABGB § 1468 („und“ / „oder wenn“) | `ABGB/ErsitzungDreissigJahre.lean` | im Wortlaut offen, in der Praxis nur mit „zwei Alternativen“ vereinbar (RS0045838); nicht ausdrücklich ausgelegt |

Das Register der Befunde hat jetzt 21 Einträge (16 Mehrdeutigkeiten, 13 von Offenes Recht angeregt). Drei neue Fragen in `Fragen/Befunde.lean`, `stand.json` um zehn ABGB-Normen und mehrere Historien erweitert, `site/verwandte.md` und `site/module.md` ergänzt. Mit Befund 4 bis 8 sind damit alle 13 Befunde der Plattform aufgearbeitet.

## Eigene Prüfung
* **Gesetzestext am RIS** gelesen für § 219 ABGB, § 413 ABGB, § 1468 ABGB und § 50 Abs 2 StGB: Die Formulierungen stimmen mit den Modulen überein („oder“ in § 219; „Ueberhaupt“ in § 413; „wenn die Sache auf den Nahmen … nicht eingetragen ist“ in § 1468; „In den Fällen der Z 1 bis 2“ vor Z 2a in § 50).
* **Entscheidungen:** Das Zitat aus 11 Os 154/17g („anders als in den Fällen des § 50 Abs 2 Z 1, Z 2 StGB – nicht vor“) steht im Entscheidungstext im RIS wörtlich so. RS0011056 (§ 413 ABGB nicht durch das WRG aufgehoben) und RS0045838 (vierzig Jahre contra tabulas, §§ 1468, 1472) stimmen mit der Beschreibung überein.
* **Gate:** alle 15 Schritte grün (Review-Branch nach Merge mit `main`).
* **Mutationstests:** Der Agent meldet 54 abgelehnte Mutationen. Zwei habe ich selbst wiederholt (`register_laenge` 21 → 20; Satz in `ErsitzungDreissigJahre.lean` verfälscht): beide abgelehnt.
* **Nicht geprüft:** Kodek-Folien (WU) zu § 345 (Sekundärquelle) und der WK-Kommentar zu § 50 StGB sind nicht gelesen; die Materialien zu § 219 und § 50 hat der Agent im Original gelesen, ich nicht.

## Einordnung
Bei zwei von fünf Befunden (§ 50 Abs 2 StGB, § 413 ABGB) ist die Frage durch den OGH geklärt; Offenes Recht hat das nicht gesehen. Bei den übrigen drei gibt es keine Entscheidung zur Kernfrage; die Module zeigen die Lesarten und den Unterschied und entscheiden nichts.
