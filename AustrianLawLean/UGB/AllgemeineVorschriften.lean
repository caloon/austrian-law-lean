import AustrianLawLean.Grundlagen.Wertung

/-!
# Seehandel: Veräußerung, Zubehör, Reparaturunfähigkeit und Heimatshafen (§§ 474, 476 bis 480 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 474 (`NOR12021903`), § 476 (`NOR12022007`), § 477 (`NOR12022008`), § 478 (`NOR12022009`), § 479 (`NOR12022010`), § 480 (`NOR12022011`).

Fünftes Buch „Seehandel“, Erster Abschnitt „Allgemeine Vorschriften“. § 474 trägt im RIS die Anmerkung, er sei durch Art. 1 Z 2, dRGBl. I S 1609/1940 aufgehoben; die §§ 476 bis 480 stehen im RIS in der geltenden Fassung (Inkrafttreten 1. 3. 1939) ohne einen solchen Vermerk. Wie weit die Aufhebung von 1940 reicht und ob und wo die §§ 476 ff in Österreich noch angewandt werden, ist nicht geprüft; die Seite „Fehler im Gesetz“ zu § 5 UGB (`ugb-5-satz-2-fuenftes-buch`) nennt das Fünfte Buch aufgehoben. Das Modell rechnet die Vorschriften nach ihrem Text und trifft keine Aussage über ihre Geltung. Modelliert ist, wem bei der Veräußerung eines Schiffes oder einer Schiffspart während der Reise der Gewinn oder Verlust der laufenden Reise zufällt (§ 476), dass die persönlichen Verpflichtungen des Veräußerers gegen Dritte unberührt bleiben (§ 477), was als Zubehör eines Schiffes gilt (§ 478), wann ein seeuntüchtig gewordenes Schiff als reparaturunfähig oder reparaturunwürdig gilt (§ 479) und was der Heimatshafen ist und wie weit Landesgesetze die Vorschriften auf andere Häfen des Reviers ausdehnen können (§ 480). Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung fehlt feststehend.

Zitate:
* **§ 474 UGB:**
* **§ 476 UGB:**
  * § 476: „Wird ein Schiff oder eine Schiffspart veräußert, während sich das Schiff auf der Reise befindet, so ist im Verhältnisse zwischen dem Veräußerer und dem Erwerber in Ermangelung einer anderen Vereinbarung anzunehmen, daß dem Erwerber der Gewinn der laufenden Reise gebühre oder der Verlust der laufenden Reise zur Last falle.“
* **§ 477 UGB:**
  * § 477: „Durch die Veräußerung eines Schiffes oder einer Schiffspart wird in den persönlichen Verpflichtungen des Veräußerers gegen Dritte nichts geändert.“
* **§ 478 UGB:**
  * § 478 Abs 1: „Zubehör eines Schiffes sind auch die Schiffsboote.“
  * § 478 Abs 2: „Im Zweifel werden Gegenstände, die in das Schiffsinventar eingetragen sind, als Zubehör des Schiffes angesehen.“
* **§ 479 UGB:**
  * § 479 Satz 1: „Im Sinne dieses fünften Buches gilt ein seeuntüchtig gewordenes Schiff:“
  * § 479 Z 1: „als reparaturunfähig, wenn die Reparatur des Schiffes überhaupt nicht möglich ist oder an dem Orte, wo sich das Schiff befindet, nicht bewerkstelligt, das Schiff auch nicht nach dem Hafen, wo die Reparatur auszuführen wäre, gebracht werden kann;“
  * § 479 Z 2 Satz 1: „als reparaturunwürdig, wenn die Kosten der Reparatur ohne Abzug für den Unterschied zwischen alt und neu mehr betragen würden als drei Vierteile seines früheren Wertes.“
  * § 479 Z 2 Satz 2: „Ist die Seeuntüchtigkeit während einer Reise eingetreten, so gilt als der frühere Wert derjenige, welchen das Schiff bei dem Antritte der Reise gehabt hat, in den übrigen Fällen derjenige, welchen das Schiff, bevor es seeuntüchtig geworden ist, gehabt oder bei gehöriger Ausrüstung gehabt haben würde.“
* **§ 480 UGB:**
  * § 480 Abs 1: „Als Heimatshafen des Schiffes gilt der Hafen, von welchem aus die Seefahrt mit dem Schiffe betrieben wird.“
  * § 480 Abs 2: „Die Vorschriften dieses Gesetzbuchs, welche sich auf den Aufenthalt des Schiffes im Heimatshafen beziehen, können durch die Landesgesetze auf alle oder einige Häfen des Reviers des Heimatshafens ausgedehnt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 474, § 476, § 477, § 478, § 479 und § 480 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §474“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 474 trägt die Anmerkung der Aufhebung, die §§ 476 bis 480 nicht. Ob das Fünfte Buch insgesamt noch gilt, ist hier nicht geprüft (Materialien und die Fassung der Verordnung von 1940 nicht gelesen); die Module zum Fünften Buch rechnen den RIS-Text, ohne Aussage zur Geltung.
* § 476 sagt „in Ermangelung einer anderen Vereinbarung anzunehmen“: eine Auslegungsregel. Mit Vereinbarung bestimmt diese, was dem Erwerber gebührt; das Modell nimmt den vereinbarten Anteil des Erwerbers als Eingabe. „der Gewinn der laufenden Reise“ nennt das Ergebnis der ganzen laufenden Reise (nicht nur des Teils nach der Veräußerung); das Modell rechnet es als eine Zahl, die der Aufrufer angibt. Wird das Schiff nicht während der Reise veräußert, sagt § 476 nichts (`none`).
* § 477 sagt „wird in den persönlichen Verpflichtungen des Veräußerers gegen Dritte nichts geändert“; was mit Verpflichtungen geschieht, die dingliche Rechte am Schiff betreffen, oder ob der Erwerber zusätzlich haftet, sagt der Text nicht.
* § 478 Abs 2 sagt „Im Zweifel“: Die Vermutung gilt, solange der Zweifel nicht ausgeräumt ist; wer den Gegenbeweis führen muss und wann der Zweifel ausgeräumt ist, sagt der Text nicht (Wertung als Eingabe). Für Gegenstände, die nicht im Schiffsinventar stehen, sagt Abs 2 nichts (`offen`).
* § 479 Z 1 nennt drei Fälle, in denen die Reparatur nicht möglich ist: überhaupt nicht, oder nicht am Ort und das Schiff kann auch nicht zum Hafen gebracht werden, wo die Reparatur auszuführen wäre; was „möglich“ und „bewerkstelligt“ heißt (wirtschaftlich oder technisch), sagt der Text nicht (Tatsachen als Eingabe). § 479 sagt „gilt … als reparaturunfähig, wenn“; ob in anderen Fällen ebenfalls Reparaturunfähigkeit angenommen wird, sagt der Text nicht (`offen`, nicht `nein`).
* § 479 Z 2 Satz 2 sagt für den früheren Wert außerhalb einer Reise: „derjenige, welchen das Schiff, bevor es seeuntüchtig geworden ist, gehabt oder bei gehöriger Ausrüstung gehabt haben würde“. Welcher der beiden Werte (der tatsächliche oder der bei gehöriger Ausrüstung) maßgebend ist, wenn sie verschieden sind, sagt der Text nicht: Das Modell rechnet beide; stimmen die Ergebnisse überein, steht es fest, sonst ist es `offen` (`unwuerdig_wert_lesarten_beispiele`). Der Satz 2 für die Seeuntüchtigkeit „während einer Reise“ nennt den Wert beim Antritt der Reise.
* § 480 Abs 1 spricht von „der Hafen, von welchem aus die Seefahrt mit dem Schiffe betrieben wird“ im Singular; werden mehrere Häfen genannt oder keiner, sagt der Text nichts (`none`). Abs 2 sagt „alle oder einige Häfen des Reviers“: Ob ein Landesgesetz dies bestimmt hat, ist eine Eingabe; für Häfen außerhalb des Reviers sagt Abs 2 nichts.

## Befunde

* **Gewinn und Verlust der laufenden Reise (`laufende_reise_gdw`, `laufende_reise_summe`, `laufende_reise_beispiele`):** Ohne andere Vereinbarung trägt der Erwerber das ganze Ergebnis der laufenden Reise, ob Gewinn oder Verlust; mit Vereinbarung gilt der vereinbarte Anteil, und die beiden Anteile ergeben immer das Ergebnis der Reise; wird nicht während der Reise veräußert, sagt § 476 nichts.
* **Persönliche Verpflichtungen (`verpflichtung_beispiele`):** Die persönlichen Verpflichtungen des Veräußerers gegen Dritte bestehen nach der Veräußerung fort; andere Verpflichtungen sagt § 477 nichts.
* **Zubehör (`zubehoer_beispiele`, `boote_immer_zubehoer`):** Schiffsboote sind Zubehör, auch ohne Eintragung; eingetragene Gegenstände im Zweifel auch, solange der Zweifel nicht ausgeräumt ist.
* **Reparaturunfähig (`reparaturunfaehig_beispiele`):** Ein seeuntüchtig gewordenes Schiff gilt als reparaturunfähig, wenn die Reparatur überhaupt nicht möglich ist oder weder am Ort bewerkstelligt noch das Schiff zum Hafen gebracht werden kann.
* **Reparaturunwürdig (`unwuerdig_grenze`, `unwuerdig_wert_lesarten_beispiele`, `unwuerdig_beispiele`):** Reparaturunwürdig ist es, wenn die Kosten ohne Abzug mehr als drei Viertel des früheren Werts betragen: genau drei Viertel genügen nicht (75 000 Cent bei 100 000 Cent Wert), ein Cent mehr genügt; bei verschiedenen möglichen Werten außerhalb einer Reise ist es offen, sobald die Werte verschieden ausgehen.
* **Heimatshafen (`heimatshafen_beispiele`, `vorschriften_hafen_beispiele`):** Heimatshafen ist der einzige Hafen, von dem aus die Seefahrt betrieben wird; Vorschriften über den Aufenthalt im Heimatshafen gelten dort, in anderen Häfen des Reviers nur, wenn ein Landesgesetz sie darauf ausdehnt.

**Annahmen:**
* Beträge in ganzen Cent (Gewinn positiv, Verlust negativ). Häfen sind Namen (Zeichenketten).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; die Geltung des Fünften Buches ist nicht geprüft (siehe Kopf).

## Nicht modelliert

* Das Ergebnis einer Reise im Einzelnen (Berechnung von Gewinn und Verlust), dingliche Rechte am Schiff, die Eintragung ins Schiffsinventar, die Bewertung von Schiffen, die Bedeutung von Reparaturunfähigkeit und Reparaturunwürdigkeit für andere Vorschriften des Fünften Buches und der Inhalt der Landesgesetze nach § 480 Abs 2.

* @nicht-modelliert p474/t1: Aufgehobene Bestimmung (im RIS-Text als „Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940“ vermerkt), ohne Rechtsfolge, Zahl, Frist oder Ausnahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 474, 476 bis 480 UGB (Seehandel: Gewinn und Verlust der laufenden Reise, Zubehör, reparaturunfähig und reparaturunwürdig mit drei Vierteln des Werts, Heimatshafen) | `laufende_reise_gdw`, `laufende_reise_summe`, `boote_immer_zubehoer`, `unwuerdig_grenze`, `unwuerdig_wert_lesarten_beispiele`, `reparaturunfaehig_beispiele`, `heimatshafen_beispiele`

namespace AustrianLawLean.UGB.AllgemeineVorschriften

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 476: Gewinn und Verlust der laufenden Reise -/

/-- Die Aufteilung des Ergebnisses der laufenden Reise in Cent (Gewinn positiv, Verlust negativ). -/
structure Reiseaufteilung where
  erwerberCent : Int
  veraeussererCent : Int
  deriving DecidableEq, Repr

/-- § 476: Wird ein Schiff oder eine Schiffspart veräußert, während sich das Schiff auf der Reise befindet, so ist im Verhältnis zwischen dem Veräußerer und dem Erwerber in Ermangelung einer anderen Vereinbarung anzunehmen, dass dem Erwerber der Gewinn der laufenden Reise gebühre oder der Verlust zur Last falle: Ohne Vereinbarung trägt der Erwerber das ganze Ergebnis; mit Vereinbarung gilt der vereinbarte Anteil des Erwerbers (Eingabe) und der Rest fällt dem Veräußerer zu; wird nicht während der Reise veräußert, sagt § 476 nichts (`none`).
    @key p476/t1 -/
def laufendeReise (veraeussertWaehrendDerReise : Bool) (ergebnisCent : Int) (vereinbarterAnteilDesErwerbersCent : Option Int) : Option Reiseaufteilung :=
  if veraeussertWaehrendDerReise then
    match vereinbarterAnteilDesErwerbersCent with
    | none => some ⟨ergebnisCent, 0⟩
    | some x => some ⟨x, ergebnisCent - x⟩
  else none

/-- **Befund (§ 476):** Ohne Vereinbarung und bei Veräußerung während der Reise trägt der Erwerber das ganze Ergebnis, der Veräußerer nichts; ohne Veräußerung während der Reise ist nichts bestimmt. -/
theorem laufende_reise_gdw (e : Int) :
    laufendeReise true e none = some ⟨e, 0⟩ ∧ laufendeReise false e none = none := by
  simp [laufendeReise]

/-- **Befund (§ 476):** Die beiden Anteile ergeben immer das Ergebnis der Reise (Gewinn und Verlust werden vollständig zugeordnet). -/
theorem laufende_reise_summe (v : Bool) (e : Int) (x : Option Int) (r : Reiseaufteilung) (h : laufendeReise v e x = some r) :
    r.erwerberCent + r.veraeussererCent = e := by
  unfold laufendeReise at h
  split at h
  · cases x with
    | none => cases h; simp
    | some y => cases h; simp; omega
  · cases h

/-- Beispiele: Gewinn 10 000 Cent und Verlust 5 000 Cent fallen ohne Vereinbarung dem Erwerber zu; mit Vereinbarung der Hälfte wird geteilt; ohne Veräußerung während der Reise nichts. -/
theorem laufende_reise_beispiele :
    laufendeReise true 10000 none = some ⟨10000, 0⟩ ∧ laufendeReise true (-5000) none = some ⟨-5000, 0⟩ ∧
    laufendeReise true 10000 (some 5000) = some ⟨5000, 5000⟩ ∧ laufendeReise true (-5000) (some (-2500)) = some ⟨-2500, -2500⟩ ∧
    laufendeReise true 10000 (some 0) = some ⟨0, 10000⟩ ∧ laufendeReise false 10000 none = none := by decide

/-! ## § 477: Persönliche Verpflichtungen des Veräußerers -/

/-- § 477: Durch die Veräußerung eines Schiffes oder einer Schiffspart wird in den persönlichen Verpflichtungen des Veräußerers gegen Dritte nichts geändert: Wurde veräußert und besteht eine persönliche Verpflichtung gegen einen Dritten, bleibt sie bestehen (`ja`); sonst sagt § 477 nichts (`offen`).
    @key p477/t1 -/
def verpflichtungBleibtBestehen (veraeussert persoenlicheVerpflichtungGegenDritte : Bool) : Wertung :=
  if veraeussert && persoenlicheVerpflichtungGegenDritte then .ja else .offen

theorem verpflichtung_beispiele :
    verpflichtungBleibtBestehen true true = .ja ∧ verpflichtungBleibtBestehen true false = .offen ∧
    verpflichtungBleibtBestehen false true = .offen ∧ verpflichtungBleibtBestehen false false = .offen := by decide

/-! ## § 478: Zubehör -/

/-- Der Gegenstand, dessen Zubehöreigenschaft geprüft wird: ein Schiffsboot oder ein anderer Gegenstand. -/
inductive Gegenstand where
  | schiffsboot
  | andererGegenstand
  deriving DecidableEq, Repr

/-- § 478 Abs 1 und 2: Zubehör eines Schiffes sind auch die Schiffsboote (`ja`, ob eingetragen oder nicht); im Zweifel werden Gegenstände, die in das Schiffsinventar eingetragen sind, als Zubehör angesehen (`ja`, solange der Zweifel nicht ausgeräumt ist, das heißt die Vermutung nicht widerlegt ist); ist die Vermutung widerlegt oder offen, und für nicht eingetragene Gegenstände, sagt § 478 nichts (`offen`).
    @key p478/abs1, p478/abs2 -/
def zubehoer (g : Gegenstand) (imSchiffsinventarEingetragen : Bool) (vermutungWiderlegt : Wertung := .offen) : Wertung :=
  match g with
  | .schiffsboot => .ja
  | .andererGegenstand =>
    if imSchiffsinventarEingetragen then (match vermutungWiderlegt with | .nein => .ja | _ => .offen) else .offen

/-- **Befund (§ 478 Abs 1):** Ein Schiffsboot ist Zubehör, gleichgültig, ob es eingetragen ist und ob eine Vermutung widerlegt ist. -/
theorem boote_immer_zubehoer (i : Bool) (w : Wertung) : zubehoer .schiffsboot i w = .ja := rfl

theorem zubehoer_beispiele :
    zubehoer .andererGegenstand true .nein = .ja ∧ zubehoer .andererGegenstand true .ja = .offen ∧
    zubehoer .andererGegenstand true .offen = .offen ∧ zubehoer .andererGegenstand false .nein = .offen ∧
    zubehoer .schiffsboot false .ja = .ja := by decide

/-! ## § 479: Reparaturunfähig und reparaturunwürdig -/

/-- § 479 Satz 1 und Z 1: Ein seeuntüchtig gewordenes Schiff gilt als reparaturunfähig (`ja`), wenn die Reparatur überhaupt nicht möglich ist oder an dem Ort, wo sich das Schiff befindet, nicht bewerkstelligt und das Schiff auch nicht nach dem Hafen gebracht werden kann, wo die Reparatur auszuführen wäre; sonst (und bei einem nicht seeuntüchtig gewordenen Schiff) sagt § 479 nichts (`offen`).
    @key p479/t1/satz1, p479/z1 -/
def reparaturunfaehig (seeuntuechtigGeworden reparaturUeberhauptMoeglich amOrtBewerkstelligbar zumReparaturhafenBringbar : Bool) : Wertung :=
  if seeuntuechtigGeworden && (!reparaturUeberhauptMoeglich || (!amOrtBewerkstelligbar && !zumReparaturhafenBringbar)) then .ja else .offen

theorem reparaturunfaehig_beispiele :
    reparaturunfaehig true false true true = .ja ∧ reparaturunfaehig true true false false = .ja ∧
    reparaturunfaehig true true false true = .offen ∧ reparaturunfaehig true true true false = .offen ∧
    reparaturunfaehig true true true true = .offen ∧ reparaturunfaehig false false false false = .offen := by decide

/-- § 479 Z 2 Satz 1: Die Kosten der Reparatur ohne Abzug für den Unterschied zwischen alt und neu betragen mehr als drei Vierteile des früheren Wertes (beides in Cent): strikt größer, genau drei Viertel genügen nicht.
    @key p479/z2/satz1 -/
def kostenUeberDreiViertel (reparaturkostenOhneAbzugCent fruehererWertCent : Nat) : Bool :=
  decide (3 * fruehererWertCent < 4 * reparaturkostenOhneAbzugCent)

/-- Zwei Lesarten: Stimmen sie überein, steht das Ergebnis fest, sonst ist es `offen`. -/
def lesartenGleich (a b : Wertung) : Wertung := if a = b then a else .offen

/-- `ja`, wenn die Bedingung erfüllt ist, sonst `offen` (eine hinreichende Bedingung, kein Umkehrschluss). -/
def jaOderOffen (b : Bool) : Wertung := if b then .ja else .offen

/-- § 479 Z 2 Satz 1 und 2: Ein seeuntüchtig gewordenes Schiff gilt als reparaturunwürdig (`ja`), wenn die Kosten der Reparatur ohne Abzug mehr betragen als drei Vierteile des früheren Wertes. Der frühere Wert ist bei Seeuntüchtigkeit während einer Reise der Wert beim Antritt der Reise, sonst der Wert, den das Schiff, bevor es seeuntüchtig geworden ist, gehabt oder bei gehöriger Ausrüstung gehabt haben würde (zwei mögliche Werte: beide Lesarten werden gerechnet, bei verschiedenem Ergebnis ist es `offen`); sonst sagt § 479 nichts (`offen`).
    @key p479/z2/satz1, p479/z2/satz2 -/
def reparaturunwuerdig (seeuntuechtigGeworden : Bool) (kostenOhneAbzugCent : Nat) (waehrendEinerReise : Bool)
    (wertBeiAntrittDerReiseCent wertVorDerSeeuntuechtigkeitCent wertBeiGehoerigerAusruestungCent : Nat) : Wertung :=
  if seeuntuechtigGeworden then
    if waehrendEinerReise then jaOderOffen (kostenUeberDreiViertel kostenOhneAbzugCent wertBeiAntrittDerReiseCent)
    else lesartenGleich (jaOderOffen (kostenUeberDreiViertel kostenOhneAbzugCent wertVorDerSeeuntuechtigkeitCent))
      (jaOderOffen (kostenUeberDreiViertel kostenOhneAbzugCent wertBeiGehoerigerAusruestungCent))
  else .offen

/-- Grenzfälle (beidseitig, Wert 100 000 Cent, Seeuntüchtigkeit während einer Reise): Kosten genau drei Viertel (75 000) genügen nicht, ein Cent mehr (75 001) genügt; bei einem Wert von null genügt jede Reparatur mit Kosten ab einem Cent; bei Kosten von null nie. -/
theorem unwuerdig_grenze :
    kostenUeberDreiViertel 75000 100000 = false ∧ kostenUeberDreiViertel 75001 100000 = true ∧ kostenUeberDreiViertel 74999 100000 = false ∧
    kostenUeberDreiViertel 1 0 = true ∧ kostenUeberDreiViertel 0 0 = false ∧ kostenUeberDreiViertel 0 100000 = false := by decide

/-- Beispiele: Während einer Reise zählt der Wert beim Antritt (100 000 Cent): Kosten 80 000 `ja`, 70 000 `offen`; der Wert vor der Seeuntüchtigkeit (hier 50 000) bleibt ohne Wirkung. -/
theorem unwuerdig_beispiele :
    reparaturunwuerdig true 80000 true 100000 50000 50000 = .ja ∧ reparaturunwuerdig true 70000 true 100000 50000 50000 = .offen ∧
    reparaturunwuerdig true 75000 true 100000 0 0 = .offen ∧ reparaturunwuerdig true 75001 true 100000 0 0 = .ja ∧
    reparaturunwuerdig false 80000 true 100000 50000 50000 = .offen := by decide

/-- Außerhalb einer Reise: Sind der tatsächliche Wert (100 000) und der Wert bei gehöriger Ausrüstung (120 000) verschieden, gehen die Lesarten bei Kosten von 80 000 auseinander (`ja` gegen `offen`): offen; bei Kosten von 95 000 `ja` bei beiden (95 000 > 90 000); bei Kosten von 70 000 bei beiden `offen`. -/
theorem unwuerdig_wert_lesarten_beispiele :
    reparaturunwuerdig true 80000 false 0 100000 120000 = .offen ∧ reparaturunwuerdig true 95000 false 0 100000 120000 = .ja ∧
    reparaturunwuerdig true 70000 false 0 100000 120000 = .offen ∧ reparaturunwuerdig true 80000 false 0 100000 100000 = .ja := by decide

/-! ## § 480: Heimatshafen -/

/-- Ein Hafen (Name). -/
abbrev Hafen := String

/-- § 480 Abs 1: Als Heimatshafen des Schiffes gilt der Hafen, von welchem aus die Seefahrt mit dem Schiffe betrieben wird: genau ein solcher Hafen; bei keinem oder mehreren sagt der Text nichts (`none`).
    @key p480/abs1 -/
def heimatshafen (haefenVonDenenAusBetriebenWird : List Hafen) : Option Hafen :=
  match haefenVonDenenAusBetriebenWird with
  | [h] => some h
  | _ => none

theorem heimatshafen_beispiele :
    heimatshafen ["Triest"] = some "Triest" ∧ heimatshafen [] = none ∧ heimatshafen ["Triest", "Pola"] = none := by decide

/-- § 480 Abs 2: Die Vorschriften dieses Gesetzbuchs, welche sich auf den Aufenthalt des Schiffes im Heimatshafen beziehen, können durch die Landesgesetze auf alle oder einige Häfen des Reviers des Heimatshafens ausgedehnt werden: im Heimatshafen selbst gelten sie (`ja`); in einem anderen Hafen des Reviers, wenn ein Landesgesetz ihn einbezieht (`ja`); sonst sagt der Text nichts (`offen`).
    @key p480/abs2 -/
def vorschriftenGeltenImHafen (heimat : Hafen) (revier : List Hafen) (vomLandesgesetzEinbezogen : List Hafen) (hafen : Hafen) : Wertung :=
  if hafen = heimat then .ja
  else if revier.contains hafen && vomLandesgesetzEinbezogen.contains hafen then .ja
  else .offen

theorem vorschriften_hafen_beispiele :
    vorschriftenGeltenImHafen "Triest" ["Triest", "Muggia", "Pola"] ["Muggia"] "Triest" = .ja ∧
    vorschriftenGeltenImHafen "Triest" ["Triest", "Muggia", "Pola"] ["Muggia"] "Muggia" = .ja ∧
    vorschriftenGeltenImHafen "Triest" ["Triest", "Muggia", "Pola"] ["Muggia"] "Pola" = .offen ∧
    vorschriftenGeltenImHafen "Triest" ["Triest", "Muggia"] ["Pola"] "Pola" = .offen ∧
    vorschriftenGeltenImHafen "Triest" ["Triest"] [] "Genua" = .offen := by decide

/-- Gegenproben zur Mutationsprüfung: ohne Angabe zur Widerlegung bleibt die Vermutung offen; die Reihenfolge von Kosten und Wert wirkt bei beiden Lesarten (Wert 100 000 oder 90 000 Cent, Kosten 70 000 Cent). -/
theorem zubehoer_voreinstellung : zubehoer .andererGegenstand true = .offen ∧ zubehoer .andererGegenstand false = .offen := by decide

theorem unwuerdig_lesarten_gegenprobe :
    reparaturunwuerdig true 70000 false 0 100000 90000 = .offen ∧ reparaturunwuerdig true 70000 false 0 90000 100000 = .offen ∧
    reparaturunwuerdig true 70000 false 0 90000 90000 = .ja := by decide

end AustrianLawLean.UGB.AllgemeineVorschriften
