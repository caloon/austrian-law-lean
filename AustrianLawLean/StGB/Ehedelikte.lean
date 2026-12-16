import AustrianLawLean.StGB.GefahrRahmen

/-!
# Mehrfache Ehe oder eingetragene Partnerschaft und Ehetäuschung (§§ 192, 193 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 192 (`NOR40114225`), § 193 (`NOR40173692`). Keine kundgemachte künftige Fassung gelesen.

Zitate:
* **§ 192:** „Wer eine neue Ehe schließt oder eine eingetragene Partnerschaft begründet, obwohl er verheiratet ist oder eine eingetragene Partnerschaft führt, oder wer mit einer verheirateten Person oder einer Person, die eine eingetragene Partnerschaft führt, eine Ehe schließt oder eine eingetragene Partnerschaft begründet, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 193 Abs 1:** „Wer bei Eingehung einer Ehe dem anderen Teil eine Tatsache verschweigt, die die Ehe nichtig macht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 193 Abs 2:** „Ebenso ist zu bestrafen, wer einen anderen durch Täuschung über Tatsachen, derentwegen die Aufhebung der Ehe begehrt werden kann, verleitet, mit ihm die Ehe zu schließen.“
* **§ 193 Abs 3:** „Der Täter ist nur dann zu bestrafen, wenn die Ehe wegen der verschwiegenen Tatsache für nichtig erklärt oder wegen der Täuschung aufgehoben worden ist. Auch ist er nur auf Verlangen des Verletzten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 192 (1 Treffer), § 193 (1 Treffer). Nicht abgefragt: VwGH und VfGH.
Beide Treffer sind nicht verwertet: **RS0093072** (`ECLI:AT:OGH0002:1977:RS0093072`) betrifft nach dem Rechtssatz ein „anderes Mittel“ (Beispiele: ein mit Äther getränktes Tuch, eine betäubende Injektion, eine Fessel), **RS0093362** (`ECLI:AT:OGH0002:1977:RS0093362`) den Rechtsbegriff der Nötigung; keiner nennt § 192 oder § 193 oder ein Merkmal dieser Paragraphen.
Rechtsprechung zu den Merkmalen der §§ 192 und 193 wurde damit nicht gefunden.

## Spannungen

Keine.

## Befunde

* **Eine gebundene Seite genügt (`abs192_eine_seite`):** § 192 trifft den Verheirateten (oder in eingetragener Partnerschaft Lebenden), der eine neue Ehe oder Partnerschaft schließt, und ebenso den, der mit einer solchen Person die Ehe oder Partnerschaft schließt. Es genügt, dass **eine** Seite gebunden ist (`bindung`).
* **Objektive Bedingung der Strafbarkeit in § 193 (`ehetaeuschung_bedingung`):** Der Täter ist nur zu bestrafen, wenn die Ehe wegen der verschwiegenen Tatsache für nichtig erklärt oder wegen der Täuschung aufgehoben worden ist. Fehlt sie feststehend, ist die Tat derzeit nicht strafbar (`Ausgang193.derzeitNichtStrafbar`: tatbestandsmäßig, aber die Bedingung kann später eintreten; nicht „Tatbestand nicht erfüllt“ und nicht „straflos“); ist sie offen, ist das Ergebnis offen.
* **Verfolgung nur auf Verlangen (`verfolgung_nur_auf_verlangen`):** Das ist ein eigener Ausgang (`Ausgang193.nichtVerfolgbar`, über `verfolgung193` mit `Ehetaeuschung.beurteile` verknüpft): Ohne Verlangen des Verletzten ist die strafbare Tat nicht zu verfolgen, der Tatbestand bleibt davon unberührt.
* **Annahmen:** Alle Merkmale sind Wertungen (Voreinstellung `offen`); die Nichtigkeits- und Aufhebungsgründe des Eherechts (EheG) sind nicht nachgebildet. Die Alternativen Abs 1 (Verschweigen) und Abs 2 (Täuschen) sind zwei Tatbestände mit demselben Rahmen; Abs 3 gilt nach dem Wortlaut („der Täter“) für beide.

## Nicht modelliert

* Die Gründe der Nichtigkeit und Aufhebung der Ehe (§§ 22 ff EheG), das Verfahren der Nichtigerklärung und Aufhebung, Konkurrenzen, Strafzumessung, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 192, 193 StGB (mehrfache Ehe, Ehetäuschung; objektive Bedingung der Strafbarkeit, Verfolgung auf Verlangen) | `abs192_eine_seite`, `ehetaeuschung_bedingung`, `verfolgung_nur_auf_verlangen`, `vergehen_grenzen`

namespace AustrianLawLean.StGB.Ehedelikte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis aus)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart Deliktsart)

/-! ## § 192: Mehrfache Ehe oder eingetragene Partnerschaft -/

/-- Sachverhalt zu § 192. -/
structure MehrfacheEhe where
  /-- Es wird eine neue Ehe geschlossen oder eine eingetragene Partnerschaft begründet (Wertung). -/
  schliesstNeueBindung : Wertung := .offen
  /-- Der Täter ist verheiratet oder führt eine eingetragene Partnerschaft (Wertung). -/
  taeterGebunden : Wertung := .offen
  /-- Die andere Person ist verheiratet oder führt eine eingetragene Partnerschaft (Wertung). -/
  partnerGebunden : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen

/-- Strafdrohung des § 192: Freiheitsstrafe bis zu drei Jahren. -/
def rahmen192 : Rahmen := Rahmen.bis' 36

/-- Mindestens eine Seite ist durch eine bestehende Ehe oder eingetragene Partnerschaft gebunden. -/
def MehrfacheEhe.bindung (m : MehrfacheEhe) : Wertung := oder m.taeterGebunden m.partnerGebunden

/-- **§ 192 StGB.**
    @key p192/t1 -/
def MehrfacheEhe.beurteile (m : MehrfacheEhe) : Ergebnis :=
  aus (und m.schliesstNeueBindung (und m.bindung m.vorsatz)) rahmen192

/-! ## § 193: Ehetäuschung -/

/-- Wortlautvariante der Ehetäuschung. -/
inductive Variante where
  /-- Abs 1: Verschweigen einer Tatsache, die die Ehe nichtig macht, bei Eingehung der Ehe. -/
  | verschweigen
  /-- Abs 2: Täuschung über Tatsachen, derentwegen die Aufhebung der Ehe begehrt werden kann. -/
  | taeuschen
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 193. -/
structure Ehetaeuschung where
  /-- Die Variante, die der Täter verwirklicht. -/
  variante : Variante
  /-- Der Täter verschweigt eine die Ehe nichtig machende Tatsache bei Eingehung der Ehe (Abs 1; Wertung). -/
  verschweigt : Wertung := .offen
  /-- Der Täter verleitet durch Täuschung über Tatsachen, derentwegen die Aufhebung begehrt werden kann, zur Eheschließung (Abs 2; Wertung). -/
  verleitetDurchTaeuschung : Wertung := .offen
  /-- Die Ehe ist wegen der verschwiegenen Tatsache für nichtig erklärt oder wegen der Täuschung aufgehoben worden (Abs 3 Satz 1; Wertung). -/
  nichtigOderAufgehoben : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen

/-- Strafdrohung des § 193: bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen193 : Rahmen := Rahmen.bisOderGeld 12 720

/-- Die Handlung der gewählten Variante (Abs 1 oder Abs 2). -/
def Ehetaeuschung.handlung (e : Ehetaeuschung) : Wertung :=
  match e.variante with
  | .verschweigen => e.verschweigt
  | .taeuschen => e.verleitetDurchTaeuschung

/-- Ausgang der Verfolgungsvoraussetzung (§ 193 Abs 3 Satz 2). -/
inductive Verfolgung where
  /-- Auf Verlangen des Verletzten gestellt: verfolgbar. -/
  | verfolgbar
  /-- Kein Verlangen: nicht zu verfolgen (der Tatbestand bleibt davon unberührt). -/
  | nichtVerfolgbar
  /-- Offen, ob ein Verlangen vorliegt. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Verfolgungsvoraussetzung des Abs 3 Satz 2: ein Verlangen des Verletzten. -/
def verfolgung193 : Wertung → Verfolgung
  | .ja => .verfolgbar
  | .nein => .nichtVerfolgbar
  | .offen => .offen

/-- Ausgang der Prüfung des § 193 (mit den beiden Bedingungen des Abs 3). -/
inductive Ausgang193 where
  /-- Handlung oder Vorsatz fehlen feststehend: der Tatbestand ist nicht erfüllt (nicht: straflos). -/
  | nichtErfuellt
  /-- Der Ausgang hängt an einer offenen Wertung. -/
  | offen
  /-- Die Tat ist tatbestandsmäßig, aber die objektive Bedingung der Strafbarkeit (Nichtigerklärung oder Aufhebung, Abs 3 Satz 1) liegt derzeit nicht
      vor: derzeit nicht strafbar (nicht: nicht tatbestandsmäßig; die Bedingung kann später eintreten). -/
  | derzeitNichtStrafbar (r : Rahmen)
  /-- Strafbar, aber ohne Verlangen des Verletzten nicht zu verfolgen (Abs 3 Satz 2). -/
  | nichtVerfolgbar (r : Rahmen)
  /-- Strafbar und verfolgbar mit der Strafdrohung `r`. -/
  | strafbar (r : Rahmen)
  deriving DecidableEq, Repr

/-- **§ 193 Abs 1 bis 3 StGB:** Handlung und Vorsatz, die objektive Bedingung der Nichtigerklärung oder Aufhebung (Satz 1) und das Verlangen des Verletzten
    (Satz 2, `verlangen`). Fehlt die Bedingung, ist die Tat derzeit nicht strafbar; fehlt das Verlangen, ist sie nicht zu verfolgen.
    @key p193/abs1
    @key p193/abs2
    @key p193/abs3/satz1
    @key p193/abs3/satz2 -/
def Ehetaeuschung.beurteile (e : Ehetaeuschung) (verlangen : Wertung) : Ausgang193 :=
  match und e.handlung e.vorsatz with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match e.nichtigOderAufgehoben with
    | .nein => .derzeitNichtStrafbar rahmen193
    | .offen => .offen
    | .ja =>
      match verfolgung193 verlangen with
      | .verfolgbar => .strafbar rahmen193
      | .nichtVerfolgbar => .nichtVerfolgbar rahmen193
      | .offen => .offen

/-! ## Sätze -/

/-- **Satz (§ 192, eine gebundene Seite genügt):** Der Verheiratete, der eine neue Ehe schließt, und wer mit einer verheirateten Person die Ehe schließt, erfüllen den Tatbestand;
    sind beide ungebunden, nicht; ohne Schließen oder Vorsatz nicht; offen, wenn die Bindung offen ist und keine Seite sicher gebunden. -/
theorem abs192_eine_seite :
    let m : MehrfacheEhe := ⟨.ja, .ja, .nein, .ja⟩
    m.beurteile = .strafbar (Rahmen.bis' 36) ∧
    { m with taeterGebunden := .nein, partnerGebunden := .ja }.beurteile = .strafbar (Rahmen.bis' 36) ∧
    { m with taeterGebunden := .nein }.beurteile = .nichtErfuellt ∧
    { m with schliesstNeueBindung := .nein }.beurteile = .nichtErfuellt ∧
    { m with vorsatz := .nein }.beurteile = .nichtErfuellt ∧
    { m with taeterGebunden := .nein, partnerGebunden := .offen }.beurteile = .offen ∧
    { m with taeterGebunden := .offen }.beurteile = .offen ∧
    { m with taeterGebunden := .offen, partnerGebunden := .ja }.beurteile = .strafbar (Rahmen.bis' 36) := by decide

/-- **Satz (§ 193, Bedingung der Strafbarkeit):** Ohne Nichtigerklärung oder Aufhebung ist die Tat derzeit nicht strafbar (nicht „Tatbestand nicht erfüllt“), mit ihr strafbar;
    offen, wenn sie offen ist. Die Variante bestimmt, welche Handlung zählt. -/
theorem ehetaeuschung_bedingung :
    let e : Ehetaeuschung := ⟨.verschweigen, .ja, .nein, .ja, .ja⟩
    e.beurteile .ja = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    { e with nichtigOderAufgehoben := .nein }.beurteile .ja = .derzeitNichtStrafbar (Rahmen.bisOderGeld 12 720) ∧
    { e with nichtigOderAufgehoben := .offen }.beurteile .ja = .offen ∧
    { e with vorsatz := .nein }.beurteile .ja = .nichtErfuellt ∧
    { e with verschweigt := .nein }.beurteile .ja = .nichtErfuellt ∧
    { e with variante := .taeuschen }.beurteile .ja = .nichtErfuellt ∧
    { e with variante := .taeuschen, verleitetDurchTaeuschung := .ja }.beurteile .ja = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    { e with nichtigOderAufgehoben := .offen, vorsatz := .nein }.beurteile .ja = .nichtErfuellt ∧
    { e with nichtigOderAufgehoben := .nein, vorsatz := .nein }.beurteile .ja = .nichtErfuellt ∧
    { e with vorsatz := .offen }.beurteile .ja = .offen := by decide

/-- **Satz (Verfolgung nur auf Verlangen, Abs 3 Satz 2):** Ohne Verlangen ist die strafbare Tat nicht zu verfolgen, mit Verlangen strafbar, ohne Angabe offen; der
    Tatbestand und die Bedingung des Satzes 1 bleiben davon unberührt (fehlt der Tatbestand, spielt das Verlangen keine Rolle). -/
theorem verfolgung_nur_auf_verlangen :
    let e : Ehetaeuschung := ⟨.verschweigen, .ja, .nein, .ja, .ja⟩
    e.beurteile .ja = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    e.beurteile .nein = .nichtVerfolgbar (Rahmen.bisOderGeld 12 720) ∧
    e.beurteile .offen = .offen ∧
    { e with vorsatz := .nein }.beurteile .nein = .nichtErfuellt ∧
    { e with nichtigOderAufgehoben := .nein }.beurteile .nein = .derzeitNichtStrafbar (Rahmen.bisOderGeld 12 720) := by decide

/-- **Satz (Mischfälle mit offenem Grund):** Ist die Bedingung des Satzes 1 offen, bleibt der Ausgang offen, auch wenn das Verlangen feststehend fehlt; ist der
    Vorsatz offen, bleibt er offen, auch wenn die Bedingung feststehend fehlt (feststehend schlägt offen gilt hier nur für fehlende Handlung oder Vorsatz). -/
theorem ehetaeuschung_mischfaelle :
    let e : Ehetaeuschung := ⟨.verschweigen, .ja, .nein, .ja, .ja⟩
    { e with nichtigOderAufgehoben := .offen }.beurteile .nein = .offen ∧
    { e with vorsatz := .offen, nichtigOderAufgehoben := .nein }.beurteile .nein = .offen := by decide

/-- **Satz (§ 17):** Beide Delikte sind Vergehen; § 192 mit drei Jahren liegt genau auf der Grenze. -/
theorem vergehen_grenzen :
    deliktsart true rahmen192.strafdrohung = .vergehen ∧ deliktsart true rahmen193.strafdrohung = .vergehen ∧
    rahmen192.mehrAls 36 = false ∧ rahmen192.mehrAls 35 = true ∧ rahmen193.geldTagessaetze = some 720 := by decide

end AustrianLawLean.StGB.Ehedelikte
