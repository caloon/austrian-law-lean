import AustrianLawLean.BPGG.MitwirkungQualitaetBPGG
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Förderung von Projekten, Online-Angebote, übertragener Wirkungsbereich und Verweisungen (§§ 33c bis 36a BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 33c (`NOR40235869`), § 33d (`NOR40168016`), § 33e (`NOR40168017`), § 34 (`NOR40154078`), § 35 (`NOR12107030`), § 36 (`NOR12107031`), § 36a (`NOR40130121`).

Das Modul erfasst die Förderung von Projekten der Pflegevorsorge als Ermessensleistung ohne Rechtsanspruch (§ 33c), die kostenlosen Online-Informationsangebote des Ministeriums (§§ 33d und 33e), den übertragenen Wirkungsbereich mit den weisungsberechtigten Bundesministern (§ 34) und die Verweisungsbestimmungen (§ 35 dynamischer Verweis auf Bundesgesetze, § 36 Verweisungen auf bisherige pflegebezogene Geldleistungen, § 36a Verweisungen auf das Landespflegegeld ab 1. Jänner 2012). Die Befugnisse (‚kann‘) sind als `Befugnis` aus `AustrianLawLean.BPGG.MitwirkungQualitaetBPGG` abgebildet, die Pflichten als `Anordnung` aus `AustrianLawLean.BPGG.Uebergang1993BPGG`.

Stichtag ist der 1. Jänner 2012 (§ 36a), mit dem Tag davor, dem Tag selbst und dem Tag danach. Die Verzinsung der Rückzahlung (§ 33c Abs 3) rechnet in Basispunkten über dem Basiszinssatz, der negativ sein kann; der jeweilige Basiszinssatz kommt vom Aufrufer. Verfahrensfristen nach § 24 BPGG kommen nicht vor.

Zitate:
* **§ 33c BPGG:**
  * § 33c Abs 1 Satz 1: „Der Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz kann Projekte von gemeinnützigen Organisationen der freien Wohlfahrtspflege, von Gebietskörperschaften oder von Sozialhilfeverbänden auf Ansuchen fördern, wenn diese Belange der Pflegevorsorge beinhalten und von überregionaler Bedeutung sind.“
  * § 33c Abs 1 Satz 2: „Solche Projekte sind insbesondere:“
  * § 33c Abs 1 Z 1: „Maßnahmen zur Qualitätssicherung;“
  * § 33c Abs 1 Z 2: „Öffentlichkeitsarbeit zur Bewusstseinsbildung für Probleme pflegebedürftiger Menschen;“
  * § 33c Abs 1 Z 3: „Herausgabe fachspezifischer Informationen;“
  * § 33c Abs 1 Z 4: „innovative Projekte.“
  * § 33c Abs 2 Satz 1: „Auf die Gewährung von Förderungen gemäß Abs. 1 besteht kein Rechtsanspruch.“
  * § 33c Abs 2 Satz 2: „Sie erfolgen in Form von Zuschüssen im Rahmen der jeweils im Bundesfinanzgesetz für diesen Zweck verfügbaren Mittel.“
  * § 33c Abs 3 Satz 1: „Vor der Gewährung eines Zuschusses hat sich der Förderungswerber dem Bund gegenüber zu verpflichten, über die widmungsgemäße Verwendung Bericht zu erstatten, Rechnung zu legen und zum Zweck der Überprüfung der widmungsgemäßen Verwendung des Zuschusses Organen des Bundes die erforderlichen Auskünfte zu erteilen sowie Einsicht in die Bücher und Belege und Besichtigungen an Ort und Stelle zu gestatten.“
  * § 33c Abs 3 Satz 2: „Ferner hat sich der Förderungswerber zu verpflichten, bei widmungswidriger Verwendung von Zuschüssen oder Nichteinhaltung der erwähnten Verpflichtungen die Zuschüsse an den Bund zurückzuzahlen, wobei der zurückzuzahlende Betrag für die Zeit von der Auszahlung bis zur Rückzahlung mit einem Zinsfuß zu verzinsen ist, der 3 vH über dem Basiszinssatz (Art. I § 1 des 1. Euro-Justiz-Begleitgesetzes, BGBl. I Nr. 125/1998) liegt.“
* **§ 33d BPGG:**
  * § 33d Abs 1 Satz 1: „Für einen verbesserten Zugang zu Informationen besteht beim Bundesministerium für Arbeit, Soziales und Konsumentenschutz die online Informationswebsite www.pflegedaheim.at.“
  * § 33d Abs 1 Satz 2: „Die zentrale Aufgabe der Website besteht darin, pflegebedürftigen Personen und deren Angehörigen zielgerichtete Auskünfte und Informationen zu Themen der Pflege und Betreuung zur Verfügung zu stellen.“
  * § 33d Abs 2: „Das Informationsangebot ist für den interessierten Personenkreis kostenlos zugänglich zu machen.“
  * § 33d Abs 3 Satz 1: „Die Aufbereitung und laufende Aktualisierung der angebotenen Inhalte obliegt dem Bundesministerium für Arbeit, Soziales und Konsumentenschutz.“
  * § 33d Abs 3 Satz 2: „Die Zugriffszahlen auf die online Informationswebsite sind im jährlich erscheinenden österreichischen Pflegevorsorgebericht zu veröffentlichen.“
* **§ 33e BPGG:**
  * § 33e Abs 1 Satz 1: „Als Teil des Serviceangebots des Bundesministeriums für Arbeit, Soziales und Konsumentenschutz besteht eine online abzurufende Servicedatenbank.“
  * § 33e Abs 1 Satz 2: „Die zentrale Aufgabe dieser Servicedatenbank besteht darin, Bürgern umfassende Informationen zu Alten- und Pflegeheimen in Österreich, zu den bestehenden Angeboten mobiler sozialer Dienste und zu zahlreichen anderen Einrichtungen der sozialen Landschaft Österreichs zu geben.“
  * § 33e Abs 2: „Die barrierefrei angebotenen Informationen sind sowohl für die eingetragenen Unternehmen, Vereine und Organisationen als auch für den abfragenden Personenkreis kostenlos zugänglich zu machen.“
  * § 33e Abs 3: „Anbieter mobiler sozialer Dienste, teilstationärer sozialer Dienste sowie Betreiber von Alten- und Pflegeheimen, Pflegeplätzen und Angeboten betreuter Wohnformen haben die Möglichkeit, sich kostenfrei in diese Datenbank einzutragen, um ihr Angebot einem möglichst großen Personenkreis bekannt zu machen.“
  * § 33e Abs 4: „Die technische Bereitstellung des Online-Angebots sowie die laufende Unterstützung bei der Eintragung durch die in Abs. 3 genannten Unternehmen erfolgt durch das Bundesministerium für Arbeit, Soziales und Konsumentenschutz.“
* **§ 34 BPGG:**
  * § 34 Abs 1: „Die Sozialversicherungsträger gemäß § 22 Abs. 1 Z 1, 2 und 5 haben die Aufgaben nach diesem Bundesgesetz im übertragenen Wirkungsbereich nach den Weisungen des Bundesministers für Arbeit, Soziales und Konsumentenschutz zu vollziehen.“
  * § 34 Abs 2: „Der Entscheidungsträger gemäß § 22 Abs. 1 Z 3 und 4 hat die Aufgaben nach diesem Bundesgesetz im übertragenen Wirkungsbereich nach den Weisungen des Bundesministers für Finanzen zu vollziehen.“
* **§ 35 BPGG:**
  * § 35: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 36 BPGG:**
  * § 36: „Soweit in anderen Gesetzen auf bisherige pflegebezogene Geldleistungen, die durch dieses Bundesgesetz geändert oder aufgehoben werden, verwiesen wird, gelten diese Verweisungen als Verweisungen auf das Pflegegeld nach diesem Bundesgesetz.“
* **§ 36a BPGG:**
  * § 36a: „Soweit in bundesgesetzlichen Vorschriften auf das Pflegegeld nach den bisherigen landesgesetzlichen Bestimmungen verwiesen wird, gelten diese ab 1. Jänner 2012 als Verweisungen auf das Pflegegeld nach diesem Bundesgesetz in der jeweils entsprechenden grammatikalischen Form.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 33c, 33d, 33e, 34, 35, 36, 36a (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft. Es gibt keine Rechtssätze, die hier einzuordnen wären.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt (keine Rechtsprechung abgerufen).

## Befunde

* **Förderung nur bei beiden Wertungen (`foerderung_beispiele`):** Steht eine der beiden Wertungen (Pflegevorsorge, überregionale Bedeutung) auf nein, räumt die Norm die Befugnis nicht ein; ist eine offen und keine nein, ist das Ergebnis `offen`; ein Rechtsanspruch besteht in keinem Fall (`kein_rechtsanspruch_mittel`).
* **Zinsfuß (`zuschuss_beispiele`):** Basiszinssatz plus 300 Basispunkte, auch bei negativem Basiszinssatz (minus 50 Basispunkte ergeben 250).
* **Dynamischer Verweis (`fassung_beispiele`):** Die zuletzt in Kraft getretene Fassung gilt vom Tag ihres Inkrafttretens; davor die vorige.
* **Verweisung auf Landespflegegeld (`verweisung_beispiele`):** ab 1. Jänner 2012, am 31. Dezember 2011 noch nicht.
* **Weisungen (`weisung_beispiele`):** Nur für die Ziffern 1 bis 5 des § 22 Abs 1 bestimmt § 34 das Ministerium.

## Annahmen

**Annahmen:**

* **Basiszinssatz (§ 33c Abs 3):** Der Zinsfuß ist Basiszinssatz plus 3 vH; der Basiszinssatz selbst (Art. I § 1 des 1. Euro-Justiz-Begleitgesetzes) kommt vom Aufrufer und wird nicht nachgebildet. Welche Zinsmethode (Tage, Monate) gilt, sagt die Norm nicht; das Modell zählt nur die Tage zwischen Auszahlung und Rückzahlung.
* **Überregionale Bedeutung, Belange der Pflegevorsorge (§ 33c Abs 1):** Wertungen des Aufrufers.
* **Weisungsberechtigte (§ 34):** Die Ziffern beziehen sich auf § 22 Abs 1; das Modell wählt nur das Ministerium je Ziffer (die Namen der Ministerien ändern sich mit den Bundesministeriengesetz-Novellen; die Bezeichnung bleibt Sozial- und Finanzminister).
* **Dynamischer Verweis (§ 35):** Die Fassungen mit ihrem Beginn bringt der Aufrufer; die Fassungsnummern sind frei.
* **Tatsachen:** Anträge, Zuschusssummen, Mittel, Verpflichtungserklärungen und Daten bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p33d/abs1: Einrichtung der Website beim Ministerium und ihre Aufgabe (Satz 1 und 2); Organisations- und Zweckangabe ohne Voraussetzungen und Rechtsfolgen.
* @nicht-modelliert p33d/abs3/satz1: Aufgabenzuweisung (Aufbereitung und Aktualisierung der Inhalte obliegt dem Ministerium); Organisation.
* @nicht-modelliert p33e/abs1: Einrichtung der Servicedatenbank und ihre Aufgabe (Satz 1 und 2); Organisations- und Zweckangabe.
* @nicht-modelliert p33e/abs4: Aufgabenzuweisung (technische Bereitstellung durch das Ministerium); Organisation.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 67 Mutanten, 62 gültig, 62 getötet, 0 überlebt, 5 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine (0 von 7). Definitionen ohne Killer: keine. Definition ohne gültigen Mutanten: `eintragungKostenfrei` (Musterzuordnung über Konstruktoren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33c bis 36a BPGG | `foerderung_beispiele`, `kein_rechtsanspruch_mittel`, `zuschuss_beispiele`, `online_beispiele`, `weisung_beispiele`, `fassung_beispiele`

namespace AustrianLawLean.BPGG.ProjekteVerweisungenBPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung ausWertung)
open AustrianLawLean.BPGG.MitwirkungQualitaetBPGG (Befugnis)

/-! ## § 33c: Förderung von Projekten der Pflegevorsorge -/

/-- Wer um eine Förderung ansuchen kann. -/
inductive Antragsteller where
  /-- Gemeinnützige Organisation der freien Wohlfahrtspflege. -/
  | wohlfahrtsorganisation
  /-- Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Sozialhilfeverband. -/
  | sozialhilfeverband
  /-- Jede andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 33c Abs 1 Satz 1:** Der Bundesminister kann Projekte der drei genannten Antragsteller auf Ansuchen fördern, wenn sie Belange der Pflegevorsorge beinhalten und von überregionaler Bedeutung sind (beides Wertungen).
Für andere Antragsteller räumt die Norm die Befugnis nicht ein.
@key p33c/abs1/satz1 -/
def foerderungMoeglich (antragsteller : Antragsteller) (ansuchen : Bool) (pflegevorsorge ueberregional : Wertung) : Befugnis :=
  if antragsteller = .andere || ansuchen = false then .nichtEingeraeumt
  else match pflegevorsorge, ueberregional with
    | .ja, .ja => .eingeraeumt
    | .nein, _ => .nichtEingeraeumt
    | _, .nein => .nichtEingeraeumt
    | _, _ => .offen

/-- **§ 33c Abs 1 Satz 2, Z 1 bis 4:** Beispiele förderbarer Projekte (Kurzbezeichnungen): Qualitätssicherung, Öffentlichkeitsarbeit, Herausgabe fachspezifischer Informationen, innovative Projekte.
@key p33c/abs1/satz2
@key p33c/abs1/z1
@key p33c/abs1/z2
@key p33c/abs1/z3
@key p33c/abs1/z4 -/
def projektbeispiele : List String := ["Qualitätssicherung", "Öffentlichkeitsarbeit", "fachspezifische Informationen", "innovative Projekte"]

/-- **§ 33c Abs 2 Satz 1:** Auf die Gewährung besteht kein Rechtsanspruch (ausdrücklich verneint).
@key p33c/abs2/satz1 -/
def rechtsanspruchAufFoerderung : Bool := false

/-- **§ 33c Abs 2 Satz 2:** Zuschüsse im Rahmen der im Bundesfinanzgesetz verfügbaren Mittel: Die Summe der Zuschüsse darf die Mittel nicht übersteigen.
@key p33c/abs2/satz2 -/
def imRahmenDerMittel (summeZuschuesse verfuegbareMittel : Nat) : Bool := summeZuschuesse ≤ verfuegbareMittel

/-- **§ 33c Abs 3 Satz 1:** Vor der Gewährung eines Zuschusses muss sich der Förderungswerber zu Bericht, Rechnungslegung, Auskünften und Einsicht verpflichtet haben; ohne Verpflichtung räumt die Norm die Gewährung nicht ein.
@key p33c/abs3/satz1 -/
def gewaehrungZulaessig (verpflichtungAbgegeben : Bool) : Befugnis := if verpflichtungAbgegeben = true then .eingeraeumt else .nichtEingeraeumt

/-- **§ 33c Abs 3 Satz 2:** Rückzahlungspflicht (zu der sich der Förderungswerber verpflichtet) bei widmungswidriger Verwendung oder Nichteinhaltung der Verpflichtungen.
@key p33c/abs3/satz2 -/
def rueckzahlungVerpflichtet (widmungswidrig verpflichtungenNichtEingehalten : Bool) : Anordnung :=
  if widmungswidrig = true || verpflichtungenNichtEingehalten = true then .angeordnet else .nichtAngeordnet

/-- **§ 33c Abs 3 Satz 2:** Der Zinsfuß der Verzinsung in Basispunkten: 3 vH (300 Basispunkte) über dem Basiszinssatz (der negativ sein kann).
@key p33c/abs3/satz2 -/
def zinsfussBasispunkte (basiszinssatzBasispunkte : Int) : Int := basiszinssatzBasispunkte + 300

/-- **§ 33c Abs 3 Satz 2:** Verzinsungsdauer ‚von der Auszahlung bis zur Rückzahlung‘ in Tagen (beide Tage gerechnet je einmal: Rückzahlungstag minus Auszahlungstag; bei Rückzahlung vor der Auszahlung 0).
@key p33c/abs3/satz2 -/
def verzinsungstage (auszahlung rueckzahlung : Datum) : Nat := Datum.toTag rueckzahlung - Datum.toTag auszahlung

/-! ## § 33d und § 33e: Online-Angebote -/

/-- **§ 33d Abs 2:** Das Informationsangebot ist für den interessierten Personenkreis kostenlos zugänglich zu machen; für andere ordnet die Norm nichts an.
@key p33d/abs2 -/
def informationKostenlos (interessiert : Bool) : Anordnung := if interessiert = true then .angeordnet else .nichtAngeordnet

/-- **§ 33d Abs 3 Satz 2:** Die Zugriffszahlen sind im jährlich erscheinenden Pflegevorsorgebericht zu veröffentlichen.
@key p33d/abs3/satz2 -/
def zugriffszahlenVeroeffentlichen (berichtErscheint : Bool) : Anordnung := if berichtErscheint = true then .angeordnet else .nichtAngeordnet

/-- Wer sich in die Servicedatenbank eintragen kann. -/
inductive Anbieter where
  /-- Anbieter mobiler sozialer Dienste. -/
  | mobilerDienst
  /-- Anbieter teilstationärer sozialer Dienste. -/
  | teilstationaererDienst
  /-- Betreiber von Alten- und Pflegeheimen. -/
  | altenPflegeheim
  /-- Betreiber von Pflegeplätzen. -/
  | pflegeplatz
  /-- Betreiber betreuter Wohnformen. -/
  | betreuteWohnform
  /-- Jeder andere. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 33e Abs 3:** Die genannten Anbieter haben die Möglichkeit, sich kostenfrei einzutragen; für andere sagt die Norm nichts.
@key p33e/abs3 -/
def eintragungKostenfrei : Anbieter → Befugnis
  | .andere => .nichtEingeraeumt
  | _ => .eingeraeumt

/-- **§ 33e Abs 2:** Die barrierefrei angebotenen Informationen sind für Eingetragene und für Abfragende kostenlos zugänglich zu machen (`true`: eingetragen oder abfragend).
@key p33e/abs2 -/
def servicedatenKostenlos (eingetragenOderAbfragend : Bool) : Anordnung := if eingetragenOderAbfragend = true then .angeordnet else .nichtAngeordnet

/-! ## § 34: Übertragener Wirkungsbereich -/

/-- Das weisungsberechtigte Ministerium. -/
inductive Ministerium where
  /-- Der Bundesminister für Arbeit, Soziales und Konsumentenschutz. -/
  | soziales
  /-- Der Bundesminister für Finanzen. -/
  | finanzen
  deriving DecidableEq, Repr

/-- **§ 34 Abs 1 und 2:** Die Entscheidungsträger nach § 22 Abs 1 Z 1, 2 und 5 vollziehen im übertragenen Wirkungsbereich nach den Weisungen des Sozialministers, die nach Z 3 und 4 nach den Weisungen des Finanzministers;
für andere Ziffern bestimmt die Norm nichts (`none`).
@key p34/abs1
@key p34/abs2 -/
def weisungsberechtigt (z : Nat) : Option Ministerium :=
  if z = 1 || z = 2 || z = 5 then some .soziales else if z = 3 || z = 4 then some .finanzen else none

/-! ## § 35, § 36, § 36a: Verweisungen -/

/-- **§ 35:** Verweisungen auf andere Bundesgesetze gelten in der jeweils geltenden Fassung. `fassungen` sind die Fassungen mit Beginn (aufsteigend), `tag` der Tag der Anwendung; es gilt die letzte, die am Tag schon in Kraft ist
(`none`, wenn noch keine).
@key p35/t1 -/
def jeweiligeFassung (fassungen : List (Datum × Nat)) (tag : Datum) : Option Nat :=
  fassungen.foldl (fun acc f => if Datum.le f.1 tag then some f.2 else acc) none

/-- **§ 36:** Verweisungen in anderen Gesetzen auf bisherige pflegebezogene Geldleistungen, die durch das BPGG geändert oder aufgehoben werden, gelten als Verweisungen auf das Pflegegeld nach dem BPGG.
@key p36/t1 -/
def gildAlsVerweisAufPflegegeld (aufBisherigeLeistung geaendertOderAufgehoben : Bool) : Anordnung :=
  if aufBisherigeLeistung = true && geaendertOderAufgehoben = true then .angeordnet else .nichtAngeordnet

/-- **§ 36a:** Verweisungen in bundesgesetzlichen Vorschriften auf das Pflegegeld nach den bisherigen landesgesetzlichen Bestimmungen gelten ab 1. Jänner 2012 als Verweisungen auf das Pflegegeld nach dem BPGG; davor
ordnet die Norm nichts an.
@key p36a/t1 -/
def verweisAufBundespflegegeld (tag : Datum) : Anordnung := if Datum.le ⟨2012, 1, 1⟩ tag then .angeordnet else .nichtAngeordnet

/-! ## Sätze und Beispiele -/

/-- § 33c Abs 1: Befugnis nur für die drei Antragsteller, auf Ansuchen und bei beiden Wertungen; die Beispiele (vier). -/
theorem foerderung_beispiele :
    foerderungMoeglich .wohlfahrtsorganisation true .ja .ja = .eingeraeumt ∧ foerderungMoeglich .gebietskoerperschaft true .ja .ja = .eingeraeumt ∧
    foerderungMoeglich .sozialhilfeverband true .ja .ja = .eingeraeumt ∧ foerderungMoeglich .andere true .ja .ja = .nichtEingeraeumt ∧
    foerderungMoeglich .sozialhilfeverband false .ja .ja = .nichtEingeraeumt ∧ foerderungMoeglich .sozialhilfeverband true .nein .ja = .nichtEingeraeumt ∧
    foerderungMoeglich .sozialhilfeverband true .ja .offen = .offen ∧ foerderungMoeglich .sozialhilfeverband true .offen .ja = .offen ∧
    foerderungMoeglich .sozialhilfeverband true .offen .offen = .offen ∧ foerderungMoeglich .sozialhilfeverband true .offen .nein = .nichtEingeraeumt ∧
    foerderungMoeglich .sozialhilfeverband true .nein .offen = .nichtEingeraeumt ∧ foerderungMoeglich .andere true .offen .offen = .nichtEingeraeumt ∧ foerderungMoeglich .sozialhilfeverband false .offen .offen = .nichtEingeraeumt ∧
    projektbeispiele.length = 4 := by decide

/-- § 33c Abs 2: Kein Rechtsanspruch; Zuschüsse nur im Rahmen der Mittel (an der Grenze noch, einen Cent darüber nicht). -/
theorem kein_rechtsanspruch_mittel :
    rechtsanspruchAufFoerderung = false ∧ imRahmenDerMittel 1000 1000 = true ∧ imRahmenDerMittel 999 1000 = true ∧ imRahmenDerMittel 1001 1000 = false := by decide

/-- § 33c Abs 3: Gewährung erst nach Verpflichtung; Rückzahlung bei Widmungswidrigkeit oder Nichteinhaltung; Zinsfuß Basiszins plus 3 vH, auch bei negativem Basiszins; Verzinsungstage. -/
theorem zuschuss_beispiele :
    gewaehrungZulaessig true = .eingeraeumt ∧ gewaehrungZulaessig false = .nichtEingeraeumt ∧
    rueckzahlungVerpflichtet true false = .angeordnet ∧ rueckzahlungVerpflichtet false true = .angeordnet ∧ rueckzahlungVerpflichtet false false = .nichtAngeordnet ∧
    zinsfussBasispunkte 0 = 300 ∧ zinsfussBasispunkte 275 = 575 ∧ zinsfussBasispunkte (-50) = 250 ∧
    verzinsungstage ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ = 0 ∧ verzinsungstage ⟨2024, 1, 1⟩ ⟨2024, 1, 2⟩ = 1 ∧ verzinsungstage ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ = 366 ∧
    verzinsungstage ⟨2024, 1, 2⟩ ⟨2024, 1, 1⟩ = 0 := by decide

/-- § 33d und § 33e: Kostenlosigkeit; Eintragung kostenfrei für die fünf Anbieterarten, nicht für andere; Zugriffszahlen. -/
theorem online_beispiele :
    informationKostenlos true = .angeordnet ∧ informationKostenlos false = .nichtAngeordnet ∧
    zugriffszahlenVeroeffentlichen true = .angeordnet ∧ zugriffszahlenVeroeffentlichen false = .nichtAngeordnet ∧
    servicedatenKostenlos true = .angeordnet ∧ servicedatenKostenlos false = .nichtAngeordnet ∧
    eintragungKostenfrei .mobilerDienst = .eingeraeumt ∧ eintragungKostenfrei .teilstationaererDienst = .eingeraeumt ∧ eintragungKostenfrei .altenPflegeheim = .eingeraeumt ∧
    eintragungKostenfrei .pflegeplatz = .eingeraeumt ∧ eintragungKostenfrei .betreuteWohnform = .eingeraeumt ∧ eintragungKostenfrei .andere = .nichtEingeraeumt := by decide

/-- § 34: Weisungen: Z 1, 2, 5 Sozialminister; Z 3, 4 Finanzminister; sonst keine Angabe. -/
theorem weisung_beispiele :
    weisungsberechtigt 1 = some .soziales ∧ weisungsberechtigt 2 = some .soziales ∧ weisungsberechtigt 5 = some .soziales ∧
    weisungsberechtigt 3 = some .finanzen ∧ weisungsberechtigt 4 = some .finanzen ∧ weisungsberechtigt 0 = none ∧ weisungsberechtigt 6 = none := by decide

/-- § 35: Jeweils geltende Fassung: Tag vor Inkrafttreten der ersten, am Tag der ersten, zwischen zwei Fassungen, am Tag der zweiten. -/
theorem fassung_beispiele :
    jeweiligeFassung [(⟨2020, 1, 1⟩, 1), (⟨2022, 7, 1⟩, 2)] ⟨2019, 12, 31⟩ = none ∧ jeweiligeFassung [(⟨2020, 1, 1⟩, 1), (⟨2022, 7, 1⟩, 2)] ⟨2020, 1, 1⟩ = some 1 ∧
    jeweiligeFassung [(⟨2020, 1, 1⟩, 1), (⟨2022, 7, 1⟩, 2)] ⟨2022, 6, 30⟩ = some 1 ∧ jeweiligeFassung [(⟨2020, 1, 1⟩, 1), (⟨2022, 7, 1⟩, 2)] ⟨2022, 7, 1⟩ = some 2 ∧
    jeweiligeFassung [] ⟨2024, 1, 1⟩ = none := by decide

/-- § 36 und § 36a: Verweisungen; die Verweisung auf Landespflegegeld gilt ab 1. Jänner 2012 (31. Dezember 2011 nicht, 1. Jänner 2012 ja, 2. Jänner 2012 ja). -/
theorem verweisung_beispiele :
    gildAlsVerweisAufPflegegeld true true = .angeordnet ∧ gildAlsVerweisAufPflegegeld true false = .nichtAngeordnet ∧ gildAlsVerweisAufPflegegeld false true = .nichtAngeordnet ∧
    verweisAufBundespflegegeld ⟨2011, 12, 31⟩ = .nichtAngeordnet ∧ verweisAufBundespflegegeld ⟨2012, 1, 1⟩ = .angeordnet ∧ verweisAufBundespflegegeld ⟨2012, 1, 2⟩ = .angeordnet := by decide

end AustrianLawLean.BPGG.ProjekteVerweisungenBPGG
