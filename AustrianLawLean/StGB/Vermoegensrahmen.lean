import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Strafgesetzbuch, §§ 139 bis 169: Strafrahmen und Prüfausgang (lokale Schnittstelle des Pakets 4)

Dieses Modul enthält keine Norm und kein Zitat. Es ist die schmale, **lokale** Schnittstelle für die Module des Pakets
„StGB §§ 139 bis 169“ (`StGB.RaubErpressung`, `StGB.Betrugsdelikte`, `StGB.Untreue`, …): ein Strafrahmen mit wahlweiser Geldstrafe und ein
Prüfausgang mit eigenem Offen-Ausgang. Es ist kein allgemeiner Baustein des StGB; wo ein gemeinsamer Baustein für Strafrahmen
und Wertgrenzen entsteht (Paket 1), wird dieser Typ dort aufgehen. Die Wertgrenzen 5 000 und 300 000 Euro stammen aus
`StGB.Delikte` (`Delikte.wertgrenzeKleinCent`, `Delikte.wertgrenzeGrossCent`), alle anderen Grenzen stehen als Konstanten in
den Modulen, die sie brauchen.

* **Strafrahmen** (`Rahmen`): Untergrenze und Obergrenze der Freiheitsstrafe in Monaten (Obergrenze auch lebenslang), wahlweise
  Geldstrafe bis zu so vielen Tagessätzen. `Rahmen.strafdrohung` übersetzt in `AllgemeinerTeil.Strafdrohung` (für § 17 und § 57).
* **Prüfausgang** (`Ergebnis`): `nichtErfuellt` (der Tatbestand ist nicht erfüllt, **nicht** „straflos“ und nicht „erlaubt“),
  `offen` (der Tatbestand hängt an einer offenen Wertung), `strafbar r` (Tatbestand erfüllt, Strafdrohung `r`) und
  `strafaufgehoben r` (Tatbestand erfüllt, aber ein Strafaufhebungsgrund greift: „nicht zu bestrafen“). Rechtswidrigkeit und
  Schuld sind nicht Teil dieses Ausgangs; sie prüft der Aufrufer getrennt.
* **Wertüberschreitung** (`uebersteigt`): „übersteigt“ und „mehr als“ sind streng (genau die Grenze genügt nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: (lokale Schnittstelle, keine Norm) | `strenger_eq`, `strenger_obergrenze`, `uebersteigt_grenze_klein`, `uebersteigt_grenze_gross`

namespace AustrianLawLean.StGB.Vermoegensrahmen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung)

/-- Obergrenze einer Freiheitsstrafe: zeitlich (Monate) oder lebenslang. -/
inductive Obergrenze where
  | monate (n : Nat)
  | lebenslang
  deriving DecidableEq, Repr

/-- Obergrenze als Zahl in Monaten (lebenslang als 241, größer als jede zeitliche Strafe bis 20 Jahre). -/
def Obergrenze.zahl : Obergrenze → Nat
  | .monate n => n
  | .lebenslang => 241

/-- Gesetzlicher Strafrahmen: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0, wo das Gesetz keine nennt). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe. -/
  bis : Obergrenze
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen (`none`, wo das Gesetz keine Geldstrafe nennt). -/
  geldTagessaetze : Option Nat
  deriving DecidableEq, Repr

namespace Rahmen

/-- *Freiheitsstrafe bis zu `m` Monaten* (ohne Geldstrafe). -/
def bis' (m : Nat) : Rahmen := ⟨0, .monate m, none⟩

/-- *Freiheitsstrafe bis zu `m` Monaten oder Geldstrafe bis zu `ts` Tagessätzen*. -/
def bisOderGeld (m ts : Nat) : Rahmen := ⟨0, .monate m, some ts⟩

/-- *Freiheitsstrafe von `a` bis zu `b` Monaten*. -/
def vonBis (a b : Nat) : Rahmen := ⟨a, .monate b, none⟩

/-- Übersetzung in `AllgemeinerTeil.Strafdrohung` (Freiheitsstrafe). -/
def strafdrohung (r : Rahmen) : Strafdrohung :=
  match r.bis with
  | .lebenslang => .lebenslang
  | .monate b => .freiheitsstrafeMonate r.vonMonate b

/-- Ist die Tat mit mehr als `m` Monaten Freiheitsstrafe bedroht? -/
def mehrAls (r : Rahmen) (m : Nat) : Bool :=
  match r.bis with
  | .lebenslang => true
  | .monate b => decide (m < b)

/-- Der strengere von zwei Strafrahmen: größere Obergrenze, bei gleicher Obergrenze größere Untergrenze (bei Gleichstand der
    erste). Für „die Strafdrohung der strengsten erfüllten Stufe“. -/
def strenger (a b : Rahmen) : Rahmen :=
  if a.bis.zahl < b.bis.zahl then b
  else if b.bis.zahl < a.bis.zahl then a
  else if a.vonMonate < b.vonMonate then b else a

end Rahmen

/-- Voraussetzung der Strafverfolgung (Verfolgungsermächtigung und ähnliche Antragserfordernisse). -/
inductive Verfolgung where
  /-- Keine besondere Voraussetzung (nach den allgemeinen Regeln zu verfolgen). -/
  | allgemein
  /-- Nur mit Ermächtigung des Verletzten (oder des Berechtigten) zu verfolgen. -/
  | nurMitErmaechtigung
  /-- Nur auf Verlangen des Verletzten zu verfolgen. -/
  | nurAufVerlangen
  deriving DecidableEq, Repr

/-- **Satz:** `strenger` ist eine der beiden Eingaben. -/
theorem strenger_eq (a b : Rahmen) : Rahmen.strenger a b = a ∨ Rahmen.strenger a b = b := by
  unfold Rahmen.strenger
  split <;> try (right; rfl)
  split <;> try (left; rfl)
  split <;> first | (right; rfl) | (left; rfl)

/-- **Satz:** Die Obergrenze von `strenger` ist mindestens die jeder Eingabe. -/
theorem strenger_obergrenze (a b : Rahmen) :
    a.bis.zahl ≤ (Rahmen.strenger a b).bis.zahl ∧ b.bis.zahl ≤ (Rahmen.strenger a b).bis.zahl := by
  unfold Rahmen.strenger
  split <;> try (constructor <;> omega)
  split <;> try (constructor <;> omega)
  split <;> (constructor <;> omega)

/-- Prüfausgang eines Tatbestands samt Strafdrohung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nicht: straflos, nicht: erlaubt). -/
  | nichtErfuellt
  /-- Der Tatbestand hängt an einer offenen Wertung. -/
  | offen
  /-- Der Tatbestand ist erfüllt; Strafdrohung `r`. -/
  | strafbar (r : Rahmen)
  /-- Der Tatbestand ist erfüllt, ein Strafaufhebungsgrund greift („nicht zu bestrafen“); die Strafdrohung `r` bliebe sonst. -/
  | strafaufgehoben (r : Rahmen)
  deriving DecidableEq, Repr

instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Aus einer Tatbestandswertung und der Strafdrohung bei erfülltem Tatbestand wird der Prüfausgang. -/
def aus (w : Wertung) (r : Rahmen) : Ergebnis :=
  match w with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja => .strafbar r

/-- Wie `aus`, mit einem Strafaufhebungsgrund (`ja`: greift, `nein`: greift nicht, `offen`: offen). Der Tatbestand wird zuerst
    ausgewertet; ein feststehender Mangel des Tatbestands schlägt einen offenen Strafaufhebungsgrund. -/
def ausMitAufhebung (w aufhebung : Wertung) (r : Rahmen) : Ergebnis :=
  match w with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match aufhebung with
    | .ja => .strafaufgehoben r
    | .nein => .strafbar r
    | .offen => .offen

/-- „Übersteigt“ ist streng: Der Betrag in Cent muss größer als die Grenze sein. -/
def uebersteigt (betragCent grenzeCent : Nat) : Bool := decide (grenzeCent < betragCent)

/-- Die Grenzfälle von `uebersteigt` an der ersten Wertgrenze (5 000 Euro): genau 5 000 Euro übersteigen nicht, ein Cent mehr
    schon. -/
theorem uebersteigt_grenze_klein :
    uebersteigt Delikte.wertgrenzeKleinCent Delikte.wertgrenzeKleinCent = false ∧
    uebersteigt (Delikte.wertgrenzeKleinCent + 1) Delikte.wertgrenzeKleinCent = true := by decide

/-- Die Grenzfälle von `uebersteigt` an der zweiten Wertgrenze (300 000 Euro). -/
theorem uebersteigt_grenze_gross :
    uebersteigt Delikte.wertgrenzeGrossCent Delikte.wertgrenzeGrossCent = false ∧
    uebersteigt (Delikte.wertgrenzeGrossCent + 1) Delikte.wertgrenzeGrossCent = true := by decide

/-- **Satz (feststehend schlägt offen):** Ist der Tatbestand nicht erfüllt, ist der Ausgang `nichtErfuellt`, auch wenn der
    Strafaufhebungsgrund offen ist; ist er offen, bleibt der Ausgang offen, auch wenn der Strafaufhebungsgrund feststeht. -/
theorem ausMitAufhebung_tatbestand_zuerst (a : Wertung) (r : Rahmen) :
    ausMitAufhebung .nein a r = .nichtErfuellt ∧ ausMitAufhebung .offen a r = .offen := by
  constructor <;> rfl

/-- Der Prüfausgang `aus` ist nur dann `strafbar`, wenn der Tatbestand feststeht. -/
theorem aus_strafbar_gdw (w : Wertung) (r r' : Rahmen) : aus w r = .strafbar r' ↔ w = .ja ∧ r = r' := by
  cases w <;> simp [aus] <;> intro h <;> exact h

/-- **Satz (Monotonie von `aus`):** Entscheidet man eine offene Tatbestandswertung, verfeinert sich der Ausgang. -/
theorem aus_monoton (r : Rahmen) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => aus w r) := by
  intro a a' h
  show AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert (aus a r) (aus a' r)
  rcases h with h | h
  · subst h; exact Or.inl rfl
  · subst h; exact Or.inr rfl

/-- **Satz (Bausteine des Strafrahmens):** Die Kurzformen setzen Untergrenze, Obergrenze und Geldstrafe wie benannt. -/
theorem rahmen_bausteine :
    Rahmen.bis' 24 = ⟨0, .monate 24, none⟩ ∧ Rahmen.bisOderGeld 6 360 = ⟨0, .monate 6, some 360⟩ ∧
    Rahmen.vonBis 12 120 = ⟨12, .monate 120, none⟩ ∧ (Rahmen.bis' 24).bis.zahl = 24 ∧
    Obergrenze.lebenslang.zahl = 241 := by decide

/-- **Satz (`mehrAls` ist streng):** Genau die Obergrenze ist nicht „mehr als“, ein Monat weniger schon; lebenslang ist mehr als jede
    zeitliche Strafe. -/
theorem mehrAls_grenze :
    (Rahmen.bis' 36).mehrAls 36 = false ∧ (Rahmen.bis' 36).mehrAls 35 = true ∧
    (⟨0, .lebenslang, none⟩ : Rahmen).mehrAls 1000 = true := by decide

/-- **Satz (`strenger` bei Gleichstand der Obergrenze):** Bei gleicher Obergrenze entscheidet die größere Untergrenze, bei vollem
    Gleichstand der erste Rahmen. -/
theorem strenger_gleichstand :
    Rahmen.strenger (Rahmen.vonBis 6 60) (Rahmen.vonBis 12 60) = Rahmen.vonBis 12 60 ∧
    Rahmen.strenger (Rahmen.vonBis 12 60) (Rahmen.vonBis 6 60) = Rahmen.vonBis 12 60 ∧
    Rahmen.strenger (Rahmen.bis' 60) (Rahmen.bisOderGeld 60 360) = Rahmen.bis' 60 ∧
    Rahmen.strenger (Rahmen.bisOderGeld 60 360) (Rahmen.bis' 60) = Rahmen.bisOderGeld 60 360 := by decide

/-- **Satz (Prüfausgänge):** `aus` ordnet die Wertung zu; ein Strafaufhebungsgrund wirkt nur bei feststehendem Tatbestand. -/
theorem aus_zuordnung (r : Rahmen) :
    aus .nein r = .nichtErfuellt ∧ aus .offen r = .offen ∧ aus .ja r = .strafbar r ∧
    ausMitAufhebung .ja .ja r = .strafaufgehoben r ∧ ausMitAufhebung .ja .nein r = .strafbar r ∧
    ausMitAufhebung .ja .offen r = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end AustrianLawLean.StGB.Vermoegensrahmen
