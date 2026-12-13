-- Negativkontrolle NC01 (Datum, Klemmregel).
-- FALSCH BEHAUPTET: Ein Monat nach dem 31. Jänner 2027 sei der 3. März 2027. Richtig ist die Klemmregel
-- (§ 902 Abs 2 ABGB, § 32 Abs 2 AVG): der letzte Tag des Zielmonats, also der 28. Februar 2027.
-- Ein Modell, das stattdessen überläuft, wäre für Fristen um bis zu drei Tage falsch.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen

example : Datum.plusMonate ⟨2027, 1, 31⟩ 1 = ⟨2027, 3, 3⟩ := by decide
