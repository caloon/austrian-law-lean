import AustrianLawLean.Grundlagen.Auslegungsquellen
import AustrianLawLean.Grundlagen.Diagramm
import AustrianLawLean.Grundlagen.Stufenbau

/-!
# Der Stufenbau als Diagramm (Seite „Stufenbau“)

Dieses Modul zitiert keine Norm und keine Entscheidung. Alle Belege stehen in `Grundlagen/Stufenbau.lean` (Dateikopf: Belege, Rechtsprechung,
Spannungen) und, für die Erlässe und Richtlinien der Verwaltung, in `Grundlagen/Auslegungsquellen.lean`; hier kommt keine Rechtsaussage hinzu. Das Modul
zeichnet die dortigen Modelle als Diagramm (DOT, `Grundlagen/Diagramm.lean`) für die Seite „Stufenbau“ der Webseite und beweist, dass die Zeichnung zum
Modell passt.

## Was modelliert ist

* **`stufenbau`:** Ein Knoten je `Stufenbau.Stufe` (zehn Knoten, Kennung `kennung`), ein Pfeil je unmittelbarer Rangbeziehung `Stufenbau.direkt`
  (`a → b` heißt: `a` steht unmittelbar über `b`; die Beschriftung nennt den Artikel, den der Dateikopf von `Stufenbau.lean` als Beleg führt),
  zwei Gruppen (Unionsrecht; österreichisches Recht), ein gestrichelter blauer Pfeil für den Anwendungsvorrang vom Unionsrecht zu jeder nationalen Stufe
  und zwei punktierte Linien ohne Pfeilspitze für die dort genannten Unvergleichbarkeiten (Bundes- und Landesgesetz; Bundes- und Landesverordnung). Die
  Höhe im Bild ist keine Rangangabe; nur Pfeile zählen. Nicht gezeichnet ist die transitive Hülle (`Stufenbau.hoeherB`): Wer über wem steht, folgt aus
  den Pfeilen durch Weiterverfolgen. Dazu ein dritter, gestrichelter Rahmen „Verwaltungsintern, ohne Rang“ mit einem Knoten für die Erlässe und Richtlinien
  der Verwaltung (`erlassKnoten`). Er ist **keine** `Stufe`; von ihm gehen nur punktierte Linien ohne Pfeilspitze aus (`erlassKanten`): „legt aus“ zu
  Bundesgesetz und Bundesverordnung und „als Weisung: bindet Verwaltungsorgane, nicht Gerichte“ zum Einzelakt.
* **`konfliktDiagramm`:** Der Ablauf von `Stufenbau.entscheide` für eine `Stufenbau.Metaregel`: Die Regeln der Metaregel werden der Reihe nach befragt;
  die erste Regel, die nicht offen lässt, entscheidet (die erste Norm geht vor, die zweite geht vor); lässt keine Regel eine Entscheidung zu, ist das
  Ergebnis offen. Die Metaregel ist ein Parameter; gezeichnet wird eine Reihenfolge (`konfliktBeispiel`: lex superior, lex specialis, lex posterior)
  mit markiertem Weg für ein Beispiel des Moduls. `konfliktWeg` ist der Weg durch das Diagramm.
* **`fehlerkalkuelDiagramm`:** Der Ablauf von `Stufenbau.anwendbar`: aufgehoben (und ab wann), Anlassfall, Anwendungsvorrang. Ob die Norm rangwidrig ist, wird
  nicht gefragt (`Stufenbau.rangwidrigkeit_allein_beendet_nichts`). `fehlerkalkuelWeg` ist der Weg.

## Befunde

* **Der Graph passt zum Modell (`stufenbau_wohlgeformt`, `knoten_zahl`, `knoten_je_stufe`, `direkt_kante`, `rangkante_direkt`, `anzahl_rangkanten`):** Es gibt
  einen Knoten je Stufe (zehn), die Kennungen sind verschieden (`kennung_injektiv`), jede `direkt`-Beziehung ist ein Pfeil und jeder Rang-Pfeil kommt von einer
  `direkt`-Beziehung (neun Pfeile).
* **Rang-Pfeile verbinden nie Union und national (`direkt_nicht_ueber_die_grenze`):** Das Unionsrecht ist im Modell aus der Rangordnung herausgehalten; der
  Anwendungsvorrang ist der eine gestrichelte Pfeil.
* **Die Gruppen sind genau die Stufen (`unionsgruppe_genau_union`, `nationalgruppe_genau_national`) und der Pfeil des Anwendungsvorrangs verbindet sie
  (`vorrang_kante_passt`, `anwendungsvorrang_zwischen_den_gruppen`):** Jede Unionsstufe hat Anwendungsvorrang vor jeder nationalen Stufe und sonst gibt es
  keinen Anwendungsvorrang.
* **Die grauen punktierten Linien verbinden unvergleichbare Stufen (`unvergleichbar_passt`).**
* **Erlässe und Richtlinien haben keinen Rang (`erlass_linien_ohne_rang`, `verwaltungsgruppe_nur_erlass`, `keine_rangkante_zu_erlaessen`,
  `erlass_keine_stufe`, `erlass_passt_zum_modell`):** Jede Linie an ihrem Knoten ist punktiert und ohne Pfeilspitze; er steht allein in einem eigenen Rahmen. Dass
  er keine Stufe ist und kein Pfeil aus `rangKanten` zu ihm führt, folgt schon aus den Definitionen (eigene Kennung; `rangKanten` läuft nur über `Stufe.alle`); die
  beiden Sätze halten das fest und belegen das Recht nicht. `erlass_passt_zum_modell` rechnet `Auslegungsquellen.bindung` für einen Erlass aus, der eine Weisung
  ohne Außenwirkung ist: Er bindet das nachgeordnete Organ, nicht das Gericht. Dass die Beschriftung der Linie dasselbe sagt, prüft kein Satz.
* **Der Konfliktablauf endet dort, wo `entscheide` endet (`konfliktWeg_endet`)** und hat drei Endknoten (die Ausgänge von `Stufenbau.Ausgang`,
  `konfliktDiagramm_zaehlen`); der markierte Weg des Beispiels ist der, den die Entscheidung nimmt (`konfliktBeispiel_weg`).
* **Der Weg des Fehlerkalküls endet im Ergebnis von `anwendbar` (`fehlerkalkuelWeg_endet`, `anwendbar_iff_weg`)** und folgt den Kanten des Diagramms
  (`fehlerkalkuelWeg_folgt_kanten`).

## Nicht modelliert

* Die Zeichnung selbst (Anordnung, Farben, Lesbarkeit) macht `dot`; ob das Ergebnis gut lesbar ist, prüft kein Satz.
* Was `Stufenbau.lean` nicht modelliert, bleibt weg; die Farben nach Ebene (Verfassung, Gesetz, Verordnung, Einzelakt) sind Gestaltung, keine Aussage.
* Der Anwendungsvorrang ist als ein Pfeil von Gruppe zu Gruppe gezeichnet; dass für Verfassungsrecht nur eine Annahme dahintersteht, steht in der
  Beschriftung und im Dateikopf von `Stufenbau.lean`.
* Erlässe und Richtlinien legen auch Landesgesetze und Landesverordnungen aus (Erlässe der Länder); gezeichnet sind nur die Linien zum Bundesrecht. Ein Erlass
  mit Außenwirkung ist nach seinem Inhalt eine Verordnung (`Auslegungsquellen.aussenwirkung_ist_verordnung`) und gehört dann zum Knoten der Verordnung; das
  Bild zeigt diesen Übergang nicht.
* Das Fehlerkalkül-Diagramm zeigt nur `anwendbar`; es verbindet die Konfliktentscheidung nicht mit der Anwendbarkeit, denn `Stufenbau.lean` tut das ausdrücklich
  nicht (`entscheide` sagt nicht, welche Norm das Gericht anzuwenden hat).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Der Stufenbau aus `Grundlagen/Stufenbau.lean` als Diagramm (keine neue Norm): ein Knoten je Stufe, ein Pfeil je unmittelbarer Rangbeziehung, Unionsrecht als eigene Gruppe mit gestricheltem Anwendungsvorrang-Pfeil, Erlässe und Richtlinien der Verwaltung als eigener Rahmen ohne Rang; Ablauf der Normkonflikt-Entscheidung und des Fehlerkalküls mit Weg durch das Diagramm; Seite „Stufenbau“ | `stufenbau_wohlgeformt`, `direkt_kante`, `rangkante_direkt`, `direkt_nicht_ueber_die_grenze`, `anwendungsvorrang_zwischen_den_gruppen`, `unvergleichbar_passt`, `keine_rangkante_zu_erlaessen`, `erlass_linien_ohne_rang`, `konfliktWeg_endet`, `fehlerkalkuelWeg_endet`, `fehlerkalkuelWeg_folgt_kanten`

namespace AustrianLawLean.Grundlagen.StufenbauDiagramm

open AustrianLawLean.Grundlagen.Stufenbau (Stufe direkt hoeherB anwendungsvorrang Metaregel Regel Ausgang Norm Lage vorTag urteil entscheide
  anwendbar anwendbarOhneUnionsrecht)
open AustrianLawLean.Grundlagen.Diagramm

/-! ## Der Graph der Stufen -/

/-- Jede Stufe kommt in `Stufe.alle` vor. -/
theorem mem_alle (s : Stufe) : s ∈ Stufe.alle := by
  cases s <;> decide

/-- Kennung des Knotens einer Stufe im DOT-Text. -/
def kennung : Stufe → String
  | .unionPrimaer => "unionPrimaer"
  | .unionSekundaer => "unionSekundaer"
  | .baugesetz => "baugesetz"
  | .bundesverfassung => "bundesverfassung"
  | .landesverfassung => "landesverfassung"
  | .bundesgesetz => "bundesgesetz"
  | .landesgesetz => "landesgesetz"
  | .verordnungBund => "verordnungBund"
  | .verordnungLand => "verordnungLand"
  | .einzelakt => "einzelakt"

/-- Verschiedene Stufen haben verschiedene Kennungen. -/
theorem kennung_injektiv (a b : Stufe) (h : kennung a = kennung b) : a = b := by
  cases a <;> cases b <;> first | rfl | (exfalso; revert h; decide)

/-- Beschriftung des Knotens (die Bezeichnungen aus dem Dateikopf von `Stufenbau.lean`). -/
def titel : Stufe → String
  | .unionPrimaer => "Unionsprimärrecht\n(Verträge)"
  | .unionSekundaer => "Unionssekundärrecht\n(Verordnungen, Richtlinien,\nBeschlüsse)"
  | .baugesetz => "Baugesetze\n(Grundprinzipien der\nBundesverfassung)"
  | .bundesverfassung => "Sonstiges\nBundesverfassungsrecht"
  | .landesverfassung => "Landesverfassungsrecht"
  | .bundesgesetz => "Einfaches Bundesgesetz"
  | .landesgesetz => "Einfaches Landesgesetz"
  | .verordnungBund => "Bundesverordnung"
  | .verordnungLand => "Landesverordnung"
  | .einzelakt => "Einzelakt\n(Bescheid, Urteil)"

/-- Füllfarbe nach Ebene: Unionsrecht blau, Verfassung violett, Gesetz grün, Verordnung gelb, Einzelakt orange. Gestaltung, keine Aussage. -/
def ebenenfarbe : Stufe → String
  | .unionPrimaer => "#cfe3f5"
  | .unionSekundaer => "#cfe3f5"
  | .baugesetz => "#e2d3f0"
  | .bundesverfassung => "#e2d3f0"
  | .landesverfassung => "#e2d3f0"
  | .bundesgesetz => "#c7e9c0"
  | .landesgesetz => "#c7e9c0"
  | .verordnungBund => "#ffe9a8"
  | .verordnungLand => "#ffe9a8"
  | .einzelakt => "#f9d5b0"

/-- Der Knoten einer Stufe. -/
def stufeKnoten (s : Stufe) : Knoten :=
  { id := kennung s, beschriftung := titel s, art := .zwischen, fuellung := some (ebenenfarbe s) }

/-- Der Beleg einer unmittelbaren Rangbeziehung, kurz (Artikel des B-VG, wo nichts anderes steht; die Belege im Wortlaut stehen im Dateikopf
    von `Stufenbau.lean`). Für Paare ohne `direkt` bleibt der Text leer. -/
def beleg : Stufe → Stufe → String
  | .unionPrimaer, .unionSekundaer => "Art 263 AEUV"
  | .baugesetz, .bundesverfassung => "Art 44 Abs 3\n(Lesart)"
  | .bundesverfassung, .landesverfassung => "Art 99 Abs 1"
  | .bundesverfassung, .bundesgesetz => "Art 140 Abs 1"
  | .landesverfassung, .landesgesetz => "Art 140 Abs 1"
  | .bundesgesetz, .verordnungBund => "Art 18 Abs 2,\nArt 139 Abs 1"
  | .landesgesetz, .verordnungLand => "Art 18 Abs 2,\nArt 139 Abs 1"
  | .verordnungBund, .einzelakt => "Art 18 Abs 2, Art 89 Abs 2,\nArt 139 Abs 6"
  | .verordnungLand, .einzelakt => "Art 18 Abs 2, Art 89 Abs 2,\nArt 139 Abs 6"
  | _, _ => ""

/-- Jede unmittelbare Rangbeziehung hat einen Beleg in der Beschriftung. -/
theorem beleg_nicht_leer (a b : Stufe) (h : direkt a b = true) : beleg a b ≠ "" := by
  revert h; cases a <;> cases b <;> decide

/-- Der Rang-Pfeil von `a` nach `b` (`a` steht unmittelbar über `b`). -/
def rangKante (a b : Stufe) : Kante :=
  { von := kennung a, nach := kennung b, beschriftung := beleg a b }

/-- Alle Rang-Pfeile: einer je Paar mit `direkt`. -/
def rangKanten : List Kante :=
  Stufe.alle.flatMap fun a => (Stufe.alle.filter fun b => direkt a b).map (rangKante a)

/-- Die zwei Paare, die `Stufenbau.lean` ausdrücklich unvergleichbar nennt (Bundes- und Landesgesetz; Bundes- und Landesverordnung). -/
def unvergleichbarPaare : List (Stufe × Stufe) :=
  [(.bundesgesetz, .landesgesetz), (.verordnungBund, .verordnungLand)]

/-- Die punktierte Linie ohne Pfeilspitze für ein unvergleichbares Paar. -/
def unvergleichbarKante (p : Stufe × Stufe) : Kante :=
  { von := kennung p.1, nach := kennung p.2, beschriftung := "unvergleichbar\n(kein Rang)", linie := .punktiert, spitze := .ohne,
    farbe := some "#7a7a7a" }

/-- Die Stufen des Unionsrechts. -/
def unionStufen : List Stufe := Stufe.alle.filter fun s => s.istUnion

/-- Die nationalen Stufen. -/
def nationaleStufen : List Stufe := Stufe.alle.filter fun s => !s.istUnion

/-- Die Gruppe des Unionsrechts (gestrichelter Rahmen: außerhalb der Rangordnung). -/
def unionsgruppe : Gruppe :=
  { id := "union", beschriftung := "Unionsrecht (nicht in der Rangordnung)", knoten := unionStufen.map kennung, farbe := "#2b6cb0",
    rahmen := .gestrichelt }

/-- Die Gruppe des österreichischen Rechts. -/
def nationalgruppe : Gruppe :=
  { id := "national", beschriftung := "Österreichisches Recht (Rangordnung)", knoten := nationaleStufen.map kennung, farbe := "#555555" }

/-- Der Pfeil des Anwendungsvorrangs: vom Rahmen des Unionsrechts zum Rahmen des österreichischen Rechts. Er beginnt an einer Unionsstufe und endet an einer
    nationalen Stufe, die Rahmen bestimmen die Anschlüsse. Lose, damit er die Ebenen nicht bestimmt. -/
def vorrangKante : Kante :=
  { von := kennung .unionSekundaer, nach := kennung .bundesverfassung,
    beschriftung := "Anwendungsvorrang\nvor jeder nationalen Stufe\n(für Verfassungsrecht: Annahme)",
    linie := .gestrichelt, farbe := some "#2b6cb0", halt := .lose, vonGruppe := some "union", nachGruppe := some "national" }

/-- Kennung des Knotens der Erlässe und Richtlinien (keine `Stufe`). -/
def erlassId : String := "erlass"

/-- Der Knoten der Erlässe und Richtlinien der Verwaltung (`Auslegungsquellen.Auslegungsart.erlass` und `.richtlinie`), grau: ohne Ebene. -/
def erlassKnoten : Knoten :=
  { id := erlassId, beschriftung := "Erlässe und Richtlinien\n(Auslegungsbehelf)", art := .zwischen }

/-- Der Rahmen der Erlässe und Richtlinien (gestrichelt wie beim Unionsrecht: außerhalb der Rangordnung). -/
def verwaltungsgruppe : Gruppe :=
  { id := "verwaltung", beschriftung := "Verwaltungsintern, ohne Rang", knoten := [erlassId], farbe := "#8a5a00", rahmen := .gestrichelt }

/-- Eine Linie vom Knoten der Erlässe zu einer Stufe: punktiert und ohne Pfeilspitze, also keine Rangangabe. -/
def erlassKante (s : Stufe) (text : String) (halt : Halt) : Kante :=
  { von := erlassId, nach := kennung s, beschriftung := text, linie := .punktiert, spitze := .ohne, farbe := some "#8a5a00", halt := halt }

/-- Die drei Linien der Erlässe und Richtlinien: Auslegung von Gesetz und Verordnung, Bindung nur der Verwaltungsorgane (nicht der Gerichte) beim Einzelakt.
    Nur die letzte Linie bestimmt die Höhe des Knotens im Bild mit. -/
def erlassKanten : List Kante :=
  [ erlassKante .bundesgesetz "legt aus" .lose,
    erlassKante .verordnungBund "legt aus" .lose,
    erlassKante .einzelakt "als Weisung: bindet\nVerwaltungsorgane,\nnicht Gerichte" .haltend ]

/-- Das Diagramm des Stufenbaus: Knoten je Stufe und der Knoten der Erlässe, Pfeil je `direkt`, die drei Rahmen, der Pfeil des Anwendungsvorrangs, die
    punktierten Linien. -/
def stufenbau : Diagramm :=
  { titel := "Stufenbau der Rechtsordnung"
    richtung := .obenUnten
    knoten := Stufe.alle.map stufeKnoten ++ [erlassKnoten]
    gruppen := [unionsgruppe, nationalgruppe, verwaltungsgruppe]
    kanten := rangKanten ++ [vorrangKante] ++ unvergleichbarPaare.map unvergleichbarKante ++ erlassKanten }

/-- **Satz (wohlgeformt):** Die Kennungen sind verschieden, und jede Kante verbindet vorhandene Knoten. -/
theorem stufenbau_wohlgeformt : stufenbau.Wohlgeformt := by
  decide +kernel

/-- **Satz (ein Knoten je Stufe und einer für die Erlässe):** Das Diagramm hat so viele Knoten wie `Stufe.alle` Stufen, dazu den Knoten der Erlässe und
    Richtlinien. -/
theorem knoten_zahl : stufenbau.knoten.length = Stufe.alle.length + 1 := by
  simp [stufenbau]

/-- **Satz (jede Stufe ist ein Knoten):** Der Knoten jeder Stufe steht im Diagramm. -/
theorem knoten_je_stufe (s : Stufe) : stufeKnoten s ∈ stufenbau.knoten := by
  simp only [stufenbau, List.mem_append, List.mem_map]
  exact Or.inl ⟨s, mem_alle s, rfl⟩

/-- **Satz (jede unmittelbare Rangbeziehung ist ein Pfeil):** Gilt `direkt a b`, steht der Rang-Pfeil von `a` nach `b` im Diagramm. -/
theorem direkt_kante (a b : Stufe) (h : direkt a b = true) : rangKante a b ∈ stufenbau.kanten := by
  simp only [stufenbau, List.mem_append, rangKanten, List.mem_flatMap, List.mem_map, List.mem_filter]
  exact Or.inl (Or.inl (Or.inl ⟨a, mem_alle a, b, ⟨mem_alle b, h⟩, rfl⟩))

/-- **Satz (jeder Rang-Pfeil kommt von `direkt`):** Jeder Pfeil in `rangKanten` ist der Pfeil einer unmittelbaren Rangbeziehung. -/
theorem rangkante_direkt (k : Kante) (h : k ∈ rangKanten) : ∃ a b, direkt a b = true ∧ k = rangKante a b := by
  simp only [rangKanten, List.mem_flatMap, List.mem_map, List.mem_filter] at h
  obtain ⟨a, _, b, ⟨_, hd⟩, rfl⟩ := h
  exact ⟨a, b, hd, rfl⟩

/-- **Satz (neun Rang-Pfeile):** Es gibt genau so viele Rang-Pfeile, wie die Definition von `direkt` Paare mit `true` hat (neun; das Nicht-Leerheits-Beispiel). -/
theorem anzahl_rangkanten : rangKanten.length = 9 := by
  decide +kernel

/-- **Satz (kein Rang-Pfeil über die Grenze):** Eine unmittelbare Rangbeziehung verbindet nie eine Unions- mit einer nationalen Stufe. Das Unionsrecht ist
    im Modell aus der Rangordnung herausgehalten (Modellierungsentscheidung, siehe `Stufenbau.unionsrecht_unvergleichbar`). -/
theorem direkt_nicht_ueber_die_grenze (a b : Stufe) (h : direkt a b = true) : a.istUnion = b.istUnion := by
  revert h; cases a <;> cases b <;> decide

/-- **Satz (die Unionsgruppe sind genau die Unionsstufen):** Der Knoten einer Stufe liegt in der Unionsgruppe genau dann, wenn die Stufe zum Unionsrecht gehört. -/
theorem unionsgruppe_genau_union (s : Stufe) : kennung s ∈ unionsgruppe.knoten ↔ s.istUnion = true := by
  simp only [unionsgruppe, unionStufen, List.mem_map, List.mem_filter]
  constructor
  · rintro ⟨t, ⟨_, ht⟩, he⟩
    have := kennung_injektiv t s he
    subst this; exact ht
  · intro h; exact ⟨s, ⟨mem_alle s, h⟩, rfl⟩

/-- **Satz (die nationale Gruppe sind genau die nationalen Stufen):** Der Knoten einer Stufe liegt in der nationalen Gruppe genau dann, wenn die Stufe nicht
    zum Unionsrecht gehört. -/
theorem nationalgruppe_genau_national (s : Stufe) : kennung s ∈ nationalgruppe.knoten ↔ s.istUnion = false := by
  simp only [nationalgruppe, nationaleStufen, List.mem_map, List.mem_filter]
  constructor
  · rintro ⟨t, ⟨_, ht⟩, he⟩
    have := kennung_injektiv t s he
    subst this; simpa using ht
  · intro h; exact ⟨s, ⟨mem_alle s, by simp [h]⟩, rfl⟩

/-- **Satz (der Pfeil des Anwendungsvorrangs passt):** Er beginnt in der Unionsgruppe, endet in der nationalen Gruppe, verbindet die beiden Gruppen und kommt im
    Diagramm vor; die Gruppen gibt es im Diagramm. -/
theorem vorrang_kante_passt :
    vorrangKante ∈ stufenbau.kanten ∧ unionsgruppe ∈ stufenbau.gruppen ∧ nationalgruppe ∈ stufenbau.gruppen ∧
    vorrangKante.vonGruppe = some unionsgruppe.id ∧ vorrangKante.nachGruppe = some nationalgruppe.id ∧
    kennung .unionSekundaer ∈ unionsgruppe.knoten ∧ kennung .bundesverfassung ∈ nationalgruppe.knoten := by
  refine ⟨by simp [stufenbau], by simp [stufenbau], by simp [stufenbau], ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- **Satz (Anwendungsvorrang zwischen den Gruppen):** Zwischen den Stufen der Unionsgruppe und denen der nationalen Gruppe besteht Anwendungsvorrang genau
    in der Richtung des Pfeils: von jeder Unionsstufe vor jeder nationalen Stufe, und sonst nirgends. -/
theorem anwendungsvorrang_zwischen_den_gruppen (a b : Stufe) :
    anwendungsvorrang a b = true ↔ (kennung a ∈ unionsgruppe.knoten ∧ kennung b ∈ nationalgruppe.knoten) := by
  rw [unionsgruppe_genau_union, nationalgruppe_genau_national]
  simp [anwendungsvorrang]

/-- **Satz (die grauen punktierten Linien verbinden unvergleichbare Stufen):** Für beide Paare steht keine Stufe über der anderen, und die Linien stehen im Diagramm. -/
theorem unvergleichbar_passt :
    (∀ p ∈ unvergleichbarPaare, hoeherB p.1 p.2 = false ∧ hoeherB p.2 p.1 = false) ∧
    (∀ p ∈ unvergleichbarPaare, unvergleichbarKante p ∈ stufenbau.kanten) := by
  constructor
  · decide
  · intro p hp
    simp only [stufenbau, List.mem_append, List.mem_map]
    exact Or.inl (Or.inr ⟨p, hp, rfl⟩)

/-! ## Erlässe und Richtlinien der Verwaltung: ohne Rang -/

/-- **Satz (Erlässe sind keine Stufe):** Der Knoten der Erlässe und Richtlinien ist nicht der Knoten einer Stufe und liegt weder im Rahmen des Unionsrechts noch
    in dem des österreichischen Rechts. Folgt aus der Definition (eigene Kennung `erlassId`); der Satz hält die Modellentscheidung fest. -/
theorem erlass_keine_stufe :
    (∀ s : Stufe, kennung s ≠ erlassId) ∧ erlassId ∉ unionsgruppe.knoten ∧ erlassId ∉ nationalgruppe.knoten := by
  refine ⟨fun s => ?_, ?_, ?_⟩
  · cases s <;> decide
  · decide
  · decide

/-- **Satz (keine Rangkante zu den Erlässen):** Kein Rang-Pfeil beginnt oder endet am Knoten der Erlässe und Richtlinien. Folgt aus der
    Definition (`rangKanten` läuft nur über `Stufe.alle`); über alle Kanten des Diagramms spricht `erlass_linien_ohne_rang`. -/
theorem keine_rangkante_zu_erlaessen (k : Kante) (h : k ∈ rangKanten) : k.von ≠ erlassId ∧ k.nach ≠ erlassId := by
  obtain ⟨a, b, _, rfl⟩ := rangkante_direkt k h
  exact ⟨erlass_keine_stufe.1 a, erlass_keine_stufe.1 b⟩

/-- **Satz (jede Linie der Erlässe ist ohne Rang gezeichnet):** Jede Kante des ganzen Diagramms, die am Knoten der Erlässe und Richtlinien beginnt oder endet, ist
    punktiert und hat keine Pfeilspitze; es gibt genau drei davon. Ein Rang-Pfeil zu oder von diesem Knoten, wo immer er im Diagramm stünde, bräche den Satz. -/
theorem erlass_linien_ohne_rang :
    (∀ k ∈ stufenbau.kanten, k.von = erlassId ∨ k.nach = erlassId → k.linie = .punktiert ∧ k.spitze = .ohne) ∧
    (stufenbau.kanten.filter fun k => k.von == erlassId || k.nach == erlassId).length = 3 := by
  decide +kernel

/-- **Satz (der Rahmen „ohne Rang“ enthält nur die Erlässe):** Der Rahmen der Verwaltung steht im Diagramm und enthält genau den Knoten der Erlässe und
    Richtlinien, also keine Stufe. -/
theorem verwaltungsgruppe_nur_erlass :
    verwaltungsgruppe ∈ stufenbau.gruppen ∧ erlassKnoten ∈ stufenbau.knoten ∧ verwaltungsgruppe.knoten = [erlassId] := by
  refine ⟨by simp [stufenbau], by simp [stufenbau], rfl⟩

/-- **Satz (was `Auslegungsquellen` für die gezeichnete Weisung rechnet):** Ein Erlass, der eine Weisung ohne Außenwirkung ist, hat keine Stufe, bindet ein
    nachgeordnetes Verwaltungsorgan (ohne Ablehnungsgrund) und bindet kein Gericht (`Auslegungsquellen.bindung`). Der Satz rechnet nur dieses Beispiel aus;
    den Text an der Linie (`erlassKanten`) prüft er nicht. -/
theorem erlass_passt_zum_modell :
    let q : Auslegungsquellen.Quelle := { art := .erlass, weisung := true }
    (Auslegungsquellen.Grundlage.auslegung q).rang? = none ∧
    Auslegungsquellen.bindung q .nachgeordnetesOrgan false false = .bindet ∧
    Auslegungsquellen.bindung q .gericht false false = .bindetNicht := by
  decide

/-! ## Der Ablauf bei einem Normkonflikt -/

/-- Beschriftung der Regel im Diagramm. -/
def regelName : Regel → String
  | .superior => "Lex superior\n(die höhere Stufe geht vor)"
  | .posterior => "Lex posterior\n(die spätere Norm geht vor)"
  | .specialis => "Lex specialis\n(die speziellere Norm geht vor)"

/-- Kennung des Endknotens zu einem Ausgang. -/
def ausgangId : Ausgang → String
  | .erstes => "erstes"
  | .zweites => "zweites"
  | .offen => "offen"

/-- Verschiedene Ausgänge haben verschiedene Endknoten. -/
theorem ausgangId_injektiv (x y : Ausgang) (h : ausgangId x = ausgangId y) : x = y := by
  cases x <;> cases y <;> first | rfl | (exfalso; revert h; decide)

/-- Kennung des Entscheidungsknotens der `i`-ten Regel (von null an gezählt). -/
def regelId (i : Nat) : String := s!"regel{i}"

/-- Der Weg durch das Diagramm bei Norm `a` gegen Norm `b`: die befragten Regeln der Reihe nach (`i` ist die Nummer der ersten), dann der Endknoten. Folgt
    `Stufenbau.entscheide`. -/
def konfliktWegAb (spez : Norm → Norm → Bool) : Nat → Metaregel → Norm → Norm → List String
  | _, [], _, _ => ["offen"]
  | i, r :: rs, a, b =>
    regelId i :: (match urteil spez r a b with
      | .erstes => ["erstes"]
      | .zweites => ["zweites"]
      | .offen => konfliktWegAb spez (i + 1) rs a b)

/-- Der Weg durch das Diagramm von der ersten Regel an, mit dem Anfangsknoten. -/
def konfliktWeg (spez : Norm → Norm → Bool) (m : Metaregel) (a b : Norm) : List String :=
  "start" :: konfliktWegAb spez 0 m a b

/-- **Satz (der Weg endet im Ausgang der Entscheidung):** Für jede Metaregel, jede Spezialität und jedes Normenpaar endet der Weg im Endknoten, der zum Ausgang von
    `Stufenbau.entscheide` gehört. -/
theorem konfliktWegAb_endet (spez : Norm → Norm → Bool) (m : Metaregel) (i : Nat) (a b : Norm) :
    ∃ vor, konfliktWegAb spez i m a b = vor ++ [ausgangId (entscheide spez m a b)] := by
  induction m generalizing i with
  | nil => exact ⟨[], rfl⟩
  | cons r rs ih =>
    cases h : urteil spez r a b with
    | erstes => exact ⟨[regelId i], by simp [konfliktWegAb, entscheide, h, ausgangId]⟩
    | zweites => exact ⟨[regelId i], by simp [konfliktWegAb, entscheide, h, ausgangId]⟩
    | offen =>
      obtain ⟨vor, hv⟩ := ih (i + 1)
      exact ⟨regelId i :: vor, by simp [konfliktWegAb, entscheide, h, hv]⟩

/-- **Satz (Weg des Konflikts):** Der Weg beginnt bei `start` und endet im Endknoten des Ausgangs von `entscheide`. -/
theorem konfliktWeg_endet (spez : Norm → Norm → Bool) (m : Metaregel) (a b : Norm) :
    (konfliktWeg spez m a b).head? = some "start" ∧
      (konfliktWeg spez m a b).getLast? = some (ausgangId (entscheide spez m a b)) := by
  obtain ⟨vor, hv⟩ := konfliktWegAb_endet spez m 0 a b
  refine ⟨rfl, ?_⟩
  have e : konfliktWeg spez m a b = ("start" :: vor) ++ [ausgangId (entscheide spez m a b)] := by
    simp [konfliktWeg, hv]
  rw [e, List.getLast?_append]
  simp

/-- Die Entscheidungsknoten der Regeln (einer je Regel der Metaregel). -/
def regelKnoten (m : Metaregel) (markiert : List String) : List Knoten :=
  m.mapIdx fun i r =>
    { id := regelId i, beschriftung := s!"Regel {i + 1}:\n{regelName r}", art := .zwischen, aktuell := markiert.contains (regelId i) }

/-- Die drei Endknoten, einer je Ausgang. -/
def konfliktEnden (markiert : List String) : List Knoten :=
  [ { id := "erstes", beschriftung := "Norm a geht vor", art := .ende, fuellung := some "#c7e9c0", aktuell := markiert.contains "erstes" },
    { id := "zweites", beschriftung := "Norm b geht vor", art := .ende, fuellung := some "#c7e9c0", aktuell := markiert.contains "zweites" },
    { id := "offen", beschriftung := "offen:\nkeine Regel entscheidet", art := .offen, aktuell := markiert.contains "offen" } ]

/-- Das Diagramm des Konfliktablaufs für eine Metaregel `m`; die Knoten mit Kennung in `markiert` haben den dicken Rand. Anfang, je Regel ein Knoten,
    drei Endknoten (die Ausgänge von `Ausgang`). Je Regel drei Kanten: die erste Norm siegt, die zweite siegt, die Regel lässt offen (weiter zur nächsten
    Regel, nach der letzten zum Ausgang `offen`). -/
def konfliktDiagramm (m : Metaregel) (markiert : List String) : Diagramm :=
  { titel := "Normkonflikt: Welche Norm geht vor?"
    richtung := .obenUnten
    knoten :=
      { id := "start", beschriftung := "Zwei Normen a und b widersprechen sich\n(die Reihenfolge der Regeln ist die Metaregel,\nein Parameter)",
        art := .anfang, aktuell := markiert.contains "start" } :: (regelKnoten m markiert ++ konfliktEnden markiert)
    kanten :=
      [ { von := "start", nach := if m.isEmpty then "offen" else regelId 0, beschriftung := "" } ] ++
      (m.mapIdx fun i _ => { von := regelId i, nach := "erstes", beschriftung := "a geht vor" }) ++
      (m.mapIdx fun i _ => { von := regelId i, nach := "zweites", beschriftung := "b geht vor" }) ++
      (m.mapIdx fun i _ =>
        { von := regelId i, nach := if i + 1 < m.length then regelId (i + 1) else "offen", beschriftung := "Regel lässt offen",
          linie := .punktiert }) }

/-- **Satz (Aufbau):** Das Diagramm hat je Regel einen Knoten, dazu den Anfang und drei Endknoten, und je Regel drei Kanten, dazu die Kante vom Anfang. -/
theorem konfliktDiagramm_zaehlen (m : Metaregel) (ms : List String) :
    (konfliktDiagramm m ms).knoten.length = m.length + 4 ∧ (konfliktDiagramm m ms).kanten.length = 3 * m.length + 1 := by
  simp [konfliktDiagramm, regelKnoten, konfliktEnden, List.length_mapIdx]
  omega

/-- **Satz (drei Endknoten):** Jedes Konfliktdiagramm hat genau drei Endknoten: die Ausgänge der Entscheidung (die ersten, zweiten und offenen). -/
theorem konfliktDiagramm_endknoten (m : Metaregel) (ms : List String) :
    ((konfliktDiagramm m ms).endknoten.map (·.id)) = ["erstes", "zweites", "offen"] := by
  have h : (regelKnoten m ms).filter (fun k => k.art.istEnde) = [] := by
    apply List.filter_eq_nil_iff.2
    intro x hx
    simp only [regelKnoten, List.mem_mapIdx] at hx
    obtain ⟨i, hi, rfl⟩ := hx
    simp [Knotenart.istEnde]
  simp only [konfliktDiagramm, Diagramm.endknoten, List.filter_cons, List.filter_append, h]
  simp [konfliktEnden, Knotenart.istEnde]

/-- Die Metaregel des Beispiels (dritter Fall von `Stufenbau.metaregel_aendert_antwort`): lex superior, lex specialis, lex posterior. -/
def konfliktMetaregel : Metaregel := [.superior, .specialis, .posterior]

/-- Das Beispiel: das spätere allgemeine Bundesgesetz gegen das frühere besondere (`Stufenbau.allgemeinSpaet`, `Stufenbau.speziellFrueh`), Spezialität
    `Stufenbau.spezBsp`. Der markierte Weg ist der, den `konfliktWeg` ausrechnet. -/
def konfliktBeispiel : Diagramm :=
  konfliktDiagramm konfliktMetaregel
    (konfliktWeg Stufenbau.spezBsp konfliktMetaregel Stufenbau.allgemeinSpaet Stufenbau.speziellFrueh)

/-- **Satz (das Beispiel):** Lex superior lässt offen (gleiche Stufe), lex specialis entscheidet für die zweite Norm: Der Weg ist `start`, `regel0`, `regel1`,
    `zweites`, das Ergebnis ist `Ausgang.zweites`, und das Diagramm ist wohlgeformt. Dasselbe Normenpaar mit anderer Reihenfolge der Regeln ergibt anderes
    (`Stufenbau.metaregel_aendert_antwort`). -/
theorem konfliktBeispiel_weg :
    konfliktWeg Stufenbau.spezBsp konfliktMetaregel Stufenbau.allgemeinSpaet Stufenbau.speziellFrueh =
      ["start", "regel0", "regel1", "zweites"] ∧
    entscheide Stufenbau.spezBsp konfliktMetaregel Stufenbau.allgemeinSpaet Stufenbau.speziellFrueh = .zweites ∧
    konfliktBeispiel.Wohlgeformt ∧ (konfliktBeispiel.knoten.filter (·.aktuell)).map (·.id) = ["start", "regel0", "regel1", "zweites"] := by
  decide +kernel

/-! ## Das Fehlerkalkül -/

/-- Kennungen der Endknoten des Fehlerkalkül-Diagramms. -/
def fehlerkalkuelEnden : List String := ["anwendbar", "unanwendbarAufgehoben", "unanwendbarVorrang"]

/-- Der Teil des Wegs ab der Unionsrechtsfrage: Steht entgegen, ist die Norm unanwendbar (Anwendungsvorrang, sie gilt weiter), sonst anwendbar. -/
def unionTeil (l : Lage) : List String :=
  "unionsrecht" :: [if l.unionsrechtswidrig && !l.norm.stufe.istUnion then "unanwendbarVorrang" else "anwendbar"]

/-- Der Weg durch das Diagramm des Fehlerkalküls für die Lage `l` am Tag `t`. Folgt `Stufenbau.anwendbar`. -/
def fehlerkalkuelWeg (l : Lage) (t : Datum) : List String :=
  match l.aufhebungInKraft with
  | none => "start" :: "aufgehoben" :: unionTeil l
  | some d =>
    if vorTag t d && !l.anlassfall then "start" :: "aufgehoben" :: "vorAufhebung" :: unionTeil l
    else ["start", "aufgehoben", "vorAufhebung", "unanwendbarAufgehoben"]

/-- Die Kanten des Fehlerkalkül-Diagramms. -/
def fehlerkalkuelKanten : List Kante :=
  [ { von := "start", nach := "aufgehoben", beschriftung := "" },
    { von := "aufgehoben", nach := "unionsrecht", beschriftung := "nein" },
    { von := "aufgehoben", nach := "vorAufhebung", beschriftung := "ja" },
    { von := "vorAufhebung", nach := "unionsrecht", beschriftung := "ja" },
    { von := "vorAufhebung", nach := "unanwendbarAufgehoben", beschriftung := "nein" },
    { von := "unionsrecht", nach := "anwendbar", beschriftung := "nein" },
    { von := "unionsrecht", nach := "unanwendbarVorrang", beschriftung := "ja" } ]

/-- Das Diagramm des Fehlerkalküls; die Knoten mit Kennung in `markiert` haben den dicken Rand. -/
def fehlerkalkuelDiagramm (markiert : List String) : Diagramm :=
  let ak (id : String) := markiert.contains id
  { titel := "Fehlerkalkül: Ist die Norm anzuwenden?"
    richtung := .obenUnten
    knoten :=
      [ { id := "start", art := .anfang, aktuell := ak "start",
          beschriftung := "Eine Norm, ein Tag t\n(ob die Norm rangwidrig ist,\nwird nicht gefragt)" },
        { id := "aufgehoben", art := .zwischen, aktuell := ak "aufgehoben",
          beschriftung := "Hat der VfGH die Norm aufgehoben?\n(erster Tag ohne Geltung: d)" },
        { id := "vorAufhebung", art := .zwischen, aktuell := ak "vorAufhebung",
          beschriftung := "Liegt der Tatbestand vor dem Tag d\nund ist er nicht der Anlassfall?" },
        { id := "unionsrecht", art := .zwischen, aktuell := ak "unionsrecht",
          beschriftung := "Steht unmittelbar anwendbares Unionsrecht\nentgegen (und ist die Norm nationales Recht)?" },
        { id := "anwendbar", art := .erfuellt, aktuell := ak "anwendbar", beschriftung := "anwendbar" },
        { id := "unanwendbarAufgehoben", art := .verletzt, aktuell := ak "unanwendbarAufgehoben",
          beschriftung := "nicht anwendbar:\naufgehoben" },
        { id := "unanwendbarVorrang", art := .verletzt, aktuell := ak "unanwendbarVorrang", fuellung := some "#f9d5b0",
          beschriftung := "nicht anwendbar: Anwendungsvorrang\n(die Norm gilt weiter, wird aber nicht angewendet)" } ]
    kanten := fehlerkalkuelKanten }

/-- **Satz (wohlgeformt, drei Endknoten):** Das Diagramm ist wohlgeformt (für jede Markierung) und hat genau die drei Endknoten von `fehlerkalkuelEnden`. -/
theorem fehlerkalkuelDiagramm_aufbau (ms : List String) :
    (fehlerkalkuelDiagramm ms).Wohlgeformt ∧ (fehlerkalkuelDiagramm ms).endknoten.map (·.id) = fehlerkalkuelEnden := by
  refine ⟨?_, rfl⟩
  unfold fehlerkalkuelDiagramm Diagramm.Wohlgeformt
  simp [fehlerkalkuelKanten]

/-- Ist von `a` nach `b` eine der Kanten `ks`? -/
def istKante (ks : List Kante) (a b : String) : Bool := ks.any fun k => k.von == a && k.nach == b

/-- Jedes aufeinanderfolgende Paar der Liste ist eine der Kanten `ks`. -/
def folgtKanten (ks : List Kante) : List String → Bool
  | a :: b :: rest => istKante ks a b && folgtKanten ks (b :: rest)
  | _ => true

/-- **Satz (der Weg folgt den Kanten):** Für jede Lage und jeden Tag ist jedes aufeinanderfolgende Paar des Wegs eine Kante des Diagramms. -/
theorem fehlerkalkuelWeg_folgt_kanten (l : Lage) (t : Datum) :
    folgtKanten fehlerkalkuelKanten (fehlerkalkuelWeg l t) = true := by
  unfold fehlerkalkuelWeg unionTeil
  split <;> (try split) <;> (try split) <;> decide +kernel

/-- **Satz (der Weg endet im Ergebnis):** Der Weg endet in einem der drei Endknoten, und `anwendbar` ist genau dann wahr, wenn er im Endknoten `anwendbar` endet. -/
theorem fehlerkalkuelWeg_endet (l : Lage) (t : Datum) :
    (∃ e ∈ fehlerkalkuelEnden, (fehlerkalkuelWeg l t).getLast? = some e) ∧
      (anwendbar l t = true ↔ (fehlerkalkuelWeg l t).getLast? = some "anwendbar") := by
  unfold fehlerkalkuelWeg unionTeil anwendbar anwendbarOhneUnionsrecht
  cases l.aufhebungInKraft with
  | none =>
    dsimp only
    cases hu : (l.unionsrechtswidrig && !l.norm.stufe.istUnion) <;> simp [fehlerkalkuelEnden]
  | some d =>
    dsimp only
    cases hv : (vorTag t d && !l.anlassfall) <;> cases hu : (l.unionsrechtswidrig && !l.norm.stufe.istUnion) <;>
      simp [fehlerkalkuelEnden]

/-- Das Beispiel: das verfassungswidrige, nicht aufgehobene Bundesgesetz (`Stufenbau.verfassungswidrigesGesetz`) am 6. 12. 2026. Der markierte Weg ist der, den
    `fehlerkalkuelWeg` ausrechnet: rangwidrig, aber nicht aufgehoben und ohne entgegenstehendes Unionsrecht, also anwendbar. -/
def fehlerkalkuelBeispiel : Diagramm :=
  fehlerkalkuelDiagramm (fehlerkalkuelWeg Stufenbau.verfassungswidrigesGesetz ⟨2026, 12, 6⟩)

/-- **Satz (das Beispiel):** Der Weg des verfassungswidrigen Gesetzes ist `start`, `aufgehoben`, `unionsrecht`, `anwendbar`; es ist anwendbar, obwohl es
    rangwidrig ist. Die vier weiteren Fälle von `Stufenbau.fehlerkalkuel_beispiele` enden in den anderen Endknoten. -/
theorem fehlerkalkuelBeispiel_weg :
    fehlerkalkuelWeg Stufenbau.verfassungswidrigesGesetz ⟨2026, 12, 6⟩ = ["start", "aufgehoben", "unionsrecht", "anwendbar"] ∧
    Stufenbau.verfassungswidrigesGesetz.rangwidrig = true ∧
    anwendbar Stufenbau.verfassungswidrigesGesetz ⟨2026, 12, 6⟩ = true ∧
    (fehlerkalkuelWeg Stufenbau.aufgehobenesGesetz ⟨2027, 7, 1⟩).getLast? = some "unanwendbarAufgehoben" ∧
    (fehlerkalkuelWeg Stufenbau.anlassfallGesetz ⟨2027, 6, 30⟩).getLast? = some "unanwendbarAufgehoben" ∧
    (fehlerkalkuelWeg Stufenbau.unionsrechtswidrigesGesetz ⟨2026, 12, 6⟩).getLast? = some "unanwendbarVorrang" := by
  decide +kernel

end AustrianLawLean.Grundlagen.StufenbauDiagramm
