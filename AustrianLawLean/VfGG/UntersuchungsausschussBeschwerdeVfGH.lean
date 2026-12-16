import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VfGG.GrundbausteineVfGH
import AustrianLawLean.VfGG.UntersuchungsausschussAnfechtungVfGH

/-!
# Verfahren vor dem Verfassungsgerichtshof zu Untersuchungsausschüssen des Nationalrates II: Beschwerde wegen Persönlichkeitsrechten, Klassifizierung, Zustellung (§§ 56i bis 56k VfGG, Art 138b Abs 1 Z 7 und Z 8 B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 56i (`NOR40166696`), § 56j (`NOR40166697`), § 56k (`NOR40166698`).

Das Modul erfasst die beiden Verfahren des Abschnitts E des VfGG, die nicht Anträge zum Untersuchungsausschuss selbst sind: die Beschwerde wegen Verletzung in
Persönlichkeitsrechten durch das Verhalten eines Untersuchungsausschusses, seiner Mitglieder oder seiner Funktionäre (§ 56i: Funktionäre, Frist von sechs Wochen mit
zwei möglichen Beginnen, Pflichtinhalt, Parteien, Mindestfrist für die Äußerung von vier oder sechs Wochen, Entscheidung) und die Anfechtung von Entscheidungen über die
Klassifizierung von Informationen (§ 56j: Frist von zwei Wochen ab Kenntnis, Pflichtinhalt, Parteien, aufschiebende Wirkung, Entscheidung). Dazu die Zustellung aller
Schriftsätze und Entscheidungen auch an den Präsidenten des Nationalrates (§ 56k). Die Anträge nach §§ 56c bis 56h stehen in `VfGG.UntersuchungsausschussAnfechtungVfGH`;
die Zuständigkeit selbst in `BVG.VfGHZustaendigkeit` (`beschwerdeZ7`, `anfechtungKlassifizierung`).

Zitate:
* **§ 56i VfGG:**
  * § 56i Abs 1 Satz 1: „Personen, wegen deren Verhaltens in Ausübung ihrer Funktionen im Verfahren vor dem Untersuchungsausschuss Beschwerde erhoben werden kann (im Folgenden Funktionäre genannt), sind:“
  * § 56i Abs 1 Z 1: „der Verfahrensrichter und sein Stellvertreter;“
  * § 56i Abs 1 Z 2: „der Verfahrensanwalt und sein Stellvertreter;“
  * § 56i Abs 1 Z 3: „der Ermittlungsbeauftragte;“
  * § 56i Abs 1 Z 4: „der Vorsitzende und seine Stellvertreter.“
  * § 56i Abs 2 Satz 1: „Die Frist zur Erhebung der Beschwerde wegen eines Verhaltens“
  * § 56i Abs 2 Z 1: „eines Untersuchungsausschusses des Nationalrates,“
  * § 56i Abs 2 Z 2: „eines Mitgliedes eines solchen Ausschusses in Ausübung seines Berufes als Mitglied des Nationalrates oder“
  * § 56i Abs 2 Z 3: „eines Funktionärs eines Untersuchungsausschusses“
  * § 56i Abs 2 Schlussteil Satz 1: „beträgt sechs Wochen.“
  * § 56i Abs 2 Schlussteil Satz 2: „Sie beginnt mit dem Zeitpunkt, in dem der Betroffene Kenntnis von dem Verhalten erlangt hat, wenn er aber durch dieses Verhalten behindert war, von seinem Beschwerderecht Gebrauch zu machen, mit dem Wegfall dieser Behinderung.“
  * § 56i Abs 3 Satz 1: „Die Beschwerde hat zu enthalten:“
  * § 56i Abs 3 Z 1: „die Bezeichnung des angefochtenen Verhaltens und, soweit dies zumutbar ist, die Angabe, wer es gesetzt hat;“
  * § 56i Abs 3 Z 2: „den Sachverhalt;“
  * § 56i Abs 3 Z 3: „die Bezeichnung der Persönlichkeitsrechte, in denen der Beschwerdeführer verletzt zu sein behauptet;“
  * § 56i Abs 3 Z 4: „die erforderlichen Beweise;“
  * § 56i Abs 3 Z 5: „die Angaben, die erforderlich sind, um zu beurteilen, ob das Verhalten rechtzeitig angefochten wurde.“
  * § 56i Abs 4: „Parteien des Verfahrens sind der Beschwerdeführer und der Präsident des Nationalrates.“
  * § 56i Abs 5 Satz 1: „Eine Ausfertigung der Beschwerde ist dem Präsidenten des Nationalrates mit der Aufforderung zuzustellen, dass es ihm freisteht, eine Äußerung zu erstatten.“
  * § 56i Abs 5 Satz 2: „Er hat gegebenenfalls jene Mitglieder oder Funktionäre, wegen deren Verhaltens Beschwerde erhoben worden ist, unter Setzung einer angemessenen Frist aufzufordern, ihm gegenüber zu dieser schriftlich Stellung zu nehmen.“
  * § 56i Abs 5 Satz 3: „Die zur Erstattung der Äußerung gesetzte Frist hat mindestens vier Wochen, wenn sich die Beschwerde jedoch auch gegen ein Verhalten von Mitgliedern des Untersuchungsausschusses oder Funktionären richtet, mindestens sechs Wochen zu betragen.“
  * § 56i Abs 6 Satz 1: „Die Äußerung hat zu enthalten:“
  * § 56i Abs 6 Z 1: „den Sachverhalt;“
  * § 56i Abs 6 Z 2: „die erforderlichen Beweise;“
  * § 56i Abs 6 Z 3: „die Stellungnahmen gemäß Abs. 5.“
  * § 56i Abs 7: „Der Verfassungsgerichtshof entscheidet ohne unnötigen Aufschub.“
  * § 56i Abs 8: „Das angefochtene Verhalten ist für rechtswidrig zu erklären, wenn die Beschwerde nicht zurückzuweisen oder als unbegründet abzuweisen ist.“
* **§ 56j VfGG:**
  * § 56j Abs 1 Satz 1: „Die Frist zur Anfechtung einer Entscheidung des Präsidenten des Nationalrates oder des Vorsitzenden des Bundesrates betreffend die Klassifizierung von Informationen, die dem Nationalrat bzw. dem Bundesrat zur Verfügung stehen, beträgt zwei Wochen.“
  * § 56j Abs 1 Satz 2: „Sie beginnt mit dem Zeitpunkt, in dem das informationspflichtige Organ von der Entscheidung Kenntnis erlangt hat.“
  * § 56j Abs 2 Satz 1: „Die Anfechtung hat zu enthalten:“
  * § 56j Abs 2 Z 1: „die Bezeichnung der Entscheidung;“
  * § 56j Abs 2 Z 2: „den Sachverhalt;“
  * § 56j Abs 2 Z 3: „die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt;“
  * § 56j Abs 2 Z 4: „die erforderlichen Beweise;“
  * § 56j Abs 2 Z 5: „die Angaben, die erforderlich sind, um zu beurteilen, ob die Entscheidung rechtzeitig angefochten wurde.“
  * § 56j Abs 3: „Der Anfechtung ist eine Ausfertigung, Abschrift oder Kopie der Entscheidung des Präsidenten des Nationalrates oder Vorsitzenden des Bundesrates anzuschließen.“
  * § 56j Abs 4: „Parteien des Verfahrens sind der Präsident des Nationalrates bzw. der Vorsitzende des Bundesrates und das informationspflichtige Organ.“
  * § 56j Abs 5: „Der Verfassungsgerichtshof entscheidet auf Grund der Aktenlage ohne unnötigen Aufschub, tunlichst aber binnen vier Wochen, nachdem die Anfechtung vollständig eingebracht wurde.“
  * § 56j Abs 6: „Die Anfechtung hat aufschiebende Wirkung.“
  * § 56j Abs 7: „Die Entscheidung des Präsidenten des Nationalrates bzw. des Vorsitzenden des Bundesrates ist für rechtswidrig zu erklären, wenn die Anfechtung nicht zurückzuweisen oder als unbegründet abzuweisen ist.“
* **§ 56k VfGG:**
  * § 56k: „In den Verfahren gemäß den §§ 56c bis 56j sind alle Schriftsätze der Parteien des Verfahrens und Entscheidungen des Verfassungsgerichtshofes auch dem Präsidenten des Nationalrates zuzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 56i, § 56j und § 56k je 0 Treffer. „0 Treffer“ heißt nur, dass unter
„VfGG §56i“ bis „VfGG §56k“ im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft. Nicht abgefragt: VwGH
und VfGH.

## Spannungen

**Wortlautfragen:**
* **§ 56i Abs 2 Schlussteil Satz 2, „wenn er aber durch dieses Verhalten behindert war“:** Wann ein Betroffener durch das Verhalten behindert war, von seinem Beschwerderecht Gebrauch zu
  machen, ist eine Wertung; das Modell nimmt sie als Eingabe. Ist sie offen, rechnet es beide Beginne (Kenntnis; Wegfall der Behinderung) und führt sie mit `lesartenVereint` zusammen
  (`beschwerdeRechtzeitig`).
* **§ 56i Abs 5 Satz 3, „die zur Erstattung der Äußerung gesetzte Frist“:** Gemeint kann die Frist des Präsidenten des Nationalrates (Satz 1) sein oder die „angemessene Frist“, die er den
  Mitgliedern oder Funktionären setzt (Satz 2). Das Modell wendet die Mindestfristen (vier und sechs Wochen) auf die Frist des Präsidenten für seine Äußerung an (`mindestfristTage`); die
  andere Lesart ist nicht modelliert (Nicht modelliert).
* **§ 56i Abs 2 Z 2, „in Ausübung seines Berufes als Mitglied des Nationalrates“:** Verhalten eines Mitglieds außerhalb dieser Ausübung ist von der Frist des Abs 2 nicht erfasst; was das
  für die Beschwerde bedeutet, sagt § 56i nicht (`offen`, nicht `nein`; `sechsWochenfrist`).
* **§ 56j Abs 1 Satz 2, „Kenntnis“:** Der Text knüpft an die Kenntnis des informationspflichtigen Organs von der Entscheidung an, nicht an die Zustellung; das Modell nimmt den Tag der
  Kenntnis als Eingabe.

## Befunde

* **Sechs Wochen, wo der Beginn offen ist** (`beschwerde_lesarten`): Hängt der Beginn von einer offenen Wertung zur Behinderung ab, ist die Rechtzeitigkeit zwischen den beiden möglichen
  Enden offen, davor `ja`, danach `nein`.
* **Die Mindestfrist hängt vom Adressatenkreis ab** (`mindestfristTage`): vier Wochen (28 Tage), wenn sich die Beschwerde nur gegen den Ausschuss richtet, sechs Wochen (42 Tage), wenn auch
  gegen Mitglieder oder Funktionäre.
* **Aufschiebende Wirkung** (`entscheidungWirkt`): Eine anhängige Anfechtung der Klassifizierungsentscheidung schiebt deren Wirkung auf; ohne Anfechtung sagt § 56j nichts.

**Annahmen:**
* Kenntnis und Wegfall der Behinderung liegen als Tage vor; als Tag der Beschwerde gilt der Tag der Postaufgabe oder Überreichung (§ 35 Abs 2 VfGG).
* Die Sollfrist von vier Wochen aus § 56j Abs 5 wird mit `UntersuchungsausschussAnfechtungVfGH.vierWochenZiel` gerechnet (ohne Rechtsfolge).

## Mutationstest

`tools/mutiere.py`: 58 Mutanten, 56 gültig, 54 getötet, 2 überlebt, 2 ungültig. Die beiden Überlebenden vertauschen die Argumente von `fuerRechtswidrigZuErklaeren` in `verhaltenRechtswidrig` und `entscheidungRechtswidrig`; die Verknüpfung ist kommutativ, die Mutanten sind gleichwertig (daher „ohne Killer“ und „ohne brechenden Mutanten“ bei diesen beiden Definitionen und Sätzen). Ohne gültigen Mutanten ist `beginn56i` (Tupel); Handmutanten (`.ja` mit Kenntnis statt Wegfall; `.offen` ohne Wegfall) brechen `beschwerde_lesarten`.

## Nicht modelliert

* @nicht-modelliert p56i/abs7: „ohne unnötigen Aufschub“ nennt kein Maß; ohne Zahl und ohne Frist gibt es nichts zu rechnen (anders als die Sollfrist von vier Wochen in § 56j Abs 5).
* Das Setzen einer „angemessenen Frist“ für Mitglieder und Funktionäre (§ 56i Abs 5 Satz 2) ist Ermessen ohne Zahl; modelliert ist nur, wann die Aufforderung zu erfolgen hat (`stellungnahmeAufzufordern`).
* Die Frage, welche Verhaltensweisen Persönlichkeitsrechte verletzen, und die Entscheidung in der Sache.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56i bis 56k VfGG (Beschwerde wegen Persönlichkeitsrechten: Sechswochenfrist mit Behinderung, Mindestfrist der Äußerung, Anfechtung der Klassifizierung mit aufschiebender Wirkung, Zustellung an den Präsidenten des Nationalrates) | `beschwerde_lesarten`, `mindestfrist_grenzen`, `anfechtung56j_grenzen`, `entscheidungWirkt_beispiele`, `zustellung_beispiele`, `sechsWochenfrist_beispiele`

namespace AustrianLawLean.VfGG.UntersuchungsausschussBeschwerdeVfGH

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.VfGG.GrundbausteineVfGH
open AustrianLawLean.VfGG.UntersuchungsausschussAnfechtungVfGH (vierWochenZiel)

/-! ## § 56i: Beschwerde wegen Persönlichkeitsrechten -/

/-- Die Funktionäre, wegen deren Verhaltens in Ausübung ihrer Funktionen im Verfahren vor dem Untersuchungsausschuss Beschwerde erhoben werden kann (Abs 1):
    Verfahrensrichter und Stellvertreter (Z 1), Verfahrensanwalt und Stellvertreter (Z 2), Ermittlungsbeauftragter (Z 3), Vorsitzender und Stellvertreter (Z 4).
    @key p56i/abs1/satz1, p56i/abs1/z1, p56i/abs1/z2, p56i/abs1/z3, p56i/abs1/z4 -/
inductive Funktionaer where
  /-- Der Verfahrensrichter. -/
  | verfahrensrichter
  /-- Der Stellvertreter des Verfahrensrichters. -/
  | verfahrensrichterStellvertreter
  /-- Der Verfahrensanwalt. -/
  | verfahrensanwalt
  /-- Der Stellvertreter des Verfahrensanwalts. -/
  | verfahrensanwaltStellvertreter
  /-- Der Ermittlungsbeauftragte. -/
  | ermittlungsbeauftragter
  /-- Der Vorsitzende. -/
  | vorsitzender
  /-- Ein Stellvertreter des Vorsitzenden. -/
  | vorsitzenderStellvertreter
  deriving DecidableEq, Repr

/-- Wessen Verhalten angefochten wird. -/
inductive Urheber where
  /-- Ein Untersuchungsausschuss des Nationalrates (Abs 2 Z 1). -/
  | untersuchungsausschuss
  /-- Ein Mitglied eines solchen Ausschusses; `inAusuebungBerufNationalrat`: in Ausübung seines Berufes als Mitglied des Nationalrates (Abs 2 Z 2). -/
  | mitglied (inAusuebungBerufNationalrat : Bool)
  /-- Ein Funktionär eines Untersuchungsausschusses (Abs 2 Z 3). -/
  | funktionaer (f : Funktionaer)
  /-- Eine andere Person oder Stelle. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Gilt für das Verhalten die Frist von sechs Wochen nach Abs 2? Ja bei einem Untersuchungsausschuss, bei einem Mitglied in Ausübung seines Berufes als Mitglied des
    Nationalrates und bei einem Funktionär; sonst regelt der Absatz es nicht (`offen`, nicht `nein`).
    @key p56i/abs2/satz1, p56i/abs2/z1, p56i/abs2/z2, p56i/abs2/z3 -/
def sechsWochenfrist : Urheber → Wertung
  | .untersuchungsausschuss => .ja
  | .mitglied true => .ja
  | .mitglied false => .offen
  | .funktionaer _ => .ja
  | .sonstiger => .offen

/-- Alle Zweige. -/
theorem sechsWochenfrist_beispiele :
    sechsWochenfrist .untersuchungsausschuss = .ja ∧ sechsWochenfrist (.mitglied true) = .ja ∧
    sechsWochenfrist (.mitglied false) = .offen ∧ sechsWochenfrist (.funktionaer .vorsitzender) = .ja ∧
    sechsWochenfrist (.funktionaer .ermittlungsbeauftragter) = .ja ∧ sechsWochenfrist .sonstiger = .offen := by
  decide

/-- Die Frist zur Erhebung der Beschwerde beträgt sechs Wochen.
    @key p56i/abs2/s1/satz1 -/
def beschwerdeWochen : Nat := 6

/-- Sechs Wochen sind zweiundvierzig Tage. -/
theorem beschwerdeWochen_wert : beschwerdeWochen = 6 ∧ 7 * beschwerdeWochen = 42 := by decide

/-- Die möglichen Beginne der Beschwerdefrist: mit der Kenntnis vom Verhalten, wenn der Betroffene aber durch das Verhalten behindert war, mit dem Wegfall der Behinderung.
    Ob er behindert war, ist eine Wertung: `ja` gibt den Wegfall, `nein` die Kenntnis, bei `offen` sind beide Lesarten möglich.
    @key p56i/abs2/s1/satz2 -/
def beginn56i (kenntnis wegfall : Tag) (behindert : Wertung) : Tag × Tag :=
  match behindert with
  | .ja => (wegfall, wegfall)
  | .nein => (kenntnis, kenntnis)
  | .offen => (kenntnis, wegfall)

/-- Ist die Beschwerde am Tag `eingebracht` rechtzeitig? Nach beiden Lesarten des Beginns zusammen. -/
def beschwerdeRechtzeitig (k : Fristkalender) (kenntnis wegfall : Tag) (behindert : Wertung) (eingebracht : Tag) : Wertung :=
  let b := beginn56i kenntnis wegfall behindert
  wochenfristGewahrtLesarten k b.1 b.2 eingebracht beschwerdeWochen

/-- Kenntnis am Montag, 5. Oktober 2026, Wegfall der Behinderung am Montag, 19. Oktober: Ohne Behinderung endet die Frist am Montag, 16. November, mit Behinderung am 30. November; ist die Behinderung
    offen, ist es bis 16. November `ja`, danach bis 30. November `offen`, am 1. Dezember `nein`. -/
theorem beschwerde_lesarten :
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .nein (tagNr 2026 11 16) = .ja ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .nein (tagNr 2026 11 17) = .nein ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .ja (tagNr 2026 11 17) = .ja ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .ja (tagNr 2026 11 30) = .ja ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .ja (tagNr 2026 12 1) = .nein ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .offen (tagNr 2026 11 16) = .ja ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .offen (tagNr 2026 11 17) = .offen ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .offen (tagNr 2026 11 30) = .offen ∧
    beschwerdeRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 10 19) .offen (tagNr 2026 12 1) = .nein := by
  decide +kernel

/-- Was die Beschwerde enthalten muss (Abs 3).
    @key p56i/abs3/satz1, p56i/abs3/z1, p56i/abs3/z2, p56i/abs3/z3, p56i/abs3/z4, p56i/abs3/z5 -/
def beschwerdeVerlangt : List Bestandteil :=
  [.bezeichnungVerhalten, .sachverhalt, .persoenlichkeitsrechte, .beweise, .rechtzeitigkeit]

/-- Fehlt nur die Bezeichnung der Persönlichkeitsrechte, fehlt genau sie; eine vollständige Beschwerde hat keinen Mangel. -/
theorem beschwerde_maengel :
    fehlend beschwerdeVerlangt [.bezeichnungVerhalten, .sachverhalt, .beweise, .rechtzeitigkeit] = [Bestandteil.persoenlichkeitsrechte] ∧
    fehlend beschwerdeVerlangt beschwerdeVerlangt = [] ∧ beschwerdeVerlangt.length = 5 := by
  decide

/-- Parteien des Verfahrens (Abs 4): der Beschwerdeführer und der Präsident des Nationalrates. -/
inductive Partei where
  /-- Der Beschwerdeführer. -/
  | beschwerdefuehrer
  /-- Der Präsident des Nationalrates. -/
  | praesidentNationalrat
  deriving DecidableEq, Repr

/-- Die Parteien nach § 56i Abs 4.
    @key p56i/abs4 -/
def parteien56i : List Partei := [.beschwerdefuehrer, .praesidentNationalrat]

/-- Genau zwei Parteien. -/
theorem parteien56i_beispiele :
    parteien56i.length = 2 ∧ Partei.beschwerdefuehrer ∈ parteien56i ∧ Partei.praesidentNationalrat ∈ parteien56i := by
  decide

/-- Steht es dem Beteiligten frei, eine Äußerung zu erstatten? Eine Ausfertigung der Beschwerde ist dem Präsidenten des Nationalrates mit der Aufforderung zuzustellen,
    dass es ihm freisteht, eine Äußerung zu erstatten (Abs 5 Satz 1): `ja` für ihn; für den Beschwerdeführer regelt der Satz nichts (`offen`).
    @key p56i/abs5/satz1 -/
def aeusserungFreigestellt (p : Partei) : Wertung :=
  match p with
  | .praesidentNationalrat => .ja
  | .beschwerdefuehrer => .offen

/-- Beide Parteien. -/
theorem aeusserungFreigestellt_beispiele :
    aeusserungFreigestellt .praesidentNationalrat = .ja ∧ aeusserungFreigestellt .beschwerdefuehrer = .offen := by
  decide

/-- Muss der Präsident des Nationalrates „gegebenenfalls“ jene Mitglieder oder Funktionäre zur Stellungnahme auffordern, wegen deren Verhalten Beschwerde erhoben worden ist
    (Abs 5 Satz 2)? `ja`, wenn die Beschwerde sich gegen das Verhalten von Mitgliedern oder Funktionären richtet; sonst regelt der Satz nichts (`offen`).
    @key p56i/abs5/satz2 -/
def stellungnahmeAufzufordern (richtetSichGegenMitgliederOderFunktionaere : Bool) : Wertung :=
  if richtetSichGegenMitgliederOderFunktionaere then .ja else .offen

/-- Beide Seiten. -/
theorem stellungnahme_beispiele :
    stellungnahmeAufzufordern true = .ja ∧ stellungnahmeAufzufordern false = .offen := by
  decide

/-- Die Mindestfrist für die Äußerung in Tagen (Abs 5 Satz 3): vier Wochen (28 Tage), wenn sich die Beschwerde auch gegen ein Verhalten von Mitgliedern des Untersuchungsausschusses oder
    Funktionären richtet, sechs Wochen (42 Tage).
    @key p56i/abs5/satz3 -/
def mindestfristTage (auchGegenMitgliederOderFunktionaere : Bool) : Nat :=
  if auchGegenMitgliederOderFunktionaere then 42 else 28

/-- Reicht die gesetzte Frist von `gesetzteTage` Tagen? Genau die Mindestfrist ja, einen Tag weniger nein. -/
def fristAusreichend (auchGegenMitgliederOderFunktionaere : Bool) (gesetzteTage : Nat) : Bool :=
  decide (mindestfristTage auchGegenMitgliederOderFunktionaere ≤ gesetzteTage)

/-- Grenzfälle beidseitig: 28 und 27 Tage bei vier Wochen, 42 und 41 bei sechs. -/
theorem mindestfrist_grenzen :
    fristAusreichend false 28 = true ∧ fristAusreichend false 27 = false ∧
    fristAusreichend true 42 = true ∧ fristAusreichend true 41 = false ∧
    fristAusreichend true 28 = false ∧ fristAusreichend false 42 = true := by
  decide

/-- Was die Äußerung enthalten muss (Abs 6): Sachverhalt, Beweise, die Stellungnahmen nach Abs 5.
    @key p56i/abs6/satz1, p56i/abs6/z1, p56i/abs6/z2, p56i/abs6/z3 -/
def aeusserungVerlangt : List Bestandteil := [.sachverhalt, .beweise, .stellungnahmen]

/-- Fehlen die Stellungnahmen, fehlen genau sie. -/
theorem aeusserung_maengel :
    fehlend aeusserungVerlangt [.sachverhalt, .beweise] = [Bestandteil.stellungnahmen] ∧
    fehlend aeusserungVerlangt aeusserungVerlangt = [] ∧ aeusserungVerlangt = [.sachverhalt, .beweise, .stellungnahmen] ∧
    fehlend aeusserungVerlangt [.beweise, .stellungnahmen] = [Bestandteil.sachverhalt] := by
  decide

/-- Ist das angefochtene Verhalten für rechtswidrig zu erklären (Abs 8)? Wenn die Beschwerde weder zurückzuweisen noch als unbegründet abzuweisen ist.
    @key p56i/abs8 -/
def verhaltenRechtswidrig (zurueckzuweisen abzuweisen : Wertung) : Wertung :=
  fuerRechtswidrigZuErklaeren zurueckzuweisen abzuweisen

/-- Alle Zweige der Verknüpfung am Beispiel dieser Beschwerde. -/
theorem verhaltenRechtswidrig_beispiele :
    verhaltenRechtswidrig .nein .nein = .ja ∧ verhaltenRechtswidrig .ja .nein = .nein ∧
    verhaltenRechtswidrig .nein .ja = .nein ∧ verhaltenRechtswidrig .nein .offen = .offen := by
  decide

/-! ## § 56j: Anfechtung von Klassifizierungsentscheidungen -/

/-- Wer hat die Klassifizierungsentscheidung getroffen? -/
inductive Entscheider where
  /-- Der Präsident des Nationalrates. -/
  | praesidentNationalrat
  /-- Der Vorsitzende des Bundesrates. -/
  | vorsitzenderBundesrat
  deriving DecidableEq, Repr

/-- Die Frist zur Anfechtung beträgt zwei Wochen und beginnt mit der Kenntnis des informationspflichtigen Organs von der Entscheidung.
    @key p56j/abs1/satz1, p56j/abs1/satz2 -/
def anfechtungRechtzeitig56j (k : Fristkalender) (kenntnis eingebracht : Tag) : Bool :=
  wochenfristGewahrt k kenntnis eingebracht 2

/-- Kenntnis am Montag, 2. November 2026: Ende am Montag, 16. November; am Tag davor und am Ende ja, am Tag danach nein. Kenntnis am Samstag, 7. November: Ende am Montag, 23. November. -/
theorem anfechtung56j_grenzen :
    anfechtungRechtzeitig56j kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 15) = true ∧
    anfechtungRechtzeitig56j kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 16) = true ∧
    anfechtungRechtzeitig56j kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 17) = false ∧
    anfechtungRechtzeitig56j kalender2026 (tagNr 2026 11 7) (tagNr 2026 11 23) = true ∧
    anfechtungRechtzeitig56j kalender2026 (tagNr 2026 11 7) (tagNr 2026 11 24) = false := by
  decide +kernel

/-- Was die Anfechtung enthalten muss (Abs 2).
    @key p56j/abs2/satz1, p56j/abs2/z1, p56j/abs2/z2, p56j/abs2/z3, p56j/abs2/z4, p56j/abs2/z5 -/
def anfechtungVerlangt : List Bestandteil :=
  [.bezeichnungEntscheidung, .sachverhalt, .gruende, .beweise, .rechtzeitigkeit]

/-- Fehlen die Gründe, fehlen genau sie. -/
theorem anfechtung_maengel :
    fehlend anfechtungVerlangt [.bezeichnungEntscheidung, .sachverhalt, .beweise, .rechtzeitigkeit] = [Bestandteil.gruende] ∧
    fehlend anfechtungVerlangt anfechtungVerlangt = [] ∧ anfechtungVerlangt.length = 5 := by
  decide

/-- Der Anfechtung ist eine Ausfertigung, Abschrift oder Kopie der Entscheidung des Präsidenten bzw. Vorsitzenden anzuschließen (Abs 3). Die Anfechtung ist
    vollständig, wenn kein Bestandteil des Abs 2 fehlt und die Anlage beigefügt ist.
    @key p56j/abs3 -/
def anfechtungVollstaendig (vorhanden : List Bestandteil) (anlageBeigefuegt : Bool) : Bool :=
  (fehlend anfechtungVerlangt vorhanden).isEmpty && anlageBeigefuegt

/-- Ohne Anlage oder mit einem fehlenden Bestandteil ist die Anfechtung unvollständig. -/
theorem anfechtungVollstaendig_beispiele :
    anfechtungVollstaendig anfechtungVerlangt true = true ∧ anfechtungVollstaendig anfechtungVerlangt false = false ∧
    anfechtungVollstaendig [.bezeichnungEntscheidung, .sachverhalt, .beweise, .rechtzeitigkeit] true = false := by
  decide

/-- Die Parteien des Verfahrens nach § 56j. -/
inductive Verfahrenspartei where
  /-- Der Präsident des Nationalrates. -/
  | praesidentNationalrat
  /-- Der Vorsitzende des Bundesrates. -/
  | vorsitzenderBundesrat
  /-- Das informationspflichtige Organ. -/
  | informationspflichtigesOrgan
  deriving DecidableEq, Repr

/-- Parteien des Verfahrens sind der Präsident des Nationalrates bzw. der Vorsitzende des Bundesrates und das informationspflichtige Organ (Abs 4).
    @key p56j/abs4 -/
def partei56j (e : Entscheider) : List Verfahrenspartei :=
  match e with
  | .praesidentNationalrat => [.praesidentNationalrat, .informationspflichtigesOrgan]
  | .vorsitzenderBundesrat => [.vorsitzenderBundesrat, .informationspflichtigesOrgan]

/-- Je zwei Parteien, beide Entscheider verschieden, das informationspflichtige Organ gemeinsam. -/
theorem partei56j_beispiele :
    partei56j .praesidentNationalrat = [.praesidentNationalrat, .informationspflichtigesOrgan] ∧
    partei56j .vorsitzenderBundesrat = [.vorsitzenderBundesrat, .informationspflichtigesOrgan] := by
  decide

/-- Die Sollfrist von vier Wochen („tunlichst“) für die Entscheidung, gerechnet ab dem Tag, an dem die Anfechtung vollständig eingebracht wurde (Abs 5).
    @key p56j/abs5 -/
def entscheidungImZiel56j (vollstaendigEingebracht entscheidung : Tag) : Bool := vierWochenZiel vollstaendigEingebracht entscheidung

/-- Am 28. Tag im Ziel, am 29. nicht mehr. -/
theorem entscheidungImZiel56j_grenzen :
    entscheidungImZiel56j 100 128 = true ∧ entscheidungImZiel56j 100 129 = false := by
  decide

/-- Wirkt die Entscheidung des Präsidenten bzw. Vorsitzenden? Solange die Anfechtung anhängig ist, hat sie aufschiebende Wirkung: die Entscheidung entfaltet ihre Wirkung nicht (`nein`). Ohne Anfechtung
    sagt § 56j Abs 6 nichts (`offen`).
    @key p56j/abs6 -/
def entscheidungWirkt (anfechtungAnhaengig : Bool) : Wertung :=
  if anfechtungAnhaengig then .nein else .offen

/-- Beide Seiten. -/
theorem entscheidungWirkt_beispiele : entscheidungWirkt true = .nein ∧ entscheidungWirkt false = .offen := by decide

/-- Ist die Entscheidung des Präsidenten des Nationalrates bzw. des Vorsitzenden des Bundesrates für rechtswidrig zu erklären (Abs 7)?
    @key p56j/abs7 -/
def entscheidungRechtswidrig (zurueckzuweisen abzuweisen : Wertung) : Wertung :=
  fuerRechtswidrigZuErklaeren zurueckzuweisen abzuweisen

/-- Die Verknüpfung am Beispiel: nur wenn beides ausscheidet `ja`; eine feststehende Abweisung schlägt eine offene Zurückweisung. -/
theorem entscheidungRechtswidrig_beispiele :
    entscheidungRechtswidrig .nein .nein = .ja ∧ entscheidungRechtswidrig .offen .ja = .nein ∧
    entscheidungRechtswidrig .offen .nein = .offen := by
  decide

/-! ## § 56k: Zustellung -/

/-- In welchem Verfahren? Die Verfahren nach den §§ 56c bis 56j, oder ein anderes. -/
inductive Verfahrensart where
  /-- Ein Verfahren nach den §§ 56c bis 56j VfGG. -/
  | nach56cBis56j
  /-- Ein anderes Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- Was zuzustellen ist. -/
inductive Schriftstueck where
  /-- Ein Schriftsatz einer Partei des Verfahrens. -/
  | schriftsatzPartei
  /-- Eine Entscheidung des Verfassungsgerichtshofes. -/
  | entscheidung
  /-- Ein anderes Schriftstück. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 56k: In den Verfahren nach §§ 56c bis 56j sind alle Schriftsätze der Parteien und Entscheidungen des Verfassungsgerichtshofes auch dem Präsidenten des Nationalrates zuzustellen. `ja` in diesem
    Fall; für andere Schriftstücke (Beilagen, Ladungen) und andere Verfahren regelt § 56k nichts (`offen`).
    @key p56k/t1 -/
def auchAnPraesidentNationalrat (v : Verfahrensart) (s : Schriftstueck) : Wertung :=
  match v, s with
  | .nach56cBis56j, .schriftsatzPartei => .ja
  | .nach56cBis56j, .entscheidung => .ja
  | _, _ => .offen

/-- Alle sechs Kombinationen. -/
theorem zustellung_beispiele :
    auchAnPraesidentNationalrat .nach56cBis56j .schriftsatzPartei = .ja ∧
    auchAnPraesidentNationalrat .nach56cBis56j .entscheidung = .ja ∧
    auchAnPraesidentNationalrat .nach56cBis56j .sonstiges = .offen ∧
    auchAnPraesidentNationalrat .anderes .schriftsatzPartei = .offen ∧
    auchAnPraesidentNationalrat .anderes .entscheidung = .offen ∧
    auchAnPraesidentNationalrat .anderes .sonstiges = .offen := by
  decide

end AustrianLawLean.VfGG.UntersuchungsausschussBeschwerdeVfGH
