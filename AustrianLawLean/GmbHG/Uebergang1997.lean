import AustrianLawLean.GmbHG.Schlussbestimmungen121
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 114/1997 (Art. 12 GmbHG)

Art. 12 der Sammelnovelle BGBl. I Nr. 114/1997 regelt, wann die Änderungen des AktG (Art. VI) und des GmbHG (Art. VII) gelten. Das Modul rechnet zwei Stichtage: das Inkrafttreten der Ziffern des Abs 3 mit 1. Juli 1998 (§§ 82 und 86 AktG, §§ 22 und 30a GmbHG) und die erste Anwendung der Ziffern des Abs 11 auf Geschäftsjahre, die nach dem 30. September 1997 beginnen (§§ 81, 92 bis 95 und 125 AktG, §§ 28a, 30g, 30h, 30i und 30j GmbHG). Es ordnet jede Ziffer dem Paragraphen zu, den der Text in Klammern nennt, und vergleicht die Stichtage mit den späteren Übergangsregeln des § 127 (`GmbHG.Schlussbestimmungen121`) und mit der Berichtspflicht des § 28a (`GmbHG.Haftung25`). Die übrigen Absätze führt das RIS nur als Anmerkung.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 12 (`NOR12160339`).

Zitate:
* **Art. 12 GmbHG (BGBl. I Nr. 114/1997):**
  * Art 12 Abs 3: „Art. VI Z 2 und 3 (§§ 82 und 86 AktG) und Art. VII Z 4 und 7 (§§ 22 und 30a GmbHG) treten mit 1. Juli 1998 in Kraft.“
  * Art 12 Abs 11: „Art. VI Z 1, 4 bis 7 und 9 (§§ 81, 92, 93, 94, 95 und 125 AktG) sowie Art. VII Z 6 und 10 bis 13 (§§ 28a, 30g, 30h, 30i und 30j GmbHG) sind erstmalig auf nach dem 30. September 1997 beginnende Geschäftsjahre anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Art. 12: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 114/1997. Das RIS führt Rechtsprechung dazu nicht unter „GmbHG Art. 12“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; eine Suche nach dem Änderungsgesetz ist nicht gemacht). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Inkrafttreten der Ziffern des Abs 11:** Abs 11 sagt, auf welche Geschäftsjahre die Ziffern erstmalig anzuwenden sind, nicht, wann sie in Kraft treten; die allgemeine Inkrafttretensbestimmung (Abs 1) führt das RIS nur als Anmerkung. Das Modell rechnet für sie nur das Geschäftsjahr (`geschaeftsjahr12`); für Ziffern, die weder Abs 3 noch Abs 11 nennen, gibt es ‚nicht geregelt‘.
* **Geschäftsjahre, die bis zum 30. September 1997 beginnen (Abs 11):** ‚erstmalig‘ schließt die neue Fassung für sie aus (`ausgeschlossen`). Welche Fassung für sie gilt, sagt Abs 11 nicht; das Modell rechnet den Inhalt der früheren Fassungen nicht.
* **Ziffer und Paragraph:** Der Text nennt die Ziffern und in Klammern die Paragraphen. Das Modell nimmt die Klammer als Zuordnung in der Reihenfolge der Aufzählung (`ziffer12`); dass sie stimmt, ist nicht am Bundesgesetzblatt geprüft.

## Befunde

* **Stichtage (`inKraft12_beispiele`, `geschaeftsjahr12_beispiele`):** Die Ziffern des Abs 3 sind ab dem 1. Juli 1998 in Kraft, am 30. Juni 1998 nicht. Die Ziffern des Abs 11 gelten erstmals für ein Geschäftsjahr, das am 1. Oktober 1997 beginnt, nicht für eines, das am 30. September 1997 beginnt. Andere Ziffern (etwa Art. VI Z 8, Art. VII Z 5) regeln die beiden Absätze nicht.
* **Zuordnung der GmbHG-Paragraphen (`anzuwenden12_beispiele`):** §§ 22 und 30a nach dem Tag (Abs 3), §§ 28a und 30g bis 30j nach dem Beginn des Geschäftsjahres (Abs 11).
* **Abgleich mit `GmbHG.Schlussbestimmungen121` (`geschaeftsjahr12_und_127`, `p30a12_und_127`):** Jedes Geschäftsjahr, für das § 127 Abs 18 die Fassung BGBl. I Nr. 22/2015 anordnet (`Schlussbestimmungen121.geschaeftsjahrRAEG127`), oder für das § 127 Abs 8 Satz 3 die Fassung BGBl. I Nr. 70/2008 des § 30g Abs 4a anordnet (`Schlussbestimmungen121.fassung30g127`), liegt nach dem Stichtag des Abs 11: Die Stichtage folgen einander ohne Widerspruch. Für § 30a: Eine Wahl am 1. März 2000 fällt unter die Fassung BGBl. I Nr. 114/1997 (in Kraft seit 1. Juli 1998), die Fassung BGBl. I Nr. 59/2005 ist auf sie nach § 127 Abs 4 Satz 2 nicht anzuwenden; das Inkrafttreten nach Abs 3 liegt vor dem nach § 127 Abs 4 Satz 1.
* **Abgleich mit `GmbHG.Haftung25` (`berichtspflicht28a_und_12`):** `Haftung25.berichtspflicht28a` rechnet die Pflicht zum Jahresbericht nach der geltenden Fassung ohne Rücksicht auf das Geschäftsjahr. Für ein Geschäftsjahr, das am 1. Jänner 1997 beginnt, ist § 28a in der Fassung BGBl. I Nr. 114/1997 nach Abs 11 nicht anzuwenden; das Modul `Haftung25` kennt diese Grenze nicht (es rechnet die geltende Fassung).

**Annahmen:**

* Kodierung wie in `GmbHG.Schlussbestimmungen121`: ‚tritt mit … in Kraft‘ gilt ab Beginn dieses Tages (davor `ausgeschlossen`, ab dann `besteht`); ‚erstmalig auf … anzuwenden‘ gibt für spätere Geschäftsjahre `besteht` und für frühere `ausgeschlossen`. Was keiner der beiden Absätze nennt, ist ‚nicht geregelt‘.
* Ein Geschäftsjahr wird durch den Tag seines Beginns (`KalenderTag`) bestimmt. Fristen enthält Art. 12 nicht; Stichtage werden nicht verschoben.

## Mutationstest

Lauf am 20. Dezember 2026 (`tools/mutiere.py`, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang1997`): 82 Mutanten, 80 gültig, 73 getötet, 7 überlebt, 2 ungültig (Fehler in einer Definition). Alle sieben Überlebenden lagen in `ziffer12` (Zuordnung von Ziffern zu Paragraphen, von keinem Satz vollständig geprüft); dazu kam `ziffer12_zuordnung`. Nachlauf `--def ziffer12` (Verzeichnis `…/Uebergang1997b`): 21 Mutanten, 21 gültig, 21 getötet, 0 überlebt. Sätze ohne brechenden Mutanten im vollen Lauf: `jahr_le_von_lt12` und `lt_von_jahr12`, Hilfssätze über `Datum.lt` aus `Grundlagen.Datum`, die keine Definition dieses Moduls benutzen.

## Nicht modelliert

* @nicht-modelliert art12/abs1: Anmerkung des RIS (‚Inkrafttretensbestimmung‘) ohne Normtext; kein Stichtag, den das Modell rechnen könnte.
* @nicht-modelliert art12/abs2: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs4: Anmerkung des RIS (Übergangsrecht zu anderen Artikeln der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs5: Anmerkung des RIS (Übergangsrecht zu anderen Artikeln der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs6: Anmerkung des RIS (Übergangsrecht zu anderen Artikeln der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs7: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs8: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs9: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs10: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs12: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.
* @nicht-modelliert art12/abs13: Anmerkung des RIS (Übergangsrecht zu einem anderen Artikel der Sammelnovelle) ohne Normtext.

Nicht abgebildet ist der Inhalt der geänderten Paragraphen des AktG und der früheren Fassungen der GmbHG-Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 12 GmbHG (BGBl. I Nr. 114/1997) | `geschaeftsjahr12_und_127`, `p30a12_und_127`, `berichtspflicht28a_und_12`, `geschaeftsjahr12_beispiele`

namespace AustrianLawLean.GmbHG.Uebergang1997

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Ziffern und Paragraphen -/

/-- Ein Artikel der Sammelnovelle, den Art. 12 Abs 3 und 11 nennen. -/
inductive Artikel12 where
  /-- Art. VI (Änderungen des AktG). -/
  | vi
  /-- Art. VII (Änderungen des GmbHG). -/
  | vii
  deriving DecidableEq, Repr

/-- Eine Ziffer eines Artikels der Sammelnovelle. -/
structure Ziffer12 where
  artikel : Artikel12
  z : Nat
  deriving DecidableEq, Repr

/-- **Art. 12 Abs 3:** Nennt Abs 3 die Ziffer? Art. VI Z 2 und 3, Art. VII Z 4 und 7.
    * @key art12/abs3 -/
def abs3_12 (z : Ziffer12) : Bool :=
  match z.artikel with
  | .vi => z.z == 2 || z.z == 3
  | .vii => z.z == 4 || z.z == 7

/-- **Art. 12 Abs 11:** Nennt Abs 11 die Ziffer? Art. VI Z 1, 4 bis 7 und 9, Art. VII Z 6 und 10 bis 13.
    * @key art12/abs11 -/
def abs11_12 (z : Ziffer12) : Bool :=
  match z.artikel with
  | .vi => z.z == 1 || (4 ≤ z.z && z.z ≤ 7) || z.z == 9
  | .vii => z.z == 6 || (10 ≤ z.z && z.z ≤ 13)

/-- **Art. 12 Abs 3:** Der Tag des Inkrafttretens, 1. Juli 1998.
    * @key art12/abs3 -/
def inKraftAbs3_12 : Datum := ⟨1998, 7, 1⟩

/-- **Art. 12 Abs 11:** Der Stichtag, 30. September 1997; erfasst sind Geschäftsjahre, die danach beginnen.
    * @key art12/abs11 -/
def stichtagAbs11_12 : Datum := ⟨1997, 9, 30⟩

/-- **Art. 12 Abs 3:** Ist die Ziffer am Tag `tag` in Kraft? Für die Ziffern des Abs 3 ab dem 1. Juli 1998 `besteht`, davor `ausgeschlossen`. Für andere Ziffern sagt Abs 3 nichts (‚nicht geregelt‘).
    * @key art12/abs3 -/
def inKraft12 (z : Ziffer12) (tag : KalenderTag) : Ausgang :=
  if abs3_12 z then (if Datum.lt tag.val inKraftAbs3_12 then .ausgeschlossen else .besteht) else .nichtGeregelt

/-- **Art. 12 Abs 11:** Ist die Ziffer auf das Geschäftsjahr anzuwenden, das am Tag `beginn` beginnt? Für die Ziffern des Abs 11 ‚erstmalig auf nach dem 30. September 1997 beginnende‘: danach `besteht`, bis dahin `ausgeschlossen`. Für andere Ziffern sagt Abs 11 nichts (‚nicht geregelt‘).
    * @key art12/abs11 -/
def geschaeftsjahr12 (z : Ziffer12) (beginn : KalenderTag) : Ausgang :=
  if abs11_12 z then (if Datum.lt stichtagAbs11_12 beginn.val then .besteht else .ausgeschlossen) else .nichtGeregelt

/-- Ein Paragraph des GmbHG, den Art. 12 Abs 3 oder 11 in Klammern nennt. -/
inductive ParagraphGmbHG12 where
  | p22
  | p28a
  | p30a
  | p30g
  | p30h
  | p30i
  | p30j
  deriving DecidableEq, Repr

/-- **Art. 12 Abs 3 und 11 (Klammern):** Die Ziffer des Art. VII, die den Paragraphen ändert, in der Reihenfolge der Aufzählung: § 22 Z 4, § 30a Z 7 (Abs 3); § 28a Z 6, § 30g Z 10, § 30h Z 11, § 30i Z 12, § 30j Z 13 (Abs 11).
    * @key art12/abs3
    * @key art12/abs11 -/
def ziffer12 : ParagraphGmbHG12 → Ziffer12
  | .p22 => ⟨.vii, 4⟩
  | .p30a => ⟨.vii, 7⟩
  | .p28a => ⟨.vii, 6⟩
  | .p30g => ⟨.vii, 10⟩
  | .p30h => ⟨.vii, 11⟩
  | .p30i => ⟨.vii, 12⟩
  | .p30j => ⟨.vii, 13⟩

/-- **Art. 12 Abs 3 und 11:** Ist der Paragraph des GmbHG in der Fassung BGBl. I Nr. 114/1997 anzuwenden, am Tag `tag` und für das Geschäftsjahr, das am Tag `beginn` beginnt? §§ 22 und 30a nach dem Tag (`inKraft12`, Abs 3), die übrigen nach dem Geschäftsjahr (`geschaeftsjahr12`, Abs 11). Je Paragraph zählt nur eine der beiden Angaben; die andere ist für ihn unerheblich (`anzuwenden12_unerheblich`).
    * @key art12/abs3
    * @key art12/abs11 -/
def anzuwenden12 (p : ParagraphGmbHG12) (beginn tag : KalenderTag) : Ausgang :=
  if abs3_12 (ziffer12 p) then inKraft12 (ziffer12 p) tag else geschaeftsjahr12 (ziffer12 p) beginn

/-! ## Sätze -/

/-- **Abs 3, beidseitig:** am 30. Juni 1998 nicht in Kraft, am 1. Juli 1998 in Kraft; für jede Ziffer des Abs 3. Art. VI Z 1 und 4, Art. VII Z 3, 5, 6 und 8 nennt Abs 3 nicht. -/
theorem inKraft12_beispiele :
    inKraft12 ⟨.vi, 2⟩ (kt 1998 6 30) = .ausgeschlossen ∧ inKraft12 ⟨.vi, 2⟩ (kt 1998 7 1) = .besteht ∧
    inKraft12 ⟨.vi, 3⟩ (kt 1998 6 30) = .ausgeschlossen ∧ inKraft12 ⟨.vi, 3⟩ (kt 1998 7 1) = .besteht ∧
    inKraft12 ⟨.vii, 4⟩ (kt 1998 6 30) = .ausgeschlossen ∧ inKraft12 ⟨.vii, 4⟩ (kt 1998 7 1) = .besteht ∧
    inKraft12 ⟨.vii, 7⟩ (kt 1998 6 30) = .ausgeschlossen ∧ inKraft12 ⟨.vii, 7⟩ (kt 1998 7 1) = .besteht ∧
    inKraft12 ⟨.vii, 7⟩ (kt 2026 12 20) = .besteht ∧ inKraft12 ⟨.vii, 7⟩ (kt 1997 7 1) = .ausgeschlossen ∧
    inKraft12 ⟨.vi, 1⟩ (kt 1998 7 1) = .nichtGeregelt ∧ inKraft12 ⟨.vi, 4⟩ (kt 1998 7 1) = .nichtGeregelt ∧
    inKraft12 ⟨.vii, 3⟩ (kt 1998 7 1) = .nichtGeregelt ∧ inKraft12 ⟨.vii, 5⟩ (kt 1998 7 1) = .nichtGeregelt ∧
    inKraft12 ⟨.vii, 6⟩ (kt 1998 7 1) = .nichtGeregelt ∧ inKraft12 ⟨.vii, 8⟩ (kt 1998 7 1) = .nichtGeregelt := by
  decide

/-- **Abs 11, beidseitig:** Ein Geschäftsjahr, das am 30. September 1997 beginnt, ist ausgeschlossen, eines ab dem 1. Oktober 1997 erfasst; für jede Ziffer des Abs 11. Art. VI Z 2, 3 und 8, Art. VII Z 5, 7, 9 und 14 nennt Abs 11 nicht. -/
theorem geschaeftsjahr12_beispiele :
    geschaeftsjahr12 ⟨.vi, 1⟩ (kt 1997 9 30) = .ausgeschlossen ∧ geschaeftsjahr12 ⟨.vi, 1⟩ (kt 1997 10 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vi, 4⟩ (kt 1997 10 1) = .besteht ∧ geschaeftsjahr12 ⟨.vi, 5⟩ (kt 1997 10 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vi, 6⟩ (kt 1997 10 1) = .besteht ∧ geschaeftsjahr12 ⟨.vi, 7⟩ (kt 1997 10 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vi, 9⟩ (kt 1997 9 30) = .ausgeschlossen ∧ geschaeftsjahr12 ⟨.vi, 9⟩ (kt 1997 10 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vii, 6⟩ (kt 1997 9 30) = .ausgeschlossen ∧ geschaeftsjahr12 ⟨.vii, 6⟩ (kt 1997 10 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vii, 10⟩ (kt 1997 10 1) = .besteht ∧ geschaeftsjahr12 ⟨.vii, 11⟩ (kt 1997 10 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vii, 12⟩ (kt 1997 10 1) = .besteht ∧ geschaeftsjahr12 ⟨.vii, 13⟩ (kt 1997 9 30) = .ausgeschlossen ∧
    geschaeftsjahr12 ⟨.vii, 13⟩ (kt 1997 10 1) = .besteht ∧ geschaeftsjahr12 ⟨.vii, 13⟩ (kt 1998 1 1) = .besteht ∧
    geschaeftsjahr12 ⟨.vi, 2⟩ (kt 1998 1 1) = .nichtGeregelt ∧ geschaeftsjahr12 ⟨.vi, 3⟩ (kt 1998 1 1) = .nichtGeregelt ∧
    geschaeftsjahr12 ⟨.vi, 8⟩ (kt 1998 1 1) = .nichtGeregelt ∧ geschaeftsjahr12 ⟨.vii, 5⟩ (kt 1998 1 1) = .nichtGeregelt ∧
    geschaeftsjahr12 ⟨.vii, 7⟩ (kt 1998 1 1) = .nichtGeregelt ∧ geschaeftsjahr12 ⟨.vii, 9⟩ (kt 1998 1 1) = .nichtGeregelt ∧
    geschaeftsjahr12 ⟨.vii, 14⟩ (kt 1998 1 1) = .nichtGeregelt ∧ geschaeftsjahr12 ⟨.vi, 10⟩ (kt 1998 1 1) = .nichtGeregelt := by
  decide

/-- **Abs 3 und 11 überschneiden sich nicht:** Keine Ziffer steht in beiden Absätzen. -/
theorem abs3_abs11_getrennt12 (z : Ziffer12) : ¬ (abs3_12 z = true ∧ abs11_12 z = true) := by
  rcases z with ⟨a, n⟩
  cases a <;> simp [abs3_12, abs11_12] <;> omega

/-- **GmbHG-Paragraphen:** § 22 und § 30a nach dem Tag (am 1. Juli 1998 in Kraft, am 30. Juni nicht), § 28a, § 30g bis § 30j nach dem Geschäftsjahr (Beginn 1. Oktober 1997 erfasst, 30. September nicht). -/
theorem anzuwenden12_beispiele :
    anzuwenden12 .p22 (kt 1998 1 1) (kt 1998 6 30) = .ausgeschlossen ∧ anzuwenden12 .p22 (kt 1997 1 1) (kt 1998 7 1) = .besteht ∧
    anzuwenden12 .p30a (kt 1998 1 1) (kt 1998 6 30) = .ausgeschlossen ∧ anzuwenden12 .p30a (kt 1997 1 1) (kt 1998 7 1) = .besteht ∧
    anzuwenden12 .p28a (kt 1997 9 30) (kt 2000 1 1) = .ausgeschlossen ∧ anzuwenden12 .p28a (kt 1997 10 1) (kt 1997 10 1) = .besteht ∧
    anzuwenden12 .p30g (kt 1997 9 30) (kt 2000 1 1) = .ausgeschlossen ∧ anzuwenden12 .p30g (kt 1997 10 1) (kt 1997 10 1) = .besteht ∧
    anzuwenden12 .p30h (kt 1997 9 30) (kt 2000 1 1) = .ausgeschlossen ∧ anzuwenden12 .p30h (kt 1997 10 1) (kt 1997 10 1) = .besteht ∧
    anzuwenden12 .p30i (kt 1997 9 30) (kt 2000 1 1) = .ausgeschlossen ∧ anzuwenden12 .p30i (kt 1997 10 1) (kt 1997 10 1) = .besteht ∧
    anzuwenden12 .p30j (kt 1997 9 30) (kt 2000 1 1) = .ausgeschlossen ∧ anzuwenden12 .p30j (kt 1997 10 1) (kt 1997 10 1) = .besteht := by
  decide

/-- **Zuordnung der Klammern (ausgewiesen: entfaltet die Tabelle `ziffer12`):** § 22 Art. VII Z 4, § 30a Z 7, § 28a Z 6, § 30g Z 10, § 30h Z 11, § 30i Z 12, § 30j Z 13; jede dieser Ziffern nennt Abs 3 bzw. Abs 11. -/
theorem ziffer12_zuordnung :
    ziffer12 .p22 = ⟨.vii, 4⟩ ∧ ziffer12 .p30a = ⟨.vii, 7⟩ ∧ ziffer12 .p28a = ⟨.vii, 6⟩ ∧ ziffer12 .p30g = ⟨.vii, 10⟩ ∧
    ziffer12 .p30h = ⟨.vii, 11⟩ ∧ ziffer12 .p30i = ⟨.vii, 12⟩ ∧ ziffer12 .p30j = ⟨.vii, 13⟩ ∧
    (∀ p, abs3_12 (ziffer12 p) = true ∨ abs11_12 (ziffer12 p) = true) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro p
  cases p <;> decide

/-- **Je Paragraph zählt eine Angabe:** Für §§ 22 und 30a ist der Beginn des Geschäftsjahres unerheblich, für die übrigen der Tag. -/
theorem anzuwenden12_unerheblich (b b' t t' : KalenderTag) :
    anzuwenden12 .p22 b t = anzuwenden12 .p22 b' t ∧ anzuwenden12 .p30a b t = anzuwenden12 .p30a b' t ∧
    anzuwenden12 .p28a b t = anzuwenden12 .p28a b t' ∧ anzuwenden12 .p30g b t = anzuwenden12 .p30g b t' ∧
    anzuwenden12 .p30h b t = anzuwenden12 .p30h b t' ∧ anzuwenden12 .p30i b t = anzuwenden12 .p30i b t' ∧
    anzuwenden12 .p30j b t = anzuwenden12 .p30j b t' := by
  simp [anzuwenden12, ziffer12, abs3_12]

/-- Hilfssatz: Liegt ein Tag nach einem Tag des Jahres `j`, ist sein Jahr mindestens `j`. -/
theorem jahr_le_von_lt12 (a d : Datum) (h : Datum.lt a d = true) : a.jahr ≤ d.jahr := by
  unfold Datum.lt at h
  simp at h
  omega

/-- Hilfssatz: Ein Tag eines späteren Jahres liegt nach dem Tag. -/
theorem lt_von_jahr12 (a d : Datum) (h : a.jahr < d.jahr) : Datum.lt a d = true := by
  unfold Datum.lt
  simp [h]

/-- **Abgleich mit `GmbHG.Schlussbestimmungen121` (§ 127 Abs 18 und Abs 8 Satz 3):** Jedes Geschäftsjahr, für das § 127 Abs 18 die Fassung BGBl. I Nr. 22/2015 anordnet (unter anderem § 30j Abs 5), wird auch nach Abs 11 von § 30j in der Fassung BGBl. I Nr. 114/1997 erfasst; jedes, für das § 127 Abs 8 Satz 3 die Fassung BGBl. I Nr. 70/2008 des § 30g Abs 4a anordnet, ebenso von § 30g. Die Stichtage folgen einander. -/
theorem geschaeftsjahr12_und_127 (b : KalenderTag) :
    (Schlussbestimmungen121.geschaeftsjahrRAEG127 b.val = .besteht → anzuwenden12 .p30j b b = .besteht) ∧
    (Schlussbestimmungen121.fassung30g127 b.val = .bgbl70_2008 → anzuwenden12 .p30g b b = .besteht) := by
  constructor
  · intro h
    have h' : Datum.lt ⟨2015, 12, 31⟩ b.val = true := by
      simp only [Schlussbestimmungen121.geschaeftsjahrRAEG127, Schlussbestimmungen121.nachDem127] at h
      cases hc : Datum.lt ⟨2015, 12, 31⟩ b.val <;> simp_all
    have := lt_von_jahr12 stichtagAbs11_12 b.val (by have := jahr_le_von_lt12 _ _ h'; simp [stichtagAbs11_12] at this ⊢; omega)
    simp [anzuwenden12, ziffer12, abs3_12, geschaeftsjahr12, abs11_12, this]
  · intro h
    have h' : Datum.lt ⟨2008, 12, 31⟩ b.val = true := by
      simp only [Schlussbestimmungen121.fassung30g127, Schlussbestimmungen121.nachDem127] at h
      cases hc : Datum.lt ⟨2008, 12, 31⟩ b.val <;> simp_all
    have := lt_von_jahr12 stichtagAbs11_12 b.val (by have := jahr_le_von_lt12 _ _ h'; simp [stichtagAbs11_12] at this ⊢; omega)
    simp [anzuwenden12, ziffer12, abs3_12, geschaeftsjahr12, abs11_12, this]

/-- **Abgleich mit `GmbHG.Schlussbestimmungen121` (§ 127 Abs 4):** Eine Wahl in den Aufsichtsrat am 1. März 2000 fällt unter § 30a in der Fassung BGBl. I Nr. 114/1997 (in Kraft seit 1. Juli 1998); die Fassung BGBl. I Nr. 59/2005 ist auf sie nicht anzuwenden (§ 127 Abs 4 Satz 2). Am 1. Jänner 2006 ist die Fassung von 1997 in Kraft, die von 2005 tritt an diesem Tag in Kraft; das Inkrafttreten nach Abs 3 liegt davor. -/
theorem p30a12_und_127 :
    anzuwenden12 .p30a (kt 2000 1 1) (kt 2000 3 1) = .besteht ∧
    Schlussbestimmungen121.p30aAnzuwenden127 ⟨2000, 3, 1⟩ = .ausgeschlossen ∧
    Datum.lt inKraftAbs3_12 (Schlussbestimmungen121.inKraftAb127 ⟨2026, 1, 1⟩ .abs4) = true ∧
    Schlussbestimmungen121.inKraft127 ⟨2026, 1, 1⟩ .abs4 ⟨2006, 1, 1⟩ = .besteht ∧
    anzuwenden12 .p30a (kt 2006 1 1) (kt 2006 1 1) = .besteht := by
  decide

/-- **Abgleich mit `GmbHG.Haftung25` (§ 28a):** Nach `Haftung25.berichtspflicht28a` besteht die Pflicht zum Jahresbericht an einen Aufsichtsrat, ohne Rücksicht auf das Geschäftsjahr; § 28a in der Fassung BGBl. I Nr. 114/1997 ist auf ein Geschäftsjahr, das am 1. Jänner 1997 beginnt, nach Abs 11 nicht anzuwenden, auf eines ab dem 1. Jänner 1998 schon. -/
theorem berichtspflicht28a_und_12 :
    Haftung25.berichtspflicht28a true .jahresbericht .offen = .besteht ∧
    anzuwenden12 .p28a (kt 1997 1 1) (kt 1997 1 1) = .ausgeschlossen ∧
    anzuwenden12 .p28a (kt 1998 1 1) (kt 1998 1 1) = .besteht := by
  decide

end AustrianLawLean.GmbHG.Uebergang1997
