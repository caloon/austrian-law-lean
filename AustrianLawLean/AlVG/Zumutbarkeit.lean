import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Arbeitswilligkeit und Zumutbarkeit (Art. 2 § 9 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 9 (`NOR40095431`).

§ 9 AlVG sagt, wann jemand arbeitswillig ist (Abs 1), wann eine Beschäftigung zumutbar ist (Abs 2), welcher Berufs- und Entgeltschutz in den ersten Monaten des Bezugs gilt (Abs 3) und welche Folgen Wiedereinstellungszusagen haben (Abs 4 bis 6). Das Modul rechnet die Zahlen des Textes (Wegzeit 90 und 120 Minuten, 100 und 120 Tage, 80, 75 und 100 vH des früheren Entgelts) und führt alle unbestimmten Merkmale („angemessen“, „Gesundheit gefährdet“, „besondere Umstände“) als `Wertung`. Die Sanktion bei Weigerung steht in `AlVG.Sanktionen` (§ 10), die Verwendung des Begriffs für den Anspruch in `AlVG.Anspruchsvoraussetzungen` (§ 7 Abs 2).

Zitate:
* **Art. 2 § 9 AlVG:**
  * § 9 Abs 1: „Arbeitswillig ist, wer bereit ist, eine durch die regionale Geschäftsstelle oder einen vom Arbeitsmarktservice beauftragten, die Arbeitsvermittlung im Einklang mit den Vorschriften der §§ 2 bis 7 des Arbeitsmarktförderungsgesetzes (AMFG), BGBl. Nr. 31/1969, durchführenden Dienstleister vermittelte zumutbare Beschäftigung in einem Arbeitsverhältnis als Dienstnehmer im Sinn des § 4 Abs. 2 ASVG anzunehmen, sich zum Zwecke beruflicher Ausbildung nach- oder umschulen zu lassen, an einer Maßnahme zur Wiedereingliederung in den Arbeitsmarkt teilzunehmen, von einer sonst sich bietenden Arbeitsmöglichkeit Gebrauch zu machen und von sich aus alle gebotenen Anstrengungen zur Erlangung einer Beschäftigung zu unternehmen, soweit dies entsprechend den persönlichen Fähigkeiten zumutbar ist.“
  * § 9 Abs 2 Satz 1: „Eine Beschäftigung ist zumutbar, wenn sie den körperlichen Fähigkeiten der arbeitslosen Person angemessen ist, ihre Gesundheit und Sittlichkeit nicht gefährdet, angemessen entlohnt ist, in einem nicht von Streik oder Aussperrung betroffenen Betrieb erfolgen soll, in angemessener Zeit erreichbar ist oder eine entsprechende Unterkunft am Arbeitsort zur Verfügung steht sowie gesetzliche Betreuungsverpflichtungen eingehalten werden können.“
  * § 9 Abs 2 Satz 2: „Als angemessene Entlohnung gilt grundsätzlich eine zumindest den jeweils anzuwendenden Normen der kollektiven Rechtsgestaltung entsprechende Entlohnung.“
  * § 9 Abs 2 Satz 3: „Die zumutbare tägliche Wegzeit für Hin- und Rückweg beträgt jedenfalls eineinhalb Stunden und bei einer Vollzeitbeschäftigung jedenfalls zwei Stunden.“
  * § 9 Abs 2 Satz 4: „Wesentlich darüber liegende Wegzeiten sind nur unter besonderen Umständen, insbesondere wenn am Wohnort lebende Personen üblicher Weise eine längere Wegzeit zum Arbeitsplatz zurückzulegen haben oder besonders günstige Arbeitsbedingungen geboten werden, zumutbar.“
  * § 9 Abs 3 Satz 1: „In den ersten 100 Tagen des Bezuges von Arbeitslosengeld auf Grund einer neu erworbenen Anwartschaft ist eine Vermittlung in eine nicht dem bisherigen Tätigkeitsbereich entsprechende Tätigkeit nicht zumutbar, wenn dadurch eine künftige Beschäftigung im bisherigen Beruf wesentlich erschwert wird.“
  * § 9 Abs 3 Satz 2: „In den ersten 120 Tagen des Bezuges von Arbeitslosengeld auf Grund einer neu erworbenen Anwartschaft ist eine Beschäftigung in einem anderen Beruf oder eine Teilzeitbeschäftigung nur zumutbar, wenn das sozialversicherungspflichtige Entgelt mindestens 80 vH des der letzten Bemessungsgrundlage für das Arbeitslosengeld entsprechenden Entgelts beträgt.“
  * § 9 Abs 3 Satz 3: „In der restlichen Zeit des Bezuges von Arbeitslosengeld ist eine Beschäftigung in einem anderen Beruf oder eine Teilzeitbeschäftigung nur zumutbar, wenn das sozialversicherungspflichtige Entgelt mindestens 75 vH des der letzten Bemessungsgrundlage für das Arbeitslosengeld entsprechenden Entgelts beträgt.“
  * § 9 Abs 3 Satz 4: „Entfällt im maßgeblichen Bemessungszeitraum mindestens die Hälfte der Beschäftigungszeiten auf Teilzeitbeschäftigungen mit weniger als 75 vH der Normalarbeitszeit, so ist während des Bezuges von Arbeitslosengeld eine Beschäftigung in einem anderen Beruf oder eine Teilzeitbeschäftigung nur zumutbar, wenn das sozialversicherungspflichtige Entgelt mindestens die Höhe des der letzten Bemessungsgrundlage für das Arbeitslosengeld entsprechenden Entgelts erreicht.“
  * § 9 Abs 3 Satz 5: „Der besondere Entgeltschutz nach Teilzeitbeschäftigungen gilt jedoch nur, wenn die arbeitslose Person dem Arbeitsmarktservice Umfang und Ausmaß der Teilzeitbeschäftigungen durch Vorlage von Bestätigungen ehemaliger Arbeitgeber nachgewiesen hat.“
  * § 9 Abs 3 Satz 6: „Ist die Erbringung eines solchen Nachweises mit zumutbaren Bemühungen nicht möglich, so genügt die Glaubhaftmachung.“
  * § 9 Abs 4: „Zumutbar ist eine von der regionalen Geschäftsstelle vermittelte Beschäftigung auch dann, wenn eine Wiedereinstellungszusage von einem früheren Arbeitgeber erteilt wurde oder sich die arbeitslose Person schon zur Aufnahme einer Beschäftigung in Zukunft verpflichtet hat (Einstellungsvereinbarung).“
  * § 9 Abs 5 Satz 1: „Die arbeitslose Person ist zum Ersatz eines allfälligen Schadens, der aus der Nichterfüllung der Einstellungsvereinbarung wegen Antritt einer anderen Beschäftigung entstanden ist, nicht verpflichtet.“
  * § 9 Abs 5 Satz 2: „Sie soll jedoch dem früheren Arbeitgeber ihr Abstandnehmen vom Wiederantritt der Beschäftigung vor dem Wiederantrittstermin bekannt geben.“
  * § 9 Abs 5 Satz 3: „Ansprüche aus einem früheren Arbeitsverhältnis, auf die die arbeitslose Person anlässlich der Beendigung nur wegen der erteilten Wiedereinstellungszusage oder nur wegen der geschlossenen Wiedereinstellungsvereinbarung verzichtet hat, leben wieder auf, wenn sie dem früheren Arbeitgeber ihr Abstandnehmen vom Wiederantritt der Beschäftigung vor dem Wiederantrittstermin bekannt gibt.“
  * § 9 Abs 6 Satz 1: „Wenn in Folge eines Wiedereinstellungsvertrages oder einer Wiedereinstellungszusage Ansprüche aus dem beendeten Arbeitsverhältnis nicht oder nicht zur Gänze erfüllt worden sind, so werden diese spätestens zu jenem Zeitpunkt fällig, zu dem die arbeitslose Person ihre Beschäftigung gemäß dem Wiedereinstellungsvertrag (der Wiedereinstellungszusage) hätte aufnehmen müssen, sofern durch Gesetz nicht anderes bestimmt ist.“
  * § 9 Abs 6 Satz 2: „Verjährungs- und Verfallfristen verlängern sich um den Zeitraum zwischen Beendigung des Arbeitsverhältnisses und dem vereinbarten Zeitpunkt der Wiederaufnahme der Beschäftigung.“
  * § 9 Abs 7 Satz 1: „Als Beschäftigung gilt, unbeschadet der erforderlichen Beurteilung der Zumutbarkeit im Einzelfall, auch ein der Wiedereingliederung in den Arbeitsmarkt dienendes Arbeitsverhältnis im Rahmen eines Sozialökonomischen Betriebes (SÖB) oder eines Gemeinnützigen Beschäftigungsprojektes (GBP), soweit dieses den arbeitsrechtlichen Vorschriften und den in den Richtlinien des Verwaltungsrates geregelten Qualitätsstandards entspricht.“
  * § 9 Abs 7 Satz 2: „Im Rahmen dieser Qualitätsstandards ist jedenfalls die gegebenenfalls erforderliche sozialpädagogische Betreuung, die Zielsetzung der mit dem Arbeitsverhältnis verbundenen theoretischen und praktischen Ausbildung sowie im Falle der Arbeitskräfteüberlassung das zulässige Ausmaß überlassungsfreier Zeiten und die Verwendung überlassungsfreier Zeiten zu Ausbildungs- und Betreuungszwecken festzulegen.“
  * § 9 Abs 8 Satz 1: „Wenn im Zuge von Maßnahmen des Arbeitsmarktservice Arbeitserprobungen stattfinden, so haben diese Arbeitserprobungen den in den Richtlinien des Verwaltungsrates geregelten Qualitätsstandards zu entsprechen.“
  * § 9 Abs 8 Satz 2: „Arbeitserprobungen dürfen nur zur Überprüfung vorhandener oder im Rahmen der Maßnahme erworbener Kenntnisse und Fertigkeiten sowie der Einsatzmöglichkeiten in einem Betrieb eingesetzt werden und eine diesen Zielen angemessene Dauer nicht überschreiten.“
  * § 9 Abs 8 Satz 3: „Bei Maßnahmen zur Wiedereingliederung in den Arbeitsmarkt hat das Arbeitsmarktservice der arbeitslosen Person die Gründe anzugeben, die eine Teilnahme an einer derartigen Maßnahme als zur Verbesserung der Wiederbeschäftigungschancen notwendig oder nützlich erscheinen lassen, so weit diese nicht auf Grund der vorliegenden Umstände wie insbesondere einer längeren Arbeitslosigkeit in Verbindung mit bestimmten bereits zB im Betreuungsplan (§ 38c AMSG) erörterten Problemlagen, die einer erfolgreichen Arbeitsaufnahme entgegen stehen, als bekannt angenommen werden können.“
  * § 9 Abs 8 Satz 4: „Eine Maßnahme zur Wiedereingliederung kann auch auf die persönliche Unterstützung bei der Arbeitssuche abzielen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Norm „AlVG §9“ (der Vorschlag des Vorbereitungswerkzeugs, „AlVG Art9“, fand nichts und wurde ersetzt): 7 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH (für die Zumutbarkeit wäre die VwGH-Rechtsprechung die wichtigere Quelle).
* **RS0047284** (`ECLI:AT:OGH0002:1995:RS0047284`, 9ObA27/95; 8ObA300/95 (8ObA301/95); 8ObA306/95; 9ObA2016/96b; 8ObA216/96; 9ObA105/95; 9ObA2122/96s; 9ObA216/97y; 9ObA271/98p; 9ObA58/00w; 8ObA91/04x; 8ObS20/06h; 8ObA22/08f; 8ObA27/12x; 8ObA87/23m; 2024-04-25), zu Abs 5: »Unabhängig davon, ob die Parteien von einer unechten oder echten Unterbrechung des Arbeitsverhältnisses ausgingen und unabhängig von der Art der späteren Erklärung des Arbeitnehmers, die Arbeit nicht mehr antreten zu wollen, bleiben diesem die auflösungsabhängigen Ansprüche (hier Abfertigung und Urlaubsentschädigung) gewahrt. Dabei spielt es auch keine Rolle, wenn der arbeitslose Arbeitnehmer eine nicht vom Arbeitsamt vermittelte Beschäftigung angetreten und auch zur Zeit der vereinbarten Wiedereinstellung beibehalten hat.« Sie bestätigt Abs 5 Satz 3 für die Fälle, in denen der Verzicht nur wegen der Zusage erfolgte (`Zumutbarkeit.verzichtLebtAuf`).
* **RS0106948** (`ECLI:AT:OGH0002:1997:RS0106948`, 8ObA2241/96h; 9ObA271/98p; 9ObA62/11z; 2012-02-27), zu Abs 6: »Diese Bestimmung ist dahin auszulegen, daß die Fälligkeit der auflösungsabhängigen Ansprüche im Fall einer Wiedereinstellungszusage zu dem Zeitpunkt eintritt, zu dem der Arbeitnehmer bei Annahme des Anbotes des Arbeitgebers die Arbeit anzutreten hätte (so schon 9 Ob A 2122/96s).« Das entspricht Abs 6 Satz 1 (`Zumutbarkeit.faelligSpaetestens`).
* **RS0096966** (`ECLI:AT:OGH0002:1996:RS0096966`, 8ObA306/95; 1996-02-08): »Den nach ihrem Zweck zwingenden gesetzlichen Anordnungen des § 9 Abs 5 bis 7 AlVG muß die Bestimmung des § 15 Z 2 1.Absatz des Kollektivvertrages für Arbeitnehmer in den Gartenbaubetrieben Oberösterreichs, wonach die Zusammenrechnung dann nicht stattzufinden hat, wenn der Dienstnehmer nach Wegfall des Hinderungsgrundes die Arbeit nicht wieder aufnimmt, als (nunmehr) gesetzwidrig weichen.« Der Rechtssatz zählt noch „§ 9 Abs 5 bis 7“ in einer früheren Absatzzählung; die geltenden Absätze 5 und 6 tragen diese Regeln. Die Entscheidung betrifft die zwingende Wirkung gegenüber einem Kollektivvertrag; die Rechenregeln des Moduls sind davon nicht berührt (gelesen, nicht modelliert).
* **RS0096963** (`ECLI:AT:OGH0002:1996:RS0096963`, 8ObA306/95; 1996-02-08): »Die Anwendung der Bestimmungen des § 9 Abs 5 bis 7 AlVG 1977 auch auf Landarbeiter und Forstarbeiter ist verfassungskonform.« Verfassungsrechtliche Aussage, nicht modelliert.
* **RS0115875** (`ECLI:AT:OGH0002:2001:RS0115875`, 10ObS291/01v; 10ObS166/09y; 10ObS129/12m; 10ObS23/23i; 2024-01-16): »Während der Dauer des Arbeitslosengeldbezuges ist der Eintritt der Arbeitsunfähigkeit nach den Verweisungsbestimmungen des pensionsrechtlichen Invaliditätsbegriffs beziehungsweise Berufsunfähigkeitsbegriffs zu bestimmen. Dabei dürfen die Zumutbarkeitskriterien des § 9 Abs 2 AlVG nicht ausser Acht gelassen werden.« Verbindet § 8 mit § 9 Abs 2; siehe `AlVG.Anspruchsvoraussetzungen`.
* **RS0128211** (`ECLI:AT:OGH0002:2012:RS0128211`, 10ObS85/12s; 10ObS56/13b; 10ObS10/14i; 2014-02-25): »Das Bestehen einer Sanktionsmöglichkeit iSd §§ 9, 10 AlVG ist als ausschlaggebendes Moment für das Bestehen des Unfallversicherungsschutzes gemäß § 176 Abs 1 Z 8 ASVG anzusehen. Da aber die Rechtmäßigkeit der Verhängung einer Sanktion erst im Nachhinein beurteilt wird, kommt es für das Bestehen des Unfallversicherungsschutzes darauf an, ob der Arbeitslose im konkreten Fall vom AMS unter Sanktionsandrohung verpflichtet wurde, sich um eine konkrete Stelle zu bewerben bzw eine bestimmte Zahl an Bewerbungen nachzuweisen (und nicht darauf, ob die Weigerung des Arbeitslosen tatsächlich sanktionierbar wäre).« Es geht um die Unfallversicherung (§ 176 Abs 1 Z 8 ASVG), nicht um die Zumutbarkeit selbst; nicht modelliert.
* **RS0117316** (`ECLI:AT:OGH0002:2003:RS0117316`, 10ObS420/02s; 10ObS25/11s; 10ObS85/12s; 10ObS56/13b; 2013-06-25): »Da der Arbeitsuchende aufgrund der nunmehr geltenden Gesetzeslage (Beschäftigungssicherungsnovelle1993, § 9 Abs 1 AlVG) auch zur selbständigen Arbeitssuche verpflichtet ist, ist der Unfallversicherungsschutz auch dann zu bejahen, wenn der Arbeitssuchende beweisen kann, dass sich der Unfall bei der (selbständigen) Arbeitssuche ereignete. Auch in diesen Fällen hat der Betreffende im Sinne des § 176 Abs 1 Z 8 ASVG […] eine Arbeitsstelle aufgesucht.« Unfallversicherungsschutz bei selbständiger Arbeitssuche (Abs 1 letzte Alternative); nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 9 Abs 2 Satz 3 und 4: „jedenfalls eineinhalb Stunden“ und „wesentlich darüber“. Zwischen der Grenze und einer wesentlichen Überschreitung sagt der Text nichts; das Modell liefert dort `offen` (`Zumutbarkeit.wegzeit_grenzen`).
* § 9 Abs 2 Satz 2: „grundsätzlich“. Ein Lohn unter dem Kollektivvertrag ist nicht ohne Weiteres unangemessen; das Modell liefert `offen`, nicht `nein` (`Zumutbarkeit.entlohnung_beispiele`).
* § 9 Abs 3: „In den ersten 100 Tagen des Bezuges“: Das Modell zählt den ersten Bezugstag als Tag 1 und lässt den 100. (120.) Tag noch dazugehören (`Zumutbarkeit.berufsschutz_beispiele`, `Zumutbarkeit.entgeltschutz_beispiele`).
* § 9 Abs 3 Satz 4 und 5: Der besondere Entgeltschutz bei Teilzeit gilt „nur, wenn“ der Nachweis erbracht ist; ohne ihn gelten die Prozentsätze der Sätze 2 und 3 (Annahme: Satz 5 nimmt nur die 100-vH-Stufe zurück).

## Befunde

* **Arbeitswillig nur mit allen fünf Bereitschaften (`Zumutbarkeit.arbeitswillig_beispiele`).**
* **Zumutbar nur mit allen sechs Merkmalen (`Zumutbarkeit.zumutbar_beispiele`).**
* **Wegzeit: 90 oder 120 Minuten jedenfalls, mehr offen (`Zumutbarkeit.wegzeit_grenzen`, `Zumutbarkeit.wegzeit_vollzeit_laenger`).**
* **Berufs- und Entgeltschutz mit beidseitigen Tagesgrenzen (`Zumutbarkeit.berufsschutz_beispiele`, `Zumutbarkeit.entgeltschutz_beispiele`, `Zumutbarkeit.entgelt_grenzen`).**
* **Wiedereinstellung (`Zumutbarkeit.wiedereinstellung_beispiele`) und SÖB (`Zumutbarkeit.soeb_beispiele`).**

**Annahmen:** (1) Beträge in ganzen Cent, Wegzeiten in Minuten. (2) Der Bezugstag zählt ab 1. (3) Das der letzten Bemessungsgrundlage entsprechende Entgelt ist Eingabe. (4) Die Fristverlängerung der Verjährung rechnet in Tagen zwischen Beendigung und vereinbarter Wiederaufnahme.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 71 Mutanten, 68 gültig, 65 getötet, 3 überlebt, 3 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Überlebende (3), alle gleichwertig: zweimal vertauschte Argumente einer Kleene-Konjunktion (arbeitswillig, zumutbar): Die Kleene-Verknüpfungen der Wertungen sind nach ihrer Tabelle (Grundlagen/Wertung.lean) in beiden Argumenten vertauschbar. faelligSpaetestens mit Datum.le statt Datum.lt: bei gleichem Datum liefern beide Zweige dasselbe Datum.

## Nicht modelliert

* @nicht-modelliert art2p9/abs4: Klarstellung, dass eine Wiedereinstellungszusage oder Einstellungsvereinbarung die Zumutbarkeit einer vermittelten Beschäftigung nicht ausschließt; sie schränkt nur ein, was sonst als Ausschlussgrund denkbar wäre, und hat keine eigene Rechenregel.
* @nicht-modelliert art2p9/abs5/satz1: Haftungsausschluss (kein Schadenersatz wegen Nichterfüllung der Einstellungsvereinbarung): keine Eingabe, die das Ergebnis ändern könnte.
* @nicht-modelliert art2p9/abs5/satz2: Sollvorschrift („soll jedoch“) ohne Rechtsfolge im Modell.
* @nicht-modelliert art2p9/abs7/satz2: Festlegung der Qualitätsstandards in den Richtlinien des Verwaltungsrates: Organisationsnorm (die Standards sind keine Eingabe).
* @nicht-modelliert art2p9/abs8: Qualitätsstandards und Begründungspflichten des Arbeitsmarktservice bei Arbeitserprobungen und Wiedereingliederungsmaßnahmen: Organisationsnorm ohne Zahl, Frist oder Ausnahme (die Dauer „angemessen“ ist unbestimmt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 AlVG | `zumutbar_beispiele`, `arbeitswillig_beispiele`, `wegzeit_grenzen`, `wegzeit_vollzeit_laenger`, `entlohnung_beispiele`, `berufsschutz_beispiele`

namespace AustrianLawLean.AlVG.Zumutbarkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abs 1: Arbeitswilligkeit -/

/-- Abs 1: Arbeitswillig ist, wer bereit ist, (1) eine vermittelte zumutbare Beschäftigung als Dienstnehmer anzunehmen, (2) sich
    nach- oder umschulen zu lassen, (3) an einer Maßnahme zur Wiedereingliederung teilzunehmen, (4) von einer sonst sich bietenden
    Arbeitsmöglichkeit Gebrauch zu machen und (5) von sich aus alle gebotenen Anstrengungen zur Erlangung einer Beschäftigung zu
    unternehmen, jeweils soweit dies den persönlichen Fähigkeiten entsprechend zumutbar ist. Jede Bereitschaft ist eine Wertung;
    ein feststehendes `nein` macht die Person unwillig, auch wenn eine andere Bereitschaft offen ist.
    @key art2p9/abs1 -/
def arbeitswillig (beschaeftigung schulung wiedereingliederung arbeitsmoeglichkeit anstrengungen : Wertung) : Wertung :=
  Wertung.und beschaeftigung (Wertung.und schulung (Wertung.und wiedereingliederung
    (Wertung.und arbeitsmoeglichkeit anstrengungen)))

/-! ## Abs 2: Zumutbarkeit -/

/-- Abs 2 Satz 3: die jedenfalls zumutbare tägliche Wegzeit für Hin- und Rückweg in Minuten: eineinhalb Stunden, bei einer
    Vollzeitbeschäftigung zwei Stunden.
    @key art2p9/abs2/satz3 -/
def wegzeitGrenze (vollzeit : Bool) : Nat := if vollzeit then 120 else 90

/-- Abs 2 Satz 3 und 4: Bis zur Grenze ist die Wegzeit jedenfalls zumutbar (`ja`). „Wesentlich darüber“ liegende Wegzeiten sind nur
    unter besonderen Umständen zumutbar (dann die Wertung `besondereUmstaende`); zwischen der Grenze und einer wesentlichen
    Überschreitung sagt der Text nichts, daher `offen`.
    @key art2p9/abs2/satz4 -/
def wegzeitZumutbar (minuten : Nat) (vollzeit : Bool) (wesentlichDarueber besondereUmstaende : Wertung) : Wertung :=
  if minuten ≤ wegzeitGrenze vollzeit then .ja
  else match wesentlichDarueber with
    | .ja => besondereUmstaende
    | _ => .offen

/-- Abs 2 Satz 2: Als angemessene Entlohnung gilt grundsätzlich eine zumindest kollektivvertragliche Entlohnung. Ein niedrigerer
    Lohn macht die Entlohnung nicht ohne Weiteres unangemessen („grundsätzlich“), daher `offen`.
    @key art2p9/abs2/satz2 -/
def entlohnungAngemessen (lohn kollektivvertragslohn : Nat) : Wertung :=
  if kollektivvertragslohn ≤ lohn then .ja else .offen

/-- Abs 2 Satz 1: Eine Beschäftigung ist zumutbar, wenn sie den körperlichen Fähigkeiten angemessen ist, Gesundheit und Sittlichkeit
    nicht gefährdet, angemessen entlohnt ist, in einem nicht von Streik oder Aussperrung betroffenen Betrieb erfolgen soll, in
    angemessener Zeit erreichbar ist oder eine Unterkunft zur Verfügung steht und gesetzliche Betreuungsverpflichtungen eingehalten
    werden können. Sechs Wertungen, Kleene-Verknüpfung.
    @key art2p9/abs2/satz1 -/
def zumutbar (koerperlich gesundheitSittlichkeit entlohnung streikfrei erreichbar betreuung : Wertung) : Wertung :=
  Wertung.und koerperlich (Wertung.und gesundheitSittlichkeit (Wertung.und entlohnung
    (Wertung.und streikfrei (Wertung.und erreichbar betreuung))))

/-! ## Abs 3: Berufs- und Entgeltschutz -/

/-- Abs 3 Satz 1: In den ersten 100 Tagen des Bezugs (auf Grund einer neu erworbenen Anwartschaft) ist eine Vermittlung in eine nicht dem
    bisherigen Tätigkeitsbereich entsprechende Tätigkeit nicht zumutbar, wenn dadurch eine künftige Beschäftigung im bisherigen Beruf
    wesentlich erschwert wird. `bezugstag` zählt ab 1. Ergebnis: ob Satz 1 der Zumutbarkeit nicht entgegensteht.
    @key art2p9/abs3/satz1 -/
def berufsschutz (bezugstag : Nat) (neueAnwartschaft : Bool) (rueckkehrWesentlichErschwert : Wertung) : Wertung :=
  if neueAnwartschaft && bezugstag ≤ 100 then Wertung.nicht rueckkehrWesentlichErschwert else .ja

/-- Abs 3 Satz 2 bis 4: der Prozentsatz des der letzten Bemessungsgrundlage entsprechenden Entgelts, das eine Beschäftigung in einem
    anderen Beruf oder Teilzeit mindestens erreichen muss: 80 in den ersten 120 Tagen (neue Anwartschaft), später 75; war im
    Bemessungszeitraum mindestens die Hälfte der Beschäftigungszeiten Teilzeit unter 75 vH der Normalarbeitszeit, 100, wenn die
    Teilzeit nachgewiesen (oder glaubhaft gemacht, Satz 5 und 6) ist. Ohne anderen Beruf oder Teilzeit gibt es diesen Schutz nicht.
    @key art2p9/abs3/satz2, art2p9/abs3/satz3, art2p9/abs3/satz4, art2p9/abs3/satz5, art2p9/abs3/satz6 -/
def entgeltschutz (anderesBerufOderTeilzeit : Bool) (bezugstag : Nat) (neueAnwartschaft : Bool)
    (haelfteTeilzeitUnter75 nachweisOderGlaubhaft : Bool) : Option Nat :=
  if !anderesBerufOderTeilzeit then none
  else if haelfteTeilzeitUnter75 && nachweisOderGlaubhaft then some 100
  else if neueAnwartschaft && bezugstag ≤ 120 then some 80
  else some 75

/-- Hat das Entgelt den Schutz erreicht? `bemessung` ist das der letzten Bemessungsgrundlage entsprechende Entgelt, beides in Cent. -/
def entgeltErreicht (prozent bemessung entgelt : Nat) : Bool := bemessung * prozent ≤ entgelt * 100

/-! ## Abs 4 bis 8: Wiedereinstellung, SÖB und GBP -/

/-- Abs 6 Satz 1: Ansprüche aus dem beendeten Arbeitsverhältnis, die wegen eines Wiedereinstellungsvertrags oder einer
    Wiedereinstellungszusage nicht erfüllt worden sind, werden spätestens zum Zeitpunkt fällig, zu dem die Beschäftigung hätte
    aufgenommen werden müssen (früher, wenn das Gesetz anderes bestimmt).
    @key art2p9/abs6/satz1 -/
def faelligSpaetestens (urspruenglicheFaelligkeit wiederantritt : Datum) : Datum :=
  if Datum.lt wiederantritt urspruenglicheFaelligkeit then wiederantritt else urspruenglicheFaelligkeit

/-- Abs 6 Satz 2: Verjährungs- und Verfallfristen verlängern sich um den Zeitraum zwischen Beendigung des Arbeitsverhältnisses und
    dem vereinbarten Zeitpunkt der Wiederaufnahme (in Tagen).
    @key art2p9/abs6/satz2 -/
def verlaengertesFristende (fristende beendigung wiederaufnahme : Datum) : Datum :=
  Datum.plusTage fristende (Datum.toTag wiederaufnahme - Datum.toTag beendigung)

/-- Abs 5 Satz 3: Ansprüche, auf die die arbeitslose Person anlässlich der Beendigung nur wegen der Wiedereinstellungszusage oder
    -vereinbarung verzichtet hat, leben wieder auf, wenn sie dem früheren Arbeitgeber ihr Abstandnehmen vor dem Wiederantrittstermin
    bekannt gibt (bekannt gegeben spätestens am Tag vor dem Termin).
    @key art2p9/abs5/satz3 -/
def verzichtLebtAuf (verzichtNurWegenZusage : Bool) (bekanntgabe wiederantritt : Datum) : Bool :=
  verzichtNurWegenZusage && Datum.lt bekanntgabe wiederantritt

/-- Abs 7 Satz 1: Als Beschäftigung gilt auch ein der Wiedereingliederung dienendes Arbeitsverhältnis in einem Sozialökonomischen
    Betrieb (SÖB) oder Gemeinnützigen Beschäftigungsprojekt (GBP), soweit es den arbeitsrechtlichen Vorschriften und den Qualitätsstandards
    der Richtlinien des Verwaltungsrates entspricht; die Zumutbarkeit im Einzelfall bleibt unberührt.
    @key art2p9/abs7/satz1 -/
def giltAlsBeschaeftigung (soebOderGbp arbeitsrechtlichOk qualitaetsstandardsOk : Bool) : Bool :=
  soebOderGbp && arbeitsrechtlichOk && qualitaetsstandardsOk

/-! ## Muster und Sätze -/

/-- Befund: Zumutbar nur, wenn alle sechs Merkmale zutreffen; ein feststehendes `nein` schlägt offene Merkmale. -/
theorem zumutbar_beispiele :
    zumutbar .ja .ja .ja .ja .ja .ja = .ja ∧ zumutbar .ja .ja .offen .ja .ja .ja = .offen ∧
    zumutbar .ja .nein .offen .ja .ja .ja = .nein ∧ zumutbar .offen .offen .offen .offen .offen .offen = .offen ∧
    zumutbar .nein .ja .ja .ja .ja .ja = .nein ∧ zumutbar .ja .ja .nein .ja .ja .ja = .nein ∧
    zumutbar .ja .ja .ja .nein .ja .ja = .nein ∧ zumutbar .ja .ja .ja .ja .nein .ja = .nein ∧
    zumutbar .ja .ja .ja .ja .ja .nein = .nein ∧ zumutbar .ja .ja .ja .ja .ja .offen = .offen := by
  decide

/-- Befund: Arbeitswillig ist nur, wer alle fünf Bereitschaften hat; ein einziges feststehendes `nein` genügt für „nicht
    arbeitswillig“, auch wenn die übrigen offen sind. -/
theorem arbeitswillig_beispiele :
    arbeitswillig .ja .ja .ja .ja .ja = .ja ∧ arbeitswillig .ja .ja .offen .ja .ja = .offen ∧
    arbeitswillig .offen .offen .nein .offen .offen = .nein ∧
    arbeitswillig .nein .ja .ja .ja .ja = .nein ∧ arbeitswillig .ja .nein .ja .ja .ja = .nein ∧
    arbeitswillig .ja .ja .nein .ja .ja = .nein ∧ arbeitswillig .ja .ja .ja .nein .ja = .nein ∧
    arbeitswillig .ja .ja .ja .ja .nein = .nein := by
  decide

/-- Befund (Abs 2 Satz 3, beidseitig): 90 Minuten (ohne Vollzeit) und 120 Minuten (mit Vollzeit) sind jedenfalls zumutbar, eine
    Minute mehr ist nicht ohne Weiteres zumutbar: dann `offen`, bei wesentlicher Überschreitung die Wertung der besonderen
    Umstände. -/
theorem wegzeit_grenzen :
    wegzeitZumutbar 90 false .nein .nein = .ja ∧ wegzeitZumutbar 91 false .nein .nein = .offen ∧
    wegzeitZumutbar 120 true .nein .nein = .ja ∧ wegzeitZumutbar 121 true .nein .nein = .offen ∧
    wegzeitZumutbar 150 false .ja .ja = .ja ∧ wegzeitZumutbar 150 false .ja .nein = .nein ∧
    wegzeitZumutbar 150 false .ja .offen = .offen ∧ wegzeitZumutbar 91 true .offen .ja = .ja := by
  decide

/-- Befund: Die Wegzeitgrenze mit Vollzeit ist nie niedriger als ohne. -/
theorem wegzeit_vollzeit_laenger : wegzeitGrenze false ≤ wegzeitGrenze true := by decide

/-- Befund (Abs 2 Satz 2): Kollektivvertragslohn oder mehr ist angemessen; weniger ist „offen“, nicht „unangemessen“. -/
theorem entlohnung_beispiele :
    entlohnungAngemessen 200000 200000 = .ja ∧ entlohnungAngemessen 199999 200000 = .offen := by decide

/-- Befund (Abs 3 Satz 1, beidseitig): Der Berufsschutz gilt am 100. Bezugstag noch, am 101. nicht mehr; ohne neue Anwartschaft
    gilt er nicht. -/
theorem berufsschutz_beispiele :
    berufsschutz 100 true .ja = .nein ∧ berufsschutz 101 true .ja = .ja ∧ berufsschutz 100 false .ja = .ja ∧
    berufsschutz 1 true .offen = .offen ∧ berufsschutz 1 true .nein = .ja := by
  decide

/-- Befund (Abs 3 Satz 2 bis 6, beidseitig): 80 vH bis zum 120. Bezugstag, ab dem 121. 75 vH; bei Teilzeit unter 75 vH in der
    Hälfte der Beschäftigungszeiten und Nachweis 100 vH (ohne Nachweis nicht); ohne anderen Beruf oder Teilzeit kein Schutz. -/
theorem entgeltschutz_beispiele :
    entgeltschutz true 120 true false false = some 80 ∧ entgeltschutz true 121 true false false = some 75 ∧
    entgeltschutz true 1 false false false = some 75 ∧ entgeltschutz true 1 true true true = some 100 ∧
    entgeltschutz true 1 true true false = some 80 ∧ entgeltschutz false 1 true true true = none := by
  decide

/-- Befund: Je höher der Prozentsatz, desto weniger Beschäftigungen genügen: Bei 80 vH von 2000 Euro genügen 1600 Euro, 1599,99 nicht;
    bei 75 vH 1500 Euro. -/
theorem entgelt_grenzen :
    entgeltErreicht 80 200000 160000 = true ∧ entgeltErreicht 80 200000 159999 = false ∧
    entgeltErreicht 75 200000 150000 = true ∧ entgeltErreicht 100 200000 199999 = false := by
  decide

/-- Befund (Abs 6): Eine Forderung, die am 1. Juli fällig wäre, wird spätestens zum Wiederantritt fällig; die Verjährung verlängert
    sich um die Tage zwischen Ende und Wiederaufnahme (hier 31 Tage). -/
theorem wiedereinstellung_beispiele :
    faelligSpaetestens ⟨2025, 7, 1⟩ ⟨2025, 4, 1⟩ = ⟨2025, 4, 1⟩ ∧ faelligSpaetestens ⟨2025, 7, 1⟩ ⟨2025, 9, 1⟩ = ⟨2025, 7, 1⟩ ∧
    verlaengertesFristende ⟨2027, 1, 1⟩ ⟨2025, 1, 31⟩ ⟨2025, 3, 3⟩ = ⟨2027, 2, 1⟩ ∧
    verzichtLebtAuf true ⟨2025, 3, 31⟩ ⟨2025, 4, 1⟩ = true ∧ verzichtLebtAuf true ⟨2025, 4, 1⟩ ⟨2025, 4, 1⟩ = false ∧
    verzichtLebtAuf false ⟨2025, 3, 1⟩ ⟨2025, 4, 1⟩ = false := by
  decide +kernel

/-- Befund (Abs 7): Ein SÖB oder GBP-Arbeitsverhältnis gilt nur mit arbeitsrechtlicher und qualitativer Übereinstimmung als
    Beschäftigung. -/
theorem soeb_beispiele :
    giltAlsBeschaeftigung true true true = true ∧ giltAlsBeschaeftigung true true false = false ∧
    giltAlsBeschaeftigung true false true = false ∧ giltAlsBeschaeftigung false true true = false := by
  decide

end AustrianLawLean.AlVG.Zumutbarkeit
