import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VfGG.FristberechnungVfGH
import AustrianLawLean.VfGG.GrundbausteineVfGH

/-!
# Wahlanfechtung vor dem Verfassungsgerichtshof: Frist, Verfahren und Erkenntnis (§§ 68, 69, 70 VfGG)

@@EIN
Das Modul erfasst, was nach der Einbringung einer Wahlanfechtung (§ 67 VfGG, anderes Paket) geschieht: die Anfechtungsfrist von vier Wochen mit ihrem Beginn (§ 68 Abs 1 Satz 1), die
Sperre für Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde (Satz 2), die Beilagenpflicht für Urkunden (Satz 3), den Auftrag zur Aktenvorlage und die freiwillige Gegenschrift der
höchsten Wahlbehörde (§ 68 Abs 2), die Ladungen zur mündlichen Verhandlung (§ 69), die Stattgabe (§ 70 Abs 1) mit dem Umfang der Aufhebung, die besonderen Aussprüche bei Wählbarkeitsmängeln (Abs 2, 3),
die Bindung der Wahlbehörden (Abs 4) und die Zustellung mit dem Zeitpunkt, ab dem die betroffenen Personen den Beratungen fernbleiben müssen (Abs 5). Das Modul stellt auch die kleinen Bausteine bereit, die die übrigen
Module dieses Pakets teilen (`Regelung`, `Pflichtlage`, `Ladung`, `Sperre`, `Einbringung`, `wochenfristEnde`). Die Fristrechnung stimmt mit `FristberechnungVfGH` und `GrundbausteineVfGH` überein (`bruecke_fristberechnung`).

**Fristen.** § 35 Abs 2 VfGG sagt, dass die Bestimmungen dieses Gesetzes auch für die Berechnung von Fristen gelten und die Tage des Postlaufs nicht eingerechnet werden; nach § 35 Abs 1 VfGG gilt die ZPO sinngemäß, soweit das
VfGG nichts anderes bestimmt. Das Modell rechnet daher eine nach Wochen bestimmte Frist nach § 125 Abs 2 ZPO (der Tag der Zustellung oder des Ereignisses zählt nicht, die Frist endet mit dem gleich benannten Wochentag) und
verschiebt ein Ende auf einem Samstag, Sonntag, Feiertag oder Karfreitag nach § 126 Abs 2 ZPO (`Regel.zpo126`, Hauptlesart; die Gegenlesart ohne Verschiebung führt `fristgerechtLesarten` mit, das Ergebnis dazwischen ist `offen`); der Postlauf zählt nicht (`Einbringung.massgeblich`: bei Aufgabe zur Post der Tag der Aufgabe).
Rückwärts berechnete Fristen und Höchstfristen, die ein Gericht einhalten soll, verschiebt das Modell nicht (Begründung bei den betroffenen Definitionen).
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 68 (`NOR40166299`), § 69 (`NOR40147859`), § 70 (`NOR40147860`).



Zitate:
* **§ 68 VfGG:**
  * § 68 Abs 1 Satz 1: „Soweit das in Betracht kommende Gesetz (im Folgenden Wahlordnung genannt) nicht anderes bestimmt, ist die Wahlanfechtung binnen vier Wochen nach Beendigung des Wahlverfahrens oder, wenn sie auf die Rechtswidrigkeit eines Bescheides oder einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes gegründet wird, binnen vier Wochen nach seiner bzw. ihrer Zustellung einzubringen.“
  * § 68 Abs 1 Satz 2: „In den Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde kann die Wahlanfechtung erst nach Erschöpfung des Instanzenzuges eingebracht werden.“
  * § 68 Abs 1 Satz 3: „Wird in der Wahlanfechtung zum Zweck der Beweisführung auf Urkunden Bezug genommen, so sind ihr Ausfertigungen, Abschriften oder Kopien dieser Urkunden anzuschließen.“
  * § 68 Abs 2 Satz 1: „Der Verfassungsgerichtshof hat eine Ausfertigung der eingebrachten Wahlanfechtung der nach der in Betracht kommenden Wahlordnung höchsten Wahlbehörde mit dem Auftrag zu übermitteln, die Wahlakten binnen einer bestimmten Frist vorzulegen.“
  * § 68 Abs 2 Satz 2: „Dieser Wahlbehörde steht es frei, eine Gegenschrift spätestens bei Vorlage der Wahlakten zu erstatten.“
* **§ 69 VfGG:**
  * § 69 Abs 1 Satz 1: „Zur öffentlichen mündlichen Verhandlung vor dem Verfassungsgerichtshof sind außer der anfechtenden Partei alle Wählergruppen (Parteien) zu laden, die an der Bewerbung zu der angefochtenen Wahl teilgenommen haben, oder die sonst nach der betreffenden Wahlordnung zur Anfechtung der Wahl berechtigten Parteien.“
  * § 69 Abs 1 Satz 2: „Der im § 68 Abs. 2 bezeichneten Wahlbehörde ist die Entsendung eines Vertreters freizustellen.“
  * § 69 Abs 2: „Besteht die in der Wahlanfechtung behauptete Rechtswidrigkeit des Wahlverfahrens darin, dass eine nicht wählbare Person für gewählt erklärt oder einer wählbaren Person die Wählbarkeit zu Unrecht aberkannt worden ist, ist auch diese Person zu laden.“
* **§ 70 VfGG:**
  * § 70 Abs 1 Satz 1: „Einer gemäß § 67 eingebrachten Wahlanfechtung hat der Verfassungsgerichtshof stattzugeben, wenn die behauptete Rechtswidrigkeit des Wahlverfahrens erwiesen wurde und auf das Wahlergebnis von Einfluss war.“
  * § 70 Abs 1 Satz 2: „In dem der Anfechtung stattgebenden Erkenntnis hat der Verfassungsgerichtshof entweder das ganze Wahlverfahren oder von ihm genau zu bezeichnende Teile des Wahlverfahrens aufzuheben.“
  * § 70 Abs 2 Satz 1: „Gibt der Verfassungsgerichtshof einer Wahlanfechtung statt, weil eine nicht wählbare Person für gewählt erklärt worden ist, so hat er die Wahl dieser Person für nichtig zu erklären.“
  * § 70 Abs 2 Satz 2: „In diesem Fall finden die Bestimmungen der betreffenden Wahlordnung Anwendung, die sich auf das Freiwerden eines Mandats beziehen.“
  * § 70 Abs 3 Satz 1: „Gibt der Verfassungsgerichtshof einer Wahlanfechtung statt, weil einer wählbaren Person die Wählbarkeit zu Unrecht aberkannt worden ist, so hat das Erkenntnis auszusprechen, ob hiedurch die Wahl anderer Personen nichtig geworden ist, und in diesem Fall die Wahl dieser Personen aufzuheben.“
  * § 70 Abs 3 Satz 2: „Hat die angefochtene Wahl auf Grund von angemeldeten Parteilisten stattgefunden, so hat die zuständige Wahlbehörde ihre Verlautbarung des Wahlergebnisses richtigzustellen.“
  * § 70 Abs 4: „Die Wahlbehörden, die nach Stattgebung der Wahlanfechtung in der Sache die weiteren Verfügungen zu treffen haben, sind an die tatsächlichen Feststellungen und an die Rechtsanschauung gebunden, von denen der Verfassungsgerichtshof bei seinem Erkenntnis ausgegangen ist.“
  * § 70 Abs 5 Satz 1: „In den Fällen der Abs. 1 bis 3 ist das Erkenntnis des Verfassungsgerichtshofes dem Vorsitzenden des betreffenden Vertretungskörpers (der gesetzlichen beruflichen Vertretung selbst) unverzüglich zuzustellen.“
  * § 70 Abs 5 Satz 2: „Jene Personen, deren Wahl durch das Erkenntnis als aufgehoben oder als nichtig erklärt anzusehen ist, haben von dem dieser Zustellung folgenden Tag an den Beratungen des betreffenden Vertretungskörpers fernzubleiben und sich der Führung der Geschäfte in der Landesregierung (im Gemeindevorstand, in der gesetzlichen beruflichen Vertretung) zu enthalten.“
  * § 70 Abs 5 Satz 3: „Ist jedoch auf Grund des aufhebenden Erkenntnisses des Verfassungsgerichtshofes die teilweise oder gänzliche Wiederholung der Wahl zu einem allgemeinen Vertretungskörper, zum Europäischen Parlament oder zu einem satzungsgebenden Organ (Vertretungskörper) einer gesetzlichen beruflichen Vertretung erforderlich, so verlieren die betroffenen Mitglieder dieses Vertretungskörpers ihr Mandat erst im Zeitpunkt der Übernahme desselben durch die in der Wiederholungswahl gewählten Mitglieder.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): § 68, § 69 und § 70 VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist).
VwGH und VfGH: nicht abgefragt. Eine Rechtsprechung zur Verschiebung des Fristendes bei Wahlanfechtungen ist deshalb nicht gelesen worden.

## Spannungen

**Wortlautfragen:**

* § 68 Abs 1 Satz 1 beginnt mit „Soweit das in Betracht kommende Gesetz (im Folgenden Wahlordnung genannt) nicht anderes bestimmt“. Welche Wahlordnung abweicht und wie, kennt das Modell nicht: Bestimmt sie anderes, ist die Rechtzeitigkeit `offen` (`Wahlfrist.nachWahlordnung`), nicht „verspätet“.
* Das Modell verschiebt das Fristende nach § 126 Abs 2 ZPO über § 35 Abs 1 VfGG. Österreich hat zu Art 5 EuFrÜb erklärt, dass dessen Verschiebungsregel für Fristen in Angelegenheiten der Wahlen zu den allgemeinen Vertretungskörpern und den gesetzlichen beruflichen Interessenvertretungen
  nicht gilt (siehe `AustrianLawLean.Grundlagen.Fristende`). Ob die ZPO-Regel bei Wahlanfechtungen dennoch greift, sagt § 68 nicht; Rechtsprechung des VfGH dazu wurde nicht abgefragt. Das Modell führt deshalb beide Lesarten (mit und ohne Verschiebung, `fristgerechtLesarten`): Hauptlesart ist die ZPO-Regel, weil § 35 VfGG sie anordnet und die Erklärung nur Art 5 EuFrÜb betrifft; fällt das rechnerische Ende auf einen freien Tag, ist die Einbringung zwischen rechnerischem und verschobenem Ende `offen`.
* § 68 Abs 1 Satz 1 nennt den Fristbeginn „nach Beendigung des Wahlverfahrens“; was als Beendigung gilt, sagt der Satz nicht (der Aufrufer liefert den Tag).
* § 68 Abs 2 Satz 2: Die Gegenschrift ist „spätestens bei Vorlage der Wahlakten“ zu erstatten. Was für eine spätere Gegenschrift gilt, steht dort nicht (`gegenschriftZulaessig` liefert `offen`).
* § 70 Abs 1 Satz 1 sagt „hat … stattzugeben, wenn“. Das Modell liest das als hinreichende Bedingung der Pflicht zur Stattgabe; fehlt eine Voraussetzung, bleibt das Ergebnis `nichtGeregelt`, nicht „Abweisung“ (`stattgabe`).
* § 70 Abs 3 Satz 2 (Richtigstellung der Verlautbarung bei angemeldeten Parteilisten) steht im Absatz über die aberkannte Wählbarkeit; ob er auch für Abs 1 und 2 gilt, sagt der Text nicht. Das Modell knüpft die Pflicht nur an die Parteilisten (`richtigstellung`).
* § 70 Abs 5 Satz 3 beginnt mit „jedoch“ und regelt den Verlust des Mandates erst mit der Übernahme durch die Wiederholungswahl-Gewählten. Ob dadurch auch die Pflicht zum Fernbleiben nach Satz 2 entfällt, sagt der Text nicht: Das Modell führt sie als Wertung
  mit der Voreinstellung offen (`fernbleiben`).
* § 69 Abs 1 Satz 2 stellt der Wahlbehörde die Entsendung eines Vertreters „frei“; geladen wird sie nach dem Wortlaut nicht (`Ladung.freigestellt`).

## Befunde

* **Wahlanfechtungsfrist (`wahlanfechtungRechtzeitig`):** vier Wochen ab Beendigung des Wahlverfahrens, bei Gründung auf einen Bescheid, eine Entscheidung oder ein Erkenntnis ab dessen Zustellung; ein Ende auf einem Samstag rückt nach der Hauptlesart auf den Montag (bis Samstag ist die Anfechtung nach beiden Lesarten rechtzeitig, Sonntag und Montag sind `offen`, am Dienstag ist sie nicht mehr rechtzeitig);
  die Aufgabe zur Post am letzten Tag wahrt die Frist, auch wenn die Anfechtung erst danach einlangt.
* **Gemeinde:** Im eigenen Wirkungsbereich ist die Wahlanfechtung vor Erschöpfung des Instanzenzuges gesperrt (`einbringbar`); danach sagt Satz 2 nichts mehr (`nichtGeregelt`).
* **Ladungen (`ladung`):** Zu laden sind die Wählergruppen, die sich beworben haben, oder sonst anfechtungsberechtigte Parteien, und die vom behaupteten Wählbarkeitsmangel betroffene Person; die höchste Wahlbehörde darf einen Vertreter entsenden. Die anfechtende Partei ist hier ausgenommen (geladen wird sie nach § 19 Abs 1 VfGG).
* **Stattgabe (`stattgabe`):** Pflicht, wenn die Rechtswidrigkeit erwiesen ist und auf das Wahlergebnis Einfluss hatte; beides sind Wertungen, ist eine davon offen und die andere nicht verneint, ergibt das `offen`. Steht eine Voraussetzung als fehlend fest, steht fest, dass diese Pflicht nicht besteht.
* **Aufhebung (`aufhebungsausspruch`):** das ganze Wahlverfahren oder genau bezeichnete Teile; ohne beides ist das Erkenntnis mangelhaft.
* **Wählbarkeit (`pflichtausspruch`):** Wer nicht wählbar und gewählt erklärt wurde, dessen Wahl ist für nichtig zu erklären; bei zu Unrecht aberkannter Wählbarkeit ist auszusprechen, ob die Wahl anderer Personen nichtig geworden ist.
* **Fernbleiben und Mandat (`fernbleiben`, `mandatNachWiederholung`):** ab dem Tag nach der Zustellung des Erkenntnisses (am Tag der Zustellung selbst noch nicht); bei notwendiger Wiederholungswahl für allgemeine Vertretungskörper, Europäisches Parlament oder satzungsgebende Organe verliert das Mitglied das Mandat erst bei Übernahme durch die Wiederholungswahl-Gewählten.

**Annahmen:**

* Zeiten sind ganze Tage; ein Wahlverfahren endet an dem Tag, den der Aufrufer nennt.
* Die Postlaufregel des § 35 Abs 2 VfGG wird so gelesen, dass bei Aufgabe zur Post der Tag der Aufgabe maßgeblich ist (Tage des Postlaufs zählen nicht).
* **Verschiebung des Fristendes (Annahme):** Dass ein Fristende auf einem freien Tag nach § 126 Abs 2 ZPO verschoben wird, ist Hauptlesart, nicht Gewissheit; der Text des § 68 sagt es nicht, Rechtsprechung des VfGH dazu ist nicht abgefragt. Die Gegenlesart (keine Verschiebung) wird in allen Fristmodulen dieses Pakets mitgeführt (§§ 68, 71a, 80, 86a, 87 Abs 3, 89), Ergebnis dazwischen `offen`.
* Der Kalender der Feiertage und die Notifikation des Karfreitags kommen vom Aufrufer; für die Regel des § 126 Abs 2 ZPO ist der Karfreitag ohnehin frei, die Wertung zur Notifikation ändert das Ergebnis nicht (`wochenfristEnde_nie_offen`).

## Mutationstest

`tools/mutiere.py`: 116 Mutanten, 96 gültig, 95 getötet, 1 überlebt, 20 ungültig. Sätze ohne brechenden Mutanten: keine. Der Überlebende vertauscht die Argumente von `Wertung.und` in `stattgabe` (kommutativ, gleichwertig).
Definitionen ohne gültigen Mutanten (das Werkzeug erreicht sie nicht): `fristgerecht` und `fristbeginn`. Handmutanten, alle getötet: `fristgerecht` mit dem Einlangen oder der Aufgabe statt des maßgeblichen Tages bricht `postlauf_beispiele`; `fristbeginn` mit vertauschten Armen bricht `wahlfrist_beispiele`;
`fristgerechtLesarten` ohne die Lesart mit Verschiebung bricht `wahlanfechtung_grenzen`. Der Satz `wahlbehoerde_immer_freigestellt` bricht, wenn die Wahlbehörde anders eingeordnet wird.

## Nicht modelliert

* keine: alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68, 69, 70 VfGG (Wahlanfechtung: Vierwochenfrist mit Postlauf und Verschiebung nach ZPO, Instanzenzug der Gemeinde, Ladungen, Stattgabe, Aufhebung, Wählbarkeit, Fernbleiben und Mandat bei Wiederholungswahl) | `wahlfrist_beispiele`, `wahlanfechtung_grenzen`, `postlauf_beispiele`, `wochenfristEnde_nie_offen`, `stattgabe_beispiele`, `ohne_nachweis_nicht_offen`, `fernbleiben_beispiele`, `mandat_beispiele`

namespace AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Gemeinsame Bausteine -/

/-- Ob nach dem Text eine Pflicht, Befugnis oder Rechtsfolge besteht (`besteht`) oder die Stelle dazu nichts sagt (`nichtGeregelt`); „nichtGeregelt“ ist kein „nein“. -/
inductive Regelung where
  /-- Die Pflicht, Befugnis oder Rechtsfolge besteht. -/
  | besteht
  /-- Die Stelle sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wie eine Pflicht im Einzelfall erfüllt ist: ohne Pflicht, erfüllt oder verletzt. -/
inductive Pflichtlage where
  /-- Es besteht keine Pflicht (die Voraussetzung fehlt). -/
  | keinePflicht
  /-- Die Pflicht besteht und ist erfüllt. -/
  | erfuellt
  /-- Die Pflicht besteht und ist verletzt. -/
  | verletzt
  deriving DecidableEq, Repr

/-- Eine Sperre, die der Text anordnet (`gesperrt`), oder keine Aussage dazu (`nichtGeregelt`). -/
inductive Sperre where
  /-- Der Text sperrt den Vorgang. -/
  | gesperrt
  /-- Der Text sagt dazu nichts (der Vorgang ist nicht durch diese Stelle gesperrt). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ob jemand zu laden ist, die Entsendung eines Vertreters nur freigestellt ist oder die Stelle nichts sagt. -/
inductive Ladung where
  /-- Zu laden. -/
  | pflicht
  /-- Nicht geladen, aber die Entsendung eines Vertreters ist freizustellen. -/
  | freigestellt
  /-- Die Stelle sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wie ein Schriftsatz eingebracht wurde: auf dem Postweg (Tag der Aufgabe) oder auf andere Art (Tag des Einlangens). -/
structure Einbringung where
  /-- Auf dem Postweg aufgegeben? -/
  postweg : Bool
  /-- Tag der Aufgabe zur Post. -/
  aufgabe : Tag
  /-- Tag des Einlangens beim Verfassungsgerichtshof. -/
  einlangen : Tag
  deriving DecidableEq, Repr

/-- **§ 35 Abs 2 VfGG (Postlauf):** Die Tage des Postlaufs werden in die Fristen nicht eingerechnet. Maßgeblich ist bei Aufgabe zur Post der Tag der Aufgabe, sonst der des Einlangens. -/
def Einbringung.massgeblich (e : Einbringung) : Tag :=
  if e.postweg then e.aufgabe else e.einlangen

/-- Das Ende einer nach Wochen bestimmten Frist, die an dem Tag `beginn` (Tag der Zustellung oder des Ereignisses) beginnt: nach § 35 VfGG mit § 125 Abs 2 ZPO am gleich benannten Wochentag
`wochen` Wochen später, danach nach § 126 Abs 2 ZPO auf den nächsten Tag verschoben, der kein Samstag, Sonntag, Feiertag oder Karfreitag ist. -/
def wochenfristEnde (k : Fristkalender) (beginn : Tag) (wochen : Nat) : Ende :=
  Regel.zpo126.ende k (beginn + 7 * wochen)

/-- Ob eine Einbringung bis zum Ende der Frist rechtzeitig ist: `ja` bis zum Ende, danach `nein` (beim Postweg zählt die Aufgabe). -/
def fristgerecht (e : Ende) (b : Einbringung) : Wertung :=
  e.rechtzeitig b.massgeblich

/-- Die Einbringung in der Form der Fristberechnung des Pakets 3 (`FristberechnungVfGH.Einbringung`): bei Aufgabe zur Post mit Übergabe und Einlangen, sonst mit dem Tag des Einlangens. -/
def Einbringung.zuFrist (e : Einbringung) : AustrianLawLean.VfGG.FristberechnungVfGH.Einbringung :=
  if e.postweg then .post e.aufgabe e.einlangen else .einlangen e.einlangen

/-- **Fristende in beiden Lesarten der Verschiebung (§ 35 Abs 1 VfGG, § 126 Abs 2 ZPO):** Der Text des VfGG sagt nicht ausdrücklich, dass ein Fristende auf einem freien Tag verschoben wird; § 35 Abs 1 VfGG ordnet die sinngemäße Geltung der ZPO an.
`ja` und `nein` stehen nur fest, wenn die Lesart ohne Verschiebung (Ende am rechnerischen Tag) und die Lesart mit Verschiebung gleich ausgehen; liegt die Einbringung zwischen dem rechnerischen und dem verschobenen Ende, ist das Ergebnis `offen`.
Fällt das rechnerische Ende nicht auf einen freien Tag, fallen beide Lesarten zusammen. -/
def fristgerechtLesarten (k : Fristkalender) (beginn : Tag) (wochen : Nat) (b : Einbringung) : Wertung :=
  AustrianLawLean.VfGG.GrundbausteineVfGH.lesartenVereint (fristgerecht (wochenfristEnde k beginn wochen) b)
    (Wertung.ofBool (decide (b.massgeblich ≤ beginn + 7 * wochen)))

/-- **Frist „mit Ablauf des Tages“ in beiden Lesarten des Beginns:** Beginnt die Frist mit dem Ablauf des Ereignistages, zählt entweder der Ereignistag (Hauptlesart nach § 125 Abs 1 ZPO) oder erst der Tag danach als Beginn
(wie `FristberechnungVfGH.Beginn.ereignistag` und `folgetag`). Beide Lesarten werden je mit beiden Lesarten der Verschiebung geführt (`fristgerechtLesarten`); stimmen sie nicht überein, ist das Ergebnis `offen`. -/
def fristgerechtAblauf (k : Fristkalender) (ereignis : Tag) (wochen : Nat) (b : Einbringung) : Wertung :=
  AustrianLawLean.VfGG.GrundbausteineVfGH.lesartenVereint (fristgerechtLesarten k ereignis wochen b)
    (fristgerechtLesarten k (ereignis + 1) wochen b)

/-! ## Die Anfechtungsfrist (§ 68 Abs 1 Satz 1) -/

/-- Worauf die Wahlanfechtung gegründet wird (bestimmt den Fristbeginn). -/
inductive Anfechtungsgrund where
  /-- Auf die Rechtswidrigkeit des Wahlverfahrens: Beginn mit der Beendigung des Wahlverfahrens. -/
  | wahlverfahren
  /-- Auf die Rechtswidrigkeit eines Bescheides, einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes: Beginn mit der Zustellung. -/
  | bescheidOderErkenntnis
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die Frist läuft. -/
def fristbeginn (g : Anfechtungsgrund) (beendigung zustellung : Tag) : Tag :=
  match g with
  | .wahlverfahren => beendigung
  | .bescheidOderErkenntnis => zustellung

/-- Die Frist einer Wahlanfechtung: ein Ende, oder (wenn die Wahlordnung anderes bestimmt) „nach der Wahlordnung“. -/
inductive Wahlfrist where
  /-- Vier Wochen, Ende nach § 126 Abs 2 ZPO. -/
  | ende (e : Ende)
  /-- Die Wahlordnung bestimmt anderes; das Modell kennt es nicht. -/
  | nachWahlordnung
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 Satz 1:** Soweit die Wahlordnung nicht anderes bestimmt, ist die Wahlanfechtung binnen vier Wochen nach Beendigung des Wahlverfahrens oder, wenn sie auf einen Bescheid, eine Entscheidung,
ein Erkenntnis oder einen Beschluss gegründet wird, binnen vier Wochen nach der Zustellung einzubringen. Die Frist ist nach Wochen bestimmt und wird nach § 35 VfGG, § 125 Abs 2 und § 126 Abs 2 ZPO verschoben.
@key p68/abs1/satz1 -/
def wahlfrist (k : Fristkalender) (g : Anfechtungsgrund) (beendigung zustellung : Tag) (wahlordnungBestimmtAnderes : Bool) : Wahlfrist :=
  if wahlordnungBestimmtAnderes then .nachWahlordnung
  else .ende (wochenfristEnde k (fristbeginn g beendigung zustellung) 4)

/-- Ob die Wahlanfechtung rechtzeitig eingebracht ist: bis zum Ende der Frist `ja`, danach `nein`; fällt das Ende auf einen freien Tag, ist die Einbringung zwischen rechnerischem und verschobenem Ende `offen`
(`fristgerechtLesarten`); bestimmt die Wahlordnung anderes, `offen`. -/
def wahlanfechtungRechtzeitig (k : Fristkalender) (g : Anfechtungsgrund) (beendigung zustellung : Tag) (wahlordnungBestimmtAnderes : Bool)
    (b : Einbringung) : Wertung :=
  match wahlfrist k g beendigung zustellung wahlordnungBestimmtAnderes with
  | .nachWahlordnung => .offen
  | .ende _ => fristgerechtLesarten k (fristbeginn g beendigung zustellung) 4 b

/-! ## Gemeinde, Urkunden, Aktenvorlage und Gegenschrift (§ 68 Abs 1 Satz 2 und 3, Abs 2) -/

/-- **§ 68 Abs 1 Satz 2:** In Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde kann die Wahlanfechtung erst nach Erschöpfung des Instanzenzuges eingebracht werden: davor gesperrt;
danach und außerhalb des eigenen Wirkungsbereiches sagt der Satz nichts.
@key p68/abs1/satz2 -/
def einbringbar (eigenerWirkungsbereich instanzenzugErschoepft : Bool) : Sperre :=
  if eigenerWirkungsbereich && !instanzenzugErschoepft then .gesperrt else .nichtGeregelt

/-- **§ 68 Abs 1 Satz 3:** Wird in der Wahlanfechtung zum Zweck der Beweisführung auf Urkunden Bezug genommen, sind Ausfertigungen, Abschriften oder Kopien dieser Urkunden anzuschließen.
@key p68/abs1/satz3 -/
def urkundenPflicht (bezugGenommen angeschlossen : Bool) : Pflichtlage :=
  if !bezugGenommen then .keinePflicht else if angeschlossen then .erfuellt else .verletzt

/-- **§ 68 Abs 2 Satz 1:** Der Verfassungsgerichtshof hat eine Ausfertigung der eingebrachten Wahlanfechtung der höchsten Wahlbehörde mit dem Auftrag zu übermitteln, die Wahlakten binnen einer bestimmten Frist vorzulegen.
Die Pflicht besteht ab Einbringung; erfüllt ist sie, wenn die Ausfertigung übermittelt und der Auftrag mit einer bestimmten Frist erteilt wurde.
@key p68/abs2/satz1 -/
def aktenvorlageAuftrag (eingebracht uebermittelt auftragMitFrist : Bool) : Pflichtlage :=
  if !eingebracht then .keinePflicht else if uebermittelt && auftragMitFrist then .erfuellt else .verletzt

/-- **§ 68 Abs 2 Satz 2:** Der Wahlbehörde steht es frei, eine Gegenschrift spätestens bei Vorlage der Wahlakten zu erstatten. Keine Gegenschrift zu erstatten ist stets zulässig; eine Gegenschrift bis zum Tag der Vorlage ist zulässig;
für eine spätere sagt der Satz nichts (`offen`).
@key p68/abs2/satz2 -/
def gegenschriftZulaessig (gegenschrift : Option Tag) (vorlage : Tag) : Wertung :=
  match gegenschrift with
  | none => .ja
  | some t => if t ≤ vorlage then .ja else .offen

/-! ## Ladungen (§ 69) -/

/-- Wer zur öffentlichen mündlichen Verhandlung zu laden sein kann. -/
inductive Ladungsperson where
  /-- Die anfechtende Partei (geladen nach § 19 Abs 1 VfGG, ausgenommen in § 69 Abs 1 Satz 1). -/
  | anfechtendePartei
  /-- Eine Wählergruppe (Partei), die an der Bewerbung zu der angefochtenen Wahl teilgenommen hat. -/
  | bewerbendeWaehlergruppe
  /-- Eine sonst nach der Wahlordnung zur Anfechtung berechtigte Partei. -/
  | sonstBerechtigtePartei
  /-- Die höchste Wahlbehörde nach § 68 Abs 2. -/
  | hoechsteWahlbehoerde
  /-- Die Person, die nicht wählbar und für gewählt erklärt oder der die Wählbarkeit zu Unrecht aberkannt wurde. -/
  | betroffenePerson
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 69 Abs 1 und 2:** Zu laden sind außer der anfechtenden Partei alle Wählergruppen, die sich beworben haben, oder die sonst anfechtungsberechtigten Parteien (Abs 1 Satz 1); der höchsten Wahlbehörde ist die Entsendung eines
Vertreters freizustellen (Abs 1 Satz 2); besteht die behauptete Rechtswidrigkeit darin, dass eine nicht wählbare Person für gewählt erklärt oder einer wählbaren die Wählbarkeit zu Unrecht aberkannt wurde, ist auch diese Person zu laden (Abs 2).
`abs2Behauptet` sagt, ob die Wahlanfechtung diese Rechtswidrigkeit behauptet.
@key p69/abs1/satz1
@key p69/abs1/satz2
@key p69/abs2 -/
def ladung (p : Ladungsperson) (abs2Behauptet : Bool) : Ladung :=
  match p with
  | .anfechtendePartei => .nichtGeregelt
  | .bewerbendeWaehlergruppe => .pflicht
  | .sonstBerechtigtePartei => .pflicht
  | .hoechsteWahlbehoerde => .freigestellt
  | .betroffenePerson => if abs2Behauptet then .pflicht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-! ## Stattgabe und Aussprüche (§ 70) -/

/-- Ob der Verfassungsgerichtshof stattgeben muss. -/
inductive Stattgabe where
  /-- Er hat stattzugeben. -/
  | pflicht
  /-- Die Pflicht des § 70 Abs 1 Satz 1 besteht nicht; was sonst gilt, sagt die Stelle nicht. -/
  | nichtGeregelt
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 70 Abs 1 Satz 1:** Der Verfassungsgerichtshof hat der Wahlanfechtung stattzugeben, wenn die behauptete Rechtswidrigkeit des Wahlverfahrens erwiesen wurde und auf das Wahlergebnis von Einfluss war.
Dass die Rechtswidrigkeit erwiesen ist, und der Einfluss sind Wertungen des Gerichtshofes; steht eine der beiden Voraussetzungen als fehlend fest, steht fest, dass die Pflicht nicht besteht (feststehend schlägt offen).
@key p70/abs1/satz1 -/
def stattgabe (erwiesen einfluss : Wertung) : Stattgabe :=
  match Wertung.und erwiesen einfluss with
  | .ja => .pflicht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 70 Abs 1 Satz 2:** Im stattgebenden Erkenntnis hebt der Verfassungsgerichtshof entweder das ganze Wahlverfahren oder genau bezeichnete Teile auf. Ohne beides ist die Pflicht verletzt.
@key p70/abs1/satz2 -/
def aufhebungsausspruch (ganzesWahlverfahren teileGenauBezeichnet : Bool) : Pflichtlage :=
  if ganzesWahlverfahren || teileGenauBezeichnet then .erfuellt else .verletzt

/-- Warum der Wahlanfechtung stattgegeben wird. -/
inductive Stattgabegrund where
  /-- Eine nicht wählbare Person wurde für gewählt erklärt (Abs 2). -/
  | nichtWaehlbarGewaehlt
  /-- Einer wählbaren Person wurde die Wählbarkeit zu Unrecht aberkannt (Abs 3). -/
  | waehlbarkeitAberkannt
  /-- Ein anderer Grund (Abs 1). -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Der besondere Ausspruch des Erkenntnisses. -/
inductive Ausspruch where
  /-- Die Wahl dieser Person ist für nichtig zu erklären (Abs 2 Satz 1). -/
  | wahlDerPersonNichtig
  /-- Es ist auszusprechen, ob die Wahl anderer Personen nichtig geworden ist, und diese Wahl aufzuheben (Abs 3 Satz 1). -/
  | ueberWahlAndererPersonenAussprechen
  /-- Kein besonderer Ausspruch nach Abs 2 oder 3. -/
  | keinBesonderer
  deriving DecidableEq, Repr

/-- **§ 70 Abs 2 Satz 1 und Abs 3 Satz 1:** Wird stattgegeben, weil eine nicht wählbare Person für gewählt erklärt wurde, ist ihre Wahl für nichtig zu erklären; wird stattgegeben, weil einer wählbaren Person die Wählbarkeit zu Unrecht aberkannt wurde,
ist auszusprechen, ob die Wahl anderer Personen nichtig geworden ist, und diese Wahl aufzuheben.
@key p70/abs2/satz1
@key p70/abs3/satz1 -/
def pflichtausspruch (g : Stattgabegrund) : Ausspruch :=
  match g with
  | .nichtWaehlbarGewaehlt => .wahlDerPersonNichtig
  | .waehlbarkeitAberkannt => .ueberWahlAndererPersonenAussprechen
  | .andererGrund => .keinBesonderer

/-- **§ 70 Abs 2 Satz 2:** Bei Nichtigerklärung der Wahl einer nicht wählbaren Person finden die Bestimmungen der Wahlordnung über das Freiwerden eines Mandats Anwendung.
@key p70/abs2/satz2 -/
def freiwerdenNachWahlordnung (g : Stattgabegrund) : Regelung :=
  match g with
  | .nichtWaehlbarGewaehlt => .besteht
  | _ => .nichtGeregelt

/-- **§ 70 Abs 3 Satz 2:** Hat die angefochtene Wahl auf Grund angemeldeter Parteilisten stattgefunden, hat die zuständige Wahlbehörde ihre Verlautbarung des Wahlergebnisses richtigzustellen.
Das Modell knüpft die Pflicht allein an die Parteilisten (Spannung oben).
@key p70/abs3/satz2 -/
def richtigstellung (parteilisten : Bool) : Regelung :=
  if parteilisten then .besteht else .nichtGeregelt

/-- **§ 70 Abs 4:** Die Wahlbehörden, die nach Stattgebung in der Sache die weiteren Verfügungen zu treffen haben, sind an die tatsächlichen Feststellungen und die Rechtsanschauung des Verfassungsgerichtshofes gebunden.
@key p70/abs4 -/
def bindungDerWahlbehoerde (stattgegeben weitereVerfuegungenZuTreffen : Bool) : Regelung :=
  if stattgegeben && weitereVerfuegungenZuTreffen then .besteht else .nichtGeregelt

/-! ## Zustellung, Fernbleiben und Mandat (§ 70 Abs 5) -/

/-- Welcher Körper betroffen ist. -/
inductive Koerper where
  /-- Ein allgemeiner Vertretungskörper. -/
  | allgemeinerVertretungskoerper
  /-- Das Europäische Parlament. -/
  | europaeischesParlament
  /-- Ein satzungsgebendes Organ (Vertretungskörper) einer gesetzlichen beruflichen Vertretung. -/
  | satzungsgebendesOrgan
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Der Gemeindevorstand. -/
  | gemeindevorstand
  deriving DecidableEq, Repr

/-- Ob für den Körper bei notwendiger Wiederholungswahl der Sonderfall des § 70 Abs 5 Satz 3 gilt: allgemeiner Vertretungskörper, Europäisches Parlament oder satzungsgebendes Organ, nicht Landesregierung und Gemeindevorstand. -/
def wiederholungsfall (k : Koerper) (wiederholungErforderlich : Bool) : Bool :=
  wiederholungErforderlich &&
    match k with
    | .allgemeinerVertretungskoerper => true
    | .europaeischesParlament => true
    | .satzungsgebendesOrgan => true
    | .landesregierung => false
    | .gemeindevorstand => false

/-- **§ 70 Abs 5 Satz 1:** In den Fällen der Abs 1 bis 3 (Stattgabe) ist das Erkenntnis dem Vorsitzenden des Vertretungskörpers unverzüglich zuzustellen.
@key p70/abs5/satz1 -/
def zustellungAnVorsitzenden (stattgegeben : Bool) : Regelung :=
  if stattgegeben then .besteht else .nichtGeregelt

/-- Ob die Betroffenen den Beratungen fernbleiben müssen. -/
inductive Fernbleiben where
  /-- Sie müssen fernbleiben. -/
  | pflicht
  /-- Sie müssen nicht (noch nicht, oder nach der Lesart nicht). -/
  | keinePflicht
  /-- Es hängt von der offenen Lesart zu Satz 3 ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 70 Abs 5 Satz 2 und 3:** Die Personen, deren Wahl aufgehoben oder nichtig ist, haben von dem der Zustellung folgenden Tag an den Beratungen fernzubleiben und sich der Geschäftsführung zu enthalten (am Tag der Zustellung selbst noch nicht).
Ist jedoch die Wiederholung der Wahl für einen allgemeinen Vertretungskörper, das Europäische Parlament oder ein satzungsgebendes Organ erforderlich (Satz 3), ist offen, ob die Pflicht dennoch besteht (`pflichtAuchBeiWiederholung`).
@key p70/abs5/satz2 -/
def fernbleiben (k : Koerper) (wiederholungErforderlich : Bool) (zustellung heute : Tag) (pflichtAuchBeiWiederholung : Wertung := .offen) : Fernbleiben :=
  if heute ≤ zustellung then .keinePflicht
  else if wiederholungsfall k wiederholungErforderlich then
    match pflichtAuchBeiWiederholung with
    | .ja => .pflicht
    | .nein => .keinePflicht
    | .offen => .offen
  else .pflicht

/-- Ob das Mandat besteht. -/
inductive Mandat where
  /-- Das Mandat besteht. -/
  | besteht
  /-- Das Mandat ist verloren. -/
  | verloren
  /-- Der Satz regelt den Zeitpunkt des Verlustes nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 70 Abs 5 Satz 3:** Ist auf Grund des aufhebenden Erkenntnisses die teilweise oder gänzliche Wiederholung der Wahl zu einem allgemeinen Vertretungskörper, zum Europäischen Parlament oder zu einem satzungsgebenden Organ erforderlich,
verlieren die betroffenen Mitglieder ihr Mandat erst im Zeitpunkt der Übernahme durch die in der Wiederholungswahl Gewählten (am Tag der Übernahme verloren). Für andere Körper nennt der Satz keinen Zeitpunkt.
@key p70/abs5/satz3 -/
def mandatNachWiederholung (k : Koerper) (wiederholungErforderlich : Bool) (uebernahme : Option Tag) (heute : Tag) : Mandat :=
  if wiederholungsfall k wiederholungErforderlich then
    match uebernahme with
    | none => .besteht
    | some u => if u ≤ heute then .verloren else .besteht
  else .nichtGeregelt

/-! ## Sätze -/

/-- **Fristende:** Wahlverfahren beendet am Mittwoch, 4. 11. 2026: das Ende ist Mittwoch, 2. 12. 2026; bis dahin rechtzeitig, am Tag danach nicht. Beginnt die Frist an einem Samstag (7. 11. 2026), endet sie rechnerisch am Samstag, 5. 12. 2026
und rückt auf Montag, 7. 12. 2026 (§ 126 Abs 2 ZPO). -/
theorem wahlfrist_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    wahlfrist k .wahlverfahren (t 2026 11 4) 0 false = .ende (.am (t 2026 12 2)) ∧
    wahlfrist k .wahlverfahren (t 2026 11 7) 0 false = .ende (.am (t 2026 12 7)) ∧
    wahlfrist k .bescheidOderErkenntnis 0 (t 2026 11 4) false = .ende (.am (t 2026 12 2)) ∧
    wahlfrist k .bescheidOderErkenntnis 0 (t 2026 11 4) true = .nachWahlordnung := by decide

/-- **Grenzfälle der Rechtzeitigkeit** (beidseitig): am letzten Tag `ja`, am Tag danach `nein`; Samstag als rechnerisches Ende rückt nach § 126 Abs 2 ZPO auf Montag: Freitag und Samstag sind nach beiden Lesarten `ja`,
Sonntag und Montag nur nach der Lesart mit Verschiebung (`offen`), Dienstag `nein`;
bestimmt die Wahlordnung anderes, ist die Frage offen. -/
theorem wahlanfechtung_grenzen :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let b (x : Tag) : Einbringung := ⟨false, 0, x⟩
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 4) 0 false (b (t 2026 12 2)) = .ja ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 4) 0 false (b (t 2026 12 3)) = .nein ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 7) 0 false (b (t 2026 12 5)) = .ja ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 7) 0 false (b (t 2026 12 6)) = .offen ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 7) 0 false (b (t 2026 12 7)) = .offen ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 7) 0 false (b (t 2026 12 8)) = .nein ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 7) 0 false (b (t 2026 12 4)) = .ja ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 4) 0 true (b (t 2026 12 3)) = .offen := by decide

/-- **„Mit Ablauf des Tages“ (beide Lesarten des Beginns):** Zeitpunkt der Kenntnis oder Beendigung am Mittwoch, 4. 11. 2026, vier Wochen: Ereignistag als Beginn ergibt Ende am 2. 12., der Tag danach als Beginn das Ende am 3. 12.:
bis 2. 12. `ja`, am 3. 12. `offen`, danach `nein`. Beginnt die Frist am Samstag, 7. 11. 2026, enden die Lesarten am 5. 12. (Samstag), 6. 12. (Sonntag, verschoben) und 7. 12. (Montag): bis 5. 12. `ja`, am 6. und 7. 12. `offen`, ab 8. 12. `nein`. -/
theorem ablauf_lesarten :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let b (x : Tag) : Einbringung := ⟨false, 0, x⟩
    fristgerechtAblauf k (t 2026 11 4) 4 (b (t 2026 12 2)) = .ja ∧ fristgerechtAblauf k (t 2026 11 4) 4 (b (t 2026 12 3)) = .offen ∧
    fristgerechtAblauf k (t 2026 11 4) 4 (b (t 2026 12 4)) = .nein ∧
    fristgerechtAblauf k (t 2026 11 7) 4 (b (t 2026 12 5)) = .ja ∧ fristgerechtAblauf k (t 2026 11 7) 4 (b (t 2026 12 6)) = .offen ∧
    fristgerechtAblauf k (t 2026 11 7) 4 (b (t 2026 12 7)) = .offen ∧ fristgerechtAblauf k (t 2026 11 7) 4 (b (t 2026 12 8)) = .nein := by decide

/-- **Postlauf (§ 35 Abs 2 VfGG):** Am letzten Tag zur Post gegeben, später eingelangt: rechtzeitig; am Tag danach aufgegeben: nicht. Auf anderem Weg zählt das Einlangen. -/
theorem postlauf_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 4) 0 false ⟨true, t 2026 12 2, t 2026 12 5⟩ = .ja ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 4) 0 false ⟨true, t 2026 12 3, t 2026 12 4⟩ = .nein ∧
    wahlanfechtungRechtzeitig k .wahlverfahren (t 2026 11 4) 0 false ⟨false, t 2026 12 2, t 2026 12 3⟩ = .nein := by decide

/-- **Brücke zu Paket 3:** Das Ende nach `wochenfristEnde` ist das der Hauptlesart von `FristberechnungVfGH.wochenfristEnde` und das von `GrundbausteineVfGH.wochenfristEnde`; die Lesart ohne Verschiebung ist das rechnerische Ende, der
Maßgebliche Tag der Einbringung stimmt mit `FristberechnungVfGH.massgeblicherTag` überein. -/
theorem bruecke_fristberechnung (k : Fristkalender) (beginn : Tag) (wochen : Nat) (e : Einbringung) :
    wochenfristEnde k beginn wochen =
      .am (AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde AustrianLawLean.VfGG.FristberechnungVfGH.hauptlesart k beginn wochen) ∧
    AustrianLawLean.VfGG.GrundbausteineVfGH.wochenfristEnde k beginn wochen =
      AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde AustrianLawLean.VfGG.FristberechnungVfGH.hauptlesart k beginn wochen ∧
    beginn + 7 * wochen =
      AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde ⟨.keine, .ereignistag⟩ k beginn wochen ∧
    AustrianLawLean.VfGG.FristberechnungVfGH.massgeblicherTag e.zuFrist = e.massgeblich := by
  have h : Regel.zpo126.verschiebe k false (beginn + 7 * wochen) = Regel.zpo126.verschiebe k true (beginn + 7 * wochen) := rfl
  refine ⟨?_, rfl, rfl, ?_⟩
  · unfold wochenfristEnde Regel.ende AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde AustrianLawLean.VfGG.FristberechnungVfGH.verschiebeEnde
      AustrianLawLean.VfGG.FristberechnungVfGH.hauptlesart AustrianLawLean.VfGG.FristberechnungVfGH.beginnTag
    split <;> simp [Ende.aus, h]
  · unfold Einbringung.zuFrist Einbringung.massgeblich
    split <;> rfl

/-- Die Frist nach § 126 Abs 2 ZPO hängt nie von der offenen Notifikation des Karfreitags ab: Das Ende steht immer fest (`Ende.am`). -/
theorem wochenfristEnde_nie_offen (k : Fristkalender) (beginn : Tag) (wochen : Nat) :
    ∃ t, wochenfristEnde k beginn wochen = .am t := by
  have h : Regel.zpo126.verschiebe k false (beginn + 7 * wochen) = Regel.zpo126.verschiebe k true (beginn + 7 * wochen) := rfl
  refine ⟨Regel.zpo126.verschiebe k true (beginn + 7 * wochen), ?_⟩
  unfold wochenfristEnde Regel.ende
  split <;> simp [Ende.aus, h]

/-- Das Ende liegt nie vor dem rechnerischen Ende: Die Verschiebung verlängert die Frist höchstens. -/
theorem wochenfrist_nie_frueher (k : Fristkalender) (beginn : Tag) (wochen : Nat) :
    beginn + 7 * wochen ≤ (wochenfristEnde k beginn wochen).frueh :=
  AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _

/-- **Gemeinde:** Im eigenen Wirkungsbereich ist die Anfechtung vor Erschöpfung des Instanzenzuges gesperrt, sonst nicht; ein Umkehrschluss auf „zulässig“ steht nirgends. -/
theorem einbringbar_beispiele :
    einbringbar true false = .gesperrt ∧ einbringbar true true = .nichtGeregelt ∧
    einbringbar false false = .nichtGeregelt ∧ einbringbar false true = .nichtGeregelt := by decide

/-- **Urkunden:** Ohne Bezug keine Pflicht; mit Bezug erfüllt oder verletzt, je nach Anschluss. -/
theorem urkunden_beispiele :
    urkundenPflicht false false = .keinePflicht ∧ urkundenPflicht false true = .keinePflicht ∧
    urkundenPflicht true true = .erfuellt ∧ urkundenPflicht true false = .verletzt := by decide

/-- **Aktenvorlage:** Ohne Einbringung keine Pflicht; danach erfüllt nur mit Übermittlung und Auftrag samt Frist. -/
theorem aktenvorlage_beispiele :
    aktenvorlageAuftrag false true true = .keinePflicht ∧ aktenvorlageAuftrag true true true = .erfuellt ∧
    aktenvorlageAuftrag true false true = .verletzt ∧ aktenvorlageAuftrag true true false = .verletzt := by decide

/-- **Gegenschrift:** Keine Gegenschrift ist nie unzulässig (die Wahlbehörde hat die Wahl); bis zur Vorlage zulässig, danach offen. -/
theorem gegenschrift_beispiele :
    gegenschriftZulaessig none 5 = .ja ∧ gegenschriftZulaessig (some 5) 5 = .ja ∧ gegenschriftZulaessig (some 4) 5 = .ja ∧
    gegenschriftZulaessig (some 6) 5 = .offen := by decide

/-- Keine Gegenschrift ist zulässig, wann immer die Vorlage geschieht. -/
theorem ohne_gegenschrift_zulaessig (vorlage : Tag) : gegenschriftZulaessig none vorlage = .ja := rfl

/-- **Ladungen:** alle Personen. Die Behörde wird nicht geladen, sondern darf einen Vertreter entsenden; die betroffene Person wird nur bei behaupteter Rechtswidrigkeit nach Abs 2 geladen. -/
theorem ladung_beispiele :
    ladung .anfechtendePartei true = .nichtGeregelt ∧ ladung .bewerbendeWaehlergruppe false = .pflicht ∧
    ladung .sonstBerechtigtePartei false = .pflicht ∧ ladung .hoechsteWahlbehoerde false = .freigestellt ∧
    ladung .betroffenePerson true = .pflicht ∧ ladung .betroffenePerson false = .nichtGeregelt ∧
    ladung .andere true = .nichtGeregelt := by decide

/-- Die höchste Wahlbehörde wird in keinem Fall zur Verhandlung geladen, gleich ob Abs 2 behauptet wird: Sie darf nur einen Vertreter entsenden. -/
theorem wahlbehoerde_immer_freigestellt (b : Bool) : ladung .hoechsteWahlbehoerde b = .freigestellt := by
  cases b <;> decide

/-- **Stattgabe:** Pflicht nur bei erwiesener Rechtswidrigkeit mit Einfluss; ohne Nachweis steht fest, dass sie nicht besteht, auch bei offenem Einfluss. -/
theorem stattgabe_beispiele :
    stattgabe .ja .ja = .pflicht ∧ stattgabe .ja .nein = .nichtGeregelt ∧ stattgabe .ja .offen = .offen ∧
    stattgabe .nein .ja = .nichtGeregelt ∧ stattgabe .nein .offen = .nichtGeregelt ∧
    stattgabe .offen .ja = .offen ∧ stattgabe .offen .nein = .nichtGeregelt ∧ stattgabe .offen .offen = .offen := by decide

/-- Steht fest, dass die Rechtswidrigkeit nicht erwiesen ist, ist das Ergebnis nie `offen`: feststehend schlägt offen. -/
theorem ohne_nachweis_nicht_offen (w : Wertung) : stattgabe .nein w = .nichtGeregelt := by
  cases w <;> rfl

/-- Steht fest, dass der Einfluss auf das Wahlergebnis fehlt, besteht die Pflicht nicht, auch wenn die Rechtswidrigkeit noch offen ist. -/
theorem ohne_einfluss_nicht_offen (w : Wertung) : stattgabe w .nein = .nichtGeregelt := by
  cases w <;> rfl

/-- **Aufhebung:** ganzes Verfahren oder genau bezeichnete Teile genügen; ohne beides verletzt. -/
theorem aufhebung_beispiele :
    aufhebungsausspruch true false = .erfuellt ∧ aufhebungsausspruch false true = .erfuellt ∧
    aufhebungsausspruch true true = .erfuellt ∧ aufhebungsausspruch false false = .verletzt := by decide

/-- **Aussprüche und Folgen** je Grund: Nichtigerklärung, Ausspruch über andere Wahlen, Freiwerden nach der Wahlordnung nur im Fall der nicht wählbaren Person. -/
theorem ausspruch_beispiele :
    pflichtausspruch .nichtWaehlbarGewaehlt = .wahlDerPersonNichtig ∧ pflichtausspruch .waehlbarkeitAberkannt = .ueberWahlAndererPersonenAussprechen ∧
    pflichtausspruch .andererGrund = .keinBesonderer ∧ freiwerdenNachWahlordnung .nichtWaehlbarGewaehlt = .besteht ∧
    freiwerdenNachWahlordnung .waehlbarkeitAberkannt = .nichtGeregelt ∧ freiwerdenNachWahlordnung .andererGrund = .nichtGeregelt ∧
    richtigstellung true = .besteht ∧ richtigstellung false = .nichtGeregelt := by decide

/-- **Bindung und Zustellung:** nur nach Stattgabe (und bei weiteren Verfügungen für die Bindung). -/
theorem bindung_zustellung_beispiele :
    bindungDerWahlbehoerde true true = .besteht ∧ bindungDerWahlbehoerde true false = .nichtGeregelt ∧
    bindungDerWahlbehoerde false true = .nichtGeregelt ∧ zustellungAnVorsitzenden true = .besteht ∧
    zustellungAnVorsitzenden false = .nichtGeregelt := by decide

/-- **Fernbleiben:** am Tag der Zustellung (Tag 10) noch nicht, am Tag danach ja (ohne Wiederholungswahl); bei Wiederholungswahl im allgemeinen Vertretungskörper hängt es von der Lesart ab, bei der Landesregierung nicht. -/
theorem fernbleiben_beispiele :
    fernbleiben .landesregierung false 10 10 = .keinePflicht ∧ fernbleiben .landesregierung false 10 11 = .pflicht ∧
    fernbleiben .allgemeinerVertretungskoerper true 10 11 = .offen ∧ fernbleiben .allgemeinerVertretungskoerper true 10 11 .ja = .pflicht ∧
    fernbleiben .allgemeinerVertretungskoerper true 10 11 .nein = .keinePflicht ∧ fernbleiben .allgemeinerVertretungskoerper true 10 10 .ja = .keinePflicht ∧
    fernbleiben .landesregierung true 10 11 = .pflicht ∧ fernbleiben .gemeindevorstand true 10 11 .nein = .pflicht ∧
    fernbleiben .europaeischesParlament true 10 11 = .offen ∧ fernbleiben .satzungsgebendesOrgan true 10 11 = .offen ∧
    fernbleiben .allgemeinerVertretungskoerper false 10 11 = .pflicht := by decide

/-- **Mandat:** bei Wiederholungswahl für die drei Körper erst am Tag der Übernahme verloren (am Vortag besteht es, ohne Übernahme besteht es); sonst regelt der Satz den Zeitpunkt nicht. -/
theorem mandat_beispiele :
    mandatNachWiederholung .allgemeinerVertretungskoerper true (some 20) 20 = .verloren ∧
    mandatNachWiederholung .allgemeinerVertretungskoerper true (some 20) 19 = .besteht ∧
    mandatNachWiederholung .europaeischesParlament true none 99 = .besteht ∧
    mandatNachWiederholung .satzungsgebendesOrgan true (some 20) 21 = .verloren ∧
    mandatNachWiederholung .landesregierung true (some 20) 21 = .nichtGeregelt ∧
    mandatNachWiederholung .gemeindevorstand true (some 20) 21 = .nichtGeregelt ∧
    mandatNachWiederholung .allgemeinerVertretungskoerper false (some 20) 21 = .nichtGeregelt := by decide

/-- Für Landesregierung und Gemeindevorstand gilt der Sonderfall der Wiederholungswahl nie. -/
theorem kein_wiederholungsfall_regierung (b : Bool) :
    wiederholungsfall .landesregierung b = false ∧ wiederholungsfall .gemeindevorstand b = false := by
  cases b <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH
