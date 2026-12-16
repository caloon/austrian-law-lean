import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Bundesheer: Beitrag zu militärischen Straftaten und Wehrmittelsabotage (§§ 259, 260 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 259 (`NOR12029808`), § 260 (`NOR12029809`).

Das Modul prüft zwei Tatbestände: die Bestimmung eines Soldaten zu einer militärstrafrechtlichen Handlung oder der Beitrag dazu durch einen Nichtsoldaten (§ 259) und die Lieferung oder Herstellung
von Wehrmitteln, Anlagen oder Werkstoffen entgegen einer übernommenen Verpflichtung (§ 260). „Tatbestand nicht erfüllt“ ist nie „straflos“, fehlende Eingaben ergeben `offen`. Die Subsidiarität des § 260
ist ein eigenes Ergebnis (`subsidiaer`), nicht Straflosigkeit.

Zitate:
* **§ 259 StGB:** „Wer, ohne Soldat zu sein, einen anderen bestimmt, eine ausschließlich im Militärstrafgesetz mit einer drei Jahre übersteigenden Freiheitsstrafe bedrohte Handlung oder eine der in den §§ 16, 19 und 21 des Militärstrafgesetzes mit Strafe bedrohten Handlungen auszuführen oder sonst zur Ausführung einer solchen Handlung beiträgt, ist mit Freiheitsstrafe bis zu zwei Jahren, wer die Tat aber mit Beziehung auf die im § 18 des Militärstrafgesetzes mit Strafe bedrohte Handlung begeht, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 260 StGB:** „Wer ein Wehrmittel oder eine Einrichtung oder Anlage, die ausschließlich oder vorwiegend der Landesverteidigung oder dem Schutz der Zivilbevölkerung gegen Kriegsgefahren dient, oder einen dafür bestimmten Werkstoff entgegen einer übernommenen Verpflichtung nicht oder fehlerhaft herstellt oder liefert und dadurch wissentlich die Landesverteidigung, die Schlagkraft des Bundesheeres oder eines Teiles des Bundesheeres oder den Schutz der Zivilbevölkerung gefährdet, ist, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 259 (0 Treffer), § 260 (1 Treffer); der Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Im Wortlaut:
* § 260, OGH **RS0118578** (`ECLI:AT:OGH0002:2004:RS0118578`, 11Os158/03; 2004-02-19): »In Art 12 Abs 2 lit b Eur Auslieferungsübk wird nicht eine erschöpfende Tatbeschreibung nach allen Einzelheiten verlangt, sondern nur die Anführung von Umständen, die die Tat derart bestimmen, dass sie einerseits die Beurteilung ermöglichen, ob sie sowohl nach dem Recht des ersuchenden wie nach dem des ersuchten Staates mit einer Freiheitsstrafe von mindestens einem Jahr oder einer schwereren Strafe bedroht ist (vgl Art 2 Abs 1 Eur Auslieferungsübk) und andererseits von jeder anderen unterschieden werden kann und hiedurch eine wiederholte Verfolgung oder Verurteilung wegen derselben Tat ausgeschlossen wird.« Einordnung: Gestrichen: Der Rechtssatz betrifft die Anforderungen an die Tatbeschreibung im Auslieferungsverfahren nach dem Europäischen Auslieferungsübereinkommen und hat mit § 260 StGB nichts zu tun.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **Handlung nach § 18 MilStG in § 259:** Der erste Teil nennt die ausschließlich im Militärstrafgesetz mit mehr als drei Jahren bedrohten Handlungen und die der §§ 16, 19 und 21 des Militärstrafgesetzes; der zweite Teil spricht von der Tat mit Beziehung auf die im § 18 des Militärstrafgesetzes bedrohte Handlung. Ob die Handlung nach § 18 zugleich unter den ersten Teil fallen muss, sagt der Wortlaut nicht; das Modell behandelt sie als eigene Bezugstat (Annahme).
* **„Soldat“ in § 259:** Der Wortlaut definiert den Soldaten nicht; das Modell führt es als Tatsache `soldat`.
* **Subsidiarität in § 260:** Die Tat wird nur bestraft, wenn sie nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist. Welche Bestimmung das ist und ob sie strenger ist, ist eine Wertung des Aufrufers (`strengereAndere`).

## Befunde

* **Strafrahmen (`p259_beispiele`, `p260_beispiele`):** § 259 bis zu zwei Jahre, bei Bezug auf § 18 MilStG sechs Monate bis fünf Jahre; § 260 sechs Monate bis fünf Jahre.
* **Nichtsoldat (`soldat_kein_p259`):** Ein Soldat erfüllt § 259 nicht (nicht straflos; das Militärstrafgesetz gilt für ihn selbst).
* **Subsidiarität (`subsidiaer_beispiele`):** Ist die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht, ist das Ergebnis `subsidiaer`, auch bei offenem Tatbestand; ist das offen, ist das Ergebnis offen.
* **Gefährdung und Wissentlichkeit (`wissentlich_noetig`):** Die Gefährdung muss eintreten und wissentlich herbeigeführt werden (zwei getrennte Wertungen); sonst kein Tatbestand.
* **Verbrechen und Vergehen (`verbrechen_vergehen`):** § 259 Grundfall Vergehen, mit Bezug auf § 18 MilStG und § 260 Verbrechen (Höchststrafe fünf Jahre).

**Annahmen:**
* Strafrahmen in ganzen Monaten; „bis zu zwei Jahren“ ohne Untergrenze heißt Untergrenze 0.
* Der Vorsatz (§ 7 Abs 1) ist eine Wertung; die Wissentlichkeit in § 260 ebenfalls.
* Dass eine Handlung ausschließlich im Militärstrafgesetz mit einer drei Jahre übersteigenden Freiheitsstrafe bedroht ist, ist eine Tatsache (`BezugsTat`); das Militärstrafgesetz selbst ist nicht modelliert.

## Nicht modelliert

* Das Militärstrafgesetz selbst; Konkurrenzen, Versuch, Beteiligung, Verjährung, Strafbemessung.
* Der Beitrag als Teilnahmeform nach § 12 (hier als Handlung des Nichtsoldaten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 259, 260 StGB (Beitrag zu militärischen Taten, Wehrmittelsabotage) | `p259_beispiele`, `p260_beispiele`, `subsidiaer_beispiele`

namespace AustrianLawLean.StGB.Bundesheer

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ und „subsidiär“ heißen nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten. -/
  | strafbar (vonMonate bisMonate : Nat)
  /-- Der Tatbestand ist erfüllt, aber eine andere Bestimmung mit strengerer Strafe geht vor (§ 260). -/
  | subsidiaer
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

/-- Die Handlung, auf die sich die Tat des Nichtsoldaten bezieht (§ 259). -/
inductive BezugsTat where
  /-- Eine ausschließlich im Militärstrafgesetz mit einer drei Jahre übersteigenden Freiheitsstrafe bedrohte Handlung. -/
  | ueberDreiJahre
  /-- Eine der in den §§ 16, 19 und 21 des Militärstrafgesetzes mit Strafe bedrohten Handlungen. -/
  | par16_19_21
  /-- Die im § 18 des Militärstrafgesetzes mit Strafe bedrohte Handlung. -/
  | par18
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 259. -/
structure Beitrag where
  /-- Der Täter ist Soldat. -/
  soldat : Bool
  /-- Der Täter bestimmt einen anderen zur Ausführung oder trägt sonst dazu bei. -/
  bestimmtOderBeitrag : Bool
  /-- Die Handlung, auf die sich die Tat bezieht. -/
  bezug : BezugsTat
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 259.

    @key p259/t1

    Zuerst die feststehenden Ausschlüsse (Soldat, kein Bestimmen oder Beitrag, andere Handlung), dann der Vorsatz. -/
def beurteile259 (s : Beitrag) : Ergebnis :=
  if s.soldat || !s.bestimmtOderBeitrag then .keinTatbestand
  else
    let (von, bis) := (match s.bezug with | .par18 => (6, 60) | _ => (0, 24))
    match s.bezug, s.vorsatz with
    | .andere, _ => .keinTatbestand
    | _, Wertung.ja => .strafbar von bis
    | _, Wertung.nein => .keinTatbestand
    | _, Wertung.offen => .offen

/-- Ein Sachverhalt, in dem alles feststeht. -/
def bt : Beitrag :=
  { soldat := false, bestimmtOderBeitrag := true, bezug := .ueberDreiJahre, vorsatz := .ja }

/-- Befund (§ 259): Rahmen und Ausschlüsse. -/
theorem p259_beispiele :
    beurteile259 bt = .strafbar 0 24 ∧
    beurteile259 { bt with bezug := .par16_19_21 } = .strafbar 0 24 ∧
    beurteile259 { bt with bezug := .par18 } = .strafbar 6 60 ∧
    beurteile259 { bt with bezug := .andere } = .keinTatbestand ∧
    beurteile259 { bt with bestimmtOderBeitrag := false } = .keinTatbestand ∧
    beurteile259 { bt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile259 { bt with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 259): Ein Soldat erfüllt die Norm nicht, auch bei offenem Vorsatz. -/
theorem soldat_kein_p259 :
    beurteile259 { bt with soldat := true } = .keinTatbestand ∧
    beurteile259 { bt with soldat := true, vorsatz := .offen } = .keinTatbestand ∧
    beurteile259 { bt with soldat := true, bezug := .par18 } = .keinTatbestand := by
  decide

/-- Der Sachverhalt zu § 260. -/
structure Wehrmittelsabotage where
  /-- Der Gegenstand (Wehrmittel, Einrichtung, Anlage oder Werkstoff) dient ausschließlich oder vorwiegend der Landesverteidigung oder dem Zivilschutz gegen Kriegsgefahren. -/
  dientLandesverteidigung : Bool
  /-- Der Täter hat eine Verpflichtung zur Herstellung oder Lieferung übernommen. -/
  verpflichtungUebernommen : Bool
  /-- Er stellt nicht oder fehlerhaft her oder liefert nicht oder fehlerhaft. -/
  nichtOderFehlerhaft : Bool
  /-- Die Landesverteidigung, die Schlagkraft des Bundesheeres oder eines Teiles davon oder der Schutz der Zivilbevölkerung wird gefährdet (Wertung). -/
  gefaehrdung : Wertung := .offen
  /-- Der Täter führt die Gefährdung wissentlich herbei (Wertung). -/
  wissentlich : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Wertung). -/
  strengereAndere : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 260.

    @key p260/t1

    Zuerst die feststehenden Ausschlüsse, dann Gefährdung und Wissentlichkeit nach Kleene. Ist die Tat nach einer anderen Bestimmung feststehend strenger bedroht, ist sie nach § 260 nicht zu bestrafen:
    das gilt auch bei offenem Tatbestand (feststehend schlägt offen); fehlt der Tatbestand feststehend, bleibt es kein Tatbestand. -/
def beurteile260 (s : Wehrmittelsabotage) : Ergebnis :=
  if s.dientLandesverteidigung && s.verpflichtungUebernommen && s.nichtOderFehlerhaft then
    match und s.gefaehrdung s.wissentlich with
    | Wertung.nein => .keinTatbestand
    | t =>
      match s.strengereAndere with
      | Wertung.ja => .subsidiaer
      | Wertung.nein => if t = Wertung.ja then .strafbar 6 60 else .offen
      | Wertung.offen => .offen
  else .keinTatbestand

/-- Ein Sachverhalt, in dem alles feststeht. -/
def ws : Wehrmittelsabotage :=
  { dientLandesverteidigung := true, verpflichtungUebernommen := true, nichtOderFehlerhaft := true, gefaehrdung := .ja, wissentlich := .ja, strengereAndere := .nein }

/-- Befund (§ 260): Rahmen und Ausschlüsse. -/
theorem p260_beispiele :
    beurteile260 ws = .strafbar 6 60 ∧
    beurteile260 { ws with dientLandesverteidigung := false } = .keinTatbestand ∧
    beurteile260 { ws with verpflichtungUebernommen := false } = .keinTatbestand ∧
    beurteile260 { ws with nichtOderFehlerhaft := false } = .keinTatbestand ∧
    beurteile260 { ws with dientLandesverteidigung := false, wissentlich := .offen } = .keinTatbestand := by
  decide

/-- Befund (§ 260): Die Gefährdung muss eintreten und wissentlich herbeigeführt werden; beides getrennt. -/
theorem wissentlich_noetig :
    beurteile260 { ws with wissentlich := .nein } = .keinTatbestand ∧
    beurteile260 { ws with wissentlich := .offen } = .offen ∧
    beurteile260 { ws with gefaehrdung := .nein } = .keinTatbestand ∧
    beurteile260 { ws with gefaehrdung := .offen } = .offen ∧
    beurteile260 { ws with wissentlich := .nein, strengereAndere := .ja } = .keinTatbestand ∧
    beurteile260 { ws with gefaehrdung := .nein, strengereAndere := .ja } = .keinTatbestand := by
  decide

/-- Befund (§ 260): Subsidiarität gegenüber einer Bestimmung mit strengerer Strafe; sie geht einem offenen Tatbestand vor. -/
theorem subsidiaer_beispiele :
    beurteile260 { ws with strengereAndere := .ja } = .subsidiaer ∧
    beurteile260 { ws with strengereAndere := .offen } = .offen ∧
    beurteile260 { ws with strengereAndere := .ja, wissentlich := .offen } = .subsidiaer ∧
    beurteile260 { ws with strengereAndere := .ja, gefaehrdung := .offen } = .subsidiaer ∧
    beurteile260 { ws with strengereAndere := .nein, wissentlich := .offen } = .offen := by
  decide

/-- **Satz:** Ohne Vorsatz oder wissentliche Gefährdung gibt es kein strafbares Ergebnis. -/
theorem ohne_vorsatz_nicht_strafbar :
    (∀ s : Beitrag, s.vorsatz = .nein → beurteile259 s = .keinTatbestand) ∧
    (∀ s : Wehrmittelsabotage, s.wissentlich = .nein → beurteile260 s = .keinTatbestand) := by
  refine ⟨?_, ?_⟩
  · intro s h
    unfold beurteile259
    cases s.bezug <;> simp [h]
  · intro s h
    unfold beurteile260
    cases s.gefaehrdung <;> simp [h, und]

/-- Befund (§ 17): § 259 im Grundfall ein Vergehen, mit Bezug auf § 18 MilStG ein Verbrechen; § 260 ein Verbrechen. -/
theorem verbrechen_vergehen :
    (beurteile259 bt).deliktsart = some .vergehen ∧
    (beurteile259 { bt with bezug := .par18 }).deliktsart = some .verbrechen ∧
    (beurteile260 ws).deliktsart = some .verbrechen ∧
    (beurteile260 { ws with strengereAndere := .ja }).deliktsart = none := by
  decide

end AustrianLawLean.StGB.Bundesheer
