import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VfGG.GrundbausteineVfGH

/-!
# Verfahren vor dem Verfassungsgerichtshof zu Untersuchungsausschüssen des Nationalrates I: Anfechtungen und Anträge (§§ 56c bis 56h VfGG, Art 138b Abs 1 Z 1 bis 6 B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 56c (`NOR40189030`), § 56d (`NOR40166691`), § 56e (`NOR40166692`), § 56f (`NOR40166693`), § 56g (`NOR40166694`), § 56h (`NOR40166695`).

Das Modul erfasst die Verfahrensregeln für sechs Verfahren, die Art 138b Abs 1 B-VG dem Verfassungsgerichtshof zu Untersuchungsausschüssen des Nationalrates
zuweist: die Anfechtung eines Beschlusses des Geschäftsordnungsausschusses, mit dem ein Verlangen auf Einsetzung für ganz oder teilweise unzulässig erklärt
wird (§ 56c), den Antrag zum Umfang des grundsätzlichen Beweisbeschlusses und seiner Ergänzung (§ 56d), den Antrag zum bestrittenen sachlichen Zusammenhang
eines Verlangens auf Erhebung weiterer Beweise (§ 56e) und auf Ladung einer Auskunftsperson (§ 56g) und die Meinungsverschiedenheiten über Informationspflichten
(§ 56f) und die Rücksichtnahme auf die Strafverfolgung (§ 56h). Gemeinsam sind ihnen die kurzen Fristen (zwei Wochen), der Pflichtinhalt
des Schriftsatzes, die Sollfrist von vier Wochen für die Entscheidung auf Grund der Aktenlage und, in vier Verfahren, die Pflicht, bis zur Entscheidung nur
Handlungen vorzunehmen, die das Erkenntnis nicht beeinflussen kann. Wer antragsberechtigt ist, regelt Art 138b B-VG und steht in `BVG.VfGHZustaendigkeit`
(`antragsberechtigt138b`); die Beschwerden wegen Persönlichkeitsrechten und die Klassifizierung stehen in `VfGG.UntersuchungsausschussBeschwerdeVfGH`.
Die Fristrechnung kommt aus `VfGG.GrundbausteineVfGH` (§ 35 VfGG, § 125 und § 126 ZPO).

Zitate:
* **§ 56c VfGG:**
  * § 56c Abs 1 Satz 1: „Die Frist zur Anfechtung eines Beschlusses des Geschäftsordnungsausschusses des Nationalrates, mit dem ein Verlangen auf Einsetzung eines Untersuchungsausschusses des Nationalrates für ganz oder teilweise unzulässig erklärt wird, beträgt zwei Wochen.“
  * § 56c Abs 1 Satz 2: „Sie beginnt mit dem Zeitpunkt, den der Präsident des Nationalrates gemäß § 4 Abs. 2 der Anlage 1 zum Bundesgesetz über die Geschäftsordnung des Nationalrates: … Verfahrensordnung für parlamentarische Untersuchungsausschüsse … festgestellt hat.“
  * § 56c Abs 1 Satz 3: „Wurde ein Verlangen für gänzlich unzulässig erklärt, beginnt die Frist mit Beginn der Behandlung des Berichts des Geschäftsordnungsausschusses im Nationalrat.“
  * § 56c Abs 2 Satz 1: „Die Anfechtung hat zu enthalten:“
  * § 56c Abs 2 Z 1: „die Bezeichnung des Beschlusses bzw. Berichts des Geschäftsordnungsausschusses;“
  * § 56c Abs 2 Z 2: „den Sachverhalt;“
  * § 56c Abs 2 Z 3: „die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt;“
  * § 56c Abs 2 Z 4: „die erforderlichen Beweise;“
  * § 56c Abs 2 Z 5: „die Angaben und Unterlagen, die erforderlich sind, um zu beurteilen, ob der Beschluss rechtzeitig angefochten wurde.“
  * § 56c Abs 3: „Der Anfechtung ist eine Ausfertigung, Abschrift oder Kopie des Verlangens der Anfechtungswerber sowie des Beschlusses bzw. Berichts des Geschäftsordnungsausschusses anzuschließen.“
  * § 56c Abs 4: „Parteien des Verfahrens sind die Anfechtungswerber, die beschlussfassende Mehrheit im Geschäftsordnungsausschuss und die Bundesregierung.“
  * § 56c Abs 5: „Eine Ausfertigung der Anfechtung samt Beilagen ist der Bundesregierung mit der Mitteilung zuzustellen, dass es ihr freisteht, innerhalb einer Frist von zwei Wochen eine Äußerung zu erstatten.“
  * § 56c Abs 6: „Der Verfassungsgerichtshof entscheidet auf Grund der Aktenlage ohne unnötigen Aufschub, tunlichst aber binnen vier Wochen.“
  * § 56c Abs 7 Satz 1: „Der Beschluss des Geschäftsordnungsausschusses ist für rechtswidrig zu erklären, wenn die Anfechtung nicht zurückzuweisen oder als unbegründet abzuweisen ist.“
  * § 56c Abs 7 Satz 2: „Der Untersuchungsausschuss gilt in dem Umfang, in dem der Verfassungsgerichtshof den Beschluss für rechtswidrig erklärt hat, als eingesetzt.“
* **§ 56d VfGG:**
  * § 56d Abs 1: „Der Antrag im Sinne des Art. 138b Abs. 1 Z 2 B-VG hat die Feststellung zu begehren, dass der Umfang des grundsätzlichen Beweisbeschlusses des Geschäftsordnungsausschusses des Nationalrates nicht hinreichend ist, oder in welchem Umfang die gemäß § 24 Abs. 5 der Anlage 1 zum Bundesgesetz über die Geschäftsordnung des Nationalrates: … Verfahrensordnung für parlamentarische Untersuchungsausschüsse … beschlossene Ergänzung des grundsätzlichen Beweisbeschlusses zu erweitern ist.“
  * § 56d Abs 2 Satz 1: „Der Antrag hat zu enthalten:“
  * § 56d Abs 2 Z 1: „die Bezeichnung des Beschlusses bzw. Berichts des Geschäftsordnungsausschusses;“
  * § 56d Abs 2 Z 2: „den Sachverhalt;“
  * § 56d Abs 2 Z 3: „die Gründe, auf die sich die Behauptung des nicht hinreichenden Umfangs des grundsätzlichen Beweisbeschlusses oder seiner Ergänzung stützt;“
  * § 56d Abs 2 Z 4: „die erforderlichen Beweise;“
  * § 56d Abs 2 Z 5: „die Angaben und Unterlagen, die erforderlich sind, um zu beurteilen, ob der Antrag rechtzeitig gestellt wurde.“
  * § 56d Abs 3: „Dem Antrag ist eine Ausfertigung, Abschrift oder Kopie des Beschlusses bzw. Berichts des Geschäftsordnungsausschusses anzuschließen.“
  * § 56d Abs 4 Satz 1: „Ein Antrag betreffend den grundsätzlichen Beweisbeschluss ist nicht mehr zulässig, wenn seit dem Zeitpunkt, den der Präsident des Nationalrates gemäß § 4 Abs. 2 der Anlage 1 zum Bundesgesetz über die Geschäftsordnung des Nationalrates festgestellt hat, zwei Wochen vergangen sind.“
  * § 56d Abs 4 Satz 2: „Ein Antrag betreffend die Ergänzung des grundsätzlichen Beweisbeschlusses ist nicht mehr zulässig, wenn seit dem Zeitpunkt der Veröffentlichung des grundsätzlichen Beweisbeschlusses samt Ergänzung gemäß § 24 Abs. 5 der Anlage 1 zum Bundesgesetz über die Geschäftsordnung des Nationalrates zwei Wochen vergangen sind.“
  * § 56d Abs 5: „Parteien des Verfahrens sind die Antragsteller, die beschlussfassende Mehrheit im Geschäftsordnungsausschuss und die Organe des Bundes, der Länder, der Gemeinden und der Gemeindeverbände sowie der sonstigen Selbstverwaltungskörper, die zur Vorlage der Beweismittel verpflichtet werden.“
  * § 56d Abs 6: „Der Verfassungsgerichtshof entscheidet auf Grund der Aktenlage ohne unnötigen Aufschub, tunlichst aber binnen vier Wochen, nachdem der Antrag vollständig eingebracht wurde.“
  * § 56d Abs 7: „Mit der Entscheidung über einen Antrag betreffend die Ergänzung des grundsätzlichen Beweisbeschlusses wird diese in dem vom Verfassungsgerichtshof festgestellten erweiterten Umfang wirksam.“
* **§ 56e VfGG:**
  * § 56e Abs 1: „Der Antrag im Sinne des Art. 138b Abs. 1 Z 3 B-VG hat die Feststellung zu begehren, dass der Beschluss eines Untersuchungsausschusses des Nationalrates, mit dem das Bestehen eines sachlichen Zusammenhanges eines Verlangens eines Viertels seiner Mitglieder betreffend die Erhebung weiterer Beweise mit dem Untersuchungsgegenstand bestritten wird, rechtswidrig ist.“
  * § 56e Abs 2 Satz 1: „Der Antrag hat zu enthalten:“
  * § 56e Abs 2 Z 1: „die Bezeichnung des Verlangens;“
  * § 56e Abs 2 Z 2: „die Bezeichnung des Beschlusses;“
  * § 56e Abs 2 Z 3: „den Sachverhalt;“
  * § 56e Abs 2 Z 4: „die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt;“
  * § 56e Abs 2 Z 5: „die erforderlichen Beweise;“
  * § 56e Abs 2 Z 6: „die Angaben und Unterlagen, die erforderlich sind, um zu beurteilen, ob der Antrag rechtzeitig gestellt wurde.“
  * § 56e Abs 3: „Dem Antrag ist eine Ausfertigung, Abschrift oder Kopie des Verlangens der Antragsteller, der gegenständlichen Teile des Protokolls der Ausschusssitzung sowie des Beschlusses des Untersuchungsausschusses anzuschließen.“
  * § 56e Abs 4: „Ein Antrag ist nicht mehr zulässig, wenn seit dem Beschluss des Untersuchungsausschusses zwei Wochen vergangen sind.“
  * § 56e Abs 5: „Bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 56e Abs 6: „Der Verfassungsgerichtshof entscheidet auf Grund der Aktenlage ohne unnötigen Aufschub, tunlichst aber binnen vier Wochen, nachdem der Antrag vollständig eingebracht wurde.“
  * § 56e Abs 7: „Mit der Feststellung des Verfassungsgerichtshofes über die Rechtswidrigkeit des Beschlusses wird das Verlangen auf Erhebung weiterer Beweise wirksam.“
* **§ 56f VfGG:**
  * § 56f Abs 1: „Ein Antrag auf Entscheidung einer Meinungsverschiedenheit zwischen einem Untersuchungsausschuss des Nationalrates, einem Viertel der Mitglieder dieses Untersuchungsausschusses und informationspflichtigen Organen über die Verpflichtung, dem Untersuchungsausschuss Informationen zur Verfügung zu stellen, ist nicht mehr zulässig, wenn seit dem Ablauf der Frist gemäß § 27 Abs. 4 der Anlage 1 zum Bundesgesetz über die Geschäftsordnung des Nationalrates: … Verfahrensordnung für parlamentarische Untersuchungsausschüsse … zwei Wochen vergangen sind.“
  * § 56f Abs 2: „Bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 56f Abs 3: „Der Verfassungsgerichtshof entscheidet auf Grund der Aktenlage ohne unnötigen Aufschub, tunlichst aber binnen vier Wochen, nachdem der Antrag vollständig eingebracht wurde.“
* **§ 56g VfGG:**
  * § 56g Abs 1: „Der Antrag im Sinne des Art. 138b Abs. 1 Z 5 B-VG hat die Feststellung zu begehren, dass der Beschluss eines Untersuchungsausschusses des Nationalrates, mit dem das Bestehen eines sachlichen Zusammenhanges eines Verlangens eines Viertels seiner Mitglieder betreffend die Ladung einer Auskunftsperson mit dem Untersuchungsgegenstand bestritten wird, rechtswidrig ist.“
  * § 56g Abs 2 Satz 1: „Der Antrag hat zu enthalten:“
  * § 56g Abs 2 Z 1: „die Bezeichnung des Verlangens;“
  * § 56g Abs 2 Z 2: „die Bezeichnung des Beschlusses;“
  * § 56g Abs 2 Z 3: „den Sachverhalt;“
  * § 56g Abs 2 Z 4: „die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt;“
  * § 56g Abs 2 Z 5: „die erforderlichen Beweise;“
  * § 56g Abs 2 Z 6: „die Angaben und Unterlagen, die erforderlich sind, um zu beurteilen, ob der Antrag rechtzeitig gestellt wurde.“
  * § 56g Abs 3: „Dem Antrag ist eine Ausfertigung, Abschrift oder Kopie des Verlangens der Antragsteller, der gegenständlichen Teile des Protokolls der Ausschusssitzung sowie des Beschlusses des Untersuchungsausschusses anzuschließen.“
  * § 56g Abs 4: „Ein Antrag ist nicht mehr zulässig, wenn seit dem Beschluss des Untersuchungsausschusses zwei Wochen vergangen sind.“
  * § 56g Abs 5: „Bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 56g Abs 6: „Der Verfassungsgerichtshof entscheidet auf Grund der Aktenlage ohne unnötigen Aufschub, tunlichst aber binnen vier Wochen, nachdem der Antrag vollständig eingebracht wurde.“
  * § 56g Abs 7: „Mit der Feststellung des Verfassungsgerichtshofes über die Rechtswidrigkeit des Beschlusses wird das Verlangen auf Ladung einer Auskunftsperson wirksam.“
* **§ 56h VfGG:**
  * § 56h Abs 1: „Ein Antrag auf Entscheidung einer Meinungsverschiedenheit zwischen einem Untersuchungsausschuss des Nationalrates und dem Bundesminister für Justiz über das Erfordernis und die Auslegung einer Vereinbarung über die Rücksichtnahme auf die Tätigkeit der Strafverfolgungsbehörden ist nicht mehr zulässig, wenn seit dem Ablauf der Frist gemäß § 58 Abs. 5 der Anlage 1 zum Bundesgesetz über die Geschäftsordnung des Nationalrates: … Verfahrensordnung für parlamentarische Untersuchungsausschüsse … zwei Wochen vergangen sind.“
  * § 56h Abs 2: „Bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 56c bis § 56h je 0 Treffer. „0 Treffer“ heißt nur,
dass unter „VfGG §56c“ bis „VfGG §56h“ im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht
geprüft. Nicht abgefragt: VwGH und VfGH (die Entscheidungen des VfGH zu Untersuchungsausschüssen wurden nicht gelesen).

## Spannungen

**Wortlautfragen zum Fristbeginn und Fristende:**
* **§ 56c Abs 1 Satz 2 und Satz 3, gänzlich unzulässig erklärtes Verlangen:** Satz 2 lässt die Frist mit dem Zeitpunkt beginnen, den der Präsident des
  Nationalrates festgestellt hat; Satz 3 lässt sie bei einem für gänzlich unzulässig erklärten Verlangen mit dem Beginn der Behandlung des Berichts im
  Nationalrat beginnen. Lesart 1: Satz 3 ist die Sonderregel und verdrängt Satz 2; Lesart 2: Satz 2 gilt weiter (der Präsident stellt den Zeitpunkt auch dann
  fest). Das Modell rechnet beide und führt sie mit `lesartenVereint` zusammen (`beginn56c`, `anfechtungRechtzeitig56c`, `lesarten_56c_ganz`); nur bei einer teilweisen
  Unzulässigkeit steht der Beginn fest.
* **§ 56f Abs 1, § 56h Abs 1, „seit dem Ablauf der Frist … zwei Wochen vergangen“:** Der Ablauf einer Frist ist ein Zeitpunkt am Ende des letzten Fristtages. Beginnt die
  Zweiwochenfrist am Tag des Ablaufs (Lesart 1) oder erst am Tag danach (Lesart 2)? Das Ende liegt dann einen Tag früher oder später; zwischen den Enden ist der
  Ausgang offen (`lesarten_56f`, `beginne`).
* **§ 56c Abs 5, Beginn der Äußerungsfrist der Bundesregierung:** Der Text nennt den Beginn der „Frist von zwei Wochen“ nicht; das Modell lässt sie mit der Zustellung
  der Mitteilung beginnen (Annahme).
* **§ 56c Abs 6, Beginn der Sollfrist von vier Wochen:** Anders als bei §§ 56d bis 56g („nachdem der Antrag vollständig eingebracht wurde“) nennt § 56c Abs 6 keinen
  Beginn; das Modell nimmt einen Bezugstag als Eingabe (`vierWochenZiel`).
* **„nicht mehr zulässig, wenn … zwei Wochen vergangen sind“ (§ 56d Abs 4, § 56e Abs 4, § 56f Abs 1, § 56g Abs 4, § 56h Abs 1):** Der Text sagt „vergangen“, nicht „Frist“. Das
  Modell rechnet wie eine Frist nach Wochen nach § 125 Abs 2 ZPO (Tagesrechnung, Ende am gleich benannten Tag), nicht auf die Stunde genau.
* **§ 56d Abs 7, „Mit der Entscheidung … wirksam“:** Ob die Verkündung oder die Zustellung gemeint ist, sagt der Text nicht (anders als in Abs 5 der §§ 56e, 56f, 56g,
  56h „bis zur Verkündung bzw. Zustellung“); das Modell nimmt den Tag der Entscheidung als Eingabe (`ergaenzungWirksamAb`).

## Befunde

* **Alle Fristen betragen zwei Wochen** (`fristWochen`), aber der Beginn ist je Verfahren ein anderes Ereignis (`ereignis`): Feststellung des Präsidenten, Behandlungsbeginn,
  Veröffentlichung der Ergänzung, Beschluss des Untersuchungsausschusses, Ablauf einer Frist der Verfahrensordnung.
* **Ein Fristende am Wochenende rückt auf den Montag** (`rechtzeitig_beispiele`, § 126 Abs 2 ZPO).
* **Offen ist die Lage, wo zwei Lesarten verschieden ausgehen** (`lesarten_56c_ganz`, `lesarten_56f`): am Tag zwischen den beiden möglichen Enden `offen`, davor `ja`, danach `nein`.
* **Feststehend schlägt offen** (`handlungErlaubt` aus `GrundbausteineVfGH`): Steht fest, dass die Handlung durch das Erkenntnis beeinflusst werden kann und nicht
  aufschiebbar ist oder nicht abschließend regelt, ist sie verboten, auch wenn ein anderes Merkmal offen bleibt.

**Annahmen:**
* Die Zeitpunkte, an denen die Fristen anknüpfen (Feststellung des Präsidenten, Behandlungsbeginn, Veröffentlichung, Beschluss, Fristablauf), liegen als Tage vor.
* Der Tag der Einbringung ist der Tag der Postaufgabe oder der Überreichung (§ 35 Abs 2 VfGG, Postlauf nicht eingerechnet).
* Die Sollfrist von vier Wochen („tunlichst“) hat keine Rechtsfolge: Der Text nennt keine; das Modell sagt nur, ob die Entscheidung im Ziel liegt.

## Mutationstest

`tools/mutiere.py`: 79 Mutanten, 69 gültig, 67 getötet, 2 überlebt, 10 ungültig. Die beiden Überlebenden vertauschen Argumente in `beschlussRechtswidrig` (`fuerRechtswidrigZuErklaeren zurueckzuweisen abzuweisen`) und `handlungInZwischenzeit` (`handlungErlaubt`); beide Verknüpfungen sind kommutativ, die Mutanten sind gleichwertig (deshalb auch „ohne Killer“ bei `beschlussRechtswidrig`). Ohne gültigen Mutanten sind `beginn56c`, `untersuchungsausschussGiltAlsEingesetzt` und `verlangenWirksam`; Handmutanten (`gaenzlich` mit Beginn des Präsidenten statt Behandlungsbeginn; Ergebnis immer `.ja`; `rechtswidrigFestgestellt` statt `anEntscheidungGeknuepft`) brechen `lesarten_56c_ganz`, `eingesetzt_beispiele` bzw. `verlangenWirksam_beispiele`. Diese zwei Sätze brechen keinen Mutanten des Werkzeugs, wohl aber die Handmutanten.

## Nicht modelliert

* Die Verfahrensordnung für parlamentarische Untersuchungsausschüsse (Anlage 1 zum Geschäftsordnungsgesetz des Nationalrates): die dort genannten Zeitpunkte
  (§ 4 Abs 2, § 24 Abs 5, § 27 Abs 4, § 58 Abs 5) sind Eingaben, keine Rechenregeln.
* Die Befugnisse der Antragsteller und die Zuständigkeit (Art 138b B-VG): `BVG.VfGHZustaendigkeit`.
* Die Entscheidung in der Sache über die Rechtswidrigkeit, die Hinlänglichkeit des Beweisbeschlusses oder die Informationspflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56c bis 56h VfGG (Anfechtungen und Anträge zu Untersuchungsausschüssen: Zweiwochenfristen mit Lesarten des Beginns, Pflichtinhalt, Anlagen, Parteien, Sollfrist von vier Wochen, Innehalten) | `lesarten_56c_ganz`, `lesarten_56f`, `rechtzeitig_beispiele`, `rechtzeitig_wochenende`, `inhaltFehlt_beispiele`, `vierWochenZiel_grenzen`, `handlung_beispiele`

namespace AustrianLawLean.VfGG.UntersuchungsausschussAnfechtungVfGH

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.VfGG.GrundbausteineVfGH

/-! ## Die sechs Verfahren -/

/-- Die sechs Verfahren der §§ 56c bis 56h VfGG. -/
inductive Verfahren where
  /-- § 56c: Anfechtung eines Beschlusses des Geschäftsordnungsausschusses über die Unzulässigkeit eines Verlangens auf Einsetzung. -/
  | anfechtungBeschlussGeschaeftsordnungsausschuss
  /-- § 56d Abs 4 Satz 1: Antrag zum grundsätzlichen Beweisbeschluss. -/
  | beweisbeschlussGrundsaetzlich
  /-- § 56d Abs 4 Satz 2: Antrag zur Ergänzung des grundsätzlichen Beweisbeschlusses. -/
  | beweisbeschlussErgaenzung
  /-- § 56e: Antrag zum bestrittenen sachlichen Zusammenhang eines Verlangens auf Erhebung weiterer Beweise. -/
  | beweiserhebung
  /-- § 56f: Meinungsverschiedenheit über die Informationspflicht. -/
  | informationspflicht
  /-- § 56g: Antrag zum bestrittenen sachlichen Zusammenhang eines Verlangens auf Ladung einer Auskunftsperson. -/
  | auskunftspersonLadung
  /-- § 56h: Meinungsverschiedenheit über die Rücksichtnahme auf die Tätigkeit der Strafverfolgungsbehörden. -/
  | strafverfolgung
  deriving DecidableEq, Repr

/-- Was der Antrag begehrt. -/
inductive Begehren where
  /-- Der Beschluss des Geschäftsordnungsausschusses ist rechtswidrig (Anfechtung, § 56c). -/
  | beschlussGeschaeftsordnungsausschussRechtswidrig
  /-- Der Umfang des grundsätzlichen Beweisbeschlusses ist nicht hinreichend (§ 56d Abs 1). -/
  | umfangNichtHinreichend
  /-- Der Umfang, in dem die beschlossene Ergänzung zu erweitern ist (§ 56d Abs 1). -/
  | umfangDerErweiterung
  /-- Der Beschluss des Untersuchungsausschusses ist rechtswidrig (§ 56e Abs 1, § 56g Abs 1). -/
  | beschlussUntersuchungsausschussRechtswidrig
  /-- Entscheidung einer Meinungsverschiedenheit (§ 56f Abs 1, § 56h Abs 1). -/
  | meinungsverschiedenheit
  deriving DecidableEq, Repr

/-- Das Begehren, das der Schriftsatz im jeweiligen Verfahren zu stellen hat (Art 138b Abs 1 Z 1 bis 6 B-VG nur genannt). Das Verfahren
    nach § 56d kennt zwei Begehren: Hinlänglichkeit des Umfangs oder Umfang der Erweiterung.
    @key p56d/abs1, p56e/abs1, p56g/abs1, p56f/abs1, p56h/abs1 -/
def begehren : Verfahren → List Begehren
  | .anfechtungBeschlussGeschaeftsordnungsausschuss => [.beschlussGeschaeftsordnungsausschussRechtswidrig]
  | .beweisbeschlussGrundsaetzlich => [.umfangNichtHinreichend]
  | .beweisbeschlussErgaenzung => [.umfangDerErweiterung]
  | .beweiserhebung => [.beschlussUntersuchungsausschussRechtswidrig]
  | .informationspflicht => [.meinungsverschiedenheit]
  | .auskunftspersonLadung => [.beschlussUntersuchungsausschussRechtswidrig]
  | .strafverfolgung => [.meinungsverschiedenheit]

/-- Je Verfahren genau ein Begehren; die Verfahren zu § 56e und § 56g haben dasselbe Begehren, die zu § 56f und § 56h ebenso. -/
theorem begehren_beispiele :
    (begehren .beweiserhebung = begehren .auskunftspersonLadung) ∧ (begehren .informationspflicht = begehren .strafverfolgung) ∧
    (begehren .beweiserhebung ≠ begehren .informationspflicht) ∧
    begehren .beweisbeschlussGrundsaetzlich = [.umfangNichtHinreichend] ∧ begehren .beweisbeschlussErgaenzung = [.umfangDerErweiterung] ∧
    begehren .anfechtungBeschlussGeschaeftsordnungsausschuss = [.beschlussGeschaeftsordnungsausschussRechtswidrig] := by
  decide

/-! ## Pflichtinhalt und Anlagen -/

/-- Was der Schriftsatz enthalten muss (Abs 2 der §§ 56c, 56d, 56e, 56g). Die Verfahren nach § 56f und § 56h nennen keinen Pflichtinhalt: `none`, nicht
    „leer“.
    @key p56c/abs2/satz1, p56c/abs2/z1, p56c/abs2/z2, p56c/abs2/z3, p56c/abs2/z4, p56c/abs2/z5
    @key p56d/abs2/satz1, p56d/abs2/z1, p56d/abs2/z2, p56d/abs2/z3, p56d/abs2/z4, p56d/abs2/z5
    @key p56e/abs2/satz1, p56e/abs2/z1, p56e/abs2/z2, p56e/abs2/z3, p56e/abs2/z4, p56e/abs2/z5, p56e/abs2/z6
    @key p56g/abs2/satz1, p56g/abs2/z1, p56g/abs2/z2, p56g/abs2/z3, p56g/abs2/z4, p56g/abs2/z5, p56g/abs2/z6 -/
def inhaltVerlangt : Verfahren → Option (List Bestandteil)
  | .anfechtungBeschlussGeschaeftsordnungsausschuss =>
      some [.bezeichnungBeschlussOderBericht, .sachverhalt, .gruende, .beweise, .rechtzeitigkeit]
  | .beweisbeschlussGrundsaetzlich | .beweisbeschlussErgaenzung =>
      some [.bezeichnungBeschlussOderBericht, .sachverhalt, .gruende, .beweise, .rechtzeitigkeit]
  | .beweiserhebung | .auskunftspersonLadung =>
      some [.bezeichnungVerlangen, .bezeichnungBeschluss, .sachverhalt, .gruende, .beweise, .rechtzeitigkeit]
  | .informationspflicht | .strafverfolgung => none

/-- Die Verfahren zu § 56c und § 56d verlangen fünf Bestandteile, die zu § 56e und § 56g sechs, die zu § 56f und § 56h keine Angabe. -/
theorem inhaltVerlangt_beispiele :
    (inhaltVerlangt .anfechtungBeschlussGeschaeftsordnungsausschuss).map List.length = some 5 ∧
    (inhaltVerlangt .beweisbeschlussGrundsaetzlich).map List.length = some 5 ∧
    (inhaltVerlangt .beweisbeschlussErgaenzung).map List.length = some 5 ∧
    (inhaltVerlangt .beweiserhebung).map List.length = some 6 ∧
    (inhaltVerlangt .auskunftspersonLadung).map List.length = some 6 ∧
    inhaltVerlangt .informationspflicht = none ∧ inhaltVerlangt .strafverfolgung = none := by
  decide

/-- Fehlt dem Schriftsatz nach § 56e die Bezeichnung des Beschlusses, fehlt genau sie; ein vollständiger hat keinen Mangel; zu § 56f lässt
    sich nichts sagen (`none`). -/
def inhaltFehlt (v : Verfahren) (enthalten : List Bestandteil) : Option (List Bestandteil) :=
  (inhaltVerlangt v).map (fun verlangt => fehlend verlangt enthalten)

/-- Alle drei Fälle. -/
theorem inhaltFehlt_beispiele :
    inhaltFehlt .beweiserhebung [.bezeichnungVerlangen, .sachverhalt, .gruende, .beweise, .rechtzeitigkeit] =
      some [Bestandteil.bezeichnungBeschluss] ∧
    inhaltFehlt .beweiserhebung [.bezeichnungVerlangen, .bezeichnungBeschluss, .sachverhalt, .gruende, .beweise, .rechtzeitigkeit] = some [] ∧
    inhaltFehlt .informationspflicht [] = none := by
  decide

/-- Eine beizulegende Unterlage. -/
inductive Anlage where
  /-- Ausfertigung, Abschrift oder Kopie des Verlangens. -/
  | verlangen
  /-- Ausfertigung, Abschrift oder Kopie des Beschlusses bzw. Berichts des Geschäftsordnungsausschusses. -/
  | beschlussOderBericht
  /-- Die gegenständlichen Teile des Protokolls der Ausschusssitzung. -/
  | protokollteile
  /-- Ausfertigung, Abschrift oder Kopie des Beschlusses des Untersuchungsausschusses. -/
  | beschlussUntersuchungsausschuss
  deriving DecidableEq, Repr

/-- Was dem Schriftsatz anzuschließen ist (Abs 3 der §§ 56c, 56d, 56e, 56g); zu § 56f und § 56h `none`.
    @key p56c/abs3, p56d/abs3, p56e/abs3, p56g/abs3 -/
def anlagenVerlangt : Verfahren → Option (List Anlage)
  | .anfechtungBeschlussGeschaeftsordnungsausschuss => some [.verlangen, .beschlussOderBericht]
  | .beweisbeschlussGrundsaetzlich | .beweisbeschlussErgaenzung => some [.beschlussOderBericht]
  | .beweiserhebung | .auskunftspersonLadung => some [.verlangen, .protokollteile, .beschlussUntersuchungsausschuss]
  | .informationspflicht | .strafverfolgung => none

/-- Die Anlagen je Verfahren: zwei, eine, drei, keine Angabe. -/
theorem anlagen_beispiele :
    anlagenVerlangt .anfechtungBeschlussGeschaeftsordnungsausschuss = some [.verlangen, .beschlussOderBericht] ∧
    anlagenVerlangt .beweisbeschlussGrundsaetzlich = some [.beschlussOderBericht] ∧
    anlagenVerlangt .beweisbeschlussErgaenzung = some [.beschlussOderBericht] ∧
    anlagenVerlangt .beweiserhebung = some [.verlangen, .protokollteile, .beschlussUntersuchungsausschuss] ∧
    anlagenVerlangt .auskunftspersonLadung = some [.verlangen, .protokollteile, .beschlussUntersuchungsausschuss] ∧
    anlagenVerlangt .informationspflicht = none ∧ anlagenVerlangt .strafverfolgung = none := by
  decide

/-- Parteien des Verfahrens. -/
inductive Partei where
  /-- Die Anfechtungswerber bzw. Antragsteller. -/
  | anfechtungswerberOderAntragsteller
  /-- Die beschlussfassende Mehrheit im Geschäftsordnungsausschuss. -/
  | beschlussfassendeMehrheit
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Die zur Vorlage der Beweismittel verpflichteten Organe des Bundes, der Länder, der Gemeinden und der Gemeindeverbände sowie
      der sonstigen Selbstverwaltungskörper. -/
  | vorlagepflichtigeOrgane
  deriving DecidableEq, Repr

/-- Parteien des Verfahrens (§ 56c Abs 4, § 56d Abs 5); zu den übrigen Verfahren dieses Moduls nennt der Text keine Parteien (`none`).
    @key p56c/abs4, p56d/abs5 -/
def parteien : Verfahren → Option (List Partei)
  | .anfechtungBeschlussGeschaeftsordnungsausschuss =>
      some [.anfechtungswerberOderAntragsteller, .beschlussfassendeMehrheit, .bundesregierung]
  | .beweisbeschlussGrundsaetzlich | .beweisbeschlussErgaenzung =>
      some [.anfechtungswerberOderAntragsteller, .beschlussfassendeMehrheit, .vorlagepflichtigeOrgane]
  | _ => none

/-- Die Bundesregierung ist nur im Verfahren nach § 56c Partei, die vorlagepflichtigen Organe nur im Verfahren nach § 56d; zu § 56e
    nennt der Text keine Parteien. -/
theorem parteien_beispiele :
    (Partei.bundesregierung ∈ (parteien .anfechtungBeschlussGeschaeftsordnungsausschuss).getD []) ∧
    (Partei.bundesregierung ∉ (parteien .beweisbeschlussGrundsaetzlich).getD []) ∧
    (Partei.vorlagepflichtigeOrgane ∈ (parteien .beweisbeschlussErgaenzung).getD []) ∧
    (Partei.vorlagepflichtigeOrgane ∉ (parteien .anfechtungBeschlussGeschaeftsordnungsausschuss).getD []) ∧
    parteien .beweiserhebung = none ∧
    parteien .anfechtungBeschlussGeschaeftsordnungsausschuss =
      some [.anfechtungswerberOderAntragsteller, .beschlussfassendeMehrheit, .bundesregierung] ∧
    parteien .beweisbeschlussGrundsaetzlich = some [.anfechtungswerberOderAntragsteller, .beschlussfassendeMehrheit, .vorlagepflichtigeOrgane] ∧
    parteien .beweisbeschlussErgaenzung = parteien .beweisbeschlussGrundsaetzlich := by
  decide

/-! ## Fristen -/

/-- Die Frist, nach der der Antrag „nicht mehr zulässig“ ist bzw. die Anfechtungsfrist, beträgt in allen sechs Verfahren zwei Wochen.
    @key p56c/abs1/satz1, p56d/abs4/satz1, p56d/abs4/satz2, p56e/abs4, p56f/abs1, p56g/abs4, p56h/abs1 -/
def fristWochen : Nat := 2

/-- Die zwei Wochen sind vierzehn Tage. -/
theorem fristWochen_wert : fristWochen = 2 ∧ 7 * fristWochen = 14 := by decide

/-- Das Ereignis, an dem die Zweiwochenfrist anknüpft. -/
inductive Ereignis where
  /-- Der Zeitpunkt, den der Präsident des Nationalrates nach § 4 Abs 2 der Verfahrensordnung festgestellt hat (§ 56c Abs 1 Satz 2, § 56d Abs 4 Satz 1). -/
  | feststellungPraesident
  /-- Der Beginn der Behandlung des Berichts des Geschäftsordnungsausschusses im Nationalrat (§ 56c Abs 1 Satz 3). -/
  | behandlungsbeginnBericht
  /-- Die Veröffentlichung des grundsätzlichen Beweisbeschlusses samt Ergänzung nach § 24 Abs 5 der Verfahrensordnung (§ 56d Abs 4 Satz 2). -/
  | veroeffentlichungErgaenzung
  /-- Der Beschluss des Untersuchungsausschusses (§ 56e Abs 4, § 56g Abs 4). -/
  | beschlussUntersuchungsausschuss
  /-- Der Ablauf der Frist nach § 27 Abs 4 der Verfahrensordnung (§ 56f Abs 1). -/
  | ablaufFristInformationen
  /-- Der Ablauf der Frist nach § 58 Abs 5 der Verfahrensordnung (§ 56h Abs 1). -/
  | ablaufFristStrafverfolgung
  deriving DecidableEq, Repr

/-- Das Ereignis, an dem die Frist des Verfahrens anknüpft. Beim Verfahren nach § 56c ist es nur bei teilweiser Unzulässigkeit die Feststellung des
    Präsidenten; bei gänzlicher Unzulässigkeit ist es nach Lesart 1 der Behandlungsbeginn (siehe `beginn56c`). Hier steht die Feststellung des
    Präsidenten; die vollständige Rechnung für § 56c leistet `anfechtungRechtzeitig56c`. -/
def ereignis : Verfahren → Ereignis
  | .anfechtungBeschlussGeschaeftsordnungsausschuss => .feststellungPraesident
  | .beweisbeschlussGrundsaetzlich => .feststellungPraesident
  | .beweisbeschlussErgaenzung => .veroeffentlichungErgaenzung
  | .beweiserhebung => .beschlussUntersuchungsausschuss
  | .informationspflicht => .ablaufFristInformationen
  | .auskunftspersonLadung => .beschlussUntersuchungsausschuss
  | .strafverfolgung => .ablaufFristStrafverfolgung

/-- Die möglichen Beginne der Frist, wenn das Ereignis am Tag `tag` liegt: Bei einem Fristablauf der Tag des Ablaufs (Lesart 1) oder der Tag danach
    (Lesart 2), sonst nur der Tag des Ereignisses.
    @key p56f/abs1, p56h/abs1 -/
def beginne (e : Ereignis) (tag : Tag) : Tag × Tag :=
  match e with
  | .ablaufFristInformationen => (tag, tag + 1)
  | .ablaufFristStrafverfolgung => (tag, tag + 1)
  | _ => (tag, tag)

/-- Ist ein Schriftsatz im Verfahren `v`, am Tag `eingebracht` zur Post gegeben oder überreicht, rechtzeitig? Das Ereignis liegt am Tag `tag`.
    `ja`, wenn nach allen Lesarten des Beginns rechtzeitig, `nein`, wenn nach allen verspätet, sonst `offen`.
    Für das Verfahren nach § 56c hängt der Beginn von der Art der Unzulässigerklärung ab (Satz 2 gegen Satz 3): Dieser Aufruf kann das nicht
    wissen und liefert dort `offen`; für § 56c gilt `anfechtungRechtzeitig56c`.
    @key p56c/abs1/satz2 -/
def rechtzeitig (k : Fristkalender) (v : Verfahren) (tag eingebracht : Tag) : Wertung :=
  match v with
  | .anfechtungBeschlussGeschaeftsordnungsausschuss => .offen
  | _ =>
    let b := beginne (ereignis v) tag
    wochenfristGewahrtLesarten k b.1 b.2 eingebracht fristWochen

/-- Beschluss des Untersuchungsausschusses am Mittwoch, 4. November 2026: Die Frist endet am Mittwoch, 18. November; am letzten Tag ja, am Tag danach
    nein, am Tag davor ja (§ 56e Abs 4). -/
theorem rechtzeitig_beispiele :
    rechtzeitig kalender2026 .beweiserhebung (tagNr 2026 11 4) (tagNr 2026 11 17) = .ja ∧
    rechtzeitig kalender2026 .beweiserhebung (tagNr 2026 11 4) (tagNr 2026 11 18) = .ja ∧
    rechtzeitig kalender2026 .beweiserhebung (tagNr 2026 11 4) (tagNr 2026 11 19) = .nein ∧
    rechtzeitig kalender2026 .auskunftspersonLadung (tagNr 2026 11 4) (tagNr 2026 11 18) = .ja ∧
    rechtzeitig kalender2026 .auskunftspersonLadung (tagNr 2026 11 4) (tagNr 2026 11 19) = .nein := by
  decide +kernel

/-- Ein Fristende am Samstag rückt auf den Montag: Beschluss am Samstag, 7. November 2026, Ende rechnerisch am Samstag, 21. November, tatsächlich am Montag,
    23. November (§ 126 Abs 2 ZPO). -/
theorem rechtzeitig_wochenende :
    rechtzeitig kalender2026 .beweiserhebung (tagNr 2026 11 7) (tagNr 2026 11 23) = .ja ∧
    rechtzeitig kalender2026 .beweiserhebung (tagNr 2026 11 7) (tagNr 2026 11 24) = .nein := by
  decide +kernel

/-- Das Ereignis jedes der sieben Verfahren: Feststellung des Präsidenten (§ 56c, § 56d Satz 1), Veröffentlichung (§ 56d Satz 2), Beschluss des Ausschusses (§ 56e, § 56g), Fristablauf der Verfahrensordnung (§ 56f, § 56h);
    die Ereignisse der Verfahren zu § 56e und § 56g stimmen überein, so auch ihr Ergebnis. -/
theorem ereignis_beispiele :
    ereignis .anfechtungBeschlussGeschaeftsordnungsausschuss = .feststellungPraesident ∧
    ereignis .beweisbeschlussGrundsaetzlich = .feststellungPraesident ∧
    ereignis .beweisbeschlussErgaenzung = .veroeffentlichungErgaenzung ∧
    ereignis .beweiserhebung = .beschlussUntersuchungsausschuss ∧
    ereignis .informationspflicht = .ablaufFristInformationen ∧
    ereignis .auskunftspersonLadung = .beschlussUntersuchungsausschuss ∧
    ereignis .strafverfolgung = .ablaufFristStrafverfolgung := by
  decide

/-- Beginne bei Fristablauf: der Tag selbst und der Tag danach, bei den anderen Ereignissen nur der Tag. -/
theorem beginne_beispiele :
    beginne .ablaufFristInformationen 10 = (10, 11) ∧ beginne .ablaufFristStrafverfolgung 10 = (10, 11) ∧
    beginne .feststellungPraesident 10 = (10, 10) ∧ beginne .beschlussUntersuchungsausschuss 10 = (10, 10) ∧
    beginne .veroeffentlichungErgaenzung 10 = (10, 10) ∧ beginne .behandlungsbeginnBericht 10 = (10, 10) := by
  decide

/-- Für das Verfahren nach § 56c liefert `rechtzeitig` keine Aussage, weil der Beginn von der Art der Unzulässigerklärung abhängt;
    bei gänzlicher Unzulässigkeit sind es zwei Lesarten (`offen` im Zwischenbereich, `lesarten_56c_ganz`). -/
theorem rechtzeitig_56c_offen (k : Fristkalender) (tag eingebracht : Tag) :
    rechtzeitig k .anfechtungBeschlussGeschaeftsordnungsausschuss tag eingebracht = .offen := rfl

/-- Wie wird der Beginn der Frist des § 56c bei teilweiser oder gänzlicher Unzulässigkeitserklärung bestimmt? -/
inductive Unzulaessigerklaerung where
  /-- Das Verlangen ist ganz oder teilweise für unzulässig erklärt worden, aber nicht gänzlich. -/
  | teilweise
  /-- Das Verlangen ist gänzlich für unzulässig erklärt worden (Satz 3). -/
  | gaenzlich
  deriving DecidableEq, Repr

/-- Die möglichen Beginne der Anfechtungsfrist des § 56c (Satz 2 und 3): bei teilweiser Unzulässigkeit der Zeitpunkt, den der Präsident festgestellt hat; bei
    gänzlicher Unzulässigkeit der Behandlungsbeginn (Lesart 1, Satz 3 verdrängt Satz 2) oder der Zeitpunkt des Präsidenten (Lesart 2).
    @key p56c/abs1/satz3 -/
def beginn56c (art : Unzulaessigerklaerung) (praesidentZeitpunkt behandlungsbeginn : Tag) : Tag × Tag :=
  match art with
  | .teilweise => (praesidentZeitpunkt, praesidentZeitpunkt)
  | .gaenzlich => (behandlungsbeginn, praesidentZeitpunkt)

/-- Ist die Anfechtung nach § 56c am Tag `eingebracht` rechtzeitig? `offen`, wo die Lesarten von Satz 2 und Satz 3 auseinandergehen.
    @key p56c/abs1/satz2 -/
def anfechtungRechtzeitig56c (k : Fristkalender) (art : Unzulaessigerklaerung) (praesidentZeitpunkt behandlungsbeginn eingebracht : Tag) : Wertung :=
  let b := beginn56c art praesidentZeitpunkt behandlungsbeginn
  wochenfristGewahrtLesarten k b.1 b.2 eingebracht fristWochen

/-- Zeitpunkt des Präsidenten am Montag, 2. November 2026, Behandlungsbeginn am Mittwoch, 4. November: Bei teilweiser Unzulässigkeit endet die Frist am 16. November (ja am 16.,
    nein am 17.); bei gänzlicher Unzulässigkeit liegt das Ende nach Lesart 2 am 16., nach Lesart 1 am 18. November: ja bis 16., offen am 17. und 18., nein am 19. -/
theorem lesarten_56c_ganz :
    anfechtungRechtzeitig56c kalender2026 .teilweise (tagNr 2026 11 2) (tagNr 2026 11 4) (tagNr 2026 11 16) = .ja ∧
    anfechtungRechtzeitig56c kalender2026 .teilweise (tagNr 2026 11 2) (tagNr 2026 11 4) (tagNr 2026 11 17) = .nein ∧
    anfechtungRechtzeitig56c kalender2026 .gaenzlich (tagNr 2026 11 2) (tagNr 2026 11 4) (tagNr 2026 11 16) = .ja ∧
    anfechtungRechtzeitig56c kalender2026 .gaenzlich (tagNr 2026 11 2) (tagNr 2026 11 4) (tagNr 2026 11 17) = .offen ∧
    anfechtungRechtzeitig56c kalender2026 .gaenzlich (tagNr 2026 11 2) (tagNr 2026 11 4) (tagNr 2026 11 18) = .offen ∧
    anfechtungRechtzeitig56c kalender2026 .gaenzlich (tagNr 2026 11 2) (tagNr 2026 11 4) (tagNr 2026 11 19) = .nein := by
  decide +kernel

/-- Fristablauf nach § 27 Abs 4 der Verfahrensordnung am Donnerstag, 5. November 2026: Beginnt die Frist am Tag des Ablaufs, endet sie am Donnerstag, 19. November;
    beginnt sie am Tag danach, am Freitag, 20. November. Bis 19. ja, am 20. offen, am 21. nein (§ 56f Abs 1). -/
theorem lesarten_56f :
    rechtzeitig kalender2026 .informationspflicht (tagNr 2026 11 5) (tagNr 2026 11 19) = .ja ∧
    rechtzeitig kalender2026 .informationspflicht (tagNr 2026 11 5) (tagNr 2026 11 20) = .offen ∧
    rechtzeitig kalender2026 .informationspflicht (tagNr 2026 11 5) (tagNr 2026 11 21) = .nein ∧
    rechtzeitig kalender2026 .strafverfolgung (tagNr 2026 11 5) (tagNr 2026 11 20) = .offen ∧
    rechtzeitig kalender2026 .strafverfolgung (tagNr 2026 11 5) (tagNr 2026 11 19) = .ja ∧
    rechtzeitig kalender2026 .strafverfolgung (tagNr 2026 11 5) (tagNr 2026 11 21) = .nein := by
  decide +kernel

/-- Äußerung der Bundesregierung binnen zwei Wochen (§ 56c Abs 5): Die Frist beginnt mit der Zustellung der Mitteilung (Annahme); am letzten Tag ja, am Tag danach nein.
    @key p56c/abs5 -/
def aeusserungBundesregierung (k : Fristkalender) (zustellung eingebracht : Tag) : Bool :=
  wochenfristGewahrt k zustellung eingebracht fristWochen

/-- Zustellung am Montag, 2. November 2026: Ende am Montag, 16. November. -/
theorem aeusserungBundesregierung_grenzen :
    aeusserungBundesregierung kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 16) = true ∧
    aeusserungBundesregierung kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 17) = false := by
  decide +kernel

/-! ## Entscheidung -/

/-- „tunlichst aber binnen vier Wochen“ (§ 56c Abs 6, § 56d Abs 6, § 56e Abs 6, § 56f Abs 3, § 56g Abs 6): Liegt die Entscheidung am Tag `entscheidung` nicht später als 28 Tage
    nach dem Bezugstag? Das ist ein Ziel, keine Frist mit Rechtsfolge; das Überschreiten macht die Entscheidung nicht unwirksam.
    @key p56c/abs6, p56d/abs6, p56e/abs6, p56f/abs3, p56g/abs6 -/
def vierWochenZiel (bezug entscheidung : Tag) : Bool := decide (entscheidung ≤ bezug + 28)

/-- Am 28. Tag ja, am 29. Tag nicht mehr im Ziel. -/
theorem vierWochenZiel_grenzen :
    vierWochenZiel 100 128 = true ∧ vierWochenZiel 100 129 = false ∧ vierWochenZiel 100 100 = true := by
  decide

/-- Ist der Beschluss des Geschäftsordnungsausschusses für rechtswidrig zu erklären (§ 56c Abs 7 Satz 1)? Zurückzuweisen und abzuweisen sind Wertungen; die Verknüpfung steht in
    `GrundbausteineVfGH.fuerRechtswidrigZuErklaeren`.
    @key p56c/abs7/satz1 -/
def beschlussRechtswidrig (zurueckzuweisen abzuweisen : Wertung) : Wertung :=
  fuerRechtswidrigZuErklaeren zurueckzuweisen abzuweisen

/-- Erklärt der Verfassungsgerichtshof den Beschluss für rechtswidrig, gilt der Untersuchungsausschuss in dem Umfang als eingesetzt (§ 56c Abs 7 Satz 2); sonst folgt aus dem Satz nichts (`offen`).
    @key p56c/abs7/satz2 -/
def untersuchungsausschussGiltAlsEingesetzt (rechtswidrigErklaert : Wertung) : Wertung :=
  anEntscheidungGeknuepft rechtswidrigErklaert

/-- Eine feststehende Rechtswidrigkeitserklärung setzt den Ausschuss ein, bei Abweisung oder offener Lage folgt nichts. -/
theorem eingesetzt_beispiele :
    untersuchungsausschussGiltAlsEingesetzt (beschlussRechtswidrig .nein .nein) = .ja ∧
    untersuchungsausschussGiltAlsEingesetzt (beschlussRechtswidrig .ja .nein) = .offen ∧
    untersuchungsausschussGiltAlsEingesetzt (beschlussRechtswidrig .nein .offen) = .offen := by
  decide

/-- § 56d Abs 7: Mit der Entscheidung über den Antrag zur Ergänzung wird die Ergänzung im festgestellten erweiterten Umfang wirksam. Ab dem Tag der Entscheidung (Verkündung oder
    Zustellung, siehe Spannungen) `ja`; vorher regelt der Satz nichts (`offen`).
    @key p56d/abs7 -/
def ergaenzungWirksamAb (entscheidung heute : Tag) : Wertung :=
  if entscheidung ≤ heute then .ja else .offen

/-- Am Tag der Entscheidung ja, am Tag davor offen. -/
theorem ergaenzungWirksam_grenzen :
    ergaenzungWirksamAb 100 100 = .ja ∧ ergaenzungWirksamAb 100 99 = .offen ∧ ergaenzungWirksamAb 100 101 = .ja := by
  decide

/-- Wird das Verlangen auf Erhebung weiterer Beweise bzw. auf Ladung einer Auskunftsperson wirksam (§ 56e Abs 7, § 56g Abs 7)? Mit der Feststellung der Rechtswidrigkeit des Beschlusses ja; sonst folgt aus dem Text nichts.
    @key p56e/abs7, p56g/abs7 -/
def verlangenWirksam (rechtswidrigFestgestellt : Wertung) : Wertung :=
  anEntscheidungGeknuepft rechtswidrigFestgestellt

/-- Alle drei Eingaben. -/
theorem verlangenWirksam_beispiele :
    verlangenWirksam .ja = .ja ∧ verlangenWirksam .nein = .offen ∧ verlangenWirksam .offen = .offen := by
  decide

/-! ## Innehalten bis zur Entscheidung -/

/-- In welchen Verfahren gilt die Beschränkung der Handlungen bis zur Verkündung bzw. Zustellung des Erkenntnisses? In den Verfahren nach den §§ 56e, 56f, 56g und 56h (jeweils Abs 5 bzw. Abs 2), nicht in
    denen nach § 56c und § 56d. -/
def innehaltenGilt : Verfahren → Bool
  | .beweiserhebung => true
  | .informationspflicht => true
  | .auskunftspersonLadung => true
  | .strafverfolgung => true
  | _ => false

/-- Darf in der Zwischenzeit eine Handlung vorgenommen werden? Gilt die Beschränkung im Verfahren nicht, regelt dieser Abschnitt nichts (`offen`); sonst nur, was durch das Erkenntnis nicht
    beeinflusst werden kann oder nicht abschließend regelt und keinen Aufschub gestattet (`GrundbausteineVfGH.handlungErlaubt`).
    @key p56e/abs5, p56f/abs2, p56g/abs5, p56h/abs2 -/
def handlungInZwischenzeit (v : Verfahren) (unbeeinflussbar nichtAbschliessend keinAufschub : Wertung) : Wertung :=
  if innehaltenGilt v then handlungErlaubt unbeeinflussbar nichtAbschliessend keinAufschub else .offen

/-- In den vier Verfahren gilt die Beschränkung (auch der Verbotsfall `nein`), in den beiden anderen ist die Lage offen. -/
theorem handlung_beispiele :
    handlungInZwischenzeit .beweiserhebung .nein .nein .ja = .nein ∧
    handlungInZwischenzeit .informationspflicht .ja .nein .nein = .ja ∧
    handlungInZwischenzeit .auskunftspersonLadung .nein .ja .ja = .ja ∧
    handlungInZwischenzeit .strafverfolgung .nein .nein .nein = .nein ∧
    handlungInZwischenzeit .anfechtungBeschlussGeschaeftsordnungsausschuss .nein .nein .nein = .offen ∧
    handlungInZwischenzeit .beweisbeschlussGrundsaetzlich .ja .ja .ja = .offen := by
  decide

end AustrianLawLean.VfGG.UntersuchungsausschussAnfechtungVfGH
