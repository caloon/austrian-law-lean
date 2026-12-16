import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zwei Lesarten vergleichen: einig oder abhängig (reine Logik)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist das gemeinsame Muster für Stellen, an denen das Modell zwei
Lesarten einer Norm als getrennte Funktionen rechnet (Paket I, Bericht A2 in `paket/entscheidungen-empfehlungen.md`, Reviews
der Pakete C, D und der PR #892, #900, #907). Die bestehenden Funktionen bleiben, wie sie sind: keine wählt still eine Lesart.
Neu ist eine Sicht daneben, die zeigt, ob die Wahl der Lesart etwas ändert. Jedes Fachmodul hat dafür eine Funktion
`…Lesarten` (ein Ergebnis des Typs `Lesartergebnis`) und, wo die Frage ein Ja oder Nein ist, eine Sicht `…W`
(eine `Grundlagen.Wertung.Wertung`).

## Was modelliert ist

* **Das Ergebnis `Lesartergebnis α`:** `einig a`, wenn beide Lesarten dasselbe Ergebnis `a` haben, sonst `abhaengig a b` mit den
  beiden verschiedenen Ergebnissen (erste und zweite Lesart). `vergleich a b` bildet es aus den beiden Ergebnissen.
* **Die Wertungs-Sicht `zusammen`:** `ja`, wenn beide `ja` sind, `nein`, wenn beide `nein` sind, sonst `offen`. Für eine Ja-Nein-Frage,
  die zwei Lesarten verschieden beantworten, ist die Sicht damit genau dann `offen`, wenn die Lesarten verschieden ausgehen
  (`sichtBool_offen_gdw`); `Lesartergebnis.sichtVon` wendet das auf jede Frage an, die sich aus dem Ergebnis ablesen lässt.
* **Sätze zur Form:** Symmetrie (`vergleich_comm`, `zusammen_comm`), Idempotenz (`vergleich_self`, `zusammen_self`), »einig ⇒ Sicht
  entschieden« (`sichtVon_einig_entschieden`, `sichtBool_entschieden_gdw`) und »abhängig ⇔ verschieden« (`vergleich_einig_gdw`).
* **Die Schnittstelle aus AGENTS.md 3.2:** `Lesartergebnis` ist `Verfeinerbar` (eine abhängige Antwort wird durch jede ihrer beiden
  Lesarten verfeinert). Die Wahl der Lesart wird als `Grundlagen.Wertung.Wertung` geführt (`ja`: erste Lesart, `nein`: zweite,
  `offen`: nicht entschieden); `nachWahl` und `wahlBool` sind in dieser Wahl `Monoton` und `Exakt`, und `offen_gdw` liefert
  »abhängig genau dann, wenn zwei Entscheidungen der Wahl verschieden ausgehen« (`nachWahl_offen_gdw`, `wahlBool_offen_gdw`).

## Befunde

* **Eine Sicht, kein Urteil:** Ein offenes Ergebnis der Sicht sagt nur, dass die Wahl der Lesart den Ausgang ändert. Welche Lesart
  gilt, sagt es nicht, und eine einzelne Lesart des Modells bleibt, was sie war.
* **`zusammen` ist nicht die Kleene-Verknüpfung `und`:** `zusammen ja nein` ist `offen`, obwohl beide Seiten entschieden sind
  (`zusammen_ja_nein`). Das ist beabsichtigt, denn die Eingaben sind die Ergebnisse zweier Lesarten, nicht offene Wertungen. Monotonie
  und Exaktheit gelten deshalb in der Wahl der Lesart (`nachWahl_monoton`, `nachWahl_exakt`), nicht in den beiden Ergebnissen.

## Nicht modelliert

* Mehr als zwei Lesarten und mehrere Achsen zugleich (Paar von Wahlen): Wo ein Modul zwei Achsen hat (`KFG.Begutachtung` mit
  `LesartZ3` und der Lesart zu »Begutachtung im Jahr 2027«), verbindet es zwei Sichten mit `zusammen`; ein allgemeiner Satz zur
  Exaktheit dafür ist nicht bewiesen.
* Ob eine Lesart gilt: Das ist Sache der Normen und der Rechtsprechung, nicht dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zwei Lesarten vergleichen: einig oder abhängig, Sicht `offen` genau bei verschiedenen Lesarten (reine Logik, keine Norm; `Verfeinerbar`, `Monoton`, `Exakt` in der Wahl der Lesart) | `vergleich`, `sichtBool_offen_gdw`, `sichtVon_offen_gdw`, `vergleich_comm`, `vergleich_self`, `zusammen_comm`, `nachWahl_exakt`, `wahlBool_offen_gdw`

namespace AustrianLawLean.Grundlagen.Lesarten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt EntschiedenMaximal Vollstaendig)

/-! ## Das Ergebnis -/

/-- Das Ergebnis zweier Lesarten: `einig a`, wenn beide dasselbe Ergebnis `a` haben, sonst `abhaengig erste zweite` mit den beiden
    verschiedenen Ergebnissen (`erste` nach der ersten Lesart, `zweite` nach der zweiten). Gebildet mit `vergleich`. -/
inductive Lesartergebnis (α : Type) where
  /-- Beide Lesarten haben dasselbe Ergebnis. -/
  | einig (a : α)
  /-- Die Lesarten gehen verschieden aus: das Ergebnis hängt von der Wahl der Lesart ab. -/
  | abhaengig (erste zweite : α)
  deriving DecidableEq, Repr

/-- Zwei Ergebnisse vergleichen: `einig`, wenn sie gleich sind, sonst `abhaengig` (in der Reihenfolge der Lesarten). -/
def vergleich {α : Type} [DecidableEq α] (a b : α) : Lesartergebnis α :=
  if a = b then .einig a else .abhaengig a b

namespace Lesartergebnis

variable {α : Type}

/-- Haben beide Lesarten dasselbe Ergebnis? (Ein Bool für »steht fest«: `false` heißt »abhängig«, nicht »nein«.) -/
def istEinig : Lesartergebnis α → Bool
  | .einig _ => true
  | .abhaengig _ _ => false

/-- Das Ergebnis nach der ersten Lesart. -/
def erste : Lesartergebnis α → α
  | .einig a => a
  | .abhaengig a _ => a

/-- Das Ergebnis nach der zweiten Lesart. -/
def zweite : Lesartergebnis α → α
  | .einig a => a
  | .abhaengig _ b => b

/-- Die Lesarten vertauscht. -/
def spiegel : Lesartergebnis α → Lesartergebnis α
  | .einig a => .einig a
  | .abhaengig a b => .abhaengig b a

/-- Die Ergebnisse, die eine Entscheidung der Lesart ergeben kann. -/
def moegliche : Lesartergebnis α → List α
  | .einig a => [a]
  | .abhaengig a b => [a, b]

/-- Die Sicht auf eine Frage `f`, die sich aus dem Ergebnis ablesen lässt: `f a`, wenn beide Lesarten einig sind, sonst `ja`,
    `nein` oder `offen` je nachdem, ob `f` für beide Ergebnisse `ja`, `nein` oder Verschiedenes gibt (`zusammen`). -/
def sichtVon (f : α → Wertung) : Lesartergebnis α → Wertung
  | .einig a => f a
  | .abhaengig a b => if f a = f b then f a else .offen

end Lesartergebnis

/-- Die Sicht auf zwei Wertungen (zwei Lesarten einer Ja-Nein-Frage): `ja`, wenn beide `ja` sind, `nein`, wenn beide `nein` sind,
    sonst `offen`. Das ist nicht die Kleene-Verknüpfung (`zusammen ja nein = offen`, `zusammen_ja_nein`). -/
def zusammen : Wertung → Wertung → Wertung
  | .ja, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Die Sicht auf zwei Lesarten einer Ja-Nein-Frage, die jede für sich `true` oder `false` sagt: `ja`, wenn beide `true` sagen, `nein`,
    wenn beide `false` sagen, sonst `offen`. -/
def sichtBool (a b : Bool) : Wertung := zusammen (Wertung.ofBool a) (Wertung.ofBool b)

/-! ## Sätze zur Form: Symmetrie, Idempotenz, einig und abhängig -/

/-- **Satz (Idempotenz):** Dieselbe Lesart zweimal ist einig. -/
theorem vergleich_self {α : Type} [DecidableEq α] (a : α) : vergleich a a = .einig a := by
  simp [vergleich]

/-- **Satz (einig genau bei gleichen Ergebnissen):** Der Vergleich ist genau dann einig, wenn beide Ergebnisse gleich sind. -/
theorem vergleich_einig_gdw {α : Type} [DecidableEq α] (a b : α) :
    (vergleich a b).istEinig = true ↔ a = b := by
  unfold vergleich
  split <;> simp_all [Lesartergebnis.istEinig]

/-- **Satz (abhängig bei verschiedenen Ergebnissen):** Bei verschiedenen Ergebnissen sind beide in der Reihenfolge der Lesarten
    erhalten. -/
theorem vergleich_abhaengig {α : Type} [DecidableEq α] {a b : α} (h : a ≠ b) :
    vergleich a b = .abhaengig a b := by
  simp [vergleich, h]

/-- **Satz (keine Lesart geht verloren):** Die erste und die zweite Lesart lassen sich aus dem Vergleich zurücklesen. -/
theorem vergleich_erste_zweite {α : Type} [DecidableEq α] (a b : α) :
    (vergleich a b).erste = a ∧ (vergleich a b).zweite = b := by
  unfold vergleich
  split <;> simp_all [Lesartergebnis.erste, Lesartergebnis.zweite]

/-- **Satz (Symmetrie):** Vertauscht man die Lesarten, vertauscht sich das Ergebnis; ob es einig ist, ändert sich nicht. -/
theorem vergleich_comm {α : Type} [DecidableEq α] (a b : α) : vergleich b a = (vergleich a b).spiegel := by
  unfold vergleich
  by_cases h : a = b
  · subst h; simp [Lesartergebnis.spiegel]
  · have h' : b ≠ a := fun e => h e.symm
    simp [h, h', Lesartergebnis.spiegel]

/-- Das Vertauschen der Lesarten ist selbstinvers. -/
theorem spiegel_spiegel {α : Type} (r : Lesartergebnis α) : r.spiegel.spiegel = r := by
  cases r <;> rfl

/-- Das Vertauschen der Lesarten ändert nicht, ob das Ergebnis einig ist. -/
theorem spiegel_istEinig {α : Type} (r : Lesartergebnis α) : r.spiegel.istEinig = r.istEinig := by
  cases r <;> rfl

/-- **Satz (Symmetrie, `zusammen`).** -/
theorem zusammen_comm (a b : Wertung) : zusammen a b = zusammen b a := by
  cases a <;> cases b <;> rfl

/-- **Satz (Idempotenz, `zusammen`):** Eine entschiedene Wertung mit sich selbst bleibt, eine offene bleibt offen. -/
theorem zusammen_self (a : Wertung) : zusammen a a = a := by
  cases a <;> rfl

/-- **Satz (`zusammen` ist assoziativ):** Mehrere Lesarten lassen sich in beliebiger Klammerung zusammenführen. -/
theorem zusammen_assoc (a b c : Wertung) : zusammen (zusammen a b) c = zusammen a (zusammen b c) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Die Sicht ist `ja` genau dann, wenn beide `ja` sind. -/
theorem zusammen_ja_gdw (a b : Wertung) : zusammen a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [zusammen]

/-- Die Sicht ist `nein` genau dann, wenn beide `nein` sind. -/
theorem zusammen_nein_gdw (a b : Wertung) : zusammen a b = .nein ↔ a = .nein ∧ b = .nein := by
  cases a <;> cases b <;> simp [zusammen]

/-- Beispiel (nicht die Kleene-Verknüpfung): Zwei entschiedene, verschiedene Wertungen geben `offen`. -/
theorem zusammen_ja_nein : zusammen .ja .nein = .offen ∧ zusammen .nein .ja = .offen := ⟨rfl, rfl⟩

/-- **Satz (`zusammen` ist monoton):** Entscheidet man, was offen war, bleibt `ja` und `nein` der Sicht, wie es war. -/
theorem zusammen_mono {a a' b b' : Wertung} (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') :
    Wertung.Verfeinert (zusammen a b) (zusammen a' b') := by
  cases a <;> cases b <;> cases a' <;> cases b' <;> simp_all [zusammen, Wertung.Verfeinert]

/-- **Satz (`zusammen` ist monoton, in der Sprache der Schnittstelle).** -/
theorem zusammen_monoton : Monoton (fun p : Wertung × Wertung => zusammen p.1 p.2) :=
  fun _ _ h => zusammen_mono h.1 h.2

/-- **Gegenbeispiel (`zusammen` ist nicht exakt):** Bei den entschiedenen, verschiedenen Eingaben `ja` und `nein` ist die Sicht offen, aber
    das Paar hat keine zwei Verfeinerungen mit entschiedenen, verschiedenen Ergebnissen (es hat nur sich selbst). Exaktheit gilt deshalb
    in der Wahl der Lesart (`nachWahl_exakt`, `wahlBool_exakt`), nicht in den beiden Ergebnissen. Gegenstück zu `tertium_nicht_exakt`. -/
theorem zusammen_nicht_exakt : ¬ Exakt (fun p : Wertung × Wertung => zusammen p.1 p.2) := by
  intro h
  have ho : ¬ Verfeinerbar.Entschieden (zusammen (Wertung.ja, Wertung.nein).1 (Wertung.ja, Wertung.nein).2) :=
    show ¬ (zusammen .ja .nein ≠ .offen) by decide
  obtain ⟨⟨x1, y1⟩, ⟨x2, y2⟩, ⟨h1, h1'⟩, ⟨h2, h2'⟩, e1, e2, hn⟩ := h (.ja, .nein) ho
  have h1a : Wertung.Verfeinert .ja x1 := h1
  have h1b : Wertung.Verfeinert .nein y1 := h1'
  have h2a : Wertung.Verfeinert .ja x2 := h2
  have h2b : Wertung.Verfeinert .nein y2 := h2'
  have e1' : zusammen x1 y1 ≠ .offen := e1
  have e2' : zusammen x2 y2 ≠ .offen := e2
  have hn' : ¬ Wertung.Verfeinert (zusammen x1 y1) (zusammen x2 y2) := hn
  revert h1a h1b h2a h2b e1' e2' hn'
  cases x1 <;> cases y1 <;> cases x2 <;> cases y2 <;> decide

/-- **Satz (Sicht offen ⇔ Lesarten verschieden, Ja-Nein-Frage):** Die Sicht auf zwei Bool-Lesarten ist genau dann `offen`, wenn
    die Lesarten verschieden ausgehen. -/
theorem sichtBool_offen_gdw (a b : Bool) : sichtBool a b = .offen ↔ a ≠ b := by
  cases a <;> cases b <;> simp [sichtBool, zusammen, Wertung.ofBool]

/-- **Satz (»einig ⇒ Sicht entschieden«, Ja-Nein-Frage):** Die Sicht ist genau dann entschieden, wenn die Lesarten dasselbe sagen. -/
theorem sichtBool_entschieden_gdw (a b : Bool) : sichtBool a b ≠ .offen ↔ a = b := by
  rw [Ne, sichtBool_offen_gdw]; simp

/-- Die Sicht ist `ja` genau dann, wenn beide Lesarten `true` sagen. -/
theorem sichtBool_ja_gdw (a b : Bool) : sichtBool a b = .ja ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> simp [sichtBool, zusammen, Wertung.ofBool]

/-- Die Sicht ist `nein` genau dann, wenn beide Lesarten `false` sagen. -/
theorem sichtBool_nein_gdw (a b : Bool) : sichtBool a b = .nein ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> simp [sichtBool, zusammen, Wertung.ofBool]

/-- **Satz (Symmetrie der Sicht, Ja-Nein-Frage).** -/
theorem sichtBool_comm (a b : Bool) : sichtBool a b = sichtBool b a := by
  cases a <;> cases b <;> rfl

/-- **Satz (Idempotenz der Sicht, Ja-Nein-Frage):** Sagen beide Lesarten dasselbe, ist die Sicht entschieden und gibt es wieder. -/
theorem sichtBool_self (a : Bool) : sichtBool a a = Wertung.ofBool a := by
  cases a <;> rfl

/-- **Satz (einig ⇒ Sicht entschieden):** Ist das Ergebnis einig und gibt `f` für jedes Ergebnis eine entschiedene Antwort, ist die
    Sicht entschieden. -/
theorem sichtVon_einig_entschieden {α : Type} (f : α → Wertung) (hf : ∀ a, f a ≠ .offen) (r : Lesartergebnis α)
    (h : r.istEinig = true) : r.sichtVon f ≠ .offen := by
  cases r with
  | einig a => exact hf a
  | abhaengig a b => simp [Lesartergebnis.istEinig] at h

/-- **Satz (Sicht und `zusammen`):** Die Sicht auf den Vergleich zweier Ergebnisse ist `zusammen` der beiden Antworten. -/
theorem sichtVon_vergleich {α : Type} [DecidableEq α] (f : α → Wertung) (a b : α) :
    (vergleich a b).sichtVon f = zusammen (f a) (f b) := by
  unfold vergleich
  by_cases h : a = b
  · subst h; simp [Lesartergebnis.sichtVon, zusammen_self]
  · simp only [h, ite_false, Lesartergebnis.sichtVon]
    cases hx : f a <;> cases hy : f b <;> simp [zusammen]

/-- **Satz (Sicht offen ⇔ Lesarten verschieden, allgemein):** Gibt `f` für jedes Ergebnis eine entschiedene Antwort, ist die Sicht auf
    den Vergleich genau dann `offen`, wenn die beiden Lesarten verschiedene Antworten geben. -/
theorem sichtVon_offen_gdw {α : Type} [DecidableEq α] (f : α → Wertung) (hf : ∀ a, f a ≠ .offen) (a b : α) :
    (vergleich a b).sichtVon f = .offen ↔ f a ≠ f b := by
  rw [sichtVon_vergleich]
  have ha := hf a
  have hb := hf b
  cases hx : f a <;> cases hy : f b <;> simp_all [zusammen]

/-- Die Sicht auf zwei Bool-Lesarten ist die Sicht auf den Vergleich (die beiden Definitionen sagen dasselbe). -/
theorem sichtBool_eq_sichtVon (a b : Bool) : sichtBool a b = (vergleich a b).sichtVon Wertung.ofBool := by
  rw [sichtVon_vergleich]; rfl

/-! ## Verfeinerung: `Lesartergebnis` in der Schnittstelle aus AGENTS.md 3.2 -/

/-- Eine abhängige Antwort wird durch jede ihrer beiden Lesarten verfeinert (`einig` der ersten oder der zweiten Lesart); eine einige
    Antwort verfeinert nur sich selbst. Entschieden heißt einig. -/
instance {α : Type} : Verfeinerbar (Lesartergebnis α) :=
  ⟨fun x y => x = y ∨ (x.istEinig = false ∧ ∃ e ∈ x.moegliche, y = .einig e), fun x => x.istEinig = true⟩

/-- **Satz:** In `Lesartergebnis` sind die entschiedenen (einigen) Werte maximal. -/
theorem lesartergebnis_maximal (α : Type) : EntschiedenMaximal (Lesartergebnis α) := by
  refine ⟨fun x => Or.inl rfl, fun x y hx h => ?_⟩
  have hx' : x.istEinig = true := hx
  rcases h with h | ⟨h1, _⟩
  · exact h.symm
  · rw [hx'] at h1; exact absurd h1 (by decide)

/-- **Satz (die Verfeinerung von `Lesartergebnis`):** Ein Ergebnis wird durch sich selbst verfeinert, und ein abhängiges durch
    genau jede seiner beiden Lesarten, durch kein anderes einiges Ergebnis (Review Paket I: legt `Verfeinert` und `moegliche` fest). -/
theorem lesartergebnis_verfeinert_gdw {α : Type} (x y : Lesartergebnis α) :
    Verfeinerbar.Verfeinert x y ↔ x = y ∨ ∃ a b, x = .abhaengig a b ∧ (y = .einig a ∨ y = .einig b) := by
  show (x = y ∨ (x.istEinig = false ∧ ∃ e ∈ x.moegliche, y = .einig e)) ↔ _
  cases x with
  | einig a => simp [Lesartergebnis.istEinig]
  | abhaengig a b =>
    constructor
    · rintro (h | ⟨_, e, he, hy⟩)
      · exact Or.inl h
      · simp only [Lesartergebnis.moegliche, List.mem_cons, List.not_mem_nil, or_false] at he
        exact Or.inr ⟨a, b, rfl, by rcases he with rfl | rfl <;> simp [hy]⟩
    · rintro (h | ⟨a', b', h, hy⟩)
      · exact Or.inl h
      · injection h with h1 h2
        subst h1; subst h2
        refine Or.inr ⟨rfl, ?_⟩
        rcases hy with rfl | rfl
        · exact ⟨a, by simp [Lesartergebnis.moegliche], rfl⟩
        · exact ⟨b, by simp [Lesartergebnis.moegliche], rfl⟩

/-- **Satz (die möglichen Ergebnisse):** Die möglichen Ergebnisse des Vergleichs sind genau die beiden verglichenen (Review Paket I:
    legt `moegliche` fest). -/
theorem mem_moegliche_vergleich {α : Type} [DecidableEq α] (a b c : α) :
    c ∈ (vergleich a b).moegliche ↔ c = a ∨ c = b := by
  unfold vergleich
  by_cases h : a = b
  · subst h; simp [Lesartergebnis.moegliche]
  · simp [h, Lesartergebnis.moegliche]

/-- **Satz (entschieden heißt einig):** Ein Ergebnis ist genau dann entschieden, wenn beide Lesarten dasselbe sagen
    (Review Paket I: legt `Entschieden` fest). -/
theorem lesartergebnis_entschieden_gdw {α : Type} (x : Lesartergebnis α) :
    Verfeinerbar.Entschieden x ↔ ∃ a, x = .einig a := by
  show x.istEinig = true ↔ _
  cases x <;> simp [Lesartergebnis.istEinig]

/-- Die Wahl der Lesart als Eingabe: `ja` wählt die erste, `nein` die zweite Lesart, `offen` lässt sie offen und gibt den Vergleich. -/
def nachWahl {α : Type} [DecidableEq α] (a b : α) : Wertung → Lesartergebnis α
  | .ja => .einig a
  | .nein => .einig b
  | .offen => vergleich a b

/-- **Satz (Monotonie in der Wahl der Lesart):** Wer die Lesart wählt, ändert kein entschiedenes Ergebnis. -/
theorem nachWahl_monoton {α : Type} [DecidableEq α] (a b : α) : Monoton (nachWahl a b) := by
  intro w w' h
  have h' : Wertung.Verfeinert w w' := h
  show Verfeinerbar.Verfeinert (nachWahl a b w) (nachWahl a b w')
  cases w <;> cases w' <;> simp_all [Wertung.Verfeinert, nachWahl, Verfeinerbar.Verfeinert]
  · -- offen, ja
    by_cases hab : a = b
    · subst hab; simp [vergleich]
    · right; simp [vergleich, hab, Lesartergebnis.istEinig, Lesartergebnis.moegliche]
  · -- offen, nein
    by_cases hab : a = b
    · subst hab; simp [vergleich]
    · right; simp [vergleich, hab, Lesartergebnis.istEinig, Lesartergebnis.moegliche]

/-- **Satz (Exaktheit in der Wahl der Lesart):** Ist die Antwort bei offener Wahl abhängig, gibt es zwei Wahlen mit einigen,
    verschiedenen Antworten (die erste und die zweite Lesart). -/
theorem nachWahl_exakt {α : Type} [DecidableEq α] (a b : α) : Exakt (nachWahl a b) := by
  intro w ho
  have hw : w = .offen := by
    cases w with
    | ja => exact absurd (show (nachWahl a b .ja).istEinig = true from rfl) ho
    | nein => exact absurd (show (nachWahl a b .nein).istEinig = true from rfl) ho
    | offen => rfl
  subst hw
  have hab : a ≠ b := by
    intro hab; subst hab
    exact ho (show (vergleich a a).istEinig = true by simp [vergleich, Lesartergebnis.istEinig])
  refine ⟨.ja, .nein, Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, rfl, rfl, ?_⟩
  show ¬ Verfeinerbar.Verfeinert (Lesartergebnis.einig a) (Lesartergebnis.einig b)
  rintro (h | ⟨h, _⟩)
  · exact hab (by injection h)
  · simp [Lesartergebnis.istEinig] at h

/-- **Satz (offen genau bei verschiedenen Entscheidungen, Issue #675):** Die Antwort bei offener Wahl ist genau dann nicht einig,
    wenn zwei Wahlen verschiedene einige Antworten geben. -/
theorem nachWahl_offen_gdw {α : Type} [DecidableEq α] (a b : α) :
    ¬ Verfeinerbar.Entschieden (nachWahl a b .offen) ↔
      ∃ w1 w2 : Wertung, Wertung.Verfeinert .offen w1 ∧ Wertung.Verfeinert .offen w2 ∧
        Verfeinerbar.Entschieden (nachWahl a b w1) ∧ Verfeinerbar.Entschieden (nachWahl a b w2) ∧
        nachWahl a b w1 ≠ nachWahl a b w2 :=
  WertungSchnittstelle.offen_gdw (lesartergebnis_maximal α) (nachWahl_monoton a b) (nachWahl_exakt a b) .offen

/-- **Satz (die Antwort bei offener Wahl ist genau dann abhängig, wenn die Lesarten verschieden sind).** -/
theorem nachWahl_offen_iff_verschieden {α : Type} [DecidableEq α] (a b : α) :
    ¬ Verfeinerbar.Entschieden (nachWahl a b .offen) ↔ a ≠ b := by
  show ¬ (vergleich a b).istEinig = true ↔ a ≠ b
  rw [vergleich_einig_gdw]

/-- **Satz (Vollständigkeit):** Ist die Wahl der Lesart entschieden (`ja` oder `nein`), ist das Ergebnis einig, also entschieden
    (Review Paket I: legt `Entschieden` für die Wahl fest). -/
theorem nachWahl_vollstaendig {α : Type} [DecidableEq α] (a b : α) : Vollstaendig (nachWahl a b) := by
  intro w hw
  have hw' : w ≠ .offen := hw
  show (nachWahl a b w).istEinig = true
  cases w with
  | ja => rfl
  | nein => rfl
  | offen => exact absurd rfl hw'

/-- Die Sicht auf zwei Bool-Lesarten als Funktion der Wahl der Lesart: `ja` die erste, `nein` die zweite, `offen` die Sicht
    `sichtBool`. -/
def wahlBool (a b : Bool) : Wertung → Wertung
  | .ja => Wertung.ofBool a
  | .nein => Wertung.ofBool b
  | .offen => sichtBool a b

/-- **Satz (Monotonie in der Wahl der Lesart, Ja-Nein-Frage).** -/
theorem wahlBool_monoton (a b : Bool) : Monoton (wahlBool a b) := by
  intro w w' h
  have h' : Wertung.Verfeinert w w' := h
  show Wertung.Verfeinert (wahlBool a b w) (wahlBool a b w')
  cases w <;> cases w' <;> cases a <;> cases b <;>
    simp_all [Wertung.Verfeinert, wahlBool, sichtBool, zusammen, Wertung.ofBool]

/-- **Satz (Exaktheit in der Wahl der Lesart, Ja-Nein-Frage):** Ist die Sicht offen, gibt es zwei Wahlen mit entschiedenen,
    verschiedenen Antworten (`ja` und `nein`). -/
theorem wahlBool_exakt (a b : Bool) : Exakt (wahlBool a b) := by
  intro w ho
  have ho' : wahlBool a b w = .offen := Decidable.of_not_not ho
  cases w with
  | ja => exact absurd ho' (by cases a <;> simp [wahlBool, Wertung.ofBool])
  | nein => exact absurd ho' (by cases b <;> simp [wahlBool, Wertung.ofBool])
  | offen =>
    cases a <;> cases b <;> simp [wahlBool, sichtBool, zusammen, Wertung.ofBool] at ho'
    all_goals
      refine ⟨.ja, .nein, Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, ?_, ?_, ?_⟩ <;>
        simp [wahlBool, Wertung.ofBool, Verfeinerbar.Entschieden, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

/-- **Satz (offen genau bei zwei verschiedenen Entscheidungen, Ja-Nein-Frage, Issue #675):** Die Sicht bei offener Wahl ist genau
    dann nicht entschieden, wenn zwei Wahlen verschiedene entschiedene Antworten geben. -/
theorem wahlBool_offen_gdw (a b : Bool) :
    ¬ Verfeinerbar.Entschieden (wahlBool a b .offen) ↔
      ∃ w1 w2 : Wertung, Wertung.Verfeinert .offen w1 ∧ Wertung.Verfeinert .offen w2 ∧
        Verfeinerbar.Entschieden (wahlBool a b w1) ∧ Verfeinerbar.Entschieden (wahlBool a b w2) ∧
        wahlBool a b w1 ≠ wahlBool a b w2 :=
  WertungSchnittstelle.offen_gdw WertungSchnittstelle.wertung_maximal (wahlBool_monoton a b) (wahlBool_exakt a b) .offen

/-- **Satz (Vollständigkeit):** Ist die Wahl entschieden (`ja` oder `nein`), ist die Sicht entschieden. -/
theorem wahlBool_vollstaendig (a b : Bool) : Vollstaendig (wahlBool a b) := by
  intro w hw
  have hw' : w ≠ .offen := hw
  cases w with
  | ja => cases a <;> simp [wahlBool, Wertung.ofBool, Verfeinerbar.Entschieden]
  | nein => cases b <;> simp [wahlBool, Wertung.ofBool, Verfeinerbar.Entschieden]
  | offen => exact absurd rfl hw'

/-! ## Beispiele: jeder Ausgang -/

/-- Beispiel (einig): Zwei Lesarten mit demselben Betrag; die Sicht auf die Frage »höchstens 2600?« ist `ja`. -/
theorem beispiel_einig :
    vergleich 2550 2550 = .einig 2550 ∧
    (vergleich 2550 2550).sichtVon (fun n : Nat => Wertung.ofBool (decide (n ≤ 2600))) = .ja := by
  decide

/-- Beispiel (abhängig): Zwei Lesarten mit verschiedenem Betrag (2550 und 2800); die Sicht auf »höchstens 2600?« ist `offen`, die
    auf »höchstens 3000?« `ja` und die auf »höchstens 2000?« `nein`: Ob die Lesarten verschieden ausgehen, sagt das Ergebnis; ob
    die Frage davon abhängt, die Sicht. -/
theorem beispiel_abhaengig :
    vergleich 2550 2800 = .abhaengig 2550 2800 ∧
    (vergleich 2550 2800).sichtVon (fun n : Nat => Wertung.ofBool (decide (n ≤ 2600))) = .offen ∧
    (vergleich 2550 2800).sichtVon (fun n : Nat => Wertung.ofBool (decide (n ≤ 3000))) = .ja ∧
    (vergleich 2550 2800).sichtVon (fun n : Nat => Wertung.ofBool (decide (n ≤ 2000))) = .nein := by
  decide

/-- Beispiel (Ja-Nein-Frage, alle drei Ausgänge): beide `true` gibt `ja`, beide `false` gibt `nein`, verschieden gibt `offen`. -/
theorem beispiel_sichtBool :
    sichtBool true true = .ja ∧ sichtBool false false = .nein ∧ sichtBool true false = .offen ∧
    sichtBool false true = .offen := by
  decide

end AustrianLawLean.Grundlagen.Lesarten
