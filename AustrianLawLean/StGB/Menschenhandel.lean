import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Sklaverei, Menschenhandel und Inanspruchnahme von Dienstleistungen eines Opfers (§§ 104, 104a, 104b StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 104 (`NOR40105138`), § 104a (`NOR40281264`), § 104b (`NOR40281273`).

Die drei Paragraphen schützen die persönliche Freiheit. § 104 erfasst Sklaverei und sklavereiähnliche Lagen, § 104a die Vorstufe der Ausbeutung (Anwerben, Befördern, Weitergeben unter Einsatz
unlauterer Mittel oder gegenüber Minderjährigen, mit dem Vorsatz der Ausbeutung), § 104b die Abnehmer der ausgebeuteten Dienstleistung. Das Modell trennt den **Tatbestand** (Wertungen mit
der Voreinstellung `offen`, Kleene-Verknüpfung; die geschlossenen Kataloge der Abs 2 und 3 des § 104a als Listen von Einträgen, jeder mit einer eigenen Wertung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld,
Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.

Zitate:
* **§ 104 Abs 1 StGB:** „Wer Sklavenhandel treibt oder sonst einer anderen Person in Form von Sklaverei oder einer sklavereiähnlichen Lage die persönliche Freiheit entzieht, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 104 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer bewirkt, daß ein anderer versklavt oder in eine sklavereiähnliche Lage gebracht wird oder daß sich ein anderer in Sklaverei oder eine sklavereiähnliche Lage begibt.“
* **§ 104a Abs 1 StGB:** „Wer eine volljährige Person mit dem Vorsatz, dass sie ausgebeutet werde (Abs. 3), unter Einsatz unlauterer Mittel (Abs. 2) gegen diese Person anwirbt, beherbergt oder sonst aufnimmt, befördert oder einem anderen anbietet oder weitergibt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 104a Abs 2 StGB:** „Unlautere Mittel sind der Einsatz von Gewalt oder gefährlicher Drohung, die Täuschung über Tatsachen, die Ausnützung einer Autoritätsstellung, einer Zwangslage, einer Geisteskrankheit oder eines Zustands, der die Person wehrlos macht, die Einschüchterung und die Gewährung oder Annahme eines Vorteils für die Übergabe der Herrschaft über die Person.“
* **§ 104a Abs 3 StGB:** „Ausbeutung umfasst die sexuelle Ausbeutung, die Ausbeutung durch Entnahme eines Organs im Sinn des § 3 Z 6 OTPG, von Gewebe, Zellen, Blut oder Blutbestandteilen, die Ausbeutung der Arbeitskraft, die Ausbeutung zur Bettelei, die Ausbeutung zur Begehung mit Strafe bedrohter Handlungen, die Ausbeutung durch Zwangsheirat (§ 106a), die Ausbeutung durch Leihmutterschaft sowie die Ausbeutung durch eine rechtsmissbräuchliche Adoption.“
* **§ 104a Abs 4 StGB:** „Wer die Tat im Rahmen einer kriminellen Vereinigung, unter Anwendung schwerer Gewalt oder so begeht, dass durch die Tat das Leben der Person vorsätzlich oder grob fahrlässig (§ 6 Abs. 3) gefährdet wird oder die Tat einen besonders schweren Nachteil für die Person zur Folge hat, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 104a Abs 5 StGB:** „Mit Freiheitsstrafe von einem bis zu zehn Jahren ist auch zu bestrafen, wer eine minderjährige Person mit dem Vorsatz, dass sie ausgebeutet werde (Abs. 3), anwirbt, beherbergt oder sonst aufnimmt, befördert oder einem anderen anbietet oder weitergibt.“
* **§ 104b StGB:** „Wer eine Dienstleistung einer Person, die zur Erbringung solcher Dienstleistungen ausgebeutet wird, in Anspruch nimmt, und weiß, dass die Person ein Opfer von Menschenhandel (§ 104a) ist, ist, wenn die Tat nicht nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 104 (1 Treffer, gelesen, gestrichen), § 104a (7 Treffer, alle gelesen), § 104b (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 104a, OGH RS0129806** (`ECLI:AT:OGH0002:2014:RS0129806`, 11Os94/14d; 11Os99/14i; 14Os78/14y; 2014-12-16): »§ 104a StGB ist als Vorbereitungsdelikt (auch) zur gleichzeitig in Kraft getretenen Qualifikation des § 106 Abs 1 Z 3 StGB konzipiert und soll gezielt Verhaltensweisen im Vorfeld der eigentlichen Ausbeutung pönalisieren, und zwar unabhängig davon, ob es später zu der im Handlungszeitpunkt beabsichtigten Ausbeutung durch den Täter oder einen Dritten kommt.« Das trägt, dass der Tatbestand keine eingetretene Ausbeutung verlangt: Das Modell hat deshalb kein Feld dafür (keine Tautologie als Satz).
* **§ 104a, OGH RS0133772** (`ECLI:AT:OGH0002:2021:RS0133772`, 12Os85/21y; 2021-09-16): »wird der Grundtatbestand nach § 104a Abs 1 StGB als typische Begleittat konsumiert« Konkurrenz mit § 217 Abs 2, nicht modelliert.
* **§ 104a, OGH RS0129807** (`ECLI:AT:OGH0002:2014:RS0129807`, 11Os94/14d; 11Os99/14i; 15Os85/16p; 2016-10-12): »Zwischen § 104a Abs 1, Abs 4 erster Fall StGB und § 216 Abs 2, Abs 3 StGB besteht echte Konkurrenz.« Konkurrenz, nicht modelliert.
* **§ 104a, OGH RS0131008** (`ECLI:AT:OGH0002:2016:RS0131008`, 15Os85/16p; 2016-10-12): »wird die Strafbarkeit von Zuhälterei nach dieser Bestimmung nicht von 104a Abs 1 StGB konsumiert« Konkurrenz, nicht modelliert.
* **§ 104a, OGH RS0129805** (`ECLI:AT:OGH0002:2014:RS0129805`, 11Os94/14d; 11Os99/14i; 14Os78/14y; 2014-12-16): »weshalb echte Idealkonkurrenz vorliegt« Konkurrenz mit § 106 Abs 1 Z 3, nicht modelliert (siehe `StGB.SchwereNoetigung`).

Gestrichen: RS0092957 (zu § 104; der Rechtssatz betrifft die Begehungsformen des § 106 Abs 1 Z 1, nicht § 104), RS0116655 (zu § 104a; betrifft ein alternatives Mischdelikt am Beispiel des § 129 Z 1, nichts zu § 104a) und RS0091146 (zu § 104a; Spezialität von Blutschande und Nötigung zum Beischlaf) tragen nichts zu diesen Paragraphen bei.

## Spannungen

Keine belegt. Der Wortlaut des § 104a Abs 5 verlangt keine unlauteren Mittel gegenüber Minderjährigen; RS0129806 (Vorbereitungsdelikt) steht dazu nicht im Widerspruch.

## Befunde

* **Verbrechen (`rahmen_verbrechen`):** Alle Rahmen mit mehr als drei Jahren Höchststrafe (§ 104: 10 bis 20 Jahre; § 104a Abs 1: bis 5 Jahre; Abs 4 und 5: bis 10 Jahre) sind bei Vorsatz Verbrechen (§ 17 Abs 1); § 104b (bis 2 Jahre) ist ein Vergehen.
* **Minderjährige brauchen kein unlauteres Mittel (`minderjaehrig_ohne_mittel`):** Gegenüber einer minderjährigen Person ist der Tatbestand auch ohne unlautere Mittel erfüllt (Abs 5), mit dem höheren Rahmen von einem bis zu zehn Jahren; bei einer volljährigen Person fehlt dann der Tatbestand (`volljaehrig_ohne_mittel`).
* **Keine eingetretene Ausbeutung nötig (RS0129806):** Der Tatbestand verlangt nur den Vorsatz der Ausbeutung; das Modell hat bewusst kein Feld für die eingetretene Ausbeutung (ein Feld, das nichts bewirkt, wäre nur eine Tautologie).
* **Geschlossener Katalog mit Wertung je Eintrag (`ohne_katalog_kein_tatbestand`, `offener_katalogeintrag_offen`):** Unlautere Mittel und Ausbeutungsformen sind die der Abs 2 und 3; jeder Eintrag trägt eine eigene Wertung des Aufrufers. Ist kein Eintrag `ja` und einer `offen`, ist das Ergebnis `offen`; nur wenn der Aufrufer keinen Eintrag festgestellt hat (leere Liste) oder alle `nein` sind, fehlt der Tatbestand.
* **§ 104b ist subsidiär (`beurteile104b_ausgaenge`):** Ist die Tat nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht, ist § 104b nicht anzuwenden (`verdraengt`); das ist nie „straflos“.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Anwerben, Beherbergen, Ausbeutung, Zwangslage, Einschüchterung, schwere Gewalt, besonders schwerer Nachteil, Wissen um die Opfereigenschaft, „sklavereiähnliche Lage“), sind Wertungen des Aufrufers.
  „Minderjährig“ ist nach § 74 Abs 1 Z 3 StGB berechnet (wer das achtzehnte Lebensjahr noch nicht vollendet hat). Vorsatz (§ 7 Abs 1) steht als Wertung `vorsatz`. Die Mitgliedschaft in einer kriminellen Vereinigung
  (§ 278) ist eine Tatsache des Aufrufers. Die Lebensgefährdung „vorsätzlich oder grob fahrlässig (§ 6 Abs. 3)“ ist eine Wertung (nicht weiter zerlegt, siehe `StGB.FahrlaessigeToetung`).

## Nicht modelliert

* Konkurrenz mit anderen Delikten (RS0133772, RS0129807, RS0131008, RS0129805), Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung.
* Die Einzelfragen der Ausbeutungsformen (etwa Organentnahme im Sinn des § 3 Z 6 OTPG, Leihmutterschaft, rechtsmissbräuchliche Adoption): Der Katalog des Abs 3 ist als Liste von Einträgen mit Wertung abgebildet, was unter die einzelnen Formen fällt, entscheidet der Aufrufer.
* Sonstige Rechtsprechung zu § 104a, soweit sie nicht in den sieben gelesenen Rechtssätzen steht (nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104, 104a, 104b StGB, OGH RS0129806, RS0133772, RS0129807, RS0131008, RS0129805, RS0092957, RS0116655, RS0091146 | `rahmen_grenzen`, `rahmen_verbrechen`, `beurteile104_ausgaenge`, `ohne_vorsatz_kein_tatbestand104`, `beurteile104a_ausgaenge`, `minderjaehrig_ohne_mittel`

namespace AustrianLawLean.StGB.Menschenhandel

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung von § 104, § 104a oder § 104b. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen. -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob die Qualifikation gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  /-- § 104b: Die Tat ist nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht; § 104b tritt zurück. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- § 104 Abs 1 und 2: zehn bis zwanzig Jahre.
    @key p104/abs1 @key p104/abs2 -/
def rahmen104 : Strafrahmen := ⟨120, 240, none⟩

/-- § 104a Abs 1: sechs Monate bis fünf Jahre.
    @key p104a/abs1 -/
def rahmen104a : Strafrahmen := ⟨6, 60, none⟩

/-- § 104a Abs 4 und Abs 5: ein Jahr bis zehn Jahre.
    @key p104a/abs4 @key p104a/abs5 -/
def rahmen104aSchwer : Strafrahmen := ⟨12, 120, none⟩

/-- § 104b: bis zu zwei Jahren, keine Geldstrafe.
    @key p104b/t1 -/
def rahmen104b : Strafrahmen := ⟨0, 24, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Untergrenze und seine Obergrenze zu und weder einen Monat darunter noch einen darüber; Geldstrafe ist nirgends vorgesehen. -/
theorem rahmen_grenzen :
    rahmen104.zulaessig 120 = true ∧ rahmen104.zulaessig 119 = false ∧ rahmen104.zulaessig 240 = true ∧ rahmen104.zulaessig 241 = false ∧
    rahmen104a.zulaessig 6 = true ∧ rahmen104a.zulaessig 5 = false ∧ rahmen104a.zulaessig 60 = true ∧ rahmen104a.zulaessig 61 = false ∧
    rahmen104aSchwer.zulaessig 12 = true ∧ rahmen104aSchwer.zulaessig 11 = false ∧ rahmen104aSchwer.zulaessig 120 = true ∧ rahmen104aSchwer.zulaessig 121 = false ∧
    rahmen104b.zulaessig 0 = true ∧ rahmen104b.zulaessig 24 = true ∧ rahmen104b.zulaessig 25 = false ∧
    rahmen104.geldstrafeZulaessig 1 = false ∧ rahmen104a.geldstrafeZulaessig 1 = false ∧ rahmen104aSchwer.geldstrafeZulaessig 1 = false ∧
    rahmen104b.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen104b.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17 Abs 1):** Bei Vorsatz sind §§ 104 und 104a Verbrechen, § 104b ist ein Vergehen (bis zwei Jahre). -/
theorem rahmen_verbrechen :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen104) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen104a) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen104aSchwer) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen104b) = .vergehen := by
  decide

/-! ## § 104: Sklaverei -/

/-- Der Sachverhalt für § 104. -/
structure Sachverhalt104 where
  /-- Der Täter treibt Sklavenhandel (Abs 1; Wertung). -/
  sklavenhandel : Wertung := .offen
  /-- Der Täter entzieht einer anderen Person in Form von Sklaverei oder einer sklavereiähnlichen Lage die persönliche Freiheit (Abs 1; Wertung). -/
  freiheitsentzugSklaverei : Wertung := .offen
  /-- Der Täter bewirkt, dass ein anderer versklavt oder in eine sklavereiähnliche Lage gebracht wird oder dass sich ein anderer dorthin begibt (Abs 2; Wertung). -/
  bewirktSklaverei : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- § 104 Abs 1 oder Abs 2, vorsätzlich (Kleene-„oder“ der drei Handlungsarten, „und“ mit dem Vorsatz).
    @key p104/abs1 @key p104/abs2 -/
def tatbestand104 (s : Sachverhalt104) : Wertung :=
  und (oder (oder s.sklavenhandel s.freiheitsentzugSklaverei) s.bewirktSklaverei) s.vorsatz

/-- § 104: Kein Tatbestand bei feststehendem Mangel, offen bei offener Wertung, sonst zehn bis zwanzig Jahre.
    @key p104/abs1 @key p104/abs2 -/
def beurteile104 (s : Sachverhalt104) : Ergebnis :=
  match tatbestand104 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen104

/-- Ein Sachverhalt, in dem § 104 Abs 1 (Sklavenhandel) voll erfüllt ist (Beispiel). -/
def voll104 : Sachverhalt104 :=
  { sklavenhandel := .ja, freiheitsentzugSklaverei := .nein, bewirktSklaverei := .nein, vorsatz := .ja }

/-- Befund (§ 104, alle Ausgänge): Jede der drei Handlungsarten genügt; ohne jede Handlung oder ohne Vorsatz kein Tatbestand; offene Wertungen ergeben `offen`, ein verneinter Vorsatz schlägt eine offene Handlung. -/
theorem beurteile104_ausgaenge :
    beurteile104 voll104 = .strafbar rahmen104 ∧
    beurteile104 { voll104 with sklavenhandel := .nein, freiheitsentzugSklaverei := .ja } = .strafbar rahmen104 ∧
    beurteile104 { voll104 with sklavenhandel := .nein, bewirktSklaverei := .ja } = .strafbar rahmen104 ∧
    beurteile104 { voll104 with sklavenhandel := .nein } = .keinTatbestand ∧
    beurteile104 { voll104 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile104 { voll104 with vorsatz := .offen } = .offen ∧
    beurteile104 { voll104 with sklavenhandel := .offen } = .offen ∧
    beurteile104 { voll104 with sklavenhandel := .nein, freiheitsentzugSklaverei := .offen } = .offen ∧
    beurteile104 { voll104 with sklavenhandel := .offen, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- **Satz (nie ohne Vorsatz, § 104):** Ohne Vorsatz ist der Tatbestand nicht erfüllt, gleich wie die Handlungswertungen ausfallen. -/
theorem ohne_vorsatz_kein_tatbestand104 (s : Sachverhalt104) (h : s.vorsatz = .nein) : beurteile104 s = .keinTatbestand := by
  unfold beurteile104 tatbestand104
  cases s.sklavenhandel <;> cases s.freiheitsentzugSklaverei <;> cases s.bewirktSklaverei <;> simp [h, und, oder]

/-! ## § 104a: Menschenhandel -/

/-- Die unlauteren Mittel des § 104a Abs 2 (geschlossener Katalog). -/
inductive UnlauteresMittel where
  /-- Einsatz von Gewalt oder gefährlicher Drohung. -/
  | gewaltOderDrohung
  /-- Täuschung über Tatsachen. -/
  | taeuschung
  /-- Ausnützung einer Autoritätsstellung. -/
  | autoritaetsstellung
  /-- Ausnützung einer Zwangslage. -/
  | zwangslage
  /-- Ausnützung einer Geisteskrankheit. -/
  | geisteskrankheit
  /-- Ausnützung eines Zustands, der die Person wehrlos macht. -/
  | wehrlosigkeit
  /-- Einschüchterung. -/
  | einschuechterung
  /-- Gewährung oder Annahme eines Vorteils für die Übergabe der Herrschaft über die Person. -/
  | vorteilFuerUebergabe
  deriving DecidableEq, Repr

/-- Die Formen der Ausbeutung des § 104a Abs 3 (geschlossener Katalog). -/
inductive Ausbeutungsform where
  /-- Sexuelle Ausbeutung. -/
  | sexuell
  /-- Ausbeutung durch Entnahme eines Organs (§ 3 Z 6 OTPG), von Gewebe, Zellen, Blut oder Blutbestandteilen. -/
  | entnahme
  /-- Ausbeutung der Arbeitskraft. -/
  | arbeitskraft
  /-- Ausbeutung zur Bettelei. -/
  | bettelei
  /-- Ausbeutung zur Begehung mit Strafe bedrohter Handlungen. -/
  | straftaten
  /-- Ausbeutung durch Zwangsheirat (§ 106a). -/
  | zwangsheirat
  /-- Ausbeutung durch Leihmutterschaft. -/
  | leihmutterschaft
  /-- Ausbeutung durch eine rechtsmissbräuchliche Adoption. -/
  | adoption
  deriving DecidableEq, Repr

/-- Der Sachverhalt für § 104a. Wertungen haben die Voreinstellung `offen`, Tatsachen sind Pflichtfelder. -/
structure Sachverhalt104a where
  /-- Alter der Person in vollendeten Jahren (Tatsache); minderjährig ist, wer unter 18 ist (§ 74 Abs 1 Z 3 StGB). -/
  alterOpfer : Nat
  /-- Der Täter wirbt die Person an, beherbergt oder nimmt sie sonst auf, befördert sie oder bietet sie einem anderen an oder gibt sie weiter (Wertung). -/
  handlung : Wertung := .offen
  /-- Die Mittel des Katalogs von Abs 2, jedes mit der Wertung, ob es eingesetzt wurde (`ja`, `nein` oder `offen`). Die leere Liste heißt: Der Aufrufer hat kein Mittel festgestellt. -/
  mittel : List (UnlauteresMittel × Wertung)
  /-- Die Ausbeutungsformen des Katalogs von Abs 3, jede mit der Wertung, ob sie beabsichtigt ist. Die leere Liste heißt: Der Aufrufer hat keine festgestellt. -/
  geplanteAusbeutung : List (Ausbeutungsform × Wertung)
  /-- Der Täter handelt mit dem Vorsatz, dass die Person ausgebeutet werde (Wertung). -/
  ausbeutungsvorsatz : Wertung := .offen
  /-- Vorsatz hinsichtlich der übrigen Merkmale (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 4: im Rahmen einer kriminellen Vereinigung (Tatsache). -/
  krimVereinigung : Bool
  /-- Abs 4: unter Anwendung schwerer Gewalt (Wertung). -/
  schwereGewalt : Wertung := .offen
  /-- Abs 4: so, dass das Leben der Person vorsätzlich oder grob fahrlässig (§ 6 Abs 3) gefährdet wird (Wertung). -/
  lebensgefaehrdung : Wertung := .offen
  /-- Abs 4: Die Tat hat einen besonders schweren Nachteil für die Person zur Folge (Wertung). -/
  besondersSchwererNachteil : Wertung := .offen
  deriving Repr

/-- Die Person ist minderjährig: Sie hat das achtzehnte Lebensjahr noch nicht vollendet (§ 74 Abs 1 Z 3 StGB). -/
def minderjaehrig (s : Sachverhalt104a) : Bool := s.alterOpfer < 18

/-- Kleene-„oder“ über die Wertungen der Katalogeinträge: `ja`, wenn ein Eintrag `ja` ist, sonst `offen`, wenn einer `offen` ist, sonst `nein` (auch bei leerer Liste). -/
def irgendeins {α : Type} (l : List (α × Wertung)) : Wertung :=
  l.foldr (fun p acc => oder p.2 acc) .nein

/-- Abs 2: Es ist ein Mittel des Katalogs eingesetzt (Wertung über die Einträge).
    @key p104a/abs2 -/
def unlauteresMittelEingesetzt (s : Sachverhalt104a) : Wertung := irgendeins s.mittel

/-- Abs 3: Die beabsichtigte Ausbeutung fällt unter eine Form des Katalogs (Wertung über die Einträge).
    @key p104a/abs3 -/
def ausbeutungImKatalog (s : Sachverhalt104a) : Wertung := irgendeins s.geplanteAusbeutung

/-- Die gemeinsamen Merkmale: Handlung, Vorsatz der Ausbeutung (im Katalog des Abs 3) und Vorsatz (Kleene-„und“). -/
def grundmerkmale (s : Sachverhalt104a) : Wertung :=
  und (und s.handlung (und s.ausbeutungsvorsatz (ausbeutungImKatalog s))) s.vorsatz

/-- § 104a Abs 1 (volljährige Person) oder Abs 5 (minderjährige Person): Bei Volljährigen kommt der Einsatz unlauterer Mittel (Abs 2) hinzu, bei Minderjährigen nicht.
    @key p104a/abs1 @key p104a/abs5 -/
def tatbestand104a (s : Sachverhalt104a) : Wertung :=
  if minderjaehrig s then grundmerkmale s else und (grundmerkmale s) (unlauteresMittelEingesetzt s)

/-- Die Qualifikation des Abs 4 (Kleene-„oder“ der vier Umstände).
    @key p104a/abs4 -/
def qualifikation104a (s : Sachverhalt104a) : Wertung :=
  oder (oder (ofBool s.krimVereinigung) s.schwereGewalt) (oder s.lebensgefaehrdung s.besondersSchwererNachteil)

/-- § 104a: Der Tatbestand, dann der Rahmen: bei Minderjährigen ein bis zehn Jahre (Abs 5); bei Volljährigen sechs Monate bis fünf Jahre, bei Qualifikation (Abs 4) ein bis zehn Jahre, bei offener Qualifikation `rahmenOffen`.
    @key p104a/abs1 @key p104a/abs4 @key p104a/abs5 -/
def beurteile104a (s : Sachverhalt104a) : Ergebnis :=
  match tatbestand104a s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    if minderjaehrig s then .strafbar rahmen104aSchwer
    else
      match qualifikation104a s with
      | .ja => .strafbar rahmen104aSchwer
      | .nein => .strafbar rahmen104a
      | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 104a Abs 1 voll erfüllt ist: Volljährige, Täuschung, Ausbeutung der Arbeitskraft beabsichtigt, keine Qualifikation (Beispiel). -/
def voll104a : Sachverhalt104a :=
  { alterOpfer := 18, handlung := .ja, mittel := [(.taeuschung, .ja)], geplanteAusbeutung := [(.arbeitskraft, .ja)], ausbeutungsvorsatz := .ja,
    vorsatz := .ja, krimVereinigung := false, schwereGewalt := .nein, lebensgefaehrdung := .nein,
    besondersSchwererNachteil := .nein }

/-- Das Beispiel `voll104a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll104a_entschieden :
    voll104a.handlung ≠ .offen ∧ voll104a.ausbeutungsvorsatz ≠ .offen ∧ voll104a.vorsatz ≠ .offen ∧ voll104a.schwereGewalt ≠ .offen ∧ voll104a.lebensgefaehrdung ≠ .offen ∧ voll104a.besondersSchwererNachteil ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll104a` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll104a_beispieldaten :
    voll104a.alterOpfer = 18 ∧ voll104a.mittel = [(.taeuschung, .ja)] ∧ voll104a.geplanteAusbeutung = [(.arbeitskraft, .ja)] :=
  ⟨rfl, rfl, rfl⟩

/-- Befund (§ 104a, alle Ausgänge): Abs 1: sechs Monate bis fünf Jahre; jede der vier Qualifikationen (Abs 4): ein bis zehn Jahre; offene Qualifikation: `rahmenOffen`; minderjährig (Abs 5): ein bis zehn Jahre;
    ohne Handlung, ohne Ausbeutungsvorsatz oder ohne Vorsatz: kein Tatbestand; offene Wertung: `offen`. -/
theorem beurteile104a_ausgaenge :
    beurteile104a voll104a = .strafbar rahmen104a ∧
    beurteile104a { voll104a with krimVereinigung := true } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with schwereGewalt := .ja } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with lebensgefaehrdung := .ja } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with besondersSchwererNachteil := .ja } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with schwereGewalt := .offen } = .rahmenOffen ∧
    beurteile104a { voll104a with schwereGewalt := .offen, krimVereinigung := true } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with alterOpfer := 17, mittel := [] } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with handlung := .nein } = .keinTatbestand ∧
    beurteile104a { voll104a with ausbeutungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile104a { voll104a with vorsatz := .nein } = .keinTatbestand ∧
    beurteile104a { voll104a with handlung := .offen } = .offen ∧
    beurteile104a { voll104a with ausbeutungsvorsatz := .offen } = .offen ∧
    beurteile104a { voll104a with vorsatz := .offen } = .offen ∧
    beurteile104a { voll104a with handlung := .offen, vorsatz := .nein } = .keinTatbestand ∧
    beurteile104a { voll104a with mittel := [(.taeuschung, .offen)] } = .offen ∧
    beurteile104a { voll104a with mittel := [(.taeuschung, .nein), (.zwangslage, .offen)] } = .offen ∧
    beurteile104a { voll104a with mittel := [(.taeuschung, .offen), (.zwangslage, .ja)] } = .strafbar rahmen104a ∧
    beurteile104a { voll104a with geplanteAusbeutung := [(.arbeitskraft, .offen)] } = .offen ∧
    beurteile104a { voll104a with mittel := [(.taeuschung, .nein)] } = .keinTatbestand := by
  decide

/-- **Satz (Altersgrenze beidseitig, Abs 1 gegen Abs 5):** Ohne unlautere Mittel ist die Tat bei einer 17-Jährigen erfüllt (Abs 5), bei einer 18-Jährigen nicht. -/
theorem minderjaehrig_ohne_mittel :
    beurteile104a { voll104a with alterOpfer := 17, mittel := [] } = .strafbar rahmen104aSchwer ∧
    beurteile104a { voll104a with alterOpfer := 18, mittel := [] } = .keinTatbestand := by
  decide

/-- **Satz (Volljährige brauchen unlautere Mittel):** Hat der Aufrufer kein Mittel des Katalogs festgestellt (kein Eintrag `ja` oder `offen`, etwa die leere Liste), ist die Tat gegenüber einer volljährigen Person nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem volljaehrig_ohne_mittel (s : Sachverhalt104a) (ha : minderjaehrig s = false) (hm : unlauteresMittelEingesetzt s = .nein) :
    beurteile104a s = .keinTatbestand := by
  unfold beurteile104a tatbestand104a
  cases hg : grundmerkmale s <;> simp [ha, hm, und]

/-- **Satz (geschlossener Katalog der Ausbeutung):** Hat der Aufrufer keine Form des Abs 3 festgestellt (leere Liste), ist der Tatbestand nicht erfüllt. -/
theorem ohne_katalog_kein_tatbestand (s : Sachverhalt104a) (h : s.geplanteAusbeutung = []) :
    beurteile104a s = .keinTatbestand := by
  unfold beurteile104a tatbestand104a grundmerkmale
  cases hm : minderjaehrig s <;> cases s.handlung <;> cases s.ausbeutungsvorsatz <;> cases s.vorsatz <;> cases unlauteresMittelEingesetzt s <;>
    simp [ausbeutungImKatalog, irgendeins, h, und]

/-- **Satz (Katalogeintrag offen):** Ist bei einer volljährigen Person der einzige Mittel-Eintrag `offen` und sind die übrigen Merkmale `ja`, ist das Ergebnis `offen`, nicht `keinTatbestand`. -/
theorem offener_katalogeintrag_offen :
    beurteile104a { voll104a with mittel := [(.gewaltOderDrohung, .offen)] } = .offen := by
  decide

/-- **Satz (offen bleibt offen):** Ist der Tatbestand offen, ist das Ergebnis `offen`, nie ein Rahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen104a (s : Sachverhalt104a) (h : tatbestand104a s = .offen) : beurteile104a s = .offen := by
  unfold beurteile104a
  rw [h]

/-! ## § 104b: Inanspruchnahme von Dienstleistungen eines Opfers von Menschenhandel -/

/-- Der Sachverhalt für § 104b. -/
structure Sachverhalt104b where
  /-- Der Täter nimmt eine Dienstleistung in Anspruch (Wertung). -/
  inanspruchnahme : Wertung := .offen
  /-- Die Person wird zur Erbringung solcher Dienstleistungen ausgebeutet (Wertung). -/
  ausgebeutetZurDienstleistung : Wertung := .offen
  /-- Der Täter weiß, dass die Person ein Opfer von Menschenhandel (§ 104a) ist (Wertung; Wissen, nicht bloß Für-möglich-Halten nach dem Wortlaut „weiß“). -/
  weissOpfer : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht (Wertung). -/
  andereBestimmungGleichOderStrenger : Wertung := .offen
  deriving Repr

/-- § 104b: Inanspruchnahme der Dienstleistung einer ausgebeuteten Person mit dem Wissen um die Opfereigenschaft (Kleene-„und“).
    @key p104b/t1 -/
def tatbestand104b (s : Sachverhalt104b) : Wertung :=
  und (und s.inanspruchnahme s.ausgebeutetZurDienstleistung) s.weissOpfer

/-- § 104b: Kein Tatbestand, offen oder, bei erfülltem Tatbestand, verdrängt (andere Bestimmung gleich oder strenger), strafbar (nein) oder `rahmenOffen` (Subsidiaritätsfrage offen); der Rahmen ist bis zu zwei Jahren.
    @key p104b/t1 -/
def beurteile104b (s : Sachverhalt104b) : Ergebnis :=
  match tatbestand104b s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match s.andereBestimmungGleichOderStrenger with
    | .ja => .verdraengt
    | .nein => .strafbar rahmen104b
    | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 104b voll erfüllt ist (Beispiel). -/
def voll104b : Sachverhalt104b :=
  { inanspruchnahme := .ja, ausgebeutetZurDienstleistung := .ja, weissOpfer := .ja, andereBestimmungGleichOderStrenger := .nein }

/-- Befund (§ 104b, alle Ausgänge): Voller Sachverhalt: bis zwei Jahre; strengere oder gleich strenge andere Bestimmung: verdrängt; offene Subsidiarität: `rahmenOffen`; fehlendes Wissen: kein Tatbestand;
    offenes Wissen: `offen`. -/
theorem beurteile104b_ausgaenge :
    beurteile104b voll104b = .strafbar rahmen104b ∧
    beurteile104b { voll104b with andereBestimmungGleichOderStrenger := .ja } = .verdraengt ∧
    beurteile104b { voll104b with andereBestimmungGleichOderStrenger := .offen } = .rahmenOffen ∧
    beurteile104b { voll104b with weissOpfer := .nein } = .keinTatbestand ∧
    beurteile104b { voll104b with inanspruchnahme := .nein } = .keinTatbestand ∧
    beurteile104b { voll104b with ausgebeutetZurDienstleistung := .nein } = .keinTatbestand ∧
    beurteile104b { voll104b with weissOpfer := .offen } = .offen ∧
    beurteile104b { voll104b with inanspruchnahme := .offen } = .offen ∧
    beurteile104b { voll104b with ausgebeutetZurDienstleistung := .offen } = .offen ∧
    beurteile104b { voll104b with weissOpfer := .nein, andereBestimmungGleichOderStrenger := .ja } = .keinTatbestand := by
  decide

/-- **Satz (Subsidiarität ist nie „straflos“):** Ist der Tatbestand erfüllt und die andere Bestimmung gleich oder strenger, ist das Ergebnis `verdraengt`, nie `keinTatbestand`. -/
theorem subsidiaer_ist_verdraengt (s : Sachverhalt104b) (ht : tatbestand104b s = .ja) (ha : s.andereBestimmungGleichOderStrenger = .ja) :
    beurteile104b s = .verdraengt := by
  unfold beurteile104b
  rw [ht, ha]

end AustrianLawLean.StGB.Menschenhandel
