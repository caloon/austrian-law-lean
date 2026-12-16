import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.UebergangEinkuenfte

/-!
# Anlage 2 zu § 94 Z 2 EStG 1988: Gesellschaften im Sinne der Mutter-Tochter-Richtlinie

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Anl. 2 (`NOR40258474`). Die Anlage heißt „Anlage 2 zu § 94 Z 2“ in der Fassung der Bundesgesetze BGBl. I Nr. 13/2014 und Nr. 77/2016.

Anlage 2 bestimmt, welche Gesellschaften „Gesellschaften im Sinne des Artikels 2 der Richtlinie 2011/96/EU“ sind (Mutter-Tochter-Richtlinie, für die Befreiung der Kapitalertragsteuer nach § 94 Z 2): jede Gesellschaft, die
eine der in Z 1 für die Mitgliedstaaten aufgezählten Formen aufweist (lit a bis ac), nach dem Steuerrecht eines Mitgliedstaates dort ansässig ist und nicht als außerhalb der Gemeinschaft ansässig betrachtet wird (Z 2) und einer der in Z 3
aufgezählten Steuern ohne Wahlmöglichkeit und ohne Befreiung unterliegt. Der Schlussteil nennt die Stichtage, ab denen die einzelnen Fassungen und Aufzählungen anzuwenden sind. Die Rechtsformen der Z 1 stehen im Text; das Modell führt
sie als Aufzählung der Buchstaben mit dem zugehörigen Mitgliedstaat (`Z1Lit`, `staat`) und die Steuern der Z 3 als Text (`steuerText`). Den Typ `Anordnung` liefert `UebergangEinkuenfte`; die Richtlinie selbst ist im EU-Recht, nicht hier, geregelt.

Zitate:
* **Anl. 2 EStG 1988:**
  * Anl 2 Satz 1: „Gesellschaften im Sinne des Artikels 2 der Richtlinie 2011/96/EU über das gemeinsame Steuersystem der Mutter- und Tochtergesellschaften verschiedener Mitgliedstaaten, ABl. Nr. L 345 vom 29.12.2011 S. 8.“
  * Anl 2 Satz 2: „Gesellschaft im Sinne des Artikels 2 der genannten Richtlinie ist jede Gesellschaft, die“
  * Anl 2 Z 1 Satz 1: „eine der angeführten Formen aufweist:“
  * Anl 2 Z 1 lit a: „Die gemäß der Verordnung (EG) Nr. 2157/2001 des Rates vom 8. Oktober 2001 über das Statut der Europäischen Gesellschaft (SE) und der Richtlinie 2001/86/EG des Rates vom 8. Oktober 2001 zur Ergänzung des Statuts der Europäischen Gesellschaft hinsichtlich der Beteiligung der Arbeitnehmer gegründeten Gesellschaften sowie die gemäß der Verordnung (EG) Nr. 1435/2003 des Rates vom 22. Juli 2003 über das Statut der Europäischen Genossenschaft (SCE) und gemäß der Richtlinie 2003/72/EG des Rates vom 22. Juli 2003 zur Ergänzung des Statuts der Europäischen Genossenschaft hinsichtlich der Beteiligung der Arbeitnehmer gegründeten Genossenschaften;“
  * Anl 2 Z 1 lit b: „Gesellschaften belgischen Rechts mit der Bezeichnung „société anonyme“/„naamloze vennootschap“, „société en commandite par actions“/„commanditaire vennootschap op aandelen“, „société privée à responsabilité limitée“/„besloten vennootschap met beperkte aansprakelijkheid“, „société coopérative à responsabilité limitée“/„coöperatieve vennootschap met beperkte aansprakelijkheid“, „société coopérative à responsabilité illimitée“/„coöperatieve vennootschap met onbeperkte aansprakelijkheid“, „société en nom collectif“/„vennootschap onder firma“, „société en commandite simple“/„gewone commanditaire vennootschap“, öffentliche Unternehmen, die eine der genannten Rechtsformen angenommen haben, und andere nach belgischem Recht gegründete Gesellschaften, die der belgischen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit c: „Gesellschaften bulgarischen Rechts mit der Bezeichnung „събирателнот дрүҗество“, „қомандитното дрүҗество“, дрүҗеството с ограничена отговорност“, „акционерното дрүҗество“ „қомандитното дрүҗество с акции“, неперсонифицирано дрүҗество“ кооперации“, „кооперативни съюзи“, „държавни предприятия“, die nach bulgarischem Recht gegründet wurden und gewerbliche Tätigkeiten ausüben;“
  * Anl 2 Z 1 lit d: „Gesellschaften tschechischen Rechts mit der Bezeichnung „akciová společnost“, „společnost s ručením omezeným“;“
  * Anl 2 Z 1 lit e Satz 1: „Gesellschaften dänischen Rechts mit der Bezeichnung „aktieselskab“ oder „anpartsselskab“.“
  * Anl 2 Z 1 lit e Satz 2: „Weitere nach dem Körperschaftsteuergesetz steuerpflichtige Gesellschaften, soweit ihr steuerbarer Gewinn nach den allgemeinen steuerrechtlichen Bestimmungen für die „aktieselskaber“ ermittelt und besteuert wird;“
  * Anl 2 Z 1 lit f: „Gesellschaften deutschen Rechts mit der Bezeichnung „Aktiengesellschaft“, „Kommanditgesellschaft auf Aktien“, „Gesellschaft mit beschränkter Haftung“, „Versicherungsverein auf Gegenseitigkeit“, „Erwerbs- und Wirtschaftsgenossenschaft“, „Betrieb gewerblicher Art von juristischen Personen des öffentlichen Rechts“, und andere nach deutschem Recht gegründete Gesellschaften, die der deutschen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit g: „Gesellschaften estnischen Rechts mit der Bezeichnung „täisühing“, „usaldusühing“, „osaühing“, „aktsiaselts“, „tulundusühistu“;“
  * Anl 2 Z 1 lit h: „Gesellschaften griechischen Rechts mit der Bezeichnung „ανώνυμη εταιρεία“, „εταιρεία περισμένης ευθύνης (Ε.Π.Ε.)“ und andere nach griechischem Recht gegründete Gesellschaften, die der griechischen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit i Satz 1: „Gesellschaften spanischen Rechts mit der Bezeichnung „sociedad anónima“, „sociedad comanditaria por acciones“, „sociedad de responsabilidad limitada“, die öffentlich-rechtlichen Körperschaften, deren Tätigkeit unter das Privatrecht fällt.“
  * Anl 2 Z 1 lit i Satz 2: „Andere nach spanischem Recht gegründete Körperschaften, die der spanischen Körperschaftsteuer („impuesto sobre sociedades“) unterliegen;“
  * Anl 2 Z 1 lit j: „Gesellschaften französischen Rechts mit der Bezeichnung „société anonyme“, „société en commandite par actions“, „société à responsabilité limitée“, „sociétés par actions simplifiées“, „sociétés d'assurance mutuelle“, „caisses d'épargne et de prévoyance“, „sociétés civiles“, die automatisch der Körperschaftsteuer unterliegen, „coopératives“, „unions de coopératives“, die öffentlichen Industrie- und Handelsbetriebe und -unternehmen und andere nach französischem Recht gegründete Gesellschaften, die der französischen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit k: „nach irischem Recht gegründete oder eingetragene Gesellschaften, gemäß dem Industrial and Provident Societies Act eingetragene Körperschaften, gemäß dem Building Societies Act gegründete „building societies“ und „trustee savings banks“ im Sinne des Trustee Savings Banks Act von 1989;“
  * Anl 2 Z 1 lit l: „Gesellschaften italienischen Rechts mit der Bezeichnung „società per azioni“, „società in accomandita per azioni“, „società a responsibilità limitata“, „società cooperative“, „società di mutua assicurazione“ sowie öffentliche und private Körperschaften, deren Tätigkeit ganz oder überwiegend handelsgewerblicher Art ist;“
  * Anl 2 Z 1 lit m: „Gesellschaften zyprischen Rechts mit der Bezeichnung „εταιρείες“ im Sinne der Einkommensteuergesetze;“
  * Anl 2 Z 1 lit n: „Gesellschaften lettischen Rechts mit der Bezeichnung „akciju sabiedrība“, „sabiedrība ar ierobežotu atbildību“;“
  * Anl 2 Z 1 lit o: „Gesellschaften litauischen Rechts;“
  * Anl 2 Z 1 lit p: „Gesellschaften luxemburgischen Rechts mit der Bezeichnung „société anonyme“, „société en commandite par actions“, „société à responsabilité limitée“, „société coopérative“, „société coopérative organisée comme une société anonyme“, „association d'assurances mutuelles“, „association d'épargne-pension“, „entreprise de nature commerciale, industrielle ou minière de l'Etat, des communes, des syndicats de communes, des établissements publics et des autres personnes morales de droit public“ sowie andere nach luxemburgischem Recht gegründete Gesellschaften, die der luxemburgischen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit q: „Gesellschaften ungarischen Rechts mit der Bezeichnung „közkereseti társaság“, „betéti társaság“, „közös vállalat“, „korlátolt felelősségű társaság“, „részvénytársaság“, „egyesülés“, „szövetkezet“;“
  * Anl 2 Z 1 lit r: „Gesellschaften maltesischen Rechts mit der Bezeichnung „Kumpaniji ta' Responsabilita' Limitata“, „Soċjetajiet en commandite li l-kapital tagħhom maqsum f'azzjonijiet“;“
  * Anl 2 Z 1 lit s: „Gesellschaften niederländischen Rechts mit der Bezeichnung „naamloze vennnootschap“, „besloten vennootschap met beperkte aansprakelijkheid“, „Open commanditaire vennootschap“, „Coöperatie“, „onderlinge waarborgmaatschappij“, „Fonds voor gemene rekening“, „vereniging op coöperatieve grondslag“, „vereniging welke op onderlinge grondslag als verzekeraar of kredietinstelling optreedt“ und andere nach niederländischem Recht gegründete Gesellschaften, die der niederländischen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit t: „Gesellschaften österreichischen Rechts mit der Bezeichnung „Aktiengesellschaft“, „Gesellschaft mit beschränkter Haftung“, „Flexible Kapitalgesellschaft“, „Versicherungsvereine auf Gegenseitigkeit“, „Erwerbs- und Wirtschaftsgenossenschaften“, „Betriebe gewerblicher Art von Körperschaften des öffentlichen Rechts“, „Sparkassen“ und andere nach österreichischem Recht gegründete Gesellschaften, die der österreichischen Körperschaftsteuer unterliegen;“
  * Anl 2 Z 1 lit u: „Gesellschaften polnischen Rechts mit der Bezeichnung: ‚spółka akcyjna‘, ‚spółka z ograniczoną odpowiedzialnością‘, ‚spółka komandytowo-akcyjna‘;“
  * Anl 2 Z 1 lit v: „die nach portugiesischem Recht gegründeten Handelsgesellschaften oder zivilrechtlichen Handelsgesellschaften, Genossenschaften und öffentlichen Unternehmen;“
  * Anl 2 Z 1 lit w: „Gesellschaften rumänischen Rechts mit der Bezeichnung: ‚societăți pe acțiuni‘, ‚societăți în comandită pe acțiuni‘, ‚societăți cu răspundere limitată‘, ‚societăți în nume colectiv‘, ‚societăți în comandită simplă‘;“
  * Anl 2 Z 1 lit x: „Gesellschaften slowenischen Rechts mit der Bezeichnung „delniška družba“, „komanditna družba“, „družba z omejeno odgovornostjo“;“
  * Anl 2 Z 1 lit y: „Gesellschaften slowakischen Rechts mit der Bezeichnung „akciová spoločnosť“, „spoločnosť s ručením obmedzeným“, „komanditná spoločnosť“;“
  * Anl 2 Z 1 lit z: „Gesellschaften finnischen Rechts mit der Bezeichnung „osakeyhtiö“/„aktiebolag“, „osuuskunta“/„andelslag“, „säästöpankki“/„sparbank“ and „vakuutusyhtiö“/„försäkringsbolag“;“
  * Anl 2 Z 1 lit aa: „Gesellschaften schwedischen Rechts mit der Bezeichnung „aktiebolag“, „försäkringsaktiebolag“, „ekonomiska föreningar“, „sparbanker“, „ömsesidiga försäkringsbolag“ und „försäkringsföreningar“,“
  * Anl 2 Z 1 lit ab: „nach dem Recht des Vereinigten Königreichs gegründete Gesellschaften;“
  * Anl 2 Z 1 lit ac: „Gesellschaften kroatischen Rechts mit der Bezeichnung ‚dioničko društvo‘ oder ‚društvo s ograničenom odgovornošću‘ und andere nach kroatischem Recht gegründete Gesellschaften, die der kroatischen Gewinnsteuer unterliegen.“
  * Anl 2 Z 2: „nach dem Steuerrecht eines Mitgliedstaates in Bezug auf den steuerlichen Wohnsitz als in diesem Staat ansässig und auf Grund eines mit einem dritten Staat geschlossenen Doppelbesteuerungsabkommens in Bezug auf den steuerlichen Wohnsitz nicht als außerhalb der Gemeinschaft ansässig betrachtet wird und“
  * Anl 2 Z 3 Satz 1: „ohne Wahlmöglichkeit einer der nachstehenden Steuern“
  * Anl 2 Z 3 Strich 1: „vennootschapsbelasting/impôt des sociétés in Belgien,“
  * Anl 2 Z 3 Strich 2: „selskabsskat in Dänemark,“
  * Anl 2 Z 3 Strich 3: „Körperschaftsteuer in Deutschland,“
  * Anl 2 Z 3 Strich 4: „φόρος εισοδήματος νομικών προσώπων κερδοσκοπικού χαρακτήρα in Griechenland“
  * Anl 2 Z 3 Strich 5: „impuesto sobre sociedades in Spanien,“
  * Anl 2 Z 3 Strich 6: „impôt sur les sociétés in Frankreich,“
  * Anl 2 Z 3 Strich 7: „corporation tax in Irland,“
  * Anl 2 Z 3 Strich 8: „imposta sul reddito delle società in Italien,“
  * Anl 2 Z 3 Strich 9: „impôt sur le revenu des collectivités in Luxemburg,“
  * Anl 2 Z 3 Strich 10: „vennootschapsbelasting in den Niederlanden,“
  * Anl 2 Z 3 Strich 11: „imposto sobre o rendimento das pessoas colectivas in Portugal,“
  * Anl 2 Z 3 Strich 12: „corporation tax im Vereinigten Königreich,“
  * Anl 2 Z 3 Strich 13: „Körperschaftsteuer in Österreich,“
  * Anl 2 Z 3 Strich 14: „yhteisöjen tulovero/inkomstskatten för samfund in Finnland,“
  * Anl 2 Z 3 Strich 15: „statlig inkomstskatt in Schweden,“
  * Anl 2 Z 3 Strich 16: „Daň z příjmů právnických in der Tschechischen Republik,“
  * Anl 2 Z 3 Strich 17: „Tulumaks in Estland,“
  * Anl 2 Z 3 Strich 18: „φόρος Εισοδήματος in Zypern,“
  * Anl 2 Z 3 Strich 19: „uzņēmumu ienākuma nodoklis in Lettland,“
  * Anl 2 Z 3 Strich 20: „Pelno mokestis in Litauen,“
  * Anl 2 Z 3 Strich 21: „Társasági adó, osztalékadó in Ungarn,“
  * Anl 2 Z 3 Strich 22: „Taxxa fuq l-income in Malta,“
  * Anl 2 Z 3 Strich 23: „Podatek dochodowy od osób prawnych in Polen,“
  * Anl 2 Z 3 Strich 24: „Davek od dobička pravnih oseb in Slowenien,“
  * Anl 2 Z 3 Strich 25: „daň z príjmov právnických osôb in der Slowakei,“
  * Anl 2 Z 3 Strich 26: „корлоративен данък in Bulgarien,“
  * Anl 2 Z 3 Strich 27: „impozit pe profit in Rumänien,“
  * Anl 2 Z 3 Strich 28: „porez na dobit in Kroatien“
  * Anl 2 Z 3 Schlussteil: „oder irgendeiner Steuer, die eine dieser Steuern ersetzt, unterliegt, ohne davon befreit zu sein.“
  * Anl 2 Schlussteil Satz 1: „Z 1 lit. a ist anzuwenden: soweit es sich um eine SE handelt, auf Ausschüttungen, die nach dem 7. Oktober 2004 erfolgen, soweit es sich um eine SCE handelt, auf Ausschüttungen, die nach dem 17. August 2006 erfolgen. Z 1 lit. d, g, m, n, o, q, r, u, x und y sind auf Ausschüttungen anzuwenden, die nach dem 30. April 2004 erfolgen. Z 1 lit. c und w sind auf Ausschüttungen anzuwenden, die nach dem 31. Dezember 2006 erfolgen.“
  * Anl 2 Schlussteil Satz 2: „Die Anlage 2 zu § 94 Z 2 EStG in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2014 ist auf Ausschüttungen anzuwenden, die nach dem 30. Juni 2013 erfolgen.“
  * Anl 2 Schlussteil Satz 3: „Die Anlage 2 zu § 94 Z 2 EStG in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2016 ist auf Ausschüttungen anzuwenden, die nach dem 31. Dezember 2015 erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §2`, mit Text, erste 10 Treffer; das Werkzeug fragt Anlagen unter der Nummer 2 ab): 10 Treffer, alle gelesen und gestrichen, weil sie § 2 EStG (Einkommen, Einkünfte, Liebhaberei, Einkunftsquelle) und nicht die Anlage 2 betreffen
(RS0109799, RS0105192, RS0128475, RS0118615, RS0108701, RS0063931, RS0058233, RS0057872, RS0057880, RS0105859). Zur Anlage selbst: keine Rechtsprechung gefunden; VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Vereinigtes Königreich (lit ab) und Mitgliedstaat (Z 2):** Z 1 lit ab führt „nach dem Recht des Vereinigten Königreichs gegründete Gesellschaften“ auf, Z 2 verlangt, dass die Gesellschaft nach dem Steuerrecht „eines Mitgliedstaates“ ansässig ist. Ob das
  Vereinigte Königreich seit seinem Austritt aus der Europäischen Union dafür ein Mitgliedstaat ist, sagt Anlage 2 nicht; das Modell liefert `staat .lit_ab = some .vereinigtesKoenigreich` und bewertet es nicht, die Eingabe `ansaessigInMitgliedstaat` steht dem Aufrufer zu.
* **Zwei Fassungen für spätere Ausschüttungen (Schlussteil Sätze 2 und 3):** Für Ausschüttungen nach dem 31. Dezember 2015 nennen beide Sätze eine Fassung (13/2014 und 77/2016). Das Modell nimmt für diese Ausschüttungen die jüngere (`anlage2Fassung`), weil sie
  die ältere ersetzt (Annahme); der Text sagt es nicht ausdrücklich.
* **Rechtsform und Steuer in verschiedenen Staaten:** Z 3 verlangt „einer der nachstehenden Steuern“; es bindet die Steuer nicht an den Staat, dessen Rechtsform nach Z 1 vorliegt. Das Modell bindet sie nicht (`unterliegtSteuerVon` ist ein beliebiger Staat der Z 3).
* **lit a (SE und SCE):** Der Schlussteil gibt der SE und der SCE verschiedene Stichtage; das Modell führt lit a deshalb als zwei Konstruktoren (`lit_a_SE`, `lit_a_SCE`).

## Befunde

* **Gesellschaft nach Anlage 2 (`istGesellschaft`):** Alle drei Voraussetzungen (Z 1, Z 2, Z 3) müssen vorliegen; fehlt eine, ist es keine Gesellschaft im Sinne der Anlage (`gesellschaft_alle_noetig`).
* **28 Staaten, 28 Steuern (`staaten_und_striche`):** Z 1 nennt von lit b bis lit ac genau 28 Staaten (lit a die Europäische Gesellschaft und Genossenschaft); Z 3 hat genau 28 Striche, je einen je Staat in einer anderen Reihenfolge; `steuerStrich` ist eine Umordnung von 1 bis 28.
* **Stichtage (`stichtage_grenzen`):** SE nach dem 7. Oktober 2004, SCE nach dem 17. August 2006, die Gruppe d, g, m, n, o, q, r, u, x, y nach dem 30. April 2004, c und w nach dem 31. Dezember 2006 (jeweils der Stichtag selbst noch nicht, der Folgetag schon); für die übrigen Buchstaben sagt Satz 1 nichts.
* **Gesellschaft zum Zeitpunkt der Ausschüttung (`istGesellschaftAm`, `gesellschaft_am_stichtag`):** Verbindet `istGesellschaft` mit den Stichtagen des Schlussteils Satz 1: Eine Gesellschaft mit Form lit c gilt für Ausschüttungen bis 31. Dezember 2006 nicht, danach ja. Für Buchstaben ohne Stichtag in Satz 1 gilt sie ohne Einschränkung (Annahme: Satz 1 ordnet nur die später hinzugekommenen Formen an).
* **Fassungen (`fassung_grenzen`):** Nach dem 30. Juni 2013 gilt die Fassung 13/2014, nach dem 31. Dezember 2015 die Fassung 77/2016; für frühere Ausschüttungen sagt der Schlussteil nichts.
* **Nicht-Leerheit:** `beispiel_gesellschaft` rechnet Fälle durch.

**Annahmen:** Die Fragen, ob eine Gesellschaft „eine der angeführten Formen aufweist“, nach dem Steuerrecht eines Mitgliedstaates ansässig ist, ohne Wahlmöglichkeit einer Steuer unterliegt und davon nicht befreit ist, sind Tatsachen (Pflichtfelder). Die Namen der Rechtsformen in den
Buchstaben stehen nur im Zitat, nicht als Daten (siehe „Nicht modelliert“).

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 231 Mutanten, 222 gültig, 222 getötet, 0 überlebt, 9 ungültig (Fehler in einer Definition).

* **Satz ohne brechenden Mutanten, `lit_a_ohne_staat`:** Er stellt fest, dass lit a keinem Staat zugeordnet ist; ein Mutant, der lit a einen Staat zuordnet, bricht ihn (von Hand geprüft: SE auf Belgien).
* **Definition ohne gültigen Mutanten, `steuerText`:** `tools/mutiere.py` verändert keine Zeichenketten. Der Satz `steuertexte_in_strichfolge` legt alle 28 Texte in der Reihenfolge der Striche fest; ein falscher Text (etwa der von Malta oder Irland) bricht ihn.

## Nicht modelliert

Die Namen der Rechtsformen in den Buchstaben von Z 1 (fremdsprachige Bezeichnungen wie „société anonyme“ oder „aktiebolag“) sind als Zitat geführt, nicht als Daten: Sie haben keine Rechenregel; das Modell führt je Buchstabe nur den Mitgliedstaat (`Z1Lit`, `staat`). Alle Stellen der Anlage sind einem Satz oder einer Definition zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anl. 2 zu § 94 Z 2 EStG 1988 (Mutter-Tochter-Richtlinie) | `staaten_und_striche`, `steuertexte_in_strichfolge`, `gesellschaft_am_stichtag`

namespace AustrianLawLean.EStG.Anlage2MutterTochter

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.UebergangEinkuenfte

/-- Die Mitgliedstaaten, die Z 1 aufzählt (lit b bis lit ac). -/
inductive Staat where
  | belgien
  | bulgarien
  | tschechien
  | daenemark
  | deutschland
  | estland
  | griechenland
  | spanien
  | frankreich
  | irland
  | italien
  | zypern
  | lettland
  | litauen
  | luxemburg
  | ungarn
  | malta
  | niederlande
  | oesterreich
  | polen
  | portugal
  | rumaenien
  | slowenien
  | slowakei
  | finnland
  | schweden
  | vereinigtesKoenigreich
  | kroatien
  deriving DecidableEq, Repr

/-- Alle Staaten in der Reihenfolge der Buchstaben lit b bis lit ac. -/
def alleStaaten : List Staat := [.belgien, .bulgarien, .tschechien, .daenemark, .deutschland, .estland, .griechenland, .spanien, .frankreich, .irland, .italien, .zypern, .lettland, .litauen, .luxemburg, .ungarn, .malta, .niederlande, .oesterreich, .polen, .portugal, .rumaenien, .slowenien, .slowakei, .finnland, .schweden, .vereinigtesKoenigreich, .kroatien]

/-- Die Buchstaben der Z 1: lit a (getrennt nach Europäischer Gesellschaft SE und Europäischer Genossenschaft SCE) und lit b bis lit ac.
    @key anl2/z1 -/
inductive Z1Lit where
  /-- lit a: die gemäß der Verordnung (EG) Nr. 2157/2001 gegründete Europäische Gesellschaft (SE). -/
  | lit_a_SE
  /-- lit a: die gemäß der Verordnung (EG) Nr. 1435/2003 gegründete Europäische Genossenschaft (SCE). -/
  | lit_a_SCE
  /-- lit b. -/
  | lit_b
  /-- lit c. -/
  | lit_c
  /-- lit d. -/
  | lit_d
  /-- lit e. -/
  | lit_e
  /-- lit f. -/
  | lit_f
  /-- lit g. -/
  | lit_g
  /-- lit h. -/
  | lit_h
  /-- lit i. -/
  | lit_i
  /-- lit j. -/
  | lit_j
  /-- lit k. -/
  | lit_k
  /-- lit l. -/
  | lit_l
  /-- lit m. -/
  | lit_m
  /-- lit n. -/
  | lit_n
  /-- lit o. -/
  | lit_o
  /-- lit p. -/
  | lit_p
  /-- lit q. -/
  | lit_q
  /-- lit r. -/
  | lit_r
  /-- lit s. -/
  | lit_s
  /-- lit t. -/
  | lit_t
  /-- lit u. -/
  | lit_u
  /-- lit v. -/
  | lit_v
  /-- lit w. -/
  | lit_w
  /-- lit x. -/
  | lit_x
  /-- lit y. -/
  | lit_y
  /-- lit z. -/
  | lit_z
  /-- lit aa. -/
  | lit_aa
  /-- lit ab. -/
  | lit_ab
  /-- lit ac. -/
  | lit_ac
  deriving DecidableEq, Repr

/-- Alle Buchstaben der Z 1. -/
def alleLits : List Z1Lit := [.lit_a_SE, .lit_a_SCE, .lit_b, .lit_c, .lit_d, .lit_e, .lit_f, .lit_g, .lit_h, .lit_i, .lit_j, .lit_k, .lit_l, .lit_m, .lit_n, .lit_o, .lit_p, .lit_q, .lit_r, .lit_s, .lit_t, .lit_u, .lit_v, .lit_w, .lit_x, .lit_y, .lit_z, .lit_aa, .lit_ab, .lit_ac]

/-- Der Mitgliedstaat, dessen Rechtsform der Buchstabe aufzählt (`none` bei lit a: Gesellschaften nach Unionsrecht). -/
def staat : Z1Lit → Option Staat
  | .lit_a_SE => none
  | .lit_a_SCE => none
  | .lit_b => some .belgien
  | .lit_c => some .bulgarien
  | .lit_d => some .tschechien
  | .lit_e => some .daenemark
  | .lit_f => some .deutschland
  | .lit_g => some .estland
  | .lit_h => some .griechenland
  | .lit_i => some .spanien
  | .lit_j => some .frankreich
  | .lit_k => some .irland
  | .lit_l => some .italien
  | .lit_m => some .zypern
  | .lit_n => some .lettland
  | .lit_o => some .litauen
  | .lit_p => some .luxemburg
  | .lit_q => some .ungarn
  | .lit_r => some .malta
  | .lit_s => some .niederlande
  | .lit_t => some .oesterreich
  | .lit_u => some .polen
  | .lit_v => some .portugal
  | .lit_w => some .rumaenien
  | .lit_x => some .slowenien
  | .lit_y => some .slowakei
  | .lit_z => some .finnland
  | .lit_aa => some .schweden
  | .lit_ab => some .vereinigtesKoenigreich
  | .lit_ac => some .kroatien

/-- Der Strich der Z 3, der die Steuer dieses Staates nennt (1 bis 28, in der Reihenfolge des Textes: Belgien, Dänemark, Deutschland, …, Kroatien).
    @key anl2/z3 -/
def steuerStrich : Staat → Nat
  | .belgien => 1
  | .bulgarien => 26
  | .tschechien => 16
  | .daenemark => 2
  | .deutschland => 3
  | .estland => 17
  | .griechenland => 4
  | .spanien => 5
  | .frankreich => 6
  | .irland => 7
  | .italien => 8
  | .zypern => 18
  | .lettland => 19
  | .litauen => 20
  | .luxemburg => 9
  | .ungarn => 21
  | .malta => 22
  | .niederlande => 10
  | .oesterreich => 13
  | .polen => 23
  | .portugal => 11
  | .rumaenien => 27
  | .slowenien => 24
  | .slowakei => 25
  | .finnland => 14
  | .schweden => 15
  | .vereinigtesKoenigreich => 12
  | .kroatien => 28

/-- Wortlaut des Striches der Z 3 zur Steuer dieses Staates.
    @key anl2/z3 -/
def steuerText : Staat → String
  | .belgien => "vennootschapsbelasting/impôt des sociétés in Belgien"
  | .bulgarien => "корлоративен данък in Bulgarien"
  | .tschechien => "Daň z příjmů právnických in der Tschechischen Republik"
  | .daenemark => "selskabsskat in Dänemark"
  | .deutschland => "Körperschaftsteuer in Deutschland"
  | .estland => "Tulumaks in Estland"
  | .griechenland => "φόρος εισοδήματος νομικών προσώπων κερδοσκοπικού χαρακτήρα in Griechenland"
  | .spanien => "impuesto sobre sociedades in Spanien"
  | .frankreich => "impôt sur les sociétés in Frankreich"
  | .irland => "corporation tax in Irland"
  | .italien => "imposta sul reddito delle società in Italien"
  | .zypern => "φόρος Εισοδήματος in Zypern"
  | .lettland => "uzņēmumu ienākuma nodoklis in Lettland"
  | .litauen => "Pelno mokestis in Litauen"
  | .luxemburg => "impôt sur le revenu des collectivités in Luxemburg"
  | .ungarn => "Társasági adó, osztalékadó in Ungarn"
  | .malta => "Taxxa fuq l-income in Malta"
  | .niederlande => "vennootschapsbelasting in den Niederlanden"
  | .oesterreich => "Körperschaftsteuer in Österreich"
  | .polen => "Podatek dochodowy od osób prawnych in Polen"
  | .portugal => "imposto sobre o rendimento das pessoas colectivas in Portugal"
  | .rumaenien => "impozit pe profit in Rumänien"
  | .slowenien => "Davek od dobička pravnih oseb in Slowenien"
  | .slowakei => "daň z príjmov právnických osôb in der Slowakei"
  | .finnland => "yhteisöjen tulovero/inkomstskatten för samfund in Finnland"
  | .schweden => "statlig inkomstskatt in Schweden"
  | .vereinigtesKoenigreich => "corporation tax im Vereinigten Königreich"
  | .kroatien => "porez na dobit in Kroatien"

/-- Befund: Z 1 nennt 28 Staaten (lit b bis lit ac), lit a gehört keinem; die Striche der Z 3 sind eine Umordnung von 1 bis 28 (jede Nummer genau einmal), und jeder Strich hat einen Text. -/
theorem staaten_und_striche :
    alleStaaten.length = 28 ∧ alleLits.length = 30 ∧ (List.range' 1 28).all (fun n => (alleStaaten.map steuerStrich).count n == 1) = true ∧
    (alleLits.filterMap staat) = alleStaaten ∧ alleStaaten.all (fun s => (steuerText s).length > 0) = true ∧
    (List.range 30).all (fun i => alleLits.count (alleLits.getD i .lit_b) == 1) = true := by decide +kernel

/-- Befund zu Z 3: Alle 28 Striche, in der Reihenfolge der Striche (1 bis 28), mit ihrem Text. Der Satz legt jeden Text des Codes fest (keine Länge, sondern der Wortlaut). -/
theorem steuertexte_in_strichfolge :
    (List.range' 1 28).map (fun n => (alleStaaten.find? (fun st => steuerStrich st == n)).map steuerText) =
    [some "vennootschapsbelasting/impôt des sociétés in Belgien",
      some "selskabsskat in Dänemark",
      some "Körperschaftsteuer in Deutschland",
      some "φόρος εισοδήματος νομικών προσώπων κερδοσκοπικού χαρακτήρα in Griechenland",
      some "impuesto sobre sociedades in Spanien",
      some "impôt sur les sociétés in Frankreich",
      some "corporation tax in Irland",
      some "imposta sul reddito delle società in Italien",
      some "impôt sur le revenu des collectivités in Luxemburg",
      some "vennootschapsbelasting in den Niederlanden",
      some "imposto sobre o rendimento das pessoas colectivas in Portugal",
      some "corporation tax im Vereinigten Königreich",
      some "Körperschaftsteuer in Österreich",
      some "yhteisöjen tulovero/inkomstskatten för samfund in Finnland",
      some "statlig inkomstskatt in Schweden",
      some "Daň z příjmů právnických in der Tschechischen Republik",
      some "Tulumaks in Estland",
      some "φόρος Εισοδήματος in Zypern",
      some "uzņēmumu ienākuma nodoklis in Lettland",
      some "Pelno mokestis in Litauen",
      some "Társasági adó, osztalékadó in Ungarn",
      some "Taxxa fuq l-income in Malta",
      some "Podatek dochodowy od osób prawnych in Polen",
      some "Davek od dobička pravnih oseb in Slowenien",
      some "daň z príjmov právnických osôb in der Slowakei",
      some "корлоративен данък in Bulgarien",
      some "impozit pe profit in Rumänien",
      some "porez na dobit in Kroatien"] := by decide +kernel

/-- Fortsetzung des Befundes: lit a (SE, SCE) hat keinen Staat. -/
theorem lit_a_ohne_staat : staat .lit_a_SE = none ∧ staat .lit_a_SCE = none := by decide

/-- Die Voraussetzungen einer Gesellschaft nach Anlage 2 (Tatsachen als Pflichtfelder). -/
structure Gesellschaft where
  /-- Z 1: die Gesellschaft weist die Form dieses Buchstabens auf (`none`: keine der angeführten Formen). -/
  form : Option Z1Lit
  /-- Z 2 erster Teil: nach dem Steuerrecht eines Mitgliedstaates in Bezug auf den steuerlichen Wohnsitz als in diesem Staat ansässig. -/
  ansaessigInMitgliedstaat : Bool
  /-- Z 2 zweiter Teil: auf Grund eines Doppelbesteuerungsabkommens mit einem dritten Staat als außerhalb der Gemeinschaft ansässig betrachtet. -/
  alsAusserhalbDerGemeinschaftBetrachtet : Bool
  /-- Z 3: Die Steuer dieses Staates (`none`: keine der aufgezählten Steuern und keine, die eine von ihnen ersetzt). -/
  unterliegtSteuerVon : Option Staat
  /-- Z 3: Es besteht eine Wahlmöglichkeit zwischen Steuern. -/
  wahlmoeglichkeit : Bool
  /-- Z 3: Die Gesellschaft ist von der Steuer befreit. -/
  befreit : Bool

/-- Anlage 2, Satz 2, Z 1 bis 3: Gesellschaft im Sinne des Artikels 2 der Richtlinie ist jede Gesellschaft, die eine der angeführten Formen aufweist (Z 1), nach dem Steuerrecht eines Mitgliedstaates dort
    ansässig und nicht als außerhalb der Gemeinschaft ansässig betrachtet wird (Z 2) und ohne Wahlmöglichkeit einer der aufgezählten Steuern ohne Befreiung unterliegt (Z 3).
    @key anl2/t1/satz1
    @key anl2/t1/satz2
    @key anl2/z1/satz1
    @key anl2/z2
    @key anl2/z3/satz1
    @key anl2/z3/s1 -/
def istGesellschaft (g : Gesellschaft) : Bool :=
  g.form.isSome && g.ansaessigInMitgliedstaat && !g.alsAusserhalbDerGemeinschaftBetrachtet &&
    g.unterliegtSteuerVon.isSome && !g.wahlmoeglichkeit && !g.befreit

/-- Befund: Jede der drei Voraussetzungen ist nötig; fehlt eine, ist es keine Gesellschaft nach Anlage 2. -/
theorem gesellschaft_alle_noetig :
    istGesellschaft ⟨some .lit_t, true, false, some .oesterreich, false, false⟩ = true ∧
    istGesellschaft ⟨none, true, false, some .oesterreich, false, false⟩ = false ∧
    istGesellschaft ⟨some .lit_t, false, false, some .oesterreich, false, false⟩ = false ∧
    istGesellschaft ⟨some .lit_t, true, true, some .oesterreich, false, false⟩ = false ∧
    istGesellschaft ⟨some .lit_t, true, false, none, false, false⟩ = false ∧
    istGesellschaft ⟨some .lit_t, true, false, some .oesterreich, true, false⟩ = false ∧
    istGesellschaft ⟨some .lit_t, true, false, some .oesterreich, false, true⟩ = false := by decide

/-- Nicht-Leerheit: Eine deutsche Gesellschaft (lit f) mit deutscher Körperschaftsteuer ist eine Gesellschaft nach Anlage 2; dieselbe mit der Steuer eines anderen aufgezählten Staates (ohne Bindung an Z 1) auch,
    das Modell bindet die beiden nicht (Spannung). -/
theorem beispiel_gesellschaft :
    istGesellschaft ⟨some .lit_f, true, false, some .deutschland, false, false⟩ = true ∧
    istGesellschaft ⟨some .lit_f, true, false, some .oesterreich, false, false⟩ = true ∧
    (steuerText .deutschland = "Körperschaftsteuer in Deutschland") ∧ steuerStrich .deutschland = 3 := by decide

/-- Der Stichtag aus Satz 1 des Schlussteils, nach dem Ausschüttungen unter dem Buchstaben anzuwenden sind (`none`: Satz 1 nennt den Buchstaben nicht). SE nach 7. Oktober 2004, SCE nach 17. August 2006; lit d, g, m, n, o, q, r, u, x, y
    nach 30. April 2004; lit c und w nach 31. Dezember 2006.
    @key anl2/s1/satz1 -/
def stichtagSatz1 : Z1Lit → Option Datum
  | .lit_a_SE => some ⟨2004, 10, 7⟩
  | .lit_a_SCE => some ⟨2006, 8, 17⟩
  | .lit_d | .lit_g | .lit_m | .lit_n | .lit_o | .lit_q | .lit_r | .lit_u | .lit_x | .lit_y => some ⟨2004, 4, 30⟩
  | .lit_c | .lit_w => some ⟨2006, 12, 31⟩
  | _ => none

/-- Ist der Buchstabe auf eine Ausschüttung am Tag nach Satz 1 anzuwenden? Ohne Stichtag in Satz 1 sagt Satz 1 nichts. -/
def anwendbarSatz1 (l : Z1Lit) (ausschuettung : Datum) : Anordnung :=
  match stichtagSatz1 l with
  | some s => if Datum.lt s ausschuettung then .angeordnet else .hierNichtGeregelt
  | none => .hierNichtGeregelt

/-- Grenzfälle der Stichtage: der Stichtag selbst nicht, der Folgetag ja; für lit b sagt Satz 1 nichts. -/
theorem stichtage_grenzen :
    anwendbarSatz1 .lit_a_SE ⟨2004, 10, 7⟩ = .hierNichtGeregelt ∧ anwendbarSatz1 .lit_a_SE ⟨2004, 10, 8⟩ = .angeordnet ∧
    anwendbarSatz1 .lit_a_SCE ⟨2006, 8, 17⟩ = .hierNichtGeregelt ∧ anwendbarSatz1 .lit_a_SCE ⟨2006, 8, 18⟩ = .angeordnet ∧
    anwendbarSatz1 .lit_d ⟨2004, 4, 30⟩ = .hierNichtGeregelt ∧ anwendbarSatz1 .lit_d ⟨2004, 5, 1⟩ = .angeordnet ∧
    anwendbarSatz1 .lit_y ⟨2004, 4, 30⟩ = .hierNichtGeregelt ∧ anwendbarSatz1 .lit_y ⟨2004, 5, 1⟩ = .angeordnet ∧
    anwendbarSatz1 .lit_c ⟨2006, 12, 31⟩ = .hierNichtGeregelt ∧ anwendbarSatz1 .lit_c ⟨2007, 1, 1⟩ = .angeordnet ∧
    anwendbarSatz1 .lit_w ⟨2006, 12, 31⟩ = .hierNichtGeregelt ∧ anwendbarSatz1 .lit_w ⟨2007, 1, 1⟩ = .angeordnet ∧
    anwendbarSatz1 .lit_b ⟨2020, 1, 1⟩ = .hierNichtGeregelt := by decide

/-- Befund zu Satz 1: Genau vierzehn Konstruktoren (SE, SCE und die Buchstaben c, d, g, m, n, o, q, r, u, w, x, y) haben einen Stichtag. -/
theorem stichtag_buchstaben : (alleLits.filter fun l => (stichtagSatz1 l).isSome).length = 14 := by decide

/-- Gilt der Buchstabe für eine Ausschüttung an diesem Tag? Hat Satz 1 des Schlussteils für den Buchstaben einen Stichtag, zählt er erst für Ausschüttungen nach dem Stichtag;
    für die anderen Buchstaben nennt Satz 1 keinen Stichtag, sie zählen ohne Einschränkung (Annahme: Satz 1 ist eine Anwendungsregel für die später hinzugekommenen Formen). -/
def formGiltAm (l : Z1Lit) (ausschuettung : Datum) : Bool :=
  match stichtagSatz1 l with
  | some s => Datum.lt s ausschuettung
  | none => true

/-- Gesellschaft nach Anlage 2 zum Zeitpunkt einer Ausschüttung: Alle Voraussetzungen (`istGesellschaft`) und zusätzlich gilt die Form der Z 1 für diese Ausschüttung (Schlussteil Satz 1).
    @key anl2/s1/satz1 -/
def istGesellschaftAm (g : Gesellschaft) (ausschuettung : Datum) : Bool :=
  match g.form with
  | some l => istGesellschaft g && formGiltAm l ausschuettung
  | none => false

/-- Befund zu Satz 1: Eine Gesellschaft nach lit c gilt für eine Ausschüttung am 31. 12. 2006 noch nicht, am 1. 1. 2007 schon; lit t (ohne Stichtag) immer; die übrigen Voraussetzungen bleiben nötig. -/
theorem gesellschaft_am_stichtag :
    istGesellschaftAm ⟨some .lit_c, true, false, some .oesterreich, false, false⟩ ⟨2005, 6, 1⟩ = false ∧
    istGesellschaftAm ⟨some .lit_c, true, false, some .oesterreich, false, false⟩ ⟨2006, 12, 31⟩ = false ∧
    istGesellschaftAm ⟨some .lit_c, true, false, some .oesterreich, false, false⟩ ⟨2007, 1, 1⟩ = true ∧
    istGesellschaftAm ⟨some .lit_t, true, false, some .oesterreich, false, false⟩ ⟨2005, 6, 1⟩ = true ∧
    istGesellschaftAm ⟨some .lit_t, false, false, some .oesterreich, false, false⟩ ⟨2007, 1, 1⟩ = false ∧
    istGesellschaftAm ⟨none, true, false, some .oesterreich, false, false⟩ ⟨2007, 1, 1⟩ = false ∧
    istGesellschaftAm ⟨some .lit_a_SE, true, false, some .oesterreich, false, false⟩ ⟨2004, 10, 7⟩ = false ∧
    istGesellschaftAm ⟨some .lit_a_SE, true, false, some .oesterreich, false, false⟩ ⟨2004, 10, 8⟩ = true := by decide

/-- Die Fassung der Anlage 2, die für eine Ausschüttung gilt. -/
inductive Fassung where
  /-- Fassung des Bundesgesetzes BGBl. I Nr. 13/2014 (für Ausschüttungen nach dem 30. Juni 2013). -/
  | bgblI13_2014
  /-- Fassung des Bundesgesetzes BGBl. I Nr. 77/2016 (für Ausschüttungen nach dem 31. Dezember 2015). -/
  | bgblI77_2016
  deriving DecidableEq, Repr

/-- Schlussteil Sätze 2 und 3: Die Anlage 2 in der Fassung BGBl. I Nr. 13/2014 ist auf Ausschüttungen nach dem 30. Juni 2013 anzuwenden, in der Fassung BGBl. I Nr. 77/2016 auf Ausschüttungen nach dem 31. Dezember 2015. Für
    Ausschüttungen nach dem 31. Dezember 2015 gilt die jüngere (Annahme); für frühere sagt der Schlussteil nichts (`none`).
    @key anl2/s1/satz2
    @key anl2/s1/satz3 -/
def anlage2Fassung (ausschuettung : Datum) : Option Fassung :=
  if Datum.lt ⟨2015, 12, 31⟩ ausschuettung then some .bgblI77_2016
  else if Datum.lt ⟨2013, 6, 30⟩ ausschuettung then some .bgblI13_2014
  else none

/-- Grenzfälle der Fassungen: 30. 6. 2013 nichts, 1. 7. 2013 die Fassung 13/2014; 31. 12. 2015 noch 13/2014, 1. 1. 2016 die Fassung 77/2016. -/
theorem fassung_grenzen :
    anlage2Fassung ⟨2013, 6, 30⟩ = none ∧ anlage2Fassung ⟨2013, 7, 1⟩ = some .bgblI13_2014 ∧
    anlage2Fassung ⟨2015, 12, 31⟩ = some .bgblI13_2014 ∧ anlage2Fassung ⟨2016, 1, 1⟩ = some .bgblI77_2016 := by decide

end AustrianLawLean.EStG.Anlage2MutterTochter
