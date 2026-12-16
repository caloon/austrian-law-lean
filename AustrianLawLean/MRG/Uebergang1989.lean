import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. Nr. 654/1989 (Art. 5 § 2 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 5 § 2 (`NOR12160247`).

Zitate:
* **Art. 5 § 2 MRG (BGBl. Nr. 654/1989):**
  * Art 5 § 2: „Die Art. I bis III sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989 liegt.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 5 § 2“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. Nr. 654/1989) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 5 § 2: nicht abgefragt (Übergangsbestimmung aus BGBl. Nr. 654/1989. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 5 § 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. Nr. 654/1989" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art. 5 § 2 sagt, was für Entscheidungen der zweiten Instanz nach dem 31. Dezember 1989 gilt. Für frühere Entscheidungen sagt er nichts; das Modell gibt `.ungeregelt` und folgert nicht »bisheriges Recht«. Welche Vorschriften Art. I bis III ändern, steht nicht im Text der Übergangsbestimmung.

## Befunde

* **Entscheidung der zweiten Instanz (Art. 5 § 2; `entscheidung1989_grenze`):** Ab 1. Jänner 1990 sind Art. I bis III anzuwenden, wenn die Entscheidung der zweiten Instanz an diesem Tag oder später ergeht; am 31. Dezember 1989 ergangene Entscheidungen ordnet die Bestimmung nicht an.

**Annahmen:** Das Datum der Entscheidung der zweiten Instanz ist eine Eingabe ohne Voreinstellung.

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. Nr. 654/1989 (Art. 5 § 2 MRG) (Übergang, Stichtage) | `entscheidung1989_grenze`

namespace AustrianLawLean.MRG.Uebergang1989

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung)
open AustrianLawLean.MRG.Ausserkrafttreten (neuWennNach)

/-- Art. 5 § 2 (BGBl. Nr. 654/1989):
    @key art5p2/t1
    Die Art. I bis III des Änderungsgesetzes sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989 liegt (`.neu`); für eine Entscheidung
    der zweiten Instanz am 31. Dezember 1989 oder früher ordnet Art. 5 § 2 nichts an (`.ungeregelt`; der Wortlaut sagt dort weder »bisheriges« noch »neues« Recht). -/
def artIBisIIIAnzuwenden (entscheidungZweiteInstanz : Datum) : Anwendung :=
  neuWennNach ⟨1989, 12, 31⟩ entscheidungZweiteInstanz

/-- **Befund (Art. 5 § 2):** Am 1. Jänner 1990 ergangene Entscheidungen der zweiten Instanz fallen unter die neuen Art. I bis III, am 31. Dezember 1989 ergangene nicht. -/
theorem entscheidung1989_grenze :
    artIBisIIIAnzuwenden ⟨1990, 1, 1⟩ = .neu ∧ artIBisIIIAnzuwenden ⟨1989, 12, 31⟩ = .ungeregelt ∧ artIBisIIIAnzuwenden ⟨1989, 12, 30⟩ = .ungeregelt := by
  decide

end AustrianLawLean.MRG.Uebergang1989
