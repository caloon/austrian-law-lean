import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Frachtgeschaeft

/-!
# Verfügungsrecht des Absenders, Rechte und Zahlungspflicht des Empfängers (§§ 433 bis 436 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 433 (`NOR40070057`), § 434 (`NOR40070058`), § 435 (`NOR40070059`), § 436 (`NOR40070060`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“, dritter Teil. Modelliert ist, wann der Absender den Frachtführer anweisen kann, das Gut anzuhalten, zurückzugeben oder an einen anderen Empfänger auszuliefern, und wann dieses Verfügungsrecht erlischt (Frachtbrief dem Empfänger übergeben oder Klage des Empfängers nach § 435, jeweils nach der Ankunft des Gutes), mit der Erstattung der Mehrkosten und den Anweisungen des Empfängers nach dem Erlöschen (§ 433); was der Empfänger vor der Ankunft des Gutes darf: Sicherstellungsmaßnahmen, Auslieferung nur bei Ermächtigung (§ 434); was er nach der Ankunft darf: die Rechte aus dem Frachtvertrag in eigenem Namen geltend machen, Frachtbrief und Gut verlangen, mit dem Erlöschen durch eine noch zulässige Anweisung des Absenders (§ 435); und die Zahlungspflicht durch Annahme von Gut und Frachtbrief (§ 436). Die Reihenfolge der Ereignisse (Ankunft, Übergabe des Frachtbriefs, Klage, Weisung) ist nach Tagen gerechnet; am selben Tag ist die Reihenfolge nicht bestimmt (`offen`). Der Frachtführer und seine Haftung stehen in `Frachtgeschaeft` und `HaftungGehilfenFolgefrachtfuehrer`, der Ladeschein (§§ 444 bis 449) in `Ladeschein`. Beträge sind ganze Cent. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 433 UGB:**
  * § 433 Abs 1 Satz 1: „Der Absender kann den Frachtführer anweisen, das Gut anzuhalten, zurückzugeben oder an einen anderen als den im Frachtbriefe bezeichneten Empfänger auszuliefern.“
  * § 433 Abs 1 Satz 2: „Die Mehrkosten, die durch eine solche Verfügung entstehen, sind dem Frachtführer zu erstatten.“
  * § 433 Abs 2 Satz 1: „Das Verfügungsrecht des Absenders erlischt, wenn nach der Ankunft des Gutes am Orte der Ablieferung der Frachtbrief dem Empfänger übergeben oder von dem Empfänger Klage gemäß § 435 gegen den Frachtführer erhoben wird.“
  * § 433 Abs 2 Satz 2: „Der Frachtführer hat in einem solchen Falle nur die Anweisungen des Empfängers zu beachten; verletzt er diese Verpflichtung, so ist er dem Empfänger für das Gut verhaftet.“
* **§ 434 UGB:**
  * § 434 Satz 1: „Der Empfänger ist vor der Ankunft des Gutes am Orte der Ablieferung dem Frachtführer gegenüber berechtigt, alle zur Sicherstellung des Gutes erforderlichen Maßregeln zu ergreifen und dem Frachtführer die zu diesem Zwecke notwendigen Anweisungen zu erteilen.“
  * § 434 Satz 2: „Die Auslieferung des Gutes kann er vor dessen Ankunft am Orte der Ablieferung nur fordern, wenn der Absender den Frachtführer dazu ermächtigt hat.“
* **§ 435 UGB:**
  * § 435 Satz 1: „Nach der Ankunft des Gutes am Orte der Ablieferung ist der Empfänger berechtigt, die durch den Frachtvertrag begründeten Rechte gegen Erfüllung der sich daraus ergebenden Verpflichtungen in eigenem Namen gegen den Frachtführer geltend zu machen, ohne Unterschied, ob er hierbei in eigenem oder in fremdem Interesse handelt.“
  * § 435 Satz 2: „Er ist insbesondere berechtigt, von dem Frachtführer die Übergabe des Frachtbriefs und die Auslieferung des Gutes zu verlangen.“
  * § 435 Satz 3: „Dieses Recht erlischt, wenn der Absender dem Frachtführer eine nach § 433 noch zulässige entgegenstehende Anweisung erteilt.“
* **§ 436 UGB:**
  * § 436: „Durch Annahme des Gutes und des Frachtbriefs wird der Empfänger verpflichtet, dem Frachtführer nach Maßgabe des Frachtbriefs Zahlung zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 433 bis § 436 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu den §§ 433 bis 436 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §433“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 433 Abs 2 Satz 1 lässt das Verfügungsrecht erlöschen, „wenn nach der Ankunft des Gutes am Orte der Ablieferung der Frachtbrief dem Empfänger übergeben oder von dem Empfänger Klage gemäß § 435 gegen den Frachtführer erhoben wird“. Das Modell bezieht „nach der Ankunft“ auf beide Ereignisse (Übergabe und Klage); ob die Klage schon vor der Ankunft des Gutes nicht erhoben werden kann, ist nach § 434 und § 435 Satz 1 („nach der Ankunft“) nicht ausgeschlossen. Am Tag der Ankunft selbst ist die Reihenfolge nicht bestimmt (`offen`).
* § 433 Abs 1 Satz 2 sagt, die Mehrkosten seien „dem Frachtführer zu erstatten“, ohne den Verpflichteten zu nennen; das Modell nimmt den Absender, der verfügt (Annahme, siehe Modell: `mehrkosten`).
* § 433 Abs 1 Satz 1 zählt drei Weisungen auf („anzuhalten, zurückzugeben oder an einen anderen als den im Frachtbriefe bezeichneten Empfänger auszuliefern“); für andere Weisungen sagt der Text nichts (`offen`).
* § 434 Satz 2 sagt, der Empfänger könne vor der Ankunft die Auslieferung „nur“ fordern, wenn der Absender den Frachtführer dazu ermächtigt hat: notwendige Bedingung. Ohne Ermächtigung `nein`; mit Ermächtigung sagt der Satz nicht, dass der Anspruch besteht (`offen`).
* § 435 Satz 1 gibt dem Empfänger die Rechte „gegen Erfüllung der sich daraus ergebenden Verpflichtungen“ (Zug um Zug, etwa mit der Fracht nach § 436): Das Modell führt die Erfüllung als Wertung der Eingabe (`erfuellungAngeboten`); `ja` nur mit ihr, ohne Angabe `offen`, bei feststehend fehlender Erfüllung `nein`.
* § 433 Abs 2 Satz 2 sagt: „verletzt er diese Verpflichtung, so ist er dem Empfänger für das Gut verhaftet“. Das ist eine hinreichende Bedingung; ohne Verletzung sagt der Satz nichts über eine Haftung aus anderem Grund (`offen`, `verhaftetNachAbs2Satz2`).
* § 435 Satz 3 lässt das Recht des Empfängers erlöschen, wenn der Absender „eine nach § 433 noch zulässige entgegenstehende Anweisung“ erteilt; das ist eine hinreichende Bedingung des Erlöschens: Ohne Anweisung greift Satz 3 nicht ein (`rechtErloschenNachSatz3`: `nein` heißt nur „nicht nach Satz 3“, nicht „erlischt aus keinem Grund“; andere Erlöschensgründe prüft das Modell nicht); da das Verfügungsrecht mit der Klage des Empfängers nach § 435 erlischt (§ 433 Abs 2), entscheidet die Reihenfolge der Ereignisse; das Modell führt sie nach Tagen und lässt den Gleichtag `offen`.
* § 436 verpflichtet den Empfänger „durch Annahme des Gutes und des Frachtbriefs“; nimmt er nur eines von beiden an, sagt der Text nichts (`offen`). Die Zahlung „nach Maßgabe des Frachtbriefs“ umfasst im Modell die Fracht (und ihre Vorausbezahlung nach dem Vermerk), nicht Nachnahmen und Auslagen.

## Befunde

* **Verfügungsrecht (`verfuegungsrecht_beispiele`, `verfuegungsrecht_gleichtag`, `weisung_beispiele`):** Vor der Ankunft des Gutes besteht das Verfügungsrecht; nach der Ankunft erlischt es, sobald der Frachtbrief dem Empfänger übergeben oder von ihm Klage erhoben ist (Übergabe vor der Weisung: erloschen; nach der Weisung: besteht; am Tag der Weisung `offen`).
* **Mehrkosten und Empfänger-Anweisung (`mehrkosten_beispiele`, `mehrkosten_hoechstens_kosten`, `mehrkosten_summe`, `empfaenger_anweisung_beispiele`):** Die Mehrkosten sind die Differenz der Kosten mit und ohne Verfügung (nicht negativ gerechnet, `mehrkosten_summe`); nach dem Erlöschen sind nur noch Anweisungen des Empfängers zu beachten, bei Verletzung ist der Frachtführer dem Empfänger verhaftet (ohne Verletzung sagt der Satz nichts: `offen`).
* **Vor der Ankunft (`vor_ankunft_beispiele`):** Der Empfänger darf erforderliche Sicherstellungsmaßnahmen ergreifen; Auslieferung nur bei Ermächtigung (ohne sie `nein`, mit ihr `offen`).
* **Nach der Ankunft (`empfaenger_recht_beispiele`, `interesse_unerheblich`, `verlangen_beispiele`, `verlangen_unabhaengig`, `erfuellung_noetig`):** Nach der Ankunft kann der Empfänger die Rechte in eigenem Namen geltend machen, gleich ob im eigenen oder fremden Interesse, aber nur gegen Erfüllung seiner Verpflichtungen (ohne Angabe der Erfüllung `offen`); sie erlöschen nach Satz 3, wenn der Absender vorher eine noch zulässige entgegenstehende Anweisung erteilt.
* **Zahlung (`zahlung_beispiele`):** Annahme von Gut und Frachtbrief verpflichten zur Zahlung nach dem Frachtbrief; ist die Fracht vorausbezahlt vermerkt, bleibt nichts zu zahlen.

**Annahmen:**
* Ereignisse sind Tage; am selben Tag ist die Reihenfolge nicht bestimmt (`offen`).
* Beträge in ganzen Cent; die Kosten mit und ohne Verfügung sind Eingaben.
* Der Absender trägt die Mehrkosten (der Text nennt den Verpflichteten nicht).

## Nicht modelliert

* Die Ausführung der Weisungen im Einzelnen (wohin, wie) und der Inhalt der „zur Sicherstellung des Gutes erforderlichen Maßregeln“; die Art der Klage nach § 435 (Zuständigkeit, Frist).
* Nachnahmen und andere auf dem Gut haftende Forderungen (§ 436 spricht nur von Zahlung „nach Maßgabe des Frachtbriefs“): nur die Fracht samt Vorausbezahlung ist modelliert.
* Die Wirkung eines Ladescheins auf das Verfügungsrecht (§ 447, Modul `Ladeschein`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 433 bis 436 UGB (Verfügungsrecht des Absenders mit Erlöschen, Mehrkosten, Rechte des Empfängers vor und nach der Ankunft, Zahlungspflicht) | `verfuegungsrecht_beispiele`, `verfuegungsrecht_gleichtag`, `weisung_beispiele`, `mehrkosten_beispiele`, `empfaenger_anweisung_beispiele`, `vor_ankunft_beispiele`, `empfaenger_recht_beispiele`, `zahlung_beispiele`

namespace AustrianLawLean.UGB.VerfuegungsrechtEmpfaenger

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Frachtgeschaeft (Beteiligter)

/-- Liegt der Tag `a` vor dem Tag `b`? Nach Tagen gerechnet: `ja`, wenn `a` vor `b` liegt, `nein`, wenn danach; am selben Tag ist die Reihenfolge nicht bestimmt (`offen`). -/
def vor (a b : Datum) : Wertung :=
  if Datum.lt a b then .ja else if a = b then .offen else .nein

/-! ## § 433: Verfügungsrecht des Absenders -/

/-- Wirkt ein Ereignis (Übergabe des Frachtbriefs an den Empfänger, Klage des Empfängers) so, dass das Verfügungsrecht vor der Weisung erloschen ist? Es muss nach der Ankunft des Gutes liegen und vor der Weisung; ohne das Ereignis `nein`.
    @key p433/abs2/satz1 -/
def erloeschendesEreignis (ankunft : Datum) (ereignis : Option Datum) (weisung : Datum) : Wertung :=
  match ereignis with
  | none => .nein
  | some d => Wertung.und (vor ankunft d) (vor d weisung)

/-- § 433 Abs 2 Satz 1: Das Verfügungsrecht des Absenders erlischt, wenn nach der Ankunft des Gutes am Ort der Ablieferung der Frachtbrief dem Empfänger übergeben oder von dem Empfänger Klage gemäß § 435 gegen den Frachtführer erhoben wird: Ist es zum Zeitpunkt der Weisung erloschen?
    @key p433/abs2/satz1 -/
def verfuegungsrechtErloschen (ankunft : Datum) (frachtbriefDemEmpfaengerUebergebenAm klageDesEmpfaengersAm : Option Datum) (weisung : Datum) : Wertung :=
  Wertung.oder (erloeschendesEreignis ankunft frachtbriefDemEmpfaengerUebergebenAm weisung) (erloeschendesEreignis ankunft klageDesEmpfaengersAm weisung)

/-- Die Weisungen, die § 433 Abs 1 Satz 1 nennt. -/
inductive Weisung where
  /-- Das Gut anhalten. -/
  | anhalten
  /-- Das Gut zurückgeben. -/
  | zurueckgeben
  /-- Das Gut an einen anderen als den im Frachtbrief bezeichneten Empfänger ausliefern. -/
  | andererEmpfaenger
  /-- Eine andere Weisung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 433 Abs 1 Satz 1: Der Absender kann den Frachtführer anweisen, das Gut anzuhalten, zurückzugeben oder an einen anderen als den im Frachtbrief bezeichneten Empfänger auszuliefern: solange das Verfügungsrecht nicht erloschen ist (§ 433 Abs 2); für andere Weisungen sagt der Text nichts (`offen`).
    @key p433/abs1/satz1 -/
def absenderKannAnweisen (w : Weisung) (erloschen : Wertung) : Wertung :=
  match w with
  | .andere => .offen
  | _ => Wertung.nicht erloschen

/-- § 433 Abs 1 Satz 2: Die Mehrkosten, die durch eine solche Verfügung entstehen, sind dem Frachtführer zu erstatten: die Mehrkosten in Cent, der Unterschied der Kosten mit und ohne Verfügung (nie negativ).
    @key p433/abs1/satz2 -/
def mehrkosten (kostenMitVerfuegung kostenOhneVerfuegung : Nat) : Nat := kostenMitVerfuegung - kostenOhneVerfuegung

/-- § 433 Abs 2 Satz 2 (erster Halbsatz): Nach dem Erlöschen hat der Frachtführer nur die Anweisungen des Empfängers zu beachten: sind sie beachtlich (`ja`, wenn das Verfügungsrecht erloschen ist; sonst sagt dieser Satz nichts: `offen`).
    @key p433/abs2/satz2 -/
def anweisungDesEmpfaengersBeachtlich (erloschen : Wertung) : Wertung :=
  match erloschen with
  | .ja => .ja
  | _ => .offen

/-- § 433 Abs 2 Satz 2 (zweiter Halbsatz): Verletzt der Frachtführer diese Verpflichtung, ist er dem Empfänger für das Gut verhaftet: bei erloschenem Verfügungsrecht und verletzter Verpflichtung `ja`; sonst `offen`, auch ohne Verletzung (der Satz nennt die Verletzung als hinreichenden Grund; ob der Frachtführer aus anderem Grund verhaftet ist, sagt er nicht).
    @key p433/abs2/satz2 -/
def verhaftetNachAbs2Satz2 (erloschen : Wertung) (anweisungDesEmpfaengersMissachtet : Bool) : Wertung :=
  if anweisungDesEmpfaengersMissachtet then (match erloschen with | .ja => .ja | _ => .offen) else .offen

/-- Beispiele (Ankunft am Mittwoch, 3. 3. 2027; Weisung am Freitag, 5. 3. 2027): Wurde der Frachtbrief am 4. 3. übergeben, ist das Verfügungsrecht erloschen; am 5. 3. (Tag der Weisung) ist es `offen`; am 6. 3. besteht es noch; eine Übergabe vor der Ankunft (2. 3.) wirkt nicht; am Tag der Ankunft ist es `offen`. -/
theorem verfuegungsrecht_beispiele :
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 4⟩) none ⟨2027, 3, 5⟩ = .ja ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 6⟩) none ⟨2027, 3, 5⟩ = .nein ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 2⟩) none ⟨2027, 3, 5⟩ = .nein ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ none (some ⟨2027, 3, 4⟩) ⟨2027, 3, 5⟩ = .ja ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ none none ⟨2027, 3, 5⟩ = .nein ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 6⟩) (some ⟨2027, 3, 4⟩) ⟨2027, 3, 5⟩ = .ja := by decide +kernel

/-- Gleichtage (Ankunft Mittwoch, 3. 3. 2027): Wird der Frachtbrief am Tag der Ankunft übergeben, ist offen, ob das nach der Ankunft war; wird er am Tag der Weisung übergeben, ist offen, ob vor der Weisung. -/
theorem verfuegungsrecht_gleichtag :
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 3⟩) none ⟨2027, 3, 5⟩ = .offen ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 5⟩) none ⟨2027, 3, 5⟩ = .offen ∧
    verfuegungsrechtErloschen ⟨2027, 3, 3⟩ (some ⟨2027, 3, 5⟩) none ⟨2027, 3, 4⟩ = .nein := by decide +kernel

theorem weisung_beispiele :
    absenderKannAnweisen .anhalten .nein = .ja ∧ absenderKannAnweisen .zurueckgeben .ja = .nein ∧
    absenderKannAnweisen .andererEmpfaenger .offen = .offen ∧ absenderKannAnweisen .andere .nein = .offen := by decide

theorem mehrkosten_beispiele :
    mehrkosten 1200 1000 = 200 ∧ mehrkosten 1000 1000 = 0 ∧ mehrkosten 900 1000 = 0 := by decide

/-- Die Mehrkosten übersteigen die Kosten mit Verfügung nie (ausgewiesen: folgt aus der Definition der Subtraktion). -/
theorem mehrkosten_hoechstens_kosten (a b : Nat) : mehrkosten a b ≤ a := by
  unfold mehrkosten
  omega

/-- Sind die Kosten mit Verfügung nicht niedriger als ohne sie, ergeben die Mehrkosten und die Kosten ohne Verfügung wieder die Kosten mit Verfügung (die Differenz ist genau die Mehrkosten); sind sie niedriger, sind die Mehrkosten null (ausgewiesen: Rechnung mit `Nat`). -/
theorem mehrkosten_summe (a b : Nat) :
    (b ≤ a → mehrkosten a b + b = a) ∧ (a ≤ b → mehrkosten a b = 0) := by
  unfold mehrkosten
  constructor <;> intro h <;> omega

theorem empfaenger_anweisung_beispiele :
    anweisungDesEmpfaengersBeachtlich .ja = .ja ∧ anweisungDesEmpfaengersBeachtlich .nein = .offen ∧
    anweisungDesEmpfaengersBeachtlich .offen = .offen ∧
    verhaftetNachAbs2Satz2 .ja true = .ja ∧ verhaftetNachAbs2Satz2 .ja false = .offen ∧ verhaftetNachAbs2Satz2 .nein true = .offen ∧
    verhaftetNachAbs2Satz2 .nein false = .offen ∧ verhaftetNachAbs2Satz2 .offen true = .offen := by decide

/-! ## § 434: Rechte des Empfängers vor der Ankunft des Gutes -/

/-- § 434 Satz 1: Der Empfänger ist vor der Ankunft des Gutes am Ort der Ablieferung dem Frachtführer gegenüber berechtigt, alle zur Sicherstellung des Gutes erforderlichen Maßregeln zu ergreifen und dem Frachtführer die dazu notwendigen Anweisungen zu erteilen: Sind sie erforderlich (`ja`) und ist das Gut noch nicht angekommen, ist er berechtigt (`ja`); sonst sagt Satz 1 nichts (`offen`).
    @key p434/t1/satz1 -/
def empfaengerMassregelnBerechtigt (gutAngekommen : Bool) (zurSicherstellungErforderlich : Wertung) : Wertung :=
  if gutAngekommen then .offen else (match zurSicherstellungErforderlich with | .ja => .ja | _ => .offen)

/-- § 434 Satz 2: Die Auslieferung des Gutes kann der Empfänger vor dessen Ankunft nur fordern, wenn der Absender den Frachtführer dazu ermächtigt hat: ohne Ermächtigung vor der Ankunft `nein`; mit Ermächtigung sagt der Satz nicht, dass der Anspruch besteht (`offen`); nach der Ankunft gilt § 435 (`offen`).
    @key p434/t1/satz2 -/
def auslieferungVorAnkunftVerlangbar (gutAngekommen absenderHatErmaechtigt : Bool) : Wertung :=
  if gutAngekommen then .offen else if absenderHatErmaechtigt then .offen else .nein

theorem vor_ankunft_beispiele :
    empfaengerMassregelnBerechtigt false .ja = .ja ∧ empfaengerMassregelnBerechtigt false .nein = .offen ∧
    empfaengerMassregelnBerechtigt false .offen = .offen ∧ empfaengerMassregelnBerechtigt true .ja = .offen ∧
    auslieferungVorAnkunftVerlangbar false false = .nein ∧ auslieferungVorAnkunftVerlangbar false true = .offen ∧
    auslieferungVorAnkunftVerlangbar true false = .offen := by decide

/-! ## § 435: Rechte des Empfängers nach der Ankunft des Gutes -/

/-- § 435 Satz 3: Das Recht des Empfängers erlischt, wenn der Absender dem Frachtführer eine nach § 433 noch zulässige entgegenstehende Anweisung erteilt: Greift Satz 3 ein? Ja, wenn eine Anweisung erteilt wurde und das Verfügungsrecht zum Zeitpunkt der Anweisung noch bestand (`Wertung.nicht` von `verfuegungsrechtErloschen`); ohne Anweisung greift Satz 3 nicht ein (`nein`: nicht nach Satz 3; ob das Recht aus anderem Grund erlischt, sagt § 435 nicht).
    @key p435/t1/satz3 -/
def rechtErloschenNachSatz3 (absenderHatAngewiesen : Bool) (verfuegungsrechtErloschenBeiWeisung : Wertung) : Wertung :=
  if absenderHatAngewiesen then Wertung.nicht verfuegungsrechtErloschenBeiWeisung else .nein

/-- § 435 Satz 1: Nach der Ankunft des Gutes am Ort der Ablieferung ist der Empfänger berechtigt, die durch den Frachtvertrag begründeten Rechte gegen Erfüllung der sich daraus ergebenden Verpflichtungen in eigenem Namen gegen den Frachtführer geltend zu machen, ohne Unterschied, ob er in eigenem oder fremdem Interesse handelt: nach der Ankunft `ja`, wenn die Erfüllung der Verpflichtungen angeboten ist (`erfuellungAngeboten`, Wertung der Eingabe; ohne Angabe `offen`, bei feststehend fehlender Erfüllung `nein`) und das Recht nicht nach Satz 3 erloschen ist (`erloschenNachSatz3`); vor der Ankunft sagt Satz 1 nichts (`offen`). Das Interesse ist ohne Wirkung (`interesse_unerheblich`). Das `ja` gilt nach den Sätzen 1 und 3; andere Ausschlussgründe prüft das Modell nicht.
    @key p435/t1/satz1, p435/t1/satz3 -/
def empfaengerKannRechteGeltendMachen (gutAngekommen : Bool) (_imEigenenInteresse : Bool) (erfuellungAngeboten erloschenNachSatz3 : Wertung) : Wertung :=
  if gutAngekommen then Wertung.und erfuellungAngeboten (Wertung.nicht erloschenNachSatz3) else .offen

/-- Was der Empfänger nach der Ankunft insbesondere verlangen kann. -/
inductive Verlangen where
  /-- Die Übergabe des Frachtbriefs. -/
  | uebergabeFrachtbrief
  /-- Die Auslieferung des Gutes. -/
  | auslieferungGut
  deriving DecidableEq, Repr

/-- § 435 Satz 2: Der Empfänger ist insbesondere berechtigt, von dem Frachtführer die Übergabe des Frachtbriefs und die Auslieferung des Gutes zu verlangen: wie Satz 1 (nach der Ankunft, gegen Erfüllung, solange das Recht nicht nach Satz 3 erloschen ist), für beide Gegenstände; der Gegenstand (`_v`) und das Interesse (`_imEigenenInteresse`) haben keine Wirkung (`verlangen_unabhaengig`).
    @key p435/t1/satz2 -/
def empfaengerKannVerlangen (_v : Verlangen) (gutAngekommen : Bool) (_imEigenenInteresse : Bool) (erfuellungAngeboten erloschenNachSatz3 : Wertung) : Wertung :=
  empfaengerKannRechteGeltendMachen gutAngekommen _imEigenenInteresse erfuellungAngeboten erloschenNachSatz3

theorem empfaenger_recht_beispiele :
    empfaengerKannRechteGeltendMachen true true .ja .nein = .ja ∧ empfaengerKannRechteGeltendMachen true true .ja .ja = .nein ∧
    empfaengerKannRechteGeltendMachen true true .ja .offen = .offen ∧ empfaengerKannRechteGeltendMachen false true .ja .nein = .offen ∧
    rechtErloschenNachSatz3 false .nein = .nein ∧ rechtErloschenNachSatz3 true .nein = .ja ∧
    rechtErloschenNachSatz3 true .ja = .nein ∧ rechtErloschenNachSatz3 true .offen = .offen := by decide

/-- Die Erfüllung der Verpflichtungen gehört zur Berechtigung („gegen Erfüllung“): Ohne Angabe dazu ist sie `offen`, bei feststehend fehlender Erfüllung `nein`, auch wenn das Recht nicht erloschen ist; nach Satz 3 erloschenes Recht bleibt erloschen, welche Erfüllung auch angeboten ist. -/
theorem erfuellung_noetig :
    empfaengerKannRechteGeltendMachen true true .offen .nein = .offen ∧ empfaengerKannRechteGeltendMachen true true .nein .nein = .nein ∧
    empfaengerKannRechteGeltendMachen true true .ja .nein = .ja ∧ empfaengerKannRechteGeltendMachen true true .ja .ja = .nein ∧
    empfaengerKannRechteGeltendMachen true true .offen .ja = .nein := by decide

/-- Das Interesse (eigenes oder fremdes) hat auf das Recht keine Wirkung: „ohne Unterschied“ (ausgewiesen: `rfl`, der Parameter wird nicht gelesen). -/
theorem interesse_unerheblich (a : Bool) (f e : Wertung) :
    empfaengerKannRechteGeltendMachen a true f e = empfaengerKannRechteGeltendMachen a false f e := rfl

/-- Weder der Gegenstand des Verlangens noch das Interesse wirken auf das Ergebnis (ausgewiesen: `rfl`, beide Parameter werden nicht gelesen). -/
theorem verlangen_unabhaengig (v w : Verlangen) (a : Bool) (i j : Bool) (f e : Wertung) :
    empfaengerKannVerlangen v a i f e = empfaengerKannVerlangen w a j f e := rfl

theorem verlangen_beispiele :
    empfaengerKannVerlangen .uebergabeFrachtbrief true true .ja .nein = .ja ∧ empfaengerKannVerlangen .auslieferungGut true false .ja .nein = .ja ∧
    empfaengerKannVerlangen .auslieferungGut true true .ja .ja = .nein ∧ empfaengerKannVerlangen .auslieferungGut false true .ja .nein = .offen ∧
    empfaengerKannVerlangen .auslieferungGut true true .offen .nein = .offen ∧ empfaengerKannVerlangen .auslieferungGut true true .nein .nein = .nein := by decide

/-- Die Weisung des Absenders und die Klage des Empfängers: Weist der Absender am 5. 3. 2027 an, ohne dass Frachtbrief oder Klage vorliegen, bleibt das Verfügungsrecht (nicht erloschen) und das Recht des Empfängers erlischt. -/
theorem weisung_vor_klage_gewinnt :
    rechtErloschenNachSatz3 true (verfuegungsrechtErloschen ⟨2027, 3, 3⟩ none none ⟨2027, 3, 5⟩) = .ja ∧
    rechtErloschenNachSatz3 true (verfuegungsrechtErloschen ⟨2027, 3, 3⟩ none (some ⟨2027, 3, 4⟩) ⟨2027, 3, 5⟩) = .nein := by decide +kernel

/-! ## § 436: Zahlungspflicht des Empfängers -/

/-- § 436: Durch Annahme des Gutes und des Frachtbriefs wird der Empfänger verpflichtet, dem Frachtführer nach Maßgabe des Frachtbriefs Zahlung zu leisten: bei Annahme beider `ja`; nimmt er nur eines von beiden an, sagt der Text nichts (`offen`).
    @key p436/t1 -/
def empfaengerZahlungspflichtig (gutAngenommen frachtbriefAngenommen : Bool) : Wertung :=
  if gutAngenommen && frachtbriefAngenommen then .ja else .offen

/-- § 436: Der Betrag, den der Empfänger „nach Maßgabe des Frachtbriefs“ an Fracht zu zahlen hat, in Cent: die Fracht laut Frachtbrief, nichts, wenn ihre Vorausbezahlung vermerkt ist (§ 426 Abs 2 Z 7).
    @key p436/t1 -/
def frachtZahlungDesEmpfaengers (frachtLautFrachtbrief : Nat) (vorausbezahltVermerkt : Bool) : Nat :=
  if vorausbezahltVermerkt then 0 else frachtLautFrachtbrief

theorem zahlung_beispiele :
    empfaengerZahlungspflichtig true true = .ja ∧ empfaengerZahlungspflichtig true false = .offen ∧
    empfaengerZahlungspflichtig false true = .offen ∧ empfaengerZahlungspflichtig false false = .offen ∧
    frachtZahlungDesEmpfaengers 1000 false = 1000 ∧ frachtZahlungDesEmpfaengers 1000 true = 0 := by decide

end AustrianLawLean.UGB.VerfuegungsrechtEmpfaenger
