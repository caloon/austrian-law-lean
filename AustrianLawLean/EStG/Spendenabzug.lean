import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Spenden und Zuwendungen aus dem Betriebsvermögen (§§ 4a bis 4d EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 4a (`NOR40263387`), § 4b (`NOR40258095`), § 4c (`NOR40263357`), § 4d (`NOR40197833`).

Das Modul rechnet die Abzugsgrenzen für Zuwendungen aus dem Betriebsvermögen (§ 4a: zehn Prozent des Gewinns), den Vortrag und die Rücklagen der Stiftungen (§ 4b), die Innovationsstiftung (§ 4c) und die Mitarbeiterbeteiligungsstiftung (§ 4d). Ob eine Einrichtung begünstigt ist, steht in der Liste des Finanzamts und ist Eingabe.

Zitate:
* **§ 4a EStG 1988:**
  * § 4a Abs 1 Satz 1: „Freigebige Zuwendungen (Spenden) aus dem Betriebsvermögen“
  * § 4a Abs 1 Strich 1: „zu begünstigten Zwecken (Abs. 2) an durch Bescheid begünstigte Einrichtungen (Abs. 3) sowie“
  * § 4a Abs 1 Strich 2: „an die in Abs. 6 genannten Einrichtungen“
  * § 4a Abs 1 Schlussteil Satz 1: „gelten nach Maßgabe des Abs. 7 als Betriebsausgabe, soweit sie 10% des Gewinnes vor Berücksichtigung von Zuwendungen gemäß § 4b und § 4c und vor Berücksichtigung eines Gewinnfreibetrages nicht übersteigen.“
  * § 4a Abs 1 Schlussteil Satz 2: „Soweit abzugsfähige Zuwendungen die angeführte Höchstgrenze übersteigen, können sie nach Maßgabe des § 18 Abs. 1 Z 7 als Sonderausgabe abgesetzt werden.“
  * § 4a Abs 2 Satz 1: „Begünstigte Zwecke sind:“
  * § 4a Abs 2 Z 1: „Gemeinnützige Zwecke gemäß § 35 BAO.“
  * § 4a Abs 2 Z 2: „Mildtätige Zwecke gemäß § 37 BAO.“
  * § 4a Abs 2 Z 3 Satz 1: „Die Durchführung“
  * § 4a Abs 2 Z 3 Strich 1: „von wissenschaftlichen Forschungsaufgaben,“
  * § 4a Abs 2 Z 3 Strich 2: „der Entwicklung und Erschließung der Künste oder“
  * § 4a Abs 2 Z 3 Strich 3: „von der Erwachsenenbildung dienenden Lehraufgaben, welche die wissenschaftliche oder künstlerische Lehre betreffen und dem Universitätsgesetz 2002 (UG), BGBl. I Nr. 120/2002, entsprechen,“
  * § 4a Abs 2 Z 3 Schlussteil: „sowie damit verbundene wissenschaftliche und künstlerische Publikationen und Dokumentationen durch die in Abs. 3 Z 3 und 4 genannten Einrichtungen, soweit nicht Z 1 greift.“
  * § 4a Abs 3 Satz 1: „Als begünstigte Einrichtungen für die Erfüllung der in Abs. 2 genannten Zwecke kommen in Betracht:“
  * § 4a Abs 3 Z 1: „Körperschaften im Sinne des § 1 Abs. 2 Z 1 und 2 des Körperschaftsteuergesetzes 1988 (KStG 1988), BGBl. Nr. 401/1988;“
  * § 4a Abs 3 Z 2: „Körperschaften des öffentlichen Rechts im Sinne des § 1 Abs. 3 Z 2 des KStG 1988;“
  * § 4a Abs 3 Z 3: „mit Forschungs- oder Lehraufgaben gemäß Abs. 2 Z 3 im Wesentlichen befasste juristisch unselbständige Einrichtungen von Gebietskörperschaften sowie juristische Personen, an denen entweder eine oder mehrere Gebietskörperschaften oder eine oder mehrere Körperschaften im Sinne des Abs. 6 Z 1, 3 oder 4 zumindest mehrheitlich beteiligt sind;“
  * § 4a Abs 3 Z 4: „vergleichbare ausländische Körperschaften eines Mitgliedstaates der Europäischen Union oder eines Staates, mit dem eine umfassende Amtshilfe besteht.“
  * § 4a Abs 4 Satz 1: „Die Spendenbegünstigung darf nur zuerkannt werden, wenn folgende Voraussetzungen erfüllt sind:“
  * § 4a Abs 4 Z 1 Satz 1: „Für Körperschaften im Sinne des Abs. 3 Z 1, 2 und 4:“
  * § 4a Abs 4 Z 1 lit a: „Die Körperschaft erfüllt die Voraussetzungen nach den §§ 34 bis 47 BAO.“
  * § 4a Abs 4 Z 1 lit b Satz 1: „Die Körperschaft oder deren Vorgängerorganisation (Organisationsfeld mit eigenem Rechnungskreis) dient seit mindestens einem zwölf Monate umfassenden Wirtschaftsjahr ununterbrochen im Wesentlichen und unmittelbar den in der Rechtsgrundlage angeführten begünstigten Zwecken gemäß Abs. 2.“
  * § 4a Abs 4 Z 1 lit b Satz 2: „Betätigt sich die Körperschaft teilweise oder ausschließlich im Sinne der §§ 40a oder 40b BAO und geht die abgabenrechtliche Begünstigung nur auf Grund dieser Bestimmungen nicht verloren, gilt dies hiefür als unmittelbare Zweckverfolgung.“
  * § 4a Abs 4 Z 1 lit c: „Die Körperschaft entfaltet, abgesehen von völlig untergeordneten Nebentätigkeiten, ausschließlich solche wirtschaftliche Tätigkeiten, die unter § 45 Abs. 1, § 45 Abs. 2 oder § 47 BAO fallen oder die gemäß § 44 Abs. 2 oder § 45a BAO nicht zum Entfall der abgabenrechtlichen Begünstigung führen.“
  * § 4a Abs 4 Z 2 Satz 1: „Für Körperschaften im Sinne des Abs. 3 Z 3 und 4:“
  * § 4a Abs 4 Z 2 lit a: „Das mangelnde Gewinnstreben ist – ausgenommen hinsichtlich einer untergeordneten betrieblichen Tätigkeit – in der Rechtsgrundlage verankert.“
  * § 4a Abs 4 Z 2 lit b: „Die tatsächliche Geschäftsführung entspricht den Vorgaben der Rechtsgrundlage und die Körperschaft entfaltet eine betriebliche Tätigkeit nur in untergeordnetem Ausmaß.“
  * § 4a Abs 4 Z 2 lit c: „Die Rechtsgrundlage stellt sicher, dass an Mitglieder oder Gesellschafter oder diesen nahe stehende Personen keinerlei Vermögensvorteile zugewendet werden und gesammelte Spendenmittel ausschließlich für die in der Rechtsgrundlage angeführten begünstigten Zwecke verwendet werden.“
  * § 4a Abs 4 Z 2 lit d: „Die Körperschaft oder deren Vorgängerorganisation (Organisationsfeld mit eigenem Rechnungskreis) dient seit mindestens einem zwölf Monate umfassenden Wirtschaftsjahr ununterbrochen der Erfüllung der in der Rechtsgrundlage angeführten begünstigten Zwecke.“
  * § 4a Abs 4 Z 3 Satz 1: „Für alle Körperschaften im Sinne des Abs. 3:“
  * § 4a Abs 4 Z 3 lit a: „Die Körperschaft hat glaubhaft gemacht, dass Maßnahmen zur Erfüllung der Datenübermittlungsverpflichtung gemäß § 18 Abs. 8 getroffen wurden.“
  * § 4a Abs 4 Z 3 lit b: „Die in Zusammenhang mit der Verwendung der Spenden stehenden Verwaltungskosten der Körperschaft betragen ohne Berücksichtigung der für die Erfüllung der Übermittlungsverpflichtung gemäß § 18 Abs. 8 anfallenden Kosten höchstens 10% der Spendeneinnahmen.“
  * § 4a Abs 4 Z 3 lit c: „Bei Auflösung der Körperschaft oder bei Wegfall des begünstigten Zweckes darf das Vermögen der Körperschaft, soweit es die eingezahlten Kapitalanteile der Mitglieder und den gemeinen Wert der von den Mitgliedern geleisteten Sacheinlagen übersteigt, nur für die in der Rechtsgrundlage angeführten begünstigten Zwecke verwendet werden.“
  * § 4a Abs 4 Z 3 lit d Satz 1: „Über die Körperschaft oder deren Vorgängerorganisation wurde innerhalb der vorangegangenen zwei Jahre keine Verbandsgeldbuße im Sinne des Verbandsverantwortlichkeitsgesetzes (VbVG), BGBl. I Nr. 151/2005, wegen einer gerichtlich strafbaren Handlung oder eines vorsätzlich begangenen Finanzvergehens im Sinne des Finanzstrafgesetzes (FinStrG), BGBl. Nr. 129/1958, ausgenommen Finanzordnungswidrigkeiten, rechtskräftig verhängt.“
  * § 4a Abs 4 Z 3 lit d Satz 2: „Ebensowenig wurden deren Entscheidungsträger oder Mitarbeiter im Sinne des § 2 Abs. 1 und 2 VbVG wegen strafbarer Handlungen, für die die Körperschaft im Sinne des § 3 VbVG verantwortlich ist,“
  * § 4a Abs 4 Z 3 lit d Strich 1: „durch ein Gericht rechtskräftig verurteilt oder“
  * § 4a Abs 4 Z 3 lit d Strich 2: „über sie wegen vorsätzlicher, nicht vom Gericht zu ahndender Finanzvergehen im Sinne des FinStrG, ausgenommen Finanzordnungswidrigkeiten, Strafen rechtskräftig verhängt.“
  * § 4a Abs 4 Z 3 lit d Schlussteil: „Dies gilt nur für strafbare Handlungen, die innerhalb der vorangegangenen fünf Kalenderjahre begangen wurden.“
  * § 4a Abs 4 Z 3 lit e Satz 1: „Die Körperschaft fördert nicht systematisch die vorsätzliche Begehung von in ihrem Interesse methodisch begangenen strafbaren Handlungen.“
  * § 4a Abs 4 Z 3 lit e Satz 2: „Eine Förderung ist insbesondere gegeben, wenn die Körperschaft hiefür Mittel in nicht bloß untergeordnetem Ausmaß ihres Spendenaufkommens für die Begleichung von Strafen der handelnden Personen aufwendet.“
  * § 4a Abs 5 Satz 1: „Für den Antrag auf Zuerkennung, die Aufrechterhaltung und die Aberkennung der Spendenbegünstigung gilt Folgendes:“
  * § 4a Abs 5 Z 1 Satz 1: „Die Zuerkennung der Spendenbegünstigung ist von der Körperschaft mittels amtlichen elektronischen Formulars zu beantragen.“
  * § 4a Abs 5 Z 1 Satz 2: „Dieses ist durch einen berufsmäßigen Parteienvertreter gemäß Wirtschaftstreuhandberufsgesetz 2017 (WTBG 2017), BGBl. I Nr. 137/2017, im Wege von FinanzOnline zu übermitteln.“
  * § 4a Abs 5 Z 1 Satz 3: „Dem Antrag ist die geltende Rechtsgrundlage der Körperschaft beizulegen.“
  * § 4a Abs 5 Z 1 Satz 4: „Der Bundesminister für Finanzen kann durch Verordnung ein verbindliches technisches Format festlegen, in dem die Übermittlung zu erfolgen hat.“
  * § 4a Abs 5 Z 1 Satz 5: „Für die Aufrechterhaltung der Spendenbegünstigung ist die Erfüllung der Voraussetzungen des Abs. 4 für die Spendenbegünstigung jährlich innerhalb von neun Monaten nach dem Ende des Rechnungsjahres bzw. des Wirtschaftsjahres durch einen berufsmäßigen Parteienvertreter gemäß WTBG 2017 dem Finanzamt Österreich im Wege von FinanzOnline mittels amtlichen Formulars zu melden.“
  * § 4a Abs 5 Z 1 Satz 6: „Im Falle einer Änderung der Rechtsgrundlage ist auch die geänderte Rechtsgrundlage (Vereinsstatut, Satzung, Gesellschaftsvertrag) zu übermitteln.“
  * § 4a Abs 5 Z 2 Satz 1: „Bei Körperschaften, die der Pflicht zur gesetzlichen oder satzungsmäßigen Abschlussprüfung durch einen Abschlussprüfer unterliegen, ist zusätzlich bei der Antragstellung sowie nachfolgend jährlich das Vorliegen der Voraussetzungen des Abs. 4 sowie die Einhaltung der anzuwendenden Rechnungslegungsvorschriften von einem Wirtschaftsprüfer im Rahmen einer den Anforderungen der §§ 268 ff des Unternehmensgesetzbuches (UGB), dRGBl. S 219/1897, entsprechenden Prüfung zu bestätigen.“
  * § 4a Abs 5 Z 2 Satz 2: „Die Bestimmungen des § 275 UGB gelten sinngemäß.“
  * § 4a Abs 5 Z 2 Satz 3: „Diese Bestätigung ist dem Finanzamt Österreich jährlich innerhalb von neun Monaten nach dem Abschlussstichtag durch den Parteienvertreter im Wege von FinanzOnline zu übermitteln.“
  * § 4a Abs 5 Z 2 Satz 4: „Im Falle einer Änderung der Rechtsgrundlage ist auch die geänderte Rechtsgrundlage (Vereinsstatut, Satzung, Gesellschaftsvertrag) zu übermitteln.“
  * § 4a Abs 5 Z 2 Satz 5: „Wird die Zuerkennung der Spendenbegünstigung erstmalig beantragt, sind die aktuelle Rechtsgrundlage und die Bestätigungen des Wirtschaftsprüfers für das vorangegangene Geschäftsjahr dem Finanzamt Österreich zu übermitteln.“
  * § 4a Abs 5 Z 3 Satz 1: „Das Finanzamt Österreich hat die Erfüllung der gesetzlichen Voraussetzungen für die erstmalige Zuerkennung der Spendenbegünstigung mit Bescheid festzustellen und die Körperschaft in eine vom Finanzamt Österreich zu führende Liste der begünstigten Spendenempfänger aufzunehmen.“
  * § 4a Abs 5 Z 3 Satz 2: „In dieser Liste ist das Datum, zu dem die Spendenbegünstigung bescheidmäßig erteilt wurde, zu veröffentlichen.“
  * § 4a Abs 5 Z 3 Satz 3: „Die Liste ist auf der Webseite des Bundesministeriums für Finanzen zu veröffentlichen.“
  * § 4a Abs 5 Z 4 Satz 1: „Bei Wegfall der Voraussetzungen nach Abs. 4 oder Unterbleiben der fristgerechten Meldungen nach Z 1 oder 2 trotz Setzung einer angemessenen Nachfrist ist die Spendenbegünstigung mit Bescheid zu widerrufen.“
  * § 4a Abs 5 Z 4 Satz 2: „Der Widerruf ist mit dem Datum des Widerrufsbescheides in der Liste gemäß Z 3 einzutragen.“
  * § 4a Abs 5 Z 5 Satz 1: „Erfolgt ein Widerruf wegen Wegfalls der Voraussetzung des Abs. 4, kommt der Beschwerde auf Antrag aufschiebende Wirkung zu.“
  * § 4a Abs 5 Z 5 Satz 2: „Die aufschiebende Wirkung ist nicht zu bewilligen, wenn die Beschwerde keine hinreichende Aussicht auf Erfolg hat.“
  * § 4a Abs 5 Z 5 Satz 3: „Bleibt die Beschwerde ohne Erfolg, ist der Einrichtung ein Zuschlag zur Körperschaftsteuer in Höhe von 20% der ab dem in Z 4 genannten Tag zugewendeten Beträge vorzuschreiben; die Einrichtung ist verpflichtet, diese Zuwendungen zu dokumentieren.“
  * § 4a Abs 5 Z 6: „Erfolgt ein Widerruf wegen Wegfalls der Voraussetzung des Abs. 4 Z 3 lit. d oder e, kann bei einer neuerlichen Antragstellung die Spendenbegünstigung nur dann zuerkannt werden, wenn innerhalb der in Abs. 4 Z 1 lit. b erster Satz genannten Frist keine Widerrufsgründe vorliegen.“
  * § 4a Abs 6 Satz 1: „Begünstigte Einrichtungen sind jedenfalls:“
  * § 4a Abs 6 Z 1 Satz 1: „Universitäten gemäß dem UG einschließlich deren Fakultäten, Institute und besonderen Einrichtungen, Fachhochschulen gemäß dem Fachhochschulgesetz (FHG), BGBl. Nr. 340/1993, Privathochschulen gemäß dem Privathochschulgesetz (PrivHG), BGBl. I Nr. 77/2020, Pädagogische Hochschulen gemäß dem Hochschulgesetz 2005 (HG), BGBl. I Nr. 30/2006, das Institute of Science and Technology Austria gemäß dem IST-Austria-Gesetz (ISTAG), BGBl. I Nr. 69/2006, das Institute of Digital Sciences Austria gemäß dem Bundesgesetz über die Gründung des Institute of Digital Sciences Austria, BGBl. I Nr. 120/2022, deren jeweilige Organisationseinheiten, die Österreichische Akademie der Wissenschaften und deren rechtlich selbständige Institute, sowie diesen entsprechende ausländische Einrichtungen mit Sitz in einem Mitgliedstaat der Europäischen Union oder einem Staat, mit dem eine umfassende Amtshilfe besteht; […]“
  * § 4a Abs 6 Z 1 lit b: „Kindergärten und Schulen mit Öffentlichkeitsrecht anderer Körperschaften des öffentlichen Rechts;“
  * § 4a Abs 6 Z 3: „durch Bundes- oder Landesgesetz errichtete Fonds, die mit Aufgaben der Forschungsförderung betraut sind, sowie diesen entsprechende ausländische Einrichtungen mit Sitz in einem Mitgliedstaat der Europäischen Union oder einem Staat, mit dem eine umfassende Amtshilfe besteht;“
  * § 4a Abs 6 Z 4 Satz 1: „nach dem Bundes-Stiftungs- und Fondsgesetz (BStFG), BGBl. Nr. 11/1975, in der Fassung des Verwaltungsgerichtsbarkeits-Anpassungsgesetzes-Inneres, BGBl. I Nr. 161/2013, dem Bundes-Stiftungs- und Fondsgesetz 2015 (BStFG 2015), BGBl. I Nr. 160/2015 oder nach diesen Bundesgesetzen entsprechenden, landesgesetzlichen Regelungen errichtete Stiftungen oder Fonds mit Sitz im Inland, die ausschließlich der Erfüllung von Aufgaben der Forschungsförderung dienen, wenn“
  * § 4a Abs 6 Z 4 lit a: „diese nicht auf Gewinnerzielung ausgerichtet sind,“
  * § 4a Abs 6 Z 4 lit b: „seit mindestens einem Jahr nachweislich im Bereich der Forschungsförderung tätig sind und“
  * § 4a Abs 6 Z 4 lit c: „die Empfänger der Fördermittel im Wesentlichen Begünstigte gemäß Z 1 und 3 sowie Abs. 3 Z 3 oder begünstigte Körperschaften im Sinne des Abs. 3, die unmittelbar begünstigten Zwecken nach Abs. 2 Z 3 dienen, sind.“
  * § 4a Abs 6 Z 4 Schlussteil: „Derartigen Stiftungen oder Fonds sind diesen entsprechende ausländische Einrichtungen mit Sitz in einem Mitgliedstaat der Europäischen Union oder einem Staat, mit dem eine umfassende Amtshilfe besteht, gleichzuhalten;“
  * § 4a Abs 6 Z 5: „die Österreichische Nationalbibliothek, die GeoSphere Austria gemäß dem GeoSphere Austria-Gesetz (GSAG), BGBl. I Nr. 60/2022, die OeAD GmbH gemäß dem OeAD-Gesetz (OeADG), BGBl. I Nr. 99/2008, und das Österreichische Filminstitut gemäß § 1 des Filmförderungsgesetzes, BGBl. Nr. 557/1980;“
  * § 4a Abs 6 Z 6 Satz 1: „Österreichische Museen“
  * § 4a Abs 6 Z 6 lit a: „von Körperschaften des öffentlichen Rechts;“
  * § 4a Abs 6 Z 6 lit b Satz 1: „von anderen Rechtsträgern, wenn diese Museen einen den Museen von Körperschaften des öffentlichen Rechts vergleichbaren öffentlichen Zugang haben und Sammlungsgegenstände zur Schau stellen, die in geschichtlicher, künstlerischer oder sonstiger kultureller Hinsicht von überregionaler Bedeutung sind.“
  * § 4a Abs 6 Z 6 lit b Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, im Einvernehmen mit dem Bundesminister für Kunst, Kultur, öffentlichen Dienst und Sport mit Verordnung Kriterien zur Beurteilung der überregionalen Bedeutung eines Museums festzulegen;“
  * § 4a Abs 6 Z 7: „das Bundesdenkmalamt und der Denkmalfonds gemäß § 33 Abs. 1 des Denkmalschutzgesetzes (DMSG), BGBl. Nr. 533/1923;“
  * § 4a Abs 6 Z 8: „die Internationale Anti-Korruptions-Akademie (IACA);“
  * § 4a Abs 6 Z 9: „die Diplomatische Akademie und vergleichbare Einrichtungen mit Sitz in einem Mitgliedstaat der Europäischen Union oder einem Staat, mit dem eine umfassende Amtshilfe besteht;“
  * § 4a Abs 6 Z 10: „Einrichtungen mit Sitz in einem Mitgliedstaat der Europäischen Union oder einem Staat, mit dem eine umfassende Amtshilfe besteht, wenn sie den in Z 5 bis 7 genannten vergleichbar sind und der Förderung, Erhaltung, Vermittlung und Dokumentation von Kunst und Kultur in Österreich dienen;“
  * § 4a Abs 6 Z 11: „das Hochkommissariat der Vereinten Nationen für Flüchtlinge (UNHCR);“
  * § 4a Abs 6 Z 12: „Freiwillige Feuerwehren unbeschadet ihrer rechtlichen Stellung und Landesfeuerwehrverbände;“
  * § 4a Abs 6 Z 13: „der Anerkennungsfonds für freiwilliges Engagement gemäß §§ 36 ff des Freiwilligengesetzes (FreiwG), BGBl. I Nr. 17/2012.“
  * § 4a Abs 7 Satz 1: „Für die Spendenbegünstigung gilt Folgendes:“
  * § 4a Abs 7 Z 1 Satz 1: „Zuwendungen an die in Abs. 3 genannten Einrichtungen sind nur abzugsfähig, wenn in der beim Finanzamt Österreich zu führenden Liste gemäß Abs. 5 Z 3 eine aufrechte Anerkennung als begünstigte Einrichtung ausgewiesen ist.“
  * § 4a Abs 7 Z 1 Satz 2: „Ein solcher Ausweis besteht ab dem in der Liste angegebenen Datum der Zuerkennung der Begünstigung (Abs. 5 Z 3) bis einschließlich dem in der Liste eingetragenen Datum des Widerrufs der Begünstigung (Abs. 5 Z 4).“
  * § 4a Abs 7 Z 2 Satz 1: „Mitgliedsbeiträge sind in Höhe der satzungsgemäß von ordentlichen Mitgliedern zu entrichtenden Beiträge nicht abzugsfähig.“
  * § 4a Abs 7 Z 2 Satz 2: „Bezieht ein Steuerpflichtiger steuerfreie pauschale Reiseaufwandsentschädigungen gemäß § 3 Abs. 1 Z 16c oder ein steuerfreies Freiwilligenpauschale gemäß § 3 Abs. 1 Z 42, sind damit zusammenhängende Zuwendungen an die gleiche Einrichtung insoweit nicht abzugsfähig.“
  * § 4a Abs 7 Z 3: „Zuwendungen an Rechtsträger gemäß § 1 Abs. 1 Publizistikförderungsgesetz 1984 (PubFG), BGBl. Nr. 369/1984, sind nicht abzugsfähig.“
  * § 4a Abs 7 Z 4 Satz 1: „Zuwendungen, denen in einem unmittelbaren wirtschaftlichen Zusammenhang eine Gegenleistung gegenübersteht, sind nur insoweit abzugsfähig, als der gemeine Wert der Zuwendung mindestens das Doppelte des Wertes der Gegenleistung beträgt.“
  * § 4a Abs 7 Z 4 Satz 2: „Der dem gemeinen Wert der Gegenleistung entsprechende Teil der Zuwendung ist nicht abzugsfähig.“
  * § 4a Abs 7 Z 5 Satz 1: „Werden Wirtschaftsgüter zugewendet, ist der gemeine Wert als Betriebsausgabe anzusetzen; der Restbuchwert ist nicht zusätzlich als Betriebsausgabe und der Teilwert nicht als Betriebseinnahme anzusetzen.“
  * § 4a Abs 7 Z 5 Satz 2: „Stille Reserven, die nach § 12 auf das zugewendete Wirtschaftsgut übertragen wurden, sind nachzuversteuern.“
  * § 4a Abs 7 Z 5a: „Abweichend von Z 5 ist bei der Zuwendung von Lebensmitteln sowie von nichtalkoholischen Getränken, die gemäß § 6 Abs. 1 Z 5a des Umsatzsteuergesetzes 1994 befreit sind, an Stelle des gemeinen Wertes der Buchwert im Zeitpunkt der Zuwendung als Betriebsausgabe anzusetzen.“
  * § 4a Abs 7 Z 6: „Zuwendungen an in Abs. 6 Z 2 und 12 genannte Einrichtungen sind nicht abzugsfähig, wenn sie durch eine Körperschaft im Sinne des § 1 Abs. 2 KStG 1988 erfolgen, die mit der Trägerkörperschaft dieser Einrichtung wirtschaftlich verbunden ist.“
  * § 4a Abs 7 Z 7 Satz 1: „Die Zuwendung ist auf Verlangen der Abgabenbehörde durch Vorlage eines Beleges (§ 18 Abs. 1 Z 7) nachzuweisen.“
  * § 4a Abs 7 Z 7 Satz 2: „Auf Verlangen des Zuwendenden hat der Empfänger der Zuwendung eine Spendenbestätigung (§ 18 Abs. 1 Z 7) auszustellen.“
  * § 4a Abs 7 Z 7 Satz 3: „(____________________ Anm. 1: vgl. BGBl. II Nr. 104/2024)“
* **§ 4b EStG 1988:**
  * § 4b Abs 1 Satz 1: „Zuwendungen aus dem Betriebsvermögen zum Zweck der ertragsbringenden Vermögensausstattung an privatrechtliche Stiftungen oder an damit vergleichbare Vermögensmassen (Stiftungen), die die Voraussetzungen nach den §§ 34 bis 47 BAO erfüllen und begünstigte Zwecke gemäß § 4a Abs. 2 verfolgen, gelten nach Maßgabe der folgenden Bestimmungen als Betriebsausgaben:“
  * § 4b Abs 1 Z 1: „Im Wirtschaftsjahr sind Zuwendungen insoweit abzugsfähig, als sie 10% des Gewinnes vor Berücksichtigung von Zuwendungen gemäß § 4a und § 4c und vor Berücksichtigung eines Gewinnfreibetrages nicht übersteigen.“
  * § 4b Abs 1 Z 2: „Soweit eine Berücksichtigung als Betriebsausgabe gemäß Z 1 nicht in Betracht kommt, kann die Zuwendung gemäß § 18 Abs. 1 Z 8 als Sonderausgabe berücksichtigt werden.“
  * § 4b Abs 1 Z 3: „Soweit eine Berücksichtigung einer Zuwendung gemäß Z 1 und 2 nicht in Betracht kommt, kann diese Zuwendung auf Antrag in den folgenden neun Veranlagungszeiträumen zusammen mit Zuwendungen des jeweiligen Jahres nach Maßgabe der Z 1 bis 2 abgezogen werden.“
  * § 4b Abs 1 Z 4: „Zuwendungen an Rechtsträger gemäß § 1 Abs. 1 PubFG sind nicht abzugsfähig.“
  * § 4b Abs 1 Z 5: „Zum Zeitpunkt der Zuwendung muss die Anerkennung als begünstigte Einrichtung aus der Liste gemäß § 4a Abs. 5 Z 3 hervorgehen.“
  * § 4b Abs 1 Z 6: „Erfolgt die Zuwendung zu einem Zeitpunkt, zu dem die Stiftung oder deren Vorgängerorganisation nicht bereits seit mindestens einem zwölf Monate umfassenden Wirtschaftsjahr ununterbrochen im Wesentlichen unmittelbar begünstigten Zwecken gemäß § 4a Abs. 2 gedient hat, gilt die Zuwendung abweichend von Z 5 dennoch als Betriebsausgabe, wenn die Voraussetzungen für die Aufnahme der Stiftung in die in § 4a Abs. 5 Z 3 genannte Liste nach Ablauf von mindestens einem zwölf Monate umfassenden Wirtschaftsjahr ab ihrer Errichtung vorliegen.“
  * § 4b Abs 2 Satz 1: „Die Stiftung ist verpflichtet, die Erträge aus der Verwaltung der zugewendeten Vermögenswerte spätestens mit Ablauf des siebten Jahres nach dem Kalenderjahr des Zuflusses dieser Erträge ausschließlich für die in der Rechtsgrundlage angeführten begünstigten Zwecke gemäß § 4a Abs. 2 zu verwenden.“
  * § 4b Abs 2 Satz 2: „Als Verwendung für diese Zwecke gilt auch die Einstellung der jährlichen Erträge in eine Rücklage im Ausmaß“
  * § 4b Abs 2 Z 1: „von höchstens 80% in den ersten fünf Wirtschaftsjahren ab der Gründung der Stiftung und“
  * § 4b Abs 2 Z 2: „ansonsten von höchstens 50%.“
  * § 4b Abs 3: „Eine Verwendung der zugewendeten Vermögenswerte unmittelbar für die in der Rechtsgrundlage angeführten begünstigten Zwecke ist bis Ablauf des der Zuwendung zweitfolgenden Kalenderjahres nur bis zu einer Höhe von 50% zulässig.“
  * § 4b Abs 4 Satz 1: „Die Stiftung hat einen Zuschlag zur Körperschaftsteuer in Höhe von 30% der zugewendeten abzugsfähigen Beträge oder des abzugsfähigen gemeinen Wertes der zugewendeten Wirtschaftsgüter zu entrichten, wenn sie“
  * § 4b Abs 4 Z 1: „entgegen Abs. 1 Z 6 die Voraussetzungen für die Aufnahme in die in § 4a Abs. 5 Z 3 genannte Liste nach Ablauf von einem zwölf Monate umfassenden Wirtschaftsjahr ab ihrer Errichtung nicht erfüllt oder“
  * § 4b Abs 4 Z 2: „die zugewendeten Vermögenswerte entgegen Abs. 3 verwendet oder“
  * § 4b Abs 4 Z 3: „innerhalb von fünf Jahren nach dem Zeitpunkt der Zuwendung in der in § 4a Abs. 5 Z 3 genannten Liste als nicht mehr begünstigt ausgewiesen wird.“
  * § 4b Abs 5: „Ist der auf Grund von Abs. 4 Z 1 vorgeschriebene Betrag bei der Stiftung nicht einbringlich, gilt die Nichtaufnahme in die in § 4a Abs. 5 Z 3 genannte Liste für den Zuwendenden als rückwirkendes Ereignis im Sinne des § 295a BAO.“
* **§ 4c EStG 1988:**
  * § 4c Abs 1 Satz 1: „Freigebige Zuwendungen aus dem Betriebsvermögen an die Innovationsstiftung für Bildung gemäß § 1 ISBG sowie an deren Substiftungen gemäß § 4 Abs. 5 ISBG zur Förderung ihrer Tätigkeiten gemäß § 3 Abs. 1 und 2 ISBG oder zum Zweck der ertragsbringenden Vermögensausstattung gelten als Betriebsausgaben, wobei folgende Höchstbeträge zu berücksichtigen sind:“
  * § 4c Abs 1 Z 1 Satz 1: „Bis zu einem Gewinn vor Berücksichtigung von Zuwendungen gemäß § 4a und § 4b und vor Berücksichtigung eines Gewinnfreibetrages von höchstens 5 Millionen Euro beträgt der Höchstbetrag 500 000 Euro.“
  * § 4c Abs 1 Z 1 Satz 2: „Durch die Berücksichtigung der Zuwendung darf kein Verlust entstehen.“
  * § 4c Abs 1 Z 2: „Bei einem Gewinn vor Berücksichtigung von Zuwendungen gemäß § 4a und § 4b und vor Berücksichtigung eines Gewinnfreibetrages von mehr als 5 Millionen Euro beträgt der Höchstbetrag 10 % dieses Gewinnes.“
  * § 4c Abs 1 Z 3: „§ 4b Abs. 1 Z 3 gilt in Bezug auf Zuwendungen zum Zweck der ertragsbringenden Vermögensausstattung sinngemäß.“
  * § 4c Abs 1 Schlussteil Satz 1: „Werden Wirtschaftsgüter zugewendet, ist der gemeine Wert als Betriebsausgabe anzusetzen; der Restbuchwert ist nicht zusätzlich als Betriebsausgabe und der Teilwert nicht als Betriebseinnahme anzusetzen.“
  * § 4c Abs 1 Schlussteil Satz 2: „Stille Reserven, die nach § 12 auf das zugewendete Wirtschaftsgut übertragen wurden, sind nachzuversteuern.“
  * § 4c Abs 1 Schlussteil Satz 3: „Soweit Zuwendungen die angeführten Höchstgrenzen übersteigen, können diese nach Maßgabe des § 18 Abs. 1 Z 9 als Sonderausgabe abgesetzt werden.“
  * § 4c Abs 2: „Wird Betriebsvermögen zur ertragsbringenden Vermögensausstattung zugewendet, ist § 4b Abs. 2 sinngemäß anzuwenden.“
* **§ 4d EStG 1988:**
  * § 4d Abs 1 Satz 1: „Betriebsausgaben sind Zuwendungen an eine Privatstiftung, die nach der Stiftungsurkunde und der tatsächlichen Geschäftsführung ausschließlich und unmittelbar dem Betriebszweck des stiftenden Unternehmers oder auch mit diesem verbundener Konzernunternehmen dient (Unternehmenszweckförderungsstiftung).“
  * § 4d Abs 1 Satz 2: „Verteilt die Privatstiftung die Zuwendungen gemäß § 13 Abs. 1 Z 1 lit. b des Körperschaftsteuergesetzes 1988, sind die Zuwendungen gemäß dieser Verteilung abzugsfähig.“
  * § 4d Abs 2 Satz 1: „Zuwendungen an eine Privatstiftung, die nach der Stiftungsurkunde und der tatsächlichen Geschäftsführung der Unterstützung von Arbeitnehmern gemäß Abs. 5 Z 2 dient (Arbeitnehmerförderungsstiftung), sind nach Maßgabe der folgenden Bestimmungen Betriebsausgaben:“
  * § 4d Abs 2 Z 1 Satz 1: „Die Zuwendungen sind nur in dem in § 4 Abs. 4 Z 2 lit. b genannten Ausmaß abzugsfähig.“
  * § 4d Abs 2 Z 1 Satz 2: „Verteilt die Privatstiftung die nicht unter § 6 Abs. 4 des Körperschaftsteuergesetzes 1988 fallenden Zuwendungen gemäß § 13 Abs. 1 Z 1 lit. b des Körperschaftsteuergesetzes 1988, sind die Zuwendungen gemäß dieser Verteilung abzugsfähig.“
  * § 4d Abs 2 Z 2: „Der Kreis der Begünstigten der Privatstiftung ist in der Stiftungs(zusatz)urkunde genau bezeichnet und beschränkt sich auf Arbeitnehmer und deren Angehörigen gemäß Abs. 5 Z 2 und 3 sowie Personen, deren Gehälter und sonstige Vergütungen jeder Art für ihre Tätigkeit im Betrieb unter die Einkünfte aus sonstiger selbständiger Arbeit im Sinne des § 22 Z 2 fallen.“
  * § 4d Abs 2 Z 3: „Die ausschließliche und unmittelbare Verwendung des Vermögens und der Einkünfte der Privatstiftung ist durch die Stiftungsurkunde und tatsächlich dauernd für Zwecke der Unterstützung der Arbeitnehmer und deren Angehörigen gemäß Abs. 5 Z 2 und 3 gesichert.“
  * § 4d Abs 2 Z 4: „Die dem Kreis der Begünstigten angehörenden Personen sind nicht zu laufenden Beiträgen oder zu sonstigen Zuschüssen verpflichtet.“
  * § 4d Abs 2 Z 5: „Die Stiftungsurkunde sieht vor, dass das Vermögen bei Auflösung der Privatstiftung nur den Begünstigten zufällt und bei Fehlen von Begünstigten nur für gemeinnützige, mildtätige oder kirchliche Zwecke im Sinne der Bundesabgabenordnung verwendet werden darf.“
  * § 4d Abs 3 Satz 1: „Zuwendungen an eine Privatstiftung, die nach der Stiftungsurkunde und der tatsächlichen Geschäftsführung ausschließlich und unmittelbar der Weitergabe von Beteiligungserträgen im Sinne des § 10 Abs. 1 des Körperschaftsteuergesetzes 1988 aus Beteiligungen an Arbeitgebergesellschaften gemäß Abs. 5 Z 1 an die Begünstigten dient (Belegschaftsbeteiligungsstiftung), sind nach Maßgabe der folgenden Bestimmungen Betriebsausgaben:“
  * § 4d Abs 3 Z 1 Satz 1: „Die Zuwendungen sind nur insoweit abzugsfähig, als es sich“
  * § 4d Abs 3 Z 1 Strich 1: „um Beteiligungen an Arbeitgebergesellschaften gemäß Abs. 5 Z 1oder“
  * § 4d Abs 3 Z 1 Strich 2: „um den für die Anschaffung solcher Beteiligungen notwendigen Geldbetrag, oder“
  * § 4d Abs 3 Z 1 Strich 3: „um Aufwendungen für die Gründung und die laufende Betriebsführung der Stiftung handelt.“
  * § 4d Abs 3 Z 1 Schlussteil: „Verteilt die Privatstiftung die Zuwendungen gemäß § 13 Abs. 1 Z 1 lit. b des Körperschaftsteuergesetzes 1988, sind die Zuwendungen gemäß dieser Verteilung abzugsfähig.“
  * § 4d Abs 3 Z 2 Satz 1: „Stifter laut der Stiftungsurkunde können nur die Arbeitgebergesellschaften gemäß Abs. 5 Z 1 und die innerbetrieblich bestehende gesetzliche Arbeitnehmervertretung sein.“
  * § 4d Abs 3 Z 2 Satz 2: „Bei der Errichtung der Stiftung ist die Zustimmung jenes Organs der Arbeitnehmerschaft gemäß § 40 Arbeitsverfassungsgesetz, welches die größtmögliche Anzahl der Arbeitnehmer repräsentiert, einzuholen.“
  * § 4d Abs 3 Z 2 Satz 3: „Bestehen keine gesetzlichen Arbeitnehmervertretungen ist die Zustimmung der jeweiligen zuständigen kollektivvertragsfähigen Gewerkschaft einzuholen.“
  * § 4d Abs 3 Z 3 Satz 1: „Der Kreis der Begünstigten und Letztbegünstigten der Privatstiftung ist in der Stiftungs(zusatz)urkunde genau bezeichnet und umfasst ausschließlich alle Arbeitnehmer und gegebenenfalls deren Angehörige gemäß Abs. 5 Z 2 und 3 oder bestimmte Gruppen von diesen.“
  * § 4d Abs 3 Z 3 Satz 2: „Abweichend davon kann die Stiftungsurkunde vorsehen, dass nach Ablauf von 99 Jahren ab Errichtung der Stiftung der Stifter Letztbegünstigter sein kann.“
  * § 4d Abs 3 Z 3 Satz 3: „Sind bei Auflösung der Privatstiftung keine Letztbegünstigten vorhanden, darf das Vermögen nach der Stiftungsurkunde nur für gemeinnützige, mildtätige oder kirchliche Zwecke im Sinne der Bundesabgabenordnung verwendet werden.“
  * § 4d Abs 3 Z 4 Satz 1: „Die Weiterleitung der Beteiligungserträge der Privatstiftung im Wirtschaftsjahr des Zuflusses ist in der Stiftungs(zusatz)urkunde ausdrücklich festgehalten.“
  * § 4d Abs 3 Z 4 Satz 2: „Zum Zweck der Glättung der Zuwendungen über einen mehrjährigen Zeitraum kann auch eine teilweise Weiterleitung der Beteiligungserträge vorgesehen werden.“
  * § 4d Abs 4 Satz 1: „Zuwendungen an eine Privatstiftung, die gemäß den Bestimmungen der Z 1 der gemeinsamen Verwahrung und Verwaltung von Mitarbeiterkapitalbeteiligungen dient (Mitarbeiterbeteiligungsstiftung), sind nach Maßgabe der Z 2 bis 4 Betriebsausgaben.“
  * § 4d Abs 4 Z 1 Satz 1: „Die Privatstiftung dient nach der Stiftungsurkunde und der tatsächlichen Geschäftsführung ausschließlich und unmittelbar“
  * § 4d Abs 4 Z 1 Strich 1: „der unentgeltlichen oder verbilligten Abgabe von Aktien an Arbeitgebergesellschaften gemäß Abs. 5 Z 1 an die Begünstigten,“
  * § 4d Abs 4 Z 1 Strich 2: „der treuhändigen Verwahrung und Verwaltung von Aktien der Begünstigten,“
  * § 4d Abs 4 Z 1 Strich 3: „der einheitlichen Ausübung der von den Begünstigten übertragenen, mit den treuhändig verwahrten und verwalteten Aktien verbundenen, Stimmrechte und“
  * § 4d Abs 4 Z 1 Strich 4: „dem Erwerb und dem vorübergehenden Halten von Aktien an den Arbeitgebergesellschaften gemäß Abs. 5 Z 1 über einen mehrjährigen Zeitraum bis zu einem Anteil von 10% der Stimmrechte zum Zweck der unentgeltlichen oder verbilligten Abgabe an die Begünstigten, wobei die Abgabe planmäßig erfolgen muss.“
  * § 4d Abs 4 Z 2 Satz 1: „Die Zuwendungen sind nur insoweit abzugsfähig, als es sich“
  * § 4d Abs 4 Z 2 Strich 1: „um Aktien an Arbeitgebergesellschaften gemäß Abs. 5 Z 1, oder“
  * § 4d Abs 4 Z 2 Strich 2: „um den für die Anschaffung solcher Aktien notwendigen Geldbetrag, oder“
  * § 4d Abs 4 Z 2 Strich 3: „um den für die Abdeckung der Gründungsaufwendungen und der laufenden Aufwendungen der Privatstiftung notwendigen Geldbetrag, oder“
  * § 4d Abs 4 Z 2 Strich 4: „um den für die Abdeckung der Aufwendungen für die treuhändige Verwahrung und Verwaltung der Aktien der Begünstigten notwendigen Geldbetrag handelt.“
  * § 4d Abs 4 Z 2 Schlussteil: „Werden Aktien der Privatstiftung zugewendet, die nicht im selben Kalenderjahr gemäß § 3 Abs. 1 Z 15 lit. c unentgeltlich oder verbilligt an die Begünstigten abgegeben werden, ist die Zuwendung auf das Zuwendungsjahr und die folgenden neun Wirtschaftsjahre gleichmäßig verteilt als Betriebsausgaben abzusetzen.“
  * § 4d Abs 4 Z 3 Satz 1: „Stifter können nur Arbeitgebergesellschaften gemäß Abs. 5 Z 1 und die jeweilige innerbetrieblich bestehende gesetzliche Arbeitnehmervertretung sein.“
  * § 4d Abs 4 Z 3 Satz 2: „Bei der Errichtung der Stiftung ist die Zustimmung jenes Organs der Arbeitnehmerschaft gemäß § 40 Arbeitsverfassungsgesetz, welches die größtmögliche Anzahl der Arbeitnehmer repräsentiert, einzuholen.“
  * § 4d Abs 4 Z 3 Satz 3: „Bestehen keine gesetzlichen Arbeitnehmervertretungen ist die Zustimmung der jeweiligen zuständigen kollektivvertragsfähigen Gewerkschaft einzuholen.“
  * § 4d Abs 4 Z 4 Satz 1: „Der Kreis der Begünstigten und Letztbegünstigten der Privatstiftung ist in der Stiftungs(zusatz)urkunde genau bezeichnet und umfasst ausschließlich alle Arbeitnehmer und gegebenenfalls deren Angehörige gemäß Abs. 5 Z 2 und 3 oder bestimmte Gruppen von diesen.“
  * § 4d Abs 4 Z 4 Satz 2: „Abweichend davon kann die Stiftungsurkunde vorsehen, dass nach Ablauf von 99 Jahren ab Errichtung der Stiftung der Stifter Letztbegünstigter sein kann.“
  * § 4d Abs 4 Z 4 Satz 3: „Sind bei Auflösung der Privatstiftung keine Letztbegünstigten vorhanden, darf das Vermögen nach der Stiftungsurkunde nur für gemeinnützige, mildtätige oder kirchliche Zwecke im Sinne der Bundesabgabenordnung verwendet werden.“
  * § 4d Abs 4 Schlussteil Satz 1: „Mitarbeiterbeteiligungsstiftungen haben dem Bundesminister für Finanzen für jedes Kalenderjahr Informationen zu übermitteln, die insbesondere die Anzahl der gehaltenen und der verwalteten Aktien, der begünstigten Arbeitnehmer und deren Angehörige sowie der unentgeltlich oder verbilligt weitergegebenen Aktien betreffen.“
  * § 4d Abs 4 Schlussteil Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, die Art der Übermittlung und die Spezifikationen (Form, Struktur und Inhalt) der zu übermittelnden Informationen im Wege einer Verordnung näher zu bestimmen.“
  * § 4d Abs 5 Satz 1: „Für betriebliche Privatstiftungen im Sinne der Abs. 2 bis 4 gelten folgende Begriffsbestimmungen:“
  * § 4d Abs 5 Z 1 Satz 1: „Arbeitgebergesellschaften … sind die Gesellschaft, die Arbeitgeber der Begünstigten ist, sowie mit dieser“
  * § 4d Abs 5 Z 1 Strich 1: „verbundene Konzernunternehmen oder“
  * § 4d Abs 5 Z 1 Strich 2: „im Rahmen eines Sektors gesellschaftsrechtlich verbundene Unternehmen oder“
  * § 4d Abs 5 Z 1 Strich 3: „in einem Haftungsverbund gemäß § 30 Abs. 2a Bankwesengesetz befindliche Unternehmen.“
  * § 4d Abs 5 Z 2: „Arbeitnehmer … sind die Arbeitnehmer oder ehemalige Arbeitnehmer der Arbeitgebergesellschaften im Sinne der Z 1.“
  * § 4d Abs 5 Z 3: „Angehörige … von Arbeitnehmern im Sinne der Z 2 sind deren (Ehe-)Partner und Kinder.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt im Rechtsinformationssystem (Justiz) am 15. Dezember 2026, jeweils die ersten zehn Treffer. VwGH und VfGH: nicht abgefragt. Zu §§ 4a bis 4d: Ein Ergebnis von null Treffern heißt nur: Unter dieser Norm ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.

## Spannungen

Keine belegten Spannungen. Wortlautfragen stehen unter den Befunden.

## Befunde

* **Grenzfälle der Zehn-Prozent-Grenze (`zehnProzent_grenze`, `verlust_kein_abzug`):** Bei Verlust oder Gewinn null ist nichts abzugsfähig.
* **Gegenleistung (`gegenleistung_grenze`):** § 4a Abs 7 Z 4 „insoweit“ ist als Schwelle gelesen (erst ab dem Doppelten der Gegenleistung ist der Überschuss abzugsfähig); der Wortlaut lässt auch eine andere Lesart zu.
* **Fünf Jahre (`fuenf_jahre_grenze`) und Rücklage (`ruecklage_grenze`):** Beide Grenzen sind beidseitig geprüft.

**Annahmen:** Beträge in Cent; abgerundet, wo das Gesetz zur Rundung schweigt. Die Aufnahme einer Körperschaft in die Liste ist Eingabe. Fristen: Zwei Jahre ab Rechtskraft und neun Monate nach dem Abschlussstichtag enden am gleichen Kalendertag (letzter Tag noch rechtzeitig, Klemmregel von `Datum.plusMonate`); 99 Jahre ab Errichtung: erst der Tag nach dem Jahrestag zählt als abgelaufen; die fünf vorangegangenen Kalenderjahre schließen das Prüfjahr selbst aus (dort offen). Rundung: Der Wortlaut sagt zur Rundung nichts; durchgehend wird abgerundet (ganzzahlige Division, Cent). Grenzfallsätze unterscheiden Ab- von Aufrundung.

## Mutationstest

Kein Mutant überlebt, keine Definition ohne Mutanten.

## Nicht modelliert

* @nicht-modelliert p4a/abs2: Begünstigte Zwecke (gemeinnützig nach § 35 BAO, mildtätig nach § 37 BAO, Forschung, Kunst und Erwachsenenbildung nach dem Universitätsgesetz): unbestimmte Rechtsbegriffe, die nur nach der Rechtsform und der Satzung der Körperschaft zu beurteilen sind; die Eingaben fehlen im Modell.
* @nicht-modelliert p4a/abs3: Aufzählung der Einrichtungen, die als Spendenempfänger in Betracht kommen (Körperschaften, Körperschaften öffentlichen Rechts, Einrichtungen von Gebietskörperschaften, vergleichbare ausländische Körperschaften); die Zuordnung hängt an Rechtsform und Beteiligungen und wird in der Liste des Finanzamts festgestellt.
* @nicht-modelliert p4a/abs4/satz1: Einleitungssatz zu Z 1 bis 3 der Voraussetzungen der Spendenbegünstigung.
* @nicht-modelliert p4a/abs4/z1: Voraussetzungen für Körperschaften nach Abs 3 Z 1, 2 und 4: Erfüllung der §§ 34 bis 47 BAO, ununterbrochene Zweckverfolgung seit mindestens einem Wirtschaftsjahr, wirtschaftliche Tätigkeiten; die Prüfung der Gemeinnützigkeit steht in der BAO und im Bescheid des Finanzamts, nicht in diesem Modul.
* @nicht-modelliert p4a/abs4/z2: Voraussetzungen für Körperschaften nach Abs 3 Z 3 und 4 (Satzungsinhalt, tatsächliche Geschäftsführung, Vermögensbindung): Tatsachen über die Körperschaft, die im Modell nicht eingegeben werden; keine Rechenregel.
* @nicht-modelliert p4a/abs4/z3/satz1: Einleitungssatz zu den Voraussetzungen lit a bis e für alle Körperschaften.
* @nicht-modelliert p4a/abs4/z3/lita: Glaubhaftmachung von Maßnahmen zur Datenübermittlung: Verfahrensvoraussetzung ohne Zahl oder Frist.
* @nicht-modelliert p4a/abs4/z3/litc: Vermögensbindung bei Auflösung der Körperschaft: Satzungsinhalt, der nicht gerechnet werden kann.
* @nicht-modelliert p4a/abs4/z3/lite: Verbot der systematischen Förderung strafbarer Handlungen (insbesondere Strafenbegleichung in nicht bloß untergeordnetem Ausmaß): Wertung ohne Zahl im Gesetz.
* @nicht-modelliert p4a/abs5/satz1: Einleitungssatz zu den Verfahrensregeln (Antrag, Aufrechterhaltung, Aberkennung).
* @nicht-modelliert p4a/abs5/z1: Antrag auf Zuerkennung: elektronisches Formular, Übermittlung durch Parteienvertreter über FinanzOnline, beizulegende Rechtsgrundlage, Format durch Verordnung; Verfahrensvorschrift ohne Rechenregel.
* @nicht-modelliert p4a/abs5/z2: Pflicht zur Bestätigung durch den Wirtschaftsprüfer bei Abschlussprüfungspflicht (Satz 1), sinngemäße Geltung von § 275 UGB (Satz 2), Übermittlung der geänderten und erstmaligen Rechtsgrundlage (Satz 4 und 5): Verfahrens- und Nachweispflichten ohne Zahl; die Neun-Monats-Frist des Satzes 3 ist in `bestaetigungRechtzeitig` gerechnet.
* @nicht-modelliert p4a/abs5/z3: Bescheid des Finanzamts über die erstmalige Zuerkennung, Aufnahme in die Liste und deren Veröffentlichung: Verwaltungsakt; die Wirkung (aufrechte Anerkennung) steht in `AustrianLawLean.EStG.Spendenabzug.aufrechteAnerkennung`.
* @nicht-modelliert p4a/abs5/z4: Widerruf bei Wegfall der Voraussetzungen oder Unterbleiben der Meldungen nach angemessener Nachfrist und Eintragung in die Liste: Verwaltungsakt ohne Rechenregel; die Wirkung des Eintrags steht in `AustrianLawLean.EStG.Spendenabzug.aufrechteAnerkennung`.
* @nicht-modelliert p4a/abs5/z5/satz1: Aufschiebende Wirkung der Beschwerde gegen den Widerruf auf Antrag: Verfahrensvorschrift.
* @nicht-modelliert p4a/abs5/z5/satz2: Keine aufschiebende Wirkung bei fehlender hinreichender Erfolgsaussicht: Wertung des Gerichts, ohne Zahl.
* @nicht-modelliert p4a/abs5/z6: Eingeschränkte Neuzuerkennung nach Widerruf wegen Wegfalls bestimmter Voraussetzungen (Frist nach Abs 4 Z 1 lit b); Verweis auf Rechtskraftgeschehen außerhalb des Modells.
* @nicht-modelliert p4a/abs6: Liste von Einrichtungen, die jedenfalls begünstigt sind (Universitäten, Fachhochschulen, Museen, Feuerwehren und andere, Z 1 bis 13): Zugehörigkeit zu einer Rechtsform oder gesetzlich errichteten Einrichtung; sie wird nicht durch eine Rechnung entschieden, und eine Aufzählung von Namen ergäbe keinen prüfbaren Satz.
* @nicht-modelliert p4a/abs7/satz1: Einleitungssatz zu den Z 1 bis 7 der Abzugsvoraussetzungen.
* @nicht-modelliert p4a/abs7/z2/satz2: Zusammenhang mit steuerfreien pauschalen Reiseaufwandsentschädigungen und Freiwilligenpauschale (§ 3 Abs 1 Z 16c und Z 42): Der Zusammenhang ist eine Tatsachenfrage; § 3 steht nicht in diesem Paket.
* @nicht-modelliert p4a/abs7/z3: Zuwendungen an Rechtsträger nach dem Publizistikförderungsgesetz sind nicht abzugsfähig: Zugehörigkeit des Empfängers zu diesem Gesetz ist Eingabe ohne Rechenregel.
* @nicht-modelliert p4a/abs7/z5/satz2: Nachversteuerung stiller Reserven, die nach § 12 auf das zugewendete Wirtschaftsgut übertragen wurden: Der Betrag ist die übertragene stille Reserve; die Rechnung der Übertragung steht in `AustrianLawLean.EStG.Gewinnfreibetrag.uebertragbarCent`, die Nachversteuerung selbst ist hier nur zitiert.
* @nicht-modelliert p4a/abs7/z6: Zuwendungen an die in Abs 6 Z 2 und 12 genannten Einrichtungen sind nicht abzugsfähig, wenn eine wirtschaftlich verbundene Körperschaft zuwendet; Verbundenheit ist eine Wertung ohne Zahl.
* @nicht-modelliert p4a/abs7/z7: Nachweis durch Beleg und Spendenbestätigung (Verweis auf § 18 Abs 1 Z 7): Beweis- und Bestätigungspflicht ohne Rechenregel; Z 7 Satz 3 ist ein Fußnotenverweis.
* @nicht-modelliert p4b/abs1/z2: Rest als Sonderausgabe nach § 18 Abs 1 Z 8 absetzbar: Die Höhe der Sonderausgabe regelt § 18 (nicht in diesem Paket); der übersteigende Teil steht in `AustrianLawLean.EStG.Spendenabzug.uebersteigendCent`.
* @nicht-modelliert p4b/abs1/z4: Zuwendungen an Rechtsträger nach dem Publizistikförderungsgesetz sind nicht abzugsfähig (wie § 4a Abs 7 Z 3).
* @nicht-modelliert p4b/abs1/z5: Voraussetzung der aufrechten Anerkennung aus der Liste zum Zeitpunkt der Zuwendung (Verweis auf § 4a Abs 5 Z 3); die Prüfung steht in `AustrianLawLean.EStG.Spendenabzug.aufrechteAnerkennung`.
* @nicht-modelliert p4b/abs1/z6: Ausnahme von Z 5 für Stiftungen, die noch nicht ein Wirtschaftsjahr bestanden haben, wenn die Voraussetzungen der Listenaufnahme nach Ablauf eines Wirtschaftsjahres vorliegen: rückwirkende Beurteilung von Tatsachen über die Stiftung; die Eingabe fehlt im Modell.
* @nicht-modelliert p4b/abs4/z1: Voraussetzung des Zuschlags: Stiftung erfüllt die Voraussetzungen der Listenaufnahme nach Ablauf eines Wirtschaftsjahres ab Errichtung nicht (Tatsache über die Stiftung); die Höhe des Zuschlags steht in `AustrianLawLean.EStG.Spendenabzug.zuschlagStiftungCent`.
* @nicht-modelliert p4b/abs4/z2: Voraussetzung des Zuschlags: Vermögenswerte werden entgegen Abs 3 verwendet (Tatsache über die Stiftung); die Prüfung der 50-Prozent-Grenze steht in `AustrianLawLean.EStG.Spendenabzug.unmittelbareVerwendungZulaessig`.
* @nicht-modelliert p4b/abs5: Rückwirkendes Ereignis nach § 295a BAO beim Zuwendenden, wenn der Zuschlag bei der Stiftung nicht einbringlich ist: Abgabenverfahrensrecht außerhalb des Einkommensteuerrechts.
* @nicht-modelliert p4c/abs1/z3: Sinngemäße Geltung von § 4b Abs 1 Z 3 (Vortrag auf neun Folgejahre) für die Vermögensausstattung; die Rechnung steht in `AustrianLawLean.EStG.Spendenabzug.vortragMoeglich`.
* @nicht-modelliert p4c/abs1/s1/satz1: Zugewendete Wirtschaftsgüter: gemeiner Wert als Betriebsausgabe, kein zusätzlicher Restbuchwert, Teilwert nicht als Betriebseinnahme; die Rechnung ist wie bei § 4a Abs 7 Z 5 (`AustrianLawLean.EStG.Spendenabzug.wirtschaftsgutBetriebsausgabeCent`), nur ohne die Ausnahme für Lebensmittel.
* @nicht-modelliert p4c/abs1/s1/satz2: Nachversteuerung stiller Reserven nach § 12, wie § 4a Abs 7 Z 5 Satz 2 (siehe dort).
* @nicht-modelliert p4c/abs2: Sinngemäße Geltung von § 4b Abs 2 (Verwendung der Erträge einer Stiftung): Tatsachen über die Stiftung; die Rücklagengrenzen stehen in `AustrianLawLean.EStG.Spendenabzug.ruecklageHoechstProzent`.
* @nicht-modelliert p4d/abs1: Unternehmenszweckförderungsstiftung: Betriebsausgaben sind Zuwendungen an eine Privatstiftung, die nach Urkunde und tatsächlicher Geschäftsführung ausschließlich und unmittelbar dem Betriebszweck dient, verteilt nach § 13 Abs 1 Z 1 lit b KStG: Wertungen ohne Zahl; die Verteilung nach dem Körperschaftsteuergesetz steht nicht in diesem Paket.
* @nicht-modelliert p4d/abs2: Arbeitnehmerförderungsstiftung: Abzugsausmaß nach § 4 Abs 4 Z 2 lit b, Kreis der Begünstigten und Verwendung des Vermögens laut Urkunde; Tatsachen über die Stiftung und Verweis auf § 4, der nicht in diesem Paket steht.
* @nicht-modelliert p4d/abs3: Belegschaftsbeteiligungsstiftung: Abzugsvoraussetzungen (Beteiligungen an Arbeitgebergesellschaften, Stifter, Zustimmung der Arbeitnehmervertretung, Kreis der Begünstigten, Weiterleitung der Erträge) sind Tatsachen über die Stiftungsurkunde; keine Zahl und keine Frist, die zu rechnen wäre.
* @nicht-modelliert p4d/abs4/satz1: Einleitungssatz zur Mitarbeiterbeteiligungsstiftung.
* @nicht-modelliert p4d/abs4/z1/satz1: Zweckbestimmung der Mitarbeiterbeteiligungsstiftung nach Urkunde und tatsächlicher Geschäftsführung (Einleitungssatz zu den vier Strichen).
* @nicht-modelliert p4d/abs4/z1/strich1: Zweckbestimmung: unentgeltliche oder verbilligte Abgabe von Aktien an die Begünstigten (Tatsache über die Stiftung).
* @nicht-modelliert p4d/abs4/z1/strich2: Zweckbestimmung: treuhändige Verwahrung und Verwaltung von Aktien (Tatsache über die Stiftung).
* @nicht-modelliert p4d/abs4/z1/strich3: Zweckbestimmung: einheitliche Ausübung der Stimmrechte (Tatsache über die Stiftung).
* @nicht-modelliert p4d/abs4/z2/satz1: Einleitungssatz: Zuwendungen sind nur insoweit abzugsfähig, als es sich um die in den vier Strichen genannten Gegenstände handelt.
* @nicht-modelliert p4d/abs4/z2/strich1: Abzugsfähig: Aktien an Arbeitgebergesellschaften (Art des zugewendeten Gegenstands; Tatsache).
* @nicht-modelliert p4d/abs4/z2/strich2: Abzugsfähig: für die Anschaffung solcher Aktien notwendiger Geldbetrag (Notwendigkeit ist eine Wertung ohne Zahl).
* @nicht-modelliert p4d/abs4/z2/strich3: Abzugsfähig: für Gründungsaufwendungen und laufende Aufwendungen notwendiger Geldbetrag (Notwendigkeit ist eine Wertung ohne Zahl).
* @nicht-modelliert p4d/abs4/z2/strich4: Abzugsfähig: für die treuhändige Verwahrung und Verwaltung der Aktien notwendiger Geldbetrag (Notwendigkeit ist eine Wertung ohne Zahl).
* @nicht-modelliert p4d/abs4/z3: Stifter, Zustimmung der Arbeitnehmerschaft und der zuständigen Gewerkschaft bei der Errichtung: Tatsachen über die Errichtung der Stiftung ohne Zahl und Frist.
* @nicht-modelliert p4d/abs4/z4: Kreis der Begünstigten und Letztbegünstigten (Satz 1) und Verwendung des Vermögens bei Auflösung ohne Letztbegünstigte (Satz 3) sind Inhalt der Stiftungsurkunde und keine Rechnung; die 99-Jahres-Frist des Satzes 2 ist in `stifterAlsLetztbeguenstigterMoeglich` gerechnet.
* @nicht-modelliert p4d/abs4/s1: Jährliche Informationsübermittlung der Stiftung an das Bundesministerium für Finanzen und Verordnungsermächtigung: reine Meldepflicht.
* @nicht-modelliert p4d/abs5/satz1: Einleitungssatz zu den Begriffsbestimmungen.
* @nicht-modelliert p4d/abs5/z1: Begriffsbestimmung „Arbeitgebergesellschaften“ (Arbeitgeber, Konzern, Sektor, Haftungsverbund): Zugehörigkeit hängt an gesellschaftsrechtlichen Tatsachen, die nicht Eingabe des Modells sind.
* @nicht-modelliert p4d/abs5/z2: Begriffsbestimmung „Arbeitnehmer“ (auch ehemalige): Zuordnung zu den Arbeitgebergesellschaften, keine Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4a bis 4d EStG 1988 (Zuwendungen, 10-Prozent-Grenze, Stiftungen) | `zehnProzent_aufteilung`, `zehnProzent_grenze`, `verlust_kein_abzug`

namespace AustrianLawLean.EStG.Spendenabzug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Höchstgrenze zehn Prozent (§ 4a Abs 1, § 4b Abs 1 Z 1) -/

/-- Zehn Prozent des Gewinns vor Berücksichtigung der Zuwendungen nach § 4a, § 4b und § 4c und vor Berücksichtigung eines
    Gewinnfreibetrages, in Cent. Ein Gewinn unter null ergibt null (ein Verlust erlaubt keinen Abzug). Annahme: Die
    Berechnung rundet auf ganze Cent ab; der Wortlaut sagt zur Rundung nichts.
    @key p4a/abs1/s1/satz1
    @key p4b/abs1/z1 -/
def zehnProzentCent (gewinnVorZuwendungenCent : Int) : Nat := gewinnVorZuwendungenCent.toNat / 10

/-- Als Betriebsausgabe abzugsfähiger Teil der Zuwendung (Cent): die Zuwendung, soweit sie zehn Prozent des Gewinns nicht
    übersteigt. Die Voraussetzungen (begünstigte Einrichtung, Zweck, Liste) sind getrennt zu prüfen.
    @key p4a/abs1/satz1
    @key p4a/abs1/strich1
    @key p4a/abs1/strich2 -/
def abzugsfaehigCent (zuwendungCent : Nat) (gewinnVorZuwendungenCent : Int) : Nat :=
  min zuwendungCent (zehnProzentCent gewinnVorZuwendungenCent)

/-- Der die Höchstgrenze übersteigende Teil kann nach § 18 Abs 1 Z 7 als Sonderausgabe abgesetzt werden (Cent; ob und wie
    viel dort tatsächlich abgesetzt wird, regelt § 18 und steht nicht in diesem Modul).
    @key p4a/abs1/s1/satz2 -/
def uebersteigendCent (zuwendungCent : Nat) (gewinnVorZuwendungenCent : Int) : Nat :=
  zuwendungCent - abzugsfaehigCent zuwendungCent gewinnVorZuwendungenCent

/-- Betriebsausgabe und übersteigender Teil ergeben die Zuwendung. -/
theorem zehnProzent_aufteilung (z : Nat) (g : Int) : abzugsfaehigCent z g + uebersteigendCent z g = z := by
  unfold uebersteigendCent abzugsfaehigCent; omega

/-- Grenzfall: Eine Zuwendung von genau zehn Prozent des Gewinns ist voll abzugsfähig, ein Cent mehr geht in den übersteigenden
    Teil (Gewinn 100 000 Euro). -/
theorem zehnProzent_grenze :
    abzugsfaehigCent 1000000 10000000 = 1000000 ∧ uebersteigendCent 1000000 10000000 = 0 ∧
      abzugsfaehigCent 1000001 10000000 = 1000000 ∧ uebersteigendCent 1000001 10000000 = 1 := by decide

/-- Bei einem Verlust ist nichts abzugsfähig: die ganze Zuwendung übersteigt die Höchstgrenze. -/
theorem verlust_kein_abzug (z : Nat) (g : Int) (h : g ≤ 0) : abzugsfaehigCent z g = 0 := by
  unfold abzugsfaehigCent zehnProzentCent; omega

/-- Die Zuwendung ist genau dann voll abzugsfähig, wenn das Zehnfache der Zuwendung den Gewinn nicht übersteigt (für einen
    nicht negativen Gewinn). -/
theorem voll_abzugsfaehig_gdw (z : Nat) (g : Int) (h : 0 ≤ g) :
    uebersteigendCent z g = 0 ↔ 10 * (z : Int) ≤ g := by
  unfold uebersteigendCent abzugsfaehigCent zehnProzentCent; omega

/-- Mehr Gewinn erlaubt nie weniger Abzug. -/
theorem abzug_monoton_gewinn (z : Nat) {g g' : Int} (h : g ≤ g') :
    abzugsfaehigCent z g ≤ abzugsfaehigCent z g' ∧ abzugsfaehigCent 1000 5000 = 500 ∧ abzugsfaehigCent 1000 4999 = 499 := by
  refine ⟨?_, by decide, by decide⟩
  unfold abzugsfaehigCent zehnProzentCent; omega

/-! ## Abzugsvoraussetzungen (§ 4a Abs 4 Z 3 lit b, Abs 7) -/

/-- Die Verwaltungskosten, die mit der Verwendung der Spenden in Zusammenhang stehen (ohne die Kosten der
    Datenübermittlung), betragen höchstens 10 Prozent der Spendeneinnahmen. Erfüllt: `true`.
    @key p4a/abs4/z3/litb -/
def verwaltungskostenGrenzeEingehalten (verwaltungskostenCent spendeneinnahmenCent : Nat) : Bool :=
  decide (10 * verwaltungskostenCent ≤ spendeneinnahmenCent)

/-- Grenzfall: Verwaltungskosten von genau zehn Prozent genügen, ein Cent mehr nicht. -/
theorem verwaltungskosten_grenze :
    verwaltungskostenGrenzeEingehalten 100000 1000000 = true ∧
      verwaltungskostenGrenzeEingehalten 100001 1000000 = false := by decide

/-- Eine aufrechte Anerkennung in der Liste besteht ab dem Datum der Zuerkennung bis einschließlich dem Datum des Widerrufs
    (`none`: kein Widerruf eingetragen).
    @key p4a/abs7/z1/satz1
    @key p4a/abs7/z1/satz2 -/
def aufrechteAnerkennung (zuerkennung : Datum) (widerruf : Option Datum) (tagDerZuwendung : Datum) : Bool :=
  Datum.le zuerkennung tagDerZuwendung &&
    (match widerruf with
      | none => true
      | some w => Datum.le tagDerZuwendung w)

/-- Grenzfälle beidseitig: am Tag der Zuerkennung und am Tag des Widerrufs besteht die Anerkennung, am Tag davor und am Tag
    danach nicht. -/
theorem anerkennung_grenzfaelle :
    aufrechteAnerkennung ⟨2025, 3, 10⟩ (some ⟨2026, 6, 30⟩) ⟨2025, 3, 10⟩ = true ∧
      aufrechteAnerkennung ⟨2025, 3, 10⟩ (some ⟨2026, 6, 30⟩) ⟨2025, 3, 9⟩ = false ∧
      aufrechteAnerkennung ⟨2025, 3, 10⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 6, 30⟩ = true ∧
      aufrechteAnerkennung ⟨2025, 3, 10⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 7, 1⟩ = false ∧
      aufrechteAnerkennung ⟨2025, 3, 10⟩ none ⟨2030, 1, 1⟩ = true := by decide

/-- Mitgliedsbeiträge sind in Höhe der satzungsgemäß von ordentlichen Mitgliedern zu entrichtenden Beiträge nicht
    abzugsfähig. Als abzugsfähig kommt nur ein darüber hinausgehender Betrag in Betracht (Annahme: Der Wortlaut sagt nur
    „in Höhe der … Beiträge nicht abzugsfähig“; ein Überschuss ist damit nicht ausgeschlossen).
    @key p4a/abs7/z2/satz1 -/
def abzugsfaehigerMitgliedsbeitragCent (gezahltCent satzungsgemaessCent : Nat) : Nat := gezahltCent - satzungsgemaessCent

/-- Zuwendungen mit unmittelbar wirtschaftlich zusammenhängender Gegenleistung sind nur abzugsfähig, wenn der gemeine Wert
    der Zuwendung mindestens das Doppelte des Wertes der Gegenleistung beträgt; der dem gemeinen Wert der Gegenleistung
    entsprechende Teil ist nicht abzugsfähig. Lesart: „nur insoweit“ ist als Voraussetzung (Schwelle) gelesen, bei Erreichen
    der Schwelle ist der Wert der Gegenleistung abzuziehen.
    @key p4a/abs7/z4/satz1
    @key p4a/abs7/z4/satz2 -/
def abzugsfaehigNachGegenleistungCent (zuwendungWertCent gegenleistungWertCent : Nat) : Nat :=
  if 2 * gegenleistungWertCent ≤ zuwendungWertCent then zuwendungWertCent - gegenleistungWertCent else 0

/-- Grenzfall der Schwelle: Bei Zuwendung 200 und Gegenleistung 100 (genau das Doppelte) sind 100 abzugsfähig, bei Zuwendung
    199 gar nichts; ohne Gegenleistung ist alles abzugsfähig. -/
theorem gegenleistung_grenze :
    abzugsfaehigNachGegenleistungCent 20000 10000 = 10000 ∧ abzugsfaehigNachGegenleistungCent 19999 10000 = 0 ∧
      abzugsfaehigNachGegenleistungCent 5000 0 = 5000 := by decide

/-- Der abzugsfähige Betrag übersteigt nie die Zuwendung. -/
theorem gegenleistung_hoechstens_zuwendung (z g : Nat) : abzugsfaehigNachGegenleistungCent z g ≤ z := by
  unfold abzugsfaehigNachGegenleistungCent; split <;> omega

/-- Zugewendete Wirtschaftsgüter: Als Betriebsausgabe ist der gemeine Wert anzusetzen (der Restbuchwert nicht zusätzlich),
    bei Lebensmitteln und nichtalkoholischen Getränken, die nach § 6 Abs 1 Z 5a UStG 1994 befreit sind, der Buchwert im
    Zeitpunkt der Zuwendung (Cent).
    @key p4a/abs7/z5/satz1
    @key p4a/abs7/z5a -/
def wirtschaftsgutBetriebsausgabeCent (befreiteLebensmittel : Bool) (gemeinerWertCent buchwertCent : Nat) : Nat :=
  if befreiteLebensmittel then buchwertCent else gemeinerWertCent

/-- Befund: Lebensmittel werden zum Buchwert angesetzt, sonst zum gemeinen Wert (auch wenn der Buchwert höher ist). -/
theorem wirtschaftsgut_beispiele :
    wirtschaftsgutBetriebsausgabeCent true 5000 3000 = 3000 ∧ wirtschaftsgutBetriebsausgabeCent false 5000 3000 = 5000 ∧
      wirtschaftsgutBetriebsausgabeCent false 2000 3000 = 2000 := by decide

/-- Zuschlag zur Körperschaftsteuer von 20 Prozent der ab dem Tag des Widerrufsbescheids zugewendeten Beträge, wenn die
    Beschwerde gegen den Widerruf erfolglos bleibt (Cent, abgerundet).
    @key p4a/abs5/z5/satz3 -/
def zuschlagWiderrufCent (zugewendeteBetraegeCent : Nat) : Nat := zugewendeteBetraegeCent * 20 / 100

/-! ## Vermögensausstattung von Stiftungen (§ 4b) -/

/-- Abzug für Zuwendungen zur ertragsbringenden Vermögensausstattung (Abs 1 Z 1): wie bei § 4a zehn Prozent des Gewinns,
    aber vor Berücksichtigung der Zuwendungen nach § 4a und § 4c (Cent).
    @key p4b/abs1/satz1 -/
def stiftungAbzugCent (zuwendungCent : Nat) (gewinnVorZuwendungenCent : Int) : Nat :=
  abzugsfaehigCent zuwendungCent gewinnVorZuwendungenCent

/-- Die Zuwendung kann auf Antrag in den folgenden neun Veranlagungszeiträumen abgezogen werden (Abs 1 Z 3): Das Jahr muss
    nach dem Zuwendungsjahr liegen und darf höchstens das neunte Folgejahr sein.
    @key p4b/abs1/z3 -/
def vortragMoeglich (zuwendungsJahr abzugsJahr : Nat) : Bool :=
  decide (zuwendungsJahr < abzugsJahr ∧ abzugsJahr ≤ zuwendungsJahr + 9)

/-- Grenzfälle beidseitig: Im Zuwendungsjahr selbst gilt Z 1, im neunten Folgejahr ist der Vortrag noch möglich, im zehnten
    nicht mehr. -/
theorem vortrag_grenzfaelle :
    vortragMoeglich 2026 2026 = false ∧ vortragMoeglich 2026 2027 = true ∧ vortragMoeglich 2026 2035 = true ∧
      vortragMoeglich 2026 2036 = false := by decide

/-- Höchstsatz der Rücklage aus den jährlichen Erträgen in Prozent (Abs 2 Satz 2): 80 Prozent in den ersten fünf
    Wirtschaftsjahren ab der Gründung, ansonsten 50 Prozent. Das Wirtschaftsjahr der Gründung zählt als erstes.
    @key p4b/abs2/satz2
    @key p4b/abs2/z1
    @key p4b/abs2/z2 -/
def ruecklageHoechstProzent (wirtschaftsjahrNrSeitGruendung : Nat) : Nat :=
  if wirtschaftsjahrNrSeitGruendung ≤ 5 then 80 else 50

/-- Grenzfall: Im fünften Wirtschaftsjahr 80 Prozent, im sechsten 50 Prozent. -/
theorem ruecklage_grenze : ruecklageHoechstProzent 5 = 80 ∧ ruecklageHoechstProzent 6 = 50 ∧ ruecklageHoechstProzent 1 = 80 := by
  decide

/-- Verwendung der zugewendeten Vermögenswerte unmittelbar für die begünstigten Zwecke (Abs 3): Bis Ablauf des der Zuwendung
    zweitfolgenden Kalenderjahres ist sie nur bis zu 50 Prozent zulässig. `none`: Für spätere Jahre sagt Abs 3 nichts.
    @key p4b/abs3 -/
def unmittelbareVerwendungZulaessig (zuwendungsJahr verwendungsJahr anteilProzent : Nat) : Option Bool :=
  if verwendungsJahr ≤ zuwendungsJahr + 2 then some (decide (anteilProzent ≤ 50)) else none

/-- Grenzfälle: 50 Prozent im zweitfolgenden Jahr zulässig, 51 nicht; im drittfolgenden Jahr nicht geregelt. -/
theorem verwendung_grenzfaelle :
    unmittelbareVerwendungZulaessig 2026 2028 50 = some true ∧ unmittelbareVerwendungZulaessig 2026 2028 51 = some false ∧
      unmittelbareVerwendungZulaessig 2026 2029 100 = none := by decide

/-- Zuschlag zur Körperschaftsteuer der Stiftung: 30 Prozent der zugewendeten abzugsfähigen Beträge (Cent, abgerundet).
    @key p4b/abs4/satz1 -/
def zuschlagStiftungCent (abzugsfaehigeBetraegeCent : Nat) : Nat := abzugsfaehigeBetraegeCent * 30 / 100

/-- Wird die Stiftung innerhalb von fünf Jahren nach dem Zeitpunkt der Zuwendung in der Liste als nicht mehr begünstigt
    ausgewiesen, entsteht der Zuschlag (Z 3): Der Ausweis liegt höchstens fünf Jahre nach der Zuwendung.
    @key p4b/abs4/z3 -/
def nichtMehrBegruendetInnerhalbFuenfJahren (zuwendung ausweisNichtMehrBeguenstigt : Datum) : Bool :=
  Datum.le zuwendung ausweisNichtMehrBeguenstigt && Datum.le ausweisNichtMehrBeguenstigt (Datum.plusJahre zuwendung 5)

/-- Grenzfälle: Genau fünf Jahre nach der Zuwendung gilt noch als innerhalb, ein Tag später nicht. -/
theorem fuenf_jahre_grenze :
    nichtMehrBegruendetInnerhalbFuenfJahren ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = true ∧
      nichtMehrBegruendetInnerhalbFuenfJahren ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = false ∧
      nichtMehrBegruendetInnerhalbFuenfJahren ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true := by decide

/-! ## Innovationsstiftung für Bildung (§ 4c) -/

/-- Höchstbetrag der Zuwendungen (Cent) bei einem Gewinn vor Berücksichtigung der Zuwendungen nach § 4a und § 4b und vor
    Berücksichtigung eines Gewinnfreibetrages: Bis zu einem Gewinn von höchstens 5 Millionen Euro beträgt er 500 000 Euro,
    wobei durch die Zuwendung kein Verlust entstehen darf; bei mehr als 5 Millionen Euro zehn Prozent des Gewinns.
    @key p4c/abs1/satz1
    @key p4c/abs1/z1/satz1
    @key p4c/abs1/z1/satz2
    @key p4c/abs1/z2 -/
def hoechstbetragInnovationsstiftungCent (gewinnVorZuwendungenCent : Int) : Nat :=
  min gewinnVorZuwendungenCent.toNat (max 50000000 (gewinnVorZuwendungenCent.toNat / 10))

/-- Als Betriebsausgabe abzugsfähig (Cent): die Zuwendung bis zum Höchstbetrag.
    @key p4c/abs1/s1/satz3 -/
def abzugsfaehigInnovationsstiftungCent (zuwendungCent : Nat) (gewinnVorZuwendungenCent : Int) : Nat :=
  min zuwendungCent (hoechstbetragInnovationsstiftungCent gewinnVorZuwendungenCent)

/-- Durch die Zuwendung entsteht kein Verlust: Bei einem Gewinn bis 5 Millionen Euro ist der Abzug höchstens der Gewinn. -/
theorem kein_verlust (z : Nat) (g : Int) :
    (abzugsfaehigInnovationsstiftungCent z g : Int) ≤ max g 0 := by
  unfold abzugsfaehigInnovationsstiftungCent hoechstbetragInnovationsstiftungCent; omega

/-- Grenzfälle: Bei genau 5 Millionen Euro Gewinn 500 000 Euro (fünf Millionen Euro durch zehn); ein Cent mehr Gewinn
    ändert den Höchstbetrag nicht sprunghaft; bei 300 000 Euro Gewinn ist der Höchstbetrag der Gewinn, bei einem Verlust null. -/
theorem innovationsstiftung_grenzfaelle :
    hoechstbetragInnovationsstiftungCent 500000000 = 50000000 ∧ hoechstbetragInnovationsstiftungCent 500000010 = 50000001 ∧
      hoechstbetragInnovationsstiftungCent 30000000 = 30000000 ∧ hoechstbetragInnovationsstiftungCent (-100) = 0 ∧
      hoechstbetragInnovationsstiftungCent 6000000000 = 600000000 := by decide

/-- Der Höchstbetrag wächst mit dem Gewinn (keine Sprungstelle bei 5 Millionen Euro nach unten). -/
theorem innovationsstiftung_monoton {g g' : Int} (h : g ≤ g') :
    hoechstbetragInnovationsstiftungCent g ≤ hoechstbetragInnovationsstiftungCent g' ∧
      hoechstbetragInnovationsstiftungCent 0 = 0 ∧ hoechstbetragInnovationsstiftungCent 600000000 = 60000000 := by
  refine ⟨?_, by decide, by decide⟩
  unfold hoechstbetragInnovationsstiftungCent; omega

/-! ## Betriebliche Privatstiftungen (§ 4d) -/

/-- Die gleichmäßige Verteilung auf das Zuwendungsjahr und die folgenden neun Wirtschaftsjahre bei der
    Mitarbeiterbeteiligungsstiftung (Abs 4 Z 2 Schlussteil): Jahresrate in Cent (Zehntel, abgerundet). Annahme: Der
    Rundungsrest `z % 10` wird vom Wortlaut nicht verteilt; er ist hier ausgewiesen.
    @key p4d/abs4/z2/s1 -/
def jahresrateMitarbeiterbeteiligungCent (zuwendungCent : Nat) : Nat := zuwendungCent / 10

/-- Zehn Raten und der Rundungsrest ergeben die Zuwendung. -/
theorem raten_summe (z : Nat) : 10 * jahresrateMitarbeiterbeteiligungCent z + z % 10 = z := by
  unfold jahresrateMitarbeiterbeteiligungCent; omega

/-- Beispiel: 1 000 000 Cent verteilen sich auf zehn Raten zu 100 000 Cent ohne Rest; bei 1 000 007 Cent bleiben 7 Cent Rest. -/
theorem raten_beispiele :
    jahresrateMitarbeiterbeteiligungCent 1000000 = 100000 ∧ 1000000 % 10 = 0 ∧
      jahresrateMitarbeiterbeteiligungCent 1000007 = 100000 ∧ 1000007 % 10 = 7 := by decide

/-- Der Erwerb und das vorübergehende Halten von Aktien an den Arbeitgebergesellschaften ist bis zu einem Anteil von
    10 Prozent der Stimmrechte zulässig (Abs 4 Z 1 vierter Strich). Anteil in Promille der Stimmrechte.
    @key p4d/abs4/z1/strich4 -/
def haltenAktienZulaessig (stimmrechtsanteilPromille : Nat) : Bool := decide (stimmrechtsanteilPromille ≤ 100)

/-- Grenzfall: genau 10 Prozent zulässig, 10,1 Prozent nicht. -/
theorem halten_grenze : haltenAktienZulaessig 100 = true ∧ haltenAktienZulaessig 101 = false := by decide

/-- Angehörige von Arbeitnehmern sind deren (Ehe-)Partner und Kinder (Abs 5 Z 3).
    @key p4d/abs5/z3 -/
inductive Angehoeriger where
  | partner
  | kind
  | andere
  deriving DecidableEq, Repr

/-- Angehörig im Sinne des Abs 5 Z 3 sind nur Partner und Kinder. -/
def Angehoeriger.istAngehoerig : Angehoeriger → Bool
  | .andere => false
  | _ => true

/-- Mitgliedsbeiträge: nur der Teil über dem satzungsgemäßen Beitrag kommt in Betracht; darunter nichts. -/
theorem mitgliedsbeitrag_beispiele :
    abzugsfaehigerMitgliedsbeitragCent 500 300 = 200 ∧ abzugsfaehigerMitgliedsbeitragCent 300 500 = 0 ∧
      abzugsfaehigerMitgliedsbeitragCent 300 300 = 0 := by decide

/-- Der Zuschlag nach Widerruf: 20 Prozent, abgerundet. -/
theorem zuschlag_widerruf_beispiele :
    zuschlagWiderrufCent 1000 = 200 ∧ zuschlagWiderrufCent 99 = 19 ∧ zuschlagWiderrufCent 4 = 0 := by decide

/-- Die Stiftung rechnet wie § 4a: zehn Prozent des Gewinns, höchstens die Zuwendung. -/
theorem stiftung_abzug_beispiele :
    stiftungAbzugCent 100 1000 = 100 ∧ stiftungAbzugCent 1000 100 = 10 ∧ stiftungAbzugCent 1000 (-5) = 0 := by decide

/-- Der Zuschlag der Stiftung: 30 Prozent, abgerundet. -/
theorem zuschlag_stiftung_beispiele :
    zuschlagStiftungCent 1000 = 300 ∧ zuschlagStiftungCent 99 = 29 ∧ zuschlagStiftungCent 3 = 0 := by decide

/-- Der Höchstbetrag der Innovationsstiftung: bis 5 Millionen Euro Gewinn 500 000 Euro (oder der Gewinn, wenn kleiner),
    darüber zehn Prozent des Gewinns. -/
theorem innovationsstiftung_bereiche (g : Int) :
    (g ≤ 500000000 → hoechstbetragInnovationsstiftungCent g = min 50000000 g.toNat) ∧
      (500000000 < g → hoechstbetragInnovationsstiftungCent g = g.toNat / 10) := by
  unfold hoechstbetragInnovationsstiftungCent; constructor <;> intro h <;> omega

/-- Nur Partner und Kinder sind Angehörige. -/
theorem angehoerige_faelle :
    Angehoeriger.partner.istAngehoerig = true ∧ Angehoeriger.kind.istAngehoerig = true ∧
      Angehoeriger.andere.istAngehoerig = false := by decide

/-! ## Fristen der §§ 4a bis 4d -/

/-- § 4a Abs 4 Z 3 lit d Satz 1: Eine rechtskräftig verhängte Verbandsgeldbuße schadet, wenn sie innerhalb der vorangegangenen
    zwei Jahre verhängt wurde. Eingabe: Tag der Rechtskraft und Prüftag. Annahme: Der letzte Tag der Zweijahresfrist
    (Rechtskraftstag plus zwei Jahre) zählt noch dazu; vor dem Rechtskraftstag gibt es keine Verbandsgeldbuße.
    @key p4a/abs4/z3/litd/satz1 -/
def verbandsgeldbusseSchadet (rechtskraft pruefTag : Datum) : Bool :=
  !Datum.lt pruefTag rechtskraft && !Datum.lt (Datum.plusJahre rechtskraft 2) pruefTag

/-- § 4a Abs 4 Z 3 lit d Satz 2, Strich 1 und 2, und Schlussteil: Eine strafbare Handlung von Entscheidungsträgern oder
    Mitarbeitern schadet nur, wenn sie innerhalb der vorangegangenen fünf Kalenderjahre begangen wurde. Eingabe: Jahr der Tat
    und Jahr des Prüftags. Im Prüfjahr selbst sagt der Wortlaut („vorangegangenen“) nichts: offen.
    @key p4a/abs4/z3/litd/satz2
    @key p4a/abs4/z3/litd/strich1
    @key p4a/abs4/z3/litd/strich2
    @key p4a/abs4/z3/litd/s1 -/
def strafeSchadetKalenderjahre (tatJahr pruefJahr : Nat) : Wertung :=
  if pruefJahr < tatJahr then .nein
  else if tatJahr = pruefJahr then .offen
  else if pruefJahr - 5 ≤ tatJahr then .ja
  else .nein

/-- § 4a Abs 5 Z 2 Satz 3: Die Bestätigung des Wirtschaftsprüfers ist jährlich innerhalb von neun Monaten nach dem
    Abschlussstichtag zu übermitteln. Eingabe: Abschlussstichtag und Übermittlungstag. Annahme: Der Tag, der neun Monate nach
    dem Stichtag liegt, ist noch rechtzeitig.
    @key p4a/abs5/z2/satz3 -/
def bestaetigungRechtzeitig (abschlussstichtag uebermittlung : Datum) : Bool :=
  !Datum.lt (Datum.plusMonate abschlussstichtag 9) uebermittlung

/-- § 4b Abs 2 Satz 1: Die Erträge sind spätestens mit Ablauf des siebten Jahres nach dem Kalenderjahr des Zuflusses zu
    verwenden. Eingabe: Zuflussjahr und Verwendungsjahr.
    @key p4b/abs2/satz1 -/
def ertraegeRechtzeitigVerwendet (zuflussJahr verwendungsJahr : Nat) : Bool := decide (verwendungsJahr ≤ zuflussJahr + 7)

/-- § 4d Abs 4 Z 4 Satz 2: Nach Ablauf von 99 Jahren ab Errichtung der Stiftung kann der Stifter Letztbegünstigter sein.
    Eingabe: Errichtungstag und Prüftag; der Tag nach dem Ablauf (Errichtung plus 99 Jahre) ist der erste Tag danach.
    @key p4d/abs4/z4/satz2 -/
def stifterAlsLetztbeguenstigterMoeglich (errichtung pruefTag : Datum) : Bool :=
  Datum.lt (Datum.plusJahre errichtung 99) pruefTag

/-- Grenzfälle beidseitig der vier Fristen. -/
theorem fristen_4a_bis_4d :
    verbandsgeldbusseSchadet ⟨2024, 5, 10⟩ ⟨2026, 5, 10⟩ = true ∧ verbandsgeldbusseSchadet ⟨2024, 5, 10⟩ ⟨2026, 5, 11⟩ = false ∧
      verbandsgeldbusseSchadet ⟨2024, 5, 10⟩ ⟨2024, 5, 9⟩ = false ∧ verbandsgeldbusseSchadet ⟨2024, 5, 10⟩ ⟨2024, 5, 10⟩ = true ∧
      strafeSchadetKalenderjahre 2021 2026 = .ja ∧ strafeSchadetKalenderjahre 2020 2026 = .nein ∧
      strafeSchadetKalenderjahre 2025 2026 = .ja ∧ strafeSchadetKalenderjahre 2026 2026 = .offen ∧
      strafeSchadetKalenderjahre 2027 2026 = .nein ∧
      bestaetigungRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 9, 30⟩ = true ∧ bestaetigungRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 10, 1⟩ = false ∧
      ertraegeRechtzeitigVerwendet 2020 2027 = true ∧ ertraegeRechtzeitigVerwendet 2020 2028 = false ∧
      ertraegeRechtzeitigVerwendet 2020 2019 = true ∧
      stifterAlsLetztbeguenstigterMoeglich ⟨1990, 3, 1⟩ ⟨2089, 3, 1⟩ = false ∧
      stifterAlsLetztbeguenstigterMoeglich ⟨1990, 3, 1⟩ ⟨2089, 3, 2⟩ = true := by decide

end AustrianLawLean.EStG.Spendenabzug
