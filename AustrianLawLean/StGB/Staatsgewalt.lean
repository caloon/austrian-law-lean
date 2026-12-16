import AustrianLawLean.StGB.Ehre

/-!
# Strafbare Handlungen gegen die Staatsgewalt (§§ 269 bis 273 StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 269 (`NOR12029818`), § 270 (`NOR40194051`), § 271 (`NOR12029820`), § 272 (`NOR12029821`), § 273 (`NOR12029822`).
Strafrahmen und Ergebnistyp sind in diesem Modul bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die Begriffe „Beamter“ (§ 74 Abs 1 Z 4) und „Behörde“ (§ 151 Abs 3) sowie die schwere Nötigung (§ 106) stehen in anderen Paketen und werden nur im Text genannt, nicht importiert.

Zitate:
* **§ 269 StGB:** „Wer eine Behörde mit Gewalt oder durch Drohung mit Gewalt und wer einen Beamten mit Gewalt oder durch gefährliche Drohung an einer Amtshandlung hindert, ist mit Freiheitsstrafe bis zu drei Jahren, im Fall einer schweren Nötigung (§ 106) jedoch mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer eine Behörde mit Gewalt oder durch Drohung mit Gewalt oder einen Beamten mit Gewalt oder durch gefährliche Drohung zu einer Amtshandlung nötigt.“ […] „Als Amtshandlung im Sinn der Abs. 1 und 2 gilt nur eine Handlung, durch die der Beamte als Organ der Hoheitsverwaltung oder der Gerichtsbarkeit eine Befehls- oder Zwangsgewalt ausübt.“ […] „Der Täter ist nach Abs. 1 nicht zu bestrafen, wenn die Behörde oder der Beamte zu der Amtshandlung ihrer Art nach nicht berechtigt ist oder die Amtshandlung gegen strafgesetzliche Vorschriften verstößt.“
* **§ 270 StGB:** „Wer einen Beamten während einer Amtshandlung (§ 269 Abs. 3) tätlich angreift, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „§ 269 Abs. 4 gilt entsprechend.“
* **§ 271 StGB:** „Wer eine Sache, die behördlich gepfändet oder in Beschlag genommen worden ist, zerstört, beschädigt, verunstaltet, unbrauchbar macht oder ganz oder zum Teil der Verstrickung entzieht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ […] „§ 269 Abs. 4 gilt entsprechend.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, die der Verstrickung entzogene Sache zurückstellt.“
* **§ 272 StGB:** „Wer ein Siegel beschädigt oder ablöst, das ein Beamter in Ausübung seines Amtes angelegt hat, um eine Sache unter Verschluß oder in Beschlag zu nehmen oder zu bezeichnen, und wer einen durch ein solches Siegel bewirkten Verschluß ganz oder zum Teil unwirksam macht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ […] „§ 269 Abs. 4 gilt entsprechend.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, bewirkt, daß die Sache ohne wesentliche Beeinträchtigung des Zweckes wieder unter Verschluß oder in Beschlag genommen wird.“
* **§ 273 StGB:** „Wer ein Schriftstück, von dem er weiß (§ 5 Abs. 3), daß es von einer Behörde zur Bekanntmachung öffentlich angeschlagen oder ausgelegt worden ist, zerstört, beschädigt, beseitigt, verändert oder den Inhalt des Schriftstücks ganz oder zum Teil unkenntlich macht und dadurch den Zweck der Bekanntmachung dieses Schriftstücks vereitelt oder beeinträchtigt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ […] „§ 269 Abs. 4 gilt entsprechend.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, bewirkt, daß der Zweck der Bekanntmachung ohne wesentliche Beeinträchtigung erreicht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 269 (82 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 270 (12, ebenfalls nur zehn), § 271 (4), § 272 (1), § 273 (0). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0095706 (Ende der Amtshandlung, Einzelfall), RS0091983 und RS0095716 (Aufsichtstätigkeit eines Justizwachebeamten als Amtshandlung, Einzelfall), RS0120379 (Gewaltbegriff bei betäubenden Mitteln, betrifft § 201), RS0092194 (§ 117 Abs 2, nicht Gegenstand dieses Moduls), RS0095917 und RS0095904 (Begriff „Angriff“ beziehungsweise Rechtslage nach § 312 StG, nicht übernommen), RS0004161 (Forderungspfandrecht, Exekutionsrecht), RS0092960 und RS0092964 nur im Verdrängungsausgang übernommen.
* **§ 269, OGH RS0094001** (`ECLI:AT:OGH0002:1977:RS0094001`, 2026-09-22): »"Gewalt" ist Entfaltung physischer Kraft in einer an sich zur Überwindung der Gegenwirkung geeigneten Intensität (hier: Losreißen vom festhaltenden Beamten).« Im Modell die Wertung `gewalt`.
* **§ 269, OGH RS0095708** (`ECLI:AT:OGH0002:1984:RS0095708`, 2026-05-19): »"Gewalt" erfordert keineswegs eine hiedurch bewirkte Verletzung, ja nicht einmal eine besonders qualifizierte Form körperlicher Kraftanwendung.« Ebenso steht im Wortlaut des Rechtssatzes, die Gewalt müsse nach den Umständen geeignet sein, die Durchführung der Amtshandlung ernstlich und in wirksamer Weise zu verhindern.
* **§ 269, OGH RS0095752** (`ECLI:AT:OGH0002:1987:RS0095752`, 2026-09-22): »Gewalt im Sinn des § 269 Abs 1 StGB wird auch durch (ungezieltes) Umsichschlagen geübt, wenn die Schläge entweder den Beamten treffen oder ihn von einer (weiteren) Annäherung abhalten.« Bloß passiver Widerstand genügt nach demselben Rechtssatz nicht.
* **§ 269, OGH RS0095890** (`ECLI:AT:OGH0002:1975:RS0095890`, 2026-05-19): »Nach § 269 Abs 4 StGB ist nur Widerstand gegen eine formell unrechtmäßige Amtshandlung zulässig; auf die materielle Gesetzmäßigkeit der Amtshandlung kommt es (grundsätzlich) nicht an.« Im Modell ist die zweite Alternative des Abs 4 („gegen strafgesetzliche Vorschriften verstößt“) die Ausnahme von diesem Grundsatz.
* **§ 269, OGH RS0095849** (`ECLI:AT:OGH0002:1977:RS0095849`, 2026-05-19): »Nur wenn der Beamte (oder die Behörde) zu der Amtshandlung ihrer Art nach überhaupt nicht berechtigt, entfällt die Strafbarkeit.« Bestätigt die erste Alternative des Abs 4.
* **§ 269, OGH RS0143747** (`ECLI:AT:OGH0002:2026:RS0143747`, 2026-05-19): »Der Einsatz unverhältnismäßiger Gewalt anlässlich einer an sich zulässigen Amtshandlung stellt per se keinen Grund der Rechtfertigung nach § 269 Abs 4 StGB dar.« Das Modell kennt keinen eigenen Rechtfertigungsgrund für unverhältnismäßige Gewalt des Beamten.
* **§ 270, OGH RS0095921** (`ECLI:AT:OGH0002:1982:RS0095921`, 2026-01-20): »§ 270 Abs 1 StGB bezeichnet keinen Erfolg des Angriffs. Darnach ist der Tatbestand schon mit dem Angriff vollendet, auch wenn ihm der Beamte ausweichen konnte.« Im Modell kein Erfolgsmerkmal.
* **§ 270, OGH RS0095909** (`ECLI:AT:OGH0002:1981:RS0095909`, 2024-09-05): »Ein tätlicher Angriff setzt eine wider den Körper des Beamten gerichtete Tätigkeit, eine unmittelbar auf diesen zielende Einwirkung voraus.« Im Modell die Wertung `taetlichAngegriffen`.
* **§ 270, OGH RS0095926** (`ECLI:AT:OGH0002:1987:RS0095926`, 1987-04-29): »§ 270 Abs 1 StGB setzt auf der subjektiven Tatseite ein wenigstens bedingtes Wollen des tätlichen Angriffes gegen einen Beamten während einer Amtshandlung voraus.« Im Modell die Wertung `vorsatz`.
* **§ 270, OGH RS0092960** (`ECLI:AT:OGH0002:1994:RS0092960`, 2023-11-23): »Hat somit der tätliche Angriff gegen eine Beamten eine Körperverletzung zur Folge, so wird § 270 StGB durch § 84 Abs 2 Z 4 StGB verdrängt.« Im Modell als Ausgang `verdraengt`; die schwere Körperverletzung selbst ist nicht modelliert.
* **§ 271, OGH RS0095931** (`ECLI:AT:OGH0002:1990:RS0095931`, 2001-12-12): »Unter einer "In-Beschlagnahme" von Sachen in der Bedeutung des § 271 StGB ist deren zwangsweise Bereitstellung zur Verfügung einer Behörde im Sinne eines solcherart begründeten öffentlich-rechtlichen Gewaltverhältnisses zu verstehen.«
* **§ 271, OGH RS0095934** (`ECLI:AT:OGH0002:1990:RS0095934`, 1990-09-20): »Durch ihre Verbringung werden Sachen nur dann der Verstrickung entzogen, wenn dadurch eine (zuvor bestandene) Verfügungsgewalt der Behörde aufgehoben wird.« Im Modell Teil der Wertung `entzogen`.
* **§ 271, OGH RS0096153** (`ECLI:AT:OGH0002:1991:RS0096153`, 1991-10-03): »Die bloße Weigerung des Verpflichteten, die in Exekution gezogenen Sachen zur Fortsetzung der Zwangsvollstreckung herauszugeben, ist weder nach § 162 noch nach § 271 StGB strafbar.« Ist eine der Handlungen des § 271 Abs 1 nicht gegeben, ist der Tatbestand nicht erfüllt (`verstrickung_blosse_weigerung`).
* **§ 272, OGH RS0091925** (`ECLI:AT:OGH0002:1982:RS0091925`, 1983-06-21): »Bedienstete der Wiener Stadtwerke (hier: - Elektrizitätswerke) sind keine Beamten im Sinne des § 74 Z 4 StGB.« Für die Beamteneigenschaft des Siegelanlegers ist das ein Einzelfall; im Modell die Wertung `beamterHatAngelegt`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 269 Abs 4 nennt nur Abs 1 („Der Täter ist nach Abs. 1 nicht zu bestrafen“). Für die Nötigung zu einer Amtshandlung (Abs 2) sagt der Text nichts; das Modell wendet die Ausnahme dort nicht an. §§ 270, 271, 272 und 273 verweisen dagegen jeweils auf Abs 4 („gilt entsprechend“).
* § 269 Abs 2 sagt „Ebenso ist zu bestrafen“; das Modell nimmt den Rahmen des Abs 1 einschließlich der Erhöhung bei schwerer Nötigung.
* § 271 Abs 3, § 272 Abs 3 und § 273 Abs 3 sprechen davon, dass die Behörde „von seinem Verschulden erfahren“ hat; was als „Erfahren“ gilt, sagt der Text nicht (Wertung).
* § 269 Abs 1 verlangt bei der Behörde „durch Drohung mit Gewalt“, beim Beamten „mit Gewalt oder durch gefährliche Drohung“; das Modell trennt beides nach dem Adressaten: Drohung mit Gewalt nur gegen die Behörde, gefährliche Drohung nur gegen den Beamten.

## Befunde

* **Rahmen (`staatsgewalt_rahmen_grenzen`):** § 269 bis drei Jahre, bei schwerer Nötigung sechs Monate bis fünf Jahre; § 270 bis zwei Jahre; §§ 271 bis 273 bis sechs Monate oder 360 Tagessätze. Alle Grenzen sind beidseitig geprüft.
* **Ausnahme des § 269 Abs 4 (`widerstand_abs4`, `widerstand_abs2_ohne_ausnahme`):** Ist die Behörde oder der Beamte zur Amtshandlung ihrer Art nach nicht berechtigt oder verstößt sie gegen strafgesetzliche Vorschriften, ist der Täter nicht zu bestrafen; das Ergebnis ist dann `nichtZuBestrafen`, nicht „kein Tatbestand“. Für Abs 2 gilt das nach dem Wortlaut nicht.
* **Amtshandlung (`amtshandlung_beide_merkmale`):** Beide Merkmale des Abs 3 sind nötig (Organ der Hoheitsverwaltung oder Gerichtsbarkeit und Befehls- oder Zwangsgewalt).
* **Tätlicher Angriff (`angriff_verdraengt_durch_84`, `angriff_abs2`):** Verdrängung durch § 84 Abs 2 Z 4 (RS0092960); Abs 4 gilt entsprechend.
* **Tätige Reue (`verstrickung_reue`, `siegel_reue`, `bekanntmachung_reue`):** Nur wenn alle drei Voraussetzungen vorliegen (freiwillig, bevor die Behörde vom Verschulden erfahren hat, und die jeweilige Wiedergutmachung), ist der Täter nicht zu bestrafen; fehlt eine (Nein), bleibt es bei der Strafbarkeit des Tatbestands.
* **Offen ist nie straflos (`widerstand_offen_nie_straflos`, `angriff_offen_nie_straflos`):** Ohne Angaben ist das Ergebnis offen.

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.
* § 269 Abs 2 hat denselben Rahmen wie Abs 1 (Wortlaut „Ebenso“).
* Ein feststehendes Strafausschlussmerkmal (Abs 4, Abs 3 der §§ 271 bis 273) schlägt einen offenen Tatbestand: Dann ist der Täter jedenfalls nicht zu bestrafen.

## Nicht modelliert

* Die Begriffe „Beamter“ (§ 74 Abs 1 Z 4) und „Behörde“ (§ 151 Abs 3) im Einzelnen, die schwere Nötigung (§ 106) und die schwere Körperverletzung (§ 84 Abs 2 Z 4): Sie sind Wertungen oder Parameter.
* Der Gewaltbegriff im Einzelnen (nur als Wertung `gewalt`), Vorsatz außer bei § 270, Versuch und Beteiligung, Strafzumessung und Tagessatzhöhe.
* Konkurrenzen (etwa mit §§ 83 bis 87, 105, 106, 162).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 269 bis 273 StGB (Widerstand gegen die Staatsgewalt, tätlicher Angriff, Verstrickungsbruch, Siegelbruch, Bekanntmachung, tätige Reue); Abs 4 nur für Abs 1; Verdrängung durch § 84 Abs 2 Z 4 | `widerstand_abs4`, `angriff_verdraengt_durch_84`, `verstrickung_reue`, `siegel_reue`

namespace AustrianLawLean.StGB.Staatsgewalt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung eines Tatbestands dieses Moduls. „Tatbestand nicht erfüllt“ ist nie „straflos“: Rechtswidrigkeit, Schuld und Strafzumessung sind nicht geprüft. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; die Strafdrohung ist dieser Rahmen. -/
  | tatbestandErfuellt (rahmen : Strafrahmen)
  /-- Der Tatbestand ist erfüllt, aber welcher Rahmen gilt, steht nicht fest. -/
  | tatbestandRahmenOffen
  /-- Der Täter ist nach dem Gesetz nicht zu bestrafen (Ausnahme oder tätige Reue), auch wenn der Tatbestand erfüllt sein kann. -/
  | nichtZuBestrafen
  /-- Eine speziellere Bestimmung geht vor. -/
  | verdraengt
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder strafbar noch straflos. -/
  | offen
  deriving DecidableEq, Repr

/-- Gemeinsame Auswertung: Tatbestand `tb`, Rahmen (falls bekannt) und ein Grund, nicht zu bestrafen (`ausschluss`).
    Kein Tatbestand ist feststehend; ein feststehender Ausschluss schlägt einen offenen Tatbestand. -/
def auswerten (tb : Wertung) (r : Option Strafrahmen) (ausschluss : Wertung) : Ergebnis :=
  match tb, ausschluss with
  | .nein, _ => .keinTatbestand
  | _, .ja => .nichtZuBestrafen
  | .ja, .nein =>
    match r with
    | some r => .tatbestandErfuellt r
    | none => .tatbestandRahmenOffen
  | _, _ => .offen

/-- § 269 Abs 3: Was als Amtshandlung gilt: eine Handlung, durch die der Beamte als Organ der Hoheitsverwaltung oder der Gerichtsbarkeit eine Befehls- oder Zwangsgewalt ausübt.
    @key p269/abs3 -/
structure AmtshandlungMerkmale where
  /-- Handelt der Beamte als Organ der Hoheitsverwaltung oder der Gerichtsbarkeit? -/
  organHoheitsverwaltungOderGerichtsbarkeit : Wertung := .offen
  /-- Übt er dabei eine Befehls- oder Zwangsgewalt aus? -/
  befehlsOderZwangsgewalt : Wertung := .offen

/-- Liegt eine Amtshandlung im Sinn des § 269 Abs 3 vor? Beide Merkmale sind nötig („nur“).
    @key p269/abs3 -/
def AmtshandlungMerkmale.vorliegt (a : AmtshandlungMerkmale) : Wertung :=
  und a.organHoheitsverwaltungOderGerichtsbarkeit a.befehlsOderZwangsgewalt

/-- **Satz (beide Merkmale nötig):** Fehlt eines (Nein), liegt keine Amtshandlung vor, auch bei offenem anderen; sind beide bejaht, liegt sie vor; ist eines offen, bleibt es offen. -/
theorem amtshandlung_beide_merkmale :
    ({ organHoheitsverwaltungOderGerichtsbarkeit := .ja, befehlsOderZwangsgewalt := .ja } : AmtshandlungMerkmale).vorliegt = .ja ∧
    ({ organHoheitsverwaltungOderGerichtsbarkeit := .nein } : AmtshandlungMerkmale).vorliegt = .nein ∧
    ({ befehlsOderZwangsgewalt := .nein } : AmtshandlungMerkmale).vorliegt = .nein ∧
    ({ organHoheitsverwaltungOderGerichtsbarkeit := .ja } : AmtshandlungMerkmale).vorliegt = .offen := by
  decide

/-- § 269 Abs 4 (und die Verweise in §§ 270 bis 273): Die Behörde oder der Beamte ist zu der Amtshandlung ihrer Art nach nicht berechtigt, oder die Amtshandlung verstößt gegen strafgesetzliche Vorschriften.
    @key p269/abs4 -/
structure Abs4Ausschluss where
  /-- Ist die Behörde oder der Beamte zu der Amtshandlung ihrer Art nach (überhaupt) nicht berechtigt (RS0095849)? -/
  ihrerArtNachNichtBerechtigt : Wertung := .offen
  /-- Verstößt die Amtshandlung gegen strafgesetzliche Vorschriften (nur dann kommt es auf die materielle Richtigkeit an, RS0095890)? -/
  verstoesstGegenStrafgesetz : Wertung := .offen

/-- Greift die Ausnahme des Abs 4? Eine der beiden Alternativen genügt.
    @key p269/abs4 -/
def Abs4Ausschluss.greift (a : Abs4Ausschluss) : Wertung :=
  oder a.ihrerArtNachNichtBerechtigt a.verstoesstGegenStrafgesetz

/-! ### § 269: Widerstand gegen die Staatsgewalt -/

/-- § 269 Abs 1: bis zu drei Jahren. -/
def rahmen269 : Strafrahmen := ⟨0, 36, none⟩

/-- § 269 Abs 1 bei schwerer Nötigung (§ 106): sechs Monate bis zu fünf Jahren. -/
def rahmen269Schwer : Strafrahmen := ⟨6, 60, none⟩

/-- Die Handlung: Abs 1 hindern, Abs 2 nötigen. -/
inductive Handlung where
  /-- Abs 1: an einer Amtshandlung hindern. -/
  | hindern
  /-- Abs 2: zu einer Amtshandlung nötigen. -/
  | noetigen
  deriving DecidableEq, Repr

/-- Der Adressat: die Behörde (Gewalt oder Drohung mit Gewalt) oder der Beamte (Gewalt oder gefährliche Drohung).
    @key p269/abs1, p269/abs2 -/
inductive Adressat where
  /-- Gegen eine Behörde: Gewalt oder Drohung mit Gewalt. -/
  | behoerde
  /-- Gegen einen Beamten: Gewalt oder gefährliche Drohung. -/
  | beamter
  deriving DecidableEq, Repr

/-- Der Rahmen nach der Frage der schweren Nötigung: ja schwerer Rahmen, nein Grundrahmen, offen unbekannt.
    @key p269/abs1 -/
def rahmenNachNoetigung : Wertung → Option Strafrahmen
  | .ja => some rahmen269Schwer
  | .nein => some rahmen269
  | .offen => none

/-- Der Widerstand gegen die Staatsgewalt.
    @key p269/abs1, p269/abs2 -/
structure Widerstand where
  /-- Abs 1 (hindern) oder Abs 2 (nötigen). -/
  handlung : Handlung
  /-- Der Adressat (Tatsache): Behörde oder Beamter. -/
  adressat : Adressat
  /-- Gewalt (Entfaltung physischer Kraft in an sich zur Überwindung der Gegenwirkung geeigneter Intensität, RS0094001). Bloß passiver Widerstand ist keine Gewalt (RS0095752). -/
  gewalt : Wertung := .offen
  /-- Nur gegen die Behörde: Drohung mit Gewalt? -/
  drohungMitGewalt : Wertung := .offen
  /-- Nur gegen den Beamten: gefährliche Drohung? -/
  gefaehrlicheDrohung : Wertung := .offen
  /-- Wird die Behörde oder der Beamte dadurch an einer Amtshandlung gehindert (Abs 1) beziehungsweise zu einer Amtshandlung genötigt (Abs 2)? -/
  hindertOderNoetigt : Wertung := .offen
  /-- Die Amtshandlung nach Abs 3. -/
  amtshandlung : AmtshandlungMerkmale := {}
  /-- Liegen die Voraussetzungen der schweren Nötigung (§ 106) vor (Abs 1 letzter Halbsatz)? -/
  schwereNoetigung : Wertung := .offen
  /-- Die Ausnahme des Abs 4. -/
  ausnahme : Abs4Ausschluss := {}

/-- Der Tatbestand: (Gewalt oder Drohung), Hindern oder Nötigen, Amtshandlung nach Abs 3.
    @key p269/abs1, p269/abs2, p269/abs3 -/
def Widerstand.tatbestand (w : Widerstand) : Wertung :=
  und (oder w.gewalt (match w.adressat with | .behoerde => w.drohungMitGewalt | .beamter => w.gefaehrlicheDrohung)) (und w.hindertOderNoetigt w.amtshandlung.vorliegt)

/-- Prüfung des § 269: Der Rahmen kommt aus der Frage der schweren Nötigung (auch für Abs 2: „Ebenso“); die Ausnahme des Abs 4 gilt nur für Abs 1 (Wortlaut „nach Abs. 1“).
    @key p269/abs1, p269/abs2, p269/abs4 -/
def Widerstand.beurteile (w : Widerstand) : Ergebnis :=
  auswerten w.tatbestand (rahmenNachNoetigung w.schwereNoetigung)
    (match w.handlung with
     | .hindern => w.ausnahme.greift
     | .noetigen => .nein)

/-- Beispiel: Gewalt, Hinderung und Amtshandlung bejaht, schwere Nötigung und Ausnahme verneint. -/
def musterWiderstand (h : Handlung) (a : Adressat := .beamter) : Widerstand :=
  { handlung := h, adressat := a, gewalt := .ja, hindertOderNoetigt := .ja,
    amtshandlung := { organHoheitsverwaltungOderGerichtsbarkeit := .ja, befehlsOderZwangsgewalt := .ja },
    schwereNoetigung := .nein, ausnahme := { ihrerArtNachNichtBerechtigt := .nein, verstoesstGegenStrafgesetz := .nein } }

/-- **Satz (Rahmen beidseitig):** § 269: drei Jahre, ein Monat mehr nicht; schwere Nötigung: Untergrenze sechs Monate (fünf liegen darunter), Obergrenze fünf Jahre; keine Geldstrafe. -/
theorem staatsgewalt_rahmen_grenzen :
    rahmen269.zulaessig 36 = true ∧ rahmen269.zulaessig 37 = false ∧ rahmen269.geldstrafeZulaessig 1 = false ∧
    rahmen269Schwer.zulaessig 6 = true ∧ rahmen269Schwer.zulaessig 5 = false ∧
    rahmen269Schwer.zulaessig 60 = true ∧ rahmen269Schwer.zulaessig 61 = false := by
  decide

/-- **Satz (Grunddelikt und schwere Nötigung):** Sind alle Merkmale bejaht, gilt der Rahmen nach der Frage der schweren Nötigung. -/
theorem widerstand_rahmen :
    (musterWiderstand .hindern).beurteile = .tatbestandErfuellt rahmen269 ∧
    { musterWiderstand .hindern with schwereNoetigung := .ja }.beurteile = .tatbestandErfuellt rahmen269Schwer ∧
    { musterWiderstand .hindern with schwereNoetigung := .offen }.beurteile = .tatbestandRahmenOffen := by
  decide

/-- **Satz (Drohung genügt statt Gewalt):** Gewalt oder Drohung, und zwar gegen die Behörde Drohung mit Gewalt, gegen den Beamten gefährliche Drohung (die jeweils andere genügt nicht); fehlen beide (Nein), kein Tatbestand. -/
theorem widerstand_gewalt_oder_drohung :
    { musterWiderstand .hindern with gewalt := .nein, gefaehrlicheDrohung := .ja }.beurteile = .tatbestandErfuellt rahmen269 ∧
    { musterWiderstand .hindern with gewalt := .nein, gefaehrlicheDrohung := .nein }.beurteile = .keinTatbestand ∧
    { musterWiderstand .hindern .behoerde with gewalt := .nein, drohungMitGewalt := .ja }.beurteile = .tatbestandErfuellt rahmen269 ∧
    { musterWiderstand .hindern .behoerde with gewalt := .nein, drohungMitGewalt := .nein }.beurteile = .keinTatbestand ∧
    { musterWiderstand .hindern .behoerde with gewalt := .nein, drohungMitGewalt := .nein, gefaehrlicheDrohung := .ja }.beurteile = .keinTatbestand ∧
    { musterWiderstand .hindern with gewalt := .nein, drohungMitGewalt := .ja, gefaehrlicheDrohung := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Ausnahme des Abs 4):** Bei Abs 1 genügt jede der beiden Alternativen für „nicht zu bestrafen“, auch bei erfülltem Tatbestand; ist die Ausnahme offen, bleibt das Ergebnis offen. -/
theorem widerstand_abs4 :
    { musterWiderstand .hindern with ausnahme := { ihrerArtNachNichtBerechtigt := .ja } }.beurteile = .nichtZuBestrafen ∧
    { musterWiderstand .hindern with ausnahme := { verstoesstGegenStrafgesetz := .ja } }.beurteile = .nichtZuBestrafen ∧
    { musterWiderstand .hindern with ausnahme := {} }.beurteile = .offen := by
  decide

/-- **Satz (Abs 2 ohne Ausnahme):** Nach dem Wortlaut („nach Abs. 1“) gilt Abs 4 nicht für die Nötigung zu einer Amtshandlung. -/
theorem widerstand_abs2_ohne_ausnahme :
    { musterWiderstand .noetigen with ausnahme := { ihrerArtNachNichtBerechtigt := .ja } }.beurteile = .tatbestandErfuellt rahmen269 := by
  decide

/-- **Satz (Nein schlägt Offen; offen ist nicht straflos):** Ohne Amtshandlung ist der Tatbestand nicht erfüllt, auch wenn alles andere offen ist; ohne Angaben bleibt das Ergebnis offen. -/
theorem widerstand_offen_nie_straflos :
    ({ handlung := .hindern, adressat := .beamter, amtshandlung := { organHoheitsverwaltungOderGerichtsbarkeit := .nein } } : Widerstand).beurteile = .keinTatbestand ∧
    ({ handlung := .hindern, adressat := .beamter } : Widerstand).beurteile = .offen := by
  decide

/-! ### § 270: Tätlicher Angriff auf einen Beamten -/

/-- § 270 Abs 1: bis zu zwei Jahren. -/
def rahmen270 : Strafrahmen := ⟨0, 24, none⟩

/-- Der tätliche Angriff auf einen Beamten.
    @key p270/abs1, p270/abs2 -/
structure TaetlicherAngriff where
  /-- Ist der Angegriffene ein Beamter? -/
  beamter : Wertung := .offen
  /-- Geschieht der Angriff während einer Amtshandlung (§ 269 Abs 3)? -/
  waehrendAmtshandlung : AmtshandlungMerkmale := {}
  /-- Ein tätlicher Angriff: eine wider den Körper des Beamten gerichtete, unmittelbar auf diesen zielende Einwirkung (RS0095909); ein Erfolg ist nicht nötig (RS0095921). -/
  taetlichAngegriffen : Wertung := .offen
  /-- Wenigstens bedingtes Wollen des tätlichen Angriffs während einer Amtshandlung (RS0095926). -/
  vorsatz : Wertung := .offen
  /-- Abs 2: die Ausnahme des § 269 Abs 4. -/
  ausnahme : Abs4Ausschluss := {}
  /-- RS0092960: Hat der Angriff eine schwere Körperverletzung (§ 84 Abs 2 Z 4) zur Folge? Dann wird § 270 verdrängt. -/
  schwereKoerperverletzungAnBeamten : Wertung := .offen

/-- Der Tatbestand des Abs 1.
    @key p270/abs1 -/
def TaetlicherAngriff.tatbestand (a : TaetlicherAngriff) : Wertung :=
  und (und a.beamter a.waehrendAmtshandlung.vorliegt) (und a.taetlichAngegriffen a.vorsatz)

/-- Prüfung des § 270 samt Ausnahme (Abs 2) und Verdrängung (RS0092960). Ein verdrängter Tatbestand bleibt verdrängt; steht ein nicht erfüllter Tatbestand fest, bleibt es dabei.
    @key p270/abs1, p270/abs2 -/
def TaetlicherAngriff.beurteile (a : TaetlicherAngriff) : Ergebnis :=
  match auswerten a.tatbestand (some rahmen270) a.ausnahme.greift, a.schwereKoerperverletzungAnBeamten with
  | .keinTatbestand, _ => .keinTatbestand
  | .nichtZuBestrafen, _ => .nichtZuBestrafen
  | _, .ja => .verdraengt
  | e, .nein => e
  | _, .offen => .offen

/-- Beispiel: alle Merkmale bejaht, Ausnahme und Verdrängung verneint. -/
def musterAngriff : TaetlicherAngriff :=
  { beamter := .ja, waehrendAmtshandlung := { organHoheitsverwaltungOderGerichtsbarkeit := .ja, befehlsOderZwangsgewalt := .ja },
    taetlichAngegriffen := .ja, vorsatz := .ja,
    ausnahme := { ihrerArtNachNichtBerechtigt := .nein, verstoesstGegenStrafgesetz := .nein },
    schwereKoerperverletzungAnBeamten := .nein }

/-- **Satz (Rahmen beidseitig):** Zwei Jahre liegen im Rahmen, ein Monat mehr nicht. -/
theorem angriff_rahmen_grenzen :
    rahmen270.zulaessig 24 = true ∧ rahmen270.zulaessig 25 = false ∧ rahmen270.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Vollendung ohne Erfolg):** Der Tatbestand ist mit dem Angriff erfüllt (RS0095921); ohne Vorsatz oder ohne tätlichen Angriff nicht. -/
theorem angriff_merkmale :
    musterAngriff.beurteile = .tatbestandErfuellt rahmen270 ∧
    { musterAngriff with vorsatz := .nein }.beurteile = .keinTatbestand ∧
    { musterAngriff with taetlichAngegriffen := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Abs 2):** § 269 Abs 4 gilt entsprechend: Ist der Beamte zur Amtshandlung ihrer Art nach nicht berechtigt, ist der Täter nicht zu bestrafen. -/
theorem angriff_abs2 :
    { musterAngriff with ausnahme := { ihrerArtNachNichtBerechtigt := .ja } }.beurteile = .nichtZuBestrafen := by
  decide

/-- **Satz (Verdrängung durch § 84 Abs 2 Z 4):** Folgt aus dem Angriff eine schwere Körperverletzung, wird § 270 verdrängt; ein nicht erfüllter Tatbestand bleibt nicht erfüllt, ein offener Befund bleibt offen. -/
theorem angriff_verdraengt_durch_84 :
    { musterAngriff with schwereKoerperverletzungAnBeamten := .ja }.beurteile = .verdraengt ∧
    { musterAngriff with schwereKoerperverletzungAnBeamten := .ja, vorsatz := .nein }.beurteile = .keinTatbestand ∧
    { musterAngriff with schwereKoerperverletzungAnBeamten := .offen }.beurteile = .offen := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem angriff_offen_nie_straflos : ({} : TaetlicherAngriff).beurteile = .offen := by decide

/-! ### §§ 271 bis 273: Verstrickungsbruch, Siegelbruch, Verletzung behördlicher Bekanntmachungen -/

/-- §§ 271, 272, 273 Abs 1: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen271bis273 : Strafrahmen := ⟨0, 6, some 360⟩

/-- Die Voraussetzungen der tätigen Reue in den Abs 3 der §§ 271 bis 273: freiwillig, bevor die Behörde (§ 151 Abs 3) von seinem Verschulden erfahren hat, und die jeweilige Wiedergutmachung. -/
structure TaetigeReue where
  /-- Freiwillig? -/
  freiwillig : Wertung := .offen
  /-- Bevor die Behörde von seinem Verschulden erfahren hat? -/
  vorKenntnisDerBehoerde : Wertung := .offen
  /-- Die Wiedergutmachung: Rückstellung der Sache (§ 271), Sache ohne wesentliche Beeinträchtigung des Zweckes wieder unter Verschluss oder in Beschlag (§ 272), Zweck der Bekanntmachung ohne wesentliche Beeinträchtigung erreicht (§ 273). -/
  wiedergutmachung : Wertung := .offen

/-- Liegt die tätige Reue vor? Alle drei Voraussetzungen sind nötig. -/
def TaetigeReue.vorliegt (r : TaetigeReue) : Wertung :=
  und r.freiwillig (und r.vorKenntnisDerBehoerde r.wiedergutmachung)

/-- Der Verstrickungsbruch.
    @key p271/abs1, p271/abs2, p271/abs3 -/
structure Verstrickungsbruch where
  /-- Ist die Sache behördlich gepfändet oder in Beschlag genommen (RS0095931)? -/
  verstrickt : Wertung := .offen
  /-- Zerstört, beschädigt, verunstaltet oder macht der Täter sie unbrauchbar oder entzieht er sie ganz oder zum Teil der Verstrickung (Entziehen durch Verbringen nur, wenn die Verfügungsgewalt der Behörde aufgehoben wird, RS0095934; bloße Weigerung, sie herauszugeben, genügt nicht, RS0096153)? -/
  entzogen : Wertung := .offen
  /-- Abs 2: die Ausnahme des § 269 Abs 4. -/
  ausnahme : Abs4Ausschluss := {}
  /-- Abs 3: tätige Reue. -/
  reue : TaetigeReue := {}

/-- Prüfung des § 271: Ausnahme (Abs 2) oder tätige Reue (Abs 3) heben die Strafbarkeit auf.
    @key p271/abs1, p271/abs2, p271/abs3 -/
def Verstrickungsbruch.beurteile (v : Verstrickungsbruch) : Ergebnis :=
  auswerten (und v.verstrickt v.entzogen) (some rahmen271bis273) (oder v.ausnahme.greift v.reue.vorliegt)

/-- Der Siegelbruch.
    @key p272/abs1, p272/abs2, p272/abs3 -/
structure Siegelbruch where
  /-- Hat ein Beamter in Ausübung seines Amtes das Siegel angelegt, um eine Sache unter Verschluss oder in Beschlag zu nehmen oder zu bezeichnen? -/
  beamterHatAngelegt : Wertung := .offen
  /-- Beschädigt oder löst der Täter das Siegel ab oder macht er einen durch ein solches Siegel bewirkten Verschluss ganz oder zum Teil unwirksam? -/
  beschaedigtOderUnwirksam : Wertung := .offen
  /-- Abs 2: die Ausnahme des § 269 Abs 4. -/
  ausnahme : Abs4Ausschluss := {}
  /-- Abs 3: tätige Reue. -/
  reue : TaetigeReue := {}

/-- Prüfung des § 272.
    @key p272/abs1, p272/abs2, p272/abs3 -/
def Siegelbruch.beurteile (s : Siegelbruch) : Ergebnis :=
  auswerten (und s.beamterHatAngelegt s.beschaedigtOderUnwirksam) (some rahmen271bis273) (oder s.ausnahme.greift s.reue.vorliegt)

/-- Die Verletzung behördlicher Bekanntmachungen.
    @key p273/abs1, p273/abs2, p273/abs3 -/
structure Bekanntmachung where
  /-- Weiß der Täter (§ 5 Abs 3), dass das Schriftstück von einer Behörde zur Bekanntmachung öffentlich angeschlagen oder ausgelegt worden ist? -/
  weissAngeschlagen : Wertung := .offen
  /-- Zerstört, beschädigt, beseitigt, verändert oder macht der Täter den Inhalt ganz oder zum Teil unkenntlich? -/
  handlung : Wertung := .offen
  /-- Wird dadurch der Zweck der Bekanntmachung vereitelt oder beeinträchtigt? -/
  zweckVereitelt : Wertung := .offen
  /-- Abs 2: die Ausnahme des § 269 Abs 4. -/
  ausnahme : Abs4Ausschluss := {}
  /-- Abs 3: tätige Reue. -/
  reue : TaetigeReue := {}

/-- Prüfung des § 273.
    @key p273/abs1, p273/abs2, p273/abs3 -/
def Bekanntmachung.beurteile (b : Bekanntmachung) : Ergebnis :=
  auswerten (und b.weissAngeschlagen (und b.handlung b.zweckVereitelt)) (some rahmen271bis273) (oder b.ausnahme.greift b.reue.vorliegt)

/-- Beispiel: Reue liegt nicht vor, Ausnahme nicht gegeben. -/
def keineReue : TaetigeReue := { freiwillig := .nein }

/-- Beispiel: keine Ausnahme nach Abs 4. -/
def keineAusnahme : Abs4Ausschluss := { ihrerArtNachNichtBerechtigt := .nein, verstoesstGegenStrafgesetz := .nein }

/-- Beispiel: alle Voraussetzungen der Reue. -/
def vollReue : TaetigeReue := { freiwillig := .ja, vorKenntnisDerBehoerde := .ja, wiedergutmachung := .ja }

/-- **Satz (Rahmen beidseitig):** Sechs Monate und 360 Tagessätze liegen im Rahmen, ein Monat und ein Tagessatz mehr nicht. -/
theorem verstrickung_rahmen_grenzen :
    rahmen271bis273.zulaessig 6 = true ∧ rahmen271bis273.zulaessig 7 = false ∧
    rahmen271bis273.geldstrafeZulaessig 360 = true ∧ rahmen271bis273.geldstrafeZulaessig 361 = false := by
  decide

/-- **Satz (tätige Reue, § 271 Abs 3):** Ohne Reue und Ausnahme gilt der Rahmen; mit voller Reue ist der Täter nicht zu bestrafen; fehlt auch nur eine Voraussetzung (Nein), bleibt es bei der Strafbarkeit. -/
theorem verstrickung_reue :
    ({ verstrickt := .ja, entzogen := .ja, ausnahme := keineAusnahme, reue := keineReue } : Verstrickungsbruch).beurteile
      = .tatbestandErfuellt rahmen271bis273 ∧
    ({ verstrickt := .ja, entzogen := .ja, ausnahme := keineAusnahme, reue := vollReue } : Verstrickungsbruch).beurteile
      = .nichtZuBestrafen ∧
    ({ verstrickt := .ja, entzogen := .ja, ausnahme := keineAusnahme,
       reue := { vollReue with vorKenntnisDerBehoerde := .nein } } : Verstrickungsbruch).beurteile
      = .tatbestandErfuellt rahmen271bis273 := by
  decide

/-- **Satz (bloße Weigerung, RS0096153):** Entzieht der Täter die Sache nicht der Verstrickung (Nein), ist § 271 nicht erfüllt. -/
theorem verstrickung_blosse_weigerung :
    ({ verstrickt := .ja, entzogen := .nein } : Verstrickungsbruch).beurteile = .keinTatbestand := by
  decide

/-- **Satz (Ausnahme, Abs 2):** Auch bei § 271 greift § 269 Abs 4. -/
theorem verstrickung_ausnahme :
    ({ verstrickt := .ja, entzogen := .ja, ausnahme := { ihrerArtNachNichtBerechtigt := .ja } } : Verstrickungsbruch).beurteile
      = .nichtZuBestrafen := by
  decide

/-- **Satz (Siegelbruch, tätige Reue und Ausnahme):** Wie bei § 271; ohne Siegel eines Beamten kein Tatbestand. -/
theorem siegel_reue :
    ({ beamterHatAngelegt := .ja, beschaedigtOderUnwirksam := .ja, ausnahme := keineAusnahme, reue := keineReue } : Siegelbruch).beurteile
      = .tatbestandErfuellt rahmen271bis273 ∧
    ({ beamterHatAngelegt := .ja, beschaedigtOderUnwirksam := .ja, ausnahme := keineAusnahme, reue := vollReue } : Siegelbruch).beurteile
      = .nichtZuBestrafen ∧
    ({ beamterHatAngelegt := .ja, beschaedigtOderUnwirksam := .ja, ausnahme := { verstoesstGegenStrafgesetz := .ja } } : Siegelbruch).beurteile
      = .nichtZuBestrafen ∧
    ({ beamterHatAngelegt := .nein, beschaedigtOderUnwirksam := .ja } : Siegelbruch).beurteile = .keinTatbestand := by
  decide

/-- **Satz (Bekanntmachung, tätige Reue und Ausnahme):** Wie bei § 271; ohne Vereitelung oder Beeinträchtigung des Zwecks kein Tatbestand. -/
theorem bekanntmachung_reue :
    ({ weissAngeschlagen := .ja, handlung := .ja, zweckVereitelt := .ja, ausnahme := keineAusnahme, reue := keineReue } : Bekanntmachung).beurteile
      = .tatbestandErfuellt rahmen271bis273 ∧
    ({ weissAngeschlagen := .ja, handlung := .ja, zweckVereitelt := .ja, ausnahme := keineAusnahme, reue := vollReue } : Bekanntmachung).beurteile
      = .nichtZuBestrafen ∧
    ({ weissAngeschlagen := .ja, handlung := .ja, zweckVereitelt := .ja, ausnahme := { ihrerArtNachNichtBerechtigt := .ja } } : Bekanntmachung).beurteile
      = .nichtZuBestrafen ∧
    ({ weissAngeschlagen := .ja, handlung := .ja, zweckVereitelt := .nein } : Bekanntmachung).beurteile = .keinTatbestand := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis jeweils offen. -/
theorem staatsgewalt_ohne_angaben_offen :
    ({} : Verstrickungsbruch).beurteile = .offen ∧ ({} : Siegelbruch).beurteile = .offen ∧
    ({} : Bekanntmachung).beurteile = .offen := by
  decide

/-- **Satz (weitere Fälle):** Ist der Angegriffene kein Beamter (Nein), ist § 270 nicht erfüllt, auch wenn die übrigen Merkmale bejaht sind. -/
theorem staatsgewalt_weitere_faelle :
    { musterAngriff with beamter := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem staatsgewalt_untergrenzen :
    rahmen269.zulaessig 0 = true ∧
    rahmen269Schwer.zulaessig 6 = true ∧
    rahmen269Schwer.zulaessig 5 = false ∧
    rahmen270.zulaessig 0 = true ∧
    rahmen271bis273.zulaessig 0 = true := by
  decide

end AustrianLawLean.StGB.Staatsgewalt
