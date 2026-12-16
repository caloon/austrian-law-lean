import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bausteine für die Module zu §§ 255 bis 278 UGB: Befugnis und Monotonie flacher Ergebnistypen (Hilfsmodul)

Dieses Modul zitiert keine Norm und beansprucht keine Stelle des UGB. Es stellt zwei Dinge bereit, die die Module zu Konzernabschluss, Abschlussprüfung und Offenlegung gemeinsam brauchen.

## Was modelliert ist

* **`Befugnis`:** „kann … wenn“, „darf … soweit“ nach dem Baustein `befugnis` der ZPO-Module (`ZPO.FristenFestsetzung`): Die genannte Voraussetzung ist notwendig. Fehlt sie, ist die
  Befugnis ausgeschlossen (`Befugnis.ausgeschlossen`); ist sie erfüllt, besteht die Befugnis (`Befugnis.besteht`; Ermessen oder Wahl, ob sie ausgeübt wird, ist nicht modelliert); ist sie offen,
  bleibt es offen. `befugnis_monoton` zeigt die Monotonie für die Schnittstelle `Grundlagen.WertungSchnittstelle`.
* **Monotonie flacher Ergebnistypen aus der Monotonie je Argument (`flach_monoton2`, `flach_monoton3`):** Ein Ergebnistyp mit genau einem Offen-Ausgang `o` (Instanz `Verfeinerbar.flach`) ist in
  mehreren Wertungen gemeinsam monoton, wenn er in jeder einzeln monoton ist. Das spart die Fallunterscheidung über alle Kombinationen (bei drei Wertungen 729 Fälle) auf je 81 Fälle.

## Befunde

* **Hilfssatz, kein Befund zum Gesetz:** Beide Bausteine ändern kein Ergebnis eines Moduls; sie sind nur der Beweisaufwand, der sonst in jedem Modul stünde.

## Nicht modelliert

* Das Ermessen, ob die Befugnis ausgeübt wird, und wer sie ausübt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Hilfsmodul: Befugnis („kann … wenn“) und Monotonie flacher Ergebnistypen für §§ 255 bis 278 UGB | `befugnis_monoton`, `flach_monoton3`, `befugnis_ohne_voraussetzung`

namespace AustrianLawLean.UGB.RechnungslegungBausteine

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Eine Befugnis („kann“, „darf … soweit“), gelesen wie der Baustein `befugnis` der ZPO-Module: Die genannte Voraussetzung ist notwendig. Fehlt sie, ist die Befugnis
    ausgeschlossen; ist sie erfüllt, besteht die Befugnis (ob und wie sie ausgeübt wird, ist nicht modelliert); ist sie offen, bleibt es offen. -/
inductive Befugnis where
  /-- Die Voraussetzung ist erfüllt: Die Befugnis besteht. -/
  | besteht
  /-- Die Voraussetzung fehlt: Die Befugnis ist ausgeschlossen. -/
  | ausgeschlossen
  /-- Die Voraussetzung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Befugnis aus der Wertung ihrer Voraussetzung. -/
def befugnis : Wertung → Befugnis
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

instance : Verfeinerbar Befugnis := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Befugnis.offen

/-- **Satz (Monotonie):** Die Befugnis ist monoton in der Wertung ihrer Voraussetzung. -/
theorem befugnis_monoton : Monoton befugnis := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show befugnis a = Befugnis.offen ∨ befugnis a = befugnis a'
  rcases h' with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Die Voraussetzung fehlt: Die Befugnis ist ausgeschlossen, nicht „offen“. -/
theorem befugnis_ohne_voraussetzung : befugnis .nein = .ausgeschlossen := rfl

/-- Die Voraussetzung ist erfüllt: Die Befugnis besteht (Ermessen nicht modelliert). -/
theorem befugnis_mit_voraussetzung : befugnis .ja = .besteht := rfl

/-- Die Voraussetzung ist offen: Die Befugnis ist offen. -/
theorem befugnis_voraussetzung_offen : befugnis .offen = .offen := rfl

/-- **Hilfssatz:** Ein flacher Ergebnistyp (Offen-Ausgang `o`) ist in zwei Wertungen gemeinsam monoton, wenn er in jeder einzeln monoton ist. -/
theorem flach_monoton2 {β : Type} (o : β) (f : Wertung → Wertung → β)
    (h1 : ∀ a a' b : Wertung, Wertung.Verfeinert a a' → f a b = o ∨ f a b = f a' b)
    (h2 : ∀ a b b' : Wertung, Wertung.Verfeinert b b' → f a b = o ∨ f a b = f a b') :
    ∀ a a' b b' : Wertung, Wertung.Verfeinert a a' → Wertung.Verfeinert b b' → f a b = o ∨ f a b = f a' b' := by
  intro a a' b b' ha hb
  by_cases h : f a b = o
  · exact Or.inl h
  · right
    have e1 := (h1 a a' b ha).resolve_left h
    have e2 := (h2 a' b b' hb).resolve_left (by rw [← e1]; exact h)
    rw [e1, e2]

/-- **Hilfssatz:** Wie `flach_monoton2` für drei Wertungen. -/
theorem flach_monoton3 {β : Type} (o : β) (f : Wertung → Wertung → Wertung → β)
    (h1 : ∀ a a' b c : Wertung, Wertung.Verfeinert a a' → f a b c = o ∨ f a b c = f a' b c)
    (h2 : ∀ a b b' c : Wertung, Wertung.Verfeinert b b' → f a b c = o ∨ f a b c = f a b' c)
    (h3 : ∀ a b c c' : Wertung, Wertung.Verfeinert c c' → f a b c = o ∨ f a b c = f a b c') :
    ∀ a a' b b' c c' : Wertung, Wertung.Verfeinert a a' → Wertung.Verfeinert b b' → Wertung.Verfeinert c c' →
      f a b c = o ∨ f a b c = f a' b' c' := by
  intro a a' b b' c c' ha hb hc
  by_cases h : f a b c = o
  · exact Or.inl h
  · right
    have e1 := (h1 a a' b c ha).resolve_left h
    have e2 := (h2 a' b b' c hb).resolve_left (by rw [← e1]; exact h)
    have e3 := (h3 a' b' c c' hc).resolve_left (by rw [← e2, ← e1]; exact h)
    rw [e1, e2, e3]

end AustrianLawLean.UGB.RechnungslegungBausteine
