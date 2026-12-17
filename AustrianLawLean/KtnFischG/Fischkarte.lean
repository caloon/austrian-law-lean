/-!
# Kärntner Fischereigesetz (K-FG): Jahresfischerkarte und Aufsichtsfischen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026, § 25 (`LKT40011424`), § 26 (`LKT40016969`), § 27 (`LKT40001754`), § 30 (`LKT40016972`), § 34 (`LKT40001761`); Gesetzesnummer
20000023, ‚Gesetz vom 12. Juli 2000, betreffend die Fischerei im Land Kärnten (Kärntner Fischereigesetz-K-FG)‘,
LGBl Nr 62/2000. Letzte Änderung in der Liste: LGBl Nr 47/2025.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 25 Abs 1 lit a:** „Zur Ausübung des Fischfanges ist berechtigt, wer Inhaber einer gültigen Jahresfischerkarte
  (§ 26) oder einer gültigen Fischergastkarte (§ 30) ist und …“
* **§ 25 Abs 2:** „Personen, die das 7. Lebensjahr vollendet, aber das 10. Lebensjahr noch nicht vollendet haben,
  dürfen den Fischfang ohne Jahresfischerkarte (Fischergastkarte) unter der Aufsicht einer voll handlungsfähigen
  Person, die Inhaber einer gültigen Jahresfischerkarte oder Fischergastkarte und eines Fischereierlaubnisscheines
  ist, ausüben, wenn sie einen Fischereierlaubnisschein haben.“
* **§ 25 Abs 2a:** „Personen, die das 10. Lebensjahr vollendet, aber das 14. Lebensjahr noch nicht vollendet haben,
  dürfen den Fischfang nur mit einer gültigen Jahresfischerkarte (Fischergastkarte) und einem Fischereierlaubnisschein
  sowie unter der Aufsicht einer voll handlungsfähigen Person ausüben.“ Für die Aufsichtsperson verlangt Abs 2a
  keine Karte; das verlangt nur Abs 2 (7 bis unter 10).
* **§ 27 lit a:** „Die Ausstellung einer Jahresfischerkarte ist zu verweigern: Minderjährigen, die das 10. Lebensjahr
  noch nicht vollendet haben;“
* **§ 27 lit b:** „Minderjährigen vom vollendeten 10. Lebensjahr bis zum vollendeten 14. Lebensjahr, die die
  Ausstellung einer Jahresfischerkarte ohne Zustimmung ihres gesetzlichen Vertreters beantragen;“
* **§ 34 Abs 1:** „Die Landesregierung hat … mit Verordnung Schonzeiten und Mindestfangmaße (Brittelmaße)
  festzulegen.“ Die Schonzeiten selbst stehen nicht im Gesetz und sind hier nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH zu §§ 25, 27 K-FG gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, „Fischereiberechtigter“, „Schonzeit“). Die Rechtssätze VwGH 87/03/0014 und 85/03/0055 betreffen die Durchführungsverordnung zum Kärntner Fischereigesetz von 1931 (Vorgängerrecht), nicht das K-FG 2000.

## Befunde

* **Unter 10 keine Karte (`kartePruefung_unter_zehn`):** Ein Kind unter 10 Jahren bekommt nach § 27 lit a keine
  Jahresfischerkarte, auch mit Zustimmung der Eltern. Eine Fischergastkarte darf nach § 30 Abs 1 ebenfalls nur
  weitergegeben werden, wenn kein Verweigerungsgrund nach § 27 lit a oder lit b vorliegt (die Gastkarte ist nicht modelliert).
* **Zehn bis dreizehn nur mit Zustimmung (`kartePruefung_zehn_bis_13_ohne_zustimmung`, `kartePruefung_zehn_bis_13_mit_zustimmung`):**
  § 27 lit b verweigert nur den Antrag *ohne* Zustimmung; mit Zustimmung greift die Verweigerung nicht. Das Modell
  prüft nur die Altersgrenze und die Zustimmung; die übrigen Voraussetzungen der Ausstellung (§ 26) sind nicht geprüft.
* **Aufsichtsfischen (`aufsichtsFischenZulaessig`):** Ab 7 Jahren fischt ein Kind mit Aufsicht ohne eigene Karte
  (§ 25 Abs 2: die Aufsichtsperson muss voll handlungsfähig sein sowie Karte und Erlaubnisschein haben), ab 10 nur mit eigener
  Karte (§ 25 Abs 2a: die Aufsichtsperson muss nur voll handlungsfähig sein). Unter 7 und ab 14 bildet die Funktion keine
  dieser Ausnahmen ab und gibt `none` zurück (`aufsichtsFischenZulaessig_unter_sieben`). Dort gilt § 25 Abs 1 (gültige
  Jahresfischerkarte oder Fischergastkarte); unter 10 schließen § 27 lit a und § 30 Abs 1 beide Karten aus. Die Begleitung
  von Personen mit Behinderung ohne Karte (§ 25 Abs 2b) ist nicht modelliert; für sie kann `some false` zu streng sein.

**Lesart:** § 25 Abs 2 und 2a und § 27 lit a nennen die Altersgrenzen eindeutig („vollendet“, „noch nicht vollendet“).
Offen ist nur die Obergrenze von § 27 lit b („bis zum vollendeten 14. Lebensjahr“): Das Modell liest sie wie § 25 Abs 2a als
`alter < 14` und verweigert ab 14 nach lit b nicht mehr (`kartePruefung_ab_vierzehn`; Beispiel: 13 ohne Zustimmung
verweigert, 14 ohne Zustimmung nicht). Der Wortlaut lässt offen, ob der Tag der Vollendung (der 14. Geburtstag) noch erfasst
ist; dann wäre ein Antrag an diesem Tag ohne Zustimmung zu verweigern.

## Nicht modelliert

* § 25 Abs 2b (Fischen in Begleitung bei Behinderung ohne Karte), § 25 Abs 3 (Mitführen der Karte), § 26 Abs 3 bis 9
  (Verlässlichkeit, fachliche Eignung, Zuständigkeit, Abgabe), § 27 ab lit c, § 30 (Gastkarte) und Schonzeiten (§ 34).
-/

-- Modultabelle: K-FG §§ 25, 27 (Jahresfischerkarte, Aufsichtsfischen) | `kartePruefung`, `aufsichtsFischenZulaessig`

namespace AustrianLawLean.KtnFischG

/-- Ergebnis der Prüfung nach § 27 lit a und b: die Ausstellung ist nach diesen beiden litterae zu verweigern oder nicht. -/
inductive KarteAusstellung where
  /-- § 27 lit a oder lit b verweigert die Ausstellung. -/
  | verweigert
  /-- § 27 lit a und b verweigern nicht; lit c und d und die Voraussetzungen des § 26 sind nicht geprüft. -/
  | nichtVerweigert
  deriving DecidableEq, Repr

/-- § 27 lit a und b: unter 10 Jahren wird die Karte verweigert (lit a); von 10 bis unter 14 wird sie verweigert,
wenn ohne Zustimmung des gesetzlichen Vertreters beantragt (lit b; Obergrenze als `alter < 14` gelesen, Lesart, siehe
Dateikopf). Ab 14 verweigern lit a und b nicht (lit c und d sind nicht modelliert).
`alter` in vollendeten Jahren; `zustimmung` ist eine Tatsache (Pflichtfeld, keine Voreinstellung). -/
def kartePruefung (alter : Nat) (zustimmung : Bool) : KarteAusstellung :=
  if alter < 10 then .verweigert
  else if alter < 14 then (if zustimmung then .nichtVerweigert else .verweigert)
  else .nichtVerweigert

/-- § 27 lit a: unter 10 Jahren wird die Karte in jedem Fall verweigert. -/
theorem kartePruefung_unter_zehn (alter : Nat) (zustimmung : Bool) (h : alter < 10) :
    kartePruefung alter zustimmung = .verweigert := by
  simp [kartePruefung, h]

/-- § 27 lit b: von 10 bis unter 14 wird ohne Zustimmung verweigert. -/
theorem kartePruefung_zehn_bis_13_ohne_zustimmung (alter : Nat) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    kartePruefung alter false = .verweigert := by
  have h3 : ¬ alter < 10 := by omega
  simp [kartePruefung, h3, h2]

/-- § 27 lit b: von 10 bis unter 14 greift die Verweigerung mit Zustimmung nicht. -/
theorem kartePruefung_zehn_bis_13_mit_zustimmung (alter : Nat) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    kartePruefung alter true = .nichtVerweigert := by
  have h3 : ¬ alter < 10 := by omega
  simp [kartePruefung, h3, h2]

/-- § 27 lit a und b: ab 14 Jahren verweigern diese beiden litterae nie (lit c und d sind nicht modelliert). -/
theorem kartePruefung_ab_vierzehn (alter : Nat) (zustimmung : Bool) (h : 14 ≤ alter) :
    kartePruefung alter zustimmung = .nichtVerweigert := by
  have h3 : ¬ alter < 10 := by omega
  have h4 : ¬ alter < 14 := by omega
  simp [kartePruefung, h3, h4]

example : kartePruefung 9 true = .verweigert := by decide
example : kartePruefung 12 true = .nichtVerweigert := by decide
example : kartePruefung 12 false = .verweigert := by decide
example : kartePruefung 15 false = .nichtVerweigert := by decide
example : kartePruefung 13 false = .verweigert := by decide
example : kartePruefung 14 false = .nichtVerweigert := by decide

/-- Aufsichtsfischen nach § 25 Abs 2 (7 bis unter 10, ohne eigene Karte) und Abs 2a (10 bis unter 14, mit eigener Karte).
`erlaubnisschein`, `aufsichtsperson` (Karte und Erlaubnisschein, nur Abs 2), `aufsichtHandlungsfaehig` (voll
handlungsfähig, Abs 2 und Abs 2a) und `eigeneKarte` (Jahresfischerkarte oder Fischergastkarte) sind Tatsachen ohne
Voreinstellung. `none` heißt: keine der Ausnahmen nach Abs 2 und 2a betrifft dieses Alter; es gilt Abs 1, den die Funktion nicht
abbildet. § 25 Abs 2b (Personen mit Behinderung) ist nicht modelliert. -/
def aufsichtsFischenZulaessig (alter : Nat) (erlaubnisschein aufsichtsperson aufsichtHandlungsfaehig eigeneKarte : Bool) :
    Option Bool :=
  if alter < 7 then none
  else if alter < 10 then some (erlaubnisschein && aufsichtsperson && aufsichtHandlungsfaehig)
  else if alter < 14 then some (eigeneKarte && erlaubnisschein && aufsichtHandlungsfaehig)
  else none

/-- § 25 Abs 2 bis unter 10: ohne Karte, wenn das Kind einen Erlaubnisschein hat und die Aufsichtsperson voll handlungsfähig
ist sowie Karte und Erlaubnisschein hat. -/
theorem aufsichtsFischenZulaessig_sieben_bis_neun (alter : Nat) (e a h k : Bool) (h1 : 7 ≤ alter) (h2 : alter < 10) :
    aufsichtsFischenZulaessig alter e a h k = some (e && a && h) := by
  have h3 : ¬ alter < 7 := by omega
  simp [aufsichtsFischenZulaessig, h3, h2]

/-- § 25 Abs 2a von 10 bis unter 14: eigene Karte, Erlaubnisschein und voll handlungsfähige Aufsicht. -/
theorem aufsichtsFischenZulaessig_zehn_bis_13 (alter : Nat) (e a ha k : Bool) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    aufsichtsFischenZulaessig alter e a ha k = some (k && e && ha) := by
  have h3 : ¬ alter < 7 := by omega
  have h4 : ¬ alter < 10 := by omega
  simp [aufsichtsFischenZulaessig, h3, h4, h2]

/-- Unter 7 greift weder Abs 2 noch Abs 2a; die Funktion gibt `none` zurück (es gilt Abs 1). -/
theorem aufsichtsFischenZulaessig_unter_sieben (alter : Nat) (e a ha k : Bool) (h : alter < 7) :
    aufsichtsFischenZulaessig alter e a ha k = none := by
  simp [aufsichtsFischenZulaessig, h]

example : aufsichtsFischenZulaessig 8 true true true false = some true := by decide
example : aufsichtsFischenZulaessig 8 false true true false = some false := by decide
example : aufsichtsFischenZulaessig 8 true true false false = some false := by decide
example : aufsichtsFischenZulaessig 12 true true true false = some false := by decide
example : aufsichtsFischenZulaessig 12 true true true true = some true := by decide
example : aufsichtsFischenZulaessig 5 true true true true = none := by decide
example : aufsichtsFischenZulaessig 14 true true true true = none := by decide
example : aufsichtsFischenZulaessig 13 true true true true = some true := by decide

end AustrianLawLean.KtnFischG
