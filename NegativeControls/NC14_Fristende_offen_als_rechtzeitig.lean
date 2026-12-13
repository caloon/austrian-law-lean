-- Negativkontrolle NC14 (Grundlagen.Fristende, offen als ja).
-- FALSCH BEHAUPTET: Eine Handlung am 11. Tag sei rechtzeitig (`ja`), obwohl das Fristende offen zwischen dem
-- 10. und dem 12. Tag liegt (Karfreitag offen notifiziert). Richtig ist `offen`: `ja` gilt nur bis zum
-- frühesten möglichen Ende.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung

example : (Ende.offen 10 12).rechtzeitig 11 = Wertung.ja := by decide
