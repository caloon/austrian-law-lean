import AustrianLawLean.StGB.Ehre

/-!
# Strafbare Handlungen gegen den öffentlichen Frieden (§§ 274, 275, 279, 280, 282, 284, 285 StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 274 (`NOR40177270`), § 275 (`NOR40023140`), § 279 (`NOR12029828`), § 280 (`NOR12039334`), § 282 (`NOR12029831`), § 284 (`NOR40173727`), § 285 (`NOR12029834`).
Das Modul behandelt die Delikte des Zwanzigsten Abschnitts, die nicht Vereinigungen oder Terrorismus betreffen (diese stehen in `StGB.KriminelleVereinigung` und `StGB.Terrorismus`). Strafrahmen und Ergebnistyp sind bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die allgemeinen Bausteine anderer Pakete werden nur im Text genannt.

Zitate:
* **§ 274 StGB:** „Wer wissentlich an einer Zusammenkunft vieler Menschen teilnimmt, die darauf abzielt, dass durch ihre vereinten Kräfte ein Mord (§ 75), ein Totschlag (§ 76), eine Körperverletzung (§§ 84 bis 87) oder eine schwere Sachbeschädigung nach § 126 Abs. 1 Z 5 oder Abs. 2 begangen werde, ist, wenn es zu einer solchen Gewalttat gekommen ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „Wer an einer solchen Zusammenkunft führend oder dadurch teilnimmt, dass er zur Begehung einer der im Abs. 1 angeführten strafbaren Handlungen aufstachelt, oder als Teilnehmer eine solche strafbare Handlung ausführt oder zu ihrer Ausführung beiträgt (§ 12), ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer sich freiwillig aus der Zusammenkunft zurückzieht oder ernstlich zurückzuziehen sucht, bevor sie zu einer Gewaltanwendung geführt hat, es sei denn, dass er an der Zusammenkunft in der in Abs. 2 umschriebenen Weise teilgenommen hat.“
* **§ 275 StGB:** „Wer die Bevölkerung oder einen großen Personenkreis durch eine Drohung mit einem Angriff auf Leben, Gesundheit, körperliche Unversehrtheit, Freiheit oder Vermögen in Furcht und Unruhe versetzt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ […] „Hat die Tat“ […] „eine schwere oder längere Zeit anhaltende Störung des öffentlichen Lebens,“ […] „eine schwere Schädigung des Wirtschaftslebens oder“ […] „den Tod eines Menschen oder die schwere Körperverletzung (§ 84 Abs. 1) einer größeren Zahl von Menschen zur Folge oder sind durch die Tat viele Menschen in Not versetzt worden, so ist der Täter mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ […] „Hat die Tat aber den Tod einer größeren Zahl von Menschen nach sich gezogen, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 279 StGB:** „Wer unbefugt eine bewaffnete oder zur Bewaffnung bestimmte Verbindung aufstellt oder eine bestehende Verbindung bewaffnet, sich in dieser Verbindung führend betätigt, für sie Mitglieder wirbt, aushebt oder militärisch oder sonst zum Kampf ausbildet oder die Verbindung mit Kampfmitteln, Verkehrsmitteln oder Einrichtungen zur Nachrichtenübermittlung ausrüstet oder mit Geldmitteln oder sonst in erheblicher Weise unterstützt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, alles, was ihm von der Verbindung und ihren Plänen bekannt ist, zu einer Zeit, da es noch geheim ist, einer solchen Behörde aufdeckt.“
* **§ 280 StGB:** „Wer Waffen, Munition oder andere Kampfmittel an sich bringt, besitzt oder einem anderen verschafft, um eine größere Zahl von Menschen zum Kampf auszurüsten, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, die Kampfmittel auf Dauer unbrauchbar macht, einer solchen Behörde übergibt oder es ihr ermöglicht, der Kampfmittel habhaft zu werden.“
* **§ 282 StGB:** „Wer in einem Druckwerk, im Rundfunk oder sonst auf eine Weise, daß es einer breiten Öffentlichkeit zugänglich wird, zu einer mit Strafe bedrohten Handlung auffordert, ist, wenn er nicht als an dieser Handlung Beteiligter (§ 12) mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer auf die im Abs. 1 bezeichnete Weise eine vorsätzlich begangene, mit einer ein Jahr übersteigenden Freiheitsstrafe bedrohte Handlung in einer Art gutheißt, die geeignet ist, das allgemeine Rechtsempfinden zu empören oder zur Begehung einer solchen Handlung aufzureizen.“
* **§ 284 StGB:** „Wer eine Versammlung, einen Aufmarsch oder eine ähnliche Kundgebung, die nicht verboten sind, mit Gewalt oder durch Drohung mit Gewalt verhindert oder sprengt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 285 StGB:** „Wer eine nicht verbotene Versammlung dadurch verhindert oder erheblich stört, daß er“ […] „den Versammlungsraum unzugänglich macht,“ […] „eine zur Teilnahme berechtigte Person am Zutritt hindert oder ihr den Zutritt erschwert oder ihr die Teilnahme an der Versammlung durch schwere Belästigungen unmöglich macht oder erschwert,“ […] „in die Versammlung unbefugt eindringt oder“ […] „eine zur Leitung oder Aufrechterhaltung der Ordnung berufene Person verdrängt oder sich einer ihrer auf den Verlauf der Versammlung bezüglichen Anordnungen tätlich widersetzt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 274 (6 Treffer), § 275 (4), § 279 (3), § 280 (45, mehr als zehn: nur die ersten zehn gelesen), § 282 (7), § 284 (0), § 285 (0). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0111520 (Rechtskraft bei Tateinheit, Verfahrensrecht), RS0088004 (zu § 12 SGG, nicht § 279), RS0095833 (Belehrung der Geschworenen, Einzelfall), RS0081959 und RS0096008 (Magazine und Bajonette als Einzelfälle), RS0089809, RS0090468, RS0089888 und RS0089925 (Anstiftung und Bestimmung, Verhältnis zu § 12, nicht Gegenstand), RS0104713 (Entscheidung eines deutschen Oberlandesgerichts, kein österreichischer Rechtssatz).
* **§ 274, OGH RS0128764** (`ECLI:AT:OGH0002:2013:RS0128764`, 2013-01-31): »Das Erfordernis tatsächlicher Gewaltanwendung ist objektive Bedingung der Strafbarkeit.« Im Modell die Wertung `gewalttatEingetreten`. Nach demselben Rechtssatz genügt es, dass die Tat von irgendjemandem unter dem Einfluss der Zusammenrottung begangen worden ist, auch als Versuch.
* **§ 274, OGH RS0125690** (`ECLI:AT:OGH0002:2010:RS0125690`, 2010-02-11): »Bereits jede Teilnahme an einer auf die Begehung der in §274Abs1StGB genannte Straftaten abzielenden Zusammenrottung einer Menschenmenge verwirklicht den Grundtatbestand des Landfriedensbruchs, ohne dass es darauf ankommt, ob der einzelne Teilnehmer selbst Gewalttaten begangen hat.«
* **§ 274, OGH RS0153214** (`ECLI:AT:OGH0002:2026:RS0153214`, 2026-09-22): »An einer Zusammenkunft iSd § 274 Abs 1 StGB nimmt nur derjenige teil, der ihr freiwillig zugehört, sich ihr also ohne Zwang anschließt oder in ihr bleibt, obwohl er sie verlassen könnte.« Im Modell Teil der Wertung `nimmtTeil`.
* **§ 274, OGH RS0123818** (`ECLI:AT:OGH0002:2008:RS0123818`, 2008-11-04): »100 Personen stellen jedenfalls eine Menschenmenge im Sinn des § 274 Abs 1 StGB dar. Eine Mindestanzahl von Verletzten sieht der Tatbestand nicht vor.« Eine Zahl, ab der „viele“ Menschen vorliegen, nennt der Rechtssatz nicht; das Modell setzt keine Schwelle.
* **§ 274, OGH RS0153213** (`ECLI:AT:OGH0002:2026:RS0153213`, 2026-09-22): »Begeht ein Teilnehmer oder Beteiligter an einer Zusammenkunft vieler Menschen iSd § 274 Abs 1 StGB eine der von § 274 StGB erfassten strafbaren Handlungen als unmittelbarer Täter, Bestimmungs- oder Beitragstäter, treten diese beiden Tatbestände zueinander in echte Idealkonkurrenz.« Konkurrenzen sind nicht modelliert.
* **§ 275, OGH RS0095938** (`ECLI:AT:OGH0002:1977:RS0095938`, 2014-04-23): »"Bevölkerung" ist die Einwohnerschaft eines Gebiets (Bundesgebiet oder Teile hievon: Länder, Bezirke, Gemeinden).« Nach demselben Rechtssatz scheiden kleine Personengruppen wie eine Dorfgemeinschaft oder mehrere Familien als Schutzobjekte aus.
* **§ 275, OGH RS0095949** (`ECLI:AT:OGH0002:1977:RS0095949`, 1977-05-11): »Alternativer Mischtatbestand: "Bevölkerung" und "großer Personenkreis" sind einander gleichgesetzt, es handelt sich um beliebig vertauschbare, rechtlich gleichwertige Tatobjekte.« Im Modell eine Wertung für beide.
* **§ 275, OGH RS0117465** (`ECLI:AT:OGH0002:2003:RS0117465`, 2003-03-18): »Der subjektive Tatbestand des § 275 StGB erfordert den (zumindest bedingten) Vorsatz des Täters, die Bevölkerung oder einen großen Personenkreis in Furcht und Unruhe zu versetzen.« Im Modell die Wertung `vorsatzFurchtUnruhe`.
* **§ 275, OGH RS0106583** (`ECLI:AT:OGH0002:1997:RS0106583`, 2012-07-10): »(Versuchter) Landzwang durch die Drohung, Österreich mit Plutonium zu verseuchen.« Ein Einzelfall des Versuchs; Versuch ist nicht modelliert.
* **§ 279, OGH RS0095840** (`ECLI:AT:OGH0002:1975:RS0095840`, 2022-12-06): »Eine Unterstützung in erheblicher Weise im Sinne des § 279 Abs 1 StGB letzter Fall kann auch dann vorliegen, wenn die im Sinne der bewaffneten Verbindung entfalteten Tätigkeiten sich erst in ihrer Gesamtheit als erhebliche Unterstützung darstellen.« Im Modell eine Wertung für die Handlung als Ganzes.
* **§ 280, OGH RS0066542** (`ECLI:AT:OGH0002:1978:RS0066542`, 2025-05-06): »Eine stringente ziffernmäßige Abgrenzung des Begriffs der "größeren Zahl" (zum Beispiel zehn) ist bedenklich, weil der Gesetzgeber selbst eine bestimmte Zahl hätte angeben können.« Das Modell setzt keine Zahl; die „größere Zahl“ ist eine Wertung.
* **§ 280, OGH RS0095842** (`ECLI:AT:OGH0002:1978:RS0095842`, 1996-01-30): »Verlangt nicht den Vorsatz, den betreffenden Vorrat an Waffen tatsächlich zum Kampf zu verwenden und dadurch den öffentlichen Frieden zu stören.« Im Modell kein Merkmal dafür.
* **§ 280, OGH RS0095876** (`ECLI:AT:OGH0002:1984:RS0095876`, 1996-01-30): »Nur gänzlich veraltete Kampfmittel, nicht aber bloß unmodern gewordene Waffen, fallen nicht unter den Tatbestand des § 280 Abs 1 StGB.« Im Modell Teil der Wertung `kampfmittel`.
* **§ 280, OGH RS0107586** (`ECLI:AT:OGH0002:1997:RS0107586`, 1997-04-22): »Sprengstoff ist schon für sich allein ein Kampfmittel in Sinne des § 280 StGB.«
* **§ 280, OGH RS0083532** (`ECLI:AT:OGH0002:1996:RS0083532`, 1996-01-30): »Sobald der für die Waffensammlung Verantwortliche mehr als die nach der Waffenbesitzkarte (oder dem Waffenpaß) zulässige Anzahl von Faustfeuerwaffen besitzt und diese Waffen für sich allein oder zusammen mit anderen Kampfmitteln ausreichen, um eine größere Zahl von Menschen zum Kampf auszurüsten, wird auch der Besitz der an sich erlaubten Anzahl von Faustfeuerwaffen rechtswidrig, weil durch diese Ansammlung von Waffen die von § 280 Abs 1 StGB verpönte abstrakte Gefahrenlage geschaffen wird.« Waffenrechtliche Erlaubnisse sind nicht modelliert.
* **§ 282, OGH RS0120218** (`ECLI:AT:OGH0002:2005:RS0120218`, 2024-04-23): »Eine mit gerichtlicher Strafe bedrohte Handlung liegt nur dann vor, wenn sowohl der objektive als auch der subjektive Tatbestand erfüllt sind.« Im Modell Teil der Wertungen `strafbareHandlung` und `gutgeheisseneHandlungStrafbar`.
* **§ 282, OGH RS0096076** (`ECLI:AT:OGH0002:1989:RS0096076`, 1989-12-21): »Zur Bezeichnung der Tat, die mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht ist und gutgeheißen wird, genügt die Anführung jener tatsächlichen Umstände, welche diese Strafdrohung nach sich ziehen.« Eine Aussage zu Höchst- oder Mindeststrafe enthält der Rechtssatz nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 274 Abs 2 sagt „an einer solchen Zusammenkunft“ und nennt weder „wissentlich“ noch die Bedingung „wenn es zu einer solchen Gewalttat gekommen ist“; RS0128764 nennt das Erfordernis der Gewalttat allgemein eine objektive Bedingung der Strafbarkeit, ohne Abs 2 ausdrücklich zu nennen. Das Modell führt die Lesart als eigene Wertung `abs2WieAbs1` (offen, bis sie jemand setzt); solange sie offen ist und die Gewalttat nicht feststeht, ist Abs 2 nicht entschieden.
* § 274 Abs 3 nimmt von Abs 1 aus, wer sich zurückzieht, „es sei denn, dass er … in der in Abs. 2 umschriebenen Weise teilgenommen hat“; das Modell lässt den Rücktritt nur zu, wenn die Teilnahme nach Abs 2 verneint ist.
* § 275 Abs 3 sagt „Hat die Tat aber den Tod einer größeren Zahl von Menschen nach sich gezogen“; Abs 2 Z 3 nennt schon den Tod eines Menschen. Das Modell nimmt für den Fall beider Folgen den Rahmen des Abs 3.
* § 282 Abs 2: „mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht“ nennt weder Höchst- noch Mindeststrafe; das Modell nimmt die Obergrenze des Strafrahmens der gutgeheißenen Handlung (Annahme).
* § 280 Abs 1: „größere Zahl von Menschen“ hat keine gesetzliche Zahl; RS0066542 warnt vor einer Ziffer.

## Befunde

* **Landfriedensbruch (`zusammenrottung_bedingung_der_strafbarkeit`, `zusammenrottung_abs2_ohne_gewalttat`):** Für Abs 1 ist die tatsächliche Gewalttat eine objektive Bedingung der Strafbarkeit (RS0128764): Ein Nein darauf macht den Tatbestand zum Nein, ein offenes Ergebnis bleibt offen (zu Abs 2: `zusammenrottung_abs2_ohne_gewalttat`). Der Rahmen steigt von zwei auf drei Jahre (`friedensstoerung_rahmen_grenzen`).
* **Rücktritt (`zusammenrottung_ruecktritt`):** Wer sich freiwillig vor der Gewaltanwendung zurückzieht, ist nach Abs 1 nicht zu bestrafen, wenn er nicht nach Abs 2 teilgenommen hat.
* **Landzwang (`landzwang_rahmen_nach_folgen`):** Grundrahmen bis drei Jahre, bei schwerer Folge sechs Monate bis fünf Jahre, bei Tod einer größeren Zahl ein bis zehn Jahre; bleibt eine Folge offen, steht der Rahmen nicht fest.
* **Ansammeln von Kampfmitteln (`kampfmittel_ohne_absicht_kein_tatbestand`, `kampfmittel_reue`):** Ohne die Absicht, eine größere Zahl von Menschen zum Kampf auszurüsten, ist der Tatbestand nicht erfüllt; tätige Reue hebt die Strafbarkeit auf.
* **Aufforderung und Gutheißung (`aufforderung_gutheissung_schwelle`):** Die Schwelle „ein Jahr übersteigend“ ist beidseitig geprüft: Höchststrafe zwölf Monate genügen nicht, dreizehn schon.
* **Versammlung (`versammlung_verbotene_nicht_geschuetzt`):** Eine verbotene Versammlung ist nicht geschützt: Das ergibt sich aus „nicht verbotene“ im Wortlaut der §§ 284 und 285.

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.
* § 274: Der Täter ist nach Abs 2 zu beurteilen, wenn dessen Merkmale vorliegen; ob die Gewalttat eingetreten sein muss, hängt von der Lesart `abs2WieAbs1` ab (Entscheidung des Aufrufers); ohne Angabe steht das Ergebnis dann nicht fest.
* § 282 Abs 2: Obergrenze des Strafrahmens der gutgeheißenen Handlung (siehe Spannungen).

## Nicht modelliert

* Die Tatbestände der in § 274 Abs 1 genannten Gewalttaten (§§ 75, 76, 84 bis 87, 126) und die Begriffe „Waffen“ und „Kampfmittel“ im Einzelnen (Wertungen).
* Beteiligung (§ 12), Versuch und Vorsatz im Einzelnen, Konkurrenzen, Waffenrechtliche Erlaubnisse, Strafzumessung und Tagessatzhöhe.
* Die Versammlungsfreiheit (Art 12 StGG, Art 11 EMRK) und das Versammlungsgesetz: Dieses Modul sagt nur, ob der Tatbestand erfüllt ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 274, 275, 279, 280, 282, 284, 285 StGB (Zusammenrottung, Landzwang, bewaffnete Verbindung, Kampfmittel, Aufforderung zu mit Strafe bedrohten Handlungen, Versammlungsstörung); Rahmen nach Folgen; Schwelle von einem Jahr | `zusammenrottung_bedingung_der_strafbarkeit`, `landzwang_rahmen_nach_folgen`, `aufforderung_gutheissung_schwelle`, `versammlungsstoerung_arten`

namespace AustrianLawLean.StGB.Friedensstoerung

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
  /-- Der Täter ist nach dem Gesetz nicht zu bestrafen (Rücktritt oder tätige Reue). -/
  | nichtZuBestrafen
  /-- Eine strengere Bestimmung geht vor. -/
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

/-- Tätige Reue nach § 279 Abs 2 und § 280 Abs 2: freiwillig, bevor die Behörde (§ 151 Abs 3) von seinem Verschulden erfahren hat, und die jeweilige Handlung (Aufdecken dessen, was von der Verbindung und ihren Plänen bekannt ist, zu einer Zeit, da es noch geheim ist; Unbrauchbarmachen, Übergeben oder Ermöglichen des Zugriffs auf die Kampfmittel). -/
structure TaetigeReue where
  /-- Freiwillig? -/
  freiwillig : Wertung := .offen
  /-- Bevor die Behörde von seinem Verschulden erfahren hat? -/
  vorKenntnisDerBehoerde : Wertung := .offen
  /-- Die jeweilige Handlung. -/
  handlung : Wertung := .offen

/-- Liegt die tätige Reue vor? Alle drei Voraussetzungen sind nötig. -/
def TaetigeReue.vorliegt (r : TaetigeReue) : Wertung :=
  und r.freiwillig (und r.vorKenntnisDerBehoerde r.handlung)

/-! ### § 274: Schwere gemeinschaftliche Gewalt -/

/-- § 274 Abs 1: bis zu zwei Jahren. -/
def rahmen274Abs1 : Strafrahmen := ⟨0, 24, none⟩

/-- § 274 Abs 2: bis zu drei Jahren. -/
def rahmen274Abs2 : Strafrahmen := ⟨0, 36, none⟩

/-- Die Beteiligung an einer Zusammenrottung.
    @key p274/abs1, p274/abs2, p274/abs3 -/
structure Zusammenrottung where
  /-- Eine Zusammenkunft vieler Menschen (RS0123818 nennt keine Mindestzahl)? -/
  vieleMenschen : Wertung := .offen
  /-- Zielt sie darauf ab, dass durch ihre vereinten Kräfte ein Mord, Totschlag, eine Körperverletzung (§§ 84 bis 87) oder eine schwere Sachbeschädigung nach § 126 Abs 1 Z 5 oder Abs 2 begangen werde? -/
  zieltAufGewalttat : Wertung := .offen
  /-- Nimmt der Täter an der Zusammenkunft teil (freiwillig dazugehörig, RS0153214)? -/
  nimmtTeil : Wertung := .offen
  /-- Abs 1: Nimmt er wissentlich teil? -/
  wissentlich : Wertung := .offen
  /-- Abs 1: Objektive Bedingung der Strafbarkeit: Ist es zu einer solchen Gewalttat gekommen (RS0128764; vollendet oder versucht, von irgendjemandem unter dem Einfluss der Zusammenrottung)? -/
  gewalttatEingetreten : Wertung := .offen
  /-- Abs 2: Nimmt er führend teil, stachelt er auf, oder führt er als Teilnehmer eine solche strafbare Handlung aus oder trägt er dazu bei (§ 12)? -/
  fuehrendAufstachelndOderAusfuehrend : Wertung := .offen
  /-- Abs 3: Zieht er sich freiwillig aus der Zusammenkunft zurück oder sucht er sich ernstlich zurückzuziehen? -/
  zieltRueckzug : Wertung := .offen
  /-- Abs 3: Geschieht das, bevor die Zusammenkunft zu einer Gewaltanwendung geführt hat? -/
  vorGewaltanwendung : Wertung := .offen
  /-- Lesart zu Abs 2 (der Text schweigt): Verlangt Abs 2 wie Abs 1 die wissentliche Teilnahme und die eingetretene Gewalttat? `ja`: ja, `nein`: nein, nach dem Wortlaut „an einer solchen Zusammenkunft“ ohne diese Bedingungen; `offen`: nicht entschieden, dann steht Abs 2 ohne eingetretene Gewalttat nicht fest. -/
  abs2WieAbs1 : Wertung := .offen

/-- Die Zusammenkunft nach Abs 1: viele Menschen und Abzielen auf eine Gewalttat.
    @key p274/abs1 -/
def Zusammenrottung.zusammenkunft (z : Zusammenrottung) : Wertung :=
  und z.vieleMenschen z.zieltAufGewalttat

/-- Der Tatbestand des Abs 1: wissentliche Teilnahme und eingetretene Gewalttat.
    @key p274/abs1 -/
def Zusammenrottung.abs1 (z : Zusammenrottung) : Wertung :=
  und z.zusammenkunft (und z.nimmtTeil (und z.wissentlich z.gewalttatEingetreten))

/-- Der Tatbestand des Abs 2: Teilnahme in der qualifizierten Weise; ob zusätzlich wissentliche Teilnahme und eingetretene Gewalttat verlangt sind, hängt von der Lesart `abs2WieAbs1` ab (der Text schweigt; RS0128764 nennt die Gewalttat allgemein eine objektive Bedingung der Strafbarkeit).
    @key p274/abs2 -/
def Zusammenrottung.abs2 (z : Zusammenrottung) : Wertung :=
  und z.zusammenkunft
    (und z.nimmtTeil
      (und z.fuehrendAufstachelndOderAusfuehrend (oder (nicht z.abs2WieAbs1) (und z.wissentlich z.gewalttatEingetreten))))

/-- Der Rücktritt nach Abs 3: freiwillig vor der Gewaltanwendung, und nicht in der Weise des Abs 2 teilgenommen.
    @key p274/abs3 -/
def Zusammenrottung.ruecktritt (z : Zusammenrottung) : Wertung :=
  und (und z.zieltRueckzug z.vorGewaltanwendung) (nicht z.fuehrendAufstachelndOderAusfuehrend)

/-- Prüfung des § 274: Abs 2 geht (mit dem höheren Rahmen) vor; der Rücktritt wirkt nur nach Abs 1.
    @key p274/abs1, p274/abs2, p274/abs3 -/
def Zusammenrottung.beurteile (z : Zusammenrottung) : Ergebnis :=
  match z.abs2, z.abs1, z.ruecktritt with
  | .ja, _, _ => .tatbestandErfuellt rahmen274Abs2
  | .nein, .nein, _ => .keinTatbestand
  | .nein, _, .ja => .nichtZuBestrafen
  | .nein, .ja, .nein => .tatbestandErfuellt rahmen274Abs1
  | .offen, .ja, .nein => .tatbestandRahmenOffen
  | _, _, _ => .offen

/-- Beispiel: Zusammenkunft, Teilnahme, Wissentlichkeit und Gewalttat bejaht; Abs 2 und Rücktritt verneint. -/
def musterRottung : Zusammenrottung :=
  { vieleMenschen := .ja, zieltAufGewalttat := .ja, nimmtTeil := .ja, wissentlich := .ja, gewalttatEingetreten := .ja,
    fuehrendAufstachelndOderAusfuehrend := .nein, zieltRueckzug := .nein, vorGewaltanwendung := .nein }

/-- **Satz (Rahmen beidseitig):** Abs 1: zwei Jahre, Abs 2: drei Jahre, jeweils ein Monat mehr nicht; Abs 2 ist strenger; keine Geldstrafe. -/
theorem friedensstoerung_rahmen_grenzen :
    rahmen274Abs1.zulaessig 24 = true ∧ rahmen274Abs1.zulaessig 25 = false ∧
    rahmen274Abs2.zulaessig 36 = true ∧ rahmen274Abs2.zulaessig 37 = false ∧
    rahmen274Abs1.bisMonaten < rahmen274Abs2.bisMonaten ∧ rahmen274Abs1.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Bedingung der Strafbarkeit, Abs 1):** Ist es zu keiner Gewalttat gekommen (Nein), ist Abs 1 nicht erfüllt; ist das offen, bleibt das Ergebnis offen. -/
theorem zusammenrottung_bedingung_der_strafbarkeit :
    musterRottung.beurteile = .tatbestandErfuellt rahmen274Abs1 ∧
    { musterRottung with gewalttatEingetreten := .nein }.beurteile = .keinTatbestand ∧
    { musterRottung with gewalttatEingetreten := .offen }.beurteile = .offen := by
  decide

/-- **Satz (Abs 2, Lesart):** Wer führend teilnimmt oder aufstachelt, erfüllt Abs 2 ohne eingetretene Gewalttat nur nach der Lesart nach dem bloßen Wortlaut (`abs2WieAbs1 := .nein`); nach der Lesart wie Abs 1 (`ja`) nicht; solange die Lesart offen ist, steht es nicht fest; ist die Gewalttat eingetreten, ist die Lesart ohne Wirkung. -/
theorem zusammenrottung_abs2_ohne_gewalttat :
    { musterRottung with fuehrendAufstachelndOderAusfuehrend := .ja, gewalttatEingetreten := .nein, abs2WieAbs1 := .nein }.beurteile
      = .tatbestandErfuellt rahmen274Abs2 ∧
    { musterRottung with fuehrendAufstachelndOderAusfuehrend := .ja, gewalttatEingetreten := .nein, abs2WieAbs1 := .ja }.beurteile
      = .keinTatbestand ∧
    { musterRottung with fuehrendAufstachelndOderAusfuehrend := .ja, gewalttatEingetreten := .nein }.beurteile = .offen ∧
    { musterRottung with fuehrendAufstachelndOderAusfuehrend := .ja, abs2WieAbs1 := .ja }.beurteile
      = .tatbestandErfuellt rahmen274Abs2 ∧
    { musterRottung with fuehrendAufstachelndOderAusfuehrend := .ja, wissentlich := .nein, abs2WieAbs1 := .ja }.beurteile
      = .keinTatbestand := by
  decide

/-- **Satz (feststehender Rücktritt schlägt offenen Tatbestand):** Steht der Rücktritt nach Abs 3 fest und ist nur die Gewalttat noch offen, ist der Täter nicht zu bestrafen; ist der Tatbestand schon verneint (Nein), bleibt es bei „kein Tatbestand“. -/
theorem zusammenrottung_ruecktritt_schlaegt_offen :
    { musterRottung with zieltRueckzug := .ja, vorGewaltanwendung := .ja, gewalttatEingetreten := .offen }.beurteile = .nichtZuBestrafen ∧
    { musterRottung with zieltRueckzug := .ja, vorGewaltanwendung := .ja, gewalttatEingetreten := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Rücktritt, Abs 3):** Wer sich freiwillig vor der Gewaltanwendung zurückzieht, ist nach Abs 1 nicht zu bestrafen; wer in der Weise des Abs 2 teilgenommen hat, bleibt strafbar; wer sich erst nach der Gewaltanwendung zurückzieht (Nein), ebenso nach Abs 1. -/
theorem zusammenrottung_ruecktritt :
    { musterRottung with zieltRueckzug := .ja, vorGewaltanwendung := .ja }.beurteile = .nichtZuBestrafen ∧
    { musterRottung with zieltRueckzug := .ja, vorGewaltanwendung := .ja, fuehrendAufstachelndOderAusfuehrend := .ja }.beurteile
      = .tatbestandErfuellt rahmen274Abs2 ∧
    { musterRottung with zieltRueckzug := .ja, vorGewaltanwendung := .nein }.beurteile = .tatbestandErfuellt rahmen274Abs1 := by
  decide

/-- **Satz (nicht jede Menschenmenge):** Zielt die Zusammenkunft nicht auf eine Gewalttat (Nein), ist § 274 nicht erfüllt; ohne Angaben bleibt das Ergebnis offen. -/
theorem zusammenrottung_offen_nie_straflos :
    { musterRottung with zieltAufGewalttat := .nein }.beurteile = .keinTatbestand ∧
    ({} : Zusammenrottung).beurteile = .offen := by
  decide

/-! ### § 275: Landzwang -/

/-- § 275 Abs 1: bis zu drei Jahren. -/
def rahmen275Abs1 : Strafrahmen := ⟨0, 36, none⟩

/-- § 275 Abs 2: sechs Monate bis zu fünf Jahren. -/
def rahmen275Abs2 : Strafrahmen := ⟨6, 60, none⟩

/-- § 275 Abs 3: ein Jahr bis zu zehn Jahren. -/
def rahmen275Abs3 : Strafrahmen := ⟨12, 120, none⟩

/-- Der Landzwang.
    @key p275/abs1, p275/abs2, p275/abs3 -/
structure Landzwang where
  /-- Bevölkerung oder großer Personenkreis (gleichwertige Tatobjekte, RS0095949; kleine Gruppen scheiden aus, RS0095938)? -/
  bevoelkerungOderGrosserPersonenkreis : Wertung := .offen
  /-- Drohung mit einem Angriff auf Leben, Gesundheit, körperliche Unversehrtheit, Freiheit oder Vermögen? -/
  drohungMitAngriff : Wertung := .offen
  /-- In Furcht und Unruhe versetzt? -/
  inFurchtUndUnruhe : Wertung := .offen
  /-- Wenigstens bedingter Vorsatz, die Bevölkerung oder einen großen Personenkreis in Furcht und Unruhe zu versetzen (RS0117465)? -/
  vorsatzFurchtUnruhe : Wertung := .offen
  /-- Abs 2 Z 1: schwere oder längere Zeit anhaltende Störung des öffentlichen Lebens als Folge? -/
  stoerungOeffentlichesLeben : Wertung := .offen
  /-- Abs 2 Z 2: schwere Schädigung des Wirtschaftslebens als Folge? -/
  schaedigungWirtschaftsleben : Wertung := .offen
  /-- Abs 2 Z 3, erste Alternative: Tod eines Menschen als Folge (Wortlaut „den Tod eines Menschen“)? -/
  todEinesMenschen : Wertung := .offen
  /-- Abs 2 Z 3, zweite Alternative: schwere Körperverletzung (§ 84 Abs 1) einer größeren Zahl von Menschen als Folge? -/
  schwereKoerperverletzungGroessererZahl : Wertung := .offen
  /-- Abs 2 Z 3, dritte Alternative: Sind durch die Tat viele Menschen in Not versetzt worden? -/
  vieleInNot : Wertung := .offen
  /-- Abs 3: Tod einer größeren Zahl von Menschen nach sich gezogen? -/
  todGroessererZahl : Wertung := .offen

/-- Der Grundtatbestand des Abs 1.
    @key p275/abs1 -/
def Landzwang.grundtatbestand (l : Landzwang) : Wertung :=
  und (und l.bevoelkerungOderGrosserPersonenkreis l.drohungMitAngriff) (und l.inFurchtUndUnruhe l.vorsatzFurchtUnruhe)

/-- Die Folge des Abs 2: eine der drei Ziffern.
    @key p275/abs2 -/
def Landzwang.folgeAbs2 (l : Landzwang) : Wertung :=
  oder l.stoerungOeffentlichesLeben
    (oder l.schaedigungWirtschaftsleben (oder l.todEinesMenschen (oder l.schwereKoerperverletzungGroessererZahl l.vieleInNot)))

/-- Der Rahmen nach den Folgen: Abs 3 vor Abs 2 vor Abs 1; solange eine Folge offen ist, steht er nicht fest.
    @key p275/abs1, p275/abs2, p275/abs3 -/
def Landzwang.rahmen (l : Landzwang) : Option Strafrahmen :=
  match l.todGroessererZahl, l.folgeAbs2 with
  | .ja, _ => some rahmen275Abs3
  | .nein, .ja => some rahmen275Abs2
  | .nein, .nein => some rahmen275Abs1
  | _, _ => none

/-- Prüfung des § 275.
    @key p275/abs1, p275/abs2, p275/abs3 -/
def Landzwang.beurteile (l : Landzwang) : Ergebnis :=
  auswerten l.grundtatbestand l.rahmen .nein

/-- Beispiel: Grundtatbestand bejaht, Folgen verneint. -/
def musterLandzwang : Landzwang :=
  { bevoelkerungOderGrosserPersonenkreis := .ja, drohungMitAngriff := .ja, inFurchtUndUnruhe := .ja, vorsatzFurchtUnruhe := .ja,
    stoerungOeffentlichesLeben := .nein, schaedigungWirtschaftsleben := .nein, todEinesMenschen := .nein,
    schwereKoerperverletzungGroessererZahl := .nein, vieleInNot := .nein,
    todGroessererZahl := .nein }

/-- **Satz (Rahmen beidseitig):** Abs 1: 36 Monate; Abs 2: sechs bis 60 Monate; Abs 3: zwölf bis 120 Monate; jeweils beide Grenzen. -/
theorem landzwang_rahmen_grenzen :
    rahmen275Abs1.zulaessig 36 = true ∧ rahmen275Abs1.zulaessig 37 = false ∧
    rahmen275Abs2.zulaessig 6 = true ∧ rahmen275Abs2.zulaessig 5 = false ∧
    rahmen275Abs2.zulaessig 60 = true ∧ rahmen275Abs2.zulaessig 61 = false ∧
    rahmen275Abs3.zulaessig 12 = true ∧ rahmen275Abs3.zulaessig 11 = false ∧
    rahmen275Abs3.zulaessig 120 = true ∧ rahmen275Abs3.zulaessig 121 = false := by
  decide

/-- **Satz (Rahmen nach Folgen):** Ohne Folgen der Grundrahmen; jede der Folgen des Abs 2 (Z 1, Z 2 und die drei Alternativen der Z 3) hebt ihn; der Tod einer größeren Zahl hebt ihn weiter; bleibt eine Folge offen, steht der Rahmen nicht fest. -/
theorem landzwang_rahmen_nach_folgen :
    musterLandzwang.beurteile = .tatbestandErfuellt rahmen275Abs1 ∧
    { musterLandzwang with stoerungOeffentlichesLeben := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs2 ∧
    { musterLandzwang with schaedigungWirtschaftsleben := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs2 ∧
    { musterLandzwang with todEinesMenschen := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs2 ∧
    { musterLandzwang with schwereKoerperverletzungGroessererZahl := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs2 ∧
    { musterLandzwang with vieleInNot := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs2 ∧
    { musterLandzwang with todGroessererZahl := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs3 ∧
    { musterLandzwang with todEinesMenschen := .ja, todGroessererZahl := .ja }.beurteile = .tatbestandErfuellt rahmen275Abs3 ∧
    { musterLandzwang with schaedigungWirtschaftsleben := .offen }.beurteile = .tatbestandRahmenOffen ∧
    { musterLandzwang with todGroessererZahl := .offen }.beurteile = .tatbestandRahmenOffen := by
  decide

/-- **Satz (Grundtatbestand):** Ohne Vorsatz (Nein) oder ohne große Personenzahl (Nein) kein Landzwang; ohne Angaben offen. -/
theorem landzwang_offen_nie_straflos :
    { musterLandzwang with vorsatzFurchtUnruhe := .nein }.beurteile = .keinTatbestand ∧
    { musterLandzwang with bevoelkerungOderGrosserPersonenkreis := .nein }.beurteile = .keinTatbestand ∧
    ({} : Landzwang).beurteile = .offen := by
  decide

/-! ### §§ 279, 280: Bewaffnete Verbindungen, Ansammeln von Kampfmitteln -/

/-- §§ 279, 280 Abs 1: bis zu drei Jahren. -/
def rahmen279 : Strafrahmen := ⟨0, 36, none⟩

/-- Die bewaffnete Verbindung.
    @key p279/abs1, p279/abs2 -/
structure BewaffneteVerbindung where
  /-- Handelt der Täter unbefugt? -/
  unbefugt : Wertung := .offen
  /-- Ist die Verbindung bewaffnet oder zur Bewaffnung bestimmt? -/
  bewaffneteVerbindung : Wertung := .offen
  /-- Eine der Handlungen: aufstellen, bewaffnen, sich führend betätigen, Mitglieder werben, ausheben, ausbilden, ausrüsten oder erheblich unterstützen (die Tätigkeiten können sich erst in ihrer Gesamtheit als erhebliche Unterstützung darstellen, RS0095840)? -/
  handlung : Wertung := .offen
  /-- Abs 2: tätige Reue (aufdecken). -/
  reue : TaetigeReue := {}

/-- Prüfung des § 279.
    @key p279/abs1, p279/abs2 -/
def BewaffneteVerbindung.beurteile (b : BewaffneteVerbindung) : Ergebnis :=
  auswerten (und b.unbefugt (und b.bewaffneteVerbindung b.handlung)) (some rahmen279) b.reue.vorliegt

/-- Das Ansammeln von Kampfmitteln.
    @key p280/abs1, p280/abs2 -/
structure Kampfmittelansammlung where
  /-- Waffen, Munition oder andere Kampfmittel (objektiv taugliches Kampfmittel, nicht gänzlich veraltet, RS0095876; Sprengstoff genügt, RS0107586)? -/
  kampfmittel : Wertung := .offen
  /-- An sich bringen, besitzen oder einem anderen verschaffen? -/
  anSichBringenBesitzenVerschaffen : Wertung := .offen
  /-- Um eine größere Zahl von Menschen zum Kampf auszurüsten (Absicht; keine feste Zahl, RS0066542; kein Vorsatz zur Verwendung nötig, RS0095842)? -/
  absichtGroessereZahlAusruesten : Wertung := .offen
  /-- Abs 2: tätige Reue (unbrauchbar machen, übergeben oder Zugriff ermöglichen). -/
  reue : TaetigeReue := {}

/-- Prüfung des § 280.
    @key p280/abs1, p280/abs2 -/
def Kampfmittelansammlung.beurteile (k : Kampfmittelansammlung) : Ergebnis :=
  auswerten (und k.kampfmittel (und k.anSichBringenBesitzenVerschaffen k.absichtGroessereZahlAusruesten))
    (some rahmen279) k.reue.vorliegt

/-- Beispiel: alle Merkmale der Verbindung bejaht, Reue verneint. -/
def musterVerbindung : BewaffneteVerbindung :=
  { unbefugt := .ja, bewaffneteVerbindung := .ja, handlung := .ja, reue := { freiwillig := .nein } }

/-- Beispiel: alle Merkmale der Ansammlung bejaht, Reue verneint. -/
def musterAnsammlung : Kampfmittelansammlung :=
  { kampfmittel := .ja, anSichBringenBesitzenVerschaffen := .ja, absichtGroessereZahlAusruesten := .ja, reue := { freiwillig := .nein } }

/-- **Satz (Rahmen beidseitig):** Drei Jahre liegen im Rahmen, ein Monat mehr nicht. -/
theorem verbindung_rahmen_grenzen :
    rahmen279.zulaessig 36 = true ∧ rahmen279.zulaessig 37 = false ∧ rahmen279.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (tätige Reue, Abs 2):** Mit voller Reue ist der Täter nicht zu bestrafen; fehlt eine Voraussetzung (Nein), nicht. -/
theorem kampfmittel_reue :
    { musterAnsammlung with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .ja, handlung := .ja } }.beurteile = .nichtZuBestrafen ∧
    { musterAnsammlung with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .nein, handlung := .ja } }.beurteile
      = .tatbestandErfuellt rahmen279 ∧
    { musterVerbindung with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .ja, handlung := .ja } }.beurteile = .nichtZuBestrafen ∧
    musterVerbindung.beurteile = .tatbestandErfuellt rahmen279 := by
  decide

/-- **Satz (Absicht nötig):** Ohne die Absicht, eine größere Zahl von Menschen zum Kampf auszurüsten (Nein), ist § 280 nicht erfüllt; ohne Unbefugtheit ist § 279 nicht erfüllt. -/
theorem kampfmittel_ohne_absicht_kein_tatbestand :
    { musterAnsammlung with absichtGroessereZahlAusruesten := .nein }.beurteile = .keinTatbestand ∧
    { musterVerbindung with unbefugt := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem verbindung_offen_nie_straflos :
    ({} : BewaffneteVerbindung).beurteile = .offen ∧ ({} : Kampfmittelansammlung).beurteile = .offen := by
  decide

/-! ### § 282: Aufforderung zu mit Strafe bedrohten Handlungen und Gutheißung -/

/-- § 282 Abs 1 und 2: bis zu zwei Jahren. -/
def rahmen282 : Strafrahmen := ⟨0, 24, none⟩

/-- Die Schwelle des Abs 2: Die gutgeheißene Handlung ist mit einer ein Jahr (zwölf Monate) übersteigenden Freiheitsstrafe bedroht (Obergrenze des Strafrahmens, Annahme). -/
def uebersteigtEinJahr (hoechststrafeMonate : Nat) : Bool := decide (12 < hoechststrafeMonate)

/-- Aufforderung (Abs 1) oder Gutheißung (Abs 2).
    @key p282/abs1, p282/abs2 -/
structure AufforderungGutheissung where
  /-- Geschieht es in einem Druckwerk, im Rundfunk oder sonst so, dass es einer breiten Öffentlichkeit zugänglich wird? -/
  breiteOeffentlichkeit : Wertung := .offen
  /-- Abs 1: Fordert der Täter zu einer mit Strafe bedrohten Handlung auf? -/
  aufforderung : Wertung := .offen
  /-- Abs 1: Ist die Handlung mit gerichtlicher Strafe bedroht (objektiver und subjektiver Tatbestand, RS0120218)? -/
  strafbareHandlung : Wertung := .offen
  /-- Abs 2: Heißt der Täter eine Handlung gut? -/
  gutheissung : Wertung := .offen
  /-- Abs 2: Ist die gutgeheißene Handlung vorsätzlich begangen und mit Strafe bedroht (RS0120218)? -/
  gutgeheisseneHandlungStrafbar : Wertung := .offen
  /-- Abs 2: Obergrenze des Strafrahmens der gutgeheißenen Handlung in Monaten (Tatsache). -/
  hoechststrafeGutgeheissenMonate : Nat
  /-- Abs 2: Ist die Art der Gutheißung geeignet, das allgemeine Rechtsempfinden zu empören oder zur Begehung einer solchen Handlung aufzureizen? -/
  geeignetEmpoerenOderAufreizen : Wertung := .offen
  /-- Ist der Täter als an der Handlung Beteiligter (§ 12) mit strengerer Strafe bedroht (Abs 1 Halbsatz)? -/
  alsBeteiligterStrenger : Wertung := .offen

/-- Der Tatbestand: Aufforderung (Abs 1) oder Gutheißung (Abs 2), jeweils mit breiter Öffentlichkeit.
    @key p282/abs1, p282/abs2 -/
def AufforderungGutheissung.tatbestand (a : AufforderungGutheissung) : Wertung :=
  und a.breiteOeffentlichkeit
    (oder (und a.aufforderung a.strafbareHandlung)
          (und a.gutheissung (und a.gutgeheisseneHandlungStrafbar
            (und (ofBool (uebersteigtEinJahr a.hoechststrafeGutgeheissenMonate)) a.geeignetEmpoerenOderAufreizen))))

/-- Prüfung des § 282: Ist der Täter als Beteiligter strenger bedroht, geht diese Bestimmung vor.
    @key p282/abs1, p282/abs2 -/
def AufforderungGutheissung.beurteile (a : AufforderungGutheissung) : Ergebnis :=
  match auswerten a.tatbestand (some rahmen282) .nein, a.alsBeteiligterStrenger with
  | .keinTatbestand, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | e, .nein => e
  | _, .offen => .offen

/-- Beispiel: Gutheißung mit allen Merkmalen. -/
def musterGutheissung (monate : Nat) : AufforderungGutheissung :=
  { breiteOeffentlichkeit := .ja, aufforderung := .nein, gutheissung := .ja, gutgeheisseneHandlungStrafbar := .ja,
    hoechststrafeGutgeheissenMonate := monate, geeignetEmpoerenOderAufreizen := .ja, alsBeteiligterStrenger := .nein }

/-- **Satz (Rahmen beidseitig):** Zwei Jahre liegen im Rahmen, ein Monat mehr nicht. -/
theorem aufforderung_rahmen_grenzen :
    rahmen282.zulaessig 24 = true ∧ rahmen282.zulaessig 25 = false ∧ rahmen282.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Schwelle beidseitig):** Zwölf Monate übersteigen ein Jahr nicht, dreizehn schon. -/
theorem aufforderung_gutheissung_schwelle :
    uebersteigtEinJahr 12 = false ∧ uebersteigtEinJahr 13 = true ∧
    (musterGutheissung 12).beurteile = .keinTatbestand ∧
    (musterGutheissung 13).beurteile = .tatbestandErfuellt rahmen282 := by
  decide

/-- **Satz (Aufforderung):** Die Aufforderung zu einer strafbaren Handlung mit breiter Öffentlichkeit erfüllt Abs 1; ohne breite Öffentlichkeit (Nein) nicht; ohne Angaben offen. -/
theorem aufforderung_abs1 :
    ({ breiteOeffentlichkeit := .ja, aufforderung := .ja, strafbareHandlung := .ja, hoechststrafeGutgeheissenMonate := 0,
       alsBeteiligterStrenger := .nein } : AufforderungGutheissung).beurteile = .tatbestandErfuellt rahmen282 ∧
    ({ breiteOeffentlichkeit := .nein, aufforderung := .ja, strafbareHandlung := .ja, hoechststrafeGutgeheissenMonate := 0 } : AufforderungGutheissung).beurteile
      = .keinTatbestand ∧
    ({ hoechststrafeGutgeheissenMonate := 0 } : AufforderungGutheissung).beurteile = .offen := by
  decide

/-- **Satz (Verdrängung):** Ist der Täter als Beteiligter strenger bedroht, wird § 282 verdrängt; ein nicht erfüllter Tatbestand bleibt es. -/
theorem aufforderung_verdraengt :
    { musterGutheissung 13 with alsBeteiligterStrenger := .ja }.beurteile = .verdraengt ∧
    { musterGutheissung 12 with alsBeteiligterStrenger := .ja }.beurteile = .keinTatbestand := by
  decide

/-! ### §§ 284, 285: Versammlungen -/

/-- § 284: bis zu einem Jahr oder 720 Tagessätzen. -/
def rahmen284 : Strafrahmen := ⟨0, 12, some 720⟩

/-- § 285: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen285 : Strafrahmen := ⟨0, 6, some 360⟩

/-- Die Sprengung einer Versammlung.
    @key p284/t1 -/
structure Sprengung where
  /-- Ist die Versammlung, der Aufmarsch oder die ähnliche Kundgebung nicht verboten? -/
  nichtVerboten : Wertung := .offen
  /-- Mit Gewalt oder durch Drohung mit Gewalt? -/
  gewaltOderDrohung : Wertung := .offen
  /-- Verhindert oder sprengt der Täter sie? -/
  verhindertOderSprengt : Wertung := .offen

/-- Prüfung des § 284.
    @key p284/t1 -/
def Sprengung.beurteile (s : Sprengung) : Ergebnis :=
  auswerten (und s.nichtVerboten (und s.gewaltOderDrohung s.verhindertOderSprengt)) (some rahmen284) .nein

/-- Die Verhinderung oder Störung einer Versammlung.
    @key p285/t1, p285/z1, p285/z2, p285/z3, p285/z4 -/
structure Versammlungsstoerung where
  /-- Ist die Versammlung nicht verboten? -/
  nichtVerboten : Wertung := .offen
  /-- Verhindert oder stört der Täter sie erheblich? -/
  verhindertOderErheblichGestoert : Wertung := .offen
  /-- Z 1: den Versammlungsraum unzugänglich machen. -/
  raumUnzugaenglich : Wertung := .offen
  /-- Z 2, erste Alternative: eine zur Teilnahme berechtigte Person am Zutritt hindern. -/
  zutrittVerhindert : Wertung := .offen
  /-- Z 2, zweite Alternative: ihr den Zutritt erschweren. -/
  zutrittErschwert : Wertung := .offen
  /-- Z 2, dritte Alternative: ihr die Teilnahme an der Versammlung durch schwere Belästigungen unmöglich machen. -/
  teilnahmeUnmoeglichDurchBelaestigung : Wertung := .offen
  /-- Z 2, vierte Alternative: ihr die Teilnahme an der Versammlung durch schwere Belästigungen erschweren. -/
  teilnahmeErschwertDurchBelaestigung : Wertung := .offen
  /-- Z 3: in die Versammlung unbefugt eindringen. -/
  unbefugtEingedrungen : Wertung := .offen
  /-- Z 4: eine zur Leitung oder Aufrechterhaltung der Ordnung berufene Person verdrängen oder sich einer ihrer Anordnungen tätlich widersetzen. -/
  ordnerVerdraengt : Wertung := .offen

/-- Eine der vier Arten (Z 1 bis Z 4), auf die das Verhindern oder Stören geschieht.
    @key p285/z1, p285/z2, p285/z3, p285/z4 -/
def Versammlungsstoerung.art (v : Versammlungsstoerung) : Wertung :=
  oder (oder v.raumUnzugaenglich
      (oder (oder v.zutrittVerhindert v.zutrittErschwert) (oder v.teilnahmeUnmoeglichDurchBelaestigung v.teilnahmeErschwertDurchBelaestigung)))
    (oder v.unbefugtEingedrungen v.ordnerVerdraengt)

/-- Prüfung des § 285.
    @key p285/t1 -/
def Versammlungsstoerung.beurteile (v : Versammlungsstoerung) : Ergebnis :=
  auswerten (und v.nichtVerboten (und v.verhindertOderErheblichGestoert v.art)) (some rahmen285) .nein

/-- **Satz (Rahmen beidseitig):** § 284: zwölf Monate und 720 Tagessätze; § 285: sechs Monate und 360 Tagessätze. -/
theorem versammlung_rahmen_grenzen :
    rahmen284.zulaessig 12 = true ∧ rahmen284.zulaessig 13 = false ∧
    rahmen284.geldstrafeZulaessig 720 = true ∧ rahmen284.geldstrafeZulaessig 721 = false ∧
    rahmen285.zulaessig 6 = true ∧ rahmen285.zulaessig 7 = false ∧
    rahmen285.geldstrafeZulaessig 360 = true ∧ rahmen285.geldstrafeZulaessig 361 = false := by
  decide

/-- **Satz (verbotene Versammlung):** Eine verbotene Versammlung ist nicht geschützt (Nein auf „nicht verboten“), auch wenn alles andere offen ist. -/
theorem versammlung_verbotene_nicht_geschuetzt :
    ({ nichtVerboten := .nein } : Sprengung).beurteile = .keinTatbestand ∧
    ({ nichtVerboten := .nein } : Versammlungsstoerung).beurteile = .keinTatbestand := by
  decide

/-- **Satz (§ 284):** Gewalt und Verhindern oder Sprengen einer nicht verbotenen Versammlung erfüllen den Tatbestand; ohne Gewalt oder Drohung (Nein) nicht; ohne Angaben offen. -/
theorem sprengung_merkmale :
    ({ nichtVerboten := .ja, gewaltOderDrohung := .ja, verhindertOderSprengt := .ja } : Sprengung).beurteile = .tatbestandErfuellt rahmen284 ∧
    ({ nichtVerboten := .ja, gewaltOderDrohung := .nein, verhindertOderSprengt := .ja } : Sprengung).beurteile = .keinTatbestand ∧
    ({} : Sprengung).beurteile = .offen := by
  decide

/-- **Satz (§ 285, jede Ziffer genügt):** Jede der Arten (Z 1 bis Z 4, bei Z 2 jede der vier Alternativen) genügt mit Verhindern oder erheblichem Stören; ohne jede Art (alle Nein) kein Tatbestand. -/
theorem versammlungsstoerung_arten :
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, raumUnzugaenglich := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, zutrittVerhindert := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, zutrittErschwert := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, teilnahmeUnmoeglichDurchBelaestigung := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, teilnahmeErschwertDurchBelaestigung := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, unbefugtEingedrungen := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, ordnerVerdraengt := .ja } : Versammlungsstoerung).beurteile = .tatbestandErfuellt rahmen285 ∧
    ({ nichtVerboten := .ja, verhindertOderErheblichGestoert := .ja, raumUnzugaenglich := .nein, zutrittVerhindert := .nein, zutrittErschwert := .nein,
       teilnahmeUnmoeglichDurchBelaestigung := .nein, teilnahmeErschwertDurchBelaestigung := .nein,
       unbefugtEingedrungen := .nein, ordnerVerdraengt := .nein } : Versammlungsstoerung).beurteile = .keinTatbestand := by
  decide

/-- **Satz (weitere Fälle):** Ist nur offen, ob jemand führend teilnimmt oder aufstachelt, steht der Rahmen nicht fest (Abs 1 bejaht, Rücktritt verneint); eine nicht bewaffnete Verbindung erfüllt § 279 nicht, auch wenn alles andere bejaht ist. -/
theorem friedensstoerung_weitere_faelle :
    { musterRottung with fuehrendAufstachelndOderAusfuehrend := .offen }.beurteile = .tatbestandRahmenOffen ∧
    { musterVerbindung with bewaffneteVerbindung := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem friedensstoerung_untergrenzen :
    rahmen274Abs1.zulaessig 0 = true ∧
    rahmen274Abs2.zulaessig 0 = true ∧
    rahmen275Abs1.zulaessig 0 = true ∧
    rahmen275Abs2.zulaessig 6 = true ∧
    rahmen275Abs2.zulaessig 5 = false ∧
    rahmen275Abs3.zulaessig 12 = true ∧
    rahmen275Abs3.zulaessig 11 = false ∧
    rahmen279.zulaessig 0 = true ∧
    rahmen282.zulaessig 0 = true ∧
    rahmen284.zulaessig 0 = true ∧
    rahmen285.zulaessig 0 = true := by
  decide

end AustrianLawLean.StGB.Friedensstoerung
