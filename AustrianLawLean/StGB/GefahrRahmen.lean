import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Strafgesetzbuch, §§ 170 bis 193: Strafrahmen und Prüfausgang (lokale Schnittstelle des Pakets 5)

Dieses Modul enthält keine Norm und kein Zitat. Es ist die schmale, **lokale** Schnittstelle für die Module des Pakets
„StGB §§ 170 bis 193“ (`StGB.Gemeingefaehrdung`, `StGB.Kernmaterial`, `StGB.UebertragbareKrankheiten`, `StGB.Umwelt`,
`StGB.Kurpfuscherei`, `StGB.Luftfahrt`, `StGB.ReligionTotenruhe`, `StGB.Ehedelikte`): ein Strafrahmen mit wahlweiser Geldstrafe
und ein Prüfausgang mit eigenem Offen-Ausgang. Es ist kein allgemeiner Baustein des StGB; wo ein gemeinsamer Baustein für
Strafrahmen entsteht (Paket 1), wird dieser Typ dort aufgehen.

* **Strafrahmen** (`Rahmen`): Untergrenze und Obergrenze der Freiheitsstrafe in Monaten (Obergrenze auch lebenslang), wahlweise
  Geldstrafe bis zu so vielen Tagessätzen. `Rahmen.strafdrohung` übersetzt in `AllgemeinerTeil.Strafdrohung` (für § 17 und § 57).
* **Prüfausgang** (`Ergebnis`): `nichtErfuellt` (der Tatbestand ist nicht erfüllt, **nicht** „straflos“ und nicht „erlaubt“),
  `offen` (der Tatbestand hängt an einer offenen Wertung), `strafbar r` (Tatbestand erfüllt, Strafdrohung `r`) und
  `strafaufgehoben r` (Tatbestand erfüllt, aber ein Strafaufhebungsgrund greift: „nicht zu bestrafen“). Rechtswidrigkeit und
  Schuld sind nicht Teil dieses Ausgangs; sie prüft der Aufrufer getrennt.
* **Wertüberschreitung** (`uebersteigt`): „übersteigt“ ist streng (genau die Grenze genügt nicht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.GefahrRahmen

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

/-- *Freiheitsstrafe von `a` Monaten bis zu lebenslang*. -/
def vonBisLebenslang (a : Nat) : Rahmen := ⟨a, .lebenslang, none⟩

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
    erste). -/
def strenger (a b : Rahmen) : Rahmen :=
  if a.bis.zahl < b.bis.zahl then b
  else if b.bis.zahl < a.bis.zahl then a
  else if a.vonMonate < b.vonMonate then b else a

end Rahmen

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

/-- **Satz (feststehend schlägt offen):** Ist der Tatbestand nicht erfüllt, ist der Ausgang `nichtErfuellt`, auch wenn der
    Strafaufhebungsgrund offen ist; ist er offen, bleibt der Ausgang offen, auch wenn der Strafaufhebungsgrund feststeht. -/
theorem ausMitAufhebung_tatbestand_zuerst (a : Wertung) (r : Rahmen) :
    ausMitAufhebung .nein a r = .nichtErfuellt ∧ ausMitAufhebung .offen a r = .offen := by
  constructor <;> rfl

/-- **Satz:** `aus` liefert genau dann `strafbar r'`, wenn die Wertung `ja` ist und `r' = r`. -/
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

/-- **Satz (Monotonie von `ausMitAufhebung`):** Wer den Strafaufhebungsgrund oder den Tatbestand entscheidet, verfeinert den
    Ausgang. -/
theorem ausMitAufhebung_monoton (r : Rahmen) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton
      (fun p : Wertung × Wertung => ausMitAufhebung p.1 p.2 r) := by
  intro ⟨w, v⟩ ⟨w', v'⟩ ⟨hw, hv⟩
  have hw : w = .offen ∨ w = w' := hw
  have hv : v = .offen ∨ v = v' := hv
  show ausMitAufhebung w v r = .offen ∨ ausMitAufhebung w v r = ausMitAufhebung w' v' r
  rcases hw with rfl | rfl <;> rcases hv with rfl | rfl <;>
    first
    | (left; rfl)
    | (right; rfl)
    | (cases w <;> first | (left; rfl) | (right; rfl))
    | (cases v <;> first | (left; rfl) | (right; rfl))

/-- **Satz:** Die Hilfskonstruktoren bilden die genannten Rahmen ab (beide Grenzen, mit und ohne Geldstrafe). -/
theorem konstruktoren_faelle :
    Rahmen.bis' 36 = ⟨0, .monate 36, none⟩ ∧ Rahmen.bisOderGeld 12 720 = ⟨0, .monate 12, some 720⟩ ∧
    Rahmen.vonBis 6 60 = ⟨6, .monate 60, none⟩ ∧ Rahmen.vonBisLebenslang 120 = ⟨120, .lebenslang, none⟩ := by decide

/-- **Satz:** „Mehr als `m` Monate“ ist streng; lebenslang ist stets mehr. -/
theorem mehrAls_grenzen :
    (Rahmen.bis' 36).mehrAls 36 = false ∧ (Rahmen.bis' 36).mehrAls 35 = true ∧
    (Rahmen.vonBisLebenslang 120).mehrAls 1000 = true := by decide

/-- **Satz:** `strenger` wählt die größere Obergrenze, bei gleicher Obergrenze die größere Untergrenze, bei Gleichstand den ersten. -/
theorem strenger_faelle :
    Rahmen.strenger (Rahmen.vonBis 0 12) (Rahmen.vonBis 0 36) = Rahmen.vonBis 0 36 ∧
    Rahmen.strenger (Rahmen.vonBis 0 36) (Rahmen.vonBis 0 12) = Rahmen.vonBis 0 36 ∧
    Rahmen.strenger (Rahmen.vonBis 6 36) (Rahmen.vonBis 12 36) = Rahmen.vonBis 12 36 ∧
    Rahmen.strenger (Rahmen.vonBis 12 36) (Rahmen.vonBis 6 36) = Rahmen.vonBis 12 36 ∧
    Rahmen.strenger (Rahmen.bis' 36) (Rahmen.bisOderGeld 36 720) = Rahmen.bis' 36 ∧
    Rahmen.strenger (Rahmen.bis' 12) (Rahmen.vonBisLebenslang 0) = Rahmen.vonBisLebenslang 0 := by decide

/-- **Satz:** Übersetzung in die Strafdrohung des Allgemeinen Teils: zeitlich und lebenslang. -/
theorem strafdrohung_faelle :
    (Rahmen.vonBis 6 60).strafdrohung = .freiheitsstrafeMonate 6 60 ∧
    (Rahmen.vonBisLebenslang 120).strafdrohung = .lebenslang := by decide

/-- **Satz:** Die Prüfausgänge `aus` und `ausMitAufhebung` in allen neun Fällen (Tatbestand und Strafaufhebungsgrund je `ja`, `nein`,
    `offen`): `nein` beim Tatbestand schlägt alles, `offen` beim Tatbestand bleibt offen, bei erfülltem Tatbestand entscheidet der
    Strafaufhebungsgrund. -/
theorem aus_faelle (r : Rahmen) :
    aus .ja r = .strafbar r ∧ aus .nein r = .nichtErfuellt ∧ aus .offen r = .offen ∧
    ausMitAufhebung .ja .ja r = .strafaufgehoben r ∧ ausMitAufhebung .ja .nein r = .strafbar r ∧
    ausMitAufhebung .ja .offen r = .offen ∧
    ausMitAufhebung .nein .ja r = .nichtErfuellt ∧ ausMitAufhebung .nein .nein r = .nichtErfuellt ∧
    ausMitAufhebung .offen .ja r = .offen ∧ ausMitAufhebung .offen .nein r = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz:** „Übersteigt“ ist streng, an einer Grenze von 50 000 Euro (5 000 000 Cent) wie an der Grenze 0. -/
theorem uebersteigt_grenzen :
    uebersteigt 5000000 5000000 = false ∧ uebersteigt 5000001 5000000 = true ∧ uebersteigt 4999999 5000000 = false ∧
    uebersteigt 0 0 = false ∧ uebersteigt 1 0 = true := by decide

end AustrianLawLean.StGB.GefahrRahmen
