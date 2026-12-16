import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ermittlung und Berechnung des Pflichtteils, Auskunftsanspruch, Haftung des Geschenknehmers nach zwei Jahren (§§ 778, 779, 786, 792 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Vierzehntes Hauptstück „Vom Pflichtteil“: § 778 (`NOR40172992`, ‚III. Pflichtteilsermittlung, 1. Ermittlung und Berechnung des Pflichtteils‘), § 779 (`NOR40172993`), § 786 (`NOR40173000`, „Auskunftsanspruch“), § 792 (`NOR40173006`). Die Pflichtteilsquote (§§ 756 bis 760) und die Quoten enthält `ABGB.Erbrecht`, die Hinzurechnung der Schenkungen (§§ 781 bis 791) `ABGB.Schenkungsanrechnung`, Deckung und Anrechnung von Zuwendungen `ABGB.PflichtteilErfuellungDeckung`.

Zitate:
* **§ 778 Abs 1 ABGB:** „Auf Antrag eines Pflichtteilsberechtigten wird zur Ermittlung des Pflichtteils die gesamte Verlassenschaft genau beschrieben und geschätzt.“ **Abs 2:** „Die Schätzung hat auf den Todestag des Verstorbenen abzustellen. Bis zur Erfüllung des Geldpflichtteils stehen dem Pflichtteilsberechtigten die gesetzlichen Zinsen zu.“
* **§ 779 Abs 1 ABGB:** „Schulden und andere Lasten, die schon zu Lebzeiten des Verstorbenen auf dem Vermögen hafteten, werden von der Verlassenschaft ebenso abgezogen wie alle nach dem Erbfall und vor der Einantwortung entstandenen und mit der Besorgung, Verwaltung und Abhandlung der Verlassenschaft verbundenen Kosten.“ **Abs 2:** „Der Pflichtteil wird aber ohne Rücksicht auf Vermächtnisse und andere aus dem letzten Willen entspringende Lasten berechnet.“
* **§ 786 ABGB:** „Wer berechtigt ist, die Hinzurechnung bestimmter Schenkungen zu verlangen, hat in Bezug auf diese einen Auskunftsanspruch gegen die Verlassenschaft, die Erben und den Geschenknehmer.“
* **§ 792 ABGB:** „Wenn der Geschenknehmer im Zeitpunkt der Schenkung nicht zum Kreis der pflichtteilsberechtigten Personen gehörte (§ 757), haftet er nicht, wenn der Verstorbene die Schenkung mehr als zwei Jahre vor seinem Tod wirklich gemacht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 778 (25 Treffer, die ersten zehn gelesen, 15 nicht abgefragt), § 779 (4 Treffer, alle gelesen), § 786 (51 Treffer, die ersten zehn gelesen, 41 nicht abgefragt), § 792 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Mehrere Rechtssätze unter § 778 betreffen den alten § 778 (Entkräftung letztwilliger Verfügungen durch hinzugekommene Noterben, heute § 725 ff und § 776) und sind hier nicht übertragen.
* **§ 778, OGH RS0153209** (`ECLI:AT:OGH0002:2026:RS0153209`, 2Ob113/26w, 15. 9. 2026): »Den für die Pflichtteilsberechnung maßgeblichen Nachlass bilden auf Aktivseite nur die frei vererblichen Vermögenswerte des Erblassers im Todeszeitpunkt.« Das Modell führt die Aktiva als Eingabe, die so zu bestimmen ist (`reinerNachlassCent`). **RS0153210** (`ECLI:AT:OGH0002:2026:RS0153210`, 2Ob113/26w): »Der Pflichtteil nach dem mit einem uneigentlichen Nachlegat belasteten Erben ist ohne Einbeziehung jenes Vermögenswerts zu berechnen, der Gegenstand des Nachlegats ist.« Nicht modelliert (Bestimmung der Aktiva).
* **§ 779, OGH RS0133432** (`ECLI:AT:OGH0002:2020:RS0133432`, 2Ob198/20m, 18. 12. 2020, zuletzt 2Ob182/25s): »Das Pflegevermächtnis (§§ 677 f ABGB) ist ein Vermächtnis iSd § 779 Abs 2 ABGB und fällt auch nicht unter die schon zu Lebzeiten des Verstorbenen auf dessen Vermögen haftenden Schulden und Lasten (§ 779 Abs 1 ABGB). Es ist daher bei der Berechnung des Pflichtteils nicht zu berücksichtigen.« Das Modell führt es (`Last.pflegevermaechtnis`, `abzugsfaehig779`).
* **§ 779, OGH RS0012926** (`ECLI:AT:OGH0002:1976:RS0012926`, 1Ob734/76, 15. 11. 1976, zuletzt 2Ob198/20m): Wenn Dienstleistungen im Hinblick auf die Zusage letztwilliger Bedenkung erbracht werden und die Zusage erfüllt wird, sei der Lohnanspruch ‚als eine Verbindlichkeit, die schon zu Lebzeiten des Erblassers auf dem Vermögen haftete‘, bei der Berechnung des reinen Nachlasses zu berücksichtigen; eine im letzten Willen verfügte Aufwertung des Lohnanspruchs bleibe außer Betracht. Das Modell führt es als Beispiel (`beispiele_779`). RS0012887 und RS0012889 betreffen den alten § 779 (Nacherbe, Deszendenz), nicht übertragen.
* **§ 786, OGH RS0134043** (`ECLI:AT:OGH0002:2022:RS0134043`, 2Ob220/21y, 27. 6. 2022, zuletzt 2Ob47/26i): »Der Auskunftsanspruch nach § 786 ABGB bezweckt, den Pflichtteilsberechtigten durch die Information über Schenkungen in die Lage zu versetzen, seinen Pflichtteilsanspruch der Höhe nach zu beziffern oder wenigstens ungefähr abzuschätzen, um ihm die klageweise Geltendmachung gegen den Verpflichteten zu ermöglichen.« Zweck, nicht modelliert.
* **§ 786, OGH RS0133354** (`ECLI:AT:OGH0002:2020:RS0133354`, 2Ob227/19z, 27. 11. 2020, zuletzt 2Ob47/26i): »Die Begründung des Auskunftsanspruchs erfordert, dass der Auskunftswerber Umstände behauptet und beweist, die auf pflichtteilsrelevante Zuwendungen des Erblassers schließen lassen.« Das Modell führt es (`Lesart.rechtsprechung`, Spannung). Weiter: »Beim Anspruch gegen einen (möglichen) Geschenknehmer sind Indizien erforderlich, dass der Erblasser die betreffende Person beschenkt hat.« Dass bei engem Familienkreis keine hohen Anforderungen gelten, ist nicht modelliert (Beweismaß).
* **§ 786, OGH RS0133355** (`ECLI:AT:OGH0002:2020:RS0133355`, 2Ob227/19z, 27. 11. 2020, zuletzt 2Ob223/25w): »Der Auskunftsanspruch erfasst jedenfalls alle Schenkungen, die nach § 783 ABGB hinzuzurechnen sind.« Und: »Eine Auskunftspflicht besteht hingegen nicht, wenn eine Hinzurechnung von vornherein ausgeschlossen werden kann.« Das Modell führt es (`Lesart.rechtsprechung`).
* **§ 786, OGH RS0143724, RS0143725** (je gelesen, 2Ob115/25p, 26. 3. 2026): Die Privatstiftung als Geschenknehmerin habe nach § 786 Fall 3 alle zur Ermittlung des Werts notwendigen Informationen zu erteilen, und in Analogie zu § 786 Fall 1 und 2 Auskunft über Begünstigte und Ausschüttungen, soweit diese auf dem Willen des Erblassers beruhen. Nicht modelliert (Inhalt der Auskunft, Analogie).
* **§ 786, OGH RS0035044, RS0019529, RS0106851, RS0004372, RS0008269** (je gelesen): Allgemeine Rechnungslegungspflicht nach Art XLII EGZPO und bäuerliche Hofschätzung. Nicht modelliert.
* **§ 778, übrige gelesene Rechtssätze** (RS0012431, RS0012890, RS0012870, RS0104323, RS0008700, RS0012873, RS0086005, RS0012932): betreffen den alten § 778, den Zeitpunkt des Erbfalls für die Rechtslage und die Berechnung des Schenkungspflichtteils (siehe `ABGB.Schenkungsanrechnung`); nicht übertragen. **§ 792, RS0127902** (`ECLI:AT:OGH0002:2012:RS0127902`, 2Ob41/11k, 24. 4. 2012): Anrechnungsanordnung des Erblassers; betrifft § 792 nicht unmittelbar, nicht modelliert.

## Spannungen

### § 786: Voraussetzungen des Auskunftsanspruchs
**Art:** Ergänzung

**Wortlaut:** § 786 „Wer berechtigt ist, die Hinzurechnung bestimmter Schenkungen zu verlangen, hat in Bezug auf diese einen Auskunftsanspruch gegen die Verlassenschaft, die Erben und den Geschenknehmer.“ (`NOR40173000`)

**Rechtsprechung:** OGH RS0133354 (2Ob227/19z, 27. 11. 2020): Die Begründung des Auskunftsanspruchs erfordere, »dass der Auskunftswerber Umstände behauptet und beweist, die auf pflichtteilsrelevante Zuwendungen des Erblassers schließen lassen«; RS0133355: »Eine Auskunftspflicht besteht hingegen nicht, wenn eine Hinzurechnung von vornherein ausgeschlossen werden kann.«

**Modell:** Der Wortlaut nennt nur die Berechtigung zur Hinzurechnung als Voraussetzung (`Lesart.wortlaut`: ja bei Berechtigung, sonst keine Aussage). Die Rechtsprechung verlangt zusätzlich Indizien und lässt die Pflicht bei von vornherein ausgeschlossener Hinzurechnung entfallen (`Lesart.rechtsprechung`). Die Lesarten gehen auseinander, wenn Berechtigung vorliegt, aber Indizien fehlen oder die Hinzurechnung ausgeschlossen ist (`lesarten_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 778 Abs 2 sagt „Bis zur Erfüllung des Geldpflichtteils stehen dem Pflichtteilsberechtigten die gesetzlichen Zinsen zu“; ab wann sie laufen, sagt der Wortlaut nicht (Todestag, Fälligkeit nach § 765 Abs 2 oder Anforderung). Das Modell sagt nur, dass sie vor der Erfüllung zustehen (`zinsanspruch778`), nicht ab wann; den Zinssatz („gesetzliche Zinsen“, § 1000) nimmt es als Eingabe (`zinsenCent`).
* § 778 Abs 1 sagt „gesamte Verlassenschaft genau beschrieben und geschätzt“; wer beschreibt und schätzt und nach welchen Methoden, sagt der Wortlaut nicht. Das Modell nimmt die Schätzung als Funktion des Zeitpunkts.
* § 779 Abs 1 nennt „Schulden und andere Lasten, die schon zu Lebzeiten des Verstorbenen auf dem Vermögen hafteten“; ob dazu Steuern des Erbfalls oder Erbschaftsteuer zählen, sagt der Wortlaut nicht. Das Modell nimmt die Einordnung als Eingabe (`Last`).
* § 779 Abs 1 verlangt für die Kosten, dass sie „nach dem Erbfall und vor der Einantwortung entstanden“ und „mit der Besorgung, Verwaltung und Abhandlung der Verlassenschaft verbunden“ sind; trifft eines nicht zu, sagt § 779 nichts. Das Modell gibt dann keine Aussage (`none`), nicht „nicht abziehbar“.
* § 779 Abs 2 sagt „ohne Rücksicht auf Vermächtnisse und andere aus dem letzten Willen entspringende Lasten“; was eine solche Last im Einzelnen ist (etwa Auflagen, Pflegevermächtnis, siehe RS0133432), sagt der Wortlaut nicht. Das Modell führt das Vermächtnis, das Pflegevermächtnis und die sonstige letztwillige Last getrennt.
* § 792 sagt „mehr als zwei Jahre vor seinem Tod“; genau zwei Jahre sind nicht „mehr als“ zwei Jahre. Das Modell gibt dann keine Aussage (`haftungsausschlussGrenze792`). Was § 792 bei einem Geschenknehmer aus dem Kreis der Pflichtteilsberechtigten sagt, sagt er nicht; das Modell gibt dort keine Aussage.

## Befunde

* **§ 779: Vermächtnisse, Pflegevermächtnisse und andere letztwillige Lasten ändern den reinen Nachlass und damit den Pflichtteil nicht (`letztwillige_last_aendert_nichts`); lebzeitige Lasten und Verlassenschaftskosten mindern ihn (`lebzeitige_last_mindert`); er sinkt nie unter null (`ueberschuldung_null`); ist bei einer Last offen, ob sie abzuziehen ist, ist der reine Nachlass offen (`none`, `beispiele_779`).**
* **§ 779 Abs 1: Kosten sind nur abziehbar, wenn alle drei Voraussetzungen erfüllt sind; sonst keine Aussage (`abzugsfaehig779_tabelle`).**
* **§ 778: Die Zinsen stehen bis zur Erfüllung zu; ihren Beginn nimmt das Modell als Eingabe (`zinsanspruch778_grenze`); ohne Antrag keine Aussage (`antrag778`).**
* **§ 786: Die Rechtsprechung verlangt zusätzlich Indizien und schließt bei von vornherein ausgeschlossener Hinzurechnung aus (`lesarten_weichen_ab`); gegen Verlassenschaft, Erben und Geschenknehmer, nicht gegen andere (`gegner786_tabelle`).**
* **§ 792: Die Haftung ist ausgeschlossen, wenn die Schenkung mehr als zwei Jahre vor dem Tod gemacht wurde und der Geschenknehmer nicht zum Kreis gehörte; sonst keine Aussage, bei genau zwei Jahren ebenso (`haftungsausschlussGrenze792`).**
* **Nicht-Leerheit:** `beispiele_778`, `beispiele_779`, `beispiele_786`, `beispiele_792` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent, Anteile werden abgerundet (`Erbrecht.Quote.centAnteil`). (2) Die Aktiva sind die frei vererblichen Vermögenswerte im Todeszeitpunkt (RS0153209) als Eingabe; die Pflichtteilsquote (§§ 756 bis 760) ist Eingabe. (3) Zinsen werden als einfache Zinsen mit einem Jahr zu 365 Tagen und einem Zinssatz in Basispunkten je Jahr gerechnet, abgerundet; ob und wie das Gesetz im Einzelnen rechnet, ist nicht Gegenstand von § 778. (4) Die Hinzurechnung von Schenkungen zum Nachlass (§§ 781 bis 791) fließt nicht in `pflichtteilCent` ein.

## Nicht modelliert

* § 778 Abs 2 Satz 1: der Stichtag Todestag („Die Schätzung hat auf den Todestag des Verstorbenen abzustellen“); die Aktiva sind als Wert am Todestag Eingabe, eine Funktion dafür würde nur die Eingabe wiederholen.
* § 778 Abs 1: das Verfahren der Beschreibung und Schätzung, Bewertungsmethoden; Abs 2 Satz 2: Beginn der Zinsen (Eingabe `beginn`; weder Todestag noch Fälligkeit nach § 765 Abs 2 ist festgelegt) und Höhe im Einzelnen.
* § 779: die Einordnung einer Last als schon zu Lebzeiten auf dem Vermögen haftend (Eingabe), Erbschaftsteuer, Pflichtteilsansprüche anderer als Last; Reihenfolge bei Überschuldung.
* § 786: „bestimmter Schenkungen“ und „in Bezug auf diese“ (der Gegenstand der Auskunft, welche Schenkungen), der Inhalt der Auskunft, Rechnungslegung und eidesstattliche Erklärung (Art XLII EGZPO), Auskunftsverpflichtung der Privatstiftung (RS0143724, RS0143725), der Zweck (RS0134043), Beweismaß bei engem Familienkreis, die Geltendmachung im Prozess.
* § 792: „wirklich gemacht“ (Zeitpunkt der Schenkung nach § 788; die Eingabe `schenkung` ist dieser Zeitpunkt), der Kreis der Pflichtteilsberechtigten nach § 757 (Eingabe), die Frist im Verhältnis zu den anderen Schenkungsfristen (§ 782), die Rechtsfolge der Haftung im Einzelnen (siehe `ABGB.Schenkungsanrechnung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 778, 779, 786, 792 ABGB (Ermittlung und Berechnung des Pflichtteils, Auskunftsanspruch, Haftung des Geschenknehmers nach zwei Jahren), OGH RS0153209, RS0133432, RS0133354, RS0133355 | `abzugsfaehig779_tabelle`, `letztwillige_last_aendert_nichts`, `lebzeitige_last_mindert`, `ueberschuldung_null`, `lesarten_weichen_ab`, `haftungsausschlussGrenze792`

namespace AustrianLawLean.ABGB.PflichtteilBerechnungAuskunft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.Erbrecht (Quote)

/-! ## §§ 778, 779: Ermittlung und Berechnung -/

/-- § 778 Abs 1: Auf Antrag eines Pflichtteilsberechtigten wird die gesamte Verlassenschaft beschrieben und geschätzt (`some true`); ohne Antrag trifft § 778 keine Aussage (`none`). -/
def antrag778 (antragVorhanden : Bool) : Option Bool :=
  if antragVorhanden then some true else none

/-- § 778 Abs 2 Satz 2: Bis zur Erfüllung des Geldpflichtteils stehen die gesetzlichen Zinsen zu. Ab wann die Zinsen laufen, sagt der Wortlaut nicht (Todestag, Fälligkeit nach § 765 Abs 2 oder Anforderung) und ich habe keinen Rechtssatz dazu gelesen; der Beginn ist deshalb Eingabe des Aufrufers. An einem Tag ab `beginn` und vor dem Erfüllungstag stehen sie zu (`some true`); davor sowie am Erfüllungstag und danach trifft die Norm keine Aussage (`none`). -/
def zinsanspruch778 (beginn erfuellung heute : Datum) : Option Bool :=
  if Datum.le beginn heute && Datum.lt heute erfuellung then some true else none

/-- § 778 Abs 2 Satz 2: Einfache Zinsen in Cent für `tage` Tage, Zinssatz in Basispunkten je Jahr (400 Basispunkte sind vier Prozent), ein Jahr zu 365 Tagen, abgerundet. Der Zinssatz ist Eingabe („gesetzliche Zinsen“). -/
def zinsenCent (kapitalCent satzBasispunkte tage : Nat) : Nat :=
  kapitalCent * satzBasispunkte * tage / (10000 * 365)

/-- Art einer Last, die bei der Berechnung des Pflichtteils in Betracht kommt (§ 779). -/
inductive Last where
  /-- Schulden und andere Lasten; `hafteteZuLebzeiten`: sie hafteten schon zu Lebzeiten des Verstorbenen auf dem Vermögen (§ 779 Abs 1). -/
  | lebzeitig (hafteteZuLebzeiten : Bool)
  /-- Kosten der Verlassenschaft (§ 779 Abs 1): nach dem Erbfall entstanden, vor der Einantwortung entstanden, mit Besorgung, Verwaltung und Abhandlung verbunden. -/
  | kosten (nachErbfallEntstanden vorEinantwortungEntstanden mitAbhandlungVerbunden : Bool)
  /-- Vermächtnis (§ 779 Abs 2). -/
  | vermaechtnis
  /-- Pflegevermächtnis (§§ 677 f, nach RS0133432 ein Vermächtnis im Sinn von § 779 Abs 2). -/
  | pflegevermaechtnis
  /-- Andere aus dem letzten Willen entspringende Last (§ 779 Abs 2). -/
  | letztwilligeLast
  deriving DecidableEq, Repr

/-- § 779: Wird die Last von der Verlassenschaft abgezogen? `some true`: ja (Abs 1; Voraussetzungen erfüllt); `some false`: nein, die Last bleibt unberücksichtigt (Abs 2); `none`: keine Aussage (Voraussetzungen von Abs 1 nicht erfüllt). -/
def abzugsfaehig779 : Last → Option Bool
  | .lebzeitig h => if h then some true else none
  | .kosten a b c => if a && b && c then some true else none
  | .vermaechtnis => some false
  | .pflegevermaechtnis => some false
  | .letztwilligeLast => some false

/-- Summe der nach § 779 abgezogenen Lasten in Cent (Posten: Art und Betrag). Ist bei einer Last offen, ob sie abzuziehen ist (`abzugsfaehig779` ist `none`), trifft § 779 keine Aussage über die Summe: `none`. -/
def abzug779 (lasten : List (Last × Nat)) : Option Nat :=
  if lasten.any (fun p => (abzugsfaehig779 p.1).isNone) then none
  else some (lasten.map fun p => if abzugsfaehig779 p.1 = some true then p.2 else 0).sum

/-- § 779: Reiner Nachlass in Cent: die Aktiva (RS0153209: frei vererbliche Vermögenswerte im Todeszeitpunkt) abzüglich der nach § 779 Abs 1 abziehbaren Lasten, nie unter null; `none`, wenn bei einer Last offen ist, ob sie abzuziehen ist. -/
def reinerNachlassCent (aktivaCent : Nat) (lasten : List (Last × Nat)) : Option Nat :=
  (abzug779 lasten).map fun a => aktivaCent - min aktivaCent a

/-- §§ 778, 779: Pflichtteil in Cent aus dem reinen Nachlass nach der gegebenen Pflichtteilsquote (ohne Hinzurechnung von Schenkungen); `none`, wenn der reine Nachlass offen ist. -/
def pflichtteilCent (quote : Quote) (aktivaCent : Nat) (lasten : List (Last × Nat)) : Option Nat :=
  (reinerNachlassCent aktivaCent lasten).map fun n => Quote.centAnteil n quote

/-- **Befund (§ 779 Abs 1):** Die Voraussetzungen der Kosten müssen alle drei erfüllt sein; Lasten, die schon zu Lebzeiten hafteten, werden abgezogen; letztwillige Lasten nie. -/
theorem abzugsfaehig779_tabelle :
    abzugsfaehig779 (.lebzeitig true) = some true ∧ abzugsfaehig779 (.lebzeitig false) = none ∧
    abzugsfaehig779 (.kosten true true true) = some true ∧ abzugsfaehig779 (.kosten false true true) = none ∧
    abzugsfaehig779 (.kosten true false true) = none ∧ abzugsfaehig779 (.kosten true true false) = none ∧
    abzugsfaehig779 .vermaechtnis = some false ∧ abzugsfaehig779 .pflegevermaechtnis = some false ∧
    abzugsfaehig779 .letztwilligeLast = some false := by
  decide

/-- Hilfssatz: Eine Last, die nach § 779 Abs 2 nie abgezogen wird, ändert die Summe der Abzüge nicht. -/
theorem abzug779_cons_nie (l : Last) (h : abzugsfaehig779 l = some false) (b : Nat) (lasten : List (Last × Nat)) :
    abzug779 ((l, b) :: lasten) = abzug779 lasten := by
  unfold abzug779
  simp only [List.any_cons, h, Option.isNone_some, Bool.false_or]
  congr 2
  simp [List.map_cons, List.sum_cons, h]

/-- **Befund (§ 779 Abs 2):** Ein Vermächtnis, ein Pflegevermächtnis oder eine andere letztwillige Last ändert den reinen Nachlass nicht, gleich wie hoch sie ist. -/
theorem letztwillige_last_aendert_nichts (aktiva : Nat) (lasten : List (Last × Nat)) (b : Nat) :
    reinerNachlassCent aktiva ((.vermaechtnis, b) :: lasten) = reinerNachlassCent aktiva lasten ∧
    reinerNachlassCent aktiva ((.pflegevermaechtnis, b) :: lasten) = reinerNachlassCent aktiva lasten ∧
    reinerNachlassCent aktiva ((.letztwilligeLast, b) :: lasten) = reinerNachlassCent aktiva lasten := by
  unfold reinerNachlassCent
  rw [abzug779_cons_nie _ rfl, abzug779_cons_nie _ rfl, abzug779_cons_nie _ rfl]
  simp

/-- **Befund (§ 779 Abs 1):** Eine lebzeitige Last mindert den reinen Nachlass um ihren Betrag, soweit die Aktiva reichen; ein Cent mehr Last mindert um einen Cent mehr. -/
theorem lebzeitige_last_mindert (aktiva b : Nat) (h : b ≤ aktiva) :
    reinerNachlassCent aktiva [(.lebzeitig true, b)] = some (aktiva - b) ∧
    reinerNachlassCent aktiva [(.kosten true true true, b)] = some (aktiva - b) := by
  simp [reinerNachlassCent, abzug779, abzugsfaehig779]
  omega

/-- **Befund (§ 779, Grenze beidseitig):** Übersteigen die Lasten die Aktiva um einen Cent, ist der reine Nachlass null; decken sie sie genau, null; bleibt ein Cent übrig, ein Cent. -/
theorem ueberschuldung_null :
    reinerNachlassCent 1000 [(.lebzeitig true, 1001)] = some 0 ∧ reinerNachlassCent 1000 [(.lebzeitig true, 1000)] = some 0 ∧
    reinerNachlassCent 1000 [(.lebzeitig true, 999)] = some 1 := by
  decide

/-- **Befund (§ 778 Abs 2 Satz 2, Grenze beidseitig):** Vom gewählten Beginn bis einen Tag vor der Erfüllung stehen die Zinsen zu, einen Tag vor dem Beginn, am Erfüllungstag und danach keine Aussage. -/
theorem zinsanspruch778_grenze :
    zinsanspruch778 ⟨2025, 3, 15⟩ ⟨2026, 6, 15⟩ ⟨2026, 6, 14⟩ = some true ∧ zinsanspruch778 ⟨2025, 3, 15⟩ ⟨2026, 6, 15⟩ ⟨2026, 6, 15⟩ = none ∧
    zinsanspruch778 ⟨2025, 3, 15⟩ ⟨2026, 6, 15⟩ ⟨2026, 6, 16⟩ = none ∧
    zinsanspruch778 ⟨2025, 3, 15⟩ ⟨2026, 6, 15⟩ ⟨2025, 3, 15⟩ = some true ∧
    zinsanspruch778 ⟨2025, 3, 15⟩ ⟨2026, 6, 15⟩ ⟨2025, 3, 14⟩ = none := by
  decide +kernel

/-- **Befund (§ 778 Abs 2):** Ohne Zeit oder ohne Zinssatz keine Zinsen; Zinsen wachsen mit der Zeit (nicht streng wegen der Rundung). -/
theorem zinsenCent_monoton (k s t1 t2 : Nat) (h : t1 ≤ t2) : zinsenCent k s t1 ≤ zinsenCent k s t2 ∧ zinsenCent k s 0 = 0 ∧ zinsenCent k 0 t1 = 0 := by
  refine ⟨?_, by simp [zinsenCent], by simp [zinsenCent]⟩
  unfold zinsenCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- **Beispiele (§ 778, jeder Ausgang):** Antrag oder nicht; 100 000 Cent zu 400 Basispunkten für 365 Tage: 4000 Cent. -/
theorem beispiele_778 :
    antrag778 true = some true ∧ antrag778 false = none ∧ zinsenCent 100000 400 365 = 4000 ∧
    zinsenCent 100000 400 364 = 3989 ∧ zinsenCent 10000000 400 365 = 400000 ∧
    zinsanspruch778 ⟨2025, 3, 15⟩ ⟨2026, 6, 15⟩ ⟨2026, 1, 1⟩ = some true := by
  decide +kernel

/-- **Beispiele (§ 779, jeder Ausgang):** Aktiva 100 000 Cent, lebzeitige Last 20 000, Kosten 5000, Vermächtnis 30 000 (bleibt außer Betracht): reiner Nachlass 75 000, Pflichtteil bei Viertel 18 750; RS0012926: der Lohnanspruch zählt als lebzeitige Last, seine letztwillige Aufwertung nicht. -/
theorem beispiele_779 :
    reinerNachlassCent 100000 [(.lebzeitig true, 20000), (.kosten true true true, 5000), (.vermaechtnis, 30000)] = some 75000 ∧
    pflichtteilCent Quote.viertel 100000 [(.lebzeitig true, 20000), (.kosten true true true, 5000), (.vermaechtnis, 30000)] = some 18750 ∧
    reinerNachlassCent 100000 [(.lebzeitig true, 10000), (.letztwilligeLast, 5000)] = some 90000 ∧
    reinerNachlassCent 100000 [(.pflegevermaechtnis, 40000)] = some 100000 ∧
    reinerNachlassCent 100000 [(.kosten true false true, 5000)] = none ∧
    reinerNachlassCent 100000 [(.lebzeitig false, 5000), (.lebzeitig true, 1000)] = none ∧
    pflichtteilCent Quote.viertel 100000 [(.kosten true false true, 5000)] = none := by
  decide +kernel

/-! ## § 786: Auskunftsanspruch -/

/-- Lesarten von § 786: Wortlaut oder Rechtsprechung (RS0133354, RS0133355). -/
inductive Lesart where
  /-- Der Wortlaut von § 786. -/
  | wortlaut
  /-- Die Rechtsprechung RS0133354, RS0133355. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Gegner des Auskunftsanspruchs. -/
inductive Gegner where
  /-- Die Verlassenschaft. -/
  | verlassenschaft
  /-- Die Erben. -/
  | erben
  /-- Der Geschenknehmer. -/
  | geschenknehmer
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 786: Gegen wen richtet sich der Auskunftsanspruch? Gegen die Verlassenschaft, die Erben und den Geschenknehmer (`some true`); über andere Personen sagt § 786 nichts (`none`). -/
def gegner786 : Gegner → Option Bool
  | .andere => none
  | _ => some true

/-- § 786: Hat der Berechtigte (`berechtigt`: berechtigt, die Hinzurechnung bestimmter Schenkungen zu verlangen) einen Auskunftsanspruch gegen den Gegner? Wortlaut: bei Berechtigung ja, sonst offen. Rechtsprechung: bei Berechtigung nur, wenn Indizien für pflichtteilsrelevante Zuwendungen behauptet und bewiesen sind (`indizien`) und die Hinzurechnung nicht von vornherein ausgeschlossen ist (`vonVornhereinAusgeschlossen`); sonst offen. -/
def auskunft786 (l : Lesart) (g : Gegner) (berechtigt indizien vonVornhereinAusgeschlossen : Wertung) : Wertung :=
  match gegner786 g with
  | some true =>
    (match berechtigt with
     | ja =>
       (match l with
        | .wortlaut => ja
        | .rechtsprechung => und indizien (nicht vonVornhereinAusgeschlossen))
     | _ => offen)
  | _ => offen

/-- **Befund (§ 786):** Gegen Verlassenschaft, Erben und Geschenknehmer; gegen andere keine Aussage. -/
theorem gegner786_tabelle :
    gegner786 .verlassenschaft = some true ∧ gegner786 .erben = some true ∧ gegner786 .geschenknehmer = some true ∧
    gegner786 .andere = none := by
  decide

/-- **Befund (Spannung, RS0133354, RS0133355):** Der Wortlaut gibt bei Berechtigung ja; die Rechtsprechung nein, wenn Indizien fehlen oder die Hinzurechnung von vornherein ausgeschlossen ist; bei Indizien und möglicher Hinzurechnung stimmen sie überein; ohne Berechtigung beide offen. -/
theorem lesarten_weichen_ab :
    auskunft786 .wortlaut .erben ja nein nein = ja ∧ auskunft786 .rechtsprechung .erben ja nein nein = nein ∧
    auskunft786 .wortlaut .erben ja ja ja = ja ∧ auskunft786 .rechtsprechung .erben ja ja ja = nein ∧
    auskunft786 .wortlaut .erben ja ja nein = ja ∧ auskunft786 .rechtsprechung .erben ja ja nein = ja ∧
    auskunft786 .wortlaut .geschenknehmer nein ja nein = offen ∧ auskunft786 .rechtsprechung .geschenknehmer nein ja nein = offen ∧
    auskunft786 .wortlaut .andere ja ja nein = offen ∧ auskunft786 .rechtsprechung .andere ja ja nein = offen := by
  decide

/-- **Beispiele (§ 786, jeder Ausgang):** ja, nein und offen kommen vor. -/
theorem beispiele_786 :
    auskunft786 .rechtsprechung .verlassenschaft ja ja nein = ja ∧
    auskunft786 .rechtsprechung .geschenknehmer ja nein nein = nein ∧
    auskunft786 .rechtsprechung .erben ja offen nein = offen ∧
    auskunft786 .rechtsprechung .erben offen ja nein = offen := by
  decide

/-! ## § 792: Haftung des Geschenknehmers -/

/-- § 792: Ist die Haftung des Geschenknehmers ausgeschlossen? `some true`: ja, wenn er im Zeitpunkt der Schenkung nicht zum Kreis der pflichtteilsberechtigten Personen gehörte und die Schenkung mehr als zwei Jahre vor dem Tod wirklich gemacht wurde (der Tag zwei Jahre nach der Schenkung liegt vor dem Todestag); sonst keine Aussage (`none`). -/
def haftungAusgeschlossen792 (gehoerteZumKreis : Bool) (schenkung tod : Datum) : Option Bool :=
  if !gehoerteZumKreis && Datum.lt (Datum.plusJahre schenkung 2) tod then some true else none

/-- **Befund (§ 792, Grenze beidseitig):** Genau zwei Jahre vor dem Tod keine Aussage, einen Tag mehr ausgeschlossen; gehörte der Geschenknehmer zum Kreis, keine Aussage. -/
theorem haftungsausschlussGrenze792 :
    haftungAusgeschlossen792 false ⟨2023, 3, 15⟩ ⟨2025, 3, 15⟩ = none ∧
    haftungAusgeschlossen792 false ⟨2023, 3, 15⟩ ⟨2025, 3, 16⟩ = some true ∧
    haftungAusgeschlossen792 false ⟨2023, 3, 15⟩ ⟨2025, 3, 14⟩ = none ∧
    haftungAusgeschlossen792 true ⟨2023, 3, 15⟩ ⟨2030, 1, 1⟩ = none := by
  decide +kernel

/-- **Beispiele (§ 792, jeder Ausgang):** Schenkung am 29. 2. 2024: zwei Jahre später ist der 28. 2. 2026 (Klemmregel), Tod am 1. 3. 2026 ist mehr als zwei Jahre danach. -/
theorem beispiele_792 :
    haftungAusgeschlossen792 false ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = some true ∧
    haftungAusgeschlossen792 false ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = none ∧
    haftungAusgeschlossen792 true ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.ABGB.PflichtteilBerechnungAuskunft
