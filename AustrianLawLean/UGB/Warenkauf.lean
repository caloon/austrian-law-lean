import AustrianLawLean.Grundlagen.Wertung

/-!
# Warenkauf unter Unternehmern: Annahmeverzug des Käufers, Hinterlegung und Selbsthilfeverkauf (§§ 373, 374 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 373 (`NOR40069979`), § 374 (`NOR40069980`).

Zweiter Abschnitt „Warenkauf“ des Vierten Buchs. Modelliert ist, was der Verkäufer tun darf, wenn der Käufer mit der Annahme der Ware im Verzug ist: hinterlegen (Abs 1), nach Androhung öffentlich versteigern oder bei Börsen- oder Marktpreis aus freier Hand verkaufen (Abs 2), für wessen Rechnung und Gefahr das geschieht (Abs 1 und 3), wer mitbieten darf (Abs 4) und wann der Verkäufer den Käufer benachrichtigen muss (Abs 5). § 374 hält fest, dass andere Befugnisse des Verkäufers unberührt bleiben. Der Annahmeverzug selbst und die Frage, wer „dazu befugter Unternehmer“ ist, stehen nicht im Text dieser Paragraphen; das Modell führt sie als Wertung (Eingabe) und rechnet mit Kleene-Logik (`Wertung.und`, `Wertung.oder`): feststehend schlägt offen. Das ABGB (Annahmeverzug, Gläubigerverzug) steht in anderen Modulen und wird nur im Text genannt.

Zitate:
* **§ 373 UGB:**
  * § 373 Abs 1: „Ist der Käufer mit der Annahme der Ware im Verzuge, so kann der Verkäufer die Ware auf Gefahr und Kosten des Käufers in einem öffentlichen Lagerhaus oder sonst in sicherer Weise hinterlegen.“
  * § 373 Abs 2 Satz 1: „Er ist ferner befugt, nach vorgängiger Androhung die Ware durch einen dazu befugten Unternehmer öffentlich versteigern zu lassen; er kann, wenn die Ware einen Börsen- oder Marktpreis hat, nach vorgängiger Androhung den Verkauf auch aus freier Hand durch einen dazu befugten Unternehmer zum laufenden Preis bewirken.“
  * § 373 Abs 2 Satz 2: „Ist die Ware dem Verderb ausgesetzt und Gefahr im Verzuge, so bedarf es der vorgängigen Androhung nicht; dasselbe gilt, wenn die Androhung aus anderen Gründen untunlich ist.“
  * § 373 Abs 3: „Der Selbsthilfeverkauf erfolgt für Rechnung des säumigen Käufers.“
  * § 373 Abs 4: „Der Verkäufer und der Käufer können bei der öffentlichen Versteigerung mitbieten.“
  * § 373 Abs 5 Satz 1: „Im Falle der öffentlichen Versteigerung hat der Verkäufer den Käufer von der Zeit und dem Orte der Versteigerung vorher zu benachrichtigen; von dem vollzogenen Verkaufe hat er bei jeder Art des Verkaufs dem Käufer unverzüglich Nachricht zu geben.“
  * § 373 Abs 5 Satz 2: „Im Falle der Unterlassung ist er zum Schadenersatze verpflichtet.“
  * § 373 Abs 5 Satz 3: „Die Benachrichtigungen dürfen unterbleiben, wenn sie untunlich sind.“
* **§ 374 UGB:**
  * § 374: „Durch die Vorschriften des § 373 werden die Befugnisse nicht berührt, welche dem Verkäufer nach anderen Bestimmungen zustehen, wenn der Käufer im Verzuge der Annahme ist.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 373 (0 Treffer), § 374 (0 Treffer). Nicht abgefragt: VwGH und VfGH. **Keine Rechtssätze gefunden** (0 Treffer heißt nur: unter „UGB §373“ und „UGB §374“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze gefunden).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 373 Abs 5 Satz 1 verlangt „unverzüglich“ Nachricht vom vollzogenen Verkauf, ohne Zahl; das Modell prüft nur, ob die Pflicht besteht (`benachrichtigungPflicht`), nicht die Frist.
* § 373 Abs 2 Satz 2 nennt zwei Fälle der entbehrlichen Androhung (Verderb mit Gefahr im Verzug; Androhung „aus anderen Gründen untunlich“); ob die Androhung ihrerseits untunlich ist, ist eine Wertung, die der Text nicht festlegt.
* § 373 Abs 1 nennt „öffentliches Lagerhaus“ und „sonst in sicherer Weise“; wann eine Weise sicher ist, steht nicht im Text.
* § 373 Abs 3 sagt, der Verkauf erfolge „für Rechnung“ des Käufers; wie der Erlös mit dem Kaufpreis und den Kosten verrechnet wird, sagt der Text nicht (kein Rechenmodell).

## Befunde

* **Selbsthilfeverkauf (`selbsthilfe_beispiele`, `selbsthilfe_ohne_verzug_nein`):** Ohne Annahmeverzug des Käufers ist der Selbsthilfeverkauf ausgeschlossen; mit Verzug hängt er von Art, Unternehmer und Androhung ab. Ein freihändiger Verkauf braucht zusätzlich Börsen- oder Marktpreis und den laufenden Preis (`selbsthilfe_freihaendig_braucht_marktpreis`).
* **Androhung (`androhung_beispiele`):** Sie ist entbehrlich bei Verderb mit Gefahr im Verzug oder wenn sie untunlich ist; ist sie weder erfolgt noch entbehrlich, ist der Verkauf unzulässig, steht die Untunlichkeit nicht fest, bleibt es offen.
* **Gefahr, Kosten und Rechnung (`hinterlegung_zu_lasten_des_kaeufers`, `selbsthilfe_fuer_rechnung_des_kaeufers`):** Hinterlegung auf Gefahr und Kosten, Selbsthilfeverkauf für Rechnung des säumigen Käufers.
* **Mitbieten (`mitbieten_beispiele`):** Verkäufer und Käufer dürfen bei der Versteigerung mitbieten; für andere Personen und für den freihändigen Verkauf sagt § 373 Abs 4 nichts (`none`).
* **Benachrichtigung (`benachrichtigung_beispiele`, `schadenersatz_beispiele`):** Vor der Versteigerung ist Zeit und Ort mitzuteilen, nach jedem Verkauf der vollzogene Verkauf; bei Untunlichkeit darf es unterbleiben; wer unterlässt, obwohl die Pflicht besteht, ist ersatzpflichtig (dem Grunde nach).
* **§ 374 (`andere_befugnisse_unberuehrt`):** Verneint § 373 die Befugnis, ändert das nichts an Befugnissen aus anderen Bestimmungen; bejaht er sie, bleibt es dabei, auch wenn andere Bestimmungen sie nicht gäben.

**Annahmen:**
* Der Annahmeverzug, die Befugnis des Unternehmers, die Untunlichkeit und die Sicherheit der Hinterlegung sind Wertungen (Eingaben); Voreinstellung ist nirgends vorgesehen, die Beispiele nennen sie ausdrücklich.
* „Schadenersatz“ nach § 373 Abs 5 Satz 2 gilt dem Grunde nach (die Pflichtverletzung); Schaden, Kausalität und Höhe sind nicht modelliert.
* Das Modell kennt nur die beiden Verkaufsarten des Abs 2 und keinen Verkauf nach anderen Bestimmungen; diese regelt § 374.

## Nicht modelliert


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 373, 374 UGB (Annahmeverzug des Käufers: Hinterlegung, Selbsthilfeverkauf, Androhung, Mitbieten, Benachrichtigung, andere Befugnisse) | `selbsthilfe_beispiele`, `androhung_beispiele`, `benachrichtigung_beispiele`, `andere_befugnisse_unberuehrt`

namespace AustrianLawLean.UGB.Warenkauf

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Partei eines Warenkaufs. -/
inductive Partei where
  | verkaeufer
  | kaeufer
  | dritter
  deriving DecidableEq, Repr

/-- Die Art des Verkaufs nach § 373 Abs 2 Satz 1. -/
inductive Verkaufsart where
  /-- öffentliche Versteigerung durch einen dazu befugten Unternehmer. -/
  | oeffentlicheVersteigerung
  /-- Verkauf aus freier Hand durch einen dazu befugten Unternehmer zum laufenden Preis (nur bei Börsen- oder Marktpreis). -/
  | freihaendig
  deriving DecidableEq, Repr

/-- Der Ort der Hinterlegung nach § 373 Abs 1. -/
inductive Ort where
  /-- in einem öffentlichen Lagerhaus. -/
  | oeffentlichesLagerhaus
  /-- „sonst in sicherer Weise“: ob die Weise sicher ist, ist eine Wertung. -/
  | sonstigeWeise (sicher : Wertung)
  deriving DecidableEq, Repr

/-- § 373 Abs 1: Wer Gefahr und Kosten der Hinterlegung trägt: der Käufer („auf Gefahr und Kosten des Käufers“).
    @key 10001702/p373/abs1 -/
def hinterlegungAufGefahrUndKostenVon : Partei := .kaeufer

/-- § 373 Abs 1: Die Hinterlegung der Ware ist befugt, wenn der Käufer mit der Annahme im Verzug ist und die Ware in einem öffentlichen Lagerhaus oder sonst in sicherer Weise hinterlegt wird.
    @key 10001702/p373/abs1 -/
def hinterlegungBefugt (annahmeverzug : Wertung) : Ort → Wertung
  | .oeffentlichesLagerhaus => annahmeverzug
  | .sonstigeWeise sicher => Wertung.und annahmeverzug sicher

theorem hinterlegung_zu_lasten_des_kaeufers : hinterlegungAufGefahrUndKostenVon = .kaeufer ∧ hinterlegungAufGefahrUndKostenVon ≠ .verkaeufer := by decide

theorem hinterlegung_beispiele :
    hinterlegungBefugt .ja .oeffentlichesLagerhaus = .ja ∧ hinterlegungBefugt .nein .oeffentlichesLagerhaus = .nein ∧
    hinterlegungBefugt .offen .oeffentlichesLagerhaus = .offen ∧ hinterlegungBefugt .ja (.sonstigeWeise .ja) = .ja ∧
    hinterlegungBefugt .ja (.sonstigeWeise .nein) = .nein ∧ hinterlegungBefugt .ja (.sonstigeWeise .offen) = .offen ∧
    hinterlegungBefugt .nein (.sonstigeWeise .offen) = .nein := by decide

/-- § 373 Abs 2 Satz 2: Die Androhung ist entbehrlich, wenn die Ware dem Verderb ausgesetzt und Gefahr im Verzug ist („dasselbe gilt“) oder wenn die Androhung aus anderen Gründen untunlich ist.
    Ob die Androhung untunlich ist, ist eine Wertung.
    @key 10001702/p373/abs2/satz2 -/
def androhungEntbehrlich (verderbUndGefahrImVerzug : Bool) (untunlich : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool verderbUndGefahrImVerzug) untunlich

/-- § 373 Abs 2 Satz 1 („nach vorgängiger Androhung“) mit Satz 2: Die Androhung genügt, wenn sie erfolgt ist; sonst nur, wenn sie entbehrlich ist.
    @key 10001702/p373/abs2/satz1 -/
def androhungGenuegt (erfolgt : Bool) (entbehrlich : Wertung) : Wertung :=
  if erfolgt then .ja else entbehrlich

theorem androhung_beispiele :
    androhungEntbehrlich true .nein = .ja ∧ androhungEntbehrlich false .ja = .ja ∧ androhungEntbehrlich false .nein = .nein ∧
    androhungEntbehrlich false .offen = .offen ∧ androhungEntbehrlich true .offen = .ja ∧
    androhungGenuegt true .nein = .ja ∧ androhungGenuegt false (androhungEntbehrlich true .nein) = .ja ∧
    androhungGenuegt false (androhungEntbehrlich false .nein) = .nein ∧ androhungGenuegt false .offen = .offen := by decide

/-- § 373 Abs 2 Satz 1: Die Art des Verkaufs ist zulässig: die öffentliche Versteigerung immer, der Verkauf aus freier Hand nur bei Börsen- oder Marktpreis und zum laufenden Preis.
    @key 10001702/p373/abs2/satz1 -/
def verkaufsartZulaessig (hatBoersenOderMarktpreis zumLaufendenPreis : Bool) : Verkaufsart → Bool
  | .oeffentlicheVersteigerung => true
  | .freihaendig => hatBoersenOderMarktpreis && zumLaufendenPreis

/-- § 373 Abs 2 Satz 1 und 2: Der Selbsthilfeverkauf ist befugt, wenn der Käufer mit der Annahme im Verzug ist, die Art zulässig ist, ein dazu befugter Unternehmer verkauft und die Androhung genügt.
    Wer „dazu befugter Unternehmer“ ist, steht nicht in § 373 (Wertung `befugterUnternehmer`).
    @key 10001702/p373/abs2/satz1, 10001702/p373/abs2/satz2 -/
def selbsthilfeBefugt (annahmeverzug befugterUnternehmer androhung : Wertung) (art : Verkaufsart) (hatBoersenOderMarktpreis zumLaufendenPreis : Bool) : Wertung :=
  Wertung.und annahmeverzug (Wertung.und (Wertung.ofBool (verkaufsartZulaessig hatBoersenOderMarktpreis zumLaufendenPreis art)) (Wertung.und befugterUnternehmer androhung))

theorem selbsthilfe_beispiele :
    selbsthilfeBefugt .ja .ja .ja .oeffentlicheVersteigerung false false = .ja ∧
    selbsthilfeBefugt .ja .ja .ja .freihaendig true true = .ja ∧
    selbsthilfeBefugt .ja .nein .ja .oeffentlicheVersteigerung false false = .nein ∧
    selbsthilfeBefugt .ja .ja .nein .oeffentlicheVersteigerung false false = .nein ∧
    selbsthilfeBefugt .ja .ja .offen .oeffentlicheVersteigerung false false = .offen ∧
    selbsthilfeBefugt .ja .offen .ja .oeffentlicheVersteigerung false false = .offen ∧
    selbsthilfeBefugt .offen .ja .ja .oeffentlicheVersteigerung false false = .offen ∧
    selbsthilfeBefugt .offen .ja .nein .oeffentlicheVersteigerung false false = .nein := by decide

/-- Ohne Annahmeverzug des Käufers ist der Selbsthilfeverkauf nach § 373 ausgeschlossen, welche Art, welchen Unternehmer und welche Androhung man auch annimmt. -/
theorem selbsthilfe_ohne_verzug_nein (b a : Wertung) (art : Verkaufsart) (m l : Bool) : selbsthilfeBefugt .nein b a art m l = .nein := by
  cases b <;> cases a <;> cases art <;> cases m <;> cases l <;> rfl

/-- Der freihändige Verkauf braucht Börsen- oder Marktpreis: ohne ihn ist er nach § 373 Abs 2 Satz 1 nicht befugt, auch bei Verzug, befugtem Unternehmer und Androhung. -/
theorem selbsthilfe_freihaendig_braucht_marktpreis (l : Bool) : selbsthilfeBefugt .ja .ja .ja .freihaendig false l = .nein := by
  cases l <;> rfl

/-- Der freihändige Verkauf braucht den laufenden Preis: zu einem anderen Preis ist er nicht befugt. -/
theorem selbsthilfe_freihaendig_braucht_laufenden_preis : selbsthilfeBefugt .ja .ja .ja .freihaendig true false = .nein := by decide

/-- Die Versteigerung braucht weder Börsen- noch Marktpreis. -/
theorem selbsthilfe_versteigerung_ohne_marktpreis (m l : Bool) : selbsthilfeBefugt .ja .ja .ja .oeffentlicheVersteigerung m l = .ja := by
  cases m <;> cases l <;> rfl

/-- § 373 Abs 3: Der Selbsthilfeverkauf erfolgt für Rechnung des säumigen Käufers.
    @key 10001702/p373/abs3 -/
def selbsthilfeFuerRechnungVon : Partei := .kaeufer

theorem selbsthilfe_fuer_rechnung_des_kaeufers : selbsthilfeFuerRechnungVon = .kaeufer ∧ selbsthilfeFuerRechnungVon ≠ .verkaeufer := by decide

/-- § 373 Abs 4: Der Verkäufer und der Käufer können bei der öffentlichen Versteigerung mitbieten. Für andere Personen und für den freihändigen Verkauf sagt der Absatz nichts (`none`).
    @key 10001702/p373/abs4 -/
def darfMitbieten (art : Verkaufsart) : Partei → Option Bool
  | .verkaeufer => if art == .oeffentlicheVersteigerung then some true else none
  | .kaeufer => if art == .oeffentlicheVersteigerung then some true else none
  | .dritter => none

theorem mitbieten_beispiele :
    darfMitbieten .oeffentlicheVersteigerung .verkaeufer = some true ∧ darfMitbieten .oeffentlicheVersteigerung .kaeufer = some true ∧
    darfMitbieten .oeffentlicheVersteigerung .dritter = none ∧ darfMitbieten .freihaendig .verkaeufer = none ∧
    darfMitbieten .freihaendig .kaeufer = none := by decide

/-- Eine Benachrichtigung des Käufers nach § 373 Abs 5 Satz 1. -/
inductive Benachrichtigung where
  /-- Zeit und Ort der Versteigerung, vorher. -/
  | vorVersteigerung
  /-- der vollzogene Verkauf, unverzüglich, bei jeder Art des Verkaufs. -/
  | nachVerkauf
  deriving DecidableEq, Repr

/-- § 373 Abs 5 Satz 1 und 3: Die Benachrichtigung vor der Versteigerung besteht nur bei öffentlicher Versteigerung, die vom vollzogenen Verkauf bei jeder Art; sie darf unterbleiben, wenn sie untunlich ist.
    Die Pflicht ist `ja`, wenn sie nach Satz 1 besteht und nicht untunlich ist, `nein`, wenn sie nach Satz 1 nicht besteht oder untunlich ist, sonst `offen`.
    @key 10001702/p373/abs5/satz1, 10001702/p373/abs5/satz3 -/
def benachrichtigungPflicht (art : Verkaufsart) (untunlich : Wertung) : Benachrichtigung → Wertung
  | .vorVersteigerung => if art == .oeffentlicheVersteigerung then Wertung.nicht untunlich else .nein
  | .nachVerkauf => Wertung.nicht untunlich

theorem benachrichtigung_beispiele :
    benachrichtigungPflicht .oeffentlicheVersteigerung .nein .vorVersteigerung = .ja ∧
    benachrichtigungPflicht .oeffentlicheVersteigerung .ja .vorVersteigerung = .nein ∧
    benachrichtigungPflicht .oeffentlicheVersteigerung .offen .vorVersteigerung = .offen ∧
    benachrichtigungPflicht .freihaendig .nein .vorVersteigerung = .nein ∧
    benachrichtigungPflicht .freihaendig .nein .nachVerkauf = .ja ∧ benachrichtigungPflicht .oeffentlicheVersteigerung .nein .nachVerkauf = .ja ∧
    benachrichtigungPflicht .freihaendig .ja .nachVerkauf = .nein ∧ benachrichtigungPflicht .freihaendig .offen .nachVerkauf = .offen := by decide

/-- § 373 Abs 5 Satz 2: Im Falle der Unterlassung ist der Verkäufer zum Schadenersatz verpflichtet, dem Grunde nach (nur, wenn die Benachrichtigung unterlassen wurde und nach Satz 1 und 3 geschuldet war).
    @key 10001702/p373/abs5/satz2 -/
def schadenersatzPflichtig (art : Verkaufsart) (untunlich : Wertung) (b : Benachrichtigung) (unterlassen : Bool) : Wertung :=
  if unterlassen then benachrichtigungPflicht art untunlich b else .nein

theorem schadenersatz_beispiele :
    schadenersatzPflichtig .oeffentlicheVersteigerung .nein .vorVersteigerung true = .ja ∧
    schadenersatzPflichtig .oeffentlicheVersteigerung .nein .vorVersteigerung false = .nein ∧
    schadenersatzPflichtig .oeffentlicheVersteigerung .ja .vorVersteigerung true = .nein ∧
    schadenersatzPflichtig .oeffentlicheVersteigerung .offen .nachVerkauf true = .offen ∧
    schadenersatzPflichtig .freihaendig .nein .vorVersteigerung true = .nein := by decide

/-- § 374: Die Befugnisse, die dem Verkäufer nach anderen Bestimmungen zustehen, werden durch § 373 nicht berührt; er ist befugt, wenn § 373 oder eine andere Bestimmung die Befugnis gibt.
    @key 10001702/p374/t1 -/
def verkaeuferBefugt (nachPara373 nachAnderenBestimmungen : Wertung) : Wertung := Wertung.oder nachPara373 nachAnderenBestimmungen

theorem andere_befugnisse_unberuehrt :
    verkaeuferBefugt .nein .ja = .ja ∧ verkaeuferBefugt .ja .nein = .ja ∧ verkaeuferBefugt .nein .nein = .nein ∧
    verkaeuferBefugt .nein .offen = .offen ∧ verkaeuferBefugt .offen .ja = .ja := by decide

end AustrianLawLean.UGB.Warenkauf
