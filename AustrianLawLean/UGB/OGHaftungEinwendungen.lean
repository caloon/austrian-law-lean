import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Offene Gesellschaft: Einwendungen des Gesellschafters und Haftung des Eintretenden (§§ 129, 130 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 129 (`NOR40165286`), § 130 (`NOR40069846`).

Wird ein Gesellschafter wegen einer Verbindlichkeit der Gesellschaft in Anspruch genommen (§ 128: unbeschränkte, solidarische Haftung, Modul `Personengesellschaften`), regelt § 129, welche Einwendungen er hat: die der Gesellschaft, ein Leistungsverweigerungsrecht solange sie anfechten oder aufrechnen kann, und keine Zwangsvollstreckung gegen ihn aus einem Titel gegen die Gesellschaft. § 130 lässt den Eintretenden für die Verbindlichkeiten haften, die vor seinem Eintritt begründet wurden, ohne Rücksicht auf die Firma, und erklärt entgegenstehende Vereinbarungen Dritten gegenüber für unwirksam. Die Haftung selbst und die Nachhaftung des Ausgeschiedenen (§ 160) liegen im Modul `Personengesellschaften` und sind dort modelliert (Abschnitt „Haftung“).

Zitate:
* **§ 129 UGB:**
  * § 129 Abs 1: „Wird ein Gesellschafter wegen einer Verbindlichkeit der Gesellschaft in Anspruch genommen, so kann er Einwendungen, die nicht in seiner Person begründet sind, nur insoweit geltend machen, als sie von der Gesellschaft erhoben werden können.“
  * § 129 Abs 2 Satz 1: „Der Gesellschafter kann die Befriedigung des Gläubigers verweigern, solange der Gesellschaft das Recht zusteht, das ihrer Verbindlichkeit zu Grunde liegende Rechtsgeschäft anzufechten oder ihre Verbindlichkeit durch Aufrechnung mit einer fälligen Forderung zu erfüllen.“
  * § 129 Abs 4: „Aus einem gegen die Gesellschaft gerichteten vollstreckbaren Schuldtitel findet die Zwangsvollstreckung gegen die Gesellschafter nicht statt.“
* **§ 130 UGB:**
  * § 130 Abs 1: „Wer in eine bestehende Gesellschaft eintritt, haftet gleich den anderen Gesellschaftern nach Maßgabe der §§ 128, 129 für die vor seinem Eintritt begründeten Verbindlichkeiten der Gesellschaft, ohne Unterschied, ob die Firma geändert wird oder nicht.“
  * § 130 Abs 2: „Eine entgegenstehende Vereinbarung ist Dritten gegenüber unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 129 (0 Treffer), § 130 (0 Treffer). Das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 129 Abs 1: Der Satz regelt Einwendungen, die „nicht in seiner Person begründet“ sind; „nur insoweit“ nennt eine notwendige Bedingung und sagt nicht, dass sie genügt: Ist die Einwendung nicht von der Gesellschaft erhebbar, gibt das Modell `some false`, sonst `none`. Über Einwendungen in der Person des Gesellschafters sagt der Satz ebenfalls nichts (`none`), nicht „zulässig“ und nicht „unzulässig“.
* § 129 Abs 2 Satz 1: „solange … zusteht“ nennt das Recht zur Anfechtung oder zur Aufrechnung als Voraussetzung des Leistungsverweigerungsrechts; fehlen beide, gibt der Satz das Recht nicht, sagt aber nichts über andere Gründe zur Verweigerung (`Wertung.offen`, nicht `Wertung.nein`).
* § 129 Abs 2 Satz 2: aufgehoben durch BGBl. I Nr. 83/2014; die Nummerierung („(3)“) im Dokument ist ein Rest der Aufhebung.
* § 129 Abs 4: Gesichert ist nur der Titel „gegen die Gesellschaft“; für einen Titel gegen den Gesellschafter selbst sagt der Satz nichts (`Wertung.offen`).
* § 130 Abs 1: „vor seinem Eintritt begründet“: Eine Verbindlichkeit, die am Tag des Eintritts begründet wird, lässt der Text offen (Modell: `Eintrittshaftung.offen`); spätere sind nicht von § 130 erfasst (`Eintrittshaftung.nichtErfasst`, nicht „keine Haftung“: dafür gilt § 128).
* § 130 Abs 2: Dritten gegenüber unwirksam; im Innenverhältnis der Gesellschafter sagt der Satz nichts (`Wertung.offen`).

## Befunde

* **Einwendungen der Gesellschaft, Leistungsverweigerung, Vollstreckungsschutz (`OGHaftungEinwendungen.og_haftung_einwendung_beispiele`, `OGHaftungEinwendungen.og_haftung_verweigerung_beispiele`, `OGHaftungEinwendungen.og_haftung_vollstreckung_beispiele`).**
* **Haftung des Eintretenden für Altverbindlichkeiten, unabhängig von der Firma, Vereinbarung nur im Innenverhältnis offen (`OGHaftungEinwendungen.og_haftung_eintritt_beispiele`, `OGHaftungEinwendungen.firma_unerheblich`, `OGHaftungEinwendungen.og_haftung_abrede_beispiele`).**

**Annahmen:** (1) Ob eine Einwendung „in der Person“ des Gesellschafters begründet ist und ob die Gesellschaft sie erheben kann, ist feststehende Eingabe. (2) Daten sind Kalendertage; der Tag der Begründung zählt vor, an oder nach dem Eintritt. (3) „Dritter“ ist jeder Gläubiger der Gesellschaft.

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 25 Mutanten, 24 gültig, 24 getötet, 0 überlebt, 1 ungültig. Satz `firma_unerheblich`: allgemeine Aussage über einen bewusst wirkungslosen Parameter (Unterstrich), ohne brechenden Mutanten. Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* @nicht-modelliert p129/abs2/satz2: Aufgehoben durch BGBl. I Nr. 83/2014; der Satz hat keinen Inhalt mehr.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 129, 130 UGB (Einwendungen des Gesellschafters, Haftung des Eintretenden) | `og_haftung_einwendung_beispiele`, `og_haftung_verweigerung_beispiele`, `og_haftung_eintritt_beispiele`, `firma_unerheblich`

namespace AustrianLawLean.UGB.OGHaftungEinwendungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 129: Einwendungen -/

/-- Eine Einwendung, die ein auf eine Verbindlichkeit der Gesellschaft in Anspruch genommener Gesellschafter erhebt. -/
structure Einwendung where
  /-- Die Einwendung ist in der Person des Gesellschafters begründet. -/
  inDerPerson : Bool
  /-- Die Gesellschaft kann die Einwendung erheben. -/
  vonGesellschaftErhebbar : Bool
  deriving DecidableEq, Repr

/-- § 129 Abs 1: Einwendungen, die nicht in seiner Person begründet sind, kann der Gesellschafter nur insoweit geltend machen, als sie von der Gesellschaft erhoben werden können. Das ist eine notwendige
    Bedingung: Eine nicht in der Person begründete Einwendung, die die Gesellschaft nicht erheben kann, ist nicht zulässig (`some false`); sonst sagt der Satz nichts (`none`),
    auch nicht für Einwendungen in der Person.
    @key p129/abs1 -/
def einwendungZulaessig (e : Einwendung) : Option Bool :=
  if !e.inDerPerson && !e.vonGesellschaftErhebbar then some false else none

theorem og_haftung_einwendung_beispiele :
    einwendungZulaessig ⟨false, true⟩ = none ∧ einwendungZulaessig ⟨false, false⟩ = some false ∧
    einwendungZulaessig ⟨true, true⟩ = none ∧ einwendungZulaessig ⟨true, false⟩ = none := by
  decide

/-- § 129 Abs 2 Satz 1: Der Gesellschafter kann die Befriedigung des Gläubigers verweigern, solange der Gesellschaft das Recht zusteht, das der Verbindlichkeit zugrunde liegende Rechtsgeschäft
    anzufechten oder ihre Verbindlichkeit durch Aufrechnung mit einer fälligen Forderung zu erfüllen. Fehlen beide Rechte, gibt der Satz das Recht nicht; über andere Gründe sagt er nichts (`offen`).
    @key p129/abs2/satz1 -/
def leistungsverweigerung (anfechtungsrechtDerGesellschaft aufrechnungMitFaelligerForderungMoeglich : Bool) : Wertung :=
  if anfechtungsrechtDerGesellschaft || aufrechnungMitFaelligerForderungMoeglich then .ja else .offen

theorem og_haftung_verweigerung_beispiele :
    leistungsverweigerung true false = .ja ∧ leistungsverweigerung false true = .ja ∧ leistungsverweigerung true true = .ja ∧
    leistungsverweigerung false false = .offen := by
  decide

/-- Aus welchem Titel die Zwangsvollstreckung betrieben wird. -/
inductive Titel where
  /-- Ein gegen die Gesellschaft gerichteter vollstreckbarer Schuldtitel. -/
  | gegenGesellschaft
  /-- Ein Titel gegen den Gesellschafter selbst. -/
  | gegenGesellschafter
  deriving DecidableEq, Repr

/-- § 129 Abs 4: Aus einem gegen die Gesellschaft gerichteten vollstreckbaren Schuldtitel findet die Zwangsvollstreckung gegen die Gesellschafter nicht statt. Für einen Titel gegen den
    Gesellschafter sagt der Absatz nichts (`Wertung.offen`).
    @key p129/abs4 -/
def vollstreckungGegenGesellschafter : Titel → Wertung
  | .gegenGesellschaft => .nein
  | .gegenGesellschafter => .offen

theorem og_haftung_vollstreckung_beispiele :
    vollstreckungGegenGesellschafter .gegenGesellschaft = .nein ∧ vollstreckungGegenGesellschafter .gegenGesellschafter = .offen := by
  decide

/-! ## § 130: Eintretender -/

/-- Die Haftung des Eintretenden nach § 130. -/
inductive Eintrittshaftung where
  /-- Er haftet gleich den anderen Gesellschaftern nach Maßgabe der §§ 128, 129. -/
  | haftetGleichAndere
  /-- § 130 erfasst die Verbindlichkeit nicht (für sie gilt die allgemeine Haftung nach § 128). -/
  | nichtErfasst
  /-- Das hängt davon ab, ob die Verbindlichkeit vor oder mit dem Eintritt begründet wurde (derselbe Tag). -/
  | offen
  deriving DecidableEq, Repr

/-- § 130 Abs 1: Wer in eine bestehende Gesellschaft eintritt, haftet gleich den anderen Gesellschaftern nach Maßgabe der §§ 128, 129 für die vor seinem Eintritt begründeten Verbindlichkeiten der
    Gesellschaft, ohne Unterschied, ob die Firma geändert wird oder nicht (`_firmaGeaendert`).
    @key p130/abs1 -/
def haftungAltverbindlichkeit (begruendet eintritt : Datum) (_firmaGeaendert : Bool) : Eintrittshaftung :=
  if Datum.lt begruendet eintritt then .haftetGleichAndere
  else if begruendet = eintritt then .offen
  else .nichtErfasst

theorem og_haftung_eintritt_beispiele :
    haftungAltverbindlichkeit ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ false = .haftetGleichAndere ∧
    haftungAltverbindlichkeit ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false = .offen ∧
    haftungAltverbindlichkeit ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ false = .nichtErfasst ∧
    -- Monats- und Jahresgrenzen
    haftungAltverbindlichkeit ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ false = .haftetGleichAndere ∧
    haftungAltverbindlichkeit ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ true = .haftetGleichAndere := by
  decide

/-- Die Firma, ob geändert oder nicht, ändert an der Haftung nichts. -/
theorem firma_unerheblich (b e : Datum) : haftungAltverbindlichkeit b e true = haftungAltverbindlichkeit b e false := rfl

/-- § 130 Abs 2: Eine entgegenstehende Vereinbarung ist Dritten gegenüber unwirksam (`dritterGegenueber`: Wirkung gegenüber einem Gläubiger); im Innenverhältnis sagt der Absatz nichts (`Wertung.offen`).
    @key p130/abs2 -/
def abredeWirksam (dritterGegenueber : Bool) : Wertung := if dritterGegenueber then .nein else .offen

theorem og_haftung_abrede_beispiele : abredeWirksam true = .nein ∧ abredeWirksam false = .offen := by decide

end AustrianLawLean.UGB.OGHaftungEinwendungen
