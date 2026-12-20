import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Privatankläger und Subsidiarankläger (§§ 71, 72 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 71 (`NOR40267165`), § 72 (`NOR40092922`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84); die Akteneinsicht der Privatankläger steht in `StPO.OpferAkteneinsichtAnsprueche` (§ 68), die Opfer und Privatbeteiligten in `StPO.Rechte` (§§ 65 bis 67).

Das Modul rechnet, **wann ein Ermittlungsverfahren stattfindet und wann das Opfer eine Ausforschung beantragen kann** (§ 71 Abs 1 und 2), **wann die Privatanklage einzubringen ist und wie das Gericht sie erledigt** (§ 71 Abs 3 bis 5), **welche Rechte der Privatankläger hat und wann sein Verzicht vermutet wird** (§ 71 Abs 6 und 7) sowie **wie der Privatbeteiligte Subsidiarankläger wird und wann das Verfahren eingestellt wird** (§ 72).

Zitate:
* **§ 71 StPO:**
  * § 71 Abs 1 Satz 1: „Strafbare Handlungen, deren Begehung nur auf Verlangen des Opfers zu verfolgen sind, bezeichnet das Gesetz.“
  * § 71 Abs 1 Satz 2: „Ein Ermittlungsverfahren findet nicht statt.“
  * § 71 Abs 1 Satz 3: „Zur Ausforschung des Beschuldigten einer Straftat wegen übler Nachrede (§ 111 StGB), Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung (§ 113 StGB) oder Beleidigung (§ 115 StGB), die im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen wurden, kann aber das Opfer bei Gericht (§ 31 Abs. 1 Z 6) einen Antrag auf Anordnungen nach § 135 Abs. 1a oder Abs. 2 Z 2 stellen, der den Erfordernissen eines Beweisantrags (§ 55) zu entsprechen hat.“
  * § 71 Abs 1 Satz 4: „Das Opfer hat die Berechtigung zur Antragstellung, soweit sie nicht offensichtlich ist, in der Begründung darzulegen.“
  * § 71 Abs 2 Satz 1: „Im Falle seiner Ausforschung hat das Gericht dem Beschuldigten den Beschluss nach Abs. 1 unverzüglich zuzustellen und ihn über sein Recht, Beschwerde (§ 87) zu erheben, zu informieren.“
  * § 71 Abs 2 Satz 2: „Sobald der Beschluss gegenüber dem Beschuldigten rechtskräftig geworden ist, hat das Gericht das in Schriftform übertragene Ergebnis (§ 134 Z 5) dem Opfer mitzuteilen.“
  * § 71 Abs 2 Satz 3: „Andernfalls ist das Opfer zu informieren, dass die Ausforschung des Beschuldigten nicht möglich war oder die Mitteilung der Daten nicht zulässig ist.“
  * § 71 Abs 3 Satz 1: „Das Hauptverfahren wegen in Abs. 1 genannter Straftaten wird auf Grund einer Privatanklage, die den Erfordernissen einer Anklageschrift (§ 211) zu entsprechen hat, oder eines selbstständigen Antrags des Privatanklägers auf Erlassung vermögensrechtlicher Anordnungen nach § 445 durchgeführt.“
  * § 71 Abs 3 Satz 2: „Privatanklagen sind beim zuständigen Gericht, im Fall einer Antragstellung nach Abs. 1 binnen sechs Wochen ab Auskunftserteilung nach Abs. 2 zweiter Satz, einzubringen.“
  * § 71 Abs 3 Satz 3: „Die Berechtigung zur Privatanklage und allfällige privatrechtliche Ansprüche sind, soweit sie nicht offensichtlich sind, in der Begründung darzulegen.“
  * § 71 Abs 4 Satz 1: „In den Fällen des § 117 Abs. 2 und 3 StGB ist das Opfer dann zur Privatanklage berechtigt, wenn es oder seine vorgesetzte Stelle die Ermächtigung zur Strafverfolgung nicht erteilt oder zurückzieht (§ 92).“
  * § 71 Abs 4 Satz 2: „Zur Anklage nicht berechtigt ist, wer ausdrücklich darauf verzichtet oder die Begehung der strafbaren Handlung verziehen hat.“
  * § 71 Abs 5 Satz 1: „Verspätete (Abs. 3) Privatanklagen und selbstständige Anträge auf Erlassung vermögensrechtlicher Anordnungen nach § 445 hat das Gericht mit Beschluss zurückzuweisen und im Übrigen die Privatanklage oder den Antrag auf Erlassung vermögensrechtlicher Anordnungen nach § 445 dem Angeklagten oder Antragsgegner und den Haftungsbeteiligten mit der Information zuzustellen, dass sie berechtigt sind, sich dazu binnen 14 Tagen zu äußern.“
  * § 71 Abs 5 Satz 2: „Danach hat das Gericht, soweit es nicht nach § 451 oder § 485 vorgeht, die Hauptverhandlung anzuberaumen.“
  * § 71 Abs 6 Satz 1: „Im Hauptverfahren hat der Privatankläger grundsätzlich die gleichen Rechte wie die Staatsanwaltschaft; Zwangsmaßnahmen zu beantragen ist er jedoch nur insofern berechtigt, als dies zur Sicherung von Beweisen oder vermögensrechtlichen Anordnungen erforderlich ist.“
  * § 71 Abs 6 Satz 2: „Die im 9. Hauptstück geregelten Zwangsmaßnahmen zu beantragen, ist er nicht berechtigt.“
  * § 71 Abs 7 Satz 1: „Kommt der Privatankläger nicht zur Hauptverhandlung oder stellt er nicht die erforderlichen Anträge, so wird angenommen, dass er auf die Verfolgung verzichtet habe.“
  * § 71 Abs 7 Satz 2: „In diesen Fällen ist das Verfahren durch Beschluss einzustellen.“
* **§ 72 StPO:**
  * § 72 Abs 1 Satz 1: „Privatbeteiligte sind berechtigt, die Anklage als Subsidiarankläger aufrecht zu erhalten, wenn die Staatsanwaltschaft von der Anklage zurücktritt.“
  * § 72 Abs 1 Satz 2: „Zum Subsidiarankläger wird der Privatbeteiligte durch die Erklärung, die Anklage aufrecht zu erhalten; das Opfer hat zuvor überdies zu erklären, am Verfahren als Privatbeteiligter mitzuwirken.“
  * § 72 Abs 2 Satz 1: „Tritt die Staatsanwaltschaft in der Hauptverhandlung von der Anklage zurück, so ist eine Erklärung nach Abs. 1 sogleich abzugeben.“
  * § 72 Abs 2 Satz 2: „Erfolgt dies nicht, ist der Privatbeteiligte zur Hauptverhandlung trotz ordnungsgemäßer Ladung nicht erschienen oder unterlässt er es, in der Hauptverhandlung zur Aufrechterhaltung der Anklage erforderliche Anträge zu stellen, so ist der Angeklagte freizusprechen (§ 259 Z 2).“
  * § 72 Abs 3 Satz 1: „Tritt die Staatsanwaltschaft außerhalb der Hauptverhandlung von der Anklage zurück, so hat das Gericht den Privatbeteiligten zu verständigen, der seine Erklärung binnen einem Monat abgeben kann.“
  * § 72 Abs 3 Satz 2: „Gleiches gilt, wenn der Privatbeteiligte, ohne darauf verzichtet zu haben, zur Hauptverhandlung nicht geladen wurde oder seine Ladung nicht ausgewiesen ist.“
  * § 72 Abs 3 Satz 3: „Sofern er dies nicht tut, wird angenommen, dass er die Verfolgung nicht aufrecht halte.“
  * § 72 Abs 3 Satz 4: „In diesem Fall ist das Verfahren mit Beschluss einzustellen.“
  * § 72 Abs 4 Satz 1: „Der Subsidiarankläger hat im Hauptverfahren die gleichen Rechte wie der Privatankläger.“
  * § 72 Abs 4 Satz 2: „Rechtsmittel gegen Urteile stehen ihm jedoch nur soweit zu, als der Privatbeteiligte sie zu erheben berechtigt ist.“
  * § 72 Abs 4 Satz 3: „Die Staatsanwaltschaft kann sich jederzeit über den Gang des Verfahrens informieren und die Anklage wieder an sich ziehen; in diesem Fall stehen dem Subsidiarankläger wieder die Rechte des Privatbeteiligten zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 71 (16 Treffer), § 72 (108 Treffer). Nicht abgefragt: VwGH und VfGH. Es fehlen 6 (§ 71) und 98 (§ 72) Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: alle Rechtssätze zu § 72, soweit sie die **frühere Gliederung** betreffen (Befangenheit und Ablehnung von Richtern: RS0045975, RS0096914, RS0096733, RS0118445, RS0045935, RS0097037, RS0097219, RS0096967, RS0096823, RS0097086); RS0056935 (Disziplinarrat), RS0125728 (Beweisaufnahme von Amts wegen, § 2, § 232, § 254), RS0131616 (Durchsuchung nicht parteiöffentlich, § 121), RS0143727 (Akteneinsicht im Ausforschungsverfahren, steht in `StPO.OpferAkteneinsichtAnsprueche`); RS0126294, RS0128398 und die OLG-Rechtssätze RL0000194 und RL0000069 zitieren **Absätze des § 71 in der früheren Zählung** (Abs 5 und 6) und können deshalb nicht einer Stelle der geltenden Fassung zugeordnet werden.

* **OGH RS0133323** (`ECLI:AT:OGH0002:2020:RS0133323`, 11Os56/20z, Norm StPO § 71 Abs 1): »Im Rahmen ihrer Aufgaben sind Kriminalpolizei und Staatsanwaltschaft verpflichtet, jeden ihnen zur Kenntnis gelangten Anfangsverdacht einer Straftat, die nicht bloß auf Verlangen einer hiezu berechtigten Person zu verfolgen ist (§ 71 Abs 1 erster Satz StPO), in einem Ermittlungsverfahren von Amts wegen aufzuklären (§ 2 Abs 1 StPO).« Das bildet `ermittlungsverfahrenGefuehrt` ab.
* **OGH RS0126739** (`ECLI:AT:OGH0002:2011:RS0126739`, 15Os98/10s, Norm StPO § 71 [zitiert § 71 Abs 6 in der früheren Zählung; gemeint ist die Rücktrittsvermutung, heute Abs 7]): »Die Rücktrittsvermutung des § 71 Abs 6 StPO gilt nur bei Nichterscheinen des Privatanklägers (Antragstellers im selbständigen Entschädigungsverfahren) zur Hauptverhandlung oder Nichtstellen eines Schlussantrags in dieser« Das Modell führt es als notwendige Bedingung der Vermutung (`verzichtVermutet`: Der Rechtssatz sagt ‚nur‘; die Vermutung gilt nur bei einer Hauptverhandlung, und ohne Nichterscheinen oder Nichtstellen der Anträge kein Verzicht). Die Absatzzählung des Rechtssatzes ist die frühere; der Rechtssatz wird bis 2025 weiter zitiert.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Monat‘ (§ 72 Abs 3 Satz 1):** § 84 sagt nicht, wie ein Monat zu zählen ist (siehe `StPO.Fristberechnung84`). Das Modell rechnet ihn wie `Grundlagen.Datum.plusMonate` (der Tag der Verständigung zählt nicht; Ende am Tag mit derselben Zahl des Folgemonats, bei fehlendem Tag am letzten Tag des Monats) und verschiebt das Ende nach § 84 Abs 1 Z 5 (`monatsfristEnde`). Lesart.
* **‚Sechs Wochen‘ und ‚14 Tage‘ (§ 71 Abs 3 Satz 2, Abs 5 Satz 1):** Die sechs Wochen rechnet das Modell als 42 Tage ab Auskunftserteilung (`Fristberechnung84.wochenfristEnde`), die 14 Tage als Tagesfrist ab der Zustellung (`Fristberechnung84.fristende`); jeweils mit Verschiebung nach § 84 Abs 1 Z 5.
* **‚Binnen sechs Wochen ab Auskunftserteilung nach Abs 2 zweiter Satz‘ (§ 71 Abs 3 Satz 2):** Ohne Antragstellung nach Abs 1 nennt der Satz keine Frist (`privatanklageFristEnde = none`). Dann ist die Privatanklage nicht verspätet im Sinn des Abs 5 Satz 1 (`Verspaetung.ohneFrist`): ‚Verspätet‘ setzt eine Frist voraus, und ‚im Übrigen‘ erfasst jede nicht verspätete Privatanklage.
* **‚Sinngemäß‘ (§ 71 Abs 1 Satz 6):** § 104 Abs 1 letzter Satz (das Gericht hat den Antrag mit Beschluss abzuweisen, wenn die gesetzlichen Voraussetzungen nicht vorliegen) und § 210 Abs 3 zweiter Satz (die Durchführung obliegt der Kriminalpolizei, Berichte und Verständigungen sind an das Gericht zu richten) werden für den Antrag nach Satz 3 gerechnet (`ausforschungsantragAbzuweisen`, `berichtetAnGericht`); die Voraussetzungen der Zielnormen sind Eingaben, ein Modul zu den §§ 104 und 210 gibt es noch nicht.
* **‚Soweit sie nicht offensichtlich ist‘ (§ 71 Abs 1 Satz 4, Abs 3 Satz 3 und 4):** Die Darlegung in der Begründung ist nötig, wenn die Berechtigung nicht offensichtlich ist; ist sie offensichtlich, entfällt die Pflicht (`darlegungErforderlich`).
* **‚Danach‘ (§ 71 Abs 5 Satz 2):** Nach der Frist von 14 Tagen oder nach der Äußerung; das Modell rechnet nur, dass die Äußerungsfrist abgelaufen ist.

## Befunde

* **Ermittlungsverfahren (`ermittlung_beispiele`):** Bei Privatanklagedelikten findet kein Ermittlungsverfahren statt, sonst ist bei Anfangsverdacht aufzuklären; zur Ausforschung kann das Opfer bei Telekommunikations- und Computerdelikten üble Nachrede, Vorwurf einer abgetanen Handlung und Beleidigung einen Antrag bei Gericht stellen.
* **Ausforschung (`ausforschung_beispiele`):** Dem ausgeforschten Beschuldigten ist der Beschluss zuzustellen; das Opfer erhält das Ergebnis erst nach Rechtskraft, sonst die Information, dass die Ausforschung nicht möglich oder die Mitteilung nicht zulässig war.
* **Privatanklage (`privatanklage_beispiele`, `frist_beispiele`):** Die Privatanklage ist binnen sechs Wochen ab der Auskunft einzubringen, verspätete werden zurückgewiesen, sonst wird zugestellt (14 Tage zur Äußerung) und die Hauptverhandlung anberaumt; fällt das Fristende auf einen Samstag, rückt es auf den Montag.
* **Rechte und Verzicht (`rechte_beispiele`):** Der Privatankläger hat die Rechte der Staatsanwaltschaft, Zwangsmaßnahmen nur zur Sicherung von Beweisen oder vermögensrechtlichen Anordnungen und nie nach dem 9. Hauptstück; bei Nichterscheinen oder Nichtstellen der Anträge wird Verzicht angenommen und das Verfahren eingestellt.
* **Subsidiarankläger (`subsidiar_beispiele`, `monatsfrist_beispiele`):** Der Privatbeteiligte wird durch Erklärung Subsidiarankläger; im Hauptverfahren sogleich, sonst binnen einem Monat; sonst Freispruch bzw. Einstellung; die Staatsanwaltschaft kann die Anklage wieder an sich ziehen.

**Annahmen:** Alle Wertungen sind Eingaben. Die Straftatbestände, die Anordnungen nach §§ 135, 445 und die Verfahren nach §§ 451, 485 werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

* @nicht-modelliert p71/abs1/satz5: Das Gericht entscheidet über die Anordnung der beantragten Ermittlungsmaßnahmen ‚nach den dafür maßgeblichen Bestimmungen‘; reiner Verweis auf die §§ 135 ff. (nicht Gegenstand dieses Pakets).
* @nicht-modelliert p71/abs4/satz3: ‚§ 57 und § 58 StGB bleiben unberührt‘ (Verjährung nach dem StGB); Verweis auf eine andere Rechtsvorschrift ohne eigene Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 72 StPO, OGH RS0133323, RS0126739 | `ermittlung_beispiele`, `ausforschung_beispiele`, `privatanklage_beispiele`, `frist_beispiele`, `rechte_beispiele`, `subsidiar_beispiele`, `monatsfrist_beispiele`

namespace AustrianLawLean.StPO.Privatanklaeger

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 71 Abs 1 und 2: Ermittlungsverfahren und Ausforschung -/

/-- § 71 Abs 1 Satz 1 und 2 mit RS0133323: Bei Straftaten, die nur auf Verlangen des Opfers zu verfolgen sind (`nurAufVerlangen`), findet ein Ermittlungsverfahren nicht statt (Satz 2: `ausgeschlossen`); bei allen anderen sind Kriminalpolizei
    und Staatsanwaltschaft verpflichtet, jeden Anfangsverdacht in einem Ermittlungsverfahren von Amts wegen aufzuklären (`besteht`, wenn ein Anfangsverdacht vorliegt; sonst `nichtGeregelt`).
    * @key p71/abs1/satz1
    * @key p71/abs1/satz2 -/
def ermittlungsverfahrenGefuehrt (nurAufVerlangen : Bool) (anfangsverdacht : Wertung) : Ausgang :=
  if nurAufVerlangen then .ausgeschlossen else vonWertungHinreichend anfangsverdacht

/-- Die Straftaten, zu deren Ausforschung das Opfer einen Antrag stellen kann (§ 71 Abs 1 Satz 3). -/
inductive Ehrdelikt where
  | uebleNachrede
  | vorwurfAbgetanerHandlung
  | beleidigung
  | andere
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Satz 3: Zur Ausforschung des Beschuldigten einer üblen Nachrede, des Vorwurfs einer abgetanen Handlung oder einer Beleidigung, die im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen wurden, kann das
    Opfer bei Gericht einen Antrag stellen. Hinreichende Voraussetzungen; bei anderen Straftaten sagt der Satz nichts.
    * @key p71/abs1/satz3 -/
def ausforschungsantragMoeglich (d : Ehrdelikt) (viaTelekommunikationOderComputersystem : Wertung) : Ausgang :=
  match d with
  | .andere => .nichtGeregelt
  | _ => vonWertungHinreichend viaTelekommunikationOderComputersystem

/-- § 71 Abs 1 Satz 6 mit § 104 Abs 1 letzter Satz (sinngemäß): Das Gericht hat den Antrag auf Ausforschung mit Beschluss abzuweisen, wenn die gesetzlichen Voraussetzungen für die beantragten Anordnungen nicht vorliegen (`besteht`);
    liegen sie vor, sagt der Satz nichts (`nichtGeregelt`; über die Anordnung entscheidet das Gericht nach den maßgeblichen Bestimmungen, Satz 5).
    * @key p71/abs1/satz6 -/
def ausforschungsantragAbzuweisen (gesetzlicheVoraussetzungenVorliegen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht gesetzlicheVoraussetzungenVorliegen)

/-- § 71 Abs 1 Satz 6 mit § 210 Abs 3 zweiter Satz (sinngemäß): Die Durchführung der angeordneten Ermittlungsmaßnahme obliegt der Kriminalpolizei; Berichte und Verständigungen hat sie an das Gericht (nicht an die Staatsanwaltschaft) zu richten.
    Wird eine solche Maßnahme durchgeführt, `besteht` die Pflicht, an das Gericht zu berichten; sonst sagt der Satz nichts.
    * @key p71/abs1/satz6 -/
def berichtetAnGericht (massnahmeAngeordnetUndDurchgefuehrt : Bool) : Ausgang := if massnahmeAngeordnetUndDurchgefuehrt then .besteht else .nichtGeregelt

/-- § 71 Abs 1 Satz 4, Abs 3 Satz 3 und 4: Die Berechtigung (und allfällige privatrechtliche Ansprüche) sind, soweit sie nicht offensichtlich sind, in der Begründung darzulegen. Ist sie offensichtlich, entfällt die Pflicht (`ausgeschlossen`).
    * @key p71/abs1/satz4
    * @key p71/abs3/satz3
    * @key p71/abs3/satz4 -/
def darlegungErforderlich (offensichtlich : Wertung) : Ausgang := vonWertungAusloesend (Wertung.nicht offensichtlich)

/-- § 71 Abs 2 Satz 1: Im Falle seiner Ausforschung hat das Gericht dem Beschuldigten den Beschluss nach Abs 1 unverzüglich zuzustellen und ihn über sein Recht zur Beschwerde zu informieren. Ist er ausgeforscht, `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p71/abs2/satz1 -/
def beschlussZuzustellen (beschuldigterAusgeforscht : Bool) : Ausgang := if beschuldigterAusgeforscht then .besteht else .nichtGeregelt

/-- Die Mitteilung an das Opfer nach § 71 Abs 2 Satz 2 und 3. -/
inductive Mitteilung where
  /-- Satz 2: Das in Schriftform übertragene Ergebnis ist dem Opfer mitzuteilen. -/
  | ergebnisInSchriftform
  /-- Satz 3: Die Ausforschung des Beschuldigten war nicht möglich. -/
  | ausforschungNichtMoeglich
  /-- Satz 3: Die Mitteilung der Daten ist nicht zulässig. -/
  | mitteilungNichtZulaessig
  /-- Noch keine Mitteilung: Der Beschluss ist gegenüber dem Beschuldigten noch nicht rechtskräftig. -/
  | abwarten
  deriving DecidableEq, Repr

/-- § 71 Abs 2 Satz 2 und 3: Sobald der Beschluss gegenüber dem ausgeforschten Beschuldigten rechtskräftig geworden ist, hat das Gericht das Ergebnis dem Opfer mitzuteilen; andernfalls ist das Opfer zu informieren, dass die Ausforschung nicht möglich
    war oder die Mitteilung der Daten nicht zulässig ist.
    * @key p71/abs2/satz2
    * @key p71/abs2/satz3 -/
def mitteilungAnOpfer (ausgeforscht beschlussRechtskraeftig mitteilungZulaessig : Bool) : Mitteilung :=
  if !ausgeforscht then .ausforschungNichtMoeglich
  else if !beschlussRechtskraeftig then .abwarten
  else if mitteilungZulaessig then .ergebnisInSchriftform
  else .mitteilungNichtZulaessig

theorem ermittlung_beispiele :
    ermittlungsverfahrenGefuehrt true .ja = .ausgeschlossen ∧ ermittlungsverfahrenGefuehrt false .ja = .besteht ∧ ermittlungsverfahrenGefuehrt false .nein = .nichtGeregelt ∧
    ermittlungsverfahrenGefuehrt false .offen = .offen ∧
    ausforschungsantragMoeglich .uebleNachrede .ja = .besteht ∧ ausforschungsantragMoeglich .beleidigung .ja = .besteht ∧ ausforschungsantragMoeglich .vorwurfAbgetanerHandlung .ja = .besteht ∧
    ausforschungsantragMoeglich .uebleNachrede .nein = .nichtGeregelt ∧ ausforschungsantragMoeglich .andere .ja = .nichtGeregelt ∧
    ausforschungsantragAbzuweisen .nein = .besteht ∧ ausforschungsantragAbzuweisen .ja = .nichtGeregelt ∧ ausforschungsantragAbzuweisen .offen = .offen ∧
    berichtetAnGericht true = .besteht ∧ berichtetAnGericht false = .nichtGeregelt ∧
    darlegungErforderlich .nein = .besteht ∧ darlegungErforderlich .ja = .ausgeschlossen ∧ darlegungErforderlich .offen = .offen := by
  decide

theorem ausforschung_beispiele :
    beschlussZuzustellen true = .besteht ∧ beschlussZuzustellen false = .nichtGeregelt ∧
    mitteilungAnOpfer true true true = .ergebnisInSchriftform ∧ mitteilungAnOpfer true true false = .mitteilungNichtZulaessig ∧
    mitteilungAnOpfer true false true = .abwarten ∧ mitteilungAnOpfer false true true = .ausforschungNichtMoeglich := by
  decide

/-! ## § 71 Abs 3 bis 5: Privatanklage -/

/-- § 71 Abs 3 Satz 1: Das Hauptverfahren wegen der in Abs 1 genannten Straftaten wird auf Grund einer Privatanklage, die den Erfordernissen einer Anklageschrift (§ 211) entspricht, oder eines selbstständigen Antrags des Privatanklägers auf
    Erlassung vermögensrechtlicher Anordnungen nach § 445 durchgeführt. Hinreichend: eines von beiden.
    * @key p71/abs3/satz1 -/
def hauptverfahrenDurchfuehrbar (privatanklageMitErfordernissenDerAnklageschrift selbststaendigerAntragNach445 : Bool) : Ausgang :=
  if privatanklageMitErfordernissenDerAnklageschrift || selbststaendigerAntragNach445 then .besteht else .nichtGeregelt

/-- § 71 Abs 3 Satz 2: Im Fall einer Antragstellung nach Abs 1 sind Privatanklagen binnen sechs Wochen ab Auskunftserteilung nach Abs 2 zweiter Satz einzubringen; das Ende ist das Ende von sechs Wochen ab dem Tag der Auskunft, nach § 84 Abs 1 Z 5
    verschoben. Ohne Antragstellung nennt der Satz keine Frist (`none`).
    * @key p71/abs3/satz2 -/
def privatanklageFristEnde (k : Fristkalender) (antragNachAbs1Gestellt : Bool) (auskunftTag : Tag) : Option Tag :=
  if antragNachAbs1Gestellt then some (wochenfristEnde k auskunftTag 6) else none

/-- Ob die Privatanklage im Sinn des § 71 Abs 3 verspätet ist (Abs 5 Satz 1). -/
inductive Verspaetung where
  /-- Eingelangt nach dem Ende der Sechswochenfrist. -/
  | verspaetet
  /-- Eingelangt am Fristende oder früher. -/
  | rechtzeitig
  /-- Es gibt keine Frist nach Abs 3 Satz 2 (kein Antrag nach Abs 1): Die Privatanklage ist nicht verspätet. -/
  | ohneFrist
  deriving DecidableEq, Repr

/-- § 71 Abs 5 Satz 1 erster Teil: Verspätet im Sinn des Abs 3 ist die Privatanklage, wenn sie nach dem Ende der Sechswochenfrist eingebracht wird (`verspaetet`); am Fristende oder früher ist sie `rechtzeitig`. Ohne Antragstellung nach Abs 1 gibt es keine
    Frist (Abs 3 Satz 2), die Privatanklage ist dann nicht verspätet (`ohneFrist`).
    * @key p71/abs5/satz1 -/
def privatanklageVerspaetet (k : Fristkalender) (antragNachAbs1Gestellt : Bool) (auskunftTag eingangTag : Tag) : Verspaetung :=
  match privatanklageFristEnde k antragNachAbs1Gestellt auskunftTag with
  | none => .ohneFrist
  | some ende => if ende < eingangTag then .verspaetet else .rechtzeitig

/-- Die Erledigung der eingelangten Privatanklage (§ 71 Abs 5 Satz 1). -/
inductive Erledigung where
  /-- Zurückweisung mit Beschluss. -/
  | zurueckweisen
  /-- Zustellung an Angeklagten und Haftungsbeteiligte mit der Information, sich binnen 14 Tagen äußern zu dürfen; die Äußerungsfrist endet an diesem Tag. -/
  | zustellenMitAeusserungsfrist (ende : Tag)
  deriving DecidableEq, Repr

/-- § 71 Abs 5 Satz 1: Verspätete Privatanklagen hat das Gericht mit Beschluss zurückzuweisen und im Übrigen (jede nicht verspätete Privatanklage, auch ohne Frist) dem Angeklagten und den Haftungsbeteiligten mit der Information zuzustellen, dass sie sich binnen 14 Tagen
    äußern dürfen; die Frist läuft ab dem Tag der Zustellung und endet nach § 84 Abs 1 Z 3 und 5.
    * @key p71/abs5/satz1 -/
def erledigungPrivatanklage (k : Fristkalender) (verspaetung : Verspaetung) (zustellungTag : Tag) : Erledigung :=
  match verspaetung with
  | .verspaetet => .zurueckweisen
  | .rechtzeitig | .ohneFrist => .zustellenMitAeusserungsfrist (fristende k zustellungTag 14)

/-- § 71 Abs 5 Satz 2: Danach (nach Ablauf der Äußerungsfrist) hat das Gericht, soweit es nicht nach § 451 oder § 485 vorgeht, die Hauptverhandlung anzuberaumen. Mit Ablauf und ohne ein Vorgehen nach § 451 oder § 485 `besteht` die Pflicht; geht
    das Gericht nach diesen Vorschriften vor, entfällt sie (`ausgeschlossen`); vor Ablauf sagt der Satz nichts.
    * @key p71/abs5/satz2 -/
def hauptverhandlungAnzuberaumen (aeusserungsfristAbgelaufen vorgehenNach451Oder485 : Bool) : Ausgang :=
  if vorgehenNach451Oder485 then .ausgeschlossen else if aeusserungsfristAbgelaufen then .besteht else .nichtGeregelt

/-- § 71 Abs 4 Satz 1: In den Fällen des § 117 Abs 2 und 3 StGB (`fallDes117Abs2Oder3StGB`) ist das Opfer zur Privatanklage berechtigt, wenn es oder seine vorgesetzte Stelle die Ermächtigung zur Strafverfolgung nicht erteilt oder zurückzieht. Hinreichend: Fall des § 117 Abs 2 oder 3 StGB
    und Ermächtigung nicht erteilt oder zurückgezogen (`besteht`); außerhalb dieser Fälle und bei erteilter, nicht zurückgezogener Ermächtigung sagt der Satz nichts (`nichtGeregelt`).
    * @key p71/abs4/satz1 -/
def privatanklageBerechtigtNach117 (fallDes117Abs2Oder3StGB ermaechtigungErteilt ermaechtigungZurueckgezogen : Bool) : Ausgang :=
  if fallDes117Abs2Oder3StGB && (!ermaechtigungErteilt || ermaechtigungZurueckgezogen) then .besteht else .nichtGeregelt

/-- § 71 Abs 4 Satz 2: Zur Anklage nicht berechtigt ist, wer ausdrücklich darauf verzichtet oder die Begehung der strafbaren Handlung verziehen hat. Dann `ausgeschlossen`; sonst sagt der Satz nichts.
    * @key p71/abs4/satz2 -/
def anklageBerechtigung (ausdruecklichVerzichtet tatVerziehen : Bool) : Ausgang := if ausdruecklichVerzichtet || tatVerziehen then .ausgeschlossen else .nichtGeregelt

theorem privatanklage_beispiele :
    hauptverfahrenDurchfuehrbar true false = .besteht ∧ hauptverfahrenDurchfuehrbar false true = .besteht ∧ hauptverfahrenDurchfuehrbar false false = .nichtGeregelt ∧
    erledigungPrivatanklage (argKalender .offen) .verspaetet (tagNr 2026 12 14) = .zurueckweisen ∧
    erledigungPrivatanklage (argKalender .offen) .rechtzeitig (tagNr 2026 12 14) = .zustellenMitAeusserungsfrist (tagNr 2026 12 28) ∧
    erledigungPrivatanklage (argKalender .offen) .rechtzeitig (tagNr 2026 12 15) = .zustellenMitAeusserungsfrist (tagNr 2026 12 29) ∧
    erledigungPrivatanklage (argKalender .offen) .ohneFrist (tagNr 2026 12 14) = .zustellenMitAeusserungsfrist (tagNr 2026 12 28) ∧
    hauptverhandlungAnzuberaumen true false = .besteht ∧ hauptverhandlungAnzuberaumen false false = .nichtGeregelt ∧ hauptverhandlungAnzuberaumen true true = .ausgeschlossen ∧
    privatanklageBerechtigtNach117 true false false = .besteht ∧ privatanklageBerechtigtNach117 true true true = .besteht ∧ privatanklageBerechtigtNach117 true true false = .nichtGeregelt ∧
    privatanklageBerechtigtNach117 false false false = .nichtGeregelt ∧ privatanklageBerechtigtNach117 false true true = .nichtGeregelt ∧
    anklageBerechtigung true false = .ausgeschlossen ∧ anklageBerechtigung false true = .ausgeschlossen ∧ anklageBerechtigung false false = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zur Sechswochenfrist: Auskunft am Montag, dem 2. November 2026: 42 Tage später ist Montag, der 14. Dezember 2026 (Fristende, Montag); die Privatanklage am Fristende ist rechtzeitig, am Tag danach verspätet; Auskunft am Montag, dem 9. November: Fristende
    Montag, der 21. Dezember. Fällt das Ende auf einen Samstag (Auskunft am Samstag, dem 3. Oktober 2026: 42 Tage später Samstag, der 14. November), rückt es auf Montag, den 16. November 2026. Ohne Antrag keine Frist: Die Privatanklage ist nicht verspätet und wird mit der Äußerungsfrist zugestellt (Zustellung am Montag, dem 1. März 2027: Ende am 15. März). -/
theorem frist_beispiele :
    privatanklageFristEnde (argKalender .offen) true (tagNr 2026 11 2) = some (tagNr 2026 12 14) ∧
    privatanklageFristEnde (argKalender .offen) true (tagNr 2026 10 3) = some (tagNr 2026 11 16) ∧
    privatanklageFristEnde (argKalender .offen) false (tagNr 2026 11 2) = none ∧
    privatanklageVerspaetet (argKalender .offen) true (tagNr 2026 11 2) (tagNr 2026 12 14) = .rechtzeitig ∧
    privatanklageVerspaetet (argKalender .offen) true (tagNr 2026 11 2) (tagNr 2026 12 15) = .verspaetet ∧
    privatanklageVerspaetet (argKalender .offen) true (tagNr 2026 10 3) (tagNr 2026 11 16) = .rechtzeitig ∧
    privatanklageVerspaetet (argKalender .offen) true (tagNr 2026 10 3) (tagNr 2026 11 17) = .verspaetet ∧
    privatanklageVerspaetet (argKalender .offen) false (tagNr 2026 11 2) (tagNr 2027 3 1) = .ohneFrist ∧
    erledigungPrivatanklage (argKalender .offen) (privatanklageVerspaetet (argKalender .offen) false (tagNr 2026 11 2) (tagNr 2027 3 1)) (tagNr 2027 3 1) = .zustellenMitAeusserungsfrist (tagNr 2027 3 15) := by
  decide +kernel

/-! ## § 71 Abs 6 und 7: Rechte und Verzicht -/

/-- § 71 Abs 6 Satz 1: Im Hauptverfahren hat der Privatankläger grundsätzlich die gleichen Rechte wie die Staatsanwaltschaft. Im Hauptverfahren `besteht` das; sonst sagt der Satz nichts.
    * @key p71/abs6/satz1 -/
def rechteWieStaatsanwaltschaft (imHauptverfahren : Bool) : Ausgang := if imHauptverfahren then .besteht else .nichtGeregelt

/-- § 71 Abs 6 Satz 1 zweiter Teil und Satz 2: Zwangsmaßnahmen zu beantragen ist der Privatankläger nur insofern berechtigt, als dies zur Sicherung von Beweisen oder vermögensrechtlichen Anordnungen erforderlich ist (notwendige Bedingung); die im
    9. Hauptstück geregelten Zwangsmaßnahmen darf er nie beantragen (`ausgeschlossen`).
    * @key p71/abs6/satz1
    * @key p71/abs6/satz2 -/
def zwangsmassnahmeBeantragbar (imNeuntenHauptstueck : Bool) (zurSicherungErforderlich : Wertung) : Ausgang :=
  if imNeuntenHauptstueck then .ausgeschlossen else vonWertungNotwendig zurSicherungErforderlich

/-- § 71 Abs 7 Satz 1 mit RS0126739: Kommt der Privatankläger nicht zur Hauptverhandlung oder stellt er nicht die erforderlichen Anträge, wird angenommen, dass er auf die Verfolgung verzichtet habe. Nach dem Rechtssatz gilt die Vermutung nur bei Nichterscheinen
    zur Hauptverhandlung oder Nichtstellen der Anträge in dieser: Ohne Hauptverhandlung (`hauptverhandlungAnberaumt = false`) gilt sie nicht (`ausgeschlossen`); in der Hauptverhandlung `besteht` sie, wenn er nicht erscheint oder die Anträge nicht stellt, sonst gilt sie nicht (`ausgeschlossen`).
    * @key p71/abs7/satz1 -/
def verzichtVermutet (hauptverhandlungAnberaumt zurHauptverhandlungErschienen erforderlicheAntraegeGestellt : Bool) : Ausgang :=
  if !hauptverhandlungAnberaumt then .ausgeschlossen
  else if zurHauptverhandlungErschienen && erforderlicheAntraegeGestellt then .ausgeschlossen else .besteht

/-- § 71 Abs 7 Satz 2: In diesen Fällen ist das Verfahren durch Beschluss einzustellen: Wird der Verzicht vermutet, `besteht` die Pflicht zur Einstellung; sonst sagt der Satz nichts.
    * @key p71/abs7/satz2 -/
def einstellungDurchBeschluss (verzichtVermutet : Ausgang) : Ausgang := if verzichtVermutet = .besteht then .besteht else .nichtGeregelt

theorem rechte_beispiele :
    rechteWieStaatsanwaltschaft true = .besteht ∧ rechteWieStaatsanwaltschaft false = .nichtGeregelt ∧
    zwangsmassnahmeBeantragbar false .ja = .nichtGeregelt ∧ zwangsmassnahmeBeantragbar false .nein = .ausgeschlossen ∧ zwangsmassnahmeBeantragbar true .ja = .ausgeschlossen ∧
    zwangsmassnahmeBeantragbar false .offen = .offen ∧
    verzichtVermutet true false true = .besteht ∧ verzichtVermutet true true false = .besteht ∧ verzichtVermutet true true true = .ausgeschlossen ∧
    verzichtVermutet false false false = .ausgeschlossen ∧ verzichtVermutet false true true = .ausgeschlossen ∧
    einstellungDurchBeschluss .besteht = .besteht ∧ einstellungDurchBeschluss .ausgeschlossen = .nichtGeregelt := by
  decide

/-! ## § 72: Subsidiaranklaeger -/

/-- § 72 Abs 1 Satz 1: Privatbeteiligte sind berechtigt, die Anklage als Subsidiaranklaeger aufrecht zu erhalten, wenn die Staatsanwaltschaft von der Anklage zurücktritt. Hinreichend: Privatbeteiligter und Rücktritt; sonst sagt der Satz nichts.
    * @key p72/abs1/satz1 -/
def anklageAufrechtErhaltenBerechtigt (privatbeteiligter staatsanwaltschaftTrittZurueck : Bool) : Ausgang :=
  if privatbeteiligter && staatsanwaltschaftTrittZurueck then .besteht else .nichtGeregelt

/-- § 72 Abs 1 Satz 2: Zum Subsidiaranklaeger wird der Privatbeteiligte durch die Erklärung, die Anklage aufrecht zu erhalten; das Opfer hat zuvor überdies zu erklären, am Verfahren als Privatbeteiligter mitzuwirken. Notwendig und hinreichend sind die
    Erklärung der Aufrechterhaltung und die vorherige Mitwirkung als Privatbeteiligter; ohne eine davon wird er es nicht (`ausgeschlossen`).
    * @key p72/abs1/satz2 -/
def wirdSubsidiaranklaeger (erklaertAnklageAufrechtZuErhalten alsPrivatbeteiligterMitgewirktZuvorErklaert : Bool) : Ausgang :=
  if erklaertAnklageAufrechtZuErhalten && alsPrivatbeteiligterMitgewirktZuvorErklaert then .besteht else .ausgeschlossen

/-- § 72 Abs 2 Satz 1: Tritt die Staatsanwaltschaft in der Hauptverhandlung von der Anklage zurück, ist eine Erklärung nach Abs 1 sogleich abzugeben. Bei Rücktritt in der Hauptverhandlung `besteht` die Pflicht zur sofortigen Erklärung; bei Rücktritt
    außerhalb der Hauptverhandlung gilt Abs 3 (`nichtGeregelt`).
    * @key p72/abs2/satz1 -/
def erklaerungSogleich (ruecktrittInHauptverhandlung : Bool) : Ausgang := if ruecktrittInHauptverhandlung then .besteht else .nichtGeregelt

/-- § 72 Abs 2 Satz 2: Erfolgt die Erklärung nicht, ist der Privatbeteiligte zur Hauptverhandlung trotz ordnungsgemäßer Ladung nicht erschienen oder unterlässt er erforderliche Anträge, so ist der Angeklagte freizusprechen (§ 259 Z 2). Hinreichend:
    Rücktritt in der Hauptverhandlung und eines der drei Merkmale; sonst sagt der Satz nichts.
    * @key p72/abs2/satz2 -/
def freispruchAmRuecktritt (ruecktrittInHauptverhandlung erklaerungSogleichAbgegeben trotzLadungNichtErschienen erforderlicheAntraegeUnterlassen : Bool) : Ausgang :=
  if ruecktrittInHauptverhandlung && (!erklaerungSogleichAbgegeben || trotzLadungNichtErschienen || erforderlicheAntraegeUnterlassen) then .besteht else .nichtGeregelt

/-- § 72 Abs 3 Satz 1: Tritt die Staatsanwaltschaft außerhalb der Hauptverhandlung zurück, hat das Gericht den Privatbeteiligten zu verständigen, der seine Erklärung binnen einem Monat abgeben kann. Das Ende der Frist: ein Monat ab dem Tag der Verständigung
    (`Datum.plusMonate`; Lesart, siehe Spannungen), nach § 84 Abs 1 Z 5 verschoben. Die Verständigung ist ein Kalendertag (`Datum.gueltig`): Ein unmöglicher Tag wie der 31. Februar lässt sich nicht eingeben.
    * @key p72/abs3/satz1 -/
def monatsfristEnde (k : Fristkalender) (verstaendigung : { d : Datum // d.gueltig = true }) : Tag := fristende k (verstaendigung.val.plusMonate 1).toTag 0

/-- § 72 Abs 3 Satz 1 und 2: Verständigt wird, wenn die Staatsanwaltschaft außerhalb der Hauptverhandlung zurücktritt oder der Privatbeteiligte, ohne verzichtet zu haben, nicht zur Hauptverhandlung geladen wurde oder seine Ladung nicht ausgewiesen ist.
    Hinreichend; sonst sagt der Satz nichts.
    * @key p72/abs3/satz1
    * @key p72/abs3/satz2 -/
def verstaendigungErforderlich (ruecktrittAusserhalbHauptverhandlung nichtGeladenOhneVerzicht ladungNichtAusgewiesen : Bool) : Ausgang :=
  if ruecktrittAusserhalbHauptverhandlung || nichtGeladenOhneVerzicht || ladungNichtAusgewiesen then .besteht else .nichtGeregelt

/-- § 72 Abs 3 Satz 3: Gibt der Privatbeteiligte die Erklärung nicht binnen der Monatsfrist ab, wird angenommen, dass er die Verfolgung nicht aufrecht halte (`besteht`); gibt er sie am Fristende oder früher ab, gilt das nicht (`ausgeschlossen`).
    * @key p72/abs3/satz3 -/
def verfolgungNichtAufrechtGehalten (k : Fristkalender) (verstaendigung : { d : Datum // d.gueltig = true }) (erklaerungTag : Option Tag) : Ausgang :=
  match erklaerungTag with
  | none => .besteht
  | some t => if monatsfristEnde k verstaendigung < t then .besteht else .ausgeschlossen

/-- § 72 Abs 3 Satz 4: In diesem Fall ist das Verfahren mit Beschluss einzustellen: Wird angenommen, dass er die Verfolgung nicht aufrecht hält, `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p72/abs3/satz4 -/
def einstellungMitBeschluss (verfolgungNichtAufrechtGehalten : Ausgang) : Ausgang := if verfolgungNichtAufrechtGehalten = .besteht then .besteht else .nichtGeregelt

/-- Die Stellung im Hauptverfahren nach § 72 Abs 4 Satz 3. -/
inductive Stellung where
  | subsidiaranklaeger
  | privatbeteiligter
  deriving DecidableEq, Repr

/-- § 72 Abs 4 Satz 3: Die Staatsanwaltschaft kann sich jederzeit über den Gang des Verfahrens informieren und die Anklage wieder an sich ziehen; in diesem Fall stehen dem Subsidiaranklaeger wieder die Rechte des Privatbeteiligten zu.
    * @key p72/abs4/satz3 -/
def stellungNachAnsichziehen (anklageWiederAnSichGezogen : Bool) : Stellung := if anklageWiederAnSichGezogen then .privatbeteiligter else .subsidiaranklaeger

/-- § 72 Abs 4 Satz 1: Der Subsidiaranklaeger hat im Hauptverfahren die gleichen Rechte wie der Privatankläger. Im Hauptverfahren als Subsidiaranklaeger `besteht` das; sonst sagt der Satz nichts.
    * @key p72/abs4/satz1 -/
def rechteWiePrivatanklaeger (stellung : Stellung) (imHauptverfahren : Bool) : Ausgang :=
  if stellung = .subsidiaranklaeger && imHauptverfahren then .besteht else .nichtGeregelt

/-- § 72 Abs 4 Satz 2: Rechtsmittel gegen Urteile stehen dem Subsidiaranklaeger nur soweit zu, als der Privatbeteiligte sie zu erheben berechtigt ist. Notwendige Bedingung: Ist der Privatbeteiligte nicht berechtigt, `ausgeschlossen`.
    * @key p72/abs4/satz2 -/
def rechtsmittelBerechtigt (privatbeteiligterBerechtigt : Wertung) : Ausgang := vonWertungNotwendig privatbeteiligterBerechtigt

theorem subsidiar_beispiele :
    anklageAufrechtErhaltenBerechtigt true true = .besteht ∧ anklageAufrechtErhaltenBerechtigt true false = .nichtGeregelt ∧ anklageAufrechtErhaltenBerechtigt false true = .nichtGeregelt ∧
    wirdSubsidiaranklaeger true true = .besteht ∧ wirdSubsidiaranklaeger true false = .ausgeschlossen ∧ wirdSubsidiaranklaeger false true = .ausgeschlossen ∧
    erklaerungSogleich true = .besteht ∧ erklaerungSogleich false = .nichtGeregelt ∧
    freispruchAmRuecktritt true false false false = .besteht ∧ freispruchAmRuecktritt true true true false = .besteht ∧ freispruchAmRuecktritt true true false true = .besteht ∧
    freispruchAmRuecktritt true true false false = .nichtGeregelt ∧ freispruchAmRuecktritt false false true true = .nichtGeregelt ∧
    verstaendigungErforderlich true false false = .besteht ∧ verstaendigungErforderlich false true false = .besteht ∧ verstaendigungErforderlich false false true = .besteht ∧
    verstaendigungErforderlich false false false = .nichtGeregelt ∧
    einstellungMitBeschluss .besteht = .besteht ∧ einstellungMitBeschluss .ausgeschlossen = .nichtGeregelt ∧
    stellungNachAnsichziehen true = .privatbeteiligter ∧ stellungNachAnsichziehen false = .subsidiaranklaeger ∧
    rechteWiePrivatanklaeger .subsidiaranklaeger true = .besteht ∧ rechteWiePrivatanklaeger .privatbeteiligter true = .nichtGeregelt ∧ rechteWiePrivatanklaeger .subsidiaranklaeger false = .nichtGeregelt ∧
    rechtsmittelBerechtigt .ja = .nichtGeregelt ∧ rechtsmittelBerechtigt .nein = .ausgeschlossen ∧ rechtsmittelBerechtigt .offen = .offen := by
  decide

/-- Beispiele zur Monatsfrist: Verständigung am 10. November 2026: Ende am 10. Dezember 2026 (Donnerstag); Verständigung am 30. Oktober 2026 (Freitag): Ende am 30. November 2026 (Montag); Verständigung am 31. Jänner 2027: Ende am 28. Februar 2027
    (Sonntag), verschoben auf Montag, den 1. März 2027. Erklärung am Fristende rechtzeitig, am Tag danach nicht; ohne Erklärung gilt die Verfolgung als nicht aufrechterhalten. -/
theorem monatsfrist_beispiele :
    monatsfristEnde (argKalender .offen) ⟨⟨2026, 11, 10⟩, by decide⟩ = tagNr 2026 12 10 ∧
    monatsfristEnde (argKalender .offen) ⟨⟨2026, 10, 30⟩, by decide⟩ = tagNr 2026 11 30 ∧
    monatsfristEnde (argKalender .offen) ⟨⟨2027, 1, 31⟩, by decide⟩ = tagNr 2027 3 1 ∧
    verfolgungNichtAufrechtGehalten (argKalender .offen) ⟨⟨2026, 11, 10⟩, by decide⟩ (some (tagNr 2026 12 10)) = .ausgeschlossen ∧
    verfolgungNichtAufrechtGehalten (argKalender .offen) ⟨⟨2026, 11, 10⟩, by decide⟩ (some (tagNr 2026 12 11)) = .besteht ∧
    verfolgungNichtAufrechtGehalten (argKalender .offen) ⟨⟨2026, 11, 10⟩, by decide⟩ none = .besteht := by
  decide +kernel

end AustrianLawLean.StPO.Privatanklaeger
