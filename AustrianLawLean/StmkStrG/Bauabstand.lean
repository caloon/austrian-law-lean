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

Abgefragt am 16. 12. 2026 (VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuchen `LStVG Straßengrenze` (5 Treffer) und
`Landes-Straßenverwaltungsgesetz Baufluchtlinie` (2 Treffer, andere Länder). Keine Entscheidung zu § 24 LStVG gefunden;
VwGH 2006/06/0230 betrifft die Straßengrenze, nennt aber § 24 nicht. Alles Folgende stützt sich allein auf den Wortlaut.

## Befunde

* **Bei Landesstraßen ist die Zone tiefer als bei Gemeindestraßen (`bauten_landes_15`):** Für Bauten und
  Geländeveränderungen 15 m gegenüber 5 m (dreimal so tief); für Einfriedungen 5 m gegenüber 2 m (zweieinhalbmal so tief). Die
  Grenze gehört zur Zone (Lesart: „innerhalb der angeführten Grenzen“ als Abstand ≤ Grenze; der Satz prüft je die Grenze und einen
  Zentimeter darüber). Abstände rechnet das Modell in ganzen Zentimetern.
* **Einfriedungen nur nach ihrer Zeile (Lesart, `einfriedung_eigene_zeile`):** Eine Einfriedung, die zugleich bauliche Anlage ist
  (etwa eine Mauer), beurteilt das Modell nur nach der Zeile für Einfriedungen (5 m bzw. 2 m), nicht nach der für bauliche Anlagen
  (15 m bzw. 5 m): Die besondere Zeile ginge sonst ins Leere. Der Wortlaut sagt das nicht ausdrücklich.
* **Zäune, die den Schnee nicht stauen, fallen aus der Einfriedungsregel (`schneezaun_lesart`):** Die Zeile für Einfriedungen nimmt
  sie aus. Ob sie als bauliche Anlagen unter die erste Zeile fallen oder gar keiner Grenze unterliegen, sagt der Wortlaut nicht;
  innerhalb der Grenze für bauliche Anlagen ist das Ergebnis deshalb `lesartOffen`, außerhalb liegen sie unter beiden Lesarten
  außerhalb jeder Grenze.
* **Die Ausnahme hängt an einer Wertung (Parameter ‚nichtBeeintraechtigt‘ von `pruefe`):** Die Straßenverwaltung „hat …
  zuzustimmen“, soweit die Rücksichten nicht beeinträchtigt werden; ob das so ist, rechnet das Modell nicht aus (`ja`: nicht
  beeinträchtigt, Ergebnis „Ausnahme zuzustimmen“). Ist die Beeinträchtigung festgestellt, sagt das Modell nur, dass das Verbot der
  Z 2 gilt und keine Pflicht zur Zustimmung besteht (`keineAusnahmepflicht`), nicht, dass eine Ausnahme unzulässig wäre (VwGH 28. 9.
  1999, 99/05/0137 hielt bei der gleich gebauten oberösterreichischen Regel die Zustimmung dann für nicht zu erteilen; hier nur als
  Analogie). Offen ist das Ergebnis in der Wertung nur innerhalb der Grenze bei offener Wertung (`pruefe_monoton_exakt`).
* **Gemessen wird vom äußeren Rand der Straßenanlage (Hinweis, nicht modelliert):** § 24 Abs 2 misst vom Grabenrand, Böschungsfuß,
  der Einschnittkante oder dem Bankettrand; das Modell nimmt die Zahl als Abstand von diesem Punkt. Die anderen drei Länder messen
  im Kern ebenso (Oö. StrG 1991 § 2 Z 11, K-StrG 2017 § 7 Abs 3, Tiroler Straßengesetz § 49 Abs 3); sie weichen nur in der letzten
  Stufe ab (Oberösterreich: notfalls der äußere Rand der tatsächlich für den Verkehr benützten Fläche, Kärnten: auch Gehsteig oder
  Gehweg).

## Nicht modelliert

* **Baufluchtlinie (§ 24 Abs 1 Z 1):** Sie gilt nur an Durchzugsstrecken und nur, soweit sie festgesetzt ist; das Modell kennt keine
  Festsetzung.
* **Straßenbegriffe (§ 7 Abs 1):** welche Straße Landesstraße oder Gemeindestraße ist, ist eine Tatsachenfrage; das Modell nimmt die
  Art der Straße als Eingabe.
* **Merkmale der Wertung:** Rücksichten auf den Bestand der Straßenanlagen, die Verkehrssicherheit und Rücksichten auf die künftige
  Verkehrsentwicklung stehen in einer Wertung, nicht je Merkmal.
* **§ 24 Abs 1 Z 4 (Ersatzentscheidung der Landesregierung bzw. Gemeinde nach sechs Wochen):** Das Verfahren ist nicht modelliert;
  über die Ausnahmebewilligung kann dann auch ohne Zustimmung der Straßenverwaltung entschieden werden.
* **Straßengattungen (§ 7):** Eisenbahn-Zufahrtstraßen, Konkurrenzstraßen, Interessentenwege u. Ä. kennt das Modell nicht; es unterscheidet nur Landes- und Gemeindestraßen.
* **§ 24 Abs 3 (Beseitigung auf Kosten des Verursachers)** und **§ 24 Abs 1 Z 5** (straßenpolizeiliche Vorschriften bleiben unberührt).
* **§§ 25 und 26 (Äcker, Hecken und lebende Zäune neben der Straße):** eigene Abstände, nicht modelliert.
* **Die Bauordnung der Steiermark:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

-- Modultabelle: § 24 LStVG 1964 | `bauten_landes_15`, `einfriedung_eigene_zeile`, `schneezaun_lesart`, `zone_nach_innen`, `pruefe_monoton_exakt`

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
  /-- Einfriedungen, ohne Zäune, die die Ablagerung von Schnee nicht behindern (Lesart: nur nach dieser Zeile beurteilt). -/
  | einfriedung
  /-- Zaun, der die Ablagerung von Schnee nicht behindert (von der Zeile für Einfriedungen ausgenommen; ob die Zeile für bauliche
      Anlagen ihn erfasst, ist offen). -/
  | schneezaun
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 2: Grenze der Zeile für bauliche Anlagen in Zentimetern (alle Abstände des Moduls sind ganze Zentimeter, gemessen
    nach § 24 Abs 2). -/
def baugrenze : Strasse → Nat
  | .landesstrasse => 1500
  | .gemeindestrasse => 500

/-- § 24 Abs 1 Z 2: Grenze der Zeile für Einfriedungen in Zentimetern. -/
def einfriedungsgrenze : Strasse → Nat
  | .landesstrasse => 500
  | .gemeindestrasse => 200

/-- § 24 Abs 1 Z 2: Grenze für die Anlage in Zentimetern. `none`: keine Zeile erfasst die Anlage sicher (Schneezaun). -/
def grenze : Strasse → Anlage → Option Nat
  | s, .bauwerk => some (baugrenze s)
  | s, .einfriedung => some (einfriedungsgrenze s)
  | _, .schneezaun => none

/-- Ergebnis für eine Anlage nach § 24 Abs 1 Z 1 bis 3. -/
inductive Ergebnis where
  /-- Außerhalb der Grenze: die Tabelle verbietet die Maßnahme nicht. -/
  | ausserhalbGrenze
  /-- Innerhalb der Grenze; der Ausnahme ist zuzustimmen, weil die Rücksichten nicht beeinträchtigt werden (Z 3 „hat …
      zuzustimmen“, kein Ermessen). -/
  | ausnahmeZuzustimmen
  /-- Innerhalb der Grenze, Beeinträchtigung festgestellt: Das Verbot der Z 2 gilt, eine Pflicht zur Zustimmung besteht nicht. Ob eine
      Ausnahme dennoch erteilt werden dürfte, sagt der Wortlaut nicht (kein Umkehrschluss). -/
  | keineAusnahmepflicht
  /-- Innerhalb der Grenze, Wertung offen. -/
  | offen
  /-- Schneezaun innerhalb der Grenze für bauliche Anlagen: ob diese Zeile ihn erfasst, ist eine offene Lesart. -/
  | lesartOffen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). `lesartOffen` hängt nicht an der Wertung und
    zählt hier als entschieden. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 24 Abs 1 Z 2 und Z 3. ‚nichtBeeintraechtigt‘ ist die Wertung, ob durch die Ausnahme Rücksichten auf den Bestand der
    Straßenanlagen, die Verkehrssicherheit und Rücksichten auf die künftige Verkehrsentwicklung nicht beeinträchtigt werden
    (`ja`: nicht beeinträchtigt). -/
def pruefe (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (nichtBeeintraechtigt : Wertung) : Ergebnis :=
  match grenze strasse anlage with
  | none => if decide (abstand ≤ baugrenze strasse) then .lesartOffen else .ausserhalbGrenze
  | some g =>
    if decide (abstand ≤ g) then
      match nichtBeeintraechtigt with
      | ja => .ausnahmeZuzustimmen
      | nein => .keineAusnahmepflicht
      | offen => .offen
    else .ausserhalbGrenze

/-! ## Sätze -/

/-- **Satz (Grenzen bei Landesstraßen, § 24 Abs 1 Z 2):** Für Bauten gilt bei Landesstraßen 15 m, bei Gemeindestraßen 5 m; für
    Einfriedungen 5 m bei Landesstraßen und 2 m bei Gemeindestraßen. Die Grenze gehört zur Zone. -/
theorem bauten_landes_15 :
    pruefe .landesstrasse .bauwerk 1500 nein = .keineAusnahmepflicht ∧ pruefe .landesstrasse .bauwerk 1501 nein = .ausserhalbGrenze ∧
      pruefe .gemeindestrasse .bauwerk 500 nein = .keineAusnahmepflicht ∧ pruefe .gemeindestrasse .bauwerk 501 nein = .ausserhalbGrenze ∧
      pruefe .landesstrasse .einfriedung 500 nein = .keineAusnahmepflicht ∧ pruefe .landesstrasse .einfriedung 501 nein = .ausserhalbGrenze ∧
      pruefe .gemeindestrasse .einfriedung 200 nein = .keineAusnahmepflicht ∧ pruefe .gemeindestrasse .einfriedung 201 nein = .ausserhalbGrenze := by
  decide

/-- **Satz (Einfriedung nur nach ihrer Zeile, Lesart):** Eine Einfriedung in 10 m Abstand von einer Landesstraße liegt außerhalb
    ihrer Grenze, eine bauliche Anlage in demselben Abstand innerhalb; hielte man die Bauzeile auch für Einfriedungen anwendbar, gingen
    beide gleich aus. -/
theorem einfriedung_eigene_zeile :
    pruefe .landesstrasse .einfriedung 1000 nein = .ausserhalbGrenze ∧
      pruefe .landesstrasse .bauwerk 1000 nein = .keineAusnahmepflicht := by
  decide

/-- **Satz (Schneezaun, § 24 Abs 1 Z 2):** Ein Zaun, der die Ablagerung von Schnee nicht behindert, fällt aus der Einfriedungsregel.
    Innerhalb der Grenze für bauliche Anlagen ist das Ergebnis eine offene Lesart, nie „zulässig“, auch nicht bei Wertung `ja`;
    jenseits dieser Grenze liegt er unter beiden Lesarten außerhalb. -/
theorem schneezaun_lesart :
    pruefe .landesstrasse .schneezaun 0 nein = .lesartOffen ∧
      pruefe .landesstrasse .schneezaun 1500 ja = .lesartOffen ∧
      pruefe .landesstrasse .schneezaun 1501 nein = .ausserhalbGrenze ∧
      pruefe .gemeindestrasse .schneezaun 500 ja = .lesartOffen ∧
      pruefe .gemeindestrasse .schneezaun 501 ja = .ausserhalbGrenze := by
  decide

/-- **Satz (Zone nach innen):** Liegt eine Baute in der Zone, liegt jede nähere ebenfalls in der Zone (bei gleicher Wertung). -/
theorem zone_nach_innen (s : Strasse) (a b : Nat) (h : a ≤ b) (w : Wertung)
    (hz : pruefe s .bauwerk b w ≠ .ausserhalbGrenze) :
    pruefe s .bauwerk a w ≠ .ausserhalbGrenze := by
  cases s <;> cases w <;> simp only [pruefe, grenze, baugrenze, ne_eq] at hz ⊢ <;> split at hz <;> split <;> simp_all <;> omega

/-- **Satz (Offen-Ausgang, § 24 Abs 1 Z 2 und 3):** Bei fester Straße, Anlage und festem Abstand ist `pruefe` in der Wertung monoton
    und exakt: offen nur innerhalb einer Grenze der Tabelle bei offener Wertung. -/
theorem pruefe_monoton_exakt (s : Strasse) (a : Anlage) (abstand : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (pruefe s a abstand) ∧ Exakt (pruefe s a abstand) := by
  cases hg : grenze s a with
  | none =>
    by_cases hb : abstand ≤ baugrenze s
    · have hc : ∀ w, pruefe s a abstand w = .lesartOffen := fun w => by simp [pruefe, hg, hb]
      refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
      show pruefe s a abstand w ≠ Ergebnis.offen
      rw [hc w]; decide
    · have hc : ∀ w, pruefe s a abstand w = .ausserhalbGrenze := fun w => by simp [pruefe, hg, hb]
      refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
      show pruefe s a abstand w ≠ Ergebnis.offen
      rw [hc w]; decide
  | some g =>
    by_cases h : abstand ≤ g
    · exact flach_monoton_exakt Ergebnis.offen (fun w : Wertung => w) (fun _ => .ausnahmeZuzustimmen)
        (fun _ => .keineAusnahmepflicht) (fun w => by cases w <;> simp [pruefe, hg, h]) (fun _ _ hw => hw) exakt_wertung
        (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
    · have hc : ∀ w, pruefe s a abstand w = .ausserhalbGrenze := fun w => by simp [pruefe, hg, h]
      refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
      show pruefe s a abstand w ≠ Ergebnis.offen
      rw [hc w]; decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Eine Garage an einer Landesstraße in 12 m Abstand, die Rücksichten beeinträchtigt: Das Verbot gilt, keine Pflicht zur
    Ausnahme. -/
example : pruefe .landesstrasse .bauwerk 1200 nein = .keineAusnahmepflicht := by decide

/-- Beispiel: Ein Carport an einer Gemeindestraße in 6 m Abstand liegt außerhalb der Grenze. -/
example : pruefe .gemeindestrasse .bauwerk 600 ja = .ausserhalbGrenze := by decide

/-- Beispiel: Eine Einfriedung an einer Gemeindestraße in 2 m Abstand liegt innerhalb der Grenze; die Wertung ist offen. -/
example : pruefe .gemeindestrasse .einfriedung 200 offen = .offen := by decide

/-- Beispiel: Der Ausnahme ist zuzustimmen, wenn die Rücksichten nicht beeinträchtigt werden. -/
example : pruefe .landesstrasse .bauwerk 1000 ja = .ausnahmeZuzustimmen := by decide

end AustrianLawLean.StmkStrG.Bauabstand
