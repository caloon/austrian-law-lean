import AustrianLawLean.Grundlagen.Wertung

/-!
# Frist mit gesetzlicher Spanne, deren Dauer die Behörde festsetzt (reine Logik)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist das gemeinsame Muster für Normen, die eine Wirkung „mindestens für
… und höchstens für …“ oder nur „höchstens für …“ anordnen, ohne die Dauer selbst festzulegen (etwa die Landesjagdgesetze in
`TirJagdG`, `VbgJagdG`, `BgldJagdG` und `StmkJagdG`: Verweigerung der Jagdkarte). Die Dauer innerhalb der Spanne setzt die Behörde
im Bescheid fest; das Gesetz gibt nur die Grenzen vor. Eine solche Obergrenze ist deshalb keine Dauer, die von selbst abläuft.

## Was modelliert ist

* **Die Spanne `Spanne`:** Untergrenze und Obergrenze in vollendeten Monaten (`Spanne.jahre` rechnet Jahre um).
* **Der Lauf `Lauf`:** die vollendeten Monate seit Fristbeginn (Eingabe) und die im Bescheid festgesetzte Dauer in Monaten
  (`festgesetzt`, `none`, solange keine Dauer festgesetzt oder bekannt ist; Eingabe).
* **Die Wirkung `Spanne.wirkt`:** Ab der Obergrenze wirkt die Frist nicht mehr (`nein`), unabhängig vom Bescheid. Vor der Untergrenze
  wirkt sie immer (`ja`). Dazwischen entscheidet die festgesetzte Dauer; ist keine festgesetzt, bleibt die Wirkung `offen`
  (das Gesetz gibt keine Dauer vor, und das Modell nimmt keine an). Eine festgesetzte Dauer außerhalb der Spanne zählt als
  Untergrenze oder Obergrenze (`Spanne.wirksam`), denn die Behörde darf die Spanne nicht verlassen.
* **Sätze:** `nach_obergrenze_nein`, `vor_untergrenze_ja`, `ohne_festsetzung_offen`, `festsetzung_entscheidet`,
  `wirksam_in_spanne`, `ja_nur_vor_obergrenze`.

## Befunde

* **Die Obergrenze ist keine Dauer:** Bis zur Obergrenze ist die Wirkung ohne festgesetzte Dauer `offen`, nicht `ja`
  (`ohne_festsetzung_offen`); erst die Obergrenze beendet sie in jedem Fall (`nach_obergrenze_nein`).

**Annahmen:** Die Untergrenze wirkt zwingend („mindestens“). Die Zeit seit Fristbeginn und die festgesetzte Dauer gibt der Aufrufer
in vollendeten Monaten ein; das Modell rechnet kein Datum (Fristbeginn, Rechtskraft, Tilgungsfrist: Sache des Aufrufers). Lesart zur
Zählung: Ein Monat ist vollendet, wenn der Tag des nächsten Monats mit derselben Zahl wie der Fristbeginn erreicht ist; am Jahrestag
selbst sind die Monate also schon vollendet, und das Modell sagt dort „Frist vorbei“. Wird der Tag des Fristbeginns nicht mitgerechnet
(„gerechnet vom Eintritt der Rechtskraft“), läuft die Frist erst am Ende dieses Tages ab; das Modell liegt dann bis zu einen Tag daneben, und
am Monatsende kommt die Klemmung von `Datum.plusMonate` hinzu (31. 1. plus ein Monat ist der 28. 2.). Wo es auf den Tag ankommt, rechnet der
Aufrufer mit `Datum.plusMonate` und gibt `vergangen` danach ein. Eine festgesetzte Dauer außerhalb der Spanne zählt als Untergrenze oder
Obergrenze (Lesart: Der Aufrufer gibt die gesetzlich zulässige Dauer ein; ein rechtswidrig kürzerer oder längerer, rechtskräftiger Bescheid
wird hier nicht als solcher abgebildet).

## Nicht modelliert

* Die Bemessung der Dauer durch die Behörde (Art und Schwere der Tat, Verhältnismäßigkeit), Rechtsmittel und Wiedereinsetzung.
* Feste Fristen („für die Dauer von 5 Jahren“): Dafür genügt die Tatsache „Frist läuft“ (ohne Spanne).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Frist mit gesetzlicher Spanne, deren Dauer die Behörde festsetzt (reine Logik, keine Norm): Untergrenze wirkt zwingend, Obergrenze beendet, dazwischen entscheidet die Festsetzung oder bleibt offen | `nach_obergrenze_nein`, `ohne_festsetzung_offen`, `vor_untergrenze_ja`

namespace AustrianLawLean.Grundlagen.Hoechstdauer

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die gesetzliche Spanne einer Frist in vollendeten Monaten: Untergrenze („mindestens“, bei Fehlen 0) und Obergrenze
    („höchstens“, „längstens“). -/
structure Spanne where
  /-- Untergrenze in Monaten (0, wenn das Gesetz keine nennt). -/
  untergrenze : Nat
  /-- Obergrenze in Monaten. -/
  obergrenze : Nat
  deriving Repr, DecidableEq

/-- Die Spanne in ganzen Jahren, in Monaten gespeichert. -/
def Spanne.jahre (untergrenze obergrenze : Nat) : Spanne := ⟨12 * untergrenze, 12 * obergrenze⟩

/-- Der Lauf einer Frist (Eingabe des Aufrufers): vollendete Monate seit Fristbeginn und die im Bescheid festgesetzte Dauer. -/
structure Lauf where
  /-- Vollendete Monate seit Fristbeginn (etwa seit Rechtskraft). -/
  vergangen : Nat
  /-- Die im Bescheid festgesetzte Dauer in Monaten; `none`, wenn keine festgesetzt oder bekannt ist. -/
  festgesetzt : Option Nat
  deriving Repr, DecidableEq

/-- Lauf mit festgesetzter Dauer (Monate seit Fristbeginn, Dauer laut Bescheid in Monaten). -/
def Lauf.mit (vergangen festgesetzt : Nat) : Lauf := ⟨vergangen, some festgesetzt⟩

/-- Lauf ohne festgesetzte Dauer (Monate seit Fristbeginn). -/
def Lauf.ohne (vergangen : Nat) : Lauf := ⟨vergangen, none⟩

/-- Die wirksame Dauer: die festgesetzte Dauer, begrenzt auf die Spanne (die Behörde darf sie nicht verlassen). -/
def Spanne.wirksam (s : Spanne) (festgesetzt : Nat) : Nat := max s.untergrenze (min festgesetzt s.obergrenze)

/-- Wirkt die Frist noch? `nein` ab der Obergrenze; `ja` vor der Untergrenze; dazwischen entscheidet die festgesetzte Dauer, und
    ohne festgesetzte Dauer bleibt es `offen`. -/
def Spanne.wirkt (s : Spanne) (l : Lauf) : Wertung :=
  if s.obergrenze ≤ l.vergangen then nein
  else if l.vergangen < s.untergrenze then ja
  else match l.festgesetzt with
    | some d => ofBool (decide (l.vergangen < s.wirksam d))
    | none => offen

/-- Wirkt die Frist bei einem Tatbestand, der vorliegen kann (`none`: liegt nicht vor, `nein`)? -/
def Spanne.wirktBei (s : Spanne) : Option Lauf → Wertung
  | none => nein
  | some l => s.wirkt l

/-- Ab der Obergrenze wirkt die Frist nicht mehr, was der Bescheid auch sagt. -/
theorem nach_obergrenze_nein (s : Spanne) (l : Lauf) (h : s.obergrenze ≤ l.vergangen) : s.wirkt l = nein := by
  simp [Spanne.wirkt, h]

/-- Vor der Untergrenze wirkt die Frist, gleich was der Bescheid sagt (und noch vor der Obergrenze). -/
theorem vor_untergrenze_ja (s : Spanne) (l : Lauf) (h : l.vergangen < s.untergrenze) (ho : l.vergangen < s.obergrenze) :
    s.wirkt l = ja := by
  have h1 : ¬ s.obergrenze ≤ l.vergangen := by omega
  simp [Spanne.wirkt, h1, h]

/-- Zwischen Untergrenze und Obergrenze bleibt die Wirkung ohne festgesetzte Dauer offen: Die Obergrenze ist keine Dauer. -/
theorem ohne_festsetzung_offen (s : Spanne) (l : Lauf) (hf : l.festgesetzt = none)
    (hu : s.untergrenze ≤ l.vergangen) (ho : l.vergangen < s.obergrenze) : s.wirkt l = offen := by
  have h1 : ¬ s.obergrenze ≤ l.vergangen := by omega
  have h2 : ¬ l.vergangen < s.untergrenze := by omega
  simp [Spanne.wirkt, h1, h2, hf]

/-- Zwischen Untergrenze und Obergrenze entscheidet die festgesetzte Dauer (begrenzt auf die Spanne). -/
theorem festsetzung_entscheidet (s : Spanne) (l : Lauf) (d : Nat) (hf : l.festgesetzt = some d)
    (hu : s.untergrenze ≤ l.vergangen) (ho : l.vergangen < s.obergrenze) :
    s.wirkt l = ofBool (decide (l.vergangen < s.wirksam d)) := by
  have h1 : ¬ s.obergrenze ≤ l.vergangen := by omega
  have h2 : ¬ l.vergangen < s.untergrenze := by omega
  simp [Spanne.wirkt, h1, h2, hf]

/-- Die wirksame Dauer liegt in der Spanne (die Untergrenze ist nicht größer als die Obergrenze). -/
theorem wirksam_in_spanne (s : Spanne) (d : Nat) (h : s.untergrenze ≤ s.obergrenze) :
    s.untergrenze ≤ s.wirksam d ∧ s.wirksam d ≤ s.obergrenze := by
  unfold Spanne.wirksam
  omega

/-- Die Frist wirkt (`ja`) nur vor der Obergrenze, in jedem Lauf. -/
theorem ja_nur_vor_obergrenze (s : Spanne) (l : Lauf) (h : s.wirkt l = ja) : l.vergangen < s.obergrenze := by
  cases Nat.lt_or_ge l.vergangen s.obergrenze with
  | inl h' => exact h'
  | inr h' =>
    rw [nach_obergrenze_nein s l h'] at h
    cases h

/-- Ein Tatbestand, der nicht vorliegt, wirkt nicht, gleich wie die Spanne ist. -/
theorem wirktBei_none (s : Spanne) : s.wirktBei none = nein := rfl

/-- Die Umrechnung von Jahren in Monate: Untergrenze und Obergrenze sind zwölfmal die Jahre. -/
theorem jahre_untergrenze (a b : Nat) : (Spanne.jahre a b).untergrenze = 12 * a := rfl

/-- Die Umrechnung von Jahren in Monate: Obergrenze zwölfmal die Jahre. -/
theorem jahre_obergrenze (a b : Nat) : (Spanne.jahre a b).obergrenze = 12 * b := rfl

/-- Grenzfälle der Spanne ein bis drei Jahre: nach 11 Monaten wirkt die Frist (Untergrenze), nach 12 ohne Festsetzung offen; nach 35 Monaten
    offen, nach 36 vorbei. -/
theorem grenzfaelle_ein_bis_drei_jahre :
    (Spanne.jahre 1 3).wirkt (Lauf.ohne 11) = ja ∧ (Spanne.jahre 1 3).wirkt (Lauf.ohne 12) = offen ∧
    (Spanne.jahre 1 3).wirkt (Lauf.ohne 35) = offen ∧ (Spanne.jahre 1 3).wirkt (Lauf.ohne 36) = nein := by
  decide

/-- Beispiel: Spanne ein bis drei Jahre (12 bis 36 Monate). Nach 40 Monaten wirkt die Frist nicht mehr; nach 6 Monaten wirkt sie;
    nach 20 Monaten ohne festgesetzte Dauer ist es offen; mit festgesetzten 24 Monaten wirkt sie nach 20, nicht nach 24 Monaten. -/
theorem beispiel_ein_bis_drei_jahre :
    (Spanne.jahre 1 3).wirkt (Lauf.ohne 40) = nein ∧
    (Spanne.jahre 1 3).wirkt (Lauf.ohne 6) = ja ∧
    (Spanne.jahre 1 3).wirkt (Lauf.ohne 20) = offen ∧
    (Spanne.jahre 1 3).wirkt (Lauf.mit 20 24) = ja ∧
    (Spanne.jahre 1 3).wirkt (Lauf.mit 24 24) = nein ∧
    (Spanne.jahre 1 3).wirkt (Lauf.mit 20 100) = ja ∧
    (Spanne.jahre 1 3).wirkt (Lauf.mit 36 100) = nein := by
  decide

end AustrianLawLean.Grundlagen.Hoechstdauer
