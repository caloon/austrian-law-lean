import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.GerichtErmittlungsverfahren
import AustrianLawLean.StPO.EinspruchRechtsverletzung
import AustrianLawLean.Grundlagen.Datum

/-!
# Antrag auf Einstellung des Ermittlungsverfahrens und Höchstdauer (§ 108 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 108 (`NOR40267172`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84); die Beschwerde und ihre aufschiebende Wirkung regelt `StPO.Beschluesse` (§§ 87, 88), die weiteren Ermittlungen des Gerichts `StPO.GerichtErmittlungsverfahren` (§ 105 Abs 2) und die Äußerungsfrist `StPO.EinspruchRechtsverletzung` (§ 106 Abs 5).

Das Modul rechnet, **wie lange das Ermittlungsverfahren dauern darf, wann die Höchstdauer beginnt, was nicht eingerechnet wird und wie sie verlängert wird** (Abs 1, 5, 7), **wann das Gericht auf Antrag des Beschuldigten einstellt** (Abs 2), **wie die Staatsanwaltschaft den Antrag binnen vier oder sechs Wochen erledigt, was sie dem Gericht darlegen muss** (Abs 3), **wie das Gericht über den Antrag entscheidet** (Abs 4) **und wie es weitergeht, wenn auch die verlängerte Frist nicht reicht** (Abs 6).

* **§ 108 StPO:**
  * § 108 Abs 1: „Die Dauer des Ermittlungsverfahrens darf bis zur Beendigung des Ermittlungsverfahrens nach dem 3. Teil dieses Bundesgesetzes oder bis zur Einbringung der Anklage (§ 210) grundsätzlich zwei Jahre nicht übersteigen.“
  * § 108 Abs 2 Satz 1: „Das Gericht hat das Ermittlungsverfahren auf Antrag des Beschuldigten einzustellen, wenn“
  * § 108 Abs 2 Z 1: „auf Grund der Anzeige oder der vorliegenden Ermittlungsergebnisse feststeht, dass die dem Ermittlungsverfahren zu Grunde liegende Tat nicht mit gerichtlicher Strafe bedroht oder die weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig ist, oder“
  * § 108 Abs 2 Z 2: „der bestehende Tatverdacht nach Dringlichkeit und Gewicht sowie im Hinblick auf die bisherige Dauer und den Umfang des Ermittlungsverfahrens dessen Fortsetzung nicht rechtfertigt und von einer weiteren Klärung des Sachverhalts eine Intensivierung des Verdachts nicht zu erwarten ist.“
  * § 108 Abs 3 Satz 1: „Der Antrag ist bei der Staatsanwaltschaft einzubringen und kann sich auch auf die Einstellung wegen einzelner Straftaten beziehen.“
  * § 108 Abs 3 Satz 2: „Die Staatsanwaltschaft hat das Verfahren einzustellen (§§ 190 bis 192) oder den Antrag längstens binnen vier Wochen mit einer allfälligen Stellungnahme an das Gericht weiterzuleiten.“
  * § 108 Abs 3 Satz 3: „Wurde der Antrag innerhalb des ersten Monats ab Beginn des Strafverfahrens eingebracht, beträgt diese Frist sechs Wochen.“
  * § 108 Abs 3 Satz 4: „Sie kann den Antrag auch teils auf die eine, teils auf die andere Art erledigen.“
  * § 108 Abs 3 Satz 5: „Wird im Fall eines Antrags nach Abs. 2 Z 2 eine Verletzung des Beschleunigungsgebots (§ 9) behauptet, so hat die Staatsanwaltschaft zu den Gründen für die Dauer des Ermittlungsverfahrens Stellung zu nehmen.“
  * § 108 Abs 3 Satz 6: „Im Fall der Überschreitung der Höchstdauer des Ermittlungsverfahrens hat die Staatsanwaltschaft jedenfalls zu den Gründen für die Dauer des Ermittlungsverfahrens und dazu Stellung zu nehmen, warum ihr eine Einhaltung der Höchstdauer des Ermittlungsverfahrens nicht möglich war.“
  * § 108 Abs 3 Satz 7: „§ 106 Abs. 5 letzter Satz gilt sinngemäß.“
  * § 108 Abs 4 Satz 1: „Das Gericht hat den Antrag als unzulässig zurückzuweisen, wenn er nicht vom Beschuldigten eingebracht wurde, im Übrigen jedoch in der Sache zu entscheiden.“
  * § 108 Abs 4 Satz 2: „Bezieht sich der Antrag des Beschuldigten auf mehrere Straftaten, so kann das Gericht den Antrag auch teils mit Abweisung und teils mit Einstellung erledigen.“
  * § 108 Abs 4 Satz 3: „Die Beschwerde der Staatsanwaltschaft gegen einen Beschluss auf Einstellung des Verfahrens hat aufschiebende Wirkung.“
  * § 108 Abs 4 Satz 4: „Soweit kein Grund für eine Einstellung des Verfahrens nach Abs. 2 Z 1 oder 2 besteht, das Gericht jedoch eine der Staatsanwaltschaft anzulastende Verletzung des Beschleunigungsgebots (§ 9) im Hinblick auf die Intensität des Tatverdachtes und das Verhalten des Beschuldigten im Verhältnis zum Umfang der Ermittlungen, der Komplexität der zu lösenden Tat- und Rechtsfragen und der Anzahl der Beteiligten des Verfahrens feststellt, kann es der Staatsanwaltschaft konkrete verfahrensbeschleunigende Maßnahmen auftragen.“
  * § 108 Abs 5 Satz 1: „Wurde die Höchstdauer des Ermittlungsverfahrens überschritten, so hat das Gericht, soweit es nicht nach Abs. 2 und Abs. 4 erster und zweiter Satz vorgeht, auszusprechen, dass sich die Höchstdauer des Ermittlungsverfahrens um bis zu zwei Jahre ab dem Zeitpunkt der Beschlussfassung verlängert, sowie ob eine der Staatsanwaltschaft anzulastende Verletzung des Beschleunigungsgebots (Abs. 4 letzter Satz) vorliegt.“
  * § 108 Abs 5 Satz 2: „§ 105 Abs. 2 gilt sinngemäß.“
  * § 108 Abs 6: „Kann das Ermittlungsverfahren auch nicht vor Ablauf der nach Abs. 5 verlängerten Frist beendet werden, so hat die Staatsanwaltschaft von Amts wegen auf die in Abs. 3 bezeichnete Weise und das Gericht wiederum nach den vorangehenden Absätzen vorzugehen.“
  * § 108 Abs 7 Satz 1: „Die Frist nach Abs. 1 wird durch die in § 58 Abs. 3 Z 2 StGB genannten Verfahrenshandlungen für jeden Beschuldigten, gegen den sich diese gerichtet haben, ausgelöst.“
  * § 108 Abs 7 Satz 2: „Zeiten eines gerichtlichen Verfahrens nach § 112 und § 112a sowie Zeiten der Erledigung von Rechtshilfeersuchen oder Ermittlungsanordnungen durch ausländische Justizbehörden sind nicht in die Frist einzurechnen.“
  * § 108 Abs 7 Satz 3: „Wird ein nach § 197 abgebrochenes oder ein nach den §§ 190 bis 192 beendetes Verfahren fortgeführt oder ein Ermittlungsverfahren nach § 215, § 352 Abs. 1 oder § 485 Abs. 1 Z 2 wiedereröffnet, so werden jene Zeiten, in denen das Verfahren unterbrochen oder eingestellt war, in die Fristen nach Abs. 1 und Abs. 5 erster Satz nicht eingerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer (7 Treffer, alle gespeichert). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0124006 und RS0132510 (Folgen eines Einspruchs und die Pflicht der Staatsanwaltschaft, stattgebende Entscheidungen zu befolgen; gerechnet in `StPO.EinspruchRechtsverletzung`), RS0134303 (der Einstellungsantrag ist ein Rechtsmittel im Sinn des § 2 Abs 2 AHG; das Amtshaftungsgesetz ist nicht im Projekt) und RS0037346 (Ordnungsstrafe gegen Strafhäftlinge, Fassung vor der Neugliederung der StPO).

* **OLG Linz RL0000140** (`ECLI:AT:OLG0459:2013:RL0000140`, Norm StPO § 108 Abs 4): »Da Anträge auf Einstellung des Verfahrens (§ 108 StPO) nach dem Einbringen der Anklage (Anklageschrift, Strafantrag) nicht mehr zulässig sind und bereits eingebrachte, bis dahin unerledigte Anträge gegenstandslos werden, ist nach Einbringen der Anklage über davor eingebrachte Einstellungsanträge nicht mehr zu entscheiden und danach eingebrachte sind als unzulässig zurückzuweisen. Daran ändert auch eine danach erfolgte Zurückweisung des Strafantrages nach § 485 StPO nichts.« Das Modell rechnet die Zurückweisung nach der Anklage (`zurueckweisungWegenAnklage`) und das Gegenstandsloswerden unerledigter Anträge (`antragGegenstandslos`).
* **OLG Linz RL0000204** (`ECLI:AT:OLG0459:2019:RL0000204`, Norm StPO § 108 Abs 4): »Wenngleich das Strafverfahren erst während des Rechtsmittelverfahrens eingestellt wurde, ist der bis zur Einstellung des Strafverfahrens infolge Beschwerde rechtskräftig noch nicht erledigte Antrag auf Einstellung einer inhaltlichen Entscheidung nicht mehr zugänglich. Die Einstellung des Ermittlungsverfahrens durch die Staatsanwaltschaft während eines anhängigen Rechtsmittelverfahrens auf Grund einer Beschwerde gegen einen die Einstellung des Ermittlungsverfahrens abweisenden Beschluss bewirkt, dass die Beschwerde - sowie der Antrag - gegenstandslos wird.« Das Modell rechnet das Gegenstandswerden von Antrag und Beschwerde bei Einstellung durch die Staatsanwaltschaft während des Rechtsmittelverfahrens (`antragGegenstandslos`).
* **OLG Graz RG0000097** (`ECLI:AT:OLG0639:2013:RG0000097`, Norm StPO § 108 Abs 2 Z 2): »Die objektive Aufbereitung der Beschuldigung ist die Aufgabe der Staatsanwaltschaft. Konsequenz dieser Position der Staatsanwaltschaft ist, dass sie den Verdacht definiert und (ausschließlich) in ihrem Sinne aufklärt. Insofern wurde die inquisitorische Kompetenz des Gerichts beseitigt (vgl § 4 Abs 1 StPO). Damit ergibt sich aber auch die Notwendigkeit, bei den im Einzelfall im Gesetz vorgesehenen Überprüfungsmöglichkeiten staatsanwaltschaftlichen Handelns durch das Gericht diesem gegenüber den von der Staatsanwaltschaft als gegeben angenommenen Verdacht zu konkretisieren und bei der Notwendigkeit einer gerichtlichen Entscheidung über einen Antrag auf Einstellung gemäß § 108 Abs 1 Z 2 StPO (sofern es nicht offenkundig ist) darzulegen, was aus den Ergebnissen des weiteren Ermittlungsverfahrens noch an konkret Relevantem für die Aufklärung der Sache erwartet wird.« Das Modell rechnet die Pflicht der Staatsanwaltschaft, die erwartete Klärung zu konkretisieren (`erwartungDarzulegen`).

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Grundsätzlich‘ (§ 108 Abs 1):** Das Wort lässt Ausnahmen von den zwei Jahren offen; genannt ist die Verlängerung durch das Gericht nach Abs 5, weitere nennt der Text nicht. Ob eine weitere Ausnahme vorliegt, ist eine Eingabe (Parameter weitereAusnahme, Wertung); ohne Entscheidung (`offen`) bleibt das Ergebnis offen (`fortdauerOhneVerlaengerung`). Lesart, Beispiel dort.
* **Höchstdauer als Frist (§ 108 Abs 1, 5, 6, 7):** Der Text nennt die Höchstdauer selbst eine Frist („Die Frist nach Abs. 1“, Abs 7 Satz 1; „Fristen nach Abs. 1 und Abs. 5 erster Satz“, Satz 3; „verlängerten Frist“, Abs 6), und § 84 Abs 1 Z 5 gilt für die in diesem Gesetz normierten Fristen (Satz 1). Ob Z 5 eine Höchstdauer verschiebt, die keine Frist zur Vornahme einer Handlung ist (das Verfahren endet mit der Beendigung oder der Anklage), sagt der Text nicht. Das Modell rechnet beide Enden, das rechnerische Ende ohne und das nach Z 5 verschobene Ende, und lässt dazwischen das Ergebnis `offen` (`hoechstdauerEnde`, `verlaengertesHoechstdauerEnde`; Baustein `Grundlagen.Fristende.Ende`, Muster wie `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Der Kalender ist ein Parameter.
* **Zählweise der zwei Jahre (§ 108 Abs 1):** Der Text sagt nicht, wie zwei Jahre zu zählen sind; das Modell rechnet sie wie `Grundlagen.Datum.plusJahre` (Tag mit gleicher Zahl, sonst letzter Tag des Monats). Annahme; dasselbe gilt für die Monate der Verlängerung (`Datum.plusMonate`).
* **Satz 2 und die verlängerte Frist (§ 108 Abs 7):** Satz 2 spricht von ‚der Frist‘, gemeint ist nach Satz 1 die Frist nach Abs 1; nur Satz 3 nennt ausdrücklich ‚Abs. 1 und Abs. 5 erster Satz‘. Das Modell zählt die Zeiten nach Satz 2 (§ 112, § 112a, ausländische Erledigung) deshalb nur für die Frist nach Abs 1 (`nichteingerechneteTageAbs1`), die Zeiten nach Satz 3 für beide (`nichteingerechneteTageAbs5`). Ob Satz 2 auch auf die verlängerte Frist wirkt, sagt der Text nicht ausdrücklich.
* **‚Innerhalb des ersten Monats‘ (§ 108 Abs 3 Satz 3):** § 84 sagt nicht, wie ein Monat zu zählen ist; das Modell rechnet ihn wie `Grundlagen.Datum.plusMonate` und verschiebt das Ende nach § 84 Abs 1 Z 5 (`imErstenMonat`). Lesart.
* **Beginn der Vierwochenfrist (§ 108 Abs 3 Satz 2):** Das Gesetz nennt keinen Beginn; das Modell rechnet ab dem Einlangen des Antrags bei der Staatsanwaltschaft (`erledigungsfristEnde`). Lesart.
* **‚Soweit nicht‘ (§ 108 Abs 5 Satz 1):** Geht das Gericht nach Abs 2 oder Abs 4 Satz 1 und 2 vor, entfällt der Einstellungsausspruch (`auszusprechen`: `ausgeschlossen`).
* **‚Jedenfalls‘ (§ 108 Abs 3 Satz 6):** Bei Überschreitung der Höchstdauer verlangt das Gesetz beide Angaben, auch wenn keine Verletzung des Beschleunigungsgebots behauptet wird (`stellungnahmeMaengel`).
* **Zeiten, die sich überschneiden (§ 108 Abs 7 Satz 2 und 3):** Das Gesetz sagt nicht, wie überschneidende Zeiten zu zählen sind; das Modell nimmt die Tage als überschneidungsfreie Eingabe (`Dauerabzug`).

## Befunde

* **Höchstdauer (`ermittlungshoechstdauer_beispiele`):** Zwei Jahre ab Beginn, um die nicht eingerechneten Tage später, mit und ohne Verschiebung nach § 84 Abs 1 Z 5 gerechnet (dazwischen offen); die Zeiten nach Abs 7 Satz 2 zählen nur für die Frist nach Abs 1; ohne Verlängerung und ohne weitere Ausnahme (‚grundsätzlich‘, Eingabe) ist die weitere Dauer ausgeschlossen; verlängert wird um bis zu 24 Monate ab dem Beschluss.
* **Antrag (`einstellung_voraussetzungen_beispiele`, `antrag_abs3_beispiele`, `antrag_abs4_bis_6_beispiele`, `bruecke_weitere_ermittlungen`, `bruecke_aeusserungsfrist`, `bruecke_aufschiebende_wirkung`):** Die Staatsanwaltschaft stellt ein oder leitet binnen vier Wochen (im ersten Monat sechs) weiter; das Gericht weist nicht vom Beschuldigten eingebrachte Anträge zurück und entscheidet sonst in der Sache; nach der Anklage sind Anträge unzulässig oder gegenstandslos.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben, auch der Antrag des Beschuldigten nach Abs 2 Satz 1. Der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`, siehe `StPO.Fristberechnung84`). Die Zählweise der zwei Jahre und der Monate ist `Datum.plusJahre` bzw. `Datum.plusMonate`.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

Keine. Alle Stellen sind gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 108 StPO, OLG RL0000140, RL0000204, RG0000097 | `ermittlungshoechstdauer_beispiele`, `einstellung_voraussetzungen_beispiele`, `antrag_abs3_beispiele`, `antrag_abs4_bis_6_beispiele`, `bruecke_weitere_ermittlungen`, `bruecke_aeusserungsfrist`, `bruecke_aufschiebende_wirkung`
namespace AustrianLawLean.StPO.AntragEinstellung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde)
open AustrianLawLean.StPO.Beschluesse (aufschiebendeWirkung)
open AustrianLawLean.StPO.GerichtErmittlungsverfahren (weitereErmittlungenDesGerichts)
open AustrianLawLean.StPO.EinspruchRechtsverletzung (aeusserungsfristZulaessig stellungnahmeZuzustellen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 7: Beginn und Berechnung der Höchstdauer -/

/-- Die Tage, die nach § 108 Abs 7 Satz 2 und 3 nicht in die Fristen eingerechnet werden. Alle Zahlen sind Tage, die sich nicht überschneiden. -/
structure Dauerabzug where
  /-- Tage eines gerichtlichen Verfahrens nach § 112 und § 112a (Satz 2: nur die Frist nach Abs 1). -/
  gerichtsverfahrenParagraph112 : Nat
  /-- Tage der Erledigung von Rechtshilfeersuchen oder Ermittlungsanordnungen durch ausländische Justizbehörden (Satz 2: nur die Frist nach Abs 1). -/
  auslaendischeErledigung : Nat
  /-- Tage, in denen ein nach § 197 abgebrochenes oder nach den §§ 190 bis 192 beendetes Verfahren unterbrochen oder eingestellt war, oder ein nach § 215, § 352 Abs 1 oder § 485 Abs 1 Z 2 wiedereröffnetes Verfahren ruhte (Satz 3: die Fristen nach Abs 1 und Abs 5 Satz 1). -/
  unterbrechungOderEinstellung : Nat
  deriving DecidableEq, Repr

/-- Die Tage, die nicht in die Frist nach Abs 1 eingerechnet werden: die Zeiten nach Satz 2 („die Frist“, das ist nach Satz 1 die Frist nach Abs 1) und nach Satz 3.
    * @key p108/abs7/satz2 -/
def nichteingerechneteTageAbs1 (n : Dauerabzug) : Nat := n.gerichtsverfahrenParagraph112 + n.auslaendischeErledigung + n.unterbrechungOderEinstellung

/-- Die Tage, die nicht in die nach Abs 5 Satz 1 verlängerte Frist eingerechnet werden: nur die Zeiten nach Satz 3, der ausdrücklich „die Fristen nach Abs. 1 und Abs. 5 erster Satz“ nennt. Die Zeiten nach Satz 2 zählen hier nicht (siehe die Wortlautfrage im Kopf).
    * @key p108/abs7/satz3 -/
def nichteingerechneteTageAbs5 (n : Dauerabzug) : Nat := n.unterbrechungOderEinstellung

/-- § 108 Abs 7 Satz 1: Die Frist nach Abs 1 wird durch die in § 58 Abs 3 Z 2 StGB genannten Verfahrenshandlungen „für jeden Beschuldigten“, gegen den sich diese gerichtet haben, ausgelöst. Hat sich eine solche Verfahrenshandlung gegen den Beschuldigten gerichtet, läuft die Frist für ihn (`besteht`);
    sonst sagt der Satz nichts (`nichtGeregelt`); ein feststehendes `nein` schlägt `offen`. Der Absatz nennt kein „nur“: Für andere Beschuldigte ist der Beginn nicht ausgeschlossen, sondern nicht geregelt.
    * @key p108/abs7/satz1 -/
def fristBeginntFuerBeschuldigten (verfahrenshandlungNachParagraph58Abs3Z2StGBGegenIhnGerichtet : Wertung) : Ausgang :=
  vonWertungHinreichend verfahrenshandlungNachParagraph58Abs3Z2StGBGegenIhnGerichtet

/-! ## Abs 1 und Abs 5: Höchstdauer und Verlängerung -/

/-- Das Ende einer nach Jahren oder Monaten gerechneten Höchstdauer, wenn offen ist, ob Z 5 sie verschiebt: Das rechnerische Ende `rechnerisch` (ohne Verschiebung) und das nach § 84 Abs 1 Z 5 auf den nächsten Werktag verschobene Ende (`Fristberechnung84.fristende`, Kalender `k`) ergeben ein `Ende`: Fallen sie zusammen, steht das Ende fest, sonst ist es `offen` zwischen beiden. -/
def endeMitOderOhneVerschiebung (k : Fristkalender) (rechnerisch : Tag) : Ende :=
  Ende.aus rechnerisch (fristende k rechnerisch 0)

/-- Das Ende der Höchstdauer des Ermittlungsverfahrens nach Abs 1: zwei Jahre ab dem Beginn (`Datum.plusJahre`, Tag mit gleicher Zahl, sonst letzter Tag des Monats), um die nicht eingerechneten Tage (Abs 7 Satz 2 und 3, `nichteingerechneteTageAbs1`) später.
    Der Text nennt die Höchstdauer eine „Frist“ (Abs 7 Satz 1 und 3, Abs 6); ob § 84 Abs 1 Z 5 sie verschiebt, sagt er nicht: Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`). Der Beginn ist ein Kalendertag (`Datum.gueltig`). -/
def hoechstdauerEnde (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (n : Dauerabzug) : Ende :=
  endeMitOderOhneVerschiebung k ((beginn.val.plusJahre 2).toTag + nichteingerechneteTageAbs1 n)

/-- Ob die Höchstdauer nach Abs 1 am Tag `heute` noch eingehalten ist: `ja` bis zum rechnerischen Ende, `nein` nach dem nach Z 5 verschobenen Ende, dazwischen `offen`. -/
def hoechstdauerEingehalten (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (n : Dauerabzug) (heute : Tag) : Wertung :=
  (hoechstdauerEnde k beginn n).rechtzeitig heute

/-- Hilfsabbildung: Eine Wertung als hinreichender Grund eines Verbots: `ja` ergibt `ausgeschlossen`, `nein` entscheidet nichts (`nichtGeregelt`, kein Umkehrschluss), `offen` bleibt `offen`. -/
def vonWertungVerbot : Wertung → Ausgang
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- § 108 Abs 1: Die Dauer des Ermittlungsverfahrens darf „grundsätzlich“ zwei Jahre nicht übersteigen. Das Ergebnis `ausgeschlossen` hat drei Voraussetzungen: Die Höchstdauer ist überschritten (`hoechstdauerEingehalten` ist `nein`), das Gericht hat sie nicht nach Abs 5 verlängert, und es liegt keine weitere Ausnahme vor
    (`weitereAusnahme`, Wertung: „grundsätzlich“ lässt Ausnahmen offen, der Text nennt nur Abs 5). Fehlt eine feststehende Voraussetzung, sagt der Absatz nichts (`nichtGeregelt`); sonst bleibt es `offen`, solange die Überschreitung (beide Enden, Z 5) oder die Ausnahme offen ist.
    * @key p108/abs1 -/
def fortdauerOhneVerlaengerung (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (n : Dauerabzug) (heute : Tag) (verlaengertDurchGericht : Bool) (weitereAusnahme : Wertung) : Ausgang :=
  if verlaengertDurchGericht then .nichtGeregelt
  else vonWertungVerbot (Wertung.und (Wertung.nicht (hoechstdauerEingehalten k beginn n heute)) (Wertung.nicht weitereAusnahme))

/-- Was das Gericht nach Überschreitung der Höchstdauer ausspricht (Abs 5 Satz 1): die Verlängerung, die Feststellung einer der Staatsanwaltschaft anzulastenden Verletzung des Beschleunigungsgebots oder etwas anderes. -/
inductive Einstellungsausspruch where
  | verlaengerungDerHoechstdauer
  | verletzungDesBeschleunigungsgebots
  | anderes
  deriving DecidableEq, Repr

/-- § 108 Abs 5 Satz 1 erster Teil: Wurde die Höchstdauer überschritten, so hat das Gericht, „soweit es nicht nach Abs 2 und Abs 4 erster und zweiter Satz vorgeht“, auszusprechen, dass sich die Höchstdauer verlängert, sowie ob eine der Staatsanwaltschaft anzulastende Verletzung des Beschleunigungsgebots vorliegt (`besteht` für beide Aussprüche).
    Die Überschreitung ist eine Wertung (`hoechstdauerEingehalten`: `nein` heißt überschritten, `offen` bleibt `offen`). Geht das Gericht nach Abs 2 (Einstellung) oder Abs 4 Satz 1 und 2 (Zurückweisung, Entscheidung in der Sache) vor, besteht die Pflicht nicht (`ausgeschlossen`, „soweit nicht“); ist die Höchstdauer nicht überschritten oder ist der Einstellungsausspruch ein anderer, sagt der Satz nichts (`nichtGeregelt`).
    * @key p108/abs5/satz1 -/
def auszusprechen (a : Einstellungsausspruch) (hoechstdauerEingehalten : Wertung) (gerichtGehtNachAbs2OderAbs4Vor : Bool) : Ausgang :=
  match a with
  | .anderes => .nichtGeregelt
  | .verlaengerungDerHoechstdauer | .verletzungDesBeschleunigungsgebots =>
    match Wertung.nicht hoechstdauerEingehalten with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja => if gerichtGehtNachAbs2OderAbs4Vor then .ausgeschlossen else .besteht

/-- § 108 Abs 5 Satz 1 zweiter Teil: Die Höchstdauer verlängert sich „um bis zu zwei Jahre ab dem Zeitpunkt der Beschlussfassung“: bis 24 Monate sind zulässig (`besteht`), mehr ist `ausgeschlossen`.
    * @key p108/abs5/satz1 -/
def verlaengerungZulaessig (monate : Nat) : Ausgang := if monate ≤ 24 then .besteht else .ausgeschlossen

/-- Das Ende der verlängerten Höchstdauer (Abs 5 Satz 1, „verlängerten Frist“ in Abs 6): `monate` ab dem Tag der Beschlussfassung (`Datum.plusMonate`), um die nicht eingerechneten Tage nach Abs 7 Satz 3 später (`nichteingerechneteTageAbs5`, die Zeiten nach Satz 2 zählen hier nicht).
    Wie bei Abs 1 führt das Ergebnis beide Enden, mit und ohne Verschiebung nach § 84 Abs 1 Z 5 (`endeMitOderOhneVerschiebung`). -/
def verlaengertesHoechstdauerEnde (k : Fristkalender) (beschluss : { d : Datum // d.gueltig = true }) (monate : Nat) (n : Dauerabzug) : Ende :=
  endeMitOderOhneVerschiebung k ((beschluss.val.plusMonate monate).toTag + nichteingerechneteTageAbs5 n)

/-- § 108 Abs 5 Satz 2: § 105 Abs 2 gilt „sinngemäß“: Das Gericht kann zur Entscheidung weitere Ermittlungen durch die Kriminalpolizei anordnen oder von Amts wegen vornehmen, soweit erforderlich. Der Verweis wird über `GerichtErmittlungsverfahren.weitereErmittlungenDesGerichts` gerechnet (Brücke).
    * @key p108/abs5/satz2 -/
theorem bruecke_weitere_ermittlungen :
    weitereErmittlungenDesGerichts .ja = .besteht ∧ weitereErmittlungenDesGerichts .nein = .ausgeschlossen ∧ weitereErmittlungenDesGerichts .offen = .offen := by
  decide

/-- Beispiele zur Höchstdauer (Kalender `argKalender .offen`): Beginn 10. März 2026 (Freitag), Ende nach zwei Jahren am Freitag, dem 10. März 2028: beide Enden fallen zusammen. Beginn 11. März 2026: das rechnerische Ende ist Samstag, der 11. März 2028, nach Z 5 gilt Montag, der 13. März 2028; dazwischen ist das Ergebnis offen.
    Mit 30 nicht eingerechneten Tagen (je 10 für Verfahren nach § 112, ausländische Erledigung und Unterbrechung, alle für Abs 1) ist das Ende 30 Tage später (9. April 2028, ein Sonntag: offen bis Montag, den 10. April). Die Verlängerung nach Abs 5 zählt nur die Unterbrechungstage (Satz 3), nicht die Zeiten nach Satz 2: bei `⟨5, 7, 4⟩` vier Tage; endet sie rechnerisch an einem Samstag (7. April 2029), ist das Ende offen bis Montag, den 9. April.
    Überschritten ist die Höchstdauer erst nach dem Ende; offen zwischen den beiden Enden; ohne Verlängerung und ohne weitere Ausnahme ist die weitere Dauer ausgeschlossen, mit Verlängerung nicht geregelt, bei offener Ausnahme offen (Lesart zu „grundsätzlich“). Die Verlängerung bis zu 24 Monaten; die Aussprüche nur bei Überschreitung und wenn das Gericht nicht nach Abs 2 oder Abs 4 vorgeht. -/
theorem ermittlungshoechstdauer_beispiele :
    hoechstdauerEnde (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ = .am (tagNr 2028 3 10) ∧
    hoechstdauerEnde (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ = .offen (tagNr 2028 3 11) (tagNr 2028 3 13) ∧
    hoechstdauerEnde (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨10, 10, 10⟩ = .offen (tagNr 2028 3 10 + 30) (tagNr 2028 3 10 + 31) ∧
    hoechstdauerEnde (argKalender .offen) ⟨⟨2024, 2, 29⟩, by decide⟩ ⟨0, 0, 0⟩ = .offen (tagNr 2026 2 28) (tagNr 2026 3 2) ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) = .ja ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 12) = .offen ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 13) = .offen ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 14) = .nein ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) false .nein = .ausgeschlossen ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 10) false .nein = .nichtGeregelt ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) true .nein = .nichtGeregelt ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨10, 10, 10⟩ (tagNr 2028 3 11) false .nein = .nichtGeregelt ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) false .ja = .nichtGeregelt ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) false .offen = .offen ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 12) false .nein = .offen ∧
    fortdauerOhneVerlaengerung (argKalender .offen) ⟨⟨2026, 3, 11⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 14) false .nein = .ausgeschlossen ∧
    verlaengerungZulaessig 24 = .besteht ∧ verlaengerungZulaessig 25 = .ausgeschlossen ∧ verlaengerungZulaessig 0 = .besteht ∧
    verlaengertesHoechstdauerEnde (argKalender .offen) ⟨⟨2028, 4, 5⟩, by decide⟩ 24 ⟨0, 0, 0⟩ = .am (tagNr 2030 4 5) ∧
    verlaengertesHoechstdauerEnde (argKalender .offen) ⟨⟨2028, 4, 5⟩, by decide⟩ 12 ⟨5, 7, 4⟩ = .am (tagNr 2029 4 5 + 4) ∧
    verlaengertesHoechstdauerEnde (argKalender .offen) ⟨⟨2028, 4, 7⟩, by decide⟩ 12 ⟨0, 0, 0⟩ = .offen (tagNr 2029 4 7) (tagNr 2029 4 9) ∧
    auszusprechen .verlaengerungDerHoechstdauer .nein false = .besteht ∧ auszusprechen .verletzungDesBeschleunigungsgebots .nein false = .besteht ∧
    auszusprechen .verlaengerungDerHoechstdauer .nein true = .ausgeschlossen ∧ auszusprechen .verlaengerungDerHoechstdauer .ja false = .nichtGeregelt ∧
    auszusprechen .verlaengerungDerHoechstdauer .offen false = .offen ∧ auszusprechen .anderes .nein false = .nichtGeregelt ∧
    fristBeginntFuerBeschuldigten .ja = .besteht ∧ fristBeginntFuerBeschuldigten .nein = .nichtGeregelt ∧ fristBeginntFuerBeschuldigten .offen = .offen ∧
    nichteingerechneteTageAbs1 ⟨1, 2, 3⟩ = 6 ∧ nichteingerechneteTageAbs5 ⟨1, 2, 3⟩ = 3 := by
  decide +kernel

/-! ## Abs 2: Voraussetzungen der Einstellung -/

/-- § 108 Abs 2 Satz 1 mit Z 1: Das Gericht hat das Ermittlungsverfahren „auf Antrag des Beschuldigten“ einzustellen, wenn auf Grund der Anzeige oder der vorliegenden Ermittlungsergebnisse „feststeht“, dass die Tat nicht mit gerichtlicher Strafe bedroht oder die weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig ist.
    Der Antrag des Beschuldigten ist eine Eingabe (`antragDesBeschuldigten`): Ohne ihn sagt der Satz nichts über eine Pflicht (`nichtGeregelt`). Mit Antrag: Steht es fest (`ja`), besteht die Pflicht (`besteht`); ist es nicht der Fall, sagt die Ziffer nichts (`nichtGeregelt`; ohne „nur“ keine Aussage über andere Fälle, Z 2 und Abs 4 Satz 4 sind gesondert gerechnet); ein feststehendes `ja` schlägt `offen`.
    * @key p108/abs2/satz1
    * @key p108/abs2/z1 -/
def einstellungNachZ1 (antragDesBeschuldigten : Bool) (taetNichtMitGerichtlicherStrafeBedrohtOderVerfolgungRechtlichUnzulaessig : Wertung) : Ausgang :=
  if antragDesBeschuldigten then vonWertungHinreichend taetNichtMitGerichtlicherStrafeBedrohtOderVerfolgungRechtlichUnzulaessig else .nichtGeregelt

/-- § 108 Abs 2 Z 2: Der bestehende Tatverdacht rechtfertigt „nach Dringlichkeit und Gewicht sowie im Hinblick auf die bisherige Dauer und den Umfang des Ermittlungsverfahrens“ dessen Fortsetzung nicht und von einer weiteren Klärung des Sachverhalts ist eine Intensivierung des Verdachts nicht zu erwarten: beides zugleich (Kleene-`und`).
    Das OLG Graz verlangt, dass die Staatsanwaltschaft gegenüber dem Gericht die erwartete Klärung konkretisiert (RG0000097, siehe `erwartungDarzulegen`). -/
def z2Voraussetzung (tatverdachtRechtfertigtFortsetzungNicht intensivierungNichtZuErwarten : Wertung) : Wertung :=
  Wertung.und tatverdachtRechtfertigtFortsetzungNicht intensivierungNichtZuErwarten

/-- § 108 Abs 2 Satz 1 mit Z 2: Das Gericht hat das Ermittlungsverfahren „auf Antrag des Beschuldigten“ einzustellen, wenn die Voraussetzung nach Z 2 vorliegt (`z2Voraussetzung`). Ohne den Antrag (`antragDesBeschuldigten`) sagt der Satz nichts (`nichtGeregelt`); mit Antrag ergibt `ja` die Pflicht (`besteht`), sonst sagt die Ziffer nichts (`nichtGeregelt`); ein feststehendes `nein` einer der beiden Voraussetzungen ergibt `nichtGeregelt` vor `offen`.
    * @key p108/abs2/z2 -/
def einstellungNachZ2 (antragDesBeschuldigten : Bool) (z2 : Wertung) : Ausgang :=
  if antragDesBeschuldigten then vonWertungHinreichend z2 else .nichtGeregelt

/-- RG0000097 (OLG Graz) zu Abs 2 Z 2: Die Staatsanwaltschaft hat dem Gericht gegenüber darzulegen, was aus den Ergebnissen des weiteren Ermittlungsverfahrens noch an konkret Relevantem für die Aufklärung erwartet wird, wenn über einen Antrag nach Z 2 zu entscheiden ist und die Erwartung nicht offenkundig ist:
    beides zusammen ergibt die Pflicht (`besteht`), sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Rechtsprechung zu Abs 2 Z 2, ohne eigene Gesetzesstelle. -/
def erwartungDarzulegen (antragNachZ2 erwartungOffenkundig : Bool) : Ausgang :=
  if antragNachZ2 && !erwartungOffenkundig then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2: Steht es fest, dass die Tat nicht strafbar ist, ist auf Antrag einzustellen, ohne Antrag nichts geregelt; sonst nichts geregelt; Z 2 nur bei beiden Voraussetzungen und mit Antrag; die Darlegungspflicht der Staatsanwaltschaft nur bei Antrag nach Z 2 und nicht offenkundiger Erwartung. -/
theorem einstellung_voraussetzungen_beispiele :
    einstellungNachZ1 true .ja = .besteht ∧ einstellungNachZ1 true .nein = .nichtGeregelt ∧ einstellungNachZ1 true .offen = .offen ∧
    einstellungNachZ1 false .ja = .nichtGeregelt ∧ einstellungNachZ1 false .offen = .nichtGeregelt ∧
    z2Voraussetzung .ja .ja = .ja ∧ z2Voraussetzung .ja .nein = .nein ∧ z2Voraussetzung .nein .offen = .nein ∧ z2Voraussetzung .ja .offen = .offen ∧
    einstellungNachZ2 true (z2Voraussetzung .ja .ja) = .besteht ∧ einstellungNachZ2 true (z2Voraussetzung .ja .nein) = .nichtGeregelt ∧ einstellungNachZ2 true (z2Voraussetzung .ja .offen) = .offen ∧
    einstellungNachZ2 false (z2Voraussetzung .ja .ja) = .nichtGeregelt ∧ einstellungNachZ2 false (z2Voraussetzung .ja .offen) = .nichtGeregelt ∧
    erwartungDarzulegen true false = .besteht ∧ erwartungDarzulegen true true = .nichtGeregelt ∧ erwartungDarzulegen false false = .nichtGeregelt := by
  decide

/-! ## Abs 3: Verfahren bei der Staatsanwaltschaft -/

/-- § 108 Abs 3 Satz 1 erster Teil: Der Antrag ist bei der Staatsanwaltschaft einzubringen: Bei ihr eingebracht, besteht der Weg (`besteht`); bei einer anderen Stelle sagt der Satz nichts über die Folge (`nichtGeregelt`).
    * @key p108/abs3/satz1 -/
def antragEinbringungsstelle (e : Stelle) : Ausgang :=
  match e with
  | .staatsanwaltschaft => .besteht
  | _ => .nichtGeregelt

/-- § 108 Abs 3 Satz 1 zweiter Teil: Der Antrag „kann sich auch auf die Einstellung wegen einzelner Straftaten beziehen“ (Befugnis): Betrifft das Ermittlungsverfahren mehrere Straftaten, besteht die Befugnis, den Antrag auf einzelne davon zu beschränken (`besteht`); bei einer einzigen Straftat oder keiner gibt es keine „einzelnen“, und der Satz sagt nichts (`nichtGeregelt`).
    * @key p108/abs3/satz1 -/
def antragAufEinzelneStraftatenBeschraenkbar (straftatenImVerfahren : Nat) : Ausgang :=
  if 2 ≤ straftatenImVerfahren then .besteht else .nichtGeregelt

/-- Ob der Antrag innerhalb des ersten Monats ab Beginn des Strafverfahrens eingebracht wurde (Abs 3 Satz 3): Die Monatsfrist rechnet `Datum.plusMonate` (Tag mit gleicher Zahl, sonst letzter Tag des Monats), nach § 84 Abs 1 Z 5 verschoben; der Tag des Einlangens am Fristende ist noch innerhalb. Lesart, siehe Spannungen. -/
def imErstenMonat (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (eingebracht : Tag) : Bool :=
  decide (eingebracht ≤ fristende k (beginn.val.plusMonate 1).toTag 0)

/-- Das Ende der Frist der Staatsanwaltschaft nach Abs 3 Satz 2 und 3: längstens vier Wochen, im ersten Monat ab Beginn des Strafverfahrens sechs Wochen (`Fristberechnung84.wochenfristEnde`). Die Frist läuft ab dem Einlangen des Antrags bei der Staatsanwaltschaft (Lesart, siehe Spannungen). -/
def erledigungsfristEnde (k : Fristkalender) (einlangen : Tag) (imErstenMonatEingebracht : Bool) : Tag :=
  wochenfristEnde k einlangen (if imErstenMonatEingebracht then 6 else 4)

/-- § 108 Abs 3 Satz 2 und 3: Die Staatsanwaltschaft hat das Verfahren einzustellen oder den Antrag „längstens binnen vier Wochen“ (im ersten Monat sechs Wochen) mit einer allfälligen Stellungnahme an das Gericht weiterzuleiten. Die Weiterleitung am Tag `weitergeleitetAm` ist rechtzeitig,
    wenn sie spätestens am Fristende erfolgt (`besteht`); danach ist sie `ausgeschlossen`. Die Staatsanwaltschaft kann auch einstellen: Das ist eine andere Möglichkeit, hier nicht gerechnet.
    * @key p108/abs3/satz2
    * @key p108/abs3/satz3 -/
def weiterleitungRechtzeitig (k : Fristkalender) (einlangen weitergeleitetAm : Tag) (imErstenMonatEingebracht : Bool) : Ausgang :=
  if weitergeleitetAm ≤ erledigungsfristEnde k einlangen imErstenMonatEingebracht then .besteht else .ausgeschlossen

/-- § 108 Abs 3 Satz 4 und Abs 4 Satz 2: Bezieht sich der Antrag auf mehrere Straftaten, kann ihn die Staatsanwaltschaft „teils auf die eine, teils auf die andere Art“ (Einstellung oder Weiterleitung) und das Gericht „teils mit Abweisung und teils mit Einstellung“ erledigen (Befugnis, „kann“).
    Die Befugnis besteht, wenn der Antrag mehrere Straftaten betrifft (`besteht`); bei einer oder keiner Straftat gibt es nichts zu teilen, und die Sätze sagen nichts (`nichtGeregelt`; Annahme: Abs 3 Satz 4 nennt die Bedingung nicht, sie folgt aus „teils … teils“ und aus Satz 1 „einzelne Straftaten“).
    * @key p108/abs3/satz4
    * @key p108/abs4/satz2 -/
def teilerledigungBefugt (straftatenImAntrag : Nat) : Ausgang :=
  if 2 ≤ straftatenImAntrag then .besteht else .nichtGeregelt

/-- Was der Stellungnahme der Staatsanwaltschaft nach Abs 3 Satz 5 und 6 fehlt. -/
inductive Stellungnahmemangel where
  | gruendeDerDauerNichtGenannt
  | grundDerNichteinhaltungDerHoechstdauerNichtGenannt
  deriving DecidableEq, Repr

/-- § 108 Abs 3 Satz 5 und 6: Wird im Fall eines Antrags nach Abs 2 Z 2 eine Verletzung des Beschleunigungsgebots (§ 9) behauptet, so hat die Staatsanwaltschaft zu den Gründen für die Dauer des Ermittlungsverfahrens Stellung zu nehmen (Satz 5). Im Fall der Überschreitung der Höchstdauer hat sie „jedenfalls“ zu den Gründen für die Dauer und dazu Stellung zu nehmen,
    warum ihr eine Einhaltung der Höchstdauer nicht möglich war (Satz 6). Die Funktion zählt auf, was fehlt: Die Gründe der Dauer verlangt jeder der beiden Fälle, den Grund der Nichteinhaltung nur der zweite.
    * @key p108/abs3/satz5
    * @key p108/abs3/satz6 -/
def stellungnahmeMaengel (antragNachZ2VerletzungBehauptet hoechstdauerUeberschritten : Bool) (nenntGruendeDerDauer nenntGrundDerNichteinhaltung : Bool) : List Stellungnahmemangel :=
  (if (antragNachZ2VerletzungBehauptet || hoechstdauerUeberschritten) && !nenntGruendeDerDauer then [.gruendeDerDauerNichtGenannt] else []) ++
  (if hoechstdauerUeberschritten && !nenntGrundDerNichteinhaltung then [.grundDerNichteinhaltungDerHoechstdauerNichtGenannt] else [])

/-- § 108 Abs 3 Satz 7: § 106 Abs 5 letzter Satz gilt „sinngemäß“: Das Gericht stellt die Stellungnahmen der Staatsanwaltschaft dem Beschuldigten zur Äußerung binnen einer festzusetzenden, sieben Tage nicht übersteigenden Frist zu. Die sinngemäße Geltung rechnen `EinspruchRechtsverletzung.stellungnahmeZuzustellen` (die Stellungnahme ist zuzustellen) und `EinspruchRechtsverletzung.aeusserungsfristZulaessig` (die Frist höchstens sieben Tage; Brücke).
    * @key p108/abs3/satz7 -/
theorem bruecke_aeusserungsfrist :
    stellungnahmeZuzustellen true = .besteht ∧ stellungnahmeZuzustellen false = .nichtGeregelt ∧
    aeusserungsfristZulaessig 7 = .besteht ∧ aeusserungsfristZulaessig 8 = .ausgeschlossen := by
  decide

/-- Beispiele zu Abs 3: Die Staatsanwaltschaft als Einbringungsstelle; die Beschränkung auf einzelne Straftaten nur bei mehreren; die Frist vier Wochen ab Einlangen am Montag, dem 2. November 2026, endet am Montag, dem 30. November 2026, im ersten Monat sechs Wochen (Montag, 14. Dezember 2026);
    erster Monat ab Beginn am 15. Oktober 2026 bis 16. November 2026 (Montag, da der 15. November ein Sonntag ist); die teilweise Erledigung nur bei mehreren Straftaten; die Mängel der Stellungnahme. -/
theorem antrag_abs3_beispiele :
    antragEinbringungsstelle .staatsanwaltschaft = .besteht ∧ antragEinbringungsstelle .gericht = .nichtGeregelt ∧
    antragAufEinzelneStraftatenBeschraenkbar 3 = .besteht ∧ antragAufEinzelneStraftatenBeschraenkbar 2 = .besteht ∧ antragAufEinzelneStraftatenBeschraenkbar 1 = .nichtGeregelt ∧ antragAufEinzelneStraftatenBeschraenkbar 0 = .nichtGeregelt ∧
    imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 12⟩, by decide⟩ (tagNr 2026 11 12) = true ∧ imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 12⟩, by decide⟩ (tagNr 2026 11 13) = false ∧
    imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 15⟩, by decide⟩ (tagNr 2026 11 16) = true ∧ imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 15⟩, by decide⟩ (tagNr 2026 11 17) = false ∧
    erledigungsfristEnde (argKalender .offen) (tagNr 2026 11 2) false = tagNr 2026 11 30 ∧ erledigungsfristEnde (argKalender .offen) (tagNr 2026 11 2) true = tagNr 2026 12 14 ∧
    weiterleitungRechtzeitig (argKalender .offen) (tagNr 2026 11 2) (tagNr 2026 11 30) false = .besteht ∧ weiterleitungRechtzeitig (argKalender .offen) (tagNr 2026 11 2) (tagNr 2026 12 1) false = .ausgeschlossen ∧
    weiterleitungRechtzeitig (argKalender .offen) (tagNr 2026 11 2) (tagNr 2026 12 1) true = .besteht ∧
    teilerledigungBefugt 2 = .besteht ∧ teilerledigungBefugt 3 = .besteht ∧ teilerledigungBefugt 1 = .nichtGeregelt ∧ teilerledigungBefugt 0 = .nichtGeregelt ∧
    stellungnahmeMaengel false false false false = [] ∧ stellungnahmeMaengel true false false false = [.gruendeDerDauerNichtGenannt] ∧
    stellungnahmeMaengel false true true false = [.grundDerNichteinhaltungDerHoechstdauerNichtGenannt] ∧
    stellungnahmeMaengel false true false false = [.gruendeDerDauerNichtGenannt, .grundDerNichteinhaltungDerHoechstdauerNichtGenannt] ∧
    stellungnahmeMaengel true true true true = [] := by
  decide +kernel

/-! ## Abs 4: Entscheidung des Gerichts -/

/-- § 108 Abs 4 Satz 1 erster Teil: Das Gericht hat den Antrag als unzulässig zurückzuweisen, wenn er nicht vom Beschuldigten eingebracht wurde: Wurde er nicht vom Beschuldigten eingebracht, besteht die Pflicht (`besteht`), sonst sagt der Teil nichts (`nichtGeregelt`).
    * @key p108/abs4/satz1 -/
def antragUnzulaessigZurueckzuweisen (vomBeschuldigtenEingebracht : Bool) : Ausgang :=
  if vomBeschuldigtenEingebracht then .nichtGeregelt else .besteht

/-- § 108 Abs 4 Satz 1 zweiter Teil: „Im Übrigen jedoch“ hat das Gericht in der Sache zu entscheiden: nach der Zurückweisung. Ist der Antrag nicht zurückzuweisen (`nichtGeregelt`), besteht die Pflicht (`besteht`); ist er zurückzuweisen (`besteht`), gilt der Teil nicht (`nichtGeregelt`).
    * @key p108/abs4/satz1 -/
def inDerSacheZuEntscheiden (zurueckweisung : Ausgang) : Ausgang :=
  match zurueckweisung with
  | .nichtGeregelt => .besteht
  | .besteht => .nichtGeregelt
  | .offen => .offen
  | .ausgeschlossen => .nichtGeregelt

/-- Rechtsprechung zu Abs 4 (RL0000140, OLG Linz): Anträge auf Einstellung sind nach dem Einbringen der Anklage nicht mehr zulässig; danach eingebrachte sind als unzulässig zurückzuweisen (`besteht`),
    sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Rechtsprechung ohne eigene Gesetzesstelle. -/
def zurueckweisungWegenAnklage (anklageEingebracht antragNachAnklageEingebracht : Bool) : Ausgang :=
  if anklageEingebracht && antragNachAnklageEingebracht then .besteht else .nichtGeregelt

/-- Rechtsprechung zu Abs 4 (RL0000140, RL0000204, OLG Linz): Ein vor der Anklage eingebrachter, noch unerledigter Antrag wird mit dem Einbringen der Anklage gegenstandslos; ebenso wird der Antrag samt Beschwerde gegenstandslos, wenn die Staatsanwaltschaft das Ermittlungsverfahren während des Rechtsmittelverfahrens einstellt (`besteht`),
    sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Rechtsprechung ohne eigene Gesetzesstelle. -/
def antragGegenstandslos (anklageNachUnerledigtemAntragEingebracht staatsanwaltschaftStelltWaehrendRechtsmittelverfahrenEin : Bool) : Ausgang :=
  if anklageNachUnerledigtemAntragEingebracht || staatsanwaltschaftStelltWaehrendRechtsmittelverfahrenEin then .besteht else .nichtGeregelt

/-- § 108 Abs 4 Satz 3: Die Beschwerde der Staatsanwaltschaft gegen einen Beschluss auf Einstellung des Verfahrens hat aufschiebende Wirkung (`besteht`); eine andere Beschwerde regelt der Satz nicht (`nichtGeregelt`; § 87 Abs 3: aufschiebende Wirkung nur, wenn das Gesetz sie ausdrücklich vorsieht, Brücke `Beschluesse.aufschiebendeWirkung`).
    * @key p108/abs4/satz3 -/
def aufschiebendeWirkungBeiEinstellungsbeschwerde (beschwerdeDerStaatsanwaltschaftGegenEinstellungsbeschluss : Bool) : Ausgang :=
  if beschwerdeDerStaatsanwaltschaftGegenEinstellungsbeschluss then .besteht else .nichtGeregelt

/-- § 108 Abs 4 Satz 4: Soweit kein Grund für eine Einstellung nach Abs 2 Z 1 oder 2 besteht, das Gericht jedoch eine der Staatsanwaltschaft anzulastende Verletzung des Beschleunigungsgebots feststellt, „kann“ es ihr konkrete verfahrensbeschleunigende Maßnahmen auftragen:
    Liegt beides vor (`ja`), besteht die Befugnis (`besteht`), sonst sagt der Satz nichts (`nichtGeregelt`; ohne „nur“); ein feststehendes `nein` schlägt `offen`. Die Gesichtspunkte der Feststellung (Intensität des Tatverdachts, Verhalten des Beschuldigten im Verhältnis zu Umfang, Komplexität und Beteiligten) fasst die Eingabe zusammen.
    * @key p108/abs4/satz4 -/
def verfahrensbeschleunigungAuftragbar (einstellungsgruendeNachAbs2 verletzungDesBeschleunigungsgebotsAnzulasten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.nicht einstellungsgruendeNachAbs2) verletzungDesBeschleunigungsgebotsAnzulasten)

/-! ## Abs 6: weiteres Vorgehen -/

/-- § 108 Abs 6: Kann das Ermittlungsverfahren auch nicht vor Ablauf der nach Abs 5 verlängerten Frist beendet werden, so hat die Staatsanwaltschaft „von Amts wegen“ auf die in Abs 3 bezeichnete Weise und das Gericht wiederum nach den vorangehenden Absätzen vorzugehen: Ist es so, besteht die Pflicht (`besteht`),
    sonst sagt der Absatz nichts (`nichtGeregelt`); ein feststehendes `ja` schlägt `offen`. Die Frist der Staatsanwaltschaft ist die nach Abs 3 Satz 2 (`erledigungsfristEnde` ohne ersten Monat).
    * @key p108/abs6 -/
def vorgehenVonAmtsWegen (verfahrenKannNichtVorAblaufDerVerlaengertenFristBeendetWerden : Wertung) : Ausgang :=
  vonWertungHinreichend verfahrenKannNichtVorAblaufDerVerlaengertenFristBeendetWerden

/-- Brücke zu § 87 Abs 3: Die aufschiebende Wirkung nach Abs 4 Satz 3 ist ausdrücklich vom Gesetz vorgesehen; § 87 Abs 3 steht ihr nicht entgegen (`Beschluesse.aufschiebendeWirkung .ja` ist `nichtGeregelt`, nicht `ausgeschlossen`). -/
theorem bruecke_aufschiebende_wirkung :
    aufschiebendeWirkung .ja = .nichtGeregelt ∧ aufschiebendeWirkung .nein = .ausgeschlossen ∧ aufschiebendeWirkungBeiEinstellungsbeschwerde true = .besteht := by
  decide

/-- Beispiele zu Abs 4 bis 6: Nicht vom Beschuldigten eingebracht: Zurückweisung; sonst Entscheidung in der Sache; nach der Anklage keine Anträge mehr, die unerledigten werden gegenstandslos, ebenso bei Einstellung während des Rechtsmittelverfahrens; die aufschiebende Wirkung nur bei Beschwerde der Staatsanwaltschaft gegen den Einstellungsbeschluss; die Auftragsbefugnis nur ohne Einstellungsgrund und bei anzulastender Verletzung; die Pflicht von Amts wegen nach Abs 6. -/
theorem antrag_abs4_bis_6_beispiele :
    antragUnzulaessigZurueckzuweisen false = .besteht ∧ antragUnzulaessigZurueckzuweisen true = .nichtGeregelt ∧
    inDerSacheZuEntscheiden (antragUnzulaessigZurueckzuweisen true) = .besteht ∧ inDerSacheZuEntscheiden (antragUnzulaessigZurueckzuweisen false) = .nichtGeregelt ∧
    zurueckweisungWegenAnklage true true = .besteht ∧ zurueckweisungWegenAnklage true false = .nichtGeregelt ∧ zurueckweisungWegenAnklage false true = .nichtGeregelt ∧
    antragGegenstandslos true false = .besteht ∧ antragGegenstandslos false true = .besteht ∧ antragGegenstandslos false false = .nichtGeregelt ∧
    aufschiebendeWirkungBeiEinstellungsbeschwerde false = .nichtGeregelt ∧
    verfahrensbeschleunigungAuftragbar .nein .ja = .besteht ∧ verfahrensbeschleunigungAuftragbar .ja .ja = .nichtGeregelt ∧ verfahrensbeschleunigungAuftragbar .nein .nein = .nichtGeregelt ∧
    verfahrensbeschleunigungAuftragbar .nein .offen = .offen ∧ verfahrensbeschleunigungAuftragbar .offen .ja = .offen ∧
    vorgehenVonAmtsWegen .ja = .besteht ∧ vorgehenVonAmtsWegen .nein = .nichtGeregelt ∧ vorgehenVonAmtsWegen .offen = .offen := by
  decide

end AustrianLawLean.StPO.AntragEinstellung
