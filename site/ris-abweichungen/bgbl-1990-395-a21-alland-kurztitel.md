---
titel: Straßenverlauf A 21 Alland/West (BGBl. Nr. 395/1990): im Kurztitel die A 22 bei Korneuburg und Leobendorf
fundstelle: [BGBl. Nr. 395/1990](https://www.ris.bka.gv.at/Dokumente/BgblPdf/1990_395_0/1990_395_0.pdf), 158. Stück, ausgegeben am 12. Juli 1990, Beleg: PDF des Stücks im RIS (BgblPdf)
art: Falscher Kurztitel (andere Verordnung, Belegart: PDF des Bundesgesetzblatts im RIS, BgblPdf)
ris: `NOR11012246` (Gesetzesnummer 10011981)
modul: AustrianLawLean/Gruppen/StrassenverlaufDaten.lean
kurz: Der Kurztitel im RIS nennt die A 22 bei Korneuburg und Leobendorf samt drei Bundesstraßen; die Verordnung betrifft die A 21 Anschlußstelle Alland/West.
---

## Text im RIS

Kurztitel (Dokument `NOR11012246`): „Bestimmung des Straßenverlaufes der A 22 Donauufer Autobahn – Anschlußstelle Korneuburg West/Leobendorf und der B 208 Eibesbrunner
Straße sowie der B 3 Donau Straße und der B 6 Laaer Straße im Bereich der Gemeinden Korneuburg und Leobendorf“. Langtitel: „Verordnung des Bundesministers für
wirtschaftliche Angelegenheiten vom 12. Juni 1990 betreffend die Bestimmung des Straßenverlaufes der A 21 Wiener Außenring Autobahn – Anschlußstelle Alland/West im Bereich
der Marktgemeinde Alland“; der Wortlaut (Dokument `NOR12152453`) beginnt: „Die Anschlußstelle Alland West der A 21 Wiener Außenring Autobahn wird im Bereich der
Marktgemeinde Alland wie folgt bestimmt“ (Abfrage am 18. 12. 2026).

## Text im Bundesgesetzblatt

**Belegart:** Der Beleg ist das PDF des 158. Stücks 1990 des Bundesgesetzblatts im RIS (`BgblPdf`), ausgegeben am 12. Juli 1990. Das Inhaltsverzeichnis führt dort die
„395. Verordnung: Bestimmung des Straßenverlaufes der A 21 Wiener Außenring Autobahn — Anschlußstelle Alland/West im Bereich der Marktgemeinde Alland“, ebenso die
Überschrift der Verordnung und ihr Text („Die Anschlußstelle Alland West der A 21 Wiener Außenring Autobahn wird im Bereich der Marktgemeinde Alland wie folgt bestimmt“).
Von Korneuburg, Leobendorf, der A 22 oder den Bundesstraßen B 208, B 3 und B 6 steht in dieser Verordnung nichts.

Der Kurztitel im RIS gehört also zu einer anderen Verordnung (der A 22 bei Korneuburg und Leobendorf); Langtitel und Wortlaut stimmen mit dem Bundesgesetzblatt überein.

## Was das Modell tut

Die Gruppe [Bestimmungen des Straßenverlaufs](../gesetze/gruppen/strassenverlauf.html) führt den Kurztitel des RIS unverändert als `titel`, nimmt aber Straße (A 21) und
Gemeinde (Alland, Niederösterreich) aus Langtitel und Wortlaut und setzt einen `titelHinweis`. Die Prüfung `strasseImLangtitel` zeigt den Widerspruch als `nein`,
`widerspruchGemeldet` bestätigt den Hinweis.
