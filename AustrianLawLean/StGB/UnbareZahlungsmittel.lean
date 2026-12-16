import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Unbare Zahlungsmittel: Fälschung, Entfremdung, Ausspähen und Tätige Reue (§§ 241a bis 241h StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 241a (`NOR40050403`), § 241b (`NOR40239801`), § 241c (`NOR40239802`), § 241d (`NOR40050406`), § 241e (`NOR40173718`), § 241f (`NOR40239803`), § 241g (`NOR40050409`), § 241h (`NOR40239804`).

Das Modul prüft die Tatbestände zum Schutz unbarer Zahlungsmittel (Bankomat- und Kreditkarten, § 74 Abs 1 Z 10): Fälschung (§ 241a), Annahme, Weitergabe und
Besitz falscher Zahlungsmittel (§ 241b), Vorbereitung (§ 241c), Entfremdung (§ 241e), Annahme, Weitergabe und Besitz entfremdeter Zahlungsmittel (§ 241f) und Ausspähen von
Daten (§ 241h), dazu die drei Regelungen der Tätigen Reue (§§ 241d, 241g, § 241h Abs 3), die gleich gebaut sind und deshalb eine Prüfung teilen (`aufhebung`). Die
Tätige Reue ist eine eigene Stufe nach dem Tatbestand; „Tatbestand nicht erfüllt“ ist nie „straflos“. Die Fälschung von Bargeld steht in `StGB.Geldfaelschung`.

Zitate:
* **§ 241a StGB:** Abs 1: „Wer ein falsches unbares Zahlungsmittel mit dem Vorsatz herstellt oder ein echtes unbares Zahlungsmittel mit dem Vorsatz verfälscht, dass es im Rechtsverkehr wie ein echtes verwendet werde, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ Abs 2: „Wer die Tat gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 241b StGB:** Abs 1: „Wer ein falsches oder verfälschtes unbares Zahlungsmittel mit dem Vorsatz, dass es im Rechtsverkehr wie ein echtes verwendet werde, von einem anderen übernimmt, sich oder einem anderen verschafft, befördert, einem anderen überlässt, einführt, ausführt, verbreitet, bereitstellt oder sonst besitzt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 2: „Wer die Tat als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 241c StGB:** „Wer mit dem Vorsatz, sich oder einem anderen eine Fälschung unbarer Zahlungsmittel (§ 241a) oder eine Entfremdung unbarer Zahlungsmittel nach § 241e Abs. 1 zu ermöglichen, ein Mittel oder Werkzeug, das nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt ist, anfertigt, von einem anderen übernimmt, sich oder einem anderen verschafft, einem anderen überlässt oder sonst besitzt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 241d StGB:** Abs 1: „Wegen einer der in den §§ 241a bis 241c mit Strafe bedrohten Handlungen ist nicht zu bestrafen, wer freiwillig, bevor das falsche oder verfälschte unbare Zahlungsmittel im Rechtsverkehr verwendet worden ist, durch Vernichtung des unbaren Zahlungsmittels, oder, bevor das Mittel oder Werkzeug zur Fälschung eines unbaren Zahlungsmittels verwendet worden ist, durch Vernichtung des Mittels oder Werkzeuges, oder auf andere Art die Gefahr einer solchen Verwendung beseitigt.“ Abs 2: „Besteht die Gefahr einer solchen Verwendung nicht oder ist sie ohne Zutun des Täters beseitigt worden, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, sie zu beseitigen.“
* **§ 241e StGB:** Abs 1: „Wer sich ein unbares Zahlungsmittel, über das er nicht oder nicht allein verfügen darf, mit dem Vorsatz verschafft, dass er oder ein Dritter durch dessen Verwendung im Rechtsverkehr unrechtmäßig bereichert werde, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. Ebenso ist zu bestrafen, wer sich ein unbares Zahlungsmittel, über das er nicht oder nicht allein verfügen darf, mit dem Vorsatz verschafft, sich oder einem anderen eine Fälschung unbarer Zahlungsmittel (§ 241a) zu ermöglichen.“ Abs 2: „Wer die Tat gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ Abs 3: „Wer ein unbares Zahlungsmittel, über das er nicht oder nicht allein verfügen darf, mit dem Vorsatz, dessen Verwendung im Rechtsverkehr zu verhindern, vernichtet, beschädigt oder unterdrückt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 241f StGB:** Abs 1: „Wer ein entfremdetes unbares Zahlungsmittel mit dem Vorsatz, dass er oder ein Dritter durch dessen Verwendung unrechtmäßig bereichert werde, oder mit dem Vorsatz, sich oder einem anderen eine Fälschung unbarer Zahlungsmittel (§ 241a) zu ermöglichen, von einem anderen übernimmt, sich oder einem anderen verschafft, befördert, einem anderen überlässt, einführt, ausführt, verbreitet, bereitstellt oder sonst besitzt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 2: „Wer die Tat als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 241g StGB:** Abs 1: „Nach den §§ 241e und 241f ist nicht zu bestrafen, wer freiwillig, bevor das entfremdete unbare Zahlungsmittel im Rechtsverkehr oder zur Fälschung eines unbaren Zahlungsmittels verwendet worden ist, durch Übergabe an die Behörde (§ 151 Abs. 3) oder auf andere Art die Gefahr einer solchen Verwendung beseitigt.“ Abs 2: „Besteht die Gefahr einer solchen Verwendung nicht oder ist sie ohne Zutun des Täters beseitigt worden, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, sie zu beseitigen.“
* **§ 241h StGB:** Abs 1: „Wer Daten eines unbaren Zahlungsmittels mit dem Vorsatz ausspäht,“ Z 1: „dass er oder ein Dritter durch deren Verwendung im Rechtsverkehr unrechtmäßig bereichert werde oder“ Z 2: „sich oder einem anderen eine Fälschung unbarer Zahlungsmittel (§ 241a) zu ermöglichen, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 2: „Wer die Tat gewerbsmäßig begeht, ist mit Freiheitsstrafe bis zu drei Jahren, wer die Tat als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ Abs 3: „Der Täter ist nicht zu bestrafen, wenn er freiwillig, bevor die ausgespähten Daten im Sinne des Abs. 1 Z 1 oder 2 verwendet wurden, die Gefahr ihrer Verwendung durch Verständigung der Behörde, des Berechtigten oder auf andere Weise beseitigt. Besteht die Gefahr einer solchen Verwendung nicht oder ist sie ohne Zutun des Täters beseitigt worden, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, sie zu beseitigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 241a (3 Treffer), § 241b (3), § 241c (0), § 241d (0), § 241e (14 Treffer, mehr als zehn:
die übrigen vier nicht gelesen), § 241f (3), § 241g (0), § 241h (0). Nicht abgefragt: VwGH und VfGH. Im Wortlaut (ein Rechtssatz zu mehreren Paragraphen steht einmal):
* § 241a, § 241b, § 241e, § 241f, OGH **RS0122092** (`ECLI:AT:OGH0002:2007:RS0122092`, 15Os6/07g; 15Os35/24x; 2024-05-15): »Bei der E-Card handelt es sich mangels bargeldähnlicher Einsetzbarkeit um kein unbares Zahlungsmittel im Sinne des § 74 Abs 1 Z 10 StGB.« Einordnung: Die E-Card ist mangels bargeldähnlicher Einsetzbarkeit kein unbares Zahlungsmittel. Das Modell führt das als Feld unbar: Ist der Gegenstand kein unbares Zahlungsmittel, gibt es keinen Tatbestand dieses Abschnitts.
* § 241a, § 241b, OGH **RS0120553** (`ECLI:AT:OGH0002:2006:RS0120553`, 15Os135/05z; 2006-02-16): »Die Verwendung gefälschter unbarer Zahlungsmittel bei einem Automaten zur Erlangung von Fahrausweisen für ein öffentliches Verkehrsmittel begründet im Hinblick auf die Unterschiedlichkeit der geschützten Rechtsgüter in echter Konkurrenz die Vergehen des Diebstahls nach § 127 StGB und der Annahme, Weitergabe oder des Besitzes falscher oder verfälschter unbarer Zahlungsmittel nach § 241b StGB (vgl WK-StGB - 2 § 241a Rz 31).« Einordnung: Konkurrenz mit Diebstahl; die Konkurrenzen sind nicht modelliert.
* § 241a, § 241b, OGH **RS0120382** (`ECLI:AT:OGH0002:2005:RS0120382`, 11Os102/05t (11Os103/05i); 2005-12-13): »Mit der tatsächlichen Verwendung des gefälschten unbaren Zahlungsmittels im allgemeinen Zahlungsverkehr setzt der Täter die zur Erfüllung des Tatbestands des § 241b StGB geforderte überschießende Innentendenz um, womit diese strafbare Handlung hinter jene des durch die Benützung dieses Zahlungsmittels qualifizierten Betrugs (§ 147 Abs 1 Z 1 StGB) als stillschweigend subsidiär zurücktritt.« Einordnung: Stillschweigende Subsidiarität gegenüber dem qualifizierten Betrug; nicht modelliert (Konkurrenz).
* § 241e, § 241f, OGH **RS0119780** (`ECLI:AT:OGH0002:2005:RS0119780`, 13Os145/04; 14Os102/05i; 13Os7/06p; 13Os53/06b; 11Os45/17b; 12Os140/21m; 14Os67/23v; 13Os14/24v; 15Os34/25a; 12Os62/25x; 13Os143/25s; 12Os50/26h; 2026-07-01): »Beide Fälle einer Entfremdung unbarer Zahlungsmittel nach § 241e Abs 1 StGB stellen (strafbare) Vorbereitungshandlungen dar, deren eigenständiger Deliktsunwert auch im Fall einer der Entfremdung zeitlich nachfolgenden Begehung eines Vermögensdeliktes unter Benützung des unbaren Zahlungsmittels oder einer Fälschung eines unbaren Zahlungsmittels nach § 241a StGB, je durch denselben Täter, fortbesteht (keine stillschweigende Subsidiarität). Diese Annahme echter (ungleichartiger) Konkurrenz des Vergehens nach § 214e Abs 1 StGB zu später - allenfalls auch von demselben Täter - begangenen Vermögensdelikten liegt auch in der Unterschiedlichkeit der geschützten Rechtsgüter begründet, weil die Entfremdung eines unbaren Zahlungsmittels einen Angriff auf die Sicherheit des Rechts- und Zahlungsverkehrs mit unbaren Zahlungsmitteln darstellt, während die spätere missbräuchliche Verwendung dieses Zahlungsmittels gegen fremdes Vermögen gerichtet ist.« Einordnung: Beide Fälle des § 241e Abs 1 sind Vorbereitungshandlungen mit eigenem Unwert; echte Konkurrenz zu späteren Vermögensdelikten. Konkurrenz, nicht modelliert.
* § 241e, OGH **RS0120530** (`ECLI:AT:OGH0002:2006:RS0120530`, 14Os102/05i; 14Os54/06g; 13Os53/06b; 13Os103/06f; 12Os117/06g; 15Os104/09x; 13Os8/10s; 15Os36/15f (15Os37/15b); 11Os45/17b; 12Os140/21m; 14Os67/23v; 13Os14/24v; 12Os50/26h; 2026-07-01): »Durch die Benutzung des vom Täter entfremdeten unbaren Zahlungsmittels im unbaren Zahlungsverkehr wird der deliktsspezifische vorgelagerte Bereicherungsvorsatz iSd § 241e Abs 1 erster Fall StGB umgesetzt. Damit wird mit der Strafbarkeit nach §§ 146, 147 Abs 1 Z 1 zweiter Fall StGB das zur Vorbereitung dieser (qualifizierten) Tat verwirklichte Delikt nach § 241e Abs 1 StGB verdrängt.« Einordnung: Wird das entfremdete Zahlungsmittel benutzt, verdrängen §§ 146, 147 den § 241e Abs 1. Konkurrenz, nicht modelliert.
* § 241e, OGH **RS0119779** (`ECLI:AT:OGH0002:2005:RS0119779`, 13Os145/04; 12Os62/25x; 12Os104/25y; 2025-11-12): »Ändert der Täter seinen Vorsatz in Bezug auf das von ihm entfremdete unbare Zahlungsmittel, etwa indem er eine Bankomatkarte, die er sich ursprünglich mit dem Vorsatz verschafft hat, sich durch deren Verwendung im Rechtsverkehr unrechtmäßig zu bereichern, in weiterer Folge (allenfalls nach Umsetzung dieses ersten Vorsatzes) nur mehr mit dem Vorsatz behält (unterdrückt), deren Verwendung im Rechtsverkehr zu verhindern, so könnte dieser Sachverhalt (als Fall einer ungleichartigen Realkonkurrenz) zwar sowohl unter § 241e Abs 1 erster Satz StGB als auch unter Abs 3 leg cit subsumiert werden, doch wird der Tatunwert bereits durch eine Verurteilung nach § 241e Abs 1 erster Satz StGB vollständig abgedeckt. Denn die unter § 241e Abs 3 StGB fallende Tathandlung richtet sich gegen dasselbe Rechtsgut (Sicherheit des Rechts- und Zahlungsverkehrs mit unbaren Zahlungsmitteln) und bewirkt keinen über die (mit strengerer Strafe bedrohte) Haupttat (§ 241e Abs 1 erster Fall StGB) hinausreichenden Schaden. Bei einer derartigen Sachverhaltskonstellation ist ein unter § 241e Abs 3 StGB subsumiertes Tatverhalten lediglich mitbestrafte Nachtat einer als Vergehen nach § 241e Abs 1 StGB subsumierbaren (Haupt-)Tat, wird somit als Fall der Scheinkonkurrenz infolge Konsumtion durch den Schuldspruch nach § 241e Abs 1 StGB verdrängt.« Einordnung: Ändert der Täter den Vorsatz, ist die Unterdrückung (Abs 3) mitbestrafte Nachtat des Abs 1. Konkurrenz, nicht modelliert; das Modell prüft je Zahlungsmittel eine Vorsatzrichtung.
* § 241e, OGH **RS0119778** (`ECLI:AT:OGH0002:2005:RS0119778`, 13Os145/04; 12Os62/25x; 12Os104/25y; 2025-11-12): »Die gesetzlichen Tatbestände nach § 241e Abs 1 erster Fall StGB und nach Abs 3 leg cit stehen zueinander im Verhältnis der Exklusivität. Denn auf Grund der in beiden Tatbeständen enthaltenen widerstreitenden Merkmale in Bezug auf die subjektive Tatseite ist begrifflich unmöglich, dass ein Täter in Bezug auf ein entfremdetes unbares Zahlungsmittel zur selben Zeit die in diesen Bestimmungen enthaltenen unterschiedlichen Vorsatzrichtungen entwickelt. Begrifflich möglich ist jedoch eine Fallgestaltung, bei der vom Täter in einem Zugriff mehrere unbare Zahlungsmittel entfremdet werden und sein Vorsatz von vorne herein in Ansehung einzelner dieser Zahlungsmittel auf die Zweckbestimmung des § 241e Abs 1 erster und zweiter Fall StGB und in Ansehung der restlichen Zahlungsmittel auf die Zweckbestimmung des Abs 3 leg cit gerichtet ist.« Einordnung: Abs 1 erster Fall und Abs 3 stehen zueinander in Exklusivität: Die Vorsatzrichtungen (Bereicherung, Fälschung ermöglichen, Verwendung verhindern) schließen einander aus. Das Modell führt je Sachverhalt genau eine Vorsatzrichtung (Feld richtung, `abs1_abs3_exklusiv`); mehrere Zahlungsmittel mit verschiedenen Richtungen sind mehrere Sachverhalte.
* § 241e, OGH **RS0120979** (`ECLI:AT:OGH0002:2006:RS0120979`, 13Os53/06b; 15Os34/25a; 2025-06-04): »Aus der Systematik des Besonderen Teils des StGB ist ungeachtet des Umstandes, dass eine höhere Strafdrohung der Annahme von Subsidiarität nicht zwingend entgegensteht, kein tragfähiges Argument für ein Zurücktreten des § 241e Abs 1 erster Satz StGB gegenüber Diebstahl nach Maßgabe dieses Scheinkonkurrenztypus zu gewinnen. Schon wegen der mit der Entfremdung des unbaren Zahlungsmittels über den nachfolgenden Diebstahl hinausgehenden Rechtsgutbeeinträchtigung (vgl WK2 Vorbem §§ 241a-241g Rz 4) kommt eine Verdrängung des §241e Abs 1 erster Satz StGB unter dem Gesichtspunkt einer Konsumtion als straflose Vortat nicht in Frage (vgl WK2 Vorbem §§ 28-31 Rz 40, 53, 68), sodass im Verhältnis zu - wie immer qualifiziertem - Diebstahl stets von echter Konkurrenz auszugehen ist (WK2 § 241e Rz 31f).« Einordnung: Zum Diebstahl besteht stets echte Konkurrenz; nicht modelliert.
* § 241e, OGH **RS0119423** (`ECLI:AT:OGH0002:2004:RS0119423`, 15Os114/04; 13Os114/04; 11Os131/04; 13Os145/04; 15Os99/05f; 14Os2/06k; 13Os53/06b; 15Os35/06w; 12Os88/07v; 12Os69/09b; 15Os35/24x; 2024-05-15): »Bankomatkarten fallen unter den seit 1. Mai 2004 in § 74 Abs 1 Z 10 StGB verankerten Begriff der unbaren Zahlungsmittel und sind daher Tatobjekt des neu geschaffenen § 241e StGB. Die Strafbestimmung des § 241e Abs 3 StGB enthält die gleiche Strafdrohung wie § 229 Abs 1 StGB. Sie ist daher gemäß §§ 1 und 61 StGB auch auf eine vor dem 1. Mai 2004 begangene Unterdrückung einer Bankomatkarte anzuwenden. Zu § 241e Abs 3 StGB steht § 229 Abs 1 StGB im Verhältnis stillschweigender Subsidiarität.« Einordnung: Bankomatkarten sind unbare Zahlungsmittel (Tatobjekt des § 241e); § 229 Abs 1 ist zu § 241e Abs 3 stillschweigend subsidiär. Das erste ist im Feld unbar vorausgesetzt, das zweite eine Konkurrenzregel, nicht modelliert; die Frage der Rückwirkung (§§ 1, 61) ist nicht Gegenstand.
* § 241e, OGH **RS0095694** (`ECLI:AT:OGH0002:1976:RS0095694`, 12Os43/76; 13Os29/80; 13Os109/80; 9Os99/80; 12Os93/81; 10Os15/82; 10Os58/82; 9Os11/84; 10Os196/84; 11Os43/87; 13Os133/88; 13Os163/89; 11Os29/93; 11Os32/03; 13Os49/15b; 14Os8/22s; 2022-03-30): »Als "Unterdrücken" im Sinne des § 229 Abs 1 StGB ist jede (vorsätzliche) Handlung anzusehen, die die Urkunde zwar unversehrt erhält, den Berechtigten jedoch um die Möglichkeit bringt, sich ihrer zu bedienen.« Einordnung: Gelesen, zu § 229 Abs 1 (Urkundenunterdrückung): Unterdrücken bedeutet, die Urkunde zwar unversehrt zu erhalten, den Berechtigten aber um die Möglichkeit zu bringen, sich ihrer zu bedienen. Für § 241e Abs 3 ist das eine Analogie zum Begriff, nicht ein Rechtssatz zu § 241e; nicht modelliert (Handlung ist ein Konstruktor).
* § 241f, OGH **RS0121421** (`ECLI:AT:OGH0002:2006:RS0121421`, 13Os103/06f; 2006-11-08): »Unter den Begriff der entfremdeten unbaren Zahlungsmittel fallen auch […]« Einordnung: Auch „eigene“ Kreditkarten, die der Täter durch Täuschung vom Aussteller erlangt hat, sind entfremdet. Das Modell führt sie als Beschaffenheit.nichtAlleinVerfuegbar (`eigene_karte_durch_taeuschung`).
Gelesen und gestrichen (kein Bezug zu unbaren Zahlungsmitteln): RS0118718 (Tatobjekt der Urkundenunterdrückung nach § 229, jede einzelne Urkunde) und RS0087902 (gewerbsmäßige Suchtgifterzeugung nach dem SMG). Die Übertragung der Gewerbsmäßigkeit auf § 70 wäre eine Lehrmeinung; das Modell führt die Gewerbsmäßigkeit als Wertung des Aufrufers.
Zu § 241c, § 241d, § 241g und § 241h wurde kein Rechtssatz gefunden.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **Reichweite der Tätigen Reue nach § 241g:** Der Wortlaut nennt „die §§ 241e und 241f“, also auch die Unterdrückung nach § 241e Abs 3, bei der die Gefahr der Verwendung nicht im Verhalten liegt (der Täter will die Verwendung verhindern). Das Modell wendet die Reue nach dem Wortlaut auf alle Handlungen an; ob sie bei Abs 3 einen Anwendungsbereich hat, sagt der Wortlaut nicht, Rechtsprechung dazu wurde nicht gelesen.
* **„Entfremdet“ in § 241f:** § 241f spricht von einem „entfremdeten“ unbaren Zahlungsmittel, § 241e von einem, „über das er nicht oder nicht allein verfügen darf“. Das Modell setzt beides gleich (Beschaffenheit.nichtAlleinVerfuegbar); RS0121421 stützt das für „eigene“ Karten, die durch Täuschung erlangt wurden.
* **Gewerbsmäßigkeit und kriminelle Vereinigung (§ 70, § 278):** Der Wortlaut verweist nicht; das Modell führt beide als Wertungen des Aufrufers.

## Befunde

* **Vorsatzrichtungen schließen einander aus (`abs1_abs3_exklusiv`):** Verschaffen (§ 241e Abs 1) setzt Bereicherungs- oder Fälschungsvorsatz voraus, Unterdrücken (Abs 3) den Vorsatz, die Verwendung zu verhindern; mit der jeweils anderen Richtung ist die Handlung nicht erfasst (RS0119778).
* **Strafrahmen mit Qualifikationen (`qualifikationen_staffel`):** § 241a, § 241e Abs 1: gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre; § 241b, § 241f: nur als Mitglied einer kriminellen Vereinigung; § 241h: gewerbsmäßig bis zu drei Jahre, als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre. Ist eine strengere Stufe offen, ist das Ergebnis offen (`qualifikation_offen`).
* **Verbrechen und Vergehen (`verbrechen_vergehen`):** Die Grundtatbestände sind Vergehen (bis zu drei Jahren sind noch keine „mehr als drei Jahre“), die Qualifikation mit sechs Monaten bis fünf Jahren macht jede Tat zum Verbrechen; § 241h Abs 2 gewerbsmäßig (drei Jahre) ist noch ein Vergehen.
* **Eigene Kreditkarte durch Täuschung (`eigene_karte_durch_taeuschung`):** Wer sich eine Karte, über die er nicht allein verfügen darf, mit Bereicherungsvorsatz verschafft, erfüllt § 241e Abs 1; RS0121421 rechnet auch Karten dazu, die er vom Aussteller durch Täuschung erlangt hat.
* **Kein unbares Zahlungsmittel, kein Tatbestand (`ecard_kein_tatbestand`):** Bei der E-Card gibt das Modell keinen Tatbestand dieses Abschnitts aus; das heißt nicht, dass das Verhalten straflos ist (andere Tatbestände sind nicht geprüft).
* **Tätige Reue (`reue_abs1`, `reue_abs2`, `reue_freiwilligkeit`):** Aufgehoben ist die Strafe bei freiwilliger Beseitigung der Gefahr vor der Verwendung (Abs 1) und bei freiwilligem, ernstlichem Bemühen, wenn die Gefahr gar nicht bestand oder ohne Zutun beseitigt wurde (Abs 2). Ist die Freiwilligkeit offen, ist die Aufhebung offen.

**Annahmen:**
* Strafrahmen in ganzen Monaten; „bis zu“ ohne Untergrenze heißt Untergrenze 0 (§ 18 Abs 2 nicht modelliert).
* Der Vorsatz ist eine Wertung je Vorsatzrichtung; die Richtungen sind im Wortlaut je Tatbestand genannt (Richtung.verwendungWieEchtes, faelschungErmoeglichen, entfremdungErmoeglichen, bereicherung, verwendungVerhindern).
* Die Handlungsvarianten eines Tatbestands (etwa übernehmen, verschaffen, befördern, überlassen, einführen, ausführen, verbreiten, bereitstellen und besitzen in § 241b) haben denselben Strafrahmen und sind in einem Konstruktor zusammengefasst; die Prüfung der einzelnen Variante ist Tatsache des Aufrufers.
* Beschaffenheit nur dort geprüft, wo der Wortlaut sie verlangt: falsch oder verfälscht bei § 241b, nicht allein verfügbar (entfremdet) bei §§ 241e und 241f.

## Nicht modelliert

* Konkurrenzen (Betrug, Diebstahl, Urkundenunterdrückung), Versuch, Beteiligung, Verjährung, Strafbemessung.
* Der Begriff „unbares Zahlungsmittel“ (§ 74 Abs 1 Z 10) im Einzelnen, die kriminelle Vereinigung (§ 278 Abs 3) und die Gewerbsmäßigkeit (§ 70) sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 241a bis 241h StGB (unbare Zahlungsmittel, Tätige Reue) | `beurteile`, `aufhebung`

namespace AustrianLawLean.StGB.UnbareZahlungsmittel

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ heißt nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
  | strafbar (vonMonate bisMonate : Nat) (tagessaetze : Option Nat)
  /-- Der Tatbestand ist erfüllt, aber der Täter ist nach der Tätigen Reue nicht zu bestrafen. -/
  | strafaufgehoben
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b _ => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-- Die Handlung. Die Konstruktoren nennen die Stelle, die sie umsetzen. -/
inductive Handlung where
  /-- Ein falsches unbares Zahlungsmittel herstellen (§ 241a Abs 1). -/
  | herstellenFalsches
  /-- Ein echtes unbares Zahlungsmittel verfälschen (§ 241a Abs 1). -/
  | verfaelschenEchtes
  /-- Ein falsches oder verfälschtes unbares Zahlungsmittel übernehmen, sich oder einem anderen verschaffen, befördern, überlassen, einführen, ausführen, verbreiten,
      bereitstellen oder sonst besitzen (§ 241b Abs 1). -/
  | annahmeWeitergabeBesitzFalsches
  /-- Ein Mittel oder Werkzeug, das ersichtlich zur Fälschung oder Entfremdung bestimmt ist, anfertigen, übernehmen, verschaffen, überlassen oder besitzen (§ 241c). -/
  | vorbereitungMittelWerkzeug
  /-- Sich ein unbares Zahlungsmittel, über das er nicht oder nicht allein verfügen darf, verschaffen (§ 241e Abs 1). -/
  | verschaffenNichtAlleinVerfuegbares
  /-- Ein unbares Zahlungsmittel, über das er nicht oder nicht allein verfügen darf, vernichten, beschädigen oder unterdrücken (§ 241e Abs 3). -/
  | vernichtenBeschaedigenUnterdruecken
  /-- Ein entfremdetes unbares Zahlungsmittel übernehmen, sich oder einem anderen verschaffen, befördern, überlassen, einführen, ausführen, verbreiten, bereitstellen oder
      sonst besitzen (§ 241f Abs 1). -/
  | annahmeWeitergabeBesitzEntfremdetes
  /-- Daten eines unbaren Zahlungsmittels ausspähen (§ 241h Abs 1). -/
  | ausspaehenVonDaten
  deriving DecidableEq, Repr

/-- Die Richtung des Vorsatzes. -/
inductive Richtung where
  /-- Vorsatz, dass das Zahlungsmittel im Rechtsverkehr wie ein echtes verwendet werde (§§ 241a, 241b). -/
  | verwendungWieEchtes
  /-- Vorsatz, sich oder einem anderen eine Fälschung unbarer Zahlungsmittel (§ 241a) zu ermöglichen. -/
  | faelschungErmoeglichen
  /-- Vorsatz, sich oder einem anderen eine Entfremdung nach § 241e Abs 1 zu ermöglichen (§ 241c). -/
  | entfremdungErmoeglichen
  /-- Vorsatz, dass er oder ein Dritter durch die Verwendung im Rechtsverkehr unrechtmäßig bereichert werde. -/
  | bereicherung
  /-- Vorsatz, die Verwendung im Rechtsverkehr zu verhindern (§ 241e Abs 3). -/
  | verwendungVerhindern
  /-- Ein anderer oder kein tatbestandsmäßiger Vorsatz. -/
  | andere
  deriving DecidableEq, Repr

/-- Welche Beschaffenheit hat das Zahlungsmittel? -/
inductive Beschaffenheit where
  /-- Falsch hergestellt oder verfälscht. -/
  | falschOderVerfaelscht
  /-- Echt, aber der Täter darf über das Zahlungsmittel nicht oder nicht allein verfügen (entfremdet; auch „eigene“ Karte, die durch Täuschung erlangt wurde, RS0121421). -/
  | nichtAlleinVerfuegbar
  /-- Echt, und der Täter darf allein darüber verfügen. -/
  | allein
  deriving DecidableEq, Repr

/-- Der Sachverhalt. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Die Handlung. -/
  handlung : Handlung
  /-- Das Zahlungsmittel ist ein unbares Zahlungsmittel im Sinn des § 74 Abs 1 Z 10 (nicht etwa die E-Card, RS0122092). -/
  unbar : Bool
  /-- Beschaffenheit des Zahlungsmittels; maßgebend bei § 241b (falsch oder verfälscht) und bei §§ 241e, 241f (nicht allein verfügbar). -/
  beschaffenheit : Beschaffenheit
  /-- Die Richtung des Vorsatzes. -/
  richtung : Richtung
  /-- Der Vorsatz in dieser Richtung liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  /-- Nur bei § 241c: Das Mittel oder Werkzeug ist nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt (Wertung). Sonst ohne Wirkung. -/
  mittelErsichtlichBestimmt : Wertung := .offen
  /-- Die Tat wird gewerbsmäßig begangen (§ 70; Wertung). Wirkt bei §§ 241a, 241e Abs 1 und 241h. -/
  gewerbsmaessig : Wertung := .offen
  /-- Die Tat wird als Mitglied einer kriminellen Vereinigung begangen (§ 278 Abs 3; Wertung). Wirkt bei §§ 241a, 241b, 241e Abs 1, 241f, 241h. -/
  kriminelleVereinigung : Wertung := .offen
  deriving Repr

/-- Welche Beschaffenheit verlangt die Handlung? -/
def beschaffenheitPasst : Handlung → Beschaffenheit → Bool
  | .annahmeWeitergabeBesitzFalsches, b => decide (b = .falschOderVerfaelscht)
  | .verschaffenNichtAlleinVerfuegbares, b => decide (b = .nichtAlleinVerfuegbar)
  | .vernichtenBeschaedigenUnterdruecken, b => decide (b = .nichtAlleinVerfuegbar)
  | .annahmeWeitergabeBesitzEntfremdetes, b => decide (b = .nichtAlleinVerfuegbar)
  | _, _ => true

/-- Welche Vorsatzrichtungen kennt der Tatbestand? Die Richtungen von § 241e Abs 1 (Bereicherung, Fälschung ermöglichen) und Abs 3 (Verwendung verhindern) sind getrennt. -/
def richtungPasst : Handlung → Richtung → Bool
  | .herstellenFalsches, r => decide (r = .verwendungWieEchtes)
  | .verfaelschenEchtes, r => decide (r = .verwendungWieEchtes)
  | .annahmeWeitergabeBesitzFalsches, r => decide (r = .verwendungWieEchtes)
  | .vorbereitungMittelWerkzeug, r => decide (r = .faelschungErmoeglichen ∨ r = .entfremdungErmoeglichen)
  | .verschaffenNichtAlleinVerfuegbares, r => decide (r = .bereicherung ∨ r = .faelschungErmoeglichen)
  | .vernichtenBeschaedigenUnterdruecken, r => decide (r = .verwendungVerhindern)
  | .annahmeWeitergabeBesitzEntfremdetes, r => decide (r = .bereicherung ∨ r = .faelschungErmoeglichen)
  | .ausspaehenVonDaten, r => decide (r = .bereicherung ∨ r = .faelschungErmoeglichen)

/-- Der Strafrahmen mit den Qualifikationen. Gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung ist bei §§ 241a und 241e Abs 1 gleich streng (sechs Monate bis fünf
    Jahre); bei § 241h ist die kriminelle Vereinigung strenger als die Gewerbsmäßigkeit. Eine offene strengere Stufe lässt das Ergebnis offen. -/
def rahmen (h : Handlung) (gewerbsmaessig kriminelleVereinigung : Wertung) : Ergebnis :=
  match h with
  | .herstellenFalsches =>
      match oder gewerbsmaessig kriminelleVereinigung with
      | ja => .strafbar 6 60 none
      | nein => .strafbar 0 36 none
      | offen => .offen
  | .verfaelschenEchtes =>
      match oder gewerbsmaessig kriminelleVereinigung with
      | ja => .strafbar 6 60 none
      | nein => .strafbar 0 36 none
      | offen => .offen
  | .annahmeWeitergabeBesitzFalsches =>
      match kriminelleVereinigung with
      | ja => .strafbar 6 60 none
      | nein => .strafbar 0 12 (some 720)
      | offen => .offen
  | .vorbereitungMittelWerkzeug => .strafbar 0 24 none
  | .verschaffenNichtAlleinVerfuegbares =>
      match oder gewerbsmaessig kriminelleVereinigung with
      | ja => .strafbar 6 60 none
      | nein => .strafbar 0 24 none
      | offen => .offen
  | .vernichtenBeschaedigenUnterdruecken => .strafbar 0 12 (some 720)
  | .annahmeWeitergabeBesitzEntfremdetes =>
      match kriminelleVereinigung with
      | ja => .strafbar 6 60 none
      | nein => .strafbar 0 12 (some 720)
      | offen => .offen
  | .ausspaehenVonDaten =>
      match kriminelleVereinigung with
      | ja => .strafbar 6 60 none
      | nein =>
          match gewerbsmaessig with
          | ja => .strafbar 0 36 none
          | nein => .strafbar 0 12 (some 720)
          | offen => .offen
      | offen => .offen

/-- Die Prüfung der Tatbestände dieses Moduls.

    @key p241a/abs1, p241a/abs2
    @key p241b/abs1, p241b/abs2
    @key p241c/t1
    @key p241e/abs1/satz1, p241e/abs1/satz2, p241e/abs2, p241e/abs3
    @key p241f/abs1, p241f/abs2
    @key p241h/abs1, p241h/abs2

    Zuerst die feststehenden Ausschlüsse (kein unbares Zahlungsmittel, falsche Beschaffenheit, falsche Vorsatzrichtung), dann die Wertungen (Vorsatz, bei § 241c die
    ersichtliche Bestimmung; `nein` schlägt `offen`), dann der Strafrahmen mit den Qualifikationen. -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  if !s.unbar then .keinTatbestand
  else if !(beschaffenheitPasst s.handlung s.beschaffenheit) then .keinTatbestand
  else if !(richtungPasst s.handlung s.richtung) then .keinTatbestand
  else
    let bestimmt : Wertung :=
      match s.handlung with
      | .vorbereitungMittelWerkzeug => s.mittelErsichtlichBestimmt
      | _ => ja
    match und s.vorsatz bestimmt with
    | nein => .keinTatbestand
    | offen => .offen
    | ja => rahmen s.handlung s.gewerbsmaessig s.kriminelleVereinigung

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): Herstellen einer falschen Karte, weder gewerbsmäßig noch als Mitglied einer kriminellen Vereinigung. -/
def vollerSachverhalt : Sachverhalt :=
  { handlung := .herstellenFalsches, unbar := true, beschaffenheit := .falschOderVerfaelscht, richtung := .verwendungWieEchtes,
    vorsatz := .ja, mittelErsichtlichBestimmt := .ja, gewerbsmaessig := .nein, kriminelleVereinigung := .nein }

/-- Befund (§ 241a): Herstellen und Verfälschen bis zu drei Jahren; gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre. -/
theorem p241a_beispiele :
    beurteile vollerSachverhalt = .strafbar 0 36 none ∧
    beurteile { vollerSachverhalt with handlung := .verfaelschenEchtes, beschaffenheit := .allein } = .strafbar 0 36 none ∧
    beurteile { vollerSachverhalt with gewerbsmaessig := .ja } = .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with kriminelleVereinigung := .ja } = .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 241b): Weitergabe und Besitz falscher Zahlungsmittel bis zu einem Jahr oder 720 Tagessätze; als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre;
    Gewerbsmäßigkeit ändert den Rahmen nicht; ein echtes Zahlungsmittel ist nicht Gegenstand dieser Norm. -/
theorem p241b_beispiele :
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzFalsches } = .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzFalsches, kriminelleVereinigung := .ja } = .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzFalsches, gewerbsmaessig := .ja } = .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzFalsches, beschaffenheit := .allein } = .keinTatbestand := by
  decide

/-- Befund (§ 241c): Die Vorbereitung hat den Rahmen bis zu zwei Jahren, wenn das Mittel ersichtlich bestimmt ist und der Vorsatz Fälschung oder Entfremdung gilt; sonst kein
    Tatbestand, offen bei offener Bestimmung; Qualifikationen gibt es nicht. -/
theorem p241c_beispiele :
    beurteile { vollerSachverhalt with handlung := .vorbereitungMittelWerkzeug, richtung := .faelschungErmoeglichen } = .strafbar 0 24 none ∧
    beurteile { vollerSachverhalt with handlung := .vorbereitungMittelWerkzeug, richtung := .entfremdungErmoeglichen } = .strafbar 0 24 none ∧
    beurteile { vollerSachverhalt with handlung := .vorbereitungMittelWerkzeug, richtung := .faelschungErmoeglichen, mittelErsichtlichBestimmt := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with handlung := .vorbereitungMittelWerkzeug, richtung := .faelschungErmoeglichen, mittelErsichtlichBestimmt := .offen } = .offen ∧
    beurteile { vollerSachverhalt with handlung := .vorbereitungMittelWerkzeug, richtung := .bereicherung } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with handlung := .vorbereitungMittelWerkzeug, richtung := .faelschungErmoeglichen, gewerbsmaessig := .ja, kriminelleVereinigung := .ja } =
      .strafbar 0 24 none := by
  decide

/-- Befund (§ 241e): Verschaffen bis zu zwei Jahren (Bereicherung oder Fälschung), qualifiziert sechs Monate bis fünf Jahre; Unterdrücken (Abs 3) bis zu einem Jahr oder 720 Tagessätze,
    ohne Qualifikation. -/
theorem p241e_beispiele :
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung } = .strafbar 0 24 none ∧
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .faelschungErmoeglichen } = .strafbar 0 24 none ∧
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung, gewerbsmaessig := .ja } =
      .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung, kriminelleVereinigung := .ja } =
      .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with handlung := .vernichtenBeschaedigenUnterdruecken, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .verwendungVerhindern } =
      .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .vernichtenBeschaedigenUnterdruecken, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .verwendungVerhindern, gewerbsmaessig := .ja, kriminelleVereinigung := .ja } = .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .allein, richtung := .bereicherung } = .keinTatbestand := by
  decide

/-- **Satz (RS0119778, Exklusivität):** Verschaffen (Abs 1) setzt Bereicherungs- oder Fälschungsvorsatz voraus, Unterdrücken (Abs 3) den Vorsatz, die Verwendung zu verhindern;
    mit der jeweils anderen Richtung ist die Handlung nicht erfasst, auch bei feststehendem Vorsatz. -/
theorem abs1_abs3_exklusiv :
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .verwendungVerhindern } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with handlung := .vernichtenBeschaedigenUnterdruecken, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with handlung := .vernichtenBeschaedigenUnterdruecken, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .faelschungErmoeglichen } = .keinTatbestand := by
  decide

/-- Befund (RS0121421): Die „eigene“ Kreditkarte, die der Täter durch Täuschung vom Aussteller erlangt hat und über die er nicht allein verfügen darf, ist entfremdet: Sie ist
    Gegenstand von § 241e Abs 1 und § 241f. -/
theorem eigene_karte_durch_taeuschung :
    beurteile { vollerSachverhalt with handlung := .verschaffenNichtAlleinVerfuegbares, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung } = .strafbar 0 24 none ∧
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzEntfremdetes, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung } = .strafbar 0 12 (some 720) := by
  decide

/-- Befund (§ 241f): Annahme, Weitergabe und Besitz entfremdeter Zahlungsmittel bis zu einem Jahr oder 720 Tagessätze, als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre;
    ein falsches Zahlungsmittel (§ 241b) ist hier nicht Gegenstand. -/
theorem p241f_beispiele :
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzEntfremdetes, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .faelschungErmoeglichen } = .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzEntfremdetes, beschaffenheit := .nichtAlleinVerfuegbar, richtung := .bereicherung, kriminelleVereinigung := .ja } =
      .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzEntfremdetes, beschaffenheit := .falschOderVerfaelscht, richtung := .bereicherung } = .keinTatbestand := by
  decide

/-- Befund (§ 241h): Ausspähen bis zu einem Jahr oder 720 Tagessätze; gewerbsmäßig bis zu drei Jahren; als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre (strenger
    als die Gewerbsmäßigkeit, auch wenn beide vorliegen). -/
theorem p241h_beispiele :
    beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .bereicherung } = .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .faelschungErmoeglichen } = .strafbar 0 12 (some 720) ∧
    beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .bereicherung, gewerbsmaessig := .ja } = .strafbar 0 36 none ∧
    beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .bereicherung, kriminelleVereinigung := .ja } = .strafbar 6 60 none ∧
    beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .bereicherung, gewerbsmaessig := .ja, kriminelleVereinigung := .ja } = .strafbar 6 60 none := by
  decide

/-- **Satz (Staffel):** Gewerbsmäßigkeit und kriminelle Vereinigung wirken bei den Tatbeständen verschieden: bei § 241a gleich, bei § 241b und § 241f nur die kriminelle Vereinigung, bei § 241h
    gestaffelt, bei § 241c und § 241e Abs 3 gar nicht. -/
theorem qualifikationen_staffel :
    rahmen .herstellenFalsches ja nein = rahmen .herstellenFalsches nein ja ∧
    rahmen .annahmeWeitergabeBesitzFalsches ja nein = rahmen .annahmeWeitergabeBesitzFalsches nein nein ∧
    rahmen .annahmeWeitergabeBesitzEntfremdetes ja nein = rahmen .annahmeWeitergabeBesitzEntfremdetes nein nein ∧
    rahmen .ausspaehenVonDaten ja nein ≠ rahmen .ausspaehenVonDaten nein ja ∧
    rahmen .vorbereitungMittelWerkzeug ja ja = rahmen .vorbereitungMittelWerkzeug nein nein ∧
    rahmen .vernichtenBeschaedigenUnterdruecken ja ja = rahmen .vernichtenBeschaedigenUnterdruecken nein nein := by
  decide

/-- **Satz (offene Qualifikation):** Ist die strengere Stufe offen, ist das Ergebnis offen; steht die strengste Stufe fest, hängt es von der offenen schwächeren nicht ab. -/
theorem qualifikation_offen :
    rahmen .herstellenFalsches offen nein = .offen ∧
    rahmen .herstellenFalsches offen ja = .strafbar 6 60 none ∧
    rahmen .annahmeWeitergabeBesitzFalsches offen offen = .offen ∧
    rahmen .annahmeWeitergabeBesitzFalsches offen ja = .strafbar 6 60 none ∧
    rahmen .ausspaehenVonDaten offen nein = .offen ∧
    rahmen .ausspaehenVonDaten offen ja = .strafbar 6 60 none ∧
    rahmen .ausspaehenVonDaten ja offen = .offen ∧
    rahmen .ausspaehenVonDaten nein nein = .strafbar 0 12 (some 720) := by
  decide

/-- **Satz (E-Card, RS0122092):** Ist der Gegenstand kein unbares Zahlungsmittel, gibt es keinen Tatbestand dieses Abschnitts, was auch sonst feststeht oder offen ist. -/
theorem ecard_kein_tatbestand (s : Sachverhalt) (h : s.unbar = false) : beurteile s = .keinTatbestand := by
  simp [beurteile, h]

/-- **Satz (§ 7 Abs 1):** Ohne Vorsatz in der Richtung ist keine dieser Normen erfüllt, was auch sonst feststeht oder offen ist. -/
theorem ohne_vorsatz_kein_tatbestand (s : Sachverhalt) (h : s.vorsatz = .nein) : beurteile s = .keinTatbestand := by
  unfold beurteile
  cases s.handlung <;> cases s.mittelErsichtlichBestimmt <;> simp [h, und]

/-- Befund (§ 17): Die Grundtatbestände dieses Abschnitts sind Vergehen (bis zu drei Jahren sind keine „mehr als drei Jahre“); jede Qualifikation mit sechs Monaten bis fünf Jahren macht die
    Tat zum Verbrechen; § 241h Abs 2 gewerbsmäßig (drei Jahre) ist noch ein Vergehen. -/
theorem verbrechen_vergehen :
    (beurteile vollerSachverhalt).deliktsart = some .vergehen ∧
    (beurteile { vollerSachverhalt with gewerbsmaessig := .ja }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with handlung := .annahmeWeitergabeBesitzFalsches, kriminelleVereinigung := .ja }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .bereicherung, gewerbsmaessig := .ja }).deliktsart = some .vergehen ∧
    (beurteile { vollerSachverhalt with handlung := .ausspaehenVonDaten, richtung := .bereicherung, kriminelleVereinigung := .ja }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with vorsatz := .nein }).deliktsart = none := by
  decide

/-! ## Tätige Reue (§§ 241d, 241g, § 241h Abs 3) -/

/-- Ergebnis der Prüfung der Strafaufhebung. -/
inductive Strafaufhebung where
  /-- Der Täter ist nach der Tätigen Reue nicht zu bestrafen. -/
  | aufgehoben
  /-- Kein Aufhebungsgrund (das heißt nicht: strafbar). -/
  | nichtGegeben
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Umstände der Tätigen Reue. -/
structure Reue where
  /-- Die Reue geschah freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Abs 1: Das falsche oder entfremdete Zahlungsmittel (das Mittel oder Werkzeug, die ausgespähten Daten) ist schon im Rechtsverkehr oder zur Fälschung verwendet worden. -/
  schonVerwendet : Bool
  /-- Abs 1: Die Gefahr einer solchen Verwendung ist beseitigt (durch Vernichtung, Übergabe an die Behörde, Verständigung des Berechtigten oder auf andere Art). -/
  gefahrBeseitigt : Bool
  /-- Abs 2: Die Gefahr bestand nicht oder wurde ohne Zutun des Täters beseitigt. -/
  gefahrBestandNichtOderOhneZutun : Bool
  /-- Abs 2: Der Täter hat sich in Unkenntnis dessen freiwillig und ernstlich bemüht, die Gefahr zu beseitigen (Wertung). -/
  ernstlichBemueht : Wertung := .offen
  deriving Repr

/-- Die Regelung der Tätigen Reue. -/
inductive ReueNorm where
  /-- § 241d: für die §§ 241a bis 241c. -/
  | p241d
  /-- § 241g: für die §§ 241e und 241f. -/
  | p241g
  /-- § 241h Abs 3: für § 241h. -/
  | p241h
  deriving DecidableEq, Repr

/-- Welche Regelung der Tätigen Reue gilt für die Handlung? -/
def Handlung.reueNorm : Handlung → ReueNorm
  | .herstellenFalsches | .verfaelschenEchtes | .annahmeWeitergabeBesitzFalsches | .vorbereitungMittelWerkzeug => .p241d
  | .verschaffenNichtAlleinVerfuegbares | .vernichtenBeschaedigenUnterdruecken | .annahmeWeitergabeBesitzEntfremdetes => .p241g
  | .ausspaehenVonDaten => .p241h

/-- Die Strafaufhebung der Regelung `n` für die Handlung `h`; gehört die Handlung nicht zu dieser Regelung, gibt es keinen Aufhebungsgrund.

    @key p241d/abs1, p241d/abs2
    @key p241g/abs1, p241g/abs2
    @key p241h/abs3

    Abs 1: freiwillig, bevor verwendet worden ist, und die Gefahr beseitigt. Abs 2: die Gefahr bestand nicht oder wurde ohne Zutun beseitigt, und der Täter hat sich freiwillig und
    ernstlich bemüht. Eines von beiden genügt. -/
def aufhebung (h : Handlung) (n : ReueNorm) (r : Reue) : Strafaufhebung :=
  let abs1 : Wertung := und r.freiwillig (ofBool (!r.schonVerwendet && r.gefahrBeseitigt))
  let abs2 : Wertung := und r.freiwillig (und (ofBool r.gefahrBestandNichtOderOhneZutun) r.ernstlichBemueht)
  if h.reueNorm = n then
    match oder abs1 abs2 with
    | ja => .aufgehoben
    | nein => .nichtGegeben
    | offen => .offen
  else .nichtGegeben

/-- Wendet die Strafaufhebung an. Beim erfüllten Tatbestand gilt sie wie festgestellt. Ist der Tatbestand offen und steht die Aufhebung fest, ist der Täter nach dieser Bestimmung so oder so
    nicht zu bestrafen: `strafaufgehoben` (feststehend schlägt offen); fehlender Tatbestand bleibt fehlender Tatbestand. -/
def Ergebnis.mitAufhebung (e : Ergebnis) (a : Strafaufhebung) : Ergebnis :=
  match e with
  | .strafbar v b t =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | .nichtGegeben => .strafbar v b t
    | .offen => .offen
  | .offen =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | _ => .offen
  | e => e

/-- Eine Reue nach Abs 1 (Beispiel). -/
def volleReue : Reue :=
  { freiwillig := .ja, schonVerwendet := false, gefahrBeseitigt := true, gefahrBestandNichtOderOhneZutun := false, ernstlichBemueht := .nein }

/-- **Satz (Abs 1):** Freiwillig vor der Verwendung und mit beseitigter Gefahr ist die Strafe aufgehoben; wurde das Zahlungsmittel schon verwendet oder ist die Gefahr nicht beseitigt, nicht. -/
theorem reue_abs1 :
    aufhebung .herstellenFalsches .p241d volleReue = .aufgehoben ∧
    aufhebung .herstellenFalsches .p241d { volleReue with schonVerwendet := true } = .nichtGegeben ∧
    aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false } = .nichtGegeben := by
  decide

/-- **Satz (Abs 2):** Bestand die Gefahr nicht oder wurde sie ohne Zutun beseitigt, genügt das freiwillige und ernstliche Bemühen; ohne Bemühen oder ohne Freiwilligkeit nicht. -/
theorem reue_abs2 :
    aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .ja } = .aufgehoben ∧
    aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .nein } = .nichtGegeben ∧
    aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .offen } = .offen ∧
    aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .ja, freiwillig := .nein } = .nichtGegeben ∧
    aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := false, ernstlichBemueht := .ja } = .nichtGegeben := by
  decide

/-- **Satz (Freiwilligkeit):** Ist die Freiwilligkeit offen, ist die Aufhebung offen; ist sie verneint, ist nichts aufgehoben. -/
theorem reue_freiwilligkeit :
    aufhebung .herstellenFalsches .p241d { volleReue with freiwillig := .offen } = .offen ∧
    aufhebung .herstellenFalsches .p241d { volleReue with freiwillig := .nein } = .nichtGegeben := by
  decide

/-- **Beispiel:** Die Tätige Reue hebt eine erfüllte Fälschung auf; ohne Beseitigung der Gefahr bleibt der Rahmen; ist die Reue offen, bleibt das Ergebnis offen. -/
theorem reue_wirkt_auf_tatbestand :
    (beurteile vollerSachverhalt).mitAufhebung (aufhebung .herstellenFalsches .p241d volleReue) = .strafaufgehoben ∧
    (beurteile vollerSachverhalt).mitAufhebung (aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false }) = .strafbar 0 36 none ∧
    (beurteile vollerSachverhalt).mitAufhebung (aufhebung .herstellenFalsches .p241d { volleReue with freiwillig := .offen }) = .offen ∧
    (beurteile { vollerSachverhalt with vorsatz := .nein }).mitAufhebung (aufhebung .herstellenFalsches .p241d volleReue) = .keinTatbestand ∧
    (beurteile { vollerSachverhalt with vorsatz := .offen }).mitAufhebung (aufhebung .herstellenFalsches .p241d volleReue) = .strafaufgehoben ∧
    (beurteile { vollerSachverhalt with vorsatz := .offen }).mitAufhebung (aufhebung .herstellenFalsches .p241d { volleReue with gefahrBeseitigt := false }) = .offen := by
  decide

/-- **Satz (Bindung an die Tat):** Jede Regelung der Tätigen Reue wirkt nur für ihre Taten: § 241d für §§ 241a bis 241c, § 241g für §§ 241e und 241f, § 241h Abs 3 für § 241h; für andere Taten gibt es keinen
    Aufhebungsgrund (das heißt nicht: strafbar). -/
theorem reue_gebunden_an_tat :
    aufhebung .herstellenFalsches .p241d volleReue = .aufgehoben ∧
    aufhebung .vorbereitungMittelWerkzeug .p241d volleReue = .aufgehoben ∧
    aufhebung .herstellenFalsches .p241g volleReue = .nichtGegeben ∧
    aufhebung .herstellenFalsches .p241h volleReue = .nichtGegeben ∧
    aufhebung .verschaffenNichtAlleinVerfuegbares .p241g volleReue = .aufgehoben ∧
    aufhebung .annahmeWeitergabeBesitzEntfremdetes .p241g volleReue = .aufgehoben ∧
    aufhebung .verschaffenNichtAlleinVerfuegbares .p241d volleReue = .nichtGegeben ∧
    aufhebung .ausspaehenVonDaten .p241h volleReue = .aufgehoben ∧
    aufhebung .ausspaehenVonDaten .p241d volleReue = .nichtGegeben ∧
    aufhebung .ausspaehenVonDaten .p241g volleReue = .nichtGegeben := by
  decide

/-- Befund: Die Zahlen der Qualifikationsstufen: Herstellen und Verfälschen (§ 241a) gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre, sonst bis zu drei Jahre; bei beiden Voraussetzungen gleich. -/
theorem qualifikation_zahlen :
    rahmen .herstellenFalsches ja nein = .strafbar 6 60 none ∧
    rahmen .herstellenFalsches nein ja = .strafbar 6 60 none ∧
    rahmen .herstellenFalsches nein nein = .strafbar 0 36 none ∧
    rahmen .verfaelschenEchtes ja nein = .strafbar 6 60 none ∧
    rahmen .verfaelschenEchtes nein ja = .strafbar 6 60 none ∧
    rahmen .verfaelschenEchtes nein nein = .strafbar 0 36 none ∧
    rahmen .verschaffenNichtAlleinVerfuegbares ja nein = .strafbar 6 60 none ∧
    rahmen .verschaffenNichtAlleinVerfuegbares nein ja = .strafbar 6 60 none ∧
    rahmen .verschaffenNichtAlleinVerfuegbares nein nein = .strafbar 0 24 none := by
  decide

end AustrianLawLean.StGB.UnbareZahlungsmittel
