import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Zuständigkeit, Antrag, elektronische Kommunikation und Mitteilung (Art. 3 §§ 44 bis 48 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 3 § 44 (`NOR40210708`), Art. 3 § 45 (`NOR40138041`), Art. 3 § 46 (`NOR40270647`), Art. 3 § 46a (`NOR40262569`), Art. 3 § 47 (`NOR40251684`), Art. 3 § 48 (`NOR40149279`).

Art. 3 AlVG ist das Verfahrensrecht der Arbeitslosenversicherung. § 44 verteilt die Zuständigkeit auf die regionalen Geschäftsstellen (nach dem Sitz des Betriebes, dem Wohnsitz oder, bei Wohnsitz im Ausland, dem letzten Beschäftigungsort). § 45 weist Streitigkeiten über Versicherungspflicht und Beiträge dem Verfahren der gesetzlichen Krankenversicherung zu und regelt die Erstattung. § 46 regelt den Antrag (Formular, Verbesserung, Vorsprache binnen zwei Wochen, Nachweise, Wiedermeldung nach Unterbrechung von mehr als 62 Tagen, Mitteilung von Unterbrechungsgründen, Meldestellen), § 46a die elektronische Kommunikation und die Zustellung, § 47 die Mitteilung über die Zuerkennung mit dem Recht, binnen drei Monaten einen Bescheid zu verlangen, und § 48 die Entscheidung der Landesgeschäftsstelle bei Streik und Aussperrung. Fristen laufen im Verfahren vor dem Arbeitsmarktservice und werden nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben, soweit unten nichts anderes begründet ist. Die Zustellung selbst regelt das Zustellgesetz (Module `ZustG.*`); die Kontrollmeldungen (§ 49) und die Anzeigepflicht (§ 50) stehen im Modul `AlVG.KontrollmeldungAuszahlung`.

Zitate:
* **Art. 3 § 44 AlVG:**
  * § 44 Abs 1 Satz 1: „Die Zuständigkeit der regionalen Geschäftsstellen des Arbeitsmarktservice (in den übrigen Bestimmungen „regionale Geschäftsstellen“ genannt) und der Landesgeschäftsstellen des Arbeitsmarktservice (in den übrigen Bestimmungen „Landesgeschäftsstellen“ genannt) richtet sich“
  * § 44 Abs 1 Z 1: „soweit Rechte und Pflichten des Arbeitgebers betroffen sind, nach dem Sitz des Betriebes;“
  * § 44 Abs 1 Z 2: „soweit Rechte und Pflichten der arbeitslosen, beschäftigten oder karenzierten Person betroffen sind, nach deren Wohnsitz, mangels eines solchen nach deren gewöhnlichem Aufenthaltsort; nach Beendigung des Bezuges einer Leistung nach diesem Bundesgesetz bleibt die bisherige Zuständigkeit auch bei Wechsel des Wohnsitzes oder gewöhnlichen Aufenthaltsortes, insbesondere betreffend den Widerruf oder auch die Rückforderung von Leistungen, so lange aufrecht, bis ein neuer Anspruch geltend gemacht wird.“
  * § 44 Abs 2 Satz 1: „Ist auf Grund internationaler Verträge bei einem Wohnsitz im Ausland der Bezug von Arbeitslosengeld oder Notstandshilfe im Inland zulässig, so ist die regionale Geschäftsstelle zuständig, in deren Bezirk der Arbeitslose zuletzt beschäftigt war.“
  * § 44 Abs 2 Satz 2: „Dies gilt auch für die Geltendmachung des Anspruches (§ 46), die Einhaltung der Kontrollmeldungen (§ 49) und die Erfüllung der Meldepflicht (§ 50).“
  * § 44 Abs 2 Satz 3: „Das gleiche gilt für den Bezug eines Pensionsvorschusses gemäß § 23.“
  * § 44 Abs 2 Satz 4: „Für die Krankenversicherung des Leistungsbeziehers (§ 40 Abs. 1) ist die Österreichische Gesundheitskasse zuständig.“
* **Art. 3 § 45 AlVG:**
  * § 45 Abs 1 Satz 1: „Streitigkeiten über die Arbeitslosenversicherungspflicht oder über Beiträge zur Arbeitslosenversicherung sind in dem für die gesetzliche Krankenversicherung geltenden Verfahren zu entscheiden.“
  * § 45 Abs 1 Satz 2: „In diesem Verfahren kommt den Landesgeschäftsstellen Parteistellung zu.“
  * § 45 Abs 2 Satz 1: „Bei Überschreiten der Höchstbeitragsgrundlage im Fall der Mehrfachversicherung sind die jeweiligen krankenversicherungsrechtlichen Vorschriften mit der Maßgabe anzuwenden, dass an die Stelle der Krankenversicherung die Arbeitslosenversicherung tritt.“
  * § 45 Abs 2 Satz 2: „§ 70a ASVG ist überdies mit der Maßgabe anzuwenden, dass an die Stelle des dort genannten Prozentsatzes des Erstattungsbetrages der für den von der (dem) Versicherten zu tragenden Anteil am Arbeitslosenversicherungsbeitrag geltende Prozentsatz tritt.“
  * § 45 Abs 3 Satz 1: „Wenn auf Grund des § 1 Abs. 2 lit. e keine Arbeitslosenversicherungspflicht besteht, aber trotzdem Beiträge zur Arbeitslosenversicherung geleistet wurden, so sind diese Beiträge auf Antrag zurück zu erstatten.“
  * § 45 Abs 3 Satz 2: „Die für die Erstattung von Beiträgen der Krankenversicherung geltenden krankenversicherungsrechtlichen Vorschriften sind mit der Maßgabe anzuwenden, dass an die Stelle der Krankenversicherung die Arbeitslosenversicherung und an die Stelle des im § 70a ASVG oder im § 24b B-KUVG genannten Prozentsatzes des Erstattungsbetrages der für den vom jeweiligen Antragsteller (Dienstgeber oder Versicherten) zu tragenden Anteil am Arbeitslosenversicherungsbeitrag geltende Prozentsatz tritt.“
* **Art. 3 § 46 AlVG:**
  * § 46 Abs 1 Satz 1: „Leistungen nach diesem Bundesgesetz sind mittels bundeseinheitlichem Antragsformular beim Arbeitsmarktservice zu beantragen.“
  * § 46 Abs 1 Satz 2: „Der Antrag ist vorrangig über das elektronische Kommunikationssystem des Arbeitsmarktservice einzubringen.“
  * § 46 Abs 1 Satz 3: „Personen, denen die Beantragung über das elektronische Kommunikationssystem nicht möglich ist, ist die persönliche Antragstellung bei der zuständigen regionalen Geschäftsstelle oder ein von Mitarbeiterinnen und Mitarbeitern des Arbeitsmarktservice unterstützter Zugang zum elektronischen Kommunikationssystem in jeder Geschäftsstelle zu ermöglichen.“
  * § 46 Abs 1 Satz 4: „Der Antrag gilt erst mit der Übermittlung des vollständig ausgefüllten Antragsformulars als gestellt.“
  * § 46 Abs 1 Satz 5: „Wird ein Mangel nach einem Verbesserungsauftrag rechtzeitig behoben, so gilt der Antrag als ursprünglich richtig gestellt.“
  * § 46 Abs 1 Satz 6: „Das Arbeitsmarktservice hat sowohl das Einlangen des Antrages als auch die Richtigstellung zu bestätigen.“
  * § 46 Abs 2 Satz 1: „Können die Anspruchsvoraussetzungen auf Basis des eingelangten Antrages nicht beurteilt werden, so ist die arbeitslose Person verpflichtet, auf Verlangen des Arbeitsmarktservice innerhalb angemessener Frist weitere erforderliche Nachweise beizubringen oder bei der zuständigen regionalen Geschäftsstelle persönlich vorzusprechen.“
  * § 46 Abs 2 Satz 2: „Bei Versäumnis der Vorsprache oder der Frist zur Nachreichung der erforderlichen Unterlagen ohne berücksichtigungswürdigen Grund gilt der Antrag erst mit Einlangen der erforderlichen Unterlagen oder mit der persönlichen Vorsprache als gestellt.“
  * § 46 Abs 3 Satz 1: „Arbeitslosen Personen, die erstmals einen Antrag auf Arbeitslosengeld stellen oder deren letzter Arbeitslosengeldbezug mehr als zwei Jahre zurückliegt, ist eine persönliche Vorsprache innerhalb von zwei Wochen ab der Antragstellung vorzuschreiben.“
  * § 46 Abs 3 Satz 2: „Darüber hinaus kann die zuständige regionale Geschäftsstelle für die Erfüllung ihrer Aufgaben jederzeit persönliche Vorsprachen vorschreiben.“
  * § 46 Abs 3 Satz 3: „Diese sind von der arbeitslosen Person verpflichtend wahrzunehmen.“
  * § 46 Abs 4 Satz 1: „Die arbeitslose Person hat ihren Anspruch bei der zuständigen regionalen Geschäftsstelle nachzuweisen.“
  * § 46 Abs 4 Satz 2: „Sind die beim Dachverband oder den Trägern der Sozialversicherung vorliegenden Daten (wie Dauer und Art des Beschäftigungsverhältnisses, Art der Beendigung, Höhe des Entgelts) für die Beurteilung des Anspruches unvollständig, so hat die arbeitslose Person die vollständigen Daten auf Aufforderung des Arbeitsmarktservice mittels Bestätigung des Dienstgebers beizubringen.“
  * § 46 Abs 4 Satz 3: „Der Dienstgeber ist zur Ausstellung der Bestätigung verpflichtet.“
  * § 46 Abs 4 Satz 4: „Die näheren Bestimmungen hierüber erlässt der Bundesminister für Arbeit und Wirtschaft durch Verordnung.“
  * § 46 Abs 5 Satz 1: „Liegt eine Unterbrechung des Leistungsbezuges von mehr als 62 Tagen vor, so ist die Fortsetzung des Leistungsbezuges erneut gemäß Abs. 1 zu beantragen.“
  * § 46 Abs 5 Satz 2: „Bei kürzeren Unterbrechungen des Leistungsbezuges reicht eine telefonische oder über das elektronische Kommunikationssystem des Arbeitsmarktservice erfolgte Mitteilung oder eine persönliche Vorsprache bei der zuständigen regionalen Geschäftsstelle, dass der Unterbrechungsgrund nicht mehr vorliegt.“
  * § 46 Abs 5 Satz 3: „Das Arbeitsmarktservice kann eine persönliche Vorsprache (Wiedermeldung) vorschreiben, wenn es dies für erforderlich hält.“
  * § 46 Abs 5 Satz 4: „Der Leistungsbezug beginnt erst mit dem Tag der Wiedermeldung.“
  * § 46 Abs 5 Satz 5: „Ruhensgründe (§ 16) sind Unterbrechungsgründen gleichgestellt.“
  * § 46 Abs 5 Satz 6: „§ 17 Abs. 2 ist bei Wiedermeldungen gemäß diesem Absatz und Abs. 6 gleichfalls anzuwenden.“
  * § 46 Abs 6 Satz 1: „Hat die arbeitslose Person den Eintritt eines Unterbrechungsgrundes wie die bevorstehende Aufnahme eines Dienstverhältnisses ab einem bestimmten Tag mitgeteilt, so ist der Leistungsbezug ab diesem Tag einzustellen.“
  * § 46 Abs 6 Satz 2: „Eine Mitteilung über die Einstellung ist dann zu versenden, wenn dies die arbeitslose Person wünscht oder wenn der Unterbrechungsgrund von Dritten ohne Kenntnis der arbeitslosen Person mitgeteilt wurde.“
  * § 46 Abs 6 Satz 3: „Tritt der Unterbrechungsgrund nicht ein, so genügt die Wiedermeldung bei der regionalen Geschäftsstelle für die Fortsetzung des Leistungsbezuges (Abs. 5) ab dem Tag der Wiedermeldung.“
  * § 46 Abs 6 Satz 4: „Ist der Unterbrechungsgrund eine Krankmeldung ohne Vorliegen eines Krankengeldbezuges (§ 41 Abs. 3), so gebührt die Leistung nur, wenn eine ärztliche Bestätigung über die Erkrankung erbracht wird.“
  * § 46 Abs 7 Satz 1: „Personen, die im Auftrag des Arbeitsmarktservice an Maßnahmen der Nach- und Umschulung sowie zur Wiedereingliederung in den Arbeitsmarkt teilnehmen, können abweichend von § 50 auch bei der jeweiligen Einrichtung, an die die Bereitstellung der Maßnahme gemäß § 32 Abs. 3 AMSG übertragen wurde, den Eintritt eines Unterbrechungsgrundes anzeigen oder eine Wiedermeldung gemäß Abs. 5 oder 6 vornehmen.“
  * § 46 Abs 7 Satz 2: „Personen, die an Maßnahmen im Sinne des § 18 Abs. 6 AlVG teilnehmen, können die Meldung eines Unterbrechungsgrundes oder die Wiedermeldung auch bei der jeweiligen Einrichtung gemäß § 18 Abs. 6 vornehmen.“
  * § 46 Abs 7 Satz 3: „Die Landesgeschäftsstelle kann weitere Einrichtungen, bei denen eine Meldung eines Unterbrechungsgrundes oder eine Wiedermeldung möglich ist, bezeichnen.“
  * § 46 Abs 7 Satz 4: „Eine Liste der als Meldestellen bezeichneten Einrichtungen ist im Internet auf der Homepage des Arbeitsmarktservice kundzumachen.“
* **Art. 3 § 46a AlVG:**
  * § 46a Abs 1 Satz 1: „Die Kommunikation zwischen Arbeitsmarktservice und arbeitsloser Person, insbesondere die Zustellung von Benachrichtigungen, Mitteilungen und Bescheiden, hat bei Vorliegen der technischen Voraussetzungen vorrangig im Wege des elektronischen Kommunikationssystems des Arbeitsmarktservice zu erfolgen.“
  * § 46a Abs 1 Satz 2: „Die arbeitslose Person ist während des Leistungsbezuges verpflichtet, das elektronische Kommunikationssystem des Arbeitsmarktservice regelmäßig, jedenfalls an zwei nicht direkt aufeinanderfolgenden Werktagen je Woche (Montag bis Freitag), auf Eingänge zu überprüfen.“
  * § 46a Abs 1 Satz 3: „Ist einer Person die Nutzung des elektronischen Kommunikationssystems nicht möglich oder ist sie dabei auf die Unterstützung von Mitarbeiterinnen und Mitarbeitern der Geschäftsstellen des Arbeitsmarktservice angewiesen, so erfolgt die Kommunikation nach dem 2. Abschnitt des Zustellgesetzes (ZustG), BGBl. 200/1982, sowie nach Abs. 2.“
  * § 46a Abs 2 Satz 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind Zustellungen nach dem ZustG mit Ausnahme von dessen 3. Abschnitt (Elektronische Zustellung) vorzunehmen.“
  * § 46a Abs 2 Satz 2: „Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers gelangt sind.“
  * § 46a Abs 2 Satz 3: „Im Zweifel hat die Behörde Tatsache und Zeitpunkt des Einlangens des elektronisch zugestellten Dokumentes nachzuweisen.“
  * § 46a Abs 2 Satz 4: „Die Zustellung gilt als nicht bewirkt, wenn sich ergibt, dass der Empfänger wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte, doch wird die Zustellung mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam.“
* **Art. 3 § 47 AlVG:**
  * § 47 Abs 1 Satz 1: „Wird der Anspruch auf Arbeitslosengeld oder Notstandshilfe anerkannt, so ist der bezugsberechtigten Person eine Mitteilung auszustellen, aus der insbesondere Beginn, Ende und Höhe des Leistungsanspruches hervorgehen.“
  * § 47 Abs 1 Satz 2: „In der Mitteilung ist darauf hinzuweisen, dass die bezugsberechtigte Person, wenn sie mit der zuerkannten Leistung nicht einverstanden ist, das Recht hat, binnen drei Monaten nach Zustellung der Mitteilung einen Bescheid über den Leistungsanspruch zu verlangen.“
  * § 47 Abs 1 Satz 3: „Wird der Anspruch nicht anerkannt oder binnen drei Monaten nach Zustellung der Mitteilung ein Bescheid verlangt, so ist darüber ein Bescheid zu erlassen.“
  * § 47 Abs 1 Satz 4: „Wird binnen drei Monaten nach Zustellung der Mitteilung kein Bescheid über den Leistungsanspruch verlangt, so liegt eine entschiedene Sache vor, die keinem weiteren Rechtszug unterliegt.“
  * § 47 Abs 2 Satz 1: „Personen, die Kontrollmeldungen einzuhalten haben, sind von der regionalen Geschäftsstelle in geeigneter Weise darüber zu informieren.“
  * § 47 Abs 2 Satz 2: „Insbesondere muss jeweils die Zeit und der Ort der einzuhaltenden Kontrollmeldungen eindeutig bekannt gegeben werden.“
* **Art. 3 § 48 AlVG:**
  * § 48 Abs 1: „Wenn in Fällen von Streik oder Aussperrung im Sinne des § 13 die Frage strittig ist, ob die Arbeitslosigkeit die Folge eines durch Streik oder Aussperrung verursachten Betriebsstillstandes ist, entscheidet darüber die Landesgeschäftsstelle.“
  * § 48 Abs 2: „Die Entscheidung nach Abs. 1 ist von der regionalen Geschäftsstelle ihrer Entscheidung über den Leistungsanspruch zugrunde zu legen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §44“, „AlVG §45“, „AlVG §46“, „AlVG §46a“, „AlVG §47“ und „AlVG §48“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 46 (1 Treffer), die übrigen Paragraphen 0 Treffer, das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH (zu Antrag und Zuständigkeit wäre die VwGH-Rechtsprechung die wichtigere Quelle).
* **RS0050758** (`ECLI:AT:OGH0002:1988:RS0050758`, 9ObA247/88; 9ObA112/90; 8ObA74/03w; 2003-08-28), zu § 46 Abs 4: »Bei dem Anspruch des Arbeitnehmer auf Ausstellung einer Bestätigung nach § 46 Abs 4 ALVG handelt es sich um einen im öffentlichen Recht begründeten und von den Verwaltungsbehörden mittelbar durch die Strafdrohung des § 71 Abs 1 ALVG zu erzwingenden Anspruch, für den der Rechtsweg unzulässig ist, wenn er sich nicht auf einen privatrechtlichen Rechtsgrund (zB Anerkenntnis, Vergleich oder überhaupt auf eine mit dem Arbeitgeber getroffene Vereinbarung über die Herausgabe) stützt.« Der Rechtssatz betrifft den Rechtsweg für die Bestätigung des Dienstgebers; Zuständigkeit der Gerichte, nicht modelliert (gelesen). Die Pflicht des Dienstgebers nach Abs 4 Satz 3 bleibt als `@nicht-modelliert` geführt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 44 Abs 1: Wohnsitz, mangels eines solchen Aufenthaltsort: Das Modell prüft zuerst den Wohnsitz, dann den Aufenthaltsort. Die Landesgeschäftsstelle ist nicht als eigener Ausgang geführt; das Modell nennt nur die Gebietszuständigkeit (`ZustaendigkeitAntragVerfahren.zustaendig_beispiele`).
* § 44 Abs 2 Satz 4: Der Satz steht im Absatz über den Wohnsitz im Ausland; das Modell liest ihn als allgemeine Regel, weil auch § 40 Abs 1 die Österreichische Gesundheitskasse nennt.
* § 46 Abs 1 Satz 2 und 3: „vorrangig“ elektronisch lässt die persönliche Einreichung bei Personen, denen die elektronische möglich ist, offen; das Modell gibt dann `offen` (`ZustaendigkeitAntragVerfahren.einreichung_beispiele`).
* § 46 Abs 1 Satz 5: Wird ein Mangel nach dem Verbesserungsauftrag verspätet behoben, gilt der Antrag nach dem Modell erst am Tag der Behebung als gestellt (Satz 4: „erst mit der Übermittlung des vollständig ausgefüllten Antragsformulars“); der Text sagt nichts zu einer Zurückweisung (`ZustaendigkeitAntragVerfahren.antrag_beispiele`).
* § 46 Abs 2 Satz 2: Ob ein berücksichtigungswürdiger Grund vorliegt, ist Wertung; bei `offen` führt das Modell beide möglichen Antragstage (`ZustaendigkeitAntragVerfahren.versaeumnis_beispiele`).
* § 46 Abs 3 Satz 1: „mehr als zwei Jahre“: Das Modell zählt ab dem letzten Tag des Bezugs und ist erst überschritten, wenn der Tag der Antragstellung nach dem Tag liegt, der zwei Jahre später gleich benannt ist. Die Frist „innerhalb von zwei Wochen ab der Antragstellung“ ist eine Verfahrensfrist mit Verschiebung nach § 33 Abs 2 AVG (`ZustaendigkeitAntragVerfahren.vorsprache_beispiele`).
* § 46 Abs 1 Satz 5 und § 47 Abs 1: Die Behebung des Mangels und das Begehren des Bescheids sind Parteihandlungen vor dem Arbeitsmarktservice. Das Modell wendet wie § 36c Abs 2, § 39b Abs 1 Satz 2 und § 50 Abs 1 Satz 2 die Postlaufregel an (`AVG.Fristen.rechtzeitigMitPostlauf`): Eingabe ist der Tag der Übergabe an die Post; rechtzeitig ist, was am Tag des Fristendes (nach § 33 Abs 2 AVG verschoben, bei der Verbesserungsfrist von der Behörde gesetzt) zur Post gegeben wurde (`ZustaendigkeitAntragVerfahren.antrag_beispiele`, `ZustaendigkeitAntragVerfahren.mitteilung_beispiele`).
* § 46 Abs 5 Satz 5: Ruhensgründe sind Unterbrechungsgründen gleichgestellt: Das Modell zählt die Tage mit Ruhensgrund zu den Tagen mit Unterbrechungsgrund; die Eingaben dürfen sich nicht überschneiden (`ZustaendigkeitAntragVerfahren.wiederaufnahme_beispiele`).
* § 46 Abs 5 Satz 1: „Unterbrechung ... von mehr als 62 Tagen“: Das Modell zählt die Kalendertage der Unterbrechung ohne Verschiebung (eine Dauer, keine Frist) (`ZustaendigkeitAntragVerfahren.wiederaufnahme_beispiele`).
* § 46 Abs 5 Satz 4: Der Text sagt nicht ausdrücklich, ob „Wiedermeldung“ auch die telefonische oder elektronische Mitteilung des Satzes 2 meint; das Modell setzt den Beginn des Leistungsbezugs auf den Tag der Wiedermeldung jeder zulässigen Art.
* § 46 Abs 6 Satz 4: Die ärztliche Bestätigung ist notwendige Voraussetzung („nur wenn“); das Modell gibt bei Vorliegen der Bestätigung `offen`, weil die übrigen Voraussetzungen unberührt bleiben, nicht `ja` (`ZustaendigkeitAntragVerfahren.krankmeldung_beispiele`).
* § 46a Abs 1 Satz 2: „regelmäßig, jedenfalls an zwei nicht direkt aufeinanderfolgenden Werktagen je Woche (Montag bis Freitag)“: Das Modell prüft das Mindestmaß (zwei Werktage mit Abstand mindestens zwei); es sagt nicht, dass das Mindestmaß allein „regelmäßig“ erfüllt (`ZustaendigkeitAntragVerfahren.mindestpruefung_beispiele`).
* § 46a Abs 1: Sind die technischen Voraussetzungen nicht gegeben, die Nutzung aber möglich, sagt der Text nichts; das Modell gibt keinen Weg (`none`).
* § 47 Abs 1 Satz 2 bis 4: Fehlt der Hinweis auf das Recht, einen Bescheid zu verlangen, sagt der Text nicht, ob die Dreimonatsfrist trotzdem läuft und die Mitteilung rechtskräftig wird; das Modell gibt dann `offen`. Die Frist von drei Monaten läuft im Verfahren vor dem Arbeitsmarktservice und verschiebt sich nach § 33 Abs 2 AVG; zur Rechtsbelehrung ist keine Rechtsprechung abgefragt (`ZustaendigkeitAntragVerfahren.mitteilung_beispiele`).
* § 47 Abs 1 Satz 4: Ein verspätetes Begehren ändert nach dem Modell nichts an der entschiedenen Sache; Wiedereinsetzung ist nicht modelliert.

## Befunde

* **Zuständigkeit nach Sitz des Betriebes, Wohnsitz, Aufenthaltsort, bisheriger Zuständigkeit und letztem Beschäftigungsort (`ZustaendigkeitAntragVerfahren.zustaendig_beispiele`).**
* **Streit über Versicherungspflicht und Beiträge im Krankenversicherungsverfahren, Erstattungssatz je Antragsteller (`ZustaendigkeitAntragVerfahren.verfahren_beispiele`, `ZustaendigkeitAntragVerfahren.erstattung_beispiele`).**
* **Wann der Antrag als gestellt gilt (Formular, Verbesserung, Versäumnis der Vorsprache) mit beiden Ausgängen bei offener Wertung (`ZustaendigkeitAntragVerfahren.antrag_beispiele`, `ZustaendigkeitAntragVerfahren.versaeumnis_beispiele`).**
* **Vorsprache bei Erstantrag oder nach mehr als zwei Jahren, Frist mit Verschiebung (`ZustaendigkeitAntragVerfahren.vorsprache_beispiele`).**
* **Wiedermeldung, Neuantrag nach 62 Tagen und Beginn mit dem Tag der Wiedermeldung (`ZustaendigkeitAntragVerfahren.wiederaufnahme_beispiele`, `ZustaendigkeitAntragVerfahren.wiedermeldung_beispiele`).**
* **Zustellung elektronisch und bei Abwesenheit (`ZustaendigkeitAntragVerfahren.zustellung_beispiele`, `ZustaendigkeitAntragVerfahren.abwesenheit_beispiele`).**
* **Mitteilung nach § 47: Bescheid binnen drei Monaten verlangen oder entschiedene Sache (`ZustaendigkeitAntragVerfahren.mitteilung_beispiele`).**

**Annahmen:** (1) Gebiete der regionalen Geschäftsstellen sind Nummern; Landesgeschäftsstellen sind nicht gesondert modelliert. (2) Ob die technischen Voraussetzungen vorliegen und ob eine Person das elektronische System nutzen kann, ist feststehende Eingabe. (3) Fristen sind Tageszahlen; § 33 Abs 2 AVG verschiebt Fristenden, die auf einen freien Tag fallen (Kalender der Eingabe); die Dauer von 62 Tagen und die Zwei-Jahres-Grenze sind keine Fristen für Handlungen und werden nicht verschoben. (4) Die Verbesserungsfrist des § 46 Abs 1 Satz 5 setzt das Arbeitsmarktservice; ihr Ende ist Eingabe.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen), nach der Überarbeitung aus der Prüfung: 143 Mutanten, 127 gültig, 127 getötet, 0 überlebt, 16 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: `erstattung_beispiele`; Definitionen ohne gültigen Mutanten: `Gebiet` (Typabkürzung auf eine Nummer, kein Rechenwert), `erstattungssatz` (zwei Zweige), `leistungsbeginnNachWiedermeldung` (reicht den Tag nur weiter); die beiden letzten von Hand mutiert (Zweige vertauscht, Tag plus 1): getötet. Definitionen ohne Killer: keine. Ein früherer Lauf hatte drei Überlebende (Vertauschen von `bezugBeendet` und `neuerAnspruchGeltendGemacht` in `zustaendigeStelle`, Ergebnis `nichtErmittelbar`, Obergrenze von `mindestpruefungErfuellt`); sie sind durch `zustaendige_stelle_beispiele` und einen weiteren Fall in `mindestpruefung_beispiele` getötet.

## Nicht modelliert

* @nicht-modelliert art3p45/abs2/satz1: Anwendung der krankenversicherungsrechtlichen Vorschriften bei Mehrfachversicherung mit der Arbeitslosenversicherung an der Stelle der Krankenversicherung: Verweis auf das ASVG, dessen Inhalt hier nicht steht.
* @nicht-modelliert art3p46/abs1/satz6: Bestätigung des Einlangens des Antrags und der Richtigstellung durch das Arbeitsmarktservice: Verwaltungspflicht ohne Rechtsfolge im Text.
* @nicht-modelliert art3p46/abs3/satz2: Jederzeitige Vorschreibung persönlicher Vorsprachen für die Aufgaben der Geschäftsstelle: Ermessen ohne Maßstab.
* @nicht-modelliert art3p46/abs3/satz3: Die vorgeschriebenen Vorsprachen sind verpflichtend wahrzunehmen: Pflicht ohne eigene Rechtsfolge im Text.
* @nicht-modelliert art3p46/abs4/satz1: Die arbeitslose Person hat ihren Anspruch nachzuweisen: allgemeine Nachweispflicht, konkretisiert in Satz 2.
* @nicht-modelliert art3p46/abs4/satz3: Der Dienstgeber ist zur Ausstellung der Bestätigung verpflichtet: Pflicht des Dienstgebers ohne Voraussetzung und Rechtsfolge im Text (zum Rechtsweg RS0050758).
* @nicht-modelliert art3p46/abs4/satz4: Verordnungsermächtigung für nähere Bestimmungen: keine Rechtsregel für Einzelfälle.
* @nicht-modelliert art3p46/abs5/satz6: § 17 Abs 2 ist bei Wiedermeldungen anzuwenden: Verweis auf § 17 Abs 2.
* @nicht-modelliert art3p46/abs7/satz4: Kundmachung der Liste der Meldestellen im Internet: Verlautbarungspflicht ohne Rechenfolge.
* @nicht-modelliert art3p46a/abs2/satz1: Zustellungen nach dem ZustG mit Ausnahme des 3. Abschnitts (Elektronische Zustellung): Verweis auf das Zustellgesetz (Module `ZustG.*`).
* @nicht-modelliert art3p47/abs1/satz1: Inhalt der Mitteilung (Beginn, Ende und Höhe des Leistungsanspruchs): Formvorschrift ohne Rechenfolge; die Folgen stehen in Satz 2 bis 4.
* @nicht-modelliert art3p47/abs2/satz1: Information der Personen mit Kontrollmeldungen: Verwaltungspflicht ohne Rechtsfolge im Text.
* @nicht-modelliert art3p47/abs2/satz2: Zeit und Ort der Kontrollmeldungen sind eindeutig bekannt zu geben: Verwaltungspflicht ohne Rechtsfolge im Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 45, 46, 46a, 47, 48 AlVG | `antrag_beispiele`, `mitteilung_beispiele`, `wiederaufnahme_beispiele`

namespace AustrianLawLean.AlVG.ZustaendigkeitAntragVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen fristEndeMonate rechtzeitigMitPostlauf tagNr kalender2026)

/-! ## § 44: Zuständigkeit -/

/-- Ein Gebiet (Bezirk) einer regionalen Geschäftsstelle, als Nummer. -/
abbrev Gebiet := Nat

/-- Wessen Rechte und Pflichten betroffen sind (Abs 1 Z 1 und Z 2). -/
inductive Betroffener where
  /-- Z 1: Rechte und Pflichten des Arbeitgebers. -/
  | arbeitgeber
  /-- Z 2: Rechte und Pflichten der arbeitslosen, beschäftigten oder karenzierten Person. -/
  | person
  deriving DecidableEq, Repr

/-- Die Anknüpfungspunkte. -/
structure Anknuepfung where
  /-- Der Sitz des Betriebes. -/
  sitzBetrieb : Option Gebiet
  /-- Der Wohnsitz der Person. -/
  wohnsitz : Option Gebiet
  /-- Der gewöhnliche Aufenthaltsort der Person. -/
  gewoehnlicherAufenthalt : Option Gebiet
  deriving Repr

/-- Abs 1: Die Zuständigkeit richtet sich nach dem Sitz des Betriebes (Z 1) bzw. nach dem Wohnsitz, mangels eines solchen nach dem gewöhnlichen
    Aufenthaltsort (Z 2); nach Beendigung des Bezugs bleibt die bisherige Zuständigkeit auch bei Wechsel, bis ein neuer Anspruch geltend gemacht wird.
    @key art3p44/abs1/satz1, art3p44/abs1/z1, art3p44/abs1/z2 -/
def zustaendigAbs1 (b : Betroffener) (a : Anknuepfung) (bisherige : Option Gebiet) (bezugBeendet neuerAnspruchGeltendGemacht : Bool) : Option Gebiet :=
  match b with
  | .arbeitgeber => a.sitzBetrieb
  | .person =>
    if bezugBeendet && !neuerAnspruchGeltendGemacht && bisherige.isSome then bisherige
    else a.wohnsitz.orElse fun _ => a.gewoehnlicherAufenthalt

/-- Der Gegenstand, für den die Zuständigkeit gefragt ist (Abs 2). -/
inductive Gegenstand where
  | leistungsanspruch
  /-- Geltendmachung des Anspruchs (§ 46). -/
  | geltendmachung
  /-- Einhaltung der Kontrollmeldungen (§ 49). -/
  | kontrollmeldung
  /-- Erfüllung der Meldepflicht (§ 50). -/
  | meldepflicht
  /-- Bezug eines Pensionsvorschusses (§ 23). -/
  | pensionsvorschuss
  /-- Krankenversicherung des Leistungsbeziehers (§ 40 Abs 1). -/
  | krankenversicherung
  deriving DecidableEq, Repr

/-- Die zuständige Stelle. -/
inductive Zustaendig where
  /-- Die regionale Geschäftsstelle des Gebiets. -/
  | regionaleGeschaeftsstelle (g : Gebiet)
  /-- Die Österreichische Gesundheitskasse (Abs 2 Satz 4). -/
  | oegk
  /-- Mit den gegebenen Anknüpfungspunkten nicht zu ermitteln. -/
  | nichtErmittelbar
  deriving DecidableEq, Repr

/-- Die Lage einer Person für die Zuständigkeit. -/
structure Person where
  anknuepfung : Anknuepfung
  /-- Die bisher zuständige Geschäftsstelle. -/
  bisherige : Option Gebiet
  bezugBeendet : Bool
  neuerAnspruchGeltendGemacht : Bool
  /-- Wohnsitz im Ausland, und auf Grund internationaler Verträge ist der Bezug von Arbeitslosengeld oder Notstandshilfe im Inland zulässig. -/
  wohnsitzImAuslandBezugZulaessig : Bool
  /-- Das Gebiet, in dem die Person zuletzt beschäftigt war. -/
  zuletztBeschaeftigtIn : Option Gebiet
  deriving Repr

/-- Abs 2: Bei Wohnsitz im Ausland und zulässigem Bezug im Inland ist die regionale Geschäftsstelle zuständig, in deren Bezirk die Person zuletzt
    beschäftigt war; das gilt auch für die Geltendmachung, die Kontrollmeldungen, die Meldepflicht und den Pensionsvorschuss. Für die Krankenversicherung
    ist die Österreichische Gesundheitskasse zuständig. Sonst gilt Abs 1 Z 2.
    @key art3p44/abs2/satz1, art3p44/abs2/satz2, art3p44/abs2/satz3, art3p44/abs2/satz4 -/
def zustaendigeStelle (p : Person) (g : Gegenstand) : Zustaendig :=
  if g = .krankenversicherung then .oegk
  else if p.wohnsitzImAuslandBezugZulaessig then
    match p.zuletztBeschaeftigtIn with
    | some b => .regionaleGeschaeftsstelle b
    | none => .nichtErmittelbar
  else
    match zustaendigAbs1 .person p.anknuepfung p.bisherige p.bezugBeendet p.neuerAnspruchGeltendGemacht with
    | some w => .regionaleGeschaeftsstelle w
    | none => .nichtErmittelbar

/-- Beispielperson: Wohnsitz in Gebiet 1, früher zuständig Gebiet 2, zuletzt beschäftigt in Gebiet 3. -/
def beispielPerson : Person :=
  { anknuepfung := ⟨some 9, some 1, some 5⟩, bisherige := some 2, bezugBeendet := false, neuerAnspruchGeltendGemacht := false,
    wohnsitzImAuslandBezugZulaessig := false, zuletztBeschaeftigtIn := some 3 }

theorem zustaendige_stelle_beispiele :
    zustaendigeStelle beispielPerson .leistungsanspruch = .regionaleGeschaeftsstelle 1 ∧
    zustaendigeStelle beispielPerson .krankenversicherung = .oegk ∧
    -- Bezug beendet, noch kein neuer Anspruch: die bisherige Zuständigkeit bleibt
    zustaendigeStelle { beispielPerson with bezugBeendet := true } .leistungsanspruch = .regionaleGeschaeftsstelle 2 ∧
    -- Neuer Anspruch geltend gemacht: wieder der Wohnsitz
    zustaendigeStelle { beispielPerson with bezugBeendet := true, neuerAnspruchGeltendGemacht := true } .leistungsanspruch = .regionaleGeschaeftsstelle 1 ∧
    zustaendigeStelle { beispielPerson with neuerAnspruchGeltendGemacht := true } .leistungsanspruch = .regionaleGeschaeftsstelle 1 ∧
    -- Wohnsitz im Ausland: der letzte Beschäftigungsort
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .geltendmachung = .regionaleGeschaeftsstelle 3 ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true, zuletztBeschaeftigtIn := none } .geltendmachung = .nichtErmittelbar ∧
    -- Ohne Wohnsitz und Aufenthaltsort nicht zu ermitteln
    zustaendigeStelle { beispielPerson with anknuepfung := ⟨some 9, none, none⟩ } .leistungsanspruch = .nichtErmittelbar := by
  decide

theorem zustaendig_beispiele :
    -- Arbeitgeber: Sitz des Betriebes; Person: Wohnsitz, sonst Aufenthalt
    zustaendigAbs1 .arbeitgeber ⟨some 9, some 1, some 5⟩ none false false = some 9 ∧
    zustaendigAbs1 .person ⟨some 9, some 1, some 5⟩ none false false = some 1 ∧
    zustaendigAbs1 .person ⟨some 9, none, some 5⟩ none false false = some 5 ∧
    zustaendigAbs1 .person ⟨some 9, none, none⟩ none false false = none ∧
    -- Nach Ende des Bezugs bleibt die bisherige Zuständigkeit, bis ein neuer Anspruch geltend gemacht wird
    zustaendigAbs1 .person ⟨some 9, some 1, some 5⟩ (some 2) true false = some 2 ∧
    zustaendigAbs1 .person ⟨some 9, some 1, some 5⟩ (some 2) true true = some 1 ∧
    zustaendigAbs1 .person ⟨some 9, some 1, some 5⟩ (some 2) false false = some 1 ∧
    zustaendigeStelle beispielPerson .leistungsanspruch = .regionaleGeschaeftsstelle 1 ∧
    -- Wohnsitz im Ausland: letzter Beschäftigungsort, auch für Geltendmachung, Kontrollmeldung, Meldepflicht und Pensionsvorschuss
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .leistungsanspruch = .regionaleGeschaeftsstelle 3 ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .geltendmachung = .regionaleGeschaeftsstelle 3 ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .kontrollmeldung = .regionaleGeschaeftsstelle 3 ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .meldepflicht = .regionaleGeschaeftsstelle 3 ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .pensionsvorschuss = .regionaleGeschaeftsstelle 3 ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true, zuletztBeschaeftigtIn := none } .leistungsanspruch =
      .nichtErmittelbar ∧
    -- Krankenversicherung: Österreichische Gesundheitskasse
    zustaendigeStelle beispielPerson .krankenversicherung = .oegk ∧
    zustaendigeStelle { beispielPerson with wohnsitzImAuslandBezugZulaessig := true } .krankenversicherung = .oegk := by
  decide

/-! ## § 45: Verfahren und Erstattung -/

/-- Der Gegenstand eines Streits. -/
inductive Streitgegenstand where
  | versicherungspflicht
  | beitraege
  | leistungsanspruch
  deriving DecidableEq, Repr

/-- Das Verfahren, in dem entschieden wird. -/
inductive Verfahren where
  /-- Das für die gesetzliche Krankenversicherung geltende Verfahren. -/
  | krankenversicherung
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Streitigkeiten über die Arbeitslosenversicherungspflicht oder über Beiträge zur Arbeitslosenversicherung sind in dem für die gesetzliche
    Krankenversicherung geltenden Verfahren zu entscheiden. Für andere Streitigkeiten trifft Satz 1 keine Aussage (`none`).
    @key art3p45/abs1/satz1 -/
def verfahrensart : Streitgegenstand → Option Verfahren
  | .versicherungspflicht => some .krankenversicherung
  | .beitraege => some .krankenversicherung
  | .leistungsanspruch => none

/-- Abs 1 Satz 2: In diesem Verfahren kommt den Landesgeschäftsstellen Parteistellung zu.
    @key art3p45/abs1/satz2 -/
def parteistellungLandesgeschaeftsstelle (s : Streitgegenstand) : Option Bool := (verfahrensart s).map fun _ => true

theorem verfahren_beispiele :
    verfahrensart .versicherungspflicht = some .krankenversicherung ∧ verfahrensart .beitraege = some .krankenversicherung ∧
    verfahrensart .leistungsanspruch = none ∧
    parteistellungLandesgeschaeftsstelle .beitraege = some true ∧ parteistellungLandesgeschaeftsstelle .leistungsanspruch = none := by
  decide

/-- Wer den Erstattungsantrag stellt (Abs 3 Satz 2). -/
inductive Antragsteller where
  | dienstgeber
  | versicherter
  deriving DecidableEq, Repr

/-- Abs 2 Satz 2 und Abs 3 Satz 2: An die Stelle des im ASVG (§ 70a) oder im B-KUVG (§ 24b) genannten Prozentsatzes des Erstattungsbetrags tritt der
    Prozentsatz für den vom Versicherten (Abs 2) bzw. vom jeweiligen Antragsteller (Abs 3) zu tragenden Anteil am Arbeitslosenversicherungsbeitrag
    (Basispunkte; die beiden Anteile sind Eingabe).
    @key art3p45/abs2/satz2, art3p45/abs3/satz2 -/
def erstattungssatz (a : Antragsteller) (anteilDienstgeber anteilVersicherter : Nat) : Nat :=
  match a with
  | .dienstgeber => anteilDienstgeber
  | .versicherter => anteilVersicherter

theorem erstattung_beispiele :
    erstattungssatz .dienstgeber 300 300 = 300 ∧ erstattungssatz .versicherter 300 295 = 295 ∧
    erstattungssatz .dienstgeber 300 295 = 300 ∧ erstattungssatz .versicherter 300 295 ≠ erstattungssatz .dienstgeber 300 295 := by
  decide

/-- Abs 3 Satz 1: Besteht auf Grund des § 1 Abs 2 lit e keine Arbeitslosenversicherungspflicht und wurden trotzdem Beiträge geleistet, sind sie auf Antrag
    zurückzuerstatten (Cent). Ohne Antrag oder bei bestehender Pflicht gibt dieser Satz keinen Anspruch (`none`).
    @key art3p45/abs3/satz1 -/
def rueckerstattung (keinePflichtNachParagraph1Abs2LitE : Bool) (geleistet : Nat) (antrag : Bool) : Option Nat :=
  if keinePflichtNachParagraph1Abs2LitE && antrag then some geleistet else none

theorem rueckerstattung_beispiele :
    rueckerstattung true 12000 true = some 12000 ∧ rueckerstattung true 12000 false = none ∧
    rueckerstattung false 12000 true = none ∧ rueckerstattung true 0 true = some 0 := by
  decide

/-! ## § 46: Antrag -/

/-- Der Eingang eines Antrags. -/
structure Antrag where
  /-- Das bundeseinheitliche Antragsformular wurde verwendet. -/
  bundeseinheitlichesFormular : Bool
  /-- Das Formular ist vollständig ausgefüllt. -/
  vollstaendigAusgefuellt : Bool
  /-- Der Tag der Übermittlung. -/
  uebermittelt : Tag
  /-- Das Ende der Frist des Verbesserungsauftrags, falls einer erging (von der Behörde gesetzt, ein allfälliger freier Endtag schon nach § 33 Abs 2 AVG
      berücksichtigt). -/
  verbesserungsfristEnde : Option Tag
  /-- Der Tag, an dem der Mangel behoben wurde (Tag der Übergabe an die Post, Postlaufregel des § 33 Abs 3 AVG), falls er behoben wurde. -/
  mangelBehobenAm : Option Tag
  deriving Repr

/-- Abs 1 Satz 1, 4 und 5: Der Antrag gilt erst mit der Übermittlung des vollständig ausgefüllten bundeseinheitlichen Formulars als gestellt; wird ein Mangel
    nach einem Verbesserungsauftrag rechtzeitig behoben, gilt der Antrag als ursprünglich richtig gestellt. Wird er verspätet oder ohne Auftrag behoben, gilt
    er am Tag der Behebung als gestellt; wird er nicht behoben, gilt er nicht als gestellt (`none`). Die Behebung ist eine Parteihandlung vor dem Arbeitsmarkt-
    service: rechtzeitig ist sie, wenn sie am Tag des Fristendes spätestens zur Post gegeben wurde (`AVG.Fristen.rechtzeitigMitPostlauf`).
    @key art3p46/abs1/satz1, art3p46/abs1/satz4, art3p46/abs1/satz5 -/
def antragGestelltAm (a : Antrag) : Option Tag :=
  if a.bundeseinheitlichesFormular && a.vollstaendigAusgefuellt then some a.uebermittelt
  else
    match a.mangelBehobenAm with
    | none => none
    | some b =>
      match a.verbesserungsfristEnde with
      | some f => if rechtzeitigMitPostlauf f b then some a.uebermittelt else some b
      | none => some b

/-- Beispielantrag: unvollständig am Tag 100 übermittelt. -/
def beispielAntrag : Antrag :=
  { bundeseinheitlichesFormular := true, vollstaendigAusgefuellt := false, uebermittelt := 100, verbesserungsfristEnde := some 110, mangelBehobenAm := none }

theorem antrag_beispiele :
    antragGestelltAm { beispielAntrag with vollstaendigAusgefuellt := true } = some 100 ∧
    antragGestelltAm { beispielAntrag with bundeseinheitlichesFormular := false } = none ∧
    antragGestelltAm beispielAntrag = none ∧
    -- Behebung am letzten Tag der Frist: ursprünglich richtig gestellt; einen Tag später erst mit der Behebung
    antragGestelltAm { beispielAntrag with mangelBehobenAm := some 110 } = some 100 ∧
    antragGestelltAm { beispielAntrag with mangelBehobenAm := some 111 } = some 111 ∧
    antragGestelltAm { beispielAntrag with verbesserungsfristEnde := none, mangelBehobenAm := some 105 } = some 105 := by
  decide

/-- Die Wege, den Antrag einzubringen (Abs 1 Satz 2 und 3). -/
inductive Einreichung where
  | elektronisch
  | persoenlichBeiGeschaeftsstelle
  | unterstuetztElektronisch
  deriving DecidableEq, Repr

/-- Abs 1 Satz 2 und 3: Der Antrag ist vorrangig elektronisch einzubringen; wem das nicht möglich ist, ist die persönliche Antragstellung oder ein
    unterstützter Zugang zu ermöglichen. Ist die elektronische Einbringung möglich, sagt der Text zu den anderen Wegen nichts (`offen`).
    @key art3p46/abs1/satz2, art3p46/abs1/satz3 -/
def einreichungZulaessig (e : Einreichung) (elektronischMoeglich : Bool) : Wertung :=
  match e with
  | .elektronisch => .ja
  | .persoenlichBeiGeschaeftsstelle => if elektronischMoeglich then .offen else .ja
  | .unterstuetztElektronisch => if elektronischMoeglich then .offen else .ja

theorem einreichung_beispiele :
    einreichungZulaessig .elektronisch true = .ja ∧ einreichungZulaessig .persoenlichBeiGeschaeftsstelle false = .ja ∧
    einreichungZulaessig .unterstuetztElektronisch false = .ja ∧ einreichungZulaessig .persoenlichBeiGeschaeftsstelle true = .offen ∧
    einreichungZulaessig .unterstuetztElektronisch true = .offen := by
  decide

/-- Ein Stichtag, entweder feststehend oder nach der offenen Wertung einer von zwei Tagen. -/
inductive Stichtag where
  | fest (t : Tag)
  /-- Offen: der frühere oder der spätere Tag. -/
  | zweiMoeglichkeiten (frueher spaeter : Tag)
  deriving DecidableEq, Repr

/-- Abs 2: Versäumt die Person die Vorsprache oder die Frist zur Nachreichung der Unterlagen ohne berücksichtigungswürdigen Grund, gilt der Antrag erst mit
    dem Einlangen der Unterlagen oder der persönlichen Vorsprache als gestellt. Bei einem berücksichtigungswürdigen Grund bleibt der ursprüngliche Tag; ist
    das offen, gibt es beide Tage.
    @key art3p46/abs2/satz1, art3p46/abs2/satz2 -/
def antragstagNachVersaeumnis (urspruenglich : Tag) (versaeumt : Bool) (berechtigterGrund : Wertung) (nachgeholt : Tag) : Stichtag :=
  if versaeumt = false then .fest urspruenglich
  else
    match berechtigterGrund with
    | .ja => .fest urspruenglich
    | .nein => .fest nachgeholt
    | .offen => .zweiMoeglichkeiten urspruenglich nachgeholt

theorem versaeumnis_beispiele :
    antragstagNachVersaeumnis 100 false .nein 120 = .fest 100 ∧ antragstagNachVersaeumnis 100 true .ja 120 = .fest 100 ∧
    antragstagNachVersaeumnis 100 true .nein 120 = .fest 120 ∧ antragstagNachVersaeumnis 100 true .offen 120 = .zweiMoeglichkeiten 100 120 := by
  decide

/-- Abs 3 Satz 1: Wer erstmals Arbeitslosengeld beantragt (`none`) oder wessen letzter Bezug (der letzte Tag) mehr als zwei Jahre zurückliegt, dem ist die
    persönliche Vorsprache vorzuschreiben.
    @key art3p46/abs3/satz1 -/
def vorspracheVorzuschreiben (letzterBezug : Option Datum) (antrag : Datum) : Bool :=
  match letzterBezug with
  | none => true
  | some e => Datum.lt (Datum.plusJahre e 2) antrag

/-- Abs 3 Satz 1: Die Vorsprache ist innerhalb von zwei Wochen ab der Antragstellung vorzuschreiben; das Fristende wird nach § 33 Abs 2 AVG verschoben.
    @key art3p46/abs3/satz1 -/
def vorspracheFristEnde (k : Kalender) (antragstellung : Tag) : Tag := fristEndeWochen k antragstellung 2

theorem vorsprache_beispiele :
    vorspracheVorzuschreiben none ⟨2026, 3, 1⟩ = true ∧
    -- letzter Bezug am 1. 3. 2024: ab dem 2. 3. 2026 liegt er mehr als zwei Jahre zurück
    vorspracheVorzuschreiben (some ⟨2024, 3, 1⟩) ⟨2026, 3, 1⟩ = false ∧ vorspracheVorzuschreiben (some ⟨2024, 3, 1⟩) ⟨2026, 3, 2⟩ = true ∧
    vorspracheVorzuschreiben (some ⟨2025, 6, 1⟩) ⟨2026, 3, 2⟩ = false ∧
    -- Antrag Montag 5. 1. 2026: Frist bis Montag 19. 1. 2026; Antrag Dienstag 24. 11. 2026: Ende am Feiertag 8. 12. 2026, verschoben auf Mittwoch 9. 12. 2026
    vorspracheFristEnde kalender2026 (tagNr 2026 1 5) = tagNr 2026 1 19 ∧
    vorspracheFristEnde kalender2026 (tagNr 2026 11 24) = tagNr 2026 12 9 := by
  decide +kernel

/-- Abs 4 Satz 2: Sind die beim Dachverband oder den Trägern der Sozialversicherung vorliegenden Daten für die Beurteilung des Anspruchs unvollständig,
    hat die arbeitslose Person auf Aufforderung die vollständigen Daten mittels Bestätigung des Dienstgebers beizubringen. Ob sie dazu verpflichtet ist:
    `ja` bei unvollständigen Daten und Aufforderung, `nein` ohne Aufforderung oder bei vollständigen Daten.
    @key art3p46/abs4/satz2 -/
def bestaetigungBeizubringen (datenVollstaendig : Wertung) (aufforderung : Bool) : Wertung :=
  if aufforderung = false then .nein else Wertung.nicht datenVollstaendig

theorem bestaetigung_beispiele :
    bestaetigungBeizubringen .nein true = .ja ∧ bestaetigungBeizubringen .ja true = .nein ∧ bestaetigungBeizubringen .offen true = .offen ∧
    bestaetigungBeizubringen .nein false = .nein := by
  decide

/-- Der Weg der Wiederaufnahme nach einer Unterbrechung des Leistungsbezugs. -/
inductive Weg where
  /-- Die Fortsetzung ist erneut nach Abs 1 zu beantragen. -/
  | neuerAntrag
  /-- Es genügt die Wiedermeldung. -/
  | wiedermeldung
  deriving DecidableEq, Repr

/-- Abs 5 Satz 1 und 2: Bei einer Unterbrechung von mehr als 62 Tagen ist die Fortsetzung erneut zu beantragen; bei kürzeren genügt die Wiedermeldung. Die
    Tage zählen als Dauer ohne Verschiebung.
    Satz 5 stellt Ruhensgründe den Unterbrechungsgründen gleich: Die Tage der Ruhensgründe zählen mit (Eingabe: die Tage mit Unterbrechungsgrund und die Tage
    mit Ruhensgrund, ohne Überschneidung).
    @key art3p46/abs5/satz1, art3p46/abs5/satz5 -/
def wiederaufnahmeweg (unterbrechungsgrundTage ruhensgrundTage : Nat) : Weg :=
  if 62 < unterbrechungsgrundTage + ruhensgrundTage then .neuerAntrag else .wiedermeldung

theorem wiederaufnahme_beispiele :
    wiederaufnahmeweg 0 0 = .wiedermeldung ∧ wiederaufnahmeweg 62 0 = .wiedermeldung ∧ wiederaufnahmeweg 63 0 = .neuerAntrag ∧
    -- Satz 5: Ruhensgründe zählen wie Unterbrechungsgründe
    wiederaufnahmeweg 0 62 = .wiedermeldung ∧ wiederaufnahmeweg 0 63 = .neuerAntrag ∧
    wiederaufnahmeweg 40 22 = .wiedermeldung ∧ wiederaufnahmeweg 40 23 = .neuerAntrag := by
  decide

/-- Die Arten, die Wiedermeldung abzugeben. -/
inductive Mitteilung where
  | telefonisch
  | elektronisch
  | persoenlich
  | schriftlichPost
  deriving DecidableEq, Repr

/-- Abs 5 Satz 2 und 3: Bei kürzeren Unterbrechungen reicht eine telefonische oder elektronische Mitteilung oder eine persönliche Vorsprache; das
    Arbeitsmarktservice kann eine persönliche Vorsprache vorschreiben, dann genügt nur diese. Ein Brief ist im Text nicht genannt (`offen`).
    @key art3p46/abs5/satz2, art3p46/abs5/satz3 -/
def wiedermeldungGenuegt (m : Mitteilung) (vorspracheVorgeschrieben : Bool) : Wertung :=
  if vorspracheVorgeschrieben then (if m = .persoenlich then .ja else .nein)
  else
    match m with
    | .telefonisch | .elektronisch | .persoenlich => .ja
    | .schriftlichPost => .offen

/-- Abs 5 Satz 4 und Abs 6 Satz 3: Der Leistungsbezug beginnt (setzt fort) erst mit dem Tag der Wiedermeldung.
    @key art3p46/abs5/satz4, art3p46/abs6/satz3 -/
def leistungsbeginnNachWiedermeldung (wiedermeldung : Tag) : Tag := wiedermeldung

theorem wiedermeldung_beispiele :
    wiedermeldungGenuegt .telefonisch false = .ja ∧ wiedermeldungGenuegt .elektronisch false = .ja ∧
    wiedermeldungGenuegt .persoenlich false = .ja ∧ wiedermeldungGenuegt .schriftlichPost false = .offen ∧
    wiedermeldungGenuegt .telefonisch true = .nein ∧ wiedermeldungGenuegt .persoenlich true = .ja ∧
    leistungsbeginnNachWiedermeldung 200 = 200 := by
  decide

/-- Abs 6 Satz 1: Hat die arbeitslose Person die bevorstehende Aufnahme eines Dienstverhältnisses ab einem bestimmten Tag mitgeteilt, ist der Leistungsbezug
    ab diesem Tag einzustellen. Ob an einem Tag noch Leistungsbezug besteht (`none`: keine Mitteilung).
    @key art3p46/abs6/satz1 -/
def bezugAmTag (einstellungsTag : Option Tag) (tag : Tag) : Bool :=
  match einstellungsTag with
  | some e => decide (tag < e)
  | none => true

/-- Abs 6 Satz 2: Eine Mitteilung über die Einstellung ist zu versenden, wenn die Person es wünscht oder wenn der Unterbrechungsgrund von Dritten ohne
    Kenntnis der Person mitgeteilt wurde; sonst sagt der Text nichts (`none`).
    @key art3p46/abs6/satz2 -/
def einstellungsmitteilungZuVersenden (personWuenscht dritteOhneKenntnis : Bool) : Option Bool :=
  if personWuenscht || dritteOhneKenntnis then some true else none

/-- Abs 6 Satz 4: Ist der Unterbrechungsgrund eine Krankmeldung ohne Krankengeldbezug, gebührt die Leistung nur, wenn eine ärztliche Bestätigung erbracht wird.
    Die Bestätigung ist notwendig, aber nicht hinreichend: Mit ihr bleibt es `offen` (die übrigen Voraussetzungen bleiben), ohne sie `nein`.
    @key art3p46/abs6/satz4 -/
def gebuehrtBeiKrankmeldung (aerztlicheBestaetigung : Bool) : Wertung := if aerztlicheBestaetigung then .offen else .nein

theorem krankmeldung_beispiele :
    gebuehrtBeiKrankmeldung true = .offen ∧ gebuehrtBeiKrankmeldung false = .nein ∧
    bezugAmTag (some 300) 299 = true ∧ bezugAmTag (some 300) 300 = false ∧ bezugAmTag none 1000 = true ∧
    einstellungsmitteilungZuVersenden true false = some true ∧ einstellungsmitteilungZuVersenden false true = some true ∧
    einstellungsmitteilungZuVersenden false false = none := by
  decide

/-- Die Teilnahme an Maßnahmen für die Meldestellen nach Abs 7. -/
inductive Teilnahme where
  /-- Satz 1: Maßnahmen der Nach- und Umschulung sowie zur Wiedereingliederung im Auftrag des Arbeitsmarktservice. -/
  | nachUmschulung
  /-- Satz 2: Maßnahmen im Sinn des § 18 Abs 6. -/
  | massnahmeParagraph18Abs6
  | keine
  deriving DecidableEq, Repr

/-- Abs 7 Satz 1 bis 3: Teilnehmer können die Meldung eines Unterbrechungsgrundes oder die Wiedermeldung auch bei der Einrichtung vornehmen, an die die
    Maßnahme übertragen wurde bzw. die für § 18 Abs 6 zuständig ist; die Landesgeschäftsstelle kann weitere Einrichtungen bezeichnen. In allen anderen
    Fällen sagt der Text nichts (`offen`).
    @key art3p46/abs7/satz1, art3p46/abs7/satz2, art3p46/abs7/satz3 -/
def meldungBeiEinrichtungMoeglich (t : Teilnahme) (eigeneEinrichtung alsMeldestelleBezeichnet : Bool) : Wertung :=
  if alsMeldestelleBezeichnet then .ja
  else if t ≠ .keine && eigeneEinrichtung then .ja
  else .offen

theorem meldestelle_beispiele :
    meldungBeiEinrichtungMoeglich .nachUmschulung true false = .ja ∧ meldungBeiEinrichtungMoeglich .massnahmeParagraph18Abs6 true false = .ja ∧
    meldungBeiEinrichtungMoeglich .keine true false = .offen ∧ meldungBeiEinrichtungMoeglich .nachUmschulung false false = .offen ∧
    meldungBeiEinrichtungMoeglich .keine false true = .ja := by
  decide

/-! ## § 46a: Elektronische Kommunikation und Zustellung -/

/-- Der Weg der Kommunikation. -/
inductive Kommunikationsweg where
  /-- Das elektronische Kommunikationssystem des Arbeitsmarktservice. -/
  | elektronischesSystem
  /-- Der 2. Abschnitt des Zustellgesetzes sowie Abs 2. -/
  | zustellgesetz
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1 und 3: Die Kommunikation hat bei Vorliegen der technischen Voraussetzungen vorrangig im elektronischen System zu erfolgen; ist einer
    Person die Nutzung nicht möglich oder ist sie auf Unterstützung angewiesen, erfolgt sie nach dem 2. Abschnitt des ZustG. Fehlen die technischen
    Voraussetzungen bei möglicher Nutzung, sagt der Text nichts (`none`).
    @key art3p46a/abs1/satz1, art3p46a/abs1/satz3 -/
def kommunikationsweg (technischeVoraussetzungen nutzungMoeglich aufUnterstuetzungAngewiesen : Bool) : Option Kommunikationsweg :=
  if nutzungMoeglich = false || aufUnterstuetzungAngewiesen then some .zustellgesetz
  else if technischeVoraussetzungen then some .elektronischesSystem
  else none

/-- Abs 1 Satz 2: Die arbeitslose Person hat das System regelmäßig, jedenfalls an zwei nicht direkt aufeinanderfolgenden Werktagen je Woche (Montag bis
    Freitag, als 0 bis 4) auf Eingänge zu überprüfen. Ob die geprüften Wochentage dieses Mindestmaß erreichen.
    @key art3p46a/abs1/satz2 -/
def mindestpruefungErfuellt (wochentage : List Nat) : Bool :=
  wochentage.any fun a => wochentage.any fun b => a + 2 ≤ b && b ≤ 4

theorem mindestpruefung_beispiele :
    mindestpruefungErfuellt [] = false ∧ mindestpruefungErfuellt [2] = false ∧ mindestpruefungErfuellt [0, 1] = false ∧
    mindestpruefungErfuellt [3, 4] = false ∧ mindestpruefungErfuellt [0, 2] = true ∧ mindestpruefungErfuellt [0, 4] = true ∧
    mindestpruefungErfuellt [1, 3] = true ∧ mindestpruefungErfuellt [0, 1, 2] = true ∧ mindestpruefungErfuellt [2, 2] = false ∧
    -- Freitag und Montag der Folgewoche liegen nicht „direkt aufeinander“ in Montag bis Freitag, zählen aber je Woche getrennt
    mindestpruefungErfuellt [4] = false ∧
    -- Tag 5 gibt es nicht (Montag bis Freitag sind 0 bis 4)
    mindestpruefungErfuellt [1, 5] = false := by
  decide

theorem kommunikation_beispiele :
    kommunikationsweg true true false = some .elektronischesSystem ∧ kommunikationsweg true false false = some .zustellgesetz ∧
    kommunikationsweg true true true = some .zustellgesetz ∧ kommunikationsweg false true false = none ∧
    kommunikationsweg false false false = some .zustellgesetz := by
  decide

/-- Abs 2 Satz 2 und 3: Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers
    gelangt sind; im Zweifel hat die Behörde Tatsache und Zeitpunkt des Einlangens nachzuweisen. Im Zweifel zählt nur der nachgewiesene Zeitpunkt (`none`:
    nicht nachgewiesen).
    @key art3p46a/abs2/satz2, art3p46a/abs2/satz3 -/
def elektronischZugestelltAm (zweifel : Bool) (nachweisDerBehoerde einlangen : Option Tag) : Option Tag :=
  if zweifel then nachweisDerBehoerde else einlangen

theorem zustellung_beispiele :
    elektronischZugestelltAm false none (some 50) = some 50 ∧ elektronischZugestelltAm true none (some 50) = none ∧
    elektronischZugestelltAm true (some 51) (some 50) = some 51 := by
  decide

/-- Abs 2 Satz 4: Die Zustellung gilt als nicht bewirkt, wenn der Empfänger wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang
    Kenntnis erlangen konnte; sie wird mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam.
    @key art3p46a/abs2/satz4 -/
def zustellungWirksam (zustellung : Tag) (abwesend : Bool) (nichtRechtzeitigKenntnis : Wertung) (rueckkehr : Tag) : Stichtag :=
  if abwesend = false then .fest zustellung
  else
    match nichtRechtzeitigKenntnis with
    | .nein => .fest zustellung
    | .ja => .fest (rueckkehr + 1)
    | .offen => .zweiMoeglichkeiten zustellung (rueckkehr + 1)

theorem abwesenheit_beispiele :
    zustellungWirksam 10 false .ja 20 = .fest 10 ∧ zustellungWirksam 10 true .nein 20 = .fest 10 ∧
    zustellungWirksam 10 true .ja 20 = .fest 21 ∧ zustellungWirksam 10 true .offen 20 = .zweiMoeglichkeiten 10 21 := by
  decide

/-! ## § 47: Mitteilung über den Leistungsanspruch -/

/-- Die Folge der Mitteilung nach Abs 1. -/
inductive Folge47 where
  /-- Es ist ein Bescheid zu erlassen. -/
  | bescheidZuErlassen
  /-- Es liegt eine entschiedene Sache vor, die keinem weiteren Rechtszug unterliegt. -/
  | entschiedeneSache
  /-- Die Frist von drei Monaten läuft noch. -/
  | fristLaeuft
  /-- Offen, weil der Hinweis auf das Recht, einen Bescheid zu verlangen, fehlt. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 1 Satz 2: Das Ende der Frist von drei Monaten nach Zustellung der Mitteilung (§ 32 Abs 2 AVG für Monate, danach § 33 Abs 2 AVG). -/
def bescheidFristEnde (k : Kalender) (zustellung : Datum) : Tag := fristEndeMonate k zustellung 3

/-- Abs 1 Satz 2 bis 4: Wird der Anspruch nicht anerkannt oder binnen drei Monaten nach Zustellung der Mitteilung ein Bescheid verlangt, ist ein Bescheid
    zu erlassen; wird binnen drei Monaten kein Bescheid verlangt, liegt eine entschiedene Sache vor. Fehlt der Hinweis auf das Recht (Satz 2), bleibt das
    offen.
    @key art3p47/abs1/satz2, art3p47/abs1/satz3, art3p47/abs1/satz4 -/
def folgeMitteilung (k : Kalender) (anerkannt hinweisEnthalten : Bool) (zustellung : Datum) (begehren : Option Datum) (stichtag : Datum) : Folge47 :=
  let ende := bescheidFristEnde k zustellung
  if anerkannt = false then .bescheidZuErlassen
  else
    match begehren with
    | some b =>
      if rechtzeitigMitPostlauf ende (Datum.toTag b) then .bescheidZuErlassen else if hinweisEnthalten then .entschiedeneSache else .offen
    | none =>
      if Datum.toTag stichtag ≤ ende then .fristLaeuft else if hinweisEnthalten then .entschiedeneSache else .offen

theorem mitteilung_beispiele :
    -- Zustellung 15. 1. 2026: drei Monate bis Mittwoch 15. 4. 2026
    bescheidFristEnde kalender2026 ⟨2026, 1, 15⟩ = tagNr 2026 4 15 ∧
    -- Zustellung 30. 11. 2026: 28. 2. 2027 ist ein Sonntag, verschoben auf Montag 1. 3. 2027
    bescheidFristEnde kalender2026 ⟨2026, 11, 30⟩ = tagNr 2027 3 1 ∧
    folgeMitteilung kalender2026 true true ⟨2026, 1, 15⟩ (some ⟨2026, 4, 15⟩) ⟨2026, 5, 1⟩ = .bescheidZuErlassen ∧
    folgeMitteilung kalender2026 true true ⟨2026, 1, 15⟩ (some ⟨2026, 4, 16⟩) ⟨2026, 5, 1⟩ = .entschiedeneSache ∧
    folgeMitteilung kalender2026 true true ⟨2026, 1, 15⟩ none ⟨2026, 4, 15⟩ = .fristLaeuft ∧
    folgeMitteilung kalender2026 true true ⟨2026, 1, 15⟩ none ⟨2026, 4, 16⟩ = .entschiedeneSache ∧
    folgeMitteilung kalender2026 false true ⟨2026, 1, 15⟩ none ⟨2026, 9, 1⟩ = .bescheidZuErlassen ∧
    folgeMitteilung kalender2026 true false ⟨2026, 1, 15⟩ none ⟨2026, 9, 1⟩ = .offen ∧
    folgeMitteilung kalender2026 true false ⟨2026, 1, 15⟩ (some ⟨2026, 4, 15⟩) ⟨2026, 9, 1⟩ = .bescheidZuErlassen := by
  decide +kernel

/-! ## § 48: Streik und Aussperrung -/

/-- Wer entscheidet. -/
inductive Entscheider where
  | landesgeschaeftsstelle
  | regionaleGeschaeftsstelle
  deriving DecidableEq, Repr

/-- Abs 1: Ist in Fällen von Streik oder Aussperrung (§ 13) strittig, ob die Arbeitslosigkeit die Folge eines dadurch verursachten Betriebsstillstandes ist,
    entscheidet die Landesgeschäftsstelle; ist es nicht strittig, bleibt es bei der regionalen Geschäftsstelle.
    @key art3p48/abs1 -/
def entscheiderStillstand (strittig : Bool) : Entscheider := if strittig then .landesgeschaeftsstelle else .regionaleGeschaeftsstelle

/-- Abs 2: Die Entscheidung der Landesgeschäftsstelle ist der Entscheidung der regionalen Geschäftsstelle über den Leistungsanspruch zugrunde zu legen
    (Ergebnis: Arbeitslosigkeit ist Folge des Stillstands).
    @key art3p48/abs2 -/
def stillstandZugrundeGelegt (entscheidungLandesgeschaeftsstelle : Option Bool) (eigeneBeurteilung : Bool) : Bool :=
  entscheidungLandesgeschaeftsstelle.getD eigeneBeurteilung

theorem stillstand_beispiele :
    entscheiderStillstand true = .landesgeschaeftsstelle ∧ entscheiderStillstand false = .regionaleGeschaeftsstelle ∧
    stillstandZugrundeGelegt (some true) false = true ∧ stillstandZugrundeGelegt (some false) true = false ∧
    stillstandZugrundeGelegt none true = true ∧ stillstandZugrundeGelegt none false = false := by
  decide

end AustrianLawLean.AlVG.ZustaendigkeitAntragVerfahren
