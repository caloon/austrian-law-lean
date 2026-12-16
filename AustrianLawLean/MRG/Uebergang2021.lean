import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 59/2021 (Art. 3 § 2 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 3 § 2 (`NOR40231925`).

Zitate:
* **Art. 3 § 2 MRG (BGBl. I Nr. 59/2021):**
  * Art 3 § 2 Satz 1: „§ 16 Abs. 6a des Mietrechtsgesetzes in der Fassung dieses Bundesgesetzes gilt für Valorisierungen nach § 16 Abs. 6 MRG nach der am 1. Februar 2018 mietrechtlich wirksam gewordenen Erhöhung (BGBl. II Nr. 10/2018).“
  * Art 3 § 2 Satz 2: „§ 16 Abs. 6a MRG tritt mit Ablauf des 31. März 2025 außer Kraft, bleibt aber für die nach dieser Bestimmung vorgenommenen Valorisierungen weiter anwendbar.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 3 § 2“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. I Nr. 59/2021) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 3 § 2: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 59/2021. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 3 § 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 59/2021" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Satz 1 spricht von Valorisierungen »nach der am 1. Februar 2018 mietrechtlich wirksam gewordenen Erhöhung«; das Modell rechnet eine Valorisierung am 1. Februar 2018 selbst nicht dazu (`abs6aGiltFuer`).
* Satz 2 lässt § 16 Abs. 6a für die nach ihm »vorgenommenen Valorisierungen« weiter anwendbar; ob eine Valorisierung am Tag des Außerkrafttretens (31. März 2025) schon »vorgenommen« ist, sagt der Wortlaut nicht; das Modell rechnet den 31. März 2025 dazu.
* Die Veränderung der Beträge zum 1. April 2025 nach dem 3. Mietrechtlichen Inflationslinderungsgesetz entfällt nach § 49j Abs 2 Satz 2 (Modul `UebergangsregelungMietrechtlichenInflationslinderungsgesetz`).

## Befunde

* **Anwendung und Außerkrafttreten von § 16 Abs. 6a (Art. 3 § 2; `abs6a_grenzen`):** Abs. 6a gilt für Valorisierungen nach dem 1. Februar 2018 und bleibt für die bis Ende März 2025 vorgenommenen weiter anwendbar.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung. Der Inhalt von § 16 Abs. 6a MRG steht nicht in diesem Modul (er ist Teil von § 16 in einem anderen Paket).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. I Nr. 59/2021 (Art. 3 § 2 MRG) (Übergang, Stichtage) | `abs6a_grenzen`

namespace AustrianLawLean.MRG.Uebergang2021

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung)
open AustrianLawLean.MRG.Ausserkrafttreten (neuWennNach)

/-- Art. 3 § 2 Satz 1 (BGBl. I Nr. 59/2021):
    @key art3p2/t1/satz1
    § 16 Abs. 6a MRG gilt für Valorisierungen nach § 16 Abs. 6 nach der am 1. Februar 2018 mietrechtlich wirksam gewordenen Erhöhung (BGBl. II Nr. 10/2018): `.neu` für eine Valorisierung nach dem
    1. Februar 2018, sonst `.ungeregelt`. -/
def abs6aGiltFuer (valorisierungstag : Datum) : Anwendung :=
  neuWennNach ⟨2018, 2, 1⟩ valorisierungstag

/-- Der letzte Tag der Geltung von § 16 Abs. 6a MRG: der 31. März 2025 (»tritt mit Ablauf des 31. März 2025 außer Kraft«). -/
def letzterTagAbs6a : Datum := ⟨2025, 3, 31⟩

/-- Art. 3 § 2 Satz 2 (BGBl. I Nr. 59/2021):
    @key art3p2/t1/satz2
    § 16 Abs. 6a MRG tritt mit Ablauf des 31. März 2025 außer Kraft, bleibt aber für die nach dieser Bestimmung vorgenommenen Valorisierungen weiter anwendbar. Für eine Valorisierung, die am 31. März 2025
    oder früher vorgenommen wurde, bleibt Abs. 6a weiter anwendbar (`.bisherig`); für spätere ordnet der Satz nichts an (`.ungeregelt`). -/
def abs6aBleibtAnwendbar (vorgenommenAm : Datum) : Anwendung :=
  if Datum.le vorgenommenAm letzterTagAbs6a then .bisherig else .ungeregelt

/-- **Befund (Art. 3 § 2):** Eine Valorisierung am 2. Februar 2018 fällt unter Abs. 6a, die am 1. Februar 2018 (die Erhöhung, auf die sich Satz 1 bezieht) nicht; eine am 31. März 2025 vorgenommene bleibt nach
    Abs. 6a zu beurteilen, eine vom 1. April 2025 nicht. -/
theorem abs6a_grenzen :
    abs6aGiltFuer ⟨2018, 2, 2⟩ = .neu ∧ abs6aGiltFuer ⟨2018, 2, 1⟩ = .ungeregelt ∧
    abs6aBleibtAnwendbar ⟨2025, 3, 31⟩ = .bisherig ∧ abs6aBleibtAnwendbar ⟨2025, 4, 1⟩ = .ungeregelt := by
  decide

end AustrianLawLean.MRG.Uebergang2021
