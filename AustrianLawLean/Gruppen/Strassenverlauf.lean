import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Bestimmungen des Straßenverlaufs‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Gruppe `strassenverlauf` (Seite „Kleine Vorschriften“) besteht aus den Verordnungen, die den Verlauf einer
Bundesstraße (Autobahn, Schnellstraße) oder einer Landesstraße in einem Abschnitt festlegen, ändern, verlegen oder aufheben (Typ V, Kurztitel mit ‚Straßenverlauf‘, dazu zwei
Verordnungen des Burgenlandes mit anderem Kurztitel). Das Schema ist starr: je Verordnung die Fundstelle (BGBl oder LGBl), der Tag der Kundmachung (Ausgabetag des Gesetzblatts,
nicht das Inkrafttreten im RIS), das Inkrafttreten nach dem RIS und nach dem Wortlaut, die verordnende Stelle, die Rechtsgrundlage aus dem Eingang, die Straße, die berührten
Gemeinden und Länder, der Abschnitt in Kilometern (nur, wo der Wortlaut ihn eindeutig nennt), der Verlauf als Wortlaut (Prosa, ohne Deutung) und die aufgehobenen früheren
Verordnungen. Die Instanzen stehen in `AustrianLawLean/Gruppen/StrassenverlaufDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze
Liste in `AustrianLawLean/Gruppen/StrassenverlaufPruefung.lean`. Diese Datei hat nur Schema, Belege und Prüffunktionen, damit die Daten sie importieren können.

Fassung: RIS, Bundesstraßengesetz 1971 (BStG 1971) § 4 in neun Fassungen, je mit dem Verordnungsgeber und der Form der Bestimmung (die Fassungen mit Beginn, Ende, Verordnungsgeber und Form stehen als
erzeugte Daten in `StrassenverlaufDaten.lean`, `rechtsgrundlagen`): `NOR12147774` (1. 1. 1994 bis 27. 3. 1997), `NOR12158116` (28. 3. 1997 bis 19. 8. 1999), `NOR12159440` (20. 8. 1999 bis 31. 3. 2002), `NOR40028890`
(1. 4. 2002 bis 31. 12. 2004), `NOR40059877` (1. 1. 2005 bis 9. 5. 2006), `NOR40077345` (10. 5. 2006 bis 22. 4. 2010), `NOR40117106` (23. 4. 2010 bis 12. 4. 2017), `NOR40188936` (13. 4. 2017 bis 27. 7. 2021) und `NOR40236005` (ab 28. 7. 2021, geltend; im RIS abgerufen für den Stichtag
16. Dezember 2026); die Verzeichnisse 1 und 2 des Bundesstraßengesetzes 1971 (Anlagen 1 und 2, Fassung vom Stichtag); Burgenländisches Straßengesetz 2005 § 4 (eine Fassung seit 1. 10. 2005, `LBG40005841`);
Bundesgesetzblattgesetz 2004 § 11 (`NOR40045914`, Stammfassung BGBl. I Nr. 100/2003); davor § 4 des Bundesgesetzblattgesetzes 1985 (`NOR12011375`, 24. 5. 1985 bis 31. 12. 1996) und § 4 des Bundesgesetzblattgesetzes 1996 (im RIS ‚Bundesgesetzblatt 1996‘, BGBl. Nr. 660/1996,
`NOR12015591`, 1. 1. 1997 bis 31. 12. 2003); die Anlage zu § 2 des Bundesministeriengesetzes 1986 in den Fassungen des Teils, der die Bundesstraßen einem Ressort zuweist (zwölf Fassungen von 21. 2. 1986 bis 30. 6. 2012, `bmg` in `StrassenverlaufDaten.lean`, zuerst `NOR12011691`,
zuletzt `NOR40103952`); § 34 Abs 4 und 5 des Bundesstraßengesetzes 1971 (`NOR40245719`, Übergangsrecht der Novelle BGBl. I Nr. 154/2004).

Zitate (Rechtsgrundlage):
* **§ 4 Abs 1 BStG 1971 (Fassung `NOR12147774`, 1. 1. 1994 bis 27. 3. 1997):** „Vor dem Bau einer neuen Bundesstraße und vor der Umlegung von Teilen einer bestehenden Bundesstraße hat der Bundesminister für wirtschaftliche Angelegenheiten unter Bedachtnahme auf die Bestimmungen der §§ 7 und 7a, die Wirtschaftlichkeit des Bauvorhabens, den Denkmalschutz und die Umweltverträglichkeit nach den Erfordernissen des Verkehrs und darüber hinaus der funktionellen Bedeutung des Straßenzuges sowie unter Bedachtnahme auf die Ergebnisse der Anhörung (Abs. 3 und 5) den Straßenverlauf im Rahmen der Verzeichnisse durch Festlegung der Straßenachse durch Verordnung zu bestimmen.“ Die weiteren Fassungen bis 31. 3. 2002 (`NOR12158116`, `NOR12159440`) nennen denselben Verordnungsgeber und dieselbe Form; die Fassung ab 1. 4. 2002 (`NOR40028890`) nennt ‚der Bundesminister für Verkehr, Innovation und Technologie‘ und weiter ‚durch Verordnung zu bestimmen‘.
* **§ 4 Abs 1 BStG 1971 (Fassung `NOR40059877`, 1. 1. 2005 bis 9. 5. 2006):** „Vor dem Bau einer neuen Bundesstraße oder ihrer Teilabschnitte oder vor der Zulegung einer zweiten Richtungsfahrbahn oder vor Ausbaumaßnahmen sonstiger Art an Bundesstraßen hat der Bundesminister für Verkehr, Innovation und Technologie über Antrag des Bundes (Bundesstraßenverwaltung) unter Bedachtnahme auf die Bestimmungen der §§ 7 und 7a, die Wirtschaftlichkeit des Bauvorhabens, die Umweltverträglichkeit und die Erfordernisse des Verkehrs, darüber hinaus die funktionelle Bedeutung des Straßenzuges sowie unter Bedachtnahme auf die Ergebnisse der Anhörung (Abs. 5) den Straßenverlauf im Rahmen der Verzeichnisse durch Festlegung der Straßenachse, im Falle eines Ausbaues durch Beschreibung, beides auf Grundlage eines konkreten Projektes, durch Bescheid zu bestimmen.“ Seit dieser Fassung steht in § 4 Abs 1 ‚durch Bescheid‘ (nicht mehr ‚durch Verordnung‘); die Fassungen `NOR40077345`, `NOR40117106` und `NOR40188936` behalten die Form.
* **§ 4 Abs 1 BStG 1971 (Fassung `NOR40236005`, ab 28. 7. 2021):** „Vor dem Bau einer neuen Bundesstraße oder ihrer Teilabschnitte oder vor der Zulegung einer zweiten Richtungsfahrbahn oder vor Ausbaumaßnahmen sonstiger Art an Bundesstraßen hat die Bundesministerin bzw. der Bundesminister für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie über Antrag des Bundes (Bundesstraßenverwaltung) unter Bedachtnahme auf die Bestimmungen der §§ 7 und 7a, die Umweltverträglichkeit und die Erfordernisse des Verkehrs, darüber hinaus die funktionelle Bedeutung des Straßenzuges sowie unter Bedachtnahme auf die Ergebnisse der Anhörung (Abs. 5) den Straßenverlauf im Rahmen der Verzeichnisse durch Festlegung der Straßenachse, im Falle eines Ausbaues durch Beschreibung, beides auf Grundlage eines konkreten Projektes, durch Bescheid zu bestimmen.“
* **§ 4 Abs 1a BStG 1971 (Fassung `NOR40236005`):** „Anschlussstellen, die im Zeitraum zwischen dem 10. Februar 1983 und dem 14. März 1999 errichtet wurden und für die keine Verordnung zur Bestimmung des Straßenverlaufes (§ 4 Abs. 1 in der im Zeitpunkt ihrer Errichtung geltenden Fassung) erlassen wurde, gelten als gemäß diesem Bundesgesetz genehmigt.“ Das Gesetz spricht also noch von der Verordnung nach der damals geltenden Fassung des Abs 1.
* **§ 4 Abs 5 und 6 Burgenländisches Straßengesetz 2005 (LGBl. Nr. 79/2005, `LBG40005841`, seit 1. 10. 2005 in einer Fassung):** „Landesstraßen B oder L sind solche, die durch Verordnung der Landesregierung zu solchen erklärt werden.“ (Abs 5) und „In einer solchen Verordnung ist der Verlauf der Straße durch Festlegung der Straßenachse zu bestimmen.“ (Abs 6).
* **Anlage zu § 2 des Bundesministeriengesetzes 1986, Teil C (Fassung `NOR12011691`, 21. 2. 1986 bis 31. 3. 1987):** „C. BUNDESMINISTERIUM FÜR BAUTEN UND TECHNIK 1. Verwaltung aller Bauten und Liegenschaften des Bundes einschließlich der Angelegenheiten des staatlichen Hochbaues, des Straßenbaues, des Wasserbaues“; ab 1. 4. 1987 steht der Straßenbau im Teil C ‚Bundesministerium für wirtschaftliche Angelegenheiten‘ (Fassung `NOR12011932`), ab 1. 4. 2000 im Teil K ‚Bundesministerium für Verkehr, Innovation und Technologie‘.
* **Anlage zu § 2 des Bundesministeriengesetzes 1986, Teil K (Fassung `NOR40103952`, 1. 2. 2009 bis 30. 6. 2012):** „4. Angelegenheiten der Bundesstraßen. Dazu gehören insbesondere auch Angelegenheiten des Straßenbaus.“
* **§ 4 Abs 1 BGBlG 1985 (Fassung `NOR12011375`, 24. 5. 1985 bis 31. 12. 1996):** „Soweit den Verlautbarungen im Bundesgesetzblatt ihrem Inhalt nach rechtsverbindende Kraft zukommt, beginnt diese, wenn in ihnen oder verfassungsmäßig nicht anderes bestimmt ist, nach Ablauf des Tages der Kundmachung; als solcher gilt der Tag, an dem das Stück des Bundesgesetzblattes, das die Verlautbarung enthält, herausgegeben und versendet wird.“
* **§ 4 Abs 1 des Bundesgesetzblattgesetzes 1996 (Fassung `NOR12015591`, 1. 1. 1997 bis 31. 12. 2003):** „Soweit den Verlautbarungen im Bundesgesetzblatt ihrem Inhalt nach rechtsverbindende Kraft zukommt, beginnt diese, wenn in ihnen oder verfassungsmäßig nicht anderes bestimmt ist, nach Ablauf des Tages der Kundmachung; als solcher gilt der Tag, an dem das Bundesgesetzblatt, das die Verlautbarung enthält, herausgegeben und versendet wird.“
* **§ 34 Abs 4 BStG 1971 (Fassung `NOR40245719`):** „Die §§ 4 Abs. 1 bis 5, 7a Abs. 1, 14 Abs. 4, 15, 26 Abs. 1 und 27 Abs. 3 dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 154/2004 treten am 1. Jänner 2005 in Kraft. Diese Bestimmungen sind jedoch auf Vorhaben nicht anzuwenden, für die bis zum 31. Dezember 2004 entweder a) das Anhörungsverfahren durch Kundmachung gemäß § 4 Abs. 5 oder b) das Feststellungsverfahren gemäß § 24 Abs. 3 UVP-G 2000 in der Fassung BGBl. I Nr. 50/2002 eingeleitet worden ist“; Abs 5 dehnt das für die Novelle BGBl. I Nr. 58/2006 auf Vorhaben aus, für die die öffentliche Auflage im Rahmen des Verfahrens zur Bestimmung des Straßenverlaufes vor dem Inkrafttreten der Novelle erfolgt ist.
* **§ 11 Abs 1 BGBlG 2004:** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“ Das Modell nimmt den Tag der Ausgabe aus ‚BGBl. authentisch‘ (ab 2004) oder aus dem Kopf des gedruckten Stücks (davor) des RIS (Ausgabedatum des Stücks, nicht das Inkrafttreten der Verordnung).

**Die Rechtsgrundlage wechselt:** Bis 31. 12. 2004 bestimmt § 4 Abs 1 BStG 1971 den Straßenverlauf ‚durch Verordnung‘ (Verordnungsgeber: Bundesminister für wirtschaftliche Angelegenheiten, ab 1. 4. 2002 für Verkehr, Innovation und Technologie). Ab 1. 1. 2005
steht dort ‚durch Bescheid‘; die Verordnungen aus 2005 bis 2009 liegen damit in Fassungen, die keine Verordnung mehr kennen. Das Übergangsrecht (§ 34 Abs 4 und 5 BStG 1971, oben zitiert) lässt für Vorhaben, deren Anhörungsverfahren bis 31. 12. 2004 eingeleitet war, das alte Recht zu: Die
Verordnungen aus 2005 bis 2009 nennen im Eingang eine Fassung des Gesetzes vor der Novelle (BGBl. I Nr. 95/2004), für die der Straßenverlauf noch ‚durch Verordnung‘ bestimmt wird. Die Form (`formWieFassung`) ist `ja`, wo die Fassung am Tag der Kundmachung ‚durch Verordnung‘ sagt oder wo sie ‚durch
Bescheid‘ sagt, der Eingang aber eine Fassung nennt, die vor 2005 noch ‚durch Verordnung‘ sagte; sonst `offen`. Ein `nein` gibt es nicht: ob ein Vorhaben unter das Übergangsrecht fällt, steht in keiner Verordnung. Das Verzeichnis der Bundesstraßen B führt das Gesetz nicht mehr (die B-Straßen sind 2002 und 2018 an die Länder übergegangen);
ob eine B- oder L-Straße ‚im Verzeichnis‘ steht, ist daher nicht prüfbar (`offen`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert; die Datei sagt bei jeder Prüfung, welche Art sie ist (nach den Review-Befunden der Vorlagen):

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat, am Text und am Gesetzblatt zu prüfen): die verordnende Stelle ist am Tag der Kundmachung zuständig (`organZustaendig`: `ja`, wo ihr Ressort das ist, das die Fassung von § 4 BStG 1971 nennt, oder das, dem das Bundesministeriengesetz 1986 die
  Bundesstraßen zuweist; `nein`, wo die Organart nicht passt oder das Ressort zu keiner dieser Fassungen passt; vor dem 1. 1. 1994 gilt nur das Bundesministeriengesetz, vor dem 21. 2. 1986 keine Quelle: `offen`), Inkrafttreten nach der Vorschrift des Bundesgesetzblattgesetzes der Zeit (`inkraftStimmt`: § 4 Abs 1 BGBlG 1985,
  § 4 Abs 1 des Bundesgesetzblattgesetzes 1996, § 11 Abs 1 BGBlG 2004, je ‚nach Ablauf des Tages der Kundmachung‘; Landesblatt und Verordnungen vor dem 24. 5. 1985 `offen`) und nicht vor der Kundmachung (`inkraftNachKundmachung`).
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß; die Norm verbietet es nicht oder die Rechtsfolge ist offen): die Fassung der Rechtsgrundlage nennt statt der Verordnung einen Bescheid, und der Eingang nennt keine Fassung davor (`formWieFassung`: dort nur `ja` oder `offen`), der Eingang nennt nicht § 4 Abs 1 BStG 1971 beziehungsweise
  § 4 Abs 5 und 6 Bgld. StrG 2005 (`eingangWieNorm`), die Straße steht nicht im heutigen Verzeichnis (`strasseImVerzeichnis`), Kurztitel und Langtitel nennen nicht dieselbe Straße (`strasseImLangtitel`; die Straße des Langtitels gilt dann, `strassenGelten`, und der Widerspruch steht als `titelHinweis` an der Verordnung, `widerspruchGemeldet`), eine spätere Verordnung legt denselben Abschnitt derselben Straße noch einmal fest, ohne die frühere aufzuheben (`abschnittEinmal`),
  die Verordnung ist nicht nach dem Tag der Kundmachung erlassen (`erlassenVorKundmachung`), jede Gemeinde der Karte steht im Langtitel oder im Wortlaut (`gemeindeImWortlaut`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS): Gesetzblatt passt zur verordnenden Stelle (`fundstellePasst`), jede aufgehobene Verordnung ist älter (`aufhebungAelter`) und nicht mehr im Bestand (`ersetztNichtImBestand`), die genannte Fassung des
  Gesetzes liegt nicht nach der Verordnung (`eingangFassungNichtSpaeter`).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (der Parser hat die Angabe nicht sicher gelesen oder das RIS führt sie nicht) und ‚nicht anwendbar‘ (die Verordnung hebt nichts auf, das Land hat ein anderes Gesetzblatt, die Straße hat kein Verzeichnis). Der Zähler der Sätze
trennt beides nicht; bei den Gegenproben steht jeweils, welches gemeint ist.

## Befunde

Siehe `AustrianLawLean/Gruppen/StrassenverlaufPruefung.lean`.

## Nicht modelliert

* Ob die Verordnung den Verlauf **richtig** festlegt, ob die Anhörung der berührten Länder und Gemeinden (§ 4 Abs 3 und 5) stattfand, ob die Planunterlagen aufliegen (§ 4 Abs 4) und ob die Umweltverträglichkeitsprüfung durchgeführt wurde: steht in keiner Verordnung (nur der Hinweis im Eingang, `grundlage.uvp`).
* Der Verlauf selbst (Beschreibung der Straßenachse, Plan-Kilometer, Anschlussstellen): Prosa, nur als Wortlaut (`verlauf`) erfasst; der Abschnitt in Kilometern (`abschnittKm`) nur, wo der Wortlaut genau einen Abschnitt ‚von km a bis km b‘ nennt.
* Die Fassungen von § 4 BStG 1971 vor dem 1. 1. 1994: Das RIS führt vor diesem Tag keine konsolidierte Fassung, deshalb ist die Form der Bestimmung dort `offen` (nicht gelesen); die Zuständigkeit ist über das Bundesministeriengesetz 1986 (ab 21. 2. 1986) trotzdem belegt, vor 1986 nicht.
* Die Landesstraßen des Landes Salzburg (23 Umlegungs- und Trassenverordnungen der Landesregierung nach dem Salzburger Landesstraßengesetz, anderes Titelschema ‚Umlegung‘): nicht in der Gruppe, siehe Bericht.
* Die Gesetzblattnummern der Verordnungen vor 1997, die in beiden Zählungen (BGBl. Nr. und Stück) vorkommen, und die Ausgabe von Berichtigungen.
* Verordnungen, die das RIS als aufgehoben führt (rund 200, überwiegend BGBl. I Nr. 61/2018): nicht im Bestand; die Lücke steht im Bericht.
* Die Landesstraßenverordnung des Burgenlandes (Verzeichnis der Landesstraßen), die nicht den Verlauf eines Abschnitts bestimmt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Verordnungen zur Bestimmung des Straßenverlaufs (§ 4 BStG 1971, § 4 Bgld. StrG 2005, Anlage zu § 2 BMG 1986, § 4 BGBlG 1985, § 4 BGBlG 1996, § 11 BGBlG 2004) | `Verordnung`, `organZustaendig`, `inkraftStimmt`, `formWieFassung`, `fundstellePasst`, `abschnittEinmal`, `gemeindeImWortlaut`

namespace AustrianLawLean.Gruppen.Strassenverlauf

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Gruppen

/-- Das Gesetzblatt einer Verordnung: das Bundesgesetzblatt (`bgbl`) oder das Landesgesetzblatt (`lgbl`, Nummer und Jahr). -/
inductive Fundstelle where
  | bgbl (b : Bgbl)
  | lgbl (nr jahr : Nat)
  deriving DecidableEq, Repr

/-- Die Fundstelle als Jahrgang. -/
def Fundstelle.jahr : Fundstelle → Nat
  | .bgbl b => b.jahr
  | .lgbl _ j => j

/-- Die Art der Verordnung nach dem Kurztitel: Bestimmung, Änderung oder Verlegung des Straßenverlaufs, (teilweise) Aufhebung oder die Verordnung nennt den Verlauf einer Straße (‚Verlauf der L 274 …‘, ‚Straßenverlauf der A 1 …‘). -/
inductive Art where
  | bestimmung
  | aenderung
  | verlegung
  | aufhebung
  | teilweiseAufhebung
  | verlauf
  deriving DecidableEq, Repr

/-- Woher der Tag der Kundmachung stammt: ‚BGBl. authentisch‘ (`bgblAuth`), der Kopf des gedruckten Stücks im RIS (`bgblPdf`) oder das Landesgesetzblatt im RIS (`lgbl`). -/
inductive Beleg where
  | bgblAuth
  | bgblPdf
  | lgbl
  deriving DecidableEq, Repr

/-- Die verordnende Stelle nach dem Langtitel: ein Bundesminister (mit dem Ressort, wie der Langtitel es nennt) oder die Landesregierung eines Landes. -/
inductive Organ where
  | bundesminister (ressort : String)
  | landesregierung (land : String)
  deriving DecidableEq, Repr

/-- Das Gesetz, auf das der Eingang die Verordnung stützt: das Bundesstraßengesetz 1971 oder das Burgenländische Straßengesetz 2005. -/
inductive Gesetz where
  | bstg1971
  | bgldStrG2005
  deriving DecidableEq, Repr

/-- Die Rechtsgrundlage aus dem Eingang: das Gesetz, die zitierten Paragraphen mit ihren Absätzen (‚§ 4 Abs. 1‘: `("4", [1])`, in der Reihenfolge des Eingangs), die Fassung des Gesetzes, die der Eingang nennt (‚in der Fassung BGBl. Nr. 63/1983‘), und ob der Eingang
auch das Umweltverträglichkeitsprüfungsgesetz nennt. -/
structure Grundlage where
  gesetz : Gesetz
  absaetze : List (String × List Nat)
  fassung : Option Fundstelle
  uvp : Bool
  deriving DecidableEq, Repr

/-- Die Art einer Straße: Autobahn (‚A 2‘), Schnellstraße (‚S 1‘), Bundesstraße B oder Landesstraße L. -/
inductive StrassenArt where
  | autobahn
  | schnellstrasse
  | bundesstrasse
  | landesstrasse
  deriving DecidableEq, Repr

/-- Eine Straße mit Nummer und Buchstabe (‚B 67a‘: `bundesstrasse`, 67, ‚a‘; ohne Buchstaben ‚‘). -/
structure Strasse where
  art : StrassenArt
  nr : Nat
  buchstabe : String
  deriving DecidableEq, Repr

/-- Eine Aufhebung: die frühere Verordnung (Fundstelle), der Tag, an dem sie nach dem Wortlaut erlassen wurde (‚vom 5. Dezember 1978‘), und ob die Aufhebung nur einen Teil betrifft (‚von km … bis km …‘). -/
structure Aufhebung where
  fundstelle : Fundstelle
  erlassen : Option Datum
  teilweise : Bool
  deriving DecidableEq, Repr

/-- Die Form, in der eine Fassung des Gesetzes den Straßenverlauf bestimmen lässt: durch Verordnung oder durch Bescheid. -/
inductive Form where
  | verordnung
  | bescheid
  deriving DecidableEq, Repr

/-- Eine Fassung einer Rechtsgrundlage (§ 4 BStG 1971 oder § 4 Bgld. StrG 2005): die Dokumentnummer des RIS, der erste Tag, der letzte Tag (`none`: geltend), das Ressort oder die Stelle, die die Fassung als Verordnungsgeber nennt (`none`: nicht gelesen), und die Form. -/
structure Fassung where
  nor : String
  von : Datum
  bis : Option Datum
  ressort : Option String
  form : Option Form
  deriving DecidableEq, Repr

/-- Die Fassungen der Rechtsgrundlagen, wie das RIS sie führt: § 4 BStG 1971 (`bstg`), § 4 Bgld. StrG 2005 (`bgld`), die Fassungen des Teils der Anlage zu § 2 des Bundesministeriengesetzes 1986, der die Bundesstraßen
einem Bundesministerium zuweist (`bmg`, `ressort` ist dieses Bundesministerium), und die Vorschriften über den Beginn der Rechtsverbindlichkeit im Bundesgesetzblatt (`bgblg`: Bundesgesetzblattgesetz 1985, Bundesgesetzblatt 1996,
Bundesgesetzblattgesetz 2004). -/
structure Rechtsgrundlagen where
  bstg : List Fassung
  bgld : List Fassung
  bmg : List Fassung
  bgblg : List Fassung
  deriving Repr

/-- Eine Instanz der Gruppe: eine Verordnung. `titel` ist der Kurztitel des RIS; `art` die Art nach dem Kurztitel; `fundstelle` das Gesetzblatt; `erlassen` der Tag der Verordnung nach dem Langtitel; `ausgabe` der Tag der Kundmachung (Ausgabetag des Gesetzblatts, `none`, wo das RIS ihn nicht führt)
und `ausgabeBeleg` sein Beleg; `inkraft` das Inkrafttretensdatum des RIS; `inkraftText` der Tag, den der Wortlaut selbst nennt; `organ` die verordnende Stelle nach dem Langtitel; `grundlage` die Rechtsgrundlage aus dem Eingang (`none`: der Eingang folgt keiner bekannten Form);
`strassen` die Straßen im Kurztitel und `strassenLangtitel` die im Langtitel; `gemeinden` die Gemeinden aus Titel und Text; `laender` die berührten Länder (nach den Ämtern der Landesregierungen im Text, im Burgenland das Land); `abschnittKm` der Abschnitt ‚von km a bis km b‘ wörtlich (`none`: nicht eindeutig);
`verlauf` der Wortlaut des Verlaufs (Prosa; die Anführungszeichen des Wortlauts stehen als ‚…‘, damit „…“ dem Normwortlaut bleibt); `ersetzt` die aufgehobenen früheren Verordnungen; `geaendertDurch` die Änderung des RIS (`none`: keine); `aufgehobenDurch` der Zusatz ‚aufgehoben durch …‘ im Kundmachungsorgan des RIS;
`langtitel` der Langtitel des RIS (ohne ‚StF‘), `wortlautWeitere` der Wortlaut der weiteren Dokumente nach dem ersten (`verlauf`) und `titelHinweis` der Hinweis, wenn Kurztitel und Langtitel oder Wortlaut des RIS einander widersprechen
(Straße oder Gemeinden stehen dann aus dem Langtitel und dem Wortlaut). -/
structure Verordnung where
  titel : String
  art : Art
  fundstelle : Fundstelle
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  erlassen : Option Datum
  ausgabe : Option Datum
  ausgabeBeleg : Option Beleg
  inkraft : Datum
  inkraftText : Option Datum
  organ : Option Organ
  grundlage : Option Grundlage
  strassen : List Strasse
  strassenLangtitel : List Strasse
  gemeinden : List String
  laender : List String
  abschnittKm : Option (String × String)
  verlauf : Option String
  ersetzt : List Aufhebung
  geaendertDurch : Option String
  aufgehobenDurch : Option String
  langtitel : String := ""
  wortlautWeitere : List String := []
  titelHinweis : Option String
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun v => p v == w).length

/-! ## Fassungen der Rechtsgrundlage -/

/-- Die Fassung gilt am Tag `d`: nicht vor `von` und nicht nach `bis`. -/
def Fassung.gilt (f : Fassung) (d : Datum) : Bool :=
  Datum.le f.von d && (match f.bis with | some b => Datum.le d b | none => true)

/-- Die Fassung der Liste, die am Tag `d` gilt (`none`: keine, das RIS führt für den Tag keine Fassung, etwa vor dem 1. 1. 1994). -/
def fassungAm (l : List Fassung) (d : Datum) : Option Fassung :=
  l.find? (·.gilt d)

/-- Die Fassungen sind lückenlos und ohne Überschneidung: jede endet am Tag vor dem Beginn der nächsten, nur die letzte hat kein Ende. -/
def lueckenlos : List Fassung → Bool
  | [] => true
  | [f] => f.bis.isNone
  | f :: g :: rest =>
    (match f.bis with | some b => g.von == Datum.folgetag b | none => false) && lueckenlos (g :: rest)

/-- Die Fassungen schließen aneinander an: jede endet am Tag vor dem Beginn der nächsten (die letzte darf ein Ende haben). -/
def aneinander : List Fassung → Bool
  | [] => true
  | [_] => true
  | f :: g :: rest =>
    (match f.bis with | some b => g.von == Datum.folgetag b | none => false) && aneinander (g :: rest)

/-! ## Kundmachung und Inkrafttreten -/

/-- Beginn der Rechtsverbindlichkeit im Bundesgesetzblatt: Ohne eigene Bestimmung tritt die Verordnung mit Ablauf des Tages der Kundmachung in Kraft, also am Folgetag der Ausgabe (für Verordnungen, die ab 1. 1. 2004 ausgegeben wurden, § 11 Abs 1 BGBlG 2004;
davor § 4 Abs 1 des Bundesgesetzblattgesetzes 1985 und § 4 Abs 1 des Bundesgesetzblattes 1996: ‚nach Ablauf des Tages der Kundmachung; als solcher gilt der Tag, an dem das Stück … herausgegeben und versendet wird‘; die Fassung am Tag der Ausgabe wählt `bgblg`).
Nennt der Wortlaut selbst einen Tag, gilt dieser (‚soweit darin … ausdrücklich anderes bestimmt ist‘). Bei Landesgesetzblättern (anderes Gesetz) und wo das RIS für den Tag keine Fassung führt (vor dem 24. 5. 1985) ist ohne Text `offen` (nicht anwendbar).
**Rechtssatz** (`nein`: der Tag des RIS passt nicht zur Verordnung). -/
def inkraftStimmt (r : Rechtsgrundlagen) (v : Verordnung) : Wertung :=
  match v.inkraftText with
  | some d => ofBool (v.inkraft == d)
  | none => match v.ausgabe, v.fundstelle with
    | some a, .bgbl _ => match fassungAm r.bgblg a with
      | some _ => ofBool (v.inkraft == Datum.folgetag a)
      | none => offen
    | _, _ => offen

/-- Das Inkrafttreten liegt nach dem Tag der Kundmachung (nicht vor der Ausgabe des Stücks). **Rechtssatz** (`nein`: Rückwirkung oder Datenfehler, Kandidat); `offen`, wo der Ausgabetag nicht bekannt ist. -/
def inkraftNachKundmachung (v : Verordnung) : Wertung :=
  match v.ausgabe with
  | some a => ofBool (Datum.lt a v.inkraft)
  | none => offen

/-! ## Verordnende Stelle und Rechtsgrundlage -/

/-- Die Fassungen, die zur Rechtsgrundlage im Eingang gehören. -/
def Rechtsgrundlagen.fassungen (r : Rechtsgrundlagen) : Gesetz → List Fassung
  | .bstg1971 => r.bstg
  | .bgldStrG2005 => r.bgld

/-- Die Organart passt zum Gesetz: ein Bundesminister zum Bundesstraßengesetz 1971, die Landesregierung zum Burgenländischen Straßengesetz 2005. -/
def organPasst (o : Organ) (g : Gesetz) : Bool :=
  match o, g with
  | .bundesminister _, .bstg1971 => true
  | .landesregierung _, .bgldStrG2005 => true
  | _, _ => false

/-- **Rechtssatz:** Die verordnende Stelle ist am Tag der Kundmachung zuständig. Landesregierung: `ja`, wo die Fassung von § 4 Bgld. StrG 2005 am Tag eine Stelle nennt. Bundesminister: `ja`, wo das Ressort das ist, das die Fassung von § 4 BStG 1971 am Tag nennt, **oder** das Bundesministerium, dem die
Anlage zu § 2 des Bundesministeriengesetzes 1986 am Tag die Bundesstraßen zuweist (die Ressortnamen wechseln mit dem Bundesministeriengesetz, § 4 BStG zog den Wechsel später nach, zuletzt am 1. 4. 2002); `nein`, wo die Organart nicht passt (ein Bundesminister, wo das Gesetz die
Landesregierung nennt, oder umgekehrt) oder wo das Ressort weder zu § 4 noch zum Bundesministeriengesetz passt; `offen`, wo weder das eine noch das andere am Tag eine Stelle führt, und wo Organ, Eingang oder Ausgabetag fehlen (nicht gelesen). -/
def organZustaendig (r : Rechtsgrundlagen) (v : Verordnung) : Wertung :=
  match v.organ, v.grundlage, v.ausgabe with
  | some o, some g, some a =>
    if !organPasst o g.gesetz then nein
    else match o with
      | .landesregierung _ => match (fassungAm (r.fassungen g.gesetz) a).bind (·.ressort) with
        | some _ => ja
        | none => offen
      | .bundesminister res =>
        let nachGesetz := (fassungAm (r.fassungen g.gesetz) a).bind (·.ressort)
        let nachBmg := (fassungAm r.bmg a).bind (·.ressort)
        if nachGesetz == some res || nachBmg == some res then ja
        else if nachGesetz.isNone && nachBmg.isNone then offen else nein
  | _, _, _ => offen

/-- Die Form der Fassung: ‚durch Verordnung‘ (`ja`) oder ‚durch Bescheid‘ (`nein`), ohne Angabe `offen`. -/
def Fassung.formVerordnung (f : Fassung) : Wertung :=
  match f.form with
  | some .verordnung => ja
  | some .bescheid => nein
  | none => offen

/-- **Rechtssatz (Form der Bestimmung):** Die Fassung der Rechtsgrundlage am Tag der Kundmachung bestimmt den Straßenverlauf ‚durch Verordnung‘ (`ja`). Sagt sie ‚durch Bescheid‘ (ab 1. 1. 2005), prüft der Satz die Fassung, die der **Eingang** nennt (‚in der Fassung
BGBl. I Nr. 95/2004‘): Liegt ihr Jahrgang vor 2005, galt am Ende dieses Jahrgangs noch ‚durch Verordnung‘, und § 34 Abs 4 und 5 BStG 1971 ließ die Bestimmung des Straßenverlaufs für Vorhaben, deren Anhörungsverfahren bis 31. 12. 2004 eingeleitet war, nach altem Recht zu: `ja`. In allen anderen
Fällen `offen` (die Fassung des Eingangs ist unbekannt oder nicht vor 2005, keine Fassung für den Tag, kein Ausgabetag oder kein Eingang: nicht gelesen oder nicht prüfbar). Ein `nein` ist nicht vorgesehen: Ob eine Verordnung nach neuem Recht unzulässig wäre, hängt von
den Vorhaben ab (§ 34 Abs 4 lit a bis c), nicht vom Text der Verordnung; deshalb ist kein Verstoß ablesbar. -/
def formWieFassung (r : Rechtsgrundlagen) (v : Verordnung) : Wertung :=
  match v.grundlage, v.ausgabe with
  | some g, some a => match fassungAm (r.fassungen g.gesetz) a with
    | some f => match f.formVerordnung with
      | ja => ja
      | nein => match g.fassung with
        | some fz => match fassungAm (r.fassungen g.gesetz) ⟨fz.jahr, 12, 31⟩ with
          | some f2 => if f2.formVerordnung == ja && fz.jahr < 2005 then ja else offen
          | none => offen
        | none => offen
      | _ => offen
    | none => offen
  | _, _ => offen

/-- Der Eingang nennt den Paragraphen `p` mit dem Absatz `n`. -/
def Grundlage.nennt (g : Grundlage) (p : String) (n : Nat) : Bool :=
  g.absaetze.any fun (q, ns) => q == p && ns.contains n

/-- Der Eingang nennt den Paragraphen `p` (mit irgendeinem Absatz). -/
def Grundlage.nenntParagraph (g : Grundlage) (p : String) : Bool :=
  g.absaetze.any fun (q, _) => q == p

/-- **Hinweis (`nein` ist kein Verstoß):** Der Eingang nennt die Ermächtigung, die das Gesetz tatsächlich enthält: § 4 Abs 1 BStG 1971 (der Straßenverlauf wird bestimmt), beim Burgenländischen Straßengesetz 2005 § 4 Abs 5 und 6. `ja`, wo er sie nennt; `nein`, wo er § 4 nicht nennt (auffällig:
‚§ 1 Abs. 1‘ und Ähnliches); `offen`, wo er § 4 nennt, aber nicht Abs 1 (BStG: die Absätze 6 und 8 der Fassungen bis 2004 regeln Umlegungen und Ausbau; nicht anwendbar) oder wo kein Eingang gelesen ist (nicht gelesen). -/
def eingangWieNorm (v : Verordnung) : Wertung :=
  match v.grundlage with
  | none => offen
  | some g => match g.gesetz with
    | .bstg1971 => if g.nennt "4" 1 then ja else if g.nenntParagraph "4" then offen else nein
    | .bgldStrG2005 => if g.nennt "4" 5 && g.nennt "4" 6 then ja else if g.nenntParagraph "4" then offen else nein

/-- **Konsistenz des Bestands:** Die Fassung des Gesetzes, die der Eingang nennt (‚in der Fassung …‘), liegt nicht nach der Verordnung selbst (Jahrgang der Fassung kleiner oder gleich dem Jahrgang der Verordnung): `ja`; sonst `nein` (Schreibfehler oder Datenfehler). `offen`, wo der Eingang keine Fassung nennt
(nicht gelesen). -/
def eingangFassungNichtSpaeter (v : Verordnung) : Wertung :=
  match v.grundlage with
  | some ⟨_, _, some f, _⟩ => ofBool (f.jahr ≤ v.fundstelle.jahr)
  | _ => offen

/-! ## Gesetzblatt und Straße -/

/-- **Konsistenz des Bestands:** Das Gesetzblatt passt zur verordnenden Stelle: ein Bundesminister verordnet im Bundesgesetzblatt (vor 1997 ohne Teil, ab 1997 Teil II), die Landesregierung im Landesgesetzblatt. `ja`, wo es passt; sonst `nein`; `offen`, wo die verordnende Stelle nicht gelesen ist. -/
def fundstellePasst (v : Verordnung) : Wertung :=
  match v.organ, v.fundstelle with
  | some (.bundesminister _), .bgbl b =>
    ofBool (match b.teil with | .alt => b.jahr < 1997 | .ii => 1997 ≤ b.jahr | _ => false)
  | some (.landesregierung _), .lgbl _ _ => ja
  | some _, _ => nein
  | none, _ => offen

/-- Die Straßen der Verordnung: die des Kurztitels, wo der Langtitel sie bestätigt (jede Straße des Kurztitels steht auch im Langtitel) oder keine Straße nennt; widersprechen sich Kurztitel und Langtitel des RIS, die des Langtitels (BGBl. Nr. 395/1990,
BGBl. II Nr. 366/2005: Kandidaten für Fehler im RIS, der Langtitel stimmt mit dem Wortlaut und dem Gesetzblatt überein). -/
def Verordnung.strassenGelten (v : Verordnung) : List Strasse :=
  if v.strassenLangtitel.isEmpty || v.strassen.all (v.strassenLangtitel.contains ·) then v.strassen else v.strassenLangtitel

/-- Die Straße steht im Verzeichnis (nur Autobahnen und Schnellstraßen führt das Bundesstraßengesetz 1971 in seinen Verzeichnissen 1 und 2). -/
def Strasse.imVerzeichnis (verz : List Strasse) (s : Strasse) : Bool := verz.contains ⟨s.art, s.nr, ""⟩

/-- **Hinweis (`nein` ist kein Verstoß):** Alle Autobahnen und Schnellstraßen im Kurztitel stehen in den Verzeichnissen 1 und 2 des Bundesstraßengesetzes 1971 in der heutigen Fassung (`ja`); fehlt eine, `nein` (auffällig: umgenannt, aufgelassen oder als Landesstraße übernommen; das Verzeichnis in der
Fassung am Tag der Verordnung ist nicht gelesen). `offen`, wo der Kurztitel keine Autobahn und keine Schnellstraße nennt (B- und L-Straßen: das Gesetz führt kein Verzeichnis mehr, nicht anwendbar). -/
def strasseImVerzeichnis (verz : List Strasse) (v : Verordnung) : Wertung :=
  let asn := v.strassenGelten.filter fun s => s.art == .autobahn || s.art == .schnellstrasse
  if asn.isEmpty then offen else ofBool (asn.all (·.imVerzeichnis verz))

/-- **Hinweis (`nein` ist kein Verstoß):** Alle Straßen im Kurztitel stehen auch im Langtitel (`ja`); fehlt eine dort, `nein` (auffällig: Kurztitel und Langtitel des RIS sagen nicht dasselbe; Kandidat für einen Fehler im RIS, am Gesetzblatt zu prüfen).
`offen`, wo der Kurztitel keine Straße nennt (nicht anwendbar) oder der Langtitel keine (nicht gelesen). -/
def strasseImLangtitel (v : Verordnung) : Wertung :=
  if v.strassen.isEmpty || v.strassenLangtitel.isEmpty then offen
  else ofBool (v.strassen.all fun s => v.strassenLangtitel.contains s)

/-! ## Aufhebungen -/

/-- Die Fundstelle `a` ist älter als `b`: früherer Jahrgang, oder im selben Jahrgang und Teil die kleinere Nummer. Im selben Jahrgang in verschiedenen Teilen oder Gesetzblättern ist die Reihenfolge nicht entscheidbar (`none`). -/
def aelterAls (a b : Fundstelle) : Option Bool :=
  if a.jahr < b.jahr then some true
  else if b.jahr < a.jahr then some false
  else match a, b with
    | .bgbl x, .bgbl y => if x.teil == y.teil then some (x.nr < y.nr) else none
    | .lgbl x _, .lgbl y _ => some (x < y)
    | _, _ => none

/-- **Konsistenz des Bestands:** Jede aufgehobene Verordnung ist älter als die Verordnung selbst: `ja`; ist eine nicht älter (auch dieselbe), `nein` (Datenfehler). `offen`, wo die Verordnung keine aufhebt (nicht anwendbar) oder die Reihenfolge nicht entscheidbar ist (nicht gelesen). -/
def aufhebungAelter (v : Verordnung) : Wertung :=
  if v.ersetzt.isEmpty then offen
  else v.ersetzt.foldl (fun r a => und r (match aelterAls a.fundstelle v.fundstelle with | some b => ofBool b | none => offen)) ja

/-- **Konsistenz des Bestands:** Keine **ganz** aufgehobene Verordnung steht noch im Bestand der Gruppe (alle gelten laut RIS): `ja`; steht eine noch im Bestand, `nein` (das RIS führt eine Verordnung als geltend, die eine andere aufgehoben hat). Teilweise Aufhebungen zählen nicht (die frühere
gilt für den Rest weiter). `offen`, wo die Verordnung nichts ganz aufhebt (nicht anwendbar). -/
def ersetztNichtImBestand (l : List Verordnung) (v : Verordnung) : Wertung :=
  let ganz := v.ersetzt.filter (!·.teilweise)
  if ganz.isEmpty then offen
  else ofBool (ganz.all fun a => !(l.any fun w => w.fundstelle == a.fundstelle))

/-- `w` hebt `v` auf (ganz oder teilweise): die Fundstelle von `v` steht bei `w` unter den Aufhebungen. -/
def hebtAuf (w v : Verordnung) : Bool := w.ersetzt.any (·.fundstelle == v.fundstelle)

/-- **Hinweis (`nein` ist kein Verstoß):** Keine zwei Verordnungen im Bestand legen denselben Abschnitt (`abschnittKm`) derselben Straße (`strassen` gleich) fest, ohne dass die eine die andere aufhebt (die frühere wird nach dem RIS nicht als aufgehoben geführt, nach dem Wortlaut der späteren aber auch nicht
ersetzt: auffällig, es kann eine Lücke im RIS sein). `ja`: `v` hat keinen Doppelgänger; `nein`: es gibt eine andere Verordnung mit gleicher Straße und gleichem Abschnitt, die weder `v` aufhebt noch von `v` aufgehoben wird; `offen`, wo `v` keinen eindeutigen Abschnitt hat (nicht gelesen). -/
def abschnittEinmal (l : List Verordnung) (v : Verordnung) : Wertung :=
  match v.abschnittKm with
  | none => offen
  | some km =>
    if v.strassenGelten.isEmpty then offen
    else ofBool (!(l.any fun w => w.fundstelle != v.fundstelle && w.abschnittKm == some km && w.strassenGelten == v.strassenGelten &&
      !hebtAuf w v && !hebtAuf v w))

/-! ## Datum, Titel und Ortsangaben -/

/-- **Hinweis (`nein` ist kein Verstoß):** Die Verordnung ist nicht nach dem Tag der Kundmachung erlassen (‚vom 12. Juni 1990‘ liegt nicht nach dem Ausgabetag des Stücks): `ja`; liegt das Datum der Verordnung nach der Ausgabe, `nein` (auffällig: Datenfehler oder
Schreibfehler im Datum des RIS). `offen`, wo der Langtitel kein Datum nennt (die alten Langtitel nennen es nicht, nicht gelesen) oder der Ausgabetag fehlt. -/
def erlassenVorKundmachung (v : Verordnung) : Wertung :=
  match v.erlassen, v.ausgabe with
  | some e, some a => ofBool (Datum.le e a)
  | _, _ => offen

/-- `n` kommt in `t` vor (als Teil der Zeichenkette). -/
def teilVon (n : List Char) : List Char → Bool
  | [] => n.isEmpty
  | l@(_ :: r) => n.isPrefixOf l || teilVon n r

/-- Der Name `n` kommt im Langtitel oder im Wortlaut der Verordnung vor (`verlauf` und die weiteren Dokumente). -/
def Verordnung.imWortlaut (v : Verordnung) (n : String) : Bool :=
  teilVon n.toList v.langtitel.toList || v.verlauf.any (fun t => teilVon n.toList t.toList) || v.wortlautWeitere.any fun t => teilVon n.toList t.toList

/-- **Hinweis (`nein` ist kein Verstoß):** Jede Gemeinde der Verordnung (so, wie sie auf der Karte steht) kommt im Langtitel oder im Wortlaut der Verordnung vor (`ja`); fehlt eine, `nein` (auffällig: der Kurztitel des RIS schreibt die Gemeinde anders als das Gesetzblatt,
Kandidat für einen Fehler im RIS; geprüft wird der Name als Zeichenkette). Wo der Kurztitel einen anderen Ort nennt als Langtitel und Wortlaut, stehen die Gemeinden schon aus dem Langtitel und dem Wortlaut (`titelHinweis`). `offen`, wo die Verordnung keine Gemeinde nennt (nicht gelesen). -/
def gemeindeImWortlaut (v : Verordnung) : Wertung :=
  if v.gemeinden.isEmpty then offen else ofBool (v.gemeinden.all v.imWortlaut)

/-- **Konsistenz des Bestands:** Wo der Kurztitel des RIS der Straße des Langtitels widerspricht (`strasseImLangtitel` ist `nein`), trägt die Verordnung einen `titelHinweis` (`ja`), damit der Widerspruch sichtbar bleibt; fehlt er, `nein`. `offen`, wo kein
Widerspruch der Straße vorliegt (nicht anwendbar). -/
def widerspruchGemeldet (v : Verordnung) : Wertung :=
  if strasseImLangtitel v == nein then ofBool v.titelHinweis.isSome else offen

/-- Die Gemeinden einer Verordnung (Quelle der Zuordnung auf der Karte der Webseite). -/
def Verordnung.gemeindeNamen (v : Verordnung) : List String := v.gemeinden

end AustrianLawLean.Gruppen.Strassenverlauf
