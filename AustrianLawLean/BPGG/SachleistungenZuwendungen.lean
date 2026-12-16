import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sachleistungen statt Geld, Steuerfreiheit und Zuwendungen aus dem Unterstützungsfonds (§§ 20, 21, 21a, 21b BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 20 (`NOR12114983`), § 21 (`NOR40149429`), § 21a (`NOR40249143`), § 21b (`NOR40264533`).

Das Modul erfasst den Ersatz von Geld- durch Sachleistungen (§ 20), die Befreiung von Steuern und Gebühren (§ 21) und die beiden Zuwendungen aus dem Unterstützungsfonds für Menschen mit Behinderung: für Ersatzpflege und Pflegekurse naher Angehöriger (§ 21a) und für die 24-Stunden-Betreuung (§ 21b). Stufen liefert `AustrianLawLean.BPGG.Pflegegeld`. Zuwendungen sind Kann-Leistungen nach Maßgabe der Mittel: Das Modell sagt, ob die Voraussetzungen vorliegen, nicht, ob eine Zuwendung gewährt wird; die Höhe regeln Richtlinien, die nicht Teil des Gesetzes sind.

Zitate:
* **§ 20 BPGG:**
  * § 20 Abs 1 Satz 1: „Wird der durch das Pflegegeld angestrebte Zweck (§ 1) nicht erreicht, sind anstelle des gesamten oder eines Teils des Pflegegeldes Sachleistungen mit Wirkung ab Zustellung des Bescheides zu gewähren, wenn und insoweit die Möglichkeit besteht, den Pflegebedarf durch Sachleistungen abzudecken.“
  * § 20 Abs 1 Satz 2: „Die Sachleistungen sind im Gegenwert der einbehaltenen Geldleistung zu gewähren.“
  * § 20 Abs 1 Satz 3: „Ist der Ersatz nicht möglich, weil die Annahme dieser Sachleistungen ohne triftigen Grund verweigert wird, ruht der entsprechende Anspruch auf Pflegegeld für die Dauer der Weigerung.“
  * § 20 Abs 2: „Wurden Sachleistungen gemäß Abs. 1 zu Unrecht gewährt, findet kein Rückersatz statt und ist das einbehaltene Pflegegeld nachzuzahlen.“
  * § 20 Abs 3: „Der Anspruchsberechtigte kann nach Ablauf eines Jahres ab Zuerkennung der Sachleistungen den Antrag stellen, daß anstelle aller oder eines Teils der zuerkannten Sachleistungen eine Geldleistung erbracht werde; diesem Antrag ist stattzugeben, wenn die Voraussetzungen des Abs. 1 nicht mehr gegeben sind.“
  * § 20 Abs 4: „Bei der vergleichenden Beurteilung der Wirksamkeit von Geld- und Sachleistungen ist auf die nach der Art der Behinderung unterschiedlichen Bedürfnisse Rücksicht zu nehmen.“
  * § 20 Abs 5: „Bei Ersatz von Geld- durch Sachleistungen ist das Pflegegeld zur Bedeckung der Sachleistungen zu verwenden und an den Erbringer der Sachleistungen insoweit auszuzahlen, als dieser Leistungen bereitstellt.“
* **§ 21 BPGG:**
  * § 21 Abs 1: „Das Pflegegeld unterliegt nicht der Einkommensteuer.“
  * § 21 Abs 2 Satz 1: „Die zur Durchführung dieses Bundesgesetzes erforderlichen Amtshandlungen, Eingaben und Vollmachten sind von den Stempelgebühren und Verwaltungsabgaben befreit.“
  * § 21 Abs 2 Satz 2: „Die Befreiung gilt auch in Verfahren vor den Verwaltungsgerichten der Länder.“
  * § 21 Abs 3: „Die Gebühren für die Zustellung der nach diesem Bundesgesetz gewährten Pflegegelder im Inland trägt der Bund bzw. der zuständige Unfallversicherungsträger.“
* **§ 21a BPGG:**
  * § 21a Abs 1 Satz 1: „Zuwendungen aus dem Unterstützungsfonds für Menschen mit Behinderung (§ 22 des Bundesbehindertengesetzes) können nach Maßgabe der für diesen Zweck zur Verfügung stehenden Mittel bei Vorliegen einer sozialen Härte an jemanden gewährt werden, der“
  * § 21a Abs 1 Z 1 Satz 1: „als naher Angehöriger seit mindestens einem Jahr“
  * § 21a Abs 1 Z 1 lit a: „eine pflegebedürftige Person, der zumindest ein Pflegegeld der Stufe 3 nach diesem Bundesgesetz gebührt, oder“
  * § 21a Abs 1 Z 1 lit b: „eine nachweislich demenziell erkrankte pflegebedürftige Person, der zumindest ein Pflegegeld der Stufe 1 nach diesem Bundesgesetz gebührt, oder“
  * § 21a Abs 1 Z 1 lit c: „eine pflegebedürftige minderjährige Person, der zumindest ein Pflegegeld der Stufe 1 nach diesem Bundesgesetz gebührt,“
  * § 21a Abs 1 Schlussteil: „überwiegend pflegt, und an der Erbringung der Pflegeleistung wegen Krankheit, Urlaub oder aus sonstigen wichtigen Gründen verhindert ist oder“
  * § 21a Abs 1 Z 2: „als naher Angehöriger einer pflegebedürftigen Person, der zumindest ein Pflegegeld der Stufe 1 nach diesem Bundesgesetz gebührt, an einem oder mehreren Kursen zur Wissensvermittlung im Bereich Pflege und Betreuung teilnimmt.“
  * § 21a Abs 2: „Ansuchen auf Gewährung einer Zuwendung nach Abs. 1 sind unter Anschluss der erforderlichen Unterlagen beim Sozialministeriumservice einzubringen.“
  * § 21a Abs 3 Satz 1: „Der Bundesminister für soziale Sicherheit, Generationen und Konsumentenschutz hat nähere Bestimmungen über die Voraussetzungen, unter denen eine Zuwendung im Sinne des Abs. 1 gewährt werden kann (wie die Höhe der Zuwendung, besonders berücksichtigungswürdige Umstände), in Form von Richtlinien zu erlassen.“
  * § 21a Abs 3 Satz 2: „Vor Erlassung dieser Richtlinien ist der Bundesbehindertenbeirat (§ 8 des Bundesbehindertengesetzes) zu hören.“
  * § 21a Abs 3 Satz 3: „Diese Richtlinien haben sowohl im Bundesministerium für soziale Sicherheit, Generationen und Konsumentenschutz als auch im Sozialministeriumservice zur Einsichtnahme aufzuliegen.“
  * § 21a Abs 4: „§ 24 des Bundesbehindertengesetzes ist auf Zuwendungen nach diesem Abschnitt nicht anzuwenden; §§ 25 und 26 des Bundesbehindertengesetzes gelten sinngemäß.“
  * § 21a Abs 5: „Das Bundesamt für Soziales und Behindertenwesen ist zur Verarbeitung von personenbezogenen Daten insoweit ermächtigt, als diese zur Vollziehung der Zuwendungen aus dem Unterstützungsfonds für Menschen mit Behinderung eine wesentliche Voraussetzung sind.“
  * § 21a Abs 6 Satz 1: „Im Zuge der Vollziehung werden folgende Datenarten verarbeitet:“
  * § 21a Abs 6 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 21a Abs 6 Z 1 lit a: „Name,“
  * § 21a Abs 6 Z 1 lit b: „Sozialversicherungsnummer,“
  * § 21a Abs 6 Z 1 lit c: „Geburtsdatum,“
  * § 21a Abs 6 Z 1 lit d: „Geschlecht,“
  * § 21a Abs 6 Z 1 lit e: „Vorliegen einer demenziellen Erkrankung,“
  * § 21a Abs 6 Z 1 lit f: „Pflegegeldstufe;“
  * § 21a Abs 6 Z 2 Satz 1: „personenbezogene Daten des Zuwendungswerbers:“
  * § 21a Abs 6 Z 2 lit a: „Name,“
  * § 21a Abs 6 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 21a Abs 6 Z 2 lit c: „Geburtsdatum,“
  * § 21a Abs 6 Z 2 lit d: „Geschlecht,“
  * § 21a Abs 6 Z 2 lit e: „Adresse,“
  * § 21a Abs 6 Z 2 lit f: „Verwandtschaftsverhältnis zur pflegebedürftigen Person,“
  * § 21a Abs 6 Z 2 lit g: „monatliches Nettoeinkommen,“
  * § 21a Abs 6 Z 2 lit h: „Grund für die Verhinderung an der Pflege,“
  * § 21a Abs 6 Z 2 lit i: „Dauer der Verhinderung an der Pflege,“
  * § 21a Abs 6 Z 2 lit j: „Art der Ersatzpflege,“
  * § 21a Abs 6 Z 2 lit k: „Abweisungsgrund,“
  * § 21a Abs 6 Z 2 lit l: „Sorgepflichten für unterhaltsberechtigte Angehörige,“
  * § 21a Abs 6 Z 2 lit m: „Einbringungsdatum des Ansuchens,“
  * § 21a Abs 6 Z 2 lit n: „Höhe der gewährten Zuwendung,“
  * § 21a Abs 6 Z 2 lit o: „Datum der Erledigung des Ansuchens.“
  * § 21a Abs 7: „Das Bundesamt für Soziales und Behindertenwesen ist ermächtigt, die in Abs. 6 Z 1 angeführten Datenarten im Einzelfall aus der Anwendung Pflegegeldinformation – PFIF des Dachverbandes der Sozialversicherungsträger abzufragen.“
* **§ 21b BPGG:**
  * § 21b Abs 1: „Zum Zweck der Unterstützung der 24-Stunden-Betreuung pflegebedürftiger Personen im Sinne des HBeG können nach Maßgabe der dafür zur Verfügung stehenden Mittel aus dem Unterstützungsfonds für Menschen mit Behinderung (§ 22 des Bundesbehindertengesetzes) Zuwendungen an pflegebedürftige Personen oder deren Angehörige gewährt werden.“
  * § 21b Abs 2 Satz 1: „Voraussetzungen für die Gewährung einer Zuwendung sind:“
  * § 21b Abs 2 Z 1: „die Betreuung gemäß § 1 Abs. 1 HBeG,“
  * § 21b Abs 2 Z 2: „die Feststellung des Bedarfes einer bis zu 24-Stunden-Betreuung,“
  * § 21b Abs 2 Z 3: „ein Anspruch auf Pflegegeld zumindest in Höhe der Stufe 3 nach diesem Bundesgesetz oder einem Landespflegegeldgesetz,“
  * § 21b Abs 2 Z 4: „eine angemessene Beteiligung anderer Gebietskörperschaften an den Kosten der Betreuung und“
  * § 21b Abs 2 Z 5 lit a: „eine theoretische Ausbildung der Betreuungskraft, die im Wesentlichen der Ausbildung eines Heimhelfers nach der Vereinbarung gemäß Artikel 15a B-VG zwischen dem Bund und den Ländern über Sozialbetreuungsberufe, BGBl. I Nr. 55/2005, entspricht oder,“
  * § 21b Abs 2 Z 5 lit b: „dass die Betreuungskraft seit mindestens sechs Monaten die Betreuung im Sinne des HBeG oder gemäß § 159 GewO 1994 nach den Erfordernissen einer sachgerechten Betreuung des Förderwerbers durchgeführt hat oder“
  * § 21b Abs 2 Z 5 lit c: „eine Befugnis der Betreuungskraft gemäß §§ 3b oder 15 Abs. 6 Gesundheits- und Krankenpflegegesetz (GuKG), BGBl. I Nr. 108/1997, in der jeweils geltenden Fassung, oder gemäß § 50b Ärztegesetz 1998, BGBl. I Nr. 169/1998, in der jeweils geltenden Fassung.“
  * § 21b Abs 2 Z 5 Schlussteil Satz 1: „Eine dieser Voraussetzungen muss ab 1. Jänner 2009 erfüllt sein.“
  * § 21b Abs 2 Z 5 Schlussteil Satz 2: „Von der Voraussetzung der Z 4 kann auf die Dauer von längstens 6 Monaten ab In-Kraft-Treten dieser Bestimmung abgesehen werden.“
  * § 21b Abs 3: „Aus verwaltungsökonomischen Gründen können die Zuwendungen auf der Basis einer entsprechenden Vereinbarung an Gebietskörperschaften, Körperschaften öffentlichen Rechts oder Sozialversicherungsträger ausbezahlt werden, sofern damit der Zweck der Zuwendung erreicht wird.“
  * § 21b Abs 4 Satz 1: „Der Bundesminister für Soziales und Konsumentenschutz hat nähere Bestimmungen über die Voraussetzungen, unter denen eine Zuwendung im Sinne des Abs. 1 gewährt werden kann (wie die Höhe der Zuwendung, besonders berücksichtigungswürdige Umstände, Abwicklung, Maßnahmen der Qualitätssicherung), in Form von Richtlinien zu erlassen.“
  * § 21b Abs 4 Satz 2: „Vor Erlassung dieser Richtlinien ist der Bundesbehindertenbeirat (§ 8 des Bundesbehindertengesetzes) zu hören.“
  * § 21b Abs 4 Satz 3: „Diese Richtlinien haben im Bundesministerium für Soziales und Konsumentenschutz zur Einsichtnahme aufzuliegen.“
  * § 21b Abs 5: „§ 24 des Bundesbehindertengesetzes ist auf Zuwendungen nach diesem Abschnitt nicht anzuwenden; §§ 25 und 26 des Bundesbehindertengesetzes gelten sinngemäß.“
  * § 21b Abs 6: „Das Bundesamt für Soziales und Behindertenwesen ist ermächtigt, die für die Durchführung der nach Abs. 1 gewährten Förderungen und die für die Kostenabrechnung mit den Ländern notwendigen, in Abs. 7 angeführten, personenbezogenen Daten zu verarbeiten.“
  * § 21b Abs 7 Satz 1: „Im Zuge der Förderabwicklung werden folgende Datenarten verarbeitet:“
  * § 21b Abs 7 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 21b Abs 7 Z 1 lit a: „Namen,“
  * § 21b Abs 7 Z 1 lit b: „Pflegegeldstufe und Änderungen der Pflegegeldstufe,“
  * § 21b Abs 7 Z 1 lit c: „Vorliegen, Wegfall und Änderung des Erschwerniszuschlages,“
  * § 21b Abs 7 Z 1 lit d: „Vorliegen und Wegfall der Mobilitätshilfe im engeren Sinn,“
  * § 21b Abs 7 Z 1 lit e: „Vorliegen und Wegfall einer Legalzession gemäß § 13 BPGG,“
  * § 21b Abs 7 Z 1 lit f: „Krankenhausaufenthalte des Pflegegeldbeziehers, die eine Dauer von drei Monaten übersteigen,“
  * § 21b Abs 7 Z 1 lit g: „Sozialversicherungsnummer,“
  * § 21b Abs 7 Z 1 lit h: „Geburtsdatum,“
  * § 21b Abs 7 Z 1 lit i: „Kontaktdaten (Meldeadresse, Telefonnummer, E-Mailadresse),“
  * § 21b Abs 7 Z 1 lit j: „Kontodaten,“
  * § 21b Abs 7 Z 1 lit k: „Höhe des Nettoeinkommens,“
  * § 21b Abs 7 Z 1 lit l: „Angabe etwaiger Unterhaltsverpflichtungen,“
  * § 21b Abs 7 Z 1 lit m: „Geschlecht;“
  * § 21b Abs 7 Z 2 Satz 1: „personenbezogene Daten des Förderwerbers, sofern er nicht mit der Person des Pflegebedürftigen ident ist:“
  * § 21b Abs 7 Z 2 lit a: „Namen,“
  * § 21b Abs 7 Z 2 lit b: „Kontaktdaten (Meldeadresse, Telefonnummer, E-Mailadresse),“
  * § 21b Abs 7 Z 2 lit c: „Kontodaten,“
  * § 21b Abs 7 Z 2 lit d: „Verwandtschaftsverhältnis und/oder Vertretungsbefugnis;“
  * § 21b Abs 7 Z 3 Satz 1: „personenbezogene Daten betreffend die Personenbetreuungskraft:“
  * § 21b Abs 7 Z 3 lit a: „Namen,“
  * § 21b Abs 7 Z 3 lit b: „Sozialversicherungsnummer,“
  * § 21b Abs 7 Z 3 lit c: „Geburtsdatum,“
  * § 21b Abs 7 Z 3 lit d: „Versicherungsstatus,“
  * § 21b Abs 7 Z 3 lit e: „Adresse.“
  * § 21b Abs 7a Satz 1: „Der Dachverband der Sozialversicherungsträger hat zur Feststellung der Voraussetzungen einer Zuwendung zur Unterstützung der 24-Stunden-Betreuung pflegebedürftiger Personen gemäß § 21b dem Bundesamt für Soziales und Behindertenwesen folgende personenbezogene Daten der pflegebedürftigen Person elektronisch aus der Anwendung Pflegegeldinformation – PFIF automationsunterstützt zu übermitteln:“
  * § 21b Abs 7a Z 1: „Pflegegeldstufe und Änderungen der Pflegegeldstufe,“
  * § 21b Abs 7a Z 2: „Vorliegen, Wegfall und Änderung des Erschwerniszuschlages,“
  * § 21b Abs 7a Z 3: „Vorliegen und Wegfall der Mobilitätshilfe im engeren Sinn,“
  * § 21b Abs 7a Z 4: „Vorliegen und Wegfall einer Legalzession gemäß § 13 BPGG,“
  * § 21b Abs 7a Z 5: „Krankenhausaufenthalte des Pflegegeldbeziehers bzw. der Pflegegeldbezieherin, die eine Dauer von drei Monaten übersteigen.“
  * § 21b Abs 8: „Zur Feststellung, ob eine selbstständige Personenbetreuungskraft im gesetzlichen Ausmaß (voll)versichert und im Haushalt des jeweiligen Förderungswerbers bzw. der jeweiligen Förderungswerberin angemeldet ist, wird das Bundesamt für Soziales und Behindertenwesen ermächtigt, die in Abs. 7 Z 3 genannten personenbezogenen Daten, regelmäßig und automationsunterstützt vom Dachverband der Sozialversicherungsträger sowie über die gemäß § 2a SMSG, BGBl. I Nr. 18/2017, geführte Kontaktdatenbank abzufragen und zu verarbeiten.“
  * § 21b Abs 9: „Das Bundesamt für Soziales und Behindertenwesen ist ermächtigt, zur Erfüllung der ihm obliegenden Aufgaben im Zusammenhang mit der Kostenabrechnung und zur Information, personenbezogene Daten an die Länder, an den Fonds Soziales Wien und an die Pensionsversicherungsanstalt elektronisch zu übermitteln.“
  * § 21b Abs 9a Satz 1: „Das Bundesamt für Soziales und Behindertenwesen ist ermächtigt, zum Zweck der Bedarfs- und Entwicklungsplanung im Zusammenhang mit der 24-Stunden-Betreuung die personenbezogenen Daten pflegebedürftiger Personen gemäß Abs. 7 Z 1 lit. a, b, g h, i und m an die für die Aufgabenerfüllung zuständigen Ämter der Landesregierungen, Magistrate, Bezirkshauptmannschaften, Gemeinden und an den Fonds Soziales Wien auf deren Anfrage zu übermitteln, sofern diese für die Aufgabenerfüllung in deren örtlichen und sachlichen Zuständigkeitsbereich erforderlich sind und pseudonymisierte Daten vom jeweiligen Übermittlungsempfänger mit nachvollziehbarer Begründung nicht als ausreichend dargelegt werden.“
  * § 21b Abs 9a Satz 2: „Das Bundesamt für Soziales und Behindertenwesen hat bei der Datenübermittlung die in Artikel 32 Datenschutz-Grundverordnung festgelegten Datensicherheitsmaßnahmen einzuhalten.“
  * § 21b Abs 9a Satz 3: „Die verarbeiteten personenbezogenen Daten sind unverzüglich zu löschen, wenn sie für die Erfüllung des konkreten Zwecks nicht mehr benötigt werden, spätestens jedoch mit Ablauf eines Jahres ab dem Zeitpunkt der Übermittlung.“
  * § 21b Abs 10: „Die Zugriffsberechtigung auf die nach Abs. 7 und 8 im Rahmen der Vollziehung der Förderabwicklung verarbeiteten personenbezogenen Daten, sowie auf die gemäß Abs. 9 an die Länder, den Fonds Soziales Wien und an die Pensionsversicherungsanstalt übermittelten personenbezogenen Daten wird Bediensteten des Bundesamtes für Soziales und Behindertenwesen sowie, gemäß § 2a Abs. 3 SMSG, BGBl. I Nr. 18/2017, einzelnen Bediensteten des Bundesministeriums für Arbeit, Soziales, Gesundheit und Konsumentenschutz, zur Erfüllung der mit der Förderabwicklung verbundenen Aufgaben, eingeräumt.“
  * § 21b Abs 11 Satz 1: „Das Bundesamt für Soziales und Behindertenwesen hat die im Rahmen der Förderabwicklung und im Zuge der Kostenabrechnung verarbeiteten personenbezogenen Daten unverzüglich zu löschen, wenn sie zur Erfüllung der gesetzlichen Aufgaben nicht mehr erforderlich sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 20: 1, § 21: 1, § 21a: 0, § 21b: 0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 20, OGH **RW0000600** (`ECLI:AT:OLG0009:2003:RW0000600`, 7Rs108/03h; 2003-09-12): »Das Ruhen gemäß § 20 Abs. 1 letzter Satz ASGG ist - mangels gegenteiliger gesetzlicher Anordnung - gemäß §§ 24 BPGG, 367 Abs. 2 ASVG bescheidmäßig auszusprechen, sodass die Erlassung eines Bescheides über ein Ruhen gemäß § 20 Abs. 1 letzter Satz BPGG immer die vorhergehende Erlassung eines Bescheides über die Umwandlung des Pflegegeldes in Sachleistungen voraussetzt. Hier: Unter Sachwalterschaft stehende Pflegebezieher, der unbekannten Aufenthaltes ist.« Einordnung: Verfahrensfrage; das Modell sagt nur, wann der Anspruch nach dem Wortlaut ruht (`ruhtWegenWeigerung`), nicht, wie das Ruhen auszusprechen ist.

Nicht übernommen: RS0106380 (zu § 21, betrifft nach dem Wortlaut des Rechtssatzes eine Richtlinie des Hauptverbandes zur augenärztlichen Begutachtung, keine Regel des § 21).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

## Befunde

* **Sachleistung nur, wenn Zweck verfehlt und Deckung möglich (`sachleistungZulaessig_beispiele`):** Beide Voraussetzungen sind Wertungen; ein feststehendes „nein“ einer von beiden macht die Sachleistung unzulässig, auch wenn die andere offen ist. Die Umstellung zurück auf Geld ist genau dann stattzugeben, wenn die Voraussetzungen nicht mehr gegeben sind (`geldleistungStattzugeben_beispiele`).
* **Zu Unrecht gewährte Sachleistungen werden nicht ersetzt (`nachzuzahlen_ohne_abzug`):** Das einbehaltene Pflegegeld ist nachzuzahlen, der Wert der Sachleistung ist ohne Bedeutung.
* **Nach einem Jahr, aber nicht am Jahrestag (`antragAufGeldleistungMoeglich_grenze`):** Der Antrag auf Rückkehr zur Geldleistung ist erst nach Ablauf eines Jahres ab Zuerkennung möglich; am Jahrestag selbst noch nicht.
* **§ 21a:** Die Stufe 3 genügt für alle, die Stufe 1 nur bei demenzieller Erkrankung oder bei Minderjährigen, und bei den Kursen genügt die Stufe 1 (`zuwendung21a_beispiele`).
* **§ 21b:** Ohne Bedarfsfeststellung, ohne Stufe 3 oder ohne Qualifikation der Betreuungskraft liegen die Voraussetzungen nicht vor; die Qualifikation ist erst ab 1. Jänner 2009 erforderlich (`qualifikationErforderlich_stichtag`).

**Annahmen:**

* Die Zuwendungen sind Kann-Leistungen nach Maßgabe der zur Verfügung stehenden Mittel; `.ja` bedeutet, dass die Voraussetzungen vorliegen, nicht, dass eine Zuwendung zusteht. Das Vorhandensein der Mittel ist eine Wertung (offen).
* Soziale Härte (§ 21a), Verhinderung aus wichtigem Grund (§ 21a), angemessene Beteiligung anderer Gebietskörperschaften (§ 21b) und die Möglichkeit, den Pflegebedarf durch Sachleistungen abzudecken (§ 20), sind Wertungen mit der Voreinstellung offen.
* Die Stufe nach einem Landespflegegeldgesetz (§ 21b Abs 2 Z 3) wird als gleichwertige Stufennummer vom Aufrufer geliefert; die Landesgesetze sind nicht Teil des Modells.

## Nicht modelliert

* @nicht-modelliert p20/abs1/satz2: Gleichwertigkeit von Sachleistung und einbehaltenem Geld; sie ist Bemessungsgrundsatz ohne Zahl im Gesetz.
* @nicht-modelliert p20/abs4: Gebot, bei der vergleichenden Beurteilung auf die nach Art der Behinderung unterschiedlichen Bedürfnisse Rücksicht zu nehmen; Abwägungsgebot ohne Rechenregel (es fließt in die Wertung `moeglichkeitSachleistung` ein).
* @nicht-modelliert p21/abs1: Befreiung des Pflegegeldes von der Einkommensteuer; die Steuer ist nicht Teil des BPGG-Modells (Befreiung ohne Rechenregel im BPGG).
* @nicht-modelliert p21/abs2: Befreiung von Stempelgebühren und Verwaltungsabgaben für Amtshandlungen, Eingaben und Vollmachten, auch vor den Verwaltungsgerichten der Länder; Gebührenbefreiung ohne Rechenregel.
* @nicht-modelliert p21/abs3: Kostentragung des Bundes (oder Unfallversicherungsträgers) für die Zustellgebühren im Inland; Kostenregel ohne Rechenregel.
* @nicht-modelliert p21a/abs2: Ort der Antragstellung (Sozialministeriumservice) samt Unterlagen; Verfahrensvorschrift ohne prüfbare Voraussetzung für den Anspruch.
* @nicht-modelliert p21a/abs3: Richtlinien über Höhe und besonders berücksichtigungswürdige Umstände samt Anhörung des Bundesbehindertenbeirats und Auflage zur Einsichtnahme; die Höhe steht in den Richtlinien, nicht im Gesetz.
* @nicht-modelliert p21a/abs4: Verweis auf § 24 (nicht anwendbar) und §§ 25, 26 (sinngemäß) des Bundesbehindertengesetzes; die Vorschriften gehören einem anderen Gesetz.
* @nicht-modelliert p21a/abs5: Ermächtigung des Bundesamts für Soziales und Behindertenwesen zur Verarbeitung personenbezogener Daten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21a/abs6: Aufzählung der zu verarbeitenden Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21a/abs7: Ermächtigung zur Abfrage der Datenarten aus der Anwendung Pflegegeldinformation (PFIF); Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs3: Möglichkeit, Zuwendungen aus verwaltungsökonomischen Gründen an Gebietskörperschaften, Körperschaften öffentlichen Rechts oder Sozialversicherungsträger auszuzahlen; Verwaltungsvereinbarung ohne Rechenregel.
* @nicht-modelliert p21b/abs4: Richtlinien über Höhe, berücksichtigungswürdige Umstände, Abwicklung und Qualitätssicherung samt Anhörung und Auflage; die Höhe steht in den Richtlinien, nicht im Gesetz.
* @nicht-modelliert p21b/abs5: Verweis auf das Bundesbehindertengesetz (§ 24 nicht anwendbar, §§ 25 und 26 sinngemäß); die Vorschriften gehören einem anderen Gesetz.
* @nicht-modelliert p21b/abs6: Ermächtigung zur Verarbeitung personenbezogener Daten für die Förderabwicklung; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs7: Aufzählung der Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs7a: Übermittlungspflicht des Dachverbands an das Bundesamt für Soziales und Behindertenwesen; Datenübermittlung ohne Rechenregel.
* @nicht-modelliert p21b/abs8: Ermächtigung zur Abfrage von Daten der Personenbetreuungskräfte; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs9: Ermächtigung zur Datenübermittlung an Länder, den Fonds Soziales Wien und die Pensionsversicherungsanstalt; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs9a: Übermittlung an Länder zur Bedarfsplanung samt Sicherheitsmaßnahmen und Löschung binnen eines Jahres; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs10: Zugriffsberechtigung auf die verarbeiteten Daten; Organisations- und Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21b/abs11: Löschungspflicht, wenn die Daten für die gesetzlichen Aufgaben nicht mehr erforderlich sind; Datenschutzvorschrift ohne Rechenregel.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 65 Mutanten, 64 gültig, 60 getötet, 4 überlebt, 1 ungültig.

* **Überlebende:** Vier Überlebende, alle gleichwertig: vertauschte Argumente von `Wertung.und` in `sachleistungZulaessig`, `geldleistungStattzugeben`, `zuwendung21a` und `zuwendung21b` (kommutativ).
* **Sätze ohne brechenden Mutanten:** `nachzahlung_beispiel` und `nachzuzahlen_ohne_abzug`: `nachzuzahlen` ist eine Feldprojektion, das Werkzeug findet keinen gültigen Mutanten. Von Hand geprüft: `einbehaltenesPflegegeld - wertSachleistungen` bricht beide Sätze.
* **Definitionen ohne gültigen Mutanten:** `nachzuzahlen` (siehe oben). `geldleistungStattzugeben` gilt als Definition ohne Killer, weil nur das gleichwertige Vertauschen gültig war; von Hand geprüft: Weglassen der Negation bricht `geldleistungStattzugeben_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21, 21a, 21b BPGG | `sachleistungZulaessig_beispiele`, `ruhtWegenWeigerung_beispiele`, `nachzahlung_beispiel`, `nachzuzahlen_ohne_abzug`

namespace AustrianLawLean.BPGG.SachleistungenZuwendungen

open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Sachleistungen statt Geld (§ 20) -/

/-- **§ 20 Abs 1 Satz 1:** Sachleistungen treten an die Stelle des Pflegegeldes, wenn der durch das Pflegegeld angestrebte Zweck nicht erreicht wird und die Möglichkeit
besteht, den Pflegebedarf durch Sachleistungen abzudecken. Beides sind Wertungen; ein feststehendes „nein“ schlägt ein offenes anderes Merkmal.
@key p20/abs1/satz1 -/
def sachleistungZulaessig (zweckNichtErreicht moeglichkeitSachleistung : Wertung) : Wertung :=
  Wertung.und zweckNichtErreicht moeglichkeitSachleistung

/-- **§ 20 Abs 1 Satz 3:** Wird die Annahme der Sachleistungen ohne triftigen Grund verweigert, ruht der entsprechende Anspruch auf Pflegegeld für die Dauer der Weigerung.
Wer annimmt, bei dem ruht nichts („nein“); sonst entscheidet, ob ein triftiger Grund fehlt (Wertung).
@key p20/abs1/satz3 -/
def ruhtWegenWeigerung (angenommen : Bool) (triftigerGrund : Wertung) : Wertung :=
  if angenommen = true then .nein else Wertung.nicht triftigerGrund

/-- Die Tatsachen zu zu Unrecht gewährten Sachleistungen. -/
structure ZuUnrechtSachleistung where
  /-- Einbehaltenes Pflegegeld in Cent (wird nachgezahlt). -/
  einbehaltenesPflegegeld : Nat
  /-- Wert der zu Unrecht gewährten Sachleistungen in Cent (ohne Bedeutung für den Rückersatz). -/
  wertSachleistungen : Nat
  deriving DecidableEq, Repr

/-- **§ 20 Abs 2:** Wurden Sachleistungen zu Unrecht gewährt, findet kein Rückersatz statt und das einbehaltene Pflegegeld ist nachzuzahlen. Nachzuzahlen ist das
einbehaltene Pflegegeld in Cent, ohne Abzug des Werts der Sachleistungen (der Wert fließt nicht ein: das Verbot des Rückersatzes ist damit die Eigenschaft, dass kein Betrag
gegengerechnet wird, siehe `nachzuzahlen_ohne_abzug`).
@key p20/abs2 -/
def nachzuzahlen (z : ZuUnrechtSachleistung) : Nat := z.einbehaltenesPflegegeld

/-- **§ 20 Abs 3:** Ein Antrag auf Geldleistung an Stelle der Sachleistungen ist erst nach Ablauf eines Jahres ab Zuerkennung möglich: frühestens am Tag nach dem Jahrestag.
@key p20/abs3 -/
def antragAufGeldleistungMoeglich (zuerkennung antrag : Datum) : Bool :=
  Datum.lt (Datum.plusJahre zuerkennung 1) antrag

/-- **§ 20 Abs 3 zweiter Halbsatz:** Dem Antrag ist stattzugeben, wenn die Voraussetzungen des Abs 1 nicht mehr gegeben sind (Kleene-„nicht“ der Voraussetzung).
@key p20/abs3 -/
def geldleistungStattzugeben (zweckNichtErreicht moeglichkeitSachleistung : Wertung) : Wertung :=
  Wertung.nicht (sachleistungZulaessig zweckNichtErreicht moeglichkeitSachleistung)

/-- **§ 20 Abs 5:** Das Pflegegeld wird an den Erbringer der Sachleistungen insoweit ausgezahlt, als dieser Leistungen bereitstellt: höchstens der Wert der bereitgestellten
Leistungen, höchstens das einbehaltene Pflegegeld (Cent).
@key p20/abs5 -/
def anErbringerAuszuzahlen (einbehalten bereitgestellterWert : Nat) : Nat := min einbehalten bereitgestellterWert

/-! ## Zuwendungen aus dem Unterstützungsfonds (§§ 21a, 21b) -/

/-- Die Tatsachen zu § 21a. -/
structure Pflegesituation where
  /-- Pflegegeldstufe der gepflegten Person. -/
  stufe : Stufe
  /-- Ist die gepflegte Person nachweislich demenziell erkrankt? -/
  demenziell : Bool
  /-- Ist die gepflegte Person minderjährig? -/
  minderjaehrig : Bool
  /-- Ist der Zuwendungswerber naher Angehöriger? -/
  naherAngehoeriger : Bool
  /-- Pflegt er seit mindestens einem Jahr überwiegend? -/
  pflegtSeitEinemJahrUeberwiegend : Bool
  /-- Nimmt er an einem oder mehreren Kursen zur Wissensvermittlung im Bereich Pflege und Betreuung teil? -/
  kursTeilnahme : Bool
  /-- Ist er an der Pflege wegen Krankheit, Urlaub oder aus sonstigen wichtigen Gründen verhindert? (Wertung.) -/
  verhindert : Wertung := .offen
  /-- Liegt eine soziale Härte vor? (Wertung.) -/
  sozialeHaerte : Wertung := .offen
  /-- Stehen Mittel zur Verfügung? (Wertung.) -/
  mittelVorhanden : Wertung := .offen
  deriving DecidableEq, Repr

/-- Reicht die Stufe für die Zuwendung bei Ersatzpflege: mindestens Stufe 3 (lit a), bei demenzieller Erkrankung oder bei einer minderjährigen Person mindestens
Stufe 1 (lit b und c).
@key p21a/abs1/z1
@key p21a/abs1/z1/lita
@key p21a/abs1/z1/litb
@key p21a/abs1/z1/litc -/
def stufeFuerErsatzpflege (p : Pflegesituation) : Bool :=
  decide (3 ≤ p.stufe.nr) || ((p.demenziell || p.minderjaehrig) && decide (1 ≤ p.stufe.nr))

/-- **§ 21a Abs 1:** Eine Zuwendung kommt in Betracht für einen nahen Angehörigen, der seit mindestens einem Jahr überwiegend pflegt und verhindert ist (Z 1, bei
ausreichender Stufe), oder der an Pflegekursen für eine pflegebedürftige Person mindestens der Stufe 1 teilnimmt (Z 2), bei sozialer Härte und nach Maßgabe der Mittel.
@key p21a/abs1/satz1
@key p21a/abs1/z1/satz1
@key p21a/abs1/s1
@key p21a/abs1/z2 -/
def zuwendung21a (p : Pflegesituation) : Wertung :=
  if p.naherAngehoeriger = false then .nein
  else
    let z1 := Wertung.und (Wertung.ofBool (stufeFuerErsatzpflege p && p.pflegtSeitEinemJahrUeberwiegend)) p.verhindert
    let z2 := Wertung.ofBool (decide (1 ≤ p.stufe.nr) && p.kursTeilnahme)
    Wertung.und (Wertung.oder z1 z2) (Wertung.und p.sozialeHaerte p.mittelVorhanden)

/-- Die Tatsachen zu § 21b. -/
structure Betreuung24 where
  /-- Betreuung nach § 1 Abs 1 HBeG (Z 1). -/
  betreuungNachHbeg : Bool
  /-- Bedarf einer bis zu 24-Stunden-Betreuung festgestellt (Z 2). -/
  bedarfFestgestellt : Bool
  /-- Stufennummer des Pflegegeldes nach dem BPGG oder einem Landespflegegeldgesetz (Z 3); 0 ohne Anspruch. -/
  stufeNr : Nat
  /-- Z 4: angemessene Beteiligung anderer Gebietskörperschaften an den Kosten (Wertung). -/
  beteiligungGebietskoerperschaften : Wertung := .offen
  /-- Z 5 lit a: theoretische Ausbildung der Betreuungskraft, die im Wesentlichen der eines Heimhelfers entspricht. -/
  ausbildungHeimhelfer : Bool
  /-- Z 5 lit b: Die Betreuungskraft betreut seit mindestens sechs Monaten nach den Erfordernissen einer sachgerechten Betreuung. -/
  sechsMonateBetreuung : Bool
  /-- Z 5 lit c: Befugnis nach §§ 3b oder 15 Abs 6 GuKG oder § 50b ÄrzteG. -/
  befugnisGukgOderAerzteg : Bool
  /-- Stehen Mittel zur Verfügung? (Wertung.) -/
  mittelVorhanden : Wertung := .offen
  /-- Sieht die Behörde von der Voraussetzung der Z 4 ab (Z 5 Schlussteil Satz 2, „kann“)? -/
  absehenVonZ4 : Bool
  /-- Das Inkrafttreten der Bestimmung für die befristete Ausnahme (Parameter; § 49 nennt es für § 21b in der Fassung BGBl. I Nr. 34/2007 mit 1. Juli 2007, ob die Ausnahme dieser
  Fassung angehört, ist nicht festgestellt). -/
  inkrafttretenAusnahme : Datum
  deriving DecidableEq, Repr

/-- **§ 21b Abs 2 Z 5 Schlussteil Satz 2:** Von der Voraussetzung der Z 4 kann auf längstens sechs Monate ab dem Inkrafttreten abgesehen werden: Das ist bis zu dem Tag vor dem Tag möglich,
der sechs Monate nach dem Inkrafttreten liegt.
@key p21b/abs2/z5/s1/satz2 -/
def absehenVonZ4Moeglich (inkrafttreten stichtag : Datum) : Bool :=
  Datum.le inkrafttreten stichtag && Datum.lt stichtag (Datum.plusMonate inkrafttreten 6)

/-- Eine der Qualifikationen der Z 5 genügt.
@key p21b/abs2/z5/lita
@key p21b/abs2/z5/litb
@key p21b/abs2/z5/litc -/
def qualifiziert (b : Betreuung24) : Bool := b.ausbildungHeimhelfer || b.sechsMonateBetreuung || b.befugnisGukgOderAerzteg

/-- **§ 21b Abs 2 Z 5 Schlussteil Satz 1:** Eine der Qualifikationen muss ab 1. Jänner 2009 erfüllt sein.
@key p21b/abs2/z5/s1/satz1 -/
def qualifikationErforderlich (stichtag : Datum) : Bool := Datum.le ⟨2009, 1, 1⟩ stichtag

/-- **§ 21b Abs 1 und 2:** Die Voraussetzungen für eine Zuwendung zur 24-Stunden-Betreuung: Z 1 bis 5 (Betreuung nach HBeG, festgestellter Bedarf, Stufe 3 oder höher, Beteiligung
anderer Gebietskörperschaften, Qualifikation ab dem Stichtag) und Mittel. Eine feststehende fehlende Tatsache schlägt offene Wertungen.
@key p21b/abs1
@key p21b/abs2/satz1
@key p21b/abs2/z1
@key p21b/abs2/z2
@key p21b/abs2/z3
@key p21b/abs2/z4 -/
def zuwendung21b (b : Betreuung24) (stichtag : Datum) : Wertung :=
  if b.betreuungNachHbeg = false || b.bedarfFestgestellt = false || decide (b.stufeNr < 3) then .nein
  else if qualifikationErforderlich stichtag = true && qualifiziert b = false then .nein
  else Wertung.und (if b.absehenVonZ4 && absehenVonZ4Moeglich b.inkrafttretenAusnahme stichtag then .ja else b.beteiligungGebietskoerperschaften) b.mittelVorhanden

/-! ## Sätze -/

/-- Zwei Wertungen, beide nötig: ein feststehendes „nein“ schlägt ein offenes anderes Merkmal. -/
theorem sachleistungZulaessig_beispiele :
    sachleistungZulaessig .ja .ja = .ja ∧ sachleistungZulaessig .nein .offen = .nein ∧ sachleistungZulaessig .offen .nein = .nein ∧
    sachleistungZulaessig .ja .offen = .offen ∧ sachleistungZulaessig .offen .ja = .offen := by
  decide

/-- Die Weigerung ohne triftigen Grund lässt den Anspruch ruhen, wer annimmt oder einen triftigen Grund hat, nicht. -/
theorem ruhtWegenWeigerung_beispiele :
    ruhtWegenWeigerung true .nein = .nein ∧ ruhtWegenWeigerung false .nein = .ja ∧ ruhtWegenWeigerung false .ja = .nein ∧
    ruhtWegenWeigerung false .offen = .offen := by
  decide

/-- Zu Unrecht gewährte Sachleistungen: Nachzahlung des einbehaltenen Pflegegeldes in voller Höhe. -/
theorem nachzahlung_beispiel :
    nachzuzahlen { einbehaltenesPflegegeld := 59260, wertSachleistungen := 40000 } = 59260 ∧
    nachzuzahlen { einbehaltenesPflegegeld := 0, wertSachleistungen := 40000 } = 0 := by
  decide

/-- Kein Rückersatz: Der Wert der Sachleistungen mindert die Nachzahlung nicht; sie ist nie kleiner als das einbehaltene Pflegegeld. -/
theorem nachzuzahlen_ohne_abzug (e w v : Nat) :
    nachzuzahlen { einbehaltenesPflegegeld := e, wertSachleistungen := w } = nachzuzahlen { einbehaltenesPflegegeld := e, wertSachleistungen := v } ∧
    e ≤ nachzuzahlen { einbehaltenesPflegegeld := e, wertSachleistungen := w } := by
  unfold nachzuzahlen
  simp

/-- Der Antrag auf Geldleistung: Zuerkennung am 15. 3. 2026; am Jahrestag (15. 3. 2027) noch nicht, am Tag danach ja; vorher nicht. -/
theorem antragAufGeldleistungMoeglich_grenze :
    antragAufGeldleistungMoeglich ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = false ∧
    antragAufGeldleistungMoeglich ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ = true ∧
    antragAufGeldleistungMoeglich ⟨2026, 3, 15⟩ ⟨2026, 12, 1⟩ = false ∧
    antragAufGeldleistungMoeglich ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ = true := by
  decide +kernel

/-- Die Geldleistung ist stattzugeben, wenn die Voraussetzungen des Abs 1 nicht mehr gegeben sind; sind sie offen, bleibt es offen. -/
theorem geldleistungStattzugeben_beispiele :
    geldleistungStattzugeben .nein .ja = .ja ∧ geldleistungStattzugeben .ja .ja = .nein ∧ geldleistungStattzugeben .offen .nein = .ja ∧
    geldleistungStattzugeben .ja .offen = .offen := by
  decide

/-- Auszahlung an den Erbringer: nur soweit er Leistungen bereitstellt, höchstens das einbehaltene Pflegegeld. -/
theorem anErbringerAuszuzahlen_beispiele :
    anErbringerAuszuzahlen 59260 30000 = 30000 ∧ anErbringerAuszuzahlen 59260 90000 = 59260 ∧ anErbringerAuszuzahlen 59260 0 = 0 := by
  decide

/-- Beispiel für § 21a: Naher Angehöriger, pflegt seit einem Jahr überwiegend, Pflegebedürftiger in Stufe 3. -/
def beispiel21a : Pflegesituation :=
  { stufe := .s3, demenziell := false, minderjaehrig := false, naherAngehoeriger := true, pflegtSeitEinemJahrUeberwiegend := true, kursTeilnahme := false,
    verhindert := .ja, sozialeHaerte := .ja, mittelVorhanden := .ja }

/-- Die Stufe für Ersatzpflege: Stufe 3 genügt allen; Stufe 1 und 2 nur bei Demenz oder Minderjährigkeit; keine Stufe nie. -/
theorem stufeFuerErsatzpflege_beispiele :
    stufeFuerErsatzpflege beispiel21a = true ∧
    stufeFuerErsatzpflege { beispiel21a with stufe := .s2 } = false ∧
    stufeFuerErsatzpflege { beispiel21a with stufe := .s1, demenziell := true } = true ∧
    stufeFuerErsatzpflege { beispiel21a with stufe := .s1, minderjaehrig := true } = true ∧
    stufeFuerErsatzpflege { beispiel21a with stufe := .keine, demenziell := true } = false ∧
    stufeFuerErsatzpflege { beispiel21a with stufe := .s7 } = true := by
  decide

/-- § 21a: Voraussetzungen erfüllt (ja), kein naher Angehöriger (nein), nicht seit einem Jahr überwiegend (nein, solange keine Kurse), Kurse bei Stufe 1 genügen
(ohne Jahr und ohne Verhinderung), ohne soziale Härte nein, offene Wertungen bleiben offen. -/
theorem zuwendung21a_beispiele :
    zuwendung21a beispiel21a = .ja ∧
    zuwendung21a { beispiel21a with naherAngehoeriger := false } = .nein ∧
    zuwendung21a { beispiel21a with pflegtSeitEinemJahrUeberwiegend := false } = .nein ∧
    zuwendung21a { beispiel21a with verhindert := .nein } = .nein ∧
    zuwendung21a { beispiel21a with verhindert := .offen } = .offen ∧
    zuwendung21a { beispiel21a with stufe := .s2 } = .nein ∧
    zuwendung21a { beispiel21a with stufe := .s1, kursTeilnahme := true, pflegtSeitEinemJahrUeberwiegend := false, verhindert := .nein } = .ja ∧
    zuwendung21a { beispiel21a with stufe := .keine, kursTeilnahme := true } = .nein ∧
    zuwendung21a { beispiel21a with sozialeHaerte := .nein } = .nein ∧
    zuwendung21a { beispiel21a with sozialeHaerte := .offen } = .offen ∧
    zuwendung21a { beispiel21a with mittelVorhanden := .nein } = .nein ∧
    zuwendung21a { beispiel21a with mittelVorhanden := .offen } = .offen := by
  decide

/-- Beispiel für § 21b: Voraussetzungen der Z 1 bis 5 erfüllt, Qualifikation durch sechsmonatige Betreuung. -/
def beispiel21b : Betreuung24 :=
  { betreuungNachHbeg := true, bedarfFestgestellt := true, stufeNr := 3, beteiligungGebietskoerperschaften := .ja, ausbildungHeimhelfer := false,
    sechsMonateBetreuung := true, befugnisGukgOderAerzteg := false, mittelVorhanden := .ja, absehenVonZ4 := false, inkrafttretenAusnahme := ⟨2008, 7, 1⟩ }

/-- Absehen von Z 4: nur ab dem Inkrafttreten und innerhalb von sechs Monaten (Inkrafttreten 1. 7. 2008: bis 31. 12. 2008); ohne Absehen oder danach bleibt die Beteiligung nötig. -/
theorem absehenVonZ4_beispiele :
    absehenVonZ4Moeglich ⟨2008, 7, 1⟩ ⟨2008, 12, 31⟩ = true ∧ absehenVonZ4Moeglich ⟨2008, 7, 1⟩ ⟨2009, 1, 1⟩ = false ∧
    absehenVonZ4Moeglich ⟨2008, 7, 1⟩ ⟨2008, 6, 30⟩ = false ∧ absehenVonZ4Moeglich ⟨2008, 7, 1⟩ ⟨2008, 7, 1⟩ = true ∧
    zuwendung21b { beispiel21b with beteiligungGebietskoerperschaften := .nein, absehenVonZ4 := true } ⟨2008, 12, 31⟩ = .ja ∧
    zuwendung21b { beispiel21b with beteiligungGebietskoerperschaften := .nein, absehenVonZ4 := true } ⟨2009, 1, 1⟩ = .nein ∧
    zuwendung21b { beispiel21b with beteiligungGebietskoerperschaften := .nein, absehenVonZ4 := false } ⟨2008, 12, 31⟩ = .nein := by
  decide

/-- Die Qualifikation ist erst ab 1. Jänner 2009 erforderlich: am 31. 12. 2008 nicht, am 1. 1. 2009 ja. -/
theorem qualifikationErforderlich_stichtag :
    qualifikationErforderlich ⟨2008, 12, 31⟩ = false ∧ qualifikationErforderlich ⟨2009, 1, 1⟩ = true ∧
    qualifikationErforderlich ⟨2026, 12, 16⟩ = true := by
  decide

/-- Die Qualifikationen der Z 5: jede einzelne genügt, keine genügt nicht. -/
theorem qualifiziert_beispiele :
    qualifiziert beispiel21b = true ∧ qualifiziert { beispiel21b with sechsMonateBetreuung := false } = false ∧
    qualifiziert { beispiel21b with sechsMonateBetreuung := false, ausbildungHeimhelfer := true } = true ∧
    qualifiziert { beispiel21b with sechsMonateBetreuung := false, befugnisGukgOderAerzteg := true } = true := by
  decide

/-- § 21b: Alle Voraussetzungen ja; ohne HBeG-Betreuung, ohne Bedarfsfeststellung oder mit Stufe 2 nein; ohne Qualifikation nein ab 2009, aber vor 2009 nicht
erforderlich; offene Wertungen bleiben offen. -/
theorem zuwendung21b_beispiele :
    zuwendung21b beispiel21b ⟨2026, 12, 16⟩ = .ja ∧
    zuwendung21b { beispiel21b with betreuungNachHbeg := false } ⟨2026, 12, 16⟩ = .nein ∧
    zuwendung21b { beispiel21b with bedarfFestgestellt := false } ⟨2026, 12, 16⟩ = .nein ∧
    zuwendung21b { beispiel21b with stufeNr := 2 } ⟨2026, 12, 16⟩ = .nein ∧
    zuwendung21b { beispiel21b with stufeNr := 7 } ⟨2026, 12, 16⟩ = .ja ∧
    zuwendung21b { beispiel21b with sechsMonateBetreuung := false } ⟨2026, 12, 16⟩ = .nein ∧
    zuwendung21b { beispiel21b with sechsMonateBetreuung := false } ⟨2008, 12, 31⟩ = .ja ∧
    zuwendung21b { beispiel21b with beteiligungGebietskoerperschaften := .nein } ⟨2026, 12, 16⟩ = .nein ∧
    zuwendung21b { beispiel21b with beteiligungGebietskoerperschaften := .offen } ⟨2026, 12, 16⟩ = .offen ∧
    zuwendung21b { beispiel21b with mittelVorhanden := .nein } ⟨2026, 12, 16⟩ = .nein ∧
    zuwendung21b { beispiel21b with mittelVorhanden := .offen } ⟨2026, 12, 16⟩ = .offen ∧
    zuwendung21b { beispiel21b with betreuungNachHbeg := false, mittelVorhanden := .offen } ⟨2026, 12, 16⟩ = .nein := by
  decide

end AustrianLawLean.BPGG.SachleistungenZuwendungen
