import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Fischereigesetz 2002: Fischen mit und ohne Karte, Jahresfischerkarte

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026, § 2 (`LSB40023711`), § 15 (`LSB40023721`), § 16 (`LSB40023722`), § 21 (`LSB40023725`), § 43 (`LSB40023738`); Gesetzesnummer
20000203, ‚Gesetz vom 3. Juli 2002 über die Regelung der Fischerei im Land Salzburg (Fischereigesetz 2002)‘,
LGBl Nr 81/2002.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 15 Abs 1:** „Soweit Abs. 3 nicht anderes bestimmt, dürfen nur Fischereiausübungsberechtigte (§ 2 Z 6) fischen.“
* **§ 15 Abs 3 Z 1:** „Fischen ohne gültige Fischerkarte ist gestattet: 1. Minderjährigen bis zum vollendeten
  15. Lebensjahr, die sich in Begleitung eines entscheidungsfähigen volljährigen Fischereiausübungsberechtigten
  befinden;“
* **§ 16 Abs 3 lit a bis d:** „Eine Jahresfischerkarte darf nur für Personen ausgestellt werden, die a) das 12.
  Lebensjahr vollendet haben, b) die fischereifachliche Eignung besitzen, c) nach ihrem bisherigen Verhalten eine
  ordnungsgemäße Ausübung des Fischfanges gewährleisten und d) die Fischereiumlage (§ 43 Abs 2 Z 1) an den
  Landesfischereiverband nachweislich eingezahlt haben.“
* **§ 2 Z 6:** „Fischereiausübungsberechtigter: eine natürliche Person, die im Besitz einer gültigen Fischerkarte und
  der privatrechtlichen Erlaubnis des Bewirtschafters zum Fischen ist;“
* **§ 21 Abs 1:** Schonzeiten und Mindestlängen setzt der Landesfischereiverband durch Verordnung fest; die
  Verbote in § 21 Abs 3 („Während der Schonzeit dürfen die geschonten Wassertierarten nicht gefangen werden.“)
  stehen im Gesetz. Die Schonzeiten selbst sind hier nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH oder eines Landesverwaltungsgerichts zu den modellierten Bestimmungen des Fischereigesetzes 2002 gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, „Fischereiberechtigter“, „Schonzeit“).

## Befunde

* **Kinder bis 15 fischen begleitet ohne Karte (`fischenSbg_begleitet`):** Bis zum vollendeten 15. Lebensjahr ist das
  Fischen ohne Fischerkarte gestattet, wenn ein entscheidungsfähiger volljähriger Fischereiausübungsberechtigter begleitet
  (§ 15 Abs 3 Z 1). Das Modell nimmt `begleitet` als Tatsache; das Ergebnis hängt nicht davon ab, ob das Kind selbst
  Fischereiausübungsberechtigter ist. Ob es daneben die Erlaubnis des Bewirtschafters braucht (§ 15 Abs 2), prüft das Modell
  nicht.
* **Ab 15 kein Begleitfall (`fischenSbg_ab_fuenfzehn`, `fischenSbg_ab_fuenfzehn_ohne_berechtigung`):** Ab dem
  15. Geburtstag gibt es im Modell keinen Begleitfall; ohne Berechtigung nach § 2 Z 6 trägt dann kein modellierter Grund das
  Fischen (`keinModellierterGrund`). Die Ausnahmen Z 2 (Behinderung) und Z 3 (Unterricht) sind nicht modelliert; beide
  verlangen einen anwesenden entscheidungsfähigen volljährigen Fischereiausübungsberechtigten.
* **Jahresfischerkarte erst ab 12 (`jahresKarteVoraussetzungen_unter_zwoelf`):** Unter 12 liegen die Voraussetzungen des
  § 16 Abs 3 nicht vor, auch wenn die Wertung nach lit c offen ist. Ab 12, mit Eignung und Umlage, entscheidet allein die
  Wertung nach lit c (`jahresKarteVoraussetzungen_ab_zwoelf`). Die Gastfischerkarte ist nicht modelliert.
* **Fischereiausübungsberechtigter (§ 2 Z 6):** Das Gesetz verlangt Karte *und* privatrechtliche Erlaubnis des
  Bewirtschafters. Das Modell übernimmt diese Berechtigung als Tatsache (`berechtigt`).

**Lesart:** „bis zum vollendeten 15. Lebensjahr“ (§ 15 Abs 3 Z 1) wird als `alter < 15` gelesen (ein Fünfzehnjähriger ist
nicht mehr erfasst: `fischenSbg 15 true false = .keinModellierterGrund`); „das 12. Lebensjahr vollendet haben“ (§ 16 Abs 3
lit a) als `12 ≤ alter`. Für die erste Formulierung gibt das Gesetz nicht ausdrücklich an, ob der Tag der Vollendung noch
erfasst ist.

## Nicht modelliert

* § 15 Abs 2 (Erlaubnis des Bewirtschafters), Abs 3 Z 2 (Behinderung) und Z 3 (Ausbildung), Abs 4 (Mitführen), Abs 5
  (Elektrobefischung); § 16 Abs 1 Z 2 und 3, Abs 4 und 5 (Gastfischerkarten, ab 12); § 17 bis § 20 (Eignung, Prüfung,
  Verlängerung, Entziehung); § 21 (Schonzeiten und Mindestlängen, Verordnung).
-/

-- Modultabelle: Fischereigesetz 2002 §§ 15, 16 (Fischen, Jahresfischerkarte) | `fischenSbg`, `jahresKarteVoraussetzungen`

namespace AustrianLawLean.SbgFischG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Fischen nach § 15 Abs 1 und Abs 3 Z 1 (die Ausnahmen Abs 3 Z 2 und Z 3 und Abs 5 sind nicht modelliert). -/
inductive Fischen where
  /-- § 15 Abs 3 Z 1: ohne Fischerkarte gestattet (begleitet, bis zum vollendeten 15. Lebensjahr). Abs 3 befreit nach seinem
  Wortlaut von der Fischerkarte; ob daneben die privatrechtliche Erlaubnis des Bewirtschafters nötig ist (§ 15 Abs 2 lässt sie
  „abgesehen von Abs. 3“ auch an Personen ohne Fischerkarte zu), prüft das Modell nicht. -/
  | begleitet
  /-- § 15 Abs 1: Fischereiausübungsberechtigter (§ 2 Z 6: Fischerkarte und Erlaubnis des Bewirtschafters). -/
  | berechtigt
  /-- Weder Abs 1 noch Abs 3 Z 1 trifft zu. Ob Abs 3 Z 2 (Behinderung), Z 3 (Unterricht) oder Abs 5 (Elektrobefischung)
  greift, prüft das Modell nicht; greifen auch sie nicht, ist das Fischen nach Abs 1 nicht erlaubt. -/
  | keinModellierterGrund
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und Abs 3 Z 1. `begleitet` (Tatsache): ein entscheidungsfähiger volljähriger Fischereiausübungsberechtigter
begleitet; `berechtigt` (Tatsache): Fischereiausübungsberechtigter nach § 2 Z 6 (Fischerkarte und Erlaubnis des
Bewirtschafters). Alter in vollendeten Jahren; „bis zum vollendeten 15. Lebensjahr“ ist als `alter < 15` gelesen (Lesart, siehe
Dateikopf). -/
def fischenSbg (alter : Nat) (begleitet berechtigt : Bool) : Fischen :=
  if alter < 15 && begleitet then .begleitet
  else if berechtigt then .berechtigt
  else .keinModellierterGrund

/-- § 15 Abs 3 Z 1: unter 15 mit Begleitung ist das Fischen ohne Fischerkarte gestattet. -/
theorem fischenSbg_begleitet (alter : Nat) (berechtigt : Bool) (h : alter < 15) :
    fischenSbg alter true berechtigt = .begleitet := by
  simp [fischenSbg, h]

/-- § 15: ab 15 gibt es im Modell keinen Begleitfall. -/
theorem fischenSbg_ab_fuenfzehn (alter : Nat) (berechtigt : Bool) (h : 15 ≤ alter) :
    fischenSbg alter true berechtigt ≠ .begleitet := by
  have h3 : ¬ alter < 15 := by omega
  cases berechtigt <;> simp [fischenSbg, h3]

/-- § 15 Abs 1: ab 15 ohne Berechtigung trägt kein modellierter Grund das Fischen (Z 2 und Z 3 nicht geprüft). -/
theorem fischenSbg_ab_fuenfzehn_ohne_berechtigung (alter : Nat) (h : 15 ≤ alter) :
    fischenSbg alter false false = .keinModellierterGrund := by
  have h3 : ¬ alter < 15 := by omega
  simp [fischenSbg, h3]

example : fischenSbg 13 true false = .begleitet := by decide
example : fischenSbg 14 true false = .begleitet := by decide
example : fischenSbg 15 true false = .keinModellierterGrund := by decide
example : fischenSbg 16 false true = .berechtigt := by decide
example : fischenSbg 16 false false = .keinModellierterGrund := by decide
example : fischenSbg 13 false false = .keinModellierterGrund := by decide

/-- § 16 Abs 3 lit a bis d (notwendige Bedingungen, „darf nur … ausgestellt werden“): Liegen die Voraussetzungen vor?
`ja` heißt nur, dass lit a bis d erfüllt sind, nicht, dass die Karte ausgestellt wird (Zuständigkeit, Antrag und Nachweis der
Eignung nach § 17 sind nicht geprüft). `geeignet` (lit b, fischereifachliche Eignung) und `umlage` (lit d) sind Tatsachen;
`verhalten` (lit c: „nach ihrem bisherigen Verhalten eine ordnungsgemäße Ausübung des Fischfanges gewährleisten“) ist eine
Wertung. Feststehend schlägt offen: Fehlt lit a, b oder d, ist das Ergebnis `nein`, auch wenn lit c offen ist. -/
def jahresKarteVoraussetzungen (alter : Nat) (geeignet : Bool) (verhalten : Wertung) (umlage : Bool) : Wertung :=
  und (ofBool (decide (12 ≤ alter) && geeignet && umlage)) verhalten

/-- § 16 Abs 3 lit a: unter 12 liegen die Voraussetzungen nicht vor, gleich wie lit c bewertet ist. -/
theorem jahresKarteVoraussetzungen_unter_zwoelf (alter : Nat) (g u : Bool) (v : Wertung) (h : alter < 12) :
    jahresKarteVoraussetzungen alter g v u = nein := by
  have h3 : ¬ 12 ≤ alter := by omega
  cases v <;> simp [jahresKarteVoraussetzungen, h3, ofBool, und]

/-- § 16 Abs 3: ab 12, mit Eignung und Umlage, entscheidet allein die Wertung nach lit c. -/
theorem jahresKarteVoraussetzungen_ab_zwoelf (alter : Nat) (v : Wertung) (h : 12 ≤ alter) :
    jahresKarteVoraussetzungen alter true v true = v := by
  cases v <;> simp [jahresKarteVoraussetzungen, h, ofBool, und]

/-- § 16 Abs 3 lit d: fehlt die Umlage, liegen die Voraussetzungen nicht vor, gleich wie lit c bewertet ist. -/
theorem jahresKarteVoraussetzungen_ohne_umlage (alter : Nat) (g : Bool) (v : Wertung) :
    jahresKarteVoraussetzungen alter g v false = nein := by
  cases g <;> cases v <;> simp [jahresKarteVoraussetzungen, ofBool, und]

example : jahresKarteVoraussetzungen 11 true ja true = nein := by decide
example : jahresKarteVoraussetzungen 12 true ja true = ja := by decide
example : jahresKarteVoraussetzungen 12 true offen true = offen := by decide
example : jahresKarteVoraussetzungen 12 true nein true = nein := by decide
example : jahresKarteVoraussetzungen 12 false offen true = nein := by decide
example : jahresKarteVoraussetzungen 12 true ja false = nein := by decide

end AustrianLawLean.SbgFischG
