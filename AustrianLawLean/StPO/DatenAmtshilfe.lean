import AustrianLawLean.StPO.Akteneinsicht
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Datenverarbeitung, Amts- und Rechtshilfe und Akteneinsicht (§§ 74 bis 77 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 74 (`NOR40202485`), § 75 (`NOR40202486`), § 76 (`NOR40270827`), § 77 (`NOR40267167`).
Die Akteneinsicht des Beschuldigten (§§ 51 bis 54) steht in `StPO.Akteneinsicht`, die der Opfer (§ 68) in `StPO.OpferAkteneinsichtAnsprueche`.

Das Modul rechnet, **wer personenbezogene Daten verarbeiten darf und was dabei zu beachten ist** (§ 74), **wann Daten zu berichtigen und zu löschen sind** (§ 75), **wie Amts- und Rechtshilfe und die Übermittlung von Daten laufen** (§ 76) und **wann Akteneinsicht aus rechtlichem Interesse und für Forschungszwecke zu gewähren ist** (§ 77).

Zitate:
* **§ 74 StPO:**
  * § 74 Abs 1 Satz 1: „Kriminalpolizei, Staatsanwaltschaft und Gericht dürfen im Rahmen ihrer Aufgaben die hierfür erforderlichen personenbezogenen Daten verarbeiten.“
  * § 74 Abs 1 Satz 2: „Soweit zum Verarbeiten personenbezogener Daten nichts anderes bestimmt wird, finden die Bestimmungen des Datenschutzgesetzes – DSG, BGBl. I Nr. 165/1999, Anwendung.“
  * § 74 Abs 2 Satz 1: „Kriminalpolizei, Staatsanwaltschaft und Gericht haben beim Verarbeiten personenbezogener Daten den Grundsatz der Gesetz- und Verhältnismäßigkeit (§ 5) zu beachten.“
  * § 74 Abs 2 Satz 2: „Jedenfalls haben sie schutzwürdige Interessen der betroffenen Personen an der Geheimhaltung zu wahren und vertraulicher Behandlung personenbezogener Daten Vorrang einzuräumen.“
  * § 74 Abs 2 Satz 3: „Bei der Verarbeitung besonderer Kategorien (§ 39 DSG) und strafrechtlich relevanter personenbezogener Daten haben sie angemessene Vorkehrungen zur Wahrung der Geheimhaltungsinteressen der betroffenen Personen zu treffen.“
* **§ 75 StPO:**
  * § 75 Abs 1 Satz 1: „Unrichtige, unvollständige oder entgegen den Bestimmungen dieses Gesetzes ermittelte personenbezogene Daten sind von Amts wegen oder auf Antrag der betroffenen Person unverzüglich richtig zu stellen, zu vervollständigen oder zu löschen.“
  * § 75 Abs 1 Satz 2: „Behörden und Gerichte sind von der Berichtigung oder Löschung jener personenbezogenen Daten zu verständigen, die ihnen zuvor übermittelt worden sind (§ 76 Abs. 4).“
  * § 75 Abs 1 Satz 3: „Überdies sind von der Berichtigung jene Behörden und öffentlichen Dienststellen des Bundes, der Länder und der Gemeinden sowie andere durch Gesetz eingerichtete Körperschaften und Anstalten des öffentlichen Rechts zu verständigen, von denen die zu berichtigenden Daten stammen.“
  * § 75 Abs 2 Satz 1: „Im Übrigen ist ein Zugriff auf Namensverzeichnisse zu unterbinden, und zwar“ (Z 1) „im Fall einer Verurteilung längstens nach Ablauf von zehn Jahren ab dem Zeitpunkt, ab dem die Strafe vollzogen wurde, wenn jedoch eine Strafe nicht ausgesprochen oder bedingt nachgesehen wurde, ab der Verurteilung,“ (Z 2) „im Fall eines Freispruchs, einer Einstellung des Verfahrens oder eines (endgültigen) Rücktritts von Verfolgung längstens nach Ablauf von zehn Jahren ab der Entscheidung.“
  * § 75 Abs 3: „Nach sechzig Jahren ab den in Abs. 2 angeführten Zeitpunkten sind alle personenbezogenen Daten im direkten Zugriff zu löschen.“
  * § 75 Abs 4 Satz 1: „Personenbezogene Daten, die ausschließlich auf Grund einer Identitätsfeststellung (§ 118), einer körperlichen Untersuchung (§ 123) oder einer molekulargenetischen Analyse (§ 124) gewonnen wurden, dürfen nur solange verarbeitet werden, als wegen der Art der Ausführung der Tat, der Persönlichkeit der betroffenen Person oder auf Grund anderer Umstände zu befürchten ist, dass diese Person eine strafbare Handlung mit nicht bloß leichten Folgen begehen werde.“
  * § 75 Abs 4 Satz 2: „Wird der Angeklagte rechtskräftig freigesprochen oder das Ermittlungsverfahren ohne Vorbehalt späterer Verfolgung eingestellt, so sind diese personenbezogenen Daten zu löschen.“
* **§ 76 StPO:**
  * § 76 Abs 1 Satz 1: „Kriminalpolizei, Staatsanwaltschaften und Gerichte sind zur Wahrnehmung ihrer Aufgaben nach diesem Gesetz berechtigt, die Unterstützung aller Behörden und öffentlichen Dienststellen des Bundes, der Länder und der Gemeinden sowie anderer durch Gesetz eingerichteter Körperschaften und Anstalten des öffentlichen Rechts unmittelbar in Anspruch zu nehmen.“
  * § 76 Abs 1 Satz 2: „Solchen Ersuchen ist ehest möglich zu entsprechen oder es sind entgegen stehende Hindernisse unverzüglich bekannt zu geben.“
  * § 76 Abs 1 Satz 3: „Erforderlichenfalls ist Akteneinsicht zu gewähren.“
  * § 76 Abs 2: „Ersuchen von kriminalpolizeilichen Behörden, Staatsanwaltschaften und Gerichten, die sich auf Straftaten einer bestimmten Person beziehen, dürfen mit dem Hinweis auf bestehende gesetzliche Verpflichtungen zur Geheimhaltung oder darauf, dass es sich um automationsunterstützt verarbeitete personenbezogene Daten handelt, nur dann abgelehnt werden, wenn entweder diese Verpflichtungen ausdrücklich auch gegenüber Strafgerichten auferlegt sind oder wenn der Beantwortung überwiegende öffentliche Interessen entgegenstehen, die im Einzelnen anzuführen und zu begründen sind.“
  * § 76 Abs 2a: „Wird einem Ersuchen einer Staatsanwaltschaft um Amts- oder Rechtshilfe von einem ersuchten Gericht nicht oder nicht vollständig entsprochen, so hat das dem ersuchten Gericht übergeordnete Oberlandesgericht auf Antrag der Staatsanwaltschaft ohne vorhergehende mündliche Verhandlung über die Rechtsmäßigkeit der unterlassenen Amts- oder Rechtshilfe oder über den sonstigen Gegenstand der Meinungsverschiedenheit zu entscheiden.“
  * § 76 Abs 4 Satz 1: „Eine Übermittlung personenbezogener Daten, die nach diesem Gesetz ermittelt wurden, darf nur an Behörden und Gerichte auf Grund einer ausdrücklichen gesetzlichen Ermächtigung sowie nur dann vorgenommen werden, wenn die Verwendung dieser Daten in einem Strafverfahren als Beweis zulässig ist.“
  * § 76 Abs 4 Satz 2: „Sie hat zu unterbleiben, wenn“ (Z 1) „die mit der Übermittlung verfolgten Zwecke nicht im gesetzlichen Zuständigkeitsbereich der ersuchenden Behörden und Gerichte liegen oder“ (Z 2) „im Einzelfall schutzwürdige Geheimhaltungsinteressen (§ 1 Abs. 1 DSG) die mit der Übermittlung verfolgten Zwecke überwiegen, insbesondere wenn es sich um personenbezogene Daten handelt, die durch eine körperliche Untersuchung, eine molekulargenetische Untersuchung (§§ 123 und 124) oder eine Ermittlungsmaßnahme nach dem 4. bis 6. Abschnitt des 8. Hauptstücks ermittelt worden sind, oder eine Übermittlung den Zweck der Ermittlungen gefährden würde.“
  * § 76 Abs 5: „Vom Beginn und von der Beendigung eines Strafverfahrens gegen Beamte ist die Dienstbehörde zu verständigen.“
  * § 76 Abs 6 Satz 1: „Kriminalpolizei, Staatsanwaltschaften und Gerichte sind berechtigt, nach diesem Gesetz ermittelte personenbezogene Daten, die zulässig in einem Strafverfahren Verwendung finden können,“ (Z 1) „zum Zweck der Vorbeugung einer mit beträchtlicher Strafe bedrohten Handlung (§ 17 SPG) gegen Leben, Gesundheit, Freiheit oder Sittlichkeit an die Teilnehmer einer sicherheitspolizeilichen Fallkonferenz (§ 22 Abs. 2 SPG);“ (Z 2) „zum Zweck des vorbeugenden Schutzes vor verfassungsgefährdenden Angriffen (§ 6 Abs. 2 Staatsschutz- und Nachrichtendienst-Gesetz – SNG, BGBl. I Nr. 5/2016) an die Teilnehmer einer Fallkonferenz Staatsschutz (§ 6a Abs. 1 SNG)“ (Schlussteil) „zu übermitteln.“ „Dies hat jedenfalls dann zu unterbleiben, wenn im Einzelfall schutzwürdige Geheimhaltungsinteressen (§ 1 Abs. 1 DSG) die mit der Übermittlung verfolgten Zwecke überwiegen.“
* **§ 77 StPO:**
  * § 77 Abs 1: „Im Falle begründeten rechtlichen Interesses haben Staatsanwaltschaften und Gerichte auch außer den in diesem Gesetz besonders bezeichneten Fällen Einsicht in die ihnen vorliegenden Ergebnisse eines Ermittlungs- oder Hauptverfahrens zu gewähren, soweit dem nicht überwiegende öffentliche oder private Interessen entgegenstehen.“
  * § 77 Abs 2 Satz 1: „Zum Zweck einer nicht personenbezogenen Auswertung für wissenschaftliche oder historische Forschungszwecke, statistische Zwecke oder vergleichbare, im öffentlichen Interesse liegende Untersuchungen können die Staatsanwaltschaften, die Leitungen der Gerichte und das Bundesministerium für Justiz auf Ersuchen der Leitung anerkannter wissenschaftlicher Einrichtungen die Übermittlung personenbezogener Daten durch Erteilung von Auskünften, Einsicht in Akten eines Verfahrens und Herstellung von Kopien oder Ausdrucken bewilligen, soweit diese Daten pseudonymisiert wurden.“
  * § 77 Abs 2 Satz 2: „Ist eine Pseudonymisierung nicht oder nur mit einem unverhältnismäßigen Aufwand möglich, darf eine Übermittlung nur erfolgen, wenn das öffentliche Interesse an der Forschungsarbeit das schutzwürdige Geheimhaltungsinteresse der betroffenen Personen (§ 1 Abs. 1 DSG) erheblich überwiegt.“
  * § 77 Abs 3: „§ 54 ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 74 (41 Treffer), § 75 (1), § 76 (4), § 77 (25). Nicht abgefragt: VwGH und VfGH. Es fehlen 31 (§ 74) und 15 (§ 77) Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: die Rechtssätze zu § 74, § 75, § 76 und § 77 in der **früheren Gliederung** (Befangenheit und Ablehnung von Richtern, Aufsichtsbeschwerde gegen Staatsanwälte, Zustellung und Verkündung: RS0097037, RS0117042, RS0097132, RS0096692, RS0119759, RS0097146, RS0114572, RS0072619, RS0097161 [früherer § 74], RS0096897 [früherer § 76], RS0091907, RS0096901, RS0110492, RS0119782, RS0036434, RS0096686, RS0097299 [früherer § 77]); RS0133323 (§ 71, steht in `StPO.Privatanklaeger`); RS0132921 (Polizeiarzt als Beamter nach § 74 Abs 1 Z 4 StGB, nicht Gegenstand der §§ 74 bis 77 StPO); RS0129845 (§ 54, steht in `StPO.Akteneinsicht`); OLG Linz RL0000094 (zur früheren Fassung von § 77 und zur Ausscheidung des Aktes).

* **OGH RS0132919** (`ECLI:AT:OGH0002:2019:RS0132919`, 11Os76/19i, Norm StPO § 76 Abs 4): »Sie setzt generell voraus, dass eine ausdrückliche gesetzliche Ermächtigung (zur Datenübermittlung) besteht, diese Daten in einem Strafverfahren zulässigerweise als Beweis Verwendung finden dürfen und der Übermittlung keine überwiegend schutzwürdigen Interessen des betroffenen Grundrechtsträgers entgegenstehen.« Das bildet `uebermittlungDarf` ab (notwendige Bedingungen).
* **OGH RS0125893** (`ECLI:AT:OGH0002:2010:RS0125893`, 16Ok3/10, Normen StPO § 76, § 2 Abs 1, § 3 Abs 1): »Stellt eine Staatsanwaltschaft ein Begehren auf Amtshilfe durch Übersendung eines Kartellakts im Rahmen des ihr obliegenden gesetzlichen Wirkungsbereichs (§ 2 Abs 1, § 3 Abs 1 StPO), hat das Kartellgericht diesem Ersuchen ohne Rücksicht auf die in § 39 Abs 2 KartG normierten besonderen Parteirechte zu entsprechen.« Das bildet `kartellaktAmtshilfe` ab.
* **OLG Linz RL0000237** (`ECLI:AT:OLG0459:2023:RL0000237`, 7Bs139/23z, Norm StPO § 77 Abs 1): »Die erkennbar intendierte Prüfung allfälliger Möglichkeiten der Beseitigung eines der Verleihung der Staatsbürgerschaft entgegenstehenden Urteils ist ein begründetes rechtliches Interesse an der Akteneinsicht iSd § 77 Abs 1 StPO.« Das bildet `begruendetesRechtlichesInteresse` ab.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Im Übrigen‘ (§ 75 Abs 2 Satz 1):** Der vorangehende Absatz verlangt die Berichtigung und Löschung unrichtiger oder rechtswidrig ermittelter Daten; ‚im Übrigen‘ heißt: für die übrigen Daten ist der Zugriff auf Namensverzeichnisse längstens nach Ablauf von zehn Jahren zu unterbinden. Das Ende der Frist ist das Datum zehn Jahre nach dem Anlass (`Datum.plusMonate` mit 120 Monaten; fehlt der Tag, der letzte Tag des Monats).
* **‚Längstens‘ (§ 75 Abs 2):** Zehn Jahre sind die Obergrenze; ein früheres Unterbinden schließt der Satz nicht aus (`zugriffUnterbinden`: vor Ablauf `nichtGeregelt`, danach `besteht`).
* **‚Nach sechzig Jahren‘ (§ 75 Abs 3):** 720 Monate ab den in Abs 2 genannten Zeitpunkten (Anlass wie dort).
* **‚Ausschließlich‘ und ‚nur solange‘ (§ 75 Abs 4 Satz 1):** Die Beschränkung gilt nur für Daten, die ausschließlich aus Identitätsfeststellung, körperlicher Untersuchung oder molekulargenetischer Analyse gewonnen wurden; Verarbeitung ist nur zulässig, solange die Befürchtung besteht (notwendige Bedingung).
* **‚Nur dann abgelehnt‘ (§ 76 Abs 2):** Notwendige Bedingung: Ablehnung ist nur zulässig, wenn die Verpflichtung ausdrücklich auch gegenüber Strafgerichten besteht oder überwiegende öffentliche Interessen im Einzelnen angeführt und begründet sind. Das gilt nur für Ersuchen von kriminalpolizeilichen Behörden, Staatsanwaltschaften und Gerichten, die sich auf Straftaten einer bestimmten Person beziehen, und nur für die Ablehnung mit dem Hinweis auf Geheimhaltungspflichten oder auf automationsunterstützt verarbeitete Daten; für jede andere Ablehnung sagt der Absatz nichts (`nichtGeregelt`).
* **‚Soweit‘ (§ 77 Abs 1):** Einsicht wird gewährt, soweit nicht überwiegende Interessen entgegenstehen; dass das rechtliche Interesse begründet ist, ist eine Wertung (Eingabe). Der Satz gilt ‚auch außer den besonders bezeichneten Fällen‘ und lässt die §§ 51 und 68 unberührt: Fehlt das begründete rechtliche Interesse, sagt § 77 Abs 1 nichts (`einsichtBeiRechtlichemInteresse`: `nichtGeregelt`, nie `ausgeschlossen`); stehen überwiegende Interessen entgegen, besteht die Pflicht dieses Satzes nicht (`ausgeschlossen`).
* **‚Anzuwenden‘ (§ 76 Abs 3, § 77 Abs 2 Satz 3):** § 76 Abs 3 ordnet für den Verkehr mit ausländischen Behörden die völkerrechtlichen Verträge, das ARHG, das EU-JZG und das PolKG an (`auslandsverkehrVorschriftAnzuwenden`), § 77 Abs 2 Satz 3 nimmt die §§ 43 und 44 DSG für die Übermittlung zu Forschungszwecken aus (`paragraph43Und44DsgAnwendbar`); gerechnet wird nur die Anwendbarkeit, nicht der Inhalt dieser Vorschriften.

## Befunde

* **Daten (`daten_beispiele`):** Kriminalpolizei, Staatsanwaltschaft und Gericht verarbeiten erforderliche Daten im Rahmen ihrer Aufgaben und beachten Verhältnismäßigkeit, Geheimhaltung und Vertraulichkeit; für besondere Kategorien sind angemessene Vorkehrungen zu treffen.
* **Berichtigung (`berichtigung_beispiele`, `loeschfristen_beispiele`):** Unrichtige, unvollständige und rechtswidrig ermittelte Daten sind zu berichtigen, zu ergänzen oder zu löschen; der Zugriff auf Namensverzeichnisse endet längstens nach zehn Jahren ab Vollzug der Strafe bzw. Verurteilung bzw. Entscheidung, alle Daten sind im direkten Zugriff nach sechzig Jahren zu löschen.
* **Amts- und Rechtshilfe (`amtshilfe_beispiele`):** Ersuchen sind ehest möglich zu erledigen oder Hindernisse unverzüglich bekanntzugeben; die Ablehnung wegen Geheimhaltung ist nur zulässig, wenn die Verpflichtung auch gegenüber Strafgerichten gilt oder überwiegende öffentliche Interessen begründet sind; bei Uneinigkeit entscheidet das Oberlandesgericht.
* **Übermittlung (`uebermittlung_beispiele`):** Daten werden nur auf Grund ausdrücklicher gesetzlicher Ermächtigung und bei zulässiger Beweisverwendung übermittelt; sie unterbleibt bei Zwecken außerhalb der Zuständigkeit, überwiegenden Geheimhaltungsinteressen oder Gefährdung der Ermittlungen; an Fallkonferenzen nur zu den genannten Zwecken und nie bei überwiegenden Geheimhaltungsinteressen; die Dienstbehörde ist bei Beamten vom Beginn und der Beendigung zu verständigen.
* **Akteneinsicht (`einsicht_beispiele`):** Bei begründetem rechtlichen Interesse, außer bei überwiegenden Interessen; für Forschungszwecke bei Pseudonymisierung, sonst nur wenn das öffentliche Interesse erheblich überwiegt.

**Annahmen:** Alle Wertungen sind Eingaben. Die Verweise auf das DSG, das SPG, das SNG, das KartG, das StVG und die §§ 118, 123, 124 StPO werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

* @nicht-modelliert p75/abs4/satz3: ‚Die §§ 73 und 74 SPG bleiben hievon unberührt‘; Verweis auf das SPG ohne eigene Rechenregel.
* @nicht-modelliert p75/abs4/satz4: Anmerkung ‚(Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 71/2014)‘; kein Regelungsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74, 75, 76, 77 StPO, OGH RS0132919, RS0125893, OLG Linz RL0000237 | `daten_beispiele`, `berichtigung_beispiele`, `loeschfristen_beispiele`, `amtshilfe_beispiele`, `uebermittlung_beispiele`, `einsicht_beispiele`

namespace AustrianLawLean.StPO.DatenAmtshilfe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 74: Verarbeitung personenbezogener Daten -/

/-- Wer personenbezogene Daten nach § 74 verarbeitet. -/
inductive Verarbeiter where
  | kriminalpolizei
  | staatsanwaltschaft
  | gericht
  | andere
  deriving DecidableEq, Repr

/-- § 74 Abs 1 Satz 1: Kriminalpolizei, Staatsanwaltschaft und Gericht dürfen im Rahmen ihrer Aufgaben die hierfür erforderlichen personenbezogenen Daten verarbeiten. Hinreichend: eine der drei Stellen, im Rahmen ihrer Aufgaben, Daten erforderlich
    (`Wertung`); sonst sagt der Satz nichts.
    * @key p74/abs1/satz1 -/
def datenVerarbeitenDuerfen (v : Verarbeiter) (imRahmenIhrerAufgaben : Bool) (erforderlich : Wertung) : Ausgang :=
  match v with
  | .andere => .nichtGeregelt
  | _ => vonWertungHinreichend (Wertung.und (Wertung.ofBool imRahmenIhrerAufgaben) erforderlich)

/-- § 74 Abs 1 Satz 2: Soweit zum Verarbeiten personenbezogener Daten nichts anderes bestimmt wird, finden die Bestimmungen des Datenschutzgesetzes Anwendung. Ist nichts anderes bestimmt, `besteht` das; sonst entscheidet diese Bestimmung (`nichtGeregelt`).
    * @key p74/abs1/satz2 -/
def datenschutzgesetzAnwendbar (anderesBestimmt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht anderesBestimmt)

/-- Die Pflichten beim Verarbeiten nach § 74 Abs 2. -/
inductive Pflicht where
  /-- Satz 1: Grundsatz der Gesetz- und Verhältnismäßigkeit (§ 5). -/
  | gesetzUndVerhaeltnismaessigkeit
  /-- Satz 2: schutzwürdige Geheimhaltungsinteressen wahren. -/
  | geheimhaltungsinteressenWahren
  /-- Satz 2: vertraulicher Behandlung Vorrang einräumen. -/
  | vertraulichkeitVorrang
  /-- Satz 3: angemessene Vorkehrungen bei besonderen Kategorien und strafrechtlich relevanten Daten. -/
  | angemesseneVorkehrungen
  deriving DecidableEq, Repr

/-- § 74 Abs 2: Kriminalpolizei, Staatsanwaltschaft und Gericht haben beim Verarbeiten den Grundsatz der Gesetz- und Verhältnismäßigkeit zu beachten (Satz 1), jedenfalls schutzwürdige Geheimhaltungsinteressen zu wahren und vertraulicher Behandlung Vorrang
    einzuräumen (Satz 2) und bei besonderen Kategorien und strafrechtlich relevanten Daten angemessene Vorkehrungen zu treffen (Satz 3). Für andere Stellen sagt § 74 nichts (`none`).
    * @key p74/abs2/satz1
    * @key p74/abs2/satz2
    * @key p74/abs2/satz3 -/
def pflichtenBeimVerarbeiten (v : Verarbeiter) (besondereKategorienOderStrafrechtlichRelevant : Bool) : Option (List Pflicht) :=
  match v with
  | .andere => none
  | _ =>
    some ([.gesetzUndVerhaeltnismaessigkeit, .geheimhaltungsinteressenWahren, .vertraulichkeitVorrang] ++
      (if besondereKategorienOderStrafrechtlichRelevant then [.angemesseneVorkehrungen] else []))

theorem daten_beispiele :
    datenVerarbeitenDuerfen .kriminalpolizei true .ja = .besteht ∧ datenVerarbeitenDuerfen .gericht true .ja = .besteht ∧ datenVerarbeitenDuerfen .staatsanwaltschaft true .nein = .nichtGeregelt ∧
    datenVerarbeitenDuerfen .staatsanwaltschaft false .ja = .nichtGeregelt ∧ datenVerarbeitenDuerfen .andere true .ja = .nichtGeregelt ∧ datenVerarbeitenDuerfen .gericht true .offen = .offen ∧
    datenschutzgesetzAnwendbar .nein = .besteht ∧ datenschutzgesetzAnwendbar .ja = .nichtGeregelt ∧ datenschutzgesetzAnwendbar .offen = .offen ∧
    pflichtenBeimVerarbeiten .gericht false = some [.gesetzUndVerhaeltnismaessigkeit, .geheimhaltungsinteressenWahren, .vertraulichkeitVorrang] ∧
    pflichtenBeimVerarbeiten .kriminalpolizei true = some [.gesetzUndVerhaeltnismaessigkeit, .geheimhaltungsinteressenWahren, .vertraulichkeitVorrang, .angemesseneVorkehrungen] ∧
    pflichtenBeimVerarbeiten .andere true = none := by
  decide

/-! ## § 75: Berichtigen, Löschen und Sperren -/

/-- Die Maßnahmen nach § 75 Abs 1 Satz 1. -/
inductive Massnahme where
  | richtigStellen
  | vervollstaendigen
  | loeschen
  deriving DecidableEq, Repr

/-- § 75 Abs 1 Satz 1: Unrichtige, unvollständige oder entgegen den Bestimmungen der StPO ermittelte Daten sind von Amts wegen oder auf Antrag unverzüglich richtig zu stellen, zu vervollständigen oder zu löschen. Unrichtig: richtig stellen; unvollständig:
    vervollständigen; rechtswidrig ermittelt: löschen. Trifft nichts davon zu, sagt der Satz nichts (`none`).
    * @key p75/abs1/satz1 -/
def massnahmen (unrichtig unvollstaendig entgegenBestimmungenErmittelt : Bool) : Option (List Massnahme) :=
  let l := (if unrichtig then [Massnahme.richtigStellen] else []) ++ (if unvollstaendig then [Massnahme.vervollstaendigen] else []) ++
    (if entgegenBestimmungenErmittelt then [Massnahme.loeschen] else [])
  if l = [] then none else some l

/-- § 75 Abs 1 Satz 2: Behörden und Gerichte sind von der Berichtigung oder Löschung jener Daten zu verständigen, die ihnen zuvor übermittelt worden sind (§ 76 Abs 4). Waren die Daten zuvor übermittelt, `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p75/abs1/satz2 -/
def empfaengerVerstaendigen (datenZuvorUebermittelt : Bool) : Ausgang := if datenZuvorUebermittelt then .besteht else .nichtGeregelt

/-- § 75 Abs 1 Satz 3: Überdies sind von der Berichtigung (nicht von der Löschung) jene Behörden und öffentlichen Dienststellen zu verständigen, von denen die zu berichtigenden Daten stammen. Berichtigung: Richtigstellen oder Vervollständigen; bei Löschung sagt der
    Satz nichts.
    * @key p75/abs1/satz3 -/
def herkunftsstellenVerstaendigen (m : Massnahme) (datenStammenVonBehoerde : Bool) : Ausgang :=
  match m with
  | .richtigStellen | .vervollstaendigen => if datenStammenVonBehoerde then .besteht else .nichtGeregelt
  | .loeschen => .nichtGeregelt

/-- Der Anlass, von dem die Fristen des § 75 Abs 2 und 3 laufen. Die Tage sind Kalendertage (`Datum.gueltig`): Ein unmöglicher Tag wie der 31. Februar lässt sich nicht eingeben. -/
inductive Anlass where
  /-- Z 1: Verurteilung; Strafe vollzogen am `vollzug` (oder noch nicht vollzogen, `none`); wurde jedoch keine Strafe ausgesprochen oder bedingt nachgesehen, läuft die Frist ab der Verurteilung. -/
  | verurteilung (verurteilungTag : { d : Datum // d.gueltig = true }) (vollzug : Option { d : Datum // d.gueltig = true }) (strafeNichtAusgesprochenOderBedingt : Bool)
  /-- Z 2: Freispruch, Einstellung oder endgültiger Rücktritt von Verfolgung: die Entscheidung. -/
  | freispruchEinstellungRuecktritt (entscheidungTag : { d : Datum // d.gueltig = true })
  deriving DecidableEq, Repr

/-- Der Zeitpunkt, ab dem die Fristen des § 75 Abs 2 und 3 laufen (`none`, solange die Strafe nicht vollzogen und nicht Z 1 zweiter Teil ist).
    * @key p75/abs2/z1
    * @key p75/abs2/z2 -/
def fristbeginn (a : Anlass) : Option { d : Datum // d.gueltig = true } :=
  match a with
  | .verurteilung v vollzug nichtAusgesprochenOderBedingt => if nichtAusgesprochenOderBedingt then some v else vollzug
  | .freispruchEinstellungRuecktritt e => some e

/-- § 75 Abs 2: Im Übrigen ist ein Zugriff auf Namensverzeichnisse längstens nach Ablauf von zehn Jahren ab dem Fristbeginn zu unterbinden. Nach Ablauf (am Tag nach dem Ende) `besteht` die Pflicht; davor sagt der Absatz nichts (`nichtGeregelt`), ein früheres
    Unterbinden schließt er nicht aus; ohne Fristbeginn kein Ergebnis.
    * @key p75/abs2/satz1
    * @key p75/abs2/z1
    * @key p75/abs2/z2 -/
def zugriffUnterbinden (a : Anlass) (heute : { d : Datum // d.gueltig = true }) : Ausgang :=
  match fristbeginn a with
  | none => .nichtGeregelt
  | some b => if (b.val.plusMonate 120).toTag < heute.val.toTag then .besteht else .nichtGeregelt

/-- § 75 Abs 3: Nach sechzig Jahren ab den in Abs 2 angeführten Zeitpunkten sind alle personenbezogenen Daten im direkten Zugriff zu löschen. Nach Ablauf (am Tag nach dem Ende) `besteht` die Pflicht; davor sagt der Absatz nichts.
    * @key p75/abs3 -/
def loeschungImDirektenZugriff (a : Anlass) (heute : { d : Datum // d.gueltig = true }) : Ausgang :=
  match fristbeginn a with
  | none => .nichtGeregelt
  | some b => if (b.val.plusMonate 720).toTag < heute.val.toTag then .besteht else .nichtGeregelt

/-- § 75 Abs 4 Satz 1: Daten, die ausschließlich auf Grund einer Identitätsfeststellung, körperlichen Untersuchung oder molekulargenetischen Analyse gewonnen wurden, dürfen nur solange verarbeitet werden, als zu befürchten ist, dass die Person eine strafbare
    Handlung mit nicht bloß leichten Folgen begehen werde. Notwendige Bedingung: Besteht die Befürchtung nicht, ist die Verarbeitung ausgeschlossen; für andere Daten sagt der Satz nichts.
    * @key p75/abs4/satz1 -/
def erkennungsdatenVerarbeiten (ausschliesslichAusDiesenMassnahmen : Bool) (befuerchtungStrafbareHandlungNichtBlossLeichteFolgen : Wertung) : Ausgang :=
  if ausschliesslichAusDiesenMassnahmen then vonWertungNotwendig befuerchtungStrafbareHandlungNichtBlossLeichteFolgen else .nichtGeregelt

/-- § 75 Abs 4 Satz 2: Wird der Angeklagte rechtskräftig freigesprochen oder das Ermittlungsverfahren ohne Vorbehalt späterer Verfolgung eingestellt, so sind diese Daten zu löschen. Hinreichend; sonst sagt der Satz nichts.
    * @key p75/abs4/satz2 -/
def erkennungsdatenLoeschen (rechtskraeftigFreigesprochen eingestelltOhneVorbehalt : Bool) : Ausgang :=
  if rechtskraeftigFreigesprochen || eingestelltOhneVorbehalt then .besteht else .nichtGeregelt

theorem berichtigung_beispiele :
    massnahmen true false false = some [.richtigStellen] ∧ massnahmen false true false = some [.vervollstaendigen] ∧ massnahmen false false true = some [.loeschen] ∧
    massnahmen true true false = some [.richtigStellen, .vervollstaendigen] ∧ massnahmen false false false = none ∧
    empfaengerVerstaendigen true = .besteht ∧ empfaengerVerstaendigen false = .nichtGeregelt ∧
    herkunftsstellenVerstaendigen .richtigStellen true = .besteht ∧ herkunftsstellenVerstaendigen .loeschen true = .nichtGeregelt ∧ herkunftsstellenVerstaendigen .vervollstaendigen false = .nichtGeregelt ∧
    erkennungsdatenVerarbeiten true .ja = .nichtGeregelt ∧ erkennungsdatenVerarbeiten true .nein = .ausgeschlossen ∧ erkennungsdatenVerarbeiten false .nein = .nichtGeregelt ∧
    erkennungsdatenVerarbeiten true .offen = .offen ∧
    erkennungsdatenLoeschen true false = .besteht ∧ erkennungsdatenLoeschen false true = .besteht ∧ erkennungsdatenLoeschen false false = .nichtGeregelt := by
  decide

/-- Beispiele zu den Fristen: Eine Verurteilung zu einer Freiheitsstrafe, die am 15. März 2020 vollzogen wurde: Zugriff längstens bis Ablauf des 15. März 2030 (am 15. März 2030 noch nicht, am 16. März 2030 zu unterbinden); wurde die Strafe bedingt nachgesehen,
    läuft die Frist ab der Verurteilung (10. Jänner 2019: Ablauf 10. Jänner 2029); ist die Strafe noch nicht vollzogen, läuft keine Frist; ein Freispruch am 29. Februar 2024: Ablauf am 28. Februar 2034 (der Tag fehlt, 2034 ist kein Schaltjahr), 60 Jahre später der 29. Februar 2084 (2084 ist ein Schaltjahr; am 29. Februar 2084 noch nicht, am 1. März 2084 zu löschen). -/
theorem loeschfristen_beispiele :
    zugriffUnterbinden (.verurteilung ⟨⟨2019, 1, 10⟩, by decide⟩ (some ⟨⟨2020, 3, 15⟩, by decide⟩) false) ⟨⟨2030, 3, 15⟩, by decide⟩ = .nichtGeregelt ∧
    zugriffUnterbinden (.verurteilung ⟨⟨2019, 1, 10⟩, by decide⟩ (some ⟨⟨2020, 3, 15⟩, by decide⟩) false) ⟨⟨2030, 3, 16⟩, by decide⟩ = .besteht ∧
    zugriffUnterbinden (.verurteilung ⟨⟨2019, 1, 10⟩, by decide⟩ none true) ⟨⟨2029, 1, 11⟩, by decide⟩ = .besteht ∧
    zugriffUnterbinden (.verurteilung ⟨⟨2019, 1, 10⟩, by decide⟩ none true) ⟨⟨2029, 1, 10⟩, by decide⟩ = .nichtGeregelt ∧
    zugriffUnterbinden (.verurteilung ⟨⟨2019, 1, 10⟩, by decide⟩ none false) ⟨⟨2050, 1, 1⟩, by decide⟩ = .nichtGeregelt ∧
    zugriffUnterbinden (.freispruchEinstellungRuecktritt ⟨⟨2024, 2, 29⟩, by decide⟩) ⟨⟨2034, 3, 1⟩, by decide⟩ = .besteht ∧
    zugriffUnterbinden (.freispruchEinstellungRuecktritt ⟨⟨2024, 2, 29⟩, by decide⟩) ⟨⟨2034, 2, 28⟩, by decide⟩ = .nichtGeregelt ∧
    loeschungImDirektenZugriff (.freispruchEinstellungRuecktritt ⟨⟨2024, 2, 29⟩, by decide⟩) ⟨⟨2084, 2, 28⟩, by decide⟩ = .nichtGeregelt ∧
    loeschungImDirektenZugriff (.freispruchEinstellungRuecktritt ⟨⟨2024, 2, 29⟩, by decide⟩) ⟨⟨2084, 2, 29⟩, by decide⟩ = .nichtGeregelt ∧
    loeschungImDirektenZugriff (.freispruchEinstellungRuecktritt ⟨⟨2024, 2, 29⟩, by decide⟩) ⟨⟨2084, 3, 1⟩, by decide⟩ = .besteht ∧
    loeschungImDirektenZugriff (.verurteilung ⟨⟨2019, 1, 10⟩, by decide⟩ none false) ⟨⟨2100, 1, 1⟩, by decide⟩ = .nichtGeregelt := by
  decide +kernel

/-! ## § 76: Amts- und Rechtshilfe, Übermittlung von Daten -/

/-- § 76 Abs 1 Satz 1: Kriminalpolizei, Staatsanwaltschaften und Gerichte sind zur Wahrnehmung ihrer Aufgaben nach der StPO berechtigt, die Unterstützung aller Behörden und öffentlichen Dienststellen unmittelbar in Anspruch zu nehmen. Hinreichend: eine
    der drei Stellen und zur Wahrnehmung ihrer Aufgaben; sonst sagt der Satz nichts.
    * @key p76/abs1/satz1 -/
def unterstuetzungInAnspruchNehmen (v : Verarbeiter) (zurWahrnehmungIhrerAufgaben : Bool) : Ausgang :=
  match v with
  | .andere => .nichtGeregelt
  | _ => if zurWahrnehmungIhrerAufgaben then .besteht else .nichtGeregelt

/-- Die Antwort auf ein Ersuchen nach § 76 Abs 1 Satz 2. -/
inductive Reaktion where
  | entsprechenEhestMoeglich
  | hindernisseUnverzueglichBekanntGeben
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 2: Solchen Ersuchen ist ehest möglich zu entsprechen oder es sind entgegen stehende Hindernisse unverzüglich bekannt zu geben. Kann entsprochen werden, ist zu entsprechen; stehen Hindernisse entgegen, sind sie bekannt zu geben.
    * @key p76/abs1/satz2 -/
def ersuchenErledigen (kannEntsprochenWerden : Wertung) : Reaktion :=
  match kannEntsprochenWerden with
  | .ja => .entsprechenEhestMoeglich
  | .nein => .hindernisseUnverzueglichBekanntGeben
  | .offen => .offen

/-- § 76 Abs 1 Satz 3: Erforderlichenfalls ist Akteneinsicht zu gewähren. Ist sie erforderlich, `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p76/abs1/satz3 -/
def akteneinsichtGewaehren (erforderlich : Wertung) : Ausgang := vonWertungHinreichend erforderlich

/-- § 76 Abs 2: Ersuchen, die sich auf Straftaten einer bestimmten Person beziehen, dürfen mit dem Hinweis auf Geheimhaltungsverpflichtungen oder automationsunterstützt verarbeitete Daten nur dann abgelehnt werden, wenn entweder diese Verpflichtungen
    ausdrücklich auch gegenüber Strafgerichten auferlegt sind oder der Beantwortung überwiegende öffentliche Interessen entgegenstehen, die im Einzelnen anzuführen und zu begründen sind. Voraussetzungen des Absatzes: Das Ersuchen stammt von einer kriminalpolizeilichen Behörde, Staatsanwaltschaft oder einem Gericht
    (`ersuchender`), bezieht sich auf Straftaten einer bestimmten Person und die Ablehnung beruft sich auf Geheimhaltungsverpflichtungen oder automationsunterstützt verarbeitete Daten; fehlt eine davon, sagt der Absatz nichts (`nichtGeregelt`). Dann gilt die notwendige Bedingung: Ohne eine
    der beiden Möglichkeiten ist die Ablehnung ausgeschlossen; mit einer davon entscheidet der Absatz allein nichts.
    * @key p76/abs2 -/
def ablehnungZulaessig (ersuchender : Verarbeiter) (bezieheSichAufStraftatenEinerBestimmtenPerson hinweisAufGeheimhaltungOderAutomationsunterstuetzteDaten : Bool)
    (ausdruecklichAuchGegenueberStrafgerichten : Bool) (ueberwiegendeOeffentlicheInteressen : Wertung) (imEinzelnenAngefuehrtUndBegruendet : Bool) : Ausgang :=
  if ersuchender = .andere || !bezieheSichAufStraftatenEinerBestimmtenPerson || !hinweisAufGeheimhaltungOderAutomationsunterstuetzteDaten then .nichtGeregelt
  else vonWertungNotwendig (Wertung.oder (Wertung.ofBool ausdruecklichAuchGegenueberStrafgerichten) (Wertung.und ueberwiegendeOeffentlicheInteressen (Wertung.ofBool imEinzelnenAngefuehrtUndBegruendet)))

/-- § 76 Abs 2a: Wird einem Ersuchen einer Staatsanwaltschaft um Amts- oder Rechtshilfe von einem ersuchten Gericht nicht oder nicht vollständig entsprochen, hat das übergeordnete Oberlandesgericht auf Antrag der Staatsanwaltschaft ohne vorhergehende mündliche
    Verhandlung über die Rechtsmäßigkeit der unterlassenen Hilfe zu entscheiden. Hinreichend: Ersuchen der Staatsanwaltschaft, nicht oder nicht vollständig entsprochen und Antrag der Staatsanwaltschaft; dann entscheidet das Oberlandesgericht (nicht die Staatsanwaltschaft
    selbst).
    * @key p76/abs2a -/
def oberlandesgerichtEntscheidet (ersuchenDerStaatsanwaltschaft ersuchtesGerichtEntsprichtNichtVollstaendig antragDerStaatsanwaltschaft : Bool) : Ausgang :=
  if ersuchenDerStaatsanwaltschaft && ersuchtesGerichtEntsprichtNichtVollstaendig && antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0125893): Stellt eine Staatsanwaltschaft ein Begehren auf Amtshilfe durch Übersendung eines Kartellakts im Rahmen ihres gesetzlichen Wirkungsbereichs, hat das Kartellgericht diesem Ersuchen ohne Rücksicht auf die besonderen Parteirechte nach § 39 Abs 2
    KartG zu entsprechen: `besteht` im Wirkungsbereich; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 76. -/
def kartellaktAmtshilfe (imGesetzlichenWirkungsbereichDerStaatsanwaltschaft : Bool) : Ausgang :=
  if imGesetzlichenWirkungsbereichDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 76 Abs 4 Satz 1 und 2 mit RS0132919: Eine Übermittlung personenbezogener Daten, die nach der StPO ermittelt wurden, darf nur an Behörden und Gerichte auf Grund einer ausdrücklichen gesetzlichen Ermächtigung (`ausdruecklicheErmaechtigung`) und nur dann vorgenommen werden,
    wenn die Verwendung der Daten in einem Strafverfahren als Beweis zulässig ist (`beweisverwendungZulaessig`; Satz 1: notwendige Bedingungen). Sie hat zu unterbleiben, wenn die Zwecke nicht im Zuständigkeitsbereich der ersuchenden Behörde liegen (Z 1) oder
    schutzwürdige Geheimhaltungsinteressen die Zwecke überwiegen oder die Übermittlung den Zweck der Ermittlungen gefährden würde (Z 2). Ein Unterbleibensgrund oder eine fehlende Bedingung macht die Übermittlung ausgeschlossen; sind alle Bedingungen erfüllt und kein Grund
    gegeben, entscheidet der Absatz allein nichts (`nichtGeregelt`).
    * @key p76/abs4/satz1
    * @key p76/abs4/satz2
    * @key p76/abs4/z1
    * @key p76/abs4/z2/satz1
    * @key p76/abs4/z2/satz2 -/
def uebermittlungDarf (ausdruecklicheErmaechtigung beweisverwendungZulaessig : Bool) (zweckAusserhalbZustaendigkeitDerErsuchenden geheimhaltungsinteressenUeberwiegen zweckDerErmittlungenGefaehrdet : Wertung) : Ausgang :=
  vonWertungNotwendig
    (Wertung.und (Wertung.ofBool (ausdruecklicheErmaechtigung && beweisverwendungZulaessig))
      (Wertung.nicht (Wertung.oder zweckAusserhalbZustaendigkeitDerErsuchenden (Wertung.oder geheimhaltungsinteressenUeberwiegen zweckDerErmittlungenGefaehrdet))))

/-- Das Ereignis eines Strafverfahrens gegen Beamte (§ 76 Abs 5). -/
inductive Verfahrensereignis where
  | beginn
  | beendigung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 76 Abs 5: Vom Beginn und von der Beendigung eines Strafverfahrens gegen Beamte ist die Dienstbehörde zu verständigen. Bei Beginn und Beendigung `besteht` die Pflicht (bei Verfahren gegen Beamte); sonst sagt der Absatz nichts.
    * @key p76/abs5 -/
def dienstbehoerdeVerstaendigen (verfahrenGegenBeamte : Bool) (e : Verfahrensereignis) : Ausgang :=
  match e with
  | .beginn | .beendigung => if verfahrenGegenBeamte then .besteht else .nichtGeregelt
  | .sonstiges => .nichtGeregelt

/-- § 76 Abs 6: Kriminalpolizei, Staatsanwaltschaften und Gerichte sind berechtigt, nach der StPO ermittelte personenbezogene Daten, die zulässig in einem Strafverfahren Verwendung finden können, zur Vorbeugung (Z 1) an die Teilnehmer einer sicherheitspolizeilichen
    Fallkonferenz oder zum vorbeugenden Schutz vor verfassungsgefährdenden Angriffen (Z 2) an die Teilnehmer einer Fallkonferenz Staatsschutz zu übermitteln; dies hat jedenfalls zu unterbleiben (`ausgeschlossen`), wenn schutzwürdige Geheimhaltungsinteressen die Zwecke
    überwiegen.
    * @key p76/abs6/satz1
    * @key p76/abs6/z1
    * @key p76/abs6/z2
    * @key p76/abs6/s1/satz1
    * @key p76/abs6/s1/satz2 -/
def uebermittlungAnFallkonferenz (zweckNachZ1 zweckNachZ2 verwendungImStrafverfahrenZulaessig : Bool) (geheimhaltungsinteressenUeberwiegen : Wertung) : Ausgang :=
  match geheimhaltungsinteressenUeberwiegen with
  | .ja => .ausgeschlossen
  | .nein => if (zweckNachZ1 || zweckNachZ2) && verwendungImStrafverfahrenZulaessig then .besteht else .nichtGeregelt
  | .offen => if (zweckNachZ1 || zweckNachZ2) && verwendungImStrafverfahrenZulaessig then .offen else .nichtGeregelt

/-- Die Vorschriften, die § 76 Abs 3 für den Verkehr mit ausländischen Behörden nennt. -/
inductive Auslandsvorschrift where
  | voelkerrechtlicheVertraege
  /-- Auslieferungs- und Rechtshilfegesetz. -/
  | arhg
  /-- Bundesgesetz über die justizielle Zusammenarbeit in Strafsachen mit den Mitgliedstaaten der Europäischen Union. -/
  | euJZG
  /-- Polizeikooperationsgesetz. -/
  | polKG
  /-- Jede andere Vorschrift. -/
  | andere
  deriving DecidableEq, Repr

/-- § 76 Abs 3: Auf den Verkehr mit ausländischen Behörden sind völkerrechtliche Verträge, das Auslieferungs- und Rechtshilfegesetz, das Bundesgesetz über die justizielle Zusammenarbeit in Strafsachen mit den Mitgliedstaaten der Europäischen Union sowie das Polizeikooperationsgesetz anzuwenden.
    Beim Verkehr mit ausländischen Behörden `besteht` die Anwendung der vier genannten Vorschriften; für andere Vorschriften und außerhalb dieses Verkehrs sagt der Absatz nichts (`nichtGeregelt`). Der Inhalt dieser Vorschriften wird nicht gerechnet.
    * @key p76/abs3 -/
def auslandsverkehrVorschriftAnzuwenden (verkehrMitAuslaendischenBehoerden : Bool) (v : Auslandsvorschrift) : Ausgang :=
  match v with
  | .voelkerrechtlicheVertraege | .arhg | .euJZG | .polKG => if verkehrMitAuslaendischenBehoerden then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

theorem amtshilfe_beispiele :
    unterstuetzungInAnspruchNehmen .kriminalpolizei true = .besteht ∧ unterstuetzungInAnspruchNehmen .gericht false = .nichtGeregelt ∧ unterstuetzungInAnspruchNehmen .andere true = .nichtGeregelt ∧
    ersuchenErledigen .ja = .entsprechenEhestMoeglich ∧ ersuchenErledigen .nein = .hindernisseUnverzueglichBekanntGeben ∧ ersuchenErledigen .offen = .offen ∧
    akteneinsichtGewaehren .ja = .besteht ∧ akteneinsichtGewaehren .nein = .nichtGeregelt ∧ akteneinsichtGewaehren .offen = .offen ∧
    ablehnungZulaessig .staatsanwaltschaft true true false .nein true = .ausgeschlossen ∧ ablehnungZulaessig .staatsanwaltschaft true true true .nein false = .nichtGeregelt ∧
    ablehnungZulaessig .gericht true true false .ja true = .nichtGeregelt ∧ ablehnungZulaessig .kriminalpolizei true true false .ja false = .ausgeschlossen ∧
    ablehnungZulaessig .staatsanwaltschaft true true false .offen true = .offen ∧
    ablehnungZulaessig .andere true true false .nein true = .nichtGeregelt ∧ ablehnungZulaessig .staatsanwaltschaft false true false .nein true = .nichtGeregelt ∧
    ablehnungZulaessig .staatsanwaltschaft true false false .nein true = .nichtGeregelt ∧
    oberlandesgerichtEntscheidet true true true = .besteht ∧ oberlandesgerichtEntscheidet true true false = .nichtGeregelt ∧ oberlandesgerichtEntscheidet true false true = .nichtGeregelt ∧
    kartellaktAmtshilfe true = .besteht ∧ kartellaktAmtshilfe false = .nichtGeregelt ∧
    auslandsverkehrVorschriftAnzuwenden true .arhg = .besteht ∧ auslandsverkehrVorschriftAnzuwenden true .voelkerrechtlicheVertraege = .besteht ∧ auslandsverkehrVorschriftAnzuwenden true .euJZG = .besteht ∧
    auslandsverkehrVorschriftAnzuwenden true .polKG = .besteht ∧ auslandsverkehrVorschriftAnzuwenden true .andere = .nichtGeregelt ∧ auslandsverkehrVorschriftAnzuwenden false .arhg = .nichtGeregelt := by
  decide

theorem uebermittlung_beispiele :
    uebermittlungDarf true true .nein .nein .nein = .nichtGeregelt ∧ uebermittlungDarf false true .nein .nein .nein = .ausgeschlossen ∧ uebermittlungDarf true false .nein .nein .nein = .ausgeschlossen ∧
    uebermittlungDarf true true .ja .nein .nein = .ausgeschlossen ∧ uebermittlungDarf true true .nein .ja .nein = .ausgeschlossen ∧ uebermittlungDarf true true .nein .nein .ja = .ausgeschlossen ∧
    uebermittlungDarf true true .nein .nein .offen = .offen ∧ uebermittlungDarf false true .nein .nein .offen = .ausgeschlossen ∧
    dienstbehoerdeVerstaendigen true .beginn = .besteht ∧ dienstbehoerdeVerstaendigen true .beendigung = .besteht ∧ dienstbehoerdeVerstaendigen true .sonstiges = .nichtGeregelt ∧
    dienstbehoerdeVerstaendigen false .beginn = .nichtGeregelt ∧
    uebermittlungAnFallkonferenz true false true .nein = .besteht ∧ uebermittlungAnFallkonferenz false true true .nein = .besteht ∧ uebermittlungAnFallkonferenz true false true .ja = .ausgeschlossen ∧
    uebermittlungAnFallkonferenz false false true .nein = .nichtGeregelt ∧ uebermittlungAnFallkonferenz true false false .nein = .nichtGeregelt ∧
    uebermittlungAnFallkonferenz true false true .offen = .offen ∧ uebermittlungAnFallkonferenz false true true .offen = .offen ∧
    uebermittlungAnFallkonferenz false false true .offen = .nichtGeregelt ∧ uebermittlungAnFallkonferenz true false false .offen = .nichtGeregelt := by
  decide

/-! ## § 77: Akteneinsicht -/

/-- Rechtsprechung (OLG Linz RL0000237) und § 77 Abs 1: Die Prüfung der Möglichkeiten, ein der Verleihung der Staatsbürgerschaft entgegenstehendes Urteil zu beseitigen, ist ein begründetes rechtliches Interesse an der Akteneinsicht; sonst ist es eine Wertung
    (Eingabe).
    * Rechtsprechung zu § 77 Abs 1. -/
def begruendetesRechtlichesInteresse (pruefungBeseitigungUrteilFuerStaatsbuergerschaft : Bool) (sonstigesRechtlichesInteresse : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool pruefungBeseitigungUrteilFuerStaatsbuergerschaft) sonstigesRechtlichesInteresse

/-- § 77 Abs 1: Im Falle begründeten rechtlichen Interesses haben Staatsanwaltschaften und Gerichte auch außer den besonders bezeichneten Fällen Einsicht in die ihnen vorliegenden Ergebnisse zu gewähren, soweit dem nicht überwiegende öffentliche oder private Interessen entgegenstehen.
    Bei begründetem Interesse und ohne überwiegende entgegenstehende Interessen `besteht` die Pflicht; stehen überwiegende Interessen entgegen, besteht sie nicht (`ausgeschlossen`). Fehlt das begründete Interesse, sagt der Satz nichts (`nichtGeregelt`): Er gilt ‚auch außer den besonders
    bezeichneten Fällen‘ und lässt die Einsicht nach den §§ 51 und 68 unberührt (kein Umkehrschluss). Ist das Interesse offen, ist das Ergebnis offen.
    * @key p77/abs1 -/
def einsichtBeiRechtlichemInteresse (begruendetesInteresse ueberwiegendeEntgegenstehendeInteressen : Wertung) : Ausgang :=
  match begruendetesInteresse, ueberwiegendeEntgegenstehendeInteressen with
  | .nein, _ => .nichtGeregelt
  | .ja, .nein => .besteht
  | .ja, .ja => .ausgeschlossen
  | .ja, .offen => .offen
  | .offen, _ => .offen

/-- § 77 Abs 2 Satz 1 und 2: Zum Zweck einer nicht personenbezogenen Auswertung für Forschung, Statistik oder vergleichbare Untersuchungen im öffentlichen Interesse können Staatsanwaltschaften, die Leitungen der Gerichte und das Bundesministerium für Justiz auf Ersuchen der
    Leitung anerkannter wissenschaftlicher Einrichtungen die Übermittlung personenbezogener Daten bewilligen, soweit die Daten pseudonymisiert wurden (Satz 1). Ist die Pseudonymisierung nicht oder nur mit unverhältnismäßigem Aufwand möglich, darf die Übermittlung nur
    erfolgen, wenn das öffentliche Interesse an der Forschungsarbeit das Geheimhaltungsinteresse erheblich überwiegt (Satz 2: notwendige Bedingung). Pseudonymisiert: Befugnis (`besteht`); nicht pseudonymisierbar: Überwiegen erforderlich.
    * @key p77/abs2/satz1
    * @key p77/abs2/satz2 -/
def uebermittlungFuerForschung (ersuchenAnerkannterWissenschaftlicherEinrichtung pseudonymisiert pseudonymisierungMoeglichOhneUnverhaeltnismaessigenAufwand : Bool) (oeffentlichesInteresseUeberwiegtErheblich : Wertung) : Ausgang :=
  if !ersuchenAnerkannterWissenschaftlicherEinrichtung then .nichtGeregelt
  else if pseudonymisiert then .besteht
  else if pseudonymisierungMoeglichOhneUnverhaeltnismaessigenAufwand then .nichtGeregelt
  else vonWertungNotwendig oeffentlichesInteresseUeberwiegtErheblich

/-- § 77 Abs 2 Satz 3: Die §§ 43 und 44 DSG sind nicht anwendbar. Bei der Übermittlung personenbezogener Daten zu Forschungs-, Statistik- und vergleichbaren Zwecken nach Abs 2 sind sie `ausgeschlossen`; für andere Übermittlungen sagt der Satz nichts.
    * @key p77/abs2/satz3 -/
def paragraph43Und44DsgAnwendbar (uebermittlungNachParagraph77Abs2 : Bool) : Ausgang := if uebermittlungNachParagraph77Abs2 then .ausgeschlossen else .nichtGeregelt

/-- § 77 Abs 3: § 54 ist sinngemäß anzuwenden: Das Verwertungs- und Veröffentlichungsverbot der Akteneinsicht gilt auch für die nach § 77 erlangten Informationen. Für Einsicht nach § 77 ruft die Funktion `Akteneinsicht.veroeffentlichungUntersagt` auf; sonst sagt der Absatz nichts.
    * @key p77/abs3 -/
def veroeffentlichungUntersagtNachEinsicht (einsichtNachParagraph77 enthaeltPersonenbezogeneDatenAnderer bereitsOeffentlich breiteOeffentlichkeit : Bool) (geheimhaltungsinteressenUeberwiegen : Wertung) : Ausgang :=
  if einsichtNachParagraph77 then AustrianLawLean.StPO.Akteneinsicht.veroeffentlichungUntersagt enthaeltPersonenbezogeneDatenAnderer bereitsOeffentlich breiteOeffentlichkeit geheimhaltungsinteressenUeberwiegen else .nichtGeregelt

theorem einsicht_beispiele :
    begruendetesRechtlichesInteresse true .nein = .ja ∧ begruendetesRechtlichesInteresse false .nein = .nein ∧ begruendetesRechtlichesInteresse false .ja = .ja ∧
    einsichtBeiRechtlichemInteresse .ja .nein = .besteht ∧ einsichtBeiRechtlichemInteresse .ja .ja = .ausgeschlossen ∧ einsichtBeiRechtlichemInteresse .nein .nein = .nichtGeregelt ∧ einsichtBeiRechtlichemInteresse .nein .ja = .nichtGeregelt ∧
    einsichtBeiRechtlichemInteresse .ja .offen = .offen ∧ einsichtBeiRechtlichemInteresse .offen .nein = .offen ∧ einsichtBeiRechtlichemInteresse .offen .ja = .offen ∧
    uebermittlungFuerForschung true true true .nein = .besteht ∧ uebermittlungFuerForschung true false true .nein = .nichtGeregelt ∧
    uebermittlungFuerForschung true false false .ja = .nichtGeregelt ∧ uebermittlungFuerForschung true false false .nein = .ausgeschlossen ∧
    uebermittlungFuerForschung true false false .offen = .offen ∧ uebermittlungFuerForschung false true true .ja = .nichtGeregelt ∧
    paragraph43Und44DsgAnwendbar true = .ausgeschlossen ∧ paragraph43Und44DsgAnwendbar false = .nichtGeregelt ∧
    veroeffentlichungUntersagtNachEinsicht true true false true .ja = .ausgeschlossen ∧ veroeffentlichungUntersagtNachEinsicht false true false true .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.DatenAmtshilfe
