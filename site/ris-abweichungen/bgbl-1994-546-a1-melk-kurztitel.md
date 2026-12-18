---
titel: Straßenverlauf A 1 Anschlußstelle Melk (BGBl. Nr. 546/1994): im Kurztitel „Loosdorf“ und die Gemeinden Loosdorf und Hürm
fundstelle: [BGBl. Nr. 546/1994](https://www.ris.bka.gv.at/Dokumente/BgblPdf/1994_546_0/1994_546_0.pdf), Stück vom 15. Juli 1994, Beleg: PDF des Stücks im RIS (BgblPdf)
art: Falscher Kurztitel (anderer Ort, Belegart: PDF des Bundesgesetzblatts im RIS, BgblPdf)
ris: `NOR11012712` (Gesetzesnummer 10012414)
modul: AustrianLawLean/Gruppen/StrassenverlaufDaten.lean
kurz: Der Kurztitel im RIS nennt die Anschlußstelle „Loosdorf“ in den Gemeinden Loosdorf und Hürm; die Verordnung betrifft die Anschlußstelle Melk (Umbau) in der Stadtgemeinde Melk.
---

## Text im RIS

Kurztitel (Dokument `NOR11012712`): „Bestimmung des Straßenverlaufes der A 1 West Autobahn – Anschlußstelle „Loosdorf“ im Bereich der Gemeinden Loosdorf und Hürm“.
Langtitel: „Verordnung des Bundesministers für wirtschaftliche Angelegenheiten betreffend die Bestimmung des Straßenverlaufes der A 1 West Autobahn – Anschlußstelle Melk (Umbau)
im Bereich der Stadtgemeinde Melk“; der Wortlaut (Dokument `NOR12155350`) beginnt: „Der Straßenverlauf der Rampen 1 und 2 der Anschlußstelle Melk der A 1 West Autobahn
wird im Bereich der Stadtgemeinde Melk wie folgt bestimmt“ (Abfrage am 18. 12. 2026).

## Text im Bundesgesetzblatt

**Belegart:** Der Beleg ist das PDF des Stücks vom 15. Juli 1994 des Bundesgesetzblatts im RIS (`BgblPdf`). Das Inhaltsverzeichnis führt dort die „546. Verordnung:
Bestimmung des Straßenverlaufes der A 1 West Autobahn — Anschlußstelle Melk (Umbau) im Bereich der Stadtgemeinde Melk“; die Überschrift der Verordnung lautet ebenso,
und der Text bestimmt „den Straßenverlauf der Rampen 1 und 2 der Anschlußstelle Melk der A 1 West Autobahn … im Bereich der Stadtgemeinde Melk“. Von Loosdorf oder Hürm
steht in dieser Verordnung nichts.

Der Kurztitel im RIS gehört also nicht zu dieser Verordnung; Langtitel und Wortlaut stimmen mit dem Bundesgesetzblatt überein.

## Was das Modell tut

Die Gruppe [Bestimmungen des Straßenverlaufs](../gesetze/gruppen/strassenverlauf.html) führt den Kurztitel des RIS unverändert als `titel`, nimmt aber die Gemeinde
(Melk, Niederösterreich) aus Langtitel und Wortlaut und setzt einen `titelHinweis`, weil keine Gemeinde des Kurztitels im Wortlaut steht. Loosdorf und Hürm werden
dieser Verordnung nicht zugeordnet.
