import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.Grundlagen.Datum

/-!
# Beharrliche Verfolgung, fortgesetzte Gewaltausübung und fortdauernde Belästigung (§§ 107a, 107b, 107c StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 107a (`NOR40217853`), § 107b (`NOR40217854`), § 107c (`NOR40229319`).

Die drei Paragraphen erfassen Taten, die erst durch ihre Dauer strafbar werden oder strenger bestraft werden: Verfolgen (§ 107a), Gewalt (§ 107b) und Belästigung im Netz (§ 107c). Das Modell trennt den
**Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung, die Handlungskataloge als Listen von Einträgen mit je einer Wertung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen) und rechnet die Jahresgrenzen
(Tatzeitraum übersteigt ein Jahr) mit Kalenderdaten (`Grundlagen.Datum`) aus. Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser
Rahmen ist anzuwenden.

Zitate:
* **§ 107a Abs 1 StGB:** „Wer eine Person widerrechtlich beharrlich verfolgt (Abs. 2), ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 107a Abs 2 StGB:** „Beharrlich verfolgt eine Person, wer in einer Weise, die geeignet ist, sie in ihrer Lebensführung unzumutbar zu beeinträchtigen, eine längere Zeit hindurch fortgesetzt 1. ihre räumliche Nähe aufsucht, 2. im Wege einer Telekommunikation oder unter Verwendung eines sonstigen Kommunikationsmittels oder über Dritte Kontakt zu ihr herstellt, 3. unter Verwendung ihrer personenbezogenen Daten Waren oder Dienstleistungen für sie bestellt, 4. unter Verwendung ihrer personenbezogenen Daten Dritte veranlasst, mit ihr Kontakt aufzunehmen oder 5. Tatsachen oder Bildaufnahmen des höchstpersönlichen Lebensbereiches dieser Person ohne deren Zustimmung veröffentlicht.“
* **§ 107a Abs 3 StGB:** „Übersteigt der Tatzeitraum nach Abs. 1 ein Jahr oder hat die Tat den Selbstmord oder einen Selbstmordversuch der im Sinn des Abs. 2 verfolgten Person zur Folge, so ist der Täter mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 107b Abs 1 StGB:** „Wer gegen eine andere Person eine längere Zeit hindurch fortgesetzt Gewalt ausübt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 107b Abs 2 StGB:** „Gewalt im Sinne von Abs. 1 übt aus, wer eine andere Person am Körper misshandelt oder vorsätzliche mit Strafe bedrohte Handlungen gegen Leib und Leben oder gegen die Freiheit mit Ausnahme der strafbaren Handlungen nach §§ 107a, 108 und 110 begeht.“
* **§ 107b Abs 3 StGB:** „Mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren ist zu bestrafen, wer durch die Tat eine umfassende Kontrolle des Verhaltens der verletzten Person herstellt oder eine erhebliche Einschränkung der autonomen Lebensführung der verletzten Person bewirkt.“
* **§ 107b Abs 3a StGB:** „Mit Freiheitsstrafe von einem bis zu zehn Jahren ist zu bestrafen, wer 1. die Tat gegen eine unmündige oder wegen Gebrechlichkeit, Krankheit oder einer geistigen Behinderung wehrlose Person begeht, 2. eine Tat nach Abs. 3 auf qualvolle Weise begeht oder 3. im Rahmen einer fortgesetzten Gewaltausübung nach Abs. 3 wiederholt Straftaten gegen die sexuelle Selbstbestimmung und Integrität begeht.“
* **§ 107b Abs 4 StGB:** „Hat eine Tat nach Abs. 3 oder Abs. 3a Z 1 eine Körperverletzung mit schweren Dauerfolgen (§ 85) zur Folge oder wird die Gewalt nach Abs. 3 oder Abs. 3a Z 1 länger als ein Jahr ausgeübt, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie aber den Tod der verletzten Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 107b Abs 5 StGB:** „Der Täter ist nicht nach den vorstehenden Bestimmungen zu bestrafen, wenn die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist.“
* **§ 107c Abs 1 StGB:** „Wer im Wege einer Telekommunikation oder unter Verwendung eines Computersystems in einer Weise, die geeignet ist, eine Person in ihrer Lebensführung unzumutbar zu beeinträchtigen, 1. eine strafbare Handlung gegen die Ehre einer Person für eine größere Zahl von Menschen für eine längere Zeit wahrnehmbar begeht oder 2. eine Tatsache oder Bildaufnahme des höchstpersönlichen Lebensbereiches einer Person ohne deren Zustimmung für eine größere Zahl von Menschen für eine längere Zeit wahrnehmbar macht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 107c Abs 2 StGB:** „Hat die Tat den Selbstmord oder einen Selbstmordversuch der im Sinn des Abs. 1 verletzten Person zur Folge, begeht der Täter innerhalb eines ein Jahr übersteigenden Zeitraums fortgesetzt gegen die verletzte Person gerichtete Tathandlungen im Sinne des Abs. 1 oder übersteigt die Dauer der Wahrnehmbarkeit nach Abs. 1 ein Jahr, so ist der Täter mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 107a (4 Treffer, alle gelesen), § 107b (13 Treffer, 10 gelesen), § 107c (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 107a, OGH RS0130054** (`ECLI:AT:OGH0002:2015:RS0130054`, 13Os43/14v; 15Os197/15g; 14Os76/18k; …; 2025-06-03): »Entscheidendes Kriterium für die Beurteilung der „Beharrlichkeit“ ist die Belastung für das Opfer. Diese hängt ‑ neben Art und Schwere der einzelnen Stalking‑Handlungen ‑ von deren Anzahl, Dauer und den dazwischen liegenden Zeitabständen ab. Maßgebend ist die Gesamtbetrachtung dieser Parameter, womit eine besonders starke Ausprägung eines davon unter dem Aspekt der Subsumtion eine Reduktion des Gewichts der andern zulässt.« Das trägt die Wertung `beharrlich` (Gesamtbetrachtung von Art, Schwere, Anzahl, Dauer und Zeitabständen; eine starke Ausprägung eines Parameters darf die anderen zurücktreten lassen). Das Modell entscheidet sie nicht.
* **§ 107a, OGH RS0129915** (`ECLI:AT:OGH0002:2015:RS0129915`, 14Os139/14v; 2015-01-20): »jede vom Willen des Täters getragene, unmittelbare physische und für das Opfer wahrnehmbare Kontaktaufnahme« Das ist die Auslegung von Abs 2 Z 1 (Listenwert `naehe`); ob der Täter an der Tatörtlichkeit rechtmäßig ist, bleibt ohne Einfluss.
* **§ 107a, § 107b, OGH RS0132824** (`ECLI:AT:OGH0002:2019:RS0132824`, 12Os93/19x; 15Os21/20g; 13Os129/21a; …; 2026-10-20): »Die Eignung der Gewalthandlungen, die Lebensführungsfreiheit des Opfers gravierend zu beeinträchtigen, ist eine Rechtsfrage.« Das trägt, dass die Eignung (`eignungLebensfuehrung`, § 107a Abs 2; `eignung107b`, § 107b) eine Wertung des Aufrufers ist; der Rechtssatz nennt sie eine Rechtsfrage und spricht von Gewalthandlungen und gravierender Beeinträchtigung.
* **§ 107b, OGH RS0143807** (`ECLI:AT:OGH0002:2026:RS0143807`, 12Os39/26s; 2026-08-05): »Ein rechtsrichtiger Schuldspruch nach § 107b Abs 1 StGB erfordert Feststellungen auch zum subjektiven Tatbestand der in § 107b Abs 2 StGB genannten Anknüpfungsdelikte und – sofern der Täter Gewalt ausübte, indem er das Opfer am Körper misshandelte (§ 107b Abs 2 erster Fall StGB) – zum Vorsatz in Bezug auf dieses Tatbildmerkmal.« Das trägt `vorsatz` einschließlich des Vorsatzes zu den Anknüpfungsdelikten des Abs 2.
* **§ 107b, OGH RS0127377** (`ECLI:AT:OGH0002:2011:RS0127377`, 13Os143/11w; 12Os102/12k; 14Os88/13t; …; 2026-08-05): »Bei der Beurteilung der Tatbestandsmäßigkeit nach § 107b StGB ist stets eine einzelfallbezogene Gesamtbetrachtung der Faktoren Dauer, Dichte und Intensität der Gewaltausübung vorzunehmen, womit eine besonders starke Ausprägung eines dieser Faktoren unter dem Aspekt der Subsumtion eine Reduktion des Gewichts der beiden übrigen Faktoren zulässt.« Das trägt die Wertung `laengereZeitFortgesetzt` (Dauer, Dichte, Intensität; keine feste Grenze).
* **§ 107b, OGH RS0127378** (`ECLI:AT:OGH0002:2011:RS0127378`, 13Os143/11w; 11Os99/18w; 12Os83/19a; …; 2026-02-25): »Das fristauslösende Ereignis ist nach dem Wortlaut des § 107b Abs 4 zweiter Satz StGB der erste nach § 107b Abs 1 und Abs 3 StGB tatbestandsmäßige Aggressionsakt.« Das trägt, dass die Jahresfrist mit dem ersten tatbestandsmäßigen Aggressionsakt beginnt (Feld `beginnErsterAkt`). Der Rechtssatz zählt nach der Fassung vor der heutigen Gliederung (siehe Spannungen).
* **§ 107b, OGH RS0132318** (`ECLI:AT:OGH0002:2018:RS0132318`, 11Os99/18w; 11Os125/19w; 11Os14/24d; 2024-04-23): »Die Verwirklichung des Qualifikationstatbestands des § 107b Abs 4 zweiter Fall StGB ist - ähnlich wie beim Grundtatbestand des § 107b Abs 1 StGB - anhand (nicht schematischer, sondern) einzelfallbezogener Betrachtung der Faktoren Art, Intensität und Anzahl der Angriffe zu beurteilen. Dabei können - wie vom Gesetzeswortlaut (arg "wiederholt") vorgegeben - schon zwei (im Rahmen einer fortgesetzten Gewaltausübung nach § 107b Abs 3 StGB begangene) Straftaten gegen die sexuelle Integrität und Selbstbestimmung diese Qualifikation begründen, wenn sie von entsprechender Art und Intensität sind.« Das ist die Auslegung der Wiederholung bei der Qualifikation für Straftaten gegen die sexuelle Integrität (heute Abs 3a Z 3; siehe Spannungen): Das Modell führt sie als Wertung `wiederholtSexualdelikte`.
* **§ 107b, OGH RS0129716** (`ECLI:AT:OGH0002:2014:RS0129716`, 12Os72/14a; 12Os138/14g (12Os139/14d); 13Os14/18k; …; 2026-08-05): »Bei der als Dauerdelikt mit tatbestandlicher Handlungseinheit konzipierten Bestimmung des § 107b StGB wird durch die ‑ ohne größere zeitliche Unterbrechung ‑ fortgesetzten tatbestandlichen Vorgangsweisen im Sinn des § 107b Abs 2 StGB lediglich eine strafbare Handlung verwirklicht (Zusammenfassung mehrerer Taten ähnlich dem § 29 StGB). Dies gilt auch bei Tathandlungen gegenüber einem zunächst unmündigen Opfer, welche vom Täter nach Erreichen der Mündigkeit des betroffenen Kindes fortgeführt werden. Für die Verwirklichung der Qualifikation nach § 107b Abs 3 Z 1 erster Fall StGB ist dabei allerdings maßgeblich, dass die mehrfachen tatbestandlichen Handlungen iSd § 107b Abs 2 StGB bereits vor Erreichen des 14. Lebensjahres des Opfers einer fortgesetzten, also längere Zeit andauernden Gewaltausübung entsprechen. Genügen die wiederholten Tathandlungen (auch unter Berücksichtigung der gebotenen Gesamtbetrachtung von Dauer, Dichte und Intensität der Gewaltausübung) gegenüber dem unmündigen Opfer (noch) nicht dem Erfordernis einer fortgesetzten Gewaltausübung, dann erfüllt der nach dem 14. Geburtstag des Opfers weiterhin Gewaltakte setzende Täter ab Erreichen des zeitlichen Kriteriums zwar den Grundtatbestand des § 107b Abs 1 StGB, nicht aber die Qualifikation nach § 107b Abs 3 Z 1 erster Fall StGB.« Das ist die Auslegung der Dauerdelikt-Struktur und der Qualifikation bei unmündigen Opfern (heute Abs 3a Z 1; siehe Spannungen). Das Zählen der Taten als eine Handlung ist Konkurrenzrecht und nicht modelliert; für Abs 3a Z 1 trägt es, dass die fortgesetzte Gewalt schon gegen das unmündige Opfer vorliegen muss (Wertung `laengereZeitFortgesetzt`).
* **§ 107b, OGH RS0153234** (`ECLI:AT:OGH0002:2026:RS0153234`, 11Os115/26k; 2026-11-17): »Setzt der Täter die zunächst § 107b Abs 3a Z 1 StGB erfüllenden Gewaltanwendungen gegenüber seinem Kind nach der Vollendung dessen 14. Lebensjahres – nunmehr § 107b Abs 3 StGB erfüllend – fort, treten diese beiden Qualifikationen zueinander in echte Konkurrenz.« Konkurrenz der beiden Qualifikationen (Abs 3a Z 1 und Abs 3), nicht modelliert.
* **§ 107b, OGH RS0128942** (`ECLI:AT:OGH0002:2013:RS0128942`, 14Os88/13t; 12Os138/14g (12Os139/14d); 13Os148/15m; …; 2026-07-15): »Anknüpfungsdelikte, die nicht von der Subsidiaritätsklausel des § 107b Abs 5 StGB umfasst sind, werden ihrerseits grundsätzlich vom jeweiligen Tatbestand des § 107b StGB verdrängt (Spezialität), es sei denn, der Täter setzt ‑ neben den von § 107b StGB umfassten ‑ weitere Taten, die zwar einem der in § 107b Abs 2 zweiter Fall StGB bezeichneten Anknüpfungstatbestände zu unterstellen sind, handelt dabei aber nicht mit dem ‑ § 107b Abs 1 StGB entsprechenden ‑ Vorsatz, längere Zeit hindurch fortgesetzt Gewalt auszuüben. Nur diesfalls konkurriert der jeweils verwirklichte Tatbestand echt mit § 107b StGB.« Konkurrenz mit den Anknüpfungsdelikten, nicht modelliert.
* **§ 107b, OGH RS0143797** (`ECLI:AT:OGH0002:2026:RS0143797`, 14Os21/26h; 2026-07-28): »Die Qualifikation nach § 107b Abs 4 erster Fall StGB stellt im Verhältnis zum zweiten Fall einen kumulativen Mischtatbestand dar.« Auslegung der Fälle der Qualifikation des Abs 4; das Verhältnis der beiden im Rechtssatz genannten Fälle ist nicht modelliert (die Zählung des Rechtssatzes ist der heutigen Gliederung nicht eindeutig zuzuordnen).

Gestrichen: RS0121889 (zu § 107a; betrifft einen Unterlassungsanspruch nach § 382g EO, also das Zivilverfahren) und RS0128941 (zu § 107b; betrifft die Verletzung der Unterhaltspflicht) tragen nichts zu diesen Tatbeständen bei.

## Spannungen

* **Die Rechtssätze zu § 107b zählen nach einer anderen Gliederung als der heutige Wortlaut.** RS0129716 spricht von § 107b Abs 3 Z 1 erster Fall, RS0127378 von Abs 4 zweiter Satz, RS0132318 von Abs 4 zweiter Fall; der heutige Text kennt Abs 3a Z 1 bis 3 und einen Abs 4 ohne Satzteilung. Das Modell ordnet die Aussagen nach ihrem Inhalt zu (Z 1: unmündig oder wehrlos, Z 3: wiederholte Straftaten gegen die sexuelle Integrität, Fristbeginn beim ersten Aggressionsakt); eine Entscheidung dazu ist nicht gelesen.
* **Was „ein Jahr übersteigen“ heißt:** Der Wortlaut des § 107a Abs 3, des § 107b Abs 4 und des § 107c Abs 2 nennt keine Berechnung. Das Modell liest: Der Zeitraum übersteigt ein Jahr (`ja`), wenn das Ende nach dem Tag liegt, der ein Jahr nach dem Beginn liegt (`uebersteigtEinJahr`, mit der Klemmregel des 29. Februar), und nicht (`nein`), wenn es davor liegt. Fällt das Ende genau auf diesen Jahrestag, ist das Ergebnis `offen`, denn ob der letzte Tag mitzählt, sagt der Wortlaut nicht; die Stufe ist dann `rahmenOffen`.
* **Abs 4 und die Ziffern 2 und 3 von Abs 3a:** Abs 4 nennt „eine Tat nach Abs. 3 oder Abs. 3a Z 1“; ein Erfolg nach der Ziffer 2 oder 3 (qualvolle Weise, wiederholte Straftaten gegen die sexuelle Selbstbestimmung) steigert nach dem Wortlaut nicht auf Abs 4. Das Modell folgt dem Wortlaut.

## Befunde

* **Grenzen beidseitig (`rahmen_grenzen`, `ein_jahr_grenze`):** § 107a Abs 1 bis 12 Monate oder 720 Tagessätze, Abs 3 bis 36 Monate; § 107b Abs 1 bis 36 Monate, Abs 3 von 6 bis 60, Abs 3a von 12 bis 120, Abs 4 von 60 bis 180 und bei Tod 120 bis 240 Monate; § 107c Abs 1 bis 12 Monate oder 720 Tagessätze, Abs 2 bis 36 Monate. Am Jahrestag selbst ist die Jahresgrenze offen, einen Tag davor gilt sie nicht, einen Tag danach schon.
* **Verbrechen und Vergehen (`rahmen_deliktsart`):** § 107a und § 107c sind Vergehen, § 107b Abs 1 bis 3 (bis 5 Jahre) ist ab Abs 3 ein Verbrechen; Abs 1 (bis 3 Jahre) ist ein Vergehen.
* **Katalog der Verfolgungshandlungen mit Wertung je Eintrag (`ohne_handlung_kein_tatbestand107a`, `offene_handlung_offen`):** Hat der Aufrufer keine Handlung aus dem Katalog des § 107a Abs 2 festgestellt (leere Liste, alle Einträge `nein`), ist die Tat nicht erfüllt; ist ein Eintrag `offen` und keiner `ja`, ist das Ergebnis `offen`.
* **Strenger bedroht, dann nicht nach § 107b (`strenger_bedroht_verdraengt`):** Ist die Tat nach anderer Bestimmung mit strengerer Strafe bedroht, ist sie nicht nach § 107b zu bestrafen (Abs 5); das ist nie „straflos“. Steht das fest (`ja`), ist das Ergebnis `verdraengt`, auch wenn der Tatbestand des Abs 1 noch offen ist („feststehend schlägt offen“); nur ein feststehend fehlender Tatbestand bleibt `keinTatbestand`.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (widerrechtlich, beharrlich, geeignet, längere Zeit, Gewalt, umfassende Kontrolle, erhebliche Einschränkung, wehrlos, qualvoll, größere Zahl von Menschen, Folge, Zurechnung, Vorsatz), sind Wertungen des Aufrufers. Die Zuordnung einer Handlung zu den Katalogen
  (Abs 2 Z 1 bis 5) trifft der Aufrufer mit der Wertung je Eintrag; das Modell verknüpft diese Wertungen mit Kleene-„oder“. Wann die einzelnen Handlungen der §§ 107a bis 107c Ehrdelikte sind (§ 107c Abs 1 Z 1), regelt `StGB.Ehre`. Die Altersgrenze der Unmündigkeit ist nicht berechnet (Wertung `opferUnmuendigOderWehrlos`).

## Nicht modelliert

* Konkurrenz (RS0153234, RS0128942) und die Zusammenfassung mehrerer Handlungen zu einer Tat (RS0129716), Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung (§ 57).
* Das Verfahren (Ermächtigung ist hier nicht verlangt), die Einzelheiten der Katalogtaten (§§ 83 ff, 99 ff als Anknüpfungsdelikte des § 107b Abs 2) und die Rechtsprechung zu § 107b, soweit sie nicht in den zehn gelesenen Rechtssätzen steht (3 weitere Treffer, nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 107a, 107b, 107c StGB, OGH RS0130054, RS0129915, RS0132824, RS0143807, RS0127377, RS0127378, RS0132318, RS0129716 | `rahmen_grenzen`, `rahmen_deliktsart`, `ein_jahr_grenze`, `beurteile107a_ausgaenge`, `ohne_handlung_kein_tatbestand107a`, `offen_bleibt_offen107a`

namespace AustrianLawLean.StGB.Nachstellung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)
open AustrianLawLean.Grundlagen (Datum)

/-- Ergebnis der Prüfung einer der drei Normen. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  /-- § 107b Abs 5: Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht; sie ist nicht nach § 107b zu bestrafen. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- § 107a Abs 1 und § 107c Abs 1: bis zu einem Jahr oder bis zu 720 Tagessätzen.
    @key p107a/abs1 @key p107c/abs1/s1 -/
def rahmenJahr : Strafrahmen := ⟨0, 12, some 720⟩

/-- § 107a Abs 3 und § 107c Abs 2: bis zu drei Jahren, keine Geldstrafe.
    @key p107a/abs3 @key p107c/abs2 -/
def rahmenDreiJahre : Strafrahmen := ⟨0, 36, none⟩

/-- § 107b Abs 1: bis zu drei Jahren.
    @key p107b/abs1 -/
def rahmen107bAbs1 : Strafrahmen := ⟨0, 36, none⟩

/-- § 107b Abs 3: sechs Monate bis fünf Jahre.
    @key p107b/abs3 -/
def rahmen107bAbs3 : Strafrahmen := ⟨6, 60, none⟩

/-- § 107b Abs 3a: ein bis zehn Jahre.
    @key p107b/abs3a -/
def rahmen107bAbs3a : Strafrahmen := ⟨12, 120, none⟩

/-- § 107b Abs 4, erster Teil: fünf bis fünfzehn Jahre.
    @key p107b/abs4 -/
def rahmen107bAbs4 : Strafrahmen := ⟨60, 180, none⟩

/-- § 107b Abs 4, bei Tod: zehn bis zwanzig Jahre.
    @key p107b/abs4 -/
def rahmen107bAbs4Tod : Strafrahmen := ⟨120, 240, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Untergrenze und seine Obergrenze zu und weder einen Monat darunter noch einen darüber; Geldstrafe gibt es nur im Rahmen für ein Jahr (bis 720 Tagessätze, 721 nicht). -/
theorem rahmen_grenzen :
    rahmenJahr.zulaessig 12 = true ∧ rahmenJahr.zulaessig 13 = false ∧ rahmenJahr.geldstrafeZulaessig 720 = true ∧ rahmenJahr.geldstrafeZulaessig 721 = false ∧
    rahmenDreiJahre.zulaessig 36 = true ∧ rahmenDreiJahre.zulaessig 37 = false ∧ rahmenDreiJahre.geldstrafeZulaessig 1 = false ∧
    rahmen107bAbs1.zulaessig 36 = true ∧ rahmen107bAbs1.zulaessig 37 = false ∧
    rahmen107bAbs3.zulaessig 6 = true ∧ rahmen107bAbs3.zulaessig 5 = false ∧ rahmen107bAbs3.zulaessig 60 = true ∧ rahmen107bAbs3.zulaessig 61 = false ∧
    rahmen107bAbs3a.zulaessig 12 = true ∧ rahmen107bAbs3a.zulaessig 11 = false ∧ rahmen107bAbs3a.zulaessig 120 = true ∧ rahmen107bAbs3a.zulaessig 121 = false ∧
    rahmen107bAbs4.zulaessig 60 = true ∧ rahmen107bAbs4.zulaessig 59 = false ∧ rahmen107bAbs4.zulaessig 180 = true ∧ rahmen107bAbs4.zulaessig 181 = false ∧
    rahmen107bAbs4Tod.zulaessig 120 = true ∧ rahmen107bAbs4Tod.zulaessig 119 = false ∧ rahmen107bAbs4Tod.zulaessig 240 = true ∧ rahmen107bAbs4Tod.zulaessig 241 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmenJahr.zulaessig 0 = true ∧ rahmenDreiJahre.zulaessig 0 = true ∧ rahmen107bAbs1.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17 Abs 1):** Bei Vorsatz sind die Rahmen bis drei Jahre Vergehen, die Rahmen mit höherer Obergrenze (fünf Jahre und mehr) Verbrechen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenJahr) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenDreiJahre) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen107bAbs1) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen107bAbs3) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen107bAbs3a) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen107bAbs4) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen107bAbs4Tod) = .verbrechen := by
  decide

/-- Der Zeitraum von `beginn` bis `ende` übersteigt ein Jahr (Lesart): `ja`, wenn das Ende nach dem Tag liegt, der ein Jahr nach dem Beginn liegt (Klemmregel für den 29. Februar), `nein`, wenn es davor liegt, am Jahrestag selbst `offen` (ob der letzte Tag mitzählt, sagt der Wortlaut nicht).
    @key p107a/abs3 @key p107b/abs4 @key p107c/abs2 -/
def uebersteigtEinJahr (beginn ende : Datum) : Wertung :=
  let jahrestag := Datum.plusJahre beginn 1
  if Datum.lt jahrestag ende then .ja else if Datum.lt ende jahrestag then .nein else .offen

/-- Kleene-„oder“ über die Wertungen der Katalogeinträge: `ja`, wenn ein Eintrag `ja` ist, sonst `offen`, wenn einer `offen` ist, sonst `nein` (auch bei leerer Liste). -/
def irgendeins {α : Type} (l : List (α × Wertung)) : Wertung :=
  l.foldr (fun p acc => oder p.2 acc) .nein

/-- **Satz (Jahresgrenze beidseitig):** Einen Tag vor dem Jahrestag übersteigt der Zeitraum nicht, am Jahrestag ist es offen, einen Tag danach übersteigt er; ein Beginn am 29. Februar 2024 ergibt den 28. Februar 2025 als Jahrestag. -/
theorem ein_jahr_grenze :
    uebersteigtEinJahr ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ = .nein ∧ uebersteigtEinJahr ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧ uebersteigtEinJahr ⟨2025, 1, 1⟩ ⟨2026, 1, 2⟩ = .ja ∧
    uebersteigtEinJahr ⟨2024, 2, 29⟩ ⟨2025, 2, 27⟩ = .nein ∧ uebersteigtEinJahr ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = .offen ∧ uebersteigtEinJahr ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = .ja := by
  decide

/-- Aus einer Liste von Bedingungen mit Rahmen (höchster zuerst) wählt die Rechtsfolge: Der erste Rahmen, dessen Bedingung `ja` ist, gilt, wenn vorher keine Bedingung offen war; war vorher eine offen, ist
    der Rahmen offen; sonst gilt der Grundrahmen (auch hier `rahmenOffen`, wenn eine Bedingung offen war). -/
def waehleRahmen (stufen : List (Wertung × Strafrahmen)) (grund : Strafrahmen) (offenGesehen : Bool) : Ergebnis :=
  match stufen with
  | [] => if offenGesehen then .rahmenOffen else .strafbar grund
  | (.ja, r) :: _ => if offenGesehen then .rahmenOffen else .strafbar r
  | (.nein, _) :: rest => waehleRahmen rest grund offenGesehen
  | (.offen, _) :: rest => waehleRahmen rest grund true

/-- **Satz (Wirkung offener Bedingungen):** Eine offene Bedingung vor einer erfüllten macht den Rahmen offen; steht eine Bedingung offen, bleibt es auch ohne weitere Stufe offen; ohne offene Bedingung gilt die erste erfüllte Stufe, sonst der Grundrahmen. -/
theorem waehleRahmen_offen_wirkt (a b g : Strafrahmen) :
    waehleRahmen [(.offen, a), (.ja, b)] g false = .rahmenOffen ∧ waehleRahmen [(.nein, a)] g true = .rahmenOffen ∧ waehleRahmen [(.ja, a)] g true = .rahmenOffen ∧
    waehleRahmen [(.ja, a), (.ja, b)] g false = .strafbar a ∧ waehleRahmen [(.nein, a), (.ja, b)] g false = .strafbar b ∧ waehleRahmen [(.nein, a)] g false = .strafbar g := by
  simp [waehleRahmen]

/-! ## § 107a: Beharrliche Verfolgung -/

/-- Die Verfolgungshandlungen des § 107a Abs 2 Z 1 bis 5 (geschlossener Katalog). -/
inductive Verfolgungshandlung where
  /-- Z 1: ihre räumliche Nähe aufsuchen (RS0129915). -/
  | naehe
  /-- Z 2: im Wege einer Telekommunikation, mit einem sonstigen Kommunikationsmittel oder über Dritte Kontakt herstellen. -/
  | kontakt
  /-- Z 3: unter Verwendung ihrer personenbezogenen Daten Waren oder Dienstleistungen für sie bestellen. -/
  | bestellung
  /-- Z 4: unter Verwendung ihrer personenbezogenen Daten Dritte veranlassen, mit ihr Kontakt aufzunehmen. -/
  | dritteVeranlassen
  /-- Z 5: Tatsachen oder Bildaufnahmen des höchstpersönlichen Lebensbereiches ohne Zustimmung veröffentlichen. -/
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- Der Sachverhalt für § 107a. Wertungen haben die Voreinstellung `offen`, Tatsachen sind Pflichtfelder. -/
structure Sachverhalt107a where
  /-- Die Verfolgung ist widerrechtlich (Wertung). -/
  widerrechtlich : Wertung := .offen
  /-- Die Handlungen des Katalogs von Abs 2, jede mit der Wertung, ob sie vorliegt (`ja`, `nein`, `offen`). Die leere Liste heißt: Der Aufrufer hat keine Handlung festgestellt. -/
  handlungen : List (Verfolgungshandlung × Wertung)
  /-- Die Weise ist geeignet, die Person in ihrer Lebensführung unzumutbar zu beeinträchtigen (Wertung; Rechtsfrage nach RS0132824). -/
  eignungLebensfuehrung : Wertung := .offen
  /-- Die Handlungen werden eine längere Zeit hindurch fortgesetzt, die Verfolgung ist also beharrlich (Wertung; RS0130054). -/
  beharrlich : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Beginn des Tatzeitraums (Tatsache). -/
  beginn : Datum
  /-- Ende des Tatzeitraums (Tatsache). -/
  ende : Datum
  /-- Abs 3: Die Tat hat den Selbstmord oder einen Selbstmordversuch der verfolgten Person zur Folge (Wertung). -/
  selbstmordFolge : Wertung := .offen
  deriving Repr

/-- § 107a Abs 1 und 2: widerrechtlich beharrlich verfolgen, mit einer Handlung des Katalogs, in geeigneter Weise, vorsätzlich (Kleene-„und“).
    @key p107a/abs1 @key p107a/abs2 -/
def tatbestand107a (s : Sachverhalt107a) : Wertung :=
  und (und s.widerrechtlich (irgendeins s.handlungen)) (und (und s.eignungLebensfuehrung s.beharrlich) s.vorsatz)

/-- Abs 3: Der Tatzeitraum übersteigt ein Jahr, oder die Tat hat den Selbstmord oder einen Selbstmordversuch zur Folge (Kleene-„oder“).
    @key p107a/abs3 -/
def qualifikation107a (s : Sachverhalt107a) : Wertung :=
  oder (uebersteigtEinJahr s.beginn s.ende) s.selbstmordFolge

/-- § 107a: Der Tatbestand, dann der Rahmen: bis zu einem Jahr oder 720 Tagessätze, mit Qualifikation (Abs 3) bis zu drei Jahren; bei offener Qualifikation `rahmenOffen`.
    @key p107a/abs1 @key p107a/abs3 -/
def beurteile107a (s : Sachverhalt107a) : Ergebnis :=
  match tatbestand107a s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(qualifikation107a s, rahmenDreiJahre)] rahmenJahr false

/-- Ein Sachverhalt, in dem § 107a Abs 1 voll erfüllt ist: Aufsuchen der Nähe über sechs Monate, ohne Folge (Beispiel). -/
def voll107a : Sachverhalt107a :=
  { widerrechtlich := .ja, handlungen := [(.naehe, .ja)], eignungLebensfuehrung := .ja, beharrlich := .ja, vorsatz := .ja,
    beginn := ⟨2025, 1, 1⟩, ende := ⟨2025, 7, 1⟩, selbstmordFolge := .nein }

/-- Das Beispiel `voll107a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll107a_entschieden :
    voll107a.widerrechtlich ≠ .offen ∧ voll107a.eignungLebensfuehrung ≠ .offen ∧ voll107a.beharrlich ≠ .offen ∧ voll107a.vorsatz ≠ .offen ∧ voll107a.selbstmordFolge ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll107a` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll107a_beispieldaten :
    voll107a.handlungen = [(.naehe, .ja)] ∧ voll107a.beginn = ⟨2025, 1, 1⟩ ∧ voll107a.ende = ⟨2025, 7, 1⟩ :=
  ⟨rfl, rfl, rfl⟩

/-- Befund (§ 107a, alle Ausgänge): Abs 1: bis zu einem Jahr oder 720 Tagessätze; Tatzeitraum über einem Jahr oder Selbstmord: bis zu drei Jahren; offene Folge: `rahmenOffen`;
    ohne Widerrechtlichkeit, Handlung, Eignung, Beharrlichkeit oder Vorsatz: kein Tatbestand; offene Wertung: `offen`. -/
theorem beurteile107a_ausgaenge :
    beurteile107a voll107a = .strafbar rahmenJahr ∧
    beurteile107a { voll107a with ende := ⟨2025, 12, 31⟩ } = .strafbar rahmenJahr ∧
    beurteile107a { voll107a with ende := ⟨2026, 1, 1⟩ } = .rahmenOffen ∧
    beurteile107a { voll107a with ende := ⟨2026, 1, 2⟩ } = .strafbar rahmenDreiJahre ∧
    beurteile107a { voll107a with selbstmordFolge := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile107a { voll107a with selbstmordFolge := .offen } = .rahmenOffen ∧
    beurteile107a { voll107a with selbstmordFolge := .offen, ende := ⟨2026, 1, 2⟩ } = .strafbar rahmenDreiJahre ∧
    beurteile107a { voll107a with widerrechtlich := .nein } = .keinTatbestand ∧
    beurteile107a { voll107a with handlungen := [] } = .keinTatbestand ∧
    beurteile107a { voll107a with eignungLebensfuehrung := .nein } = .keinTatbestand ∧
    beurteile107a { voll107a with beharrlich := .nein } = .keinTatbestand ∧
    beurteile107a { voll107a with vorsatz := .nein } = .keinTatbestand ∧
    beurteile107a { voll107a with widerrechtlich := .offen } = .offen ∧
    beurteile107a { voll107a with eignungLebensfuehrung := .offen } = .offen ∧
    beurteile107a { voll107a with beharrlich := .offen } = .offen ∧
    beurteile107a { voll107a with vorsatz := .offen } = .offen ∧
    beurteile107a { voll107a with handlungen := [(.kontakt, .ja), (.veroeffentlichung, .ja)] } = .strafbar rahmenJahr ∧
    beurteile107a { voll107a with handlungen := [(.naehe, .offen)] } = .offen ∧
    beurteile107a { voll107a with handlungen := [(.naehe, .nein), (.kontakt, .offen)] } = .offen ∧
    beurteile107a { voll107a with handlungen := [(.naehe, .offen), (.kontakt, .ja)] } = .strafbar rahmenJahr ∧
    beurteile107a { voll107a with handlungen := [(.naehe, .nein)] } = .keinTatbestand := by
  decide

/-- **Satz (geschlossener Katalog):** Hat der Aufrufer keine Handlung aus dem Katalog des Abs 2 festgestellt (kein Eintrag `ja` oder `offen`, etwa die leere Liste), ist § 107a nicht erfüllt, was die Wertungen auch sind. -/
theorem ohne_handlung_kein_tatbestand107a (s : Sachverhalt107a) (h : irgendeins s.handlungen = .nein) : beurteile107a s = .keinTatbestand := by
  unfold beurteile107a tatbestand107a
  cases s.widerrechtlich <;> simp [h, und]

/-- **Satz (Katalogeintrag offen):** Ist der einzige Eintrag `offen` und stehen die übrigen Merkmale fest, ist das Ergebnis `offen`, nicht `keinTatbestand`. -/
theorem offene_handlung_offen : beurteile107a { voll107a with handlungen := [(.kontakt, .offen)] } = .offen := by
  decide

/-- **Satz (offen bleibt offen):** Ist der Tatbestand offen, ist das Ergebnis `offen`, nie ein Rahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen107a (s : Sachverhalt107a) (h : tatbestand107a s = .offen) : beurteile107a s = .offen := by
  unfold beurteile107a
  rw [h]

/-! ## § 107b: Fortgesetzte Gewaltausübung -/

/-- Der Sachverhalt für § 107b. -/
structure Sachverhalt107b where
  /-- Der Täter übt Gewalt aus (Abs 2: Misshandlung am Körper oder vorsätzliche strafbare Handlungen gegen Leib und Leben oder gegen die Freiheit, ausgenommen §§ 107a, 108, 110; Wertung). -/
  gewalt : Wertung := .offen
  /-- Die Gewalt wird längere Zeit hindurch fortgesetzt ausgeübt (Wertung; Gesamtbetrachtung von Dauer, Dichte und Intensität, RS0127377). -/
  laengereZeitFortgesetzt : Wertung := .offen
  /-- Die Eignung der Gewalthandlungen, die Lebensführungsfreiheit gravierend zu beeinträchtigen (Wertung; Rechtsfrage nach RS0132824). -/
  eignung107b : Wertung := .offen
  /-- Vorsatz, auch zu den Anknüpfungsdelikten (§ 7 Abs 1; RS0143807; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 3: Der Täter stellt durch die Tat eine umfassende Kontrolle des Verhaltens her oder bewirkt eine erhebliche Einschränkung der autonomen Lebensführung (Wertung). -/
  kontrolleOderEinschraenkung : Wertung := .offen
  /-- Abs 3a Z 1: Die Tat richtet sich gegen eine unmündige oder wegen Gebrechlichkeit, Krankheit oder geistiger Behinderung wehrlose Person (Wertung). -/
  opferUnmuendigOderWehrlos : Wertung := .offen
  /-- Abs 3a Z 2: Eine Tat nach Abs 3 auf qualvolle Weise (Wertung). -/
  qualvolleWeise : Wertung := .offen
  /-- Abs 3a Z 3: im Rahmen einer Tat nach Abs 3 wiederholt Straftaten gegen die sexuelle Selbstbestimmung und Integrität (Wertung; RS0132318). -/
  wiederholtSexualdelikte : Wertung := .offen
  /-- Abs 4: Körperverletzung mit schweren Dauerfolgen (§ 85) als Folge (Wertung). -/
  schwereDauerfolgen : Wertung := .offen
  /-- Abs 4: Tod der verletzten Person als Folge (Wertung). -/
  todesfolge : Wertung := .offen
  /-- Beginn: der erste tatbestandsmäßige Aggressionsakt (RS0127378; Tatsache). -/
  beginnErsterAkt : Datum
  /-- Ende der Gewaltausübung (Tatsache). -/
  ende : Datum
  /-- Abs 5: Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Wertung). -/
  strengerBedroht : Wertung := .offen
  deriving Repr

/-- § 107b Abs 1 und 2: Gewalt, längere Zeit fortgesetzt, geeignet, vorsätzlich (Kleene-„und“).
    @key p107b/abs1 @key p107b/abs2 -/
def grund107b (s : Sachverhalt107b) : Wertung :=
  und (und s.gewalt s.laengereZeitFortgesetzt) (und s.eignung107b s.vorsatz)

/-- § 107b Abs 3: die Tat des Abs 1 mit umfassender Kontrolle oder erheblicher Einschränkung.
    @key p107b/abs3 -/
def abs3_107b (s : Sachverhalt107b) : Wertung := und (grund107b s) s.kontrolleOderEinschraenkung

/-- § 107b Abs 3a Z 1: die Tat des Abs 1 gegen eine unmündige oder wehrlose Person.
    @key p107b/abs3a/satz1 @key p107b/abs3a/z1 -/
def abs3aZ1 (s : Sachverhalt107b) : Wertung := und (grund107b s) s.opferUnmuendigOderWehrlos

/-- § 107b Abs 3a Z 2 und Z 3: eine Tat nach Abs 3 auf qualvolle Weise oder mit wiederholten Straftaten gegen die sexuelle Selbstbestimmung (Kleene-„oder“).
    @key p107b/abs3a/z2 @key p107b/abs3a/z3 -/
def abs3aZ2oderZ3 (s : Sachverhalt107b) : Wertung := und (abs3_107b s) (oder s.qualvolleWeise s.wiederholtSexualdelikte)

/-- Abs 3a: eine der drei Ziffern (Kleene-„oder“).
    @key p107b/abs3a -/
def abs3a_107b (s : Sachverhalt107b) : Wertung := oder (abs3aZ1 s) (abs3aZ2oderZ3 s)

/-- Abs 4, Grundlage: eine Tat nach Abs 3 oder Abs 3a Z 1 (der Wortlaut nennt Z 2 und Z 3 nicht).
    @key p107b/abs4 -/
def grundlageAbs4 (s : Sachverhalt107b) : Wertung := oder (abs3_107b s) (abs3aZ1 s)

/-- Abs 4, erster Teil: schwere Dauerfolgen oder Gewalt länger als ein Jahr (Kleene-„oder“).
    @key p107b/abs4 -/
def folgeAbs4 (s : Sachverhalt107b) : Wertung :=
  oder s.schwereDauerfolgen (uebersteigtEinJahr s.beginnErsterAkt s.ende)

/-- § 107b: Der Tatbestand des Abs 1, dann, wenn die Tat nicht nach anderer Bestimmung strenger bedroht ist (Abs 5: `verdraengt`), die höchste Stufe, deren Bedingung feststeht:
    Tod (Abs 4, 10 bis 20 Jahre), Dauerfolgen oder mehr als ein Jahr (Abs 4, 5 bis 15 Jahre), Abs 3a (1 bis 10 Jahre), Abs 3 (6 Monate bis 5 Jahre), sonst Abs 1 (bis 3 Jahre).
    @key p107b/abs1 @key p107b/abs3 @key p107b/abs3a @key p107b/abs4 @key p107b/abs5 -/
def beurteile107b (s : Sachverhalt107b) : Ergebnis :=
  match grund107b s, s.strengerBedroht with
  | .nein, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | .offen, _ => .offen
  | .ja, .offen => .rahmenOffen
  | .ja, .nein =>
      waehleRahmen
        [(und (grundlageAbs4 s) s.todesfolge, rahmen107bAbs4Tod), (und (grundlageAbs4 s) (folgeAbs4 s), rahmen107bAbs4),
         (abs3a_107b s, rahmen107bAbs3a), (abs3_107b s, rahmen107bAbs3)]
        rahmen107bAbs1 false

/-- Ein Sachverhalt, in dem § 107b Abs 1 voll erfüllt ist: Gewalt über längere Zeit, ohne Erschwerung und ohne Folge (Beispiel; Tatzeitraum unter einem Jahr). -/
def voll107b : Sachverhalt107b :=
  { gewalt := .ja, laengereZeitFortgesetzt := .ja, eignung107b := .ja, vorsatz := .ja, kontrolleOderEinschraenkung := .nein,
    opferUnmuendigOderWehrlos := .nein, qualvolleWeise := .nein, wiederholtSexualdelikte := .nein, schwereDauerfolgen := .nein,
    todesfolge := .nein, beginnErsterAkt := ⟨2025, 1, 1⟩, ende := ⟨2025, 6, 1⟩, strengerBedroht := .nein }

/-- Das Beispiel `voll107b` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll107b_entschieden :
    voll107b.gewalt ≠ .offen ∧ voll107b.laengereZeitFortgesetzt ≠ .offen ∧ voll107b.eignung107b ≠ .offen ∧ voll107b.vorsatz ≠ .offen ∧ voll107b.kontrolleOderEinschraenkung ≠ .offen ∧ voll107b.opferUnmuendigOderWehrlos ≠ .offen ∧ voll107b.qualvolleWeise ≠ .offen ∧ voll107b.wiederholtSexualdelikte ≠ .offen ∧ voll107b.schwereDauerfolgen ≠ .offen ∧ voll107b.todesfolge ≠ .offen ∧ voll107b.strengerBedroht ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll107b` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll107b_beispieldaten :
    voll107b.beginnErsterAkt = ⟨2025, 1, 1⟩ ∧ voll107b.ende = ⟨2025, 6, 1⟩ :=
  ⟨rfl, rfl⟩

/-- Befund (§ 107b, die Stufen): Abs 1; Abs 3 (Kontrolle); Abs 3a Z 1 (unmündig, auch ohne Kontrolle); Abs 3a Z 2 und Z 3 (nur mit Abs 3); Abs 4 bei Dauerfolgen, bei mehr als einem Jahr (Abs 3) und bei Tod. -/
theorem beurteile107b_stufen :
    beurteile107b voll107b = .strafbar rahmen107bAbs1 ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja } = .strafbar rahmen107bAbs3 ∧
    beurteile107b { voll107b with opferUnmuendigOderWehrlos := .ja } = .strafbar rahmen107bAbs3a ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, qualvolleWeise := .ja } = .strafbar rahmen107bAbs3a ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, wiederholtSexualdelikte := .ja } = .strafbar rahmen107bAbs3a ∧
    beurteile107b { voll107b with qualvolleWeise := .ja } = .strafbar rahmen107bAbs1 ∧
    beurteile107b { voll107b with wiederholtSexualdelikte := .ja } = .strafbar rahmen107bAbs1 ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, schwereDauerfolgen := .ja } = .strafbar rahmen107bAbs4 ∧
    beurteile107b { voll107b with opferUnmuendigOderWehrlos := .ja, schwereDauerfolgen := .ja } = .strafbar rahmen107bAbs4 ∧
    beurteile107b { voll107b with schwereDauerfolgen := .ja } = .strafbar rahmen107bAbs1 ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, ende := ⟨2026, 1, 2⟩ } = .strafbar rahmen107bAbs4 ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, ende := ⟨2025, 12, 31⟩ } = .strafbar rahmen107bAbs3 ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, ende := ⟨2026, 1, 1⟩ } = .rahmenOffen ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, todesfolge := .ja } = .strafbar rahmen107bAbs4Tod ∧
    beurteile107b { voll107b with opferUnmuendigOderWehrlos := .ja, todesfolge := .ja } = .strafbar rahmen107bAbs4Tod ∧
    beurteile107b { voll107b with todesfolge := .ja } = .strafbar rahmen107bAbs1 := by
  decide

/-- Befund (§ 107b, Ausgänge): Fehlende Gewalt, Dauer, Eignung oder fehlender Vorsatz: kein Tatbestand; offene Wertung: `offen`; strengere andere Bestimmung: `verdraengt` (Abs 5); offene Strenge: `rahmenOffen`;
    offene Erschwerung: `rahmenOffen`. -/
theorem beurteile107b_ausgaenge :
    beurteile107b { voll107b with gewalt := .nein } = .keinTatbestand ∧
    beurteile107b { voll107b with laengereZeitFortgesetzt := .nein } = .keinTatbestand ∧
    beurteile107b { voll107b with eignung107b := .nein } = .keinTatbestand ∧
    beurteile107b { voll107b with vorsatz := .nein } = .keinTatbestand ∧
    beurteile107b { voll107b with gewalt := .offen } = .offen ∧
    beurteile107b { voll107b with laengereZeitFortgesetzt := .offen } = .offen ∧
    beurteile107b { voll107b with strengerBedroht := .ja } = .verdraengt ∧
    beurteile107b { voll107b with strengerBedroht := .ja, gewalt := .offen } = .verdraengt ∧
    beurteile107b { voll107b with strengerBedroht := .ja, gewalt := .nein } = .keinTatbestand ∧
    beurteile107b { voll107b with strengerBedroht := .offen } = .rahmenOffen ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .offen } = .rahmenOffen ∧
    beurteile107b { voll107b with opferUnmuendigOderWehrlos := .offen } = .rahmenOffen ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .ja, todesfolge := .offen } = .rahmenOffen ∧
    beurteile107b { voll107b with kontrolleOderEinschraenkung := .nein, qualvolleWeise := .offen } = .strafbar rahmen107bAbs1 := by
  decide

/-- **Satz (Abs 5):** Ist die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht und der Tatbestand des Abs 1 erfüllt, ist das Ergebnis `verdraengt`, nie `keinTatbestand`. -/
theorem strenger_bedroht_verdraengt (s : Sachverhalt107b) (h : grund107b s = .ja) (hs : s.strengerBedroht = .ja) :
    beurteile107b s = .verdraengt := by
  unfold beurteile107b
  rw [h, hs]

/-- **Satz (feststehend schlägt offen):** Steht die strengere Bedrohung nach anderer Bestimmung fest und ist der Tatbestand des Abs 1 nicht feststehend verneint, ist das Ergebnis `verdraengt`, auch wenn der Tatbestand offen ist. -/
theorem verdraengt_auch_bei_offenem_tatbestand (s : Sachverhalt107b) (h : grund107b s ≠ .nein) (hs : s.strengerBedroht = .ja) :
    beurteile107b s = .verdraengt := by
  unfold beurteile107b
  rw [hs]
  cases hg : grund107b s <;> simp_all

/-- **Satz (Z 2 und Z 3 steigern nicht auf Abs 4):** Ohne Abs 3 oder Abs 3a Z 1 ergibt auch eine Todesfolge keinen Rahmen des Abs 4 (Wortlaut: „eine Tat nach Abs. 3 oder Abs. 3a Z 1“). -/
theorem ohne_grundlage_kein_abs4 (s : Sachverhalt107b) (h : grundlageAbs4 s = .nein) (hg : grund107b s = .ja) (hs : s.strengerBedroht = .nein) :
    beurteile107b s ≠ .strafbar rahmen107bAbs4 ∧ beurteile107b s ≠ .strafbar rahmen107bAbs4Tod := by
  unfold beurteile107b
  rw [hg, hs]
  simp [h, und, waehleRahmen]
  cases abs3a_107b s <;> cases abs3_107b s <;> simp [waehleRahmen] <;> decide

/-! ## § 107c: Fortdauernde Belästigung im Wege einer Telekommunikation oder eines Computersystems -/

/-- Der Sachverhalt für § 107c. -/
structure Sachverhalt107c where
  /-- Die Tat geschieht im Wege einer Telekommunikation oder unter Verwendung eines Computersystems (Wertung). -/
  imWegTelekommunikation : Wertung := .offen
  /-- Die Weise ist geeignet, eine Person in ihrer Lebensführung unzumutbar zu beeinträchtigen (Wertung). -/
  eignungLebensfuehrung : Wertung := .offen
  /-- Z 1: Eine strafbare Handlung gegen die Ehre wird für eine größere Zahl von Menschen für eine längere Zeit wahrnehmbar begangen (Wertung; Ehrdelikte siehe `StGB.Ehre`). -/
  ehrdeliktWahrnehmbar : Wertung := .offen
  /-- Z 2: Eine Tatsache oder Bildaufnahme des höchstpersönlichen Lebensbereiches wird ohne Zustimmung für eine größere Zahl von Menschen für eine längere Zeit wahrnehmbar gemacht (Wertung). -/
  hoechstpersoenlichesWahrnehmbar : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 2: Die Tat hat den Selbstmord oder einen Selbstmordversuch der verletzten Person zur Folge (Wertung). -/
  selbstmordFolge : Wertung := .offen
  /-- Abs 2: Beginn der fortgesetzten Tathandlungen gegen die verletzte Person (Tatsache). -/
  beginnTathandlungen : Datum
  /-- Abs 2: Ende der fortgesetzten Tathandlungen (Tatsache). -/
  endeTathandlungen : Datum
  /-- Abs 2: Beginn der Wahrnehmbarkeit (Tatsache). -/
  beginnWahrnehmbarkeit : Datum
  /-- Abs 2: Ende der Wahrnehmbarkeit (Tatsache). -/
  endeWahrnehmbarkeit : Datum
  deriving Repr

/-- § 107c Abs 1: im Wege einer Telekommunikation oder eines Computersystems, geeignet, vorsätzlich, und Z 1 oder Z 2 (Kleene-„und“ mit „oder“ der Ziffern).
    @key p107c/abs1/satz1 @key p107c/abs1/z1 @key p107c/abs1/z2 -/
def tatbestand107c (s : Sachverhalt107c) : Wertung :=
  und (und s.imWegTelekommunikation s.eignungLebensfuehrung) (und (oder s.ehrdeliktWahrnehmbar s.hoechstpersoenlichesWahrnehmbar) s.vorsatz)

/-- Abs 2: Selbstmord(versuch), Tathandlungen über mehr als ein Jahr oder Wahrnehmbarkeit über mehr als ein Jahr (Kleene-„oder“).
    @key p107c/abs2 -/
def qualifikation107c (s : Sachverhalt107c) : Wertung :=
  oder s.selbstmordFolge
    (oder (uebersteigtEinJahr s.beginnTathandlungen s.endeTathandlungen) (uebersteigtEinJahr s.beginnWahrnehmbarkeit s.endeWahrnehmbarkeit))

/-- § 107c: Der Tatbestand, dann der Rahmen: bis zu einem Jahr oder 720 Tagessätze, mit Qualifikation (Abs 2) bis zu drei Jahren; bei offener Qualifikation `rahmenOffen`.
    @key p107c/abs1/s1 @key p107c/abs2 -/
def beurteile107c (s : Sachverhalt107c) : Ergebnis :=
  match tatbestand107c s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(qualifikation107c s, rahmenDreiJahre)] rahmenJahr false

/-- Ein Sachverhalt, in dem § 107c Abs 1 Z 1 voll erfüllt ist: Ehrverletzung im Netz für viele, ohne Folge, unter einem Jahr (Beispiel). -/
def voll107c : Sachverhalt107c :=
  { imWegTelekommunikation := .ja, eignungLebensfuehrung := .ja, ehrdeliktWahrnehmbar := .ja, hoechstpersoenlichesWahrnehmbar := .nein,
    vorsatz := .ja, selbstmordFolge := .nein, beginnTathandlungen := ⟨2025, 3, 1⟩, endeTathandlungen := ⟨2025, 3, 10⟩,
    beginnWahrnehmbarkeit := ⟨2025, 3, 1⟩, endeWahrnehmbarkeit := ⟨2025, 6, 1⟩ }

/-- Das Beispiel `voll107c` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll107c_entschieden :
    voll107c.imWegTelekommunikation ≠ .offen ∧ voll107c.eignungLebensfuehrung ≠ .offen ∧ voll107c.ehrdeliktWahrnehmbar ≠ .offen ∧ voll107c.hoechstpersoenlichesWahrnehmbar ≠ .offen ∧ voll107c.vorsatz ≠ .offen ∧ voll107c.selbstmordFolge ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll107c` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll107c_beispieldaten :
    voll107c.beginnTathandlungen = ⟨2025, 3, 1⟩ ∧ voll107c.endeTathandlungen = ⟨2025, 3, 10⟩ ∧ voll107c.beginnWahrnehmbarkeit = ⟨2025, 3, 1⟩ ∧ voll107c.endeWahrnehmbarkeit = ⟨2025, 6, 1⟩ :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Befund (§ 107c, alle Ausgänge): Z 1 oder Z 2 genügt; mit Selbstmord, mit Tathandlungen über ein Jahr oder mit Wahrnehmbarkeit über ein Jahr: bis zu drei Jahren; offene Folge: `rahmenOffen`;
    ohne Weg, Eignung, Ziffer oder Vorsatz: kein Tatbestand; offene Wertung: `offen`. -/
theorem beurteile107c_ausgaenge :
    beurteile107c voll107c = .strafbar rahmenJahr ∧
    beurteile107c { voll107c with ehrdeliktWahrnehmbar := .nein, hoechstpersoenlichesWahrnehmbar := .ja } = .strafbar rahmenJahr ∧
    beurteile107c { voll107c with ehrdeliktWahrnehmbar := .nein } = .keinTatbestand ∧
    beurteile107c { voll107c with selbstmordFolge := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile107c { voll107c with selbstmordFolge := .offen } = .rahmenOffen ∧
    beurteile107c { voll107c with endeTathandlungen := ⟨2026, 3, 2⟩ } = .strafbar rahmenDreiJahre ∧
    beurteile107c { voll107c with endeTathandlungen := ⟨2026, 2, 28⟩ } = .strafbar rahmenJahr ∧
    beurteile107c { voll107c with endeTathandlungen := ⟨2026, 3, 1⟩ } = .rahmenOffen ∧
    beurteile107c { voll107c with endeWahrnehmbarkeit := ⟨2026, 3, 2⟩ } = .strafbar rahmenDreiJahre ∧
    beurteile107c { voll107c with endeWahrnehmbarkeit := ⟨2026, 2, 28⟩ } = .strafbar rahmenJahr ∧
    beurteile107c { voll107c with endeWahrnehmbarkeit := ⟨2026, 3, 1⟩ } = .rahmenOffen ∧
    beurteile107c { voll107c with imWegTelekommunikation := .nein } = .keinTatbestand ∧
    beurteile107c { voll107c with eignungLebensfuehrung := .nein } = .keinTatbestand ∧
    beurteile107c { voll107c with vorsatz := .nein } = .keinTatbestand ∧
    beurteile107c { voll107c with imWegTelekommunikation := .offen } = .offen ∧
    beurteile107c { voll107c with eignungLebensfuehrung := .offen } = .offen ∧
    beurteile107c { voll107c with vorsatz := .offen } = .offen ∧
    beurteile107c { voll107c with ehrdeliktWahrnehmbar := .offen } = .offen := by
  decide

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 107c nicht erfüllt, was die übrigen Wertungen auch sind. -/
theorem ohne_vorsatz_kein_tatbestand107c (s : Sachverhalt107c) (h : s.vorsatz = .nein) : beurteile107c s = .keinTatbestand := by
  unfold beurteile107c tatbestand107c
  cases s.imWegTelekommunikation <;> cases s.eignungLebensfuehrung <;> cases s.ehrdeliktWahrnehmbar <;> cases s.hoechstpersoenlichesWahrnehmbar <;>
    simp [h, und, oder]

end AustrianLawLean.StGB.Nachstellung
