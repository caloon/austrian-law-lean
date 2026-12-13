-- Negativkontrolle NC05 (KStG, falscher Steuersatz).
-- FALSCH BEHAUPTET: Der Körperschaftsteuersatz 2026 sei 24 %. Richtig: 23 % ab dem Kalenderjahr 2024
-- (§ 22 Abs 1 KStG); 24 % galt nur 2023.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.KStG.Koerperschaftsteuer

open AustrianLawLean.KStG.Koerperschaftsteuer

example : satz 2026 = some 24 := by decide
