import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflegekarenzgeld: Anspruch, Höhe, Antrag und Ende (§§ 21c, 21d, 21e, 21f BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 21c (`NOR40254037`), § 21d (`NOR40254038`), § 21e (`NOR40245792`), § 21f (`NOR40245793`).

Das Modul erfasst den Abschnitt über das Pflegekarenzgeld: wann es gebührt und für wie lange (§ 21c Abs 1 und 3b), wie hoch es ist (§ 21c Abs 2, 3a und 4), wer den Kinderzuschlag bekommt, wann der Antrag zu stellen ist (§ 21d), wie rasch das Verfahren abzuschließen ist und was bei vorzeitigem Ende gilt (§ 21e) und was bei der Auflösung des Arbeitsverhältnisses gilt (§ 21f). Die Grundbeträge des Arbeitslosengeldes (§ 21 AlVG), die Geringfügigkeitsgrenze (§ 5 Abs 2 ASVG) und der Kinderzuschuss (§ 262 Abs 2 ASVG) gehören anderen Gesetzen und sind Parameter. Fristen rechnen nach den Bausteinen der AVG-Fristen (`AustrianLawLean.AVG.Fristen`); das Bundesamt für Soziales und Behindertenwesen ist keine Sozialversicherungsträger-Stelle, das AVG gilt dort nach § 24 BPGG.

Zitate:
* **§ 21c BPGG:**
  * § 21c Abs 1 Satz 1: „Personen, die eine Pflegekarenz gemäß § 14c AVRAG vereinbart haben oder eine solche aufgrund eines Rechtsanspruchs in Anspruch nehmen, sowie Personen, die sich zum Zwecke der Pflegekarenz gemäß § 32 Abs. 1 Z 3 AlVG vom Bezug von Arbeitslosengeld oder Notstandshilfe abgemeldet haben, gebührt für die Dauer der Pflegekarenz, höchstens aber für drei Monate, ein Pflegekarenzgeld nach den Bestimmungen dieses Abschnittes.“
  * § 21c Abs 1 Satz 2: „Personen, die eine Pflegeteilzeit gemäß § 14d AVRAG vereinbart haben oder eine solche aufgrund eines Rechtsanspruchs in Anspruch nehmen, gebührt für die Dauer der Pflegeteilzeit, höchstens aber für drei Monate, ein aliquotes Pflegekarenzgeld.“
  * § 21c Abs 1 Satz 3: „Pro zu betreuender pflegebedürftiger Person gebührt das Pflegekarenzgeld für höchstens sechs Monate.“
  * § 21c Abs 1 Satz 4: „Bei einer neuerlichen Vereinbarung oder Inanspruchnahme einer Pflegekarenz oder Pflegeteilzeit wegen einer wesentlichen Erhöhung des Pflegebedarfs um zumindest eine Pflegegeldstufe (§ 9 Abs. 4) gebührt das Pflegekarenzgeld für höchstens weitere drei Monate pro Person, die Pflegekarenz oder Pflegeteilzeit ausübt, insgesamt aber höchstens sechs Monate pro zu betreuender pflegebedürftiger Person.“
  * § 21c Abs 1 Satz 5: „Eine Pflegekarenz oder eine Pflegeteilzeit nach gleichartigen bundes- oder landesgesetzlichen Regelungen sind wie eine Pflegekarenz oder eine Pflegeteilzeit gemäß §§ 14c und 14d AVRAG zu behandeln.“
  * § 21c Abs 1 Satz 6: „Auf das Pflegekarenzgeld besteht ein Rechtsanspruch.“
  * § 21c Abs 2 Satz 1: „Vor Inanspruchnahme des Pflegekarenzgeldes muss die karenzierte Person aus dem nunmehr karenzierten Arbeitsverhältnis ununterbrochen drei Monate nach dem ASVG vollversichert oder ununterbrochen drei Monate nach dem B-KUVG krankenversichert oder nach einer vergleichbaren landesgesetzlichen Regelung gegenüber einer Krankenfürsorgeanstalt anspruchsberechtigt gewesen sein.“
  * § 21c Abs 2 Satz 2: „Das Pflegekarenzgeld gebührt, soweit in diesem Bundesgesetz oder in einer gemäß Abs. 5 erlassenen Verordnung keine abweichende Regelung erfolgt, in der Höhe des nach den Bestimmungen des § 21 AlVG zu ermittelnden Grundbetrages des Arbeitslosengeldes zuzüglich allfälliger Kinderzuschläge.“
  * § 21c Abs 2 Satz 3: „Der Grundbetrag gebührt bei der Pflegekarenz jedoch mindestens in Höhe der monatlichen Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG und bei der Pflegeteilzeit mindestens in Höhe des aliquoten Teiles der monatlichen Geringfügigkeitsgrenze im Ausmaß der Herabsetzung der Arbeitszeit.“
  * § 21c Abs 2 Satz 4: „Im Falle der Pflegeteilzeit ist für die Ermittlung des Grundbetrages die Differenz der monatlichen Bruttoeinkommen als Bemessungsgrundlage heranzuziehen.“
  * § 21c Abs 2 Satz 5: „Das für den ersten Monat der Pflegeteilzeit ermittelte tägliche Pflegekarenzgeld gebührt für die gesamte Dauer der Pflegeteilzeit.“
  * § 21c Abs 3 Satz 1: „Personen, die zum Zwecke der Sterbebegleitung eines nahen Angehörigen oder der Begleitung von schwerst erkrankten Kindern eine Familienhospizkarenz“
  * § 21c Abs 3 Z 1: „gemäß §§ 14a oder 14b AVRAG oder“
  * § 21c Abs 3 Z 2: „gemäß § 32 Abs. 1 Z 1 oder 2 AlVG oder“
  * § 21c Abs 3 Z 3: „nach gleichartigen landesgesetzlichen Regelungen in Ausführung des Landarbeitsgesetzes 1984 oder“
  * § 21c Abs 3 Z 4: „nach gleichartigen bundes- oder landesgesetzlichen Regelungen“
  * § 21c Abs 3 Schlussteil Satz 1: „in Anspruch nehmen, gebührt für die Dauer der Familienhospizkarenz ein Pflegekarenzgeld nach den Bestimmungen dieses Abschnittes.“
  * § 21c Abs 3 Schlussteil Satz 2: „Aus Mitteln des Ausgleichsfonds für Familienbeihilfen nach dem Familienlastenausgleichsgesetz 1967 sind dem Bund, bis jeweils 31. März eines jeden Jahres, 800.000 € zu den Aufwendungen für das Pflegekarenzgeld zu überweisen.“
  * § 21c Abs 3 Schlussteil Satz 3: „Die Höhe der Mittelzuwendung ist im Jahr 2016 zu evaluieren.“
  * § 21c Abs 3 Schlussteil Satz 4: „Dabei ist insbesondere zu prüfen, inwieweit dieser Überweisungsbetrag angepasst werden muss oder ob die für den Familienhospizkarenz-Härteausgleich budgetierten Mittel eine weitere Überweisung rechtfertigen.“
  * § 21c Abs 3a Satz 1: „Für Personen, die sich gemäß § 32 Abs. 1 AlVG vom Bezug von Arbeitslosengeld oder Notstandshilfe abmelden, gilt eine von Abs. 2 zweiter Satz und Abs. 4 abweichende Regelung.“
  * § 21c Abs 3a Satz 2: „Diese Personen haben Anspruch auf ein tägliches Pflegekarenzgeld in der Höhe des täglichen Arbeitslosengeldes oder der täglichen Notstandshilfe, welche vor Antritt der Pflegekarenz oder der Familienhospizkarenz bezogen wurde oder gebühren würde, jedoch mindestens in Höhe der monatlichen Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG.“
  * § 21c Abs 3b Satz 1: „Personen, die zum Zwecke der Begleitung von Kindern bei Rehabilitationsaufenthalt eine Freistellung von der Arbeitsleistung gegen Entfall des Entgelts“
  * § 21c Abs 3b Z 1: „gemäß § 14e AVRAG, oder“
  * § 21c Abs 3b Z 2: „gemäß § 66a Landarbeitsgesetz 2021, BGBl. I Nr. 78/2021, oder“
  * § 21c Abs 3b Z 3: „nach gleichartigen bundes- oder landesgesetzlichen Regelungen“
  * § 21c Abs 3b Schlussteil: „in Anspruch nehmen, gebührt für die Dauer dieser Freistellung, höchstens aber für vier Wochen pro Kalenderjahr, ein Pflegekarenzgeld nach den Bestimmungen dieses Abschnittes.“
  * § 21c Abs 4 Satz 1: „Kinderzuschläge sind für Kinder, Stief-, Wahl- und Pflegekinder zu gewähren, wenn für diese ein Anspruch auf Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967 besteht und die in Abs. 1 genannten Personen zu deren Unterhalt wesentlich beitragen.“
  * § 21c Abs 4 Satz 2: „Der Kinderzuschlag beträgt für jedes Kind täglich ein Dreißigstel des Kinderzuschusses gemäß § 262 Abs. 2 ASVG, kaufmännisch gerundet auf einen Cent.“
  * § 21c Abs 4 Satz 3: „Beziehen mehrere Personen zeitgleich für denselben nahen Angehörigen ein Pflegekarenzgeld, so gebührt der Kinderzuschlag für dasselbe Kind nur einmal.“
  * § 21c Abs 4 Satz 4: „Der Kinderzuschlag gebührt jener Person, deren Anspruch auf ein Pflegekarenzgeld zuzüglich Kinderzuschlag zuerst festgestellt wurde, bei zeitgleicher Feststellung jener Person, die für die zuschlagsberechtigte Person die Familienbeihilfe bezieht.“
  * § 21c Abs 5 Satz 1: „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz kann durch Verordnung nähere Bestimmungen über die Höhe des Pflegekarenzgeldes festlegen.“
  * § 21c Abs 5 Satz 2: „Dabei kann für die Ermittlung der Bemessungsgrundlage eine andere Anzahl von Kalendermonaten bestimmt und das Ausmaß des Grundbetrages abweichend von dem gemäß § 21 AlVG geltenden Prozentsatz festgelegt werden.“
  * § 21c Abs 5 Satz 3: „Ebenso können zur Berechnung des aliquoten Pflegekarenzgeldes sowie über die zum erforderlichen Nachweis über das Vorliegen einer demenziellen Erkrankung zu erbringenden Unterlagen nähere Bestimmungen getroffen werden.“
  * § 21c Abs 6 Satz 1: „Die Aufwendungen für das Pflegekarenzgeld und die sozialrechtliche Absicherung für die Bediensteten, für die bundes- oder landesgesetzliche dienstrechtliche Regelungen im Sinne des Art. 10 Abs. 1 Z 16, Art. 14, Art. 14a oder Art. 21 des B-VG gelten, werden vom Bundesministerium für Arbeit, Soziales und Konsumentenschutz vorfinanziert.“
  * § 21c Abs 6 Satz 2: „Das Bundesministerium für Finanzen ist verpflichtet, dem Bundesministerium für Arbeit, Soziales und Konsumentenschutz die vorfinanzierten Aufwendungen auf Basis einer Abrechnung (erstmalig im August 2014) jährlich zu ersetzen (erstmalig im Februar 2015).“
  * § 21c Abs 6 Satz 3: „Ergeben sich nachträgliche Änderungen in den jeweiligen Auszahlungsbeträgen für die Bediensteten im Sinne des ersten Satzes, werden diese im Rahmen der nächsten Abrechnung berücksichtigt und entsprechend gegengerechnet.“
* **§ 21d BPGG:**
  * § 21d Abs 1 Satz 1: „Über die Gewährung, Entziehung oder Neubemessung eines Pflegekarenzgeldes entscheidet das Bundesamt für Soziales und Behindertenwesen mittels Mitteilung.“
  * § 21d Abs 1 Satz 2: „Der Antragsteller hat das Recht, binnen vier Wochen nach Zustellung dieser Mitteilung darüber einen Bescheid zu verlangen.“
  * § 21d Abs 2 Satz 1: „Anträge auf Gewährung eines Pflegekarenzgeldes sind unter Anschluss“
  * § 21d Abs 2 Z 1: „Vereinbarung oder sonstigen Nachweises über die Inanspruchnahme der Pflegekarenz oder Pflegeteilzeit,“
  * § 21d Abs 2 Z 2: „eines Nachweises über die Inanspruchnahme einer Familienhospizkarenz,“
  * § 21d Abs 2 Z 3: „einer Bestätigung des Arbeitsmarktservices über die Abmeldung gemäß § 32 Abs. 1 AlVG und über die Höhe der Leistung aus der Arbeitslosenversicherung,“
  * § 21d Abs 2 Z 4: „einer Erklärung des Antragstellers, dass die Pflege und Betreuung für die Dauer der Pflegekarenz oder Pflegeteilzeit überwiegend erbracht wird,“
  * § 21d Abs 2 Z 5: „eines Nachweises über die Höhe des reduzierten Entgelts im ersten Monat der Pflegeteilzeit,“
  * § 21d Abs 2 Z 6: „eines Nachweises über den Anspruch auf Kinderzuschläge,“
  * § 21d Abs 2 Z 7: „eines Nachweises über die Inanspruchnahme der Begleitung von Kindern bei einem Rehabilitationsaufenthalt“
  * § 21d Abs 2 Schlussteil Satz 1: „beim Bundesamt für Soziales und Behindertenwesen einzubringen.“
  * § 21d Abs 2 Schlussteil Satz 2: „Wird der Antrag bei einer anderen Behörde, einem Sozialversicherungsträger, einem Gericht oder einem Gemeindeamt eingebracht, so ist der Antrag unverzüglich an das Bundesamt für Soziales und Behindertenwesen weiterzuleiten.“
  * § 21d Abs 3 Satz 1: „Wird eine Pflegekarenz oder Pflegeteilzeit aufgrund eines Rechtsanspruchs in Anspruch genommen und erfolgt in diesem Zeitraum keine weitere Vereinbarung, so gilt die Beantragung des Pflegekarenzgeldes bis zur Beendigung der Maßnahme, längstens bis zwei Monate nach Beginn der Pflegekarenz bzw. Pflegeteilzeit, als fristgerecht.“
  * § 21d Abs 3 Satz 2: „In den übrigen Fällen beträgt die Antragsfrist zwei Monate ab Beginn der Maßnahme.“
  * § 21d Abs 3 Satz 3: „Wird der Antrag nach der Frist von zwei Monaten, jedoch vor dem Ende der Pflegekarenz, Pflegeteilzeit oder Familienhospizkarenz gestellt, gebührt das Pflegekarenzgeld ab dem Tag der Antragstellung.“
  * § 21d Abs 3 Satz 4: „Verspätete Anträge sind zurückzuweisen.“
  * § 21d Abs 4: „§ 9 Abs. 4 ist sinngemäß anzuwenden; die Entziehung oder Neubemessung des Pflegekarenzgeldes sowie der Kinderzuschläge wird mit dem Tag wirksam, an dem diese Änderung eingetreten ist.“
* **§ 21e BPGG:**
  * § 21e Abs 1: „Wenn ein Angehöriger erklärt, eine Pflegekarenz oder Pflegeteilzeit in Anspruch nehmen zu wollen, und das Verfahren auf Gewährung oder Erhöhung des Pflegegeldes noch nicht abgeschlossen ist, hat der Entscheidungsträger (§ 22) dieses Verfahren grundsätzlich binnen zwei Wochen ab Einlangen der Erklärung abzuschließen.“
  * § 21e Abs 2 Satz 1: „Die Auszahlung des Pflegekarenzgeldes sowie der Kinderzuschläge erfolgt jeweils an einem bestimmten Tag im Monat für einen Monat im Nachhinein.“
  * § 21e Abs 2 Satz 2: „Diese Geldleistungen sind bargeldlos zu erbringen, wenn und solange der Anspruchsberechtigte nicht ausdrücklich Barzahlung verlangt.“
  * § 21e Abs 3: „Wird die Pflegekarenz, die Pflegeteilzeit oder die Familienhospizkarenz vorzeitig beendet (14 Tage nach Wegfall des Grundes für die jeweilige Maßnahme), so ist zu viel ausbezahltes Pflegekarenzgeld zurückzuzahlen.“
  * § 21e Abs 4: „Der Dachverband der Sozialversicherungsträger ist verpflichtet, dem Bundesamt für Soziales und Behindertenwesen auf automationsunterstütztem Weg die Bemessungsgrundlagen für die Berechnung der Höhe des Pflegekarenzgeldes zu übermitteln.“
  * § 21e Abs 5: „Die Bundesrechenzentrum GmbH hat als Auftragsverarbeiter gemäß Art. 4 Z 8 der Datenschutz-Grundverordnung bei der Berechnung und Zahlbarstellung des Pflegekarenzgeldes sowie an der Durchführung der Verfahren mitzuwirken.“
  * § 21e Abs 6 Satz 1: „Das Bundesamt für Soziales und Behindertenwesen ist zur Verarbeitung von personenbezogenen Daten insoweit ermächtigt, als diese zur Erfüllung der in § 21d Abs. 1 normierten gesetzlichen Aufgaben eine wesentliche Voraussetzung sind.“
  * § 21e Abs 6 Satz 2: „Die in Frage kommenden Datenarten sind:“
  * § 21e Abs 6 Z 1 Satz 1: „Stammdaten der Antragsteller:“
  * § 21e Abs 6 Z 1 lit a: „Namen (Vornamen, Familiennamen),“
  * § 21e Abs 6 Z 1 lit b: „Sozialversicherungsnummer und Geburtsdatum,“
  * § 21e Abs 6 Z 1 lit c: „Geschlecht,“
  * § 21e Abs 6 Z 1 lit d: „Adresse des Wohnsitzes oder Aufenthaltsortes,“
  * § 21e Abs 6 Z 1 lit e: „Telefonnummer,“
  * § 21e Abs 6 Z 1 lit f: „Bankverbindung und Kontonummer“
  * § 21e Abs 6 Z 2 Satz 1: „personenbezogene Daten über wirtschaftliche und soziale Rahmenbedingungen der Antragsteller:“
  * § 21e Abs 6 Z 2 lit a: „unterhaltsberechtigte Kinder,“
  * § 21e Abs 6 Z 2 lit b: „ausgeübte (geringfügige) Erwerbstätigkeiten,“
  * § 21e Abs 6 Z 2 lit c: „Einkommen,“
  * § 21e Abs 6 Z 2 lit d: „Versicherungszeiten,“
  * § 21e Abs 6 Z 2 lit e: „Bemessungsgrundlagen und“
  * § 21e Abs 6 Z 2 lit f: „Höhe der Leistung aus der Arbeitslosenversicherung;“
  * § 21e Abs 6 Z 3 Satz 1: „personenbezogene Daten der pflegebedürftigen Personen:“
  * § 21e Abs 6 Z 3 lit a: „Namen (Vornamen, Familiennamen),“
  * § 21e Abs 6 Z 3 lit b: „Sozialversicherungsnummer und Geburtsdatum,“
  * § 21e Abs 6 Z 3 lit c: „Pflegegeldstufe.“
  * § 21e Abs 7 Satz 1: „Für Zeiträume, in denen ein Pflegekarenzgeld gebührt, sind finanzielle Zuwendungen gemäß § 21a nicht möglich.“
  * § 21e Abs 7 Satz 2: „Personen, die eine Pflegekarenz gemäß § 14c AVRAG oder eine Pflegeteilzeit gemäß § 14d AVRAG vereinbart oder auf Grund eines Rechtsanspruchs in Anspruch genommen haben, können für diese Dauer keine Zuwendungen gemäß § 21b beziehen, wenn der zu betreuende Angehörige Dienstleistungen im Sinne einer 24-Stunden-Betreuung in Anspruch nimmt, für die eine Förderung gemäß § 21b für denselben Zeitraum gewährt wird.“
  * § 21e Abs 7 Satz 3: „Die §§ 10, 11, 15, 18 Abs. 4, 21, 24, 26, 27 Abs. 5, 32 und 33a gelten sinngemäß.“
* **§ 21f BPGG:**
  * § 21f Abs 1 Satz 1: „Bei Auflösung des Arbeitsverhältnisses während der Pflegekarenz oder der Pflegeteilzeit endet der Anspruch auf Pflegekarenzgeld mit dem Ende des Arbeitsverhältnisses.“
  * § 21f Abs 1 Satz 2: „Wenn aber das Arbeitsverhältnis durch den Arbeitgeber während der Pflegekarenz aufgelöst wird, gebührt das Pflegekarenzgeld für die ursprünglich vereinbarte oder beabsichtigte Dauer Dauer der Pflegekarenz.“
  * § 21f Abs 2: „Wird das Arbeitsverhältnis vom Arbeitgeber während einer Pflegeteilzeit aufgelöst, so gebührt ab dem Ende des Arbeitsverhältnisses anstelle des aliquoten Pflegekarenzgeldes bis zum Ende der vereinbarten oder beabsichtigten Dauer Dauer der Pflegeteilzeit das Pflegekarenzgeld in voller Höhe.“
  * § 21f Abs 3: „In Fällen einer Familienhospizkarenz sind die Abs. 1 und 2 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 21c (0 Treffer), § 21d (0), § 21e (0), § 21f (0). Nicht abgefragt: VwGH und VfGH. Es gibt keine Rechtssätze, die hier einzuordnen wären (0 Treffer heißt nicht, dass es keine Rechtsprechung gäbe, nur, dass der Abruf keine lieferte).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt (keine Rechtsprechung abgerufen). Zwei Wortlautfragen sind offen und stehen unter den Annahmen: Der Wortlaut des § 21c Abs 3a Satz 2 vergleicht ein tägliches Arbeitslosengeld mit einer monatlichen Geringfügigkeitsgrenze, und § 21d Abs 3 nennt für die Rechtzeitigkeit einmal „bis zur Beendigung“, einmal „vor dem Ende“.

## Befunde

* **Drei Monate je Person, sechs je pflegebedürftiger Person (`bezugsmonate_beispiele`):** Das Pflegekarenzgeld gebührt je Person höchstens drei Monate, nach einer wesentlichen Erhöhung des Pflegebedarfs um mindestens eine Stufe höchstens weitere drei Monate, insgesamt höchstens sechs Monate je gepflegter Person.
* **Höhe nie unter der Geringfügigkeitsgrenze (`grundbetrag_beispiele`):** Der Grundbetrag ist der des Arbeitslosengeldes, bei Pflegekarenz mindestens die Geringfügigkeitsgrenze, bei Pflegeteilzeit mindestens deren aliquoter Teil im Ausmaß der Herabsetzung der Arbeitszeit.
* **Kinderzuschlag nur einmal je Kind (`kinderzuschlagEmpfaenger_beispiele`):** Er gebührt der Person mit der früher festgestellten Leistung, bei gleichzeitiger Feststellung der Person, die die Familienbeihilfe bezieht; bleibt auch das offen, ist der Empfänger nicht bestimmt.
* **Antrag binnen zwei Monaten, danach ab Antragstag, nach dem Ende zurückgewiesen (`antragsausgang_beispiele`).**
* **Auflösung des Arbeitsverhältnisses (`anspruchsEnde_beispiele`):** Löst der Arbeitgeber auf, gebührt das Pflegekarenzgeld bis zum vereinbarten Ende, bei Pflegeteilzeit dann in voller Höhe; bei anderer Auflösung endet der Anspruch mit dem Arbeitsverhältnis.

**Annahmen:**

* **Dauer nach Erhöhung (§ 21c Abs 1 Satz 4):** Die ersten drei Monate je Person gelten für die erste Maßnahme; bei einer neuerlichen Vereinbarung wegen wesentlicher Erhöhung des Pflegebedarfs um mindestens eine Stufe kommen höchstens weitere drei Monate hinzu (`bezugsmonate 1 1 true 5 = 3`), insgesamt höchstens sechs je Person und je pflegebedürftiger Person. Ohne Erhöhung liest das Modell Satz 1 und 2 als drei Monate je Person insgesamt (Lesart; der Wortlaut sagt nicht ausdrücklich, ob eine neuerliche Vereinbarung ohne Erhöhung weitere Monate bis zur Grenze von drei erlaubt; das Modell erlaubt sie, bis die drei Monate verbraucht sind).
* **Verfahrensrecht:** Die Zuwendungsentscheidung nach § 21d trifft das Bundesamt für Soziales und Behindertenwesen, das nicht zu den Sozialversicherungsträgern zählt; dort gilt nach § 24 BPGG das AVG, deshalb rechnet `bescheidVerlangenEnde` (§ 21d) ohne Parameter nach den AVG-Bausteinen. Die Frist des § 21e Abs 1 knüpft dagegen an den Entscheidungsträger nach § 22 an, also einen Sozialversicherungsträger; `abschlussEnde` hat deshalb den Parameter `Verfahren` (AVG-Zweig wie bisher, ASVG-Zweig `none`, weil die ASVG-Fristregeln nicht gelesen sind), wie in den anderen Modulen.
* **Monatliche Beträge:** Der Wortlaut des § 21c Abs 3a Satz 2 stellt das tägliche Arbeitslosengeld der monatlichen Geringfügigkeitsgrenze gegenüber, ohne eine Umrechnung zu nennen. Das Modell rechnet den Grundbetrag und die Untergrenze als Monatsbeträge in Cent und überlässt die Umrechnung dem Aufrufer.
* **Rundung des Kinderzuschlags:** § 21c Abs 4 Satz 2 sagt „kaufmännisch gerundet auf einen Cent“; das Modell rundet auf halbe Cent auf (`kinderzuschlagTag`).
* **Antragsfrist (§ 21d Abs 3):** Zwei Monate nach Beginn der Maßnahme enden am gleichen Tag des zweiten Folgemonats, bei freiem Tag am nächsten Werktag (§ 32 Abs 2 und § 33 Abs 2 AVG, Annahme). Am Endtag ist der Antrag noch rechtzeitig. „Bis zur Beendigung“ der Maßnahme zählt den Tag der Beendigung mit, „vor dem Ende“ in Satz 3 nicht (wörtliche Lesart).
* **Vier Wochen (§ 21c Abs 3b):** Vier Wochen sind 28 Tage.
* Die Tatsachen (Vereinbarung, Vorversicherung, Erklärung, Zeitpunkte) bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p21c/abs1/satz5: Gleichbehandlung gleichartiger bundes- oder landesgesetzlicher Regelungen mit Pflegekarenz und Pflegeteilzeit nach dem AVRAG; die Landesregelungen sind nicht Teil des Modells, der Aufrufer gibt die Maßnahme an.
* @nicht-modelliert p21c/abs3/s1/satz2: Überweisung von 800.000 Euro jährlich aus dem Ausgleichsfonds für Familienbeihilfen an den Bund bis 31. März; Finanzierungsvorschrift ohne Wirkung auf den Anspruch.
* @nicht-modelliert p21c/abs3/s1/satz3: Pflicht, die Höhe der Mittelzuwendung im Jahr 2016 zu evaluieren; Auftrag an die Verwaltung ohne Rechenregel.
* @nicht-modelliert p21c/abs3/s1/satz4: Inhalt der Evaluierung; Auftrag an die Verwaltung ohne Rechenregel.
* @nicht-modelliert p21c/abs5: Verordnungsermächtigung für nähere Bestimmungen über die Höhe (Bemessungsgrundlage, Prozentsatz, aliquotes Pflegekarenzgeld, Nachweis einer Demenz); die Verordnung ist nicht Gegenstand des Moduls, ihre Werte kann der Aufrufer als Parameter einsetzen.
* @nicht-modelliert p21c/abs6: Vorfinanzierung der Aufwendungen für Bedienstete nach den dienstrechtlichen Regelungen durch das Sozialministerium und jährlicher Ersatz durch das Finanzministerium; Finanzierungsvorschrift zwischen Bundesstellen.
* @nicht-modelliert p21d/abs1/satz1: Entscheidung über Gewährung, Entziehung oder Neubemessung durch das Bundesamt für Soziales und Behindertenwesen mittels Mitteilung; Zuständigkeits- und Formvorschrift. Das Recht auf einen Bescheid steht in `bescheidVerlangenEnde`.
* @nicht-modelliert p21d/abs2: Beilagen zum Antrag (Z 1 bis 7) und Einbringung beim Bundesamt samt Weiterleitung bei Einbringung bei einer anderen Stelle; Verfahrensvorschrift ohne Rechenregel für den Anspruch.
* @nicht-modelliert p21d/abs4: Wirksamkeit von Entziehung oder Neubemessung mit dem Tag der Änderung; die Regel nennt nur den Tag des Ereignisses, es gibt nichts zu rechnen.
* @nicht-modelliert p21e/abs2: Auszahlung an einem bestimmten Tag im Monat für einen Monat im Nachhinein, bargeldlos, wenn nicht ausdrücklich Barzahlung verlangt wird; Zahlungsmodalität ohne Rechenregel für den Anspruch.
* @nicht-modelliert p21e/abs4: Pflicht des Dachverbands, dem Bundesamt die Bemessungsgrundlagen elektronisch zu übermitteln; Datenübermittlung ohne Rechenregel.
* @nicht-modelliert p21e/abs5: Mitwirkung der Bundesrechenzentrum GmbH als Auftragsverarbeiter; Organisationsvorschrift.
* @nicht-modelliert p21e/abs6: Ermächtigung zur Verarbeitung personenbezogener Daten samt Aufzählung der Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21e/abs7/satz3: Sinngemäße Anwendung der §§ 10, 11, 15, 18 Abs 4, 21, 24, 26, 27 Abs 5, 32 und 33a; Verweis auf andere Vorschriften des BPGG. Anzeige, Rückersatz und Pfändung stehen in `AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung`.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 101 Mutanten, 99 gültig, 99 getötet, 0 überlebt, 2 ungültig.

* **Überlebende:** Keine.
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** `pflegeteilzeitTagesbetrag` (Listenzugriff): von Hand geprüft, `getLast?` statt `head?` bricht `pflegeteilzeitTagesbetrag_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21c, 21d, 21e, 21f BPGG | `gebuehrtDemGrundeNach_beispiele`, `bezugsmonate_beispiele`, `bezugsmonate_hoechstens_sechs`, `rehaBegleitungTage_beispiele`

namespace AustrianLawLean.BPGG.Pflegekarenzgeld

open AustrianLawLean.AVG.Fristen (Datum Tag Kalender fristEndeWochen fristEndeMonate kalender2026 tagNr)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Anspruch und Dauer (§ 21c Abs 1 und 3b) -/

/-- Die Tatsachen zum Anspruch auf Pflegekarenzgeld. -/
structure Anspruchslage where
  /-- Pflegekarenz oder Pflegeteilzeit nach §§ 14c, 14d AVRAG vereinbart oder auf Grund eines Rechtsanspruchs in Anspruch genommen, oder Abmeldung vom
  Bezug von Arbeitslosengeld oder Notstandshilfe nach § 32 Abs 1 Z 3 AlVG. -/
  massnahme : Bool
  /-- Aus dem karenzierten Arbeitsverhältnis ununterbrochen drei Monate nach dem ASVG vollversichert (oder nach dem B-KUVG krankenversichert, oder nach einer
  vergleichbaren landesgesetzlichen Regelung anspruchsberechtigt) gewesen (Abs 2 Satz 1). -/
  vorversichertDreiMonate : Bool
  /-- Erklärung des Antragstellers, dass die Pflege und Betreuung für die Dauer überwiegend erbracht wird (§ 21d Abs 2 Z 4). -/
  pflegeUeberwiegendErklaert : Bool
  deriving DecidableEq, Repr

/-- **§ 21c Abs 1 Satz 1 und 6, Abs 2 Satz 1:** Das Pflegekarenzgeld gebührt dem Grunde nach, wenn die Maßnahme vorliegt und die Vorversicherung besteht; die Erklärung der
überwiegenden Pflege ist Antragsvoraussetzung (§ 21d Abs 2 Z 4). Es besteht ein Rechtsanspruch (kein Ermessen).
@key p21c/abs1/satz1
@key p21c/abs1/satz6
@key p21c/abs2/satz1
@key p21d/abs2/z4 -/
def gebuehrtDemGrundeNach (a : Anspruchslage) : Bool := a.massnahme && a.vorversichertDreiMonate && a.pflegeUeberwiegendErklaert

/-- **§ 21c Abs 1 Satz 1 bis 4:** Wie viele Monate gebühren noch? Die erste Maßnahme einer Person gebührt höchstens drei Monate (Satz 1 und 2). Bei einer neuerlichen Vereinbarung wegen einer
wesentlichen Erhöhung des Pflegebedarfs um mindestens eine Pflegegeldstufe gebühren höchstens weitere drei Monate (Satz 4); ohne Erhöhung bleibt es bei den drei Monaten je Person insgesamt (Lesart,
siehe Annahmen). Je Person gelten höchstens sechs Monate und je zu betreuender pflegebedürftiger Person insgesamt höchstens sechs Monate (Satz 3 und 4). `beantragt` ist die Dauer der Maßnahme in Monaten.
@key p21c/abs1/satz1
@key p21c/abs1/satz2
@key p21c/abs1/satz3
@key p21c/abs1/satz4 -/
def bezugsmonate (bisherDiesePerson bisherInsgesamt : Nat) (erhoehungUmStufe : Bool) (beantragt : Nat) : Nat :=
  -- Die Grenze „6 − bisherDiesePerson“ ist wegen der Grenze je pflegebedürftiger Person (6 − bisherInsgesamt) nur dann überflüssig, wenn bisherDiesePerson ≤ bisherInsgesamt gilt; sie bleibt als eigene Wortlautgrenze (Satz 3 und 4: je Person) stehen.
  let folgezeitraum := if bisherDiesePerson = 0 || erhoehungUmStufe then 3 else 3 - bisherDiesePerson
  min beantragt (min folgezeitraum (min (6 - bisherDiesePerson) (6 - bisherInsgesamt)))

/-- **§ 21c Abs 3b:** Bei Begleitung von Kindern bei Rehabilitationsaufenthalt gebührt das Pflegekarenzgeld höchstens vier Wochen (28 Tage) je Kalenderjahr.
@key p21c/abs3b/s1
@key p21c/abs3b/satz1
@key p21c/abs3b/z1
@key p21c/abs3b/z2
@key p21c/abs3b/z3 -/
def rehaBegleitungTage (bisherImKalenderjahr beantragt : Nat) : Nat := min beantragt (28 - bisherImKalenderjahr)

/-- **§ 21c Abs 3:** Bei Familienhospizkarenz gebührt das Pflegekarenzgeld für die Dauer der Familienhospizkarenz; eine Höchstdauer in Monaten nennt der Wortlaut nicht. Die Dauer in Tagen zählt
Beginn- und Endtag mit (Annahme; endet die Karenz vor ihrem Beginn, ist sie null).
@key p21c/abs3/satz1
@key p21c/abs3/z1
@key p21c/abs3/z2
@key p21c/abs3/z3
@key p21c/abs3/z4
@key p21c/abs3/s1/satz1 -/
def dauerFamilienhospizkarenz (beginn ende : Tag) : Nat := if ende < beginn then 0 else ende - beginn + 1

/-! ## Höhe (§ 21c Abs 2, 3a und 4) -/

/-- **§ 21c Abs 2 Satz 2 bis 4:** Der Grundbetrag ist der Grundbetrag des Arbeitslosengeldes nach § 21 AlVG (Monatsbetrag in Cent, Annahme), mindestens aber bei Pflegekarenz
die monatliche Geringfügigkeitsgrenze, bei Pflegeteilzeit der aliquote Teil im Ausmaß der Herabsetzung der Arbeitszeit (`herabsetzungProzent`, 0 bis 100).
Bei Pflegekarenz ist die Herabsetzung 100.
@key p21c/abs2/satz2
@key p21c/abs2/satz3
@key p21c/abs2/satz4 -/
def grundbetrag (algGrundbetrag geringfuegigkeitsgrenze herabsetzungProzent : Nat) : Nat :=
  max algGrundbetrag (geringfuegigkeitsgrenze * herabsetzungProzent / 100)

/-- **§ 21c Abs 2 Satz 5:** Das für den ersten Monat der Pflegeteilzeit ermittelte tägliche Pflegekarenzgeld gilt für die gesamte Dauer; spätere Monatswerte ändern nichts
(Liste der monatlich ermittelten Tagesbeträge; leer: `none`, kein Wert).
@key p21c/abs2/satz5 -/
def pflegeteilzeitTagesbetrag (ermittelteTagesbetraegeJeMonat : List Nat) : Option Nat := ermittelteTagesbetraegeJeMonat.head?

/-- **§ 21c Abs 3a:** Wer sich nach § 32 Abs 1 AlVG vom Bezug abgemeldet hat, bekommt (abweichend von Abs 2 Satz 2 und Abs 4) das Arbeitslosengeld oder die Notstandshilfe, die vor Antritt bezogen
wurde oder gebühren würde, mindestens die Geringfügigkeitsgrenze (beide Werte in derselben Einheit; der Wortlaut vergleicht ein tägliches mit einem monatlichen Maß, siehe Annahmen).
@key p21c/abs3a/satz1
@key p21c/abs3a/satz2 -/
def betragAbgemeldet (algOderNotstandshilfe geringfuegigkeitsgrenze : Nat) : Nat := max algOderNotstandshilfe geringfuegigkeitsgrenze

/-- **§ 21c Abs 4 Satz 2:** Der Kinderzuschlag beträgt für jedes Kind täglich ein Dreißigstel des Kinderzuschusses nach § 262 Abs 2 ASVG, kaufmännisch gerundet auf einen Cent
(ab einem halben Cent aufwärts).
@key p21c/abs4/satz2 -/
def kinderzuschlagTag (kinderzuschuss : Nat) : Nat := (kinderzuschuss + 15) / 30

/-- **§ 21c Abs 4 Satz 1:** Kinderzuschläge gebühren für Kinder, Stief-, Wahl- und Pflegekinder, wenn Familienbeihilfe besteht und die Person zu deren Unterhalt wesentlich
beiträgt (Wertung).
@key p21c/abs4/satz1 -/
def kinderzuschlagBerechtigt (familienbeihilfeBesteht : Bool) (unterhaltWesentlich : Wertung) : Wertung :=
  if familienbeihilfeBesteht = false then .nein else unterhaltWesentlich

/-- Wer den Kinderzuschlag bekommt, wenn zwei Personen zeitgleich Pflegekarenzgeld für denselben nahen Angehörigen beziehen. -/
inductive Empfaenger where
  /-- Die erste Person. -/
  | erste
  /-- Die zweite Person. -/
  | zweite
  /-- Das Gesetz entscheidet den Fall nicht (gleichzeitige Feststellung, und weder genau eine Person bezieht die Familienbeihilfe). -/
  | nichtBestimmt
  deriving DecidableEq, Repr

/-- **§ 21c Abs 4 Satz 3 und 4:** Bei zeitgleichem Bezug gebührt der Kinderzuschlag nur einmal: der Person, deren Anspruch zuerst festgestellt wurde, bei zeitgleicher Feststellung
der Person, die die Familienbeihilfe bezieht.
@key p21c/abs4/satz3
@key p21c/abs4/satz4 -/
def kinderzuschlagEmpfaenger (feststellungErste feststellungZweite : Tag) (ersteBeziehtFamilienbeihilfe zweiteBeziehtFamilienbeihilfe : Bool) : Empfaenger :=
  if feststellungErste < feststellungZweite then .erste
  else if feststellungZweite < feststellungErste then .zweite
  else if ersteBeziehtFamilienbeihilfe = true && zweiteBeziehtFamilienbeihilfe = false then .erste
  else if zweiteBeziehtFamilienbeihilfe = true && ersteBeziehtFamilienbeihilfe = false then .zweite
  else .nichtBestimmt

/-- **§ 21c Abs 2 Satz 2 und Abs 4:** Das tägliche Pflegekarenzgeld ist der tägliche Grundbetrag (Annahme: vom Aufrufer als Tagesbetrag aus dem Monatsbetrag gerechnet) plus
Kinderzuschläge für `kinder` zuschlagsberechtigte Kinder.
@key p21c/abs2/satz2
@key p21c/abs4/satz1 -/
def tagesbetrag (grundbetragTag kinderzuschuss kinder : Nat) : Nat := grundbetragTag + kinder * kinderzuschlagTag kinderzuschuss

/-! ## Antrag (§ 21d) -/

/-- **§ 21d Abs 1 Satz 2:** Der Antragsteller kann binnen vier Wochen nach Zustellung der Mitteilung einen Bescheid verlangen; Frist wie bei Wochenfristen.
@key p21d/abs1/satz2 -/
def bescheidVerlangenEnde (k : Kalender) (zustellungMitteilung : Tag) : Tag := fristEndeWochen k zustellungMitteilung 4

/-- Der Ausgang eines Antrags nach § 21d Abs 3. -/
inductive Antragsausgang where
  /-- Fristgerecht: das Pflegekarenzgeld gebührt ab Beginn der Maßnahme. -/
  | abBeginn
  /-- Nach der Frist, aber vor dem Ende der Maßnahme: das Pflegekarenzgeld gebührt ab dem Tag der Antragstellung. -/
  | abAntragstag
  /-- Verspätet: der Antrag ist zurückzuweisen. -/
  | zurueckgewiesen
  deriving DecidableEq, Repr

/-- **§ 21d Abs 3:** Wird eine Pflegekarenz oder Pflegeteilzeit auf Grund eines Rechtsanspruchs ohne weitere Vereinbarung in Anspruch genommen, gilt der Antrag bis zur
Beendigung der Maßnahme, längstens bis zwei Monate nach Beginn, als fristgerecht; sonst beträgt die Antragsfrist zwei Monate ab Beginn. Danach, aber vor dem Ende der
Maßnahme: ab Antragstag; sonst zurückzuweisen.
@key p21d/abs3/satz1
@key p21d/abs3/satz2
@key p21d/abs3/satz3
@key p21d/abs3/satz4 -/
def antragsausgang (k : Kalender) (beginn : Datum) (massnahmeEnde antrag : Tag) (rechtsanspruchOhneVereinbarung : Bool) : Antragsausgang :=
  let fristEnde := fristEndeMonate k beginn 2
  let fristgerecht :=
    if rechtsanspruchOhneVereinbarung then decide (antrag ≤ massnahmeEnde) && decide (antrag ≤ fristEnde)
    else decide (antrag ≤ fristEnde)
  if fristgerecht then .abBeginn
  else if decide (antrag < massnahmeEnde) then .abAntragstag
  else .zurueckgewiesen

/-! ## Verfahren und vorzeitiges Ende (§ 21e) -/

/-- **§ 21e Abs 1:** Ist ein Verfahren auf Gewährung oder Erhöhung des Pflegegeldes noch nicht abgeschlossen, schließt der Entscheidungsträger es grundsätzlich binnen zwei Wochen
ab Einlangen der Erklärung ab.
@key p21e/abs1 -/
def abschlussEnde (v : Verfahren) (k : Kalender) (einlangenErklaerung : Tag) : Option Tag := nachVerfahren v (fristEndeWochen k einlangenErklaerung 2)

/-- **§ 21e Abs 3:** Die Maßnahme gilt als vorzeitig beendet 14 Tage nach Wegfall des Grundes.
@key p21e/abs3 -/
def vorzeitigBeendetAm (wegfall : Tag) : Tag := wegfall + 14

/-- **§ 21e Abs 3:** Zu viel ausbezahltes Pflegekarenzgeld ist zurückzuzahlen (Cent, nie negativ).
@key p21e/abs3 -/
def zuViel (ausbezahlt gebuehrend : Nat) : Nat := ausbezahlt - gebuehrend

/-- **§ 21e Abs 7 Satz 1:** Für Zeiträume, in denen Pflegekarenzgeld gebührt, sind Zuwendungen nach § 21a nicht möglich. `true` heißt nur: nicht durch diese Vorschrift ausgeschlossen; die übrigen Voraussetzungen
prüft `AustrianLawLean.BPGG.SachleistungenZuwendungen.zuwendung21a`.
@key p21e/abs7/satz1 -/
def zuwendung21aNichtAusgeschlossen (pflegekarenzgeldGebuehrt : Bool) : Bool := !pflegekarenzgeldGebuehrt

/-- **§ 21e Abs 7 Satz 2:** Wer Pflegekarenz oder Pflegeteilzeit vereinbart oder in Anspruch genommen hat, bezieht für diese Dauer keine Zuwendung nach § 21b, wenn der
zu betreuende Angehörige eine 24-Stunden-Betreuung in Anspruch nimmt, für die für denselben Zeitraum eine Förderung nach § 21b gewährt wird.
@key p21e/abs7/satz2 -/
def zuwendung21bNichtAusgeschlossen (karenzOderTeilzeit betreuungMitFoerderung : Bool) : Bool := !(karenzOderTeilzeit && betreuungMitFoerderung)

/-! ## Auflösung des Arbeitsverhältnisses (§ 21f) -/

/-- Die Höhe des Pflegekarenzgeldes nach der Auflösung. -/
inductive Hoehe where
  /-- Aliquot (Pflegeteilzeit). -/
  | aliquot
  /-- In voller Höhe. -/
  | voll
  deriving DecidableEq, Repr

/-- **§ 21f Abs 1 Satz 1 und 2, Abs 2:** Der Anspruch endet mit dem Ende des Arbeitsverhältnisses; wird es vom Arbeitgeber während der Pflegekarenz (Abs 1 Satz 2) oder der Pflegeteilzeit
(Abs 2) aufgelöst, gebührt das Pflegekarenzgeld bis zum Ende der vereinbarten oder beabsichtigten Dauer.
@key p21f/abs1/satz1
@key p21f/abs1/satz2
@key p21f/abs2
@key p21f/abs3 -/
def anspruchsEnde (aufloesungDurchArbeitgeber : Bool) (endeArbeitsverhaeltnis vereinbartesEnde : Tag) : Tag :=
  if aufloesungDurchArbeitgeber then vereinbartesEnde else endeArbeitsverhaeltnis

/-- **§ 21f Abs 2:** Bei Pflegeteilzeit, die der Arbeitgeber auflöst, gebührt ab dem Ende des Arbeitsverhältnisses statt des aliquoten das volle Pflegekarenzgeld; sonst bleibt die Höhe
(bei Pflegeteilzeit aliquot, bei Pflegekarenz voll).
@key p21f/abs2 -/
def hoeheNachAufloesung (pflegeteilzeit aufloesungDurchArbeitgeber : Bool) : Hoehe :=
  if pflegeteilzeit && !aufloesungDurchArbeitgeber then .aliquot else .voll

/-! ## Sätze -/

/-- Dem Grunde nach gebührt Pflegekarenzgeld nur mit Maßnahme, Vorversicherung und Erklärung. -/
theorem gebuehrtDemGrundeNach_beispiele :
    gebuehrtDemGrundeNach { massnahme := true, vorversichertDreiMonate := true, pflegeUeberwiegendErklaert := true } = true ∧
    gebuehrtDemGrundeNach { massnahme := false, vorversichertDreiMonate := true, pflegeUeberwiegendErklaert := true } = false ∧
    gebuehrtDemGrundeNach { massnahme := true, vorversichertDreiMonate := false, pflegeUeberwiegendErklaert := true } = false ∧
    gebuehrtDemGrundeNach { massnahme := true, vorversichertDreiMonate := true, pflegeUeberwiegendErklaert := false } = false := by
  decide

/-- Bezugsmonate: drei je Person; mit Erhöhung drei weitere, aber insgesamt sechs je gepflegter Person; auch eine zweite Person erschöpft die sechs Monate. -/
theorem bezugsmonate_beispiele :
    bezugsmonate 0 0 false 3 = 3 ∧ bezugsmonate 0 0 false 5 = 3 ∧ bezugsmonate 3 3 false 2 = 0 ∧
    bezugsmonate 3 3 true 5 = 3 ∧ bezugsmonate 3 3 true 2 = 2 ∧ bezugsmonate 0 4 false 3 = 2 ∧
    bezugsmonate 0 6 false 3 = 0 ∧ bezugsmonate 3 6 true 3 = 0 ∧ bezugsmonate 2 2 false 3 = 1 ∧
    bezugsmonate 1 1 true 5 = 3 ∧ bezugsmonate 0 0 true 6 = 3 ∧ bezugsmonate 1 1 false 5 = 2 ∧ bezugsmonate 4 4 true 5 = 2 ∧ bezugsmonate 5 5 true 3 = 1 ∧
    bezugsmonate 3 3 true 3 = 3 ∧ bezugsmonate 0 0 true 0 = 0 := by
  decide

/-- Auch nach Erhöhung gebühren in einem Zeitraum höchstens drei weitere Monate. -/
theorem bezugsmonate_hoechstens_drei (p i : Nat) (e : Bool) (b : Nat) : bezugsmonate p i e b ≤ 3 := by
  unfold bezugsmonate
  simp only []
  split <;> omega

/-- Je Person und je pflegebedürftiger Person nie mehr als sechs Monate (bei bisher höchstens sechs Monaten). -/
theorem bezugsmonate_hoechstens_sechs (p i : Nat) (e : Bool) (b : Nat) (hp : p ≤ 6) (hi : i ≤ 6) :
    p + bezugsmonate p i e b ≤ 6 ∧ i + bezugsmonate p i e b ≤ 6 := by
  unfold bezugsmonate
  simp only []
  split <;> omega

/-- Rehabilitationsbegleitung: höchstens 28 Tage je Kalenderjahr. -/
theorem rehaBegleitungTage_beispiele :
    rehaBegleitungTage 0 10 = 10 ∧ rehaBegleitungTage 0 40 = 28 ∧ rehaBegleitungTage 20 10 = 8 ∧ rehaBegleitungTage 28 1 = 0 := by
  decide

/-- Die Dauer der Familienhospizkarenz in Tagen: Beginn- und Endtag zählen mit. -/
theorem dauerFamilienhospizkarenz_beispiel :
    dauerFamilienhospizkarenz 10 10 = 1 ∧ dauerFamilienhospizkarenz 10 14 = 5 ∧ dauerFamilienhospizkarenz 10 9 = 0 ∧ dauerFamilienhospizkarenz 0 0 = 1 := by
  decide

/-- Grundbetrag: Liegt das Arbeitslosengeld über der Untergrenze, bleibt es; darunter gilt die Untergrenze (Geringfügigkeitsgrenze, 100 Prozent bei Pflegekarenz); bei Pflegeteilzeit
mit 50 Prozent Herabsetzung die Hälfte. Beispielwerte (Cent): Geringfügigkeitsgrenze 55 110. -/
theorem grundbetrag_beispiele :
    grundbetrag 100000 55110 100 = 100000 ∧ grundbetrag 30000 55110 100 = 55110 ∧ grundbetrag 30000 55110 50 = 30000 ∧
    grundbetrag 20000 55110 50 = 27555 ∧ grundbetrag 0 55110 100 = 55110 ∧ grundbetrag 0 55110 0 = 0 := by
  decide

/-- Nur der erste Monat der Pflegeteilzeit zählt; ohne Monatswerte gibt es keinen Betrag (`none`, nicht null). Abgemeldete bekommen das Arbeitslosengeld, mindestens die Untergrenze. -/
theorem pflegeteilzeitTagesbetrag_beispiele :
    pflegeteilzeitTagesbetrag [1500, 1800, 900] = some 1500 ∧ pflegeteilzeitTagesbetrag [] = none ∧ pflegeteilzeitTagesbetrag [0, 5] = some 0 ∧
    betragAbgemeldet 100000 55110 = 100000 ∧ betragAbgemeldet 30000 55110 = 55110 ∧ betragAbgemeldet 55110 55110 = 55110 := by
  decide

/-- Kinderzuschlag: ein Dreißigstel, kaufmännisch gerundet: 15 Cent Kinderzuschuss ergeben (0,5) einen Cent, 14 Cent keinen; 3000 Cent ergeben 100 Cent. -/
theorem kinderzuschlagTag_beispiele :
    kinderzuschlagTag 15 = 1 ∧ kinderzuschlagTag 14 = 0 ∧ kinderzuschlagTag 3000 = 100 ∧ kinderzuschlagTag 3044 = 101 ∧ kinderzuschlagTag 3014 = 100 ∧
    kinderzuschlagTag 3015 = 101 := by
  decide

/-- Der Kinderzuschlag verlangt Familienbeihilfe; dann entscheidet der wesentliche Unterhaltsbeitrag (Wertung). -/
theorem kinderzuschlagBerechtigt_beispiele :
    kinderzuschlagBerechtigt false .ja = .nein ∧ kinderzuschlagBerechtigt true .ja = .ja ∧ kinderzuschlagBerechtigt true .nein = .nein ∧
    kinderzuschlagBerechtigt true .offen = .offen := by
  decide

/-- Empfänger des Kinderzuschlags: früher festgestellt vor Familienbeihilfe; bei Gleichzeitigkeit der Bezieher der Familienbeihilfe; sonst nicht bestimmt. -/
theorem kinderzuschlagEmpfaenger_beispiele :
    kinderzuschlagEmpfaenger 10 20 false true = .erste ∧ kinderzuschlagEmpfaenger 20 10 true false = .zweite ∧
    kinderzuschlagEmpfaenger 10 10 true false = .erste ∧ kinderzuschlagEmpfaenger 10 10 false true = .zweite ∧
    kinderzuschlagEmpfaenger 10 10 true true = .nichtBestimmt ∧ kinderzuschlagEmpfaenger 10 10 false false = .nichtBestimmt := by
  decide

/-- Tagesbetrag: Grundbetrag plus Kinderzuschläge für zwei Kinder bei einem Kinderzuschuss von 3000 Cent. -/
theorem tagesbetrag_beispiele :
    tagesbetrag 1500 3000 2 = 1700 ∧ tagesbetrag 1500 3000 0 = 1500 ∧ tagesbetrag 0 3000 1 = 100 := by
  decide

/-- Der Bescheid binnen vier Wochen nach Zustellung der Mitteilung am Mittwoch, 2. 12. 2026: Mittwoch, 30. 12. 2026. -/
theorem bescheidVerlangenEnde_beispiel : bescheidVerlangenEnde kalender2026 (tagNr 2026 12 2) = tagNr 2026 12 30 := by
  decide +kernel

/-- Antrag nach § 21d Abs 3: Maßnahme vom 1. 3. 2026 bis 30. 6. 2026; die Frist von zwei Monaten endet am 1. 5. 2026 (Feiertag Staatsfeiertag, verschoben auf Montag, 4. 5. 2026).
Am 4. 5. noch fristgerecht, am 5. 5. ab Antragstag, nach dem Ende der Maßnahme zurückzuweisen. Beim Rechtsanspruch gilt dasselbe, solange die Maßnahme läuft; endet die Maßnahme
vor Ablauf der Frist, ist ein Antrag nach dem Ende beim Rechtsanspruch verspätet, sonst noch fristgerecht. -/
theorem antragsausgang_beispiele :
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 6 30) (tagNr 2026 5 4) false = .abBeginn ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 6 30) (tagNr 2026 5 5) false = .abAntragstag ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 6 30) (tagNr 2026 6 29) false = .abAntragstag ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 6 30) (tagNr 2026 6 30) false = .zurueckgewiesen ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 6 30) (tagNr 2026 5 4) true = .abBeginn ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 6 30) (tagNr 2026 5 5) true = .abAntragstag ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 4 15) (tagNr 2026 4 15) true = .abBeginn := by
  decide +kernel

/-- Beendet die Maßnahme am 15. 4. 2026, vor Ablauf der Frist: Beim Rechtsanspruch ist ein Antrag am 16. 4. verspätet, bei anderen Maßnahmen noch fristgerecht. -/
theorem antragsausgang_ende_vor_frist :
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 4 15) (tagNr 2026 4 16) true = .zurueckgewiesen ∧
    antragsausgang kalender2026 ⟨2026, 3, 1⟩ (tagNr 2026 4 15) (tagNr 2026 4 16) false = .abBeginn := by
  decide +kernel

/-- Das Verfahren ist binnen zwei Wochen abzuschließen: Einlangen Mittwoch, 2. 12. 2026, Ende Mittwoch, 16. 12. 2026; Einlangen Montag, 30. 11. 2026, Ende Montag, 14. 12. 2026. -/
theorem abschlussEnde_beispiele :
    abschlussEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 16) ∧ abschlussEnde .avg kalender2026 (tagNr 2026 11 30) = some (tagNr 2026 12 14) ∧
    abschlussEnde .avg kalender2026 (tagNr 2026 12 11) = some (tagNr 2026 12 28) ∧ abschlussEnde .asvg kalender2026 (tagNr 2026 12 2) = none := by
  decide +kernel

/-- Vorzeitiges Ende 14 Tage nach Wegfall des Grundes; zu viel Gezahltes wird zurückgezahlt, nie negativ. -/
theorem vorzeitigBeendet_beispiele :
    vorzeitigBeendetAm 100 = 114 ∧ zuViel 50000 30000 = 20000 ∧ zuViel 30000 50000 = 0 := by
  decide

/-- Zuwendungen nach § 21a sind für Zeiträume mit Pflegekarenzgeld ausgeschlossen; nach § 21b nur bei Förderung derselben Betreuung. -/
theorem zuwendungen_ausgeschlossen :
    zuwendung21aNichtAusgeschlossen true = false ∧ zuwendung21aNichtAusgeschlossen false = true ∧
    zuwendung21bNichtAusgeschlossen true true = false ∧ zuwendung21bNichtAusgeschlossen true false = true ∧ zuwendung21bNichtAusgeschlossen false true = true ∧
    zuwendung21bNichtAusgeschlossen false false = true := by
  decide

/-- Auflösung durch den Arbeitgeber: Anspruch bis zum vereinbarten Ende; sonst bis zum Ende des Arbeitsverhältnisses; bei Pflegeteilzeit und Auflösung durch den Arbeitgeber voll. -/
theorem anspruchsEnde_beispiele :
    anspruchsEnde true 50 90 = 90 ∧ anspruchsEnde false 50 90 = 50 ∧
    hoeheNachAufloesung true true = .voll ∧ hoeheNachAufloesung true false = .aliquot ∧
    hoeheNachAufloesung false true = .voll ∧ hoeheNachAufloesung false false = .voll := by
  decide

end AustrianLawLean.BPGG.Pflegekarenzgeld
