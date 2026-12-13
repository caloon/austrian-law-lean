-- Negativkontrolle NC12 (Grundlagen.Wertung, falsche Monotonie, Typfehler).
-- FALSCH BEHAUPTET: Aus `a' ⊑ a` folge `nicht a ⊑ nicht a'` (die Voraussetzung ist vertauscht). Der Satz
-- `nicht_mono` verlangt `a ⊑ a'`; die Umkehrung gilt nicht. Der Kernel lehnt den Beweisterm ab.
-- ERWARTET: Application type mismatch
import AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.Grundlagen.Wertung
open scoped AustrianLawLean.Grundlagen.Wertung.Wertung

theorem falsch {a a' : Wertung} (h : a' ⊑ a) : Wertung.nicht a ⊑ Wertung.nicht a' := Wertung.nicht_mono h
