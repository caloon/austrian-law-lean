import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964 (LStVG): Bauliche Anlagen und Einfriedungen an Straßen (§ 24 Abs 1)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000068,
Stammfassung LGBl. Nr. 154/1964, zuletzt geändert durch LGBl. Nr. 68/2025. Dokumentnummern der geltenden Fassung:
§ 24 `LST40000930` (gültig ab 5. 7. 2008), § 7 `LST40028092` (gültig ab 17. 7. 2021; Abkürzung „LStVG. 1964“).

Zitate:
* **§ 24 Abs 1 Z 2 (Tabelle):** „Innerhalb der angeführten Grenzen dürfen folgende Maßnahmen nicht vorgenommen werden:“ Für
  „Errichtung von und Zubau an baulichen Anlagen sowie Veränderungen des natürlichen Geländes“: Grenze bei Landesstraßen 15 m,
  bei Gemeindestraßen 5 m; für „Errichtung und Änderung von Einfriedungen, ausgenommen Zäune, welche die Ablagerung von Schnee
  nicht behindern“: bei Landesstraßen 5 m, bei Gemeindestraßen 2 m.
* **§ 24 Abs 1 Z 3:** „Die zuständige Straßenverwaltung hat auf Antrag Ausnahmen von den in Z 1 und 2 enthaltenen Vorschriften zuzustimmen,
  soweit dadurch Rücksichten auf den Bestand der Straßenanlagen, die Verkehrssicherheit und Rücksichten auf die künftige
  Verkehrsentwicklung nicht beeinträchtigt werden.“
* **§ 24 Abs 1 Z 4:** „Wird die Zustimmung nicht binnen sechs Wochen nach Einlagen des Antrages erteilt, so entscheidet auf Antrag die
  Landesregierung bzw. die Gemeinde über die Ausnahmebewilligung.“
* **§ 24 Abs 2:** „Die Entfernung der im Abs. 1 genannten Zonen ist zu messen: 1. vom äußeren Rand des Straßengrabens, 2. bei
  aufgedämmten Straßen vom Böschungsfuß, 3. bei im Gelände eingeschnittenen Straßen von der oberen Einschnittböschungskante,
  4. in Ermangelung von Gräben und Böschungen von der äußeren Begrenzungslinie der Straßenbankette.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Steiermark.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuchen `LStVG Straßengrenze` (5 Treffer)
und `Landes-Straßenverwaltungsgesetz Baufluchtlinie` (2 Treffer, andere Länder). Keine Entscheidung zu § 24 LStVG gefunden;
VwGH 2006/06/0230 betrifft die Straßengrenze, nennt aber § 24 nicht. Alles Folgende stützt sich allein auf den Wortlaut.

## Befunde

* **Bei Landesstraßen ist die Zone tiefer als bei Gemeindestraßen (`bauten_landes_15`):** Für Bauten und
  Geländeveränderungen 15 m gegenüber 5 m (dreimal so tief); für Einfriedungen 5 m gegenüber 2 m (zweieinhalbmal so tief). Die Grenze gehört zur Zone (Lesart:
  „innerhalb der angeführten Grenzen“ als Abstand ≤ Grenze; der Satz prüft je die Grenze und einen Zentimeter darüber). Abstände
  rechnet das Modell in ganzen Zentimetern.
* **Zäune, die den Schnee nicht stauen, fallen aus der Einfriedungsregel (`schneezaun_frei`):** Die Zeile für Einfriedungen nimmt sie
  aus. Ob sie als bauliche Anlagen unter die erste Zeile fallen, sagt der Wortlaut nicht ausdrücklich; das Modell sagt „nicht
  geregelt“ und nicht „zulässig“.
* **Die Ausnahme hängt an einer Wertung (Parameter `ausnahme` von `pruefe`, Beispiel unten):** Die Straßenverwaltung „hat … zuzustimmen“,
  soweit die Rücksichten nicht beeinträchtigt werden; ob das so ist, rechnet das Modell nicht aus. Dass bei Beeinträchtigung die
  Maßnahme zu unterbleiben hat (`nichtVorzunehmen`), folgt aus Z 2 ohne Ausnahme. Offen ist das Ergebnis nur innerhalb der Grenze
  bei offener Wertung (`pruefe_monoton_exakt`).
* **Gemessen wird vom äußeren Rand der Straßenanlage (Hinweis, nicht modelliert):** § 24 Abs 2 misst vom Grabenrand, Böschungsfuß,
  der Einschnittkante oder dem Bankettrand; das Modell nimmt die Zahl als Abstand von diesem Punkt. Die anderen drei Länder messen
  im Kern ebenso (Oö. StrG 1991 § 2 Z 11, K-StrG 2017 § 7 Abs 3, Tiroler Straßengesetz § 49 Abs 3); sie weichen nur in der letzten
  Stufe ab (Oberösterreich: notfalls die tatsächlich befahrene Fläche, Kärnten: auch Gehsteig oder Gehweg).

## Nicht modelliert

* **Baufluchtlinie (§ 24 Abs 1 Z 1):** Sie gilt nur an Durchzugsstrecken und nur, soweit sie festgesetzt ist; das Modell kennt keine
  Festsetzung.
* **Straßenbegriffe (§ 7 Abs 1):** welche Straße Landesstraße oder Gemeindestraße ist, ist eine Tatsachenfrage; das Modell nimmt die
  Art der Straße als Eingabe.
* **§ 24 Abs 1 Z 4 (Ersatzentscheidung der Landesregierung bzw. Gemeinde nach sechs Wochen):** nur der Wortlaut; ohne Ausnahme bleibt das Modell bei „nicht vorzunehmen“.
* **Straßengattungen (§ 7):** Eisenbahn-Zufahrtstraßen, Konkurrenzstraßen, Interessentenwege u. Ä. kennt das Modell nicht; es unterscheidet nur Landes- und Gemeindestraßen.
* **§ 24 Abs 3 (Beseitigung auf Kosten des Verursachers)** und **§ 24 Abs 1 Z 5** (straßenpolizeiliche Vorschriften bleiben unberührt).
* **Die Bauordnung der Steiermark:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

-- Modultabelle: § 24 LStVG 1964 | `bauten_landes_15`, `schneezaun_frei`, `zone_nach_innen`, `pruefe_monoton_exakt`

namespace AustrianLawLean.StmkStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der Straße nach § 24 Abs 1 Z 2: Landesstraße oder Gemeindestraße. -/
inductive Strasse where
  | landesstrasse
  | gemeindestrasse
  deriving DecidableEq, Repr

/-- Art der Anlage nach § 24 Abs 1 Z 2. `schneezaun` ist ein Zaun, der die Ablagerung von Schnee nicht behindert. -/
inductive Anlage where
  /-- Errichtung von und Zubau an baulichen Anlagen sowie Veränderung des natürlichen Geländes. -/
  | bauwerk
  /-- Einfriedungen, ohne Zäune, die die Ablagerung von Schnee nicht behindern. -/
  | einfriedung
  /-- Zaun, der die Ablagerung von Schnee nicht behindert (von der Zeile für Einfriedungen ausgenommen; ob die Zeile für bauliche
      Anlagen ihn erfasst, entscheidet das Modell nicht). -/
  | schneezaun
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 2: Grenze in Zentimetern (alle Abstände des Moduls sind ganze Zentimeter, gemessen nach § 24 Abs 2). `none`: die
    Tabelle nennt für diese Kombination keine Grenze. -/
def grenze : Strasse → Anlage → Option Nat
  | .landesstrasse, .bauwerk => some 1500
  | .gemeindestrasse, .bauwerk => some 500
  | .landesstrasse, .einfriedung => some 500
  | .gemeindestrasse, .einfriedung => some 200
  | _, .schneezaun => none

/-- Ergebnis für eine Anlage nach § 24 Abs 1 Z 1 und 2. -/
inductive Ergebnis where
  /-- Außerhalb der Grenze: die Tabelle verbietet die Maßnahme nicht. -/
  | ausserhalbGrenze
  /-- Innerhalb der Grenze; die Ausnahme ist zuzustimmen, weil die Rücksichten nicht beeinträchtigt werden (Wertung ja;
      Z 3 sagt „hat … zuzustimmen“, kein Ermessen). -/
  | ausnahmeZuzustimmen
  /-- Innerhalb der Grenze, ohne Ausnahme: nicht vorzunehmen (Wertung nein). -/
  | nichtVorzunehmen
  /-- Innerhalb der Grenze, Ausnahme offen. -/
  | offen
  /-- Die Tabelle nennt für diese Anlage keine eigene Grenze (Schneezaun): nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 24 Abs 1 Z 2 und Z 3. `ausnahme` ist die Wertung, ob die Straßenverwaltung zustimmt (Rücksichten auf Bestand,
    Verkehrssicherheit und künftige Verkehrsentwicklung nicht beeinträchtigt). -/
def pruefe (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (ausnahme : Wertung) : Ergebnis :=
  match grenze strasse anlage with
  | none => .nichtGeregelt
  | some g =>
    if decide (abstand ≤ g) then
      match ausnahme with
      | ja => .ausnahmeZuzustimmen
      | nein => .nichtVorzunehmen
      | offen => .offen
    else .ausserhalbGrenze

/-! ## Sätze -/

/-- **Satz (Grenzen bei Landesstraßen, § 24 Abs 1 Z 2):** Für Bauten gilt bei Landesstraßen 15 m, bei Gemeindestraßen 5 m; für
    Einfriedungen 5 m bei Landesstraßen und 2 m bei Gemeindestraßen. Die Grenze gehört zur Zone. -/
theorem bauten_landes_15 :
    pruefe .landesstrasse .bauwerk 1500 nein = .nichtVorzunehmen ∧ pruefe .landesstrasse .bauwerk 1501 nein = .ausserhalbGrenze ∧
      pruefe .gemeindestrasse .bauwerk 500 nein = .nichtVorzunehmen ∧ pruefe .gemeindestrasse .bauwerk 501 nein = .ausserhalbGrenze ∧
      pruefe .landesstrasse .einfriedung 500 nein = .nichtVorzunehmen ∧ pruefe .landesstrasse .einfriedung 501 nein = .ausserhalbGrenze ∧
      pruefe .gemeindestrasse .einfriedung 200 nein = .nichtVorzunehmen ∧ pruefe .gemeindestrasse .einfriedung 201 nein = .ausserhalbGrenze := by
  decide

/-- **Satz (Schneezaun, § 24 Abs 1 Z 2):** Ein Zaun, der die Ablagerung von Schnee nicht behindert, fällt aus der Einfriedungsregel;
    das Modell ordnet ihn keiner anderen Zeile zu, das Ergebnis ist „nicht geregelt“, nie „zulässig“, auch mit Zustimmung. -/
theorem schneezaun_frei : pruefe .landesstrasse .schneezaun 0 nein = .nichtGeregelt ∧
    pruefe .gemeindestrasse .schneezaun 100 ja = .nichtGeregelt := by
  decide

/-- **Satz (Zone nach innen):** Liegt eine Baute in der Zone, liegt jede nähere ebenfalls in der Zone (bei gleicher Wertung der
    Ausnahme). -/
theorem zone_nach_innen (s : Strasse) (a b : Nat) (h : a ≤ b) (w : Wertung)
    (hz : pruefe s .bauwerk b w ≠ .ausserhalbGrenze) :
    pruefe s .bauwerk a w ≠ .ausserhalbGrenze := by
  cases s <;> cases w <;> simp only [pruefe, grenze, ne_eq] at hz ⊢ <;> split at hz <;> split <;> simp_all <;> omega

/-- **Satz (Offen-Ausgang, § 24 Abs 1 Z 2 und 3):** Bei fester Straße, Anlage und festem Abstand ist `pruefe` in der Wertung monoton
    und exakt: offen nur innerhalb einer Grenze der Tabelle bei offener Wertung. -/
theorem pruefe_monoton_exakt (s : Strasse) (a : Anlage) (abstand : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (pruefe s a abstand) ∧ Exakt (pruefe s a abstand) := by
  cases hg : grenze s a with
  | none =>
    have hc : ∀ w, pruefe s a abstand w = .nichtGeregelt := fun w => by simp [pruefe, hg]
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show pruefe s a abstand w ≠ Ergebnis.offen
    rw [hc w]; decide
  | some g =>
    by_cases h : abstand ≤ g
    · exact flach_monoton_exakt Ergebnis.offen (fun w : Wertung => w) (fun _ => .ausnahmeZuzustimmen)
        (fun _ => .nichtVorzunehmen) (fun w => by cases w <;> simp [pruefe, hg, h]) (fun _ _ hw => hw) exakt_wertung
        (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
    · have hc : ∀ w, pruefe s a abstand w = .ausserhalbGrenze := fun w => by simp [pruefe, hg, h]
      refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
      show pruefe s a abstand w ≠ Ergebnis.offen
      rw [hc w]; decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Eine Garage an einer Landesstraße in 12 m Abstand darf ohne Ausnahme nicht errichtet werden. -/
example : pruefe .landesstrasse .bauwerk 1200 nein = .nichtVorzunehmen := by decide

/-- Beispiel: Ein Carport an einer Gemeindestraße in 6 m Abstand liegt außerhalb der Grenze. -/
example : pruefe .gemeindestrasse .bauwerk 600 ja = .ausserhalbGrenze := by decide

/-- Beispiel: Eine Einfriedung an einer Gemeindestraße in 2 m Abstand liegt innerhalb der Grenze; die Ausnahme ist offen. -/
example : pruefe .gemeindestrasse .einfriedung 200 offen = .offen := by decide

/-- Beispiel: Eine Ausnahme ist zuzustimmen, wenn die Straßenverwaltung die Rücksichten als nicht beeinträchtigt sieht. -/
example : pruefe .landesstrasse .bauwerk 1000 ja = .ausnahmeZuzustimmen := by decide

end AustrianLawLean.StmkStrG.Bauabstand
