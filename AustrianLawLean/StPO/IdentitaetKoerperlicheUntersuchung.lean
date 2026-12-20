import AustrianLawLean.StPO.Durchsuchung
import AustrianLawLean.StPO.Beschlagnahme
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Identitätsfeststellung und körperliche Untersuchung (§§ 118, 123 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 118 (`NOR40050577`), § 123 (`NOR40132519`).

Das Modul rechnet, **wann die Identität einer Person festgestellt werden darf und was die Kriminalpolizei dazu ermitteln darf** (§ 118), und **wann eine körperliche Untersuchung zulässig ist, wer sie anordnet, welche Eingriffe erlaubt sind, wer sie vornimmt und wann ihre Ergebnisse als Beweismittel verwendet werden dürfen** (§ 123). Die Durchsuchung von Orten und Gegenständen (§§ 117 Z 2, 119 bis 122) steht in `StPO.Durchsuchung`; deren Aufforderung (§ 121 Abs 1) und Bestätigung (§ 122 Abs 3) gelten für die körperliche Untersuchung sinngemäß (§ 123 Abs 5 Satz 2).

Zitate:
* **§ 118 StPO:**
  * § 118 Abs 1: „Identitätsfeststellung ist zulässig, wenn auf Grund bestimmter Tatsachen angenommen werden kann, dass eine Person an einer Straftat beteiligt ist, über die Umstände der Begehung Auskunft geben kann oder Spuren hinterlassen hat, die der Aufklärung dienen könnten.“
  * § 118 Abs 2 Satz 1: „Die Kriminalpolizei ist ermächtigt, zur Identitätsfeststellung die Namen einer Person, ihr Geschlecht, ihr Geburtsdatum, ihren Geburtsort, ihren Beruf und ihre Wohnanschrift zu ermitteln.“
  * § 118 Abs 2 Satz 2: „Die Kriminalpolizei ist auch ermächtigt, die Größe einer Person festzustellen, sie zu fotografieren, ihre Stimme aufzunehmen und ihre Papillarlinienabdrücke abzunehmen, soweit dies zur Identitätsfeststellung erforderlich ist.“
  * § 118 Abs 3: „Jedermann ist verpflichtet, auf eine den Umständen nach angemessene Weise an der Feststellung seiner Identität mitzuwirken; die Kriminalpolizei hat ihm auf Aufforderung mitzuteilen, aus welchem Anlass diese Feststellung erfolgt.“
  * § 118 Abs 4: „Wenn die Person an der Identitätsfeststellung nicht mitwirkt oder ihre Identität aus anderen Gründen nicht sogleich festgestellt werden kann, ist die Kriminalpolizei berechtigt, zur Feststellung der Identität eine Durchsuchung der Person nach § 117 Z 3 lit. a von sich aus durchzuführen.“
* **§ 123 StPO:**
  * § 123 Abs 1 Satz 1: „Eine körperliche Untersuchung ist zulässig, wenn“
  * § 123 Abs 1 Z 1: „auf Grund bestimmter Tatsachen anzunehmen ist, dass eine Person Spuren hinterlassen hat, deren Sicherstellung und Untersuchung für die Aufklärung einer Straftat wesentlich sind,“
  * § 123 Abs 1 Z 2: „auf Grund bestimmter Tatsachen anzunehmen ist, dass eine Person Gegenstände im Körper verbirgt, die der Sicherstellung unterliegen, oder“
  * § 123 Abs 1 Z 3: „Tatsachen, die für die Aufklärung einer Straftat oder die Beurteilung der Zurechnungsfähigkeit von maßgebender Bedeutung sind, auf andere Weise nicht festgestellt werden können.“
  * § 123 Abs 2: „Eine körperliche Untersuchung nach Abs. 1 Z 1 ist auch an Personen zulässig, die einem durch bestimmte Merkmale individualisierbaren Personenkreis angehören, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass sich der Täter in diesem Personenkreis befindet und die Aufklärung einer mit mehr als fünf Jahren Freiheitsstrafe bedrohten Straftat oder eines Verbrechens nach dem 10. Abschnitt des Strafgesetzbuches andernfalls wesentlich erschwert wäre.“
  * § 123 Abs 3 Satz 1: „Eine körperliche Untersuchung ist von der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen.“
  * § 123 Abs 3 Satz 2: „Bei Gefahr im Verzug kann die Untersuchung auch auf Grund einer Anordnung der Staatsanwaltschaft durchgeführt werden, doch hat die Staatsanwaltschaft in diesem Fall unverzüglich die gerichtliche Bewilligung einzuholen.“
  * § 123 Abs 3 Satz 3: „Wird diese nicht erteilt, so hat die Staatsanwaltschaft die Anordnung sofort zu widerrufen und das Ergebnis der körperlichen Untersuchung vernichten zu lassen.“
  * § 123 Abs 3 Satz 4: „Einen Mundhöhlenabstrich kann die Kriminalpolizei jedoch von sich aus abnehmen.“
  * § 123 Abs 4 Satz 1: „Operative Eingriffe und alle Eingriffe, die eine Gesundheitsschädigung von mehr als dreitägiger Dauer bewirken könnten, sind unzulässig.“
  * § 123 Abs 4 Satz 2: „Andere Eingriffe dürfen vorgenommen werden, wenn die zu untersuchende Person nach vorheriger Aufklärung über die möglichen Folgen ausdrücklich zustimmt.“
  * § 123 Abs 4 Satz 3: „Ohne Einwilligung des Betroffenen darf eine Blutabnahme oder ein vergleichbar geringfügiger Eingriff, bei dem der Eintritt von anderen als bloß unbedeutenden Folgen ausgeschlossen ist, vorgenommen werden, wenn“
  * § 123 Abs 4 Z 1 Satz 1: „die Person im Verdacht steht,“
  * § 123 Abs 4 Z 1 lit a: „eine Straftat nach § 178 StGB oder“
  * § 123 Abs 4 Z 1 lit b: „eine Straftat gegen Leib und Leben durch Ausübung einer gefährlichen Tätigkeit in alkoholisiertem oder sonst durch ein berauschendes Mittel beeinträchtigtem Zustand begangen zu haben, oder“
  * § 123 Abs 4 Z 2: „die körperliche Untersuchung des Beschuldigten zur Aufklärung einer mit mehr als fünf Jahren Freiheitsstrafe bedrohten Straftat oder eines Verbrechens nach dem 10. Abschnitt des Strafgesetzbuches erforderlich ist.“
  * § 123 Abs 5 Satz 1: „Jede körperliche Untersuchung ist von einem Arzt vorzunehmen; ein Mundhöhlenabstrich kann jedoch auch von einer anderen Person, die für diesen Zweck besonders geschult ist, abgenommen werden.“
  * § 123 Abs 5 Satz 2: „Im Übrigen gelten die Bestimmungen der §§ 121 sowie 122 Abs. 1 letzter Satz und 3 über die Durchsuchung sinngemäß.“
  * § 123 Abs 6 Satz 1: „Als Beweismittel dürfen die Ergebnisse einer körperlichen Untersuchung nur verwendet werden, wenn“
  * § 123 Abs 6 Z 1: „die Voraussetzungen für eine körperliche Untersuchung vorlagen,“
  * § 123 Abs 6 Z 2: „die körperliche Untersuchung rechtmäßig angeordnet worden ist und“
  * § 123 Abs 6 Z 3: „die Verwendung zum Nachweis einer Straftat, deretwegen die körperliche Untersuchung angeordnet wurde oder hätte angeordnet werden können, dient.“
  * § 123 Abs 7: „Ergebnisse einer körperlichen Untersuchung, die aus anderen als strafprozessualen Gründen durchgeführt wurde, dürfen in einem Strafverfahren nur als Beweismittel verwendet werden, wenn dies zum Nachweis einer Straftat, deretwegen die körperliche Untersuchung hätte angeordnet werden können, erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 118 (55 Treffer), § 123 (3 Treffer). Nicht abgefragt: VwGH und VfGH. Bei § 118 fehlen 45 Rechtssätze, die nicht abgefragt sind (im Folgenden: Hinweis auf das Ergebnis der gelesenen zehn).
Gelesen und nicht übernommen: RS0097283, RS0097292, RS0121297, RS0117263, RS0102833, RS0097491, RS0040641, RS0097557, RS0098078 und RS0097364 (zu § 118: alle betreffen das Sachverständigengutachten und die Beiziehung von Sachverständigen nach der früheren Fassung der StPO, in der § 118 Sachverständige regelte; die heutige Identitätsfeststellung kommt darin nicht vor), RS0119252 und RS0098241 (zu § 123: früheres Recht, Sachverständige in der Hauptverhandlung).

* § 123, OLG Wien **RW0000883** (`ECLI:AT:OLG0009:2017:RW0000883`, 21Bs309/17w; 2017-11-08): »MRT und Röntgenuntersuchungen stellen geeignete Methoden der medizinischen Altersdiagnostik dar und sind bei Zweifeln über das Alter eines Beschuldigten als geringfügiger Eingriff ISd § 123 Abs 3 StPO bei Einhaltung der in § 123 Abs 4 und 5 StPO normierten Voraussetzungen auch gegen den Willen des Beschuldigten zulässig.«

## Spannungen

### Wortlaut: „Blutabnahme oder ein vergleichbar geringfügiger Eingriff“; Rechtssatz: auch MRT und Röntgen zur Altersdiagnostik
**Art:** Ergänzung

**Wortlaut:** § 123 Abs 4 Satz 3 „Ohne Einwilligung des Betroffenen darf eine Blutabnahme oder ein vergleichbar geringfügiger Eingriff, bei dem der Eintritt von anderen als bloß unbedeutenden Folgen ausgeschlossen ist, vorgenommen werden, wenn“ (NOR40132519)

**Rechtsprechung:** OLG Wien RW0000883 (`ECLI:AT:OLG0009:2017:RW0000883`), 2017: »MRT und Röntgenuntersuchungen stellen geeignete Methoden der medizinischen Altersdiagnostik dar und sind bei Zweifeln über das Alter eines Beschuldigten als geringfügiger Eingriff ISd § 123 Abs 3 StPO bei Einhaltung der in § 123 Abs 4 und 5 StPO normierten Voraussetzungen auch gegen den Willen des Beschuldigten zulässig.« Der Rechtssatz nennt als Grundlage § 123 Abs 3 und zugleich Abs 4 und 5; das Modell nimmt an, dass der geringfügige Eingriff gemeint ist, den heute Abs 4 Satz 3 regelt (Abs 3 regelt heute die Anordnung); ob die Absatzzählung in der damaligen Fassung eine andere war, ist nicht geprüft.

**Modell:** Beide Lesarten stehen nebeneinander: geringfuegig hat die Eingabe rechtssatzAnwenden (ja Rechtssatz, nein Wortlaut, offen); sie wirkt nur für MRT und Röntgen zur Altersdiagnostik (`geringfuegig_beispiele`). Alle übrigen Voraussetzungen (Z 1 oder Z 2, Arzt) bleiben nötig.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zulässig, wenn‘ (§ 118 Abs 1, § 123 Abs 1):** Ohne „nur“: Das Modell rechnet die Voraussetzungen als hinreichend. Sind sie nicht erfüllt, sagt der Text nicht, dass die Maßnahme unzulässig ist (nicht geregelt).
* **‚Mehr als fünf Jahren Freiheitsstrafe bedroht‘ (§ 123 Abs 2, Abs 4 Z 2):** Das Modell nimmt die Strafdrohung (und das Verbrechen nach dem 10. Abschnitt des StGB) als Eingabe; die Höhe der Drohung rechnet es nicht.
* **‚Auch‘ in § 123 Abs 3 Satz 2:** Das Modell liest die Anordnung bei Gefahr im Verzug als zweiten Weg neben Anordnung mit Bewilligung (eingriffswegTraegt).
* **‚Bei der Durchsuchung sinngemäß‘ (§ 123 Abs 5 Satz 2):** Das Modell rechnet die Aufforderung (§ 121 Abs 1) und die Bestätigung binnen 24 Stunden (§ 122 Abs 3) wie bei der Durchsuchung (`Durchsuchung.aufforderungGenuegt`, `Durchsuchung.pruefeBestaetigung`) und die Herstellung des Rechtszustands (§ 122 Abs 1 letzter Satz) bei verweigerter Bewilligung; ob die Ausnahme des § 119 Abs 2 Z 1 für die Aufforderung übertragbar ist, sagt § 123 nicht, das Modell rechnet sie nicht.
* **‚Soweit dies erforderlich ist‘ (§ 118 Abs 2 Satz 2):** Das Modell rechnet die Ermittlung der Größe, das Fotografieren, die Stimmaufnahme und die Abnahme der Papillarlinienabdrücke als erlaubt, soweit die Erforderlichkeit ja ist; ist sie nicht erforderlich, sagt der Satz nichts (nicht geregelt). ‚Soweit‘ ohne ‚nur‘ nennt eine Voraussetzung der Ermächtigung, keinen Ausschluss; dieselbe Regel gilt in allen Modulen dieses Pakets.
* **‚Ist von einem Arzt vorzunehmen‘ (§ 123 Abs 5 Satz 1):** Ordnungsvorschrift ohne genannte Rechtsfolge und ohne ‚nur‘: Die Vornahme durch einen Arzt (beim Mundhöhlenabstrich auch durch eine besonders geschulte Person) entspricht dem Gebot (`besteht`); sonst nennt der Text keine Rechtsfolge (nicht geregelt), kein Ausschluss.
* **Geringfügigkeit des Mundhöhlenabstrichs (§ 123 Abs 4 Satz 3):** Satz 3 nennt nur die Blutabnahme und vergleichbar geringfügige Eingriffe; dass der Mundhöhlenabstrich dazu zählt, steht nicht im Text (Satz 4 regelt die Abnahme ohne Anordnung, nicht ohne Einwilligung). Das Modell führt es als Eingabe mundhoehlenabstrichGeringfuegig (`offen` bleibt `offen`; `geringfuegig_beispiele`).

## Befunde

* **Identitätsfeststellung (`identitaet_beispiele`):** Zulässig bei einem von drei Anlässen (beteiligt, kann Auskunft geben, hat Spuren hinterlassen). Die Ermächtigung der Kriminalpolizei umfasst die sechs Angaben des Satz 1 ohne weitere Voraussetzung, die vier Maßnahmen des Satz 2 soweit erforderlich. Die Durchsuchung der Person von sich aus ist bei fehlender Mitwirkung oder nicht sogleich feststellbarer Identität erlaubt.
* **Zulässigkeit der körperlichen Untersuchung (`identitaetsfeststellung_zulaessigkeit_beispiele`):** Einer von drei Gründen genügt; für die Untersuchung eines Personenkreises müssen alle Voraussetzungen des Abs 2 zusammenkommen.
* **Anordnung (`identitaetsfeststellung_anordnung_beispiele`):** Anordnung mit Bewilligung; bei Gefahr im Verzug Anordnung allein, dann Bewilligung unverzüglich einzuholen; wird sie nicht erteilt, ist die Anordnung zu widerrufen und das Ergebnis zu vernichten; der Mundhöhlenabstrich darf von der Kriminalpolizei von sich aus abgenommen werden.
* **Eingriffe (`eingriffe_beispiele`, `geringfuegig_beispiele`):** Operative Eingriffe und solche mit Gesundheitsschädigung von mehr als drei Tagen sind verboten (das Verbot schlägt die Zustimmung); andere Eingriffe mit Zustimmung nach Aufklärung; ohne Einwilligung nur Blutabnahme und vergleichbar geringfügige Eingriffe bei Z 1 oder Z 2.
* **Durchführung (`identitaetsfeststellung_durchfuehrung_beispiele`):** Von einem Arzt, der Mundhöhlenabstrich auch von einer besonders geschulten Person; Aufforderung, Bestätigung und Rechtszustand wie bei der Durchsuchung (Brücke zu `StPO.Durchsuchung`).
* **Beweisverwendung (`identitaetsfeststellung_verwendung_beispiele`):** Ergebnisse dürfen nur verwendet werden, wenn alle drei Voraussetzungen des Abs 6 vorliegen; solche aus anderen als strafprozessualen Gründen nur, wenn es zum Nachweis einer Straftat erforderlich ist, deretwegen die Untersuchung hätte angeordnet werden können.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben, auch ob ein Mundhöhlenabstrich ein geringfügiger Eingriff ist (`geringfuegig`; Satz 3 nennt ihn nicht). Die Ermächtigung nach § 118 Abs 2 setzt die Zulässigkeit nach Abs 1 voraus, ohne dass der Text es ausdrücklich sagt; das Modell rechnet beide getrennt (der Aufrufer prüft Abs 1 zuerst).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 52 Mutanten, 47 gültig, 39 getötet, 8 überlebt, 5 ungültig. Die 8 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig). Kein Satz ohne brechenden Mutanten.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* Die Mitwirkungspflicht ‚auf eine den Umständen nach angemessene Weise‘ (§ 118 Abs 3) im Einzelnen und der Inhalt der Mitteilung des Anlasses.
* Die Durchsuchung der Person nach § 117 Z 3 lit a im Einzelnen (§ 118 Abs 4).
* Die Voraussetzungen von § 178 StGB und die Begriffe ‚gefährliche Tätigkeit‘ und ‚berauschendes Mittel‘ (§ 123 Abs 4 Z 1; Eingaben).
* ‚Unverzüglich‘ (§ 123 Abs 3 Satz 2) und ‚sofort‘ (Satz 3): ohne Zahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 123 StPO, OLG Wien RW0000883 | `identitaet_beispiele`, `identitaetsfeststellung_zulaessigkeit_beispiele`, `identitaetsfeststellung_anordnung_beispiele`, `eingriffe_beispiele`, `geringfuegig_beispiele`, `identitaetsfeststellung_durchfuehrung_beispiele`, `identitaetsfeststellung_verwendung_beispiele`

namespace AustrianLawLean.StPO.IdentitaetKoerperlicheUntersuchung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 118: Identitätsfeststellung -/

/-- § 118 Abs 1: Identitätsfeststellung ist zulässig, wenn auf Grund bestimmter Tatsachen angenommen werden kann, dass eine Person an einer Straftat beteiligt ist, über die Umstände der Begehung Auskunft geben kann oder Spuren hinterlassen hat, die der Aufklärung dienen könnten. Einer von drei Anlässen genügt (Kleene-„oder“); hinreichende Bedingung: Ist keiner erfüllt, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p118/abs1 -/
def identitaetsfeststellungZulaessig (beteiligt kannAuskunftGeben hatSpurenHinterlassen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder beteiligt (Wertung.oder kannAuskunftGeben hatSpurenHinterlassen))

/-- Was die Kriminalpolizei zur Identitätsfeststellung ermitteln kann. -/
inductive Identitaetsmerkmal where
  | name
  | geschlecht
  | geburtsdatum
  | geburtsort
  | beruf
  | wohnanschrift
  | groesse
  | lichtbild
  | stimmaufnahme
  | papillarlinienabdruecke
  | sonstiges
  deriving DecidableEq, Repr

/-- § 118 Abs 2 Satz 1: Die Kriminalpolizei ist ermächtigt, zur Identitätsfeststellung die Namen einer Person, ihr Geschlecht, ihr Geburtsdatum, ihren Geburtsort, ihren Beruf und ihre Wohnanschrift zu ermitteln (`besteht`); weiteres sagt der Satz nicht (`nichtGeregelt`). Satz 2: Auch ermächtigt, die Größe festzustellen, zu fotografieren, die Stimme aufzunehmen und Papillarlinienabdrücke abzunehmen, soweit dies zur Identitätsfeststellung
    erforderlich ist: `besteht` bei erforderlich; ist es nicht erforderlich, sagt Satz 2 nichts (`nichtGeregelt`: ‚soweit‘ ohne ‚nur‘ nennt eine Voraussetzung der Ermächtigung, keinen Ausschluss); offen bleibt offen.
    * @key p118/abs2/satz1
    * @key p118/abs2/satz2 -/
def ermittlungErmaechtigt (m : Identitaetsmerkmal) (zurIdentitaetsfeststellungErforderlich : Wertung) : Ausgang :=
  match m with
  | .name | .geschlecht | .geburtsdatum | .geburtsort | .beruf | .wohnanschrift => .besteht
  | .groesse | .lichtbild | .stimmaufnahme | .papillarlinienabdruecke => vonWertungHinreichend zurIdentitaetsfeststellungErforderlich
  | .sonstiges => .nichtGeregelt

/-- § 118 Abs 3: Jedermann ist verpflichtet, auf eine den Umständen nach angemessene Weise an der Feststellung seiner Identität mitzuwirken (`besteht`, für jede Person); die Kriminalpolizei hat ihm auf Aufforderung mitzuteilen, aus welchem Anlass die Feststellung erfolgt (`besteht` bei Aufforderung, sonst `nichtGeregelt`).
    * @key p118/abs3 -/
def mitteilungDesAnlasses (aufgefordert : Bool) : Ausgang := if aufgefordert then .besteht else .nichtGeregelt

/-- Die Mitwirkungspflicht des § 118 Abs 3 erster Halbsatz trifft jedermann. -/
def mitwirkungspflichtIdentitaet : Ausgang := .besteht

/-- § 118 Abs 4: Wenn die Person nicht mitwirkt oder ihre Identität aus anderen Gründen nicht sogleich festgestellt werden kann, ist die Kriminalpolizei berechtigt, zur Identitätsfeststellung eine Durchsuchung der Person nach § 117 Z 3 lit a von sich aus durchzuführen: einer der beiden Gründe genügt (Kleene-„oder“); keiner: nichts geregelt.
    * @key p118/abs4 -/
def durchsuchungDerPersonVonSichAus (nichtMitgewirkt nichtSogleichFeststellbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder nichtMitgewirkt nichtSogleichFeststellbar)

/-- Beispiele zu § 118. -/
theorem identitaet_beispiele :
    identitaetsfeststellungZulaessig .ja .nein .nein = .besteht ∧ identitaetsfeststellungZulaessig .nein .ja .nein = .besteht ∧ identitaetsfeststellungZulaessig .nein .nein .ja = .besteht ∧
    identitaetsfeststellungZulaessig .nein .nein .nein = .nichtGeregelt ∧ identitaetsfeststellungZulaessig .nein .offen .nein = .offen ∧
    ermittlungErmaechtigt .name .nein = .besteht ∧ ermittlungErmaechtigt .geschlecht .nein = .besteht ∧ ermittlungErmaechtigt .geburtsdatum .nein = .besteht ∧
    ermittlungErmaechtigt .geburtsort .nein = .besteht ∧ ermittlungErmaechtigt .beruf .nein = .besteht ∧ ermittlungErmaechtigt .wohnanschrift .nein = .besteht ∧
    ermittlungErmaechtigt .groesse .ja = .besteht ∧ ermittlungErmaechtigt .groesse .nein = .nichtGeregelt ∧ ermittlungErmaechtigt .lichtbild .ja = .besteht ∧
    ermittlungErmaechtigt .stimmaufnahme .ja = .besteht ∧ ermittlungErmaechtigt .papillarlinienabdruecke .nein = .nichtGeregelt ∧ ermittlungErmaechtigt .papillarlinienabdruecke .offen = .offen ∧
    ermittlungErmaechtigt .sonstiges .ja = .nichtGeregelt ∧
    mitteilungDesAnlasses true = .besteht ∧ mitteilungDesAnlasses false = .nichtGeregelt ∧ mitwirkungspflichtIdentitaet = .besteht ∧
    durchsuchungDerPersonVonSichAus .ja .nein = .besteht ∧ durchsuchungDerPersonVonSichAus .nein .ja = .besteht ∧ durchsuchungDerPersonVonSichAus .nein .nein = .nichtGeregelt ∧
    durchsuchungDerPersonVonSichAus .nein .offen = .offen := by
  decide

/-! ## § 123: Körperliche Untersuchung -/

/-- § 123 Abs 1 Satz 1 mit Z 1 bis 3: Eine körperliche Untersuchung ist zulässig, wenn (Z 1) auf Grund bestimmter Tatsachen anzunehmen ist, dass eine Person Spuren hinterlassen hat, deren Sicherstellung und Untersuchung für die Aufklärung einer Straftat wesentlich sind, (Z 2) auf Grund bestimmter Tatsachen anzunehmen ist, dass eine Person Gegenstände im Körper verbirgt, die der Sicherstellung unterliegen, oder (Z 3) Tatsachen, die für die Aufklärung einer Straftat oder die
    Beurteilung der Zurechnungsfähigkeit von maßgebender Bedeutung sind, auf andere Weise nicht festgestellt werden können. Einer von dreien genügt; hinreichende Bedingung.
    * @key p123/abs1/satz1
    * @key p123/abs1/z1
    * @key p123/abs1/z2
    * @key p123/abs1/z3 -/
def untersuchungZulaessig (z1 z2 z3 : Wertung) : Ausgang := vonWertungHinreichend (Wertung.oder z1 (Wertung.oder z2 z3))

/-- § 123 Abs 2: Eine körperliche Untersuchung nach Abs 1 Z 1 ist auch an Personen zulässig, die einem durch bestimmte Merkmale individualisierbaren Personenkreis angehören, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass sich der Täter in diesem Personenkreis befindet, und die Aufklärung einer mit mehr als fünf Jahren Freiheitsstrafe bedrohten Straftat oder eines Verbrechens nach dem 10. Abschnitt des StGB andernfalls wesentlich erschwert wäre. Alle Voraussetzungen
    zusammen (Kleene-„und“); hinreichende Bedingung.
    * @key p123/abs2 -/
def untersuchungImPersonenkreis (z1Spuren individualisierbarerPersonenkreis taeterImPersonenkreis wesentlichErschwert : Wertung) (strafdrohungUeberFuenfJahreOderVerbrechenNach10Abschnitt : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.und z1Spuren (Wertung.und individualisierbarerPersonenkreis (Wertung.und taeterImPersonenkreis (Wertung.und wesentlichErschwert (Wertung.ofBool strafdrohungUeberFuenfJahreOderVerbrechenNach10Abschnitt)))))

/-- Beispiele zur Zulässigkeit: Einer von drei Gründen genügt; für den Personenkreis müssen alle fünf Voraussetzungen zusammenkommen. -/
theorem identitaetsfeststellung_zulaessigkeit_beispiele :
    untersuchungZulaessig .ja .nein .nein = .besteht ∧ untersuchungZulaessig .nein .ja .nein = .besteht ∧ untersuchungZulaessig .nein .nein .ja = .besteht ∧
    untersuchungZulaessig .nein .nein .nein = .nichtGeregelt ∧ untersuchungZulaessig .nein .nein .offen = .offen ∧
    untersuchungImPersonenkreis .ja .ja .ja .ja true = .besteht ∧ untersuchungImPersonenkreis .ja .ja .ja .ja false = .nichtGeregelt ∧
    untersuchungImPersonenkreis .ja .nein .ja .ja true = .nichtGeregelt ∧ untersuchungImPersonenkreis .ja .ja .offen .ja true = .offen ∧
    untersuchungImPersonenkreis .nein .ja .ja .ja true = .nichtGeregelt := by
  decide

/-- Die Art des Eingriffs (Abs 3 Satz 4, Abs 4). -/
inductive Eingriffsart where
  | mundhoehlenabstrich
  | blutabnahme
  | mrtOderRoentgenZurAltersdiagnostik
  | sonstigerEingriff
  deriving DecidableEq, Repr

/-- Der Weg der Anordnung (Abs 3). -/
inductive Weg where
  /-- Anordnung der Staatsanwaltschaft auf Grund gerichtlicher Bewilligung (Satz 1). -/
  | angeordnetMitBewilligung
  /-- Anordnung der Staatsanwaltschaft bei Gefahr im Verzug ohne Bewilligung (Satz 2). -/
  | angeordnetBeiGefahrImVerzug
  /-- Die Kriminalpolizei nimmt den Mundhöhlenabstrich von sich aus ab (Satz 4). -/
  | kriminalpolizeiVonSichAus
  deriving DecidableEq, Repr

/-- § 123 Abs 3 Satz 1, 2 und 4: Trägt der Weg `w`? Satz 1: Anordnung der Staatsanwaltschaft und gerichtliche Bewilligung (beides). Satz 2: bei Gefahr im Verzug die Anordnung der Staatsanwaltschaft allein. Satz 4: Der Mundhöhlenabstrich kann von der Kriminalpolizei von sich aus abgenommen werden: nur für diese Eingriffsart. Kleene-„und“.
    * @key p123/abs3/satz1
    * @key p123/abs3/satz2
    * @key p123/abs3/satz4 -/
def eingriffswegTraegt (e : Eingriffsart) (w : Weg) (anordnungDerStaatsanwaltschaft gerichtlicheBewilligung : Bool) (gefahrImVerzug : Wertung) : Wertung :=
  match w with
  | .angeordnetMitBewilligung => Wertung.ofBool (anordnungDerStaatsanwaltschaft && gerichtlicheBewilligung)
  | .angeordnetBeiGefahrImVerzug => Wertung.und (Wertung.ofBool anordnungDerStaatsanwaltschaft) gefahrImVerzug
  | .kriminalpolizeiVonSichAus => Wertung.ofBool (decide (e = .mundhoehlenabstrich))

/-- § 123 Abs 3 Satz 2, zweiter Halbsatz: Bei einer Anordnung bei Gefahr im Verzug hat die Staatsanwaltschaft unverzüglich die gerichtliche Bewilligung einzuholen (`besteht`); bei anderem Weg sagt der Satz nichts (`nichtGeregelt`).
    * @key p123/abs3/satz2 -/
def bewilligungEinzuholen (w : Weg) : Ausgang := if w = .angeordnetBeiGefahrImVerzug then .besteht else .nichtGeregelt

/-- § 123 Abs 3 Satz 3: Wird die Bewilligung nicht erteilt, hat die Staatsanwaltschaft die Anordnung sofort zu widerrufen und das Ergebnis der körperlichen Untersuchung vernichten zu lassen (`besteht` bei einer Anordnung bei Gefahr im Verzug und `nein`); erteilt oder anderer Weg: nichts geregelt; offen bleibt offen.
    * @key p123/abs3/satz3 -/
def widerrufUndVernichtung (w : Weg) (bewilligungErteilt : Wertung) : Ausgang :=
  if w = .angeordnetBeiGefahrImVerzug then vonWertungHinreichend (Wertung.nicht bewilligungErteilt) else .nichtGeregelt

/-- Beispiele zur Anordnung: Anordnung mit Bewilligung; Gefahr im Verzug nur bei feststehender Gefahr; Mundhöhlenabstrich von der Kriminalpolizei nur für diese Eingriffsart; Bewilligung einholen; Widerruf und Vernichtung bei nicht erteilter Bewilligung. -/
theorem identitaetsfeststellung_anordnung_beispiele :
    eingriffswegTraegt .blutabnahme .angeordnetMitBewilligung true true .nein = .ja ∧ eingriffswegTraegt .blutabnahme .angeordnetMitBewilligung true false .nein = .nein ∧
    eingriffswegTraegt .blutabnahme .angeordnetMitBewilligung false true .nein = .nein ∧
    eingriffswegTraegt .blutabnahme .angeordnetBeiGefahrImVerzug true false .ja = .ja ∧ eingriffswegTraegt .blutabnahme .angeordnetBeiGefahrImVerzug true false .nein = .nein ∧
    eingriffswegTraegt .blutabnahme .angeordnetBeiGefahrImVerzug true false .offen = .offen ∧ eingriffswegTraegt .blutabnahme .angeordnetBeiGefahrImVerzug false false .ja = .nein ∧
    eingriffswegTraegt .mundhoehlenabstrich .kriminalpolizeiVonSichAus false false .nein = .ja ∧ eingriffswegTraegt .blutabnahme .kriminalpolizeiVonSichAus false false .nein = .nein ∧
    bewilligungEinzuholen .angeordnetBeiGefahrImVerzug = .besteht ∧ bewilligungEinzuholen .angeordnetMitBewilligung = .nichtGeregelt ∧
    widerrufUndVernichtung .angeordnetBeiGefahrImVerzug .nein = .besteht ∧ widerrufUndVernichtung .angeordnetBeiGefahrImVerzug .ja = .nichtGeregelt ∧
    widerrufUndVernichtung .angeordnetBeiGefahrImVerzug .offen = .offen ∧ widerrufUndVernichtung .angeordnetMitBewilligung .nein = .nichtGeregelt := by
  decide

/-- § 123 Abs 4 Satz 1: Operative Eingriffe und alle Eingriffe, die eine Gesundheitsschädigung von mehr als dreitägiger Dauer bewirken könnten, sind unzulässig: `ausgeschlossen` bei operativem Eingriff oder wenn eine solche Schädigung bewirkt werden könnte; sonst sagt der Satz nichts (`nichtGeregelt`); offen bleibt offen.
    * @key p123/abs4/satz1 -/
def eingriffVerboten (operativ : Bool) (gesundheitsschaedigungUeberDreiTageMoeglich : Wertung) : Ausgang :=
  if operativ then .ausgeschlossen else vonWertungVerbot gesundheitsschaedigungUeberDreiTageMoeglich

/-- § 123 Abs 4 Satz 2: Andere Eingriffe dürfen vorgenommen werden, wenn die zu untersuchende Person nach vorheriger Aufklärung über die möglichen Folgen ausdrücklich zustimmt (`besteht`); ohne diese Zustimmung sagt der Satz nichts (`nichtGeregelt`, Satz 3 regelt die Eingriffe ohne Einwilligung).
    * @key p123/abs4/satz2 -/
def eingriffMitZustimmung (ausdruecklichZugestimmtNachAufklaerung : Bool) : Ausgang := if ausdruecklichZugestimmtNachAufklaerung then .besteht else .nichtGeregelt

/-- Ob der Eingriff „geringfügig“ ist, wie ihn Abs 4 Satz 3 verlangt: Die Blutabnahme ist es (genannt); der Mundhöhlenabstrich ist Eingabe (`mundhoehlenabstrichGeringfuegig`: der Text nennt ihn in Satz 3 nicht; Satz 4 regelt die Abnahme ohne Anordnung, nicht ohne Einwilligung, und trägt die Geringfügigkeit nicht); **Lesart (Spannung):** MRT und Röntgen zur Altersdiagnostik gelten nach RW0000883 als geringfügig (`rechtssatzAnwenden` `ja`), nach dem Wortlaut allein (`nein`) trägt der Text die Geringfügigkeit nicht; ein sonstiger Eingriff ist Eingabe.
    * @key p123/abs4/satz3 -/
def geringfuegig (e : Eingriffsart) (rechtssatzAnwenden mundhoehlenabstrichGeringfuegig sonstigerEingriffGeringfuegig : Wertung) : Wertung :=
  match e with
  | .blutabnahme => .ja
  | .mundhoehlenabstrich => mundhoehlenabstrichGeringfuegig
  | .mrtOderRoentgenZurAltersdiagnostik => rechtssatzAnwenden
  | .sonstigerEingriff => sonstigerEingriffGeringfuegig

/-- § 123 Abs 4 Satz 3 mit Z 1 und Z 2: Ohne Einwilligung darf eine Blutabnahme oder ein vergleichbar geringfügiger Eingriff vorgenommen werden, wenn (Z 1) die Person im Verdacht steht, eine Straftat nach § 178 StGB (lit a) oder eine Straftat gegen Leib und Leben durch Ausübung einer gefährlichen Tätigkeit in alkoholisiertem oder sonst durch ein berauschendes Mittel beeinträchtigtem Zustand (lit b) begangen zu haben, oder (Z 2) die körperliche Untersuchung des Beschuldigten zur Aufklärung einer mit mehr als fünf Jahren Freiheitsstrafe bedrohten Straftat oder eines Verbrechens nach dem 10. Abschnitt des
    StGB erforderlich ist. Geringfügigkeit und eine der beiden Z (Z 1: eine der beiden lit); hinreichende Bedingung.
    * @key p123/abs4/satz3
    * @key p123/abs4/z1/satz1
    * @key p123/abs4/z1/lita
    * @key p123/abs4/z1/litb
    * @key p123/abs4/z2 -/
def eingriffOhneEinwilligung (geringfuegigerEingriff verdachtParagraph178StGB verdachtGefaehrlicheTaetigkeitBerauscht z2 : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und geringfuegigerEingriff (Wertung.oder (Wertung.oder verdachtParagraph178StGB verdachtGefaehrlicheTaetigkeitBerauscht) z2))

/-- Das Ergebnis für einen Eingriff: Ein feststehendes Verbot (Satz 1) geht vor (`ausgeschlossen`); ist es offen, ist auch ein sonst zulässiger Eingriff nur `offen`; sonst gilt die Zustimmung oder die Ermächtigung ohne Einwilligung (`Beschlagnahme.verwertungErgebnis`, dieselbe Rechenregel: Verbot schlägt Voraussetzung).
    * @key p123/abs4/satz1
    * @key p123/abs4/satz2
    * @key p123/abs4/satz3 -/
def eingriffErgebnis (verbot zustimmung ohneEinwilligung : Ausgang) : Ausgang :=
  AustrianLawLean.StPO.Beschlagnahme.verwertungErgebnis
    (if zustimmung = .besteht ∨ ohneEinwilligung = .besteht then .besteht else if zustimmung = .offen ∨ ohneEinwilligung = .offen then .offen else .nichtGeregelt) verbot

/-- Beispiele zu den Eingriffen. -/
theorem eingriffe_beispiele :
    eingriffVerboten true .nein = .ausgeschlossen ∧ eingriffVerboten false .ja = .ausgeschlossen ∧ eingriffVerboten false .nein = .nichtGeregelt ∧ eingriffVerboten false .offen = .offen ∧
    eingriffMitZustimmung true = .besteht ∧ eingriffMitZustimmung false = .nichtGeregelt ∧
    eingriffOhneEinwilligung .ja .ja .nein .nein = .besteht ∧ eingriffOhneEinwilligung .ja .nein .ja .nein = .besteht ∧ eingriffOhneEinwilligung .ja .nein .nein .ja = .besteht ∧
    eingriffOhneEinwilligung .ja .nein .nein .nein = .nichtGeregelt ∧ eingriffOhneEinwilligung .nein .ja .nein .nein = .nichtGeregelt ∧ eingriffOhneEinwilligung .ja .offen .nein .nein = .offen ∧
    eingriffErgebnis .nichtGeregelt .besteht .nichtGeregelt = .besteht ∧ eingriffErgebnis .nichtGeregelt .nichtGeregelt .besteht = .besteht ∧
    eingriffErgebnis .ausgeschlossen .besteht .besteht = .ausgeschlossen ∧ eingriffErgebnis .offen .besteht .nichtGeregelt = .offen ∧ eingriffErgebnis .offen .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧
    eingriffErgebnis .nichtGeregelt .nichtGeregelt .nichtGeregelt = .nichtGeregelt := by
  decide

/-- Beispiele zur Geringfügigkeit: Die Blutabnahme ist geringfügig; MRT und Röntgen zur Altersdiagnostik nach dem Rechtssatz (`ja`), nach dem Wortlaut nicht (`nein`), mit offener Lesart offen; der Mundhöhlenabstrich nur, wenn die Eingabe es sagt (ohne Einwilligung dann zulässig, sonst nicht geregelt). -/
theorem geringfuegig_beispiele :
    geringfuegig .blutabnahme .nein .nein .nein = .ja ∧ geringfuegig .mrtOderRoentgenZurAltersdiagnostik .ja .nein .nein = .ja ∧ geringfuegig .mrtOderRoentgenZurAltersdiagnostik .nein .ja .ja = .nein ∧
    geringfuegig .mrtOderRoentgenZurAltersdiagnostik .offen .nein .nein = .offen ∧ geringfuegig .sonstigerEingriff .ja .ja .nein = .nein ∧ geringfuegig .sonstigerEingriff .nein .nein .ja = .ja ∧
    geringfuegig .mundhoehlenabstrich .nein .ja .nein = .ja ∧ geringfuegig .mundhoehlenabstrich .ja .nein .ja = .nein ∧ geringfuegig .mundhoehlenabstrich .nein .offen .nein = .offen ∧
    eingriffOhneEinwilligung (geringfuegig .mrtOderRoentgenZurAltersdiagnostik .ja .nein .nein) .nein .nein .ja = .besteht ∧
    eingriffOhneEinwilligung (geringfuegig .mrtOderRoentgenZurAltersdiagnostik .nein .nein .nein) .nein .nein .ja = .nichtGeregelt ∧
    eingriffOhneEinwilligung (geringfuegig .mundhoehlenabstrich .nein .ja .nein) .nein .nein .ja = .besteht ∧
    eingriffOhneEinwilligung (geringfuegig .mundhoehlenabstrich .nein .nein .nein) .nein .nein .ja = .nichtGeregelt := by
  decide

/-- § 123 Abs 5 Satz 1: Jede körperliche Untersuchung ist von einem Arzt vorzunehmen; ein Mundhöhlenabstrich kann auch von einer anderen, besonders geschulten Person abgenommen werden. Ordnungsvorschrift ohne genannte Rechtsfolge und ohne „nur“: Die Vornahme durch einen Arzt (beim Mundhöhlenabstrich auch durch eine besonders geschulte Person) entspricht dem Gebot (`besteht`); sonst nennt der Text keine Rechtsfolge (`nichtGeregelt`), kein Ausschluss.
    * @key p123/abs5/satz1 -/
def durchfuehrungDurch (e : Eingriffsart) (arzt besondersGeschultePerson : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.ofBool (arzt || (decide (e = .mundhoehlenabstrich) && besondersGeschultePerson)))

/-- § 123 Abs 5 Satz 2 (§ 121 Abs 1 sinngemäß): Vor jeder körperlichen Untersuchung ist der Betroffene unter Angabe der Gründe aufzufordern, sie zuzulassen; von der Aufforderung darf nur bei Gefahr im Verzug abgesehen werden (`Durchsuchung.aufforderungGenuegt`; die Ausnahme des § 119 Abs 2 Z 1 ist nicht übertragen).
    * @key p123/abs5/satz2 -/
def aufforderungVorUntersuchung (aufgefordert : Bool) (gefahrImVerzug : Wertung) : Wertung :=
  AustrianLawLean.StPO.Durchsuchung.aufforderungGenuegt aufgefordert gefahrImVerzug

/-- § 123 Abs 5 Satz 2 (§ 122 Abs 3 sinngemäß): Dem Betroffenen ist sogleich oder längstens binnen 24 Stunden eine Bestätigung über die Untersuchung und deren Ergebnis samt der Anordnung und gerichtlichen Entscheidung auszufolgen oder zuzustellen (`Durchsuchung.pruefeBestaetigung`).
    * @key p123/abs5/satz2 -/
def bestaetigungUntersuchung (beginn : Zeitpunkt) (zugestellt : Option Zeitpunkt) (stichtag : Zeitpunkt) : AustrianLawLean.StGG.Hausrecht.ZustellErgebnis :=
  AustrianLawLean.StPO.Durchsuchung.pruefeBestaetigung beginn zugestellt stichtag

/-- § 123 Abs 5 Satz 2 (§ 122 Abs 1 letzter Satz sinngemäß): Wird die Bewilligung nicht erteilt, haben Staatsanwaltschaft und Kriminalpolizei den der gerichtlichen Entscheidung entsprechenden Rechtszustand herzustellen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p123/abs5/satz2 -/
def rechtszustandHerzustellen (bewilligungErteilt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht bewilligungErteilt)

/-- Beispiele zur Durchführung: Arzt; Mundhöhlenabstrich auch durch geschulte Person; Aufforderung; Bestätigung binnen 24 Stunden (Untersuchung am Montag, 14. Dezember 2026 um 10:00 Uhr: Bestätigung am 15. Dezember um 10:00 Uhr rechtzeitig, um 10:01 Uhr versäumt); Herstellung des Rechtszustands. -/
theorem identitaetsfeststellung_durchfuehrung_beispiele :
    durchfuehrungDurch .blutabnahme true false = .besteht ∧ durchfuehrungDurch .blutabnahme false true = .nichtGeregelt ∧
    durchfuehrungDurch .mundhoehlenabstrich false true = .besteht ∧ durchfuehrungDurch .mundhoehlenabstrich false false = .nichtGeregelt ∧
    aufforderungVorUntersuchung true .nein = .ja ∧ aufforderungVorUntersuchung false .ja = .ja ∧ aufforderungVorUntersuchung false .nein = .nein ∧ aufforderungVorUntersuchung false .offen = .offen ∧
    (let b := Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0
     bestaetigungUntersuchung b (some (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 0)) b = .rechtzeitig ∧
     bestaetigungUntersuchung b (some (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 1)) b = .versaeumt) ∧
    rechtszustandHerzustellen .nein = .besteht ∧ rechtszustandHerzustellen .ja = .nichtGeregelt ∧ rechtszustandHerzustellen .offen = .offen := by
  decide

/-- § 123 Abs 6 Satz 1 mit Z 1 bis 3: Als Beweismittel dürfen die Ergebnisse einer körperlichen Untersuchung „nur“ verwendet werden, wenn (Z 1) die Voraussetzungen für eine körperliche Untersuchung vorlagen, (Z 2) sie rechtmäßig angeordnet worden ist und (Z 3) die Verwendung zum Nachweis einer Straftat dient, deretwegen sie angeordnet wurde oder hätte angeordnet werden können. Notwendig, alle drei zusammen: fehlt eine, `ausgeschlossen`; sonst `nichtGeregelt`.
    * @key p123/abs6/satz1
    * @key p123/abs6/z1
    * @key p123/abs6/z2
    * @key p123/abs6/z3 -/
def ergebnisVerwendbar (voraussetzungenLagenVor rechtmaessigAngeordnet dientNachweisEinerAnlassstraftat : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und voraussetzungenLagenVor (Wertung.und rechtmaessigAngeordnet dientNachweisEinerAnlassstraftat))

/-- § 123 Abs 7: Ergebnisse einer körperlichen Untersuchung, die aus anderen als strafprozessualen Gründen durchgeführt wurde, dürfen in einem Strafverfahren „nur“ als Beweismittel verwendet werden, wenn dies zum Nachweis einer Straftat, deretwegen die Untersuchung hätte angeordnet werden können, erforderlich ist: notwendig, beides zusammen.
    * @key p123/abs7 -/
def ergebnisAusAnderenGruendenVerwendbar (zumNachweisErforderlich haetteAngeordnetWerdenKoennen : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und zumNachweisErforderlich haetteAngeordnetWerdenKoennen)

/-- Beispiele zur Beweisverwendung. -/
theorem identitaetsfeststellung_verwendung_beispiele :
    ergebnisVerwendbar .ja .ja .ja = .nichtGeregelt ∧ ergebnisVerwendbar .nein .ja .ja = .ausgeschlossen ∧ ergebnisVerwendbar .ja .nein .ja = .ausgeschlossen ∧
    ergebnisVerwendbar .ja .ja .nein = .ausgeschlossen ∧ ergebnisVerwendbar .ja .ja .offen = .offen ∧ ergebnisVerwendbar .nein .offen .ja = .ausgeschlossen ∧
    ergebnisAusAnderenGruendenVerwendbar .ja .ja = .nichtGeregelt ∧ ergebnisAusAnderenGruendenVerwendbar .nein .ja = .ausgeschlossen ∧
    ergebnisAusAnderenGruendenVerwendbar .ja .nein = .ausgeschlossen ∧ ergebnisAusAnderenGruendenVerwendbar .ja .offen = .offen := by
  decide

end AustrianLawLean.StPO.IdentitaetKoerperlicheUntersuchung
