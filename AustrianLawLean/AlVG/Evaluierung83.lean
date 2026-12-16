import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Inkrafttreten79

/-!
# Evaluierungspflichten und dynamische Verweisung (§§ 83 und 84 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 7 § 83 (`NOR40163672`), Art. 7 § 84 (`NOR40174014`).

Zitate:
* **Art. 7 § 83 AlVG:**
  * Art 7 § 83 Abs 1: „Der Bundesminister für Wirtschaft und Arbeit hat dafür zu sorgen, dass die Auswirkungen der Änderung des § 22 Abs. 1 durch das Bundesgesetz BGBl. I Nr. 142/2004 bis zum Ende des Jahres 2007 evaluiert werden.“
  * Art 7 § 83 Abs 2: „Der Bundesminister für Wirtschaft und Arbeit hat dafür zu sorgen, dass die Auswirkungen der unbefristeten Rahmenfristerstreckung gemäß § 15 Abs. 5 zwei Jahre nach Inkrafttreten dieser Bestimmung in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 evaluiert werden.“
  * Art 7 § 83 Abs 3: „Der Bundesminister für Wirtschaft und Arbeit hat dafür zu sorgen, dass die Auswirkungen der Neuregelung des § 12 Abs. 4 durch das Bundesgesetz BGBl. I Nr. 104/2007 ein Jahr nach dem Inkrafttreten evaluiert werden.“
  * Art 7 § 83 Abs 4: „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz hat dafür zu sorgen, dass die Auswirkungen des mit 1. Jänner 2013 eingeführten Zusatzbetrages gemäß § 20 Abs. 6 nach zwei Jahren evaluiert werden.“
  * Art 7 § 83 Abs 5 Satz 1: „Das Arbeitsmarktservice Österreich hat die Auswirkungen und die Entwicklung der Inanspruchnahme des Umschulungsgeldes (§ 39b) zu evaluieren und dem Bundesminister für Arbeit, Soziales und Konsumentenschutz bis zum 30. September eines jeden Kalenderjahres über die Ergebnisse zu berichten.“
  * Art 7 § 83 Abs 5 Satz 2: „Der Bericht ist erstmals im Kalenderjahr 2015 zu übermitteln.“
  * Art 7 § 83 Abs 6: „Das Arbeitsmarktservice Österreich hat die Auswirkungen und die Entwicklung der Inanspruchnahme des mit 1. Juli 2013 eingeführten Bildungsteilzeitgeldes gemäß § 26a im Jahr 2014 zu evaluieren und dem Bundesminister für Arbeit, Soziales und Konsumentenschutz über die Ergebnisse zu berichten.“
* **Art. 7 § 84 AlVG:**
  * Art 7 § 84: „Soweit in diesem Gesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §83“ und „AlVG §84“, mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: je 0 Treffer. VwGH, Abfrage „AlVG 1977 §83“ und „AlVG 1977 §84“: je 0 Treffer. Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfragen ohne Rechtssatz (nicht entschieden):
* **„zwei Jahre nach Inkrafttreten“ (§ 83 Abs 2) und „ein Jahr nach dem Inkrafttreten“ (Abs 3):** Ob die Evaluierung mit Ablauf des Jahrestags (erster Tag danach) oder bis zum letzten Tag des Zeitraums erfolgt sein muss, sagt der Text nicht. Das Modell nimmt als Frist den Jahrestag des Inkrafttretens (`jahrestag`); `rechtzeitig` lässt Beurteilung bis zu diesem Tag zu. Eine Frist, die den Tag davor endet, verkürzt die Pflicht um einen Tag.
* **„nach zwei Jahren“ (§ 83 Abs 4):** Abs 4 sagt „nach zwei Jahren“, nicht wie Abs 2 mit einer Frist ab dem Inkrafttreten: Es kann gemeint sein, dass die Evaluierung nach Ablauf von zwei Jahren ab dem 1. Jänner 2013 erfolgt (frühestens am Jahrestag, dem 1. Jänner 2015, wie das Modell es rechnet), oder dass sie binnen zwei Jahren zu erfolgen hat (spätestens bis zum Jahrestag). Das Modell rechnet nur den Jahrestag und entscheidet nicht, ob er Frühest- oder Spätestzeitpunkt ist (nicht entschieden).
* **Inkrafttreten der Bestimmung (Abs 2 und 3):** Welches Inkrafttreten der Bestimmung „in der Fassung“ gemeint ist, ergibt sich aus § 79; das Modell greift auf die Tabelle in `AustrianLawLean.AlVG.Inkrafttreten79` zurück (Abs 94 Satz 1 für § 15 Abs 5, Abs 91 Satz 1 für § 12).
* **Rechtsfolge der Verletzung:** § 83 nennt keine Rechtsfolge, wenn die Evaluierung ausbleibt; das Modell trifft dazu keine Aussage.
* **Bericht „bis zum 30. September“ (Abs 5):** Eine interne Berichtspflicht des Arbeitsmarktservice gegenüber der Bundesministerin oder dem Bundesminister, keine Verfahrensfrist; eine Verschiebung nach § 33 Abs 2 AVG sagt der Text nicht, das Modell wendet sie nicht an (keine Frist gegenüber Parteien).

## Befunde

* **Fristen (`frist_beispiele`):** Abs 1 bis Ende 2007; Abs 2 zwei Jahre nach 1. Jänner 2009; Abs 3 ein Jahr nach 1. Jänner 2008; Abs 4 zwei Jahre nach 1. Jänner 2013, jeweils beidseitig.
* **Bericht (`bericht_beispiele`):** Jeweils bis 30. September ab dem Kalenderjahr 2015.
* **Bildungsteilzeitgeld (`bildungsteilzeit_beispiele`):** Evaluierung im Jahr 2014.
* **Verweisung (`fassung_beispiele`):** Maßgeblich ist die Fassung, die am Stichtag gilt.

**Annahmen:** (1) Der Tag der tatsächlichen Evaluierung oder Berichterstattung ist Eingabe. (2) Mit „Ende des Jahres 2007“ ist der 31. Dezember 2007 gemeint.

## Mutationstest

`tools/mutiere.py`, 40 Mutanten, 34 gültig, 31 getötet, 3 überlebt, 6 ungültig. Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer. Für `jahrestag` (ohne gültigen Mutanten) ein Handmutant (getötet): `plusJahre inkraft (jahre + 1)` bricht `frist_beispiele`. Die 3 Überlebenden sind äquivalent: `fristAbs1` mit Tag 32 oder Monat 13 (kein gültiges Datum dazwischen) und `fristAbs4` mit Monat 0 (die Monatsrechnung in `plusMonate` behandelt Monat 0 wie Monat 1; das Ergebnis ist für den Fall unverändert).

## Nicht modelliert

* Wer evaluiert (die zuständige Bundesministerin oder der zuständige Bundesminister, das Arbeitsmarktservice Österreich) und wie evaluiert wird: nicht Gegenstand einer prüfbaren Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83, 84 AlVG (Evaluierungsfristen, Verweisung auf die geltende Fassung) | `frist_beispiele`, `bericht_beispiele`, `bildungsteilzeit_beispiele`, `fassung_beispiele`

namespace AustrianLawLean.AlVG.Evaluierung83

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AlVG.Inkrafttreten79 (d termin)

/-- Der Jahrestag eines Inkrafttretens: `jahre` Jahre danach (derselbe Tag und Monat). -/
def jahrestag (inkraft : Datum) (jahre : Nat) : Datum := Datum.plusJahre inkraft jahre

/-- Ist die Evaluierung bis zum Fristtag erfolgt (spätestens am Fristtag)? -/
def rechtzeitig (frist evaluiertAm : Datum) : Bool := Datum.le evaluiertAm frist

/-- § 83 Abs 1 AlVG: Die Auswirkungen der Änderung des § 22 Abs 1 sind bis zum Ende des Jahres 2007 zu evaluieren: der Fristtag ist der 31. Dezember 2007.
    @key art7p83/abs1 -/
def fristAbs1 : Datum := d 2007 12 31

/-- § 83 Abs 2 AlVG: Die Auswirkungen der unbefristeten Rahmenfristerstreckung nach § 15 Abs 5 sind zwei Jahre nach Inkrafttreten dieser Bestimmung (§ 79 Abs 94: 1. Jänner 2009) zu evaluieren.
    `none`, wenn die Tabelle kein Inkrafttretensdatum führt.
    @key art7p83/abs2 -/
def fristAbs2 : Option Datum := ((termin "abs94/satz1").bind (·.inkraft)).map (fun e => jahrestag e 2)

/-- § 83 Abs 3 AlVG: Die Auswirkungen der Neuregelung des § 12 Abs 4 sind ein Jahr nach dem Inkrafttreten (§ 79 Abs 91: 1. Jänner 2008) zu evaluieren.
    @key art7p83/abs3 -/
def fristAbs3 : Option Datum := ((termin "abs91/satz1").bind (·.inkraft)).map (fun e => jahrestag e 1)

/-- § 83 Abs 4 AlVG: Die Auswirkungen des mit 1. Jänner 2013 eingeführten Zusatzbetrages nach § 20 Abs 6 sind nach zwei Jahren zu evaluieren.
    @key art7p83/abs4 -/
def fristAbs4 : Datum := jahrestag (d 2013 1 1) 2

/-- **Satz (Fristen, beidseitig):** Abs 1: 31. 12. 2007 rechtzeitig, 1. 1. 2008 nicht. Abs 2: 1. 1. 2011 (aus 1. 1. 2009). Abs 3: 1. 1. 2009 (aus 1. 1. 2008). Abs 4: 1. 1. 2015. -/
theorem frist_beispiele :
    rechtzeitig fristAbs1 (d 2007 12 31) = true ∧ rechtzeitig fristAbs1 (d 2008 1 1) = false ∧
    fristAbs2 = some (d 2011 1 1) ∧ fristAbs3 = some (d 2009 1 1) ∧ fristAbs4 = d 2015 1 1 ∧
    rechtzeitig (d 2015 1 1) (d 2015 1 1) = true ∧ rechtzeitig (d 2015 1 1) (d 2015 1 2) = false := by
  decide +kernel

/-- § 83 Abs 5 AlVG: Das Arbeitsmarktservice berichtet über das Umschulungsgeld bis zum 30. September eines jeden Kalenderjahres, erstmals im Kalenderjahr 2015: der Fristtag des Berichts
    für das Jahr; `none` vor 2015.
    @key art7p83/abs5/satz1
    @key art7p83/abs5/satz2 -/
def berichtsFrist (jahr : Nat) : Option Datum := if 2015 ≤ jahr then some (d jahr 9 30) else none

/-- **Satz (Beispiele, beidseitig):** 2014 keine Pflicht, 2015 bis 30. 9. 2015; Bericht am 30. 9. rechtzeitig, am 1. 10. nicht. -/
theorem bericht_beispiele :
    berichtsFrist 2014 = none ∧ berichtsFrist 2015 = some (d 2015 9 30) ∧ berichtsFrist 2026 = some (d 2026 9 30) ∧
    (berichtsFrist 2026).map (fun f => rechtzeitig f (d 2026 9 30)) = some true ∧ (berichtsFrist 2026).map (fun f => rechtzeitig f (d 2026 10 1)) = some false := by
  decide +kernel

/-- § 83 Abs 6 AlVG: Die Auswirkungen des Bildungsteilzeitgeldes sind im Jahr 2014 zu evaluieren: der Tag liegt im Kalenderjahr 2014.
    @key art7p83/abs6 -/
def imJahr2014 (evaluiertAm : Datum) : Bool := evaluiertAm.jahr == 2014

/-- **Satz (Beispiele, beidseitig):** 31. 12. 2013 nein, 1. 1. 2014 ja, 31. 12. 2014 ja, 1. 1. 2015 nein. -/
theorem bildungsteilzeit_beispiele :
    imJahr2014 (d 2013 12 31) = false ∧ imJahr2014 (d 2014 1 1) = true ∧ imJahr2014 (d 2014 12 31) = true ∧ imJahr2014 (d 2015 1 1) = false := by
  decide

/-- § 84 AlVG: Soweit in diesem Gesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden: die Fassung, die am Stichtag gilt (die letzte Fassung, die am
    Stichtag schon in Kraft ist; die Liste ist nach dem Inkrafttreten geordnet). `none`, wenn am Stichtag noch keine Fassung gilt.
    @key art7p84/t1 -/
def geltendeFassung (fassungen : List (Datum × String)) (stichtag : Datum) : Option String :=
  ((fassungen.filter (fun f => Datum.le f.1 stichtag)).getLast?).map (·.2)

/-- **Satz (Beispiele, beidseitig):** Fassungen ab 1. 1. 2020 und 1. 7. 2024: am 31. 12. 2019 keine, am 30. 6. 2024 die erste, am 1. 7. 2024 die zweite. -/
theorem fassung_beispiele :
    geltendeFassung [(d 2020 1 1, "Fassung A"), (d 2024 7 1, "Fassung B")] (d 2019 12 31) = none ∧
    geltendeFassung [(d 2020 1 1, "Fassung A"), (d 2024 7 1, "Fassung B")] (d 2020 1 1) = some "Fassung A" ∧
    geltendeFassung [(d 2020 1 1, "Fassung A"), (d 2024 7 1, "Fassung B")] (d 2024 6 30) = some "Fassung A" ∧
    geltendeFassung [(d 2020 1 1, "Fassung A"), (d 2024 7 1, "Fassung B")] (d 2024 7 1) = some "Fassung B" := by
  decide

end AustrianLawLean.AlVG.Evaluierung83
