import AustrianLawLean.Grundlagen.Wertung

/-!
# Sachenrecht: Begriff der Sache, Tiere, Staats-, Gemeinde- und Privatgut (§§ 285–290 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweyter Theil „Von dem Sachenrechte“, „Von Sachen und ihrer rechtlichen Eintheilung“: § 285 (`NOR12018010`), § 285a (`NOR12018011`), § 286 (`NOR12018012`), § 287 (`NOR12018013`), § 288 (`NOR12019252`), § 289 (`NOR12018014`), § 290 (`NOR12018015`). Die weitere Einteilung der Sachen (§§ 291 ff) steht in `SachenBeweglichkeit` und `SachenSchaetzung`, die dinglichen Rechte und der Besitz in `DinglicheRechteBesitz`; Eigentum, Erwerb und Schutz des Eigentums (ab § 353) liegen außerhalb. Zum Eigentum siehe `Eigentum`.

Zitate:
* **§ 285 ABGB:** „Alles, was von der Person unterschieden ist, und zum Gebrauche der Menschen dient, wird im rechtlichen Sinne eine Sache genannt.“
* **§ 285a ABGB:** „Tiere sind keine Sachen; sie werden durch besondere Gesetze geschützt. Die für Sachen geltenden Vorschriften sind auf Tiere nur insoweit anzuwenden, als keine abweichenden Regelungen bestehen.“
* **§ 286 ABGB:** „Die Sachen in dem Staatsgebiethe sind entweder ein Staats- oder ein Privat-Gut. Das Letztere gehört einzelnen oder moralischen Personen, kleinern Gesellschaften, oder ganzen Gemeinden.“
* **§ 287 ABGB:** „Sachen, welche allen Mitgliedern des Staates zur Zueignung überlassen sind, heißen freystehende Sachen. Jenen, die ihnen nur zum Gebrauche verstattet werden, als: Landstraßen, Ströme, Flüsse, Seehäfen und Meeresufer, heißen ein allgemeines oder öffentliches Gut. Was zur Bedeckung der Staatsbedürfnisse bestimmt ist, als: das Münz- oder Post- und andere Regalien, Kammergüter-, Berg- und Salzwerke, Steuern und Zölle, wird das Staatsvermögen genannt.“
* **§ 288 ABGB:** „Auf gleiche Weise machen die Sachen, welche nach der Landesverfassung zum Gebrauche eines jeden Mitgliedes einer Gemeinde dienen, das Gemeindegut; diejenigen aber, deren Einkünfte zur Bestreitung der Gemeindeauslagen bestimmt sind, das Gemeindevermögen aus.“
* **§ 289 ABGB:** „Auch dasjenige Vermögen des Landesfürsten, welches er nicht als Oberhaupt des Staates besitzt, wird als ein Privat-Gut betrachtet.“
* **§ 290 ABGB:** „Die in diesem Privat-Rechte enthaltenen Vorschriften über die Art, wie Sachen rechtmäßig erworben, erhalten und auf Andere übertragen werden können, sind in der Regel auch von den Verwaltern der Staats- und Gemeindegüter, oder des Staats- und Gemeindevermögens zu beobachten. Die in Hinsicht auf die Verwaltung und den Gebrauch dieser Güter sich beziehenden Abweichungen und besondern Vorschriften sind in dem Staatsrechte und in den politischen Verordnungen enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 285 (28 Treffer), § 287 (63), § 288 (32): je die ersten zehn gelesen; § 285a (6 Treffer) und § 290 (8): alle gelesen; § 286 und § 289: 0 Treffer. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 285a, OGH RS0009750** (`ECLI:AT:OGH0002:1992:RS0009750`, 8 Ob 590/91, 10. 12. 1992): »Ein Tier (hier ein Hund) ist in Ermangelung einer abweichenden Sonderregelung von den Gewährleistungsregeln voll betroffen.« **RS0106812** (`ECLI:AT:OGH0002:1996:RS0106812`, 1 Ob 2351/96h): »Vom Begriff des Sachschadens, der nach § 1320 ABGB zu ersetzen ist, sind auch die gemäß § 1320 ABGB zu ersetzenden "Tierschäden" umfaßt.« Beide bestätigen den zweiten Satz des Paragraphen (Sachvorschriften, soweit keine abweichende Regelung besteht), nicht eine Auslegung über ihn hinaus. **RS0015104**: Verwahrung von Tieren (Verwahrer, Beweislast, Entgeltanspruch); nicht modelliert.
* **§ 285, OGH RS0135238** (`ECLI:AT:OGH0002:2024:RS0135238`): »Stammzellen werden durch das Lösen der Verbindung zum Körper zu Sachen, die im Eigentum des ursprünglichen Trägers stehen.« Der Rechtssatz betrifft Stammzellen; die Übertragung auf andere Körperteile ist hier eine Analogie (`istSache285`, Feld `mitKoerperVerbunden`). **RS0123733** (`ECLI:AT:OGH0002:2008:RS0123733`): »Ein Gebäude fällt unter den weiten Sachbegriff des § 285 ABGB«. **RS0009737** (`ECLI:AT:OGH0002:1990:RS0009737`): Jede Urkunde, auch eine Abschrift oder Fotokopie, sei eine selbstständige körperliche Sache im Sinne der §§ 285, 292, an der Eigentum erworben werden kann. **RS0009728** (`ECLI:AT:OGH0002:1980:RS0009728`): »Im Sachenrecht herrscht Typenzwang. Aus dem Gesetz ergibt sich eine geschlossene Zahl von dinglichen Rechten.« (zum Spannungsverhältnis siehe `DinglicheRechteBesitz`). Weitere gelesene Rechtssätze zu Grabstätten und Leichnam (RS0009719, RS0009735, RS0009730, RS0009713, RS0009756), Aussonderungsrechten (RS0009743) und der Körperspende (RS0128681): nicht modelliert.
* **§§ 287, 288, OGH RS0111847** (`ECLI:AT:OGH0002:1999:RS0111847`): »Privatrechtliche Verfügungen über öffentliches Gut, die den Gemeingebrauch beeinträchtigen, setzen die Aufhebung der Widmung zum Gemeingebrauch voraus.« Die Aufhebung könne »nur durch einen der Widmung entgegengesetzten Akt, vornehmlich durch ein Gesetz oder durch die Erklärung der zuständigen Verwaltungsbehörde geschehen«; eine privatrechtliche Erklärung des Eigentümers komme nicht in Frage (`verfuegung287`). **RS0009785** (`ECLI:AT:OGH0002:1958:RS0009785`): »Voraussetzung des Erwerbes eines Privatrechtes durch Ersitzung an einem öffentlichen Weg ist, dass der Erwerber die Benützung in anderer Weise ausgeübt hat, als sie durch jedermann im Rahmen des Gemeingebrauches ausgeübt werden konnte.« (`ersitzung287`). **RS0009807** (`ECLI:AT:OGH0002:1959:RS0009807`): »Eigentumserwerb an öffentlichem Gut ist auch durch Ersitzung möglich.« **RS0009781**: Der Gemeingebrauch sei »eine Art öffentlich-rechtlicher Dienstbarkeit«, der Eigentümer behalte »lediglich die rechtliche Verfügungsbefugnis über die Sache ohne tatsächliche Sachherrschaft«. **RS0009784**: Stillschweigende Widmung eines privaten Weges zum Gemeingebrauch sei möglich, dazu brauche es ein dringendes Verkehrsbedürfnis. Weitere gelesene Rechtssätze zu Grundstücksverzeichnis (RS0009779, RS0049639), Eigentumsfreiheitsklage (RS0009787, RS0009767), Anliegerrechten (RS0009804) und Sondergebrauch (RS0009814): nicht modelliert.
* **§ 290, OGH RS0009799** (`ECLI:AT:OGH0002:1978:RS0009799`): »Das Verhältnis der Gebietskörperschaften zu den ihnen gehörigen, obwohl dem allgemeinen Gebrauch dienenden, Sachen ist privatrechtlicher Natur.« **RS0009809**: Als Verwalterin des öffentlichen Gutes habe die Gemeinde die sich aus dem Eigentum ergebenden privatrechtlichen Verpflichtungen wahrzunehmen; gegen sie könnten nachbarrechtliche Ausgleichsansprüche gestellt werden. **RS0009824**: Die Länder seien kraft Art 15 Abs 9 B-VG zu Bestimmungen über die Zurücknahme oder Änderung der Gebrauchsgestattung an öffentlichem Gut ermächtigt. Weitere (RS0009803, RS0009813, RS0009184): nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 285 sagt „Alles, was von der Person unterschieden ist, und zum Gebrauche der Menschen dient“. Ob ein mit dem Körper verbundener Teil „von der Person unterschieden“ ist, sagt der Wortlaut nicht; RS0135238 sagt für Stammzellen, dass sie erst mit dem Lösen der Verbindung zu Sachen werden. Das Modell überträgt das auf alle Körperteile (Analogie, Annahme) und führt „zum Gebrauche der Menschen dient“ als Wertung (`Gegenstand285`).
* § 285a sagt „Tiere sind keine Sachen“ und ordnet zugleich die Anwendung der Sachvorschriften an, soweit keine abweichenden Regelungen bestehen. Ein Tier erfüllt den Wortlaut des § 285 und ist doch nach § 285a keine Sache; das Modell lässt § 285a vorgehen (`tier_keine_sache285a`) und trennt davon die Frage, ob Sachvorschriften auf das Tier anzuwenden sind (`sachvorschriftAnwendbar285a`). Was eine „abweichende Regelung“ ist, sagt der Wortlaut nicht; das Modell nimmt es als Tatsache.
* § 286 teilt die Sachen in „Staats- oder Privat-Gut“ und rechnet zum Privatgut ausdrücklich „ganzen Gemeinden“; § 287 nennt dagegen das „Staatsvermögen“ und § 288 „Gemeindegut“ und „Gemeindevermögen“ als eigene Arten. Wie sich „Staats-Gut“ (§ 286) zu „Staatsvermögen“ (§ 287) und das Gemeindegut zum „Privat-Gut“ der Gemeinden verhält, sagt der Wortlaut nicht; das Modell führt nur die Einteilung der §§ 287 und 288 nach der Widmung (`gutsart287`) und trifft keine Aussage zum Verhältnis zu § 286.
* § 290 sagt, die Vorschriften des Privatrechts über Erwerb, Erhaltung und Übertragung seien „in der Regel“ auch von den Verwaltern der Staats- und Gemeindegüter zu beobachten. Was die Ausnahmen sind, nennt der Wortlaut nicht (er verweist auf das Staatsrecht und die politischen Verordnungen). Das Modell führt die Ausnahme als Tatsache und lässt „offen“, wenn sie vorliegt (`privatrechtAnwendbar290`).

## Befunde

* **§ 285 und § 285a: Ein Gegenstand ist Sache, wenn er von der Person unterschieden ist (nicht die Person selbst, nicht ein mit dem Körper verbundener Teil) und zum Gebrauch der Menschen dient (`istSache285_gdw`, `person_nie_sache285`); ein Tier ist nie Sache, auch wenn der Gegenstand die Merkmale des § 285 erfüllt (`tier_keine_sache285a`, `ohne_tier_wie285`). Die Sachvorschriften gelten für Tiere, solange keine abweichende Regelung besteht (`sachvorschriftAnwendbar285a_gdw`, `tier_ohne_abweichung_sachvorschrift285a`).**
* **§§ 287 und 288: Nach der Widmung sind Sachen freistehend, öffentliches Gut, Staatsvermögen, Gemeindegut oder Gemeindevermögen (`gutsart287`, `gutsart287_injektiv`); nur öffentliches Gut und Gemeindegut tragen Gemeingebrauch (`gemeingebrauch287_gdw`). Eine privatrechtliche Verfügung, die den Gemeingebrauch beeinträchtigt, setzt die Aufhebung der Widmung voraus (RS0111847); mit Aufhebung ist damit noch nichts entschieden (`verfuegung287_ohne_aufhebung`, `verfuegung287_mit_aufhebung_offen`, `privatrechtlicheErklaerung_genuegt_nicht287`). Ersitzung eines Privatrechts an einem öffentlichen Weg setzt eine über den Gemeingebrauch hinausgehende Benützung voraus (`ersitzung287_gdw`, `ersitzung287_ueberschreitung_offen`).**
* **§ 290: Die privatrechtlichen Vorschriften über Erwerb, Erhaltung und Übertragung gelten für die Verwalter in der Regel; Verwaltung und Gebrauch regelt das öffentliche Recht (`privatrechtAnwendbar290_regel`, `privatrechtAnwendbar290_abweichung_offen`, `verwaltung290_offen`).**

**Annahmen:** (1) „Zum Gebrauche der Menschen dient“, „abweichende Regelung“ und „Aufhebung der Widmung“ sind Tatsachen oder Wertungen und kommen als Eingabe. (2) Ein „nein“ oder „false“ in den Sätzen heißt: Der Tatbestand des Paragraphen führt es nicht herbei; es sagt nichts über andere Vorschriften. (3) Die Aussage zur Verfügung über öffentliches Gut gibt nur die Rechtsprechung (RS0111847) wieder, nicht den Wortlaut; ein Wortlaut zur Verfügung über öffentliches Gut fehlt in §§ 287 und 288.

## Nicht modelliert

* § 286 (Staats- oder Privatgut) und § 289 (Privatgut des Landesfürsten): nur zitiert; Einteilungs- und Zuordnungsvorschriften ohne Rechenregel (kein Rechtssatz abgefragt gefunden). § 289 spricht vom „Landesfürsten“; das Modell nimmt dazu keine Stellung.
* § 287 und § 288: welche Sachen im Einzelnen Staatsvermögen, Gemeindegut und dergleichen sind („nach der Landesverfassung“), die Aufnahme in das Grundstücksverzeichnis, Eigentumsfreiheitsklage, Anliegerrechte, Sondergebrauch.
* § 290: die Ausnahmen im Staatsrecht und in den politischen Verordnungen (einschließlich der Landesgesetze nach Art 15 Abs 9 B-VG).
* § 285: Leichnam, Grabstätte, Körperspende (RS0009719 und weitere), Aussonderung, die Frage, ob Rechte Sachen sind (siehe `SachenBeweglichkeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 285–290 ABGB, OGH RS0009728, RS0009737, RS0009750, RS0009785, RS0009799, RS0009807, RS0106812, RS0111847, RS0123733, RS0135238 | `istSache285_gdw`, `sachvorschriftAnwendbar285a_gdw`, `gemeingebrauch287_gdw`, `verfuegung287_mit_aufhebung_offen`, `ersitzung287_gdw`

namespace AustrianLawLean.ABGB.SachenBegriff

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Sachbegriff und Tiere (§§ 285, 285a ABGB) -/

/-- Ein Gegenstand, dessen Sachqualität zu beurteilen ist. Keine Voreinstellungen. -/
structure Gegenstand285 where
  /-- Der Gegenstand ist die Person selbst. -/
  istPerson : Bool
  /-- Der Gegenstand ist ein mit dem Körper verbundener Teil (nach RS0135238 für Stammzellen: erst mit dem Lösen der Verbindung
      eine Sache; Übertragung auf andere Körperteile ist Analogie). -/
  mitKoerperVerbunden : Bool
  /-- Der Gegenstand „zum Gebrauche der Menschen dient“. Wertung. -/
  dientDemGebrauch : Wertung
  /-- Der Gegenstand ist ein Tier. -/
  istTier : Bool
  deriving DecidableEq, Repr

/-- § 285: Ist der Gegenstand eine Sache? Er muss „von der Person unterschieden“ sein und „zum Gebrauche der Menschen“ dienen. -/
def istSache285 (g : Gegenstand285) : Wertung :=
  und (ofBool (!g.istPerson && !g.mitKoerperVerbunden)) g.dientDemGebrauch

/-- §§ 285, 285a: Ist der Gegenstand eine Sache? „Tiere sind keine Sachen“ geht vor. -/
def istSache285a (g : Gegenstand285) : Wertung :=
  if g.istTier then nein else istSache285 g

theorem istSache285_gdw (g : Gegenstand285) :
    istSache285 g = ja ↔ g.istPerson = false ∧ g.mitKoerperVerbunden = false ∧ g.dientDemGebrauch = ja := by
  obtain ⟨p, k, d, t⟩ := g
  cases p <;> cases k <;> cases d <;> simp [istSache285, und, ofBool]

/-- Die Person selbst ist nie eine Sache. -/
theorem person_nie_sache285 (g : Gegenstand285) (h : g.istPerson = true) : istSache285 g = nein := by
  obtain ⟨p, k, d, t⟩ := g
  cases d <;> simp_all [istSache285, und, ofBool]

/-- § 285a: Ein Tier ist keine Sache, auch wenn es die Merkmale des § 285 erfüllt. -/
theorem tier_keine_sache285a (g : Gegenstand285) (h : g.istTier = true) : istSache285a g = nein := by
  simp [istSache285a, h]

/-- Ohne Tier gilt § 285 unverändert. -/
theorem ohne_tier_wie285 (g : Gegenstand285) (h : g.istTier = false) : istSache285a g = istSache285 g := by
  simp [istSache285a, h]

/-- Der Gegenstand erfüllt § 285 und ist doch nach § 285a keine Sache (ein Hund, der frei von der Person und von Nutzen ist). -/
theorem hund_beispiel :
    istSache285 ⟨false, false, ja, true⟩ = ja ∧ istSache285a ⟨false, false, ja, true⟩ = nein := by decide

/-- § 285a Satz 2: Sind die für Sachen geltenden Vorschriften anzuwenden? Auf ein Tier nur, soweit keine abweichende Regelung
    besteht; auf jeden anderen Gegenstand ohne diese Einschränkung. -/
def sachvorschriftAnwendbar285a (istTier abweichendeRegelung : Bool) : Bool :=
  !istTier || !abweichendeRegelung

theorem sachvorschriftAnwendbar285a_gdw (t a : Bool) :
    sachvorschriftAnwendbar285a t a = true ↔ (t = false ∨ a = false) := by
  cases t <;> cases a <;> simp [sachvorschriftAnwendbar285a]

/-- RS0009750 und RS0106812: Ohne abweichende Sonderregelung gelten die Sachvorschriften (Gewährleistung, Sachschaden) auch für Tiere. -/
theorem tier_ohne_abweichung_sachvorschrift285a : sachvorschriftAnwendbar285a true false = true := rfl

theorem tier_mit_abweichung_keine_sachvorschrift285a : sachvorschriftAnwendbar285a true true = false := rfl

/-! ## Einteilung nach der Widmung (§§ 287, 288 ABGB) -/

/-- Wozu eine Sache bestimmt ist (§ 287, § 288). -/
inductive Widmung where
  /-- „allen Mitgliedern des Staates zur Zueignung überlassen“. -/
  | zurZueignungUeberlassen
  /-- „nur zum Gebrauche verstattet“ (Landstraßen, Ströme, Flüsse, Seehäfen, Meeresufer). -/
  | nurZumGebrauchVerstattet
  /-- „zur Bedeckung der Staatsbedürfnisse bestimmt“. -/
  | staatsbeduerfnisse
  /-- „zum Gebrauche eines jeden Mitgliedes einer Gemeinde“ nach der Landesverfassung. -/
  | gebrauchGemeindemitglieder
  /-- „Einkünfte zur Bestreitung der Gemeindeauslagen“. -/
  | gemeindeauslagen
  deriving DecidableEq, Repr

/-- Die Art des Gutes nach den §§ 287 und 288. -/
inductive Gutsart where
  | freistehendeSache
  | oeffentlichesGut
  | staatsvermoegen
  | gemeindegut
  | gemeindevermoegen
  deriving DecidableEq, Repr

/-- §§ 287, 288: Die Art des Gutes folgt aus der Widmung. -/
def gutsart287 : Widmung → Gutsart
  | .zurZueignungUeberlassen => .freistehendeSache
  | .nurZumGebrauchVerstattet => .oeffentlichesGut
  | .staatsbeduerfnisse => .staatsvermoegen
  | .gebrauchGemeindemitglieder => .gemeindegut
  | .gemeindeauslagen => .gemeindevermoegen

theorem gutsart287_injektiv (a b : Widmung) (h : gutsart287 a = gutsart287 b) : a = b := by
  cases a <;> cases b <;> simp_all [gutsart287]

/-- Auf welchen Arten des Gutes Gemeingebrauch liegt: auf dem öffentlichen Gut (§ 287) und dem Gemeindegut (§ 288), die dem Gebrauch
    aller beziehungsweise aller Gemeindemitglieder dienen. -/
def gemeingebrauch287 : Gutsart → Bool
  | .oeffentlichesGut => true
  | .gemeindegut => true
  | _ => false

theorem gemeingebrauch287_gdw (g : Gutsart) :
    gemeingebrauch287 g = true ↔ (g = .oeffentlichesGut ∨ g = .gemeindegut) := by
  cases g <;> simp [gemeingebrauch287]

/-- RS0111847: Eine privatrechtliche Verfügung, die den Gemeingebrauch beeinträchtigt, setzt die Aufhebung der Widmung zum
    Gemeingebrauch voraus. Ergebnis `nein`: ohne Aufhebung nicht möglich; `offen`: die Aufhebung ist nur eine Voraussetzung, über
    die übrigen Voraussetzungen sagt der Rechtssatz nichts. Die Aufhebung kann nur durch einen der Widmung entgegengesetzten Akt
    (Gesetz, Erklärung der Verwaltungsbehörde) geschehen, nicht durch eine privatrechtliche Erklärung des Eigentümers. -/
def verfuegung287 (g : Gutsart) (beeintraechtigtGemeingebrauch widmungDurchGegenaktAufgehoben : Bool) : Wertung :=
  if gemeingebrauch287 g && beeintraechtigtGemeingebrauch && !widmungDurchGegenaktAufgehoben then nein else offen

theorem verfuegung287_ohne_aufhebung (g : Gutsart) (hg : gemeingebrauch287 g = true) :
    verfuegung287 g true false = nein := by
  simp [verfuegung287, hg]

theorem verfuegung287_mit_aufhebung_offen (g : Gutsart) (b : Bool) : verfuegung287 g b true = offen := by
  simp [verfuegung287]

/-- Eine privatrechtliche Erklärung des Eigentümers ist kein Gegenakt: Wer nur sie vorweist, hat die Widmung nicht aufgehoben. -/
theorem privatrechtlicheErklaerung_genuegt_nicht287 :
    verfuegung287 .oeffentlichesGut true false = nein := rfl

/-- Ohne Beeinträchtigung des Gemeingebrauchs sagt RS0111847 nichts. -/
theorem verfuegung287_ohne_beeintraechtigung_offen (g : Gutsart) (w : Bool) : verfuegung287 g false w = offen := by
  simp [verfuegung287]

/-- RS0009785: Ersitzung eines Privatrechts an einem öffentlichen Weg setzt voraus, dass der Erwerber die Benützung in anderer Weise
    ausgeübt hat, als jedermann im Rahmen des Gemeingebrauchs konnte. Ergebnis `nein`, wenn die Voraussetzung fehlt; sonst `offen`
    (die übrigen Voraussetzungen der Ersitzung sind nicht modelliert). -/
def ersitzung287 (benuetzungUeberGemeingebrauchHinaus : Bool) : Wertung :=
  if benuetzungUeberGemeingebrauchHinaus then offen else nein

theorem ersitzung287_gdw (b : Bool) : ersitzung287 b = nein ↔ b = false := by
  cases b <;> simp [ersitzung287]

/-- Geht die Benützung über den Gemeingebrauch hinaus, ist die Ersitzung nach diesem Rechtssatz noch nicht entschieden. -/
theorem ersitzung287_ueberschreitung_offen : ersitzung287 true = offen := rfl

/-! ## Staats- und Gemeindegüter im Privatrecht (§ 290 ABGB) -/

/-- Was der Verwalter eines Staats- oder Gemeindeguts tut (§ 290). -/
inductive Vorgang where
  | erwerben
  | erhalten
  | uebertragen
  | verwaltenOderGebrauchen
  deriving DecidableEq, Repr

/-- § 290: Gelten die privatrechtlichen Vorschriften für den Verwalter? Für Erwerb, Erhaltung und Übertragung „in der Regel“: `ja`,
    wenn keine abweichende Vorschrift besteht, sonst `offen`. Für Verwaltung und Gebrauch regelt das öffentliche Recht
    (Staatsrecht, politische Verordnungen): `offen`. -/
def privatrechtAnwendbar290 (v : Vorgang) (abweichendeVorschrift : Bool) : Wertung :=
  match v with
  | .verwaltenOderGebrauchen => offen
  | _ => if abweichendeVorschrift then offen else ja

theorem privatrechtAnwendbar290_regel (v : Vorgang) (h : v ≠ .verwaltenOderGebrauchen) :
    privatrechtAnwendbar290 v false = ja := by
  cases v <;> simp_all [privatrechtAnwendbar290]

theorem privatrechtAnwendbar290_abweichung_offen (v : Vorgang) (a : Bool) (h : a = true) :
    privatrechtAnwendbar290 v a = offen := by
  cases v <;> simp_all [privatrechtAnwendbar290]

theorem verwaltung290_offen (a : Bool) : privatrechtAnwendbar290 .verwaltenOderGebrauchen a = offen := rfl

end AustrianLawLean.ABGB.SachenBegriff
