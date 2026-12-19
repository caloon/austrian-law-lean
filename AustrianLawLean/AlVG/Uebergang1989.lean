import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen aus BGBl. Nr. 642/1989 (Art. 7 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AlVG (Gesetzesnummer `10008407`): Art. 7 (`NOR12161261`).

Zitate:
* **Art. 7 AlVG (BGBl. Nr. 642/1989):**
  * Art 7 Abs 3: „Der Reservefonds gemäß § 64 des Arbeitslosenversicherungsgesetzes 1977 (AlVG), BGBl. Nr. 609, zuletzt geändert mit dem Bundesgesetz BGBl. Nr. 364/1989, hat an den Ausgleichsfonds der Träger der Pensionsversicherung (§ 447g des Allgemeinen Sozialversicherungsgesetzes) unbeschadet des § 64 Abs. 4 AlVG 2 Milliarden Schilling am 20. April 1990, 2 Milliarden Schilling am 20. September 1990 und 900 Millionen Schilling am 28. Dezember 1990 zu überweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz und VwGH, Abfrage zur Norm „AlVG 1977“ mit dem Suchwort ‚BGBl. Nr. 642/1989‘ im Volltext, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: so nicht auffindbar; die Übergangsbestimmung steht im RIS nicht unter einem eigenen Paragrafen des AlVG). Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfrage ohne Rechtssatz (nicht entschieden):
* **„unbeschadet des § 64 Abs. 4 AlVG“ (Abs 3):** Der Text lässt offen, wie sich die Überweisungspflicht zu den Regeln des § 64 Abs 4 AlVG verhält; das Modell führt nur die drei Zahlungen.

## Befunde

* **Zahlungen (`zahlungen_summe`, `zahlungen_zeilenweise`):** Drei Überweisungen des Reservefonds an den Ausgleichsfonds: 2 Milliarden Schilling am 20. April 1990, 2 Milliarden am 20. September 1990 und 900 Millionen am 28. Dezember 1990, zusammen 4,9 Milliarden Schilling.
* **Fälligkeit (`faellig_beispiele`):** Die Zahlung ist am genannten Tag fällig; am Vortag noch nicht, am Tag selbst ist die Pflicht zu erfüllen.

**Annahmen:** (1) Beträge in ganzen Schilling. (2) Die Pflicht ist längst erfüllt oder erloschen; die Tabelle bildet nur den Text ab. (3) „am 20. April 1990“ ist der Zahlungstag; bei Zahlung nach dem Tag liegt Verzug vor, das Modell sagt dazu nichts.

## Mutationstest

`tools/mutiere.py`, 26 Mutanten, 26 gültig, 26 getötet, 0 überlebt. Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer.

## Nicht modelliert

* @nicht-modelliert art7/t1/satz1: Anmerkung des RIS (Abs 1 und 2 betreffen das Allgemeine Sozialversicherungsgesetz), kein Normtext des AlVG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 7 BGBl. Nr. 642/1989 (Überweisungen des Reservefonds) | `zahlungen_zeilenweise`, `zahlungen_summe`, `faellig_beispiele`

namespace AustrianLawLean.AlVG.Uebergang1989

open AustrianLawLean.Grundlagen (Datum)

/-- Eine Überweisung des Reservefonds an den Ausgleichsfonds der Träger der Pensionsversicherung. -/
structure Zahlung where
  /-- Der Tag, an dem zu überweisen ist. -/
  tag : Datum
  /-- Der Betrag in Schilling. -/
  schilling : Nat
  deriving DecidableEq, Repr

/-- Abs 3 AlVG: Der Reservefonds hat an den Ausgleichsfonds der Träger der Pensionsversicherung 2 Milliarden Schilling am 20. April 1990, 2 Milliarden Schilling am 20. September 1990 und
    900 Millionen Schilling am 28. Dezember 1990 zu überweisen.
    @key art7/abs3 -/
def zahlungen : List Zahlung :=
  [ ⟨⟨1990, 4, 20⟩, 2000000000⟩, ⟨⟨1990, 9, 20⟩, 2000000000⟩, ⟨⟨1990, 12, 28⟩, 900000000⟩ ]

/-- **Satz (Tabelle Zeile für Zeile, Datum als JJJJMMTT):** Jede Zeile führt genau Tag und Betrag des Textes. -/
theorem zahlungen_zeilenweise :
    zahlungen.map (fun z => (z.tag.jahr * 10000 + z.tag.monat * 100 + z.tag.tag, z.schilling)) =
      [(19900420, 2000000000), (19900920, 2000000000), (19901228, 900000000)] := by
  decide

/-- Der Gesamtbetrag aller Überweisungen in Schilling. -/
def gesamt : Nat := (zahlungen.map (·.schilling)).foldl (· + ·) 0

/-- **Satz (Summe):** Zusammen 4,9 Milliarden Schilling. -/
theorem zahlungen_summe : gesamt = 4900000000 := by
  decide

/-- Die bis zum Tag (einschließlich) fälligen Beträge in Schilling. -/
def faelligBis (tag : Datum) : Nat := ((zahlungen.filter (fun z => Datum.le z.tag tag)).map (·.schilling)).foldl (· + ·) 0

/-- **Satz (Beispiele, beidseitig an jedem Fälligkeitstag):** Am Vortag ist die jeweilige Zahlung noch nicht fällig, am Tag selbst schon. -/
theorem faellig_beispiele :
    faelligBis ⟨1990, 4, 19⟩ = 0 ∧ faelligBis ⟨1990, 4, 20⟩ = 2000000000 ∧ faelligBis ⟨1990, 9, 19⟩ = 2000000000 ∧ faelligBis ⟨1990, 9, 20⟩ = 4000000000 ∧
    faelligBis ⟨1990, 12, 27⟩ = 4000000000 ∧ faelligBis ⟨1990, 12, 28⟩ = 4900000000 := by
  decide

end AustrianLawLean.AlVG.Uebergang1989
