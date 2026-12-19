import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Wer Kosten ersetzt und was ersetzt wird: Ergänzungen zu §§ 41, 43, 45 ZPO

Das Modul ergänzt `Kosten` um die Stellen, die dort fehlen: die Ersatzberechtigten (Gegner und der ihm beigetretene Nebenintervenient) und die Voraussetzungen für ersatzfähige Kosten (§ 41 Abs 1 Satz 1), die Bestimmung der notwendigen Kosten ohne Beweisverfahren (§ 41 Abs 1 Satz 2), die Feststellung nach Tarifen (§ 41 Abs 2), den auswärtigen Rechtsanwalt (§ 41 Abs 3 Satz 1), die ziffermäßige oder verhältnismäßige Bestimmung des zu ersetzenden Teils (§ 43 Abs 1 Satz 2) und die Kosten des Beklagten beim sofortigen Anerkenntnis (§ 45 Satz 2).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 41 (`NOR12020172`), § 43 (`NOR12020174`), § 45 (`NOR40030163`).

Zitate:
* **§ 41 ZPO:**
  * § 41 Abs 1 Satz 1: „Die in dem Rechtsstreite vollständig unterliegende Partei hat ihrem Gegner, sowie dem diesem beigetretenen Nebenintervenienten alle durch die Processführung verursachten, zur zweckentsprechenden Rechtsverfolgung oder Rechtsvertheidigung nothwendigen Kosten zu ersetzen.“
  * § 41 Abs 1 Satz 2: „Welche Kosten als nothwendig anzusehen sind, hat das Gericht bei Feststellung des Kostenbetrages ohne Zulassung eines Beweisverfahrens nach seinem von sorgfältiger Würdigung aller Umstände geleiteten Ermessen zu bestimmen.“
  * § 41 Abs 2: „Soweit das Maß der Entlohnung des Rechtsanwalts oder sonst die Höhe der Kosten durch Tarife geregelt ist, hat die Feststellung des Kostenbetrages nach diesen Tarifen zu geschehen.“
  * § 41 Abs 3 Satz 1: „Die Vorschriften des ersten Absatzes gelten insbesondere auch hinsichtlich der Kosten, welche durch die Zuziehung eines nicht am Sitze des Processgerichtes oder des ersuchten Richters wohnenden Rechtsanwalts entstanden sind.“
* **§ 43 ZPO:**
  * § 43 Abs 1 Satz 2: „Der zu ersetzende Theil kann ziffermäßig oder im Verhältnis zum Ganzen bestimmt werden.“
* **§ 45 ZPO:**
  * § 45 Satz 2: „Er hat auch die dem Beklagten durch das eingeleitete gerichtliche Verfahren verursachten Kosten zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen: die Rechtssätze, die in `Kosten` und im Vorbereitungsbericht stehen (Abfrage `ris.py judikatur "ZPO §41"`, Justiz; VwGH und VfGH nicht abgefragt).

* **OGH RS0036203:** »Mehrkosten, welche durch die Bestellung eines nicht am Sitz des Prozessgerichtes ansässigen Rechtsanwaltes entstehen, sind nur dann zu ersetzen, wenn die Partei selbst nicht am Gerichtsort wohnt, es sein denn [sic], es liegen besondere Gründe für die Bestellung des auswärtigen Rechtsanwaltes durch die am Gerichtsort wohnhafte Partei vor.« Das Modell liest das als notwendige Bedingung (`auswaertigerAnwaltNotwendig`).

## Spannungen

### Auswärtiger Anwalt: Wortlaut und Rechtssatz
**Art:** Einschränkung

**Wortlaut:** § 41 Abs 3 Satz 1 ZPO (`NOR12020172`): „Die Vorschriften des ersten Absatzes gelten insbesondere auch hinsichtlich der Kosten, welche durch die Zuziehung eines nicht am Sitze des Processgerichtes oder des ersuchten Richters wohnenden Rechtsanwalts entstanden sind.“

**Rechtsprechung:** OGH RS0036203: »Mehrkosten, welche durch die Bestellung eines nicht am Sitz des Prozessgerichtes ansässigen Rechtsanwaltes entstehen, sind nur dann zu ersetzen, wenn die Partei selbst nicht am Gerichtsort wohnt, es sein denn [sic], es liegen besondere Gründe für die Bestellung des auswärtigen Rechtsanwaltes durch die am Gerichtsort wohnhafte Partei vor.«

**Modell:** Der Wortlaut verweist nur auf die Voraussetzungen des Abs 1 (Notwendigkeit, zweckentsprechend). Der Rechtssatz fügt eine eigene notwendige Bedingung für die Mehrkosten hinzu. `auswaertigerAnwaltNotwendig` rechnet beides: Ohne die Bedingung des Rechtssatzes ist die Mehrkostenfrage ‚nein‘, mit ihr entscheidet die Notwendigkeit.

## Befunde

* **Ersatzberechtigte (`anspruch41_beispiele`):** Der Gegner der vollständig unterliegenden Partei und der Nebenintervenient, der dem Gegner beigetreten ist, haben den Anspruch; die unterliegende Partei und deren Nebenintervenient nicht; ohne vollständiges Unterliegen regelt § 41 den Anspruch nicht (§ 43).
* **Posten (`posten_beispiele`):** Ersetzt werden die durch die Prozessführung verursachten und notwendigen Kosten; fehlt eines von beiden, ist der Ersatz nach § 41 nicht geregelt; steht die Notwendigkeit offen, ist der Ausgang offen.
* **Tarife (`tarif_geht_vor`):** Soweit ein Tarif das Maß regelt, gilt der Tarifbetrag; sonst bestimmt das Gericht den Betrag nach Ermessen (Eingabe).
* **Auswärtiger Anwalt (`auswaertiger_anwalt_beispiele`):** Die Mehrkosten sind nur zu ersetzen, wenn die Partei nicht am Gerichtsort wohnt oder besondere Gründe bestehen, und auch dann nur, wenn sie notwendig sind.
* **Bestimmung des Teils (`teil_beispiele`, `teil_hoechstens_gesamt`, `bruchteil_wie_anteil`):** Der zu ersetzende Teil kann als Betrag oder als Bruchteil der Gesamtkosten bestimmt werden; der Bruchteil rechnet wie `Kosten.anteil`. Ein ziffernmäßiger Betrag über den Gesamtkosten und ein Bruchteil mit Nenner 0 oder Zähler über dem Nenner sind unmögliche Eingaben (`teilBetrag` gibt `none`), nie ein Betrag über den Gesamtkosten.
* **Beweisverfahren (`notwendigkeitsbestimmung_beispiele`):** Bei der Feststellung des Kostenbetrags ist ein Beweisverfahren ausgeschlossen, die Notwendigkeit der Kosten bestimmt das Gericht nach Ermessen (Satz 2); sonst regelt Satz 2 nichts.
* **Brücken (`anerkenntnis_wie_kosten`, `anspruch41_wie_kostenfolge`, `verlierer_beispiele`):** `anerkenntnisfolge` (§ 45 Satz 1 und 2) rechnet wie `Kosten.anerkenntnisKostenKlaeger`; der Anspruch nach § 41 Abs 1 Satz 1 ist `Kosten.kostenfolge`, angewendet auf den vollständig Unterliegenden (`verlierer`).
* **Anerkenntnis (`anerkenntnis_beispiele`):** Bei Anerkenntnis ohne Veranlassung trägt der Kläger die Prozesskosten und ersetzt dem Beklagten dessen Verfahrenskosten.

**Annahmen:** Ob Kosten ‚notwendig‘ und ‚zweckentsprechend‘ sind, ist eine Wertung (Eingabe). Wer ‚vollständig unterliegt‘, ist Eingabe. Den Betrag nach Ermessen setzt das Gericht (Eingabe). Beim Anerkenntnis sind ‚Veranlassung‘ und ‚sofort bei erster Gelegenheit‘ Wertungen.

## Mutationstest

`tools/mutiere.py`: 22 Mutanten, 16 gültig, 14 getötet, 2 überlebt, 6 ungültig. Sätze ohne brechenden Mutanten (1 von 7): `tarif_geht_vor`. Die beiden Überlebenden vertauschen die Argumente von `Wertung.und` (`postenErsatz`, `anerkenntnisfolge`); die Verknüpfung ist kommutativ (`Grundlagen.Wertung`), die Mutanten sind gleichwertig. `kostenbetrag` und `Berechtigter.seite` hatten keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (ein Zweig geändert) und von Sätzen des Moduls gebrochen (`tarif_geht_vor`, `anspruch41_beispiele`).

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def notwendigkeitsbestimmung --def teilBetrag --def verlierer`, `-j 2`):** 22 Mutanten, 16 gültig, 16 getötet, 0 überlebt, 6 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten unter diesen Definitionen: `anspruch41_beispiele`, `posten_beispiele`, `tarif_geht_vor`, `auswaertiger_anwalt_beispiele`, `anerkenntnis_beispiele`, `anerkenntnis_wie_kosten` (sie prüfen Definitionen, die dieser Lauf nicht mutiert hat, oder sind Beweise über alle Eingaben); `teil_hoechstens_gesamt`, `teil_beispiele`, `notwendigkeitsbestimmung_beispiele` und `verlierer_beispiele` brechen Mutanten.

## Nicht modelliert

* Das Ermessen selbst, mit dem das Gericht die Notwendigkeit der Kosten bestimmt (‚sorgfältige Würdigung aller Umstände‘), ist die Eingabe `notwendig`; modelliert ist der Ausschluss des Beweisverfahrens (`notwendigkeitsbestimmung`).
* Die Höhe der Tarife (RATG, AHK) und der Kostenbetrag selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41, 43, 45 ZPO, OGH RS0036203 | `tarif_geht_vor`, `bruchteil_wie_anteil`, `anerkenntnis_beispiele`

namespace AustrianLawLean.ZPO.Kostenersatz41

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Seite im Rechtsstreit. -/
inductive Seite where
  | klaeger
  | beklagter
  deriving DecidableEq, Repr

/-- Wer einen Kostenersatz verlangt: eine Partei oder ein Nebenintervenient (er tritt einer Seite bei). -/
inductive Berechtigter where
  | partei (s : Seite)
  /-- Nebenintervenient, der der Seite `s` beigetreten ist. -/
  | nebenintervenient (s : Seite)
  deriving DecidableEq, Repr

/-- Die Seite, der der Berechtigte angehört. -/
def Berechtigter.seite : Berechtigter → Seite
  | .partei s => s
  | .nebenintervenient s => s

/-- § 41 Abs 1 Satz 1: Die vollständig unterliegende Partei ersetzt ihrem Gegner und dem diesem beigetretenen Nebenintervenienten die Kosten.
    `verlierer` ist die vollständig unterliegende Seite (`none`, wenn keine Seite vollständig unterliegt: dann regelt § 41 den Anspruch nicht,
    § 43 gilt). Die unterliegende Seite selbst und ihr Nebenintervenient sind vom Wortlaut nicht erfasst (‚nicht geregelt‘).
    * @key p41/abs1/satz1 -/
def anspruch41 (verlierer : Option Seite) (b : Berechtigter) : Ausgang :=
  match verlierer with
  | none => .nichtGeregelt
  | some v => if b.seite = v then .nichtGeregelt else .besteht

/-- Die vollständig unterliegende Seite nach dem Ausgang des Streits (§ 41 Abs 1 Satz 1), wie `Kosten.kostenfolge` sie unterscheidet: der Beklagte, wenn der
    Kläger mit dem ganzen Klagebetrag durchdringt (`klagebetrag ≤ zugesprochen`), der Kläger, wenn nichts zugesprochen wird; bei teilweisem Erfolg keine
    (`none`: dann gilt § 43).
    * @key p41/abs1/satz1 -/
def verlierer (klagebetrag zugesprochen : Nat) : Option Seite :=
  if klagebetrag ≤ zugesprochen then some .beklagter
  else if zugesprochen = 0 then some .klaeger
  else none

/-- Ein Kostenposten. -/
structure Posten where
  betrag : Nat
  /-- Durch die Prozessführung verursacht? -/
  verursacht : Wertung
  /-- Zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendig? -/
  notwendig : Wertung
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Satz 1: Der Posten ist zu ersetzen, wenn er durch die Prozessführung verursacht und notwendig ist (beides). Fehlt eines von beiden
    feststehend, ist der Ersatz nach § 41 nicht geregelt; ist es offen und keines fehlt, ist der Ausgang offen.
    * @key p41/abs1/satz1 -/
def postenErsatz (p : Posten) : Ausgang :=
  match Wertung.und p.verursacht p.notwendig with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Die Bestimmung der notwendigen Kosten durch das Gericht (§ 41 Abs 1 Satz 2). -/
structure Notwendigkeitsbestimmung where
  /-- Ein Beweisverfahren über die Notwendigkeit der Kosten: `ausgeschlossen` bei der Feststellung des Kostenbetrages. -/
  beweisverfahren : Ausgang
  /-- Das Gericht bestimmt die notwendigen Kosten nach seinem von sorgfältiger Würdigung aller Umstände geleiteten Ermessen. -/
  nachErmessen : Ausgang
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Satz 2: Welche Kosten als notwendig anzusehen sind, bestimmt das Gericht **bei Feststellung des Kostenbetrages** ohne Zulassung eines
    Beweisverfahrens nach seinem Ermessen: Das Beweisverfahren ist dann `ausgeschlossen`, die Bestimmung nach Ermessen `besteht`. Wird kein Kostenbetrag
    festgestellt (`beiFeststellungDesKostenbetrags` falsch), sagt der Satz nichts (‚nicht geregelt‘). Das Ermessen selbst ist die Eingabe `Posten.notwendig`.
    * @key p41/abs1/satz2 -/
def notwendigkeitsbestimmung (beiFeststellungDesKostenbetrags : Bool) : Notwendigkeitsbestimmung :=
  if beiFeststellungDesKostenbetrags then { beweisverfahren := .ausgeschlossen, nachErmessen := .besteht }
  else { beweisverfahren := .nichtGeregelt, nachErmessen := .nichtGeregelt }

/-- § 41 Abs 2: Soweit ein Tarif das Maß der Entlohnung oder die Höhe der Kosten regelt, gilt der Tarifbetrag; sonst der vom Gericht nach Ermessen
    bestimmte Betrag (Eingabe).
    * @key p41/abs2 -/
def kostenbetrag (tarif : Option Nat) (ermessensbetrag : Nat) : Nat :=
  match tarif with
  | some t => t
  | none => ermessensbetrag

/-- § 41 Abs 3 Satz 1 (mit OGH RS0036203): Sind die Mehrkosten eines nicht am Sitz des Prozessgerichts (oder ersuchten Richters) wohnenden Anwalts
    notwendig? Notwendige Bedingung ist, dass die Partei selbst nicht am Gerichtsort wohnt oder besondere Gründe bestehen; dann entscheidet
    die Notwendigkeit nach Abs 1 (Eingabe `notwendig`).
    * @key p41/abs3/satz1 -/
def auswaertigerAnwaltNotwendig (parteiWohntAmGerichtsort besondereGruende : Bool) (notwendig : Wertung) : Wertung :=
  if !parteiWohntAmGerichtsort || besondereGruende then notwendig else .nein

/-- § 43 Abs 1 Satz 2: Der zu ersetzende Teil, bestimmt entweder ziffermäßig oder im Verhältnis zum Ganzen. -/
inductive Teil where
  | ziffermaessig (betrag : Nat)
  /-- Bruchteil `zaehler` von `nenner` der Gesamtkosten. -/
  | verhaeltnis (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- Der zu ersetzende Betrag bei gegebenen Gesamtkosten (der Bruchteil abgerundet, wie bei `Kosten.anteil`). Ein unmöglicher Teil gibt `none`: ein Nenner 0,
    ein Zähler über dem Nenner (mehr als das Ganze) und ein ziffermäßiger Betrag über den Gesamtkosten; die Eingabe wird abgefangen, nicht still gedeckelt.
    * @key p43/abs1/satz2 -/
def teilBetrag (gesamt : Nat) : Teil → Option Nat
  | .ziffermaessig b => if b ≤ gesamt then some b else none
  | .verhaeltnis z n => if n = 0 ∨ n < z then none else some (gesamt * z / n)

/-- § 45 Satz 1 und 2: Die Folge eines sofortigen Anerkenntnisses ohne Veranlassung: Die Prozesskosten fallen dem Kläger zur Last, und er ersetzt
    dem Beklagten dessen durch das eingeleitete Verfahren verursachte Kosten. -/
structure Anerkenntnisfolge where
  /-- Besteht die Folge des § 45 (Kläger trägt die Prozesskosten und ersetzt dem Beklagten dessen Kosten)? -/
  folge : Ausgang
  /-- Der Betrag, den der Kläger dem Beklagten zu ersetzen hat; nur bei bestehender Folge (`none`: kein Betrag nach § 45). -/
  ersatzAnBeklagten : Option Nat
  deriving DecidableEq, Repr

/-- § 45: Hat der Beklagte keine Veranlassung zur Klage gegeben und sofort bei erster Gelegenheit anerkannt, trägt der Kläger die Prozesskosten
    (Satz 1) und ersetzt dem Beklagten dessen Verfahrenskosten (Satz 2). Fehlt eine Voraussetzung feststehend, regelt § 45 nichts (‚nicht geregelt‘);
    ist eine offen und keine fehlt, ist der Ausgang offen (der Betrag dann `none`, ebenso wenn § 45 nichts regelt). Die Folge nach Satz 1 rechnet
    dasselbe wie `Kosten.anerkenntnisKostenKlaeger` (Satz `anerkenntnis_wie_kosten`, für Tatsachen als Wahrheitswerte).
    * @key p45/t1/satz1
    * @key p45/t1/satz2 -/
def anerkenntnisfolge (keineVeranlassung sofortAnerkannt : Wertung) (beklagtenkosten : Nat) : Anerkenntnisfolge :=
  match Wertung.und keineVeranlassung sofortAnerkannt with
  | .ja => { folge := .besteht, ersatzAnBeklagten := some beklagtenkosten }
  | .nein => { folge := .nichtGeregelt, ersatzAnBeklagten := none }
  | .offen => { folge := .offen, ersatzAnBeklagten := none }

theorem anspruch41_beispiele :
    anspruch41 (some .klaeger) (.partei .beklagter) = .besteht ∧
    anspruch41 (some .klaeger) (.nebenintervenient .beklagter) = .besteht ∧
    anspruch41 (some .klaeger) (.partei .klaeger) = .nichtGeregelt ∧
    anspruch41 (some .klaeger) (.nebenintervenient .klaeger) = .nichtGeregelt ∧
    anspruch41 none (.partei .beklagter) = .nichtGeregelt := by
  decide

theorem posten_beispiele :
    postenErsatz ⟨100, .ja, .ja⟩ = .besteht ∧ postenErsatz ⟨100, .nein, .ja⟩ = .nichtGeregelt ∧
    postenErsatz ⟨100, .ja, .nein⟩ = .nichtGeregelt ∧ postenErsatz ⟨100, .ja, .offen⟩ = .offen ∧
    postenErsatz ⟨100, .nein, .offen⟩ = .nichtGeregelt := by
  decide

theorem tarif_geht_vor (t e : Nat) : kostenbetrag (some t) e = t ∧ kostenbetrag none e = e := by
  simp [kostenbetrag]

theorem auswaertiger_anwalt_beispiele :
    auswaertigerAnwaltNotwendig false false .ja = .ja ∧ auswaertigerAnwaltNotwendig true false .ja = .nein ∧
    auswaertigerAnwaltNotwendig true true .ja = .ja ∧ auswaertigerAnwaltNotwendig true true .nein = .nein ∧
    auswaertigerAnwaltNotwendig true false .offen = .nein ∧ auswaertigerAnwaltNotwendig false false .offen = .offen := by
  decide

theorem teil_beispiele :
    teilBetrag 1000 (.ziffermaessig 300) = some 300 ∧ teilBetrag 1000 (.verhaeltnis 1 4) = some 250 ∧
    teilBetrag 1000 (.verhaeltnis 1 3) = some 333 ∧ teilBetrag 1000 (.verhaeltnis 1 0) = none ∧
    teilBetrag 1000 (.ziffermaessig 1000) = some 1000 ∧ teilBetrag 1000 (.ziffermaessig 1001) = none ∧
    teilBetrag 1000 (.verhaeltnis 4 4) = some 1000 ∧ teilBetrag 1000 (.verhaeltnis 5 4) = none ∧
    teilBetrag 1000 (.verhaeltnis 0 4) = some 0 := by
  decide

theorem bruchteil_wie_anteil (g z n : Nat) (hn : n ≠ 0) (hz : z ≤ n) :
    teilBetrag g (.verhaeltnis z n) = some (AustrianLawLean.ZPO.Kosten.anteil g z n) := by
  have h : ¬ (n = 0 ∨ n < z) := by omega
  simp [teilBetrag, AustrianLawLean.ZPO.Kosten.anteil, h]

/-- Ein zu ersetzender Teil ist nie größer als die Gesamtkosten. -/
theorem teil_hoechstens_gesamt (g : Nat) (t : Teil) (x : Nat) (h : teilBetrag g t = some x) : x ≤ g := by
  cases t with
  | ziffermaessig b =>
    simp only [teilBetrag] at h
    split at h
    · cases h; assumption
    · cases h
  | verhaeltnis z n =>
    simp only [teilBetrag] at h
    split at h
    · cases h
    · rename_i hc
      cases h
      have hzn : z ≤ n := by omega
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm n g]; exact Nat.mul_le_mul_left g hzn)

theorem anerkenntnis_beispiele :
    anerkenntnisfolge .ja .ja 500 = { folge := .besteht, ersatzAnBeklagten := some 500 } ∧
    anerkenntnisfolge .nein .ja 500 = { folge := .nichtGeregelt, ersatzAnBeklagten := none } ∧
    anerkenntnisfolge .ja .offen 500 = { folge := .offen, ersatzAnBeklagten := none } ∧
    anerkenntnisfolge .nein .offen 500 = { folge := .nichtGeregelt, ersatzAnBeklagten := none } := by
  decide

theorem notwendigkeitsbestimmung_beispiele :
    notwendigkeitsbestimmung true = { beweisverfahren := .ausgeschlossen, nachErmessen := .besteht } ∧
    notwendigkeitsbestimmung false = { beweisverfahren := .nichtGeregelt, nachErmessen := .nichtGeregelt } := by
  decide

/-- Brücke zu `Kosten.anerkenntnisKostenKlaeger`: Für Tatsachen als Wahrheitswerte (keine Veranlassung, sofort anerkannt) besteht die Folge des § 45 genau
    dann, wenn der Kläger nach `Kosten.anerkenntnisKostenKlaeger` die Kosten trägt. -/
theorem anerkenntnis_wie_kosten (veranlassung sofort : Bool) (kosten : Nat) :
    (anerkenntnisfolge (Wertung.ofBool !veranlassung) (Wertung.ofBool sofort) kosten).folge = .besteht ↔
      AustrianLawLean.ZPO.Kosten.anerkenntnisKostenKlaeger veranlassung sofort = true := by
  cases veranlassung <;> cases sofort <;>
    simp [anerkenntnisfolge, AustrianLawLean.ZPO.Kosten.anerkenntnisKostenKlaeger, Wertung.ofBool, Wertung.und]

/-- Brücke zu `Kosten.kostenfolge`: Dringt der Kläger voll durch, ersetzt der Beklagte alles, und der Gegner (der Kläger) hat den Anspruch nach § 41; wird
    nichts zugesprochen, ersetzt der Kläger alles, und der Beklagte hat den Anspruch. -/
theorem anspruch41_wie_kostenfolge (k z : Nat) (e : AustrianLawLean.ZPO.Kosten.Ermessen) :
    (k ≤ z → AustrianLawLean.ZPO.Kosten.kostenfolge k z e = .beklagterErsetztAlles ∧
      anspruch41 (verlierer k z) (.partei .klaeger) = .besteht) ∧
    (z < k → z = 0 → AustrianLawLean.ZPO.Kosten.kostenfolge k z e = .klaegerErsetztAlles ∧
      anspruch41 (verlierer k z) (.partei .beklagter) = .besteht) ∧
    (0 < z → z < k → verlierer k z = none ∧ ∀ b, anspruch41 (verlierer k z) b = .nichtGeregelt) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    simp [AustrianLawLean.ZPO.Kosten.kostenfolge, verlierer, anspruch41, Berechtigter.seite, h]
  · intro h h0
    have hk : k ≠ 0 := by omega
    simp [AustrianLawLean.ZPO.Kosten.kostenfolge, verlierer, anspruch41, Berechtigter.seite, h0, hk]
  · intro h0 h
    have h' : ¬ k ≤ z := by omega
    have h0' : z ≠ 0 := by omega
    simp [verlierer, anspruch41, h', h0']

theorem verlierer_beispiele :
    verlierer 1000 1000 = some .beklagter ∧ verlierer 1000 0 = some .klaeger ∧ verlierer 1000 400 = none := by
  decide

end AustrianLawLean.ZPO.Kostenersatz41
