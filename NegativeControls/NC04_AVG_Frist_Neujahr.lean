-- Negativkontrolle NC04 (AVG, Fristende an einem freien Tag).
-- FALSCH BEHAUPTET: Eine Beschwerdefrist von vier Wochen ab Freitag, 4. Dezember 2026, ende am Freitag,
-- 1. Jänner 2027. Das ist Neujahr (und Samstag und Sonntag folgen): richtig ist Montag, 4. Jänner 2027
-- (§ 33 Abs 2 AVG). Die Kontrolle fängt ein Modell, das die Verschiebung vergisst.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.AVG.Fristen

open AustrianLawLean.AVG.Fristen

example : fristEndeWochen kalender2026 (tagNr 2026 12 4) 4 = tagNr 2027 1 1 := by decide
