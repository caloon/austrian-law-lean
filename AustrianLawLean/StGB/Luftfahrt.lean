import AustrianLawLean.StGB.Gemeingefaehrdung

/-!
# Luftpiraterie und Gefährdung der Sicherheit der Luftfahrt (§§ 185, 186 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 185 (`NOR12029734`), § 186 (`NOR12029735`). Keine kundgemachte künftige Fassung gelesen.

Zitate:
* **§ 185 Abs 1:** „Wer unter Ausnutzung der besonderen Verhältnisse des Luftverkehrs mit Gewalt oder durch gefährliche Drohung gegen eine an Bord des Luftfahrzeuges befindliche Person oder gegen eine Person, die auf den Kurs des Luftfahrzeuges oder auf die Sicherheit an Bord Einfluß nehmen kann, ein Luftfahrzeug in seine Gewalt oder unter seine Kontrolle bringt oder die Herrschaft darüber ausübt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 185 Abs 2:** „Hat die Tat den Tod eines Menschen oder schwere Körperverletzungen (§ 84 Abs. 1) einer größeren Zahl von Menschen zur Folge, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie aber den Tod einer größeren Zahl von Menschen nach sich gezogen, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 186 Abs 1:** „Wer auf solche Weise, daß dadurch die Sicherheit eines Luftfahrzeuges im Flug gefährdet werden kann, […] gegen eine an Bord des Luftfahrzeuges befindliche Person Gewalt übt oder ihr mit Gewalt droht, […] das im Einsatz befindliche Luftfahrzeug beschädigt oder […] Einrichtungen der Luftfahrt zerstört, beschädigt oder in ihrem Betrieb beeinträchtigt, […] ist, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 186 Abs 2:** „Ebenso ist zu bestrafen, […] wer ein im Einsatz befindliches Luftfahrzeug zerstört oder derart beschädigt, daß es flugunfähig wird, oder […] wer durch eine wissentlich unrichtige Mitteilung eine Gefahr für die Sicherheit eines Luftfahrzeuges im Flug herbeiführt.“
* **§ 186 Abs 3:** „Hat die Tat den Tod eines Menschen oder schwere Körperverletzungen (§ 84 Abs. 1) einer größeren Zahl von Menschen zur Folge, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie aber den Tod einer größeren Zahl von Menschen nach sich gezogen, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 185 (6 Treffer, alle gelesen), § 186 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:

* § 185, OGH **RS0095017** (`ECLI:AT:OGH0002:1980:RS0095017`): »Das Tatbestandsmerkmal der Ausnutzung der besonderen Verhältnisse des Luftverkehrs verlangt nicht mehr, als daß sich der Täter die spezielle Gefahrenlage des Luftverkehrs, die sich vor allem aus der Anfälligkeit der Luftfahrzeuge gegen störende Eingriffe ergibt, zunutze macht.« Das trägt `Luftpiraterie.ausnutzung`.
* § 185, OGH **RS0095008** (`ECLI:AT:OGH0002:1983:RS0095008`): »Das "Ausüben der Herrschaft" über ein Luftfahrzeug besteht in der Realisierung einer eigenen, vom Willen des rechtlich Verfügungsberechtigten unabhängigen, unmittelbaren oder mittelbaren faktischen Verfügungsmacht.« Das erklärt „die Herrschaft ausüben“ (`Luftpiraterie.herrschaft`).
* § 185, OGH **RS0095010** (`ECLI:AT:OGH0002:1983:RS0095010`): »Auch Piloten und andere Besatzungsmitglieder können Täter des Verbrechens nach § 185 Abs 1 StGB sein.« Deshalb schränkt das Modell den Täterkreis nicht ein (kein Merkmal „nicht Besatzung“).
* § 185, OGH **RS0095014** (`ECLI:AT:OGH0002:1983:RS0095014`): »Deliktsobjekte der Luftpiraterie kann - ungeachtet der in der Art 3 Z 2 BGBl 1974/249 normierten Ausnahmebestimmung - durchaus auch ein Militärflugzeug sein.« Deshalb ist `Luftpiraterie.luftfahrzeug` nicht auf zivile Luftfahrzeuge beschränkt.
* § 185, OGH **RS0093386** (`ECLI:AT:OGH0002:1983:RS0093386`): »Luftpiraterie ist ein Spezialfall der Nötigung.« Das ist eine Einordnung (Verhältnis zur Nötigung; Konkurrenz nicht modelliert).
* §§ 185 und 186, OGH **RS0089674** (`ECLI:AT:OGH0002:1972:RS0089674`): »1. Rechtfertigender ("übergesetzlicher") Notstand setzt die Rettung eines eindeutig höherwertigen Gutes auf Kosten eines geringeren voraus (vgl Nowakowski, 61) (Rechtfertigung unter dem Gesichtspunkt des objektiven Werts kollidierender Rechtsgüter) (hier: Flugzeugentführung aus politischen Gründen - kein völkerrechtlich geschützter Anspruch auf Auswanderungsfreiheit; keine Rechtfertigung. 2. Entschuldigender Notstand verlangt, daß dem Täter rechtmäßiges Verhalten unzumutbar war, anders ausgedrückt: daß die Tat unter Umständen und aus Motiven geschah, die auch einen maßstabgerechten (rechtstreuen) Menschen dazu bestimmt hätten. Diese Voraussetzung liegt nicht vor, wenn aus "Unzufriedenheit" mit den Verhältnissen des Heimatlandes - zur Verbesserung der eigenen Situation - Erpressungen gravierendster Art begangen werden.« Das betrifft Rechtfertigung und Entschuldigung; beides gehört nicht in den Tatbestandsausgang und ist nicht modelliert (das Ergebnis `Ergebnis.strafbar` ist keine Aussage über Rechtswidrigkeit oder Schuld).

## Spannungen

Keine belegten. Der Wortlaut „Ebenso ist zu bestrafen“ (§ 186 Abs 2) nennt die Strafe, nicht die Subsidiaritätsklausel des Abs 1; das Modell wendet die Klausel nur auf Abs 1 an (Befunde).

## Befunde

* **Folgenstufen (`rahmen185_stufen`):** Die Folgen der §§ 185 Abs 2 und 186 Abs 3 sind gleich: Tod eines Menschen oder schwere Körperverletzungen einer größeren Zahl fünf bis fünfzehn Jahre; Tod einer größeren Zahl zehn bis zwanzig Jahre oder lebenslang.
  Die Folgen sind hier eigene Merkmale und nicht die der `Gemeingefaehrdung.Folgen` (dort kommt „viele in Not“ dazu).
* **Subsidiarität in § 186 Abs 1 (`subsidiaer_nicht_straflos`):** Ist die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht, ist § 186 Abs 1 nicht erfüllt; das ist nicht „straflos“, sondern die strengere Norm gilt.
* **Wissentlich (`unrichtige_mitteilung_wissentlich`):** Bei der unrichtigen Mitteilung des Abs 2 Z 2 genügt Vorsatz ohne Wissentlichkeit nicht.
* **Verbrechen (`verbrechen_stufen`):** § 185 und § 186 sind Verbrechen (bis zu zehn Jahren).
* **Annahmen:** Alle Merkmale sind Wertungen (Voreinstellung `offen`). Tod eines Menschen oder schwere Körperverletzungen einer größeren Zahl liest das Modell wie in `Gemeingefaehrdung` (der Tod eines einzelnen Menschen genügt).

## Nicht modelliert

* Konkurrenz mit Nötigung und anderen Delikten, Versuch, Strafzumessung, der Begriff „Luftfahrzeug“ und „Einrichtungen der Luftfahrt“ im Einzelnen, Rechtfertigung und Entschuldigung (Notstand; OGH RS0089674 im Wortlaut oben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 185, 186 StGB (Luftpiraterie, Gefährdung der Sicherheit der Luftfahrt), OGH RS0095017, RS0095008, RS0095010, RS0095014, RS0089674 | `rahmen185_stufen`, `piraterie_merkmale`, `gefaehrdung_alternativen`, `subsidiaer_nicht_straflos`, `unrichtige_mitteilung_wissentlich`

namespace AustrianLawLean.StGB.Luftfahrt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis aus)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart Deliktsart)
open AustrianLawLean.StGB.Gemeingefaehrdung (Stufe Stufenrahmen stufeNach)

/-- Folgen der Tat nach §§ 185 Abs 2 und 186 Abs 3. -/
structure LuftFolgen where
  /-- Tod eines Menschen (Wertung). -/
  todEinesMenschen : Wertung := .offen
  /-- Schwere Körperverletzungen (§ 84 Abs 1) einer größeren Zahl von Menschen (Wertung). -/
  schwereKvGroesserZahl : Wertung := .offen
  /-- Tod einer größeren Zahl von Menschen (Wertung). -/
  todGroesserZahl : Wertung := .offen

/-- Keine Folge ist eingetreten (ausdrücklich gesetzt). -/
def keineLuftFolgen : LuftFolgen := ⟨.nein, .nein, .nein⟩

/-- Die Stufe der Folgen; `none` heißt offen. -/
def LuftFolgen.stufe (f : LuftFolgen) : Option Stufe :=
  stufeNach f.todGroesserZahl (oder f.todEinesMenschen f.schwereKvGroesserZahl)

/-- Die Rahmen der §§ 185 und 186: ein bis zehn Jahre, bei Folgen fünf bis fünfzehn, bei Tod einer größeren Zahl zehn bis zwanzig Jahre oder lebenslang. -/
def rahmenLuft : Stufenrahmen :=
  ⟨Rahmen.vonBis 12 120, Rahmen.vonBis 60 180, Rahmen.vonBisLebenslang 120⟩

/-- Sachverhalt zu § 185. -/
structure Luftpiraterie where
  /-- Der Täter nutzt die besonderen Verhältnisse des Luftverkehrs aus (OGH RS0095017; Wertung). -/
  ausnutzung : Wertung := .offen
  /-- Gewalt oder gefährliche Drohung gegen eine Person an Bord oder gegen eine, die auf den Kurs oder die Sicherheit Einfluss nehmen kann (Wertung). -/
  gewaltOderDrohung : Wertung := .offen
  /-- Es ist ein Luftfahrzeug betroffen (auch ein militärisches, OGH RS0095014; Wertung). -/
  luftfahrzeug : Wertung := .offen
  /-- Der Täter bringt das Luftfahrzeug in seine Gewalt oder unter seine Kontrolle (Wertung). -/
  inGewalt : Wertung := .offen
  /-- Der Täter übt die Herrschaft darüber aus (OGH RS0095008; Wertung). -/
  herrschaft : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Folgen der Tat. -/
  folgen : LuftFolgen

/-- **§ 185 StGB:** Abs 1 mit Gewalt oder Drohung, Ausnutzung und Herrschaft; Abs 2 mit den Folgen.
    @key p185/abs1
    @key p185/abs2 -/
def Luftpiraterie.beurteile (l : Luftpiraterie) : Ergebnis :=
  rahmenLuft.beurteileStufe
    (und l.ausnutzung (und l.gewaltOderDrohung (und l.luftfahrzeug (und (oder l.inGewalt l.herrschaft) l.vorsatz)))) l.folgen.stufe

/-- Sachverhalt zu § 186. -/
structure Gefaehrdungsluft where
  /-- Die Tat gefährdet auf solche Weise die Sicherheit eines Luftfahrzeuges im Flug oder kann sie gefährden (Wertung). -/
  sicherheitGefaehrdbar : Wertung := .offen
  /-- Abs 1 Z 1: gegen eine an Bord befindliche Person Gewalt üben oder mit Gewalt drohen (Wertung). -/
  gewaltAnBord : Wertung := .offen
  /-- Abs 1 Z 2: das im Einsatz befindliche Luftfahrzeug beschädigen (Wertung). -/
  luftfahrzeugBeschaedigt : Wertung := .offen
  /-- Abs 1 Z 3: Einrichtungen der Luftfahrt zerstören, beschädigen oder in ihrem Betrieb beeinträchtigen (Wertung). -/
  einrichtungenBeeintraechtigt : Wertung := .offen
  /-- Abs 2 Z 1: ein im Einsatz befindliches Luftfahrzeug zerstören oder flugunfähig beschädigen (Wertung). -/
  luftfahrzeugZerstoert : Wertung := .offen
  /-- Abs 2 Z 2: durch eine unrichtige Mitteilung eine Gefahr für die Sicherheit eines Luftfahrzeuges im Flug herbeiführen (Wertung). -/
  unrichtigeMitteilung : Wertung := .offen
  /-- Der Täter handelt wissentlich (nur für Abs 2 Z 2; Wertung). -/
  wissentlich : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Abs 1, Wertung). -/
  strengerBedrohtAnderswo : Wertung := .offen
  /-- Folgen der Tat (Abs 3). -/
  folgen : LuftFolgen

/-- Die Tat des Abs 1: eine der Z 1 bis Z 3, auf solche Weise, dass die Sicherheit gefährdet werden kann. -/
def Gefaehrdungsluft.abs1 (g : Gefaehrdungsluft) : Wertung :=
  und g.sicherheitGefaehrdbar (oder (oder g.gewaltAnBord g.luftfahrzeugBeschaedigt) g.einrichtungenBeeintraechtigt)

/-- Die Tat des Abs 2: Z 1 oder Z 2 (die unrichtige Mitteilung verlangt Wissentlichkeit). -/
def Gefaehrdungsluft.abs2 (g : Gefaehrdungsluft) : Wertung :=
  oder g.luftfahrzeugZerstoert (und g.unrichtigeMitteilung g.wissentlich)

/-- **§ 186 StGB:** Abs 1 gilt nur, wenn die Tat nicht nach einer anderen Bestimmung strenger bedroht ist; Abs 2 ebenso; Abs 3 mit den Folgen.
    @key p186/abs1
    @key p186/abs2
    @key p186/abs3 -/
def Gefaehrdungsluft.beurteile (g : Gefaehrdungsluft) : Ergebnis :=
  rahmenLuft.beurteileStufe
    (und g.vorsatz (oder (und (nicht g.strengerBedrohtAnderswo) g.abs1) g.abs2)) g.folgen.stufe

/-- Beispiel zu § 185: alle Merkmale ohne Folgen. -/
def beispielPiraterie : Luftpiraterie := ⟨.ja, .ja, .ja, .ja, .nein, .ja, keineLuftFolgen⟩

/-- Beispiel zu § 186: nur Gewalt an Bord mit Gefährdung der Sicherheit. -/
def beispielGefaehrdung : Gefaehrdungsluft := ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja, .nein, keineLuftFolgen⟩

/-- **Satz (Folgenstufen, § 185 Abs 2 und § 186 Abs 3):** Ohne Folgen ein bis zehn Jahre; Tod eines Menschen oder schwere Körperverletzungen einer größeren Zahl fünf bis
    fünfzehn; Tod einer größeren Zahl zehn Jahre bis lebenslang. Die Rahmen steigen. -/
theorem rahmen185_stufen :
    beispielPiraterie.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧
    { beispielPiraterie with folgen := { keineLuftFolgen with todEinesMenschen := .ja } }.beurteile = .strafbar (Rahmen.vonBis 60 180) ∧
    { beispielPiraterie with folgen := { keineLuftFolgen with schwereKvGroesserZahl := .ja } }.beurteile = .strafbar (Rahmen.vonBis 60 180) ∧
    { beispielPiraterie with folgen := { keineLuftFolgen with todGroesserZahl := .ja } }.beurteile = .strafbar (Rahmen.vonBisLebenslang 120) ∧
    { beispielPiraterie with folgen := { keineLuftFolgen with todEinesMenschen := .offen } }.beurteile = .offen ∧
    rahmenLuft.grund.bis.zahl < rahmenLuft.erste.bis.zahl ∧ rahmenLuft.erste.bis.zahl < rahmenLuft.zweite.bis.zahl := by decide

/-- **Satz (§ 185 Abs 1, alle Merkmale):** Fehlt Ausnutzung, Gewalt oder Drohung, Luftfahrzeug, Gewalt oder Herrschaft oder Vorsatz, ist der Tatbestand nicht erfüllt;
    Gewalt über das Luftfahrzeug oder Herrschaft darüber genügt je allein (auch für Besatzungsmitglieder, OGH RS0095010). -/
theorem piraterie_merkmale :
    { beispielPiraterie with ausnutzung := .nein }.beurteile = .nichtErfuellt ∧
    { beispielPiraterie with gewaltOderDrohung := .nein }.beurteile = .nichtErfuellt ∧
    { beispielPiraterie with luftfahrzeug := .nein }.beurteile = .nichtErfuellt ∧
    { beispielPiraterie with vorsatz := .nein }.beurteile = .nichtErfuellt ∧
    { beispielPiraterie with inGewalt := .nein, herrschaft := .nein }.beurteile = .nichtErfuellt ∧
    { beispielPiraterie with inGewalt := .nein, herrschaft := .ja }.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧
    { beispielPiraterie with inGewalt := .ja, herrschaft := .nein }.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧
    { beispielPiraterie with ausnutzung := .offen }.beurteile = .offen := by decide

/-- **Satz (§ 186 Abs 1, jede Alternative):** Jede der Z 1 bis Z 3 genügt allein; ohne alle drei oder ohne Gefährdbarkeit der Sicherheit ist der Tatbestand nicht erfüllt. -/
theorem gefaehrdung_alternativen :
    beispielGefaehrdung.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧
    { beispielGefaehrdung with gewaltAnBord := .nein, luftfahrzeugBeschaedigt := .ja }.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧
    { beispielGefaehrdung with gewaltAnBord := .nein, einrichtungenBeeintraechtigt := .ja }.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧
    { beispielGefaehrdung with gewaltAnBord := .nein }.beurteile = .nichtErfuellt ∧
    { beispielGefaehrdung with sicherheitGefaehrdbar := .nein }.beurteile = .nichtErfuellt ∧
    { beispielGefaehrdung with vorsatz := .nein }.beurteile = .nichtErfuellt := by decide

/-- **Satz (Subsidiarität ist nicht straflos):** Ist die Tat nach einer anderen Bestimmung strenger bedroht, ist § 186 Abs 1 nicht erfüllt; ist das offen, ist der Ausgang offen;
    § 186 Abs 2 wird von der Klausel nicht berührt (Annahme). -/
theorem subsidiaer_nicht_straflos :
    { beispielGefaehrdung with strengerBedrohtAnderswo := .ja }.beurteile = .nichtErfuellt ∧
    { beispielGefaehrdung with strengerBedrohtAnderswo := .offen }.beurteile = .offen ∧
    { beispielGefaehrdung with strengerBedrohtAnderswo := .ja, luftfahrzeugZerstoert := .ja }.beurteile = .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (Abs 2 Z 2, wissentlich):** Eine unrichtige Mitteilung mit Gefahr genügt nur bei Wissentlichkeit. -/
theorem unrichtige_mitteilung_wissentlich :
    let g : Gefaehrdungsluft := { beispielGefaehrdung with gewaltAnBord := .nein, unrichtigeMitteilung := .ja, wissentlich := .ja }
    g.beurteile = .strafbar (Rahmen.vonBis 12 120) ∧ { g with wissentlich := .nein }.beurteile = .nichtErfuellt ∧
    { g with wissentlich := .offen }.beurteile = .offen := by decide

/-- **Satz (§ 186 Abs 3, Folgen):** Wie bei § 185. -/
theorem gefaehrdung_folgen :
    { beispielGefaehrdung with folgen := { keineLuftFolgen with todEinesMenschen := .ja } }.beurteile = .strafbar (Rahmen.vonBis 60 180) ∧
    { beispielGefaehrdung with folgen := { keineLuftFolgen with todGroesserZahl := .ja } }.beurteile = .strafbar (Rahmen.vonBisLebenslang 120) := by decide

/-- **Satz (Verbrechen, § 17):** Beide Grundrahmen reichen bis zu zehn Jahren und sind Verbrechen. -/
theorem verbrechen_stufen :
    deliktsart true (rahmenLuft.fuer .grund).strafdrohung = .verbrechen ∧
    deliktsart true (rahmenLuft.fuer .zweite).strafdrohung = .verbrechen ∧
    (rahmenLuft.fuer .grund).mehrAls 36 = true := by decide

end AustrianLawLean.StGB.Luftfahrt
