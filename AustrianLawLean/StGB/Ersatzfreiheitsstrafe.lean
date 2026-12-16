/-!
# Ersatzfreiheitsstrafe bei ungerader Zahl von Tagessätzen: abrunden oder aufrunden? (§ 19 Abs 1 und 3 StGB)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 18 (`NOR40123655`), § 19 (`NOR40105966`).

Zitate:
* **§ 19 Abs 1 StGB:** „Die Geldstrafe ist in Tagessätzen zu bemessen. Sie beträgt mindestens zwei Tagessätze.“
* **§ 19 Abs 3 StGB:** „Für den Fall der Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe festzusetzen. Ein Tag Ersatzfreiheitsstrafe entspricht dabei zwei Tagessätzen.“
* **§ 18 Abs 2 StGB:** „Die zeitliche Freiheitsstrafe beträgt mindestens einen Tag und höchstens zwanzig Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "StGB §19 Abs3" --gericht Justiz --text` (12 Treffer, alle gelesen) und `ris.py judikatur "StGB §19" --gericht Justiz` (82 Treffer, die ersten 50 mit Rechtssatz
durchgesehen); Volltextsuche mit den Suchworten ungerade, aufgerundet, halber Tag und aufzurunden (jeweils mit und ohne Norm): kein Treffer. **Zur Frage, wie bei einer ungeraden Zahl von Tagessätzen zu runden ist, fand sich
im RIS keine Entscheidung und kein Rechtssatz.** Die Rechtssätze zu Abs 3 sagen zur Form der Ersatzfreiheitsstrafe:
* **OGH RS0090380** (10 Os 80/78, bestätigt 15 Os 1/96, 18. 4. 1996): Die Ersatzfreiheitsstrafe „ist stets in Tagen - und nicht in Wochen oder Monaten - auszumessen“ (ebenso RS0090404 und RS0096843: Bemessung in Monaten ist nichtig).
  Das Modell rechnet deshalb in ganzen Tagen (`ersatzTage`).
* **OGH RS0090409** (13 Os 131/76, 20. 9. 1976): „Auch für die Ersatzfreiheitsstrafe gilt § 18 Abs 2 StGB.“ Die Mindestdauer ist also ein Tag; mit der Untergrenze von zwei Tagessätzen (Abs 1) erreichen beide Lesarten sie
  (`mindestens_ein_tag`).
* **OGH RS0088486** (9 Os 160/76 u. a., 19. 12. 1990, zu § 11 Z 1 JGG): Die Ersatzfreiheitsstrafe darf „zufolge der Umrechnungsschlüssel des § 19 Abs 3 StGB“ die Hälfte des Höchstmaßes der angedrohten Freiheitsstrafe nicht
  übersteigen. Das nennt das Verhältnis zwei zu eins einen „Umrechnungsschlüssel“, sagt aber nichts über eine ungerade Zahl.
* **OGH RS0090354** (11 Os 60/75, 10. 12. 1976): Die Gleichsetzung von zwei Tagessätzen mit einem Tag Ersatzfreiheitsstrafe sei, „um die Freiheit nicht unterzubewerten“, erfolgt (Hinweis auf EBRV 1971, 97; im Original nicht
  nachgelesen). Der Rechtssatz sagt, dass es bei dem dort behandelten Zeitraum auf die Zahl der Tagessätze und nicht auf die Dauer der Ersatzfreiheitsstrafe ankommt; zur Rundung sagt er nichts.

## Lesarten: wie wird bei ungerader Zahl gerundet?

Der Wortlaut nennt das Verhältnis (ein Tag entspricht zwei Tagessätzen), sagt aber nicht, was bei einer ungeraden Zahl uneinbringlicher Tagessätze zu geschehen hat; die Ersatzfreiheitsstrafe ist in ganzen Tagen
festzusetzen (RS0090380). Zwei Möglichkeiten (`Rundung`):
* **`ab`:** Es wird abgerundet (Zahl der Tagessätze geteilt durch zwei, ganzzahlig). Der überschüssige Tagessatz bleibt ohne Ersatzfreiheitsstrafe.
* **`auf`:** Es wird aufgerundet ((Zahl plus eins) geteilt durch zwei, ganzzahlig). Der letzte Tagessatz löst einen vollen Tag aus.
Beide sind Lesarten des Modells, keine Entscheidung. Eine dritte Möglichkeit, die Rundung dem Gericht bei der Festsetzung zu überlassen (die Ersatzfreiheitsstrafe ist im Urteil „festzusetzen“), führt für jeden Fall zu einer der
beiden Zahlen und ist hier nicht eigens geführt. Ob es im Schrifttum eine herrschende Meinung gibt, ist nicht geprüft.

Die Plattform Offenes Recht hat dieselbe Frage unabhängig als Mehrdeutigkeit gemeldet (https://offenesrecht.at/#/code/befund/5). Die Prüfung hier: Der Wortlaut lässt beide Lesarten zu, die Rechtsprechung im RIS entscheidet sie nicht,
und der Unterschied ist klein, aber nicht leer: Er tritt bei jeder ungeraden Zahl auf und beträgt dann genau einen Tag.

## Befunde

* **Mehrdeutigkeit (`lesarten_weichen_ab_gdw`, `lesarten_weichen_ab_bei_drei`):** Die Lesarten gehen genau dann verschieden aus, wenn die Zahl der Tagessätze ungerade ist. Bei drei Tagessätzen ergibt `ab` einen Tag, `auf` zwei
  Tage Ersatzfreiheitsstrafe; bei geraden Zahlen (auch bei der Mindestzahl zwei) stimmen beide überein (`gerade_gleich`).
* **Höchstens ein Tag Unterschied (`unterschied_hoechstens_ein_tag`):** `auf` ist nie kürzer und nie mehr als einen Tag länger als `ab` (`ab_le_auf`).
* **Beide Lesarten erreichen die Mindestdauer (`mindestens_ein_tag`):** Ab zwei Tagessätzen (Abs 1) ist die Ersatzfreiheitsstrafe in jeder Lesart mindestens ein Tag (§ 18 Abs 2, RS0090409). Bei einem einzigen Tagessatz, den
  das Gesetz ausschließt, ergäbe `ab` null Tage (`ein_tagessatz_ab_null`); die Untergrenze von zwei Tagessätzen ist es, die das verhindert.
* **Keine Lesart ist streng monoton (`ab_gleich_bei_nachbar`, `auf_gleich_bei_nachbar`):** Bei `ab` haben 2k und 2k+1 Tagessätze dieselbe Ersatzfreiheitsstrafe, bei `auf` haben 2k-1 und 2k dieselbe. Je Lesart wird also
  ein Tagessatz „gratis“: ein uneinbringlicher Tagessatz mehr ändert die Ersatzfreiheitsstrafe nicht. Beide sind nicht fallend (`ab_mono`, `auf_mono`).

**Annahmen:** Das Modell rechnet die Ersatzfreiheitsstrafe für die ganze uneinbringliche Geldstrafe; Teilzahlung, gemeinnützige Leistungen (§ 3a StVG) und die Höhe der Tagessätze sind nicht modelliert. Die Zahl der Tagessätze
ist ein Parameter (sie steht im Urteil); die Obergrenze je Delikt (die Strafdrohung der jeweiligen Strafnorm) ist nicht modelliert.

## Nicht modelliert

* Teilzahlung und gemeinnützige Leistungen (§ 3 und § 3a StVG; vier Stunden gemeinnützige Leistung entsprechen einem Tag), Verwaltungsstrafrecht (§ 16 VStG kennt kein Tagessatzsystem), Jugendstrafrecht (§ 11 Z 1 JGG, RS0088486).
* Die Tagessatzhöhe (mindestens 4, höchstens 5 000 Euro, Abs 2) und die Bemessung nach den persönlichen Verhältnissen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 Abs 1 und 3, § 18 Abs 2 StGB, OGH RS0090380 | `lesarten_weichen_ab_gdw`, `unterschied_hoechstens_ein_tag`, `mindestens_ein_tag`, `ab_mono`, `auf_mono`

namespace AustrianLawLean.StGB.Ersatzfreiheitsstrafe

/-! ## Die zwei Lesarten -/

/-- Die Lesarten zu § 19 Abs 3 StGB bei ungerader Zahl von Tagessätzen (siehe Dateikopf). -/
inductive Rundung where
  /-- Abrunden: der überschüssige Tagessatz bleibt ohne Ersatzfreiheitsstrafe. -/
  | ab
  /-- Aufrunden: der letzte Tagessatz löst einen vollen Tag aus. -/
  | auf
  deriving DecidableEq, Repr

/-- § 19 Abs 3 Satz 2 StGB: Die Ersatzfreiheitsstrafe in ganzen Tagen für `n` uneinbringliche Tagessätze, je nach Lesart der Rundung. Ein Tag entspricht zwei Tagessätzen. -/
def ersatzTage (r : Rundung) (n : Nat) : Nat :=
  match r with
  | .ab => n / 2
  | .auf => (n + 1) / 2

/-- § 19 Abs 1 Satz 2 StGB: Die Geldstrafe beträgt mindestens zwei Tagessätze (die Obergrenze je Delikt ist ein Parameter des Falles). -/
def geldstrafeZulaessig (n : Nat) : Bool := decide (2 ≤ n)

/-- § 19 Abs 3 StGB: Die festzusetzende Ersatzfreiheitsstrafe in Tagen; `none`, wenn die Zahl der Tagessätze keine zulässige Geldstrafe ist (Abs 1). -/
def ersatzfreiheitsstrafe (r : Rundung) (n : Nat) : Option Nat :=
  if geldstrafeZulaessig n then some (ersatzTage r n) else none

/-- *Ausgewiesen:* Die Lesart `ab` ist die ganzzahlige Division durch zwei (Entfaltung der Definition). -/
theorem ab_ist_halbe (n : Nat) : ersatzTage .ab n = n / 2 := rfl

/-- *Ausgewiesen:* Die Lesart `auf` ist die aufgerundete Hälfte (Entfaltung der Definition). -/
theorem auf_ist_aufgerundet (n : Nat) : ersatzTage .auf n = (n + 1) / 2 := rfl

/-! ## Wann die Lesarten abweichen -/

/-- **Befund (gerade Zahl):** Bei gerader Zahl von Tagessätzen stimmen beide Lesarten überein: Zwei Tagessätze je Tag gehen genau auf. -/
theorem gerade_gleich (n : Nat) (h : n % 2 = 0) : ersatzTage .ab n = ersatzTage .auf n := by
  simp only [ersatzTage]
  omega

/-- **Befund (ungerade Zahl):** Bei ungerader Zahl ist `auf` genau einen Tag länger als `ab`. -/
theorem ungerade_ein_tag_mehr (n : Nat) (h : n % 2 = 1) : ersatzTage .auf n = ersatzTage .ab n + 1 := by
  simp only [ersatzTage]
  omega

/-- **Befund (Mehrdeutigkeit):** Die Lesarten gehen genau dann verschieden aus, wenn die Zahl der Tagessätze ungerade ist. -/
theorem lesarten_weichen_ab_gdw (n : Nat) : ersatzTage .ab n ≠ ersatzTage .auf n ↔ n % 2 = 1 := by
  simp only [ersatzTage]
  omega

/-- **Befund (Beispiel, drei Tagessätze):** `ab` ergibt einen Tag, `auf` zwei Tage; bei der Mindestzahl zwei Tagessätze und bei vier ergeben beide dasselbe. -/
theorem lesarten_weichen_ab_bei_drei :
    ersatzTage .ab 3 = 1 ∧ ersatzTage .auf 3 = 2 ∧
    ersatzTage .ab 2 = ersatzTage .auf 2 ∧ ersatzTage .ab 4 = ersatzTage .auf 4 := by
  decide

/-- **Befund (höchstens ein Tag):** `auf` ist nie kürzer als `ab` und nie mehr als einen Tag länger. -/
theorem unterschied_hoechstens_ein_tag (n : Nat) :
    ersatzTage .ab n ≤ ersatzTage .auf n ∧ ersatzTage .auf n ≤ ersatzTage .ab n + 1 := by
  simp only [ersatzTage]
  omega

/-- Folgerung: `ab` ist nie länger als `auf`. -/
theorem ab_le_auf (n : Nat) : ersatzTage .ab n ≤ ersatzTage .auf n := (unterschied_hoechstens_ein_tag n).1

/-! ## Mindestdauer und Monotonie -/

/-- **Befund (Mindestdauer, § 18 Abs 2 mit RS0090409):** Eine zulässige Geldstrafe (mindestens zwei Tagessätze) hat in jeder Lesart mindestens einen Tag Ersatzfreiheitsstrafe. -/
theorem mindestens_ein_tag (r : Rundung) (n : Nat) (h : geldstrafeZulaessig n = true) : 1 ≤ ersatzTage r n := by
  have h' : 2 ≤ n := of_decide_eq_true h
  cases r <;> simp only [ersatzTage] <;> omega

/-- **Befund (ein Tagessatz):** Bei einem einzigen Tagessatz, den § 19 Abs 1 ausschließt, ergäbe `ab` null Tage und `auf` einen Tag; die Geldstrafe ist dann unzulässig (`ersatzfreiheitsstrafe` ist `none`). -/
theorem ein_tagessatz_ab_null :
    ersatzTage .ab 1 = 0 ∧ ersatzTage .auf 1 = 1 ∧ ersatzfreiheitsstrafe .ab 1 = none ∧ ersatzfreiheitsstrafe .auf 1 = none := by
  decide

/-- Beide Lesarten sind nicht fallend: Mehr uneinbringliche Tagessätze ergeben nie eine kürzere Ersatzfreiheitsstrafe (`ab`). -/
theorem ab_mono (n m : Nat) (h : n ≤ m) : ersatzTage .ab n ≤ ersatzTage .ab m := by
  simp only [ersatzTage]
  omega

/-- Beide Lesarten sind nicht fallend (`auf`). -/
theorem auf_mono (n m : Nat) (h : n ≤ m) : ersatzTage .auf n ≤ ersatzTage .auf m := by
  simp only [ersatzTage]
  omega

/-- **Befund (nicht streng monoton, `ab`):** 2k und 2k+1 Tagessätze haben dieselbe Ersatzfreiheitsstrafe: ein uneinbringlicher Tagessatz mehr kostet nichts. -/
theorem ab_gleich_bei_nachbar (k : Nat) : ersatzTage .ab (2 * k) = ersatzTage .ab (2 * k + 1) := by
  simp only [ersatzTage]
  omega

/-- **Befund (nicht streng monoton, `auf`):** 2k-1 und 2k Tagessätze (k ≥ 1) haben dieselbe Ersatzfreiheitsstrafe. -/
theorem auf_gleich_bei_nachbar (k : Nat) (hk : 1 ≤ k) : ersatzTage .auf (2 * k - 1) = ersatzTage .auf (2 * k) := by
  simp only [ersatzTage]
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Zwei Tagessätze: ein Tag in beiden Lesarten; drei Tagessätze: ein oder zwei Tage; ein Tagessatz: unzulässig. -/
theorem beispiele :
    ersatzfreiheitsstrafe .ab 2 = some 1 ∧ ersatzfreiheitsstrafe .auf 2 = some 1 ∧
    ersatzfreiheitsstrafe .ab 3 = some 1 ∧ ersatzfreiheitsstrafe .auf 3 = some 2 ∧
    ersatzfreiheitsstrafe .ab 30 = some 15 ∧ ersatzfreiheitsstrafe .auf 31 = some 16 ∧
    ersatzfreiheitsstrafe .ab 0 = none := by
  decide

end AustrianLawLean.StGB.Ersatzfreiheitsstrafe
