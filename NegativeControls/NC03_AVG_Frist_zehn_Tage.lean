-- Negativkontrolle NC03 (AVG, Frist nach Tagen, Zahl um eins daneben).
-- FALSCH BEHAUPTET: Eine Frist von zehn Tagen ab Freitag, 4. Dezember 2026, ende am Dienstag, 15. Dezember 2026.
-- Richtig: rechnerisch Montag, 14. Dezember 2026 (§ 32 Abs 1 AVG; kein freier Tag).
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.AVG.Fristen

open AustrianLawLean.AVG.Fristen

example : fristEndeTage kalender2026 (tagNr 2026 12 4) 10 = tagNr 2026 12 15 := by decide
