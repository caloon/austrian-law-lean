import AustrianLawLean.BPGG.InkrafttretenBPGG
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Reisekosten, Datenverarbeitung, Mitwirkung und Qualitätssicherung (§§ 30 bis 33b BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 30 (`NOR12107025`), § 31 (`NOR12107026`), § 32 (`NOR40277596`), § 33 (`NOR40277597`), § 33a (`NOR40277598`), § 33b (`NOR40205192`).

Das Modul erfasst die Verfahrensbestimmungen des 6. und 6a. Abschnitts: Ersatz der Reisekosten zur ärztlichen Untersuchung (§ 30), die Verweisung für Sachverständige (§ 31), die Ermächtigung zur Verarbeitung personenbezogener Daten (§ 32), die Pflichten zur Übermittlung und Mitwirkung (§ 33), die Qualitätssicherung durch Hausbesuche und Unterstützungsgespräche (§ 33a) und Information und Kontrolle der Pflegegeldverwendung (§ 33b). Die Normen bestehen großteils aus Pflichten, Befugnissen und Datenkatalogen. Modelliert werden die Voraussetzungen, unter denen sie greifen (nach der Wortwahl der Norm: ‚sind verpflichtet‘ als `angeordnet`, ‚kann‘ und ‚ist ermächtigt‘ als `eingeraeumt`), die Zuständigkeitsziffern des § 22, die Fristen (Löschfrist 15 Jahre, Dauer der Weigerung) und die Zahl und Reihenfolge der Datenarten als Listen mit Kurzbezeichnungen.

Die Bausteine kommen aus `AustrianLawLean.BPGG.Uebergang1993BPGG` (`Anordnung`, `ausWertung`). Die Zeitpunkte, ab denen die Novelle BGBl. I Nr. 32/2026 gilt (Z 17 und Z 18 in § 33 Abs 2), stehen in `AustrianLawLean.BPGG.InkrafttretenBPGG`; hier ist das ein Parameter. Verfahrensfristen nach § 24 BPGG (Verweis für die Sozialversicherungsträger auf das ASVG) kommen nicht vor.

Zitate:
* **§ 30 BPGG:**
  * § 30: „Reisekosten, die dem Anspruchsberechtigten oder Anspruchswerber für sich und eine notwendige Begleitperson auf Grund einer schriftlichen Aufforderung zum Erscheinen zu einer ärztlichen Untersuchung zur Durchführung dieses Bundesgesetzes entstehen, sind nach den beim jeweiligen Entscheidungsträger in Vollziehung der im § 3 genannten Normen anzuwendenden Bestimmungen zu ersetzen; subsidiär gilt § 37 PG 1965.“
* **§ 31 BPGG:**
  * § 31: „Bezüglich der Bestellung, Enthebung und Honorierung der freien ärztlichen Sachverständigen gelten die beim jeweiligen Entscheidungsträger in Vollziehung der im § 3 genannten Normen anzuwendenden Bestimmungen.“
* **§ 32 BPGG:**
  * § 32: „Die Entscheidungsträger und Gerichte sind ermächtigt, die auf Grund der in den §§ 3 und 3a genannten Normen verarbeiteten personenbezogenen Daten von Anspruchsberechtigten oder Anspruchswerbern nach diesem Bundesgesetz betreffend Generalien, Versicherungsnummer, Art und Einschätzung der Gesundheitsschädigung, das sind personenbezogene Daten aus ärztlichen Befunden und Sachverständigengutachten, sowie Art und Höhe von pflegebezogenen Geldleistungen zur Feststellung der Gebührlichkeit und Höhe des Pflegegeldes zu verarbeiten.“
* **§ 33 BPGG:**
  * § 33 Abs 1: „Die Entscheidungsträger und die übrigen Träger der Sozialversicherung, die Bezirksverwaltungsbehörden und Ämter der Landesregierungen sind verpflichtet, auf Verlangen einander sowie den Gerichten die zur Feststellung der Gebührlichkeit und Höhe des Pflegegeldes erforderlichen personenbezogenen Daten betreffend Generalien der Anspruchsberechtigten oder Anspruchswerber, Versicherungsnummer, Zugehörigkeit zum anspruchsberechtigten Personenkreis (§§ 3 und 3a), Art und Einschätzung der Gesundheitsschädigung, das sind personenbezogene Daten aus ärztlichen Befunden und Sachverständigengutachten, sowie Art und Höhe von pflegebezogenen Geldleistungen zu übermitteln.“
  * § 33 Abs 2 Satz 1: „Die Entscheidungsträger (§ 22) sind verpflichtet, dem Dachverband der Sozialversicherungsträger auf Verlangen folgende personenbezogene Daten zur automationsunterstützten Besorgung der Statistik der Pflegevorsorge im Einzelfall zu übermitteln:“
  * § 33 Abs 2 Z 1: „Versicherungsnummer der Bezieher von Pflegegeld und Ordnungsbegriff des Entscheidungsträgers“
  * § 33 Abs 2 Z 2: „Geschlecht der Bezieher von Pflegegeld“
  * § 33 Abs 2 Z 3: „Postleitzahl und Bundesland des Wohnsitzes der Pflegegeldbezieher“
  * § 33 Abs 2 Z 4: „Art der Grundleistung, zu der das Pflegegeld gewährt wird“
  * § 33 Abs 2 Z 5: „Stufe des Pflegegeldes“
  * § 33 Abs 2 Z 6: „Art der Behinderung“
  * § 33 Abs 2 Z 7: „Art und Höhe der anrechenbaren Geldleistung gemäß § 7“
  * § 33 Abs 2 Z 8: „Ruhen des Pflegegeldes und Ruhensgrund gemäß § 12“
  * § 33 Abs 2 Z 9: „Übergang, Übergangsgrund und Höhe der übergehenden Leistung gemäß § 13“
  * § 33 Abs 2 Z 10: „Höhe des Betrages, mit dem das Pflegegeld gemäß § 20 durch Sachleistungen ersetzt wurde“
  * § 33 Abs 2 Z 11: „Höhe und Grund der Ausgleichszahlungen gemäß § 44“
  * § 33 Abs 2 Z 12: „Höhe der Leistungen bei Auslandsaufenthalt gemäß § 46 bzw. § 500 ASVG und Aufenthaltsstaat“
  * § 33 Abs 2 Z 13: „Auszahlungsbetrag der Pflegegelder“
  * § 33 Abs 2 Z 14: „Datum und Art der Anträge“
  * § 33 Abs 2 Z 15: „Datum und Art der Erledigungen“
  * § 33 Abs 2 Z 16: „Betreuungs- und Hilfsmaßnahmen sowie das Gesamtausmaß des festgestellten Pflegebedarfes“
  * § 33 Abs 2 Z 17: „Höhe des Betrages, der gemäß § 18 Abs. 2 an den Empfänger des Kostenersatzes ausbezahlt wird“
  * § 33 Abs 2 Z 18: „ICD 10 Code.“
  * § 33 Abs 3 Satz 1: „Die Bezirksverwaltungsbehörden, die Ämter der Landesregierungen, die Sozialhilfeverbände, der Fonds Soziales Wien, die Gemeinden, die Abgabenbehörden des Bundes, die öffentlichen und privaten Krankenanstalten, die Krankenfürsorgeanstalten, die privaten stationären Betreuungs- und Pflegeeinrichtungen sowie die gesetzlichen beruflichen Vertretungen der Rechtsanwälte sind verpflichtet, auf begründetes Ersuchen der Entscheidungsträger oder der Gerichte im Ermittlungsverfahren zur Durchführung dieses Bundesgesetzes mitzuwirken, wenn dies im Interesse der Einfachheit, Zweckmäßigkeit und Kostenersparnis gelegen ist.“
  * § 33 Abs 3 Satz 2: „Die Mitwirkungspflicht umfasst auch die Übermittlung von personenbezogenen Daten im Sinne des Abs. 1.“
  * § 33 Abs 4: „Ist in Angelegenheiten nach diesem Bundesgesetz der in § 22 Abs. 1 Z 3 genannte Entscheidungsträger zuständig, so hat die Bundesrechenzentrum GmbH als Auftragsverarbeiter gemäß Art. 4 Z 8 der Datenschutz-Grundverordnung an der Berechnung und Zahlbarstellung des Pflegegeldes sowie an der Durchführung von Verfahren nach diesem Bundesgesetz mitzuwirken.“
  * § 33 Abs 5: „Die Ämter der Landesregierungen, der Landesschulrat für Oberösterreich, die Österreichische Post AG, die Telekom Austria AG und die Österreichische Postbus AG sind verpflichtet, der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau als Entscheidungsträger gemäß § 22 Abs. 1 Z 3 sowie der Pensionsversicherungsanstalt als Entscheidungsträger gemäß § 22 Abs. 1 Z 5 sämtliche für die Übernahme der Pflegegeldfälle auf Grund des Bundesgesetzes BGBl. I Nr. 58/2011 erforderlichen personenbezogenen Daten in elektronisch verwertbarer Form zeitgerecht zu überlassen.“
  * § 33 Abs 6 Satz 1: „Der Dachverband der Sozialversicherungsträger hat zur Feststellung der Voraussetzungen oder der Höhe einer pflegebezogenen Leistung der Sozialhilfe oder der Bedarfsorientierten Mindestsicherung sowie für das damit im Zusammenhang stehende Kostenerstattungs- und Rückersatzverfahren den Ländern auf Anfrage folgende hiefür erforderliche personenbezogene Daten elektronisch durch eine Abfragemöglichkeit bei der Bundespflegegeld-Datenbank zur Verfügung zu stellen:“
  * § 33 Abs 6 Z 1: „Pflegegeldstufe, Anweisungsbetrag der Leistung und Anweisungsmonat,“
  * § 33 Abs 6 Z 2: „Beginn der Leistung,“
  * § 33 Abs 6 Z 3: „Datum und Grund der Einstellung des Leistungsbezuges.“
  * § 33 Abs 6 Schlussteil: „Die beim Dachverband der Sozialversicherungsträger dafür anfallenden Kosten sind von den Ländern zu ersetzen.“
  * § 33 Abs 6a Satz 1: „Der Dachverband der Sozialversicherungsträger ist ermächtigt einmal jährlich, folgende personenbezogene Daten der pflegebedürftigen Person in pseudonymisierter Form unter Verwendung des bPKGH aus der Anwendung Pflegegeldinformation – PFIF an die Gesundheit Österreich GmbH zum Zweck der Planung, Qualitätssicherung und Qualitätsberichtserstattung im österreichischen Gesundheits- und Sozialwesen zur Erfüllung der Aufgaben der Gesellschaft gemäß § 4 des Bundesgesetzes über die Gesundheit Österreich GmbH, BGBl. I Nr. 132/2006, sowie an die Bundesministerin für Arbeit, Soziales, Gesundheit, Pflege und Konsumentenschutz für Zwecke der Statistik als Grundlage zur Planung und Steuerung des österreichischen Gesundheitswesens, zur Qualitätssicherung für wissenschaftliche Zwecke sowie zur Umsetzung von Public-Health-Maßnahmen elektronisch zu übermitteln:“
  * § 33 Abs 6a Z 1: „Pflegegeldstufe,“
  * § 33 Abs 6a Z 2: „Anzahl der Ruhenstage pro Monat sowie der Grund für das Ruhen (§ 12 BPGG),“
  * § 33 Abs 6a Z 3: „Erschwerniszuschlag,“
  * § 33 Abs 6a Z 4: „Geburtsjahr,“
  * § 33 Abs 6a Z 5: „Geschlecht,“
  * § 33 Abs 6a Z 6: „Bundesland,“
  * § 33 Abs 6a Z 7: „Übergang des Pflegegeldanspruchs nach § 13 BPGG sowie der Grund für den Übergang nach § 13 BPGG,“
  * § 33 Abs 6a Z 8: „Information, dass die Person verstorben ist,“
  * § 33 Abs 6a Z 9: „ICD 10 Code.“
  * § 33 Abs 6a Schlussteil Satz 1: „Die Herstellung eines Personenbezugs bei der Verarbeitung der in diesem Absatz genannten Daten ist untersagt, soweit es nicht für die Erfüllung der vorgesehenen Aufgaben erforderlich ist.“
  * § 33 Abs 6a Schlussteil Satz 2: „Die übermittelten personenbezogenen Daten sind von Gesundheit Österreich GmbH und der Bundesministerin für Arbeit, Soziales, Gesundheit, Pflege und Konsumentenschutz zu löschen, sobald sie für die in diesem Absatz festgelegten Zwecke nicht mehr erforderlich sind, jedoch spätesten nach 15 Jahren.“
  * § 33 Abs 7 Satz 1: „Die Sozialversicherungsanstalt der Selbständigen ist ermächtigt, personenbezogene Daten gemäß § 33a Abs. 3a BPGG zum Zweck der Vermeidung einer Unterversorgung der pflegebedürftigen Person an die Entscheidungsträger zu übermitteln.“
* **§ 33a BPGG:**
  * § 33a Abs 1 Satz 1: „Die Entscheidungsträger (§ 22) können Maßnahmen zur Qualitätssicherung durchführen.“
  * § 33a Abs 1 Satz 2: „Insbesondere können sie in Form von Hausbesuchen überprüfen, ob eine den Bedürfnissen der pflegebedürftigen Person entsprechende Pflege gegeben ist und erforderlichenfalls durch Information und Beratung zu deren Verbesserung beitragen.“
  * § 33a Abs 1 Satz 3: „Dabei sollen nach Möglichkeit auch die an der konkreten Pflegesituation beteiligten Personen einbezogen werden.“
  * § 33a Abs 1 Satz 4: „Solche Hausbesuche können auch auf Wunsch der pflegebedürftigen Person oder der Angehörigen durchgeführt werden.“
  * § 33a Abs 2: „Die Entscheidungsträger (§ 22) können pflegenden Angehörigen, die im Rahmen eines Hausbesuches gemäß Abs. 1 psychische Belastungen angegeben haben, als Beitrag zur Prävention und als weitere qualitätssichernde Maßnahme Unterstützungsgespräche anbieten.“
  * § 33a Abs 3 Satz 1: „Die Sozialversicherungsanstalt der Selbständigen ist ermächtigt, die für die Durchführung der Unterstützungsgespräche nach Abs. 2 notwendigen, personenbezogenen Daten zu verarbeiten.“
  * § 33a Abs 3 Satz 2: „Folgende Datenarten werden dabei verarbeitet:“
  * § 33a Abs 3 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 33a Abs 3 Z 1 lit a: „Sozialversicherungsnummer,“
  * § 33a Abs 3 Z 1 lit b: „Pflegegeldstufe,“
  * § 33a Abs 3 Z 1 lit c: „Geburtsdatum,“
  * § 33a Abs 3 Z 1 lit d: „Geschlecht,“
  * § 33a Abs 3 Z 1 lit e: „Dauer der Pflege durch den Angehörigen,“
  * § 33a Abs 3 Z 1 lit f: „Dauer des Pflegegeldbezugs;“
  * § 33a Abs 3 Z 2 Satz 1: „personenbezogene Daten der Person, mit der das Unterstützungsgespräch geführt wird:“
  * § 33a Abs 3 Z 2 lit a: „Name,“
  * § 33a Abs 3 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 33a Abs 3 Z 2 lit c: „Geburtsdatum,“
  * § 33a Abs 3 Z 2 lit d: „Geschlecht,“
  * § 33a Abs 3 Z 2 lit e: „Adresse (Bundesland),“
  * § 33a Abs 3 Z 2 lit f: „Datum und Ort des Gesprächs,“
  * § 33a Abs 3 Z 2 lit g: „angegebene psychische Belastungen,“
  * § 33a Abs 3 Z 2 lit h: „Objektressourcen,“
  * § 33a Abs 3 Z 2 lit i: „Lebensbedingungen und Umstände,“
  * § 33a Abs 3 Z 2 lit j: „persönliche Ressourcen,“
  * § 33a Abs 3 Z 2 lit k: „Energieressourcen,“
  * § 33a Abs 3 Z 2 lit l: „Ziele zur Entlastung der Situation,“
  * § 33a Abs 3 Z 2 lit m: „Empfehlungen durch Berater.“
  * § 33a Abs 3a Satz 1: „Die Sozialversicherungsanstalt der Selbständigen ist als Verantwortliche im Sinne des Art. 4 Abs. 7 DSGVO ermächtigt, die für die Durchführung der Hausbesuche bei pflegebedürftigen Personen nach Abs. 1 notwendigen personenbezogenen Daten zu verarbeiten.“
  * § 33a Abs 3a Satz 2: „Folgende Datenarten dürfen dabei verarbeitet werden:“
  * § 33a Abs 3a Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 33a Abs 3a Z 1 lit a: „Name,“
  * § 33a Abs 3a Z 1 lit b: „Sozialversicherungsnummer,“
  * § 33a Abs 3a Z 1 lit c: „Pflegegeldstufe,“
  * § 33a Abs 3a Z 1 lit d: „Alter,“
  * § 33a Abs 3a Z 1 lit e: „Geschlecht,“
  * § 33a Abs 3a Z 1 lit f: „Adresse und Telefonnummer,“
  * § 33a Abs 3a Z 1 lit g: „Informationen zur Inanspruchnahme von Pflege-, Betreuungs- und Therapieleistungen,“
  * § 33a Abs 3a Z 1 lit h: „kognitiver Status sowie Mobilitätsstatus,“
  * § 33a Abs 3a Z 1 lit i: „Informationen zur Körperpflege,“
  * § 33a Abs 3a Z 1 lit j: „Medizinisch-pflegerische Versorgung,“
  * § 33a Abs 3a Z 1 lit k: „Informationen zu Ernährung und Flüssigkeitszufuhr,“
  * § 33a Abs 3a Z 1 lit l: „Informationen zu Aktivitäten/Beschäftigung/Sozialleben,“
  * § 33a Abs 3a Z 1 lit m: „Wohnsituation inklusive Namen der Personen, die mit der pflegebedürftigen Person im selben Haushalt leben.“
  * § 33a Abs 3a Z 2 Satz 1: „personenbezogene Daten der Hauptbetreuungsperson:“
  * § 33a Abs 3a Z 2 lit a: „Name,“
  * § 33a Abs 3a Z 2 lit b: „Sozialversicherungsnummer,“
  * § 33a Abs 3a Z 2 lit c: „Alter,“
  * § 33a Abs 3a Z 2 lit d: „Geschlecht,“
  * § 33a Abs 3a Z 2 lit e: „Adresse und Telefonnummer,“
  * § 33a Abs 3a Z 2 lit f: „angegebene psychische, körperliche, zeitliche und finanzielle Belastungen,“
  * § 33a Abs 3a Z 2 lit g: „Berufstätigkeit,“
  * § 33a Abs 3a Z 2 lit h: „freiwillige Pensionsversicherung für pflegende Angehörige,“
  * § 33a Abs 3a Z 2 lit i: „Inanspruchnahme eines Hausarztes.“
  * § 33a Abs 4: „Die Sozialversicherungsanstalt der Selbständigen ist verpflichtet, die in Abs. 3 und 3a angeführten personenbezogenen Daten im Einzelfall der Anwendung Pflegegeldinformation – PFIF des Dachverbandes der Sozialversicherungsträger zur Selektionsmöglichkeit für weitere Qualitätssicherungsmaßnahmen und zur Besorgung der Statistik elektronisch zu übermitteln.“
  * § 33a Abs 5 Satz 1: „Die in Abs. 1 und 2 genannten Maßnahmen sind für die Entscheidungsträger gemäß § 22 Abs. 1 Z 1, 2 und 5 von der Sozialversicherungsanstalt der Selbständigen durchzuführen.“
  * § 33a Abs 5 Satz 2: „Ziel der in Abs. 1 normierten Maßnahme ist es auch, die regionale Betreuungs- und Versorgungssituation der pflegebedürftigen Personen zu erheben.“
  * § 33a Abs 5 Satz 3: „Ziel der in Abs. 2 normierten Maßnahme ist es auch die jeweilige Situation der pflegenden Angehörigen in der Region zu erheben.“
* **§ 33b BPGG:**
  * § 33b Abs 1: „Die Entscheidungsträger haben den Anspruchsberechtigten und seinen gesetzlichen (§ 1034 ABGB) oder bevollmächtigten Vertreter über den Zweck des Pflegegeldes (§ 1) zu informieren.“
  * § 33b Abs 2 Satz 1: „Die Entscheidungsträger sind berechtigt, die zweckgemäße Verwendung des Pflegegeldes zu kontrollieren; die im Abs. 1 genannten Personen haben die dazu erforderlichen Auskünfte zu erteilen.“
  * § 33b Abs 2 Satz 2: „Wenn Hinweise auf eine drohende Unterversorgung vorliegen, ist auch der Zutritt zu den Wohnräumen des Pflegebedürftigen zu gewähren.“
  * § 33b Abs 3: „Wenn die im Abs. 1 genannten Personen ihren Verpflichtungen gemäß Abs. 2 nicht oder nicht ausreichend nachkommen, kann das Pflegegeld für die Dauer der Weigerung gemindert, entzogen oder durch Sachleistungen ersetzt werden (§ 20).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 30, 31, 32, 33, 33a, 33b (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft. Es gibt keine Rechtssätze, die hier einzuordnen wären.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt (keine Rechtsprechung abgerufen). Eine Wortlautfrage steht unter den Annahmen (Löschfrist).

## Befunde

* **Kein ‚nein‘ aus Schweigen (`reisekosten_beispiele`, `mitwirkung_beispiele`):** Fehlt eine Voraussetzung (keine schriftliche Aufforderung, kein begründetes Ersuchen), liefert das Modell `nichtAngeordnet`: Die Norm ordnet dann nichts an, verneint aber auch nichts.
* **Begleitperson (`reisekosten_beispiele`):** Nur wenn die Aufforderung schriftlich war und die Begleitperson notwendig ist (Wertung, offen bleibt offen).
* **Zwei Datenkataloge wachsen (`statistik_praefix`):** Die 16 Datenarten des § 33 Abs 2 gelten immer, Z 17 und Z 18 kommen mit der Novelle 2026 dazu und ändern die ersten sechzehn nicht.
* **Löschfrist am 15. Jahrestag (`loeschfrist_grenzen`):** Der 1. März 2020 gibt den 1. März 2035, der 29. Februar 2020 den 28. Februar 2035 (kein 29. Februar im Zieljahr); am Tag davor besteht keine Löschpflicht, am Jahrestag und danach schon; fehlt die Erforderlichkeit, sofort.
* **Zuständigkeit der SVS nur für Z 1, 2 und 5 (`qualitaet_beispiele`):** Für Z 3 und Z 4 ordnet § 33a Abs 5 nichts an (nicht ‚verboten‘).
* **Weigerung (`folgen_beispiele`):** Die Folgen gelten für die Dauer der Weigerung einschließlich ihres ersten und letzten Tages.

## Annahmen

**Annahmen:**

* **Löschfrist (§ 33 Abs 6a):** ‚Spätestens nach 15 Jahren‘ wird als Löschpflicht ab dem Jahrestag der Übermittlung gelesen (`plusJahre`). Ob die Pflicht schon am Jahrestag oder erst am Tag danach eintritt, sagt der Wortlaut nicht; das Modell nimmt den Jahrestag.
* **‚Auf Verlangen‘ und ‚begründetes Ersuchen‘:** Ob ein Verlangen oder ein begründetes Ersuchen vorliegt, ist eine Tatsache des Aufrufers.
* **Zweckmäßigkeit (§ 33 Abs 3), Notwendigkeit der Begleitperson (§ 30), Hinweise auf Unterversorgung (§ 33b Abs 2 Satz 2), Möglichkeit der Einbeziehung (§ 33a Abs 1 Satz 3):** Wertungen des Aufrufers.
* **Datenarten:** Die Listen geben die Datenarten im Wortlaut der Ziffern oder Litera wieder (ohne Satzzeichen am Ende); jedes Element steht in der Doku-Kommentarzeile in ‚…‘ und wird dort von `tools/zitate.py` gegen den RIS-Text geprüft. Die Sätze prüfen Längen, Anfang, Ende und die Fassung je Tag; kein Satz vergleicht jede Liste elementweise ein zweites Mal.
* **Fassungsstand der Novelle BGBl. I Nr. 32/2026 (§ 49 Abs 40):** Datiert sind nur Z 17 und Z 18 des § 33 Abs 2 und Z 9 des § 33 Abs 6a (`statistikDaten`, `planungsDaten`, über `statistikZ17Z18Gelten`: Tag nach der Kundmachung; ohne Kundmachungstag `none`). Die übrigen von Abs 40 genannten Stellen (§ 32, § 33 Abs 1, 7 und 8, § 33a Abs 3a, 4 und 5) sind nicht datiert: Das Modell gibt dort immer die heutige Fassung wieder. § 33 Abs 2 gilt erst ab dem 1. Juli 2012 (§ 49 Abs 16 Z 4); davor liefert `statistikDaten` die leere Liste.
* **Löschfrist (§ 33 Abs 6a):** Keine Verfahrensfrist und keine Frist zur Vornahme einer Prozesshandlung, daher keine Verschiebung nach § 33 Abs 2 AVG; die Löschfrist ist eine materielle Frist ab der Übermittlung (`plusJahre`, ohne Fristverschiebung).
* **Ersatz ‚nach den beim Entscheidungsträger anzuwendenden Bestimmungen‘ (§ 30):** Was dort gilt, steht außerhalb des Gesetzes; das Modell wählt nur zwischen diesen Bestimmungen und dem subsidiären § 37 PG 1965.
* **Zuständigkeitsziffern:** Die Ziffern des § 22 Abs 1 bringt der Aufrufer als Zahl mit.
* **Tatsachen:** Alle Tage, Zahlen und Zuständigkeiten bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p31: Verweisnorm für Bestellung, Enthebung und Honorierung der freien ärztlichen Sachverständigen auf die beim jeweiligen Entscheidungsträger anzuwendenden Bestimmungen (§ 3); der Inhalt steht in anderen Gesetzen.
* @nicht-modelliert p33/abs7/satz2: Anmerkung der Redaktion (Abs 8 aufgehoben durch BGBl. I Nr. 32/2026); keine Norm.
* @nicht-modelliert p33a/abs5/satz2: Zielbestimmung (Erhebung der regionalen Betreuungs- und Versorgungssituation), keine Rechtsfolge.
* @nicht-modelliert p33a/abs5/satz3: Zielbestimmung (Erhebung der Situation der pflegenden Angehörigen in der Region), keine Rechtsfolge.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 152 Mutanten, 143 gültig, 143 getötet, 0 überlebt, 9 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `statistik_praefix` (allgemeiner Beweis `List.prefix_append`) und `information_beispiele` (prüft `informationspflicht`, `auskunftspflicht`, `zutrittZuGewaehren`; deren Definitionen sind Musterzuordnungen über Konstruktoren oder Aliase auf `ausWertung`, jeder Mutant ist ein Typ- oder Musterfehler). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `planungsDatenZ9` (eine Zeichenkette), `beteiligteEinbeziehen`, `informationspflicht`, `auskunftspflicht`, `zutrittZuGewaehren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30 bis 33b BPGG | `reisekosten_beispiele`, `verarbeitung_beispiele`, `mitwirkung_beispiele`, `statistik_beispiele`, `statistik_praefix`, `brz_ueberlassung_beispiele`

namespace AustrianLawLean.BPGG.MitwirkungQualitaetBPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung ausWertung)
open AustrianLawLean.BPGG.InkrafttretenBPGG (statistikZ17Z18Gelten)

/-- Eine Befugnis (‚kann‘, ‚ist ermächtigt‘): `eingeraeumt`, wenn die Norm sie ausdrücklich gibt; `nichtEingeraeumt` heißt nur, dass diese Norm sie hier nicht gibt, nicht, dass sie anderswo fehlt; `offen`, wenn eine offene Wertung entscheidet. -/
inductive Befugnis where
  /-- Die Norm räumt die Befugnis ein. -/
  | eingeraeumt
  /-- Die Norm räumt sie in diesem Fall nicht ein. -/
  | nichtEingeraeumt
  /-- Ob sie eingeräumt ist, hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-! ## § 30 bis § 32: Reisekosten, Sachverständige, Verarbeitung -/

/-- Nach welchen Bestimmungen die Reisekosten ersetzt werden. -/
inductive Massstab where
  /-- Die beim jeweiligen Entscheidungsträger anzuwendenden Bestimmungen (§ 3). -/
  | beimEntscheidungstraeger
  /-- Subsidiär § 37 PG 1965. -/
  | paragraph37PG1965
  deriving DecidableEq, Repr

/-- **§ 30, Ersatz für die untersuchte Person:** Reisekosten, die der Anspruchsberechtigte oder Anspruchswerber auf Grund einer schriftlichen Aufforderung zum Erscheinen zu einer ärztlichen Untersuchung hat,
sind zu ersetzen. Ohne schriftliche Aufforderung ordnet die Norm nichts an.
@key p30 -/
def ersatzFuerBetroffenen (schriftlicheAufforderung : Bool) : Anordnung := if schriftlicheAufforderung = true then .angeordnet else .nichtAngeordnet

/-- **§ 30, Ersatz für die Begleitperson:** Die Kosten einer notwendigen Begleitperson sind zu ersetzen, wenn die Aufforderung schriftlich war; ob die Begleitperson notwendig ist, ist eine Wertung.
@key p30 -/
def ersatzFuerBegleitperson (schriftlicheAufforderung : Bool) (begleitpersonNotwendig : Wertung) : Anordnung :=
  if schriftlicheAufforderung = true then ausWertung begleitpersonNotwendig else .nichtAngeordnet

/-- **§ 30, Maßstab:** Es gelten die beim Entscheidungsträger anzuwendenden Bestimmungen; wenn dort nichts bestimmt ist, subsidiär § 37 PG 1965.
@key p30 -/
def massstab (traegerBestimmungVorhanden : Bool) : Massstab := if traegerBestimmungVorhanden = true then .beimEntscheidungstraeger else .paragraph37PG1965

/-- **§ 32:** Entscheidungsträger und Gerichte sind ermächtigt, die nach den §§ 3 und 3a verarbeiteten Daten (Generalien, Versicherungsnummer, Art und Einschätzung der Gesundheitsschädigung, Art und Höhe pflegebezogener
Geldleistungen) zur Feststellung der Gebührlichkeit und Höhe des Pflegegeldes zu verarbeiten. Für andere Stellen oder andere Zwecke räumt § 32 die Befugnis nicht ein.
@key p32 -/
def verarbeitungBefugt (traegerOderGericht zweckFeststellung : Bool) : Befugnis :=
  if traegerOderGericht = true && zweckFeststellung = true then .eingeraeumt else .nichtEingeraeumt

/-! ## § 33: Mitwirkung und Datenübermittlung -/

/-- **§ 33 Abs 1:** Auf Verlangen sind die zur Feststellung der Gebührlichkeit und Höhe erforderlichen Daten zu übermitteln; ohne Verlangen oder ohne Erforderlichkeit ordnet die Norm nichts an.
@key p33/abs1 -/
def uebermittlungAufVerlangen (verlangt erforderlich : Bool) : Anordnung := if verlangt = true && erforderlich = true then .angeordnet else .nichtAngeordnet

/-- **§ 33 Abs 2 (Statistikdaten):** Die Datenarten Z 1 bis Z 16, die die Entscheidungsträger dem Dachverband auf Verlangen übermitteln, im Wortlaut der Ziffern: „Versicherungsnummer der Bezieher von Pflegegeld und Ordnungsbegriff des Entscheidungsträgers“; „Geschlecht der Bezieher von Pflegegeld“; „Postleitzahl und Bundesland des Wohnsitzes der Pflegegeldbezieher“; „Art der Grundleistung, zu der das Pflegegeld gewährt wird“; „Stufe des Pflegegeldes“; „Art der Behinderung“; „Art und Höhe der anrechenbaren Geldleistung gemäß § 7“; „Ruhen des Pflegegeldes und Ruhensgrund gemäß § 12“; „Übergang, Übergangsgrund und Höhe der übergehenden Leistung gemäß § 13“; „Höhe des Betrages, mit dem das Pflegegeld gemäß § 20 durch Sachleistungen ersetzt wurde“; „Höhe und Grund der Ausgleichszahlungen gemäß § 44“; „Höhe der Leistungen bei Auslandsaufenthalt gemäß § 46 bzw. § 500 ASVG und Aufenthaltsstaat“; „Auszahlungsbetrag der Pflegegelder“; „Datum und Art der Anträge“; „Datum und Art der Erledigungen“; „Betreuungs- und Hilfsmaßnahmen sowie das Gesamtausmaß des festgestellten Pflegebedarfes“.
@key p33/abs2 -/
def statistikDaten16 : List String := ["Versicherungsnummer der Bezieher von Pflegegeld und Ordnungsbegriff des Entscheidungsträgers", "Geschlecht der Bezieher von Pflegegeld", "Postleitzahl und Bundesland des Wohnsitzes der Pflegegeldbezieher", "Art der Grundleistung, zu der das Pflegegeld gewährt wird", "Stufe des Pflegegeldes", "Art der Behinderung", "Art und Höhe der anrechenbaren Geldleistung gemäß § 7", "Ruhen des Pflegegeldes und Ruhensgrund gemäß § 12", "Übergang, Übergangsgrund und Höhe der übergehenden Leistung gemäß § 13", "Höhe des Betrages, mit dem das Pflegegeld gemäß § 20 durch Sachleistungen ersetzt wurde", "Höhe und Grund der Ausgleichszahlungen gemäß § 44", "Höhe der Leistungen bei Auslandsaufenthalt gemäß § 46 bzw. § 500 ASVG und Aufenthaltsstaat", "Auszahlungsbetrag der Pflegegelder", "Datum und Art der Anträge", "Datum und Art der Erledigungen", "Betreuungs- und Hilfsmaßnahmen sowie das Gesamtausmaß des festgestellten Pflegebedarfes"]

/-- **§ 33 Abs 2 Z 17 und Z 18** (Novelle BGBl. I Nr. 32/2026, § 49 Abs 40): „Höhe des Betrages, der gemäß § 18 Abs. 2 an den Empfänger des Kostenersatzes ausbezahlt wird“; „ICD 10 Code“.
@key p33/abs2 -/
def statistikDatenZ17Z18 : List String := ["Höhe des Betrages, der gemäß § 18 Abs. 2 an den Empfänger des Kostenersatzes ausbezahlt wird", "ICD 10 Code"]

/-- **§ 33 Abs 2:** Die Datenarten je Prüftag. Vor dem 1. Juli 2012 gilt § 33 Abs 2 noch nicht (§ 49 Abs 16 Z 4): leere Liste (keine Übermittlungspflicht nach dieser Norm). Danach Z 1 bis 16, ab dem Wirkungstag des § 49 Abs 40
auch Z 17 und Z 18 (`statistikZ17Z18Gelten`); ist der Wirkungstag mangels Kundmachungstag nicht bekannt, `none` (offen).
@key p33/abs2 -/
def statistikDaten (kundmachung : String → Option Datum) (tag : Datum) : Option (List String) :=
  if Datum.lt tag ⟨2012, 7, 1⟩ then some []
  else
    match statistikZ17Z18Gelten kundmachung tag with
    | .angeordnet => some (statistikDaten16 ++ statistikDatenZ17Z18)
    | .nichtAngeordnet => some statistikDaten16
    | .offen => none

/-- **§ 33 Abs 2 Satz 1:** Übermittlung der Statistikdaten nur auf Verlangen des Dachverbands.
@key p33/abs2 -/
def statistikUebermittlung (verlangt : Bool) : Anordnung := if verlangt = true then .angeordnet else .nichtAngeordnet

/-- **§ 33 Abs 3:** Mitwirkungspflicht der genannten Stellen auf begründetes Ersuchen im Ermittlungsverfahren, wenn das im Interesse der Einfachheit, Zweckmäßigkeit und Kostenersparnis liegt (Wertung).
Fehlt das begründete Ersuchen oder liegt es außerhalb des Ermittlungsverfahrens, ordnet die Norm nichts an.
@key p33/abs3 -/
def mitwirkungspflicht (begruendetesErsuchen imErmittlungsverfahren : Bool) (zweckmaessig : Wertung) : Anordnung :=
  if begruendetesErsuchen = true && imErmittlungsverfahren = true then ausWertung zweckmaessig else .nichtAngeordnet

/-- **§ 33 Abs 4:** Ist der Entscheidungsträger nach § 22 Abs 1 Z 3 zuständig, wirkt die Bundesrechenzentrum GmbH als Auftragsverarbeiter an Berechnung, Zahlbarstellung und Verfahren mit.
@key p33/abs4 -/
def bundesrechenzentrumWirktMit (zustaendigIstZ3 : Bool) : Anordnung := if zustaendigIstZ3 = true then .angeordnet else .nichtAngeordnet

/-- Die zur Überlassung verpflichteten Stellen nach § 33 Abs 5 und die Empfänger. -/
inductive Ueberlasser where
  /-- Ämter der Landesregierungen. -/
  | amtLandesregierung
  /-- Landesschulrat für Oberösterreich. -/
  | landesschulrat
  /-- Österreichische Post AG. -/
  | post
  /-- Telekom Austria AG. -/
  | telekom
  /-- Österreichische Postbus AG. -/
  | postbus
  deriving DecidableEq, Repr

/-- **§ 33 Abs 5:** Die fünf Stellen sind verpflichtet, den Entscheidungsträgern nach § 22 Abs 1 Z 3 und Z 5 die für die Übernahme der Pflegegeldfälle auf Grund der Novelle BGBl. I Nr. 58/2011 erforderlichen Daten zu überlassen;
gegenüber anderen Entscheidungsträgern ordnet die Norm nichts an. `z` ist die Ziffer des Entscheidungsträgers in § 22 Abs 1.
@key p33/abs5 -/
def ueberlassungspflicht (_stelle : Ueberlasser) (z : Nat) : Anordnung := if z = 3 || z = 5 then .angeordnet else .nichtAngeordnet

/-- **§ 33 Abs 6 (Datenarten für die Länder):** Z 1 bis 3 im Wortlaut: „Pflegegeldstufe, Anweisungsbetrag der Leistung und Anweisungsmonat“; „Beginn der Leistung“; „Datum und Grund der Einstellung des Leistungsbezuges“.
@key p33/abs6 -/
def laenderDaten : List String := ["Pflegegeldstufe, Anweisungsbetrag der Leistung und Anweisungsmonat", "Beginn der Leistung", "Datum und Grund der Einstellung des Leistungsbezuges"]

/-- **§ 33 Abs 6 Schlussteil:** Die beim Dachverband anfallenden Kosten sind von den Ländern zu ersetzen (`true`: anfragendes Land).
@key p33/abs6 -/
def kostenErsatzDurchLand (anfragendesLand : Bool) : Anordnung := if anfragendesLand = true then .angeordnet else .nichtAngeordnet

/-- **§ 33 Abs 6a Z 1 bis 8:** Datenarten für die Gesundheit Österreich GmbH und das Ministerium im Wortlaut: „Pflegegeldstufe“; „Anzahl der Ruhenstage pro Monat sowie der Grund für das Ruhen (§ 12 BPGG)“; „Erschwerniszuschlag“; „Geburtsjahr“; „Geschlecht“; „Bundesland“; „Übergang des Pflegegeldanspruchs nach § 13 BPGG sowie der Grund für den Übergang nach § 13 BPGG“; „Information, dass die Person verstorben ist“.
@key p33/abs6a -/
def planungsDaten8 : List String := ["Pflegegeldstufe", "Anzahl der Ruhenstage pro Monat sowie der Grund für das Ruhen (§ 12 BPGG)", "Erschwerniszuschlag", "Geburtsjahr", "Geschlecht", "Bundesland", "Übergang des Pflegegeldanspruchs nach § 13 BPGG sowie der Grund für den Übergang nach § 13 BPGG", "Information, dass die Person verstorben ist"]

/-- **§ 33 Abs 6a Z 9:** „ICD 10 Code“ (Novelle BGBl. I Nr. 32/2026, § 49 Abs 40).
@key p33/abs6a -/
def planungsDatenZ9 : List String := ["ICD 10 Code"]

/-- **§ 33 Abs 6a:** Die Datenarten je Prüftag: Z 1 bis 8, ab dem Wirkungstag des § 49 Abs 40 auch Z 9; ohne bekannten Kundmachungstag `none` (offen). Der Zeitpunkt der übrigen durch BGBl. I Nr. 32/2026 geänderten Teile
des § 33 und des § 33a ist nicht datiert (siehe Annahmen).
@key p33/abs6a -/
def planungsDaten (kundmachung : String → Option Datum) (tag : Datum) : Option (List String) :=
  match statistikZ17Z18Gelten kundmachung tag with
  | .angeordnet => some (planungsDaten8 ++ planungsDatenZ9)
  | .nichtAngeordnet => some planungsDaten8
  | .offen => none

/-- **§ 33 Abs 6a Satz 1:** Der Dachverband ist ermächtigt, einmal jährlich zu übermitteln; mehr als eine Übermittlung im Jahr deckt die Ermächtigung nicht.
@key p33/abs6a -/
def planungsUebermittlung (uebermittlungenImJahr : Nat) : Befugnis := if uebermittlungenImJahr ≤ 1 then .eingeraeumt else .nichtEingeraeumt

/-- **§ 33 Abs 6a Schlussteil Satz 1:** Ein Personenbezug darf nur hergestellt werden, soweit es für die Aufgaben erforderlich ist (`true`: zulässig).
@key p33/abs6a -/
def personenbezugZulaessig (erforderlich : Bool) : Bool := erforderlich

/-- **§ 33 Abs 6a Schlussteil Satz 2:** Spätester Tag der Löschung: 15 Jahre nach der Übermittlung.
@key p33/abs6a -/
def loeschfrist (uebermittelt : Datum) : Datum := Datum.plusJahre uebermittelt 15

/-- **§ 33 Abs 6a Schlussteil Satz 2:** Zu löschen sobald nicht mehr erforderlich, jedenfalls ab der Löschfrist (`tag` ist der Prüftag). Davor und solange die Daten erforderlich sind: nichts angeordnet.
@key p33/abs6a -/
def loeschpflicht (uebermittelt tag : Datum) (nochErforderlich : Bool) : Anordnung :=
  if nochErforderlich = false || Datum.le (loeschfrist uebermittelt) tag then .angeordnet else .nichtAngeordnet

/-- **§ 33 Abs 7 Satz 1:** Die SVS ist ermächtigt, Daten nach § 33a Abs 3a zum Zweck der Vermeidung einer Unterversorgung an die Entscheidungsträger zu übermitteln.
@key p33/abs7/satz1 -/
def svsUebermittlung (zweckUnterversorgung : Bool) : Befugnis := if zweckUnterversorgung = true then .eingeraeumt else .nichtEingeraeumt

/-! ## § 33a: Qualitätssicherung -/

/-- **§ 33a Abs 1 Satz 1 und 2, Satz 4:** Die Entscheidungsträger können Maßnahmen zur Qualitätssicherung durchführen, insbesondere Hausbesuche (auch auf Wunsch der pflegebedürftigen Person oder der Angehörigen).
@key p33a/abs1/satz1
@key p33a/abs1/satz2
@key p33a/abs1/satz4 -/
def hausbesuchBefugt (entscheidungstraeger : Bool) : Befugnis := if entscheidungstraeger = true then .eingeraeumt else .nichtEingeraeumt

/-- **§ 33a Abs 1 Satz 3:** Beteiligte Personen sollen nach Möglichkeit einbezogen werden; die Möglichkeit ist eine Wertung.
@key p33a/abs1/satz3 -/
def beteiligteEinbeziehen (moeglich : Wertung) : Anordnung := ausWertung moeglich

/-- **§ 33a Abs 2:** Unterstützungsgespräche können pflegenden Angehörigen angeboten werden, die im Hausbesuch psychische Belastungen angegeben haben.
@key p33a/abs2 -/
def unterstuetzungsgespraech (pflegenderAngehoeriger imHausbesuchBelastungAngegeben : Bool) : Befugnis :=
  if pflegenderAngehoeriger = true && imHausbesuchBelastungAngegeben = true then .eingeraeumt else .nichtEingeraeumt

/-- **§ 33a Abs 3:** Datenarten der Unterstützungsgespräche im Wortlaut. Z 1 (pflegebedürftige Person): „Sozialversicherungsnummer“; „Pflegegeldstufe“; „Geburtsdatum“; „Geschlecht“; „Dauer der Pflege durch den Angehörigen“; „Dauer des Pflegegeldbezugs“. Z 2 (Gesprächspartner): „Name“; „Sozialversicherungsnummer“; „Geburtsdatum“; „Geschlecht“; „Adresse (Bundesland)“; „Datum und Ort des Gesprächs“; „angegebene psychische Belastungen“; „Objektressourcen“; „Lebensbedingungen und Umstände“; „persönliche Ressourcen“; „Energieressourcen“; „Ziele zur Entlastung der Situation“; „Empfehlungen durch Berater“.
@key p33a/abs3 -/
def datenUnterstuetzung : List String × List String := (["Sozialversicherungsnummer", "Pflegegeldstufe", "Geburtsdatum", "Geschlecht", "Dauer der Pflege durch den Angehörigen", "Dauer des Pflegegeldbezugs"],
  ["Name", "Sozialversicherungsnummer", "Geburtsdatum", "Geschlecht", "Adresse (Bundesland)", "Datum und Ort des Gesprächs", "angegebene psychische Belastungen", "Objektressourcen", "Lebensbedingungen und Umstände", "persönliche Ressourcen", "Energieressourcen", "Ziele zur Entlastung der Situation", "Empfehlungen durch Berater"])

/-- **§ 33a Abs 3a:** Datenarten der Hausbesuche im Wortlaut. Z 1 (pflegebedürftige Person): „Name“; „Sozialversicherungsnummer“; „Pflegegeldstufe“; „Alter“; „Geschlecht“; „Adresse und Telefonnummer“; „Informationen zur Inanspruchnahme von Pflege-, Betreuungs- und Therapieleistungen“; „kognitiver Status sowie Mobilitätsstatus“; „Informationen zur Körperpflege“; „Medizinisch-pflegerische Versorgung“; „Informationen zu Ernährung und Flüssigkeitszufuhr“; „Informationen zu Aktivitäten/Beschäftigung/Sozialleben“; „Wohnsituation inklusive Namen der Personen, die mit der pflegebedürftigen Person im selben Haushalt leben“. Z 2 (Hauptbetreuungsperson): „Name“; „Sozialversicherungsnummer“; „Alter“; „Geschlecht“; „Adresse und Telefonnummer“; „angegebene psychische, körperliche, zeitliche und finanzielle Belastungen“; „Berufstätigkeit“; „freiwillige Pensionsversicherung für pflegende Angehörige“; „Inanspruchnahme eines Hausarztes“.
@key p33a/abs3a -/
def datenHausbesuch : List String × List String := (["Name", "Sozialversicherungsnummer", "Pflegegeldstufe", "Alter", "Geschlecht", "Adresse und Telefonnummer", "Informationen zur Inanspruchnahme von Pflege-, Betreuungs- und Therapieleistungen", "kognitiver Status sowie Mobilitätsstatus", "Informationen zur Körperpflege", "Medizinisch-pflegerische Versorgung", "Informationen zu Ernährung und Flüssigkeitszufuhr", "Informationen zu Aktivitäten/Beschäftigung/Sozialleben", "Wohnsituation inklusive Namen der Personen, die mit der pflegebedürftigen Person im selben Haushalt leben"],
  ["Name", "Sozialversicherungsnummer", "Alter", "Geschlecht", "Adresse und Telefonnummer", "angegebene psychische, körperliche, zeitliche und finanzielle Belastungen", "Berufstätigkeit", "freiwillige Pensionsversicherung für pflegende Angehörige", "Inanspruchnahme eines Hausarztes"])

/-- **§ 33a Abs 3 Satz 1, Abs 3a Satz 1:** Die SVS ist ermächtigt, die notwendigen Daten für Unterstützungsgespräche und Hausbesuche zu verarbeiten.
@key p33a/abs3/satz1
@key p33a/abs3a/satz1 -/
def svsVerarbeitung (traegerIstSVS notwendig : Bool) : Befugnis := if traegerIstSVS = true && notwendig = true then .eingeraeumt else .nichtEingeraeumt

/-- **§ 33a Abs 4:** Die SVS ist verpflichtet, die Daten nach Abs 3 und 3a im Einzelfall an die Anwendung PFIF des Dachverbands elektronisch zu übermitteln.
@key p33a/abs4 -/
def pfifUebermittlung (traegerIstSVS : Bool) : Anordnung := if traegerIstSVS = true then .angeordnet else .nichtAngeordnet

/-- **§ 33a Abs 5 Satz 1:** Die Maßnahmen nach Abs 1 und 2 sind für die Entscheidungsträger nach § 22 Abs 1 Z 1, 2 und 5 von der SVS durchzuführen; für die anderen sagt die Norm nichts.
@key p33a/abs5/satz1 -/
def svsFuehrtDurch (z : Nat) : Anordnung := if z = 1 || z = 2 || z = 5 then .angeordnet else .nichtAngeordnet

/-! ## § 33b: Information und Kontrolle -/

/-- Wem gegenüber die Entscheidungsträger zu informieren haben. -/
inductive Adressat where
  /-- Der Anspruchsberechtigte. -/
  | anspruchsberechtigter
  /-- Sein gesetzlicher Vertreter (§ 1034 ABGB). -/
  | gesetzlicherVertreter
  /-- Sein bevollmächtigter Vertreter. -/
  | bevollmaechtigter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 33b Abs 1:** Der Anspruchsberechtigte und sein gesetzlicher oder bevollmächtigter Vertreter sind über den Zweck des Pflegegeldes zu informieren; anderen gegenüber ordnet die Norm nichts an.
@key p33b/abs1 -/
def informationspflicht : Adressat → Anordnung
  | .andere => .nichtAngeordnet
  | _ => .angeordnet

/-- **§ 33b Abs 2 Satz 1:** Die Entscheidungsträger sind berechtigt, die zweckgemäße Verwendung zu kontrollieren; die Genannten haben die erforderlichen Auskünfte zu erteilen.
@key p33b/abs2/satz1 -/
def auskunftspflicht : Adressat → Anordnung := informationspflicht

/-- **§ 33b Abs 2 Satz 2:** Bei Hinweisen auf eine drohende Unterversorgung (Wertung) ist auch Zutritt zu den Wohnräumen zu gewähren; ohne Hinweise sagt die Norm dazu nichts.
@key p33b/abs2/satz2 -/
def zutrittZuGewaehren (hinweis : Wertung) : Anordnung := ausWertung hinweis

/-- Die möglichen Folgen einer Weigerung. -/
inductive Folge where
  /-- Das Pflegegeld wird gemindert. -/
  | mindern
  /-- Das Pflegegeld wird entzogen. -/
  | entziehen
  /-- Das Pflegegeld wird durch Sachleistungen ersetzt (§ 20). -/
  | sachleistung
  deriving DecidableEq, Repr

/-- **§ 33b Abs 3:** Kommen die Genannten ihren Verpflichtungen nach Abs 2 nicht oder nicht ausreichend nach, kann das Pflegegeld gemindert, entzogen oder durch Sachleistungen ersetzt werden; kommen sie ihnen nach, ordnet die Norm
keine Folge an (leere Liste).
@key p33b/abs3 -/
def moeglicheFolgen (verpflichtungenErfuellt : Bool) : List Folge := if verpflichtungenErfuellt = true then [] else [.mindern, .entziehen, .sachleistung]

/-- **§ 33b Abs 3:** ‚Für die Dauer der Weigerung‘: Die Folge gilt vom ersten bis zum letzten Tag der Weigerung, jeweils einschließlich.
@key p33b/abs3 -/
def folgeGilt (weigerungBeginn weigerungEnde tag : Datum) : Bool := Datum.le weigerungBeginn tag && Datum.le tag weigerungEnde

/-! ## Sätze und Beispiele -/

/-- § 30: Aufforderung schriftlich; Begleitperson nur bei Notwendigkeit; Maßstab. -/
theorem reisekosten_beispiele :
    ersatzFuerBetroffenen true = .angeordnet ∧ ersatzFuerBetroffenen false = .nichtAngeordnet ∧
    ersatzFuerBegleitperson true .ja = .angeordnet ∧ ersatzFuerBegleitperson true .nein = .nichtAngeordnet ∧ ersatzFuerBegleitperson true .offen = .offen ∧
    ersatzFuerBegleitperson false .ja = .nichtAngeordnet ∧
    massstab true = .beimEntscheidungstraeger ∧ massstab false = .paragraph37PG1965 := by decide

/-- § 32: Nur Entscheidungsträger und Gerichte, nur für den Zweck der Feststellung. -/
theorem verarbeitung_beispiele :
    verarbeitungBefugt true true = .eingeraeumt ∧ verarbeitungBefugt true false = .nichtEingeraeumt ∧ verarbeitungBefugt false true = .nichtEingeraeumt ∧
    verarbeitungBefugt false false = .nichtEingeraeumt := by decide

/-- § 33 Abs 1 und 3: Übermittlung und Mitwirkung. -/
theorem mitwirkung_beispiele :
    uebermittlungAufVerlangen true true = .angeordnet ∧ uebermittlungAufVerlangen true false = .nichtAngeordnet ∧ uebermittlungAufVerlangen false true = .nichtAngeordnet ∧
    mitwirkungspflicht true true .ja = .angeordnet ∧ mitwirkungspflicht true true .nein = .nichtAngeordnet ∧ mitwirkungspflicht true true .offen = .offen ∧
    mitwirkungspflicht false true .ja = .nichtAngeordnet ∧ mitwirkungspflicht true false .ja = .nichtAngeordnet := by decide

/-- § 33 Abs 2: Sechzehn Datenarten, mit Z 17 und Z 18 achtzehn; Übermittlung nur auf Verlangen. Vor dem 1. Juli 2012 gilt die Norm noch nicht (leere Liste); der Wirkungstag der Novelle 2026 ist der Tag nach der Kundmachung (31. März 2026 angenommen:
am 31. März 2026 noch 16, am 1. April 2026 18); ohne Kundmachungstag offen. -/
theorem statistik_beispiele :
    statistikDaten16.length = 16 ∧ statistikDatenZ17Z18.length = 2 ∧
    (statistikDaten (fun _ => some ⟨2026, 3, 31⟩) ⟨2026, 4, 1⟩).map List.length = some 18 ∧ (statistikDaten (fun _ => some ⟨2026, 3, 31⟩) ⟨2026, 3, 31⟩).map List.length = some 16 ∧
    (statistikDaten (fun _ => none) ⟨2026, 4, 1⟩) = none ∧ (statistikDaten (fun _ => none) ⟨2012, 6, 30⟩) = some [] ∧
    (statistikDaten (fun _ => none) ⟨2012, 7, 1⟩) = none ∧ (statistikDaten (fun _ => some ⟨2026, 3, 31⟩) ⟨2012, 7, 1⟩).map List.length = some 16 ∧
    statistikDaten16.head? = some "Versicherungsnummer der Bezieher von Pflegegeld und Ordnungsbegriff des Entscheidungsträgers" ∧
    statistikDaten16.getLast? = some "Betreuungs- und Hilfsmaßnahmen sowie das Gesamtausmaß des festgestellten Pflegebedarfes" ∧
    statistikDatenZ17Z18.getLast? = some "ICD 10 Code" ∧
    statistikUebermittlung true = .angeordnet ∧ statistikUebermittlung false = .nichtAngeordnet := by decide

/-- Z 17 und Z 18 kommen zu den sechzehn hinzu und ändern die ersten sechzehn nicht. -/
theorem statistik_praefix : statistikDaten16 <+: statistikDaten16 ++ statistikDatenZ17Z18 := List.prefix_append _ _

/-- § 33 Abs 4 und 5: Bundesrechenzentrum und Überlassung (nur Z 3 und Z 5). -/
theorem brz_ueberlassung_beispiele :
    bundesrechenzentrumWirktMit true = .angeordnet ∧ bundesrechenzentrumWirktMit false = .nichtAngeordnet ∧
    ueberlassungspflicht .post 3 = .angeordnet ∧ ueberlassungspflicht .post 5 = .angeordnet ∧ ueberlassungspflicht .telekom 1 = .nichtAngeordnet ∧
    ueberlassungspflicht .amtLandesregierung 4 = .nichtAngeordnet ∧ ueberlassungspflicht .postbus 2 = .nichtAngeordnet := by decide

/-- § 33 Abs 6 und 6a: Datenarten (3 und 9), Kostenersatz, einmal jährlich, Personenbezug. -/
theorem laender_planung_beispiele :
    laenderDaten.length = 3 ∧ planungsDaten8.length = 8 ∧ planungsDatenZ9.length = 1 ∧ (planungsDaten (fun _ => some ⟨2026, 3, 31⟩) ⟨2026, 4, 1⟩).map List.length = some 9 ∧
    (planungsDaten (fun _ => some ⟨2026, 3, 31⟩) ⟨2026, 3, 31⟩).map List.length = some 8 ∧ planungsDaten (fun _ => none) ⟨2026, 4, 1⟩ = none ∧ kostenErsatzDurchLand true = .angeordnet ∧ kostenErsatzDurchLand false = .nichtAngeordnet ∧
    planungsUebermittlung 0 = .eingeraeumt ∧ planungsUebermittlung 1 = .eingeraeumt ∧ planungsUebermittlung 2 = .nichtEingeraeumt ∧
    personenbezugZulaessig true = true ∧ personenbezugZulaessig false = false := by decide

/-- § 33 Abs 6a Schlussteil Satz 2: Löschung 15 Jahre nach der Übermittlung; am Tag davor, am Tag selbst und am Tag danach; ohne Erforderlichkeit sofort; die Schaltjahrgrenze (29. Februar). -/
theorem loeschfrist_grenzen :
    loeschfrist ⟨2020, 3, 1⟩ = ⟨2035, 3, 1⟩ ∧
    loeschpflicht ⟨2020, 3, 1⟩ ⟨2035, 2, 28⟩ true = .nichtAngeordnet ∧ loeschpflicht ⟨2020, 3, 1⟩ ⟨2035, 3, 1⟩ true = .angeordnet ∧
    loeschpflicht ⟨2020, 3, 1⟩ ⟨2035, 3, 2⟩ true = .angeordnet ∧ loeschpflicht ⟨2020, 3, 1⟩ ⟨2021, 1, 1⟩ false = .angeordnet ∧
    loeschpflicht ⟨2020, 3, 1⟩ ⟨2021, 1, 1⟩ true = .nichtAngeordnet ∧
    loeschfrist ⟨2020, 2, 29⟩ = ⟨2035, 2, 28⟩ ∧ loeschpflicht ⟨2020, 2, 29⟩ ⟨2035, 2, 27⟩ true = .nichtAngeordnet ∧ loeschpflicht ⟨2020, 2, 29⟩ ⟨2035, 2, 28⟩ true = .angeordnet ∧
    loeschfrist ⟨2024, 2, 29⟩ = ⟨2039, 2, 28⟩ ∧ loeschfrist ⟨2020, 12, 31⟩ = ⟨2035, 12, 31⟩ := by decide

/-- § 33 Abs 7: Übermittlung nur zum Zweck der Vermeidung einer Unterversorgung. -/
theorem svs_beispiele :
    svsUebermittlung true = .eingeraeumt ∧ svsUebermittlung false = .nichtEingeraeumt ∧
    svsVerarbeitung true true = .eingeraeumt ∧ svsVerarbeitung true false = .nichtEingeraeumt ∧ svsVerarbeitung false true = .nichtEingeraeumt ∧
    pfifUebermittlung true = .angeordnet ∧ pfifUebermittlung false = .nichtAngeordnet := by decide

/-- § 33a Abs 1 bis 5: Hausbesuch, Einbeziehung, Unterstützungsgespräch (beide Bedingungen nötig), Zuständigkeit für Z 1, 2 und 5. -/
theorem qualitaet_beispiele :
    hausbesuchBefugt true = .eingeraeumt ∧ hausbesuchBefugt false = .nichtEingeraeumt ∧
    beteiligteEinbeziehen .ja = .angeordnet ∧ beteiligteEinbeziehen .nein = .nichtAngeordnet ∧ beteiligteEinbeziehen .offen = .offen ∧
    unterstuetzungsgespraech true true = .eingeraeumt ∧ unterstuetzungsgespraech true false = .nichtEingeraeumt ∧ unterstuetzungsgespraech false true = .nichtEingeraeumt ∧
    svsFuehrtDurch 1 = .angeordnet ∧ svsFuehrtDurch 2 = .angeordnet ∧ svsFuehrtDurch 5 = .angeordnet ∧ svsFuehrtDurch 3 = .nichtAngeordnet ∧
    svsFuehrtDurch 4 = .nichtAngeordnet ∧ svsFuehrtDurch 0 = .nichtAngeordnet := by decide

/-- § 33a Abs 3 und 3a: Zahl der Datenarten (6 und 13, 13 und 9). -/
theorem datenarten_beispiele :
    datenUnterstuetzung.1.length = 6 ∧ datenUnterstuetzung.2.length = 13 ∧ datenHausbesuch.1.length = 13 ∧ datenHausbesuch.2.length = 9 ∧
    datenUnterstuetzung.2.getLast? = some "Empfehlungen durch Berater" ∧ datenHausbesuch.2.getLast? = some "Inanspruchnahme eines Hausarztes" ∧
    datenHausbesuch.1.getLast? = some "Wohnsituation inklusive Namen der Personen, die mit der pflegebedürftigen Person im selben Haushalt leben" := by decide

/-- § 33b Abs 1 und 2: Information und Auskunft für Berechtigten und Vertreter, nicht für andere; Zutritt nur bei Hinweisen. -/
theorem information_beispiele :
    informationspflicht .anspruchsberechtigter = .angeordnet ∧ informationspflicht .gesetzlicherVertreter = .angeordnet ∧ informationspflicht .bevollmaechtigter = .angeordnet ∧
    informationspflicht .andere = .nichtAngeordnet ∧ auskunftspflicht .andere = .nichtAngeordnet ∧ auskunftspflicht .bevollmaechtigter = .angeordnet ∧
    zutrittZuGewaehren .ja = .angeordnet ∧ zutrittZuGewaehren .nein = .nichtAngeordnet ∧ zutrittZuGewaehren .offen = .offen := by decide

/-- § 33b Abs 3: Die drei Folgen bei Weigerung, keine bei Erfüllung; die Dauer der Weigerung einschließlich erstem und letztem Tag (Tag davor, erster Tag, letzter Tag, Tag danach). -/
theorem folgen_beispiele :
    moeglicheFolgen false = [.mindern, .entziehen, .sachleistung] ∧ moeglicheFolgen true = [] ∧
    folgeGilt ⟨2024, 5, 10⟩ ⟨2024, 6, 10⟩ ⟨2024, 5, 9⟩ = false ∧ folgeGilt ⟨2024, 5, 10⟩ ⟨2024, 6, 10⟩ ⟨2024, 5, 10⟩ = true ∧
    folgeGilt ⟨2024, 5, 10⟩ ⟨2024, 6, 10⟩ ⟨2024, 6, 10⟩ = true ∧ folgeGilt ⟨2024, 5, 10⟩ ⟨2024, 6, 10⟩ ⟨2024, 6, 11⟩ = false := by decide

end AustrianLawLean.BPGG.MitwirkungQualitaetBPGG
