import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.Sicherstellung
import AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen

/-!
# Widerspruch gegen die Sicherstellung, Ende und Verwahrung der Sicherstellung, Beschlagnahme und Verwertung von Vermögenswerten (§§ 112, 112a, 113, 114, 115, 115a StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 112 (`NOR40267177`), § 112a (`NOR40267178`), § 113 (`NOR40267179`), § 114 (`NOR40267180`), § 115 (`NOR40267181`), § 115a (`NOR40267182`).

Das Modul rechnet, **wer der Sicherstellung von Unterlagen wegen eines Verschwiegenheitsrechts widersprechen kann und was dann mit den Unterlagen geschieht** (§ 112, § 112a), **wie die Sicherstellung endet und wer verwahrt** (§ 113, § 114), **wann Beschlagnahme zulässig ist und wann sie aufzuheben ist** (§ 115) und **wann Vermögenswerte zu verwerten sind** (§ 115a). Die Sicherstellung von Datenträgern und Daten (§§ 110, 111, 115f, 115g) steht in `StPO.Sicherstellung`, die Begriffe (§ 109) in `StPO.ErmittlungsmassnahmenDefinitionen`.

Zitate:
* **§ 112 StPO:**
  * § 112 Abs 1 Satz 1: „Widerspricht die von der Sicherstellung betroffene oder anwesende Person, auch wenn sie selbst der Tat beschuldigt ist, der Sicherstellung von schriftlichen Aufzeichnungen oder Daten (§ 111 Abs. 2) unter Berufung auf ein gesetzlich anerkanntes Recht auf Verschwiegenheit, das bei sonstiger Nichtigkeit nicht durch Sicherstellung umgangen werden darf, so sind diese Unterlagen auf geeignete Art und Weise gegen unbefugte Einsichtnahme oder Veränderung zu sichern und bei Gericht zu hinterlegen.“
  * § 112 Abs 1 Satz 2: „Auf Antrag des Betroffenen sind die Unterlagen jedoch bei der Staatsanwaltschaft zu hinterlegen, die sie vom Ermittlungsakt getrennt aufzubewahren hat.“
  * § 112 Abs 1 Satz 3: „In beiden Fällen dürfen die Unterlagen von Staatsanwaltschaft oder Kriminalpolizei nicht eingesehen werden, solange nicht über die Einsicht nach den folgenden Absätzen entschieden worden ist.“
  * § 112 Abs 2 Satz 1: „Der Betroffene ist aufzufordern, binnen einer angemessenen, 14 Tage nicht unterschreitenden Frist jene Teile der Aufzeichnungen oder Daten (§ 111 Abs. 2) konkret zu bezeichnen, deren Offenlegung eine Umgehung seiner Verschwiegenheit bedeuten würde; zu diesem Zweck ist er berechtigt, in die hinterlegten Unterlagen Einsicht zu nehmen.“
  * § 112 Abs 2 Satz 2: „Unterlässt der Betroffene eine solche Bezeichnung, so sind die Unterlagen zum Akt zu nehmen und auszuwerten.“
  * § 112 Abs 2 Satz 3: „Anderenfalls hat das Gericht, im Fall eines Antrags nach Abs. 1 vorletzter Satz jedoch die Staatsanwaltschaft die Unterlagen unter Beiziehung des Betroffenen sowie gegebenenfalls geeigneter Hilfskräfte oder eines Sachverständigen zu sichten und anzuordnen, ob und in welchem Umfang sie zum Akt genommen werden dürfen.“
  * § 112 Abs 2 Satz 4: „Unterlagen, die nicht zum Akt genommen werden, sind dem Betroffenen auszufolgen.“
  * § 112 Abs 2 Satz 5: „Aus deren Sichtung gewonnene Erkenntnisse dürfen bei sonstiger Nichtigkeit nicht für weitere Ermittlungen oder als Beweis verwendet werden.“
  * § 112 Abs 3 Satz 1: „Gegen die Anordnung der Staatsanwaltschaft kann der Betroffene Einspruch erheben, in welchem Fall die Unterlagen dem Gericht vorzulegen sind, das zu entscheiden hat, ob und in welchem Umfang sie zum Akt genommen werden dürfen; Abs. 2 letzter Satz gilt.“
  * § 112 Abs 3 Satz 2: „Einer Beschwerde gegen den Beschluss des Gerichts kommt aufschiebende Wirkung zu.“
* **§ 112a StPO:**
  * § 112a Abs 1 Satz 1: „Widerspricht eine von einer Sicherstellung betroffene Behörde oder öffentliche Dienststelle der Sicherstellung von schriftlichen Aufzeichnungen oder Daten (§ 111 Abs. 2) unter Berufung darauf, dass diese“
  * § 112a Abs 1 Z 1: „Informationen enthalten, die aufgrund gesetzlicher Vorschriften oder der gemäß § 12 Bundesministeriengesetz 1986, BGBl. Nr. 76/1986, ergangenen Geheimschutzordnung des Bundes – GehSO klassifizierte nachrichtendienstliche Informationen sind, deren Geheimhaltung das Interesse an der Strafverfolgung im Einzelfall überwiegt, oder“
  * § 112a Abs 1 Z 2: „von ausländischen Sicherheitsbehörden oder Sicherheitsorganisationen (§ 2 Abs. 2 Polizeikooperationsgesetz – PolKG, BGBl. I Nr. 104/1997) klassifiziert übermittelte Informationen enthalten und nur mit deren vorheriger Zustimmung zu anderen als den der Übermittlung zugrundeliegenden Zwecken verarbeitet werden dürfen,“
  * § 112a Abs 1 Schlussteil Satz 1: „so sind diese Unterlagen auf geeignete Art und Weise gegen unbefugte Einsichtnahme oder Veränderung zu sichern und bei Gericht zu hinterlegen.“
  * § 112a Abs 1 Schlussteil Satz 2: „Die Unterlagen dürfen von Staatsanwaltschaft oder Kriminalpolizei nicht eingesehen werden, solange nicht über die Einsicht nach den folgenden Absätzen entschieden worden ist.“
  * § 112a Abs 2 Satz 1: „Die Behörde oder öffentliche Dienststelle (Abs. 1) ist aufzufordern, binnen einer angemessenen, 14 Tage nicht unterschreitenden Frist jene Teile der Unterlagen konkret zu bezeichnen, deren Offenlegung einer der in Abs. 1 genannten Gründe entgegenstehen würde; zu diesem Zweck ist sie berechtigt, in die hinterlegten Unterlagen Einsicht zu nehmen.“
  * § 112a Abs 2 Satz 2: „Überdies hat sie binnen der gesetzten Frist im Falle eines Widerspruchs aus dem Grund des“
  * § 112a Abs 2 Z 1: „Abs. 1 Z 1 das überwiegende Interesse an der Geheimhaltung im Einzelnen anzuführen und zu begründen,“
  * § 112a Abs 2 Z 2: „Abs. 1 Z 2 mitzuteilen, ob die ausländische Sicherheitsbehörde oder Sicherheitsorganisation der Verarbeitung für die in der Anordnung der Sicherstellung genannten Zwecke zugestimmt hat.“
  * § 112a Abs 3 Satz 1: „Unterlässt die Behörde oder öffentliche Dienststelle eine solche Bezeichnung, so sind die Unterlagen zum Akt zu nehmen und auszuwerten.“
  * § 112a Abs 3 Satz 2: „Anderenfalls hat das Gericht die Unterlagen unter Beiziehung der Behörde oder öffentlichen Dienststelle sowie gegebenenfalls geeigneter Hilfskräfte oder eines Sachverständigen zu sichten und anzuordnen, ob und in welchem Umfang sie zum Akt genommen werden dürfen.“
  * § 112a Abs 3 Satz 3: „Unterlagen, die nicht zum Akt genommen werden, sind der Behörde oder öffentlichen Dienststelle auszufolgen.“
  * § 112a Abs 3 Satz 4: „Aus deren Sichtung gewonnene Erkenntnisse dürfen bei sonstiger Nichtigkeit nicht für weitere Ermittlungen oder als Beweis verwendet werden.“
  * § 112a Abs 4: „Der Behörde oder öffentlichen Dienststelle steht gegen den Beschluss des Gerichts Beschwerde zu; diese hat aufschiebende Wirkung.“
* **§ 113 StPO:**
  * § 113 Abs 1 Satz 1: „Die Sicherstellung endet,“
  * § 113 Abs 1 Z 1: „wenn die Kriminalpolizei sie aufhebt (Abs. 2),“
  * § 113 Abs 1 Z 2: „wenn die Staatsanwaltschaft die Aufhebung anordnet (Abs. 3),“
  * § 113 Abs 1 Z 3: „wenn das Gericht die Beschlagnahme anordnet.“
  * § 113 Abs 2 Satz 1: „Die Kriminalpolizei hat der Staatsanwaltschaft über jede Sicherstellung unverzüglich, längstens jedoch binnen 14 Tagen zu berichten (§ 100 Abs. 2 Z 2), soweit sie eine Sicherstellung nach § 110 Abs. 3 nicht zuvor wegen Fehlens oder Wegfalls der Voraussetzungen aufhebt.“
  * § 113 Abs 2 Satz 2: „Dieser Bericht kann jedoch mit dem nächstfolgenden verbunden werden, wenn dadurch keine wesentlichen Interessen des Verfahrens oder von Personen beeinträchtigt werden und die sichergestellten Gegenstände und Vermögenswerte geringwertig sind, sich in niemandes Verfügungsmacht befinden oder ihr Besitz allgemein verboten ist (§ 445a Abs. 1).“
  * § 113 Abs 2 Satz 3: „Im Fall des § 110 Abs. 3 Z 4 hat die Kriminalpolizei nach den Bestimmungen der §§ 3, 4 und 6 des Produktpirateriegesetzes 2004, BGBl. I Nr. 56/2004, vorzugehen.“
  * § 113 Abs 3: „Die Staatsanwaltschaft hat im Fall einer Sicherstellung nach § 109 Z 1 lit. b sogleich bei Gericht die Beschlagnahme zu beantragen oder, wenn deren Voraussetzungen nicht vorliegen oder weggefallen sind, die Aufhebung der Sicherstellung anzuordnen.“
  * § 113 Abs 4 Satz 1: „Im Fall einer Sicherstellung von Gegenständen oder Vermögenswerten (§ 109 Z 1 lit. a) findet eine Beschlagnahme auch auf Antrag nicht statt, wenn sich die Sicherstellung auf Gegenstände oder Vermögenswerte im Sinne des § 110 Abs. 3 Z 1 lit. a und d oder Z 2 bezieht oder der Sicherungszweck durch andere behördliche Maßnahmen erfüllt werden kann.“
  * § 113 Abs 4 Satz 2: „In diesen Fällen hat die Staatsanwaltschaft die erforderlichen Verfügungen über die sichergestellten Gegenstände oder Vermögenswerte und ihre weitere Verwahrung zu treffen und gegebenenfalls die Sicherstellung aufzuheben.“
* **§ 114 StPO:**
  * § 114 Abs 1: „Für die Verwahrung sichergestellter Gegenstände und Vermögenswerte hat bis zur Berichterstattung über die Sicherstellung (§ 113 Abs. 2) die Kriminalpolizei, danach die Staatsanwaltschaft zu sorgen.“
  * § 114 Abs 1a Satz 1: „Sichergestellte Kryptowerte sind auf behördeneigene Infrastruktur der Kriminalpolizei zu transferieren und dort zu verwahren.“
  * § 114 Abs 1a Satz 2: „Soweit dies aus rechtlichen oder tatsächlichen Gründen erforderlich ist, kann die Staatsanwaltschaft anordnen, dass die Verwahrung von Kryptowerten auch nach der Berichterstattung durch die Kriminalpolizei erfolgt.“
  * § 114 Abs 2 Satz 1: „Wenn der Grund für die weitere Verwahrung sichergestellter Gegenstände und Vermögenswerte wegfällt, sind diese sogleich jener Person auszufolgen, in deren Verfügungsmacht sie sichergestellt wurden, es sei denn, dass diese Person offensichtlich nicht berechtigt ist.“
  * § 114 Abs 2 Satz 2: „In diesem Fall sind sie der berechtigten Person auszufolgen oder, wenn eine solche nicht ersichtlich ist und nicht ohne unverhältnismäßigen Aufwand festgestellt werden kann, nach § 1425 ABGB gerichtlich zu hinterlegen.“
  * § 114 Abs 2 Satz 3: „Die hievon betroffenen Personen sind zu verständigen.“
* **§ 115 StPO:**
  * § 115 Abs 1 Satz 1: „Beschlagnahme ist zulässig, wenn die sichergestellten Gegenstände und Vermögenswerte voraussichtlich“
  * § 115 Abs 1 Z 1: „im weiteren Verfahren als Beweismittel erforderlich sein werden,“
  * § 115 Abs 1 Z 2: „privatrechtlichen Ansprüchen unterliegen oder“
  * § 115 Abs 1 Z 3: „dazu dienen werden, eine gerichtliche Entscheidung auf Konfiskation (§ 19a StGB), auf Verfall (§ 20 StGB), auf erweiterten Verfall (§ 20b StGB), auf Einziehung (§ 26 StGB) oder eine andere gesetzlich vorgesehene vermögensrechtliche Anordnung zu sichern.“
  * § 115 Abs 2: „Über die Beschlagnahme hat das Gericht auf Antrag der Staatsanwaltschaft oder einer von der Sicherstellung betroffenen Person unverzüglich zu entscheiden.“
  * § 115 Abs 3 Satz 1: „§ 110 Abs. 4 gilt sinngemäß.“
  * § 115 Abs 3 Satz 2: „Gegebenenfalls ist die Beschlagnahme auf die dort angeführten Aufnahmen und Kopien zu beschränken.“
  * § 115 Abs 4: „Für eine Beschlagnahme durch Drittverbot und Veräußerungs- oder Belastungsverbot (§ 109 Z 2 lit. b) gelten, sofern in diesem Gesetz nichts anderes bestimmt wird, die Bestimmungen der Exekutionsordnung über einstweilige Verfügungen sinngemäß.“
  * § 115 Abs 5: „In einem Beschluss, mit dem eine Beschlagnahme zur Sicherung einer gerichtlichen Entscheidung auf Verfall (§ 20 StGB) oder auf erweiterten Verfall (§ 20b StGB) bewilligt wird, ist ein Geldbetrag zu bestimmen, in dem die für verfallen zu erklärenden Vermögenswerte Deckung finden.“
  * § 115 Abs 6: „Wenn und sobald die Voraussetzungen der Beschlagnahme nicht oder nicht mehr bestehen oder ein nach Abs. 5 bestimmter Geldbetrag erlegt wird, hat die Staatsanwaltschaft, nach dem Einbringen der Anklage das Gericht, die Beschlagnahme aufzuheben.“
* **§ 115a StPO:**
  * § 115a Abs 1 Satz 1: „Vermögenswerte, die gemäß § 110 Abs. 1 Z 3 sichergestellt wurden oder deren Beschlagnahme gemäß § 115 Abs. 1 Z 3 zulässig ist, sind einzuziehen oder zu veräußern (Verwertung), wenn“
  * § 115a Abs 1 Z 1: „über den Verfall oder den erweiterten Verfall nicht in einem Strafurteil (§§ 443 bis 444a) oder in einem selbstständigen Verfahren (§§ 445 bis 446) entschieden werden kann, weil der Beschuldigte oder ein Haftungsbeteiligter nicht ausgeforscht werden oder nicht vor Gericht gestellt werden kann und das Verfahren aus diesem Grund gemäß § 197 abzubrechen ist,“
  * § 115a Abs 1 Z 2: „seit der Sicherstellung oder Beschlagnahme mindestens zwei Jahre vergangen sind und das Edikt über die bevorstehende Verwertung (§ 115b) mindestens ein Jahr öffentlich bekannt gemacht war (§ 115b Abs. 2).“
  * § 115a Abs 2 Satz 1: „Die Verwertung ist unzulässig, soweit und solange“
  * § 115a Abs 2 Z 1: „eine Person, die nicht im Verdacht steht, sich an der strafbaren Handlung beteiligt zu haben, ein Recht auf den Vermögenswert (Abs. 1) glaubhaft gemacht hat, oder“
  * § 115a Abs 2 Z 2: „der Vermögenswert (Abs. 1) gerichtlich gepfändet ist.“
  * § 115a Abs 3: „Über die Verwertung hat das Gericht auf Antrag der Staatsanwaltschaft, gegebenenfalls zugleich mit der Beschlagnahme zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 112: 20 Treffer, § 112a: 0 Treffer, § 113: 28 Treffer, § 114: 39 Treffer, § 115: 15 Treffer, § 115a: 2 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen bei § 112 zehn, bei § 113 achtzehn, bei § 114 neunundzwanzig und bei § 115 fünf Rechtssätze, die nicht abgefragt sind. Zu § 112a kein Rechtssatz im RIS unter dieser Zitierweise (nicht geprüft, ob es Rechtsprechung mit anderer Zitierweise gibt).
Gelesen und nicht übernommen: RW0001013 (nur Schlagworte ‚Beschlagnahme; Anwaltsprivileg‘, ohne Aussage), RS0131118 (§ 112: Rechtskraftwirkung eines früheren Beschlusses und Frist des Art 35 MRK, keine Rechenregel), RS0113952, RS0061119, RS0104956, RS0104957, RS0104958, RS0118078 und RS0119766 (§ 113: früheres Recht, Ratskammer und Untersuchungsrichter, Vorverfahren), RS0089977 und RS0118014 (§ 114 in früherer Fassung: Beschwerde an das Oberlandesgericht; das Beschwerderecht regelt heute § 87 ff), RS0117216 (Begründung der Beschwerde, siehe `StPO.Beschluesse`), RS0122580 (§ 114: Eigentumsbeschränkung nach Art 1 Abs 2 1. ZPMRK, Würdigung, keine Rechenregel), RS0125172 (§ 115: Beweisverbote im Hauptverfahren, anderer Gegenstand), RS0133580 (§ 115: Schutz-, Prüf- und Sorgfaltspflichten der Staatsanwaltschaft bei Drittverbot, Einzelfall), RL0000170 (OLG Linz: Einziehung eines Mobiltelefons, § 207a StGB), RL0000144 (OLG Linz: Beschluss in der Hauptverhandlung ist gesondert anfechtbar; Rechtsmittelrecht), RS0088377 (§ 115a: Bedenklichkeitsverfahren, Eigengeld nach StVG), RS0131836 (§ 112: Das Gericht ordnet das Zum-Akt-nehmen auch an, wenn es die Berufung auf ein Verschwiegenheitsrecht verneint; Inhalt der gerichtlichen Entscheidung, keine eigene Voraussetzung oder Frist; die Zuständigkeit des Gerichts steht in `sichtungsstelle`), RS0131837 (§ 112: Prüfumfang im Sichtungsverfahren, nur Umgehung des Verschwiegenheitsrechts; der übrige Rechtsschutz nach § 106 Abs 1 Z 2 und § 115 Abs 2 steht in `StPO.EinspruchRechtsverletzung` und in diesem Modul, keine eigene Rechenregel hier), RS0131032 (§ 114: Auslegung des Hinterlegungsgrundes nach § 1425 ABGB, Zivilrecht; ob eine berechtigte Person ‚ersichtlich‘ ist, bleibt die Wertung `berechtigteErsichtlich`), RS0134321 (§ 114: sagt nur, dass sich eine Übertragung von Vermögenswerten an Opfer oder Privatbeteiligte vor der Erledigung der Anklage nicht aus § 114 Abs 2 ableiten lässt; das ist ‚nicht geregelt‘ ohne eigene Rechenregel) und RS0134051 (§ 115 Abs 5: Die Höhe des Geldbetrags ist richterliches Ermessen, anfechtbar nur bei Ermessensüberschreitung; keine Rechenregel).

* § 112, OLG Graz **RG0000174** (`ECLI:AT:OLG0639:2019:RG0000174`, 1Bs32/19v; 2019-08-13): »Einem Beschuldigten, dem nicht selbst ein gesetzlich anerkanntes Recht auf Verschwiegenheit zukommt, steht ein Widerspruch iS des § 112 StPO gegen die Sicherstellung in seiner Verfügungsmacht befindlicher schriftlicher Unterlagen und Datenträger nicht zu, mögen diese auch an sich dem Berufsgeheimnisschutz unterfallende Informationen beinhalten.«
* § 112, OGH **RS0131548** (`ECLI:AT:OGH0002:2017:RS0131548`, 17Os3/17w; 2017-06-12): »Bezeichnet der Betroffene einen bestimmten Dateiordner eines elektronischen Datenträgers unter (generalisierender, an der Formulierung der entsprechenden Sicherstellungsanordnung orientierter) Beschreibung des Inhalts der darin enthaltenen Dateien (die hier jeweils aus einem elektronischen Akt über einen Klienten bestanden), die einen Konnex zu beruflicher Verschwiegenheit unzweifelhaft erkennen lässt, wird der in § 112 Abs 2 erster Satz StPO normierten Obliegenheit zur Konkretisierung entsprochen. Damit ist für das Gericht ohne weiteres erkennbar, hinsichtlich welcher Teile des Datenträgers es die Entscheidung nach § 112 Abs 2 dritter Satz StPO zu treffen hat. Diese Entscheidung kann, wenn sich die Frage nach einer Umgehung der Verschwiegenheit bei einer Vielzahl von in einem Dateiordner enthaltenen Dateien in völlig gleichgelagerter Weise stellt, (verfahrensökonomisch) zusammenfassend unter Bezeichnung dieses Dateiordners getroffen werden.«
* § 112, OGH **RS0131834** (`ECLI:AT:OGH0002:2017:RS0131834`, 13Os94/17y (13Os95/17w, 13Os96/17t, 13Os97/17i); 2017-10-11): »Der Staatsanwaltschaft und der Kriminalpolizei kommt nur die Kompetenz zur Prüfung zu, ob ein gesetzlich anerkanntes Verschwiegenheitsrecht behauptet wird, nicht jedoch die Entscheidung darüber, ob dem Widersprechenden ein solches Verschwiegenheitsrecht auch tatsächlich zusteht. Zur Entscheidung hierüber ist ausschließlich das Gericht zuständig.«
* § 112, OGH **RS0131835** (`ECLI:AT:OGH0002:2017:RS0131835`, 13Os94/17y (13Os95/17w, 13Os96/17t, 13Os97/17i); 2017-10-11): »Im Fall eines Widerspruchs gegen die Sicherstellung ist zunächst das Aufforderungsverfahren und erst im Anschluss daran das Sichtungsverfahren durchzuführen. Die Rechtsansicht, das Aufforderungsverfahren könne unterbleiben, wenn das Gericht schon vorweg zur Ansicht gelange, dass ein gesetzlich anerkanntes Verschwiegenheitsrecht in concreto nicht vorliege, widerspricht der Systematik des § 112 Abs 2 StPO.«
* § 112, OGH **RS0131836** (`ECLI:AT:OGH0002:2017:RS0131836`, 13Os94/17y (13Os95/17w, 13Os96/17t, 13Os97/17i); 2017-10-11): »Gemäß § 112 Abs 1 StPO ist ein Widerspruch gegen die Sicherstellung unter Berufung auf ein dort näher bezeichnetes gesetzlich anerkanntes Recht auf Verschwiegenheit Prozessvoraussetzung der Entscheidung über die Einsichtnahme in die sichergestellten schriftlichen Aufzeichnungen oder Datenträger. Bei entsprechendem Ergebnis des Sichtungsverfahrens hat das Gericht anzuordnen, dass die aufgrund des Widerspruchs hinterlegten Unterlagen zum Akt zu nehmen sind (§ 112 Abs 2 dritter Satz StPO). Diese Anordnung hat das Gericht somit auch dann auszusprechen, wenn es in Ausübung seiner Prüfungskompetenz die Prozessvoraussetzung der Berufung auf ein gesetzlich anerkanntes Verschwiegenheitsrecht verneint.«
* § 112, OGH **RS0131837** (`ECLI:AT:OGH0002:2017:RS0131837`, 13Os94/17y (13Os95/17w; 13Os96/17t; 13Os97/17i); 14Os48/21x (14Os50/21s); 12Os91/24k; 12Os73/25i; 2025-09-17): »Im Sichtungsverfahren ist zu prüfen, ob die Offenlegung der sichergestellten schriftlichen Aufzeichnungen oder Datenträger eine Umgehung des vom Widersprechenden behaupteten, in § 112 Abs 1 StPO näher umschriebenen gesetzlich anerkannten Verschwiegenheitsrechts bedeuten würde, nicht jedoch, ob die allgemeinen Sicherstellungsvoraussetzungen und die Verhältnismäßigkeit der Sicherstellung vorliegen. Der diesbezügliche gerichtliche Rechtsschutz fällt vielmehr in die Regelungsbereiche des § 106 Abs 1 Z 2 StPO und des § 115 Abs 2 StPO.«
* § 112, OGH **RS0131838** (`ECLI:AT:OGH0002:2017:RS0131838`, 13Os94/17y (13Os95/17w, 13Os96/17t, 13Os97/17i); 2017-10-11): »Andere als die von der Sicherstellung betroffene Personen sind zu einem Widerspruch im Sinn des § 112 StPO nicht legitimiert. Von der Sicherstellung betroffen ist jene Person, welche die sichergestellten schriftlichen Aufzeichnungen oder Datenträger in ihrer Verfügungsmacht hat«
* § 112, OGH **RS0133858** (`ECLI:AT:OGH0002:2021:RS0133858`, 14Os48/21x (14Os50/21s); 2021-11-16): »Im Fall der Unterlassung einer Bezeichnung iSd § 112 Abs 1 erster Satz StPO durch den Betroffenen hat die Staatsanwaltschaft die von der Sicherstellung umfassten Aufzeichnungen und Datenträger (im Rahmen deren Auswertung) auf ihre Verfahrensrelevanz zu prüfen und nur solche Unterlagen zum Akt zu nehmen, welche im weiteren Verfahren als relevante Beweismittel in Frage kommen und nicht dem Umgehungsverbot des § 157 Abs 2 (§ 144 Abs 1) StPO unterliegen. Gegen eine (erst dabei denkbare) Verletzung von Art 8 MRK kann gerichtlicher Rechtsschutz durch Erhebung eines Einspruchs nach § 106 Abs 1 StPO und ‑ im Fall ablehnenden Gerichtsbeschlusses ‑ einer Beschwerde an das Oberlandesgericht erlangt werden.«
* § 113, OGH **RS0126344** (`ECLI:AT:OGH0002:2010:RS0126344`, 15Os125/10m (15Os126/10h); 2010-10-13): »Eine über die Ausnahmebestimmung des § 113 Abs 4 StPO hinausgehende Einschränkung des Antragsrechts der Staatsanwaltschaft auf gerichtliche Beschlagnahme (§ 115 Abs 2 StPO) in Ansehung von in § 113 Abs 4 StPO nicht umfasster Gegenstände lässt sich dem Gesetz nicht entnehmen.«
* § 113, OGH **RS0126851** (`ECLI:AT:OGH0002:2011:RS0126851`, 11Os48/11k; 2011-05-19): »Die Staatsanwaltschaft leitet das Ermittlungsverfahren und ist demgemäß ab der Berichterstattung der Kriminalpolizei nach § 113 Abs 2 StPO in diesem Abschnitt des Strafprozesses ua für die Verwahrung sichergestellter Gegenstände verantwortlich. Durch die Einbringung der Anklage verliert sie diese verfahrensführende Rolle an das Gericht und wird zur bloßen Beteiligten.«
* § 113, OGH **RS0126852** (`ECLI:AT:OGH0002:2011:RS0126852`, 11Os48/11k; 1Ob105/17y; 1Ob130/17z; 2017-08-30): »Für die Anordnung der Ausfolgung (bloß) sichergestellter Gegenstände ist im Ermittlungsverfahren die Staatsanwaltschaft, im Hauptverfahren jedoch das Gericht zuständig.«
* § 114, OGH **RS0130932** (`ECLI:AT:OGH0002:2016:RS0130932`, 15Os34/16p (15Os49/16v; 15Os50/16s; 15Os51/16p); 1Ob105/17y; 1Ob130/17z; 14Os137/22m (14Os138/22h); 2023-03-28): »Grundsätzlich sind sichergestellte Gegenstände an jene Person herauszugeben, aus deren Verfügungsmacht sie entzogen wurden, es sei denn, dass diese Person offenkundig gar keine Berechtigung über den betreffenden Gegenstand hat. Bloße Zweifel an der Verfügungsberechtigung dieser Person rechtfertigen es nicht, die Herausgabe zu verweigern.«
* § 114, OGH **RS0130934** (`ECLI:AT:OGH0002:2016:RS0130934`, 15Os34/16p (15Os49/16v; 15Os50/16s; 15Os51/16p); 14Os137/22m (14Os138/22h); 2023-03-28): »Für die Aufhebung einer gerichtlichen Beschlagnahme gilt primär § 115 Abs 6 StPO. § 114 Abs 2 StPO ist jedoch sinngemäß anzuwenden.«
* § 114, OGH **RS0131032** (`ECLI:AT:OGH0002:2016:RS0131032`, 8Ob75/16m; 2016-08-17): »Auf den strafrechtlichen Erlag ist § 1425 ABGB mit der Maßgabe anzuwenden, dass als Erleger nicht der Schuldner, sondern die Strafbehörde auftritt. Allgemein wird es im gegebenen Zusammenhang als Hinterlegungsgrund nach § 1425 ABGB angesehen, wenn mehrere Personen (Herausgabeprätendenten) Ausfolgungsansprüche erheben, die in schlüssiger Weise miteinander konkurrieren, oder wenn die Berechtigung eines einzelnen „Eigentumsansprechers“ (Herausgabeprätendenten) nach den Umständen zweifelhaft ist, etwa weil sie von einem Dritten schlüssig bestritten wird.«
* § 114, OGH **RS0131296** (`ECLI:AT:OGH0002:2017:RS0131296`, 2Ob46/16b; 1Ob105/17y; 1Ob130/17z; 14Os137/22m (14Os138/22h); 2023-03-28): »In § 114 Abs 2 StPO sollte den Strafbehörden keine diffizile Unterscheidung zwischen Eigentum, Besitz oder bloßer Innehabung, zB aufgrund von Verwahrungspflichten oä iSd ABGB, aufgetragen, sondern lediglich zum Ausdruck gebracht werden, dass die sichergestellten Gegenstände grundsätzlich der Person zurückzustellen sind, bei der sie sichergestellt wurden, die also zu diesem Zeitpunkt – aus welchem Grund immer – deren Inhaber war.«
* § 114, OGH **RS0134321** (`ECLI:AT:OGH0002:2023:RS0134321`, 14Os137/22m (14Os138/22h); 2023-03-28): »Die Möglichkeit einer Übertragung von (anderen) Vermögenswerten (als in behördlicher Verwahrung befindlichen körperlichen Gegenständen) an Opfer oder Privatbeteiligte schon im Ermittlungsverfahren oder vor einer die Anklage erledigenden Gerichtsentscheidung ist weder aus § 114 Abs 2 StPO noch aus § 69 Abs 3 oder § 367 Abs 2 StPO abzuleiten. Eine planwidrige, durch analoge Anwendung von § 114 Abs 2 StPO zu schließende Lücke besteht nicht.«
* § 115, OLG Linz **RL0000151** (`ECLI:AT:OLG0459:2015:RL0000151`, 7Bs20/15p; 2015-03-31): »Das Gesetz geht zwar davon aus, dass einer Beschlagnahme - ausgenommen bei unbeweglichen Objekten - eine Sicherstellung vorangeht. Dennoch ist aus dem Gesetz nicht ableitbar, dass ein Antrag auf Beschlagnahme durch Drittverbot ohne vorangegangene Sicherstellung ausgeschlossen ist.«
* § 115, OGH **RS0133578** (`ECLI:AT:OGH0002:2021:RS0133578`, 14Os61/20g; 2021-03-23): »Während über die Beschlagnahme das Gericht über Antrag der Staatsanwaltschaft oder einer von der Sicherstellung betroffenen Person zu entscheiden hat (§ 115 Abs 2 StPO), ist für deren Aufhebung im Ermittlungsverfahren die Staatsanwaltschaft zuständig. Hebt diese die Beschlagnahme trotz Wegfalls ihrer Voraussetzungen oder Erlags eines nach § 115 Abs 5 StPO bestimmten Geldbetrags (§ 115 Abs 6 StPO) nicht auf, kann gerichtlicher Rechtsschutz erlangt werden, indem dagegen ein Einspruch wegen Rechtsverletzung nach § 106 StPO und bei ablehnendem Gerichtsbeschluss Beschwerde gegen diesen erhoben wird.«
* § 115, OGH **RS0133579** (`ECLI:AT:OGH0002:2021:RS0133579`, 14Os61/20g; 2021-03-23): »Der Erlag eines nach § 115 Abs 5 StPO bestimmten Befreiungsbetrags (§ 115 Abs 6 StPO) erfordert, dass der Erleger die Sicherheit (allenfalls fremdfinanziert oder durch eine Bankgarantie) geleistet hat und sich darüber ausweist (§ 115 Abs 4 StPO iVm § 399 Abs 1 Z 3 EO). Ein Erlag durch Überweisung just der durch Drittverbot beschlagnahmten Forderung scheidet daher aus.«
* § 115, OGH **RS0134051** (`ECLI:AT:OGH0002:2022:RS0134051`, 13Os29/22x; 2022-06-22): »Entscheidungen über die Höhe von Geldbeträgen nach § 115 Abs 5 StPO und nach § 207a Abs 2 FinStrG sind richterliche Ermessensentscheidungen. Als solche sind sie der Anfechtung mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes (§ 23 StPO) nur insoweit zugänglich, als allenfalls bestehende Ermessensschranken überschritten wurden oder das eingeräumte Ermessen willkürlich gebraucht wurde.«
* § 115a, OGH **RS0133756** (`ECLI:AT:OGH0002:2021:RS0133756`, 12Os45/21s; 2021-07-29): »Das Verwertungsverfahren nach § 115a Abs 1 StPO findet erst dann statt, wenn das gerichtliche – dh aus Anlass eines Verfolgungsbegehrens (§ 443 Abs 1 StPO) oder über besonderen Antrag der Staatsanwaltschaft (§ 445 StPO) eingeleitete „ordentliche“ Verfahren gemäß § 197 StPO abgebrochen wurde. „Verfahren“ iSd § 115a Abs 1 Z 1 StPO ist demnach nur ein (abgebrochenes) Hauptverfahren oder selbstständiges Verfahren.«

## Spannungen

### Wortlaut: „betroffene oder anwesende Person“; Rechtssatz: nur die betroffene Person ist legitimiert
**Art:** Einschränkung

**Wortlaut:** § 112 Abs 1 Satz 1 „Widerspricht die von der Sicherstellung betroffene oder anwesende Person, auch wenn sie selbst der Tat beschuldigt ist, der Sicherstellung von schriftlichen Aufzeichnungen oder Daten“ (NOR40267177)

**Rechtsprechung:** OGH RS0131838 (`ECLI:AT:OGH0002:2017:RS0131838`), 2017: »Andere als die von der Sicherstellung betroffene Personen sind zu einem Widerspruch im Sinn des § 112 StPO nicht legitimiert.« Betroffen ist, wer die Unterlagen in seiner Verfügungsmacht hat; der Rechtssatz erwähnt die „anwesende“ Person nicht.

**Modell:** Beide Lesarten stehen nebeneinander: `widerspruchLegitimiert` hat die Eingabe anwesendeLegitimiert (ja Wortlaut, nein Rechtssatz, offen); `beschlagnahme_hinterlegung_beispiele` zeigt, dass beide nur für die nur anwesende Person verschieden ausgehen (`anwesende_lesart_nur_fuer_anwesende`).

### Wortlaut: „auch wenn sie selbst der Tat beschuldigt ist“; Rechtssatz: Beschuldigter ohne eigenes Verschwiegenheitsrecht hat keinen Widerspruch
**Art:** Einschränkung

**Wortlaut:** § 112 Abs 1 Satz 1 „Widerspricht die von der Sicherstellung betroffene oder anwesende Person, auch wenn sie selbst der Tat beschuldigt ist, der Sicherstellung von schriftlichen Aufzeichnungen oder Daten (§ 111 Abs. 2) unter Berufung auf ein gesetzlich anerkanntes Recht auf Verschwiegenheit“ (NOR40267177)

**Rechtsprechung:** OLG Graz RG0000174 (`ECLI:AT:OLG0639:2019:RG0000174`), 2019: »Einem Beschuldigten, dem nicht selbst ein gesetzlich anerkanntes Recht auf Verschwiegenheit zukommt, steht ein Widerspruch iS des § 112 StPO gegen die Sicherstellung in seiner Verfügungsmacht befindlicher schriftlicher Unterlagen und Datenträger nicht zu, mögen diese auch an sich dem Berufsgeheimnisschutz unterfallende Informationen beinhalten.« Das ist eine Entscheidung eines Oberlandesgerichts (zweite Instanz); der OGH hat sich dazu in den gelesenen Rechtssätzen nicht geäußert.

**Modell:** Beide Lesarten stehen nebeneinander: `widerspruchLegitimiert` hat die Eingaben beschuldigterOhneEigenesRecht (Tatsache) und rgSichtGilt (ja Rechtssatz, nein Wortlaut, offen); sie wirken nur für einen solchen Beschuldigten (`beschuldigtenlesart_nur_fuer_beschuldigte_ohne_eigenes_recht`, `beschlagnahme_hinterlegung_beispiele`). Für jede andere Person gilt die Betroffenheit allein.

### Wortlaut: „sind die Unterlagen zum Akt zu nehmen und auszuwerten“; Rechtssatz: nur die verfahrensrelevanten
**Art:** Einschränkung

**Wortlaut:** § 112 Abs 2 Satz 2 „Unterlässt der Betroffene eine solche Bezeichnung, so sind die Unterlagen zum Akt zu nehmen und auszuwerten.“ (NOR40267177)

**Rechtsprechung:** OGH RS0133858 (`ECLI:AT:OGH0002:2021:RS0133858`), 2021: »nur solche Unterlagen zum Akt zu nehmen, welche im weiteren Verfahren als relevante Beweismittel in Frage kommen und nicht dem Umgehungsverbot des § 157 Abs 2 (§ 144 Abs 1) StPO unterliegen.«

**Modell:** `zumAktGenommen` hat die Eingabe rechtssatzEinschraenkend (nein Wortlaut, ja Rechtssatz, offen) und die Wertung relevantUndErlaubt; beide Lesarten gehen nur für nicht relevante oder verbotene Unterlagen verschieden aus (`zum_akt_beispiele`).

### Wortlaut: bei Hinterlegung bei der Staatsanwaltschaft sichtet diese; Rechtssatz: ausschließlich das Gericht entscheidet
**Art:** Einschränkung

**Wortlaut:** § 112 Abs 2 Satz 3 „Anderenfalls hat das Gericht, im Fall eines Antrags nach Abs. 1 vorletzter Satz jedoch die Staatsanwaltschaft die Unterlagen unter Beiziehung des Betroffenen sowie gegebenenfalls geeigneter Hilfskräfte oder eines Sachverständigen zu sichten“ (NOR40267177)

**Rechtsprechung:** OGH RS0131834 (`ECLI:AT:OGH0002:2017:RS0131834`), 2017: »Zur Entscheidung hierüber ist ausschließlich das Gericht zuständig.« Der Rechtssatz spricht von der Entscheidung, ob dem Widersprechenden ein Verschwiegenheitsrecht tatsächlich zusteht; ob das auch bei Hinterlegung bei der Staatsanwaltschaft gilt, sagt er nicht.

**Modell:** `sichtungsstelle` hat die Eingabe gerichtAusschliesslich (ja Gericht, nein Wortlaut, offen); ohne Hinterlegung bei der Staatsanwaltschaft ist es immer das Gericht.

### Wortlaut: „das Verfahren“ nach § 197; Rechtssatz: nur ein abgebrochenes gerichtliches Verfahren
**Art:** Einschränkung

**Wortlaut:** § 115a Abs 1 Z 1 „und das Verfahren aus diesem Grund gemäß § 197 abzubrechen ist“ (NOR40267182)

**Rechtsprechung:** OGH RS0133756 (`ECLI:AT:OGH0002:2021:RS0133756`), 2021: »Das Verwertungsverfahren nach § 115a Abs 1 StPO findet erst dann statt, wenn das gerichtliche – dh aus Anlass eines Verfolgungsbegehrens (§ 443 Abs 1 StPO) oder über besonderen Antrag der Staatsanwaltschaft (§ 445 StPO) eingeleitete „ordentliche“ Verfahren gemäß § 197 StPO abgebrochen wurde.«

**Modell:** `verwertungsgrundZ1` hat die Eingabe nurGerichtlichesVerfahren (ja Rechtssatz, nein Wortlaut, offen); ein abgebrochenes Hauptverfahren oder selbstständiges Verfahren genügt nach beiden Lesarten.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit‘ und ‚sofern‘ ohne ‚nur‘ (§ 113 Abs 2 Satz 1, § 114 Abs 1a Satz 2):** „Soweit dies … erforderlich ist, kann die Staatsanwaltschaft anordnen“; die Berichtspflicht besteht, „soweit“ die Sicherstellung nicht zuvor aufgehoben wird. Ob ‚soweit‘ den Fall ohne die Voraussetzung ausschließt oder nur die Befugnis oder Pflicht umreißt, sagt der Text nicht; das Modell rechnet in allen Modulen dieses Pakets ‚soweit‘ und ‚sofern‘ ohne ‚nur‘ als hinreichende Voraussetzung und bei ihrem Fehlen ‚nicht geregelt‘, nie ‚ausgeschlossen‘ (`verwahrungDurchKriminalpolizeiNachBerichtAnordenbar`, `berichtspflicht`).
* **‚Lit. a und d‘ in § 113 Abs 4 Satz 1:** Ob beide Gruppen zugleich vorliegen müssen („und“) oder jede für sich genügt, sagt der Text nicht; die Lesart ist die Eingabe litAUndDKumulativ (ja beide, nein eine genügt, offen) von `beschlagnahmeFindetNichtStatt`.
* **‚Oder‘ in § 113 Abs 2 Satz 2:** Die drei Arten von Gegenständen (geringwertig, in niemandes Verfügungsmacht, Besitz allgemein verboten) sind durch ‚oder‘ verbunden, die Bedingung ‚keine wesentlichen Interessen beeinträchtigt‘ durch ‚und‘; das Modell liest ‚und die Gegenstände … sind‘ als eines von dreien.
* **Das ‚Verbinden‘ des Berichts (§ 113 Abs 2 Satz 2):** ‚Kann‘ ist hier eine Befugnis; der Text sagt nicht, ob der nächstfolgende Bericht dann die 14-Tage-Frist des Satzes 1 wahren muss; das Modell rechnet nur die Voraussetzungen der Verbindung (`berichtVerbindbar`).
* **Frist des § 112 Abs 2 Satz 1:** Sie wird vom Gericht oder der Staatsanwaltschaft gesetzt und ist nur im Mindestmaß bestimmt; ob § 84 Abs 1 Z 5 für sie gilt, sagt der Text nicht: Das Modell führt beide Enden (`bezeichnungsfristEnde`).
* **Zwei Jahre und ein Jahr in § 115a Abs 1 Z 2:** Das Modell rechnet sie als Mindestdauern nach Jahrestagen (`Datum.plusJahre`, ohne Verschiebung auf einen Werktag); § 84 sagt zu Mindestdauern nichts.
* **‚Sinngemäß‘ in § 115 Abs 3 und Abs 4:** § 110 Abs 4 gilt für die Beschlagnahme sinngemäß; ob alle Wendungen der Vorschrift (‚auf Verlangen der betroffenen Person‘) übertragbar sind, sagt der Text nicht; das Modell rechnet nur den Ausschluss der Beschlagnahme aus Beweisgründen (`beschlagnahmeAusBeweisgruendenUnzulaessig`).
* **‚Sichergestellten‘ in § 115 Abs 1:** Nach RL0000151 (OLG Linz) ist nicht ableitbar, dass die Beschlagnahme durch Drittverbot eine Sicherstellung voraussetzt; das Modell lässt die Beschlagnahme durch Drittverbot ohne Sicherstellung nach Z 1 bis 3 beurteilen, ohne Sicherstellung und ohne Drittverbot ist ‚nicht geregelt‘.

## Befunde

* **Widerspruch (`beschlagnahme_hinterlegung_beispiele`, `anwesende_lesart_nur_fuer_anwesende`, `zum_akt_beispiele`, `sichtung_und_bezeichnung_beispiele`):** Betroffene Personen (Verfügungsmacht) sind nach beiden Lesarten legitimiert (ein Beschuldigter ohne eigenes Verschwiegenheitsrecht nach RG0000174 nicht), die nur anwesende nach dem Wortlaut; vor dem Sichtungsverfahren ist das Aufforderungsverfahren durchzuführen (RS0131835); berufen sie sich auf ein Verschwiegenheitsrecht, sind die Unterlagen zu hinterlegen, und bis zur Entscheidung darf niemand bei Staatsanwaltschaft oder Kriminalpolizei einsehen. Nach Unterlassen der Bezeichnung kommen die Unterlagen nach dem Wortlaut alle zum Akt, nach RS0133858 nur die relevanten.
* **Frist zur Bezeichnung (`bezeichnungsfrist_beispiele`):** Mindestens 14 Tage und angemessen; das Ende steht fest, wenn es auf einen Werktag fällt, sonst offen zwischen Samstag und dem nächsten Werktag.
* **Beschwerde (`aufschiebende_wirkung_ist_ausdrueckliche_anordnung`):** § 112 Abs 3 Satz 2 und § 112a Abs 4 sind die ausdrückliche Anordnung der aufschiebenden Wirkung, die § 87 Abs 3 verlangt.
* **Ende der Sicherstellung (`sicherstellung_endet_beispiele`):** Drei Ereignisse beenden sie ausdrücklich; die Aufzählung hat kein ‚nur‘, andere Ereignisse sind ‚nicht geregelt‘.
* **Bericht (`bericht_frist_mit_verschiebung`):** Die 14 Tage des § 113 Abs 2 sind „längstens“ eine Frist; ob § 84 Abs 1 Z 5 sie auf den nächsten Werktag rückt, sagt der Text nicht: Das Modell führt beide Enden. Der Baustein `Sicherstellung.berichtRechtzeitig` rechnet nur das rechnerische Ende: Ein Bericht am 28. Dezember 2026 für eine Sicherstellung am 12. Dezember 2026 gilt dort als verspätet, hier ist er `offen` (rechtzeitig nur nach Z 5).
* **Beschlagnahme (`beschlagnahme_nicht_statt_beispiele`, `beschlagnahme_zulaessig_beispiele`, `beschlagnahme_aufhebung_beispiele`):** Zulässig bei Beweis, Privatrecht oder Sicherung vermögensrechtlicher Anordnungen; keine Beschlagnahme bei Gegenständen in niemandes Verfügungsmacht, Geringwertigem (je nach Lesart zu „lit a und d“ beides oder eines), verbotenem Besitz oder wenn andere Maßnahmen den Zweck erfüllen; zu bestimmen ist ein Geldbetrag nur bei Verfall; aufzuheben bei Wegfall der Voraussetzungen oder Erlag, wobei ein Erlag nur mit geleisteter und ausgewiesener Sicherheit und nie mit der beschlagnahmten Forderung selbst gilt (RS0133579).
* **Ausfolgung (`ausfolgung_beispiele`, `zweifel_aendern_nichts`):** An den Inhaber, es sei denn, er ist offensichtlich nicht berechtigt; dann an den Berechtigten oder gerichtliche Hinterlegung nach § 1425 ABGB; bloße Zweifel ändern nichts (RS0130932); angeordnet wird sie im Ermittlungsverfahren von der Staatsanwaltschaft, im Hauptverfahren vom Gericht (RS0126852, `ausfolgungAnordnenDurch`); für die Verwahrung nach der Anklage ist das Gericht zuständig (RS0126851, Brücke `verwahrung_wie_rs0126851`).
* **Verwertung (`beschlagnahme_verwertung_beispiele`, `verbot_schlaegt_voraussetzung`):** Nach Verfall-Abbruch (nur gerichtliches Verfahren, Lesart) oder nach zwei Jahren und einem Jahr Edikt; das Verbot (Recht eines Unverdächtigen glaubhaft, gerichtliche Pfändung) schlägt jede Voraussetzung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. ‚Soweit‘ und ‚sofern‘ ohne ‚nur‘ rechnen als hinreichende Voraussetzung, bei Fehlen ‚nicht geregelt‘. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Ob eine Person die Unterlagen in ihrer Verfügungsmacht hat, ob die Berufung auf ein Verschwiegenheitsrecht vorliegt und ob ein Gegenstand in niemandes Verfügungsmacht steht, sind Tatsachen der Eingabe. Die Rechtsfolge `besteht` heißt: Die Pflicht, Befugnis oder Rechtsfolge, die der Satz anordnet, besteht; `ausgeschlossen`: der Satz schließt sie aus; `nichtGeregelt`: der Satz sagt nichts dazu.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 209 Mutanten, 160 gültig, 147 getötet, 13 überlebt, 49 ungültig. Die 13 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (kommutativ und assoziativ, gleichwertig); einer davon ersetzt in `beschlagnahmeFindetNichtStatt` im Zweig, in dem beide Verknüpfungen dasselbe ergeben, `und` durch `oder` (gleichwertig). Sätze ohne brechenden Mutanten: `sicherstellung_endet_beispiele` (die Abbildung `sicherstellungEndet` lässt keinen gültigen Mutanten zu), `anwesende_lesart_nur_fuer_anwesende` und `verbot_schlaegt_voraussetzung` (Allsätze; der Mutator ändert die Konstruktoren von `Ausgang` nicht). Handmutanten: Liefert `verwertungErgebnis` im Verbotszweig `nichtGeregelt` statt `ausgeschlossen`, brechen `verbot_schlaegt_voraussetzung`, `verbot_schlaegt_voraussetzung_beispiele` und `beschlagnahme_verwertung_beispiele`; liefert `widerspruchLegitimiert` für andere Personen die Eingabe zur Lesart statt `.nein`, brechen `anwesende_lesart_nur_fuer_anwesende` und die Beispiele.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* ‚Sogleich‘, ‚unverzüglich‘ und ‚ehestmöglich‘ ohne Zahl (§ 112 Abs 1, § 114 Abs 2 Satz 1, § 115 Abs 2): Der Text nennt keine Frist, das Modell rechnet nur die Pflicht, nicht den Zeitpunkt.
* Die Art der Sicherung ‚auf geeignete Art und Weise gegen unbefugte Einsichtnahme oder Veränderung‘ (§ 112 Abs 1 Satz 1, § 112a Abs 1) und die Beiziehung von Hilfskräften oder Sachverständigen bei der Sichtung (§ 112 Abs 2 Satz 3, § 112a Abs 3 Satz 2).
* Die Einzelheiten der Exekutionsordnung bei Drittverbot und Veräußerungsverbot (§ 115 Abs 4): Das Modell rechnet nur, dass sie sinngemäß gelten, nicht, was sie anordnen.
* Die Wahl zwischen Einziehung und Veräußerung bei der Verwertung (§ 115a Abs 1 Satz 1); das Verfahren der Verwertung steht in `StPO.VerwertungVermoegenswerte`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 112, 112a, 113, 114, 115, 115a StPO, OGH RS0131548, RS0131834, RS0131835, RS0131836, RS0131837, RS0131838, RS0133858, RS0126344, RS0126851, RS0126852, RS0130932, RS0130934, RS0131032, RS0131296, RS0134321, RS0133578, RS0133579, RS0134051, RS0133756, OLG Graz RG0000174, OLG Linz RL0000151 | `beschlagnahme_hinterlegung_beispiele`, `beschlagnahme_widerspruch_beispiele`, `zum_akt_beispiele`, `sichtung_und_bezeichnung_beispiele`, `sicherstellung_endet_beispiele`, `beschlagnahme_nicht_statt_beispiele`, `bericht_frist_mit_verschiebung`, `verwahrung_wie_rs0126851`, `ausfolgung_beispiele`, `beschlagnahme_zulaessig_beispiele`, `beschlagnahme_aufhebung_beispiele`, `beschlagnahme_verwertung_beispiele`, `verbot_schlaegt_voraussetzung_beispiele`, `anwesende_lesart_nur_fuer_anwesende`, `beschuldigtenlesart_nur_fuer_beschuldigte_ohne_eigenes_recht`, `bezeichnungsfrist_beispiele`, `aufschiebende_wirkung_ist_ausdrueckliche_anordnung`, `zweifel_aendern_nichts`, `verbot_schlaegt_voraussetzung`

namespace AustrianLawLean.StPO.Beschlagnahme

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung vonWertungVerbot)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 112: Widerspruch gegen die Sicherstellung wegen eines Verschwiegenheitsrechts -/

/-- Wer der Sicherstellung von schriftlichen Aufzeichnungen oder Daten widerspricht (Abs 1 Satz 1). -/
inductive Widersprechender where
  /-- Die von der Sicherstellung betroffene Person: Nach RS0131838 ist das die Person, die die Unterlagen in ihrer Verfügungsmacht hat. -/
  | betroffene
  /-- Eine anwesende Person, die die Unterlagen nicht in ihrer Verfügungsmacht hat. -/
  | nurAnwesende
  /-- Eine Person, die weder betroffen noch anwesend ist. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Person zum Widerspruch nach § 112 legitimiert? Der Text nennt „die von der Sicherstellung betroffene oder anwesende Person“ (Abs 1 Satz 1); nach RS0131838 sind „andere als die von der Sicherstellung betroffene Personen“ nicht
    legitimiert. Die betroffene Person ist es nach beiden; für die nur anwesende Person stehen Wortlaut (`ja`) und Rechtssatz (`nein`) nebeneinander: Die Lesart ist die Eingabe `anwesendeLegitimiert` (`offen` bleibt `offen`). Wer weder betroffen noch
    anwesend ist, ist nach RS0131838 nicht legitimiert (`ausgeschlossen`); der Wortlaut sagt zu ihm nichts.
    **Beschuldigter ohne eigenes Verschwiegenheitsrecht (Spannung):** Der Wortlaut nennt die Person „auch wenn sie selbst der Tat beschuldigt ist“; nach RG0000174 (OLG Graz) steht einem Beschuldigten, dem nicht selbst ein gesetzlich anerkanntes Recht auf Verschwiegenheit
    zukommt, der Widerspruch nicht zu. Ist die Person ein solcher Beschuldigter (`beschuldigterOhneEigenesRecht`), entscheidet die Eingabe `rgSichtGilt` (`ja`: RG0000174, `nein`: Wortlaut, `offen`); für alle anderen Personen ist sie ohne Einfluss. Beide Voraussetzungen (Betroffenheit und Beschuldigtensicht) müssen zusammen vorliegen (Kleene-„und“).
    * @key p112/abs1/satz1 -/
def widerspruchLegitimiert (w : Widersprechender) (anwesendeLegitimiert : Wertung) (beschuldigterOhneEigenesRecht : Bool) (rgSichtGilt : Wertung) : Ausgang :=
  let betroffenheit : Wertung := match w with
    | .betroffene => .ja
    | .nurAnwesende => anwesendeLegitimiert
    | .andere => .nein
  let beschuldigtensicht : Wertung := if beschuldigterOhneEigenesRecht then Wertung.nicht rgSichtGilt else .ja
  vonWertungAusloesend (Wertung.und betroffenheit beschuldigtensicht)

/-- § 112 Abs 1 Satz 1: Widerspricht eine legitimierte Person „unter Berufung auf ein gesetzlich anerkanntes Recht auf Verschwiegenheit“, so sind die Unterlagen zu sichern und bei Gericht zu hinterlegen (Pflicht: `besteht`). Berufung ist das
    Merkmal, das Staatsanwaltschaft und Kriminalpolizei prüfen: Sie prüfen nur, ob ein solches Recht behauptet wird, nicht ob es zusteht (RS0131834, ausschließlich das Gericht entscheidet darüber). Ohne Berufung sagt Satz 1 nichts (`nichtGeregelt`). Ob die Person auch
    selbst der Tat beschuldigt ist, ändert nach dem Wortlaut nichts („auch wenn“); nach RG0000174 ist ein Beschuldigter ohne eigenes Verschwiegenheitsrecht nicht legitimiert (siehe `widerspruchLegitimiert`, Spannung).
    * @key p112/abs1/satz1 -/
def hinterlegungspflicht (w : Widersprechender) (anwesendeLegitimiert : Wertung) (beschuldigterOhneEigenesRecht : Bool) (rgSichtGilt : Wertung) (beruftSichAufVerschwiegenheitsrecht : Bool) : Ausgang :=
  if beruftSichAufVerschwiegenheitsrecht then widerspruchLegitimiert w anwesendeLegitimiert beschuldigterOhneEigenesRecht rgSichtGilt else .nichtGeregelt

/-- Wo die Unterlagen hinterlegt werden. -/
inductive Hinterlegungsstelle where
  /-- Bei Gericht (Satz 1). -/
  | gericht
  /-- Bei der Staatsanwaltschaft, getrennt vom Ermittlungsakt aufzubewahren (Satz 2). -/
  | staatsanwaltschaftGetrennt
  deriving DecidableEq, Repr

/-- § 112 Abs 1 Satz 1 und 2: Die Unterlagen sind bei Gericht zu hinterlegen; auf Antrag des Betroffenen aber bei der Staatsanwaltschaft, die sie vom Ermittlungsakt getrennt aufzubewahren hat.
    * @key p112/abs1/satz2 -/
def hinterlegungsstelle (antragDesBetroffenen : Bool) : Hinterlegungsstelle :=
  if antragDesBetroffenen then .staatsanwaltschaftGetrennt else .gericht

/-- § 112 Abs 1 Satz 3 („In beiden Fällen“) und § 112a Abs 1 Schlussteil Satz 2: Die hinterlegten Unterlagen dürfen von Staatsanwaltschaft oder Kriminalpolizei „nicht eingesehen werden, solange nicht über die Einsicht nach den folgenden Absätzen
    entschieden worden ist“: bis zur Entscheidung `ausgeschlossen`; danach sagt der Satz nichts mehr (`nichtGeregelt`, die Entscheidung bestimmt den Umfang).
    * @key p112/abs1/satz3
    * @key p112a/abs1/s1/satz2 -/
def einsichtDurchStaatsanwaltschaftOderKriminalpolizei (ueberEinsichtEntschieden : Bool) : Ausgang :=
  if ueberEinsichtEntschieden then .nichtGeregelt else .ausgeschlossen

/-- Die Beispiele zu Abs 1 Satz 1 bis 3: Betroffene widersprechen immer legitimiert, die Anwesende je nach Lesart; wer sich nicht auf ein Verschwiegenheitsrecht beruft, löst keine Hinterlegung aus; auf Antrag bei der Staatsanwaltschaft; bis zur
    Entscheidung keine Einsicht, danach ist nichts geregelt. -/
theorem beschlagnahme_hinterlegung_beispiele :
    widerspruchLegitimiert .betroffene .nein false .nein = .besteht ∧ widerspruchLegitimiert .nurAnwesende .ja false .nein = .besteht ∧
    widerspruchLegitimiert .nurAnwesende .nein false .nein = .ausgeschlossen ∧ widerspruchLegitimiert .nurAnwesende .offen false .nein = .offen ∧
    widerspruchLegitimiert .andere .ja false .nein = .ausgeschlossen ∧
    widerspruchLegitimiert .betroffene .nein true .nein = .besteht ∧ widerspruchLegitimiert .betroffene .nein true .ja = .ausgeschlossen ∧
    widerspruchLegitimiert .betroffene .nein true .offen = .offen ∧ widerspruchLegitimiert .nurAnwesende .nein true .nein = .ausgeschlossen ∧
    widerspruchLegitimiert .nurAnwesende .ja true .ja = .ausgeschlossen ∧ widerspruchLegitimiert .andere .ja true .nein = .ausgeschlossen ∧
    hinterlegungspflicht .betroffene .offen false .nein true = .besteht ∧ hinterlegungspflicht .betroffene .offen false .nein false = .nichtGeregelt ∧
    hinterlegungspflicht .nurAnwesende .nein false .nein true = .ausgeschlossen ∧ hinterlegungspflicht .betroffene .nein true .ja true = .ausgeschlossen ∧
    hinterlegungsstelle false = .gericht ∧ hinterlegungsstelle true = .staatsanwaltschaftGetrennt ∧
    einsichtDurchStaatsanwaltschaftOderKriminalpolizei false = .ausgeschlossen ∧
    einsichtDurchStaatsanwaltschaftOderKriminalpolizei true = .nichtGeregelt := by
  decide

/-- Befund: Die Lesart zur anwesenden Person ändert das Ergebnis nur für die nur anwesende Person; für die betroffene und für die andere Person ist sie ohne Einfluss. -/
theorem anwesende_lesart_nur_fuer_anwesende (w : Widersprechender) (l1 l2 : Wertung) (b : Bool) (r : Wertung) (h : w ≠ .nurAnwesende) :
    widerspruchLegitimiert w l1 b r = widerspruchLegitimiert w l2 b r := by
  cases w <;> simp_all [widerspruchLegitimiert]

/-- Befund (RG0000174): Die Lesart zum Beschuldigten ohne eigenes Verschwiegenheitsrecht ändert das Ergebnis nur für einen solchen Beschuldigten; für jede andere Person ist sie ohne Einfluss. -/
theorem beschuldigtenlesart_nur_fuer_beschuldigte_ohne_eigenes_recht (w : Widersprechender) (l : Wertung) (r1 r2 : Wertung) :
    widerspruchLegitimiert w l false r1 = widerspruchLegitimiert w l false r2 := by
  cases w <;> cases l <;> rfl

/-- § 112 Abs 2 Satz 1 und § 112a Abs 2 Satz 1: Die gesetzte Frist zur konkreten Bezeichnung muss angemessen sein und darf 14 Tage nicht unterschreiten. Unter 14 Tagen `ausgeschlossen`; ab 14 Tagen entscheidet die Wertung,
    ob sie angemessen ist (`ja`: die Vorgabe ist erfüllt, `besteht`; `nein`: `ausgeschlossen`; `offen`).
    * @key p112/abs2/satz1
    * @key p112a/abs2/satz1 -/
def bezeichnungsfristZulaessig (tage : Nat) (angemessen : Wertung) : Ausgang :=
  if tage < 14 then .ausgeschlossen else vonWertungAusloesend angemessen

/-- Das Ende der Frist zur Bezeichnung (Abs 2 Satz 1): Der Tag der Aufforderung zählt nicht (§ 84 Abs 1 Z 3). Die Frist wird von Staatsanwaltschaft oder Gericht gesetzt und ist nur in ihrem Mindestmaß im Gesetz bestimmt; ob § 84 Abs 1 Z 5
    sie auf den nächsten Werktag verschiebt, sagt der Text nicht: Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`).
    * @key p112/abs2/satz1
    * @key p112a/abs2/satz1 -/
def bezeichnungsfristEnde (k : Fristkalender) (aufforderung : Tag) (tage : Nat) : Ende :=
  endeMitOderOhneVerschiebung k (aufforderung + tage)

/-- Beispiele zur Frist: Unter 14 Tagen ausgeschlossen, 14 Tage mit angemessener Frist erfüllt, mit unangemessener nicht, mit offener Angemessenheit offen. Aufforderung am Donnerstag, dem 3. Dezember 2026: 14 Tage enden
    rechnerisch am Donnerstag, dem 17. Dezember 2026, ein Werktag (Ende steht fest); 21 Tage enden am Donnerstag, dem 24. Dezember 2026 (ein Werktag, der 24. Dezember ist kein freier Tag); ab Samstag, dem 5. Dezember, enden 14 Tage rechnerisch am Samstag, dem 19. Dezember,
    nach Z 5 am Montag, dem 21. Dezember 2026: dazwischen offen. -/
theorem bezeichnungsfrist_beispiele :
    bezeichnungsfristZulaessig 13 .ja = .ausgeschlossen ∧ bezeichnungsfristZulaessig 14 .ja = .besteht ∧
    bezeichnungsfristZulaessig 14 .nein = .ausgeschlossen ∧ bezeichnungsfristZulaessig 20 .offen = .offen ∧
    bezeichnungsfristEnde (argKalender .offen) (tagNr 2026 12 3) 14 = .am (tagNr 2026 12 17) ∧
    bezeichnungsfristEnde (argKalender .offen) (tagNr 2026 12 3) 21 = .am (tagNr 2026 12 24) ∧
    bezeichnungsfristEnde (argKalender .offen) (tagNr 2026 12 5) 14 = .offen (tagNr 2026 12 19) (tagNr 2026 12 21) := by
  decide +kernel

/-- § 112 Abs 2 Satz 1 zweiter Halbsatz: Zu diesem Zweck (Bezeichnung) ist der Betroffene (bei § 112a die Behörde) berechtigt, in die hinterlegten Unterlagen Einsicht zu nehmen (`besteht`); zu einem anderen Zweck sagt der Satz nichts (`nichtGeregelt`).
    * @key p112/abs2/satz1
    * @key p112a/abs2/satz1 -/
def einsichtDesWiderspruchsberechtigten (zumZweckDerBezeichnung : Bool) : Ausgang :=
  if zumZweckDerBezeichnung then .besteht else .nichtGeregelt

/-- § 112 Abs 2 Satz 2: Unterlässt der Betroffene die Bezeichnung (die Frist ist abgelaufen und er hat nicht bezeichnet), so sind die Unterlagen zum Akt zu nehmen und auszuwerten. Der Wortlaut nimmt alle Unterlagen zum Akt; nach RS0133858
    hat die Staatsanwaltschaft sie aber auf Verfahrensrelevanz zu prüfen und nur solche zum Akt zu nehmen, die als relevante Beweismittel in Frage kommen und nicht dem Umgehungsverbot (§ 157 Abs 2, § 144 Abs 1) unterliegen. Die Lesart ist die
    Eingabe `rechtssatzEinschraenkend` (`nein`: Wortlaut, alle; `ja`: Rechtssatz, nur relevante und erlaubte; `offen`); `relevantUndErlaubt` ist die Wertung der Unterlage. Vor dem Unterlassen sagt Satz 2 nichts (`nichtGeregelt`).
    * @key p112/abs2/satz2 -/
def zumAktGenommen (fristAbgelaufen bezeichnet : Bool) (rechtssatzEinschraenkend relevantUndErlaubt : Wertung) : Ausgang :=
  if !(fristAbgelaufen && !bezeichnet) then .nichtGeregelt
  else match rechtssatzEinschraenkend with
    | .nein => .besteht
    | .ja => vonWertungAusloesend relevantUndErlaubt
    | .offen => if relevantUndErlaubt = .ja then .besteht else .offen

/-- Wer die Unterlagen sichtet (Satz 3): das Gericht, im Fall eines Antrags nach Abs 1 vorletzter Satz (Hinterlegung bei der Staatsanwaltschaft) jedoch die Staatsanwaltschaft; oder offen. -/
inductive Sichtungsstelle where
  | gericht
  | staatsanwaltschaft
  | offen
  deriving DecidableEq, Repr

/-- § 112 Abs 2 Satz 3: Wurde bezeichnet („anderenfalls“), hat das Gericht, im Fall der Hinterlegung bei der Staatsanwaltschaft aber die Staatsanwaltschaft, die Unterlagen unter Beiziehung des Betroffenen sowie gegebenenfalls geeigneter Hilfskräfte oder eines
    Sachverständigen zu sichten und anzuordnen, ob und in welchem Umfang sie zum Akt genommen werden dürfen. Der Wortlaut weist die Sichtung bei Hinterlegung bei der Staatsanwaltschaft dieser zu. RS0131834 sagt, ausschließlich das Gericht entscheide darüber,
    ob dem Widersprechenden das Verschwiegenheitsrecht tatsächlich zusteht; ob das auch bei Hinterlegung bei der Staatsanwaltschaft gilt, sagt der Rechtssatz nicht. Die Lesart ist die Eingabe `gerichtAusschliesslich` (`ja`: Gericht, `nein`: Wortlaut, `offen`).
    * @key p112/abs2/satz3 -/
def sichtungsstelle (hinterlegtBeiStaatsanwaltschaft : Bool) (gerichtAusschliesslich : Wertung) : Sichtungsstelle :=
  if !hinterlegtBeiStaatsanwaltschaft then .gericht
  else match gerichtAusschliesslich with
    | .ja => .gericht
    | .nein => .staatsanwaltschaft
    | .offen => .offen

/-- § 112 Abs 2 Satz 4: Unterlagen, die nicht zum Akt genommen werden, sind dem Betroffenen auszufolgen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p112/abs2/satz4 -/
def ausfolgungAnBetroffenen (zumAktGenommen : Bool) : Ausgang := if zumAktGenommen then .nichtGeregelt else .besteht

/-- Wofür Erkenntnisse aus der Sichtung verwendet werden sollen. -/
inductive Verwendung where
  | weitereErmittlungen
  | beweis
  | andere
  deriving DecidableEq, Repr

/-- § 112 Abs 2 Satz 5 (und über Abs 3 Satz 1 letzter Halbsatz „Abs. 2 letzter Satz gilt“, § 112a Abs 3 Satz 4): Aus der Sichtung gewonnene Erkenntnisse dürfen bei sonstiger Nichtigkeit nicht für weitere Ermittlungen oder als Beweis verwendet werden
    (`ausgeschlossen`); für andere Zwecke sagt der Satz nichts (`nichtGeregelt`).
    * @key p112/abs2/satz5
    * @key p112a/abs3/satz4 -/
def erkenntnisVerwendbar (v : Verwendung) : Ausgang :=
  match v with
  | .weitereErmittlungen | .beweis => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- § 112 Abs 3 Satz 1: Gegen die Anordnung der Staatsanwaltschaft kann der Betroffene Einspruch erheben (`besteht`); dann sind die Unterlagen dem Gericht vorzulegen, das entscheidet, ob und in welchem Umfang sie zum Akt genommen werden dürfen.
    Gegen andere Anordnungen sagt der Satz nichts (`nichtGeregelt`).
    * @key p112/abs3/satz1 -/
def einspruchGegenAnordnung (anordnungDerStaatsanwaltschaft : Bool) : Ausgang := if anordnungDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 112 Abs 3 Satz 2: Einer Beschwerde gegen den Beschluss des Gerichts kommt aufschiebende Wirkung zu (`besteht`), § 112a Abs 4 ebenso; gegen andere Entscheidungen sagt der Satz nichts (`nichtGeregelt`). Das ist die ausdrückliche Anordnung, die
    § 87 Abs 3 verlangt (Brücke `aufschiebende_wirkung_ist_ausdrueckliche_anordnung`).
    * @key p112/abs3/satz2
    * @key p112a/abs4 -/
def aufschiebendeWirkungDerBeschwerde (gegenBeschlussDesGerichts : Bool) : Ausgang := if gegenBeschlussDesGerichts then .besteht else .nichtGeregelt

/-- Brücke zu `Beschluesse.aufschiebendeWirkung` (§ 87 Abs 3): Ohne ausdrückliche Anordnung ist die aufschiebende Wirkung ausgeschlossen, mit ihr entscheidet die anordnende Bestimmung; hier ordnen § 112 Abs 3 Satz 2 und § 112a Abs 4 sie an. -/
theorem aufschiebende_wirkung_ist_ausdrueckliche_anordnung :
    AustrianLawLean.StPO.Beschluesse.aufschiebendeWirkung .ja = .nichtGeregelt ∧ aufschiebendeWirkungDerBeschwerde true = .besteht ∧
    AustrianLawLean.StPO.Beschluesse.aufschiebendeWirkung .nein = .ausgeschlossen := by
  decide

/-- Beispiele zu Abs 2 und 3: Nach Unterlassen der Bezeichnung nach Fristablauf kommen die Unterlagen zum Akt (Wortlaut: alle; Rechtssatz: nur relevante und erlaubte); vor Fristablauf oder mit Bezeichnung ist nichts geregelt; die Sichtung bei Hinterlegung
    bei der Staatsanwaltschaft hängt an der Lesart; Unterlagen, die nicht zum Akt kommen, sind auszufolgen; Erkenntnisse dürfen weder für Ermittlungen noch als Beweis verwendet werden. -/
theorem zum_akt_beispiele :
    zumAktGenommen true false .nein .nein = .besteht ∧ zumAktGenommen true false .ja .nein = .ausgeschlossen ∧
    zumAktGenommen true false .ja .ja = .besteht ∧ zumAktGenommen true false .offen .nein = .offen ∧ zumAktGenommen true false .offen .ja = .besteht ∧
    zumAktGenommen false false .ja .ja = .nichtGeregelt ∧ zumAktGenommen true true .nein .ja = .nichtGeregelt ∧
    sichtungsstelle false .nein = .gericht ∧ sichtungsstelle true .nein = .staatsanwaltschaft ∧ sichtungsstelle true .ja = .gericht ∧ sichtungsstelle true .offen = .offen ∧
    ausfolgungAnBetroffenen false = .besteht ∧ ausfolgungAnBetroffenen true = .nichtGeregelt ∧
    erkenntnisVerwendbar .beweis = .ausgeschlossen ∧ erkenntnisVerwendbar .weitereErmittlungen = .ausgeschlossen ∧ erkenntnisVerwendbar .andere = .nichtGeregelt ∧
    einspruchGegenAnordnung true = .besteht ∧ einspruchGegenAnordnung false = .nichtGeregelt ∧
    einsichtDesWiderspruchsberechtigten true = .besteht ∧ einsichtDesWiderspruchsberechtigten false = .nichtGeregelt := by
  decide

/-- Rechtsprechung zu § 112 Abs 2 (RS0131835, OGH): Im Fall eines Widerspruchs ist „zunächst das Aufforderungsverfahren und erst im Anschluss daran das Sichtungsverfahren durchzuführen“. Die Sichtung vor dem Aufforderungsverfahren ist danach `ausgeschlossen`; ist das Aufforderungsverfahren durchgeführt,
    sagt der Rechtssatz zur Sichtung nichts weiter (`nichtGeregelt`). Für § 112a nennt der Rechtssatz die Reihenfolge nicht (Analogie, nicht gerechnet). Rechtsprechung ohne eigene Gesetzesstelle. -/
def sichtungsverfahrenNachAufforderung (aufforderungsverfahrenDurchgefuehrt : Bool) : Ausgang :=
  if aufforderungsverfahrenDurchgefuehrt then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung zu § 112 Abs 2 Satz 1 (RS0131548, OGH): Bezeichnet der Betroffene einen bestimmten Dateiordner eines elektronischen Datenträgers unter (generalisierender, an der Formulierung der Sicherstellungsanordnung orientierter) Beschreibung des Inhalts, die einen Konnex zu beruflicher Verschwiegenheit „unzweifelhaft“ erkennen lässt,
    wird der Obliegenheit zur Konkretisierung entsprochen (`besteht`); in anderen Fällen sagt der Rechtssatz nichts (`nichtGeregelt`; hinreichende Bedingung, kein Umkehrschluss). Das Ergebnis `besteht` heißt, dass der Betroffene „bezeichnet“ hat (Eingabe `bezeichnet` von `zumAktGenommen`). Rechtsprechung ohne eigene Gesetzesstelle. -/
def bezeichnungDurchDateiordner (bestimmterDateiordnerBezeichnet generalisierendeBeschreibungAnDerAnordnungOrientiert : Bool) (konnexZuBerufsverschwiegenheitUnzweifelhaft : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool (bestimmterDateiordnerBezeichnet && generalisierendeBeschreibungAnDerAnordnungOrientiert)) konnexZuBerufsverschwiegenheitUnzweifelhaft)

/-- Beispiele zu den beiden Rechtssätzen: Ohne Aufforderungsverfahren ist die Sichtung ausgeschlossen; die Bezeichnung eines Dateiordners genügt nur mit generalisierender Beschreibung und unzweifelhaftem Konnex, und dann ist „bezeichnet“ erfüllt (Brücke zu `zumAktGenommen`: bezeichnet heißt kein Zum-Akt-nehmen). -/
theorem sichtung_und_bezeichnung_beispiele :
    sichtungsverfahrenNachAufforderung false = .ausgeschlossen ∧ sichtungsverfahrenNachAufforderung true = .nichtGeregelt ∧
    bezeichnungDurchDateiordner true true .ja = .besteht ∧ bezeichnungDurchDateiordner true true .nein = .nichtGeregelt ∧ bezeichnungDurchDateiordner true true .offen = .offen ∧
    bezeichnungDurchDateiordner false true .ja = .nichtGeregelt ∧ bezeichnungDurchDateiordner true false .ja = .nichtGeregelt ∧
    zumAktGenommen true (bezeichnungDurchDateiordner true true .ja == .besteht) .nein .ja = .nichtGeregelt ∧
    zumAktGenommen true (bezeichnungDurchDateiordner true true .nein == .besteht) .nein .ja = .besteht := by
  decide

/-! ## § 112a: Widerspruch einer Behörde oder öffentlichen Dienststelle -/

/-- § 112a Abs 1 Z 1: Die Unterlagen enthalten Informationen, die aufgrund gesetzlicher Vorschriften oder der Geheimschutzordnung des Bundes klassifizierte nachrichtendienstliche Informationen sind (`klassifiziertNachrichtendienstlich`), deren Geheimhaltung
    das Interesse an der Strafverfolgung im Einzelfall überwiegt (Wertung `geheimhaltungUeberwiegt`). Beide Merkmale sind erforderlich: Feststehend schlägt offen (Kleene-`und`).
    * @key p112a/abs1/z1 -/
def grundNachrichtendienstlich (klassifiziertNachrichtendienstlich : Bool) (geheimhaltungUeberwiegt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool klassifiziertNachrichtendienstlich) geheimhaltungUeberwiegt

/-- § 112a Abs 1 Z 2: Die Unterlagen enthalten von ausländischen Sicherheitsbehörden oder Sicherheitsorganisationen (§ 2 Abs 2 PolKG) klassifiziert übermittelte Informationen und dürfen nur mit deren vorheriger Zustimmung zu anderen als den der
    Übermittlung zugrundeliegenden Zwecken verarbeitet werden.
    * @key p112a/abs1/z2 -/
def grundAuslaendischeInformation (klassifiziertUebermittelt nurMitVorherigerZustimmungVerarbeitbar : Bool) : Bool :=
  klassifiziertUebermittelt && nurMitVorherigerZustimmungVerarbeitbar

/-- § 112a Abs 1 Satz 1 mit Schlussteil Satz 1: Widerspricht eine betroffene Behörde oder öffentliche Dienststelle unter Berufung auf einen der beiden Gründe, so sind die Unterlagen zu sichern und bei Gericht zu hinterlegen (`besteht`). Wie bei § 112 genügt die
    Berufung (Behauptung des Grundes) für die Pflicht der Stelle, die sichert; ob der Grund vorliegt, ist erst im Verfahren nach Abs 2 und 3 zu klären. Ohne Berufung oder von einer anderen Stelle sagt Satz 1 nichts (`nichtGeregelt`).
    * @key p112a/abs1/satz1
    * @key p112a/abs1/s1/satz1 -/
def hinterlegungspflichtBehoerde (behoerdeOderDienststelleBetroffen beruftSichAufGrundNachAbs1 : Bool) : Ausgang :=
  if behoerdeOderDienststelleBetroffen && beruftSichAufGrundNachAbs1 then .besteht else .nichtGeregelt

/-- Der Grund, auf den sich die Behörde beruft (Abs 1 Z 1 oder Z 2). -/
inductive Widerspruchsgrund where
  | nachrichtendienstlich
  | auslaendischeInformation
  deriving DecidableEq, Repr

/-- Was die Behörde binnen der gesetzten Frist zusätzlich zu bezeichnen hat (Abs 2 Satz 2). -/
inductive Mitteilungspflicht where
  /-- Z 1: das überwiegende Interesse an der Geheimhaltung im Einzelnen anführen und begründen. -/
  | ueberwiegendesInteresseBegruenden
  /-- Z 2: mitteilen, ob die ausländische Stelle der Verarbeitung für die in der Anordnung genannten Zwecke zugestimmt hat. -/
  | zustimmungMitteilen
  deriving DecidableEq, Repr

/-- § 112a Abs 2 Satz 2 mit Z 1 und Z 2: Je nach Grund des Widerspruchs hat die Behörde binnen der gesetzten Frist das überwiegende Geheimhaltungsinteresse anzuführen und zu begründen (Abs 1 Z 1) oder mitzuteilen, ob die ausländische Stelle zugestimmt hat (Abs 1 Z 2).
    * @key p112a/abs2/satz2
    * @key p112a/abs2/z1
    * @key p112a/abs2/z2 -/
def mitteilungspflicht : Widerspruchsgrund → Mitteilungspflicht
  | .nachrichtendienstlich => .ueberwiegendesInteresseBegruenden
  | .auslaendischeInformation => .zustimmungMitteilen

/-- § 112a Abs 3 Satz 1: Unterlässt die Behörde die Bezeichnung (die Frist ist abgelaufen und sie hat nicht bezeichnet), so sind die Unterlagen zum Akt zu nehmen und auszuwerten (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    Die Einschränkung auf relevante Unterlagen aus RS0133858 betrifft § 112 Abs 2 Satz 2; auf § 112a wird sie hier nicht übertragen (kein Rechtssatz zu § 112a: 0 Treffer, Analogie nicht gerechnet).
    * @key p112a/abs3/satz1 -/
def zumAktGenommenBehoerde (fristAbgelaufen bezeichnet : Bool) : Ausgang :=
  if fristAbgelaufen && !bezeichnet then .besteht else .nichtGeregelt

/-- § 112a Abs 3 Satz 2: Anderenfalls (die Behörde hat bezeichnet) sichtet das Gericht die Unterlagen unter Beiziehung der Behörde sowie gegebenenfalls geeigneter Hilfskräfte oder eines Sachverständigen und ordnet an, ob und in welchem Umfang sie zum Akt
    genommen werden dürfen: Das Gericht ist immer die Sichtungsstelle.
    * @key p112a/abs3/satz2 -/
def sichtungsstelleBehoerde (bezeichnet : Bool) : Option Sichtungsstelle := if bezeichnet then some .gericht else none

/-- § 112a Abs 3 Satz 3: Unterlagen, die nicht zum Akt genommen werden, sind der Behörde oder öffentlichen Dienststelle auszufolgen (`besteht`), sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p112a/abs3/satz3 -/
def ausfolgungAnBehoerde (zumAktGenommen : Bool) : Ausgang := if zumAktGenommen then .nichtGeregelt else .besteht

/-- Beispiele zu § 112a: Der Grund nach Z 1 braucht klassifizierte Information und überwiegende Geheimhaltung (feststehend schlägt offen); Z 2 braucht beides; Pflicht zur Hinterlegung bei Berufung; Pflichten nach Abs 2; Zum-Akt-nehmen nur nach Unterlassen. -/
theorem beschlagnahme_widerspruch_beispiele :
    grundNachrichtendienstlich true .ja = .ja ∧ grundNachrichtendienstlich true .offen = .offen ∧ grundNachrichtendienstlich false .offen = .nein ∧
    grundNachrichtendienstlich true .nein = .nein ∧
    grundAuslaendischeInformation true true = true ∧ grundAuslaendischeInformation true false = false ∧
    hinterlegungspflichtBehoerde true true = .besteht ∧ hinterlegungspflichtBehoerde true false = .nichtGeregelt ∧ hinterlegungspflichtBehoerde false true = .nichtGeregelt ∧
    mitteilungspflicht .nachrichtendienstlich = .ueberwiegendesInteresseBegruenden ∧ mitteilungspflicht .auslaendischeInformation = .zustimmungMitteilen ∧
    zumAktGenommenBehoerde true false = .besteht ∧ zumAktGenommenBehoerde true true = .nichtGeregelt ∧ zumAktGenommenBehoerde false false = .nichtGeregelt ∧
    sichtungsstelleBehoerde true = some .gericht ∧ sichtungsstelleBehoerde false = none ∧
    ausfolgungAnBehoerde false = .besteht ∧ ausfolgungAnBehoerde true = .nichtGeregelt := by
  decide

/-! ## § 113: Ende der Sicherstellung, Bericht und Antrag auf Beschlagnahme -/

/-- Wie eine Sicherstellung endet. -/
inductive Beendigung where
  | aufhebungDurchKriminalpolizei
  | anordnungDerAufhebungDurchStaatsanwaltschaft
  | anordnungDerBeschlagnahmeDurchGericht
  /-- Jedes andere Ereignis (etwa Fristablauf, Herausgabe auf Verlangen). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 113 Abs 1 Z 1 bis 3: „Die Sicherstellung endet“, wenn die Kriminalpolizei sie aufhebt, die Staatsanwaltschaft die Aufhebung anordnet oder das Gericht die Beschlagnahme anordnet (`besteht`). Die Aufzählung hat kein „nur“: Zu anderen Ereignissen
    sagt der Absatz nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p113/abs1/satz1
    * @key p113/abs1/z1
    * @key p113/abs1/z2
    * @key p113/abs1/z3 -/
def sicherstellungEndet : Beendigung → Ausgang
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- Die Beispiele zu Abs 1: Die drei genannten Ereignisse beenden die Sicherstellung, bei anderen ist nichts geregelt. -/
theorem sicherstellung_endet_beispiele :
    sicherstellungEndet .aufhebungDurchKriminalpolizei = .besteht ∧ sicherstellungEndet .anordnungDerAufhebungDurchStaatsanwaltschaft = .besteht ∧
    sicherstellungEndet .anordnungDerBeschlagnahmeDurchGericht = .besteht ∧ sicherstellungEndet .anderes = .nichtGeregelt := by
  decide

/-- § 113 Abs 2 Satz 1: Die Kriminalpolizei hat der Staatsanwaltschaft über jede Sicherstellung unverzüglich, längstens binnen 14 Tagen zu berichten (§ 100 Abs 2 Z 2), „soweit“ sie eine Sicherstellung nach § 110 Abs 3 nicht zuvor wegen Fehlens oder
    Wegfalls der Voraussetzungen aufhebt: Wurde sie zuvor aufgehoben, sagt der Satz nichts (`nichtGeregelt`; ‚soweit nicht‘ ohne ‚nur‘ nennt eine Ausnahme, die die Pflicht nicht ausdrücklich ausschließt, wie in allen Modulen dieses Pakets), sonst besteht die Pflicht (`besteht`).
    * @key p113/abs2/satz1 -/
def berichtspflicht (sicherstellungNachParagraph110Abs3 zuvorWegenWegfallsAufgehoben : Bool) : Ausgang :=
  if sicherstellungNachParagraph110Abs3 && zuvorWegenWegfallsAufgehoben then .nichtGeregelt else .besteht

/-- Das Ende der Berichtsfrist: 14 Tage ab der Sicherstellung (Tag der Sicherstellung zählt nicht, § 84 Abs 1 Z 3). Der Text nennt die 14 Tage „längstens“ eine Frist; ob § 84 Abs 1 Z 5 sie bei einem Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag auf den nächsten Werktag verschiebt, sagt er nicht (wie bei § 112 Abs 2 Satz 1):
    Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`); fallen sie zusammen, steht das Ende fest. `Sicherstellung.berichtRechtzeitig` rechnet nur das rechnerische Ende (Brücke `bericht_frist_mit_verschiebung`).
    * @key p113/abs2/satz1 -/
def berichtsfristEnde (k : Fristkalender) (sicherstellung : Tag) : Ende := endeMitOderOhneVerschiebung k (sicherstellung + 14)

/-- Brücke zu `Sicherstellung.berichtRechtzeitig` (§ 115g Abs 3, ebenfalls 14 Tage ab Sicherstellung, ohne Verschiebung nach Z 5): Der Baustein des Moduls `Sicherstellung` ist die untere Lesart (rechnerisches Ende; nach seiner Dokumentation „strenger als das Gesetz“), `berichtsfristEnde` führt beide Enden.
    Wird eine Sicherstellung am Samstag, dem 12. Dezember 2026, durchgeführt, endet die Frist rechnerisch am Samstag, dem 26. Dezember 2026 (Feiertag), nach Z 5 am Montag, dem 28. Dezember 2026: Ein Bericht am 26. Dezember ist nach beiden rechtzeitig (`ja`), am 28. Dezember hält ihn der Baustein für verspätet, hier ist er `offen`
    (rechtzeitig nach Z 5), am 29. Dezember nach beiden verspätet (`nein`). Fällt das Ende auf einen Werktag (Sicherstellung am 3. Dezember 2026, Ende 17. Dezember), stimmen beide überein. Die Abweichung des älteren Bausteins bleibt als dessen Lesart bestehen; er gehört nicht zu diesem Paket und ist unverändert. -/
theorem bericht_frist_mit_verschiebung :
    berichtsfristEnde (argKalender .offen) (tagNr 2026 12 12) = .offen (tagNr 2026 12 26) (tagNr 2026 12 28) ∧
    (berichtsfristEnde (argKalender .offen) (tagNr 2026 12 12)).rechtzeitig (tagNr 2026 12 26) = .ja ∧
    (berichtsfristEnde (argKalender .offen) (tagNr 2026 12 12)).rechtzeitig (tagNr 2026 12 28) = .offen ∧
    (berichtsfristEnde (argKalender .offen) (tagNr 2026 12 12)).rechtzeitig (tagNr 2026 12 29) = .nein ∧
    AustrianLawLean.StPO.Sicherstellung.berichtRechtzeitig ⟨2026, 12, 12⟩ ⟨2026, 12, 26⟩ = true ∧
    AustrianLawLean.StPO.Sicherstellung.berichtRechtzeitig ⟨2026, 12, 12⟩ ⟨2026, 12, 28⟩ = false ∧
    berichtsfristEnde (argKalender .offen) (tagNr 2026 12 3) = .am (tagNr 2026 12 17) ∧
    AustrianLawLean.StPO.Sicherstellung.berichtRechtzeitig ⟨2026, 12, 3⟩ ⟨2026, 12, 17⟩ = true ∧
    AustrianLawLean.StPO.Sicherstellung.berichtRechtzeitig ⟨2026, 12, 3⟩ ⟨2026, 12, 18⟩ = false := by
  decide +kernel

/-- § 113 Abs 2 Satz 2: Der Bericht „kann“ mit dem nächstfolgenden verbunden werden, wenn dadurch keine wesentlichen Interessen des Verfahrens oder von Personen beeinträchtigt werden (`keineWesentlichenInteressenBeeintraechtigt`) und die sichergestellten Gegenstände und Vermögenswerte
    geringwertig sind, sich in niemandes Verfügungsmacht befinden oder ihr Besitz allgemein verboten ist (eines von drei, `eineArtDerGegenstaende`). Hinreichende Bedingungen ohne „nur“: Fehlen sie, sagt der Satz nichts (`nichtGeregelt`).
    * @key p113/abs2/satz2 -/
def berichtVerbindbar (keineWesentlichenInteressenBeeintraechtigt geringwertig niemandesVerfuegungsmacht besitzAllgemeinVerboten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und keineWesentlichenInteressenBeeintraechtigt (Wertung.oder (Wertung.oder geringwertig niemandesVerfuegungsmacht) besitzAllgemeinVerboten))

/-- § 113 Abs 2 Satz 3: Im Fall des § 110 Abs 3 Z 4 (Verordnung (EU) Nr. 608/2013) hat die Kriminalpolizei nach den §§ 3, 4 und 6 des Produktpirateriegesetzes 2004 vorzugehen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`). Ob in diesem Fall daneben der
    Bericht nach Satz 1 geschuldet ist, sagt der Satz nicht.
    * @key p113/abs2/satz3 -/
def vorgehenNachProduktpirateriegesetz (fallParagraph110Abs3Z4 : Bool) : Ausgang := if fallParagraph110Abs3Z4 then .besteht else .nichtGeregelt

/-- Die Pflicht der Staatsanwaltschaft nach Abs 3. -/
inductive Pflicht113Abs3 where
  | beschlagnahmeBeantragen
  | aufhebungAnordnen
  | offen
  /-- Der Fall des Abs 3 liegt nicht vor. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 113 Abs 3: Die Staatsanwaltschaft hat im Fall einer Sicherstellung nach § 109 Z 1 lit b sogleich bei Gericht die Beschlagnahme zu beantragen oder, wenn deren Voraussetzungen nicht vorliegen oder weggefallen sind, die Aufhebung der Sicherstellung anzuordnen.
    * @key p113/abs3 -/
def staatsanwaltschaftNachSicherstellung (fallParagraph109Z1litb : Bool) (voraussetzungenDerBeschlagnahmeBestehen : Wertung) : Pflicht113Abs3 :=
  if !fallParagraph109Z1litb then .nichtGeregelt
  else match voraussetzungenDerBeschlagnahmeBestehen with
    | .ja => .beschlagnahmeBeantragen
    | .nein => .aufhebungAnordnen
    | .offen => .offen

/-- § 113 Abs 4 Satz 1: Bei der Sicherstellung von Gegenständen oder Vermögenswerten (§ 109 Z 1 lit a) findet eine Beschlagnahme „auch auf Antrag“ nicht statt, wenn sich die Sicherstellung auf Gegenstände im Sinn des § 110 Abs 3 Z 1 lit a (in niemandes
    Verfügungsmacht) und lit d (geringwertig oder leicht ersetzbar) oder Z 2 (Besitz allgemein verboten) bezieht oder der Sicherungszweck durch andere behördliche Maßnahmen erfüllt werden kann: hinreichende Gründe des Ausschlusses (`ausgeschlossen`). Fehlt jeder, sagt der Satz
    nichts (`nichtGeregelt`): Nach RS0126344 lässt sich dem Gesetz über die Ausnahme hinaus keine Einschränkung des Antragsrechts der Staatsanwaltschaft entnehmen.
    **Wortlautfrage „lit. a und d“:** Der Text nennt die Gegenstände nach lit a „und“ d; ob beide zugleich vorliegen müssen (kumulativ) oder jede Gruppe für sich genügt, sagt er nicht: Die Lesart ist die Eingabe `litAUndDKumulativ` (`ja`: beide, `nein`: eine genügt, `offen`; unterscheiden sich beide Lesarten im Ergebnis, ist es `offen`).
    * @key p113/abs4/satz1 -/
def beschlagnahmeFindetNichtStatt (litA litD z2 sicherungszweckAnderweitig litAUndDKumulativ : Wertung) : Ausgang :=
  let nachLitAUndD : Wertung :=
    match litAUndDKumulativ with
    | .nein => Wertung.oder litA litD
    | .ja => Wertung.und litA litD
    | .offen => if Wertung.oder litA litD = Wertung.und litA litD then Wertung.und litA litD else .offen
  vonWertungVerbot (Wertung.oder nachLitAUndD (Wertung.oder z2 sicherungszweckAnderweitig))

/-- § 113 Abs 4 Satz 2: In diesen Fällen hat die Staatsanwaltschaft die erforderlichen Verfügungen über die sichergestellten Gegenstände oder Vermögenswerte und ihre weitere Verwahrung zu treffen und gegebenenfalls die Sicherstellung aufzuheben (`besteht`,
    wenn die Beschlagnahme nach Satz 1 `ausgeschlossen` ist; sonst sagt der Satz nichts).
    * @key p113/abs4/satz2 -/
def verfuegungenDerStaatsanwaltschaft (nachSatz1 : Ausgang) : Ausgang := if nachSatz1 = .ausgeschlossen then .besteht else .nichtGeregelt

/-- Beispiele zu § 113 Abs 2 bis 4: Berichtspflicht außer bei zuvor aufgehobener Sicherstellung nach § 110 Abs 3; Verbindung der Berichte nur bei Erfüllung der Voraussetzungen; Antrag oder Aufhebung nach Voraussetzungen; Ausschluss der Beschlagnahme. -/
theorem beschlagnahme_nicht_statt_beispiele :
    berichtspflicht true true = .nichtGeregelt ∧ berichtspflicht true false = .besteht ∧ berichtspflicht false true = .besteht ∧
    berichtVerbindbar .ja .ja .nein .nein = .besteht ∧ berichtVerbindbar .ja .nein .nein .nein = .nichtGeregelt ∧ berichtVerbindbar .nein .ja .nein .nein = .nichtGeregelt ∧
    berichtVerbindbar .ja .offen .nein .ja = .besteht ∧ berichtVerbindbar .ja .offen .nein .nein = .offen ∧
    vorgehenNachProduktpirateriegesetz true = .besteht ∧ vorgehenNachProduktpirateriegesetz false = .nichtGeregelt ∧
    staatsanwaltschaftNachSicherstellung true .ja = .beschlagnahmeBeantragen ∧ staatsanwaltschaftNachSicherstellung true .nein = .aufhebungAnordnen ∧
    staatsanwaltschaftNachSicherstellung true .offen = .offen ∧ staatsanwaltschaftNachSicherstellung false .ja = .nichtGeregelt ∧
    beschlagnahmeFindetNichtStatt .ja .nein .nein .nein .nein = .ausgeschlossen ∧ beschlagnahmeFindetNichtStatt .nein .nein .nein .ja .nein = .ausgeschlossen ∧
    beschlagnahmeFindetNichtStatt .nein .nein .nein .nein .nein = .nichtGeregelt ∧ beschlagnahmeFindetNichtStatt .nein .offen .nein .nein .nein = .offen ∧
    beschlagnahmeFindetNichtStatt .ja .offen .nein .nein .nein = .ausgeschlossen ∧
    beschlagnahmeFindetNichtStatt .ja .nein .nein .nein .ja = .nichtGeregelt ∧ beschlagnahmeFindetNichtStatt .ja .ja .nein .nein .ja = .ausgeschlossen ∧
    beschlagnahmeFindetNichtStatt .ja .nein .nein .nein .offen = .offen ∧ beschlagnahmeFindetNichtStatt .ja .ja .nein .nein .offen = .ausgeschlossen ∧
    beschlagnahmeFindetNichtStatt .nein .nein .nein .nein .offen = .nichtGeregelt ∧ beschlagnahmeFindetNichtStatt .ja .nein .ja .nein .ja = .ausgeschlossen ∧
    verfuegungenDerStaatsanwaltschaft .ausgeschlossen = .besteht ∧ verfuegungenDerStaatsanwaltschaft .nichtGeregelt = .nichtGeregelt := by
  decide

/-! ## § 114: Verwahrung und Ausfolgung -/

/-- § 114 Abs 1: Für die Verwahrung sichergestellter Gegenstände und Vermögenswerte hat bis zur Berichterstattung über die Sicherstellung (§ 113 Abs 2) die Kriminalpolizei, danach die Staatsanwaltschaft zu sorgen. RS0126851: Ab der Berichterstattung ist die Staatsanwaltschaft
    für die Verwahrung verantwortlich; durch die Einbringung der Anklage verliert sie die verfahrensführende Rolle an das Gericht: Nach der Anklage ist das Gericht zuständig (Rechtssatz; der Wortlaut sagt „danach die Staatsanwaltschaft“). Die Phasen rechnen wie
    `ErmittlungsmassnahmenDefinitionen.verantwortlichFuerVerwahrung` (Brücke `verwahrung_wie_rs0126851`).
    * @key p114/abs1 -/
def fuerVerwahrungZustaendig (berichtetUeberDieSicherstellung anklageEingebracht : Bool) : Stelle :=
  if !berichtetUeberDieSicherstellung then .kriminalpolizei else if anklageEingebracht then .gericht else .staatsanwaltschaft

/-- Brücke zu `ErmittlungsmassnahmenDefinitionen.verantwortlichFuerVerwahrung` (RS0126851): Die nach § 114 Abs 1 zuständige Stelle ist in jeder Phase die, die dort verantwortlich ist; die jeweils andere Stelle ist es nicht (Staatsanwaltschaft nach der Anklage `ausgeschlossen`). -/
theorem verwahrung_wie_rs0126851 :
    AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen.verantwortlichFuerVerwahrung (fuerVerwahrungZustaendig true false) .nachBerichterstattungVorAnklage = .besteht ∧
    AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen.verantwortlichFuerVerwahrung (fuerVerwahrungZustaendig true true) .nachAnklage = .besteht ∧
    AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen.verantwortlichFuerVerwahrung .staatsanwaltschaft .nachAnklage = .ausgeschlossen ∧
    fuerVerwahrungZustaendig false false = .kriminalpolizei ∧ fuerVerwahrungZustaendig false true = .kriminalpolizei ∧
    AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen.verantwortlichFuerVerwahrung (fuerVerwahrungZustaendig false false) .vorBerichterstattungDerKriminalpolizei = .nichtGeregelt := by
  decide

/-- Rechtsprechung zu § 114 Abs 2 (RS0126852, OGH): „Für die Anordnung der Ausfolgung (bloß) sichergestellter Gegenstände ist im Ermittlungsverfahren die Staatsanwaltschaft, im Hauptverfahren jedoch das Gericht zuständig.“ Die Zuständigkeit folgt dem Verfahrensabschnitt (Eingabe: Hauptverfahren). Rechtsprechung ohne eigene Gesetzesstelle. -/
def ausfolgungAnordnenDurch (imHauptverfahren : Bool) : Stelle := if imHauptverfahren then .gericht else .staatsanwaltschaft

/-- § 114 Abs 1a Satz 1: Sichergestellte Kryptowerte sind auf behördeneigene Infrastruktur der Kriminalpolizei zu transferieren und dort zu verwahren (`besteht`); für andere Gegenstände sagt der Satz nichts (`nichtGeregelt`).
    * @key p114/abs1a/satz1 -/
def kryptowerteTransfer (istKryptowert : Bool) : Ausgang := if istKryptowert then .besteht else .nichtGeregelt

/-- § 114 Abs 1a Satz 2: Soweit dies aus rechtlichen oder tatsächlichen Gründen erforderlich ist, kann die Staatsanwaltschaft anordnen, dass die Verwahrung von Kryptowerten auch nach der Berichterstattung durch die Kriminalpolizei erfolgt. Befugnis der
    Staatsanwaltschaft; ‚soweit‘ ohne ‚nur‘ nennt eine Voraussetzung, keinen Ausschluss (wie in allen Modulen dieses Pakets): Fehlt die Erforderlichkeit, sagt der Satz nichts (`nichtGeregelt`).
    * @key p114/abs1a/satz2 -/
def verwahrungDurchKriminalpolizeiNachBerichtAnordenbar (erforderlich : Wertung) : Ausgang := vonWertungHinreichend erforderlich

/-- Die Verwahrstelle für Kryptowerte: Die Kriminalpolizei (Satz 1); nach der Berichterstattung die Staatsanwaltschaft (Abs 1), es sei denn, sie hat angeordnet, dass die Kriminalpolizei weiter verwahrt (Satz 2).
    * @key p114/abs1a/satz1
    * @key p114/abs1a/satz2 -/
def verwahrstelleKryptowerte (berichtet anordnungDerStaatsanwaltschaft : Bool) : Stelle :=
  if berichtet && !anordnungDerStaatsanwaltschaft then .staatsanwaltschaft else .kriminalpolizei

/-- Wohin sichergestellte Gegenstände nach Wegfall des Verwahrungsgrundes kommen. -/
inductive Ausfolgung where
  /-- An die Person, in deren Verfügungsmacht sie sichergestellt wurden (Abs 2 Satz 1). -/
  | anInhaber
  /-- An die berechtigte Person (Satz 2 erster Fall). -/
  | anBerechtigten
  /-- Gerichtlich nach § 1425 ABGB zu hinterlegen (Satz 2 zweiter Fall). -/
  | gerichtlichHinterlegen
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  /-- Der Verwahrungsgrund ist nicht weggefallen: § 114 Abs 2 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 114 Abs 2 Satz 1 und 2: Fällt der Grund für die weitere Verwahrung weg, sind die Gegenstände sogleich jener Person auszufolgen, in deren Verfügungsmacht sie sichergestellt wurden (RS0131296: der Inhaber zu diesem Zeitpunkt, aus welchem Grund immer; keine Unterscheidung
    zwischen Eigentum, Besitz und bloßer Innehabung), „es sei denn“, diese Person ist offensichtlich nicht berechtigt (nach RS0130932 offenkundig: bloße Zweifel genügen nicht). In diesem Fall sind sie der berechtigten Person auszufolgen oder, wenn eine solche nicht ersichtlich
    ist und nicht ohne unverhältnismäßigen Aufwand festgestellt werden kann, nach § 1425 ABGB gerichtlich zu hinterlegen (`berechtigteErsichtlich`: ersichtlich oder ohne unverhältnismäßigen Aufwand feststellbar).
    `grundWeggefallen` erfasst nach RS0130934 auch die Aufhebung einer gerichtlichen Beschlagnahme (primär § 115 Abs 6, § 114 Abs 2 sinngemäß): Dann gilt dieselbe Rechenregel. Für wen der Inhaber „berechtigt“ ist, schreibt RS0131296 nicht vor (kein Unterschied zwischen Eigentum, Besitz und Innehabung).
    * @key p114/abs2/satz1
    * @key p114/abs2/satz2 -/
def ausfolgungsziel (grundWeggefallen : Bool) (inhaberOffensichtlichNichtBerechtigt berechtigteErsichtlich : Wertung) : Ausfolgung :=
  if !grundWeggefallen then .nichtGeregelt
  else match inhaberOffensichtlichNichtBerechtigt with
    | .nein => .anInhaber
    | .offen => .offen
    | .ja => match berechtigteErsichtlich with
      | .ja => .anBerechtigten
      | .nein => .gerichtlichHinterlegen
      | .offen => .offen

/-- § 114 Abs 2 Satz 3: Die hievon betroffenen Personen sind zu verständigen (`besteht`, wenn der Verwahrungsgrund weggefallen ist); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p114/abs2/satz3 -/
def verstaendigungBetroffener (grundWeggefallen : Bool) : Ausgang := if grundWeggefallen then .besteht else .nichtGeregelt

/-- Beispiele zu § 114: Verwahrung durch die Kriminalpolizei bis zur Berichterstattung, danach durch die Staatsanwaltschaft; Kryptowerte bei der Kriminalpolizei, nach dem Bericht bei der Staatsanwaltschaft, außer sie ordnet weitere Verwahrung bei der
    Kriminalpolizei an; Ausfolgung an den Inhaber, an den Berechtigten, Hinterlegung nach § 1425 ABGB, offen; ohne Wegfall nichts geregelt; die Verständigung. -/
theorem ausfolgung_beispiele :
    fuerVerwahrungZustaendig false false = .kriminalpolizei ∧ fuerVerwahrungZustaendig true false = .staatsanwaltschaft ∧ fuerVerwahrungZustaendig true true = .gericht ∧
    ausfolgungAnordnenDurch false = .staatsanwaltschaft ∧ ausfolgungAnordnenDurch true = .gericht ∧
    kryptowerteTransfer true = .besteht ∧ kryptowerteTransfer false = .nichtGeregelt ∧
    verwahrungDurchKriminalpolizeiNachBerichtAnordenbar .ja = .besteht ∧ verwahrungDurchKriminalpolizeiNachBerichtAnordenbar .nein = .nichtGeregelt ∧
    verwahrstelleKryptowerte false false = .kriminalpolizei ∧ verwahrstelleKryptowerte true false = .staatsanwaltschaft ∧ verwahrstelleKryptowerte true true = .kriminalpolizei ∧
    ausfolgungsziel true .nein .ja = .anInhaber ∧ ausfolgungsziel true .nein .nein = .anInhaber ∧ ausfolgungsziel true .ja .ja = .anBerechtigten ∧
    ausfolgungsziel true .ja .nein = .gerichtlichHinterlegen ∧ ausfolgungsziel true .offen .ja = .offen ∧ ausfolgungsziel true .ja .offen = .offen ∧
    ausfolgungsziel false .ja .ja = .nichtGeregelt ∧
    verstaendigungBetroffener true = .besteht ∧ verstaendigungBetroffener false = .nichtGeregelt := by
  decide

/-- Befund (RS0130932): Bloße Zweifel an der Berechtigung des Inhabers lassen die Ausfolgung an ihn bestehen: Ist der Inhaber nicht offensichtlich nicht berechtigt, ist es gleichgültig, ob eine andere berechtigte Person ersichtlich ist. -/
theorem zweifel_aendern_nichts (b : Wertung) : ausfolgungsziel true .nein b = .anInhaber := by
  cases b <;> rfl

/-! ## § 115: Beschlagnahme -/

/-- § 115 Abs 1: Beschlagnahme ist zulässig, wenn die sichergestellten Gegenstände und Vermögenswerte voraussichtlich als Beweismittel erforderlich sein werden (Z 1), privatrechtlichen Ansprüchen unterliegen (Z 2) oder dazu dienen werden, eine gerichtliche Entscheidung
    auf Konfiskation, Verfall, erweiterten Verfall, Einziehung oder eine andere vermögensrechtliche Anordnung zu sichern (Z 3). Hinreichende Gründe ohne „nur“ (`besteht`; fehlen alle, `nichtGeregelt`). Der Text spricht von sichergestellten Gegenständen; nach RL0000151 (OLG Linz) ist
    nicht ableitbar, dass ein Antrag auf Beschlagnahme durch Drittverbot ohne vorangegangene Sicherstellung ausgeschlossen ist: Ohne Sicherstellung und ohne Drittverbot sagt Abs 1 nichts (`nichtGeregelt`).
    * @key p115/abs1/satz1
    * @key p115/abs1/z1
    * @key p115/abs1/z2
    * @key p115/abs1/z3 -/
def beschlagnahmeZulaessig (z1 z2 z3 : Wertung) (sichergestellt beschlagnahmeDurchDrittverbot : Bool) : Ausgang :=
  if !sichergestellt && !beschlagnahmeDurchDrittverbot then .nichtGeregelt
  else vonWertungHinreichend (Wertung.oder (Wertung.oder z1 z2) z3)

/-- Wer die Beschlagnahme beantragt (Abs 2). -/
inductive Antragsteller where
  | staatsanwaltschaft
  | betroffenePerson
  | andere
  deriving DecidableEq, Repr

/-- § 115 Abs 2: Über die Beschlagnahme hat das Gericht auf Antrag der Staatsanwaltschaft oder einer von der Sicherstellung betroffenen Person unverzüglich zu entscheiden: Beide können den Antrag stellen (`besteht`); zu anderen Personen sagt der Absatz nichts
    (`nichtGeregelt`; RS0126344: eine weitere Einschränkung des Antragsrechts der Staatsanwaltschaft lässt sich dem Gesetz nicht entnehmen).
    * @key p115/abs2 -/
def beschlagnahmeantrag : Antragsteller → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- § 115 Abs 3 Satz 1 (§ 110 Abs 4 gilt sinngemäß) und Satz 2: Eine Beschlagnahme aus Beweisgründen ist nicht zulässig, soweit und sobald der Beweiszweck durch Bild-, Ton- oder sonstige Aufnahmen oder durch Kopien erfüllt werden kann und nicht anzunehmen ist, dass die Gegenstände
    oder Originale in der Hauptverhandlung in Augenschein zu nehmen sein werden (`ausgeschlossen`); erfüllt ist das nicht: nichts geregelt (`nichtGeregelt`). Gegebenenfalls ist die Beschlagnahme auf die Aufnahmen und Kopien zu beschränken (Satz 2: dieselbe Voraussetzung).
    * @key p115/abs3/satz1
    * @key p115/abs3/satz2 -/
def beschlagnahmeAusBeweisgruendenUnzulaessig (beweisgruende : Bool) (beweiszweckDurchKopienErfuellbar originaleInAugenscheinZuNehmen : Wertung) : Ausgang :=
  if !beweisgruende then .nichtGeregelt
  else vonWertungVerbot (Wertung.und beweiszweckDurchKopienErfuellbar (Wertung.nicht originaleInAugenscheinZuNehmen))

/-- Welches Recht für die Beschlagnahme durch Drittverbot und Veräußerungs- oder Belastungsverbot gilt (Abs 4). -/
inductive AnwendbaresRecht where
  /-- Die Bestimmungen der Exekutionsordnung über einstweilige Verfügungen gelten sinngemäß. -/
  | exekutionsordnungSinngemaess
  /-- Das Gesetz bestimmt anderes. -/
  | stpoBestimmtAnderes
  | offen
  /-- Es handelt sich nicht um Drittverbot oder Veräußerungs- und Belastungsverbot: Abs 4 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 115 Abs 4: Für eine Beschlagnahme durch Drittverbot und Veräußerungs- oder Belastungsverbot (§ 109 Z 2 lit b) gelten, „sofern in diesem Gesetz nichts anderes bestimmt wird“, die Bestimmungen der Exekutionsordnung über einstweilige Verfügungen sinngemäß. Eine
    Verweisnorm: Bestimmt die StPO anderes, geht sie vor; sonst gilt die Exekutionsordnung sinngemäß. Nach RS0133579 gilt dabei etwa § 399 Abs 1 Z 3 EO für den Erlag (Sicherheitsleistung).
    * @key p115/abs4 -/
def anwendbaresRecht (drittverbotOderVeraeusserungsverbot : Bool) (stpoBestimmtAnderes : Wertung) : AnwendbaresRecht :=
  if !drittverbotOderVeraeusserungsverbot then .nichtGeregelt
  else match stpoBestimmtAnderes with
    | .ja => .stpoBestimmtAnderes
    | .nein => .exekutionsordnungSinngemaess
    | .offen => .offen

/-- Wozu die Beschlagnahme dient. -/
inductive Sicherungsziel where
  | verfall
  | erweiterterVerfall
  | beweis
  | privatrechtlicheAnsprueche
  | konfiskation
  | einziehung
  deriving DecidableEq, Repr

/-- § 115 Abs 5: In einem Beschluss, mit dem eine Beschlagnahme zur Sicherung einer Entscheidung auf Verfall (§ 20 StGB) oder erweiterten Verfall (§ 20b StGB) bewilligt wird, ist ein Geldbetrag zu bestimmen, in dem die für verfallen zu erklärenden Vermögenswerte Deckung finden
    (`besteht`); für andere Ziele sagt der Absatz nichts (`nichtGeregelt`). Die Höhe ist Ermessen des Gerichts (RS0134051).
    * @key p115/abs5 -/
def geldbetragZuBestimmen : Sicherungsziel → Ausgang
  | .verfall | .erweiterterVerfall => .besteht
  | _ => .nichtGeregelt

/-- § 115 Abs 6: Wenn und sobald die Voraussetzungen der Beschlagnahme nicht oder nicht mehr bestehen oder ein nach Abs 5 bestimmter Geldbetrag erlegt wird, ist die Beschlagnahme aufzuheben (`besteht`): bei Erlag immer, sonst, wenn die Voraussetzungen nicht (mehr) bestehen; bestehen sie,
    sagt der Absatz nichts (`nichtGeregelt`). Ein Erlag zählt nur, wenn er den Anforderungen von RS0133579 (Rechtssatz, nicht Gesetzestext) entspricht: Der Erleger hat die Sicherheit (allenfalls fremdfinanziert oder durch eine Bankgarantie) geleistet und weist sich darüber aus (§ 115 Abs 4 iVm § 399 Abs 1 Z 3 EO);
    ein Erlag durch Überweisung just der durch Drittverbot beschlagnahmten Forderung scheidet aus. Genügt der Erlag nicht, entscheiden allein die Voraussetzungen der Beschlagnahme.
    * @key p115/abs6 -/
def aufhebungspflicht (voraussetzungenBestehen : Wertung) (geldbetragErlegt sicherheitGeleistet sichDarueberAusgewiesen ueberweisungDerBeschlagnahmtenForderung : Bool) : Ausgang :=
  if geldbetragErlegt && sicherheitGeleistet && sichDarueberAusgewiesen && !ueberweisungDerBeschlagnahmtenForderung then .besteht else vonWertungHinreichend (Wertung.nicht voraussetzungenBestehen)

/-- § 115 Abs 6: Die Staatsanwaltschaft hebt die Beschlagnahme auf, nach dem Einbringen der Anklage das Gericht. Nach RS0133578 ist im Ermittlungsverfahren dafür die Staatsanwaltschaft zuständig.
    * @key p115/abs6 -/
def aufhebungDurch (anklageEingebracht : Bool) : Stelle := if anklageEingebracht then .gericht else .staatsanwaltschaft

/-- Beispiele zu § 115: Beschlagnahme zulässig bei einem Grund; ohne Sicherstellung nur bei Drittverbot; Antragsteller; Beschränkung auf Kopien; Recht der EO; Geldbetrag nur bei Verfall; Aufhebung bei Wegfall oder Erlag; Zuständigkeit für die Aufhebung. -/
theorem beschlagnahme_zulaessig_beispiele :
    beschlagnahmeZulaessig .ja .nein .nein true false = .besteht ∧ beschlagnahmeZulaessig .nein .nein .nein true false = .nichtGeregelt ∧
    beschlagnahmeZulaessig .nein .nein .offen true false = .offen ∧ beschlagnahmeZulaessig .nein .nein .ja false false = .nichtGeregelt ∧
    beschlagnahmeZulaessig .nein .nein .ja false true = .besteht ∧
    beschlagnahmeantrag .staatsanwaltschaft = .besteht ∧ beschlagnahmeantrag .betroffenePerson = .besteht ∧ beschlagnahmeantrag .andere = .nichtGeregelt ∧
    beschlagnahmeAusBeweisgruendenUnzulaessig true .ja .nein = .ausgeschlossen ∧ beschlagnahmeAusBeweisgruendenUnzulaessig true .ja .ja = .nichtGeregelt ∧
    beschlagnahmeAusBeweisgruendenUnzulaessig false .ja .nein = .nichtGeregelt ∧ beschlagnahmeAusBeweisgruendenUnzulaessig true .offen .nein = .offen ∧
    anwendbaresRecht true .nein = .exekutionsordnungSinngemaess ∧ anwendbaresRecht true .ja = .stpoBestimmtAnderes ∧ anwendbaresRecht false .nein = .nichtGeregelt ∧
    anwendbaresRecht true .offen = .offen ∧
    geldbetragZuBestimmen .verfall = .besteht ∧ geldbetragZuBestimmen .erweiterterVerfall = .besteht ∧ geldbetragZuBestimmen .beweis = .nichtGeregelt ∧
    geldbetragZuBestimmen .einziehung = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 6: Aufhebung bei Wegfall der Voraussetzungen, bei Erlag auch bei bestehenden Voraussetzungen, sonst nichts geregelt; der Erlag zählt nur mit geleisteter und ausgewiesener Sicherheit und nicht durch Überweisung der beschlagnahmten Forderung (RS0133579); Zuständigkeit. -/
theorem beschlagnahme_aufhebung_beispiele :
    aufhebungspflicht .nein false false false false = .besteht ∧ aufhebungspflicht .ja false false false false = .nichtGeregelt ∧ aufhebungspflicht .ja true true true false = .besteht ∧
    aufhebungspflicht .offen false false false false = .offen ∧ aufhebungspflicht .offen true true true false = .besteht ∧
    aufhebungspflicht .ja true false true false = .nichtGeregelt ∧ aufhebungspflicht .ja true true false false = .nichtGeregelt ∧ aufhebungspflicht .ja true true true true = .nichtGeregelt ∧
    aufhebungspflicht .nein true true true true = .besteht ∧
    aufhebungDurch false = .staatsanwaltschaft ∧ aufhebungDurch true = .gericht := by
  decide

/-! ## § 115a: Verwertung von Vermögenswerten -/

/-- § 115a Abs 1 Z 1: Über den Verfall oder den erweiterten Verfall kann nicht in einem Strafurteil oder selbstständigen Verfahren entschieden werden, weil der Beschuldigte oder ein Haftungsbeteiligter nicht ausgeforscht werden oder nicht vor Gericht gestellt werden kann
    (`nichtAusgeforschtOderNichtVorGericht`), und das Verfahren ist aus diesem Grund gemäß § 197 abzubrechen (`abbruchNachParagraph197`). Nach RS0133756 findet das Verwertungsverfahren erst statt, wenn das gerichtliche (aus Anlass eines Verfolgungsbegehrens oder über besonderen Antrag der Staatsanwaltschaft eingeleitete)
    Verfahren nach § 197 abgebrochen wurde; „Verfahren“ ist nur ein abgebrochenes Hauptverfahren oder selbstständiges Verfahren. Der Wortlaut sagt „Verfahren“, ohne Einschränkung: Die Lesart ist die Eingabe `nurGerichtlichesVerfahren` (`ja`: Rechtssatz, `nein`: Wortlaut, `offen`); `gerichtlichesVerfahren` sagt, ob das abgebrochene Verfahren ein
    Hauptverfahren oder selbstständiges Verfahren ist.
    * @key p115a/abs1/z1 -/
def verwertungsgrundZ1 (nichtAusgeforschtOderNichtVorGericht abbruchNachParagraph197 gerichtlichesVerfahren : Bool) (nurGerichtlichesVerfahren : Wertung) : Wertung :=
  if !(nichtAusgeforschtOderNichtVorGericht && abbruchNachParagraph197) then .nein
  else if gerichtlichesVerfahren then .ja
  else match nurGerichtlichesVerfahren with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- § 115a Abs 1 Z 2: Seit der Sicherstellung oder Beschlagnahme sind mindestens zwei Jahre vergangen und das Edikt über die bevorstehende Verwertung (§ 115b) war mindestens ein Jahr öffentlich bekannt gemacht (§ 115b Abs 2). Beides muss erfüllt sein (beides Tatsachen). Die
    Zeiträume sind Mindestdauern (Zeitablauf): Zwei Jahre sind vergangen, wenn der Tag zwei Jahre nach der Sicherstellung erreicht ist (`Datum.plusJahre`), ein Jahr ebenso seit dem Beginn der Bekanntmachung; sie rücken nicht nach § 84 Abs 1 Z 5 (keine Frist zur Vornahme einer Handlung; Lesart, siehe Wortlautfragen).
    * @key p115a/abs1/z2 -/
def verwertungsgrundZ2 (sicherstellungOderBeschlagnahme ediktBekanntgemachtSeit heute : { d : Datum // d.gueltig = true }) : Bool :=
  (sicherstellungOderBeschlagnahme.val.plusJahre 2).le heute.val && (ediktBekanntgemachtSeit.val.plusJahre 1).le heute.val

/-- § 115a Abs 1 Satz 1: Vermögenswerte, die nach § 110 Abs 1 Z 3 sichergestellt wurden oder deren Beschlagnahme nach § 115 Abs 1 Z 3 zulässig ist (`gegenstandNachZ3`), sind einzuziehen oder zu veräußern (Verwertung), „wenn“ Z 1 oder Z 2 erfüllt ist: hinreichende Gründe, ohne „nur“
    (Fehlen beider: `nichtGeregelt`).
    * @key p115a/abs1/satz1 -/
def verwertungVoraussetzung (gegenstandNachZ3 : Bool) (z1 z2 : Wertung) : Ausgang :=
  if !gegenstandNachZ3 then .nichtGeregelt else vonWertungHinreichend (Wertung.oder z1 z2)

/-- § 115a Abs 2 Satz 1 mit Z 1 und Z 2: Die Verwertung ist unzulässig, soweit und solange eine Person, die nicht im Verdacht steht, sich an der strafbaren Handlung beteiligt zu haben, ein Recht auf den Vermögenswert glaubhaft gemacht hat (Z 1), oder der Vermögenswert gerichtlich gepfändet ist (Z 2):
    ein hinreichender Grund des Verbots (`ausgeschlossen`); sonst sagt der Absatz nichts (`nichtGeregelt`).
    * @key p115a/abs2/satz1
    * @key p115a/abs2/z1
    * @key p115a/abs2/z2 -/
def verwertungUnzulaessig (unverdaechtigeHatRechtGlaubhaftGemacht gerichtlichGepfaendet : Wertung) : Ausgang :=
  vonWertungVerbot (Wertung.oder unverdaechtigeHatRechtGlaubhaftGemacht gerichtlichGepfaendet)

/-- Das Ergebnis der Prüfung der Verwertung: Ein feststehendes Verbot nach Abs 2 geht vor (`ausgeschlossen`); ist das Verbot offen, ist auch eine erfüllte Voraussetzung nur `offen`; sonst gilt das Ergebnis nach Abs 1.
    * @key p115a/abs1/satz1
    * @key p115a/abs2/satz1 -/
def verwertungErgebnis (voraussetzung verbot : Ausgang) : Ausgang :=
  if verbot = .ausgeschlossen then .ausgeschlossen else if verbot = .offen && voraussetzung = .besteht then .offen else voraussetzung

/-- § 115a Abs 3: Über die Verwertung hat das Gericht auf Antrag der Staatsanwaltschaft, gegebenenfalls zugleich mit der Beschlagnahme, zu entscheiden: Das Gericht entscheidet auf Antrag der Staatsanwaltschaft (`besteht`); ohne Antrag sagt der Absatz nichts (`nichtGeregelt`).
    * @key p115a/abs3 -/
def gerichtEntscheidetUeberVerwertung (antragDerStaatsanwaltschaft : Bool) : Ausgang := if antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- Beispiele zu § 115a: Z 1 mit Lesart (Hauptverfahren oder selbstständiges Verfahren genügt nach beiden, ein anderes nur nach dem Wortlaut); Z 2 an den Jahrestagen (zwei Jahre ab Sicherstellung 10. Dezember 2024, ein Jahr Edikt ab 10. Dezember 2025: erfüllt am 10. Dezember 2026, einen Tag vorher nicht);
    das Verbot geht vor; der Antrag der Staatsanwaltschaft. -/
theorem beschlagnahme_verwertung_beispiele :
    verwertungsgrundZ1 true true true .ja = .ja ∧ verwertungsgrundZ1 true true false .ja = .nein ∧ verwertungsgrundZ1 true true false .nein = .ja ∧
    verwertungsgrundZ1 true true false .offen = .offen ∧ verwertungsgrundZ1 true false true .nein = .nein ∧ verwertungsgrundZ1 false true true .nein = .nein ∧
    verwertungsgrundZ2 ⟨⟨2024, 12, 10⟩, by decide⟩ ⟨⟨2025, 12, 10⟩, by decide⟩ ⟨⟨2026, 12, 10⟩, by decide⟩ = true ∧
    verwertungsgrundZ2 ⟨⟨2024, 12, 10⟩, by decide⟩ ⟨⟨2025, 12, 10⟩, by decide⟩ ⟨⟨2026, 12, 9⟩, by decide⟩ = false ∧
    verwertungsgrundZ2 ⟨⟨2024, 12, 10⟩, by decide⟩ ⟨⟨2025, 12, 11⟩, by decide⟩ ⟨⟨2026, 12, 10⟩, by decide⟩ = false ∧
    verwertungsgrundZ2 ⟨⟨2025, 6, 10⟩, by decide⟩ ⟨⟨2025, 6, 10⟩, by decide⟩ ⟨⟨2026, 12, 10⟩, by decide⟩ = false ∧
    verwertungVoraussetzung true .ja .nein = .besteht ∧ verwertungVoraussetzung true .nein .ja = .besteht ∧ verwertungVoraussetzung true .nein .nein = .nichtGeregelt ∧
    verwertungVoraussetzung true .nein .offen = .offen ∧ verwertungVoraussetzung false .ja .ja = .nichtGeregelt ∧
    verwertungUnzulaessig .ja .nein = .ausgeschlossen ∧ verwertungUnzulaessig .nein .ja = .ausgeschlossen ∧ verwertungUnzulaessig .nein .nein = .nichtGeregelt ∧
    verwertungUnzulaessig .offen .ja = .ausgeschlossen ∧ verwertungUnzulaessig .offen .nein = .offen ∧
    verwertungErgebnis .besteht .ausgeschlossen = .ausgeschlossen ∧ verwertungErgebnis .besteht .nichtGeregelt = .besteht ∧ verwertungErgebnis .besteht .offen = .offen ∧ verwertungErgebnis .nichtGeregelt .offen = .nichtGeregelt ∧
    gerichtEntscheidetUeberVerwertung true = .besteht ∧ gerichtEntscheidetUeberVerwertung false = .nichtGeregelt := by
  decide +kernel

/-- Befund: Ein feststehendes Verbot nach Abs 2 schlägt jede Voraussetzung nach Abs 1, auch eine erfüllte oder offene. -/
theorem verbot_schlaegt_voraussetzung (v : Ausgang) : verwertungErgebnis v .ausgeschlossen = .ausgeschlossen := by
  simp [verwertungErgebnis]

/-- Beispiele zum Vorrang des Verbots: Für jede der vier Voraussetzungen ist ein feststehendes Verbot `ausgeschlossen`; ein offenes Verbot macht nur eine erfüllte Voraussetzung `offen`; ohne Verbot gilt die Voraussetzung. Diese Einzelfälle binden die Definition an jedem Zweig (ein Weglassen des Verbotszweigs oder ein anderes Ergebnis im Verbotszweig bricht sie). -/
theorem verbot_schlaegt_voraussetzung_beispiele :
    verwertungErgebnis .besteht .ausgeschlossen = .ausgeschlossen ∧ verwertungErgebnis .offen .ausgeschlossen = .ausgeschlossen ∧
    verwertungErgebnis .nichtGeregelt .ausgeschlossen = .ausgeschlossen ∧ verwertungErgebnis .ausgeschlossen .ausgeschlossen = .ausgeschlossen ∧
    verwertungErgebnis .besteht .offen = .offen ∧ verwertungErgebnis .nichtGeregelt .offen = .nichtGeregelt ∧ verwertungErgebnis .offen .offen = .offen ∧
    verwertungErgebnis .ausgeschlossen .offen = .ausgeschlossen ∧
    verwertungErgebnis .besteht .nichtGeregelt = .besteht ∧ verwertungErgebnis .offen .nichtGeregelt = .offen ∧ verwertungErgebnis .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧
    verwertungErgebnis .ausgeschlossen .besteht = .ausgeschlossen ∧ verwertungErgebnis .besteht .besteht = .besteht := by
  decide

end AustrianLawLean.StPO.Beschlagnahme
