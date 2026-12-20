import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Staatsanwaltschaft
import AustrianLawLean.StPO.ErmittlungsverfahrenErmaechtigung
import AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren

/-!
# Staatsanwaltschaft im Ermittlungsverfahren: Aufgaben, Anordnungen und Ermittlungen (§§ 101, 102, 103 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 101 (`NOR40050560`), § 102 (`NOR40267170`), § 103 (`NOR40050562`).
Die Frist des § 102 Abs 3 rechnet dieses Modul nach den freien Tagen von `StPO.Fristberechnung84` (§ 84); die Leitung nach § 20 steht in `StPO.Staatsanwaltschaft`, die Pflichten der Kriminalpolizei in `StPO.KriminalpolizeiErmittlungsverfahren` (§§ 98 bis 100a).

Das Modul rechnet, **was die Staatsanwaltschaft im Ermittlungsverfahren zu tun und zu beantragen hat** (§ 101: Leitung, Anträge, Durchführung nach Bewilligung, weitere Ermittlungen), **in welcher Form und mit welchem Inhalt sie Anordnungen und Genehmigungen übermittelt und bis wann nach einer Bewilligung im Journaldienst** (§ 102) und **wie Kriminalpolizei und Staatsanwaltschaft die Ermittlungen teilen** (§ 103).

* **§ 101 StPO:**
  * § 101 Abs 1 Satz 1: „Die Staatsanwaltschaft leitet das Ermittlungsverfahren und entscheidet über dessen Fortgang und Beendigung.“
  * § 101 Abs 1 Satz 2: „Gegen ihren erklärten Willen darf ein Ermittlungsverfahren weder eingeleitet noch fortgesetzt werden.“
  * § 101 Abs 2 Satz 1: „Die Staatsanwaltschaft stellt die erforderlichen Anträge bei Gericht, soweit ihre Anordnungen einer gerichtlichen Bewilligung bedürfen.“
  * § 101 Abs 2 Satz 2: „Abgesehen von den in den §§ 149 Abs. 3 und 165 Abs. 2 vorgesehenen Fällen hat die Staatsanwaltschaft gerichtliche Beweisaufnahmen zu beantragen, wenn an solchen wegen der Bedeutung der aufzuklärenden Straftat und der Person des Tatverdächtigen ein besonderes öffentliches Interesse besteht.“
  * § 101 Abs 3 Satz 1: „Die Staatsanwaltschaft hat ihre Anträge nach Abs. 2 zu begründen und sie dem Gericht samt den Akten zu übermitteln.“
  * § 101 Abs 3 Satz 2: „Bewilligt das Gericht eine Maßnahme, so entscheidet die Staatsanwaltschaft über die Durchführung.“
  * § 101 Abs 3 Satz 3: „Wenn die Voraussetzungen, unter denen der Antrag bewilligt wurde, weggefallen sind oder sich derart geändert haben, dass die Durchführung rechtswidrig, unverhältnismäßig oder nicht mehr zweckmäßig wäre, hat die Staatsanwaltschaft von ihr abzusehen und das Gericht hievon zu verständigen.“
  * § 101 Abs 4 Satz 1: „Die Staatsanwaltschaft prüft die Berichte der Kriminalpolizei und trifft die erforderlichen Anordnungen.“
  * § 101 Abs 4 Satz 2: „Soweit dies aus rechtlichen oder tatsächlichen Gründen erforderlich ist, kann sie jederzeit weitere Ermittlungen und die Ausübung von Zwang durch die Kriminalpolizei anordnen.“
* **§ 102 StPO:**
  * § 102 Abs 1 Satz 1: „Die Staatsanwaltschaft hat ihre Anordnungen und Genehmigungen an die Kriminalpolizei gemäß deren Zuständigkeit zu richten.“
  * § 102 Abs 1 Satz 2: „Die Anordnung von Zwangsmaßnahmen hat sie zu begründen und schriftlich auszufertigen.“
  * § 102 Abs 1 Satz 3: „In dringenden Fällen können aber auch solche Anordnungen und Genehmigungen vorläufig mündlich übermittelt werden.“
  * § 102 Abs 1 Satz 4: „Anstelle einer schriftlichen Ausfertigung ist auch die Bekanntmachung auf elektronischem Weg oder sonst unter Verwendung automationsunterstützter Datenverarbeitung zulässig.“
  * § 102 Abs 2 Satz 1: „Eine Ausfertigung hat jedenfalls zu enthalten:“
  * § 102 Abs 2 Z 1: „die Bezeichnung der Staatsanwaltschaft,“
  * § 102 Abs 2 Z 2: „die Bezeichnung des Verfahrens, den Namen des Beschuldigten, soweit er bekannt ist, die Tat, deren der Beschuldigte verdächtig ist und ihre gesetzliche Bezeichnung,“
  * § 102 Abs 2 Z 3: „die Tatsachen, aus denen sich ergibt, dass die Anordnung oder Genehmigung zur Aufklärung der Straftat erforderlich und verhältnismäßig ist und die jeweiligen gesetzlichen Voraussetzungen vorliegen,“
  * § 102 Abs 2 Z 4: „eine Information über die Rechte des von der Anordnung oder Genehmigung Betroffenen.“
  * § 102 Abs 3: „Im Fall einer im Rahmen der Rufbereitschaft bzw. des Journaldienstes (§§ 38, 39 GOG) erteilten gerichtlichen Bewilligung (§ 105 Abs. 1) hat die Anordnung der Staatsanwaltschaft an die Kriminalpolizei bis zum Ablauf des zweiten folgenden Werktages zu erfolgen, widrigenfalls die Bewilligung außer Kraft tritt.“
* **§ 103 StPO:**
  * § 103 Abs 1 Satz 1: „Soweit dieses Gesetz im Einzelnen nichts anderes bestimmt, obliegt es der Kriminalpolizei, die Anordnungen der Staatsanwaltschaft durchzuführen.“
  * § 103 Abs 1 Satz 2: „Die Staatsanwaltschaft kann sich an allen Ermittlungen der Kriminalpolizei beteiligen und dem Leiter der kriminalpolizeilichen Amtshandlung einzelne Aufträge erteilen, soweit dies aus rechtlichen oder tatsächlichen Gründen, insbesondere wegen der Bedeutung der Ermittlungen für die Entscheidung über die Fortsetzung des Verfahrens, zweckmäßig ist.“
  * § 103 Abs 2: „Die Staatsanwaltschaft kann auch selbst Ermittlungen (§ 91 Abs. 2) durchführen oder durch einen Sachverständigen durchführen lassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 101: 10 Treffer, § 102: 2, § 103: 0; alle gespeichert). Nicht abgefragt: VwGH und VfGH. 0 Treffer zu § 103 heißt nur: Unter „StPO §103“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft.
Gelesen und nicht übernommen: § 101 RS0129012 (Einspruch wegen Rechtsverletzung nur gegen rechtsfehlerhafte Befugnisausübung: Gegenstand des § 106, siehe `StPO.EinspruchRechtsverletzung`), RS0133888 (Information der Medien ist nicht Gegenstand des Ermittlungsverfahrens und dessen Leitung; als Anwendungsfall der Begriffsbestimmung in `StPO.ErmittlungsverfahrenErmaechtigung` übernommen),
RS0133323 (Aufklärungspflicht bei Anfangsverdacht, Erheblichkeit und Datenverarbeitung: Gegenstand der §§ 2, 4 und 74), RS0111316, RS0097512 und RS0097199 (Protokollierung gerichtlicher Untersuchungshandlungen nach der früheren Gliederung der §§ 101, 104 bis 107); § 102 RS0097518 (Vorerhebungsakt und Voruntersuchungsakt, frühere Gliederung), RS0097507 (Verteidiger als an der Sache Beteiligter, frühere Gliederung).

* **OGH RS0126851** (`ECLI:AT:OGH0002:2011:RS0126851`, Norm StPO § 101 Abs 1 Satz 1): »Die Staatsanwaltschaft leitet das Ermittlungsverfahren und ist demgemäß ab der Berichterstattung der Kriminalpolizei nach § 113 Abs 2 StPO in diesem Abschnitt des Strafprozesses ua für die Verwahrung sichergestellter Gegenstände verantwortlich. Durch die Einbringung der Anklage verliert sie diese verfahrensführende Rolle an das Gericht und wird zur bloßen Beteiligten.« Das Modell übernimmt es über die Brücke `Staatsanwaltschaft.befugnis20`: Nach der Anklage ist die Staatsanwaltschaft nicht mehr die verfahrensführende Stelle (`leitungUndEntscheidung`).
* **OGH RS0129394** (`ECLI:AT:OGH0002:2014:RS0129394`, Norm StPO § 101 Abs 3 Satz 1): »Das Erfordernis der Begründung eines Antrags der Staatsanwaltschaft ist allein am Zweck zu messen, dem Gericht eine Tatsachengrundlage für eine rechts‑ und sachrichtige Entscheidung zu vermitteln, wobei die staatsanwaltschaftliche Begründung nicht jenen Anforderungen entsprechen muss, die an einen gerichtlichen Beschluss oder ein Urteil gestellt werden.« »Eine ‑ nur auf mangelhafte Begründung gestützte, ohne Prüfung der inhaltlichen Berechtigung erfolgte ‑ Zurückweisung eines auf deren Bewilligung gerichteten Antrags verletzt daher das Gesetz.« Das Modell rechnet die Zurückweisung allein wegen der Begründung als Lesart (`zurueckweisungWegenBegruendung`); siehe Spannungen.
* **OLG Graz RG0000080** (`ECLI:AT:OLG0639:2012:RG0000080`, Norm StPO § 101 Abs 3 Satz 1): »Legt die Staatsanwaltschaft die gesetzlichen Voraussetzungen für ein Zwangsmittel (hier: Auskunft über Bankkonten und Bankgeschäfte) nicht dar, ist ihr Antrag auf gerichtliche Bewilligung desselben zurückzuweisen.« Das Modell rechnet es als Gegenlesart zu RS0129394 (`zurueckweisungWegenBegruendung`). Siehe Spannungen.
* **OLG Linz RL0000078** (`ECLI:AT:OLG0459:2008:RL0000078`, Norm StPO § 101 Abs 2 Satz 2): »Zwar sind gerichtliche Beweisaufnahmen bei "glamourösen" Fällen nicht auf "politische Strafsachen" eingeschränkt; im Fall eines gegen einen aktiven Rechtsanwalt wegen verschiedener (nicht außergewöhnlicher) Vermögensdelikte zu führenden Strafverfahrens liegt jedoch kein besonderes öffentliches Interesse iSd § 101 Abs 2 StPO vor.« Ein Anwendungsfall der Wertung ‚besonderes öffentliches Interesse‘ (`gerichtlicheBeweisaufnahmeBeantragen`).

## Spannungen

### Zurückweisung eines Antrags der Staatsanwaltschaft wegen mangelhafter Begründung: der Oberste Gerichtshof verlangt die inhaltliche Prüfung, ein Oberlandesgericht verlangt die Zurückweisung
**Art:** Gerichte

**Wortlaut:** § 101 Abs 3 Satz 1 „Die Staatsanwaltschaft hat ihre Anträge nach Abs. 2 zu begründen und sie dem Gericht samt den Akten zu übermitteln.“ (NOR40050560)

**Rechtsprechung:** OGH RS0129394 (`ECLI:AT:OGH0002:2014:RS0129394`), 2014: »Eine ‑ nur auf mangelhafte Begründung gestützte, ohne Prüfung der inhaltlichen Berechtigung erfolgte ‑ Zurückweisung eines auf deren Bewilligung gerichteten Antrags verletzt daher das Gesetz.« Dagegen OLG Graz RG0000080 (`ECLI:AT:OLG0639:2012:RG0000080`), 2012: »Legt die Staatsanwaltschaft die gesetzlichen Voraussetzungen für ein Zwangsmittel (hier: Auskunft über Bankkonten und Bankgeschäfte) nicht dar, ist ihr Antrag auf gerichtliche Bewilligung desselben zurückzuweisen.« Der Rechtssatz des Obersten Gerichtshofs ist der spätere; ob er den des Oberlandesgerichts ersetzt, sagt keiner der beiden, und der Wortlaut sagt nichts über die Folge einer mangelhaften Begründung.

**Modell:** Das Modell entscheidet die Spannung nicht. Dass der Rechtssatz des Obersten Gerichtshofs der spätere und höherrangige ist, genügt dafür nicht: Kein Rechtssatz sagt, dass RG0000080 überholt ist, und der Wortlaut sagt nichts zur Folge. Beide Sichten sind gerechnet (`zurueckweisungWegenBegruendung`, Parameter oghSichtGilt, Wertung): `ja` ergibt die Sicht des RS0129394 (Zurückweisung allein wegen der Begründung ohne inhaltliche Prüfung: `ausgeschlossen`), `nein` die Sicht des RG0000080 (Zurückweisung, wenn die Voraussetzungen nicht dargelegt sind: `besteht`), `offen` bleibt `offen`, soweit die Sichten verschieden ausgehen. `staatsanwaltschaft_abs2_bis_4_beispiele` zeigt die Fälle.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Werktag‘ (§ 102 Abs 3):** Das Gesetz sagt nicht, ob der Samstag ein Werktag ist; das Modell liest Werktag als einen Tag, der kein freier Tag nach § 84 Abs 1 Z 5 ist (kein Samstag, Sonntag, Feiertag oder Karfreitag; `naechsterWerktag`). Der Tag der Bewilligung zählt nicht mit.
* **‚Widrigenfalls‘ (§ 102 Abs 3):** Ob die Bewilligung nur dann außer Kraft tritt, wenn die Anordnung nicht rechtzeitig ergeht, sagt der Text nicht ausdrücklich; das Modell ordnet den rechtzeitigen Fall als ‚nicht geregelt‘ (Ausgang nichtGeregelt) ein (`bewilligungAusserKraft`), nicht als ausgeschlossen.
* **‚Soweit zweckmäßig‘ (§ 103 Abs 1 Satz 2):** Der Satz kann auf Beteiligung und Aufträge oder nur auf die Aufträge bezogen werden; der Text legt es nicht fest und kein Rechtssatz liegt vor. Das Modell führt den Bezug als Eingabe (`mitwirkungZulaessig`, Parameter zweckmaessigBegrenztAuchBeteiligung, Wertung): `nein` begrenzt nur die einzelnen Aufträge, `ja` auch die Beteiligung, `offen` rechnet beides und bleibt offen, soweit es verschieden ausgeht. Die Aufträge sind in beiden Lesarten an die Zweckmäßigkeit gebunden (‚soweit‘, notwendige Bedingung).
* **‚Erklärter Wille‘ (§ 101 Abs 1 Satz 2):** Wann und wie die Staatsanwaltschaft ihren Willen erklärt, sagt der Text nicht; das Modell nimmt die Erklärung als Tatsache (Parameter erklaerterWilleDagegen von `verfahrenGegenWillenDerStaatsanwaltschaft`).
* **‚Mündlich‘ ohne Zwangsmaßnahme (§ 102 Abs 1 Satz 3):** Die Form anderer Anordnungen und Genehmigungen als Zwangsmaßnahmen sagt § 102 Abs 1 nicht; das Modell lässt sie offen (Ausgang nichtGeregelt).

## Befunde

* **Aufgaben (`ermittlungsleitung_beispiele`, `staatsanwaltschaft_abs2_bis_4_beispiele`, `anordnung_der_staatsanwaltschaft_zu_befolgen`):** Die Staatsanwaltschaft leitet und entscheidet im Ermittlungsverfahren, beantragt, wo Bewilligung nötig ist oder besonderes öffentliches Interesse besteht, entscheidet nach der Bewilligung über die Durchführung und sieht ab, wenn deren Voraussetzungen wegfallen.
* **Anordnungen (`staatsanwaltliche_anordnung_beispiele`):** Schriftlich oder elektronisch, mündlich nur vorläufig und in dringenden Fällen; die Ausfertigung zählt auf, was fehlt; die Anordnung im Journaldienst bewilligter Maßnahmen ist bis zum Ablauf des zweiten folgenden Werktags zu erteilen.
* **Ermittlungen (`ermittlungen_staatsanwaltschaft_beispiele`, `eigene_ermittlung_ist_ermittlung`):** Die Kriminalpolizei führt durch, die Staatsanwaltschaft beteiligt sich, ermittelt selbst oder durch Sachverständige.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

* @nicht-modelliert p101/abs4/satz1: Pflicht der Staatsanwaltschaft, die Berichte der Kriminalpolizei zu prüfen und die erforderlichen Anordnungen zu treffen; der Text nennt weder Frist noch Voraussetzung noch Rechtsfolge. Die Befugnis zu weiteren Ermittlungen (Satz 2) ist modelliert.
* @nicht-modelliert p102/abs1/satz1: Pflicht, Anordnungen und Genehmigungen „gemäß deren Zuständigkeit“ an die Kriminalpolizei zu richten; die Zuständigkeit der Kriminalpolizei steht in § 18 (`StPO.Kriminalpolizei`), der Satz nennt weder Frist noch Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 101, 102, 103 StPO, OGH RS0126851, RS0129394, OLG RG0000080, RL0000078 | `ermittlungsleitung_beispiele`, `staatsanwaltschaft_abs2_bis_4_beispiele`, `anordnung_der_staatsanwaltschaft_zu_befolgen`, `staatsanwaltliche_anordnung_beispiele`, `ermittlungen_staatsanwaltschaft_beispiele`, `eigene_ermittlung_ist_ermittlung`, `keine_neun_freien_tage_in_folge_2026_2027`

namespace AustrianLawLean.StPO.StaatsanwaltschaftErmittlungsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (freierTag)
open AustrianLawLean.StPO.Staatsanwaltschaft (befugnis20 istStaatsanwaltschaft)
open AustrianLawLean.StPO.ErmittlungsverfahrenErmaechtigung (istErmittlung Taetiger Informationstaetigkeit)
open AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren (anordnungZuBefolgen Anordnungsgeber)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 101: Aufgaben der Staatsanwaltschaft -/

/-- § 101 Abs 1 Satz 1: Die Staatsanwaltschaft leitet das Ermittlungsverfahren und entscheidet über dessen Fortgang und Beendigung. Die Leitung und die Entscheidung über die Beendigung (Einstellen) rechnet die Brücke `Staatsanwaltschaft.befugnis20` (§ 20 Abs 1);
    `zustaendigkeitWksta` ist das Ergebnis der Zuständigkeit der WKStA nach § 20a. Ist die Leitung `besteht`, entscheidet die Beendigung das Ergebnis; sonst bleibt das Ergebnis der Leitung (nach der Anklage verliert die Staatsanwaltschaft die verfahrensführende Rolle an das Gericht, RS0126851: `ausgeschlossen`).
    * @key p101/abs1/satz1 -/
def leitungUndEntscheidung (s : Stelle) (ab : Verfahrensabschnitt) (zustaendigkeitWksta : Ausgang) : Ausgang :=
  match befugnis20 s ab .ermittlungsverfahrenLeiten zustaendigkeitWksta with
  | .besteht => befugnis20 s ab .einstellen zustaendigkeitWksta
  | a => a

/-- § 101 Abs 1 Satz 2: Gegen den erklärten Willen der Staatsanwaltschaft darf ein Ermittlungsverfahren weder eingeleitet noch fortgesetzt werden: Hat die Staatsanwaltschaft erklärt, es nicht zu wollen, ist beides `ausgeschlossen`;
    ohne eine solche Erklärung sagt der Satz nichts (`nichtGeregelt`).
    * @key p101/abs1/satz2 -/
def verfahrenGegenWillenDerStaatsanwaltschaft (erklaerterWilleDagegen : Bool) : Ausgang :=
  if erklaerterWilleDagegen then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu Abs 1: Die Staatsanwaltschaft leitet im Ermittlungsverfahren und entscheidet über die Einstellung, nicht mehr nach der Anklage (RS0126851); die Kriminalpolizei und das Gericht leiten nicht (nichts geregelt); die WKStA nur soweit zuständig;
    gegen den erklärten Willen der Staatsanwaltschaft ist das Verfahren ausgeschlossen. -/
theorem ermittlungsleitung_beispiele :
    leitungUndEntscheidung .staatsanwaltschaft .ermittlungsverfahren .nichtGeregelt = .besteht ∧ leitungUndEntscheidung .staatsanwaltschaft .hauptverfahren .nichtGeregelt = .ausgeschlossen ∧
    leitungUndEntscheidung .kriminalpolizei .ermittlungsverfahren .nichtGeregelt = .nichtGeregelt ∧ leitungUndEntscheidung .gericht .ermittlungsverfahren .besteht = .nichtGeregelt ∧
    leitungUndEntscheidung .wksta .ermittlungsverfahren .besteht = .besteht ∧ leitungUndEntscheidung .wksta .ermittlungsverfahren .nichtGeregelt = .nichtGeregelt ∧
    leitungUndEntscheidung .wksta .ermittlungsverfahren .offen = .offen ∧
    verfahrenGegenWillenDerStaatsanwaltschaft true = .ausgeschlossen ∧ verfahrenGegenWillenDerStaatsanwaltschaft false = .nichtGeregelt := by
  decide

/-- § 101 Abs 2 Satz 1: Die Staatsanwaltschaft stellt die erforderlichen Anträge bei Gericht, „soweit ihre Anordnungen einer gerichtlichen Bewilligung bedürfen“: Bedarf die Anordnung einer Bewilligung, besteht die Pflicht (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p101/abs2/satz1 -/
def bewilligungsantragStellen (anordnungBedarfBewilligung : Bool) : Ausgang :=
  if anordnungBedarfBewilligung then .besteht else .nichtGeregelt

/-- § 101 Abs 2 Satz 2: Abgesehen von den in den §§ 149 Abs 3 und 165 Abs 2 vorgesehenen Fällen hat die Staatsanwaltschaft gerichtliche Beweisaufnahmen zu beantragen, wenn an solchen wegen der Bedeutung der aufzuklärenden Straftat und der Person des Tatverdächtigen ein besonderes öffentliches Interesse besteht
    (Wertung; sie hängt von beidem ab). Besteht es (`ja`), besteht die Pflicht (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`); in den Fällen der §§ 149 Abs 3 und 165 Abs 2 gilt der Satz nicht (`nichtGeregelt`).
    Die Rechtsprechung zeigt die Reichweite: Gerichtliche Beweisaufnahmen sind bei „glamourösen“ Fällen nicht auf politische Strafsachen eingeschränkt, bei nicht außergewöhnlichen Vermögensdelikten gegen einen aktiven Rechtsanwalt besteht aber kein besonderes öffentliches Interesse (RL0000078, OLG Linz; Anwendungsfall der Wertung).
    * @key p101/abs2/satz2 -/
def gerichtlicheBeweisaufnahmeBeantragen (fallNachParagraph149Abs3Oder165Abs2 : Bool) (besonderesOeffentlichesInteresse : Wertung) : Ausgang :=
  if fallNachParagraph149Abs3Oder165Abs2 then .nichtGeregelt else vonWertungHinreichend besonderesOeffentlichesInteresse

/-- Was einem Antrag der Staatsanwaltschaft nach Abs 3 Satz 1 fehlt. -/
inductive Antragsmangel where
  | nichtBegruendet
  | aktenNichtUebermittelt
  deriving DecidableEq, Repr

/-- § 101 Abs 3 Satz 1: Die Staatsanwaltschaft hat ihre Anträge nach Abs 2 zu begründen und sie dem Gericht samt den Akten zu übermitteln. Die Funktion zählt auf, was fehlt.
    * @key p101/abs3/satz1 -/
def antragsMaengel (begruendet aktenUebermittelt : Bool) : List Antragsmangel :=
  (if begruendet then [] else [.nichtBegruendet]) ++ (if aktenUebermittelt then [] else [.aktenNichtUebermittelt])

/-- Wählt je nach Lesart (`ja`: erste, `nein`: zweite Sicht) das Ergebnis; ist die Lesart offen, bleibt es offen, soweit die beiden Sichten verschieden ausgehen (stimmen sie überein, steht das Ergebnis fest). -/
def nachLesart (a b : Ausgang) : Wertung → Ausgang
  | .ja => a
  | .nein => b
  | .offen => if a = b then a else .offen

/-- Die Zurückweisung eines Antrags der Staatsanwaltschaft allein wegen Mängeln der Begründung (zu Abs 3 Satz 1), mit zwei Sichten, die sich widersprechen (siehe Spannungen). Der Antrag wird zurückgewiesen, ohne dass inhaltlich geprüft wurde, wenn die Begründung die gesetzlichen Voraussetzungen nicht darlegt (`voraussetzungenNichtDargelegt`):
    * **Sicht des OGH (RS0129394):** Das Erfordernis der Begründung ist allein am Zweck zu messen, dem Gericht eine Tatsachengrundlage zu vermitteln; eine nur auf mangelhafte Begründung gestützte Zurückweisung ohne inhaltliche Prüfung verletzt das Gesetz (`ausgeschlossen`); wurde inhaltlich geprüft, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * **Sicht des OLG Graz (RG0000080):** Legt die Staatsanwaltschaft die gesetzlichen Voraussetzungen nicht dar, ist der Antrag zurückzuweisen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    Welche gilt, ist die Eingabe `oghSichtGilt` (Wertung, `offen`: beide Sichten rechnen, bleibt offen, soweit sie verschieden ausgehen).
    * Rechtsprechung zu § 101 Abs 3 Satz 1. -/
def zurueckweisungWegenBegruendung (inhaltlichGeprueft voraussetzungenNichtDargelegt : Bool) (oghSichtGilt : Wertung) : Ausgang :=
  nachLesart (if inhaltlichGeprueft then .nichtGeregelt else .ausgeschlossen) (if voraussetzungenNichtDargelegt then .besteht else .nichtGeregelt) oghSichtGilt

/-- § 101 Abs 3 Satz 2: Bewilligt das Gericht eine Maßnahme, entscheidet die Staatsanwaltschaft über die Durchführung (`besteht`); ohne Bewilligung oder für eine andere Stelle sagt der Satz nichts (`nichtGeregelt`).
    * @key p101/abs3/satz2 -/
def durchfuehrungEntscheidet (s : Stelle) (gerichtHatBewilligt : Bool) : Ausgang :=
  if gerichtHatBewilligt && istStaatsanwaltschaft s then .besteht else .nichtGeregelt

/-- § 101 Abs 3 Satz 3: Wenn die Voraussetzungen, unter denen der Antrag bewilligt wurde, weggefallen sind oder sich derart geändert haben, dass die Durchführung rechtswidrig, unverhältnismäßig oder nicht mehr zweckmäßig wäre, hat die Staatsanwaltschaft von ihr abzusehen und das Gericht hievon zu verständigen (`besteht`).
    Trifft keiner der Gründe zu, sagt der Satz nichts (`nichtGeregelt`); ein feststehendes `ja` schlägt `offen`.
    * @key p101/abs3/satz3 -/
def durchfuehrungAbzusehen (voraussetzungenWeggefallen rechtswidrig unverhaeltnismaessig nichtMehrZweckmaessig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder voraussetzungenWeggefallen (Wertung.oder rechtswidrig (Wertung.oder unverhaeltnismaessig nichtMehrZweckmaessig)))

/-- § 101 Abs 4 Satz 2: Die Staatsanwaltschaft kann „soweit dies aus rechtlichen oder tatsächlichen Gründen erforderlich ist“ jederzeit weitere Ermittlungen und die Ausübung von Zwang durch die Kriminalpolizei anordnen: Ist es erforderlich, besteht die Befugnis (`besteht`);
    ist es nicht erforderlich, reicht sie nicht weiter (`ausgeschlossen`, „soweit“); ein feststehendes `nein` schlägt `offen`. Die Anordnung an die Kriminalpolizei ist von dieser zu befolgen (Brücke `anordnung_der_staatsanwaltschaft_zu_befolgen`).
    * @key p101/abs4/satz2 -/
def weitereErmittlungenAnordnen (erforderlichAusRechtlichenOderTatsaechlichenGruenden : Wertung) : Ausgang :=
  vonWertungAusloesend erforderlichAusRechtlichenOderTatsaechlichenGruenden

/-- Brücke zu § 99 Abs 1: Die Anordnungen der Staatsanwaltschaft nach Abs 4 hat die Kriminalpolizei zu befolgen (`KriminalpolizeiErmittlungsverfahren.anordnungZuBefolgen`). -/
theorem anordnung_der_staatsanwaltschaft_zu_befolgen :
    anordnungZuBefolgen .staatsanwaltschaft = .besteht ∧ weitereErmittlungenAnordnen .ja = .besteht := by
  decide

/-- Beispiele zu Abs 2 bis 4: Anträge nur, soweit die Anordnung einer Bewilligung bedarf; gerichtliche Beweisaufnahmen bei besonderem öffentlichen Interesse, nicht in den Fällen der §§ 149 Abs 3 und 165 Abs 2; Mängel des Antrags einzeln; die Zurückweisung allein wegen der Begründung ohne Inhaltsprüfung: nach dem OGH (RS0129394) ausgeschlossen, nach dem OLG Graz (RG0000080) bei nicht dargelegten Voraussetzungen zurückzuweisen, offen, welche Sicht gilt;
    nach der Bewilligung entscheidet die Staatsanwaltschaft über die Durchführung und sieht ab, wenn die Voraussetzungen wegfallen oder sich ändern; weitere Ermittlungen, soweit erforderlich. -/
theorem staatsanwaltschaft_abs2_bis_4_beispiele :
    bewilligungsantragStellen true = .besteht ∧ bewilligungsantragStellen false = .nichtGeregelt ∧
    gerichtlicheBeweisaufnahmeBeantragen false .ja = .besteht ∧ gerichtlicheBeweisaufnahmeBeantragen false .nein = .nichtGeregelt ∧
    gerichtlicheBeweisaufnahmeBeantragen true .ja = .nichtGeregelt ∧ gerichtlicheBeweisaufnahmeBeantragen false .offen = .offen ∧
    antragsMaengel true true = [] ∧ antragsMaengel false true = [.nichtBegruendet] ∧ antragsMaengel true false = [.aktenNichtUebermittelt] ∧
    antragsMaengel false false = [.nichtBegruendet, .aktenNichtUebermittelt] ∧
    zurueckweisungWegenBegruendung false true .ja = .ausgeschlossen ∧ zurueckweisungWegenBegruendung true true .ja = .nichtGeregelt ∧
    zurueckweisungWegenBegruendung false true .nein = .besteht ∧ zurueckweisungWegenBegruendung true false .nein = .nichtGeregelt ∧
    zurueckweisungWegenBegruendung false true .offen = .offen ∧ zurueckweisungWegenBegruendung true true .offen = .offen ∧
    zurueckweisungWegenBegruendung true false .offen = .nichtGeregelt ∧ zurueckweisungWegenBegruendung false false .offen = .offen ∧
    durchfuehrungEntscheidet .staatsanwaltschaft true = .besteht ∧ durchfuehrungEntscheidet .staatsanwaltschaft false = .nichtGeregelt ∧ durchfuehrungEntscheidet .gericht true = .nichtGeregelt ∧
    durchfuehrungAbzusehen .ja .nein .nein .nein = .besteht ∧ durchfuehrungAbzusehen .nein .nein .ja .nein = .besteht ∧ durchfuehrungAbzusehen .nein .nein .nein .nein = .nichtGeregelt ∧
    durchfuehrungAbzusehen .offen .nein .nein .ja = .besteht ∧ durchfuehrungAbzusehen .offen .nein .nein .nein = .offen ∧
    weitereErmittlungenAnordnen .ja = .besteht ∧ weitereErmittlungenAnordnen .nein = .ausgeschlossen ∧ weitereErmittlungenAnordnen .offen = .offen := by
  decide

/-! ## § 102: Anordnungen und Genehmigungen -/

/-- Die Form, in der die Staatsanwaltschaft eine Anordnung oder Genehmigung der Kriminalpolizei übermittelt (§ 102 Abs 1): schriftlich, auf elektronischem Weg oder mündlich. -/
inductive Anordnungsform where
  | schriftlich
  | elektronisch
  | muendlich
  deriving DecidableEq, Repr

/-- § 102 Abs 1 Satz 2 bis 4: Die Anordnung von Zwangsmaßnahmen hat die Staatsanwaltschaft zu begründen und schriftlich auszufertigen (Satz 2); in dringenden Fällen können aber auch solche Anordnungen und Genehmigungen „vorläufig mündlich“ übermittelt werden (Satz 3);
    anstelle einer schriftlichen Ausfertigung ist auch die Bekanntmachung auf elektronischem Weg oder sonst unter Verwendung automationsunterstützter Datenverarbeitung zulässig (Satz 4). Schriftlich und elektronisch sind zulässig (`besteht`); mündlich nur bei einer Zwangsmaßnahme, vorläufig und in einem dringenden Fall (`besteht`):
    ist eine der Voraussetzungen nicht erfüllt, ist die mündliche Form bei einer Zwangsmaßnahme `ausgeschlossen`; bei anderen Anordnungen und Genehmigungen sagt § 102 Abs 1 über die Form nichts (`nichtGeregelt`). Dringlichkeit ist eine Wertung (Eingabe).
    * @key p102/abs1/satz2
    * @key p102/abs1/satz3
    * @key p102/abs1/satz4 -/
def formZulaessig (f : Anordnungsform) (zwangsmassnahme vorlaeufig : Bool) (dringend : Wertung) : Ausgang :=
  match f with
  | .schriftlich | .elektronisch => .besteht
  | .muendlich => if !zwangsmassnahme then .nichtGeregelt else if !vorlaeufig then .ausgeschlossen else vonWertungAusloesend dringend

/-- Was einer Ausfertigung nach § 102 Abs 2 fehlt. -/
inductive Ausfertigungsmangel where
  | begruendungFehlt
  | bezeichnungDerStaatsanwaltschaftFehlt
  | verfahrenOderTatFehlt
  | beschuldigtenNameFehlt
  | tatsachenFuerErforderlichkeitFehlen
  | rechteinformationFehlt
  deriving DecidableEq, Repr

/-- Eine Ausfertigung einer Anordnung oder Genehmigung, wie sie erstellt wurde (alles Tatsachen). `beschuldigterBekannt` sagt, ob der Beschuldigte bekannt ist (Z 2 verlangt den Namen nur „soweit er bekannt ist“); `zwangsmassnahme` sagt, ob eine Zwangsmaßnahme angeordnet wird (nur dann ist die Begründung Pflicht). -/
structure Ausfertigungsinhalt where
  zwangsmassnahme : Bool
  begruendet : Bool
  nenntStaatsanwaltschaft : Bool
  nenntVerfahrenTatUndGesetzlicheBezeichnung : Bool
  beschuldigterBekannt : Bool
  nenntNamenDesBeschuldigten : Bool
  nenntTatsachenFuerErforderlichkeitVerhaeltnismaessigkeitUndVoraussetzungen : Bool
  informiertUeberRechteDesBetroffenen : Bool
  deriving DecidableEq, Repr

/-- § 102 Abs 1 Satz 2 und Abs 2: Eine Ausfertigung hat „jedenfalls“ zu enthalten: die Bezeichnung der Staatsanwaltschaft (Z 1); die Bezeichnung des Verfahrens, den Namen des Beschuldigten, soweit er bekannt ist, die Tat und ihre gesetzliche Bezeichnung (Z 2);
    die Tatsachen, aus denen sich ergibt, dass die Anordnung oder Genehmigung zur Aufklärung der Straftat erforderlich und verhältnismäßig ist und die gesetzlichen Voraussetzungen vorliegen (Z 3); eine Information über die Rechte des Betroffenen (Z 4). Bei Zwangsmaßnahmen ist sie zu begründen (Abs 1 Satz 2).
    Die Funktion zählt auf, was fehlt.
    * @key p102/abs1/satz2
    * @key p102/abs2/satz1
    * @key p102/abs2/z1
    * @key p102/abs2/z2
    * @key p102/abs2/z3
    * @key p102/abs2/z4 -/
def ausfertigungsMaengel (a : Ausfertigungsinhalt) : List Ausfertigungsmangel :=
  (if a.zwangsmassnahme && !a.begruendet then [.begruendungFehlt] else []) ++
  (if a.nenntStaatsanwaltschaft then [] else [.bezeichnungDerStaatsanwaltschaftFehlt]) ++
  (if a.nenntVerfahrenTatUndGesetzlicheBezeichnung then [] else [.verfahrenOderTatFehlt]) ++
  (if a.beschuldigterBekannt && !a.nenntNamenDesBeschuldigten then [.beschuldigtenNameFehlt] else []) ++
  (if a.nenntTatsachenFuerErforderlichkeitVerhaeltnismaessigkeitUndVoraussetzungen then [] else [.tatsachenFuerErforderlichkeitFehlen]) ++
  (if a.informiertUeberRechteDesBetroffenen then [] else [.rechteinformationFehlt])

/-- Der Werktag nach `t` (§ 102 Abs 3): der erste Tag nach `t`, der kein freier Tag ist (Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag, `Fristberechnung84.freierTag`). Lesart: Werktag heißt hier ein Tag, an dem nach § 84 Abs 1 Z 5 eine Frist enden kann. -/
def naechsterWerktag (k : Fristkalender) : Nat → Tag → Tag
  | 0, t => t + 1
  | n + 1, t => if freierTag k (t + 1) then naechsterWerktag k n (t + 1) else t + 1

/-- Beispielsatz für die Jahre 2026 und 2027 (730 Tage ab dem 1. Januar 2026), kein Allsatz: Es gibt dort keine neun freien Tage in Folge (Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag nach `Fristberechnung84.freierTag`), die Rekursionstiefe von `naechsterWerktag` (zehn Tage) wird dort nicht erreicht. Für spätere Jahre beweist der Satz nichts; die Mutanten, die die Tiefe oder den Grundfall ändern, sind in diesem Zeitraum gleichwertig. Ein Lauf über 36 525 Tage ab 1. Januar 2000 (Prüfung im Review, nicht im Beweis) fand höchstens vier freie Tage in Folge. -/
theorem keine_neun_freien_tage_in_folge_2026_2027 :
    ((List.range 730).all fun i => !((List.range 9).all fun j => freierTag (argKalender .offen) (tagNr 2026 1 1 + i + j))) = true := by
  decide +kernel

/-- Das Ende der Frist des § 102 Abs 3: der Ablauf des zweiten auf die gerichtliche Bewilligung folgenden Werktages. -/
def anordnungsfristEnde (k : Fristkalender) (bewilligung : Tag) : Tag := naechsterWerktag k 10 (naechsterWerktag k 10 bewilligung)

/-- § 102 Abs 3: Im Fall einer im Rahmen der Rufbereitschaft oder des Journaldienstes (§§ 38, 39 GOG) erteilten gerichtlichen Bewilligung (§ 105 Abs 1) hat die Anordnung der Staatsanwaltschaft an die Kriminalpolizei bis zum Ablauf des zweiten folgenden Werktages zu erfolgen, „widrigenfalls die Bewilligung außer Kraft tritt“.
    Ist die Anordnung bis zum Fristende nicht ergangen und das Fristende vorbei (`heute` nach dem Fristende), tritt die Bewilligung außer Kraft (`besteht`); ist sie rechtzeitig ergangen, tritt sie aus diesem Grund nicht außer Kraft (`nichtGeregelt`, es fehlt ein ‚nur‘);
    ist die Frist noch nicht abgelaufen und die Anordnung nicht ergangen, ist nichts geregelt. Ohne Bewilligung im Journaldienst gilt der Absatz nicht.
    * @key p102/abs3 -/
def bewilligungAusserKraft (k : Fristkalender) (imJournaldienstBewilligt : Bool) (bewilligung : Tag) (anordnung : Option Tag) (heute : Tag) : Ausgang :=
  if !imJournaldienstBewilligt then .nichtGeregelt
  else match anordnung with
    | some a => if a ≤ anordnungsfristEnde k bewilligung then .nichtGeregelt else .besteht
    | none => if anordnungsfristEnde k bewilligung < heute then .besteht else .nichtGeregelt

/-- Beispiele zu § 102: Schriftlich und elektronisch sind immer zulässig; mündlich nur bei Zwangsmaßnahmen vorläufig und in dringenden Fällen; die Ausfertigung zählt jeden fehlenden Bestandteil auf (der Name des Beschuldigten nur, wenn er bekannt ist; die Begründung nur bei Zwangsmaßnahmen);
    eine Bewilligung am Freitag, dem 4. Dezember 2026 (Journaldienst), verlangt die Anordnung bis zum Ablauf des zweiten folgenden Werktages: Montag, 7. Dezember, ist der erste, Dienstag, 8. Dezember (Feiertag), zählt nicht, Mittwoch, 9. Dezember, ist der zweite; bei einer Bewilligung am Dienstag, dem 1. Dezember, ist es Donnerstag, der 3. Dezember. -/
theorem staatsanwaltliche_anordnung_beispiele :
    formZulaessig .schriftlich true false .nein = .besteht ∧ formZulaessig .elektronisch false false .nein = .besteht ∧
    formZulaessig .muendlich true true .ja = .besteht ∧ formZulaessig .muendlich true true .nein = .ausgeschlossen ∧ formZulaessig .muendlich true false .ja = .ausgeschlossen ∧
    formZulaessig .muendlich false true .ja = .nichtGeregelt ∧ formZulaessig .muendlich true true .offen = .offen ∧
    ausfertigungsMaengel ⟨true, true, true, true, true, true, true, true⟩ = [] ∧ ausfertigungsMaengel ⟨true, false, true, true, true, true, true, true⟩ = [.begruendungFehlt] ∧
    ausfertigungsMaengel ⟨false, false, true, true, true, true, true, true⟩ = [] ∧ ausfertigungsMaengel ⟨false, false, true, true, false, false, true, true⟩ = [] ∧
    ausfertigungsMaengel ⟨false, false, true, true, true, false, true, true⟩ = [.beschuldigtenNameFehlt] ∧
    ausfertigungsMaengel ⟨false, false, false, false, false, false, false, false⟩ =
      [.bezeichnungDerStaatsanwaltschaftFehlt, .verfahrenOderTatFehlt, .tatsachenFuerErforderlichkeitFehlen, .rechteinformationFehlt] ∧
    anordnungsfristEnde (argKalender .offen) (tagNr 2026 12 4) = tagNr 2026 12 9 ∧ anordnungsfristEnde (argKalender .offen) (tagNr 2026 12 1) = tagNr 2026 12 3 ∧
    bewilligungAusserKraft (argKalender .offen) true (tagNr 2026 12 4) none (tagNr 2026 12 10) = .besteht ∧
    bewilligungAusserKraft (argKalender .offen) true (tagNr 2026 12 4) none (tagNr 2026 12 9) = .nichtGeregelt ∧
    bewilligungAusserKraft (argKalender .offen) true (tagNr 2026 12 4) (some (tagNr 2026 12 9)) (tagNr 2026 12 20) = .nichtGeregelt ∧
    bewilligungAusserKraft (argKalender .offen) true (tagNr 2026 12 4) (some (tagNr 2026 12 10)) (tagNr 2026 12 20) = .besteht ∧
    bewilligungAusserKraft (argKalender .offen) false (tagNr 2026 12 4) none (tagNr 2026 12 20) = .nichtGeregelt := by
  decide +kernel

/-! ## § 103: Ermittlungen -/

/-- Die Befugnisse der Staatsanwaltschaft bei den Ermittlungen (§ 103): Beteiligung an den Ermittlungen der Kriminalpolizei und einzelne Aufträge (Abs 1 Satz 2), eigene Ermittlungen und Ermittlungen durch einen Sachverständigen (Abs 2). -/
inductive Ermittlungsmitwirkung where
  | beteiligungAnErmittlungenDerKriminalpolizei
  | einzelneAuftraegeAnDenLeiter
  | eigeneErmittlung
  | ermittlungDurchSachverstaendigen
  deriving DecidableEq, Repr

/-- § 103 Abs 1 Satz 1: Soweit dieses Gesetz im Einzelnen nichts anderes bestimmt, obliegt es der Kriminalpolizei, die Anordnungen der Staatsanwaltschaft durchzuführen. Für die Kriminalpolizei besteht die Pflicht, wenn das Gesetz nichts anderes bestimmt (`besteht`); bestimmt es anderes, entscheidet diese Bestimmung (`nichtGeregelt`, nicht `ausgeschlossen`: wie beim Vorbehalt in § 87 Abs 1, `Beschluesse.mitVorbehalt`);
    ein feststehendes ‚anderes bestimmt‘ schlägt `offen`; für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p103/abs1/satz1 -/
def durchfuehrungObliegt (s : Stelle) (gesetzBestimmtAnderes : Wertung) : Ausgang :=
  if s = .kriminalpolizei then vonWertungHinreichend (Wertung.nicht gesetzBestimmtAnderes) else .nichtGeregelt

/-- § 103 Abs 1 Satz 2 und Abs 2: Die Staatsanwaltschaft kann sich an allen Ermittlungen der Kriminalpolizei beteiligen und dem Leiter der kriminalpolizeilichen Amtshandlung einzelne Aufträge erteilen, „soweit dies aus rechtlichen oder tatsächlichen Gründen, insbesondere wegen der Bedeutung der Ermittlungen für die Entscheidung über die Fortsetzung des Verfahrens, zweckmäßig ist“;
    sie kann auch selbst Ermittlungen (§ 91 Abs 2) durchführen oder durch einen Sachverständigen durchführen lassen (Abs 2, ohne Einschränkung: `besteht`). Die einzelnen Aufträge nur soweit zweckmäßig (`ja`: `besteht`, `nein`: `ausgeschlossen`).
    Auf die Beteiligung bezieht sich ‚soweit zweckmäßig‘ nur nach der einen Lesart (siehe Wortlautfragen): `zweckmaessigBegrenztAuchBeteiligung` (`nein`: Beteiligung ohne Einschränkung, `besteht`; `ja`: wie die Aufträge; `offen`: offen, soweit es verschieden ausgeht).
    * @key p103/abs1/satz2
    * @key p103/abs2 -/
def mitwirkungZulaessig (m : Ermittlungsmitwirkung) (zweckmaessig : Wertung) (zweckmaessigBegrenztAuchBeteiligung : Wertung) : Ausgang :=
  match m with
  | .einzelneAuftraegeAnDenLeiter => vonWertungAusloesend zweckmaessig
  | .beteiligungAnErmittlungenDerKriminalpolizei => nachLesart (vonWertungAusloesend zweckmaessig) .besteht zweckmaessigBegrenztAuchBeteiligung
  | .eigeneErmittlung | .ermittlungDurchSachverstaendigen => .besteht

/-- Brücke zu § 91 Abs 2: Eine eigene Ermittlung der Staatsanwaltschaft nach Abs 2 ist eine Ermittlung im Sinn des § 91 Abs 2, wenn sie der Aufklärung des Verdachts dient (`ErmittlungsverfahrenErmaechtigung.istErmittlung`). -/
theorem eigene_ermittlung_ist_ermittlung :
    istErmittlung .staatsanwaltschaft .gewinnung .ja = .ja ∧ mitwirkungZulaessig .eigeneErmittlung .nein .ja = .besteht := by
  decide

/-- Beispiele zu § 103: Die Kriminalpolizei führt die Anordnungen der Staatsanwaltschaft durch, soweit das Gesetz nichts anderes bestimmt (bestimmt es anderes, entscheidet jene Bestimmung); die Staatsanwaltschaft beteiligt sich, ermittelt selbst oder durch einen Sachverständigen, erteilt aber einzelne Aufträge nur soweit zweckmäßig; ob auch die Beteiligung an die Zweckmäßigkeit gebunden ist, ist eine Eingabe (Lesart). -/
theorem ermittlungen_staatsanwaltschaft_beispiele :
    durchfuehrungObliegt .kriminalpolizei .nein = .besteht ∧ durchfuehrungObliegt .kriminalpolizei .ja = .nichtGeregelt ∧ durchfuehrungObliegt .kriminalpolizei .offen = .offen ∧
    durchfuehrungObliegt .staatsanwaltschaft .nein = .nichtGeregelt ∧
    mitwirkungZulaessig .einzelneAuftraegeAnDenLeiter .ja .nein = .besteht ∧ mitwirkungZulaessig .einzelneAuftraegeAnDenLeiter .nein .nein = .ausgeschlossen ∧
    mitwirkungZulaessig .einzelneAuftraegeAnDenLeiter .offen .nein = .offen ∧ mitwirkungZulaessig .einzelneAuftraegeAnDenLeiter .nein .ja = .ausgeschlossen ∧
    mitwirkungZulaessig .beteiligungAnErmittlungenDerKriminalpolizei .nein .nein = .besteht ∧ mitwirkungZulaessig .beteiligungAnErmittlungenDerKriminalpolizei .nein .ja = .ausgeschlossen ∧
    mitwirkungZulaessig .beteiligungAnErmittlungenDerKriminalpolizei .nein .offen = .offen ∧ mitwirkungZulaessig .beteiligungAnErmittlungenDerKriminalpolizei .ja .offen = .besteht ∧
    mitwirkungZulaessig .ermittlungDurchSachverstaendigen .offen .ja = .besteht := by
  decide

end AustrianLawLean.StPO.StaatsanwaltschaftErmittlungsverfahren
