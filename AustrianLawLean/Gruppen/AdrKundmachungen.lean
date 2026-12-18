import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Kundmachungen zum ADR‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Gruppe `adr-kundmachungen` (Seite „Kleine Vorschriften“) besteht aus den Kundmachungen im Bundesgesetzblatt, die zum Europäischen Übereinkommen über die internationale Beförderung
gefährlicher Güter auf der Straße (ADR, BGBl. Nr. 522/1973) gehören und im RIS einen Kurztitel mit ‚ADR‘ am Anfang tragen: die **Widerrufe** von Sondervereinbarungen (Typ K, BGBl. Nr. 120/1990 bis BGBl. III Nr. 174/1999, Kundmachung eines
Bundesministers) und die **Sondervereinbarungen** selbst, die das RIS führt (Typ ‚Vertrag – Multilateral‘, BGBl. Nr. 564/1995 bis BGBl. III Nr. 162/2025). Das ADR selbst (Gesetzesnummer 10011448) gehört nicht dazu. Das Schema ist starr: je Kundmachung die Fundstelle,
der Tag der Kundmachung (Ausgabetag des Stücks, nicht das Inkrafttreten im RIS), die kundmachende Stelle und der Eingang, die Art, die Grundlage im ADR (Randnummer oder Abschnitt), die beteiligten Staaten, die widerrufenen Vereinbarungen mit ihren
Fundstellen, die Tage des Schreibens und des Außerkrafttretens, bei einer Sondervereinbarung die Nummer (‚M 76‘), die Unterzeichnung, die Geltungsdauer und die Beitritte mit den Kundmachungen des Geltungsbereichs. Die Instanzen stehen in
`AustrianLawLean/Gruppen/AdrKundmachungenDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in `AustrianLawLean/Gruppen/AdrKundmachungenPruefung.lean`. Diese Datei hat nur Schema, Belege und Prüffunktionen,
damit die Daten sie importieren können. Was ein Muster im Text nicht sicher trifft, ist `none` (nie geraten).

Fassungen: RIS, Bundesgesetzblattgesetz 1985 (BGBl. Nr. 200/1985) § 2 `NOR12011373` (24. 5. 1985 bis 31. 12. 1996) und § 4 `NOR12011375`; Bundesgesetzblatt 1996 (BGBl. Nr. 660/1996) § 2 in drei Fassungen `NOR12015589` (1. 1. 1997 bis 30. 1. 1998), `NOR12016978` (31. 1. 1998 bis 30. 6. 2001),
`NOR40018124` (1. 7. 2001 bis 31. 12. 2003) und § 4 `NOR12015591`; Bundesgesetzblattgesetz 2004 (BGBl. I Nr. 100/2003) § 5 in sechs Fassungen von `NOR40045908` (1. 1. 2004 bis 31. 1. 2012) bis `NOR40263273` (ab 19. 7. 2024) und § 11 `NOR40045914`;
ADR Art. 4 `NOR40084665` und Anl. 1 `NOR40104517` (Fassung vom 3. 6. 2025, seit 20. 10. 1973 unverändert). Die Fassungen von § 2 und § 4/§ 11 stehen als erzeugte Daten in `AdrKundmachungenDaten.lean` (`rechtsgrundlagen`).

Zitate (Rechtsgrundlage):
* **Art. 4 Abs 3 ADR (Fassung `NOR40084665`, seit 20. 10. 1973):** „Die Vertragsparteien behalten das Recht, durch zwei- oder mehrseitige Sonderabkommen zu vereinbaren, daß bestimmte gefährliche Güter, die nach diesem Übereinkommen von der Beförderung im internationalen Verkehr ausgeschlossen sind, unter gewissen Bedingungen im internationalen Verkehr auf ihren Gebieten befördert werden dürfen oder daß gefährliche Güter, die nach diesem Übereinkommen im internationalen Verkehr nur unter besonderen Bedingungen befördert werden dürfen, zur Beförderung im internationalen Verkehr auf ihren Gebieten unter Bedingungen zugelassen werden, die leichter sind als die Bedingungen der Anlagen dieses Übereinkommens. Die nach diesem Absatz in Betracht kommenden zwei- oder mehrseitigen Sonderabkommen werden dem Generalsekretär der Vereinten Nationen mitgeteilt, der sie den Vertragsparteien bekanntgibt, die diese Abkommen nicht unterzeichnet haben.“
* **Anl. 1 zum ADR (Fassung `NOR40104517`), Anmerkung:** „Die Anlage A und B wurden 2001 oder 2003 in ihrer Struktur vollkommen geändert. Diese Änderungen wurden jedoch nur durch Auflage im BMVIT kundgemacht (vgl. BGBl. III Nr. 96/2001 und BGBl. III Nr. 265/2002). Die Anlagen können daher nicht dokumentiert werden.“ Dazu die Anmerkungen 1 und 2 der Anlage: „Die Kundmachung der mit 1. Juli 2001 in Kraft tretenden Änderungen der Anlagen A und B … hat dadurch zu erfolgen, dass deren authentischer Wortlaut in französischer Sprache sowie die Übersetzung ins Deutsche zur öffentlichen Einsichtnahme beim Bundesministerium für Verkehr, Innovation und Technologie aufgelegt werden“ und ebenso für die ‚mit 1. Jänner 2003 in Kraft tretenden Änderungen‘. **Die Anlagen A und B stehen nicht im RIS:** Die Randnummern 2010 und 10 602 und der Abschnitt 1.5.1, auf die sich die Sondervereinbarungen stützen, sind deshalb nicht wörtlich belegbar; die Sätze der Prüfung behandeln sie nur als Zitat im Text der Kundmachung (`grundlage`), nie als Inhalt.
* **§ 2 Abs 2 BGBlG 1985 (Fassung `NOR12011373`, 24. 5. 1985 bis 31. 12. 1996):** „Ferner können auch sonstige Kundmachungen der Bundesregierung, der Bundesminister, des Präsidenten des Nationalrates, der Volksanwaltschaft und des Präsidenten des Rechnungshofes, sofern sie rechtsverbindlichen Inhalt haben oder ihre Verlautbarung im Bundesgesetzblatt in anderen Rechtsvorschriften angeordnet ist, im Bundesgesetzblatt verlautbart werden.“ Alle Widerrufe bis 1996 nennen im Eingang diese Vorschrift (‚Gemäß § 2 Abs. 2 des Bundesgesetzes über das Bundesgesetzblatt 1985, BGBl. Nr. 200, wird kundgemacht‘).
* **§ 2 Abs 1 lit. b und Abs 3 BGBlG 1985 (Fassung `NOR12011373`): die Verlautbarung von Staatsverträgen, die der Nationalrat nicht zu genehmigen hat.** Abs 1: „Das Bundesgesetzblatt ist bestimmt zur Verlautbarung: … b) der Staatsverträge einschließlich ihrer Übersetzung in die deutsche Sprache und der Erklärung des Beitrittes zu Staatsverträgen sowie darauf bezüglicher Beschlüsse nach Art. 49 Abs. 2, nach Art. 50 Abs. 2 oder darauf bezüglicher Anordnungen nach Art. 65 Abs. 1 zweiter Satz B-VG, jedoch mit Ausnahme solcher Staatsverträge, die der Genehmigung des Nationalrates nicht bedürfen und sich ihrem Inhalt nach ausschließlich an Verwaltungsbehörden wenden;“. Abs 3: „Außerdem können die nach Abs. 1 lit. b ausgenommenen Staatsverträge, die nach Abs. 1 lit. f ausgenommenen Verordnungen und die im Abs. 1 lit. i ausgenommenen Vereinbarungen des Bundes und der Länder untereinander im Bundesgesetzblatt verlautbart werden.“ Die Sondervereinbarungen nach Art. 4 Abs 3 ADR sind Vereinbarungen der zuständigen Behörden; ob und wie sie darunter fallen, **entscheidet die Gruppe nicht** (nicht modelliert, siehe unten). Die Gruppe führt sie, weil das RIS sie als Kundmachungen im Bundesgesetzblatt führt.
* **§ 2 Abs 5 Z 1 und 5 des Bundesgesetzblattes 1996 (BGBl. Nr. 660/1996; Fassungen `NOR12015589`, `NOR12016978`, `NOR40018124`, 1. 1. 1997 bis 31. 12. 2003):** „Das Bundesgesetzblatt III (BGBl. III) ist bestimmt zur Verlautbarung 1. der Staatsverträge einschließlich ihrer Übersetzung in die deutsche Sprache und der Erklärung des Beitrittes zu Staatsverträgen sowie darauf bezüglicher Beschlüsse nach Art. 49 Abs. 2, nach Art. 50 Abs. 2 oder darauf bezüglicher Anordnungen nach Art. 65 Abs. 1 zweiter Satz B-VG; … 5. von sonstigen Kundmachungen, die sich auf die in Z 1 und 2 genannten Rechtsvorschriften beziehen.“ Die **Widerrufe** ab 1997 stehen im Teil III und nennen im Eingang ‚Gemäß § 2 Abs. 5 Z 5 des Bundesgesetzes über das Bundesgesetzblatt 1996 (BGBlG), BGBl. Nr. 660‘. Die **Sondervereinbarungen** haben keinen Eingang: Ihr Wortlaut beginnt etwa ‚Multilaterale Vereinbarung M76 nach Rn. 10 602 des ADR über …‘ (`eingang := none`).
* **§ 2 Abs 6 des Bundesgesetzblattes 1996 (Fassung `NOR40018124`; Wortlaut in `NOR12015589` und `NOR12016978` gleich):** „Bei Staatsverträgen, die nicht nach Art. 50 B-VG zu genehmigen sind, … kann der Bundeskanzler durch Verordnung bestimmen, daß sie zur Gänze oder einzelne genau bezeichnete Teile nicht im Bundesgesetzblatt, sondern in anderer zweckentsprechender Weise, insbesondere durch Auflage bei geeigneten Stellen zur Einsicht während der Amtsstunden, kundzumachen sind.“ Abs 6 setzt voraus, dass es Staatsverträge gibt, die nicht nach Art. 50 B-VG zu genehmigen sind, und lässt für sie die Kundmachung durch Auflage zu; Abs 5 Z 1 nennt die Staatsverträge im Teil III ohne diese Einschränkung. Ob die Sondervereinbarungen darunter fallen, **entscheidet die Gruppe nicht**.
* **§ 5 Abs 1 Z 1 und 6 BGBlG 2004 (erste Fassung `NOR40045908`, 1. 1. 2004 bis 31. 1. 2012):** „Das Bundesgesetzblatt III (BGBl. III) ist bestimmt zur Verlautbarung 1. der Staatsverträge des Bundes einschließlich ihrer Übersetzung in die deutsche Sprache, der Beschlüsse des Nationalrates nach Art. 49 Abs. 2 und Art. 50 Abs. 2 B-VG, der Anordnungen des Bundespräsidenten nach Art. 65 Abs. 1 zweiter Satz B-VG sowie der Erklärungen des Beitritts zu solchen Staatsverträgen; … 6. sonstiger Kundmachungen oder Verordnungen, die eine in Z 1 oder Z 5 genannte Rechtsvorschrift betreffen.“ Die Fassung ab 19. 7. 2024 (`NOR40263273`) ändert in Z 1 den Verweis auf ‚Art. 49 Abs. 2 und Art. 50 Abs. 2 Z 4 B-VG‘; Z 6 ist gleich (vier mittlere Fassungen stehen als Dokumentnummern in den Daten, nicht im Wortlaut gelesen).
* **§ 4 Abs 1 BGBlG 1985 (Fassung `NOR12011375`, 24. 5. 1985 bis 31. 12. 1996):** „Soweit den Verlautbarungen im Bundesgesetzblatt ihrem Inhalt nach rechtsverbindende Kraft zukommt, beginnt diese, wenn in ihnen oder verfassungsmäßig nicht anderes bestimmt ist, nach Ablauf des Tages der Kundmachung; als solcher gilt der Tag, an dem das Stück des Bundesgesetzblattes, das die Verlautbarung enthält, herausgegeben und versendet wird.“ Ebenso § 4 Abs 1 des Bundesgesetzblattes 1996 (`NOR12015591`, ‚… als solcher gilt der Tag, an dem das Bundesgesetzblatt, das die Verlautbarung enthält, herausgegeben und versendet wird‘).
* **§ 11 Abs 1 BGBlG 2004 (Fassung `NOR40045914`):** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert; die Datei sagt bei jeder Prüfung, welche Art sie ist (nach den Review-Befunden der Vorlagen):

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat, am Text und am Gesetzblatt zu prüfen): Beginn der Rechtsverbindlichkeit nach dem Bundesgesetzblattgesetz der Zeit (`inkraftStimmt`: nach Ablauf des Tages der Kundmachung, für die Widerrufe; bei den Sondervereinbarungen nicht anwendbar, dort `offen`) und der Teil des Bundesgesetzblatts (`teilPasst`: Staatsverträge und
  sonstige darauf bezügliche Kundmachungen im Teil III ab 1. 1. 1997, davor im ungeteilten Bundesgesetzblatt).
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß; die Norm verbietet es nicht oder die Rechtsfolge ist offen): der Eingang nennt das Bundesgesetzblattgesetz der Zeit (`eingangPasst`; die Kundmachung nennt es selbst, ein Tippfehler im Jahr ist kein Rechtsverstoß), die Reihenfolge der Tage (`reihenfolgeStimmt`: Schreiben, Außerkrafttreten, Kundmachung),
  die Kundmachung nach dem Inkrafttreten (`inkraftNachAusgabe`: bei zehn Sondervereinbarungen 1995 und 1996 und bei M 368 nennt der Text das Inkrafttreten vor dem Ausgabetag; ob und wann innerstaatlich Verbindlichkeit eintritt, ist nicht modelliert), die Zahl der Vereinbarungen im Titel (`zahlStimmt`), die Unterzeichnung vor der Kundmachung (`unterzeichnetVorAusgabe`), das Ende der Geltung im Wortlaut gleich dem des RIS
  (`endeWieRis`), die Geltungsdauer nicht über einer Grenze (`laufzeitHoechstens`, Grenze als Eingabe ohne Voreinstellung: die Regel der Anlage A und B steht nicht im RIS), die Grundlage im ADR nach der Struktur der Anlagen zur Zeit der Kundmachung (`grundlageZurZeit`, Zeitpunkt der Umstellung als Eingabe) und kein doppelter Widerruf (`widerrufEinmal`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS): Jahrgang des Gesetzblatts gleich dem Jahr des Ausgabetags (`jahrgangPasst`), jede widerrufene Vereinbarung und die Fußnote sind älter als die Kundmachung (`widerrufAelter`, `fussnoteAelter`), kein Beitritt vor der Vereinbarung (`beitrittNichtAelter`), die Kundmachungen des Geltungsbereichs im Kopf stimmen mit der Staatenliste überein (`geltungsbereichStimmt`), die Seite des Widerrufs passt zum Schreiben (`seitePasst`), die Staatenliste enthält Österreich und stimmt bei den Sondervereinbarungen mit den eigenen Beitritten überein (`staatenPasst`), die Ressortbezeichnung wechselt nur in der Reihenfolge der Zeit (`stelleFolgt`).
* **Ratschen** (keine Rechtssätze; sie halten den Stand der Daten fest und fallen mit jeder Änderung des Bestands): Anzahl der Kundmachungen je Art und der Zahl der gelesenen Angaben in der Prüfung.

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (das Muster hat die Angabe nicht sicher gelesen, oder das RIS führt sie nicht) und ‚nicht anwendbar‘ (ein Widerruf hat keine Unterzeichnung, eine Sondervereinbarung keinen Eingang). Der Zähler der Sätze trennt beides nicht; bei den Gegenproben steht jeweils, welches gemeint ist.

## Befunde

Siehe `AustrianLawLean/Gruppen/AdrKundmachungenPruefung.lean`.

## Nicht modelliert

* **Die Einordnung der Sondervereinbarungen** (Vereinbarungen der zuständigen Behörden nach Art. 4 Abs 3 ADR, Verwaltungsübereinkommen, nicht vom Nationalrat genehmigt) und damit, ob und wann sie **innerstaatlich** verbindlich werden: § 2 Abs 1 lit. b und Abs 3 BGBlG 1985 und § 2 Abs 5 Z 1 mit Abs 6 des Bundesgesetzblattes 1996 sehen die Verlautbarung nicht genehmigter Staatsverträge vor beziehungsweise lassen sie zu; die Sondervereinbarungen sind dort **nicht** ausdrücklich genannt. Der Text der Kundmachung nennt das Inkrafttreten selbst (zum Beispiel RIS-Kopf: ‚Die Vereinbarung ist mit 25. Juli 1995 in Kraft getreten‘), das ist eine Mitteilung des völkerrechtlichen Inkrafttretens, keine Aussage über die innerstaatliche Verbindlichkeit. Die Gruppe führt die Tage nur (`inkraftNachAusgabe`, Hinweis).
* Der Inhalt der Sondervereinbarungen (die Abweichungen vom ADR, die Güter und Bedingungen): Prosa, nicht erfasst; die Randnummern 2010, 10 602 und der Abschnitt 1.5.1 des ADR sind im RIS nicht dokumentiert (Anl. 1 zum ADR, Anmerkung oben).
* Die Zuständigkeit des kundmachenden Bundesministers nach dem Bundesministeriengesetz 1986 (die Ressortnamen wechseln von ‚öffentliche Wirtschaft und Verkehr‘ zu ‚Wissenschaft und Verkehr‘): der Name steht als Wortlaut (`stelle`), geprüft wird nicht.
* Die Sondervereinbarungen und Kundmachungen zu Sondervereinbarungen der Jahre 2004 bis 2026, die das RIS nur im Bundesgesetzblatt authentisch führt (die Titelsuche in ‚BGBl. authentisch‘ nach ‚Multilaterale Vereinbarung‘, ‚Sondervereinbarung‘ und ‚ADR‘ findet 216 solche Kundmachungen mit 76 verschiedenen Nummern von M 100 bis M 368, darunter Kundmachungen des Geltungsbereichs; nicht auf Vollständigkeit geprüft): Nur M 361 und M 368 stehen im konsolidierten Bestand. Die Lücke steht im Bericht.
* Dass eine Sondervereinbarung dem Generalsekretär der Vereinten Nationen mitgeteilt wurde (Art. 4 Abs 3 zweiter Satz ADR): steht in keiner Kundmachung.
* Berichtigungen der Kundmachungen; die Kundmachungen der Änderungen der Anlagen A und B des ADR (BGBl. III Nr. 156/2004 und später) und des Geltungsbereichs des ADR selbst: Sie haben keinen Kurztitel ‚ADR …‘ im konsolidierten Bestand der Gruppe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Kundmachungen zum ADR (Art. 4 Abs 3 ADR, § 2 Abs 2 BGBlG 1985, § 2 Abs 5 BGBlG 1996, § 5 BGBlG 2004, § 4 BGBlG 1985, § 4 BGBlG 1996, § 11 BGBlG 2004) | `Kundmachung`, `inkraftStimmt`, `teilPasst`, `eingangPasst`, `reihenfolgeStimmt`, `widerrufAelter`, `geltungsbereichStimmt`, `widerrufEinmal`

namespace AustrianLawLean.Gruppen.AdrKundmachungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Gruppen

/-- Die Art der Kundmachung: Widerruf einer Sondervereinbarung durch Schreiben und Bestätigung (`widerruf`), Kundmachung, dass die Vereinbarung ‚für obsolet erklärt‘ wurde (`obsolet`: meist ohne Schreiben, weil Änderungen der Anlagen A und B
des ADR sie überholt haben; einmal mit Schreiben der anderen Seite, BGBl. Nr. 232/1996, einmal durch eine neuere Vereinbarung, BGBl. Nr. 634/1996), oder die Sondervereinbarung selbst (`vereinbarung`). -/
inductive Art where
  | widerruf
  | obsolet
  | vereinbarung
  deriving DecidableEq, Repr

/-- Woher der Tag der Kundmachung stammt: ‚BGBl. authentisch‘ (`bgblAuth`, ab 2004) oder der Kopf des gedruckten Stücks im RIS (`bgblPdf`). -/
inductive Beleg where
  | bgblAuth
  | bgblPdf
  deriving DecidableEq, Repr

/-- Von wem der Widerruf ausgeht, nach dem Wortlaut: von Österreich (`oesterreich`), von einem anderen Staat (`andere`, auch ‚seitens der Bundesrepublik Deutschland mit Schreiben … für obsolet erklärt‘), oder die Vereinbarung ist obsolet (`obsolet`: kein Schreiben). -/
inductive Seite where
  | oesterreich
  | andere
  | obsolet
  deriving DecidableEq, Repr

/-- Der Eingang einer Kundmachung des Bundesministers: ‚Gemäß § 2 Abs. 2 des Bundesgesetzes über das Bundesgesetzblatt 1985‘ (Paragraph 2, Absatz 2, keine Ziffer, Jahr 1985) oder ‚§ 2 Abs. 5 Z 5 … Bundesgesetzblatt 1996‘. -/
structure Eingang where
  paragraph : Nat
  absatz : Nat
  ziffer : Option Nat
  jahr : Nat
  deriving DecidableEq, Repr

/-- Eine Fassung einer Vorschrift über das Bundesgesetzblatt: die Dokumentnummer des RIS, der erste Tag und der letzte Tag (`none`: geltend). -/
structure Fassung where
  nor : String
  von : Datum
  bis : Option Datum
  deriving DecidableEq, Repr

/-- Die Fassungen der Vorschriften über das Bundesgesetzblatt, wie das RIS sie führt: was kundzumachen ist und in welchem Teil (`kundmachung`: § 2 BGBlG 1985, § 2 Bundesgesetzblatt 1996, § 5 BGBlG 2004) und wann die Rechtsverbindlichkeit beginnt (`beginn`:
§ 4 Abs 1 BGBlG 1985, § 4 Abs 1 Bundesgesetzblatt 1996, § 11 Abs 1 BGBlG 2004). -/
structure Rechtsgrundlagen where
  kundmachung : List Fassung
  beginn : List Fassung
  deriving Repr

/-- Eine Instanz der Gruppe: eine Kundmachung zum ADR. `titel` ist der Kurztitel des RIS; `fundstelle` das Gesetzblatt; `art` die Art (`none`: nicht gelesen); `ausgabe` der Tag der Kundmachung (Ausgabetag des Stücks) und `ausgabeBeleg` sein Beleg; `inkraft` das Inkrafttretensdatum
des RIS; `ausserRis` das Ende der Geltung im RIS; `stelle` das Ressort des kundmachenden Bundesministers nach dem Langtitel; `datiert` der Tag der Kundmachung des Ministers nach dem Langtitel (‚vom 26. Jänner 1990‘); `eingang` der Eingang; `nummer` die Nummer der Sondervereinbarung (‚M76‘); `grundlage` die
Randnummern oder der Abschnitt des ADR, auf die sich die Vereinbarung stützt; `staaten` die beteiligten Staaten (`none`: nicht sicher gelesen); `zahlImTitel` die Zahl der widerrufenen Vereinbarungen im Titel; `widerrufene` die Fundstellen der widerrufenen Vereinbarungen; `fussnote` die Fundstelle der Fußnote (bei ‚obsolet‘ die Kundmachung, auf Grund derer die Vereinbarung obsolet wurde: meist die Änderung des ADR, bei BGBl. Nr. 634/1996 eine neuere Vereinbarung, BGBl. Nr. 525/1996); `seite` von wem der Widerruf ausgeht; `schreiben` der Tag des Schreibens, mit dem widerrufen wurde; `ausserKraft` der Tag des Außerkrafttretens nach dem Wortlaut; `unterzeichnet` der Tag der Unterzeichnung durch Österreich und `unterzeichner` die der anderen Staaten;
`geltungAb` und `geltungBis` die Geltungsdauer nach dem Wortlaut; `beitritte` die Staaten mit der Kundmachung, in der ihr Beitritt steht; `geltungsbereich` die Kundmachungen des Geltungsbereichs im Kopf des RIS; `geaendertDurch` die Änderung des RIS (`none`: keine). -/
structure Kundmachung where
  titel : String
  fundstelle : Bgbl
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  art : Option Art
  ausgabe : Option Datum
  ausgabeBeleg : Option Beleg
  inkraft : Datum
  ausserRis : Option Datum
  stelle : Option String
  datiert : Option Datum
  eingang : Option Eingang
  nummer : Option String
  grundlage : List String
  staaten : Option (List String)
  zahlImTitel : Option Nat
  widerrufene : List Bgbl
  fussnote : Option Bgbl
  seite : Option Seite
  schreiben : Option Datum
  ausserKraft : Option Datum
  unterzeichnet : Option Datum
  unterzeichner : List (String × Datum)
  geltungAb : Option Datum
  geltungBis : Option Datum
  beitritte : List (String × Bgbl)
  geltungsbereich : List Bgbl
  geaendertDurch : Option String
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun k => p k == w).length

/-- Aus den vorhandenen Einzelergebnissen (`some b`) wird `ja`, wo alle `true` sind, `nein`, wo eines `false` ist, und `offen`, wo keines vorhanden ist (nichts gelesen oder nicht anwendbar). -/
def vorhandene (l : List (Option Bool)) : Wertung :=
  let v := l.filterMap id
  if v.isEmpty then offen else ofBool (v.all id)

/-! ## Fassungen der Vorschriften über das Bundesgesetzblatt -/

/-- Die Fassung gilt am Tag `d`: nicht vor `von` und nicht nach `bis`. -/
def Fassung.gilt (f : Fassung) (d : Datum) : Bool :=
  Datum.le f.von d && (match f.bis with | some b => Datum.le d b | none => true)

/-- Die Fassung der Liste, die am Tag `d` gilt (`none`: keine). -/
def fassungAm (l : List Fassung) (d : Datum) : Option Fassung :=
  l.find? (·.gilt d)

/-- Die Fassungen sind lückenlos und ohne Überschneidung: jede endet am Tag vor dem Beginn der nächsten, nur die letzte hat kein Ende. -/
def lueckenlos : List Fassung → Bool
  | [] => true
  | [f] => f.bis.isNone
  | f :: g :: rest =>
    (match f.bis with | some b => g.von == Datum.folgetag b | none => false) && lueckenlos (g :: rest)

/-- Seit diesem Tag teilt sich das Bundesgesetzblatt in die Teile I, II und III: § 2 Abs 5 des Bundesgesetzblattes 1996 (BGBl. Nr. 660/1996) in der Fassung `NOR12015589`, 1. 1. 1997. -/
def teileSeit : Datum := ⟨1997, 1, 1⟩

/-- Seit diesem Tag gilt das Bundesgesetzblattgesetz 2004 (BGBl. I Nr. 100/2003): § 5 in der Fassung `NOR40045908`, 1. 1. 2004. -/
def bgblg2004Seit : Datum := ⟨2004, 1, 1⟩

/-! ## Fundstelle, Kundmachung und Inkrafttreten -/

/-- Die Fundstelle `a` ist älter als `b`: früherer Jahrgang, oder im selben Jahrgang und Teil die kleinere Nummer. Im selben Jahrgang in verschiedenen Teilen ist die Reihenfolge nicht entscheidbar (`none`). -/
def aelterAls (a b : Bgbl) : Option Bool :=
  if a.jahr < b.jahr then some true
  else if b.jahr < a.jahr then some false
  else if a.teil == b.teil then some (a.nr < b.nr)
  else none

/-- **Konsistenz des Bestands:** Der Jahrgang der Fundstelle ist das Jahr des Tages der Kundmachung (die Ausgabe des Stücks liegt im Jahr des Bundesgesetzblatts): `ja`; sonst `nein` (Datenfehler); `offen`, wo der Ausgabetag nicht gelesen ist. -/
def jahrgangPasst (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | some a => ofBool (k.fundstelle.jahr == a.jahr)
  | none => offen

/-- **Rechtssatz (Beginn der Rechtsverbindlichkeit):** Ein Widerruf (Art `widerruf` oder `obsolet`) tritt, wo er nichts anderes bestimmt, nach Ablauf des Tages der Kundmachung in Kraft (§ 4 Abs 1 BGBlG 1985 und des Bundesgesetzblattes 1996, § 11 Abs 1 BGBlG 2004), also am Folgetag des Ausgabetags: `ja`, wo das RIS
dieses Inkrafttreten führt; `nein`, wo nicht (Datenfehler oder anderes Inkrafttreten, Kandidat, am Stück zu prüfen). Die Fassung der Vorschrift am Tag der Ausgabe muss im RIS stehen, sonst `offen`. Die Widerrufe nennen kein eigenes Datum des Inkrafttretens (das ‚Außerkrafttreten‘ der Vereinbarung ist ein anderer
Zeitpunkt). **Annahme:** Die Kundmachung eines Widerrufs hat rechtsverbindlichen Inhalt (§ 4 Abs 1 gilt nur, ‚soweit … rechtsverbindende Kraft zukommt‘; die Widerrufe berufen sich selbst auf § 2 Abs 2 BGBlG 1985, dessen Voraussetzung rechtsverbindlicher Inhalt oder eine Anordnung ist, und die Vereinbarung ist laut Text schon vorher außer Kraft getreten); nimmt man das nicht an, ist der Satz gegenstandslos. Für die Sondervereinbarungen (Art `vereinbarung`) wird kein Beginn der Rechtsverbindlichkeit geprüft: `offen` (nicht anwendbar; ob und wann sie innerstaatlich verbindlich werden, ist nicht modelliert). Bei sechs davon (BGBl. III Nr. 143, 144 und 159/1998, 14/1999, 20/2003, 41/2025) liegt das Inkrafttreten im RIS genau am Folgetag des Ausgabetags, also wie bei einer Kundmachung ohne eigene Bestimmung; das ist eine Beobachtung, keine Prüfung. -/
def inkraftStimmt (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.art, k.ausgabe with
  | some .vereinbarung, _ => offen
  | some _, some a => match fassungAm r.beginn a with
    | some _ => ofBool (k.inkraft == Datum.folgetag a)
    | none => offen
  | _, _ => offen

/-- **Hinweis (`nein` ist kein Verstoß):** Das Inkrafttreten nach dem RIS liegt nach dem Tag der Kundmachung (Ausgabetag): `ja`; liegt es vor dem Ausgabetag, `nein` (bei den Sondervereinbarungen von 1995 und 1996 und bei M 368 nennt der Text das Inkrafttreten vor dem Erscheinen des Stücks; das ist die Mitteilung eines völkerrechtlichen Inkrafttretens, **kein Satz über die innerstaatliche Verbindlichkeit**, die nicht modelliert ist); `offen`, wo der Ausgabetag fehlt. -/
def inkraftNachAusgabe (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | some a => ofBool (Datum.lt a k.inkraft)
  | none => offen

/-- **Rechtssatz (Teil des Bundesgesetzblatts):** Bis 31. 12. 1996 steht die Kundmachung im ungeteilten Bundesgesetzblatt (`alt`), ab 1. 1. 1997 ist ihr Ort der Teil III (Staatsverträge und sonstige Kundmachungen, die sich auf sie beziehen: § 2 Abs 5 Z 1 und 5 des Bundesgesetzblattes 1996, § 5 Abs 1 Z 1 und 6 BGBlG 2004):
`ja`, wo der Teil zum Ausgabetag passt; `nein`, wo nicht; `offen`, wo der Ausgabetag fehlt oder das RIS für ihn keine Fassung führt. -/
def teilPasst (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | some a => match fassungAm r.kundmachung a with
    | some _ => ofBool (k.fundstelle.teil == if Datum.lt a teileSeit then BglTeil.alt else BglTeil.iii)
    | none => offen
  | none => offen

/-! ## Eingang und kundmachende Stelle -/

/-- Der Eingang, den die Vorschrift der Zeit verlangt: bis 31. 12. 1996 § 2 Abs 2 des Bundesgesetzblattgesetzes 1985, 1997 bis 2003 § 2 Abs 5 Z 5 des Bundesgesetzblattes 1996 (BGBl. Nr. 660/1996); nach 2003 ist kein Eingang erfasst (`none`). -/
def eingangErwartet (r : Rechtsgrundlagen) (a : Datum) : Option Eingang :=
  match fassungAm r.kundmachung a with
  | none => none
  | some f =>
    if Datum.lt f.von teileSeit then some ⟨2, 2, none, 1985⟩
    else if Datum.lt f.von bgblg2004Seit then some ⟨2, 5, some 5, 1996⟩
    else none

/-- **Hinweis (`nein` ist kein Verstoß):** Der Eingang der Kundmachung nennt die Vorschrift, die am Tag der Kundmachung galt (‚§ 2 Abs. 2 des Bundesgesetzes über das Bundesgesetzblatt 1985‘ bis 1996; ‚§ 2 Abs. 5 Z 5 … 1996‘ von 1997 bis 2003): `ja`; nennt er eine andere (etwa ein anderes Jahr: ein Schreibfehler im RIS, der Text ist am Stück
zu prüfen), `nein`. `offen`, wo kein Eingang gelesen ist, bei Sondervereinbarungen (sie haben keinen Eingang: nicht anwendbar) und wo die Vorschrift der Zeit nicht erfasst ist. -/
def eingangPasst (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.art, k.eingang, k.ausgabe with
  | some .vereinbarung, _, _ => offen
  | _, some e, some a => match eingangErwartet r a with
    | some x => ofBool (e == x)
    | none => offen
  | _, _, _ => offen

/-! ## Reihenfolge der Tage -/

/-- **Hinweis (`nein` ist kein Verstoß):** Die Tage eines Widerrufs liegen in der Reihenfolge: das Schreiben nicht nach dem Außerkrafttreten der Vereinbarung, das Außerkrafttreten und der Tag der Kundmachung des Ministers (`datiert`) nicht nach dem Ausgabetag des Stücks (die Kundmachung gibt das Außerkrafttreten bekannt, sie ist
nicht rückwirkend). `ja`, wo alle vorhandenen Paare so liegen; `nein`, wo ein Paar nicht so liegt (auffällig: Schreibfehler im Datum des RIS, am Stück zu prüfen); `offen`, wo kein Paar zu vergleichen ist. -/
def reihenfolgeStimmt (k : Kundmachung) : Wertung :=
  let schreibenVorEnde := match k.schreiben, k.ausserKraft with
    | some s, some e => some (Datum.le s e)
    | _, _ => none
  let endeVorAusgabe := match k.ausserKraft, k.ausgabe with
    | some e, some a => some (Datum.le e a)
    | _, _ => none
  let datiertVorAusgabe := match k.datiert, k.ausgabe with
    | some d, some a => some (Datum.le d a)
    | _, _ => none
  vorhandene [schreibenVorEnde, endeVorAusgabe, datiertVorAusgabe]

/-! ## Widerrufene Vereinbarungen -/

/-- **Konsistenz des Bestands:** Jede widerrufene Vereinbarung ist älter als die Kundmachung des Widerrufs: `ja`; ist eine nicht älter (auch dieselbe), `nein` (Datenfehler); `offen`, wo keine gelesen ist oder die Reihenfolge im selben Jahrgang in verschiedenen Teilen nicht entscheidbar ist. -/
def widerrufAelter (k : Kundmachung) : Wertung :=
  if k.widerrufene.isEmpty then offen
  else k.widerrufene.foldl (fun r w => und r (match aelterAls w k.fundstelle with | some b => ofBool b | none => offen)) ja

/-- **Konsistenz des Bestands:** Die Fußnote der Kundmachung (bei ‚obsolet‘ die Kundmachung der Änderung des ADR, die die Vereinbarung obsolet gemacht hat, einmal, BGBl. Nr. 634/1996, die einer neueren Vereinbarung) ist älter als die Kundmachung: `ja`; sonst `nein`; `offen`, wo es keine Fußnote gibt (nicht anwendbar). -/
def fussnoteAelter (k : Kundmachung) : Wertung :=
  match k.fussnote with
  | some f => match aelterAls f k.fundstelle with
    | some b => ofBool b
    | none => offen
  | none => offen

/-- **Hinweis (`nein` ist kein Verstoß):** Die Zahl der widerrufenen Vereinbarungen im Titel (‚Widerruf von elf Vereinbarungen‘; ohne Zahl eine) ist die Zahl der im Wortlaut aufgezählten Fundstellen: `ja`; sonst `nein` (auffällig: der Titel oder das Muster zählt anders). `offen`, wo keine Fundstelle gelesen ist
oder die Kundmachung kein Widerruf ist (nicht anwendbar). -/
def zahlStimmt (k : Kundmachung) : Wertung :=
  match k.art with
  | some .vereinbarung => offen
  | _ => if k.widerrufene.isEmpty then offen else ofBool (k.widerrufene.length == k.zahlImTitel.getD 1)

/-- Die Fundstelle `w` wird von einer anderen Kundmachung der Liste als `k` widerrufen. -/
def sonstWiderrufen (l : List Kundmachung) (k : Kundmachung) (w : Bgbl) : Bool :=
  l.any fun k' => k'.fundstelle != k.fundstelle && k'.widerrufene.contains w

/-- **Hinweis (`nein` ist kein Verstoß):** Keine Vereinbarung wird von zwei Kundmachungen der Liste widerrufen: `ja`; wird eine von einer anderen Kundmachung noch einmal widerrufen, `nein` (auffällig: Doppelgänger im Bestand oder Schreibfehler in der Fundstelle). `offen`, wo `k` nichts widerruft. -/
def widerrufEinmal (l : List Kundmachung) (k : Kundmachung) : Wertung :=
  if k.widerrufene.isEmpty then offen else ofBool (!(k.widerrufene.any (sonstWiderrufen l k)))

/-! ## Sondervereinbarungen -/

/-- **Hinweis (`nein` ist kein Verstoß):** Alle Unterzeichnungstage (Österreichs und der anderen Staaten) liegen nicht nach dem Tag der Kundmachung: `ja`; liegt einer danach, `nein` (auffällig: Schreibfehler im Datum des RIS). `offen`, wo keine Unterzeichnung gelesen ist (nicht anwendbar bei den Widerrufen). -/
def unterzeichnetVorAusgabe (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | none => offen
  | some a =>
    let alle := (k.unterzeichnet.toList ++ k.unterzeichner.map (·.2))
    if alle.isEmpty then offen else ofBool (alle.all (Datum.le · a))

/-- **Hinweis (`nein` ist kein Verstoß):** Das Ende der Geltung im Wortlaut (‚gilt … bis zum …‘) ist das Ende der Geltung im RIS: `ja`; weichen sie ab, `nein` (auffällig: das RIS führt den Tag vor oder nach dem Wortlaut, Kandidat für einen Fehler im RIS, am Stück zu prüfen). `offen`, wo entweder kein Ende im Wortlaut gelesen ist oder das RIS keines führt. -/
def endeWieRis (k : Kundmachung) : Wertung :=
  match k.geltungBis, k.ausserRis with
  | some b, some r => ofBool (b == r)
  | _, _ => offen

/-- **Hinweis (`nein` ist kein Verstoß):** Die Geltungsdauer (vom Beginn nach dem Wortlaut oder dem Inkrafttreten bis zum Ende nach dem Wortlaut oder dem RIS) ist nicht länger als `jahre` Jahre: `ja`, `nein` wo länger; `offen`, wo kein Ende bekannt ist. Die Grenze ist **Eingabe ohne Voreinstellung**:
Die Regel, an die man denken könnte (Geltung der Vereinbarungen höchstens fünf Jahre), steht in Randnummer 10 602 beziehungsweise Abschnitt 1.5.1 des ADR, und die Anlagen A und B stehen nicht im RIS (Anl. 1 zum ADR, Anmerkung). -/
def laufzeitHoechstens (jahre : Nat) (k : Kundmachung) : Wertung :=
  match k.geltungBis.orElse (fun _ => k.ausserRis) with
  | some bis => ofBool (Datum.le bis (Datum.plusJahre (k.geltungAb.getD k.inkraft) jahre))
  | none => offen

/-- Die Grundlage im ADR ist ein Abschnitt (‚Abschnitt 1.5.1‘), nicht eine Randnummer (‚Rn. 2010‘). -/
def istAbschnitt (g : String) : Bool := g.startsWith "Abschnitt"

/-- **Hinweis (`nein` ist kein Verstoß):** Die Grundlage im ADR nennt die Struktur der Anlagen A und B zur Zeit der Kundmachung: Eine Randnummer (‚Rn. 2010‘) steht vor dem Tag `umstellung` (die Struktur der Anlagen wurde nach der Anmerkung der Anl. 1 zum ADR 2001 oder 2003 vollkommen geändert, Änderungen
mit Wirkung vom 1. 7. 2001 und 1. 1. 2003), ein Abschnitt (‚Abschnitt 1.5.1‘) ab diesem Tag. `ja`, wo jede Grundlage der Kundmachung zur Zeit passt; `nein`, wo nicht; `offen`, wo keine Grundlage oder kein Ausgabetag gelesen ist. Der Tag `umstellung` ist **Eingabe ohne Voreinstellung** (die Anmerkung nennt ihn nicht eindeutig). -/
def grundlageZurZeit (umstellung : Datum) (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | none => offen
  | some a =>
    if k.grundlage.isEmpty then offen
    else ofBool (k.grundlage.all fun g => istAbschnitt g == Datum.le umstellung a)

/-- **Konsistenz des Bestands:** Kein Staat tritt mit einer Kundmachung bei, die älter ist als die Vereinbarung selbst: `ja`; sonst `nein` (Datenfehler); `offen`, wo keine Beitritte gelesen sind (die meisten Widerrufe, nicht anwendbar). -/
def beitrittNichtAelter (k : Kundmachung) : Wertung :=
  if k.beitritte.isEmpty then offen
  else ofBool (k.beitritte.all fun (_, b) => aelterAls b k.fundstelle != some true)

/-- **Konsistenz des Bestands:** Die Kundmachungen des Geltungsbereichs im Kopf des RIS (‚K – Geltungsbereich‘) sind genau die Fundstellen der Staatenliste, soweit diese nicht die Vereinbarung selbst sind (jeder Eintrag der Staatenliste mit einer anderen Fundstelle steht im Kopf, jeder Eintrag im Kopf kommt in der Staatenliste vor): `ja`; sonst
`nein` (Lücke oder Datenfehler im RIS). `offen`, wo keine Staatenliste gelesen ist (nicht anwendbar bei den Widerrufen). -/
def geltungsbereichStimmt (k : Kundmachung) : Wertung :=
  if k.beitritte.isEmpty then offen
  else
    let fremd := (k.beitritte.map (·.2)).filter (· != k.fundstelle)
    ofBool (fremd.all k.geltungsbereich.contains && k.geltungsbereich.all fremd.contains)

/-! ## Felder des Wortlauts: Seite, Staaten, Ressort -/

/-- Keine Zeichenkette kommt in der Liste zweimal vor. -/
def ohneWiederholung : List String → Bool
  | [] => true
  | x :: r => !r.contains x && ohneWiederholung r

/-- **Konsistenz des Bestands (keine Rechtsaussage):** Die Seite des Widerrufs passt zum Schreiben und zur Art: ‚obsolet‘ (`Seite.obsolet`) genau dort, wo die Kundmachung ‚obsolet‘ ist (`Art.obsolet`) und kein Schreiben nennt; ein Widerruf (`Art.widerruf`) hat nie die Seite ‚obsolet‘,
und eine ‚obsolet‘-Kundmachung mit Schreiben (BGBl. Nr. 232/1996: ‚seitens der Bundesrepublik Deutschland mit Schreiben … für obsolet erklärt‘) hat die Seite eines Staates: `ja`; sonst `nein` (Datenfehler). `offen`, wo die Seite nicht gelesen ist oder bei einer Sondervereinbarung (nicht anwendbar). -/
def seitePasst (k : Kundmachung) : Wertung :=
  match k.art, k.seite with
  | some .vereinbarung, _ => offen
  | some a, some s => ofBool ((s == Seite.obsolet) == (a == Art.obsolet && k.schreiben.isNone))
  | _, _ => offen

/-- **Konsistenz des Bestands (keine Rechtsaussage):** Die Staatenliste nennt Österreich, mindestens zwei Staaten und keinen doppelt; bei einer Sondervereinbarung mit Beitritten im Kopf des RIS sind die Staaten, deren Beitritt in der Kundmachung der Vereinbarung selbst steht, genau die anderen Staaten
der Liste (die Liste kommt aus dem Titel, die Beitritte aus dem Kopf des RIS: zwei Quellen): `ja`; sonst `nein` (Datenfehler). `offen`, wo keine Staatenliste gelesen ist. -/
def staatenPasst (k : Kundmachung) : Wertung :=
  match k.staaten with
  | none => offen
  | some l =>
    let eigene := (k.beitritte.filter (·.2 == k.fundstelle)).map (·.1)
    let andere := l.filter (· != "Österreich")
    let beitritteGleich := match k.art with
      | some .vereinbarung => eigene.isEmpty || (eigene.all andere.contains && andere.all eigene.contains)
      | _ => true
    ofBool (l.contains "Österreich" && 2 ≤ l.length && ohneWiederholung l && beitritteGleich)

/-- Die Reihenfolge der Ressortbezeichnungen im Bestand (Rang 0 bis 2): ‚öffentliche Wirtschaft und Verkehr‘, ‚Wissenschaft, Verkehr und Kunst‘, ‚Wissenschaft und Verkehr‘; andere Bezeichnungen haben keinen Rang. -/
def ressortRang (s : String) : Option Nat :=
  if s == "öffentliche Wirtschaft und Verkehr" then some 0
  else if s == "Wissenschaft, Verkehr und Kunst" then some 1
  else if s == "Wissenschaft und Verkehr" then some 2
  else none

/-- **Konsistenz des Bestands (keine Rechtsaussage):** Die kundmachende Stelle (das Ressort des Bundesministers nach dem Langtitel) hat eine der bekannten Bezeichnungen, und die Bezeichnung wechselt nur in der Reihenfolge der Zeit: keine Kundmachung mit einem früheren Rang
ist nach einer mit einem späteren ausgegeben (die Zuständigkeit nach dem Bundesministeriengesetz ist nicht modelliert): `ja`; sonst `nein` (Datenfehler oder Schreibfehler im RIS). `offen`, wo Stelle oder Ausgabetag fehlen (die Sondervereinbarungen haben keine Stelle). -/
def stelleFolgt (l : List Kundmachung) (k : Kundmachung) : Wertung :=
  match k.stelle, k.ausgabe with
  | some s, some a =>
    match ressortRang s with
    | none => nein
    | some r => ofBool (l.all fun k' => match k'.stelle, k'.ausgabe with
        | some s', some a' => match ressortRang s' with
          | some r' => (!Datum.lt a' a || r' ≤ r) && (!Datum.lt a a' || r ≤ r')
          | none => true
        | _, _ => true)
  | _, _ => offen

end AustrianLawLean.Gruppen.AdrKundmachungen
