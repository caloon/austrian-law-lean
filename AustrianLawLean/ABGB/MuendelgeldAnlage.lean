import AustrianLawLean.Grundlagen.Wertung

/-!
# Anlegung von Mündelgeld: Pflicht, Spareinlagen, Wertpapiere, Umschichtung (§§ 215, 216, 217, 221 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 215 (`NOR40193009`, Überschrift „Anlegung von Mündelgeld Allgemeine Grundsätze“), § 216 (`NOR40193010`, „Mündelsichere Spareinlagen“), § 217 (`NOR40193011`, „Mündelsichere Wertpapiere und Forderungen“), § 221 (`NOR40193015`). Die mündelsicheren Kredite (§ 218), Liegenschaften (§ 219) und die anderen Anlageformen (§ 220) stehen schon in `ABGB.MuendelsichereLiegenschaften` (§ 219 mit Verweis auf §§ 218 und 220); für die Eltern gelten die §§ 215 bis 223 nach § 164 Abs 1 sinngemäß, für den Vorsorgebevollmächtigten nach § 258 Abs 5 (siehe `ABGB.Erwachsenenschutz`).

Zitate:
* **§ 215 Abs 1 ABGB:** „Soweit Bargeld und Geld auf Zahlungskonten eines Kindes (Mündelgeld) nicht, dem Gesetz entsprechend, für besondere Zwecke zu verwenden ist, ist es unverzüglich sicher und möglichst fruchtbringend durch Spareinlagen, den Erwerb von Wertpapieren (Forderungen), die Gewährung von Krediten, den Erwerb von Liegenschaften oder in anderer Weise nach den folgenden Bestimmungen anzulegen.“
* **§ 215 Abs 2 ABGB:** „Ist es wirtschaftlich zweckmäßig, so ist Mündelgeld auf mehrere dieser Arten anzulegen.“
* **§ 216 ABGB:** „Spareinlagen bei einem Kreditinstitut, das zur Entgegennahme von Spareinlagen berechtigt ist, sind zur Anlegung von Mündelgeld geeignet, wenn 1. die Spareinlagen auf den Namen des Kindes lauten und ausdrücklich die Bezeichnung „Mündelgeld“ tragen, und 2. für die Verzinsung und Rückzahlung der Mündelspareinlagen ein vom Kreditinstitut gebildeter, jederzeit mit der jeweiligen Höhe solcher Einlagen übereinstimmender unbelasteter Deckungsstock haftet, und 3. der Deckungsstock ausschließlich in mündelsicheren Wertpapieren (§ 217), in Hypothekarforderungen mit gesetzmäßiger Sicherheit (§ 218), in Forderungen, für die der Bund oder ein Land haftet, oder in Bargeld besteht.“
* **§ 217 ABGB:** „Der Erwerb folgender Wertpapiere und Forderungen ist zur Anlegung von Mündelgeld geeignet: 1. Teilschuldverschreibungen von Anleihen, für deren Verzinsung und Rückzahlung der Bund oder eines der Länder haftet; 2. Forderungen, die in das Hauptbuch der Staatsschuld eingetragen sind; 3. Pfandbriefe und Kommunalschuldverschreibungen der nach den gesetzlichen Vorschriften zur Ausgabe solcher Wertpapiere zugelassenem inländischen Kreditinstitut; 4. von einem inländischen Kreditinstitut ausgegebene Teilschuldverschreibungen, sofern das Kreditinstitut verpflichtet ist, die Ansprüche aus diesen Teilschuldverschreibungen vorzugsweise zu befriedigen und als Sicherheit für diese Befriedigung Forderungen des Kreditinstitutes, für die der Bund haftet, Wertpapiere oder Forderungen gemäß den Z 1 bis 3 und 5 oder Bargeld zu bestellen, und dies auf den Teilschuldverschreibungen ausdrücklich ersichtlich gemacht ist; 5. sonstige Wertpapiere, sofern sie durch besondere gesetzliche Vorschriften zur Anlegung von Mündelgeld geeignet erklärt worden sind.“
* **§ 221 ABGB:** „Der gesetzliche Vertreter hat jedenfalls dann eine andere Anlegung von im Sinn des § 220 angelegtem Vermögen zu veranlassen, wenn ansonsten mit überwiegender Wahrscheinlichkeit damit zu rechnen ist, dass ein für das Kind unter Berücksichtigung seiner Lebensverhältnisse nicht unbeträchtliches Vermögen dauerhaft geschmälert werden wird und die Umschichtung dem Wohl des Kindes entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 215 (22 Treffer, die ersten zehn gelesen), § 216 (10 Treffer, alle gelesen), § 217 (11 Treffer, die ersten zehn gelesen), § 221 (kein Treffer). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0111790** (`ECLI:AT:OGH0002:1999:RS0111790`, vom RIS auch den §§ 215 und 216 zugeordnet; im Wortlaut noch mit der Zählung vor 2013 „§§ 230 bis 230e“): »Das in § 230 Abs 1 ABGB verankerte Handlungsgebot, Geld eines Minderjährigen "möglichst fruchtbringend" anzulegen, bewirkt die Gleichrangigkeit der in den §§ 230a bis 230e ABGB näher behandelten Anlegungsarten. Das Pflegschaftsgericht ist somit dann verpflichtet, die Anlegung des Mündelgelds auf eine andere als der in den §§ 230a bis 230d ABGB umschriebenen Weise zu genehmigen, wenn dies den Grundsätzen einer wirtschaftlichen Vermögensverwaltung entspricht. Ob diese Voraussetzungen zutreffen, ist an Hand der Umstände des Einzelfalls zu prüfen. Maßgebend wird dabei sein, ob auch ein Fachmann auf dem Gebiet der Vermögensverwaltung sein Geld auf die vom gesetzlichen Vertreter vorgeschlagene Weise anlegen würde.« Dass die §§ 230 ff alt den §§ 215 ff neu entsprechen, steht nicht im Rechtssatz; die Zuordnung folgt aus der Normenkette des RIS (§§ 215, 216) und aus `ABGB.MuendelsichereLiegenschaften` (§ 230d wurde § 219). Das Modell kennt keine Rangfolge unter den Anlegungsarten und bildet die Genehmigung anderer Arten nicht ab (nicht modelliert).
* **Nicht verwertet:** Die übrigen Treffer zu § 215 betreffen die Fassung vor 2013 (Maßnahmen des Jugendwohlfahrtsträgers, Obsorgeänderung: **RS0048712**, **RS0128436**, **RS0085168**, **RS0048699**, **RS0007018**, **RS0047841**, **RS0128633**, **RS0120111**, **RS0071267**), die zu § 216 den Sachwalter und die Entmündigung (**RS0009076**, **RS0109004**, **RS0049152**, **RS0086182**, **RS0048494**, **RS0049161**, **RS0008067**) und die zu § 217 die Anzeige durch Verwandte (alt: **RS0006454**, **RS0006363**, **RS0049168**, **RS0006255**, **RS0006378**, **RS0006418**, **RS0006464**, **RS0087662**, **RS0105269**). **RS0134588** (`ECLI:AT:OGH0002:2023:RS0134588`): »Ein Nachteil kann insbesondere auch darin liegen, dass die betroffene Person sich die finanziellen Ressourcen nimmt, um auch langfristig im Rahmen ihrer Fähigkeiten und Möglichkeiten ihre Lebensverhältnisse nach ihren Wünschen und Vorstellungen gestalten zu können.« Die Normenkette des RIS nennt „§ 217 Z 1“; der Inhalt passt nicht zu den Regeln über mündelsichere Wertpapiere und wird hier nicht verwertet (ob die Zuordnung ein Versehen ist, wurde nicht geprüft).

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): RS0111790 betrifft die Zählung vor 2013 und ordnet Anlegungsarten außerhalb der §§ 216 bis 219 der gerichtlichen Genehmigung nach wirtschaftlicher Vermögensverwaltung zu; der geltende § 220 Abs 1 sagt, eine andere Anlegung sei „zulässig“ nach den Grundsätzen einer sicheren und wirtschaftlichen Vermögensverwaltung (`NOR40193014`, nur gelesen, nicht zitiert). Ob und wie sich beides unterscheidet, ist hier nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 215 Abs 1 sagt „unverzüglich“, ohne eine Frist zu nennen; das Modell kennt nur die Pflicht, nicht ihre Zeit.
* § 216 Z 3 verlangt, dass der Deckungsstock „ausschließlich“ aus den vier Arten besteht; ein leerer Deckungsstock erfüllt Z 3 im Modell vakuös, scheitert aber an Z 2 (der Deckungsstock muss „jederzeit mit der jeweiligen Höhe“ übereinstimmen).
* § 217 Z 4 verlangt drei Dinge zugleich (Vorrang der Befriedigung, Sicherheit der genannten Art, ausdrückliche Ersichtlichkeit); das Modell liest das als „und“ (`wertpapier_z4_nur_mit_allen`).
* § 221 verlangt ‚überwiegende Wahrscheinlichkeit‘, „nicht unbeträchtliches“ Vermögen, „dauerhaft geschmälert“ und „dem Wohl entspricht“: alles Wertungen; das Modell verbindet sie mit „und“.

## Befunde

* **§ 215: Mündelgeld ohne besonderen Zweck ist anzulegen; bei wirtschaftlicher Zweckmäßigkeit auf mehrere Arten (`pflicht215`, `besonderer_zweck_keine_anlegung`, `zweckmaessig_mehrere_arten`).**
* **§ 216: Spareinlagen sind geeignet, wenn alle Voraussetzungen der Z 1 bis 3 zugleich erfüllt sind; ein einziger unzulässiger Bestandteil im Deckungsstock schließt die Eignung aus (`spareinlage_geeignet_gdw`, `ein_unzulaessiger_bestandteil_schliesst_aus`).**
* **§ 217: Ein Wertpapier ist geeignet, wenn eine der Ziffern 1 bis 5 erfüllt ist; Z 4 nur mit allen drei Bedingungen (`wertpapier_geeignet_gdw`, `wertpapier_z4_nur_mit_allen`, `wertpapier_keine_ziffer_nicht_geeignet`).**
* **§ 221: Die Umschichtung ist nur bei einer Anlegung nach § 220 geboten und nur, wenn alle vier Wertungen zutreffen; steht eine fest „nein“, ist das Ergebnis „nein“ (`umschichtung_gdw`, `umschichtung_nur_bei_220`, `umschichtung_feststehend_nein_schlaegt_offen`, `umschichtung_monoton`).**

**Annahmen:** (1) Tatsachen (Bezeichnung „Mündelgeld“, Namen, Deckungsstock, Z 1 bis 5) sind Eingaben ohne Voreinstellung; „wirtschaftlich zweckmäßig“, ‚überwiegende Wahrscheinlichkeit‘, „nicht unbeträchtlich“, „dauerhaft geschmälert“ und „Wohl des Kindes“ sind Wertungen (`Wertung`). (2) Ob ein Land oder der Bund haftet, ist Tatsache der Eingabe. (3) § 216 Z 3 verweist auf § 218 (Hypothekarforderungen mit gesetzmäßiger Sicherheit); ob eine Forderung diese Sicherheit hat, ist Eingabe.

## Nicht modelliert

* § 215: Was „sicher und möglichst fruchtbringend“ im Einzelfall heißt, die besonderen Zwecke, für die Mündelgeld zu verwenden ist, und die Wirkung der Anlegung auf andere Vorschriften (Genehmigung durch das Gericht).
* § 216: Die Bankaufsicht über Kreditinstitute und die Höhe der Verzinsung. § 217: Welche Gesetze weitere Wertpapiere für mündelsicher erklären (Z 5), die Bonität der Kreditinstitute.
* §§ 218 bis 220 (Kredite, Liegenschaften, andere Anlageformen) stehen im anderen Modul; § 221: Das Verfahren der Umschichtung und die Abgrenzung zu den Genehmigungspflichten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 215, 216, 217, 221 ABGB, OGH RS0111790 | `spareinlage_geeignet_gdw`, `wertpapier_z4_nur_mit_allen`, `umschichtung_gdw`, `umschichtung_feststehend_nein_schlaegt_offen`, `umschichtung_monoton`

namespace AustrianLawLean.ABGB.MuendelgeldAnlage

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 215: Pflicht zur Anlegung -/

/-- Was § 215 für das Mündelgeld verlangt. -/
inductive Pflicht215 where
  /-- Das Geld ist für besondere Zwecke zu verwenden: keine Anlegung nach § 215. -/
  | keineAnlegung
  /-- Unverzüglich sicher und möglichst fruchtbringend anlegen (eine Art genügt). -/
  | anlegen
  /-- Auf mehrere Arten anlegen (Abs 2). -/
  | mehrereArten
  /-- Anlegen; ob auf mehrere Arten, hängt von der offenen Wertung ab. -/
  | anlegenArtOffen
  deriving DecidableEq, Repr

/-- § 215 Abs 1 und 2: Mündelgeld, das nicht dem Gesetz entsprechend für besondere Zwecke zu verwenden ist, ist anzulegen; ist es wirtschaftlich zweckmäßig, auf mehrere Arten. -/
def pflicht215 (fuerBesondereZwecke : Bool) (zweckmaessigMehrere : Wertung) : Pflicht215 :=
  if fuerBesondereZwecke then .keineAnlegung
  else match zweckmaessigMehrere with
    | .ja => .mehrereArten
    | .nein => .anlegen
    | .offen => .anlegenArtOffen

/-- **Befund (§ 215 Abs 1):** Mündelgeld, das für besondere Zwecke zu verwenden ist, wird nicht nach § 215 angelegt, was immer die Wertung zu Abs 2 sagt. -/
theorem besonderer_zweck_keine_anlegung (w : Wertung) : pflicht215 true w = .keineAnlegung := by
  cases w <;> rfl

/-- **Befund (§ 215 Abs 2):** Ohne besonderen Zweck ist anzulegen; bei wirtschaftlicher Zweckmäßigkeit auf mehrere Arten, sonst genügt eine. -/
theorem zweckmaessig_mehrere_arten :
    pflicht215 false ja = .mehrereArten ∧ pflicht215 false nein = .anlegen ∧ pflicht215 false offen = .anlegenArtOffen := by
  decide

/-! ## § 216: Mündelsichere Spareinlagen -/

/-- Die Bestandteile eines Deckungsstocks (§ 216 Z 3). -/
inductive Bestandteil where
  /-- Mündelsichere Wertpapiere (§ 217). -/
  | muendelsicheresWertpapier
  /-- Hypothekarforderungen mit gesetzmäßiger Sicherheit (§ 218). -/
  | hypothekarforderung
  /-- Forderungen, für die der Bund oder ein Land haftet. -/
  | forderungBundLand
  /-- Bargeld. -/
  | bargeld
  /-- Anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 216 Z 3: Zulässig sind nur diese vier Arten von Bestandteilen. -/
def Bestandteil.zulaessig : Bestandteil → Bool
  | .sonstiges => false
  | _ => true

/-- Eine Spareinlage nach § 216. Keine Voreinstellungen. -/
structure Spareinlage where
  /-- Das Kreditinstitut ist zur Entgegennahme von Spareinlagen berechtigt. -/
  kreditinstitutBerechtigt : Bool
  /-- Z 1: Die Einlage lautet auf den Namen des Kindes. -/
  lautetAufKind : Bool
  /-- Z 1: Die Einlage trägt ausdrücklich die Bezeichnung „Mündelgeld“. -/
  traegtMuendelgeld : Bool
  /-- Z 2: Ein vom Kreditinstitut gebildeter Deckungsstock haftet für Verzinsung und Rückzahlung. -/
  deckungsstockHaftet : Bool
  /-- Z 2: Er stimmt jederzeit mit der jeweiligen Höhe der Einlagen überein. -/
  deckungsstockHoehe : Bool
  /-- Z 2: Er ist unbelastet. -/
  deckungsstockUnbelastet : Bool
  /-- Z 3: Die Bestandteile des Deckungsstocks. -/
  deckung : List Bestandteil
  deriving DecidableEq, Repr

/-- § 216: Die Spareinlage ist zur Anlegung von Mündelgeld geeignet, wenn die Z 1 bis 3 alle erfüllt sind. -/
def Spareinlage.geeignet (s : Spareinlage) : Bool :=
  s.kreditinstitutBerechtigt && s.lautetAufKind && s.traegtMuendelgeld && s.deckungsstockHaftet && s.deckungsstockHoehe &&
    s.deckungsstockUnbelastet && s.deckung.all Bestandteil.zulaessig

/-- **Befund (§ 216):** Geeignet ist die Spareinlage genau dann, wenn alle Voraussetzungen zugleich erfüllt sind. -/
theorem spareinlage_geeignet_gdw (s : Spareinlage) :
    s.geeignet = true ↔ (s.kreditinstitutBerechtigt = true ∧ s.lautetAufKind = true ∧ s.traegtMuendelgeld = true ∧ s.deckungsstockHaftet = true ∧
      s.deckungsstockHoehe = true ∧ s.deckungsstockUnbelastet = true ∧ s.deckung.all Bestandteil.zulaessig = true) := by
  simp [Spareinlage.geeignet, and_assoc]

/-- **Befund (§ 216 Z 3 „ausschließlich“):** Ein einziger unzulässiger Bestandteil im Deckungsstock schließt die Eignung aus. -/
theorem ein_unzulaessiger_bestandteil_schliesst_aus (s : Spareinlage) (b : Bestandteil) (hb : b ∈ s.deckung) (hz : b.zulaessig = false) :
    s.geeignet = false := by
  have : s.deckung.all Bestandteil.zulaessig = false := by
    simp only [List.all_eq_false]
    exact ⟨b, hb, by simp [hz]⟩
  simp [Spareinlage.geeignet, this]

/-- Beispiele (Nicht-Leerheit und Gegenbeispiel): eine geeignete Spareinlage, eine ohne Bezeichnung „Mündelgeld“ und eine mit sonstigem Bestandteil. -/
theorem spareinlage_beispiele :
    (Spareinlage.mk true true true true true true [.muendelsicheresWertpapier, .bargeld]).geeignet = true ∧
    (Spareinlage.mk true true false true true true [.bargeld]).geeignet = false ∧
    (Spareinlage.mk true true true true true true [.bargeld, .sonstiges]).geeignet = false ∧
    (Spareinlage.mk true true true true true false [.hypothekarforderung, .forderungBundLand]).geeignet = false := by
  decide

/-! ## § 217: Mündelsichere Wertpapiere und Forderungen -/

/-- Die Tatsachen zu einem Wertpapier nach § 217 Z 1 bis 5. Keine Voreinstellungen. -/
structure Wertpapier where
  /-- Z 1: Teilschuldverschreibung einer Anleihe, für die der Bund oder ein Land haftet. -/
  z1 : Bool
  /-- Z 2: Forderung, die in das Hauptbuch der Staatsschuld eingetragen ist. -/
  z2 : Bool
  /-- Z 3: Pfandbrief oder Kommunalschuldverschreibung eines zur Ausgabe zugelassenen inländischen Kreditinstituts. -/
  z3 : Bool
  /-- Z 4: Teilschuldverschreibung eines inländischen Kreditinstituts mit vorzugsweiser Befriedigung. -/
  z4Vorrang : Bool
  /-- Z 4: Als Sicherheit sind Forderungen mit Haftung des Bundes, Wertpapiere nach Z 1 bis 3 und 5 oder Bargeld bestellt. -/
  z4Sicherheit : Bool
  /-- Z 4: Dies ist auf den Teilschuldverschreibungen ausdrücklich ersichtlich gemacht. -/
  z4Ersichtlich : Bool
  /-- Z 5: Ein besonderes Gesetz hat das Wertpapier zur Anlegung von Mündelgeld für geeignet erklärt. -/
  z5 : Bool
  deriving DecidableEq, Repr

/-- § 217: Der Erwerb ist geeignet, wenn eine der Z 1 bis 5 erfüllt ist; Z 4 nur mit allen drei Bedingungen. -/
def Wertpapier.geeignet (w : Wertpapier) : Bool :=
  w.z1 || w.z2 || w.z3 || (w.z4Vorrang && w.z4Sicherheit && w.z4Ersichtlich) || w.z5

/-- **Befund (§ 217):** Geeignet ist das Wertpapier genau dann, wenn Z 1, 2, 3, 5 oder alle Bedingungen der Z 4 erfüllt sind. -/
theorem wertpapier_geeignet_gdw (w : Wertpapier) :
    w.geeignet = true ↔ (w.z1 = true ∨ w.z2 = true ∨ w.z3 = true ∨ (w.z4Vorrang = true ∧ w.z4Sicherheit = true ∧ w.z4Ersichtlich = true) ∨ w.z5 = true) := by
  simp [Wertpapier.geeignet, or_assoc, and_assoc]

/-- **Befund (§ 217 Z 4):** Fehlt eine der drei Bedingungen der Z 4 (und ist keine andere Ziffer erfüllt), ist das Wertpapier nicht geeignet. -/
theorem wertpapier_z4_nur_mit_allen :
    (Wertpapier.mk false false false true true false false).geeignet = false ∧ (Wertpapier.mk false false false true false true false).geeignet = false ∧
    (Wertpapier.mk false false false false true true false).geeignet = false ∧ (Wertpapier.mk false false false true true true false).geeignet = true := by
  decide

/-- **Befund (§ 217):** Ohne Erfüllung irgendeiner Ziffer ist das Wertpapier nicht geeignet. -/
theorem wertpapier_keine_ziffer_nicht_geeignet (w : Wertpapier) (h1 : w.z1 = false) (h2 : w.z2 = false) (h3 : w.z3 = false) (h5 : w.z5 = false)
    (h4 : w.z4Vorrang = false ∨ w.z4Sicherheit = false ∨ w.z4Ersichtlich = false) : w.geeignet = false := by
  obtain ⟨a, b, c, d, e, f, g⟩ := w
  rcases h4 with h | h | h <;> simp_all [Wertpapier.geeignet]

/-! ## § 221: Umschichtung bei Anlegung nach § 220 -/

/-- § 221: Der gesetzliche Vertreter hat jedenfalls eine andere Anlegung zu veranlassen, wenn das Vermögen nach § 220 angelegt ist und mit überwiegender Wahrscheinlichkeit
    ein nicht unbeträchtliches Vermögen dauerhaft geschmälert wird und die Umschichtung dem Wohl des Kindes entspricht (`ja`: Pflicht; `nein`: keine Pflicht nach § 221). -/
def umschichtung (imSinn220Angelegt : Bool) (ueberwiegendWahrscheinlich nichtUnbetraechtlich dauerhaft wohl : Wertung) : Wertung :=
  if imSinn220Angelegt then und (und ueberwiegendWahrscheinlich nichtUnbetraechtlich) (und dauerhaft wohl) else nein

/-- **Befund (§ 221):** Die Pflicht besteht genau dann, wenn das Vermögen nach § 220 angelegt ist und alle vier Wertungen feststehend zutreffen. -/
theorem umschichtung_gdw (a : Bool) (w1 w2 w3 w4 : Wertung) :
    umschichtung a w1 w2 w3 w4 = ja ↔ (a = true ∧ w1 = ja ∧ w2 = ja ∧ w3 = ja ∧ w4 = ja) := by
  cases a <;> cases w1 <;> cases w2 <;> cases w3 <;> cases w4 <;> simp [umschichtung, Wertung.und]

/-- **Befund (§ 221 „im Sinn des § 220 angelegtem Vermögen“):** Ist das Vermögen nicht nach § 220 angelegt, besteht keine Pflicht nach § 221. -/
theorem umschichtung_nur_bei_220 (w1 w2 w3 w4 : Wertung) : umschichtung false w1 w2 w3 w4 = nein := rfl

/-- **Befund (feststehend schlägt offen):** Steht eine Voraussetzung fest als „nein“, ist das Ergebnis „nein“, auch wenn die anderen offen sind. -/
theorem umschichtung_feststehend_nein_schlaegt_offen :
    umschichtung true nein offen offen offen = nein ∧ umschichtung true offen offen offen nein = nein ∧
    umschichtung true ja ja ja offen = offen := by
  decide

/-- **Befund (Monotonie):** Wird eine offene Wertung entschieden, ändert das ein entschiedenes Ergebnis nicht (Verfeinerung der Eingabe verfeinert das Ergebnis). -/
theorem umschichtung_monoton (a : Bool) {w1 w1' w2 w2' w3 w3' w4 w4' : Wertung} (h1 : w1 ⊑ w1') (h2 : w2 ⊑ w2') (h3 : w3 ⊑ w3') (h4 : w4 ⊑ w4') :
    umschichtung a w1 w2 w3 w4 ⊑ umschichtung a w1' w2' w3' w4' := by
  cases a
  · exact verfeinert_refl _
  · exact und_mono (und_mono h1 h2) (und_mono h3 h4)

/-- Beispiele (alle Ausgänge): Pflicht, keine Pflicht, offen, nicht nach § 220 angelegt. -/
theorem umschichtung_beispiele :
    umschichtung true ja ja ja ja = ja ∧ umschichtung true ja ja ja nein = nein ∧ umschichtung true ja offen ja ja = offen ∧
    umschichtung false ja ja ja ja = nein := by
  decide

end AustrianLawLean.ABGB.MuendelgeldAnlage
