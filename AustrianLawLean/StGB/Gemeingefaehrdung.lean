import AustrianLawLean.StGB.GefahrRahmen

/-!
# Gemeingefährdung durch Kernenergie, Sprengmittel und anderes (§§ 170 bis 177 und § 187 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 170 (`NOR40173672`), § 171 (`NOR12029717`), § 172 (`NOR40173673`),
§ 173 (`NOR12029719`), § 174 (`NOR40173674`), § 175 (`NOR12029721`), § 176 (`NOR12029722`), § 177 (`NOR40173675`),
§ 187 (`NOR12029736`). Keine kundgemachte künftige Fassung gelesen.

Die Brandstiftung (§ 169, Paket 4) ist hier nur ein Verweis: Wo § 170 auf „eine der im § 169 mit Strafe bedrohten Taten“ verweist, ist das
Ergebnis der Prüfung dieser Taten ein Parameter (`FahrlaessigeFeuersbrunst.tat169`); die Strafdrohungen des § 169 Abs 3 (Folgen) gelten
für §§ 171, 173, 176 durch Verweis (Abs 2) und sind hier als Stufenrahmen `vorsatzFolgen` nachgebildet (fünf bis fünfzehn Jahre, zehn bis
zwanzig Jahre). Der Wortlaut des § 169 gehört nicht zu diesem Modul und ist hier nicht zitiert.

Zitate:
* **§ 170 Abs 1:** „Wer eine der im § 169 mit Strafe bedrohten Taten fahrlässig begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 170 Abs 2:** „Hat die Tat den Tod eines Menschen oder schwere Körperverletzungen (§ 84 Abs. 1) einer größeren Zahl von Menschen zur Folge oder sind durch die Tat viele Menschen in Not versetzt worden, so ist der Täter mit Freiheitsstrafe bis zu drei Jahren, hat sie aber den Tod einer größeren Zahl von Menschen nach sich gezogen, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 171 Abs 1:** „Wer bewirkt, daß durch freiwerdende Kernenergie oder sonst durch ionisierende Strahlen eine Gefahr für Leib oder Leben (§ 89) eines anderen oder für fremdes Eigentum in großem Ausmaß entsteht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 171 Abs 2:** „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 172 Abs 1:** „Wer die im § 171 mit Strafe bedrohte Handlung fahrlässig begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 172 Abs 2:** „Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 173 Abs 1:** „Wer einen Sprengstoff als Sprengmittel zur Explosion bringt und dadurch eine Gefahr für Leib oder Leben (§ 89) eines anderen oder für fremdes Eigentum in großem Ausmaß herbeiführt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 173 Abs 2:** „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 174 Abs 1:** „Wer die im § 173 mit Strafe bedrohte Handlung fahrlässig begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 174 Abs 2:** „Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 175 Abs 1:** „Wer in der Absicht, sich oder einem anderen die Begehung einer nach § 171 oder § 173 mit Strafe bedrohten, wenn auch noch nicht bestimmten Handlung zu ermöglichen, einen Kernbrennstoff, einen radioaktiven Stoff, einen Sprengstoff, einen Bestandteil eines Sprengstoffs oder eine zur Herstellung oder Benutzung eines dieser Stoffe erforderliche Vorrichtung anfertigt, erwirbt oder besitzt, oder einen solchen Stoff einem anderen überläßt, von dem er weiß (§ 5 Abs. 3), daß er ihn zur Vorbereitung einer der genannten mit Strafe bedrohten Handlungen erwirbt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 175 Abs 2:** „Der Täter ist nicht zu bestrafen, wenn er freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, den Gegenstand der Behörde übergibt, es ihr ermöglicht, des Gegenstands habhaft zu werden, oder sonst die Gefahr beseitigt, daß von dem Gegenstand zur Begehung einer nach § 171 oder § 173 mit Strafe bedrohten Handlung Gebrauch gemacht wird.“
* **§ 176 Abs 1:** „Wer anders als durch eine der in den §§ 169, 171 und 173 mit Strafe bedrohten Handlungen eine Gefahr für Leib oder Leben (§ 89) einer größeren Zahl von Menschen oder für fremdes Eigentum in großem Ausmaß herbeiführt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 176 Abs 2:** „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 177 Abs 1:** „Wer anders als durch eine der in den §§ 170, 172 und 174 mit Strafe bedrohten Handlungen fahrlässig eine Gefahr für Leib oder Leben (§ 89) einer größeren Zahl von Menschen oder für fremdes Eigentum in großem Ausmaß herbeiführt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 177 Abs 2:** „Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 187:** „Wer eine Maßnahme, die zur Abwendung einer gegenwärtigen Gefahr für Leib oder Leben (§ 89) einer größeren Zahl von Menschen oder für fremdes Eigentum in großem Ausmaß notwendig ist, vereitelt oder erschwert, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 170 (7 Treffer), § 171 (0), § 172 (0), § 173 (10), § 174 (5), § 175 (4),
§ 176 (16 Treffer, zehn gelesen, die übrigen nicht), § 177 (18 Treffer, zehn gelesen, die übrigen nicht), § 187 (0). Nicht abgefragt: VwGH und VfGH. Eingeordnet:

* § 170, OGH **RS0095009** (`ECLI:AT:OGH0002:1991:RS0095009`): »Die zur Erfüllung des Tatbestandes der fahrlässigen Herbeiführung einer Feuersbrunst nach § 170 Abs 1 StGB erforderliche Fahrlässigkeit muß sich nicht auf die ganze Tat erstrecken. Der Täter muß demnach nicht sowohl hinsichtlich der Tatausführung als auch hinsichtlich der Herbeiführung der Gefährdung fahrlässig gehandelt haben; Fahrlässigkeit bloß hinsichtlich der Herbeiführung der Gefährdung genügt.« Dazu **RS0095001** (`ECLI:AT:OGH0002:1977:RS0095001`): »Dieses Delikt liegt auch dann vor, wenn die Tathandlung vorsätzlich gesetzt, die Gefährdung (in Richtung einer Feuersbrunst) aber nur fahrlässig herbeigeführt wurde.« und **RS0095003** (`ECLI:AT:OGH0002:1978:RS0095003`): »Auch eine vorsätzliche Tathandlung (hier: Sachbeschädigung nach §§ 125, 126 StGB), deren fahrlässig zu verantwortende Folge eine Feuersbrunst ist, begründet § 170 StGB.«
  Das ist die Lesart `Lesart.nurGefahr` (Fahrlässigkeit hinsichtlich der Gefahr genügt); der Wortlaut „fahrlässig begeht“ lässt offen, ob sie sich auf die ganze Tat erstrecken muss (`Lesart.ganzeTat`). Die Rechtssätze entscheiden für `nurGefahr`.
* § 170, OGH **RS0095006** (`ECLI:AT:OGH0002:1975:RS0095006`): »Wurde fahrlässig an fremden Eigentum eine Feuersbrunst verursacht (§ 169 Abs 1 StGB), bedarf es zur Verwirklichung des Tatbestands nach § 170 StGB nicht (zusätzlich) des Eintritts einer Gefahr für Leib oder Leben oder für das Eigentum eines Dritten in größerem Ausmaß (§ 169 Abs 2 StGB).« Das trägt `FahrlaessigeFeuersbrunst.tat169`: § 169 Abs 1 genügt, § 169 Abs 2 wird nicht zusätzlich verlangt.
* § 170, OGH **RS0125456** (`ECLI:AT:OGH0002:2009:RS0125456`) und **RS0093333** (`ECLI:AT:OGH0002:1978:RS0093333`) betreffen die Konkurrenz mit der Sachbeschädigung (nicht modelliert). **RS0022963** (7Ob566/78, Zivilrecht, Rechtswidrigkeitszusammenhang bei der Brandbekämpfung) trägt nichts zu den Tatbeständen bei und ist nicht verwertet.
* § 173, OGH **RS0095028** (`ECLI:AT:OGH0002:1994:RS0095028`): »Das Verbrechen nach § 173 Abs 1 StGB ist ein konkretes Gefährdungsdelikt.« Das trägt die Gefahr als Tatbestandsmerkmal (`GefahrEinzel.vorhanden`).
* § 173, OGH **RS0090141** (`ECLI:AT:OGH0002:1981:RS0090141`): »§ 173 StGB verlangt einen doppelten Vorsatz, der zum einen auf das Verursachen einer Explosion und zum anderen auf die Herbeiführung einer daraus resultierenden Gefahr gerichtet sein muß. Bleiben bei einer Tatbegehung mit einem derartigen Vorsatz die Explosion oder auch nur der Eintritt der konkreten Gefahrenlage aus, ist die Tat bloß versucht; wird dagegen die vorerwähnte Gefahr oder schon die Explosion nur fahrlässig herbeigeführt, liegt fahrlässige Gefährdung durch Sprengmittel (§ 174 StGB) vor.« Das trägt `vorsaetzlich173` mit zwei Vorsätzen und die Abgrenzung zu § 174 (`ohne_gefahrvorsatz_faellt_auf_174`).
* § 173, OGH **RS0095019** (`ECLI:AT:OGH0002:1979:RS0095019`): »Sprengstoff ist jeder Körper, der unter plötzlicher Veränderung seines Aggregatzustandes sein Volumen bedeutend vergrößert und durch die Gewalt des dadurch erzeugten Stoßes entgegenstehende Körper wegzuschleudern oder zu zertrümmern vermag.« **RS0095011** (`ECLI:AT:OGH0002:1979:RS0095011`): »Die tatsächliche Explosion weist einen Sprengstoff als solchen aus.« **RS0095013** (`ECLI:AT:OGH0002:1979:RS0095013`): »Die einzelnen Bestandteile eines Sprengstoffs müssen selbst nicht auch schon Sprengstoff sein.« Sie erklären das Merkmal `Sprengmittel.sprengstoff` (Wertung, hier nicht entschieden).
* § 173, OGH **RS0092822** (`ECLI:AT:OGH0002:1976:RS0092822`): »Es genügt die einen anderen treffende Gefahr.« (in `GefahrEinzel`: die Gefahr für einen anderen genügt). **RS0095024** (`ECLI:AT:OGH0002:1978:RS0095024`) nennt ein Beispiel (15 kg Donarit, Fenster eines Gebäudes), **RS0093308** (`ECLI:AT:OGH0002:1980:RS0093308`) die Abgrenzung zur Sachbeschädigung, **RS0091548** (`ECLI:AT:OGH0002:1981:RS0091548`) die Beweggründe (Strafzumessung); keiner entscheidet ein Merkmal, sie sind nicht modelliert.
* § 174, OGH **RS0095036** (`ECLI:AT:OGH0002:1979:RS0095036`): »Die Gefährdung darf zwar nur von der Fahrlässigkeit umfaßt sein, die Tathandlung aber kann vorsätzlich oder fahrlässig gesetzt worden sein.« **RS0095030** (`ECLI:AT:OGH0002:1979:RS0095030`): »Fahrlässiges Nichterkennen der Sprengstoffeigenschaft genügt für § 174 StGB.« Beide stützen `Lesart.nurGefahr` für § 174. **RS0089072** (`ECLI:AT:OGH0002:1980:RS0089072`), **RS0095016** (`ECLI:AT:OGH0002:1979:RS0095016`) und **RS0092341** (`ECLI:AT:OGH0002:1978:RS0092341`) sind Einzelfälle und die Konkurrenz mit § 88 (nicht modelliert).
* § 175, OGH **RS0095045** (`ECLI:AT:OGH0002:1978:RS0095045`): »Ein bloßes (freiwilliges und ernstliches) Bemühen die Gefahr zu beseitigen erfüllt nicht § 175 Abs 2 StGB.« Das trägt `aufhebung175`: nur die tatsächliche Beseitigung der Gefahr zählt.
* § 175, OGH **RS0095040** (`ECLI:AT:OGH0002:1978:RS0095040`): »Es genügt, wenn die Absicht (§ 5 Abs 2 StGB) auch nur die Vorbereitung einzelner noch unbestimmter Taten erfaßt.« **RS0095047** (`ECLI:AT:OGH0002:1978:RS0095047`): »Unter "Gegenstand" ist das Deliktsobjekt (zB der Sprengstoff) zu verstehen.« **RS0095052** (`ECLI:AT:OGH0002:1989:RS0095052`): »§ 175 StGB tritt als Vorbereitungsdelikt dann zurück, wenn das Verhalten des Täters als Beteiligung an der Verwirklichung eines die materielle Vollendung pönalisierenden Deliktstypus (hier: § 173 StGB) strafbar ist.« (Subsidiarität; nicht modelliert).
* § 176, OGH **RS0118702** (`ECLI:AT:OGH0002:2004:RS0118702`): »Eine konkrete Gemeingefährdung setzt voraus, dass die größere Zahl von Personen gleichzeitig in den Gefahrenradius gerät, eine kumulative Verletzungsmöglichkeit vorliegt und der Vorsatz die konkrete Gemeingefährdung, das heißt die Herbeiführung eines solchen Sachverhaltes umfasst. Der Täter muss die Gefährdung einer größeren Anzahl von Personen zumindest ernstlich für möglich halten und sich damit abfinden. Ob der Täter diese gefährdeten Personen wahrgenommen hat oder hätte wahrnehmen können, ist nicht Voraussetzung der Deliktsverwirklichung.« Das trägt `GefahrMehrere` und den Vorsatz auf die Gefahr (`vorsaetzlich176`).
* § 176, OGH **RS0095067** (`ECLI:AT:OGH0002:1988:RS0095067`): »Zur Tatbestandsverwirklichung ist die Herbeiführung einer konkreten Gemeingefahr erforderlich. Konkret ist die Gemeingefahr dann, wenn diese nicht bloß allgemein, sondern auch und gerade im besonderen Fall die Möglichkeit des schädlichen Erfolges besorgen läßt.« und **RS0119773** (`ECLI:AT:OGH0002:2005:RS0119773`): »Die von § 89 StGB geforderte Gefährdung setzt eine Situation voraus, die nicht bloß allgemein, sondern auch und gerade im besonderen Fall die Möglichkeit eines schädigenden Ereignisses für das Leben, die Gesundheit oder körperliche Sicherheit einer vom Täter verschiedenen Person besorgen lässt. Für das Gefahrenurteil, auf dem der Gefährdungsbegriff aufbaut, kommt es auf denjenigen Zeitpunkt an, in dem sich die betroffene Person im Wirkungsbereich des vorausgesetzten gefährlichen Verhaltens befindet. Eine konkrete Gefährdung ist grundsätzlich anzunehmen, wenn ein sachkundiger Beobachter, der zur Zeit des Ablaufs des zu beurteilenden Geschehens am Standort des Betroffenen postiert zu denken ist, eine Beeinträchtigung eben dieses Betroffenen an Leib oder Leben ernstlich für möglich hält. Ein außergewöhnlich hoher Wahrscheinlichkeitsgrad für den Eintritt des Gefährdungserfolgs ist dabei nicht erforderlich, sondern es genügt die ernst zu nehmende Möglichkeit der Beeinträchtigung.« Das ist der Gefahrenbegriff der Gefahrwertungen (konkret, ernstlich möglich).
* § 176, OGH **RS0133113** (`ECLI:AT:OGH0002:2020:RS0133113`): »Bei § 176 StGB handelt es sich nicht um einen verwaltungsakzessorischen Tatbestand. Strafbarkeit hängt daher nicht von der Verletzung verwaltungsrechtlicher Vorschriften ab, genug daran, dass durch das (sozial‑inadäquate) Handeln die vom Tatbestand verlangte Gefahrenlage geschaffen wird.« Deshalb hat `Gemeingefahr` kein Merkmal der Verletzung von Verwaltungsvorschriften.
* § 176, OGH **RS0112558** (`ECLI:AT:OGH0002:1999:RS0112558`): »Bei dem als Erfolgsdelikt konstruierten Verbrechen nach § 176 Abs 1 StGB muß zwischen der auf Herbeiführung einer konkreten Gefahr für Leib oder Leben einer größeren Zahl von Menschen oder für fremdes Eigentum in großem Ausmaß gerichteten Tathandlung und dem dadurch bewirkten Gemeingefährdungserfolg unterschieden werden. Zur Strafbarkeit ist erforderlich, daß ein für die genannten Rechtsgüter sozialinadäquat gefährliches Täterverhalten von einem auch auf den Gefährdungserfolg bezogenen Vorsatz getragen ist. Erst wenn und sobald dieser Erfolg auf objektiv zurechenbare Weise eintritt, ist das Delikt vollendet.« **RS0131637** (`ECLI:AT:OGH0002:2017:RS0131637`): »Auch das Intensivieren, das zeitliche Verlängern oder das räumliche Vergrößern einer bereits bestehenden Gemeingefahr ist tatbildliches Herbeiführen einer (neuen) Gefahr. In letzterem Fall ist allerdings erforderlich, dass der Gefahrenbereich in Bezug auf Objekte im (für sich) vom Tatbild umschriebenen Ausmaß erweitert wird.« **RS0089971** (`ECLI:AT:OGH0002:1987:RS0089971`): »Ein im Ausströmen-Lassen von Erdgas in einer (fremden) Wohnung bestehender Versuch der vorsätzlichen Gemeingefährdung ist nicht absolut untauglich.« **RS0112519** (`ECLI:AT:OGH0002:1999:RS0112519`): »Das Befahren der falschen Richtungsfahrbahn einer Autobahn ("Geisterfahrer") schafft - von Ausnahmefällen atypisch geringen Verkehrsaufkommens abgesehen - eine Leib oder Leben einer größeren Zahl von Verkehrsteilnehmern gefährdende Verkehrslage (Gefahr einer Massenkarambolage wegen Fahrstrecke von zirka 3 km und Wendemanöver, wobei mindestens 20 Personen konkret gefährdet wurden).« **RS0095075** (`ECLI:AT:OGH0002:1988:RS0095075`): »Es kann nicht zweifelhaft sein, daß ein Hinunterwerfen von Pflastersteinen auf nebeneinander in aufgelockerten Kolonnen (drei Fahrstreifen) mit einer Geschwindigkeit von ca 80 km/h fahrende Fahrzeuge eine aktuelle, tatsächlich zum Tragen gekommene Gefahrensituation der im § 176 StGB umschriebenen Art herbeiführte.« **RS0108875** (`ECLI:AT:OGH0002:1997:RS0108875`): »Es entspricht nicht dem Gesetz, daß ein "Geisterfahrerunfall" geradezu typisch das Vergehen der fahrlässigen Gemeingefährdung nach § 177 Abs 1 StGB darstelle, sondern es ist in jedem einzelnen Fall die subjektive Tatseite genau zu prüfen und die rechtliche Subsumtion vorzunehmen.« Einzelfälle und Auslegungsbeispiele; der Erfolg ist ein Gefahrerfolg (keine eigene Modellierung), die Beispiele sind keine Rechenregeln.
* § 177, OGH **RS0134838** (`ECLI:AT:OGH0002:2024:RS0134838`): »§ 89 StGB wird durch das Vergehen der fahrlässigen Gemeingefährdung nach § 177 Abs 1 StGB, das aufgrund des größeren Gefährdungsumfangs durch eine intensivere Rechtsgutbeeinträchtigung gekennzeichnet ist, verdrängt (stillschweigende Subsidiarität).« **RS0134839** (`ECLI:AT:OGH0002:2024:RS0134839`): »Echte Idealkonkurrenz von § 177 Abs 1 StGB und § 88 Abs 3 StGB ist möglich (gegenteilig zur Rechtslage vor BGBl I 2015/112 RIS-Justiz RS0106575).« **RS0106575** (`ECLI:AT:OGH0002:1997:RS0106575`): »Die Tatbestände der fahrlässigen Gemeingefährdung und der fahrlässigen Körperverletzung unter besonders gefährlichen Verhältnissen (§ 81 Z 1 StGB) können nicht echt konkurrieren; diese Tatbestände schließen einander aus.« Die Konkurrenzfragen sind nicht modelliert; der Widerspruch der beiden zuletzt genannten steht in den Spannungen.
* § 177, OGH **RS0094935** (`ECLI:AT:OGH0002:1979:RS0094935`): »"Gefahr für das Eigentum eines Dritten in großem Ausmaß verlangt eine drohende Schädigung im Mindestausmaß von ca einhunderttausend Schilling.« Eine Umrechnung in Euro nimmt das Modell nicht vor (die Rechtsprechung sagt „ca“, Fassung des Rechtssatzes in Schilling); „in großem Ausmaß“ bleibt Wertung (`GefahrEinzel.fremdesEigentumGross`).
* § 177, **RS0092724** (`ECLI:AT:OGH0002:1988:RS0092724`), **RS0092269** (`ECLI:AT:OGH0002:1975:RS0092269`) und OLG **RI0000007** (`ECLI:AT:OLG0819:1993:RI0000007`) betreffen Konkurrenz und einen Einzelfall (nicht modelliert).

## Spannungen

**Rechtssätze untereinander (§ 177, Konkurrenz):**
* RS0106575 sagt, fahrlässige Gemeingefährdung und fahrlässige Körperverletzung unter besonders gefährlichen Verhältnissen könnten nicht echt konkurrieren; RS0134839 nennt echte Idealkonkurrenz von § 177 Abs 1 und § 88 Abs 3 möglich und weist selbst auf die geänderte Rechtslage seit BGBl I 2015/112 hin. Das Modell regelt keine Konkurrenz, die beiden Sätze stehen nebeneinander.

## Befunde

* **Folgen schlagen den Rahmen, offene Folgen lassen ihn offen (`beurteile_folgen_offen`):** Steht der Tatbestand fest und ist die Folgenstufe offen, ist der Ausgang offen, nicht der Grundrahmen. Ein feststehender Mangel des Tatbestands schlägt offene Folgen (`beurteile_nein_schlaegt_folgen`).
* **Fahrlässig nie strenger als vorsätzlich, in jeder Stufe (`fahrlaessig_nie_strenger`):** Die Rahmen der Folgenstufen für Fahrlässigkeit (§ 170 Abs 2) liegen in der Obergrenze unter denen für Vorsatz (§ 169 Abs 3).
* **Verbrechen und Vergehen (§ 17):** §§ 171, 173 und 176 sind Verbrechen (Höchststrafe zehn Jahre), die fahrlässigen Gegenstücke und § 187 sind Vergehen; § 187 liegt mit „bis zu drei Jahren“ genau auf der Grenze (`verbrechen_oder_vergehen`).
* **Doppelter Vorsatz bei § 173 (`doppelter_vorsatz_noetig`)** und die Abgrenzung zu § 174 (`ohne_gefahrvorsatz_faellt_auf_174`): Fehlt der Vorsatz auf die Gefahr, ist § 173 nicht erfüllt, aber nicht „straflos“: § 174 kann erfüllt sein.
* **Lesarten (`lesarten_weichen_ab_gdw`, `lesart175_gleich`):** Zwei Wortlautfragen sind als Parameter modelliert und entschieden: Fahrlässigkeit bei der ganzen Tat oder nur bei der Gefahr (§§ 170, 172, 174, 177) und die Reichweite der Absicht in § 175 Abs 1.
* **Annahmen:** Alle Merkmale, die der Wortlaut oder die Rechtsprechung offen lassen (Gefahr, Ausmaß, Sprengstoff, Vorsatz, Fahrlässigkeit, die einzelnen Folgen), sind Wertungen des Aufrufers (Voreinstellung `offen`); das Modell entscheidet sie nicht. „Tod eines Menschen“ genügt für die erste Folgenstufe (Lesart des Wortlauts: „den Tod eines Menschen oder schwere Körperverletzungen […] einer größeren Zahl von Menschen“), „einer größeren Zahl“ bezieht sich in dieser Lesart nur auf die schweren Körperverletzungen. Verbrechensbegriff und Fahrlässigkeitsmaßstab des Allgemeinen Teils sind nicht nachgebildet.

## Nicht modelliert

* Versuch (§ 15), Beteiligung, Konkurrenzen (vor allem mit §§ 88, 89, 125 ff, 169), Strafzumessung, Verjährung (§ 57), die Begriffe „Leib oder Leben (§ 89)“ und „Behörde (§ 151 Abs 3)“, „Absicht (§ 5 Abs 2)“, „weiß (§ 5 Abs 3)“ im Einzelnen (sie bleiben Wertungen).
* @nicht-modelliert p175/abs1: die Aufzählung der Gegenstände (Kernbrennstoff, radioaktiver Stoff, Sprengstoff, Bestandteil, Vorrichtung); die Gegenstandsart steckt in den Wertungen `anfertigenErwerbenBesitzen` und `ueberlassenAnWissenden` der Struktur `Vorbereitung`; das Modell unterscheidet die Gegenstände nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 170–177, 187 StGB (Feuersbrunst fahrlässig, Kernenergie, Sprengmittel, Vorbereitung, Gemeingefährdung, Hinderung der Bekämpfung; Folgenstufen, Lesarten zur Fahrlässigkeit und zur Absicht), OGH RS0095009, RS0090141, RS0118702, RS0112558, RS0134839 | `fahrlaessig_nie_strenger`, `lesarten_weichen_ab_gdw`, `doppelter_vorsatz_noetig`, `ohne_gefahrvorsatz_faellt_auf_174`, `lesart175_gleich`, `aufhebung175_nur_mit_erfolg`, `besondere_handlung_schliesst_176_aus`, `uebersteigt50000_grenze`

namespace AustrianLawLean.StGB.Gemeingefaehrdung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis)
open AustrianLawLean.StGB.AllgemeinerTeil (Deliktsart deliktsart)

/-! ## Folgen der Tat und Stufenrahmen -/

/-- Die Folgen einer Tat, an die §§ 170 Abs 2 und 169 Abs 3 StGB höhere Strafdrohungen knüpfen. Alle Felder sind Wertungen
    des Aufrufers (Voreinstellung `offen`). -/
structure Folgen where
  /-- Tod eines Menschen. -/
  todEinesMenschen : Wertung := .offen
  /-- Schwere Körperverletzungen (§ 84 Abs 1) einer größeren Zahl von Menschen. -/
  schwereKvGroesserZahl : Wertung := .offen
  /-- Viele Menschen sind in Not versetzt worden. -/
  vieleInNot : Wertung := .offen
  /-- Tod einer größeren Zahl von Menschen. -/
  todGroesserZahl : Wertung := .offen
  deriving DecidableEq, Repr

/-- Stufe der Folgen: keine besondere Folge, die erste oder die zweite (Tod einer größeren Zahl) Folgenstufe. -/
inductive Stufe where
  | grund
  | erste
  | zweite
  deriving DecidableEq, Repr

/-- Keine der Folgen ist eingetreten (ausdrücklich gesetzt, nie als stille Voreinstellung). -/
def keineFolgen : Folgen := ⟨.nein, .nein, .nein, .nein⟩

/-- Die erste Folgenstufe: Tod eines Menschen oder schwere Körperverletzungen einer größeren Zahl oder viele in Not. -/
def Folgen.erste (f : Folgen) : Wertung :=
  oder (oder f.todEinesMenschen f.schwereKvGroesserZahl) f.vieleInNot

/-- Wahl zwischen drei Stufen nach zwei Wertungen: Die zweite (strengste) Stufe geht der ersten vor; ist die zweite Voraussetzung
    offen, bleibt die Stufe offen (auch bei feststehender erster). `none` heißt offen. -/
def stufeNach (zweite erste : Wertung) : Option Stufe :=
  match zweite with
  | .ja => some .zweite
  | .offen => none
  | .nein =>
    match erste with
    | .ja => some .erste
    | .nein => some .grund
    | .offen => none

/-- Die Stufe der Folgen; `none` heißt offen. -/
def Folgen.stufe (f : Folgen) : Option Stufe := stufeNach f.todGroesserZahl f.erste

/-- Strafrahmen der drei Folgenstufen einer Norm. -/
structure Stufenrahmen where
  grund : Rahmen
  erste : Rahmen
  zweite : Rahmen
  deriving DecidableEq, Repr

/-- Der Rahmen einer Stufe. -/
def Stufenrahmen.fuer (s : Stufenrahmen) : Stufe → Rahmen
  | .grund => s.grund
  | .erste => s.erste
  | .zweite => s.zweite

/-- Prüfausgang mit Stufe: Der Tatbestand `w` entscheidet zuerst (`nein` schlägt eine offene Stufe); ist er `ja` und die Stufe
    bestimmt, gilt der Rahmen der Stufe, sonst ist der Ausgang offen. -/
def Stufenrahmen.beurteileStufe (s : Stufenrahmen) (w : Wertung) (st : Option Stufe) : Ergebnis :=
  match w with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match st with
    | some st => .strafbar (s.fuer st)
    | none => .offen

/-- Prüfausgang mit Folgen (§ 170 Abs 2, § 169 Abs 3): `beurteileStufe` mit der Stufe der Folgen. -/
def Stufenrahmen.beurteile (s : Stufenrahmen) (w : Wertung) (f : Folgen) : Ergebnis :=
  s.beurteileStufe w f.stufe

/-- Wahl des Rahmens aus Stufen, **von der strengsten zur mildesten** geordnet: Die erste erfüllte (`ja`) Stufe bestimmt den Rahmen;
    ist eine strengere Stufe offen, bevor eine erfüllte gefunden ist, bleibt das Ergebnis offen (`none`); sind alle Stufen `nein`,
    gilt der Grundrahmen. -/
def waehleStufe (grund : Rahmen) : List (Wertung × Rahmen) → Option Rahmen
  | [] => some grund
  | (w, r) :: rest =>
    match w with
    | .ja => some r
    | .offen => none
    | .nein => waehleStufe grund rest

/-- Prüfausgang mit gewählter Stufe: Tatbestand `w` zuerst, dann die Wahl des Rahmens (offen, wenn die Wahl offen ist). -/
def beurteileWahl (w : Wertung) (r : Option Rahmen) : Ergebnis :=
  match w with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match r with
    | some r => .strafbar r
    | none => .offen

/-- Vorsätzlich: Grundrahmen „von einem bis zu zehn Jahren“ (§§ 171 Abs 1, 173 Abs 1, 176 Abs 1) und die Folgen nach § 169 Abs 3, auf
    die §§ 171 Abs 2, 173 Abs 2 und 176 Abs 2 verweisen: fünf bis fünfzehn Jahre, bei Tod einer größeren Zahl zehn bis zwanzig Jahre. -/
def vorsatzFolgen : Stufenrahmen :=
  ⟨Rahmen.vonBis 12 120, Rahmen.vonBis 60 180, Rahmen.vonBis 120 240⟩

/-- Fahrlässig: Grundrahmen „Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen“ (§§ 170 Abs 1, 172 Abs 1, 174 Abs 1,
    177 Abs 1) und die Folgen des § 170 Abs 2: bis zu drei Jahren, bei Tod einer größeren Zahl sechs Monate bis zu fünf Jahren.
    @key p170/abs2 -/
def fahrlaessigFolgen : Stufenrahmen :=
  ⟨Rahmen.bisOderGeld 12 720, Rahmen.bis' 36, Rahmen.vonBis 6 60⟩

/-- **Satz:** Keine Folgen ergeben die Grundstufe; „Tod eines Menschen“ allein die erste, „Tod einer größeren Zahl“ die zweite. -/
theorem stufe_faelle :
    keineFolgen.stufe = some .grund ∧
    ({ keineFolgen with todEinesMenschen := .ja } : Folgen).stufe = some .erste ∧
    ({ keineFolgen with schwereKvGroesserZahl := .ja } : Folgen).stufe = some .erste ∧
    ({ keineFolgen with vieleInNot := .ja } : Folgen).stufe = some .erste ∧
    ({ keineFolgen with todGroesserZahl := .ja } : Folgen).stufe = some .zweite := by decide

/-- **Satz:** Eine offene erste Stufe oder ein offener Tod einer größeren Zahl lässt die Stufe offen; ein feststehender Tod einer
    größeren Zahl entscheidet trotzdem. -/
theorem stufe_offen :
    ({ keineFolgen with todEinesMenschen := .offen } : Folgen).stufe = none ∧
    ({ keineFolgen with todGroesserZahl := .offen } : Folgen).stufe = none ∧
    ({ keineFolgen with todEinesMenschen := .offen, todGroesserZahl := .ja } : Folgen).stufe = some .zweite := by decide

/-- **Satz:** Die Rahmen der drei Stufen (beide Grenzen jeder Stufe). -/
theorem rahmen_stufen :
    vorsatzFolgen.fuer .grund = ⟨12, .monate 120, none⟩ ∧ vorsatzFolgen.fuer .erste = ⟨60, .monate 180, none⟩ ∧
    vorsatzFolgen.fuer .zweite = ⟨120, .monate 240, none⟩ ∧
    fahrlaessigFolgen.fuer .grund = ⟨0, .monate 12, some 720⟩ ∧ fahrlaessigFolgen.fuer .erste = ⟨0, .monate 36, none⟩ ∧
    fahrlaessigFolgen.fuer .zweite = ⟨6, .monate 60, none⟩ := by decide

/-- **Satz (fahrlässig nie strenger als vorsätzlich):** In jeder Stufe liegt die Obergrenze der fahrlässigen Strafdrohung unter der
    der vorsätzlichen. -/
theorem fahrlaessig_nie_strenger (s : Stufe) :
    (fahrlaessigFolgen.fuer s).bis.zahl < (vorsatzFolgen.fuer s).bis.zahl := by
  cases s <;> decide

/-- **Satz:** Je höher die Stufe, desto höher die Obergrenze (vorsätzlich wie fahrlässig). -/
theorem stufen_steigen :
    (vorsatzFolgen.grund.bis.zahl < vorsatzFolgen.erste.bis.zahl ∧ vorsatzFolgen.erste.bis.zahl < vorsatzFolgen.zweite.bis.zahl) ∧
    (fahrlaessigFolgen.grund.bis.zahl < fahrlaessigFolgen.erste.bis.zahl ∧
      fahrlaessigFolgen.erste.bis.zahl < fahrlaessigFolgen.zweite.bis.zahl) := by decide

/-- **Satz:** Steht der Tatbestand fest und ist die Folgenstufe offen, ist der Ausgang offen (nicht der Grundrahmen). -/
theorem beurteile_folgen_offen (s : Stufenrahmen) (f : Folgen) (h : f.stufe = none) :
    s.beurteile .ja f = .offen := by
  simp [Stufenrahmen.beurteile, Stufenrahmen.beurteileStufe, h]

/-- **Satz:** Ein feststehender Mangel des Tatbestands schlägt offene Folgen; ein offener Tatbestand bleibt offen. -/
theorem beurteile_nein_schlaegt_folgen (s : Stufenrahmen) (f : Folgen) :
    s.beurteile .nein f = .nichtErfuellt ∧ s.beurteile .offen f = .offen := by
  constructor <;> rfl

/-- **Satz:** Der Ausgang `strafbar` hat genau den Rahmen der bestimmten Stufe. -/
theorem beurteile_strafbar_gdw (s : Stufenrahmen) (w : Wertung) (f : Folgen) (r : Rahmen) :
    s.beurteile w f = .strafbar r ↔ w = .ja ∧ ∃ st, f.stufe = some st ∧ s.fuer st = r := by
  cases w <;> simp [Stufenrahmen.beurteile, Stufenrahmen.beurteileStufe] <;> cases h : f.stufe <;> simp

/-! ## Fahrlässigkeit: Lesarten -/

/-- Lesarten der Wortlautfrage, worauf sich „fahrlässig begeht“ in §§ 170, 172, 174 und 177 bezieht. -/
inductive Lesart where
  /-- Fahrlässigkeit muss sowohl die Tathandlung als auch die Herbeiführung der Gefahr erfassen. -/
  | ganzeTat
  /-- Fahrlässigkeit bei der Herbeiführung der Gefahr genügt; die Tathandlung kann vorsätzlich oder fahrlässig sein
      (OGH RS0095009, RS0095001, RS0095003 zu § 170; RS0095036 zu § 174). -/
  | nurGefahr
  deriving DecidableEq, Repr

/-- Fahrlässigkeit hinsichtlich Tathandlung und Gefahr (Wertungen des Aufrufers). -/
structure Fahrlaessigkeit where
  /-- Die Tathandlung ist fahrlässig gesetzt. `nein` heißt hier: nicht fahrlässig, die Tathandlung ist vorsätzlich oder ohne Schuld (die Rechtssätze RS0095001/3, RS0095036 verlangen
      vorsätzliche **oder** fahrlässige Tathandlung; die Lesart `nurGefahr` wertet das Feld nicht aus, es kommt nur auf die Fahrlässigkeit bei der Gefahr an). -/
  handlung : Wertung := .offen
  /-- Die Gefahr ist fahrlässig herbeigeführt. -/
  gefahr : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ist die Fahrlässigkeit im Sinn der Lesart erfüllt? -/
def Fahrlaessigkeit.erfuellt (l : Lesart) (f : Fahrlaessigkeit) : Wertung :=
  match l with
  | .ganzeTat => und f.handlung f.gefahr
  | .nurGefahr => f.gefahr

/-- **Satz (Lesarten):** Die beiden Lesarten weichen genau dann ab, wenn die Gefahr fahrlässig herbeigeführt ist, aber die
    Tathandlung nicht (feststehend) fahrlässig war, oder wenn die Gefahrfahrlässigkeit offen und die Handlung nicht fahrlässig ist. -/
theorem lesarten_weichen_ab_gdw (f : Fahrlaessigkeit) :
    f.erfuellt .ganzeTat ≠ f.erfuellt .nurGefahr ↔
      ((f.gefahr = .ja ∧ f.handlung ≠ .ja) ∨ (f.gefahr = .offen ∧ f.handlung = .nein)) := by
  obtain ⟨h, g⟩ := f
  cases h <;> cases g <;> decide

/-- **Satz:** Die Lesart `nurGefahr` ist nie strenger: Was nach `ganzeTat` erfüllt ist, ist es auch nach `nurGefahr`. -/
theorem ganzeTat_ja_dann_nurGefahr_ja (f : Fahrlaessigkeit) (h : f.erfuellt .ganzeTat = .ja) :
    f.erfuellt .nurGefahr = .ja := by
  obtain ⟨a, b⟩ := f
  cases a <;> cases b <;> simp_all [Fahrlaessigkeit.erfuellt, und]

/-! ## Gefahrenlagen -/

/-- Gefahr für Leib oder Leben (§ 89) **eines anderen** oder für fremdes Eigentum in großem Ausmaß (§§ 171, 173). Die Gefahr
    ist konkret zu verstehen (OGH RS0095028, RS0119773); die Gefahr für einen einzigen anderen genügt (RS0092822). -/
structure GefahrEinzel where
  /-- Gefahr für Leib oder Leben eines anderen (Wertung). -/
  leibLebenEinesAnderen : Wertung := .offen
  /-- Gefahr für fremdes Eigentum in großem Ausmaß (Wertung; keine Euro-Grenze im Gesetz). -/
  fremdesEigentumGross : Wertung := .offen
  deriving DecidableEq, Repr

/-- Gefahr für Leib oder Leben einer **größeren Zahl** von Menschen oder für fremdes Eigentum in großem Ausmaß (§§ 176, 177). -/
structure GefahrMehrere where
  /-- Gefahr für Leib oder Leben einer größeren Zahl von Menschen (Wertung; gleichzeitig im Gefahrenradius, OGH RS0118702). -/
  leibLebenGroesserZahl : Wertung := .offen
  /-- Gefahr für fremdes Eigentum in großem Ausmaß (Wertung). -/
  fremdesEigentumGross : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Gefahr nach §§ 171, 173: Leib oder Leben eines anderen **oder** fremdes Eigentum in großem Ausmaß. -/
def GefahrEinzel.vorhanden (g : GefahrEinzel) : Wertung := oder g.leibLebenEinesAnderen g.fremdesEigentumGross

/-- Die Gefahr nach §§ 176, 177: Leib oder Leben einer größeren Zahl **oder** fremdes Eigentum in großem Ausmaß. -/
def GefahrMehrere.vorhanden (g : GefahrMehrere) : Wertung := oder g.leibLebenGroesserZahl g.fremdesEigentumGross

/-! ## Umweltgefahr und Umwelterfolg (Bausteine der §§ 177b bis 181e, in diesem Modul, damit sie nur einmal stehen) -/

/-- Die Wertgrenze der Umweltdelikte: 50 000 Euro in Cent (§§ 177b, 180, 181b, 181d: Wert oder Aufwand über 50 000 Euro). -/
def grenze50000Cent : Nat := 5000000

/-- Wertung eines Betrags gegen die Grenze von 50 000 Euro; ein unbekannter Betrag ist offen, ein Betrag genau auf der Grenze
    übersteigt sie nicht. -/
def uebersteigt50000 : Option Nat → Wertung
  | none => .offen
  | some c => ofBool (AustrianLawLean.StGB.GefahrRahmen.uebersteigt c grenze50000Cent)

/-- Die vier Alternativen der Gefahr, die „entstehen kann“ (Z 1 bis Z 4 der §§ 177b Abs 2, 180 Abs 1, 181b Abs 1, 181d Abs 1). Sie sind
    rechtlich gleichwertige Varianten (alternativer Mischtatbestand, OGH RS0128999 zu § 180). -/
structure Umweltgefahr where
  /-- Z 1: Gefahr für das Leben oder einer schweren Körperverletzung (§ 84 Abs 1) eines anderen oder sonst für die Gesundheit oder
      körperliche Sicherheit einer größeren Zahl von Menschen (Wertung; potentielles Gefährdungsdelikt, OGH RS0094847, RS0094941). -/
  leibLebenGesundheit : Wertung := .offen
  /-- Z 2: Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß (Wertung; „größeres Gebiet“, OGH RS0094892, RS0094928). -/
  tierPflanzenbestand : Wertung := .offen
  /-- Z 3: lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft (Wertung). -/
  verschlechterung : Wertung := .offen
  /-- Z 4: Beseitigungsaufwand (bei § 180 auch sonst ein Schaden an einer fremden Sache, einem unter Denkmalschutz stehenden Gegenstand
      oder einem Naturdenkmal) in Cent, soweit er entstehen kann; `none`: unbekannt. -/
  betragCent : Option Nat := none

/-- Die Gefahr nach Z 1 bis Z 4: eine der vier Alternativen genügt. -/
def Umweltgefahr.moeglich (g : Umweltgefahr) : Wertung :=
  oder (oder (oder g.leibLebenGesundheit g.tierPflanzenbestand) g.verschlechterung) (uebersteigt50000 g.betragCent)

/-- Der Erfolg, der die Strafdrohung hebt: Tier- oder Pflanzenbestand erheblich geschädigt, lange Zeit andauernde Verschlechterung
    bewirkt, Beseitigungsaufwand (oder Schaden) über 50 000 Euro herbeigeführt, bei Kernmaterial auch die Gefahr nach § 171 Abs 1. -/
structure Umwelterfolg where
  /-- Die im § 171 Abs 1 genannte Gefahr ist herbeigeführt (nur §§ 177b Abs 4, 177c Abs 2; Wertung). -/
  gefahr171 : Wertung := .offen
  /-- Der Tier- oder Pflanzenbestand ist erheblich geschädigt (Wertung). -/
  tierPflanzenGeschaedigt : Wertung := .offen
  /-- Eine lange Zeit andauernde Verschlechterung ist bewirkt (Wertung). -/
  verschlechterungBewirkt : Wertung := .offen
  /-- Beseitigungsaufwand oder Schaden in Cent, soweit eingetreten; `none`: unbekannt. -/
  betragCent : Option Nat := none

/-- Der Erfolg mit Betrag (§§ 180 Abs 2, 181 Abs 2, 181b Abs 2, 181c Abs 2, 181d Abs 2, 181e Abs 2). -/
def Umwelterfolg.mitBetrag (e : Umwelterfolg) : Wertung :=
  oder (oder e.tierPflanzenGeschaedigt e.verschlechterungBewirkt) (uebersteigt50000 e.betragCent)

/-- Der Erfolg mit der Gefahr nach § 171 Abs 1 (§§ 177b Abs 4 Satz 1, 177c Abs 2 Satz 1). -/
def Umwelterfolg.mitGefahr171 (e : Umwelterfolg) : Wertung :=
  oder (oder e.gefahr171 e.tierPflanzenGeschaedigt) e.verschlechterungBewirkt

/-- **Satz (Grenze 50 000 Euro):** Genau 50 000 Euro (5 000 000 Cent) übersteigen nicht, ein Cent mehr übersteigt; ein unbekannter Betrag
    ist offen, nicht „übersteigt nicht“. -/
theorem uebersteigt50000_grenze :
    uebersteigt50000 (some 5000000) = .nein ∧ uebersteigt50000 (some 5000001) = .ja ∧
    uebersteigt50000 (some 4999999) = .nein ∧ uebersteigt50000 none = .offen := by decide

/-- **Satz (Mischtatbestand):** Jede der vier Alternativen der Umweltgefahr genügt allein; sind alle verneint, fehlt die Gefahr; eine
    offene Alternative lässt es offen, wenn keine andere ja ist. -/
theorem umweltgefahr_alternativen :
    ({ leibLebenGesundheit := .ja, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 0 } : Umweltgefahr).moeglich = .ja ∧
    ({ leibLebenGesundheit := .nein, tierPflanzenbestand := .ja, verschlechterung := .nein, betragCent := some 0 } : Umweltgefahr).moeglich = .ja ∧
    ({ leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .ja, betragCent := some 0 } : Umweltgefahr).moeglich = .ja ∧
    ({ leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 5000001 } : Umweltgefahr).moeglich = .ja ∧
    ({ leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 5000000 } : Umweltgefahr).moeglich = .nein ∧
    ({ leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := none } : Umweltgefahr).moeglich = .offen ∧
    ({ leibLebenGesundheit := .ja, tierPflanzenbestand := .offen, verschlechterung := .nein, betragCent := none } : Umweltgefahr).moeglich = .ja := by decide

/-- **Satz:** Der Erfolg mit Betrag ignoriert die Gefahr nach § 171 Abs 1, der Erfolg mit dieser Gefahr ignoriert den Betrag. -/
theorem umwelterfolg_alternativen :
    ({ gefahr171 := .ja, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 0 } : Umwelterfolg).mitBetrag = .nein ∧
    ({ gefahr171 := .ja, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 0 } : Umwelterfolg).mitGefahr171 = .ja ∧
    ({ gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 5000001 } : Umwelterfolg).mitBetrag = .ja ∧
    ({ gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 5000001 } : Umwelterfolg).mitGefahr171 = .nein ∧
    ({ gefahr171 := .nein, tierPflanzenGeschaedigt := .ja, verschlechterungBewirkt := .nein, betragCent := some 0 } : Umwelterfolg).mitBetrag = .ja ∧
    ({ gefahr171 := .nein, tierPflanzenGeschaedigt := .ja, verschlechterungBewirkt := .nein, betragCent := some 0 } : Umwelterfolg).mitGefahr171 = .ja ∧
    ({ gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .ja, betragCent := some 0 } : Umwelterfolg).mitBetrag = .ja ∧
    ({ gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .ja, betragCent := some 0 } : Umwelterfolg).mitGefahr171 = .ja := by decide

/-- **Satz (Stufenwahl):** Die erste erfüllte Stufe von der strengsten her gewinnt; eine offene strengere Stufe lässt offen; sind alle
    verneint, gilt der Grundrahmen. -/
theorem waehleStufe_faelle :
    waehleStufe (Rahmen.bis' 36) [(.ja, Rahmen.vonBis 12 120), (.ja, Rahmen.vonBis 6 60)] = some (Rahmen.vonBis 12 120) ∧
    waehleStufe (Rahmen.bis' 36) [(.nein, Rahmen.vonBis 12 120), (.ja, Rahmen.vonBis 6 60)] = some (Rahmen.vonBis 6 60) ∧
    waehleStufe (Rahmen.bis' 36) [(.offen, Rahmen.vonBis 12 120), (.ja, Rahmen.vonBis 6 60)] = none ∧
    waehleStufe (Rahmen.bis' 36) [(.nein, Rahmen.vonBis 12 120), (.offen, Rahmen.vonBis 6 60)] = none ∧
    waehleStufe (Rahmen.bis' 36) [(.nein, Rahmen.vonBis 12 120), (.nein, Rahmen.vonBis 6 60)] = some (Rahmen.bis' 36) ∧
    waehleStufe (Rahmen.bis' 36) [] = some (Rahmen.bis' 36) := by decide

/-- **Satz (Ausgang bei Stufenwahl):** Der Tatbestand entscheidet zuerst, dann die Wahl. -/
theorem beurteileWahl_faelle (r : Rahmen) :
    beurteileWahl .nein (some r) = .nichtErfuellt ∧ beurteileWahl .nein none = .nichtErfuellt ∧
    beurteileWahl .offen (some r) = .offen ∧ beurteileWahl .ja (some r) = .strafbar r ∧ beurteileWahl .ja none = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz (zwei Stufen):** `stufeNach` entscheidet die zweite Stufe zuerst. -/
theorem stufeNach_faelle :
    stufeNach .ja .nein = some .zweite ∧ stufeNach .ja .offen = some .zweite ∧ stufeNach .offen .ja = none ∧
    stufeNach .nein .ja = some .erste ∧ stufeNach .nein .nein = some .grund ∧ stufeNach .nein .offen = none := by decide

/-! ## § 170: Fahrlässige Herbeiführung einer Feuersbrunst -/

/-- Sachverhalt zu § 170. -/
structure FahrlaessigeFeuersbrunst where
  /-- Die im § 169 mit Strafe bedrohte Tat (objektiv, Abs 1 oder Abs 2 des § 169) ist verwirklicht; Ergebnis der Prüfung des
      § 169, nicht hier entschieden (Verweis). Nach OGH RS0095006 genügt § 169 Abs 1, die Gefahr nach § 169 Abs 2 wird nicht
      zusätzlich verlangt. -/
  tat169 : Wertung := .offen
  /-- Fahrlässigkeit. -/
  fahrlaessigkeit : Fahrlaessigkeit
  /-- Folgen der Tat. -/
  folgen : Folgen

/-- **§ 170 StGB** (Abs 1 und Abs 2): Der Tatbestand ist die Tat nach § 169 mit Fahrlässigkeit im Sinn der Lesart; der Rahmen hängt von den
    Folgen ab.
    @key p170/abs1
    @key p170/abs2 -/
def FahrlaessigeFeuersbrunst.beurteile (l : Lesart) (s : FahrlaessigeFeuersbrunst) : Ergebnis :=
  fahrlaessigFolgen.beurteile (und s.tat169 (s.fahrlaessigkeit.erfuellt l)) s.folgen

/-! ## §§ 171 und 172: Kernenergie und ionisierende Strahlen -/

/-- Sachverhalt zu § 171 (Tatseite; Vorsatz und Fahrlässigkeit kommen als eigene Parameter dazu). -/
structure Kernenergie where
  /-- Freiwerdende Kernenergie oder ionisierende Strahlen sind (vom Täter) bewirkt (Wertung). -/
  bewirkt : Wertung := .offen
  /-- Die Gefahr nach § 171 Abs 1. -/
  gefahr : GefahrEinzel
  /-- Folgen der Tat. -/
  folgen : Folgen

/-- Die objektive Tat nach § 171 Abs 1: Gefahr bewirkt durch freiwerdende Kernenergie oder ionisierende Strahlen. -/
def Kernenergie.tatbestand (k : Kernenergie) : Wertung := und k.bewirkt k.gefahr.vorhanden

/-- **§ 171 StGB** (Abs 1 und Abs 2): vorsätzlich; `vorsatz` ist der Vorsatz auf die Gefahr (OGH RS0118702 zu § 176). Abs 2 verweist auf
    § 169 Abs 3 (`vorsatzFolgen`).
    @key p171/abs1
    @key p171/abs2 -/
def vorsaetzlich171 (k : Kernenergie) (vorsatz : Wertung) : Ergebnis :=
  vorsatzFolgen.beurteile (und k.tatbestand vorsatz) k.folgen

/-- **§ 172 StGB** (Abs 1 und Abs 2): dieselbe Handlung fahrlässig; Abs 2 verweist auf § 170 Abs 2 (`fahrlaessigFolgen`).
    @key p172/abs1
    @key p172/abs2 -/
def fahrlaessig172 (l : Lesart) (k : Kernenergie) (f : Fahrlaessigkeit) : Ergebnis :=
  fahrlaessigFolgen.beurteile (und k.tatbestand (f.erfuellt l)) k.folgen

/-! ## §§ 173 und 174: Sprengmittel -/

/-- Sachverhalt zu § 173 (Tatseite). -/
structure Sprengmittel where
  /-- Ein Sprengstoff liegt vor (Wertung; OGH RS0095019: Körper, der unter plötzlicher Veränderung seines Aggregatzustandes sein
      Volumen bedeutend vergrößert und durch die Gewalt des dadurch erzeugten Stoßes entgegenstehende Körper wegzuschleudern oder
      zu zertrümmern vermag; RS0095011: die tatsächliche Explosion weist ihn als solchen aus). -/
  sprengstoff : Wertung := .offen
  /-- Er wurde als Sprengmittel zur Explosion gebracht (Wertung). -/
  zurExplosion : Wertung := .offen
  /-- Die Gefahr nach § 173 Abs 1 (konkretes Gefährdungsdelikt, OGH RS0095028). -/
  gefahr : GefahrEinzel
  /-- Folgen der Tat. -/
  folgen : Folgen

/-- Die objektive Tat nach § 173 Abs 1. -/
def Sprengmittel.tatbestand (s : Sprengmittel) : Wertung := und (und s.sprengstoff s.zurExplosion) s.gefahr.vorhanden

/-- **§ 173 StGB** (Abs 1 und Abs 2): doppelter Vorsatz, auf die Explosion und auf die daraus entstehende Gefahr (OGH RS0090141).
    Abs 2 verweist auf § 169 Abs 3.
    @key p173/abs1
    @key p173/abs2 -/
def vorsaetzlich173 (s : Sprengmittel) (vorsatzExplosion vorsatzGefahr : Wertung) : Ergebnis :=
  vorsatzFolgen.beurteile (und s.tatbestand (und vorsatzExplosion vorsatzGefahr)) s.folgen

/-- **§ 174 StGB** (Abs 1 und Abs 2): dieselbe Handlung fahrlässig; Abs 2 verweist auf § 170 Abs 2.
    @key p174/abs1
    @key p174/abs2 -/
def fahrlaessig174 (l : Lesart) (s : Sprengmittel) (f : Fahrlaessigkeit) : Ergebnis :=
  fahrlaessigFolgen.beurteile (und s.tatbestand (f.erfuellt l)) s.folgen

/-! ## § 175: Vorbereitung eines Verbrechens durch Kernenergie, Strahlen oder Sprengmittel -/

/-- Wortlautfrage zu § 175 Abs 1: Gilt „in der Absicht, … zu ermöglichen“ für alle Handlungen (anfertigen, erwerben, besitzen, überlassen)
    oder nur für das Anfertigen, Erwerben und Besitzen, während das Überlassen an einen Wissenden eigenständig steht? -/
inductive AbsichtLesart where
  /-- Die Absicht gilt für alle Handlungen. -/
  | fuerAlle
  /-- Die Absicht gilt nur für Anfertigen, Erwerben und Besitzen; das Überlassen an einen Wissenden genügt für sich. -/
  | nurErwerb
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 175 Abs 1. -/
structure Vorbereitung where
  /-- Absicht (§ 5 Abs 2), sich oder einem anderen die Begehung einer nach § 171 oder § 173 mit Strafe bedrohten, wenn auch noch nicht
      bestimmten Handlung zu ermöglichen (Wertung; es genügt die Absicht auf einzelne unbestimmte Taten, OGH RS0095040). -/
  absicht : Wertung := .offen
  /-- Der Täter fertigt einen der Gegenstände an, erwirbt oder besitzt ihn (Wertung; Gegenstand ist das Deliktsobjekt, RS0095047). -/
  anfertigenErwerbenBesitzen : Wertung := .offen
  /-- Der Täter überlässt den Stoff einem anderen, von dem er weiß (§ 5 Abs 3), dass er ihn zur Vorbereitung erwirbt (Wertung). -/
  ueberlassenAnWissenden : Wertung := .offen

/-- Die Strafdrohung des § 175 Abs 1: sechs Monate bis zu fünf Jahren. -/
def rahmen175 : Rahmen := Rahmen.vonBis 6 60

/-- Der Tatbestand nach § 175 Abs 1 in der gewählten Lesart. -/
def Vorbereitung.tatbestand (l : AbsichtLesart) (v : Vorbereitung) : Wertung :=
  match l with
  | .fuerAlle => und v.absicht (oder v.anfertigenErwerbenBesitzen v.ueberlassenAnWissenden)
  | .nurErwerb => oder (und v.absicht v.anfertigenErwerbenBesitzen) v.ueberlassenAnWissenden

/-- Die tätige Reue des Abs 2: freiwillig, bevor die Behörde (§ 151 Abs 3) vom Verschulden erfahren hat, wird der Gegenstand der
    Behörde übergeben (`uebergeben`), ihr die Habhaftwerdung ermöglicht (`habhaftwerdung`) oder sonst die Gefahr beseitigt
    (`gefahrBeseitigt`), dass der Gegenstand zu einer Tat nach § 171 oder § 173 gebraucht wird. Die drei Alternativen sind „oder“-verknüpft;
    nach OGH RS0095045 genügt ein bloßes Bemühen nicht, `gefahrBeseitigt` verlangt den Erfolg.
    @key p175/abs2 -/
def aufhebung175 (freiwillig vorBehoerde uebergeben habhaftwerdung gefahrBeseitigt : Wertung) : Wertung :=
  und freiwillig (und vorBehoerde (oder uebergeben (oder habhaftwerdung gefahrBeseitigt)))

/-- **§ 175 StGB** (Abs 1 und Abs 2): Vorbereitungsdelikt mit Strafaufhebungsgrund. Ein feststehender Mangel des Tatbestands schlägt
    einen offenen Strafaufhebungsgrund (`ausMitAufhebung`).
    @key p175/abs1 -/
def beurteile175 (l : AbsichtLesart) (v : Vorbereitung) (freiwillig vorBehoerde uebergeben habhaftwerdung gefahrBeseitigt : Wertung) : Ergebnis :=
  AustrianLawLean.StGB.GefahrRahmen.ausMitAufhebung (v.tatbestand l) (aufhebung175 freiwillig vorBehoerde uebergeben habhaftwerdung gefahrBeseitigt) rahmen175

/-! ## §§ 176 und 177: Gemeingefährdung -/

/-- Sachverhalt zu §§ 176 und 177 (Tatseite). -/
structure Gemeingefahr where
  /-- § 176: Die Gefahr wurde durch eine der in §§ 169, 171, 173 mit Strafe bedrohten Handlungen herbeigeführt
      (Wertung; dann ist § 176 nicht anwendbar, die Tat richtet sich nach der besonderen Bestimmung). -/
  durchHandlung169_171_173 : Wertung := .offen
  /-- § 177: Die Gefahr wurde durch eine der in §§ 170, 172, 174 mit Strafe bedrohten Handlungen herbeigeführt
      (Wertung; dann ist § 177 nicht anwendbar). -/
  durchHandlung170_172_174 : Wertung := .offen
  /-- Die Gefahr nach § 176 Abs 1. -/
  gefahr : GefahrMehrere
  /-- Folgen der Tat. -/
  folgen : Folgen

/-- Die objektive Tat nach § 176: Gefahr, „anders als“ durch die Handlungen der §§ 169, 171, 173. -/
def Gemeingefahr.tatbestand176 (g : Gemeingefahr) : Wertung := und (nicht g.durchHandlung169_171_173) g.gefahr.vorhanden

/-- Die objektive Tat nach § 177 Abs 1: Gefahr, „anders als“ durch die Handlungen der §§ 170, 172, 174. -/
def Gemeingefahr.tatbestand177 (g : Gemeingefahr) : Wertung := und (nicht g.durchHandlung170_172_174) g.gefahr.vorhanden

/-- **§ 176 StGB** (Abs 1 und Abs 2): vorsätzlich; `vorsatz` ist der Vorsatz auf die konkrete Gemeingefährdung (OGH RS0118702, RS0112558).
    Abs 2 verweist auf § 169 Abs 3.
    @key p176/abs1
    @key p176/abs2 -/
def vorsaetzlich176 (g : Gemeingefahr) (vorsatz : Wertung) : Ergebnis :=
  vorsatzFolgen.beurteile (und g.tatbestand176 vorsatz) g.folgen

/-- **§ 177 StGB** (Abs 1 und Abs 2): fahrlässig; Abs 2 verweist auf § 170 Abs 2.
    @key p177/abs1
    @key p177/abs2 -/
def fahrlaessig177 (l : Lesart) (g : Gemeingefahr) (f : Fahrlaessigkeit) : Ergebnis :=
  fahrlaessigFolgen.beurteile (und g.tatbestand177 (f.erfuellt l)) g.folgen

/-! ## § 187: Hinderung der Bekämpfung einer Gemeingefahr -/

/-- Sachverhalt zu § 187. -/
structure Hinderung where
  /-- Es besteht eine gegenwärtige Gefahr für Leib oder Leben (§ 89) einer größeren Zahl von Menschen oder für fremdes Eigentum in
      großem Ausmaß, und die Maßnahme ist zu ihrer Abwendung notwendig (Wertung). -/
  massnahmeNotwendig : Wertung := .offen
  /-- Die Maßnahme wurde vereitelt (Wertung). -/
  vereitelt : Wertung := .offen
  /-- Die Maßnahme wurde erschwert (Wertung). -/
  erschwert : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen

/-- Die Strafdrohung des § 187: Freiheitsstrafe bis zu drei Jahren (keine Geldstrafe). -/
def rahmen187 : Rahmen := Rahmen.bis' 36

/-- **§ 187 StGB:** Vereiteln **oder** Erschweren der notwendigen Maßnahme.
    @key p187/t1 -/
def Hinderung.beurteile (h : Hinderung) : Ergebnis :=
  AustrianLawLean.StGB.GefahrRahmen.aus (und h.massnahmeNotwendig (und (oder h.vereitelt h.erschwert) h.vorsatz)) rahmen187

/-! ## Gemeinsame Wortlautfrage zu den Folgen der Umweltdelikte -/

/-- Wortlautfrage zu „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen“: Ist die Grundtat (Abs 1 bzw. Handlung nach Abs 1/2) oder nur die Tat mit Erfolg (Abs 2 Satz 1 bzw. Abs 4 Satz 1 des § 177b) gemeint? Gilt für §§ 177b, 177c, 180, 181, 181b bis 181e. -/
inductive FolgenBezug where
  /-- Die Grundtat oder die Tat mit Erfolg. -/
  | anTat
  /-- Nur die Tat mit Erfolg. -/
  | anErfolg
  deriving DecidableEq, Repr

/-! ## Sätze zu den Tatbeständen und Strafdrohungen -/

/-- **Satz (Verbrechen und Vergehen, § 17):** §§ 171, 173 und 176 sind Verbrechen (Höchststrafe zehn Jahre); die fahrlässigen Gegenstücke
    sind Vergehen; § 187 und § 175 liegen mit drei Jahren beziehungsweise fünf Jahren auf beiden Seiten der Grenze von mehr als drei
    Jahren: § 187 ist Vergehen (genau 36 Monate), § 175 Verbrechen. -/
theorem verbrechen_oder_vergehen :
    deliktsart true (vorsatzFolgen.fuer .grund).strafdrohung = .verbrechen ∧
    deliktsart false (fahrlaessigFolgen.fuer .grund).strafdrohung = .vergehen ∧
    deliktsart true rahmen187.strafdrohung = .vergehen ∧
    deliktsart true rahmen175.strafdrohung = .verbrechen := by decide

/-- **Satz (kein Tatbestand ist nicht straflos, § 171):** Ohne Vorsatz auf die Gefahr ist § 171 nicht erfüllt; die fahrlässige Begehung
    (§ 172) kann trotzdem erfüllt sein. -/
theorem ohne_vorsatz_faellt_auf_172 :
    let k : Kernenergie := ⟨.ja, ⟨.ja, .nein⟩, keineFolgen⟩
    vorsaetzlich171 k .nein = .nichtErfuellt ∧
    fahrlaessig172 .nurGefahr k ⟨.nein, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) := by decide

/-- **Satz (doppelter Vorsatz, OGH RS0090141):** § 173 verlangt Vorsatz auf die Explosion und auf die Gefahr; fehlt einer von beiden,
    ist § 173 nicht erfüllt; ist einer offen und der andere ja, bleibt der Ausgang offen. -/
theorem doppelter_vorsatz_noetig (s : Sprengmittel) (h : s.tatbestand = .ja) (hf : s.folgen.stufe = some .grund) :
    vorsaetzlich173 s .ja .ja = .strafbar (vorsatzFolgen.fuer .grund) ∧
    vorsaetzlich173 s .nein .ja = .nichtErfuellt ∧ vorsaetzlich173 s .ja .nein = .nichtErfuellt ∧
    vorsaetzlich173 s .offen .ja = .offen ∧ vorsaetzlich173 s .ja .offen = .offen := by
  simp [vorsaetzlich173, h, hf, und, Stufenrahmen.beurteile, Stufenrahmen.beurteileStufe]

/-- **Satz (kein Vorsatz auf die Gefahr ist nicht straflos):** Hat der Täter die Explosion vorsätzlich herbeigeführt, die Gefahr aber nur
    fahrlässig, ist § 173 nicht erfüllt, aber § 174 ist es in der Lesart der Rechtsprechung (OGH RS0090141, RS0095036), nicht aber
    in der Lesart `ganzeTat`, wenn auch die Handlung nicht fahrlässig war. -/
theorem ohne_gefahrvorsatz_faellt_auf_174 :
    let s : Sprengmittel := ⟨.ja, .ja, ⟨.ja, .nein⟩, keineFolgen⟩
    vorsaetzlich173 s .ja .nein = .nichtErfuellt ∧
    fahrlaessig174 .nurGefahr s ⟨.nein, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessig174 .ganzeTat s ⟨.nein, .ja⟩ = .nichtErfuellt := by decide

/-- **Satz (Lesarten zu § 175):** Die Lesarten stimmen überein, wenn die Absicht feststeht (`ja`) oder das Überlassen an einen
    Wissenden feststehend nicht vorliegt (`nein`); sie weichen ab, wenn jemand einem Wissenden überlässt, ohne selbst die Absicht zu
    haben. -/
theorem lesart175_gleich (v : Vorbereitung) (h : v.absicht = .ja ∨ v.ueberlassenAnWissenden = .nein) :
    v.tatbestand .fuerAlle = v.tatbestand .nurErwerb := by
  obtain ⟨a, b, c⟩ := v
  rcases h with h | h
  · simp only at h; subst h; cases b <;> cases c <;> decide
  · simp only at h; subst h; cases a <;> cases b <;> decide

/-- **Satz:** Wer einem Wissenden überlässt, ohne selbst die Absicht zu haben, ist nach der einen Lesart strafbar und nach der
    anderen nicht. -/
theorem lesart175_weicht_ab :
    let v : Vorbereitung := ⟨.nein, .nein, .ja⟩
    v.tatbestand .fuerAlle = .nein ∧ v.tatbestand .nurErwerb = .ja := by decide

/-- **Satz (Strafaufhebung, OGH RS0095045):** Ein bloßes Bemühen genügt nicht: ohne bewirkte Beseitigung greift der Strafaufhebungsgrund
    nicht; mit allen drei Voraussetzungen ist die Tat nicht zu bestrafen, der Tatbestand bleibt aber erfüllt. -/
theorem aufhebung175_nur_mit_erfolg :
    let v : Vorbereitung := ⟨.ja, .ja, .nein⟩
    beurteile175 .fuerAlle v .ja .ja .nein .nein .nein = .strafbar rahmen175 ∧
    beurteile175 .fuerAlle v .ja .ja .nein .nein .ja = .strafaufgehoben rahmen175 ∧
    beurteile175 .fuerAlle v .ja .ja .ja .nein .nein = .strafaufgehoben rahmen175 ∧
    beurteile175 .fuerAlle v .ja .ja .nein .ja .nein = .strafaufgehoben rahmen175 ∧
    beurteile175 .fuerAlle v .nein .ja .nein .nein .ja = .strafbar rahmen175 ∧
    beurteile175 .fuerAlle v .ja .nein .nein .nein .ja = .strafbar rahmen175 := by decide

/-- **Satz:** Ist die Beseitigung offen, ist der Ausgang offen; ist der Tatbestand nicht erfüllt, schlägt das einen offenen
    Strafaufhebungsgrund. -/
theorem beurteile175_offen_und_kein_tatbestand :
    let v : Vorbereitung := ⟨.ja, .ja, .nein⟩
    let w : Vorbereitung := ⟨.nein, .nein, .nein⟩
    beurteile175 .fuerAlle v .ja .ja .nein .nein .offen = .offen ∧
    beurteile175 .fuerAlle w .offen .offen .offen .offen .offen = .nichtErfuellt := by decide

/-- **Satz (Subsidiarität in §§ 176 und 177):** Wurde die Gefahr durch eine der besonderen Handlungen herbeigeführt, ist § 176 (und
    § 177) nicht erfüllt, auch wenn die Gefahr vorliegt; das heißt nicht „straflos“, sondern die besondere Bestimmung gilt. Steht
    das fest nicht, ist die Gefahr entscheidend. -/
theorem besondere_handlung_schliesst_176_aus (g : Gemeingefahr) (h : g.durchHandlung169_171_173 = .ja) (v : Wertung) :
    vorsaetzlich176 g v = .nichtErfuellt := by
  simp [vorsaetzlich176, Gemeingefahr.tatbestand176, h, und, nicht, Stufenrahmen.beurteile, Stufenrahmen.beurteileStufe]

/-- **Satz (Subsidiarität in § 177):** Eine Handlung nach §§ 170, 172, 174 schließt § 177 aus (die Abgrenzung zu den Handlungen des § 176 zeigt `tatbestaende_und`). -/
theorem besondere_handlung_schliesst_177_aus (l : Lesart) (g : Gemeingefahr) (h : g.durchHandlung170_172_174 = .ja) (f : Fahrlaessigkeit) :
    fahrlaessig177 l g f = .nichtErfuellt := by
  simp [fahrlaessig177, Gemeingefahr.tatbestand177, h, und, nicht, Stufenrahmen.beurteile, Stufenrahmen.beurteileStufe]

/-- **Satz:** Die Gefahr für fremdes Eigentum in großem Ausmaß genügt auch ohne Gefahr für Menschen (§ 176 Abs 1); fehlen beide, ist
    der Tatbestand nicht erfüllt. -/
theorem gefahr176_oder :
    (GefahrMehrere.vorhanden ⟨.nein, .ja⟩ = .ja) ∧ (GefahrMehrere.vorhanden ⟨.ja, .nein⟩ = .ja) ∧
    (GefahrMehrere.vorhanden ⟨.nein, .nein⟩ = .nein) ∧ (GefahrMehrere.vorhanden ⟨.offen, .nein⟩ = .offen) := by decide

/-- **Satz:** Dasselbe für die Gefahr eines anderen in §§ 171 und 173. -/
theorem gefahr171_oder :
    (GefahrEinzel.vorhanden ⟨.nein, .ja⟩ = .ja) ∧ (GefahrEinzel.vorhanden ⟨.ja, .nein⟩ = .ja) ∧
    (GefahrEinzel.vorhanden ⟨.nein, .nein⟩ = .nein) := by decide

/-- **Satz (Vorsatz, § 7 Abs 1):** Ohne Vorsatz ist § 187 nicht erfüllt; ohne notwendige Maßnahme ebenfalls; Vereiteln oder Erschweren
    genügt einzeln. -/
theorem hinderung_faelle :
    let h : Hinderung := ⟨.ja, .nein, .ja, .ja⟩
    h.beurteile = .strafbar rahmen187 ∧
    { h with vereitelt := .ja, erschwert := .nein }.beurteile = .strafbar rahmen187 ∧
    { h with vereitelt := .nein, erschwert := .nein }.beurteile = .nichtErfuellt ∧
    { h with vorsatz := .nein }.beurteile = .nichtErfuellt ∧
    { h with massnahmeNotwendig := .nein }.beurteile = .nichtErfuellt ∧
    { h with vorsatz := .offen }.beurteile = .offen := by decide

/-- **Satz (§ 187, Strafdrohung):** genau bis zu 36 Monaten Freiheitsstrafe, keine Geldstrafe. -/
theorem rahmen187_grenzen : rahmen187 = ⟨0, .monate 36, none⟩ ∧ rahmen187.mehrAls 36 = false ∧ rahmen187.mehrAls 35 = true := by decide

/-- **Satz (§ 175, Strafdrohung):** sechs Monate bis zu fünf Jahren. -/
theorem rahmen175_grenzen : rahmen175 = ⟨6, .monate 60, none⟩ := by decide

/-- **Satz (Beispiel zu OGH RS0095024):** Ein Sprengstoffanschlag, der Fenster eines Gebäudes heraussprengt, bei dem Sprengstoff,
    Explosion, Gefahr und beide Vorsätze feststehen und keine Folgen eingetreten sind, ergibt Freiheitsstrafe von einem bis zu zehn
    Jahren. Ist die Folgenstufe noch offen, ist der Ausgang offen. -/
theorem beispiel_sprengstoffanschlag :
    let s : Sprengmittel := ⟨.ja, .ja, ⟨.ja, .offen⟩, keineFolgen⟩
    vorsaetzlich173 s .ja .ja = .strafbar (Rahmen.vonBis 12 120) ∧
    vorsaetzlich173 { s with folgen := { keineFolgen with todEinesMenschen := .offen } } .ja .ja = .offen := by decide

/-- **Satz (Tatbestände, „und“ und „oder“):** § 171 verlangt, dass die Kernenergie die Gefahr bewirkt (beides); die Gefahr genügt in einer der
    beiden Formen. § 173 verlangt Sprengstoff, Explosion und Gefahr (alle drei). Die fahrlässigen Gegenstücke verlangen
    zusätzlich die Fahrlässigkeit; fehlt der Tatbestand, hilft sie nicht (§§ 172, 174, 177). -/
theorem tatbestaende_und :
    (Kernenergie.tatbestand ⟨.ja, ⟨.ja, .nein⟩, keineFolgen⟩ = .ja) ∧
    (Kernenergie.tatbestand ⟨.nein, ⟨.ja, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Kernenergie.tatbestand ⟨.ja, ⟨.nein, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Sprengmittel.tatbestand ⟨.ja, .ja, ⟨.ja, .nein⟩, keineFolgen⟩ = .ja) ∧
    (Sprengmittel.tatbestand ⟨.nein, .ja, ⟨.ja, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Sprengmittel.tatbestand ⟨.ja, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Sprengmittel.tatbestand ⟨.ja, .ja, ⟨.nein, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Gemeingefahr.tatbestand176 ⟨.nein, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ = .ja) ∧
    (Gemeingefahr.tatbestand176 ⟨.ja, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Gemeingefahr.tatbestand176 ⟨.nein, .ja, ⟨.ja, .nein⟩, keineFolgen⟩ = .ja) ∧
    (Gemeingefahr.tatbestand176 ⟨.nein, .nein, ⟨.nein, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Gemeingefahr.tatbestand177 ⟨.nein, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ = .ja) ∧
    (Gemeingefahr.tatbestand177 ⟨.nein, .ja, ⟨.ja, .nein⟩, keineFolgen⟩ = .nein) ∧
    (Gemeingefahr.tatbestand177 ⟨.ja, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ = .ja) ∧
    fahrlaessig172 .nurGefahr ⟨.nein, ⟨.ja, .nein⟩, keineFolgen⟩ ⟨.ja, .ja⟩ = .nichtErfuellt ∧
    fahrlaessig174 .nurGefahr ⟨.ja, .ja, ⟨.nein, .nein⟩, keineFolgen⟩ ⟨.ja, .ja⟩ = .nichtErfuellt ∧
    fahrlaessig177 .nurGefahr ⟨.nein, .ja, ⟨.ja, .nein⟩, keineFolgen⟩ ⟨.ja, .ja⟩ = .nichtErfuellt ∧
    fahrlaessig177 .nurGefahr ⟨.nein, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ ⟨.ja, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessig177 .nurGefahr ⟨.nein, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ ⟨.ja, .nein⟩ = .nichtErfuellt ∧
    vorsaetzlich171 ⟨.nein, ⟨.ja, .nein⟩, keineFolgen⟩ .ja = .nichtErfuellt ∧
    vorsaetzlich176 ⟨.nein, .nein, ⟨.nein, .nein⟩, keineFolgen⟩ .ja = .nichtErfuellt ∧
    vorsaetzlich176 ⟨.nein, .nein, ⟨.ja, .nein⟩, keineFolgen⟩ .ja = .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (Feuersbrunst, Lesart der Rechtsprechung, OGH RS0095009):** Vorsätzliche Tathandlung mit fahrlässig herbeigeführter
    Feuersbrunst ist § 170; nach der strengen Lesart nicht. -/
theorem feuersbrunst_lesarten :
    let s : FahrlaessigeFeuersbrunst := ⟨.ja, ⟨.nein, .ja⟩, keineFolgen⟩
    s.beurteile .nurGefahr = .strafbar (Rahmen.bisOderGeld 12 720) ∧ s.beurteile .ganzeTat = .nichtErfuellt := by decide

/-- **Satz (Folgen, § 170 Abs 2):** Tod eines Menschen hebt die Strafdrohung auf bis zu drei Jahre (keine Geldstrafe), Tod einer
    größeren Zahl auf sechs Monate bis zu fünf Jahre. -/
theorem feuersbrunst_folgen :
    let s : FahrlaessigeFeuersbrunst := ⟨.ja, ⟨.ja, .ja⟩, { keineFolgen with todEinesMenschen := .ja }⟩
    s.beurteile .nurGefahr = .strafbar (Rahmen.bis' 36) ∧
    { s with folgen := { keineFolgen with todGroesserZahl := .ja } }.beurteile .nurGefahr = .strafbar (Rahmen.vonBis 6 60) := by decide

end AustrianLawLean.StGB.Gemeingefaehrdung
