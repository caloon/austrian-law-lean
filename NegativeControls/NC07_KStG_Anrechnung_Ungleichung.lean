-- Negativkontrolle NC07 (KStG, falsche Ungleichungsrichtung).
-- FALSCH BEHAUPTET: Die Zahlung nach der Anrechnung der Mindeststeuer sei nie höher als die tatsächliche
-- Körperschaftsteuer. Falsch: im Verlustjahr (tatsächliche Steuer null) bleibt die Mindeststeuer als Zahlung
-- (§ 24 Abs 4 Z 4 KStG); richtig ist `mind ≤ zahlung`.
-- ERWARTET: omega could not prove the goal
import AustrianLawLean.KStG.Koerperschaftsteuer

open AustrianLawLean.KStG.Koerperschaftsteuer

theorem falsch (ist mind vor : Nat) : (abrechnung ist mind vor).zahlung ≤ ist := by
  unfold abrechnung; simp only; omega
