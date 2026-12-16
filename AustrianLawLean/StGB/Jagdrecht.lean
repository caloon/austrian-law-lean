import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Eingriff in fremdes Jagd- oder Fischereirecht (§§ 137, 138 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 137 (`NOR12029681`), § 138 (`NOR40173652`).

§ 137 bestraft den Eingriff in fremdes Jagd- oder Fischereirecht (dem Wild nachstellen, fischen, Wild oder Fische töten, verletzen oder zueignen, oder eine dem Jagd- oder Fischereirecht unterliegende Sache zerstören, beschädigen oder zueignen).
§ 138 hebt den Rahmen auf bis zu drei Jahre, wenn die Tat einen Wert über 5 000 Euro (Grenze aus `StGB.Delikte`, in Cent) betrifft, in der Schonzeit oder mit bestimmten Mitteln geschieht, in Begleitung eines Beteiligten mit Schusswaffe oder
gewerbsmäßig. Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert;
„strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden. Ein unbekannter Wert ist `none`, nie 0.

Zitate:
* **§ 137 StGB:** „Wer unter Verletzung fremden Jagd- oder Fischereirechts dem Wild nachstellt, fischt, Wild oder Fische tötet, verletzt oder sich oder einem Dritten zueignet oder sonst eine Sache, die dem Jagd- oder Fischereirecht eines anderen unterliegt, zerstört, beschädigt oder sich oder einem Dritten zueignet, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 138 StGB:** „Mit Freiheitsstrafe bis zu drei Jahren ist zu bestrafen, wer die Tat 1. an Wild, an Fischen oder an anderen dem fremden Jagd- oder Fischereirecht unterliegenden Sachen in einem 5 000 Euro übersteigenden Wert, 2. in der Schonzeit oder unter Anwendung von Eisen, von Giftködern, einer elektrischen Fanganlage, eines Sprengstoffs, in einer den Wild- oder Fischbestand gefährdenden Weise oder an Wild unter Anwendung von Schlingen, 3. in Begleitung eines Beteiligten (§ 12) begeht und dabei entweder selbst eine Schußwaffe bei sich führt oder weiß, daß der Beteiligte eine Schußwaffe bei sich führt oder 4. gewerbsmäßig begeht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 137 (5 Treffer, 5 gelesen), § 138 (2 Treffer, 2 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 137, OGH RS0120470** (`ECLI:AT:OGH0002:2006:RS0120470`, 11Os122/05h; 2006-01-10): »Fische in einem im Privateigentum stehenden Fischteich unterliegen unabhängig davon, auf welche Weise sie in den Teich gelangt sind, nicht dem Fischereirecht; ihre Wegnahme ist Diebstahl.« Das trägt das Feld `fremdesJagdOderFischereirecht`: Fische in einem Privatteich unterliegen nicht dem Fischereirecht; ihre Wegnahme ist Diebstahl (nicht § 137).
* **§ 137, OGH RS0094221** (`ECLI:AT:OGH0002:1984:RS0094221`, 11Os12/84; 1984-02-29): »Vollständige Schadensgutmachung nach Zueignung eines toten Rehbocks setzt voraus, daß der ganze Tierkörper dem Berechtigten zurückgestellt wird; Zurücklassen des Kadavers ohne die sogenannte Krone (Rehkrickel) genügt nicht.« Zur Schadensgutmachung; nicht modelliert.
* **§ 137, OGH RS0094230** (`ECLI:AT:OGH0002:1979:RS0094230`, 9Os43/79; 1979-06-19): »§ 137 StGB enthält rechtlich gleichwertige Begehungsformen.« Das trägt `handlung`: Die Begehungsformen sind rechtlich gleichwertig, ein „oder“ genügt.
* **§ 137, OGH RS0094227** (`ECLI:AT:OGH0002:1979:RS0094227`, 9Os43/79; 1979-06-19): »§ 137 StGB durch Hasenhatz mit einem Fahrzeug.« Beispiel für eine Tat nach § 137 (Hasenhatz mit einem Fahrzeug); nicht modelliert.
* **§ 137, OGH RS0094213** (`ECLI:AT:OGH0002:1977:RS0094213`, 12Os114/77; 1977-08-08): »sind alle Handlungen, die den folgenden im § 137 StGB genannten (Töten, Verletzen, Zueignen) vorangehen und deren Durchführen bezwecken« Auslegung des Nachstellens (Teil der Wertung `handlung`).
* **§ 138, OGH RS0089312** (`ECLI:AT:OGH0002:1986:RS0089312`, 13Os124/86; 1986-10-02): »Erkundigungspflicht (nach § 9 Abs 2, letzter Fall, StGB), unter welchen Voraussetzungen Tellereisen als Fangeinrichtung verwendet werden dürfen.« Erkundigungspflicht nach § 9 Abs 2; Schuld, nicht modelliert.
* **§ 138, OGH RS0094234** (`ECLI:AT:OGH0002:1979:RS0094234`, 9Os43/79; 1979-06-19): »die Tatsache der« Das trägt das Feld `schonzeitVomVorsatzUmfasst`: Die Schonzeit muss vom (bedingten) Vorsatz umfasst sein.

## Spannungen

* **Z 2 des § 138:** Z 2 nennt acht Begehungsweisen (Schonzeit, Eisen, Giftköder, elektrische Fanganlage, Sprengstoff, bestandsgefährdende Weise, Schlingen bei Wild); das Modell fasst sie bis auf die Schonzeit in einer Wertung zusammen (`besondereMittel`). Dass die Schonzeit vom Vorsatz umfasst sein muss (RS0094234), gilt nur für sie.

## Befunde

* **Zwei Stufen (`beurteile137_138_ausgaenge`):** Grundrahmen bis sechs Monate oder 360 Tagessätze; mit einer der vier Erschwerungen des § 138 bis drei Jahre; ein Vergehen.
* **Wertgrenze (`beurteile137_138_ausgaenge`):** Genau 5 000 Euro (500 000 Cent) erreichen Z 1 nicht, 500 001 schon; ein unbekannter Wert ist `offen`.
* **Schonzeit ohne Vorsatz erfüllt Z 2 nicht (`schonzeit_ohne_vorsatz_keine_z2`):** Die anderen Wege der Z 2 und die anderen Ziffern bleiben unberührt.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Nachstellen, Wild, Fremdheit des Rechts, Schonzeit, Gewerbsmäßigkeit, Beteiligter), sind Wertungen des Aufrufers.

## Nicht modelliert

* Die Begriffe Jagd- und Fischereirecht nach den Landesgesetzen, die Gutmachung (RS0094221), Konkurrenz, Strafzumessung, Rechtswidrigkeit und Schuld, Versuch (§ 15), Beteiligung (§ 12), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 137, 138 StGB, OGH RS0120470, RS0094221, RS0094230, RS0094227, RS0094213, RS0089312, RS0094234 | `rahmen_grenzen`, `rahmen_deliktsart`, `schwelle_grenzen`, `beurteile137_138_ausgaenge`, `schonzeit_ohne_vorsatz_keine_z2`

namespace AustrianLawLean.StGB.Jagdrecht

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 137: bis zu sechs Monaten oder bis zu 360 Tagessätzen.
    @key p137/t1 -/
def rahmen137 : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 138: bis zu drei Jahren.
    @key p138/t1/satz1 -/
def rahmen138 : Strafrahmen := ⟨0, 36, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat noch einen Tagessatz darüber. -/
theorem rahmen_grenzen :
    rahmen137.zulaessig 6 = true ∧ rahmen137.zulaessig 7 = false ∧ rahmen137.geldstrafeZulaessig 360 = true ∧ rahmen137.geldstrafeZulaessig 361 = false ∧
    rahmen138.zulaessig 36 = true ∧ rahmen138.zulaessig 37 = false ∧ rahmen138.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen137.zulaessig 0 = true ∧ rahmen138.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Beide Rahmen sind Vergehen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen137) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen138) = .vergehen := by
  decide

/-- Der Wert übersteigt die Grenze (in Cent): `ja`, wenn größer, `nein`, wenn nicht größer, `offen`, wenn der Wert unbekannt ist. Genau die Grenze übersteigt sie nicht.
    @key p138/z1 -/
def schwelle (grenzeCent : Nat) (wertCent : Option Nat) : Wertung :=
  match wertCent with
  | none => .offen
  | some n => ofBool (decide (grenzeCent < n))

/-- **Satz (Wertgrenze, beidseitig):** 5 000 Euro übersteigen die Grenze nicht, 5 000,01 Euro schon; ein unbekannter Wert ist `offen`, nie `nein`. -/
theorem schwelle_grenzen :
    schwelle Delikte.wertgrenzeKleinCent (some 500000) = .nein ∧ schwelle Delikte.wertgrenzeKleinCent (some 500001) = .ja ∧
    schwelle Delikte.wertgrenzeKleinCent none = .offen := by
  decide

/-- Der Sachverhalt für §§ 137 und 138. -/
structure Eingriff where
  /-- Das Jagd- oder Fischereirecht, in das eingegriffen wird, ist fremd (Wertung; RS0120470). -/
  fremdesJagdOderFischereirecht : Wertung := .offen
  /-- Der Täter stellt dem Wild nach, fischt, tötet, verletzt oder eignet sich Wild oder Fische zu, oder zerstört, beschädigt oder eignet sich eine dem Jagd- oder Fischereirecht unterliegende Sache zu (Wertung; RS0094230, RS0094213). -/
  handlung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- § 138 Z 1: Der Wert des Wildes, der Fische oder der Sachen in Cent; `none`, wenn unbekannt. -/
  wertCent : Option Nat := none
  /-- § 138 Z 2: Die Tat geschieht in der Schonzeit (Wertung). -/
  schonzeit : Wertung := .offen
  /-- § 138 Z 2: Der Vorsatz umfasst die Schonzeit (Wertung; RS0094234). -/
  schonzeitVomVorsatzUmfasst : Wertung := .offen
  /-- § 138 Z 2: Die Tat geschieht unter Anwendung von Eisen, Giftködern, einer elektrischen Fanganlage, Sprengstoff, in einer den Wild- oder Fischbestand gefährdenden Weise oder an Wild mit Schlingen (Wertung). -/
  besondereMittel : Wertung := .offen
  /-- § 138 Z 3: Der Täter begeht die Tat in Begleitung eines Beteiligten (§ 12) und führt selbst eine Schusswaffe bei sich oder weiß, dass der Beteiligte eine Schusswaffe bei sich führt (Wertung). -/
  begleitungMitSchusswaffe : Wertung := .offen
  /-- § 138 Z 4: Der Täter handelt gewerbsmäßig (Wertung). -/
  gewerbsmaessig : Wertung := .offen
  deriving Repr

/-- § 137: Eingriff in fremdes Recht, vorsätzlich (Kleene-„und“).
    @key p137/t1 -/
def tatbestand137 (s : Eingriff) : Wertung := und (und s.fremdesJagdOderFischereirecht s.handlung) s.vorsatz

/-- Die Erschwerung des § 138: Z 1 (Wert über 5 000 Euro), Z 2 (Schonzeit mit Vorsatz oder besondere Mittel), Z 3 (Begleitung mit Schusswaffe), Z 4 (gewerbsmäßig; Kleene-„oder“).
    @key p138/z1 @key p138/z2 @key p138/z3 @key p138/z4 @key p138/s1 -/
def erschwerung138 (s : Eingriff) : Wertung :=
  oder (oder (schwelle Delikte.wertgrenzeKleinCent s.wertCent) (oder (und s.schonzeit s.schonzeitVomVorsatzUmfasst) s.besondereMittel))
       (oder s.begleitungMitSchusswaffe s.gewerbsmaessig)

/-- §§ 137 und 138: Grundrahmen; mit einer der Erschwerungen bis drei Jahre; ist die Erschwerung offen, ist der Rahmen offen. -/
def beurteile137_138 (s : Eingriff) : Ergebnis :=
  match tatbestand137 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match erschwerung138 s with
    | .ja => .strafbar rahmen138
    | .nein => .strafbar rahmen137
    | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 137 voll erfüllt ist (Beispiel). -/
def voll137 : Eingriff :=
  { fremdesJagdOderFischereirecht := .ja, handlung := .ja, vorsatz := .ja, wertCent := some 1000, schonzeit := .nein, schonzeitVomVorsatzUmfasst := .nein,
    besondereMittel := .nein, begleitungMitSchusswaffe := .nein, gewerbsmaessig := .nein }

/-- Das Beispiel `voll137` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll137_entschieden :
    voll137.fremdesJagdOderFischereirecht ≠ .offen ∧ voll137.handlung ≠ .offen ∧ voll137.vorsatz ≠ .offen ∧ voll137.schonzeit ≠ .offen ∧ voll137.schonzeitVomVorsatzUmfasst ≠ .offen ∧ voll137.besondereMittel ≠ .offen ∧ voll137.begleitungMitSchusswaffe ≠ .offen ∧ voll137.gewerbsmaessig ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll137` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll137_beispieldaten :
    voll137.wertCent = some 1000 :=
  rfl

/-- Befund (§§ 137, 138, alle Ausgänge): zwei Stufen; jede der vier Erschwerungen genügt je allein; Wert genau 5 000 Euro: Grundrahmen, ein Cent mehr: § 138; Schonzeit ohne Vorsatz: keine Erschwerung; unbekannter Wert: `rahmenOffen`; ohne fremdes Recht, ohne Handlung oder ohne Vorsatz: kein Tatbestand;
    offene Wertungen: `offen`. -/
theorem beurteile137_138_ausgaenge :
    beurteile137_138 voll137 = .strafbar rahmen137 ∧
    beurteile137_138 { voll137 with wertCent := some 500000 } = .strafbar rahmen137 ∧
    beurteile137_138 { voll137 with wertCent := some 500001 } = .strafbar rahmen138 ∧
    beurteile137_138 { voll137 with wertCent := none } = .rahmenOffen ∧
    beurteile137_138 { voll137 with schonzeit := .ja, schonzeitVomVorsatzUmfasst := .ja } = .strafbar rahmen138 ∧
    beurteile137_138 { voll137 with schonzeit := .ja, schonzeitVomVorsatzUmfasst := .nein } = .strafbar rahmen137 ∧
    beurteile137_138 { voll137 with besondereMittel := .ja } = .strafbar rahmen138 ∧
    beurteile137_138 { voll137 with begleitungMitSchusswaffe := .ja } = .strafbar rahmen138 ∧
    beurteile137_138 { voll137 with gewerbsmaessig := .ja } = .strafbar rahmen138 ∧
    beurteile137_138 { voll137 with gewerbsmaessig := .offen } = .rahmenOffen ∧
    beurteile137_138 { voll137 with fremdesJagdOderFischereirecht := .nein } = .keinTatbestand ∧
    beurteile137_138 { voll137 with handlung := .nein } = .keinTatbestand ∧
    beurteile137_138 { voll137 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile137_138 { voll137 with fremdesJagdOderFischereirecht := .offen } = .offen ∧
    beurteile137_138 { voll137 with handlung := .offen } = .offen ∧
    beurteile137_138 { voll137 with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (RS0094234):** Fehlt der Vorsatz zur Schonzeit und liegt keine andere Erschwerung vor, ist die Z 2 nicht allein durch die Schonzeit erfüllt: Das Ergebnis ist der Grundrahmen. -/
theorem schonzeit_ohne_vorsatz_keine_z2 (s : Eingriff) (ht : tatbestand137 s = .ja) (hs : s.schonzeitVomVorsatzUmfasst = .nein)
    (hw : schwelle Delikte.wertgrenzeKleinCent s.wertCent = .nein) (hm : s.besondereMittel = .nein) (hb : s.begleitungMitSchusswaffe = .nein) (hg : s.gewerbsmaessig = .nein) :
    beurteile137_138 s = .strafbar rahmen137 := by
  unfold beurteile137_138 erschwerung138
  rw [ht]
  simp [hs, hw, hm, hb, hg, und, oder]
  cases s.schonzeit <;> rfl

end AustrianLawLean.StGB.Jagdrecht
