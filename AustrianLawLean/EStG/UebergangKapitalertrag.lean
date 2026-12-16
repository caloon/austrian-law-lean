import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.UebergangEinkuenfte

/-!
# Übergangsbestimmungen zur Kapitalertragsteuer (§ 123 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): § 123 (`NOR40124323`).

§ 123 regelt für die Kapitalertragsteuer den Beginn (Zeiträume nach dem 31. 12. 1988, Abs 1), abweichende Steuersätze für Erträge nach § 93 Abs 3
nach Kalendervierteljahren (1989 mit 2,5 bis 10 %, 1996 mit 23 und 24 %, Abs 2 und Abs 4), die Nichtanrechnung bei steuerfreien Einkünften nach
§ 112 Z 7 und 8 (Abs 3), die Fassungen des § 95 je Zeitraum (Abs 4), die Optionsfrist 1996 mit freiwilliger Leistung (Abs 5) und die Fassung der verwiesenen
Bestimmungen (Abs 6). Den Typ `Anordnung` liefert `UebergangEinkuenfte`. Die Kapitalertragsteuer selbst (§§ 93 bis 97) steht in `Kapitalertraege`.

Zitate:
* **§ 123 EStG 1988:**
  * § 123 Abs 1 Satz 1: „Die Kapitalertragsteuer ist von Kapitalerträgen im Sinne des § 93 Abs. 2 Z 3 einzubehalten, die auf Zeiträume nach dem 31. Dezember 1988 entfallen.“
  * § 123 Abs 1 Satz 2: „Dies gilt auch für Kapitalerträge im Sinne des § 93 Abs. 3, deren Fälligkeit nicht jedes Jahr eintritt.“
  * § 123 Abs 2 Satz 1: „Abweichend von § 95 beträgt der Steuersatz für Kapitalerträge gemäß § 93 Abs. 3, die bis 31. Dezember 1989 fällig werden, bei Fälligkeit im 1. Kalendervierteljahr 1989 .............................“
  * § 123 Abs 2 Satz 2: „2,5% 2. Kalendervierteljahr 1989 .............................“
  * § 123 Abs 2 Satz 3: „5% 3. Kalendervierteljahr 1989 .............................“
  * § 123 Abs 2 Satz 4: „7,5% 4. Kalendervierteljahr 1989 .............................“
  * § 123 Abs 2 Satz 5: „10%.“
  * § 123 Abs 3 Satz 1: „Die Kapitalertragsteuer ist insoweit nicht auf die Einkommensteuer anzurechnen, als sie auf steuerfreie Einkünfte gemäß § 112 Z 7 und 8 entfällt.“
  * § 123 Abs 3 Satz 2: „Eine Anrechnung ist aber insoweit vorzunehmen, als von den Kapitalerträgen auch ohne Anwendung dieser Steuerbefreiungen keine oder eine geringere Einkommensteuer zu erheben wäre.“
  * § 123 Abs 4 Satz 1: „Hinsichtlich von Kapitalerträgen gemäß § 93 Abs. 2 Z 3 und Abs. 3 gilt Abs. 1 in Verbindung mit § 95 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 400/1988 für Zeiträume bis 31. Dezember 1992 und Art. I Z 16 lit. b des Bundesgesetzes BGBl. Nr. 12/1993 in Verbindung mit § 95 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 12/1993 für Zeiträume bis 30. Juni 1996. Die Kapitalertragsteuer ist gemäß § 95 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 von Kapitalerträgen im Sinne des § 93 Abs. 2 Z 3 einzubehalten, die auf Zeiträume nach dem 30. Juni 1996 entfallen.“
  * § 123 Abs 4 Satz 2: „Dies gilt auch für Kapitalerträge im Sinne des § 93 Abs. 3, deren Fälligkeit nicht jedes Jahr eintritt.“
  * § 123 Abs 4 Satz 3: „Abweichend von § 95 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 beträgt der Steuersatz für Kapitalerträge gemäß § 93 Abs. 3, die bis 31. Dezember 1996 fällig werden, bei Fälligkeit im 3. Kalendervierteljahr 1996 ................................“
  * § 123 Abs 4 Satz 4: „23% 4. Kalendervierteljahr 1996 ................................“
  * § 123 Abs 4 Satz 5: „24%.“
  * § 123 Abs 5: „Die Optionsfrist im Sine (Anm.: richtig: Sinne) der Z 17 des Bundesgesetzes BGBl. Nr. 12/1993 besteht für Forderungswertpapiere, die dem Steuerpflichtigen bereits vor dem 1. Jänner 1996 zuzurechnen waren, bis zum 31. Dezember 1996. Für laufend fällige Kapitalerträge gilt ein Betrag in Höhe der Kapitalertragsteuer dann als freiwillig geleistet, wenn für Fälligkeiten bis zum 31. Dezember 1995 von den Kurswerten jeweils zum Ende der Kalenderjahre 1993, 1994 und 1995 ein Betrag von je 1,5% dieser Werte, bei Anteilscheinen an Kapitalanlagefonds ein Betrag von je 0,25% der rechnerischen Werte jeweils am Ende dieser Kalenderjahre der kuponauszahlenden Stelle entrichtet wird.“
  * § 123 Abs 6: „Soweit in den Abs. 1 bis 5 auf Bestimmungen dieses Bundesgesetzes verwiesen wird, sind diese Bestimmungen in der Fassung vor dem Budgetbegleitgesetz 2011, BGBl. I Nr. 111/2010, anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §123`, mit Text, erste 10 Treffer): 0 Treffer. 0 Treffer heißt nur, dass unter dieser Norm im RIS (Justiz)
nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft. VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Wie die Staffel der Steuersätze zu lesen ist (§ 123 Abs 2 und 4):** Der Text steht im RIS als Tabelle mit Punktlinien (Vierteljahr, dann der Satz). Die RIS-Seite zeigt die Prozentwerte in der zweiten Spalte hinter dem jeweiligen Vierteljahr; die Satz-Zerlegung
  des Textes verschiebt sie um eine Zeile. Das Modell liest die Tabelle zeilenweise: Wert und Vierteljahr stehen in derselben Zeile (1989: 2,5, 5, 7,5 und 10 %; 1996:
  23 und 24 %).
* **„mindestens“ oder „genau“ (§ 123 Abs 5 Satz 2):** „ein Betrag von je 1,5 %“ kann einen Mindestbetrag oder genau diesen Betrag meinen. Das Modell führt beide
  Lesarten (`freiwilligGeleistetMindestens`, `freiwilligGeleistetGenau`) und zeigt, wo sie auseinandergehen (`lesarten_freiwillig`).
* **Abs 1 und Abs 4 nennen den Zeitraum, nicht die Fälligkeit:** Maßgeblich ist, auf welche Zeiträume die Kapitalerträge „entfallen“. Das Modell nimmt dafür ein
  Datum des Zeitraums als Eingabe (`zeitraum`).

## Befunde

* **Beginn (`einbehaltAbs1`):** Der 31. Dezember 1988 gehört nicht, der 1. Jänner 1989 schon zu den Zeiträumen nach dem 31. Dezember 1988; für jährlich fällige Erträge nach
  § 93 Abs 3 sagt Abs 1 nichts.
* **Steuersätze (`satz1989`, `satz1996`):** Die Sätze steigen von Vierteljahr zu Vierteljahr (`saetze_steigen`); außerhalb der genannten Vierteljahre nennt § 123 keinen
  abweichenden Satz.
* **Fassungen des § 95 (`fassung95`):** 1992 und 1993, 1996 (30. Juni) und 1996 (1. Juli) sind die Grenzen (`fassung95_grenzen`); vor 1989 sagt § 123 nichts. Nach dem 30. Juni 1996 nennt Abs 4 nur Erträge nach § 93 Abs 2 Z 3 und nicht jährlich fällige nach § 93 Abs 3; für jährlich fällige nach Abs 3 schweigt der Text (`none`).
* **Freiwillige Leistung (`freiwilligGeleistetMindestens`, `freiwilligGeleistetGenau`):** Abs 5 Satz 2 sagt „gilt dann als“; die Bedingung ist hinreichend. Sind die Voraussetzungen nicht erfüllt, ist das Ergebnis `hierNichtGeregelt`, nicht die Verneinung.
* **Anrechnung (`nichtAnrechenbarCent`):** Nur der Teil der Kapitalertragsteuer auf steuerfreie Einkünfte bleibt unangerechnet, der durch eine bei Wegfall der Befreiung zu erhebende
  Einkommensteuer gedeckt wäre; ohne Einkommensteuer wird alles angerechnet (`anrechnung_grenzen`).
* **Option (`optionsfristBesteht`):** 31. Dezember 1996 ist noch in der Frist, der 1. Jänner 1997 nicht; Papiere, die erst ab dem 1. Jänner 1996 zuzurechnen waren, sind nicht erfasst.
* **Nicht-Leerheit:** `beispiel_anrechnung` und `beispiel_freiwillig` rechnen Fälle durch.

**Annahmen:** Beträge in ganzen Cent, Prozentsätze in Basispunkten (1 % = 100). Ob ein Ertrag „§ 93 Abs 2 Z 3“ oder „§ 93 Abs 3“ ist und ob er jährlich
fällig ist, sind Tatsachen (Pflichtfelder); die Kapitalertragsteuer selbst rechnet dieses Modul nicht.

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 145 Mutanten, 127 gültig, 126 getötet, 1 überlebt, 18 ungültig (Fehler in einer Definition).

* **Überlebender, `anrechenbarCent` (vertauschte Argumente von `nichtAnrechenbarCent`):** `nichtAnrechenbarCent` ist ein `min`, und `min` ist symmetrisch; der Mutant ist gleichwertig.
* **Sätze ohne brechenden Mutanten:** keine. **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nichts ist hier bewusst ausgelassen; § 123 Abs 6 ist als Fundstelle geführt (`budgetbegleitgesetz2011`), die älteren Fassungen der §§ 93 und 95, auf die er verweist, sind nicht nachgebaut.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 123 EStG 1988 (Kapitalertragsteuer, Übergangsregeln) | `satz1996_nur_abs3`, `freiwillig_satz_grenzen`, `freiwillig_je_jahr`

namespace AustrianLawLean.EStG.UebergangKapitalertrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.UebergangEinkuenfte

/-- Art des Kapitalertrags nach § 93 (Tatsache). -/
inductive Ertragsart where
  /-- Kapitalerträge im Sinne des § 93 Abs 2 Z 3. -/
  | abs2Z3
  /-- Kapitalerträge im Sinne des § 93 Abs 3, deren Fälligkeit nicht jedes Jahr eintritt. -/
  | abs3NichtJaehrlichFaellig
  /-- Kapitalerträge im Sinne des § 93 Abs 3, die jedes Jahr fällig werden. -/
  | abs3JaehrlichFaellig
  deriving DecidableEq, Repr

/-- Ist es ein Kapitalertrag nach § 93 Abs 3 (gleich, ob jährlich fällig)? -/
def istAbs3 : Ertragsart → Bool
  | .abs2Z3 => false
  | .abs3NichtJaehrlichFaellig => true
  | .abs3JaehrlichFaellig => true

/-- § 123 Abs 1 Sätze 1 und 2: Die Kapitalertragsteuer ist von Kapitalerträgen nach § 93 Abs 2 Z 3 einzubehalten, die auf Zeiträume nach dem
    31. Dezember 1988 entfallen; dies gilt auch für Erträge nach § 93 Abs 3, deren Fälligkeit nicht jedes Jahr eintritt. Für jährlich fällige Erträge nach Abs 3 und für
    Zeiträume bis zum 31. Dezember 1988 sagt Abs 1 nichts.
    @key p123/abs1/satz1
    @key p123/abs1/satz2 -/
def einbehaltAbs1 (art : Ertragsart) (zeitraum : Datum) : Anordnung :=
  match art with
  | .abs3JaehrlichFaellig => .hierNichtGeregelt
  | .abs2Z3 | .abs3NichtJaehrlichFaellig => if Datum.lt ⟨1988, 12, 31⟩ zeitraum then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle zu Abs 1: Der 31. 12. 1988 nicht, der 1. 1. 1989 ja; jährlich fällige Abs-3-Erträge nie. -/
theorem einbehalt_grenzen :
    einbehaltAbs1 .abs2Z3 ⟨1988, 12, 31⟩ = .hierNichtGeregelt ∧ einbehaltAbs1 .abs2Z3 ⟨1989, 1, 1⟩ = .angeordnet ∧
    einbehaltAbs1 .abs3NichtJaehrlichFaellig ⟨1989, 1, 1⟩ = .angeordnet ∧ einbehaltAbs1 .abs3JaehrlichFaellig ⟨1990, 1, 1⟩ = .hierNichtGeregelt := by decide

/-- Das Kalendervierteljahr (1 bis 4) eines Datums. -/
def kalendervierteljahr (d : Datum) : Nat := (d.monat + 2) / 3

/-- § 123 Abs 2: Abweichend von § 95 beträgt der Steuersatz für Kapitalerträge nach § 93 Abs 3, die bis 31. Dezember 1989 fällig werden, bei Fälligkeit im 1., 2., 3.
    und 4. Kalendervierteljahr 1989 2,5, 5, 7,5 und 10 % (in Basispunkten 250, 500, 750, 1000). `none`: Abs 2 nennt keinen abweichenden Satz (nicht § 93 Abs 3 oder nicht 1989).
    @key p123/abs2/satz1
    @key p123/abs2/satz2
    @key p123/abs2/satz3
    @key p123/abs2/satz4
    @key p123/abs2/satz5 -/
def satz1989 (art : Ertragsart) (faelligkeit : Datum) : Option Nat :=
  if istAbs3 art && faelligkeit.jahr == 1989 then
    match kalendervierteljahr faelligkeit with
    | 1 => some 250
    | 2 => some 500
    | 3 => some 750
    | 4 => some 1000
    | _ => none
  else none

/-- § 123 Abs 4 Sätze 3 bis 5: Abweichend von § 95 in der Fassung BGBl. Nr. 201/1996 beträgt der Steuersatz für Kapitalerträge nach § 93 Abs 3, die bis 31. Dezember 1996
    fällig werden, bei Fälligkeit im 3. Kalendervierteljahr 1996 23 % und im 4. Kalendervierteljahr 1996 24 % (2300 und 2400 Basispunkte). Für andere Fälligkeiten nennt Abs 4
    keinen abweichenden Satz (`none`).
    @key p123/abs4/satz3
    @key p123/abs4/satz4
    @key p123/abs4/satz5 -/
def satz1996 (art : Ertragsart) (faelligkeit : Datum) : Option Nat :=
  if istAbs3 art && faelligkeit.jahr == 1996 then
    match kalendervierteljahr faelligkeit with
    | 3 => some 2300
    | 4 => some 2400
    | _ => none
  else none

/-- Grenzfälle der Staffeln: Quartalsgrenzen 31. 3./1. 4., 30. 9./1. 10. und Jahresgrenzen; ein Ertrag nach Abs 2 Z 3 hat keinen abweichenden Satz. -/
theorem saetze_grenzen :
    satz1989 .abs3JaehrlichFaellig ⟨1989, 3, 31⟩ = some 250 ∧ satz1989 .abs3JaehrlichFaellig ⟨1989, 4, 1⟩ = some 500 ∧
    satz1989 .abs3NichtJaehrlichFaellig ⟨1989, 9, 30⟩ = some 750 ∧ satz1989 .abs3NichtJaehrlichFaellig ⟨1989, 10, 1⟩ = some 1000 ∧
    satz1989 .abs3JaehrlichFaellig ⟨1990, 1, 1⟩ = none ∧ satz1989 .abs3JaehrlichFaellig ⟨1988, 12, 31⟩ = none ∧ satz1989 .abs2Z3 ⟨1989, 5, 5⟩ = none ∧
    satz1996 .abs3JaehrlichFaellig ⟨1996, 6, 30⟩ = none ∧ satz1996 .abs3JaehrlichFaellig ⟨1996, 7, 1⟩ = some 2300 ∧
    satz1996 .abs3JaehrlichFaellig ⟨1996, 9, 30⟩ = some 2300 ∧ satz1996 .abs3JaehrlichFaellig ⟨1996, 10, 1⟩ = some 2400 ∧
    satz1996 .abs3JaehrlichFaellig ⟨1997, 1, 1⟩ = none := by decide

/-- Befund: Für Erträge nach § 93 Abs 2 Z 3 und für andere Jahre nennt Abs 4 keinen abweichenden Satz. -/
theorem satz1996_nur_abs3 :
    satz1996 .abs2Z3 ⟨1996, 8, 1⟩ = none ∧ satz1996 .abs3JaehrlichFaellig ⟨1997, 8, 1⟩ = none ∧ satz1996 .abs3NichtJaehrlichFaellig ⟨1996, 12, 31⟩ = some 2400 ∧
    satz1996 .abs3NichtJaehrlichFaellig ⟨1995, 8, 1⟩ = none ∧ satz1989 .abs3NichtJaehrlichFaellig ⟨1989, 12, 31⟩ = some 1000 := by decide

/-- Befund: Die Sätze steigen von Vierteljahr zu Vierteljahr (1989 und 1996). -/
theorem saetze_steigen :
    (satz1989 .abs3JaehrlichFaellig ⟨1989, 2, 1⟩ |>.getD 0) < (satz1989 .abs3JaehrlichFaellig ⟨1989, 5, 1⟩ |>.getD 0) ∧
    (satz1989 .abs3JaehrlichFaellig ⟨1989, 5, 1⟩ |>.getD 0) < (satz1989 .abs3JaehrlichFaellig ⟨1989, 8, 1⟩ |>.getD 0) ∧
    (satz1989 .abs3JaehrlichFaellig ⟨1989, 8, 1⟩ |>.getD 0) < (satz1989 .abs3JaehrlichFaellig ⟨1989, 11, 1⟩ |>.getD 0) ∧
    (satz1996 .abs3JaehrlichFaellig ⟨1996, 8, 1⟩ |>.getD 0) < (satz1996 .abs3JaehrlichFaellig ⟨1996, 11, 1⟩ |>.getD 0) := by decide

/-- Die Fassung des § 95 Abs 1, die nach § 123 Abs 4 Satz 1 für einen Zeitraum gilt. -/
inductive Fassung95 where
  /-- Fassung des Bundesgesetzes BGBl. Nr. 400/1988 (für Zeiträume bis 31. Dezember 1992). -/
  | bgbl400_1988
  /-- Fassung des Bundesgesetzes BGBl. Nr. 12/1993 (für Zeiträume bis 30. Juni 1996). -/
  | bgbl12_1993
  /-- Fassung des Bundesgesetzes BGBl. Nr. 201/1996 (für Zeiträume nach dem 30. Juni 1996). -/
  | bgbl201_1996
  deriving DecidableEq, Repr

/-- § 123 Abs 4 Satz 1: Für Kapitalerträge gemäß § 93 Abs 2 Z 3 und Abs 3 gilt Abs 1 in Verbindung mit § 95 Abs 1 in der Fassung 400/1988 für Zeiträume bis 31. Dezember 1992
    und Art I Z 16 lit b BGBl. Nr. 12/1993 mit § 95 Abs 1 in der Fassung 12/1993 für Zeiträume bis 30. Juni 1996; die Kapitalertragsteuer ist nach § 95 in der Fassung 201/1996
    für Zeiträume nach dem 30. Juni 1996 von Erträgen nach § 93 Abs 2 Z 3 einzubehalten (Satz 1 zweiter Halbsatz), nach Satz 2 auch von nicht jährlich fälligen Erträgen nach § 93 Abs 3.
    Für jährlich fällige Erträge nach § 93 Abs 3 nennt der Text für Zeiträume nach dem 30. Juni 1996 keine Fassung (`none`), ebenso für Zeiträume bis 31. Dezember 1988; Abs 1 beginnt mit 1989.
    @key p123/abs4/satz1
    @key p123/abs4/satz2 -/
def fassung95 (art : Ertragsart) (zeitraum : Datum) : Option Fassung95 :=
  if Datum.le zeitraum ⟨1988, 12, 31⟩ then none
  else if Datum.le zeitraum ⟨1992, 12, 31⟩ then some .bgbl400_1988
  else if Datum.le zeitraum ⟨1996, 6, 30⟩ then some .bgbl12_1993
  else match art with
    | .abs3JaehrlichFaellig => none
    | .abs2Z3 | .abs3NichtJaehrlichFaellig => some .bgbl201_1996

/-- Grenzfälle der Fassungen beidseitig. -/
theorem fassung95_grenzen :
    fassung95 .abs2Z3 ⟨1988, 12, 31⟩ = none ∧ fassung95 .abs2Z3 ⟨1989, 1, 1⟩ = some .bgbl400_1988 ∧ fassung95 .abs2Z3 ⟨1992, 12, 31⟩ = some .bgbl400_1988 ∧
    fassung95 .abs2Z3 ⟨1993, 1, 1⟩ = some .bgbl12_1993 ∧ fassung95 .abs2Z3 ⟨1996, 6, 30⟩ = some .bgbl12_1993 ∧ fassung95 .abs2Z3 ⟨1996, 7, 1⟩ = some .bgbl201_1996 ∧
    fassung95 .abs3NichtJaehrlichFaellig ⟨1996, 7, 1⟩ = some .bgbl201_1996 ∧ fassung95 .abs3NichtJaehrlichFaellig ⟨1996, 6, 30⟩ = some .bgbl12_1993 ∧
    fassung95 .abs3JaehrlichFaellig ⟨1996, 7, 1⟩ = none ∧ fassung95 .abs3JaehrlichFaellig ⟨1996, 6, 30⟩ = some .bgbl12_1993 ∧
    fassung95 .abs3JaehrlichFaellig ⟨1992, 12, 31⟩ = some .bgbl400_1988 ∧ fassung95 .abs3JaehrlichFaellig ⟨1988, 12, 31⟩ = none := by decide

/-- § 123 Abs 3: Die Kapitalertragsteuer ist insoweit nicht auf die Einkommensteuer anzurechnen, als sie auf steuerfreie Einkünfte gemäß § 112 Z 7 und 8 entfällt (Satz 1);
    eine Anrechnung ist aber insoweit vorzunehmen, als von den Kapitalerträgen auch ohne Anwendung dieser Steuerbefreiungen keine oder eine geringere Einkommensteuer zu
    erheben wäre (Satz 2). Der nicht anzurechnende Teil ist der auf die befreiten Einkünfte entfallende Teil der Kapitalertragsteuer, soweit ihn die ohne Befreiung zu erhebende
    Einkommensteuer deckt (das Kleinere von beiden).
    @key p123/abs3/satz1
    @key p123/abs3/satz2 -/
def nichtAnrechenbarCent (kestAufBefreiteEinkuenfteCent estOhneBefreiungCent : Nat) : Nat := min kestAufBefreiteEinkuenfteCent estOhneBefreiungCent

/-- Der anrechenbare Teil der gesamten Kapitalertragsteuer. -/
def anrechenbarCent (kestGesamtCent kestAufBefreiteEinkuenfteCent estOhneBefreiungCent : Nat) : Nat :=
  kestGesamtCent - nichtAnrechenbarCent kestAufBefreiteEinkuenfteCent estOhneBefreiungCent

/-- Grenzfälle der Anrechnung: Wäre ohne Befreiung keine Einkommensteuer zu erheben, wird alles angerechnet; deckt die Einkommensteuer die ganze Kapitalertragsteuer auf die befreiten
    Einkünfte, wird dieser Teil nicht angerechnet; eine geringere Einkommensteuer verringert den nicht angerechneten Teil. -/
theorem anrechnung_grenzen (k b : Nat) (h : b ≤ k) :
    anrechenbarCent k b 0 = k ∧ anrechenbarCent k b b = k - b ∧ anrechenbarCent k b (b + 1) = k - b ∧ nichtAnrechenbarCent b (b - 1) = b - 1 := by
  simp only [anrechenbarCent, nichtAnrechenbarCent]
  omega

/-- Nicht-Leerheit: 1 000 Cent Kapitalertragsteuer, davon 400 auf befreite Einkünfte, ohne Befreiung wären 150 Cent Einkommensteuer zu erheben: nicht angerechnet werden 150,
    angerechnet 850. -/
theorem beispiel_anrechnung : nichtAnrechenbarCent 400 150 = 150 ∧ anrechenbarCent 1000 400 150 = 850 := by decide

/-- Letzter Tag der Optionsfrist nach Z 17 BGBl. Nr. 12/1993: 31. Dezember 1996 (§ 123 Abs 5 Satz 1). -/
def optionsfristEnde : Datum := ⟨1996, 12, 31⟩

/-- § 123 Abs 5 Satz 1: Die Optionsfrist besteht für Forderungswertpapiere, die dem Steuerpflichtigen bereits vor dem 1. Jänner 1996 zuzurechnen waren, bis zum 31. Dezember 1996.
    Für später zuzurechnende Papiere und Tage nach der Frist sagt Abs 5 nichts.
    @key p123/abs5 -/
def optionsfristBesteht (zurechnungSeit tag : Datum) : Anordnung :=
  if Datum.lt zurechnungSeit ⟨1996, 1, 1⟩ && Datum.le tag optionsfristEnde then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle der Option: Zurechnung am 31. 12. 1995 genügt, am 1. 1. 1996 nicht; der 31. 12. 1996 ist der letzte Tag. -/
theorem option_grenzen :
    optionsfristBesteht ⟨1995, 12, 31⟩ ⟨1996, 12, 31⟩ = .angeordnet ∧ optionsfristBesteht ⟨1996, 1, 1⟩ ⟨1996, 6, 1⟩ = .hierNichtGeregelt ∧
    optionsfristBesteht ⟨1995, 12, 31⟩ ⟨1997, 1, 1⟩ = .hierNichtGeregelt := by decide

/-- Art des Papiers für die freiwillige Leistung nach Abs 5 Satz 2. -/
inductive Wertpapier where
  /-- Laufend fällige Kapitalerträge aus Forderungswertpapieren: 1,5 % der Kurswerte. -/
  | forderungswertpapier
  /-- Anteilscheine an Kapitalanlagefonds: 0,25 % der rechnerischen Werte. -/
  | fondsanteil
  deriving DecidableEq, Repr

/-- Satz in Basispunkten nach § 123 Abs 5 Satz 2: 1,5 % (150) bei Forderungswertpapieren, 0,25 % (25) bei Anteilscheinen an Kapitalanlagefonds. -/
def freiwilligSatzBp : Wertpapier → Nat
  | .forderungswertpapier => 150
  | .fondsanteil => 25

/-- Ein Jahr der freiwilligen Leistung: Kurswert (oder rechnerischer Wert) am Jahresende und der entrichtete Betrag, beide in Cent. -/
structure Jahresleistung where
  /-- Kurswert bzw. rechnerischer Wert zum Ende des Kalenderjahres. -/
  wertCent : Nat
  /-- Der der kuponauszahlenden Stelle entrichtete Betrag. -/
  entrichtetCent : Nat
  deriving DecidableEq, Repr

/-- Lesart „mindestens“: Der entrichtete Betrag erreicht den Satz vom Wert (Kreuzmultiplikation, ohne Rundung). -/
def jahrMindestens (p : Wertpapier) (j : Jahresleistung) : Bool := j.wertCent * freiwilligSatzBp p ≤ j.entrichtetCent * 10000

/-- Lesart „genau“: Der entrichtete Betrag ist genau der Satz vom Wert. -/
def jahrGenau (p : Wertpapier) (j : Jahresleistung) : Bool := j.wertCent * freiwilligSatzBp p == j.entrichtetCent * 10000

/-- § 123 Abs 5 Satz 2 (Lesart „mindestens“): Für laufend fällige Kapitalerträge gilt ein Betrag in Höhe der Kapitalertragsteuer als freiwillig geleistet, wenn für Fälligkeiten bis zum
    31. Dezember 1995 von den Kurswerten jeweils zum Ende der Kalenderjahre 1993, 1994 und 1995 ein Betrag von je 1,5 % (bei Anteilscheinen an Kapitalanlagefonds 0,25 %) entrichtet
    wird. Das ist eine hinreichende Bedingung („dann als“): Ist sie nicht erfüllt, sagt Satz 2 nichts (`hierNichtGeregelt`), er schließt die Leistung nicht aus.
    @key p123/abs5 -/
def freiwilligGeleistetMindestens (p : Wertpapier) (faelligkeit : Datum) (j93 j94 j95 : Jahresleistung) : Anordnung :=
  if Datum.le faelligkeit ⟨1995, 12, 31⟩ && jahrMindestens p j93 && jahrMindestens p j94 && jahrMindestens p j95 then .angeordnet else .hierNichtGeregelt

/-- Lesart „genau“ zu Abs 5 Satz 2; auch hier nur hinreichende Bedingung (`hierNichtGeregelt` statt Verneinung). -/
def freiwilligGeleistetGenau (p : Wertpapier) (faelligkeit : Datum) (j93 j94 j95 : Jahresleistung) : Anordnung :=
  if Datum.le faelligkeit ⟨1995, 12, 31⟩ && jahrGenau p j93 && jahrGenau p j94 && jahrGenau p j95 then .angeordnet else .hierNichtGeregelt

/-- Die Lesarten gehen auseinander: Wer mehr als 1,5 % entrichtet, erfüllt „mindestens“, nicht „genau“; wer genau 1,5 % entrichtet, beides; wer weniger entrichtet, keines. -/
theorem lesarten_freiwillig :
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 6, 1⟩ ⟨100000, 1600⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 6, 1⟩ ⟨100000, 1600⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 6, 1⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 6, 1⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 6, 1⟩ ⟨100000, 1499⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt := by decide

/-- Der Satz je Papierart und die genauen Grenzen: 1,5 % bzw. 0,25 % bei Kurswert 100 000 Euro (10 000 000 Cent): 150 000 Cent genügen, 149 999 nicht; 25 000 Cent bei Fondsanteilen, 24 999 nicht;
    „genau“ nur bei exaktem Betrag. -/
theorem freiwillig_satz_grenzen :
    jahrMindestens .forderungswertpapier ⟨10000000, 150000⟩ = true ∧ jahrMindestens .forderungswertpapier ⟨10000000, 149999⟩ = false ∧
    jahrMindestens .fondsanteil ⟨10000000, 25000⟩ = true ∧ jahrMindestens .fondsanteil ⟨10000000, 24999⟩ = false ∧
    jahrGenau .forderungswertpapier ⟨10000000, 150000⟩ = true ∧ jahrGenau .forderungswertpapier ⟨10000000, 150001⟩ = false ∧
    jahrGenau .fondsanteil ⟨10000000, 25000⟩ = true ∧ jahrGenau .fondsanteil ⟨10000000, 24999⟩ = false ∧
    freiwilligSatzBp .forderungswertpapier = 150 ∧ freiwilligSatzBp .fondsanteil = 25 := by decide

/-- Jedes der drei Jahre zählt für sich und in beiden Lesarten: In „mindestens“ genügt in jedem Jahr ein höherer Betrag, in „genau“ nicht; fehlt in einem Jahr etwas, gilt keine Lesart; die Fälligkeit am 31. 12. 1995 ist
    noch erfasst, am 1. 1. 1996 nicht. -/
theorem freiwillig_je_jahr :
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1600⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1600⟩ = .angeordnet ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1600⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1600⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1600⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1499⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1499⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1995, 12, 30⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetMindestens .forderungswertpapier ⟨1996, 1, 1⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1995, 12, 30⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .angeordnet ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1996, 1, 1⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt ∧
    freiwilligGeleistetGenau .forderungswertpapier ⟨1996, 12, 31⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ ⟨100000, 1500⟩ = .hierNichtGeregelt := by decide

/-- Nicht-Leerheit und Grenzen zu Abs 5 Satz 2: bei Fondsanteilen genügen 0,25 %; Fälligkeit am 1. 1. 1996 ist nicht mehr erfasst. -/
theorem beispiel_freiwillig :
    freiwilligGeleistetMindestens .fondsanteil ⟨1995, 12, 31⟩ ⟨100000, 250⟩ ⟨100000, 250⟩ ⟨100000, 250⟩ = .angeordnet ∧
    freiwilligGeleistetMindestens .fondsanteil ⟨1996, 1, 1⟩ ⟨100000, 250⟩ ⟨100000, 250⟩ ⟨100000, 250⟩ = .hierNichtGeregelt := by decide

/-- § 123 Abs 6: Soweit in den Abs 1 bis 5 auf Bestimmungen des EStG verwiesen wird, sind sie in der Fassung vor dem Budgetbegleitgesetz 2011 anzuwenden. Die Fundstelle dieses
    Gesetzes: BGBl. I Nr. 111/2010 (Nummer 111 des Jahres 2010); die älteren Fassungen selbst sind nicht modelliert.
    @key p123/abs6 -/
def budgetbegleitgesetz2011 : Nat × Nat := (111, 2010)

/-- Befund zu Abs 6: Die Fundstelle ist BGBl. I Nr. 111/2010, ein Gesetz des Jahres 2010 mit Wirkung für 2011. -/
theorem budgetbegleitgesetz_fundstelle : budgetbegleitgesetz2011 = (111, 2010) ∧ budgetbegleitgesetz2011.2 < 2011 := by decide

end AustrianLawLean.EStG.UebergangKapitalertrag
