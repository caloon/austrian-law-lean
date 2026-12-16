import AustrianLawLean.Grundlagen.Auslegungsquellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Richtlinien neben dem Gesetz: Fundstelle, Verhältnis und die Beurteilung „nach Gesetz / nach Richtlinie“ (reine Logik)

Dieses Modul zitiert keine Norm und keine Richtlinienstelle. Es ist die Sprache, in der ein Fachmodul sagt, was eine Verwaltungsrichtlinie
(etwa die EStR 2000 aus der BMF-Findok) zu einem Fall sagt, **immer getrennt von dem, was das Gesetz sagt** (`konzepte/bmf-richtlinien.md`,
Abschnitt 5d). Eine Richtlinie ist ein Auslegungsbehelf ohne Rang und bindet die Gerichte nicht (Grundlage: `Grundlagen.Auslegungsquellen`,
`Auslegungsart.richtlinie`); sie steht deshalb nie im Ergebnis, das ein Modul „nach dem Gesetz“ ausgibt, sondern daneben.

## Was modelliert ist

* **`Richtlinie.Stelle`:** Die Fundstelle einer Randzahl: Register-Id (`quellen/richtlinien/<gruppe>.json`), Richtlinie, Randzahl, Fassung
  (`fassung.gilt_ab`) und Abrufdatum. Die Werte kommen aus dem Register; das Gate (`verify/richtlinien_gate.py`) liest jede `Stelle`
  in den Lean-Dateien und vergleicht sie mit dem Eintrag, damit Lean-Wert und Register nicht auseinanderlaufen. Das Datum der Fassung ist
  das Datum, ab dem die Fassung der Richtlinie gilt, **nicht** der Zeitraum, in dem ihr Inhalt für einen Sachverhalt anzuwenden ist.
  `Stelle.quelle` ist die zugehörige `Auslegungsquellen.Quelle` (Art `richtlinie`, ohne Weisung, Außenwirkung und Kundmachung).
* **`Richtlinie.Verhaeltnis`:** `deckt`, `ergaenzt`, `enger`, `weiter`, `weichtAb`, `offen`: wie sich das Ergebnis nach der Richtlinie zu
  dem nach dem Gesetz verhält.
* **`Richtlinie.Beurteilung α`:** `nachGesetz : α`, `nachRichtlinie : Option α`, `verhaeltnis`. `nachRichtlinie = none` heißt: Die
  Richtlinie regelt den Fall nicht (oder das Register trägt dazu nichts). Das ist nie dasselbe wie „die Richtlinie sagt dasselbe wie das
  Gesetz“.
* **`Beurteilung.aus`:** Der Bau einer Beurteilung aus den beiden Ergebnissen. Das Verhältnis wird nicht von Hand angegeben, sondern aus
  einer Wirkungsordnung `mind` berechnet (`mind a b`: `a` gewährt mindestens so viel wie `b`; die Richtung bestimmt das Fachmodul, etwa
  „befreit“ vor „nicht befreit“). Ohne Regelung der Richtlinie ist das Verhältnis `offen`.

## Befunde

* **Keine Regelung ist nie „deckt“** (`aus_ohne_regelung`, `aus_ohne_regelung_nicht_deckt`): Ist `nachRichtlinie = none`, bleibt es `none`,
  und das Verhältnis ist `offen`.
* **Was die Verhältnisse bedeuten** (`aus_deckt_iff`, `aus_enger_iff`, `aus_weiter_iff`): `deckt` genau dann, wenn beide Ergebnisse
  einander gewähren; `enger` genau dann, wenn das Gesetz mehr gewährt als die Richtlinie und nicht umgekehrt; `weiter` entsprechend.
* **Nicht weiter als das Gesetz** (`aus_nicht_weiter_iff`): Ein Verhältnis `deckt` oder `enger` liegt genau dann vor, wenn die Richtlinie
  geregelt hat und das Gesetz mindestens so viel gewährt wie sie.
* **Eine Richtlinienstelle ist eine Auslegungsquelle ohne Rang und bindet weder Gericht noch Privatperson** (`stelle_einordnung`,
  `stelle_ohne_rang`, `stelle_bindet_nicht`): Das folgt aus `Quelle.einordnung` und der Annahme unten, nicht aus einer Rechtsquelle.

**Annahmen:** (1) `Stelle.quelle` setzt die Tatsachenparameter `weisung`, `aussenwirkung` und `kundgemacht` auf `false` (Voreinstellung
von `Quelle`): Das Modell prüft sie nicht am Inhalt der Richtlinie. Hätte eine Stelle Außenwirkung, wäre sie nach
`Auslegungsquellen.Quelle.einordnung` eine Verordnung und keine Auslegungsquelle mehr. (2) Die Sätze zu `aus` gelten für jede Wirkungsordnung
`mind`; ob eine Ordnung zum Fach passt („mehr Befreiung“, „höhere Steuer“), prüft dieses Modul nicht. (3) `ergaenzt` kann `aus` nicht
liefern: Eine Ergänzung (die Richtlinie regelt, was das Gesetz offen lässt) ist ein Urteil des Fachmoduls, kein Vergleich zweier
Ergebnisse. Es wird dort von Hand gesetzt.

## Nicht modelliert

* Vertrauensschutz in eine Richtlinie (Auskunftsbescheid, Amtliche Veröffentlichung), siehe `Grundlagen.Auslegungsquellen`.
* Welche Fassung der Richtlinie für einen Zeitraum anzuwenden ist; ob eine Richtlinie sich später ändert (das prüft
  `python3 tools/richtlinien.py pruefen` von Hand, nie das Gate).
* Mehrere Richtlinienstellen zu einem Fall: `Beurteilung` führt eine Richtlinienantwort; ein Modul, das mehrere Stellen
  braucht, nennt sie als Liste von `Stelle`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Richtlinien neben dem Gesetz: Fundstelle (`Stelle`), `Verhaeltnis` und `Beurteilung` „nach Gesetz / nach Richtlinie“ (reine Logik, keine Norm; Grundlage `Grundlagen.Auslegungsquellen`) | `aus_ohne_regelung`, `aus_ohne_regelung_nicht_deckt`, `aus_deckt_iff`, `aus_enger_iff`, `aus_weiter_iff`, `aus_nicht_weiter_iff`, `stelle_ohne_rang`, `stelle_bindet_nicht`

namespace AustrianLawLean.Grundlagen.Richtlinie

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Auslegungsquellen

/-! ## Die Fundstelle -/

/-- Fundstelle einer Randzahl einer Richtlinie. Die Werte stehen im Register `quellen/richtlinien/<gruppe>.json` und müssen mit dem
    Eintrag übereinstimmen (Gate `verify/richtlinien_gate.py`). -/
structure Stelle where
  /-- Id des Registereintrags, etwa `"bmf-findok/estr-2000/rz-6639"`. -/
  id : String
  /-- Kürzel der Richtlinie wie im Register (`richtlinie`), etwa `"EStR 2000"`. -/
  richtlinie : String
  /-- Randzahl wie im Register (`stelle.rz`), etwa `"6639"`; Einfügungen tragen Buchstaben (`"6103e"`). -/
  rz : String
  /-- Fassung der Richtlinie (`fassung.gilt_ab` im Register): das Datum, ab dem diese Fassung gilt. Kein Anwendungszeitraum für einen
      Sachverhalt. -/
  fassung : Datum
  /-- Tag, an dem die Stelle im Original gelesen wurde (`abgerufen` im Register). -/
  abgerufen : Datum
  deriving DecidableEq, Repr

/-- Die Richtlinienstelle als Auslegungsquelle (`Auslegungsart.richtlinie`): ohne Weisung, ohne Außenwirkung, nicht kundgemacht
    (Annahme 1 im Dateikopf). -/
def Stelle.quelle (_ : Stelle) : Quelle := { art := .richtlinie }

/-- Eine Richtlinienstelle ist nach ihrem Inhalt eine bloße Auslegungshilfe (Annahme 1: ohne Weisung und Außenwirkung). -/
theorem stelle_einordnung (s : Stelle) : s.quelle.einordnung = .auslegungshilfe := rfl

/-- Eine Richtlinienstelle hat keinen Rang (`Auslegungsquellen.auslegung_ohne_rang`). -/
theorem stelle_ohne_rang (s : Stelle) : (Grundlage.auslegung s.quelle).rang? = none :=
  auslegung_ohne_rang s.quelle

/-- Eine Richtlinienstelle bindet weder ein Gericht noch eine Privatperson (`Auslegungsquellen.weder_gericht_noch_privatperson`;
    Annahme 1). -/
theorem stelle_bindet_nicht (s : Stelle) (unzustaendig strafbar : Bool) :
    bindung s.quelle .gericht unzustaendig strafbar = .bindetNicht ∧
    bindung s.quelle .privatperson unzustaendig strafbar = .bindetNicht :=
  weder_gericht_noch_privatperson s.quelle unzustaendig strafbar (by rw [stelle_einordnung]; decide)

/-! ## Verhältnis und Beurteilung -/

/-- Wie sich das Ergebnis nach der Richtlinie zu dem nach dem Gesetz verhält. -/
inductive Verhaeltnis where
  /-- Beide kommen zum selben Ergebnis (in der Wirkungsordnung des Fachmoduls; die Begründung kann verschieden sein). -/
  | deckt
  /-- Die Richtlinie regelt, was das Gesetz offen lässt oder nicht sagt (ein Urteil des Fachmoduls, `Beurteilung.aus` liefert es nicht). -/
  | ergaenzt
  /-- Die Richtlinie gewährt weniger als das Gesetz. -/
  | enger
  /-- Die Richtlinie gewährt mehr als das Gesetz. -/
  | weiter
  /-- Die Richtlinie kommt zu einem anderen Ergebnis, das weder enger noch weiter ist. -/
  | weichtAb
  /-- Nicht entschieden: auch wenn die Richtlinie den Fall nicht regelt (`nachRichtlinie = none`) oder unklar ist, ob sie passt. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Beurteilung eines Falls, getrennt „nach Gesetz“ und „nach Richtlinie“. `nachRichtlinie = none` heißt: Die Richtlinie regelt den
    Fall nicht (oder das Register trägt dazu nichts); das ist **nie** „wie das Gesetz“. -/
structure Beurteilung (α : Type) where
  /-- Das Ergebnis nach dem Gesetz (in der Lesart, die das Fachmodul angibt). -/
  nachGesetz : α
  /-- Das Ergebnis nach der Richtlinie; `none`, wenn sie den Fall nicht regelt. -/
  nachRichtlinie : Option α
  /-- Das Verhältnis beider. -/
  verhaeltnis : Verhaeltnis
  deriving DecidableEq, Repr

/-- Das Verhältnis zweier Ergebnisse nach einer Wirkungsordnung `mind` (`mind a b`: `a` gewährt mindestens so viel wie `b`). Gewähren sich
    beide gegenseitig mindestens so viel, ist es `deckt`; nur die Richtlinie `weiter`, nur das Gesetz `enger`; sonst `weichtAb`. -/
def Verhaeltnis.vergleiche {α : Type} (mind : α → α → Prop) [DecidableRel mind] (richtlinie gesetz : α) : Verhaeltnis :=
  if mind richtlinie gesetz then
    if mind gesetz richtlinie then .deckt else .weiter
  else if mind gesetz richtlinie then .enger else .weichtAb

/-- Eine Beurteilung aus dem Ergebnis nach dem Gesetz `g` und dem nach der Richtlinie `r`: Regelt die Richtlinie den Fall nicht
    (`r = none`), ist das Verhältnis `offen`; sonst vergleicht `Verhaeltnis.vergleiche` mit der Wirkungsordnung `mind`. -/
def Beurteilung.aus {α : Type} (mind : α → α → Prop) [DecidableRel mind] (g : α) (r : Option α) : Beurteilung α where
  nachGesetz := g
  nachRichtlinie := r
  verhaeltnis :=
    match r with
    | none => .offen
    | some x => Verhaeltnis.vergleiche mind x g

section Saetze

variable {α : Type} (mind : α → α → Prop) [DecidableRel mind]

/-- **Satz (keine Regelung):** Regelt die Richtlinie den Fall nicht, bleibt das `none` und das Verhältnis ist `offen`. -/
theorem aus_ohne_regelung (g : α) :
    (Beurteilung.aus mind g none).nachRichtlinie = none ∧ (Beurteilung.aus mind g none).verhaeltnis = .offen :=
  ⟨rfl, rfl⟩

/-- **Satz (keine Regelung ist nie „deckt“):** Ohne Regelung der Richtlinie ist das Verhältnis nie `deckt`. -/
theorem aus_ohne_regelung_nicht_deckt (g : α) (r : Option α) (h : r = none) :
    (Beurteilung.aus mind g r).verhaeltnis ≠ .deckt := by
  subst h
  intro hd
  cases hd

/-- **Satz (deckt):** `deckt` genau dann, wenn die Richtlinie geregelt hat und beide Ergebnisse einander mindestens so viel gewähren. -/
theorem aus_deckt_iff (g : α) (r : Option α) :
    (Beurteilung.aus mind g r).verhaeltnis = .deckt ↔ ∃ x, r = some x ∧ mind x g ∧ mind g x := by
  cases r with
  | none => simp [Beurteilung.aus]
  | some x =>
    simp only [Beurteilung.aus, Verhaeltnis.vergleiche, Option.some.injEq, exists_eq_left']
    by_cases h1 : mind x g <;> by_cases h2 : mind g x <;> simp [h1, h2]

/-- **Satz (enger):** `enger` genau dann, wenn die Richtlinie geregelt hat und das Gesetz mindestens so viel gewährt wie sie, aber nicht
    umgekehrt. -/
theorem aus_enger_iff (g : α) (r : Option α) :
    (Beurteilung.aus mind g r).verhaeltnis = .enger ↔ ∃ x, r = some x ∧ mind g x ∧ ¬ mind x g := by
  cases r with
  | none => simp [Beurteilung.aus]
  | some x =>
    simp only [Beurteilung.aus, Verhaeltnis.vergleiche, Option.some.injEq, exists_eq_left']
    by_cases h1 : mind x g <;> by_cases h2 : mind g x <;> simp [h1, h2]

/-- **Satz (weiter):** `weiter` genau dann, wenn die Richtlinie geregelt hat und sie mindestens so viel gewährt wie das Gesetz, aber nicht
    umgekehrt. -/
theorem aus_weiter_iff (g : α) (r : Option α) :
    (Beurteilung.aus mind g r).verhaeltnis = .weiter ↔ ∃ x, r = some x ∧ mind x g ∧ ¬ mind g x := by
  cases r with
  | none => simp [Beurteilung.aus]
  | some x =>
    simp only [Beurteilung.aus, Verhaeltnis.vergleiche, Option.some.injEq, exists_eq_left']
    by_cases h1 : mind x g <;> by_cases h2 : mind g x <;> simp [h1, h2]

/-- **Satz (nicht weiter als das Gesetz):** `deckt` oder `enger` genau dann, wenn die Richtlinie geregelt hat und das Gesetz mindestens so
    viel gewährt wie sie. -/
theorem aus_nicht_weiter_iff (g : α) (r : Option α) :
    ((Beurteilung.aus mind g r).verhaeltnis = .deckt ∨ (Beurteilung.aus mind g r).verhaeltnis = .enger) ↔
      ∃ x, r = some x ∧ mind g x := by
  rw [aus_deckt_iff, aus_enger_iff]
  constructor
  · rintro (⟨x, hx, _, h⟩ | ⟨x, hx, h, _⟩)
    · exact ⟨x, hx, h⟩
    · exact ⟨x, hx, h⟩
  · rintro ⟨x, hx, h⟩
    by_cases h1 : mind x g
    · exact Or.inl ⟨x, hx, h1, h⟩
    · exact Or.inr ⟨x, hx, h, h1⟩

end Saetze

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Wirkungsordnung für das Beispiel: Zahlen, größere gewähren mehr. -/
private def groesser (a b : Nat) : Prop := b ≤ a

private instance : DecidableRel groesser := fun a b => inferInstanceAs (Decidable (b ≤ a))

/-- Nicht-Leerheit: Jedes Verhältnis, das `aus` liefern kann, kommt vor (hier mit Zahlen, größer gewährt mehr): Das Gesetz sagt 5, die
    Richtlinie 5 (deckt), 3 (enger), 8 (weiter) oder nichts (offen). `weichtAb` liefert `aus` bei einer Ordnung, die zwei Ergebnisse
    nicht vergleichen kann (Beispiel mit Gleichheit als Ordnung). -/
theorem verhaeltnis_beispiele :
    (Beurteilung.aus groesser 5 (some 5)).verhaeltnis = .deckt ∧
    (Beurteilung.aus groesser 5 (some 3)).verhaeltnis = .enger ∧
    (Beurteilung.aus groesser 5 (some 8)).verhaeltnis = .weiter ∧
    (Beurteilung.aus groesser 5 none).verhaeltnis = .offen ∧
    (Beurteilung.aus (fun a b : Nat => a = b) 5 (some 3)).verhaeltnis = .weichtAb := by
  decide

end AustrianLawLean.Grundlagen.Richtlinie
