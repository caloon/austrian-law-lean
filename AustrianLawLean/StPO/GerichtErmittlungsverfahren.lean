import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Protokollierung
import AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren
import AustrianLawLean.Grundlagen.Datum

/-!
# Gericht im Ermittlungsverfahren: gerichtliche Beweisaufnahme und Bewilligung von Zwangsmitteln (§§ 104, 105 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 104 (`NOR40164020`), § 105 (`NOR40267171`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84); der Amtsvermerk nach § 95 steht in `StPO.Protokollierung`, der Anlass des Tätigwerdens des Gerichts (§ 98 Abs 2) in `StPO.KriminalpolizeiErmittlungsverfahren`.

Das Modul rechnet, **welche gerichtlichen Beweisaufnahmen das Gericht durchführt, wann es den Antrag abweist und wann es weitere Beweise selbst aufnimmt** (§ 104), **worüber es entscheidet, wann eine bewilligte Maßnahme mit Fristablauf außer Kraft tritt, wann es weitere Ermittlungen anordnet und was bei mündlicher Bewilligung und im Journaldienst gilt** (§ 105).

* **§ 104 StPO:**
  * § 104 Abs 1 Satz 1: „Das Gericht hat die Tatrekonstruktion nach den Bestimmungen des § 150 und die kontradiktorische Vernehmung von Zeugen und Beschuldigten nach den Bestimmungen des § 165 durchzuführen sowie in den Fällen der §§ 101 Abs. 2 und 126 Abs. 5 die beantragten Beweise nach den dafür maßgebenden Bestimmungen aufzunehmen, wobei für den Fall der Beweisaufnahme durch Sachverständige § 55 mit der Maßgabe gilt, dass mangelhafte Begründung der Eignung, das Beweisthema zu klären, zur Unterlassung der Beweisaufnahme nur berechtigt, wenn der Antrag zur Verzögerung gestellt wurde.“
  * § 104 Abs 1 Satz 2: „Das Gericht hat den Antrag mit Beschluss abzuweisen, wenn die gesetzlichen Voraussetzungen für solche Beweisaufnahmen nicht vorliegen.“
  * § 104 Abs 2 Satz 1: „Soweit sich im Rahmen einer gerichtlichen Beweisaufnahme Umstände ergeben, die für die Beurteilung des Tatverdachts bedeutsam sind, kann das Gericht von Amts wegen oder auf Antrag weitere Beweise selbst aufnehmen.“
  * § 104 Abs 2 Satz 2: „Gleiches gilt, wenn dies erforderlich ist, um die Gefahr abzuwenden, dass ein Beweismittel für eine erhebliche Tatsache verloren geht.“
  * § 104 Abs 2 Satz 3: „In diesen Fällen hat das Gericht die Staatsanwaltschaft von der Beweisaufnahme zu verständigen.“
  * § 104 Abs 2 Satz 4: „Die Protokolle über die Beweisaufnahmen hat das Gericht der Staatsanwaltschaft unverzüglich zu übermitteln.“
  * § 104 Abs 2 Satz 5: „Das Gericht kann die Staatsanwaltschaft auch auf die Notwendigkeit der Durchführung bestimmter weiterer Ermittlungen aufmerksam machen.“
* **§ 105 StPO:**
  * § 105 Abs 1 Satz 1: „Das Gericht hat über Anträge auf Verhängung und Fortsetzung der Untersuchungshaft sowie auf Bewilligung bestimmter anderer Zwangsmittel zu entscheiden.“
  * § 105 Abs 1 Satz 2: „Für die Durchführung einer von ihm bewilligten Maßnahme (§ 101 Abs. 3) hat das Gericht eine Frist zu setzen, bei deren ungenütztem Ablauf die Bewilligung außer Kraft tritt.“
  * § 105 Abs 1 Satz 3: „Im Fall einer Anordnung der Ausschreibung zur Festnahme nach § 169 wird in die Frist die Zeit der Gültigkeit der Ausschreibung nicht eingerechnet, doch hat die Staatsanwaltschaft mindestens einmal jährlich zu prüfen, ob die Voraussetzungen der Festnahme noch vorliegen.“
  * § 105 Abs 2 Satz 1: „Soweit dies zur Entscheidung über einen Antrag nach Abs. 1 aus rechtlichen oder tatsächlichen Gründen erforderlich ist, kann das Gericht weitere Ermittlungen durch die Kriminalpolizei anordnen oder von Amts wegen vornehmen.“
  * § 105 Abs 2 Satz 2: „Es kann auch von der Staatsanwaltschaft und der Kriminalpolizei tatsächliche Aufklärungen aus den Akten und die Übermittlung eines Berichts über die Durchführung der bewilligten Maßnahme und der weiteren Ermittlungen verlangen.“
  * § 105 Abs 2 Satz 3: „Nach Verhängung der Untersuchungshaft kann das Gericht anordnen, dass ihm Kopien der im § 52 Abs. 2 Z 2 und 3 angeführten Aktenstücke auch in weiterer Folge übermittelt werden.“
  * § 105 Abs 3 Satz 1: „Wird die Durchführung einer Zwangsmaßnahme durch das Gericht vorläufig mündlich bewilligt, hat das Gericht den wesentlichen Inhalt des Vorbringens der Staatsanwaltschaft und die Gründe für die Dringlichkeit in einem Amtsvermerk (§ 95) festzuhalten.“
  * § 105 Abs 3 Satz 2: „Im Rahmen der Rufbereitschaft oder des Journaldienstes (§ 38, § 39 Gerichtsorganisationsgesetz – GOG, RGBl. 217/1896) darf eine Bewilligung von Zwangsmitteln nur erfolgen, wenn damit nicht bis zum Beginn der nächsten gerichtlichen Dienststunden zugewartet werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 104: 6 Treffer, § 105: 6; alle gespeichert). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: § 104 RS0116590, RS0111316, RW0000013 (OLG Wien) und RS0097199 (Protokollierung und Ton- und Bildaufnahme gerichtlicher Vernehmungen nach der früheren Gliederung der §§ 101, 104 bis 107 und § 162a; heute §§ 96 und 97, siehe `StPO.Protokollierung`); § 105 RS0093026, RS0097530 und RS0097535 (Beweiskraft nicht unterfertigter Protokolle nach der früheren Gliederung; heute § 96 Abs 4).

* **OGH RS0133379** (`ECLI:AT:OGH0002:2020:RS0133379`, Norm StPO § 104 Abs 1 Satz 1): »Verlangt der Beschuldigte gemäß § 126 Abs 5 StPO die Bestellung eines Sachverständigen im Rahmen gerichtlicher Beweisaufnahme, hat das Gericht die Zweckmäßigkeit der Beweisaufnahme nicht zu prüfen. Bei Vorliegen der gesetzlichen Voraussetzungen hat das Gericht einen Sachverständigen daher auch dann mit der Gutachtenserstellung zu beauftragen, wenn es der Ansicht ist, dem Gutachten werde ein Beweiswert (vgl § 55 Abs 2 Z 2 StPO) nicht zukommen.« Das Modell nimmt als Voraussetzung nur die gesetzlichen Voraussetzungen (`beweisaufnahmeDurchzufuehren` mit `beantragtNachParagraph126Abs5`); die Zweckmäßigkeit und der Beweiswert sind keine Voraussetzung.
* **OGH RS0132238** (`ECLI:AT:OGH0002:2018:RS0132238`, Norm StPO § 104 Abs 1 Satz 1): »Dem Einzelrichter (§ 31 Abs 1 Z 1 StPO) steht es im Rahmen gerichtlicher Beweisaufnahme durch einen Sachverständigen offen, mit diesem auch ohne die Parteien zu kommunizieren. Hält er aber die Beteiligung einer Partei an einem Gespräch mit dem Sachverständigen über die weitere Vorgangsweise in Bezug auf den Gutachtensauftrag und darauf gerichtete Anträge für geboten, hat er ‑ um den Zweck gerichtlicher Aufnahme des Sachverständigenbeweises nicht zu konterkarieren ‑ der anderen Partei Gelegenheit zu geben, an diesem Gespräch teilzunehmen.« Das Modell führt die Gelegenheit zur Teilnahme (`gelegenheitZurTeilnahme`).
* **OGH RS0124017** (`ECLI:AT:OGH0002:2008:RS0124017`, Norm StPO § 105 Abs 1 Satz 1): »Der eindeutige Verweis auf die Begründung der staatsanwaltschaftlichen Anordnung, der der Bewilligungsbeschluss überdies unmittelbar angeschlossen ist, stellt methodisch nichts anderes dar als die - ebenfalls zulässige (13 Os 21/01) - Wiedergabe dieses Textes selbst. Der Verweis des Einzelrichters auf die Begründung der Anordnung bedeutet, dass sich der Einzelrichter diese zu Eigen macht und sich damit identifiziert. Dass sich der Einzelrichter anlässlich der gegenständlichen Bewilligung nicht mit den von der Staatsanwaltschaft bejahten Voraussetzungen auseinandergesetzt hätte, kann auf Grund des Verweises nicht unterstellt werden; vom gänzlichen Fehlen einer Begründung kann somit nicht die Rede sein.« Das Modell führt es als vorhandene Begründung (`begruendungDurchVerweisVorhanden`).
* **OGH RS0129394** (`ECLI:AT:OGH0002:2014:RS0129394`, Norm StPO § 105 Abs 2 Satz 1): »Das Erfordernis der Begründung eines Antrags der Staatsanwaltschaft ist allein am Zweck zu messen, dem Gericht eine Tatsachengrundlage für eine rechts‑ und sachrichtige Entscheidung zu vermitteln, wobei die staatsanwaltschaftliche Begründung nicht jenen Anforderungen entsprechen muss, die an einen gerichtlichen Beschluss oder ein Urteil gestellt werden. Bei einem Antrag auf Bewilligung von Zwangsmitteln ergibt sich aus diesen unterschiedlichen Begründungsanforderungen und der in § 105 Abs 2 StPO normierten Ermittlungsbefugnis des Gerichts dessen Pflicht, ungeachtet des Inhalts der Antragsbegründung das Vorliegen der Voraussetzungen für eine beabsichtigte Zwangsmaßnahme inhaltlich zu prüfen. Eine ‑ nur auf mangelhafte Begründung gestützte, ohne Prüfung der inhaltlichen Berechtigung erfolgte ‑ Zurückweisung eines auf deren Bewilligung gerichteten Antrags verletzt daher das Gesetz.« Das Modell führt die Zurückweisung ohne inhaltliche Prüfung in `StaatsanwaltschaftErmittlungsverfahren` (siehe dort, Spannungen); hier ist die Entscheidungspflicht des Gerichts gerechnet (`entscheidungUeberAntrag`).
* **OLG Linz RL0000139** (`ECLI:AT:OLG0459:2013:RL0000139`, Norm StPO § 105 Abs 1 Satz 2): »Die Staatsanwaltschaft hat innerhalb der vom bewilligenden Gericht nach § 105 Abs 1 festgesetzten Frist die gerichtlich bewilligte Maßnahme durchzuführen bzw im Wege der Kriminalpolizei durchführen zu lassen; solange diese Frist nicht abgelaufen ist, kann das bewilligende Gericht auf Antrag der Staatsanwaltschaft eine Veränderung dieser Frist vornehmen. Gemäß § 105 Abs 1 zweiter Satz StPO tritt die Bewilligung nur bei ungenütztem Ablauf der Frist ex lege außer Kraft, sodass nur in diesem Fall (für eine beabsichtigte Fristverlängerung) das Vorliegen der Voraussetzungen für die Erlassung einer (neuen) Anordnung zu prüfen und gegebenenfalls ein neuer Antrag auf gerichtliche Bewilligung iSd § 105 Abs 1 StPO zu stellen wäre.« Das Modell rechnet das Außerkrafttreten nur bei ungenütztem Ablauf (`bewilligungAusserKraftNachFrist`) und die Veränderung der Frist vor ihrem Ablauf (`fristveraenderungMoeglich`).

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nur‘ in der Maßgabe zu § 55 (§ 104 Abs 1 Satz 1 Ende):** Die mangelhafte Begründung der Eignung berechtigt „nur“ bei einem Antrag zur Verzögerung zur Unterlassung; das Modell liest das als notwendige Bedingung (`unterlassungWegenMangelhafterBegruendung`: ohne Verzögerung `ausgeschlossen`, mit Verzögerung nichts allein entschieden).
* **Länge der Frist (§ 105 Abs 1 Satz 2):** Das Gericht setzt die Frist; ihre Länge sagt das Gesetz nicht, das Modell nimmt sie als Eingabe (`durchfuehrungsfristEnde`).
* **‚Nicht eingerechnet‘ (§ 105 Abs 1 Satz 3):** Die Zeit der Gültigkeit der Ausschreibung wird nicht in die Frist eingerechnet; das Modell liest das als Verlängerung der Frist um diese Tage (`durchfuehrungsfristEnde` mit `ausschreibungsTage`).
* **‚Mindestens einmal jährlich‘ (§ 105 Abs 1 Satz 3):** Die nächste Prüfung ist spätestens ein Jahr nach der letzten fällig (`Datum.plusJahre 1`); ob die Prüfung an einem freien Tag auf den nächsten Werktag verschoben wird, sagt der Text nicht, das Modell verschiebt nicht (`jahrespruefungFaellig`).
* **‚Zwangsmittel‘ (§ 105 Abs 1 Satz 1):** Welche ‚bestimmten anderen Zwangsmittel‘ das Gericht bewilligt, regeln die jeweiligen Bestimmungen; das Modell nimmt den Bewilligungsgegenstand als Eingabe (`Bewilligungsgegenstand`).

## Befunde

* **Gerichtliche Beweisaufnahme (`gerichtliche_beweisaufnahme_beispiele`):** Das Gericht nimmt die Beweise auf, wenn die gesetzlichen Voraussetzungen vorliegen, und weist sonst den Antrag mit Beschluss ab; weitere Beweise nimmt es bei bedeutsamen Umständen oder drohendem Beweismittelverlust auf; die Staatsanwaltschaft ist zu verständigen und erhält die Protokolle.
* **Bewilligung (`bewilligung_abs1_beispiele`, `bewilligung_abs2_abs3_beispiele`, `gericht_von_amts_wegen_taetig`):** Die Bewilligung tritt bei ungenütztem Fristablauf außer Kraft; die Frist kann vorher verändert werden; die Ausschreibung zur Festnahme hemmt sie und wird jährlich geprüft; im Journaldienst nur bei Dringlichkeit.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

* @nicht-modelliert p104/abs2/satz5: Befugnis des Gerichts, die Staatsanwaltschaft auf die Notwendigkeit weiterer Ermittlungen „aufmerksam zu machen“; ohne Voraussetzung, Frist oder Rechtsfolge.
* @nicht-modelliert p105/abs2/satz2: Befugnis des Gerichts, von der Staatsanwaltschaft und der Kriminalpolizei Aufklärungen aus den Akten und einen Bericht zu verlangen; der Text nennt weder Voraussetzung noch Frist noch Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104, 105 StPO, OGH RS0133379, RS0132238, RS0124017, RS0129394, OLG RL0000139 | `gerichtliche_beweisaufnahme_beispiele`, `bewilligung_abs1_beispiele`, `bewilligung_abs2_abs3_beispiele`, `gericht_von_amts_wegen_taetig`

namespace AustrianLawLean.StPO.GerichtErmittlungsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.Protokollierung (Amtsvermerkinhalt Vermerkmangel vermerkMaengel)
open AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren (gerichtTaetig Gerichtsanlass)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 104: Gerichtliche Beweisaufnahme -/

/-- Die Beweisaufnahmen, die das Gericht im Ermittlungsverfahren durchzuführen hat (§ 104 Abs 1 Satz 1): die Tatrekonstruktion (§ 150), die kontradiktorische Vernehmung (§ 165), die beantragten Beweise in den Fällen des § 101 Abs 2 und des § 126 Abs 5, oder eine andere Beweisaufnahme. -/
inductive Beweisaufnahmeart where
  | tatrekonstruktion
  | kontradiktorischeVernehmung
  | beantragtNachParagraph101Abs2
  | beantragtNachParagraph126Abs5
  | andere
  deriving DecidableEq, Repr

/-- § 104 Abs 1 Satz 1: Das Gericht hat die Tatrekonstruktion nach § 150 und die kontradiktorische Vernehmung von Zeugen und Beschuldigten nach § 165 durchzuführen sowie in den Fällen der §§ 101 Abs 2 und 126 Abs 5 die beantragten Beweise nach den dafür maßgebenden Bestimmungen aufzunehmen.
    Liegen die Voraussetzungen der maßgebenden Bestimmungen vor (`ja`), besteht die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`; die Rechtsfolge fehlender Voraussetzungen steht in Satz 2). Eine andere Beweisaufnahme regelt der Satz nicht.
    Verlangt der Beschuldigte nach § 126 Abs 5 einen Sachverständigen, hat das Gericht die Zweckmäßigkeit nicht zu prüfen, auch wenn es meint, dem Gutachten komme kein Beweiswert zu (RS0133379): Die Zweckmäßigkeit ist keine Voraussetzung.
    * @key p104/abs1/satz1 -/
def beweisaufnahmeDurchzufuehren (art : Beweisaufnahmeart) (gesetzlicheVoraussetzungenVorliegen : Wertung) : Ausgang :=
  match art with
  | .andere => .nichtGeregelt
  | .tatrekonstruktion | .kontradiktorischeVernehmung | .beantragtNachParagraph101Abs2 | .beantragtNachParagraph126Abs5 => vonWertungHinreichend gesetzlicheVoraussetzungenVorliegen

/-- § 104 Abs 1 Satz 2: Das Gericht hat den Antrag mit Beschluss abzuweisen, wenn die gesetzlichen Voraussetzungen für solche Beweisaufnahmen nicht vorliegen (`besteht`); liegen sie vor, sagt der Satz nichts (`nichtGeregelt`). Die Form des Beschlusses regelt `StPO.Beschluesse` (§ 86).
    * @key p104/abs1/satz2 -/
def antragAbzuweisen (gesetzlicheVoraussetzungenVorliegen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht gesetzlicheVoraussetzungenVorliegen)

/-- § 104 Abs 1 Satz 1 am Ende: Für die Beweisaufnahme durch Sachverständige gilt § 55 mit der Maßgabe, dass eine mangelhafte Begründung der Eignung, das Beweisthema zu klären, zur Unterlassung der Beweisaufnahme „nur“ berechtigt, wenn der Antrag zur Verzögerung gestellt wurde.
    Ist die Begründung mangelhaft und der Antrag nicht zur Verzögerung gestellt, berechtigt der Mangel nicht zur Unterlassung (`ausgeschlossen`); wurde er zur Verzögerung gestellt, ist das eine notwendige, keine hinreichende Bedingung (`nichtGeregelt`); ohne mangelhafte Begründung gilt die Maßgabe nicht (`nichtGeregelt`). Ein feststehendes Ergebnis schlägt `offen`.
    * @key p104/abs1/satz1 -/
def unterlassungWegenMangelhafterBegruendung (begruendungDerEignungMangelhaft antragZurVerzoegerungGestellt : Wertung) : Ausgang :=
  match begruendungDerEignungMangelhaft, antragZurVerzoegerungGestellt with
  | .nein, _ => .nichtGeregelt
  | _, .ja => .nichtGeregelt
  | .ja, .nein => .ausgeschlossen
  | _, _ => .offen

/-- Gelegenheit zur Teilnahme an einem Gespräch des Einzelrichters mit dem Sachverständigen (RS0132238, zu § 104 Abs 1 Satz 1): Der Einzelrichter darf bei gerichtlicher Beweisaufnahme durch einen Sachverständigen auch ohne die Parteien mit diesem kommunizieren; hält er aber die Beteiligung einer Partei an einem Gespräch über die weitere Vorgangsweise für geboten,
    hat er der anderen Partei Gelegenheit zu geben, daran teilzunehmen (`besteht`). Ist die Beteiligung nicht geboten, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 104 Abs 1. -/
def gelegenheitZurTeilnahme (beteiligungEinerParteiGeboten : Wertung) : Ausgang :=
  vonWertungHinreichend beteiligungEinerParteiGeboten

/-- § 104 Abs 2 Satz 1 und 2: Ergeben sich im Rahmen einer gerichtlichen Beweisaufnahme Umstände, die für die Beurteilung des Tatverdachts bedeutsam sind, kann das Gericht von Amts wegen oder auf Antrag weitere Beweise selbst aufnehmen (Satz 1); gleiches gilt, wenn dies erforderlich ist, um die Gefahr abzuwenden,
    dass ein Beweismittel für eine erhebliche Tatsache verloren geht (Satz 2). Gilt eines von beiden (`ja`), besteht die Befugnis (`besteht`; Kleene-`oder`); sonst sagt der Absatz nichts (`nichtGeregelt`); außerhalb einer gerichtlichen Beweisaufnahme gilt er nicht.
    * @key p104/abs2/satz1
    * @key p104/abs2/satz2 -/
def weitereBeweiseAufnehmen (imRahmenGerichtlicherBeweisaufnahme : Bool) (umstaendeBedeutsamFuerTatverdacht verlustGefahrFuerBeweismittel : Wertung) : Ausgang :=
  if imRahmenGerichtlicherBeweisaufnahme then vonWertungHinreichend (Wertung.oder umstaendeBedeutsamFuerTatverdacht verlustGefahrFuerBeweismittel) else .nichtGeregelt

/-- Was nach einer gerichtlichen Beweisaufnahme im Ermittlungsverfahren fehlt (§ 104 Abs 2 Satz 3 und 4). -/
inductive Uebermittlungsmangel where
  | staatsanwaltschaftNichtVerstaendigt
  | protokolleNichtUebermittelt
  deriving DecidableEq, Repr

/-- § 104 Abs 2 Satz 3 und 4: In den Fällen weiterer Beweisaufnahmen nach Satz 1 und 2 hat das Gericht die Staatsanwaltschaft von der Beweisaufnahme zu verständigen (Satz 3); die Protokolle über die Beweisaufnahmen hat es der Staatsanwaltschaft unverzüglich zu übermitteln (Satz 4).
    Die Funktion zählt auf, was fehlt: die Verständigung nur bei weiteren Beweisaufnahmen nach Abs 2, die Übermittlung der Protokolle bei jeder Beweisaufnahme.
    * @key p104/abs2/satz3
    * @key p104/abs2/satz4 -/
def uebermittlungsMaengel (weitereBeweiseNachAbs2Aufgenommen staatsanwaltschaftVerstaendigt protokolleUebermittelt : Bool) : List Uebermittlungsmangel :=
  (if weitereBeweiseNachAbs2Aufgenommen && !staatsanwaltschaftVerstaendigt then [.staatsanwaltschaftNichtVerstaendigt] else []) ++
  (if protokolleUebermittelt then [] else [.protokolleNichtUebermittelt])

/-- Beispiele zu § 104: Das Gericht nimmt die Beweise bei den Tatrekonstruktionen, kontradiktorischen Vernehmungen und beantragten Beweisen nach §§ 101 Abs 2 und 126 Abs 5 auf, wenn die Voraussetzungen vorliegen, und weist sonst den Antrag mit Beschluss ab; die mangelhafte Begründung der Eignung berechtigt nur bei einem Antrag zur Verzögerung zur Unterlassung
    (sonst nicht); die weiteren Beweise bei bedeutsamen Umständen oder Beweismittelverlust; die Verständigung und die Übermittlung der Protokolle. -/
theorem gerichtliche_beweisaufnahme_beispiele :
    beweisaufnahmeDurchzufuehren .tatrekonstruktion .ja = .besteht ∧ beweisaufnahmeDurchzufuehren .kontradiktorischeVernehmung .ja = .besteht ∧
    beweisaufnahmeDurchzufuehren .beantragtNachParagraph101Abs2 .ja = .besteht ∧ beweisaufnahmeDurchzufuehren .beantragtNachParagraph126Abs5 .ja = .besteht ∧
    beweisaufnahmeDurchzufuehren .beantragtNachParagraph126Abs5 .nein = .nichtGeregelt ∧ beweisaufnahmeDurchzufuehren .tatrekonstruktion .offen = .offen ∧ beweisaufnahmeDurchzufuehren .andere .ja = .nichtGeregelt ∧
    antragAbzuweisen .nein = .besteht ∧ antragAbzuweisen .ja = .nichtGeregelt ∧ antragAbzuweisen .offen = .offen ∧
    unterlassungWegenMangelhafterBegruendung .ja .nein = .ausgeschlossen ∧ unterlassungWegenMangelhafterBegruendung .ja .ja = .nichtGeregelt ∧
    unterlassungWegenMangelhafterBegruendung .nein .nein = .nichtGeregelt ∧ unterlassungWegenMangelhafterBegruendung .offen .nein = .offen ∧
    unterlassungWegenMangelhafterBegruendung .ja .offen = .offen ∧ unterlassungWegenMangelhafterBegruendung .nein .offen = .nichtGeregelt ∧ unterlassungWegenMangelhafterBegruendung .offen .ja = .nichtGeregelt ∧
    gelegenheitZurTeilnahme .ja = .besteht ∧ gelegenheitZurTeilnahme .nein = .nichtGeregelt ∧
    weitereBeweiseAufnehmen true .ja .nein = .besteht ∧ weitereBeweiseAufnehmen true .nein .ja = .besteht ∧ weitereBeweiseAufnehmen true .nein .nein = .nichtGeregelt ∧
    weitereBeweiseAufnehmen true .offen .ja = .besteht ∧ weitereBeweiseAufnehmen true .offen .nein = .offen ∧ weitereBeweiseAufnehmen false .ja .ja = .nichtGeregelt ∧
    uebermittlungsMaengel true true true = [] ∧ uebermittlungsMaengel true false true = [.staatsanwaltschaftNichtVerstaendigt] ∧
    uebermittlungsMaengel false false true = [] ∧ uebermittlungsMaengel false false false = [.protokolleNichtUebermittelt] ∧
    uebermittlungsMaengel true false false = [.staatsanwaltschaftNichtVerstaendigt, .protokolleNichtUebermittelt] := by
  decide

/-! ## § 105: Bewilligung von Zwangsmitteln -/

/-- Worüber das Gericht nach § 105 Abs 1 Satz 1 zu entscheiden hat: Anträge auf Verhängung der Untersuchungshaft, auf Fortsetzung der Untersuchungshaft, auf Bewilligung bestimmter anderer Zwangsmittel, oder etwas anderes. -/
inductive Bewilligungsgegenstand where
  | verhaengungUntersuchungshaft
  | fortsetzungUntersuchungshaft
  | bestimmtesAnderesZwangsmittel
  | andere
  deriving DecidableEq, Repr

/-- § 105 Abs 1 Satz 1: Das Gericht hat über Anträge auf Verhängung und Fortsetzung der Untersuchungshaft sowie auf Bewilligung bestimmter anderer Zwangsmittel zu entscheiden: Für diese Anträge besteht die Entscheidungspflicht des Gerichts (`besteht`), für die entscheidende Stelle `Gericht`;
    jede andere Stelle und jeder andere Gegenstand ist nicht geregelt (`nichtGeregelt`).
    Das Gericht prüft den Antrag trotz mangelhafter Begründung inhaltlich (RS0129394, zu § 105 Abs 2): Eine nur auf mangelhafte Begründung gestützte Zurückweisung ohne Prüfung verletzt das Gesetz; das ist die Sicht des OGH, der das OLG Graz (RG0000080) widerspricht (beide Sichten: `StaatsanwaltschaftErmittlungsverfahren.zurueckweisungWegenBegruendung`).
    * @key p105/abs1/satz1 -/
def entscheidungUeberAntrag (g : Bewilligungsgegenstand) (entscheidende : Stelle) : Ausgang :=
  match g with
  | .verhaengungUntersuchungshaft | .fortsetzungUntersuchungshaft | .bestimmtesAnderesZwangsmittel => if entscheidende = .gericht then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Der Bewilligungsbeschluss begründet sich durch Verweis (RS0124017, zu § 105 Abs 1): Der eindeutige Verweis auf die Begründung der staatsanwaltschaftlichen Anordnung, der der Bewilligungsbeschluss überdies unmittelbar angeschlossen ist, ist nichts anderes als die Wiedergabe des Textes; es kann nicht von einem gänzlichen Fehlen einer Begründung die Rede sein (`besteht`: eine Begründung ist vorhanden).
    Fehlt eine der beiden Eigenschaften, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 105 Abs 1. -/
def begruendungDurchVerweisVorhanden (eindeutigerVerweisAufBegruendungDerAnordnung anordnungUnmittelbarAngeschlossen : Bool) : Ausgang :=
  if eindeutigerVerweisAufBegruendungDerAnordnung && anordnungUnmittelbarAngeschlossen then .besteht else .nichtGeregelt

/-- Das Ende der vom Gericht gesetzten Frist zur Durchführung der bewilligten Maßnahme (§ 105 Abs 1 Satz 2 und 3): `fristTage` ab dem Tag der Bewilligung (`Fristberechnung84.fristende`), im Fall einer Ausschreibung zur Festnahme nach § 169 um die Tage der Gültigkeit der Ausschreibung verlängert,
    weil diese „nicht eingerechnet“ wird (Satz 3; ohne Ausschreibung null Tage). -/
def durchfuehrungsfristEnde (k : Fristkalender) (bewilligung : Tag) (fristTage ausschreibungsTage : Nat) : Tag := fristende k bewilligung (fristTage + ausschreibungsTage)

/-- § 105 Abs 1 Satz 2: Für die Durchführung einer bewilligten Maßnahme (§ 101 Abs 3) hat das Gericht eine Frist zu setzen, bei deren „ungenütztem Ablauf“ die Bewilligung außer Kraft tritt. Die Bewilligung tritt außer Kraft (`besteht`), wenn die Maßnahme nicht bis zum Fristende durchgeführt wurde und das Fristende vorbei ist (`heute` nach dem Fristende);
    wurde sie bis zum Fristende durchgeführt oder läuft die Frist noch, sagt der Satz nichts (`nichtGeregelt`). Die Bewilligung tritt nur bei ungenütztem Ablauf außer Kraft (RL0000139): Wurde die Maßnahme durchgeführt, tritt sie nicht wegen des Fristablaufs außer Kraft.
    * @key p105/abs1/satz2
    * @key p105/abs1/satz3 -/
def bewilligungAusserKraftNachFrist (fristEnde : Tag) (durchgefuehrtAm : Option Tag) (heute : Tag) : Ausgang :=
  match durchgefuehrtAm with
  | some d => if d ≤ fristEnde then .nichtGeregelt else .besteht
  | none => if fristEnde < heute then .besteht else .nichtGeregelt

/-- Die Verlängerung der Durchführungsfrist (RL0000139, zu § 105 Abs 1 Satz 2): Solange die Frist nicht abgelaufen ist, kann das bewilligende Gericht auf Antrag der Staatsanwaltschaft eine Veränderung der Frist vornehmen (`besteht`);
    ist sie abgelaufen, tritt die Bewilligung außer Kraft und ein neuer Antrag auf Bewilligung wäre zu stellen (`nichtGeregelt` für die Veränderung der alten Frist).
    * Rechtsprechung zu § 105 Abs 1 Satz 2. -/
def fristveraenderungMoeglich (antragStaatsanwaltschaft : Bool) (fristEnde heute : Tag) : Ausgang :=
  if antragStaatsanwaltschaft && heute ≤ fristEnde then .besteht else .nichtGeregelt

/-- § 105 Abs 1 Satz 3: Im Fall einer Anordnung der Ausschreibung zur Festnahme nach § 169 hat die Staatsanwaltschaft „mindestens einmal jährlich“ zu prüfen, ob die Voraussetzungen der Festnahme noch vorliegen. Die nächste Prüfung ist spätestens ein Jahr nach der letzten fällig (`Datum.plusJahre`, 12 Monate);
    die Prüfung ist fällig, wenn `heute` nach diesem Tag liegt. Der Tag der letzten Prüfung ist ein Kalendertag (`Datum.gueltig`): ein unmöglicher Tag lässt sich nicht eingeben.
    * @key p105/abs1/satz3 -/
def jahrespruefungFaellig (letztePruefung : { d : Datum // d.gueltig = true }) (heute : Tag) : Bool := decide ((letztePruefung.val.plusJahre 1).toTag < heute)

/-- Beispiele zu § 105 Abs 1: Das Gericht entscheidet über die genannten Anträge, die Staatsanwaltschaft nicht; der Verweis auf die Begründung der Anordnung genügt nur, wenn er eindeutig ist und die Anordnung angeschlossen ist; die Frist von 14 Tagen ab der Bewilligung am Montag, dem 7. Dezember 2026, endet am Montag, dem 21. Dezember 2026,
    mit 30 Tagen Ausschreibung am Mittwoch, dem 20. Jänner 2027; die Bewilligung tritt nur bei ungenütztem Ablauf außer Kraft; die Frist kann nur vor Ablauf verändert werden; die jährliche Prüfung nach einem Jahr. -/
theorem bewilligung_abs1_beispiele :
    entscheidungUeberAntrag .verhaengungUntersuchungshaft .gericht = .besteht ∧ entscheidungUeberAntrag .fortsetzungUntersuchungshaft .gericht = .besteht ∧
    entscheidungUeberAntrag .bestimmtesAnderesZwangsmittel .gericht = .besteht ∧ entscheidungUeberAntrag .verhaengungUntersuchungshaft .staatsanwaltschaft = .nichtGeregelt ∧
    entscheidungUeberAntrag .andere .gericht = .nichtGeregelt ∧
    begruendungDurchVerweisVorhanden true true = .besteht ∧ begruendungDurchVerweisVorhanden true false = .nichtGeregelt ∧ begruendungDurchVerweisVorhanden false true = .nichtGeregelt ∧
    durchfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 7) 14 0 = tagNr 2026 12 21 ∧ durchfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 7) 14 30 = tagNr 2027 1 20 ∧
    bewilligungAusserKraftNachFrist (tagNr 2026 12 21) none (tagNr 2026 12 22) = .besteht ∧ bewilligungAusserKraftNachFrist (tagNr 2026 12 21) none (tagNr 2026 12 21) = .nichtGeregelt ∧
    bewilligungAusserKraftNachFrist (tagNr 2026 12 21) (some (tagNr 2026 12 21)) (tagNr 2026 12 30) = .nichtGeregelt ∧ bewilligungAusserKraftNachFrist (tagNr 2026 12 21) (some (tagNr 2026 12 22)) (tagNr 2026 12 30) = .besteht ∧
    fristveraenderungMoeglich true (tagNr 2026 12 21) (tagNr 2026 12 21) = .besteht ∧ fristveraenderungMoeglich true (tagNr 2026 12 21) (tagNr 2026 12 22) = .nichtGeregelt ∧
    fristveraenderungMoeglich false (tagNr 2026 12 21) (tagNr 2026 12 10) = .nichtGeregelt ∧
    jahrespruefungFaellig ⟨⟨2026, 3, 15⟩, by decide⟩ (tagNr 2027 3 16) = true ∧ jahrespruefungFaellig ⟨⟨2026, 3, 15⟩, by decide⟩ (tagNr 2027 3 15) = false := by
  decide +kernel

/-- § 105 Abs 2 Satz 1: Soweit dies zur Entscheidung über einen Antrag nach Abs 1 aus rechtlichen oder tatsächlichen Gründen erforderlich ist, kann das Gericht weitere Ermittlungen durch die Kriminalpolizei anordnen oder von Amts wegen vornehmen: Ist es erforderlich, besteht die Befugnis (`besteht`);
    ist es nicht erforderlich, reicht sie nicht weiter (`ausgeschlossen`, „soweit“); ein feststehendes `nein` schlägt `offen`.
    * @key p105/abs2/satz1 -/
def weitereErmittlungenDesGerichts (erforderlichFuerEntscheidungUeberAntrag : Wertung) : Ausgang :=
  vonWertungAusloesend erforderlichFuerEntscheidungUeberAntrag

/-- § 105 Abs 2 Satz 3: Nach Verhängung der Untersuchungshaft kann das Gericht anordnen, dass ihm Kopien der in § 52 Abs 2 Z 2 und 3 angeführten Aktenstücke auch in weiterer Folge übermittelt werden (`besteht`); vor der Verhängung der Untersuchungshaft sagt der Satz nichts (`nichtGeregelt`).
    * @key p105/abs2/satz3 -/
def kopienUebermittelnLassen (untersuchungshaftVerhaengt : Bool) : Ausgang :=
  if untersuchungshaftVerhaengt then .besteht else .nichtGeregelt

/-- Was dem Amtsvermerk über eine vorläufig mündlich bewilligte Zwangsmaßnahme fehlt (§ 105 Abs 3 Satz 1): ein Mangel nach § 95 oder die Angabe des Vorbringens oder der Dringlichkeitsgründe. -/
inductive Bewilligungsvermerkmangel where
  | allgemeinNachParagraph95 (m : Vermerkmangel)
  | wesentlicherInhaltDesVorbringensFehlt
  | gruendeFuerDringlichkeitFehlen
  deriving DecidableEq, Repr

/-- § 105 Abs 3 Satz 1: Wird die Durchführung einer Zwangsmaßnahme durch das Gericht vorläufig mündlich bewilligt, hat das Gericht den wesentlichen Inhalt des Vorbringens der Staatsanwaltschaft und die Gründe für die Dringlichkeit in einem Amtsvermerk (§ 95) festzuhalten.
    Die Funktion zählt auf, was dem Amtsvermerk fehlt: die Mängel nach § 95 (Brücke `Protokollierung.vermerkMaengel`) und die beiden Inhalte des Satzes.
    * @key p105/abs3/satz1 -/
def bewilligungsvermerkMaengel (v : Amtsvermerkinhalt) (haeltVorbringenFest haeltGruendeDerDringlichkeitFest : Bool) : List Bewilligungsvermerkmangel :=
  (vermerkMaengel v).map Bewilligungsvermerkmangel.allgemeinNachParagraph95 ++
  (if haeltVorbringenFest then [] else [.wesentlicherInhaltDesVorbringensFehlt]) ++
  (if haeltGruendeDerDringlichkeitFest then [] else [.gruendeFuerDringlichkeitFehlen])

/-- § 105 Abs 3 Satz 2: Im Rahmen der Rufbereitschaft oder des Journaldienstes (§§ 38, 39 GOG) darf eine Bewilligung von Zwangsmitteln „nur“ erfolgen, wenn damit nicht bis zum Beginn der nächsten gerichtlichen Dienststunden zugewartet werden kann: Kann zugewartet werden (`ja`), ist die Bewilligung `ausgeschlossen`;
    kann nicht zugewartet werden, entscheidet der Satz allein nichts (`nichtGeregelt`: notwendige Bedingung). Außerhalb von Rufbereitschaft und Journaldienst gilt der Satz nicht (`nichtGeregelt`).
    * @key p105/abs3/satz2 -/
def bewilligungImJournaldienstZulaessig (imJournaldienstOderRufbereitschaft : Bool) (zuwartenBisDienststundenMoeglich : Wertung) : Ausgang :=
  if imJournaldienstOderRufbereitschaft then vonWertungNotwendig (Wertung.nicht zuwartenBisDienststundenMoeglich) else .nichtGeregelt

/-- Brücke zu § 98 Abs 2: Das Gericht wird im Ermittlungsverfahren von Amts wegen nach den §§ 104 und 105 Abs 2 tätig; diese Befugnisse sind hier gerechnet (`weitereBeweiseAufnehmen`, `weitereErmittlungenDesGerichts`; `KriminalpolizeiErmittlungsverfahren.gerichtTaetig`). -/
theorem gericht_von_amts_wegen_taetig :
    gerichtTaetig .vonAmtswegenNachParagraph104 = .besteht ∧ gerichtTaetig .vonAmtswegenNachParagraph105Abs2 = .besteht ∧
    weitereBeweiseAufnehmen true .ja .nein = .besteht ∧ weitereErmittlungenDesGerichts .ja = .besteht := by
  decide

/-- Beispiele zu § 105 Abs 2 und 3: Weitere Ermittlungen, soweit erforderlich; Kopien nach der Verhängung der Untersuchungshaft; der Amtsvermerk über die mündliche Bewilligung enthält Vorbringen und Dringlichkeit (mit den Mängeln nach § 95); im Journaldienst darf nur bewilligt werden, wenn nicht zugewartet werden kann. -/
theorem bewilligung_abs2_abs3_beispiele :
    weitereErmittlungenDesGerichts .ja = .besteht ∧ weitereErmittlungenDesGerichts .nein = .ausgeschlossen ∧ weitereErmittlungenDesGerichts .offen = .offen ∧
    kopienUebermittelnLassen true = .besteht ∧ kopienUebermittelnLassen false = .nichtGeregelt ∧
    bewilligungsvermerkMaengel ⟨true, true, true⟩ true true = [] ∧ bewilligungsvermerkMaengel ⟨true, true, true⟩ false true = [.wesentlicherInhaltDesVorbringensFehlt] ∧
    bewilligungsvermerkMaengel ⟨true, true, true⟩ true false = [.gruendeFuerDringlichkeitFehlen] ∧
    bewilligungsvermerkMaengel ⟨true, true, false⟩ true true = [.allgemeinNachParagraph95 .unterschriftDesAufnehmendenOrgansFehlt] ∧
    bewilligungsvermerkMaengel ⟨false, false, false⟩ false false =
      [.allgemeinNachParagraph95 .nichtSchriftlich, .allgemeinNachParagraph95 .unterschriftDesAufnehmendenOrgansFehlt, .wesentlicherInhaltDesVorbringensFehlt, .gruendeFuerDringlichkeitFehlen] ∧
    bewilligungImJournaldienstZulaessig true .ja = .ausgeschlossen ∧ bewilligungImJournaldienstZulaessig true .nein = .nichtGeregelt ∧
    bewilligungImJournaldienstZulaessig true .offen = .offen ∧ bewilligungImJournaldienstZulaessig false .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.GerichtErmittlungsverfahren
