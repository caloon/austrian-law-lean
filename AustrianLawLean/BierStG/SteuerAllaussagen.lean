import AustrianLawLean.BierStG.Steuer

/-!
# Biersteuer: Allaussagen zu Staffel, Erstattung, Rundung und verbundenen Brauereien (§ 3 BierStG 2022)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Biersteuergesetz 2022 (BierStG 2022) § 3 (`NOR40240562`).
Dieses Modul ändert keine Definition aus `BierStG.Steuer`; es beweist dazu Aussagen für alle Eingaben, wo dort nur
Einzelwerte mit `decide` geprüft sind (Staffelgrenzen, Erstattung, Rundung, Abs 6).

Zitate (wörtlich, RIS, `NOR40240562`; die übrigen Zitate stehen im Kopf von `BierStG.Steuer`):
* **§ 3 Abs 3 Satz 1:** „Abweichend von Abs. 1 ermäßigt sich der Steuersatz für Bier, das in kleinen unabhängigen Brauereien
  (Abs. 5) unter Steueraussetzung gebraut wurde, ausgenommen Lizenzbier, 1. bei einer Gesamtjahreserzeugung von weniger als 12 500 hl auf
  60 vH, 2. bei einer Gesamtjahreserzeugung von weniger als 25 000 hl auf 70 vH, 3. bei einer Gesamtjahreserzeugung von weniger als
  37 500 hl auf 80 vH, 4. bei einer Gesamtjahreserzeugung von höchstens 50 000 hl auf 90 vH des im Abs. 1 angeführten Steuersatzes.“
* **§ 3 Abs 3 Satz 2:** „Diese Ermäßigungen können nur im Wege einer Erstattung der entrichteten Biersteuer gewährt werden (Abs. 7).“
* **§ 3 Abs 7 Satz 1:** „Auf Antrag desjenigen, der die Steuer nach Abs. 1 nachweislich im Steuergebiet entrichtet hat, wird für
  Bier, das dem nach Abs. 3 ermäßigten Steuersatz unterliegt, die Steuerdifferenz erstattet.“
* **§ 3 Abs 2 Satz 2:** „Bruchteile eines Grades (Nachkommastellen) bleiben außer Betracht.“
* **§ 3 Abs 6:** „Kleine, voneinander abhängige Brauereien, deren Gesamtjahreserzeugungen zusammen 50 000 hl nicht überschreiten,
  gelten für die Anwendung des ermäßigten Steuersatzes als eine Brauerei.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Die Abfrage `ris.py judikatur "BierStG §3"` (VwGH) steht im Kopf von `BierStG.Steuer`; keine der dort genannten
Entscheidungen betrifft die Beträge, die Staffel oder die Rundung, auf die sich dieses Modul bezieht.

## Befunde

* **Die Staffel ist durch ihre Grenzen vollständig bestimmt (`staffel_gdw`):** Der Prozentsatz ist genau dann 60, wenn die Gesamtjahreserzeugung unter
  1 250 000 l liegt, 70 zwischen 1 250 000 l (eingeschlossen) und 2 500 000 l, 80 ab 2 500 000 l bis unter 3 750 000 l, 90 von 3 750 000 l bis einschließlich
  5 000 000 l und darüber 100. Das ist eine Folge der Definition (**ausgewiesen**), aber für jede Menge, nicht nur an den Grenzen.
* **Bei gleichem Grad und ganzer Erzeugung zur Staffel: mehr Erzeugung heißt nie weniger Steuer (`gesamtsteuer_streng_monoton`):** Stellt eine kleine Brauerei ihre ganze Gesamtjahreserzeugung zum Satz der
  Staffel, so zahlt sie bei größerer Erzeugung (gleicher Grad, Grad ab 1) immer mehr als bei kleinerer, auch an den Sprungstellen. In dieser Rechnung (ohne Lizenzbier, ohne steuerfreie oder nur weggebrachte Mengen, alles unter Steueraussetzung gebraut) zahlt eine Brauerei durch mehr Bier also nie weniger Steuer; die
  Gesamtsteuer **springt aber an jeder Staffelgrenze**: bei 12 500 hl (1 250 000 l) steigt sie für einen Liter mehr um rund 30 000 Euro (12 Grad Plato: 179 999,856 Euro bei 1 249 999 l, 210 000 Euro bei 1 250 000 l;
  `gesamtsteuer_sprung_beispiel`). Eine Klippe in dem Sinn, dass mehr Erzeugung weniger Steuer kostet, gibt es nicht; ein Sprung nach oben schon. Zu den Voraussetzungen des Abs 5 (Lizenzhälfte, 50 000 hl) sagt der Satz nichts.
  Die **Erstattung** dagegen fällt an der ersten Sprungstelle (`erstattung_faellt_an_sprungstelle`, bewiesen nur dort, bei 12 Grad): 1 249 999 l bekommen mehr zurück als 1 250 000 l; die weiteren Sprungstellen sind nicht eigens bewiesen.
* **Erstattung in geschlossener Form (`erstattung_formel`, **ausgewiesen**):** Die Erstattung ist für jede Brauerei, jede Menge und jeden Grad genau `liter · grad · 2 · (100 − Satz)`
  in Hundertstel Cent; sie ist höchstens 40 vH der vollen Steuer (`erstattung_hoechstens_40_vh`).
* **Wann es im Modell eine Erstattung gibt (`erstattung_gdw`, ohne Antrag und Fristen des Abs 7):** Genau dann, wenn eine kleine unabhängige Brauerei (Abs 5) Bier unter Steueraussetzung braut, das kein Lizenzbier ist,
  und Menge und Grad nicht null sind. Folgen: Über 50 000 hl Gesamtjahreserzeugung gibt es nie eine Erstattung (`grosse_brauerei_keine_erstattung`); Lizenzbrauen mit
  mindestens der Hälfte der Erzeugung schließt die Brauerei von der Ermäßigung aus (`lizenz_ab_haelfte_keine_kleine_brauerei`).
* **Rundung (Annahme 1 von `BierStG.Steuer`, Lesart des Modells):** Das Gesetz sagt nichts zur Rundung (**Lesart**, keine Rechtsprechung). Bei kaufmännischer Rundung (Annahme 1) wirkt die Wahl des Wegs nicht:
  Wird die Erstattung aus den auf ganze Cent gerundeten Beträgen gebildet (volle Steuer minus ermäßigte Steuer) statt aus dem Unterschied der genauen Beträge, kommt
  für jede Menge und jeden Grad derselbe Cent-Betrag heraus (`erstattung_rundung_gleich`; die volle Steuer ist immer ganze Cent, die ermäßigte ein Vielfaches von
  0,2 Cent, nie genau ein halbes Cent). Bei Abrunden gilt das nicht (nicht modelliert; Gegenprobe `rundung_abrunden_gegenprobe`); für einen Satz, der kein Vielfaches von 10 vH ist, auch nicht (`rundung_gegenprobe`).
* **Nachkommastellen ohne Wirkung (`nachkommastelle_ohne_wirkung`, **ausgewiesen**):** Für jede Nachkommastelle von 0 bis 9 zehntel Grad bleibt die Steuer gleich.
* **Verbundene Brauereien nie besser gestellt, als wären sie je unabhängig (`verbunden_nie_besser`):** Der Staffelsatz für die zusammengefasste Brauerei (Abs 6) ist nie niedriger als
  der, den jede einzelne bei Unabhängigkeit hätte; die Zusammenfassung kann eine Staffelstufe kosten (`verbunden_kostet_ermaessigung`). Abs 6 gewährt abhängigen Brauereien die Ermäßigung überhaupt erst und nur bis zusammen 50 000 hl; im Modell ist die zusammengefasste Brauerei mit `unabhaengig := true` einzugeben (sonst Erstattung 0, siehe `BierStG.Steuer`).
* **Abs 4 monoton (`gesamtjahreserzeugung_monoton`, **ausgewiesen**):** Mehr versteuerte, weggebrachte oder verwendete Menge senkt die Gesamtjahreserzeugung nie, mehr zurückgelangte Menge erhöht sie nie.
* **Modellgrenze (`gesamtjahreserzeugung_ueberschuss_null`, ausgewiesen):** Sind die zurückgelangten Mengen mindestens so groß wie die Summe der anderen, rechnet das Modell
  mit natürlicher Subtraktion null als Gesamtjahreserzeugung (und damit die Staffelstufe 60). Das ist keine Aussage des Gesetzes.

**Annahmen:** Wie in `BierStG.Steuer` (Hundertstel Cent, Liter, Zehntelgrad). Die Sätze zur Gesamtsteuer setzen voraus, dass die Menge, für die gerechnet wird, die
Gesamtjahreserzeugung der Brauerei ist (die Brauerei stellt ihre ganze Erzeugung zur Staffel).

## Nicht modelliert

Wie in `BierStG.Steuer` (Steuerlager, der Antrag dessen, der die Steuer entrichtet hat, und seine Fristen nach Abs 7 und 8, Ballingsche Formel, Steuerentstehung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 BierStG 2022 (Staffel, Erstattung, Abs 6, Abs 4) für alle Eingaben | `staffel_gdw`, `gesamtsteuer_streng_monoton`, `erstattung_formel`, `erstattung_gdw`, `erstattung_rundung_gleich`, `verbunden_nie_besser`

namespace AustrianLawLean.BierStG.SteuerAllaussagen

open AustrianLawLean.BierStG.Steuer

/-! ## Staffel -/

/-- § 3 Abs 3 Satz 1 Z 1 bis 4: Der Prozentsatz hat jede der fünf Stufen genau auf dem Bereich, den der Wortlaut nennt (Liter; 12 500 hl sind
    1 250 000 l). Folge der Definition, **ausgewiesen**, aber für jede Menge. -/
theorem staffel_gdw (l : Nat) :
    (staffelProzent l = 60 ↔ l < 1250000) ∧
    (staffelProzent l = 70 ↔ 1250000 ≤ l ∧ l < 2500000) ∧
    (staffelProzent l = 80 ↔ 2500000 ≤ l ∧ l < 3750000) ∧
    (staffelProzent l = 90 ↔ 3750000 ≤ l ∧ l ≤ 5000000) ∧
    (staffelProzent l = 100 ↔ 5000000 < l) := by
  unfold staffelProzent
  repeat' split
  all_goals omega

example : staffelProzent 1250000 = 70 ∧ staffelProzent 1249999 = 60 ∧ staffelProzent 5000000 = 90 := by decide

/-- Die Steuer in `hc`, wenn eine kleine unabhängige Brauerei ihre ganze Gesamtjahreserzeugung `liter` zum Satz der Staffel stellt. -/
def gesamtsteuerHc (liter grad : Nat) : Nat := steuerHc (staffelProzent liter) liter grad

/-- Mehr Erzeugung heißt nie weniger Steuer, auch nicht an den Sprungstellen der Staffel: Bei gleichem Grad (ab 1) ist die Steuer bei
    größerer Gesamtjahreserzeugung streng höher. Folgerung aus der Monotonie der Staffel und der Unterstufe von 60 vH. -/
theorem gesamtsteuer_streng_monoton (a b grad : Nat) (h : a < b) (hg : 0 < grad) :
    gesamtsteuerHc a grad < gesamtsteuerHc b grad := by
  unfold gesamtsteuerHc steuerHc
  have hm := staffel_monoton a b (Nat.le_of_lt h)
  have hp := (staffel_nie_ueber_100 a).1
  have h1 : a * staffelProzent a < b * staffelProzent b :=
    Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right h (by omega)) (Nat.mul_le_mul_left _ hm)
  have h2 := Nat.mul_lt_mul_of_pos_right h1 (show 0 < grad * 2 by omega)
  have e1 : a * grad * 2 * staffelProzent a = a * staffelProzent a * (grad * 2) := by
    simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  have e2 : b * grad * 2 * staffelProzent b = b * staffelProzent b * (grad * 2) := by
    simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  omega

/-- Sprungstelle bei 12 500 hl, 12 Grad Plato: 1 249 999 l (60 vH) 1 799 998 560 hc (179 999,856 Euro), 1 250 000 l (70 vH) 2 100 000 000 hc
    (210 000 Euro): die Steuer steigt, auch am Sprung. -/
theorem gesamtsteuer_sprung_beispiel :
    gesamtsteuerHc 1249999 12 = 1799998560 ∧ gesamtsteuerHc 1250000 12 = 2100000000 ∧
    gesamtsteuerHc 1249999 12 < gesamtsteuerHc 1250000 12 := by decide

/-! ## Erstattung -/

/-- Eine Brauerei der Größe `n` Liter, unabhängig, räumlich getrennt, ohne Lizenzbier (wie `kleineBrauerei` mit anderer Erzeugung). -/
def brauereiMit (n : Nat) : Brauerei := { kleineBrauerei with gesamtjahreserzeugungLiter := n }

/-- Die Erstattung (§ 3 Abs 7) ist für jede Brauerei, jede Menge und jeden Grad genau der Unterschied der Sätze:
    `liter · grad · 2 · (100 − Satz)` in Hundertstel Cent. -/
theorem erstattung_formel (b : Brauerei) (u l : Bool) (liter grad : Nat) :
    erstattungHc b u l liter grad = liter * grad * 2 * (100 - satzProzent b u l) := by
  unfold erstattungHc anmeldungHc ermaessigtHc steuerHc
  have hp : satzProzent b u l ≤ 100 := by
    unfold satzProzent staffelProzent
    repeat' split
    all_goals omega
  have h : liter * grad * 2 * (100 - satzProzent b u l) + liter * grad * 2 * satzProzent b u l = liter * grad * 2 * 100 := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

/-- Die Erstattung beträgt höchstens 40 vH der vollen Steuer (der niedrigste Satz ist 60 vH). -/
theorem erstattung_hoechstens_40_vh (b : Brauerei) (u l : Bool) (liter grad : Nat) :
    5 * erstattungHc b u l liter grad ≤ 2 * anmeldungHc liter grad := by
  rw [erstattung_formel]
  unfold anmeldungHc steuerHc
  have hp : 60 ≤ satzProzent b u l := by
    unfold satzProzent staffelProzent
    repeat' split
    all_goals omega
  have h1 : liter * grad * 2 * (100 - satzProzent b u l) ≤ liter * grad * 2 * 40 :=
    Nat.mul_le_mul_left _ (by omega)
  have e : 5 * (liter * grad * 2 * 40) = 2 * (liter * grad * 2 * 100) := by
    simp only [Nat.mul_left_comm, Nat.mul_assoc]
  omega

/-- Die Erstattung ist für jede `Brauerei` ungleich null genau dann, wenn eine kleine unabhängige Brauerei Bier unter Steueraussetzung gebraut hat, das kein
    Lizenzbier ist, und Menge und Grad nicht null sind (Abs 3 und 7). -/
theorem erstattung_gdw (b : Brauerei) (u l : Bool) (liter grad : Nat) :
    0 < erstattungHc b u l liter grad ↔
      (kleineUnabhaengigeBrauerei b = true ∧ u = true ∧ l = false ∧ 0 < liter ∧ 0 < grad) := by
  rw [erstattung_formel]
  unfold satzProzent
  by_cases hk : kleineUnabhaengigeBrauerei b = true ∧ u = true ∧ l = false
  · obtain ⟨hk1, hk2, hk3⟩ := hk
    have hg : b.gesamtjahreserzeugungLiter ≤ 5000000 := by
      unfold kleineUnabhaengigeBrauerei at hk1
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hk1
      exact hk1.1.1.1
    have hs : staffelProzent b.gesamtjahreserzeugungLiter ≤ 90 := by
      unfold staffelProzent
      repeat' split
      all_goals omega
    simp only [hk1, hk2, hk3, Bool.not_false, Bool.and_self, ite_true, true_and]
    constructor
    · intro h
      have hl : 0 < liter := Nat.pos_of_ne_zero (fun e => by simp [e] at h)
      have hgr : 0 < grad := Nat.pos_of_ne_zero (fun e => by simp [e] at h)
      exact ⟨hl, hgr⟩
    · rintro ⟨hl, hgr⟩
      have : 0 < liter * grad * 2 := by
        have := Nat.mul_pos hl hgr
        omega
      exact Nat.mul_pos this (by omega)
  · have hn : ¬ (kleineUnabhaengigeBrauerei b = true ∧ u = true ∧ l = false ∧ 0 < liter ∧ 0 < grad) := by
      intro h; exact hk ⟨h.1, h.2.1, h.2.2.1⟩
    have hc : (kleineUnabhaengigeBrauerei b && u && !l) = false := by
      revert hk
      cases kleineUnabhaengigeBrauerei b <;> cases u <;> cases l <;> simp
    simp only [hc, Bool.false_eq_true, ite_false, Nat.sub_self, Nat.mul_zero, Nat.lt_irrefl, false_iff]
    exact hn

/-- Über 50 000 hl Gesamtjahreserzeugung (5 000 000 l) gibt es nie eine Erstattung, gleich welche Menge und welcher Grad. -/
theorem grosse_brauerei_keine_erstattung (b : Brauerei) (u l : Bool) (liter grad : Nat)
    (h : 5000000 < b.gesamtjahreserzeugungLiter) : erstattungHc b u l liter grad = 0 := by
  have hk : kleineUnabhaengigeBrauerei b = false := by
    unfold kleineUnabhaengigeBrauerei
    simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
    left; left; left; omega
  rw [erstattung_formel]
  unfold satzProzent
  simp [hk]

/-- Lizenzbrauen mit mindestens der Hälfte der Gesamtjahreserzeugung schließt die Brauerei von der Ermäßigung aus, auch wenn das Lizenzbier zum Regelsatz versteuert
    wurde (Abs 5 Satz 2: „weniger als die Hälfte“). -/
theorem lizenz_ab_haelfte_keine_kleine_brauerei (b : Brauerei) (h0 : 0 < b.lizenzLiter)
    (h : b.gesamtjahreserzeugungLiter ≤ 2 * b.lizenzLiter) : kleineUnabhaengigeBrauerei b = false := by
  unfold kleineUnabhaengigeBrauerei
  have h1 : decide (b.lizenzLiter = 0) = false := by simp; omega
  have h2 : decide (2 * b.lizenzLiter < b.gesamtjahreserzeugungLiter) = false := by simp; omega
  simp [h1, h2]

/-- Beispiele: 10 000 hl, 12 Grad: Erstattung 40 vH der Steuer (9 600 000 hc); mit 50 000 hl keine kleinere Stufe als 90 vH (Erstattung 10 vH); mit
    50 000 hl und einem Liter mehr keine Erstattung; Lizenzbier die Hälfte: keine. -/
theorem erstattung_beispiele :
    erstattungHc (brauereiMit 1000000) true false 10000 12 = 9600000 ∧
    erstattungHc (brauereiMit 5000000) true false 10000 12 = 2400000 ∧
    erstattungHc (brauereiMit 5000001) true false 10000 12 = 0 ∧
    erstattungHc { brauereiMit 1000000 with lizenzLiter := 500000, lizenzZumRegelsatzVersteuert := true } true false 10000 12 = 0 := by decide

/-- Die Erstattung fällt an den Sprungstellen: Bei 12 Grad bekommt eine Brauerei mit 1 249 999 l mit der ganzen Erzeugung mehr zurück als eine mit 1 250 000 l (bei der Steuer
    steigt dagegen die Summe, `gesamtsteuer_streng_monoton`). Beispiel; die Erstattung ist also nicht monoton in der Erzeugung. -/
theorem erstattung_faellt_an_sprungstelle :
    erstattungHc (brauereiMit 1249999) true false 1249999 12 = 12 * 1249999 * 2 * 40 ∧
    erstattungHc (brauereiMit 1250000) true false 1250000 12 = 12 * 1250000 * 2 * 30 ∧
    erstattungHc (brauereiMit 1250000) true false 1250000 12 < erstattungHc (brauereiMit 1249999) true false 1249999 12 := by decide

/-! ## Rundung -/

/-- Die Rundung auf ganze Cent weicht höchstens ein halbes Cent (50 `hc`) vom genauen Betrag ab. -/
theorem inCent_rundung (hc : Nat) : 100 * inCent hc ≤ hc + 50 ∧ hc + 50 < 100 * inCent hc + 100 := by
  unfold inCent; omega

/-- Die Annahme 1 von `BierStG.Steuer` (erst die Erstattung aus den genauen Beträgen, dann auf Cent runden) ist ohne Wirkung auf das Ergebnis: Der Unterschied der
    auf Cent gerundeten Beträge (volle Steuer minus ermäßigte Steuer) ist für jede Brauerei, Menge und jeden Grad gleich der auf Cent gerundeten Erstattung. Grund: Die
    volle Steuer ist immer ein Vielfaches von 100 `hc` (ganze Cent), die ermäßigte ein Vielfaches von 20 `hc` und nie ein halbes Cent
    (Satz ein Vielfaches von 10 vH). Eine Lesart, die erst je Betrag rundet, kommt daher bei kaufmännischer Rundung (Annahme 1) zum selben Cent-Betrag; bei Abrunden nicht. -/
theorem erstattung_rundung_gleich (b : Brauerei) (u l : Bool) (liter grad : Nat) :
    inCent (erstattungHc b u l liter grad) = inCent (anmeldungHc liter grad) - inCent (ermaessigtHc b u l liter grad) := by
  have hk : ∃ k, satzProzent b u l = 10 * k ∧ 6 ≤ k ∧ k ≤ 10 := by
    unfold satzProzent staffelProzent
    repeat' split
    all_goals first | exact ⟨6, by omega⟩ | exact ⟨7, by omega⟩ | exact ⟨8, by omega⟩ | exact ⟨9, by omega⟩ | exact ⟨10, by omega⟩
  obtain ⟨k, hk1, hk2, hk3⟩ := hk
  have h1 := erstattung_formel b u l liter grad
  have h2 : ermaessigtHc b u l liter grad = 20 * ((liter * grad) * k) := by
    unfold ermaessigtHc steuerHc
    rw [hk1]
    simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  have h3 : anmeldungHc liter grad = 200 * (liter * grad) := by
    unfold anmeldungHc steuerHc
    simp only [Nat.mul_comm, Nat.mul_assoc]
  have h4 : erstattungHc b u l liter grad = 200 * (liter * grad) - 20 * ((liter * grad) * k) := by
    unfold erstattungHc
    omega
  have hkm : (liter * grad) * k ≤ (liter * grad) * 10 := Nat.mul_le_mul_left _ hk3
  rw [h4, h2, h3]
  unfold inCent
  omega

/-- Beispiel (1 l, 1 Grad, 70 vH, `brauereiMit 1250000`): volle Steuer 200 hc = 2 Cent, ermäßigt 140 hc = 1,4 Cent, gerundet 1 Cent; Erstattung 60 hc = 0,6 Cent, gerundet
    1 Cent; auf beiden Wegen 1 Cent (die Rundung wirkt hier). Bei 80 vH (160 hc = 2 Cent gerundet) ist die Erstattung 40 hc, gerundet 0 Cent, und 2 − 2 = 0. -/
theorem erstattung_rundung_beispiel :
    inCent (anmeldungHc 1 1) = 2 ∧ inCent (ermaessigtHc (brauereiMit 1250000) true false 1 1) = 1 ∧
    inCent (erstattungHc (brauereiMit 1250000) true false 1 1) = 1 ∧
    inCent (ermaessigtHc (brauereiMit 2500000) true false 1 1) = 2 ∧
    inCent (erstattungHc (brauereiMit 2500000) true false 1 1) = 0 := by decide

/-- Gegenprobe außerhalb des Gesetzes: Wäre die ermäßigte Steuer 150 hc (Rest 50 hc, kommt bei Sätzen, die Vielfache von 10 vH sind, nie vor) bei 200 hc voller Steuer, wären die
    beiden Wege verschieden: Differenz 50 hc gerundet 1 Cent, aber 2 Cent minus 2 Cent gleich 0. Reine Rechnung mit `inCent`, kein Satz des Gesetzes. -/
theorem rundung_gegenprobe : inCent (200 - 150) = 1 ∧ inCent 200 - inCent 150 = 0 := by decide

/-- Gegenprobe zur Lesart: Bei Abrunden statt kaufmännischer Rundung wären die beiden Wege verschieden: 1 l, 1 Grad, 70 vH: die Erstattung von 60 hc ergibt abgerundet 0 Cent,
    2 Cent minus die abgerundete ermäßigte Steuer (140 hc, 1 Cent) aber 1 Cent. Reine Rechnung mit ganzzahliger Division, kein Satz des Gesetzes. -/
theorem rundung_abrunden_gegenprobe : (200 - 140) / 100 = 0 ∧ 200 / 100 - 140 / 100 = 1 := by decide

/-! ## Nachkommastellen -/

/-- Nachkommastellen bleiben außer Betracht: Für jede Nachkommastelle `r` (0 bis 9 Zehntelgrad) ist der ganze Grad gleich, damit auch die Steuer. -/
theorem nachkommastelle_ohne_wirkung (g r : Nat) (h : r < 10) (prozent liter : Nat) :
    ganzeGrad (10 * g + r) = g ∧
    steuerHc prozent liter (ganzeGrad (10 * g + r)) = steuerHc prozent liter g := by
  have : ganzeGrad (10 * g + r) = g := by unfold ganzeGrad; omega
  rw [this]; exact ⟨rfl, rfl⟩

example : ganzeGrad 129 = 12 ∧ steuerHc 100 10 (ganzeGrad 129) = steuerHc 100 10 (ganzeGrad 120) := by decide

/-! ## Verbundene Brauereien (Abs 6) -/

private theorem le_summe (x : Nat) (l : List Nat) (h : x ∈ l) : x ≤ l.sum := by
  induction l with
  | nil => cases h
  | cons a t ih =>
    simp only [List.sum_cons]
    cases List.mem_cons.mp h with
    | inl e => omega
    | inr e => have := ih e; omega

/-- Verbundene Brauereien sind nie besser gestellt als allein: Der Satz für die zusammengefasste Brauerei ist nie niedriger als der jeder einzelnen. -/
theorem verbunden_nie_besser (l : List Nat) (x : Nat) (h : x ∈ l) : staffelProzent x ≤ staffelProzent l.sum :=
  staffel_monoton _ _ (le_summe x l h)

/-- Sind verbundene Brauereien als eine Brauerei zusammen unter der Grenze, bleibt jede einzelne darunter. -/
theorem verbunden_jede_einzeln_klein (l : List Nat) (h : verbundeneAlsEine l = true) (x : Nat) (hx : x ∈ l) :
    x ≤ 5000000 := by
  unfold verbundeneAlsEine at h
  have := le_summe x l hx
  simp only [decide_eq_true_eq] at h
  omega

/-- Beispiel: Allein bekommen 30 000 hl 80 vH und 20 000 hl und ein Liter 70 vH; zusammen sind es 50 000 hl und ein Liter, also 100 vH. -/
theorem verbunden_kostet_ermaessigung :
    staffelProzent 3000000 = 80 ∧ staffelProzent 2000001 = 70 ∧ verbundeneAlsEine [3000000, 2000001] = false ∧
    staffelProzent ([3000000, 2000001].sum) = 100 := by decide

/-! ## Gesamtjahreserzeugung (Abs 4) -/

/-- Mehr versteuerte, weggebrachte oder verwendete Menge senkt die Gesamtjahreserzeugung nie, mehr zurückgelangte Menge erhöht sie nie (ausgewiesen: folgt aus der Definition). -/
theorem gesamtjahreserzeugung_monoton (v u m z v' u' m' z' : Nat) (hv : v ≤ v') (hu : u ≤ u') (hm : m ≤ m') (hz : z' ≤ z) :
    gesamtjahreserzeugung v u m z ≤ gesamtjahreserzeugung v' u' m' z' := by
  unfold gesamtjahreserzeugung; omega

/-- Modellgrenze: Sind die zurückgelangten Mengen mindestens so groß wie die Summe der anderen, rechnet das Modell mit natürlicher Subtraktion mit 0 (keine Aussage des Gesetzes). -/
theorem gesamtjahreserzeugung_ueberschuss_null (v u m z : Nat) (h : v + u + m ≤ z) : gesamtjahreserzeugung v u m z = 0 := by
  unfold gesamtjahreserzeugung; omega

example : gesamtjahreserzeugung 100 0 0 150 = 0 ∧ staffelProzent (gesamtjahreserzeugung 100 0 0 150) = 60 := by decide

/-! ## Anwendungsbeispiele der Allaussagen -/

/-- `gesamtsteuer_streng_monoton`, `erstattung_formel`, `erstattung_hoechstens_40_vh` und `erstattung_rundung_gleich` an einer Brauerei mit 20 000 hl (70 vH), 1 000 l zu 12 Grad. -/
example : gesamtsteuerHc 2000000 12 < gesamtsteuerHc 2000001 12 ∧
    erstattungHc (brauereiMit 2000000) true false 1000 12 = 1000 * 12 * 2 * 30 ∧
    5 * erstattungHc (brauereiMit 2000000) true false 1000 12 ≤ 2 * anmeldungHc 1000 12 ∧
    inCent (erstattungHc (brauereiMit 2000000) true false 1000 12) =
      inCent (anmeldungHc 1000 12) - inCent (ermaessigtHc (brauereiMit 2000000) true false 1000 12) :=
  ⟨gesamtsteuer_streng_monoton _ _ _ (by decide) (by decide),
    (erstattung_formel (brauereiMit 2000000) true false 1000 12).trans (by decide),
    erstattung_hoechstens_40_vh _ _ _ _ _, erstattung_rundung_gleich _ _ _ _ _⟩

/-- `erstattung_gdw` auf beiden Seiten: Erstattung für die kleine Brauerei; keine ohne Steueraussetzung, für Lizenzbier, ohne Menge oder ohne Grad;
    `grosse_brauerei_keine_erstattung` bei 60 000 hl. -/
example : 0 < erstattungHc kleineBrauerei true false 1000 12 ∧
    erstattungHc kleineBrauerei false false 1000 12 = 0 ∧ erstattungHc kleineBrauerei true true 1000 12 = 0 ∧
    erstattungHc kleineBrauerei true false 0 12 = 0 ∧ erstattungHc kleineBrauerei true false 1000 0 = 0 ∧
    erstattungHc (brauereiMit 6000000) true false 1000 12 = 0 :=
  ⟨(erstattung_gdw _ _ _ _ _).2 ⟨by decide, rfl, rfl, by decide, by decide⟩, by decide, by decide, by decide, by decide,
    grosse_brauerei_keine_erstattung _ _ _ _ _ (by decide)⟩

/-- `lizenz_ab_haelfte_keine_kleine_brauerei` (Lizenzbier 600 000 von 1 000 000 l), `verbunden_nie_besser` und `verbunden_jede_einzeln_klein` an zwei Brauereien mit
    10 000 und 30 000 hl, `gesamtjahreserzeugung_monoton` an zwei Jahren mit verschieden großer versteuerter Menge. -/
example : kleineUnabhaengigeBrauerei { brauereiMit 1000000 with lizenzLiter := 600000, lizenzZumRegelsatzVersteuert := true } = false ∧
    staffelProzent 1000000 ≤ staffelProzent [1000000, 3000000].sum ∧ (3000000 : Nat) ≤ 5000000 ∧
    gesamtjahreserzeugung 900000 50000 10000 5000 ≤ gesamtjahreserzeugung 1000000 50000 10000 5000 :=
  ⟨lizenz_ab_haelfte_keine_kleine_brauerei _ (by decide) (by decide),
    verbunden_nie_besser _ _ (by decide),
    verbunden_jede_einzeln_klein [1000000, 3000000] (by decide) 3000000 (by decide),
    gesamtjahreserzeugung_monoton _ _ _ _ _ _ _ _ (by decide) (by decide) (by decide) (by decide)⟩

/-- `staffel_gdw` (40 000 hl: 90 vH), `inCent_rundung` (12 345 hc) und `nachkommastelle_ohne_wirkung` (12,7 Grad Plato zählen als 12). -/
example : staffelProzent 4000000 = 90 ∧ 100 * inCent 12345 ≤ 12345 + 50 ∧ ganzeGrad 127 = 12 :=
  ⟨(staffel_gdw 4000000).2.2.2.1.2 ⟨by decide, by decide⟩, (inCent_rundung 12345).1,
    (nachkommastelle_ohne_wirkung 12 7 (by decide) 100 1000).1⟩

end AustrianLawLean.BierStG.SteuerAllaussagen
