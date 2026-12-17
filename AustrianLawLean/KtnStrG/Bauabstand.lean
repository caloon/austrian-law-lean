import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kärntner Straßengesetz 2017 (K-StrG 2017): Bauten außerhalb des Ortsgebiets an Straßen (§ 48) und Zustimmung (§ 49)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000303,
Stammfassung LGBl. Nr. 8/2017 (Wiederverlautbarung), zuletzt geändert durch LGBl. Nr. 98/2024. Dokumentnummern der geltenden
Fassung: § 47 `LKT40018195` (gültig ab 1. 7. 2023), § 48 `LKT40018194` (gültig ab 1. 7. 2023), § 49 `LKT40011382` (gültig ab 10. 3. 2017).

Zitate:
* **§ 48 Abs 1:** „Bei Landes- und Eisenbahnzufahrtsstraßen außerhalb der Ortsgebiete (§ 7 Abs. 2) dürfen innerhalb einer
  Entfernung von 15 m vom Straßenrand (§ 7 Abs. 3) bauliche Anlagen gemäß § 6 lit. a und b sowie Vorhaben gemäß § 7 Abs. 1 –
  ausgenommen lit. b bis d und o – der Kärntner Bauordnung 1996 und sonstige Anlagen jeder Art, wie Anschüttungen,
  Düngerstätten, Düngergruben, Einfriedungen, private Parkplätze oder Leitungen, weder errichtet noch geändert werden. Die
  Straßenverwaltung (§ 63) hat auf Antrag Ausnahmen zuzustimmen, soweit durch diese Ausnahmen Rücksichten der
  Straßenerhaltung (§ 47 Abs. 4) nicht beeinträchtigt werden.“
* **§ 48 Abs 2:** „Bei Bauführungen und Anlagen der in Abs. 1 angeführten Art an anderen öffentlichen Straßen, ausgenommen an
  überregionalen Radverkehrswegen, außerhalb der Ortsgebiete (§ 7 Abs. 2) ist eine Entfernung von mindestens vier Metern vom
  Straßenrand (§ 7 Abs. 3) einzuhalten. Die Straßenverwaltung darf in berücksichtigungswürdigen Fällen auf Antrag eine geringere
  Entfernung zulassen, wobei die Entfernung von zwei Metern bei Gebäuden und von einem Meter bei Einfriedungen nicht
  unterschritten werden darf.“
* **§ 49 Abs 1:** „Die Straßenbehörde (§ 59) entscheidet auf Antrag über die Ausnahmebewilligung gemäß § 47 Abs. 3 und § 48 Abs. 1
  und 2, wenn die Zustimmung der Straßenverwaltung nicht binnen sechs Wochen nach Einlangen des Antrags erteilt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Kärnten.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuche `K-StrG 2017 Bauten`, ein Treffer:
VwGH Ra 2026/06/0065, 15. 9. 2026 (Beschluss). Er nennt § 47 und § 49 K-StrG 2017, nicht § 48; zur 15-m-Zone steht darin nichts.
Eine Entscheidung zu § 48 wurde nicht gefunden. Alles Folgende stützt sich allein auf den Wortlaut.

## Befunde

* **Die 15-m-Zone gilt für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets (Annahme, `abs1Pruefe` prüft die Straßenart nicht; `abs1_grenze` beweist nur 15/16 m):** Auf einer
  Landesstraße ist eine bauliche Anlage in 15,00 m Abstand ohne Ausnahme verboten, in 15,01 m nicht. Die Grenze gehört zur Zone
  (Lesart: „innerhalb einer Entfernung von 15 m“ als Abstand ≤ 15 m). Abstände rechnet das Modell in ganzen Zentimetern.
* **Auf anderen Straßen gilt eine Mindestentfernung von vier Metern (`abs2_mindest_vier`):** Darunter hilft nur eine Ausnahme,
  und die Ausnahme hat eine Untergrenze: zwei Meter bei Gebäuden, ein Meter bei Einfriedungen. Für „sonstige Anlagen“ nennt
  der Wortlaut keine Untergrenze (`sonstige_ohne_untergrenze`, Lesart unten).
* **Die Ausnahme ist nicht unbegrenzt (`ausnahme_untergrenze`):** Der Wortlaut begrenzt nur die Zustimmung; ob sie erteilt wird,
  ist eine Wertung (Parameter `ausnahme`, `offen` ist möglich; der Satz selbst prüft nur `ja`).
* **Abs 1 ohne Ermessen:** Die Straßenverwaltung „hat“ Ausnahmen zuzustimmen, soweit die Rücksichten der Straßenerhaltung nicht
  beeinträchtigt werden; die Wertung `ja` bedeutet dort, dass die Zustimmung zu erteilen ist. Dass sie bei Beeinträchtigung zu
  versagen ist, ist der Umkehrschluss (Lesart).
* **Ermessen (Abs 2):** Die Straßenverwaltung „darf“ in berücksichtigungswürdigen Fällen auf Antrag zulassen. Das Modell führt
  die Ausnahme als Wertung (Ermessen), nicht als Anspruch. Das Merkmal „berücksichtigungswürdig“ ist eine Wertung und nicht
  formalisiert; die Wertung `ja` heißt deshalb nur „Ausnahme erteilbar“.
* **Offen nur, wo die Wertung entscheidet (`abs1_monoton_exakt`, `abs2_monoton_exakt`):** Beide Prüfungen sind in der Wertung
  monoton und exakt; außerhalb der Zone, bei eingehaltenen vier Metern und unter der Untergrenze ist das Ergebnis entschieden.

## Nicht modelliert

* **§ 47 (Bauten im Ortsgebiet):** Baulinie (Abs 1) und Abstandsvorschriften der Bebauungspläne (Abs 2) sind nicht formalisiert;
  die Straßenbehörde-Ausnahme nach Abs 3 ist nur als Wortlaut genannt.
* **§ 49 Abs 1 (Ersatzentscheidung der Straßenbehörde nach sechs Wochen):** nur der Wortlaut; das Modell liefert bei `nein` „verboten“ bzw. „zu nah“, ohne das Verfahren.
* **§ 48 Abs 3 (größere Entfernung für gastgewerbliche und ähnliche Betriebe):** eine Wertung der Straßenverwaltung, nicht modelliert.
* **Die Bauordnung 1996 (§ 6 lit a und b, § 7 Abs 1):** nur als Verweis; das Modell nennt die Anlagen nicht.
* **Der Straßenrand (§ 7 Abs 3):** Das Modell nimmt den Abstand bereits vom Straßenrand gemessen an.
* **Überregionale Radverkehrswege (Abs 2):** sind von Abs 2 ausgenommen; das Modell prüft die Straßenart nicht.
* **Bedingungen und Auflagen (Abs 1 Satz 3, Abs 2 Satz 3) und Abs 3 (größere Entfernung):** nicht modelliert.
* **Straßenart als Voraussetzung:** Abs 1 gilt nur für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets; das Modell
  nimmt die Straßenart als Tatsache an (`abs1Pruefe` hat keine Eingabe dafür). Eisenbahnzufahrtsstraßen und die Ortsgebiets-
  Abgrenzung (§ 7 Abs 2) sind nicht geprüft.
* **Sonstige Anlagen ohne Untergrenze (Abs 2):** Der Wortlaut nennt für sonstige Anlagen keine Untergrenze der Ausnahme. Das Modell
  liest das als Lesart: Die Ausnahme ist dann ohne Untergrenze möglich, nur durch die Wertung begrenzt.
* **§ 49 Abs 2 bis 4 (Beseitigung, Schneeräumung):** nur der Wortlaut in der Übersicht.
-/

-- Modultabelle: §§ 47 bis 49 K-StrG 2017 | `abs1_grenze`, `abs2_mindest_vier`, `ausnahme_untergrenze`, `sonstige_ohne_untergrenze`, `abs2_monoton_exakt`

namespace AustrianLawLean.KtnStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der Anlage: bauliche Anlagen nach § 6 lit a und b der Bauordnung, Gebäude, Einfriedungen oder sonstige Anlagen. -/
inductive Anlage where
  | gebaeude
  | einfriedung
  | sonstige
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Zone in Zentimetern für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets. Alle Abstände des
    Moduls sind ganze Zentimeter vom Straßenrand (§ 7 Abs 3). -/
def landesZone : Nat := 1500

/-- § 48 Abs 2: Mindestentfernung in Zentimetern für andere öffentliche Straßen außerhalb des Ortsgebiets. -/
def mindestEntfernung : Nat := 400

/-- § 48 Abs 2 Satz 2: Untergrenze der Ausnahme in Zentimetern. `none`: der Wortlaut nennt keine Untergrenze (Lesart: Untergrenze 0). -/
def ausnahmeUntergrenze : Anlage → Option Nat
  | .gebaeude => some 200
  | .einfriedung => some 100
  | .sonstige => none

/-- Ergebnis für eine Anlage nach § 48 Abs 1 (Landes- und Eisenbahnzufahrtsstraße, außerhalb des Ortsgebiets). -/
inductive Ergebnis1 where
  /-- Außerhalb der 15-m-Zone (§ 48 Abs 1 erfasst nur innerhalb). -/
  | ausserhalbZone
  /-- Innerhalb der Zone; die Ausnahme ist zu erteilen, weil die Rücksichten der Straßenerhaltung nicht beeinträchtigt werden
     (Wertung ja; Abs 1 Satz 2 sagt „hat … zuzustimmen“, anders als Abs 2 kein Ermessen). -/
  | ausnahmeZulaessig
  /-- Innerhalb der Zone, Ausnahme nicht zu erteilen (Wertung nein): verboten. -/
  | verboten
  /-- Innerhalb der Zone, Ausnahme offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis1 := Verfeinerbar.flach Ergebnis1.offen

/-- § 48 Abs 1: `ausnahme` ist die Wertung, ob die Straßenverwaltung die Ausnahme zustimmt (Rücksichten der Straßenerhaltung
    nicht beeinträchtigt). -/
def abs1Pruefe (abstand : Nat) (ausnahme : Wertung) : Ergebnis1 :=
  if decide (abstand ≤ landesZone) then
    match ausnahme with
    | ja => .ausnahmeZulaessig
    | nein => .verboten
    | offen => .offen
  else .ausserhalbZone

/-- Ergebnis für eine Anlage nach § 48 Abs 2 (andere öffentliche Straße, außerhalb des Ortsgebiets). -/
inductive Ergebnis2 where
  /-- Mindestentfernung von vier Metern eingehalten. -/
  | ausreichend
  /-- Unterschritten, die Ausnahme kann in berücksichtigungswürdigen Fällen erteilt werden (Wertung ja, über der Untergrenze). -/
  | ausnahmeZulaessig
  /-- Unterschritten, und die Ausnahme scheidet aus (Wertung nein oder unter der Untergrenze). -/
  | zuNah
  /-- Unterschritten, Ausnahme offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis2 := Verfeinerbar.flach Ergebnis2.offen

/-- § 48 Abs 2: `ausnahme` ist die Wertung, ob die Straßenverwaltung auf Antrag eine geringere Entfernung zulässt. Fehlt im
    Wortlaut eine Untergrenze (sonstige Anlagen), gilt die Untergrenze 0 (Lesart). -/
def abs2Pruefe (anlage : Anlage) (abstand : Nat) (ausnahme : Wertung) : Ergebnis2 :=
  if decide (mindestEntfernung ≤ abstand) then .ausreichend
  else if decide ((ausnahmeUntergrenze anlage).getD 0 ≤ abstand) then
    match ausnahme with
    | ja => .ausnahmeZulaessig
    | nein => .zuNah
    | offen => .offen
  else .zuNah

/-! ## Sätze -/

/-- **Satz (Zonengrenze, § 48 Abs 1):** Auf einer Landesstraße ist eine Anlage in 15,00 m Abstand ohne Ausnahme verboten, in
    15,01 m liegt sie außerhalb der Zone. -/
theorem abs1_grenze : abs1Pruefe 1500 nein = .verboten ∧ abs1Pruefe 1501 nein = .ausserhalbZone := by
  decide

/-- **Satz (Mindestentfernung, § 48 Abs 2):** Bei 4,00 m ist die Entfernung eingehalten, bei 3,99 m nicht. -/
theorem abs2_mindest_vier : abs2Pruefe .gebaeude 400 nein = .ausreichend ∧ abs2Pruefe .gebaeude 399 nein = .zuNah := by
  decide

/-- **Satz (Untergrenze der Ausnahme, § 48 Abs 2 Satz 2):** Bei Gebäuden genügen zwei Meter, bei Einfriedungen ein Meter, darunter
    nicht (je die Grenze und ein Zentimeter darunter). Die Ausnahme ist bis zur Untergrenze wirksam. -/
theorem ausnahme_untergrenze :
    abs2Pruefe .gebaeude 200 ja = .ausnahmeZulaessig ∧ abs2Pruefe .gebaeude 199 ja = .zuNah ∧
      abs2Pruefe .einfriedung 100 ja = .ausnahmeZulaessig ∧ abs2Pruefe .einfriedung 99 ja = .zuNah := by
  decide

/-- **Satz (sonstige Anlagen ohne Untergrenze, Lesart):** Für sonstige Anlagen nennt der Wortlaut keine Untergrenze der Ausnahme; die
    Ausnahme ist dann nur durch die Wertung begrenzt. Ohne Ausnahme bleibt es bei „zu nah“. -/
theorem sonstige_ohne_untergrenze :
    abs2Pruefe .sonstige 0 ja = .ausnahmeZulaessig ∧ abs2Pruefe .sonstige 399 nein = .zuNah ∧
      abs2Pruefe .sonstige 400 nein = .ausreichend := by
  decide

/-- **Satz (Zone nach innen, § 48 Abs 1):** Liegt eine Anlage in der 15-m-Zone, liegt jede nähere ebenfalls darin. -/
theorem zone_nach_innen (a b : Nat) (h : a ≤ b) (hb : abs1Pruefe b nein ≠ .ausserhalbZone) :
    abs1Pruefe a nein ≠ .ausserhalbZone := by
  unfold abs1Pruefe at *
  by_cases hbz : b ≤ landesZone
  · have haz : a ≤ landesZone := by unfold landesZone at *; omega
    simp [hbz] at hb
    simp [haz]
  · simp [hbz] at hb

/-- **Satz (Offen-Ausgang, § 48 Abs 1):** Bei festem Abstand ist `abs1Pruefe` in der Wertung monoton und exakt. -/
theorem abs1_monoton_exakt (abstand : Nat) :
    letI := Verfeinerbar.flach Ergebnis1.offen
    Monoton (abs1Pruefe abstand) ∧ Exakt (abs1Pruefe abstand) := by
  by_cases h : abstand ≤ landesZone
  · exact flach_monoton_exakt Ergebnis1.offen (fun w : Wertung => w) (fun _ => .ausnahmeZulaessig) (fun _ => .verboten)
      (fun w => by cases w <;> simp [abs1Pruefe, h]) (fun _ _ hw => hw) exakt_wertung
      (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
  · have hc : ∀ w, abs1Pruefe abstand w = .ausserhalbZone := fun w => by simp [abs1Pruefe, h]
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show abs1Pruefe abstand w ≠ Ergebnis1.offen
    rw [hc w]; decide

/-- **Satz (Offen-Ausgang, § 48 Abs 2):** Bei fester Anlage und festem Abstand ist `abs2Pruefe` in der Wertung monoton und
    exakt: offen nur zwischen Untergrenze und vier Metern bei offener Wertung. -/
theorem abs2_monoton_exakt (anlage : Anlage) (abstand : Nat) :
    letI := Verfeinerbar.flach Ergebnis2.offen
    Monoton (abs2Pruefe anlage abstand) ∧ Exakt (abs2Pruefe anlage abstand) := by
  by_cases h1 : mindestEntfernung ≤ abstand
  · have hc : ∀ w, abs2Pruefe anlage abstand w = .ausreichend := fun w => by simp [abs2Pruefe, h1]
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show abs2Pruefe anlage abstand w ≠ Ergebnis2.offen
    rw [hc w]; decide
  · by_cases h2 : (ausnahmeUntergrenze anlage).getD 0 ≤ abstand
    · exact flach_monoton_exakt Ergebnis2.offen (fun w : Wertung => w) (fun _ => .ausnahmeZulaessig) (fun _ => .zuNah)
        (fun w => by cases w <;> simp [abs2Pruefe, h1, h2]) (fun _ _ hw => hw) exakt_wertung
        (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
    · have hc : ∀ w, abs2Pruefe anlage abstand w = .zuNah := fun w => by simp [abs2Pruefe, h1, h2]
      refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
      show abs2Pruefe anlage abstand w ≠ Ergebnis2.offen
      rw [hc w]; decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Gebäude in 10 m Abstand von einer Landesstraße außerhalb des Ortsgebiets ist ohne Ausnahme verboten. -/
example : abs1Pruefe 1000 nein = .verboten := by decide

/-- Beispiel: Eine Einfriedung in 1 m Abstand von einer anderen Straße ist mit Ausnahme zulässig. -/
example : abs2Pruefe .einfriedung 100 ja = .ausnahmeZulaessig := by decide

/-- Beispiel: Eine Ausnahme ist für die Straßenverwaltung offen, wenn die Rücksichten offen sind. -/
example : abs1Pruefe 1200 offen = .offen := by decide

/-- Beispiel: In 15 m Abstand mit Wertung ja ist die Ausnahme zu erteilen (Abs 1 Satz 2). -/
example : abs1Pruefe 1500 ja = .ausnahmeZulaessig := by decide

/-- Beispiel: Ein Gebäude in 3 m Abstand, Wertung offen: offen. -/
example : abs2Pruefe .gebaeude 300 offen = .offen := by decide

/-- Beispiel: Ein Gebäude in 4 m Abstand auf einer anderen Straße braucht keine Ausnahme. -/
example : abs2Pruefe .gebaeude 400 offen = .ausreichend := by decide

end AustrianLawLean.KtnStrG.Bauabstand
