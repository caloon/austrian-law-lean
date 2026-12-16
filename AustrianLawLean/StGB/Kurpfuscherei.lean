import AustrianLawLean.StGB.GefahrRahmen

/-!
# Kurpfuscherei (§ 184 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 184 (`NOR12029733`). Keine kundgemachte künftige Fassung gelesen.

Zitat:
* **§ 184:** „Wer, ohne die zur Ausübung des ärztlichen Berufes erforderliche Ausbildung erhalten zu haben, eine Tätigkeit, die den Ärzten vorbehalten ist, in bezug auf eine größere Zahl von Menschen gewerbsmäßig ausübt, ist mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 184 (5 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:

* OGH **RS0095000** (`ECLI:AT:OGH0002:1983:RS0095000`): »Pönalisiert (im Gegensatz zu § 343 StG 1945) jede Ausübung einer Tätigkeit, die den Ärzten vorbehalten ist, somit auch schon die Untersuchung kranker Menschen durch Personen, welche die zur Ausübung des ärztlichen Berufes erforderliche Ausbildung nicht erhalten haben.« Das trägt `Kurpfuscherei.vorbehaltstaetigkeit`: jede den Ärzten vorbehaltene Tätigkeit, auch die bloße Untersuchung.
* OGH **RS0094970** (`ECLI:AT:OGH0002:1983:RS0094970`): »Daß bei der Vornahme einer den Ärzten vorbehaltenen Tätigkeit nicht nach "medizinisch-naturwissenschaftlichen Erkenntnissen" vorgegangen wird, ist für den Tatbestand der Kurpfuscherei unerheblich (hier: "Behandlung" durch Handauflegen und rituelle Bewegungen).« Das ist die Lesart `Lesart.ogh`.
* OLG **RG0000047** (`ECLI:AT:OLG0639:2006:RG0000047`): »Tatbildmäßig iSd § 184 StGB sind nur Tätigkeiten, die in den ärztlichen Vorbehaltsbereich des § 2 Abs 2 ÄrzteG fallen und auf medizinisch-wissenschaftlichen Erkenntnissen beruhen. Sie müssen ein gewisses Mindestmaß an Rationalität aufweisen. Davon kann bei sog. Geist- und Wunderheilern keine Rede sein.« Das ist die Lesart `Lesart.olg` (Entscheidung eines Oberlandesgerichts, nicht des OGH).
* OGH **RS0094964** (`ECLI:AT:OGH0002:1983:RS0094964`): »Welche Tätigkeit Ärzten vorbehalten ist, ergibt sich aus § 1 a ÄrzteG im Zusammenhalt mit § 1 Abs 2 und 3 ÄrzteG.« Das erklärt, woher die Vorbehaltstätigkeit kommt (Ärztegesetz); das Modell übernimmt sie als Wertung.
* OGH **RS0089340** (`ECLI:AT:OGH0002:1985:RS0089340`): »Leichte Erkennbarkeit des Unrechts der Kurpfuscherei.« Das betrifft das Unrechtsbewusstsein (nicht modelliert).

## Spannungen

**OGH und OLG zum Merkmal der medizinischen Rationalität (Lesarten ogh und olg im Modell):**
* Der OGH sagt, es sei für den Tatbestand unerheblich, ob nach medizinisch-naturwissenschaftlichen Erkenntnissen vorgegangen wird (RS0094970); das OLG Graz (Oberlandesgericht, 9 Bs 254/05d) verlangt ein Mindestmaß an Rationalität und scheidet Geist- und Wunderheiler aus (RG0000047).
  Das Modell entscheidet nicht, sondern führt beide Lesarten in einem Satz des Moduls vor (lesarten_weichen_ab_gdw). Der Wortlaut („eine Tätigkeit, die den Ärzten vorbehalten ist“) sagt dazu nichts.

## Befunde

* **Alle Merkmale sind nötig (`beurteile_faelle`):** fehlende Ausbildung, vorbehaltene Tätigkeit, größere Zahl von Menschen, Gewerbsmäßigkeit und Vorsatz.
* **Lesarten (`lesarten_weichen_ab_gdw`):** Sie weichen genau dann ab, wenn die Tätigkeit keine medizinisch-wissenschaftliche Grundlage hat (Geistheilung) oder das offen ist.
* **Vergehen (`vergehen_grenzen`):** drei Monate oder 180 Tagessätze; der Rahmen ist der mildeste dieses Pakets.
* **Annahmen:** Alle Merkmale sind Wertungen (Voreinstellung `offen`); „größere Zahl von Menschen“ und „gewerbsmäßig“ (§ 70) legt das Modell nicht fest.

## Nicht modelliert

* Das Ärztegesetz (was Ärzten vorbehalten ist), Unrechtsbewusstsein (§ 9), Konkurrenzen, Strafzumessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 184 StGB (Kurpfuscherei; Spannung OGH und OLG zur medizinischen Rationalität), OGH RS0095000, RS0094970, OLG RG0000047 | `beurteile_faelle`, `lesarten_weichen_ab_gdw`, `geistheilung`, `vergehen_grenzen`

namespace AustrianLawLean.StGB.Kurpfuscherei

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis aus)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart Deliktsart)

/-- Lesart der Frage, ob die Tätigkeit auf medizinisch-wissenschaftlichen Erkenntnissen beruhen muss. -/
inductive Lesart where
  /-- Unerheblich (OGH RS0094970). -/
  | ogh
  /-- Verlangt (OLG, RG0000047: nur Tätigkeiten mit einem Mindestmaß an Rationalität). -/
  | olg
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 184. -/
structure Kurpfuscherei where
  /-- Der Täter hat die zur Ausübung des ärztlichen Berufes erforderliche Ausbildung nicht erhalten (Wertung). -/
  ohneAusbildung : Wertung := .offen
  /-- Die Tätigkeit ist den Ärzten vorbehalten (OGH RS0095000, RS0094964; Wertung). -/
  vorbehaltstaetigkeit : Wertung := .offen
  /-- Die Tätigkeit beruht auf medizinisch-wissenschaftlichen Erkenntnissen (Wertung; nur in der Lesart `olg` wirksam). -/
  wissenschaftlich : Wertung := .offen
  /-- Sie wird in Bezug auf eine größere Zahl von Menschen ausgeübt (Wertung). -/
  groessereZahl : Wertung := .offen
  /-- Sie wird gewerbsmäßig ausgeübt (§ 70; Wertung). -/
  gewerbsmaessig : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen

/-- Strafdrohung des § 184: bis zu drei Monaten oder Geldstrafe bis zu 180 Tagessätzen. -/
def rahmen184 : Rahmen := Rahmen.bisOderGeld 3 180

/-- Die Vorbehaltstätigkeit im Sinn der Lesart. -/
def Kurpfuscherei.taetigkeit (l : Lesart) (k : Kurpfuscherei) : Wertung :=
  match l with
  | .ogh => k.vorbehaltstaetigkeit
  | .olg => und k.vorbehaltstaetigkeit k.wissenschaftlich

/-- **§ 184 StGB:** Ausbildung fehlt, Vorbehaltstätigkeit, größere Zahl, gewerbsmäßig, vorsätzlich.
    @key p184/t1 -/
def Kurpfuscherei.beurteile (l : Lesart) (k : Kurpfuscherei) : Ergebnis :=
  aus (und k.ohneAusbildung (und (k.taetigkeit l) (und k.groessereZahl (und k.gewerbsmaessig k.vorsatz)))) rahmen184

/-- Beispiel: alle Merkmale stehen fest, auch die wissenschaftliche Grundlage. -/
def beispiel : Kurpfuscherei := ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩

/-- **Satz (alle Merkmale nötig):** Jedes feststehend fehlende Merkmal ergibt „nicht erfüllt“, ein offenes Merkmal offen. -/
theorem beurteile_faelle :
    beispiel.beurteile .ogh = .strafbar (Rahmen.bisOderGeld 3 180) ∧ beispiel.beurteile .olg = .strafbar (Rahmen.bisOderGeld 3 180) ∧
    { beispiel with ohneAusbildung := .nein }.beurteile .ogh = .nichtErfuellt ∧
    { beispiel with vorbehaltstaetigkeit := .nein }.beurteile .ogh = .nichtErfuellt ∧
    { beispiel with groessereZahl := .nein }.beurteile .ogh = .nichtErfuellt ∧
    { beispiel with gewerbsmaessig := .nein }.beurteile .ogh = .nichtErfuellt ∧
    { beispiel with vorsatz := .nein }.beurteile .ogh = .nichtErfuellt ∧
    { beispiel with groessereZahl := .offen }.beurteile .ogh = .offen ∧
    { beispiel with groessereZahl := .offen, vorsatz := .nein }.beurteile .ogh = .nichtErfuellt := by decide

/-- **Satz (Lesarten):** Die Lesarten der Vorbehaltstätigkeit weichen genau dann ab, wenn die Tätigkeit vorbehalten ist, aber nicht feststehend
    wissenschaftlich, oder wenn die Vorbehaltstätigkeit offen und die wissenschaftliche Grundlage verneint ist. -/
theorem lesarten_weichen_ab_gdw (k : Kurpfuscherei) :
    k.taetigkeit .ogh ≠ k.taetigkeit .olg ↔
      ((k.vorbehaltstaetigkeit = .ja ∧ k.wissenschaftlich ≠ .ja) ∨ (k.vorbehaltstaetigkeit = .offen ∧ k.wissenschaftlich = .nein)) := by
  obtain ⟨a, v, w, g, e, o⟩ := k
  cases v <;> cases w <;> simp [Kurpfuscherei.taetigkeit, und]

/-- **Satz (Geistheilung, Beispiel zu RG0000047):** Nach der Lesart des OGH erfüllt, nach der des OLG nicht; ist die Rationalität offen, ist das Ergebnis nach der
    OLG-Lesart offen. -/
theorem geistheilung :
    let k : Kurpfuscherei := { beispiel with wissenschaftlich := .nein }
    k.beurteile .ogh = .strafbar rahmen184 ∧ k.beurteile .olg = .nichtErfuellt ∧
    { k with wissenschaftlich := .offen }.beurteile .olg = .offen ∧ { k with wissenschaftlich := .offen }.beurteile .ogh = .strafbar rahmen184 := by decide

/-- **Satz (Strafdrohung, § 17):** drei Monate oder 180 Tagessätze; Vergehen. -/
theorem vergehen_grenzen :
    rahmen184 = ⟨0, .monate 3, some 180⟩ ∧ deliktsart true rahmen184.strafdrohung = .vergehen := by decide

end AustrianLawLean.StGB.Kurpfuscherei
