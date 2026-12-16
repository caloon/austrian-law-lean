import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VwGG.Eingabengebuehr

/-!
# Aufwandersatz bei mehreren Erkenntnissen und mehreren Revisionswerbern (§§ 52, 53 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 52 (`NOR40148088`), § 53 (`NOR40148089`).

Zitate:
* **§ 52 VwGG:**
  * § 52 Abs 1: „Haben ein oder mehrere Revisionswerber in einer Revision mehrere Erkenntnisse oder Beschlüsse angefochten, ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie wenn jedes der Erkenntnisse bzw. jeder der Beschlüsse in einer gesonderten Revision angefochten worden wäre.“
  * § 52 Abs 2 Satz 1: „Für Verhandlungen, die im Fall des Abs. 1 am selben Tag oder an unmittelbar aufeinander folgenden Tagen stattgefunden haben, sind einer Partei Fahrtkosten so zu ersetzen, wie wenn nur eine Verhandlung stattgefunden hätte.“
  * § 52 Abs 2 Satz 2: „Aufenthaltskosten sind einer Partei für denselben Zeitraum nur einmal, der Verhandlungsaufwand ist einer Partei für jede mündliche Verhandlung zu ersetzen.“
  * § 52 Abs 2 Satz 3: „Kommissionsgebühren, die Eingabengebühr gemäß § 24a und Barauslagen sind einer Partei in dem Ausmaß zu ersetzen, in dem sie von ihr tatsächlich entrichtet worden sind.“
  * § 52 Abs 3: „Haben in den Fällen des Abs. 2 erster Satz für die Fahrtkosten einer Partei gemäß § 47 Abs. 5 mehrere Rechtsträger aufzukommen, sind sie von diesen Rechtsträgern zu gleichen Teilen zu tragen.“
* **§ 53 VwGG:**
  * § 53 Abs 1 Satz 1: „Haben mehrere Revisionswerber ein Erkenntnis oder einen Beschluss gemeinsam in einer Revision angefochten, ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie wenn die Revision nur von dem in der Revision erstangeführten Revisionswerber eingebracht worden wäre.“
  * § 53 Abs 1 Satz 2: „Der Aufwandersatz ist an diesen Revisionswerber zu zahlen.“
  * § 53 Abs 1 Satz 3: „Die Zahlung hat gegenüber allen Revisionswerbern, die auf Aufwandersatz Anspruch haben, schuldbefreiende Wirkung.“
  * § 53 Abs 1 Satz 4: „Welche Ansprüche diese Revisionswerber untereinander haben, ist nach den Bestimmungen des bürgerlichen Rechts zu beurteilen.“
  * § 53 Abs 1 Satz 5: „Aufwandersatz haben die Revisionswerber zu gleichen Teilen zu leisten.“
  * § 53 Abs 2 Satz 1: „Haben mehrere Revisionswerber ein Erkenntnis oder einen Beschluss in getrennten Revisionen angefochten und sind diese Revisionen durch denselben Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) eingebracht worden, ist Abs. 1 sinngemäß anzuwenden.“
  * § 53 Abs 2 Satz 2: „An die Stelle des erstangeführten Revisionswerbers tritt in diesem Fall der Revisionswerber, dessen Revision die niedrigste Geschäftszahl des Verwaltungsgerichtshofes trägt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer je Paragraph (VwGH: § 52 115 Treffer, § 53 117 Treffer; mehr als zehn: nur die ersten zehn gesichtet, VfGH nicht abgefragt). Der einzige OGH-Treffer zu § 52 und § 53 (RS0106806, Kosten der Vertretung im Amtshaftungsverfahren vor dem UVS) betrifft nicht diese Bestimmungen und wurde nicht übernommen. Im Modell:
* **§ 52 Abs 1, VwGH Ra 2026/03/0022, 9. 10. 2026** (`ECLI:AT:VWGH:2026:RA2026030022.L02`, Stammrechtssatz Ra 2015/02/0070): »Wesentlich sind vielmehr die behördlichen Feststellungen über das angefochtene Verwaltungsgeschehen, an Hand derer zu beurteilen ist, wie viele sachlich und zeitlich trenn- und unterscheidbare Akte, die einer isolierten Betrachtung zugänglich sind, vorliegen« (Zahl der Akte bei einer Maßnahmenbeschwerde). Im Modell ist die Liste der angefochtenen Erkenntnisse oder Akte eine Eingabe; wie sie zu zählen ist, entscheidet das Modell nicht.
* **§ 52 Abs 1, VwGH Ra 2024/01/0289, 22. 10. 2024** (`ECLI:AT:VWGH:2024:RA2024010289.L03`): »Es besteht ein Anspruch des (erfolgreichen) Beschwerdeführers auf mehrfachen Schriftsatzaufwand selbst für den Fall, dass sich eine Maßnahmenbeschwerde (eines Beschwerdeführers) gegen mehrere Verwaltungsakte richtet.« Im Modell `schriftsatzaufwand`: der Pauschalbetrag wird je erfolgreich angefochtenem Erkenntnis oder Akt ersetzt.
* **§ 52 Abs 2 Satz 2, VwGH Ra 2024/01/0289, 22. 10. 2024** (`ECLI:AT:VWGH:2024:RA2024010289.L02`): »Es entspricht dem Wesen der Pauschalierung des Verhandlungsaufwandes, dass es [bloß] auf die Dauer der Verhandlung und auf die Zahl der Verhandlungstermine nicht ankommt.« Das Modell zählt den Verhandlungsaufwand dennoch je mündliche Verhandlung, wie es der Wortlaut des Satzes 2 sagt (`verhandlungseinheiten`); dieser Rechtssatz steht in einem Spannungsverhältnis dazu (siehe Spannungen).
* **§ 52 Abs 1, VwGH Fr 2024/02/0009, 22. 10. 2024** (`ECLI:AT:VWGH:2024:FR2024020009.F02`): »Da Säumnis in Bezug auf mehrere trennbare Absprüche geltend gemacht wurde, ist § 52 Abs. 1 VwGG sinngemäß anzuwenden und gebührt die Eingabengebühr entsprechend mehrfach« (Fristsetzungsantrag; die Zählung der Eingabengebühr steht in `AustrianLawLean.VwGG.Eingabengebuehr`).
* **§ 53 Abs 1, VwGH Ra 2025/04/0236, 30. 9. 2026** (`ECLI:AT:VWGH:2026:RA2025040236.L03`, Stammrechtssatz Ra 2014/17/0025): »Diese Bestimmung gilt jedoch nur für den Fall, dass die Revisionen aller Revisionswerber dasselbe Schicksal teilen. Trifft dies nicht zu, so sind die Revisionen der einzelnen Revisionswerber, auch wenn sie in einem Schriftsatz enthalten sind, hinsichtlich der Aufwandersatzpflicht gesondert zu behandeln« (Eingabe „gleiches Schicksal“ von `abs1`).
* **§ 53 Abs 1 Satz 5, VwGH Ro 2024/02/0010, 11. 12. 2025** (`ECLI:AT:VWGH:2025:RO2024020010.J12`, Stammrechtssatz Ro 2022/04/0011): »Haben mehrere Revisionswerber in einer Revision dieselbe Entscheidung angefochten, so haben sie im Falle der Kostenersatzpflicht die Aufwendungen der obsiegenden mitbeteiligten Partei zu gleichen Anteilen zu ersetzen« (gleiche Anteile: `teilen`).
* **§ 53 Abs 1, VwGH Ra 2025/06/0054, 8. 6. 2026** (`ECLI:AT:VWGH:2026:RA2025060054.L04`, Stammrechtssatz Ro 2015/21/0043): »Der Ersatz eines Streitgenossenzuschlages ist in den §§ 47 ff VwGG, insbesondere § 53 Abs. 1 VwGG und der VwGH-Aufwandersatzverordnung 2014 nicht vorgesehen.« Im Modell kein Zuschlag je weiterem Revisionswerber (`schriftsatzaufwand_ohne_zuschlag`).
* **§ 53 Abs 2, VwGH Ro 2021/22/0014, 24. 8. 2023** (`ECLI:AT:VWGH:2023:RO2021220014.J08`, Stammrechtssatz Ro 2014/07/0025): »Liegt ein Fall des § 53 Abs. 2 VwGG vor, ist Aufwandersatz nur einmal zuzuerkennen« (Ausgang `Zahlung.an`).
* **§ 53 Abs 1 und 2, VwGH Ra 2023/16/0049, 29. 2. 2024** (`ECLI:AT:VWGH:2024:RA2023160049.L02`): »§ 53 Abs. 1 und 2 VwGG gelten ebenso für einen Aufwandersatz der vor dem VwG belangten Behörde (§ 21 Abs. 1 Z 2 VwGG) und allfälliger Mitbeteiligter« (das Modell kennt nur Revisionswerber als Anspruchsberechtigte; die Regeln gelten sinngemäß auch für die anderen Parteien).
* **§ 53 Abs 2, VwGH Fr 2026/04/0025, 6. 11. 2026** (`ECLI:AT:VWGH:2026:FR2026040025.F01`, miterledigt Fr 2026/04/0026 bis 0028): »Der Aufwandersatz (für den Schriftsatzaufwand) war daher in sinngemäßer Anwendung des § 53 Abs. 2 VwGG nur der Erstantragstellerin zuzusprechen, weil deren Fristsetzungsantrag die niedrigere Geschäftszahl trägt« (`niedrigste`); dieselbe Entscheidung sagt, die Gebühr nach § 24a sei allen Antragstellern zuzusprechen (`gebuehrErsatz`).

## Spannungen

### Der Verhandlungsaufwand wird nach dem Wortlaut je Verhandlung ersetzt, nach einem Rechtssatz kommt es auf die Zahl der Termine nicht an
**Art:** Gerichte

**Wortlaut:** § 52 Abs 2 Satz 2: „Aufenthaltskosten sind einer Partei für denselben Zeitraum nur einmal, der Verhandlungsaufwand ist einer Partei für jede mündliche Verhandlung zu ersetzen.“ (`NOR40148088`)

**Rechtsprechung:** VwGH Ra 2024/01/0289, 22. 10. 2024 (`ECLI:AT:VWGH:2024:RA2024010289.L02`): »Es entspricht dem Wesen der Pauschalierung des Verhandlungsaufwandes, dass es [bloß] auf die Dauer der Verhandlung und auf die Zahl der Verhandlungstermine nicht ankommt.«

**Modell:** Die beiden Aussagen müssen sich nicht widersprechen: Der Rechtssatz steht in einem Verfahren nach § 35 VwGVG und sagt etwas über den Pauschalbetrag je Verhandlung, nicht über die Zahl der Verhandlungen, für die er zusteht. Das Modell zählt die Verhandlungen (`verhandlungseinheiten`) und lässt den Betrag je Verhandlung außerhalb. Das Modell führt die Verhandlungen als Liste der Verhandlungstage, je Eintrag eine Verhandlung (Lesart); eine Verhandlung, die sich über mehrere Termine erstreckt, ist damit nicht ausdrückbar und würde nach dem Rechtssatz nur einmal zählen (Eingabe: ein Eintrag je Verhandlung). Ob zwei Verhandlungen am selben Tag zwei Pauschalbeträge auslösen, sagt der Rechtssatz nicht ausdrücklich; der Wortlaut sagt „jede mündliche Verhandlung“; das Beispiel `verhandlungseinheiten_gleicher_tag` zeigt nur diese Lesart.

### Mehrere Revisionswerber in einer Revision: der Wortlaut kennt keine Einschränkung auf gleiches Schicksal
**Art:** Einschränkung

**Wortlaut:** § 53 Abs 1 Satz 1: „Haben mehrere Revisionswerber ein Erkenntnis oder einen Beschluss gemeinsam in einer Revision angefochten, ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie wenn die Revision nur von dem in der Revision erstangeführten Revisionswerber eingebracht worden wäre.“ (`NOR40148089`)

**Rechtsprechung:** VwGH Ra 2025/04/0236, 30. 9. 2026 (`ECLI:AT:VWGH:2026:RA2025040236.L03`): »Diese Bestimmung gilt jedoch nur für den Fall, dass die Revisionen aller Revisionswerber dasselbe Schicksal teilen.«

**Modell:** Das Modell folgt dem Rechtssatz: `abs1` unterscheidet danach, ob das Schicksal gleich ist; ohne gleiches Schicksal liefert es `Zahlung.gesondert`. `abs1_ohne_gleiches_schicksal_gesondert` zeigt den Unterschied zum bloßen Wortlaut an einem Beispiel.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 52 Abs 2 Satz 1: „am selben Tag oder an unmittelbar aufeinander folgenden Tagen“: Ob drei aufeinander folgende Tage (1., 2., 3.) eine einzige Gruppe bilden, wenn der erste und der dritte Tag nicht unmittelbar aufeinander folgen, sagt der Text nicht. Das Modell bildet Ketten (`fahrtkosteneinheiten`, `fahrtkosten_kette`); eine Lesart, die nur Paare zusammenfasst, ist nicht modelliert.
* § 52 Abs 3 und § 53 Abs 1 Satz 5: „zu gleichen Teilen“ lässt einen Rest bei der Teilung in Cent offen; das Modell weist ihn gesondert aus (`Teilung.rest`) und entscheidet nicht, wer ihn trägt (`teilen_rest_offen`).
* § 53 Abs 2 Satz 2: „die niedrigste Geschäftszahl“ sagt nichts über die Reihenfolge, wenn die Geschäftszahlen in der Abteilung verschieden sind (etwa „Ra 2021/17/0026“ und „Ra 2021/18/0001“). Das Modell ordnet nach Jahr, Abteilung, laufender Nummer (`Revision.schluessel`, Annahme).
* § 53 Abs 2 Satz 1 nennt „denselben Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer)“; das Modell nimmt die Tatsache als Eingabe von `abs2`.

## Befunde

* **Je Erkenntnis eine Frage, je Erfolg ein Pauschalbetrag (`schriftsatzaufwand`, `schriftsatzaufwand_zaehlt_erfolge`):** Bei mehreren angefochtenen Erkenntnissen zählt nur, wie viele aufgehoben oder in der Sache selbst entschieden wurden (§ 47 Abs 2 Z 1); die übrigen lösen keinen Pauschalbetrag aus.
* **Fahrtkosten je Fahrtgruppe, Aufenthalt je Tag, Verhandlungsaufwand je Verhandlung (`fahrtkosten_kette`, `aufenthaltseinheiten_doppelt`, `verhandlungseinheiten_gleicher_tag`):** Drei Verhandlungstage hintereinander sind eine Gruppe für die Fahrtkosten, aber drei Tage für die Aufenthaltskosten und drei Verhandlungsaufwände.
* **Eingabengebühr, Kommissionsgebühren und Barauslagen nur im entrichteten Ausmaß (`gebuehrErsatz`, `ersatz_hoechstens_entrichtet`):** Wer wegen Befreiung nichts entrichtet hat, bekommt nichts ersetzt (`gebuehrErsatz_befreit`).
* **Gleiche Teile mit Rest (`teilen_summe`):** Der Rest der Division in Cent ist kleiner als die Zahl der Teilnehmer; wer ihn trägt, sagt das Gesetz nicht.
* **Zahlung an den Erstangeführten befreit gegenüber allen (`schuldbefreit`):** Nur wenn nach Abs 1 oder Abs 2 an eine bestimmte Person gezahlt wird; bei gesonderter Behandlung gibt es keine solche Wirkung.

**Annahmen:**
* Geld in ganzen Cent; die Pauschalbeträge der Verordnung nach § 49 Abs 1 (VwGH-Aufwandersatzverordnung 2014) sind Eingaben, nicht im Code festgeschrieben.
* Tage als Tageszahlen (`Datum.toTag`), alle Verhandlungstage derselben Partei; Verhandlungen im Fall des Abs 1 sind alle Verhandlungen über die mehreren angefochtenen Erkenntnisse.
* Geschäftszahlen als Jahr, Abteilung und laufende Nummer (jeweils unter einer Million).

## Nicht modelliert

* **Zählung der angefochtenen Akte nach Ra 2026/03/0022:** eine Tat- und Wertungsfrage des Einzelfalls; das Modell nimmt die Zahl als gegeben.
* **Tarif der Fahrt- und Aufenthaltskosten (§ 49 Abs 3 und 4):** nur die Zahl der Einheiten, nicht ihr Betrag.
* **Rechtsträger nach § 47 Abs 5:** wer zahlt, ist hier nur als Zahl der Rechtsträger (`teilen`) vorhanden.
* @nicht-modelliert p53/abs1/satz4: Verweis auf das bürgerliche Recht für die Ansprüche der Revisionswerber untereinander; das Gesetz enthält keine eigene Regel, die hier eine Rechenvorschrift wäre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53 VwGG (Aufwandersatz: Schriftsatz-, Fahrt-, Aufenthalts- und Verhandlungsaufwand, Gebührenersatz; mehrere Revisionswerber und Parteien, Teilung, niedrigste Geschäftszahl), VwGH Ra 2026/03/0022, Ra 2024/01/0289, Ra 2025/04/0236 | `teilen_beispiele`, `fahrtkosten_kette`, `ersatz_hoechstens_entrichtet`, `teilen_summe`, `niedrigste_le`

namespace AustrianLawLean.VwGG.AufwandersatzMehrere

open AustrianLawLean.Grundlagen

/-! ## § 52: mehrere Erkenntnisse in einer Revision -/

/-- Die gesondert zu beurteilenden Aufwandersatzfragen bei mehreren in einer Revision angefochtenen Erkenntnissen oder
Beschlüssen: Jedes Erkenntnis und jeder Beschluss zählt, als wäre es in einer gesonderten Revision angefochten worden. Der
Eintrag ist, ob das jeweilige Erkenntnis aufgehoben oder in der Sache selbst entschieden wurde (§ 47 Abs 2 Z 1).
@key p52/abs1 -/
def aufwandersatzfragen (erfolge : List Bool) : Nat := erfolge.length

/-- Der Schriftsatzaufwand in Cent bei einem Pauschalbetrag `pauschale` je Revision: je erfolgreich angefochtenem Erkenntnis
einmal (§ 52 Abs 1 mit § 47 Abs 2 Z 1; Ra 2024/01/0289). Ein Zuschlag je weiterem Revisionswerber ist nicht vorgesehen
(Ra 2025/06/0054).
@key p52/abs1 -/
def schriftsatzaufwand (pauschale : Nat) (erfolge : List Bool) : Nat :=
  pauschale * (erfolge.filter id).length

/-- Die Zahl der Fahrtkosteneinheiten für Verhandlungen an den Tagen `tage` (Tageszahlen, auch doppelt möglich): Verhandlungen
am selben Tag oder an unmittelbar aufeinander folgenden Tagen zählen als eine Verhandlung; gezählt werden die Anfänge der
Ketten aufeinander folgender Tage (Annahme zur Kette siehe Spannungen).
@key p52/abs2/satz1 -/
def fahrtkosteneinheiten (tage : List Nat) : Nat :=
  (tage.eraseDups.filter (fun d => !(tage.any (fun e => e + 1 == d)))).length

/-- Die Zahl der Tage, für die Aufenthaltskosten zu ersetzen sind: ein Aufenthaltstag zählt einmal, auch wenn er in mehrere
Verhandlungen fällt.
@key p52/abs2/satz2 -/
def aufenthaltseinheiten (tage : List Nat) : Nat := tage.eraseDups.length

/-- Die Zahl der Verhandlungsaufwände: für jede mündliche Verhandlung einer; die Eingabe führt je Verhandlung einen Eintrag (Lesart,
siehe Spannungen).
@key p52/abs2/satz2 -/
def verhandlungseinheiten (tage : List Nat) : Nat := tage.length

/-- Der Ersatz von Eingabengebühr nach § 24a in Cent: genau das tatsächlich Entrichtete (`Eingabengebuehr.entrichtet`, in ganzen
Euro, daher mal 100).
@key p52/abs2/satz3 -/
def gebuehrErsatz (a : AustrianLawLean.VwGG.Eingabengebuehr.Ausgang) : Nat :=
  AustrianLawLean.VwGG.Eingabengebuehr.entrichtet a * 100

/-- Der Ersatz von Kommissionsgebühren und Barauslagen in Cent: höchstens im tatsächlich entrichteten Ausmaß, und nur im
beantragten (§ 59 Abs 1: Aufwandersatz nur auf Antrag).
@key p52/abs2/satz3 -/
def ersatzEntrichtet (entrichtet beantragt : Nat) : Nat := min entrichtet beantragt

/-- Eine gleiche Teilung in Cent: der Teil je Teilnehmer und der nicht aufgehende Rest. -/
structure Teilung where
  /-- Der gleiche Teil je Rechtsträger oder Revisionswerber. -/
  teil : Nat
  /-- Der Rest, den das Gesetz keinem zuweist. -/
  rest : Nat
  deriving DecidableEq, Repr

/-- „Zu gleichen Teilen“ unter `n` Teilnehmern: `none`, wenn weniger als zwei beteiligt sind (die Vorschrift greift erst bei
mehreren). Der Rest ist nicht geregelt.
@key p52/abs3
@key p53/abs1/satz5 -/
def teilen (betrag n : Nat) : Option Teilung :=
  if n < 2 then none else some ⟨betrag / n, betrag % n⟩

/-! ## § 53: mehrere Revisionswerber -/

/-- Ein Revisionswerber mit Kennung und der Geschäftszahl seiner Revision (Jahr, Abteilung, laufende Nummer). -/
structure Revision where
  /-- Kennung des Revisionswerbers. -/
  rw : Nat
  /-- Jahr der Geschäftszahl. -/
  jahr : Nat
  /-- Abteilung der Geschäftszahl. -/
  abteilung : Nat
  /-- Laufende Nummer der Geschäftszahl. -/
  nummer : Nat
  deriving DecidableEq, Repr

/-- Ordnungsschlüssel einer Geschäftszahl: Jahr, dann Abteilung, dann Nummer (Annahme: Abteilung und Nummer unter einer
Million). -/
def Revision.schluessel (r : Revision) : Nat :=
  r.jahr * 1000000000000 + r.abteilung * 1000000 + r.nummer

/-- Von mehreren Revisionen die mit der niedrigsten Geschäftszahl (bei Gleichheit die zuerst genannte).
@key p53/abs2/satz2 -/
def niedrigsteAb (a : Revision) : List Revision → Revision
  | [] => a
  | b :: rest => niedrigsteAb (if b.schluessel < a.schluessel then b else a) rest

/-- Die Revision mit der niedrigsten Geschäftszahl, `none` ohne Revision.
@key p53/abs2/satz2 -/
def niedrigste : List Revision → Option Revision
  | [] => none
  | a :: rest => some (niedrigsteAb a rest)

/-- Wer den Aufwandersatz bekommt oder ob gesondert beurteilt wird. -/
inductive Zahlung where
  /-- Es ist an diesen Revisionswerber zu zahlen. -/
  | an (rw : Nat)
  /-- Die Revisionen werden hinsichtlich des Aufwandersatzes gesondert behandelt (Abs 1 gilt nicht). -/
  | gesondert
  /-- Kein Revisionswerber angegeben: nicht auswertbar. -/
  | ohneRevisionswerber
  deriving DecidableEq, Repr

/-- Mehrere Revisionswerber fechten ein Erkenntnis gemeinsam in einer Revision an: Aufwandersatz wie bei einer Revision des
Erstangeführten und an diesen zu zahlen. Die Rechtsprechung schränkt ein: nur, wenn alle Revisionen dasselbe Schicksal teilen
(Ra 2025/04/0236); sonst gesondert. `rws` in der Reihenfolge der Nennung in der Revision.
@key p53/abs1/satz1
@key p53/abs1/satz2 -/
def abs1 (gleichesSchicksal : Bool) (rws : List Nat) : Zahlung :=
  match rws with
  | [] => .ohneRevisionswerber
  | r :: _ => if gleichesSchicksal then .an r else .gesondert

/-- Getrennte Revisionen durch denselben Vertreter: Abs 1 sinngemäß, an die Stelle des Erstangeführten tritt der Revisionswerber
mit der niedrigsten Geschäftszahl. Ohne denselben Vertreter gilt Abs 2 nicht (gesonderte Behandlung). Hier gilt dieselbe
Einschränkung auf gleiches Schicksal wie in `abs1` (sinngemäß).
@key p53/abs2/satz1
@key p53/abs2/satz2 -/
def abs2 (derselbeVertreter gleichesSchicksal : Bool) (revisionen : List Revision) : Zahlung :=
  match niedrigste revisionen with
  | none => .ohneRevisionswerber
  | some r => if derselbeVertreter && gleichesSchicksal then .an r.rw else .gesondert

/-- Die Revisionswerber, gegenüber denen die Zahlung schuldbefreiend wirkt: alle mit Anspruch, wenn an eine bestimmte Person
gezahlt wird; sonst niemand.
@key p53/abs1/satz3 -/
def schuldbefreit (z : Zahlung) (mitAnspruch : List Nat) : List Nat :=
  match z with
  | .an _ => mitAnspruch
  | _ => []

/-! ## Beispiele -/

/-- Beispiel (jeder Ausgang von `teilen`): 1001 Cent unter drei Rechtsträgern sind je 333 Cent und ein Rest von 2; unter einem
oder keinem gibt es keine Teilung. -/
theorem teilen_beispiele :
    teilen 1001 3 = some ⟨333, 2⟩ ∧ teilen 1001 2 = some ⟨500, 1⟩ ∧ teilen 1001 1 = none ∧ teilen 1001 0 = none := by
  decide

/-- Beispiel (Fahrtkosten: Grenzfälle beidseitig): derselbe Tag und aufeinander folgende Tage sind eine Einheit, ein Tag
Abstand dazwischen nicht. -/
theorem fahrtkosten_grenzfaelle :
    fahrtkosteneinheiten [10, 10] = 1 ∧ fahrtkosteneinheiten [10, 11] = 1 ∧ fahrtkosteneinheiten [10, 12] = 2 ∧
    fahrtkosteneinheiten [] = 0 := by
  decide

/-- Beispiel (Kette): Drei Tage hintereinander sind eine Fahrtkosteneinheit (Annahme zur Kette, siehe Spannungen). -/
theorem fahrtkosten_kette : fahrtkosteneinheiten [10, 11, 12] = 1 := by decide

/-- Beispiel (Lesart: je Eintrag eine Verhandlung): Zwei Verhandlungen am selben Tag sind ein Aufenthaltstag, aber zwei
Verhandlungsaufwände; den Wortlaut „jede mündliche Verhandlung“ nimmt das Beispiel beim Wort, der Rechtssatz entscheidet es nicht. -/
theorem verhandlungseinheiten_gleicher_tag :
    aufenthaltseinheiten [10, 10] = 1 ∧ verhandlungseinheiten [10, 10] = 2 := by
  decide

/-- Beispiel (Ordnungsschlüssel): Jahr vor Abteilung vor Nummer; jede Stelle zählt. -/
theorem schluessel_beispiele :
    Revision.schluessel ⟨1, 2024, 1, 289⟩ = 2024000001000289 ∧
    Revision.schluessel ⟨1, 2024, 1, 289⟩ < Revision.schluessel ⟨1, 2024, 2, 1⟩ ∧
    Revision.schluessel ⟨1, 2024, 9, 999999⟩ < Revision.schluessel ⟨1, 2025, 1, 1⟩ := by
  decide


/-- Beispiel: Drei Verhandlungstage hintereinander sind eine Fahrtkosteneinheit, drei Aufenthaltstage und drei
Verhandlungsaufwände. -/
theorem aufenthaltseinheiten_doppelt :
    fahrtkosteneinheiten [10, 11, 12] = 1 ∧ aufenthaltseinheiten [10, 11, 12] = 3 ∧
    verhandlungseinheiten [10, 11, 12] = 3 := by
  decide

/-! ## Sätze -/

/-- Der Schriftsatzaufwand zählt nur die Erfolge: bei vier angefochtenen Erkenntnissen, von denen drei aufgehoben wurden,
dreimal der Pauschalbetrag (`pauschale = 1000`). -/
theorem schriftsatzaufwand_zaehlt_erfolge :
    schriftsatzaufwand 1000 [true, false, true, true] = 3000 ∧ schriftsatzaufwand 1000 [false, false] = 0 ∧
    aufwandersatzfragen [true, false, true, true] = 4 := by
  decide

/-- Kein Zuschlag je weiterem Revisionswerber (Ra 2025/06/0054): Der Schriftsatzaufwand hängt von den Erfolgen ab, nicht von der
Zahl der Revisionswerber; `abs1` zahlt an einen einzigen. -/
theorem schriftsatzaufwand_ohne_zuschlag (p : Nat) (e : List Bool) (rws : List Nat) (h : rws ≠ []) :
    (∃ r, abs1 true rws = Zahlung.an r) ∧ schriftsatzaufwand p e = p * (e.filter id).length := by
  refine ⟨?_, rfl⟩
  cases rws with
  | nil => exact absurd rfl h
  | cons r _ => exact ⟨r, rfl⟩

/-- Der Ersatz der Eingabengebühr ist, was entrichtet wurde: bei Befreiung nichts, sonst der Betrag, in Cent (340 Euro sind 34 000 Cent). -/
theorem gebuehrErsatz_befreit (g : AustrianLawLean.VwGG.Eingabengebuehr.Befreiungsgrund) (e : Nat) :
    gebuehrErsatz (.befreit g) = 0 ∧ gebuehrErsatz (.einstweilenBefreit e) = 0 ∧ gebuehrErsatz (.gebuehr e) = e * 100 ∧
    gebuehrErsatz (.gebuehr 340) = 34000 := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- Der Ersatz von Kommissionsgebühren und Barauslagen übersteigt weder das Entrichtete noch das Beantragte; wer alles
beantragt, bekommt das Entrichtete. -/
theorem ersatz_hoechstens_entrichtet (e b : Nat) :
    ersatzEntrichtet e b ≤ e ∧ ersatzEntrichtet e b ≤ b ∧ (e ≤ b → ersatzEntrichtet e b = e) := by
  unfold ersatzEntrichtet
  omega

/-- Die Teilung geht bis auf den Rest auf: Teil mal Zahl plus Rest ist der Betrag, und der Rest ist kleiner als die Zahl. -/
theorem teilen_summe (betrag n : Nat) (t : Teilung) (h : teilen betrag n = some t) :
    t.teil * n + t.rest = betrag ∧ t.rest < n := by
  unfold teilen at h
  split at h
  · cases h
  · cases h
    have hn : 0 < n := by omega
    exact ⟨by rw [Nat.mul_comm]; exact Nat.div_add_mod betrag n, Nat.mod_lt _ hn⟩

/-- Ein Rest bleibt, wenn der Betrag nicht durch die Zahl teilbar ist: das Gesetz weist ihn nicht zu (nicht geregelt). -/
theorem teilen_rest_offen : (teilen 1001 3).map Teilung.rest = some 2 ∧ (teilen 999 3).map Teilung.rest = some 0 := by
  decide

/-- Ohne gleiches Schicksal gilt Abs 1 nicht (Einschränkung der Rechtsprechung, Ra 2025/04/0236); nach dem Wortlaut allein wäre
an den Erstangeführten zu zahlen. -/
theorem abs1_ohne_gleiches_schicksal_gesondert :
    abs1 true [7, 8] = .an 7 ∧ abs1 false [7, 8] = .gesondert ∧ abs1 true [] = .ohneRevisionswerber := by
  decide

/-- Zahlung an den Erstangeführten befreit gegenüber allen, die Anspruch haben; bei gesonderter Behandlung gegenüber niemandem. -/
theorem schuldbefreit_beispiele :
    schuldbefreit (abs1 true [7, 8]) [7, 8] = [7, 8] ∧ schuldbefreit (abs1 false [7, 8]) [7, 8] = [] := by
  decide

/-- Beispiel zu Abs 2: getrennte Revisionen desselben Vertreters, zu zahlen ist an die niedrigste Geschäftszahl (Jahr, dann
Abteilung, dann Nummer); ohne denselben Vertreter gesondert. -/
theorem abs2_beispiele :
    abs2 true true [⟨1, 2026, 4, 26⟩, ⟨2, 2026, 4, 25⟩, ⟨3, 2026, 4, 27⟩] = .an 2 ∧
    abs2 true true [⟨1, 2026, 4, 26⟩, ⟨2, 2025, 9, 99⟩] = .an 2 ∧
    abs2 true true [⟨1, 2026, 5, 1⟩, ⟨2, 2026, 4, 99⟩] = .an 2 ∧
    abs2 false true [⟨1, 2026, 4, 26⟩, ⟨2, 2026, 4, 25⟩] = .gesondert ∧
    abs2 true false [⟨1, 2026, 4, 26⟩, ⟨2, 2026, 4, 25⟩] = .gesondert ∧
    abs2 true true [] = .ohneRevisionswerber := by
  decide

private theorem niedrigsteAb_le_start (a : Revision) (l : List Revision) :
    (niedrigsteAb a l).schluessel ≤ a.schluessel := by
  induction l generalizing a with
  | nil => exact Nat.le_refl _
  | cons b rest ih =>
    unfold niedrigsteAb
    by_cases hb : b.schluessel < a.schluessel
    · simp only [hb, ↓reduceIte]
      have h := ih b
      omega
    · simp only [hb, ↓reduceIte]
      exact ih a

/-- Die gewählte Revision hat keine höhere Geschäftszahl als irgendeine der Revisionen. -/
theorem niedrigste_le (a : Revision) (l : List Revision) (r : Revision) (hr : r ∈ a :: l) :
    (niedrigsteAb a l).schluessel ≤ r.schluessel := by
  induction l generalizing a with
  | nil =>
    simp only [List.mem_singleton] at hr
    subst hr
    exact Nat.le_refl _
  | cons b rest ih =>
    unfold niedrigsteAb
    simp only [List.mem_cons] at hr
    by_cases hb : b.schluessel < a.schluessel
    · simp only [hb, ↓reduceIte]
      have hs := niedrigsteAb_le_start b rest
      rcases hr with h | h | h
      · subst h; omega
      · subst h; omega
      · exact ih b (by simp [h])
    · simp only [hb, ↓reduceIte]
      have hs := niedrigsteAb_le_start a rest
      rcases hr with h | h | h
      · subst h; omega
      · subst h; omega
      · exact ih a (by simp [h])

end AustrianLawLean.VwGG.AufwandersatzMehrere
