---
titel: Straßenverlauf A 25 Weißkirchen (BGBl. II Nr. 366/2005): im Kurztitel die A 23 in Wien, Inkrafttreten einen Tag zu früh
fundstelle: [BGBl. II Nr. 366/2005](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2005_II_366/BGBLA_2005_II_366.pdfsig), ausgegeben am 8. November 2005, Beleg: authentisches Bundesgesetzblatt (BgblAuth)
art: Falscher Kurztitel (andere Straße und anderer Ort) und Inkrafttretensdatum des Ausgabetags im RIS (Belegart: authentisches BGBl. II im RIS, BgblAuth)
ris: `NOR30004809` (Gesetzesnummer 20004415)
modul: AustrianLawLean/Gruppen/StrassenverlaufDaten.lean
kurz: Der Kurztitel im RIS nennt die A 23 Südosttangente Wien; die Verordnung betrifft die A 25 Welser Autobahn bei Weißkirchen an der Traun. Das Inkrafttreten steht im RIS am Ausgabetag selbst.
---

## Text im RIS

Kurztitel (Dokument `NOR30004809`): „Bestimmung des Straßenverlaufes der A 23 Autobahn Südosttangente Wien im Bereich der Stadt Wien“. Der Langtitel nennt
dagegen die A 25: „Verordnung des Bundesministers für Verkehr, Innovation und Technologie betreffend die Bestimmung des Straßenverlaufes der A 25 Welser
Autobahn – Anschlussstelle „Weißkirchen (Vollausbau)“ im Bereich der Gemeinde Weißkirchen an der Traun“; der Wortlaut (Dokument `NOR40070913`) ebenso.
Als Inkrafttretensdatum führt das RIS den 8. 11. 2005 (Abfrage am 18. 12. 2026).

## Text im Bundesgesetzblatt

**Belegart:** Der Beleg ist das authentische Bundesgesetzblatt Teil II im RIS (`BgblAuth`, PDF mit elektronischem Siegel). Es nennt unter „Ausgegeben am
8. November 2005“ die „366. Verordnung: Bestimmung des Straßenverlaufes der A 25 Welser Autobahn – Anschlussstelle „Weißkirchen (Vollausbau)“ im Bereich der Gemeinde
Weißkirchen an der Traun“. Von der A 23 oder der Südosttangente steht dort nichts. Ein eigenes Datum für das Inkrafttreten nennt die Verordnung nicht.

Der Kurztitel im RIS gehört also zu einer anderen Verordnung (der A 23 in Wien); Langtitel und Wortlaut stimmen mit dem Bundesgesetzblatt überein.

Das Inkrafttretensdatum des RIS (8. 11. 2005) ist der Ausgabetag. Nach § 11 Abs. 1 BGBlG 2004 treten Verlautbarungen ohne eigene Bestimmung sinngemäß ‚mit Ablauf des
Tages der Freigabe zur Abfrage‘ in Kraft; der Tag danach, der 9. 11. 2005, wäre der erste Tag der Geltung. Das ist eine Folgerung aus dem Gesetz, kein Wortlaut des
Bundesgesetzblatts.

## Was das Modell tut

Die Gruppe [Bestimmungen des Straßenverlaufs](../gesetze/gruppen/strassenverlauf.html) führt den Kurztitel des RIS unverändert als `titel`, hält aber die Straße und die
Gemeinde aus Langtitel und Wortlaut fest (A 25, Weißkirchen an der Traun, Oberösterreich) und setzt einen `titelHinweis`. Die Prüfung `strasseImLangtitel`
zeigt den Widerspruch als `nein`, `widerspruchGemeldet` bestätigt den Hinweis. Das RIS-Datum des Inkrafttretens bleibt in den Daten; `inkraftStimmt` ist bei dieser
einen Verordnung `nein`.
