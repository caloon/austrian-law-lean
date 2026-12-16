import AustrianLawLean.Grundlagen.Wertung

/-!
# Tierquälerei, gerichtlich strafbar (§ 222 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 222 (`NOR40173704`).

Zitat:
* **§ 222 StGB:** „Wer ein Tier […] roh misshandelt oder ihm unnötige Qualen zufügt, […] aussetzt, obwohl es in der Freiheit zu leben unfähig ist, oder […] mit dem Vorsatz, dass ein Tier Qualen erleide, auf ein anderes Tier hetzt, […] ist mit Freiheitsstrafe bis zu zwei Jahre zu bestrafen. […] Ebenso ist zu bestrafen, wer, wenn auch nur fahrlässig, im Zusammenhang mit der Beförderung mehrerer Tiere diese dadurch, dass er Fütterung oder Tränke unterlässt, oder auf andere Weise längere Zeit hindurch einem qualvollen Zustand aussetzt. […] Ebenso ist zu bestrafen, wer ein Wirbeltier mutwillig tötet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul beschreibt die gerichtliche Strafbarkeit nach dem StGB. Die Verwaltungsstrafe nach dem Tierschutzgesetz steht im Modul `AustrianLawLean.TSchG.Tierquaelerei`; das Verhältnis beider Normen ist hier nicht modelliert.
Modelliert sind der Tatbestand (Abs 1 Z 1 bis 3, Abs 2, Abs 3, jeweils als Wertung) und die Strafdrohung (`Rahmen`, lokal und schmal). „Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“;
fehlende Angaben führen zu `offen`. Das Modul legt keinen allgemeinen Baustein an. Es enthält keine Beratung zu Straftaten.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 222 (17 Treffer, 10 gespeichert und gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 222, OGH **RS0096659** (`ECLI:AT:OGH0002:1996:RS0096659`, 15Os27/96 (15Os28/96); 12Os168/96 (12Os169/96); 1997-01-16): »Das Tatbestandsmerkmal der "rohen Mißhandlung" besteht in einer Tätlichkeit gegen das Tier, die auf Grund der Intensität und des Ausmaßes der Handlung sowie der dem Tier zugefügten Schmerzen in Verbindung mit dem Fehlen eines vernünftigen und berechtigten Zwecks eine gefühllose Gesinnung des Täters erschließen läßt.« Auslegung von „roh misshandelt“ (Abs 1 Z 1): Tätlichkeit mit Roheit, ohne vernünftigen Zweck (Wertung `rohMisshandelt`).
* § 222, OGH **RS0095779** (`ECLI:AT:OGH0002:1975:RS0095779`, 12Os31/75; 12Os168/75; 9Os43/79; 13Os61/86; 1986-07-17): »Die rohe Mißhandlung kann auch in einer bloß einmaligen und auch kurzen Schmerzzufügung bestehen.« „Roh misshandelt“ kann auch eine einmalige kurze Schmerzzufügung sein (Wertung `rohMisshandelt`).
* § 222, OGH **RS0095749** (`ECLI:AT:OGH0002:1975:RS0095749`, 12Os31/75; 12Os168/75; 9Os43/79; 13Os99/84; 13Os61/86; 1986-07-17): »1. Unter Mißhandlung ist jede gegen das Tier gerichtete Tätlichkeit im Sinne einer für das körperliche Wohlbefinden desselben nachteiligen physischen Einwirkung, die sich als erheblicher Angriff auf den Körper des Tieres darstellt, zu verstehen. 2. Für die gerichtliche Strafbarkeit ist allerdings erforderlich, daß diese Mißhandlung einen Roheitsakt des Täters beinhaltet, dh ersichtlich einer gefühllosen Gesinnung desselben entspringt.« Begriff der Misshandlung und Roheitsakt (Wertung `rohMisshandelt`).
* § 222, OGH **RS0095763** (`ECLI:AT:OGH0002:1984:RS0095763`, 13Os99/84; 1984-09-13): »Heftige Schläge mit einem Ochsenziemer gegen eine - noch dazu durch einen Geburtsvorgang geschwächte - Kuh, deren Ausmaß und Intensität über das in bäuerlichen Kreisen übliche Schlagen eines Tieres weit hinausgehen (und somit der Sozialadäquanz entbehren), rechtfertigen die Annahme strafwürdiger Gefühlsroheit des Täters auch dann, wenn dieser damit (angeblich) einen vernünftigen Zweck verfolgt.« Beispiel für gefühllose Gesinnung bei Schlägen weit über das übliche Maß (Wertung `rohMisshandelt`).
* § 222, OGH **RS0096660** (`ECLI:AT:OGH0002:1996:RS0096660`, 15Os27/96 (15Os28/96); 12Os168/96 (12Os169/96); 1997-01-16): »Die Zufügung unnötiger Qualen setzt die Herbeiführung eines für das Tier unangenehmen Zustandes von nicht ganz kurzer Dauer unter Überschreitung der Grenzen des Vertretbaren und unter Anwendung von sozialinadäquaten Mitteln voraus.« Auslegung von „unnötige Qualen“ (Abs 1 Z 1): unangenehmer Zustand von nicht ganz kurzer Dauer über die Grenzen des Vertretbaren (Wertung `unnoetigeQualen`).
* § 222, OGH **RS0096658** (`ECLI:AT:OGH0002:1996:RS0096658`, 15Os27/96 (15Os28/96); 1996-03-28): »Die mangelnde Rechtswidrigkeit ist ein negatives Tatbestandsmerkmal des Vergehens der Tierquälerei. Ein sozial adäquates Verhalten schließt die Rechtswidrigkeit aus.« Mangelnde Rechtswidrigkeit ist ein negatives Tatbestandsmerkmal; sozial adäquates Verhalten schließt sie aus (Wertung `sozialAdaequat`).
* § 222, OGH **RS0096656** (`ECLI:AT:OGH0002:1996:RS0096656`, 15Os27/96 (15Os28/96); 12Os168/96 (12Os169/96); 1997-01-16): »Die Schächtung von unbetäubten Schlachttieren entsprechend den israelitischen und islamischen religiösen Gebräuchen ist keine Tierquälerei im Sinne des § 222 Abs 1 StGB.« Schächtung nach religiösen Gebräuchen ist keine Tierquälerei (siehe Spannungen; Wertung `sozialAdaequat`).
* § 222, OGH **RS0096657** (`ECLI:AT:OGH0002:1996:RS0096657`, 15Os27/96 (15Os28/96); 1996-03-28): »Das rituelle Schächten von Schlachttieren stellt sowohl für die Angehörigen der israelitischen als auch der islamischen Glaubensgemeinschaft einen Akt der Religionsausübung dar, der nicht als unsittlich zu werten ist und der dem Interesse der öffentlichen Ordnung, Gesundheit und Moral oder dem Schutz der Rechte und Freiheiten anderer nicht entgegensteht.« Schächten als Religionsausübung (siehe Spannungen).
{{RW RW0000985 | Gegenteilige Entscheidung eines Oberlandesgerichts (siehe Spannungen).}}

Gelesen und gestrichen: RS0110046 (betrifft die Ehre und nicht § 222).

## Spannungen

* Das Oberlandesgericht (RW0000985, 2019) weicht ausdrücklich von RS0096656, RS0096657, RS0096658, RS0096659 und RS0096660 ab (Schächtung ohne Einhaltung der Auflagen nach § 32 Abs 5 TSchG kann Tierquälerei sein). Das Modell entscheidet das nicht; die Sozialadäquanz ist eine Eingabe (sozialAdaequat), eine Wertung des Sachverhalts.
  Es gibt keine belegte Abweichung des Wortlauts von der Rechtsprechung.

## Befunde

* **Abs 1 (`beispiele_abs1`):** Mit Vorsatz ergibt jede der drei Begehungsformen Freiheitsstrafe bis zu zwei Jahren; mit sozialadäquatem Verhalten (RS0096658) ist der Tatbestand nicht erfüllt.
* **Abs 2 (`beispiele_abs2`):** Auch fahrlässig (Vorsatz nicht verlangt); verlangt sind mehrere Tiere, Beförderung, qualvoller Zustand und längere Zeit je als eigenes Merkmal.
* **Abs 3 (`beispiele_abs3`):** Mutwilliges Töten eines Wirbeltiers (nicht anderer Tiere).

**Annahmen:**
* Begriffe wie „roh“, „unnötig“, „mutwillig“ und „längere Zeit“ sind Wertungen mit der Voreinstellung `offen`.
* Konkurrenz (Abs 1, 2, 3 untereinander) ist nicht modelliert; ist mehr als ein Absatz erfüllt, gilt der höchste Rahmen.

## Nicht modelliert

* Versuch, Beteiligung, Strafzumessung, Konkurrenz mit dem Tierschutzgesetz, Übergangsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 222 StGB (Tierquälerei, gerichtlich), OGH RS0096659, RS0095779, RS0095749, RS0095763, RS0096660, RS0096658, RS0096656, RS0096657 | `beispiele_abs1`, `beispiele_abs2`, `beispiele_abs3`

namespace AustrianLawLean.StGB.TierquaelereiGerichtlich

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung. -/
inductive Ergebnis where
  /-- Kein Tatbestand erfüllt (nicht: straflos). -/
  | keinTatbestand
  /-- Tatbestand erfüllt, Strafdrohung nach dem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Unklar. -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis als Wertung. -/
def Ergebnis.strafbarW : Ergebnis → Wertung
  | .keinTatbestand => Wertung.nein
  | .strafbar _ => Wertung.ja
  | .offen => Wertung.offen

/-- Sachverhalt zu § 222. -/
structure Sachverhalt where
  /-- Es handelt sich um ein Tier (nicht: Pflanze, Sache). -/
  tier : Wertung := .offen
  /-- Das Tier ist ein Wirbeltier (Abs 3). -/
  wirbeltier : Wertung := .offen
  /-- Das Tier wird roh misshandelt (Abs 1 Z 1; RS0096659). -/
  rohMisshandelt : Wertung := .offen
  /-- Dem Tier werden unnötige Qualen zugefügt (Abs 1 Z 1; RS0096660). -/
  unnoetigeQualen : Wertung := .offen
  /-- Aussetzen eines Tieres, das in der Freiheit zu leben unfähig ist (Abs 1 Z 2). -/
  ausgesetztUnfaehig : Wertung := .offen
  /-- Hetzen auf ein anderes Tier mit dem Vorsatz, dass ein Tier Qualen erleide (Abs 1 Z 3). -/
  gehetztMitVorsatz : Wertung := .offen
  /-- Es sind mehrere Tiere betroffen (Abs 2). -/
  mehrereTiere : Wertung := .offen
  /-- Das Verhalten geschieht im Zusammenhang mit der Beförderung der Tiere (Abs 2). -/
  befoerderung : Wertung := .offen
  /-- Die Tiere werden einem qualvollen Zustand ausgesetzt, zum Beispiel durch Unterlassen von Fütterung oder Tränke (Abs 2). -/
  qualvollerZustand : Wertung := .offen
  /-- Der qualvolle Zustand besteht längere Zeit hindurch (Abs 2). -/
  laengereZeit : Wertung := .offen
  /-- Vorsatz (Abs 1 und 3; bei Abs 2 genügt Fahrlässigkeit und der Vorsatz ist nicht verlangt). -/
  vorsatz : Wertung := .offen
  /-- Zumindest Fahrlässigkeit (Abs 2). -/
  fahrlaessig : Wertung := .offen
  /-- Mutwilliges Töten (Abs 3). -/
  mutwilligGetoetet : Wertung := .offen
  /-- Das Verhalten ist sozial adäquat (RS0096658; schließt die Rechtswidrigkeit als negatives Merkmal aus). -/
  sozialAdaequat : Wertung := .offen
  deriving Repr

/-- Abs 1 Z 1 bis 3: Tatbestand; Vorsatz (§ 7 Abs 1) ist für alle Begehungsformen verlangt, bei Z 3 zusätzlich der besondere Vorsatz (`gehetztMitVorsatz`).
    @key p222/abs1/satz1
    @key p222/abs1/z1
    @key p222/abs1/z2
    @key p222/abs1/z3 -/
def tatbestandAbs1 (s : Sachverhalt) : Wertung :=
  und (und (und s.tier (nicht s.sozialAdaequat)) s.vorsatz)
    (oder (oder s.rohMisshandelt s.unnoetigeQualen) (oder s.ausgesetztUnfaehig s.gehetztMitVorsatz))

/-- Abs 2: Beförderung mehrerer Tiere, auch fahrlässig.
    @key p222/abs2 -/
def tatbestandAbs2 (s : Sachverhalt) : Wertung :=
  und (und s.tier (nicht s.sozialAdaequat))
    (und (und s.mehrereTiere s.befoerderung) (und (und s.qualvollerZustand s.laengereZeit) s.fahrlaessig))

/-- Abs 3: mutwilliges Töten eines Wirbeltiers.
    @key p222/abs3 -/
def tatbestandAbs3 (s : Sachverhalt) : Wertung :=
  und (und (und s.wirbeltier (nicht s.sozialAdaequat)) s.vorsatz) s.mutwilligGetoetet

/-- Strafdrohung: Freiheitsstrafe bis zu zwei Jahren (24 Monate); Abs 2 und 3 „ebenso“.
    @key p222/abs1/s1 -/
def rahmen : Rahmen := ⟨24, none⟩

/-- Ergebnis: Ist kein Absatz erfüllt, kein Tatbestand; ist einer erfüllt, der Rahmen; sonst offen (feststehend schlägt offen: ein erfüllter Absatz genügt). -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  match oder (oder (tatbestandAbs1 s) (tatbestandAbs2 s)) (tatbestandAbs3 s) with
  | ja => .strafbar rahmen
  | nein => .keinTatbestand
  | offen => .offen

/-- Ein vollständig bestimmter Sachverhalt ohne Tatbestand (Ausgangspunkt der Beispiele). -/
def voll : Sachverhalt :=
  { tier := .ja, wirbeltier := .ja, rohMisshandelt := .nein, unnoetigeQualen := .nein, ausgesetztUnfaehig := .nein,
    gehetztMitVorsatz := .nein, mehrereTiere := .ja, befoerderung := .ja, qualvollerZustand := .nein, laengereZeit := .ja,
    vorsatz := .ja, fahrlaessig := .ja, mutwilligGetoetet := .nein, sozialAdaequat := .nein }

/-- Befund (Abs 1): Jede Begehungsform allein ist strafbar; ohne sie kein Tatbestand; sozialadäquates Verhalten schließt den Tatbestand aus; offene Wertungen bleiben offen. -/
theorem beispiele_abs1 :
    beurteile voll = .keinTatbestand ∧
    beurteile { voll with rohMisshandelt := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with unnoetigeQualen := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with ausgesetztUnfaehig := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with gehetztMitVorsatz := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with rohMisshandelt := .ja, sozialAdaequat := .ja } = .keinTatbestand ∧
    beurteile { voll with rohMisshandelt := .ja, tier := .nein } = .keinTatbestand ∧
    beurteile { voll with rohMisshandelt := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with rohMisshandelt := .ja, vorsatz := .offen } = .offen ∧
    beurteile { voll with rohMisshandelt := .offen } = .offen ∧
    beurteile { voll with rohMisshandelt := .ja, sozialAdaequat := .offen } = .offen ∧
    beurteile { voll with rohMisshandelt := .offen, unnoetigeQualen := .ja } = .strafbar ⟨24, none⟩ := by
  decide

/-- Befund (Abs 2): Qualvoller Zustand bei der Beförderung genügt; sozialadäquat ausgeschlossen. -/
theorem beispiele_abs2 :
    beurteile { voll with qualvollerZustand := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with qualvollerZustand := .ja, sozialAdaequat := .ja } = .keinTatbestand ∧
    beurteile { voll with qualvollerZustand := .offen } = .offen ∧
    beurteile { voll with qualvollerZustand := .ja, mehrereTiere := .nein } = .keinTatbestand ∧
    beurteile { voll with qualvollerZustand := .ja, befoerderung := .nein } = .keinTatbestand ∧
    beurteile { voll with qualvollerZustand := .ja, laengereZeit := .nein } = .keinTatbestand ∧
    beurteile { voll with qualvollerZustand := .ja, laengereZeit := .offen } = .offen ∧
    beurteile { voll with qualvollerZustand := .ja, vorsatz := .nein } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with qualvollerZustand := .ja, vorsatz := .nein, fahrlaessig := .nein } = .keinTatbestand := by
  decide

/-- Befund (Abs 3): Mutwilliges Töten nur eines Wirbeltiers; bei einem anderen Tier (zum Beispiel Insekt) kein Tatbestand dieses Absatzes. -/
theorem beispiele_abs3 :
    beurteile { voll with mutwilligGetoetet := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with mutwilligGetoetet := .ja, wirbeltier := .nein } = .keinTatbestand ∧
    beurteile { voll with mutwilligGetoetet := .ja, wirbeltier := .offen } = .offen ∧
    beurteile { voll with mutwilligGetoetet := .ja, sozialAdaequat := .ja } = .keinTatbestand ∧
    beurteile { voll with mutwilligGetoetet := .ja, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`). -/
theorem strafbarW_ausgaenge :
    Ergebnis.strafbarW .keinTatbestand = Wertung.nein ∧ Ergebnis.strafbarW (.strafbar rahmen) = Wertung.ja ∧ Ergebnis.strafbarW .offen = Wertung.offen := by
  decide

end AustrianLawLean.StGB.TierquaelereiGerichtlich
