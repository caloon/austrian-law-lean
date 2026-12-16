import AustrianLawLean.Grundlagen.Wertung

/-!
# Blutschande, Missbrauch eines Autoritätsverhältnisses, Kuppelei, entgeltliche Vermittlung von Sexualkontakten mit Minderjährigen (§§ 211, 212, 213, 214 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 211 (`NOR40173701`), § 212 (`NOR40194049`), § 213 (`NOR40050392`), § 214 (`NOR40105144`).

Zitate:
* **§ 211 StGB:** „Wer mit einer Person, die mit ihm in gerader Linie verwandt ist, den Beischlaf vollzieht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Wer eine Person, mit der er in absteigender Linie verwandt ist, zum Beischlaf verführt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Wer mit seinem Bruder oder mit seiner Schwester den Beischlaf vollzieht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. […] Wer zur Zeit der Tat das neunzehnte Lebensjahr noch nicht vollendet hat, ist wegen Blutschande nicht zu bestrafen, wenn er zur Tat verführt worden ist.“
* **§ 212 StGB:** „Wer […] mit einer mit ihm in absteigender Linie verwandten minderjährigen Person, seinem minderjährigen Wahlkind, Stiefkind oder Mündel oder […] mit einer minderjährigen Person, die seiner Erziehung, Ausbildung oder Aufsicht untersteht, unter Ausnützung seiner Stellung gegenüber dieser Person […] eine geschlechtliche Handlung vornimmt oder von einer solchen Person an sich vornehmen lässt oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu verleitet, eine geschlechtliche Handlung an sich selbst vorzunehmen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Ebenso ist zu bestrafen, wer […] als Angehöriger eines gesetzlich geregelten Gesundheitsberufes oder Seelsorger mit einer berufsmäßig betreuten Person, […] als Angestellter einer Erziehungsanstalt oder sonst als in einer Erziehungsanstalt Beschäftigter mit einer in der Anstalt betreuten Person oder […] als Beamter mit einer Person, die seiner amtlichen Obhut anvertraut ist, […] unter Ausnützung seiner Stellung dieser Person gegenüber eine geschlechtliche Handlung vornimmt oder von einer solchen Person an sich vornehmen lässt oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu verleitet, eine geschlechtliche Handlung an sich selbst vorzunehmen. […] Wer eine sexuelle Belästigung nach § 218 Abs. 1a unter den Umständen des Abs. 1 oder 2 begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 213 StGB:** „Wer eine Person, zu der er in einem der im § 212 bezeichneten Verhältnisse steht, unter den dort genannten Voraussetzungen zu einer geschlechtlichen Handlung mit einer anderen Person verleitet oder die persönliche Annäherung der beiden Personen zur Vornahme einer geschlechtlichen Handlung herbeiführt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Handelt der Täter, um sich oder einem anderen einen Vermögensvorteil zu verschaffen, so ist er mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 214 StGB:** „Wer die persönliche Annäherung einer unmündigen mit einer anderen Person zur Vornahme einer geschlechtlichen Handlung herbeiführt, um sich oder einem anderen einen Vermögensvorteil zu verschaffen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. […] Wer außer dem Fall des Abs. 1 die persönliche Annäherung einer minderjährigen mit einer anderen Person zur Vornahme einer geschlechtlichen Handlung herbeiführt, um sich oder einem anderen einen Vermögensvorteil zu verschaffen, ist mit Freiheitsstrafe von sechs Monaten bis zu zwei Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt je Paragraph an, ob der Tatbestand erfüllt ist, welche Strafdrohung gilt und ob ein Strafausschluss eingreift. „Tatbestand nicht erfüllt“
ist ein eigener Ausgang und nie „straflos“; fehlende Angaben (Wertungen) führen zu `offen`, eine offene Qualifikation zu „strafbar, Rahmen offen“. Das Modul
legt keinen allgemeinen Baustein an; `Rahmen` und `Ergebnis` sind lokal und schmal (später ersetzbar durch den Baustein `Strafrahmen` des Allgemeinen Teils,
Paket 1). Es enthält keine Beratung zu Straftaten, nur ein Modell der Rechtslage. Die sexuelle Belästigung des § 212 Abs 3 verweist auf § 218 Abs 1a; das
zugehörige Modul liegt in demselben Paket und wird hier nur im Text genannt.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 211 (16 Treffer), § 212 (71), § 213 (8), § 214 (5). Bei § 211 und § 212 sind nur die ersten zehn
gelesen, die übrigen nicht. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 211, OGH **RS0048416** (`ECLI:AT:OGH0002:1992:RS0048416`, 11Os114/92; 1992-11-03): »Das Delikt des § 211 Abs 1 StGB setzt Verwandtschaft in gerader Linie zwischen den Beischlafpartnern voraus. Die Blutsverwandtschaft ist Tatbestandsmerkmal und muß im Strafverfahren von Amts wegen geprüft werden. Zivilrechtliche Vermutungen der Abstammung genügen nicht.« Blutsverwandtschaft ist Tatbestandsmerkmal und von Amts wegen zu prüfen; zivilrechtliche Vermutungen der Abstammung genügen nicht. Im Modell die Eingabe `verwandtschaft` (`ungeklaert` ergibt `offen`).
* § 211, OGH **RS0095106** (`ECLI:AT:OGH0002:1977:RS0095106`, 11Os176/76; 9Os112/79; 10Os41/80; 10Os159/85; 13Os21/92; 11Os90/92; 11Os56/94; 12Os107/94; 15Os26/96; 12Os27/96; 11Os64/04; 15Os190/10w; 14Os50/16h; 2016-08-02): »Die Deliktsvollendung nach § 211 Abs 2 StGB verlangt vollzogenen Beischlaf (Vereinigung der Geschlechtsteile), nicht bloß unternommenen (bloßes Ansetzen zu einem solchen).« Auslegung bei Abs 2: Es muss Beischlaf vollzogen worden sein. Im Modell die Wertung `beischlafVollzogen` (auch für Abs 1 und 3 angesetzt, wie der Wortlaut „vollzieht“).
* § 211, OGH **RS0095148** (`ECLI:AT:OGH0002:1986:RS0095148`, 10Os159/85; 13Os21/92; 13Os117/02; 2002-10-16): »Beginn des Eindringens mit dem Glied in die Scheide (unvollständiges Eindringen) genügt zum vollendeten objektiven Tatbestand; nicht aber bloße äußere Berührung der Geschlechtsteile.« Auslegung von „vollzieht“: Beginn des Eindringens genügt, äußere Berührung nicht. Wertung `beischlafVollzogen`.
* § 211, OGH **RS0129858** (`ECLI:AT:OGH0002:2015:RS0129858`, 11Os152/14h; 2015-01-13): »Das Tatbild des § 211 Abs 3 StGB wird auch durch den Vollzug des Beischlafs zwischen halbbürtigen Geschwistern erfüllt.« Auslegung bei Abs 3: Auch halbbürtige Geschwister (Eingabe `geschwister`).
* § 211, OGH **RS0095172** (`ECLI:AT:OGH0002:1987:RS0095172`, 14Os150/87; 15Os133/03; 2003-12-04): »Zur Tat verführt hat jener Täter, dessen Einwirkung auf den Willen des Partners notwendig war, um ihn zur Tat, die der Partner nicht gewollt hatte, geneigt zu machen. Als Mittel der Verführung kommen zwar außer Zureden, Hervorkehren des Autoritätsverhältnisses, einleitende Sexualhandlungen und dergleichen auch drohende Äußerungen und selbst Gewalt in Betracht; die beiden letztbezeichneten Mittel dürfen jedoch keinen die Selbstbestimmung in rechtlich relevanter Weise beeinträchtigenden Grad erreichen, weil eine mit solchen Mitteln erfolgte Willensbeugung schon nach dem allgemeinen Sprachgebrauch nicht als Verführung bezeichnet werden kann.« Auslegung von „zur Tat verführt“ (Abs 4; Wertung `zurTatVerfuehrt`).
* § 211, OGH **RS0095144** (`ECLI:AT:OGH0002:1979:RS0095144`, 12Os63/79; 15Os66/93; 14Os4/97; 11Os34/04; 11Os64/04; 15Os125/06f; 11Os173/08p; 12Os128/16i; 2016-12-15): »Tateinheit von § 211 Abs 1 StGB und § 212 StGB möglich; Abs 2 des § 211 StGB konsumiert hingegen § 212 StGB.« Konkurrenz: Abs 2 konsumiert § 212; Tateinheit von Abs 1 und § 212 möglich. Nicht modelliert; zu RS0091123 siehe Spannungen.
* § 211, OGH **RS0091123** (`ECLI:AT:OGH0002:1977:RS0091123`, 11Os176/76; 13Os3/77; 13Os10/77; 12Os93/77; 12Os55/78; 12Os63/79; 10Os48/81; 9Os66/86; 11Os108/89; 15Os66/93; 13Os163/94; 14Os4/97; 15Os49/03; 11Os112/05p; 14Os110/08w; 11Os173/08p; 12Os5/19f; 2019-06-27): »Keine Idealkonkurrenz zwischen § 211 Abs 1 und 2 StGB einerseits und § 212 Abs 1 andererseits. (entgegen 10 Os 9/76 = EvBl 1976/241 S 521).« Konkurrenz (Gegenstück zu RS0095144).
* § 202, OGH **RS0095185** (`ECLI:AT:OGH0002:1983:RS0095185`, 13Os161/82; 16Os66/91; 12Os188/94; 11Os39/04; 14Os116/04; 11Os29/05g; 11Os54/06k; 13Os87/06b; 14Os109/16k; 12Os145/18t; 11Os52/20m; 12Os58/20a; 12Os35/20v; 12Os86/21w; 11Os49/22y; 11Os77/22s; 15Os123/22k; 12Os11/23v; 15Os115/24m; 13Os113/25d; 11Os66/26d; 2026-08-25): »Die Ausnützung des Autoritätsverhältnis setzt ein gezieltes, für den Erfolg kausales Täterverhalten im Sinne eines Einsatzes dieser Autorität voraus; bloße Ausnützung einer sich lediglich im Zusammenhang mit der Stellung des Täters bietenden Gelegenheit reicht nicht, wohl aber ein dem Täter wie dem Opfer bewusster schlüssiger Einsatz des Abhängigkeitsverhältnisses.« Auslegung der Ausnützung bei § 212: gezielter, für den Erfolg ursächlicher Einsatz der Autorität; bloße Gelegenheit genügt nicht (Wertung `ausnuetzung`).
* § 212, OGH **RS0095266** (`ECLI:AT:OGH0002:1995:RS0095266`, 15Os73/95; 11Os39/04; 14Os116/04; 12Os30/16b; 14Os59/16g; 15Os123/22k; 15Os115/24m; 13Os113/25d; 11Os66/26d; 2026-08-25): »Seine Stellung nützt aus, wer seine Autorität einsetzt, damit die geschützte Person die Unzuchtshandlung setzt oder an sich geschehen lässt, also bewirkt, dass das Schutzobjekt gerade wegen seiner Abhängigkeit vom Täter in seinem Willen beeinflusst wird.« Ebenso: Ausnützung, wer seine Autorität einsetzt, damit die Person die Handlung setzt oder an sich geschehen lässt (Wertung `ausnuetzung`).
* § 212, OGH **RS0095270** (`ECLI:AT:OGH0002:1994:RS0095270`, 12Os144/94; 13Os78/03; 14Os52/05h; 13Os97/07z; 13Os182/08a; 15Os166/12v; 13Os97/13h; 15Os28/21p; 15Os97/23p; 15Os37/25t; 12Os29/26w; 2026-04-28): »Beim sexuellen Missbrauch (oder bei der Verleitung) durch einen Elternteil, Wahlelternteil oder Stiefelternteil oder durch den Vormund ist die Ausnützung des Autoritätsverhältnisses kein Tatbestandserfordernis; diesfalls wird - anders als beim übrigen für die Täterschaft nach § 212 StGB in Betracht kommenden Personenkreis - der Missbrauch des Autoritätsverhältnisses als typisch vorausgesetzt.« Bei Elternteil, Wahlelternteil, Stiefelternteil oder Vormund ist die Ausnützung kein Tatbestandserfordernis. Im Modell braucht `Verhaeltnis.verwandtMuendel` (Abs 1 Z 1) keine Ausnützung (`ausnuetzungNoetig`).
* § 212, OGH **RS0095216** (`ECLI:AT:OGH0002:1979:RS0095216`, 12Os20/79; 12Os34/79; 11Os191/80; 14Os81/93; 13Os68/96; 14Os81/99; 11Os90/08g; 13Os18/13s; 14Os12/19z; 15Os78/20i; 15Os46/22m; 11Os84/23x; 15Os78/25x; 2025-09-10): »Für die im § 212 StGB genannte Stellung als Aufsichtsperson oder Erziehungsperson ist weder eine ausdrückliche Vereinbarung noch eine Verpflichtungserklärung nötig; entscheidend ist nur, dass zwischen dem Täter und der minderjährigen Person ein Eltern-Kind ähnliches Verhältnis besteht.« Auslegung von „Erziehung, Ausbildung oder Aufsicht“: ein Eltern-Kind-ähnliches Verhältnis genügt, keine ausdrückliche Vereinbarung (Wertung `verhaeltnisBesteht`).
* § 212, OGH **RS0101075** (`ECLI:AT:OGH0002:1996:RS0101075`, 13Os68/96; 11Os52/20m; 15Os78/25x; 2025-09-10): »Es kommt auf das Bestehen eines faktischen Schutzverhältnisses an; die Beaufsichtigung der Minderjährigen kann sich nicht nur auf Grund ausdrücklicher Erklärungen, sondern auch aus bloß tatsächlichen Verhältnissen und lediglich vorübergehend ergeben.« Ebenso: faktisches Schutzverhältnis, auch nur vorübergehend (Wertung `verhaeltnisBesteht`).
* § 212, OGH **RS0129723** (`ECLI:AT:OGH0002:2014:RS0129723`, 11Os96/14y; 11Os1/15d; 14Os59/16g; 11Os81/21b; 15Os116/21d; 12Os68/23a; 14Os4/24f; 12Os29/26w; 2026-04-28): »Z 2 des § 212 Abs 1 StGB ist materiell subsidiär zu Z 1 leg cit.« Konkurrenz: Abs 1 Z 2 ist materiell subsidiär zu Z 1. Nicht modelliert; das Ergebnis (Rahmen) ist in beiden Fällen gleich.
* § 213, OGH **RS0095364** (`ECLI:AT:OGH0002:1992:RS0095364`, 13Os120/92; 1992-12-15): »"Zuführen" und "Verleiten" sind rechtlich gleichwertige Tatbestandsmerkmale des § 213 Abs 1 StGB.« Auslegung bei § 213 Abs 1: „Zuführen“ und „Verleiten“ sind gleichwertig (Wertung `handlung213`).
* § 213, OGH **RS0095345** (`ECLI:AT:OGH0002:1977:RS0095345`, 9Os183/76; 10Os99/77; 12Os13/79; 9Os55/79; 12Os182/79; 10Os171/82; 11Os102/86; 1986-11-25): »"Zuführen" bedeutet in den §§ 213, 214 StGB und 512 lit b StG die Herbeiführung einer persönlichen Annäherung zwischen den Partnern (dem Schutzobjekt und dem Dritten) zur Ausübung der Unzucht, wobei nur Vermittlerdienste völlig untergeordneter Art (zB Zustellen eines Liebesbriefes), oder eine ebensolche Gewährung bzw Schaffung der Gelegenheit zur Unzucht (zB bloße Überlassung eines Absteigequartiers) ausgenommen bleiben.« Auslegung von „Zuführen“ bei §§ 213, 214: Herbeiführung einer persönlichen Annäherung; untergeordnete Dienste ausgenommen (Wertungen `handlung213`, `annaeherung`).
* § 213, OGH **RS0089361** (`ECLI:AT:OGH0002:1950:RS0089361`, 3Os305/50; 12Os155/63; 12Os127/66; 12Os210/68; 12Os1/70; 12Os50/72 (12Os51/72); 10Os172/72; 1972-11-14): »Zum Tatbestand nach § 132 IV StG (nunmehr § 213 StGB) genügt ein bloßes Dulden und Nichthindern nicht, vielmehr ist eine positive Förderung fremder Unzucht notwendig.« Auslegung bei § 213 (zur Vorläufernorm des StG): Bloßes Dulden und Nichthindern genügt nicht, es braucht positive Förderung (Wertung `handlung213`).
* § 213, OGH **RS0095079** (`ECLI:AT:OGH0002:1991:RS0095079`, 11Os5/91; 1991-02-19): »Bei einer Vergewaltigung (durch Nötigung des eigenen Kindes zum Beischlaf mit einer dritten Person) scheidet eine Tatbeurteilung (auch) wegen Kuppelei nach § 213 StGB aus.« Konkurrenz: Bei Vergewaltigung scheidet § 213 aus. Nicht modelliert.
* § 214, OGH **RS0095368** (`ECLI:AT:OGH0002:1986:RS0095368`, 11Os102/86; 1986-11-25): »Zweck dieser Bestimmung ist nicht die Bekämpfung "unzüchtigen" Verkehrs, sondern die Bewahrung gefährdeter Personen vor Prostitution oder Ausbeutung in einem Anfangsstadium. Schutzobjekt ist demnach die durch Zuführung zur Unzucht zu verkuppelnde Person. Die Tathandlung besteht in einer auf Annäherung an den präsumtiven Unzuchtspartner abzielenden Einwirkung auf das Schutzobjekt.« Auslegung bei § 214: Schutzobjekt ist die durch Zuführung zur Unzucht zu verkuppelnde Person; die Tathandlung ist die auf Annäherung abzielende Einwirkung auf sie (Wertung `annaeherung`).
* § 214, OGH **RS0095367** (`ECLI:AT:OGH0002:1986:RS0095367`, 11Os102/86; 1986-11-25): »Die bloße Werbung für ein Bordell, in dem Prostituierte aus freien Stücken der Prostitution nachgehen, ist nicht tatbestandsmäßig.« Abgrenzung bei § 214: Bloße Werbung für ein Bordell, in dem Prostituierte freiwillig arbeiten, ist nicht tatbestandsmäßig (Wertung `annaeherung`).
* Gelesen und gestrichen (Konkurrenz, Strafzumessung oder Begriffsgeschichte ohne Merkmal des Modells): § 211, RS0091146 (Spezialität zu § 202), RS0095821 (Konkurrenz mit Nötigung zum Beischlaf), RS0095111 (Konkurrenz mit § 206);
  § 212, RS0090958 (Strafzumessung), RS0096677 (frühere Fassung des Begriffs der geschlechtlichen Handlung), RS0120233 (Handlungseinheit), RS0095110 (Konkurrenz mit § 206);
  § 213, RS0089364 (wie RS0089361), RS0089277 (Beihilfe durch Nichthinderung), RS0095330 und RS0095329 (Zuführen zur gewerbsmäßigen Unzucht, § 215; dort eingeordnet).

## Spannungen

**Spannung zwischen Rechtssätzen (Konkurrenz, nicht modelliert):** RS0095144 sagt, Tateinheit von § 211 Abs 1 und § 212 sei möglich, und nur Abs 2 konsumiere § 212; RS0091123 sagt, es gebe keine Idealkonkurrenz zwischen § 211 Abs 1 und 2 und § 212 Abs 1
(„entgegen 10 Os 9/76“). Beide Rechtssätze stehen im RIS; welcher gilt, entscheidet das Modell nicht, weil es keine Konkurrenz prüft.

**Wortlautfragen:**
* § 211 Abs 2 („zum Beischlaf verführt“) ist ein Verführen, Abs 1 ein Vollziehen; nach RS0095106 setzt auch Abs 2 vollzogenen Beischlaf voraus. Das Modell verlangt für alle Absätze die Wertung beischlafVollzogen.
* § 211 Abs 1 und Abs 2 überlappen, wenn der Täter den Nachkommen zum Beischlaf verführt; das Modell wendet den strengeren Rahmen des Abs 2 an (beispiele_211).
* § 211 Abs 4 nimmt nur den „zur Tat Verführten“ unter neunzehn Jahren aus; wer die Tat auf eigene Initiative begeht, bleibt erfasst.
* § 212 Abs 3 verlangt die „Umstände des Abs 1 oder 2“, also ein Verhältnis samt Altersgrenze und Ausnützung; für Abs 3 setzt das Modell dieselben Voraussetzungen wie für Abs 1 und 2 (voraussetzungen212).

## Befunde

* **Strafrahmen der Blutschande (`beispiele_211`):** Abs 1 ein Jahr oder 720 Tagessätze, Abs 2 drei Jahre, Abs 3 (Geschwister) sechs Monate oder 360 Tagessätze; Abs 4 (unter neunzehn und verführt) schließt aus; Grenzfall 18/19 Jahre.
* **Autoritätsverhältnis (`beispiele_212`):** Abs 1 und 2 drei Jahre, Abs 3 ein Jahr oder 720 Tagessätze; Abs 1 nur bei Minderjährigen (Grenzfall 17/18); bei Abs 1 Z 1 ohne, bei Abs 1 Z 2 und Abs 2 mit Ausnützung.
* **Kuppelei und Vermittlung (`beispiele_213`, `beispiele_214`):** § 213 drei Jahre, mit Vermögensvorteil sechs Monate bis fünf Jahre; § 214 Abs 1 bei Unmündigen sechs Monate bis fünf Jahre, Abs 2 bei sonstigen Minderjährigen sechs Monate bis zwei Jahre (Grenzfälle 13/14 und 17/18 Jahre).

**Annahmen:**
* Unbestimmte Begriffe (Ausnützung, Bestehen des Verhältnisses, Beischlaf, Verführen, Zuführen) sind Wertungen mit der Voreinstellung `offen`; das Alter ist eine Tatsache in vollendeten Lebensjahren (unmündig: unter 14, minderjährig: unter 18).
* Vorsatz: § 7 Abs 1 StGB; Wertung `vorsatz`.

## Nicht modelliert

* Konkurrenz (siehe Spannungen), Versuch, Beteiligung, Strafzumessung, Verjährung, Tagessatzhöhe (§ 19), Übergangsrecht.
* Die verwandtschaftsrechtlichen Begriffe selbst (ABGB: Abstammung, Wahlkind, Stiefkind, Mündel); der Aufrufer gibt die Beziehung ein.
* Die Tatbestände der sexuellen Belästigung (§ 218 Abs 1a), auf die § 212 Abs 3 verweist, im Modul der sexuellen Belästigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 211, 212, 213, 214 StGB (Blutschande, Missbrauch eines Autoritätsverhältnisses, Kuppelei), OGH RS0048416, RS0095106, RS0095148, RS0129858, RS0095172, RS0095144, RS0091123, RS0095185 | `beispiele_211`, `beispiele_212`, `ausnuetzung_egal_bei_verwandten`, `beispiele_214`

namespace AustrianLawLean.StGB.Autoritaetsverhaeltnis

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen (`none`: keine Geldstrafe). -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis einer Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt. -/
  | keinTatbestand
  /-- Ein Strafausschluss greift ein: der Täter ist nicht zu bestrafen (gleich, ob der Tatbestand erfüllt wäre). -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; die Qualifikation ist offen, mindestens gilt der angegebene Rahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Strafausschluss ja: nicht zu bestrafen; Tatbestand ja und Ausschluss nein: die Strafe; sonst offen. -/
def entscheide (tatbestand ausschluss : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand, ausschluss with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => strafe
  | _, _ => .offen

/-- Antwort auf „strafbar?“ als Wertung: `ja` bei jeder Strafbarkeit (auch mit offenem Rahmen), `nein` bei keinem Tatbestand und Ausschluss, sonst `offen`. -/
def strafbarW : Ergebnis → Wertung
  | .strafbar _ => ja
  | .strafbarRahmenOffen _ => ja
  | .offen => offen
  | .keinTatbestand => nein
  | .nichtZuBestrafen => nein

/-! ## § 211: Blutschande -/

/-- Verwandtschaft der beteiligten Personen (Tatsache, vom Aufrufer eingegeben; RS0048416). -/
inductive Verwandtschaft where
  /-- Das Opfer ist mit dem Täter in absteigender Linie verwandt (Nachkomme des Täters). -/
  | opferIstNachkomme
  /-- Das Opfer ist mit dem Täter in aufsteigender Linie verwandt (Vorfahre des Täters). -/
  | opferIstVorfahre
  /-- Bruder oder Schwester (auch halbbürtig, RS0129858). -/
  | geschwister
  /-- Keine der genannten Verwandtschaften. -/
  | keine
  /-- Ob eine solche Verwandtschaft besteht, ist nicht geklärt (zivilrechtliche Vermutungen genügen nicht, RS0048416). -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 211. -/
structure Blutschande where
  /-- Verwandtschaft von Täter und Beischlafpartner. -/
  verwandtschaft : Verwandtschaft
  /-- Der Beischlaf wurde vollzogen (Wertung; RS0095106, RS0095148). -/
  beischlafVollzogen : Wertung := .offen
  /-- Der Täter hat den Nachkommen zum Beischlaf verführt (Abs 2; Wertung). -/
  verfuehrtDenNachkommen : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Alter des Täters zur Zeit der Tat in vollendeten Lebensjahren. -/
  taeterAlterJahre : Nat
  /-- Der Täter wurde zur Tat verführt (Abs 4; Wertung; RS0095172). -/
  zurTatVerfuehrt : Wertung := .offen
  deriving Repr

/-- Tatbestand der Absätze 1 bis 3: Beischlaf mit einer Person in gerader Linie oder mit Bruder oder Schwester; ob die Verwandtschaft besteht, ist eine Eingabe.
    @key p211/abs1
    @key p211/abs3 -/
def tatbestand211 (s : Blutschande) : Wertung :=
  match s.verwandtschaft with
  | .opferIstNachkomme => und s.beischlafVollzogen s.vorsatz
  | .opferIstVorfahre => und s.beischlafVollzogen s.vorsatz
  | .geschwister => und s.beischlafVollzogen s.vorsatz
  | .keine => nein
  | .ungeklaert => und offen (und s.beischlafVollzogen s.vorsatz)

/-- Ist der Tatbestand des Abs 2 erfüllt (Beischlaf mit dem verführten Nachkommen)?
    @key p211/abs2 -/
def tatbestand211Abs2 (s : Blutschande) : Wertung :=
  und (ofBool (s.verwandtschaft == .opferIstNachkomme)) (und s.verfuehrtDenNachkommen (und s.beischlafVollzogen s.vorsatz))

/-- Strafdrohung: Abs 1 Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen; Abs 2 (Verführen des Nachkommen) bis zu drei Jahren; Abs 3 (Geschwister) bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen.
    Überlappen Abs 1 und Abs 2, gilt der strengere Abs 2 (Lesart); ist das Verführen offen, bleibt der Rahmen offen.
    @key p211/abs1
    @key p211/abs2
    @key p211/abs3 -/
def strafe211 (s : Blutschande) : Ergebnis :=
  match s.verwandtschaft with
  | .geschwister => .strafbar ⟨0, 6, some 360⟩
  | _ =>
    match tatbestand211Abs2 s with
    | ja => .strafbar ⟨0, 36, none⟩
    | nein => .strafbar ⟨0, 12, some 720⟩
    | offen => .strafbarRahmenOffen ⟨0, 12, some 720⟩

/-- Strafausschluss des Abs 4: Wer zur Zeit der Tat das neunzehnte Lebensjahr noch nicht vollendet hat, ist wegen Blutschande nicht zu bestrafen, wenn er zur Tat verführt worden ist.
    @key p211/abs4 -/
def ausschluss211 (s : Blutschande) : Wertung :=
  und (ofBool (decide (s.taeterAlterJahre < 19))) s.zurTatVerfuehrt

/-- Prüfung von § 211.
    @key p211/abs1 -/
def beurteile211 (s : Blutschande) : Ergebnis :=
  entscheide (tatbestand211 s) (ausschluss211 s) (strafe211 s)

/-- Ein Sachverhalt, in dem Abs 1 voll erfüllt ist (Beispiel): Täter zwanzig Jahre, Vorfahre. -/
def voll211 : Blutschande :=
  { verwandtschaft := .opferIstVorfahre, beischlafVollzogen := .ja, verfuehrtDenNachkommen := .nein, vorsatz := .ja, taeterAlterJahre := 20, zurTatVerfuehrt := .nein }

/-- Befund (§ 211): Abs 1 ein Jahr oder 720 Tagessätze, Abs 2 drei Jahre, Abs 3 sechs Monate oder 360 Tagessätze; Abs 4 unter 19 und verführt (Grenzfall 18/19); Verwandtschaft ungeklärt ergibt `offen`, nicht verwandt `keinTatbestand`. -/
theorem beispiele_211 :
    beurteile211 voll211 = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile211 { voll211 with verwandtschaft := .opferIstNachkomme } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile211 { voll211 with verwandtschaft := .opferIstNachkomme, verfuehrtDenNachkommen := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile211 { voll211 with verwandtschaft := .opferIstNachkomme, verfuehrtDenNachkommen := .offen } = .strafbarRahmenOffen ⟨0, 12, some 720⟩ ∧
    beurteile211 { voll211 with verwandtschaft := .opferIstVorfahre, verfuehrtDenNachkommen := .ja } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile211 { voll211 with verwandtschaft := .geschwister } = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile211 { voll211 with verwandtschaft := .keine } = .keinTatbestand ∧
    beurteile211 { voll211 with verwandtschaft := .ungeklaert } = .offen ∧
    beurteile211 { voll211 with verwandtschaft := .ungeklaert, vorsatz := .nein } = .keinTatbestand ∧
    beurteile211 { voll211 with beischlafVollzogen := .nein } = .keinTatbestand ∧
    beurteile211 { voll211 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile211 { voll211 with beischlafVollzogen := .offen } = .offen ∧
    beurteile211 { voll211 with taeterAlterJahre := 18, zurTatVerfuehrt := .ja } = .nichtZuBestrafen ∧
    beurteile211 { voll211 with taeterAlterJahre := 19, zurTatVerfuehrt := .ja } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile211 { voll211 with taeterAlterJahre := 18, zurTatVerfuehrt := .nein } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile211 { voll211 with taeterAlterJahre := 18, zurTatVerfuehrt := .ja, vorsatz := .offen } = .nichtZuBestrafen ∧
    beurteile211 { voll211 with taeterAlterJahre := 18, zurTatVerfuehrt := .offen } = .offen ∧
    beurteile211 { voll211 with taeterAlterJahre := 18, zurTatVerfuehrt := .ja, verwandtschaft := .geschwister } = .nichtZuBestrafen := by
  decide

/-! ## § 212 und § 213: Autoritätsverhältnis und Kuppelei -/

/-- Art des Verhältnisses nach § 212 (Eingabe). -/
inductive Verhaeltnis where
  /-- Abs 1 Z 1: Nachkomme, Wahlkind, Stiefkind oder Mündel (minderjährig). -/
  | verwandtMuendel
  /-- Abs 1 Z 2: der Erziehung, Ausbildung oder Aufsicht des Täters unterstehende minderjährige Person. -/
  | erziehungAufsicht
  /-- Abs 2 Z 1: Angehöriger eines gesetzlich geregelten Gesundheitsberufes oder Seelsorger mit einer berufsmäßig betreuten Person. -/
  | gesundheitsberufSeelsorger
  /-- Abs 2 Z 2: Angestellter einer Erziehungsanstalt mit einer in der Anstalt betreuten Person. -/
  | erziehungsanstalt
  /-- Abs 2 Z 3: Beamter mit einer seiner amtlichen Obhut anvertrauten Person. -/
  | beamter
  /-- Keines dieser Verhältnisse. -/
  | keines
  deriving DecidableEq, Repr

/-- Art der Tat nach § 212. -/
inductive Tat212 where
  /-- Geschlechtliche Handlung vornehmen oder vornehmen lassen oder dazu verleiten (Abs 1 und 2). -/
  | geschlechtlicheHandlung
  /-- Sexuelle Belästigung nach § 218 Abs 1a unter den Umständen des Abs 1 oder 2 (Abs 3). -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Braucht das Verhältnis die Ausnützung der Stellung? Nicht bei Abs 1 Z 1 (RS0095270), sonst ja (Abs 1 Z 2 und Abs 2: „unter Ausnützung seiner Stellung“). -/
def ausnuetzungNoetig (v : Verhaeltnis) : Bool :=
  match v with
  | .verwandtMuendel => false
  | _ => true

/-- Voraussetzungen des § 212 Abs 1 und 2 (und damit der „Umstände des Abs 1 oder 2“): Verhältnis besteht, bei Abs 1 minderjährig (unter 18), bei den Ausnützungsfällen die Ausnützung.
    @key p212/abs1/satz1
    @key p212/abs1/z1
    @key p212/abs1/z2
    @key p212/abs2/satz1
    @key p212/abs2/z1
    @key p212/abs2/z2
    @key p212/abs2/z3 -/
def voraussetzungen212 (v : Verhaeltnis) (besteht ausnuetzung : Wertung) (opferAlterJahre : Nat) : Wertung :=
  match v with
  | .keines => nein
  | .verwandtMuendel => und besteht (ofBool (decide (opferAlterJahre < 18)))
  | .erziehungAufsicht => und (und besteht (ofBool (decide (opferAlterJahre < 18)))) ausnuetzung
  | .gesundheitsberufSeelsorger => und besteht ausnuetzung
  | .erziehungsanstalt => und besteht ausnuetzung
  | .beamter => und besteht ausnuetzung

/-- Sachverhalt zu § 212. -/
structure Missbrauch where
  /-- Art des Verhältnisses. -/
  verhaeltnis : Verhaeltnis
  /-- Das Verhältnis besteht tatsächlich (Wertung; RS0095216, RS0101075). -/
  verhaeltnisBesteht : Wertung := .offen
  /-- Alter der Person in vollendeten Lebensjahren. -/
  opferAlterJahre : Nat
  /-- Art der Tat. -/
  tat : Tat212
  /-- Die Tathandlung (geschlechtliche Handlung beziehungsweise intensive Berührung) ist verwirklicht (Wertung). -/
  handlung : Wertung := .offen
  /-- Der Täter nützt seine Stellung aus (Wertung; RS0095185, RS0095266). -/
  ausnuetzung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Tatbestand des § 212 (Abs 1 und 2 geschlechtliche Handlung, Abs 3 sexuelle Belästigung).
    @key p212/abs1/s1
    @key p212/abs2/s1
    @key p212/abs3 -/
def tatbestand212 (s : Missbrauch) : Wertung :=
  und (voraussetzungen212 s.verhaeltnis s.verhaeltnisBesteht s.ausnuetzung s.opferAlterJahre) (und s.handlung s.vorsatz)

/-- Strafdrohung: Abs 1 und 2 bis zu drei Jahren; Abs 3 (Belästigung) bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen.
    @key p212/abs1/s1
    @key p212/abs2/s1
    @key p212/abs3 -/
def beurteile212 (s : Missbrauch) : Ergebnis :=
  entscheide (tatbestand212 s) nein
    (match s.tat with
     | .geschlechtlicheHandlung => .strafbar ⟨0, 36, none⟩
     | .belaestigung => .strafbar ⟨0, 12, some 720⟩)

/-- Ein Sachverhalt, in dem § 212 Abs 1 Z 2 voll erfüllt ist: Erziehungsperson, siebzehnjährig (Beispiel). -/
def voll212 : Missbrauch :=
  { verhaeltnis := .erziehungAufsicht, verhaeltnisBesteht := .ja, opferAlterJahre := 17, tat := .geschlechtlicheHandlung, handlung := .ja, ausnuetzung := .ja, vorsatz := .ja }

/-- Befund (§ 212): drei Jahre (Abs 1 und 2), ein Jahr oder 720 Tagessätze (Abs 3); Abs 1 nur bei Minderjährigen (Grenzfall 17/18), Abs 2 ohne Altersgrenze; bei Abs 1 Z 1 ohne Ausnützung, sonst nur mit. -/
theorem beispiele_212 :
    beurteile212 voll212 = .strafbar ⟨0, 36, none⟩ ∧
    beurteile212 { voll212 with opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile212 { voll212 with ausnuetzung := .nein } = .keinTatbestand ∧
    beurteile212 { voll212 with verhaeltnis := .verwandtMuendel, ausnuetzung := .nein } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile212 { voll212 with verhaeltnis := .verwandtMuendel, opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile212 { voll212 with verhaeltnis := .gesundheitsberufSeelsorger, opferAlterJahre := 40 } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile212 { voll212 with verhaeltnis := .erziehungsanstalt, opferAlterJahre := 40 } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile212 { voll212 with verhaeltnis := .beamter, opferAlterJahre := 40 } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile212 { voll212 with verhaeltnis := .beamter, opferAlterJahre := 40, ausnuetzung := .nein } = .keinTatbestand ∧
    beurteile212 { voll212 with verhaeltnis := .keines } = .keinTatbestand ∧
    beurteile212 { voll212 with verhaeltnisBesteht := .nein } = .keinTatbestand ∧
    beurteile212 { voll212 with tat := .belaestigung } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile212 { voll212 with handlung := .nein } = .keinTatbestand ∧
    beurteile212 { voll212 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile212 { voll212 with ausnuetzung := .offen } = .offen ∧
    beurteile212 { voll212 with verhaeltnis := .verwandtMuendel, ausnuetzung := .offen } = .strafbar ⟨0, 36, none⟩ := by
  decide

/-- **Satz (RS0095270):** Bei Abs 1 Z 1 ist die Ausnützung ohne Bedeutung: das Ergebnis hängt von ihr nicht ab. -/
theorem ausnuetzung_egal_bei_verwandten (s : Missbrauch) (h : s.verhaeltnis = .verwandtMuendel) (a b : Wertung) :
    beurteile212 { s with ausnuetzung := a } = beurteile212 { s with ausnuetzung := b } := by
  simp [beurteile212, tatbestand212, voraussetzungen212, h]

/-- Nicht-Leerheit von `ausnuetzung_egal_bei_verwandten` und Gegenprobe: Bei Abs 1 Z 2 hängt das Ergebnis von der Ausnützung ab. -/
example :
    beurteile212 { voll212 with verhaeltnis := .verwandtMuendel, ausnuetzung := .ja } = beurteile212 { voll212 with verhaeltnis := .verwandtMuendel, ausnuetzung := .nein } ∧
    beurteile212 { voll212 with ausnuetzung := .ja } ≠ beurteile212 { voll212 with ausnuetzung := .nein } := by
  decide

/-- Sachverhalt zu § 213. -/
structure Kuppelei where
  /-- Art des Verhältnisses nach § 212 („in einem der im § 212 bezeichneten Verhältnisse“). -/
  verhaeltnis : Verhaeltnis
  /-- Das Verhältnis besteht tatsächlich (Wertung). -/
  verhaeltnisBesteht : Wertung := .offen
  /-- Alter der Person in vollendeten Lebensjahren. -/
  opferAlterJahre : Nat
  /-- Die Ausnützung nach § 212 liegt vor („unter den dort genannten Voraussetzungen“; Wertung). -/
  ausnuetzung : Wertung := .offen
  /-- Der Täter verleitet die Person zu einer geschlechtlichen Handlung mit einer anderen Person oder führt die persönliche Annäherung herbei (Wertung; RS0095364, RS0095345, RS0089361). -/
  handlung213 : Wertung := .offen
  /-- Der Täter handelt, um sich oder einem anderen einen Vermögensvorteil zu verschaffen (Abs 2; Wertung). -/
  vermoegensvorteilAbsicht : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Tatbestand des § 213 Abs 1: Verhältnis und Voraussetzungen des § 212, Verleiten oder Zuführen.
    @key p213/abs1 -/
def tatbestand213 (s : Kuppelei) : Wertung :=
  und (voraussetzungen212 s.verhaeltnis s.verhaeltnisBesteht s.ausnuetzung s.opferAlterJahre) (und s.handlung213 s.vorsatz)

/-- Prüfung von § 213: Freiheitsstrafe bis zu drei Jahren (Abs 1); mit Vermögensvorteilsabsicht sechs Monate bis fünf Jahre (Abs 2); offene Absicht lässt den Rahmen offen.
    @key p213/abs1
    @key p213/abs2 -/
def beurteile213 (s : Kuppelei) : Ergebnis :=
  entscheide (tatbestand213 s) nein
    (match s.vermoegensvorteilAbsicht with
     | ja => .strafbar ⟨6, 60, none⟩
     | nein => .strafbar ⟨0, 36, none⟩
     | offen => .strafbarRahmenOffen ⟨0, 36, none⟩)

/-- Ein Sachverhalt, in dem § 213 Abs 1 voll erfüllt ist (Beispiel). -/
def voll213 : Kuppelei :=
  { verhaeltnis := .erziehungAufsicht, verhaeltnisBesteht := .ja, opferAlterJahre := 17, ausnuetzung := .ja, handlung213 := .ja,
    vermoegensvorteilAbsicht := .nein, vorsatz := .ja }

/-- Befund (§ 213): drei Jahre, mit Vermögensvorteil sechs Monate bis fünf Jahre; Voraussetzungen wie § 212 (Grenzfall 17/18); ohne Verleiten oder Vorsatz kein Tatbestand. -/
theorem beispiele_213 :
    beurteile213 voll213 = .strafbar ⟨0, 36, none⟩ ∧
    beurteile213 { voll213 with vermoegensvorteilAbsicht := .ja } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile213 { voll213 with vermoegensvorteilAbsicht := .offen } = .strafbarRahmenOffen ⟨0, 36, none⟩ ∧
    beurteile213 { voll213 with opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile213 { voll213 with verhaeltnis := .keines } = .keinTatbestand ∧
    beurteile213 { voll213 with ausnuetzung := .nein } = .keinTatbestand ∧
    beurteile213 { voll213 with handlung213 := .nein } = .keinTatbestand ∧
    beurteile213 { voll213 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile213 { voll213 with handlung213 := .offen } = .offen := by
  decide

/-! ## § 214: Entgeltliche Vermittlung von Sexualkontakten mit Minderjährigen -/

/-- Sachverhalt zu § 214. -/
structure Vermittlung where
  /-- Alter der Person in vollendeten Lebensjahren. -/
  opferAlterJahre : Nat
  /-- Der Täter führt die persönliche Annäherung der Person mit einer anderen zur Vornahme einer geschlechtlichen Handlung herbei (Wertung; RS0095345, RS0095368). -/
  annaeherung : Wertung := .offen
  /-- Der Täter handelt, um sich oder einem anderen einen Vermögensvorteil zu verschaffen (Wertung). -/
  vermoegensvorteilAbsicht : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Tatbestand des § 214: minderjährige Person (unter 18), Annäherung, Vermögensvorteilsabsicht, Vorsatz.
    @key p214/abs1
    @key p214/abs2 -/
def tatbestand214 (s : Vermittlung) : Wertung :=
  und (ofBool (decide (s.opferAlterJahre < 18))) (und (und s.annaeherung s.vermoegensvorteilAbsicht) s.vorsatz)

/-- Prüfung von § 214: bei einer unmündigen Person (unter 14) sechs Monate bis fünf Jahre (Abs 1), sonst („außer dem Fall des Abs 1“) sechs Monate bis zwei Jahre (Abs 2).
    @key p214/abs1
    @key p214/abs2 -/
def beurteile214 (s : Vermittlung) : Ergebnis :=
  entscheide (tatbestand214 s) nein (if s.opferAlterJahre < 14 then .strafbar ⟨6, 60, none⟩ else .strafbar ⟨6, 24, none⟩)

/-- Ein Sachverhalt, in dem § 214 Abs 1 voll erfüllt ist: dreizehnjährig (Beispiel). -/
def voll214 : Vermittlung :=
  { opferAlterJahre := 13, annaeherung := .ja, vermoegensvorteilAbsicht := .ja, vorsatz := .ja }

/-- Befund (§ 214): unter 14 Jahren sechs Monate bis fünf Jahre, von 14 bis 17 Jahren sechs Monate bis zwei Jahre, ab 18 kein Tatbestand; Grenzfälle beidseitig. -/
theorem beispiele_214 :
    beurteile214 voll214 = .strafbar ⟨6, 60, none⟩ ∧
    beurteile214 { voll214 with opferAlterJahre := 0 } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile214 { voll214 with opferAlterJahre := 14 } = .strafbar ⟨6, 24, none⟩ ∧
    beurteile214 { voll214 with opferAlterJahre := 17 } = .strafbar ⟨6, 24, none⟩ ∧
    beurteile214 { voll214 with opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile214 { voll214 with annaeherung := .nein } = .keinTatbestand ∧
    beurteile214 { voll214 with vermoegensvorteilAbsicht := .nein } = .keinTatbestand ∧
    beurteile214 { voll214 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile214 { voll214 with vermoegensvorteilAbsicht := .offen } = .offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`): jede Form der Strafbarkeit ist `ja`, fehlender Tatbestand und Strafausschluss sind `nein`, offen bleibt offen. -/
theorem strafbarW_ausgaenge :
    strafbarW (.keinTatbestand) = nein ∧
    strafbarW (.nichtZuBestrafen) = nein ∧
    strafbarW (.strafbar ⟨0, 12, none⟩) = ja ∧
    strafbarW (.strafbarRahmenOffen ⟨0, 12, none⟩) = ja ∧
    strafbarW .offen = offen := by
  decide

/-- Befund (Verknüpfungen): Beischlaf und Vorsatz sind beide nötig (Abs 1 und 3); Abs 2 verlangt zusätzlich das Verführen; die Stellung muss bei den Ausnützungsfällen tatsächlich bestehen und ausgenützt werden. -/
theorem verknuepfungen_211_212 :
    beurteile211 { voll211 with verwandtschaft := .opferIstNachkomme, beischlafVollzogen := .nein } = .keinTatbestand ∧
    beurteile211 { voll211 with verwandtschaft := .opferIstNachkomme, vorsatz := .nein } = .keinTatbestand ∧
    beurteile211 { voll211 with verwandtschaft := .geschwister, beischlafVollzogen := .nein } = .keinTatbestand ∧
    beurteile211 { voll211 with verwandtschaft := .geschwister, vorsatz := .nein } = .keinTatbestand ∧
    tatbestand211Abs2 { voll211 with verwandtschaft := .opferIstNachkomme, verfuehrtDenNachkommen := .ja } = ja ∧
    tatbestand211Abs2 { voll211 with verwandtschaft := .opferIstNachkomme, verfuehrtDenNachkommen := .ja, beischlafVollzogen := .nein } = nein ∧
    tatbestand211Abs2 { voll211 with verwandtschaft := .opferIstNachkomme, verfuehrtDenNachkommen := .ja, vorsatz := .nein } = nein ∧
    tatbestand211Abs2 { voll211 with verwandtschaft := .opferIstNachkomme, verfuehrtDenNachkommen := .nein } = nein ∧
    tatbestand211Abs2 { voll211 with verwandtschaft := .geschwister, verfuehrtDenNachkommen := .ja } = nein ∧
    ausnuetzungNoetig .verwandtMuendel = false ∧ ausnuetzungNoetig .erziehungAufsicht = true ∧
    ausnuetzungNoetig .gesundheitsberufSeelsorger = true ∧ ausnuetzungNoetig .erziehungsanstalt = true ∧
    ausnuetzungNoetig .beamter = true ∧
    voraussetzungen212 .gesundheitsberufSeelsorger .ja .ja 30 = ja ∧
    voraussetzungen212 .gesundheitsberufSeelsorger .ja .nein 30 = nein ∧
    voraussetzungen212 .gesundheitsberufSeelsorger .nein .ja 30 = nein ∧
    voraussetzungen212 .erziehungsanstalt .ja .ja 30 = ja ∧
    voraussetzungen212 .erziehungsanstalt .ja .nein 30 = nein ∧
    voraussetzungen212 .erziehungsanstalt .nein .ja 30 = nein ∧
    voraussetzungen212 .beamter .ja .nein 30 = nein ∧
    voraussetzungen212 .beamter .nein .ja 30 = nein := by
  decide

end AustrianLawLean.StGB.Autoritaetsverhaeltnis
