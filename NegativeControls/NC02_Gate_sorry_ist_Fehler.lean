-- Negativkontrolle NC02 (Gate, unbewiesene Lücke).
-- FALSCH BEHAUPTET: Der Satz „1 = 2“ sei bewiesen, durch `sorry`. Lean übersetzt das mit einer Warnung; das Gate
-- baut mit `--wfail` (Warnungen sind Fehler), und diese Kontrolle prüft das mit `-DwarningAsError=true`.
-- Ein Gate, das `sorry` durchlässt, ließe jede unbewiesene Behauptung zu.
-- ERWARTET: declaration uses `sorry`
import AustrianLawLean.Grundlagen.Datum

theorem falsch : (1 : Nat) = 2 := by sorry
