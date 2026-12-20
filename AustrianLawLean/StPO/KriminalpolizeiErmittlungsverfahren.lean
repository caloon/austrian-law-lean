import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Staatsanwaltschaft
import AustrianLawLean.StPO.Wirtschaftsstaatsanwaltschaft
import AustrianLawLean.StPO.ErmittlungsverfahrenErmaechtigung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zusammenwirken, Ermittlungen und Berichte der Kriminalpolizei (§§ 98, 99, 100, 100a StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 98 (`NOR40050557`), § 99 (`NOR40202490`), § 100 (`NOR40267169`), § 100a (`NOR40123709`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84), die Zuständigkeit der WKStA nach § 20a steht in `StPO.Wirtschaftsstaatsanwaltschaft`, der Begriff der Erkundigung (§ 91 Abs 3) in `StPO.ErmittlungsverfahrenErmaechtigung`.

Das Modul rechnet, **wann die Staatsanwaltschaft anzuordnen hat und wann das Gericht tätig wird** (§ 98), **wann die Kriminalpolizei Anordnungen zu befolgen, bei Gefahr im Verzug ohne Anordnung zu handeln und Ermittlungen aufzuschieben hat** (§ 99) sowie **wann sie berichten muss und was ein Bericht enthält** (§ 100: Anfalls-, Anlass-, Zwischen- und Abschlussbericht, Frist von drei Wochen bei fehlendem Anfangsverdacht, Akten) und **was für die WKStA gilt** (§ 100a).

* **§ 98 StPO:**
  * § 98 Abs 1 Satz 1: „Kriminalpolizei und Staatsanwaltschaft haben das Ermittlungsverfahren nach Maßgabe dieses Gesetzes soweit wie möglich im Einvernehmen zu führen.“
  * § 98 Abs 1 Satz 2: „Kann ein solches nicht erzielt werden, so hat die Staatsanwaltschaft die erforderlichen Anordnungen zu erteilen, die von der Kriminalpolizei zu befolgen sind (§ 99 Abs. 1).“
  * § 98 Abs 2: „Das Gericht wird im Ermittlungsverfahren auf Antrag, von Amts wegen gemäß den §§ 104 und 105 Abs. 2 oder auf Grund eines Einspruchs tätig.“
* **§ 99 StPO:**
  * § 99 Abs 1: „Die Kriminalpolizei ermittelt von Amts wegen oder auf Grund einer Anzeige; Anordnungen der Staatsanwaltschaft und des Gerichts (§ 105 Abs. 2) hat sie zu befolgen.“
  * § 99 Abs 2 Satz 1: „Ist für eine Ermittlungsmaßnahme eine Anordnung der Staatsanwaltschaft erforderlich, so kann die Kriminalpolizei diese Befugnis bei Gefahr im Verzug ohne diese Anordnung ausüben.“
  * § 99 Abs 2 Satz 2: „In diesem Fall hat die Kriminalpolizei unverzüglich um Genehmigung anzufragen (§ 100 Abs. 2 Z 2); wird diese nicht erteilt, so hat die Kriminalpolizei die Ermittlungshandlung sogleich zu beenden und den ursprünglichen Zustand soweit wie möglich wieder herzustellen.“
  * § 99 Abs 3: „Erfordert die Anordnung jedoch eine gerichtliche Bewilligung, so ist die Ermittlungsmaßnahme bei Gefahr im Verzug ohne diese Bewilligung nur dann zulässig, wenn das Gesetz dies ausdrücklich vorsieht.“
  * § 99 Abs 4 Satz 1: „Ein Aufschub kriminalpolizeilicher Ermittlungen ist zulässig, wenn“
  * § 99 Abs 4 Z 1: „dadurch die Aufklärung einer wesentlich schwerer wiegenden Straftat oder die Ausforschung eines an der Begehung der strafbaren Handlung führend Beteiligten gefördert wird und mit dem Aufschub keine ernste Gefahr für Leben, Gesundheit, körperliche Unversehrtheit oder Freiheit Dritter verbunden ist, oder“
  * § 99 Abs 4 Z 2: „andernfalls eine ernste Gefahr für Leben, Gesundheit, körperliche Unversehrtheit oder Freiheit einer Person entstehen würde, die auf andere Weise nicht abgewendet werden kann.“
  * § 99 Abs 5 Satz 1: „Die Kriminalpolizei hat die Staatsanwaltschaft von einem Aufschub nach Abs. 4 unverzüglich zu verständigen.“
  * § 99 Abs 5 Satz 2: „Im Fall einer kontrollierten Lieferung, das ist der Transport von Gegenständen aus dem, in das oder durch das Bundesgebiet, ohne dass die Staatsanwaltschaft verpflichtet wäre, nach § 2 Abs. 1 vorzugehen, gelten die Bestimmungen der §§ 71 und 72 des Bundesgesetzes über die justizielle Zusammenarbeit in Strafsachen mit den Mitgliedstaaten der Europäischen Union (EU-JZG) sinngemäß.“
* **§ 100 StPO:**
  * § 100 Abs 1 Satz 1: „Die Kriminalpolizei hat Ermittlungen aktenmäßig festzuhalten, sodass Anlass, Durchführung und Ergebnis dieser Ermittlungen nachvollzogen werden können.“
  * § 100 Abs 1 Satz 2: „Die Ausübung von Zwang und von Befugnissen, die mit einem Eingriff in Rechte verbunden sind, hat sie zu begründen.“
  * § 100 Abs 2 Satz 1: „Die Kriminalpolizei hat der Staatsanwaltschaft schriftlich (Abs. 1) oder im Wege automationsunterstützter Datenverarbeitung zu berichten, wenn und sobald“
  * § 100 Abs 2 Z 1: „sie vom Anfangsverdacht eines schwer wiegenden Verbrechens, insbesondere eines Verbrechens nach den §§ 278b bis 278e und 278g StGB, oder einer sonstigen Straftat von besonderem öffentlichen Interesse (§ 101 Abs. 2 zweiter Satz) Kenntnis erlangt (Anfallsbericht),“
  * § 100 Abs 2 Z 2: „eine Anordnung oder Genehmigung der Staatsanwaltschaft oder eine Entscheidung des Gerichts erforderlich oder zweckmäßig ist oder die Staatsanwaltschaft einen Bericht verlangt (Anlassbericht),“
  * § 100 Abs 2 Z 3: „in einem Verfahren gegen eine bestimmte Person seit der ersten gegen sie gerichteten Ermittlung drei Monate abgelaufen sind, ohne dass berichtet worden ist, oder seit dem letzten Bericht drei Monate vergangen sind (Zwischenbericht),“
  * § 100 Abs 2 Z 4: „Sachverhalt und Tatverdacht soweit geklärt scheinen, dass eine Entscheidung der Staatsanwaltschaft über Anklage, Rücktritt von Verfolgung, Einstellen oder Abbrechen des Verfahrens ergehen kann (Abschlussbericht).“
  * § 100 Abs 3 Satz 1: „Ein Bericht nach Abs. 2 hat – soweit diese Umstände nicht bereits berichtet wurden – insbesondere zu enthalten:“
  * § 100 Abs 3 Z 1: „die Namen der Beschuldigten, oder, soweit diese nicht bekannt sind, die zu ihrer Identifizierung oder Ausforschung nötigen Merkmale, die Taten, deren sie verdächtig sind, und deren gesetzliche Bezeichnung,“
  * § 100 Abs 3 Z 2: „die Namen der Anzeiger, der Opfer und allfälliger weiterer Auskunftspersonen,“
  * § 100 Abs 3 Z 3: „eine zusammenfassende Sachverhaltsdarstellung und das geplante weitere Vorgehen, soweit dieses nicht bereits erörtert oder einer Dienstbesprechung vorbehalten wurde,“
  * § 100 Abs 3 Z 4: „allfällige Anträge der Beschuldigten oder anderer Verfahrensbeteiligter.“
  * § 100 Abs 3a Satz 1: „Die Kriminalpolizei hat der Staatsanwaltschaft auch zu berichten, wenn aus ihrer Sicht kein Anfangsverdacht vorliegt, oder sie Zweifel hat, ob ein Anfangsverdacht vorliegt, zu dessen Aufklärung sie berechtigt und verpflichtet wäre, Ermittlungen zu führen.“
  * § 100 Abs 3a Satz 2: „Dieser Bericht hat ohne unnötigen Aufschub, längstens drei Wochen nach Durchführung der ersten Erkundigung (§ 91 Abs. 3) zu erfolgen.“
  * § 100 Abs 4: „Mit jedem Bericht sind der Staatsanwaltschaft, soweit dies noch nicht geschehen ist, alle für die Beurteilung der Sach- und Rechtslage erforderlichen kriminalpolizeilichen Akten zu übermitteln oder auf elektronischem Weg zugänglich zu machen.“
* **§ 100a StPO:**
  * § 100a Abs 1: „Die Kriminalpolizei hat der WKStA über jeden Verdacht einer im § 20a Abs. 1 erwähnten Straftat gemäß § 100 Abs. 2 Z 1 zu berichten.“
  * § 100a Abs 2 Satz 1: „Die WKStA kann aus Zweckmäßigkeitsgründen und zur Vermeidung von Verzögerungen andere Staatsanwaltschaften um Durchführung einzelner Ermittlungs- oder sonstiger Amtshandlungen ersuchen.“
  * § 100a Abs 2 Satz 2: „Diese sind verpflichtet, die WKStA in vollem Umfang zu unterstützen und Hilfe bei der Strafverfolgung zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 98: 8 Treffer, § 99: 2, § 100: 3, § 100a: 0; alle gespeichert). Nicht abgefragt: VwGH und VfGH. 0 Treffer zu § 100a heißt nur: Unter „StPO §100a“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft.
Gelesen und nicht übernommen: § 98 RS0130933, RS0071437, RS0118018, RS0108095, RS0059365 (Beschlagnahme und gerichtliche Verwahrung nach der früheren Fassung des § 98 Abs 2, vor BGBl I 2004/19), RS0012629, RS0059634 und RS0017594 (zivilrechtliche Folgen der Beschlagnahme, anderer Gegenstand);
§ 99 RS0127790 (zurückgelegte Anzeige macht den Anzeiger nicht zum Beteiligten, anderer Gegenstand), RS0097510 (Nichtigkeit bei Nichteinholung eines Schätzungsgutachtens, frühere Gliederung); § 100 RS0050205 (Gerichtssprache und Urkunden nach der früheren Fassung des § 100),
RS0130320 (keine Rettungspflicht nach § 2 Abs 2 AHG, im Ermittlungsverfahren die Vorlage eines nicht bekannten Berichts über verdeckte Ermittlungen zu beantragen: Gegenstand des AHG).

* **OGH RS0134859** (`ECLI:AT:OGH0002:2024:RS0134859`, Norm StPO § 100 Abs 2): »Die Regelungen zur Abwehr konkreter Gefahren durch Maßnahmen der Sicherheitspolizei und zur Berichterstattung nach § 100 Abs 2 StPO dienen auch dem Schutz von Personen, die aufgrund der Verletzung dieser Pflichten einen Schaden an absolut geschützten Rechten und Rechtsgütern erlitten haben.« Das Modell führt es als Schutzzweck (`berichtspflichtSchuetztGeschaedigte`); der Rechtssatz sagt nichts über die Voraussetzungen der Amtshaftung selbst.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Drei Monate abgelaufen‘ (§ 100 Abs 2 Z 3):** Das Modell rechnet die Monatsfrist wie in den anderen Modulen mit `Datum.plusMonate` (Tag mit gleicher Zahl, sonst letzter Tag des Monats) und verschiebt ein Ende auf einen freien Tag nach § 84 Abs 1 Z 5 (`Fristberechnung84.fristende`); ‚abgelaufen‘ heißt, dass der Tag nach dem Fristende erreicht ist. Ob § 84 auf diese Berichtsfrist ohne Weiteres anzuwenden ist, sagt der Text nicht.
* **‚Letzter Bericht‘ (§ 100 Abs 2 Z 3):** Wurde schon berichtet, zählt der Tag des letzten Berichts, sonst der Tag der ersten gegen die Person gerichteten Ermittlung (`zwischenberichtFristEnde`).
* **‚Erforderlich oder zweckmäßig‘ (§ 100 Abs 2 Z 2):** Beide Alternativen sind eine Wertung (Eingabe); verlangt die Staatsanwaltschaft den Bericht, ist die Pflicht ohne Wertung ausgelöst (`berichtspflicht`).
* **Aufschub nur in zwei Fällen? (§ 99 Abs 4):** Der Absatz sagt, wann ein Aufschub zulässig ist, nicht, dass er sonst unzulässig ist; das Modell führt andere Fälle als `nichtGeregelt` (`aufschubZulaessig`).
* **‚Diese‘ (§ 100a Abs 2 Satz 2):** Ob die Unterstützungspflicht alle anderen Staatsanwaltschaften trifft oder nur die ersuchten, sagt der Text nicht; das Modell führt beide Lesarten als Eingabe (`pflichtErfordertErsuchen`, Voreinstellung offen).
* **Kontrollierte Lieferung (§ 99 Abs 5 Satz 2):** Die Begriffsbestimmung („das ist der Transport von Gegenständen aus dem, in das oder durch das Bundesgebiet, ohne dass die Staatsanwaltschaft verpflichtet wäre, nach § 2 Abs. 1 vorzugehen“) rechnet `istKontrollierteLieferung`; die §§ 71 und 72 EU-JZG gelten dann „sinngemäß“ (`euJzgGiltSinngemaess`). Welchen Inhalt sie haben, sagt das Modul nicht (EU-JZG im Projekt nicht formalisiert). ‚Sinngemäß‘ heißt nur, dass die Bestimmungen mit den Abweichungen anzuwenden sind, die der Zusammenhang verlangt; das Modell nimmt den Verweis als Ergebnis (`besteht`).
* **‚Unverzüglich‘ (§ 99 Abs 2 Satz 2, Abs 5 Satz 1) und ‚ohne unnötigen Aufschub‘ (§ 100 Abs 3a Satz 2):** Keine Zahl; das Modell rechnet nur die Höchstfrist von drei Wochen.

## Befunde

* **Zusammenwirken (`zusammenwirken_beispiele`):** Ohne Einvernehmen ordnet die Staatsanwaltschaft an; das Gericht wird auf Antrag, nach §§ 104 und 105 Abs 2 von Amts wegen und auf Einspruch tätig.
* **Ermittlungen (`ermittlungen_beispiele`):** Anordnungen der Staatsanwaltschaft und des Gerichts nach § 105 Abs 2 sind zu befolgen; bei Gefahr im Verzug darf die Kriminalpolizei ohne Anordnung handeln (und muss beenden, wenn die Genehmigung nicht erteilt wird), ohne gerichtliche Bewilligung nur, wenn das Gesetz es ausdrücklich vorsieht; der Aufschub ist unter den Voraussetzungen der Z 1 oder 2 zulässig und der Staatsanwaltschaft zu melden.
* **Berichte (`bericht_abs2_beispiele`, `bericht_abs3_beispiele`, `erkundigung_und_ermittlung_beispiele`, `schutzzweck_berichtspflicht_beispiele`):** Die vier Berichtsarten haben je eine Voraussetzung; der Zwischenbericht ist drei Monate nach der ersten Ermittlung oder dem letzten Bericht fällig; ohne Anfangsverdacht ist binnen drei Wochen nach der ersten Erkundigung zu berichten.
* **WKStA (`wksta_beispiele`):** Der Verdacht einer Straftat nach § 20a Abs 1 ist der WKStA zu berichten; die WKStA kann andere Staatsanwaltschaften um Amtshandlungen ersuchen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

Der Verweis in § 99 Abs 5 Satz 2 auf die §§ 71 und 72 EU-JZG ist gerechnet (die Begriffsbestimmung der kontrollierten Lieferung und ob die Verweisbestimmungen gelten); ihren Inhalt rechnet das Modul nicht, weil das EU-JZG im Projekt nicht formalisiert ist.

* @nicht-modelliert p98/abs1/satz1: Zielvorgabe, das Ermittlungsverfahren „soweit wie möglich im Einvernehmen“ zu führen; sie nennt weder Frist noch Voraussetzung noch Rechtsfolge. Was folgt, wenn kein Einvernehmen erzielt wird, steht in Satz 2 und ist modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98, 99, 100, 100a StPO, OGH RS0134859 | `zusammenwirken_beispiele`, `ermittlungen_beispiele`, `bericht_abs2_beispiele`, `bericht_abs3_beispiele`, `erkundigung_und_ermittlung_beispiele`, `schutzzweck_berichtspflicht_beispiele`, `wksta_beispiele`

namespace AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde)
open AustrianLawLean.StPO.Staatsanwaltschaft (istStaatsanwaltschaft)
open AustrianLawLean.StPO.Wirtschaftsstaatsanwaltschaft (zustaendigAbs1 Straftat20a)
open AustrianLawLean.StPO.ErmittlungsverfahrenErmaechtigung (istErmittlungImSinnVonAbs2 Taetiger Informationstaetigkeit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 98: Zusammenwirken von Kriminalpolizei, Staatsanwaltschaft und Gericht -/

/-- § 98 Abs 1 Satz 2: Kann ein Einvernehmen zwischen Kriminalpolizei und Staatsanwaltschaft nicht erzielt werden, hat die Staatsanwaltschaft die erforderlichen Anordnungen zu erteilen (`besteht`).
    Ist das Einvernehmen erzielt, sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss); ist offen, ob es erzielt werden kann, ist es auch das Ergebnis.
    * @key p98/abs1/satz2 -/
def anordnungDerStaatsanwaltschaft (einvernehmenErzielbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht einvernehmenErzielbar)

/-- Der Anlass, aus dem das Gericht im Ermittlungsverfahren tätig wird (§ 98 Abs 2): auf Antrag, von Amts wegen nach § 104 oder § 105 Abs 2, auf Grund eines Einspruchs, oder aus einem anderen Anlass. -/
inductive Gerichtsanlass where
  | antrag
  | vonAmtswegenNachParagraph104
  | vonAmtswegenNachParagraph105Abs2
  | einspruch
  | andere
  deriving DecidableEq, Repr

/-- § 98 Abs 2: Das Gericht wird im Ermittlungsverfahren „auf Antrag, von Amts wegen gemäß den §§ 104 und 105 Abs. 2 oder auf Grund eines Einspruchs“ tätig. Für die genannten Anlässe besteht die Tätigkeit des Gerichts (`besteht`);
    für jeden anderen Anlass sagt der Absatz nichts (`nichtGeregelt`: ohne ‚nur‘ kein Ausschluss).
    * @key p98/abs2 -/
def gerichtTaetig (a : Gerichtsanlass) : Ausgang :=
  match a with
  | .antrag | .vonAmtswegenNachParagraph104 | .vonAmtswegenNachParagraph105Abs2 | .einspruch => .besteht
  | .andere => .nichtGeregelt

/-- Beispiele zu § 98: Ohne erzielbares Einvernehmen ordnet die Staatsanwaltschaft an; das Gericht wird auf Antrag, von Amts wegen nach §§ 104 und 105 Abs 2 und auf Einspruch tätig; ein anderer Anlass ist nicht geregelt. -/
theorem zusammenwirken_beispiele :
    anordnungDerStaatsanwaltschaft .nein = .besteht ∧ anordnungDerStaatsanwaltschaft .ja = .nichtGeregelt ∧ anordnungDerStaatsanwaltschaft .offen = .offen ∧
    gerichtTaetig .antrag = .besteht ∧ gerichtTaetig .vonAmtswegenNachParagraph104 = .besteht ∧ gerichtTaetig .vonAmtswegenNachParagraph105Abs2 = .besteht ∧
    gerichtTaetig .einspruch = .besteht ∧ gerichtTaetig .andere = .nichtGeregelt := by
  decide

/-! ## § 99: Ermittlungen der Kriminalpolizei -/

/-- Wer eine Anordnung an die Kriminalpolizei erteilt (§ 99 Abs 1): die Staatsanwaltschaft, das Gericht nach § 105 Abs 2 oder jemand anderer. -/
inductive Anordnungsgeber where
  | staatsanwaltschaft
  | gerichtNachParagraph105Abs2
  | andere
  deriving DecidableEq, Repr

/-- § 99 Abs 1 zweiter Halbsatz: Anordnungen der Staatsanwaltschaft und des Gerichts (§ 105 Abs 2) hat die Kriminalpolizei zu befolgen (`besteht`); für Anordnungen anderer Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p99/abs1 -/
def anordnungZuBefolgen (a : Anordnungsgeber) : Ausgang :=
  match a with
  | .staatsanwaltschaft | .gerichtNachParagraph105Abs2 => .besteht
  | .andere => .nichtGeregelt

/-- Die Antwort der Staatsanwaltschaft auf die Anfrage um Genehmigung (§ 99 Abs 2 Satz 2). -/
inductive Genehmigungsantwort where
  | erteilt
  | nichtErteilt
  | ausstehend
  deriving DecidableEq, Repr

/-- § 99 Abs 2 Satz 1: Ist für eine Ermittlungsmaßnahme eine Anordnung der Staatsanwaltschaft erforderlich, kann die Kriminalpolizei diese Befugnis bei Gefahr im Verzug ohne Anordnung ausüben (`besteht`).
    Ohne Gefahr im Verzug sagt der Satz nichts (`nichtGeregelt`; das Erfordernis der Anordnung folgt aus der jeweiligen Befugnis); ist keine Anordnung erforderlich, braucht der Satz nicht angewendet zu werden (`nichtGeregelt`).
    * @key p99/abs2/satz1 -/
def ohneAnordnungAusuebbar (anordnungDerStaatsanwaltschaftErforderlich : Bool) (gefahrImVerzug : Wertung) : Ausgang :=
  if anordnungDerStaatsanwaltschaftErforderlich then vonWertungHinreichend gefahrImVerzug else .nichtGeregelt

/-- § 99 Abs 2 Satz 2: Die Kriminalpolizei hat unverzüglich um Genehmigung anzufragen (§ 100 Abs 2 Z 2); wird diese nicht erteilt, hat sie die Ermittlungshandlung „sogleich“ zu beenden und den ursprünglichen Zustand soweit wie möglich wiederherzustellen (`besteht`).
    Ist die Genehmigung erteilt oder noch ausstehend, trifft der Satz die Pflicht nicht (`nichtGeregelt`). Die Anfrage selbst ist ein Bericht nach § 100 Abs 2 Z 2 (Anlassbericht, siehe `berichtspflicht`).
    * @key p99/abs2/satz2 -/
def ermittlungshandlungBeenden (g : Genehmigungsantwort) : Ausgang :=
  match g with
  | .nichtErteilt => .besteht
  | .erteilt | .ausstehend => .nichtGeregelt

/-- § 99 Abs 3: Erfordert die Anordnung eine gerichtliche Bewilligung, ist die Ermittlungsmaßnahme bei Gefahr im Verzug ohne diese Bewilligung „nur dann“ zulässig, wenn das Gesetz dies ausdrücklich vorsieht: Sieht es das nicht vor, ist die Maßnahme ohne Bewilligung `ausgeschlossen`;
    sieht es das vor, sagt der Absatz allein nichts (`nichtGeregelt`: notwendige Bedingung). Ohne Gefahr im Verzug oder ohne Erfordernis einer Bewilligung regelt der Absatz nichts. Ein feststehendes `nichtGeregelt` schlägt `offen`.
    * @key p99/abs3 -/
def ohneBewilligungZulaessig (bewilligungErforderlich : Bool) (gefahrImVerzug : Wertung) (gesetzSiehtAusdruecklichVor : Bool) : Ausgang :=
  if !bewilligungErforderlich then .nichtGeregelt
  else if gesetzSiehtAusdruecklichVor then .nichtGeregelt
  else match gefahrImVerzug with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- § 99 Abs 4 Satz 1, Z 1 und 2: Ein Aufschub kriminalpolizeilicher Ermittlungen ist zulässig, wenn (Z 1) dadurch die Aufklärung einer wesentlich schwerer wiegenden Straftat oder die Ausforschung eines an der Begehung der strafbaren Handlung führend Beteiligten gefördert wird und mit dem Aufschub keine ernste Gefahr für Leben, Gesundheit,
    körperliche Unversehrtheit oder Freiheit Dritter verbunden ist, oder (Z 2) andernfalls eine ernste Gefahr für Leben, Gesundheit, körperliche Unversehrtheit oder Freiheit einer Person entstehen würde, die auf andere Weise nicht abgewendet werden kann. Ist eine der beiden Fallgruppen erfüllt, ist der Aufschub zulässig (`besteht`);
    sonst sagt der Absatz nichts (`nichtGeregelt`, kein Umkehrschluss: es fehlt ein ‚nur‘). Kleene-`und`/`oder`: ein feststehendes `ja` einer Fallgruppe schlägt ein offenes Ergebnis der anderen.
    * @key p99/abs4/satz1
    * @key p99/abs4/z1
    * @key p99/abs4/z2 -/
def aufschubZulaessig (z1Foerdert z1KeineErnsteGefahrFuerDritte z2ErnsteGefahrSonst z2NichtAnderweitigAbwendbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.und z1Foerdert z1KeineErnsteGefahrFuerDritte) (Wertung.und z2ErnsteGefahrSonst z2NichtAnderweitigAbwendbar))

/-- § 99 Abs 5 Satz 1: Die Kriminalpolizei hat die Staatsanwaltschaft von einem Aufschub nach Abs 4 unverzüglich zu verständigen. Ist der Aufschub nach Abs 4 zulässig (`besteht`), besteht die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`); ein offener Aufschub lässt es offen.
    * @key p99/abs5/satz1 -/
def verstaendigungDerStaatsanwaltschaft (aufschub : Ausgang) : Ausgang :=
  match aufschub with
  | .besteht => .besteht
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- Die Richtung des Transports von Gegenständen in Bezug auf das Bundesgebiet (§ 99 Abs 5 Satz 2): aus dem Bundesgebiet, in das Bundesgebiet, durch das Bundesgebiet oder ohne Bezug zum Bundesgebiet. -/
inductive Transportrichtung where
  | ausDemBundesgebiet
  | inDasBundesgebiet
  | durchDasBundesgebiet
  | ohneBezugZumBundesgebiet
  deriving DecidableEq, Repr

/-- § 99 Abs 5 Satz 2 erster Teil: „Kontrollierte Lieferung“ ist der Transport von Gegenständen aus dem, in das oder durch das Bundesgebiet, ohne dass die Staatsanwaltschaft verpflichtet wäre, nach § 2 Abs 1 vorzugehen. Ist es ein Transport von Gegenständen mit Bezug zum Bundesgebiet in einer der drei Richtungen und
    ist die Staatsanwaltschaft nicht zum Vorgehen nach § 2 Abs 1 verpflichtet, ist es eine kontrollierte Lieferung (`besteht`); sonst sagt die Begriffsbestimmung nichts (`nichtGeregelt`).
    * @key p99/abs5/satz2 -/
def istKontrollierteLieferung (transportVonGegenstaenden : Bool) (r : Transportrichtung) (staatsanwaltschaftMussNachParagraph2Abs1Vorgehen : Bool) : Ausgang :=
  if transportVonGegenstaenden && r != .ohneBezugZumBundesgebiet && !staatsanwaltschaftMussNachParagraph2Abs1Vorgehen then .besteht else .nichtGeregelt

/-- § 99 Abs 5 Satz 2 zweiter Teil: Im Fall einer kontrollierten Lieferung gelten die Bestimmungen der §§ 71 und 72 des Bundesgesetzes über die justizielle Zusammenarbeit in Strafsachen mit den Mitgliedstaaten der Europäischen Union (EU-JZG) „sinngemäß“ (`besteht`; der Inhalt der Bestimmungen steht im Projekt nicht).
    Liegt keine kontrollierte Lieferung vor, sagt der Satz nichts (`nichtGeregelt`); ein offenes Ergebnis bleibt offen.
    * @key p99/abs5/satz2 -/
def euJzgGiltSinngemaess (kontrollierteLieferung : Ausgang) : Ausgang :=
  match kontrollierteLieferung with
  | .besteht => .besteht
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- Beispiele zu § 99: Anordnungen der Staatsanwaltschaft und des Gerichts nach § 105 Abs 2 sind zu befolgen; bei Gefahr im Verzug ohne Anordnung der Staatsanwaltschaft, mit Beendigungspflicht bei nicht erteilter Genehmigung; ohne Bewilligung nur, wenn das Gesetz es ausdrücklich vorsieht;
    der Aufschub in den Fällen Z 1 oder Z 2, mit Verständigung der Staatsanwaltschaft; die kontrollierte Lieferung nur bei einem Transport mit Bezug zum Bundesgebiet ohne Pflicht der Staatsanwaltschaft nach § 2 Abs 1, mit dem Verweis auf das EU-JZG. -/
theorem ermittlungen_beispiele :
    anordnungZuBefolgen .staatsanwaltschaft = .besteht ∧ anordnungZuBefolgen .gerichtNachParagraph105Abs2 = .besteht ∧ anordnungZuBefolgen .andere = .nichtGeregelt ∧
    ohneAnordnungAusuebbar true .ja = .besteht ∧ ohneAnordnungAusuebbar true .nein = .nichtGeregelt ∧ ohneAnordnungAusuebbar true .offen = .offen ∧ ohneAnordnungAusuebbar false .ja = .nichtGeregelt ∧
    ermittlungshandlungBeenden .nichtErteilt = .besteht ∧ ermittlungshandlungBeenden .erteilt = .nichtGeregelt ∧ ermittlungshandlungBeenden .ausstehend = .nichtGeregelt ∧
    ohneBewilligungZulaessig true .ja false = .ausgeschlossen ∧ ohneBewilligungZulaessig true .ja true = .nichtGeregelt ∧ ohneBewilligungZulaessig true .nein false = .nichtGeregelt ∧
    ohneBewilligungZulaessig true .offen false = .offen ∧ ohneBewilligungZulaessig true .offen true = .nichtGeregelt ∧ ohneBewilligungZulaessig false .ja false = .nichtGeregelt ∧
    aufschubZulaessig .ja .ja .nein .nein = .besteht ∧ aufschubZulaessig .nein .nein .ja .ja = .besteht ∧ aufschubZulaessig .ja .nein .nein .nein = .nichtGeregelt ∧
    aufschubZulaessig .ja .ja .offen .offen = .besteht ∧ aufschubZulaessig .offen .ja .nein .nein = .offen ∧ aufschubZulaessig .nein .nein .nein .nein = .nichtGeregelt ∧ aufschubZulaessig .nein .nein .ja .nein = .nichtGeregelt ∧ aufschubZulaessig .nein .nein .nein .ja = .nichtGeregelt ∧
    verstaendigungDerStaatsanwaltschaft (aufschubZulaessig .ja .ja .nein .nein) = .besteht ∧ verstaendigungDerStaatsanwaltschaft .nichtGeregelt = .nichtGeregelt ∧
    verstaendigungDerStaatsanwaltschaft .offen = .offen ∧
    istKontrollierteLieferung true .ausDemBundesgebiet false = .besteht ∧ istKontrollierteLieferung true .inDasBundesgebiet false = .besteht ∧ istKontrollierteLieferung true .durchDasBundesgebiet false = .besteht ∧
    istKontrollierteLieferung true .ohneBezugZumBundesgebiet false = .nichtGeregelt ∧ istKontrollierteLieferung false .inDasBundesgebiet false = .nichtGeregelt ∧
    istKontrollierteLieferung true .inDasBundesgebiet true = .nichtGeregelt ∧
    euJzgGiltSinngemaess (istKontrollierteLieferung true .inDasBundesgebiet false) = .besteht ∧ euJzgGiltSinngemaess .nichtGeregelt = .nichtGeregelt ∧
    euJzgGiltSinngemaess .offen = .offen ∧ euJzgGiltSinngemaess .ausgeschlossen = .nichtGeregelt := by
  decide

/-! ## § 100: Berichte -/

/-- Was die Dokumentation einer Ermittlung der Kriminalpolizei nach Abs 1 nicht erfüllt. -/
inductive Aktenmangel where
  | nichtAktenmaessigFestgehalten
  | anlassDurchfuehrungOderErgebnisNichtNachvollziehbar
  | zwangOderEingriffNichtBegruendet
  deriving DecidableEq, Repr

/-- Die Dokumentation einer Ermittlung (alles Tatsachen). `zwangOderEingriff` sagt, ob Zwang oder eine Befugnis mit Eingriff in Rechte ausgeübt wurde. -/
structure Ermittlungsdokumentation where
  aktenmaessigFestgehalten : Bool
  nachvollziehbar : Bool
  zwangOderEingriff : Bool
  begruendet : Bool
  deriving DecidableEq, Repr

/-- § 100 Abs 1: Die Kriminalpolizei hat Ermittlungen aktenmäßig so festzuhalten, dass Anlass, Durchführung und Ergebnis nachvollzogen werden können (Satz 1); die Ausübung von Zwang und von Befugnissen, die mit einem Eingriff in Rechte verbunden sind, hat sie zu begründen (Satz 2).
    Die Funktion zählt auf, was fehlt (ohne aktenmäßige Festhaltung nur dieser Mangel); die Begründung ist nur bei Zwang oder Eingriff Pflicht.
    * @key p100/abs1/satz1
    * @key p100/abs1/satz2 -/
def aktenmaengel (d : Ermittlungsdokumentation) : List Aktenmangel :=
  (if d.aktenmaessigFestgehalten then (if d.nachvollziehbar then [] else [.anlassDurchfuehrungOderErgebnisNichtNachvollziehbar]) else [.nichtAktenmaessigFestgehalten]) ++
  (if d.zwangOderEingriff && !d.begruendet then [.zwangOderEingriffNichtBegruendet] else [])

/-- Die Berichtsarten des Abs 2: Anfallsbericht (Z 1), Anlassbericht (Z 2), Zwischenbericht (Z 3), Abschlussbericht (Z 4). -/
inductive Berichtsart where
  | anfallsbericht
  | anlassbericht
  | zwischenbericht
  | abschlussbericht
  deriving DecidableEq, Repr

/-- Die Lage, aus der sich die Berichtspflichten nach Abs 2 Z 1, 2 und 4 ergeben. Die Wertungen sind Eingaben (Voreinstellung offen); ob die Staatsanwaltschaft einen Bericht verlangt, ist eine Tatsache. -/
structure Berichtslage where
  /-- Z 1: Kenntnis vom Anfangsverdacht eines schwer wiegenden Verbrechens oder einer sonstigen Straftat von besonderem öffentlichen Interesse. -/
  anfangsverdachtSchwerwiegendOderBesondersOeffentlich : Wertung := .offen
  /-- Z 2: Eine Anordnung oder Genehmigung der Staatsanwaltschaft oder eine Entscheidung des Gerichts ist erforderlich oder zweckmäßig. -/
  anordnungOderEntscheidungErforderlichOderZweckmaessig : Wertung := .offen
  /-- Z 2: Die Staatsanwaltschaft verlangt einen Bericht. -/
  staatsanwaltschaftVerlangtBericht : Bool
  /-- Z 4: Sachverhalt und Tatverdacht scheinen soweit geklärt, dass die Staatsanwaltschaft entscheiden kann. -/
  sachverhaltUndTatverdachtGeklaert : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 100 Abs 2 Z 1, 2 und 4: Die Kriminalpolizei hat der Staatsanwaltschaft zu berichten, wenn und sobald sie vom Anfangsverdacht eines schwer wiegenden Verbrechens oder einer Straftat von besonderem öffentlichen Interesse Kenntnis erlangt (Anfallsbericht),
    eine Anordnung, Genehmigung oder Entscheidung erforderlich oder zweckmäßig ist oder die Staatsanwaltschaft einen Bericht verlangt (Anlassbericht), oder Sachverhalt und Tatverdacht soweit geklärt scheinen, dass die Staatsanwaltschaft entscheiden kann (Abschlussbericht).
    Die Voraussetzung löst die Pflicht aus (`besteht`); sonst sagt der Absatz nichts (`nichtGeregelt`). Der Zwischenbericht (Z 3) rechnet `zwischenberichtPflicht`, hier ist er `nichtGeregelt`.
    * @key p100/abs2/satz1
    * @key p100/abs2/z1
    * @key p100/abs2/z2
    * @key p100/abs2/z4 -/
def berichtspflicht (art : Berichtsart) (l : Berichtslage) : Ausgang :=
  match art with
  | .anfallsbericht => vonWertungHinreichend l.anfangsverdachtSchwerwiegendOderBesondersOeffentlich
  | .anlassbericht => vonWertungHinreichend (Wertung.oder l.anordnungOderEntscheidungErforderlichOderZweckmaessig (Wertung.ofBool l.staatsanwaltschaftVerlangtBericht))
  | .zwischenbericht => .nichtGeregelt
  | .abschlussbericht => vonWertungHinreichend l.sachverhaltUndTatverdachtGeklaert

/-- Das Ende der Dreimonatsfrist des Zwischenberichts (Abs 2 Z 3): drei Monate ab dem Bezugstag (`Datum.plusMonate`; Lesart wie bei einer Monatsfrist, siehe Wortlautfragen), nach § 84 Abs 1 Z 5 verschoben. Bezugstag ist der Tag der ersten gegen die Person gerichteten Ermittlung,
    oder, wenn schon berichtet wurde, der Tag des letzten Berichts (`letzterBericht`). Die Tage sind Kalendertage (`Datum.gueltig`): ein unmöglicher Tag lässt sich nicht eingeben. -/
def zwischenberichtFristEnde (k : Fristkalender) (ersteErmittlung : { d : Datum // d.gueltig = true }) (letzterBericht : Option { d : Datum // d.gueltig = true }) : Tag :=
  match letzterBericht with
  | some b => fristende k (b.val.plusMonate 3).toTag 0
  | none => fristende k (ersteErmittlung.val.plusMonate 3).toTag 0

/-- § 100 Abs 2 Z 3: Die Kriminalpolizei hat zu berichten, wenn in einem Verfahren gegen eine bestimmte Person seit der ersten gegen sie gerichteten Ermittlung drei Monate abgelaufen sind, ohne dass berichtet worden ist, oder seit dem letzten Bericht drei Monate vergangen sind (Zwischenbericht).
    Die Pflicht besteht, sobald die Frist abgelaufen ist, also am Tag nach dem Ende (`heute` nach `zwischenberichtFristEnde`); davor und in einem Verfahren gegen unbekannte Täter regelt der Absatz nichts (`nichtGeregelt`).
    * @key p100/abs2/z3 -/
def zwischenberichtPflicht (k : Fristkalender) (verfahrenGegenBestimmtePerson : Bool) (ersteErmittlung : { d : Datum // d.gueltig = true }) (letzterBericht : Option { d : Datum // d.gueltig = true }) (heute : Tag) : Ausgang :=
  if verfahrenGegenBestimmtePerson && zwischenberichtFristEnde k ersteErmittlung letzterBericht < heute then .besteht else .nichtGeregelt

/-- Ein Bestandteil des Berichts (Abs 3) und ob er enthalten ist oder schon früher berichtet (bei Z 3 auch: schon erörtert oder einer Dienstbesprechung vorbehalten) wurde. -/
structure Berichtsposten where
  enthalten : Bool
  bereitsBerichtet : Bool
  deriving DecidableEq, Repr

/-- Was einem Bericht nach Abs 3 fehlt. -/
inductive Berichtsmangel where
  | beschuldigteTatenOderBezeichnungFehlen
  | anzeigerOpferOderAuskunftspersonenFehlen
  | sachverhaltsdarstellungOderWeiteresVorgehenFehlt
  | antraegeFehlen
  deriving DecidableEq, Repr

/-- Hilfsfunktion: ein Berichtsmangel, wenn der Posten weder enthalten noch schon berichtet ist. -/
def postenFehlt (p : Berichtsposten) (m : Berichtsmangel) : List Berichtsmangel := if p.enthalten || p.bereitsBerichtet then [] else [m]

/-- § 100 Abs 3: Ein Bericht hat — „soweit diese Umstände nicht bereits berichtet wurden“ — insbesondere zu enthalten: die Namen der Beschuldigten oder die zu ihrer Identifizierung nötigen Merkmale, die Taten und deren gesetzliche Bezeichnung (Z 1), die Namen der Anzeiger, Opfer und Auskunftspersonen (Z 2),
    eine zusammenfassende Sachverhaltsdarstellung und das geplante weitere Vorgehen (Z 3: soweit nicht bereits erörtert oder einer Dienstbesprechung vorbehalten) und allfällige Anträge (Z 4). Die Funktion zählt auf, was fehlt; ein schon berichteter Posten fehlt nicht.
    * @key p100/abs3/satz1
    * @key p100/abs3/z1
    * @key p100/abs3/z2
    * @key p100/abs3/z3
    * @key p100/abs3/z4 -/
def berichtsMaengel (z1 z2 z3 z4 : Berichtsposten) : List Berichtsmangel :=
  postenFehlt z1 .beschuldigteTatenOderBezeichnungFehlen ++ postenFehlt z2 .anzeigerOpferOderAuskunftspersonenFehlen ++
  postenFehlt z3 .sachverhaltsdarstellungOderWeiteresVorgehenFehlt ++ postenFehlt z4 .antraegeFehlen

/-- § 100 Abs 3a Satz 1: Die Kriminalpolizei hat der Staatsanwaltschaft auch zu berichten, wenn aus ihrer Sicht kein Anfangsverdacht vorliegt oder sie Zweifel hat, ob ein Anfangsverdacht vorliegt, zu dessen Aufklärung sie berechtigt und verpflichtet wäre, Ermittlungen zu führen.
    Trifft eines davon zu, besteht die Pflicht (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p100/abs3a/satz1 -/
def berichtBeiFehlendemOderZweifelhaftemAnfangsverdacht (keinAnfangsverdachtAusSichtDerKriminalpolizei zweifelAmAnfangsverdacht : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder keinAnfangsverdachtAusSichtDerKriminalpolizei zweifelAmAnfangsverdacht)

/-- § 100 Abs 3a Satz 2: Dieser Bericht hat ohne unnötigen Aufschub, „längstens drei Wochen nach Durchführung der ersten Erkundigung (§ 91 Abs. 3)“ zu erfolgen. Das Ende der Höchstfrist rechnet `Fristberechnung84.wochenfristEnde` (drei Wochen, 21 Tage; der Tag der Erkundigung zählt nicht; Verschiebung nach § 84 Abs 1 Z 5);
    ‚ohne unnötigen Aufschub‘ ist eine Wertung und nicht gerechnet.
    * @key p100/abs3a/satz2 -/
def berichtsfristEndeNachErsterErkundigung (k : Fristkalender) (ersteErkundigung : Tag) : Tag := wochenfristEnde k ersteErkundigung 3

/-- § 100 Abs 3a Satz 2: Der Bericht ist rechtzeitig, wenn er spätestens am Ende der Höchstfrist erfolgt; danach ist er verspätet (`ausgeschlossen`), davor oder am letzten Tag ist die Höchstfrist gewahrt (`nichtGeregelt`, ob ‚ohne unnötigen Aufschub‘ erfolgte, sagt die Höchstfrist nicht).
    * @key p100/abs3a/satz2 -/
def berichtInnerhalbDerHoechstfrist (k : Fristkalender) (ersteErkundigung berichtstag : Tag) : Ausgang :=
  if berichtstag ≤ berichtsfristEndeNachErsterErkundigung k ersteErkundigung then .nichtGeregelt else .ausgeschlossen

/-- § 100 Abs 4: Mit jedem Bericht sind der Staatsanwaltschaft, soweit dies noch nicht geschehen ist, alle für die Beurteilung der Sach- und Rechtslage erforderlichen kriminalpolizeilichen Akten zu übermitteln oder elektronisch zugänglich zu machen: Die Pflicht besteht für Akten, die noch nicht übermittelt und erforderlich sind (`besteht`);
    schon übermittelte oder nicht erforderliche Akten betrifft sie nicht (`nichtGeregelt`).
    * @key p100/abs4 -/
def aktenZuUebermitteln (bereitsUebermittelt : Bool) (erforderlichFuerSachUndRechtslage : Wertung) : Ausgang :=
  if bereitsUebermittelt then .nichtGeregelt else vonWertungHinreichend erforderlichFuerSachUndRechtslage

/-- Beispiele zu Abs 1 und 2: Die Dokumentation ist vollständig, wenn sie nachvollziehbar ist und jeder Zwang begründet; ein Anlassbericht schon auf Verlangen der Staatsanwaltschaft; der Zwischenbericht nach drei Monaten ab erster Ermittlung (Dienstag, 1. Dezember 2026 plus drei Monate ist
    Montag, der 1. März 2027, Fristende, Bericht ab Dienstag, dem 2. März 2027) oder ab letztem Bericht (am 1. Februar 2027: drei Monate bis Samstag, den 1. Mai 2027, verschoben auf Montag, den 3. Mai 2027). -/
theorem bericht_abs2_beispiele :
    aktenmaengel ⟨true, true, false, false⟩ = [] ∧ aktenmaengel ⟨true, true, true, true⟩ = [] ∧ aktenmaengel ⟨true, true, true, false⟩ = [.zwangOderEingriffNichtBegruendet] ∧
    aktenmaengel ⟨true, false, false, false⟩ = [.anlassDurchfuehrungOderErgebnisNichtNachvollziehbar] ∧ aktenmaengel ⟨false, false, false, false⟩ = [.nichtAktenmaessigFestgehalten] ∧
    berichtspflicht .anfallsbericht ⟨.ja, .nein, false, .nein⟩ = .besteht ∧ berichtspflicht .anfallsbericht ⟨.nein, .ja, true, .ja⟩ = .nichtGeregelt ∧
    berichtspflicht .anlassbericht ⟨.nein, .nein, true, .nein⟩ = .besteht ∧ berichtspflicht .anlassbericht ⟨.nein, .ja, false, .nein⟩ = .besteht ∧
    berichtspflicht .anlassbericht ⟨.nein, .nein, false, .nein⟩ = .nichtGeregelt ∧ berichtspflicht .anlassbericht ⟨.nein, .offen, false, .nein⟩ = .offen ∧
    berichtspflicht .abschlussbericht ⟨.nein, .nein, false, .ja⟩ = .besteht ∧ berichtspflicht .zwischenbericht ⟨.ja, .ja, true, .ja⟩ = .nichtGeregelt ∧
    zwischenberichtFristEnde (argKalender .offen) ⟨⟨2026, 12, 1⟩, by decide⟩ none = tagNr 2027 3 1 ∧
    zwischenberichtFristEnde (argKalender .offen) ⟨⟨2026, 12, 1⟩, by decide⟩ (some ⟨⟨2027, 2, 1⟩, by decide⟩) = tagNr 2027 5 3 ∧
    zwischenberichtFristEnde (argKalender .offen) ⟨⟨2026, 12, 1⟩, by decide⟩ (some ⟨⟨2027, 1, 5⟩, by decide⟩) = tagNr 2027 4 5 ∧
    zwischenberichtPflicht (argKalender .offen) true ⟨⟨2026, 12, 1⟩, by decide⟩ none (tagNr 2027 3 2) = .besteht ∧
    zwischenberichtPflicht (argKalender .offen) true ⟨⟨2026, 12, 1⟩, by decide⟩ none (tagNr 2027 3 1) = .nichtGeregelt ∧
    zwischenberichtPflicht (argKalender .offen) false ⟨⟨2026, 12, 1⟩, by decide⟩ none (tagNr 2027 3 2) = .nichtGeregelt ∧
    zwischenberichtPflicht (argKalender .offen) true ⟨⟨2026, 12, 1⟩, by decide⟩ (some ⟨⟨2027, 2, 1⟩, by decide⟩) (tagNr 2027 3 2) = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu Abs 3 bis 4: Der Bericht ist vollständig, wenn jeder Posten enthalten oder schon berichtet ist; die Höchstfrist nach der ersten Erkundigung am Mittwoch, dem 2. Dezember 2026, endet am Mittwoch, dem 23. Dezember 2026; ein Bericht am 24. Dezember ist verspätet; die Akten nur, wenn noch nicht übermittelt und erforderlich. -/
theorem bericht_abs3_beispiele :
    berichtsMaengel ⟨true, false⟩ ⟨true, false⟩ ⟨true, false⟩ ⟨true, false⟩ = [] ∧ berichtsMaengel ⟨false, true⟩ ⟨false, true⟩ ⟨false, true⟩ ⟨false, true⟩ = [] ∧
    berichtsMaengel ⟨false, false⟩ ⟨true, false⟩ ⟨false, false⟩ ⟨true, false⟩ = [.beschuldigteTatenOderBezeichnungFehlen, .sachverhaltsdarstellungOderWeiteresVorgehenFehlt] ∧
    berichtsMaengel ⟨false, false⟩ ⟨false, false⟩ ⟨false, false⟩ ⟨false, false⟩ =
      [.beschuldigteTatenOderBezeichnungFehlen, .anzeigerOpferOderAuskunftspersonenFehlen, .sachverhaltsdarstellungOderWeiteresVorgehenFehlt, .antraegeFehlen] ∧
    berichtBeiFehlendemOderZweifelhaftemAnfangsverdacht .ja .nein = .besteht ∧ berichtBeiFehlendemOderZweifelhaftemAnfangsverdacht .nein .ja = .besteht ∧
    berichtBeiFehlendemOderZweifelhaftemAnfangsverdacht .nein .nein = .nichtGeregelt ∧ berichtBeiFehlendemOderZweifelhaftemAnfangsverdacht .offen .nein = .offen ∧
    berichtsfristEndeNachErsterErkundigung (argKalender .offen) (tagNr 2026 12 2) = tagNr 2026 12 23 ∧
    berichtInnerhalbDerHoechstfrist (argKalender .offen) (tagNr 2026 12 2) (tagNr 2026 12 23) = .nichtGeregelt ∧
    berichtInnerhalbDerHoechstfrist (argKalender .offen) (tagNr 2026 12 2) (tagNr 2026 12 24) = .ausgeschlossen ∧
    aktenZuUebermitteln false .ja = .besteht ∧ aktenZuUebermitteln true .ja = .nichtGeregelt ∧ aktenZuUebermitteln false .nein = .nichtGeregelt ∧ aktenZuUebermitteln false .offen = .offen := by
  decide +kernel

/-- Der Schutzzweck der Berichtspflicht (RS0134859, zu § 100 Abs 2): Die Regelungen zur Berichterstattung nach § 100 Abs 2 dienen „auch dem Schutz von Personen, die aufgrund der Verletzung dieser Pflichten einen Schaden an absolut geschützten Rechten und Rechtsgütern erlitten haben“.
    Hat eine Person durch die Verletzung der Berichtspflicht einen Schaden an einem absolut geschützten Recht oder Rechtsgut erlitten, gehört sie zu den Geschützten (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`, ‚auch‘ ist keine Beschränkung).
    * Rechtsprechung zu § 100 Abs 2. -/
def berichtspflichtSchuetztGeschaedigte (schadenAnAbsolutGeschuetztemRechtOderRechtsgut berichtspflichtVerletztUndUrsaechlich : Bool) : Ausgang :=
  if schadenAnAbsolutGeschuetztemRechtOderRechtsgut && berichtspflichtVerletztUndUrsaechlich then .besteht else .nichtGeregelt

/-- Beispiele zum Schutzzweck (RS0134859): Ein Schaden an einem absolut geschützten Rechtsgut durch die Verletzung der Berichtspflicht macht die Person zu einer Geschützten; sonst nichts geregelt. -/
theorem schutzzweck_berichtspflicht_beispiele :
    berichtspflichtSchuetztGeschaedigte true true = .besteht ∧ berichtspflichtSchuetztGeschaedigte true false = .nichtGeregelt ∧
    berichtspflichtSchuetztGeschaedigte false true = .nichtGeregelt := by
  decide

/-- Brücke zu § 91 Abs 3: Die erste Erkundigung, die die Frist des Abs 3a auslöst, ist eine Erkundigung nach § 91 Abs 3, die zur Klärung des Anfangsverdachts dient und keine Ermittlung im Sinn des § 91 Abs 2 ist
    (`ErmittlungsverfahrenErmaechtigung.istErmittlungImSinnVonAbs2`), solange sie keine Personen mit der Verdachtslage konfrontiert (RS0134021). -/
theorem erkundigung_und_ermittlung_beispiele :
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja true .ja false = .nein ∧
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja true .ja true = .ja := by
  decide

/-! ## § 100a: Berichte an die WKStA -/

/-- § 100a Abs 1: Die Kriminalpolizei hat der WKStA über jeden Verdacht einer in § 20a Abs 1 erwähnten Straftat gemäß § 100 Abs 2 Z 1 zu berichten. `zustaendig` ist das Ergebnis der Zuständigkeit nach § 20a Abs 1 (`Wirtschaftsstaatsanwaltschaft.zustaendigAbs1`):
    Besteht sie, besteht die Berichtspflicht (`besteht`); sonst sagt der Absatz nichts (`nichtGeregelt`); ein offenes Ergebnis lässt es offen.
    * @key p100a/abs1 -/
def berichtAnWksta (zustaendigNachParagraph20aAbs1 : Ausgang) : Ausgang :=
  match zustaendigNachParagraph20aAbs1 with
  | .besteht => .besteht
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- § 100a Abs 2 Satz 1: Die WKStA kann aus Zweckmäßigkeitsgründen und zur Vermeidung von Verzögerungen andere Staatsanwaltschaften um Durchführung einzelner Ermittlungs- oder sonstiger Amtshandlungen ersuchen (`besteht`),
    wenn sie selbst ersucht, der Empfänger eine andere Staatsanwaltschaft ist und das Ersuchen zweckmäßig ist oder Verzögerungen vermeidet (Wertung); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p100a/abs2/satz1 -/
def ersuchenZulaessig (absender empfaenger : Stelle) (zweckmaessigOderVermeidetVerzoegerung : Wertung) : Ausgang :=
  if absender = .wksta && istStaatsanwaltschaft empfaenger && empfaenger != .wksta then vonWertungHinreichend zweckmaessigOderVermeidetVerzoegerung else .nichtGeregelt

/-- § 100a Abs 2 Satz 2: „Diese“ sind verpflichtet, die WKStA in vollem Umfang zu unterstützen und Hilfe bei der Strafverfolgung zu leisten. Wen ‚Diese‘ betrifft und ob die Pflicht ein Ersuchen voraussetzt, sagt der Text nicht genau: Die Lesart `pflichtErfordertErsuchen` (`ja`: nur ersuchte andere Staatsanwaltschaften;
    `nein`: jede andere Staatsanwaltschaft; `offen`: Ergebnis nur, wenn beide Lesarten gleich entscheiden). Für die WKStA selbst und andere Stellen sagt der Satz nichts.
    * @key p100a/abs2/satz2 -/
def unterstuetzungsPflicht (s : Stelle) (ersucht : Bool) (pflichtErfordertErsuchen : Wertung) : Ausgang :=
  if istStaatsanwaltschaft s && s != .wksta then
    (match pflichtErfordertErsuchen with
     | .ja => if ersucht then .besteht else .nichtGeregelt
     | .nein => .besteht
     | .offen => if ersucht then .besteht else .offen)
  else .nichtGeregelt

/-- Beispiele zu § 100a: Der Verdacht einer Straftat nach § 20a Abs 1 (hier: Vermögensdelikt mit einem Schaden über fünf Millionen Euro) löst die Berichtspflicht an die WKStA aus (Brücke zu `Wirtschaftsstaatsanwaltschaft.zustaendigAbs1`), unterhalb der Schwelle nicht; die WKStA ersucht andere Staatsanwaltschaften, nicht sich selbst;
    die Unterstützungspflicht je nach Lesart. -/
theorem wksta_beispiele :
    berichtAnWksta (zustaendigAbs1 .ja (.vermoegen 500_000_001 false)) = .besteht ∧ berichtAnWksta (zustaendigAbs1 .ja (.vermoegen 500_000_000 false)) = .nichtGeregelt ∧
    berichtAnWksta .offen = .offen ∧
    ersuchenZulaessig .wksta .staatsanwaltschaft .ja = .besteht ∧ ersuchenZulaessig .wksta .staatsanwaltschaft .nein = .nichtGeregelt ∧
    ersuchenZulaessig .wksta .wksta .ja = .nichtGeregelt ∧ ersuchenZulaessig .staatsanwaltschaft .staatsanwaltschaft .ja = .nichtGeregelt ∧ ersuchenZulaessig .wksta .gericht .ja = .nichtGeregelt ∧
    unterstuetzungsPflicht .staatsanwaltschaft true .ja = .besteht ∧ unterstuetzungsPflicht .staatsanwaltschaft false .ja = .nichtGeregelt ∧
    unterstuetzungsPflicht .staatsanwaltschaft false .nein = .besteht ∧ unterstuetzungsPflicht .staatsanwaltschaft false .offen = .offen ∧
    unterstuetzungsPflicht .staatsanwaltschaft true .offen = .besteht ∧ unterstuetzungsPflicht .wksta true .nein = .nichtGeregelt ∧ unterstuetzungsPflicht .gericht true .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren
