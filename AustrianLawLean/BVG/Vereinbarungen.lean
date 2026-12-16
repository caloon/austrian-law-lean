import AustrianLawLean.Grundlagen.Wertung

/-!
# Vereinbarungen zwischen Bund und Ländern (Art 15a B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 15a (`NOR40045742`).

Das Modul erfasst den Abschluss von Vereinbarungen nach Art 15a (Gegenstand im Wirkungsbereich, Organ und Genehmigung des Nationalrates), die
Pflicht zur Kundmachung in zwei Lesarten, die Vereinbarungen der Länder untereinander, die Anwendung des völkerrechtlichen Vertragsrechts und die
Rechtswirkung nach der Rechtsprechung des OGH. Die Generalklausel der Kompetenzverteilung (Art 15 Abs 1) liegt in `BVG.Kompetenz`.

Zitate:
* **Art. 15a B-VG:**
  * Art 15a Abs 1 Satz 1: „Bund und Länder können untereinander Vereinbarungen über Angelegenheiten ihres jeweiligen Wirkungsbereiches schließen.“
  * Art 15a Abs 1 Satz 2: „Der Abschluss solcher Vereinbarungen namens des Bundes obliegt je nach dem Gegenstand der Bundesregierung oder den Bundesministern.“
  * Art 15a Abs 1 Satz 3: „Vereinbarungen, die auch die Organe der Bundesgesetzgebung binden sollen, dürfen nur von der Bundesregierung mit Genehmigung des Nationalrates abgeschlossen werden, wobei Art. 50 Abs. 3 auf solche Beschlüsse des Nationalrates sinngemäß anzuwenden ist; sie sind im Bundesgesetzblatt kundzumachen.“
  * Art 15a Abs 2: „Vereinbarungen der Länder untereinander können nur über Angelegenheiten ihres selbständigen Wirkungsbereiches getroffen werden und sind der Bundesregierung unverzüglich zur Kenntnis zu bringen.“
  * Art 15a Abs 3 Satz 1: „Die Grundsätze des völkerrechtlichen Vertragsrechtes sind auf Vereinbarungen im Sinne des Abs. 1 anzuwenden.“
  * Art 15a Abs 3 Satz 2: „Das Gleiche gilt auch für Vereinbarungen im Sinne des Abs. 2, soweit nicht durch übereinstimmende Verfassungsgesetze der betreffenden Länder anderes bestimmt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 15a (6 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0112759 (betrifft § 17 Abs 2 BWFG, die B-VG-Novelle 1988 und die Zuständigkeit für Zivilrechtsbestimmungen der Wohnbauförderung; die Vereinbarung nach Art 15a kommt nur als Hintergrund vor), RS0110286 (Rekursrecht des Tiroler Grundverkehrsreferenten, Exekutionsrecht), RS0106365 (Pflegeleistungen und Finalitätsprinzip), RS0106700 (Pflegevorsorge; Bund und Länder dürfen unterschiedliche Regelungen schaffen, auch wenn sie ein gemeinsames Ziel haben, das in einer Vereinbarung nach Art 15a festgelegt ist; das Modell enthält keine Regeln über die Gesetzgebung nach der Vereinbarung). Rechtssätze im Wortlaut:
* **Art. 15a, OGH RS0112551** (`ECLI:AT:OGH0002:1999:RS0112551`, 3Ob94/99s; 4Ob234/14m; 1Ob239/16b; 2017-05-24): »Die gemäß Art 15a B-VG geschlossene Vereinbarung zwischen dem Bund und den Ländern über zivilrechtliche Bestimmungen betreffend den Verkehr mit Baugrundstücken (BGBl 1993/260; für die Steiermark kundgemacht in LGBl 1993/134) ist kein von den Zivilgerichten anwendbares Recht, wie sich schon aus deren Art 1 ergibt, wonach [von den Ländern] die entsprechenden zivilrechtlichen Bestimmungen in Übereinstimmung mit den [in der Vereinbarung] folgenden Regelungen zu treffen sind. Dies entspricht auch der Rechtsprechung des Verfassungsgerichtshofes, wonach Vereinbarungen nach Art 15a B-VG nur die Vertragspartner (Bund und Länder) verpflichten und ohne Transformation keine Rechtswirkung gegenüber den Normunterworfenen entfalten (VfSlg 9.581; 9.886; 13.780; 14.146). […]« Das Modell: `Vereinbarungen.entfaltetRechtswirkung` (ohne Transformation keine Rechtswirkung gegenüber den Normunterworfenen).
* **Art. 15a, OGH RS0110640** (`ECLI:AT:OGH0002:1998:RS0110640`, 1Ob213/98z; 1998-08-25): »Auch die Privatwirtschaftsverwaltung kann durch Vereinbarungen nach Art 15a B-VG koordiniert werden.« Das Modell: `Vereinbarungen.gegenstandMoeglich` behandelt beide Verwaltungsarten gleich.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 15a Abs 1 Satz 3 sagt „sie sind im Bundesgesetzblatt kundzumachen“. Ob sich „sie“ nur auf die Vereinbarungen bezieht, die die Organe der Bundesgesetzgebung binden sollen, oder auf alle Vereinbarungen des Abs 1, sagt der Text nicht; das Modell rechnet beide Lesarten (`Vereinbarungen.lesarten_weichen_bei_nicht_bindenden`).
* Abs 1 Satz 3 verweist für die Beschlüsse des Nationalrates sinngemäß auf Art 50 Abs 3; dessen Inhalt gehört nicht zu diesem Paket und ist nicht modelliert.
* Abs 3 Satz 2 sagt „soweit“; das Modell behandelt eine abweichende Bestimmung der Länder als Ganzes.
* Abs 2 nennt keine Rechtsfolge, wenn die Bundesregierung nicht „unverzüglich“ unterrichtet wird.

## Befunde

* **Gegenstand (`gegenstandMoeglich`, `gegenstand_unabhaengig_von_verwaltung`):** Hoheits- und Privatwirtschaftsverwaltung können koordiniert werden (OGH RS0110640); entscheidend ist der Wirkungsbereich.
* **Abschluss (`abschlussOrdnungsgemaess`, `bundLandMoeglich`, `bindung_braucht_regierung_und_genehmigung`, `ohne_bindung_beide_organe`, `mangel_schlaegt_offen`):** Bindet die Vereinbarung die Bundesgesetzgebung, muss die Bundesregierung mit Genehmigung des Nationalrates abschließen; sonst genügt jedes der beiden Organe.
* **Kundmachung (`kundmachungspflichtig`):** Von der Lesart abhängig.
* **Länder untereinander (`laenderMoeglich`, `mitteilungAnBundesregierung`, `mitteilung_nur_laender`):** Nur im selbständigen Wirkungsbereich; die Bundesregierung ist zu unterrichten.
* **Vertragsrecht (`vertragsrechtAnwendbar`, `vertragsrecht_faelle`):** Immer bei Bund und Ländern, bei den Ländern untereinander nur ohne übereinstimmende abweichende Verfassungsgesetze.
* **Wirkung (`entfaltetRechtswirkung`, `wirkung_nur_mit_transformation`):** Nur die Vertragspartner sind gebunden; gegenüber den Normunterworfenen keine Wirkung ohne Transformation (mit Transformation sagt der Rechtssatz nichts).

**Annahmen:** (1) Das für den Gegenstand zuständige Organ des Bundes (Bundesregierung oder Bundesminister) wird nicht bestimmt; bei Bindung der Bundesgesetzgebung genügt nur die Bundesregierung. (2) Ob die Vereinbarung wirksam abgeschlossen ist, folgt aus den Bedingungen des Abs 1 nur als Möglichkeit (`Wertung`); die Rechtsfolge einer Verletzung der Form nennt der Text nicht. (3) Ob die Angelegenheit im Wirkungsbereich liegt, ist eine Wertung ohne Voreinstellung.

**Mutationstest:** `gegenstandMoeglich` ignoriert die Art der Verwaltung mit Absicht (OGH RS0110640), `laenderMoeglich` ist die Identität auf der Wertung; beide haben keinen gültigen Mutanten, `gegenstand_unabhaengig_von_verwaltung` damit keinen brechenden.

## Nicht modelliert

* Die Beschlussfassung im Nationalrat (Art 50 Abs 3), der Inhalt einzelner Vereinbarungen und ihre Umsetzung in Bundes- und Landesgesetzen, Landesverfassungsgesetze der Länder zu Abs 2 und 3, die Kundmachung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 15a B-VG: Vereinbarungen zwischen Bund und Ländern und der Länder untereinander, Kundmachungspflicht (zwei Lesarten), Rechtswirkung nach RS0112551 und RS0110640 | `bundLandMoeglich`, `kundmachungspflichtig`, `laenderMoeglich`, `entfaltetRechtswirkung`

namespace AustrianLawLean.BVG.Vereinbarungen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Parteien einer Vereinbarung nach Art 15a. -/
inductive Parteien where
  /-- Bund und Länder (Abs 1). -/
  | bundUndLaender
  /-- Länder untereinander (Abs 2). -/
  | laenderUntereinander
  deriving DecidableEq, Repr

/-- Das Organ, das namens des Bundes abschließt (Abs 1 Satz 2). -/
inductive BundesOrgan where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Ein Bundesminister. -/
  | bundesminister
  deriving DecidableEq, Repr

/-- Die Art der Verwaltung, die die Vereinbarung koordiniert. -/
inductive Verwaltung where
  /-- Hoheitsverwaltung. -/
  | hoheitsverwaltung
  /-- Privatwirtschaftsverwaltung. -/
  | privatwirtschaftsverwaltung
  deriving DecidableEq, Repr

/-- Eine Vereinbarung zwischen Bund und Ländern (Abs 1), soweit es für den Abschluss darauf ankommt. -/
structure BundLandVereinbarung where
  /-- Das Organ, das namens des Bundes abschließt. -/
  abschluss : BundesOrgan
  /-- Ob die Vereinbarung auch die Organe der Bundesgesetzgebung binden soll. -/
  bindetBundesgesetzgebung : Bool
  /-- Ob der Nationalrat den Abschluss genehmigt hat. -/
  nationalratGenehmigt : Bool
  /-- Die Art der Verwaltung, um die es geht (ohne Einfluss auf die Möglichkeit, siehe `gegenstandMoeglich`). -/
  verwaltung : Verwaltung
  /-- Ob die Angelegenheit zum jeweiligen Wirkungsbereich von Bund und Ländern gehört (Wertung). -/
  imWirkungsbereich : Wertung
  deriving DecidableEq, Repr

/-- Art 15a Abs 1 Satz 1 (mit OGH RS0110640): Ob der Gegenstand vereinbart werden kann. Die Angelegenheit muss in den Wirkungsbereich
    gehören (Wertung); auf die Art der Verwaltung kommt es nicht an: Auch die Privatwirtschaftsverwaltung kann koordiniert werden.
    @key art15a/abs1/satz1 -/
def gegenstandMoeglich (_ : Verwaltung) (imWirkungsbereich : Wertung) : Wertung := imWirkungsbereich

/-- Die Art der Verwaltung ist ohne Einfluss: Das Ergebnis ist genau die Wertung des Wirkungsbereiches (OGH RS0110640). Der Parameter bleibt, damit die
    Aussage des Rechtssatzes im Typ sichtbar ist; dass ein Parameter ohne Wirkung bleibt, ist hier gewollt (kein Fehler der Definition). -/
theorem gegenstand_unabhaengig_von_verwaltung (v : Verwaltung) (w : Wertung) : gegenstandMoeglich v w = w := rfl

/-- Art 15a Abs 1 Satz 2 und 3: Der Abschluss namens des Bundes obliegt je nach dem Gegenstand der Bundesregierung oder den Bundesministern.
    Eine Vereinbarung, die auch die Organe der Bundesgesetzgebung binden soll, darf nur von der Bundesregierung mit Genehmigung des
    Nationalrates abgeschlossen werden. Welches der beiden Organe nach dem Gegenstand zuständig ist, ist nicht modelliert.
    @key art15a/abs1/satz2, art15a/abs1/satz3 -/
def abschlussOrdnungsgemaess (v : BundLandVereinbarung) : Bool :=
  if v.bindetBundesgesetzgebung then decide (v.abschluss = .bundesregierung) && v.nationalratGenehmigt
  else true

/-- Ob die Vereinbarung nach Abs 1 zustande kommen kann: Der Gegenstand muss möglich und der Abschluss ordnungsgemäß sein. Ein
    feststehender Mangel des Abschlusses schlägt eine offene Wertung des Gegenstandes (`nein`).
    @key art15a/abs1 -/
def bundLandMoeglich (v : BundLandVereinbarung) : Wertung :=
  if abschlussOrdnungsgemaess v = false then nein else gegenstandMoeglich v.verwaltung v.imWirkungsbereich

/-- Bindet die Vereinbarung die Bundesgesetzgebung, genügt weder ein Bundesminister noch die Bundesregierung ohne Genehmigung des
    Nationalrates (beide Seiten). -/
theorem bindung_braucht_regierung_und_genehmigung :
    abschlussOrdnungsgemaess ⟨.bundesregierung, true, true, .hoheitsverwaltung, ja⟩ = true ∧
    abschlussOrdnungsgemaess ⟨.bundesregierung, true, false, .hoheitsverwaltung, ja⟩ = false ∧
    abschlussOrdnungsgemaess ⟨.bundesminister, true, true, .hoheitsverwaltung, ja⟩ = false ∧
    abschlussOrdnungsgemaess ⟨.bundesminister, false, false, .hoheitsverwaltung, ja⟩ = true := by decide

/-- Ohne Bindung der Bundesgesetzgebung kann die Bundesregierung wie der Bundesminister abschließen, ohne Genehmigung des Nationalrates. -/
theorem ohne_bindung_beide_organe (o : BundesOrgan) (g : Bool) (verw : Verwaltung) (w : Wertung) :
    abschlussOrdnungsgemaess ⟨o, false, g, verw, w⟩ = true := by
  simp [abschlussOrdnungsgemaess]

/-- Ein feststehender Mangel des Abschlusses schlägt die offene Wertung; ohne Mangel entscheidet der Wirkungsbereich. -/
theorem mangel_schlaegt_offen :
    bundLandMoeglich ⟨.bundesminister, true, true, .hoheitsverwaltung, offen⟩ = nein ∧
    bundLandMoeglich ⟨.bundesregierung, true, true, .hoheitsverwaltung, offen⟩ = offen ∧
    bundLandMoeglich ⟨.bundesregierung, true, true, .privatwirtschaftsverwaltung, ja⟩ = ja ∧
    bundLandMoeglich ⟨.bundesregierung, false, false, .hoheitsverwaltung, nein⟩ = nein := by decide

/-- Die Lesarten des Satzes 3: Auf wen sich „sie sind im Bundesgesetzblatt kundzumachen“ bezieht. -/
inductive Lesart where
  /-- Nur auf die Vereinbarungen, die auch die Organe der Bundesgesetzgebung binden sollen. -/
  | nurBindende
  /-- Auf alle Vereinbarungen des Abs 1. -/
  | alleDesAbsatzes
  deriving DecidableEq, Repr

/-- Art 15a Abs 1 Satz 3 letzter Halbsatz: Die Pflicht, die Vereinbarung im Bundesgesetzblatt kundzumachen, nach der gewählten Lesart.
    @key art15a/abs1/satz3 -/
def kundmachungspflichtig (l : Lesart) (bindetBundesgesetzgebung : Bool) : Bool :=
  match l with
  | .nurBindende => bindetBundesgesetzgebung
  | .alleDesAbsatzes => true

/-- Die Lesarten gehen genau bei Vereinbarungen auseinander, die die Bundesgesetzgebung nicht binden. -/
theorem lesarten_weichen_bei_nicht_bindenden (b : Bool) :
    kundmachungspflichtig .nurBindende b = kundmachungspflichtig .alleDesAbsatzes b ↔ b = true := by
  cases b <;> simp [kundmachungspflichtig]

/-- Art 15a Abs 2: Eine Vereinbarung der Länder untereinander kann nur über Angelegenheiten ihres selbständigen Wirkungsbereiches getroffen
    werden (Wertung). Sie ist der Bundesregierung unverzüglich zur Kenntnis zu bringen: Das ist eine Pflicht, keine Voraussetzung des
    Zustandekommens; der Text nennt keine Rechtsfolge.
    @key art15a/abs2 -/
def laenderMoeglich (imSelbstaendigenWirkungsbereich : Wertung) : Wertung := imSelbstaendigenWirkungsbereich

/-- Die Pflicht, die Bundesregierung zu unterrichten, trifft die Länder bei Vereinbarungen untereinander (`some true`); bei Vereinbarungen
    mit dem Bund sagt Abs 2 nichts (`none`).
    @key art15a/abs2 -/
def mitteilungAnBundesregierung : Parteien → Option Bool
  | .laenderUntereinander => some true
  | .bundUndLaender => none

/-- Nur Länder untereinander müssen der Bundesregierung berichten; bei Bund und Ländern gilt Abs 2 nicht. -/
theorem mitteilung_nur_laender :
    mitteilungAnBundesregierung .laenderUntereinander = some true ∧ mitteilungAnBundesregierung .bundUndLaender = none := ⟨rfl, rfl⟩

/-- Art 15a Abs 3: Die Grundsätze des völkerrechtlichen Vertragsrechtes sind anzuwenden: auf Vereinbarungen nach Abs 1 immer (Satz 1), auf
    Vereinbarungen der Länder untereinander, soweit nicht durch übereinstimmende Verfassungsgesetze der betreffenden Länder anderes bestimmt
    ist (Satz 2). Eine solche abweichende Bestimmung wird als Ganzes behandelt.
    @key art15a/abs3 -/
def vertragsrechtAnwendbar (p : Parteien) (uebereinstimmendeAbweichungDerLaender : Bool) : Bool :=
  match p with
  | .bundUndLaender => true
  | .laenderUntereinander => !uebereinstimmendeAbweichungDerLaender

/-- Bei Vereinbarungen mit dem Bund gilt das Vertragsrecht immer, bei denen der Länder untereinander nur ohne abweichende
    übereinstimmende Landesverfassungsgesetze (alle Fälle). -/
theorem vertragsrecht_faelle (a : Bool) :
    vertragsrechtAnwendbar .bundUndLaender a = true ∧
    vertragsrechtAnwendbar .laenderUntereinander false = true ∧ vertragsrechtAnwendbar .laenderUntereinander true = false := by
  exact ⟨rfl, rfl, rfl⟩

/-- Die Adressaten einer Vereinbarung nach Art 15a. -/
inductive Adressat where
  /-- Die Vertragspartner, Bund und Länder. -/
  | vertragspartner
  /-- Die Normunterworfenen. -/
  | normunterworfene
  deriving DecidableEq, Repr

/-- Rechtswirkung der Vereinbarung nach der Rechtsprechung (OGH RS0112551 mit VfSlg 9.581, 9.886, 13.780, 14.146): Sie verpflichtet die
    Vertragspartner; gegenüber den Normunterworfenen entfaltet sie ohne Transformation keine Rechtswirkung.
    `some true`: die Vertragspartner sind gebunden (nach dem Rechtssatz verpflichten Vereinbarungen nur die Vertragspartner); `some false`: ohne Transformation keine Wirkung
    gegenüber den Normunterworfenen; `none`: bei Transformation wirkt das transformierende Recht, was der Rechtssatz zur Vereinbarung selbst
    nicht sagt (die Umkehrung, dass sie dann selbst wirkt, ist nicht übernommen).
    @key art15a/abs1 -/
def entfaltetRechtswirkung (a : Adressat) (transformiert : Bool) : Option Bool :=
  match a with
  | .vertragspartner => some true
  | .normunterworfene => if transformiert then none else some false

/-- Ohne Transformation wirkt die Vereinbarung nur zwischen den Vertragspartnern; mit Transformation sagt der Rechtssatz nichts über die Vereinbarung selbst. -/
theorem wirkung_nur_mit_transformation :
    entfaltetRechtswirkung .vertragspartner false = some true ∧ entfaltetRechtswirkung .normunterworfene false = some false ∧
    entfaltetRechtswirkung .normunterworfene true = none := by decide

end AustrianLawLean.BVG.Vereinbarungen
