import AustrianLawLean.Grundlagen.Wertung

/-!
# Kommission: Wechselindossament, Provision, Aufwendungsersatz, gesetzliches Pfandrecht und Befriedigung (§§ 395 bis 399 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 395 (`NOR40070013`), § 396 (`NOR40070014`), § 397 (`NOR40070015`), § 398 (`NOR40070016`), § 399 (`NOR40070017`).

Viertes Buch, Dritter Abschnitt „Kommissionsgeschäft“. Modelliert ist die Pflicht des Kommissionärs, einen angekauften Wechsel, den er indossiert, in üblicher Weise und ohne Vorbehalt zu indossieren (§ 395); sein Anspruch auf Provision bei Ausführung, auf die Auslieferungsprovision bei ortsüblichem Brauch und auf die volle Provision, wenn nur ein Grund in der Person des Kommittenten die Ausführung verhindert, dazu der Ersatz der erforderlichen Aufwendungen samt Lager- und Beförderungsvergütung, mit dem Rechtssatz zu Anschaffungskosten als Kaufpreis (§ 396); das gesetzliche Pfandrecht am Kommissionsgut für die genannten Forderungen (§ 397), die Befriedigung aus dem Gut auch bei Eigentum des Kommissionärs (§ 398) und aus den Forderungen aus dem Ausführungsgeschäft mit Vorrang vor Kommittent und dessen Gläubigern (§ 399). Beträge sind ganze Cent. Die Pfandrechtsvorschriften des ABGB (Pfandvertrag, Verwertung) und die Wochenfrist des § 368 UGB stehen in `ABGB.Pfandvertrag`, `ABGB.PfandVerwertungAussergerichtlich` und `WertpapierePfandrecht`. Das Zurückbehaltungsrecht (§ 369) rechnet `Zurueckbehaltungsrecht`; die Besitzfrage verwendet hier dieselbe Formel (Besitz oder Verfügung mittels Papier).

Zitate:
* **§ 395 UGB:**
  * § 395: „Ein Kommissionär, der den Ankauf eines Wechsels übernimmt, ist verpflichtet, den Wechsel, wenn er ihn indossiert, in üblicher Weise und ohne Vorbehalt zu indossieren.“
* **§ 396 UGB:**
  * § 396 Abs 1 Satz 1: „Der Kommissionär kann die Provision fordern, wenn das Geschäft zur Ausführung gekommen ist.“
  * § 396 Abs 1 Satz 2: „Ist das Geschäft nicht zur Ausführung gekommen, so hat er gleichwohl den Anspruch auf die Auslieferungsprovision, sofern eine solche ortsgebräuchlich ist; auch kann er die Provision verlangen, wenn die Ausführung des von ihm abgeschlossenen Geschäfts nur aus einem in der Person des Kommittenten liegenden Grunde unterblieben ist.“
  * § 396 Abs 2 Satz 1: „Der Kommittent ist zum Ersatz der Aufwendungen verpflichtet, die der Kommissionär zum Zweck der Ausführung des Auftrags gemacht hat und den Umständen nach für erforderlich halten durfte.“
  * § 396 Abs 2 Satz 2: „Zu diesem Ersatz gehört auch die Vergütung für die Benutzung der Lagerräume und der Beförderungsmittel des Kommissionärs.“
* **§ 397 UGB:**
  * § 397: „Der Kommissionär hat an dem Kommissionsgute, sofern er es im Besitze hat, insbesondere mittelst Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann, ein Pfandrecht wegen der auf das Gut verwendeten Kosten, der Provision, der auf das Gut gegebenen Vorschüsse und Darlehen, der mit Rücksicht auf das Gut gezeichneten Wechsel oder in anderer Weise eingegangenen Verbindlichkeiten sowie wegen aller Forderungen aus laufender Rechnung in Kommissionsgeschäften.“
* **§ 398 UGB:**
  * § 398: „Der Kommissionär kann sich, auch wenn er Eigentümer des Kommissionsguts ist, für die im § 397 bezeichneten Ansprüche nach Maßgabe der für das Pfandrecht geltenden Vorschriften aus dem Gute befriedigen.“
* **§ 399 UGB:**
  * § 399: „Aus den Forderungen, welche durch das für Rechnung des Kommittenten geschlossene Geschäft begründet sind, kann sich der Kommissionär für die im § 397 bezeichneten Ansprüche vor dem Kommittenten und dessen Gläubigern befriedigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 395 (0 Treffer), § 396 (1 Treffer, gelesen), § 397 (0 Treffer), § 398 (0 Treffer), § 399 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu §§ 395, 397, 398 und 399 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §395“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* § 396, OGH **RS0123394** (`ECLI:AT:OGH0002:2008:RS0123394`, 2Ob31/07h; 2008-03-27): »Hat der Kunde einer Bank die Anschaffungskosten der Wertpapiere als Kaufpreis zu entrichten, bleibt insoweit für die Anwendung der den Aufwandersatz im Kommissionsgeschäft regelnden Bestimmungen (§ 396 Abs 2 HGB [UGB]; Punkt 9 Abs 2 AGBKr) kein Raum.« Im Modell `aufwendungsersatz`: Schuldet der Kunde die Anschaffungskosten als Kaufpreis, gehören sie nicht zum Aufwendungsersatz nach § 396 Abs 2 (**Rechtssatz**, ein Fall der Einkaufskommission durch eine Bank mit den Bedingungen AGBKr; die Verallgemeinerung auf andere Kommissionäre ist Lesart des Modells, siehe Wortlautfragen).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Der Rechtssatz RS0123394 schränkt § 396 Abs 2 für Bankkunden mit Kaufpreispflicht ein; der Text kennt die Einschränkung nicht, widerspricht ihr aber auch nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 396 Abs 1 Satz 2: Wer „gleichwohl den Anspruch auf die Auslieferungsprovision“ hat, wenn das Geschäft nicht ausgeführt wurde, und „auch“ die (volle) Provision verlangen kann, wenn nur ein Grund in der Person des Kommittenten die Ausführung des abgeschlossenen Geschäfts verhindert: Das Modell trennt die beiden Ansprüche (`auslieferungsprovision`, `volleProvision`); ob die Auslieferungsprovision neben der vollen Provision besteht oder in ihr aufgeht, sagt der Text nicht.
* § 397 nennt Forderungen aus „laufender Rechnung in Kommissionsgeschäften“ und „in anderer Weise eingegangenen Verbindlichkeiten“; was darunter fällt, ist nicht abschließend bestimmt. Das Modell führt die ausdrücklich genannten Arten (`Forderungsart`), für sonstige Forderungen ist das Ergebnis `offen`.
* § 397 verlangt Besitz; „insbesondere mittelst Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann“ steht als Beispiel; das Modell nimmt Besitz oder Verfügungsmacht mittels Papier gleichwertig (`besitzOderVerfuegungsmacht`).
* § 398 sagt zum Besitz nichts; er erlaubt die Befriedigung „aus dem Gute“ „nach Maßgabe der für das Pfandrecht geltenden Vorschriften“ „für die im § 397 bezeichneten Ansprüche“. Das Modell liest das so, dass die Befriedigung das Pfandrecht voraussetzt, das § 397 nur „sofern er es im Besitze hat“ oder mittels Papier darüber verfügen kann gewährt: ohne Besitz und ohne Verfügungsmacht ist die Befriedigung `nein`, sonst folgt sie `pfandrecht` (Lesart, in `befriedigungAusGut`; die Gegenlesart, § 398 gebe die Befriedigung unabhängig vom Besitz, ist nicht modelliert). Dasselbe gilt für § 404, der §§ 397 und 398 nur für den Selbsteintritt für anwendbar erklärt.
* § 399 sagt, der Kommissionär könne sich aus den Forderungen „vor dem Kommittenten und dessen Gläubigern“ befriedigen; zum Verhältnis zu anderen Berechtigten sagt der Text nichts (`none`).
* RS0123394 betrifft eine Bank und deren Bedingungen; ob dasselbe für andere Kommissionäre gilt, sagt der Rechtssatz nicht. Das Modell wendet ihn auf jeden Fall an, in dem der Kunde die Anschaffungskosten als Kaufpreis schuldet (Lesart, **Analogie**).

## Befunde

* **Wechsel (`indossament_beispiele`):** Die Pflicht trifft den Kommissionär nur, wenn er den Ankauf eines Wechsels übernommen hat und ihn indossiert; verletzt er sie (unüblich oder mit Vorbehalt), ist sie nicht erfüllt.
* **Provision (`provision_beispiele`, `auslieferungsprovision_beispiele`):** Bei Ausführung gebührt die Provision; ohne Ausführung gebührt die volle Provision nur, wenn der Grund in der Person des Kommittenten liegt und das Geschäft abgeschlossen war, die Auslieferungsprovision, wenn sie ortsgebräuchlich ist.
* **Aufwendungsersatz (`aufwendungsersatz_beispiele`, `aufwendungsersatz_ohne_anschaffungskosten`):** Erforderliche Aufwendungen und Lager- und Beförderungsvergütung sind zu ersetzen; Anschaffungskosten, die der Kunde als Kaufpreis schuldet, gehören nicht dazu (Rechtssatz).
* **Pfandrecht (`pfandrecht_beispiele`, `pfandrecht_ohne_besitz`):** Das Pfandrecht entsteht nur, wenn der Kommissionär das Gut besitzt oder mittels Papier darüber verfügen kann, und sichert die genannten Forderungen; für nicht genannte bleibt das Ergebnis offen.
* **Eigentum und Vorrang (`eigentum_egal`, `vorrang_beispiele`, `befriedigung_beispiele`):** Das Eigentum des Kommissionärs am Gut ändert die Befriedigung nicht; aus den Forderungen befriedigt er sich vor dem Kommittenten und dessen Gläubigern.

**Annahmen:**
* Beträge sind ganze Cent; die Üblichkeit nach Ortsgebrauch, die Erforderlichkeit von Aufwendungen und die „übliche Weise“ des Indossaments sind Wertungen der Eingabe.
* Die Wertung „in der Person des Kommittenten liegenden Grunde“ (§ 396 Abs 1 Satz 2) ist eine Eingabe; was darunter fällt, ist nicht modelliert.

## Nicht modelliert

* Die Verwertung des Pfandes nach den Vorschriften über das Pfandrecht (siehe `ABGB.PfandVerwertungAussergerichtlich` und `WertpapierePfandrecht`); die Höhe der Provision und der Kosten (nur Eingaben).
* Die Beweislast und der Zeitpunkt, in dem die Forderungen entstehen; das Wechselrecht selbst (§ 395 verweist nur auf das Indossament).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 395 bis 399 UGB, OGH RS0123394 | `indossament_beispiele`, `provision_beispiele`, `aufwendungsersatz_ohne_anschaffungskosten`, `pfandrecht_ohne_besitz`, `eigentum_egal`, `vorrang_beispiele`

namespace AustrianLawLean.UGB.KommissionProvisionPfandrecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 395: Ein Kommissionär, der den Ankauf eines Wechsels übernommen hat, ist verpflichtet, den Wechsel, wenn er ihn indossiert, in üblicher Weise (Wertung) und ohne Vorbehalt zu indossieren. Die Pflicht gilt nur bei Übernahme des Ankaufs und Indossierung; sonst sagt § 395 nichts (`offen`).
    @key 10001702/p395/t1 -/
def indossamentPflichtErfuellt (uebernommenAnkaufEinesWechsels indossiert : Bool) (inUeblicherWeise : Wertung) (ohneVorbehalt : Bool) : Wertung :=
  if uebernommenAnkaufEinesWechsels && indossiert then
    Wertung.und inUeblicherWeise (Wertung.ofBool ohneVorbehalt)
  else .offen

theorem indossament_beispiele :
    indossamentPflichtErfuellt true true .ja true = .ja ∧ indossamentPflichtErfuellt true true .ja false = .nein ∧
    indossamentPflichtErfuellt true true .nein true = .nein ∧ indossamentPflichtErfuellt true true .offen true = .offen ∧
    indossamentPflichtErfuellt true false .ja false = .offen ∧ indossamentPflichtErfuellt false true .ja false = .offen := by decide

/-- § 396 Abs 1 Satz 1 und 2 (zweiter Halbsatz): Der Kommissionär kann die (volle) Provision fordern, wenn das Geschäft zur Ausführung gekommen ist, und auch, wenn das von ihm abgeschlossene Geschäft nur aus einem in der Person des Kommittenten liegenden Grund nicht ausgeführt wurde (Wertung). Sonst gibt § 396 Abs 1 keinen Anspruch auf die volle Provision (`offen`, kein `nein`).
    @key 10001702/p396/abs1/satz1, 10001702/p396/abs1/satz2 -/
def volleProvision (ausgefuehrt abgeschlossenDurchKommissionaer : Bool) (unterbliebenAusGrundInPersonDesKommittenten : Wertung) : Wertung :=
  if ausgefuehrt then .ja
  else match unterbliebenAusGrundInPersonDesKommittenten with
    | .ja => if abgeschlossenDurchKommissionaer then .ja else .offen
    | _ => .offen

/-- § 396 Abs 1 Satz 2 (erster Halbsatz): Ist das Geschäft nicht zur Ausführung gekommen, besteht gleichwohl der Anspruch auf die Auslieferungsprovision, sofern eine solche ortsgebräuchlich ist (Wertung); ist sie es nicht, besteht der Anspruch aus Satz 2 nicht (`nein`); bei Ausführung sagt der Halbsatz nichts (`offen`).
    @key 10001702/p396/abs1/satz2 -/
def auslieferungsprovision (ausgefuehrt : Bool) (ortsgebraeuchlich : Wertung) : Wertung :=
  if ausgefuehrt then .offen else ortsgebraeuchlich

theorem provision_beispiele :
    volleProvision true false .nein = .ja ∧ volleProvision false true .ja = .ja ∧ volleProvision false false .ja = .offen ∧
    volleProvision false true .nein = .offen ∧ volleProvision false true .offen = .offen ∧ volleProvision true true .nein = .ja := by decide

theorem auslieferungsprovision_beispiele :
    auslieferungsprovision false .ja = .ja ∧ auslieferungsprovision false .nein = .nein ∧ auslieferungsprovision false .offen = .offen ∧
    auslieferungsprovision true .ja = .offen := by decide

/-- § 396 Abs 2 Satz 1 und 2: Der Kommittent ersetzt die Aufwendungen, die der Kommissionär zum Zweck der Ausführung des Auftrags gemacht hat und den Umständen nach für erforderlich halten durfte; dazu gehört die Vergütung für die Benutzung der Lagerräume und Beförderungsmittel des Kommissionärs. Nach RS0123394 gehören Anschaffungskosten nicht dazu, die der Kunde als Kaufpreis zu entrichten hat. Beträge in Cent; `none`, wenn die Erforderlichkeit offen ist.
    @key 10001702/p396/abs2/satz1, 10001702/p396/abs2/satz2 -/
def aufwendungsersatz (aufwendungen anschaffungskosten lagerUndBefoerderungsverguetung : Nat) (anschaffungskostenAlsKaufpreisGeschuldet : Bool)
    (fuerErforderlichHaltenDurfte : Wertung) : Option Nat :=
  match fuerErforderlichHaltenDurfte with
  | .ja => some (aufwendungen + lagerUndBefoerderungsverguetung + (if anschaffungskostenAlsKaufpreisGeschuldet then 0 else anschaffungskosten))
  | .nein => some 0
  | .offen => none

theorem aufwendungsersatz_beispiele :
    aufwendungsersatz 100 500 30 false .ja = some 630 ∧ aufwendungsersatz 100 500 30 true .ja = some 130 ∧
    aufwendungsersatz 100 500 30 false .nein = some 0 ∧ aufwendungsersatz 100 500 30 false .offen = none ∧
    aufwendungsersatz 0 0 0 false .ja = some 0 := by decide

/-- Schuldet der Kunde die Anschaffungskosten als Kaufpreis, ändern sie den Aufwendungsersatz nicht (RS0123394). -/
theorem aufwendungsersatz_ohne_anschaffungskosten (a k l : Nat) (e : Wertung) :
    aufwendungsersatz a k l true e = aufwendungsersatz a 0 l false e := by
  cases e <;> simp [aufwendungsersatz]

/-- Die Forderungen, die das Pfandrecht des § 397 sichert, soweit sie ausdrücklich genannt sind. -/
inductive Forderungsart where
  /-- Die auf das Gut verwendeten Kosten. -/
  | kosten
  /-- Die Provision. -/
  | provision
  /-- Die auf das Gut gegebenen Vorschüsse und Darlehen. -/
  | vorschussOderDarlehen
  /-- Die mit Rücksicht auf das Gut gezeichneten Wechsel oder in anderer Weise eingegangenen Verbindlichkeiten. -/
  | wechselOderVerbindlichkeit
  /-- Die Forderungen aus laufender Rechnung in Kommissionsgeschäften. -/
  | laufendeRechnung
  /-- Eine nicht genannte Forderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 397: Ob die Forderung zu den ausdrücklich genannten gehört (`ja`); eine nicht genannte ist nicht ausgeschlossen, aber nicht geregelt (`offen`).
    @key 10001702/p397/t1 -/
def gesichertDurchPfandrecht : Forderungsart → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- § 397: Der Kommissionär hat das Gut im Besitz oder kann insbesondere mittels Konnossement, Ladeschein oder Lagerschein darüber verfügen.
    @key 10001702/p397/t1 -/
def besitzOderVerfuegungsmacht (imBesitz verfuegtMittelsPapier : Bool) : Bool := imBesitz || verfuegtMittelsPapier

/-- § 397: Das gesetzliche Pfandrecht am Kommissionsgut besteht, sofern der Kommissionär es im Besitz hat oder darüber verfügen kann, wegen der genannten Forderungen; ohne Besitz oder Verfügungsmacht besteht es nicht (`nein`, „sofern“).
    @key 10001702/p397/t1 -/
def pfandrecht (imBesitz verfuegtMittelsPapier : Bool) (f : Forderungsart) : Wertung :=
  if besitzOderVerfuegungsmacht imBesitz verfuegtMittelsPapier then gesichertDurchPfandrecht f else .nein

theorem pfandrecht_beispiele :
    pfandrecht true false .kosten = .ja ∧ pfandrecht false true .provision = .ja ∧ pfandrecht true false .vorschussOderDarlehen = .ja ∧
    pfandrecht true false .wechselOderVerbindlichkeit = .ja ∧ pfandrecht true false .laufendeRechnung = .ja ∧
    pfandrecht true false .sonstige = .offen ∧ pfandrecht false false .kosten = .nein ∧ pfandrecht false false .sonstige = .nein := by decide

/-- Ohne Besitz und ohne Verfügungsmacht entsteht kein Pfandrecht, für keine Forderung. -/
theorem pfandrecht_ohne_besitz (f : Forderungsart) : pfandrecht false false f = .nein := by
  cases f <;> rfl

/-- § 398: Der Kommissionär kann sich, auch wenn er Eigentümer des Kommissionsguts ist, für die im § 397 bezeichneten Ansprüche nach den Pfandrechtsvorschriften aus dem Gut befriedigen: wie beim Pfandrecht nach § 397, also ohne Besitz und ohne Verfügungsmacht mittels Papier `nein` (Lesart: die „für das Pfandrecht geltenden Vorschriften“ setzen das Pfandrecht voraus, siehe Wortlautfragen); ob er Eigentümer ist, ändert nichts.
    @key 10001702/p398/t1 -/
def befriedigungAusGut (_istEigentuemer : Bool) (imBesitz verfuegtMittelsPapier : Bool) (f : Forderungsart) : Wertung :=
  pfandrecht imBesitz verfuegtMittelsPapier f

/-- Das Eigentum des Kommissionärs am Gut ändert die Befriedigung aus dem Gut nicht. -/
theorem eigentum_egal (i v : Bool) (f : Forderungsart) :
    befriedigungAusGut true i v f = befriedigungAusGut false i v f := rfl

theorem befriedigung_beispiele :
    befriedigungAusGut true true false .kosten = .ja ∧ befriedigungAusGut false false true .kosten = .ja ∧
    befriedigungAusGut true false false .kosten = .nein ∧ befriedigungAusGut false false false .provision = .nein ∧
    befriedigungAusGut true true true .sonstige = .offen := by decide

/-- Wer neben dem Kommissionär Ansprüche auf die Forderungen aus dem Ausführungsgeschäft hat. -/
inductive Beteiligter where
  /-- Der Kommittent. -/
  | kommittent
  /-- Die Gläubiger des Kommittenten. -/
  | glaeubigerDesKommittenten
  /-- Ein anderer Beteiligter, den § 399 nicht nennt. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 399: Aus den Forderungen, die durch das für Rechnung des Kommittenten geschlossene Geschäft begründet sind, kann sich der Kommissionär für die im § 397 bezeichneten Ansprüche vor dem Kommittenten und dessen Gläubigern befriedigen (`some true`); gegenüber anderen Beteiligten, bei nicht genannter Forderung oder einer Forderung außerhalb des Ausführungsgeschäfts sagt § 399 nichts (`none`).
    @key 10001702/p399/t1 -/
def befriedigtVorVorrang (forderungAusAusfuehrungsgeschaeft : Bool) (f : Forderungsart) (b : Beteiligter) : Option Bool :=
  if forderungAusAusfuehrungsgeschaeft && gesichertDurchPfandrecht f == .ja then
    match b with
    | .kommittent => some true
    | .glaeubigerDesKommittenten => some true
    | .anderer => none
  else none

theorem vorrang_beispiele :
    befriedigtVorVorrang true .kosten .kommittent = some true ∧ befriedigtVorVorrang true .provision .glaeubigerDesKommittenten = some true ∧
    befriedigtVorVorrang true .kosten .anderer = none ∧ befriedigtVorVorrang false .kosten .kommittent = none ∧
    befriedigtVorVorrang true .sonstige .kommittent = none := by decide

end AustrianLawLean.UGB.KommissionProvisionPfandrecht
