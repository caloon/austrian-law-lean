import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Oö. Straßengesetz 1991: Zustimmung zu Bauwerken neben öffentlichen Straßen (§ 18 Abs 1) und Anrainer (§ 2 Z 12)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 10000313,
Stammfassung LGBl. Nr. 84/1991, zuletzt geändert durch LGBl. Nr. 13/2024. Dokumentnummern der geltenden Fassung (jeweils die Bestimmung, gültig ab 1. 2. 2024 bzw. 1. 7. 2008):
§ 2 `LOO40024687`, § 18 `LOO40024696`, § 40a `LOO40008793` (Abs 3 Z 3).

Zitate:
* **§ 18 Abs 1:** „Soweit der Bebauungsplan nichts anderes festlegt, dürfen Bauwerke und sonstige Anlagen, wie lebende Zäune,
  Hecken, Park- und Lagerplätze, Teiche, Sand- und Schottergruben, an öffentlichen Straßen, ausgenommen Verkehrsflächen gemäß
  § 8 Abs. 2 Z 3, innerhalb eines Bereichs von acht Metern neben dem Straßenrand nur mit Zustimmung der Straßenverwaltung
  errichtet werden.“ „Die Zustimmung ist zu erteilen, wenn dadurch die gefahrlose Benützbarkeit der Straße und Rücksichten
  auf künftige Straßenbaumaßnahmen nicht beeinträchtigt werden.“
* **§ 18 Abs 2:** „Die Beseitigung von entgegen des Abs. 1 errichteten Bauwerken oder Anlagen ist dem Eigentümer über Antrag der
  Straßenverwaltung von der Behörde mit Bescheid aufzutragen.“
* **§ 2 Z 12:** „Anrainer: die Eigentümer jener Grundstücke, die innerhalb eines Bereichs von 25 m neben der öffentlichen Straße
  liegen; bei Verkehrsflächen des Landes außerhalb des Ortsgebiets darüber hinaus die Eigentümer jener Grundstücke, die innerhalb
  eines Bereichs von 50 m neben der öffentlichen Straße liegen;“
* **§ 2 Z 11 (Straßenrand):** „der äußere Rand des Straßengrabens, bei aufgedämmten Straßen der Böschungsfuß, bei im Gelände
  eingeschnittenen Straßen die obere Einschnittskante, in Ermangelung von Gräben und Böschungen der äußere Rand des
  Straßenbankettes; ist auch dieser nicht feststellbar, der äußere Rand der tatsächlich für den Verkehr benützten Fläche;“
* **§ 40a Abs 3 Z 3** (Landesstraßen aus gebauten, übertragenen Bundesstraßen): „§ 18 gilt mit der Maßgabe, dass die Errichtung
  von Bauten und sonstigen Anlagen innerhalb eines Bereichs von 15 Metern neben dem Straßenrand nur mit Zustimmung der
  Straßenverwaltung zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Oberösterreich.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, Judikatur des VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuche
`Straßengesetz 1991 Bauwerke`, 15 Treffer; die Normsuche „§ 18“ fand nichts.
Einzige Entscheidung mit dem Wortlaut des § 18 Abs 1: VwGH 99/05/0137, 28. 9. 1999 (Fassung nach LGBl. Nr. 82/1997). Sie gibt
den Wortlaut mit „8 m“ wieder und bestätigt die Zone. Das ist ein Gesetzessatz im Wortlaut und deshalb **Quelle**, kein
Rechtssatz. Ein Rechtssatz zur Zone wurde nicht gefunden. Alles Folgende stützt sich allein auf den Wortlaut.

## Befunde

* **Die Zone ist 8 m breit, und die Grenze gehört dazu (`zone_grenze`):** Eine Anlage in 8,00 m Abstand braucht die Zustimmung,
  eine in 8,01 m nicht. Das ist eine Lesart: „innerhalb eines Bereichs von acht Metern“ wird als Abstand ≤ 8 m gelesen. Abstände
  rechnet das Modell in ganzen Zentimetern.
* **Die Zustimmung hängt an einer Wertung (`zustimmung_beeintraechtigt_nicht`):** Ob die gefahrlose Benützbarkeit oder
  künftige Straßenbaumaßnahmen beeinträchtigt werden, rechnet das Modell nicht aus. Ist die Beeinträchtigung ausgeschlossen, ist die
  Zustimmung zu erteilen (Wortlaut); ist sie offen, bleibt das Ergebnis offen. Ist die Beeinträchtigung festgestellt, sagt das
  Modell nur, dass die Pflicht zur Zustimmung nach Satz 3 nicht greift (`keineZustimmungspflicht`), nicht, dass die Zustimmung zu
  versagen ist: Das wäre ein Umkehrschluss, und Satz 5 gibt die Entscheidung über die Zulässigkeit dann der Behörde. Der Ausgang ist
  monoton und exakt in der Wertung (`pruefe_monoton_exakt`).
* **Innen nach außen (`zone_nach_innen`):** Liegt eine Anlage in der Zone, liegt jede nähere Anlage ebenfalls in der Zone.
* **Anrainer nach Straßenart (`anrainer_landesstrasse_ausserorts`):** Der Anrainerbereich ist außerhalb des Ortsgebiets bei
  Landesstraßen 50 m, sonst 25 m (§ 2 Z 12; Satz prüft 25,00/25,01 m und 50,00/50,01 m). Eigentümereigenschaft ist nicht modelliert: der Bereich betrifft die Eigentümer der Grundstücke.

## Nicht modelliert

* **§ 18 Abs 1 Satz 2 (Bauführungen über oder unter öffentlichen Straßen):** Die Zustimmungspflicht gilt auch dort; das Modell
  rechnet nur mit dem Abstand neben dem Straßenrand.
* **Ausnahme für Verkehrsflächen nach § 8 Abs 2 Z 3 (§ 18 Abs 1 Satz 1):** nicht modelliert; das Modell nimmt an, dass die Straße nicht
  darunter fällt.
* **Anrainer nach „Verkehrsflächen des Landes“ (§ 2 Z 12):** Das Modell nimmt dafür den Parameter `landesstrasse`; ob jede
  Verkehrsfläche des Landes eine Landesstraße im Sinn des Modells ist, ist eine Lesart.
* **Bebauungsplan (§ 18 Abs 1 Satz 1 „soweit der Bebauungsplan nichts anderes festlegt“):** Die Zone gilt nur, soweit kein
  Bebauungsplan eine andere Regelung trifft. Das Modell rechnet ohne Bebauungsplan.
* **Landesstraßen aus übertragenen Bundesstraßen (§ 40a Abs 3 Z 3, 15 m):** Für sie gilt statt 8 m eine Zone von 15 m; `zonenTiefe`
  und `zone_grenze` gelten nur für die übrigen öffentlichen Straßen. Die Zone von 15 m ist nicht als eigener Satz formalisiert, weil
  die Zuordnung einer Straße zu Abs 1 (gebaut) oder Abs 2 (Widmung nach § 11) eine Tatsachenfrage ist.
* **§ 18 Abs 1 Satz 4 und 5 (Vertrag, Frist von sechs Wochen, Bescheid):** nicht modelliert. Wird die Zustimmung nicht oder nicht
  binnen sechs Wochen erteilt, entscheidet die Behörde über die Zulässigkeit; das Modell sagt darüber nichts.
* **§ 18 Abs 3 (Bestand):** Bauwerke, die nach früherem Recht rechtmäßig errichtet wurden, bleiben unberührt; nicht prüfbar ohne Baugeschichte.
* **Bauordnung und Baurecht des Landes:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

-- Modultabelle: §§ 2, 18, 40a Oö. StrG 1991, VwGH 99/05/0137 (Wortlaut) | `zone_grenze`, `zustimmung_beeintraechtigt_nicht`, `pruefe_monoton_exakt`, `anrainer_landesstrasse_ausserorts`

namespace AustrianLawLean.OoeStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Zonentiefe des § 18 Abs 1: „innerhalb eines Bereichs von acht Metern neben dem Straßenrand“, in Zentimetern. Alle Abstände
    des Moduls sind ganze Zentimeter vom Straßenrand (§ 2 Z 11). -/
def zonenTiefe : Nat := 800

/-- Lesart: „innerhalb eines Bereichs von acht Metern“ umfasst den Abstand von acht Metern selbst (Abstand ≤ 800 cm). -/
def inZone (abstand : Nat) : Bool := decide (abstand ≤ zonenTiefe)

/-- Ergebnis für eine Anlage neben einer öffentlichen Straße nach § 18 Abs 1 ohne Bebauungsplan. -/
inductive Ergebnis where
  /-- Außerhalb der Zone: § 18 Abs 1 verlangt keine Zustimmung. -/
  | keineZustimmungNoetig
  /-- In der Zone; die Zustimmung ist nach Satz 3 zu erteilen. -/
  | zustimmungErteilbar
  /-- In der Zone; eine Beeinträchtigung ist festgestellt, die Pflicht zur Zustimmung nach Satz 3 greift nicht. Ob die
      Straßenverwaltung trotzdem zustimmt und wie die Behörde nach Satz 5 entscheidet, sagt das Modell nicht (kein Umkehrschluss
      auf „zu versagen“). -/
  | keineZustimmungspflicht
  /-- In der Zone; ob die Zustimmung zu erteilen ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 18 Abs 1 Satz 1 (ohne Bebauungsplan): die Zustimmung der Straßenverwaltung ist nötig. -/
def zustimmungNoetig (abstand : Nat) : Bool := inZone abstand

/-- § 18 Abs 1 Satz 3: `beeintraechtigt` ist die Wertung, ob die gefahrlose Benützbarkeit oder künftige Straßenbaumaßnahmen
    beeinträchtigt werden. Die Zustimmung ist zu erteilen, wenn das nicht der Fall ist. -/
def pruefe (abstand : Nat) (beeintraechtigt : Wertung) : Ergebnis :=
  if inZone abstand then
    match beeintraechtigt with
    | nein => .zustimmungErteilbar
    | ja => .keineZustimmungspflicht
    | offen => .offen
  else .keineZustimmungNoetig

/-- Lage des Grundstücks für den Anrainerbereich (§ 2 Z 12). -/
inductive Lage where
  | ortsgebiet
  | ausserhalb
  deriving DecidableEq, Repr

/-- § 2 Z 12: Breite des Anrainerbereichs in Zentimetern. Bei Landesstraßen außerhalb des Ortsgebiets 50 m, sonst 25 m. -/
def anrainerBreite (lage : Lage) (landesstrasse : Bool) : Nat :=
  match lage, landesstrasse with
  | .ausserhalb, true => 5000
  | _, _ => 2500

/-- § 2 Z 12: ist ein Grundstück mit Abstand `abstand` (Zentimeter) Anrainer (Lesart: innerhalb des Bereichs ≤ Breite)? -/
def istAnrainer (lage : Lage) (landesstrasse : Bool) (abstand : Nat) : Bool :=
  decide (abstand ≤ anrainerBreite lage landesstrasse)

/-! ## Sätze -/

/-- **Satz (Zonengrenze, § 18 Abs 1):** In 8,00 m Abstand ist die Zustimmung nötig, in 8,01 m nicht. -/
theorem zone_grenze : zustimmungNoetig 800 = true ∧ zustimmungNoetig 801 = false := by
  decide

/-- **Satz (Zone nach innen):** Wer näher an der Straße baut als eine Anlage in der Zone, liegt ebenfalls in der Zone. -/
theorem zone_nach_innen (a b : Nat) (h : a ≤ b) (hb : inZone b = true) : inZone a = true := by
  unfold inZone zonenTiefe at *
  simp only [decide_eq_true_eq] at *
  omega

/-- **Satz (Zustimmung nach der Wertung):** In der Zone ist die Zustimmung zu erteilen, wenn die Beeinträchtigung
    ausgeschlossen ist (Wortlaut). Bei festgestellter Beeinträchtigung greift nur die Pflicht zur Zustimmung nicht (kein
    Umkehrschluss auf „zu versagen“), bei offener Wertung bleibt das Ergebnis offen. -/
theorem zustimmung_beeintraechtigt_nicht (a : Nat) (ha : inZone a = true) :
    pruefe a nein = .zustimmungErteilbar ∧ pruefe a ja = .keineZustimmungspflicht ∧ pruefe a offen = .offen := by
  unfold pruefe
  simp [ha]

/-- **Satz (Offen-Ausgang monoton und exakt, `Grundlagen.WertungSchnittstelle`):** Bei festem Abstand ist `pruefe` in der Wertung
    monoton (eine entschiedene Antwort bleibt, wenn die Wertung entschieden wird) und exakt (offen nur in der Zone bei offener
    Wertung, und dann gehen die beiden Entscheidungen der Wertung verschieden aus). -/
theorem pruefe_monoton_exakt (a : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (pruefe a) ∧ Exakt (pruefe a) := by
  letI := Verfeinerbar.flach Ergebnis.offen
  by_cases h : inZone a = true
  · exact flach_monoton_exakt Ergebnis.offen (fun w : Wertung => w) (fun _ => .keineZustimmungspflicht)
      (fun _ => .zustimmungErteilbar) (fun w => by cases w <;> simp [pruefe, h]) (fun _ _ hw => hw) exakt_wertung
      (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
  · have hc : ∀ w, pruefe a w = .keineZustimmungNoetig := fun w => by simp [pruefe, h]
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show pruefe a w ≠ Ergebnis.offen
    rw [hc w]; decide

/-- **Satz (Anrainer, § 2 Z 12):** Bei einer Landesstraße außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m,
    bei einer Gemeindestraße im Ortsgebiet und bei einer anderen Straße außerhalb des Ortsgebiets nur bis 25 m (je die Grenze
    und ein Zentimeter darüber). -/
theorem anrainer_landesstrasse_ausserorts :
    istAnrainer .ausserhalb true 5000 = true ∧ istAnrainer .ausserhalb true 5001 = false ∧
      istAnrainer .ortsgebiet false 2500 = true ∧ istAnrainer .ortsgebiet false 2501 = false ∧
      istAnrainer .ausserhalb false 2500 = true ∧ istAnrainer .ausserhalb false 2501 = false := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: ein Carport in 5 m Abstand braucht die Zustimmung, und sie ist zu erteilen, wenn die Benützbarkeit nicht leidet. -/
example : pruefe 500 .nein = .zustimmungErteilbar := by decide

/-- Beispiel: ein Zaun in 12 m Abstand liegt außerhalb der Zone. -/
example : pruefe 1200 .ja = .keineZustimmungNoetig := by decide

/-- Beispiel: eine Hecke in 8 m Abstand, deren Beeinträchtigung offen ist, bleibt offen. -/
example : pruefe 800 .offen = .offen := by decide

/-- Beispiel: Bei einer Hecke in 3 m Abstand, deren Beeinträchtigung festgestellt ist, greift die Pflicht zur Zustimmung nicht. -/
example : pruefe 300 .ja = .keineZustimmungspflicht := by decide

/-- Beispiel: Eine Anlage in 8,01 m Abstand braucht keine Zustimmung, auch wenn die Beeinträchtigung festgestellt wäre. -/
example : pruefe 801 .ja = .keineZustimmungNoetig := by decide

end AustrianLawLean.OoeStrG.Bauabstand
