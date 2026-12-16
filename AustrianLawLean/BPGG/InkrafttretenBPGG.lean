import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.Grundlagen.Datum

/-!
# Inkrafttreten der Verordnungen und der Novellen (§ 37, § 49, Art. 3 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 37 (`NOR12107032`), § 49 (`NOR40277600`), Art. 3 (`NOR12107058`).

Das Modul erfasst die Inkrafttretensbestimmungen des BPGG: die Vorgabe für Verordnungen (§ 37: erlassbar ab dem der Kundmachung folgenden Tag, in Kraft frühestens am 1. Juli 1993), die vierzig Absätze des § 49 mit den Inkraft- und Außerkrafttretenszeitpunkten der Novellen von 1996 bis 2026 und die Schlussbestimmung des Stammgesetzes (Art. 3 Z 1 bis 5 des Bundespflegegeldgesetzes, BGBl. Nr. 110/1993). Jeder Zeitpunkt ist ein Wert der Form ‚fester Tag‘, ‚mit Ablauf des Tages‘ (wirksam am Tag danach), ‚am auf die Kundmachung folgenden Tag‘, ‚mit Ablauf des Tages der Kundmachung‘, ‚mit Beginn des Beitragszeitraums‘ oder ‚mit einem Ereignis‘. Die Kundmachungstage und die Ereignistage bringt der Aufrufer mit; sie werden nicht erfunden (ohne sie ist das Ergebnis `none` bzw. `offen`).

Die Theoreme prüfen jeden Absatz gegen den Text, mit den Tagen davor, am Tag und danach bei den kundmachungsabhängigen Absätzen. Welche Paragraphen die Absätze betreffen, steht nur in den Zitaten. Der Absatz 40 (BGBl. I Nr. 32/2026: Ablauf des Tages der Kundmachung) wird mit der Statistik des § 33 Abs 2 Z 17 und 18 verknüpft (`statistikZ17Z18Gelten`; siehe `AustrianLawLean.BPGG.MitwirkungQualitaetBPGG`). Die Absätze 18 und 19 sowie 26 Satz 2 und Abs 4 sind Außerkrafttreten.

Zitate:
* **§ 37 BPGG:**
  * § 37: „Verordnungen auf Grund dieses Bundesgesetzes können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden; sie dürfen frühestens mit 1. Juli 1993 in Kraft gesetzt werden.“
* **§ 49 BPGG:**
  * § 49 Abs 1: „§ 4 Abs. 1, § 5, § 9 Abs. 1 und Abs. 3 Z 2, § 12, § 13 Abs. 1, § 14a, § 17, § 25 Abs. 1, § 32 und § 47 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 treten mit 1. Mai 1996 in Kraft.“
  * § 49 Abs 2: „§ 3 Abs. 1 Z 4 und 8, § 3 Abs. 2 bis 6, § 4 Abs. 2 bis 4, § 4a samt Überschrift, § 6 Abs. 2 Z 5, § 7 zweiter Satz, § 9, § 11 Abs. 3, § 12, § 18 Abs. 2 bis 4, § 20 Abs. 1, § 22 Abs. 1 Z 3, 5 bis 9, § 24, § 25, § 25a samt Überschrift, § 27 Abs. 4 und 5, § 33 Abs. 4 und § 48 in der Fassung des Bundesgesetzes BGBl. I Nr. 111/1998 treten mit 1. Jänner 1999 in Kraft.“
  * § 49 Abs 3 Satz 1: „Es treten in Kraft:“
  * § 49 Abs 3 Z 1: „mit 1. Juli 2001 die §§ 3 Abs. 1 Z 4 lit. l, 4 Abs. 1, 4a Abs. 1, 11 Abs. 7, 12 Abs. 3 Z 2 und Abs. 5, 16 Abs. 4 und 5, 22 Abs. 1 Z 3 und 5 und 7a, 33 Abs. 3 und der 6a. Abschnitt samt Überschrift in der Fassung des BGBl. I Nr. 69/2001;“
  * § 49 Abs 3 Z 2: „mit 1. Jänner 2002 die §§ 5, 7, 18 Abs. 4, 44 Abs. 2, 46 Abs. 1, 47 Abs. 1 und 47a in der Fassung des BGBl. I Nr. 69/2001.“
  * § 49 Abs 4: „§ 29 samt Überschrift tritt mit Ablauf des 30. Juni 2001 außer Kraft.“
  * § 49 Abs 5: „Der 3a. Abschnitt samt Überschrift und § 22 Abs. 1 Z 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 treten mit 1. Jänner 2004 in Kraft.“
  * § 49 Abs 6: „§ 22 Abs. 1 Z 7a., § 23 Abs. 3 und 4 sowie § 34 Abs. 2 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2003 treten mit dem Zeitpunkt, mit dem die ÖBB-Dienstleistungs Gesellschaft mbH ihre Tätigkeit aufnimmt, in Kraft.“
  * § 49 Abs 7: „§ 5, § 44 Abs. 5 und § 47 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 136/2004 treten mit 1. Jänner 2005 in Kraft.“
  * § 49 Abs 8: „§ 12 Abs. 1 Z 1 und Abs. 3 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 132/2005 tritt mit 1. Jänner 2006 in Kraft.“
  * § 49 Abs 9: „§ 22 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 89/2006 tritt mit 1. Jänner 2007 in Kraft.“
  * § 49 Abs 10: „§ 12 Abs. 3 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 31/2007 tritt mit 1. Juli 2007 in Kraft.“
  * § 49 Abs 11: „§§ 12 Abs. 3 Z 1, 21b und 25a Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2007 treten mit 1. Juli 2007 in Kraft.“
  * § 49 Abs 12: „§ 21b Abs. 2 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 51/2007 tritt mit 1. Juli 2007 in Kraft.“
  * § 49 Abs 13: „§ 4 Abs. 3 bis 7, § 5, § 13 Abs. 1, § 21a Abs. 1 Z 1, § 44 Abs. 6, § 47 Abs. 1 und 5 und § 48a in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2008 treten mit 1. Jänner 2009 in Kraft.“
  * § 49 Abs 14: „(Verfassungsbestimmung) § 22 Abs. 1 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2008 tritt mit 1. Jänner 2009 in Kraft.“
  * § 49 Abs 15: „§ 34 samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 147/2009 tritt mit 1. Jänner 2010 in Kraft.“
  * § 49 Abs 16 Satz 1: „Es treten in Kraft:“
  * § 49 Abs 16 Z 1: „mit 1. Jänner 2011 der § 4 Abs. 2, § 5, § 12 Abs. 1 Z 1 und Z 3 sowie Abs. 6, § 23 Abs. 3 sowie § 48b Abs. 1 bis 4 samt Überschrift in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010;“
  * § 49 Abs 16 Z 2: „mit 1. Juli 2011 der § 22 Abs. 1 Z 1 und 2 sowie § 23 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010;“
  * § 49 Abs 16 Z 3: „mit 1. Jänner 2012 der § 17, § 22 Abs. 1 Z 7a, § 23 Abs. 3a, 3b, 3c, 3d und 4 sowie § 48b Abs. 5 in der Fassung des Budgetbegleitgesetzes 2011 BGBl. I Nr. 111/2010;“
  * § 49 Abs 16 Z 4: „mit 1. Juli 2012 der § 33 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010.“
  * § 49 Abs 17 Satz 1: „Das Inhaltsverzeichnis 1. Teil, § 3 Abs. 1 Z 9, §§ 3a und 3b, § 6 Abs. 2 Z 3 bis 5, § 6 Abs. 3, § 6 Abs. 4, § 9 Abs. 1, § 12 Abs. 2, § 13 Abs. 3, § 14a Abs. 3, § 17 Abs. 3, § 22 Abs. 1 Z 3 bis 5, § 23 Abs. 5, § 25 Abs. 1 erster Satz, § 27 Abs. 4, § 33 Abs. 3 bis 6, § 34 Abs. 1 und 2, § 36a und § 48c samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2011 treten mit 1. Jänner 2012 in Kraft.“
  * § 49 Abs 17 Satz 2: „Gleichzeitig treten die die Angelegenheiten des Pflegegeldwesens regelnden landesgesetzlichen Bestimmungen sowie die auf Grund dieser Gesetze ergangenen Verordnungen außer Kraft, wobei diese auf die anhängigen Verfahren gemäß § 48c Abs. 4 und 10 weiterhin anzuwenden sind.“
  * § 49 Abs 18: „(Verfassungsbestimmung) Artikel I samt Überschrift tritt mit Ablauf des 31. Dezember 2011 außer Kraft.“
  * § 49 Abs 19: „Die Überschrift … Artikel II … , § 14 und § 22 Abs. 1 Z 6, 7, 8 und 9 treten mit Ablauf des 31. Dezember 2011 außer Kraft.“
  * § 49 Abs 20: „Organisatorische und personelle Maßnahmen sowie Durchführungsmaßnahmen, die für die Vollziehung dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2011 erforderlich sind, können von dem der Kundmachung des Bundesgesetzes BGBl. I Nr. 58/2011 folgenden Tag an gesetzt werden.“
  * § 49 Abs 21 Satz 1: „Es treten in Kraft:“
  * § 49 Abs 21 Z 1: „mit 1. Jänner 2013 § 18 Abs. 1a und § 18a Abs. 5 letzter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013;“
  * § 49 Abs 21 Z 2: „mit 1. Jänner 2014 § 3 Abs. 1 Z 9 und 10, § 3a Abs. 2 Z 3 und Abs. 3 Z 4, § 6 Abs. 4 letzter Satz, § 22 Abs. 1 Z 5 sowie § 25a Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013.“
  * § 49 Abs 22: „Die §§ 6 Abs. 5, 21 Abs. 2 und 24 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 49 Abs 23: „Das Inhaltsverzeichnis 1. Teil, § 6 Abs. 2 und 3, § 17 Abs. 3, der 3b. Abschnitt samt Überschrift, § 22 Abs. 1, § 23 Abs. 3, 3a und 3b, § 33 Abs. 4, § 34 Abs. 2 und § 48d samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 49 Abs 24: „§ 21c Abs. 1 erster Satz und Abs. 3a, § 21d Abs. 2 Z 3 und § 21e Abs. 6 Z 2 in der Fassung des Budgetbegleitgesetzes 2014, BGBl. I Nr. 40/2014, treten mit 1. Juli 2014 in Kraft.“
  * § 49 Abs 25 Satz 1: „Es treten in Kraft:“
  * § 49 Abs 25 Z 1: „mit 1. Jänner 2015 das Inhaltsverzeichnis 1. Teil, die §§ 3 Abs. 1 Z 2, 3a Abs. 1, 4 Abs. 2, 21b Abs. 6 bis 12, 21c Abs. 4, 26 Abs. 1 Z 3 und 4, 33a, 33d und 33e samt Überschrift sowie 48f samt Überschrift;“
  * § 49 Abs 25 Z 2: „mit 1. Jänner 2016 die §§ 5, 44 Abs. 7 und 47 Abs. 1 letzter Satz.“
  * § 49 Abs 26 Satz 1: „§ 21a Abs. 5, 6 und 7, § 21b Abs. 7, 8, 10 und 11, § 21e Abs. 5 und 6, § 32 samt Überschrift, § 33, § 33a Abs. 3 und 4 sowie § 45 in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018, BGBl. I Nr. 32/2018, treten mit 25. Mai 2018 in Kraft.“
  * § 49 Abs 26 Satz 2: „§ 21b Abs. 12 tritt mit Ablauf des 24. Mai 2018 außer Kraft.“
  * § 49 Abs 27: „§ 10, § 16 Abs. 4, § 18 Abs. 1 und 1a erster Satz, § 25 Abs. 2 erster Satz, § 25a Abs. 1 erster Satz und § 33b Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2018 treten mit 1. Juli 2018 in Kraft.“
  * § 49 Abs 28: „Die §§ 5 und 44 Abs. 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 80/2019 treten mit 1. Jänner 2020 in Kraft.“
  * § 49 Abs 29: „§ 9a und § 9b in der Fassung des Bundesgesetzes BGBl. I Nr. 48/2021 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49 Abs 30: „§ 33 Abs. 7 und 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 48/2021 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49 Abs 31: „§ 21b Abs. 7 Z 1 lit. d und § 33c Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 164/2021 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49 Abs 32: „§ 21b Abs. 9a, § 21b Abs. 9b, § 33 Abs. 7, § 33 Abs. 8 sowie § 48d Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 251/2021 treten mit 1. Jänner 2022 in Kraft.“
  * § 49 Abs 33: „Das Inhaltsverzeichnis 1. Teil … , § 7 zweiter Satz, § 21a Abs. 1, § 21b Abs. 9a, § 21c Abs. 1, § 21d Abs. 2 Z 1, § 21d Abs. 3, § 21e Abs. 7, § 21f Abs. 1 zweiter Satz, § 21g … , § 21f Abs. 2 sowie § 44 Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 129/2022 treten mit 1. Jänner 2023 in Kraft.“
  * § 49 Abs 34: „Das Inhaltsverzeichnis 1. Teil, § 21a Abs. 1 Z 2, die Bezeichnung des 3c. Abschnitt, § 21g samt Überschrift, § 21h samt Überschrift, § 48g Abs. 7 und 8 sowie § 48h samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 213/2022 treten mit 1. Juli 2023 in Kraft.“
  * § 49 Abs 35: „§ 21h Abs. 2, § 21h Abs. 6 Z 2, § 21h Abs. 9, § 21h Abs. 11, § 26 Abs. 1 Z 1 und 2 sowie § 48g Abs. 9 und 10 in der Fassung des Bundesgesetzes BGBl. I Nr. 65/2023 treten mit 1. Juli 2023 in Kraft.“
  * § 49 Abs 36: „§ 21c Abs. 3b sowie § 21d Abs. 2 Z 6 und 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2023 treten mit 1. November 2023 in Kraft.“
  * § 49 Abs 37: „§ 21g Abs. 3 letzter Satz, § 21g Abs. 8, § 21h Abs. 1 erster Satz, § 21h Abs. 2 Z 2 letzter Satz, § 21h Abs. 3, § 48g Abs. 11 bis 13 sowie § 48h Abs. 1 Z 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2023 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49 Abs 38: „§ 48d Abs. 3 tritt gleichzeitig mit dem Inkrafttreten des Finanzausgleichsgesetzes 2024, BGBl. I Nr. 168/2023 außer Kraft.“
  * § 49 Abs 39: „§ 21b Abs. 2 Z 5 lit. c und Abs. 7a, § 21g Abs. 1 und Abs. 9 erster Satz, § 21h Abs. 1 erster Satz und Abs. 11 erster Satz sowie § 33 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2024 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49 Abs 40: „§ 3 Abs. 1 Z 1 lit. h, § 12 Abs. 1 Z 4, § 18a Abs. 1, § 21g Abs. 2, 3a und 8, § 21h Abs. 3, 6 Z 1 lit. e, 6 Z 2 lit. i und j, 9, 9a und 10, § 22 Abs. 1 Z 1, § 32, § 33 Abs. 1, 2 Z 17 und Z 18, 6a, 7 und 8 sowie § 33a Abs. 3a, 4 und 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 32/2026 treten mit Ablauf des Tages ihrer Kundmachung in Kraft.“
* **Art. 3 BPGG:**
  * Art 3 Z 1: „Dieses Bundesgesetz tritt, soweit im folgenden nichts anderes bestimmt ist, mit 1. Juli 1993 in Kraft.“
  * Art 3 Z 2: „§ 51 Abs. 1 Z 1 lit. a, b, c und d des Allgemeinen Sozialversicherungsgesetzes in der Fassung des Bundesgesetzes BGBl. Nr. 110/1993 treten mit dem Beginn des Beitragszeitraumes Juli 1993 in Kraft.“
  * Art 3 Z 3: „§ 447g Abs. 3 lit. a des Allgemeinen Sozialversicherungsgesetzes in der Fassung des Bundesgesetzes BGBl. Nr. 110/1993 und die §§ 31 Abs. 1 und 31b des Bauern-Sozialversicherungsgesetzes in der Fassung des Bundesgesetzes BGBl. Nr. 110/1993 treten mit 1. Jänner 1993 in Kraft.“
  * Art 3 Z 4: „Organisatorische und personelle Maßnahmen sowie ärztliche Begutachtungen im Zusammenhang mit der Einführung des Pflegegeldes können bereits von dem der Kundmachung dieses Bundesgesetzes folgenden Tag an durchgeführt werden.“
  * Art 3 Z 5: „Mit Inkrafttreten des § 479d Abs. 3 des Allgemeinen Sozialversicherungsgesetzes in der Fassung des Bundesgesetzes BGBl. Nr. 110/1993 tritt die Verordnung des Bundesministeriums für soziale Verwaltung vom 14. August 1967, BGBl. Nr. 303, außer Kraft.“
  * Art 3 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind betraut:“
  * Art 3 Z 1: „hinsichtlich 1. Teil Art. II §§ 23 und 33 Abs. 3 der Bundesminister für Arbeit und Soziales im Einvernehmen mit dem Bundesminister für Finanzen;“
  * Art 3 Z 2: „hinsichtlich 1. Teil Art. II § 21 der Bundesminister für Justiz und der Bundesminister für Finanzen;“
  * Art 3 Z 3: „hinsichtlich aller übrigen Bestimmungen jener Bundesminister, dessen Wirkungsbereich die betreffenden Angelegenheiten umfaßt und die Bundesregierung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 37 und 49 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH; Art. 3 wurde nicht abgefragt (das RIS führt den Artikel unter § 49 und dem Stammgesetz nicht eigens). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft. Es gibt keine Rechtssätze, die hier einzuordnen wären.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt (keine Rechtsprechung abgerufen). Eine Spannung im Gesetzestext selbst: § 21g erscheint in § 49 Abs 33 (1. Jänner 2023) und in Abs 34 (1. Juli 2023), siehe Befunde. Zwei Auffälligkeiten im Wortlaut des § 49 stehen unter den Befunden.

## Befunde

* **§ 21g zweimal (`paragraph21g_beispiele`):** Abs 33 nennt § 21g mit dem Zusatz ‚von der Novelle nicht betroffen‘ und dem 1. Jänner 2023, Abs 34 nennt § 21g samt Überschrift mit dem 1. Juli 2023. `paragraph21gInKraft` liefert vor dem 1. Jänner 2023 `nichtAngeordnet`, ab dem 1. Juli 2023 `angeordnet` und dazwischen `offen`; das Modell löst den Widerspruch nicht auf (Lesart 1: Abs 33 ist ein Redaktionsversehen und Abs 34 maßgeblich; Lesart 2: Abs 33 maßgeblich). Der Zusatz in Abs 33 ist eine Redaktionsanmerkung.
* **Kundmachungsabhängige Absätze (`kundmachung_grenzen`):** Abs 29, 30, 31, 37, 39 gelten am Tag nach der Kundmachung, Abs 40 ‚mit Ablauf des Tages der Kundmachung‘, also ebenfalls ab dem Tag danach; beide Formulierungen ergeben denselben Tag. Ohne bekannten Kundmachungstag bleibt das Ergebnis offen.
* **Ereignisabhängig (`ereignis_beispiele`):** Abs 6 (Aufnahme der Tätigkeit der ÖBB-Dienstleistungs Gesellschaft mbH), Abs 38 (Finanzausgleichsgesetz 2024) und Art 3 Z 5 (§ 479d Abs 3 ASVG) nennen keinen Tag.
* **Rückwirkung im Art 3 Z 3 (`artikel3_tage`):** Die Änderungen im ASVG und im Bauern-Sozialversicherungsgesetz treten am 1. Jänner 1993 in Kraft, also vor dem Stammgesetz (1. Juli 1993).
* **Außerkrafttreten mit Ablauf (`tage_abs_1_bis_15`, `tage_abs_16_bis_28`):** Abs 4 (30. Juni 2001), Abs 18 und 19 (31. Dezember 2011) und Abs 26 Satz 2 (24. Mai 2018) wirken ab dem Tag danach.
* **Abs 26 Satz 2 und Satz 1 am selben Tag (`tage_abs_16_bis_28`):** Das Inkrafttreten (25. Mai 2018) und das Außerkrafttreten des § 21b Abs 12 (mit Ablauf des 24. Mai 2018) fallen auf denselben Wirkungstag.

## Annahmen

**Annahmen:**

* **‚Mit Ablauf des Tages‘ (Abs 4, 18, 19, 26 Satz 2, 40):** Die Wirkung beginnt am Tag danach (0 Uhr).
* **‚Mit dem der Kundmachung folgenden Tag‘ und ‚mit Ablauf des Tages der Kundmachung‘:** Beide gelten als der Tag nach der Kundmachung im Bundesgesetzblatt; der Kundmachungstag kommt vom Aufrufer (nicht erfunden).
* **‚Beginn des Beitragszeitraumes Juli 1993‘ (Art 3 Z 2):** der 1. Juli 1993.
* **Teile eines Absatzes:** Satz 1 mit der Einleitung ‚Es treten in Kraft:‘ ist kein eigener Eintrag; die Ziffern sind die Teile. Bei Abs 17 und 26 sind Satz 1 und Satz 2 die Teile 1 und 2.
* **Welche Paragraphen betroffen sind:** nicht modelliert (nur in den Zitaten); die Tabelle sagt, ab wann die Novelle wirkt, nicht, welche Bestimmungen sie ändert.
* **Verfassungsbestimmungen (Abs 14, Abs 18):** werden wie die anderen Absätze behandelt; die Kennzeichnung steht im Zitat.
* **§ 37:** ‚Kundmachung‘ ist der Tag der Kundmachung des Bundespflegegeldgesetzes (BGBl. Nr. 110/1993); der Tag kommt vom Aufrufer.

## Nicht modelliert

* @nicht-modelliert art3/t1: Vollziehungsklausel (Art 3 Satz 1 und Z 1 bis 3: mit der Vollziehung betraute Bundesminister); Zuständigkeitsnorm ohne Rechtsfolgen für die Anspruchsberechtigten.
* @nicht-modelliert p49/abs17/satz2: Das Außerkrafttreten der landesgesetzlichen Pflegegeldbestimmungen ist in `paragraph49` als Eintrag (17, 2) erfasst; der Nachsatz ‚wobei diese auf die anhängigen Verfahren gemäß § 48c Abs. 4 und 10 weiterhin anzuwenden sind‘ steht im Modul zu § 48c (`AustrianLawLean.BPGG.UebergangLaenderBPGG`).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 491 Mutanten, 473 gültig, 471 getötet, 2 überlebt, 18 ungültig (Fehler in einer Definition). Der erste Lauf hatte 53 Überlebende, fast alle in der Tabelle (Wirkung, Teil und Art des Zeitpunkts eines Eintrags); `tabelle49_aufbau` und `artikel3_aufbau` töten sie.
* Sätze ohne brechenden Mutanten: keine (0 von 12). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `keineKundmachung`, `keinEreignis` (Konstanten ohne Wert, den man ändern könnte), `zusammenfassen` (Mutanten ergeben Typfehler; die Fälle prüft `paragraph21g_beispiele`).
* Überlebende, beide gleichwertig: In `statistikZ17Z18Gelten` ersetzt der Mutant `keinEreignis` durch `keineKundmachung`; beide sind die Funktion, die immer `none` liefert. In `paragraph21gInKraft` ersetzt der Mutant Abs 34 durch Abs 35; beide Absätze nennen den 1. Juli 2023.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37, § 49, Art. 3 BPGG | `jeder_absatz_vorhanden`, `tage_abs_1_bis_15`, `tage_abs_16_bis_28`, `tage_abs_29_bis_40`, `kundmachung_grenzen`, `ereignis_beispiele`

namespace AustrianLawLean.BPGG.InkrafttretenBPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung)

/-- Wann eine Bestimmung wirksam wird, wie sie das Gesetz ausdrückt. -/
inductive Zeitpunkt where
  /-- ‚Mit 1. Jänner 2009 in Kraft‘: wirksam am genannten Tag. -/
  | fest (tag : Datum)
  /-- ‚Mit Ablauf des 30. Juni 2001‘: wirksam ab dem Tag danach. -/
  | mitAblauf (letzterTag : Datum)
  /-- ‚Mit dem der Kundmachung folgenden Tag‘: wirksam am Tag nach der Kundmachung der genannten Novelle. -/
  | folgetagDerKundmachung (bgbl : String)
  /-- ‚Mit Ablauf des Tages der Kundmachung‘: wirksam ab dem Tag danach, also wie der Folgetag der Kundmachung. -/
  | ablaufDesKundmachungstages (bgbl : String)
  /-- ‚Mit dem Beginn des Beitragszeitraumes‘: wirksam am ersten Tag des Monats. -/
  | beitragszeitraum (jahr monat : Nat)
  /-- ‚Mit dem Zeitpunkt, mit dem …‘: ein Ereignis, dessen Tag das Gesetz nicht nennt. -/
  | ereignis (beschreibung : String)
  deriving DecidableEq, Repr

/-- Was an dem Zeitpunkt wirksam wird. -/
inductive Wirkung where
  /-- Die Bestimmung tritt in Kraft. -/
  | inKraft
  /-- Die Bestimmung tritt außer Kraft. -/
  | ausserKraft
  /-- Vorbereitende Maßnahmen können gesetzt werden (kein Inkrafttreten). -/
  | massnahmen
  deriving DecidableEq, Repr

/-- Ein Eintrag der Inkrafttretensbestimmung: Absatz (oder Ziffer im Art 3), Teil (Ziffer oder Satz; 0, wenn der Absatz nur eine Aussage hat), Wirkung, Zeitpunkt. -/
structure Eintrag where
  /-- Absatz des § 49 (oder Ziffer des Art 3). -/
  nummer : Nat
  /-- Ziffer oder Satz innerhalb des Absatzes, 0 ohne Unterteilung. -/
  teil : Nat
  /-- In Kraft, außer Kraft oder vorbereitende Maßnahmen. -/
  wirkung : Wirkung
  /-- Der Zeitpunkt. -/
  zeitpunkt : Zeitpunkt
  deriving DecidableEq, Repr

/-- Der Tag, ab dem der Zeitpunkt wirkt. `kundmachung` liefert zu einer Novelle den Tag ihrer Kundmachung, `ereignis` den Tag eines Ereignisses; ohne diese Tage `none`
(keine erfundenen Tage).
@key p49 -/
def wirksamAb (z : Zeitpunkt) (kundmachung ereignis : String → Option Datum) : Option Datum :=
  match z with
  | .fest d => some d
  | .mitAblauf d => some (Datum.folgetag d)
  | .folgetagDerKundmachung b => (kundmachung b).map Datum.folgetag
  | .ablaufDesKundmachungstages b => (kundmachung b).map Datum.folgetag
  | .beitragszeitraum j m => some ⟨j, m, 1⟩
  | .ereignis e => ereignis e

/-- Ohne bekannte Kundmachungstage. -/
def keineKundmachung : String → Option Datum := fun _ => none

/-- Ohne bekannte Ereignisse. -/
def keinEreignis : String → Option Datum := fun _ => none

/-- **§ 49 Abs 1 bis 40:** Die Inkrafttretens- und Außerkrafttretensbestimmungen, geordnet nach Absatz und Ziffer oder Satz (Satz 1 ‚Es treten in Kraft‘ ist kein eigener Eintrag). Welche Paragraphen der Absatz betrifft, steht nur in den Zitaten.
@key p49 -/
def paragraph49 : List Eintrag := [
  ⟨1, 0, .inKraft, .fest ⟨1996, 5, 1⟩⟩,
  ⟨2, 0, .inKraft, .fest ⟨1999, 1, 1⟩⟩,
  ⟨3, 1, .inKraft, .fest ⟨2001, 7, 1⟩⟩,
  ⟨3, 2, .inKraft, .fest ⟨2002, 1, 1⟩⟩,
  ⟨4, 0, .ausserKraft, .mitAblauf ⟨2001, 6, 30⟩⟩,
  ⟨5, 0, .inKraft, .fest ⟨2004, 1, 1⟩⟩,
  ⟨6, 0, .inKraft, .ereignis "Aufnahme der Tätigkeit der ÖBB-Dienstleistungs Gesellschaft mbH"⟩,
  ⟨7, 0, .inKraft, .fest ⟨2005, 1, 1⟩⟩,
  ⟨8, 0, .inKraft, .fest ⟨2006, 1, 1⟩⟩,
  ⟨9, 0, .inKraft, .fest ⟨2007, 1, 1⟩⟩,
  ⟨10, 0, .inKraft, .fest ⟨2007, 7, 1⟩⟩,
  ⟨11, 0, .inKraft, .fest ⟨2007, 7, 1⟩⟩,
  ⟨12, 0, .inKraft, .fest ⟨2007, 7, 1⟩⟩,
  ⟨13, 0, .inKraft, .fest ⟨2009, 1, 1⟩⟩,
  ⟨14, 0, .inKraft, .fest ⟨2009, 1, 1⟩⟩,
  ⟨15, 0, .inKraft, .fest ⟨2010, 1, 1⟩⟩,
  ⟨16, 1, .inKraft, .fest ⟨2011, 1, 1⟩⟩,
  ⟨16, 2, .inKraft, .fest ⟨2011, 7, 1⟩⟩,
  ⟨16, 3, .inKraft, .fest ⟨2012, 1, 1⟩⟩,
  ⟨16, 4, .inKraft, .fest ⟨2012, 7, 1⟩⟩,
  ⟨17, 1, .inKraft, .fest ⟨2012, 1, 1⟩⟩,
  ⟨17, 2, .ausserKraft, .fest ⟨2012, 1, 1⟩⟩,
  ⟨18, 0, .ausserKraft, .mitAblauf ⟨2011, 12, 31⟩⟩,
  ⟨19, 0, .ausserKraft, .mitAblauf ⟨2011, 12, 31⟩⟩,
  ⟨20, 0, .massnahmen, .folgetagDerKundmachung "BGBl. I Nr. 58/2011"⟩,
  ⟨21, 1, .inKraft, .fest ⟨2013, 1, 1⟩⟩,
  ⟨21, 2, .inKraft, .fest ⟨2014, 1, 1⟩⟩,
  ⟨22, 0, .inKraft, .fest ⟨2014, 1, 1⟩⟩,
  ⟨23, 0, .inKraft, .fest ⟨2014, 1, 1⟩⟩,
  ⟨24, 0, .inKraft, .fest ⟨2014, 7, 1⟩⟩,
  ⟨25, 1, .inKraft, .fest ⟨2015, 1, 1⟩⟩,
  ⟨25, 2, .inKraft, .fest ⟨2016, 1, 1⟩⟩,
  ⟨26, 1, .inKraft, .fest ⟨2018, 5, 25⟩⟩,
  ⟨26, 2, .ausserKraft, .mitAblauf ⟨2018, 5, 24⟩⟩,
  ⟨27, 0, .inKraft, .fest ⟨2018, 7, 1⟩⟩,
  ⟨28, 0, .inKraft, .fest ⟨2020, 1, 1⟩⟩,
  ⟨29, 0, .inKraft, .folgetagDerKundmachung "BGBl. I Nr. 48/2021"⟩,
  ⟨30, 0, .inKraft, .folgetagDerKundmachung "BGBl. I Nr. 48/2021"⟩,
  ⟨31, 0, .inKraft, .folgetagDerKundmachung "BGBl. I Nr. 164/2021"⟩,
  ⟨32, 0, .inKraft, .fest ⟨2022, 1, 1⟩⟩,
  ⟨33, 0, .inKraft, .fest ⟨2023, 1, 1⟩⟩,
  ⟨34, 0, .inKraft, .fest ⟨2023, 7, 1⟩⟩,
  ⟨35, 0, .inKraft, .fest ⟨2023, 7, 1⟩⟩,
  ⟨36, 0, .inKraft, .fest ⟨2023, 11, 1⟩⟩,
  ⟨37, 0, .inKraft, .folgetagDerKundmachung "BGBl. I Nr. 161/2023"⟩,
  ⟨38, 0, .ausserKraft, .ereignis "Inkrafttreten des Finanzausgleichsgesetzes 2024"⟩,
  ⟨39, 0, .inKraft, .folgetagDerKundmachung "BGBl. I Nr. 109/2024"⟩,
  ⟨40, 0, .inKraft, .ablaufDesKundmachungstages "BGBl. I Nr. 32/2026"⟩
]

/-- **Art 3 Z 1 bis 5:** Das Inkrafttreten des Stammgesetzes (BGBl. Nr. 110/1993) und der Änderungen der Sozialversicherungsgesetze.
@key art3/z1
@key art3/z2
@key art3/z3
@key art3/z4
@key art3/z5 -/
def artikel3 : List Eintrag := [
  ⟨1, 0, .inKraft, .fest ⟨1993, 7, 1⟩⟩,
  ⟨2, 0, .inKraft, .beitragszeitraum 1993 7⟩,
  ⟨3, 0, .inKraft, .fest ⟨1993, 1, 1⟩⟩,
  ⟨4, 0, .massnahmen, .folgetagDerKundmachung "BGBl. Nr. 110/1993"⟩,
  ⟨5, 0, .ausserKraft, .ereignis "Inkrafttreten des § 479d Abs 3 ASVG"⟩
]

/-- Der erste Eintrag zu Nummer und Teil, falls vorhanden. -/
def suche (tabelle : List Eintrag) (nummer teil : Nat) : Option Eintrag := tabelle.find? fun e => e.nummer = nummer && e.teil = teil

/-- Der Tag, ab dem die Wirkung des gesuchten Eintrags eintritt; `none`, wenn es den Eintrag nicht gibt oder der Tag nicht bekannt ist. -/
def geltungsbeginn (tabelle : List Eintrag) (nummer teil : Nat) (kundmachung ereignis : String → Option Datum) : Option Datum :=
  (suche tabelle nummer teil).bind fun e => wirksamAb e.zeitpunkt kundmachung ereignis

/-- Ob die Wirkung des Eintrags am Prüftag schon eingetreten ist: `angeordnet` ab dem Wirkungstag, `nichtAngeordnet` davor, `offen`, wenn der Tag nicht bekannt ist.
Für Außerkrafttreten heißt ‚angeordnet‘: schon außer Kraft.
@key p49 -/
def wirkungEingetreten (e : Eintrag) (kundmachung ereignis : String → Option Datum) (tag : Datum) : Anordnung :=
  match wirksamAb e.zeitpunkt kundmachung ereignis with
  | none => .offen
  | some d => if Datum.le d tag then .angeordnet else .nichtAngeordnet

/-- **§ 49 Abs 40, Verbindung zu § 33 Abs 2:** Z 17 und Z 18 des § 33 Abs 2 gelten ab dem Wirkungstag des Abs 40; ohne bekannten Kundmachungstag `offen`.
@key p49 -/
def statistikZ17Z18Gelten (kundmachung : String → Option Datum) (tag : Datum) : Anordnung :=
  match suche paragraph49 40 0 with
  | none => .offen
  | some e => wirkungEingetreten e kundmachung keinEreignis tag

/-- Fasst die Ergebnisse mehrerer Einträge zu einem zusammen: alle `angeordnet` ergibt `angeordnet`, alle `nichtAngeordnet` ergibt `nichtAngeordnet`, sonst (auseinandergehend oder mit `offen`) `offen`. Die leere Liste ist `offen`.
@key p49 -/
def zusammenfassen (l : List Anordnung) : Anordnung :=
  if l.isEmpty then .offen else if l.all (fun a => a = .angeordnet) then .angeordnet else if l.all (fun a => a = .nichtAngeordnet) then .nichtAngeordnet else .offen

/-- **§ 49 Abs 33 gegen Abs 34 (§ 21g):** § 21g steht in beiden Absätzen: in Abs 33 (mit dem Zusatz ‚von der Novelle nicht betroffen‘) mit dem 1. Jänner 2023, in Abs 34 samt Überschrift mit dem 1. Juli 2023. Ob § 21g am
Prüftag in Kraft ist: vor dem 1. Jänner 2023 nein, ab dem 1. Juli 2023 ja, dazwischen `offen` (die zwei Lesarten: Abs 33 Redaktionsversehen, dann gilt Abs 34; oder Abs 33 maßgeblich).
@key p49 -/
def paragraph21gInKraft (kundmachung ereignis : String → Option Datum) (tag : Datum) : Anordnung :=
  zusammenfassen ([33, 34].map fun n =>
    match suche paragraph49 n 0 with
    | none => .offen
    | some e => wirkungEingetreten e kundmachung ereignis tag)

/-- **§ 37 Satz 1 erster Teil:** Verordnungen können ab dem der Kundmachung folgenden Tag erlassen werden.
@key p37/t1 -/
def verordnungErlassbar (kundmachung tag : Datum) : Bool := Datum.le (Datum.folgetag kundmachung) tag

/-- **§ 37 Satz 1 zweiter Teil:** Verordnungen dürfen frühestens mit 1. Juli 1993 in Kraft gesetzt werden.
@key p37/t1 -/
def verordnungInKraftSetzbar (inKraftAm : Datum) : Bool := Datum.le ⟨1993, 7, 1⟩ inKraftAm

/-! ## Sätze und Beispiele -/

/-- Die Tabelle des § 49 deckt jeden der 40 Absätze ab. -/
theorem jeder_absatz_vorhanden : (List.range 40).all (fun i => paragraph49.any fun e => e.nummer = i + 1) = true := by decide

/-- § 49 Abs 1 bis 15: Inkrafttretensdaten gegen den Text (Tag des Inkrafttretens; Abs 4 mit Ablauf des 30. Juni 2001 außer Kraft, also ab 1. Juli 2001). -/
theorem tage_abs_1_bis_15 :
    geltungsbeginn paragraph49 1 0 keineKundmachung keinEreignis = some ⟨1996, 5, 1⟩ ∧ geltungsbeginn paragraph49 2 0 keineKundmachung keinEreignis = some ⟨1999, 1, 1⟩ ∧
    geltungsbeginn paragraph49 3 1 keineKundmachung keinEreignis = some ⟨2001, 7, 1⟩ ∧ geltungsbeginn paragraph49 3 2 keineKundmachung keinEreignis = some ⟨2002, 1, 1⟩ ∧
    geltungsbeginn paragraph49 4 0 keineKundmachung keinEreignis = some ⟨2001, 7, 1⟩ ∧ geltungsbeginn paragraph49 5 0 keineKundmachung keinEreignis = some ⟨2004, 1, 1⟩ ∧
    geltungsbeginn paragraph49 6 0 keineKundmachung keinEreignis = none ∧ geltungsbeginn paragraph49 7 0 keineKundmachung keinEreignis = some ⟨2005, 1, 1⟩ ∧
    geltungsbeginn paragraph49 8 0 keineKundmachung keinEreignis = some ⟨2006, 1, 1⟩ ∧ geltungsbeginn paragraph49 9 0 keineKundmachung keinEreignis = some ⟨2007, 1, 1⟩ ∧
    geltungsbeginn paragraph49 10 0 keineKundmachung keinEreignis = some ⟨2007, 7, 1⟩ ∧ geltungsbeginn paragraph49 11 0 keineKundmachung keinEreignis = some ⟨2007, 7, 1⟩ ∧
    geltungsbeginn paragraph49 12 0 keineKundmachung keinEreignis = some ⟨2007, 7, 1⟩ ∧ geltungsbeginn paragraph49 13 0 keineKundmachung keinEreignis = some ⟨2009, 1, 1⟩ ∧
    geltungsbeginn paragraph49 14 0 keineKundmachung keinEreignis = some ⟨2009, 1, 1⟩ ∧ geltungsbeginn paragraph49 15 0 keineKundmachung keinEreignis = some ⟨2010, 1, 1⟩ := by decide

/-- § 49 Abs 16 bis 28: Inkrafttretensdaten gegen den Text (Abs 18 und 19 mit Ablauf des 31. Dezember 2011 außer Kraft, also ab 1. Jänner 2012; Abs 26 Satz 2 mit Ablauf des 24. Mai 2018, also ab 25. Mai 2018). -/
theorem tage_abs_16_bis_28 :
    geltungsbeginn paragraph49 16 1 keineKundmachung keinEreignis = some ⟨2011, 1, 1⟩ ∧ geltungsbeginn paragraph49 16 2 keineKundmachung keinEreignis = some ⟨2011, 7, 1⟩ ∧
    geltungsbeginn paragraph49 16 3 keineKundmachung keinEreignis = some ⟨2012, 1, 1⟩ ∧ geltungsbeginn paragraph49 16 4 keineKundmachung keinEreignis = some ⟨2012, 7, 1⟩ ∧
    geltungsbeginn paragraph49 17 1 keineKundmachung keinEreignis = some ⟨2012, 1, 1⟩ ∧ geltungsbeginn paragraph49 17 2 keineKundmachung keinEreignis = some ⟨2012, 1, 1⟩ ∧
    geltungsbeginn paragraph49 18 0 keineKundmachung keinEreignis = some ⟨2012, 1, 1⟩ ∧ geltungsbeginn paragraph49 19 0 keineKundmachung keinEreignis = some ⟨2012, 1, 1⟩ ∧
    geltungsbeginn paragraph49 20 0 keineKundmachung keinEreignis = none ∧
    geltungsbeginn paragraph49 21 1 keineKundmachung keinEreignis = some ⟨2013, 1, 1⟩ ∧ geltungsbeginn paragraph49 21 2 keineKundmachung keinEreignis = some ⟨2014, 1, 1⟩ ∧
    geltungsbeginn paragraph49 22 0 keineKundmachung keinEreignis = some ⟨2014, 1, 1⟩ ∧ geltungsbeginn paragraph49 23 0 keineKundmachung keinEreignis = some ⟨2014, 1, 1⟩ ∧
    geltungsbeginn paragraph49 24 0 keineKundmachung keinEreignis = some ⟨2014, 7, 1⟩ ∧ geltungsbeginn paragraph49 25 1 keineKundmachung keinEreignis = some ⟨2015, 1, 1⟩ ∧
    geltungsbeginn paragraph49 25 2 keineKundmachung keinEreignis = some ⟨2016, 1, 1⟩ ∧ geltungsbeginn paragraph49 26 1 keineKundmachung keinEreignis = some ⟨2018, 5, 25⟩ ∧
    geltungsbeginn paragraph49 26 2 keineKundmachung keinEreignis = some ⟨2018, 5, 25⟩ ∧ geltungsbeginn paragraph49 27 0 keineKundmachung keinEreignis = some ⟨2018, 7, 1⟩ ∧
    geltungsbeginn paragraph49 28 0 keineKundmachung keinEreignis = some ⟨2020, 1, 1⟩ := by decide

/-- § 49 Abs 29 bis 40: Inkrafttretensdaten gegen den Text; die Absätze mit ‚dem der Kundmachung folgenden Tag‘ ohne bekannte Kundmachung bleiben offen. -/
theorem tage_abs_29_bis_40 :
    geltungsbeginn paragraph49 29 0 keineKundmachung keinEreignis = none ∧ geltungsbeginn paragraph49 30 0 keineKundmachung keinEreignis = none ∧
    geltungsbeginn paragraph49 31 0 keineKundmachung keinEreignis = none ∧ geltungsbeginn paragraph49 32 0 keineKundmachung keinEreignis = some ⟨2022, 1, 1⟩ ∧
    geltungsbeginn paragraph49 33 0 keineKundmachung keinEreignis = some ⟨2023, 1, 1⟩ ∧ geltungsbeginn paragraph49 34 0 keineKundmachung keinEreignis = some ⟨2023, 7, 1⟩ ∧
    geltungsbeginn paragraph49 35 0 keineKundmachung keinEreignis = some ⟨2023, 7, 1⟩ ∧ geltungsbeginn paragraph49 36 0 keineKundmachung keinEreignis = some ⟨2023, 11, 1⟩ ∧
    geltungsbeginn paragraph49 37 0 keineKundmachung keinEreignis = none ∧ geltungsbeginn paragraph49 38 0 keineKundmachung keinEreignis = none ∧
    geltungsbeginn paragraph49 39 0 keineKundmachung keinEreignis = none ∧ geltungsbeginn paragraph49 40 0 keineKundmachung keinEreignis = none := by decide

/-- Mit bekanntem Kundmachungstag: Abs 29 ist am Tag danach wirksam (Kundmachung am 10. Juni 2021: am 10. Juni nicht, am 11. Juni ja); Abs 40 ‚mit Ablauf des Tages der Kundmachung‘ ebenso am Folgetag. -/
theorem kundmachung_grenzen :
    let k : String → Option Datum := fun b => if b = "BGBl. I Nr. 48/2021" then some ⟨2021, 6, 10⟩ else if b = "BGBl. I Nr. 32/2026" then some ⟨2026, 3, 31⟩ else none
    geltungsbeginn paragraph49 29 0 k keinEreignis = some ⟨2021, 6, 11⟩ ∧
    (suche paragraph49 29 0).map (fun e => wirkungEingetreten e k keinEreignis ⟨2021, 6, 10⟩) = some .nichtAngeordnet ∧
    (suche paragraph49 29 0).map (fun e => wirkungEingetreten e k keinEreignis ⟨2021, 6, 11⟩) = some .angeordnet ∧
    (suche paragraph49 29 0).map (fun e => wirkungEingetreten e k keinEreignis ⟨2021, 6, 12⟩) = some .angeordnet ∧
    geltungsbeginn paragraph49 40 0 k keinEreignis = some ⟨2026, 4, 1⟩ ∧ geltungsbeginn paragraph49 30 0 k keinEreignis = some ⟨2021, 6, 11⟩ ∧
    statistikZ17Z18Gelten k ⟨2026, 3, 31⟩ = .nichtAngeordnet ∧ statistikZ17Z18Gelten k ⟨2026, 4, 1⟩ = .angeordnet ∧ statistikZ17Z18Gelten keineKundmachung ⟨2026, 4, 1⟩ = .offen := by decide

/-- Ereignisabhängige Absätze (Abs 6, Abs 38, Art 3 Z 5): mit bekanntem Ereignistag wirksam, sonst offen. -/
theorem ereignis_beispiele :
    let ev : String → Option Datum := fun e => if e = "Inkrafttreten des Finanzausgleichsgesetzes 2024" then some ⟨2024, 1, 1⟩ else none
    geltungsbeginn paragraph49 38 0 keineKundmachung ev = some ⟨2024, 1, 1⟩ ∧ geltungsbeginn paragraph49 6 0 keineKundmachung ev = none ∧
    (suche paragraph49 38 0).map (fun e => wirkungEingetreten e keineKundmachung ev ⟨2023, 12, 31⟩) = some .nichtAngeordnet ∧
    (suche paragraph49 38 0).map (fun e => wirkungEingetreten e keineKundmachung ev ⟨2024, 1, 1⟩) = some .angeordnet ∧
    (suche paragraph49 6 0).map (fun e => wirkungEingetreten e keineKundmachung ev ⟨2024, 1, 1⟩) = some .offen := by decide

/-- Art 3: Z 1 am 1. Juli 1993, Z 2 mit dem Beitragszeitraum Juli 1993, Z 3 rückwirkend am 1. Jänner 1993 (vor dem Stammgesetz), Z 4 am Tag nach der Kundmachung, Z 5 mit dem Ereignis. -/
theorem artikel3_tage :
    geltungsbeginn artikel3 1 0 keineKundmachung keinEreignis = some ⟨1993, 7, 1⟩ ∧ geltungsbeginn artikel3 2 0 keineKundmachung keinEreignis = some ⟨1993, 7, 1⟩ ∧
    geltungsbeginn artikel3 3 0 keineKundmachung keinEreignis = some ⟨1993, 1, 1⟩ ∧ geltungsbeginn artikel3 4 0 keineKundmachung keinEreignis = none ∧
    geltungsbeginn artikel3 5 0 keineKundmachung keinEreignis = none ∧
    geltungsbeginn artikel3 4 0 (fun _ => some ⟨1993, 3, 5⟩) keinEreignis = some ⟨1993, 3, 6⟩ ∧
    Datum.lt ⟨1993, 1, 1⟩ ⟨1993, 7, 1⟩ = true := by decide

/-- Wirkungen: Abs 4, 18, 19 und Abs 26 Satz 2 sowie Abs 38 und Art 3 Z 5 sind Außerkrafttreten, Abs 20 und Art 3 Z 4 vorbereitende Maßnahmen, alle anderen Inkrafttreten. -/
theorem wirkungen :
    ((suche paragraph49 4 0).map (·.wirkung)) = some .ausserKraft ∧ ((suche paragraph49 18 0).map (·.wirkung)) = some .ausserKraft ∧
    ((suche paragraph49 19 0).map (·.wirkung)) = some .ausserKraft ∧ ((suche paragraph49 26 2).map (·.wirkung)) = some .ausserKraft ∧
    ((suche paragraph49 38 0).map (·.wirkung)) = some .ausserKraft ∧ ((suche paragraph49 17 2).map (·.wirkung)) = some .ausserKraft ∧
    ((suche paragraph49 20 0).map (·.wirkung)) = some .massnahmen ∧ ((suche artikel3 4 0).map (·.wirkung)) = some .massnahmen ∧
    ((suche artikel3 5 0).map (·.wirkung)) = some .ausserKraft ∧ ((suche paragraph49 1 0).map (·.wirkung)) = some .inKraft ∧
    ((suche paragraph49 34 0).map (·.wirkung)) = some .inKraft ∧ (suche paragraph49 41 0) = none := by decide

/-- § 37: Verordnungen erlassbar ab dem Tag nach der Kundmachung (Tag davor, am Kundmachungstag, Folgetag); in Kraft setzbar frühestens am 1. Juli 1993 (30. Juni nein, 1. Juli ja). -/
theorem verordnungen_grenzen :
    verordnungErlassbar ⟨1993, 3, 5⟩ ⟨1993, 3, 4⟩ = false ∧ verordnungErlassbar ⟨1993, 3, 5⟩ ⟨1993, 3, 5⟩ = false ∧ verordnungErlassbar ⟨1993, 3, 5⟩ ⟨1993, 3, 6⟩ = true ∧
    verordnungInKraftSetzbar ⟨1993, 6, 30⟩ = false ∧ verordnungInKraftSetzbar ⟨1993, 7, 1⟩ = true ∧ verordnungInKraftSetzbar ⟨1993, 7, 2⟩ = true := by decide

/-- Aufbau der Tabelle des § 49: die 48 Einträge nach Absatz und Teil, die Außerkrafttretenseinträge, die Maßnahmeneinträge und die Einträge je Art des Zeitpunkts (Kundmachungsfolgetag, Ablauf des Kundmachungstages, Ereignis); alle anderen
Einträge sind Inkrafttreten zu festen Tagen. -/
theorem tabelle49_aufbau :
    paragraph49.map (fun e => (e.nummer, e.teil)) = [(1, 0), (2, 0), (3, 1), (3, 2), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 1), (16, 2), (16, 3), (16, 4), (17, 1), (17, 2), (18, 0), (19, 0), (20, 0), (21, 1), (21, 2), (22, 0), (23, 0), (24, 0), (25, 1), (25, 2), (26, 1), (26, 2), (27, 0), (28, 0), (29, 0), (30, 0), (31, 0), (32, 0), (33, 0), (34, 0), (35, 0), (36, 0), (37, 0), (38, 0), (39, 0), (40, 0)] ∧
    (paragraph49.filter (fun e => e.wirkung = .ausserKraft)).map (fun e => (e.nummer, e.teil)) = [(4, 0), (17, 2), (18, 0), (19, 0), (26, 2), (38, 0)] ∧
    (paragraph49.filter (fun e => e.wirkung = .massnahmen)).map (fun e => (e.nummer, e.teil)) = [(20, 0)] ∧
    (paragraph49.filter (fun e => match e.zeitpunkt with | .folgetagDerKundmachung _ => true | _ => false)).map (·.nummer) = [20, 29, 30, 31, 37, 39] ∧
    (paragraph49.filter (fun e => match e.zeitpunkt with | .ablaufDesKundmachungstages _ => true | _ => false)).map (·.nummer) = [40] ∧
    (paragraph49.filter (fun e => match e.zeitpunkt with | .ereignis _ => true | _ => false)).map (·.nummer) = [6, 38] := by decide

/-- Aufbau der Tabelle des Art 3: Z 1 bis 5; Z 4 Maßnahmen am Folgetag, Z 5 Außerkrafttreten mit Ereignis, Z 2 mit Beitragszeitraum, die anderen Inkrafttreten zu festen Tagen. -/
theorem artikel3_aufbau :
    artikel3.map (fun e => (e.nummer, e.teil)) = [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)] ∧
    artikel3.map (·.wirkung) = [.inKraft, .inKraft, .inKraft, .massnahmen, .ausserKraft] ∧
    (artikel3.map fun e => match e.zeitpunkt with | .fest _ => 0 | .beitragszeitraum _ _ => 1 | .folgetagDerKundmachung _ => 2 | .ereignis _ => 3 | _ => 4) = [0, 1, 0, 2, 3] := by decide

/-- § 21g nach Abs 33 und Abs 34: vor dem 1. Jänner 2023 nicht, vom 1. Jänner bis 30. Juni 2023 `offen` (die Absätze gehen auseinander), ab dem 1. Juli 2023 in Kraft. -/
theorem paragraph21g_beispiele :
    paragraph21gInKraft keineKundmachung keinEreignis ⟨2022, 12, 31⟩ = .nichtAngeordnet ∧ paragraph21gInKraft keineKundmachung keinEreignis ⟨2023, 1, 1⟩ = .offen ∧
    paragraph21gInKraft keineKundmachung keinEreignis ⟨2023, 6, 30⟩ = .offen ∧ paragraph21gInKraft keineKundmachung keinEreignis ⟨2023, 7, 1⟩ = .angeordnet ∧
    paragraph21gInKraft keineKundmachung keinEreignis ⟨2024, 1, 1⟩ = .angeordnet ∧
    zusammenfassen [] = .offen ∧ zusammenfassen [.angeordnet, .nichtAngeordnet] = .offen ∧ zusammenfassen [.nichtAngeordnet, .nichtAngeordnet] = .nichtAngeordnet ∧
    zusammenfassen [.angeordnet, .offen] = .offen := by decide

end AustrianLawLean.BPGG.InkrafttretenBPGG
