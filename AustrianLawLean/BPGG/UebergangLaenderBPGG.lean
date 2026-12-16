import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.BPGG.UebergangBis1999BPGG
import AustrianLawLean.BPGG.UebergangNovellenBPGG
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übernahme der Landespflegegeldfälle durch den Bund zum 1. Jänner 2012 (§ 48c BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 48c (`NOR40130122`).

Das Modul erfasst die Übergangsbestimmung zur Novelle BGBl. I Nr. 58/2011, mit der die Länder ihre Pflegegeldzuständigkeit zum 1. Jänner 2012 an den Bund abgaben: rechtskräftige Landesentscheidungen gelten als Entscheidungen nach dem BPGG (Abs 1), das zum 31. Dezember 2011 rechtskräftig zuerkannte Landespflegegeld gilt ab 1. Jänner 2012 als Pflegegeld nach dem BPGG in der bisherigen Stufe (Abs 2), das Landesrecht gilt als eingestellt (Abs 3), laufende Verfahren werden nach Landesrecht zu Ende geführt (Abs 4), außerdem Ruhen, stationäre Pflege, Rückforderungs- und Regressansprüche, Vorschüsse und Härtefälle (Abs 5 bis 10). Die Stichtage sind der 31. Dezember 2011 (letzter Tag des Landesrechts) und der 1. Jänner 2012 (Beginn der Bundeszuständigkeit, § 49 Abs 17; siehe `AustrianLawLean.BPGG.InkrafttretenBPGG`).

Die Bausteine kommen aus `AustrianLawLean.BPGG.Uebergang1993BPGG` (`Anordnung`, `Beginn`, `verfahrensstand`), das Verschlechterungsverbot aus `AustrianLawLean.BPGG.UebergangNovellenBPGG`, der Vorschuss aus `AustrianLawLean.BPGG.UebergangBis1999BPGG`. Die Länder sind die Bundesländer aus `AustrianLawLean.Grundlagen.Bundesland`. Die Stichtage sind Kalendertage des Gesetzes; nur die Antragstellung nach Abs 10 ist mit Parameter `Verfahren` und Kalender auf eine mögliche Fristverschiebung (§ 33 Abs 2 AVG, § 24 BPGG) geprüft; wie die Landesverfahren ablaufen, bestimmt nach Abs 4 das Landesrecht und wird nicht modelliert.

Zitate:
* **§ 48c BPGG:**
  * § 48c Abs 1: „Rechtskräftige Entscheidungen, die auf Grund landesgesetzlicher Vorschriften ergangen sind, gelten als Entscheidungen nach diesem Bundesgesetz.“
  * § 48c Abs 2 Satz 1: „Ein auf Grund landesgesetzlicher Regelungen zum 31. Dezember 2011 rechtskräftig zuerkanntes Pflegegeld gilt ab 1. Jänner 2012 als nach diesem Bundesgesetz zuerkannt.“
  * § 48c Abs 2 Satz 2: „Personen, denen zum 31. Dezember 2011 ein Pflegegeld nach den bisherigen landesgesetzlichen Regelungen rechtskräftig zuerkannt wurde, haben ab 1. Jänner 2012 einen Pflegegeldanspruch nach den Vorschriften dieses Bundesgesetzes in Höhe der bisher nach landesgesetzlichen Vorschriften gewährten Stufe; Bescheide darüber sind nicht nochmals zu erlassen.“
  * § 48c Abs 2 Satz 3: „§ 48b Abs. 1 bis 4 ist sinngemäß anzuwenden.“
  * § 48c Abs 3: „Das Pflegegeld nach den bisherigen landesgesetzlichen Regelungen gilt mit Ablauf des 31. Dezember 2011 als eingestellt.“
  * § 48c Abs 4 Satz 1: „Alle am 1. Jänner 2012 noch nicht rechtskräftig abgeschlossenen Verfahren, insbesondere auf Zuerkennung oder Erhöhung des Pflegegeldes nach den bisherigen landesgesetzlichen Regelungen, sind vom bzw. gegen den bis zum 31. Dezember 2011 zuständigen Entscheidungsträger bis zur rechtkräftigen Erledigung, einschließlich eines allfälligen sozialgerichtlichen Verfahrens, nach den landesgesetzlichen Regelungen zu Ende zu führen.“
  * § 48c Abs 4 Satz 2: „Nach rechtskräftiger Erledigung dieser Verfahren sind Abs. 1 bis 3 sinngemäß anzuwenden.“
  * § 48c Abs 4 Satz 3: „Bis zum rechtskräftigen Abschluss dieser Verfahren bleibt der bisherige Entscheidungsträger für alle Angelegenheiten der Durchführung zuständig.“
  * § 48c Abs 4 Satz 4: „Nach Abschluss der Verfahren ist § 33 Abs. 5 anzuwenden.“
  * § 48c Abs 4 Satz 5: „Der Bund hat den Ländern in solchen Fällen den geleisteten Aufwand für ein ab 1. Jänner 2012 gebührendes Pflegegeld zu ersetzen.“
  * § 48c Abs 5: „Bei einem Ruhen des Anspruches auf Pflegegeld nach den bisherigen landesgesetzlichen Regelungen ist ab 1. Jänner 2012 § 12 anzuwenden.“
  * § 48c Abs 6: „In Fällen, in denen zum 31. Dezember 2011 nach den bisherigen landesgesetzlichen Regelungen ein Übergang des Anspruches auf Pflegegeld wegen einer stationären Pflege erfolgte, ist mit Wirkung vom 1. Jänner 2012 die Höhe des übergehenden Anspruches gemäß § 13 von Amts wegen neu festzusetzen.“
  * § 48c Abs 7: „Rückforderungs-, Aufrechnungs- und Regressansprüche des bisherigen Landespflegegeldträgers gehen mit Wirkung vom 1. Jänner 2012 auf den Bund über; die Vorschriften dieses Bundesgesetzes sind sinngemäß anzuwenden.“
  * § 48c Abs 8 Satz 1: „Der nach landesgesetzlichen Regelungen der Länder Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg aus Anlass der Übernahme der Landespflegegeldfälle durch den Bund geleistete Vorschuss in Höhe des für Dezember 2011 ausbezahlten Pflegegeldes gebührt anstelle des verhältnismäßigen Teiles des Pflegegeldes gemäß § 9 Abs. 3 für den Kalendermonat, in dem der Anspruch auf Pflegegeld erlischt.“
  * § 48c Abs 8 Satz 2: „Der Bund hat den Ländern Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg den Aufwand für diese Vorschusszahlung zu ersetzen.“
  * § 48c Abs 9 Satz 1: „Für Personen gemäß § 3 Abs. 1 Z 5 lit. c und Z 6 lit. c, die im Dezember 2011 ein Pflegegeld beziehen und bei denen der Leistungsanspruch am 31. Dezember 2011 aufrecht ist, ist von dem mit Ablauf des 31. Dezember 2011 zuständigen Entscheidungsträger ein Vorschuss an Pflegegeld zu leisten.“
  * § 48c Abs 9 Satz 2: „Dieser Vorschuss gebührt anstelle des verhältnismäßigen Teiles des Pflegegeldes gemäß § 9 Abs. 3 für den Kalendermonat, in dem der Anspruch auf Pflegegeld erlischt.“
  * § 48c Abs 9 Satz 3: „Die Vorschusszahlung ist in der Höhe des für Dezember 2011 ausbezahlten Pflegegeldes spätestens am 1. Jänner 2012 zu leisten.“
  * § 48c Abs 9 Satz 4: „Alle auf das Pflegegeld anzuwendenden Bestimmungen mit Ausnahme des § 12 gelten auch für die Vorschusszahlung.“
  * § 48c Abs 10: „Auf ein Pflegegeld, das Personen zum 31. Dezember 2011 auf Grund landesgesetzlicher Vorschriften zur Vermeidung einer sozialen Härte geleistet wird, sowie auf Anträge in anhängigen Verfahren, die bis zu diesem Zeitpunkt gestellt werden, sind Abs. 1 bis 4 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 48c (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssatz im Wortlaut:
* § 48c, OGH **RS0129038** (`ECLI:AT:OGH0002:2013:RS0129038`, 10ObS108/13z; 10ObS107/13b; 10ObS171/13i; 10ObS3/14k; 10ObS85/18z; 2018-09-13): »Nach § 48c Abs 10 BPGG soll Personen, denen von den Ländern zum 31. 12. 2011 ein Pflegegeld zur Vermeidung einer sozialen Härte geleistet wird, von Amts wegen mit Wirkung vom 1. 1. 2012 anstelle des bisher gewährten Pflegegeldes ein Pflegegeld nach den Bestimmungen des BPGG geleistet werden. Dieses Verschlechterungsverbot gilt gemäß § 48c Abs 2 iVm § 48b Abs 2 und 4 BPGG auch im Fall der Weitergewährung eines rechtskräftig befristet gewährten Pflegegeldes in sogenannten Härtefällen.«
  * Einordnung: Nach § 48c Abs 10 soll Personen mit Landespflegegeld zur Vermeidung einer sozialen Härte von Amts wegen ab 1. 1. 2012 Pflegegeld nach dem BPGG geleistet werden; das Verschlechterungsverbot gilt nach § 48c Abs 2 iVm § 48b Abs 2 und 4 auch bei Weitergewährung rechtskräftig befristeten Pflegegeldes in Härtefällen. Modelliert in `minderungUebergeleitet` (Satz `verschlechterungsverbot_auch_befristet`) und `haertefallErfasst`.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. RS0129038 bestätigt Abs 10 und das Verschlechterungsverbot für befristetes Pflegegeld in Härtefällen und geht dabei nicht über den Wortlaut hinaus (§ 48c Abs 2 Satz 3 verweist auf § 48b Abs 1 bis 4, dort Abs 2 Satz 2).

## Befunde

* **Stichtag lückenlos (`beginn_ist_folgetag`, `ueberleitung_grenzen`):** Landesrecht endet am 31. Dezember 2011, die Bundeszuständigkeit beginnt am 1. Jänner 2012. Rechtskraft am 31. Dezember 2011 wird übergeleitet, am 1. Jänner 2012 nicht mehr (dann ist das Verfahren nach Abs 4 zu behandeln).
* **Stufe bleibt (`stufe_bleibt`):** Die Überleitung ändert die Stufe nicht; der Betrag folgt aus der Stufe nach den Beträgen des BPGG (Modul Pflegegeld).
* **Fünf Länder mit Vorschuss (`laender_beispiele`):** Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg; für die anderen vier Länder und Wien sagt Abs 8 nichts (kein ‚kein Vorschuss‘).
* **Laufende Verfahren (`laufende_verfahren_grenzen`):** Ohne Abschluss werden sie nach Landesrecht zu Ende geführt; abgeschlossene nicht; fällt der Abschluss auf den 1. Jänner 2012, ist es offen.
* **Verschlechterungsverbot auch bei Befristung (`verschlechterungsverbot_auch_befristet`):** wie nach der Novelle 2011.

## Annahmen

**Annahmen:**

* **Zeitpunkt des Abs 1:** Abs 1 nennt keinen Tag; das Modell lässt die Fiktion ab der Übernahme am 1. Jänner 2012 gelten (`giltAlsEntscheidungNachBpgg`), im Einklang mit Abs 2 und 3.
* **Abschluss am 1. Jänner 2012:** ‚Am 1. Jänner 2012 noch nicht rechtskräftig abgeschlossen‘ lässt die Rechtskraft an diesem Tag offen; das Modell liefert `offen`.
* **Satz 2 des Abs 4:** ‚Nach rechtskräftiger Erledigung dieser Verfahren sind Abs. 1 bis 3 sinngemäß anzuwenden‘: Das Modell ordnet das nur an, wenn die Erledigung (Abschluss) feststeht und das Verfahren erfasst war.
* **Ersatz des Aufwands (Abs 4 Satz 5, Abs 8 Satz 2):** Das Modell bildet nur ab, ob die Norm einen Ersatz anordnet, nicht dessen Höhe oder Abwicklung.
* **Härtefälle (Abs 10):** ‚Bis zu diesem Zeitpunkt gestellt‘ rechnet das Modell einschließlich des 31. Dezember 2011. Der 31. Dezember 2011 war ein Samstag, der 1. Jänner 2012 ein Sonntag: Ist die Antragstellung eine Frist, verschiebt § 33 Abs 2 AVG sie im AVG-Zweig auf Montag, den 2. Jänner 2012; im ASVG-Zweig (§ 24 BPGG) sind die Fristregeln nicht gelesen, ein Antrag nach dem 31. Dezember 2011 ist dort `offen` (`haertefallErfasst`, Parameter `Verfahren` und Kalender). Ob die Norm einen Stichtag oder eine Frist meint, sagt der Wortlaut nicht.
* **Landesverfahren nach Abs 2 Satz 3:** ‚Sinngemäß‘ lässt offen, ob für Verfahren der Stichtag des § 48b (1. Jänner 2011) oder der 1. Jänner 2012 gilt; `minderungUebergeleitet` liefert für `Bestand.verfahren` deshalb `offen` (bei Rechtsänderung) und trifft nur für rechtskräftig zuerkanntes Pflegegeld eine Aussage.
* **Tatsachen:** Tag der Rechtskraft, Stufe nach Landesrecht, Bezug im Dezember, Zugehörigkeit zum Personenkreis (§ 3 Abs 1 Z 5 lit c, Z 6 lit c) und Wertungen bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p48c/abs4/satz4: Verweis: Nach Abschluss der Verfahren ist § 33 Abs 5 (Überlassung der Daten für die Übernahme der Pflegegeldfälle) anzuwenden; die Datenüberlassung steht im Modul zur Mitwirkung (§ 33).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 80 Mutanten, 59 gültig, 59 getötet, 0 überlebt, 21 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine (0 von 11). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `nachLandesrechtZuEnde`, `nachErledigungAbs1Bis3`, `erloeschensmonatUebernahme` (Aliase auf Bausteine).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48c BPGG, OGH RS0129038 | `beginn_ist_folgetag`, `ueberleitung_grenzen`, `stufe_bleibt`, `fiktion_und_einstellung_grenzen`, `verschlechterungsverbot_auch_befristet`, `laufende_verfahren_grenzen`

namespace AustrianLawLean.BPGG.UebergangLaenderBPGG

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung Beginn Verfahrensstand verfahrensstand)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren)
open AustrianLawLean.BPGG.Uebergang1993BPGG (beispielKalender antragRechtzeitig)
open AustrianLawLean.BPGG.UebergangBis1999BPGG (Bestand Zulaessigkeit Vorschusslage vorschuss spaetestensFluessig leistungImErloeschensmonat giltFuerVorschuss)
open AustrianLawLean.BPGG.UebergangNovellenBPGG (minderung2011)

/-! ## Der Übergang des Landespflegegeldes auf den Bund am 1. Jänner 2012 -/

/-- Der letzte Tag der landesgesetzlichen Regelungen: 31. Dezember 2011. -/
def letzterTagLandesrecht : Datum := ⟨2011, 12, 31⟩

/-- Der Beginn der Bundeszuständigkeit: 1. Jänner 2012 (§ 49 Abs 17). -/
def beginnBund : Datum := ⟨2012, 1, 1⟩

/-- Der Stichtag ist der Tag nach dem letzten Tag des Landesrechts. -/
theorem beginn_ist_folgetag : Datum.folgetag letzterTagLandesrecht = beginnBund := by decide

/-- Das Ergebnis der Überleitung eines Landespflegegeldes. -/
inductive Ueberleitung where
  /-- Das Pflegegeld gilt ab diesem Tag als nach dem BPGG zuerkannt, in Höhe dieser bisherigen Stufe; Bescheide sind nicht nochmals zu erlassen. -/
  | giltAlsZuerkannt (stufe : Stufe) (ab : Datum)
  /-- Nicht erfasst (nicht rechtskräftig zum 31. Dezember 2011 zuerkannt). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 48c Abs 2 Satz 1 und 2:** Ein auf Grund landesgesetzlicher Regelungen zum 31. Dezember 2011 rechtskräftig zuerkanntes Pflegegeld gilt ab 1. Jänner 2012 als nach dem BPGG
zuerkannt, in Höhe der bisher gewährten Stufe; Bescheide darüber sind nicht nochmals zu erlassen (das Ergebnis hat darum keinen Bescheid-Parameter).
@key p48c/abs2/satz1
@key p48c/abs2/satz2 -/
def landesUeberleitung (landesStufe : Stufe) (rechtskraeftigAm : Datum) : Ueberleitung :=
  if Datum.le rechtskraeftigAm letzterTagLandesrecht then .giltAlsZuerkannt landesStufe beginnBund else .nichtErfasst

/-- **§ 48c Abs 1:** Rechtskräftige Entscheidungen auf Grund landesgesetzlicher Vorschriften gelten als Entscheidungen nach dem BPGG (die Norm nennt keinen Stichtag; Bezug ist die
Übernahme zum 1. Jänner 2012, daher gilt die Fiktion ab diesem Tag).
@key p48c/abs1 -/
def giltAlsEntscheidungNachBpgg (rechtskraeftig landesgesetzlich : Bool) (tag : Datum) : Anordnung :=
  if rechtskraeftig = true && landesgesetzlich = true && Datum.le beginnBund tag then .angeordnet else .nichtAngeordnet

/-- **§ 48c Abs 2 Satz 3:** § 48b Abs 1 bis 4 ist sinngemäß anzuwenden: das Verschlechterungsverbot der Novelle 2011 gilt für das übergeleitete Pflegegeld, auch bei Befristung (RS0129038).
@key p48c/abs2/satz3 -/
def minderungUebergeleitet (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  match b with
  | .verfahren _ _ => if wegenRechtsaenderung = false then .nichtErfasst else .offen
  | _ => minderung2011 b wegenRechtsaenderung wesentlicheVeraenderung

/-- **§ 48c Abs 3:** Das Pflegegeld nach den bisherigen landesgesetzlichen Regelungen gilt mit Ablauf des 31. Dezember 2011 als eingestellt: ab dem 1. Jänner 2012 ist die Einstellung eingetreten.
@key p48c/abs3 -/
def landespflegegeldEingestellt (tag : Datum) : Anordnung := if Datum.lt letzterTagLandesrecht tag then .angeordnet else .nichtAngeordnet

/-- **§ 48c Abs 4 Satz 1:** Alle am 1. Jänner 2012 noch nicht rechtskräftig abgeschlossenen Verfahren sind vom bis 31. Dezember 2011 zuständigen Entscheidungsträger nach den landesgesetzlichen
Regelungen zu Ende zu führen (auch im sozialgerichtlichen Verfahren). Satz 3: bis zum Abschluss bleibt der bisherige Entscheidungsträger zuständig (dieselbe Bedingung). Fällt der Abschluss auf
den 1. Jänner 2012 selbst, ist das Ergebnis offen.
@key p48c/abs4/satz1
@key p48c/abs4/satz3 -/
def nachLandesrechtZuEnde (abschluss : Option Datum) : Anordnung :=
  match verfahrensstand beginnBund abschluss with
  | .nichtAbgeschlossen => .angeordnet
  | .abgeschlossenVorStichtag => .nichtAngeordnet
  | .amStichtagOffen => .offen

/-- **§ 48c Abs 4 Satz 2:** Nach rechtskräftiger Erledigung dieser Verfahren sind Abs 1 bis 3 sinngemäß anzuwenden: Die Entscheidung gilt dann als solche nach dem BPGG.
@key p48c/abs4/satz2 -/
def nachErledigungAbs1Bis3 (abschluss : Option Datum) : Anordnung :=
  match abschluss, nachLandesrechtZuEnde abschluss with
  | some _, .angeordnet => .angeordnet
  | _, .offen => .offen
  | _, _ => .nichtAngeordnet

/-- **§ 48c Abs 4 Satz 5:** Der Bund hat den Ländern in solchen Fällen den geleisteten Aufwand für ein ab 1. Jänner 2012 gebührendes Pflegegeld zu ersetzen; für davor liegende Zeiträume ordnet die Norm
keinen Ersatz an.
@key p48c/abs4/satz5 -/
def bundErsetztAufwand (gebuehrendAb : Datum) : Anordnung := if Datum.le beginnBund gebuehrendAb then .angeordnet else .nichtAngeordnet

/-- **§ 48c Abs 5:** Bei einem Ruhen des Anspruchs auf Pflegegeld nach den bisherigen landesgesetzlichen Regelungen ist ab 1. Jänner 2012 § 12 anzuwenden.
@key p48c/abs5 -/
def paragraph12AnzuwendenAb (tag : Datum) : Anordnung := if Datum.le beginnBund tag then .angeordnet else .nichtAngeordnet

/-- **§ 48c Abs 6:** Erfolgte zum 31. Dezember 2011 ein Übergang des Anspruchs auf Pflegegeld wegen stationärer Pflege, ist mit Wirkung vom 1. Jänner 2012 die Höhe des übergehenden Anspruchs
gemäß § 13 von Amts wegen neu festzusetzen.
@key p48c/abs6 -/
def neuFestsetzungUebergang (uebergangAm31Dezember stationaerePflege : Bool) : Beginn :=
  if uebergangAm31Dezember = true && stationaerePflege = true then .ab beginnBund else .nichtAngeordnet

/-- Wer Rückforderungs-, Aufrechnungs- und Regressansprüche des bisherigen Landespflegegeldträgers hat. -/
inductive Glaeubiger where
  /-- Der Bund. -/
  | bund
  deriving DecidableEq, Repr

/-- **§ 48c Abs 7:** Rückforderungs-, Aufrechnungs- und Regressansprüche des bisherigen Landespflegegeldträgers gehen mit Wirkung vom 1. Jänner 2012 auf den Bund über (vorher regelt die Norm
nichts: `none`).
@key p48c/abs7 -/
def anspruchsinhaber (tag : Datum) : Option Glaeubiger := if Datum.le beginnBund tag then some .bund else none

/-- Die fünf Länder, deren Vorschuss § 48c Abs 8 nennt: Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg. -/
def laenderMitVorschuss : List Bundesland := [.niederoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg]

/-- **§ 48c Abs 8 Satz 1:** Der von diesen fünf Ländern anlässlich der Übernahme geleistete Vorschuss in Höhe des für Dezember 2011 ausbezahlten Pflegegeldes gebührt anstelle des Teilbetrags im Monat des
Erlöschens; für andere Länder ordnet die Norm nichts an.
@key p48c/abs8/satz1 -/
def vorschussDesLandes (land : Bundesland) (v : Vorschusslage) : Option Nat := if land ∈ laenderMitVorschuss then vorschuss v else none

/-- **§ 48c Abs 8 Satz 2:** Der Bund ersetzt diesen fünf Ländern den Aufwand für die Vorschusszahlung; anderen Ländern nicht durch diese Norm.
@key p48c/abs8/satz2 -/
def bundErsetztVorschuss (land : Bundesland) : Anordnung := if land ∈ laenderMitVorschuss then .angeordnet else .nichtAngeordnet

/-- Anstelle des Teilbetrags im Monat des Erlöschens (§ 48c Abs 8 Satz 1, Abs 9 Satz 2).
@key p48c/abs8/satz1
@key p48c/abs9/satz2 -/
def erloeschensmonatUebernahme (v : Option Nat) (teilbetrag : Nat) : Nat := leistungImErloeschensmonat v teilbetrag

/-- **§ 48c Abs 9 Satz 1 und 3:** Personen nach § 3 Abs 1 Z 5 lit c und Z 6 lit c bekommen vom zum Ablauf des 31. Dezember 2011 zuständigen Entscheidungsträger einen Vorschuss in Höhe des Dezemberbetrags, spätestens am 1. Jänner 2012.
@key p48c/abs9/satz1
@key p48c/abs9/satz3 -/
def vorschussPersonenkreis (personenkreis : Bool) (v : Vorschusslage) : Option Nat := if personenkreis = true then vorschuss v else none

/-- Der späteste Tag der Zahlbarstellung: 1. Jänner 2012.
@key p48c/abs9/satz3 -/
def spaetestensFluessigLaender2011 : Datum := spaetestensFluessig 2011

/-- **§ 48c Abs 9 Satz 4:** Alle auf das Pflegegeld anzuwendenden Bestimmungen mit Ausnahme des § 12 gelten auch für die Vorschusszahlung.
@key p48c/abs9/satz4 -/
def giltFuerVorschuss2012 (paragraph : Nat) : Anordnung := giltFuerVorschuss [12] paragraph

/-- Die Tatsachen zu § 48c Abs 10 (soziale Härte). -/
structure Haertefall where
  /-- Zum 31. Dezember 2011 wurde auf Grund landesgesetzlicher Vorschriften Pflegegeld zur Vermeidung einer sozialen Härte geleistet. -/
  geleistetAm31Dezember : Bool
  /-- Ein Antrag in einem anhängigen Verfahren, gestellt an diesem Tag. -/
  antragAm : Option Datum
  deriving DecidableEq, Repr

/-- **§ 48c Abs 10:** Auf ein am 31. Dezember 2011 zur Vermeidung einer sozialen Härte geleistetes Pflegegeld und auf Anträge in anhängigen Verfahren, die bis zu diesem Zeitpunkt gestellt werden, sind
Abs 1 bis 4 sinngemäß anzuwenden; Anträge danach erfasst die Norm nicht. Der 31. Dezember 2011 war ein Samstag: Ist die Antragstellung eine Frist, endet sie im AVG-Zweig mit der Verschiebung nach § 33 Abs 2 AVG am
Montag, dem 2. Jänner 2012; im ASVG-Zweig ist ein Antrag nach dem 31. Dezember 2011 `offen` (§ 24 BPGG).
@key p48c/abs10 -/
def haertefallErfasst (v : Verfahren) (k : AustrianLawLean.AVG.Fristen.Kalender) (h : Haertefall) : Anordnung :=
  if h.geleistetAm31Dezember = true then .angeordnet
  else
    match h.antragAm with
    | some a =>
      match antragRechtzeitig v k letzterTagLandesrecht a with
      | some true => .angeordnet
      | some false => .nichtAngeordnet
      | none => .offen
    | none => .nichtAngeordnet

/-! ## Sätze und Beispiele -/

/-- § 48c Abs 2: Rechtskraft am 31. Dezember 2011 (übergeleitet), am 1. Jänner 2012 (nicht); gleiche Stufe wie bisher. -/
theorem ueberleitung_grenzen :
    landesUeberleitung .s4 ⟨2011, 12, 31⟩ = .giltAlsZuerkannt .s4 ⟨2012, 1, 1⟩ ∧ landesUeberleitung .s4 ⟨2012, 1, 1⟩ = .nichtErfasst ∧
    landesUeberleitung .s1 ⟨2005, 3, 4⟩ = .giltAlsZuerkannt .s1 ⟨2012, 1, 1⟩ ∧ landesUeberleitung .s7 ⟨2011, 12, 30⟩ = .giltAlsZuerkannt .s7 ⟨2012, 1, 1⟩ := by decide

/-- Die Stufe bleibt bei der Überleitung unverändert. -/
theorem stufe_bleibt (s : Stufe) (d : Datum) (h : Datum.le d letzterTagLandesrecht = true) : landesUeberleitung s d = .giltAlsZuerkannt s beginnBund := by
  simp [landesUeberleitung, h]

/-- § 48c Abs 1 und 3: Die Fiktion und die Einstellung greifen ab 1. Jänner 2012, nicht am 31. Dezember 2011. -/
theorem fiktion_und_einstellung_grenzen :
    giltAlsEntscheidungNachBpgg true true ⟨2011, 12, 31⟩ = .nichtAngeordnet ∧ giltAlsEntscheidungNachBpgg true true ⟨2012, 1, 1⟩ = .angeordnet ∧
    giltAlsEntscheidungNachBpgg false true ⟨2012, 1, 1⟩ = .nichtAngeordnet ∧ giltAlsEntscheidungNachBpgg true false ⟨2012, 1, 1⟩ = .nichtAngeordnet ∧
    landespflegegeldEingestellt ⟨2011, 12, 31⟩ = .nichtAngeordnet ∧ landespflegegeldEingestellt ⟨2012, 1, 1⟩ = .angeordnet := by decide

/-- § 48c Abs 2 Satz 3 und RS0129038: Das Verschlechterungsverbot gilt auch für befristetes Pflegegeld, so wie für unbefristetes. -/
theorem verschlechterungsverbot_auch_befristet :
    minderungUebergeleitet .rechtskraeftigBefristet true .nein = .unzulaessig ∧ minderungUebergeleitet .rechtskraeftigZuerkannt true .nein = .unzulaessig ∧
    minderungUebergeleitet .rechtskraeftigBefristet true .ja = .bedingungErfuellt ∧
    minderungUebergeleitet (.verfahren ⟨2011, 6, 1⟩ none) true .nein = .offen ∧ minderungUebergeleitet (.verfahren ⟨2011, 6, 1⟩ none) false .nein = .nichtErfasst := by decide

/-- § 48c Abs 4: Verfahren ohne Abschluss: nach Landesrecht zu Ende zu führen; abgeschlossen vor dem Stichtag: nicht; am Stichtag offen. Nach der Erledigung gelten Abs 1 bis 3 sinngemäß. -/
theorem laufende_verfahren_grenzen :
    nachLandesrechtZuEnde none = .angeordnet ∧ nachLandesrechtZuEnde (some ⟨2011, 12, 31⟩) = .nichtAngeordnet ∧
    nachLandesrechtZuEnde (some ⟨2012, 1, 1⟩) = .offen ∧ nachLandesrechtZuEnde (some ⟨2012, 1, 2⟩) = .angeordnet ∧
    nachErledigungAbs1Bis3 none = .nichtAngeordnet ∧ nachErledigungAbs1Bis3 (some ⟨2012, 3, 1⟩) = .angeordnet ∧
    nachErledigungAbs1Bis3 (some ⟨2011, 12, 31⟩) = .nichtAngeordnet ∧ nachErledigungAbs1Bis3 (some ⟨2012, 1, 1⟩) = .offen := by decide

/-- § 48c Abs 4 Satz 5, Abs 5 und 7: Aufwandsersatz, § 12 und Anspruchsübergang erst ab 1. Jänner 2012. -/
theorem ab_2012_grenzen :
    bundErsetztAufwand ⟨2011, 12, 31⟩ = .nichtAngeordnet ∧ bundErsetztAufwand ⟨2012, 1, 1⟩ = .angeordnet ∧
    paragraph12AnzuwendenAb ⟨2011, 12, 31⟩ = .nichtAngeordnet ∧ paragraph12AnzuwendenAb ⟨2012, 1, 1⟩ = .angeordnet ∧
    anspruchsinhaber ⟨2011, 12, 31⟩ = none ∧ anspruchsinhaber ⟨2012, 1, 1⟩ = some .bund := by decide

/-- § 48c Abs 6: Neufestsetzung nur bei Übergang wegen stationärer Pflege zum 31. Dezember 2011, mit Wirkung vom 1. Jänner 2012. -/
theorem neufestsetzung_beispiele :
    neuFestsetzungUebergang true true = .ab ⟨2012, 1, 1⟩ ∧ neuFestsetzungUebergang true false = .nichtAngeordnet ∧
    neuFestsetzungUebergang false true = .nichtAngeordnet := by decide

/-- § 48c Abs 8: Vorschuss nur in den fünf genannten Ländern; Aufwandsersatz an dieselben; für Wien, Oberösterreich, Kärnten und das Burgenland ordnet die Norm nichts an. -/
theorem laender_beispiele :
    laenderMitVorschuss.length = 5 ∧
    vorschussDesLandes .tirol ⟨true, true, 50000⟩ = some 50000 ∧ vorschussDesLandes .wien ⟨true, true, 50000⟩ = none ∧
    vorschussDesLandes .oberoesterreich ⟨true, true, 50000⟩ = none ∧ vorschussDesLandes .kaernten ⟨true, true, 50000⟩ = none ∧
    vorschussDesLandes .burgenland ⟨true, true, 50000⟩ = none ∧ vorschussDesLandes .vorarlberg ⟨true, false, 50000⟩ = none ∧
    bundErsetztVorschuss .niederoesterreich = .angeordnet ∧ bundErsetztVorschuss .salzburg = .angeordnet ∧ bundErsetztVorschuss .steiermark = .angeordnet ∧
    bundErsetztVorschuss .tirol = .angeordnet ∧ bundErsetztVorschuss .vorarlberg = .angeordnet ∧ bundErsetztVorschuss .wien = .nichtAngeordnet ∧
    bundErsetztVorschuss .burgenland = .nichtAngeordnet := by decide

/-- § 48c Abs 8 und 9: Im Monat des Erlöschens der Vorschuss anstelle des Teilbetrags; spätestens 1. Jänner 2012; § 12 ausgenommen. -/
theorem vorschuss_beispiele :
    erloeschensmonatUebernahme (some 50000) 20000 = 50000 ∧ erloeschensmonatUebernahme none 20000 = 20000 ∧
    vorschussPersonenkreis true ⟨true, true, 50000⟩ = some 50000 ∧ vorschussPersonenkreis false ⟨true, true, 50000⟩ = none ∧
    spaetestensFluessigLaender2011 = ⟨2012, 1, 1⟩ ∧ giltFuerVorschuss2012 12 = .nichtAngeordnet ∧ giltFuerVorschuss2012 11 = .angeordnet := by decide

set_option maxRecDepth 100000 in
/-- § 48c Abs 10: Härtefall am 31. Dezember 2011 geleistet; Antrag in anhängigem Verfahren bis 31. Dezember 2011; Antrag am 1. Jänner 2012 nicht erfasst. -/
theorem haertefall_grenzen :
    haertefallErfasst .avg beispielKalender ⟨true, none⟩ = .angeordnet ∧ haertefallErfasst .avg beispielKalender ⟨false, some ⟨2011, 12, 31⟩⟩ = .angeordnet ∧
    haertefallErfasst .avg beispielKalender ⟨false, some ⟨2012, 1, 1⟩⟩ = .angeordnet ∧ haertefallErfasst .avg beispielKalender ⟨false, some ⟨2012, 1, 2⟩⟩ = .angeordnet ∧
    haertefallErfasst .avg beispielKalender ⟨false, some ⟨2012, 1, 3⟩⟩ = .nichtAngeordnet ∧ haertefallErfasst .avg beispielKalender ⟨false, none⟩ = .nichtAngeordnet ∧
    haertefallErfasst .asvg beispielKalender ⟨false, some ⟨2011, 12, 31⟩⟩ = .angeordnet ∧ haertefallErfasst .asvg beispielKalender ⟨false, some ⟨2012, 1, 1⟩⟩ = .offen ∧
    haertefallErfasst .asvg beispielKalender ⟨true, none⟩ = .angeordnet := by decide

end AustrianLawLean.BPGG.UebergangLaenderBPGG
