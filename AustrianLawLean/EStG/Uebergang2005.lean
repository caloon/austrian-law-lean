import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmung aus BGBl. I Nr. 8/2005 (Art. 1 EStG 1988): Umsetzung der Richtlinie 2003/41/EG

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 1 (`NOR40062668`). Es ist Art. 1 des Bundesgesetzes BGBl. I Nr. 8/2005.

Der Artikel ist ein Umsetzungshinweis: Er nennt die Richtlinie, die das Änderungsgesetz in österreichisches Recht umsetzt (Einrichtungen der betrieblichen Altersversorgung), und enthält keine Rechtsfolge.

Zitate:
* **Art. 1 EStG 1988:**
  * Art 1: „Durch dieses Bundesgesetz wird die Richtlinie 2003/41/EG des Europäischen Parlaments und des Rates vom 3. Juni 2003 über die Tätigkeiten und die Beaufsichtigung von Einrichtungen der betrieblichen Altersversorgung (ABl. Nr. L 235 vom 23. September 2003, S 10) in Österreichisches Recht umgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt Rechtsprechung zu dieser Übergangsbestimmung nicht unter „EStG Art. 1“ (eine solche Abfrage ergäbe 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; eine Suche unter diesem
wurde nicht durchgeführt. VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine. Der Artikel enthält nur den Umsetzungshinweis.

## Befunde

* **Fundstellen (`richtlinieDatum`, `amtsblattDatum`, `fundstellen_genau`):** Die Richtlinie ist vom 3. Juni 2003, das Amtsblatt vom 23. September 2003, das Umsetzungsgesetz ist BGBl. I Nr. 8/2005; die Konstanten sind nur Daten ohne Rechenregel.

**Annahme:** Die Daten sind dem Text des Artikels entnommen; die Richtlinie selbst ist nicht abgefragt.

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 12 Mutanten, 12 gültig, 12 getötet, 0 überlebt (die Daten sind durch `fundstellen_genau` festgelegt).

## Nicht modelliert

* @nicht-modelliert 10004570/art1@NOR40062668/t1: Umsetzungshinweis (Nennung der Richtlinie 2003/41/EG) ohne Rechtsfolge, Frist, Betrag oder Voraussetzung; die inhaltliche Umsetzung der Richtlinie liegt in den Änderungen des Gesetzes, die in den Modulen zu den betroffenen Paragraphen stehen. Die Fundstellen sind unten nur als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 des Umsetzungsgesetzes (EStG 1988, Fundstellen) | `fundstellen_genau`

namespace AustrianLawLean.EStG.Uebergang2005

open AustrianLawLean.Grundlagen

/-- Tag der Richtlinie 2003/41/EG („vom 3. Juni 2003“). -/
def richtlinieDatum : Datum := ⟨2003, 6, 3⟩

/-- Tag des Amtsblatts („ABl. Nr. L 235 vom 23. September 2003“). -/
def amtsblattDatum : Datum := ⟨2003, 9, 23⟩

/-- Kundmachung des Umsetzungsgesetzes: BGBl. I Nr. 8/2005 (Nummer 8 des Jahres 2005). -/
def umsetzungsgesetzBgbl : Nat × Nat := (8, 2005)

/-- Die Fundstellen im Wortlaut des Artikels: Richtlinie vom 3. 6. 2003, Amtsblatt vom 23. 9. 2003, BGBl. I Nr. 8/2005. -/
theorem fundstellen_genau :
    richtlinieDatum = ⟨2003, 6, 3⟩ ∧ amtsblattDatum = ⟨2003, 9, 23⟩ ∧ umsetzungsgesetzBgbl = (8, 2005) := by decide

end AustrianLawLean.EStG.Uebergang2005
