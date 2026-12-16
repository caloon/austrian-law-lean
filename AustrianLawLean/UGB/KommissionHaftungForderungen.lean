import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Maengelruege
import AustrianLawLean.UGB.RuegeAliudAufbewahrung
import AustrianLawLean.UGB.Warenkauf

/-!
# Kommission: Verfügung über das Gut, Haftung für das Gut, Rüge, Forderungen aus dem Ausführungsgeschäft, Kredit, Delkredere (§§ 389 bis 394 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 389 (`NOR40070007`), § 390 (`NOR40070008`), § 391 (`NOR40070009`), § 392 (`NOR40070010`), § 393 (`NOR40070011`), § 394 (`NOR40070012`).

Viertes Buch, Dritter Abschnitt „Kommissionsgeschäft“. Modelliert ist, dass der Kommissionär die Rechte des Verkäufers nach § 373 hat, wenn der Kommittent über das Gut nicht verfügt, obwohl er dazu verpflichtet ist (§ 389), seine Verantwortung für Verlust und Beschädigung des Gutes und für die unterlassene Versicherung (§ 390), die Untersuchungs- und Rügepflicht des Kommittenten bei der Einkaufskommission mit der Aufbewahrung und dem Notverkauf nach den §§ 377 bis 379 und dem unberührten Anspruch auf Abtretung (§ 391), wem die Forderungen aus dem Ausführungsgeschäft zustehen (§ 392), die eigene Gefahr bei Vorschuss und Kredit ohne Zustimmung, die Stundung nach Ortsgebrauch und die Zahlungspflicht bei unbefugtem Verkauf auf Kredit (§ 393) und das Einstehen für den Dritten (Delkredere) mit der Delkredereprovision (§ 394). Beträge sind ganze Cent. Die Rüge selbst rechnet `Maengelruege`, die Aufbewahrung und den Notverkauf `RuegeAliudAufbewahrung`, die Verkaufsvorschriften des § 373 `Warenkauf`; hier werden sie angewendet, nicht nachgebaut. Die Gewährleistungs- und Schadenersatzansprüche nach dem ABGB stehen in `ABGB.GewaehrleistungFaelle` und `ABGB.MangelSchadenersatz`.

Zitate:
* **§ 389 UGB:**
  * § 389: „Unterläßt der Kommittent über das Gut zu verfügen, obwohl er dazu nach Lage der Sache verpflichtet ist, so hat der Kommissionär die nach § 373 dem Verkäufer zustehenden Rechte.“
* **§ 390 UGB:**
  * § 390 Abs 1: „Der Kommissionär ist für den Verlust und die Beschädigung des in seiner Verwahrung befindlichen Gutes verantwortlich, es sei denn, daß der Verlust oder die Beschädigung auf Umständen beruht, die durch die Sorgfalt eines ordentlichen Unternehmers nicht abgewendet werden konnten.“
  * § 390 Abs 2: „Der Kommissionär ist wegen der Unterlassung der Versicherung des Gutes nur verantwortlich, wenn er von dem Kommittenten angewiesen war, die Versicherung zu bewirken.“
* **§ 391 UGB:**
  * § 391 Satz 1: „Ist eine Einkaufskommission erteilt, die für beide Teile ein unternehmensbezogenes Geschäft ist, so finden in Bezug auf die Verpflichtung des Kommittenten, das Gut zu untersuchen und dem Kommissionär von den entdeckten Mängeln Anzeige zu machen, sowie in Bezug auf die Sorge für die Aufbewahrung des beanstandeten Gutes und auf den Verkauf bei drohendem Verderbe die für den Käufer geltenden Vorschriften der §§ 377 bis 379 entsprechende Anwendung.“
  * § 391 Satz 2: „Der Anspruch des Kommittenten auf Abtretung der Rechte, die dem Kommissionär gegen den Dritten zustehen, von welchem er das Gut für Rechnung des Kommittenten gekauft hat, wird durch eine verspätete Anzeige des Mangels nicht berührt.“
* **§ 392 UGB:**
  * § 392 Abs 1: „Forderungen aus einem Geschäfte, das der Kommissionär abgeschlossen hat, kann der Kommittent dem Schuldner gegenüber erst nach der Abtretung geltend machen.“
  * § 392 Abs 2: „Jedoch gelten solche Forderungen, auch wenn sie nicht abgetreten sind, im Verhältnisse zwischen dem Kommittenten und dem Kommissionär oder dessen Gläubigern als Forderungen des Kommittenten.“
* **§ 393 UGB:**
  * § 393 Abs 1: „Wird von dem Kommissionär ohne Zustimmung des Kommittenten einem Dritten ein Vorschuß geleistet oder Kredit gewährt, so handelt der Kommissionär auf eigene Gefahr.“
  * § 393 Abs 2: „Soweit am Ort des Geschäfts nach den im Geschäftsverkehr geltenden Gewohnheiten und Gebräuchen die Stundung des Kaufpreises üblich ist, ist mangels einer anderen Bestimmung des Kommittenten auch der Kommissionär dazu berechtigt.“
  * § 393 Abs 3 Satz 1: „Verkauft der Kommissionär unbefugt auf Kredit, so ist er verpflichtet, dem Kommittenten sofort als Schuldner des Kaufpreises die Zahlung zu leisten.“
  * § 393 Abs 3 Satz 2: „Wäre beim Verkaufe gegen bar der Preis geringer gewesen, so hat der Kommissionär nur den geringeren Preis und, wenn dieser niedriger ist als der ihm gesetzte Preis, auch den Unterschied nach § 386 zu vergüten.“
* **§ 394 UGB:**
  * § 394 Abs 1: „Der Kommissionär hat für die Erfüllung der Verbindlichkeit des Dritten, mit dem er das Geschäft für Rechnung des Kommittenten abschließt, einzustehen, wenn dies von ihm übernommen oder am Orte seiner Niederlassung üblich ist.“
  * § 394 Abs 2 Satz 1: „Der Kommissionär, der für den Dritten einzustehen hat, ist dem Kommittenten für die Erfüllung im Zeitpunkte des Verfalls unmittelbar insoweit verhaftet, als die Erfüllung aus dem Vertragsverhältnisse gefordert werden kann.“
  * § 394 Abs 2 Satz 2: „Er kann eine besondere Vergütung (Delkredereprovision) beanspruchen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 389 bis § 394 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. **Keine Rechtssätze gefunden** (0 Treffer heißt nur: unter „UGB §389“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze gefunden).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 389 sagt, der Kommissionär habe „die nach § 373 dem Verkäufer zustehenden Rechte“, wenn der Kommittent trotz Pflicht nicht über das Gut verfügt. Der Annahmeverzug des Käufers (§ 373 Abs 1) entspricht der Unterlassung der Verfügung; das Modell setzt sie als Verzug ein (`verfuegungsverzug`). Wann der Kommittent „nach Lage der Sache“ verpflichtet ist, ist eine Wertung.
* § 393 Abs 1 lässt den Kommissionär ohne Zustimmung „auf eigene Gefahr“ handeln, Abs 2 gibt ihm die Stundung nach Ortsgebrauch („berechtigt“). Ob Abs 2 eine Ausnahme von Abs 1 ist, sagt der Text nicht; das Modell lässt es `offen` (`eigeneGefahr`: nach dem Wortlaut von Abs 1 `ja`, mit dem Vorrang des Abs 2 `nein`).
* § 393 Abs 3 Satz 2 spricht vom „Unterschied nach § 386“; das Modell rechnet den Unterschied zwischen dem gesetzten Preis und dem Barpreis. Damit kann die Zahlung den Kreditkaufpreis übersteigen (`zahlung_kann_kaufpreis_uebersteigen`), wenn der gesetzte Preis höher ist.
* § 394 Abs 2 Satz 1 bindet die Haftung an den „Zeitpunkt des Verfalls“ und an die Forderbarkeit aus dem Vertragsverhältnis, ohne zu sagen, was vor dem Verfall gilt; das Modell lässt es `offen`.
* § 392 Abs 1 sagt, der Kommittent könne Forderungen dem Schuldner gegenüber „erst nach der Abtretung“ geltend machen: eine notwendige Bedingung. Das Modell sagt ohne Abtretung `nein`, mit Abtretung nicht `ja`, sondern `offen` (`kommittentKannSchuldnerInAnspruchNehmen`), weil die übrigen Voraussetzungen der Forderung nicht zum Text gehören.
* § 391 Satz 1 setzt eine Einkaufskommission voraus, die „für beide Teile ein unternehmensbezogenes Geschäft ist“; das Modell führt das als die Eingabe `Kauf.beideUnternehmer` von `Maengelruege`.

## Befunde

* **Verfügungsverzug (`verfuegung_beispiele`, `ohne_verfuegungsverzug_keine_rechte`):** Unterlässt der Kommittent die Verfügung trotz Pflicht, hat der Kommissionär Hinterlegung und Selbsthilfeverkauf wie der Verkäufer; ohne Verzug ist keiner dieser Wege nach § 373 eröffnet.
* **Haftung für das Gut (`verantwortung_beispiele`):** Der Kommissionär verantwortet Verlust und Beschädigung des verwahrten Gutes, es sei denn, sie waren trotz der Sorgfalt eines ordentlichen Unternehmers nicht abzuwenden; für die Versicherung nur, wenn er angewiesen war.
* **Rüge des Kommittenten (`kommittent_ruege_beispiele`, `abtretung_egal`):** Bei der Einkaufskommission zwischen Unternehmern gilt die Rüge wie beim Käufer; die Abtretung der Rechte gegen den Dritten wird von einer verspäteten Anzeige nicht berührt.
* **Forderungen (`forderungen_beispiele`):** Der Kommittent kann den Schuldner erst nach der Abtretung in Anspruch nehmen (ohne Abtretung `nein`, mit Abtretung `offen`: nur notwendige Bedingung); im Verhältnis zum Kommissionär und dessen Gläubigern gelten die Forderungen auch ohne Abtretung als seine.
* **Kredit (`kredit_beispiele`, `zahlung_beispiele`, `zahlung_kann_kaufpreis_uebersteigen`):** Bei unbefugtem Verkauf auf Kredit zahlt der Kommissionär den Kaufpreis; wäre der Barpreis geringer gewesen, nur diesen und, wenn er unter dem gesetzten Preis liegt, den Unterschied dazu.
* **Delkredere (`delkredere_beispiele`, `haftung_beispiele`, `hinterlegung_selbsthilfe_wie_373`, `selbsthilfe_beispiele_kommissionaer`):** Einstehen muss er bei Übernahme oder Ortsgebrauch; die Haftung beginnt im Verfall (am Tag des Verfalls und danach, davor offen) und reicht nur, soweit die Erfüllung forderbar ist; dann gebührt die Delkredereprovision.

**Annahmen:**
* Beträge sind ganze Cent; Zeitpunkte sind Kalendertage (Datum); „unverzüglich“, „Ortsgebrauch“ und „nach Lage der Sache verpflichtet“ sind Wertungen der Eingabe.
* Der „Unterschied nach § 386“ ist die Differenz zwischen gesetztem Preis und Barpreis (Annahme, siehe Wortlautfragen).

## Nicht modelliert

* Die Rechnung des Selbsthilfeverkaufs und die Haftung für das Gut nach den allgemeinen Vorschriften (Verwahrung); die Höhe eines Schadens (nur dem Grunde nach).
* Die Zession selbst (ABGB-Vorschriften über die Abtretung): § 392 sagt nur, dass erst nach der Abtretung geltend gemacht werden kann.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 389 bis 394 UGB | `ohne_verfuegungsverzug_keine_rechte`, `kommittent_ruege_beispiele`, `abtretung_beispiele`, `abtretung_egal`, `forderungen_beispiele`, `zahlung_beispiele`, `zahlung_kann_kaufpreis_uebersteigen`, `haftung_beispiele`

namespace AustrianLawLean.UGB.KommissionHaftungForderungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Warenkauf (Ort Verkaufsart)
open AustrianLawLean.UGB.Maengelruege (Kauf)

/-- § 389: Der Kommittent unterlässt die Verfügung über das Gut, obwohl er dazu nach Lage der Sache verpflichtet ist (Wertung): er ist dann wie der säumige Käufer des § 373.
    @key 10001702/p389/t1 -/
def verfuegungsverzug (verfuegungUnterlassen : Bool) (nachLageDerSacheVerpflichtet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool verfuegungUnterlassen) nachLageDerSacheVerpflichtet

/-- § 389: Der Kommissionär darf das Gut wie der Verkäufer nach § 373 Abs 1 hinterlegen.
    @key 10001702/p389/t1 -/
def hinterlegungBefugt (verzug : Wertung) (ort : Ort) : Wertung := Warenkauf.hinterlegungBefugt verzug ort

/-- § 389: Der Kommissionär darf das Gut wie der Verkäufer nach § 373 Abs 2 durch Selbsthilfeverkauf verwerten.
    @key 10001702/p389/t1 -/
def selbsthilfeBefugt (verzug befugterUnternehmer androhung : Wertung) (art : Verkaufsart) (hatBoersenOderMarktpreis zumLaufendenPreis : Bool) : Wertung :=
  Warenkauf.selbsthilfeBefugt verzug befugterUnternehmer androhung art hatBoersenOderMarktpreis zumLaufendenPreis

theorem verfuegung_beispiele :
    verfuegungsverzug true .ja = .ja ∧ verfuegungsverzug true .nein = .nein ∧ verfuegungsverzug false .ja = .nein ∧
    verfuegungsverzug true .offen = .offen ∧
    hinterlegungBefugt (verfuegungsverzug true .ja) .oeffentlichesLagerhaus = .ja ∧
    selbsthilfeBefugt (verfuegungsverzug true .ja) .ja .ja .oeffentlicheVersteigerung false false = .ja ∧
    selbsthilfeBefugt (verfuegungsverzug true .offen) .ja .ja .oeffentlicheVersteigerung false false = .offen := by decide

/-- Ohne Unterlassung der Verfügung stehen dem Kommissionär die Wege nach § 373 nicht offen. -/
theorem ohne_verfuegungsverzug_keine_rechte (p b a : Wertung) (art : Verkaufsart) (m l : Bool) :
    hinterlegungBefugt (verfuegungsverzug false p) (.oeffentlichesLagerhaus) = .nein ∧
    selbsthilfeBefugt (verfuegungsverzug false p) b a art m l = .nein := by
  have h : verfuegungsverzug false p = .nein := rfl
  refine ⟨by rw [h]; rfl, ?_⟩
  unfold selbsthilfeBefugt
  rw [h]
  exact Warenkauf.selbsthilfe_ohne_verzug_nein b a art m l

/-- § 390 Abs 1: Der Kommissionär ist für Verlust und Beschädigung des in seiner Verwahrung befindlichen Gutes verantwortlich, es sei denn, der Verlust beruht auf Umständen, die durch die Sorgfalt eines ordentlichen Unternehmers nicht abgewendet werden konnten (Wertung). Befindet sich das Gut nicht in seiner Verwahrung oder gibt es keinen Verlust, sagt Abs 1 nichts (`offen`).
    @key 10001702/p390/abs1 -/
def verantwortlichAbs1 (inVerwahrung verlustOderBeschaedigung : Bool) (nichtAbwendbarBeiSorgfalt : Wertung) : Wertung :=
  if inVerwahrung && verlustOderBeschaedigung then Wertung.nicht nichtAbwendbarBeiSorgfalt else .offen

/-- § 390 Abs 2: Wegen der Unterlassung der Versicherung ist der Kommissionär nur verantwortlich, wenn er angewiesen war, sie zu bewirken: ohne Anweisung `nein`; mit Anweisung hängt es an den übrigen Voraussetzungen der Verantwortung (`offen`).
    @key 10001702/p390/abs2 -/
def verantwortlichFuerUnterlasseneVersicherung (angewiesen : Bool) : Wertung :=
  if angewiesen then .offen else .nein

theorem verantwortung_beispiele :
    verantwortlichAbs1 true true .nein = .ja ∧ verantwortlichAbs1 true true .ja = .nein ∧ verantwortlichAbs1 true true .offen = .offen ∧
    verantwortlichAbs1 false true .nein = .offen ∧ verantwortlichAbs1 true false .nein = .offen ∧
    verantwortlichFuerUnterlasseneVersicherung false = .nein ∧ verantwortlichFuerUnterlasseneVersicherung true = .offen := by decide

/-- § 391 Satz 1: Bei einer Einkaufskommission, die für beide Teile ein unternehmensbezogenes Geschäft ist, gelten für die Untersuchung und Anzeige der Mängel durch den Kommittenten die Vorschriften für den Käufer (§ 377, `Maengelruege.folge`); bei einer anderen Kommission sagt § 391 nichts (`none`).
    @key 10001702/p391/t1/satz1 -/
def folgeKommittent (einkaufskommission : Bool) (k : Kauf) (tageBisAbsendung frist : Nat) : Option Maengelruege.Folge :=
  if einkaufskommission then some (Maengelruege.folge k tageBisAbsendung frist) else none

/-- § 391 Satz 1: Für die Aufbewahrung des beanstandeten Gutes gilt § 379 Abs 1 entsprechend.
    @key 10001702/p391/t1/satz1 -/
def aufbewahrungspflichtKommittent (einkaufskommission : Bool) (l : RuegeAliudAufbewahrung.Lage) : Option Bool :=
  if einkaufskommission then RuegeAliudAufbewahrung.aufbewahrungspflicht l else none

/-- § 391 Satz 1: Für den Verkauf bei drohendem Verderb gilt § 379 Abs 2 entsprechend.
    @key 10001702/p391/t1/satz1 -/
def notverkaufKommittent (einkaufskommission : Bool) (l : RuegeAliudAufbewahrung.Lage) (verderbUndGefahrImVerzug : Bool) (befugterUnternehmer : Wertung)
    (art : Verkaufsart) (hatBoersenOderMarktpreis zumLaufendenPreis : Bool) : Option Wertung :=
  if einkaufskommission then
    some (RuegeAliudAufbewahrung.notverkaufBefugt l verderbUndGefahrImVerzug befugterUnternehmer art hatBoersenOderMarktpreis zumLaufendenPreis)
  else none

/-- § 391 Satz 2: Der Anspruch des Kommittenten auf Abtretung der Rechte gegen den Dritten, von dem das Gut gekauft wurde, wird durch eine verspätete Anzeige des Mangels nicht berührt: Er besteht, wie er ohne die Verspätung bestünde.
    @key 10001702/p391/t1/satz2 -/
def abtretungsanspruch (_anzeigeRechtzeitig : Bool) (bestuendeOhneVerspaetung : Wertung) : Wertung := bestuendeOhneVerspaetung

/-- Der Kauf eines Unternehmers ohne Vorsatz des Verkäufers (Muster). -/
def musterKauf : Kauf := { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein }

theorem kommittent_ruege_beispiele :
    folgeKommittent true musterKauf 14 14 = some .ansprueche_erhalten ∧ folgeKommittent true musterKauf 15 14 = some .ansprueche_verloren ∧
    folgeKommittent false musterKauf 15 14 = none ∧
    folgeKommittent true { beideUnternehmer := false } 15 14 = some .keineRuegeobliegenheit ∧
    aufbewahrungspflichtKommittent true ⟨true, true, true⟩ = some true ∧ aufbewahrungspflichtKommittent false ⟨true, true, true⟩ = none ∧
    aufbewahrungspflichtKommittent true ⟨true, false, true⟩ = none ∧
    notverkaufKommittent true ⟨true, true, true⟩ true .ja .oeffentlicheVersteigerung false false = some .ja ∧
    notverkaufKommittent false ⟨true, true, true⟩ true .ja .oeffentlicheVersteigerung false false = none ∧
    notverkaufKommittent true ⟨true, true, true⟩ true .ja .freihaendig true true = some .ja ∧
    notverkaufKommittent true ⟨true, true, true⟩ true .ja .freihaendig false true = some .nein ∧
    notverkaufKommittent true ⟨true, true, true⟩ true .ja .freihaendig true false = some .nein := by decide

/-- Hinterlegung und Selbsthilfeverkauf des Kommissionärs sind die des Verkäufers nach § 373: dieselbe Wertung für jede Eingabe. -/
theorem hinterlegung_selbsthilfe_wie_373 (v b a : Wertung) (o : Ort) (art : Verkaufsart) (m l : Bool) :
    hinterlegungBefugt v o = Warenkauf.hinterlegungBefugt v o ∧
    selbsthilfeBefugt v b a art m l = Warenkauf.selbsthilfeBefugt v b a art m l := ⟨rfl, rfl⟩

theorem selbsthilfe_beispiele_kommissionaer :
    selbsthilfeBefugt .ja .ja .ja .freihaendig true true = .ja ∧ selbsthilfeBefugt .ja .ja .ja .freihaendig false true = .nein ∧
    selbsthilfeBefugt .ja .ja .ja .freihaendig true false = .nein ∧ selbsthilfeBefugt .ja .ja .ja .oeffentlicheVersteigerung false false = .ja ∧
    selbsthilfeBefugt .ja .nein .ja .oeffentlicheVersteigerung false false = .nein := by decide

theorem abtretung_beispiele :
    abtretungsanspruch false .ja = .ja ∧ abtretungsanspruch true .nein = .nein ∧ abtretungsanspruch false .offen = .offen := by decide

/-- Ob die Anzeige rechtzeitig war, ändert am Abtretungsanspruch nichts. -/
theorem abtretung_egal (w : Wertung) :
    abtretungsanspruch true w = abtretungsanspruch false w := rfl

/-- § 392 Abs 1: Der Kommittent kann Forderungen aus dem Geschäft, das der Kommissionär abgeschlossen hat, dem Schuldner gegenüber „erst nach der Abtretung“ geltend machen: ohne Abtretung `nein`; mit Abtretung `offen`, denn die Abtretung ist nur eine notwendige, keine hinreichende Bedingung (wie § 390 Abs 2).
    @key 10001702/p392/abs1 -/
def kommittentKannSchuldnerInAnspruchNehmen (abgetreten : Bool) : Wertung :=
  if abgetreten then .offen else .nein

/-- Das Verhältnis, in dem die Forderung aus dem Ausführungsgeschäft zugeordnet wird. -/
inductive Verhaeltnis where
  /-- Zum Schuldner (dem Dritten). -/
  | zumSchuldner
  /-- Zwischen Kommittent und Kommissionär. -/
  | kommittentUndKommissionaer
  /-- Zu den Gläubigern des Kommissionärs. -/
  | glaeubigerDesKommissionaers
  deriving DecidableEq, Repr

/-- § 392 Abs 2: Im Verhältnis zwischen dem Kommittenten und dem Kommissionär oder dessen Gläubigern gelten solche Forderungen, auch wenn sie nicht abgetreten sind, als Forderungen des Kommittenten (`some true`); gegenüber dem Schuldner sagt Abs 2 nichts (`none`, dort gilt Abs 1).
    @key 10001702/p392/abs2 -/
def giltAlsForderungDesKommittenten : Verhaeltnis → Option Bool
  | .zumSchuldner => none
  | .kommittentUndKommissionaer => some true
  | .glaeubigerDesKommissionaers => some true

theorem forderungen_beispiele :
    kommittentKannSchuldnerInAnspruchNehmen false = .nein ∧ kommittentKannSchuldnerInAnspruchNehmen true = .offen ∧
    giltAlsForderungDesKommittenten .zumSchuldner = none ∧ giltAlsForderungDesKommittenten .kommittentUndKommissionaer = some true ∧
    giltAlsForderungDesKommittenten .glaeubigerDesKommissionaers = some true := by decide

/-- § 393 Abs 2: Soweit am Ort des Geschäfts die Stundung des Kaufpreises nach den Gewohnheiten und Gebräuchen üblich ist, ist mangels einer anderen Bestimmung des Kommittenten auch der Kommissionär dazu berechtigt: `ja` bei Üblichkeit ohne andere Bestimmung; hat der Kommittent anders bestimmt, gibt Abs 2 keine Berechtigung (`offen`).
    @key 10001702/p393/abs2 -/
def stundungBefugtNachAbs2 (ortsueblich : Wertung) (andereBestimmungDesKommittenten : Bool) : Wertung :=
  if andereBestimmungDesKommittenten then .offen else ortsueblich

/-- § 393 Abs 1: Wird ohne Zustimmung des Kommittenten einem Dritten ein Vorschuss geleistet oder Kredit gewährt, handelt der Kommissionär auf eigene Gefahr. Ob die Berechtigung nach Abs 2 daran etwas ändert, sagt der Text nicht: Ist die Stundung nach Abs 2 nicht befugt (`nein`), gilt Abs 1 (`ja`); sonst ist es offen. Mit Zustimmung sagt Abs 1 nichts (`offen`).
    @key 10001702/p393/abs1 -/
def eigeneGefahr (zustimmungDesKommittenten : Bool) (stundungBefugtAbs2 : Wertung) : Wertung :=
  if zustimmungDesKommittenten then .offen
  else match stundungBefugtAbs2 with
    | .nein => .ja
    | _ => .offen

/-- § 393 Abs 3 Satz 1 und 2: Verkauft der Kommissionär unbefugt auf Kredit, zahlt er dem Kommittenten sofort als Schuldner den Kaufpreis; wäre beim Verkauf gegen bar der Preis geringer gewesen, nur den geringeren Preis und, wenn dieser niedriger ist als der gesetzte Preis, auch den Unterschied (gesetzter Preis minus Barpreis). Ist der Verkauf befugt, sagt Abs 3 nichts (`none`).
    @key 10001702/p393/abs3/satz1, 10001702/p393/abs3/satz2 -/
def zahlungAbs3 (unbefugtAufKredit : Bool) (kaufpreis barpreis gesetzterPreis : Nat) : Option Nat :=
  if !unbefugtAufKredit then none
  else if barpreis < kaufpreis then
    some (barpreis + (if barpreis < gesetzterPreis then gesetzterPreis - barpreis else 0))
  else some kaufpreis

theorem kredit_beispiele :
    stundungBefugtNachAbs2 .ja false = .ja ∧ stundungBefugtNachAbs2 .ja true = .offen ∧ stundungBefugtNachAbs2 .nein false = .nein ∧
    stundungBefugtNachAbs2 .offen false = .offen ∧
    eigeneGefahr false .nein = .ja ∧ eigeneGefahr false .ja = .offen ∧ eigeneGefahr false .offen = .offen ∧ eigeneGefahr true .nein = .offen := by decide

theorem zahlung_beispiele :
    zahlungAbs3 true 100 100 90 = some 100 ∧ zahlungAbs3 true 100 99 90 = some 99 ∧ zahlungAbs3 true 100 99 99 = some 99 ∧
    zahlungAbs3 true 100 99 100 = some 100 ∧ zahlungAbs3 true 100 99 101 = some 101 ∧ zahlungAbs3 true 100 101 150 = some 100 ∧
    zahlungAbs3 false 100 90 120 = none ∧ zahlungAbs3 true 100 100 150 = some 100 := by decide

/-- Mit einem gesetzten Preis über dem Kreditkaufpreis kann die Zahlung den Kaufpreis übersteigen (Wortlaut, siehe Wortlautfragen). -/
theorem zahlung_kann_kaufpreis_uebersteigen :
    zahlungAbs3 true 100 90 120 = some 120 ∧ 100 < 120 := by decide

/-- § 394 Abs 1: Der Kommissionär hat für die Erfüllung der Verbindlichkeit des Dritten einzustehen, wenn dies von ihm übernommen oder am Orte seiner Niederlassung üblich ist: `ja` bei Übernahme oder Üblichkeit; sonst sagt § 394 nichts (`offen`).
    @key 10001702/p394/abs1 -/
def einstehenspflicht (uebernommen : Bool) (amNiederlassungsortUeblich : Wertung) : Wertung :=
  if uebernommen then .ja
  else match amNiederlassungsortUeblich with
    | .ja => .ja
    | _ => .offen

/-- § 394 Abs 2 Satz 1: Der Kommissionär, der einzustehen hat, ist dem Kommittenten für die Erfüllung im Zeitpunkt des Verfalls unmittelbar verhaftet: am Tag des Verfalls und danach; davor sagt der Satz nichts (`offen`).
    @key 10001702/p394/abs2/satz1 -/
def unmittelbarVerhaftet (einstehen : Wertung) (verfall tag : Datum) : Wertung :=
  if Datum.le verfall tag then einstehen else .offen

/-- § 394 Abs 2 Satz 1: Er haftet insoweit, als die Erfüllung aus dem Vertragsverhältnis gefordert werden kann: höchstens den forderbaren Betrag, und nur den nicht erfüllten Teil.
    @key 10001702/p394/abs2/satz1 -/
def haftungsumfang (forderbarAusVertrag nichtErfuellt : Nat) : Nat := min forderbarAusVertrag nichtErfuellt

/-- § 394 Abs 2 Satz 2: Der Kommissionär, der einzustehen hat, kann eine besondere Vergütung (Delkredereprovision) beanspruchen (`some true`); sonst sagt der Satz nichts (`none`).
    @key 10001702/p394/abs2/satz2 -/
def delkredereprovisionAnspruch (einstehen : Wertung) : Option Bool :=
  match einstehen with
  | .ja => some true
  | _ => none

theorem delkredere_beispiele :
    einstehenspflicht true .nein = .ja ∧ einstehenspflicht false .ja = .ja ∧ einstehenspflicht false .nein = .offen ∧
    einstehenspflicht false .offen = .offen ∧ einstehenspflicht true .offen = .ja ∧
    delkredereprovisionAnspruch .ja = some true ∧ delkredereprovisionAnspruch .nein = none ∧ delkredereprovisionAnspruch .offen = none := by decide

/-- Grenzfälle (§ 394 Abs 2 Satz 1, beidseitig): Verfall am 15. 3. 2027: am Vortag offen, am Verfalltag und danach verhaftet; der Umfang ist der kleinere der beiden Beträge. -/
theorem haftung_beispiele :
    unmittelbarVerhaftet .ja ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧ unmittelbarVerhaftet .ja ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    unmittelbarVerhaftet .ja ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ = .ja ∧ unmittelbarVerhaftet .nein ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .nein ∧
    unmittelbarVerhaftet .offen ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .offen ∧
    haftungsumfang 100 80 = 80 ∧ haftungsumfang 80 100 = 80 ∧ haftungsumfang 100 100 = 100 := by decide

end AustrianLawLean.UGB.KommissionHaftungForderungen
