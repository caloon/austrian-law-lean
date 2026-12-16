import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung

/-!
# Übergangsrecht im Sachwalterrecht: Vereinssachwalter 2007 und Eignung der Sachwalter 2009 (BGBl. I Nr. 92/2006 Art. 10 §§ 1, 2, 4 und BGBl. I Nr. 52/2009 Art. 16)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Schluss- und Übergangsbestimmungen zweier Änderungsgesetze (im RIS als „Art. 10 § 1“, „Art. 10 § 2“, „Art. 10 § 4“ und „Art. 16“ beim ABGB geführt): BGBl. I Nr. 92/2006 Art. 10 §§ 1, 2, 4 (`NOR40079126`, `NOR40079127`, `NOR40105804`) und BGBl. I Nr. 52/2009 Art. 16 (`NOR40105805`). Das Inkrafttreten von BGBl. I Nr. 92/2006 (1. Juli 2007) steht in § 4 Abs 2 nur als Anwendungstag für § 279; das Modell nimmt den Tag auch als Inkrafttretenstag für Abs 1 (RIS-Metadatum, Annahme). Die Kundmachung von BGBl. I Nr. 52/2009 ist hier Eingabe. Der Inhalt der §§ 268, 273, 279 und 281 steht nicht in diesem Modul; die Übergangsregel der anderen Änderungsgesetze steht in `UebergangAnknuepfung`.

Zitate:
* **Art. 10 § 1 (BGBl. I Nr. 92/2006):** „(1) Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden. (2) Soweit in anderen Bundesgesetzen auf die Sachwalterschaft nach § 273 ABGB verwiesen wird, tritt an die Stelle dieser Verweisung die Verweisung auf § 268 ABGB.“
* **Art. 10 § 2 (BGBl. I Nr. 92/2006):** „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **Art. 10 § 4 (BGBl. I Nr. 92/2006):** „(1) Wurde ein Sachwalter gemäß § 281 Abs. 2 ABGB in der bisher geltenden Fassung bestellt, so geht die Sachwalterschaft mit dem In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 92/2006 auf den Verein über, der ihn namhaft gemacht hat. Der bisherige Sachwalter gilt als die vom Verein gemäß § 279 Abs. 2 ABGB in der Fassung dieses Bundesgesetzes bekannt gemachte Person, die mit der Wahrnehmung der Sachwalterschaft betraut ist (Vereinssachwalter). (2) § 279 ABGB in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2006 ist bei der erstmaligen Bestellung zum Sachwalter ab dem 1. Juli 2007 anzuwenden. (3) (Anm.: betrifft andere Rechtsvorschrift)“
* **Art. 16 (BGBl. I Nr. 52/2009):** „(1) Die Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15 treten, soweit nichts anderes angeordnet ist, mit 1. Juli 2009 in Kraft. (2) Art. 4 (§ 279 Abs. 5 ABGB) in der Fassung dieses Bundesgesetzes ist ab dem auf die Kundmachung dieses Bundesgesetzes folgenden Tag anzuwenden. Zudem hat das Gericht in angemessenen Zeitabständen zu überprüfen, ob anstelle eines Sachwalters, der die Voraussetzungen des § 279 Abs. 5 ABGB nicht erfüllt, ein anderer Sachwalter in Betracht kommt. Bis zum 1. Juli 2012 sollen tunlichst alle Sachwalter diese Voraussetzungen erfüllen. (3) – (19) (Anm.: betrifft andere Rechtsvorschriften)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text: `ris.py judikatur "ABGB Art. …"` für alle Dokumente des Pakets (35), jeweils 0 Treffer (das RIS führt die Schlussbestimmungen der Änderungsgesetze nicht als Norm des ABGB-Paragraphen). Stichproben mit Suchworten: siehe `UebergangAnknuepfung`; keine betrifft die Überleitung 2007 oder 2009; nichts übernommen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* BGBl. I Nr. 92/2006 Art. 10 § 4 Abs 1 sagt, die Sachwalterschaft gehe „mit dem In-Kraft-Treten“ auf den Verein über; Abs 2 nennt für § 279 den 1. Juli 2007. Dass beide denselben Tag meinen, sagt der Wortlaut nicht ausdrücklich; das Modell nimmt es an.
* § 4 Abs 2 gilt „bei der erstmaligen Bestellung zum Sachwalter“. Ob eine Wiederbestellung oder die Bestellung eines weiteren Sachwalters „erstmalig“ ist, sagt der Wortlaut nicht; das Modell nimmt die Erstmaligkeit als Eingabe (Parameter von `paragraph279Neu`).
* BGBl. I Nr. 52/2009 Art. 16 Abs 2 Satz 1 wendet § 279 Abs 5 „ab dem auf die Kundmachung dieses Bundesgesetzes folgenden Tag“ an; den Tag der Kundmachung nennt der Text nicht, er ist Eingabe.
* Art. 16 Abs 2 Satz 2 verlangt eine Überprüfung „in angemessenen Zeitabständen“; welcher Abstand angemessen ist, sagt der Wortlaut nicht, das Modell rechnet keinen Abstand. Satz 3 formuliert ein Ziel („sollen tunlichst“) ohne Rechtsfolge für den Fall, dass es verfehlt wird; das Modell rechnet nur die Anordnung, nicht eine Folge ihrer Verletzung.

## Befunde

* **Vereinssachwalter (BGBl. I Nr. 92/2006 Art. 10 § 4 Abs 1; `vereinssachwalter_uebergang`, `vereinssachwalter_nur_vor_inkrafttreten`):** Eine vor dem 1. Juli 2007 nach § 281 Abs 2 (alt) bestellte Sachwalterschaft geht auf den Verein über, der den Sachwalter namhaft gemacht hat; der bisherige Sachwalter gilt als die vom Verein nach § 279 Abs 2 (neu) bekannt gemachte Person.
* **§ 279 (neu), erstmalige Bestellung (Abs 2; `paragraph279_neu_ab_2007`, `paragraph279_neu_nur_erstmalig`):** § 279 in der Fassung von BGBl. I Nr. 92/2006 gilt bei erstmaliger Bestellung ab dem 1. Juli 2007.
* **Eignung der Sachwalter (BGBl. I Nr. 52/2009 Art. 16 Abs 2; `paragraph279_abs5_ab_folgetag`, `ueberpruefung_nur_bei_unerfuellten_voraussetzungen`, `tunlichst_bis_2012`):** § 279 Abs 5 gilt ab dem Tag nach der Kundmachung; das Gericht überprüft in angemessenen Zeitabständen, ob statt eines Sachwalters, der die Voraussetzungen des § 279 Abs 5 nicht erfüllt, ein anderer in Betracht kommt; bis zum 1. Juli 2012 sollen tunlichst alle Sachwalter die Voraussetzungen erfüllen.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. „Vor dem Inkrafttreten“ heißt streng früher als der 1. Juli 2007. Das Ergebnis `none` heißt: Die Bestimmung ordnet nichts an. „Bis zum 1. Juli 2012“ schließt den 1. Juli 2012 ein.

## Nicht modelliert

* @nicht-modelliert art10p1/abs1: Verweisungen in diesem Bundesgesetz auf andere Bundesgesetze sind solche in ihrer jeweils geltenden Fassung (dynamische Verweisung im Änderungsgesetz selbst; keine Rechtsfolge mit Zeitbezug); nur zitiert.
* @nicht-modelliert art10p1/abs2: In anderen Bundesgesetzen tritt an die Stelle der Verweisung auf die Sachwalterschaft nach § 273 ABGB die Verweisung auf § 268 ABGB (Verweisungsersetzung in fremden Gesetzen; nicht modelliert, ein Verweis).
* @nicht-modelliert art10p2/t1: Formulierungsregel („gilt die gewählte Form für beide Geschlechter“); keine Rechtsfolge mit Zeitbezug; nur zitiert.
* @nicht-modelliert art10p4/abs3: Anmerkung im RIS: betrifft andere Rechtsvorschriften; nur zitiert.
* @nicht-modelliert art16/abs1: Inkrafttreten der Artikel 4 bis 8, 10 bis 12, 14 und 15 des Änderungsgesetzes mit 1. Juli 2009: nur ein Datum und Verweise auf Artikel; nur zitiert.
* @nicht-modelliert art16/abs3: Anmerkung im RIS (Absätze 3 bis 19): betrifft andere Rechtsvorschriften; nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsvorschriften im Sachwalterrecht (BGBl. I Nr. 92/2006 Art. 10 §§ 1, 2, 4: Vereinssachwalter; BGBl. I Nr. 52/2009 Art. 16: Eignung der Sachwalter) | `vereinssachwalter_uebergang`, `vereinssachwalter_nur_vor_inkrafttreten`, `paragraph279_neu_ab_2007`, `paragraph279_neu_nur_erstmalig`, `paragraph279_abs5_ab_folgetag`, `ueberpruefung_nur_bei_unerfuellten_voraussetzungen`

namespace AustrianLawLean.ABGB.UebergangSachwalter

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor)

/-- Anwendungstag und (Annahme) Inkrafttretenstag von BGBl. I Nr. 92/2006 für § 4: 1. Juli 2007. -/
def inkraft2007 : Datum := ⟨2007, 7, 1⟩

/-- Der Tag, bis zu dem alle Sachwalter tunlichst die Voraussetzungen des § 279 Abs 5 erfüllen sollen (BGBl. I Nr. 52/2009 Art. 16 Abs 2 Satz 3). -/
def tunlichstBis : Datum := ⟨2012, 7, 1⟩

/-- Was die Übergangsbestimmungen dieses Moduls anordnen. -/
inductive Anordnung where
  /-- Die Sachwalterschaft geht auf den Verein über, der den Sachwalter namhaft gemacht hat. -/
  | sachwalterschaftGehtAufVereinUeber
  /-- Der bisherige Sachwalter gilt als die vom Verein nach § 279 Abs 2 neu bekannt gemachte Person (Vereinssachwalter). -/
  | giltAlsBekanntGemachtePerson
  /-- Das Gericht überprüft in angemessenen Zeitabständen, ob ein anderer Sachwalter in Betracht kommt. -/
  | ueberpruefenInAngemessenenZeitabstaenden
  /-- Alle Sachwalter sollen tunlichst die Voraussetzungen des § 279 Abs 5 erfüllen. -/
  | tunlichstAbs5Erfuellen
  deriving DecidableEq, Repr

/-- Der Sachwalter wurde nach § 281 Abs 2 in der bisherigen Fassung bestellt und die Bestellung bestand schon vor dem Inkrafttreten. -/
def bisherigerVereinssachwalter (nachParagraph281Abs2 : Bool) (bestellt : Datum) : Bool :=
  nachParagraph281Abs2 && vor bestellt inkraft2007

/-- BGBl. I Nr. 92/2006 Art. 10 § 4 Abs 1 Satz 1:
    @key art10p4/abs1/satz1
    Wurde ein Sachwalter nach § 281 Abs 2 in der bisherigen Fassung bestellt, geht die Sachwalterschaft mit dem Inkrafttreten auf den Verein über, der ihn namhaft gemacht hat. Für andere Sachwalter sagt Satz 1 nichts (`none`). -/
def vereinsuebergang (nachParagraph281Abs2 : Bool) (bestellt : Datum) : Option Anordnung :=
  if bisherigerVereinssachwalter nachParagraph281Abs2 bestellt then some .sachwalterschaftGehtAufVereinUeber else none

/-- BGBl. I Nr. 92/2006 Art. 10 § 4 Abs 1 Satz 2:
    @key art10p4/abs1/satz2
    Der bisherige Sachwalter gilt als die vom Verein nach § 279 Abs 2 in der neuen Fassung bekannt gemachte Person, die mit der Wahrnehmung der Sachwalterschaft betraut ist (Vereinssachwalter). -/
def vereinssachwalterFiktion (nachParagraph281Abs2 : Bool) (bestellt : Datum) : Option Anordnung :=
  if bisherigerVereinssachwalter nachParagraph281Abs2 bestellt then some .giltAlsBekanntGemachtePerson else none

/-- BGBl. I Nr. 92/2006 Art. 10 § 4 Abs 2:
    @key art10p4/abs2
    § 279 in der Fassung von BGBl. I Nr. 92/2006 ist bei der erstmaligen Bestellung zum Sachwalter ab dem 1. Juli 2007 anzuwenden (`.neu`); für frühere Bestellungen und für nicht erstmalige sagt Abs 2 nichts (`.ungeregelt`). -/
def paragraph279Neu (erstmalig : Bool) (bestellt : Datum) : Anwendung :=
  if erstmalig && !(vor bestellt inkraft2007) then .neu else .ungeregelt

/-- BGBl. I Nr. 52/2009 Art. 16 Abs 2 Satz 1:
    @key art16/abs2/satz1
    § 279 Abs 5 in der Fassung von BGBl. I Nr. 52/2009 ist ab dem auf die Kundmachung folgenden Tag anzuwenden (`.neu`); davor sagt Satz 1 nichts (`.ungeregelt`). Eingabe ist der Tag der Kundmachung. -/
def paragraph279Abs5 (kundmachung tag : Datum) : Anwendung :=
  if Datum.le (Datum.folgetag kundmachung) tag then .neu else .ungeregelt

/-- BGBl. I Nr. 52/2009 Art. 16 Abs 2 Satz 2:
    @key art16/abs2/satz2
    Das Gericht hat in angemessenen Zeitabständen zu überprüfen, ob anstelle eines Sachwalters, der die Voraussetzungen des § 279 Abs 5 nicht erfüllt, ein anderer Sachwalter in Betracht kommt. Erfüllt der Sachwalter sie, sagt Satz 2 nichts (`none`). Welcher Abstand angemessen ist, rechnet das Modell nicht. -/
def ueberpruefung (erfuelltAbs5 : Bool) : Option Anordnung :=
  if erfuelltAbs5 then none else some .ueberpruefenInAngemessenenZeitabstaenden

/-- BGBl. I Nr. 52/2009 Art. 16 Abs 2 Satz 3:
    @key art16/abs2/satz3
    Bis zum 1. Juli 2012 sollen tunlichst alle Sachwalter die Voraussetzungen des § 279 Abs 5 erfüllen; für Tage danach sagt Satz 3 nichts (`none`). -/
def tunlichst (tag : Datum) : Option Anordnung :=
  if Datum.le tag tunlichstBis then some .tunlichstAbs5Erfuellen else none

/-- **Befund (Stichtage):** Die beiden Stichtage sind gültige Kalendertage. -/
theorem stichtage_gueltig : inkraft2007.gueltig = true ∧ tunlichstBis.gueltig = true := by
  decide

/-- **Befund (Abs 1):** Der vor dem 1. Juli 2007 nach § 281 Abs 2 bestellte Sachwalter: die Sachwalterschaft geht auf den Verein über und der bisherige Sachwalter gilt als bekannt gemachte Person. -/
theorem vereinssachwalter_uebergang :
    vereinsuebergang true ⟨2007, 6, 30⟩ = some .sachwalterschaftGehtAufVereinUeber ∧
    vereinssachwalterFiktion true ⟨2007, 6, 30⟩ = some .giltAlsBekanntGemachtePerson := by
  decide

/-- **Befund (Abs 1, Grenzen):** Nicht nach § 281 Abs 2 bestellt oder erst ab dem 1. Juli 2007 bestellt: Abs 1 sagt nichts. -/
theorem vereinssachwalter_nur_vor_inkrafttreten :
    vereinsuebergang false ⟨2007, 6, 30⟩ = none ∧ vereinsuebergang true ⟨2007, 7, 1⟩ = none ∧
    vereinssachwalterFiktion false ⟨2007, 6, 30⟩ = none ∧ vereinssachwalterFiktion true ⟨2007, 7, 1⟩ = none := by
  decide

/-- **Befund (Abs 2, Grenze):** Die erstmalige Bestellung am 1. Juli 2007 unterliegt § 279 neu, die vom 30. Juni 2007 nicht. -/
theorem paragraph279_neu_ab_2007 :
    paragraph279Neu true ⟨2007, 7, 1⟩ = .neu ∧ paragraph279Neu true ⟨2007, 6, 30⟩ = .ungeregelt := by
  decide

/-- **Befund (Abs 2, nur erstmalig):** Eine nicht erstmalige Bestellung wird von Abs 2 nicht erfasst, auch nicht nach dem 1. Juli 2007. -/
theorem paragraph279_neu_nur_erstmalig (d : Datum) : paragraph279Neu false d = .ungeregelt := by
  simp [paragraph279Neu]

/-- **Befund (Art. 16 Abs 2 Satz 1):** Bei Kundmachung am 22. Juni 2009 gilt § 279 Abs 5 ab dem 23. Juni 2009, nicht am Tag der Kundmachung selbst. -/
theorem paragraph279_abs5_ab_folgetag :
    paragraph279Abs5 ⟨2009, 6, 22⟩ ⟨2009, 6, 23⟩ = .neu ∧ paragraph279Abs5 ⟨2009, 6, 22⟩ ⟨2009, 6, 22⟩ = .ungeregelt := by
  decide

/-- **Befund (Art. 16 Abs 2 Satz 2):** Die Überprüfung wird nur für Sachwalter angeordnet, die die Voraussetzungen nicht erfüllen. -/
theorem ueberpruefung_nur_bei_unerfuellten_voraussetzungen :
    ueberpruefung false = some .ueberpruefenInAngemessenenZeitabstaenden ∧ ueberpruefung true = none := by
  decide

/-- **Befund (Art. 16 Abs 2 Satz 3):** Bis einschließlich 1. Juli 2012 gilt das Ziel, am 2. Juli 2012 nicht mehr. -/
theorem tunlichst_bis_2012 :
    tunlichst ⟨2012, 7, 1⟩ = some .tunlichstAbs5Erfuellen ∧ tunlichst ⟨2012, 7, 2⟩ = none := by
  decide

end AustrianLawLean.ABGB.UebergangSachwalter
