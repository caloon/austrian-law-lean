import AustrianLawLean.StPO.AufbereitungAuswertungDaten
import AustrianLawLean.StPO.EinspruchRechtsverletzung
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Beweisantraege

/-!
# Verwahrung der Originalsicherung und der Daten, Rechtsschutzbeauftragter bei der Beschlagnahme von Datenträgern und Daten (§§ 115k, 115l StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 115k (`NOR40267216`), § 115l (`NOR40270828`).

Das Modul rechnet, **wie Originalsicherung, Arbeitskopie und das Ergebnis der Datenaufbereitung zu sichern, aufzubewahren und zu verwahren sind** (§ 115k) und **was dem Rechtsschutzbeauftragten bei der Beschlagnahme von Datenträgern und Daten zusteht** (§ 115l): Aufgabe, Information, Ermächtigung bei geschützten Personen, Einsicht, Überwachung, Beschwerde und Einspruch, Vernichtungsantrag und Einsicht nach Beendigung. Die Aufbereitung und Auswertung selbst (§§ 115h, 115i) steht in `StPO.AufbereitungAuswertungDaten`, das Amt des Rechtsschutzbeauftragten (§ 47a) in `StPO.Rechtsschutzbeauftragter`.

Zitate:
* **§ 115k StPO:**
  * § 115k Satz 1: „Die Originalsicherung und die Arbeitskopie sind auf geeignete Art und Weise gegen unbefugte Einsichtnahme oder Veränderung zu sichern und bis zur rechtskräftigen Beendigung des Strafverfahrens aufzubewahren; auf die Originalsicherung und Arbeitskopie darf außer im Fall des § 115f Abs. 5 nicht zugegriffen werden; im Übrigen ist eine Einsichtnahme unzulässig.“
  * § 115k Satz 2: „Für die Verwahrung von Datenträgern, sofern sie nicht zurückgestellt werden können, und des Ergebnisses der Datenaufbereitung (§ 109 Z 2e) hat im Fall einer Aufbereitung der Daten durch die Kriminalpolizei bis zur Berichterstattung über die abschließende Auswertung der Daten (§ 115i) diese, danach die Staatsanwaltschaft zu sorgen.“
* **§ 115l StPO:**
  * § 115l Abs 1 Satz 1: „Dem Rechtsschutzbeauftragten obliegt die Prüfung und Kontrolle der Anordnung, Genehmigung, Bewilligung und Durchführung einer Beschlagnahme von Datenträgern und Daten (§ 109 Z 2a).“
  * § 115l Abs 1 Satz 2: „Im Fall einer Antragstellung nach § 115f hat die Staatsanwaltschaft den Rechtsschutzbeauftragten samt einer Ausfertigung dieses Antrags und der Bewilligung ehestmöglich zu informieren.“
  * § 115l Abs 1 Satz 3: „Richtet sich die Beschlagnahme von Datenträgern und Daten gegen eine Person, deren Vernehmung als Zeuge gemäß § 155 Abs. l Z l verboten ist, oder die gemäß § 157 Abs. 1 Z 2 bis 4 berechtigt ist, die Aussage zu verweigern, hat sie dem Rechtsschutzbeauftragten zugleich mit dem Antrag auf gerichtliche Bewilligung eine Ausfertigung dieses Antrags samt Kopien aller Aktenstücke, die für die Beurteilung der Anordnungsgründe von Bedeutung sein können, zu übermitteln und um Ermächtigung zur Antragstellung zu ersuchen.“
  * § 115l Abs 1 Satz 4: „Eine Ermächtigung darf der Rechtsschutzbeauftragte nur erteilen, wenn besonders schwerwiegende Gründe vorliegen, die diesen Eingriff verhältnismäßig erscheinen lassen; § 144 Abs. 1 und Abs. 3 gilt sinngemäß.“
  * § 115l Abs 2: „Die Staatsanwaltschaft und die Kriminalpolizei haben dem Rechtsschutzbeauftragten bei der Wahrnehmung seiner Aufgaben jederzeit Einblick in alle erforderlichen Akten, Unterlagen und Daten zu gewähren, die der Dokumentation der Durchführung dienen, ihm auf Verlangen Kopien oder Ausfertigungen einzelner Aktenstücke unentgeltlich auszufolgen und alle erforderlichen Auskünfte zu erteilen; insofern kann ihm gegenüber eine gesetzliche Pflicht zur Geheimhaltung nicht geltend gemacht werden.“
  * § 115l Abs 3 Satz 1: „Dem Rechtsschutzbeauftragten ist jederzeit Gelegenheit zu geben, die Aufbereitung von Daten (§ 115h) und die Auswertung von Daten (§ 115i) zu überwachen sowie alle Räume zu betreten, in denen Originalsicherungen, Arbeitskopien, Datenträger und Ergebnisse der Datenaufbereitung aufbewahrt sowie die Aufbereitung von Daten vorgenommen werden.“
  * § 115l Abs 3 Satz 2: „Er hat insbesondere darauf zu achten, dass bei der Aufbereitung und der Auswertung von Daten die Anordnung und die gerichtliche Bewilligung nicht überschritten werden.“
  * § 115l Abs 3 Satz 3: „Auf Anregung der Staatsanwaltschaft kann der Rechtsschutzbeauftragte die in dieser Bestimmung genannten Prüfungen vornehmen; ein Recht auf Anregung kommt auch dem Beschuldigten, dem Opfer und von der Ermittlungsmaßnahme Betroffenen zu (§ 55).“
  * § 115l Abs 3 Satz 4: „Der Rechtsschutzbeauftragte hat mitzuteilen, ob er einer solchen Anregung nachkommt; diese Mitteilung hat eine Begründung zu enthalten.“
  * § 115l Abs 4: „Dem Rechtsschutzbeauftragten steht Beschwerde gegen die Bewilligung der im Abs. 1 genannten Ermittlungsmaßnahme und Einspruch gegen deren Anordnung und Durchführung zu; dieses Recht erlischt mit dem Ablauf der Rechtsmittelfrist des Beschuldigten.“
  * § 115l Abs 5 Satz 1: „Der Rechtsschutzbeauftragte ist berechtigt, die Vernichtung von Daten (§ 115i Abs. 5) zu beantragen.“
  * § 115l Abs 5 Satz 2: „Beabsichtigt die Staatsanwaltschaft, einem solchen Antrag des Rechtsschutzbeauftragten nicht nachzukommen, so hat sie unverzüglich die Entscheidung des Gerichts einzuholen.“
  * § 115l Abs 6 Satz 1: „Nach Beendigung der Ermittlungsmaßnahme ist dem Rechtsschutzbeauftragten Gelegenheit zu geben, den Aufbereitungsbericht und das Ergebnis der Datenaufbereitung (§ 109 Z 2e) einzusehen.“
  * § 115l Abs 6 Satz 2: „Nach Beendigung des Strafverfahrens ist ihm Gelegenheit zu geben, sich von der ordnungsgemäßen Vernichtung der Originalsicherung, der Arbeitskopie und des Ergebnisses der Datenaufbereitung zu überzeugen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 115k (0 Treffer), § 115l (2 Treffer). Nicht abgefragt: VwGH und VfGH. Beide Rechtssätze zu § 115l sind übernommen (Abs 1 Satz 3 und 4, Spannung unten).

* § 115l, OGH **RS0142758** (`ECLI:AT:OGH0002:2026:RS0142758`, 13Os123/25z; 2026-01-07): »Der Schutz des § 157 Abs 1 Z 4 und Abs 2 StPO und des § 144 Abs 2 StPO erfasst nur jene Informationen, in Ansehung derer der Journalist, Medieninhaber oder Mitarbeiter eines Medienunternehmens als Zeuge (berechtigt) die Aussage verweigern dürfte. Der Schutz besteht somit dann nicht, wenn der Berufsgeheimnisträger selbst der Tat dringend verdächtig ist. In einem solchen Fall ist daher auch keine Ermächtigung des Rechtsschutzbeauftragten iSd § 115 l Abs 1 dritter und vierter Satz StPO erforderlich.«
* § 115l, OGH **RS0142759** (`ECLI:AT:OGH0002:2026:RS0142759`, 13Os123/25z; 2026-01-07): »Der Schutz des § 157 Abs 1 Z 4 und Abs 2 StPO und des § 144 Abs 2 StPO erfasst nur jene Informationen, in Ansehung derer der Journalist, Medieninhaber oder Mitarbeiter eines Medienunternehmens als Zeuge (berechtigt) die Aussage verweigern dürfte. Zielt eine gegen einen Angehörigen einer der genannten Berufsgruppen gerichtete Beschlagnahme von Datenträgern und Daten auf die Erhebung von Informationen, die nicht in den von § 157 Abs 1 Z 4 StPO umschriebenen Schutzbereich fallen, erfordert sie auch keine Ermächtigung des Rechtsschutzbeauftragten iSd § 115 l Abs 1 dritter und vierter Satz StPO.«

## Spannungen

### Wortlaut: „gegen eine Person … berechtigt ist, die Aussage zu verweigern“; Rechtssatz: Schutz nur für Informationen im Schutzbereich, nicht bei eigenem dringendem Tatverdacht
**Art:** Einschränkung

**Wortlaut:** § 115l Abs 1 Satz 3 „Richtet sich die Beschlagnahme von Datenträgern und Daten gegen eine Person, deren Vernehmung als Zeuge gemäß § 155 Abs. l Z l verboten ist, oder die gemäß § 157 Abs. 1 Z 2 bis 4 berechtigt ist, die Aussage zu verweigern, hat sie dem Rechtsschutzbeauftragten zugleich mit dem Antrag auf gerichtliche Bewilligung eine Ausfertigung dieses Antrags samt Kopien aller Aktenstücke, die für die Beurteilung der Anordnungsgründe von Bedeutung sein können, zu übermitteln und um Ermächtigung zur Antragstellung zu ersuchen.“ (NOR40270828)

**Rechtsprechung:** OGH RS0142759 (`ECLI:AT:OGH0002:2026:RS0142759`), 2026: »Zielt eine gegen einen Angehörigen einer der genannten Berufsgruppen gerichtete Beschlagnahme von Datenträgern und Daten auf die Erhebung von Informationen, die nicht in den von § 157 Abs 1 Z 4 StPO umschriebenen Schutzbereich fallen, erfordert sie auch keine Ermächtigung des Rechtsschutzbeauftragten iSd § 115 l Abs 1 dritter und vierter Satz StPO.« OGH RS0142758 (`ECLI:AT:OGH0002:2026:RS0142758`), 2026: »Der Schutz besteht somit dann nicht, wenn der Berufsgeheimnisträger selbst der Tat dringend verdächtig ist. In einem solchen Fall ist daher auch keine Ermächtigung des Rechtsschutzbeauftragten iSd § 115 l Abs 1 dritter und vierter Satz StPO erforderlich.« Beide betreffen Journalisten, Medieninhaber und Mitarbeiter eines Medienunternehmens (§ 157 Abs 1 Z 4); zu den Z 2 und 3 und zu § 155 Abs 1 Z 1 sagen sie nichts.

**Modell:** Beide Lesarten stehen nebeneinander: `ermaechtigungsverfahren` hat die Eingabe rechtssatzEinschraenkend (ja Rechtssatz, nein Wortlaut, offen), dazu die Wertungen informationImSchutzbereich und dringenderTatverdachtDesGeheimnistraegers. Die Einschränkung gilt im Modell nur für die Personen nach § 157 Abs 1 Z 4; für die übrigen Personen gilt der Wortlaut (`datenverwahrung_ermaechtigung_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚§ 144 Abs 1 und 3 gilt sinngemäß‘ (§ 115l Abs 1 Satz 4):** Das Modell rechnet nur den ersten Halbsatz (nur bei besonders schwerwiegenden Gründen, die den Eingriff verhältnismäßig erscheinen lassen); § 144 gehört zu einem späteren Paket und ist noch nicht modelliert (die Brücke ist Folgearbeit).
* **‚Im Übrigen ist eine Einsichtnahme unzulässig‘ (§ 115k Satz 1):** Außerhalb des Falls des § 115f Abs 5 sind Zugriff und Einsichtnahme ausgeschlossen (`zugriffAufOriginalsicherung`, `einsichtnahmeInOriginalsicherung`). Ob ‚im Übrigen‘ auch im Fall des § 115f Abs 5 gilt (Einsichtnahme zusätzlich zum Zugriff unzulässig) oder nur den Rest meint, sagt der Text nicht: Das Modell führt beide Lesarten als Eingabe imUebrigenAuchImFallAbs5.
* **‚Soweit‘, ‚sofern‘ ohne ‚nur‘ (§ 115k Satz 2, § 115l Abs 2):** Hinreichende Bedingung, bei Fehlen ‚nicht geregelt‘, nie `ausgeschlossen`; Verbote stehen nur, wo der Text sie ausdrückt (§ 115k Satz 1 ‚nicht zugegriffen werden‘, ‚unzulässig‘; § 115l Abs 1 Satz 4 ‚nur‘).
* **‚Rechtsmittelfrist des Beschuldigten‘ (§ 115l Abs 4):** Das Modell rechnet die Frist der Beschwerde (14 Tage, § 88 Abs 1) und des Einspruchs (6 Wochen ab Kenntnis, § 106 Abs 3) je nach dem gegen die Maßnahme eingelegten Rechtsmittel; ob die Frist ab der Zustellung an den Beschuldigten oder an den Rechtsschutzbeauftragten läuft, sagt der Text nicht: Er sagt „Rechtsmittelfrist des Beschuldigten“ (`rechtsmittelRechtErloschen`, der Tag der Bekanntmachung an den Beschuldigten ist Eingabe).

## Befunde

* **Verwahrung (`datenverwahrung_verwahrung_beispiele`):** Bis zur Berichterstattung über die abschließende Auswertung sorgt die Kriminalpolizei für die Verwahrung, danach die Staatsanwaltschaft; wird die Aufbereitung nicht von der Kriminalpolizei durchgeführt, sagt § 115k Satz 2 nichts. Die Aufbewahrungspflicht endet mit der rechtskräftigen Beendigung, die Löschung nach § 115h Abs 2 beginnt dort (Brücke `aufbewahrung_endet_mit_loeschung`).
* **Ermächtigung (`datenverwahrung_ermaechtigung_beispiele`):** Bei den Personen des Abs 1 Satz 3 ist der Rechtsschutzbeauftragte zugleich mit dem Antrag zu informieren und um Ermächtigung zu ersuchen; nach dem Rechtssatz entfällt das bei Journalisten, wenn die Information nicht im Schutzbereich liegt oder sie selbst dringend verdächtig sind.
* **Überschreitung (`ueberschreitung_ist_aufbereitungsmangel`):** Dass die Anordnung und die Bewilligung nicht überschritten werden, rechnet über denselben Umfangsvergleich wie `AufbereitungAuswertungDaten.aufbereitungsmaengel` (Brücke zu § 115h Abs 1 Satz 1).
* **Rechtsmittel (`datenverwahrung_rechtsmittel_beispiele`):** Das Beschwerderecht des Rechtsschutzbeauftragten erlischt mit dem Ende der Beschwerdefrist des Beschuldigten (14 Tage), das Einspruchsrecht mit dem Ende der Einspruchsfrist (6 Wochen); beide Enden führen das rechnerische und das nach § 84 Abs 1 Z 5 verschobene Ende (`beschwerderechtEnde`, `einspruchsrechtEnde`).

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Die Rechtsmittelfristen sind die der Module `StPO.Beschluesse` und `StPO.EinspruchRechtsverletzung`; § 115l Abs 4 verweist auf sie nur als „Rechtsmittelfrist des Beschuldigten“.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 55 Mutanten, 48 gültig, 46 getötet, 2 überlebt, 7 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig). Kein Satz ohne brechenden Mutanten.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* ‚Ehestmöglich‘ (§ 115l Abs 1 Satz 2), ‚unverzüglich‘ (§ 115l Abs 5 Satz 2) und ‚jederzeit‘ (Abs 2, Abs 3 Satz 1): ohne Zahl.
* Der Verweis auf § 144 Abs 1 und 3 (§ 115l Abs 1 Satz 4) und auf § 55 (Abs 3 Satz 3).
* Wie die Sicherung gegen unbefugte Einsichtnahme oder Veränderung im Einzelnen auszusehen hat (‚geeignete Art und Weise‘, § 115k Satz 1): Das Modell nimmt die beiden Eigenschaften als Eingabe.
* Die Rechtslage nach § 516 Abs 13 (‚in allen anderen Fällen gelten § 115i, § 115k und § 115l sinngemäß‘) steht in `StPO.Sicherstellung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115k, 115l StPO, OGH RS0142758, RS0142759 | `datenverwahrung_verwahrung_beispiele`, `aufbewahrung_endet_mit_loeschung`, `datenverwahrung_ermaechtigung_beispiele`, `ueberschreitung_ist_aufbereitungsmangel`, `datenverwahrung_rechtsmittel_beispiele`, `rsb_nach_beendigung_beispiele`

namespace AustrianLawLean.StPO.VerwahrungRechtsschutzDaten

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender Ende)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung vonWertungVerbot)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen (Datenumfang imUmfangDerEntscheidung)
open AustrianLawLean.StPO.AufbereitungAuswertungDaten (Verfahrensende loeschung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 115k: Verwahrung -/

/-- Woran die Sicherung nach § 115k Satz 1 scheitert. -/
inductive Sicherungsmangel where
  | einsichtnahmeNichtGesichert
  | veraenderungNichtGesichert
  deriving DecidableEq, Repr

/-- § 115k Satz 1, erster Teil: Die Originalsicherung und die Arbeitskopie sind auf geeignete Art und Weise gegen unbefugte Einsichtnahme oder Veränderung zu sichern. Fehlt eine der beiden Sicherungen, ist das ein Mangel (Ordnungsvorschrift ohne genannte Rechtsfolge).
    * @key p115k/t1/satz1 -/
def sicherungsmaengel (gegenUnbefugteEinsichtnahmeGesichert gegenVeraenderungGesichert : Bool) : List Sicherungsmangel :=
  (if gegenUnbefugteEinsichtnahmeGesichert then [] else [.einsichtnahmeNichtGesichert]) ++ (if gegenVeraenderungGesichert then [] else [.veraenderungNichtGesichert])

/-- § 115k Satz 1, zweiter Teil: Originalsicherung und Arbeitskopie sind bis zur rechtskräftigen Beendigung des Strafverfahrens aufzubewahren (`besteht`); danach regelt § 115k nichts (`nichtGeregelt`; die Löschung folgt aus § 115h Abs 2).
    * @key p115k/t1/satz1 -/
def aufbewahrungspflicht (strafverfahrenRechtskraeftigBeendet : Bool) : Ausgang := if strafverfahrenRechtskraeftigBeendet then .nichtGeregelt else .besteht

/-- § 115k Satz 1, dritter Teil: Auf die Originalsicherung und die Arbeitskopie darf außer im Fall des § 115f Abs 5 nicht zugegriffen werden: Außerhalb dieses Falls ist der Zugriff `ausgeschlossen`; im Fall des § 115f Abs 5 sagt der Satz nichts (`nichtGeregelt`).
    * @key p115k/t1/satz1 -/
def zugriffAufOriginalsicherung (fallDesParagraph115fAbs5 : Bool) : Ausgang := if fallDesParagraph115fAbs5 then .nichtGeregelt else .ausgeschlossen

/-- § 115k Satz 1, vierter Teil: „Im Übrigen ist eine Einsichtnahme unzulässig.“ Außerhalb des Falls des § 115f Abs 5 ist die Einsichtnahme `ausgeschlossen` (sie folgt dem Zugriffsverbot). **Lesart (Wortlautfrage):** Ob ‚im Übrigen‘ auch im Fall des § 115f Abs 5 gilt (die Einsichtnahme ist dann zusätzlich zum Zugriff unzulässig, `imUebrigenAuchImFallAbs5` `ja`: `ausgeschlossen`) oder nur das Zugriffsverbot ergänzt (`nein`: im Fall Abs 5 sagt der Satz nichts, `nichtGeregelt`), sagt der Text nicht; `offen` bleibt `offen`.
    * @key p115k/t1/satz1 -/
def einsichtnahmeInOriginalsicherung (fallDesParagraph115fAbs5 : Bool) (imUebrigenAuchImFallAbs5 : Wertung) : Ausgang :=
  if fallDesParagraph115fAbs5 then vonWertungVerbot imUebrigenAuchImFallAbs5 else .ausgeschlossen

/-- § 115k Satz 2: Für die Verwahrung von Datenträgern, sofern sie nicht zurückgestellt werden können, und des Ergebnisses der Datenaufbereitung sorgt, wenn die Kriminalpolizei die Daten aufbereitet, bis zur Berichterstattung über die abschließende Auswertung (§ 115i) die Kriminalpolizei, danach die Staatsanwaltschaft. Wird nicht von der Kriminalpolizei aufbereitet oder handelt es sich um einen
    zurückstellbaren Datenträger, sagt der Satz nichts (`none`).
    * @key p115k/t1/satz2 -/
def verwahrungDurch (aufbereitungDurchKriminalpolizei datentraegerNichtZurueckstellbarOderErgebnis berichtUeberAbschliessendeAuswertungErstattet : Bool) : Option Stelle :=
  if aufbereitungDurchKriminalpolizei && datentraegerNichtZurueckstellbarOderErgebnis then
    (if berichtUeberAbschliessendeAuswertungErstattet then some .staatsanwaltschaft else some .kriminalpolizei)
  else none

/-- Beispiele zu § 115k: Sicherung; Aufbewahrung endet mit der Rechtskraft; Zugriff nur im Fall des § 115f Abs 5; Verwahrung wechselt mit dem Bericht. -/
theorem datenverwahrung_verwahrung_beispiele :
    sicherungsmaengel true true = [] ∧ sicherungsmaengel false true = [.einsichtnahmeNichtGesichert] ∧ sicherungsmaengel true false = [.veraenderungNichtGesichert] ∧
    sicherungsmaengel false false = [.einsichtnahmeNichtGesichert, .veraenderungNichtGesichert] ∧
    aufbewahrungspflicht false = .besteht ∧ aufbewahrungspflicht true = .nichtGeregelt ∧
    zugriffAufOriginalsicherung false = .ausgeschlossen ∧ zugriffAufOriginalsicherung true = .nichtGeregelt ∧
    einsichtnahmeInOriginalsicherung false .nein = .ausgeschlossen ∧ einsichtnahmeInOriginalsicherung false .ja = .ausgeschlossen ∧
    einsichtnahmeInOriginalsicherung true .ja = .ausgeschlossen ∧ einsichtnahmeInOriginalsicherung true .nein = .nichtGeregelt ∧ einsichtnahmeInOriginalsicherung true .offen = .offen ∧
    verwahrungDurch true true false = some .kriminalpolizei ∧ verwahrungDurch true true true = some .staatsanwaltschaft ∧
    verwahrungDurch false true false = none ∧ verwahrungDurch true false false = none := by
  decide

/-- Brücke zu § 115h Abs 2: Wo die Aufbewahrungspflicht des § 115k endet (rechtskräftige Beendigung), beginnt die Löschpflicht des § 115h Abs 2 (nach rechtskräftigem Abschluss, wenn das Ergebnis nicht in einem anderen anhängigen Verfahren Verwendung findet). -/
theorem aufbewahrung_endet_mit_loeschung :
    aufbewahrungspflicht true = .nichtGeregelt ∧ loeschung .rechtskraeftigerAbschluss .nein = .besteht ∧
    aufbewahrungspflicht false = .besteht := by
  decide

/-! ## § 115l: Rechtsschutzbeauftragter -/

/-- § 115l Abs 1 Satz 1: Dem Rechtsschutzbeauftragten obliegt die Prüfung und Kontrolle der Anordnung, Genehmigung, Bewilligung und Durchführung einer Beschlagnahme von Datenträgern und Daten (`besteht`); bei anderen Maßnahmen sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs1/satz1 -/
def kontrollaufgabe (beschlagnahmeVonDatentraegernUndDaten : Bool) : Ausgang := if beschlagnahmeVonDatentraegernUndDaten then .besteht else .nichtGeregelt

/-- § 115l Abs 1 Satz 2: Im Fall einer Antragstellung nach § 115f hat die Staatsanwaltschaft den Rechtsschutzbeauftragten samt einer Ausfertigung des Antrags und der Bewilligung ehestmöglich zu informieren (`besteht`); ohne Antrag nach § 115f sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs1/satz2 -/
def informationDesRechtsschutzbeauftragten (antragNachParagraph115f : Bool) : Ausgang := if antragNachParagraph115f then .besteht else .nichtGeregelt

/-- Die Personen, gegen die sich die Beschlagnahme richten kann (Abs 1 Satz 3): Zeugenvernehmungsverbot nach § 155 Abs 1 Z 1, Aussageverweigerungsrecht nach § 157 Abs 1 Z 2, Z 3, Z 4 (Journalisten, Medieninhaber, Mitarbeiter eines Medienunternehmens) oder keines davon. -/
inductive Schutzperson where
  | zeugnisverbotParagraph155Abs1Z1
  | aussageverweigerungParagraph157Abs1Z2
  | aussageverweigerungParagraph157Abs1Z3
  | aussageverweigerungParagraph157Abs1Z4
  | keine
  deriving DecidableEq, Repr

/-- § 115l Abs 1 Satz 3: Richtet sich die Beschlagnahme gegen eine Person mit Zeugenverbot oder Aussageverweigerungsrecht nach § 157 Abs 1 Z 2 bis 4, hat die Staatsanwaltschaft dem Rechtsschutzbeauftragten zugleich mit dem Antrag auf Bewilligung den Antrag samt Kopien zu übermitteln und um Ermächtigung zu ersuchen (`besteht`).
    **Lesart (Spannung):** Nach den Rechtssätzen RS0142758 und RS0142759 gilt das für Journalisten (Z 4) nur, wenn die Information im Schutzbereich liegt und der Geheimnisträger nicht selbst dringend verdächtig ist (`rechtssatzEinschraenkend` `ja`); sonst ist die Ermächtigung nicht erforderlich (`ausgeschlossen`). Für alle anderen Personen
    nach dem Wortlaut; ohne diese Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs1/satz3 -/
def ermaechtigungsverfahren (p : Schutzperson) (rechtssatzEinschraenkend informationImSchutzbereich dringenderTatverdachtDesGeheimnistraegers : Wertung) : Ausgang :=
  match p with
  | .keine => .nichtGeregelt
  | .aussageverweigerungParagraph157Abs1Z4 =>
      vonWertungAusloesend (Wertung.oder (Wertung.nicht rechtssatzEinschraenkend) (Wertung.und informationImSchutzbereich (Wertung.nicht dringenderTatverdachtDesGeheimnistraegers)))
  | _ => .besteht

/-- § 115l Abs 1 Satz 4: Eine Ermächtigung darf der Rechtsschutzbeauftragte „nur“ erteilen, wenn besonders schwerwiegende Gründe vorliegen, die diesen Eingriff verhältnismäßig erscheinen lassen: notwendige Bedingung; fehlt eine, ist die Erteilung `ausgeschlossen`, sonst sagt der Satz nichts (`nichtGeregelt`). Der Verweis auf § 144 Abs 1 und 3 ist nicht modelliert.
    * @key p115l/abs1/satz4 -/
def ermaechtigungErteilbar (gruendeBesondersSchwerwiegend eingriffVerhaeltnismaessig : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und gruendeBesondersSchwerwiegend eingriffVerhaeltnismaessig)

/-- § 115l Abs 2, erster Teil: Staatsanwaltschaft und Kriminalpolizei haben dem Rechtsschutzbeauftragten jederzeit Einblick in alle erforderlichen Akten, Unterlagen und Daten zur Dokumentation der Durchführung zu gewähren, auf Verlangen Kopien oder Ausfertigungen einzelner Aktenstücke unentgeltlich auszufolgen und alle erforderlichen Auskünfte zu erteilen (`besteht`); für andere
    Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs2 -/
def einblickspflicht : Stelle → Ausgang
  | .staatsanwaltschaft | .kriminalpolizei => .besteht
  | _ => .nichtGeregelt

/-- § 115l Abs 2, zweiter Teil: Insofern kann gegenüber dem Rechtsschutzbeauftragten eine gesetzliche Pflicht zur Geheimhaltung nicht geltend gemacht werden: Die Berufung darauf ist ausgeschlossen, soweit die Einblicke, Auskünfte und Kopien erforderlich sind (`ausgeschlossen`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs2 -/
def geheimhaltungGegenRechtsschutzbeauftragtenGeltend (soweitErforderlichFuerAufgabe : Bool) : Ausgang := if soweitErforderlichFuerAufgabe then .ausgeschlossen else .nichtGeregelt

/-- Was der Rechtsschutzbeauftragte überwachen und betreten kann (Abs 3 Satz 1). -/
inductive Ueberwachungsgegenstand where
  | aufbereitung
  | auswertung
  | raumDerAufbewahrung
  | raumDerAufbereitung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 115l Abs 3 Satz 1: Dem Rechtsschutzbeauftragten ist jederzeit Gelegenheit zu geben, die Aufbereitung (§ 115h) und die Auswertung (§ 115i) zu überwachen sowie alle Räume zu betreten, in denen Originalsicherungen, Arbeitskopien, Datenträger und Ergebnisse der Datenaufbereitung aufbewahrt oder die Aufbereitung vorgenommen wird (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs3/satz1 -/
def gelegenheitZurUeberwachung : Ueberwachungsgegenstand → Ausgang
  | .sonstiges => .nichtGeregelt
  | _ => .besteht

/-- § 115l Abs 3 Satz 2: Der Rechtsschutzbeauftragte hat insbesondere darauf zu achten, dass bei der Aufbereitung und der Auswertung die Anordnung und die gerichtliche Bewilligung nicht überschritten werden. Eine Überschreitung liegt vor, wenn der aufbereitete Datenumfang nicht im Umfang der Bewilligung liegt (`ErmittlungsmassnahmenDefinitionen.imUmfangDerEntscheidung`).
    * @key p115l/abs3/satz2 -/
def ueberschreitung (bewilligung aufbereitet : Datenumfang) : Bool := !imUmfangDerEntscheidung bewilligung aufbereitet

/-- Brücke zu § 115h Abs 1 Satz 1: Die Überschreitung nach § 115l Abs 3 Satz 2 ist genau der Mangel `ueberUmfangDerBewilligung` der Aufbereitung. -/
theorem ueberschreitung_ist_aufbereitungsmangel (a : AustrianLawLean.StPO.AufbereitungAuswertungDaten.Aufbereitung) :
    ueberschreitung a.bewilligung a.aufbereitet = true ↔
      AustrianLawLean.StPO.AufbereitungAuswertungDaten.Aufbereitungsmangel.ueberUmfangDerBewilligung ∈ AustrianLawLean.StPO.AufbereitungAuswertungDaten.aufbereitungsmaengel a := by
  simp only [ueberschreitung, AustrianLawLean.StPO.AufbereitungAuswertungDaten.aufbereitungsmaengel, AustrianLawLean.StPO.AufbereitungAuswertungDaten.fehltWenn]
  cases imUmfangDerEntscheidung a.bewilligung a.aufbereitet <;> simp

/-- Wer eine Prüfung anregen kann (Abs 3 Satz 3). -/
inductive Anregender where
  | staatsanwaltschaft
  | beschuldigter
  | opfer
  | vonDerMassnahmeBetroffener
  | andere
  deriving DecidableEq, Repr

/-- § 115l Abs 3 Satz 3: Auf Anregung der Staatsanwaltschaft kann der Rechtsschutzbeauftragte die Prüfungen vornehmen; ein Recht auf Anregung kommt auch dem Beschuldigten, dem Opfer und von der Ermittlungsmaßnahme Betroffenen zu (§ 55): `besteht` für die vier genannten (für den Beschuldigten als Antragsrecht nach § 55 Abs 1 Satz 1, `Beweisantraege.antragsrecht`); für andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs3/satz3 -/
def anregungsrecht : Anregender → Ausgang
  | .beschuldigter => AustrianLawLean.StPO.Beweisantraege.antragsrecht true
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- Woran die Mitteilung nach Abs 3 Satz 4 scheitert. -/
inductive Mitteilungsmangel where
  | mitteilungFehlt
  | begruendungFehlt
  deriving DecidableEq, Repr

/-- § 115l Abs 3 Satz 4: Der Rechtsschutzbeauftragte hat mitzuteilen, ob er einer Anregung nachkommt; die Mitteilung hat eine Begründung zu enthalten: Fehlt die Mitteilung oder die Begründung, ist das ein Mangel (Ordnungsvorschrift ohne genannte Rechtsfolge).
    * @key p115l/abs3/satz4 -/
def mitteilungsmaengel (mitgeteilt begruendet : Bool) : List Mitteilungsmangel :=
  if mitgeteilt then (if begruendet then [] else [.begruendungFehlt]) else [.mitteilungFehlt]

/-- Das Ende des Beschwerderechts des Rechtsschutzbeauftragten: das Ende der Beschwerdefrist des Beschuldigten (14 Tage, § 88 Abs 1 Satz 2), gerechnet ab dem Tag der Bekanntmachung der Bewilligung an den Beschuldigten (der Tag zählt nicht, § 84 Abs 1 Z 3). Ob § 84 Abs 1 Z 5 das Ende auf den nächsten Werktag rückt, sagt § 115l Abs 4 nicht (er verweist nur auf die ‚Rechtsmittelfrist des Beschuldigten‘): Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`; das verschobene Ende ist `Beschluesse.beschwerdefristEnde`).
    * @key p115l/abs4 -/
def beschwerderechtEnde (k : Fristkalender) (bekanntmachungAnBeschuldigten : Tag) : Ende :=
  endeMitOderOhneVerschiebung k (bekanntmachungAnBeschuldigten + 14)

/-- Das Ende des Einspruchsrechts des Rechtsschutzbeauftragten: das Ende der Einspruchsfrist des Beschuldigten (sechs Wochen ab Kenntnis, § 106 Abs 3, 42 Tage; der Tag der Kenntnis zählt nicht). Wie beim Beschwerderecht führt das Ergebnis beide Enden (`endeMitOderOhneVerschiebung`; das verschobene Ende ist `EinspruchRechtsverletzung.einspruchsfristEnde`).
    * @key p115l/abs4 -/
def einspruchsrechtEnde (k : Fristkalender) (kenntnisDesBeschuldigten : Tag) : Ende :=
  endeMitOderOhneVerschiebung k (kenntnisDesBeschuldigten + 42)

/-- Welches Rechtsmittel (Abs 4). -/
inductive Rechtsmittel where
  | beschwerdeGegenBewilligung
  | einspruchGegenAnordnungOderDurchfuehrung
  | anderes
  deriving DecidableEq, Repr

/-- § 115l Abs 4: Dem Rechtsschutzbeauftragten steht Beschwerde gegen die Bewilligung und Einspruch gegen Anordnung und Durchführung zu (`besteht`); dieses Recht erlischt mit dem Ablauf der Rechtsmittelfrist des Beschuldigten (danach `ausgeschlossen`; zwischen dem rechnerischen und dem nach § 84 Abs 1 Z 5 verschobenen Ende `offen`). Gegen anderes sagt der Absatz nichts (`nichtGeregelt`). `tagDerRechtsmitteleinlegung` ist der Tag, an dem der
    Rechtsschutzbeauftragte das Rechtsmittel einlegen will; `beginn` ist der Tag der Bekanntmachung (Beschwerde) bzw. der Kenntnis des Beschuldigten (Einspruch).
    * @key p115l/abs4 -/
def rechtsmittelRechtErloschen (k : Fristkalender) (r : Rechtsmittel) (beginn tagDerEinlegung : Tag) : Ausgang :=
  match r with
  | .anderes => .nichtGeregelt
  | .beschwerdeGegenBewilligung => vonWertungAusloesend ((beschwerderechtEnde k beginn).rechtzeitig tagDerEinlegung)
  | .einspruchGegenAnordnungOderDurchfuehrung => vonWertungAusloesend ((einspruchsrechtEnde k beginn).rechtzeitig tagDerEinlegung)

/-- § 115l Abs 5 Satz 1: Der Rechtsschutzbeauftragte ist berechtigt, die Vernichtung von Daten (§ 115i Abs 5) zu beantragen.
    * @key p115l/abs5/satz1 -/
def antragAufVernichtung : Ausgang := .besteht

/-- § 115l Abs 5 Satz 2: Beabsichtigt die Staatsanwaltschaft, einem solchen Antrag nicht nachzukommen, hat sie unverzüglich die Entscheidung des Gerichts einzuholen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs5/satz2 -/
def entscheidungDesGerichtsEinzuholen (beabsichtigtNichtNachzukommen : Bool) : Ausgang := if beabsichtigtNichtNachzukommen then .besteht else .nichtGeregelt

/-- § 115l Abs 6 Satz 1: Nach Beendigung der Ermittlungsmaßnahme ist dem Rechtsschutzbeauftragten Gelegenheit zu geben, den Aufbereitungsbericht und das Ergebnis der Datenaufbereitung einzusehen (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs6/satz1 -/
def einsichtNachBeendigungDerMassnahme (massnahmeBeendet : Bool) : Ausgang := if massnahmeBeendet then .besteht else .nichtGeregelt

/-- § 115l Abs 6 Satz 2: Nach Beendigung des Strafverfahrens ist ihm Gelegenheit zu geben, sich von der ordnungsgemäßen Vernichtung der Originalsicherung, der Arbeitskopie und des Ergebnisses der Datenaufbereitung zu überzeugen (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p115l/abs6/satz2 -/
def ueberzeugungVonVernichtung (strafverfahrenBeendet : Bool) : Ausgang := if strafverfahrenBeendet then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 1 und 2: Aufgabe, Information, Ermächtigung (Wortlaut und Rechtssatz für Journalisten), Einblick, Geheimhaltung. -/
theorem datenverwahrung_ermaechtigung_beispiele :
    kontrollaufgabe true = .besteht ∧ kontrollaufgabe false = .nichtGeregelt ∧
    informationDesRechtsschutzbeauftragten true = .besteht ∧ informationDesRechtsschutzbeauftragten false = .nichtGeregelt ∧
    ermaechtigungsverfahren .zeugnisverbotParagraph155Abs1Z1 .ja .nein .ja = .besteht ∧ ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z2 .ja .nein .ja = .besteht ∧
    ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z3 .ja .nein .ja = .besteht ∧ ermaechtigungsverfahren .keine .ja .ja .nein = .nichtGeregelt ∧
    ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z4 .nein .nein .ja = .besteht ∧
    ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z4 .ja .ja .nein = .besteht ∧
    ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z4 .ja .nein .nein = .ausgeschlossen ∧
    ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z4 .ja .ja .ja = .ausgeschlossen ∧
    ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z4 .offen .ja .nein = .besteht ∧ ermaechtigungsverfahren .aussageverweigerungParagraph157Abs1Z4 .offen .nein .nein = .offen ∧
    ermaechtigungErteilbar .ja .ja = .nichtGeregelt ∧ ermaechtigungErteilbar .nein .ja = .ausgeschlossen ∧ ermaechtigungErteilbar .ja .nein = .ausgeschlossen ∧ ermaechtigungErteilbar .offen .ja = .offen ∧
    einblickspflicht .staatsanwaltschaft = .besteht ∧ einblickspflicht .kriminalpolizei = .besteht ∧ einblickspflicht .gericht = .nichtGeregelt ∧
    geheimhaltungGegenRechtsschutzbeauftragtenGeltend true = .ausgeschlossen ∧ geheimhaltungGegenRechtsschutzbeauftragtenGeltend false = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 3 bis 6: Überwachung, Anregungsrecht, Mitteilung, Rechtsmittel (Beschwerdefrist 14 Tage, Einspruchsfrist 6 Wochen; Fristenden nach § 84 Abs 1 Z 5), Vernichtung, Einsicht nach Beendigung. Bekanntmachung am Donnerstag, dem 3. Dezember 2026: Die Beschwerdefrist endet am Donnerstag, dem 17. Dezember 2026 (beide Enden fallen zusammen); am 18. Dezember ist das Recht erloschen. Bekanntmachung am Samstag, dem 5. Dezember 2026: rechnerisches Ende Samstag, der 19. Dezember, verschoben Montag, der 21. Dezember: dazwischen `offen`. Kenntnis am Montag, dem 2. November 2026: sechs Wochen enden am
    Montag, dem 14. Dezember 2026. -/
theorem datenverwahrung_rechtsmittel_beispiele :
    gelegenheitZurUeberwachung .aufbereitung = .besteht ∧ gelegenheitZurUeberwachung .auswertung = .besteht ∧ gelegenheitZurUeberwachung .raumDerAufbewahrung = .besteht ∧
    gelegenheitZurUeberwachung .raumDerAufbereitung = .besteht ∧ gelegenheitZurUeberwachung .sonstiges = .nichtGeregelt ∧
    anregungsrecht .staatsanwaltschaft = .besteht ∧ anregungsrecht .beschuldigter = .besteht ∧ anregungsrecht .opfer = .besteht ∧ anregungsrecht .vonDerMassnahmeBetroffener = .besteht ∧
    anregungsrecht .andere = .nichtGeregelt ∧
    mitteilungsmaengel true true = [] ∧ mitteilungsmaengel true false = [.begruendungFehlt] ∧ mitteilungsmaengel false false = [.mitteilungFehlt] ∧
    rechtsmittelRechtErloschen (argKalender .offen) .beschwerdeGegenBewilligung (tagNr 2026 12 3) (tagNr 2026 12 17) = .besteht ∧
    rechtsmittelRechtErloschen (argKalender .offen) .beschwerdeGegenBewilligung (tagNr 2026 12 3) (tagNr 2026 12 18) = .ausgeschlossen ∧
    beschwerderechtEnde (argKalender .offen) (tagNr 2026 12 5) = .offen (tagNr 2026 12 19) (tagNr 2026 12 21) ∧
    rechtsmittelRechtErloschen (argKalender .offen) .beschwerdeGegenBewilligung (tagNr 2026 12 5) (tagNr 2026 12 19) = .besteht ∧
    rechtsmittelRechtErloschen (argKalender .offen) .beschwerdeGegenBewilligung (tagNr 2026 12 5) (tagNr 2026 12 20) = .offen ∧
    rechtsmittelRechtErloschen (argKalender .offen) .beschwerdeGegenBewilligung (tagNr 2026 12 5) (tagNr 2026 12 21) = .offen ∧
    rechtsmittelRechtErloschen (argKalender .offen) .beschwerdeGegenBewilligung (tagNr 2026 12 5) (tagNr 2026 12 22) = .ausgeschlossen ∧
    rechtsmittelRechtErloschen (argKalender .offen) .einspruchGegenAnordnungOderDurchfuehrung (tagNr 2026 11 2) (tagNr 2026 12 14) = .besteht ∧
    rechtsmittelRechtErloschen (argKalender .offen) .einspruchGegenAnordnungOderDurchfuehrung (tagNr 2026 11 2) (tagNr 2026 12 15) = .ausgeschlossen ∧
    rechtsmittelRechtErloschen (argKalender .offen) .anderes (tagNr 2026 11 2) (tagNr 2026 12 15) = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu Abs 5 und 6. -/
theorem rsb_nach_beendigung_beispiele :
    antragAufVernichtung = .besteht ∧ entscheidungDesGerichtsEinzuholen true = .besteht ∧ entscheidungDesGerichtsEinzuholen false = .nichtGeregelt ∧
    einsichtNachBeendigungDerMassnahme true = .besteht ∧ einsichtNachBeendigungDerMassnahme false = .nichtGeregelt ∧
    ueberzeugungVonVernichtung true = .besteht ∧ ueberzeugungVonVernichtung false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerwahrungRechtsschutzDaten
