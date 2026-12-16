import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Arbeitslosengeld: Leistungen, Anspruch, Verfügbarkeit und Arbeitsfähigkeit (Art. 2 §§ 6 bis 8 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 6 (`NOR40224996`), Art. 2 § 7 (`NOR40223006`), Art. 2 § 8 (`NOR40259125`).

Dieses Modul bildet den Anfang des Art. II des AlVG ab: den Katalog der Leistungen und Versicherungen (§ 6), die Anspruchsvoraussetzungen des Arbeitslosengeldes samt Verfügbarkeit für die Arbeitsvermittlung (§ 7) und die Arbeitsfähigkeit (§ 8). Arbeitswilligkeit und Zumutbarkeit (§ 9) stehen in `AlVG.Zumutbarkeit`, die Arbeitslosigkeit (§ 12) in `AlVG.Arbeitslosigkeit`; hier sind sie Eingaben des Typs `Wertung`. Die Anwartschaft (§ 14) und die Bezugsdauer (§ 18) berechnet `AlVG.Arbeitslosengeld`. Die Merkmale „invalid“ und „berufsunfähig“ sind Rechtsbegriffe des ASVG und kommen als Wertung herein.

Zitate:
* **Art. 2 § 6 AlVG:**
  * § 6 Abs 1 Satz 1: „Als Geldleistungen aus der Arbeitslosenversicherung werden gewährt:“
  * § 6 Abs 1 Z 1: „Arbeitslosengeld;“
  * § 6 Abs 1 Z 2: „Notstandshilfe;“
  * § 6 Abs 1 Z 3: „Bevorschussung von Leistungen aus der Pensionsversicherung;“
  * § 6 Abs 1 Z 4: „Weiterbildungsgeld;“
  * § 6 Abs 1 Z 5: „Bildungsteilzeitgeld;“
  * § 6 Abs 1 Z 6: „Altersteilzeitgeld;“
  * § 6 Abs 1 Z 6a: „Teilpension – erweiterte Altersteilzeit;“
  * § 6 Abs 1 Z 7: „Übergangsgeld nach Altersteilzeit;“
  * § 6 Abs 1 Z 8: „Übergangsgeld;“
  * § 6 Abs 1 Z 9: „Umschulungsgeld;“
  * § 6 Abs 1 Z 10: „Einmalzahlung.“
  * § 6 Abs 2 Satz 1: „Als Versicherungen aus der Arbeitslosenversicherung werden gewährt:“
  * § 6 Abs 2 Z 1: „Krankenversicherung für Bezieher der Leistungen nach Abs. 1 Z 1 bis 5 sowie 7 bis 9;“
  * § 6 Abs 2 Z 2: „Unfallversicherung für Bezieher der Leistungen nach Abs. 1 Z 1, 2, 4, 5 und 9 nach Maßgabe des § 40a;“
  * § 6 Abs 2 Z 3 Satz 1: „Pensionsversicherung für Bezieher der Leistungen nach Abs. 1 Z 1, 2, 4, 5 und 7 bis 9.“
  * § 6 Abs 2 Z 3 Satz 2: „…“
  * § 6 Abs 3: „Als Versicherungen aus Mitteln der Arbeitslosenversicherung werden Krankenversicherung, Unfallversicherung und Pensionsversicherung für Bezieher einer Beihilfe zur Deckung des Lebensunterhaltes nach dem Arbeitsmarktservicegesetz (AMSG), BGBl. Nr. 313/1994, gewährt.“
  * § 6 Abs 4: „Als Versicherungen aus Mitteln des Bundes werden Krankenversicherung und Pensionsversicherung für Dienstnehmer und Arbeitslose bei Sterbebegleitung, bei Begleitung von schwerst erkrankten Kindern und bei Pflegekarenz nach Maßgabe der §§ 29 bis 32 gewährt.“
* **Art. 2 § 7 AlVG:**
  * § 7 Abs 1 Satz 1: „Anspruch auf Arbeitslosengeld hat, wer“
  * § 7 Abs 1 Z 1: „der Arbeitsvermittlung zur Verfügung steht,“
  * § 7 Abs 1 Z 2: „die Anwartschaft erfüllt und“
  * § 7 Abs 1 Z 3: „die Bezugsdauer noch nicht erschöpft hat.“
  * § 7 Abs 2: „Der Arbeitsvermittlung steht zur Verfügung, wer eine Beschäftigung aufnehmen kann und darf (Abs. 3) und arbeitsfähig (§ 8), arbeitswillig (§ 9) und arbeitslos (§ 12) ist.“
  * § 7 Abs 3 Satz 1: „Eine Beschäftigung aufnehmen kann und darf eine Person,“
  * § 7 Abs 3 Z 1: „die sich zur Aufnahme und Ausübung einer auf dem Arbeitsmarkt üblicherweise angebotenen, den gesetzlichen und kollektivvertraglichen Vorschriften entsprechenden zumutbaren versicherungspflichtigen Beschäftigung bereithält,“
  * § 7 Abs 3 Z 2 Satz 1: „die sich berechtigt im Bundesgebiet aufhält, um eine unselbständige Beschäftigung aufzunehmen und auszuüben sowie, wenn ihr eine unselbständige Beschäftigung nur nach Erteilung einer Beschäftigungsbewilligung gestattet ist, keine dieser gemäß § 4 Abs. 1 Z 3 des Ausländerbeschäftigungsgesetzes, BGBl. Nr. 218/1975, entgegenstehenden wichtigen Gründe wie insbesondere wiederholte Verstöße infolge Ausübung einer Beschäftigung ohne Beschäftigungsbewilligung während der letzten zwölf Monate vorliegen.“
  * § 7 Abs 3 Z 2 Satz 2: „…“
  * § 7 Abs 4: „Von der Voraussetzung der Arbeitsfähigkeit ist für eine Bezugsdauer von längstens 78 Wochen abzusehen, wenn Arbeitslose berufliche Maßnahmen der Rehabilitation beendet haben und die Anwartschaft danach ohne Berücksichtigung von Zeiten, die vor Ende dieser Maßnahmen liegen, erfüllen sowie weder eine Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder der Erwerbsunfähigkeit beziehen noch die Anspruchsvoraussetzungen für eine derartige Leistung erfüllen.“
  * § 7 Abs 5 Satz 1: „Die Voraussetzungen des Abs. 3 Z 1 liegen“
  * § 7 Abs 5 Z 1: „während der Teilnahme am Freiwilligen Sozialjahr, am Freiwilligen Umweltschutzjahr, am Gedenkdienst und am Friedens- und Sozialdienst im Ausland nach dem Freiwilligengesetz nicht vor;“
  * § 7 Abs 5 Z 2: „während des Bezuges von Kinderbetreuungsgeld nur dann vor, wenn das Kind von einer anderen geeigneten Person oder in einer geeigneten Einrichtung betreut wird;“
  * § 7 Abs 5 Z 3: „während einer Absonderung gemäß § 7 oder § 17 des Epidemiegesetzes 1950, BGBl. Nr. 186/1950, vor.“
  * § 7 Abs 6: „Personen, die gemäß § 5 AuslBG befristet beschäftigt sind, halten sich nach Beendigung ihrer Beschäftigung nicht berechtigt im Bundesgebiet auf, um eine unselbständige Beschäftigung aufzunehmen und auszuüben.“
  * § 7 Abs 7 Satz 1: „Als auf dem Arbeitsmarkt üblicherweise angebotene, den gesetzlichen und kollektivvertraglichen Voraussetzungen entsprechende Beschäftigung gilt ein Arbeitsverhältnis mit einer wöchentlichen Normalarbeitszeit von mindestens 20 Stunden.“
  * § 7 Abs 7 Satz 2: „Personen mit Betreuungsverpflichtungen für Kinder bis zum vollendeten zehnten Lebensjahr oder behinderte Kinder, für die nachweislich keine längere Betreuungsmöglichkeit besteht, erfüllen die Voraussetzung des Abs. 3 Z 1 auch dann, wenn sie sich für ein Arbeitsverhältnis mit einer wöchentlichen Normalarbeitszeit von mindestens 16 Stunden bereithalten.“
  * § 7 Abs 8 Satz 1: „Eine Person, die eine die Gesamtdauer von drei Monaten nicht überschreitende Ausbildung gemäß § 12 Abs. 4 macht oder an Maßnahmen der Nach- und Umschulung sowie zur Wiedereingliederung in den Arbeitsmarkt im Auftrag des Arbeitsmarktservice gemäß § 12 Abs. 5 teilnimmt, erfüllt die Voraussetzung des Abs. 3 Z 1 auch dann, wenn sie sich auf Grund der Ausbildung nur in einem geringeren als dem im Abs. 7 festgelegten zeitlichen Ausmaß für ein Arbeitsverhältnis bereithält.“
  * § 7 Abs 8 Satz 2: „Die übrigen Voraussetzungen, insbesondere auch die Arbeitswilligkeit, müssen jedenfalls gegeben sein.“
* **Art. 2 § 8 AlVG:**
  * § 8 Abs 1 Satz 1: „Arbeitsfähig ist, wer nicht invalid und nicht berufsunfähig im Sinne des ASVG ist.“
  * § 8 Abs 1 Satz 2: „Arbeitsfähig ist jedenfalls nicht, wer eine Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder der Erwerbsunfähigkeit bezieht.“
  * § 8 Abs 1 Satz 3: „Arbeitsfähig ist weiters nicht, wer die Anspruchsvoraussetzungen für eine derartige Leistung erfüllt.“
  * § 8 Abs 2 Satz 1: „Arbeitslose sind, wenn sich Zweifel über ihre Arbeitsfähigkeit ergeben oder zu klären ist, ob bestimmte Tätigkeiten ihre Gesundheit gefährden können, verpflichtet, sich ärztlich untersuchen zu lassen.“
  * § 8 Abs 2 Satz 2: „Die Untersuchung der Arbeitsfähigkeit hat an einer vom Kompetenzzentrum Begutachtung der Pensionsversicherungsanstalt festgelegten Stelle stattzufinden.“
  * § 8 Abs 2 Satz 3: „Die Untersuchung, ob bestimmte Tätigkeiten die Gesundheit einer bestimmten Person gefährden können, hat durch einen geeigneten Arzt oder eine geeignete ärztliche Einrichtung zu erfolgen.“
  * § 8 Abs 2 Satz 4: „Wenn eine ärztliche Untersuchung nicht bereits eingeleitet ist, hat die regionale Geschäftsstelle bei Zweifeln über die Arbeitsfähigkeit oder über die Gesundheitsgefährdung eine entsprechende Untersuchung anzuordnen.“
  * § 8 Abs 2 Satz 5: „Wer sich weigert, einer derartigen Anordnung Folge zu leisten, erhält für die Dauer der Weigerung kein Arbeitslosengeld.“
  * § 8 Abs 3: „Das Arbeitsmarktservice hat Bescheide der Pensionsversicherungsträger und Gutachten des Kompetenzzentrums Begutachtung der Pensionsversicherungsanstalt zur Beurteilung der Arbeitsfähigkeit anzuerkennen und seiner weiteren Tätigkeit zu Grunde zu legen.“
  * § 8 Abs 4 Satz 1: „Auf Personen, die der Verpflichtung zur ärztlichen Untersuchung gemäß Abs. 2 Folge leisten, sind § 7 Abs. 3 Z 1, Abs. 5, Abs. 7 und Abs. 8, § 9 und § 10 sowie Abs. 1 bis zum Vorliegen des Gutachtens zur Beurteilung der Arbeitsfähigkeit, längstens jedoch außer bei Vorliegen besonderer Gründe für drei Monate, nicht anzuwenden.“
  * § 8 Abs 4 Satz 2: „Wenn auf Grund des Gutachtens anzunehmen ist, dass Arbeitsfähigkeit nicht vorliegt, so verlängert sich dieser Zeitraum bis zur bescheidmäßigen Feststellung des Pensionsversicherungsträgers, ob berufliche Maßnahmen der Rehabilitation zweckmäßig und zumutbar sind.“
  * § 8 Abs 5: „Die Möglichkeit der Anordnung einer Untersuchung und die Verpflichtung zur Untersuchung der Arbeitsfähigkeit nach Abs. 2 bestehen bis zur Vollendung des 25. Lebensjahres nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §6“, „AlVG §7“, „AlVG §8“ (der Vorschlag des Vorbereitungswerkzeugs, „AlVG Art6“ usw., fand nichts und wurde ersetzt): § 6 und § 7 (je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet), § 8 (2 Treffer). Nicht abgefragt: VwGH und VfGH.
* **RS0115875** (`ECLI:AT:OGH0002:2001:RS0115875`, 10ObS291/01v; 10ObS166/09y; 10ObS129/12m; 10ObS23/23i; 2024-01-16), zu § 8: »Während der Dauer des Arbeitslosengeldbezuges ist der Eintritt der Arbeitsunfähigkeit nach den Verweisungsbestimmungen des pensionsrechtlichen Invaliditätsbegriffs beziehungsweise Berufsunfähigkeitsbegriffs zu bestimmen. Dabei dürfen die Zumutbarkeitskriterien des § 9 Abs 2 AlVG nicht ausser Acht gelassen werden.« Der Rechtssatz verweist für die Arbeitsfähigkeit während des Bezugs auf die Verweisungsbestimmungen des pensionsrechtlichen Begriffs und auf § 9 Abs 2 (Zumutbarkeit); im Modell kommt die Wertung als Eingabe `invalidOderBerufsunfaehig` herein, die Zumutbarkeit steht in `AlVG.Zumutbarkeit`.
* **RS0125422** (`ECLI:AT:OGH0002:2009:RS0125422`, 10ObS138/09f; 10ObS157/10a; 10ObS104/11h; 10ObS196/21b; 2022-02-22), zu § 8 Abs 3: »§ 8 Abs 3 AlVG wendet sich nur an das AMS und die SozVTr; die im Rahmen der sukzessiven Kompetenz ebenfalls mit der Beurteilung der Arbeitsfähigkeit befassten Arbeits- und Sozialgerichte werden von dieser Bestimmung nicht erfasst.« Die Anerkennungspflicht des Abs 3 trifft also nicht die Gerichte; sie ist Organisationsrecht und nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 6 Abs 2 Z 1: „Abs. 1 Z 1 bis 5 sowie 7 bis 9“. Die Teilpension (Abs 1 Z 6a) liegt zwischen Z 6 und Z 7 und wird von keinem der beiden Bereiche erfasst; das Modell folgt dem Wortlaut (keine Krankenversicherung nach Abs 2 für Z 6a, `Anspruchsvoraussetzungen.versicherungen_tabelle`). Ob die Teilpension anderswo versichert ist, regelt das Modul nicht.
* § 7 Abs 5 Z 2: „nur dann“: Das Modell liest es als notwendige Bedingung (ohne anderweitige Betreuung fehlt das Bereithalten; mit ihr gilt die allgemeine Regel), nicht als hinreichende (`Anspruchsvoraussetzungen.bereithalten_sonderfaelle`).
* § 8 Abs 5: „bis zur Vollendung des 25. Lebensjahres“: Das Modell lässt die Pflicht mit dem vollendeten 25. Lebensjahr beginnen (`Anspruchsvoraussetzungen.untersuchungspflicht_alter`); ob am Geburtstag selbst schon, hängt von der Zählung des Lebensalters ab.
* § 8 Abs 4: „längstens jedoch außer bei Vorliegen besonderer Gründe für drei Monate“: Das Modell versteht die drei Monate als Beginnfrist: der Tag des Untersuchungsbeginns zählt mit, der letzte Tag ist der Tag vor dem Tag gleicher Zahl drei Monate danach (wie bei den Dauern in `AlVG.Ruhen` und `AlVG.Altersteilzeitgeld`). Das unterscheidet sie von den Ereignisfristen in `AlVG.Versicherungspflicht` und `AlVG.Rueckforderung`, bei denen der Tag des Ereignisses nicht mitzählt und der Tag gleicher Zahl noch dazugehört. Die Einordnung ist eine Annahme; die Gegenlesart (der Tag gleicher Zahl gehört noch dazu) ist ebenso vertretbar (`Anspruchsvoraussetzungen.aussetzung_beispiele`).

## Befunde

* **Bereithalten in Wochenstunden (`Anspruchsvoraussetzungen.bereithalten_stunden`):** 20 Stunden genügen, 19 nicht; mit Betreuungsverpflichtung 16, nicht 15; bei kurzer Ausbildung oder Maßnahme des Arbeitsmarktservice auch weniger.
* **Die Sonderfälle des Abs 5 (`Anspruchsvoraussetzungen.bereithalten_sonderfaelle`):** Freiwilliges Sozialjahr nie, Kinderbetreuungsgeld nur mit anderweitiger Betreuung, Absonderung nach dem Epidemiegesetz immer.
* **Feststehend schlägt offen (`Anspruchsvoraussetzungen.verfuegbar_beispiele`, `Anspruchsvoraussetzungen.arbeitsfaehig_beispiele`, `Anspruchsvoraussetzungen.anspruch_beispiele`).**
* **Rehabilitation: 78 Wochen (`Anspruchsvoraussetzungen.reha_78_wochen`).**
* **Die Leistungen und ihre Versicherungen (`Anspruchsvoraussetzungen.versicherungen_tabelle`, `Anspruchsvoraussetzungen.unfall_oder_pension_gibt_krankenversicherung`, `Anspruchsvoraussetzungen.versicherungen_abs3_abs4`).**
* **Untersuchung (`Anspruchsvoraussetzungen.untersuchungspflicht_alter`, `Anspruchsvoraussetzungen.aussetzung_beispiele`, `Anspruchsvoraussetzungen.weigerung_beispiele`).**

**Annahmen:** (1) Die Zumutbarkeit, die Arbeitswilligkeit und die Arbeitslosigkeit kommen als `Wertung` (oder, beim Bereithalten, als Tatsache) herein. (2) Die Zahl „bezogene Wochen“ in Abs 4 zählt die schon bezogenen Wochen derselben Bezugsdauer. (3) Alter in vollendeten Lebensjahren. (4) Die Teilpension (Z 6a) ist in der Ziffernfolge zwischen Z 6 und Z 7 eingeordnet (die Tabelle des Abs 2 ist je Leistung ausgeschrieben, `Anspruchsvoraussetzungen.tabelle_vollstaendig`).

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 141 Mutanten, 113 gültig, 111 getötet, 2 überlebt, 28 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Die Tabelle der Versicherungen je Leistung ist ausgeschrieben und vollständig geprüft (tabelle_vollstaendig). Überlebende (2), beide gleichwertig: vertauschte Argumente von Kleene-Konjunktionen in verfuegbar und anspruch. Die Kleene-Verknüpfungen der Wertungen sind nach ihrer Tabelle (Grundlagen/Wertung.lean) in beiden Argumenten vertauschbar. Nicht mutiert: das Muster musterBereit (Beispieldaten).

## Nicht modelliert

* @nicht-modelliert art2p6/abs2/z3/satz2: Anmerkung des RIS (aufgehobene Ziffer), kein Normtext.
* @nicht-modelliert art2p7/abs3/z2/satz2: Anmerkung des RIS (aufgehobene Ziffer), kein Normtext.
* @nicht-modelliert art2p8/abs2/satz2: Festlegung der Untersuchungsstelle durch das Kompetenzzentrum Begutachtung: Organisationsnorm ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert art2p8/abs2/satz3: Untersuchung der Gesundheitsgefährdung durch einen geeigneten Arzt: Organisationsnorm; „geeignet“ ist unbestimmt und hier keine Eingabe.
* @nicht-modelliert art2p8/abs3: Bindung des Arbeitsmarktservice an Bescheide und Gutachten der Pensionsversicherungsträger: Organisationsnorm (für die Gerichte siehe RS0125422).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8 AlVG | `versicherungen_tabelle`, `unfall_oder_pension_gibt_krankenversicherung`, `versicherungen_abs3_abs4`, `bereithalten_stunden`, `bereithalten_sonderfaelle`, `aufenthalt_beispiele`

namespace AustrianLawLean.AlVG.Anspruchsvoraussetzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 6: die Leistungen und Versicherungen -/

/-- Die Geldleistungen aus der Arbeitslosenversicherung (§ 6 Abs 1 Z 1 bis 10), in der Reihenfolge des Gesetzes.
    @key art2p6/abs1 -/
inductive Leistung where
  /-- Z 1: Arbeitslosengeld. -/
  | arbeitslosengeld
  /-- Z 2: Notstandshilfe. -/
  | notstandshilfe
  /-- Z 3: Bevorschussung von Leistungen aus der Pensionsversicherung. -/
  | pensionsvorschuss
  /-- Z 4: Weiterbildungsgeld. -/
  | weiterbildungsgeld
  /-- Z 5: Bildungsteilzeitgeld. -/
  | bildungsteilzeitgeld
  /-- Z 6: Altersteilzeitgeld. -/
  | altersteilzeitgeld
  /-- Z 6a: Teilpension (erweiterte Altersteilzeit). -/
  | teilpension
  /-- Z 7: Übergangsgeld nach Altersteilzeit. -/
  | uebergangsgeldNachAltersteilzeit
  /-- Z 8: Übergangsgeld. -/
  | uebergangsgeld
  /-- Z 9: Umschulungsgeld. -/
  | umschulungsgeld
  /-- Z 10: Einmalzahlung. -/
  | einmalzahlung
  deriving DecidableEq, Repr

/-- Abs 2 Z 1: Krankenversicherung für Bezieher der Leistungen nach Abs 1 Z 1 bis 5 sowie 7 bis 9. Die Teilpension (Z 6a) liegt
    nach der Zählweise des Gesetzes außerhalb beider Bereiche (siehe Spannungen).
    @key art2p6/abs2/satz1, art2p6/abs2/z1 -/
def krankenversicherung : Leistung → Bool
  | .arbeitslosengeld => true | .notstandshilfe => true | .pensionsvorschuss => true | .weiterbildungsgeld => true
  | .bildungsteilzeitgeld => true | .altersteilzeitgeld => false | .teilpension => false
  | .uebergangsgeldNachAltersteilzeit => true | .uebergangsgeld => true | .umschulungsgeld => true | .einmalzahlung => false

/-- Abs 2 Z 2: Unfallversicherung für Bezieher der Leistungen nach Abs 1 Z 1, 2, 4, 5 und 9 (nach Maßgabe des § 40a, der nicht
    zu diesem Paket gehört).
    @key art2p6/abs2/z2 -/
def unfallversicherung : Leistung → Bool
  | .arbeitslosengeld => true | .notstandshilfe => true | .pensionsvorschuss => false | .weiterbildungsgeld => true
  | .bildungsteilzeitgeld => true | .altersteilzeitgeld => false | .teilpension => false
  | .uebergangsgeldNachAltersteilzeit => false | .uebergangsgeld => false | .umschulungsgeld => true | .einmalzahlung => false

/-- Abs 2 Z 3 Satz 1: Pensionsversicherung für Bezieher der Leistungen nach Abs 1 Z 1, 2, 4, 5 und 7 bis 9.
    @key art2p6/abs2/z3/satz1 -/
def pensionsversicherung : Leistung → Bool
  | .arbeitslosengeld => true | .notstandshilfe => true | .pensionsvorschuss => false | .weiterbildungsgeld => true
  | .bildungsteilzeitgeld => true | .altersteilzeitgeld => false | .teilpension => false
  | .uebergangsgeldNachAltersteilzeit => true | .uebergangsgeld => true | .umschulungsgeld => true | .einmalzahlung => false

/-- Befund: Die vollständige Tabelle des Abs 2 für alle elf Leistungen des Abs 1 (Kranken-, Unfall-, Pensionsversicherung). -/
theorem tabelle_vollstaendig :
    ([Leistung.arbeitslosengeld, .notstandshilfe, .pensionsvorschuss, .weiterbildungsgeld, .bildungsteilzeitgeld, .altersteilzeitgeld,
      .teilpension, .uebergangsgeldNachAltersteilzeit, .uebergangsgeld, .umschulungsgeld, .einmalzahlung].map
      fun l => (krankenversicherung l, unfallversicherung l, pensionsversicherung l)) =
    [(true, true, true), (true, true, true), (true, false, false), (true, true, true), (true, true, true), (false, false, false),
     (false, false, false), (true, false, true), (true, false, true), (true, true, true), (false, false, false)] := by
  decide

/-- Befund: Altersteilzeitgeld (Z 6) und Teilpension (Z 6a) und Einmalzahlung (Z 10) bringen nach Abs 2 keine Krankenversicherung
    aus der Arbeitslosenversicherung; Arbeitslosengeld und Notstandshilfe bringen alle drei Versicherungen. -/
theorem versicherungen_tabelle :
    (Leistung.arbeitslosengeld |> fun l => krankenversicherung l && unfallversicherung l && pensionsversicherung l) = true ∧
    (Leistung.notstandshilfe |> fun l => krankenversicherung l && unfallversicherung l && pensionsversicherung l) = true ∧
    krankenversicherung .altersteilzeitgeld = false ∧ krankenversicherung .teilpension = false ∧
    krankenversicherung .einmalzahlung = false ∧ krankenversicherung .pensionsvorschuss = true ∧
    pensionsversicherung .pensionsvorschuss = false ∧ unfallversicherung .uebergangsgeld = false ∧
    pensionsversicherung .uebergangsgeld = true ∧ unfallversicherung .umschulungsgeld = true := by
  decide

/-- Befund: Wer Unfall- oder Pensionsversicherung aus der Arbeitslosenversicherung bekommt, ist auch krankenversichert (für jede
    Leistung des Abs 1). -/
theorem unfall_oder_pension_gibt_krankenversicherung (l : Leistung)
    (h : unfallversicherung l = true ∨ pensionsversicherung l = true) : krankenversicherung l = true := by
  cases l <;> simp_all [unfallversicherung, pensionsversicherung, krankenversicherung]

/-- Die drei Versicherungen des § 6. -/
inductive Versicherung where
  /-- Krankenversicherung. -/
  | kranken
  /-- Unfallversicherung. -/
  | unfall
  /-- Pensionsversicherung. -/
  | pension
  deriving DecidableEq, Repr

/-- Abs 3: Als Versicherungen aus Mitteln der Arbeitslosenversicherung werden Kranken-, Unfall- und Pensionsversicherung für
    Bezieher einer Beihilfe zur Deckung des Lebensunterhaltes nach dem AMSG gewährt.
    @key art2p6/abs3 -/
def beihilfeLebensunterhalt : List Versicherung := [.kranken, .unfall, .pension]

/-- Abs 4: Als Versicherungen aus Mitteln des Bundes werden Kranken- und Pensionsversicherung (nicht Unfallversicherung) gewährt,
    bei Sterbebegleitung, Begleitung schwerst erkrankter Kinder und Pflegekarenz (§§ 29 bis 32).
    @key art2p6/abs4 -/
def ausMittelnDesBundes : List Versicherung := [.kranken, .pension]

/-- Befund: Die Beihilfe zum Lebensunterhalt bringt alle drei Versicherungen, die Bundesmittel (Abs 4) keine Unfallversicherung. -/
theorem versicherungen_abs3_abs4 :
    beihilfeLebensunterhalt = [.kranken, .unfall, .pension] ∧ ausMittelnDesBundes = [.kranken, .pension] ∧
    beihilfeLebensunterhalt.length = 3 ∧ Versicherung.unfall ∈ beihilfeLebensunterhalt ∧
    Versicherung.unfall ∉ ausMittelnDesBundes ∧ ausMittelnDesBundes.length = 2 := by
  decide

/-! ## § 7: Anspruch auf Arbeitslosengeld -/

/-- Sondersituationen des § 7 Abs 5, die die Voraussetzung des Abs 3 Z 1 (Bereithalten) beeinflussen. -/
inductive Sonderfall where
  /-- Z 1: Freiwilliges Sozialjahr, Umweltschutzjahr, Gedenkdienst, Friedens- und Sozialdienst im Ausland. -/
  | freiwilligenjahr
  /-- Z 2: Bezug von Kinderbetreuungsgeld; Eingabe: das Kind wird von einer anderen geeigneten Person oder in einer geeigneten
      Einrichtung betreut. -/
  | kinderbetreuungsgeld (kindAnderweitigBetreut : Bool)
  /-- Z 3: Absonderung nach § 7 oder § 17 Epidemiegesetz 1950. -/
  | absonderung
  deriving DecidableEq, Repr

/-- Tatsachen zum Bereithalten und zum Aufenthalt (Abs 3, 5, 6, 7, 8). Pflichtfelder. -/
structure Bereitschaft where
  /-- Wochenstunden Normalarbeitszeit, für die sich die Person bereithält. -/
  wochenstunden : Nat
  /-- Abs 7 Satz 2: Betreuungsverpflichtung für Kinder bis zum vollendeten zehnten Lebensjahr oder behinderte Kinder, für die
      nachweislich keine längere Betreuungsmöglichkeit besteht. -/
  betreuungsverpflichtung : Bool
  /-- Abs 8: Ausbildung bis drei Monate (§ 12 Abs 4) oder Maßnahme im Auftrag des Arbeitsmarktservice (§ 12 Abs 5), wegen der
      die Person nur weniger Stunden bereit ist. -/
  ausbildungOderMassnahme : Bool
  /-- Abs 3 Z 1: Die Person hält sich zur Aufnahme einer zumutbaren versicherungspflichtigen Beschäftigung bereit (die
      Zumutbarkeit steht im Modul `AlVG.Zumutbarkeit`). -/
  haeltSichBereit : Bool
  /-- Abs 5: Sondersituation, wenn eine vorliegt. -/
  sonderfall : Option Sonderfall
  /-- Abs 3 Z 2: Die Person hält sich berechtigt im Bundesgebiet auf, um eine unselbständige Beschäftigung aufzunehmen. -/
  aufenthaltBerechtigt : Bool
  /-- Abs 3 Z 2: Eine Beschäftigungsbewilligung ist erforderlich und es liegt ein wichtiger Grund nach § 4 Abs 1 Z 3 AuslBG
      vor (etwa wiederholte Verstöße in den letzten zwölf Monaten). -/
  bewilligungsHindernis : Bool
  /-- Abs 6: befristet nach § 5 AuslBG beschäftigt gewesen und die Beschäftigung ist beendet. -/
  befristetBeschaeftigtGewesenUndBeendet : Bool

/-- Abs 7: Mindestausmaß der Normalarbeitszeit: 20 Wochenstunden, mit Betreuungsverpflichtung 16.
    @key art2p7/abs7/satz1, art2p7/abs7/satz2 -/
def mindestStunden (betreuungsverpflichtung : Bool) : Nat := if betreuungsverpflichtung then 16 else 20

/-- Abs 3 Z 1 mit Abs 5, 7 und 8: Ist die Voraussetzung des Bereithaltens erfüllt? Abs 5 Z 1: nicht; Z 2: nur bei anderweitiger
    Betreuung (sonst ist die Voraussetzung nicht erfüllt, bei Betreuung gilt die allgemeine Regel); Z 3: ja. Abs 8: auch bei
    weniger Stunden. Sonst: bereit und mindestens das Mindestausmaß (Abs 7).
    @key art2p7/abs3/z1, art2p7/abs5/satz1, art2p7/abs5/z1, art2p7/abs5/z2, art2p7/abs5/z3, art2p7/abs8/satz1 -/
def bereitgehalten (b : Bereitschaft) : Bool :=
  let allgemein : Bool :=
    b.haeltSichBereit && (decide (mindestStunden b.betreuungsverpflichtung ≤ b.wochenstunden) || b.ausbildungOderMassnahme)
  match b.sonderfall with
  | none => allgemein
  | some .freiwilligenjahr => false
  | some (.kinderbetreuungsgeld anderweitig) => anderweitig && allgemein
  | some .absonderung => true

/-- Abs 3 Z 2 mit Abs 6: berechtigter Aufenthalt zur Aufnahme einer unselbständigen Beschäftigung, ohne entgegenstehenden wichtigen
    Grund; nach dem Ende einer befristeten Beschäftigung nach § 5 AuslBG gilt der Aufenthalt als nicht berechtigt.
    @key art2p7/abs3/z2/satz1, art2p7/abs6 -/
def aufenthaltOk (b : Bereitschaft) : Bool :=
  b.aufenthaltBerechtigt && !b.bewilligungsHindernis && !b.befristetBeschaeftigtGewesenUndBeendet

/-- Abs 3: Eine Beschäftigung aufnehmen kann und darf, wer sich bereithält (Z 1) und berechtigt aufhält (Z 2).
    @key art2p7/abs3/satz1 -/
def kannUndDarf (b : Bereitschaft) : Bool := bereitgehalten b && aufenthaltOk b

/-- Abs 2: Der Arbeitsvermittlung steht zur Verfügung, wer eine Beschäftigung aufnehmen kann und darf und arbeitsfähig,
    arbeitswillig und arbeitslos ist. Ergebnis `Wertung`: die drei Merkmale sind Wertungen oder berechnete Ergebnisse
    (Kleene-Verknüpfung; ein feststehendes `nein` schlägt ein offenes Merkmal).
    Abs 8 Satz 2: Auch bei kurzer Ausbildung muss die Arbeitswilligkeit jedenfalls gegeben sein (sie ist ein Faktor der Verknüpfung).
    @key art2p7/abs2, art2p7/abs8/satz2 -/
def verfuegbar (b : Bereitschaft) (arbeitsfaehig arbeitswillig arbeitslos : Wertung) : Wertung :=
  Wertung.und (if kannUndDarf b then .ja else .nein)
    (Wertung.und arbeitsfaehig (Wertung.und arbeitswillig arbeitslos))

/-- Abs 4: Von der Voraussetzung der Arbeitsfähigkeit ist für eine Bezugsdauer von längstens 78 Wochen abzusehen, wenn Arbeitslose
    berufliche Maßnahmen der Rehabilitation beendet haben, die Anwartschaft danach ohne frühere Zeiten erfüllen und weder eine
    Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder Erwerbsunfähigkeit beziehen noch die Voraussetzungen
    dafür erfüllen. `bezogeneWochen`: schon bezogene Wochen dieser Bezugsdauer.
    @key art2p7/abs4 -/
def arbeitsfaehigkeitFuerAnspruch (arbeitsfaehig : Wertung) (rehaBeendet anwartschaftOhneVorzeiten keineLeistungOderVoraussetzung : Bool)
    (bezogeneWochen : Nat) : Wertung :=
  if rehaBeendet && anwartschaftOhneVorzeiten && keineLeistungOderVoraussetzung && bezogeneWochen < 78 then .ja else arbeitsfaehig

/-- Abs 1: Anspruch auf Arbeitslosengeld hat, wer der Arbeitsvermittlung zur Verfügung steht (Z 1), die Anwartschaft erfüllt
    (Z 2) und die Bezugsdauer noch nicht erschöpft hat (Z 3). Die Anwartschaft und die Bezugsdauer berechnet `AlVG.Arbeitslosengeld`
    (`Arbeitslosengeld.anwartschaft`, `Arbeitslosengeld.bezugsdauer`); hier sind sie Eingaben.
    @key art2p7/abs1/satz1, art2p7/abs1/z1, art2p7/abs1/z2, art2p7/abs1/z3 -/
def anspruch (verfuegbar : Wertung) (anwartschaftErfuellt bezugsdauerNichtErschoepft : Bool) : Wertung :=
  Wertung.und verfuegbar (Wertung.und (if anwartschaftErfuellt then .ja else .nein) (if bezugsdauerNichtErschoepft then .ja else .nein))

/-! ## § 8: Arbeitsfähigkeit -/

/-- Abs 1: Arbeitsfähig ist, wer nicht invalid und nicht berufsunfähig im Sinn des ASVG ist (Satz 1; Eingabe `invalidOderBerufsunfaehig`
    als Wertung); nicht arbeitsfähig ist jedenfalls, wer eine Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder
    der Erwerbsunfähigkeit bezieht (Satz 2) oder die Anspruchsvoraussetzungen dafür erfüllt (Satz 3). Das Feststehende schlägt das Offene.
    @key art2p8/abs1/satz1, art2p8/abs1/satz2, art2p8/abs1/satz3 -/
def arbeitsfaehig (invalidOderBerufsunfaehig : Wertung) (beziehtLeistung erfuelltVoraussetzungen : Bool) : Wertung :=
  if beziehtLeistung || erfuelltVoraussetzungen then .nein else Wertung.nicht invalidOderBerufsunfaehig

/-- Abs 2 Satz 1 und Abs 5: Zur ärztlichen Untersuchung verpflichtet ist, wer Zweifel an der Arbeitsfähigkeit auslöst oder bei wem zu
    klären ist, ob Tätigkeiten die Gesundheit gefährden, aber erst ab dem vollendeten 25. Lebensjahr (Annahme: „bis zur Vollendung des
    25. Lebensjahres nicht“ heißt, mit dem vollendeten 25. Lebensjahr beginnt die Pflicht).
    @key art2p8/abs2/satz1, art2p8/abs5 -/
def untersuchungspflicht (alter : Nat) (zweifelOderGesundheitsgefahrZuKlaeren : Bool) : Bool :=
  25 ≤ alter && zweifelOderGesundheitsgefahrZuKlaeren

/-- Abs 2 Satz 4 und 5: Wer sich weigert, einer angeordneten Untersuchung Folge zu leisten, erhält für die Dauer der Weigerung kein
    Arbeitslosengeld. Ohne Anordnung oder ohne Weigerung ist die Rechtsfolge nicht eingetreten.
    @key art2p8/abs2/satz4, art2p8/abs2/satz5 -/
def keinGeldWegenWeigerung (angeordnet weigert : Bool) : Bool := angeordnet && weigert

/-- Abs 4: Wer der Untersuchungspflicht Folge leistet, ist bis zum Vorliegen des Gutachtens, längstens drei Monate (außer bei
    besonderen Gründen, dann bis zum Gutachten), von § 7 Abs 3 Z 1, Abs 5, 7, 8, § 9, § 10 und Abs 1 ausgenommen; liegt nach dem
    Gutachten keine Arbeitsfähigkeit vor, verlängert sich der Zeitraum bis zur bescheidmäßigen Feststellung des Pensionsversicherungsträgers
    über berufliche Maßnahmen der Rehabilitation.
    @key art2p8/abs4/satz1, art2p8/abs4/satz2 -/
def voraussetzungenAusgesetzt (untersuchungsbeginn tag : Datum) (gutachtenVorliegt besondereGruende : Bool)
    (gutachtenKeineArbeitsfaehigkeit feststellungRehaAusstehend : Bool) : Bool :=
  (!gutachtenVorliegt && (besondereGruende || Datum.le tag (Datum.vortag (Datum.plusMonate untersuchungsbeginn 3)))) ||
    (gutachtenVorliegt && gutachtenKeineArbeitsfaehigkeit && feststellungRehaAusstehend)

/-! ## Muster und Sätze -/

/-- Muster: bereit für 40 Stunden, berechtigt im Inland, kein Sonderfall (Nicht-Leerheit). -/
def musterBereit : Bereitschaft :=
  { wochenstunden := 40, betreuungsverpflichtung := false, ausbildungOderMassnahme := false, haeltSichBereit := true,
    sonderfall := none, aufenthaltBerechtigt := true, bewilligungsHindernis := false,
    befristetBeschaeftigtGewesenUndBeendet := false }

/-- Befund (Abs 7, beidseitig): 20 Stunden genügen, 19 nicht; mit Betreuungsverpflichtung 16, aber nicht 15. Abs 8: Wer wegen einer
    kurzen Ausbildung weniger Stunden bereit ist, erfüllt die Voraussetzung auch dann. -/
theorem bereithalten_stunden :
    bereitgehalten { musterBereit with wochenstunden := 20 } = true ∧
    bereitgehalten { musterBereit with wochenstunden := 19 } = false ∧
    bereitgehalten { musterBereit with wochenstunden := 16, betreuungsverpflichtung := true } = true ∧
    bereitgehalten { musterBereit with wochenstunden := 15, betreuungsverpflichtung := true } = false ∧
    bereitgehalten { musterBereit with wochenstunden := 5, ausbildungOderMassnahme := true } = true ∧
    bereitgehalten { musterBereit with wochenstunden := 5 } = false := by
  decide

/-- Befund (Abs 5): Im Freiwilligen Sozialjahr liegt das Bereithalten nie vor; bei Kinderbetreuungsgeld nur mit anderweitiger
    Betreuung; bei Absonderung nach dem Epidemiegesetz liegt es vor (auch bei sonst zu wenigen Stunden). -/
theorem bereithalten_sonderfaelle :
    bereitgehalten { musterBereit with sonderfall := some .freiwilligenjahr } = false ∧
    bereitgehalten { musterBereit with sonderfall := some (.kinderbetreuungsgeld false) } = false ∧
    bereitgehalten { musterBereit with sonderfall := some (.kinderbetreuungsgeld true) } = true ∧
    bereitgehalten { musterBereit with sonderfall := some (.kinderbetreuungsgeld true), wochenstunden := 10 } = false ∧
    bereitgehalten { musterBereit with sonderfall := some .absonderung, wochenstunden := 0, haeltSichBereit := false } = true := by
  decide

/-- Befund (Abs 3 Z 2 und Abs 6): Ein Hindernis nach dem Ausländerbeschäftigungsgesetz, ein fehlender berechtigter Aufenthalt und das
    Ende einer befristeten Beschäftigung nehmen die Voraussetzung. -/
theorem aufenthalt_beispiele :
    kannUndDarf musterBereit = true ∧
    kannUndDarf { musterBereit with aufenthaltBerechtigt := false } = false ∧
    kannUndDarf { musterBereit with haeltSichBereit := false } = false ∧
    kannUndDarf { musterBereit with bewilligungsHindernis := true } = false ∧
    kannUndDarf { musterBereit with befristetBeschaeftigtGewesenUndBeendet := true } = false := by
  decide

/-- Befund: Steht fest, dass die Person nicht kann und darf, ist sie nicht verfügbar, auch wenn ein anderes Merkmal offen ist
    (feststehend schlägt offen); ist alles `ja`, ist sie verfügbar. -/
theorem verfuegbar_beispiele :
    verfuegbar { musterBereit with aufenthaltBerechtigt := false } .offen .offen .offen = .nein ∧
    verfuegbar musterBereit .ja .ja .ja = .ja ∧ verfuegbar musterBereit .ja .offen .ja = .offen ∧
    verfuegbar musterBereit .nein .offen .ja = .nein := by
  decide

/-- Befund (Abs 4, beidseitig): Nach Rehabilitation wird bis einschließlich der 78. Bezugswoche von der Arbeitsfähigkeit abgesehen
    (77 schon bezogene Wochen: noch ja, 78: nicht mehr). -/
theorem reha_78_wochen :
    arbeitsfaehigkeitFuerAnspruch .nein true true true 77 = .ja ∧
    arbeitsfaehigkeitFuerAnspruch .nein true true true 78 = .nein ∧
    arbeitsfaehigkeitFuerAnspruch .nein false true true 0 = .nein ∧
    arbeitsfaehigkeitFuerAnspruch .nein true false true 0 = .nein ∧
    arbeitsfaehigkeitFuerAnspruch .nein true true false 0 = .nein := by
  decide

/-- Befund (Abs 1): Anspruch hat nur, wer verfügbar ist, die Anwartschaft erfüllt und die Bezugsdauer nicht erschöpft hat. -/
theorem anspruch_beispiele :
    anspruch .ja true true = .ja ∧ anspruch .ja false true = .nein ∧ anspruch .ja true false = .nein ∧
    anspruch .offen true true = .offen ∧ anspruch .offen false true = .nein := by
  decide

/-- Befund (§ 8 Abs 1): Wer eine Leistung wegen geminderter Arbeitsfähigkeit bezieht, ist nicht arbeitsfähig, auch wenn Invalidität
    und Berufsunfähigkeit offen sind; ohne Leistung folgt das Ergebnis der Wertung (verneint). -/
theorem arbeitsfaehig_beispiele :
    arbeitsfaehig .offen true false = .nein ∧ arbeitsfaehig .offen false true = .nein ∧
    arbeitsfaehig .nein false false = .ja ∧ arbeitsfaehig .ja false false = .nein ∧
    arbeitsfaehig .offen false false = .offen := by
  decide

/-- Befund (Abs 2 und 5, beidseitig): Die Untersuchungspflicht beginnt mit dem vollendeten 25. Lebensjahr. -/
theorem untersuchungspflicht_alter :
    untersuchungspflicht 24 true = false ∧ untersuchungspflicht 25 true = true ∧ untersuchungspflicht 40 false = false := by
  decide

/-- Befund (Abs 4, beidseitig): Die Aussetzung dauert höchstens drei Monate ab Untersuchungsbeginn (am Tag gleicher Zahl noch,
    am Tag danach nicht mehr), bei besonderen Gründen bis zum Gutachten; nach einem Gutachten ohne Arbeitsfähigkeit bis zur
    Feststellung über die Rehabilitation. -/
theorem aussetzung_beispiele :
    voraussetzungenAusgesetzt ⟨2025, 1, 10⟩ ⟨2025, 4, 9⟩ false false false false = true ∧
    voraussetzungenAusgesetzt ⟨2025, 1, 10⟩ ⟨2025, 4, 10⟩ false false false false = false ∧
    voraussetzungenAusgesetzt ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ false true false false = true ∧
    voraussetzungenAusgesetzt ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ true true true true = true ∧
    voraussetzungenAusgesetzt ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ true true true false = false ∧
    voraussetzungenAusgesetzt ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ true false false true = false := by
  decide +kernel

/-- Befund: Ohne Anordnung kann man sich nicht „weigern“; nur Anordnung und Weigerung zusammen nehmen den Anspruch. -/
theorem weigerung_beispiele :
    keinGeldWegenWeigerung true true = true ∧ keinGeldWegenWeigerung true false = false ∧
    keinGeldWegenWeigerung false true = false := by
  decide

end AustrianLawLean.AlVG.Anspruchsvoraussetzungen
