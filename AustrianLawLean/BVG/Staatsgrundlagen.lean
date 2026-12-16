import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung

/-!
# Staatsgrundlagen: Grenzänderung, Wirtschaftsgebiet, Sitz der Organe, Landesbürgerschaft (Art 1, 3 bis 6 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 1 (`NOR12015119`), Art. 3 (`NOR40094593`), Art. 4 (`NOR40045730`), Art. 5 (`NOR12002679`), Art. 6 (`NOR40152552`).

Das Modul erfasst die ersten Artikel des Bundes-Verfassungsgesetzes, soweit sie eine Rechenregel haben: die Mehrheits- und Zustimmungserfordernisse
bei Grenzänderungen (Art 3), das Verbot von Zwischenzolllinien (Art 4), die Verlegung des Sitzes oberster Organe (Art 5) und die Landesbürgerschaft
mit dem Hauptwohnsitz (Art 6). Das Bundesstaatsprinzip (Art 2) liegt außerhalb dieses Pakets. Die Zweidrittelregel des Art 3 Abs 4 ist dieselbe
wie die des Art 44 Abs 1 (siehe `BVG.Verfassungsgesetz`).

Zitate:
* **§ 0 B-VG (Gesetzesübersicht):** enthält nur Titel und Fundstellen und steht im Modul `BVG.Gesetzeskopf`.
* **Art. 1 B-VG:**
  * Art 1 Satz 1: „Österreich ist eine demokratische Republik.“
  * Art 1 Satz 2: „Ihr Recht geht vom Volk aus.“
* **Art. 3 B-VG:**
  * Art 3 Abs 1: „Das Bundesgebiet umfasst die Gebiete der Bundesländer.“
  * Art 3 Abs 2: „Staatsverträge, mit denen die Bundesgrenzen geändert werden, dürfen nur mit Zustimmung der betroffenen Länder abgeschlossen werden.“
  * Art 3 Abs 3 Satz 1: „Grenzänderungen innerhalb des Bundesgebietes bedürfen übereinstimmender Gesetze des Bundes und der betroffenen Länder.“
  * Art 3 Abs 3 Satz 2: „Für Grenzbereinigungen innerhalb des Bundesgebietes genügen übereinstimmende Gesetze der betroffenen Länder.“
  * Art 3 Abs 4: „Sofern es sich nicht um Grenzbereinigungen handelt, bedürfen Beschlüsse des Nationalrates über Grenzänderungen gemäß Abs. 2 und 3 der Anwesenheit von mindestens der Hälfte der Mitglieder und einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
* **Art. 4 B-VG:**
  * Art 4 Abs 1: „Das Bundesgebiet bildet ein einheitliches Währungs-, Wirtschafts- und Zollgebiet.“
  * Art 4 Abs 2: „Innerhalb des Bundes dürfen Zwischenzolllinien oder sonstige Verkehrsbeschränkungen nicht errichtet werden.“
* **Art. 5 B-VG:**
  * Art 5 Abs 1: „Bundeshauptstadt und Sitz der obersten Organe des Bundes ist Wien.“
  * Art 5 Abs 2: „Für die Dauer außergewöhnlicher Verhältnisse kann der Bundespräsident auf Antrag der Bundesregierung den Sitz oberster Organe des Bundes in einen anderen Ort des Bundesgebietes verlegen.“
* **Art. 6 B-VG:**
  * Art 6 Abs 1: „Für die Republik Österreich besteht eine einheitliche Staatsbürgerschaft.“
  * Art 6 Abs 2: „Jene Staatsbürger, die in einem Land den Hauptwohnsitz haben, sind dessen Landesbürger; die Landesgesetze können jedoch vorsehen, dass auch Staatsbürger, die in einem Land einen Wohnsitz, nicht aber den Hauptwohnsitz haben, dessen Landesbürger sind.“
  * Art 6 Abs 3: „Der Hauptwohnsitz einer Person ist dort begründet, wo sie sich in der erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat, hier den Mittelpunkt ihrer Lebensbeziehungen zu schaffen; trifft diese sachliche Voraussetzung bei einer Gesamtbetrachtung der beruflichen, wirtschaftlichen und gesellschaftlichen Lebensbeziehungen einer Person auf mehrere Wohnsitze zu, so hat sie jenen als Hauptwohnsitz zu bezeichnen, zu dem sie das überwiegende Naheverhältnis hat.“
  * Art 6 Abs 4: „In den Angelegenheiten der Durchführung der Wahl des Bundespräsidenten, von Wahlen zu den allgemeinen Vertretungskörpern und zum Europäischen Parlament, der Wahl des Bürgermeisters durch die zur Wahl des Gemeinderates Berechtigten, in den Angelegenheiten der Durchführung von Volksbegehren, Volksabstimmungen und Volksbefragungen auf Grund der Bundesverfassung oder einer Landesverfassung sowie in den Angelegenheiten der unmittelbaren Mitwirkung der zum Gemeinderat Wahlberechtigten an der Besorgung der Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde gelten für die Dauer einer Festnahme oder Anhaltung im Sinne des Bundesverfassungsgesetzes über den Schutz der persönlichen Freiheit, BGBl. Nr. 684/1988, die letzten, außerhalb des Ortes einer Festnahme oder Anhaltung gelegenen Wohnsitze und der letzte, außerhalb des Ortes einer Festnahme oder Anhaltung gelegene Hauptwohnsitz vor der Festnahme oder Anhaltung als Wohnsitze beziehungsweise Hauptwohnsitz der festgenommenen oder angehaltenen Person.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Artikel: Art. 1 (3 Treffer), Art. 3 (3), Art. 4 (1), Art. 5 (0), Art. 6 (3); jeweils alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0106365 (Art. 1; betrifft die Ursache der Pflegebedürftigkeit, zu Art 1 B-VG sagt der Text nichts), RS0106700 (Art. 1; Pflegevorsorge und Unterschiede zwischen Bundes- und Landesrecht, nennt Art 2 B-VG, nicht Art 1), RS0049952 (Art. 1; Haftung des Landes für Organe einer Statutarstadt, siehe `BVG.Vollziehung` zu Art 23), RS0076790 (Art. 3; betrifft Art 3 lit d einer ärztlichen Richtlinie, nicht Art 3 B-VG), RW0000315 (Art. 6; betrifft den gewöhnlichen Aufenthalt im ASVG-Ausgleichszulagenrecht), RS0042548 (Art. 6; betrifft die Unterbringung eines Kranken, zu Art 6 B-VG sagt der Text nichts). Art. 5: 0 Treffer unter „B-VG Art5“ (das heißt nur: unter dieser Norm ist nichts verzeichnet). Rechtssätze im Wortlaut:
* **Art. 3, OGH RS0053220** (`ECLI:AT:OGH0002:1972:RS0053220`, 13Os29/72; 1972-05-17): »Österreich übt nach den anerkannten Regeln des Völkerrechtes absolute Souveränität im Luftraum über dem Bundesgebiet aus (vgl Verdross, Völkerrecht 5.Auflage, 273 f).« Die Souveränität über den Luftraum ist ein Beleg dafür, dass das Bundesgebiet (Art 3 Abs 1) auch den Luftraum erfasst; das Modell hat keinen Begriff des Bundesgebietes, nur seine Grenzänderung.
* **Art. 3, OGH RS0009204** (`ECLI:AT:OGH0002:1969:RS0009204`, 5Ob134/79 (5Ob135/69); 1969-10-29): »In der Gemeinde Mittelberg ( Kleines Walsertal ) gelten die Zoll- und Devisenvorschriften der Bundesrepublik Deutschland als inländisches Recht ( Vertrag von 02.12.1890, RGBl Nr 41/1891 ).« Der Rechtssatz betrifft die Gemeinde Mittelberg (Kleinwalsertal); wie sich das zu Art 4 Abs 1 (einheitliches Zollgebiet) verhält, sagt er nicht. Das Modell kennt diesen Fall nicht.
* **Art. 4, OGH RS0053222** (`ECLI:AT:OGH0002:1974:RS0053222`, 12Os183/73; 1974-04-02): »Der verfassungsrechtlich verankerte Grundsatz der Einheitlichkeit des Bundesgebietes als Zollgebiets (vgl § 1 Abs 1 ZollG) wird durch die im § 21 Abs 1 ZollG vorgesehene Einrichtung vorgeschobener österreichischer Grenzzollämter auf das Gebiet eines Nachbarstaats nicht berührt.« Das Modell: `Staatsgrundlagen.verletztEinheitlichkeit` gibt für ein vorgeschobenes Grenzzollamt im Nachbarstaat `nein`.
* **Art. 6, OGH RS0106710** (`ECLI:AT:OGH0002:1996:RS0106710`, 10ObS2207/96y; 10ObS401/97m; 10ObS197/98p; 10ObS347/98x; 10ObS28/99m; 10ObS129/04z; 10ObS172/10g; 10ObS87/11h; 10ObS181/10f; 10ObS191/13f; 10ObS74/14a; 2014-07-15): »An der Definition des Begriffes "gewöhnlicher Aufenthalt" in § 66 Abs 2 JN hat auch die nunmehrige verfassungsgesetzliche Definition des Begriffes "Hauptwohnsitz" in Art 6 Abs 3 B-VG durch Z 1 der B-VG-Nov BGBl 1994/504, welcher mit Wirkung 1. 1. 1996 in allen bundesrechtlichen und landesrechtlichen Vorschriften den Begriff des "ordentlichen Wohnsitzes" ersetzt, nichts geändert.« Der Hauptwohnsitz des Art 6 Abs 3 ist ein eigener Begriff neben dem gewöhnlichen Aufenthalt; das Modell enthält nur den Hauptwohnsitz (`Staatsgrundlagen.hauptwohnsitz`), den gewöhnlichen Aufenthalt nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 3 Abs 2 unterscheidet nicht zwischen Grenzänderung und Grenzbereinigung der Bundesgrenze; erst Abs 4 nimmt „Grenzbereinigungen“ von der Zweidrittelregel aus. Das Modell lässt die Bereinigung der Bundesgrenze in Abs 2 gleich und nimmt sie nur in `Staatsgrundlagen.nationalratsBeschluss` aus.
* Art 3 Abs 2 und 3 lassen offen, wer „betroffen“ ist und was eine „Grenzbereinigung“ ist; das Modell nimmt beides als gegebene Eingabe.
* Art 6 Abs 2 nennt zwei Fälle der Landesbürgerschaft (Hauptwohnsitz; Wohnsitz mit Landesgesetz). Ob die Aufzählung abschließend ist, sagt der Text nicht; das Modell gibt für alle anderen Fälle `offen`.
* Art 6 Abs 3 sagt nicht, was gilt, wenn bei mehreren Wohnsitzen kein Naheverhältnis überwiegt; das Modell gibt `offen`.
* Art 6 Abs 4 nennt neben dem Hauptwohnsitz die „letzten, außerhalb des Ortes einer Festnahme oder Anhaltung gelegenen Wohnsitze“; das Modell führt nur den Hauptwohnsitz.

## Befunde

* **Grenzänderungen (`verlangt`, `bundesgrenze_nur_zustimmung`, `innere_bereinigung_ohne_bund`, `laender_immer_beteiligt`):** Die Bundesgrenze ändert ein Staatsvertrag nur mit Zustimmung der betroffenen Länder; eine Grenze im Bundesgebiet ändern übereinstimmende Gesetze des Bundes und der Länder, bei einer Bereinigung genügen die der Länder. Die Länder sind immer beteiligt.
* **Zweidrittelregel (`nationalratsBeschluss`, `grenzaenderung_wie_verfassungsgesetz`):** Anwesenheit der Hälfte (92 von 183) und zwei Drittel der abgegebenen Stimmen; bei Bereinigungen gilt die Regel nicht. Die Grenzfälle 62 zu 30 (genügt) und 61 zu 31 (genügt nicht) sind geprüft.
* **Einheitliches Wirtschaftsgebiet (`verletztEinheitlichkeit`, `einheitlichkeit_faelle`):** Die Zwischenzolllinie verletzt es, das vorgeschobene Grenzzollamt im Nachbarstaat nicht (RS0053222); sonstige Beschränkungen sind eine Wertung.
* **Sitz (`bundeshauptstadt`, `verlegungNachAbs2`, `verlegung_ohne_antrag`, `verlegung_ins_ausland`, `verlegung_nach_verhaeltnissen`):** Wien; die Verlegung braucht den Antrag der Bundesregierung, einen Ort im Bundesgebiet und außergewöhnliche Verhältnisse (Wertung).
* **Hauptwohnsitz (`hauptwohnsitz`, `ein_mittelpunkt_ist_hauptwohnsitz`, `ueberwiegendes_naheverhaeltnis`, `gleichstand_offen`, `offener_wohnsitz`):** Ein Wohnsitz mit dem Mittelpunkt der Lebensbeziehungen ist der Hauptwohnsitz; bei mehreren entscheidet das überwiegende Naheverhältnis; Gleichstand und ein verdrängender offener Wohnsitz lassen das Ergebnis offen, ein schwächerer offener Wohnsitz nicht.
* **Landesbürgerschaft (`landesbuerger`, `hauptwohnsitz_macht_landesbuerger`, `landesbuerger_anderes_land_nur_ueber_wohnsitz`, `wohnsitz_braucht_landesgesetz`, `kein_staatsbuerger_offen`):** Der Hauptwohnsitz macht in genau einem Land zum Landesbürger; in einem anderen Land nur der bloße Wohnsitz mit Landesgesetz.
* **Festnahme und Anhaltung (`massgeblicherHauptwohnsitz`, `anhaltung_wahl_letzter_hauptwohnsitz`, `genannte_angelegenheiten_gleich`):** In den sechs genannten Angelegenheiten gilt der letzte Hauptwohnsitz vor der Anhaltung, sonst der gegenwärtige.

**Annahmen:** (1) Das Naheverhältnis ist eine Ordnungszahl; die Gesamtbetrachtung des Art 6 Abs 3 ist nicht modelliert. (2) Ob eine Person Staatsbürger ist und welche Wohnsitze sie hat, sind Eingaben. (3) Alle Tatbestandsmerkmale, die Wertungen sind (Mittelpunkt der Lebensbeziehungen, außergewöhnliche Verhältnisse, Verkehrsbeschränkung innerhalb des Bundes), tragen keine Voreinstellung; der Aufrufer nennt die Entscheidung.

**Mutationstest:** `bundeshauptstadt_ist_wien` folgt unmittelbar aus der Konstante `bundeshauptstadt`; die Konstante hat keinen gültigen Mutanten und der Satz keinen brechenden.

## Nicht modelliert

* Die Gesetzesübersicht (§ 0, Titel und Verzeichnis der Fundstellen) enthält keine Rechtsregel; siehe `BVG.Gesetzeskopf`.
* @nicht-modelliert art1/t1: Grundsatzbestimmung (demokratische Republik, Recht geht vom Volk aus) ohne Tatbestand und Rechtsfolge; ihre Wirkung als Schranke bei einer Gesamtänderung der Bundesverfassung steht im Modul `BVG.Gesetzgebung` (Volksabstimmung nach Art 44 Abs 3).
* @nicht-modelliert art3/abs1: Gebietsbeschreibung (das Bundesgebiet umfasst die Gebiete der Bundesländer) ohne Rechenregel; die Gebiete der Länder liefert nicht das B-VG.
* @nicht-modelliert art6/abs1: Feststellung einer einheitlichen Staatsbürgerschaft ohne Tatbestand; Erwerb und Verlust stehen im Staatsbürgerschaftsgesetz (Module `StbG.Verleihung` und `StbG.Verlust`).
* Die Gegenzeichnung des Bundespräsidenten (Art 67), die Anwendung der Art 44 Abs 1 und Art 31 auf die Beschlussfassung im Einzelnen, der Begriff des Bundesgebietes (Luftraum, Enklaven) und der gewöhnliche Aufenthalt neben dem Hauptwohnsitz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 1, 3 bis 6 B-VG: Staatsform, Bundesgebiet und Grenzänderung (Verfassungsgesetz und Landesgesetze), Einheitlichkeit, Bundeshauptstadt, Landesbürgerschaft über den Hauptwohnsitz | `hauptwohnsitz`, `landesbuerger`, `massgeblicherHauptwohnsitz`, `verletztEinheitlichkeit`, `verlegungNachAbs2`

namespace AustrianLawLean.BVG.Staatsgrundlagen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Bundesland)

/-! ### Art 3: Grenzänderungen -/

/-- Wo die Grenze liegt, die geändert wird: die Bundesgrenze (Art 3 Abs 2) oder eine Grenze innerhalb des Bundesgebietes (Art 3 Abs 3). -/
inductive Lage where
  /-- Die Grenze des Bundesgebietes (Art 3 Abs 2: Staatsverträge, mit denen die Bundesgrenzen geändert werden). -/
  | bundesgrenze
  /-- Eine Grenze zwischen Ländern innerhalb des Bundesgebietes (Art 3 Abs 3). -/
  | innerhalbBundesgebiet
  deriving DecidableEq, Repr

/-- Was Art 3 für die Grenzänderung verlangt. `false` heißt: Art 3 verlangt es nicht (nicht: es ist verboten). -/
structure Verlangt where
  /-- Zustimmung der betroffenen Länder zum Staatsvertrag (Art 3 Abs 2). -/
  zustimmungBetroffenerLaender : Bool
  /-- Gesetz des Bundes, übereinstimmend mit den Gesetzen der betroffenen Länder (Art 3 Abs 3 Satz 1). -/
  gesetzDesBundes : Bool
  /-- Gesetze der betroffenen Länder, übereinstimmend (Art 3 Abs 3 Satz 1 und 2). -/
  gesetzeDerLaender : Bool
  deriving DecidableEq, Repr

/-- Art 3 Abs 2 und 3: Was eine Grenzänderung verlangt. Bundesgrenze: Zustimmung der betroffenen Länder zum Staatsvertrag (Abs 2).
    Innere Grenzänderung: übereinstimmende Gesetze des Bundes und der betroffenen Länder (Abs 3 Satz 1); innere Grenzbereinigung:
    übereinstimmende Gesetze der betroffenen Länder genügen (Abs 3 Satz 2).
    @key art3/abs2, art3/abs3 -/
def verlangt (lage : Lage) (grenzbereinigung : Bool) : Verlangt :=
  match lage, grenzbereinigung with
  | .bundesgrenze, _ => ⟨true, false, false⟩
  | .innerhalbBundesgebiet, false => ⟨false, true, true⟩
  | .innerhalbBundesgebiet, true => ⟨false, false, true⟩

/-- Art 3 Abs 4: Beschlüsse des Nationalrates über Grenzänderungen nach Abs 2 und 3 brauchen die Hälfte der Mitglieder und zwei Drittel
    der abgegebenen Stimmen (`some`: das Ergebnis dieser Regel, siehe `Verfassungsgesetz.beschlossen`). Bei Grenzbereinigungen gilt diese
    Regel nicht (`none`: Abs 4 sagt dazu nichts; die allgemeinen Regeln über Beschlüsse sind nicht Gegenstand dieses Moduls).
    @key art3/abs4 -/
def nationalratsBeschluss (grenzbereinigung : Bool) (anwesend ja nein : Nat) : Option Bool :=
  if grenzbereinigung then none
  else some (decide (Verfassungsgesetz.beschlossen anwesend ja nein))

/-- Bei der Bundesgrenze verlangt Art 3 nur die Zustimmung der betroffenen Länder zum Staatsvertrag und kein Gesetz des Bundes oder der Länder
    (Abs 2), gleich ob Grenzbereinigung (`false` heißt: Art 3 verlangt es nicht; die Genehmigung des Staatsvertrags selbst richtet sich nach Art 50). -/
theorem bundesgrenze_nur_zustimmung (b : Bool) :
    verlangt .bundesgrenze b = ⟨true, false, false⟩ := by
  cases b <;> rfl

/-- Eine innere Grenzänderung (keine Bereinigung) braucht übereinstimmende Gesetze von Bund und Ländern (Abs 3 Satz 1). -/
theorem innere_aenderung_bund_und_laender :
    verlangt .innerhalbBundesgebiet false = ⟨false, true, true⟩ := rfl

/-- Eine innere Grenzbereinigung braucht kein Gesetz des Bundes (Abs 3 Satz 2). -/
theorem innere_bereinigung_ohne_bund :
    (verlangt .innerhalbBundesgebiet true).gesetzDesBundes = false ∧
    (verlangt .innerhalbBundesgebiet true).gesetzeDerLaender = true := ⟨rfl, rfl⟩

/-- Die Länder sind bei jeder Grenzänderung beteiligt: Zustimmung oder Gesetz der betroffenen Länder (Abs 2 und 3). -/
theorem laender_immer_beteiligt (l : Lage) (b : Bool) :
    (verlangt l b).zustimmungBetroffenerLaender = true ∨ (verlangt l b).gesetzeDerLaender = true := by
  cases l <;> cases b <;> simp [verlangt]

/-- Zweidrittelbeschluss des Nationalrates bei einer Grenzänderung (92 Anwesende, 62 zu 30), 61 zu 31, zu wenige Anwesende (91),
    und die Grenzbereinigung ohne diese Regel. -/
example :
    nationalratsBeschluss false 92 62 30 = some true ∧
    nationalratsBeschluss false 92 61 31 = some false ∧
    nationalratsBeschluss false 91 91 0 = some false ∧
    nationalratsBeschluss true 92 61 31 = none := by
  decide

/-- Die Zweidrittelregel bei Grenzänderungen ist die des Art 44 Abs 1 (`Verfassungsgesetz.beschlossen`). -/
theorem grenzaenderung_wie_verfassungsgesetz (a j n : Nat) :
    nationalratsBeschluss false a j n = some (decide (Verfassungsgesetz.beschlossen a j n)) := rfl

/-! ### Art 4: einheitliches Wirtschaftsgebiet -/

/-- Maßnahmen, die Art 4 berührt. -/
inductive Massnahme where
  /-- Eine Zwischenzolllinie innerhalb des Bundes (Art 4 Abs 2). -/
  | zwischenzolllinie
  /-- Ein vorgeschobenes österreichisches Grenzzollamt auf dem Gebiet eines Nachbarstaates (OGH RS0053222). -/
  | vorgeschobenesGrenzzollamtImNachbarstaat
  /-- Eine sonstige Verkehrsbeschränkung; ob sie eine Verkehrsbeschränkung innerhalb des Bundes im Sinn des Abs 2 ist, ist die Wertung. -/
  | sonstigeVerkehrsbeschraenkung (innerhalbDesBundes : Wertung)
  deriving DecidableEq, Repr

/-- Art 4 Abs 1 und 2: Ob die Maßnahme die Einheitlichkeit des Währungs-, Wirtschafts- und Zollgebietes verletzt. Eine Zwischenzolllinie
    verletzt sie (Abs 2). Ein vorgeschobenes Grenzzollamt im Nachbarstaat berührt sie nicht (OGH RS0053222). Bei einer sonstigen
    Verkehrsbeschränkung entscheidet die Wertung.
    @key art4/abs1, art4/abs2 -/
def verletztEinheitlichkeit : Massnahme → Wertung
  | .zwischenzolllinie => ja
  | .vorgeschobenesGrenzzollamtImNachbarstaat => nein
  | .sonstigeVerkehrsbeschraenkung w => w

/-- Beide Seiten: die Zwischenzolllinie verletzt, das vorgeschobene Grenzzollamt nicht, die sonstige Beschränkung nur, wenn die Wertung
    sie als Beschränkung innerhalb des Bundes bejaht; offen bleibt offen. -/
theorem einheitlichkeit_faelle :
    verletztEinheitlichkeit .zwischenzolllinie = ja ∧
    verletztEinheitlichkeit .vorgeschobenesGrenzzollamtImNachbarstaat = nein ∧
    verletztEinheitlichkeit (.sonstigeVerkehrsbeschraenkung ja) = ja ∧
    verletztEinheitlichkeit (.sonstigeVerkehrsbeschraenkung nein) = nein ∧
    verletztEinheitlichkeit (.sonstigeVerkehrsbeschraenkung offen) = offen := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-! ### Art 5: Sitz der obersten Organe -/

/-- Art 5 Abs 1: Bundeshauptstadt und Sitz der obersten Organe des Bundes ist Wien.
    @key art5/abs1 -/
def bundeshauptstadt : Bundesland := .wien

/-- Die Bundeshauptstadt ist Wien (Abs 1). Der Satz folgt unmittelbar aus der Konstante und kann durch keine Mutation gebrochen werden (Mutationstest: Konstante ohne gültigen Mutanten). -/
theorem bundeshauptstadt_ist_wien (l : Bundesland) : bundeshauptstadt = l ↔ l = .wien := by
  constructor
  · intro h; exact h.symm
  · intro h; exact h.symm

/-- Art 5 Abs 2: Die Verlegung des Sitzes oberster Organe in einen anderen Ort des Bundesgebietes durch den Bundespräsidenten. Sie setzt
    den Antrag der Bundesregierung und einen Ort im Bundesgebiet voraus (fehlt eines feststehend: `nein`); außergewöhnliche Verhältnisse
    sind eine Wertung. `nein` heißt hier nur: Abs 2 trägt die Verlegung nicht. Die Gegenzeichnung ist nicht modelliert.
    @key art5/abs2 -/
def verlegungNachAbs2 (antragDerBundesregierung ortImBundesgebiet : Bool) (aussergewoehnlicheVerhaeltnisse : Wertung) : Wertung :=
  if antragDerBundesregierung = false ∨ ortImBundesgebiet = false then nein else aussergewoehnlicheVerhaeltnisse

/-- Ohne Antrag der Bundesregierung ist die Verlegung nach Abs 2 ausgeschlossen, auch bei außergewöhnlichen Verhältnissen. -/
theorem verlegung_ohne_antrag (o : Bool) (w : Wertung) : verlegungNachAbs2 false o w = nein := by
  simp [verlegungNachAbs2]

/-- Ein Ort außerhalb des Bundesgebietes scheidet feststehend aus. -/
theorem verlegung_ins_ausland (a : Bool) (w : Wertung) : verlegungNachAbs2 a false w = nein := by
  simp [verlegungNachAbs2]

/-- Mit Antrag und Ort im Bundesgebiet entscheiden allein die außergewöhnlichen Verhältnisse; offen bleibt offen. -/
theorem verlegung_nach_verhaeltnissen (w : Wertung) : verlegungNachAbs2 true true w = w := by
  simp [verlegungNachAbs2]

/-! ### Art 6: Hauptwohnsitz und Landesbürgerschaft -/

/-- Ein Wohnsitz einer Person (Art 6 Abs 3). -/
structure Wohnsitz where
  /-- Das Land, in dem der Wohnsitz liegt. -/
  land : Bundesland
  /-- Ob die Person sich hier in der erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat, den Mittelpunkt ihrer
      Lebensbeziehungen zu schaffen (Wertung, Art 6 Abs 3 Halbsatz 1). -/
  mittelpunktDerLebensbeziehungen : Wertung
  /-- Das Naheverhältnis bei der Gesamtbetrachtung der beruflichen, wirtschaftlichen und gesellschaftlichen Lebensbeziehungen, als
      Ordnungszahl (je größer, desto stärker; Art 6 Abs 3 Halbsatz 2). Die Gesamtbetrachtung selbst ist nicht modelliert. -/
  naheverhaeltnis : Nat
  deriving DecidableEq, Repr

/-- Art 6 Abs 3: Der Hauptwohnsitz einer Person. `none`: offen. `some none`: die Person hat keinen Hauptwohnsitz (kein Wohnsitz erfüllt die
    Voraussetzung feststehend). `some (some l)`: der Hauptwohnsitz liegt im Land `l`. Trifft die Voraussetzung bei mehreren Wohnsitzen zu,
    ist der mit dem überwiegenden Naheverhältnis der Hauptwohnsitz; ein Gleichstand der größten Naheverhältnisse lässt das Ergebnis offen
    (der Text sagt dazu nichts). Ein Wohnsitz, dessen Voraussetzung noch offen ist, lässt das Ergebnis offen, wenn er den feststehenden
    Kandidaten verdrängen oder gleichziehen könnte.
    @key art6/abs3 -/
def hauptwohnsitz (ws : List Wohnsitz) : Option (Option Bundesland) :=
  let jas := ws.filter (fun w => w.mittelpunktDerLebensbeziehungen = ja)
  let offene := ws.filter (fun w => w.mittelpunktDerLebensbeziehungen = offen)
  match jas with
  | [] => if offene = [] then some none else none
  | w0 :: rest =>
    let m := (w0 :: rest).foldl (fun x w => max x w.naheverhaeltnis) 0
    match (w0 :: rest).filter (fun w => w.naheverhaeltnis = m) with
    | [w] => if (offene.filter (fun o => m ≤ o.naheverhaeltnis)) = [] then some (some w.land) else none
    | _ => none

/-- Kein Wohnsitz mit dem Mittelpunkt der Lebensbeziehungen: kein Hauptwohnsitz. -/
theorem kein_mittelpunkt_kein_hauptwohnsitz :
    hauptwohnsitz [⟨.wien, nein, 5⟩, ⟨.tirol, nein, 9⟩] = some none := by decide

/-- Ein einziger Wohnsitz mit dem Mittelpunkt der Lebensbeziehungen ist der Hauptwohnsitz. -/
theorem ein_mittelpunkt_ist_hauptwohnsitz :
    hauptwohnsitz [⟨.wien, ja, 1⟩, ⟨.tirol, nein, 9⟩] = some (some .wien) := by decide

/-- Bei mehreren Wohnsitzen mit dem Mittelpunkt entscheidet das überwiegende Naheverhältnis (Abs 3 Halbsatz 2), in beiden Reihenfolgen. -/
theorem ueberwiegendes_naheverhaeltnis :
    hauptwohnsitz [⟨.wien, ja, 3⟩, ⟨.tirol, ja, 4⟩] = some (some .tirol) ∧
    hauptwohnsitz [⟨.tirol, ja, 4⟩, ⟨.wien, ja, 3⟩] = some (some .tirol) := by decide

/-- Gleich starkes Naheverhältnis: kein überwiegendes, das Ergebnis ist offen. -/
theorem gleichstand_offen :
    hauptwohnsitz [⟨.wien, ja, 4⟩, ⟨.tirol, ja, 4⟩] = none := by decide

/-- Ein Wohnsitz mit offener Voraussetzung lässt das Ergebnis offen, wenn er den Kandidaten verdrängen könnte (gleiches oder stärkeres
    Naheverhältnis), und nicht, wenn er schwächer ist (feststehend schlägt offen). -/
theorem offener_wohnsitz :
    hauptwohnsitz [⟨.wien, ja, 4⟩, ⟨.tirol, offen, 4⟩] = none ∧
    hauptwohnsitz [⟨.wien, ja, 4⟩, ⟨.tirol, offen, 3⟩] = some (some .wien) ∧
    hauptwohnsitz [⟨.tirol, offen, 3⟩] = none := by decide

/-- Art 6 Abs 2: Ob die Person Landesbürger des Landes `l` ist. Staatsbürger mit Hauptwohnsitz in `l` sind dessen Landesbürger. Hat sie in
    `l` nur einen Wohnsitz (nicht den Hauptwohnsitz), ist sie es nur, wenn das Landesgesetz von `l` das vorsieht. In allen anderen Fällen
    sagt Abs 2 nichts (`offen`); das ist kein „nein“.
    @key art6/abs2 -/
def landesbuerger (staatsbuerger : Bool) (hauptwohnsitzLand : Option Bundesland) (wohnsitzInLand : Bool)
    (landesgesetzSiehtWohnsitzVor : Bool) (l : Bundesland) : Wertung :=
  if staatsbuerger = false then offen
  else if hauptwohnsitzLand = some l then ja
  else if wohnsitzInLand = true ∧ landesgesetzSiehtWohnsitzVor = true then ja
  else offen

/-- Ein Hauptwohnsitz begründet die Landesbürgerschaft nur in genau einem Land: Für ein anderes Land als das des Hauptwohnsitzes gibt
    es `ja` nur über den bloßen Wohnsitz und das Landesgesetz. -/
theorem landesbuerger_anderes_land_nur_ueber_wohnsitz (s : Bool) (h l : Bundesland) (w g : Bool) (hl : h ≠ l)
    (hja : landesbuerger s (some h) w g l = ja) : w = true ∧ g = true := by
  simp only [landesbuerger] at hja
  have : (some h : Option Bundesland) ≠ some l := fun e => hl (Option.some.inj e)
  split at hja <;> simp_all

/-- Der Hauptwohnsitz im Land macht den Staatsbürger zum Landesbürger, gleich was das Landesgesetz sagt. -/
theorem hauptwohnsitz_macht_landesbuerger (l : Bundesland) (w g : Bool) :
    landesbuerger true (some l) w g l = ja := by
  simp [landesbuerger]

/-- Ein bloßer Wohnsitz genügt nur mit Landesgesetz (beide Seiten). -/
theorem wohnsitz_braucht_landesgesetz :
    landesbuerger true (some .wien) true true .tirol = ja ∧
    landesbuerger true (some .wien) true false .tirol = offen ∧
    landesbuerger true (some .wien) false true .tirol = offen := by decide

/-- Wer nicht Staatsbürger ist, wird von Abs 2 nicht erfasst: offen, nie ja. -/
theorem kein_staatsbuerger_offen (h : Option Bundesland) (w g : Bool) (l : Bundesland) :
    landesbuerger false h w g l = offen := by
  simp [landesbuerger]

/-- Angelegenheiten, in denen bei Festnahme oder Anhaltung die früheren Wohnsitze gelten (Art 6 Abs 4). -/
inductive Angelegenheit where
  /-- Durchführung der Wahl des Bundespräsidenten. -/
  | bundespraesidentenwahl
  /-- Wahlen zu den allgemeinen Vertretungskörpern. -/
  | wahlAllgemeineVertretungskoerper
  /-- Wahlen zum Europäischen Parlament. -/
  | europawahl
  /-- Wahl des Bürgermeisters durch die zur Wahl des Gemeinderates Berechtigten. -/
  | buergermeisterwahl
  /-- Durchführung von Volksbegehren, Volksabstimmungen und Volksbefragungen auf Grund der Bundesverfassung oder einer Landesverfassung. -/
  | volksrechte
  /-- Unmittelbare Mitwirkung der zum Gemeinderat Wahlberechtigten an Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde. -/
  | gemeindeMitwirkung
  /-- Jede andere Angelegenheit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Art 6 Abs 4: Der für die Angelegenheit maßgebliche Hauptwohnsitz. In den genannten Angelegenheiten gilt für die Dauer einer Festnahme
    oder Anhaltung der letzte Hauptwohnsitz außerhalb des Ortes der Festnahme oder Anhaltung vor dieser; sonst der gegenwärtige. Es
    ist nur der Hauptwohnsitz modelliert, nicht die Wohnsitze im Plural.
    @key art6/abs4 -/
def massgeblicherHauptwohnsitz (a : Angelegenheit) (festgenommenOderAngehalten : Bool)
    (gegenwaertig letzterVorAnhaltung : Option Bundesland) : Option Bundesland :=
  if a ≠ .sonstige ∧ festgenommenOderAngehalten = true then letzterVorAnhaltung else gegenwaertig

/-- In einer Wahlangelegenheit gilt bei Anhaltung der letzte Hauptwohnsitz davor; ohne Anhaltung der gegenwärtige; in einer sonstigen
    Angelegenheit auch bei Anhaltung der gegenwärtige. -/
theorem anhaltung_wahl_letzter_hauptwohnsitz :
    massgeblicherHauptwohnsitz .bundespraesidentenwahl true (some .tirol) (some .wien) = some .wien ∧
    massgeblicherHauptwohnsitz .bundespraesidentenwahl false (some .tirol) (some .wien) = some .tirol ∧
    massgeblicherHauptwohnsitz .sonstige true (some .tirol) (some .wien) = some .tirol := by decide

/-- Jede der sechs genannten Angelegenheiten wird gleich behandelt. -/
theorem genannte_angelegenheiten_gleich (a : Angelegenheit) (h : a ≠ .sonstige) (g l : Option Bundesland) :
    massgeblicherHauptwohnsitz a true g l = l := by
  simp [massgeblicherHauptwohnsitz, h]

/-- Eine innere Grenzbereinigung braucht weder die Zustimmung der Länder zu einem Staatsvertrag noch ein Gesetz des Bundes, nur übereinstimmende
    Gesetze der betroffenen Länder (Abs 3 Satz 2). -/
theorem innere_bereinigung_nur_laendergesetze :
    verlangt .innerhalbBundesgebiet true = ⟨false, false, true⟩ := rfl

/-- Das Naheverhältnis null genügt für den Hauptwohnsitz, wenn nur ein Wohnsitz den Mittelpunkt der Lebensbeziehungen trägt. -/
theorem naheverhaeltnis_null_genuegt :
    hauptwohnsitz [⟨.wien, ja, 0⟩] = some (some .wien) ∧ hauptwohnsitz [⟨.wien, ja, 0⟩, ⟨.tirol, ja, 0⟩] = none := by decide

end AustrianLawLean.BVG.Staatsgrundlagen
