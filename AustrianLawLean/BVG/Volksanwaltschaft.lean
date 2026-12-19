import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.Rechnungshof

/-!
# Die Volksanwaltschaft: Aufgaben, Pflichten der Organe, Empfehlungen und Berichte (Art 148a bis 148e B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 148a (`NOR40277962`), Art. 148b (`NOR40277963`), Art. 148c (`NOR40277964`), Art. 148d (`NOR40135023`), Art. 148e (`NOR40260261`).

Das Modul erfasst, was an Art 148a bis 148e B-VG eine Rechenregel hat: die Beschwerde und ihre Zulässigkeit (Bereich der
Bundesverwaltung, Betroffenheit, Rechtsmittel), die Prüfung von Amts wegen, die Aufgaben zum Schutz der Menschenrechte
(Abs 3 Z 1 bis 4), die Säumnisbeschwerde gegen ein Gericht (Abs 4), die Unterstützungs-, Auskunfts- und Geheimhaltungsregeln
(Art 148b), die Empfehlungen mit der Pflicht des Organs zur Reaktion binnen Frist (Art 148c), die Berichte und die
Teilnahmerechte (Art 148d) und die Veröffentlichung von Informationen (Art 148e, in Übereinstimmung mit Art 121 Abs 5 in
`Rechnungshof`). Die Organisation der Volksanwaltschaft (Mitglieder, Wahl, Vorsitz, Kommissionen, Geschäftsordnung, Länder) steht
in `VolksanwaltschaftOrganisation`. Das Bundesgesetz über die Geschäftsordnung des Nationalrates, auf das Art 148a Abs 5 und
Art 148d Abs 2 verweisen, ist nicht Teil des Pakets.

Zitate:
* **Art. 148a B-VG:**
  * Art 148a Abs 1 Satz 1: „Jedermann kann sich bei der Volksanwaltschaft wegen behaupteter Missstände in der Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten, insbesondere wegen einer behaupteten Verletzung in Menschenrechten, beschweren, sofern er von diesen Missständen betroffen ist und soweit ihm ein Rechtsmittel nicht oder nicht mehr zur Verfügung steht.“
  * Art 148a Abs 1 Satz 2: „Jede solche Beschwerde ist von der Volksanwaltschaft zu prüfen.“
  * Art 148a Abs 1 Satz 3: „Dem Beschwerdeführer sind das Ergebnis der Prüfung sowie die allenfalls getroffenen Veranlassungen mitzuteilen.“
  * Art 148a Abs 2: „Die Volksanwaltschaft ist berechtigt, von ihr vermutete Missstände in der Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten, insbesondere von ihr vermutete Verletzungen in Menschenrechten, von Amts wegen zu prüfen.“
  * Art 148a Abs 3 Satz 1: „Zum Schutz und zur Förderung der Menschenrechte obliegt es der Volksanwaltschaft und den von ihr eingesetzten Kommissionen (Art. 148h Abs. 3), im Bereich der Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten“
  * Art 148a Abs 3 Z 1: „den Ort einer Freiheitsentziehung zu besuchen und zu überprüfen,“
  * Art 148a Abs 3 Z 2: „das Verhalten der zur Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt ermächtigten Organe zu beobachten und begleitend zu überprüfen,“
  * Art 148a Abs 3 Z 3: „für Menschen mit Behinderungen bestimmte Einrichtungen und Programme zu überprüfen beziehungsweise zu besuchen sowie“
  * Art 148a Abs 3 Z 4: „als unabhängiger Überwachungsmechanismus nach Maßgabe des Rechts der Europäischen Union weitere bundesgesetzlich vorgesehene Zuständigkeiten auszuüben.“
  * Art 148a Abs 4: „Unbeschadet des Abs. 1 kann sich jedermann wegen behaupteter Säumnis eines Gerichtes mit der Vornahme einer Verfahrenshandlung bei der Volksanwaltschaft beschweren, sofern er davon betroffen ist. Abs. 2 gilt sinngemäß.“
  * Art 148a Abs 5 Satz 1: „Der Volksanwaltschaft obliegt ferner die Mitwirkung an der Erledigung der an den Nationalrat gerichteten Petitionen und Bürgerinitiativen.“
  * Art 148a Abs 5 Satz 2: „Näheres bestimmt das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
  * Art 148a Abs 6: „Der Volksanwaltschaft und der von ihr eingerichteten Rentenkommission (Art. 148h Abs. 4) obliegt die Mitwirkung an der Erledigung von Anträgen auf Heimopferrentenleistungen oder auf Feststellung des Vorliegens von Voraussetzungen dafür.“
  * Art 148a Abs 7: „Die Volksanwaltschaft ist in Ausübung ihres Amtes unabhängig.“
* **Art. 148b B-VG:**
  * Art 148b Abs 1 Satz 1: „Alle Organe des Bundes, der Länder, der Gemeinden und der Gemeindeverbände sowie der sonstigen Selbstverwaltungskörper haben die Volksanwaltschaft bei der Besorgung ihrer Aufgaben zu unterstützen, ihr Akteneinsicht zu gewähren und auf Verlangen die erforderlichen Auskünfte zu erteilen.“
  * Art 148b Abs 1 Satz 2: „Gegenüber der Volksanwaltschaft besteht keine Verpflichtung zur Geheimhaltung.“
  * Art 148b Abs 2 Satz 1: „Die Volksanwaltschaft unterliegt der Verpflichtung zur Geheimhaltung im gleichen Umfang wie das Organ, an das die Volksanwaltschaft in Erfüllung ihrer Aufgaben herangetreten ist.“
  * Art 148b Abs 2 Satz 2: „Bei der Erstattung der Berichte an den Nationalrat und an den Bundesrat ist die Volksanwaltschaft zur Geheimhaltung nur insoweit verpflichtet, als dies im Interesse der nationalen Sicherheit oder der umfassenden Landesverteidigung oder zur Wahrung überwiegender berechtigter Interessen eines anderen erforderlich ist.“
  * Art 148b Abs 3: „Die Abs. 1 und 2 gelten sinngemäß auch für die Mitglieder der Kommissionen (Art. 148h Abs. 3 und 4) und die Mitglieder und Ersatzmitglieder des Menschenrechtsbeirats.“
* **Art. 148c B-VG:**
  * Art 148c Satz 1: „Die Volksanwaltschaft kann den mit den obersten Verwaltungsgeschäften des Bundes betrauten Organen jährlich, in einem bestimmten Fall oder aus Anlass eines bestimmten Falles Empfehlungen für die zu treffenden Maßnahmen erteilen.“
  * Art 148c Satz 2: „In Angelegenheiten der Selbstverwaltung oder der Verwaltung durch weisungsfreie Behörden kann die Volksanwaltschaft dem zuständigen Organ der Selbstverwaltung oder der weisungsfreien Behörde Empfehlungen erteilen; derartige Empfehlungen sind auch dem obersten Verwaltungsorgan des Bundes zur Kenntnis zu bringen.“
  * Art 148c Satz 3: „Das betreffende Organ hat binnen einer bundesgesetzlich zu bestimmenden Frist entweder diesen Empfehlungen zu entsprechen und dies der Volksanwaltschaft mitzuteilen oder schriftlich zu begründen, warum der Empfehlung nicht entsprochen wurde.“
  * Art 148c Satz 4: „Die Volksanwaltschaft kann in einem bestimmten Fall oder aus Anlass eines bestimmten Falles einen auf die Beseitigung der Säumnis eines Gerichtes (Art. 148a Abs. 4) gerichteten Fristsetzungsantrag stellen sowie Maßnahmen der Dienstaufsicht anregen.“
* **Art. 148d B-VG:**
  * Art 148d Abs 1 Satz 1: „Die Volksanwaltschaft hat dem Nationalrat und dem Bundesrat jährlich über ihre Tätigkeit zu berichten.“
  * Art 148d Abs 1 Satz 2: „Überdies kann die Volksanwaltschaft über einzelne Wahrnehmungen jederzeit an den Nationalrat und den Bundesrat berichten.“
  * Art 148d Abs 1 Satz 3: „Die Berichte der Volksanwaltschaft sind nach Vorlage an den Nationalrat und den Bundesrat zu veröffentlichen.“
  * Art 148d Abs 2 Satz 1: „Die Mitglieder der Volksanwaltschaft haben das Recht, an den Verhandlungen über die Berichte der Volksanwaltschaft im Nationalrat und im Bundesrat sowie in deren Ausschüssen (Unterausschüssen) teilzunehmen und auf ihr Verlangen jedes Mal gehört zu werden.“
  * Art 148d Abs 2 Satz 2: „Dieses Recht steht den Mitgliedern der Volksanwaltschaft auch hinsichtlich der Verhandlungen über die die Volksanwaltschaft betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes im Nationalrat und in seinen Ausschüssen (Unterausschüssen) zu.“
  * Art 148d Abs 2 Satz 3: „Näheres bestimmen das Bundesgesetz über die Geschäftsordnung des Nationalrates und die Geschäftsordnung des Bundesrates.“
* **Art. 148e B-VG:**
  * Art 148e: „Die Volksanwaltschaft hat Informationen von allgemeinem Interesse in einer für jedermann zugänglichen Art und Weise zu veröffentlichen, soweit und solange diese nicht nach Maßgabe des Art. 22a Abs. 2 zweiter Satz geheim zu halten sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): Art 148a (3 Treffer, alle gelesen), Art 148b, 148c, 148d und 148e (je 0 Treffer; 0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt.

* Art. 148a, OGH **RS0118967** (`ECLI:AT:OGH0002:2004:RS0118967`, 1Ob38/04a; 2004-04-16): »Die Volksanwaltschaft ist zur Prüfung von vermuteten Missständen "in der Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten" berechtigt. Damit erstreckt sich ihre Zuständigkeit auf die gesamte Verwaltungstätigkeit des Bundes, und zwar ohne Rücksicht darauf, ob es sich dabei um unmittelbare oder mittelbare, um hoheitliche oder nicht hoheitliche Besorgung von Aufgaben handelt. Der Kontrolle der Volksanwaltschaft unterliegt hingegen nicht die privatwirtschaftliche Tätigkeit vom Bund verschiedener Rechtsträger, so etwa der verstaatlichten Industrie oder der verstaatlichten Banken.« — Einordnung: Eigener Satz (`bereichZustaendig`, `mittelbare_bundesverwaltung_rs`): Der Rechtssatz entscheidet die Frage der mittelbaren Bundesverwaltung und der Privatrechtstätigkeit des Bundes, die der Wortlaut »Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten« offenlässt, und schließt die privatwirtschaftliche Tätigkeit eines vom Bund verschiedenen Rechtsträgers aus.
* Art. 148a, OGH **RS0118966** (`ECLI:AT:OGH0002:2004:RS0118966`, 1Ob38/04a; 2004-04-16): »Die Tätigkeit der Volksanwaltschaft ist stets der Hoheitsverwaltung zuzurechnen, selbst dann, wenn die Tätigkeit der kontrollierten Organe Privatwirtschaftsverwaltung ist. Auch die Information im Rahmen von Pressekonferenzen und vergleichbaren Veranstaltungen (in casu: Fernsehsendung: "Konflikte - Gleiches Recht für alle") ist als Realakt der hoheitlichen Tätigkeit zuzurechnen.« — Einordnung: Eigener Satz (`rechtsnatur`, `rechtsnatur_unabhaengig`): Die Tätigkeit der Volksanwaltschaft ist stets Hoheitsverwaltung, auch wenn die kontrollierte Tätigkeit Privatwirtschaftsverwaltung ist. Die Rechtsprechung ergänzt den Wortlaut um die Rechtsnatur der Tätigkeit der Volksanwaltschaft selbst (Amtshaftung).
* Art. 148a, OGH **RS0054291** (`ECLI:AT:OGH0002:1987:RS0054291`, Bkd120/86; 1987-03-09): »Die Anordnung einer Intervention bei der Volksanwaltschaft kann ungeachtet ihrer grundsätzlichen Zulässigkeit (Art 148 a B-VG) ein unerlaubtes Druckmittel sein.« — Einordnung: Gelesen, nicht modelliert: Der Rechtssatz betrifft ein Disziplinarverfahren (Anordnung einer Intervention bei der Volksanwaltschaft als unerlaubtes Druckmittel) und gibt für die Zulässigkeit der Beschwerde nach Art 148a nichts her; er nennt nur die grundsätzliche Zulässigkeit der Anrufung.

## Spannungen

**Wortlautfragen, bei denen die Rechtsprechung den Text ergänzt (keine belegte Abweichung):**
* Ob die „Verwaltung des Bundes“ in Art 148a Abs 1 Satz 1 auch die mittelbare Bundesverwaltung (Landesorgane im Auftrag des Bundes) umfasst, sagt der Wortlaut „Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten“ (`NOR40277962`) nicht ausdrücklich. OGH RS0118967 (`ECLI:AT:OGH0002:2004:RS0118967`, 1Ob38/04a, 16. 4. 2004): »Damit erstreckt sich ihre Zuständigkeit auf die gesamte Verwaltungstätigkeit des Bundes, und zwar ohne Rücksicht darauf, ob es sich dabei um unmittelbare oder mittelbare, um hoheitliche oder nicht hoheitliche Besorgung von Aufgaben handelt.« Das Modell rechnet den Wortlaut allein (`bereichWortlaut`: mittelbare Bundesverwaltung `offen`) und mit der Rechtsprechung (`bereichZustaendig`: `ja`); der Unterschied steht in `mittelbare_bundesverwaltung_rs`.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob „soweit ihm ein Rechtsmittel nicht oder nicht mehr zur Verfügung steht“ in Art 148a Abs 1 Satz 1 die Beschwerde nur insoweit ausschließt, als ein Rechtsmittel besteht, oder insgesamt, ist nicht entschieden: `beschwerdeZulaessig` behandelt das Rechtsmittel als Wertung und rechnet nicht „soweit“ nach Teilen.
* Ob die Verwaltung eines Landes oder einer Gemeinde schon durch Art 148a erfasst ist, sagt der Text nicht; sie ist nur nach Art 148i (Landesverfassungsgesetz) eröffnet (`offen`, nie `nein`).
* Ob die Volksanwaltschaft anderen als den in Art 148b Abs 1 Satz 1 genannten Organen gegenüber Auskunftsansprüche hat, sagt der Text nicht (`offen`).
* Wie lange die Frist des Art 148c Satz 3 ist, bestimmt ein Bundesgesetz, nicht das B-VG; die Frist ist Eingabe (`reaktionPflichtErfuellt`).

**Befunde zu den Rechenregeln:**
* **Die Beschwerde braucht drei Dinge (`beschwerde_beispiele`):** einen behaupteten Missstand im Bereich der Bundesverwaltung, die Betroffenheit des Beschwerdeführers und dass ihm kein Rechtsmittel zur Verfügung steht; ein feststehend fehlendes Merkmal macht sie unzulässig, auch wenn andere offen sind (Feststehend schlägt offen).
* **Die Geheimhaltung der Volksanwaltschaft folgt dem Organ, im Bericht dem Bedürfnis (`geheimhaltung_beispiele`):** Außerhalb des Berichts gilt sie im gleichen Umfang wie für das Organ, in den Berichten an Nationalrat und Bundesrat nur, soweit nationale Sicherheit, umfassende Landesverteidigung oder überwiegende berechtigte Interessen eines anderen es erfordern.
* **Das Organ kann zweimal reagieren, aber nicht untätig bleiben (`reaktion_beispiele`):** entsprechen und mitteilen oder schriftlich begründen, beides binnen der Frist; nach Fristablauf, ohne Reaktion oder mit nur mündlicher Begründung ist die Pflicht nicht erfüllt.
* **Das Teilnahmerecht am Budget ist enger als das an den Berichten (`teilnahme_beispiele`):** Zu den Berichten gilt es im Nationalrat, im Bundesrat und in deren Ausschüssen, zu den die Volksanwaltschaft betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes nur im Nationalrat und seinen Ausschüssen; für den Bundesrat nennt Satz 2 es nicht (`offen`).
* **Informationen von allgemeinem Interesse gehen wie beim Rechnungshof (`veroeffentlichung_wie_rechnungshof`):** Art 148e und Art 121 Abs 5 haben denselben Wortlaut und dieselbe Rechenregel.

**Annahmen:** (1) Jede Prüfung beantwortet die Frage, ob diese Stelle die Rechtsfolge begründet: `nein` heißt, dass ein Merkmal feststehend fehlt, nicht, dass andere Normen das Ergebnis nicht herbeiführen können. (2) Wer nicht genannt ist (Organ, Bereich, Gremium), ist `offen`. (3) Unbestimmte Merkmale (Missstand, erforderliche Auskunft, nationale Sicherheit, überwiegende berechtigte Interessen, allgemeines Interesse) sind Eingaben vom Typ `Wertung`. (4) „Jährlich“ heißt: in jedem Kalenderjahr des Zeitraums ein Bericht.

**Mutationstest** (`tools/mutiere.py`): 91 Mutanten, 89 gültig, 82 getötet, 7 überlebt, 2 ungültig. Überlebt haben sechs Operandentausche in `Wertung.und`/`Wertung.oder` (gleichwertig) und `rechtsnatur`, dessen Parameter gewollt wirkungslos ist (Satz `rechtsnatur_unabhaengig`, RS0118966). Alle Sätze haben einen brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert art148a/abs5/satz1: Aufgabenzuweisung (Mitwirkung an der Erledigung von Petitionen und Bürgerinitiativen) ohne Zahl, Frist oder Ausnahme; die Voraussetzungen und das Verfahren stehen im Geschäftsordnungsgesetz des Nationalrates
* @nicht-modelliert art148a/abs5/satz2: Verweis auf das Bundesgesetz über die Geschäftsordnung des Nationalrates (Näheres zur Mitwirkung); der Inhalt steht nicht im B-VG
* @nicht-modelliert art148a/abs6: Aufgabenzuweisung (Mitwirkung an der Erledigung von Anträgen auf Heimopferrentenleistungen mit der Rentenkommission nach Art 148h Abs 4) ohne Zahl, Frist oder Ausnahme; die Voraussetzungen der Rente stehen im Heimopferrentengesetz
* @nicht-modelliert art148a/abs7: Unabhängigkeitsklausel („in Ausübung ihres Amtes unabhängig“) ohne Adressaten, Zahl oder Frist; die Weisungsfreiheit der Mitglieder ist eine Auslegungsregel, die der Text nicht auf bestimmte Stellen eingrenzt
* @nicht-modelliert art148d/abs2/satz3: Verweis auf das Bundesgesetz über die Geschäftsordnung des Nationalrates und die Geschäftsordnung des Bundesrates (Näheres zum Teilnahmerecht); der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 148a bis 148e B-VG: Aufgaben, Beschwerden, Mitteilungs- und Auskunftspflichten, Empfehlungen, Berichte, Menschenrechtsaufgaben | `bereichZustaendig`, `beschwerdeZulaessig`, `saeumnisbeschwerdeZulaessig`, `rechtsnatur_unabhaengig`

namespace AustrianLawLean.BVG.Volksanwaltschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Bereich der Zuständigkeit und Beschwerde (Art 148a Abs 1 und 2) -/

/-- Die Verwaltung, über die sich jemand bei der Volksanwaltschaft beschwert. -/
inductive Verwaltungsbereich where
  /-- Unmittelbare hoheitliche Bundesverwaltung. -/
  | bundUnmittelbarHoheitlich
  /-- Tätigkeit des Bundes als Träger von Privatrechten. -/
  | bundPrivatrecht
  /-- Mittelbare Bundesverwaltung (Landesorgane vollziehen für den Bund). -/
  | bundMittelbar
  /-- Verwaltung eines Landes. -/
  | land
  /-- Verwaltung einer Gemeinde. -/
  | gemeinde
  /-- Privatwirtschaftliche Tätigkeit eines vom Bund verschiedenen Rechtsträgers. -/
  | andererRechtstraegerPrivatwirtschaft
  deriving DecidableEq, Repr

/-- Art 148a Abs 1 Satz 1 und Abs 2, nur nach dem Wortlaut: Die Verwaltung des Bundes einschließlich seiner Tätigkeit als
    Träger von Privatrechten (`ja`); ob auch die mittelbare Bundesverwaltung dazugehört, sagt der Wortlaut nicht
    (`offen`); Land und Gemeinde sind erst durch Art 148i eröffnet (`offen`); der andere Rechtsträger bleibt `offen`.
    @key art148a/abs1/satz1
    @key art148a/abs2 -/
def bereichWortlaut : Verwaltungsbereich → Wertung
  | .bundUnmittelbarHoheitlich => .ja
  | .bundPrivatrecht => .ja
  | .bundMittelbar => .offen
  | .land => .offen
  | .gemeinde => .offen
  | .andererRechtstraegerPrivatwirtschaft => .offen

/-- Wie `bereichWortlaut`, mit OGH RS0118967: Die Zuständigkeit erstreckt sich auf die gesamte Verwaltungstätigkeit des
    Bundes, unmittelbar oder mittelbar, hoheitlich oder nicht; die privatwirtschaftliche Tätigkeit eines vom Bund verschiedenen
    Rechtsträgers unterliegt der Kontrolle nicht (`nein`). Land und Gemeinde bleiben `offen` (Art 148i).
    @key art148a/abs1/satz1
    @key art148a/abs2 -/
def bereichZustaendig : Verwaltungsbereich → Wertung
  | .bundMittelbar => .ja
  | .andererRechtstraegerPrivatwirtschaft => .nein
  | b => bereichWortlaut b

/-- Der Unterschied am Beispiel: Die mittelbare Bundesverwaltung und der andere Rechtsträger sind nach dem Wortlaut `offen`, nach
    der Rechtsprechung `ja` beziehungsweise `nein`; die übrigen Bereiche stimmen überein. -/
theorem mittelbare_bundesverwaltung_rs :
    bereichWortlaut .bundMittelbar = .offen ∧ bereichZustaendig .bundMittelbar = .ja ∧
    bereichWortlaut .andererRechtstraegerPrivatwirtschaft = .offen ∧
    bereichZustaendig .andererRechtstraegerPrivatwirtschaft = .nein ∧
    bereichZustaendig .bundUnmittelbarHoheitlich = .ja ∧ bereichZustaendig .bundPrivatrecht = .ja ∧
    bereichZustaendig .land = .offen ∧ bereichZustaendig .gemeinde = .offen := by
  decide

/-- Art 148a Abs 1 Satz 1: Jedermann kann sich wegen behaupteter Missstände in der Verwaltung des Bundes beschweren, sofern er
    betroffen ist und soweit ihm ein Rechtsmittel nicht oder nicht mehr zur Verfügung steht. Jedes Merkmal einzeln; ein
    feststehend fehlendes macht die Beschwerde unzulässig (`nein`). Ist sie zulässig, ist sie nach Satz 2 zu prüfen
    („Jede solche Beschwerde“); der Rechtsmittelstand ist Wertung (`ja`: es steht ein Rechtsmittel zur Verfügung).
    @key art148a/abs1/satz1
    @key art148a/abs1/satz2 -/
def beschwerdeZulaessig (bereich : Verwaltungsbereich) (missstandBehauptet betroffen : Bool) (rechtsmittelVerfuegbar : Wertung) :
    Wertung :=
  Wertung.und (bereichZustaendig bereich)
    (Wertung.und (Wertung.ofBool missstandBehauptet)
      (Wertung.und (Wertung.ofBool betroffen) (Wertung.nicht rechtsmittelVerfuegbar)))

/-- Alle Merkmale einzeln fehlend und der Offen-Ausgang; Feststehend schlägt offen. -/
theorem beschwerde_beispiele :
    beschwerdeZulaessig .bundUnmittelbarHoheitlich true true .nein = .ja ∧
    beschwerdeZulaessig .bundPrivatrecht true true .nein = .ja ∧
    beschwerdeZulaessig .bundMittelbar true true .nein = .ja ∧
    beschwerdeZulaessig .land true true .nein = .offen ∧
    beschwerdeZulaessig .andererRechtstraegerPrivatwirtschaft true true .nein = .nein ∧
    beschwerdeZulaessig .bundUnmittelbarHoheitlich false true .nein = .nein ∧
    beschwerdeZulaessig .bundUnmittelbarHoheitlich true false .nein = .nein ∧
    beschwerdeZulaessig .bundUnmittelbarHoheitlich true true .ja = .nein ∧
    beschwerdeZulaessig .bundUnmittelbarHoheitlich true true .offen = .offen ∧
    beschwerdeZulaessig .land false true .nein = .nein := by
  decide

/-- Art 148a Abs 1 Satz 3: Dem Beschwerdeführer sind das Ergebnis der Prüfung und die allenfalls getroffenen Veranlassungen
    mitzuteilen. Die Pflicht besteht bei zulässiger Beschwerde, sobald die Prüfung abgeschlossen ist.
    @key art148a/abs1/satz3 -/
def mitteilungspflicht (zulaessig : Wertung) (pruefungAbgeschlossen : Bool) : Wertung :=
  Wertung.und zulaessig (Wertung.ofBool pruefungAbgeschlossen)

/-- Alle Ausgänge. -/
theorem mitteilung_beispiele :
    mitteilungspflicht .ja true = .ja ∧ mitteilungspflicht .ja false = .nein ∧ mitteilungspflicht .nein true = .nein ∧
    mitteilungspflicht .offen true = .offen ∧ mitteilungspflicht .offen false = .nein := by
  decide

/-- Art 148a Abs 2: Die Volksanwaltschaft ist berechtigt, von ihr vermutete Missstände in der Verwaltung des Bundes von Amts wegen
    zu prüfen. Es genügt, dass sie den Missstand vermutet; Betroffenheit und Rechtsmittel spielen keine Rolle.
    @key art148a/abs2 -/
def vonAmtsWegenZuPruefen (bereich : Verwaltungsbereich) (missstandVermutet : Bool) : Wertung :=
  Wertung.und (bereichZustaendig bereich) (Wertung.ofBool missstandVermutet)

/-- Beide Seiten: ohne Vermutung kein Recht, im Bundesbereich mit Vermutung ja, bei Land offen. -/
theorem von_amts_wegen_beispiele :
    vonAmtsWegenZuPruefen .bundUnmittelbarHoheitlich true = .ja ∧ vonAmtsWegenZuPruefen .bundUnmittelbarHoheitlich false = .nein ∧
    vonAmtsWegenZuPruefen .land true = .offen ∧ vonAmtsWegenZuPruefen .andererRechtstraegerPrivatwirtschaft true = .nein := by
  decide

/-- Die Rechtsnatur einer Tätigkeit. -/
inductive Rechtsnatur where
  /-- Hoheitsverwaltung. -/
  | hoheitsverwaltung
  /-- Privatwirtschaftsverwaltung. -/
  | privatwirtschaftsverwaltung
  deriving DecidableEq, Repr

/-- OGH RS0118966: Die Tätigkeit der Volksanwaltschaft ist stets der Hoheitsverwaltung zuzurechnen, selbst wenn die Tätigkeit
    der kontrollierten Organe Privatwirtschaftsverwaltung ist. -/
def rechtsnatur (kontrollierteTaetigkeitPrivatwirtschaft : Bool) : Rechtsnatur :=
  if kontrollierteTaetigkeitPrivatwirtschaft then .hoheitsverwaltung else .hoheitsverwaltung

/-- Der Parameter ist gewollt wirkungslos: Die Rechtsnatur hängt nicht von der kontrollierten Tätigkeit ab, und sie ist immer
    Hoheitsverwaltung (RS0118966). -/
theorem rechtsnatur_unabhaengig :
    rechtsnatur true = rechtsnatur false ∧ rechtsnatur true = .hoheitsverwaltung := by
  decide

/-! ## Menschenrechtsschutz und Säumnisbeschwerde (Art 148a Abs 3 und 4) -/

/-- Die Aufgaben zum Schutz und zur Förderung der Menschenrechte (Abs 3). -/
inductive Menschenrechtsaufgabe where
  /-- Z 1: Ort einer Freiheitsentziehung besuchen und überprüfen. -/
  | freiheitsentziehung
  /-- Z 2: Verhalten der zur Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt ermächtigten Organe
      beobachten und begleitend überprüfen. -/
  | befehlsUndZwangsgewalt
  /-- Z 3: Für Menschen mit Behinderungen bestimmte Einrichtungen und Programme überprüfen beziehungsweise besuchen. -/
  | einrichtungenFuerMenschenMitBehinderungen
  /-- Z 4: Als unabhängiger Überwachungsmechanismus nach Maßgabe des Rechts der Europäischen Union weitere bundesgesetzlich
      vorgesehene Zuständigkeiten ausüben; ob eine solche Zuständigkeit bundesgesetzlich vorgesehen ist, ist Wertung. -/
  | ueberwachungsmechanismus (bundesgesetzlichVorgesehen : Wertung)
  deriving DecidableEq, Repr

/-- Art 148a Abs 3: Zum Schutz und zur Förderung der Menschenrechte obliegt es der Volksanwaltschaft und den von ihr eingesetzten
    Kommissionen, im Bereich der Verwaltung des Bundes einschließlich ihrer Tätigkeit als Träger von Privatrechten die Aufgaben
    Z 1 bis 3 zu erfüllen und nach Z 4 weitere bundesgesetzlich vorgesehene Zuständigkeiten auszuüben. Die Aufgabe besteht im
    Bereich des Bundes (`bereichZustaendig`); Z 4 nur, wenn ein Bundesgesetz die Zuständigkeit vorsieht.
    @key art148a/abs3/satz1
    @key art148a/abs3/z1
    @key art148a/abs3/z2
    @key art148a/abs3/z3
    @key art148a/abs3/z4 -/
def obliegtAufgabe (a : Menschenrechtsaufgabe) (bereich : Verwaltungsbereich) : Wertung :=
  Wertung.und (bereichZustaendig bereich)
    (match a with
      | .freiheitsentziehung => .ja
      | .befehlsUndZwangsgewalt => .ja
      | .einrichtungenFuerMenschenMitBehinderungen => .ja
      | .ueberwachungsmechanismus g => g)

/-- Alle vier Aufgaben im Bereich des Bundes, Z 4 mit allen drei Wertungen, und die Verwaltung eines anderen Rechtsträgers. -/
theorem aufgaben_beispiele :
    obliegtAufgabe .freiheitsentziehung .bundUnmittelbarHoheitlich = .ja ∧
    obliegtAufgabe .befehlsUndZwangsgewalt .bundUnmittelbarHoheitlich = .ja ∧
    obliegtAufgabe .einrichtungenFuerMenschenMitBehinderungen .bundPrivatrecht = .ja ∧
    obliegtAufgabe (.ueberwachungsmechanismus .ja) .bundUnmittelbarHoheitlich = .ja ∧
    obliegtAufgabe (.ueberwachungsmechanismus .nein) .bundUnmittelbarHoheitlich = .nein ∧
    obliegtAufgabe (.ueberwachungsmechanismus .offen) .bundUnmittelbarHoheitlich = .offen ∧
    obliegtAufgabe .freiheitsentziehung .land = .offen ∧
    obliegtAufgabe .freiheitsentziehung .andererRechtstraegerPrivatwirtschaft = .nein := by
  decide

/-- Art 148a Abs 4: Unbeschadet des Abs 1 kann sich jedermann wegen behaupteter Säumnis eines Gerichtes mit der Vornahme einer
    Verfahrenshandlung bei der Volksanwaltschaft beschweren, sofern er davon betroffen ist. Beides muss vorliegen; die
    Zuständigkeitsfrage des Abs 1 (Verwaltung des Bundes) stellt sich hier nicht.
    @key art148a/abs4 -/
def saeumnisbeschwerdeZulaessig (saeumnisEinesGerichtsBehauptet betroffen : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool saeumnisEinesGerichtsBehauptet) (Wertung.ofBool betroffen)

/-- Abs 4 Satz 2: Abs 2 gilt sinngemäß: Die Volksanwaltschaft darf eine von ihr vermutete Säumnis eines Gerichtes von Amts wegen
    prüfen.
    @key art148a/abs4 -/
def saeumnisVonAmtsWegenZuPruefen (saeumnisEinesGerichtsVermutet : Bool) : Wertung :=
  Wertung.ofBool saeumnisEinesGerichtsVermutet

/-- Beide Merkmale beidseitig, und von Amts wegen. -/
theorem saeumnis_beispiele :
    saeumnisbeschwerdeZulaessig true true = .ja ∧ saeumnisbeschwerdeZulaessig true false = .nein ∧
    saeumnisbeschwerdeZulaessig false true = .nein ∧ saeumnisbeschwerdeZulaessig false false = .nein ∧
    saeumnisVonAmtsWegenZuPruefen true = .ja ∧ saeumnisVonAmtsWegenZuPruefen false = .nein := by
  decide

/-! ## Unterstützung und Geheimhaltung (Art 148b) -/

/-- Die Organe und Stellen, die die Volksanwaltschaft unterstützen müssen. -/
inductive Organ where
  /-- Ein Organ des Bundes. -/
  | bund
  /-- Ein Organ eines Landes. -/
  | land
  /-- Ein Organ einer Gemeinde. -/
  | gemeinde
  /-- Ein Organ eines Gemeindeverbandes. -/
  | gemeindeverband
  /-- Ein Organ eines sonstigen Selbstverwaltungskörpers. -/
  | selbstverwaltungskoerper
  /-- Ein anderes Organ. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ist das Organ in Art 148b Abs 1 Satz 1 genannt? Ein anderes Organ nennt der Text nicht (`offen`). -/
def organGenannt : Organ → Wertung
  | .anderes => .offen
  | _ => .ja

/-- Art 148b Abs 1 Satz 1: Die genannten Organe haben die Volksanwaltschaft bei der Besorgung ihrer Aufgaben zu unterstützen,
    Akteneinsicht zu gewähren und auf Verlangen die erforderlichen Auskünfte zu erteilen. Die Auskunft besteht auf Verlangen
    und nur, soweit erforderlich (Wertung).
    @key art148b/abs1/satz1 -/
def auskunftspflicht (o : Organ) (verlangt : Bool) (erforderlich : Wertung) : Wertung :=
  Wertung.und (organGenannt o) (Wertung.und (Wertung.ofBool verlangt) erforderlich)

/-- Art 148b Abs 1 Satz 2: Gegenüber der Volksanwaltschaft besteht keine Verpflichtung zur Geheimhaltung; die Verpflichtung des
    Organs entfällt (`nein`), für ein nicht genanntes Organ sagt der Satz nichts (`offen`).
    @key art148b/abs1/satz2 -/
def geheimhaltungspflichtGegenueberVolksanwaltschaft : Organ → Wertung
  | .anderes => .offen
  | _ => .nein

/-- Alle Organe, beide Seiten des Verlangens, jede Wertung der Erforderlichkeit und die Geheimhaltung. -/
theorem auskunft_beispiele :
    auskunftspflicht .bund true .ja = .ja ∧ auskunftspflicht .land true .ja = .ja ∧
    auskunftspflicht .gemeinde true .ja = .ja ∧ auskunftspflicht .gemeindeverband true .ja = .ja ∧
    auskunftspflicht .selbstverwaltungskoerper true .ja = .ja ∧ auskunftspflicht .anderes true .ja = .offen ∧
    auskunftspflicht .bund false .ja = .nein ∧ auskunftspflicht .bund true .nein = .nein ∧
    auskunftspflicht .bund true .offen = .offen ∧ auskunftspflicht .anderes false .ja = .nein ∧
    geheimhaltungspflichtGegenueberVolksanwaltschaft .bund = .nein ∧
    geheimhaltungspflichtGegenueberVolksanwaltschaft .selbstverwaltungskoerper = .nein ∧
    geheimhaltungspflichtGegenueberVolksanwaltschaft .anderes = .offen := by
  decide

/-- Art 148b Abs 2: Die Volksanwaltschaft unterliegt der Verpflichtung zur Geheimhaltung im gleichen Umfang wie das Organ, an
    das sie in Erfüllung ihrer Aufgaben herangetreten ist (Satz 1); bei der Erstattung der Berichte an den Nationalrat und
    den Bundesrat nur insoweit, als dies im Interesse der nationalen Sicherheit oder der umfassenden Landesverteidigung oder
    zur Wahrung überwiegender berechtigter Interessen eines anderen erforderlich ist (Satz 2).
    @key art148b/abs2/satz1
    @key art148b/abs2/satz2 -/
def geheimhaltungspflichtVolksanwaltschaft (imBericht : Bool) (organPflichtig nationaleSicherheit umfassendeLandesverteidigung
    ueberwiegendeInteressen : Wertung) : Wertung :=
  if imBericht then
    Wertung.oder nationaleSicherheit (Wertung.oder umfassendeLandesverteidigung ueberwiegendeInteressen)
  else organPflichtig

/-- Außerhalb des Berichts zählt nur die Pflicht des Organs, im Bericht jeder der drei Gründe einzeln; ohne Grund entfällt sie. -/
theorem geheimhaltung_beispiele :
    geheimhaltungspflichtVolksanwaltschaft false .ja .nein .nein .nein = .ja ∧
    geheimhaltungspflichtVolksanwaltschaft false .nein .ja .ja .ja = .nein ∧
    geheimhaltungspflichtVolksanwaltschaft false .offen .nein .nein .nein = .offen ∧
    geheimhaltungspflichtVolksanwaltschaft true .ja .ja .nein .nein = .ja ∧
    geheimhaltungspflichtVolksanwaltschaft true .ja .nein .ja .nein = .ja ∧
    geheimhaltungspflichtVolksanwaltschaft true .ja .nein .nein .ja = .ja ∧
    geheimhaltungspflichtVolksanwaltschaft true .ja .nein .nein .nein = .nein ∧
    geheimhaltungspflichtVolksanwaltschaft true .ja .offen .nein .nein = .offen := by
  decide

/-- Wer von Art 148b Abs 3 erfasst wird. -/
inductive Funktionstraeger where
  /-- Mitglied einer Kommission nach Art 148h Abs 3. -/
  | kommissionsmitglied
  /-- Mitglied der Rentenkommission nach Art 148h Abs 4. -/
  | rentenkommissionsmitglied
  /-- Mitglied oder Ersatzmitglied des Menschenrechtsbeirats. -/
  | menschenrechtsbeirat
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 148b Abs 3: Die Abs 1 und 2 gelten sinngemäß auch für die Mitglieder der Kommissionen (Art 148h Abs 3 und 4) und die
    Mitglieder und Ersatzmitglieder des Menschenrechtsbeirats. Andere Personen nennt der Absatz nicht (`offen`).
    @key art148b/abs3 -/
def gilt148bSinngemaess : Funktionstraeger → Wertung
  | .kommissionsmitglied => .ja
  | .rentenkommissionsmitglied => .ja
  | .menschenrechtsbeirat => .ja
  | .andere => .offen

/-- Alle Personenkreise. -/
theorem funktionstraeger_beispiele :
    gilt148bSinngemaess .kommissionsmitglied = .ja ∧ gilt148bSinngemaess .rentenkommissionsmitglied = .ja ∧
    gilt148bSinngemaess .menschenrechtsbeirat = .ja ∧ gilt148bSinngemaess .andere = .offen := by
  decide

/-! ## Empfehlungen (Art 148c) -/

/-- An wen sich die Empfehlung richtet. -/
inductive Empfaenger where
  /-- Die mit den obersten Verwaltungsgeschäften des Bundes betrauten Organe. -/
  | oberstesVerwaltungsorgan
  /-- Das zuständige Organ der Selbstverwaltung oder der weisungsfreien Behörde. -/
  | selbstverwaltungOderWeisungsfrei
  /-- Ein anderes Organ. -/
  | anderes
  deriving DecidableEq, Repr

/-- Der Anlass der Empfehlung. -/
inductive Anlass where
  /-- Jährlich. -/
  | jaehrlich
  /-- In einem bestimmten Fall. -/
  | bestimmterFall
  /-- Aus Anlass eines bestimmten Falles. -/
  | ausAnlassEinesFalles
  /-- Ein anderer Anlass. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 148c Satz 1 und 2: Die Volksanwaltschaft kann den obersten Verwaltungsorganen jährlich, in einem bestimmten Fall oder
    aus Anlass eines bestimmten Falles Empfehlungen erteilen (Satz 1); in Angelegenheiten der Selbstverwaltung oder der
    Verwaltung durch weisungsfreie Behörden dem zuständigen Organ (Satz 2, ohne Anlassbeschränkung). Andere Anlässe bei den
    obersten Organen und andere Empfänger nennt der Text nicht (`offen`).
    @key art148c/t1/satz1
    @key art148c/t1/satz2 -/
def empfehlungMoeglich : Empfaenger → Anlass → Wertung
  | .oberstesVerwaltungsorgan, .anderer => .offen
  | .oberstesVerwaltungsorgan, _ => .ja
  | .selbstverwaltungOderWeisungsfrei, _ => .ja
  | .anderes, _ => .offen

/-- Satz 2 zweiter Teil: Derartige Empfehlungen sind auch dem obersten Verwaltungsorgan des Bundes zur Kenntnis zu bringen. Das
    gilt für Empfehlungen an die Selbstverwaltung oder weisungsfreie Behörden; für die an die obersten Organe selbst sagt der
    Satz nichts (`offen`).
    @key art148c/t1/satz2 -/
def zurKenntnisAnOberstesOrgan : Empfaenger → Wertung
  | .selbstverwaltungOderWeisungsfrei => .ja
  | _ => .offen

/-- Alle Empfänger und Anlässe, die ungenannten und die Kenntnisgabe. -/
theorem empfehlung_beispiele :
    empfehlungMoeglich .oberstesVerwaltungsorgan .jaehrlich = .ja ∧
    empfehlungMoeglich .oberstesVerwaltungsorgan .bestimmterFall = .ja ∧
    empfehlungMoeglich .oberstesVerwaltungsorgan .ausAnlassEinesFalles = .ja ∧
    empfehlungMoeglich .oberstesVerwaltungsorgan .anderer = .offen ∧
    empfehlungMoeglich .selbstverwaltungOderWeisungsfrei .anderer = .ja ∧
    empfehlungMoeglich .anderes .jaehrlich = .offen ∧
    zurKenntnisAnOberstesOrgan .selbstverwaltungOderWeisungsfrei = .ja ∧
    zurKenntnisAnOberstesOrgan .oberstesVerwaltungsorgan = .offen ∧ zurKenntnisAnOberstesOrgan .anderes = .offen := by
  decide

/-- Die Reaktion des Organs auf die Empfehlung. -/
inductive Reaktion where
  /-- Es entspricht der Empfehlung und teilt das der Volksanwaltschaft mit. -/
  | entsprochenUndMitgeteilt
  /-- Es begründet schriftlich, warum der Empfehlung nicht entsprochen wurde. -/
  | schriftlichBegruendet
  /-- Es begründet nur mündlich. -/
  | nurMuendlichBegruendet
  /-- Es reagiert nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- Art 148c Satz 3: Das Organ hat binnen einer bundesgesetzlich zu bestimmenden Frist entweder der Empfehlung zu entsprechen und
    dies der Volksanwaltschaft mitzuteilen oder schriftlich zu begründen, warum nicht entsprochen wurde. `frist` und
    `tageSeitEmpfehlung` zählen in Tagen; am letzten Tag der Frist ist die Reaktion noch rechtzeitig. Ob die Pflicht
    erfüllt ist, ist Tatsache.
    @key art148c/t1/satz3 -/
def reaktionPflichtErfuellt (frist tageSeitEmpfehlung : Nat) (r : Reaktion) : Bool :=
  decide (tageSeitEmpfehlung ≤ frist) &&
    (match r with
      | .entsprochenUndMitgeteilt => true
      | .schriftlichBegruendet => true
      | .nurMuendlichBegruendet => false
      | .keine => false)

/-- Beide Seiten der Frist (letzter Tag und ein Tag danach), alle vier Reaktionen. -/
theorem reaktion_beispiele :
    reaktionPflichtErfuellt 30 30 .entsprochenUndMitgeteilt = true ∧ reaktionPflichtErfuellt 30 31 .entsprochenUndMitgeteilt = false ∧
    reaktionPflichtErfuellt 30 30 .schriftlichBegruendet = true ∧ reaktionPflichtErfuellt 30 31 .schriftlichBegruendet = false ∧
    reaktionPflichtErfuellt 30 0 .schriftlichBegruendet = true ∧
    reaktionPflichtErfuellt 30 10 .nurMuendlichBegruendet = false ∧ reaktionPflichtErfuellt 30 10 .keine = false := by
  decide

/-- Art 148c Satz 4: Die Volksanwaltschaft kann in einem bestimmten Fall oder aus Anlass eines bestimmten Falles einen auf die
    Beseitigung der Säumnis eines Gerichtes (Art 148a Abs 4) gerichteten Fristsetzungsantrag stellen sowie Maßnahmen der
    Dienstaufsicht anregen. Voraussetzung ist die Säumnis eines Gerichtes im bestimmten Fall.
    @key art148c/t1/satz4 -/
def fristsetzungsantragMoeglich (saeumnisEinesGerichtsImBestimmtenFall : Bool) : Wertung :=
  Wertung.ofBool saeumnisEinesGerichtsImBestimmtenFall

/-- Beide Seiten. -/
theorem fristsetzungsantrag_beispiele :
    fristsetzungsantragMoeglich true = .ja ∧ fristsetzungsantragMoeglich false = .nein := by
  decide

/-! ## Berichte und Teilnahmerechte (Art 148d) und Veröffentlichung (Art 148e) -/

/-- Art 148d Abs 1 Satz 1: Die Volksanwaltschaft hat dem Nationalrat und dem Bundesrat jährlich über ihre Tätigkeit zu
    berichten: in jedem Jahr von `von` bis `bis` ein Bericht.
    @key art148d/abs1/satz1 -/
def jaehrlichBerichtet (berichtsjahre : List Nat) (von bis : Nat) : Bool :=
  (List.range (bis + 1 - von)).all (fun i => berichtsjahre.contains (von + i))

/-- Lückenlos erfüllt, mit einer Lücke nicht, ein Bericht mehr schadet nicht. -/
theorem jaehrlich_beispiele :
    jaehrlichBerichtet [2024, 2025, 2026] 2024 2026 = true ∧ jaehrlichBerichtet [2024, 2026] 2024 2026 = false ∧
    jaehrlichBerichtet [2023, 2024, 2025, 2026] 2024 2026 = true ∧ jaehrlichBerichtet [2024, 2025] 2024 2026 = false ∧
    jaehrlichBerichtet [] 2025 2025 = false := by
  decide

/-- An wen berichtet wird (Art 148d Abs 1). -/
inductive Berichtsadressat where
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Der Bundesrat. -/
  | bundesrat
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 148d Abs 1 Satz 2: Über einzelne Wahrnehmungen kann die Volksanwaltschaft jederzeit an den Nationalrat und den Bundesrat
    berichten. Andere Adressaten nennt der Satz nicht (`offen`).
    @key art148d/abs1/satz2 -/
def sonderberichtMoeglich : Berichtsadressat → Wertung
  | .nationalrat => .ja
  | .bundesrat => .ja
  | .andere => .offen

/-- Art 148d Abs 1 Satz 3: Die Berichte sind nach Vorlage an den Nationalrat und den Bundesrat zu veröffentlichen. Liegt die
    Vorlage an beide vor, besteht die Pflicht (`ja`); liegt sie an keinen vor, noch nicht (`nein`); bei nur einem sagt der Text
    nichts (`offen`).
    @key art148d/abs1/satz3 -/
def veroeffentlichungNachVorlage (anNationalratVorgelegt anBundesratVorgelegt : Bool) : Wertung :=
  if anNationalratVorgelegt && anBundesratVorgelegt then .ja
  else if !anNationalratVorgelegt && !anBundesratVorgelegt then .nein
  else .offen

/-- Alle vier Vorlagenlagen und die Adressaten. -/
theorem bericht_beispiele :
    sonderberichtMoeglich .nationalrat = .ja ∧ sonderberichtMoeglich .bundesrat = .ja ∧ sonderberichtMoeglich .andere = .offen ∧
    veroeffentlichungNachVorlage true true = .ja ∧ veroeffentlichungNachVorlage false false = .nein ∧
    veroeffentlichungNachVorlage true false = .offen ∧ veroeffentlichungNachVorlage false true = .offen := by
  decide

/-- Das Gremium, in dem das Mitglied der Volksanwaltschaft teilnimmt. -/
inductive Gremium where
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Der Bundesrat. -/
  | bundesrat
  /-- Ein Ausschuss oder Unterausschuss des Nationalrates. -/
  | ausschussNationalrat
  /-- Ein Ausschuss oder Unterausschuss des Bundesrates. -/
  | ausschussBundesrat
  deriving DecidableEq, Repr

/-- Der Gegenstand der Verhandlung. -/
inductive Gegenstand where
  /-- Die Berichte der Volksanwaltschaft. -/
  | berichte
  /-- Die die Volksanwaltschaft betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes. -/
  | bundesfinanzgesetzUntergliederungen
  /-- Ein anderer Gegenstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 148d Abs 2 Satz 1 und 2: Die Mitglieder der Volksanwaltschaft haben das Recht, an den Verhandlungen über die Berichte im
    Nationalrat, im Bundesrat und in deren Ausschüssen (Unterausschüssen) teilzunehmen und auf ihr Verlangen jedes Mal gehört
    zu werden; dasselbe gilt für die die Volksanwaltschaft betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes
    „im Nationalrat und in seinen Ausschüssen (Unterausschüssen)“. Für den Bundesrat nennt Satz 2 es nicht (`offen`); andere
    Gegenstände nennt der Absatz nicht (`offen`).
    @key art148d/abs2/satz1
    @key art148d/abs2/satz2 -/
def teilnahmeUndAnhoerungsrecht : Gremium → Gegenstand → Wertung
  | _, .berichte => .ja
  | .nationalrat, .bundesfinanzgesetzUntergliederungen => .ja
  | .ausschussNationalrat, .bundesfinanzgesetzUntergliederungen => .ja
  | .bundesrat, .bundesfinanzgesetzUntergliederungen => .offen
  | .ausschussBundesrat, .bundesfinanzgesetzUntergliederungen => .offen
  | _, .anderer => .offen

/-- Alle vier Gremien bei den Berichten und beim Budget sowie ein anderer Gegenstand. -/
theorem teilnahme_beispiele :
    teilnahmeUndAnhoerungsrecht .nationalrat .berichte = .ja ∧ teilnahmeUndAnhoerungsrecht .bundesrat .berichte = .ja ∧
    teilnahmeUndAnhoerungsrecht .ausschussNationalrat .berichte = .ja ∧
    teilnahmeUndAnhoerungsrecht .ausschussBundesrat .berichte = .ja ∧
    teilnahmeUndAnhoerungsrecht .nationalrat .bundesfinanzgesetzUntergliederungen = .ja ∧
    teilnahmeUndAnhoerungsrecht .ausschussNationalrat .bundesfinanzgesetzUntergliederungen = .ja ∧
    teilnahmeUndAnhoerungsrecht .bundesrat .bundesfinanzgesetzUntergliederungen = .offen ∧
    teilnahmeUndAnhoerungsrecht .ausschussBundesrat .bundesfinanzgesetzUntergliederungen = .offen ∧
    teilnahmeUndAnhoerungsrecht .nationalrat .anderer = .offen := by
  decide

/-- Art 148e: Die Volksanwaltschaft hat Informationen von allgemeinem Interesse in einer für jedermann zugänglichen Art und Weise
    zu veröffentlichen, soweit und solange diese nicht nach Maßgabe des Art 22a Abs 2 zweiter Satz geheim zu halten sind. Die
    Rechenregel ist die des Art 121 Abs 5 (`Rechnungshof.veroeffentlichungspflicht`).
    @key art148e/t1 -/
def veroeffentlichungspflicht (allgemeinesInteresse geheimNachArt22a : Wertung) : Wertung :=
  Wertung.und allgemeinesInteresse (Wertung.nicht geheimNachArt22a)

/-- Art 148e und Art 121 Abs 5 haben dieselbe Rechenregel; für alle Belegungen der beiden Wertungen. -/
theorem veroeffentlichung_wie_rechnungshof (a g : Wertung) :
    veroeffentlichungspflicht a g = Rechnungshof.veroeffentlichungspflicht a g := by
  rfl

/-- Alle vier Seiten: Pflicht, Geheimhaltung schlägt offenes Interesse, fehlendes Interesse schlägt offene Geheimhaltung. -/
theorem veroeffentlichung_beispiele :
    veroeffentlichungspflicht .ja .nein = .ja ∧ veroeffentlichungspflicht .offen .ja = .nein ∧
    veroeffentlichungspflicht .nein .offen = .nein ∧ veroeffentlichungspflicht .offen .offen = .offen := by
  decide

end AustrianLawLean.BVG.Volksanwaltschaft
