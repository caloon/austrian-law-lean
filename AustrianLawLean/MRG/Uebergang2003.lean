import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 113/2003 (Art. 10 § 2 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 10 § 2 (`NOR40047069`).

Zitate:
* **Art. 10 § 2 MRG (BGBl. I Nr. 113/2003):**
  * Art 10 § 2 Abs 1: „Dieses Bundesgesetz ist - soweit im Folgenden nicht anderes bestimmt wird - auch auf Verfahren anzuwenden, die vor seinem In-Kraft-Treten anhängig geworden sind.“
  * Art 10 § 2 Abs 2 Satz 1: „Die Bestimmungen über die Vertretung in zweiter und dritter Instanz (§ 37 Abs. 3 Z 9 MRG, § 52 Abs. 2 Z 6 WEG 2002, § 12 Z 1 des Landpachtgesetzes) sowie über das Rekurs- und das Revisionsrekursverfahren (§ 37 Abs. 3 Z 14 bis 16 MRG, § 12 Z 5 bis 7 des Landpachtgesetzes) sind nur dann anzuwenden, wenn das Datum der angefochtenen Entscheidung nach dem 31. Dezember 2004 liegt.“
  * Art 10 § 2 Abs 2 Satz 2: „Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über Rechtsmittel und die Vertretung im Rechtsmittelverfahren weiter anzuwenden.“
  * Art 10 § 2 Abs 3 Satz 1: „Die Bestimmungen über den Kostenersatz (§ 37 Abs. 3 Z 17 MRG) sind nur dann anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig geworden ist.“
  * Art 10 § 2 Abs 3 Satz 2: „Auf alle vorher anhängig gewordenen Verfahren sind die bisher in Geltung gestandenen Vorschriften über den Kostenersatz weiter anzuwenden.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 10 § 2“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. I Nr. 113/2003) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 10 § 2: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 113/2003. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 10 § 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 113/2003" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 1 nennt den Tag des Inkrafttretens nicht; er ist eine Eingabe. Für ein Verfahren, das am Tag des Inkrafttretens selbst anhängig wurde, sagt der Wortlaut (»vor seinem In-Kraft-Treten anhängig geworden«) nichts; das Modell gibt `.ungeregelt`.
* Abs 2 knüpft Rekurs und Revisionsrekurs an das Datum der »angefochtenen Entscheidung«, Abs 3 den Kostenersatz an das Anhängigwerden der »Sache«; beide Stichtage sind der 31. Dezember 2004 (Abs 2 und 3 sagen »nach dem 31. Dezember 2004«).

## Befunde

* **Anhängige Verfahren (Art. 10 § 2 Abs 1; `anhaengige_verfahren_grenzen`):** Das Gesetz gilt auch für früher anhängig gewordene Verfahren, soweit nicht anderes bestimmt ist.
* **Rechtsmittel und Kostenersatz (Abs 2 und 3; `rechtsmittel_kostenersatz_grenzen`):** Ab 1. Jänner 2005 neues Recht, bis zum 31. Dezember 2004 das bisherige (ausdrücklich weiter anzuwenden).

**Annahmen:** Alle Daten sind Eingaben ohne Voreinstellung; `abweichend` ist eine Tatsache (es gibt eine abweichende Bestimmung). Die Verweise auf § 37 Abs. 3 Z 9, 14 bis 17 MRG, § 52 Abs. 2 Z 6 WEG 2002 und § 12 Landpachtgesetz werden nicht aufgelöst.

## Nicht modelliert

* @nicht-modelliert art10p2/abs3/satz3: Anmerkung des RIS (Abs. 4 betrifft eine andere Rechtsvorschrift); nur zitiert.
* Der Inhalt der in Abs 2 und 3 genannten Bestimmungen (Vertretung in zweiter und dritter Instanz, Rekurs, Revisionsrekurs, Kostenersatz in § 37 Abs. 3 MRG) und die Bestimmungen in WEG 2002 und Landpachtgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. I Nr. 113/2003 (Art. 10 § 2 MRG) (Übergang, Stichtage) | `anhaengige_verfahren_grenzen`, `rechtsmittel_kostenersatz_grenzen`

namespace AustrianLawLean.MRG.Uebergang2003

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung)
open AustrianLawLean.MRG.Ausserkrafttreten (auchVorherBegruendet neuNachSonstBisherig)

/-- Der letzte Tag vor der neuen Rechtslage bei den Rechtsmitteln und beim Kostenersatz: der 31. Dezember 2004 (Abs 2 und 3). -/
def letzterTag2004 : Datum := ⟨2004, 12, 31⟩

/-- Art. 10 § 2 Abs 1 (BGBl. I Nr. 113/2003):
    @key art10p2/abs1
    Das Bundesgesetz ist, soweit nicht anderes bestimmt wird (`abweichend`), auch auf Verfahren anzuwenden, die vor seinem Inkrafttreten (`inkraftTag`, im Text der Bestimmung nicht genannt, daher Eingabe)
    anhängig geworden sind: `.neu`; sonst (kein früheres Verfahren, abweichende Bestimmung, vor dem Inkrafttreten) `.ungeregelt`. -/
def auchAnhaengigeVerfahren (inkraftTag anhaengigGemacht tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraftTag anhaengigGemacht tag abweichend

/-- Art. 10 § 2 Abs 2 (BGBl. I Nr. 113/2003):
    @key art10p2/abs2/satz1
    @key art10p2/abs2/satz2
    Die Bestimmungen über die Vertretung in zweiter und dritter Instanz und über das Rekurs- und das Revisionsrekursverfahren sind nur anzuwenden, wenn das Datum der angefochtenen Entscheidung nach dem
    31. Dezember 2004 liegt (`.neu`); auf alle vorher ergangenen Entscheidungen sind die bisherigen Vorschriften über Rechtsmittel und Vertretung weiter anzuwenden (`.bisherig`). -/
def rechtsmittel (angefochteneEntscheidung : Datum) : Anwendung :=
  neuNachSonstBisherig letzterTag2004 angefochteneEntscheidung

/-- Art. 10 § 2 Abs 3 (BGBl. I Nr. 113/2003):
    @key art10p2/abs3/satz1
    @key art10p2/abs3/satz2
    Die Bestimmungen über den Kostenersatz sind nur anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig geworden ist (`.neu`); auf alle vorher anhängig gewordenen Verfahren sind die bisherigen
    Vorschriften über den Kostenersatz weiter anzuwenden (`.bisherig`). -/
def kostenersatz (anhaengigGeworden : Datum) : Anwendung :=
  neuNachSonstBisherig letzterTag2004 anhaengigGeworden

/-- **Befund (Abs 1):** Ein Verfahren, das am Tag vor dem Inkrafttreten anhängig wurde, fällt unter das neue Gesetz; eines vom Tag des Inkrafttretens nicht (ungeregelt); bei abweichender Bestimmung
    entscheidet sie. -/
theorem anhaengige_verfahren_grenzen :
    auchAnhaengigeVerfahren ⟨2005, 1, 1⟩ ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ false = .neu ∧
    auchAnhaengigeVerfahren ⟨2005, 1, 1⟩ ⟨2005, 1, 1⟩ ⟨2005, 1, 1⟩ false = .ungeregelt ∧
    auchAnhaengigeVerfahren ⟨2005, 1, 1⟩ ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ true = .ungeregelt := by
  decide

/-- **Befund (Abs 2 und 3):** Entscheidungen und Sachen ab dem 1. Jänner 2005 folgen dem neuen Recht, bis zum 31. Dezember 2004 dem bisherigen. -/
theorem rechtsmittel_kostenersatz_grenzen :
    rechtsmittel ⟨2005, 1, 1⟩ = .neu ∧ rechtsmittel ⟨2004, 12, 31⟩ = .bisherig ∧
    kostenersatz ⟨2005, 1, 1⟩ = .neu ∧ kostenersatz ⟨2004, 12, 31⟩ = .bisherig := by
  decide

end AustrianLawLean.MRG.Uebergang2003
