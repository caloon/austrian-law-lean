-- Negativkontrolle NC11 (Grundlagen.Wertung, Informationsordnung).
-- FALSCH BEHAUPTET: `ja` sei höchstens so bestimmt wie `offen` (`ja ⊑ offen`). Richtig ist nur `offen ⊑ ja`:
-- Eine entschiedene Wertung wird von keiner anderen verfeinert.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.Grundlagen.Wertung
open scoped AustrianLawLean.Grundlagen.Wertung.Wertung

example : Wertung.ja ⊑ Wertung.offen := by decide
