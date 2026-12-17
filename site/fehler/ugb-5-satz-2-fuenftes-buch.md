---
titel: UGB § 5 Satz 2 knüpft das „Fünfte Buch“ an die §§ 1 bis 3, gemeint ist das Erste Buch
bestimmung: § 5 Satz 2 Unternehmensgesetzbuch (UGB) und § 4 Abs 1 UGB
art: Verweis auf das falsche Ziel (Buchbezeichnung; das Ziel ist erkennbar)
issue: keines
modul: AustrianLawLean/UGB/AnwendungsbereichBuecher.lean
kurz: § 5 Satz 2 sagt, der Anwendungsbereich des „Fünften Buches“ ergebe sich aus den §§ 1 bis 3; das Fünfte Buch ist der Seehandel (im RIS in der geltenden Fassung, nur § 474 ist als aufgehoben vermerkt), die §§ 1 bis 3 betreffen das Erste Buch.
---

## Wortlaut vorher und nachher

> § 5 UGB (`NOR40148640`, Fassung vom 16. 12. 2026): „Der Anwendungsbereich des Zweiten Buches ergibt sich für offene Gesellschaften aus § 105, für Kommanditgesellschaften aus § 161 und für stille Gesellschaften aus § 179. Der Anwendungsbereich des Dritten Buches ergibt sich aus § 189, der des Vierten Buches aus § 343, für dessen Achten Abschnitt aber aus § 455, und der des **Fünften Buches** aus den §§ 1 bis 3.“

> § 4 Abs 1 UGB (`NOR40069776`): „Das **Erste Buch** ist auf Unternehmer im Sinn der §§ 1 bis 3 anzuwenden.“

> Das „Fünfte Buch“ des Gesetzbuchs: „Fünftes Buch. Seehandel. Erster Abschnitt. Allgemeine Vorschriften. § 474.“ (`NOR12021903`, Fassung vom 16. 12. 2026): „(Anm.: Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940)“. Das gilt nur für § 474: Die §§ 476 bis 488 und §§ 511 bis 521 stehen im RIS in der geltenden Fassung ohne Außerkrafttretensdatum (Abfrage vom 17. 12. 2026); bei § 521 und § 566 Abs 2 steht der Vermerk ‚derogiert, zur Gesetzgebung ist nur der Bundesgesetzgeber zuständig (Art. 10 Abs. 1 Z 6 und 9 B-VG)‘; die §§ 489 bis 510 hat der Gesetzgeber 2005 aufgehoben (§ 906 Abs 14 UGB, HaRÄG, BGBl. I Nr. 120/2005). Nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen; das Buch ist formell geltendes Recht ohne praktischen Anwendungsfall.

## Was ungereimt ist

§ 5 nennt für das Zweite, Dritte und Vierte Buch jeweils die Norm, die ihren Anwendungsbereich bestimmt. Für das Erste Buch nennt er keine; stattdessen verweist er für das „Fünfte Buch“ auf die §§ 1 bis 3. Diese Paragraphen bestimmen aber, wer Unternehmer ist, und § 4 Abs 1 knüpft daran die Anwendung des Ersten Buches. Das Fünfte Buch (Seehandel, ab § 474) ist im RIS nicht als Ganzes aufgehoben (nur § 474 trägt den Aufhebungsvermerk, siehe oben); mit der Aufhebung lässt sich die Ungereimtheit daher nicht erklären. Sie bleibt aber: Für das Erste Buch fehlt in der Aufzählung eine Norm, und die §§ 1 bis 3 (wer Unternehmer ist) passen nicht zum Seehandel, wohl aber zum Ersten Buch, dessen Anwendung § 4 Abs 1 an sie knüpft. Das spricht dafür, dass die Aufzählung um ein Buch verschoben ist (das Erste Buch fehlt, das Fünfte steht an seiner Stelle); ein sicherer Schluss ist das nicht. Belegt ist nur, dass beide Wortlaute so im RIS stehen; wie es dazu kam, ist nicht nachgeprüft (die Materialien sind nicht durchgesehen). Rechtsprechung: keine gefunden (§ 5 und § 6: 0 Treffer in der Abfrage vom 16. 12. 2026).

## Was das Modell tut

`AnwendungsbereichBuecher` führt beide Wortlaute getrennt: `Gegenstand.fuenftesBuch` knüpft nach dem Wortlaut des § 5 an die §§ 1 bis 3 (`anknuepfung_fuenftesBuch`), `Unternehmer.erstesBuch` rechnet § 4 Abs 1. Das Modell erfindet keine Anknüpfung für das Erste Buch in § 5 und entscheidet nicht, welche Bezeichnung gemeint ist. Ein Issue gibt es nicht; die Seite stellt nur die Ungereimtheit fest.
