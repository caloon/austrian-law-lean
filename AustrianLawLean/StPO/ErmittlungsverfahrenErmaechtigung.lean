import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Zweck des Ermittlungsverfahrens und Ermächtigung zur Strafverfolgung (§§ 91, 92 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 91 (`NOR40267168`), § 92 (`NOR40050551`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84).

Das Modul rechnet, **was eine Ermittlung ist, welche Erkundigungen keine Ermittlungen sind und in welcher Form sie stattfindet** (§ 91 Abs 2 und 3), und **wann eine Ermächtigung zur Strafverfolgung erteilt, verweigert oder als verweigert anzusehen ist und was daraus folgt** (§ 92: Frist von vierzehn Tagen oder sechs Wochen, Erfordernisse, Rücknahme, Erklärung als Privatbeteiligter).

* **§ 91 StPO:**
  * § 91 Abs 1: „Das Ermittlungsverfahren dient dazu, Sachverhalt und Tatverdacht durch Ermittlungen soweit zu klären, dass die Staatsanwaltschaft über Anklage, Rücktritt von der Verfolgung oder Einstellung des Verfahrens entscheiden kann und im Fall der Anklage eine zügige Durchführung der Hauptverhandlung ermöglicht wird.“
  * § 91 Abs 2 Satz 1: „Ermittlung ist jede Tätigkeit der Kriminalpolizei, der Staatsanwaltschaft oder des Gerichts, die der Gewinnung, Sicherstellung, Auswertung oder Verarbeitung einer Information zur Aufklärung des Verdachts einer Straftat dient.“
  * § 91 Abs 2 Satz 2: „Sie ist nach der in diesem Gesetz vorgesehenen Form entweder als Erkundigung oder als Beweisaufnahme durchzuführen.“
  * § 91 Abs 3: „Erkundigungen (§ 151 Z 1) zur Klärung, ob auf Grund bestimmter Anhaltspunkte angenommen werden kann, dass ein Sachverhalt einem gesetzlichen Tatbild entspricht, sind keine Ermittlungen im Sinn des Abs. 2.“
* **§ 92 StPO:**
  * § 92 Abs 1 Satz 1: „Soweit das Gesetz eine Ermächtigung zur Strafverfolgung voraussetzt, haben Kriminalpolizei oder Staatsanwaltschaft unverzüglich bei der gesetzlich berechtigten Person anzufragen, ob sie die Ermächtigung erteile.“
  * § 92 Abs 1 Satz 2: „Wird diese verweigert, so ist jede weitere Ermittlung gegen die betreffende Person unzulässig und das Verfahren einzustellen.“
  * § 92 Abs 1 Satz 3: „Die Ermächtigung gilt als verweigert, wenn die berechtigte Person sie nicht binnen vierzehn Tagen nach Anfrage erteilt.“
  * § 92 Abs 1 Satz 4: „Diese Frist beträgt im Falle der öffentlichen Beleidigung eines verfassungsmäßigen Vertretungskörpers sechs Wochen; die tagungsfreie Zeit ist nicht einzurechnen.“
  * § 92 Abs 2 Satz 1: „Die Ermächtigung muss sich auf eine bestimmte Person beziehen und spätestens bei Einleitung diversioneller Maßnahmen oder Einbringen der Anklage vorliegen.“
  * § 92 Abs 2 Satz 2: „Sie kann bis zum Schluss des Beweisverfahrens erster Instanz zurückgenommen werden.“
  * § 92 Abs 2 Satz 3: „Die Erklärung, als Privatbeteiligter am Verfahren mitzuwirken (§ 67), gilt als Ermächtigung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 91: 16 Treffer, § 92: 10 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen 6 Rechtssätze zu § 91, die nicht abgefragt sind.
Gelesen und nicht übernommen: § 91 RS0133968, RS0132639, RS0132755, RS0133399 und RS0132640 (‚behördeninterne Informationsquellen‘ und Befugnisfehlgebrauch bei ihrer Nutzung; sie zitieren den Satz in der früheren Zählung als Abs 2 letzter Satz, der Begriff der Erkundigung steht in § 151 Z 1, der nicht zu diesem Paket gehört),
RL0000193 (OLG Linz: telefonische Anforderung eines Aktes ist keine wirksame Verfolgungshandlung; Verjährung, nicht Gegenstand dieses Moduls), RI0100006 (OLG Innsbruck: ein nach der Aktenlage erforderliches Gutachten ist möglichst bereits im Ermittlungsverfahren einzuholen; keine Rechenregel),
RS0097238 (nur Titel ‚Begriff der Straftat als Gegenstand einer Anklage‘, ohne Aussage); § 92 RS0090571 (Begriff der Tat im StGB, anderer Gegenstand), RS0097238, RS0119964, RS0118052, RS0097471, RS0097473 und RS0096139 (frühere Gliederung: Voruntersuchung, Untersuchungsrichter und Ratskammer), RS0132443 (Entfall der Aussagebefreiung nach § 156 Abs 2 analog für Personen, die die Ermächtigung erteilt haben; Aussagebefreiung gehört nicht zu diesem Modul),
RL0000191 (OLG Linz: bei einem Dauerdelikt braucht ein weiterer ‚neuer‘ Strafantrag eine auf die ‚neue‘ Tat bezogene Ermächtigung; Einzelfall des § 195 StGB, das Modell fragt nur, ob sich die Ermächtigung auf eine bestimmte Person bezieht).

* **OGH RS0134021** (`ECLI:AT:OGH0002:2022:RS0134021`, Norm StPO § 91 Abs 3): »Im Stadium vor Beginn des Strafverfahrens können nur Erkundigungen (§ 91 Abs 2 letzter Satz StPO) minderer Intensität stattfinden, mit denen etwa bloße Grundlagen für eine erst in weiterer Folge stattfindende Auseinandersetzung mit dem Anzeigesachverhalt geschaffen werden sollen. Hat aber die Staatsanwaltschaft Personen direkt mit der vom Anzeiger geäußerten Verdachtslage konfrontiert und solcherart eine über die genannte Schwelle hinausgehende Aufklärungstätigkeit entfaltet, hat sie unwiderlegbar – ohne dass es daher auf die rechtliche Einschätzung der Staatsanwaltschaft oder (im Fortführungsverfahren) des Gerichts bezüglich der Intensität der Verdachtslage ankäme – ein Ermittlungsverfahren iSd § 1 Abs 2 StPO in Gang gesetzt.« Der Rechtssatz zitiert den Satz in der früheren Zählung als Abs 2 letzter Satz, heute Abs 3. Das Modell führt es als Ausnahme von der Ausnahme: Wer Personen mit der Verdachtslage konfrontiert, führt keine Erkundigung minderer Intensität mehr (`personenMitVerdachtslageKonfrontiert`, `istErmittlungImSinnVonAbs2`).
* **OGH RS0133888** (`ECLI:AT:OGH0002:2022:RS0133888`, Norm StPO § 91 Abs 2 Satz 1): »Die Information der Medien (vgl § 1 Abs 1 Z 1 MedienG) dient weder der „Aufklärung einer Straftat“ noch der „Verfolgung verdächtiger Personen“ noch stellt sie eine damit zusammenhängende „Entscheidung“ (iSd § 1 Abs 1 StPO) her; demnach ist sie nicht Gegenstand des Ermittlungsverfahrens und dessen Leitung.« Ein Anwendungsfall der Begriffsbestimmung: Die Tätigkeit dient nicht der Aufklärung des Verdachts (`istErmittlung` mit `dientDerAufklaerungDesVerdachts = .nein`).
* **OGH RS0126520** (`ECLI:AT:OGH0002:2011:RS0126520`, Norm StPO § 92 Abs 2 Satz 1): »Nach § 92 Abs 2 erster Satz StPO muss ein angeklagtes Ermächtigungsdelikt ohne Vorliegen der Ermächtigung bei Einbringen der Anklage zu einer Verfahrenseinstellung führen, wenn die Akten nur Indizien enthalten, die die Subsumtion des angeklagten historischen Sachverhalts als derart vorgegebenen Prozessgegenstand lediglich unter das in Frage kommende Ermächtigungsdelikt ermöglichen.« Die Folge der fehlenden Ermächtigung steht im Rechtssatz, nicht im Satz des Gesetzes; das Modell rechnet nur die Erfordernisse (`erfordernisseErfuellt`, fehlt eines, ist die Ermächtigung im Sinn des Satzes `ausgeschlossen`). Ob die Akten nur eine Subsumtion unter das Ermächtigungsdelikt zulassen, ist eine Frage der Akten und nicht modelliert; der zweite Satz des Rechtssatzes nimmt die rechtsirrige Subsumtion eines Offizialdelikts aus.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nicht einzurechnen‘ (§ 92 Abs 1 Satz 4):** Die tagungsfreie Zeit ist nicht in die Frist einzurechnen; das Modell liest das als Verlängerung der sechs Wochen um die Tage der tagungsfreien Zeit, die in die Frist fallen (`ermaechtigungsfristEnde` mit `tagungsfreieTage`). Wie viele Tage das sind, folgt aus dem Terminplan des Vertretungskörpers und ist eine Eingabe.
* **‚Sechs Wochen‘ (§ 92 Abs 1 Satz 4):** Das Modell rechnet sechs Wochen als 42 Tage mit Verschiebung auf den nächsten Werktag (`Fristberechnung84.fristende`).
* **Verspätet erteilte Ermächtigung (§ 92 Abs 1 Satz 3):** Die Ermächtigung gilt als verweigert, wenn sie nicht binnen vierzehn Tagen erteilt wird. Ob eine danach erteilte Ermächtigung die Verweigerung beseitigt, sagt der Text nicht; das Modell lässt es offen (`Ermaechtigungsstand.offen`).
* **Rücknahme nach dem Schluss des Beweisverfahrens (§ 92 Abs 2 Satz 2):** Der Satz sagt, bis wann zurückgenommen werden kann; für die Zeit danach enthält er kein „nur“, das Modell ordnet sie als `nichtGeregelt` ein (`ruecknahmeZulaessig`).
* **Der Verweis auf § 151 Z 1 (§ 91 Abs 3):** Was eine Erkundigung nach § 151 Z 1 ist, regelt diese Bestimmung; das Modell nimmt es als Eingabe (`erkundigungNachParagraph151Z1`).

## Befunde

* **Ermittlung (`ermittlung_begriff_beispiele`, `ermittlungsform_beispiele`):** Ermittlung ist die Tätigkeit der Kriminalpolizei, der Staatsanwaltschaft oder des Gerichts, die der Gewinnung, Sicherstellung, Auswertung oder Verarbeitung von Information zur Aufklärung des Verdachts dient; Erkundigungen zur Klärung des Anfangsverdachts sind keine, wenn sie nicht Personen mit der Verdachtslage konfrontieren (RS0134021); die Form ist Erkundigung oder Beweisaufnahme.
* **Ermächtigung (`ermaechtigungsfrist_beispiele`, `ermaechtigung_abs2_beispiele`):** Die berechtigte Person hat vierzehn Tage ab der Anfrage (bei öffentlicher Beleidigung eines verfassungsmäßigen Vertretungskörpers sechs Wochen ohne tagungsfreie Zeit); ohne Antwort gilt sie danach als verweigert, jede weitere Ermittlung ist unzulässig und das Verfahren einzustellen; sie muss sich auf eine bestimmte Person beziehen und spätestens bei Diversion oder Anklage vorliegen, kann bis zum Schluss des Beweisverfahrens erster Instanz zurückgenommen werden, und die Erklärung als Privatbeteiligter gilt als Ermächtigung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Die Erkundigung nach § 151 Z 1 und die Zahl der tagungsfreien Tage sind Eingaben.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

* @nicht-modelliert p91/abs1: Zweckbestimmung des Ermittlungsverfahrens (Klärung von Sachverhalt und Tatverdacht für die Entscheidung der Staatsanwaltschaft); der Text nennt weder Zahl noch Frist noch Voraussetzung noch Rechtsfolge.
* @nicht-modelliert p92/abs1/satz1: Pflicht der Staatsanwaltschaft, unverzüglich bei der gesetzlich berechtigten Person anzufragen; ohne Frist und ohne Rechtsfolge. Die Frist, die an die Anfrage anknüpft, ist modelliert (Satz 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92 StPO, OGH RS0134021, RS0133888, RS0126520 | `ermittlung_begriff_beispiele`, `ermittlungsform_beispiele`, `ermaechtigungsfrist_beispiele`, `ermaechtigung_abs2_beispiele`

namespace AustrianLawLean.StPO.ErmittlungsverfahrenErmaechtigung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 91: Was eine Ermittlung ist -/

/-- Wer tätig wird (Abs 2 Satz 1): die Kriminalpolizei, die Staatsanwaltschaft, das Gericht oder eine andere Stelle oder Person. -/
inductive Taetiger where
  | kriminalpolizei
  | staatsanwaltschaft
  | gericht
  | andere
  deriving DecidableEq, Repr

/-- Was die Tätigkeit mit der Information tut (Abs 2 Satz 1): sie gewinnt, sichert, wertet aus oder verarbeitet sie; oder etwas anderes. -/
inductive Informationstaetigkeit where
  | gewinnung
  | sicherstellung
  | auswertung
  | verarbeitung
  | andere
  deriving DecidableEq, Repr

/-- § 91 Abs 2 Satz 1: „Ermittlung ist jede Tätigkeit der Kriminalpolizei, der Staatsanwaltschaft oder des Gerichts, die der Gewinnung, Sicherstellung, Auswertung oder Verarbeitung einer Information zur Aufklärung des
    Verdachts einer Straftat dient.“ Eine Begriffsbestimmung: Tätigkeit einer anderen Stelle oder eine andere Art von Tätigkeit ist keine Ermittlung (`nein`, feststehend); sonst entscheidet die Wertung, ob die
    Tätigkeit der Aufklärung des Verdachts dient (Voreinstellung der Eingabe: `offen`). Ein Anwendungsfall: Die Information der Medien dient nach RS0133888 weder der Aufklärung einer Straftat noch der Verfolgung verdächtiger
    Personen und ist nicht Gegenstand des Ermittlungsverfahrens (`dientAufklaerung = .nein`).
    * @key p91/abs2/satz1 -/
def istErmittlung (t : Taetiger) (a : Informationstaetigkeit) (dientDerAufklaerungDesVerdachts : Wertung) : Wertung :=
  if t = .andere || a = .andere then .nein else dientDerAufklaerungDesVerdachts

/-- § 91 Abs 3: Erkundigungen (§ 151 Z 1) zur Klärung, ob auf Grund bestimmter Anhaltspunkte angenommen werden kann, dass ein Sachverhalt einem gesetzlichen Tatbild entspricht, sind keine Ermittlungen im Sinn
    des Abs 2. Ob die Erkundigung diesen Zweck hat, ist die Wertung `dientDerKlaerungDesAnfangsverdachts`. Nach RS0134021 (die den Satz in der früheren Zählung als Abs 2 letzter Satz zitiert) sind es nur Erkundigungen minderer Intensität: Hat die
    Staatsanwaltschaft Personen direkt mit der Verdachtslage konfrontiert, hat sie ein Ermittlungsverfahren in Gang gesetzt (`personenMitVerdachtslageKonfrontiert`). Feststehend schlägt offen (Kleene-`und`).
    * @key p91/abs3 -/
def istErmittlungImSinnVonAbs2 (t : Taetiger) (a : Informationstaetigkeit) (dientDerAufklaerungDesVerdachts : Wertung)
    (erkundigungNachParagraph151Z1 : Bool) (dientDerKlaerungDesAnfangsverdachts : Wertung) (personenMitVerdachtslageKonfrontiert : Bool) : Wertung :=
  let ausnahme := Wertung.und (Wertung.und (Wertung.ofBool erkundigungNachParagraph151Z1) dientDerKlaerungDesAnfangsverdachts) (Wertung.ofBool !personenMitVerdachtslageKonfrontiert)
  Wertung.und (istErmittlung t a dientDerAufklaerungDesVerdachts) (Wertung.nicht ausnahme)

/-- Beispiele zu Abs 2 Satz 1 und Abs 3: Die Vernehmung durch die Kriminalpolizei zur Aufklärung ist eine Ermittlung; die Tätigkeit einer anderen Stelle oder einer anderen Art nie; die Information der Medien (dient der
    Aufklärung nicht) nicht; eine Erkundigung zur Klärung des Anfangsverdachts ist keine Ermittlung, ausgenommen sie konfrontiert Personen mit der Verdachtslage (RS0134021); ist der Zweck der Erkundigung offen, ist es auch das Ergebnis,
    es sei denn, schon Abs 2 schließt aus. -/
theorem ermittlung_begriff_beispiele :
    istErmittlung .kriminalpolizei .gewinnung .ja = .ja ∧ istErmittlung .gericht .auswertung .ja = .ja ∧
    istErmittlung .andere .gewinnung .ja = .nein ∧ istErmittlung .staatsanwaltschaft .andere .ja = .nein ∧
    istErmittlung .staatsanwaltschaft .verarbeitung .nein = .nein ∧ istErmittlung .staatsanwaltschaft .sicherstellung .offen = .offen ∧
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja true .ja false = .nein ∧
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja true .ja true = .ja ∧
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja false .ja false = .ja ∧
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja true .nein false = .ja ∧
    istErmittlungImSinnVonAbs2 .kriminalpolizei .gewinnung .ja true .offen false = .offen ∧
    istErmittlungImSinnVonAbs2 .andere .gewinnung .ja true .offen false = .nein := by
  decide

/-- Die Form, in der eine Ermittlung durchzuführen ist (Abs 2 Satz 2): als Erkundigung, als Beweisaufnahme oder in einer anderen Form. -/
inductive Ermittlungsform where
  | erkundigung
  | beweisaufnahme
  | andere
  deriving DecidableEq, Repr

/-- § 91 Abs 2 Satz 2: Eine Ermittlung ist „nach der in diesem Gesetz vorgesehenen Form entweder als Erkundigung oder als Beweisaufnahme durchzuführen“: Die beiden Formen sind zulässig (`besteht`; welche, bestimmen die
    Normen zu den einzelnen Maßnahmen), jede andere Form ist `ausgeschlossen`.
    * @key p91/abs2/satz2 -/
def formZulaessig (f : Ermittlungsform) : Ausgang :=
  match f with
  | .erkundigung | .beweisaufnahme => .besteht
  | .andere => .ausgeschlossen

/-- Beispiele zu Abs 2 Satz 2. -/
theorem ermittlungsform_beispiele :
    formZulaessig .erkundigung = .besteht ∧ formZulaessig .beweisaufnahme = .besteht ∧ formZulaessig .andere = .ausgeschlossen := by
  decide

/-! ## § 92: Ermächtigung zur Strafverfolgung -/

/-- Wie die berechtigte Person auf die Anfrage antwortet (Abs 1): `erteilt tag`, ausdrücklich verweigert oder bisher nicht geantwortet. -/
inductive Ermaechtigungsantwort where
  | erteiltAm (tag : Tag)
  | verweigert
  | keine
  deriving DecidableEq, Repr

/-- Der Stand der Ermächtigung: erteilt, verweigert (auch als verweigert geltend), noch ausstehend, oder offen (verspätet erteilt). -/
inductive Ermaechtigungsstand where
  | erteilt
  | verweigert
  | ausstehend
  | offen
  deriving DecidableEq, Repr

/-- § 92 Abs 1 Satz 3 und 4: Die Frist zur Erteilung beträgt vierzehn Tage nach der Anfrage (Satz 3); im Falle der öffentlichen Beleidigung eines verfassungsmäßigen Vertretungskörpers sechs Wochen, wobei die
    tagungsfreie Zeit nicht einzurechnen ist (Satz 4). Das Ende rechnet `Fristberechnung84.fristende`: die Tage der Anfrage zählen nicht; bei sechs Wochen (42 Tage) kommen die Tage der tagungsfreien Zeit hinzu, die in
    die Frist fallen (`tagungsfreieTage`; Lesart: ‚nicht einzurechnen‘ verlängert die Frist um diese Tage). Samstag, Sonntag, Feiertag und Karfreitag rücken das Ende auf den nächsten Werktag.
    * @key p92/abs1/satz3
    * @key p92/abs1/satz4 -/
def ermaechtigungsfristEnde (k : Fristkalender) (verfassungsmaessigerVertretungskoerper : Bool) (tagungsfreieTage : Nat) (anfrage : Tag) : Tag :=
  if verfassungsmaessigerVertretungskoerper then fristende k anfrage (42 + tagungsfreieTage) else fristende k anfrage 14

/-- § 92 Abs 1 Satz 3: Die Ermächtigung gilt als verweigert, wenn die berechtigte Person sie nicht binnen der Frist nach Anfrage erteilt. Wer ausdrücklich verweigert, hat verweigert; wer innerhalb der Frist erteilt, hat erteilt;
    ohne Antwort ist es bis zum Fristende ausstehend, danach gilt sie als verweigert (`heute` ist der Tag der Prüfung). Eine nach dem Fristende erteilte Ermächtigung wird vom Text nicht behandelt: Sie gilt als verweigert (Satz 3), ob die
    Erteilung die Verweigerung beseitigt, sagt der Text nicht (`offen`).
    * @key p92/abs1/satz3 -/
def ermaechtigungsstand (ende : Tag) (heute : Tag) : Ermaechtigungsantwort → Ermaechtigungsstand
  | .erteiltAm tag => if tag ≤ ende then .erteilt else .offen
  | .verweigert => .verweigert
  | .keine => if heute ≤ ende then .ausstehend else .verweigert

/-- § 92 Abs 1 Satz 2: Wird die Ermächtigung verweigert, so ist jede weitere Ermittlung gegen die betreffende Person unzulässig und das Verfahren einzustellen (`besteht`). Ist sie erteilt oder noch ausstehend, sagt Satz 2 nichts
    (`nichtGeregelt`, kein Umkehrschluss); hängt der Stand offen, ist es offen.
    * @key p92/abs1/satz2 -/
def weitereErmittlungUnzulaessig (s : Ermaechtigungsstand) : Ausgang :=
  match s with
  | .verweigert => .besteht
  | .erteilt | .ausstehend => .nichtGeregelt
  | .offen => .offen

/-- Beispiele zu Abs 1 Satz 2 bis 4 (Kalender `argKalender`): Eine Anfrage am Donnerstag, dem 3. Dezember 2026, hat die Frist bis Donnerstag, den 17. Dezember 2026; nach dem Ende ohne Antwort gilt sie als verweigert und
    das Verfahren ist einzustellen; vorher ist sie ausstehend (nichts geregelt); am Fristende erteilt ist sie erteilt, einen Tag später erteilt ist offen. Beim verfassungsmäßigen Vertretungskörper: sechs Wochen ab Donnerstag, dem
    3. Dezember 2026, enden am Donnerstag, dem 14. Jänner 2027, mit 20 tagungsfreien Tagen am 3. Februar 2027 (Mittwoch). -/
theorem ermaechtigungsfrist_beispiele :
    ermaechtigungsfristEnde (argKalender .offen) false 0 (tagNr 2026 12 3) = tagNr 2026 12 17 ∧
    ermaechtigungsfristEnde (argKalender .offen) true 0 (tagNr 2026 12 3) = tagNr 2027 1 14 ∧
    ermaechtigungsfristEnde (argKalender .offen) true 20 (tagNr 2026 12 3) = tagNr 2027 2 3 ∧
    ermaechtigungsstand (tagNr 2026 12 17) (tagNr 2026 12 18) .keine = .verweigert ∧
    ermaechtigungsstand (tagNr 2026 12 17) (tagNr 2026 12 17) .keine = .ausstehend ∧
    ermaechtigungsstand (tagNr 2026 12 17) (tagNr 2026 12 10) .verweigert = .verweigert ∧
    ermaechtigungsstand (tagNr 2026 12 17) (tagNr 2026 12 18) (.erteiltAm (tagNr 2026 12 17)) = .erteilt ∧
    ermaechtigungsstand (tagNr 2026 12 17) (tagNr 2026 12 18) (.erteiltAm (tagNr 2026 12 18)) = .offen ∧
    weitereErmittlungUnzulaessig .verweigert = .besteht ∧ weitereErmittlungUnzulaessig .erteilt = .nichtGeregelt ∧
    weitereErmittlungUnzulaessig .ausstehend = .nichtGeregelt ∧ weitereErmittlungUnzulaessig .offen = .offen := by
  decide +kernel

/-- § 92 Abs 2 Satz 1: Die Ermächtigung muss sich auf eine bestimmte Person beziehen und spätestens bei Einleitung diversioneller Maßnahmen oder Einbringen der Anklage vorliegen. Beide Erfordernisse sind notwendig („muss“): Fehlt eines,
    ist die Ermächtigung im Sinn des Satzes `ausgeschlossen` (nach RS0126520 führt die fehlende Ermächtigung bei Einbringen der Anklage zur Verfahrenseinstellung); sind beide erfüllt, folgt daraus kein Weiteres
    (`nichtGeregelt`: notwendige, keine hinreichende Bedingung).
    * @key p92/abs2/satz1 -/
def erfordernisseErfuellt (beziehtSichAufBestimmtePerson liegtSpaetestensBeiDiversionOderAnklageVor : Bool) : Ausgang :=
  if beziehtSichAufBestimmtePerson && liegtSpaetestensBeiDiversionOderAnklageVor then .nichtGeregelt else .ausgeschlossen

/-- Wann die Ermächtigung zurückgenommen wird (Abs 2 Satz 2): bis zum Schluss des Beweisverfahrens erster Instanz oder danach. -/
inductive Ruecknahmezeitpunkt where
  | bisZumSchlussDesBeweisverfahrensErsterInstanz
  | danach
  deriving DecidableEq, Repr

/-- § 92 Abs 2 Satz 2: Die Ermächtigung kann bis zum Schluss des Beweisverfahrens erster Instanz zurückgenommen werden (`besteht`); für die Zeit danach sagt der Text nichts (`nichtGeregelt`, kein Umkehrschluss: es fehlt ein „nur“).
    * @key p92/abs2/satz2 -/
def ruecknahmeZulaessig (z : Ruecknahmezeitpunkt) : Ausgang :=
  match z with
  | .bisZumSchlussDesBeweisverfahrensErsterInstanz => .besteht
  | .danach => .nichtGeregelt

/-- § 92 Abs 2 Satz 3: Die Erklärung, als Privatbeteiligter am Verfahren mitzuwirken (§ 67), gilt als Ermächtigung (`besteht`); ohne diese Erklärung sagt Satz 3 nichts (`nichtGeregelt`, die Ermächtigung kann auch anders erteilt
    werden).
    * @key p92/abs2/satz3 -/
def erklaerungGiltAlsErmaechtigung (erklaertAlsPrivatbeteiligterMitzuwirken : Bool) : Ausgang :=
  if erklaertAlsPrivatbeteiligterMitzuwirken then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2: Beide Erfordernisse; die Rücknahme bis zum Schluss des Beweisverfahrens, danach nichts geregelt; die Erklärung als Privatbeteiligter gilt als Ermächtigung. -/
theorem ermaechtigung_abs2_beispiele :
    erfordernisseErfuellt true true = .nichtGeregelt ∧ erfordernisseErfuellt true false = .ausgeschlossen ∧ erfordernisseErfuellt false true = .ausgeschlossen ∧
    erfordernisseErfuellt false false = .ausgeschlossen ∧
    ruecknahmeZulaessig .bisZumSchlussDesBeweisverfahrensErsterInstanz = .besteht ∧ ruecknahmeZulaessig .danach = .nichtGeregelt ∧
    erklaerungGiltAlsErmaechtigung true = .besteht ∧ erklaerungGiltAlsErmaechtigung false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ErmittlungsverfahrenErmaechtigung
