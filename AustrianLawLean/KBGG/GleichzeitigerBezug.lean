import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto

/-!
# Gleichzeitiger Bezug beider Elternteile (§ 5d KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 5d (`NOR40182308`).

Zitate:
* **§ 5d KBGG:**
  * § 5d: „Abweichend von § 2 Abs. 2 können die Eltern aus Anlass des erstmaligen Wechsels gleichzeitig Kinderbetreuungsgeld in der Dauer von bis zu 31 Tagen in Anspruch nehmen, wodurch sich die Anspruchsdauer um diese Tage reduziert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: Den Grundsatz (kein gleichzeitiger Bezug beider Elternteile) regelt § 2 Abs 2, modelliert in
`AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.gleichzeitigerBezugAusgeschlossen`. Der Bezugsplan des älteren Moduls
`AustrianLawLean.KBGG.Kinderbetreuungsgeld` (`bezugGueltig`) zählt die Tage jedes Elternteils je für sich; die Tage des
gleichzeitigen Bezugs zählen dort also doppelt, was genau der Verkürzung der Anspruchsdauer nach § 5d entspricht.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 5d (0 Treffer). 0 Treffer heißt nur: Unter „KBGG §5d“ ist im RIS
(Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten.

## Befunde

* **Ausnahme vom Verbot (`gleichzeitig_zulaessig_beispiele`):** Gleichzeitiger Bezug ist zulässig, wenn es keine Überschneidung gibt,
  oder aus Anlass des erstmaligen Wechsels bis zu 31 Tage; 32 Tage oder ein späterer Wechsel sind ausgeschlossen.
* **Anspruchsdauer (`dauer_nach_gleichzeitigem`, `kalendertage_bei_gleichzeitigem`):** Die Tage des gleichzeitigen Bezugs zählen für
  beide Elternteile; die Zahl der Kalendertage, an denen mindestens ein Elternteil bezieht, ist um die Überschneidung kleiner als
  die Summe der Bezugstage und deshalb höchstens `kontoMaxMitPartner` abzüglich der Überschneidung.

**Annahmen:** (1) „Aus Anlass des erstmaligen Wechsels“ ist die Eingabe `anlassErstmaligerWechsel`; ob ein bestimmter Zeitraum noch
„aus Anlass“ liegt, ist eine Wertung des Falles und hier nicht berechnet. (2) „Bis zu 31 Tage“ schließt 31 ein.

## Nicht modelliert

* Die Lage der 31 Tage um den Wechsel (vor oder nach dem Wechselzeitpunkt) und die Mitteilung an den Krankenversicherungsträger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5d KBGG | `gleichzeitig_zulaessig_beispiele`, `kalendertage_bei_gleichzeitigem`

namespace AustrianLawLean.KBGG.GleichzeitigerBezug

open AustrianLawLean.KBGG.Kinderbetreuungsgeld (Bezug bezugGueltig kontoMaxMitPartner)
open AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto (gleichzeitigerBezugAusgeschlossen)

/-- Höchstdauer des gleichzeitigen Bezugs aus Anlass des erstmaligen Wechsels in Tagen (§ 5d). -/
def gleichzeitigHoechstTage : Nat := 31

/-- § 5d: Abweichend von § 2 Abs 2 können die Eltern aus Anlass des erstmaligen Wechsels gleichzeitig Kinderbetreuungsgeld in der
    Dauer von bis zu 31 Tagen beziehen; sonst bleibt der gleichzeitige Bezug ausgeschlossen.
    @key p5d/t1 -/
def gleichzeitigerBezugZulaessig (anlassErstmaligerWechsel : Bool) (ueberschneidungTage : Nat) : Bool :=
  !gleichzeitigerBezugAusgeschlossen ueberschneidungTage ||
    (anlassErstmaligerWechsel && decide (ueberschneidungTage ≤ gleichzeitigHoechstTage))

/-- Befund: Keine Überschneidung ist immer zulässig; mit Anlass bis 31 Tage, mit 32 oder ohne Anlass nicht. -/
theorem gleichzeitig_zulaessig_beispiele :
    gleichzeitigerBezugZulaessig false 0 = true ∧ gleichzeitigerBezugZulaessig true 0 = true ∧
    gleichzeitigerBezugZulaessig true 1 = true ∧ gleichzeitigerBezugZulaessig true 31 = true ∧
    gleichzeitigerBezugZulaessig true 32 = false ∧ gleichzeitigerBezugZulaessig false 1 = false ∧
    gleichzeitigerBezugZulaessig false 31 = false := by decide

/-- § 5d: Die Anspruchsdauer reduziert sich um die Tage des gleichzeitigen Bezugs (nicht unter 0). -/
def dauerNachGleichzeitigem (restdauerTage ueberschneidungTage : Nat) : Nat := restdauerTage - ueberschneidungTage

/-- Befund: Beispiele und Grenze. -/
theorem dauer_nach_gleichzeitigem :
    dauerNachGleichzeitigem 365 31 = 334 ∧ dauerNachGleichzeitigem 365 0 = 365 ∧ dauerNachGleichzeitigem 20 31 = 0 := by decide

/-- Zahl der Kalendertage, an denen mindestens ein Elternteil bezieht: die Summe der Bezugstage beider, vermindert um die
    Überschneidung. -/
def kalendertage (b : Bezug) (ueberschneidungTage : Nat) : Nat := b.e1 + b.e2 - ueberschneidungTage

/-- Ein Bezugsplan mit gleichzeitigem Bezug ist gültig, wenn der gleichzeitige Bezug zulässig ist und der Plan (dessen Tage je
    Elternteil gezählt sind) nach `bezugGueltig` gültig ist. -/
def planGueltig (d : Nat) (b : Bezug) (anlassErstmaligerWechsel : Bool) (ueberschneidungTage : Nat) : Bool :=
  gleichzeitigerBezugZulaessig anlassErstmaligerWechsel ueberschneidungTage && bezugGueltig d b

/-- Befund: In einem gültigen Plan liegt die Zahl der Kalendertage höchstens bei der Höchstdauer mit Partner, abzüglich der
    Überschneidung. -/
theorem kalendertage_bei_gleichzeitigem (d : Nat) (b : Bezug) (a : Bool) (u : Nat) (h : planGueltig d b a u = true)
    (_hu : u ≤ b.e1 + b.e2) : kalendertage b u + u ≤ kontoMaxMitPartner d := by
  have h2 : bezugGueltig d b = true := by
    unfold planGueltig at h
    simp only [Bool.and_eq_true] at h
    exact h.2
  have h3 := AustrianLawLean.KBGG.Kinderbetreuungsgeld.gueltiger_bezug_hoechstens_max d b h2
  unfold kalendertage
  omega

/-- Nicht-Leerheit: Bei 365 gewählten Tagen sind 250 plus 206 Tage mit 20 Tagen gleichzeitigem Bezug aus Anlass des Wechsels ein
    gültiger Plan, mit 32 Tagen oder ohne Anlass nicht; die Kalendertage sind dann 436. -/
example : planGueltig 365 ⟨250, 206, 1, 206⟩ true 20 = true ∧ planGueltig 365 ⟨250, 206, 1, 206⟩ true 32 = false ∧
    planGueltig 365 ⟨250, 206, 1, 206⟩ false 20 = false ∧ kalendertage ⟨250, 206, 1, 206⟩ 20 = 436 := by decide

end AustrianLawLean.KBGG.GleichzeitigerBezug
