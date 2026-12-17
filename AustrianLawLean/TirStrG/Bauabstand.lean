import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Tiroler Straßengesetz: Abstände baulicher Anlagen von Straßen im Freiland (§ 49 Abs 2 bis 4)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000250,
Stammfassung LGBl. Nr. 13/1989 (Gesetz vom 16. November 1988). Dokumentnummern der geltenden Fassung:
§ 2 `LTI40050623` (gültig ab 26. 3. 2024), § 49 `LTI40050630` (gültig ab 26. 3. 2024).

Zitate:
* **§ 49 Abs 1:** „Für die Abstände baulicher Anlagen von den Straßen im Bereich des Baulandes, von Sonderflächen und
  Vorbehaltsflächen sowie für Gebiete und Grundflächen im Freiland, für die ein Bebauungsplan besteht, gilt die Tiroler
  Bauordnung 2022.“
* **§ 49 Abs 2 (Auszug):** „Abweichend vom Abs. 1 müssen – unbeschadet des Abs. 4 – oberirdische bauliche Anlagen von Landesstraßen B
  auf den als Freilandstraßen im Sinne des § 2 Abs. 1 Z 16 in Verbindung mit Z. 15 der Straßenverkehrsordnung 1960 geltenden Strecken
  mindestens 10 m entfernt sein. Außerhalb des im Abs. 1 genannten Bereiches müssen – unbeschadet der Abs. 4 und 5 – a) oberirdische
  bauliche Anlagen mit Ausnahme der Einfriedungen von Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m, und
  b) unterirdische bauliche Anlagen von allen Landesstraßen mindestens 3 m entfernt sein.“
* **§ 49 Abs 3:** „Die Abstände nach Abs. 2 sind vom äußeren Rand des Straßengrabens, bei aufgedämmten Straßen vom Böschungsfuß, bei im
  Gelände eingeschnittenen Straßen von der oberen Kante der Einschnittsböschung, wenn weder ein Graben noch eine Böschung vorhanden ist,
  von der äußeren Begrenzungslinie des Straßenbanketts zu messen.“
* **§ 49 Abs 4:** „Der Straßenverwalter kann einem geringeren als dem im Abs. 2 festgelegten Abstand zustimmen, soweit dies mit den
  Schutzinteressen der Straße vereinbar ist. Bei Landesstraßen darf jedoch für Neu- und Zubauten von Gebäuden der Abstand von 5 m nicht
  unterschritten werden.“
* **§ 49 Abs 5:** „Für Einfriedungen hat die Behörde im Einzelfall auf Antrag des Straßenverwalters einen bestimmten Abstand von
  der Straße festzusetzen, soweit die Schutzinteressen der Straße dies erfordern. Bei Landesstraßen darf der Abstand für
  Einfriedungen höchstens mit 10 m, bei den übrigen Straßen höchstens mit 5 m festgesetzt werden.“
* **§ 49 Abs 6:** „Wird eine bauliche Anlage in einem geringeren als dem im Abs. 2 lit. a oder b oder nach Abs. 4 festgelegten Abstand
  errichtet oder durch einen Zubau vergrößert, so hat die Behörde auf Antrag des Straßenverwalters dem Eigentümer der baulichen Anlage
  die sofortige Beseitigung der baulichen Anlage bzw. des Zubaues aufzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Tirol.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuche `Tiroler Straßengesetz Abstand`,
19 Treffer. Gelesen wurde nur VwGH Ra 2021/06/0195, 19. 10. 2023: Er nennt § 49 nicht; der „Abstand“ dort betrifft die Belagsränder.
Die übrigen Treffer (u. a. Ra 2016/06/0113) wurden nicht gelesen. Keine Entscheidung zu § 49 Abs 2 bis 4 gefunden. Alles Folgende
stützt sich allein auf den Wortlaut.

## Befunde

* **Der Abstand hängt an der Straßenart und an der Anlage (`mindest_tabelle`):** Auf Landesstraßen B und L sind oberirdische
  Anlagen 10 m entfernt zu halten, auf anderen Straßen 5 m; unterirdische Anlagen auf allen Landesstraßen 3 m. Die Grenzen gehören
  zur Zone, die man einhalten muss („mindestens“ heißt Abstand ≥ Grenze; der Satz prüft je die Grenze und einen Zentimeter
  darunter). Abstände rechnet das Modell in ganzen Zentimetern.
* **Für Einfriedungen auf Landesstraßen L gibt es keine feste Grenze (`einfriedung_landes_l_offen`):** Abs 2 lit a nimmt sie aus,
  Abs 5 lässt die Behörde einen Abstand im Einzelfall festsetzen (höchstens 10 m). Unter 10 m sagt das Modell „nicht geregelt“;
  ab 10 m ist jeder Abstand eingehalten, den die Behörde nach Abs 5 festsetzen darf („ausreichend“).
* **Einfriedungen an übrigen Straßen hängen an einer offenen Lesart (`einfriedung_uebrige_lesart`):** Abs 2 lit a lässt sich so
  lesen, dass nur Einfriedungen an Landesstraßen L ausgenommen sind (dann 5 m), oder so, dass Einfriedungen insgesamt ausgenommen
  sind und nur Abs 5 gilt („von Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m“ als Abstandsangabe, und
  Abs 5 Satz 2 nennt für Einfriedungen dieselben Werte als Höchstgrenzen). Das Modell entscheidet nicht: Unter 5 m ist das
  Ergebnis `lesartOffen`, ab 5 m „ausreichend“, weil dann beide Lesarten eingehalten sind.
* **Die Untergrenze der Zustimmung ist 5 m für Gebäude an Landesstraßen (`zustimmung_untergrenze_gebaeude`):** Der Straßenverwalter
  kann weniger zustimmen, aber nicht unter 5 m bei Neu- und Zubauten von Gebäuden an Landesstraßen. Bei anderen Anlagen und Straßen
  nennt der Wortlaut keine Untergrenze; das Modell liest das als Zustimmung ohne Untergrenze (Lesart). Die Zustimmung ist dann
  Wertung (ja/nein/offen), wie bei den übrigen Fällen.
* **Offen nur, wo die Zustimmung entscheidet (`pruefe_monoton_exakt`):** Bei festen Tatsachen ist `pruefe` in der Wertung monoton
  und exakt; offen ist das Ergebnis nur zwischen Untergrenze und Mindestabstand bei offener Zustimmung.
* **Im Bauland gilt grundsätzlich die Bauordnung:** Nach Abs 1 gilt dort die Tiroler Bauordnung 2022; Abs 2 Satz 1 („Abweichend vom
  Abs. 1“) regelt aber Landesstraßen B auf Freilandstrecken auch dort. Das Modell rechnet für das Bauland nichts, sondern sagt
  „nicht modelliert“.

## Nicht modelliert

* **Tiroler Bauordnung 2022 (Abs 1):** Abstände im Bauland und in Bebauungsplangebieten.
* **Landesstraßen B nur auf Freilandstrecken (Abs 2 Satz 1):** Die 10 m gelten für Landesstraßen B auf den als Freilandstraßen im
  Sinn der StVO 1960 geltenden Strecken. Das Modell rechnet für Landesstraßen B stets mit 10 m, ohne die Strecke zu prüfen
  (Lesart: Freilandstrecke angenommen); für andere Strecken einer Landesstraße B käme nach dem Wortlaut („von den übrigen
  Straßen mindestens 5 m“, Satz 2 lit a) ein anderer Wert in Betracht, das ist nicht modelliert.
* **Abs 8 (sinngemäße Geltung für Stellplätze, Aufschüttungen, ortsfeste Anlagen):** nicht modelliert.
* **Abs 5 (Festsetzung für Einfriedungen) und Abs 3 (Messpunkt):** Die Festsetzung im Einzelfall ist nicht modelliert, nur ihre
  Höchstgrenzen (Satz 2); das Modell nimmt den Abstand vom gemessenen Punkt.
* **Einfriedungen auf Landesstraßen B:** Abs 2 Satz 1 nimmt Einfriedungen nicht aus und nennt nur Abs 4, nicht Abs 5; das Modell
  rechnet sie als oberirdische bauliche Anlagen mit 10 m (Wortlaut von Satz 1; dass Abs 5 auch hier gelten soll, ist nicht
  modelliert).
* **Abs 4 Satz 3 und 4 (schriftlich, Beschränkungen):** nicht modelliert.
* **Abs 6 (Beseitigung) und Abs 7 (Einfriedung):** nur der Wortlaut; das Modell beschreibt die Folge nicht.
-/

-- Modultabelle: § 49 Tiroler Straßengesetz | `mindest_tabelle`, `zustimmung_untergrenze_gebaeude`, `einfriedung_landes_l_offen`, `einfriedung_uebrige_lesart`, `pruefe_monoton_exakt`

namespace AustrianLawLean.TirStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Straßenart nach § 49 Abs 2. -/
inductive Strasse where
  /-- Landesstraße B. -/
  | landesB
  /-- Landesstraße L. -/
  | landesL
  /-- Andere öffentliche Straße. -/
  | andere
  deriving DecidableEq, Repr

/-- Art der Anlage nach § 49 Abs 2 bis 4. -/
inductive Anlage where
  /-- Neu- oder Zubau eines Gebäudes, oberirdisch. -/
  | gebaeude
  /-- Sonstige oberirdische bauliche Anlage (ohne Einfriedung). -/
  | oberirdisch
  /-- Einfriedung (oberirdisch). -/
  | einfriedung
  /-- Unterirdische bauliche Anlage. -/
  | unterirdisch
  deriving DecidableEq, Repr

/-- Lage: im Bauland oder Bebauungsplangebiet (dann Tiroler Bauordnung, nicht modelliert) oder im Freiland. -/
inductive Lage where
  | freiland
  | bauland
  deriving DecidableEq, Repr

/-- § 49 Abs 2: Mindestabstand in Zentimetern ohne Zustimmung (alle Abstände des Moduls sind ganze Zentimeter, gemessen nach
    Abs 3). `none`: der Wortlaut nennt für diese Kombination keine feste Grenze (Einfriedung an Landesstraße L: Abs 2 lit a nimmt
    sie aus; unterirdische Anlage an übrigen Straßen: lit b nennt nur Landesstraßen; Einfriedung an übrigen Straßen: offene
    Lesart, siehe `pruefe`). -/
def mindestAbstand : Strasse → Anlage → Option Nat
  | .landesB, .unterirdisch => some 300
  | .landesB, _ => some 1000
  | .landesL, .einfriedung => none
  | .landesL, .unterirdisch => some 300
  | .landesL, _ => some 1000
  | .andere, .einfriedung => none
  | .andere, .unterirdisch => none
  | .andere, _ => some 500

/-- Abweichung nach § 49 Abs 4: Untergrenze der Zustimmung des Straßenverwalters in Zentimetern (nur Neu- und Zubauten von
    Gebäuden an Landesstraßen). `none`: der Wortlaut nennt keine Untergrenze; dann gilt die Untergrenze 0 (Lesart). -/
def zustimmungUntergrenze : Strasse → Anlage → Option Nat
  | .landesB, .gebaeude => some 500
  | .landesL, .gebaeude => some 500
  | _, _ => none

/-- § 49 Abs 5 Satz 2: höchster Abstand in Zentimetern, den die Behörde für Einfriedungen festsetzen darf, „bei Landesstraßen …
    höchstens mit 10 m, bei den übrigen Straßen höchstens mit 5 m“. -/
def einfriedungHoechst : Strasse → Nat
  | .landesB => 1000
  | .landesL => 1000
  | .andere => 500

/-- Ergebnis für eine Anlage nach § 49 Abs 2 bis 4. -/
inductive Ergebnis where
  /-- Mindestabstand eingehalten (bei Einfriedungen ohne feste Grenze: kein nach Abs 5 zulässiger Abstand ist größer). -/
  | ausreichend
  /-- Unterschritten, der Straßenverwalter kann zustimmen (Wertung ja, über der Untergrenze, Ermessen). -/
  | zustimmungZulaessig
  /-- Unterschritten, ohne Zustimmung oder unter der Untergrenze: Verstoß gegen Abs 2; Abs 6 knüpft daran die Beseitigung auf
      Antrag des Straßenverwalters (das Modell rechnet die Folge nicht). -/
  | zuNah
  /-- Keine feste Grenze im Wortlaut (Einfriedung auf Landesstraße L unter 10 m: Abs 5 Einzelfall; unterirdische Anlage an einer
      übrigen Straße). -/
  | nichtGeregelt
  /-- Einfriedung an einer übrigen Straße unter 5 m: Ob Abs 2 lit a sie mit 5 m erfasst oder nur Abs 5 gilt, ist eine offene Lesart
      (Dateikopf); das Modell entscheidet sie nicht. -/
  | lesartOffen
  /-- Im Bauland gilt die Tiroler Bauordnung; nicht modelliert. -/
  | imBaulandNichtModelliert
  /-- Unterschritten, Zustimmung offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). `lesartOffen` hängt nicht an der Wertung der
    Zustimmung und zählt hier als entschieden. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 49 Abs 1, 2, 4 und 5 ohne die Zustimmung: `some e` ist das Ergebnis, das schon aus Lage, Straße, Anlage und Abstand folgt;
    `none` heißt, der Mindestabstand ist unterschritten, die Untergrenze des Abs 4 nicht, und es kommt auf die Zustimmung an. -/
def ohneZustimmung (lage : Lage) (strasse : Strasse) (anlage : Anlage) (abstand : Nat) : Option Ergebnis :=
  match lage with
  | .bauland => some .imBaulandNichtModelliert
  | .freiland =>
    match strasse, anlage with
    | .landesL, .einfriedung =>
      some (if decide (einfriedungHoechst .landesL ≤ abstand) then .ausreichend else .nichtGeregelt)
    | .andere, .einfriedung =>
      some (if decide (einfriedungHoechst .andere ≤ abstand) then .ausreichend else .lesartOffen)
    | _, _ =>
      match mindestAbstand strasse anlage with
      | none => some .nichtGeregelt
      | some m =>
        if decide (m ≤ abstand) then some .ausreichend
        else if decide ((zustimmungUntergrenze strasse anlage).getD 0 ≤ abstand) then none
        else some .zuNah

/-- § 49 Abs 2 bis 5. `zustimmung` ist die Wertung, ob der Straßenverwalter einem geringeren Abstand zustimmt (Abs 4: soweit mit
    den Schutzinteressen der Straße vereinbar); sie zählt nur, wo `ohneZustimmung` kein Ergebnis liefert. -/
def pruefe (lage : Lage) (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (zustimmung : Wertung) : Ergebnis :=
  match ohneZustimmung lage strasse anlage abstand with
  | some e => e
  | none =>
    match zustimmung with
    | ja => .zustimmungZulaessig
    | nein => .zuNah
    | offen => .offen

/-! ## Sätze -/

/-- **Satz (Mindestabstand, § 49 Abs 2 lit a und b):** Auf Landesstraßen L oberirdisch 10 m, unterirdisch 3 m, auf Landesstraßen B
    (Freilandstrecke) oberirdisch 10 m, auf anderen Straßen oberirdisch 5 m; je die Grenze und ein Zentimeter darunter. Unterschritten
    ist die Anlage „zu nah“, wenn der Straßenverwalter nicht zustimmt (Abs 4). -/
theorem mindest_tabelle :
    pruefe .freiland .landesL .oberirdisch 1000 nein = .ausreichend ∧
      pruefe .freiland .landesL .oberirdisch 999 nein = .zuNah ∧
      pruefe .freiland .landesL .unterirdisch 300 nein = .ausreichend ∧
      pruefe .freiland .landesL .unterirdisch 299 nein = .zuNah ∧
      pruefe .freiland .andere .oberirdisch 500 nein = .ausreichend ∧
      pruefe .freiland .andere .oberirdisch 499 nein = .zuNah ∧
      pruefe .freiland .landesB .oberirdisch 1000 nein = .ausreichend ∧
      pruefe .freiland .landesB .oberirdisch 999 nein = .zuNah := by
  decide

/-- **Satz (Untergrenze der Zustimmung, § 49 Abs 4):** Bei Gebäuden an Landesstraßen ist die Zustimmung bis 5 m zulässig, darunter
    nicht; bei Gebäuden an anderen Straßen nennt der Wortlaut keine Untergrenze, dort gilt die Zustimmung ohne Untergrenze (Lesart). -/
theorem zustimmung_untergrenze_gebaeude :
    pruefe .freiland .landesB .gebaeude 500 ja = .zustimmungZulaessig ∧
      pruefe .freiland .landesB .gebaeude 499 ja = .zuNah ∧
      pruefe .freiland .andere .gebaeude 200 ja = .zustimmungZulaessig ∧
      pruefe .freiland .andere .gebaeude 200 nein = .zuNah := by
  decide

/-- **Satz (Einfriedung auf Landesstraße L, Abs 2 lit a und Abs 5):** Unter 10 m nennt der Wortlaut keine feste Grenze, das Modell
    sagt „nicht geregelt“ und nie „zulässig“, auch mit Zustimmung; ab 10 m ist jeder nach Abs 5 zulässige Abstand eingehalten. -/
theorem einfriedung_landes_l_offen :
    pruefe .freiland .landesL .einfriedung 0 nein = .nichtGeregelt ∧
      pruefe .freiland .landesL .einfriedung 999 ja = .nichtGeregelt ∧
      pruefe .freiland .landesL .einfriedung 1000 nein = .ausreichend := by
  decide

/-- **Satz (Einfriedung an übrigen Straßen, offene Lesart):** Unter 5 m hängt das Ergebnis an der Lesart von Abs 2 lit a und bleibt
    offen, auch ohne Zustimmung; ab 5 m sind beide Lesarten eingehalten (lit a mit 5 m oder Abs 5 mit höchstens 5 m). -/
theorem einfriedung_uebrige_lesart :
    pruefe .freiland .andere .einfriedung 499 nein = .lesartOffen ∧
      pruefe .freiland .andere .einfriedung 0 ja = .lesartOffen ∧
      pruefe .freiland .andere .einfriedung 500 nein = .ausreichend := by
  decide

/-- Ausgewiesen (entfaltet nur die Definition): Im Bauland gibt das Modell kein Ergebnis über die Abstände, auch nicht „zulässig“. -/
theorem bauland_nicht_modelliert (s : Strasse) (a : Anlage) (d : Nat) (w : Wertung) :
    pruefe .bauland s a d w = .imBaulandNichtModelliert := by
  rfl

/-- Hilfssatz: Was ohne die Zustimmung feststeht, ist nie der Offen-Ausgang. -/
theorem ohneZustimmung_nicht_offen (l : Lage) (s : Strasse) (a : Anlage) (d : Nat) :
    ohneZustimmung l s a d ≠ some .offen := by
  cases l <;> cases s <;> cases a <;> simp only [ohneZustimmung, mindestAbstand] <;>
    (repeat' split) <;> simp

/-- **Satz (Offen-Ausgang, `Grundlagen.WertungSchnittstelle`):** Bei festen Tatsachen ist `pruefe` in der Wertung der Zustimmung
    monoton und exakt: offen nur, wo die Zustimmung entscheidet und offen ist. -/
theorem pruefe_monoton_exakt (l : Lage) (s : Strasse) (a : Anlage) (d : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (pruefe l s a d) ∧ Exakt (pruefe l s a d) := by
  cases h : ohneZustimmung l s a d with
  | none =>
    exact flach_monoton_exakt Ergebnis.offen (fun w : Wertung => w) (fun _ => .zustimmungZulaessig) (fun _ => .zuNah)
      (fun w => by cases w <;> simp [pruefe, h]) (fun _ _ hw => hw) exakt_wertung
      (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
  | some e =>
    have hc : ∀ w, pruefe l s a d w = e := fun w => by simp [pruefe, h]
    have he : e ≠ .offen := fun he => ohneZustimmung_nicht_offen l s a d (by rw [h, he])
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show pruefe l s a d w ≠ Ergebnis.offen
    rw [hc w]; exact he

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Carport an einer Landesstraße L in 12 m Abstand im Freiland ist eingehalten. -/
example : pruefe .freiland .landesL .oberirdisch 1200 nein = .ausreichend := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße B in 6 m Abstand unterschreitet 10 m; die Zustimmung des Straßenverwalters ist bis 5 m
    möglich. -/
example : pruefe .freiland .landesB .gebaeude 600 ja = .zustimmungZulaessig := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße B in 7 m Abstand, ohne Zustimmung, ist unter 10 m: zu nah. -/
example : pruefe .freiland .landesB .gebaeude 700 nein = .zuNah := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße L in 7 m Abstand, Zustimmung offen: offen. -/
example : pruefe .freiland .landesL .gebaeude 700 offen = .offen := by decide

/-- Beispiel: Eine unterirdische Anlage an einer übrigen Straße: lit b nennt nur Landesstraßen, nicht geregelt. -/
example : pruefe .freiland .andere .unterirdisch 100 nein = .nichtGeregelt := by decide

/-- Beispiel: Im Bauland entscheidet die Bauordnung, nicht dieses Gesetz. -/
example : pruefe .bauland .landesL .gebaeude 200 offen = .imBaulandNichtModelliert := by decide

end AustrianLawLean.TirStrG.Bauabstand
