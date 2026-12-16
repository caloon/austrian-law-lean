import AustrianLawLean.Grundlagen.Wertung

/-!
# Quälen oder Vernachlässigen eines Gefangenen, Folter und Verschwindenlassen (§§ 312, 312a, 312b StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 312 (`NOR12029862`), § 312a (`NOR40146775`), § 312b (`NOR40166564`).

Das Modul prüft die drei Delikte, die Amtsträger oder staatlich gedeckte Täter gegen Menschen in ihrer Gewalt begehen: Quälen oder Vernachlässigen eines Gefangenen durch einen Beamten (§ 312, bis zu zwei Jahren, mit Folgen bis zu drei, fünf und zehn Jahren), Folter (§ 312a, ein bis zehn Jahre, mit Folgen fünf bis fünfzehn Jahre und zehn bis zwanzig Jahre oder lebenslang) und Verschwindenlassen einer Person (§ 312b, ein bis zehn Jahre). Das Ergebnis trennt Tatbestand nicht erfüllt, strafbar mit Rahmen und offen; „Tatbestand nicht erfüllt“ ist nie „straflos“. Für § 312a und § 312b wurden keine Rechtssätze gefunden (jeweils 0 Treffer).

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 312 Abs 1 StGB:** „Ein Beamter, der einem Gefangenen oder einem sonst auf behördliche Anordnung Verwahrten, der seiner Gewalt unterworfen ist oder zu dem er dienstlich Zugang hat, körperliche oder seelische Qualen zufügt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 312 Abs 2 StGB:** „Ebenso ist ein Beamter zu bestrafen, der seine Verpflichtung zur Fürsorge oder Obhut einem solchen Menschen gegenüber gröblich vernachlässigt und dadurch, wenn auch nur fahrlässig, dessen Gesundheit oder dessen körperliche oder geistige Entwicklung beträchtlich schädigt.“
* **§ 312 Abs 3 StGB:** „Hat die Tat eine schwere Körperverletzung (§ 84 Abs. 1) zur Folge, so ist der Täter mit Freiheitsstrafe bis zu drei Jahren, hat sie eine Körperverletzung mit schweren Dauerfolgen (§ 85) zur Folge, mit Freiheitsstrafe bis zu fünf Jahren, hat sie den Tod des Geschädigten zur Folge, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 312a Abs 1 StGB:** „Wer als Amtsträger nach § 74 Abs. 1 Z 4a lit. b oder c, auf Veranlassung eines solchen Amtsträgers oder mit ausdrücklichem oder stillschweigendem Einverständnis eines solchen Amtsträgers einer anderen Person, insbesondere um von ihr oder einem Dritten eine Aussage oder ein Geständnis zu erlangen, um sie für eine tatsächlich oder mutmaßlich von ihr oder einem Dritten begangene Tat zu bestrafen, um sie oder einen Dritten einzuschüchtern oder zu nötigen, oder aus einem auf Diskriminierung beruhenden Grund große körperliche oder seelische Schmerzen oder Leiden zufügt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 312a Abs 2 StGB:** „Hat die Tat eine Körperverletzung mit schweren Dauerfolgen (§ 85) zur Folge, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat den Tod des Geschädigten zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 312a Abs 3 StGB:** „Amtsträger im Sinne dieser Bestimmung ist auch, wer im Falle der Abwesenheit oder des Ausfalls der staatlichen Stellen faktisch als Amtsträger handelt.“
* **§ 312b StGB:** „Wer eine Person im Auftrag oder mit Billigung eines Staates oder einer politischen Organisation entführt oder ihr sonst die persönliche Freiheit entzieht und das Schicksal oder den Verbleib der verschwundenen Person verschleiert, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 312 (9 Treffer, alle gelesen), § 312a (0 Treffer), § 312b (0 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 312, OGH **RS0096357** (`ECLI:AT:OGH0002:1978:RS0096357`): »Die Zufügung körperlicher oder seelischer Qualen erfordert einen mit der Mißhandlung einhergehenden, längere Zeit fortdauernden oder sich wiederholenden Zustand erheblicher physischer oder psychischer Beeinträchtigung.« Wertung `Misshandlung312.quaelen`.
* § 312, OGH **RS0096336** (`ECLI:AT:OGH0002:1979:RS0096336`): § 312 könne begangen werden an »Untersuchungsgefangenen und Strafgefangenen«, an Angehaltenen nach §§ 21, 22, 23 StGB oder auf Grund zivilrechtlicher Vorschriften, unter Umständen auch an Kriegsgefangenen und Zivilinternierten, »nicht aber sogenannten "Manövergefangenen".« Wertung `Misshandlung312.verwahrter`.
* § 312, OGH **RS0096334** (`ECLI:AT:OGH0002:1979:RS0096334`): »Ein "Manövergefangener" ist kein "Gefangener" im Sinne dieser Gesetzesstelle.« Beispiel für `verwahrter = nein`.
* § 312, OGH **RS0092359** (`ECLI:AT:OGH0002:1977:RS0092359`): »Obhut verlangt ein faktisches Schutzverhältnis oder Betreuungsverhältnis zwischen Täter und Opfer, letzteres unterliegt dabei - zumindest vorübergehend - der Beaufsichtigung, Betreuung und Überwachung des Täters«. Hinweis zu `Misshandlung312.fuersorgeVernachlaessigt` (der Rechtssatz wurde zu § 312 abgefragt; seine Herkunft aus einem anderen Tatbestand, etwa § 92, ist nicht geprüft).
* § 312, OGH **RS0096364** (`ECLI:AT:OGH0002:1982:RS0096364`): Die Feststellung, es sei durch die Vernachlässigung der Fürsorge »"in zunehmenden Maß" eine gesundheitliche Schädigung eines Gefangenen eingetreten«, reiche nicht zur Prüfung, ob die Schädigung beträchtlich im Sinn des Abs 2 war. Zu `Misshandlung312.betraechtlichGeschaedigt`: Die Beträchtlichkeit muss festgestellt sein, nicht bloß „zunehmend“.
* § 312, OGH **RS0092871** (`ECLI:AT:OGH0002:1978:RS0092871`): »Idealkonkurrenz von § 312 Abs 1 StGB mit einem vorsätzlichen Körperverletzungsdelikt, wenn die Strafdrohung des letzteren strenger ist«. Konkurrenz, nicht modelliert.
* § 312, OGH **RS0128224** (`ECLI:AT:OGH0002:2012:RS0128224`): Ein und derselbe Erfolg begründe auch bei ungleichartiger Realkonkurrenz erfolgsqualifizierter strafbarer Handlungen »die darauf bezogene Qualifikation nur bei einer der zusammentreffenden Taten (materielle Subsidiarität)«. Konkurrenz, nicht modelliert.
* Gelesen, nicht eingearbeitet: RS0096361 (Unwert des Quälens), RS0090636 (ohne Aussagewert für das Modell).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 312 Abs 2 verlangt eine „gröbliche“ Vernachlässigung und eine „beträchtliche“ Schädigung, „wenn auch nur fahrlässig“; das Modell führt beides als Wertung; die Fahrlässigkeit bezieht sich nach dem Wortlaut auf die Schädigung, sie ist hier kein eigenes Feld.
* § 312 Abs 3 nennt die Folgen („Hat die Tat eine schwere Körperverletzung … zur Folge“); ob die Folge dem Täter zugerechnet wird, sagt § 312 nicht (allgemeine Regeln, `StGB.AllgemeinerTeil`); das Modell nimmt die Folge als Tatsache des Aufrufers.
* § 312a Abs 1 nennt Zwecke „insbesondere“ (Aussage, Bestrafung, Einschüchterung oder Nötigung) und „aus einem auf Diskriminierung beruhenden Grund“; wegen „insbesondere“ verlangt das Modell keinen bestimmten Zweck (keine Eingabe dafür).
* § 312a Abs 3 erweitert den Amtsträgerbegriff auf faktisch Handelnde „im Falle der Abwesenheit oder des Ausfalls der staatlichen Stellen“; das Modell führt das als eigene Wertung (`Folter.staatlicheStellenAusgefallen`); für den Veranlassenden, der faktisch als Amtsträger handelt, gilt Abs 3 ebenso (`Folter.veranlassenderFaktisch`).

## Befunde

* **Folgen staffeln den Rahmen (`rahmen312_folgen`, `rahmen312a_folgen`):** § 312: ohne Folge bis 24 Monate, mit schwerer Körperverletzung bis 36, mit schweren Dauerfolgen bis 60 Monate, mit Tod 12 bis 120 Monate. § 312a: ohne Folge 12 bis 120, mit schweren Dauerfolgen 60 bis 180, mit Tod 120 bis 240 Monate oder lebenslang (das Gesetz gibt beide Obergrenzen als Wahl; das Modell nennt die Obergrenze `monateOderLebenslang 240`).
* **Faktischer Amtsträger nur bei Ausfall staatlicher Stellen (`faktisch_nur_bei_ausfall`):** Steht fest, dass die staatlichen Stellen nicht ausgefallen sind, scheidet der faktische Täter aus (`keinTatbestand`).
* **Annahmen:** Alle unbestimmten Begriffe sind Wertungen des Aufrufers (Voreinstellung `offen`); die Folge ist eine Tatsache. Rahmen in ganzen Monaten, `lebenslang` und `monateOderLebenslang` als eigene Obergrenzen.

## Nicht modelliert

* Die Begriffsbestimmung „Amtsträger nach § 74 Abs 1 Z 4a lit b oder c“, die Konkurrenzen (RS0092871, RS0128224), die Zurechnung der Folge (§ 7 Abs 2 StGB), Verjährung und Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 312, 312a, 312b StGB (Quälen eines Gefangenen, Folter, Verschwindenlassen), OGH RS0090636, RS0092359, RS0092871, RS0096334, RS0096336, RS0096357, RS0096361, RS0096364, RS0128224 | `rahmen312_folgen`, `rahmen312a_folgen`, `faktisch_nur_bei_ausfall`

namespace AustrianLawLean.StGB.Gefangenenmisshandlung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Obergrenze der Freiheitsstrafe: zeitlich (in Monaten) oder lebenslang. -/
inductive Obergrenze where
  /-- Bis zu so vielen Monaten. -/
  | monate (n : Nat)
  /-- Bis zu so vielen Monaten oder lebenslang (das Gesetz lässt beides zu). -/
  | monateOderLebenslang (n : Nat)
  /-- Lebenslang. -/
  | lebenslang
  deriving DecidableEq, Repr

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis …. -/
structure Rahmen where
  /-- Untergrenze in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze. -/
  bis : Obergrenze
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Folge der Tat nach § 312 Abs 3. -/
inductive Folge312 where
  /-- Keine besondere Folge. -/
  | keine
  /-- Schwere Körperverletzung (§ 84 Abs 1). -/
  | schwereKoerperverletzung
  /-- Körperverletzung mit schweren Dauerfolgen (§ 85). -/
  | schwereDauerfolgen
  /-- Tod des Geschädigten. -/
  | tod
  deriving DecidableEq, Repr

/-- Strafrahmen von § 312: ohne Folge bis zu zwei Jahren, mit schwerer Körperverletzung bis zu drei, mit schweren Dauerfolgen bis zu fünf Jahren, mit Tod ein bis zehn Jahre.
    @key p312/abs3 -/
def rahmen312 : Folge312 → Rahmen
  | .keine => ⟨0, .monate 24⟩
  | .schwereKoerperverletzung => ⟨0, .monate 36⟩
  | .schwereDauerfolgen => ⟨0, .monate 60⟩
  | .tod => ⟨12, .monate 120⟩

/-- Tathandlung nach § 312. -/
inductive Handlung312 where
  /-- Abs 1: körperliche oder seelische Qualen zufügen. -/
  | quaelen
  /-- Abs 2: die Pflicht zur Fürsorge oder Obhut gröblich vernachlässigen. -/
  | vernachlaessigen
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 312. -/
structure Misshandlung312 where
  /-- Die Handlung. -/
  handlung : Handlung312
  /-- Der Täter ist Beamter (Wertung). -/
  beamter : Wertung := .offen
  /-- Das Opfer ist Gefangener oder sonst auf behördliche Anordnung Verwahrter (RS0096336, RS0096334; Wertung). -/
  verwahrter : Wertung := .offen
  /-- Das Opfer ist der Gewalt des Täters unterworfen oder der Täter hat dienstlich Zugang zu ihm (Wertung). -/
  gewaltOderZugang : Wertung := .offen
  /-- Abs 1: Es sind Qualen im Sinn des RS0096357 (längere Zeit fortdauernd oder wiederholt; Wertung). -/
  quaelen : Wertung := .offen
  /-- Abs 2: Die Pflicht zur Fürsorge oder Obhut wird gröblich vernachlässigt (Wertung). -/
  fuersorgeVernachlaessigt : Wertung := .offen
  /-- Abs 2: Die Gesundheit oder die körperliche oder geistige Entwicklung wird beträchtlich geschädigt (RS0096364; Wertung). -/
  betraechtlichGeschaedigt : Wertung := .offen
  /-- Die Folge der Tat nach Abs 3. -/
  folge : Folge312
  deriving DecidableEq, Repr

/-- § 312: Täter Beamter, Opfer verwahrt und in der Gewalt oder dienstlich zugänglich; Abs 1 (Qualen) oder Abs 2 (gröbliche Vernachlässigung mit beträchtlicher Schädigung); Rahmen nach der Folge (Abs 3).
    @key p312/abs1, p312/abs2, p312/abs3 -/
def beurteile312 (m : Misshandlung312) : Ergebnis :=
  let merkmal : Wertung :=
    match m.handlung with
    | .quaelen => m.quaelen
    | .vernachlaessigen => und m.fuersorgeVernachlaessigt m.betraechtlichGeschaedigt
    | .andere => nein
  match und (und m.beamter m.verwahrter) (und m.gewaltOderZugang merkmal) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar (rahmen312 m.folge)

/-- Ein Sachverhalt, in dem § 312 Abs 1 erfüllt ist (Beispiel). -/
def muster312 : Misshandlung312 :=
  { handlung := .quaelen, beamter := .ja, verwahrter := .ja, gewaltOderZugang := .ja, quaelen := .ja, fuersorgeVernachlaessigt := .nein,
    betraechtlichGeschaedigt := .nein, folge := .keine }

/-- Befund (§ 312, alle Ausgänge). -/
theorem beispiele312 :
    beurteile312 muster312 = .strafbar ⟨0, .monate 24⟩ ∧
    beurteile312 { muster312 with handlung := .vernachlaessigen, fuersorgeVernachlaessigt := .ja, betraechtlichGeschaedigt := .ja, quaelen := .nein } = .strafbar ⟨0, .monate 24⟩ ∧
    beurteile312 { muster312 with handlung := .vernachlaessigen, fuersorgeVernachlaessigt := .ja, betraechtlichGeschaedigt := .nein } = .keinTatbestand ∧
    beurteile312 { muster312 with handlung := .vernachlaessigen, fuersorgeVernachlaessigt := .nein, betraechtlichGeschaedigt := .ja } = .keinTatbestand ∧
    beurteile312 { muster312 with handlung := .andere } = .keinTatbestand ∧
    beurteile312 { muster312 with beamter := .nein } = .keinTatbestand ∧
    beurteile312 { muster312 with verwahrter := .nein } = .keinTatbestand ∧
    beurteile312 { muster312 with gewaltOderZugang := .nein } = .keinTatbestand ∧
    beurteile312 { muster312 with quaelen := .nein } = .keinTatbestand ∧
    beurteile312 { muster312 with quaelen := .offen } = .offen := by
  decide

/-- Befund (§ 312 Abs 3, Rahmen nach der Folge). -/
theorem rahmen312_folgen :
    beurteile312 { muster312 with folge := .schwereKoerperverletzung } = .strafbar ⟨0, .monate 36⟩ ∧
    beurteile312 { muster312 with folge := .schwereDauerfolgen } = .strafbar ⟨0, .monate 60⟩ ∧
    beurteile312 { muster312 with folge := .tod } = .strafbar ⟨12, .monate 120⟩ := by
  decide

/-- Folge der Tat nach § 312a Abs 2. -/
inductive Folge312a where
  /-- Keine besondere Folge. -/
  | keine
  /-- Körperverletzung mit schweren Dauerfolgen (§ 85). -/
  | schwereDauerfolgen
  /-- Tod des Geschädigten. -/
  | tod
  deriving DecidableEq, Repr

/-- Strafrahmen von § 312a: ein bis zehn Jahre; mit schweren Dauerfolgen fünf bis fünfzehn Jahre; mit Tod zehn bis zwanzig Jahre oder lebenslang (das Modell: untere Grenze 120 Monate, obere `monateOderLebenslang 240`, wie `fristOderLebenslang 120 240` in `Voelkerstraftaten`).
    @key p312a/abs1, p312a/abs2 -/
def rahmen312a : Folge312a → Rahmen
  | .keine => ⟨12, .monate 120⟩
  | .schwereDauerfolgen => ⟨60, .monate 180⟩
  | .tod => ⟨120, .monateOderLebenslang 240⟩

/-- Der Täter nach § 312a. -/
inductive Taeter312a where
  /-- Amtsträger nach § 74 Abs 1 Z 4a lit b oder c, der selbst handelt. -/
  | amtstraeger
  /-- Ein anderer Täter, der auf Veranlassung oder mit ausdrücklichem oder stillschweigendem Einverständnis eines solchen Amtsträgers handelt. -/
  | veranlasstOderEinverstanden
  /-- Wer im Falle der Abwesenheit oder des Ausfalls der staatlichen Stellen faktisch als Amtsträger handelt (Abs 3). -/
  | faktisch
  /-- Ein anderer Täter. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 312a (Folter). -/
structure Folter where
  /-- Der Täter. -/
  taeter : Taeter312a
  /-- Der Täter ist (oder der Veranlassende ist) Amtsträger nach § 74 Abs 1 Z 4a lit b oder c (Wertung). -/
  amtstraegerNachZ4a : Wertung := .offen
  /-- Der Veranlassende oder Einverstandene handelt faktisch als Amtsträger bei Abwesenheit oder Ausfall der staatlichen Stellen (Abs 3; Wertung). Nur bei `veranlasstOderEinverstanden` von Bedeutung. -/
  veranlassenderFaktisch : Wertung := .offen
  /-- Die staatlichen Stellen sind abwesend oder ausgefallen (Abs 3; Wertung). -/
  staatlicheStellenAusgefallen : Wertung := .offen
  /-- Er fügt einer anderen Person große körperliche oder seelische Schmerzen oder Leiden zu (Wertung). -/
  schmerzenZugefuegt : Wertung := .offen
  /-- Die Folge der Tat nach Abs 2. -/
  folge : Folge312a
  deriving DecidableEq, Repr

/-- § 312a: Folter. Täter (Amtsträger, auf dessen Veranlassung oder Einverständnis, faktisch bei Ausfall staatlicher Stellen), Zufügen großer Schmerzen oder Leiden; Rahmen nach der Folge.
    @key p312a/abs1, p312a/abs2, p312a/abs3 -/
def beurteile312a (f : Folter) : Ergebnis :=
  let taeterWertung : Wertung :=
    match f.taeter with
    | .amtstraeger => f.amtstraegerNachZ4a
    | .veranlasstOderEinverstanden => oder f.amtstraegerNachZ4a f.veranlassenderFaktisch
    | .faktisch => f.staatlicheStellenAusgefallen
    | .andere => nein
  match und taeterWertung f.schmerzenZugefuegt with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar (rahmen312a f.folge)

/-- Ein Sachverhalt, in dem § 312a Abs 1 erfüllt ist (Beispiel). -/
def muster312a : Folter :=
  { taeter := .amtstraeger, amtstraegerNachZ4a := .ja, veranlassenderFaktisch := .nein, staatlicheStellenAusgefallen := .nein, schmerzenZugefuegt := .ja, folge := .keine }

/-- Befund (§ 312a, alle Ausgänge). -/
theorem beispiele312a :
    beurteile312a muster312a = .strafbar ⟨12, .monate 120⟩ ∧
    beurteile312a { muster312a with taeter := .veranlasstOderEinverstanden } = .strafbar ⟨12, .monate 120⟩ ∧
    beurteile312a { muster312a with taeter := .faktisch, amtstraegerNachZ4a := .nein, staatlicheStellenAusgefallen := .ja } = .strafbar ⟨12, .monate 120⟩ ∧
    beurteile312a { muster312a with taeter := .veranlasstOderEinverstanden, amtstraegerNachZ4a := .nein, veranlassenderFaktisch := .ja } = .strafbar ⟨12, .monate 120⟩ ∧
    beurteile312a { muster312a with taeter := .veranlasstOderEinverstanden, amtstraegerNachZ4a := .nein } = .keinTatbestand ∧
    beurteile312a { muster312a with taeter := .andere } = .keinTatbestand ∧
    beurteile312a { muster312a with amtstraegerNachZ4a := .nein } = .keinTatbestand ∧
    beurteile312a { muster312a with schmerzenZugefuegt := .nein } = .keinTatbestand ∧
    beurteile312a { muster312a with schmerzenZugefuegt := .offen } = .offen := by
  decide

/-- Befund (§ 312a Abs 2, Rahmen nach der Folge): schwere Dauerfolgen fünf bis fünfzehn Jahre, Tod zehn bis zwanzig Jahre oder lebenslang. -/
theorem rahmen312a_folgen :
    beurteile312a { muster312a with folge := .schwereDauerfolgen } = .strafbar ⟨60, .monate 180⟩ ∧
    beurteile312a { muster312a with folge := .tod } = .strafbar ⟨120, .monateOderLebenslang 240⟩ := by
  decide

/-- **Satz (faktischer Amtsträger nur bei Ausfall staatlicher Stellen, Abs 3):** Steht fest, dass die staatlichen Stellen nicht ausgefallen sind, ist der faktische Täter nicht erfasst, gleich wie die übrigen
    Wertungen stehen. -/
theorem faktisch_nur_bei_ausfall (f : Folter) (ht : f.taeter = .faktisch) (h : f.staatlicheStellenAusgefallen = .nein) :
    beurteile312a f = .keinTatbestand := by
  unfold beurteile312a
  simp [ht, h, und]

/-- Nicht-Leerheit von `faktisch_nur_bei_ausfall`: faktischer Täter ohne Ausfall der staatlichen Stellen. -/
example : beurteile312a { muster312a with taeter := .faktisch, staatlicheStellenAusgefallen := .nein } = .keinTatbestand := by decide

/-- Handlung nach § 312b (Verschwindenlassen). -/
inductive Handlung312b where
  /-- Eine Person entführen. -/
  | entfuehren
  /-- Ihr sonst die persönliche Freiheit entziehen. -/
  | freiheitEntziehen
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 312b. -/
structure Verschwindenlassen where
  /-- Die Handlung. -/
  handlung : Handlung312b
  /-- Im Auftrag oder mit Billigung eines Staates oder einer politischen Organisation (Wertung). -/
  imAuftragOderBilligung : Wertung := .offen
  /-- Das Schicksal oder der Verbleib der verschwundenen Person wird verschleiert (Wertung). -/
  verschleiert : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 312b: Freiheitsstrafe von einem bis zu zehn Jahren.
    @key p312b/t1 -/
def rahmen312b : Rahmen := ⟨12, .monate 120⟩

/-- § 312b: Entführen oder sonst Entziehen der persönlichen Freiheit, im Auftrag oder mit Billigung, und Verschleiern des Schicksals oder Verbleibs.
    @key p312b/t1 -/
def beurteile312b (v : Verschwindenlassen) : Ergebnis :=
  match und (ofBool (decide (v.handlung ≠ .andere))) (und v.imAuftragOderBilligung v.verschleiert) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar rahmen312b

/-- Befund (§ 312b, alle Ausgänge). -/
theorem beispiele312b :
    beurteile312b ⟨.entfuehren, .ja, .ja⟩ = .strafbar ⟨12, .monate 120⟩ ∧
    beurteile312b ⟨.freiheitEntziehen, .ja, .ja⟩ = .strafbar ⟨12, .monate 120⟩ ∧
    beurteile312b ⟨.andere, .ja, .ja⟩ = .keinTatbestand ∧
    beurteile312b ⟨.entfuehren, .nein, .ja⟩ = .keinTatbestand ∧
    beurteile312b ⟨.entfuehren, .ja, .nein⟩ = .keinTatbestand ∧
    beurteile312b ⟨.entfuehren, .ja, .offen⟩ = .offen := by
  decide

end AustrianLawLean.StGB.Gefangenenmisshandlung
