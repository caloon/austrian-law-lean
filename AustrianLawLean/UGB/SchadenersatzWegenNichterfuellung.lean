import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Warenkauf

/-!
# Schadenersatz wegen Nichterfüllung beim Warenkauf unter Unternehmern: Preisunterschied und Deckungsgeschäft (§ 376 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 376 (`NOR40069981`).

Viertes Buch, Zweiter Abschnitt „Warenkauf“. Modelliert ist, wie bei Schadenersatz wegen Nichterfüllung der Schaden einer Ware mit Börsen- oder Marktpreis berechnet werden kann: als Unterschied zwischen Kaufpreis und Börsen- oder Marktpreis zur Zeit und am Orte der geschuldeten Leistung (Abs 1), oder aus dem Ergebnis eines anderweitigen Verkaufs oder Kaufs (Deckungsgeschäft), das nur unter den Voraussetzungen des Abs 2 zugrunde gelegt werden kann (sofort nach Ablauf der Leistungszeit, bei freihändigem Geschäft durch einen befugten Unternehmer zum laufenden Preis), dazu die Mitbieten-Regel bei öffentlicher Versteigerung (Abs 3 Satz 1, Verweis auf § 373 Abs 4, im Modul `Warenkauf.darfMitbieten`) und die Pflicht zur unverzüglichen Benachrichtigung des Schuldners mit Schadenersatz bei Unterlassung (Abs 3 Satz 2). Die Voraussetzungen des Schadenersatzanspruchs selbst (Verzug, Verschulden, Rücktritt) stehen im ABGB und in anderen Modulen und sind hier nur Voraussetzung („wird Schadenersatz wegen Nichterfüllung verlangt“). Wer Gläubiger ist (Verkäufer oder Käufer), ist eine Tatsache der Eingabe (`Rolle`). Die Unbestimmtheiten („sofort“, „befugter Unternehmer“, „laufender Preis“, „günstigeres Deckungsgeschäft“) sind `Wertung`-Eingaben; die Rechnung mit Kleene-Logik lässt Feststehendes Offenes schlagen.

Zitate:
* **§ 376 UGB:**
  * § 376 Abs 1: „Wird Schadenersatz wegen Nichterfüllung verlangt und hat die Ware einen Börsen- oder Marktpreis, so kann der Unterschied des Kaufpreises und des Börsen- oder Marktpreises zur Zeit und am Orte der geschuldeten Leistung gefordert werden.“
  * § 376 Abs 2 Satz 1: „Das Ergebnis eines anderweit vorgenommenen Verkaufs oder Kaufes kann, falls die Ware einen Börsen- oder Marktpreis hat, dem Ersatzanspruche nur zu Grunde gelegt werden, wenn der Verkauf oder Kauf sofort nach dem Ablaufe der bedungenen Leistungszeit oder Leistungsfrist bewirkt ist.“
  * § 376 Abs 2 Satz 2: „Der Verkauf oder Kauf muß, wenn er nicht in öffentlicher Versteigerung geschieht, durch einen zu solchen Verkäufen oder Käufen oder zu einer öffentlichen Versteigerung befugten Unternehmer zum laufenden Preise erfolgen.“
  * § 376 Abs 3 Satz 1: „Auf den Verkauf durch öffentliche Versteigerung findet die Vorschrift des § 373 Abs. 4 Anwendung.“
  * § 376 Abs 3 Satz 2: „Von dem Verkauf oder Kaufe hat der Gläubiger den Schuldner unverzüglich zu benachrichtigen; im Falle der Unterlassung ist er zum Schadenersatz verpflichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 376 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH.
* § 376, OGH **RS0018262** (`ECLI:AT:OGH0002:1980:RS0018262`, 1Ob525/80; 1Ob627/84; 1Ob666/84; 1Ob641/87; 7Ob550/90 (7Ob551/90); 8Ob38/90; 4Ob508/91; 4Ob41/95; 10Ob144/97t; 9Ob66/04b; 6Ob145/08d; 2Ob132/14x; 5Ob70/23i; 2023-10-19): »Bei der Pflicht des Gläubigers, ein günstigeres Deckungsgeschäft abzuschließen, handelt es sich um einen Fall der Schadensminderungspflicht.« Der Rechtssatz ordnet die Pflicht ein (Schadensminderung); das Modell wendet das als Lesart an (`anzusetzenderDeckungspreis`: der günstigere Preis, wenn ein günstigeres Deckungsgeschäft möglich war). Diese Anwendung geht über den Wortlaut des Rechtssatzes hinaus (**Anwendung**, nicht Rechtssatz).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (ein Rechtssatz, der den Wortlaut nicht berührt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 376 Abs 1 nennt „der Unterschied des Kaufpreises und des Börsen- oder Marktpreises“, ohne die Richtung zu sagen. Das Modell rechnet den Unterschied zugunsten des Gläubigers (Verkäufer: Kaufpreis minus Marktpreis; Käufer: Marktpreis minus Kaufpreis; `preisunterschied`); ein negativer Wert heißt: kein Schaden aus dem Preisunterschied. Das ist die Richtung eines Schadens, nicht ein Satz des Textes.
* § 376 Abs 2 Satz 1 verlangt, dass der Verkauf oder Kauf „sofort nach dem Ablaufe“ der Leistungszeit bewirkt wird, ohne Frist. Das Modell führt das als `Wertung` (Eingabe `sofortNachAblauf`), keine Tagesgrenze.
* § 376 Abs 2 sagt „nur zu Grunde gelegt werden, wenn“: eine notwendige Bedingung. Das Modell schließt bei einer fehlenden Bedingung aus (`nein`), sagt aber bei erfüllten Bedingungen nicht `ja`, sondern `offen` (`kannZugrundeGelegtWerden`): ob das Ergebnis dem Anspruch zugrunde liegt, hängt weiter an der Schadensberechnung.
* § 376 Abs 3 Satz 2 sieht die Benachrichtigung ohne Untunlichkeitsvorbehalt vor (anders als § 373 Abs 5 Satz 3, `Warenkauf.benachrichtigungPflicht`); das Modell kennt deshalb keine Ausnahme. Ob eine verspätete Benachrichtigung eine „Unterlassung“ ist, sagt der Text nicht (`verspaetet`: `offen`).

## Befunde

* **Unterschied nach Abs 1 (`preisunterschied_gegensaetzlich`, `schaden_abs1_beispiele`):** Der Unterschied ist für Verkäufer und Käufer gegensätzlich; ohne Börsen- oder Marktpreis sagt Abs 1 nichts (`none`).
* **Voraussetzungen des Deckungsgeschäfts (`abs2_beispiele`, `abs2_fehlende_bedingung_schliesst_aus`):** Eine fehlende Voraussetzung (nicht sofort, kein befugter Unternehmer bei freihändigem Geschäft) schließt aus; die öffentliche Versteigerung braucht den befugten Unternehmer und den laufenden Preis nicht (Satz 2); bei Ware ohne Börsen- oder Marktpreis sagt Abs 2 nichts.
* **Mitbieten (`mitbieten_wie_373`):** Verkäufer und Käufer dürfen bei der Versteigerung mitbieten, wie in § 373 Abs 4.
* **Benachrichtigung (`benachrichtigung_beispiele`):** Wer nicht benachrichtigt, ist dem Grunde nach ersatzpflichtig; wer unverzüglich benachrichtigt, nicht aus dieser Vorschrift.
* **Schadensminderung (`deckungspreis_beispiele`):** War ein günstigeres Deckungsgeschäft möglich, wird der günstigere Preis angesetzt; ist das offen, steht der anzusetzende Preis nicht fest (Anwendung des Rechtssatzes, Lesart).

**Annahmen:**
* Preise sind ganze Cent; Schaden ist als `Int` geführt (negativ: kein Schaden aus dem Preisunterschied).
* Ob Schadenersatz wegen Nichterfüllung verlangt wird, ist Voraussetzung (nicht modelliert); ebenso Verzug, Verschulden und die Höhe darüber hinaus (entgangener Gewinn: § 349 UGB, siehe `UnternehmensbezogeneGeschaefte`).

## Nicht modelliert

* Die Berechnung eines Schadens ohne Börsen- oder Marktpreis und ohne Deckungsgeschäft (konkrete Schadensberechnung nach ABGB, § 921 ABGB und folgende; Module `ABGB.MangelSchadenersatz`, `ABGB.Kauf`).
* Die öffentliche Versteigerung selbst (Ablauf, befugter Unternehmer, Androhung): siehe `Warenkauf` zu § 373.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 376 UGB, OGH RS0018262 | `preisunterschied_gegensaetzlich`, `abs2_fehlende_bedingung_schliesst_aus`, `mitbieten_wie_373`, `deckungspreis_beispiele`

namespace AustrianLawLean.UGB.SchadenersatzWegenNichterfuellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Warenkauf (Partei Verkaufsart)

/-- Der Gläubiger des Schadenersatzanspruchs wegen Nichterfüllung. -/
inductive Rolle where
  /-- Der Verkäufer ist Gläubiger (der Käufer erfüllt nicht). -/
  | verkaeufer
  /-- Der Käufer ist Gläubiger (der Verkäufer erfüllt nicht). -/
  | kaeufer
  deriving DecidableEq, Repr

/-- § 376 Abs 1: Der Unterschied des Kaufpreises und des Vergleichspreises (Börsen- oder Marktpreis zur Zeit und am Orte der geschuldeten Leistung; nach Abs 2 das Ergebnis des Deckungsgeschäfts), gerechnet zugunsten des Gläubigers: Verkäufer Kaufpreis minus Vergleichspreis, Käufer Vergleichspreis minus Kaufpreis (Annahme, siehe Wortlautfragen).
    @key 10001702/p376/abs1 -/
def preisunterschied (r : Rolle) (kaufpreis vergleichspreis : Nat) : Int :=
  match r with
  | .verkaeufer => (kaufpreis : Int) - vergleichspreis
  | .kaeufer => (vergleichspreis : Int) - kaufpreis

/-- § 376 Abs 1: Hat die Ware einen Börsen- oder Marktpreis, kann der Unterschied zwischen Kaufpreis und Börsen- oder Marktpreis zur Zeit und am Orte der geschuldeten Leistung gefordert werden; ohne Börsen- oder Marktpreis sagt Abs 1 nichts (`none`).
    @key 10001702/p376/abs1 -/
def schadenAbs1 (r : Rolle) (hatBoersenOderMarktpreis : Bool) (kaufpreis marktpreisZurLeistungszeitAmLeistungsort : Nat) : Option Int :=
  if hatBoersenOderMarktpreis then some (preisunterschied r kaufpreis marktpreisZurLeistungszeitAmLeistungsort) else none

/-- § 376 Abs 2 Satz 2: Der Verkauf oder Kauf muss, wenn er nicht in öffentlicher Versteigerung geschieht, durch einen befugten Unternehmer zum laufenden Preis erfolgen; bei öffentlicher Versteigerung verlangt der Satz das nicht.
    @key 10001702/p376/abs2/satz2 -/
def satz2Erfuellt (inOeffentlicherVersteigerung : Bool) (befugterUnternehmer zumLaufendenPreis : Wertung) : Wertung :=
  if inOeffentlicherVersteigerung then .ja else Wertung.und befugterUnternehmer zumLaufendenPreis

/-- § 376 Abs 2 Satz 1 und 2: Die Voraussetzungen, unter denen das Ergebnis eines anderweitigen Verkaufs oder Kaufes dem Ersatzanspruch zugrunde gelegt werden kann: sofort nach Ablauf der Leistungszeit oder Leistungsfrist bewirkt (Wertung) und Satz 2.
    @key 10001702/p376/abs2/satz1 -/
def abs2Erfuellt (sofortNachAblauf : Wertung) (inOeffentlicherVersteigerung : Bool) (befugterUnternehmer zumLaufendenPreis : Wertung) : Wertung :=
  Wertung.und sofortNachAblauf (satz2Erfuellt inOeffentlicherVersteigerung befugterUnternehmer zumLaufendenPreis)

/-- § 376 Abs 2 („nur zu Grunde gelegt werden, wenn“): Eine notwendige Bedingung. Fehlt eine, kann das Ergebnis nicht zugrunde gelegt werden (`nein`); sind alle erfüllt, steht das Zugrundelegen deshalb nicht fest (`offen`, nicht `ja`). Hat die Ware keinen Börsen- oder Marktpreis, sagt Abs 2 nichts (`offen`).
    @key 10001702/p376/abs2/satz1 -/
def kannZugrundeGelegtWerden (hatBoersenOderMarktpreis : Bool) (sofortNachAblauf : Wertung) (inOeffentlicherVersteigerung : Bool)
    (befugterUnternehmer zumLaufendenPreis : Wertung) : Wertung :=
  if hatBoersenOderMarktpreis then
    match abs2Erfuellt sofortNachAblauf inOeffentlicherVersteigerung befugterUnternehmer zumLaufendenPreis with
    | .nein => .nein
    | _ => .offen
  else .offen

/-- § 376 Abs 3 Satz 1: Auf den Verkauf durch öffentliche Versteigerung findet § 373 Abs 4 Anwendung: Verkäufer und Käufer können mitbieten, für andere sagt die Vorschrift nichts (`none`).
    @key 10001702/p376/abs3/satz1 -/
def darfMitbieten : Partei → Option Bool := Warenkauf.darfMitbieten Verkaufsart.oeffentlicheVersteigerung

/-- Wie der Gläubiger den Schuldner vom anderweitigen Verkauf oder Kauf benachrichtigt hat. -/
inductive Benachrichtigung where
  /-- Es wurde nicht benachrichtigt. -/
  | unterblieben
  /-- Es wurde benachrichtigt, aber nicht unverzüglich. -/
  | verspaetet
  /-- Es wurde unverzüglich benachrichtigt. -/
  | unverzueglich
  deriving DecidableEq, Repr

/-- § 376 Abs 3 Satz 2: Von dem Verkauf oder Kaufe hat der Gläubiger den Schuldner unverzüglich zu benachrichtigen; im Falle der Unterlassung ist er zum Schadenersatz verpflichtet (dem Grunde nach). Ob eine verspätete Benachrichtigung eine Unterlassung ist, sagt der Text nicht (`offen`); es gibt, anders als in § 373 Abs 5 Satz 3, keinen Vorbehalt der Untunlichkeit.
    @key 10001702/p376/abs3/satz2 -/
def ersatzpflichtWegenBenachrichtigung : Benachrichtigung → Wertung
  | .unterblieben => .ja
  | .verspaetet => .offen
  | .unverzueglich => .nein

/-- Anwendung des Rechtssatzes RS0018262 (Schadensminderungspflicht), nicht sein Wortlaut: Der anzusetzende Preis des Deckungsgeschäfts. War ein günstigeres Deckungsgeschäft möglich, wird der für den Gläubiger günstigere Preis angesetzt (Verkäufer: der höhere, Käufer: der niedrigere); war keines möglich, der tatsächliche; offen, wenn die Möglichkeit offen ist (`none`).
    @key 10001702/p376/abs2/satz1 -/
def anzusetzenderDeckungspreis (r : Rolle) (tatsaechlich moeglicherweiseGuenstiger : Nat) (guenstigeresMoeglich : Wertung) : Option Nat :=
  match guenstigeresMoeglich with
  | .nein => some tatsaechlich
  | .ja => some (match r with
      | .verkaeufer => max tatsaechlich moeglicherweiseGuenstiger
      | .kaeufer => min tatsaechlich moeglicherweiseGuenstiger)
  | .offen => none

/-- Beispiel: Der Gläubiger, ein Verkäufer, hat einen Kaufpreis von 1000 und einen Marktpreis von 900. -/
theorem schaden_abs1_beispiele :
    schadenAbs1 .verkaeufer true 1000 900 = some 100 ∧ schadenAbs1 .kaeufer true 1000 900 = some (-100) ∧
    schadenAbs1 .verkaeufer true 1000 1000 = some 0 ∧ schadenAbs1 .verkaeufer true 1000 1001 = some (-1) ∧
    schadenAbs1 .kaeufer true 1000 1001 = some 1 ∧ schadenAbs1 .verkaeufer false 1000 900 = none := by decide

/-- Der Unterschied ist für Verkäufer und Käufer gegensätzlich. -/
theorem preisunterschied_gegensaetzlich (k m : Nat) :
    preisunterschied .verkaeufer k m = - preisunterschied .kaeufer k m := by
  simp only [preisunterschied]; omega

/-- Grenzfälle (§ 376 Abs 2, beidseitig): Alle Voraussetzungen erfüllt: `offen`; eine fehlende (nicht sofort; kein befugter Unternehmer oder kein laufender Preis bei freihändigem Geschäft): `nein`; bei öffentlicher Versteigerung genügt „sofort“; ohne Börsen- oder Marktpreis `offen`. -/
theorem abs2_beispiele :
    kannZugrundeGelegtWerden true .ja false .ja .ja = .offen ∧
    kannZugrundeGelegtWerden true .nein false .ja .ja = .nein ∧
    kannZugrundeGelegtWerden true .ja false .nein .ja = .nein ∧
    kannZugrundeGelegtWerden true .ja false .ja .nein = .nein ∧
    kannZugrundeGelegtWerden true .ja true .nein .nein = .offen ∧
    kannZugrundeGelegtWerden true .nein true .ja .ja = .nein ∧
    kannZugrundeGelegtWerden true .offen false .ja .ja = .offen ∧
    abs2Erfuellt .ja false .ja .ja = .ja ∧ abs2Erfuellt .ja true .nein .nein = .ja ∧ abs2Erfuellt .ja false .offen .ja = .offen ∧
    kannZugrundeGelegtWerden false .nein false .nein .nein = .offen := by decide

/-- Eine fehlende Voraussetzung schließt das Zugrundelegen aus, auch wenn alles andere offen ist („feststehend schlägt offen“). -/
theorem abs2_fehlende_bedingung_schliesst_aus (b l : Wertung) (v : Bool) :
    kannZugrundeGelegtWerden true .nein v b l = .nein := by
  cases b <;> cases l <;> cases v <;> rfl

/-- Verkäufer und Käufer dürfen mitbieten, wie in § 373 Abs 4; für Dritte sagt die Vorschrift nichts. -/
theorem mitbieten_wie_373 :
    darfMitbieten .verkaeufer = some true ∧ darfMitbieten .kaeufer = some true ∧ darfMitbieten .dritter = none ∧
    (∀ p, darfMitbieten p = Warenkauf.darfMitbieten .oeffentlicheVersteigerung p) := by
  refine ⟨rfl, rfl, rfl, fun p => rfl⟩

theorem benachrichtigung_beispiele :
    ersatzpflichtWegenBenachrichtigung .unterblieben = .ja ∧ ersatzpflichtWegenBenachrichtigung .verspaetet = .offen ∧
    ersatzpflichtWegenBenachrichtigung .unverzueglich = .nein := by decide

/-- Grenzfälle der Schadensminderung (Anwendung von RS0018262): Verkäufer 900 tatsächlich, 950 möglich: 950; Käufer 900 tatsächlich, 850 möglich: 850; nicht möglich: 900; offen: kein Preis. Der günstigere Wert gilt auch am Rand (gleich). -/
theorem deckungspreis_beispiele :
    anzusetzenderDeckungspreis .verkaeufer 900 950 .ja = some 950 ∧ anzusetzenderDeckungspreis .verkaeufer 950 900 .ja = some 950 ∧
    anzusetzenderDeckungspreis .kaeufer 900 850 .ja = some 850 ∧ anzusetzenderDeckungspreis .kaeufer 850 900 .ja = some 850 ∧
    anzusetzenderDeckungspreis .verkaeufer 900 950 .nein = some 900 ∧ anzusetzenderDeckungspreis .kaeufer 900 850 .nein = some 900 ∧
    anzusetzenderDeckungspreis .verkaeufer 900 950 .offen = none ∧ anzusetzenderDeckungspreis .verkaeufer 900 900 .ja = some 900 := by decide

end AustrianLawLean.UGB.SchadenersatzWegenNichterfuellung
