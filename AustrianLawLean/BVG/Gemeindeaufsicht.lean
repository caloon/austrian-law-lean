import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.Grundlagen.Beurteilung

/-!
# Übertragener Wirkungsbereich, Gemeindeaufsicht und Selbstverwaltungskörper (Art 119, 119a, 120, 120a, 120b, 120c B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 119 (`NOR40045826`), Art. 119a (`NOR40139689`), Art. 120 (`NOR12007838`), Art. 120a (`NOR40094632`), Art. 120b (`NOR40094633`), Art. 120c (`NOR40094634`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Weisungsbindung und den Amtsverlust im übertragenen Wirkungsbereich (Art 119), die
Zuständigkeit für die Aufsicht und für die Auflösung des Gemeinderates (Art 119a Abs 3 und 7), die Frist von drei Monaten für die Mitteilung der Maßnahmen
nach der Gebarungsüberprüfung (Art 119a Abs 2), die Auskunftspflicht der Gemeinde (Art 119a Abs 4), die Aufhebung gesetzwidriger Verordnungen
(Art 119a Abs 6), die Ersatzvornahme (Art 119a Abs 7), den Genehmigungsvorbehalt (Art 119a Abs 8) sowie die Selbstverwaltungskörper: ihre Errichtung
(Art 120a), die Weisungsfreiheit und den übertragenen Wirkungsbereich (Art 120b) und die demokratische Organbildung (Art 120c).
Der eigene Wirkungsbereich und die Organe der Gemeinde stehen in `BVG.Gemeinde`, die Beschwerde an den Verfassungsgerichtshof (Art 144) in `BVG.Beschwerde`.
Die Verantwortlichkeit nach Art 142 und die Verwaltungsgerichtsbarkeit (Art 130 bis 133) liegen in anderen Paketen und werden nur im Text genannt.

Zitate:
* **Art. 119 B-VG:**
  * Art 119 Abs 1: „Der übertragene Wirkungsbereich umfasst die Angelegenheiten, die die Gemeinde nach Maßgabe der Bundesgesetze im Auftrag und nach den Weisungen des Bundes oder nach Maßgabe der Landesgesetze im Auftrag und nach den Weisungen des Landes zu besorgen hat.“
  * Art 119 Abs 2 Satz 1: „Die Angelegenheiten des übertragenen Wirkungsbereiches werden vom Bürgermeister besorgt.“
  * Art 119 Abs 2 Satz 2: „Er ist hiebei in den Angelegenheiten der Bundesvollziehung an die Weisungen der zuständigen Organe des Bundes, in den Angelegenheiten der Landesvollziehung an die Weisungen der zuständigen Organe des Landes gebunden und nach Abs. 4 verantwortlich.“
  * Art 119 Abs 3 Satz 1: „Der Bürgermeister kann einzelne Gruppen von Angelegenheiten des übertragenen Wirkungsbereiches - unbeschadet seiner Verantwortlichkeit - wegen ihres sachlichen Zusammenhanges mit den Angelegenheiten des eigenen Wirkungsbereiches Mitgliedern des Gemeindevorstandes (Stadtrates, Stadtsenates), anderen nach Art. 117 Abs. 1 geschaffenen Organen oder bei Kollegialorganen deren Mitgliedern zur Besorgung in seinem Namen übertragen.“
  * Art 119 Abs 3 Satz 2: „In diesen Angelegenheiten sind die betreffenden Organe oder deren Mitglieder an die Weisungen des Bürgermeisters gebunden und nach Abs. 4 verantwortlich.“
  * Art 119 Abs 4 Satz 1: „Wegen Gesetzesverletzung sowie wegen Nichtbefolgung einer Verordnung oder einer Weisung können die in den Abs. 2 und 3 genannten Organe, soweit ihnen Vorsatz oder grobe Fahrlässigkeit zur Last fällt, wenn sie auf dem Gebiet der Bundesvollziehung tätig waren, vom Landeshauptmann, wenn sie auf dem Gebiet der Landesvollziehung tätig waren, von der Landesregierung ihres Amtes verlustig erklärt werden.“
  * Art 119 Abs 4 Satz 2: „Die allfällige Mitgliedschaft einer solchen Person zum Gemeinderat wird hiedurch nicht berührt.“
* **Art. 119a B-VG:**
  * Art 119a Abs 1: „Der Bund und das Land üben das Aufsichtsrecht über die Gemeinde dahin aus, dass diese bei Besorgung des eigenen Wirkungsbereiches die Gesetze und Verordnungen nicht verletzt, insbesondere ihren Wirkungsbereich nicht überschreitet und die ihr gesetzlich obliegenden Aufgaben erfüllt.“
  * Art 119a Abs 2 Satz 1: „Das Land hat ferner das Recht, die Gebarung der Gemeinde auf ihre Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit zu überprüfen.“
  * Art 119a Abs 2 Satz 2: „Das Ergebnis der Überprüfung ist dem Bürgermeister zur Vorlage an den Gemeinderat zu übermitteln.“
  * Art 119a Abs 2 Satz 3: „Der Bürgermeister hat die auf Grund des Überprüfungsergebnisses getroffenen Maßnahmen innerhalb von drei Monaten der Aufsichtsbehörde mitzuteilen.“
  * Art 119a Abs 3: „Das Aufsichtsrecht und dessen gesetzliche Regelung stehen, insoweit als der eigene Wirkungsbereich der Gemeinde Angelegenheiten aus dem Bereich der Bundesvollziehung umfasst, dem Bund, im Übrigen den Ländern zu; das Aufsichtsrecht ist von den Behörden der allgemeinen staatlichen Verwaltung auszuüben.“
  * Art 119a Abs 4 Satz 1: „Die Aufsichtsbehörde ist berechtigt, sich über jedwede Angelegenheit der Gemeinde zu unterrichten.“
  * Art 119a Abs 4 Satz 2: „Die Gemeinde ist verpflichtet, die von der Aufsichtsbehörde im einzelnen Fall verlangten Auskünfte zu erteilen und Prüfungen an Ort und Stelle vornehmen zu lassen.“
  * Art 119a Abs 6 Satz 1: „Die Gemeinde hat im eigenen Wirkungsbereich erlassene Verordnungen der Aufsichtsbehörde unverzüglich mitzuteilen.“
  * Art 119a Abs 6 Satz 2: „Die Aufsichtsbehörde hat gesetzwidrige Verordnungen nach Anhörung der Gemeinde durch Verordnung aufzuheben und die Gründe hiefür der Gemeinde gleichzeitig mitzuteilen.“
  * Art 119a Abs 7 Satz 1: „Sofern die zuständige Gesetzgebung (Abs. 3) als Aufsichtsmittel die Auflösung des Gemeinderates vorsieht, kommt diese Maßnahme in Ausübung des Aufsichtsrechtes des Landes der Landesregierung, in Ausübung des Aufsichtsrechtes des Bundes dem Landeshauptmann zu.“
  * Art 119a Abs 7 Satz 2: „Die Zulässigkeit der Ersatzvornahme als Aufsichtsmittel ist auf die Fälle unbedingter Notwendigkeit zu beschränken.“
  * Art 119a Abs 7 Satz 3: „Die Aufsichtsmittel sind unter möglichster Schonung erworbener Rechte Dritter zu handhaben.“
  * Art 119a Abs 8 Satz 1: „Einzelne von der Gemeinde im eigenen Wirkungsbereich zu treffende Maßnahmen, durch die auch überörtliche Interessen in besonderem Maß berührt werden, insbesondere solche von besonderer finanzieller Bedeutung, können durch die zuständige Gesetzgebung (Abs. 3) an eine Genehmigung der Aufsichtsbehörde gebunden werden.“
  * Art 119a Abs 8 Satz 2: „Als Grund für die Versagung der Genehmigung darf nur ein Tatbestand vorgesehen werden, der die Bevorzugung überörtlicher Interessen eindeutig rechtfertigt.“
  * Art 119a Abs 9 Satz 1: „Die Gemeinde ist Partei des aufsichtsbehördlichen Verfahrens und hat das Recht, Beschwerde beim Verwaltungsgericht (Art. 130 bis 132) zu erheben.“
  * Art 119a Abs 9 Satz 2: „Sie ist Partei des Verfahrens vor dem Verwaltungsgericht und hat das Recht, Revision beim Verwaltungsgerichtshof (Art. 133) und Beschwerde beim Verfassungsgerichtshof (Art. 144) zu erheben.“
  * Art 119a Abs 10: „Die Bestimmungen dieses Artikels sind auf die Aufsicht über Gemeindeverbände, soweit diese Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde besorgen, entsprechend anzuwenden.“
* **Art. 120 B-VG:**
  * Art 120 Satz 1: „Die Zusammenfassung von Ortsgemeinden zu Gebietsgemeinden, deren Einrichtung nach dem Muster der Selbstverwaltung sowie die Festsetzung weiterer Grundsätze für die Organisation der allgemeinen staatlichen Verwaltung in den Ländern ist Sache der Bundesverfassungsgesetzgebung; die Ausführung obliegt der Landesgesetzgebung.“
  * Art 120 Satz 2: „Die Regelung der Zuständigkeit in Angelegenheiten des Dienstrechtes und des Personalvertretungsrechtes der Bediensteten der Gebietsgemeinden ist Sache der Bundesverfassungsgesetzgebung.“
* **Art. 120a B-VG:**
  * Art 120a Abs 1: „Personen können zur selbständigen Wahrnehmung öffentlicher Aufgaben, die in ihrem ausschließlichen oder überwiegenden gemeinsamen Interesse gelegen und geeignet sind, durch sie gemeinsam besorgt zu werden, durch Gesetz zu Selbstverwaltungskörpern zusammengefasst werden.“
  * Art 120a Abs 2 Satz 1: „Die Republik anerkennt die Rolle der Sozialpartner.“
  * Art 120a Abs 2 Satz 2: „Sie achtet deren Autonomie und fördert den sozialpartnerschaftlichen Dialog durch die Einrichtung von Selbstverwaltungskörpern.“
* **Art. 120b B-VG:**
  * Art 120b Abs 1 Satz 1: „Die Selbstverwaltungskörper haben das Recht, ihre Aufgaben in eigener Verantwortung frei von Weisungen zu besorgen und im Rahmen der Gesetze Satzungen zu erlassen.“
  * Art 120b Abs 1 Satz 2: „Dem Bund oder dem Land kommt ihnen gegenüber nach Maßgabe der gesetzlichen Bestimmungen hinsichtlich der Rechtmäßigkeit der Verwaltungsführung ein Aufsichtsrecht zu.“
  * Art 120b Abs 1 Satz 3: „Darüber hinaus kann sich das Aufsichtsrecht auch auf die Zweckmäßigkeit der Verwaltungsführung erstrecken, wenn dies auf Grund der Aufgaben des Selbstverwaltungskörpers erforderlich ist.“
  * Art 120b Abs 2 Satz 1: „Den Selbstverwaltungskörpern können Aufgaben staatlicher Verwaltung übertragen werden.“
  * Art 120b Abs 2 Satz 2: „Die Gesetze haben derartige Angelegenheiten ausdrücklich als solche des übertragenen Wirkungsbereiches zu bezeichnen und eine Weisungsbindung gegenüber dem zuständigen obersten Verwaltungsorgan vorzusehen.“
  * Art 120b Abs 3: „Durch Gesetz können Formen der Mitwirkung der Selbstverwaltungskörper an der staatlichen Vollziehung vorgesehen werden.“
* **Art. 120c B-VG:**
  * Art 120c Abs 1: „Die Organe der Selbstverwaltungskörper sind aus dem Kreis ihrer Mitglieder nach demokratischen Grundsätzen zu bilden.“
  * Art 120c Abs 2: „Eine sparsame und wirtschaftliche Erfüllung der Aufgaben der Selbstverwaltungskörper ist nach Maßgabe der gesetzlichen Bestimmungen durch Beiträge ihrer Mitglieder oder durch sonstige Mittel sicherzustellen.“
  * Art 120c Abs 3 Satz 1: „Die Selbstverwaltungskörper sind selbständige Wirtschaftskörper.“
  * Art 120c Abs 3 Satz 2: „Sie können im Rahmen der Gesetze zur Erfüllung ihrer Aufgaben Vermögen aller Art erwerben, besitzen und darüber verfügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 119 (4 Treffer), Art. 119a (3 Treffer), Art. 120 (2 Treffer), Art. 120a (0 Treffer), Art. 120b (2 Treffer), Art. 120c (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 119, OGH **RS0080012** (`ECLI:AT:OGH0002:1995:RS0080012`, 1Ob4/95; 1995-10-17): »Auch den Gemeinden, die nicht Städte mit eigenem Statut sind, ist die Vollstreckung der von deren Behörden im eigenen Wirkungsbereich erlassenen Bescheide - nach den Bestimmungen der Gemeindeordnungen - von vornherein selbst übertragen; sie werden dabei allerdings in ihrem übertragenen Wirkungsbereich tätig, sodaß die Vollstreckung dem Bürgermeister obliegt. Soweit die Bezirksverwaltungsbehörde über Ersuchen der Gemeindebehörde als Vollstreckungsbehörden tätig wird, ist deren Zuständigkeit keine ausschließliche, weil es der Entscheidung des Bürgermeisters anheimgestellt bleibt, ob er im Einzelfall die Bezirksverwaltungsbehörde um die Vornahme der Vollstreckung ersucht.«
* Art. 119a, OGH **RS0125488** (`ECLI:AT:OGH0002:2009:RS0125488`, 2Ob277/08m; 2009-10-15): »Bei der nach § 80 Abs 3 sbg GdO zulässigen Vorstellung an die Landesregierung handelt es sich um ein außerordentliches Rechtsmittel an die Aufsichtsbehörde im Sinne des Art 119a Abs 5 B-VG, das den Eintritt der Rechtskraft des bekämpften Bescheids nicht hindert.«
* Art. 119a, OGH **RS0054051** (`ECLI:AT:OGH0002:1991:RS0054051`, 1Ob19/91; 1991-06-26): »Die Gemeindeorgane haben im weiteren Verlauf unter Bindung an den Spruch und die tragenden Gründe des Aufhebungsbescheides vorzugehen. Der Vorstellungswerber hat ein subjektives Recht darauf, daß die Gemeinde unter Wahrung dieser bindenden Rechtsansicht der Aufsichtsbehörde entscheidet.«
* Art. 120b, OGH **RS0128495** (`ECLI:AT:OGH0002:2013:RS0128495`, 4Ob203/12z; 3Ob106/20i; 9Ob39/25p; 2025-11-20): »Erlässt ein Fachverband der Wirtschaftskammer Österreich Richtlinien, die als Standespflicht für ihre Mitglieder vorsehen, dass in allen mit der Berufsausübung zusammenhängenden wesentlichen Streitfällen oder Meinungsverschiedenheiten mit Kollegen, wenn diese nicht einvernehmlich gelöst werden können, zunächst unter Zuziehung aller Beteiligten ein Schlichtungsversuch durch den zuständigen Fachverband zu unternehmen ist, handelt es sich um eine obligatorische Schlichtungsklausel, die gemäß Art 120b Abs 1 erster Satz B-VG verbindlich ist.«
* Art. 120b, OGH **RS0143678** (`ECLI:AT:OGH0002:2025:RS0143678`, 9Ob39/25p; 2025-11-20): »Bei Punkt 4.3. der Allgemeinen Richtlinien der Immobilien- und Vermögenstreuhänder handelt es sich um eine Standespflicht, deren Verletzung allenfalls disziplinäre Folgen hat, aber nicht zu einer Unklagbarkeit des Anspruchs oder einer Unzulässigkeit des Rechtswegs führt.«

OGH RS0128495 und RS0143678 betreffen Richtlinien einzelner Fachverbände der Wirtschaftskammer (eine obligatorische Schlichtungsklausel als Standespflicht
nach Art 120b Abs 1 Satz 1; eine Standespflicht, deren Verletzung disziplinäre Folgen hat, aber den Anspruch nicht unklagbar macht). Sie hängen am Einzelfall
dieser Richtlinien und sind nicht modelliert. Die übrigen abgefragten Rechtssätze (faktische Amtshandlung RS0038631, § 270 AußStrG RS0004512,
Statutarstadt RS0049952, Rechtsgeschäft und Gemeinderatsbeschluss RS0134110, Urbarialgemeinde RS0053404, Haftung RS0038400) wurden gelesen und als nicht beitragend
gestrichen.

## Spannungen

**Wortlautfragen und Abweichungen der Rechtsprechung:**
* **Art 119a Abs 5.** OGH RS0125488 (2009) nennt die Vorstellung an die Landesregierung ein außerordentliches Rechtsmittel an die Aufsichtsbehörde im Sinne des Art 119a Abs 5 B-VG; OGH RS0054051 (1991) beschreibt die Wirkung eines Aufhebungsbescheids auf eine Vorstellung. Die geltende Fassung führt Abs 5 nur
  als Anmerkung („Abs. 5 aufgehoben durch BGBl. I Nr. 51/2012“). Die beiden Rechtssätze beziehen sich auf die Rechtslage davor; ob und wie weit sie nach der
  Aufhebung weitergelten, wurde nicht geprüft und wird vom Modell nicht entschieden.
* **Art 119 Abs 2 und Vollstreckung.** OGH RS0080012: Auch Gemeinden, die nicht Städte mit eigenem Statut sind, ist die Vollstreckung der im eigenen Wirkungsbereich
  erlassenen Bescheide nach den Gemeindeordnungen selbst übertragen; sie werden dabei im übertragenen Wirkungsbereich tätig, sodass sie dem Bürgermeister obliegt.
  Das ist eine Auslegung über den Wortlaut des Art 119 Abs 2 hinaus; das Modell rechnet sie nicht.
* **Art 119a Abs 2 Satz 3:** „innerhalb von drei Monaten“. Der Text nennt den Fristbeginn nicht; das Modell nimmt den Tag der Übermittlung des Überprüfungsergebnisses
  an den Bürgermeister (Satz 2) als Beginn (Annahme) und rechnet Monate mit der Klemmregel von `Datum.plusMonate`. Ob ein Fristende an einem arbeitsfreien Tag auf
  den nächsten Werktag rückt, wurde nicht geprüft.
* **Art 119a Abs 7 Satz 1:** Auflösung des Gemeinderates komme „in Ausübung des Aufsichtsrechtes des Landes der Landesregierung, in Ausübung des Aufsichtsrechtes des Bundes dem Landeshauptmann“ zu, sofern die zuständige Gesetzgebung sie als Aufsichtsmittel vorsieht. Das Modell prüft die Zuständigkeit, nicht die Zulässigkeit.

## Befunde

* **Zuständigkeit** (`behoerde_faelle`): Bundesvollziehung: Landeshauptmann; Landesvollziehung: Landesregierung (Amtsverlust und Auflösung).
* **Drei Monate beidseitig** (`mitteilung_grenzfaelle`): Zugang am 15. 1. 2030, Fristende 15. 4. 2030: eine Mitteilung am 15. 4. ist rechtzeitig, am 16. 4. nicht;
  Klemmregel beim 30. 11. (`mitteilung_klemmregel`).
* **Amtsverlust** (`amtsverlust_beispiele`): Vorsatz genügt, grobe Fahrlässigkeit ist eine Wertung; ohne Verletzung nie.
* **Aufsichtsträger** (`aufsichtstraeger_faelle`): Soweit der eigene Wirkungsbereich Bundesvollziehung umfasst, der Bund, sonst das Land.
* **Genehmigungsvorbehalt, feststehend schlägt offen** (`genehmigungsvorbehalt_beispiele`): Ein verneintes Merkmal ergibt `nein`, auch bei offenem anderen.
* **Nicht-Leerheit:** `behoerde_faelle`, `mitteilung_grenzfaelle`, `amtsverlust_beispiele`, `aufsichtstraeger_faelle`, `auskunft_faelle`, `aufhebung_beispiele`,
  `ersatzvornahme_beispiele`, `genehmigungsvorbehalt_beispiele`, `selbstverwaltung_beispiele` erreichen jeden Ausgang.

**Annahmen:** „Grobe Fahrlässigkeit“, „unbedingte Notwendigkeit“, „gemeinsames Interesse“ und „demokratische Grundsätze“ sind Wertungen des Aufrufers (Voreinstellung
`offen`, soweit eine Voreinstellung besteht); die Zeitpunkte sind Parameter.

**Mutationstest:** 39 Mutanten, 36 gültig, 36 getötet, 0 überlebt, 3 ungültig; alle Sätze und Definitionen mit Killer. (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art119/abs2/satz1: Zuständigkeitsaussage (Der Bürgermeister besorgt den übertragenen Wirkungsbereich) ohne Fallunterscheidung.
* @nicht-modelliert art119/abs3/satz1: Ermächtigung des Bürgermeisters, Gruppen von Angelegenheiten wegen ihres sachlichen Zusammenhanges mit dem eigenen Wirkungsbereich zu übertragen: „unbeschadet seiner Verantwortlichkeit“ und die Wertung „sachlicher Zusammenhang“ ohne weitere Merkmale; die Rechenregel wäre die Identität der Wertung.
* @nicht-modelliert art119/abs4/satz2: Folgeaussage (Die Mitgliedschaft zum Gemeinderat bleibt unberührt); das Ergebnis hängt von keiner Eingabe ab, ein Parameter wäre wirkungslos.
* @nicht-modelliert art119a/abs1: Aufsichtsmaßstab (Rechtmäßigkeit, Überschreitung des Wirkungsbereiches, Erfüllung der Aufgaben) ohne Zahl oder Frist; die Zuständigkeit steht in `aufsichtstraeger`.
* @nicht-modelliert art119a/abs2/satz1: Recht des Landes zur Gebarungsüberprüfung auf Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit: Rechtsmaßstab ohne Zahl; die Frist steht in Satz 3.
* @nicht-modelliert art119a/abs2/satz2: Übermittlungspflicht des Ergebnisses an den Bürgermeister ohne Frist; sie bestimmt nur den Beginn der Frist in Satz 3.
* @nicht-modelliert art119a/abs4/satz3: Anmerkung des RIS (Abs 5 aufgehoben durch BGBl. I Nr. 51/2012); keine geltende Regel.
* @nicht-modelliert art119/abs3/satz2: Weisungsbindung der betrauten Organe an den Bürgermeister und Verweis auf die Verantwortlichkeit nach Abs 4; das Weisungsrecht ist eine Organisationsaussage ohne Zahl oder Frist, die Verantwortlichkeit steht in `amtsverlustMoeglich`.
* @nicht-modelliert art119a/abs7/satz3: Gebot, die Aufsichtsmittel unter möglichster Schonung erworbener Rechte Dritter zu handhaben: Abwägungsregel ohne Zahl oder Frist.
* @nicht-modelliert art119a/abs9/satz1: Parteistellung der Gemeinde im aufsichtsbehördlichen Verfahren und Beschwerderecht ans Verwaltungsgericht (Art 130 bis 132); Rechtsfolge ohne Voraussetzung, das Verwaltungsgerichtsverfahren liegt in einem anderen Paket.
* @nicht-modelliert art119a/abs9/satz2: Parteistellung und Rechtsmittel (Revision beim Verwaltungsgerichtshof, Art 133; Beschwerde beim Verfassungsgerichtshof, Art 144, siehe `BVG.Beschwerde`); Rechtsfolge ohne Voraussetzung.
* @nicht-modelliert art119a/abs10: Verweisvorschrift (entsprechende Anwendung auf Gemeindeverbände).
* @nicht-modelliert art120/t1/satz1: Zuständigkeitszuweisung an die Bundesverfassungsgesetzgebung (Gebietsgemeinden, Organisation der allgemeinen staatlichen Verwaltung) ohne Voraussetzung.
* @nicht-modelliert art120/t1/satz2: Zuständigkeitszuweisung an die Bundesverfassungsgesetzgebung (Dienstrecht und Personalvertretungsrecht der Bediensteten der Gebietsgemeinden) ohne Voraussetzung.
* @nicht-modelliert art120a/abs2/satz1: Staatszielbestimmung („Die Republik anerkennt die Rolle der Sozialpartner“) ohne Tatbestand.
* @nicht-modelliert art120a/abs2/satz2: Staatszielbestimmung (Achtung der Autonomie, Förderung des Dialogs) ohne Tatbestand.
* @nicht-modelliert art120b/abs1/satz2: Aufsichtsrecht des Bundes oder des Landes hinsichtlich der Rechtmäßigkeit („nach Maßgabe der gesetzlichen Bestimmungen“) ohne Zahl oder Frist.
* @nicht-modelliert art120b/abs1/satz3: Erstreckung des Aufsichtsrechts auf die Zweckmäßigkeit, wenn dies auf Grund der Aufgaben erforderlich ist: unbestimmter Rechtsbegriff ohne weitere Merkmale; die Rechenregel wäre die Identität der Wertung.
* @nicht-modelliert art120b/abs3: Ermächtigung an den Gesetzgeber (Formen der Mitwirkung an der staatlichen Vollziehung können durch Gesetz vorgesehen werden) ohne Voraussetzung.
* @nicht-modelliert art120c/abs2: Sicherstellung einer sparsamen und wirtschaftlichen Aufgabenerfüllung durch Beiträge oder sonstige Mittel „nach Maßgabe der gesetzlichen Bestimmungen“: unbestimmte Rechtsbegriffe ohne Zahl.
* @nicht-modelliert art120c/abs3/satz1: Rechtsstellung („selbständige Wirtschaftskörper“) ohne Voraussetzung.
* @nicht-modelliert art120c/abs3/satz2: Recht auf Erwerb, Besitz und Verfügung über Vermögen aller Art im Rahmen der Gesetze ohne Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 119, 119a, 120, 120a, 120b, 120c B-VG: Weisungsbindung und Amtsverlust im übertragenen Wirkungsbereich, Aufsichtsträger und Auflösung des Gemeinderates, Frist von drei Monaten für die Mitteilung nach der Gebarungsüberprüfung (Klemmregel), Auskunftspflicht, Aufhebung gesetzwidriger Verordnungen, Ersatzvornahme, Genehmigungsvorbehalt, Selbstverwaltungskörper (Errichtung, Weisungsfreiheit, übertragener Wirkungsbereich, Organbildung) | `behoerde_faelle`, `mitteilung_grenzfaelle`, `mitteilung_klemmregel`, `amtsverlust_beispiele`, `aufsichtstraeger_faelle`, `aufhebung_beispiele`, `ersatzvornahme_beispiele`, `genehmigungsvorbehalt_beispiele`, `selbstverwaltung_beispiele`

namespace AustrianLawLean.BVG.Gemeindeaufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BVG.Kompetenz (Gebietskoerperschaft)
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)

/-! ### Art 119: Übertragener Wirkungsbereich -/

/-- Wer im übertragenen Wirkungsbereich Weisungen gibt. -/
inductive Weisungsgeber where
  /-- Die zuständigen Organe des Bundes. -/
  | organeDesBundes
  /-- Die zuständigen Organe des Landes. -/
  | organeDesLandes
  deriving DecidableEq, Repr

/-- Art 119 Abs 2 Satz 2: Der Bürgermeister ist in den Angelegenheiten der Bundesvollziehung an die Weisungen der zuständigen Organe des Bundes, in den
    Angelegenheiten der Landesvollziehung an die der Organe des Landes gebunden.
    @key art119/abs1, art119/abs2/satz2 -/
def weisungsgeber : Gebietskoerperschaft → Weisungsgeber
  | .bund => .organeDesBundes
  | .land => .organeDesLandes

/-- Beide Seiten. -/
theorem weisungsgeber_faelle :
    weisungsgeber .bund = .organeDesBundes ∧ weisungsgeber .land = .organeDesLandes := ⟨rfl, rfl⟩

/-- Die Behörde, die nach Art 119 Abs 4 und Art 119a Abs 7 handelt. -/
inductive Behoerde where
  /-- Der Landeshauptmann. -/
  | landeshauptmann
  /-- Die Landesregierung. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- Zuständige Behörde: in Angelegenheiten der Bundesvollziehung (Art 119 Abs 4) und beim Aufsichtsrecht des Bundes (Art 119a Abs 7 Satz 1) der Landeshauptmann,
    in Angelegenheiten der Landesvollziehung und beim Aufsichtsrecht des Landes die Landesregierung.
    @key art119/abs4/satz1, art119a/abs7/satz1 -/
def zustaendigeBehoerde : Gebietskoerperschaft → Behoerde
  | .bund => .landeshauptmann
  | .land => .landesregierung

/-- Beide Seiten. -/
theorem behoerde_faelle :
    zustaendigeBehoerde .bund = .landeshauptmann ∧ zustaendigeBehoerde .land = .landesregierung := ⟨rfl, rfl⟩

/-- Art 119 Abs 4 Satz 1: Wegen Gesetzesverletzung sowie wegen Nichtbefolgung einer Verordnung oder einer Weisung können die Organe ihres Amtes verlustig
    erklärt werden, soweit ihnen Vorsatz oder grobe Fahrlässigkeit zur Last fällt. Grobe Fahrlässigkeit ist eine Wertung; ohne Verletzung ist es `nein`.
    @key art119/abs4/satz1 -/
def amtsverlustMoeglich (verletzung vorsatz : Bool) (groberFahrlaessigkeit : Wertung) : Wertung :=
  und (ofBool verletzung) (oder (ofBool vorsatz) groberFahrlaessigkeit)

/-- Alle Ausgänge: Vorsatz genügt; ohne Vorsatz entscheidet die Wertung; ohne Verletzung nie, auch bei Vorsatz. -/
theorem amtsverlust_beispiele :
    amtsverlustMoeglich true true nein = ja ∧ amtsverlustMoeglich true false ja = ja ∧ amtsverlustMoeglich true false nein = nein ∧
    amtsverlustMoeglich true false offen = offen ∧ amtsverlustMoeglich false true ja = nein := by decide

/-! ### Art 119a: Aufsicht -/

/-- Art 119a Abs 2 Satz 3: Der Bürgermeister hat die auf Grund des Überprüfungsergebnisses getroffenen Maßnahmen innerhalb von drei Monaten der
    Aufsichtsbehörde mitzuteilen. Beginn: Übermittlung des Ergebnisses an den Bürgermeister (Annahme); Fristende: drei Monate später mit Klemmregel.
    @key art119a/abs2/satz3 -/
def mitteilungRechtzeitig (uebermittlung mitteilung : Datum) : Bool := mitteilung.le (uebermittlung.plusMonate 3)

/-- Grenzfälle beidseitig: Zugang am 15. 1. 2030 – Mitteilung am 15. 4. rechtzeitig, am 16. 4. nicht. -/
theorem mitteilung_grenzfaelle :
    mitteilungRechtzeitig ⟨2030, 1, 15⟩ ⟨2030, 4, 15⟩ = true ∧ mitteilungRechtzeitig ⟨2030, 1, 15⟩ ⟨2030, 4, 16⟩ = false := by decide +kernel

/-- Klemmregel: Zugang am 30. 11. 2029 – Fristende am 28. 2. 2030 (nicht der nicht vorhandene 30. 2.), Mitteilung am 28. 2. rechtzeitig, am 1. 3. nicht. -/
theorem mitteilung_klemmregel :
    mitteilungRechtzeitig ⟨2029, 11, 30⟩ ⟨2030, 2, 28⟩ = true ∧ mitteilungRechtzeitig ⟨2029, 11, 30⟩ ⟨2030, 3, 1⟩ = false := by decide +kernel

/-- Art 119a Abs 3: Das Aufsichtsrecht steht dem Bund zu, soweit der eigene Wirkungsbereich der Gemeinde Angelegenheiten aus dem Bereich der
    Bundesvollziehung umfasst, im Übrigen den Ländern; es ist von den Behörden der allgemeinen staatlichen Verwaltung auszuüben.
    @key art119a/abs3 -/
def aufsichtstraeger (angelegenheitAusDerBundesvollziehung : Bool) : Gebietskoerperschaft :=
  if angelegenheitAusDerBundesvollziehung then .bund else .land

/-- Beide Seiten, und die zuständige Behörde dazu. -/
theorem aufsichtstraeger_faelle :
    aufsichtstraeger true = .bund ∧ aufsichtstraeger false = .land ∧
    zustaendigeBehoerde (aufsichtstraeger true) = .landeshauptmann ∧ zustaendigeBehoerde (aufsichtstraeger false) = .landesregierung := ⟨rfl, rfl, rfl, rfl⟩

/-- Art 119a Abs 4 Satz 1 und 2: Die Aufsichtsbehörde darf sich über jede Angelegenheit unterrichten; die Gemeinde ist verpflichtet, die im einzelnen
    Fall verlangten Auskünfte zu erteilen und Prüfungen an Ort und Stelle vornehmen zu lassen. Ohne Verlangen sagt der Satz nichts (`none`).
    @key art119a/abs4/satz1, art119a/abs4/satz2 -/
def auskunftspflicht (imEinzelfallVerlangt : Bool) : Option Bool := if imEinzelfallVerlangt then some true else none

/-- Beide Seiten. -/
theorem auskunft_faelle : auskunftspflicht true = some true ∧ auskunftspflicht false = none := ⟨rfl, rfl⟩

/-- Art 119a Abs 6 Satz 1: Die Gemeinde hat im eigenen Wirkungsbereich erlassene Verordnungen der Aufsichtsbehörde unverzüglich mitzuteilen. „Unverzüglich“
    ist eine Wertung (ohne Zahl im Text); ohne Mitteilung ist die Pflicht verletzt (`nein`).
    @key art119a/abs6/satz1 -/
def mitteilungEntspricht (mitgeteilt : Bool) (unverzueglich : Wertung) : Wertung :=
  und (ofBool mitgeteilt) unverzueglich

/-- Alle Ausgänge. -/
theorem mitteilung_verordnung_faelle :
    mitteilungEntspricht true ja = ja ∧ mitteilungEntspricht true offen = offen ∧ mitteilungEntspricht true nein = nein ∧
    mitteilungEntspricht false ja = nein := by decide

/-- Die Aufhebung einer gesetzwidrigen Verordnung nach Art 119a Abs 6 Satz 2: die Pflicht und, getrennt davon, das vorgeschriebene Vorgehen. -/
structure Aufhebung where
  /-- Die Aufsichtsbehörde hat die Verordnung aufzuheben (`ja`), nicht (`nein`) oder es ist nicht entschieden (`offen`). -/
  pflicht : Wertung
  /-- Das Vorgehen entspricht dem Satz (Anhörung vor der Aufhebung, Gründe gleichzeitig mitgeteilt): `verletzt` oder `nichtAusgeschlossen`. -/
  vorgehen : Beurteilung
  deriving DecidableEq, Repr

/-- Art 119a Abs 6 Satz 2: Die Aufsichtsbehörde hat gesetzwidrige Verordnungen nach Anhörung der Gemeinde durch Verordnung aufzuheben und die Gründe
    gleichzeitig mitzuteilen. Die Pflicht hängt nur an der Gesetzwidrigkeit (Wertung); die Anhörung und die gleichzeitige Mitteilung der Gründe sind
    Schritte des Verfahrens und bestimmen allein, ob das Vorgehen dem Satz entspricht, nicht, ob die Pflicht besteht.
    @key art119a/abs6/satz2 -/
def verordnungAufzuheben (gesetzwidrig : Wertung) (gemeindeAngehoert gruendeGleichzeitigMitgeteilt : Bool) : Aufhebung :=
  { pflicht := gesetzwidrig
    vorgehen := if gemeindeAngehoert && gruendeGleichzeitigMitgeteilt then .nichtAusgeschlossen else .verletzt }

/-- Alle Ausgänge: Die Pflicht folgt nur der Gesetzwidrigkeit, auch ohne Anhörung; das Vorgehen braucht Anhörung und gleichzeitige Gründe. -/
theorem aufhebung_beispiele :
    (verordnungAufzuheben ja true true).pflicht = ja ∧ (verordnungAufzuheben ja false true).pflicht = ja ∧
    (verordnungAufzuheben offen true true).pflicht = offen ∧ (verordnungAufzuheben nein true true).pflicht = nein ∧
    (verordnungAufzuheben ja true true).vorgehen = .nichtAusgeschlossen ∧ (verordnungAufzuheben ja false true).vorgehen = .verletzt ∧
    (verordnungAufzuheben ja true false).vorgehen = .verletzt := by decide

/-- Die Aufsichtsmittel. -/
inductive Aufsichtsmittel where
  /-- Auflösung des Gemeinderates. -/
  | aufloesungGemeinderat
  /-- Ersatzvornahme. -/
  | ersatzvornahme
  deriving DecidableEq, Repr

/-- Art 119a Abs 7 Satz 2: Die Zulässigkeit der Ersatzvornahme als Aufsichtsmittel ist auf die Fälle unbedingter Notwendigkeit zu beschränken. Das ist eine
    notwendige Bedingung: `ja` heißt, Satz 2 steht der Ersatzvornahme nicht entgegen (nicht, dass sie zulässig ist), `nein`, dass er ihr feststehend widerspricht.
    Die Notwendigkeit ist eine Wertung. Für die Auflösung des Gemeinderates sagt der Satz nichts (`none`).
    @key art119a/abs7/satz2 -/
def aufsichtsmittelNichtAusgeschlossen (m : Aufsichtsmittel) (unbedingtNotwendig : Wertung) : Option Wertung :=
  match m with
  | .ersatzvornahme => some unbedingtNotwendig
  | .aufloesungGemeinderat => none

/-- Ersatzvornahme: Wertung; Auflösung: der Satz sagt nichts (`none`, unabhängig von der Eingabe). -/
theorem ersatzvornahme_beispiele :
    aufsichtsmittelNichtAusgeschlossen .ersatzvornahme ja = some ja ∧ aufsichtsmittelNichtAusgeschlossen .ersatzvornahme nein = some nein ∧
    aufsichtsmittelNichtAusgeschlossen .ersatzvornahme offen = some offen ∧ aufsichtsmittelNichtAusgeschlossen .aufloesungGemeinderat ja = none ∧
    aufsichtsmittelNichtAusgeschlossen .aufloesungGemeinderat nein = none := by decide

/-- Art 119a Abs 8: Einzelne Maßnahmen der Gemeinde im eigenen Wirkungsbereich, durch die überörtliche Interessen in besonderem Maß berührt werden,
    können durch die zuständige Gesetzgebung an eine Genehmigung der Aufsichtsbehörde gebunden werden (Satz 1); als Versagungsgrund darf nur ein
    Tatbestand vorgesehen werden, der die Bevorzugung überörtlicher Interessen eindeutig rechtfertigt (Satz 2). Beides sind Wertungen; ein verneintes Merkmal
    macht es `nein`, auch bei offenem anderen.
    @key art119a/abs8/satz1, art119a/abs8/satz2 -/
def genehmigungsvorbehalt (ueberoertlicheInteressenInBesonderemMassBeruehrt versagungsgrundRechtfertigtEindeutig : Wertung) : Wertung :=
  und ueberoertlicheInteressenInBesonderemMassBeruehrt versagungsgrundRechtfertigtEindeutig

/-- Alle Ausgänge. -/
theorem genehmigungsvorbehalt_beispiele :
    genehmigungsvorbehalt ja ja = ja ∧ genehmigungsvorbehalt ja offen = offen ∧ genehmigungsvorbehalt nein offen = nein ∧
    genehmigungsvorbehalt offen nein = nein ∧ genehmigungsvorbehalt offen offen = offen := by decide

/-! ### Art 120a bis 120c: Selbstverwaltungskörper -/

/-- Art 120a Abs 1: Personen können durch Gesetz zu Selbstverwaltungskörpern zusammengefasst werden zur selbständigen Wahrnehmung öffentlicher Aufgaben, die
    in ihrem ausschließlichen oder überwiegenden gemeinsamen Interesse gelegen und geeignet sind, durch sie gemeinsam besorgt zu werden. Ohne Gesetz ist es
    `nein`; die beiden Merkmale sind Wertungen.
    @key art120a/abs1 -/
def selbstverwaltungskoerperErrichtbar (durchGesetz : Bool) (gemeinsamesInteresse geeignetGemeinsam : Wertung) : Wertung :=
  und (ofBool durchGesetz) (und gemeinsamesInteresse geeignetGemeinsam)

/-- Die Wirkungsbereiche eines Selbstverwaltungskörpers. -/
inductive Wirkungsbereich where
  /-- Eigener Wirkungsbereich. -/
  | eigener
  /-- Übertragener Wirkungsbereich (Aufgaben staatlicher Verwaltung). -/
  | uebertragener
  deriving DecidableEq, Repr

/-- Art 120b Abs 1 Satz 1 und Abs 2 Satz 2: Im eigenen Wirkungsbereich besorgen die Selbstverwaltungskörper ihre Aufgaben frei von Weisungen; im
    übertragenen Wirkungsbereich haben die Gesetze eine Weisungsbindung gegenüber dem zuständigen obersten Verwaltungsorgan vorzusehen.
    @key art120b/abs1/satz1, art120b/abs2/satz2 -/
def weisungsgebunden : Wirkungsbereich → Bool
  | .eigener => false
  | .uebertragener => true

/-- Art 120b Abs 2: Den Selbstverwaltungskörpern können Aufgaben staatlicher Verwaltung übertragen werden (Satz 1); die Gesetze haben solche
    Angelegenheiten ausdrücklich als solche des übertragenen Wirkungsbereiches zu bezeichnen und eine Weisungsbindung vorzusehen (Satz 2).
    @key art120b/abs2/satz1, art120b/abs2/satz2 -/
def uebertragungGesetz (ausdruecklichBezeichnet weisungsbindungVorgesehen : Bool) : Beurteilung :=
  if ausdruecklichBezeichnet && weisungsbindungVorgesehen then .nichtAusgeschlossen else .verletzt

/-- Art 120c Abs 1: Die Organe der Selbstverwaltungskörper sind aus dem Kreis ihrer Mitglieder nach demokratischen Grundsätzen zu bilden. Werden sie
    nicht aus dem Kreis der Mitglieder gebildet, ist es `nein`; die demokratischen Grundsätze sind eine Wertung.
    @key art120c/abs1 -/
def organbildungEntspricht (ausDemKreisDerMitglieder : Bool) (demokratischeGrundsaetze : Wertung) : Wertung :=
  und (ofBool ausDemKreisDerMitglieder) demokratischeGrundsaetze

/-- Alle Ausgänge der Selbstverwaltungsregeln. -/
theorem selbstverwaltung_beispiele :
    selbstverwaltungskoerperErrichtbar true ja ja = ja ∧ selbstverwaltungskoerperErrichtbar false ja ja = nein ∧
    selbstverwaltungskoerperErrichtbar true ja offen = offen ∧ selbstverwaltungskoerperErrichtbar true nein offen = nein ∧
    weisungsgebunden .eigener = false ∧ weisungsgebunden .uebertragener = true ∧
    uebertragungGesetz true true = .nichtAusgeschlossen ∧ uebertragungGesetz false true = .verletzt ∧ uebertragungGesetz true false = .verletzt ∧
    organbildungEntspricht true ja = ja ∧ organbildungEntspricht false ja = nein ∧ organbildungEntspricht true offen = offen := by decide

end AustrianLawLean.BVG.Gemeindeaufsicht
