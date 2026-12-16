import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 140/1997 (Art. 32 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 32 (`NOR12160360`).

Zitate:
* **Art. 32 MRG (BGBl. I Nr. 140/1997):**
  * Art 32 Z 14 Satz 1: „Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42 (§§ 500, 502, 505 bis 508a ZPO), 43 lit. b (§ 510 Abs. 3 dritter Satz ZPO) und 46 bis 48 (§§ 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG - soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 32“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. I Nr. 140/1997) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 32: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 140/1997. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 32“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 140/1997" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art. 32 Z 14 knüpft an das »Datum der Entscheidung der zweiten Instanz« an. Für Verfahren, in denen es keine zweite Instanz gibt oder die Entscheidung vor dem Stichtag liegt, sagt der Satz nichts; das Modell gibt `.ungeregelt`.

## Befunde

* **Entscheidung der zweiten Instanz (Art. 32 Z 14; `entscheidung1997_grenze`):** Ab 1. Jänner 1998 sind die aufgezählten Verfahrensbestimmungen anzuwenden, wenn die Entscheidung der zweiten Instanz an diesem Tag oder später ergeht; für am 31. Dezember 1997 oder früher ergangene Entscheidungen ordnet der Satz nichts an.

**Annahmen:** Das Datum der Entscheidung der zweiten Instanz ist eine Eingabe ohne Voreinstellung; die aufgezählten Bestimmungen anderer Gesetze (AußStrG, JN, ZPO, EO, GBG, WEG 1975, WGG, ASGG, UVG, HeizKG) sind im Text der Übergangsbestimmung genannt und werden hier nicht einzeln geführt.

## Nicht modelliert

* @nicht-modelliert art32/t1/satz1: Anmerkung des RIS (Z 2 Außerkrafttretensbestimmung; Z 3 bis 13 Übergangsrecht zu einem anderen Artikel der Sammelnovelle), keine Rechtsvorschrift mit eigener Rechenregel; nur zitiert.
* @nicht-modelliert art32/z14/satz2: Anmerkung des RIS (Z 15 bis 20 betreffen andere Artikel der Sammelnovelle BGBl. I Nr. 140/1997); nur zitiert.
* Der Inhalt der aufgezählten Bestimmungen anderer Gesetze (Verfahrensrecht, Rechtsmittel) und die Verfahren, in denen es keine zweite Instanz gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. I Nr. 140/1997 (Art. 32 MRG) (Übergang, Stichtage) | `entscheidung1997_grenze`

namespace AustrianLawLean.MRG.Uebergang1997

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung)
open AustrianLawLean.MRG.Ausserkrafttreten (neuWennNach)

/-- Art. 32 Z 14 Satz 1 (BGBl. I Nr. 140/1997):
    @key art32/z14/satz1
    Die in Satz 1 aufgezählten Bestimmungen (Art. II Z 1 bis 3 mit §§ 13, 14, 14a, 14b, 16 AußStrG, Art. VI Z 9 lit. b und c mit § 49 Abs. 2 Z 1 und 1a JN, Art. VII Z 34 und 36 bis 42 mit §§ 500, 502,
    505 bis 508a ZPO, Z 43 lit. b mit § 510 Abs. 3 dritter Satz ZPO, Z 46 bis 48 mit §§ 521a, 527, 528 ZPO, Art. VIII Z 5 mit § 371 EO, Art. XII Z 1 bis 4 mit §§ 125 bis 127, 129 GBG 1955, Art. XXI mit § 26 WEG 1975,
    Art. XXII mit § 22 WGG, Art. XXIV Z 2 mit § 37 MRG, Art. XXVI Z 4 lit. a, Z 5 bis 7 mit §§ 44 Abs. 1, 45, 46, 47 ASGG, Art. XXVII Z 1 mit § 15 Abs. 3 UVG 1985 und Art. XXIX mit § 25 HeizKG)
    sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt (`.neu`); sonst ordnet der Satz nichts an (`.ungeregelt`). -/
def bestimmungenAnzuwenden (entscheidungZweiteInstanz : Datum) : Anwendung :=
  neuWennNach ⟨1997, 12, 31⟩ entscheidungZweiteInstanz

/-- **Befund (Art. 32 Z 14):** Am 1. Jänner 1998 ergangene Entscheidungen der zweiten Instanz fallen unter die neuen Bestimmungen, am 31. Dezember 1997 ergangene nicht. -/
theorem entscheidung1997_grenze :
    bestimmungenAnzuwenden ⟨1998, 1, 1⟩ = .neu ∧ bestimmungenAnzuwenden ⟨1997, 12, 31⟩ = .ungeregelt ∧ bestimmungenAnzuwenden ⟨2000, 1, 1⟩ = .neu := by
  decide

end AustrianLawLean.MRG.Uebergang1997
