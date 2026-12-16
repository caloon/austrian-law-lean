import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Landesverrat: Nachrichtendienst, Kriegsdienst für den Feind, Beweismittelfälschung (§§ 256 bis 258 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 256 (`NOR40236062`), § 257 (`NOR12029806`), § 258 (`NOR12029807`).

Das Modul prüft drei Tatbestände: den geheimen Nachrichtendienst zum Nachteil der Republik (§ 256), das Handeln für die feindlichen Streitkräfte in einem Krieg oder bewaffneten Konflikt
oder bei unmittelbar drohender Gefahr eines solchen (§ 257) und die landesverräterische Fälschung oder Vernichtung von Beweismitteln über Rechtsverhältnisse oder Tatsachen zwischen der Republik
(oder einem Bundesland) und einer fremden Macht (§ 258). „Tatbestand nicht erfüllt“ ist nie „straflos“, fehlende Eingaben ergeben `offen`. Die Staatsgeheimnisse stehen in `StGB.Staatsgeheimnisse`.

Zitate:
* **§ 256 StGB:** „Wer zum Nachteil der Republik Österreich einen geheimen Nachrichtendienst einrichtet oder betreibt oder einen solchen Nachrichtendienst wie immer unterstützt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 257 StGB:** Abs 1: „Ein Österreicher, der während eines Krieges oder eines bewaffneten Konfliktes, an denen die Republik Österreich beteiligt ist, in den Dienst der feindlichen Streitkräfte tritt oder gegen die Republik Österreich Waffen trägt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ Abs 2: „Ebenso ist zu bestrafen, wer während eines Krieges oder eines bewaffneten Konfliktes, an denen die Republik Österreich beteiligt ist, oder bei unmittelbar drohender Gefahr eines solchen Krieges oder bewaffneten Konfliktes den feindlichen Streitkräften einen Vorteil verschafft oder dem österreichischen Bundesheer einen Nachteil zufügt. Ausländer sind nach dieser Bestimmung nur zu bestrafen, wenn sie die Tat begehen, während sie sich im Inland befinden.“
* **§ 258 StGB:** Abs 1: „Wer“ Z 1: „über ein Rechtsverhältnis zwischen der Republik Österreich oder einem ihrer Bundesländer und einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung oder“ Z 2: „über eine Tatsache, die für die Beziehungen zwischen der Republik Österreich oder einem ihrer Bundesländer und einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung von Bedeutung ist, ein falsches Beweismittel herstellt oder ein echtes verfälscht, vernichtet, beschädigt oder beseitigt und dadurch die Interessen der Republik Österreich oder eines ihrer Bundesländer gefährdet, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ Abs 2: „Ebenso ist zu bestrafen, wer von einem solchen falschen oder verfälschten Beweismittel Gebrauch macht und dadurch die Interessen der Republik Österreich oder eines ihrer Bundesländer gefährdet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 256 (4 Treffer), § 257 (0), § 258 (2); alle gelesen. Nicht abgefragt: VwGH und VfGH. Im Wortlaut:
* § 256, OGH **RS0095683** (`ECLI:AT:OGH0002:1982:RS0095683`, 12Os118/82; 1982-10-14): »§ 256 setzt einen Verrat oder eine Preisgabe von Staatsgeheimnissen nicht voraus. Es genügt, daß die dem ausländischen Nachrichtendienst übermittelten Nachrichten konkrete und vitale Interessen Österreichs verletzen.« Einordnung: Modelliert: Der Verrat oder die Preisgabe von Staatsgeheimnissen ist nicht Voraussetzung (Feld `staatsgeheimnisVerraten` ohne Wirkung, `verrat_nicht_noetig`); der Nachteil ist eine Wertung des Aufrufers, die der Rechtssatz mit der Verletzung konkreter und vitaler Interessen beschreibt.
* § 256, OGH **RS0095684** (`ECLI:AT:OGH0002:1979:RS0095684`, 10Os199/78; 12Os118/82; 1982-10-14): »Zum Nachteil Österreichs: Zutreffende Rechtsbelehrung im Sinne Leukauf-Steininger (S 1070).« Einordnung: Gestrichen: Der Rechtssatz verweist nur auf eine Rechtsbelehrung in der Literatur und hat keinen eigenen Inhalt.
* § 256, OGH **RS0119234** (`ECLI:AT:OGH0002:2004:RS0119234`, 13Os28/04; 14Os81/08f; 14Os81/09g; 13Os135/09s; 14Os105/09m; 14Os31/10f; 12Os14/11t; 12Os30/11w; 11Os22/12p; 13Os12/12g; 15Os55/12w; 17Os15/12b; 12Os92/12i; 13Os64/12d; 14Os117/12f; 15Os106/13x; 14Os2/15y; 13Os34/16y (13Os35/16w); 11Os140/16x; 13Os132/17m; 13Os24/18f; 14Os45/18a; 13Os63/18s; 11Os101/18i; 14Os126/18p; 12Os12/19k; 13Os93/19d; 11Os128/20p; 13Os95/21a; 11Os111/21i; 13Os134/21m; 14Os11/22g; 13Os23/22i; 12Os119/22z; 11Os38/23g; 12Os140/23i; 15Os49/24f; 15Os36/24v; 11Os151/24a; 13Os26/25k; 15Os72/25i; 12Os109/25h; 14Os50/26y; 2026-07-28): »Die Bejahung oder Verneinung der Sachverhaltsgrundlagen des normativen Tatbestandsmerkmals "nationalsozialistisch" im Sinne des § 3g VerbotsG ist auf der Feststellungsebene angesiedelt und somit allein den Geschworenen zur Beantwortung vorbehalten. Eine Anfechtung mit Rechts- oder Subsumtionsrüge scheidet daher aus.« Einordnung: Gestrichen: Der Rechtssatz betrifft ein Tatbestandsmerkmal des § 3g VerbotsG und die Anfechtbarkeit der Feststellungen durch die Geschworenen, nicht § 256 StGB.
* § 256, OGH **RS0120002** (`ECLI:AT:OGH0002:2005:RS0120002`, 11Os18/05i; 15Os37/18g; 2018-05-23): »Eintätiges Zusammentreffen des § 156 StGB mit dem Vergehen der Beweismittelfälschung nach § 293 Abs 1 StGB ist möglich.« Einordnung: Gestrichen: Der Rechtssatz betrifft das Zusammentreffen von § 156 und § 293 und damit die Konkurrenz; Konkurrenzen sind nicht modelliert.
* § 258, OGH **RS0094378** (`ECLI:AT:OGH0002:1976:RS0094378`, 9Os132/75; 13Os56/81; 12Os101/84 (12Os102/84); 13Os182/85; 12Os28/87 (12Os29/87); 12Os75/92; 12Os128/92; 14Os51/95; 14Os2/01; 2001-05-08): »Beweismittel ist (außer Urkunden im Sinne des § 74 Z 7 StGB) alles, was dazu dienen kann, von der Wahrheit oder Unwahrheit einer Tatsache zu überzeugen; unbeglaubigte Fotokopien einer Urkunde fallen darunter.« Einordnung: Modelliert: Beweismittel ist alles, was dazu dienen kann, von der Wahrheit oder Unwahrheit einer Tatsache zu überzeugen; Urkunden im Sinne des § 74 Z 7 sind davon ausgenommen (Feld `urkunde`).
* § 258, OGH **RS0103936** (`ECLI:AT:AUSL000:1994:RS0103936`, 3StR341/94; 1994-10-12): »Verwertbarkeit eines nach einem Selbsttötungsversuch des Angeklagten bei diesem sichergestellten Abschiedsschreiben. Veröff: NStZ 1995,79« Einordnung: Gestrichen: Die Entscheidung stammt von einem deutschen Gericht und betrifft die Verwertbarkeit eines Abschiedsbriefs, nicht § 258 StGB.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **Strafrahmen von § 257 Abs 2:** Abs 2 sagt nur „Ebenso ist zu bestrafen“; das Modell nimmt den Rahmen von Abs 1 (ein bis zehn Jahre) an.
* **Reichweite von § 257 Abs 2 Satz 2:** Der Satz nennt Ausländer „nach dieser Bestimmung“; das Modell wendet ihn auf Abs 2 an. Abs 1 gilt ohnehin nur für Österreicher.
* **Verhältnis der Handlungen in § 257:** Abs 1 verlangt Krieg oder bewaffneten Konflikt unter Beteiligung der Republik; die bloße unmittelbar drohende Gefahr genügt nur in Abs 2. Das Modell prüft die Handlungen entsprechend getrennt.
* **Beweismittel und Urkunden (§ 258):** Die Rechtsprechung nimmt Urkunden im Sinne des § 74 Z 7 aus dem Begriff aus (RS0094378); das Modell folgt dem, ohne zu klären, ob für solche Urkunden eine andere Norm gilt.

## Befunde

* **Nachteil nicht Verrat (`verrat_nicht_noetig`):** Ob auch Staatsgeheimnisse verraten wurden, ändert das Ergebnis des § 256 nicht.
* **Strafrahmen (`p256_beispiele`, `p257_beispiele`, `p258_beispiele`):** § 256 sechs Monate bis fünf Jahre, § 257 ein bis zehn Jahre, § 258 sechs Monate bis fünf Jahre.
* **Ausländer nur im Inland (`auslaender_nur_im_inland`):** Bei § 257 Abs 2 ist ein Ausländer nur strafbar, wenn er die Tat im Inland begeht.
* **Österreicher bei Abs 1 (`abs1_nur_oesterreicher`):** Dienst bei den feindlichen Streitkräften oder Waffentragen gegen die Republik erfüllt § 257 Abs 1 nur bei einem Österreicher.
* **Drohende Gefahr nur bei Abs 2 (`drohende_gefahr_nur_abs2`):** Vorteil für den Feind oder Nachteil für das Bundesheer reicht bei unmittelbar drohender Gefahr, Dienst und Waffentragen nur im Krieg oder Konflikt.
* **Gefährdung der Interessen (`gefaehrdung_noetig`):** Ohne Gefährdung der Interessen der Republik oder eines Bundeslandes kein Tatbestand des § 258.
* **Verbrechen (`verbrechen`):** Alle drei Tatbestände sind Verbrechen (über drei Jahre Höchststrafe).

**Annahmen:**
* Strafrahmen in ganzen Monaten.
* Der Vorsatz (§ 7 Abs 1) ist eine Wertung.
* Dass der Nachrichtendienst geheim ist, ist ein Wahrheitswert; der Nachteil für die Republik eine Wertung.
* Die Beteiligung der Republik am Krieg oder bewaffneten Konflikt ist eine Tatsache (`Lage`).

## Nicht modelliert

* Konkurrenzen, Versuch, Beteiligung, Verjährung, Strafbemessung.
* Was feindliche Streitkräfte sind und wann ein bewaffneter Konflikt besteht; die Lage ist ein Eingabewert.
* Die Gerichtsbarkeit bei Auslandstaten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 256 bis 258 StGB (Nachrichtendienst, Feinddienst, Beweismittelfälschung), OGH RS0095683, RS0094378 | `p256_beispiele`, `p257_beispiele`, `p258_beispiele`, `verrat_nicht_noetig`

namespace AustrianLawLean.StGB.Landesverrat

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ heißt nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten. -/
  | strafbar (vonMonate bisMonate : Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-- Aus einer Wertung der Voraussetzungen und dem Rahmen das Ergebnis. -/
def Ergebnis.aus (w : Wertung) (von bis : Nat) : Ergebnis :=
  match w with
  | Wertung.ja => .strafbar von bis
  | Wertung.nein => .keinTatbestand
  | Wertung.offen => .offen

/-! ## § 256: geheimer Nachrichtendienst -/

/-- Der Sachverhalt zu § 256. Wertungen haben die Voreinstellung `offen`. -/
structure Nachrichtendienst where
  /-- Der Nachrichtendienst ist geheim. -/
  geheim : Bool
  /-- Der Täter richtet ihn ein, betreibt ihn oder unterstützt ihn wie immer. -/
  handlung : Bool
  /-- Es geschieht zum Nachteil der Republik Österreich (Wertung; RS0095683). -/
  nachteil : Wertung := .offen
  /-- Staatsgeheimnisse wurden verraten oder preisgegeben. Ohne Wirkung (`verrat_nicht_noetig`). -/
  staatsgeheimnisVerraten : Bool
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 256.

    @key p256/t1

    Zuerst die feststehenden Ausschlüsse (nicht geheim, keine Handlung), dann Nachteil und Vorsatz nach Kleene. -/
def beurteile256 (s : Nachrichtendienst) : Ergebnis :=
  if s.geheim && s.handlung then Ergebnis.aus (und s.nachteil s.vorsatz) 6 60 else .keinTatbestand

/-- Ein Sachverhalt, in dem alles feststeht. -/
def nd : Nachrichtendienst :=
  { geheim := true, handlung := true, nachteil := .ja, staatsgeheimnisVerraten := false, vorsatz := .ja }

/-- Befund (§ 256): Rahmen und Ausschlüsse. -/
theorem p256_beispiele :
    beurteile256 nd = .strafbar 6 60 ∧
    beurteile256 { nd with geheim := false } = .keinTatbestand ∧
    beurteile256 { nd with handlung := false } = .keinTatbestand ∧
    beurteile256 { nd with nachteil := .nein } = .keinTatbestand ∧
    beurteile256 { nd with nachteil := .offen } = .offen ∧
    beurteile256 { nd with vorsatz := .nein } = .keinTatbestand ∧
    beurteile256 { nd with vorsatz := .offen } = .offen ∧
    beurteile256 { nd with geheim := false, nachteil := .offen } = .keinTatbestand := by
  decide

/-- Befund (RS0095683, positives Beispiel): Die tatsächliche Lage entscheidet über den Nachteil, nicht der Verrat von Staatsgeheimnissen: ohne Nachteil kein Tatbestand auch bei Verrat, mit Nachteil strafbar auch ohne Verrat. -/
theorem verrat_beispiele :
    beurteile256 { nd with staatsgeheimnisVerraten := true, nachteil := .nein } = .keinTatbestand ∧
    beurteile256 { nd with staatsgeheimnisVerraten := false, nachteil := .ja } = .strafbar 6 60 ∧
    beurteile256 { nd with staatsgeheimnisVerraten := true, nachteil := .offen } = .offen := by
  decide

/-- **Satz (RS0095683):** Ob Staatsgeheimnisse verraten wurden, ändert das Ergebnis nicht. -/
theorem verrat_nicht_noetig (s : Nachrichtendienst) (b : Bool) :
    beurteile256 { s with staatsgeheimnisVerraten := b } = beurteile256 s := rfl

/-! ## § 257: Handeln für den Feind -/

/-- Die Lage. -/
inductive Lage where
  /-- Krieg oder bewaffneter Konflikt, an dem die Republik beteiligt ist. -/
  | krieg
  /-- Unmittelbar drohende Gefahr eines solchen Krieges oder Konflikts. -/
  | drohendeGefahr
  /-- Keine dieser Lagen. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Handlung. -/
inductive Handlung257 where
  /-- In den Dienst der feindlichen Streitkräfte treten (Abs 1). -/
  | inDenDienstTreten
  /-- Gegen die Republik Österreich Waffen tragen (Abs 1). -/
  | waffenTragen
  /-- Den feindlichen Streitkräften einen Vorteil verschaffen (Abs 2). -/
  | vorteilVerschaffen
  /-- Dem österreichischen Bundesheer einen Nachteil zufügen (Abs 2). -/
  | nachteilZufuegen
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 257. -/
structure Feinddienst where
  /-- Die Handlung. -/
  handlung : Handlung257
  /-- Die Lage. -/
  lage : Lage
  /-- Der Täter ist Österreicher. -/
  oesterreicher : Bool
  /-- Der Täter handelt im Inland. -/
  imInland : Bool
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Voraussetzungen der Abs 1 und Abs 2 ohne den Vorsatz; der Rahmen ist in beiden Fällen ein bis zehn Jahre. -/
def tatbestand257 (s : Feinddienst) : Bool :=
  match s.handlung with
  | .inDenDienstTreten | .waffenTragen => s.oesterreicher && decide (s.lage = .krieg)
  | .vorteilVerschaffen | .nachteilZufuegen =>
    decide (s.lage ≠ .keine) && (s.oesterreicher || s.imInland)

/-- Die Prüfung des § 257.

    @key p257/abs1, p257/abs2/satz1, p257/abs2/satz2

    Zuerst die feststehenden Ausschlüsse (Österreicher, Lage, Inland), dann der Vorsatz. -/
def beurteile257 (s : Feinddienst) : Ergebnis :=
  if tatbestand257 s then Ergebnis.aus s.vorsatz 12 120 else .keinTatbestand

/-- Ein Sachverhalt, in dem alles feststeht: Österreicher tritt im Krieg in den Dienst des Feindes. -/
def fd : Feinddienst :=
  { handlung := .inDenDienstTreten, lage := .krieg, oesterreicher := true, imInland := false, vorsatz := .ja }

/-- Befund (§ 257): Rahmen und Ausschlüsse. -/
theorem p257_beispiele :
    beurteile257 fd = .strafbar 12 120 ∧
    beurteile257 { fd with handlung := .waffenTragen } = .strafbar 12 120 ∧
    beurteile257 { fd with handlung := .vorteilVerschaffen } = .strafbar 12 120 ∧
    beurteile257 { fd with handlung := .nachteilZufuegen } = .strafbar 12 120 ∧
    beurteile257 { fd with vorsatz := .nein } = .keinTatbestand ∧
    beurteile257 { fd with vorsatz := .offen } = .offen ∧
    beurteile257 { fd with lage := .keine } = .keinTatbestand := by
  decide

/-- Befund (Abs 1): Dienst und Waffentragen nur bei einem Österreicher. -/
theorem abs1_nur_oesterreicher :
    beurteile257 { fd with oesterreicher := false, imInland := true } = .keinTatbestand ∧
    beurteile257 { fd with handlung := .waffenTragen, oesterreicher := false, imInland := true } = .keinTatbestand ∧
    beurteile257 { fd with oesterreicher := false, imInland := true, vorsatz := .offen } = .keinTatbestand := by
  decide

/-- Befund (Abs 2 Satz 2): Ein Ausländer ist nur strafbar, wenn er im Inland handelt. -/
theorem auslaender_nur_im_inland :
    beurteile257 { fd with handlung := .vorteilVerschaffen, oesterreicher := false, imInland := false } = .keinTatbestand ∧
    beurteile257 { fd with handlung := .nachteilZufuegen, oesterreicher := false, imInland := false } = .keinTatbestand ∧
    beurteile257 { fd with handlung := .vorteilVerschaffen, oesterreicher := false, imInland := true } = .strafbar 12 120 ∧
    beurteile257 { fd with handlung := .nachteilZufuegen, oesterreicher := true, imInland := false } = .strafbar 12 120 ∧
    beurteile257 { fd with handlung := .vorteilVerschaffen, oesterreicher := false, imInland := false, vorsatz := .offen } = .keinTatbestand := by
  decide

/-- Befund (Abs 1 und 2): Die unmittelbar drohende Gefahr genügt nur bei Vorteil und Nachteil, nicht bei Dienst und Waffentragen. -/
theorem drohende_gefahr_nur_abs2 :
    beurteile257 { fd with lage := .drohendeGefahr } = .keinTatbestand ∧
    beurteile257 { fd with handlung := .waffenTragen, lage := .drohendeGefahr } = .keinTatbestand ∧
    beurteile257 { fd with handlung := .vorteilVerschaffen, lage := .drohendeGefahr } = .strafbar 12 120 ∧
    beurteile257 { fd with handlung := .nachteilZufuegen, lage := .drohendeGefahr } = .strafbar 12 120 := by
  decide

/-! ## § 258: landesverräterische Fälschung und Vernichtung von Beweismitteln -/

/-- Worüber das Beweismittel etwas beweist. -/
inductive Bezug where
  /-- Ein Rechtsverhältnis zwischen der Republik oder einem Bundesland und einer fremden Macht oder Einrichtung (Z 1). -/
  | rechtsverhaeltnis
  /-- Eine Tatsache, die für diese Beziehungen von Bedeutung ist (Z 2). -/
  | tatsache
  /-- Ein anderer Gegenstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Handlung. -/
inductive Handlung258 where
  /-- Ein falsches Beweismittel herstellen (Abs 1). -/
  | herstellen
  /-- Ein echtes Beweismittel verfälschen, vernichten, beschädigen oder beseitigen (Abs 1). -/
  | echtesAntasten
  /-- Von einem falschen oder verfälschten Beweismittel Gebrauch machen (Abs 2). -/
  | gebrauchen
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 258. -/
structure Beweismittelfaelschung where
  /-- Die Handlung (Abs 1 herstellen oder antasten, Abs 2 gebrauchen). Ohne Wirkung auf das Ergebnis: Alle Handlungen haben dieselben Voraussetzungen und denselben Rahmen (`handlung258_ohne_wirkung`). -/
  handlung : Handlung258
  /-- Der Bezug. -/
  bezug : Bezug
  /-- Das Mittel ist eine Urkunde im Sinne des § 74 Z 7 und damit kein Beweismittel dieser Norm (RS0094378). -/
  urkunde : Bool
  /-- Die Interessen der Republik oder eines Bundeslandes werden gefährdet (Wertung). -/
  gefaehrdung : Wertung := .offen
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 258.

    @key p258/abs1/satz1, p258/abs1/z1, p258/abs1/z2, p258/abs1/s1, p258/abs2

    Zuerst die feststehenden Ausschlüsse (Urkunde, anderer Bezug), dann Gefährdung und Vorsatz nach Kleene. Der Bezug gilt für den Gebrauch (Abs 2, „ein solches“) ebenso. -/
def beurteile258 (s : Beweismittelfaelschung) : Ergebnis :=
  if !s.urkunde && decide (s.bezug ≠ .anderer) then Ergebnis.aus (und s.gefaehrdung s.vorsatz) 6 60 else .keinTatbestand

/-- Ein Sachverhalt, in dem alles feststeht. -/
def bm : Beweismittelfaelschung :=
  { handlung := .herstellen, bezug := .rechtsverhaeltnis, urkunde := false, gefaehrdung := .ja, vorsatz := .ja }

/-- Befund (§ 258): Rahmen und Ausschlüsse. -/
theorem p258_beispiele :
    beurteile258 bm = .strafbar 6 60 ∧
    beurteile258 { bm with handlung := .echtesAntasten, bezug := .tatsache } = .strafbar 6 60 ∧
    beurteile258 { bm with handlung := .gebrauchen } = .strafbar 6 60 ∧
    beurteile258 { bm with bezug := .anderer } = .keinTatbestand ∧
    beurteile258 { bm with urkunde := true } = .keinTatbestand ∧
    beurteile258 { bm with vorsatz := .nein } = .keinTatbestand ∧
    beurteile258 { bm with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Modellierung):** Die Handlung (Herstellen, Antasten, Gebrauchen) ändert das Ergebnis nicht; maßgebend sind Bezug, Urkundeneigenschaft, Gefährdung und Vorsatz. -/
theorem handlung258_ohne_wirkung (s : Beweismittelfaelschung) (h : Handlung258) :
    beurteile258 { s with handlung := h } = beurteile258 s := rfl

/-- Befund (Abs 1 und 2): Ohne Gefährdung der Interessen kein Tatbestand; bei offener Gefährdung offen. -/
theorem gefaehrdung_noetig :
    beurteile258 { bm with gefaehrdung := .nein } = .keinTatbestand ∧
    beurteile258 { bm with handlung := .gebrauchen, gefaehrdung := .nein } = .keinTatbestand ∧
    beurteile258 { bm with gefaehrdung := .offen } = .offen ∧
    beurteile258 { bm with gefaehrdung := .offen, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- **Satz:** Ohne Vorsatz kein Tatbestand in allen drei Normen. -/
theorem ohne_vorsatz_kein_tatbestand :
    (∀ s : Nachrichtendienst, s.vorsatz = .nein → beurteile256 s = .keinTatbestand) ∧
    (∀ s : Feinddienst, s.vorsatz = .nein → beurteile257 s = .keinTatbestand) ∧
    (∀ s : Beweismittelfaelschung, s.vorsatz = .nein → beurteile258 s = .keinTatbestand) := by
  refine ⟨?_, ?_, ?_⟩
  · intro s h
    unfold beurteile256
    cases s.nachteil <;> simp [h, und, Ergebnis.aus]
  · intro s h
    unfold beurteile257
    simp [h, Ergebnis.aus]
  · intro s h
    unfold beurteile258
    cases s.gefaehrdung <;> simp [h, und, Ergebnis.aus]

/-- Befund (§ 17): Alle drei Tatbestände sind Verbrechen (Höchststrafe über drei Jahre). -/
theorem verbrechen :
    (beurteile256 nd).deliktsart = some .verbrechen ∧
    (beurteile257 fd).deliktsart = some .verbrechen ∧
    (beurteile258 bm).deliktsart = some .verbrechen ∧
    (beurteile258 { bm with urkunde := true }).deliktsart = none := by
  decide

end AustrianLawLean.StGB.Landesverrat
