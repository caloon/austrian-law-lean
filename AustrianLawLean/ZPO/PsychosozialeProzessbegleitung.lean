import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Psychosoziale Prozessbegleitung im Zivilprozess (§ 73b ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 73b (`NOR40243642`).

Zitate:
* **§ 73b ZPO:**
  * § 73b Abs 1 Satz 1: „Wurde einem Opfer im Strafverfahren psychosoziale Prozessbegleitung gewährt, so gilt diese auf sein Verlangen auch für einen zwischen ihm und dem Beschuldigten des Strafverfahrens geführten Zivilprozess, wenn der Gegenstand des Zivilprozesses in sachlichem Zusammenhang mit dem Gegenstand des Strafverfahrens steht und soweit dies zur Wahrung der prozessualen Rechte des Opfers unter größtmöglicher Bedachtnahme auf seine persönliche Betroffenheit erforderlich ist.“
  * § 73b Abs 1 Satz 2: „Dies ist von der Opferschutzeinrichtung, die die Prozessbegleitung bereit stellt, zu beurteilen.“
  * § 73b Abs 1 Satz 3: „Gleiches gilt, wenn das Opfer als Zeuge über den Gegenstand des Strafverfahrens vernommen werden soll.“
  * § 73b Abs 1 Satz 4: „Die psychosoziale Prozessbegleitung wird für den Zivilprozess bis zu einem Höchstbetrag von 1 000 Euro gewährt; genießt das Opfer Verfahrenshilfe, so beträgt der Höchstbetrag 1 400 Euro.“
  * § 73b Abs 2 Satz 1: „Der psychosoziale Prozessbegleiter hat im Verfahren die Stellung einer Vertrauensperson.“
  * § 73b Abs 2 Satz 2: „Er darf das Opfer auf dessen Wunsch zu allen Verhandlungen und Vernehmungen begleiten.“
  * § 73b Abs 2 Satz 3: „Er ist vom Gericht von diesen Terminen zu verständigen.“
  * § 73b Abs 2 Satz 4: „Das Gericht hat nach rechtskräftiger Entscheidung über die Streitsache den Gegner zum Ersatz der für die psychosoziale Prozessbegleitung aufgewendeten Beträge gegenüber dem Bund zu verpflichten, soweit dem Gegner die Kosten des Rechtsstreits auferlegt worden sind oder er sie in einem Vergleich übernommen hat.“
  * § 73b Abs 2 Satz 5: „Wird dieser Beschluss vom Gericht nicht innerhalb von vier Wochen nach rechtskräftiger Entscheidung über die Streitsache gefasst, so hat der Revisor eine Beschlussfassung zu beantragen.“
  * § 73b Abs 2 Satz 6: „Dem Revisor steht auch der Rekurs gegen einen Beschluss nach dieser Bestimmung zu; er hat im Rekursverfahren Parteistellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 73b (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 73b Abs 1 Satz 3 sagt „Gleiches gilt“ für die Vernehmung als Zeuge. Ob dabei auch die Erforderlichkeit nach Satz 1 („soweit dies zur Wahrung der prozessualen Rechte … erforderlich ist“) gilt, sagt der Wortlaut nicht. Das Modell rechnet beide Lesarten: Ist die Erforderlichkeit festgestellt, gilt die Prozessbegleitung (`zeugenBegleitung`: `besteht`); sonst ist das Ergebnis `offen`.
* § 73b Abs 1 Satz 1 lässt die Prozessbegleitung „soweit“ erforderlich gelten (Teilumfang); das Modell kennt nur das Ganze oder nichts (`prozessbegleitungImZivilprozess`).
* § 73b Abs 1 Satz 2 weist die Beurteilung der Opferschutzeinrichtung zu und sagt nicht, dass das Gericht sie nicht beurteilen darf (`beurteilungDurch`: `nichtGeregelt`).
* § 73b Abs 2 Satz 4 gilt „soweit“ dem Gegner Kosten auferlegt oder von ihm in einem Vergleich übernommen wurden; ein Teilersatz nach Quote ist nicht modelliert.
* § 73b Abs 2 Satz 5: „vier Wochen“ rechnet das Modell als 28 Tage mit Verschiebung nach `Regel.zpo126` (Baustein `Bevollmaechtigte34.tagesfristEnde`). § 126 Abs 1 nennt richterliche Fristen ausdrücklich; die Frist des § 73b Abs 2 Satz 5 ist allerdings eine an das Gericht gerichtete Ordnungsfrist, die Anwendung des § 126 Abs 2 auf sie ist eine Lesart (Annahme). Ist der Beschluss erst nach dem Fristende gefasst, ist offen, ob der Revisor noch die Beschlussfassung zu beantragen hat: nach dem Wortlaut (nicht innerhalb von vier Wochen gefasst) ja, nach dem Zweck ist ein Antrag gegenstandslos (`revisorMussBeantragen`: `Ausgang.offen`).

## Befunde

* **Geltung im Zivilprozess (`zivilprozess_beispiele`, `fehlende_voraussetzung_nicht_offen`):** Die Prozessbegleitung gilt, wenn sie im Strafverfahren gewährt wurde, das Opfer es verlangt, der Gegner der Beschuldigte des Strafverfahrens ist, der sachliche Zusammenhang besteht und die Erforderlichkeit festgestellt ist. Fehlt eine feststehende Tatsache, ist das Ergebnis `nichtGeregelt`, auch wenn eine Wertung offen ist.
* **Höchstbetrag (`hoechstbetrag_beispiele`, `gewaehrt_hoechstens_hoechstbetrag`):** 1 000 Euro, mit Verfahrenshilfe 1 400 Euro (in Cent 100 000 und 140 000); der gewährte Betrag ist der kleinere von Bedarf und Höchstbetrag.
* **Teilnahme und Verständigung (`teilnahme_beispiele`):** Auf Wunsch darf der Prozessbegleiter zu Verhandlungen und Vernehmungen mit; das Gericht hat ihn von diesen Terminen zu verständigen.
* **Ersatz und Frist (`ersatz_beispiele`, `frist_vier_wochen`, `revisor_beispiele`):** Der Gegner ist zum Ersatz zu verpflichten, wenn ihm die Kosten auferlegt wurden oder er sie in einem Vergleich übernommen hat; wird der Beschluss nicht binnen vier Wochen ab Rechtskraft gefasst, hat der Revisor die Beschlussfassung zu beantragen (Grenzfälle am Fristende und einen Tag danach; ein nach dem Fristende gefasster Beschluss lässt es `offen`).
* **Monotonie:** `prozessbegleitungImZivilprozess_monoton` (Schnittstelle `Grundlagen.WertungSchnittstelle`).

**Annahmen:** Die Beträge sind in Cent; der Bedarf an Prozessbegleitung ist Eingabe. Der sachliche Zusammenhang und die Erforderlichkeit sind Wertungen ohne Voreinstellung (die Opferschutzeinrichtung beurteilt sie, Satz 2). Zu § 73b wurde keine Rechtsprechung gefunden (0 Treffer, Justiz).

## Mutationstest

`tools/mutiere.py`: 40 Mutanten, 36 gültig, 35 getötet, 1 überlebt, 4 ungültig. Sätze ohne brechenden Mutanten: keine (0 von 11); Definitionen ohne Killer: keine. Der Überlebende vertauscht in `beschlussfristEnde` die Argumente von `Bevollmaechtigte34.tagesfristEnde` (gleichwertig: die Argumente von `Bevollmaechtigte34.tagesfristEnde` gehen nur als Summe `ereignis + tage` ein (Addition kommutativ)). Von Hand mutiert und gebrochen: `beschlussfristEnde` (29 statt 28 Tage) bricht `frist_vier_wochen` und `revisor_beispiele`; `revisorMussBeantragen` (Beschluss nach dem Fristende gefasst: `besteht` statt `offen`) bricht `revisor_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig auf `nichtGeregelt`) und von einem Satz des Moduls gebrochen: `beurteilungDurch` (bricht `beurteilung_zeugen_beispiele`), `verstaendigungPflicht` (bricht `teilnahme_beispiele`).

## Nicht modelliert

* @nicht-modelliert p73b/abs2/satz1: Die Stellung des Prozessbegleiters als „Vertrauensperson“ ist eine Zuweisung einer Rolle ohne Zahl, Frist oder Voraussetzung; ihre Folgen stehen in den Sätzen 2 und 3 (modelliert in `darfBegleiten`, `verstaendigungPflicht`).
* Die Einzelheiten des Beschlusses über den Ersatz (Verpflichtung des Gegners gegenüber dem Bund) und der Rekurs im Einzelnen; die Bemessung der Höhe der Prozessbegleitung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 73b ZPO | `fehlende_voraussetzung_nicht_offen`, `prozessbegleitungImZivilprozess_monoton`, `gewaehrt_hoechstens_hoechstbetrag`, `frist_vier_wochen`

namespace AustrianLawLean.ZPO.PsychosozialeProzessbegleitung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Geltung im Zivilprozess (Abs 1 Satz 1 bis 3) -/

/-- Die Lage des Opfers. Alle Tatsachen sind Pflichtfelder, die beiden Wertungen haben keine Voreinstellung. -/
structure Lage where
  /-- Dem Opfer wurde im Strafverfahren psychosoziale Prozessbegleitung gewährt. -/
  imStrafverfahrenGewaehrt : Bool
  /-- Das Opfer verlangt die Geltung im Zivilprozess. -/
  verlangt : Bool
  /-- Der Gegner im Zivilprozess ist der Beschuldigte des Strafverfahrens. -/
  gegnerIstBeschuldigter : Bool
  /-- Der Gegenstand des Zivilprozesses steht in sachlichem Zusammenhang mit dem Gegenstand des Strafverfahrens (Wertung). -/
  sachlicherZusammenhang : Wertung
  /-- Die Geltung ist zur Wahrung der prozessualen Rechte unter größtmöglicher Bedachtnahme auf die persönliche Betroffenheit
      erforderlich (Wertung; die Opferschutzeinrichtung beurteilt sie, Satz 2). -/
  erforderlich : Wertung

/-- Gilt die im Strafverfahren gewährte Prozessbegleitung im Zivilprozess? Wenn sie gewährt wurde, das Opfer es verlangt, der Gegner der
    Beschuldigte ist, der sachliche Zusammenhang besteht und die Erforderlichkeit gegeben ist. Fehlt eine feststehende Tatsache, ist das
    Ergebnis `nichtGeregelt` (feststehend schlägt offen); der Teilumfang („soweit“) ist nicht modelliert.
    @key p73b/abs1/satz1 -/
def prozessbegleitungImZivilprozess (l : Lage) : Ausgang :=
  if !(l.imStrafverfahrenGewaehrt && l.verlangt && l.gegnerIstBeschuldigter) then .nichtGeregelt
  else Ausgang.ausWertung (Wertung.und l.sachlicherZusammenhang l.erforderlich)

/-- Wer die Erforderlichkeit beurteilt. -/
inductive Beurteilender where
  /-- Die Opferschutzeinrichtung, die die Prozessbegleitung bereitstellt. -/
  | opferschutzeinrichtung
  /-- Eine andere Stelle (etwa das Gericht). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Beurteilung obliegt der Opferschutzeinrichtung (`besteht`); für eine andere Stelle sagt Satz 2 nichts (`nichtGeregelt`).
    @key p73b/abs1/satz2 -/
def beurteilungDurch : Beurteilender → Ausgang
  | .opferschutzeinrichtung => .besteht
  | .andere => .nichtGeregelt

/-- Gilt die Prozessbegleitung auch, wenn das Opfer als Zeuge über den Gegenstand des Strafverfahrens vernommen werden soll? „Gleiches gilt“:
    Ist die Erforderlichkeit festgestellt, gilt sie in jedem Fall; fehlt sie oder ist sie offen, hängt es davon ab, ob die Erforderlichkeit
    nach Satz 1 mitgelesen wird (zwei Lesarten, `offen`). Fehlt die Gewährung, das Verlangen oder die Vernehmung, ist nichts geregelt.
    @key p73b/abs1/satz3 -/
def zeugenBegleitung (imStrafverfahrenGewaehrt verlangt alsZeugeVernommen : Bool) (erforderlich : Wertung) : Ausgang :=
  if !(imStrafverfahrenGewaehrt && verlangt && alsZeugeVernommen) then .nichtGeregelt
  else match erforderlich with
    | .ja => .besteht
    | _ => .offen

/-- Der Höchstbetrag für die Prozessbegleitung im Zivilprozess in Cent: 1 000 Euro, mit Verfahrenshilfe 1 400 Euro.
    @key p73b/abs1/satz4 -/
def hoechstbetrag (verfahrenshilfe : Bool) : Nat := if verfahrenshilfe then 140000 else 100000

/-- Der gewährte Betrag in Cent: der Bedarf, höchstens der Höchstbetrag (Satz 4: „bis zu einem Höchstbetrag“). -/
def gewaehrterBetrag (bedarf : Nat) (verfahrenshilfe : Bool) : Nat := min bedarf (hoechstbetrag verfahrenshilfe)

theorem zivilprozess_beispiele :
    prozessbegleitungImZivilprozess ⟨true, true, true, .ja, .ja⟩ = .besteht ∧
    prozessbegleitungImZivilprozess ⟨true, true, true, .ja, .nein⟩ = .nichtGeregelt ∧
    prozessbegleitungImZivilprozess ⟨true, true, true, .ja, .offen⟩ = .offen ∧
    prozessbegleitungImZivilprozess ⟨true, true, true, .nein, .offen⟩ = .nichtGeregelt ∧
    prozessbegleitungImZivilprozess ⟨false, true, true, .ja, .ja⟩ = .nichtGeregelt ∧
    prozessbegleitungImZivilprozess ⟨true, false, true, .ja, .ja⟩ = .nichtGeregelt ∧
    prozessbegleitungImZivilprozess ⟨true, true, false, .ja, .ja⟩ = .nichtGeregelt := by decide

/-- Feststehend schlägt offen: Wurde keine Prozessbegleitung gewährt, ist das Ergebnis nicht offen, wie auch die Wertungen ausgehen. -/
theorem fehlende_voraussetzung_nicht_offen (v g : Bool) (z e : Wertung) :
    prozessbegleitungImZivilprozess ⟨false, v, g, z, e⟩ = .nichtGeregelt := by
  simp [prozessbegleitungImZivilprozess]

theorem prozessbegleitungImZivilprozess_monoton (a b c : Bool) (z : Wertung) :
    Monoton (fun e : Wertung => prozessbegleitungImZivilprozess ⟨a, b, c, z, e⟩) := by
  intro x y h
  cases a <;> cases b <;> cases c <;> cases z <;> cases x <;> cases y <;>
    simp_all [prozessbegleitungImZivilprozess, Ausgang.ausWertung, Wertung.und, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

theorem beurteilung_zeugen_beispiele :
    beurteilungDurch .opferschutzeinrichtung = .besteht ∧ beurteilungDurch .andere = .nichtGeregelt ∧
    zeugenBegleitung true true true .ja = .besteht ∧ zeugenBegleitung true true true .nein = .offen ∧
    zeugenBegleitung true true true .offen = .offen ∧ zeugenBegleitung false true true .ja = .nichtGeregelt ∧
    zeugenBegleitung true false true .ja = .nichtGeregelt ∧ zeugenBegleitung true true false .ja = .nichtGeregelt := by decide

theorem hoechstbetrag_beispiele :
    hoechstbetrag false = 100000 ∧ hoechstbetrag true = 140000 ∧
    gewaehrterBetrag 100000 false = 100000 ∧ gewaehrterBetrag 100001 false = 100000 ∧ gewaehrterBetrag 99999 false = 99999 ∧
    gewaehrterBetrag 140001 true = 140000 ∧ gewaehrterBetrag 140000 true = 140000 ∧ gewaehrterBetrag 100001 true = 100001 := by decide

theorem gewaehrt_hoechstens_hoechstbetrag (b : Nat) (v : Bool) : gewaehrterBetrag b v ≤ hoechstbetrag v := by
  unfold gewaehrterBetrag; omega

/-! ## Stellung des Prozessbegleiters (Abs 2) -/

/-- Ein Termin, zu dem der Prozessbegleiter das Opfer begleiten könnte. -/
inductive Termin where
  /-- Eine Verhandlung. -/
  | verhandlung
  /-- Eine Vernehmung. -/
  | vernehmung
  /-- Ein anderer Termin (etwa eine Beratung außerhalb des Gerichts). -/
  | anderer
  deriving DecidableEq, Repr

/-- Darf der Prozessbegleiter das Opfer begleiten? Auf dessen Wunsch zu allen Verhandlungen und Vernehmungen (`besteht`); ohne Wunsch oder zu
    einem anderen Termin sagt Satz 2 nichts.
    @key p73b/abs2/satz2 -/
def darfBegleiten (wunschDesOpfers : Bool) (t : Termin) : Ausgang :=
  if !wunschDesOpfers then .nichtGeregelt
  else match t with
    | .verhandlung => .besteht
    | .vernehmung => .besteht
    | .anderer => .nichtGeregelt

/-- Hat das Gericht den Prozessbegleiter von dem Termin zu verständigen? Für Verhandlungen und Vernehmungen („diese Termine“, die Satz 2 nennt).
    @key p73b/abs2/satz3 -/
def verstaendigungPflicht (t : Termin) : Ausgang :=
  match t with
  | .verhandlung => .besteht
  | .vernehmung => .besteht
  | .anderer => .nichtGeregelt

theorem teilnahme_beispiele :
    darfBegleiten true .verhandlung = .besteht ∧ darfBegleiten true .vernehmung = .besteht ∧ darfBegleiten true .anderer = .nichtGeregelt ∧
    darfBegleiten false .verhandlung = .nichtGeregelt ∧ verstaendigungPflicht .verhandlung = .besteht ∧
    verstaendigungPflicht .vernehmung = .besteht ∧ verstaendigungPflicht .anderer = .nichtGeregelt := by decide

/-! ## Ersatz durch den Gegner und Revisor (Abs 2 Satz 4 bis 6) -/

/-- Hat das Gericht den Gegner zum Ersatz der aufgewendeten Beträge gegenüber dem Bund zu verpflichten? Nach rechtskräftiger Entscheidung über die
    Streitsache, soweit dem Gegner die Kosten auferlegt wurden oder er sie in einem Vergleich übernommen hat (der Teilumfang „soweit“ ist nicht
    modelliert). Fehlt die Rechtskraft oder sind ihm weder Kosten auferlegt noch durch Vergleich übernommen, sagt Satz 4 nichts.
    @key p73b/abs2/satz4 -/
def ersatzPflichtDesGegners (rechtskraeftigEntschieden kostenAuferlegt imVergleichUebernommen : Bool) : Ausgang :=
  if rechtskraeftigEntschieden && (kostenAuferlegt || imVergleichUebernommen) then .besteht else .nichtGeregelt

/-- Das Ende der Vier-Wochen-Frist des Gerichts: Rechtskraft plus 28 Tage, bei Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag der nächste
    andere Tag (`Regel.zpo126`, Annahme, siehe „Spannungen“).
    @key p73b/abs2/satz5 (Frist) -/
abbrev beschlussfristEnde (k : Fristkalender) (rechtskraft : Tag) : Tag :=
  AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k rechtskraft 28

/-- Hat der Revisor die Beschlussfassung zu beantragen? Wenn der Beschluss nicht innerhalb von vier Wochen nach der Rechtskraft gefasst wurde, also
    nicht gefasst ist und die Frist (am Tag `heute`) abgelaufen ist; ein am Fristende gefasster Beschluss ist rechtzeitig. Vor dem Fristende oder bei
    gefasstem Beschluss ist nichts geregelt. Ist der Beschluss erst nach dem Fristende gefasst, ist `offen`, ob noch ein Antrag zu stellen ist (Wortlaut: ja;
    Zweck: der Antrag ist gegenstandslos).
    @key p73b/abs2/satz5 -/
def revisorMussBeantragen (k : Fristkalender) (rechtskraft heute : Tag) (beschlussGefasst : Option Tag) : Ausgang :=
  match beschlussGefasst with
  | some t => if t ≤ beschlussfristEnde k rechtskraft then .nichtGeregelt else .offen
  | none => if beschlussfristEnde k rechtskraft < heute then .besteht else .nichtGeregelt

/-- Steht dem Revisor der Rekurs gegen einen Beschluss nach § 73b zu? Ja (`besteht`) für einen Beschluss nach dieser Bestimmung; für andere
    Beschlüsse sagt Satz 6 nichts.
    @key p73b/abs2/satz6 (Rekurs) -/
def revisorRekurs (beschlussNachDieserBestimmung : Bool) : Ausgang :=
  if beschlussNachDieserBestimmung then .besteht else .nichtGeregelt

/-- Hat der Revisor im Rekursverfahren Parteistellung? Ja (`besteht`) im Rekursverfahren gegen einen Beschluss nach § 73b.
    @key p73b/abs2/satz6 (Parteistellung) -/
def revisorParteistellung (imRekursverfahrenNachDieserBestimmung : Bool) : Ausgang :=
  if imRekursverfahrenNachDieserBestimmung then .besteht else .nichtGeregelt

theorem ersatz_beispiele :
    ersatzPflichtDesGegners true true false = .besteht ∧ ersatzPflichtDesGegners true false true = .besteht ∧
    ersatzPflichtDesGegners true false false = .nichtGeregelt ∧ ersatzPflichtDesGegners false true true = .nichtGeregelt := by decide

/-- Beispiele: Rechtskraft am Montag, 7. 12. 2026: vier Wochen später ist Montag, 4. 1. 2027; Rechtskraft am Dienstag, 15. 12. 2026: Dienstag, 12. 1. 2027. -/
theorem frist_vier_wochen :
    beschlussfristEnde (argKalender .offen) (tagNr 2026 12 7) = tagNr 2027 1 4 ∧
    beschlussfristEnde (argKalender .offen) (tagNr 2026 12 15) = tagNr 2027 1 12 := by
  decide +kernel

/-- Grenzfälle: Am Fristende ist der Revisor noch nicht gefordert, einen Tag danach schon; ein am Fristende gefasster Beschluss ist rechtzeitig, ein
    einen Tag später gefasster nicht. -/
theorem revisor_beispiele :
    revisorMussBeantragen (argKalender .offen) (tagNr 2026 12 7) (tagNr 2027 1 4) none = .nichtGeregelt ∧
    revisorMussBeantragen (argKalender .offen) (tagNr 2026 12 7) (tagNr 2027 1 5) none = .besteht ∧
    revisorMussBeantragen (argKalender .offen) (tagNr 2026 12 7) (tagNr 2027 1 20) (some (tagNr 2027 1 4)) = .nichtGeregelt ∧
    revisorMussBeantragen (argKalender .offen) (tagNr 2026 12 7) (tagNr 2027 1 20) (some (tagNr 2027 1 5)) = .offen := by
  decide +kernel

theorem rekurs_beispiele :
    revisorRekurs true = .besteht ∧ revisorRekurs false = .nichtGeregelt ∧
    revisorParteistellung true = .besteht ∧ revisorParteistellung false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.PsychosozialeProzessbegleitung
