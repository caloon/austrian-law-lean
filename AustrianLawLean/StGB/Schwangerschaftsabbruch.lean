import AustrianLawLean.StGB.Gefaehrdung

/-!
# Schwangerschaftsabbruch (§§ 96 bis 98 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 96 (`NOR40173624`), § 97 (`NOR40173625`), § 98 (`NOR12029641`). Strafrahmen und Ergebnistyp kommen aus `StGB.Gefaehrdung`, die Dreimonatsfrist nach § 68 und die Unmündigkeit (§ 74 Abs 1 Z 1) aus `StGB.Begriffsbestimmungen`; die Abgrenzung zu den Tötungsdelikten steht in `StGB.Toetung`.

Zitate:
* **§ 96 StGB:** „Wer mit Einwilligung der Schwangeren deren Schwangerschaft abbricht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen, begeht er die Tat gewerbsmäßig, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. … Ist der unmittelbare Täter kein Arzt, so ist er mit Freiheitsstrafe bis zu drei Jahren, begeht er die Tat gewerbsmäßig oder hat sie den Tod der Schwangeren zur Folge, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. … Eine Frau, die den Abbruch ihrer Schwangerschaft selbst vornimmt oder durch einen anderen zuläßt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 97 StGB:** „Die Tat ist nach § 96 nicht strafbar, … wenn der Schwangerschaftsabbruch innerhalb der ersten drei Monate nach Beginn der Schwangerschaft nach vorhergehender ärztlicher Beratung von einem Arzt vorgenommen wird; oder … wenn der Schwangerschaftsabbruch zur Abwendung einer nicht anders abwendbaren ernsten Gefahr für das Leben oder eines schweren Schadens für die körperliche oder seelische Gesundheit der Schwangeren erforderlich ist oder eine ernste Gefahr besteht, daß das Kind geistig oder körperlich schwer geschädigt sein werde, oder die Schwangere zur Zeit der Schwängerung unmündig gewesen ist und in allen diesen Fällen der Abbruch von einem Arzt vorgenommen wird; oder … wenn der Schwangerschaftsabbruch zur Rettung der Schwangeren aus einer unmittelbaren, nicht anders abwendbaren Lebensgefahr unter Umständen vorgenommen wird, unter denen ärztliche Hilfe nicht rechtzeitig zu erlangen ist. … Kein Arzt ist verpflichtet, einen Schwangerschaftsabbruch durchzuführen oder an ihm mitzuwirken, es sei denn, daß der Abbruch ohne Aufschub notwendig ist, um die Schwangere aus einer unmittelbar drohenden, nicht anders abwendbaren Lebensgefahr zu retten. Dies gilt auch für die in gesetzlich geregelten Gesundheitsberufen tätigen Personen. … Niemand darf wegen der Durchführung eines straflosen Schwangerschaftsabbruchs oder der Mitwirkung daran oder wegen der Weigerung, einen solchen Schwangerschaftsabbruch durchzuführen oder daran mitzuwirken, in welcher Art immer benachteiligt werden.“
* **§ 98 StGB:** „Wer ohne Einwilligung der Schwangeren deren Schwangerschaft abbricht, ist mit Freiheitsstrafe bis zu drei Jahren, hat die Tat den Tod der Schwangeren zur Folge, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. … Der Täter ist nach Abs. 1 nicht zu bestrafen, wenn der Schwangerschaftsabbruch zur Rettung der Schwangeren aus einer unmittelbaren, nicht anders abwendbaren Lebensgefahr unter Umständen vorgenommen wird, unter denen die Einwilligung der Schwangeren nicht rechtzeitig zu erlangen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 96 (6 Treffer), § 97 (3), § 98 (2). Nicht abgefragt: VwGH und VfGH.
* **§ 96, OGH RS0092223** (`ECLI:AT:OGH0002:1980:RS0092223`, 1980-04-23): »Einer einheitlichen Beurteilung aller zunächst gegen die Leibesfrucht und in der Folge gegen das neugeborene Kind gerichteten Tathandlung nur unter dem Gesichtspunkt der zuletzt verübten Kindestötung (Konsumtion) steht (schon) die Unterschiedlichkeit der Rechtsgüter entgegen.« Konkurrenzfrage, nicht modelliert.
* **§ 96:** RS0093584 (Tatbeitrag durch Überlassen der Wohnung) gelesen, Beteiligung ist nicht modelliert. RS0103806, RS0103810, RS0103808 sind Entscheidungen des deutschen Bundesgerichtshofs (Beginn der Geburt), RS0091980 betrifft das alte StG; gelesen, nicht übernommen.
* **§ 97, OGH RS0112109** (`ECLI:AT:OGH0002:1999:RS0112109`, 2007-12-11): »Die von der Schwangeren gewünschte Abtreibung ist nicht rechtswidrig, wenn die Voraussetzungen des § 97 Abs 1 Z 2 zweiter Fall StGB vorliegen.« Das Modell gibt für alle Fälle des § 97 Abs 1 nur den Ausgang `Ergebnis.nichtZuBestrafen` (Wortlaut „nicht strafbar“); zur Rechtswidrigkeit sagt es nichts. RS0112110 und RS0123136 (zivilrechtliche Folgen) gelesen.
* **§ 98, OGH RS0090193** (`ECLI:AT:OGH0002:1983:RS0090193`, 1986-09-24): »Zusammentreffen schwerer Nötigung (einer Schwangeren zur Veranlassung einer Abtreibung ihrer Leibesfrucht) mit einer Bestimmung von (vorsatzlosen) Dritten zur Abtreibung der Leibesfrucht gegen den (wahren) Willen der Schwangeren ist rechtlich möglich.« Im Modell ist die Einwilligung eine Wertung (`einwilligung`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 97 Abs 1 Z 1 sagt nicht, wann die Schwangerschaft beginnt; das Modell nimmt den Beginn als Eingabe (`beginn`) und rechnet die drei Monate nach § 68 (Annahme, `dreimonatsfrist_grenze`).
* § 96 Abs 2 nennt die Todesfolge nur für den Täter, der kein Arzt ist; für den Arzt (Abs 1) und die Schwangere (Abs 3) nennt § 96 keine Todesfolge. Das Modell folgt dem Wortlaut (`tod_nur_beim_nichtarzt`).
* § 97 Abs 1 befreit nur von der Strafbarkeit „nach § 96“; für den Abbruch ohne Einwilligung (§ 98) gilt nur dessen Abs 2. Das Modell folgt dem Wortlaut (`fristenloesung_nicht_ohne_einwilligung`).
* § 97 Abs 2 sagt nicht, wer sonst (außer Ärzten und Angehörigen der Gesundheitsberufe) zur Mitwirkung verpflichtet ist; das Modell lässt diese Frage offen (`none`).

## Befunde

* **Dreimonatsfrist (`dreimonatsfrist_grenze`):** Beginnt die Schwangerschaft am 15. Jänner, endet die Frist mit dem 15. April; ein ärztlicher Abbruch nach Beratung an diesem Tag ist nach § 96 nicht strafbar, am 16. April nicht mehr nach Z 1.
* **Rahmen (`rahmen_96`):** Der Arzt bis ein Jahr oder 720 Tagessätze, gewerbsmäßig bis drei Jahre; wer kein Arzt ist, bis drei Jahre, gewerbsmäßig oder mit Todesfolge sechs Monate bis fünf Jahre; die Schwangere selbst bis ein Jahr oder 720 Tagessätze.
* **Unmündig geschwängert (`unmuendig_bei_schwaengerung`):** War die Schwangere bei der Schwängerung dreizehn, ist der ärztliche Abbruch nach § 97 Abs 1 Z 2 auch nach drei Monaten nicht strafbar; war sie vierzehn, nicht nach diesem Fall.
* **Ohne Einwilligung (`fristenloesung_nicht_ohne_einwilligung`, `notfall_98`):** Der ärztliche Abbruch nach Beratung in der Frist ist ohne Einwilligung nach § 98 strafbar; nur die Lebensrettung bei nicht rechtzeitig erlangbarer Einwilligung (§ 98 Abs 2) schließt die Strafe aus.

**Annahmen:** Tatsachen (Daten, Beratung, Arzt, Todesfolge) sind Pflichtfelder; der Vorsatz ist eine Tatfrage als `Option Bool`; Einwilligung, Gewerbsmäßigkeit (§ 70, `Begriffsbestimmungen.gewerbsmaessig`), die medizinische oder embryopathische Indikation und die Notlage sind Wertungen. Der Tag des Abbruchs ist ein Kalendertag. „Tatbestand nicht erfüllt“ heißt nicht „straflos“.

## Nicht modelliert

Die Beteiligung (§ 12, RS0093584), Konkurrenzen (RS0092223, RS0090193), die zivilrechtlichen Folgen (RS0112109, RS0112110, RS0123136). Die Rechtsfolge eines Verstoßes gegen das Benachteiligungsverbot des § 97 Abs 3 (das StGB nennt keine).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96 bis 98 StGB (Schwangerschaftsabbruch, Straflosigkeit, Abbruch ohne Einwilligung), OGH RS0112109, RS0090193 | `dreimonatsfrist_grenze`, `unmuendig_bei_schwaengerung`, `fristenloesung_nicht_ohne_einwilligung`, `nie_beide`

namespace AustrianLawLean.StGB.Schwangerschaftsabbruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Gefaehrdung (Rahmen Ergebnis ausWertung)
open AustrianLawLean.StGB.Begriffsbestimmungen (ausFeststellung letzterTagMonate unmuendig)

/-- Wer den Abbruch vornimmt oder zulässt. -/
inductive Rolle where
  /-- Ein anderer bricht die Schwangerschaft ab (§ 96 Abs 1 und 2, § 98). -/
  | dritter
  /-- Die Frau nimmt den Abbruch selbst vor oder lässt ihn durch einen anderen zu (§ 96 Abs 3). -/
  | schwangere
  deriving DecidableEq, Repr

/-- Eingaben zu §§ 96 bis 98. -/
structure Abbruch where
  rolle : Rolle
  /-- Der Abbruch wird von einem Arzt vorgenommen (bei `Rolle.dritter`: der unmittelbare Täter ist Arzt). -/
  vonArzt : Bool
  /-- Einwilligung der Schwangeren (Wertung, RS0090193). -/
  einwilligung : Wertung
  /-- Vorsatz des Täters, Tatfrage. -/
  vorsatz : Option Bool
  /-- gewerbsmäßig (§ 70; Wertung). -/
  gewerbsmaessig : Wertung
  /-- Die Tat hat den Tod der Schwangeren zur Folge. -/
  todSchwangere : Bool
  /-- Beginn der Schwangerschaft (Eingabe, Annahme). -/
  beginn : Datum
  /-- Tag des Abbruchs. -/
  datum : Datum
  /-- vorhergehende ärztliche Beratung (§ 97 Abs 1 Z 1). -/
  aerztlicheBeratung : Bool
  /-- § 97 Abs 1 Z 2: nicht anders abwendbare ernste Gefahr für das Leben oder schwerer Gesundheitsschaden der Schwangeren,
      oder ernste Gefahr schwerer Schädigung des Kindes (Wertung). -/
  indikation : Wertung
  /-- Alter der Schwangeren zur Zeit der Schwängerung in vollendeten Jahren. -/
  alterBeiSchwaengerung : Nat
  /-- Unmittelbare, nicht anders abwendbare Lebensgefahr der Schwangeren (Wertung). -/
  lebensgefahr : Wertung
  /-- Ärztliche Hilfe ist nicht rechtzeitig zu erlangen (§ 97 Abs 1 Z 3). -/
  arztNichtRechtzeitig : Bool
  /-- Die Einwilligung der Schwangeren ist nicht rechtzeitig zu erlangen (§ 98 Abs 2). -/
  einwilligungNichtRechtzeitig : Bool
  deriving Repr

/-- § 97 Abs 1 Z 1 mit § 68: innerhalb der ersten drei Monate nach Beginn der Schwangerschaft. -/
def innerhalbDreiMonate (beginn datum : Datum) : Bool := Datum.le datum (letzterTagMonate beginn 3)

/-- § 97 Abs 1: Die Tat ist nach § 96 nicht strafbar (Z 1 Fristenlösung, Z 2 Indikation oder Unmündigkeit, je durch einen
    Arzt, Z 3 Lebensrettung ohne rechtzeitige ärztliche Hilfe).
    @key p97/abs1/satz1, p97/abs1/z1, p97/abs1/z2, p97/abs1/z3 -/
def nichtStrafbar97 (a : Abbruch) : Wertung :=
  Wertung.oder (Wertung.ofBool (innerhalbDreiMonate a.beginn a.datum && a.aerztlicheBeratung && a.vonArzt))
    (Wertung.oder (Wertung.und (Wertung.oder a.indikation (Wertung.ofBool (unmuendig a.alterBeiSchwaengerung)))
        (Wertung.ofBool a.vonArzt))
      (Wertung.und a.lebensgefahr (Wertung.ofBool a.arztNichtRechtzeitig)))

/-- Rahmen nach § 96 Abs 1 bis 3 für einen bestimmten Wert der Gewerbsmäßigkeit.
    @key p96/abs1, p96/abs2, p96/abs3 -/
def rahmen96 (rolle : Rolle) (vonArzt gewerbsmaessig tod : Bool) : Rahmen :=
  match rolle, vonArzt with
  | .schwangere, _ => ⟨0, 12, 720⟩
  | .dritter, true => if gewerbsmaessig then ⟨0, 36, 0⟩ else ⟨0, 12, 720⟩
  | .dritter, false => if gewerbsmaessig || tod then ⟨6, 60, 0⟩ else ⟨0, 36, 0⟩

/-- Ergebnis aus einer Wertung und dem Rahmen; bei offener Gewerbsmäßigkeit wird der Rahmen nur festgelegt, wenn beide
    Werte denselben Rahmen ergeben. -/
def mitRahmen (w : Wertung) (g : Wertung) (f : Bool → Rahmen) : Ergebnis :=
  match w, g with
  | .nein, _ => .nichtErfuellt
  | .offen, _ => .offen
  | .ja, .ja => .erfuellt (f true)
  | .ja, .nein => .erfuellt (f false)
  | .ja, .offen => if f true = f false then .erfuellt (f true) else .offen

/-- § 96 mit § 97 Abs 1: Abbruch mit Einwilligung (oder durch die Schwangere selbst), mit Vorsatz; liegt ein Fall des
    § 97 Abs 1 vor, ist die Tat nicht strafbar. -/
def abbruch96 (a : Abbruch) : Ergebnis :=
  let tatbestand : Wertung :=
    Wertung.und (ausFeststellung a.vorsatz) (if a.rolle = .schwangere then .ja else a.einwilligung)
  match tatbestand, nichtStrafbar97 a with
  | .nein, _ => .nichtErfuellt
  | _, .ja => if tatbestand = .ja then .nichtZuBestrafen else .offen
  | t, .nein => mitRahmen t a.gewerbsmaessig (fun g => rahmen96 a.rolle a.vonArzt g a.todSchwangere)
  | _, .offen => .offen

/-- § 98: Abbruch ohne Einwilligung durch einen Dritten, mit Vorsatz; Abs 2 Lebensrettung ohne rechtzeitig erlangbare
    Einwilligung.
    @key p98/abs1, p98/abs2 -/
def abbruch98 (a : Abbruch) : Ergebnis :=
  let tatbestand : Wertung :=
    Wertung.und (Wertung.ofBool (a.rolle = .dritter)) (Wertung.und (ausFeststellung a.vorsatz) (Wertung.nicht a.einwilligung))
  match tatbestand, Wertung.und a.lebensgefahr (Wertung.ofBool a.einwilligungNichtRechtzeitig) with
  | .nein, _ => .nichtErfuellt
  | .ja, .ja => .nichtZuBestrafen
  | .ja, .nein => .erfuellt (if a.todSchwangere then ⟨6, 60, 0⟩ else ⟨0, 36, 0⟩)
  | _, _ => .offen

/-- Wer im Gesundheitswesen mitwirken soll. -/
inductive Beruf where
  | arzt
  /-- in einem gesetzlich geregelten Gesundheitsberuf tätig -/
  | gesundheitsberuf
  | anderer
  deriving DecidableEq, Repr

/-- § 97 Abs 2: Ärzte und Angehörige der Gesundheitsberufe dürfen die Mitwirkung verweigern, außer der Abbruch ist ohne
    Aufschub zur Rettung aus unmittelbar drohender Lebensgefahr notwendig (Wertung: „ohne Aufschub“, „unmittelbar
    drohend“); für andere sagt Abs 2 nichts (`none`).
    @key p97/abs2/satz1, p97/abs2/satz2 -/
def darfVerweigern (b : Beruf) (ohneAufschubLebensrettung : Wertung) : Option Wertung :=
  match b with
  | .arzt | .gesundheitsberuf => some (Wertung.nicht ohneAufschubLebensrettung)
  | .anderer => none

/-- Grund einer Benachteiligung (§ 97 Abs 3). -/
inductive Benachteiligungsgrund where
  /-- Durchführung eines straflosen Schwangerschaftsabbruchs. -/
  | durchfuehrung
  /-- Mitwirkung daran. -/
  | mitwirkung
  /-- Weigerung, einen solchen Abbruch durchzuführen oder daran mitzuwirken. -/
  | weigerung
  /-- ein anderer Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 97 Abs 3: Niemand darf wegen der Durchführung eines straflosen Abbruchs, der Mitwirkung daran oder der Weigerung
    „in welcher Art immer“ benachteiligt werden. Ergebnis: greift das Verbot des Abs 3? Bei Durchführung, Mitwirkung und
    Weigerung nur, wenn der Abbruch straflos ist (Wertung, etwa `Wertung.nicht` des Tatbestands von § 96 mit den Fällen
    des § 97 Abs 1); die Weigerung bezieht sich auf „einen solchen“, also ebenfalls einen straflosen Abbruch. `.nein`
    heißt nur „Abs 3 greift nicht“, nicht „Benachteiligung erlaubt“. Für andere Gründe sagt Abs 3 nichts (`none`). Die
    Rechtsfolge eines Verstoßes regelt das StGB nicht.
    @key p97/abs3 -/
def benachteiligungVerboten (g : Benachteiligungsgrund) (abbruchStraflos : Wertung) : Option Wertung :=
  match g with
  | .durchfuehrung | .mitwirkung | .weigerung => some abbruchStraflos
  | .anderer => none

/-- Musterfall: Ärztlicher Abbruch mit Einwilligung, nach Beratung, fünf Wochen nach Beginn. -/
def muster : Abbruch :=
  { rolle := .dritter, vonArzt := true, einwilligung := .ja, vorsatz := some true, gewerbsmaessig := .nein,
    todSchwangere := false, beginn := ⟨2026, 1, 15⟩, datum := ⟨2026, 2, 19⟩, aerztlicheBeratung := true,
    indikation := .nein, alterBeiSchwaengerung := 25, lebensgefahr := .nein, arztNichtRechtzeitig := false,
    einwilligungNichtRechtzeitig := false }

/-- **Befund (Grenzfall drei Monate):** Am 15. April (Beginn 15. Jänner) noch nicht strafbar, am 16. April strafbar. -/
theorem dreimonatsfrist_grenze :
    letzterTagMonate ⟨2026, 1, 15⟩ 3 = ⟨2026, 4, 15⟩ ∧
    abbruch96 { muster with datum := ⟨2026, 4, 15⟩ } = .nichtZuBestrafen ∧
    abbruch96 { muster with datum := ⟨2026, 4, 16⟩ } = .erfuellt ⟨0, 12, 720⟩ := by decide

/-- **Befund (Rahmen § 96):** Arzt, Nichtarzt, gewerbsmäßig, Todesfolge, Schwangere selbst. -/
theorem rahmen_96 :
    rahmen96 .dritter true false false = ⟨0, 12, 720⟩ ∧ rahmen96 .dritter true true false = ⟨0, 36, 0⟩ ∧
    rahmen96 .dritter false false false = ⟨0, 36, 0⟩ ∧ rahmen96 .dritter false true false = ⟨6, 60, 0⟩ ∧
    rahmen96 .dritter false false true = ⟨6, 60, 0⟩ ∧ rahmen96 .schwangere false true true = ⟨0, 12, 720⟩ := by decide

/-- **Befund (Wortlaut):** Die Todesfolge erhöht den Rahmen nur beim Täter, der kein Arzt ist. -/
theorem tod_nur_beim_nichtarzt (g : Bool) :
    rahmen96 .dritter true g true = rahmen96 .dritter true g false ∧
    rahmen96 .schwangere false g true = rahmen96 .schwangere false g false ∧
    rahmen96 .dritter false false true ≠ rahmen96 .dritter false false false := by
  cases g <;> decide

/-- **Befund (§ 97 Abs 1 Z 2, Grenzfall 14):** Ärztlicher Abbruch nach vier Monaten: bei Schwängerung mit dreizehn nicht
    strafbar, mit vierzehn strafbar; ohne Arzt auch mit dreizehn strafbar. -/
theorem unmuendig_bei_schwaengerung :
    abbruch96 { muster with datum := ⟨2026, 5, 20⟩, alterBeiSchwaengerung := 13 } = .nichtZuBestrafen ∧
    abbruch96 { muster with datum := ⟨2026, 5, 20⟩, alterBeiSchwaengerung := 14 } = .erfuellt ⟨0, 12, 720⟩ ∧
    abbruch96 { muster with datum := ⟨2026, 5, 20⟩, alterBeiSchwaengerung := 13, vonArzt := false } =
      .erfuellt ⟨0, 36, 0⟩ := by decide

/-- Musterfall zu Z 3: Abbruch durch einen Nichtarzt ohne Beratung bei Lebensgefahr. -/
def nichtarztNotfall : Abbruch :=
  { muster with vonArzt := false, aerztlicheBeratung := false, lebensgefahr := .ja }

/-- **Befund (Z 3):** Lebensrettung durch einen Nichtarzt, wenn ärztliche Hilfe nicht rechtzeitig zu erlangen ist. -/
theorem lebensrettung_durch_nichtarzt :
    abbruch96 { nichtarztNotfall with arztNichtRechtzeitig := true } = .nichtZuBestrafen ∧
    abbruch96 nichtarztNotfall = .erfuellt ⟨0, 36, 0⟩ := by decide

/-- **Befund (§ 97 gilt nur für § 96):** Ohne Einwilligung ist der Abbruch in der Frist nach § 98 strafbar, nicht nach § 96. -/
theorem fristenloesung_nicht_ohne_einwilligung :
    abbruch96 { muster with einwilligung := .nein } = .nichtErfuellt ∧
    abbruch98 { muster with einwilligung := .nein } = .erfuellt ⟨0, 36, 0⟩ ∧
    abbruch98 { muster with einwilligung := .nein, todSchwangere := true } = .erfuellt ⟨6, 60, 0⟩ := by decide

/-- **Befund (§ 98 Abs 2):** Lebensrettung ohne rechtzeitig erlangbare Einwilligung ist nicht zu bestrafen. -/
theorem notfall_98 :
    abbruch98 { muster with einwilligung := .nein, lebensgefahr := .ja, einwilligungNichtRechtzeitig := true } =
      .nichtZuBestrafen ∧
    abbruch98 { muster with einwilligung := .nein, lebensgefahr := .ja, einwilligungNichtRechtzeitig := false } =
      .erfuellt ⟨0, 36, 0⟩ := by decide

/-- **Befund:** § 96 und § 98 sind nie zugleich erfüllt. -/
theorem nie_beide (a : Abbruch) (r s : Rahmen) : ¬ (abbruch96 a = .erfuellt r ∧ abbruch98 a = .erfuellt s) := by
  rintro ⟨h1, h2⟩
  rcases a with ⟨rolle, vonArzt, e, v, g, tod, b, d, ber, ind, alt, lg, anr, enr⟩
  cases rolle <;> cases e <;> rcases v with _ | _ | _ <;>
    simp [abbruch96, abbruch98, Wertung.und, Wertung.nicht, Wertung.ofBool, ausFeststellung] at h1 h2 <;>
    split at h2 <;> simp_all

/-- Nicht-Leerheit: Die Schwangere selbst, gewerbsmäßig offen (gleicher Rahmen), Vorsatz offen, Einwilligung offen. -/
theorem beispiele :
    abbruch96 { muster with rolle := .schwangere, vonArzt := false, aerztlicheBeratung := false } = .erfuellt ⟨0, 12, 720⟩ ∧
    abbruch96 { muster with rolle := .schwangere, vonArzt := false, aerztlicheBeratung := false, gewerbsmaessig := .offen } =
      .erfuellt ⟨0, 12, 720⟩ ∧
    abbruch96 { muster with datum := ⟨2026, 6, 1⟩, gewerbsmaessig := .offen } = .offen ∧
    abbruch96 { muster with vorsatz := none } = .offen ∧
    abbruch98 { muster with einwilligung := .offen } = .offen ∧
    abbruch98 { muster with rolle := .schwangere, einwilligung := .nein } = .nichtErfuellt := by decide

/-- § 97 Abs 2: Arzt darf verweigern, außer im Notfall; für andere sagt Abs 2 nichts. -/
theorem verweigerung :
    darfVerweigern .arzt .nein = some .ja ∧ darfVerweigern .gesundheitsberuf .ja = some .nein ∧
    darfVerweigern .arzt .offen = some .offen ∧ darfVerweigern .anderer .nein = none := by decide

/-- **Befund (§ 97 Abs 3):** Wegen Durchführung, Mitwirkung oder Weigerung bei einem straflosen Abbruch darf niemand
    benachteiligt werden; bei einem strafbaren Abbruch oder aus anderem Grund sagt Abs 3 nichts dagegen. -/
theorem benachteiligung (g : Benachteiligungsgrund) (h : g ≠ .anderer) :
    benachteiligungVerboten g .ja = some .ja ∧ benachteiligungVerboten g .nein = some .nein ∧
    benachteiligungVerboten g .offen = some .offen ∧ benachteiligungVerboten .anderer .ja = none := by
  cases g <;> simp_all [benachteiligungVerboten]

/-- **Befund (gewerbsmäßig):** Ein Arzt, der gewerbsmäßig nach der Frist abbricht: bis drei Jahre; bei offener
    Gewerbsmäßigkeit offen, weil die Rahmen verschieden sind. -/
theorem gewerbsmaessig_96 :
    abbruch96 { muster with datum := ⟨2026, 6, 1⟩, gewerbsmaessig := .ja } = .erfuellt ⟨0, 36, 0⟩ ∧
    abbruch96 { muster with datum := ⟨2026, 6, 1⟩ } = .erfuellt ⟨0, 12, 720⟩ ∧
    mitRahmen .ja .offen (fun _ => ⟨0, 12, 720⟩) = .erfuellt ⟨0, 12, 720⟩ ∧
    mitRahmen .ja .offen (fun g => if g then ⟨0, 36, 0⟩ else ⟨0, 36, 1⟩) = .offen := by decide

end AustrianLawLean.StGB.Schwangerschaftsabbruch
