import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Akteneinsicht und Veröffentlichung (§§ 51 bis 54 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 51 (`NOR40050510`), § 52 (`NOR40267159`), § 53 (`NOR40267160`), § 54 (`NOR40202483`).

Das Modul rechnet, **was der Beschuldigte einsehen darf** (§ 51: Ergebnisse des Verfahrens, Beschränkungen vor Beendigung des Ermittlungsverfahrens, kein Aufschub bei Untersuchungshaft), **wann er Kopien erhält und wann sie kostenlos sind** (§ 52), **bei wem und wie er einsieht** (§ 53) und **was er mit den erlangten Informationen tun darf** (§ 54). Dazu die Rechtsprechung zu den Rechtsbehelfen und zur Zuständigkeit für die Entscheidung. Der Verweis aus § 49 Abs 1 Z 3 (`StPO.Rechte`) ist als Brücke geprüft (`bruecke_rechte_verweis`).

Zitate:
* **§ 51 StPO:**
  * § 51 Abs 1 Satz 1: „Der Beschuldigte ist berechtigt, in die der Kriminalpolizei, der Staatsanwaltschaft und dem Gericht vorliegenden Ergebnisse des Ermittlungs- und des Hauptverfahrens Einsicht zu nehmen.“
  * § 51 Abs 1 Satz 2: „Das Recht auf Akteneinsicht berechtigt auch dazu, Beweisgegenstände in Augenschein zu nehmen, soweit dies ohne Nachteil für die Ermittlungen möglich ist.“
  * § 51 Abs 2 Satz 1: „Soweit die im § 162 angeführte Gefahr besteht, ist es zulässig, personenbezogene Daten und andere Umstände, die Rückschlüsse auf die Identität oder die höchstpersönlichen Lebensumstände der gefährdeten Person zulassen, von der Akteneinsicht auszunehmen und Kopien auszufolgen, in denen diese Umstände unkenntlich gemacht wurden.“
  * § 51 Abs 2 Satz 2: „Im Übrigen darf Akteneinsicht nur vor Beendigung des Ermittlungsverfahrens und nur insoweit beschränkt werden, als besondere Umstände befürchten lassen, dass durch eine sofortige Kenntnisnahme von bestimmten Aktenstücken der Zweck der Ermittlungen gefährdet wäre.“
  * § 51 Abs 2 Satz 3: „Befindet sich der Beschuldigte jedoch in Haft, so ist eine Beschränkung der Akteneinsicht hinsichtlich solcher Aktenstücke, die für die Beurteilung des Tatverdachts oder der Haftgründe von Bedeutung sein können, ab Verhängung der Untersuchungshaft unzulässig.“
  * § 51 Abs 3 Satz 1: „Einfache Auskünfte können auch mündlich erteilt werden.“
  * § 51 Abs 3 Satz 2: „Hiefür gelten die Bestimmungen über Akteneinsicht sinngemäß.“
* **§ 52 StPO:**
  * § 52 Abs 1 Satz 1: „Soweit dem Beschuldigten Akteneinsicht zusteht, sind ihm auf Antrag und gegen Gebühr Kopien oder Ausdrucke auszufolgen oder ist ihm nach Maßgabe der technischen Möglichkeiten zu gestatten, Kopien selbst herzustellen, sofern dieses Recht nicht durch einen Verteidiger ausgeübt wird (§ 57 Abs. 2).“
  * § 52 Abs 1 Satz 2: „Ton- oder Bildaufnahmen, deren Besitz allgemein verboten ist, oder die Inhalte betreffen, die gemäß § 51 Abs. 2 erster Satz der Akteneinsicht nicht unterliegen, sind davon ausgenommen; betrifft deren Inhalt schutzwürdige Geheimhaltungsinteressen anderer Beteiligter des Verfahrens oder Dritter, so ist dem Beschuldigten die Pflicht zur Geheimhaltung dieser Aufnahmen aufzuerlegen (§ 301 Abs. 2 StGB).“
  * § 52 Abs 1 Satz 3: „Sofern dies zur Gewährleistung der Datensicherheit erforderlich ist, sind dem Beschuldigten die Kopien auf von den Strafverfolgungsbehörden zur Verfügung gestellten Datenträgern zu übergeben.“
  * § 52 Abs 2 Satz 1: „In folgenden Fällen hat der Beschuldigte keine Gebühren nach Abs. 1 zu entrichten:“
  * § 52 Abs 2 Z 1: „wenn und so lange ihm Verfahrenshilfe bewilligt wurde,“
  * § 52 Abs 2 Z 2: „wenn er sich in Haft befindet, bis zur ersten Haftverhandlung oder zur früher stattfindenden Hauptverhandlung hinsichtlich aller Aktenstücke, die für die Beurteilung des Tatverdachts oder der Haftgründe von Bedeutung sein können,“
  * § 52 Abs 2 Z 3: „für Befunde und Gutachten von Sachverständigen, Behörden, Dienststellen und Anstalten,“
  * § 52 Abs 2 Z 4: „für die Herstellung einer Kopie oder eines Ausdrucks des Protokolls seiner Vernehmung (§ 96 Abs. 5).“
  * § 52 Abs 3 Satz 1: „Dem Verfahrenshilfeverteidiger sind unverzüglich Kopien des Aktes von Amts wegen, im Haftfall durch das Gericht zuzustellen.“
  * § 52 Abs 3 Satz 2: „Gleiches gilt für die Fälle des Abs. 2 Z 2 und 3.“
  * § 52 Abs 3 Satz 3: „Der Verteidiger des in Haft befindlichen Beschuldigten kann beantragen, dass ihm durch die Staatsanwaltschaft Kopien oder Ausdrucke der in Abs. 2 Z 2 und 3 angeführten Aktenstücke auch in weiterer Folge von Amts wegen übermittelt werden.“
* **§ 53 StPO:**
  * § 53 Abs 1 Satz 1: „Einsicht in den jeweiligen Akt kann im Ermittlungsverfahren bei der Staatsanwaltschaft und bis zur Erstattung des Abschlussberichts (§ 100 Abs. 2 Z 4) auch bei der Kriminalpolizei begehrt werden, im Verfahren zur Ausforschung des Beschuldigten auf Verlangen des Opfers (§ 71 Abs. 1 und 2) und im Hauptverfahren bei Gericht.“
  * § 53 Abs 1 Satz 2: „Solange der Beschuldigte in Untersuchungshaft angehalten wird, hat ihm auf Antrag auch das Gericht Akteneinsicht in die im § 52 Abs. 2 Z 2 angeführten Aktenstücke zu gewähren.“
  * § 53 Abs 2 Satz 1: „Soweit Akteneinsicht zusteht, ist sie grundsätzlich während der Amtsstunden in den jeweiligen Amtsräumen zu ermöglichen.“
  * § 53 Abs 2 Satz 2: „Im Rahmen der technischen Möglichkeiten kann sie auch über Bildschirm oder im Wege elektronischer Datenübertragung gewährt werden.“
  * § 53 Abs 2 Satz 3: „Es ist unzulässig, dem Beschuldigten oder seinem Vertreter Akten oder Teile davon zur Herstellung von Kopien außerhalb des Amtsgebäudes mitzugeben.“
* **§ 54 StPO:**
  * § 54 Satz 1: „Der Beschuldigte und sein Verteidiger sind berechtigt, Informationen, die sie im Verfahren in nicht öffentlicher Verhandlung oder im Zuge einer nicht öffentlichen Beweisaufnahme oder durch Akteneinsicht erlangt haben, im Interesse der Verteidigung und anderer überwiegender Interessen zu verwerten.“
  * § 54 Satz 2: „Es ist ihnen jedoch untersagt, solche Informationen, soweit sie personenbezogene Daten anderer Beteiligter des Verfahrens oder Dritter enthalten und nicht in öffentlicher Verhandlung vorgekommen sind oder sonst öffentlich bekannt wurden, in einem Medienwerk oder sonst auf eine Weise zu veröffentlichen, dass die Mitteilung einer breiten Öffentlichkeit zugänglich wird, wenn dadurch schutzwürdige Geheimhaltungsinteressen (§ 1 Abs. 1 DSG) anderer Beteiligter des Verfahrens oder Dritter, die gegenüber dem öffentlichen Informationsinteresse überwiegen, verletzt würden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 51: 36 Treffer, § 52: 15, § 53: 8, § 54: 6; die ersten zehn je Paragraph gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0092340, RS0091810, RS0096552, RS0091795 (§ 51 alt: Tatort; Gerichtszuständigkeit nach der früheren Zählung), RS0097391, RS0096576, RS0096607, RS0096689 (§ 53 alt: Wiederaufnahme, Zuständigkeitsfragen), RS0117219, RS0117220, RS0102728, RS0096691 (§ 54 alt: Zuständigkeit bei Auslandstaten); Rechtssätze des Oberlandesgerichts Linz: RL0000246 (Abfragekosten sind keine Barauslagen nach § 393 Abs 2; Kostenrecht), RL0000181 und RL0000090 (Beschwerde, Aufnahmen kontradiktorischer Einvernahme, frühere Fassung), RL0000155 (Kopie eines sichergestellten Datenträgers), RS0127380 (Verweisung an das OLG Wien zur Antragstellung beim VfGH zu einer früheren Wortfolge in § 52 Abs 1), RL0000159 (verfassungsrechtliche Bedenken zu § 52 Abs 1 erster und zweiter Satz in der Fassung BGBl I 2013/195; ob die geltende Fassung dem entspricht, wurde nicht abgeglichen).

* **OGH RS0129024** (`ECLI:AT:OGH0002:2013:RS0129024`): »Das - verfassungsrechtlich geschützte - Recht des Beschuldigten, in sämtliche der Kriminalpolizei, der Staatsanwaltschaft und dem Gericht vorliegenden Ergebnisse des Ermittlungs- (und des Haupt-)verfahrens Einsicht zu nehmen (§ 51 Abs 1 StPO), darf - insoweit mit Art 6 Abs 3 MRK vereinbar - nur in den in § 51 Abs 2 StPO normierten Ausnahmefällen beschränkt werden. Das Gericht hat, wenn es infolge eines Einspruchs wegen Rechtsverletzung die Rechtmäßigkeit der von der Staatsanwaltschaft angeordneten Verweigerung der Akteneinsicht bestätigt, die besonderen Umstände anzuführen, die die Annahme ernster Gefahr im Sinn des § 162 StPO oder eine Gefährdung des Zwecks der Ermittlungen im Sinn des § 51 Abs 2 zweiter Fall StPO nach seiner Überzeugung rechtfertigen.«
* **OGH RS0134541** (`ECLI:AT:OGH0002:2023:RS0134541`): »Die Entscheidung über die Akteneinsicht kommt im Ermittlungsverfahren in der Regel der Staatsanwaltschaft (und bis zur Erstattung des Abschlussberichts auch der Kriminalpolizei) zu (§ 53 Abs 1 StPO). Soweit das Gesetz jedoch das Gericht dazu verpflichtet, dem Beschuldigten im Ermittlungsverfahren Akteneinsicht zu gewähren (§ 52 Abs 3 erster Satz StPO; § 53 Abs 1 zweiter Satz StPO), hat es auch über deren allfällige Beschränkung (§ 51 Abs 2 StPO) zu entscheiden.«
* **OGH RS0133676** (`ECLI:AT:OGH0002:2021:RS0133676`): »Ermittlungsakten sind nicht faktisch, sondern rechtlich determiniert (so schon RS0133323), sodass der allein aus der Möglichkeit des Zugriffs auf ‑ sichergestellte und zwecks Prüfung auf deren Verfahrensrelevanz gespeicherte ‑ elektronische Daten gezogene (rechtliche) Schluss auf das Vorliegen von Ergebnissen des Ermittlungsverfahrens iSd § 51 Abs 1 StPO nicht zulässig ist. Erst deren Bewertung als Information zu erheblichen Tatsachen macht sie zu einem solchen Ergebnis und verpflichtet zu aktenmäßiger Dokumentation, mit der Zugänglichkeit nach § 53 Abs 1 StPO einhergeht. Davor besteht kein Recht auf Einsicht in dieses Datenmaterial iSd § 51 Abs 1 StPO.«
* **OGH RS0129345** (`ECLI:AT:OGH0002:2014:RS0129345`): »Gegen eine (vermeintliche) Verletzung des Rechts auf Akteneinsicht im Bereich der Anklagebehörde kann gerichtlicher Rechtsschutz erlangt werden, indem dagegen Einspruch wegen Rechtsverletzung nach § 106 StPO und bei ablehnendem Gerichtsbeschluss Beschwerde gegen diesen erhoben wird. Hat die Antragstellerin zwar wiederholt den Antrag auf Akteneinsicht gestellt, jedoch (ausdrücklich) keinen Einspruch wegen Rechtsverletzung erhoben, so mangelt es ihrem auf rechtswidrige Verweigerung der Akteneinsicht gestützten Antrag auf Erneuerung des Strafverfahrens gegen einen Beschluss, mit dem einer Beschwerde gegen die Bewilligung einer Hausdurchsuchung nicht Folge gegeben wurde, an der Ausschöpfung des Rechtswegs. Bei der Verweigerung der Akteneinsicht handelt es sich nämlich gerade nicht um eine Rechtsverletzung bei Anordnung oder Durchführung der mit der Beschwerde bekämpften Ermittlungsmaßnahme im Sinn des § 106 Abs 2 StPO.«
* **OGH RS0134433** (`ECLI:AT:OGH0002:2023:RS0134433`): »Dem in § 52 Abs 3 erster Satz StPO normierten Gebot, dem Verfahrenshelfer unverzüglich Kopien des Aktes von Amts wegen zuzustellen, wird auch durch die Freischaltung des elektronisch geführten Aktes für den Verteidiger entsprochen.«
* **OGH RS0124741** (`ECLI:AT:OGH0002:2009:RS0124741`): »Dem Verteidiger eines in Untersuchungshaft befindlichen Beschuldigten verspätet gewährte Akteneinsicht stellt eine Verletzung des Grundrechts auf persönliche Freiheit dar.«
* **OGH RS0125349** (`ECLI:AT:OGH0002:2009:RS0125349`): »Ein Recht des Beschuldigten - oder des dessen Verfahrensrechte ausübenden Verteidigers (§ 57 Abs 2 erster Satz StPO) - auf Ausfolgung von Gegenständen (hier: pornographischer Darstellungen Minderjähriger), deren Besitz (hier: nach §207a StGB) allgemein verboten ist (vgl auch § 110 Abs 3 Z 2 StPO) und die als solche der Einziehung (hier: nach § 26 StGB; vgl Ratz in WK-StGB - 2 § 26 Rz 4 f) unterliegen, durch den Staat, ist aus § 52 Abs1 StPO nicht abzuleiten und wird durch Art 6 Abs 1 und Abs 3 lit b MRK nicht begründet.«
* **OGH RS0126343** (`ECLI:AT:OGH0002:2010:RS0126343`): »Die In‑Augenschein‑Nahme von Beweisgegenständen ist, soweit sie zulässig ist, nur (während der Amtsstunden) in den jeweiligen Amtsräumen zu ermöglichen. Es ist unzulässig, Parteien oder Parteienvertretern Akten oder Aktenteile (zur Herstellung von Kopien) außerhalb des Amtsgebäudes mitzugeben.«
* **OGH RS0129845** (`ECLI:AT:OGH0002:2014:RS0129845`): »Zweifellos sind die im Zuge eines Ermittlungsverfahrens gesammelten Akten auch im Interesse der Strafrechtspflege als vertraulich anzusehen. Da der Geheimnisschutz hier jedoch im Wesentlichen auf dem Amtsgeheimnis aufbaut - das allerdings nicht die am Verfahren beteiligten Personen binden kann und schon gar nicht unbeteiligte Dritte, die auf irgendeine Weise in den Besitz von Aktenbestandteilen des Ermittlungsverfahrens gekommen sind -, fällt es in erster Linie in den Verantwortungsbereich der ermittelnden Behörden, für den Schutz vertraulicher Akten zu sorgen. Die zur Akteneinsicht berechtigten Personen unterliegen keinem generellen Veröffentlichungsverbot.«
* **OGH RS0129012** (`ECLI:AT:OGH0002:2013:RS0129012`): »Einspruch wegen Rechtsverletzung und damit Erneuerung des Strafverfahrens ohne Befassung des EGMR steht nur gegen rechtsfehlerhafte Befugnisausübung in Vollziehung der StPO offen. Äußerungen ohne Ausübung von Befehls- und Zwangsgewalt zählen nicht dazu. Hat der Staatsanwalt nicht hoheitlich in das Recht nach § 54 erster Satz StPO eingegriffen, erübrigt sich die Frage nach einer Rechtfertigung iSd Art 10 Abs 2 MRK.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Im Verfahren zur Ausforschung … auf Verlangen des Opfers … bei Gericht‘ (§ 53 Abs 1 Satz 1):** Der Satz lässt offen, ob ‚bei Gericht‘ auch das Ausforschungsverfahren auf Verlangen des Opfers erfasst; das Modell liest es so (`stellenFuerEinsicht`: das Gericht kommt dann zur Staatsanwaltschaft hinzu).
* **‚Gleiches gilt für die Fälle des Abs 2 Z 2 und 3‘ (§ 52 Abs 3 Satz 2):** ‚Gleiches‘ kann die ganze Anordnung des Satzes 1 meinen (von Amts wegen, im Haftfall durch das Gericht) oder nur die Zustellung von Amts wegen. Das Modell liest es als die ganze Anordnung: Z 2 setzt Haft voraus, daher stellt dort das Gericht zu; Z 3 (Befunde und Gutachten) in Haft das Gericht, sonst von Amts wegen ohne Stellenangabe (`zustellungAnVerteidiger`, `zustellung_gleiches_beispiele`).
* **‚Ohne Nachteil für die Ermittlungen‘ (§ 51 Abs 1 Satz 2):** Eine Wertung (Eingabe); gerechnet wird die Rechtsfolge (Augenschein nur ohne Nachteil: notwendige Bedingung).
* **‚Besondere Umstände‘ (§ 51 Abs 2 Satz 2):** Wertung (Eingabe); mit der Beendigung des Ermittlungsverfahrens endet die Beschränkungsmöglichkeit.
* **‚Gefahr nach § 162‘ (§ 51 Abs 2 Satz 1):** Der Verweis führt zur ernsten Gefahr für Leben, Gesundheit oder Freiheit; das Modell nimmt die Gefahr als Eingabe (`gefahrNach162`), ohne § 162 zu rechnen.

## Befunde

* **Einsicht (`einsicht_beispiele`):** Ergebnisse sind erst die als erhebliche Informationen bewerteten Daten (RS0133676); Beschränkungen gibt es nur bei Gefahr nach § 162 und vor Beendigung des Ermittlungsverfahrens bei Gefährdung des Zwecks (RS0129024); in Haft ist die Beschränkung für Tatverdacht und Haftgründe unzulässig.
* **Kopien (`kopien_beispiele`):** Der Anspruch besteht auf Antrag, wenn nicht ein Verteidiger einsieht; ein Verfahrenshilfeverteidiger erhält sie von Amts wegen (RS0134433: auch durch Freischaltung).
* **Stellen (`stellen_beispiele`):** Im Ermittlungsverfahren Staatsanwaltschaft, bis zum Abschlussbericht auch Kriminalpolizei; im Hauptverfahren das Gericht; in Untersuchungshaft auf Antrag auch das Gericht für die haftrelevanten Aktenstücke (RS0134541: dann entscheidet es auch über Beschränkungen).
* **Veröffentlichung (`veroeffentlichung_beispiele`):** Das Verbot setzt personenbezogene Daten, Nichtöffentlichkeit, breite Öffentlichkeit und überwiegende Geheimhaltungsinteressen voraus; ein generelles Verbot gibt es nicht (RS0129845).

**Annahmen:** Alle Wertungen (‚Nachteil‘, ‚besondere Umstände‘, ‚überwiegen‘) sind Eingaben; Gebührenhöhen und Kopienkosten werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

Keine; alle Sätze der §§ 51 bis 54 sind gerechnet (§ 51 Abs 3 Satz 2: `beschraenkungAuskunft`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 54 StPO, OGH RS0129024, RS0134541, RS0133676, RS0134433, RS0124741, RS0126343, RS0129845 | `einsicht_beispiele`, `kopien_beispiele`, `stellen_beispiele`, `veroeffentlichung_beispiele`, `bruecke_rechte_verweis`

namespace AustrianLawLean.StPO.Akteneinsicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 51: Recht auf Akteneinsicht -/

/-- Ein vorhandenes Datenmaterial ist ein Ergebnis des Ermittlungsverfahrens im Sinn des § 51 Abs 1 erst durch seine Bewertung als Information zu erheblichen Tatsachen (RS0133676); die bloße Zugriffsmöglichkeit auf
    gespeicherte Daten genügt nicht (notwendige Bedingung).
    * Rechtsprechung zu § 51 Abs 1. -/
def istErgebnis (bewertetAlsInformationZuErheblichenTatsachen : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool bewertetAlsInformationZuErheblichenTatsachen)

/-- § 51 Abs 1 Satz 1: Der Beschuldigte ist berechtigt, in die der Kriminalpolizei, der Staatsanwaltschaft und dem Gericht vorliegenden Ergebnisse des Ermittlungs- und des Hauptverfahrens Einsicht zu nehmen.
    * @key p51/abs1/satz1 -/
def einsichtsrecht (istBeschuldigter ergebnisVorliegend : Bool) : Ausgang := hinreichend (istBeschuldigter && ergebnisVorliegend)

/-- § 51 Abs 1 Satz 2: Das Recht berechtigt auch zur Augenscheinnahme von Beweisgegenständen, soweit dies ohne Nachteil für die Ermittlungen möglich ist (notwendige Bedingung).
    * @key p51/abs1/satz2 -/
def augenscheinBeweisgegenstaende (nachteilFuerErmittlungen : Wertung) : Ausgang := vonWertungNotwendig (Wertung.nicht nachteilFuerErmittlungen)

/-- § 51 Abs 2 Satz 1: Soweit die in § 162 angeführte Gefahr besteht, ist es zulässig, personenbezogene Daten und andere Umstände, die Rückschlüsse auf die Identität oder die höchstpersönlichen Lebensumstände der
    gefährdeten Person zulassen, von der Akteneinsicht auszunehmen und Kopien auszufolgen, in denen diese Umstände unkenntlich gemacht wurden.
    * @key p51/abs2/satz1 -/
def ausnahmeBeiGefahr (gefahrNach162 : Bool) : Ausgang := hinreichend gefahrNach162

/-- § 51 Abs 2 Satz 2: Im Übrigen darf Akteneinsicht nur vor Beendigung des Ermittlungsverfahrens und nur insoweit beschränkt werden, als besondere Umstände befürchten lassen, dass durch sofortige Kenntnisnahme von
    bestimmten Aktenstücken der Zweck der Ermittlungen gefährdet wäre (notwendige Bedingungen; die Beschränkung ist nur in diesen Ausnahmefällen zulässig, RS0129024).
    * @key p51/abs2/satz2 -/
def beschraenkungZulaessig (ermittlungsverfahrenBeendet : Bool) (zweckGefaehrdet : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool (!ermittlungsverfahrenBeendet)) zweckGefaehrdet)

/-- § 51 Abs 2 Satz 3: Befindet sich der Beschuldigte in Haft, so ist eine Beschränkung der Akteneinsicht hinsichtlich solcher Aktenstücke, die für die Beurteilung des Tatverdachts oder der Haftgründe von Bedeutung sein
    können, ab Verhängung der Untersuchungshaft unzulässig.
    * @key p51/abs2/satz3 -/
def beschraenkungInHaft (inUntersuchungshaft : Bool) (bedeutungFuerTatverdachtOderHaftgruende : Wertung) : Ausgang :=
  if inUntersuchungshaft then
    match bedeutungFuerTatverdachtOderHaftgruende with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-- § 51 Abs 3 Satz 1: Einfache Auskünfte können auch mündlich erteilt werden.
    * @key p51/abs3/satz1 -/
def auskunftMuendlich (einfacheAuskunft : Bool) : Ausgang := hinreichend einfacheAuskunft

/-- § 51 Abs 3 Satz 2: Für einfache Auskünfte gelten die Bestimmungen über die Akteneinsicht sinngemäß: Eine Beschränkung der Auskunft ist unter denselben Voraussetzungen zulässig oder unzulässig wie die der
    Akteneinsicht (Abs 2 Satz 1: bei Gefahr nach § 162 `besteht`, wie `ausnahmeBeiGefahr`; Satz 2: nur vor Beendigung des Ermittlungsverfahrens und bei Gefährdung des Zwecks; Satz 3: in Untersuchungshaft hinsichtlich haftrelevanter
    Aktenstücke unzulässig). Feststehend schlägt offen: Ist die Beschränkung nach Satz 2 oder 3 feststehend ausgeschlossen, ist das Ergebnis `ausgeschlossen`. Für Auskünfte, die nicht einfach sind, sagt der Satz nichts.
    * @key p51/abs3/satz2 -/
def beschraenkungAuskunft (einfacheAuskunft gefahrNach162 ermittlungsverfahrenBeendet : Bool) (zweckGefaehrdet : Wertung) (inUntersuchungshaft : Bool)
    (bedeutungFuerTatverdachtOderHaftgruende : Wertung) : Ausgang :=
  if !einfacheAuskunft then .nichtGeregelt
  else if gefahrNach162 then .besteht
  else
    match beschraenkungZulaessig ermittlungsverfahrenBeendet zweckGefaehrdet, beschraenkungInHaft inUntersuchungshaft bedeutungFuerTatverdachtOderHaftgruende with
    | .ausgeschlossen, _ => .ausgeschlossen
    | _, .ausgeschlossen => .ausgeschlossen
    | .offen, _ => .offen
    | _, .offen => .offen
    | a, _ => a

/-- Beispiele zu den einfachen Auskünften: Es gelten dieselben Beschränkungen wie bei der Akteneinsicht; kein einfacher Auskunftsfall bleibt ungeregelt. -/
theorem auskunft_beschraenkung_beispiele :
    beschraenkungAuskunft true true false .nein false .nein = .besteht ∧
    beschraenkungAuskunft true false false .ja false .nein = .nichtGeregelt ∧
    beschraenkungAuskunft true false true .ja false .nein = .ausgeschlossen ∧ beschraenkungAuskunft true false false .nein false .nein = .ausgeschlossen ∧
    beschraenkungAuskunft true false false .ja true .ja = .ausgeschlossen ∧ beschraenkungAuskunft true false false .ja true .nein = .nichtGeregelt ∧
    beschraenkungAuskunft true false false .ja true .offen = .offen ∧ beschraenkungAuskunft true false false .offen false .nein = .offen ∧
    beschraenkungAuskunft true false false .nein true .ja = .ausgeschlossen ∧
    beschraenkungAuskunft false false false .ja false .nein = .nichtGeregelt ∧ beschraenkungAuskunft false true false .ja false .nein = .nichtGeregelt := by
  decide

/-- Die Gerichtsentscheidung, die die Verweigerung der Akteneinsicht bestätigt, hat die besonderen Umstände anzuführen, die die ernste Gefahr nach § 162 oder die Gefährdung des Ermittlungszwecks nach § 51 Abs 2
    nach ihrer Überzeugung rechtfertigen (RS0129024); ohne diese Angabe ist die Bestätigung nicht möglich (notwendige Bedingung).
    * Rechtsprechung zu § 51 Abs 2. -/
def bestaetigungDerVerweigerung (besondereUmstaendeAngefuehrt : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool besondereUmstaendeAngefuehrt)

/-- Beispiele zu § 51. -/
theorem einsicht_beispiele :
    istErgebnis true = .nichtGeregelt ∧ istErgebnis false = .ausgeschlossen ∧
    einsichtsrecht true true = .besteht ∧ einsichtsrecht true false = .nichtGeregelt ∧ einsichtsrecht false true = .nichtGeregelt ∧
    augenscheinBeweisgegenstaende .nein = .nichtGeregelt ∧ augenscheinBeweisgegenstaende .ja = .ausgeschlossen ∧
    ausnahmeBeiGefahr true = .besteht ∧ ausnahmeBeiGefahr false = .nichtGeregelt ∧
    beschraenkungZulaessig false .ja = .nichtGeregelt ∧ beschraenkungZulaessig true .ja = .ausgeschlossen ∧ beschraenkungZulaessig false .nein = .ausgeschlossen ∧
    beschraenkungZulaessig false .offen = .offen ∧
    beschraenkungInHaft true .ja = .ausgeschlossen ∧ beschraenkungInHaft true .nein = .nichtGeregelt ∧ beschraenkungInHaft false .ja = .nichtGeregelt ∧
    beschraenkungInHaft true .offen = .offen ∧
    auskunftMuendlich true = .besteht ∧ bestaetigungDerVerweigerung true = .nichtGeregelt ∧ bestaetigungDerVerweigerung false = .ausgeschlossen := by
  decide

/-! ## § 52: Kopien und Gebühren -/

/-- § 52 Abs 1 Satz 1: Soweit dem Beschuldigten Akteneinsicht zusteht, sind ihm auf Antrag und gegen Gebühr Kopien oder Ausdrucke auszufolgen oder ist ihm zu gestatten, Kopien selbst herzustellen, sofern dieses Recht nicht
    durch einen Verteidiger ausgeübt wird (§ 57 Abs 2).
    * @key p52/abs1/satz1 -/
def kopienAnspruch (akteneinsichtSteht antragGestellt durchVerteidigerAusgeuebt : Bool) : Ausgang :=
  hinreichend (akteneinsichtSteht && antragGestellt && !durchVerteidigerAusgeuebt)

/-- § 52 Abs 1 Satz 2, erster Halbsatz: Ton- oder Bildaufnahmen, deren Besitz allgemein verboten ist oder die Inhalte betreffen, die gemäß § 51 Abs 2 erster Satz der Akteneinsicht nicht unterliegen, sind vom Kopienanspruch
    ausgenommen. Aus § 52 Abs 1 lässt sich auch kein Recht auf Ausfolgung von Gegenständen ableiten, deren Besitz allgemein verboten ist und die der Einziehung unterliegen (RS0125349).
    * @key p52/abs1/satz2 -/
def vonKopienAusgenommen (besitzAllgemeinVerboten betrifftNachParagraph51Abs2Satz1AusgenommeneInhalte : Bool) : Ausgang :=
  if besitzAllgemeinVerboten || betrifftNachParagraph51Abs2Satz1AusgenommeneInhalte then .ausgeschlossen else .nichtGeregelt

/-- § 52 Abs 1 Satz 2, zweiter Halbsatz: Betrifft der Inhalt (einer ausgefolgten Aufnahme) schutzwürdige Geheimhaltungsinteressen anderer Beteiligter oder Dritter, so ist dem Beschuldigten die Pflicht zur
    Geheimhaltung aufzuerlegen (§ 301 Abs 2 StGB). -/
def geheimhaltungAuferlegen (schutzwuerdigeInteressenBetroffen : Wertung) : Ausgang := vonWertungHinreichend schutzwuerdigeInteressenBetroffen

/-- § 52 Abs 1 Satz 3: Sofern dies zur Gewährleistung der Datensicherheit erforderlich ist, sind dem Beschuldigten die Kopien auf von den Strafverfolgungsbehörden zur Verfügung gestellten Datenträgern zu übergeben.
    * @key p52/abs1/satz3 -/
def datentraegerDerBehoerde (zurDatensicherheitErforderlich : Bool) : Ausgang := hinreichend zurDatensicherheitErforderlich

/-- Die Art der Kopie für die Gebührenfreiheit (§ 52 Abs 2). -/
inductive Kopieart where
  /-- Ein Aktenstück, das für die Beurteilung des Tatverdachts oder der Haftgründe von Bedeutung sein kann. -/
  | aktenstueckFuerTatverdachtOderHaftgruende
  /-- Befunde und Gutachten von Sachverständigen, Behörden, Dienststellen und Anstalten. -/
  | befundOderGutachten
  /-- Das Protokoll der eigenen Vernehmung des Beschuldigten (§ 96 Abs 5). -/
  | vernehmungsprotokoll
  /-- Alles Übrige. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 52 Abs 2: Der Beschuldigte hat keine Gebühren nach Abs 1 zu entrichten: Z 1 wenn und so lange ihm Verfahrenshilfe bewilligt wurde; Z 2 in Haft bis zur ersten Haftverhandlung oder zur früher stattfindenden
    Hauptverhandlung hinsichtlich der für Tatverdacht oder Haftgründe bedeutsamen Aktenstücke; Z 3 für Befunde und Gutachten; Z 4 für das Protokoll der eigenen Vernehmung.
    * @key p52/abs2/satz1
    * @key p52/abs2/z1
    * @key p52/abs2/z2
    * @key p52/abs2/z3
    * @key p52/abs2/z4 -/
def gebuehrenfrei (verfahrenshilfeBewilligt inHaft ersteVerhandlungSchonStattgefunden : Bool) (k : Kopieart) : Ausgang :=
  let z1 := verfahrenshilfeBewilligt
  let z2 := inHaft && !ersteVerhandlungSchonStattgefunden && k = .aktenstueckFuerTatverdachtOderHaftgruende
  let z3 := k = .befundOderGutachten
  let z4 := k = .vernehmungsprotokoll
  hinreichend (z1 || z2 || z3 || z4)

/-- Wer dem Verfahrenshilfeverteidiger die Kopien zustellt (§ 52 Abs 3). -/
inductive Zusteller where
  /-- Im Haftfall durch das Gericht. -/
  | gericht
  /-- Von Amts wegen, ohne dass der Text die Stelle benennt. -/
  | vonAmtsWegen
  /-- Keine Pflicht von Amts wegen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 52 Abs 3 Satz 1 und 2: Dem Verfahrenshilfeverteidiger sind unverzüglich Kopien des Aktes von Amts wegen, im Haftfall durch das Gericht zuzustellen; Gleiches gilt für die Fälle des Abs 2 Z 2 und 3 (Haft bis zur
    ersten Haftverhandlung, Befunde und Gutachten).
    **Lesart (Satz 2, ‚Gleiches‘):** ‚Gleiches‘ umfasst die ganze Anordnung des Satzes 1, also auch ‚im Haftfall durch das Gericht‘. Z 2 setzt Haft voraus (`fallAbs2Z2` gilt als Haftfall, `inHaft` wird dort nicht
    zusätzlich gelesen); Z 3 gilt für Befunde und Gutachten gleich, in Haft durch das Gericht, sonst von Amts wegen (ohne Stellenangabe). Der Text sagt nicht ausdrücklich, ob der Haftfall im Satz 2 so zu lesen ist;
    das Modell folgt dem Wortlaut ‚Gleiches‘ (`zustellung_gleiches_beispiele`).
    * @key p52/abs3/satz1
    * @key p52/abs3/satz2 -/
def zustellungAnVerteidiger (verfahrenshilfeverteidiger inHaft fallAbs2Z2 fallAbs2Z3 : Bool) : Zusteller :=
  if verfahrenshilfeverteidiger then (if inHaft then .gericht else .vonAmtsWegen)
  else if fallAbs2Z2 || fallAbs2Z3 then (if inHaft || fallAbs2Z2 then .gericht else .vonAmtsWegen)
  else .keine

/-- Dem Gebot, dem Verfahrenshelfer unverzüglich Kopien des Aktes von Amts wegen zuzustellen, wird auch durch die Freischaltung des elektronisch geführten Aktes für den Verteidiger entsprochen (RS0134433).
    * Rechtsprechung zu § 52 Abs 3. -/
def zustellungsgebotErfuellt (kopienZugestellt aktFuerVerteidigerFreigeschaltet : Bool) : Bool := kopienZugestellt || aktFuerVerteidigerFreigeschaltet

/-- § 52 Abs 3 Satz 3: Der Verteidiger des in Haft befindlichen Beschuldigten kann beantragen, dass ihm durch die Staatsanwaltschaft Kopien oder Ausdrucke der in Abs 2 Z 2 und 3 angeführten Aktenstücke auch in
    weiterer Folge von Amts wegen übermittelt werden.
    * @key p52/abs3/satz3 -/
def antragWeitereUebermittlung (verteidiger beschuldigterInHaft : Bool) : Ausgang := hinreichend (verteidiger && beschuldigterInHaft)

/-- Beispiele zur Lesart von § 52 Abs 3 Satz 2 („Gleiches“): Z 2 (Haft) führt zur Zustellung durch das Gericht, Z 3 ohne Haft zur Zustellung von Amts wegen, Z 3 in Haft durch das Gericht; ohne Fall keine Pflicht. -/
theorem zustellung_gleiches_beispiele :
    zustellungAnVerteidiger false false true false = .gericht ∧ zustellungAnVerteidiger false true true false = .gericht ∧
    zustellungAnVerteidiger false false false true = .vonAmtsWegen ∧ zustellungAnVerteidiger false true false true = .gericht ∧
    zustellungAnVerteidiger false true false false = .keine := by
  decide

/-- Beispiele zu § 52. -/
theorem kopien_beispiele :
    kopienAnspruch true true false = .besteht ∧ kopienAnspruch true true true = .nichtGeregelt ∧ kopienAnspruch true false false = .nichtGeregelt ∧
    kopienAnspruch false true false = .nichtGeregelt ∧
    vonKopienAusgenommen true false = .ausgeschlossen ∧ vonKopienAusgenommen false true = .ausgeschlossen ∧ vonKopienAusgenommen false false = .nichtGeregelt ∧
    geheimhaltungAuferlegen .ja = .besteht ∧ geheimhaltungAuferlegen .nein = .nichtGeregelt ∧ geheimhaltungAuferlegen .offen = .offen ∧
    datentraegerDerBehoerde true = .besteht ∧ datentraegerDerBehoerde false = .nichtGeregelt ∧
    gebuehrenfrei true false false .sonstiges = .besteht ∧ gebuehrenfrei false true false .aktenstueckFuerTatverdachtOderHaftgruende = .besteht ∧
    gebuehrenfrei false true true .aktenstueckFuerTatverdachtOderHaftgruende = .nichtGeregelt ∧ gebuehrenfrei false false false .aktenstueckFuerTatverdachtOderHaftgruende = .nichtGeregelt ∧
    gebuehrenfrei false false false .befundOderGutachten = .besteht ∧ gebuehrenfrei false false false .vernehmungsprotokoll = .besteht ∧
    gebuehrenfrei false false false .sonstiges = .nichtGeregelt ∧
    zustellungAnVerteidiger true true false false = .gericht ∧ zustellungAnVerteidiger true false false false = .vonAmtsWegen ∧
    zustellungAnVerteidiger false false false false = .keine ∧
    zustellungsgebotErfuellt false true = true ∧ zustellungsgebotErfuellt false false = false ∧
    antragWeitereUebermittlung true true = .besteht ∧ antragWeitereUebermittlung true false = .nichtGeregelt := by
  decide

/-! ## § 53: Stellen und Form der Einsicht -/

/-- § 53 Abs 1 Satz 1: Einsicht in den Akt kann im Ermittlungsverfahren bei der Staatsanwaltschaft und bis zur Erstattung des Abschlussberichts auch bei der Kriminalpolizei begehrt werden, im Verfahren zur Ausforschung des
    Beschuldigten auf Verlangen des Opfers und im Hauptverfahren bei Gericht (zur Lesart siehe Spannungen). Für das Rechtsmittelverfahren nennt der Satz keine Stelle: das Ergebnis ist `none` („nicht geregelt“), nicht
    die leere Liste (die „keine Stelle“ hieße).
    * @key p53/abs1/satz1 -/
def stellenFuerEinsicht (abschnitt : Verfahrensabschnitt) (abschlussberichtErstattet verfahrenZurAusforschung opferVerlangt : Bool) : Option (List Stelle) :=
  match abschnitt with
  | .ermittlungsverfahren =>
    some ([Stelle.staatsanwaltschaft] ++ (if abschlussberichtErstattet then [] else [Stelle.kriminalpolizei]) ++ (if verfahrenZurAusforschung && opferVerlangt then [Stelle.gericht] else []))
  | .hauptverfahren => some [Stelle.gericht]
  | .rechtsmittelverfahren => none

/-- § 53 Abs 1 Satz 2: Solange der Beschuldigte in Untersuchungshaft angehalten wird, hat ihm auf Antrag auch das Gericht Akteneinsicht in die im § 52 Abs 2 Z 2 angeführten Aktenstücke zu gewähren.
    * @key p53/abs1/satz2 -/
def gerichtGewaehrtInHaft (inUntersuchungshaft antragGestellt : Bool) : Ausgang := hinreichend (inUntersuchungshaft && antragGestellt)

/-- Wer über die Akteneinsicht und deren Beschränkung entscheidet: die Stelle(n), bei denen die Einsicht begehrt werden kann; soweit das Gesetz das Gericht zur Gewährung im Ermittlungsverfahren verpflichtet (§ 52 Abs 3
    Satz 1, § 53 Abs 1 Satz 2), entscheidet das Gericht auch über deren Beschränkung (RS0134541).
    * Rechtsprechung zu §§ 51 bis 53. -/
def entscheidendeStellen (gerichtGesetzlichVerpflichtet : Bool) (abschnitt : Verfahrensabschnitt) (abschlussberichtErstattet verfahrenZurAusforschung opferVerlangt : Bool) : Option (List Stelle) :=
  if gerichtGesetzlichVerpflichtet then some [Stelle.gericht] else stellenFuerEinsicht abschnitt abschlussberichtErstattet verfahrenZurAusforschung opferVerlangt

/-- § 53 Abs 2 Satz 1: Soweit Akteneinsicht zusteht, ist sie grundsätzlich während der Amtsstunden in den jeweiligen Amtsräumen zu ermöglichen (RS0126343: auch die Augenscheinnahme von Beweisgegenständen).
    * @key p53/abs2/satz1 -/
def einsichtInAmtsraeumen (waehrendAmtsstunden : Bool) : Ausgang := hinreichend waehrendAmtsstunden

/-- § 53 Abs 2 Satz 2: Im Rahmen der technischen Möglichkeiten kann die Einsicht auch über Bildschirm oder im Wege elektronischer Datenübertragung gewährt werden.
    * @key p53/abs2/satz2 -/
def einsichtElektronisch (technischMoeglich : Bool) : Ausgang := hinreichend technischMoeglich

/-- § 53 Abs 2 Satz 3: Es ist unzulässig, dem Beschuldigten oder seinem Vertreter Akten oder Teile davon zur Herstellung von Kopien außerhalb des Amtsgebäudes mitzugeben (RS0126343: auch Parteien und
    Parteienvertretern).
    * @key p53/abs2/satz3 -/
def aktenMitgeben (zurHerstellungVonKopienAusserhalbDesAmtsgebaeudes : Bool) : Ausgang :=
  if zurHerstellungVonKopienAusserhalbDesAmtsgebaeudes then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 53. -/
theorem stellen_beispiele :
    stellenFuerEinsicht .ermittlungsverfahren false false false = some [Stelle.staatsanwaltschaft, Stelle.kriminalpolizei] ∧
    stellenFuerEinsicht .ermittlungsverfahren true false false = some [Stelle.staatsanwaltschaft] ∧
    stellenFuerEinsicht .ermittlungsverfahren true true true = some [Stelle.staatsanwaltschaft, Stelle.gericht] ∧
    stellenFuerEinsicht .hauptverfahren true false false = some [Stelle.gericht] ∧
    entscheidendeStellen true .ermittlungsverfahren false false false = some [Stelle.gericht] ∧
    entscheidendeStellen false .ermittlungsverfahren true false false = some [Stelle.staatsanwaltschaft] ∧
    gerichtGewaehrtInHaft true true = .besteht ∧ gerichtGewaehrtInHaft false true = .nichtGeregelt ∧
    einsichtInAmtsraeumen true = .besteht ∧ einsichtElektronisch true = .besteht ∧ einsichtElektronisch false = .nichtGeregelt ∧
    aktenMitgeben true = .ausgeschlossen ∧ aktenMitgeben false = .nichtGeregelt := by
  decide

/-! ## § 54: Verwertung und Veröffentlichung -/

/-- § 54 Satz 1: Der Beschuldigte und sein Verteidiger sind berechtigt, Informationen, die sie in nicht öffentlicher Verhandlung, bei nicht öffentlicher Beweisaufnahme oder durch Akteneinsicht erlangt haben, im
    Interesse der Verteidigung und anderer überwiegender Interessen zu verwerten.
    * @key p54/t1/satz1 -/
def verwertungBerechtigt (beschuldigterOderVerteidiger nichtOeffentlichErlangt : Bool) (imInteresseDerVerteidigungOderUeberwiegenderInteressen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool (beschuldigterOderVerteidiger && nichtOeffentlichErlangt)) imInteresseDerVerteidigungOderUeberwiegenderInteressen)

/-- § 54 Satz 2: Es ist untersagt, solche Informationen, soweit sie personenbezogene Daten anderer Beteiligter des Verfahrens oder Dritter enthalten und nicht in öffentlicher Verhandlung vorgekommen sind oder sonst
    öffentlich bekannt wurden, in einem Medienwerk oder sonst einer breiten Öffentlichkeit zugänglich zu veröffentlichen, wenn dadurch schutzwürdige Geheimhaltungsinteressen (§ 1 Abs 1 DSG), die gegenüber dem
    öffentlichen Informationsinteresse überwiegen, verletzt würden. Ein generelles Veröffentlichungsverbot der zur Akteneinsicht berechtigten Personen folgt daraus nicht (RS0129845).
    * @key p54/t1/satz2 -/
def veroeffentlichungUntersagt (enthaeltPersonenbezogeneDatenAnderer bereitsOeffentlich breiteOeffentlichkeit : Bool) (geheimhaltungsinteressenUeberwiegen : Wertung) : Ausgang :=
  match Wertung.und (Wertung.ofBool (enthaeltPersonenbezogeneDatenAnderer && !bereitsOeffentlich && breiteOeffentlichkeit)) geheimhaltungsinteressenUeberwiegen with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Der Einspruch wegen Rechtsverletzung (und damit die Erneuerung des Strafverfahrens) steht nur gegen rechtsfehlerhafte Befugnisausübung in Vollziehung der StPO offen; Äußerungen ohne Ausübung von Befehls- und
    Zwangsgewalt zählen nicht dazu (RS0129012, zu § 54 Satz 1).
    * Rechtsprechung zu § 54. -/
def einspruchWegenRechtsverletzung (hoheitlicheBefugnisausuebung : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool hoheitlicheBefugnisausuebung)

/-- Gegen die Verweigerung der Akteneinsicht im Bereich der Anklagebehörde steht der Einspruch wegen Rechtsverletzung (§ 106) und gegen den ablehnenden Gerichtsbeschluss die Beschwerde offen; ohne Einspruch fehlt
    der Antrag auf Erneuerung des Strafverfahrens die Ausschöpfung des Rechtswegs (RS0129345; notwendige Bedingung).
    * Rechtsprechung zu § 53. -/
def rechtswegAusgeschoepft (einspruchErhoben : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool einspruchErhoben)

/-- Dem Verteidiger eines in Untersuchungshaft befindlichen Beschuldigten verspätet gewährte Akteneinsicht verletzt das Grundrecht auf persönliche Freiheit (RS0124741).
    * Rechtsprechung zu § 52 Abs 3. -/
def grundrechtsverletzung (verteidigerDesUntersuchungshaeftlings verspaetetGewaehrt : Bool) : Ausgang :=
  hinreichend (verteidigerDesUntersuchungshaeftlings && verspaetetGewaehrt)

/-- Beispiele zu § 54 und den Rechtsbehelfen. -/
theorem veroeffentlichung_beispiele :
    verwertungBerechtigt true true .ja = .besteht ∧ verwertungBerechtigt true true .nein = .nichtGeregelt ∧ verwertungBerechtigt false true .ja = .nichtGeregelt ∧
    verwertungBerechtigt true false .ja = .nichtGeregelt ∧ verwertungBerechtigt true true .offen = .offen ∧
    veroeffentlichungUntersagt true false true .ja = .ausgeschlossen ∧ veroeffentlichungUntersagt true true true .ja = .nichtGeregelt ∧
    veroeffentlichungUntersagt true false false .ja = .nichtGeregelt ∧ veroeffentlichungUntersagt false false true .ja = .nichtGeregelt ∧
    veroeffentlichungUntersagt true false true .nein = .nichtGeregelt ∧ veroeffentlichungUntersagt true false true .offen = .offen ∧
    einspruchWegenRechtsverletzung true = .nichtGeregelt ∧ einspruchWegenRechtsverletzung false = .ausgeschlossen ∧
    rechtswegAusgeschoepft true = .nichtGeregelt ∧ rechtswegAusgeschoepft false = .ausgeschlossen ∧
    grundrechtsverletzung true true = .besteht ∧ grundrechtsverletzung true false = .nichtGeregelt := by
  decide

/-! ## Brücke zu § 49 Abs 1 Z 3 -/

/-- Die Paragraphen, die dieses Modul für die Akteneinsicht rechnet. -/
def akteneinsichtParagraphen : List Nat := [51, 52, 53]

/-- Brücke: Der Verweis aus § 49 Abs 1 Z 3 (`StPO.Rechte.Beschuldigtenrecht.verweis`) deckt genau die Paragraphen dieses Moduls ab. -/
theorem bruecke_rechte_verweis : Rechte.Beschuldigtenrecht.verweis .akteneinsicht = akteneinsichtParagraphen := by
  decide

/-- Proben zu den Stellen: Das Gericht kommt nur bei Ausforschungsverfahren und Verlangen des Opfers hinzu (beides nötig); im Rechtsmittelverfahren nennt der Text keine Stelle (`none`, nicht die leere Liste). -/
theorem stellen_proben :
    stellenFuerEinsicht .ermittlungsverfahren true true false = some [Stelle.staatsanwaltschaft] ∧ stellenFuerEinsicht .ermittlungsverfahren true false true = some [Stelle.staatsanwaltschaft] ∧
    stellenFuerEinsicht .ermittlungsverfahren false true true = some [Stelle.staatsanwaltschaft, Stelle.kriminalpolizei, Stelle.gericht] ∧
    stellenFuerEinsicht .rechtsmittelverfahren false false false = none ∧ entscheidendeStellen false .rechtsmittelverfahren false false false = none ∧
    entscheidendeStellen true .rechtsmittelverfahren false false false = some [Stelle.gericht] ∧
    entscheidendeStellen false .ermittlungsverfahren true true true = some [Stelle.staatsanwaltschaft, Stelle.gericht] ∧
    entscheidendeStellen false .ermittlungsverfahren true true false = some [Stelle.staatsanwaltschaft] ∧ entscheidendeStellen false .ermittlungsverfahren true false true = some [Stelle.staatsanwaltschaft] := by
  decide

end AustrianLawLean.StPO.Akteneinsicht
