import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen aus BGBl. Nr. 682/1991 (Art. 3 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AlVG (Gesetzesnummer `10008407`): Art. 3 (`NOR12161263`).

Zitate:
* **Art. 3 AlVG (BGBl. Nr. 682/1991):**
  * Art 3 Abs 1: „Durch die Änderung des Art. I Z 2 und 3 werden vor dem Inkrafttreten dieses Bundesgesetzes erfolgreich geltend gemachte Ansprüche nicht berührt.“
  * Art 3 Abs 2 Satz 1: „Der Bundesminister für Arbeit und Soziales kann durch Verordnung den Beitrag gemäß § 61 Abs. 1 und 2 dieses Bundesgesetzes mit Beginn des Beitragszeitraumes November 1991 rückwirkend festsetzen.“
  * Art 3 Abs 2 Satz 2: „Wenn der Dienstnehmer vor Kundmachung dieser Verordnung aus dem Dienstverhältnis ausgeschieden ist und sein Entgelt bereits ausgezahlt wurde, ist der Dienstgeber nicht verpflichtet, den Arbeitnehmeranteil des Arbeitslosenversicherungsbeitrages für den Zeitraum der nachträglichen Beitragserhöhung zu bezahlen.“
  * Art 3 Abs 3: „Die Bestimmungen des Abs. 2 treten mit Beginn der Beitragsperiode November 1991 in Kraft.“
  * Art 3 Abs 4: „Dieses Bundesgesetz tritt, soweit nicht anderes bestimmt ist, mit 1. Jänner 1992 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz und VwGH, Abfrage zur Norm „AlVG 1977“ mit dem Suchwort „BGBl. Nr. 682/1991“ im Volltext, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: so nicht auffindbar; die Übergangsbestimmung steht im RIS nicht unter einem eigenen Paragrafen des AlVG). Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfragen ohne Rechtssatz (nicht entschieden):
* **„erfolgreich geltend gemacht“ (Abs 1):** Was als erfolgreich gilt (Zuerkennung, Antrag mit Stattgabe), sagt der Text nicht; das Modell nimmt den Tag des erfolgreichen Geltendmachens als Eingabe.
* **Inkrafttreten „soweit nicht anderes bestimmt ist“ (Abs 4):** Die Regel nennt den 1. Jänner 1992; Abs 3 bestimmt für Abs 2 ein anderes Datum (Beginn der Beitragsperiode November 1991).

## Befunde

* **Rückwirkende Verordnung (`verordnung_beispiele`):** Die Verordnung kann den Beitrag ab November 1991 festsetzen; früher nicht.
* **Dienstgeber (`dienstgeber_beispiele`):** Ist der Dienstnehmer vor Kundmachung der Verordnung ausgeschieden und das Entgelt ausgezahlt, muss der Dienstgeber den Arbeitnehmeranteil der Erhöhung nicht zahlen.
* **Inkrafttreten (`inkraft_beispiele`):** Abs 2 ab Beitragsperiode November 1991, das Gesetz im Übrigen ab 1. Jänner 1992.

**Annahmen:** (1) Beitragszeiträume sind Kalendermonate; der Beginn des Beitragszeitraums November 1991 ist der 1. November 1991. (2) Beträge werden nicht gerechnet. (3) Die Regeln haben heute keine laufenden Anwendungsfälle.

## Mutationstest

`tools/mutiere.py`, 25 Mutanten, 25 gültig, 25 getötet, 0 überlebt. Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer.

## Nicht modelliert

Keine. Jede Stelle trägt eine Regel.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AlVG.Uebergang1991Nr682

open AustrianLawLean.Grundlagen (Datum)

/-- Der Beginn der Beitragsperiode November 1991. -/
def beitragsperiodeNovember1991 : Datum := ⟨1991, 11, 1⟩

/-- Der Tag, ab dem das Gesetz im Übrigen gilt: 1. Jänner 1992.
    @key art3@NOR12161263/abs4 -/
def inkraftImUebrigen : Datum := ⟨1992, 1, 1⟩

/-- Abs 3 AlVG: Abs 2 tritt mit Beginn der Beitragsperiode November 1991 in Kraft.
    @key art3@NOR12161263/abs3 -/
def abs2InKraft (tag : Datum) : Bool := Datum.le beitragsperiodeNovember1991 tag

/-- Abs 1 AlVG: Durch die Änderung des Art. I Z 2 und 3 werden vor dem Inkrafttreten des Bundesgesetzes erfolgreich geltend gemachte Ansprüche nicht berührt (`geltendGemachtAm`: Tag des erfolgreichen Geltendmachens).
    `true`: nicht berührt.
    @key art3@NOR12161263/abs1 -/
def anspruchNichtBeruehrt (geltendGemachtAm : Datum) : Bool := Datum.lt geltendGemachtAm inkraftImUebrigen

/-- Abs 2 Satz 1 AlVG: Der Bundesminister kann durch Verordnung den Beitrag nach § 61 Abs 1 und 2 mit Beginn des Beitragszeitraums November 1991 rückwirkend festsetzen: Ab diesem Tag darf die Festsetzung
    rückwirken.
    @key art3@NOR12161263/abs2/satz1 -/
def rueckwirkendFestsetzbar (beginnDerFestsetzung : Datum) : Bool := Datum.le beitragsperiodeNovember1991 beginnDerFestsetzung

/-- Abs 2 Satz 2 AlVG: Ist der Dienstnehmer vor Kundmachung der Verordnung aus dem Dienstverhältnis ausgeschieden und sein Entgelt bereits ausgezahlt worden, ist der Dienstgeber nicht verpflichtet, den
    Arbeitnehmeranteil für den Zeitraum der nachträglichen Beitragserhöhung zu bezahlen (`some false`); sonst sagt Satz 2 nichts (`none`).
    @key art3@NOR12161263/abs2/satz2 -/
def dienstgeberMussArbeitnehmeranteilZahlen (ausgeschiedenVorKundmachung entgeltAusgezahlt : Bool) : Option Bool :=
  if ausgeschiedenVorKundmachung && entgeltAusgezahlt then some false else none

/-- **Satz (Beispiele, beidseitig):** Verordnung ab 1. 10. 1991 nicht, ab 1. 11. 1991 ja. -/
theorem verordnung_beispiele :
    rueckwirkendFestsetzbar ⟨1991, 10, 1⟩ = false ∧ rueckwirkendFestsetzbar ⟨1991, 11, 1⟩ = true := by
  decide

/-- **Satz (Beispiele, alle Ausgänge):** Nur wenn beides zutrifft, besteht keine Pflicht; sonst keine Aussage. -/
theorem dienstgeber_beispiele :
    dienstgeberMussArbeitnehmeranteilZahlen true true = some false ∧ dienstgeberMussArbeitnehmeranteilZahlen true false = none ∧
    dienstgeberMussArbeitnehmeranteilZahlen false true = none ∧ dienstgeberMussArbeitnehmeranteilZahlen false false = none := by
  decide

/-- **Satz (Beispiele, beidseitig):** Abs 2 gilt am 31. 10. 1991 nicht, am 1. 11. 1991 ja; erfolgreich geltend gemachte Ansprüche vom 31. 12. 1991 sind unberührt, vom 1. 1. 1992 nicht. -/
theorem inkraft_beispiele :
    abs2InKraft ⟨1991, 10, 31⟩ = false ∧ abs2InKraft ⟨1991, 11, 1⟩ = true ∧
    anspruchNichtBeruehrt ⟨1991, 12, 31⟩ = true ∧ anspruchNichtBeruehrt ⟨1992, 1, 1⟩ = false := by
  decide

end AustrianLawLean.AlVG.Uebergang1991Nr682
