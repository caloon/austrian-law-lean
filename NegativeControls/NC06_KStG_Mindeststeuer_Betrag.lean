-- Negativkontrolle NC06 (KStG, falscher Betrag).
-- FALSCH BEHAUPTET: Die Mindeststeuer einer GmbH betrage je Vierteljahr 120 Euro (12 000 Cent). Richtig:
-- 5 % eines Viertels von 10 000 Euro = 125 Euro (§ 24 Abs 4 Z 1 KStG, § 6 GmbHG), also 12 500 Cent.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.KStG.Koerperschaftsteuer

open AustrianLawLean.KStG.Koerperschaftsteuer

example : mindeststeuerViertel = 12000 := by decide
