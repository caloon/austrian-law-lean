import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Musterverfahren bei einer erheblichen Anzahl gleichartiger Beschwerden (§ 86a VfGG)

@@EIN
Das Modul erfasst den Beschluss, dass eine erhebliche Anzahl gleichartiger Beschwerden anhängig ist oder zu erwarten ist (Abs 1), seinen Inhalt, die Kundmachung (Abs 2: Bundeskanzler oder Landeshauptmann, wenn die Rechtsvorschriften zumindest auch Gesetze oder Staatsverträge sind, sonst die
oberste Behörde) und die Wirkungen vom Ablauf des Tages der Kundmachung bis zum Ablauf des Tages der Kundmachung der Rechtssätze des Erkenntnisses (Abs 3 und 4): die Schranke für Handlungen und Entscheidungen, die vom Erkenntnis nicht beeinflusst werden können oder keinen Aufschub gestatten, und die Unterbrechung der Beschwerdefrist,
die danach neu zu laufen beginnt. Die Bausteine stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`; die Beschwerdefrist selbst (sechs Wochen nach § 82 Abs 1 VfGG, anderes Paket) ist ein Parameter.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 86a (`NOR40147874`).



Zitate:
* **§ 86a VfGG:**
  * § 86a Abs 1 Satz 1: „Ist beim Verfassungsgerichtshof eine erhebliche Anzahl von Verfahren über Beschwerden anhängig, in denen gleichartige Rechtsfragen zu lösen sind, oder besteht Grund zur Annahme, dass eine erhebliche Anzahl solcher Beschwerden eingebracht werden wird, so kann der Verfassungsgerichtshof dies mit Beschluss aussprechen.“
  * § 86a Abs 1 Satz 2: „Ein solcher Beschluss hat zu enthalten:“
  * § 86a Abs 1 Z 1: „die in diesen Verfahren anzuwendenden Rechtsvorschriften;“
  * § 86a Abs 1 Z 2: „die auf Grund dieser Rechtsvorschriften zu lösenden Rechtsfragen;“
  * § 86a Abs 1 Z 3: „die Angabe, welche der Beschwerden der Verfassungsgerichtshof behandeln wird.“
  * § 86a Abs 2: „Beschlüsse gemäß Abs. 1 verpflichten, soweit es sich bei den darin genannten Rechtsvorschriften zumindest auch um Gesetze, politische, gesetzändernde oder gesetzesergänzende Staatsverträge oder Staatsverträge, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, handelt, den Bundeskanzler oder den zuständigen Landeshauptmann, ansonsten die zuständige oberste Behörde des Bundes oder des Landes zu ihrer unverzüglichen Kundmachung.“
  * § 86a Abs 3 Satz 1: „Mit Ablauf des Tages der Kundmachung des Beschlusses gemäß Abs. 1 treten folgende Wirkungen ein:“
  * § 86a Abs 3 Z 1 Satz 1: „in Rechtssachen, in denen ein Verwaltungsgericht die im Beschluss genannten Rechtsvorschriften anzuwenden und eine darin genannte Rechtsfrage zu beurteilen hat:“
  * § 86a Abs 3 Z 1 lit a: „Es dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 86a Abs 3 Z 1 lit b: „Die Beschwerdefrist beginnt nicht zu laufen; eine laufende Beschwerdefrist wird unterbrochen.“
  * § 86a Abs 3 Z 2: „in allen beim Verfassungsgerichtshof anhängigen Verfahren gemäß Abs. 1, die im Beschluss gemäß Abs. 1 nicht genannt sind: Es dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 86a Abs 4 Satz 1: „In seinem Erkenntnis fasst der Verfassungsgerichtshof seine Rechtsanschauung in einem oder mehreren Rechtssätzen zusammen, die nach Maßgabe des Abs. 2 unverzüglich kundzumachen sind.“
  * § 86a Abs 4 Satz 2: „Mit Ablauf des Tages der Kundmachung beginnt eine unterbrochene Beschwerdefrist neu zu laufen und enden die sonstigen Wirkungen des Abs. 3.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): § 86a VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §86a“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 86a Abs 3 Satz 1: „Mit Ablauf des Tages der Kundmachung … treten … Wirkungen ein“: Das Modell lässt die Wirkung am Tag nach der Kundmachung beginnen (am Tag der Kundmachung selbst noch nicht) und am Tag der Kundmachung des Erkenntnisses enden (an diesem Tag noch wirksam, am Tag danach nicht mehr).
* § 86a Abs 3 Z 1 lit b unterscheidet „beginnt nicht zu laufen“ (die Beschwerdefrist beginnt erst nach der Kundmachung) und „eine laufende Beschwerdefrist wird unterbrochen“. § 86a Abs 4 Satz 2 lässt nur „eine unterbrochene Beschwerdefrist“ neu laufen. Für eine Frist, die nicht zu laufen begonnen hat, sagt der Text nicht, wann sie beginnt (`Fristlauf.offen`).
* § 86a Abs 4 Satz 2: „neu zu laufen“ rechnet das Modell als volle neue Frist ab dem Tag der Kundmachung der Rechtssätze (nach § 125 Abs 2 ZPO am gleich benannten Wochentag, ein freies Ende nach § 126 Abs 2 ZPO). Ob die schon verstrichene Zeit angerechnet wird, sagt der Text nicht; „neu“ spricht dagegen.
* § 86a Abs 3 Z 2 betrifft „in allen beim Verfassungsgerichtshof anhängigen Verfahren gemäß Abs. 1, die im Beschluss gemäß Abs. 1 nicht genannt sind“; für im Beschluss genannte, vom Gerichtshof behandelte Beschwerden sagt der Absatz nichts.
* § 86a Abs 1 Satz 1 sagt „kann … aussprechen“: Ob der Gerichtshof den Beschluss fasst, steht in seinem Ermessen; das Modell sagt nur, ob die Voraussetzung vorliegt (`verfahrensbeschlussMoeglich`).

## Befunde

* **Voraussetzung (`verfahrensbeschlussMoeglich`):** eine erhebliche Anzahl gleichartiger Verfahren ist anhängig oder es besteht Grund zur Annahme, dass sie eingebracht werden; beides sind Wertungen, eine reicht (`ja`), sind beide `nein`, ist es `nein`.
* **Inhalt (`beschlussInhalt`):** die anzuwendenden Rechtsvorschriften, die Rechtsfragen und die Angabe, welche Beschwerden der Gerichtshof behandeln wird; fehlt eines, ist der Beschluss mangelhaft.
* **Kundmachung (`kundmachungspflichtiger`):** Bundeskanzler beziehungsweise Landeshauptmann, wenn die Rechtsvorschriften zumindest auch Gesetze oder Staatsverträge sind; sonst die oberste Behörde.
* **Wirkung (`wirksam`, `handlungsschranke`):** vom Tag nach der Kundmachung bis zum Tag der Kundmachung der Rechtssätze einschließlich.
* **Beschwerdefrist (`fristlauf`):** laufende wird unterbrochen, noch nicht begonnene beginnt nicht; nach der Kundmachung der Rechtssätze läuft die unterbrochene Frist neu (volle Frist ab diesem Tag).

**Annahmen:**

* Zeiten sind ganze Tage; der Tag der Zustellung ist der Beginn der Beschwerdefrist (§ 82 Abs 1 Satz 2 VfGG); `fristlauf` setzt voraus, dass `heute` nicht vor der Zustellung liegt (sonst `nochNichtZugestellt`).
* Die Beschwerdefrist (`beschwerdefristWochen`) liefert der Aufrufer (sechs Wochen nach § 82 Abs 1 VfGG).

## Mutationstest

`tools/mutiere.py`: 47 Mutanten, 43 gültig, 41 getötet, 2 überlebt, 4 ungültig. Sätze ohne brechenden Mutanten: keine. Die zwei Überlebenden tauschen die Argumente von `Wertung.oder` (in `verfahrensbeschlussMoeglich` und `handlungsschranke`): kommutativ, gleichwertig.

## Nicht modelliert

* keine: alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VfGG.MusterverfahrenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Pflichtlage wochenfristEnde)

/-! ## Der Beschluss (Abs 1 und 2) -/

/-- **§ 86a Abs 1 Satz 1:** Ist beim Verfassungsgerichtshof eine erhebliche Anzahl von Verfahren über Beschwerden anhängig, in denen gleichartige Rechtsfragen zu lösen sind, oder besteht Grund zur Annahme, dass eine erhebliche Anzahl solcher Beschwerden eingebracht werden wird,
kann der Gerichtshof dies mit Beschluss aussprechen. Die Voraussetzung: eine der beiden Wertungen genügt.
@key p86a/abs1/satz1 -/
def verfahrensbeschlussMoeglich (erheblicheAnzahlAnhaengig grundZurAnnahmeErheblicherAnzahl : Wertung) : Wertung :=
  Wertung.oder erheblicheAnzahlAnhaengig grundZurAnnahmeErheblicherAnzahl

/-- **§ 86a Abs 1 Satz 2 und Z 1 bis 3:** Ein solcher Beschluss hat zu enthalten die anzuwendenden Rechtsvorschriften (Z 1), die zu lösenden Rechtsfragen (Z 2) und die Angabe, welche der Beschwerden der Gerichtshof behandeln wird (Z 3): erfüllt, wenn alle drei vorhanden sind.
@key p86a/abs1/satz2
@key p86a/abs1/z1
@key p86a/abs1/z2
@key p86a/abs1/z3 -/
def beschlussInhalt (rechtsvorschriften rechtsfragen behandelteBeschwerden : Bool) : Pflichtlage :=
  if rechtsvorschriften && rechtsfragen && behandelteBeschwerden then .erfuellt else .verletzt

/-- Bund oder Land. -/
inductive Ebene where
  /-- Bundesrecht. -/
  | bund
  /-- Landesrecht. -/
  | land
  deriving DecidableEq, Repr

/-- Wer zur Kundmachung verpflichtet ist. -/
inductive Kundmachungspflichtiger where
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Der zuständige Landeshauptmann. -/
  | landeshauptmann
  /-- Die zuständige oberste Behörde des Bundes. -/
  | obersteBehoerdeDesBundes
  /-- Die zuständige oberste Behörde des Landes. -/
  | obersteBehoerdeDesLandes
  deriving DecidableEq, Repr

/-- **§ 86a Abs 2:** Beschlüsse gemäß Abs 1 verpflichten, soweit es sich bei den darin genannten Rechtsvorschriften zumindest auch um Gesetze, politische, gesetzändernde oder gesetzesergänzende Staatsverträge oder Staatsverträge, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden,
handelt, den Bundeskanzler oder den zuständigen Landeshauptmann, ansonsten die zuständige oberste Behörde des Bundes oder des Landes zur unverzüglichen Kundmachung.
@key p86a/abs2 -/
def kundmachungspflichtiger (e : Ebene) (zumindestAuchGesetzOderStaatsvertrag : Bool) : Kundmachungspflichtiger :=
  match e, zumindestAuchGesetzOderStaatsvertrag with
  | .bund, true => .bundeskanzler
  | .land, true => .landeshauptmann
  | .bund, false => .obersteBehoerdeDesBundes
  | .land, false => .obersteBehoerdeDesLandes

/-! ## Wirkungen (Abs 3 und 4) -/

/-- Ob die Wirkungen des Beschlusses an einem Tag bestehen: ab dem Tag nach der Kundmachung des Beschlusses (`beschlussKundmachung`) bis zum Tag der Kundmachung der Rechtssätze des Erkenntnisses einschließlich (`erkenntnisKundmachung`); ohne Kundmachung des Erkenntnisses unbegrenzt. -/
def wirksam (beschlussKundmachung : Tag) (erkenntnisKundmachung : Option Tag) (heute : Tag) : Bool :=
  decide (beschlussKundmachung < heute) &&
    match erkenntnisKundmachung with
    | none => true
    | some e => decide (heute ≤ e)

/-- In welchem Verfahren die Schranke gilt. -/
inductive Verfahren where
  /-- Eine Rechtssache, in der ein Verwaltungsgericht die im Beschluss genannten Rechtsvorschriften anzuwenden und eine darin genannte Rechtsfrage zu beurteilen hat (Z 1). -/
  | verwaltungsgerichtBetroffen
  /-- Ein beim Verfassungsgerichtshof anhängiges Verfahren gemäß Abs 1, das im Beschluss nicht genannt ist (Z 2). -/
  | verfassungsgerichtshofNichtGenannt
  /-- Jedes andere Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Schranke für Handlungen und Entscheidungen. -/
inductive Schranke where
  /-- Keine Schranke (die Wirkungen bestehen nicht). -/
  | keine
  /-- Die Handlung oder Entscheidung ist erlaubt. -/
  | erlaubt
  /-- Die Handlung oder Entscheidung ist untersagt. -/
  | untersagt
  /-- Die Antwort hängt von offenen Wertungen ab. -/
  | offen
  /-- Der Absatz sagt dazu nichts (anderes Verfahren). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 86a Abs 3 Z 1 lit a und Z 2:** In den Rechtssachen der Verwaltungsgerichte (Z 1) und in den nicht genannten Verfahren beim Verfassungsgerichtshof (Z 2) dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis
nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten. Die drei Merkmale sind Wertungen.
@key p86a/abs3/satz1
@key p86a/abs3/z1/satz1
@key p86a/abs3/z1/lita
@key p86a/abs3/z2 -/
def handlungsschranke (v : Verfahren) (wirkungen : Bool) (nichtBeeinflussbar nichtAbschliessend keinAufschub : Wertung) : Schranke :=
  match v with
  | .anderes => .nichtGeregelt
  | _ =>
    if !wirkungen then .keine
    else
      match Wertung.oder nichtBeeinflussbar (Wertung.und nichtAbschliessend keinAufschub) with
      | .ja => .erlaubt
      | .nein => .untersagt
      | .offen => .offen

/-- Wie die Beschwerdefrist läuft. -/
inductive Fristlauf where
  /-- Die Zustellung liegt nach dem heutigen Tag. -/
  | nochNichtZugestellt
  /-- Die Wirkungen bestehen (noch) nicht oder das Verfahren ist nicht betroffen: Die Frist läuft normal. -/
  | laeuftNormal
  /-- Die Frist beginnt nicht zu laufen (Zustellung nach dem Eintritt der Wirkungen). -/
  | beginntNichtZuLaufen
  /-- Die laufende Frist ist unterbrochen. -/
  | unterbrochen
  /-- Die unterbrochene Frist läuft neu und endet am angegebenen Ende. -/
  | neuLaufend (ende : Ende)
  /-- Der Text sagt nichts (nicht begonnene Frist nach Ende der Wirkungen). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 86a Abs 3 Z 1 lit b und Abs 4 Satz 2:** Mit Ablauf des Tages der Kundmachung beginnt die Beschwerdefrist nicht zu laufen; eine laufende wird unterbrochen. Mit Ablauf des Tages der Kundmachung der Rechtssätze des Erkenntnisses beginnt eine unterbrochene Beschwerdefrist neu zu laufen
(volle Frist von `wochen` Wochen ab diesem Tag, nach § 35 VfGG, § 125 Abs 2 und § 126 Abs 2 ZPO) und enden die Wirkungen. Eine nicht begonnene Frist nennt der Text dort nicht (`offen`).
@key p86a/abs3/z1/litb
@key p86a/abs4/satz2 -/
def fristlauf (k : Fristkalender) (betroffen : Bool) (wochen : Nat) (zustellung beschlussKundmachung : Tag) (erkenntnisKundmachung : Option Tag) (heute : Tag) : Fristlauf :=
  if heute < zustellung then .nochNichtZugestellt
  else if !betroffen then .laeuftNormal
  else if heute ≤ beschlussKundmachung then .laeuftNormal
  else
    let vorher := decide (zustellung ≤ beschlussKundmachung)
    match erkenntnisKundmachung with
    | some e =>
      if e < heute then (if vorher then .neuLaufend (wochenfristEnde k e wochen) else .offen)
      else (if vorher then .unterbrochen else .beginntNichtZuLaufen)
    | none => if vorher then .unterbrochen else .beginntNichtZuLaufen

/-- **§ 86a Abs 4 Satz 1:** In seinem Erkenntnis fasst der Verfassungsgerichtshof seine Rechtsanschauung in einem oder mehreren Rechtssätzen zusammen, die nach Maßgabe des Abs 2 unverzüglich kundzumachen sind.
@key p86a/abs4/satz1 -/
def rechtssaetzeKundmachen (erkenntnisImMusterverfahren : Bool) (e : Ebene) (zumindestAuchGesetzOderStaatsvertrag : Bool) : Option Kundmachungspflichtiger :=
  if erkenntnisImMusterverfahren then some (kundmachungspflichtiger e zumindestAuchGesetzOderStaatsvertrag) else none

/-! ## Sätze -/

/-- **Voraussetzung:** eine der beiden Wertungen genügt, auch wenn die andere `nein` oder offen ist; beide `nein`: `nein`; sonst offen. -/
theorem musterbeschluss_beispiele :
    verfahrensbeschlussMoeglich .ja .nein = .ja ∧ verfahrensbeschlussMoeglich .nein .ja = .ja ∧ verfahrensbeschlussMoeglich .ja .offen = .ja ∧
    verfahrensbeschlussMoeglich .offen .ja = .ja ∧ verfahrensbeschlussMoeglich .nein .nein = .nein ∧ verfahrensbeschlussMoeglich .offen .nein = .offen ∧
    verfahrensbeschlussMoeglich .nein .offen = .offen ∧ verfahrensbeschlussMoeglich .offen .offen = .offen := by decide

/-- **Inhalt:** nur mit allen drei Angaben erfüllt. -/
theorem inhalt_beispiele :
    beschlussInhalt true true true = .erfuellt ∧ beschlussInhalt false true true = .verletzt ∧
    beschlussInhalt true false true = .verletzt ∧ beschlussInhalt true true false = .verletzt := by decide

/-- **Kundmachung:** je Ebene und Art der Rechtsvorschriften. -/
theorem kundmachung_beispiele :
    kundmachungspflichtiger .bund true = .bundeskanzler ∧ kundmachungspflichtiger .land true = .landeshauptmann ∧
    kundmachungspflichtiger .bund false = .obersteBehoerdeDesBundes ∧ kundmachungspflichtiger .land false = .obersteBehoerdeDesLandes ∧
    rechtssaetzeKundmachen true .bund true = some .bundeskanzler ∧ rechtssaetzeKundmachen false .bund true = none := by decide

/-- **Wirkungszeitraum** beidseitig (Kundmachung des Beschlusses an Tag 10, des Erkenntnisses an Tag 50): am Tag der Kundmachung noch nicht, am Tag danach ja, am Tag der Kundmachung des Erkenntnisses noch ja, am Tag danach nein; ohne Erkenntnis unbegrenzt. -/
theorem wirksam_grenzen :
    wirksam 10 (some 50) 10 = false ∧ wirksam 10 (some 50) 11 = true ∧ wirksam 10 (some 50) 50 = true ∧
    wirksam 10 (some 50) 51 = false ∧ wirksam 10 none 1000 = true ∧ wirksam 10 none 10 = false := by decide

/-- **Schranke:** ohne Wirkung keine; bei „anderes Verfahren“ nichts geregelt; sonst nach den Wertungen („nicht beeinflussbar“ genügt, sonst beide anderen Merkmale). -/
theorem schranke_beispiele :
    handlungsschranke .verwaltungsgerichtBetroffen false .nein .nein .nein = .keine ∧
    handlungsschranke .verfassungsgerichtshofNichtGenannt false .ja .ja .ja = .keine ∧
    handlungsschranke .anderes true .ja .ja .ja = .nichtGeregelt ∧ handlungsschranke .anderes false .nein .nein .nein = .nichtGeregelt ∧
    handlungsschranke .verwaltungsgerichtBetroffen true .ja .nein .nein = .erlaubt ∧
    handlungsschranke .verwaltungsgerichtBetroffen true .nein .ja .ja = .erlaubt ∧
    handlungsschranke .verwaltungsgerichtBetroffen true .nein .ja .nein = .untersagt ∧
    handlungsschranke .verfassungsgerichtshofNichtGenannt true .nein .nein .ja = .untersagt ∧
    handlungsschranke .verfassungsgerichtshofNichtGenannt true .offen .nein .nein = .offen ∧
    handlungsschranke .verfassungsgerichtshofNichtGenannt true .nein .offen .ja = .offen ∧
    handlungsschranke .verwaltungsgerichtBetroffen true .offen .ja .ja = .erlaubt := by decide

/-- **Fristlauf** (sechs Wochen; Kundmachung des Beschlusses Tag 100, der Rechtssätze Tag 200): Zustellung vor der Kundmachung (Tag 90): bis zur Kundmachung normal, danach unterbrochen, nach der Kundmachung der Rechtssätze neu laufend;
Zustellung nach der Kundmachung (Tag 120): beginnt nicht, nach Ende der Wirkungen offen; nicht betroffen: normal. -/
theorem fristlauf_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let b : Tag := t 2026 6 1
    let e : Tag := t 2026 9 1
    fristlauf k true 6 (b - 10) b (some e) (b - 5) = .laeuftNormal ∧
    fristlauf k true 6 (b - 10) b (some e) b = .laeuftNormal ∧
    fristlauf k true 6 (b - 10) b (some e) (b + 1) = .unterbrochen ∧
    fristlauf k true 6 (b - 10) b (some e) e = .unterbrochen ∧
    fristlauf k true 6 (b - 10) b (some e) (e + 1) = .neuLaufend (wochenfristEnde k e 6) ∧
    fristlauf k true 6 b b (some e) (b + 1) = .unterbrochen ∧
    fristlauf k true 6 (b + 20) b (some e) (b + 30) = .beginntNichtZuLaufen ∧
    fristlauf k true 6 (b + 20) b (some e) (e + 1) = .offen ∧
    fristlauf k true 6 (b - 10) b none (b + 500) = .unterbrochen ∧
    fristlauf k false 6 (b - 10) b (some e) (b + 1) = .laeuftNormal ∧
    fristlauf k true 6 (b + 20) b (some e) (b + 10) = .nochNichtZugestellt := by decide

/-- Die neue Frist: Kundmachung der Rechtssätze am Dienstag, 1. 9. 2026: sechs Wochen enden am Dienstag, 13. 10. 2026; sie ist eine volle neue Frist und nicht um die schon verstrichene Zeit verkürzt. -/
theorem neue_frist_voll :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    fristlauf k true 6 (t 2026 5 1) (t 2026 6 1) (some (t 2026 9 1)) (t 2026 9 2) = .neuLaufend (.am (t 2026 10 13)) := by decide

/-- Während die Wirkungen bestehen, läuft keine betroffene Beschwerdefrist normal (außer sie ist noch nicht zugestellt). -/
theorem wirkungen_unterbrechen (k : Fristkalender) (w : Nat) (z b heute : Nat) (e : Option Nat)
    (hz : z ≤ heute) (hw : wirksam b e heute = true) :
    fristlauf k true w z b e heute = .unterbrochen ∨ fristlauf k true w z b e heute = .beginntNichtZuLaufen := by
  have h2 : ¬ heute < z := Nat.not_lt.mpr hz
  cases e with
  | none =>
    simp [wirksam] at hw
    have h3 : ¬ heute ≤ b := Nat.not_le.mpr hw
    unfold fristlauf
    simp [h2, h3]
    omega
  | some x =>
    simp [wirksam] at hw
    have h3 : ¬ heute ≤ b := Nat.not_le.mpr hw.1
    have h4 : ¬ x < heute := Nat.not_lt.mpr hw.2
    unfold fristlauf
    simp [h2, h3, h4]
    omega

end AustrianLawLean.VfGG.MusterverfahrenVfGH
