-- Negativkontrolle NC08 (UStG, falscher Betrag).
-- FALSCH BEHAUPTET: Die Umsatzsteuer auf ein Entgelt von 1 000 Euro (100 000 Cent) zum Normalsatz betrage
-- 210 Euro. Richtig: 20 % (§ 10 Abs 1 UStG), also 200 Euro (20 000 Cent).
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.UStG.Steuersatz

open AustrianLawLean.UStG.Steuersatz

example : steuer .normal 100000 = 21000 := by decide
