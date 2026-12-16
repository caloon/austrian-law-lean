import AustrianLawLean.Grundlagen.Wertung

/-!
# Partnerschaftstäuschung (§ 193a StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 193a (`NOR40173693`).

Zitat:
* **§ 193a StGB:** „Wer einen anderen durch Täuschung über Tatsachen, derentwegen die Auflösung der eingetragenen Partnerschaft begehrt werden kann, verleitet, mit ihm eine eingetragene Partnerschaft zu begründen, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Der Täter ist nur dann zu bestrafen, wenn die eingetragene Partnerschaft wegen der Täuschung erfolgreich aufgelöst worden ist. Auch ist er nur auf Verlangen des Verletzten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt zu einem Sachverhalt an, ob der Tatbestand erfüllt ist, welche Strafdrohung gilt, ob die Bedingung der Strafbarkeit nach
Abs 2 Satz 1 vorliegt und ob die Tat nach Abs 2 Satz 2 verfolgt werden darf. „Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie
„straflos“; fehlende Angaben (Wertungen) führen zu `offen`. Das Modul legt keinen allgemeinen Baustein an; `Rahmen` und `Ergebnis` sind
lokal und schmal. Spätere Zusammenführung: `Strafrahmen` aus dem Baustein-Modul des Allgemeinen Teils (Paket 1).

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 193a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Es gibt keinen Rechtssatz, der
hier einzuordnen wäre.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (kein Rechtssatz).

**Wortlautfragen:**
* „Tatsachen, derentwegen die Auflösung der eingetragenen Partnerschaft begehrt werden kann“: Der Wortlaut nennt die Tatsachen nicht
  selbst, er verweist auf das Auflösungsrecht (EPG). Das Modell überlässt die Einordnung dem Aufrufer (Wertung taeuschungUeberAufloesungsgrund).
* Abs 2 Satz 1 („erfolgreich aufgelöst“): Ob eine noch laufende oder erst später erfolgende Auflösung genügt, sagt der Wortlaut nicht;
  das Modell kennt nur den Stand ‚aufgelöst wegen der Täuschung‘ (Wertung) und liefert sonst bedingungFehlt oder offen.

## Befunde

* **Drei Ausgänge für die Bedingung (`beispiele`):** Mit erfüllter Bedingung liegt die Strafdrohung bei 12 Monaten oder 720 Tagessätzen; ohne
  erfolgreiche Auflösung ist der Täter nicht zu bestrafen (`ohne_aufloesung_nicht_strafbar`); ist die Auflösung offen, ist auch das
  Ergebnis offen.
* **Verfolgung nur auf Verlangen (`ohne_verlangen_nicht_verfolgbar`):** Ohne Verlangen des Verletzten ist die Verfolgung ausgeschlossen, auch
  wenn der Tatbestand offen ist (feststehend schlägt offen); mit Verlangen folgt die Verfolgbarkeit der Strafbarkeit.

**Annahmen:**
* Alle Begriffe, die der Wortlaut offen lässt (Täuschung, Verleiten, Vorsatz, Auflösung wegen der Täuschung), sind Wertungen mit der
  Voreinstellung `offen`; ohne Vorsatz (§ 7 Abs 1 StGB, nur vorsätzliches Handeln ist strafbar, wenn das Gesetz nichts anderes bestimmt) ist
  der Tatbestand nicht erfüllt.
* Das Verlangen des Verletzten ist eine Tatsache (Pflichtfeld); wie es erklärt wird und bis wann, regelt das Modell nicht.

## Nicht modelliert

* Die Voraussetzungen der Auflösung der eingetragenen Partnerschaft selbst (EPG), Verjährung, Tagessatzhöhe (§ 19 StGB), Konkurrenz.
* Die Frist und Form des Verlangens des Verletzten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 193a StGB (Täuschung über eine Partnerschaft, Verlangen des Verletzten), OGH  | `ohne_aufloesung_nicht_strafbar`, `ohne_verlangen_nicht_verfolgbar`, `mit_verlangen_wie_strafbar`

namespace AustrianLawLean.StGB.Partnerschaftstaeuschung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen (`none`: keine Geldstrafe). -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 193a: Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Täuschung über Tatsachen, derentwegen die Auflösung der eingetragenen Partnerschaft begehrt werden kann (Abs 1; Wertung). -/
  taeuschungUeberAufloesungsgrund : Wertung := .offen
  /-- Der andere wurde dadurch verleitet, mit dem Täter eine eingetragene Partnerschaft zu begründen (Abs 1; Wertung). -/
  verleitet : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die eingetragene Partnerschaft ist wegen der Täuschung erfolgreich aufgelöst worden (Abs 2 Satz 1; Wertung). -/
  aufgeloestWegenTaeuschung : Wertung := .offen
  deriving Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand des Abs 1 ist nicht erfüllt. -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt, aber die Bedingung der Strafbarkeit (Abs 2 Satz 1) fehlt: der Täter ist nicht zu bestrafen. -/
  | bedingungFehlt
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Tatbestand des Abs 1 als Wertung (Kleene-Und aller Merkmale samt Vorsatz).
    @key p193a/abs1 -/
def tatbestand (s : Sachverhalt) : Wertung :=
  und (und s.taeuschungUeberAufloesungsgrund s.verleitet) s.vorsatz

/-- Die Strafdrohung des Abs 1: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen.
    @key p193a/abs1 -/
def rahmen : Rahmen := ⟨12, some 720⟩

/-- Prüfung: Tatbestand (Abs 1), dann die Bedingung der Strafbarkeit (Abs 2 Satz 1: „nur dann zu bestrafen, wenn … erfolgreich aufgelöst“).
    Feststehende Ausschlüsse gehen offenen Wertungen vor: Steht fest, dass die Auflösung nicht erfolgt ist, ist der Täter nicht zu
    bestrafen, auch wenn der Tatbestand offen ist; ein offener Tatbestand bei erfüllter Bedingung bleibt `offen`.
    @key p193a/abs2/satz1 -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  match tatbestand s, s.aufgeloestWegenTaeuschung with
  | nein, _ => .keinTatbestand
  | _, nein => .bedingungFehlt
  | ja, ja => .strafbar rahmen
  | _, _ => .offen

/-- Antwort auf „strafbar?“ als Wertung: `ja` nur bei `strafbar`, `nein` bei `keinTatbestand` und `bedingungFehlt`, sonst `offen`. -/
def strafbarW (s : Sachverhalt) : Wertung :=
  match beurteile s with
  | .strafbar _ => ja
  | .offen => offen
  | _ => nein

/-- Die Tat darf verfolgt werden (Abs 2 Satz 2: „nur auf Verlangen des Verletzten zu verfolgen“): ohne Verlangen nie; mit Verlangen, wenn die Tat strafbar ist.
    @key p193a/abs2/satz2 -/
def verfolgbar (s : Sachverhalt) (verlangenDesVerletzten : Bool) : Wertung :=
  if verlangenDesVerletzten then strafbarW s else nein

/-- Ein Sachverhalt, in dem alles erfüllt ist (Beispiel). -/
def voll : Sachverhalt :=
  { taeuschungUeberAufloesungsgrund := .ja, verleitet := .ja, vorsatz := .ja, aufgeloestWegenTaeuschung := .ja }

/-- Befund: Alle Ausgänge und die Strafdrohung (12 Monate oder 720 Tagessätze); jedes Merkmal einzeln verneint oder offen. -/
theorem beispiele :
    beurteile voll = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with taeuschungUeberAufloesungsgrund := .nein } = .keinTatbestand ∧
    beurteile { voll with verleitet := .nein } = .keinTatbestand ∧
    beurteile { voll with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with aufgeloestWegenTaeuschung := .nein } = .bedingungFehlt ∧
    beurteile { voll with taeuschungUeberAufloesungsgrund := .offen } = .offen ∧
    beurteile { voll with verleitet := .offen } = .offen ∧
    beurteile { voll with vorsatz := .offen } = .offen ∧
    beurteile { voll with aufgeloestWegenTaeuschung := .offen } = .offen := by
  decide

/-- **Satz (Abs 2 Satz 1):** Ist die Partnerschaft nicht wegen der Täuschung aufgelöst worden, ist der Täter nicht zu bestrafen: nie `strafbar`,
    auch nicht bei offenem Tatbestand (die Antwort auf „strafbar?“ ist `nein`, außer der Tatbestand scheidet ohnehin aus). -/
theorem ohne_aufloesung_nicht_strafbar (s : Sachverhalt) (h : s.aufgeloestWegenTaeuschung = nein) :
    strafbarW s = nein := by
  unfold strafbarW beurteile tatbestand
  cases s.taeuschungUeberAufloesungsgrund <;> cases s.verleitet <;> cases s.vorsatz <;> simp [h, und]

/-- Nicht-Leerheit von `ohne_aufloesung_nicht_strafbar`: bei offenem Tatbestand und fehlender Auflösung ist die Antwort `nein`, das Grundergebnis aber nicht strafbar. -/
example : strafbarW { voll with vorsatz := .offen, aufgeloestWegenTaeuschung := .nein } = nein := by decide

/-- **Satz (Abs 2 Satz 2):** Ohne Verlangen des Verletzten ist die Tat nicht verfolgbar, gleich welche Wertungen offen sind. -/
theorem ohne_verlangen_nicht_verfolgbar (s : Sachverhalt) : verfolgbar s false = nein := by
  simp [verfolgbar]

/-- **Satz (Abs 2 Satz 2):** Mit Verlangen folgt die Verfolgbarkeit der Strafbarkeit. -/
theorem mit_verlangen_wie_strafbar (s : Sachverhalt) : verfolgbar s true = strafbarW s := by
  simp [verfolgbar]

/-- Nicht-Leerheit: Der volle Sachverhalt mit Verlangen ist verfolgbar, ohne Verlangen nicht, bei offenem Vorsatz offen. -/
example :
    verfolgbar voll true = ja ∧ verfolgbar voll false = nein ∧ verfolgbar { voll with vorsatz := .offen } true = offen := by
  decide

end AustrianLawLean.StGB.Partnerschaftstaeuschung
