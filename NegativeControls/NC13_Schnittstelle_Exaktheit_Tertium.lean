-- Negativkontrolle NC13 (Grundlagen.WertungSchnittstelle, falsche Exaktheit, Typfehler).
-- FALSCH BEHAUPTET: Der Ausdruck `x ∨ ¬x` (Kleene) habe einen exakten Offen-Ausgang. Richtig ist das Gegenteil
-- (`tertium_nicht_exakt`: Kleene ist nicht Supervaluation). Der Beweisterm hat den Typ `¬ Exakt …` statt `Exakt …`.
-- ERWARTET: Type mismatch
import AustrianLawLean.Grundlagen.WertungSchnittstelle

open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Wertung

theorem falsch : Exakt (fun b : Nat → Wertung => tertiumNonDatur.wert b) := tertium_nicht_exakt
