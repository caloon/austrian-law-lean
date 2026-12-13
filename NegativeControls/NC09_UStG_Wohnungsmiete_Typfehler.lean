-- Negativkontrolle NC09 (UStG, falsche Fallunterscheidung, Kernel lehnt `rfl` ab).
-- FALSCH BEHAUPTET: Die Vermietung einer Wohnung zu Wohnzwecken unterliege dem Normalsatz von 20 %. Richtig:
-- ermäßigter Satz von 10 % (§ 10 Abs 2 UStG). Der Beweis `rfl` für `.normal` wird vom Kernel abgelehnt.
-- ERWARTET: Not a definitional equality
import AustrianLawLean.UStG.Steuersatz

open AustrianLawLean.UStG.Steuersatz

theorem falsch : Leistung.wohnungsmiete.satz = .normal := rfl
