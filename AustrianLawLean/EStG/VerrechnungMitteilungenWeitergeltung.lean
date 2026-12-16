import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verrechnung, Mitteilungen und Weitergeltung des EStG 1972 (§§ 109 bis 112 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 109 (`NOR40174063`), § 109a (`NOR40263382`), § 109b (`NOR40263383`), § 110 (`NOR12050034`), § 111 (`NOR12050036`), § 112 (`NOR12052841`).

Dieses Modul fasst die Verrechnungs-, Mitteilungs- und Verweisungsvorschriften zusammen: die Aufteilung der Kinderabsetzbeträge und Erstattungsbeträge auf veranlagte Einkommensteuer und Lohnsteuer (§ 109), die Mitteilungspflichten nach § 109a (nur durch Verordnung) und § 109b (Auslandszahlungen, mit der Grenze von 100 000 Euro) sowie die Übergangsvorschriften der §§ 110 bis 112 mit der Weitergeltung von Bestimmungen des EStG 1972 für Vorgänge vor dem 1. Jänner 1989. Nicht modelliert sind Verweisungsnormen und Verordnungsermächtigungen ohne eigene Rechenregel; jede ist begründet.

Zitate:
* **§ 109 EStG 1988:**
  * § 109: „Kinderabsetzbeträge gemäß § 33 Abs. 3 und Erstattungsbeträge gemäß § 108 und § 108a sind insgesamt mit 25% zu Lasten des Aufkommens an veranlagter Einkommensteuer und mit 75% zu Lasten des Aufkommens an Lohnsteuer zu verrechnen.“
* **§ 109a EStG 1988:**
  * § 109a Abs 1 Satz 1: „Der Bundesminister für Finanzen kann im Interesse der Gleichmäßigkeit der Besteuerung durch Verordnung anordnen, dass Unternehmer und Körperschaften des öffentlichen und privaten Rechts von Gruppen von Personen und von Personenvereinigungen (Personengemeinschaften) ohne eigene Rechtspersönlichkeit, die für sie Leistungen erbringen, Folgendes mitzuteilen haben:“
  * § 109a Abs 1 Z 1: „Name (Firma), Wohnanschrift bzw. Sitz der Geschäftsleitung, bei natürlichen Personen weiters die Sozialversicherungsnummer (bei Nichtvorhandensein jedenfalls das Geburtsdatum), bei Personenvereinigungen (Personengemeinschaften) ohne eigene Rechtspersönlichkeit die Steuernummer.“
  * § 109a Abs 1 Z 2: „Art der erbrachten Leistung,“
  * § 109a Abs 1 Z 3: „Kalenderjahr, in dem das Entgelt geleistet wurde,“
  * § 109a Abs 1 Z 4: „Entgelt und die darauf entfallende ausgewiesene Umsatzsteuer.“
  * § 109a Abs 2: „Die Verordnung hat weiters zu bestimmen: Die Abgabenbehörde, an die die Mitteilung zu erfolgen hat, sowie den Zeitpunkt, bis zu dem die Mitteilung zu erfolgen hat.“
  * § 109a Abs 3 Satz 1: „Die Verordnung kann eine Mitteilung im Wege der automationsunterstützten Datenübertragung insoweit vorsehen, als dies für den zur Übermittlung Verpflichteten zumutbar ist.“
  * § 109a Abs 3 Satz 2: „In der Verordnung kann vorgesehen werden, dass sich der zur Übermittlung Verpflichtete einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 109a Abs 4: „Die in der Verordnung genannten Personen und Personenvereinigungen (Personengemeinschaften) sind verpflichtet, den Unternehmern sowie den Körperschaften des öffentlichen und privaten Rechts alle Auskünfte zu erteilen, die diese zur Erfüllung der Mitteilungspflicht benötigen.“
  * § 109a Abs 5: „Die zur Mitteilung Verpflichteten haben den in der Verordnung genannten Personen und Personenvereinigungen (Personengemeinschaften) den Inhalt der Mitteilungen bekannt zu geben.“
* **§ 109b EStG 1988:**
  * § 109b Abs 1: „Unternehmer und Körperschaften des öffentlichen und privaten Rechts, die für Leistungen im Sinne des Abs. 2 Zahlungen ins Ausland tätigen, haben die im Abs. 3 beschriebenen Informationen mitzuteilen.“
  * § 109b Abs 2 Satz 1: „Die Mitteilungspflicht betrifft folgende Leistungen:“
  * § 109b Abs 2 Z 1: „Leistungen für Tätigkeiten im Sinne des § 22, wenn die Tätigkeit im Inland ausgeübt wird;“
  * § 109b Abs 2 Z 2: „Vermittlungsleistungen, die von unbeschränkt Steuerpflichtigen erbracht werden oder die sich auf das Inland beziehen;“
  * § 109b Abs 2 Z 3: „kaufmännische oder technische Beratung im Inland.“
  * § 109b Abs 3 Satz 1: „Die Mitteilung hat zu enthalten:“
  * § 109b Abs 3 Z 1: „Name (Firma), Wohn- oder Firmenanschrift des Leistungserbringers samt internationaler Länderkennung des betreffenden Staates;“
  * § 109b Abs 3 Z 2: „bei einer Personenvereinigung (Personengemeinschaft) ohne eigene Rechtspersönlichkeit oder einer Körperschaft als Leistungserbringer auch die im Inland maßgeblich auftretende natürliche Person;“
  * § 109b Abs 3 Z 3 Satz 1: „hinsichtlich des Leistungserbringers sowie gegebenenfalls der im Inland maßgeblich auftretenden natürlichen Person:“
  * § 109b Abs 3 Z 3 Strich 1: „die österreichische Steuernummer; ist diese nicht vorhanden,“
  * § 109b Abs 3 Z 3 Strich 2: „die Sozialversicherungsnummer; ist diese nicht vorhanden,“
  * § 109b Abs 3 Z 3 Strich 3: „die Umsatzsteuer-Identifikationsnummer; ist diese nicht vorhanden,“
  * § 109b Abs 3 Z 3 Strich 4: „das Geburtsdatum;“
  * § 109b Abs 3 Z 4: „die internationale Länderkennung des Landes oder der Länder, in die Zahlungen erfolgt sind;“
  * § 109b Abs 3 Z 5: „die Höhe der Zahlungen zugunsten des Leistungserbringers und das Kalenderjahr, in dem die Zahlungen geleistet wurden.“
  * § 109b Abs 4 Satz 1: „Eine Mitteilung hat zu unterbleiben, wenn“
  * § 109b Abs 4 Strich 1: „sämtliche in einem Kalenderjahr zugunsten desselben Leistungserbringers geleisteten Zahlungen ins Ausland den Betrag von 100 000 Euro nicht übersteigen,“
  * § 109b Abs 4 Strich 2: „ein Steuerabzug gemäß § 99 zu erfolgen hat oder“
  * § 109b Abs 4 Strich 3: „bei Zahlungen an eine ausländische Körperschaft diese im Ausland einem Steuersatz unterliegt, der nicht um mehr als 10 Prozentpunkte niedriger ist als die österreichische Körperschaftsteuer gemäß § 22 Abs. 1 KStG 1988.“
  * § 109b Abs 5 Satz 1: „Die Mitteilung hat im Wege der automationsunterstützten Datenübertragung zu erfolgen, wenn dies für den zur Übermittlung Verpflichteten zumutbar ist.“
  * § 109b Abs 5 Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Übermittlung mit Verordnung festzulegen.“
  * § 109b Abs 5 Satz 3: „In der Verordnung kann vorgesehen werden, dass sich die auszahlende Stelle einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 109b Abs 6 Satz 1: „Die Mitteilung hat elektronisch bis Ende Februar des auf die Zahlung folgenden Kalenderjahres zu erfolgen.“
  * § 109b Abs 6 Satz 2: „Ist der auszahlenden Stelle die elektronische Übermittlung mangels technischer Voraussetzungen unzumutbar, hat die Übermittlung auf dem amtlichen Vordruck bis Ende Jänner des auf die Zahlung folgenden Kalenderjahres zu erfolgen.“
  * § 109b Abs 7: „Die Mitteilung ist an das Finanzamt zu übermitteln, das für die Erhebung der Umsatzsteuer des zur Mitteilung Verpflichteten zuständig ist oder es im Falle der Umsatzsteuerpflicht wäre.“
  * § 109b Abs 8: „Der Leistungserbringer ist verpflichtet, dem zur Übermittlung Verpflichteten alle Auskünfte zu erteilen, die dieser zur Erfüllung der Mitteilungspflicht benötigt.“
* **§ 110 EStG 1988:**
  * § 110: „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 111 EStG 1988:**
  * § 111: „Beziehen sich bundesgesetzliche Vorschriften über öffentliche Abgaben oder Beiträge auf Bestimmungen des Einkommensteuergesetzes 1972, BGBl. Nr. 440 (EStG 1972), so treten an die Stelle dieser Bestimmungen die entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **§ 112 EStG 1988:**
  * § 112 Satz 1: „Folgende Bestimmungen des EStG 1972 sind auch für Zeiträume nach dem 31. Dezember 1988 anzuwenden:“
  * § 112 Z 1: „§ 3 Z 31.“
  * § 112 Z 1a: „§ 4 Abs. 4 Z 2 für Pensionskassen, die am 1. Jänner 1989 bestanden haben, bis zum Erlöschen der Konzession im Sinne des § 49 des Pensionskassengesetzes.“
  * § 112 Z 2 Satz 1: „§ 9 Abs. 4 bis 9 für Rücklagen (steuerfreie Beträge), soweit sie vor dem 1. Jänner 1989 durch Wertpapieranschaffung verwendet worden sind.“
  * § 112 Z 2 Satz 2: „Im Veranlagungsjahr 1993 können die durch Wertpapieranschaffung verwendeten Rücklagenbeträge (steuerfreien Beträge) freiwillig versteuert werden.“
  * § 112 Z 2 Satz 3: „Bei einer freiwilligen Versteuerung sämtlicher Rücklagenbeträge (sämtlicher steuerfreier Beträge) im Veranlagungsjahr 1993 entfällt der Zuschlag im Sinne des § 9 Abs. 6 EStG 1972 und ist § 37 anzuwenden.“
  * § 112 Z 3: „§ 11 für Rücklagen, die für Wirtschaftsjahre gebildet wurden, die vor dem 1. Jänner 1989 abgelaufen sind.“
  * § 112 Z 3a Satz 1: „§ 18 Abs. 1 Z 3 lit. e für Energiesparmaßnahmen, die vor dem 1. Jänner 1989 durchgeführt worden sind.“
  * § 112 Z 3a Satz 2: „Derartige Beträge können als Sonderausgaben im Sinne des § 18 Abs. 1 Z 3 nach Maßgabe des § 18 Abs. 3 Z 2 geltend gemacht werden.“
  * § 112 Z 4: „§ 23a für Verluste im Sinne dieser Bestimmung, die nicht bis zum Veranlagungsjahr 1988 verrechnet werden konnten.“
  * § 112 Z 5: „§ 23b für Gewinnanteile aus Beteiligungen, die vor dem 1. Jänner 1989 erworben worden sind.“
  * § 112 Z 6 Satz 1: „§ 27 Abs. 2 Z 3 für stille Beteiligungen, die vor dem 1. Jänner 1989 erworben worden sind.“
  * § 112 Z 6 Satz 2: „Gewinnanteile aus derartigen Beteiligungen sind auch insoweit steuerpflichtig, als sie zur Auffüllung einer durch Verluste herabgeminderten Einlage zu verwenden sind.“
  * § 112 Z 7 Satz 1: „§ 27 Abs. 5 für Wertpapiere, die vor dem 1. Jänner 1989 erworben worden sind, hinsichtlich der Veranlagung für die Jahre 1989 bis 1992.“
  * § 112 Z 7 Satz 2: „Im Rahmen der Kapitalertragsteuer gilt jedoch § 123.“
  * § 112 Z 8 Satz 1: „§ 27 Abs. 6 Z 3 für Gewinnanteile aus Beteiligungen, die vor dem 1. Jänner 1989 erworben worden sind.“
  * § 112 Z 8 Satz 2: „Im Rahmen der Kapitalertragsteuer gilt jedoch § 123.“
  * § 112 Z 9: „§ 107.“
  * § 112 Z 10: „§ 110.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 109 (0 Treffer), § 109a (0 Treffer), § 109b (0 Treffer), § 110 (0 Treffer), § 111 (0 Treffer), § 112 (0 Treffer). 0 Treffer heißt nur, dass das RIS (Justiz) unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Entscheidung abgefragt). Offene Wortlautfragen, vom Modell nicht entschieden:**

* § 109 nennt „insgesamt“ 25 % und 75 %, sagt aber nichts zur Rundung; das Modell rechnet den Lohnsteueranteil als Rest (`aufteilung_summe`).
* § 109b Abs 4 Strich 3 verweist auf die „österreichische Körperschaftsteuer gemäß § 22 Abs. 1 KStG 1988“, ohne einen Satz zu nennen; der Satz ist ein Parameter des Modells.
* § 112 Z 2 Satz 3 knüpft die Folgen an die Versteuerung „sämtlicher“ Rücklagenbeträge im Veranlagungsjahr 1993; für eine Teilversteuerung sagt der Text nichts (`folgenFreiwilligerVersteuerung`).
* § 112 Z 7 Satz 2 und Z 8 Satz 2 („Im Rahmen der Kapitalertragsteuer gilt jedoch § 123.“) nennen weder Erwerbszeitpunkt noch Jahresfenster; das Modell bindet sie an die Wertpapiere bzw. Beteiligungen des Satzes 1 und wendet das Fenster 1989 bis 1992 der Z 7 beim Kapitalertragsteuerabzug nicht an (`wertpapiereWeitergeltung`).

## Befunde

* Die Aufteilung nach § 109 ergibt immer genau den verrechneten Betrag (`aufteilung_summe`).
* § 109a ordnet selbst keine Mitteilung an, sondern nur über eine Verordnung; ohne Verordnung ist die Antwort `none`, nicht „keine Pflicht“ (`mitteilung109a_beispiele`).
* § 109b: Genau 100 000 Euro Jahreszahlungen lösen keine Mitteilung aus, ein Cent mehr schon; ein Auslandssteuersatz, der um genau 10 Prozentpunkte unter der österreichischen Körperschaftsteuer liegt, lässt die Mitteilung entfallen, 0,01 Prozentpunkte weniger nicht (`mitteilung_beispiele`). Die Frist endet Ende Februar (Ende Jänner mit Vordruck) des Folgejahres, im Schaltjahr am 29. Februar (`kennung_frist_beispiele`).
* § 112 gilt für Vorgänge vor dem 1. Jänner 1989; der 31. Dezember 1988 genügt, der 1. Jänner 1989 nicht (`weitergeltung_beispiele`). Z 7 und Z 8 lassen im Rahmen der Kapitalertragsteuer § 123 gelten; das Modell liest das (Lesart, der Text sagt es nicht ausdrücklich) als auf die Wertpapiere bzw. Beteiligungen des jeweiligen Satzes 1 bezogen, also auf vor dem Stichtag Erworbenes, für spätere Erwerbe ist die Antwort `none`; das Jahresfenster 1989 bis 1992 der Z 7 wird im Kapitalertragsteuerzweig nicht angewendet, weil der Text es nur der Veranlagung zuordnet (`weitergeltung_wertpapiere_beispiele`). Der Auffüllungsteil bei Z 6 Satz 2 bleibt im steuerpflichtigen Gewinnanteil enthalten (`auffuellung_hoechstens_gewinn`).

**Annahmen:** Die Aufteilung nach § 109 ist in ganzen Cent gerechnet, der Anteil der veranlagten Einkommensteuer abgerundet. Beträge in § 109b sind in Cent, Steuersätze in Basispunkten. „Vor dem 1. Jänner 1989“ ist das Datum des Vorgangs, nicht das Ende des Wirtschaftsjahres, außer in Z 3 (Wirtschaftsjahr, das vor dem Stichtag abgelaufen ist). Die Verordnung nach § 109a ist nicht abgefragt und nicht modelliert. Die Bestimmungen des EStG 1972 selbst stehen nicht im Modell.

## Nicht modelliert

* @nicht-modelliert p109a/abs2: Die Verordnung hat die Abgabenbehörde und den Zeitpunkt der Mitteilung zu bestimmen: Inhaltsvorgabe an den Verordnungsgeber, ohne eigene Rechenregel (die Verordnung BGBl. II Nr. 336/2026 ist nicht modelliert).
* @nicht-modelliert p109a/abs3/satz2: Die Verordnung kann vorsehen, dass der zur Übermittlung Verpflichtete eine bestimmte Übermittlungsstelle benutzt: Ermächtigung ohne eigene Rechenregel.
* @nicht-modelliert p109a/abs4: Die in der Verordnung genannten Personen haben Auskünfte zu erteilen, die der Mitteilungspflichtige benötigt: Auskunftspflicht ohne Frist, Umfang oder Betrag, die zu rechnen wären.
* @nicht-modelliert p109a/abs5: Die zur Mitteilung Verpflichteten haben den genannten Personen den Inhalt der Mitteilungen bekannt zu geben: Informationspflicht ohne Frist oder Umfang, die zu rechnen wären.
* @nicht-modelliert p109b/abs3/satz1: Einleitung der Aufzählung des Mitteilungsinhalts: reine Überleitung ohne eigene Regel (der Inhalt steht in Z 1 bis 5).
* @nicht-modelliert p109b/abs3/z1: Name (Firma), Wohn- oder Firmenanschrift des Leistungserbringers samt Länderkennung: Inhaltsangabe der Mitteilung ohne Rechenregel.
* @nicht-modelliert p109b/abs3/z2: Bei einer Personenvereinigung oder Körperschaft auch die im Inland maßgeblich auftretende natürliche Person: Inhaltsangabe der Mitteilung ohne Rechenregel.
* @nicht-modelliert p109b/abs3/z4: Die Länderkennung des Landes, in das gezahlt wurde: Inhaltsangabe der Mitteilung ohne Rechenregel.
* @nicht-modelliert p109b/abs3/z5: Höhe der Zahlungen und Kalenderjahr: Inhaltsangabe der Mitteilung ohne Rechenregel (die Höhe geht in `unterbleibtNachAbs4` als Grenze ein).
* @nicht-modelliert p109b/abs5/satz2: Verordnungsermächtigung für Inhalt und Verfahren der elektronischen Übermittlung: Ermächtigung ohne eigene Rechenregel.
* @nicht-modelliert p109b/abs5/satz3: Die Verordnung kann eine bestimmte Übermittlungsstelle vorsehen: Ermächtigung ohne eigene Rechenregel.
* @nicht-modelliert p109b/abs7: Die Mitteilung ist an das für die Umsatzsteuer des Mitteilungspflichtigen zuständige Finanzamt zu übermitteln: Zuständigkeitsvorschrift ohne Rechenregel.
* @nicht-modelliert p109b/abs8: Der Leistungserbringer hat dem Übermittlungspflichtigen Auskünfte zu erteilen: Auskunftspflicht ohne Frist, Umfang oder Betrag, die zu rechnen wären.
* @nicht-modelliert p110/t1: Dynamische Verweisung: Verweise in diesem Bundesgesetz auf andere Bundesgesetze meinen deren jeweils geltende Fassung. Verweisungsnorm ohne Rechenregel, sie wirkt auf alle Verweise des Gesetzes und kann nicht an einer Stelle modelliert werden.
* @nicht-modelliert p111/t1: Verweise in anderen bundesgesetzlichen Vorschriften über öffentliche Abgaben oder Beiträge auf das EStG 1972 gelten als Verweise auf die entsprechenden Bestimmungen dieses Gesetzes: Verweisungsnorm ohne Rechenregel (welche Bestimmung „entsprechend“ ist, sagt der Text nicht).
* @nicht-modelliert p112/z1: Weitergeltung von § 3 Z 31 EStG 1972 ohne Voraussetzung: unbedingte Weitergeltung einer Bestimmung des aufgehobenen Gesetzes, deren Inhalt hier nicht steht.
* @nicht-modelliert p112/z9: Weitergeltung von § 107 ohne Voraussetzung: unbedingte Weitergeltung, kein Tatbestand, der zu rechnen wäre.
* @nicht-modelliert p112/z10: Weitergeltung von § 110 ohne Voraussetzung: unbedingte Weitergeltung, kein Tatbestand, der zu rechnen wäre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 109 bis 112 EStG 1988 (Verrechnung, Mitteilungen, Weitergeltung des EStG 1972) | `aufteilung_summe`, `mitteilung_beispiele`, `kennung_frist_beispiele`, `weitergeltung_beispiele`

namespace AustrianLawLean.EStG.VerrechnungMitteilungenWeitergeltung

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 109: Verrechnung von Kinderabsetzbeträgen und Erstattungsbeträgen -/

/-- § 109: Kinderabsetzbeträge (§ 33 Abs 3) und Erstattungsbeträge (§ 108, § 108a) sind insgesamt mit 25 % zu
    Lasten des Aufkommens an veranlagter Einkommensteuer und mit 75 % zu Lasten des Aufkommens an Lohnsteuer zu
    verrechnen. Erster Teil: der Anteil der veranlagten Einkommensteuer (25 %, auf ganze Cent abgerundet), zweiter
    Teil: der Anteil der Lohnsteuer (der Rest, damit beide zusammen den Betrag ergeben).
    @key p109 -/
def aufteilung (betragCent : Nat) : Nat × Nat :=
  (betragCent * 25 / 100, betragCent - betragCent * 25 / 100)

/-- Die Aufteilung ergibt zusammen genau den verrechneten Betrag. -/
theorem aufteilung_summe (b : Nat) : (aufteilung b).1 + (aufteilung b).2 = b := by
  unfold aufteilung
  omega

/-- Die Lohnsteuer trägt (bis auf die Rundung) das Dreifache der veranlagten Einkommensteuer. -/
theorem aufteilung_beispiele :
    aufteilung 10000 = (2500, 7500) ∧ aufteilung 0 = (0, 0) ∧ aufteilung 3 = (0, 3) ∧ aufteilung 4 = (1, 3) ∧
    aufteilung 10001 = (2500, 7501) := by
  decide

/-! ## § 109a: Mitteilungen über Leistungen von Personengruppen -/

/-- Wer die Leistung erbringt, über die mitzuteilen ist (§ 109a Abs 1 Z 1). -/
inductive Erbringer where
  /-- Natürliche Person. -/
  | natuerlichePerson
  /-- Personenvereinigung (Personengemeinschaft) ohne eigene Rechtspersönlichkeit. -/
  | personenvereinigung
  deriving DecidableEq, Repr

/-- Welches Kennzeichen die Mitteilung nennt. -/
inductive Kennzeichen where
  | sozialversicherungsnummer
  | geburtsdatum
  | steuernummer
  deriving DecidableEq, Repr

/-- § 109a Abs 1 Z 1: Bei natürlichen Personen ist die Sozialversicherungsnummer mitzuteilen, bei
    Nichtvorhandensein jedenfalls das Geburtsdatum; bei Personenvereinigungen ohne eigene Rechtspersönlichkeit
    die Steuernummer.
    @key p109a/abs1/z1 -/
def kennzeichen109a (e : Erbringer) (sozialversicherungsnummerVorhanden : Bool) : Kennzeichen :=
  match e with
  | .natuerlichePerson => if sozialversicherungsnummerVorhanden then .sozialversicherungsnummer else .geburtsdatum
  | .personenvereinigung => .steuernummer

/-- Die Mitteilung nach § 109a Abs 1 Z 1 bis 4 muss Name, Anschrift (Z 1), Art der Leistung (Z 2),
    Kalenderjahr (Z 3) sowie Entgelt und ausgewiesene Umsatzsteuer (Z 4) enthalten.
    @key p109a/abs1/z2, p109a/abs1/z3, p109a/abs1/z4 -/
structure Mitteilungsinhalt where
  nameUndAnschrift : Bool
  artDerLeistung : Bool
  kalenderjahr : Bool
  entgeltUndUmsatzsteuer : Bool

/-- Die Inhalte sind vollständig, wenn alle genannten Angaben enthalten sind (das Kennzeichen nach Z 1
    ergibt sich aus `kennzeichen109a`). -/
def inhaltVollstaendig (m : Mitteilungsinhalt) : Bool :=
  m.nameUndAnschrift && m.artDerLeistung && m.kalenderjahr && m.entgeltUndUmsatzsteuer

/-- § 109a Abs 1 Satz 1: Eine Mitteilungspflicht entsteht nur, wenn der Bundesminister für Finanzen sie
    „durch Verordnung“ angeordnet hat; das Gesetz selbst ordnet keine Mitteilung an. Ohne Verordnung ist die
    Antwort `none` (das Gesetz schweigt), nicht „keine Pflicht“.
    @key p109a/abs1/satz1 -/
def mitteilungspflicht109a (verordnungAngeordnet : Bool) : Option Bool :=
  if verordnungAngeordnet then some true else none

/-- § 109a Abs 3 Satz 1: Die Verordnung kann eine Mitteilung im Wege der automationsunterstützten
    Datenübertragung insoweit vorsehen, als dies für den zur Übermittlung Verpflichteten zumutbar ist.
    @key p109a/abs3/satz1 -/
def datenuebertragungVorsehbar (zumutbar : Bool) : Bool := zumutbar

theorem mitteilung109a_beispiele :
    kennzeichen109a .natuerlichePerson true = .sozialversicherungsnummer ∧
    kennzeichen109a .natuerlichePerson false = .geburtsdatum ∧
    kennzeichen109a .personenvereinigung true = .steuernummer ∧
    kennzeichen109a .personenvereinigung false = .steuernummer ∧
    inhaltVollstaendig ⟨true, true, true, true⟩ = true ∧ inhaltVollstaendig ⟨false, true, true, true⟩ = false ∧
    inhaltVollstaendig ⟨true, false, true, true⟩ = false ∧ inhaltVollstaendig ⟨true, true, false, true⟩ = false ∧
    inhaltVollstaendig ⟨true, true, true, false⟩ = false ∧
    mitteilungspflicht109a true = some true ∧ mitteilungspflicht109a false = none ∧
    datenuebertragungVorsehbar true = true ∧ datenuebertragungVorsehbar false = false := by
  decide

/-! ## § 109b: Mitteilung bei Auslandszahlungen -/

/-- Eine Zahlung ins Ausland samt den Merkmalen, nach denen § 109b die Mitteilung verlangt oder entfallen lässt.
    Alle Tatsachen sind Pflichtfelder. -/
structure Auslandszahlung where
  /-- Zahler ist Unternehmer oder Körperschaft des öffentlichen oder privaten Rechts (Abs 1). -/
  zahlerUnternehmerOderKoerperschaft : Bool
  /-- Leistung für Tätigkeiten im Sinn des § 22, im Inland ausgeübt (Abs 2 Z 1). -/
  taetigkeitNach22Inland : Bool
  /-- Vermittlungsleistung, von unbeschränkt Steuerpflichtigen erbracht oder mit Inlandsbezug (Abs 2 Z 2). -/
  vermittlung : Bool
  /-- Kaufmännische oder technische Beratung im Inland (Abs 2 Z 3). -/
  beratungInland : Bool
  /-- Alle Zahlungen eines Kalenderjahres an denselben Leistungserbringer in Cent (Abs 4 Strich 1). -/
  zahlungenImJahrCent : Nat
  /-- Ein Steuerabzug gemäß § 99 hat zu erfolgen (Abs 4 Strich 2). -/
  steuerabzugNach99 : Bool
  /-- Zahlung an eine ausländische Körperschaft (Abs 4 Strich 3). -/
  auslaendischeKoerperschaft : Bool
  /-- Steuersatz der Körperschaft im Ausland in Basispunkten. -/
  auslandssteuersatzBp : Nat
  /-- Österreichische Körperschaftsteuer nach § 22 Abs 1 KStG 1988 in Basispunkten (Parameter). -/
  koerperschaftsteuerBp : Nat

/-- Ergebnis der Prüfung nach § 109b. -/
inductive Mitteilung where
  /-- Die Leistung gehört nicht zu den in Abs 2 genannten; § 109b verlangt keine Mitteilung. -/
  | nichtErfasst
  /-- Mitteilung ist zu erstatten. -/
  | pflicht
  /-- Mitteilung hat nach Abs 4 zu unterbleiben. -/
  | unterbleibt
  deriving DecidableEq, Repr

/-- § 109b Abs 2: Die Mitteilungspflicht betrifft Leistungen für Tätigkeiten nach § 22 im Inland (Z 1),
    Vermittlungsleistungen (Z 2) und kaufmännische oder technische Beratung im Inland (Z 3).
    @key p109b/abs2/satz1, p109b/abs2/z1, p109b/abs2/z2, p109b/abs2/z3 -/
def leistungErfasst (z : Auslandszahlung) : Bool := z.taetigkeitNach22Inland || z.vermittlung || z.beratungInland

/-- § 109b Abs 4: Eine Mitteilung hat zu unterbleiben, wenn die Zahlungen eines Kalenderjahres an denselben
    Leistungserbringer 100 000 Euro nicht übersteigen (genau 100 000 Euro unterbleiben), ein Steuerabzug nach
    § 99 zu erfolgen hat oder bei Zahlungen an eine ausländische Körperschaft diese im Ausland einem
    Steuersatz unterliegt, der nicht um mehr als 10 Prozentpunkte niedriger ist als die österreichische
    Körperschaftsteuer (10 Prozentpunkte Unterschied unterbleiben).
    @key p109b/abs4/satz1, p109b/abs4/strich1, p109b/abs4/strich2, p109b/abs4/strich3 -/
def unterbleibtNachAbs4 (z : Auslandszahlung) : Bool :=
  z.zahlungenImJahrCent ≤ 10000000 || z.steuerabzugNach99 ||
    (z.auslaendischeKoerperschaft && z.koerperschaftsteuerBp ≤ z.auslandssteuersatzBp + 1000)

/-- § 109b Abs 1 bis 4: Unternehmer und Körperschaften, die für Leistungen im Sinn des Abs 2 Zahlungen ins
    Ausland tätigen, haben mitzuteilen, es sei denn, Abs 4 lässt die Mitteilung entfallen. Ist der Zahler
    weder Unternehmer noch Körperschaft oder die Leistung nicht erfasst, verlangt § 109b nichts.
    @key p109b/abs1 -/
def mitteilung (z : Auslandszahlung) : Mitteilung :=
  if !z.zahlerUnternehmerOderKoerperschaft || !leistungErfasst z then .nichtErfasst
  else if unterbleibtNachAbs4 z then .unterbleibt
  else .pflicht

/-- Das Kennzeichen des Leistungserbringers nach Abs 3 Z 3: österreichische Steuernummer, wenn nicht
    vorhanden die Sozialversicherungsnummer, dann die Umsatzsteuer-Identifikationsnummer, zuletzt das
    Geburtsdatum.
    @key p109b/abs3/z3/satz1, p109b/abs3/z3/strich1, p109b/abs3/z3/strich2, p109b/abs3/z3/strich3, p109b/abs3/z3/strich4 -/
inductive Kennung109b where
  | steuernummer
  | sozialversicherungsnummer
  | umsatzsteuerId
  | geburtsdatum
  deriving DecidableEq, Repr

/-- Die Reihenfolge der Kennzeichen (Abs 3 Z 3 Strich 1 bis 4). -/
def kennung109b (steuernummer sozialversicherungsnummer umsatzsteuerId : Bool) : Kennung109b :=
  if steuernummer then .steuernummer
  else if sozialversicherungsnummer then .sozialversicherungsnummer
  else if umsatzsteuerId then .umsatzsteuerId
  else .geburtsdatum

/-- Ende des Monats `m` des Jahres `j`. -/
def endeMonat (j m : Nat) : Datum := ⟨j, m, Datum.tageImMonat j m⟩

/-- § 109b Abs 6: Die Mitteilung hat elektronisch bis Ende Februar des auf die Zahlung folgenden
    Kalenderjahres zu erfolgen (Satz 1); ist die elektronische Übermittlung mangels technischer
    Voraussetzungen unzumutbar, auf dem amtlichen Vordruck bis Ende Jänner des folgenden Kalenderjahres
    (Satz 2). Abs 5 Satz 1: elektronisch, wenn es zumutbar ist.
    @key p109b/abs5/satz1, p109b/abs6/satz1, p109b/abs6/satz2 -/
def mitteilungsfrist (zahlungsjahr : Nat) (elektronischZumutbar : Bool) : Datum :=
  if elektronischZumutbar then endeMonat (zahlungsjahr + 1) 2 else endeMonat (zahlungsjahr + 1) 1

/-- Ob die Mitteilung zum angegebenen Tag noch rechtzeitig ist (der Fristtag selbst zählt). -/
def mitteilungRechtzeitig (zahlungsjahr : Nat) (elektronischZumutbar : Bool) (tag : Datum) : Bool :=
  Datum.le tag (mitteilungsfrist zahlungsjahr elektronischZumutbar)

def beispielZahlung : Auslandszahlung :=
  { zahlerUnternehmerOderKoerperschaft := true, taetigkeitNach22Inland := true, vermittlung := false,
    beratungInland := false, zahlungenImJahrCent := 10000001, steuerabzugNach99 := false,
    auslaendischeKoerperschaft := false, auslandssteuersatzBp := 0, koerperschaftsteuerBp := 2300 }

theorem mitteilung_beispiele :
    mitteilung beispielZahlung = .pflicht ∧
    mitteilung { beispielZahlung with zahlungenImJahrCent := 10000000 } = .unterbleibt ∧
    mitteilung { beispielZahlung with zahlungenImJahrCent := 10000001 } = .pflicht ∧
    mitteilung { beispielZahlung with steuerabzugNach99 := true } = .unterbleibt ∧
    mitteilung { beispielZahlung with auslaendischeKoerperschaft := true, auslandssteuersatzBp := 1300 } = .unterbleibt ∧
    mitteilung { beispielZahlung with auslaendischeKoerperschaft := true, auslandssteuersatzBp := 1299 } = .pflicht ∧
    mitteilung { beispielZahlung with auslaendischeKoerperschaft := false, auslandssteuersatzBp := 1300 } = .pflicht ∧
    mitteilung { beispielZahlung with auslaendischeKoerperschaft := true, auslandssteuersatzBp := 2300 } = .unterbleibt ∧
    mitteilung { beispielZahlung with zahlerUnternehmerOderKoerperschaft := false } = .nichtErfasst ∧
    mitteilung { beispielZahlung with taetigkeitNach22Inland := false } = .nichtErfasst ∧
    mitteilung { beispielZahlung with taetigkeitNach22Inland := false, vermittlung := true } = .pflicht ∧
    mitteilung { beispielZahlung with taetigkeitNach22Inland := false, beratungInland := true } = .pflicht := by
  decide

theorem kennung_frist_beispiele :
    kennung109b true true true = .steuernummer ∧ kennung109b false true true = .sozialversicherungsnummer ∧
    kennung109b false false true = .umsatzsteuerId ∧ kennung109b false false false = .geburtsdatum ∧
    kennung109b true false false = .steuernummer ∧
    mitteilungsfrist 2023 true = ⟨2024, 2, 29⟩ ∧ mitteilungsfrist 2024 true = ⟨2025, 2, 28⟩ ∧
    mitteilungsfrist 2023 false = ⟨2024, 1, 31⟩ ∧
    mitteilungRechtzeitig 2023 true ⟨2024, 2, 29⟩ = true ∧ mitteilungRechtzeitig 2023 true ⟨2024, 3, 1⟩ = false ∧
    mitteilungRechtzeitig 2023 false ⟨2024, 1, 31⟩ = true ∧ mitteilungRechtzeitig 2023 false ⟨2024, 2, 1⟩ = false := by
  decide

/-! ## § 112: Weitergeltung von Bestimmungen des EStG 1972 -/

/-- Stichtag der Weitergeltungen des § 112: der 1. Jänner 1989. Was „vor dem 1. Jänner 1989“ erworben,
    verwendet, gebildet oder durchgeführt wurde, fällt unter die weitergeltenden Bestimmungen des EStG 1972
    (Satz 1: „auch für Zeiträume nach dem 31. Dezember 1988“); ein Vorgang genau am 1. Jänner 1989 nicht.
    @key p112/t1/satz1 -/
def vorStichtag1989 (tag : Datum) : Bool := Datum.lt tag ⟨1989, 1, 1⟩

/-- Z 1a: § 4 Abs 4 Z 2 EStG 1972 gilt weiter für Pensionskassen, die am 1. Jänner 1989 bestanden haben, bis
    zum Erlöschen der Konzession im Sinn des § 49 des Pensionskassengesetzes.
    @key p112/z1a -/
def pensionskasseWeitergeltung (bestandAm1Jaenner1989 konzessionErloschen : Bool) : Bool :=
  bestandAm1Jaenner1989 && !konzessionErloschen

/-- Z 2 Satz 1: § 9 Abs 4 bis 9 EStG 1972 gilt weiter für Rücklagen (steuerfreie Beträge), soweit sie vor dem
    1. Jänner 1989 durch Wertpapieranschaffung verwendet worden sind.
    @key p112/z2/satz1 -/
def ruecklageWertpapierWeitergeltung (verwendung : Datum) : Bool := vorStichtag1989 verwendung

/-- Z 2 Satz 2: Im Veranlagungsjahr 1993 können die durch Wertpapieranschaffung verwendeten Rücklagenbeträge
    freiwillig versteuert werden.
    @key p112/z2/satz2 -/
def freiwilligeVersteuerungMoeglich (veranlagungsjahr : Nat) : Option Bool :=
  if veranlagungsjahr == 1993 then some true else none

/-- Folgen einer freiwilligen Versteuerung (Z 2 Satz 3). -/
structure Folgen where
  /-- Der Zuschlag im Sinn des § 9 Abs 6 EStG 1972 entfällt. -/
  zuschlagEntfaellt : Bool
  /-- § 37 ist anzuwenden. -/
  paragraph37Anzuwenden : Bool
  deriving DecidableEq, Repr

/-- Z 2 Satz 3: Bei freiwilliger Versteuerung sämtlicher Rücklagenbeträge im Veranlagungsjahr 1993 entfällt der
    Zuschlag, und § 37 ist anzuwenden. Wird nur ein Teil versteuert, sagt Satz 3 nichts (`none`).
    @key p112/z2/satz3 -/
def folgenFreiwilligerVersteuerung (saemtlicheRuecklagen : Bool) (veranlagungsjahr : Nat) : Option Folgen :=
  if saemtlicheRuecklagen && veranlagungsjahr == 1993 then some ⟨true, true⟩ else none

/-- Z 3: § 11 EStG 1972 gilt weiter für Rücklagen, die für Wirtschaftsjahre gebildet wurden, die vor dem
    1. Jänner 1989 abgelaufen sind.
    @key p112/z3 -/
def mietzinsruecklageWeitergeltung (wirtschaftsjahrEnde : Datum) : Bool := vorStichtag1989 wirtschaftsjahrEnde

/-- Z 3a: § 18 Abs 1 Z 3 lit e EStG 1972 gilt weiter für Energiesparmaßnahmen, die vor dem 1. Jänner 1989
    durchgeführt worden sind (Satz 1); die Beträge können als Sonderausgaben nach § 18 Abs 3 Z 2 geltend
    gemacht werden (Satz 2).
    @key p112/z3a/satz1, p112/z3a/satz2 -/
def energiesparmassnahmeWeitergeltung (durchfuehrung : Datum) : Bool := vorStichtag1989 durchfuehrung

/-- Z 4: § 23a EStG 1972 gilt weiter für Verluste, die nicht bis zum Veranlagungsjahr 1988 verrechnet werden
    konnten.
    @key p112/z4 -/
def verlustWeitergeltung (nichtBisVeranlagung1988Verrechnet : Bool) : Bool := nichtBisVeranlagung1988Verrechnet

/-- Z 5: § 23b EStG 1972 gilt weiter für Gewinnanteile aus Beteiligungen, die vor dem 1. Jänner 1989 erworben
    worden sind.
    @key p112/z5 -/
def gewinnanteilWeitergeltung (erwerb : Datum) : Bool := vorStichtag1989 erwerb

/-- Z 6 Satz 1: § 27 Abs 2 Z 3 EStG 1972 gilt weiter für stille Beteiligungen, die vor dem 1. Jänner 1989
    erworben worden sind.
    @key p112/z6/satz1 -/
def stilleBeteiligungWeitergeltung (erwerb : Datum) : Bool := vorStichtag1989 erwerb

/-- Z 6 Satz 2: Gewinnanteile aus derartigen Beteiligungen sind auch insoweit steuerpflichtig, als sie zur
    Auffüllung einer durch Verluste herabgeminderten Einlage zu verwenden sind: der steuerpflichtige
    Gewinnanteil ist der ganze Gewinnanteil; zusätzlich wird der darin enthaltene Auffüllungsteil
    (höchstens der Gewinnanteil) ausgewiesen.
    @key p112/z6/satz2 -/
def steuerpflichtigerGewinnanteilCent (gewinnanteilCent auffuellungCent : Nat) : Nat × Nat :=
  (gewinnanteilCent, min auffuellungCent gewinnanteilCent)

/-- Welche Bestimmung gilt (Z 7 und Z 8 Satz 2). -/
inductive Bestimmung where
  | estg1972
  | paragraph123
  deriving DecidableEq, Repr

/-- Z 7: § 27 Abs 5 EStG 1972 gilt weiter für Wertpapiere, die vor dem 1. Jänner 1989 erworben worden sind,
    hinsichtlich der Veranlagung für die Jahre 1989 bis 1992 (Satz 1); im Rahmen der Kapitalertragsteuer gilt
    jedoch § 123 (Satz 2). Lesart für Satz 2: „jedoch“ bezieht sich auf die Wertpapiere des Satzes 1, also auf
    vor dem 1. Jänner 1989 erworbene; das Jahresfenster 1989 bis 1992 bezieht sich im Text auf die
    „Veranlagung“, nicht auf den Kapitalertragsteuerabzug, und wird deshalb im Zweig der Kapitalertragsteuer
    nicht angewendet (ob es dort auch gilt, sagt der Text nicht). Außerhalb dieser Bedingungen sagt Z 7 nichts
    (`none`).
    @key p112/z7/satz1, p112/z7/satz2 -/
def wertpapiereWeitergeltung (erwerb : Datum) (veranlagungsjahr : Nat) (kapitalertragsteuer : Bool) :
    Option Bestimmung :=
  if kapitalertragsteuer then (if vorStichtag1989 erwerb then some .paragraph123 else none)
  else if vorStichtag1989 erwerb && 1989 ≤ veranlagungsjahr && veranlagungsjahr ≤ 1992 then some .estg1972
  else none

/-- Z 8: § 27 Abs 6 Z 3 EStG 1972 gilt weiter für Gewinnanteile aus Beteiligungen, die vor dem 1. Jänner 1989
    erworben worden sind (Satz 1); im Rahmen der Kapitalertragsteuer gilt jedoch § 123 (Satz 2).
    @key p112/z8/satz1, p112/z8/satz2 -/
def beteiligungsertraegeWeitergeltung (erwerb : Datum) (kapitalertragsteuer : Bool) : Option Bestimmung :=
  if kapitalertragsteuer then (if vorStichtag1989 erwerb then some .paragraph123 else none)
  else if vorStichtag1989 erwerb then some .estg1972
  else none

theorem weitergeltung_beispiele :
    vorStichtag1989 ⟨1988, 12, 31⟩ = true ∧ vorStichtag1989 ⟨1989, 1, 1⟩ = false ∧
    pensionskasseWeitergeltung true false = true ∧ pensionskasseWeitergeltung true true = false ∧
    pensionskasseWeitergeltung false false = false ∧
    ruecklageWertpapierWeitergeltung ⟨1988, 12, 31⟩ = true ∧ ruecklageWertpapierWeitergeltung ⟨1989, 1, 1⟩ = false ∧
    freiwilligeVersteuerungMoeglich 1993 = some true ∧ freiwilligeVersteuerungMoeglich 1992 = none ∧
    freiwilligeVersteuerungMoeglich 1994 = none ∧
    folgenFreiwilligerVersteuerung true 1993 = some ⟨true, true⟩ ∧ folgenFreiwilligerVersteuerung false 1993 = none ∧
    folgenFreiwilligerVersteuerung true 1992 = none ∧
    mietzinsruecklageWeitergeltung ⟨1988, 12, 31⟩ = true ∧ mietzinsruecklageWeitergeltung ⟨1989, 1, 1⟩ = false ∧
    energiesparmassnahmeWeitergeltung ⟨1988, 12, 31⟩ = true ∧ energiesparmassnahmeWeitergeltung ⟨1989, 1, 1⟩ = false ∧
    verlustWeitergeltung true = true ∧ verlustWeitergeltung false = false ∧
    gewinnanteilWeitergeltung ⟨1988, 12, 31⟩ = true ∧ gewinnanteilWeitergeltung ⟨1989, 1, 1⟩ = false ∧
    stilleBeteiligungWeitergeltung ⟨1988, 12, 31⟩ = true ∧ stilleBeteiligungWeitergeltung ⟨1989, 1, 1⟩ = false := by
  decide

theorem weitergeltung_wertpapiere_beispiele :
    wertpapiereWeitergeltung ⟨1988, 12, 31⟩ 1989 false = some .estg1972 ∧
    wertpapiereWeitergeltung ⟨1988, 12, 31⟩ 1992 false = some .estg1972 ∧
    wertpapiereWeitergeltung ⟨1988, 12, 31⟩ 1988 false = none ∧
    wertpapiereWeitergeltung ⟨1988, 12, 31⟩ 1993 false = none ∧
    wertpapiereWeitergeltung ⟨1989, 1, 1⟩ 1990 false = none ∧
    wertpapiereWeitergeltung ⟨1988, 12, 31⟩ 1990 true = some .paragraph123 ∧
    wertpapiereWeitergeltung ⟨1989, 1, 1⟩ 1990 true = none ∧
    beteiligungsertraegeWeitergeltung ⟨1988, 12, 31⟩ false = some .estg1972 ∧
    beteiligungsertraegeWeitergeltung ⟨1989, 1, 1⟩ false = none ∧
    beteiligungsertraegeWeitergeltung ⟨1988, 12, 31⟩ true = some .paragraph123 ∧
    beteiligungsertraegeWeitergeltung ⟨1989, 1, 1⟩ true = none ∧
    steuerpflichtigerGewinnanteilCent 1000 0 = (1000, 0) ∧ steuerpflichtigerGewinnanteilCent 1000 400 = (1000, 400) ∧
    steuerpflichtigerGewinnanteilCent 1000 1500 = (1000, 1000) := by
  decide

/-- Der ganze Gewinnanteil bleibt steuerpflichtig, und der Auffüllungsteil übersteigt ihn nicht (Z 6 Satz 2). -/
theorem auffuellung_hoechstens_gewinn (g a : Nat) :
    (steuerpflichtigerGewinnanteilCent g a).1 = g ∧ (steuerpflichtigerGewinnanteilCent g a).2 ≤ g := by
  simp [steuerpflichtigerGewinnanteilCent]
  exact Nat.min_le_right a g

end AustrianLawLean.EStG.VerrechnungMitteilungenWeitergeltung
