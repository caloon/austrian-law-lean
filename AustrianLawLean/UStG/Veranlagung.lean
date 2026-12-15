import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.Grundlagen.Datum

/-!
# Veranlagungszeitraum, Voranmeldung und Veranlagung (§§ 20, 21 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 20 (`NOR40218715`), § 21 (`NOR40265464`).

Zitate:
* **§ 20 UStG 1994:**
  * § 20 Abs 1 Satz 1: „Bei der Berechnung der Steuer ist in den Fällen des § 1 Abs. 1 Z 1 und 2 von der Summe der Umsätze auszugehen, für welche die Steuerschuld im Laufe eines Veranlagungszeitraumes entstanden ist.“
  * § 20 Abs 1 Satz 2: „Dem ermittelten Betrag sind die nach § 11 Abs. 12 und 14, die nach § 16 Abs. 2 und die gemäß § 19 Abs. 1 zweiter Satz, Abs. 1a, Abs. 1b, Abs. 1c, Abs. 1d und Abs. 1e geschuldeten Beträge hinzuzurechnen.“
  * § 20 Abs 1 Satz 3: „Ein Unternehmer, der für einen Betrieb den Gewinn gemäß § 2 Abs. 5 des Einkommensteuergesetzes 1988 oder gemäß § 7 Abs. 5 des Körperschaftsteuergesetzes 1988 nach einem vom Kalenderjahr abweichenden Wirtschaftsjahr ermittelt, kann dieses Wirtschaftsjahr durch eine gegenüber dem Finanzamt abgegebene schriftliche Erklärung als Veranlagungszeitraum wählen; dies gilt jedoch nicht für Unternehmer,“
  * § 20 Abs 1 Z 1: „die ihre Umsätze gemäß § 17 Abs. 2 nach vereinnahmten Entgelten berechnen oder“
  * § 20 Abs 1 Z 2: „bei denen Voranmeldungszeitraum das Kalendervierteljahr ist oder“
  * § 20 Abs 1 Z 3: „bei denen das Wirtschaftsjahr nicht mit Ablauf eines Kalendermonates endet.“
  * § 20 Abs 1 Schlussteil Satz 1: „Die Erklärung ist innerhalb der Frist zur Abgabe der Voranmeldung für den ersten Voranmeldungszeitraum des vom Kalenderjahr abweichenden Wirtschaftsjahres abzugeben und bindet den Unternehmer an das für die Gewinnermittlung maßgebende Wirtschaftsjahr.“
  * § 20 Abs 1 Schlussteil Satz 2: „Im Falle der Änderung des für die Gewinnermittlung maßgebenden Wirtschaftsjahres tritt auch eine entsprechende Änderung des Veranlagungszeitraumes für die Umsatzsteuer ein.“
  * § 20 Abs 1 Schlussteil Satz 3: „Weicht der Veranlagungszeitraum vom Kalenderjahr ab, so finden die Bestimmungen des § 6 Abs. 1 Z 27 und § 21 Abs. 2 und Abs. 6 keine Anwendung.“
  * § 20 Abs 2 Z 1: „Von dem nach Abs. 1 errechneten Betrag sind die in den Veranlagungszeitraum fallenden, nach § 12 abziehbaren Vorsteuerbeträge abzusetzen.“
  * § 20 Abs 2 Z 2 Satz 1: „Die abziehbare Einfuhrumsatzsteuer fällt in jenen Kalendermonat, in dem sie entrichtet worden ist.“
  * § 20 Abs 2 Z 2 Satz 2: „In den Fällen des § 26 Abs. 3 Z 2 fällt die abziehbare Einfuhrumsatzsteuer in jenen Kalendermonat, der zwei Monate vor dem Monat liegt, in dem die Einfuhrumsatzsteuerschuld fällig ist; sie wird am Tag der Fälligkeit der Einfuhrumsatzsteuerschuld wirksam.“
  * § 20 Abs 3 Satz 1: „Hat der Unternehmer seine gewerbliche oder berufliche Tätigkeit nur in einem Teil des Kalenderjahres ausgeübt, so tritt dieser Teil an die Stelle des Kalenderjahres.“
  * § 20 Abs 3 Satz 2: „Wählt ein Unternehmer ein vom Kalenderjahr abweichendes Wirtschaftsjahr als Veranlagungszeitraum (Abs. 1), so sind alle Umsätze, die er in diesem Zeitraum im Rahmen seines Unternehmens ausführt, diesem Veranlagungszeitraum zuzuordnen; als Veranlagungszeitraum im Jahr des Überganges gilt der Zeitraum vom Beginn des Kalenderjahres bis zum Beginn des Wirtschaftsjahres.“
  * § 20 Abs 3 Satz 3: „Fallen die Voraussetzungen für einen vom Kalenderjahr abweichen- den Veranlagungszeitraum nachträglich weg, so ist nach Ablauf des Kalenderjahres, in dem das Wirtschaftsjahr endet, das Kalenderjahr Veranlagungszeitraum; in einem solchen Fall gilt der Zeitraum vom Ende des Wirtschaftsjahres bis zum Beginn des folgenden Kalenderjahres als eigener Veranlagungszeitraum.“
  * § 20 Abs 3 Satz 4: „Ist das vom Kalenderjahr abweichende Wirtschaftsjahr Veranlagungszeitraum, so tritt in den einzelnen Bestimmungen dieses Bundesgesetzes an die Stelle des Kalenderjahres sinngemäß das vom Kalenderjahr abweichende Wirtschaftsjahr.“
  * § 20 Abs 6 Satz 1: „Werte in einer anderen Währung als Euro sind auf Euro nach dem Kurs umzurechnen, den der Bundesminister für Finanzen als Durchschnittskurs für den Zeitraum festsetzt, in dem die Leistung ausgeführt, das Entgelt oder ein Teil des Entgeltes vor Ausführung der Leistung (§ 19 Abs. 2 Z 1 lit. a) vereinnahmt wird oder – bei der Besteuerung nach vereinnahmten Entgelten (§ 17) – das Entgelt vereinnahmt wird.“
  * § 20 Abs 6 Satz 2: „Der Unternehmer kann stattdessen auch den letzten, von der Europäischen Zentralbank veröffentlichten, Umrechnungskurs anwenden.“
  * § 20 Abs 6 Satz 3: „Weiters ist der Unternehmer berechtigt, die Umrechnung nach dem Tageskurs vorzunehmen, wenn die einzelnen Beträge durch Bankmitteilungen oder Kurszettel belegt werden.“
  * § 20 Abs 7: „Für die Einfuhrumsatzsteuer gelten § 5 Abs. 5, § 26 und § 26a.“
* **§ 21 UStG 1994:**
  * § 21 Abs 1 Satz 1: „Der Unternehmer hat spätestens am 15. Tag (Fälligkeitstag) des auf einen Kalendermonat (Voranmeldungszeitraum) zweitfolgenden Kalendermonates eine Voranmeldung bei dem für die Einhebung der Umsatzsteuer zuständigen Finanzamt einzureichen, in der er die für den Voranmeldungszeitraum zu entrichtende Steuer (Vorauszahlung) oder den auf den Voranmeldungszeitraum entfallenden Überschuß unter entsprechender Anwendung des § 20 Abs. 1 und 2 und des § 16 selbst zu berechnen hat.“
  * § 21 Abs 1 Satz 2: „Die Voranmeldung gilt als Steuererklärung.“
  * § 21 Abs 1 Satz 3: „Als Voranmeldung gilt auch eine berichtigte Voranmeldung, sofern sie bis zu dem im ersten Satz angegebenen Tag eingereicht wird.“
  * § 21 Abs 1 Satz 4: „Der Unternehmer hat eine sich ergebende Vorauszahlung spätestens am Fälligkeitstag zu entrichten.“
  * § 21 Abs 1 Satz 5: „Die Vorauszahlung und der Überschuß sind Abgaben im Sinne der Bundesabgabenordnung.“
  * § 21 Abs 1 Satz 6: „Ein vorangemeldeter Überschuß ist gutzuschreiben, sofern nicht Abs. 3 zur Anwendung gelangt.“
  * § 21 Abs 1 Satz 7: „Die Gutschrift wirkt auf den Tag der Einreichung der Voranmeldung, frühestens jedoch auf den Tag nach Ablauf des Voranmeldungszeitraumes, zurück.“
  * § 21 Abs 1 Satz 8: „Der Bundesminister für Finanzen kann durch Verordnung vorsehen, daß in bestimmten Fällen die Verpflichtung zur Einreichung einer Voranmeldung entfällt, sofern der Unternehmer seinen abgabenrechtlichen Verpflichtungen nachkommt.“
  * § 21 Abs 1 Satz 9: „Unternehmer, die danach für einen Voranmeldungszeitraum keine Voranmeldung einzureichen haben, sind verpflichtet, für diesen Voranmeldungszeitraum unter Verwendung des amtlichen Vordruckes für Voranmeldungen eine Aufstellung der Besteuerungsgrundlagen anzufertigen, es sei denn, es ergibt sich für diesen Voranmeldungszeitraum weder eine Vorauszahlung noch ein Überschuß.“
  * § 21 Abs 1 Satz 10: „Von den Voranmeldungen sind Durchschriften (Zweitschriften) anzufertigen.“
  * § 21 Abs 1 Satz 11: „Die Durchschriften der Voranmeldungen sowie die Aufstellungen der Besteuerungsgrundlagen gehören zu den Aufzeichnungen im Sinne des § 18 Abs. 1.“
  * § 21 Abs 1 Satz 12: „Die Übermittlung der Voranmeldungen hat elektronisch zu erfolgen.“
  * § 21 Abs 1 Satz 13: „Ist dem Unternehmer die elektronische Übermittlung der Voranmeldung mangels technischer Voraussetzungen unzumutbar, hat die Übermittlung der Voranmeldungen auf dem amtlichen Vordruck zu erfolgen.“
  * § 21 Abs 1 Satz 14: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Übermittlung der Voranmeldung mit Verordnung festzulegen.“
  * § 21 Abs 1 Satz 15: „In der Verordnung kann vorgesehen werden, dass sich der Unternehmer einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 21 Abs 2: „Für Unternehmer, deren Umsätze nach § 1 Abs. 1 Z 1 und 2 im vorangegangenen Kalenderjahr 100 000 Euro nicht überstiegen haben, ist das Kalendervierteljahr der Voranmeldungszeitraum; der Unternehmer kann jedoch durch fristgerechte Abgabe einer Voranmeldung für den ersten Kalendermonat eines Veranlagungszeitraumes mit Wirkung für den ganzen Veranlagungszeitraum den Kalendermonat als Voranmeldungszeitraum wählen.“
  * § 21 Abs 3 Satz 1: „Wenn der Unternehmer die Einreichung der Voranmeldung pflichtwidrig unterläßt oder wenn sich die Voranmeldung als unvollständig oder die Selbstberechnung als nicht richtig erweist, so hat das Finanzamt die Steuer festzusetzen.“
  * § 21 Abs 3 Satz 2: „Eine Festsetzung kann nur so lange erfolgen, als nicht ein den Voranmeldungszeitraum beinhaltender Veranlagungsbescheid erlassen wurde.“
  * § 21 Abs 3 Satz 3: „Eine festgesetzte Vorauszahlung hat den im Abs. 1 genannten Fälligkeitstag.“
  * § 21 Abs 3 Satz 4: „Die Gutschrift eines festgesetzten Überschusses wirkt bis zur Höhe des vorangemeldeten Überschußbetrages auf den Tag der Einreichung der Voranmeldung, frühestens jedoch auf den Tag nach Ablauf des Voranmeldungszeitraumes, zurück.“
  * § 21 Abs 3 Satz 5: „Führt eine Festsetzung zur Verminderung eines Überschusses, so gilt als Fälligkeitstag der Nachforderung der Zeitpunkt, in dem die Gutschrift des Überschusses wirksam war.“
  * § 21 Abs 4 Satz 1: „Der Unternehmer wird nach Ablauf des Kalenderjahres zur Steuer veranlagt.“
  * § 21 Abs 4 Satz 2: „Enden mehrere Veranlagungszeiträume in einem Kalenderjahr (§ 20 Abs. 1 und 3), so sind diese zusammenzufassen.“
  * § 21 Abs 4 Satz 3: „Der Unternehmer hat für das abgelaufene Kalenderjahr eine Steuererklärung abzugeben, die alle in diesem Kalenderjahr endenden Veranlagungszeiträume zu umfassen hat.“
  * § 21 Abs 4 Satz 4: „Die Übermittlung der Steuererklärung hat elektronisch zu erfolgen.“
  * § 21 Abs 4 Satz 5: „Ist dem Unternehmer die elektronische Übermittlung der Steuererklärung mangels technischer Voraussetzungen unzumutbar, hat die Übermittlung der Steuererklärung auf dem amtlichen Vordruck zu erfolgen.“
  * § 21 Abs 4 Satz 6: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Übermittlung der Steuererklärung mit Verordnung festzulegen.“
  * § 21 Abs 4 Satz 7: „In der Verordnung kann vorgesehen werden, dass sich der Unternehmer einer bestimmten geeigneten öffentlichrechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 21 Abs 4 Satz 8: „Unternehmer im Sinne des § 19 Abs. 1 erster Gedankenstrich, die im Inland keine Umsätze ausgeführt haben oder nur Umsätze, für die der Leistungsempfänger die Steuer schuldet, und die ausschließlich eine Steuer gemäß § 19 Abs. 1 zweiter Satz oder Abs. 1a schulden, hinsichtlich der sie zum vollen Vorsteuerabzug berechtigt sind, werden nur dann zur Steuer veranlagt, wenn sie dies ausdrücklich schriftlich beantragen.“
  * § 21 Abs 5: „Durch eine Nachforderung auf Grund der Veranlagung wird keine von Abs. 1 und 3 abweichende Fälligkeit begründet.“
  * § 21 Abs 6 Satz 1: „Ein Kleinunternehmer (§ 6 Abs. 1 Z 27), dessen Umsätze nach § 1 Abs. 1 Z 1 und 2 im Veranlagungszeitraum 55 000 Euro nicht übersteigen und der für den Veranlagungszeitraum keine Steuer zu entrichten hat, ist von der Verpflichtung zur Abgabe einer Steuererklärung befreit.“
  * § 21 Abs 6 Satz 2: „Die Durchführung einer Veranlagung ist nicht erforderlich.“
  * § 21 Abs 6 Satz 3: „Bei der Umsatzgrenze bleiben die Umsätze aus Hilfsgeschäften einschließlich der Geschäftsveräußerungen außer Ansatz.“
  * § 21 Abs 8 Satz 1: „Der Bundesminister für Finanzen kann aus Vereinfachungsgründen mit Verordnung für Gruppen von Unternehmern für die Ermittlung der Höhe der Umsätze gemäß § 3 Abs. 2 und § 3a Abs. 1a Schätzungsrichtlinien erlassen und bestimmen, dass die auf diese Umsätze entfallende Steuer zu anderen als den im Abs. 1 und 2 angeführten Fälligkeitszeitpunkten zu entrichten ist.“
  * § 21 Abs 8 Satz 2: „Bei Erstellung der Richtlinien ist auf die durchschnittliche Höhe dieser Umsätze innerhalb der Gruppe von Unternehmern, für welche die Durchschnittssätze gelten sollen, Bedacht zu nehmen.“
  * § 21 Abs 8 Satz 3: „Die Richtlinien sind nur anzuwenden, soweit der Unternehmer die Höhe dieser Umsätze nicht durch ordnungsgemäß geführte Aufzeichnungen nachweist.“
  * § 21 Abs 9 Satz 1: „Der Bundesminister für Finanzen kann bei nicht im Inland ansässigen Unternehmern, das sind solche, die im Inland weder ihren Sitz noch eine Betriebsstätte haben, durch Verordnung die Erstattung der Vorsteuern abweichend von den Abs. 1 bis 5 sowie den §§ 12 und 20 regeln.“
  * § 21 Abs 9 Satz 2: „Bei nicht im Gemeinschaftsgebiet ansässigen Unternehmern kann weiters bestimmt werden, dass bestimmte Vorsteuerbeträge von der Erstattung ausgeschlossen sind.“
  * § 21 Abs 9 Satz 3: „In der Verordnung kann festgelegt werden:“
  * § 21 Abs 9 Strich 1: „ein besonderes Verfahren für die Vorsteuererstattung,“
  * § 21 Abs 9 Strich 2: „ein Mindestbetrag, ab dem eine Vorsteuererstattung erfolgt,“
  * § 21 Abs 9 Strich 3: „innerhalb welcher Frist der Erstattungsantrag zu stellen ist,“
  * § 21 Abs 9 Strich 4: „dass der Bescheid über die Erstattung der Vorsteuerbeträge elektronisch zugestellt wird,“
  * § 21 Abs 9 Strich 5: „wie und in welchem Umfang der zu erstattende Betrag zu verzinsen oder zu vergebühren ist.“
  * § 21 Abs 9 Satz 1: „Vorsteuern im Zusammenhang mit Umsätzen eines im übrigen Gemeinschaftsgebiet ansässigen Unternehmers sind nur erstattungsfähig, wenn die Umsätze in dem Mitgliedstaat, in dem der Unternehmer ansässig ist, ein Recht auf Vorsteuerabzug begründen.“
  * § 21 Abs 9 Satz 2: „Einem Unternehmer, der im Gemeinschaftsgebiet ansässig ist und Umsätze ausführt, die zum Teil den Vorsteuerabzug ausschließen, wird die Vorsteuer höchstens in der Höhe erstattet, in der er in dem Mitgliedstaat, in dem er ansässig ist, zum Vorsteuerabzug berechtigt wäre.“
  * § 21 Abs 10: „Die Bestimmungen der Abs. 1 bis 5 gelten auch für juristische Personen, die ausschließlich eine Steuer gemäß § 19 Abs. 1 zweiter Satz, Abs. 1a und Abs. 1b schulden.“
  * § 21 Abs 10a: „Die Bestimmungen der Abs. 1 bis 5 gelten auch für Personen, die keine Unternehmer sind, wenn diese Steuerbeträge nach § 11 Abs. 14 schulden.“
  * § 21 Abs 11 Satz 1: „Ein im Inland ansässiger Unternehmer, der einen Antrag auf Erstattung von Vorsteuerbeträgen – entsprechend der Richtlinie 2008/9/EG zur Regelung der Erstattung der Mehrwertsteuer gemäß der Richtlinie 2006/112/EG an nicht im Mitgliedstaat der Erstattung, sondern in einem anderen Mitgliedstaat ansässige Steuerpflichtige, ABl. Nr. L 44 vom 20.02.2008 S. 23 – in einem anderen Mitgliedstaat stellt, hat diesen Antrag elektronisch zu übermitteln.“
  * § 21 Abs 11 Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Übermittlung des Erstattungsantrages mit Verordnung festzulegen.“
  * § 21 Abs 11 Satz 3: „Im Antrag ist die Steuer für den Erstattungszeitraum selbst zu berechnen.“
  * § 21 Abs 11 Satz 4: „Enthält der Antrag nicht die in den Art. 8, 9 und 11 der im ersten Satz genannten Richtlinie festgelegten Angaben, so ist er ungeachtet einer allfälligen tatsächlichen Übermittlung unbeachtlich.“
  * § 21 Abs 11 Satz 5: „Der Antrag wird nicht an den Mitgliedstaat der Erstattung weitergeleitet, wenn die in Art. 18 der im ersten Satz genannten Richtlinie festgelegten Voraussetzungen nicht erfüllt sind.“
  * § 21 Abs 11 Satz 6: „Zustellungen im Zusammenhang mit der Erstattung von Vorsteuerbeträgen in einem anderen Mitgliedstaat haben unabhängig vom Vorliegen einer Zustimmung im Sinne des § 97 Abs. 3 BAO elektronisch zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Umsatzgrenze der Kleinunternehmer (§ 6 Abs 1 Z 27) steht in `UStG.Kleinunternehmer`, die Istbesteuerung (§ 17) in `UStG.Istbesteuerung`, die Berichtigung der Bemessungsgrundlage (§ 16) in `UStG.Bemessungsaenderung`.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §20“, 0 Treffer; „UStG 1994 §21“, 2 Treffer.
* OGH **RS0064902** (Schadenersatz, § 16 Abs 2) betrifft § 16, nicht § 21; er steht im Modul zu § 16 (`UStG.Bemessungsaenderung`).
* OGH **RS0122487** (12Os54/07v, 2007-08-23) betrifft die Vorverlegung der Fälligkeit bei Nichtentrichtung der Sondervorauszahlung nach § 21 Abs 1a. Dieser Absatz ist aufgehoben (BGBl. I Nr. 71/2003; im Text nur noch als Anmerkung); der Rechtssatz wird **nicht** verwendet, weil das Modell eine aufgehobene Regel nicht abbildet.
Das heißt nur, dass unter diesen Normen im RIS (Justiz) nichts weiter verzeichnet ist. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* § 21 Abs 1 Satz 1 knüpft den Fälligkeitstag an den „Kalendermonat (Voranmeldungszeitraum)“; bei vierteljährlichem Voranmeldungszeitraum (Abs 2) nennt der Text keinen eigenen Fälligkeitstag. Das Modell wendet die Regel auf den letzten Kalendermonat des Zeitraums an (`faelligkeitstag`); das ist eine Auslegung des Modells, kein Text.
* § 21 Abs 6 Satz 1: „im Veranlagungszeitraum 55 000 Euro nicht übersteigen“ und „keine Steuer zu entrichten hat“ sind zwei getrennte Voraussetzungen; das Modell prüft beide (`kleinunternehmerBefreit`).
* § 20 Abs 3 Satz 3: Der Wortlaut „Fallen die Voraussetzungen … nachträglich weg“ lässt offen, wann genau; die Rechtsfolge ist im Modell nur die Rechtsfolge, nicht der Zeitpunkt des Wegfalls.

## Befunde

* **Der Voranmeldungszeitraum ist das Quartal, wenn die Umsätze des Vorjahres 100 000 Euro nicht überstiegen haben, sonst der Monat; die Wahl des Monats ist möglich (`voranmeldungszeitraum`, `quartal_grenze`).**
* **Fälligkeit: der 15. des zweitfolgenden Kalendermonats (`faelligkeitstag`).** Verspätung nach § 108 BAO ist nicht modelliert.
* **Kleinunternehmer bis 55 000 Euro ohne zu entrichtende Steuer sind von der Steuererklärung befreit (`befreit_grenze`);** Hilfsgeschäfte bleiben außer Ansatz.
* **Wirtschaftsjahr als Veranlagungszeitraum ist ausgeschlossen bei Istbesteuerung, Quartalszeitraum und nicht monatsgenauem Wirtschaftsjahresende (`wirtschaftsjahrWahl`).**
* **Erstattung an Gemeinschaftsunternehmer höchstens in der Höhe, in der sie im Sitzstaat abziehen könnten (`erstattungsHoechstbetrag`).**

**Annahmen:** Tatsachen sind Pflichtfelder; Beträge in Cent.

## Nicht modelliert

* @nicht-modelliert p20/abs1/satz1: Summenbildung der Umsätze eines Veranlagungszeitraums: die Umsatzberechnung selbst steht in anderen Modulen; hier ist nur der Zeitraum modelliert.
* @nicht-modelliert p20/abs1/satz2: Hinzurechnung der nach anderen Vorschriften geschuldeten Beträge: ein Verweis ohne eigenen Rechenschritt.
* @nicht-modelliert p20/abs1/s1/satz2: Mit dem Wirtschaftsjahr ändert sich der Veranlagungszeitraum: eine Gleichsetzung ohne Rechenschritt.
* @nicht-modelliert p20/abs1/s1/satz3: Nichtanwendung der Kleinunternehmerregel und des vierteljährlichen Zeitraums bei abweichendem Veranlagungszeitraum: Verweise auf § 6 Abs 1 Z 27 und § 21 Abs 2 und 6 ohne eigenen Rechenschritt.
* @nicht-modelliert p20/abs2: Vorsteuerabzug im Veranlagungszeitraum und Zuordnung der Einfuhrumsatzsteuer zum Monat: Zeitzuordnung der Vorsteuer, der Einfuhr-Umsatzsteuer-Fall (§ 26 Abs 3 Z 2) ist nicht modelliert.
* @nicht-modelliert p20/abs3: Teil des Kalenderjahres und Übergang zwischen Veranlagungszeiträumen: Zeitraumsarithmetik ohne eigene Rechenregel; Satz 5 sind nur Anmerkungen.
* @nicht-modelliert p20/abs6: Umrechnung von Fremdwährung nach dem vom Bundesminister festgesetzten Durchschnittskurs oder wahlweise EZB-Kurs oder Tageskurs: der Kurs ist ein externer Wert.
* @nicht-modelliert p20/abs7: Verweis auf die Einfuhrumsatzsteuer.
* @nicht-modelliert p21/abs1/satz2: Rechtscharakter der Voranmeldung als Steuererklärung: Verfahrensrecht ohne Rechenschritt.
* @nicht-modelliert p21/abs1/satz3: Berichtigte Voranmeldung als Voranmeldung: Verfahrensrecht ohne Rechenschritt.
* @nicht-modelliert p21/abs1/satz5: Vorauszahlung und Überschuss als Abgaben im Sinne der BAO.
* @nicht-modelliert p21/abs1/satz8: Verordnungsermächtigung für den Entfall der Voranmeldung.
* @nicht-modelliert p21/abs1/satz9: Aufstellung der Besteuerungsgrundlagen bei entfallender Voranmeldung: Formpflicht.
* @nicht-modelliert p21/abs1/satz10: Durchschriften der Voranmeldungen: Formpflicht.
* @nicht-modelliert p21/abs1/satz11: Zugehörigkeit der Durchschriften zu den Aufzeichnungen des § 18.
* @nicht-modelliert p21/abs1/satz12: Elektronische Übermittlung der Voranmeldung: Formpflicht.
* @nicht-modelliert p21/abs1/satz13: Übermittlung auf amtlichem Vordruck bei Unzumutbarkeit.
* @nicht-modelliert p21/abs1/satz14: Verordnungsermächtigung für Inhalt und Verfahren der Übermittlung.
* @nicht-modelliert p21/abs1/satz15: Übermittlungsstelle.
* @nicht-modelliert p21/abs1/satz16: Aufgehobener Absatz (nur Anmerkung).
* @nicht-modelliert p21/abs3/satz1: Festsetzung der Steuer durch das Finanzamt bei Pflichtverletzung: Verfahrensrecht und Ermessen der Behörde.
* @nicht-modelliert p21/abs3/satz2: Zeitliche Grenze der Festsetzung durch einen Veranlagungsbescheid.
* @nicht-modelliert p21/abs3/satz4: Rückwirkung der Gutschrift eines festgesetzten Überschusses (gleiche Regel wie Abs 1 Satz 7).
* @nicht-modelliert p21/abs3/satz5: Fälligkeitstag der Nachforderung bei Verminderung eines Überschusses.
* @nicht-modelliert p21/abs4/satz1: Veranlagung nach Ablauf des Kalenderjahres: Verfahrensrecht.
* @nicht-modelliert p21/abs4/satz2: Zusammenfassung mehrerer Veranlagungszeiträume im Kalenderjahr.
* @nicht-modelliert p21/abs4/satz3: Pflicht zur Steuererklärung für das abgelaufene Kalenderjahr.
* @nicht-modelliert p21/abs4/satz4: Elektronische Übermittlung der Steuererklärung.
* @nicht-modelliert p21/abs4/satz5: Amtlicher Vordruck bei Unzumutbarkeit.
* @nicht-modelliert p21/abs4/satz6: Verordnungsermächtigung für Inhalt und Verfahren.
* @nicht-modelliert p21/abs4/satz7: Übermittlungsstelle.
* @nicht-modelliert p21/abs5: Nachforderung auf Grund der Veranlagung begründet keine andere Fälligkeit: kein Rechenschritt.
* @nicht-modelliert p21/abs6/satz2: Veranlagung nicht erforderlich: Rechtsfolge des Satzes 1, die dort mit modelliert ist.
* @nicht-modelliert p21/abs6/satz4: Nur Anmerkung zum aufgehobenen Abs 7.
* @nicht-modelliert p21/abs8: Verordnungsermächtigung für Schätzungsrichtlinien bei Umsätzen nach § 3 Abs 2 und § 3a Abs 1a.
* @nicht-modelliert p21/abs9/satz1: Verordnungsermächtigung für die Vorsteuererstattung an nicht im Inland ansässige Unternehmer.
* @nicht-modelliert p21/abs9/satz3: Inhalt der Verordnung (Verfahren, Mindestbetrag, Frist, Zustellung, Verzinsung).
* @nicht-modelliert p21/abs10: Anwendung der Abs 1 bis 5 auf juristische Personen, die nur Steuer nach § 19 schulden: Erweiterung des Adressatenkreises.
* @nicht-modelliert p21/abs10a: Anwendung der Abs 1 bis 5 auf Nichtunternehmer mit Steuer nach § 11 Abs 14.
* @nicht-modelliert p21/abs11: Elektronischer Antrag auf Vorsteuererstattung in einem anderen Mitgliedstaat (Unionsrecht, Formpflicht und Verfahren).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UStG.Veranlagung

open AustrianLawLean.Grundlagen

/-! ## Voranmeldungszeitraum (§ 21 Abs 2) -/

/-- Voranmeldungszeitraum. -/
inductive Zeitraum where
  | monat
  | quartal
  deriving DecidableEq, Repr

/-- Umsatzgrenze in Cent: 100 000 Euro (Abs 2: Umsätze des Vorjahres „nicht überstiegen“). -/
def quartalsGrenzeCent : Nat := 10000000

/-- § 21 Abs 2: Wer im Vorjahr nicht mehr als 100 000 Euro Umsätze nach § 1 Abs 1 Z 1 und 2 hatte, hat das Kalendervierteljahr als Voranmeldungszeitraum; er kann durch
    fristgerechte Voranmeldung für den ersten Kalendermonat den Kalendermonat wählen. Wer darüber liegt, hat den Kalendermonat (§ 21 Abs 1 Satz 1).
    @key p21/abs2, p21/abs1/satz1 -/
def voranmeldungszeitraum (umsatzVorjahrCent : Nat) (monatGewaehlt : Bool) : Zeitraum :=
  if umsatzVorjahrCent ≤ quartalsGrenzeCent ∧ monatGewaehlt = false then .quartal else .monat

/-- **Satz (Grenze):** Genau 100 000 Euro ergeben das Quartal, ein Cent mehr den Monat; die Wahl führt stets zum Monat. -/
theorem quartal_grenze :
    voranmeldungszeitraum 10000000 false = .quartal ∧ voranmeldungszeitraum 10000001 false = .monat ∧
    voranmeldungszeitraum 10000000 true = .monat ∧ voranmeldungszeitraum 0 false = .quartal := by decide

/-- § 21 Abs 1 Satz 1 und Abs 2: Fälligkeitstag der Voranmeldung für einen Zeitraum, der mit dem Kalendermonat `endJahr`/`endMonat` endet: der 15. Tag des zweitfolgenden Kalendermonats.
    Für das Quartal wird der letzte Monat des Zeitraums genommen (Auslegung des Modells, siehe Spannungen).
    @key p21/abs1/satz1 -/
def faelligkeitstag (endJahr endMonat : Nat) : Datum :=
  if endMonat ≤ 10 then ⟨endJahr, endMonat + 2, 15⟩ else ⟨endJahr + 1, endMonat - 10, 15⟩

/-- Abs 1 Satz 4: Die Vorauszahlung ist spätestens am Fälligkeitstag zu entrichten; eine festgesetzte Vorauszahlung hat denselben Fälligkeitstag (Abs 3 Satz 3).
    @key p21/abs1/satz4, p21/abs3/satz3 -/
def rechtzeitigEntrichtet (faellig entrichtet : Datum) : Bool := Datum.le entrichtet faellig

/-- Nicht-Leerheit: Fälligkeit für Jänner, November und Dezember; rechtzeitige und verspätete Zahlung. -/
theorem faelligkeit_beispiele :
    faelligkeitstag 2026 1 = ⟨2026, 3, 15⟩ ∧ faelligkeitstag 2026 10 = ⟨2026, 12, 15⟩ ∧
    faelligkeitstag 2026 11 = ⟨2027, 1, 15⟩ ∧ faelligkeitstag 2026 12 = ⟨2027, 2, 15⟩ ∧
    faelligkeitstag 2026 3 = ⟨2026, 5, 15⟩ ∧
    rechtzeitigEntrichtet ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true ∧ rechtzeitigEntrichtet ⟨2026, 3, 15⟩ ⟨2026, 3, 16⟩ = false := by decide

/-- § 21 Abs 1 Satz 7: Die Gutschrift eines vorangemeldeten Überschusses wirkt auf den Tag der Einreichung zurück, frühestens aber auf den Tag nach Ablauf des
    Voranmeldungszeitraums.
    @key p21/abs1/satz6, p21/abs1/satz7 -/
def gutschriftTag (einreichung zeitraumEnde : Datum) : Datum :=
  if Datum.le (Datum.folgetag zeitraumEnde) einreichung then einreichung else Datum.folgetag zeitraumEnde

/-- Nicht-Leerheit: Einreichung nach Ablauf wirkt auf den Einreichungstag, Einreichung vor Ablauf auf den Tag nach Ablauf. -/
theorem gutschrift_beispiele :
    gutschriftTag ⟨2026, 2, 10⟩ ⟨2026, 1, 31⟩ = ⟨2026, 2, 10⟩ ∧ gutschriftTag ⟨2026, 1, 20⟩ ⟨2026, 1, 31⟩ = ⟨2026, 2, 1⟩ := by decide

/-! ## Veranlagungszeitraum (§ 20 Abs 1 und 3) -/

/-- § 20 Abs 1 Satz 3: Ein abweichendes Wirtschaftsjahr kann nur wählen, wer für einen Betrieb den Gewinn danach ermittelt und weder (Z 1) nach vereinnahmten Entgelten
    besteuert wird noch (Z 2) das Kalendervierteljahr als Voranmeldungszeitraum hat noch (Z 3) ein Wirtschaftsjahr, das nicht mit Ablauf eines Kalendermonats endet.
    @key p20/abs1/satz3, p20/abs1/z1, p20/abs1/z2, p20/abs1/z3 -/
def wirtschaftsjahrWahl (gewinnNachWirtschaftsjahr istbesteuerung vierteljahrZeitraum endetNichtMitMonatsende : Bool) : Bool :=
  gewinnNachWirtschaftsjahr && !istbesteuerung && !vierteljahrZeitraum && !endetNichtMitMonatsende

/-- Nicht-Leerheit: Jeder Ausschlussgrund verhindert die Wahl. -/
theorem wirtschaftsjahr_beispiele :
    wirtschaftsjahrWahl true false false false = true ∧ wirtschaftsjahrWahl true true false false = false ∧
    wirtschaftsjahrWahl true false true false = false ∧ wirtschaftsjahrWahl true false false true = false ∧
    wirtschaftsjahrWahl false false false false = false := by decide

/-- § 20 Abs 1 Schlussteil Satz 1: Die Erklärung ist in der Frist für die erste Voranmeldung des abweichenden Wirtschaftsjahres abzugeben.
    @key p20/abs1/s1/satz1 -/
def erklaerungRechtzeitig (erklaerung fristEndeErsteVoranmeldung : Datum) : Bool := Datum.le erklaerung fristEndeErsteVoranmeldung

/-- Nicht-Leerheit: Letzter Tag und Tag danach. -/
theorem erklaerung_beispiele :
    erklaerungRechtzeitig ⟨2026, 5, 15⟩ ⟨2026, 5, 15⟩ = true ∧ erklaerungRechtzeitig ⟨2026, 5, 16⟩ ⟨2026, 5, 15⟩ = false := by decide

/-! ## Kleinunternehmer ohne Erklärungspflicht (§ 21 Abs 6) -/

/-- § 21 Abs 6 Satz 1 und 3: Ein Kleinunternehmer mit Umsätzen nach § 1 Abs 1 Z 1 und 2 von höchstens 55 000 Euro im Veranlagungszeitraum ohne zu entrichtende Steuer
    ist von der Abgabe der Steuererklärung befreit; Hilfsgeschäfte einschließlich Geschäftsveräußerungen bleiben außer Ansatz. Die Grenze wird aus
    `UStG.Kleinunternehmer` übernommen.
    @key p21/abs6/satz1, p21/abs6/satz3 -/
def kleinunternehmerBefreit (kleinunternehmer : Bool) (umsatzCent hilfsgeschaefteCent steuerCent : Nat) : Bool :=
  kleinunternehmer && decide (umsatzCent - hilfsgeschaefteCent ≤ Kleinunternehmer.grenzeCent) && decide (steuerCent = 0)

/-- **Satz (Grenze):** Genau 55 000 Euro befreien, ein Cent mehr nicht; Hilfsgeschäfte zählen nicht mit; zu entrichtende Steuer schließt die Befreiung aus. -/
theorem befreit_grenze :
    kleinunternehmerBefreit true 5500000 0 0 = true ∧ kleinunternehmerBefreit true 5500001 0 0 = false ∧
    kleinunternehmerBefreit true 6000000 500000 0 = true ∧ kleinunternehmerBefreit true 100 0 1 = false ∧
    kleinunternehmerBefreit false 100 0 0 = false := by decide

/-! ## Veranlagung nur auf Antrag (§ 21 Abs 4 Satz 8) und Erstattung (§ 21 Abs 9) -/

/-- § 21 Abs 4 Satz 8: Bestimmte Unternehmer im Sinn des § 19 Abs 1 erster Gedankenstrich (ohne Inlandsumsätze oder nur mit Umsätzen, für die der Leistungsempfänger die Steuer
    schuldet, und mit voller Vorsteuerabzugsberechtigung bei der nach § 19 geschuldeten Steuer) werden nur auf ausdrücklichen schriftlichen Antrag veranlagt.
    @key p21/abs4/satz8 -/
def veranlagtWird (vonSatz8Erfasst antragGestellt : Bool) : Bool := !vonSatz8Erfasst || antragGestellt

/-- Nicht-Leerheit: Ohne Antrag keine Veranlagung der erfassten Unternehmer; sonst immer. -/
theorem veranlagt_beispiele :
    veranlagtWird true false = false ∧ veranlagtWird true true = true ∧ veranlagtWird false false = true := by decide

/-- § 21 Abs 9 (Satz 2 des zweiten Absatzteils): Einem im Gemeinschaftsgebiet ansässigen Unternehmer mit zum Teil vorsteuerabzugsausschließenden Umsätzen wird die Vorsteuer höchstens in der
    Höhe erstattet, in der er im Sitzstaat zum Vorsteuerabzug berechtigt wäre. Der Betrag im Sitzstaat ist Eingabe.
    @key p21/abs9/satz2, p21/abs9/strich1, p21/abs9/strich2, p21/abs9/strich3, p21/abs9/strich4, p21/abs9/strich5 -/
def erstattungsHoechstbetrag (beantragtCent abzugImSitzstaatCent : Nat) : Nat := min beantragtCent abzugImSitzstaatCent

/-- Nicht-Leerheit und Monotonie. -/
theorem erstattung_beispiele :
    erstattungsHoechstbetrag 1000 600 = 600 ∧ erstattungsHoechstbetrag 500 600 = 500 ∧ erstattungsHoechstbetrag 600 600 = 600 := by decide

end AustrianLawLean.UStG.Veranlagung
