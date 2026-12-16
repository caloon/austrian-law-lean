import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.OffenlegungJahresabschluss

/-!
# Offenlegung für kleine und mittelgroße Aktiengesellschaften und mittelgroße Gesellschaften mit beschränkter Haftung (§§ 279, 280, 280a, 281, 281a, 281b UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 279 (`NOR40167724`), § 280 (`NOR40275581`), § 280a (`NOR40248509`), § 281 (`NOR40275582`), § 281a (`NOR40279625`), § 281b (`NOR40279626`).

Anschluss an `OffenlegungJahresabschluss` (§§ 277, 278). Modelliert sind: der Anwendungsbereich und die Erleichterungen für die offenzulegende Bilanz (§ 279), die Unterlagen und der Erklärungsinhalt bei Konzernen (§ 280 Abs 1 und 3), die Hinterlegung ausländischer Konzernabschlüsse (§ 280 Abs 2), die Pflicht der Zweigniederlassungen (§ 280a), die Form der Wiedergabe und der Vermerke (§ 281) und die Übermittlung an die Sammelstelle für das europäische Zugangsportal (§ 281a). § 281b regelt die Organisation der Sammelstelle und ist nicht modelliert. Was „gleichzeitig“, „unverzüglich“ oder die Gebräuchlichkeit einer Sprache in internationalen Finanzkreisen bedeutet, sagt der Text nicht; diese Fragen sind Wertungen (`ja`, `nein`, `offen`).

Zitate:
* **§ 279 UGB:**
  * § 279 Satz 1: „Für die Offenlegung kleiner und mittelgroßer Aktiengesellschaften (§ 221 Abs. 1 und Abs. 2) und mittelgroßer Gesellschaften mit beschränkter Haftung (§ 221 Abs. 2) gilt Folgendes:“
  * § 279 Z 1 Satz 1: „Die offenzulegende Bilanz braucht nur die in § 224 Abs. 2 und 3 mit Buchstaben und römischen Zahlen bezeichneten, zusätzlich jedoch die folgenden Posten zu enthalten: auf der Aktivseite die Posten A I 2, A II 1, 2, 3 und 4, A III 1, 2, 3 und 4, B II 2 und 3, B III 1, auf der Passivseite die Posten B 1 und 2 und C 1, 2, 6 und 7.“
  * § 279 Z 1 Satz 2: „Forderungen mit einer Restlaufzeit von mehr als einem Jahr sind bei den Posten nach § 224 Abs. 2 B II 2 und 3 gesondert auszuweisen, ebenso Verbindlichkeiten mit einer Restlaufzeit von mehr als einem Jahr bei den Posten nach § 224 Abs. 3 C 1, 2, 6 und 7.“
  * § 279 Z 1 Satz 3: „Die Angaben nach § 229 sind zu machen.“
  * § 279 Z 2: „Die Posten des § 231 Abs. 2 Z 1 bis 3 und 5 und Abs. 3 Z 1 bis 3 dürfen zu einem Posten unter der Bezeichnung … Rohergebnis … zusammengefasst werden.“
* **§ 280 UGB:**
  * § 280 Abs 1 Satz 1: „Die gesetzlichen Vertreter eines Mutterunternehmens, das den entsprechenden gesetzlichen Aufstellungspflichten unterliegt, haben gleichzeitig mit dem Jahresabschluss beim Firmenbuchgericht des Sitzes des Unternehmens einzureichen:“
  * § 280 Abs 1 Z 1: „den Konzernabschluss und den Konzernlagebericht;“
  * § 280 Abs 1 Z 2: „den Bestätigungsvermerk, der sich auf die in Z 1 genannten Unterlagen bezieht, und gegebenenfalls den Zusicherungsvermerk;“
  * § 280 Abs 1 Z 3: „den konsolidierten Corporate Governance-Bericht und“
  * § 280 Abs 1 Z 4: „den konsolidierten Bericht über Zahlungen an staatliche Stellen.“
  * § 280 Abs 1 Schlussteil Satz 1: „§ 277 Abs. 3 und Abs. 6 erster bis dritter Satz sind anzuwenden, wobei Konzernabschlüsse einer großen Aktiengesellschaft gebührenfrei abfragbar sind.“
  * § 280 Abs 1 Schlussteil Satz 2: „Konzernlageberichte sind gegebenenfalls im elektronischen Berichtsformat nach § 267a Abs. 11 einzureichen.“
  * § 280 Abs 2: „Ist ein Tochterunternehmen in einen ausländischen Konzernabschluß mit befreiender Wirkung gemäß § 245 Abs. 1 einbezogen, so hat es diesen in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache bei dem zuständigen Firmenbuchgericht zu hinterlegen; das gleiche gilt, falls eine große Kapitalgesellschaft in einen ausländischen Konzernabschluß einbezogen ist.“
  * § 280 Abs 3 Satz 1: „Die gesetzlichen Vertreter eines Mutterunternehmens haben spätestens mit den Einreichungen gemäß Abs. 1 oder § 277 Abs. 1 zu erklären, ob das Unternehmen im relevanten Berichtsjahr“
  * § 280 Abs 3 Z 1 Satz 1: „der Konzernberichterstattungspflicht unterliegt und“
  * § 280 Abs 3 Z 1 lit a: „falls nein, welcher Befreiungstatbestand vorliegt;“
  * § 280 Abs 3 Z 1 lit b: „falls ja, ob und welcher Befreiungstatbestand von der konsolidierten Nachhaltigkeitsberichterstattung vorliegt;“
  * § 280 Abs 3 Z 2: „die Kriterien des § 267b erfüllt hat und“
  * § 280 Abs 3 Z 3: „ob es die Kriterien des § 267c Abs. 1 erster Satz erfüllt hat und, falls ja, ob es gemäß § 267c Abs. 2 befreit ist.“
  * § 280 Abs 3 Schlussteil: „§ 277 Abs. 4 zweiter Satz ist anzuwenden.“
* **§ 280a UGB:**
  * § 280a: „Sofern bei Zweigniederlassungen ausländischer Kapitalgesellschaften Unterlagen der Rechnungslegung nicht über das System der Registervernetzung nach Art. 22 der Richtlinie (EU) 2017/1132 über bestimmte Aspekte des Gesellschaftsrechts, ABl. Nr. L 169 vom 30.06.2017 S. 46, in der Fassung der Berichtigung ABl. Nr. L 20 vom 24.01.2020 S. 24, in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache abrufbar sind, haben die Vertreter der Zweigniederlassung die Unterlagen der Rechnungslegung, die nach dem für die Hauptniederlassung der Gesellschaft maßgeblichen Recht erstellt, geprüft und offengelegt worden sind, gemäß den §§ 277, 281 und 282 in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache offenzulegen.“
* **§ 281 UGB:**
  * § 281 Abs 1 Satz 1: „Bei der vollständigen oder teilweisen Offenlegung und bei der Veröffentlichung oder Vervielfältigung in anderer Form auf Grund des Gesellschaftsvertrags oder der Satzung sind der Jahresabschluss, der Lagebericht, der Konzernabschluss und der Konzernlagebericht so wiederzugeben, wie sie aufgestellt wurden und wie sie der Abschlussprüfer seinem Prüfungsurteil zu Grunde gelegt hat.“
  * § 281 Abs 1 Satz 2: „Wurde der Jahresabschluss, der Lagebericht, der Konzernabschluss und der Konzernlagebericht auf Grund gesetzlicher Vorschriften geprüft, so ist der vollständige Wortlaut des Bestätigungsvermerks und des Zusicherungsvermerks wiederzugeben; wird der Jahresabschluss wegen der Inanspruchnahme von Erleichterungen nur teilweise offengelegt und bezieht sich der Bestätigungsvermerk auf den vollständigen Jahresabschluss, so ist hierauf hinzuweisen.“
  * § 281 Abs 2 Satz 1: „Werden der Jahresabschluss, der Lagebericht, der Konzernabschluss und der Konzernlagebericht in Veröffentlichungen und Vervielfältigungen, die nicht durch Gesetz, Gesellschaftsvertrag oder Satzung vorgeschrieben sind, nicht in der gemäß Abs. 1 vorgeschriebenen Form wiedergegeben, so ist jeweils in einer Überschrift darauf hinzuweisen, dass es sich nicht um eine der gesetzlichen Form entsprechende Veröffentlichung handelt.“
  * § 281 Abs 2 Satz 2: „Ein Bestätigungsvermerk oder Zusicherungsvermerk darf nicht beigefügt werden.“
  * § 281 Abs 2 Satz 3: „Im Fall einer verpflichtenden Prüfung ist jedoch über den Inhalt des Bestätigungsvermerks und des Zusicherungsvermerks zu den in gesetzlicher Form erstellten Unterlagen einschließlich der Angaben nach § 274 Abs. 3 zu berichten.“
  * § 281 Abs 2 Satz 4: „Ferner ist anzugeben, ob die Offenlegung beim Firmenbuch bereits erfolgt ist.“
  * § 281 Abs 3: „In den Dokumenten, die den Jahresabschluss und den Konzernabschluss enthalten, sind die in § 14 Abs. 1 erster Satz vorgeschriebenen Informationen anzugeben.“
  * § 281 Abs 4: „In Fällen, in denen ein Unternehmen nach dem Unionsrecht verpflichtet ist, Teile seiner Nachhaltigkeitsberichterstattung durch eine akkreditierte unabhängige dritte Partei überprüfen zu lassen, muss der Bericht der akkreditierten unabhängigen dritten Partei entweder als Anlage zum Lagebericht oder auf andere öffentlich zugängliche Weise bereitgestellt werden.“
* **§ 281a UGB:**
  * § 281a Abs 1 Satz 1: „Die gesetzlichen Vertreter von Gesellschaften, die in den Anwendungsbereich des § 243b Abs. 1 und § 267a Abs. 1 fallen, und Vertreter (§ 3 Z 4 Drittlandunternehmen-Berichterstattungsgesetz – DriBeG, BGBl. I Nr. 6/2026) von Gesellschaften oder Zweigniederlassungen, die in den Anwendungsbereich von § 2 Abs. 1 DriBeG fallen, haben folgende Unterlagen gleichzeitig mit der Offenlegung beim Firmenbuchgericht der Sammelstelle (§ 281b) zu übermitteln, damit die Sammelstelle diese Informationen im zentralen europäischen Zugangsportal (European Single Access Point, ESAP) zugänglich macht:“
  * § 281a Abs 1 Z 1: „den Lagebericht und den konsolidierten Lagebericht, beide einschließlich der gemäß Art. 8 der Verordnung (EU) 2020/852 erforderlichen Informationen,“
  * § 281a Abs 1 Z 2: „den Jahresabschluss und den Konzernabschluss,“
  * § 281a Abs 1 Z 3: „den Bestätigungsvermerk und den Zusicherungsvermerk,“
  * § 281a Abs 1 Z 4: „die Nachhaltigkeitsberichte betreffend Drittlandunternehmen samt Prüfungsurteil und gegebenenfalls die Erklärungen nach § 4 Abs. 3 und 4 DriBeG sowie“
  * § 281a Abs 1 Z 5: „den Bericht über Zahlungen an staatliche Stellen und den konsolidierten Bericht über Zahlungen an staatliche Stellen.“
  * § 281a Abs 2: „Informationen sind in einem datenextrahierbaren Format im Sinne von Art. 2 Nummer 3 der Verordnung (EU) 2023/2859 zur Einrichtung eines zentralen europäischen Zugangsportals für den zentralisierten Zugriff auf öffentlich verfügbare, für Finanzdienstleistungen, Kapitalmärkte und Nachhaltigkeit relevante Informationen, ABl. Nr. L 2023/2859 vom 20. 12. 2023 (im Folgenden: ESAP-Verordnung) oder, sofern nach Unionsrecht oder nationalem Recht vorgeschrieben, in einem maschinenlesbaren Format gemäß Art. 2 Nummer 4 ESAP-Verordnung zu übermitteln.“
  * § 281a Abs 3 Satz 1: „Die Übermittlung muss folgende Metadaten enthalten:“
  * § 281a Abs 3 Z 1: „alle Namen der Gesellschaft oder Zweigniederlassung, auf die sich die Informationen beziehen, und, wenn es sich bei der Bericht erstattenden Gesellschaft um ein befreites Tochterunternehmen im Sinne von § 243b Abs. 7 oder § 267a Abs. 8 handelt, den Namen des Mutterunternehmens, das auf Gruppenebene Bericht erstattet;“
  * § 281a Abs 3 Z 2: „die Rechtsträgerkennung der Gesellschaft oder Zweigniederlassung sowie – wenn es sich bei der Bericht erstattenden Gesellschaft um ein befreites Tochterunternehmen im Sinne von § 243b Abs. 7 oder § 267a Abs. 8 handelt –, soweit verfügbar, die Rechtsträgerkennung des Mutterunternehmens, das auf Gruppenebene Bericht erstattet, gemäß Art. 7 Abs. 4 Buchstabe b der ESAP-Verordnung;“
  * § 281a Abs 3 Z 3: „die Größenklasse der Gesellschaft oder Zweigniederlassung gemäß Art. 7 Abs. 4 Buchstabe d der ESAP-Verordnung;“
  * § 281a Abs 3 Z 4: „den Wirtschaftszweig bzw. die Wirtschaftszweige der wirtschaftlichen Tätigkeiten der Gesellschaft oder Zweigniederlassung gemäß Art. 7 Abs. 4 Buchstabe e der ESAP-Verordnung;“
  * § 281a Abs 3 Z 5: „die Art der Informationen gemäß der Einstufung in Art. 7 Abs. 4 Buchstabe c der ESAP-Verordnung und“
  * § 281a Abs 3 Z 6: „eine Angabe, ob die Informationen personenbezogene Daten enthalten.“
  * § 281a Abs 4 Satz 1: „Hat ein Unternehmen die in Abs. 1 genannten Informationen der Oesterreichischen Kontrollbank AG gemäß § 123a BörseG 2018 übermittelt, um diese Informationen über das ESAP zugänglich zu machen, so gelten die Verpflichtungen gemäß Abs. 1 als erfüllt, sofern diese Informationen alle in Abs. 3 festgelegten Anforderungen an Metadaten erfüllen.“
  * § 281a Abs 4 Satz 2: „Dieser Umstand ist anlässlich der Einreichung mitzuteilen.“
  * § 281a Abs 5: „Für die Zwecke von Abs. 3 Z 2 sind die Unternehmen verpflichtet, sich eine Rechtsträgerkennung ausstellen zu lassen.“
  * § 281a Abs 6: „Die Bundesministerin für Justiz kann durch Verordnung nähere Vorgaben zu Art und Form der Übermittlung festlegen, insbesondere die zu verwendenden Dateiformate, anzugebende Metadaten sowie Vorgaben zur Identifizierung und Authentifizierung.“
* **§ 281b UGB:**
  * § 281b Abs 1 Satz 1: „Sammelstelle für die Zugänglichmachung der Informationen nach § 281a über das ESAP ist die Bundesministerin für Justiz, die sich dazu der Bundesrechenzentrum GmbH als Auftragsverarbeiter zu bedienen hat (§ 89f GOG).“
  * § 281b Abs 1 Satz 2: „Die Bundesministerin für Justiz hat technisch sicherzustellen, dass durch die Einreichung der entsprechenden Unterlagen beim Firmenbuchgericht auch die Übermittlung nach § 281a Abs. 1 bewirkt wird.“
  * § 281b Abs 1 Satz 3: „Für den Zeitpunkt der Übermittlung gilt § 89d Abs. 1 GOG, für die Verantwortung für eine Datenverfremdung gilt § 89e GOG.“
  * § 281b Abs 2: „Die Bundesministerin für Justiz ist auch Sammelstelle für andere Informationen nach der Bilanz-Richtlinie, die Unternehmen mit Sitz in Österreich freiwillig über das ESAP zugänglich machen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 279 (0 Treffer), § 280 (0 Treffer), § 280a (2 Treffer, beide gelesen), § 281 (1 Treffer, gelesen), § 281a (0 Treffer), § 281b (0 Treffer). Nicht abgefragt: VwGH und VfGH.
* § 280a, OLG **RW0000757** (`ECLI:AT:OLG0009:2013:RW0000757`, 28R377/13m; 2013-12-23): »Der Richtervorbehalt des § 16 Abs 2 Z 6 RpflG umfasst Zwangsstrafverfahren zu Zweigniederlassungen von ausländischen Kapitalgesellschaften nach § 283 iVm § 280a UGB.« Das betrifft die Zuständigkeit im Gericht (Richter statt Rechtspfleger); die Organisation des Gerichts ist nicht modelliert.
* § 280a, OGH **RS0122472** (`ECLI:AT:OGH0002:2007:RS0122472`, 6Ob182/07v; 6Ob183/07s; 2007-09-13): »Es bestehen keine verfassungsrechtlichen Bedenken gegen § 280a UGB. Diese Bestimmung soll die Ausübung der Niederlassungsfreiheit durch Gesellschaften iSd Art 48 EG erleichtern und entspricht den Vorgaben des Art 2 Abs 1 lit g iVm Art 3 der Zweigniederlassungsrichtlinie (11. RL 89/666/EWG vom 21. Dezember1989, ABl Nr L 395 vom 30. 12. 1989, 36).« Eine Aussage über die Verfassungsmäßigkeit ändert keine Rechenregel; sie ist nicht modelliert.
* § 281, OLG **RW0001021** (`ECLI:AT:OLG0009:2022:RW0001021`, 3R103/22x, 3R104/22v; 2022-07-19): »Der Jahresabschluss ist von sämtlichen gesetzlichen Vertretern unterfertigt offenzulegen; diese Pflicht ist mit Zwangsstrafen durchzusetzen. Wird der Jahresabschluss elektronisch eingereicht, dann muss er entweder händisch oder mittels Handysignatur elektronisch unterschrieben sein.« Im Modell `unterschriftGenuegt`.
* §§ 279, 280, 281a, 281b: keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §279“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 281a Abs 1 Satz 1 nennt Gesellschaften, die in den Anwendungsbereich des § 243b Abs. 1 **und** des § 267a Abs. 1 fallen. Ob beide Bestimmungen zugleich erfüllt sein müssen oder eine genügt, sagt der Text nicht. Das Modell führt es als Wertung: beide ja, keine nein, genau eine `offen` (`uebermittlungspflichtig`).
* § 280 Abs 3 Satz 1 verlangt die Erklärung „spätestens mit den Einreichungen gemäß Abs. 1 oder § 277 Abs. 1“. Ob die frühere oder die spätere der beiden Einreichungen gemeint ist, sagt der Text nicht. Vor beiden: ja; nach beiden: nein; dazwischen: `offen` (`erklaerungZeitpunkt`).
* § 280 Abs 1 Satz 1 und § 281a Abs 1 Satz 1 verlangen „gleichzeitig“. Gleichzeitig am selben Tag: ja; später: nein; früher: `offen` (ob eine frühere Einreichung noch „gleichzeitig“ ist, sagt der Text nicht).
* § 281a Abs 1 Z 4 nennt Nachhaltigkeitsberichte „betreffend Drittlandunternehmen“. Ob die Unterlage auch von Gesellschaften ohne Drittlandbezug zu übermitteln ist, sagt der Text nicht; das Modell lässt es dann `offen`.
* § 281a Abs 2 verlangt ein „datenextrahierbares“ Format oder, „sofern vorgeschrieben“, ein „maschinenlesbares“. Ob ein maschinenlesbares Format auch ohne Vorschrift genügt, sagt der Text nicht (`offen`).
* § 281a Abs 4 Satz 1 sagt, die Pflicht gelte als erfüllt, „sofern“ die Metadaten erfüllt sind; Satz 2 verlangt die Mitteilung. Ob die Mitteilung zur Erfüllung gehört, sagt der Text nicht. Das Modell macht die Erfüllung nicht von der Mitteilung abhängig (`oekb_erfuellung_ohne_mitteilung`).
* § 281 Abs 1 Satz 1 und RW0001021: Welche elektronischen Unterschriften außer der Handysignatur genügen, sagt der Rechtssatz nicht; das Modell lässt andere elektronische Signaturen `offen`.

## Befunde

* **§ 279 (`para279_beispiele`, `para279_posten`, `para279_rohergebnis`):** § 279 gilt für kleine und mittelgroße Aktiengesellschaften und für mittelgroße Gesellschaften mit beschränkter Haftung. Kleinstkapitalgesellschaften zählen als klein (§ 221 Abs 1a). Kleine Gesellschaften mit beschränkter Haftung fallen unter § 278 (`para279_nicht_278`). Die offenzulegende Bilanz braucht die Posten mit Buchstaben und römischen Zahlen sowie die in Z 1 aufgezählten arabisch bezifferten Posten.
* **§ 280 (`konzern_unterlagen_beispiele`, `erklaerung_zeitpunkt_beispiele`, `erklaerung_inhalt_beispiele`):** Je Unterlage gilt die entsprechende Aufstellungspflicht; der Zusicherungsvermerk nur, wenn er erteilt wurde. Die Erklärung hat bei Konzernberichterstattungspflicht den Befreiungstatbestand nicht, sonst den Befreiungstatbestand anzugeben.
* **§ 281a (`uebermittlungspflichtig_beispiele`, `metadaten_beispiele`, `oekb_beispiele`):** Die Pflicht trifft die Gesellschaften nach Abs 1 oder die Vertreter nach dem Drittlandunternehmen-Berichterstattungsgesetz; die Metadaten sind vollständig, wenn alle sechs Angaben (beim befreiten Tochterunternehmen auch die des Mutterunternehmens) vorliegen; die Übermittlung an die Oesterreichische Kontrollbank AG erfüllt die Pflicht, wenn die Metadaten stimmen.

**Annahmen:**
* Welche Gesellschaften unter die Bestimmungen fallen (Rechtsform, Größenklasse), ist Eingabe; die Größenklasse kommt aus `Rechnungslegung.Klasse`.
* Die Bezifferung der Bilanzposten (Buchstabe, römische Zahl, arabische Zahl) folgt der Schreibweise im Wortlaut des § 279 (A I 2 und so weiter); das Gliederungsschema des § 224 ist nicht gelesen.
* § 280 Abs 1: Der Bestätigungsvermerk ist einzureichen, wenn die Aufstellungspflicht für den Konzernabschluss besteht; § 280 sagt nichts über den Fall eines ungeprüften Konzernabschlusses.

## Nicht modelliert

* @nicht-modelliert p279/z1/satz3: Verweis auf die Angaben nach § 229; deren Inhalt steht dort (nicht gelesen), der Satz sagt nur, dass sie zu machen sind.
* @nicht-modelliert p280/abs1/s1/satz2: Pflicht, Konzernlageberichte „gegebenenfalls“ im elektronischen Berichtsformat nach § 267a Abs 11 einzureichen. Ob ein Konzernlagebericht im Format einzureichen ist („gegebenenfalls“), hängt davon ab, ob und wann § 267a Abs 11 das Format vorschreibt; diese Bedingung steht in § 267a Abs 11 und ist hier nicht gelesen, der Satz nennt keine eigene Zahl und keine eigene Bedingung. Dass einzureichen ist, deckt `konzernEinzureichen` (Konzernlagebericht) ab; nur die Formatpflicht ist nicht modelliert.
* Verweisteile von Sätzen, die sonst modelliert sind: § 280 Abs 1 Schlussteil Satz 1 („§ 277 Abs. 3 und Abs. 6 erster bis dritter Satz sind anzuwenden“, nur die Gebührenfreiheit ist modelliert, `konzernabschlussGebuehrenfrei`) und § 280 Abs 3 Schlussteil („§ 277 Abs. 4 zweiter Satz ist anzuwenden“: wer die Erklärung abgeben kann, ist nicht modelliert, `erklaerungAngabe`).
* @nicht-modelliert p281/abs3: Verweis auf die in § 14 Abs 1 erster Satz vorgeschriebenen Informationen; deren Inhalt steht in § 14, das nicht Teil dieses Pakets ist (nicht gelesen).
* @nicht-modelliert p281a/abs6: Verordnungsermächtigung der Bundesministerin für Justiz; eine Befugnis zur Rechtsetzung, der Gesetzestext enthält keine Zahl und keine Voraussetzung, die zu rechnen wäre.
* @nicht-modelliert p281b/abs1/satz1: Bestimmung der Sammelstelle (Bundesministerin für Justiz) und ihres Auftragsverarbeiters: Organisationsnorm ohne Rechtsfolge für die Rechnungslegung der Gesellschaft.
* @nicht-modelliert p281b/abs1/satz2: Pflicht der Bundesministerin, die Übermittlung technisch sicherzustellen; die Rechtsfolge betrifft die Ausgestaltung der Datenverarbeitung und nicht die Gesellschaft.
* @nicht-modelliert p281b/abs1/satz3: Verweis auf § 89d Abs 1 GOG (Zeitpunkt der Übermittlung) und § 89e GOG (Verantwortung für die Datenverfremdung); das GOG ist nicht gelesen.
* @nicht-modelliert p281b/abs2: Zuständigkeit der Bundesministerin für Justiz als Sammelstelle auch für freiwillig zugänglich gemachte Informationen; Organisationsnorm ohne Rechtsfolge für die Rechnungslegung.
* Die Zwangsstrafen bei Verstoß gegen §§ 279 bis 281a (§§ 282 ff, Modul `UeberwachungUebermittlungspflicht`), die Zuständigkeit im Gericht (RW0000757), die Verfassungsmäßigkeit des § 280a (RS0122472), und der Inhalt der Angaben nach §§ 229, 267a, 267b, 267c und 243b.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 279 bis 281b UGB, OLG RW0000757 und RW0001021, OGH RS0122472 (Offenlegung für kleine und mittelgroße Aktiengesellschaften und mittelgroße Gesellschaften mit beschränkter Haftung, Konzernunterlagen, Zweigniederlassungen, Form der Wiedergabe, Übermittlung an die Sammelstelle) | `para279_beispiele`, `para279_posten`, `para279_rohergebnis`, `konzern_unterlagen_beispiele`, `erklaerung_inhalt_beispiele`, `uebermittlungspflichtig_beispiele`, `metadaten_beispiele`, `oekb_beispiele`

namespace AustrianLawLean.UGB.OffenlegungKleineMittelgrosse

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.OffenlegungJahresabschluss (gesondertAnzugeben kleineEinzureichen)

/-! ## Hilfen -/

/-- Ob eine Einreichung „gleichzeitig“ mit einer anderen erfolgt (§ 280 Abs 1, § 281a Abs 1): am selben Tag `ja`; später als die Bezugseinreichung `nein`; früher `offen` (der Text sagt nicht, ob eine frühere Einreichung noch gleichzeitig ist). -/
def gleichzeitig (bezug einreichung : Datum) : Wertung :=
  if bezug.le einreichung && einreichung.le bezug then .ja
  else if bezug.lt einreichung then .nein
  else .offen

theorem gleichzeitig_beispiele :
    gleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = .ja ∧ gleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = .nein ∧ gleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 29⟩ = .offen ∧
    gleichzeitig ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .nein ∧ gleichzeitig ⟨2026, 6, 30⟩ ⟨2025, 6, 30⟩ = .offen := by decide

/-! ## § 279: Erleichterungen für kleine und mittelgroße Aktiengesellschaften und mittelgroße Gesellschaften mit beschränkter Haftung -/

/-- Die Rechtsform der offenlegungspflichtigen Kapitalgesellschaft. -/
inductive Rechtsform where
  /-- Aktiengesellschaft. -/
  | aktiengesellschaft
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  deriving DecidableEq, Repr

/-- § 279 Satz 1: Die Bestimmung gilt für kleine und mittelgroße Aktiengesellschaften (§ 221 Abs 1 und 2) und mittelgroße Gesellschaften mit beschränkter Haftung (§ 221 Abs 2). Kleinstkapitalgesellschaften gelten als klein
    (§ 221 Abs 1a); kleine Gesellschaften mit beschränkter Haftung fallen unter § 278, große Gesellschaften unter keine der beiden Erleichterungen.
    @key 10001702/p279/t1/satz1 -/
def para279Anwendbar (rechtsform : Rechtsform) (klasse : Klasse) : Bool :=
  match rechtsform with
  | .aktiengesellschaft => klasse != Klasse.gross
  | .gmbh => klasse == Klasse.mittel

theorem para279_beispiele :
    para279Anwendbar .aktiengesellschaft .kleinst = true ∧ para279Anwendbar .aktiengesellschaft .klein = true ∧ para279Anwendbar .aktiengesellschaft .mittel = true ∧
    para279Anwendbar .aktiengesellschaft .gross = false ∧ para279Anwendbar .gmbh .kleinst = false ∧ para279Anwendbar .gmbh .klein = false ∧
    para279Anwendbar .gmbh .mittel = true ∧ para279Anwendbar .gmbh .gross = false := by decide

/-- Wo § 279 für die Gesellschaft mit beschränkter Haftung gilt, gilt § 278 nicht: `kleineEinzureichen` ist dann `none` (keine Regel), und umgekehrt. -/
theorem para279_nicht_278 (k : Klasse) (g : Bool) (u : OffenlegungJahresabschluss.KleineUnterlage) :
    para279Anwendbar .gmbh k = true → kleineEinzureichen k g u = none := by
  cases k <;> simp [para279Anwendbar, kleineEinzureichen]

/-- Die Seite der Bilanz. -/
inductive Seite where
  /-- Aktivseite. -/
  | aktiv
  /-- Passivseite. -/
  | passiv
  deriving DecidableEq, Repr

/-- Ein Bilanzposten nach der Schreibweise des § 279 Z 1: Seite, Buchstabe (A = 1, B = 2, C = 3), römische Zahl (0: keine) und arabische Zahl (0: keine); „A II 3“ ist `⟨.aktiv, 1, 2, 3⟩`. -/
structure Posten where
  seite : Seite
  buchstabe : Nat
  roemisch : Nat
  arabisch : Nat
  deriving DecidableEq, Repr

/-- Die in § 279 Z 1 Satz 1 zusätzlich genannten Posten: Aktivseite A I 2, A II 1 bis 4, A III 1 bis 4, B II 2 und 3, B III 1; Passivseite B 1 und 2 und C 1, 2, 6 und 7. -/
def zusaetzlichePosten : List Posten :=
  [ ⟨.aktiv, 1, 1, 2⟩, ⟨.aktiv, 1, 2, 1⟩, ⟨.aktiv, 1, 2, 2⟩, ⟨.aktiv, 1, 2, 3⟩, ⟨.aktiv, 1, 2, 4⟩, ⟨.aktiv, 1, 3, 1⟩, ⟨.aktiv, 1, 3, 2⟩, ⟨.aktiv, 1, 3, 3⟩, ⟨.aktiv, 1, 3, 4⟩,
    ⟨.aktiv, 2, 2, 2⟩, ⟨.aktiv, 2, 2, 3⟩, ⟨.aktiv, 2, 3, 1⟩, ⟨.passiv, 2, 0, 1⟩, ⟨.passiv, 2, 0, 2⟩, ⟨.passiv, 3, 0, 1⟩, ⟨.passiv, 3, 0, 2⟩, ⟨.passiv, 3, 0, 6⟩, ⟨.passiv, 3, 0, 7⟩ ]

/-- § 279 Z 1 Satz 1: Die offenzulegende Bilanz braucht nur die in § 224 Abs 2 und 3 mit Buchstaben und römischen Zahlen bezeichneten, zusätzlich jedoch die in der Liste genannten Posten zu enthalten. Ein Posten mit arabischer Zahl
    ist also nur erforderlich, wenn er in der Liste steht (ob weitere zulässig sind, sagt der Satz nicht; `false` heißt nur: nicht erforderlich).
    @key 10001702/p279/z1/satz1 -/
def postenErforderlich (p : Posten) : Bool := p.arabisch == 0 || zusaetzlichePosten.contains p

/-- Die Posten, bei denen Restlaufzeiten von mehr als einem Jahr nach § 279 Z 1 Satz 2 gesondert auszuweisen sind: Forderungen B II 2 und 3 und Verbindlichkeiten C 1, 2, 6 und 7. -/
def restlaufzeitPosten : List Posten :=
  [ ⟨.aktiv, 2, 2, 2⟩, ⟨.aktiv, 2, 2, 3⟩, ⟨.passiv, 3, 0, 1⟩, ⟨.passiv, 3, 0, 2⟩, ⟨.passiv, 3, 0, 6⟩, ⟨.passiv, 3, 0, 7⟩ ]

/-- § 279 Z 1 Satz 2: Forderungen und Verbindlichkeiten mit einer Restlaufzeit von mehr als einem Jahr sind bei den genannten Posten gesondert auszuweisen (`gesondertAnzugeben`: mehr als zwölf Monate; genau ein Jahr genügt nicht).
    @key 10001702/p279/z1/satz2 -/
def restlaufzeitGesondert (p : Posten) (restlaufzeitMonate : Nat) : Bool := restlaufzeitPosten.contains p && gesondertAnzugeben restlaufzeitMonate

theorem para279_posten :
    postenErforderlich ⟨.aktiv, 1, 0, 0⟩ = true ∧ postenErforderlich ⟨.aktiv, 1, 1, 0⟩ = true ∧ postenErforderlich ⟨.aktiv, 1, 1, 1⟩ = false ∧ postenErforderlich ⟨.aktiv, 1, 1, 2⟩ = true ∧
    postenErforderlich ⟨.aktiv, 1, 2, 4⟩ = true ∧ postenErforderlich ⟨.aktiv, 1, 2, 5⟩ = false ∧ postenErforderlich ⟨.aktiv, 1, 3, 4⟩ = true ∧ postenErforderlich ⟨.aktiv, 1, 3, 5⟩ = false ∧
    postenErforderlich ⟨.aktiv, 2, 2, 1⟩ = false ∧ postenErforderlich ⟨.aktiv, 2, 2, 2⟩ = true ∧ postenErforderlich ⟨.aktiv, 2, 2, 3⟩ = true ∧ postenErforderlich ⟨.aktiv, 2, 2, 4⟩ = false ∧
    postenErforderlich ⟨.aktiv, 2, 3, 1⟩ = true ∧ postenErforderlich ⟨.aktiv, 2, 3, 2⟩ = false ∧ postenErforderlich ⟨.passiv, 2, 0, 1⟩ = true ∧ postenErforderlich ⟨.passiv, 2, 0, 2⟩ = true ∧
    postenErforderlich ⟨.passiv, 2, 0, 3⟩ = false ∧ postenErforderlich ⟨.passiv, 3, 0, 1⟩ = true ∧ postenErforderlich ⟨.passiv, 3, 0, 3⟩ = false ∧ postenErforderlich ⟨.passiv, 3, 0, 6⟩ = true ∧
    postenErforderlich ⟨.passiv, 3, 0, 7⟩ = true ∧ postenErforderlich ⟨.passiv, 3, 0, 8⟩ = false ∧ postenErforderlich ⟨.passiv, 1, 0, 1⟩ = false ∧
    restlaufzeitGesondert ⟨.aktiv, 1, 2, 1⟩ 24 = false ∧ restlaufzeitGesondert ⟨.aktiv, 1, 1, 2⟩ 24 = false ∧ restlaufzeitGesondert ⟨.passiv, 2, 0, 1⟩ 24 = false ∧
    restlaufzeitGesondert ⟨.aktiv, 2, 2, 2⟩ 13 = true ∧ restlaufzeitGesondert ⟨.aktiv, 2, 2, 2⟩ 12 = false ∧ restlaufzeitGesondert ⟨.passiv, 3, 0, 7⟩ 24 = true ∧
    restlaufzeitGesondert ⟨.passiv, 3, 0, 3⟩ 24 = false ∧ restlaufzeitGesondert ⟨.aktiv, 2, 2, 1⟩ 24 = false := by decide

/-- Der Absatz des § 231, aus dem Posten der Gewinn-und-Verlust-Rechnung stammen (Abs 2 oder Abs 3). -/
inductive Absatz231 where
  /-- § 231 Abs 2. -/
  | abs2
  /-- § 231 Abs 3. -/
  | abs3
  deriving DecidableEq, Repr

/-- § 279 Z 2: Die Posten des § 231 Abs 2 Z 1 bis 3 und 5 und Abs 3 Z 1 bis 3 dürfen zu einem Posten „Rohergebnis“ zusammengefasst werden. `some true` heißt: die Zusammenfassung ist erlaubt; für andere Posten sagt die Bestimmung nichts (`none`).
    @key 10001702/p279/z2 -/
def rohergebnisZusammenfassbar (absatz : Absatz231) (z : Nat) : Option Bool :=
  match absatz with
  | .abs2 => if z == 1 || z == 2 || z == 3 || z == 5 then some true else none
  | .abs3 => if z == 1 || z == 2 || z == 3 then some true else none

/-- Die beiden Listen des § 279 Z 1 wörtlich, zum Festhalten jeder Zahl. -/
theorem para279_listen :
    zusaetzlichePosten =
  [ ⟨.aktiv, 1, 1, 2⟩, ⟨.aktiv, 1, 2, 1⟩, ⟨.aktiv, 1, 2, 2⟩, ⟨.aktiv, 1, 2, 3⟩, ⟨.aktiv, 1, 2, 4⟩, ⟨.aktiv, 1, 3, 1⟩, ⟨.aktiv, 1, 3, 2⟩, ⟨.aktiv, 1, 3, 3⟩, ⟨.aktiv, 1, 3, 4⟩,
    ⟨.aktiv, 2, 2, 2⟩, ⟨.aktiv, 2, 2, 3⟩, ⟨.aktiv, 2, 3, 1⟩, ⟨.passiv, 2, 0, 1⟩, ⟨.passiv, 2, 0, 2⟩, ⟨.passiv, 3, 0, 1⟩, ⟨.passiv, 3, 0, 2⟩, ⟨.passiv, 3, 0, 6⟩, ⟨.passiv, 3, 0, 7⟩ ]
  ∧ restlaufzeitPosten =
  [ ⟨.aktiv, 2, 2, 2⟩, ⟨.aktiv, 2, 2, 3⟩, ⟨.passiv, 3, 0, 1⟩, ⟨.passiv, 3, 0, 2⟩, ⟨.passiv, 3, 0, 6⟩, ⟨.passiv, 3, 0, 7⟩ ] := by decide

theorem para279_rohergebnis :
    rohergebnisZusammenfassbar .abs2 1 = some true ∧ rohergebnisZusammenfassbar .abs2 2 = some true ∧ rohergebnisZusammenfassbar .abs3 0 = none ∧ rohergebnisZusammenfassbar .abs3 2 = some true ∧ rohergebnisZusammenfassbar .abs2 3 = some true ∧ rohergebnisZusammenfassbar .abs2 4 = none ∧ rohergebnisZusammenfassbar .abs2 5 = some true ∧
    rohergebnisZusammenfassbar .abs2 6 = none ∧ rohergebnisZusammenfassbar .abs2 0 = none ∧ rohergebnisZusammenfassbar .abs3 1 = some true ∧ rohergebnisZusammenfassbar .abs3 3 = some true ∧
    rohergebnisZusammenfassbar .abs3 4 = none ∧ rohergebnisZusammenfassbar .abs3 5 = none := by decide

/-! ## § 280: Offenlegung des Konzernabschlusses -/

/-- Eine Unterlage nach § 280 Abs 1. -/
inductive KonzernUnterlage where
  /-- Z 1: der Konzernabschluss. -/
  | konzernabschluss
  /-- Z 1: der Konzernlagebericht. -/
  | konzernlagebericht
  /-- Z 2: der Bestätigungsvermerk zu den Unterlagen der Z 1. -/
  | bestaetigungsvermerk
  /-- Z 2: der Zusicherungsvermerk (gegebenenfalls). -/
  | zusicherungsvermerk
  /-- Z 3: der konsolidierte Corporate Governance-Bericht. -/
  | corporateGovernanceBericht
  /-- Z 4: der konsolidierte Bericht über Zahlungen an staatliche Stellen. -/
  | zahlungsbericht
  deriving DecidableEq, Repr

/-- § 280 Abs 1: Die gesetzlichen Vertreter eines Mutterunternehmens, das der entsprechenden gesetzlichen Aufstellungspflicht unterliegt, haben die Unterlagen beim Firmenbuchgericht einzureichen. Der Zusicherungsvermerk ist nur
    einzureichen, „gegebenenfalls“, das heißt wenn er erteilt wurde. `unterliegtAufstellungspflicht` ist die Pflicht zur Aufstellung der jeweiligen Unterlage.
    @key 10001702/p280/abs1/satz1, 10001702/p280/abs1/z1, 10001702/p280/abs1/z2, 10001702/p280/abs1/z3, 10001702/p280/abs1/z4 -/
def konzernEinzureichen (unterliegtAufstellungspflicht zusicherungsvermerkErteilt : Bool) : KonzernUnterlage → Bool
  | .zusicherungsvermerk => unterliegtAufstellungspflicht && zusicherungsvermerkErteilt
  | _ => unterliegtAufstellungspflicht

theorem konzern_unterlagen_beispiele :
    konzernEinzureichen true false .konzernabschluss = true ∧ konzernEinzureichen true false .konzernlagebericht = true ∧ konzernEinzureichen true false .bestaetigungsvermerk = true ∧
    konzernEinzureichen true false .zusicherungsvermerk = false ∧ konzernEinzureichen true true .zusicherungsvermerk = true ∧ konzernEinzureichen false true .zusicherungsvermerk = false ∧
    konzernEinzureichen true false .corporateGovernanceBericht = true ∧ konzernEinzureichen true false .zahlungsbericht = true ∧ konzernEinzureichen false false .konzernabschluss = false ∧
    konzernEinzureichen false false .zahlungsbericht = false := by decide

/-- § 280 Abs 1 Satz 1: Die Einreichung hat „gleichzeitig mit dem Jahresabschluss“ zu erfolgen (`gleichzeitig`). -/
def konzernGleichzeitig (jahresabschluss konzernUnterlage : Datum) : Wertung := gleichzeitig jahresabschluss konzernUnterlage

/-- § 280 Abs 1 Schlussteil Satz 1: Konzernabschlüsse einer großen Aktiengesellschaft sind gebührenfrei abfragbar; für andere Gesellschaften sagt der Satz nichts (`none`).
    Nicht modelliert ist der erste Teil des Satzes: „§ 277 Abs. 3 und Abs. 6 erster bis dritter Satz sind anzuwenden“ (Angabe der Posten in vollen 1 000 Euro; elektronische Einreichung, Aufnahme in die Urkundensammlung und öffentliche Zugänglichkeit,
    Bestätigung der Übereinstimmung bei nicht im Original eingereichten Unterlagen, Angabe des Datums der Aufstellung und der Unterschrift des Vermerks). Diese Regeln stehen in § 277 und werden hier für den Konzernabschluss nicht gerechnet;
    der Satz sagt in diesem Modell daher nur etwas über die Gebührenfreiheit.
    @key 10001702/p280/abs1/s1/satz1 -/
def konzernabschlussGebuehrenfrei (rechtsform : Rechtsform) (klasse : Klasse) : Option Bool :=
  if rechtsform == Rechtsform.aktiengesellschaft && klasse == Klasse.gross then some true else none

theorem konzern_gebuehrenfrei_beispiele :
    konzernabschlussGebuehrenfrei .aktiengesellschaft .gross = some true ∧ konzernabschlussGebuehrenfrei .aktiengesellschaft .mittel = none ∧
    konzernabschlussGebuehrenfrei .gmbh .gross = none ∧ konzernabschlussGebuehrenfrei .gmbh .mittel = none := by decide

/-- Ob ein Konzernabschluss in der Sprache nach § 280 Abs 2 hinterlegt ist: deutsch genügt, eine andere Sprache nur, wenn sie in internationalen Finanzkreisen gebräuchlich ist (eine Wertung; der Text nennt keine Sprache). -/
inductive Sprache where
  /-- deutsche Sprache. -/
  | deutsch
  /-- eine andere Sprache; die Eingabe sagt, ob sie in internationalen Finanzkreisen gebräuchlich ist. -/
  | andere (gebraeuchlichInFinanzkreisen : Wertung)
  deriving Repr

/-- § 280 Abs 2: Ist ein Tochterunternehmen in einen ausländischen Konzernabschluss mit befreiender Wirkung nach § 245 Abs 1 einbezogen, hat es ihn in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache
    beim zuständigen Firmenbuchgericht zu hinterlegen; das Gleiche gilt, falls eine große Kapitalgesellschaft in einen ausländischen Konzernabschluss einbezogen ist.
    @key 10001702/p280/abs2 -/
def auslandskonzernHinterlegen (tochterBefreitEinbezogen grosseKapitalgesellschaftEinbezogen : Bool) : Bool :=
  tochterBefreitEinbezogen || grosseKapitalgesellschaftEinbezogen

/-- Ob die Sprache der hinterlegten Fassung nach § 280 Abs 2 genügt. -/
def spracheGenuegt : Sprache → Wertung
  | .deutsch => .ja
  | .andere g => g

theorem konzern_hinterlegung_beispiele :
    konzernGleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = .nein ∧ konzernGleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 29⟩ = .offen ∧ auslandskonzernHinterlegen true false = true ∧ auslandskonzernHinterlegen false true = true ∧ auslandskonzernHinterlegen false false = false ∧ auslandskonzernHinterlegen true true = true ∧
    spracheGenuegt .deutsch = .ja ∧ spracheGenuegt (.andere .ja) = .ja ∧ spracheGenuegt (.andere .nein) = .nein ∧ spracheGenuegt (.andere .offen) = .offen := by decide

/-- Eine Angabe der Erklärung nach § 280 Abs 3. -/
inductive Angabe where
  /-- Z 1 lit a: der Befreiungstatbestand, falls das Mutterunternehmen nicht konzernberichterstattungspflichtig ist. -/
  | befreiungstatbestand
  /-- Z 1 lit b: ob und welcher Befreiungstatbestand von der konsolidierten Nachhaltigkeitsberichterstattung vorliegt, falls es konzernberichterstattungspflichtig ist. -/
  | befreiungNachhaltigkeit
  /-- Z 2: ob die Kriterien des § 267b erfüllt sind. -/
  | kriterien267b
  /-- Z 3: ob die Kriterien des § 267c Abs 1 erster Satz erfüllt sind. -/
  | kriterien267c
  /-- Z 3: falls ja, ob das Unternehmen nach § 267c Abs 2 befreit ist. -/
  | befreiung267c
  deriving DecidableEq, Repr

/-- § 280 Abs 3 Z 1 bis 3: Die Erklärung muss enthalten, ob das Mutterunternehmen der Konzernberichterstattungspflicht unterliegt; falls nein den Befreiungstatbestand (lit a), falls ja ob und welcher Befreiungstatbestand von der
    konsolidierten Nachhaltigkeitsberichterstattung vorliegt (lit b); ob es die Kriterien des § 267b erfüllt (Z 2); ob es die Kriterien des § 267c Abs 1 erster Satz erfüllt und, falls ja, ob es nach § 267c Abs 2 befreit ist (Z 3).
    Nicht modelliert ist der Schlussteil: „§ 277 Abs. 4 zweiter Satz ist anzuwenden“ (die Erklärung kann auch von einem gesetzlichen Vertreter im Namen der übrigen, von einem Revisionsverband oder von einem berufsmäßigen Parteienvertreter im Namen der vertretungsbefugten Organe abgegeben werden);
    `erklaerungAngabe` sagt daher nur, welche Angaben die Erklärung enthält, nicht, wer sie abgeben kann.
    @key 10001702/p280/abs3 -/
def erklaerungAngabe (unterliegtKonzernberichterstattung erfuellt267c : Bool) : Angabe → Bool
  | .befreiungstatbestand => !unterliegtKonzernberichterstattung
  | .befreiungNachhaltigkeit => unterliegtKonzernberichterstattung
  | .kriterien267b => true
  | .kriterien267c => true
  | .befreiung267c => erfuellt267c

theorem erklaerung_inhalt_beispiele :
    erklaerungAngabe true false .befreiungstatbestand = false ∧ erklaerungAngabe false false .befreiungstatbestand = true ∧
    erklaerungAngabe true false .befreiungNachhaltigkeit = true ∧ erklaerungAngabe false false .befreiungNachhaltigkeit = false ∧
    erklaerungAngabe true false .kriterien267b = true ∧ erklaerungAngabe false false .kriterien267b = true ∧ erklaerungAngabe true false .kriterien267c = true ∧
    erklaerungAngabe true true .befreiung267c = true ∧ erklaerungAngabe true false .befreiung267c = false := by decide

/-- § 280 Abs 3 Satz 1: Die Erklärung ist „spätestens mit den Einreichungen gemäß Abs 1 oder § 277 Abs 1“ abzugeben. Vor beiden Einreichungen oder am Tag der früheren: `ja`; nach beiden: `nein`; dazwischen `offen` (der Text sagt nicht,
    ob die frühere oder die spätere Einreichung gemeint ist).
    @key 10001702/p280/abs3/satz1 -/
def erklaerungZeitpunkt (erklaerung einreichungAbs1 einreichungPara277 : Datum) : Wertung :=
  let frueher := if einreichungAbs1.le einreichungPara277 then einreichungAbs1 else einreichungPara277
  let spaeter := if einreichungAbs1.le einreichungPara277 then einreichungPara277 else einreichungAbs1
  if erklaerung.le frueher then .ja else if erklaerung.le spaeter then .offen else .nein

theorem erklaerung_zeitpunkt_beispiele :
    erklaerungZeitpunkt ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 20⟩ = .ja ∧ erklaerungZeitpunkt ⟨2026, 6, 10⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 20⟩ = .ja ∧
    erklaerungZeitpunkt ⟨2026, 6, 11⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 20⟩ = .offen ∧ erklaerungZeitpunkt ⟨2026, 6, 20⟩ ⟨2026, 6, 20⟩ ⟨2026, 6, 10⟩ = .offen ∧
    erklaerungZeitpunkt ⟨2026, 6, 21⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 20⟩ = .nein ∧ erklaerungZeitpunkt ⟨2026, 6, 10⟩ ⟨2026, 6, 20⟩ ⟨2026, 6, 10⟩ = .ja := by decide

/-! ## § 280a: Zweigniederlassungen ausländischer Kapitalgesellschaften -/

/-- § 280a: Sofern bei Zweigniederlassungen ausländischer Kapitalgesellschaften die Unterlagen der Rechnungslegung nicht über das System der Registervernetzung in deutscher Sprache oder in einer in internationalen Finanzkreisen
    gebräuchlichen Sprache abrufbar sind, haben die Vertreter der Zweigniederlassung sie nach den §§ 277, 281 und 282 in dieser Sprache offenzulegen. Sind sie abrufbar, sagt die Bestimmung nichts (`none`).
    @key 10001702/p280a/t1 -/
def zweigniederlassungOffenlegen (ueberRegistervernetzungAbrufbar : Bool) : Option Bool :=
  if ueberRegistervernetzungAbrufbar then none else some true

theorem zweigniederlassung_beispiele :
    zweigniederlassungOffenlegen false = some true ∧ zweigniederlassungOffenlegen true = none := by decide

/-! ## § 281: Form und Inhalt der Unterlagen bei der Offenlegung -/

/-- § 281 Abs 1 Satz 1: Bei der vollständigen oder teilweisen Offenlegung sind die Unterlagen so wiederzugeben, wie sie aufgestellt wurden und wie sie der Abschlussprüfer seinem Prüfungsurteil zugrunde gelegt hat; beides muss zutreffen.
    @key 10001702/p281/abs1/satz1 -/
def wiedergabeEntspricht (wieAufgestellt wieVomPrueferZugrundegelegt : Bool) : Bool := wieAufgestellt && wieVomPrueferZugrundegelegt

/-- Die Pflicht zur Wiedergabe des Vermerks nach § 281 Abs 1 Satz 2. -/
structure Vermerkwiedergabe where
  /-- der vollständige Wortlaut ist wiederzugeben. -/
  vollerWortlaut : Bool
  /-- es ist darauf hinzuweisen, dass sich der Bestätigungsvermerk auf den vollständigen Jahresabschluss bezieht. -/
  hinweisAufVollstaendigen : Bool
  deriving DecidableEq, Repr

/-- § 281 Abs 1 Satz 2: Wurden die Unterlagen auf Grund gesetzlicher Vorschriften geprüft, ist der vollständige Wortlaut des Bestätigungs- und Zusicherungsvermerks wiederzugeben; wird der Jahresabschluss wegen der Inanspruchnahme
    von Erleichterungen nur teilweise offengelegt und bezieht sich der Bestätigungsvermerk auf den vollständigen Jahresabschluss, ist darauf hinzuweisen. Ohne gesetzliche Prüfung sagt der Satz nichts (`none`).
    @key 10001702/p281/abs1/satz2 -/
def vermerkWiedergabe (gesetzlichGeprueft nurTeilweiseOffengelegt vermerkBeziehtSichAufVollstaendigen : Bool) : Option Vermerkwiedergabe :=
  if gesetzlichGeprueft then some ⟨true, nurTeilweiseOffengelegt && vermerkBeziehtSichAufVollstaendigen⟩ else none

/-- Die Pflichten bei einer Veröffentlichung in anderer Form nach § 281 Abs 2. -/
structure AndereForm where
  /-- Satz 1: in einer Überschrift ist darauf hinzuweisen, dass es sich nicht um eine der gesetzlichen Form entsprechende Veröffentlichung handelt. -/
  hinweisInUeberschrift : Bool
  /-- Satz 2: ein Bestätigungsvermerk oder Zusicherungsvermerk darf beigefügt werden. -/
  vermerkDarfBeigefuegtWerden : Bool
  /-- Satz 3: bei verpflichtender Prüfung ist über den Inhalt der Vermerke zu berichten. -/
  berichtUeberVermerkInhalt : Bool
  /-- Satz 4: anzugeben, ob die Offenlegung beim Firmenbuch bereits erfolgt ist. -/
  angabeOffenlegungErfolgt : Bool
  deriving DecidableEq, Repr

/-- § 281 Abs 2: Werden die Unterlagen in Veröffentlichungen, die nicht durch Gesetz, Gesellschaftsvertrag oder Satzung vorgeschrieben sind, nicht in der gesetzlichen Form wiedergegeben, ist auf die abweichende Form hinzuweisen,
    ein Vermerk darf nicht beigefügt werden, bei verpflichtender Prüfung ist über dessen Inhalt zu berichten, und es ist anzugeben, ob die Offenlegung schon erfolgt ist.
    Abs 2 gilt nur für Veröffentlichungen, die nicht durch Gesetz, Gesellschaftsvertrag oder Satzung vorgeschrieben sind (`vorgeschrieben = false`); ist die Veröffentlichung vorgeschrieben, aber in abweichender Form, verstößt sie gegen Abs 1
    und löst die Pflichten des Abs 2 nicht aus (`none`). Entspricht die Wiedergabe der gesetzlichen Form, regelt Abs 2 ebenfalls nichts (`none`).
    @key 10001702/p281/abs2 -/
def andereFormPflichten (vorgeschrieben inGesetzlicherForm verpflichtendGeprueft : Bool) : Option AndereForm :=
  if !vorgeschrieben && !inGesetzlicherForm then some ⟨true, false, verpflichtendGeprueft, true⟩ else none

/-- § 281 Abs 4: Muss ein Unternehmen nach dem Unionsrecht Teile seiner Nachhaltigkeitsberichterstattung durch eine akkreditierte unabhängige dritte Partei überprüfen lassen, ist der Bericht entweder als Anlage zum Lagebericht
    oder auf andere öffentlich zugängliche Weise bereitzustellen. Besteht die Pflicht nicht, sagt die Bestimmung nichts (`none`).
    @key 10001702/p281/abs4 -/
def drittberichtBereitgestellt (unionsrechtlichVerpflichtet alsAnlageZumLagebericht oeffentlichZugaenglich : Bool) : Option Bool :=
  if unionsrechtlichVerpflichtet then some (alsAnlageZumLagebericht || oeffentlichZugaenglich) else none

/-- Die Unterschrift unter dem offengelegten Jahresabschluss (RW0001021). -/
inductive Unterschrift where
  /-- händisch. -/
  | haendisch
  /-- elektronisch mittels Handysignatur. -/
  | handysignatur
  /-- eine andere elektronische Signatur. -/
  | andereElektronisch
  deriving DecidableEq, Repr

/-- RW0001021: Der Jahresabschluss ist von sämtlichen gesetzlichen Vertretern unterfertigt offenzulegen; wird er elektronisch eingereicht, muss er entweder händisch oder mittels Handysignatur elektronisch unterschrieben sein.
    Unterschreiben nicht alle, ist die Pflicht verletzt (`nein`); ob eine andere elektronische Signatur genügt, sagt der Rechtssatz nicht (`offen`). -/
def unterschriftGenuegt (alleGesetzlichenVertreterUnterschrieben : Bool) : Unterschrift → Wertung
  | .haendisch => Wertung.ofBool alleGesetzlichenVertreterUnterschrieben
  | .handysignatur => Wertung.ofBool alleGesetzlichenVertreterUnterschrieben
  | .andereElektronisch => if alleGesetzlichenVertreterUnterschrieben then .offen else .nein

theorem form_beispiele :
    wiedergabeEntspricht true true = true ∧ wiedergabeEntspricht true false = false ∧ wiedergabeEntspricht false true = false ∧ wiedergabeEntspricht false false = false ∧
    vermerkWiedergabe true false false = some ⟨true, false⟩ ∧ vermerkWiedergabe true true true = some ⟨true, true⟩ ∧ vermerkWiedergabe true true false = some ⟨true, false⟩ ∧
    vermerkWiedergabe true false true = some ⟨true, false⟩ ∧ vermerkWiedergabe false true true = none ∧
    andereFormPflichten false true true = none ∧ andereFormPflichten false false true = some ⟨true, false, true, true⟩ ∧ andereFormPflichten false false false = some ⟨true, false, false, true⟩ ∧
    andereFormPflichten true false true = none ∧ andereFormPflichten true false false = none ∧ andereFormPflichten true true true = none ∧
    drittberichtBereitgestellt true true false = some true ∧ drittberichtBereitgestellt true false true = some true ∧ drittberichtBereitgestellt true false false = some false ∧
    drittberichtBereitgestellt false true true = none ∧
    unterschriftGenuegt true .haendisch = .ja ∧ unterschriftGenuegt false .haendisch = .nein ∧ unterschriftGenuegt true .handysignatur = .ja ∧ unterschriftGenuegt false .handysignatur = .nein ∧
    unterschriftGenuegt true .andereElektronisch = .offen ∧ unterschriftGenuegt false .andereElektronisch = .nein := by decide

/-! ## § 281a: Übermittlung an die Sammelstelle für das europäische Zugangsportal -/

/-- § 281a Abs 1 Satz 1: Pflichtig sind die gesetzlichen Vertreter von Gesellschaften, die in den Anwendungsbereich des § 243b Abs 1 „und“ des § 267a Abs 1 fallen, und die Vertreter von Gesellschaften oder Zweigniederlassungen im Anwendungsbereich
    des § 2 Abs 1 DriBeG. Ob beide Bestimmungen zugleich erfüllt sein müssen, sagt der Text nicht: beide `ja`, nur eine `offen`, keine `nein`; der Anwendungsbereich des DriBeG genügt für sich.
    @key 10001702/p281a/abs1/satz1 -/
def uebermittlungspflichtig (imAnwendungsbereich243b imAnwendungsbereich267a imAnwendungsbereichDriBeG : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool imAnwendungsbereichDriBeG)
    (if imAnwendungsbereich243b && imAnwendungsbereich267a then .ja else if imAnwendungsbereich243b || imAnwendungsbereich267a then .offen else .nein)

theorem uebermittlungspflichtig_beispiele :
    uebermittlungspflichtig true true false = .ja ∧ uebermittlungspflichtig true false false = .offen ∧ uebermittlungspflichtig false true false = .offen ∧
    uebermittlungspflichtig false false false = .nein ∧ uebermittlungspflichtig false false true = .ja ∧ uebermittlungspflichtig true false true = .ja := by decide

/-- Eine Unterlage nach § 281a Abs 1 Z 1 bis 5. -/
inductive EsapUnterlage where
  /-- Z 1: der Lagebericht und der konsolidierte Lagebericht samt Angaben nach Art 8 der Verordnung (EU) 2020/852. -/
  | lagebericht
  /-- Z 2: der Jahresabschluss und der Konzernabschluss. -/
  | abschluss
  /-- Z 3: der Bestätigungsvermerk und der Zusicherungsvermerk. -/
  | vermerke
  /-- Z 4: die Nachhaltigkeitsberichte betreffend Drittlandunternehmen samt Prüfungsurteil und gegebenenfalls Erklärungen nach § 4 Abs 3 und 4 DriBeG. -/
  | nachhaltigkeitDrittland
  /-- Z 5: der Bericht und der konsolidierte Bericht über Zahlungen an staatliche Stellen. -/
  | zahlungsbericht
  deriving DecidableEq, Repr

/-- § 281a Abs 1 Z 1 bis 5: Die Unterlagen sind gleichzeitig mit der Offenlegung beim Firmenbuchgericht der Sammelstelle zu übermitteln. Z 1, 2, 3 und 5 treffen jede pflichtige Gesellschaft; Z 4 betrifft Nachhaltigkeitsberichte
    betreffend Drittlandunternehmen: ohne Drittlandbezug sagt der Text nicht, ob sie zu übermitteln sind (`offen`).
    @key 10001702/p281a/abs1/z1, 10001702/p281a/abs1/z2, 10001702/p281a/abs1/z3, 10001702/p281a/abs1/z4, 10001702/p281a/abs1/z5 -/
def unterlagePflicht (pflichtig : Wertung) (drittlandBezug : Bool) : EsapUnterlage → Wertung
  | .nachhaltigkeitDrittland => Wertung.und pflichtig (if drittlandBezug then .ja else .offen)
  | _ => pflichtig

/-- § 281a Abs 1 Satz 1: Die Übermittlung hat „gleichzeitig“ mit der Offenlegung beim Firmenbuchgericht zu erfolgen (`gleichzeitig`). -/
def uebermittlungGleichzeitig (offenlegung uebermittlung : Datum) : Wertung := gleichzeitig offenlegung uebermittlung

/-- § 281a Abs 2: Die Informationen sind in einem datenextrahierbaren Format zu übermitteln oder, sofern vorgeschrieben, in einem maschinenlesbaren Format. Ist ein maschinenlesbares Format vorgeschrieben, genügt nur dieses (`ja`, sonst `nein`);
    sonst genügt das datenextrahierbare (`ja`), ein maschinenlesbares allein ist `offen` (der Text sagt nicht, ob es auch ohne Vorschrift genügt).
    @key 10001702/p281a/abs2 -/
def formatGenuegt (maschinenlesbarVorgeschrieben datenextrahierbar maschinenlesbar : Bool) : Wertung :=
  if maschinenlesbarVorgeschrieben then Wertung.ofBool maschinenlesbar
  else if datenextrahierbar then .ja
  else if maschinenlesbar then .offen
  else .nein

/-- Die Angaben der Übermittlung (§ 281a Abs 3): Name, Rechtsträgerkennung, Größenklasse, Wirtschaftszweig, Art der Information, personenbezogene Daten, und beim befreiten Tochterunternehmen Name und Kennung des Mutterunternehmens. -/
structure Metadaten where
  /-- Z 1: alle Namen der Gesellschaft oder Zweigniederlassung. -/
  namen : Bool
  /-- Z 1: der Name des Mutterunternehmens. -/
  namenMutter : Bool
  /-- Z 2: die Rechtsträgerkennung der Gesellschaft oder Zweigniederlassung. -/
  kennung : Bool
  /-- Z 2: die Rechtsträgerkennung des Mutterunternehmens. -/
  kennungMutter : Bool
  /-- Z 3: die Größenklasse. -/
  groessenklasse : Bool
  /-- Z 4: der Wirtschaftszweig. -/
  wirtschaftszweig : Bool
  /-- Z 5: die Art der Informationen. -/
  art : Bool
  /-- Z 6: die Angabe, ob personenbezogene Daten enthalten sind. -/
  personenbezogeneDaten : Bool
  deriving DecidableEq, Repr

/-- § 281a Abs 3: Die Übermittlung muss die Metadaten Z 1 bis 6 enthalten. Ist die berichterstattende Gesellschaft ein befreites Tochterunternehmen im Sinn des § 243b Abs 7 oder § 267a Abs 8, ist auch der Name des Mutterunternehmens
    anzugeben und, soweit verfügbar, dessen Rechtsträgerkennung.
    @key 10001702/p281a/abs3 -/
def metadatenGenuegen (befreitesTochterunternehmen kennungMutterVerfuegbar : Bool) (m : Metadaten) : Bool :=
  m.namen && m.kennung && m.groessenklasse && m.wirtschaftszweig && m.art && m.personenbezogeneDaten &&
    (!befreitesTochterunternehmen || m.namenMutter) && (!(befreitesTochterunternehmen && kennungMutterVerfuegbar) || m.kennungMutter)

/-- § 281a Abs 4 Satz 1: Hat ein Unternehmen die Informationen der Oesterreichischen Kontrollbank AG übermittelt, gelten die Pflichten nach Abs 1 als erfüllt, sofern die Metadaten die Anforderungen des Abs 3 erfüllen. Die Mitteilung nach Satz 2
    gehört nach dem Wortlaut nicht zur Voraussetzung (`_mitteilungErfolgt` ohne Wirkung, `oekb_erfuellung_ohne_mitteilung`).
    @key 10001702/p281a/abs4/satz1 -/
def oekbPflichtErfuellt (anOekbUebermittelt metadatenErfuellt : Bool) (_mitteilungErfolgt : Bool) : Bool := anOekbUebermittelt && metadatenErfuellt

theorem oekb_erfuellung_ohne_mitteilung (a m b₁ b₂ : Bool) : oekbPflichtErfuellt a m b₁ = oekbPflichtErfuellt a m b₂ := rfl

/-- § 281a Abs 4 Satz 2: Die Übermittlung an die Kontrollbank ist anlässlich der Einreichung mitzuteilen.
    @key 10001702/p281a/abs4/satz2 -/
def oekbMitteilungErforderlich (anOekbUebermittelt : Bool) : Bool := anOekbUebermittelt

/-- § 281a Abs 5: Für Zwecke des Abs 3 Z 2 sind die Unternehmen verpflichtet, sich eine Rechtsträgerkennung ausstellen zu lassen; die Pflicht ist erfüllt, wenn das Unternehmen eine Kennung hat.
    @key 10001702/p281a/abs5 -/
def kennungPflichtErfuellt (hatKennung : Bool) : Bool := hatKennung

theorem metadaten_beispiele :
    metadatenGenuegen false false ⟨true, false, true, false, true, true, true, true⟩ = true ∧ metadatenGenuegen false false ⟨false, false, true, false, true, true, true, true⟩ = false ∧
    metadatenGenuegen false false ⟨true, false, false, false, true, true, true, true⟩ = false ∧ metadatenGenuegen false false ⟨true, false, true, false, false, true, true, true⟩ = false ∧
    metadatenGenuegen false false ⟨true, false, true, false, true, false, true, true⟩ = false ∧ metadatenGenuegen false false ⟨true, false, true, false, true, true, false, true⟩ = false ∧
    metadatenGenuegen false false ⟨true, false, true, false, true, true, true, false⟩ = false ∧
    metadatenGenuegen true false ⟨true, false, true, false, true, true, true, true⟩ = false ∧ metadatenGenuegen true false ⟨true, true, true, false, true, true, true, true⟩ = true ∧
    metadatenGenuegen true true ⟨true, true, true, false, true, true, true, true⟩ = false ∧ metadatenGenuegen true true ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    metadatenGenuegen false true ⟨true, false, true, false, true, true, true, true⟩ = true ∧
    formatGenuegt true true false = .nein ∧ formatGenuegt true false true = .ja ∧ formatGenuegt false true false = .ja ∧ formatGenuegt false false true = .offen ∧ formatGenuegt false false false = .nein ∧
    unterlagePflicht .ja true .nachhaltigkeitDrittland = .ja ∧ unterlagePflicht .ja false .nachhaltigkeitDrittland = .offen ∧ unterlagePflicht .nein true .nachhaltigkeitDrittland = .nein ∧
    unterlagePflicht .ja false .lagebericht = .ja ∧ unterlagePflicht .ja false .abschluss = .ja ∧ unterlagePflicht .nein true .zahlungsbericht = .nein ∧ unterlagePflicht .offen false .vermerke = .offen ∧
    uebermittlungGleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = .ja ∧ uebermittlungGleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = .nein ∧ uebermittlungGleichzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 29⟩ = .offen ∧
    kennungPflichtErfuellt true = true ∧ kennungPflichtErfuellt false = false ∧ oekbMitteilungErforderlich true = true ∧ oekbMitteilungErforderlich false = false := by decide

theorem oekb_beispiele :
    oekbPflichtErfuellt true true false = true ∧ oekbPflichtErfuellt true false true = false ∧ oekbPflichtErfuellt false true true = false ∧ oekbPflichtErfuellt false false false = false := by decide

end AustrianLawLean.UGB.OffenlegungKleineMittelgrosse
