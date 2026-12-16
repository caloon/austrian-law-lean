import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Mandatsverlust und Anfechtung eines Mandatsverlust-Bescheides (§§ 71, 71a VfGG)

@@EIN
Das Modul erfasst den Antrag auf Mandatsverlust (§ 71): wer ihn beim Verfassungsgerichtshof stellen kann (Abs 1: der Vertretungskörper, sofern vorgesehen der Vorsitzende oder ein Drittel der Mitglieder; für den Gemeindevorstand die Gemeinderäte,
für die gesetzlichen beruflichen Vertretungen die in den Wahlordnungen bestimmten Organe), wer ihn einbringt (Satz 3), die Bindung an das rechtskräftige Strafurteil (Abs 2), die Ladung der betroffenen Person (Abs 3 Satz 2) und die
Unterzeichnung durch den Vorsitzenden (Abs 5). Dazu die Anfechtung eines Bescheides, einer Entscheidung oder eines Erkenntnisses, mit dem der Mandatsverlust ausgesprochen wird (§ 71a): sechs Wochen ab Zustellung, Parteistellung des Vertretungskörpers,
aufschiebende Wirkung, Stattgabe und Ladungen. Die Bausteine (`Regelung`, `Pflichtlage`, `Ladung`, `Einbringung`, `wochenfristEnde`) stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`, dort steht auch die Begründung der Fristrechnung
(§ 35 VfGG, § 125 und § 126 ZPO). Die Verweise in § 71 Abs 3 Satz 1, Abs 4 und Abs 6 und in § 71a Abs 5 Satz 1 sind reine Verweisvorschriften.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 71 (`NOR40180911`), § 71a (`NOR40189031`).



Zitate:
* **§ 71 VfGG:**
  * § 71 Abs 1 Satz 1: „Die allgemeinen Vertretungskörper oder – sofern in den das Verfahren des jeweiligen Vertretungskörpers regelnden Rechtsvorschriften vorgesehen – der Vorsitzende oder ein Drittel der Mitglieder des Vertretungskörpers können beim Verfassungsgerichtshof den Antrag stellen, ein Mitglied des Vertretungskörpers aus einem gesetzlich vorgesehenen Grund seines Mandates für verlustig zu erklären.“
  * § 71 Abs 1 Satz 2: „Dies gilt entsprechend für die Gemeinderäte gegenüber den Mitgliedern des Gemeindevorstandes hinsichtlich dieser Funktion und für die in den Wahlordnungen der gesetzlichen beruflichen Vertretungen hiezu bestimmten Organe gegenüber den satzungsgebenden Organen (Vertretungskörpern) einer gesetzlichen beruflichen Vertretung.“
  * § 71 Abs 1 Satz 3: „Wird ein solcher Beschluss von einem dieser Vertretungskörper gefasst, so hat dessen Vorsitzender, wenn es sich aber um ihn selbst handelt, sein Stellvertreter den Antrag namens des Vertretungskörpers beim Verfassungsgerichtshof einzubringen.“
  * § 71 Abs 2: „Tritt der Verlust der Wählbarkeit infolge strafgerichtlicher Verurteilung ein, ist der Verfassungsgerichtshof an das rechtskräftige Strafurteil gebunden.“
  * § 71 Abs 3 Satz 1: „Auf das Verfahren finden die Bestimmungen über Wahlanfechtungen sinngemäß Anwendung.“
  * § 71 Abs 3 Satz 2: „Zur öffentlichen mündlichen Verhandlung ist auch diejenige Person, die ihres Mandates verlustig erklärt werden soll, zu laden.“
  * § 71 Abs 4: „Die Abs. 1 bis 3 sind sinngemäß anzuwenden, wenn der Antrag auf Mandatsverlust gemäß den §§ 9 und 10 des Unvereinbarkeits- und Transparenz-Gesetzes – Unv-Transparenz-G, BGBl. Nr. 330/1983, gestellt wird.“
  * § 71 Abs 5: „Stellt der Vorsitzende eines Vertretungskörpers einen Antrag auf Mandatsverlust, ist dieser vom Vorsitzenden zu unterzeichnen.“
  * § 71 Abs 6: „Die Abs. 1 bis 3 sind auf Anträge auf Amtsverlust gemäß Art. 141 Abs. 1 lit. d, e und f B-VG sinngemäß anzuwenden.“
* **§ 71a VfGG:**
  * § 71a Abs 1: „Die Anfechtung eines Bescheides oder einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes, mit dem bzw. mit der der Verlust des Mandates in einem allgemeinen Vertretungskörper, der Funktion in einem Gemeindevorstand oder in einem satzungsgebenden Organ (Vertretungskörper) einer gesetzlichen beruflichen Vertretung ausgesprochen wird, ist binnen sechs Wochen nach seiner bzw. ihrer Zustellung einzubringen.“
  * § 71a Abs 2: „In dem Verfahren vor dem Verfassungsgerichtshof hat auch der Vertretungskörper (die gesetzliche berufliche Vertretung) Parteistellung.“
  * § 71a Abs 3: „Die Anfechtung hat aufschiebende Wirkung.“
  * § 71a Abs 4: „Der Verfassungsgerichtshof hat der Anfechtung stattzugeben und den angefochtenen Bescheid, die angefochtene Entscheidung, das angefochtene Erkenntnis bzw. den angefochtenen Beschluss aufzuheben, wenn die behauptete Rechtswidrigkeit stattgefunden hat.“
  * § 71a Abs 5 Satz 1: „Auf das Verfahren sind im Übrigen die §§ 82 Abs. 2 bis 3b, 83, 84 Abs. 1, 86 und 88 sinngemäß anzuwenden.“
  * § 71a Abs 5 Satz 2: „Zur öffentlichen mündlichen Verhandlung sind der Anfechtungswerber sowie die Behörde zu laden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): § 71 und § 71a VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 71 Abs 1 Satz 1 nennt „ein Drittel der Mitglieder“. Das Modell liest es als „mindestens ein Drittel“ (dreimal die Zahl der Antragsteller mindestens die Gesamtzahl); bei neun Mitgliedern genügen drei, bei zehn sind vier nötig. Ob gerundet wird, sagt der Text nicht.
* § 71 Abs 1 Satz 2 sagt „Dies gilt entsprechend“ für die Gemeinderäte und die in den Wahlordnungen bestimmten Organe. Ob dort auch der Vorsitzende oder ein Drittel der Mitglieder antragsberechtigt sind, sagt der Text nicht (`Antragsrecht.offen`).
* § 71 Abs 1 Satz 3 nennt für den Fall, dass der Beschluss einen Vorsitzenden selbst betrifft, den Stellvertreter; fehlt ein Stellvertreter, sagt der Text nichts.
* § 71 Abs 2 bindet an das „rechtskräftige Strafurteil“; ist die Verurteilung nicht rechtskräftig, sagt der Satz nichts (`nichtGeregelt`), nicht: keine Bindung.
* § 71a Abs 5 Satz 2 lädt „der Anfechtungswerber sowie die Behörde“; der Vertretungskörper hat nach Abs 2 Parteistellung, wird dort aber nicht genannt (`ladung71a`). Ob er trotzdem zu laden ist (etwa über § 84 Abs 2 VfGG, der nach Abs 5 Satz 1 nicht verwiesen wird, weil nur § 84 Abs 1 genannt ist), sagt der Text nicht.
* § 71a Abs 3 sagt „Die Anfechtung hat aufschiebende Wirkung“ ohne Einschränkung auf rechtzeitige Anfechtungen; für verspätete sagt der Text nichts (`aufschub` führt die Rechtzeitigkeit als Wertung).

## Befunde

* **Antragsrecht (`antragsrecht`):** Der Beschluss des Vertretungskörpers genügt; der Vorsitzende oder ein Drittel der Mitglieder nur, wenn die Rechtsvorschriften des Körpers das vorsehen. Für andere Gegenstände begründet Abs 1 kein Antragsrecht.
* **Einbringer (`einbringer`):** der Vorsitzende, bei eigener Betroffenheit der Stellvertreter.
* **Bindung (`bindungStrafurteil`):** nur bei Verlust der Wählbarkeit infolge strafgerichtlicher Verurteilung und rechtskräftigem Urteil.
* **Frist des § 71a (`anfechtungRechtzeitig`):** sechs Wochen ab Zustellung (ein Ende auf einem Samstag rückt nach der Hauptlesart auf den Montag; zwischen Samstag und Montag `offen`); bei Aufgabe zur Post zählt der Tag der Aufgabe.
* **Aufschiebende Wirkung (`aufschub`):** Die rechtzeitige Anfechtung hat aufschiebende Wirkung, die verspätete nach dem Text keine ausdrückliche; ist die Rechtzeitigkeit offen, ist es auch der Aufschub.
* **Stattgabe (`stattgabeAnfechtung`):** Pflicht zur Aufhebung, wenn die behauptete Rechtswidrigkeit stattgefunden hat.

**Annahmen:**

* Die Zahl der Mitglieder (`gesamt`) und der Antragsteller (`anzahl`) liefert der Aufrufer; Rundung wie oben.
* Zeiten sind ganze Tage; die Zustellung ist der Beginn der Frist (§ 125 Abs 2 ZPO: der Tag der Zustellung zählt nicht mit).

## Mutationstest

`tools/mutiere.py`: 46 Mutanten, 37 gültig, 37 getötet, 0 überlebt, 9 ungültig. Sätze ohne brechenden Mutanten: `vertretungskoerper_partei_ohne_ladung` (nur die Verbindung zweier schon einzeln geprüfter Aussagen; die Definitionen `parteistellungNachAbs2` und `ladung71a` haben für das Werkzeug keinen gültigen Mutanten).
Handmutanten, alle getötet: `parteistellungNachAbs2` mit falschem Beteiligten oder ohne Parteistellung des Vertretungskörpers bricht `partei_ladung_stattgabe` und `vertretungskoerper_partei_ohne_ladung`; `ladung71a` ohne Ladung der Behörde bricht `partei_ladung_stattgabe`, mit Ladung des Vertretungskörpers bricht es beide Sätze.

## Nicht modelliert

* @nicht-modelliert p71/abs3/satz1: Verweisvorschrift („Auf das Verfahren finden die Bestimmungen über Wahlanfechtungen sinngemäß Anwendung“) ohne eigene Zahl, Frist oder Ausnahme; die Rechenregeln stehen in `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`, was „sinngemäß“ im Einzelnen bedeutet, sagt der Text nicht.
* @nicht-modelliert p71/abs4: Verweisvorschrift auf die Abs 1 bis 3 für Anträge nach §§ 9 und 10 des Unvereinbarkeits- und Transparenz-Gesetzes; das Antragsrecht dort regelt dieses Gesetz, nicht das VfGG, und es steht nicht im Zwischenspeicher dieses Pakets.
* @nicht-modelliert p71/abs6: Verweisvorschrift auf die Abs 1 bis 3 für Anträge auf Amtsverlust nach Art 141 Abs 1 lit d, e und f B-VG ohne eigene Rechenregel.
* @nicht-modelliert p71a/abs5/satz1: Verweisvorschrift auf §§ 82 Abs 2 bis 3b, 83, 84 Abs 1, 86 und 88 VfGG (sinngemäß); die dort geregelten Rechenregeln stehen für § 82 Abs 2 bis 3b in `AustrianLawLean.BVG.Beschwerde` und für §§ 83, 84 Abs 1, 86 und 88 in `AustrianLawLean.VfGG.BeschwerdeVerfahrenVfGH`; was „sinngemäß“ umfasst, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 71a VfGG (Antrag auf Mandatsverlust: Antragsrecht mit Drittel, Einbringer, Bindung an das Strafurteil; Anfechtung eines Mandatsverlust-Bescheides: Sechswochenfrist, Parteistellung, Aufschub, Stattgabe, Ladung) | `antragsrecht_allgemein`, `drittel_monoton`, `frist71a_beispiele`, `vertretungskoerper_partei_ohne_ladung`, `aufschub_beispiele`, `ohne_anfechtung_kein_aufschub`

namespace AustrianLawLean.VfGG.MandatsverlustAnfechtungVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Pflichtlage Ladung Einbringung fristgerechtLesarten Stattgabe)

/-! ## Antrag auf Mandatsverlust (§ 71) -/

/-- Wessen Mandat oder Funktion verlustig erklärt werden soll. -/
inductive Antragsgegenstand where
  /-- Das Mandat eines Mitgliedes eines allgemeinen Vertretungskörpers (Satz 1). -/
  | mandatImAllgemeinenVertretungskoerper
  /-- Die Funktion eines Mitgliedes des Gemeindevorstandes (Satz 2, Antrag der Gemeinderäte). -/
  | funktionImGemeindevorstand
  /-- Das Mandat im satzungsgebenden Organ einer gesetzlichen beruflichen Vertretung (Satz 2, Antrag der in der Wahlordnung bestimmten Organe). -/
  | mandatImSatzungsgebendenOrgan
  /-- Ein anderer Gegenstand. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Der Vertretungskörper durch Beschluss (der allgemeine Vertretungskörper, der Gemeinderat oder das in der Wahlordnung bestimmte Organ). -/
  | beschlussDesKoerpers
  /-- Der Vorsitzende des Vertretungskörpers. -/
  | vorsitzender
  /-- Mitglieder des Vertretungskörpers: `anzahl` von insgesamt `gesamt`. -/
  | mitglieder (anzahl gesamt : Nat)
  deriving DecidableEq, Repr

/-- Ob ein Antragsrecht besteht. -/
inductive Antragsrecht where
  /-- Der Text gibt das Antragsrecht. -/
  | berechtigt
  /-- Abs 1 begründet kein Antragsrecht (anderes Recht ist hier nicht geprüft). -/
  | nichtBegruendet
  /-- Der Text sagt nicht, ob es besteht. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 71 Abs 1 Satz 1 und 2:** Die allgemeinen Vertretungskörper oder, sofern die Rechtsvorschriften des Körpers es vorsehen, der Vorsitzende oder ein Drittel der Mitglieder können beim Verfassungsgerichtshof den Antrag auf Mandatsverlust stellen;
das gilt entsprechend für die Gemeinderäte gegenüber den Mitgliedern des Gemeindevorstandes und für die in den Wahlordnungen bestimmten Organe gegenüber den satzungsgebenden Organen. Für Vorsitzende und Drittel im Fall des Satzes 2 sagt der Text nichts (`offen`).
Ein Drittel: Dreimal die Zahl der Antragsteller ist mindestens die Gesamtzahl; ein Körper ohne Mitglieder (`gesamt = 0`) hat kein Drittel, das den Antrag stellen könnte.
@key p71/abs1/satz1
@key p71/abs1/satz2 -/
def antragsrecht (g : Antragsgegenstand) (a : Antragsteller) (vorsitzVorgesehen drittelVorgesehen : Bool) : Antragsrecht :=
  match g with
  | .andere => .nichtBegruendet
  | .mandatImAllgemeinenVertretungskoerper =>
    match a with
    | .beschlussDesKoerpers => .berechtigt
    | .vorsitzender => if vorsitzVorgesehen then .berechtigt else .nichtBegruendet
    | .mitglieder n gesamt => if drittelVorgesehen && 0 < gesamt && gesamt ≤ 3 * n then .berechtigt else .nichtBegruendet
  | .funktionImGemeindevorstand | .mandatImSatzungsgebendenOrgan =>
    match a with
    | .beschlussDesKoerpers => .berechtigt
    | _ => .offen

/-- Wer den Antrag beim Verfassungsgerichtshof einbringt. -/
inductive Einbringer where
  /-- Der Vorsitzende des Vertretungskörpers. -/
  | vorsitzender
  /-- Der Stellvertreter des Vorsitzenden (wenn es um den Vorsitzenden selbst geht). -/
  | stellvertreter
  deriving DecidableEq, Repr

/-- **§ 71 Abs 1 Satz 3:** Wird der Beschluss von einem Vertretungskörper gefasst, hat dessen Vorsitzender, wenn es sich aber um ihn selbst handelt, sein Stellvertreter den Antrag namens des Vertretungskörpers einzubringen.
@key p71/abs1/satz3 -/
def einbringer (betroffenIstVorsitzender : Bool) : Einbringer :=
  if betroffenIstVorsitzender then .stellvertreter else .vorsitzender

/-- **§ 71 Abs 2:** Tritt der Verlust der Wählbarkeit infolge strafgerichtlicher Verurteilung ein, ist der Verfassungsgerichtshof an das rechtskräftige Strafurteil gebunden. Ohne Verurteilung oder ohne Rechtskraft sagt der Satz nichts.
@key p71/abs2 -/
def bindungStrafurteil (verlustInfolgeVerurteilung rechtskraeftig : Bool) : Regelung :=
  if verlustInfolgeVerurteilung && rechtskraeftig then .besteht else .nichtGeregelt

/-- **§ 71 Abs 3 Satz 2:** Zur öffentlichen mündlichen Verhandlung ist auch diejenige Person zu laden, die ihres Mandates verlustig erklärt werden soll.
@key p71/abs3/satz2 -/
def ladungBetroffener (sollVerlustigErklaertWerden : Bool) : Ladung :=
  if sollVerlustigErklaertWerden then .pflicht else .nichtGeregelt

/-- **§ 71 Abs 5:** Stellt der Vorsitzende eines Vertretungskörpers einen Antrag auf Mandatsverlust, ist dieser vom Vorsitzenden zu unterzeichnen.
@key p71/abs5 -/
def unterzeichnung (stellerIstVorsitzender unterzeichnetVomVorsitzenden : Bool) : Pflichtlage :=
  if !stellerIstVorsitzender then .keinePflicht else if unterzeichnetVomVorsitzenden then .erfuellt else .verletzt

/-! ## Anfechtung eines Mandatsverlust-Bescheides (§ 71a) -/

/-- **§ 71a Abs 1:** Die Anfechtung ist binnen sechs Wochen nach der Zustellung einzubringen; eine nach Wochen bestimmte Frist, deren Ende nach § 35 VfGG, § 125 Abs 2 und § 126 Abs 2 ZPO verschoben wird (Hauptlesart); die Gegenlesart ohne Verschiebung führt `fristgerechtLesarten` mit, zwischen rechnerischem und verschobenem Ende ist die Einbringung `offen`.
@key p71a/abs1 -/
def anfechtungRechtzeitig (k : Fristkalender) (zustellung : Tag) (b : Einbringung) : Wertung :=
  fristgerechtLesarten k zustellung 6 b

/-- Wer an dem Verfahren beteiligt ist. -/
inductive Beteiligter where
  /-- Der Anfechtungswerber. -/
  | anfechtungswerber
  /-- Die Behörde, deren Bescheid oder Entscheidung angefochten wird. -/
  | behoerde
  /-- Der Vertretungskörper (die gesetzliche berufliche Vertretung). -/
  | vertretungskoerper
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 71a Abs 2:** In dem Verfahren vor dem Verfassungsgerichtshof hat auch der Vertretungskörper (die gesetzliche berufliche Vertretung) Parteistellung. Für die anderen Beteiligten sagt der Absatz nichts.
@key p71a/abs2 -/
def parteistellungNachAbs2 (b : Beteiligter) : Regelung :=
  match b with
  | .vertretungskoerper => .besteht
  | _ => .nichtGeregelt

/-- Ob die Anfechtung aufschiebende Wirkung hat. -/
inductive Aufschub where
  /-- Die Anfechtung hat aufschiebende Wirkung. -/
  | aufgeschoben
  /-- Der Satz sagt dazu nichts (nicht eingebracht oder verspätet). -/
  | nichtGeregelt
  /-- Es hängt von der offenen Rechtzeitigkeit ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 71a Abs 3:** Die Anfechtung hat aufschiebende Wirkung. Das Modell gibt sie der rechtzeitigen Anfechtung (`rechtzeitig` aus `anfechtungRechtzeitig`); bei verspäteter Anfechtung sagt der Text nichts, bei offener Rechtzeitigkeit ist es offen.
@key p71a/abs3 -/
def aufschub (eingebracht : Bool) (rechtzeitig : Wertung) : Aufschub :=
  if !eingebracht then .nichtGeregelt
  else
    match rechtzeitig with
    | .ja => .aufgeschoben
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 71a Abs 4:** Der Verfassungsgerichtshof hat der Anfechtung stattzugeben und den angefochtenen Bescheid, die Entscheidung, das Erkenntnis oder den Beschluss aufzuheben, wenn die behauptete Rechtswidrigkeit stattgefunden hat.
Die Rechtswidrigkeit ist eine Wertung; „nein“ lässt die Stelle ohne Aussage (keine Abweisungsregel in diesem Absatz).
@key p71a/abs4 -/
def stattgabeAnfechtung (rechtswidrigkeit : Wertung) : Stattgabe :=
  match rechtswidrigkeit with
  | .ja => .pflicht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 71a Abs 5 Satz 2:** Zur öffentlichen mündlichen Verhandlung sind der Anfechtungswerber sowie die Behörde zu laden. Der Vertretungskörper wird dort nicht genannt (Spannung oben).
@key p71a/abs5/satz2 -/
def ladung71a (b : Beteiligter) : Ladung :=
  match b with
  | .anfechtungswerber => .pflicht
  | .behoerde => .pflicht
  | _ => .nichtGeregelt

/-! ## Sätze -/

/-- **Antragsrecht im allgemeinen Vertretungskörper:** Der Beschluss genügt immer; der Vorsitzende nur, wenn vorgesehen; ein Drittel nur, wenn vorgesehen und mindestens ein Drittel erreicht ist (3 von 9 genügt, 2 von 9 nicht, 3 von 10 nicht, 4 von 10 ja). -/
theorem antragsrecht_allgemein :
    antragsrecht .mandatImAllgemeinenVertretungskoerper .beschlussDesKoerpers false false = .berechtigt ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper .vorsitzender true false = .berechtigt ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper .vorsitzender false true = .nichtBegruendet ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 3 9) false true = .berechtigt ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 2 9) false true = .nichtBegruendet ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 3 10) false true = .nichtBegruendet ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 4 10) false true = .berechtigt ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 9 9) false false = .nichtBegruendet := by decide

/-- **Gemeindevorstand und Berufsvertretung:** Der Beschluss des Körpers berechtigt; für Vorsitzende und Drittel ist es offen; andere Gegenstände begründen kein Antragsrecht. -/
theorem antragsrecht_satz2 :
    antragsrecht .funktionImGemeindevorstand .beschlussDesKoerpers false false = .berechtigt ∧
    antragsrecht .funktionImGemeindevorstand .vorsitzender true true = .offen ∧
    antragsrecht .mandatImSatzungsgebendenOrgan (.mitglieder 5 9) true true = .offen ∧
    antragsrecht .mandatImSatzungsgebendenOrgan .beschlussDesKoerpers true true = .berechtigt ∧
    antragsrecht .andere .beschlussDesKoerpers true true = .nichtBegruendet := by decide

/-- Ein Drittel ist eine Untergrenze: Ab der Schwelle (3 von 9) berechtigt jede höhere Zahl bis zur Gesamtzahl. -/
theorem drittel_monoton (n m gesamt : Nat) (h0 : 0 < gesamt) (h : gesamt ≤ 3 * n) (hnm : n ≤ m) :
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder m gesamt) false true = .berechtigt := by
  have : gesamt ≤ 3 * m := by omega
  simp [antragsrecht, this, h0]

/-- **Einbringer, Bindung, Ladung, Unterzeichnung:** alle Fälle. -/
theorem abs_beispiele :
    einbringer false = .vorsitzender ∧ einbringer true = .stellvertreter ∧
    bindungStrafurteil true true = .besteht ∧ bindungStrafurteil true false = .nichtGeregelt ∧
    bindungStrafurteil false true = .nichtGeregelt ∧ bindungStrafurteil false false = .nichtGeregelt ∧
    ladungBetroffener true = .pflicht ∧ ladungBetroffener false = .nichtGeregelt ∧
    unterzeichnung false false = .keinePflicht ∧ unterzeichnung false true = .keinePflicht ∧
    unterzeichnung true true = .erfuellt ∧ unterzeichnung true false = .verletzt := by decide

/-- **Frist des § 71a:** Zustellung am Mittwoch, 4. 11. 2026: sechs Wochen enden am Mittwoch, 16. 12. 2026 (`ja`), der Tag danach ist `nein`; Zustellung am Samstag, 7. 11. 2026: Ende rechnerisch Samstag, 19. 12. 2026,
nach der Hauptlesart verschoben auf Montag, 21. 12. 2026: bis Samstag `ja`, Sonntag und Montag `offen`, Dienstag `nein`. Bei Aufgabe zur Post am letzten Tag rechtzeitig. -/
theorem frist71a_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    anfechtungRechtzeitig k (t 2026 11 4) ⟨false, 0, t 2026 12 16⟩ = .ja ∧
    anfechtungRechtzeitig k (t 2026 11 4) ⟨false, 0, t 2026 12 17⟩ = .nein ∧
    anfechtungRechtzeitig k (t 2026 11 7) ⟨false, 0, t 2026 12 19⟩ = .ja ∧
    anfechtungRechtzeitig k (t 2026 11 7) ⟨false, 0, t 2026 12 20⟩ = .offen ∧
    anfechtungRechtzeitig k (t 2026 11 7) ⟨false, 0, t 2026 12 21⟩ = .offen ∧
    anfechtungRechtzeitig k (t 2026 11 7) ⟨false, 0, t 2026 12 22⟩ = .nein ∧
    anfechtungRechtzeitig k (t 2026 11 4) ⟨true, t 2026 12 16, t 2026 12 19⟩ = .ja := by decide

/-- Die Frist des § 71a ist länger als die der Wahlanfechtung (vier Wochen) und als fünf Wochen: Eine Anfechtung, die fünf Wochen und einen Tag nach der Zustellung einlangt (Donnerstag, 10. 12. 2026), ist hier rechtzeitig. -/
theorem sechs_wochen_nicht_vier :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    anfechtungRechtzeitig k (t 2026 11 4) ⟨false, 0, t 2026 12 10⟩ = .ja := by decide

/-- **Randfall ohne Mitglieder:** Ein Körper ohne Mitglieder hat kein Drittel, das den Antrag stellen könnte; mit Mitgliedern genügt ein Drittel (genau ein Drittel ja, knapp darunter nicht), und ohne vorgesehenes Drittelrecht nie. -/
theorem drittel_beispiele :
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 0 0) false true = .nichtBegruendet ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 4 12) false true = .berechtigt ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 3 12) false true = .nichtBegruendet ∧
    antragsrecht .mandatImAllgemeinenVertretungskoerper (.mitglieder 4 12) false false = .nichtBegruendet := by decide

/-- **Parteistellung, Ladung und Stattgabe:** alle Fälle. -/
theorem partei_ladung_stattgabe :
    parteistellungNachAbs2 .vertretungskoerper = .besteht ∧ parteistellungNachAbs2 .anfechtungswerber = .nichtGeregelt ∧
    parteistellungNachAbs2 .behoerde = .nichtGeregelt ∧ parteistellungNachAbs2 .andere = .nichtGeregelt ∧
    ladung71a .anfechtungswerber = .pflicht ∧ ladung71a .behoerde = .pflicht ∧
    ladung71a .vertretungskoerper = .nichtGeregelt ∧ ladung71a .andere = .nichtGeregelt ∧
    stattgabeAnfechtung .ja = .pflicht ∧ stattgabeAnfechtung .nein = .nichtGeregelt ∧ stattgabeAnfechtung .offen = .offen := by decide

/-- Der Vertretungskörper hat Parteistellung, wird aber nach Abs 5 Satz 2 nicht geladen: Die beiden Stellen führen zu einer Lücke, die der Text nicht schließt. -/
theorem vertretungskoerper_partei_ohne_ladung :
    parteistellungNachAbs2 .vertretungskoerper = .besteht ∧ ladung71a .vertretungskoerper = .nichtGeregelt := by decide

/-- **Aufschub:** nur bei eingebrachter, rechtzeitiger Anfechtung; verspätet nichts; offen bleibt offen. -/
theorem aufschub_beispiele :
    aufschub true .ja = .aufgeschoben ∧ aufschub true .nein = .nichtGeregelt ∧ aufschub true .offen = .offen ∧
    aufschub false .ja = .nichtGeregelt ∧ aufschub false .offen = .nichtGeregelt := by decide

/-- Ohne Anfechtung gibt es keinen Aufschub, gleich was die Rechtzeitigkeit sagt (auch nicht „offen“). -/
theorem ohne_anfechtung_kein_aufschub (w : Wertung) : aufschub false w = .nichtGeregelt := by
  cases w <;> rfl

end AustrianLawLean.VfGG.MandatsverlustAnfechtungVfGH
