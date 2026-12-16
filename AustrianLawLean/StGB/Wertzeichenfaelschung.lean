import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Geldfaelschung

/-!
# Wertzeichenfälschung, Vorbereitung einer Fälschung und Tätige Reue (§§ 238, 239, 240 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 238 (`NOR12029787`), § 239 (`NOR40017136`), § 240 (`NOR12029789`).

Das Modul prüft die Wertzeichenfälschung (§ 238, dazu die Ausnahme des Abs 4 für die Wiederverwendung), das Vorbereitungsdelikt zu den Fälschungen des
Abschnitts (§ 239) und die Tätige Reue (§ 240) als eigene Stufe nach dem Tatbestand: Ob eine Strafaufhebung vorliegt, ist ein eigener Ausgang
(`Strafaufhebung`), „Tatbestand nicht erfüllt“ ist nie „straflos“. Die Tatbestände der §§ 232 bis 237 prüft `StGB.Geldfaelschung`; deren Ergebnis lässt sich
mit der Tätigen Reue verbinden (`Ergebnis.aus`, `reue_hebt_232_auf`).

Zitate:
* **§ 238 StGB:** Abs 1: „Wer ein amtliches Wertzeichen mit dem Vorsatz nachmacht oder verfälscht, daß es als echt und unverfälscht verwertet werde, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ Abs 2: „Wer ein solches nachgemachtes oder verfälschtes Wertzeichen“ Z 1: „mit dem Vorsatz, daß es als echt und unverfälscht verwertet werde, von einem anderen übernimmt oder sich auf andere Weise verschafft oder“ Z 2: „als echt und unverfälscht verwertet, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ Abs 3: „Als amtliche Wertzeichen gelten auch amtliche Stempelabdrücke, durch die die Entrichtung einer Gebühr oder sonst einer Abgabe bescheinigt wird.“ Abs 4: „Die Wiederverwendung eines schon verwendeten amtlichen Wertzeichens und die Entfernung des Entwertungsstempels von einem schon verwendeten amtlichen Wertzeichen sind gerichtlich nicht strafbar.“
* **§ 239 StGB:** „Wer mit dem Vorsatz, sich oder einem anderen die Begehung einer der nach den §§ 232, 234, 237 oder 238 mit Strafe bedrohten Handlungen zu ermöglichen, ein Mittel oder Werkzeug, das nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt ist, ein Hologramm oder einen anderen der Sicherung gegen Fälschung dienenden Bestandteil von Geld, eines besonders geschützten Wertpapieres oder eines amtlichen Wertzeichens anfertigt, von einem anderen übernimmt, sich oder einem anderen verschafft, einem anderen überlässt oder sonst besitzt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 240 StGB:** Abs 1: „Wegen einer der in den §§ 232 bis 234 und 237 bis 239 mit Strafe bedrohten Handlungen ist nicht zu bestrafen, wer freiwillig“ Z 1: „seine dort bezeichnete Tätigkeit vor deren Abschluß aufgibt,“ Z 2: „das nachgemachte oder verfälschte Geld, solche Wertpapiere oder Wertzeichen oder die verringerten Geldmünzen sowie die Fälschungsgeräte (§ 239) vernichtet oder der Behörde (§ 151 Abs. 3) übergibt, soweit er diese Gegenstände noch besitzt, und“ Z 3: „durch Mitteilung an diese Behörde oder auf andere Art die Gefahr beseitigt, daß infolge seiner Tätigkeit oder der Tätigkeit anderer an dem Unternehmen Beteiligter nachgemachtes oder verfälschtes Geld oder ein solches Wertpapier als echt und unverfälscht oder eine verringerte Geldmünze als vollwertig in Verkehr gebracht oder ausgegeben oder ein nachgemachtes oder verfälschtes Wertzeichen als echt und unverfälscht verwertet wird, solange noch nicht versucht worden ist, einen dieser Erfolge herbeizuführen.“ Abs 2: „Der Täter ist auch nicht zu bestrafen, wenn die im Abs. 1 bezeichneten Gefahren nicht bestehen oder ohne sein Zutun beseitigt werden, er sich jedoch in Unkenntnis dessen freiwillig und ernstlich darum bemüht, sie zu beseitigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 238 (3 Treffer), § 239 (1 Treffer), § 240 (2 Treffer); alle gelesen. Nicht
abgefragt: VwGH und VfGH. Im Wortlaut:
* § 238, OGH **RS0129833** (`ECLI:AT:OGH0002:2015:RS0129833`, 17Os49/14f; 17Os5/15m; 17Os12/15s; 2015-09-14): »Beim […]« Einordnung: Das „Parkpickerl“ ist weder amtliches Wertzeichen noch amtlicher Stempelabdruck. Das Modell führt den Gegenstand als Gegenstand238.anderes, ohne Tatbestand dieser Norm; ob das Stück eine Urkunde ist, sagt der Rechtssatz nicht.
* § 238, OGH **RS0093471** (`ECLI:AT:OGH0002:1977:RS0093471`, 10Os96/77; 10Os152/77; 12Os186/77; 12Os189/77; 9Os195/77; 10Os206/77 (10Os207/77); 9Os12/78; 12Os116/78; 12Os112/78; 14Os83/04; 17Os49/14f; 2015-01-21): »Ein Parkschein (nach dem Wiener Parkometergesetz) fällt nicht unter den Begriff der Urkunde nach § 74 Z 7 StGB, sondern dem des Wertzeichens nach § 238 StGB, dessen Wiederverwendung (nach Ausradierung der bereits bei der ersten Verwendung vorgenommenen Markierungen) gemäß § 238 Abs 4 StGB gerichtlich nicht (auch nicht nach § 108 StGB) strafbar ist. OLG vom 25.11.1976, 16 Bs 421/76; Veröff: EvBl 1977/122 S 248 = ZVR 1977/67 S 85 (mit Anmerkung von Kienapfel)« Einordnung: Ein Parkschein nach dem Wiener Parkometergesetz ist ein Wertzeichen; seine Wiederverwendung ist nach Abs 4 gerichtlich nicht strafbar. Das Modell gibt dafür den eigenen Ausgang gerichtlichNichtStrafbar aus (`parkschein_wiederverwendung`).
* § 238, OGH **RS0086732** (`ECLI:AT:OGH0002:1985:RS0086732`, 10Os199/84; 13Os52/10m; 2010-11-18): »Das Ablösen von durch Aufkleben verwendeten Gerichtskostenmarken, mögen diese auch nicht überstempelt gewesen sein, kann nicht Diebstahl sein, weil diese Wertzeichen wirtschaftlichen Tauschwert nur bis zu ihrer dem Gesetz entsprechenden Verwendung haben. Die Ahndung mißbräuchlicher Wiederverwendung solcher Wertzeichen fällt gemäß § 238 Abs 4 StGB ausschließlich in die verwaltungsbehördliche Strafkompetenz (§§ 39, 40 FinStrG).« Einordnung: Auch bei Gerichtskostenmarken fällt die missbräuchliche Wiederverwendung ausschließlich in die verwaltungsbehördliche Strafkompetenz (FinStrG). Das bestätigt Abs 4 und zeigt, dass „gerichtlich nicht strafbar“ nicht „straflos“ heißt; das Modell gibt den Ausgang gerichtlichNichtStrafbar aus. Das Diebstahlsargument des Rechtssatzes (kein Tauschwert) ist nicht modelliert.
* § 239, OGH **RS0095677** (`ECLI:AT:OGH0002:1991:RS0095677`, 11Os51/91; 12Os149/00 (12Os150/00); 2001-01-18): »Das fälschungsspezifische Präparieren von Banknotenpapier durch Bleichen von Eindollarnoten (um die Fälschung von Banknoten zu Einhundert-US-Dollar zu ermöglichen), erfüllt sämtliche objektiven und subjektiven Voraussetzungen des Vergehens der Vorbereitung einer Geldfälschung, Wertpapierfälschung oder Wertzeichenfälschung nach dem § 239 StGB, mag auch der anschließende Versuch einer derartigen Geldfälschung (§ 232 Abs 1 StGB) absolut untauglich gewesen sein.« Einordnung: Das fälschungsspezifische Präparieren von Banknotenpapier ist Vorbereitung nach § 239, auch wenn der spätere Versuch absolut untauglich war. Es ist ein Mittel, das ersichtlich zur Fälschung bestimmt ist (Gegenstand239.mittelOderWerkzeug); die Untauglichkeit des späteren Versuchs ist ohne Bedeutung für § 239.
* § 240, OGH **RS0095678** (`ECLI:AT:OGH0002:1984:RS0095678`, 11Os92/84; 1984-09-05): »Das Risiko mangelnder Effizienz der zur Beseitigung der Gefahr unternommenen Schritte trägt der Täter.« Einordnung: Wer die Gefahr beseitigen will, trägt das Risiko mangelnder Wirksamkeit. Das Modell verlangt deshalb, dass die Gefahr tatsächlich beseitigt ist (Feld gefahrBeseitigt); ein bloß ernstlicher Versuch genügt nur nach Abs 2 und nur, wenn die Gefahr gar nicht bestand oder ohne sein Zutun beseitigt wurde.
* § 240, OGH **RS0095679** (`ECLI:AT:OGH0002:1977:RS0095679`, 9Os162/76; 1977-10-18): »Tätige Reue nach § 240 Abs 1 Z 3 StGB kann nur geübt werden, solang noch nicht versucht worden ist, das Falschgeld als echtes in Verkehr zu bringen.« Einordnung: Z 3 verlangt, dass noch nicht versucht worden ist, das Falschgeld als echtes in Verkehr zu bringen (Feld schonVersucht).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **Reichweite von „ersichtlich“ in § 239:** „ein Mittel oder Werkzeug, das nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt ist, ein Hologramm oder einen anderen der Sicherung gegen Fälschung dienenden Bestandteil“: Der Wortlaut sagt nicht, ob die Einschränkung („ersichtlich bestimmt“) nur für Mittel und Werkzeug oder auch für die Sicherungsbestandteile gilt. Das Modell liest sie nur für Mittel und Werkzeug (Gegenstand239.mittelOderWerkzeug); Sicherungsbestandteile sind ohne diese Einschränkung erfasst (`sicherungsbestandteil_ohne_ersichtlich`). Rechtsprechung dazu wurde nicht gelesen.
* **Welche Taten § 240 erfasst:** Der Wortlaut nennt die §§ 232 bis 234 und 237 bis 239; § 235 (Münzabfall) und § 236 (Weitergabe nach gutgläubigem Empfang) fehlen. Das Modell gibt für sie keine Strafaufhebung nach § 240 aus (`nichtGegeben`); das heißt nicht, dass die Tat strafbar ist, nur dass § 240 sie nicht aufhebt (`reue_nicht_fuer_235_236`).
* **Abs 4 und „schon verwendet“:** Abs 4 spricht von der Wiederverwendung eines „schon verwendeten“ Wertzeichens; ob ein Wertzeichen schon verwendet wurde, ist Tatsache; das Modell nimmt es mit der Handlung an (Handlung238.wiederverwenden, Handlung238.entwertungEntfernen).

## Befunde

* **Drei Jahre sind noch ein Vergehen (`verbrechen_vergehen`):** § 238 Abs 1 droht Freiheitsstrafe bis zu drei Jahren; das ist nicht „mehr als drei Jahre“ (§ 17), also ein Vergehen; ebenso § 238 Abs 2 und § 239.
* **Wiederverwendung ist gerichtlich nicht strafbar, aber nicht straflos (`parkschein_wiederverwendung`):** Das Modell gibt `gerichtlichNichtStrafbar` aus; die verwaltungsbehördliche Strafbarkeit regelt das Modell nicht (RS0086732 nennt das FinStrG).
* **Stempelabdrücke gelten nur mit Bescheinigung (`stempelabdruck_nur_mit_bescheinigung`):** Abs 3 stellt amtliche Stempelabdrücke gleich, durch die die Entrichtung einer Gebühr oder Abgabe bescheinigt wird; ein anderer Stempelabdruck ist kein Wertzeichen.
* **Tätige Reue verlangt alle drei Ziffern (`reue_alle_ziffern`):** Abs 1 verbindet Z 1 bis Z 3 mit „und“; fehlt eine, ist nach Abs 1 nichts aufgehoben. Hat der Täter schon versucht, das Falschgeld in Verkehr zu bringen, ist Z 3 nicht mehr zu erfüllen (RS0095679, `reue_nach_versuch_nicht`).
* **Abs 2 ersetzt die Wirkung durch ernstliches Bemühen (`reue_abs2`):** Bestand die Gefahr nicht oder wurde sie ohne Zutun beseitigt, genügt freiwilliges und ernstliches Bemühen in Unkenntnis; ohne Freiwilligkeit oder ohne ernstliches Bemühen nicht.
* **Nicht freiwillig heißt nicht aufgehoben (`reue_freiwilligkeit`):** Ist die Freiwilligkeit offen, ist die Strafaufhebung offen, auch wenn die Ziffern erfüllt sind.

**Annahmen:**
* Strafrahmen in ganzen Monaten (ein Jahr = 12 Monate); „bis zu“ ohne Untergrenze heißt Untergrenze 0 (§ 18 Abs 2 nicht modelliert).
* Ziffer 2 verlangt Vernichtung oder Übergabe, soweit der Täter die Gegenstände noch besitzt; besitzt er keine mehr, ist das Feld gegenstaendeBeseitigt als erfüllt einzutragen (Aufrufer).
* Die Behörde im Sinn des § 151 Abs 3 und die Frage, wann die Tat „abgeschlossen“ ist (Z 1), bleiben Tatsachen des Aufrufers.
* Vorsatz (§ 7 Abs 1) als Wertung; bei § 238 der Vorsatz, das Wertzeichen als echt verwerten zu lassen, bei Abs 2 Z 2 der Vorsatz zur Verwertung selbst.

## Nicht modelliert

* Die verwaltungsbehördliche Strafbarkeit der Wiederverwendung (FinStrG; RS0086732), Konkurrenzen (etwa mit Betrug), Versuch, Beteiligung, Verjährung.
* Die Reue bei Taten nach § 235 und § 236: § 240 nennt sie nicht.
* Die Tätige Reue nach den §§ 241d, 241g, 241h Abs 3 steht in `StGB.UnbareZahlungsmittel`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 238 bis 240 StGB (Wertzeichen, Tätige Reue) | `beurteile238`, `beurteile239`, `aufhebung`

namespace AustrianLawLean.StGB.Wertzeichenfaelschung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ und „gerichtlich nicht strafbar“ heißen nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Die Tat ist ausdrücklich gerichtlich nicht strafbar (§ 238 Abs 4); sie kann verwaltungsbehördlich strafbar sein. -/
  | gerichtlichNichtStrafbar
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
  | strafbar (vonMonate bisMonate : Nat) (tagessaetze : Option Nat)
  /-- Der Tatbestand ist erfüllt, aber nach § 240 ist der Täter nicht zu bestrafen. -/
  | strafaufgehoben
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b _ => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-- Das Ergebnis der Geldfälschungstatbestände (§§ 232 bis 237) als Ergebnis dieses Moduls, um die Tätige Reue anzuwenden. -/
def Ergebnis.aus : Geldfaelschung.Ergebnis → Ergebnis
  | .keinTatbestand => .keinTatbestand
  | .strafbar v b t => .strafbar v b t
  | .offen => .offen

/-! ## § 238: Wertzeichenfälschung -/

/-- Der Gegenstand des § 238. -/
inductive Gegenstand238 where
  /-- Ein amtliches Wertzeichen (etwa Briefmarke, Gerichtskostenmarke; ein Parkschein nach dem Wiener Parkometergesetz, RS0093471). -/
  | amtlichesWertzeichen
  /-- Ein amtlicher Stempelabdruck; `bescheinigtEntrichtung` sagt, ob er die Entrichtung einer Gebühr oder sonst einer Abgabe bescheinigt (Abs 3). -/
  | stempelabdruck (bescheinigtEntrichtung : Bool)
  /-- Etwas anderes (etwa das „Parkpickerl“, RS0129833). -/
  | anderes
  deriving DecidableEq, Repr

/-- @key p238/abs3
    Als amtliche Wertzeichen gelten auch amtliche Stempelabdrücke, durch die die Entrichtung einer Gebühr oder sonst einer Abgabe bescheinigt wird. -/
def Gegenstand238.istWertzeichen : Gegenstand238 → Bool
  | .amtlichesWertzeichen => true
  | .stempelabdruck bescheinigt => bescheinigt
  | .anderes => false

/-- Die Handlung bei § 238. -/
inductive Handlung238 where
  /-- Ein Wertzeichen nachmachen (Abs 1). -/
  | nachmachen
  /-- Ein Wertzeichen verfälschen (Abs 1). -/
  | verfaelschen
  /-- Ein nachgemachtes oder verfälschtes Wertzeichen von einem anderen übernehmen (Abs 2 Z 1). -/
  | uebernehmen
  /-- Ein nachgemachtes oder verfälschtes Wertzeichen sich auf andere Weise verschaffen (Abs 2 Z 1). -/
  | verschaffen
  /-- Ein nachgemachtes oder verfälschtes Wertzeichen als echt verwerten (Abs 2 Z 2). -/
  | verwerten
  /-- Ein schon verwendetes Wertzeichen wiederverwenden (Abs 4). -/
  | wiederverwenden
  /-- Von einem schon verwendeten Wertzeichen den Entwertungsstempel entfernen (Abs 4). -/
  | entwertungEntfernen
  deriving DecidableEq, Repr

/-- Die Prüfung des § 238. Der Vorsatz ist eine Wertung: bei Abs 1 und Abs 2 Z 1 der Vorsatz, das Wertzeichen als echt verwerten zu lassen, bei Abs 2 Z 2 der Vorsatz
    zur Verwertung.

    @key p238/abs1
    @key p238/abs2/satz1, p238/abs2/z1, p238/abs2/z2, p238/abs2/s1
    @key p238/abs4

    Zuerst der feststehende Ausschluss (kein Wertzeichen), dann Abs 4 (gerichtlich nicht strafbar, gleich wie der Vorsatz ist), dann der Vorsatz; `nein` schlägt `offen`. -/
def beurteile238 (g : Gegenstand238) (h : Handlung238) (vorsatz : Wertung) : Ergebnis :=
  if !g.istWertzeichen then .keinTatbestand
  else match h with
    | .wiederverwenden => .gerichtlichNichtStrafbar
    | .entwertungEntfernen => .gerichtlichNichtStrafbar
    | _ =>
      match vorsatz with
      | nein => .keinTatbestand
      | offen => .offen
      | ja =>
        match h with
        | .nachmachen => .strafbar 0 36 none
        | .verfaelschen => .strafbar 0 36 none
        | _ => .strafbar 0 24 none

/-- Befund (§ 238 Abs 1, 2): Nachmachen und Verfälschen bis zu drei Jahren, Übernehmen, Verschaffen und Verwerten bis zu zwei Jahren; ohne Vorsatz kein Tatbestand, bei
    offenem Vorsatz offen. -/
theorem p238_beispiele :
    beurteile238 .amtlichesWertzeichen .nachmachen ja = .strafbar 0 36 none ∧
    beurteile238 .amtlichesWertzeichen .verfaelschen ja = .strafbar 0 36 none ∧
    beurteile238 .amtlichesWertzeichen .uebernehmen ja = .strafbar 0 24 none ∧
    beurteile238 .amtlichesWertzeichen .verschaffen ja = .strafbar 0 24 none ∧
    beurteile238 .amtlichesWertzeichen .verwerten ja = .strafbar 0 24 none ∧
    beurteile238 .amtlichesWertzeichen .nachmachen nein = .keinTatbestand ∧
    beurteile238 .amtlichesWertzeichen .verwerten nein = .keinTatbestand ∧
    beurteile238 .amtlichesWertzeichen .nachmachen offen = .offen ∧
    beurteile238 .amtlichesWertzeichen .verwerten offen = .offen := by
  decide

/-- Befund (Abs 3): Ein Stempelabdruck, der die Entrichtung einer Gebühr oder Abgabe bescheinigt, ist wie ein Wertzeichen geschützt, ein anderer nicht; Sonstiges (etwa das
    „Parkpickerl“) ist kein Gegenstand dieser Norm. -/
theorem stempelabdruck_nur_mit_bescheinigung :
    beurteile238 (.stempelabdruck true) .nachmachen ja = .strafbar 0 36 none ∧
    beurteile238 (.stempelabdruck false) .nachmachen ja = .keinTatbestand ∧
    beurteile238 .anderes .nachmachen ja = .keinTatbestand := by
  decide

/-- Befund (Abs 4, RS0093471, RS0086732): Die Wiederverwendung eines schon verwendeten Wertzeichens und die Entfernung des Entwertungsstempels sind gerichtlich nicht
    strafbar, gleich wie der Vorsatz ist; ohne Wertzeichen bleibt es bei „kein Tatbestand“. -/
theorem parkschein_wiederverwendung :
    beurteile238 .amtlichesWertzeichen .wiederverwenden ja = .gerichtlichNichtStrafbar ∧
    beurteile238 .amtlichesWertzeichen .wiederverwenden nein = .gerichtlichNichtStrafbar ∧
    beurteile238 .amtlichesWertzeichen .entwertungEntfernen offen = .gerichtlichNichtStrafbar ∧
    beurteile238 .anderes .wiederverwenden ja = .keinTatbestand := by
  decide

/-! ## § 239: Vorbereitung -/

/-- Auf welche Tat zielt der Vorsatz? Nur die Taten der §§ 232, 234, 237 und 238 zählen. -/
inductive Ziel239 where
  /-- Eine Tat nach § 232 (Geldfälschung). -/
  | geld232
  /-- Eine Tat nach § 234 (Verringerung von Geldmünzen). -/
  | muenze234
  /-- Eine Tat nach § 237 (besonders geschützte Wertpapiere). -/
  | wertpapier237
  /-- Eine Tat nach § 238 (Wertzeichenfälschung). -/
  | wertzeichen238
  /-- Eine andere Tat (etwa § 233 oder § 236: Weitergabe, nicht Herstellung). -/
  | anderes
  deriving DecidableEq, Repr

/-- Der Gegenstand der Vorbereitung. -/
inductive Gegenstand239 where
  /-- Ein Mittel oder Werkzeug; `ersichtlichBestimmt` ist die Wertung, ob es nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt ist. -/
  | mittelOderWerkzeug (ersichtlichBestimmt : Wertung)
  /-- Ein Hologramm oder anderer der Sicherung gegen Fälschung dienender Bestandteil von Geld, eines besonders geschützten Wertpapieres oder eines amtlichen Wertzeichens. -/
  | sicherungsbestandteil
  deriving DecidableEq, Repr

/-- Die Handlung bei § 239. -/
inductive Handlung239 where
  /-- Anfertigen. -/
  | anfertigen
  /-- Von einem anderen übernehmen. -/
  | uebernehmen
  /-- Sich oder einem anderen verschaffen. -/
  | verschaffen
  /-- Einem anderen überlassen. -/
  | ueberlassen
  /-- Sonst besitzen. -/
  | besitzen
  /-- Eine andere Handlung (nicht erfasst). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Prüfung des § 239: Strafrahmen bis zu zwei Jahren (24 Monate), wenn der Vorsatz, sich oder einem anderen die Begehung einer Tat nach §§ 232, 234, 237 oder 238 zu
    ermöglichen, feststeht und der Gegenstand (bei Mittel und Werkzeug: ersichtlich bestimmt) und die Handlung passen.

    @key p239/t1 -/
def beurteile239 (z : Ziel239) (g : Gegenstand239) (h : Handlung239) (vorsatz : Wertung) : Ergebnis :=
  if z = .anderes then .keinTatbestand
  else if h = .andere then .keinTatbestand
  else
    let gegenstandOk : Wertung :=
      match g with
      | .mittelOderWerkzeug e => e
      | .sicherungsbestandteil => ja
    match und vorsatz gegenstandOk with
    | nein => .keinTatbestand
    | offen => .offen
    | ja => .strafbar 0 24 none

/-- Befund (§ 239): Alle Handlungen und Ziele; ohne ersichtliche Bestimmung eines Mittels kein Tatbestand, offen bei offener Bestimmung; Weitergabe (§ 233) ist kein Ziel. -/
theorem p239_beispiele :
    beurteile239 .geld232 (.mittelOderWerkzeug ja) .anfertigen ja = .strafbar 0 24 none ∧
    beurteile239 .muenze234 (.mittelOderWerkzeug ja) .uebernehmen ja = .strafbar 0 24 none ∧
    beurteile239 .wertpapier237 (.mittelOderWerkzeug ja) .verschaffen ja = .strafbar 0 24 none ∧
    beurteile239 .wertzeichen238 (.mittelOderWerkzeug ja) .ueberlassen ja = .strafbar 0 24 none ∧
    beurteile239 .geld232 (.mittelOderWerkzeug ja) .besitzen ja = .strafbar 0 24 none ∧
    beurteile239 .anderes (.mittelOderWerkzeug ja) .anfertigen ja = .keinTatbestand ∧
    beurteile239 .geld232 (.mittelOderWerkzeug ja) .andere ja = .keinTatbestand ∧
    beurteile239 .geld232 (.mittelOderWerkzeug nein) .anfertigen ja = .keinTatbestand ∧
    beurteile239 .geld232 (.mittelOderWerkzeug offen) .anfertigen ja = .offen ∧
    beurteile239 .geld232 (.mittelOderWerkzeug ja) .anfertigen nein = .keinTatbestand ∧
    beurteile239 .geld232 (.mittelOderWerkzeug ja) .anfertigen offen = .offen := by
  decide

/-- **Satz (Wortlautfrage):** Bei Sicherungsbestandteilen (Hologramm …) verlangt das Modell die Einschränkung „ersichtlich bestimmt“ nicht; maßgebend sind Vorsatz und Ziel. -/
theorem sicherungsbestandteil_ohne_ersichtlich :
    beurteile239 .geld232 .sicherungsbestandteil .anfertigen ja = .strafbar 0 24 none ∧
    beurteile239 .geld232 .sicherungsbestandteil .anfertigen nein = .keinTatbestand ∧
    beurteile239 .geld232 .sicherungsbestandteil .anfertigen offen = .offen := by
  decide

/-- **Satz (Feststehend schlägt offen):** Ein feststehender Ausschluss durch das Ziel (andere Tat) oder die Handlung bestimmt das Ergebnis, auch wenn Vorsatz oder
    ersichtliche Bestimmung offen sind. -/
theorem ziel_ausschluss_vor_offen (g : Gegenstand239) (v : Wertung) :
    beurteile239 .anderes g .anfertigen v = .keinTatbestand ∧ beurteile239 .geld232 g .andere v = .keinTatbestand := by
  constructor <;> simp [beurteile239]

/-! ## § 240: Tätige Reue -/

/-- Ergebnis der Prüfung der Strafaufhebung. -/
inductive Strafaufhebung where
  /-- Der Täter ist nach § 240 nicht zu bestrafen. -/
  | aufgehoben
  /-- Kein Aufhebungsgrund nach § 240 (das heißt nicht: strafbar). -/
  | nichtGegeben
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Taten, die § 240 nennt oder nicht nennt. -/
inductive Tat where
  | p232 | p233 | p234 | p235 | p236 | p237 | p238 | p239
  deriving DecidableEq, Repr

/-- @key p240/abs1/satz1
    Wegen einer der in den §§ 232 bis 234 und 237 bis 239 mit Strafe bedrohten Handlungen: Die §§ 235 und 236 fehlen in der Aufzählung. -/
def Tat.erfasstVon240 : Tat → Bool
  | .p235 => false
  | .p236 => false
  | _ => true

/-- Die Umstände der Tätigen Reue. -/
structure Reue where
  /-- Die Reue geschah freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Abs 1 Z 1: Der Täter hat seine Tätigkeit vor deren Abschluss aufgegeben. -/
  taetigkeitAufgegeben : Bool
  /-- Abs 1 Z 2: Falsifikate und Fälschungsgeräte, soweit er sie noch besitzt, sind vernichtet oder der Behörde übergeben (besitzt er keine mehr: erfüllt). -/
  gegenstaendeBeseitigt : Bool
  /-- Abs 1 Z 3: Die Gefahr des Inverkehrbringens ist durch Mitteilung oder auf andere Art tatsächlich beseitigt (das Risiko mangelnder Wirksamkeit trägt der Täter, RS0095678). -/
  gefahrBeseitigt : Bool
  /-- Es ist schon versucht worden, das Falschgeld in Verkehr zu bringen oder zu verwerten (RS0095679). -/
  schonVersucht : Bool
  /-- Abs 2: Die Gefahr bestand nicht oder wurde ohne Zutun des Täters beseitigt. -/
  gefahrBestandNichtOderOhneZutun : Bool
  /-- Abs 2: Der Täter hat sich in Unkenntnis dessen freiwillig und ernstlich bemüht, die Gefahr zu beseitigen (Wertung). -/
  ernstlichBemueht : Wertung := .offen
  deriving Repr

/-- Abs 1: freiwillig, und alle drei Ziffern erfüllt, und noch nicht versucht, in Verkehr zu bringen. -/
def abs1 (r : Reue) : Wertung :=
  und r.freiwillig (ofBool (r.taetigkeitAufgegeben && r.gegenstaendeBeseitigt && !r.schonVersucht && r.gefahrBeseitigt))

/-- Abs 2: die Gefahr bestand nicht oder wurde ohne Zutun beseitigt, und der Täter hat sich freiwillig und ernstlich bemüht. -/
def abs2 (r : Reue) : Wertung :=
  und r.freiwillig (und (ofBool r.gefahrBestandNichtOderOhneZutun) r.ernstlichBemueht)

/-- Die Prüfung des § 240: Für die Taten, die § 240 nennt, nach Abs 1 oder nach Abs 2; sonst kein Aufhebungsgrund.

    @key p240/abs1/z1, p240/abs1/z2, p240/abs1/z3
    @key p240/abs2 -/
def aufhebung (t : Tat) (r : Reue) : Strafaufhebung :=
  if !t.erfasstVon240 then .nichtGegeben
  else match oder (abs1 r) (abs2 r) with
    | ja => .aufgehoben
    | nein => .nichtGegeben
    | offen => .offen

/-- Wendet die Strafaufhebung an. Beim erfüllten Tatbestand gilt sie wie festgestellt. Ist der Tatbestand offen und steht die Aufhebung fest, ist der Täter nach dieser Bestimmung so oder so
    nicht zu bestrafen: `strafaufgehoben` (feststehend schlägt offen); fehlender Tatbestand und gerichtliche Straflosigkeit bleiben, wie sie sind. -/
def Ergebnis.mitAufhebung (e : Ergebnis) (a : Strafaufhebung) : Ergebnis :=
  match e with
  | .strafbar v b t =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | .nichtGegeben => .strafbar v b t
    | .offen => .offen
  | .offen =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | _ => .offen
  | e => e

/-- Eine vollständige Reue nach Abs 1 (Beispiel). -/
def volleReue : Reue :=
  { freiwillig := .ja, taetigkeitAufgegeben := true, gegenstaendeBeseitigt := true, gefahrBeseitigt := true, schonVersucht := false,
    gefahrBestandNichtOderOhneZutun := false, ernstlichBemueht := .nein }

/-- **Satz (Abs 1, alle Ziffern):** Fehlt eine der drei Ziffern, ist nach Abs 1 nichts aufgehoben (und Abs 2 liegt nicht vor). -/
theorem reue_alle_ziffern :
    aufhebung .p232 volleReue = .aufgehoben ∧
    aufhebung .p232 { volleReue with taetigkeitAufgegeben := false } = .nichtGegeben ∧
    aufhebung .p232 { volleReue with gegenstaendeBeseitigt := false } = .nichtGegeben ∧
    aufhebung .p232 { volleReue with gefahrBeseitigt := false } = .nichtGegeben := by
  decide

/-- **Satz (RS0095679):** Wurde schon versucht, das Falschgeld in Verkehr zu bringen, ist Abs 1 nicht mehr zu erfüllen. -/
theorem reue_nach_versuch_nicht :
    aufhebung .p233 { volleReue with schonVersucht := true } = .nichtGegeben := by
  decide

/-- **Satz (Abs 2):** Bestand die Gefahr nicht oder wurde sie ohne Zutun beseitigt, genügt freiwilliges und ernstliches Bemühen in Unkenntnis; ohne Freiwilligkeit oder
    ohne ernstliches Bemühen nicht; offene Wertungen lassen es offen. -/
theorem reue_abs2 :
    aufhebung .p234 { volleReue with taetigkeitAufgegeben := false, gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .ja } = .aufgehoben ∧
    aufhebung .p234 { volleReue with taetigkeitAufgegeben := false, gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .nein } = .nichtGegeben ∧
    aufhebung .p234 { volleReue with taetigkeitAufgegeben := false, gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .offen } = .offen ∧
    aufhebung .p234 { volleReue with taetigkeitAufgegeben := false, gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := true, ernstlichBemueht := .ja, freiwillig := .nein } = .nichtGegeben ∧
    aufhebung .p234 { volleReue with taetigkeitAufgegeben := false, gefahrBeseitigt := false, gefahrBestandNichtOderOhneZutun := false, ernstlichBemueht := .ja } = .nichtGegeben := by
  decide

/-- **Satz (Freiwilligkeit):** Ist die Freiwilligkeit offen, ist die Strafaufhebung offen, auch wenn alle Ziffern erfüllt sind; ist sie verneint, ist nichts aufgehoben. -/
theorem reue_freiwilligkeit :
    aufhebung .p237 { volleReue with freiwillig := .offen } = .offen ∧
    aufhebung .p237 { volleReue with freiwillig := .nein } = .nichtGegeben := by
  decide

/-- **Satz (§§ 235, 236):** Für den Münzabfall und die Weitergabe nach gutgläubigem Empfang nennt § 240 keinen Aufhebungsgrund, auch bei vollständiger Reue; das heißt nicht,
    dass die Tat strafbar wäre. -/
theorem reue_nicht_fuer_235_236 :
    aufhebung .p235 volleReue = .nichtGegeben ∧ aufhebung .p236 volleReue = .nichtGegeben ∧
    aufhebung .p238 volleReue = .aufgehoben ∧ aufhebung .p239 volleReue = .aufgehoben := by
  decide

/-- **Beispiel:** Die Tätige Reue hebt eine erfüllte Geldfälschung nach § 232 auf; ohne Reue bleibt der Rahmen von einem bis zu zehn Jahren. -/
theorem reue_hebt_232_auf (l : Geldfaelschung.Lesart237) :
    (Ergebnis.aus (Geldfaelschung.beurteile l Geldfaelschung.vollerSachverhalt)).mitAufhebung (aufhebung .p232 volleReue) = .strafaufgehoben ∧
    (Ergebnis.aus (Geldfaelschung.beurteile l Geldfaelschung.vollerSachverhalt)).mitAufhebung (aufhebung .p232 { volleReue with gefahrBeseitigt := false }) =
      .strafbar 12 120 none := by
  cases l <;> decide

/-- **Satz:** Die Aufhebung ändert fehlenden Tatbestand und gerichtliche Straflosigkeit nicht; bei offenem Tatbestand entscheidet nur eine feststehende Aufhebung (feststehend schlägt offen). -/
theorem aufhebung_nur_bei_strafbar (a : Strafaufhebung) :
    Ergebnis.keinTatbestand.mitAufhebung a = .keinTatbestand ∧ Ergebnis.gerichtlichNichtStrafbar.mitAufhebung a = .gerichtlichNichtStrafbar ∧
    Ergebnis.offen.mitAufhebung .nichtGegeben = .offen ∧ Ergebnis.offen.mitAufhebung .offen = .offen ∧
    Ergebnis.offen.mitAufhebung .aufgehoben = .strafaufgehoben := by
  cases a <;> decide

/-- **Satz:** Eine offene Strafaufhebung macht ein erfülltes Delikt offen, nicht straffrei und nicht strafbar. -/
theorem offene_aufhebung_offen (v b : Nat) (t : Option Nat) : (Ergebnis.strafbar v b t).mitAufhebung .offen = .offen := rfl

/-- Befund (§ 17): § 238 Abs 1 (genau drei Jahre) ist noch ein Vergehen, ebenso Abs 2 und § 239. -/
theorem verbrechen_vergehen :
    (beurteile238 .amtlichesWertzeichen .nachmachen ja).deliktsart = some .vergehen ∧
    (beurteile238 .amtlichesWertzeichen .verwerten ja).deliktsart = some .vergehen ∧
    (beurteile239 .geld232 .sicherungsbestandteil .anfertigen ja).deliktsart = some .vergehen ∧
    (beurteile238 .amtlichesWertzeichen .nachmachen nein).deliktsart = none := by
  decide

/-- Befund: `Ergebnis.aus` übernimmt die Ergebnisse der Geldfälschung unverändert; `deliktsart` unterscheidet bei sechs Monaten bis fünf Jahren Verbrechen von Vergehen. -/
theorem aus_und_deliktsart :
    Ergebnis.aus .keinTatbestand = .keinTatbestand ∧
    Ergebnis.aus .offen = .offen ∧
    Ergebnis.aus (.strafbar 6 60 none) = .strafbar 6 60 none ∧
    (Ergebnis.strafbar 6 60 none).deliktsart = some .verbrechen ∧
    (Ergebnis.strafbar 0 36 none).deliktsart = some .vergehen ∧
    Ergebnis.gerichtlichNichtStrafbar.deliktsart = none := by
  decide

end AustrianLawLean.StGB.Wertzeichenfaelschung
