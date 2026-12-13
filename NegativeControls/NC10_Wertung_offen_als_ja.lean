-- Negativkontrolle NC10 (Grundlagen.Wertung, offen als ja).
-- FALSCH BEHAUPTET: „ja und offen“ ergebe `ja`. Richtig (Kleene): `offen`. Ein offenes Teilergebnis darf nie
-- als bejaht ausgegeben werden („Offen ist nie erlaubt, wirksam oder ein Anspruch“).
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.Grundlagen.Wertung

example : Wertung.und .ja .offen = .ja := by decide
