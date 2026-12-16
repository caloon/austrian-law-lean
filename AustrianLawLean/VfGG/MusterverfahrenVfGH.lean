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
  „Mit Ablauf des Tages“ der Kundmachung lässt zwei Lesarten zu: Beginn mit dem Tag der Kundmachung selbst oder erst mit dem Tag danach (wie `FristberechnungVfGH.Beginn`); dazu die Lesart mit und ohne Verschiebung nach § 126 Abs 2 ZPO. Das Modell führt das früheste und das späteste Ende.
* § 86a Abs 3 Z 1 lit b und Abs 4 Satz 2 sprechen von „laufender“ und „unterbrochener“ Beschwerdefrist. Eine Frist, die bei der Kundmachung des Beschlusses schon abgelaufen war, wird nach dem Wortlaut nicht unterbrochen und läuft nicht neu; endet sie mit dem Tag der Kundmachung selbst, sagt der Text nicht, ob sie noch läuft (`offen`).
* § 86a Abs 3 Z 2 betrifft „in allen beim Verfassungsgerichtshof anhängigen Verfahren gemäß Abs. 1, die im Beschluss gemäß Abs. 1 nicht genannt sind“; für im Beschluss genannte, vom Gerichtshof behandelte Beschwerden sagt der Absatz nichts.
* § 86a Abs 1 Satz 1 sagt „kann … aussprechen“: Ob der Gerichtshof den Beschluss fasst, steht in seinem Ermessen; das Modell sagt nur, ob die Voraussetzung vorliegt (`verfahrensbeschlussMoeglich`).

## Befunde

* **Voraussetzung (`verfahrensbeschlussMoeglich`):** eine erhebliche Anzahl gleichartiger Verfahren ist anhängig oder es besteht Grund zur Annahme, dass sie eingebracht werden; beides sind Wertungen, eine reicht (`ja`), sind beide `nein`, ist es `nein`.
* **Inhalt (`beschlussInhalt`):** die anzuwendenden Rechtsvorschriften, die Rechtsfragen und die Angabe, welche Beschwerden der Gerichtshof behandeln wird; fehlt eines, ist der Beschluss mangelhaft.
* **Kundmachung (`kundmachungspflichtiger`):** Bundeskanzler beziehungsweise Landeshauptmann, wenn die Rechtsvorschriften zumindest auch Gesetze oder Staatsverträge sind; sonst die oberste Behörde.
* **Wirkung (`wirksam`, `handlungsschranke`):** vom Tag nach der Kundmachung bis zum Tag der Kundmachung der Rechtssätze einschließlich.
* **Beschwerdefrist (`fristlauf`):** nur eine laufende Frist wird unterbrochen; eine schon vor der Kundmachung des Beschlusses abgelaufene bleibt abgelaufen (`abgelaufen`), endet sie mit dem Tag der Kundmachung selbst, ist es `offen`; noch nicht begonnene beginnt nicht;
  nach der Kundmachung der Rechtssätze läuft die unterbrochene Frist neu (volle Frist; das Ende steht je nach Lesart zu „mit Ablauf des Tages“ und zur Verschiebung zwischen einem frühesten und einem spätesten Tag, `neueFristEnden`).

**Annahmen:**

* Zeiten sind ganze Tage; der Tag der Zustellung ist der Beginn der Beschwerdefrist (§ 82 Abs 1 Satz 2 VfGG); `fristlauf` setzt voraus, dass `heute` nicht vor der Zustellung liegt (sonst `nochNichtZugestellt`).
* Die Länge der Beschwerdefrist in Wochen liefert der Aufrufer (sechs Wochen nach § 82 Abs 1 VfGG).

## Mutationstest

`tools/mutiere.py`: 73 Mutanten, 63 gültig, 59 getötet, 4 überlebt, 10 ungültig. Sätze ohne brechenden Mutanten: keine. Die vier Überlebenden sind gleichwertig: zwei tauschen die Argumente von `Wertung.oder` (`verfahrensbeschlussMoeglich`, `handlungsschranke`, kommutativ);
zwei ersetzen in `neueFristEnden` ein `min` durch ein `max` (beziehungsweise umgekehrt) an einer Stelle, an der das Ergebnis dasselbe bleibt, weil das früheste Ende immer das ohne Verschiebung mit dem Ereignistag, das späteste das mit Verschiebung und dem Folgetag ist.
Handmutant, getötet: `fristLaeuftNoch` mit abgelaufener Frist als laufend bricht `abgelaufene_frist_bleibt_abgelaufen`.

## Nicht modelliert

* keine: alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 86a VfGG (Musterverfahren: Voraussetzung, Inhalt, Kundmachung, Schranke für Handlungen, Unterbrechung und Neubeginn der Beschwerdefrist) | `musterbeschluss_beispiele`, `wirksam_grenzen`, `schranke_beispiele`, `fristlauf_beispiele`, `neue_frist_voll`, `wirkungen_unterbrechen`

namespace AustrianLawLean.VfGG.MusterverfahrenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Pflichtlage)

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
  /-- Die Frist war schon vor der Kundmachung des Beschlusses abgelaufen: Es läuft nichts, was unterbrochen werden könnte; die abgelaufene Frist bleibt abgelaufen. -/
  | abgelaufen
  /-- Die unterbrochene Frist läuft neu; das Ende liegt je nach Lesart zwischen dem frühesten und dem spätesten angegebenen Tag (Lesarten zu „mit Ablauf des Tages“ und zur Verschiebung). -/
  | neuLaufend (fruehestesEnde spaetestesEnde : Tag)
  /-- Der Text sagt nichts oder die Lesarten gehen auseinander (nicht begonnene Frist nach Ende der Wirkungen; Frist, die mit Ablauf des Tages der Kundmachung endet). -/
  | offen
  deriving DecidableEq, Repr

/-- Lief die Beschwerdefrist bei der Kundmachung des Beschlusses (Ablauf des Tages `beschlussKundmachung`) noch? `ja`, wenn das Ende der Frist nach diesem Tag liegt; `nein`, wenn es davor liegt; endet sie mit diesem Tag, ist es `offen`, weil der Text nicht sagt, ob die
Unterbrechung noch eine Frist trifft, die mit demselben Ablauf endet. Das Ende wird in beiden Lesarten der Verschiebung (§ 126 Abs 2 ZPO) geprüft; gehen sie auseinander, ist es `offen`. -/
def fristLaeuftNoch (k : Fristkalender) (wochen : Nat) (zustellung beschlussKundmachung : Tag) : Wertung :=
  let w (ende : Tag) : Wertung := if beschlussKundmachung < ende then .ja else if ende < beschlussKundmachung then .nein else .offen
  AustrianLawLean.VfGG.GrundbausteineVfGH.lesartenVereint
    (w (AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde AustrianLawLean.VfGG.FristberechnungVfGH.hauptlesart k zustellung wochen))
    (w (AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde ⟨.keine, .ereignistag⟩ k zustellung wochen))

/-- Das früheste und das späteste Ende der neu laufenden Frist von `wochen` Wochen nach der Kundmachung der Rechtssätze am Tag `kundmachung`: Der Text sagt „mit Ablauf des Tages“; die Frist beginnt mit dem Tag der Kundmachung selbst oder mit dem Tag danach
(`FristberechnungVfGH.Beginn`), das Ende wird nach § 126 Abs 2 ZPO verschoben oder nicht (`FristberechnungVfGH.Verschiebung`). -/
def neueFristEnden (k : Fristkalender) (wochen : Nat) (kundmachung : Tag) : Tag × Tag :=
  let l (v : AustrianLawLean.VfGG.FristberechnungVfGH.Verschiebung) (b : AustrianLawLean.VfGG.FristberechnungVfGH.Beginn) : Tag :=
    AustrianLawLean.VfGG.FristberechnungVfGH.wochenfristEnde ⟨v, b⟩ k kundmachung wochen
  (min (min (l .zpo126 .ereignistag) (l .keine .ereignistag)) (min (l .zpo126 .folgetag) (l .keine .folgetag)),
   max (max (l .zpo126 .ereignistag) (l .keine .ereignistag)) (max (l .zpo126 .folgetag) (l .keine .folgetag)))

/-- **§ 86a Abs 3 Z 1 lit b und Abs 4 Satz 2:** Mit Ablauf des Tages der Kundmachung beginnt die Beschwerdefrist nicht zu laufen; eine laufende wird unterbrochen. Eine schon abgelaufene Beschwerdefrist wird nicht unterbrochen: Sie bleibt abgelaufen (`abgelaufen`);
endet sie mit dem Tag der Kundmachung, ist es `offen` (`fristLaeuftNoch`). Mit Ablauf des Tages der Kundmachung der Rechtssätze des Erkenntnisses beginnt eine unterbrochene Beschwerdefrist neu zu laufen
(volle Frist von `wochen` Wochen, in den Lesarten zu „mit Ablauf des Tages“ und zur Verschiebung nach § 35 VfGG, § 125 Abs 2 und § 126 Abs 2 ZPO: `neueFristEnden`) und enden die Wirkungen. Eine zwischen Beschluss und Ende der Wirkungen zugestellte, nicht begonnene Frist nennt der Text dort nicht (`offen`); eine erst danach zugestellte Frist läuft normal.
@key p86a/abs3/z1/litb
@key p86a/abs4/satz2 -/
def fristlauf (k : Fristkalender) (betroffen : Bool) (wochen : Nat) (zustellung beschlussKundmachung : Tag) (erkenntnisKundmachung : Option Tag) (heute : Tag) : Fristlauf :=
  if heute < zustellung then .nochNichtZugestellt
  else if !betroffen then .laeuftNormal
  else if heute ≤ beschlussKundmachung then .laeuftNormal
  else if zustellung ≤ beschlussKundmachung then
    match fristLaeuftNoch k wochen zustellung beschlussKundmachung with
    | .nein => .abgelaufen
    | .offen => .offen
    | .ja =>
      match erkenntnisKundmachung with
      | some e => if e < heute then .neuLaufend (neueFristEnden k wochen e).1 (neueFristEnden k wochen e).2 else .unterbrochen
      | none => .unterbrochen
  else
    match erkenntnisKundmachung with
    | some e => if e < zustellung then .laeuftNormal else if e < heute then .offen else .beginntNichtZuLaufen
    | none => .beginntNichtZuLaufen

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

/-- **Fristlauf** (sechs Wochen; Kundmachung des Beschlusses Montag, 1. 6. 2026, der Rechtssätze Dienstag, 1. 9. 2026): Zustellung am 30. 5. 2026 (die Frist läuft noch): bis zur Kundmachung normal, danach unterbrochen, nach der Kundmachung der Rechtssätze neu laufend
(Ende zwischen Dienstag, 13. 10. und Mittwoch, 14. 10. 2026); Zustellung nach der Kundmachung (21. 6.): beginnt nicht, nach Ende der Wirkungen offen; Zustellung erst nach dem Ende der Wirkungen: läuft normal; nicht betroffen: normal. -/
theorem fristlauf_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let b : Tag := t 2026 6 1
    let e : Tag := t 2026 9 1
    let z : Tag := t 2026 5 30
    fristlauf k true 6 z b (some e) (b - 1) = .laeuftNormal ∧
    fristlauf k true 6 z b (some e) b = .laeuftNormal ∧
    fristlauf k true 6 z b (some e) (b + 1) = .unterbrochen ∧
    fristlauf k true 6 z b (some e) e = .unterbrochen ∧
    fristlauf k true 6 z b (some e) (e + 1) = .neuLaufend (t 2026 10 13) (t 2026 10 14) ∧
    fristlauf k true 6 b b (some e) (b + 1) = .unterbrochen ∧
    fristlauf k true 6 (b + 20) b (some e) (b + 30) = .beginntNichtZuLaufen ∧
    fristlauf k true 6 (b + 20) b (some e) (e + 1) = .offen ∧
    fristlauf k true 6 (e + 1) b (some e) (e + 1) = .laeuftNormal ∧ fristlauf k true 6 e b (some e) (e + 1) = .offen ∧
    fristlauf k true 6 (b + 20) b none (b + 30) = .beginntNichtZuLaufen ∧
    fristlauf k true 6 z b none (b + 500) = .unterbrochen ∧
    fristlauf k false 6 z b (some e) (b + 1) = .laeuftNormal ∧
    fristlauf k true 6 (b + 20) b (some e) (b + 10) = .nochNichtZugestellt := by decide

/-- **Abgelaufene Frist (Prüfung der Zweitlesung):** Zustellung am 1. 1. 2026, sechs Wochen (Ende 12. 2. 2026), Kundmachung des Beschlusses am 1. 6. 2026, der Rechtssätze am 1. 9. 2026: Die Frist war lange vorher abgelaufen, sie wird nicht unterbrochen
und läuft nicht neu (`abgelaufen`), weder während der Wirkungen (10. 6.) noch danach (2. 9.). -/
theorem abgelaufene_frist_bleibt_abgelaufen :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    fristlauf k true 6 (t 2026 1 1) (t 2026 6 1) (some (t 2026 9 1)) (t 2026 6 10) = .abgelaufen ∧
    fristlauf k true 6 (t 2026 1 1) (t 2026 6 1) (some (t 2026 9 1)) (t 2026 9 2) = .abgelaufen ∧
    fristlauf k true 6 (t 2026 1 1) (t 2026 6 1) none (t 2026 6 10) = .abgelaufen := by decide

/-- **Grenze zwischen laufender und abgelaufener Frist:** Kundmachung des Beschlusses am Montag, 1. 6. 2026. Zustellung am Dienstag, 21. 4.: Das Ende ist Mittwoch, 2. 6., die Frist läuft noch (`ja`, unterbrochen);
Zustellung am Montag, 20. 4.: Das Ende ist der 1. 6., der Tag der Kundmachung selbst (`offen`); Zustellung am Sonntag, 19. 4.: Das Ende wäre Sonntag, 31. 5., verschoben Montag, 1. 6. (die Lesarten gehen auseinander: `offen`);
Zustellung am Samstag, 18. 4.: Ende Samstag, 30. 5., verschoben Montag, 1. 6. (`offen`); Zustellung am Freitag, 17. 4.: Ende Freitag, 29. 5. (`nein`, abgelaufen). -/
theorem frist_grenze_zur_kundmachung :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    fristLaeuftNoch k 6 (t 2026 4 21) (t 2026 6 1) = .ja ∧ fristLaeuftNoch k 6 (t 2026 4 20) (t 2026 6 1) = .offen ∧
    fristLaeuftNoch k 6 (t 2026 4 19) (t 2026 6 1) = .offen ∧ fristLaeuftNoch k 6 (t 2026 4 18) (t 2026 6 1) = .offen ∧
    fristLaeuftNoch k 6 (t 2026 4 17) (t 2026 6 1) = .nein ∧
    fristlauf k true 6 (t 2026 4 21) (t 2026 6 1) none (t 2026 6 2) = .unterbrochen ∧
    fristlauf k true 6 (t 2026 4 20) (t 2026 6 1) none (t 2026 6 2) = .offen ∧
    fristlauf k true 6 (t 2026 4 17) (t 2026 6 1) none (t 2026 6 2) = .abgelaufen := by decide

/-- Die neue Frist: Kundmachung der Rechtssätze am Dienstag, 1. 9. 2026: sechs Wochen enden am Dienstag, 13. 10. 2026 (Beginn mit dem Tag der Kundmachung) oder am Mittwoch, 14. 10. 2026 (Beginn mit dem Tag danach); sie ist eine volle neue Frist und nicht um die schon verstrichene Zeit verkürzt.
Kundmachung am Freitag, 4. 9. 2026: früheste Ende Freitag, 16. 10., spätestes nach dem Folgetag (Samstag, 17. 10.) Montag, 19. 10. Fällt ein Ende auf einen freien Tag (Kundmachung am Samstag, 5. 9. 2026, Ende rechnerisch Samstag, 17. 10.), reicht der Bereich bis zum Verschiebungstag (Montag, 19. 10.; das Ende nach dem Folgetag, Sonntag, 18. 10., rückt auf denselben Montag). -/
theorem neue_frist_voll :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    neueFristEnden k 6 (t 2026 9 1) = (t 2026 10 13, t 2026 10 14) ∧
    neueFristEnden k 6 (t 2026 9 5) = (t 2026 10 17, t 2026 10 19) ∧
    neueFristEnden k 6 (t 2026 9 4) = (t 2026 10 16, t 2026 10 19) ∧
    fristlauf k true 6 (t 2026 5 30) (t 2026 6 1) (some (t 2026 9 1)) (t 2026 9 2) = .neuLaufend (t 2026 10 13) (t 2026 10 14) := by decide

/-- Während die Wirkungen bestehen, läuft keine betroffene Beschwerdefrist normal und keine neu (außer sie ist noch nicht zugestellt): Sie ist unterbrochen, beginnt nicht zu laufen, war schon abgelaufen oder es ist offen. -/
theorem wirkungen_unterbrechen (k : Fristkalender) (w : Nat) (z b heute : Nat) (e : Option Nat)
    (hz : z ≤ heute) (hw : wirksam b e heute = true) :
    fristlauf k true w z b e heute = .unterbrochen ∨ fristlauf k true w z b e heute = .beginntNichtZuLaufen ∨
    fristlauf k true w z b e heute = .abgelaufen ∨ fristlauf k true w z b e heute = .offen := by
  have h2 : ¬ heute < z := Nat.not_lt.mpr hz
  cases e with
  | none =>
    simp [wirksam] at hw
    have h3 : ¬ heute ≤ b := Nat.not_le.mpr hw
    unfold fristlauf
    simp [h2, h3]
    by_cases hzb : z ≤ b
    · simp only [hzb, ite_true]
      split <;> simp
    · simp [hzb]
  | some x =>
    simp [wirksam] at hw
    have h3 : ¬ heute ≤ b := Nat.not_le.mpr hw.1
    have h4 : ¬ x < heute := Nat.not_lt.mpr hw.2
    unfold fristlauf
    simp [h2, h3, h4]
    by_cases hzb : z ≤ b
    · simp only [hzb, ite_true]
      split <;> simp
    · have hzx : ¬ x < z := by omega
      simp [hzb, hzx]

end AustrianLawLean.VfGG.MusterverfahrenVfGH
