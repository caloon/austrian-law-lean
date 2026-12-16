import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 19/1999 (Art. 2 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 2 (`NOR12160375`).

Zitate:
* **Art. 2 MRG (BGBl. I Nr. 19/1999):**
  * Art 2 Z 2: „§ 40 Abs. 1 MRG ist in der Fassung dieses Bundesgesetzes anzuwenden, wenn die Frist zur Anrufung des Gerichtes zum Zeitpunkt des Inkraftretens dieses Bundesgesetzes noch nicht zu laufen begonnen hat.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 2“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. I Nr. 19/1999) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 2: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 19/1999. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 19/1999" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Der Tag des Inkrafttretens steht nicht im Text von Art. 2 Z 2; er ist eine Eingabe des Modells. Hat die Frist am Tag des Inkrafttretens selbst zu laufen begonnen, ist sie »zum Zeitpunkt des Inkraftretens« weder eindeutig noch nicht begonnen; das Modell gibt `.ungeregelt`.
* Die Z 2 sagt nicht, welche Fassung für Fristen gilt, die schon zu laufen begonnen haben; das Modell folgert kein »bisheriges Recht«.

## Befunde

* **Frist zur Anrufung des Gerichts (Art. 2 Z 2; `frist_grenzen`):** Für Fristen, die erst nach dem Inkrafttreten zu laufen beginnen, gilt § 40 Abs. 1 MRG in der neuen Fassung.

**Annahmen:** Der Tag des Inkrafttretens und der Fristbeginn sind Eingaben ohne Voreinstellung. Was § 40 Abs. 1 MRG in der Fassung dieses Bundesgesetzes sagt, steht im Modul zu § 40 (anderes Paket) und wird hier nicht geführt.

## Nicht modelliert

* @nicht-modelliert art2@NOR12160375/t1/satz1: Anmerkung des RIS (Z 1 Inkrafttretensbestimmung); der Tag des Inkrafttretens steht nicht im Text der Z 2 und ist im Modell eine Eingabe; nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. I Nr. 19/1999 (Art. 2 MRG) (Übergang, Stichtage) | `frist_grenzen`

namespace AustrianLawLean.MRG.Uebergang1999Nr19

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor)

/-- Art. 2 Z 2 (BGBl. I Nr. 19/1999):
    @key art2@NOR12160375/z2
    § 40 Abs. 1 MRG ist in der neuen Fassung anzuwenden, wenn die Frist zur Anrufung des Gerichts zum Zeitpunkt des Inkrafttretens (`inkraftTag`, im Text nicht genannt, daher Eingabe) noch nicht
    zu laufen begonnen hat. `fristBeginn`: Tag des Fristbeginns (`none`: die Frist hat noch nicht zu laufen begonnen, etwa weil die Entscheidung noch aussteht): `.neu`. Begann die Frist vor dem
    Inkrafttreten, ordnet die Bestimmung nichts an (`.ungeregelt`); beginnt sie am Tag des Inkrafttretens selbst, sagt der Wortlaut dazu nichts (`.ungeregelt`). -/
def paragraph40Abs1 (inkraftTag : Datum) (fristBeginn : Option Datum) : Anwendung :=
  match fristBeginn with
  | none => .neu
  | some b => if vor inkraftTag b then .neu else .ungeregelt

/-- **Befund (Art. 2 Z 2):** Beginnt die Frist erst nach dem Inkrafttreten (oder steht ihr Beginn noch aus), gilt die neue Fassung; begann sie vor dem Inkrafttreten oder am selben Tag, ordnet die Bestimmung nichts an. -/
theorem frist_grenzen :
    paragraph40Abs1 ⟨1999, 4, 1⟩ none = .neu ∧ paragraph40Abs1 ⟨1999, 4, 1⟩ (some ⟨1999, 4, 2⟩) = .neu ∧
    paragraph40Abs1 ⟨1999, 4, 1⟩ (some ⟨1999, 4, 1⟩) = .ungeregelt ∧ paragraph40Abs1 ⟨1999, 4, 1⟩ (some ⟨1999, 3, 31⟩) = .ungeregelt := by
  decide

end AustrianLawLean.MRG.Uebergang1999Nr19
