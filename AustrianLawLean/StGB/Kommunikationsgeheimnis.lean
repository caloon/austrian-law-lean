import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Briefgeheimnis, Computersystem und Telekommunikation (§§ 118, 118a, 119, 119a StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 118 (`NOR40093004`), § 118a (`NOR40254197`), § 119 (`NOR40254198`), § 119a (`NOR40254199`).

Der Fünfte Abschnitt (Verletzungen der Privatsphäre und bestimmter Berufsgeheimnisse) beginnt mit den Delikten gegen das Brief- und Kommunikationsgeheimnis: Öffnen und Unterdrücken von Briefen (§ 118), widerrechtlicher Zugriff auf ein
Computersystem (§ 118a), Verletzung des Telekommunikationsgeheimnisses (§ 119) und missbräuchliches Abfangen von Daten (§ 119a). Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom
**Strafrahmen** (Daten mit beidseitigen Grenzen) und von der **Verfolgbarkeit** (Verlangen oder Ermächtigung des Verletzten). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur:
Tatbestand erfüllt, dieser Rahmen ist anzuwenden. Die Verweise auf den Allgemeinen Teil (§ 12 Beteiligung, § 74 Abs 1 Z 11 kritische Infrastruktur) sind Eingaben des Aufrufers.

Zitate:
* **§ 118 Abs 1 StGB:** „Wer einen nicht zu seiner Kenntnisnahme bestimmten verschlossenen Brief oder ein anderes solches Schriftstück öffnet, ist mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“
* **§ 118 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer, um sich oder einem anderen Unbefugten Kenntnis vom Inhalt eines nicht zu seiner Kenntnisnahme bestimmten Schriftstücks zu verschaffen, 1. ein verschlossenes Behältnis, in dem sich ein solches Schriftstück befindet, öffnet oder 2. ein technisches Mittel anwendet, um seinen Zweck ohne Öffnen des Verschlusses des Schriftstücks oder des Behältnisses (Z. 1) zu erreichen.“
* **§ 118 Abs 3 StGB:** „Ebenso ist zu bestrafen, wer einen Brief oder ein anderes Schriftstück (Abs. 1) vor Kenntnisnahme durch den Empfänger unterschlägt oder sonst unterdrückt.“
* **§ 118 Abs 4 StGB:** „Der Täter ist nur auf Verlangen des Verletzten zu verfolgen. Wird die Tat jedoch von einem Beamten in Ausübung seines Amtes oder unter Ausnützung der ihm durch seine Amtstätigkeit gebotenen Gelegenheit begangen, so hat die Staatsanwaltschaft den Täter mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 118a Abs 1 StGB:** „Wer sich zu einem Computersystem, über das er nicht oder nicht allein verfügen darf, oder zu einem Teil eines solchen durch Überwindung einer spezifischen Sicherheitsvorkehrung im Computersystem in der Absicht Zugang verschafft, 1. sich oder einem anderen Unbefugten Kenntnis von personenbezogenen Daten zu verschaffen, deren Kenntnis schutzwürdige Geheimhaltungsinteressen des Betroffenen verletzt, oder 2. einem anderen durch die Verwendung von im System gespeicherten und nicht für ihn bestimmten Daten, deren Kenntnis er sich verschafft, oder durch die Verwendung des Computersystems einen Nachteil zuzufügen, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 118a Abs 2 StGB:** „Wer die Tat in Bezug auf ein Computersystem, das ein wesentlicher Bestandteil der kritischen Infrastruktur (§ 74 Abs. 1 Z 11) ist, begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 118a Abs 3 StGB:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 118a Abs 4 StGB:** „Wer die Tat nach Abs. 1 im Rahmen einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe bis zu drei Jahren, wer die Tat nach Abs. 2 im Rahmen einer kriminellen Vereinigung begeht, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 119 Abs 1 StGB:** „Wer in der Absicht, sich oder einem anderen Unbefugten vom Inhalt einer im Wege einer Telekommunikation oder eines Computersystems übermittelten und nicht für ihn bestimmten Nachricht Kenntnis zu verschaffen, eine Vorrichtung, die an der Telekommunikationsanlage oder an dem Computersystem angebracht oder sonst empfangsbereit gemacht wurde, benützt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 119 Abs 2 StGB:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 119a Abs 1 StGB:** „Wer in der Absicht, sich oder einem anderen Unbefugten von im Wege eines Computersystems übermittelten und nicht für ihn bestimmten Daten Kenntnis zu verschaffen und dadurch, dass er die Daten selbst benützt, einem anderen, für den sie nicht bestimmt sind, zugänglich macht oder veröffentlicht, sich oder einem anderen einen Vermögensvorteil zuzuwenden oder einem anderen einen Nachteil zuzufügen, eine Vorrichtung, die an dem Computersystem angebracht oder sonst empfangsbereit gemacht wurde, benützt oder die elektromagnetische Abstrahlung eines Computersystems auffängt, ist, wenn die Tat nicht nach § 119 mit Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 119a Abs 2 StGB:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 118 (1 Treffer, 1 gelesen), § 118a (0 Treffer), § 119 (2 Treffer, 2 gelesen), § 119a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 118, OGH RS0075387** (`ECLI:AT:OGH0002:1990:RS0075387`, 9ObA181/90; Bsw5826/03; 2012-05-22): »Durch das Briefgeheimnis werden Absender und Adressat gegen die Öffnung eines verschlossenen Briefes durch Behörden (Artikel 8 Abs 2 MRK sowie Artikel 10 StGG) oder Dritte (§ 118 Abs 1 StGB) geschützt; das Briefgeheimnis hindert daher nicht den Adressaten des Briefes, diesen zu öffnen und Dritten zugänglich zu machen. Bei einem vom Adressaten im Prozeß (Zivilprozeß) vorgelegten Brief handelt es sich daher keineswegs um ein in unzulässiger Weise beschafftes Beweismittel.« Das trägt, dass der Adressat den Brief öffnen darf: Das Briefgeheimnis schützt Absender und Adressat gegen das Öffnen durch Dritte; im Modell ist der Brief dem Täter dann „zu seiner Kenntnisnahme bestimmt“ (Feld `zurKenntnisnahmeBestimmt`).
* **§ 119, OGH RS0126825** (`ECLI:AT:OGH0002:2011:RS0126825`, 15Os172/10y (15Os173/10w); 2011-04-13): »§ 119 StGB stellt ausdrücklich nur auf Inhaltsdaten ab, weshalb eine Gleichsetzung des Geheimnisumfangs der § 119 StGB und § 93 TKG 2003 unzutreffend ist.« Das trägt das Feld `inhaltsdaten`: § 119 erfasst nur den Inhalt der Nachricht, nicht Verkehrsdaten.

Zu RS0104581 (zu § 119, aber ein Rechtssatz des deutschen Bundesverfassungsgerichts über das gesprochene Wort am Diensttelefon): nicht modelliert, weil er deutsches Verfassungsrecht betrifft.

## Spannungen

* **Brief und Schriftstück (§ 118 Abs 1 und Abs 3):** Abs 3 verweist auf „Brief oder ein anderes Schriftstück (Abs. 1)“; Abs 1 nennt dabei nur verschlossene Schriftstücke. Das Modell verlangt die Verschlossenheit im Abs 3 nicht (Feld `verschlossen` wirkt nur in Abs 1); ob das gewollt ist, sagt der Wortlaut nicht, ein Rechtssatz liegt nicht vor.
* **Subsidiaritätsklauseln (§ 119a):** „wenn die Tat nicht nach § 119 mit Strafe bedroht ist“: Das Modell fragt, ob § 119 erfüllt ist (nicht, ob eine Strafe tatsächlich verhängt würde).

## Befunde

* **§ 118: drei Wege, ein Rahmen (`beurteile118_ausgaenge`):** Öffnen (Abs 1), Öffnen eines Behältnisses oder technisches Mittel in der Absicht (Abs 2) und Unterschlagen oder Unterdrücken (Abs 3) haben alle bis zu drei Monate oder 180 Tagessätze.
* **§ 118a: Rahmen je nach Stufe (`rahmen118a_grenzen`, `beurteile118a_ausgaenge`):** Abs 1 bis zwei Jahre, Abs 2 (kritische Infrastruktur) und Abs 4 erster Fall bis drei Jahre, Abs 4 zweiter Fall sechs Monate bis fünf Jahre. Nur der letzte ist ein Verbrechen (§ 17 Abs 1).
* **§ 119a tritt hinter § 119 zurück (`abs119a_verdraengt`, `abs119a_verdraengt_auch_offen`):** Ist § 119 erfüllt, ist das Ergebnis `verdraengt`, nie `keinTatbestand`; steht das fest, auch bei offenem Tatbestand des § 119a (feststehend schlägt offen).
* **Ohne Ermächtigung oder Verlangen keine Verfolgung (`verfolgbarkeit118_ausgaenge`, `ermaechtigung_ausgaenge`):** Ein Prozesshindernis, das den Tatbestand nicht berührt; bei Beamten im Amt (§ 118 Abs 4 Satz 2) kommt es auf die Ermächtigung statt des Verlangens an.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (verschlossen, zur Kenntnisnahme bestimmt, spezifische Sicherheitsvorkehrung, Absicht, Nachteil, Vermögensvorteil, kritische Infrastruktur), sind Wertungen des Aufrufers; die Mitgliedschaft in einer kriminellen Vereinigung ist eine Tatsache.

## Nicht modelliert

* Die Begriffe Telekommunikation, Computersystem und personenbezogene Daten (DSG), Rechtswidrigkeit und Schuld, Konkurrenz, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 118a, 119, 119a StGB, OGH RS0075387, RS0126825, RS0104581 | `rahmen118a_grenzen`, `rahmen_deliktsart`, `verfolgbarkeit118_ausgaenge`, `ermaechtigung_ausgaenge`, `beurteile118_ausgaenge`, `adressat_darf_oeffnen`

namespace AustrianLawLean.StGB.Kommunikationsgeheimnis

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  /-- Die Tat ist nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht, und die Subsidiaritätsklausel des Paragraphen greift; er ist nicht anzuwenden. Nie „straflos“. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- § 118 Abs 1 bis 3: bis zu drei Monaten oder bis zu 180 Tagessätzen.
    @key p118/abs1 @key p118/abs2/satz1 @key p118/abs3 -/
def rahmen118 : Strafrahmen := ⟨0, 3, some 180⟩

/-- § 118a Abs 1: bis zu zwei Jahren.
    @key p118a/abs1/s1 -/
def rahmen118aAbs1 : Strafrahmen := ⟨0, 24, none⟩

/-- § 118a Abs 2 und Abs 4 erster Fall: bis zu drei Jahren.
    @key p118a/abs2 -/
def rahmen118aAbs2 : Strafrahmen := ⟨0, 36, none⟩

/-- § 118a Abs 4 zweiter Fall: sechs Monate bis fünf Jahre.
    @key p118a/abs4 -/
def rahmen118aVereinigung : Strafrahmen := ⟨6, 60, none⟩

/-- § 119 und § 119a: bis zu zwei Jahren.
    @key p119/abs1 @key p119a/abs1 -/
def rahmen119 : Strafrahmen := ⟨0, 24, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat noch einen Tagessatz darüber; Geldstrafe gibt es nur nach § 118; der Rahmen mit Vereinigung beginnt bei sechs Monaten. -/
theorem rahmen118a_grenzen :
    rahmen118.zulaessig 3 = true ∧ rahmen118.zulaessig 4 = false ∧ rahmen118.geldstrafeZulaessig 180 = true ∧ rahmen118.geldstrafeZulaessig 181 = false ∧
    rahmen118aAbs1.zulaessig 24 = true ∧ rahmen118aAbs1.zulaessig 25 = false ∧ rahmen118aAbs2.zulaessig 36 = true ∧ rahmen118aAbs2.zulaessig 37 = false ∧
    rahmen118aVereinigung.zulaessig 5 = false ∧ rahmen118aVereinigung.zulaessig 6 = true ∧ rahmen118aVereinigung.zulaessig 60 = true ∧ rahmen118aVereinigung.zulaessig 61 = false ∧
    rahmen119.zulaessig 24 = true ∧ rahmen119.zulaessig 25 = false ∧ rahmen118aAbs1.geldstrafeZulaessig 1 = false ∧ rahmen119.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen118.zulaessig 0 = true ∧ rahmen118aAbs1.zulaessig 0 = true ∧ rahmen118aAbs2.zulaessig 0 = true ∧ rahmen119.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Nur der Rahmen sechs Monate bis fünf Jahre (§ 118a Abs 4 zweiter Fall) ist ein Verbrechen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen118) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen118aAbs1) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen118aAbs2) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen118aVereinigung) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen119) = .vergehen := by
  decide

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- Die Verfolgbarkeit: Verlangen oder Ermächtigung des Verletzten. -/
inductive Verfolgbarkeit where
  /-- Das Verlangen oder die Ermächtigung liegt vor (feststehend): Die Tat ist zu verfolgen. -/
  | verfolgbar
  /-- Es fehlt (feststehend): Die Tat ist nicht zu verfolgen. Das sagt nichts über den Tatbestand. -/
  | nichtVerfolgbar
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Verfolgbarkeit aus einer Wertung (Verlangen oder Ermächtigung vorhanden). -/
def verfolgbarAus : Wertung → Verfolgbarkeit
  | .ja => .verfolgbar
  | .nein => .nichtVerfolgbar
  | .offen => .offen

/-- § 118a Abs 3, § 119 Abs 2, § 119a Abs 2: nur mit Ermächtigung des Verletzten.
    @key p118a/abs3 @key p119/abs2 @key p119a/abs2 -/
def ermaechtigung (vorhanden : Wertung) : Verfolgbarkeit := verfolgbarAus vorhanden

/-- § 118 Abs 4: nur auf Verlangen des Verletzten; bei einem Beamten, der in Ausübung des Amtes oder unter Ausnützung der Amtsgelegenheit handelt, mit Ermächtigung des Verletzten. Ist offen, ob der Täter in dieser Eigenschaft handelt,
    ist die Verfolgbarkeit nur dann entschieden, wenn Verlangen und Ermächtigung gleich ausfallen.
    @key p118/abs4/satz1 @key p118/abs4/satz2 -/
def verfolgbarkeit118 (verlangen ermaechtigungVerletzter beamterImAmt : Wertung) : Verfolgbarkeit :=
  match beamterImAmt with
  | .ja => verfolgbarAus ermaechtigungVerletzter
  | .nein => verfolgbarAus verlangen
  | .offen => if verlangen = ermaechtigungVerletzter then verfolgbarAus verlangen else .offen

/-- Befund (Verfolgbarkeit): Verlangen und Ermächtigung, ja, nein, offen; bei Beamten zählt die Ermächtigung. -/
theorem verfolgbarkeit118_ausgaenge :
    verfolgbarkeit118 .ja .nein .nein = .verfolgbar ∧ verfolgbarkeit118 .nein .ja .nein = .nichtVerfolgbar ∧ verfolgbarkeit118 .offen .ja .nein = .offen ∧
    verfolgbarkeit118 .nein .ja .ja = .verfolgbar ∧ verfolgbarkeit118 .ja .nein .ja = .nichtVerfolgbar ∧ verfolgbarkeit118 .ja .ja .offen = .verfolgbar ∧
    verfolgbarkeit118 .ja .nein .offen = .offen := by
  decide

/-- Befund (Ermächtigung): ja, nein, offen. -/
theorem ermaechtigung_ausgaenge :
    ermaechtigung .ja = .verfolgbar ∧ ermaechtigung .nein = .nichtVerfolgbar ∧ ermaechtigung .offen = .offen := by
  decide

/-! ## § 118: Briefgeheimnis -/

/-- Der Sachverhalt für § 118. -/
structure Brief where
  /-- Das Schriftstück ist ein Brief oder ein anderes Schriftstück (Wertung). -/
  schriftstueck : Wertung := .offen
  /-- Das Schriftstück ist verschlossen (Wertung; Abs 1). -/
  verschlossen : Wertung := .offen
  /-- Das Schriftstück ist dem Täter zur Kenntnisnahme bestimmt (Wertung; RS0075387). -/
  zurKenntnisnahmeBestimmt : Wertung := .offen
  /-- Abs 1: Der Täter öffnet das Schriftstück (Wertung). -/
  oeffnet : Wertung := .offen
  /-- Abs 2: Der Täter handelt, um sich oder einem anderen Unbefugten Kenntnis vom Inhalt zu verschaffen (Wertung). -/
  absichtKenntnis : Wertung := .offen
  /-- Abs 2 Z 1: Der Täter öffnet ein verschlossenes Behältnis (Wertung). -/
  oeffnetBehaeltnis : Wertung := .offen
  /-- Abs 2 Z 2: Der Täter wendet ein technisches Mittel an, um sein Ziel ohne Öffnen des Verschlusses zu erreichen (Wertung). -/
  technischesMittel : Wertung := .offen
  /-- Abs 3: Der Täter unterschlägt oder unterdrückt das Schriftstück vor Kenntnisnahme durch den Empfänger (Wertung). -/
  unterdrueckt : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- § 118 Abs 1: Öffnen eines nicht zur Kenntnisnahme bestimmten verschlossenen Schriftstücks.
    @key p118/abs1 -/
def tatbestandAbs1 (s : Brief) : Wertung :=
  und (und s.schriftstueck s.verschlossen) (und (nicht s.zurKenntnisnahmeBestimmt) s.oeffnet)

/-- § 118 Abs 2: Absicht der Kenntnisverschaffung, und Öffnen des Behältnisses (Z 1) oder technisches Mittel (Z 2).
    @key p118/abs2/satz1 @key p118/abs2/z1 @key p118/abs2/z2 -/
def tatbestandAbs2 (s : Brief) : Wertung :=
  und (und s.schriftstueck (nicht s.zurKenntnisnahmeBestimmt)) (und s.absichtKenntnis (oder s.oeffnetBehaeltnis s.technischesMittel))

/-- § 118 Abs 3: Unterschlagen oder Unterdrücken vor Kenntnisnahme durch den Empfänger.
    @key p118/abs3 -/
def tatbestandAbs3 (s : Brief) : Wertung := und s.schriftstueck s.unterdrueckt

/-- § 118: einer der drei Wege, vorsätzlich; ein Rahmen. -/
def tatbestand118 (s : Brief) : Wertung := und (oder (oder (tatbestandAbs1 s) (tatbestandAbs2 s)) (tatbestandAbs3 s)) s.vorsatz

/-- § 118 mit seinem Rahmen. -/
def beurteile118 (s : Brief) : Ergebnis :=
  match tatbestand118 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen118

/-- Ein Sachverhalt, in dem § 118 Abs 1 voll erfüllt ist (Beispiel). -/
def voll118 : Brief :=
  { schriftstueck := .ja, verschlossen := .ja, zurKenntnisnahmeBestimmt := .nein, oeffnet := .ja, absichtKenntnis := .nein,
    oeffnetBehaeltnis := .nein, technischesMittel := .nein, unterdrueckt := .nein, vorsatz := .ja }

/-- Das Beispiel `voll118` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll118_entschieden :
    voll118.schriftstueck ≠ .offen ∧ voll118.verschlossen ≠ .offen ∧ voll118.zurKenntnisnahmeBestimmt ≠ .offen ∧ voll118.oeffnet ≠ .offen ∧ voll118.absichtKenntnis ≠ .offen ∧ voll118.oeffnetBehaeltnis ≠ .offen ∧ voll118.technischesMittel ≠ .offen ∧ voll118.unterdrueckt ≠ .offen ∧ voll118.vorsatz ≠ .offen := by
  decide

/-- Befund (§ 118, alle Ausgänge): Abs 1, Abs 2 mit Behältnis oder technischem Mittel und Abs 3 haben denselben Rahmen; dem Täter zur Kenntnisnahme bestimmt, nicht verschlossen (Abs 1), ohne Vorsatz oder ohne Handlung: kein Tatbestand;
    offene Wertungen: `offen`. -/
theorem beurteile118_ausgaenge :
    beurteile118 voll118 = .strafbar rahmen118 ∧
    beurteile118 { voll118 with oeffnet := .nein, absichtKenntnis := .ja, oeffnetBehaeltnis := .ja } = .strafbar rahmen118 ∧
    beurteile118 { voll118 with oeffnet := .nein, absichtKenntnis := .ja, technischesMittel := .ja } = .strafbar rahmen118 ∧
    beurteile118 { voll118 with oeffnet := .nein, absichtKenntnis := .nein, technischesMittel := .ja } = .keinTatbestand ∧
    beurteile118 { voll118 with oeffnet := .nein, unterdrueckt := .ja } = .strafbar rahmen118 ∧
    beurteile118 { voll118 with oeffnet := .nein, unterdrueckt := .ja, verschlossen := .nein } = .strafbar rahmen118 ∧
    beurteile118 { voll118 with zurKenntnisnahmeBestimmt := .ja } = .keinTatbestand ∧
    beurteile118 { voll118 with verschlossen := .nein } = .keinTatbestand ∧
    beurteile118 { voll118 with oeffnet := .nein } = .keinTatbestand ∧
    beurteile118 { voll118 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile118 { voll118 with schriftstueck := .nein } = .keinTatbestand ∧
    beurteile118 { voll118 with oeffnet := .offen } = .offen ∧
    beurteile118 { voll118 with verschlossen := .offen } = .offen ∧
    beurteile118 { voll118 with zurKenntnisnahmeBestimmt := .offen } = .offen ∧
    beurteile118 { voll118 with vorsatz := .offen } = .offen := by
  decide

/-- Hilfssatz: Ein verneintes linkes Glied macht das Kleene-„und“ zu `nein`, gleich wie das rechte ausfällt. -/
theorem und_nein_links (a : Wertung) : und .nein a = .nein := by
  cases a <;> rfl

/-- **Satz (RS0075387):** Ist das Schriftstück dem Täter zur Kenntnisnahme bestimmt und wird es nicht unterdrückt, ist § 118 nicht erfüllt. -/
theorem adressat_darf_oeffnen (s : Brief) (h : s.zurKenntnisnahmeBestimmt = .ja) (h2 : s.unterdrueckt = .nein) :
    beurteile118 s = .keinTatbestand := by
  have hn : nicht s.zurKenntnisnahmeBestimmt = .nein := by simp [h, nicht]
  have a1 : tatbestandAbs1 s = .nein := by
    unfold tatbestandAbs1
    rw [hn, und_nein_links, und_nein_rechts]
  have a2 : tatbestandAbs2 s = .nein := by
    unfold tatbestandAbs2
    rw [hn, und_nein_rechts, und_nein_links]
  have a3 : tatbestandAbs3 s = .nein := by
    unfold tatbestandAbs3
    rw [h2, und_nein_rechts]
  have a4 : oder (oder .nein .nein) .nein = .nein := rfl
  unfold beurteile118 tatbestand118
  rw [a1, a2, a3, a4, und_nein_links]

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 118 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_vorsatz_kein_tatbestand118 (s : Brief) (h : s.vorsatz = .nein) : beurteile118 s = .keinTatbestand := by
  unfold beurteile118 tatbestand118
  simp [h, und_nein_rechts]

/-! ## § 118a: Widerrechtlicher Zugriff auf ein Computersystem -/

/-- Der Sachverhalt für § 118a. -/
structure Zugriff where
  /-- Der Täter darf über das Computersystem nicht oder nicht allein verfügen (Wertung). -/
  nichtVerfuegungsberechtigt : Wertung := .offen
  /-- Der Täter verschafft sich Zugang durch Überwindung einer spezifischen Sicherheitsvorkehrung im Computersystem (Wertung). -/
  ueberwindetSicherheitsvorkehrung : Wertung := .offen
  /-- Z 1: Absicht, sich oder einem anderen Unbefugten Kenntnis von personenbezogenen Daten zu verschaffen, deren Kenntnis schutzwürdige Geheimhaltungsinteressen verletzt (Wertung). -/
  absichtPersonenbezogeneDaten : Wertung := .offen
  /-- Z 2: Absicht, einem anderen durch Verwendung der Daten oder des Systems einen Nachteil zuzufügen (Wertung). -/
  absichtNachteil : Wertung := .offen
  /-- Abs 2: Das Computersystem ist wesentlicher Bestandteil der kritischen Infrastruktur (§ 74 Abs 1 Z 11; Wertung). -/
  kritischeInfrastruktur : Wertung := .offen
  /-- Abs 4: Der Täter handelt im Rahmen einer kriminellen Vereinigung (Tatsache). -/
  imRahmenKrimVereinigung : Bool
  deriving Repr

/-- § 118a Abs 1: Zugang zu einem Computersystem, über das der Täter nicht verfügen darf, durch Überwindung einer Sicherheitsvorkehrung, in der Absicht nach Z 1 oder Z 2 (Kleene-„und“ mit „oder“).
    @key p118a/abs1/satz1 @key p118a/abs1/z1 @key p118a/abs1/z2 -/
def tatbestand118a (s : Zugriff) : Wertung :=
  und (und s.nichtVerfuegungsberechtigt s.ueberwindetSicherheitsvorkehrung) (oder s.absichtPersonenbezogeneDaten s.absichtNachteil)

/-- § 118a mit den vier Stufen: Abs 1 zwei Jahre, Abs 2 (kritische Infrastruktur) drei Jahre, Abs 4 (Vereinigung): Abs 1 drei Jahre, Abs 2 sechs Monate bis fünf Jahre. Ist offen, ob die kritische Infrastruktur betroffen ist, ist der Rahmen offen.
    @key p118a/abs2 @key p118a/abs4 -/
def beurteile118a (s : Zugriff) : Ergebnis :=
  match tatbestand118a s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match s.kritischeInfrastruktur with
    | .ja => if s.imRahmenKrimVereinigung then .strafbar rahmen118aVereinigung else .strafbar rahmen118aAbs2
    | .nein => if s.imRahmenKrimVereinigung then .strafbar rahmen118aAbs2 else .strafbar rahmen118aAbs1
    | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 118a Abs 1 voll erfüllt ist (Beispiel). -/
def voll118a : Zugriff :=
  { nichtVerfuegungsberechtigt := .ja, ueberwindetSicherheitsvorkehrung := .ja, absichtPersonenbezogeneDaten := .ja, absichtNachteil := .nein,
    kritischeInfrastruktur := .nein, imRahmenKrimVereinigung := false }

/-- Das Beispiel `voll118a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll118a_entschieden :
    voll118a.nichtVerfuegungsberechtigt ≠ .offen ∧ voll118a.ueberwindetSicherheitsvorkehrung ≠ .offen ∧ voll118a.absichtPersonenbezogeneDaten ≠ .offen ∧ voll118a.absichtNachteil ≠ .offen ∧ voll118a.kritischeInfrastruktur ≠ .offen := by
  decide

/-- Befund (§ 118a, alle Ausgänge): vier Rahmenstufen; eine der beiden Absichten genügt; ohne Überwindung, mit Verfügungsberechtigung oder ohne Absicht: kein Tatbestand; offene Wertungen: `offen`, offene kritische Infrastruktur: `rahmenOffen`. -/
theorem beurteile118a_ausgaenge :
    beurteile118a voll118a = .strafbar rahmen118aAbs1 ∧
    beurteile118a { voll118a with absichtPersonenbezogeneDaten := .nein, absichtNachteil := .ja } = .strafbar rahmen118aAbs1 ∧
    beurteile118a { voll118a with kritischeInfrastruktur := .ja } = .strafbar rahmen118aAbs2 ∧
    beurteile118a { voll118a with imRahmenKrimVereinigung := true } = .strafbar rahmen118aAbs2 ∧
    beurteile118a { voll118a with kritischeInfrastruktur := .ja, imRahmenKrimVereinigung := true } = .strafbar rahmen118aVereinigung ∧
    beurteile118a { voll118a with kritischeInfrastruktur := .offen } = .rahmenOffen ∧
    beurteile118a { voll118a with nichtVerfuegungsberechtigt := .nein } = .keinTatbestand ∧
    beurteile118a { voll118a with ueberwindetSicherheitsvorkehrung := .nein } = .keinTatbestand ∧
    beurteile118a { voll118a with absichtPersonenbezogeneDaten := .nein } = .keinTatbestand ∧
    beurteile118a { voll118a with ueberwindetSicherheitsvorkehrung := .offen } = .offen ∧
    beurteile118a { voll118a with nichtVerfuegungsberechtigt := .offen } = .offen ∧
    beurteile118a { voll118a with absichtPersonenbezogeneDaten := .offen } = .offen ∧
    beurteile118a { voll118a with absichtPersonenbezogeneDaten := .offen, absichtNachteil := .ja } = .strafbar rahmen118aAbs1 := by
  decide

/-- **Satz (Stufen steigen nie):** Die Vereinigung erhöht den Rahmen nie unter den ohne sie geltenden: Ist der Tatbestand erfüllt und die kritische Infrastruktur entschieden, ist der Rahmen mit Vereinigung nie der niedrigere der beiden. Hier: Mit Vereinigung gilt mindestens die Höchststrafe von drei Jahren. -/
theorem vereinigung_mindestens_drei_jahre (s : Zugriff) (h : s.imRahmenKrimVereinigung = true) (ht : tatbestand118a s = .ja) (hk : s.kritischeInfrastruktur ≠ .offen) :
    ∃ r, beurteile118a s = .strafbar r ∧ 36 ≤ r.bisMonaten := by
  unfold beurteile118a
  rw [ht]
  cases hk' : s.kritischeInfrastruktur <;> simp_all [rahmen118aVereinigung, rahmen118aAbs2]

/-! ## § 119: Verletzung des Telekommunikationsgeheimnisses -/

/-- Der Sachverhalt für § 119. -/
structure Telekommunikation where
  /-- Die Nachricht wird im Wege einer Telekommunikation oder eines Computersystems übermittelt (Wertung). -/
  uebermittelt : Wertung := .offen
  /-- Die Nachricht ist dem Täter nicht bestimmt (Wertung). -/
  nichtFuerTaeterBestimmt : Wertung := .offen
  /-- Es geht um den Inhalt der Nachricht, nicht um Verkehrsdaten (Wertung; RS0126825). -/
  inhaltsdaten : Wertung := .offen
  /-- Der Täter handelt in der Absicht, sich oder einem anderen Unbefugten vom Inhalt Kenntnis zu verschaffen (Wertung). -/
  absichtKenntnis : Wertung := .offen
  /-- Der Täter benützt eine Vorrichtung, die an der Anlage oder dem Computersystem angebracht oder sonst empfangsbereit gemacht wurde (Wertung). -/
  benuetztVorrichtung : Wertung := .offen
  deriving Repr

/-- § 119 Abs 1 (Kleene-„und“).
    @key p119/abs1 -/
def tatbestand119 (s : Telekommunikation) : Wertung :=
  und (und s.uebermittelt (und s.nichtFuerTaeterBestimmt s.inhaltsdaten)) (und s.absichtKenntnis s.benuetztVorrichtung)

/-- § 119 mit seinem Rahmen. -/
def beurteile119 (s : Telekommunikation) : Ergebnis :=
  match tatbestand119 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen119

/-- Ein Sachverhalt, in dem § 119 voll erfüllt ist (Beispiel). -/
def voll119 : Telekommunikation :=
  { uebermittelt := .ja, nichtFuerTaeterBestimmt := .ja, inhaltsdaten := .ja, absichtKenntnis := .ja, benuetztVorrichtung := .ja }

/-- Das Beispiel `voll119` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll119_entschieden :
    voll119.uebermittelt ≠ .offen ∧ voll119.nichtFuerTaeterBestimmt ≠ .offen ∧ voll119.inhaltsdaten ≠ .offen ∧ voll119.absichtKenntnis ≠ .offen ∧ voll119.benuetztVorrichtung ≠ .offen := by
  decide

/-- Befund (§ 119, alle Ausgänge): bis zwei Jahre; ohne Übermittlung, für den Täter bestimmt, nur Verkehrsdaten, ohne Absicht oder ohne Vorrichtung: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile119_ausgaenge :
    beurteile119 voll119 = .strafbar rahmen119 ∧
    beurteile119 { voll119 with uebermittelt := .nein } = .keinTatbestand ∧
    beurteile119 { voll119 with nichtFuerTaeterBestimmt := .nein } = .keinTatbestand ∧
    beurteile119 { voll119 with inhaltsdaten := .nein } = .keinTatbestand ∧
    beurteile119 { voll119 with absichtKenntnis := .nein } = .keinTatbestand ∧
    beurteile119 { voll119 with benuetztVorrichtung := .nein } = .keinTatbestand ∧
    beurteile119 { voll119 with uebermittelt := .offen } = .offen ∧
    beurteile119 { voll119 with nichtFuerTaeterBestimmt := .offen } = .offen ∧
    beurteile119 { voll119 with inhaltsdaten := .offen } = .offen ∧
    beurteile119 { voll119 with absichtKenntnis := .offen } = .offen ∧
    beurteile119 { voll119 with benuetztVorrichtung := .offen } = .offen := by
  decide

/-- **Satz (RS0126825):** Betrifft die Handlung keinen Inhalt der Nachricht, ist § 119 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem nur_verkehrsdaten_kein_tatbestand119 (s : Telekommunikation) (h : s.inhaltsdaten = .nein) : beurteile119 s = .keinTatbestand := by
  unfold beurteile119 tatbestand119
  simp [h, und]
  cases s.uebermittelt <;> cases s.nichtFuerTaeterBestimmt <;> simp

/-! ## § 119a: Missbräuchliches Abfangen von Daten -/

/-- Der Sachverhalt für § 119a. -/
structure Abfangen where
  /-- Die Daten werden im Wege eines Computersystems übermittelt und sind dem Täter nicht bestimmt (Wertung). -/
  datenNichtFuerTaeterBestimmt : Wertung := .offen
  /-- Absicht, sich oder einem anderen Unbefugten von den Daten Kenntnis zu verschaffen (Wertung). -/
  absichtKenntnis : Wertung := .offen
  /-- Weitere Absicht: durch Benützen, Zugänglichmachen oder Veröffentlichen der Daten sich oder einem anderen einen Vermögensvorteil zuzuwenden oder einem anderen einen Nachteil zuzufügen (Wertung). -/
  absichtVorteilOderNachteil : Wertung := .offen
  /-- Der Täter benützt eine Vorrichtung am Computersystem oder fängt die elektromagnetische Abstrahlung auf (Wertung). -/
  benuetztVorrichtungOderStrahlung : Wertung := .offen
  /-- Die Tat ist nach § 119 mit Strafe bedroht (Wertung; Subsidiarität). -/
  tatNach119 : Wertung := .offen
  deriving Repr

/-- § 119a Abs 1 (ohne die Subsidiarität; Kleene-„und“).
    @key p119a/abs1 -/
def tatbestand119a (s : Abfangen) : Wertung :=
  und (und s.datenNichtFuerTaeterBestimmt s.absichtKenntnis) (und s.absichtVorteilOderNachteil s.benuetztVorrichtungOderStrahlung)

/-- § 119a mit Subsidiarität gegenüber § 119: Ist die Tat nach § 119 mit Strafe bedroht, ist das Ergebnis `verdraengt`, nicht `keinTatbestand`; steht das fest, auch bei offenem Tatbestand (feststehend schlägt offen). -/
def beurteile119a (s : Abfangen) : Ergebnis :=
  match tatbestand119a s, s.tatNach119 with
  | .nein, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | .offen, _ => .offen
  | .ja, .offen => .offen
  | .ja, .nein => .strafbar rahmen119

/-- Ein Sachverhalt, in dem § 119a voll erfüllt ist (Beispiel). -/
def voll119a : Abfangen :=
  { datenNichtFuerTaeterBestimmt := .ja, absichtKenntnis := .ja, absichtVorteilOderNachteil := .ja, benuetztVorrichtungOderStrahlung := .ja, tatNach119 := .nein }

/-- Das Beispiel `voll119a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll119a_entschieden :
    voll119a.datenNichtFuerTaeterBestimmt ≠ .offen ∧ voll119a.absichtKenntnis ≠ .offen ∧ voll119a.absichtVorteilOderNachteil ≠ .offen ∧ voll119a.benuetztVorrichtungOderStrahlung ≠ .offen ∧ voll119a.tatNach119 ≠ .offen := by
  decide

/-- Befund (§ 119a, alle Ausgänge): bis zwei Jahre; ist die Tat nach § 119 strafbar: `verdraengt`; ohne zweite Absicht, ohne Kenntnisabsicht, ohne Vorrichtung: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile119a_ausgaenge :
    beurteile119a voll119a = .strafbar rahmen119 ∧
    beurteile119a { voll119a with tatNach119 := .ja } = .verdraengt ∧
    beurteile119a { voll119a with tatNach119 := .offen } = .offen ∧
    beurteile119a { voll119a with tatNach119 := .ja, absichtKenntnis := .offen } = .verdraengt ∧
    beurteile119a { voll119a with tatNach119 := .ja, absichtKenntnis := .nein } = .keinTatbestand ∧
    beurteile119a { voll119a with tatNach119 := .offen, absichtKenntnis := .offen } = .offen ∧
    beurteile119a { voll119a with tatNach119 := .nein, absichtKenntnis := .offen } = .offen ∧
    beurteile119a { voll119a with datenNichtFuerTaeterBestimmt := .nein } = .keinTatbestand ∧
    beurteile119a { voll119a with absichtKenntnis := .nein } = .keinTatbestand ∧
    beurteile119a { voll119a with absichtVorteilOderNachteil := .nein } = .keinTatbestand ∧
    beurteile119a { voll119a with benuetztVorrichtungOderStrahlung := .nein } = .keinTatbestand ∧
    beurteile119a { voll119a with absichtVorteilOderNachteil := .offen } = .offen ∧
    beurteile119a { voll119a with benuetztVorrichtungOderStrahlung := .offen } = .offen ∧
    beurteile119a { voll119a with absichtKenntnis := .offen } = .offen ∧
    beurteile119a { voll119a with datenNichtFuerTaeterBestimmt := .offen } = .offen := by
  decide

/-- **Satz (Subsidiarität ist nie „straflos“):** Ist § 119a erfüllt und die Tat nach § 119 strafbar, ist das Ergebnis `verdraengt`. -/
theorem abs119a_verdraengt (s : Abfangen) (ht : tatbestand119a s = .ja) (h : s.tatNach119 = .ja) : beurteile119a s = .verdraengt := by
  unfold beurteile119a
  rw [ht, h]

/-- **Satz (feststehend schlägt offen):** Steht fest, dass die Tat nach § 119 mit Strafe bedroht ist, und ist § 119a nicht feststehend verneint, ist das Ergebnis `verdraengt`, auch wenn der Tatbestand offen ist. -/
theorem abs119a_verdraengt_auch_offen (s : Abfangen) (ht : tatbestand119a s ≠ .nein) (h : s.tatNach119 = .ja) : beurteile119a s = .verdraengt := by
  unfold beurteile119a
  rw [h]
  cases hg : tatbestand119a s <;> simp_all

end AustrianLawLean.StGB.Kommunikationsgeheimnis
