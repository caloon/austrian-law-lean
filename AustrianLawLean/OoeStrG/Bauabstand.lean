import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Oö. Straßengesetz 1991: Zustimmung zu Bauwerken neben öffentlichen Straßen (§ 18 Abs 1, § 40a Abs 3 Z 3) und Anrainer (§ 2 Z 12)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 10000313,
Stammfassung LGBl. Nr. 84/1991, zuletzt geändert durch LGBl. Nr. 13/2024. Dokumentnummern der geltenden Fassung (jeweils die Bestimmung, gültig ab 1. 2. 2024 bzw. 1. 7. 2008):
§ 2 `LOO40024687`, § 18 `LOO40024696`, § 40a `LOO40008793` (Abs 3 Z 3).

Zitate:
* **§ 18 Abs 1:** „Soweit der Bebauungsplan nichts anderes festlegt, dürfen Bauwerke und sonstige Anlagen, wie lebende Zäune,
  Hecken, Park- und Lagerplätze, Teiche, Sand- und Schottergruben, an öffentlichen Straßen, ausgenommen Verkehrsflächen gemäß
  § 8 Abs. 2 Z 3, innerhalb eines Bereichs von acht Metern neben dem Straßenrand nur mit Zustimmung der Straßenverwaltung
  errichtet werden.“ „Eine solche Zustimmung ist auch bei Bauführungen über oder unter öffentlichen Straßen erforderlich.“ „Die Zustimmung ist zu erteilen, wenn dadurch die gefahrlose Benützbarkeit der Straße und Rücksichten
  auf künftige Straßenbaumaßnahmen nicht beeinträchtigt werden.“ „Wird die Zustimmung nicht oder nicht binnen einer Frist von
  sechs Wochen ab schriftlicher Antragstellung erteilt, entscheidet über die Zulässigkeit die Behörde mit Bescheid, erforderlichenfalls
  unter Vorschreibung von Auflagen, Bedingungen sowie Befristungen, wobei in diesem Verfahren der Straßenverwaltung Parteistellung
  zukommt.“
* **§ 18 Abs 2:** „Die Beseitigung von entgegen des Abs. 1 errichteten Bauwerken oder Anlagen ist dem Eigentümer über Antrag der
  Straßenverwaltung von der Behörde mit Bescheid aufzutragen.“
* **§ 2 Z 12:** „Anrainer: die Eigentümer jener Grundstücke, die innerhalb eines Bereichs von 25 m neben der öffentlichen Straße
  liegen; bei Verkehrsflächen des Landes außerhalb des Ortsgebiets darüber hinaus die Eigentümer jener Grundstücke, die innerhalb
  eines Bereichs von 50 m neben der öffentlichen Straße liegen;“
* **§ 2 Z 11 (Straßenrand):** „der äußere Rand des Straßengrabens, bei aufgedämmten Straßen der Böschungsfuß, bei im Gelände
  eingeschnittenen Straßen die obere Einschnittskante, in Ermangelung von Gräben und Böschungen der äußere Rand des
  Straßenbankettes; ist auch dieser nicht feststellbar, der äußere Rand der tatsächlich für den Verkehr benützten Fläche;“
* **§ 40a Abs 1** (Auszug): „Die gemäß § 4 des Bundesgesetzes über die Auflassung und Übertragung von Bundesstraßen (Artikel 5 des
  Bundesstraßen-Übertragungsgesetzes) dem Land übertragenen Straßenzüge in Oberösterreich, die bereits gebaut sind oder für die
  bereits rechtswirksame Verordnungen nach § 4 des Bundesstraßengesetzes 1971 bestehen, gelten als Landesstraßen im Sinn des § 8
  Abs. 1“
* **§ 40a Abs 3 Z 3** (für Landesstraßen nach Abs 1): „§ 18 gilt mit der Maßgabe, dass die Errichtung
  von Bauten und sonstigen Anlagen innerhalb eines Bereichs von 15 Metern neben dem Straßenrand nur mit Zustimmung der
  Straßenverwaltung zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Oberösterreich.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Judikatur des VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuche `Straßengesetz 1991 Bauwerke`, 15 Treffer;
die Normsuche „§ 18“ fand nichts. Ein Rechtssatz zu § 18 wurde nicht gefunden.

Gelesen im Volltext: VwGH 28. 9. 1999, 99/05/0137 (Erkenntnis; Beseitigungsauftrag nach § 18 Abs 2 für einen Zaun an einer
Gemeindestraße), ergangen zur Fassung LGBl. Nr. 82/1997, in der Satz 3 nur die gefahrlose Benützbarkeit nannte. Die Entscheidung
geht an drei Stellen über den Wortlaut hinaus (Entscheidungstext, kein Rechtssatz):
* Die Aufzählung der Anlagen in § 18 Abs 1 sei wegen des Wortes ‚wie‘ nicht taxativ; ein Maschendrahtzaun an Holzstehern sei lebenden
  Zäunen und Hecken unter einer Bedingung gleichzuhalten (Art der Beeinträchtigung). Das Modell setzt voraus, dass eine Anlage im
  Sinn des § 18 Abs 1 vorliegt.
* Weil die gefahrlose Benützbarkeit beeinträchtigt war, wäre nach dem Gerichtshof die Zustimmung ‚auch nicht zu erteilen‘ gewesen.
  Das Modell führt diese Lesart getrennt (`pruefeNachVwgh`, Satz `vwgh_lesart_unterschied`); die Hauptantwort `pruefe` folgt dem
  Wortlaut des geltenden Satzes 3, der nur sagt, wann die Zustimmung zu erteilen ist.
* Der Gerichtshof prüft eigens, dass kein Bebauungsplan den Abstand festlegt; das Modell führt den Bebauungsplan als Eingabe.

## Befunde

* **Die Zone ist 8 m breit, an übernommenen Bundesstraßen 15 m, und die Grenze gehört dazu (`zone_grenze`, `zone_grenze_40a`):**
  An einer übrigen öffentlichen Straße braucht eine Anlage in 8,00 m Abstand die Zustimmung, eine in 8,01 m nicht; an einer
  Landesstraße nach § 40a Abs 1 liegt die Grenze bei 15,00/15,01 m. Das ist eine Lesart: „innerhalb eines Bereichs von acht Metern“
  wird als Abstand ≤ 8 m gelesen. Abstände rechnet das Modell in ganzen Zentimetern. Legt ein Bebauungsplan etwas anderes fest,
  sagt das Modell nur „Bebauungsplan maßgeblich“; Radfahr-, Fußgänger- und Wanderwege (§ 8 Abs 2 Z 3) sind ausgenommen.
* **Die Zustimmung hängt an einer Wertung (`zustimmung_beeintraechtigt_nicht`):** Ob die gefahrlose Benützbarkeit oder
  künftige Straßenbaumaßnahmen beeinträchtigt werden, rechnet das Modell nicht aus. Ist die Beeinträchtigung ausgeschlossen, ist die
  Zustimmung zu erteilen (Wortlaut); ist sie offen, bleibt das Ergebnis offen. Ist die Beeinträchtigung festgestellt, sagt die
  Hauptantwort nur, dass die Pflicht zur Zustimmung nach Satz 3 nicht greift (`keineZustimmungspflicht`); Satz 5 gibt die
  Entscheidung über die Zulässigkeit dann der Behörde. Nach VwGH 99/05/0137 (ältere Fassung) wäre die Zustimmung dann nicht zu
  erteilen (`pruefeNachVwgh`). Der Ausgang ist monoton und exakt in der Wertung (`pruefe_monoton_exakt`).
* **Innen nach außen (`zone_nach_innen`):** Liegt eine Anlage in der Zone, liegt jede nähere Anlage ebenfalls in der Zone.
* **Anrainer nach Straßenart (`anrainer_landesstrasse_ausserorts`):** Der Anrainerbereich ist bei Verkehrsflächen des Landes
  (Landesstraßen und Radhauptrouten, § 8 Abs 1) außerhalb des Ortsgebiets 50 m, sonst 25 m (§ 2 Z 12; Lesart: die Grenze gehört
  dazu; Satz prüft 25,00/25,01 m und 50,00/50,01 m). Eigentümereigenschaft ist nicht modelliert: der Bereich betrifft die
  Eigentümer der Grundstücke.

## Nicht modelliert

* **§ 18 Abs 1 Satz 2 (Bauführungen über oder unter öffentlichen Straßen):** Die Zustimmungspflicht gilt auch dort; das Modell
  rechnet nur mit dem Abstand neben dem Straßenrand.
* **Merkmale der Wertung:** Gefahrlose Benützbarkeit und Rücksichten auf künftige Straßenbaumaßnahmen stehen in einer Wertung
  `beeintraechtigt` (ja, wenn mindestens eines beeinträchtigt wird); getrennt sind sie nicht modelliert.
* **Welche Straße unter § 40a Abs 1 oder § 8 Abs 2 Z 3 fällt und was ein Bebauungsplan festlegt:** Tatsachen, die das Modell als
  Eingabe nimmt (`Strasse`, ‚bebauungsplanAnders‘); was der Bebauungsplan stattdessen festlegt, rechnet es nicht.
* **§ 18 Abs 1 Satz 4 und 5 (Vertrag, Frist von sechs Wochen, Bescheid):** Wird die Zustimmung nicht oder nicht binnen sechs Wochen
  erteilt, entscheidet die Behörde über die Zulässigkeit; das Modell sagt darüber nichts.
* **§ 18 Abs 3 (Bestand):** Bauwerke, die nach früherem Recht rechtmäßig errichtet wurden, bleiben unberührt; nicht prüfbar ohne Baugeschichte.
* **§ 19 (Bäume und benachbarte Waldungen) und § 21 (sonstige Anrainerverpflichtungen):** weitere Pflichten neben Straßen, nicht modelliert.
* **Bauordnung und Baurecht des Landes:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

-- Modultabelle: §§ 2, 18, 40a Oö. StrG 1991, VwGH 99/05/0137 | `zone_grenze`, `zone_grenze_40a`, `zustimmung_beeintraechtigt_nicht`, `vwgh_lesart_unterschied`, `pruefe_monoton_exakt`, `anrainer_landesstrasse_ausserorts`

namespace AustrianLawLean.OoeStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der öffentlichen Straße für § 18 Abs 1. -/
inductive Strasse where
  /-- Öffentliche Straße, die weder unter § 40a Abs 1 noch unter § 8 Abs 2 Z 3 fällt. -/
  | uebrige
  /-- Landesstraße nach § 40a Abs 1 (übertragener Straßenzug einer früheren Bundesstraße); § 40a Abs 3 Z 3: 15 m. -/
  | nach40a
  /-- Verkehrsfläche nach § 8 Abs 2 Z 3 (Radfahr-, Fußgänger- oder Wanderweg): von § 18 Abs 1 ausgenommen. -/
  | ausgenommen8Abs2Z3
  deriving DecidableEq, Repr

/-- Zonentiefe in Zentimetern: § 18 Abs 1 „innerhalb eines Bereichs von acht Metern neben dem Straßenrand“, § 40a Abs 3 Z 3
    „innerhalb eines Bereichs von 15 Metern“. `none`: § 18 Abs 1 erfasst die Straße nicht. Alle Abstände des Moduls sind ganze
    Zentimeter vom Straßenrand (§ 2 Z 11). -/
def zonenTiefe : Strasse → Option Nat
  | .uebrige => some 800
  | .nach40a => some 1500
  | .ausgenommen8Abs2Z3 => none

/-- Lesart: „innerhalb eines Bereichs von … Metern“ umfasst den Abstand der Grenze selbst (Abstand ≤ Zonentiefe). -/
def inZone (s : Strasse) (abstand : Nat) : Bool :=
  match zonenTiefe s with
  | some z => decide (abstand ≤ z)
  | none => false

/-- Ergebnis für eine Anlage neben einer öffentlichen Straße nach § 18 Abs 1. -/
inductive Ergebnis where
  /-- Ein Bebauungsplan legt etwas anderes fest („Soweit der Bebauungsplan nichts anderes festlegt“); nicht modelliert. -/
  | bebauungsplanMassgeblich
  /-- Verkehrsfläche nach § 8 Abs 2 Z 3: § 18 Abs 1 ist nicht anzuwenden. -/
  | ausgenommen
  /-- Außerhalb der Zone: § 18 Abs 1 verlangt keine Zustimmung. -/
  | keineZustimmungNoetig
  /-- In der Zone; die Zustimmung ist nach Satz 3 zu erteilen. -/
  | zustimmungZuErteilen
  /-- In der Zone; eine Beeinträchtigung ist festgestellt, die Pflicht zur Zustimmung nach Satz 3 greift nicht. Ob die
      Straßenverwaltung trotzdem zustimmt und wie die Behörde nach Satz 5 entscheidet, sagt die Hauptantwort nicht. -/
  | keineZustimmungspflicht
  /-- Nur `pruefeNachVwgh`: In der Zone, Beeinträchtigung festgestellt, die Zustimmung ist nicht zu erteilen (VwGH 99/05/0137). -/
  | zustimmungNichtZuErteilen
  /-- In der Zone; ob die Zustimmung zu erteilen ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 18 Abs 1 Satz 1 (mit § 40a Abs 3 Z 3): die Zustimmung der Straßenverwaltung ist nötig (ohne abweichenden Bebauungsplan). -/
def zustimmungNoetig (s : Strasse) (abstand : Nat) : Bool := inZone s abstand

/-- § 18 Abs 1 Satz 1 ohne die Wertung: `some e` ist das Ergebnis, das schon aus Bebauungsplan, Straße und Abstand folgt;
    `none` heißt, die Anlage liegt in der Zone und es kommt auf die Wertung des Satzes 3 an. -/
def ohneWertung (s : Strasse) (bebauungsplanAnders : Bool) (abstand : Nat) : Option Ergebnis :=
  if bebauungsplanAnders then some .bebauungsplanMassgeblich
  else match zonenTiefe s with
    | none => some .ausgenommen
    | some z => if decide (abstand ≤ z) then none else some .keineZustimmungNoetig

/-- § 18 Abs 1 Satz 1 und 3. ‚bebauungsplanAnders‘: ein Bebauungsplan legt für die Stelle etwas anderes fest (Tatsache).
    `beeintraechtigt` ist die Wertung, ob die gefahrlose Benützbarkeit der Straße oder Rücksichten auf künftige
    Straßenbaumaßnahmen beeinträchtigt werden. Die Zustimmung ist zu erteilen, wenn das nicht der Fall ist. -/
def pruefe (s : Strasse) (bebauungsplanAnders : Bool) (abstand : Nat) (beeintraechtigt : Wertung) : Ergebnis :=
  match ohneWertung s bebauungsplanAnders abstand with
  | some e => e
  | none =>
    match beeintraechtigt with
    | nein => .zustimmungZuErteilen
    | ja => .keineZustimmungspflicht
    | offen => .offen

/-- Lesart nach VwGH 28. 9. 1999, 99/05/0137 (zur Fassung LGBl. Nr. 82/1997): Bei festgestellter Beeinträchtigung ist die Zustimmung
    nicht zu erteilen. Sonst wie `pruefe`. -/
def pruefeNachVwgh (s : Strasse) (bebauungsplanAnders : Bool) (abstand : Nat) (beeintraechtigt : Wertung) : Ergebnis :=
  match pruefe s bebauungsplanAnders abstand beeintraechtigt with
  | .keineZustimmungspflicht => .zustimmungNichtZuErteilen
  | e => e

/-- Lage der Verkehrsfläche für den Anrainerbereich (§ 2 Z 12 „außerhalb des Ortsgebiets“ bezieht sich auf die Verkehrsfläche). -/
inductive Lage where
  | ortsgebiet
  | ausserhalb
  deriving DecidableEq, Repr

/-- § 2 Z 12: Breite des Anrainerbereichs in Zentimetern. Bei Verkehrsflächen des Landes (§ 8 Abs 1: Landesstraßen und
    Radhauptrouten) außerhalb des Ortsgebiets 50 m, sonst 25 m. -/
def anrainerBreite (lage : Lage) (verkehrsflaecheDesLandes : Bool) : Nat :=
  match lage, verkehrsflaecheDesLandes with
  | .ausserhalb, true => 5000
  | _, _ => 2500

/-- § 2 Z 12: ist ein Grundstück mit Abstand `abstand` (Zentimeter) Anrainer (Lesart: innerhalb des Bereichs ≤ Breite)? -/
def istAnrainer (lage : Lage) (verkehrsflaecheDesLandes : Bool) (abstand : Nat) : Bool :=
  decide (abstand ≤ anrainerBreite lage verkehrsflaecheDesLandes)

/-! ## Sätze -/

/-- **Satz (Zonengrenze, § 18 Abs 1):** An einer übrigen öffentlichen Straße ist in 8,00 m Abstand die Zustimmung nötig, in 8,01 m
    nicht. -/
theorem zone_grenze : zustimmungNoetig .uebrige 800 = true ∧ zustimmungNoetig .uebrige 801 = false := by
  decide

/-- **Satz (Zonengrenze, § 40a Abs 3 Z 3):** An einer Landesstraße nach § 40a Abs 1 ist in 15,00 m Abstand die Zustimmung nötig, in
    15,01 m nicht; in 12 m also anders als an einer übrigen Straße. -/
theorem zone_grenze_40a : zustimmungNoetig .nach40a 1500 = true ∧ zustimmungNoetig .nach40a 1501 = false ∧
    zustimmungNoetig .nach40a 1200 = true ∧ zustimmungNoetig .uebrige 1200 = false := by
  decide

/-- **Satz (Zone nach innen):** Wer an derselben Straße näher baut als eine Anlage in der Zone, liegt ebenfalls in der Zone. -/
theorem zone_nach_innen (s : Strasse) (a b : Nat) (h : a ≤ b) (hb : inZone s b = true) : inZone s a = true := by
  cases s <;> simp only [inZone, zonenTiefe, decide_eq_true_eq] at * <;> omega

/-- **Satz (Zustimmung nach der Wertung):** In der Zone (ohne abweichenden Bebauungsplan) ist die Zustimmung zu erteilen, wenn die
    Beeinträchtigung ausgeschlossen ist (Wortlaut). Bei festgestellter Beeinträchtigung greift nur die Pflicht zur Zustimmung nicht,
    bei offener Wertung bleibt das Ergebnis offen. -/
theorem zustimmung_beeintraechtigt_nicht (s : Strasse) (a : Nat) (ha : inZone s a = true) :
    pruefe s false a nein = .zustimmungZuErteilen ∧ pruefe s false a ja = .keineZustimmungspflicht ∧
      pruefe s false a offen = .offen := by
  cases s <;> simp_all [pruefe, ohneWertung, inZone, zonenTiefe]

/-- **Satz (Lesart des VwGH, Unterschied):** Bei festgestellter Beeinträchtigung in der Zone sagt der Wortlaut nur, dass die Pflicht
    zur Zustimmung nicht greift; nach VwGH 99/05/0137 ist die Zustimmung dann nicht zu erteilen. Sonst gehen beide gleich aus. -/
theorem vwgh_lesart_unterschied :
    pruefe .uebrige false 300 ja = .keineZustimmungspflicht ∧
      pruefeNachVwgh .uebrige false 300 ja = .zustimmungNichtZuErteilen ∧
      pruefeNachVwgh .uebrige false 300 nein = pruefe .uebrige false 300 nein ∧
      pruefeNachVwgh .uebrige false 900 ja = pruefe .uebrige false 900 ja := by
  decide

/-- Hilfssatz: Was ohne die Wertung feststeht, ist nie der Offen-Ausgang. -/
theorem ohneWertung_nicht_offen (s : Strasse) (bp : Bool) (a : Nat) : ohneWertung s bp a ≠ some .offen := by
  cases bp <;> cases s <;> simp only [ohneWertung, zonenTiefe] <;> (repeat' split) <;> simp

/-- **Satz (Offen-Ausgang monoton und exakt, `Grundlagen.WertungSchnittstelle`):** Bei festen Tatsachen ist `pruefe` in der Wertung
    monoton (eine entschiedene Antwort bleibt, wenn die Wertung entschieden wird) und exakt (offen nur in der Zone bei offener
    Wertung, und dann gehen die beiden Entscheidungen der Wertung verschieden aus). -/
theorem pruefe_monoton_exakt (s : Strasse) (bp : Bool) (a : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (pruefe s bp a) ∧ Exakt (pruefe s bp a) := by
  cases h : ohneWertung s bp a with
  | none =>
    exact flach_monoton_exakt Ergebnis.offen (fun w : Wertung => w) (fun _ => .keineZustimmungspflicht)
      (fun _ => .zustimmungZuErteilen) (fun w => by cases w <;> simp [pruefe, h]) (fun _ _ hw => hw) exakt_wertung
      (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
  | some e =>
    have hc : ∀ w, pruefe s bp a w = e := fun w => by simp [pruefe, h]
    have he : e ≠ .offen := fun he => ohneWertung_nicht_offen s bp a (by rw [h, he])
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show pruefe s bp a w ≠ Ergebnis.offen
    rw [hc w]; exact he

/-- **Satz (Anrainer, § 2 Z 12):** Bei einer Verkehrsfläche des Landes außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m,
    bei einer Gemeindestraße im Ortsgebiet und bei einer anderen Straße außerhalb des Ortsgebiets nur bis 25 m (je die Grenze und
    ein Zentimeter darüber). -/
theorem anrainer_landesstrasse_ausserorts :
    istAnrainer .ausserhalb true 5000 = true ∧ istAnrainer .ausserhalb true 5001 = false ∧
      istAnrainer .ortsgebiet false 2500 = true ∧ istAnrainer .ortsgebiet false 2501 = false ∧
      istAnrainer .ausserhalb false 2500 = true ∧ istAnrainer .ausserhalb false 2501 = false ∧
      istAnrainer .ortsgebiet true 2501 = false := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: ein Carport in 5 m Abstand braucht die Zustimmung, und sie ist zu erteilen, wenn die Straße nicht beeinträchtigt wird. -/
example : pruefe .uebrige false 500 .nein = .zustimmungZuErteilen := by decide

/-- Beispiel: ein Zaun in 12 m Abstand von einer übrigen Straße liegt außerhalb der Zone. -/
example : pruefe .uebrige false 1200 .ja = .keineZustimmungNoetig := by decide

/-- Beispiel: eine Hecke in 8 m Abstand, deren Beeinträchtigung offen ist, bleibt offen. -/
example : pruefe .uebrige false 800 .offen = .offen := by decide

/-- Beispiel: Ein Zaun in 12 m Abstand von einer Landesstraße nach § 40a Abs 1 liegt in der 15-m-Zone. -/
example : pruefe .nach40a false 1200 .nein = .zustimmungZuErteilen := by decide

/-- Beispiel: Ein Bebauungsplan, der etwas anderes festlegt, geht vor. -/
example : pruefe .uebrige true 300 .ja = .bebauungsplanMassgeblich := by decide

/-- Beispiel: Ein Radfahrweg (§ 8 Abs 2 Z 3) ist von § 18 Abs 1 ausgenommen. -/
example : pruefe .ausgenommen8Abs2Z3 false 100 .ja = .ausgenommen := by decide

/-- Beispiel: Eine Anlage in 8,01 m Abstand braucht keine Zustimmung, auch wenn die Beeinträchtigung festgestellt wäre. -/
example : pruefe .uebrige false 801 .ja = .keineZustimmungNoetig := by decide

end AustrianLawLean.OoeStrG.Bauabstand
