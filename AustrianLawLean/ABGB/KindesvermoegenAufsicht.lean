import AustrianLawLean.Grundlagen.Wertung

/-!
# Vermögen des Kindes: Überwachung, Veräußerung, Entgegennahme von Zahlungen (§§ 214, 222, 223, 224 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 214 (`NOR40204922`, Überschrift „b) in Angelegenheiten der Vermögensverwaltung Überwachung der Vermögensverwaltung“), § 222 (`NOR40193016`, „Veräußerung von beweglichem Vermögen“), § 223 (`NOR40193017`, „Veräußerung von unbeweglichem Gut“), § 224 (`NOR40193018`, „Entgegennahme von Zahlungen“). Die Anlegung von Mündelgeld (§§ 215 bis 221) steht in `ABGB.MuendelgeldAnlage` und `ABGB.MuendelsichereLiegenschaften`. Für die Eltern verweist § 164 Abs 1 auf die §§ 215 bis 223 „sinngemäß“ (, nur gelesen, nicht zitiert); die Vertretung des Kindes (§ 167 Abs 3, § 168) und die Genehmigung durch das Gericht stehen in anderen Paketen.

Zitate:
* **§ 214 Abs 1 ABGB:** „Die mit der gesetzlichen Vertretung in Angelegenheiten der Vermögensverwaltung betraute Person hat bei Antritt der Obsorge nach gründlicher Erforschung des Vermögensstandes dem Gericht gegenüber das Vermögen im Einzelnen anzugeben und – ausgenommen ein Kinder- und Jugendhilfeträger – in weiterer Folge Rechnung zu legen. Das Gericht hat die Tätigkeit des gesetzlichen Vertreters zur Vermeidung einer Gefährdung des Wohls des Kindes zu überwachen und die dazu notwendigen Aufträge zu erteilen. Näheres wird in den Verfahrensgesetzen bestimmt.“
* **§ 214 Abs 2 ABGB:** „Auf Vertretungshandlungen und Einwilligungen in Vermögensangelegenheiten ist § 167 Abs. 3 und § 168 sinngemäß anzuwenden.“
* **§ 222 ABGB:** „Bewegliches Vermögen, außer Mündelgeld oder im Sinn der §§ 216 bis 220 veranlagtes Vermögen, darf nur soweit verwertet werden, als dies zur Befriedigung der gegenwärtigen oder zukünftigen Bedürfnisse des Kindes nötig ist oder sonst dem Wohl des Kindes entspricht.“
* **§ 223 ABGB:** „Ein unbewegliches Gut oder ein Anteil an einem solchen darf nur im Notfall oder zum offenbaren Vorteil des Kindes veräußert werden.“
* **§ 224 ABGB:** „Der gesetzliche Vertreter kann 10 000 Euro übersteigende Zahlungen an das Kind nur entgegennehmen und darüber quittieren, wenn er dazu vom Gericht im Einzelfall oder allgemein ermächtigt wurde oder eine gerichtliche Genehmigung des Wechsels der Anlageform vorliegt. Fehlt eine solche Ermächtigung oder Genehmigung, so wird der Schuldner durch Zahlung an den Vertreter von seiner Schuld nur befreit, wenn das Gezahlte noch im Vermögen des Kindes vorhanden ist oder für dessen Zwecke verwendet wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 214 (3 Treffer, alle gelesen), § 222 (7 Treffer, alle gelesen), § 223 (6 Treffer, alle gelesen), § 224 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 224, OGH RS0135260** (`ECLI:AT:OGH0002:2024:RS0135260`): »§ 224 ABGB zielt ausschließlich auf den Schutz der vertretenen Personen vor vermögensrechtlichen Nachteilen beim Erhalt von Zahlungen mit schuldbefreiender Wirkung und nicht auf den Schutz des Vertragspartners ab.« Das Modell setzt das als Aussage über die Schuldbefreiung um (`schuldner_befreit_nur_wenn_vermoegen`); der Rechtssatz sagt nichts Weitergehendes.
* **§ 224, OGH RS0133259** (`ECLI:AT:OGH0002:2020:RS0133259`): »Der Gesetzgeber hat auf die Rechtsprechung, wonach der Verweis in § 149 Abs 1 aF ABGB (nunmehr § 164 Abs 1 ABGB) nur die Anlegung von Mündelgeld und nicht auch die Entgegennahme von Zahlungen betrifft, reagiert, indem in § 164 Abs 1 ABGB nur mehr auf die §§ 215 bis 223 ABGB – und damit nicht auch auf § 224 ABGB über die Entgegennahme von Zahlungen – verwiesen wird.« Das betrifft die Eltern und ist nicht Gegenstand dieses Moduls.
* **§ 223, OGH RS0133180** (`ECLI:AT:OGH0002:2020:RS0133180`): »Bei einer vermögenslosen und amtswegig gelöschten Gesellschaft in Liquidation kann eine Dereliktion einer wertlosen Liegenschaft im Sinne des § 223 ABGB von Vorteil sein, zumal die Gesellschaft damit von Verkehrssicherungs- und Erhaltungspflichten befreit wird.« Der Rechtssatz sagt „von Vorteil“, nicht „offenbarer Vorteil“; das Modell übernimmt nur, dass ein Vorteil bei der Dereliktion möglich ist (`dereliktion_moeglich`).
* **Nicht verwertet:** Die übrigen Treffer betreffen die Fassung vor dem Kindschafts- und Namensrechts-Änderungsgesetz 2013 oder andere Fragen: zu § 214 **RS0037887** und **RS0114200** (Unterhaltssachwalter, alte Fassung) und **RS0130542** (Amtshaftung für eine Rechtskraftbestätigung); zu § 222 **RS0005755**, **RS0008077**, **RS0044138**, **RS0006050**, **RS0044139**, **RS0044091**, **RS0008099**; zu § 223 **RS0007598**, **RS0044138**, **RS0006050**, **RS0007580**. **RS0081747** (`ECLI:AT:OGH0002:1995:RS0081747`): »… dem Willen des Gesetzgebers entsprechend, wird im allgemeinen ein äußerst strenger Maßstab angelegt werden müssen, um das unbewegliche Vermögen des Mündels seiner großen wirtschaftlichen Bedeutung wegen zu erhalten« betrifft nach der Normenkette des RIS den § 232 in früherer Zählung (gefunden bei der Abfrage zu § 232 und § 275); dass er die Vorgängerin des § 223 betrifft, ist eine Zuordnung aus dem Wortlaut „offenbaren Vorteil“ und nicht Inhalt des Rechtssatzes (Analogie), und er wird deshalb nicht als Beleg für § 223 verwendet.

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): Zum geltenden Text fand sich keine Entscheidung, die vom Wortlaut abweicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 214 Abs 2 verweist auf § 167 Abs 3 und § 168 „sinngemäß“; welche Teile des § 167 Abs 3 (Zustimmung des anderen Elternteils, Genehmigung des Gerichts) bei einer anderen Person als den Eltern anzuwenden sind, sagt der Wortlaut nicht. Das Modell führt den Verweis nicht aus (nicht modelliert).
* § 222 sagt „nur soweit … nötig ist oder sonst dem Wohl des Kindes entspricht“: Die beiden Fälle sind Wertungen; das Modell verbindet sie mit „oder“ und lässt die Wertungen offen.
* § 223 sagt „im Notfall oder zum offenbaren Vorteil“: Ob der Notfall selbst als Tatsache feststeht oder auch Wertung ist, sagt der Wortlaut nicht. Das Modell nimmt ihn als Tatsache der Eingabe.
* § 224 Satz 1 verlangt die Ermächtigung „oder“ die Genehmigung des Wechsels der Anlageform; das Modell liest das als ‚mindestens eines von beiden‘ (`darf_entgegennehmen_gdw`).

## Befunde

* **§ 214 Abs 1: Die Vermögensangabe gilt für jede mit der Vermögensverwaltung betraute Person, die Rechnungslegung nicht für den Kinder- und Jugendhilfeträger (`pflichten214_gdw`, `angabe_immer`, `kjh_keine_rechnung`).**
* **§ 222: Bewegliches Vermögen außerhalb des Mündelgeldes darf nur verwertet werden, wenn die Verwertung nötig ist oder dem Wohl des Kindes entspricht; Mündelgeld und das nach den §§ 216 bis 220 veranlagte Vermögen sind ausgenommen (`verwertung222`, `muendel_ausgenommen`, `nicht_noetig_nicht_wohl_unzulaessig`, `noetig_zulaessig`).**
* **§ 223: Unbewegliches Gut darf nur im Notfall oder zum offenbaren Vorteil veräußert werden (`veraeusserung223`, `ohne_notfall_ohne_vorteil_unzulaessig`, `notfall_zulaessig_auch_bei_offenem_vorteil`).**
* **§ 224: Zahlungen über 10 000 Euro darf der Vertreter nur mit Ermächtigung oder genehmigtem Wechsel der Anlageform entgegennehmen; ohne sie wird der Schuldner nur befreit, wenn das Gezahlte noch im Vermögen des Kindes ist oder für dessen Zwecke verwendet wurde (`darf_entgegennehmen_gdw`, `grenze_zehntausend`, `schuldner_befreit_nur_wenn_vermoegen`).**

**Annahmen:** (1) „Nötig“, „dem Wohl entspricht“ und „offenbarer Vorteil“ sind Wertungen (`Wertung`), Notfall, Ermächtigung, Genehmigung und die Tatsachen der Verwendung sind Tatsachen der Eingabe ohne Voreinstellung. (2) Beträge sind ganze Cent; „10 000 Euro übersteigende“ heißt: mehr als 1 000 000 Cent. (3) Ein „Anteil“ an einem unbeweglichen Gut zählt als unbewegliches Gut.

## Nicht modelliert

* § 214: Das Verfahren der Rechnungslegung und der Aufträge (Verfahrensgesetze), der Verweis des Abs 2 auf § 167 Abs 3 und § 168, die Aufsicht über den Kinder- und Jugendhilfeträger als Unterhaltssachwalter.
* § 222: Der Begriff des Mündelgeldes und die Einzelheiten der Verwertung (Inventar, Schätzung), die Form des Verkaufs.
* § 223: Die gerichtliche Genehmigung der Veräußerung (andere Normen), die Dereliktion außerhalb des RS0133180 und die Abgrenzung des Notfalls.
* § 224: Der Inhalt einer allgemeinen Ermächtigung, die Quittung, das Gerichtsverfahren; die Anwendung auf die Eltern (§ 164 Abs 1) und auf den Erwachsenenvertreter (§ 258 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 214, 222, 223, 224 ABGB, OGH RS0135260, RS0133259, RS0133180 | `pflichten214_gdw`, `ohne_notfall_ohne_vorteil_unzulaessig`, `notfall_zulaessig_auch_bei_offenem_vorteil`, `grenze_zehntausend`, `schuldner_befreit_nur_wenn_vermoegen`

namespace AustrianLawLean.ABGB.KindesvermoegenAufsicht

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 214 Abs 1: Vermögensangabe und Rechnungslegung -/

/-- Die Pflichten der mit der Vermögensverwaltung betrauten Person nach § 214 Abs 1 Satz 1. -/
structure Pflichten214 where
  /-- Das Vermögen bei Antritt der Obsorge im Einzelnen dem Gericht angeben. -/
  angabe : Bool
  /-- In weiterer Folge Rechnung legen. -/
  rechnung : Bool
  deriving DecidableEq, Repr

/-- § 214 Abs 1: Angabe immer, Rechnungslegung nicht für den Kinder- und Jugendhilfeträger. -/
def pflichten214 (istKinderUndJugendhilfetraeger : Bool) : Pflichten214 where
  angabe := true
  rechnung := !istKinderUndJugendhilfetraeger

/-- **Befund (§ 214 Abs 1):** Die Angabe des Vermögens bei Antritt trifft jede Person, auch den Träger. -/
theorem angabe_immer (k : Bool) : (pflichten214 k).angabe = true := rfl

/-- **Befund (§ 214 Abs 1 „ausgenommen ein Kinder- und Jugendhilfeträger“):** Der Träger legt keine Rechnung; jede andere Person schon. -/
theorem kjh_keine_rechnung : (pflichten214 true).rechnung = false ∧ (pflichten214 false).rechnung = true := by
  decide

/-- **Befund (§ 214 Abs 1):** Die Pflichten sind genau: Angabe immer, Rechnung außer beim Träger. -/
theorem pflichten214_gdw (k : Bool) (p : Pflichten214) :
    pflichten214 k = p ↔ (p.angabe = true ∧ p.rechnung = !k) := by
  obtain ⟨a, r⟩ := p
  cases k <;> cases a <;> cases r <;> simp [pflichten214]

/-! ## §§ 222 und 223: Veräußerung -/

/-- Ergebnis der Prüfung einer Veräußerung oder Verwertung. -/
inductive Ergebnis where
  /-- Die Verwertung (Veräußerung) ist zulässig. -/
  | zulaessig
  /-- Sie ist unzulässig. -/
  | unzulaessig
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  /-- Die Vorschrift regelt den Gegenstand nicht (Ausnahme oder andere Art von Vermögen). -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- Ein Wertungsergebnis als Ergebnis der Prüfung. -/
def Ergebnis.vonWertung : Wertung → Ergebnis
  | .ja => .zulaessig
  | .nein => .unzulaessig
  | .offen => .offen

/-- § 222: Bewegliches Vermögen, außer Mündelgeld oder nach den §§ 216 bis 220 veranlagtes Vermögen, darf nur verwertet werden, soweit dies nötig ist oder dem Wohl des Kindes
    entspricht. -/
def verwertung222 (beweglich muendelOderVeranlagt : Bool) (noetig wohl : Wertung) : Ergebnis :=
  if !beweglich || muendelOderVeranlagt then .ausgenommen else Ergebnis.vonWertung (oder noetig wohl)

/-- **Befund (§ 222 „außer Mündelgeld“):** Mündelgeld und veranlagtes Vermögen sowie unbewegliches Vermögen sind von § 222 nicht erfasst, was immer die Wertungen sagen. -/
theorem muendel_ausgenommen (b m : Bool) (n w : Wertung) (h : b = false ∨ m = true) : verwertung222 b m n w = .ausgenommen := by
  rcases h with h | h <;> simp [verwertung222, h]

/-- **Befund (§ 222):** Ist die Verwertung nötig, ist sie zulässig, auch wenn offen ist, ob sie dem Wohl entspricht. -/
theorem noetig_zulaessig (w : Wertung) : verwertung222 true false ja w = .zulaessig := by
  cases w <;> rfl

/-- **Befund (§ 222):** Ist die Verwertung weder nötig noch dem Wohl entsprechend, ist sie unzulässig. -/
theorem nicht_noetig_nicht_wohl_unzulaessig : verwertung222 true false nein nein = .unzulaessig := rfl

/-- **Befund (§ 222):** Entspricht die Verwertung dem Wohl, ist sie zulässig, auch wenn sie nicht nötig ist. -/
theorem wohl_genuegt : verwertung222 true false nein ja = .zulaessig := rfl

/-- § 223: Ein unbewegliches Gut oder ein Anteil daran darf nur im Notfall oder zum offenbaren Vorteil des Kindes veräußert werden. -/
def veraeusserung223 (unbeweglich notfall : Bool) (offenbarerVorteil : Wertung) : Ergebnis :=
  if !unbeweglich then .ausgenommen else Ergebnis.vonWertung (oder (ofBool notfall) offenbarerVorteil)

/-- **Befund (§ 223):** Ohne Notfall und ohne offenbaren Vorteil ist die Veräußerung unzulässig. -/
theorem ohne_notfall_ohne_vorteil_unzulaessig : veraeusserung223 true false nein = .unzulaessig := rfl

/-- **Befund (§ 223 „im Notfall“):** Im Notfall ist die Veräußerung zulässig, auch wenn offen ist, ob sie zum offenbaren Vorteil gereicht. -/
theorem notfall_zulaessig_auch_bei_offenem_vorteil (v : Wertung) : veraeusserung223 true true v = .zulaessig := by
  cases v <;> rfl

/-- **Befund (§ 223 „zum offenbaren Vorteil“):** Ein offenbarer Vorteil genügt ohne Notfall. -/
theorem vorteil_genuegt : veraeusserung223 true false ja = .zulaessig := rfl

/-- **Befund (RS0133180, nur das im Rechtssatz Gesagte):** Kann die Dereliktion einer wertlosen Liegenschaft von Vorteil sein (hier als feststehender Vorteil eingegeben), ist
    sie ohne Notfall zulässig; ist der Vorteil offen, bleibt das Ergebnis offen. -/
theorem dereliktion_moeglich : veraeusserung223 true false ja = .zulaessig ∧ veraeusserung223 true false offen = .offen := by
  decide

/-- Beispiele (alle Ausgänge): zulässig, unzulässig, offen, ausgenommen. -/
theorem veraeusserung_beispiele :
    verwertung222 true false offen nein = .offen ∧ verwertung222 true false nein nein = .unzulaessig ∧
    verwertung222 false false ja ja = .ausgenommen ∧ veraeusserung223 false true ja = .ausgenommen ∧
    veraeusserung223 true false offen = .offen ∧ veraeusserung223 true true nein = .zulaessig := by
  decide

/-! ## § 224: Entgegennahme von Zahlungen -/

/-- Die Grenze des § 224 in Cent (10 000 Euro). -/
def grenzeCent : Nat := 1000000

/-- Eine Zahlung an das Kind, die der gesetzliche Vertreter entgegennehmen will. Keine Voreinstellungen. -/
structure Zahlung where
  /-- Betrag in Cent. -/
  betrag : Nat
  /-- Das Gericht hat den Vertreter im Einzelfall oder allgemein ermächtigt. -/
  ermaechtigt : Bool
  /-- Eine gerichtliche Genehmigung des Wechsels der Anlageform liegt vor. -/
  wechselGenehmigt : Bool
  /-- Das Gezahlte ist noch im Vermögen des Kindes vorhanden. -/
  nochImVermoegen : Bool
  /-- Das Gezahlte wurde für Zwecke des Kindes verwendet. -/
  fuerZweckeVerwendet : Bool
  deriving DecidableEq, Repr

/-- § 224 Satz 1: Der Vertreter kann Zahlungen über 10 000 Euro nur mit Ermächtigung oder genehmigtem Wechsel der Anlageform entgegennehmen und darüber quittieren. -/
def Zahlung.darfEntgegennehmen (z : Zahlung) : Bool :=
  decide (z.betrag ≤ grenzeCent) || z.ermaechtigt || z.wechselGenehmigt

/-- § 224 Satz 2: Fehlt die Ermächtigung oder Genehmigung, wird der Schuldner nur befreit, wenn das Gezahlte noch im Vermögen des Kindes ist oder für dessen Zwecke verwendet wurde. -/
def Zahlung.schuldnerBefreit (z : Zahlung) : Bool :=
  z.darfEntgegennehmen || z.nochImVermoegen || z.fuerZweckeVerwendet

/-- **Befund (§ 224 Satz 1):** Der Vertreter darf entgegennehmen, wenn der Betrag nicht über 10 000 Euro liegt, oder ermächtigt ist, oder der Wechsel genehmigt ist. -/
theorem darf_entgegennehmen_gdw (z : Zahlung) :
    z.darfEntgegennehmen = true ↔ (z.betrag ≤ grenzeCent ∨ z.ermaechtigt = true ∨ z.wechselGenehmigt = true) := by
  simp [Zahlung.darfEntgegennehmen, or_assoc]

/-- **Befund (§ 224 „übersteigende“):** Genau 10 000 Euro darf der Vertreter ohne Ermächtigung entgegennehmen, 10 000,01 Euro nicht. -/
theorem grenze_zehntausend (e w n v : Bool) :
    (Zahlung.mk 1000000 false false n v).darfEntgegennehmen = true ∧ (Zahlung.mk 1000001 false false n v).darfEntgegennehmen = false ∧
    (Zahlung.mk 1000001 true w n v).darfEntgegennehmen = true ∧ (Zahlung.mk 1000001 e true n v).darfEntgegennehmen = true := by
  cases e <;> cases w <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund (§ 224 Satz 2, RS0135260):** Ohne Ermächtigung und Genehmigung ist der Schuldner einer Zahlung über 10 000 Euro genau dann befreit, wenn das Gezahlte noch im Vermögen
    des Kindes ist oder für dessen Zwecke verwendet wurde. -/
theorem schuldner_befreit_nur_wenn_vermoegen (b : Nat) (n v : Bool) (h : grenzeCent < b) :
    (Zahlung.mk b false false n v).schuldnerBefreit = true ↔ (n = true ∨ v = true) := by
  have : ¬ b ≤ grenzeCent := by omega
  simp [Zahlung.schuldnerBefreit, Zahlung.darfEntgegennehmen, this]

/-- Beispiele (alle Ausgänge): kleine Zahlung, große Zahlung ohne und mit Ermächtigung, Befreiung durch Verwendung, keine Befreiung. -/
theorem zahlung_beispiele :
    (Zahlung.mk 50000 false false false false).schuldnerBefreit = true ∧
    (Zahlung.mk 2000000 false false false false).schuldnerBefreit = false ∧
    (Zahlung.mk 2000000 true false false false).schuldnerBefreit = true ∧
    (Zahlung.mk 2000000 false false false true).schuldnerBefreit = true ∧
    (Zahlung.mk 2000000 false false true false).darfEntgegennehmen = false := by
  decide

end AustrianLawLean.ABGB.KindesvermoegenAufsicht
