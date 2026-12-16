import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 59/2001 (Art. 3 UStG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): Art. 3 (`NOR40018958`).

Zitate:
* **Art. 3 UStG (BGBl. I Nr. 59/2001):**
  * Art 3 Z 3: „§ 4 Abs. 9, § 6 Abs. 1 Z 27, § 6 Abs. 4 Z 9, § 7 Abs. 1 Z 3 lit. c, § 11 Abs. 6, § 12 Abs. 6, § 12 Abs. 13, § 14 Abs. 1 Z 1 lit. a und lit. b, § 17 Abs. 2 Z 2, § 17 Abs. 3, § 21 Abs. 1a, § 21 Abs. 2, § 21 Abs. 6, § 22 Abs. 7, § 24 Abs. 5, § 24a Abs. 3, Art. 1 Abs. 4 Z 2, Art. 3 Abs. 5 Z 1, Art. 21 Abs. 9, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2001, sind auf Umsätze und sonstige Sachverhalte anzuwenden, die nach dem 31. Dezember 2001 ausgeführt werden bzw. sich ereignen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Art. 3: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 59/2001; das RIS führt Rechtsprechung dazu nicht unter „UStG Art. 3“, eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“). Von Hand nicht gesucht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art. 3 Z 3 lässt § 4 Abs 9 in der Fassung des BGBl. I Nr. 59/2001 auf Umsätze nach dem 31. Dezember 2001 anwenden; § 29 Abs 7 UStG nennt für § 4 Abs 9 Zeiträume bis 31. März 2002. Wie beides zusammenpasst, sagt der Text nicht (Modul `UStG.Schlussbestimmungen`).
* „ausgeführt werden bzw. sich ereignen“: Das Modell prüft den Tag der Ausführung bzw. des Ereignisses gleich (eine Eingabe).

## Befunde

* **Stichtag beidseitig (`Uebergang2001.stichtag_beidseitig`):** Der 31. Dezember 2001 ist nicht erfasst, der 1. Jänner 2002 schon.
* **19 Bestimmungen (`Uebergang2001.neunzehn_eintraege`),** darunter § 24 Abs 5 (Gesamtdifferenz) und § 24a Abs 3 (Identifizierung von Anlagegold), `Uebergang2001.differenzbesteuerung_und_anlagegold_erfasst`.

**Annahmen:** Die Liste der Bestimmungen ist so geführt, wie der Text sie aufzählt („§ 14 Abs. 1 Z 1 lit. a und lit. b“ als ein Eintrag).

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 6 Mutanten, 6 gültig, 6 getötet, 0 überlebt. `Uebergang2001.vorschriften` (Liste von 19 Zeichenketten) hat keinen gültigen Mutanten; die Sätze `Uebergang2001.neunzehn_eintraege` und `Uebergang2001.differenzbesteuerung_und_anlagegold_erfasst` hängen an ihr. Eigene Mutanten: das Entfernen von „§ 24 Abs. 5“ oder von „§ 24a Abs. 3“ bricht jeweils beide Sätze (je 2 Fehler).

## Nicht modelliert

* @nicht-modelliert art3/t1/satz1: Anmerkung des RIS zu einer aufgehobenen Bestimmung, ohne Regelungsgehalt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 3 BGBl. I Nr. 59/2001 (UStG 1994) | `stichtag_beidseitig`, `neunzehn_eintraege`

namespace AustrianLawLean.UStG.Uebergang2001

open AustrianLawLean.Grundlagen

/-- Die in Art. 3 Z 3 genannten Bestimmungen in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2001 (so wie aufgezählt; „§ 14 Abs. 1 Z 1 lit. a
    und lit. b“ ist ein Eintrag). -/
def vorschriften : List String :=
  ["§ 4 Abs. 9", "§ 6 Abs. 1 Z 27", "§ 6 Abs. 4 Z 9", "§ 7 Abs. 1 Z 3 lit. c", "§ 11 Abs. 6", "§ 12 Abs. 6", "§ 12 Abs. 13",
    "§ 14 Abs. 1 Z 1 lit. a und lit. b", "§ 17 Abs. 2 Z 2", "§ 17 Abs. 3", "§ 21 Abs. 1a", "§ 21 Abs. 2", "§ 21 Abs. 6", "§ 22 Abs. 7",
    "§ 24 Abs. 5", "§ 24a Abs. 3", "Art. 1 Abs. 4 Z 2", "Art. 3 Abs. 5 Z 1", "Art. 21 Abs. 9"]

theorem neunzehn_eintraege : vorschriften.length = 19 := by decide

theorem differenzbesteuerung_und_anlagegold_erfasst : "§ 24 Abs. 5" ∈ vorschriften ∧ "§ 24a Abs. 3" ∈ vorschriften := by decide

/-- Art. 3 Z 3: Die genannten Bestimmungen sind auf Umsätze und sonstige Sachverhalte anzuwenden, die nach dem 31. Dezember 2001 ausgeführt
    werden bzw. sich ereignen.
    @key art3/z3 -/
def fassung2001Anwendbar (ausgefuehrt : Datum) : Bool := Datum.lt ⟨2001, 12, 31⟩ ausgefuehrt

theorem stichtag_beidseitig :
    fassung2001Anwendbar ⟨2001, 12, 31⟩ = false ∧ fassung2001Anwendbar ⟨2002, 1, 1⟩ = true := by
  decide

end AustrianLawLean.UStG.Uebergang2001