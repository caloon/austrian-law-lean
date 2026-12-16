import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
import AustrianLawLean.UGB.LiquidationGesellschaft

/-!
# Befugnisse der Liquidatoren, Liquidationsbilanz, Verteilung des Gesellschaftsvermögens (§§ 151 bis 156 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 151 (`NOR40069880`), § 152 (`NOR40069882`), § 153 (`NOR40069884`), § 154 (`NOR40069886`), § 155 (`NOR40069895`), § 156 (`NOR40069896`).

Zitate:
* **§ 151 UGB:**
  * § 151: „Eine Beschränkung des Umfanges der Befugnisse der Liquidatoren ist Dritten gegenüber unwirksam.“
* **§ 152 UGB:**
  * § 152: „Die Liquidatoren haben, auch wenn sie gerichtlich bestellt sind, den in Bezug auf die Geschäftsführung einstimmig beschlossenen Anordnungen der gemäß § 146 Abs. 2 und 3 Beteiligten Folge zu leisten.“
* **§ 153 UGB:**
  * § 153: „Die Liquidatoren haben ihre Unterschrift in der Weise abzugeben, daß sie der bisherigen, als Liquidationsfirma zu bezeichnenden Firma ihren Namen beifügen.“
* **§ 154 UGB:**
  * § 154 Abs 1: „Die Liquidatoren haben bei dem Beginne sowie bei der Beendigung der Liquidation eine Bilanz aufzustellen.“
  * § 154 Abs 2: „Die Zuweisung eines Liquidationsgewinns oder –verlustes richtet sich nach der Beteiligung der Gesellschafter (§ 109).“
* **§ 155 UGB:**
  * § 155 Abs 1: „Das nach Berücksichtigung der Schulden verbleibende Vermögen der Gesellschaft ist von den Liquidatoren nach dem Verhältnis der Beteiligung der Gesellschafter unter Berücksichtigung ihrer Guthaben und Verbindlichkeiten aus dem Gesellschaftsverhältnis, wie sie sich aufgrund der Schlussbilanz ergeben, unter die Gesellschafter zu verteilen.“
  * § 155 Abs 2 Satz 1: „Das während der Liquidation entbehrliche Geld wird vorläufig verteilt.“
  * § 155 Abs 2 Satz 2: „Zur Deckung noch nicht fälliger oder streitiger Verbindlichkeiten sowie zur Sicherung der den Gesellschaftern bei der Schlußverteilung zukommenden Beträge ist das Erforderliche zurückzubehalten.“
  * § 155 Abs 2 Satz 3: „Die Vorschriften des § 122 Abs. 1 finden während der Liquidation keine Anwendung.“
  * § 155 Abs 3: „Entsteht über die Verteilung des Gesellschaftsvermögens Streit unter den Gesellschaftern, so haben die Liquidatoren die Verteilung bis zur Entscheidung des Streites auszusetzen.“
  * § 155 Abs 4 Satz 1: „Reicht das Gesellschaftsvermögen zur Deckung der Guthaben von Gesellschaftern aus dem Gesellschaftsverhältnis nicht aus, so sind die übrigen Gesellschafter ihnen gegenüber verpflichtet, für den Betrag im Verhältnis ihrer Verbindlichkeiten aus dem Gesellschaftsverhältnis aufzukommen.“
  * § 155 Abs 4 Satz 2: „Kann von einem Gesellschafter der auf ihn entfallende Betrag nicht erlangt werden, so wird der Ausfall auf die übrigen Gesellschafter wie ein Verlust verteilt.“
* **§ 156 UGB:**
  * § 156: „Bis zur Beendigung der Liquidation kommen in Bezug auf das Rechtsverhältnis der bisherigen Gesellschafter unter einander sowie der Gesellschaft zu Dritten die Vorschriften des zweiten und dritten Titels zur Anwendung, soweit sich nicht aus dem gegenwärtigen Titel oder aus dem Zwecke der Liquidation ein anderes ergibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 151 bis 156 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter den Normen „UGB §151“ bis „UGB §156“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft. Dazu eine Entscheidung, die das RIS unter § 137 führt und die § 155 betrifft:
* § 155, OGH **RS0074939** (`ECLI:AT:OGH0002:1995:RS0074939`, 2Ob594/95; 2Ob184/97s; 8ObA2344/96f; 6Ob161/17w; 2017-11-21): »Bei einer GmbH & Co KG im eigentlichen Sinn ist das Befriedigungs- bzw Zurückbehaltungsgebot gem §§ 149, 155 HGB zwingendes Recht. Es handelt sich hiebei um Gläubigerschutzvorschriften, deren Verletzung gegenüber den Gesellschaftsgläubigern haftbar machen kann.« Das Modell setzt es um (`zurueckbehaltungsgebotZwingend`, aus `LiquidationGesellschaft.gebotZwingend`); die Haftung wegen Verletzung ist nicht modelliert.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 151 erklärt eine „Beschränkung des Umfanges der Befugnisse der Liquidatoren“ Dritten gegenüber für unwirksam; ob eine Weisung nach § 152 (einstimmig beschlossene Anordnung) eine solche Beschränkung ist, sagt der Wortlaut nicht. Das Modell trifft keine Aussage über die Außenwirkung einer Weisung; `weisungBindend` betrifft nur die Pflicht der Liquidatoren, Folge zu leisten.
* § 152 sagt, die Liquidatoren haben den einstimmig beschlossenen Anordnungen „Folge zu leisten“; für nicht einstimmige Anordnungen sagt die Vorschrift nichts (`offen`, nicht „keine Bindung“).
* § 154 Abs 1: Die Liquidatoren haben bei Beginn und bei Beendigung eine Bilanz aufzustellen; ob zwischendurch (etwa jährlich) eine aufzustellen ist, sagt der Absatz nicht (`offen`).
* § 155 Abs 1: „Unter Berücksichtigung ihrer Guthaben und Verbindlichkeiten“ nennt nicht die Rechenart. Das Modell rechnet zwei Lesarten (Verrechnung des Saldos mit dem Quotenanteil gegen reine Quote) und gibt dazwischen ein offenes Ergebnis (`Verteilung.zwischen`).
* § 155 Abs 2 Satz 1: „entbehrlich“ ist eine Wertung der Liquidatoren; das Modell nimmt den Betrag des Entbehrlichen und des Zurückzubehaltenden als Eingabe.
* § 155 Abs 4 Satz 1: „im Verhältnis ihrer Verbindlichkeiten“: Hat kein übriger Gesellschafter eine Verbindlichkeit, ist das Verhältnis nicht bestimmt; das Modell gibt `none` (`verhaeltnisAnteile`). Satz 2 verteilt den Ausfall „wie ein Verlust“ nach der Beteiligung.
* § 156: „soweit sich nicht ... aus dem Zwecke der Liquidation ein anderes ergibt“ ist eine Wertung; nach der Beendigung der Liquidation sagt die Vorschrift nichts (`offen`).

## Befunde

* **Außenverhältnis (`beschraenkungWirksam`):** Eine Beschränkung der Befugnisse der Liquidatoren ist Dritten gegenüber unwirksam; im Innenverhältnis sagt § 151 nichts.
* **Verteilung (`verteilung`, `liquidator_verteilung_beispiele`):** Der Anspruch auf das nach Berücksichtigung der Schulden verbleibende Vermögen folgt der Beteiligung; mit Guthaben und Verbindlichkeiten weichen die beiden Lesarten genau dann voneinander ab, wenn der Saldo nicht null ist (`lesarten_gleich_gdw_saldo_null`).
* **Zurückbehalt (`vorlaeufigVerteilbar`, `zurueckbehalt`):** Vorläufig verteilt wird nur, was nach dem Zurückzubehaltenden bleibt (`verteilbar_und_zurueckbehalt`).
* **Nachschuss (`verhaeltnisAnteile`):** Fehlt das Vermögen für Guthaben, tragen die übrigen Gesellschafter den Fehlbetrag im Verhältnis ihrer Verbindlichkeiten; die Anteile ergeben zusammen den Betrag (`summe_anteile`).
* **Unterschrift (`unterschriftEntsprichtParagraph153`):** Verlangt sind die Liquidationsfirma und der Name.

**Annahmen:**
* Beträge in ganzen Cent; Beteiligungen und Verhältnisse als Brüche mit ganzzahliger Kreuzmultiplikation (Anteil mal Nenner), ohne Rundung.
* § 109 UGB (Beteiligung am Gewinn und Verlust, nicht Teil dieses Pakets) wird nur als gegebene Beteiligung vorausgesetzt.
* Die Verweisungen auf § 122 Abs 1 und auf den zweiten und dritten Titel werden nicht inhaltlich ausgewertet.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 55 Mutanten, 44 gültig, 43 getötet, 1 überlebt, 11 ungültig (Fehler in einer Definition).
* Überlebender: `vorlaeufigVerteilbar`, Vertauschung der Argumente von `zurueckbehalt`: gleichwertig, weil `min` symmetrisch ist.
* Sätze ohne brechenden Mutanten: `weisung_gerichtlich_unerheblich` (Strukturbeweis: Der Parameter geht in die Definition nicht ein), `liquidator_ergebnis_beispiele` und `summe_anteile` (Beispiele und allgemeiner Satz zu `liquidationsergebnisAnteil` bzw. `verhaeltnisAnteile`, deren Mutanten ungültig sind oder von den Handmutanten getötet werden).
* Von Hand geschriebene Mutanten für Definitionen ohne gültigen Werkzeug-Mutanten (je eine Abwandlung der Definition, alle von einem Beispielsatz getötet, einzeln übersetzt und geprüft): `liquidationsergebnisAnteil` (Ergebnis negiert), `anspruchNachQuote` (Rest um eins erhöht), `ausfallAnteile` (Ausfall um eins erhöht).

## Nicht modelliert

* Der Inhalt der verwiesenen Vorschriften des zweiten und dritten Titels (§ 156) und des § 122 Abs 1, das Verfahren der Streitentscheidung über die Verteilung (§ 155 Abs 3) über die Aussetzungspflicht hinaus und die Haftung der Liquidatoren bei Verletzung des Zurückbehaltungsgebots.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.UnbeschraenkbarkeitBefugnisse

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter (Beteiligung anteilMalNenner)

/-! ## § 151: Unbeschränkbarkeit -/

/-- Gegenüber wem eine Beschränkung der Befugnisse der Liquidatoren wirken soll. -/
inductive Wirkungskreis where
  /-- Gegenüber Dritten. -/
  | dritte
  /-- Im Innenverhältnis (unter den Gesellschaftern und Liquidatoren). -/
  | innenverhaeltnis
  deriving DecidableEq, Repr

/-- § 151: Eine Beschränkung des Umfangs der Befugnisse der Liquidatoren ist Dritten gegenüber unwirksam (`nein`); im Innenverhältnis sagt die Vorschrift nichts (`offen`).
    @key p151/t1 -/
def beschraenkungWirksam (w : Wirkungskreis) : Wertung :=
  match w with
  | .dritte => .nein
  | .innenverhaeltnis => .offen

/-! ## § 152: Bindung an Weisungen -/

/-- § 152: Die Liquidatoren haben, auch wenn sie gerichtlich bestellt sind, den in Bezug auf die Geschäftsführung einstimmig beschlossenen Anordnungen der nach § 146 Abs 2 und 3 Beteiligten Folge zu leisten: `ja`, wenn die Anordnung die Geschäftsführung betrifft und einstimmig beschlossen ist;
    sonst sagt die Vorschrift nichts (`offen`). Ob die Liquidatoren gerichtlich bestellt sind, ist unerheblich (`weisung_gerichtlich_unerheblich`).
    @key p152/t1 -/
def weisungBindend (einstimmigBeschlossen : Wertung) (betrifftGeschaeftsfuehrung : Bool) (_gerichtlichBestellt : Bool) : Wertung :=
  if betrifftGeschaeftsfuehrung && einstimmigBeschlossen = .ja then .ja else .offen

/-! ## § 153: Unterschrift -/

/-- Die Unterschrift eines Liquidators. -/
structure Unterschrift where
  /-- Die bisherige Firma ist als Liquidationsfirma bezeichnet. -/
  firmaAlsLiquidationsfirmaBezeichnet : Bool
  /-- Der Name des Liquidators ist beigefügt. -/
  nameBeigefuegt : Bool

/-- § 153: Die Liquidatoren haben ihre Unterschrift in der Weise abzugeben, dass sie der bisherigen, als Liquidationsfirma zu bezeichnenden Firma ihren Namen beifügen: `ja`, wenn beides geschieht; `nein`, wenn eines fehlt (die Unterschrift entspricht der Vorgabe nicht;
    eine Rechtsfolge nennt die Vorschrift nicht).
    @key p153/t1 -/
def unterschriftEntsprichtParagraph153 (u : Unterschrift) : Wertung :=
  if u.firmaAlsLiquidationsfirmaBezeichnet && u.nameBeigefuegt then .ja else .nein

/-! ## § 154: Liquidationsbilanz, Gewinn und Verlust -/

/-- Zeitpunkt in der Liquidation. -/
inductive Liquidationszeitpunkt where
  /-- Beginn der Liquidation. -/
  | beginn
  /-- Beendigung der Liquidation. -/
  | beendigung
  /-- Dazwischen. -/
  | zwischendurch
  deriving DecidableEq, Repr

/-- § 154 Abs 1: Die Liquidatoren haben bei dem Beginn sowie bei der Beendigung der Liquidation eine Bilanz aufzustellen (`ja`); für Zeitpunkte dazwischen sagt der Absatz nichts (`offen`).
    @key p154/abs1 -/
def bilanzAufzustellen (z : Liquidationszeitpunkt) : Wertung :=
  match z with
  | .beginn | .beendigung => .ja
  | .zwischendurch => .offen

/-- § 154 Abs 2: Der Liquidationsgewinn oder -verlust wird nach der Beteiligung der Gesellschafter zugewiesen (§ 109 UGB); Ergebnis mit dem Nenner multipliziert (negativ: Verlust), `none` bei ungültiger Beteiligung.
    @key p154/abs2 -/
def liquidationsergebnisAnteil (ergebnis : Int) (b : Beteiligung) : Option Int := anteilMalNenner ergebnis b

/-! ## § 155: Verteilung und Ausgleich -/

/-- Das nach Berücksichtigung der Schulden verbleibende Vermögen (Cent); übersteigen die Schulden das Vermögen, bleibt nichts (null). -/
def restvermoegen (vermoegen schulden : Int) : Nat := (vermoegen - schulden).toNat

/-- Ergebnis der Verteilung an einen Gesellschafter (mit dem Nenner der Beteiligung multipliziert). -/
inductive Verteilung where
  /-- Der Betrag steht fest. -/
  | betrag (mitNenner : Int)
  /-- Der Betrag hängt von der Lesart ab: Er liegt zwischen den beiden Lesarten. -/
  | zwischen (a b : Int)
  /-- Die Beteiligung ist ungültig. -/
  | ungueltigeBeteiligung
  deriving DecidableEq, Repr

/-- Lesart 1 des § 155 Abs 1: Quotenanteil am Rest, dazu der Saldo aus Guthaben und Verbindlichkeiten (mit dem Nenner multipliziert). -/
def anspruchMitVerrechnung (rest : Nat) (b : Beteiligung) (guthaben verbindlichkeit : Nat) : Option Int :=
  (anteilMalNenner rest b).map (fun a => a + ((guthaben : Int) - (verbindlichkeit : Int)) * b.nenner)

/-- Lesart 2 des § 155 Abs 1: Nur der Quotenanteil am Rest. -/
def anspruchNachQuote (rest : Nat) (b : Beteiligung) : Option Int := anteilMalNenner rest b

/-- § 155 Abs 1: Das nach Berücksichtigung der Schulden verbleibende Vermögen ist nach dem Verhältnis der Beteiligung unter Berücksichtigung der Guthaben und Verbindlichkeiten aus dem Gesellschaftsverhältnis unter die Gesellschafter zu verteilen.
    Die Rechenart der „Berücksichtigung“ nennt der Wortlaut nicht; das Modell rechnet beide Lesarten und gibt bei verschiedenem Ergebnis `zwischen`.
    @key p155/abs1 -/
def verteilung (rest : Nat) (b : Beteiligung) (guthaben verbindlichkeit : Nat) : Verteilung :=
  match anspruchMitVerrechnung rest b guthaben verbindlichkeit, anspruchNachQuote rest b with
  | some x, some y => if x = y then .betrag x else .zwischen y x
  | _, _ => .ungueltigeBeteiligung

/-- § 155 Abs 2 Satz 2: Das zur Deckung noch nicht fälliger oder streitiger Verbindlichkeiten sowie zur Sicherung der Schlussverteilungsbeträge Erforderliche ist zurückzubehalten (aus dem verfügbaren Geld, höchstens dieses).
    @key p155/abs2/satz2 -/
def zurueckbehalt (verfuegbaresGeld erforderlich : Nat) : Nat := min verfuegbaresGeld erforderlich

/-- § 155 Abs 2 Satz 1: Das während der Liquidation entbehrliche Geld wird vorläufig verteilt: Verfügbares Geld abzüglich des Zurückzubehaltenden.
    @key p155/abs2/satz1 -/
def vorlaeufigVerteilbar (verfuegbaresGeld erforderlich : Nat) : Nat := verfuegbaresGeld - zurueckbehalt verfuegbaresGeld erforderlich

/-- Rechtsprechung RS0074939: Das Zurückbehaltungsgebot ist bei der GmbH & Co KG im eigentlichen Sinn zwingend (`ja`), sonst sagt der Rechtssatz nichts (`offen`). -/
def zurueckbehaltungsgebotZwingend (gmbhCoKgImEigentlichenSinn : Bool) : Wertung :=
  AustrianLawLean.UGB.LiquidationGesellschaft.gebotZwingend gmbhCoKgImEigentlichenSinn

/-- Phase der Gesellschaft. -/
inductive Phase where
  /-- Während der Liquidation. -/
  | liquidation
  /-- Außerhalb der Liquidation. -/
  | andere
  deriving DecidableEq, Repr

/-- § 155 Abs 2 Satz 3: Die Vorschriften des § 122 Abs 1 finden während der Liquidation keine Anwendung (`some false`); für andere Phasen sagt der Satz nichts (`none`).
    @key p155/abs2/satz3 -/
def vorschrift122Abs1Anwendbar (p : Phase) : Option Bool :=
  match p with
  | .liquidation => some false
  | .andere => none

/-- § 155 Abs 3: Entsteht über die Verteilung des Gesellschaftsvermögens Streit unter den Gesellschaftern, haben die Liquidatoren die Verteilung bis zur Entscheidung des Streits auszusetzen (`some true`); ohne Streit sagt der Absatz nichts (`none`).
    @key p155/abs3 -/
def verteilungAussetzen (streitUnterGesellschaftern : Bool) : Option Bool := if streitUnterGesellschaftern then some true else none

/-- Aufteilung eines Betrags im Verhältnis von Gewichten: Jeder Anteil ist mit der Summe der Gewichte multipliziert (Betrag mal Gewicht); `none`, wenn die Summe der Gewichte null ist (das Verhältnis ist dann nicht bestimmt). -/
def verhaeltnisAnteile (betrag : Nat) (gewichte : List Nat) : Option (List Nat) :=
  if gewichte.sum = 0 then none else some (gewichte.map (fun g => betrag * g))

/-- Fehlbetrag, wenn das Gesellschaftsvermögen für die Guthaben nicht ausreicht (null, wenn es ausreicht). -/
def fehlbetrag (vermoegen guthaben : Nat) : Nat := guthaben - vermoegen

/-- § 155 Abs 4 Satz 1: Reicht das Vermögen zur Deckung der Guthaben nicht aus, kommen die übrigen Gesellschafter für den Fehlbetrag im Verhältnis ihrer Verbindlichkeiten aus dem Gesellschaftsverhältnis auf (Anteile mal Summe der Verbindlichkeiten).
    @key p155/abs4/satz1 -/
def nachschussAnteile (vermoegen guthaben : Nat) (verbindlichkeitenUebrige : List Nat) : Option (List Nat) :=
  verhaeltnisAnteile (fehlbetrag vermoegen guthaben) verbindlichkeitenUebrige

/-- § 155 Abs 4 Satz 2: Kann von einem Gesellschafter der auf ihn entfallende Betrag nicht erlangt werden, wird der Ausfall auf die übrigen Gesellschafter wie ein Verlust verteilt, also nach ihren Beteiligungen (Zähler als Gewichte).
    @key p155/abs4/satz2 -/
def ausfallAnteile (ausfall : Nat) (beteiligungszaehlerUebrige : List Nat) : Option (List Nat) :=
  verhaeltnisAnteile ausfall beteiligungszaehlerUebrige

/-! ## § 156: Rechtsverhältnis der bisherigen Gesellschafter -/

/-- § 156: Bis zur Beendigung der Liquidation kommen für das Rechtsverhältnis der bisherigen Gesellschafter untereinander und der Gesellschaft zu Dritten die Vorschriften des zweiten und dritten Titels zur Anwendung, soweit sich nicht aus dem Titel der Liquidation oder aus dem Zwecke der Liquidation ein anderes ergibt:
    `anderesErgibtSich` ist die Wertung; nach der Beendigung `offen`.
    @key p156/t1 -/
def titelZweiUndDreiAnwendbar (liquidationBeendet : Bool) (anderesErgibtSich : Wertung) : Wertung :=
  if liquidationBeendet then .offen
  else match anderesErgibtSich with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-! ## Sätze -/

/-- § 151: Dritten gegenüber unwirksam, im Innenverhältnis offen. -/
theorem beschraenkung_beispiele : beschraenkungWirksam .dritte = .nein ∧ beschraenkungWirksam .innenverhaeltnis = .offen := by decide

/-- § 152: Bindend bei einstimmiger Anordnung zur Geschäftsführung; sonst offen. -/
theorem liquidator_weisung_beispiele :
    weisungBindend .ja true false = .ja ∧ weisungBindend .ja false false = .offen ∧ weisungBindend .nein true false = .offen ∧ weisungBindend .offen true false = .offen := by decide

/-- § 152 („auch wenn sie gerichtlich bestellt sind“): Ob die Liquidatoren gerichtlich bestellt sind, ändert die Bindung nicht. -/
theorem weisung_gerichtlich_unerheblich (e : Wertung) (g : Bool) (b b' : Bool) : weisungBindend e g b = weisungBindend e g b' := rfl

/-- § 153: Nur Firma und Name zusammen. -/
theorem liquidator_unterschrift_beispiele :
    unterschriftEntsprichtParagraph153 ⟨true, true⟩ = .ja ∧ unterschriftEntsprichtParagraph153 ⟨true, false⟩ = .nein ∧
    unterschriftEntsprichtParagraph153 ⟨false, true⟩ = .nein ∧ unterschriftEntsprichtParagraph153 ⟨false, false⟩ = .nein := by decide

/-- § 154 Abs 1: Bilanz bei Beginn und Beendigung; dazwischen offen. -/
theorem bilanz_beispiele : bilanzAufzustellen .beginn = .ja ∧ bilanzAufzustellen .beendigung = .ja ∧ bilanzAufzustellen .zwischendurch = .offen := by decide

/-- § 154 Abs 2: Ein Viertel von 1000 Cent Gewinn (mit Nenner 4 multipliziert: 1000), von 400 Cent Verlust −400; ungültige Beteiligung `none`. -/
theorem liquidator_ergebnis_beispiele :
    liquidationsergebnisAnteil 1000 ⟨1, 4⟩ = some 1000 ∧ liquidationsergebnisAnteil (-400) ⟨1, 4⟩ = some (-400) ∧ liquidationsergebnisAnteil 1000 ⟨5, 4⟩ = none := by decide

/-- § 155 Abs 1: Rest 1000 Cent bei Beteiligung ein Viertel: ohne Saldo steht der Betrag fest; mit Guthaben 100 und Verbindlichkeit 40 liegt er zwischen den Lesarten; ungültige Beteiligung. -/
theorem liquidator_verteilung_beispiele :
    verteilung 1000 ⟨1, 4⟩ 0 0 = .betrag 1000 ∧ verteilung 1000 ⟨1, 4⟩ 50 50 = .betrag 1000 ∧
    verteilung 1000 ⟨1, 4⟩ 100 40 = .zwischen 1000 1240 ∧ verteilung 1000 ⟨1, 4⟩ 40 100 = .zwischen 1000 760 ∧
    verteilung 1000 ⟨1, 0⟩ 0 0 = .ungueltigeBeteiligung ∧ restvermoegen 5000 1200 = 3800 ∧ restvermoegen 1000 1500 = 0 := by decide

/-- § 155 Abs 1: Die beiden Lesarten stimmen bei gültiger Beteiligung genau dann überein, wenn Guthaben und Verbindlichkeit gleich sind. -/
theorem lesarten_gleich_gdw_saldo_null (rest : Nat) (b : Beteiligung) (g v : Nat) (h : b.gueltig = true) :
    anspruchMitVerrechnung rest b g v = anspruchNachQuote rest b ↔ g = v := by
  have hn : 0 < b.nenner := by
    simp [Beteiligung.gueltig] at h
    omega
  simp only [anspruchMitVerrechnung, anspruchNachQuote, anteilMalNenner, h, ite_true, Option.map_some, Option.some.injEq]
  constructor
  · intro e
    have e2 : ((g : Int) - (v : Int)) * b.nenner = 0 := by omega
    have : ((g : Int) - (v : Int)) = 0 ∨ (b.nenner : Int) = 0 := Int.mul_eq_zero.mp e2
    rcases this with h1 | h1
    · omega
    · omega
  · intro e
    subst e
    simp

/-- § 155 Abs 2: Zurückbehalten und vorläufig Verteilbares ergeben zusammen das verfügbare Geld. -/
theorem verteilbar_und_zurueckbehalt (geld erforderlich : Nat) : vorlaeufigVerteilbar geld erforderlich + zurueckbehalt geld erforderlich = geld := by
  simp only [vorlaeufigVerteilbar, zurueckbehalt]
  omega

/-- § 155 Abs 2 Satz 1 und 2 an Beispielen (beidseitig: Geld reicht gerade, reicht nicht). -/
theorem verteilbar_beispiele :
    vorlaeufigVerteilbar 1000 300 = 700 ∧ zurueckbehalt 1000 300 = 300 ∧ vorlaeufigVerteilbar 1000 1000 = 0 ∧ vorlaeufigVerteilbar 1000 1500 = 0 ∧ zurueckbehalt 1000 1500 = 1000 ∧
    vorlaeufigVerteilbar 1000 0 = 1000 := by decide

/-- § 155 Abs 2 Satz 3, Abs 3 und RS0074939. -/
theorem sonstiges_155_beispiele :
    vorschrift122Abs1Anwendbar .liquidation = some false ∧ vorschrift122Abs1Anwendbar .andere = none ∧
    verteilungAussetzen true = some true ∧ verteilungAussetzen false = none ∧
    zurueckbehaltungsgebotZwingend true = .ja ∧ zurueckbehaltungsgebotZwingend false = .offen := by decide

/-- § 155 Abs 4 Satz 2: Die Anteile ergeben zusammen den Betrag mal die Summe der Gewichte. -/
theorem summe_anteile (betrag : Nat) (gs : List Nat) : (gs.map (fun g => betrag * g)).sum = betrag * gs.sum := by
  induction gs with
  | nil => simp
  | cons g gs ih => simp [List.sum_cons, ih, Nat.mul_add]

/-- § 155 Abs 4: Fehlbetrag 600 Cent, Verbindlichkeiten 100 und 200 der übrigen: Anteile 60000 und 120000 (mit der Summe 300 multipliziert); ohne Verbindlichkeiten `none`; reicht das Vermögen, ist der Fehlbetrag null. -/
theorem liquidator_nachschuss_beispiele :
    nachschussAnteile 400 1000 [100, 200] = some [60000, 120000] ∧ nachschussAnteile 400 1000 [0, 0] = none ∧ nachschussAnteile 400 1000 [] = none ∧
    nachschussAnteile 1000 1000 [100, 200] = some [0, 0] ∧ fehlbetrag 400 1000 = 600 ∧ fehlbetrag 1000 400 = 0 ∧
    ausfallAnteile 90 [1, 2] = some [90, 180] := by decide

/-- § 156: Anwendbar, solange nichts anderes folgt; nach der Beendigung offen. -/
theorem liquidation_titel_beispiele :
    titelZweiUndDreiAnwendbar false .nein = .ja ∧ titelZweiUndDreiAnwendbar false .ja = .nein ∧ titelZweiUndDreiAnwendbar false .offen = .offen ∧
    titelZweiUndDreiAnwendbar true .nein = .offen := by decide

end AustrianLawLean.UGB.UnbeschraenkbarkeitBefugnisse
