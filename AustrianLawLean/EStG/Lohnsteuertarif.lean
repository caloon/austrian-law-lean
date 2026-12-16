import AustrianLawLean.EStG.Tarif

/-!
# Der Lohnsteuertarif: Hochrechnung auf das Jahr und Rückrechnung auf den Lohnzahlungszeitraum (§ 66 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 66 (`NOR40263369`).

Die Lohnsteuer für laufenden Arbeitslohn ergibt sich, indem der Einkommensteuertarif (§ 33, Modul `Tarif`) auf das auf das Jahr hochgerechnete
Einkommen angewendet, die Absetzbeträge abgezogen und das Ergebnis durch den Hochrechnungsfaktor geteilt wird. Die Abzüge vor dem Tarif
stehen in `LohnsteuerAbzugsposten` (§ 62), die festen Sätze für sonstige Bezüge in `Sonderzahlungen` (§ 67). Die Höhe der Absetzbeträge nach § 33 Abs 3a bis 6 ist
Eingabe (Modul `Absetzbetraege`, Paket 1 und 2 für § 33 nur genannt).

Zitate:
* **§ 66 EStG 1988:**
  * § 66 Abs 1 Satz 1: „Die Lohnsteuer wird durch die Anwendung des Einkommensteuertarifes (§ 33) auf das hochgerechnete Jahreseinkommen (Abs. 2) ermittelt.“
  * § 66 Abs 1 Satz 2: „Der sich dabei ergebende Betrag ist nach Abzug der Absetzbeträge gemäß § 33 Abs. 3a Z 1 bis Z 3, Abs. 4 Z 1 und Z 2, Abs. 5 Z 1, Z 2 und Z 4 und Abs. 6 durch den Hochrechnungsfaktor (Abs. 3) zu dividieren und auf volle Cent zu runden.“
  * § 66 Abs 2 Satz 1: „Das hochgerechnete Jahreseinkommen ergibt sich aus der Multiplikation des zum laufenden Tarif zu versteuernden Arbeitslohnes abzüglich jener Werbungskosten, die sich auf den Lohnzahlungszeitraum beziehen, mit dem Hochrechnungsfaktor.“
  * § 66 Abs 2 Satz 2: „Vom sich ergebenden Betrag sind die auf das gesamte Jahr bezogenen Beträge abzuziehen.“
  * § 66 Abs 3 Satz 1: „Der Hochrechnungsfaktor ist der Kehrwert des Anteils des Lohnzahlungszeitraumes (§ 77) am Kalenderjahr, wobei das Jahr zu 360 Tagen bzw. zwölf Monaten zu rechnen ist.“
  * § 66 Abs 3 Satz 2: „Ist der Lohnzahlungszeitraum kürzer als ein Kalendermonat, sind arbeitsfreie Tage miteinzubeziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: „EStG 1988 §66“: 0 Treffer (heißt nur: unter dieser Zitierung ist im RIS Justiz nichts
verzeichnet). VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gefunden).

## Befunde

* **Monat gleich zwölf, Tag gleich 360 (`monat_faktor_zwoelf`, `tage_faktor_360`):** Das Jahr zählt 360 Tage oder zwölf Monate; ein
  Lohnzahlungszeitraum von einem Monat hat den Faktor 12, einer von einem Tag den Faktor 360, einer von einer Woche (sieben Tage) 360/7.
* **Ein Jahreszeitraum rechnet nicht um (`ein_jahr_faktor_eins`):** Bei zwölf Monaten (360 Tage) ist der Hochrechnungsfaktor eins; die Lohnsteuer des
  Zeitraums ist dann die Jahressteuer abzüglich der Absetzbeträge.
* **Rundung auf Cent (`runde_halb_auf`):** Das Gesetz sagt „auf volle Cent zu runden“ und nennt keine Rundungsart; das Modell rundet kaufmännisch (halbe Cent auf), siehe Annahmen.
* **Absetzbeträge können die Steuer übersteigen:** Das Modell liefert dann einen negativen Betrag (`Int`), weil § 66 keine Untergrenze nennt
  (`lohnsteuer_ohne_absetzbetrag_nicht_negativ`: ohne Absetzbeträge nie negativ).
* **Mehr Lohn, nie weniger Lohnsteuer (`lohnsteuer_monoton`):** bei gleichem Zeitraum, gleichen Abzügen und Absetzbeträgen.

**Annahmen:** Rundung „auf volle Cent“ als kaufmännische Rundung (Lesart; der Text nennt keine Rundungsart). Beträge in Cent; die Steuer des Tarifs exakt in Hundertstel Cent (`Tarif.steuerGenau`), erst die Lohnsteuer des Zeitraums wird auf Cent gerundet.
Das hochgerechnete Jahreseinkommen wird auf ganze Cent abgerundet (der Text sagt dazu nichts). Übersteigen die Abzüge das hochgerechnete Einkommen, schneidet das
Modell bei null ab. Der Lohnzahlungszeitraum ist in ganzen Monaten oder Kalendertagen (einschließlich arbeitsfreier Tage) gegeben. Welche Beträge „auf das gesamte Jahr bezogen“ sind
(Abs 2 Satz 2), ist Eingabe (`jahresbetraegeCent`).

## Nicht modelliert

* Die Berechnung der Absetzbeträge selbst (§ 33 Abs 3a bis 6), der Lohnsteuer-Zuschläge und der Ausgleich bei Zahlung für mehrere Zeiträume.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 66 EStG 1988 (Lohnsteuertarif) | `lohnsteuer_monoton`, `jahreseinkommen_monoton`, `lohnsteuer_ohne_absetzbetrag_nicht_negativ`

namespace AustrianLawLean.EStG.Lohnsteuertarif

/-! ## Lohnzahlungszeitraum und Hochrechnungsfaktor (Abs 3) -/

/-- Der Lohnzahlungszeitraum (§ 77), in ganzen Monaten oder in Kalendertagen. -/
inductive Lohnzahlungszeitraum where
  /-- So viele Kalendermonate. -/
  | monate (n : Nat)
  /-- So viele Kalendertage; arbeitsfreie Tage sind einzubeziehen. -/
  | tage (n : Nat)
  deriving DecidableEq, Repr

/-- Die Tage des Zeitraums im Jahr zu 360 Tagen: ein Monat zählt 30 Tage, Kalendertage zählen einzeln. -/
def tageImJahr360 (z : Lohnzahlungszeitraum) : Nat :=
  match z with
  | .monate n => 30 * n
  | .tage n => n

/-- Der Hochrechnungsfaktor als Bruch: der Kehrwert des Anteils des Zeitraums am Jahr, also 360 geteilt durch die Tage des Zeitraums. Ein
    Zeitraum von null Tagen hat keinen Faktor (`none`).
    @key p66/abs3/satz1
    @key p66/abs3/satz2 -/
def hochrechnungsfaktor (z : Lohnzahlungszeitraum) : Option (Nat × Nat) :=
  if tageImJahr360 z = 0 then none else some (360, tageImJahr360 z)

/-- Ein Monat hat den Faktor 360/30, das ist 12 (zwölf Monate je Jahr). -/
theorem monat_faktor_zwoelf : hochrechnungsfaktor (.monate 1) = some (360, 30) ∧ 360 / 30 = 12 := by
  decide

/-- Ein Tag hat den Faktor 360; eine Woche (sieben Kalendertage, arbeitsfreie Tage eingeschlossen) 360/7; ein halber Monat (15 Tage) den Faktor 24. -/
theorem tage_faktor_360 :
    hochrechnungsfaktor (.tage 1) = some (360, 1) ∧ hochrechnungsfaktor (.tage 7) = some (360, 7) ∧
    hochrechnungsfaktor (.tage 15) = some (360, 15) ∧ 360 / 15 = 24 ∧ hochrechnungsfaktor (.tage 0) = none := by
  decide

/-- Zwölf Monate sind das ganze Jahr zu 360 Tagen: der Faktor ist eins. -/
theorem ein_jahr_faktor_eins : tageImJahr360 (.monate 12) = 360 ∧ hochrechnungsfaktor (.monate 12) = some (360, 360) := by
  decide

/-! ## Hochgerechnetes Jahreseinkommen (Abs 2) -/

/-- § 66 Abs 2: Das hochgerechnete Jahreseinkommen in Cent: Der Arbeitslohn des Zeitraums (zum laufenden Tarif zu versteuern) abzüglich der
    Werbungskosten, die sich auf den Zeitraum beziehen, mal Hochrechnungsfaktor, davon die auf das gesamte Jahr bezogenen Beträge abgezogen.
    Ohne Faktor (Zeitraum null) kein Wert.
    @key p66/abs2/satz1
    @key p66/abs2/satz2 -/
def jahreseinkommenCent (z : Lohnzahlungszeitraum) (arbeitslohnCent werbungskostenZeitraumCent jahresbetraegeCent : Nat) : Option Nat :=
  match hochrechnungsfaktor z with
  | none => none
  | some (zaehler, nenner) => some ((arbeitslohnCent - werbungskostenZeitraumCent) * zaehler / nenner - jahresbetraegeCent)

/-- Beispiel: 2 000 Euro im Monat ergeben hochgerechnet 24 000 Euro im Jahr; mit 1 000 Euro Jahresbeträgen 23 000 Euro; mit 200 Euro
    Werbungskosten des Monats 21 600 Euro. -/
theorem jahreseinkommen_beispiele :
    jahreseinkommenCent (.monate 1) 200000 0 0 = some 2400000 ∧ jahreseinkommenCent (.monate 1) 200000 0 100000 = some 2300000 ∧
    jahreseinkommenCent (.monate 1) 200000 20000 0 = some 2160000 ∧ jahreseinkommenCent (.tage 1) 10000 0 0 = some 3600000 ∧
    jahreseinkommenCent (.tage 0) 10000 0 0 = none := by
  decide

/-! ## Die Lohnsteuer des Zeitraums (Abs 1) -/

/-- Kaufmännische Rundung des Bruchs `n / d` (mit `d > 0`) auf ganze Zahlen: Halbe werden aufgerundet (zur größeren Zahl). -/
def rundeKaufmaennisch (n : Int) (d : Nat) : Int := (2 * n + (d : Int)) / (2 * (d : Int))

/-- Rundung halb auf: 1,5 wird 2, 0,5 wird 1, −0,5 wird 0 (halbe Cent gehen zur größeren Zahl), 1,25 wird 1, 1,75 wird 2. -/
theorem runde_halb_auf :
    rundeKaufmaennisch 3 2 = 2 ∧ rundeKaufmaennisch 1 2 = 1 ∧ rundeKaufmaennisch (-1) 2 = 0 ∧
    rundeKaufmaennisch 5 4 = 1 ∧ rundeKaufmaennisch 7 4 = 2 ∧ rundeKaufmaennisch 0 7 = 0 := by
  decide

/-- § 66 Abs 1: Die Lohnsteuer des Zeitraums in Cent. Der Einkommensteuertarif `t` wird auf das hochgerechnete Jahreseinkommen angewendet
    (Abs 1 Satz 1); der Betrag wird nach Abzug der Absetzbeträge (`absetzbetraegeCent`, in Cent, jährlich) durch den Hochrechnungsfaktor
    dividiert und auf volle Cent gerundet (Satz 2). Die Tarifsteuer liegt in Hundertstel Cent vor (`Tarif.steuerGenau`), die Absetzbeträge
    werden entsprechend mit 100 vervielfacht. Absetzbeträge nach § 33 Abs 3a Z 1 bis 3, Abs 4 Z 1 und 2, Abs 5 Z 1, 2 und 4 und Abs 6.
    @key p66/abs1/satz1
    @key p66/abs1/satz2 -/
def lohnsteuerCent (t : Tarif.Tarif) (z : Lohnzahlungszeitraum)
    (arbeitslohnCent werbungskostenZeitraumCent jahresbetraegeCent absetzbetraegeCent : Nat) : Option Int :=
  match jahreseinkommenCent z arbeitslohnCent werbungskostenZeitraumCent jahresbetraegeCent with
  | none => none
  | some j =>
    let steuerHundertstel : Int := (Tarif.steuerGenau t j : Int) - 100 * (absetzbetraegeCent : Int)
    some (rundeKaufmaennisch (steuerHundertstel * (tageImJahr360 z : Int)) 36000)

/-- Beispiel: 2 000 Euro im Monat 2026, ohne Abzüge und Absetzbeträge: Jahressteuer 2 293 Euro, monatlich 191,0833 Euro, gerundet 191,08 Euro. -/
theorem lohnsteuer_beispiel_monat :
    lohnsteuerCent Tarif.tarif2026 (.monate 1) 200000 0 0 0 = some 19108 := by
  decide

/-- Mit Absetzbeträgen von 400 Euro im Jahr: (2 293 − 400) / 12 = 157,75 Euro. -/
theorem lohnsteuer_beispiel_absetzbetrag :
    lohnsteuerCent Tarif.tarif2026 (.monate 1) 200000 0 0 40000 = some 15775 := by
  decide

/-- Unter der Steuergrenze (13 539 Euro Jahreseinkommen 2026) fällt keine Tarifsteuer an; die Absetzbeträge machen den Betrag dann negativ,
    weil § 66 keine Untergrenze nennt: 1 000 Euro im Monat, 100 Euro Absetzbetrag jährlich: −100/12 = −8,33 Euro. -/
theorem lohnsteuer_unter_grenze :
    lohnsteuerCent Tarif.tarif2026 (.monate 1) 100000 0 0 0 = some 0 ∧
    lohnsteuerCent Tarif.tarif2026 (.monate 1) 100000 0 0 10000 = some (-833) := by
  decide

/-- Jahreszeitraum (zwölf Monate): Faktor eins, die Lohnsteuer ist die Jahressteuer (hier 2 293 Euro für 24 000 Euro) abzüglich der Absetzbeträge. -/
theorem lohnsteuer_beispiel_jahr :
    lohnsteuerCent Tarif.tarif2026 (.monate 12) 2400000 0 0 0 = some 229300 := by
  decide

/-- Eine Woche (sieben Tage) mit 500 Euro: Jahreseinkommen 25 714,28 Euro (500 · 360 / 7 abgerundet) und Rückrechnung mal 7/360. -/
theorem lohnsteuer_beispiel_woche :
    jahreseinkommenCent (.tage 7) 50000 0 0 = some 2571428 ∧
    lohnsteuerCent Tarif.tarif2026 (.tage 7) 50000 0 0 0 = some 5459 := by
  decide

/-- Ein Zeitraum von null Tagen hat keine Lohnsteuer (nicht null Euro, sondern kein Wert). -/
theorem lohnsteuer_ohne_zeitraum : lohnsteuerCent Tarif.tarif2026 (.tage 0) 100000 0 0 0 = none := by
  decide

/-- Ohne Absetzbeträge ist die Lohnsteuer nie negativ. -/
theorem lohnsteuer_ohne_absetzbetrag_nicht_negativ (t : Tarif.Tarif) (z : Lohnzahlungszeitraum) (a w j : Nat) :
    ∀ x, lohnsteuerCent t z a w j 0 = some x → 0 ≤ x := by
  intro x h
  unfold lohnsteuerCent at h
  cases hj : jahreseinkommenCent z a w j with
  | none => rw [hj] at h; simp at h
  | some e =>
    rw [hj] at h
    simp only [Option.some.injEq] at h
    rw [← h]
    unfold rundeKaufmaennisch
    have h1 : (0 : Int) ≤ ((Tarif.steuerGenau t e : Nat) : Int) - 100 * ((0 : Nat) : Int) := by omega
    have h2 : (0 : Int) ≤ (tageImJahr360 z : Int) := by omega
    have h3 := Int.mul_nonneg h1 h2
    omega

/-- Das hochgerechnete Jahreseinkommen wächst mit dem Arbeitslohn. -/
theorem jahreseinkommen_monoton (z : Lohnzahlungszeitraum) (w j : Nat) {a b : Nat} (h : a ≤ b) {x y : Nat}
    (hx : jahreseinkommenCent z a w j = some x) (hy : jahreseinkommenCent z b w j = some y) : x ≤ y := by
  unfold jahreseinkommenCent at hx hy
  cases hf : hochrechnungsfaktor z with
  | none => rw [hf] at hx; simp at hx
  | some p =>
    rw [hf] at hx hy
    simp only [Option.some.injEq] at hx hy
    rw [← hx, ← hy]
    have h1 : a - w ≤ b - w := Nat.sub_le_sub_right h w
    have h2 : (a - w) * p.1 ≤ (b - w) * p.1 := Nat.mul_le_mul_right p.1 h1
    have h3 : (a - w) * p.1 / p.2 ≤ (b - w) * p.1 / p.2 := Nat.div_le_div_right h2
    omega

/-- **Mehr Lohn, nie weniger Lohnsteuer:** Bei gleichem Zeitraum, gleichen Abzügen und Absetzbeträgen ist die Lohnsteuer des höheren Arbeitslohns nicht
    niedriger. -/
theorem lohnsteuer_monoton (t : Tarif.Tarif) (z : Lohnzahlungszeitraum) (w j ab : Nat) {a b : Nat} (h : a ≤ b) {x y : Int}
    (hx : lohnsteuerCent t z a w j ab = some x) (hy : lohnsteuerCent t z b w j ab = some y) : x ≤ y := by
  unfold lohnsteuerCent at hx hy
  cases ha : jahreseinkommenCent z a w j with
  | none => rw [ha] at hx; simp at hx
  | some e1 =>
    cases hb : jahreseinkommenCent z b w j with
    | none => rw [hb] at hy; simp at hy
    | some e2 =>
      rw [ha] at hx
      rw [hb] at hy
      simp only [Option.some.injEq] at hx hy
      have he : e1 ≤ e2 := jahreseinkommen_monoton z w j h ha hb
      have hs : Tarif.steuerGenau t e1 ≤ Tarif.steuerGenau t e2 := Tarif.monoton t he
      have hs' : ((Tarif.steuerGenau t e1 : Nat) : Int) - 100 * (ab : Int) ≤ ((Tarif.steuerGenau t e2 : Nat) : Int) - 100 * (ab : Int) := by
        omega
      have hm := Int.mul_le_mul_of_nonneg_right hs' (Int.natCast_nonneg (tageImJahr360 z))
      rw [← hx, ← hy]
      unfold rundeKaufmaennisch
      omega

end AustrianLawLean.EStG.Lohnsteuertarif
