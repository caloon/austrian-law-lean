-- Negativkontrolle NC15 (IFG.Geheimhaltung, offen als „geheim“).
-- FALSCH BEHAUPTET: Ein Geschäftsgeheimnis (§ 6 Abs 1 Z 7 lit b IFG) mit offener Abwägung und offener
-- Erforderlichkeit sei „geheim“. Richtig: `Ergebnis.offen`; weder Freigabe noch Geheimhaltung steht fest.
-- ERWARTET: Tactic `decide` proved that the proposition
-- ERWARTET: is false
import AustrianLawLean.IFG.Geheimhaltung

open AustrianLawLean.IFG.Geheimhaltung

example : geheim { z7 := { geschaeftsgeheimnis := true } } = .geheim := by decide
