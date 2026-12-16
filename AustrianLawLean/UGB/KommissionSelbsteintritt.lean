import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Kommissionsgeschaeft
import AustrianLawLean.UGB.KommissionProvisionPfandrecht
import AustrianLawLean.UGB.Warenkauf

/-!
# Kommission: Selbsteintritt, Preis nach Börsen- oder Marktpreis, Deckungsgeschäft, Unabdingbarkeit, Ausführungsanzeige und Widerruf (§§ 400 bis 405 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 400 (`NOR40070018`), § 401 (`NOR40070019`), § 402 (`NOR40070020`), § 403 (`NOR40070021`), § 404 (`NOR40070022`), § 405 (`NOR40070023`).

Viertes Buch, Dritter Abschnitt „Kommissionsgeschäft“. Modelliert ist, wann der Kommissionär die Kommission durch Selbsteintritt ausführen kann (Waren mit Börsen- oder Marktpreis, Wertpapiere mit amtlich festgestelltem Preis, wenn der Kommittent nichts anderes bestimmt hat), welcher Preis ihm dann höchstens zu berechnen ist (der Preis zur Zeit der Ausführung, bei Ausführungsanzeige nach Börsenschluss der Schlusspreis, bei einem bestimmten Kurs dieser Kurs, bei amtlicher Feststellung nicht mehr als dieser: § 400), der günstigere Preis bei möglicher günstigerer Ausführung und die Bindung an ein vorher mit einem Dritten geschlossenes Geschäft (§ 401), die Unabdingbarkeit zulasten des Kommittenten (§ 402), Provision und Kosten bei Selbsteintritt (§ 403), das Pfandrecht auch dort (§ 404) und die Erklärung der Art der Ausführung in der Ausführungsanzeige mit dem Widerruf vor ihrer Absendung (§ 405). Beträge sind ganze Cent; Zeitpunkte sind abstrakte Zahlen („Zeitpunkt der Absendung“, nur die Ordnung zählt, mit beidseitigen Grenzfällen). „Ungünstigerer Preis“ rechnet `Kommissionsgeschaeft.preisabweichung` (bei der Verkaufskommission ein niedrigerer, bei der Einkaufskommission ein höherer Preis als der Vergleichspreis), das Pfandrecht `KommissionProvisionPfandrecht.pfandrecht`.

Zitate:
* **§ 400 UGB:**
  * § 400 Abs 1: „Die Kommission zum Einkauf oder zum Verkaufe von Waren, die einen Börsen- oder Marktpreis haben, sowie von Wertpapieren, bei denen ein Börsen- oder Marktpreis amtlich festgestellt wird, kann, wenn der Kommittent nicht ein anderes bestimmt hat, von dem Kommissionär dadurch ausgeführt werden, daß er das Gut, welches er einkaufen soll, selbst als Verkäufer liefert oder das Gut, welches er verkaufen soll, selbst als Käufer übernimmt.“
  * § 400 Abs 2 Satz 1: „Im Falle einer solchen Ausführung der Kommission beschränkt sich die Pflicht des Kommissionärs, Rechenschaft über die Abschließung des Kaufes oder Verkaufs abzulegen, auf den Nachweis, daß bei dem berechneten Preise der zur Zeit der Ausführung der Kommission bestehende Börsen- oder Marktpreis eingehalten ist.“
  * § 400 Abs 2 Satz 2: „Als Zeit der Ausführung gilt der Zeitpunkt, in welchem der Kommissionär die Anzeige von der Ausführung zur Absendung an den Kommittenten abgegeben hat.“
  * § 400 Abs 3: „Ist bei einer Kommission, die während der Börsen- oder Marktzeit auszuführen war, die Ausführungsanzeige erst nach dem Schlusse der Börse oder des Marktes zur Absendung abgegeben, so darf der berechnete Preis für den Kommittenten nicht ungünstiger sein als der Preis, der am Schlusse der Börse oder des Marktes bestand.“
  * § 400 Abs 4: „Bei einer Kommission, die zu einem bestimmten Kurse (erster Kurs, Mittelkurs, letzter Kurs) ausgeführt werden soll, ist der Kommissionär ohne Rücksicht auf den Zeitpunkt der Absendung der Ausführungsanzeige berechtigt und verpflichtet, diesen Kurs dem Kommittenten in Rechnung zu stellen.“
  * § 400 Abs 5: „Bei Wertpapieren und Waren, für welche der Börsen- oder Marktpreis amtlich festgestellt wird, kann der Kommissionär im Falle der Ausführung der Kommission durch Selbsteintritt dem Kommittenten keinen ungünstigeren Preis als den amtlich festgestellten in Rechnung stellen.“
* **§ 401 UGB:**
  * § 401 Abs 1: „Auch im Falle der Ausführung der Kommission durch Selbsteintritt hat der Kommissionär, wenn er bei Anwendung pflichtmäßiger Sorgfalt die Kommission zu einem günstigeren als dem nach § 400 sich ergebenden Preise ausführen konnte, dem Kommittenten den günstigeren Preis zu berechnen.“
  * § 401 Abs 2: „Hat der Kommissionär vor der Absendung der Ausführungsanzeige aus Anlaß der erteilten Kommission an der Börse oder am Markte ein Geschäft mit einem Dritten abgeschlossen, so darf er dem Kommittenten keinen ungünstigeren als den hierbei vereinbarten Preis berechnen.“
* **§ 402 UGB:**
  * § 402: „Die Vorschriften des § 400 Abs. 2 bis 5 und des § 401 können nicht durch Vertrag zum Nachteile des Kommittenten abgeändert werden.“
* **§ 403 UGB:**
  * § 403: „Der Kommissionär, der das Gut selbst als Verkäufer liefert oder als Käufer übernimmt, ist zu der gewöhnlichen Provision berechtigt und kann die bei Kommissionsgeschäften sonst regelmäßig vorkommenden Kosten berechnen.“
* **§ 404 UGB:**
  * § 404: „Die Vorschriften der §§ 397, 398 finden auch im Falle der Ausführung der Kommission durch Selbsteintritt Anwendung.“
* **§ 405 UGB:**
  * § 405 Abs 1: „Zeigt der Kommissionär die Ausführung der Kommission an, ohne ausdrücklich zu bemerken, daß er selbst eintreten wolle, so gilt dies als Erklärung, daß die Ausführung durch Abschluß des Geschäfts mit einem Dritten für Rechnung des Kommittenten erfolgt sei.“
  * § 405 Abs 2: „Eine Vereinbarung zwischen dem Kommittenten und dem Kommissionär, daß die Erklärung darüber, ob die Kommission durch Selbsteintritt oder durch Abschluß mit einem Dritten ausgeführt sei, später als am Tage der Ausführungsanzeige abgegeben werden dürfe, ist nichtig.“
  * § 405 Abs 3: „Widerruft der Kommittent die Kommission und geht der Widerruf dem Kommissionär zu, bevor die Ausführungsanzeige zur Absendung abgegeben ist, so steht dem Kommissionär das Recht des Selbsteintritts nicht mehr zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 400 (5 Treffer, alle gelesen), § 401 (0 Treffer), § 402 (0 Treffer), § 403 (0 Treffer), § 404 (0 Treffer), § 405 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Zu §§ 401 bis 404 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §401“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* § 400, OGH **RS0123390** (`ECLI:AT:OGH0002:2008:RS0123390`, 2Ob31/07h; 4Ob65/10b; 8Ob25/10z; 2Ob74/12i; 2013-04-25): »Das Kommissionsgeschäft wird durch den Selbsteintritt des Kommissionärs (Bank) zwar nicht zu einem reinen Kaufvertrag, es tritt aber eine kaufvertragliche Rechtsbeziehung zur Kommission hinzu. Deren Regeln werden insofern verdrängt, als sie mit der Position der Parteien als Käufer bzw Verkäufer unvereinbar sind, also vor allem bezüglich der Hauptleistungspflichten.« Im Modell `kommissionsregelBleibt`: Eine Regel des Kommissionsrechts gilt bei Selbsteintritt weiter, soweit sie mit der Position als Käufer oder Verkäufer nicht unvereinbar ist.
* § 400, OGH **RS0128902** (`ECLI:AT:OGH0002:2013:RS0128902`, 2Ob74/12i; 2013-04-25): »Macht die Bank vom Selbsteintrittsrecht Gebrauch, so übernimmt sie die zu verkaufenden Wertpapiere als Käufer und liefert zu erwerbende Wertpapiere als Verkäufer.« Dem Text des § 400 Abs 1 entspricht das (Einkauf: selbst als Verkäufer, Verkauf: selbst als Käufer); im Modell `rolleDesKommissionaers`.
* § 400, OGH **RS0128904** (`ECLI:AT:OGH0002:2013:RS0128904`, 2Ob74/12i; 2013-04-25): »Hat die Bank durch die Nichtvornahme des Ausführungsgeschäfts trotz der vorhandenen Möglichkeit eines solchen die von ihr aufgrund der Stop-Loss-Order des Bankkunden geschuldete Hauptleistungspflicht verletzt, dann liegt nach der Natur des Geschäfts und dem der Bank bekannten Leistungszweck die verspätete Ausführung einer solchen Order typischerweise nicht mehr im Interesse des Bankkunden (§ 919 Satz 2 ABGB), sodass die Rechtsfolgen eines relativen Fixgeschäfts anzuwenden sind und mit Verstreichen des Erfüllungstags der Vertrag von selbst dahinfiel.« Gelesen, nicht modelliert (relatives Fixgeschäft nach § 919 ABGB bei Stop-Loss-Orders von Banken; gehört zum Allgemeinen Schuldrecht).
* § 400, OGH **RS0128903** (`ECLI:AT:OGH0002:2013:RS0128903`, 2Ob74/12i; 2013-04-25), auch zu § 405: »Aus § 400 Abs 2 Satz 2 iVm § 405 Abs 3 UGB ist abzuleiten, dass das kaufähnliche Verhältnis zwischen Kommittent und Kommissionär bereits mit der Absendung der Ausführungsanzeige zustande kommt. Die Ausführungsanzeige ist zugleich als Benachrichtigung vom Selbsteintritt der Bank zu verstehen.« Im Modell `kaufaehnlichesVerhaeltnis`.
* § 400, OGH **RS0128906** (`ECLI:AT:OGH0002:2013:RS0128906`, 2Ob74/12i; 2013-04-25): »Der Nichterfüllungsschaden eines Bankkunden infolge der Verletzung einer Stop-Loss-Order durch die Bank besteht grundsätzlich in dem Betrag, der dem Bankkunden zugeflossen wäre, wenn die Bank ihrer vertraglichen Verpflichtung entsprochen und die Order durch Selbsteintritt vollständig ausgeführt hätte, abzüglich einer als Gegenleistung für die Transaktion allenfalls vorgesehenen Provision und der Transaktionskosten.« Im Modell `nichterfuellungsschaden` (Cent; „grundsätzlich“ als Regel).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Die Rechtssätze stammen aus einer Entscheidung zu Stop-Loss-Orders von Banken; sie ergänzen den Text und widersprechen ihm nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 400 Abs 2 Satz 1 verlangt den Nachweis, dass bei dem berechneten Preis „der zur Zeit der Ausführung der Kommission bestehende Börsen- oder Marktpreis eingehalten ist“; was „eingehalten“ heißt (nicht ungünstiger für den Kommittenten, auch Gleichheit), sagen Abs 5 und § 401 Abs 2 mit „ungünstiger“; das Modell übernimmt diese Richtung (Gleichheit genügt).
* § 400 Abs 3 betrifft die Ausführungsanzeige „nach dem Schlusse“; ob ein Zeitpunkt genau im Schluss davor oder danach liegt, sagt der Text nicht; das Modell rechnet „nach“ als streng später.
* § 405 Abs 3 sagt, der Widerruf müsse dem Kommissionär zugehen, „bevor“ die Ausführungsanzeige zur Absendung abgegeben ist; Gleichzeitigkeit ist nicht geregelt, das Modell rechnet sie als nicht „bevor“ (das Recht bleibt).
* § 405 Abs 2 erklärt eine Vereinbarung für nichtig, die eine Erklärung „später als am Tage der Ausführungsanzeige“ zulässt; ob eine Vereinbarung auf denselben Tag nichtig ist, sagt der Text nicht (Modell: `offen`).
* § 402 nennt „§ 401“ ohne Absatz und „§ 400 Abs. 2 bis 5“; Abs 1 des § 400 ist ausdrücklich nachgiebig („wenn der Kommittent nicht ein anderes bestimmt hat“).

## Befunde

* **Selbsteintritt (`selbsteintritt_beispiele`, `rolle_beispiele`):** Zulässig bei Waren mit Börsen- oder Marktpreis oder Wertpapieren mit amtlich festgestelltem Preis, außer der Kommittent hat anderes bestimmt; er ist beim Einkauf Verkäufer, beim Verkauf Käufer.
* **Preisgrenzen (`preis_eingehalten_beispiele`, `vergleichspreis_beispiele`, `kurs_beispiele`, `kurs_egal_absendung`):** Der berechnete Preis darf nicht ungünstiger sein als der Börsen- oder Marktpreis zur Zeit der Ausführung (gleich genügt), nach Börsenschluss bei einer in der Marktzeit auszuführenden Kommission als der Schlusspreis, bei bestimmtem Kurs gilt dieser, unabhängig vom Zeitpunkt der Absendung.
* **§ 401 (`guenstiger_beispiele`, `deckungsgeschaeft_beispiele`):** Konnte der Kommissionär günstiger ausführen, ist der günstigere Preis zu berechnen; hat er zuvor ein Geschäft mit einem Dritten abgeschlossen, darf er keinen ungünstigeren Preis berechnen.
* **Unabdingbarkeit (`abaenderung_beispiele`):** Abs 2 bis 5 des § 400 und § 401 sind zulasten des Kommittenten nicht abänderbar; § 400 Abs 1 ist ausgenommen und nachgiebig.
* **Provision und Pfandrecht (`entgelt_beispiele`, `pfandrecht_selbsteintritt_egal`, `pfandrecht_selbsteintritt_beispiele`):** Der Selbsteintritt behält die gewöhnliche Provision und die regelmäßigen Kosten; das Pfandrecht besteht wie sonst.
* **Ausführungsanzeige (`erklaerung_beispiele`, `vereinbarung_nichtig_beispiele`, `widerruf_beispiele`, `kaufaehnliches_verhaeltnis_beispiele`):** Ohne ausdrücklichen Hinweis gilt die Ausführung mit einem Dritten als erklärt; eine spätere Erklärungsmöglichkeit ist nichtig; ein früher zugehender Widerruf nimmt das Selbsteintrittsrecht.

**Annahmen:**
* Preise sind ganze Cent; Zeitpunkte sind Zahlen mit nur ihrer Ordnung; Tage sind Kalendertage.
* „Ungünstigerer Preis“ ist der Preis, den `Kommissionsgeschaeft.preisabweichung` als Abweichung zulasten des Kommittenten ansieht (bei Verkauf niedriger, bei Einkauf höher als der Vergleichspreis).
* Der Nichterfüllungsschaden (RS0128906) wird nicht unter 0 gerechnet.

## Nicht modelliert

* Die Stop-Loss-Order selbst (§ 383, RS0128899 in `Kommissionsgeschaeft`) und die Rechtsfolgen eines relativen Fixgeschäfts (RS0128904).
* Wie ein Börsen- oder Marktpreis „amtlich festgestellt“ wird, und was „Mittelkurs“ im Einzelnen bedeutet: die Kurse sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 400 bis 405 UGB, OGH RS0123390, RS0128902, RS0128903, RS0128906 | `selbsteintritt_beispiele`, `preis_eingehalten_beispiele`, `vergleichspreis_beispiele`, `kurs_egal_absendung`, `abaenderung_beispiele`, `widerruf_beispiele`, `pfandrecht_selbsteintritt_egal`

namespace AustrianLawLean.UGB.KommissionSelbsteintritt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Kommissionsgeschaeft (Art preisabweichung)
open AustrianLawLean.UGB.KommissionProvisionPfandrecht (Forderungsart)
open AustrianLawLean.UGB.Warenkauf (Partei)

/-- Der Gegenstand der Kommission. -/
inductive Gegenstand where
  /-- Waren. -/
  | ware
  /-- Wertpapiere. -/
  | wertpapier
  deriving DecidableEq, Repr

/-- § 400 Abs 1: Die Kommission zum Einkauf oder Verkauf von Waren mit Börsen- oder Marktpreis sowie von Wertpapieren mit amtlich festgestelltem Börsen- oder Marktpreis kann, wenn der Kommittent nicht ein anderes bestimmt hat, durch Selbsteintritt ausgeführt werden: `ja` bei vorhandenem Preis ohne andere Bestimmung, `nein`, wenn der Kommittent anderes bestimmt hat; sonst sagt Abs 1 nichts (`offen`).
    @key 10001702/p400/abs1 -/
def selbsteintrittZulaessig (g : Gegenstand) (hatBoersenOderMarktpreis amtlichFestgestellt kommittentHatAnderesBestimmt : Bool) : Wertung :=
  if kommittentHatAnderesBestimmt then .nein
  else if (match g with
      | .ware => hatBoersenOderMarktpreis
      | .wertpapier => amtlichFestgestellt) then .ja
  else .offen

/-- § 400 Abs 1 und RS0128902: Bei Selbsteintritt liefert der Kommissionär das Gut, das er einkaufen soll, als Verkäufer, und übernimmt das Gut, das er verkaufen soll, als Käufer.
    @key 10001702/p400/abs1 -/
def rolleDesKommissionaers : Art → Partei
  | .einkauf => .verkaeufer
  | .verkauf => .kaeufer

theorem selbsteintritt_beispiele :
    selbsteintrittZulaessig .ware true false false = .ja ∧ selbsteintrittZulaessig .ware false true false = .offen ∧
    selbsteintrittZulaessig .wertpapier false true false = .ja ∧ selbsteintrittZulaessig .wertpapier true false false = .offen ∧
    selbsteintrittZulaessig .ware true false true = .nein ∧ selbsteintrittZulaessig .wertpapier false true true = .nein := by decide

theorem rolle_beispiele :
    rolleDesKommissionaers .einkauf = .verkaeufer ∧ rolleDesKommissionaers .verkauf = .kaeufer ∧
    rolleDesKommissionaers .einkauf ≠ rolleDesKommissionaers .verkauf := by decide

/-- § 400 Abs 2 Satz 1, Abs 5: Der berechnete Preis hält den Vergleichspreis (Börsen- oder Marktpreis; bei amtlicher Feststellung der amtlich festgestellte Preis) ein, wenn er für den Kommittenten nicht ungünstiger ist: bei der Verkaufskommission nicht niedriger, bei der Einkaufskommission nicht höher; Gleichheit genügt.
    @key 10001702/p400/abs2/satz1, 10001702/p400/abs5 -/
def preisEingehalten (art : Art) (berechneterPreis vergleichspreis : Nat) : Bool :=
  !preisabweichung art vergleichspreis berechneterPreis

/-- § 400 Abs 2 Satz 2: Als Zeit der Ausführung gilt der Zeitpunkt, in welchem der Kommissionär die Anzeige von der Ausführung zur Absendung abgegeben hat.
    @key 10001702/p400/abs2/satz2 -/
def ausfuehrungszeit (absendungDerAnzeige : Nat) : Nat := absendungDerAnzeige

/-- § 400 Abs 3: Die Ausführungsanzeige ist erst nach dem Schluss der Börse oder des Marktes abgegeben (streng später als der Schluss).
    @key 10001702/p400/abs3 -/
def anzeigeNachSchluss (absendungDerAnzeige schluss : Nat) : Bool := decide (schluss < ausfuehrungszeit absendungDerAnzeige)

/-- § 400 Abs 2 und 3: Der maßgebliche Vergleichspreis ist der Preis zur Zeit der Ausführung; war die Kommission während der Börsen- oder Marktzeit auszuführen und die Anzeige erst nach dem Schluss abgegeben, ist es der Preis am Schluss.
    @key 10001702/p400/abs3 -/
def massgeblicherPreis (kommissionWaehrendMarktzeitAuszufuehren : Bool) (absendungDerAnzeige schluss : Nat) (preisZurAusfuehrung preisAmSchluss : Nat) : Nat :=
  if kommissionWaehrendMarktzeitAuszufuehren && anzeigeNachSchluss absendungDerAnzeige schluss then preisAmSchluss else preisZurAusfuehrung

/-- Ein bestimmter Kurs, zu dem eine Kommission ausgeführt werden soll. -/
inductive Kursart where
  /-- Der erste Kurs. -/
  | erster
  /-- Der Mittelkurs. -/
  | mittel
  /-- Der letzte Kurs. -/
  | letzter
  deriving DecidableEq, Repr

/-- Die drei Kurse eines Börsen- oder Markttags (Eingaben, in Cent). -/
structure Kurse where
  /-- Der erste Kurs. -/
  erster : Nat
  /-- Der Mittelkurs. -/
  mittel : Nat
  /-- Der letzte Kurs. -/
  letzter : Nat
  deriving DecidableEq, Repr

/-- § 400 Abs 4: Bei einer Kommission zu einem bestimmten Kurs ist der Kommissionär ohne Rücksicht auf den Zeitpunkt der Absendung der Ausführungsanzeige berechtigt und verpflichtet, diesen Kurs in Rechnung zu stellen.
    @key 10001702/p400/abs4 -/
def kursInRechnung (k : Kursart) (ks : Kurse) (_absendungDerAnzeige : Nat) : Nat :=
  match k with
  | .erster => ks.erster
  | .mittel => ks.mittel
  | .letzter => ks.letzter

theorem preis_eingehalten_beispiele :
    preisEingehalten .verkauf 100 100 = true ∧ preisEingehalten .verkauf 101 100 = true ∧ preisEingehalten .verkauf 99 100 = false ∧
    preisEingehalten .einkauf 100 100 = true ∧ preisEingehalten .einkauf 99 100 = true ∧ preisEingehalten .einkauf 101 100 = false := by decide

theorem vergleichspreis_beispiele :
    ausfuehrungszeit 17 = 17 ∧ anzeigeNachSchluss 18 17 = true ∧ anzeigeNachSchluss 17 17 = false ∧ anzeigeNachSchluss 16 17 = false ∧
    massgeblicherPreis true 18 17 100 90 = 90 ∧ massgeblicherPreis true 17 17 100 90 = 100 ∧ massgeblicherPreis true 16 17 100 90 = 100 ∧
    massgeblicherPreis false 18 17 100 90 = 100 := by decide

theorem kurs_beispiele :
    kursInRechnung .erster ⟨10, 20, 30⟩ 0 = 10 ∧ kursInRechnung .mittel ⟨10, 20, 30⟩ 0 = 20 ∧ kursInRechnung .letzter ⟨10, 20, 30⟩ 0 = 30 := by decide

/-- Der Zeitpunkt der Absendung ändert den in Rechnung zu stellenden Kurs nicht (§ 400 Abs 4). -/
theorem kurs_egal_absendung (k : Kursart) (ks : Kurse) (a b : Nat) :
    kursInRechnung k ks a = kursInRechnung k ks b := by
  cases k <;> rfl

/-- § 401 Abs 1: Der günstigere der beiden Preise für den Kommittenten (bei der Verkaufskommission der höhere, bei der Einkaufskommission der niedrigere).
    @key 10001702/p401/abs1 -/
def guenstigererPreis (art : Art) (a b : Nat) : Nat := if preisabweichung art a b then a else b

/-- § 401 Abs 1: Konnte der Kommissionär die Kommission bei pflichtmäßiger Sorgfalt zu einem günstigeren als dem nach § 400 sich ergebenden Preis ausführen (Wertung), hat er den günstigeren Preis zu berechnen; konnte er es nicht, bleibt es beim Preis nach § 400; ist es offen, steht der Preis nicht fest (`none`).
    @key 10001702/p401/abs1 -/
def zuBerechnenderPreis (art : Art) (preisNach400 moeglicherGuenstigererPreis : Nat) (konnteGuenstigerAusfuehren : Wertung) : Option Nat :=
  match konnteGuenstigerAusfuehren with
  | .ja => some (guenstigererPreis art preisNach400 moeglicherGuenstigererPreis)
  | .nein => some preisNach400
  | .offen => none

/-- § 401 Abs 2: Hat der Kommissionär vor der Absendung der Ausführungsanzeige aus Anlass der Kommission an der Börse oder am Markt ein Geschäft mit einem Dritten abgeschlossen, darf er keinen ungünstigeren als den hierbei vereinbarten Preis berechnen (`some`, ob der berechnete Preis zulässig ist); ohne ein solches Geschäft sagt Abs 2 nichts (`none`).
    @key 10001702/p401/abs2 -/
def berechnungNachDeckungsgeschaeft (art : Art) (berechneterPreis : Nat) (vereinbarterPreisMitDrittem : Option Nat) : Option Bool :=
  vereinbarterPreisMitDrittem.map (fun d => preisEingehalten art berechneterPreis d)

theorem guenstiger_beispiele :
    guenstigererPreis .verkauf 100 110 = 110 ∧ guenstigererPreis .verkauf 110 100 = 110 ∧ guenstigererPreis .verkauf 100 100 = 100 ∧
    guenstigererPreis .einkauf 100 90 = 90 ∧ guenstigererPreis .einkauf 90 100 = 90 ∧ guenstigererPreis .einkauf 100 100 = 100 ∧
    zuBerechnenderPreis .verkauf 100 110 .ja = some 110 ∧ zuBerechnenderPreis .verkauf 100 110 .nein = some 100 ∧
    zuBerechnenderPreis .verkauf 100 110 .offen = none := by decide

theorem deckungsgeschaeft_beispiele :
    berechnungNachDeckungsgeschaeft .einkauf 100 (some 100) = some true ∧ berechnungNachDeckungsgeschaeft .einkauf 101 (some 100) = some false ∧
    berechnungNachDeckungsgeschaeft .verkauf 100 (some 100) = some true ∧ berechnungNachDeckungsgeschaeft .verkauf 99 (some 100) = some false ∧
    berechnungNachDeckungsgeschaeft .einkauf 101 none = none := by decide

/-- Die Vorschriften, deren Abänderbarkeit § 402 betrifft. -/
inductive Vorschrift where
  /-- § 400 Abs 1. -/
  | p400Abs1
  /-- § 400 Abs 2. -/
  | p400Abs2
  /-- § 400 Abs 3. -/
  | p400Abs3
  /-- § 400 Abs 4. -/
  | p400Abs4
  /-- § 400 Abs 5. -/
  | p400Abs5
  /-- § 401 Abs 1. -/
  | p401Abs1
  /-- § 401 Abs 2. -/
  | p401Abs2
  /-- § 403 (von § 402 nicht genannt). -/
  | p403
  deriving DecidableEq, Repr

/-- § 402: Die Vorschriften des § 400 Abs 2 bis 5 und des § 401 können nicht durch Vertrag zum Nachteil des Kommittenten abgeändert werden: Eine solche Abänderung ist nicht wirksam (`nein`); sonst sagt § 402 nichts (`offen`).
    @key 10001702/p402/t1 -/
def abaenderungZumNachteilWirksam (v : Vorschrift) (zumNachteilDesKommittenten : Bool) : Wertung :=
  if zumNachteilDesKommittenten then
    match v with
    | .p400Abs2 | .p400Abs3 | .p400Abs4 | .p400Abs5 | .p401Abs1 | .p401Abs2 => .nein
    | .p400Abs1 | .p403 => .offen
  else .offen

theorem abaenderung_beispiele :
    abaenderungZumNachteilWirksam .p400Abs2 true = .nein ∧ abaenderungZumNachteilWirksam .p400Abs3 true = .nein ∧
    abaenderungZumNachteilWirksam .p400Abs4 true = .nein ∧ abaenderungZumNachteilWirksam .p400Abs5 true = .nein ∧
    abaenderungZumNachteilWirksam .p401Abs1 true = .nein ∧ abaenderungZumNachteilWirksam .p401Abs2 true = .nein ∧
    abaenderungZumNachteilWirksam .p400Abs1 true = .offen ∧ abaenderungZumNachteilWirksam .p403 true = .offen ∧
    abaenderungZumNachteilWirksam .p400Abs2 false = .offen := by decide

/-- § 403: Der Kommissionär, der das Gut selbst als Verkäufer liefert oder als Käufer übernimmt, ist zu der gewöhnlichen Provision berechtigt und kann die bei Kommissionsgeschäften sonst regelmäßig vorkommenden Kosten berechnen: (Provision, Kosten) in Cent; ohne Selbsteintritt sagt § 403 nichts (`none`).
    @key 10001702/p403/t1 -/
def entgeltBeiSelbsteintritt (selbsteintritt : Bool) (gewoehnlicheProvision regelmaessigeKosten : Nat) : Option (Nat × Nat) :=
  if selbsteintritt then some (gewoehnlicheProvision, regelmaessigeKosten) else none

theorem entgelt_beispiele :
    entgeltBeiSelbsteintritt true 50 7 = some (50, 7) ∧ entgeltBeiSelbsteintritt false 50 7 = none := by decide

/-- § 404: Die Vorschriften der §§ 397 und 398 finden auch im Falle der Ausführung der Kommission durch Selbsteintritt Anwendung: das Pfandrecht besteht wie sonst.
    @key 10001702/p404/t1 -/
def pfandrechtBeiSelbsteintritt (_selbsteintritt : Bool) (imBesitz verfuegtMittelsPapier : Bool) (f : Forderungsart) : Wertung :=
  KommissionProvisionPfandrecht.pfandrecht imBesitz verfuegtMittelsPapier f

/-- § 404: Die Befriedigung aus dem Gut gilt bei Selbsteintritt wie sonst, also mit der Lesart von § 398 (ohne Besitz und ohne Verfügungsmacht `nein`, siehe `KommissionProvisionPfandrecht.befriedigungAusGut`). -/
def befriedigungBeiSelbsteintritt (_selbsteintritt : Bool) (istEigentuemer imBesitz verfuegtMittelsPapier : Bool) (f : Forderungsart) : Wertung :=
  KommissionProvisionPfandrecht.befriedigungAusGut istEigentuemer imBesitz verfuegtMittelsPapier f

theorem pfandrecht_selbsteintritt_beispiele :
    pfandrechtBeiSelbsteintritt true true false .kosten = .ja ∧ pfandrechtBeiSelbsteintritt true false true .kosten = .ja ∧
    pfandrechtBeiSelbsteintritt true false false .kosten = .nein ∧
    befriedigungBeiSelbsteintritt true true true false .kosten = .ja ∧ befriedigungBeiSelbsteintritt true false false true .kosten = .ja ∧
    befriedigungBeiSelbsteintritt true true false false .kosten = .nein := by decide

/-- Der Selbsteintritt ändert das Pfandrecht und die Befriedigung nicht. -/
theorem pfandrecht_selbsteintritt_egal (i v e : Bool) (f : Forderungsart) :
    pfandrechtBeiSelbsteintritt true i v f = pfandrechtBeiSelbsteintritt false i v f ∧
    befriedigungBeiSelbsteintritt true e i v f = befriedigungBeiSelbsteintritt false e i v f := ⟨rfl, rfl⟩

/-- Die Art der Ausführung der Kommission. -/
inductive Ausfuehrung where
  /-- Durch Abschluss des Geschäfts mit einem Dritten für Rechnung des Kommittenten. -/
  | mitDrittem
  /-- Durch Selbsteintritt. -/
  | selbsteintritt
  deriving DecidableEq, Repr

/-- § 405 Abs 1: Zeigt der Kommissionär die Ausführung an, ohne ausdrücklich zu bemerken, dass er selbst eintreten wolle, gilt dies als Erklärung, dass die Ausführung durch Abschluss des Geschäfts mit einem Dritten erfolgt sei; bemerkt er es ausdrücklich, regelt § 405 Abs 1 nichts (`none`).
    @key 10001702/p405/abs1 -/
def giltAlsErklaert (ausdruecklichSelbsteintrittBemerkt : Bool) : Option Ausfuehrung :=
  if ausdruecklichSelbsteintrittBemerkt then none else some .mitDrittem

/-- § 405 Abs 2: Eine Vereinbarung zwischen Kommittent und Kommissionär, dass die Erklärung über die Art der Ausführung später als am Tage der Ausführungsanzeige abgegeben werden dürfe, ist nichtig (`ja`); bei Vereinbarung auf den Tag der Anzeige oder früher sagt Abs 2 nichts (`offen`).
    @key 10001702/p405/abs2 -/
def vereinbarungNichtig (tagDerAusfuehrungsanzeige vereinbarterSpaetesterErklaerungstag : Datum) : Wertung :=
  if Datum.lt tagDerAusfuehrungsanzeige vereinbarterSpaetesterErklaerungstag then .ja else .offen

/-- § 405 Abs 3: Widerruft der Kommittent die Kommission und geht der Widerruf dem Kommissionär zu, bevor die Ausführungsanzeige zur Absendung abgegeben ist, steht ihm das Recht des Selbsteintritts nicht mehr zu (`nein`); sonst sagt Abs 3 nichts (`offen`).
    @key 10001702/p405/abs3 -/
def selbsteintrittsrecht (widerrufErklaert : Bool) (zugangDesWiderrufs absendungDerAnzeige : Nat) : Wertung :=
  if widerrufErklaert && decide (zugangDesWiderrufs < absendungDerAnzeige) then .nein else .offen

/-- RS0128903: Das kaufähnliche Verhältnis zwischen Kommittent und Kommissionär kommt bei Selbsteintritt bereits mit der Absendung der Ausführungsanzeige zustande (`ja`); sonst sagt der Rechtssatz nichts (`offen`).
    @key 10001702/p400/abs2/satz2 -/
def kaufaehnlichesVerhaeltnis (selbsteintritt anzeigeAbgesendet : Bool) : Wertung :=
  if selbsteintritt && anzeigeAbgesendet then .ja else .offen

/-- RS0123390: Eine Regel des Kommissionsrechts gilt bei Selbsteintritt weiter, soweit sie mit der Position der Parteien als Käufer oder Verkäufer nicht unvereinbar ist (vor allem die Hauptleistungspflichten sind verdrängt). -/
def kommissionsregelBleibt (unvereinbarMitPositionAlsKaeuferOderVerkaeufer : Wertung) : Wertung :=
  Wertung.nicht unvereinbarMitPositionAlsKaeuferOderVerkaeufer

/-- RS0128906: Der Nichterfüllungsschaden besteht grundsätzlich in dem Betrag, der dem Kunden zugeflossen wäre, wenn die Bank die Order durch Selbsteintritt vollständig ausgeführt hätte, abzüglich einer vorgesehenen Provision und der Transaktionskosten (Cent, nicht unter 0). -/
def nichterfuellungsschaden (zugeflosseneWaere provision transaktionskosten : Nat) : Nat := zugeflosseneWaere - provision - transaktionskosten

theorem erklaerung_beispiele :
    giltAlsErklaert false = some .mitDrittem ∧ giltAlsErklaert true = none := by decide

/-- Grenzfälle (§ 405 Abs 2, beidseitig): Erklärung bis zum Tag der Anzeige oder früher: `offen`; einen Tag später: nichtig. -/
theorem vereinbarung_nichtig_beispiele :
    vereinbarungNichtig ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ = .ja ∧ vereinbarungNichtig ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .offen ∧
    vereinbarungNichtig ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧ vereinbarungNichtig ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = .ja := by decide

/-- Grenzfälle (§ 405 Abs 3, beidseitig): Zugang vor der Absendung nimmt das Recht, gleichzeitig oder danach nicht; ohne Widerruf ändert sich nichts. -/
theorem widerruf_beispiele :
    selbsteintrittsrecht true 9 10 = .nein ∧ selbsteintrittsrecht true 10 10 = .offen ∧ selbsteintrittsrecht true 11 10 = .offen ∧
    selbsteintrittsrecht false 9 10 = .offen := by decide

theorem kaufaehnliches_verhaeltnis_beispiele :
    kaufaehnlichesVerhaeltnis true true = .ja ∧ kaufaehnlichesVerhaeltnis true false = .offen ∧ kaufaehnlichesVerhaeltnis false true = .offen ∧
    kommissionsregelBleibt .ja = .nein ∧ kommissionsregelBleibt .nein = .ja ∧ kommissionsregelBleibt .offen = .offen ∧
    nichterfuellungsschaden 1000 30 20 = 950 ∧ nichterfuellungsschaden 1000 600 400 = 0 ∧ nichterfuellungsschaden 1000 600 401 = 0 := by decide

end AustrianLawLean.UGB.KommissionSelbsteintritt
