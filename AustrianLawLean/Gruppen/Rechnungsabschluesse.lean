import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Genehmigung des Bundesrechnungsabschlusses‘: Schema und Prüffunktionen

Pilot ‚Kleine Vorschriften formal erfassen‘ (16. 12. 2026). Die Gruppe `bundesrechnungsabschluesse` (Seite „Kleine
Vorschriften“) besteht aus Bundesgesetzen, die jeweils den Bundesrechnungsabschluss eines Finanzjahres genehmigen. Das
Schema ist starr: ein Finanzjahr, eine Fundstelle im BGBl, ein Inkrafttretensdatum, dazu das Ausgabedatum des BGBl und
der Tag des Nationalratsbeschlusses, soweit das RIS sie führt (ab 2004). Die Instanzen stehen in
`AustrianLawLean/Gruppen/RechnungsabschluesseDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand
geändert), die Sätze über die ganze Liste in `AustrianLawLean/Gruppen/RechnungsabschluessePruefung.lean`. Diese Datei hat nur
Schema, Belege und Prüffunktionen, damit die Daten sie importieren können.

Fassung: RIS, geltende Fassung am 16. Dezember 2026. B-VG Art. 121 (`NOR40260256`), B-VG Art. 49 (`NOR40152501`), RHG 1948 § 9
(`NOR40176742`), BHG 2013 § 4 (`NOR40113938`).

Zitate (Rechtsgrundlage):
* **Art. 121 Abs 2 B-VG:** „Der Rechnungshof verfasst den Bundesrechnungsabschluss und legt ihn dem Nationalrat vor.“
* **Art. 49 Abs 1 B-VG** (Satz 2): „Soweit nicht ausdrücklich anderes bestimmt ist, treten sie mit Ablauf des Tages ihrer Kundmachung in Kraft und gelten für das gesamte Bundesgebiet.“
* **§ 9 Abs 1 RHG 1948** (Auszug): „[…] die der Rechnungshof zu berücksichtigen oder mit allfälligen Gegenbemerkungen zugleich
  mit dem Bundesrechnungsabschluss dem Nationalrat spätestens bis zum 30. Juni des folgenden Finanzjahres zur
  verfassungsmäßigen Behandlung vorzulegen hat.“
* **§ 4 BHG 2013:** „Der Bundeshaushalt ist für jedes Finanzjahr gesondert zu führen. Finanzjahr ist das Kalenderjahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Siehe `AustrianLawLean/Gruppen/RechnungsabschluessePruefung.lean`.

## Nicht modelliert

* Der Inhalt der Rechnungsabschlüsse (Zahlen), die Vorlage durch den Rechnungshof und der Tag, an dem der Nationalrat den
  Abschluss erhält (er steht nicht im RIS-Datensatz).
* Wer das Gesetz beschließt (Nationalrat ohne Bundesrat, Art. 42 B-VG), und ob die Genehmigung zwingend als Bundesgesetz
  ergeht: Das Modell prüft nur, ob die Liste der Gesetze in sich stimmig ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Genehmigung des Bundesrechnungsabschlusses (Art. 121 Abs 2 B-VG, Art. 49 B-VG, § 9 RHG 1948, § 4 BHG 2013) | `Abschluss`, `lueckenlos`, `abstandMonate`

namespace AustrianLawLean.Gruppen.Rechnungsabschluesse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Instanz der Gruppe: das Gesetz, das den Bundesrechnungsabschluss eines Finanzjahres genehmigt.
`jahr` ist das Finanzjahr aus dem Wortlaut von Art. 1 (‚Dem vom Rechnungshof dem Nationalrat vorgelegten
Bundesrechnungsabschluss für das Jahr … wird die Genehmigung erteilt.‘); `none`, wenn Titel und Wortlaut nicht
übereinstimmen. `inkraft` ist das Inkrafttretensdatum des RIS, `ausgabe` der Tag der Ausgabe des BGBl (Kundmachung) und
`beschluss` der Tag des Nationalratsbeschlusses, beide `none`, wo das RIS sie nicht führt (BGBl authentisch beginnt 2004). -/
structure Abschluss where
  jahr : Option Nat
  bgbl : Bgbl
  inkraft : Datum
  ausgabe : Option Datum
  beschluss : Option Datum
  gesetzesnummer : String
  nor : String
  deriving Repr

/-! ## Jahre und Lücken -/

/-- Die Finanzjahre der Liste (Instanzen ohne gesichertes Jahr fehlen hier). -/
def jahre (l : List Abschluss) : List Nat := l.filterMap (·.jahr)

/-- Wie oft die Liste das Finanzjahr `j` genehmigt. -/
def anzahl (l : List Abschluss) (j : Nat) : Nat := (jahre l).count j

/-- Ein Finanzjahr, das im Bestand fehlt, mit dem Grund (hier nur, was belegt ist). -/
structure Luecke where
  jahr : Nat
  grund : String
  deriving Repr

/-- Das Jahr `j` stimmt: genau eine Genehmigung, oder, wenn es als Lücke eingetragen ist, keine. Eine eingetragene Lücke, für
die es doch eine Genehmigung gibt, ist ebenso ein Fehler wie ein Jahr ohne Genehmigung und ohne Eintrag. -/
def jahrStimmt (l : List Abschluss) (luecken : List Luecke) (j : Nat) : Bool :=
  if luecken.any (·.jahr == j) then anzahl l j == 0 else anzahl l j == 1

/-- Alle Finanzjahre von `von` bis `bis` (einschließlich) stimmen. -/
def lueckenlos (l : List Abschluss) (luecken : List Luecke) (von bis : Nat) : Bool :=
  (List.range' von (bis + 1 - von)).all (jahrStimmt l luecken)

/-- Alle Instanzen tragen ein gesichertes Finanzjahr zwischen `von` und `bis`. -/
def alleImBereich (l : List Abschluss) (von bis : Nat) : Bool :=
  l.all fun a => match a.jahr with
    | some j => von ≤ j && j ≤ bis
    | none => false

/-! ## Zeit: nach dem Ende des Finanzjahres -/

/-- Der letzte Tag des Finanzjahres `j`; Finanzjahr ist das Kalenderjahr (§ 4 BHG 2013). -/
def jahresende (j : Nat) : Datum := ⟨j, 12, 31⟩

/-- Liegt das Datum `d` nach dem Ende des Finanzjahres `a.jahr`? `offen`, wenn das Finanzjahr nicht gesichert ist. -/
def nachJahresende (a : Abschluss) (d : Datum) : Wertung :=
  match a.jahr with
  | some j => ofBool (Datum.lt (jahresende j) d)
  | none => offen

/-- Das Inkrafttreten liegt nach dem Ende des Finanzjahres, das der Abschluss betrifft. -/
def inkraftNachJahresende (a : Abschluss) : Wertung := nachJahresende a a.inkraft

/-- Die Ausgabe des BGBl liegt nach dem Ende des Finanzjahres; `offen`, wenn das RIS das Ausgabedatum nicht führt. -/
def ausgabeNachJahresende (a : Abschluss) : Wertung :=
  match a.ausgabe with
  | some d => nachJahresende a d
  | none => offen

/-- Abstand in ganzen Monaten vom Ende des Finanzjahres bis zum Monat des Inkrafttretens (Dezember des Finanzjahres ist
Monat 0; ein Inkrafttreten im Jänner danach ist Monat 1). `none` ohne gesichertes Finanzjahr oder wenn das Inkrafttreten
nicht nach dem Jahresende liegt. -/
def abstandMonate (a : Abschluss) : Option Nat :=
  match a.jahr with
  | some j =>
    if Datum.lt (jahresende j) a.inkraft then some ((a.inkraft.jahr * 12 + a.inkraft.monat) - (j * 12 + 12)) else none
  | none => none

/-- Das Inkrafttreten liegt höchstens `m` Monate nach dem Jahresende (und nach ihm). -/
def abstandHoechstens (a : Abschluss) (m : Nat) : Bool :=
  match abstandMonate a with
  | some n => n ≤ m
  | none => false

/-- Das Inkrafttreten liegt mindestens `m` Monate nach dem Jahresende. -/
def abstandMindestens (a : Abschluss) (m : Nat) : Bool :=
  match abstandMonate a with
  | some n => m ≤ n
  | none => false

/-! ## Kundmachung und Inkrafttreten -/

/-- Art. 49 Abs 1 B-VG: Ohne andere Anordnung beginnt die Wirksamkeit eines im BGBl kundgemachten Bundesgesetzes mit Ablauf
des Tages der Herausgabe; das Inkrafttreten liegt dann am Folgetag der Ausgabe. `offen`, wenn die Ausgabe nicht bekannt ist. -/
def inkraftFolgetagAusgabe (a : Abschluss) : Wertung :=
  match a.ausgabe with
  | some d => ofBool (a.inkraft == Datum.folgetag d)
  | none => offen

/-- Der Beschluss im Nationalrat liegt vor der Ausgabe des BGBl und, wenn bekannt, nach dem Ende des Finanzjahres. -/
def beschlussVorAusgabe (a : Abschluss) : Wertung :=
  match a.beschluss, a.ausgabe with
  | some b, some d => ofBool (Datum.lt b d)
  | _, _ => offen

/-- Alle Instanzen erfüllen die dreiwertige Prüfung `p` (`ja`) oder keine verletzt sie und mindestens eine ist offen
(`offen`); verletzt eine, ist das Ergebnis `nein`. -/
def alle (l : List Abschluss) (p : Abschluss → Wertung) : Wertung :=
  l.foldl (fun r a => und r (p a)) ja

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Abschluss) (p : Abschluss → Wertung) (w : Wertung) : Nat :=
  (l.filter fun a => p a == w).length

end AustrianLawLean.Gruppen.Rechnungsabschluesse
