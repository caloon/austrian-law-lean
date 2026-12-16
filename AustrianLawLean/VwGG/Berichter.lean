import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VwGG.Einrichtung
import AustrianLawLean.VwGG.Leitung

/-!
# Verstärkter Senat, Berichter, Beratung und Abstimmung, Akten (§§ 13 bis 19 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 13 (`NOR40148050`), § 14 (`NOR40228867`), § 15 (`NOR40235321`), § 17 (`NOR40148054`), § 18 (`NOR40270769`), § 19 (`NOR12011204`).

Das Modul erfasst, was an §§ 13 bis 19 VwGG eine Rechenregel hat: die Verstärkung des Fünfersenates (§ 13), die Mitberichter und die
Anordnungen des Berichters ohne Senatsbeschluss (§ 14), die Reihenfolge der Stimmabgabe, die Mehrheit und den Gang der
Abstimmung sowie die Beratung mit Mitteln der Telekommunikation und im Umlaufweg (§ 15), die Vernichtung nichtelektronischer
Dokumente (§ 18). Senate, Vollversammlung und die Zuständigkeitsverteilung stehen in `AustrianLawLean.VwGG.Leitung`, die Reihung
der Mitglieder in `AustrianLawLean.VwGG.Einrichtung`. Der Tätigkeitsbericht (§ 20) steht in `AustrianLawLean.VwGG.Taetigkeitsbericht`.
Fristen werden hier nach den Bausteinen der Grundlagen (`Datum.plusMonate`) gerechnet.

Zitate:
* **§ 13 VwGG:**
  * § 13 Abs 1 Satz 1: „Der Fünfersenat ist durch vier weitere Mitglieder (§ 11 Abs. 2) zu verstärken (verstärkter Senat), wenn er mit Beschluss ausspricht,“
  * § 13 Abs 1 Z 1: „dass die Entscheidung ein Abgehen von der bisherigen Rechtsprechung des Verwaltungsgerichtshofes bedeuten würde;“
  * § 13 Abs 1 Z 2: „dass die zu lösende Rechtsfrage in der bisherigen Rechtsprechung des Verwaltungsgerichtshofes nicht einheitlich beantwortet wird.“
  * § 13 Abs 2: „Eine Beschlussfassung auf Verstärkung des Senates im Sinne des Abs. 1 ist für Entscheidungen über den Aufwandersatz nicht zulässig.“
* **§ 14 VwGG:**
  * § 14 Abs 1 Satz 1: „Der Präsident weist jede anfallende Rechtssache dem nach der Geschäftsverteilung zuständigen Senat zu und bestellt ein Mitglied desselben zum Berichter.“
  * § 14 Abs 1 Satz 2: „Für die Beratungen der verstärkten Senate (§ 13) ist ein zweites, nötigenfalls ein drittes Mitglied als Mitberichter zu bestellen.“
  * § 14 Abs 2: „Verfahrensleitende Anordnungen im Vorverfahren, verfahrensleitende Anordnungen, die nur zur Vorbereitung der Entscheidung dienen, sowie verfahrensleitende Anordnungen und Entscheidungen betreffend die Zuerkennung der aufschiebenden Wirkung und die Verfahrenshilfe (§ 61) trifft der Berichter ohne Senatsbeschluss.“
  * § 14 Abs 3: „Der Berichter kann sich der Mithilfe eines rechtskundigen Bediensteten bedienen.“
  * § 14 Abs 4: „Dem Berichter (Mitberichter) darf eine Rechtssache nur im Fall seiner Verhinderung oder dann abgenommen werden, wenn er wegen des Umfangs seiner Aufgaben an deren Erledigung innerhalb einer angemessenen Frist gehindert ist.“
  * § 14 Abs 5: „Die näheren Regelungen über die Genehmigung der Anordnungen und Entscheidungen des Berichters/der Berichterin und über die Ausfertigung von schriftlichen Anordnungen und Entscheidungen des Berichters/der Berichterin werden in der Geschäftsordnung (§ 19) getroffen.“
* **§ 15 VwGG:**
  * § 15 Abs 1: „Die Beratungen und Abstimmungen der Vollversammlung und der Senate sind nicht öffentlich.“
  * § 15 Abs 2 Satz 1: „Der Vorsitzende leitet die Beratung und die Abstimmung.“
  * § 15 Abs 2 Satz 2: „Der Berichter gibt seine Stimme zuerst ab, die Mitberichter unmittelbar danach in der Reihenfolge, in der sie Bericht erstattet haben, der Vorsitzende, der sich an der Abstimmung gleich jedem anderen Mitglied zu beteiligen hat, zuletzt.“
  * § 15 Abs 2 Satz 3: „Außerdem stimmen die dem Dienstrang nach älteren Mitglieder vor den jüngeren.“
  * § 15 Abs 2 Satz 4: „Kein Mitglied darf die Abstimmung über die zur Beschlussfassung gestellte Frage verweigern, und zwar auch dann nicht, wenn es bei der Abstimmung über eine Vorfrage in der Minderheit geblieben ist.“
  * § 15 Abs 3 Satz 1: „Hat ein Antrag im Senat oder in der Vollversammlung mehr als die Hälfte der Stimmen auf sich vereinigt, so gilt er, soweit das Gesetz nicht anderes vorschreibt, als beschlossen.“
  * § 15 Abs 3 Satz 2: „Hat sich für keine Meinung die erforderliche Mehrheit ergeben, so ist die Umfrage zu wiederholen.“
  * § 15 Abs 3 Satz 3: „Ergibt sich auch hiebei nicht die erforderliche Stimmenanzahl, so ist eine neuerliche Abstimmung vorzunehmen, bei der die Anträge nötigenfalls in mehrere Fragepunkte zu zerlegen sind.“
  * § 15 Abs 3 Satz 4: „In der Vollversammlung gibt bei Stimmengleichheit die Stimme des Vorsitzenden den Ausschlag.“
  * § 15 Abs 4: „In Rechtssachen, in denen ein Strafsenat (§ 11 Abs. 1) oder ein Dreiersenat (§ 12 Abs. 1) entscheidet, kann der Vorsitzende/die Vorsitzende verfügen, dass die Beratung und Abstimmung nach Maßgabe der technischen Möglichkeiten mit Mitteln der Telekommunikation durchgeführt wird oder dass die Beratung und Abstimmung abweichend von Abs. 2 durch Einholung der Zustimmung der anderen Mitglieder des Strafsenates bzw. des Dreiersenates im Umlaufweg ersetzt wird, wenn keines der Mitglieder des Strafsenates bzw. des Dreiersenates widerspricht.“
  * § 15 Abs 5: „Wenn ein Fünfersenat (§ 11 Abs. 1 bzw. § 12 Abs. 2) im Fall außergewöhnlicher Verhältnisse nicht innerhalb angemessener Frist zusammentreten kann, kann der Vorsitzende/die Vorsitzende in Rechtssachen, in denen der Fünfersenat entscheidet, verfügen, dass die Beratung und Abstimmung nach Maßgabe der technischen Möglichkeiten mit Mitteln der Telekommunikation durchgeführt wird, wenn nicht wenigstens drei Mitglieder des Fünfersenates widersprechen, oder dass die Beratung und Abstimmung abweichend von Abs. 2 durch Einholung der Zustimmung der anderen Mitglieder des Fünfersenates im Umlaufweg ersetzt wird, wenn keines der Mitglieder des Fünfersenates widerspricht.“
  * § 15 Abs 6: „Wenn ein verstärkter Senat (§ 13 Abs. 1) im Fall außergewöhnlicher Verhältnisse nicht innerhalb angemessener Frist zusammentreten kann, kann der Vorsitzende/die Vorsitzende in Rechtssachen, in denen der verstärkte Senat entscheidet, verfügen, dass die Beratung und Abstimmung nach Maßgabe der technischen Möglichkeiten mit Mitteln der Telekommunikation durchgeführt wird, wenn nicht wenigstens fünf Mitglieder des verstärkten Senates widersprechen, oder dass die Beratung und Abstimmung abweichend von Abs. 2 durch Einholung der Zustimmung der anderen Mitglieder des verstärkten Senates im Umlaufweg ersetzt wird, wenn keines der Mitglieder des verstärkten Senates widerspricht.“
  * § 15 Abs 7: „Wenn die Vollversammlung (§ 10 Abs. 1) im Fall außergewöhnlicher Verhältnisse nicht innerhalb angemessener Frist zusammentreten kann, kann der Vorsitzende/die Vorsitzende in den Angelegenheiten gemäß § 10 Abs. 2 Z 1 bis 4 verfügen, dass die Beratung und Abstimmung nach Maßgabe der technischen Möglichkeiten mit Mitteln der Telekommunikation durchgeführt wird oder dass die Beratung und Abstimmung abweichend von Abs. 2 durch Einholung der Zustimmung der anderen Mitglieder der Vollversammlung im Umlaufweg ersetzt wird, wenn nicht wenigstens ein Drittel der Mitglieder der Vollversammlung widerspricht.“
  * § 15 Abs 8: „Die näheren Regelungen werden in der Geschäftsordnung (§ 19) getroffen.“
* **§ 17 VwGG:**
  * § 17 Abs 1: „Beim Verwaltungsgerichtshof ist ein Evidenzbüro einzurichten.“
  * § 17 Abs 2 Satz 1: „Der Präsident hat ein Mitglied des Verwaltungsgerichtshofes zum Leiter des Evidenzbüros zu bestellen.“
  * § 17 Abs 2 Satz 2: „Der Leiter des Evidenzbüros hat dem Präsidenten über Erkenntnisse und Beschlüsse, die von der bisherigen Rechtsprechung abweichen, zu berichten.“
  * § 17 Abs 3: „Dem Evidenzbüro obliegt insbesondere die Registrierung der Erkenntnisse des Verwaltungsgerichtshofes, im Bedarfsfall auch der Entscheidungen anderer oberster Gerichte und des einschlägigen Schrifttums.“
* **§ 18 VwGG:**
  * § 18 Abs 1 Satz 1: „Soweit der Verwaltungsgerichtshof die die Rechtssache betreffenden Akten elektronisch führt, sind einlangende nichtelektronische Dokumente von der Geschäftsstelle nach dem Stand der Technik in ein elektronisches Dokument zu übertragen.“
  * § 18 Abs 1 Satz 2: „Die bildliche und inhaltliche Übereinstimmung des elektronischen Dokuments mit dem ursprünglichen Schriftsatz bzw. der ursprünglichen Beilage und die Unveränderbarkeit und Aufwärtskompatibilität des elektronischen Dokuments sind sicherzustellen.“
  * § 18 Abs 1 Satz 3: „Der Zeitpunkt der Übertragung ist unveränderbar zu dokumentieren.“
  * § 18 Abs 2: „Ist die Übertragung in ein elektronisches Dokument nicht möglich oder untunlich oder wurden Beilagen auf Papier in Urschrift oder im Original vorgelegt, sind die nichtelektronischen Dokumente gesondert aufzubewahren.“
  * § 18 Abs 3: „Nichtelektronische Dokumente können, sofern sie nicht gemäß Abs. 2 gesondert aufzubewahren oder gemäß § 30c Abs. 2 zurückzustellen sind, sechs Monate nach der Übertragung in ein elektronisches Dokument gemäß Abs. 1 vernichtet werden.“
  * § 18 Abs 4 Satz 1: „Werden Akten elektronisch geführt, so sind auf Papier erstellte Erledigungen des Verwaltungsgerichtshofes nach dem Stand der Technik in ein elektronisches Dokument zu übertragen.“
  * § 18 Abs 4 Satz 2: „Die Geschäftsstelle hat die Übereinstimmung mit der Urschrift und die Unterfertigung zu bestätigen.“
  * § 18 Abs 4 Satz 3: „Danach kann die Urschrift vernichtet werden.“
  * § 18 Abs 4 Satz 4: „Als rechtlicher Zeitpunkt der Erstellung der elektronischen Urschrift gilt die Unterschriftsleistung auf der auf Papier erstellten Urschrift.“
* **§ 19 VwGG:**
  * § 19 Satz 1: „Das Nähere über die Führung der Geschäfte enthält die Geschäftsordnung, die der Verwaltungsgerichtshof in der Vollversammlung selbst beschließt.“
  * § 19 Satz 2: „Sie ist vom Bundeskanzler im Bundesgesetzblatt kundzumachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 13, 14, 15, 17, 18 und
19 VwGG ohne Treffer. Das heißt nur, dass unter der Norm „VwGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht
abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des
Verwaltungsgerichtshofes wurde **nicht abgefragt**. Ob sie vom Wortlaut abweicht, ist offen.

## Befunde

* **Die Verstärkung hat vier Ausgänge (`verstaerkung`):** verstärkt (Beschluss nach Z 1 oder Z 2), kein Beschluss, nur im
  Fünfersenat möglich, und bei Aufwandersatz unzulässig; der Aufwandersatz schlägt den Beschluss
  (`verstaerkung_aufwandersatz_unzulaessig`). Ein verstärkter Senat hat neun Mitglieder, vier mehr als der Fünfersenat
  (`AustrianLawLean.VwGG.Leitung.senate_beispiele`).
* **Die Stimmreihenfolge ist eine Ordnung (`stimmtVor`):** Berichter, Mitberichter nach Reihenfolge ihres Berichts, die anderen nach
  Dienstrang (der ältere zuerst), der Vorsitzende zuletzt; der Vorsitzende stimmt nach jedem anderen Rollenträger
  (`vorsitzender_zuletzt`).
* **„Mehr als die Hälfte der Stimmen“ ist strenger als die Hälfte (`mehrheit`):** Bei vier Stimmen genügen zwei nicht, drei sind
  nötig; in der Vollversammlung entscheidet bei Stimmengleichheit die Stimme des Vorsitzenden (`vollversammlungAngenommen`), in den
  Senaten sagt § 15 Abs 3 dazu nichts.
* **Keine dritte Umfrage vorgesehen (`abstimmungsausgang`):** Ergibt auch die neuerliche Abstimmung keine Mehrheit, nennt § 15 Abs 3
  keinen weiteren Schritt: Ergebnis `nichtGeregelt`.
* **Die Schwellen der Telekommunikation und des Umlaufs sind verschieden (`telekommunikation`, `umlauf`):** Strafsenat und Dreiersenat
  brauchen keine außergewöhnlichen Verhältnisse; Fünfersenat: weniger als drei Widersprechende (für Telekommunikation), verstärkter
  Senat: weniger als fünf, Vollversammlung: weniger als ein Drittel; im Umlaufweg darf in den Senaten niemand widersprechen.
* **Vernichtung nichtelektronischer Dokumente: zwei Lesarten (`vernichtungZulaessig`):** Am gleichnamigen Tag sechs Monate nach der
  Übertragung ist die Vernichtung nach der einen Lesart möglich, nach der anderen erst am Tag danach
  (`lesarten_unterscheiden_sich_am_stichtag`).
* **Nicht-Leerheit:** Jeder Ausgang von `verstaerkung`, `abstimmungsausgang`, `telekommunikation` und `vernichtungZulaessig` kommt in
  einem Beispiel vor.

**Annahmen:**

* Die Reihenfolge nach Dienstrang nutzt die Reihung des § 4 (`AustrianLawLean.VwGG.Einrichtung.reihung`); der Dienstrang des § 15 Abs 2
  Satz 3 ist in der Vorschrift nicht erklärt.
* **Lesart zu § 15 Abs 4 bis 7:** Die Verfügung des Vorsitzenden betrifft die Beratung und Abstimmung als Ganzes; die Bedingung
  „wenn nicht wenigstens ein Drittel der Mitglieder der Vollversammlung widerspricht“ in Abs 7 gilt für Telekommunikation und
  Umlaufweg zugleich (der Satz verbindet beide mit „oder“ vor der Bedingung). In Abs 4 knüpft nur der Umlaufweg an das Fehlen eines
  Widerspruchs an; dort steht für die Telekommunikation kein Widerspruchsrecht. „Nach Maßgabe der technischen Möglichkeiten“ und
  außergewöhnliche Verhältnisse sind Wertungen.
* **Lesart zu § 15 Abs 3:** Der Satz „Hat sich für keine Meinung die erforderliche Mehrheit ergeben“ ist erfüllt, wenn der Antrag
  nicht mehr als die Hälfte der Stimmen erhält; die Zahl der Stimmen ist die Zahl der Stimmberechtigten (Abs 2 Satz 4 erlaubt keine
  Stimmenthaltung).
* **Lesart zu § 18 Abs 3:** „sechs Monate nach der Übertragung“: Lesart A rechnet mit dem gleichnamigen Tag (`Datum.plusMonate`, mit
  Klemmregel), Lesart B erst ab dem Tag danach (nach Ablauf der sechs Monate).

## Mutationstest

Werkzeug `tools/mutiere.py` (am 15. Dezember 2026): 95 Mutanten, 93 gültig, 93 getötet, 0 überlebt.

## Nicht modelliert

* @nicht-modelliert p14/abs1/satz1: Der Präsident weist jede Rechtssache dem nach der Geschäftsverteilung zuständigen Senat zu und bestellt den Berichter; der zuständige Senat steht in `AustrianLawLean.VwGG.Leitung.zustaendigerSenat`, die Auswahl des Berichters ist Organisationsakt ohne Rechenregel.
* @nicht-modelliert p14/abs3: Erlaubnis („kann“), sich eines rechtskundigen Bediensteten zu bedienen, ohne Bedingung.
* @nicht-modelliert p14/abs5: Verweis auf die Geschäftsordnung (§ 19) für Genehmigung und Ausfertigung der Entscheidungen des Berichters; der Inhalt steht nicht im Gesetz.
* @nicht-modelliert p15/abs1: Nichtöffentlichkeit der Beratungen und Abstimmungen: eine Aussage ohne Parameter, die das Modell nicht prüfen könnte.
* @nicht-modelliert p15/abs2/satz1: Der Vorsitzende leitet Beratung und Abstimmung: Statusaussage ohne Rechenregel.
* @nicht-modelliert p15/abs2/satz4: Verbot, die Abstimmung zu verweigern; das Modell setzt voraus, dass jedes Mitglied abstimmt (Annahme zu `mehrheit`).
* @nicht-modelliert p15/abs8: Verweis auf die Geschäftsordnung (§ 19) für die näheren Regelungen.
* @nicht-modelliert p17/abs1: Pflicht zur Einrichtung des Evidenzbüros ohne Zahl, Frist oder Voraussetzung.
* @nicht-modelliert p17/abs2/satz1: Bestellung eines Mitglieds zum Leiter des Evidenzbüros durch den Präsidenten: Organisationsakt ohne Voraussetzung, die das Modell prüfen könnte.
* @nicht-modelliert p17/abs2/satz2: Berichtspflicht des Leiters über abweichende Erkenntnisse und Beschlüsse ohne Frist.
* @nicht-modelliert p17/abs3: Aufgaben des Evidenzbüros (Registrierung der Erkenntnisse und anderer Entscheidungen) ohne Rechenregel.
* @nicht-modelliert p18/abs1/satz1: Pflicht der Geschäftsstelle, einlangende Dokumente nach dem Stand der Technik zu übertragen: der „Stand der Technik“ ist ein unbestimmter Maßstab ohne prüfbare Eingabe.
* @nicht-modelliert p18/abs1/satz2: Sicherzustellende Übereinstimmung, Unveränderbarkeit und Aufwärtskompatibilität: technische Anforderungen ohne messbare Größe.
* @nicht-modelliert p18/abs1/satz3: Pflicht, den Zeitpunkt der Übertragung unveränderbar zu dokumentieren: Verfahrenspflicht der Geschäftsstelle; das Datum der Übertragung geht als Eingabe in `vernichtungZulaessig` ein.
* @nicht-modelliert p18/abs4/satz1: Pflicht, auf Papier erstellte Erledigungen nach dem Stand der Technik zu übertragen: unbestimmter Maßstab ohne prüfbare Eingabe.
* @nicht-modelliert p18/abs4/satz2: Bestätigung der Übereinstimmung und der Unterfertigung durch die Geschäftsstelle; ihr Eintritt ist die Eingabe `bestaetigt` in `urschriftVernichtbar`.
* @nicht-modelliert p18/abs4/satz4: Fiktion des rechtlichen Zeitpunkts der Erstellung der elektronischen Urschrift (Unterschriftsleistung auf der Papier-Urschrift); das Modell nimmt Daten als Eingaben und rechnet damit nicht.
* @nicht-modelliert p19/t1/satz1: Die Vollversammlung beschließt die Geschäftsordnung selbst: als Aufgabe in `AustrianLawLean.VwGG.Leitung.Aufgabe.geschaeftsordnung` erfasst; der Inhalt der Geschäftsordnung steht nicht im Gesetz.
* @nicht-modelliert p19/t1/satz2: Kundmachung der Geschäftsordnung durch den Bundeskanzler im Bundesgesetzblatt ohne Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 19 VwGG (Verstärkung des Senates, Berichter und Mitberichter, Stimmreihenfolge, Mehrheit, Telekommunikation und Umlaufweg, Vernichtung nichtelektronischer Dokumente) | `verstaerkung_aufwandersatz_unzulaessig`, `mehrheit_grenzen`, `telekommunikation_beispiele`, `lesarten_unterscheiden_sich_am_stichtag`, `folgetag_staerker`

namespace AustrianLawLean.VwGG.Berichter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VwGG.Einrichtung (Mitglied reihung)
open AustrianLawLean.VwGG.Leitung (Senat Aufgabe)

/-! ## Verstärkter Senat (§ 13) -/

/-- Ob und wie der Fünfersenat verstärkt wird. -/
inductive Verstaerkung where
  /-- Der Senat ist durch vier weitere Mitglieder zu verstärken. -/
  | verstaerkt
  /-- Kein Beschluss nach Z 1 oder 2: keine Verstärkung nach Abs 1. -/
  | keinBeschluss
  /-- Für Entscheidungen über den Aufwandersatz ist die Beschlussfassung auf Verstärkung nicht zulässig (Abs 2). -/
  | unzulaessig
  /-- Nur der Fünfersenat wird nach Abs 1 verstärkt: ein anderer Senat nicht. -/
  | nichtFuenfersenat
  deriving DecidableEq, Repr

/-- **§ 13:** Der Fünfersenat ist durch vier weitere Mitglieder zu verstärken (verstärkter Senat), wenn er mit Beschluss ausspricht,
dass die Entscheidung ein Abgehen von der bisherigen Rechtsprechung bedeuten würde (Z 1) oder dass die zu lösende Rechtsfrage in
der bisherigen Rechtsprechung nicht einheitlich beantwortet wird (Z 2). Für Entscheidungen über den Aufwandersatz ist die
Beschlussfassung nicht zulässig (Abs 2): Das schlägt den Beschluss.
@key p13/abs1/satz1
@key p13/abs1/z1
@key p13/abs1/z2
@key p13/abs2 -/
def verstaerkung (s : Senat) (abgehenAusgesprochen uneinheitlichAusgesprochen aufwandersatz : Bool) : Verstaerkung :=
  if s ≠ .fuenfer then .nichtFuenfersenat
  else if aufwandersatz then .unzulaessig
  else if abgehenAusgesprochen || uneinheitlichAusgesprochen then .verstaerkt
  else .keinBeschluss

/-! ## Berichter und Mitberichter (§ 14) -/

/-- **§ 14 Abs 1 Satz 2:** Für die Beratungen der verstärkten Senate ist ein zweites, nötigenfalls ein drittes Mitglied als
Mitberichter zu bestellen: ein bis zwei Mitberichter (`some (1, 2)`). Für die anderen Senate sagt der Satz nichts (`none`).
@key p14/abs1/satz2 -/
def mitberichter : Senat → Option (Nat × Nat)
  | .verstaerkt => some (1, 2)
  | _ => none

/-- Anordnungen und Entscheidungen, die § 14 Abs 2 dem Berichter zuweist, und die anderen. -/
inductive Anordnung where
  /-- Verfahrensleitende Anordnung im Vorverfahren. -/
  | verfahrensleitendVorverfahren
  /-- Verfahrensleitende Anordnung, die nur der Vorbereitung der Entscheidung dient. -/
  | verfahrensleitendVorbereitung
  /-- Anordnung oder Entscheidung betreffend die Zuerkennung der aufschiebenden Wirkung. -/
  | aufschiebendeWirkung
  /-- Anordnung oder Entscheidung betreffend die Verfahrenshilfe (§ 61). -/
  | verfahrenshilfe
  /-- Jede andere Anordnung oder Entscheidung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 14 Abs 2:** Verfahrensleitende Anordnungen im Vorverfahren, zur Vorbereitung der Entscheidung sowie Anordnungen und
Entscheidungen betreffend aufschiebende Wirkung und Verfahrenshilfe trifft der Berichter ohne Senatsbeschluss (`some true`). Für
andere Anordnungen sagt der Absatz nichts (`none`, nicht `some false`).
@key p14/abs2 -/
def berichterOhneSenatsbeschluss : Anordnung → Option Bool
  | .sonstige => none
  | _ => some true

/-- **§ 14 Abs 4:** Dem Berichter (Mitberichter) darf eine Rechtssache nur im Fall seiner Verhinderung oder dann abgenommen
werden, wenn er wegen des Umfangs seiner Aufgaben an deren Erledigung innerhalb einer angemessenen Frist gehindert ist. Ohne
Verhinderung entscheidet die Wertung der Hinderung wegen Überlastung; bei Verhinderung ist die Abnahme zulässig.
@key p14/abs4 -/
def abnahmeZulaessig (verhindert : Bool) (durchUmfangGehindert : Wertung) : Wertung :=
  if verhindert then .ja else durchUmfangGehindert

/-! ## Beratung und Abstimmung (§ 15) -/

/-- Die Rolle bei der Abstimmung (§ 15 Abs 2 Satz 2 und 3). -/
inductive Rolle where
  /-- Der Berichter. -/
  | berichter
  /-- Ein Mitberichter; `n` zählt die Reihenfolge, in der die Mitberichter Bericht erstattet haben (1 zuerst). -/
  | mitberichter (n : Nat)
  /-- Ein anderes Mitglied; es gilt sein Dienstrang (Reihung nach § 4). -/
  | sonstiges (m : Mitglied)
  /-- Der Vorsitzende. -/
  | vorsitzender
  deriving DecidableEq, Repr

/-- Die Stufe der Rolle in der Stimmreihenfolge: Berichter 0, Mitberichter 1, andere Mitglieder 2, Vorsitzender 3. -/
def Rolle.stufe : Rolle → Nat
  | .berichter => 0
  | .mitberichter _ => 1
  | .sonstiges _ => 2
  | .vorsitzender => 3

/-- **§ 15 Abs 2 Satz 2 und 3:** Der Berichter gibt seine Stimme zuerst ab, die Mitberichter unmittelbar danach in der
Reihenfolge, in der sie Bericht erstattet haben, der Vorsitzende zuletzt; außerdem stimmen die dem Dienstrang nach älteren Mitglieder
vor den jüngeren. `stimmtVor a b` heißt: `a` stimmt vor `b` ab.
@key p15/abs2/satz2
@key p15/abs2/satz3 -/
def stimmtVor (a b : Rolle) : Bool :=
  if a.stufe < b.stufe then true
  else if b.stufe < a.stufe then false
  else
    match a, b with
    | .mitberichter i, .mitberichter j => decide (i < j)
    | .sonstiges m, .sonstiges n => decide (reihung m n = .lt)
    | _, _ => false

/-- **§ 15 Abs 3 Satz 1:** Hat ein Antrag im Senat oder in der Vollversammlung mehr als die Hälfte der Stimmen auf sich vereinigt,
so gilt er als beschlossen (soweit das Gesetz nicht anderes vorschreibt). `insgesamt` ist die Zahl der Stimmen.
@key p15/abs3/satz1 -/
def mehrheit (dafuer insgesamt : Nat) : Bool := decide (insgesamt < 2 * dafuer)

/-- Der Durchgang der Abstimmung (§ 15 Abs 3 Satz 2 und 3). -/
inductive Durchgang where
  /-- Die erste Umfrage. -/
  | erste
  /-- Die wiederholte Umfrage (Satz 2). -/
  | wiederholte
  /-- Die neuerliche Abstimmung nach Zerlegung der Anträge (Satz 3). -/
  | neuerliche
  deriving DecidableEq, Repr

/-- Was nach einem Durchgang folgt. -/
inductive Abstimmungsausgang where
  /-- Der Antrag ist beschlossen. -/
  | beschlossen
  /-- Keine Mehrheit: die Umfrage ist zu wiederholen (Satz 2). -/
  | umfrageWiederholen
  /-- Wieder keine Mehrheit: neuerlich abzustimmen, die Anträge sind nötigenfalls in Fragepunkte zu zerlegen (Satz 3). -/
  | neuerlichAbstimmen
  /-- Auch die neuerliche Abstimmung ergibt keine Mehrheit: Das Gesetz sagt nichts weiter. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 15 Abs 3 Satz 2 und 3:** Hat sich für keine Meinung die erforderliche Mehrheit ergeben, ist die Umfrage zu wiederholen; ergibt
sich auch dabei nicht die erforderliche Stimmenanzahl, ist neuerlich abzustimmen. Danach nennt der Text keinen weiteren Schritt.
@key p15/abs3/satz2
@key p15/abs3/satz3 -/
def abstimmungsausgang (d : Durchgang) (dafuer insgesamt : Nat) : Abstimmungsausgang :=
  if mehrheit dafuer insgesamt then .beschlossen
  else
    match d with
    | .erste => .umfrageWiederholen
    | .wiederholte => .neuerlichAbstimmen
    | .neuerliche => .nichtGeregelt

/-- **§ 15 Abs 3 Satz 4:** In der Vollversammlung gibt bei Stimmengleichheit die Stimme des Vorsitzenden den Ausschlag: Der Antrag
ist angenommen, wenn mehr dafür als dagegen stimmen, oder bei Gleichheit, wenn der Vorsitzende dafür stimmt (`dafuer` und
`dagegen` zählen die Stimme des Vorsitzenden mit).
@key p15/abs3/satz4 -/
def vollversammlungAngenommen (dafuer dagegen : Nat) (vorsitzenderDafuer : Bool) : Bool :=
  decide (dagegen < dafuer) || (decide (dafuer = dagegen) && vorsitzenderDafuer)

/-- Das Gremium, das mit Mitteln der Telekommunikation oder im Umlaufweg berät (§ 15 Abs 4 bis 7). -/
inductive Gremium where
  /-- Ein Senat. -/
  | senat (s : Senat)
  /-- Die Vollversammlung in einer Angelegenheit mit ihrer Mitgliederzahl. -/
  | vollversammlung (a : Aufgabe) (mitglieder : Nat)
  deriving DecidableEq, Repr

/-- **§ 15 Abs 4 bis 7, Telekommunikation:** Ob der Vorsitzende verfügen kann, dass Beratung und Abstimmung mit Mitteln der
Telekommunikation durchgeführt werden. Strafsenat und Dreiersenat: nach Maßgabe der technischen Möglichkeiten (Abs 4). Fünfersenat:
außergewöhnliche Verhältnisse, technische Möglichkeit und weniger als drei widersprechende Mitglieder (Abs 5); verstärkter Senat: wie
dort, weniger als fünf (Abs 6); Vollversammlung in den Angelegenheiten des § 10 Abs 2 Z 1 bis 4: außergewöhnliche Verhältnisse,
technische Möglichkeit, und nicht wenigstens ein Drittel der Mitglieder widerspricht (Abs 7). Das Disziplinargericht regelt Abs 7
nicht: `offen`.
@key p15/abs4
@key p15/abs5
@key p15/abs6
@key p15/abs7 -/
def telekommunikation (g : Gremium) (aussergewoehnlich technischMoeglich : Wertung) (widersprechende : Nat) : Wertung :=
  match g with
  | .senat .strafsenat => technischMoeglich
  | .senat .dreier => technischMoeglich
  | .senat .fuenfer =>
    Wertung.und aussergewoehnlich (Wertung.und technischMoeglich (Wertung.ofBool (decide (widersprechende < 3))))
  | .senat .verstaerkt =>
    Wertung.und aussergewoehnlich (Wertung.und technischMoeglich (Wertung.ofBool (decide (widersprechende < 5))))
  | .vollversammlung a mitglieder =>
    if a.inZ1bis4 then
      Wertung.und aussergewoehnlich
        (Wertung.und technischMoeglich (Wertung.ofBool (decide (3 * widersprechende < mitglieder))))
    else .offen

/-- **§ 15 Abs 4 bis 7, Umlaufweg:** Ob der Vorsitzende verfügen kann, dass die Beratung und Abstimmung durch Einholung der
Zustimmung im Umlaufweg ersetzt wird. Strafsenat und Dreiersenat: wenn keines der Mitglieder widerspricht (Abs 4); Fünfersenat und
verstärkter Senat: dazu außergewöhnliche Verhältnisse (Abs 5, 6); Vollversammlung: außergewöhnliche Verhältnisse und nicht
wenigstens ein Drittel der Mitglieder widerspricht (Abs 7; Lesart siehe „Annahmen“); Disziplinargericht: `offen`.
@key p15/abs4
@key p15/abs5
@key p15/abs6
@key p15/abs7 -/
def umlauf (g : Gremium) (aussergewoehnlich : Wertung) (widersprechende : Nat) : Wertung :=
  match g with
  | .senat .strafsenat => Wertung.ofBool (decide (widersprechende = 0))
  | .senat .dreier => Wertung.ofBool (decide (widersprechende = 0))
  | .senat .fuenfer => Wertung.und aussergewoehnlich (Wertung.ofBool (decide (widersprechende = 0)))
  | .senat .verstaerkt => Wertung.und aussergewoehnlich (Wertung.ofBool (decide (widersprechende = 0)))
  | .vollversammlung a mitglieder =>
    if a.inZ1bis4 then
      Wertung.und aussergewoehnlich (Wertung.ofBool (decide (3 * widersprechende < mitglieder)))
    else .offen

/-! ## Übertragung in elektronische Dokumente (§ 18) -/

/-- Die zwei Lesarten der Frist „sechs Monate nach der Übertragung“ (§ 18 Abs 3). -/
inductive Lesart where
  /-- Ab dem gleichnamigen Tag sechs Monate nach der Übertragung (mit Klemmregel). -/
  | gleichnamigerTag
  /-- Erst ab dem Tag nach dem gleichnamigen Tag (nach Ablauf der sechs Monate). -/
  | folgetag
  deriving DecidableEq, Repr

/-- **§ 18 Abs 2:** Ist die Übertragung in ein elektronisches Dokument nicht möglich oder untunlich oder wurden Beilagen auf Papier
in Urschrift oder im Original vorgelegt, sind die nichtelektronischen Dokumente gesondert aufzubewahren. Ist die Übertragung
möglich und sind keine Urschrift oder kein Original vorgelegt, entscheidet die Wertung, ob sie untunlich ist.
@key p18/abs2 -/
def gesondertAufzubewahren (uebertragungMoeglich : Bool) (untunlich : Wertung) (urschriftOderOriginal : Bool) : Wertung :=
  if urschriftOderOriginal || !uebertragungMoeglich then .ja else untunlich

/-- **§ 18 Abs 3:** Nichtelektronische Dokumente können, sofern sie nicht gemäß Abs 2 gesondert aufzubewahren oder gemäß § 30c Abs 2
zurückzustellen sind, sechs Monate nach der Übertragung in ein elektronisches Dokument vernichtet werden. `heute` ist der Tag der
Vernichtung; je nach Lesart zählt der gleichnamige Tag (A) oder erst der Tag danach (B).
@key p18/abs3 -/
def vernichtungZulaessig (l : Lesart) (uebertragung heute : Datum) (gesondert : Wertung) (zurueckzustellen : Bool) : Wertung :=
  let frist := uebertragung.plusMonate 6
  let abgelaufen :=
    match l with
    | .gleichnamigerTag => Datum.le frist heute
    | .folgetag => Datum.lt frist heute
  Wertung.und (Wertung.ofBool abgelaufen) (Wertung.und (Wertung.nicht gesondert) (Wertung.ofBool (!zurueckzustellen)))

/-- **§ 18 Abs 4 Satz 1 bis 3:** Werden Akten elektronisch geführt, sind auf Papier erstellte Erledigungen in ein elektronisches
Dokument zu übertragen; die Geschäftsstelle bestätigt die Übereinstimmung mit der Urschrift und die Unterfertigung; danach kann die
Urschrift vernichtet werden.
@key p18/abs4/satz3 -/
def urschriftVernichtbar (uebertragen bestaetigt : Bool) : Bool := uebertragen && bestaetigt

/-! ## Beispiele und Sätze -/

/-- Verstärkung: Alle vier Ausgänge; Aufwandersatz schlägt den Beschluss. -/
theorem verstaerkung_beispiele :
    verstaerkung .fuenfer true false false = .verstaerkt ∧ verstaerkung .fuenfer false true false = .verstaerkt ∧
    verstaerkung .fuenfer false false false = .keinBeschluss ∧ verstaerkung .fuenfer true true true = .unzulaessig ∧
    verstaerkung .dreier true false false = .nichtFuenfersenat ∧ verstaerkung .strafsenat true true false = .nichtFuenfersenat ∧
    verstaerkung .verstaerkt true false false = .nichtFuenfersenat := by
  decide

/-- Über den Aufwandersatz wird nie verstärkt, was immer der Senat ausspricht. -/
theorem verstaerkung_aufwandersatz_unzulaessig (a b : Bool) :
    verstaerkung .fuenfer a b true = .unzulaessig := by
  simp [verstaerkung]

/-- Mitberichter: nur für den verstärkten Senat (ein bis zwei), sonst nichts bestimmt. -/
theorem mitberichter_beispiele :
    mitberichter .verstaerkt = some (1, 2) ∧ mitberichter .fuenfer = none ∧ mitberichter .dreier = none ∧
    mitberichter .strafsenat = none := by
  decide

/-- Berichter ohne Senatsbeschluss: die vier genannten Gruppen ja, andere unbestimmt. -/
theorem berichter_anordnungen :
    berichterOhneSenatsbeschluss .verfahrensleitendVorverfahren = some true ∧
    berichterOhneSenatsbeschluss .verfahrensleitendVorbereitung = some true ∧
    berichterOhneSenatsbeschluss .aufschiebendeWirkung = some true ∧ berichterOhneSenatsbeschluss .verfahrenshilfe = some true ∧
    berichterOhneSenatsbeschluss .sonstige = none := by
  decide

/-- Abnahme: bei Verhinderung zulässig, sonst nach der Wertung (alle Ausgänge). -/
theorem abnahme_beispiele :
    abnahmeZulaessig true .nein = .ja ∧ abnahmeZulaessig true .offen = .ja ∧ abnahmeZulaessig false .ja = .ja ∧
    abnahmeZulaessig false .nein = .nein ∧ abnahmeZulaessig false .offen = .offen := by
  decide

/-- Stimmreihenfolge: Berichter vor Mitberichter vor anderen Mitgliedern vor dem Vorsitzenden; unter den Mitberichtern entscheidet
die Reihenfolge ihres Berichts, unter den anderen der Dienstrang (der ältere zuerst); niemand stimmt vor sich selbst. -/
theorem stimmreihenfolge_beispiele :
    let a : Mitglied := ⟨.rat, ⟨2015, 1, 1⟩, ⟨2015, 1, 1⟩, ⟨1970, 1, 1⟩⟩
    let b : Mitglied := ⟨.rat, ⟨2016, 1, 1⟩, ⟨2016, 1, 1⟩, ⟨1960, 1, 1⟩⟩
    stimmtVor .berichter (.mitberichter 1) = true ∧ stimmtVor (.mitberichter 2) .berichter = false ∧
    stimmtVor (.mitberichter 1) (.mitberichter 2) = true ∧ stimmtVor (.mitberichter 2) (.mitberichter 1) = false ∧
    stimmtVor (.mitberichter 2) (.sonstiges a) = true ∧ stimmtVor (.sonstiges a) (.sonstiges b) = true ∧
    stimmtVor (.sonstiges b) (.sonstiges a) = false ∧ stimmtVor (.sonstiges a) .vorsitzender = true ∧
    stimmtVor .vorsitzender (.sonstiges a) = false ∧ stimmtVor .berichter .berichter = false ∧
    stimmtVor .vorsitzender .vorsitzender = false ∧ stimmtVor (.mitberichter 1) (.mitberichter 1) = false ∧
    stimmtVor (.sonstiges a) (.sonstiges a) = false ∧ Rolle.berichter.stufe = 0 ∧ (Rolle.mitberichter 1).stufe = 1 ∧
    (Rolle.sonstiges a).stufe = 2 ∧ Rolle.vorsitzender.stufe = 3 := by
  decide

/-- Der Vorsitzende stimmt nach jedem anderen Rollenträger. -/
theorem vorsitzender_zuletzt (r : Rolle) (h : r ≠ .vorsitzender) : stimmtVor r .vorsitzender = true := by
  cases r <;> first | exact absurd rfl h | rfl

/-- Der Berichter stimmt vor jedem anderen Rollenträger. -/
theorem berichter_zuerst (r : Rolle) (h : r ≠ .berichter) : stimmtVor .berichter r = true := by
  cases r <;> first | exact absurd rfl h | rfl

/-- Mehrheit: mehr als die Hälfte. Bei vier Stimmen genügen zwei nicht, drei sind nötig; bei fünf Stimmen drei; keine Stimme ist
keine Mehrheit. -/
theorem mehrheit_grenzen :
    mehrheit 2 4 = false ∧ mehrheit 3 4 = true ∧ mehrheit 2 5 = false ∧ mehrheit 3 5 = true ∧ mehrheit 0 0 = false := by
  decide

/-- Alle Ausgänge der Abstimmung. -/
theorem abstimmungsausgang_beispiele :
    abstimmungsausgang .erste 3 5 = .beschlossen ∧ abstimmungsausgang .erste 2 5 = .umfrageWiederholen ∧
    abstimmungsausgang .wiederholte 2 5 = .neuerlichAbstimmen ∧ abstimmungsausgang .neuerliche 2 5 = .nichtGeregelt ∧
    abstimmungsausgang .neuerliche 3 5 = .beschlossen := by
  decide

/-- Mit Mehrheit ist der Antrag in jedem Durchgang beschlossen. -/
theorem mehrheit_beschlossen (d : Durchgang) (a n : Nat) (h : mehrheit a n = true) : abstimmungsausgang d a n = .beschlossen := by
  simp [abstimmungsausgang, h]

/-- Stimmengleichheit in der Vollversammlung: die Stimme des Vorsitzenden entscheidet; ohne Gleichheit zählt die Mehrheit. -/
theorem vollversammlung_gleichheit :
    vollversammlungAngenommen 5 5 true = true ∧ vollversammlungAngenommen 5 5 false = false ∧
    vollversammlungAngenommen 6 5 false = true ∧ vollversammlungAngenommen 5 6 true = false := by
  decide

/-- Telekommunikation: alle Gremien und beide Seiten der Schwellen (Fünfersenat zwei Widersprechende ja, drei nein; verstärkter
Senat vier ja, fünf nein; Vollversammlung mit neun Mitgliedern zwei ja, drei nein); Strafsenat und Dreiersenat ohne Schwelle; das
Disziplinargericht offen; außergewöhnliche Verhältnisse offen macht auch offen. -/
theorem telekommunikation_beispiele :
    telekommunikation (.senat .strafsenat) .nein .ja 7 = .ja ∧ telekommunikation (.senat .dreier) .nein .nein 0 = .nein ∧
    telekommunikation (.senat .fuenfer) .ja .ja 2 = .ja ∧ telekommunikation (.senat .fuenfer) .ja .ja 3 = .nein ∧
    telekommunikation (.senat .fuenfer) .nein .ja 0 = .nein ∧ telekommunikation (.senat .fuenfer) .offen .ja 0 = .offen ∧
    telekommunikation (.senat .verstaerkt) .ja .ja 4 = .ja ∧ telekommunikation (.senat .verstaerkt) .ja .ja 5 = .nein ∧
    telekommunikation (.vollversammlung .geschaeftsverteilung 9) .ja .ja 2 = .ja ∧
    telekommunikation (.vollversammlung .geschaeftsverteilung 9) .ja .ja 3 = .nein ∧
    telekommunikation (.vollversammlung .geschaeftsverteilung 10) .ja .ja 3 = .ja ∧
    telekommunikation (.vollversammlung .geschaeftsverteilung 10) .ja .ja 4 = .nein ∧
    telekommunikation (.vollversammlung .disziplinargericht 9) .ja .ja 0 = .offen := by
  decide

/-- Umlauf: in den Senaten darf niemand widersprechen; Fünfersenat und verstärkter Senat brauchen außergewöhnliche Verhältnisse;
die Vollversammlung nicht ein Drittel Widersprechender (neun Mitglieder: zwei ja, drei nein); das Disziplinargericht offen. -/
theorem umlauf_beispiele :
    umlauf (.senat .strafsenat) .nein 0 = .ja ∧ umlauf (.senat .dreier) .nein 1 = .nein ∧
    umlauf (.senat .fuenfer) .ja 0 = .ja ∧ umlauf (.senat .fuenfer) .ja 1 = .nein ∧ umlauf (.senat .fuenfer) .nein 0 = .nein ∧
    umlauf (.senat .verstaerkt) .offen 0 = .offen ∧ umlauf (.senat .verstaerkt) .ja 1 = .nein ∧
    umlauf (.vollversammlung .dreiervorschlag 9) .ja 2 = .ja ∧ umlauf (.vollversammlung .dreiervorschlag 9) .ja 3 = .nein ∧
    umlauf (.vollversammlung .dreiervorschlag 10) .ja 3 = .ja ∧ umlauf (.vollversammlung .dreiervorschlag 10) .ja 4 = .nein ∧
    umlauf (.vollversammlung .disziplinargericht 9) .ja 0 = .offen := by
  decide

/-- Gesondert aufzubewahren: Original oder nicht mögliche Übertragung ja, sonst die Wertung. -/
theorem gesondert_beispiele :
    gesondertAufzubewahren true .nein true = .ja ∧ gesondertAufzubewahren false .nein false = .ja ∧
    gesondertAufzubewahren true .nein false = .nein ∧ gesondertAufzubewahren true .ja false = .ja ∧
    gesondertAufzubewahren true .offen false = .offen := by
  decide

/-- Vernichtung nach sechs Monaten (Übertragung am 15. 3. 2026): Am 15. 9. 2026 ist sie nach Lesart A möglich, nach Lesart B erst
am 16. 9.; einen Tag vorher nach keiner; gesondert aufzubewahrende oder zurückzustellende Dokumente nie; ist die gesonderte
Aufbewahrung offen, ist es auch die Vernichtung. -/
theorem vernichtung_beispiele :
    vernichtungZulaessig .gleichnamigerTag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .nein false = .ja ∧
    vernichtungZulaessig .folgetag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .nein false = .nein ∧
    vernichtungZulaessig .folgetag ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ .nein false = .ja ∧
    vernichtungZulaessig .gleichnamigerTag ⟨2026, 3, 15⟩ ⟨2026, 9, 14⟩ .nein false = .nein ∧
    vernichtungZulaessig .gleichnamigerTag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .ja false = .nein ∧
    vernichtungZulaessig .gleichnamigerTag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .nein true = .nein ∧
    vernichtungZulaessig .gleichnamigerTag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .offen false = .offen := by
  decide +kernel

/-- Die Lesarten gehen genau am Stichtag auseinander (Übertragung 15. 3. 2026). -/
theorem lesarten_unterscheiden_sich_am_stichtag :
    vernichtungZulaessig .gleichnamigerTag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .nein false ≠
      vernichtungZulaessig .folgetag ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ .nein false := by
  decide +kernel

/-- Lesart B ist nie früher als Lesart A: Was nach Lesart B zulässig ist, ist es auch nach Lesart A. -/
theorem folgetag_staerker (u h : Datum) (g : Wertung) (z : Bool)
    (hb : vernichtungZulaessig .folgetag u h g z = .ja) : vernichtungZulaessig .gleichnamigerTag u h g z = .ja := by
  simp only [vernichtungZulaessig] at *
  have hlt : Datum.lt (u.plusMonate 6) h = true ∨ Datum.lt (u.plusMonate 6) h = false := by
    cases Datum.lt (u.plusMonate 6) h <;> simp
  rcases hlt with h1 | h1
  · have hle : Datum.le (u.plusMonate 6) h = true := by
      unfold Datum.lt at h1
      unfold Datum.le
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at *
      rcases h1 with h1 | ⟨h1, h2 | ⟨h2, h3⟩⟩
      · exact Or.inl h1
      · exact Or.inr ⟨h1, Or.inl h2⟩
      · exact Or.inr ⟨h1, Or.inr ⟨h2, Nat.le_of_lt h3⟩⟩
    rw [hle]
    rw [h1] at hb
    exact hb
  · rw [h1] at hb
    cases g <;> cases z <;> simp [Wertung.und, Wertung.ofBool, Wertung.nicht] at hb

/-- Urschrift: nur nach Übertragung und Bestätigung vernichtbar. -/
theorem urschrift_beispiele :
    urschriftVernichtbar true true = true ∧ urschriftVernichtbar true false = false ∧ urschriftVernichtbar false true = false := by
  decide

end AustrianLawLean.VwGG.Berichter
