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

* **‚Grundsätzlich‘ (§ 108 Abs 1):** Die Ausnahme von der Höchstdauer ist die Verlängerung durch das Gericht nach Abs 5; das Modell nennt keine weitere (`fortdauerOhneVerlaengerung`).
* **‚Höchstdauer‘ ohne Verschiebung (§ 108 Abs 1):** Ob das Ende der Höchstdauer wie eine Frist nach § 84 Abs 1 Z 5 auf einen freien Tag verschoben wird, sagt der Text nicht; das Modell verschiebt nicht, weil es eine Dauer und keine Frist zur Vornahme einer Handlung ist (`hoechstdauerEnde`).
* **‚Innerhalb des ersten Monats‘ (§ 108 Abs 3 Satz 3):** § 84 sagt nicht, wie ein Monat zu zählen ist; das Modell rechnet ihn wie `Grundlagen.Datum.plusMonate` und verschiebt das Ende nach § 84 Abs 1 Z 5 (`imErstenMonat`). Lesart.
* **Beginn der Vierwochenfrist (§ 108 Abs 3 Satz 2):** Das Gesetz nennt keinen Beginn; das Modell rechnet ab dem Einlangen des Antrags bei der Staatsanwaltschaft (`erledigungsfristEnde`). Lesart.
* **‚Soweit nicht‘ (§ 108 Abs 5 Satz 1):** Geht das Gericht nach Abs 2 oder Abs 4 Satz 1 und 2 vor, entfällt der Einstellungsausspruch (`auszusprechen`: `ausgeschlossen`).
* **‚Jedenfalls‘ (§ 108 Abs 3 Satz 6):** Bei Überschreitung der Höchstdauer verlangt das Gesetz beide Angaben, auch wenn keine Verletzung des Beschleunigungsgebots behauptet wird (`stellungnahmeMaengel`).
* **Zeiten, die sich überschneiden (§ 108 Abs 7 Satz 2 und 3):** Das Gesetz sagt nicht, wie überschneidende Zeiten zu zählen sind; das Modell nimmt die Tage als überschneidungsfreie Eingabe (`Dauerabzug`).

## Befunde

* **Höchstdauer (`ermittlungshoechstdauer_beispiele`):** Zwei Jahre ab Beginn, um die nicht eingerechneten Tage später; ohne Verlängerung ist die weitere Dauer ausgeschlossen; verlängert wird um bis zu 24 Monate ab dem Beschluss.
* **Antrag (`einstellung_voraussetzungen_beispiele`, `antrag_abs3_beispiele`, `antrag_abs4_bis_6_beispiele`, `bruecke_weitere_ermittlungen`, `bruecke_aeusserungsfrist`, `bruecke_aufschiebende_wirkung`):** Die Staatsanwaltschaft stellt ein oder leitet binnen vier Wochen (im ersten Monat sechs) weiter; das Gericht weist nicht vom Beschuldigten eingebrachte Anträge zurück und entscheidet sonst in der Sache; nach der Anklage sind Anträge unzulässig oder gegenstandslos.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`).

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
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde)
open AustrianLawLean.StPO.Beschluesse (aufschiebendeWirkung)
open AustrianLawLean.StPO.GerichtErmittlungsverfahren (weitereErmittlungenDesGerichts)
open AustrianLawLean.StPO.EinspruchRechtsverletzung (aeusserungsfristZulaessig)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 7: Beginn und Berechnung der Höchstdauer -/

/-- Die Tage, die nach § 108 Abs 7 Satz 2 und 3 nicht in die Fristen nach Abs 1 und Abs 5 Satz 1 eingerechnet werden. Alle Zahlen sind Tage, die sich nicht überschneiden. -/
structure Dauerabzug where
  /-- Tage eines gerichtlichen Verfahrens nach § 112 und § 112a (Satz 2). -/
  gerichtsverfahrenParagraph112 : Nat
  /-- Tage der Erledigung von Rechtshilfeersuchen oder Ermittlungsanordnungen durch ausländische Justizbehörden (Satz 2). -/
  auslaendischeErledigung : Nat
  /-- Tage, in denen ein nach § 197 abgebrochenes oder nach den §§ 190 bis 192 beendetes Verfahren unterbrochen oder eingestellt war, oder ein nach § 215, § 352 Abs 1 oder § 485 Abs 1 Z 2 wiedereröffnetes Verfahren ruhte (Satz 3). -/
  unterbrechungOderEinstellung : Nat
  deriving DecidableEq, Repr

/-- Die Summe der nicht eingerechneten Tage (Abs 7 Satz 2 und 3).
    * @key p108/abs7/satz2
    * @key p108/abs7/satz3 -/
def nichteingerechneteTage (n : Dauerabzug) : Nat := n.gerichtsverfahrenParagraph112 + n.auslaendischeErledigung + n.unterbrechungOderEinstellung

/-- § 108 Abs 7 Satz 1: Die Frist nach Abs 1 wird durch die in § 58 Abs 3 Z 2 StGB genannten Verfahrenshandlungen „für jeden Beschuldigten“, gegen den sich diese gerichtet haben, ausgelöst. Hat sich eine solche Verfahrenshandlung gegen den Beschuldigten gerichtet, läuft die Frist für ihn (`besteht`);
    sonst sagt der Satz nichts (`nichtGeregelt`); ein feststehendes `nein` schlägt `offen`. Der Absatz nennt kein „nur“: Für andere Beschuldigte ist der Beginn nicht ausgeschlossen, sondern nicht geregelt.
    * @key p108/abs7/satz1 -/
def fristBeginntFuerBeschuldigten (verfahrenshandlungNachParagraph58Abs3Z2StGBGegenIhnGerichtet : Wertung) : Ausgang :=
  vonWertungHinreichend verfahrenshandlungNachParagraph58Abs3Z2StGBGegenIhnGerichtet

/-! ## Abs 1 und Abs 5: Höchstdauer und Verlängerung -/

/-- Das Ende der Höchstdauer des Ermittlungsverfahrens nach Abs 1: zwei Jahre ab dem Beginn (`Datum.plusJahre`, Tag mit gleicher Zahl, sonst letzter Tag des Monats), um die nicht eingerechneten Tage (Abs 7) später. Der Beginn ist ein Kalendertag (`Datum.gueltig`).
    Ob das Ende wie bei einer Frist nach § 84 Abs 1 Z 5 auf einen freien Tag verschoben wird, sagt der Text nicht; das Modell verschiebt nicht (Dauer, keine Frist zur Vornahme einer Handlung). -/
def hoechstdauerEnde (beginn : { d : Datum // d.gueltig = true }) (n : Dauerabzug) : Nat := (beginn.val.plusJahre 2).toTag + nichteingerechneteTage n

/-- § 108 Abs 1: Die Dauer des Ermittlungsverfahrens darf „grundsätzlich“ zwei Jahre nicht übersteigen. Ist die Höchstdauer überschritten und nicht nach Abs 5 durch das Gericht verlängert, ist die weitere Dauer `ausgeschlossen`; sonst sagt der Absatz nichts (`nichtGeregelt`).
    Überschritten ist sie, wenn `heute` nach dem Ende liegt (`hoechstdauerEnde`).
    * @key p108/abs1 -/
def fortdauerOhneVerlaengerung (beginn : { d : Datum // d.gueltig = true }) (n : Dauerabzug) (heute : Tag) (verlaengertDurchGericht : Bool) : Ausgang :=
  if hoechstdauerEnde beginn n < heute && !verlaengertDurchGericht then .ausgeschlossen else .nichtGeregelt

/-- Was das Gericht nach Überschreitung der Höchstdauer ausspricht (Abs 5 Satz 1): die Verlängerung, die Feststellung einer der Staatsanwaltschaft anzulastenden Verletzung des Beschleunigungsgebots oder etwas anderes. -/
inductive Einstellungsausspruch where
  | verlaengerungDerHoechstdauer
  | verletzungDesBeschleunigungsgebots
  | anderes
  deriving DecidableEq, Repr

/-- § 108 Abs 5 Satz 1 erster Teil: Wurde die Höchstdauer überschritten, so hat das Gericht, „soweit es nicht nach Abs 2 und Abs 4 erster und zweiter Satz vorgeht“, auszusprechen, dass sich die Höchstdauer verlängert, sowie ob eine der Staatsanwaltschaft anzulastende Verletzung des Beschleunigungsgebots vorliegt (`besteht` für beide Aussprüche).
    Geht das Gericht nach Abs 2 (Einstellung) oder Abs 4 Satz 1 und 2 (Zurückweisung, Entscheidung in der Sache) vor, besteht die Pflicht nicht (`ausgeschlossen`, „soweit nicht“); ist die Höchstdauer nicht überschritten oder ist der Einstellungsausspruch ein anderer, sagt der Satz nichts (`nichtGeregelt`).
    * @key p108/abs5/satz1 -/
def auszusprechen (a : Einstellungsausspruch) (hoechstdauerUeberschritten gerichtGehtNachAbs2OderAbs4Vor : Bool) : Ausgang :=
  match a with
  | .anderes => .nichtGeregelt
  | .verlaengerungDerHoechstdauer | .verletzungDesBeschleunigungsgebots =>
    if !hoechstdauerUeberschritten then .nichtGeregelt else if gerichtGehtNachAbs2OderAbs4Vor then .ausgeschlossen else .besteht

/-- § 108 Abs 5 Satz 1 zweiter Teil: Die Höchstdauer verlängert sich „um bis zu zwei Jahre ab dem Zeitpunkt der Beschlussfassung“: bis 24 Monate sind zulässig (`besteht`), mehr ist `ausgeschlossen`.
    * @key p108/abs5/satz1 -/
def verlaengerungZulaessig (monate : Nat) : Ausgang := if monate ≤ 24 then .besteht else .ausgeschlossen

/-- Das Ende der verlängerten Höchstdauer (Abs 5 Satz 1): `monate` ab dem Tag der Beschlussfassung (`Datum.plusMonate`), um die nicht eingerechneten Tage (Abs 7 Satz 3: „Fristen nach Abs 1 und Abs 5 erster Satz“) später. -/
def verlaengertesHoechstdauerEnde (beschluss : { d : Datum // d.gueltig = true }) (monate : Nat) (n : Dauerabzug) : Nat := (beschluss.val.plusMonate monate).toTag + nichteingerechneteTage n

/-- § 108 Abs 5 Satz 2: § 105 Abs 2 gilt „sinngemäß“: Das Gericht kann zur Entscheidung weitere Ermittlungen durch die Kriminalpolizei anordnen oder von Amts wegen vornehmen, soweit erforderlich. Der Verweis wird über `GerichtErmittlungsverfahren.weitereErmittlungenDesGerichts` gerechnet (Brücke).
    * @key p108/abs5/satz2 -/
theorem bruecke_weitere_ermittlungen :
    weitereErmittlungenDesGerichts .ja = .besteht ∧ weitereErmittlungenDesGerichts .nein = .ausgeschlossen ∧ weitereErmittlungenDesGerichts .offen = .offen := by
  decide

/-- Beispiele zur Höchstdauer: Beginn 10. März 2026, Ende nach zwei Jahren am 10. März 2028; mit 30 nicht eingerechneten Tagen (je 10 für Verfahren nach § 112, ausländische Erledigung und Unterbrechung) 30 Tage später; überschritten ist die Höchstdauer erst nach dem Ende; ohne Verlängerung ist die weitere Dauer ausgeschlossen, mit Verlängerung nicht geregelt; die Verlängerung bis zu 24 Monaten; die Aussprüche nur bei Überschreitung und wenn das Gericht nicht nach Abs 2 oder Abs 4 vorgeht. -/
theorem ermittlungshoechstdauer_beispiele :
    hoechstdauerEnde ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ = tagNr 2028 3 10 ∧
    hoechstdauerEnde ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨10, 10, 10⟩ = tagNr 2028 3 10 + 30 ∧
    hoechstdauerEnde ⟨⟨2024, 2, 29⟩, by decide⟩ ⟨0, 0, 0⟩ = tagNr 2026 2 28 ∧
    fortdauerOhneVerlaengerung ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) false = .ausgeschlossen ∧
    fortdauerOhneVerlaengerung ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 10) false = .nichtGeregelt ∧
    fortdauerOhneVerlaengerung ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨0, 0, 0⟩ (tagNr 2028 3 11) true = .nichtGeregelt ∧
    fortdauerOhneVerlaengerung ⟨⟨2026, 3, 10⟩, by decide⟩ ⟨10, 10, 10⟩ (tagNr 2028 3 11) false = .nichtGeregelt ∧
    verlaengerungZulaessig 24 = .besteht ∧ verlaengerungZulaessig 25 = .ausgeschlossen ∧ verlaengerungZulaessig 0 = .besteht ∧
    verlaengertesHoechstdauerEnde ⟨⟨2028, 4, 5⟩, by decide⟩ 24 ⟨0, 0, 0⟩ = tagNr 2030 4 5 ∧
    verlaengertesHoechstdauerEnde ⟨⟨2028, 4, 5⟩, by decide⟩ 12 ⟨5, 0, 0⟩ = tagNr 2029 4 5 + 5 ∧
    auszusprechen .verlaengerungDerHoechstdauer true false = .besteht ∧ auszusprechen .verletzungDesBeschleunigungsgebots true false = .besteht ∧
    auszusprechen .verlaengerungDerHoechstdauer true true = .ausgeschlossen ∧ auszusprechen .verlaengerungDerHoechstdauer false false = .nichtGeregelt ∧
    auszusprechen .anderes true false = .nichtGeregelt ∧
    fristBeginntFuerBeschuldigten .ja = .besteht ∧ fristBeginntFuerBeschuldigten .nein = .nichtGeregelt ∧ fristBeginntFuerBeschuldigten .offen = .offen ∧
    nichteingerechneteTage ⟨1, 2, 3⟩ = 6 := by
  decide +kernel

/-! ## Abs 2: Voraussetzungen der Einstellung -/

/-- § 108 Abs 2 Satz 1 mit Z 1: Das Gericht hat das Ermittlungsverfahren auf Antrag des Beschuldigten einzustellen, wenn auf Grund der Anzeige oder der vorliegenden Ermittlungsergebnisse „feststeht“, dass die Tat nicht mit gerichtlicher Strafe bedroht oder die weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig ist.
    Steht es fest (`ja`), besteht die Pflicht (`besteht`); ist es nicht der Fall, sagt die Ziffer nichts (`nichtGeregelt`; ohne „nur“ keine Aussage über andere Fälle, Z 2 und Abs 4 Satz 4 sind gesondert gerechnet); ein feststehendes `ja` schlägt `offen`.
    * @key p108/abs2/satz1
    * @key p108/abs2/z1 -/
def einstellungNachZ1 (taetNichtMitGerichtlicherStrafeBedrohtOderVerfolgungRechtlichUnzulaessig : Wertung) : Ausgang :=
  vonWertungHinreichend taetNichtMitGerichtlicherStrafeBedrohtOderVerfolgungRechtlichUnzulaessig

/-- § 108 Abs 2 Z 2: Der bestehende Tatverdacht rechtfertigt „nach Dringlichkeit und Gewicht sowie im Hinblick auf die bisherige Dauer und den Umfang des Ermittlungsverfahrens“ dessen Fortsetzung nicht und von einer weiteren Klärung des Sachverhalts ist eine Intensivierung des Verdachts nicht zu erwarten: beides zugleich (Kleene-`und`).
    Das OLG Graz verlangt, dass die Staatsanwaltschaft gegenüber dem Gericht die erwartete Klärung konkretisiert (RG0000097, siehe `erwartungDarzulegen`). -/
def z2Voraussetzung (tatverdachtRechtfertigtFortsetzungNicht intensivierungNichtZuErwarten : Wertung) : Wertung :=
  Wertung.und tatverdachtRechtfertigtFortsetzungNicht intensivierungNichtZuErwarten

/-- § 108 Abs 2 Satz 1 mit Z 2: Das Gericht hat das Ermittlungsverfahren einzustellen, wenn die Voraussetzung nach Z 2 vorliegt (`z2Voraussetzung`): `ja` ergibt die Pflicht (`besteht`), sonst sagt die Ziffer nichts (`nichtGeregelt`); ein feststehendes `nein` einer der beiden Voraussetzungen ergibt `nichtGeregelt` vor `offen`.
    * @key p108/abs2/z2 -/
def einstellungNachZ2 (z2 : Wertung) : Ausgang := vonWertungHinreichend z2

/-- RG0000097 (OLG Graz) zu Abs 2 Z 2: Die Staatsanwaltschaft hat dem Gericht gegenüber darzulegen, was aus den Ergebnissen des weiteren Ermittlungsverfahrens noch an konkret Relevantem für die Aufklärung erwartet wird, wenn über einen Antrag nach Z 2 zu entscheiden ist und die Erwartung nicht offenkundig ist:
    beides zusammen ergibt die Pflicht (`besteht`), sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Rechtsprechung zu Abs 2 Z 2, ohne eigene Gesetzesstelle. -/
def erwartungDarzulegen (antragNachZ2 erwartungOffenkundig : Bool) : Ausgang :=
  if antragNachZ2 && !erwartungOffenkundig then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2: Steht es fest, dass die Tat nicht strafbar ist, ist einzustellen; sonst nichts geregelt; Z 2 nur bei beiden Voraussetzungen; die Darlegungspflicht der Staatsanwaltschaft nur bei Antrag nach Z 2 und nicht offenkundiger Erwartung. -/
theorem einstellung_voraussetzungen_beispiele :
    einstellungNachZ1 .ja = .besteht ∧ einstellungNachZ1 .nein = .nichtGeregelt ∧ einstellungNachZ1 .offen = .offen ∧
    z2Voraussetzung .ja .ja = .ja ∧ z2Voraussetzung .ja .nein = .nein ∧ z2Voraussetzung .nein .offen = .nein ∧ z2Voraussetzung .ja .offen = .offen ∧
    einstellungNachZ2 (z2Voraussetzung .ja .ja) = .besteht ∧ einstellungNachZ2 (z2Voraussetzung .ja .nein) = .nichtGeregelt ∧ einstellungNachZ2 (z2Voraussetzung .ja .offen) = .offen ∧
    erwartungDarzulegen true false = .besteht ∧ erwartungDarzulegen true true = .nichtGeregelt ∧ erwartungDarzulegen false false = .nichtGeregelt := by
  decide

/-! ## Abs 3: Verfahren bei der Staatsanwaltschaft -/

/-- § 108 Abs 3 Satz 1 erster Teil: Der Antrag ist bei der Staatsanwaltschaft einzubringen: Bei ihr eingebracht, besteht der Weg (`besteht`); bei einer anderen Stelle sagt der Satz nichts über die Folge (`nichtGeregelt`).
    * @key p108/abs3/satz1 -/
def antragEinbringungsstelle (e : Stelle) : Ausgang :=
  match e with
  | .staatsanwaltschaft => .besteht
  | _ => .nichtGeregelt

/-- § 108 Abs 3 Satz 1 zweiter Teil: Der Antrag kann sich auch auf die Einstellung „wegen einzelner Straftaten“ beziehen: Der Antrag erfasst mindestens eine und höchstens so viele Straftaten, wie das Verfahren betrifft (`besteht`); eine größere Zahl ist `ausgeschlossen`; null Straftaten ergeben keinen Antrag (`nichtGeregelt`).
    * @key p108/abs3/satz1 -/
def antragsumfang (straftatenImVerfahren straftatenImAntrag : Nat) : Ausgang :=
  if straftatenImAntrag = 0 then .nichtGeregelt else if straftatenImAntrag ≤ straftatenImVerfahren then .besteht else .ausgeschlossen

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

/-- § 108 Abs 3 Satz 4 und Abs 4 Satz 2: Bezieht sich der Antrag auf mehrere Straftaten, kann ihn die Staatsanwaltschaft „teils auf die eine, teils auf die andere Art“ (Einstellung oder Weiterleitung) und das Gericht „teils mit Abweisung und teils mit Einstellung“ erledigen. Von `straftaten` Straftaten sind `aufDieEineArt` auf die eine und `aufDieAndereArt` auf die andere Art erledigt:
    Betrifft das alle, ist die Erledigung vollständig (`besteht`, auch wenn nur eine Art vorkommt); bleibt ein Rest, sagt der Satz nichts (`nichtGeregelt`); mehr Straftaten als der Antrag enthält sind `ausgeschlossen`.
    * @key p108/abs3/satz4
    * @key p108/abs4/satz2 -/
def teilerledigung (straftaten aufDieEineArt aufDieAndereArt : Nat) : Ausgang :=
  if straftaten < aufDieEineArt + aufDieAndereArt then .ausgeschlossen
  else if aufDieEineArt + aufDieAndereArt = straftaten && 0 < straftaten then .besteht else .nichtGeregelt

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

/-- § 108 Abs 3 Satz 7: § 106 Abs 5 letzter Satz gilt „sinngemäß“: Das Gericht stellt die Stellungnahmen der Staatsanwaltschaft dem Beschuldigten zur Äußerung binnen einer festzusetzenden, sieben Tage nicht übersteigenden Frist zu. Die sinngemäße Geltung rechnet `EinspruchRechtsverletzung.aeusserungsfristZulaessig` (Brücke).
    * @key p108/abs3/satz7 -/
theorem bruecke_aeusserungsfrist :
    aeusserungsfristZulaessig 7 = .besteht ∧ aeusserungsfristZulaessig 8 = .ausgeschlossen := by
  decide

/-- Beispiele zu Abs 3: Die Staatsanwaltschaft als Einbringungsstelle; der Umfang bis zur Zahl der Straftaten; die Frist vier Wochen ab Einlangen am Montag, dem 2. November 2026, endet am Montag, dem 30. November 2026, im ersten Monat sechs Wochen (Montag, 14. Dezember 2026);
    erster Monat ab Beginn am 15. Oktober 2026 bis 16. November 2026 (Montag, da der 15. November ein Sonntag ist); die teilweise Erledigung; die Mängel der Stellungnahme. -/
theorem antrag_abs3_beispiele :
    antragEinbringungsstelle .staatsanwaltschaft = .besteht ∧ antragEinbringungsstelle .gericht = .nichtGeregelt ∧
    antragsumfang 3 1 = .besteht ∧ antragsumfang 3 3 = .besteht ∧ antragsumfang 3 4 = .ausgeschlossen ∧ antragsumfang 3 0 = .nichtGeregelt ∧
    imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 12⟩, by decide⟩ (tagNr 2026 11 12) = true ∧ imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 12⟩, by decide⟩ (tagNr 2026 11 13) = false ∧
    imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 15⟩, by decide⟩ (tagNr 2026 11 16) = true ∧ imErstenMonat (argKalender .offen) ⟨⟨2026, 10, 15⟩, by decide⟩ (tagNr 2026 11 17) = false ∧
    erledigungsfristEnde (argKalender .offen) (tagNr 2026 11 2) false = tagNr 2026 11 30 ∧ erledigungsfristEnde (argKalender .offen) (tagNr 2026 11 2) true = tagNr 2026 12 14 ∧
    weiterleitungRechtzeitig (argKalender .offen) (tagNr 2026 11 2) (tagNr 2026 11 30) false = .besteht ∧ weiterleitungRechtzeitig (argKalender .offen) (tagNr 2026 11 2) (tagNr 2026 12 1) false = .ausgeschlossen ∧
    weiterleitungRechtzeitig (argKalender .offen) (tagNr 2026 11 2) (tagNr 2026 12 1) true = .besteht ∧
    teilerledigung 1 1 0 = .besteht ∧ teilerledigung 0 0 0 = .nichtGeregelt ∧ teilerledigung 3 2 1 = .besteht ∧ teilerledigung 3 3 0 = .besteht ∧ teilerledigung 3 1 1 = .nichtGeregelt ∧ teilerledigung 3 2 2 = .ausgeschlossen ∧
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
