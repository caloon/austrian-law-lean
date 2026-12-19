import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen der Änderungsgesetze 1973, 1983, 1986 und 1991 (Art. 8 § 2, Art. 8 § 4, Art. 17 § 2 und Art. 34 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): Art. 8 § 4 (`NOR40141377`), Art. 17 § 2 (`NOR12160147`), Art. 8 § 2 (`NOR12160148`), Art. 34 (`NOR12160150`).

Zitate:
* **Art. 8 § 4 ZPO (BGBl. I Nr. 569/1973):**
  * Art 8 § 4: „Hat eine Partei vor Inkrafttreten dieses Bundesgesetzes die Bewilligung des Armenrechts beantragt, ist aber in diesem Zeitpunkt darüber noch nicht rechtkräftig entschieden, so ist das von ihr vorgelegte Armenrechtszeugnis als Vermögensbekenntnis nach § 66 ZPO in der Fassung des Art. II dieses Bundesgesetzes anzusehen.“
* **Art. 17 § 2 ZPO (BGBl. Nr. 135/1983):**
  * Art 17 § 2 Abs 1 Satz 1: „Es sind anzuwenden“
  * Art 17 § 2 Abs 1 Z 1: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 17 § 2 Abs 1 Z 2: „Art. II Z 8 bis 10, Art. III Z 2 und 3, Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a sowie Art. V Z 14 auf Vorgänge, die nach dem 30. April 1983 vorzunehmen sind beziehungsweise vorgenommen werden;“
  * Art 17 § 2 Abs 1 Z 3: „Art. IV Z 12 bis 16 und 39 sowie Art. X Z 3 auf Anträge beziehungsweise Begehren, die nach dem 30. April 1983 gestellt werden;“
  * Art 17 § 2 Abs 1 Z 4: „Art. IV Z 18 auf Schriftsätze, die nach dem 30. April 1983 eingebracht werden;“
  * Art 17 § 2 Abs 1 Z 5: „Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118 sowie Art. V Z 8, 9 und 11 auf Fristen, die vor dem 1. Mai 1983 noch nicht zu laufen begonnen haben;“
  * Art 17 § 2 Abs 1 Z 6: „Art. II Z 13 und 54 lit. a, Art IV Z 38, 54, 58, 72 lit. b, 106 und 112 sowie Art. VIII Z 1, wenn der betreffende Beschluß nach dem 30. April 1983 gefaßt wird (§ 416 Abs. 2 ZPO);“
  * Art 17 § 2 Abs 1 Z 7: „Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120, Art. V Z 22, Art. VI Z 4 lit. b und 7, Art. IX Z 5 und 6 sowie Art. XII Z 5, wenn die Frist zur Einbringung des Rechtsmittels beziehungsweise des Rechtsbehelfs, im Fall des Art. IV Z 19 lit. b auch des sonstigen Schriftsatzes, nach dem 30. April 1983 zu laufen beginnt;“
  * Art 17 § 2 Abs 1 Z 8 Satz 1: „Art. IV Z 94, 96 bis 102, 108 und 113 bis 116, Art. V Z 5 und 6, Art. VII, Art. IX Z 4, 7 und 8 sowie Art. XII Z 6, wenn die Entscheidung der II.“
  * Art 17 § 2 Abs 1 Z 8 Satz 2: „Instanz nach dem 30. April 1983 gefällt wird (§ 416 Abs. 2 ZPO);“
  * Art 17 § 2 Abs 1 Z 9: „Art. IV Z 103 und 117, wenn die Entscheidung des Obersten Gerichtshofs nach dem 30. April 1983 gefällt wird (§ 416 Abs. 2 ZPO);“
  * Art 17 § 2 Abs 1 Z 10: „Art. III Z 4, Art. IV Z 126 und 128 bis 132, wenn der Schiedsspruch nach dem 30. April 1983 gefällt wird;“
  * Art 17 § 2 Abs 1 Z 11: „betrifft die EO, RGBl. Nr. 79/1896;“
  * Art 17 § 2 Abs 1 Z 12: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 17 § 2 Abs 1 Z 13: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 17 § 2 Abs 2 Satz 1: „Art. II Z 51 bis 53 und 54 lit. b sowie Art. IV Z 32 bis 35 sind nach dem 30. April 1983 auch auf Verfahren anzuwenden, die vorher anhängig geworden sind.“
  * Art 17 § 2 Abs 2 Satz 2: „Verfügungen, mit denen vor dem 1. Mai 1983 Sachen zu Ferialsachen erklärt worden sind, verlieren mit dem 1. Mai 1983 ihre Wirksamkeit.“
  * Art 17 § 2 Abs 3: „Die §§ 448 bis 453a ZPO in der Fassung des Art. IV Z 75 dieses Bundesgesetzes sind, wenn die Klage vor dem 1. Jänner 1986 bei Gericht eingelangt ist, nur dann anzuwenden, wenn der Kläger in der Klage die Erlassung eines bedingten Zahlungsbefehls beantragt.“
  * Art 17 § 2 Abs 4 Satz 1: „Auf Verfahren, die über den 30. April 1983 hinaus als Bagatellverfahren (§§ 448 ff. ZPO in der geltenden Fassung) zu führen sind, sind die §§ 464 Abs. 2, 501 und 521 Abs. 2 ZPO weiterhin in der geltenden Fassung anzuwenden.“
  * Art 17 § 2 Abs 4 Satz 2: „Soweit Art. II EGZPO auf die Bestimmungen über das Bagatellverfahren verweist, sind diese weiterhin in der geltenden Fassung anzuwenden.“
  * Art 17 § 2 Abs 5 Satz 1: „Betrifft die EO, RGBl. Nr. 79/1896.“
  * Art 17 § 2 Abs 5 Satz 2: „Aufkündigungen, die am 1. Mai 1983 noch als Exekutionstitel wirksam sind, nicht anzuwenden.“
  * Art 17 § 2 Abs 6: „Im übrigen ist dieses Bundesgesetz auf Verfahren anzuwenden, in denen die Klage beziehungsweise der Antrag auf Einleitung des Verfahrens nach dem 30. April 1983 bei Gerichte eingelangt ist.“
* **Art. 8 § 2 ZPO (BGBl. Nr. 71/1986):**
  * Art 8 § 2 Satz 1: „Es sind anzuwenden“
  * Art 8 § 2 Z 1: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 8 § 2 Z 2: „der Art. II Z 5 bis 7, der Art. III Z 2 und 4 sowie der Art. V, wenn die Frist zur Einbringung des Rechtsmittels nach dem 28. Feber 1986 zu laufen beginnt;“
  * Art 8 § 2 Z 3: „betrifft die EO, RGBl. Nr. 79/1896;“
  * Art 8 § 2 Z 4: „betrifft das ASVG, BGBl. Nr. 189/1955.“
* **Art. 34 ZPO (BGBl. Nr. 628/1991):**
  * Art 34 Abs 12 Satz 1: „Art. XXXI Z 1 ist auf Verfahren anzuwenden, in denen die Klage nach dem 29. Februar 1992 bei Gericht angebracht wird.“
  * Art 34 Abs 12 Satz 2: „Art. XXXI Z 2 ist anzuwenden, wenn das Datum der Entscheidung über das Rechtsmittel nach dem 29. Februar 1992 liegt.“
  * Art 34 Abs 13: „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen wird, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
  * Art 34 Abs 14: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
  * Art 34 Abs 15 Satz 1: „Verordnungen nach diesem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden.“
  * Art 34 Abs 15 Satz 2: „Sie dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Die Übergangsbestimmungen stehen im RIS als Artikel der Änderungsgesetze (Art. 8 § 2, Art. 8 § 4, Art. 17 § 2 und Art. 34 ZPO; BGBl. Nr. 71/1986, BGBl. I Nr. 569/1973 laut RIS, BGBl. Nr. 135/1983, BGBl. Nr. 628/1991). Das RIS führt Rechtsprechung dazu nicht unter diesen Artikeln, eine Abfrage unter „ZPO Art. 17“ und ähnlichen Normen ergäbe 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘. Rechtsprechung zu diesen Übergangsbestimmungen wurde nicht gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil Rechtsprechung zu den Übergangsbestimmungen nicht abgefragt wurde (das heißt nicht, dass es keine gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nach dem …‘, ‚in Kraft mit …‘, ‚vor dem …‘:** Der Text unterscheidet die Stichtage (‚nach dem 30. April 1983‘: der 30. April zählt nicht; ‚mit dem 1. August 1989‘: der Tag zählt; ‚vor dem 1. Mai 1983 noch nicht zu laufen begonnen‘: Beginn am oder nach dem 1. Mai 1983). Das Modell rechnet jede Grenze in beide Richtungen (Sätze mit dem Zusatz ‚Grenzen‘ im Namen).
* **Art. 17 § 2 Abs 1 Z 5:** ‚Fristen, die vor dem 1. Mai 1983 noch nicht zu laufen begonnen haben‘ liest das Modell als Fristen, die am oder nach dem 1. Mai 1983 zu laufen beginnen (ein Fristbeginn am 30. April 1983 fällt nicht darunter, einer am 1. Mai 1983 schon).
* **Art. 17 § 2 Abs 6 ‚Im übrigen‘:** Welche Regel für eine Bestimmung des Änderungsgesetzes vorgeht (Ziffer des Abs 1 oder der Rest nach Abs 6), steht im Text nicht ausdrücklich; das Modell führt Abs 6 als eigene Regel für das ganze Änderungsgesetz und rechnet keinen Vorrang.
* **Art. 17 § 2 Abs 2 Satz 1 ‚auch auf Verfahren, die vorher anhängig geworden sind‘:** Die Anwendung hängt am Tag, nicht an der Anhängigkeit; das Modell hat dafür keine Eingabe.
* **Art. 17 § 2 Abs 3 ‚nur dann anzuwenden, wenn‘:** notwendige Bedingung: ohne den Antrag auf bedingten Zahlungsbefehl bei einer Klage vor dem 1. Jänner 1986 `ausgeschlossen`, mit dem Antrag folgt daraus allein nichts (‚nicht geregelt‘); für Klagen ab dem 1. Jänner 1986 sagt die Bestimmung nichts.
* **Art. 17 § 2 Abs 4 ‚weiterhin in der geltenden Fassung‘:** Gemeint ist die Fassung vor dem Änderungsgesetz (Stand 30. April 1983); die Bestimmungen selbst stehen in der Fassung vor 1983 nicht in diesem Modul. Ob ein Verfahren ‚über den 30. April 1983 hinaus als Bagatellverfahren zu führen ist‘, ist eine Wertung.
* **Art. 8 § 4 aus BGBl. I Nr. 569/1973 (so im RIS):** Der Artikel nennt das Datum des Inkrafttretens nicht; es ist Eingabe. Der Tag des Inkrafttretens selbst gilt nicht als ‚davor‘; die Entscheidung an diesem Tag lässt das Modell `offen`.
* **Art. 34 Abs 15:** Kundmachungstag und Inkrafttreten stehen im Text nicht und sind Eingaben; die Verordnung darf erst ‚ab dem auf die Kundmachung folgenden Tag‘ erlassen werden (der Kundmachungstag selbst zählt nicht).

## Befunde

Das Modul `Uebergang1973Bis1991` bildet die Inkrafttretens- und Anwendungsregeln von vier alten Änderungsgesetzen zur ZPO (1973, 1983, 1986, 1991) mit dem Schema aus `UebergangRegel` ab; alle Sätze sind vollständig bewiesen. Zu jeder Regel zeigt ein Satz mit dem Namensteil ‚grenzen‘ den Stichtag beidseitig, jede genannte Bestimmung (bei Paragraphenbereichen beide Grenzen und die Nachbarn außerhalb), das Ereignis und eine fremde Bestimmung.

* **Anwendung nach Stichtag:** ‚nach dem 30. April 1983‘ (Art. 17 § 2 Abs 1 Z 2 bis 10, Abs 2 Satz 1, Abs 6), ‚nach dem 28. Februar 1986‘ (Art. 8 § 2) und ‚nach dem 29. Februar 1992‘ (Art. 34 Abs 12, Schaltjahr); Fristbeginn ‚am oder nach dem 1. Mai 1983‘ (Art. 17 § 2 Abs 1 Z 5) gegen ‚nach dem 30. April 1983‘ (Z 7).
* **Notwendige Bedingungen:** Art. 17 § 2 Abs 3 (bedingter Zahlungsbefehl, `bedingterZahlungsbefehl1983_beispiele`) und Art. 34 Abs 15 Satz 2 (nicht vor dem Inkrafttreten).
* **Zwei Daten:** Art. 17 § 2 Abs 2 Satz 2 (Ferialsachen, `ferialsachen1983_beispiele`) und Art. 8 § 4 (Armenrechtszeugnis, `armenrechtszeugnis1973_beispiele`).

**Annahmen:**

* Kodierung: Die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ und ‚frühestens‘ sind notwendige Bedingungen (`ausgeschlossen`, wenn sie fehlen).
* Die Daten sind gregorianische Kalendertage (Eingaben `KalenderTag`); die Daten vor dem Jahr 2000 vergleicht die kalendarische Ordnung `Datum.lt` und `Datum.le`.
* Die Artikel und Ziffern der Änderungsgesetze (zum Beispiel ‚Art. IV Z 3, 49‘) stehen als Wortlaut der Angabe (`Bereich.stelle`), nicht als Paragraph aufgelöst; Paragraphen der ZPO sind als Paragraphenbereiche aufgelöst.
* Rechtsprechung zu den Übergangsbestimmungen: nicht abgefragt.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z18/`), Endstand nach dem Nachlauf: 104 Mutanten, 103 gültig, 102 getötet, 1 überlebt, 1 ungültig (Fehler in einer Definition). Im ersten Lauf überlebten 6 Mutanten, die Grenzen von Paragraphenbereichen um eins verschoben, weil Überschneidungen mit anderen Angaben derselben Regel die Nachbarn verdeckten; seither prüft jeder Satz `…_grenzen` jede Angabe einzeln (über `Regel.bereiche`), und alle diese Mutanten werden getötet. Der Überlebende ersetzt `Datum.lt` durch `Datum.le` in `nochNichtRechtskraeftigEntschieden1973`: gleichwertig, weil der Fall gleicher Tage vorher als `offen` abgefangen wird. Definitionen ohne Killer: keine. Sätze ohne brechenden Werkzeug-Mutanten: `u7391_art17p2Abs4Satz2_grenzen`, `u7391_art34Abs15Satz1_grenzen`, `u7391_art34Abs15Satz2_grenzen`, `art34_abs15_beispiele` (die Definitionen `art17p2Abs4Satz2`, `art34Abs15Satz1` und `art34Abs15Satz2` haben keinen gültigen Werkzeug-Mutanten) und `u7391_stichtage_gueltig` (prüft nur die Gültigkeit der aufgezählten Kalendertage, keine Definition des Moduls). Für die drei Definitionen zehn Handmutanten (Zusatz, Wirkung, Ereignis, Fenster `nach`, `ab` und `vor`, Regelart); neun getötet, der zehnte (andere Wirkung bei `art34Abs15Satz2`) gleichwertig, weil `Regel.folge` bei einer notwendigen Bedingung nie eine Wirkung liefert. Handmutanten laufen über ein Skript außerhalb des Repositorys (`~/scratch/z18/handmut.py`, Kopien in `~/scratch/mut/z18/hand/`), ohne Protokoll im Repository.

## Nicht modelliert

Nicht abgebildet sind die Übergangsregeln, die ein anderes Gesetz betreffen (JN, EO, ASVG: RIS-Verweise), die Satzreste zur EO und die Verweisungsanpassungen des Art. 34 Abs 13 und 14.
* @nicht-modelliert art8p2/z1: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz; der Text nennt in diesem Artikel keine Bestimmung der ZPO (die Regel liegt im Zielgesetz).
* @nicht-modelliert art8p2/z3: RIS-Verweis ‚betrifft die EO, RGBl. Nr. 79/1896‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art8p2/z4: RIS-Verweis ‚betrifft das ASVG, BGBl. Nr. 189/1955‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z1: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z11: RIS-Verweis ‚betrifft die EO, RGBl. Nr. 79/1896‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z12: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z13: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs5: Satz 1 ist der RIS-Verweis ‚Betrifft die EO‘, Satz 2 ein Satzrest zu einem Exekutionstitel der EO (‚Aufkündigungen … nicht anzuwenden‘) ohne genannte Bestimmung und ohne Stichtagsregel; Übergangsrecht der EO, nicht der ZPO.
* @nicht-modelliert art34/t1/satz1: Anmerkung des RIS: Die Absätze 1 bis 11 betreffen die EO, die Ausgleichsordnung, die Konkursordnung und das Rechtspflegergesetz; keine Bestimmung der ZPO.
* @nicht-modelliert art34/abs13: Verweisungsanpassung ohne Stichtag, Frist oder Betrag: Verweisungen in anderen Bundesgesetzen erhalten ihren Inhalt aus den entsprechenden neuen Bestimmungen; welche Bestimmung ‚entsprechend‘ ist, ist eine Wertung je Verweis (Gegenstand sind Verweise in anderen Gesetzen, nicht die ZPO).
* @nicht-modelliert art34/abs14: Dynamische Verweisung: Verweisungen des Änderungsgesetzes auf Bestimmungen anderer Bundesgesetze gelten in der jeweils geltenden Fassung; keine Zahl, Frist oder Voraussetzung, aus der sich ein Ergebnis berechnen ließe.
* @nicht-modelliert art34/abs15/satz3: Anmerkung des RIS: Abs. 16 betrifft die EO; keine Bestimmung der ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 8 § 2, 8 § 4, 17 § 2 und 34 ZPO (Übergangsbestimmungen 1973 bis 1991) | `u7391_art17p2Abs1Z7_grenzen`, `u7391_art8p2Z2_grenzen`, `u7391_art17p2Abs1Z5_grenzen`, `ferialsachen1983_beispiele`, `bedingterZahlungsbefehl1983_beispiele`, `armenrechtszeugnis1973_beispiele`

namespace AustrianLawLean.ZPO.Uebergang1973Bis1991

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel

/-! ## Regeln -/

/-- **Art 8 § 2 Z 2 (BGBl. Nr. 71/1986):** Art. II Z 5 bis 7, Art. III Z 2 und 4 sowie Art. V des Änderungsgesetzes sind anzuwenden, wenn die Frist zur Einbringung des Rechtsmittels nach dem 28. Februar 1986 zu laufen beginnt: `besteht` für den Beginn der Frist nach dem 28. 2. 1986 (der 28. 2. selbst zählt nicht); sonst ‚nicht geregelt‘. Der Einleitungssatz (Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art8p2/t1/satz1, art8p2/z2 -/
def art8p2Z2 : Regel :=
  { novelle := "BGBl. Nr. 71/1986", ereignis := .fristBeginntZuLaufen, fenster := .nach ⟨1986, 2, 28⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7",
      Bereich.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4",
      Bereich.stelle "BGBl. Nr. 71/1986" "Art. V"] }

/-- **Art 17 § 2 Abs 1 Z 2 (BGBl. Nr. 135/1983):** Art. II Z 8 bis 10, Art. III Z 2 und 3, Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a sowie Art. V Z 14 sind auf Vorgänge anzuwenden, die nach dem 30. April 1983 vorzunehmen sind beziehungsweise vorgenommen werden: `besteht` für Vorgänge nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z2 -/
def art17p2Abs1Z2 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .vorgangVorzunehmen, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. III Z 2 und 3",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 14"] }

/-- **Art 17 § 2 Abs 1 Z 3 (BGBl. Nr. 135/1983):** Art. IV Z 12 bis 16 und 39 sowie Art. X Z 3 sind auf Anträge beziehungsweise Begehren anzuwenden, die nach dem 30. April 1983 gestellt werden: `besteht` für Anträge nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z3 -/
def art17p2Abs1Z3 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .antragGestellt, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. X Z 3"] }

/-- **Art 17 § 2 Abs 1 Z 4 (BGBl. Nr. 135/1983):** Art. IV Z 18 ist auf Schriftsätze anzuwenden, die nach dem 30. April 1983 eingebracht werden: `besteht` für Schriftsätze nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z4 -/
def art17p2Abs1Z4 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .schriftsatzEingebracht, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18"] }

/-- **Art 17 § 2 Abs 1 Z 5 (BGBl. Nr. 135/1983):** Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118 sowie Art. V Z 8, 9 und 11 sind auf Fristen anzuwenden, die vor dem 1. Mai 1983 noch nicht zu laufen begonnen haben, also auf Fristen, die am oder nach dem 1. Mai 1983 zu laufen beginnen: `besteht` für den Beginn der Frist am oder nach dem 1. 5. 1983 (der 30. 4. 1983 zählt nicht, der 1. 5. 1983 zählt); sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z5 -/
def art17p2Abs1Z5 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .fristBeginntZuLaufen, fenster := .ab ⟨1983, 5, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 8, 9 und 11"] }

/-- **Art 17 § 2 Abs 1 Z 6 (BGBl. Nr. 135/1983):** Art. II Z 13 und 54 lit. a, Art. IV Z 38, 54, 58, 72 lit. b, 106 und 112 sowie Art. VIII Z 1 sind anzuwenden, wenn der betreffende Beschluss nach dem 30. April 1983 gefasst wird (§ 416 Abs 2 ZPO): `besteht` für Beschlüsse nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z6 -/
def art17p2Abs1Z6 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .beschlussGefasst, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 38, 54, 58, 72 lit. b, 106 und 112",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. VIII Z 1"] }

/-- **Art 17 § 2 Abs 1 Z 7 (BGBl. Nr. 135/1983):** Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120, Art. V Z 22, Art. VI Z 4 lit. b und 7, Art. IX Z 5 und 6 sowie Art. XII Z 5 sind anzuwenden, wenn die Frist zur Einbringung des Rechtsmittels beziehungsweise des Rechtsbehelfs (im Fall des Art. IV Z 19 lit. b auch des sonstigen Schriftsatzes) nach dem 30. April 1983 zu laufen beginnt: `besteht` für den Fristbeginn nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z7 -/
def art17p2Abs1Z7 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .fristBeginntZuLaufen, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 22",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. VI Z 4 lit. b und 7",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IX Z 5 und 6",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. XII Z 5"] }

/-- **Art 17 § 2 Abs 1 Z 8 (BGBl. Nr. 135/1983):** Art. IV Z 94, 96 bis 102, 108 und 113 bis 116, Art. V Z 5 und 6, Art. VII, Art. IX Z 4, 7 und 8 sowie Art. XII Z 6 sind anzuwenden, wenn die Entscheidung der II. Instanz nach dem 30. April 1983 gefällt wird (§ 416 Abs 2 ZPO): `besteht` für Entscheidungen zweiter Instanz nach dem 30. 4. 1983; sonst ‚nicht geregelt‘ (das RIS trennt den Satz mitten in ‚der II. Instanz‘: Satz 1 und Satz 2). Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z8/satz1, art17p2/abs1/z8/satz2 -/
def art17p2Abs1Z8 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .entscheidungZweiterInstanz, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 5 und 6",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. VII",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IX Z 4, 7 und 8",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. XII Z 6"] }

/-- **Art 17 § 2 Abs 1 Z 9 (BGBl. Nr. 135/1983):** Art. IV Z 103 und 117 sind anzuwenden, wenn die Entscheidung des Obersten Gerichtshofs nach dem 30. April 1983 gefällt wird (§ 416 Abs 2 ZPO): `besteht` für Entscheidungen des OGH nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z9 -/
def art17p2Abs1Z9 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .entscheidungObersterGerichtshof, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117"] }

/-- **Art 17 § 2 Abs 1 Z 10 (BGBl. Nr. 135/1983):** Art. III Z 4, Art. IV Z 126 und 128 bis 132 sind anzuwenden, wenn der Schiedsspruch nach dem 30. April 1983 gefällt wird: `besteht` für Schiedssprüche nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z10 -/
def art17p2Abs1Z10 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .schiedsspruchGefaellt, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. III Z 4",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 126 und 128 bis 132"] }

/-- **Art 17 § 2 Abs 2 Satz 1 (BGBl. Nr. 135/1983):** Art. II Z 51 bis 53 und 54 lit. b sowie Art. IV Z 32 bis 35 sind nach dem 30. April 1983 auch auf Verfahren anzuwenden, die vorher anhängig geworden sind: `besteht` für Tage nach dem 30. 4. 1983, gleichgültig, wann das Verfahren anhängig wurde (die Regel knüpft nicht an die Anhängigkeit an, das Modell hat dafür keine Eingabe); sonst ‚nicht geregelt‘.
    * @key art17p2/abs2/satz1 -/
def art17p2Abs2Satz1 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .stichtag, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IV Z 32 bis 35"] }

/-- **Art 17 § 2 Abs 3 (BGBl. Nr. 135/1983):** Die §§ 448 bis 453a ZPO in der Fassung des Art. IV Z 75 sind, wenn die Klage vor dem 1. Jänner 1986 bei Gericht eingelangt ist, nur dann anzuwenden, wenn der Kläger in der Klage die Erlassung eines bedingten Zahlungsbefehls beantragt (notwendige Bedingung): bei einer Klage vor dem 1. 1. 1986 ohne diesen Antrag `ausgeschlossen`, mit dem Antrag folgt allein nichts (‚nicht geregelt‘); bei einer Klage am oder nach dem 1. 1. 1986 sagt die Bestimmung nichts. Die Voraussetzung (Antrag auf bedingten Zahlungsbefehl) ist die Wertung.
    * @key art17p2/abs3 -/
def art17p2Abs3 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .klageEingelangt, fenster := .vor ⟨1986, 1, 1⟩,
    art := .zusatzNotwendig, zusatz := .voraussetzung, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.von "ZPO" 448 "" 453 "a"] }

/-- **Art 17 § 2 Abs 4 Satz 1 (BGBl. Nr. 135/1983):** Auf Verfahren, die über den 30. April 1983 hinaus als Bagatellverfahren (§§ 448 ff. ZPO in der geltenden Fassung) zu führen sind, sind die §§ 464 Abs. 2, 501 und 521 Abs. 2 ZPO weiterhin in der geltenden Fassung anzuwenden: `besteht` (die bisherige Fassung bleibt anzuwenden), wenn das Verfahren über den 30. 4. 1983 hinaus als Bagatellverfahren zu führen ist (Wertung `ja`); `nein`: ‚nicht geregelt‘; `offen`: `offen`.
    * @key art17p2/abs4/satz1 -/
def art17p2Abs4Satz1 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .stichtag, fenster := .ohneStichtag,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .bisherigesRechtAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some 2),
      Bereich.p "ZPO" 501,
      Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some 2)] }

/-- **Art 17 § 2 Abs 4 Satz 2 (BGBl. Nr. 135/1983):** Soweit Art. II EGZPO auf die Bestimmungen über das Bagatellverfahren verweist, sind diese weiterhin in der geltenden Fassung anzuwenden: `besteht` (bisherige Fassung), wenn die Verweisung des Art. II EGZPO auf die Bestimmungen über das Bagatellverfahren vorliegt (Wertung `ja`); sonst ‚nicht geregelt‘. Die Bestimmungen über das Bagatellverfahren sind die §§ 448 ff. ZPO (so Satz 1); Satz 2 nennt sie nicht einzeln, das Modell führt sie als Stelle.
    * @key art17p2/abs4/satz2 -/
def art17p2Abs4Satz2 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .stichtag, fenster := .ohneStichtag,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .bisherigesRechtAnzuwenden,
    bereiche :=
      [Bereich.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)"] }

/-- **Art 17 § 2 Abs 6 (BGBl. Nr. 135/1983):** Im Übrigen ist das Bundesgesetz auf Verfahren anzuwenden, in denen die Klage beziehungsweise der Antrag auf Einleitung des Verfahrens nach dem 30. April 1983 bei Gericht eingelangt ist: `besteht` für Klagen oder Anträge nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. ‚Im Übrigen‘ ist der Rest, den die Ziffern des Abs 1 und die Absätze 2 bis 5 nicht anders regeln; welche Bestimmung vorgeht, rechnet das Modell nicht (Eingabe `Bereich`: das ganze Änderungsgesetz).
    * @key art17p2/abs6 -/
def art17p2Abs6 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .klageEingelangt, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 135/1983"] }

/-- **Art 34 Abs 12 Satz 1 (BGBl. Nr. 628/1991):** Art. XXXI Z 1 ist auf Verfahren anzuwenden, in denen die Klage nach dem 29. Februar 1992 bei Gericht angebracht wird: `besteht` für Klagen nach dem 29. 2. 1992 (der 29. 2. 1992 selbst zählt nicht, 1992 ist ein Schaltjahr); sonst ‚nicht geregelt‘.
    * @key art34/abs12/satz1 -/
def art34Abs12Satz1 : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .klageAngebracht, fenster := .nach ⟨1992, 2, 29⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1"] }

/-- **Art 34 Abs 12 Satz 2 (BGBl. Nr. 628/1991):** Art. XXXI Z 2 ist anzuwenden, wenn das Datum der Entscheidung über das Rechtsmittel nach dem 29. Februar 1992 liegt: `besteht` für Entscheidungen über das Rechtsmittel nach dem 29. 2. 1992; sonst ‚nicht geregelt‘.
    * @key art34/abs12/satz2 -/
def art34Abs12Satz2 : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .entscheidungAufRechtsmittel, fenster := .nach ⟨1992, 2, 29⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2"] }

/-- **Art 34 Abs 15 Satz 1 (BGBl. Nr. 628/1991):** Verordnungen nach dem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden: `besteht` die Befugnis für Verordnungen, die nach dem Kundmachungstag erlassen werden (der Kundmachungstag selbst zählt nicht); sonst ‚nicht geregelt‘. Der Kundmachungstag steht nicht im Text und ist Eingabe (Parameter `kundmachungAm`).
    * @key art34/abs15/satz1 -/
def art34Abs15Satz1 (kundmachungAm : Datum) : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .verordnungErlassenOderMassnahmeGetroffen, fenster := .nach kundmachungAm,
    art := .anordnung, zusatz := .keiner, wirkung := .befugnis,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 628/1991"] }

/-- **Art 34 Abs 15 Satz 2 (BGBl. Nr. 628/1991):** Die Verordnungen dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten (notwendige Bedingung): Eine Verordnung, die vor dem Inkrafttreten des Bundesgesetzes in Kraft tritt, ist `ausgeschlossen`; am oder nach dem Inkrafttreten folgt allein nichts (‚nicht geregelt‘). Das Inkrafttreten steht nicht in diesem Artikel und ist Eingabe (Parameter `inkrafttretenAm`).
    * @key art34/abs15/satz2 -/
def art34Abs15Satz2 (inkrafttretenAm : Datum) : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .wirksamkeitGesetzt, fenster := .ab inkrafttretenAm,
    art := .notwendig, zusatz := .keiner, wirkung := .wirksamAb,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 628/1991"] }

/-- **Art 8 § 4 (BGBl. I Nr. 569/1973):** Hat eine Partei vor dem Inkrafttreten des Bundesgesetzes die Bewilligung des Armenrechts beantragt und ist darüber in diesem Zeitpunkt noch nicht rechtskräftig entschieden, so ist das vorgelegte Armenrechtszeugnis als Vermögensbekenntnis nach § 66 ZPO in der Fassung des Art. II anzusehen: `besteht` für einen Antrag vor dem Inkrafttreten (der Tag des Inkrafttretens zählt nicht), wenn zu diesem Zeitpunkt noch nicht rechtskräftig entschieden war (Wertung); sonst ‚nicht geregelt‘. Das Inkrafttreten steht nicht in diesem Artikel und ist Eingabe (Parameter `inkrafttretenAm`); die Wertung bildet `nochNichtRechtskraeftigEntschieden1973`.
    * @key art8p4/t1 -/
def art8p4Regel (inkrafttretenAm : Datum) : Regel :=
  { novelle := "BGBl. I Nr. 569/1973", ereignis := .antragGestellt, fenster := .vor inkrafttretenAm,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .alsVermoegensbekenntnisAnzusehen,
    bereiche :=
      [Bereich.p "ZPO" 66] }

/-! ## Besondere Funktionen -/

/-- Ob zum Zeitpunkt des Inkrafttretens noch nicht rechtskräftig über den Antrag entschieden war (Art 8 § 4): `ja`, wenn keine rechtskräftige Entscheidung vorliegt oder sie erst nach dem Inkrafttreten liegt; `nein`, wenn sie davor liegt; `offen` am Tag des Inkrafttretens selbst (der Text sagt nicht, ob die Entscheidung an diesem Tag vor oder nach dem Zeitpunkt liegt).
    * @key art8p4/t1 -/
def nochNichtRechtskraeftigEntschieden1973 (inkrafttretenAm : KalenderTag) (rechtskraeftigEntschiedenAm : Option KalenderTag) : Wertung :=
  match rechtskraeftigEntschiedenAm with
  | none => .ja
  | some d => if d.1 = inkrafttretenAm.1 then .offen else Wertung.ofBool (Datum.lt inkrafttretenAm.1 d.1)

/-- **Art 8 § 4 (BGBl. I Nr. 569/1973):** Das vorgelegte Armenrechtszeugnis ist als Vermögensbekenntnis nach § 66 ZPO anzusehen, wenn der Antrag vor dem Inkrafttreten gestellt wurde und zu diesem Zeitpunkt noch nicht rechtskräftig entschieden war: `besteht`, wenn beides gilt; ‚nicht geregelt‘, wenn der Antrag nicht davor gestellt wurde oder schon entschieden war; `offen` am Tag des Inkrafttretens als Tag der Entscheidung. Das Inkrafttreten ist Eingabe.
    * @key art8p4/t1 -/
def armenrechtszeugnisAlsVermoegensbekenntnis1973 (inkrafttretenAm antragGestelltAm : KalenderTag) (rechtskraeftigEntschiedenAm : Option KalenderTag) : Ausgang :=
  (art8p4Regel inkrafttretenAm.1).geltung (zpo 66) .antragGestellt antragGestelltAm
    (nochNichtRechtskraeftigEntschieden1973 inkrafttretenAm rechtskraeftigEntschiedenAm)

/-- **Art 17 § 2 Abs 2 Satz 2 (BGBl. Nr. 135/1983):** Verfügungen, mit denen vor dem 1. Mai 1983 Sachen zu Ferialsachen erklärt worden sind, verlieren mit dem 1. Mai 1983 ihre Wirksamkeit: `besteht` (Wirksamkeit verloren) für eine Verfügung vor dem 1. 5. 1983 am oder nach dem 1. 5. 1983; davor und für Verfügungen am oder nach dem 1. 5. 1983 ‚nicht geregelt‘ (der Text sagt nur, wann die früheren Verfügungen enden).
    * @key art17p2/abs2/satz2 -/
def ferialsacheVerfuegungVerliertWirksamkeit1983 (verfuegtAm t : KalenderTag) : Ausgang :=
  folgeWenn (Wertung.ofBool (Datum.lt verfuegtAm.1 ⟨1983, 5, 1⟩ && Datum.le ⟨1983, 5, 1⟩ t.1))

/-! ## Beispiele und Sätze -/

/-- Grenzfälle zu Art 8 § 2 Z 2 (BGBl. Nr. 71/1986): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art8p2Z2_grenzen :
    art8p2Z2.geltung (.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7") .fristBeginntZuLaufen (kt 1986 2 28) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7") .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.folge (.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7") .fristBeginntZuLaufen (kt 1986 3 1) .nein = some .neueFassungAnzuwenden ∧
    art8p2Z2.folge (.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7") .fristBeginntZuLaufen (kt 1986 2 28) .nein = none ∧
    art8p2Z2.geltung (.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7") .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4") .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (.stelle "BGBl. Nr. 71/1986" "Art. V") .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (.stelle "BGBl. Nr. 71/1986" "Art. II Z 5 bis 7") .klageEingelangt (kt 1986 3 1) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 2 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z2_grenzen :
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z2.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 2 und 3") .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a") .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 14") .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vorgangVorzunehmen (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 3 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z3_grenzen :
    art17p2Abs1Z3.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39") .antragGestellt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z3.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39") .antragGestellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z3.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39") .antragGestellt (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z3.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39") .antragGestellt (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z3.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39") .antragGestellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z3.geltung (.stelle "BGBl. Nr. 135/1983" "Art. X Z 3") .antragGestellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z3.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 12 bis 16 und 39") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragGestellt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 4 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z4_grenzen :
    art17p2Abs1Z4.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18") .schriftsatzEingebracht (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z4.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18") .schriftsatzEingebracht (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z4.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18") .schriftsatzEingebracht (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z4.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18") .schriftsatzEingebracht (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z4.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18") .schriftsatzEingebracht (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z4.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 18") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z4.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schriftsatzEingebracht (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 5 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z5_grenzen :
    art17p2Abs1Z5.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118") .fristBeginntZuLaufen (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z5.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z5.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118") .fristBeginntZuLaufen (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z5.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118") .fristBeginntZuLaufen (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z5.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z5.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 8, 9 und 11") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z5.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z5.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 6 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z6_grenzen :
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z6.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z6.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 38, 54, 58, 72 lit. b, 106 und 112") .beschlussGefasst (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. VIII Z 1") .beschlussGefasst (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z6.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .beschlussGefasst (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 7 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z7_grenzen :
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120") .fristBeginntZuLaufen (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120") .fristBeginntZuLaufen (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z7.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120") .fristBeginntZuLaufen (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 22") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. VI Z 4 lit. b und 7") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IX Z 5 und 6") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. XII Z 5") .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z7.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 8 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z8_grenzen :
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116") .entscheidungZweiterInstanz (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z8.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116") .entscheidungZweiterInstanz (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 5 und 6") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. VII") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IX Z 4, 7 und 8") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. XII Z 6") .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 94, 96 bis 102, 108 und 113 bis 116") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z8.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 9 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z9_grenzen :
    art17p2Abs1Z9.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117") .entscheidungObersterGerichtshof (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z9.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117") .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z9.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117") .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z9.folge (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117") .entscheidungObersterGerichtshof (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z9.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117") .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z9.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 103 und 117") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z9.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 10 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z10_grenzen :
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z10.folge (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z10.folge (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 126 und 128 bis 132") .schiedsspruchGefaellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z10.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schiedsspruchGefaellt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 2 Satz 1 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs2Satz1_grenzen :
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs2Satz1.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs2Satz1.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 4 30) .nein = none ∧
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. IV Z 32 bis 35") .stichtag (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs2Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 3 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs3_grenzen :
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1986 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs3.folge (zpo 448) .klageEingelangt (kt 1985 12 31) .ja = none ∧
    art17p2Abs3.folge (zpo 448) .klageEingelangt (kt 1986 1 1) .ja = none ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpoZ 453 "a") .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 447) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 454) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 448) .klageAngebracht (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .nein = .ausgeschlossen ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .offen = .offen ∧
    (art17p2Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 448) = true ∧
    (art17p2Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 453 "a") = true ∧
    (art17p2Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 447) = false ∧
    (art17p2Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 454) = false ∧
    art17p2Abs3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageEingelangt (kt 1986 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 4 Satz 1 (BGBl. Nr. 135/1983) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs4Satz1_grenzen :
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz1.folge (zpoAbs 464 2) .stichtag (kt 2020 1 1) .ja = some .bisherigesRechtAnzuwenden ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz1.geltung (zpo 501) .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz1.geltung (zpoAbs 521 2) .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 3) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpo 464) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpoAbs 521 3) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpo 521) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .klageEingelangt (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .nein = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .offen = .offen ∧
    (art17p2Abs4Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 464 2) = true ∧
    (art17p2Abs4Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 464 2) = true ∧
    (art17p2Abs4Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 463 2) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 465 2) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 464 3) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 464) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 501) = true ∧
    (art17p2Abs4Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 501) = true ∧
    (art17p2Abs4Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 500) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 502) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 521 2) = true ∧
    (art17p2Abs4Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 521 2) = true := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 4 Satz 1 (BGBl. Nr. 135/1983) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs4Satz1_grenzen2 :
    (art17p2Abs4Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 520 2) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 522 2) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 521 3) = false ∧
    (art17p2Abs4Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 521) = false ∧
    art17p2Abs4Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 4 Satz 2 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs4Satz2_grenzen :
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz2.folge (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .ja = some .bisherigesRechtAnzuwenden ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .klageEingelangt (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .nein = .nichtGeregelt ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .offen = .offen ∧
    art17p2Abs4Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 6 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs6_grenzen :
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6.folge (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs6.folge (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 4 30) .nein = none ∧
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageAngebracht (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 12 Satz 1 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs12Satz1_grenzen :
    art34Abs12Satz1.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1") .klageAngebracht (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz1.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1") .klageAngebracht (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz1.folge (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1") .klageAngebracht (kt 1992 3 1) .nein = some .neueFassungAnzuwenden ∧
    art34Abs12Satz1.folge (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1") .klageAngebracht (kt 1992 2 29) .nein = none ∧
    art34Abs12Satz1.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1") .klageAngebracht (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz1.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 1") .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    art34Abs12Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 12 Satz 2 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs12Satz2_grenzen :
    art34Abs12Satz2.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2") .entscheidungAufRechtsmittel (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz2.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2") .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz2.folge (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2") .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = some .neueFassungAnzuwenden ∧
    art34Abs12Satz2.folge (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2") .entscheidungAufRechtsmittel (kt 1992 2 29) .nein = none ∧
    art34Abs12Satz2.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2") .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz2.geltung (.stelle "BGBl. Nr. 628/1991" "Art. XXXI Z 2") .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    art34Abs12Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 15 Satz 1 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs15Satz1_grenzen :
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = some .befugnis ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = none ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .klageEingelangt (kt 1992 1 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 15 Satz 2 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs15Satz2_grenzen :
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 2 29) .nein = .ausgeschlossen ∧
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = none ∧
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 2 29) .nein = none ∧
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz2 ⟨1992, 3, 1⟩).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 8 § 4 (BGBl. I Nr. 569/1973): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art8p4Regel_grenzen :
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .ja = .besteht ∧
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (zpo 66) .antragGestellt (kt 1974 1 1) .ja = .nichtGeregelt ∧
    (art8p4Regel ⟨1974, 1, 1⟩).folge (zpo 66) .antragGestellt (kt 1973 12 31) .ja = some .alsVermoegensbekenntnisAnzusehen ∧
    (art8p4Regel ⟨1974, 1, 1⟩).folge (zpo 66) .antragGestellt (kt 1974 1 1) .ja = none ∧
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .ja = .besteht ∧
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (zpo 66) .klageEingelangt (kt 1973 12 31) .ja = .nichtGeregelt ∧
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .nein = .nichtGeregelt ∧
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .offen = .offen ∧
    ((art8p4Regel ⟨1974, 1, 1⟩).bereiche.getD 0 (.ganz "")).erfasst (zpo 66) = true ∧
    ((art8p4Regel ⟨1974, 1, 1⟩).bereiche.getD 0 (.ganz "")).erfasst (zpo 66) = true ∧
    ((art8p4Regel ⟨1974, 1, 1⟩).bereiche.getD 0 (.ganz "")).erfasst (zpo 65) = false ∧
    ((art8p4Regel ⟨1974, 1, 1⟩).bereiche.getD 0 (.ganz "")).erfasst (zpo 67) = false ∧
    (art8p4Regel ⟨1974, 1, 1⟩).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragGestellt (kt 1974 1 1) .ja = .nichtGeregelt := by decide

/-- Art 8 § 4: Antrag vor dem Inkrafttreten (hier angenommen: 1. 1. 1974), noch nicht entschieden: `besteht`; Antrag am Tag des Inkrafttretens oder danach: ‚nicht geregelt‘; Entscheidung vor dem Inkrafttreten: ‚nicht geregelt‘; Entscheidung am Tag des Inkrafttretens: `offen`; Entscheidung danach: `besteht`. -/
theorem armenrechtszeugnis1973_beispiele :
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 12 31) none = .besteht ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1974 1 1) none = .nichtGeregelt ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 6 1) (some (kt 1973 12 31)) = .nichtGeregelt ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 6 1) (some (kt 1974 1 1)) = .offen ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 6 1) (some (kt 1974 1 2)) = .besteht ∧
    nochNichtRechtskraeftigEntschieden1973 (kt 1974 1 1) none = .ja := by decide

/-- Art 17 § 2 Abs 2 Satz 2: Eine Verfügung vom 30. 4. 1983 verliert ihre Wirksamkeit am 1. 5. 1983 (nicht am 30. 4.); eine Verfügung vom 1. 5. 1983 ist nicht erfasst. -/
theorem ferialsachen1983_beispiele :
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1983 4 30) (kt 1983 5 1) = .besteht ∧
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1983 4 30) (kt 1983 4 30) = .nichtGeregelt ∧
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1983 5 1) (kt 1983 5 2) = .nichtGeregelt ∧
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1982 1 1) (kt 1990 1 1) = .besteht := by decide

/-- Art 17 § 2 Abs 3: Eine Klage vom 31. 12. 1985 ohne bedingten Zahlungsbefehl schließt die §§ 448 bis 453a aus, mit dem Antrag folgt allein nichts; eine Klage vom 1. 1. 1986 ohne den Antrag ist nicht betroffen; eine offene Voraussetzung bleibt `offen`. -/
theorem bedingterZahlungsbefehl1983_beispiele :
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1985 12 31) .nein = .ausgeschlossen ∧
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1986 1 1) .nein = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1985 12 31) .offen = .offen ∧
    art17p2Abs3.geltung (zpo 447) .klageEingelangt (kt 1985 12 31) .nein = .nichtGeregelt := by decide

/-- Art 34 Abs 15 Satz 1: der Kundmachungstag selbst zählt nicht (hier als Beispiel der 31. 12. 1991 angenommen), der folgende Tag ja. -/
theorem art34_abs15_beispiele :
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 ⟨1991, 12, 31⟩).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht := by decide

/-- Alle Stichtage der Regeln dieses Moduls sind gültige Kalendertage (5 verschiedene). -/
theorem u7391_stichtage_gueltig :
    (Datum.gueltig ⟨1983, 4, 30⟩ = true) ∧
    (Datum.gueltig ⟨1983, 5, 1⟩ = true) ∧
    (Datum.gueltig ⟨1986, 1, 1⟩ = true) ∧
    (Datum.gueltig ⟨1986, 2, 28⟩ = true) ∧
    (Datum.gueltig ⟨1992, 2, 29⟩ = true) := by decide

end AustrianLawLean.ZPO.Uebergang1973Bis1991
