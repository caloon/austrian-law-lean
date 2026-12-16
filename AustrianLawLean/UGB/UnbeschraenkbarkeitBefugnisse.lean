import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
import AustrianLawLean.UGB.LiquidationGesellschaft
import AustrianLawLean.UGB.OGAnmeldungBeteiligung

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
* § 155 Abs 1: „Unter Berücksichtigung ihrer Guthaben und Verbindlichkeiten“ nennt nicht die Rechenart. Das Modell rechnet über alle Gesellschafter zwei Lesarten (Rest berichtigt um die Summe der Salden und eigener Saldo, gegen reine Quote); jede verteilt genau den Rest, dazwischen ist das Ergebnis offen (`Verteilung.zwischen`).
* § 155 Abs 1: Lesart 2 (reine Quote) berücksichtigt die Salden nicht; sie ist nur haltbar, wenn man annimmt, dass die Salden schon im Rest oder in der Schlussbilanz ausgeglichen sind. Der Wortlaut verweist auf Guthaben und Verbindlichkeiten, „wie sie sich aufgrund der Schlussbilanz ergeben“; die Schlussbilanz ist nicht modelliert, die Salden sind Eingaben des Sachverhalts. In Lesart 1 ist ein negativer Betrag eine Einzahlung (Nachschuss), die der Wortlaut des Abs 1 nicht regelt; Abs 4 verteilt einen Ausfall nach den Verbindlichkeiten, nicht nach der Quote (`negative_verteilung_beispiel`).
* § 155 Abs 2 Satz 1: „entbehrlich“ ist eine Wertung der Liquidatoren; das Modell gibt nur die Obergrenze (`hoechstbetragVorlaeufigeVerteilung`), nicht die Aussage, dass dieser Betrag zu verteilen ist. Ob die Aussetzungspflicht nach Abs 3 auch die vorläufige Verteilung nach Abs 2 erfasst, sagt der Wortlaut nicht (nicht modelliert).
* § 155 Abs 4 Satz 1: „im Verhältnis ihrer Verbindlichkeiten“: Hat kein übriger Gesellschafter eine Verbindlichkeit, ist das Verhältnis nicht bestimmt; das Modell gibt `none` (`verhaeltnisAnteile`). Satz 2 verteilt den Ausfall „wie ein Verlust“ nach der Beteiligung.
* § 156: „soweit sich nicht ... aus dem Zwecke der Liquidation ein anderes ergibt“ ist eine Wertung je Vorschrift (`vorschriftAnwendbar`, `vorschriftenAnwendbar`); nach der Beendigung der Liquidation sagt die Vorschrift nichts (`offen`). Welche Vorschriften zum zweiten und dritten Titel gehören, ist hier nicht festgelegt; angeschlossen ist nur der Fall des § 122 Abs 1 (`anderesNachParagraph155`).

## Befunde

* **Außenverhältnis (`beschraenkungWirksam`):** Eine Beschränkung der Befugnisse der Liquidatoren ist Dritten gegenüber unwirksam; im Innenverhältnis sagt § 151 nichts.
* **Verteilung (`verteilung`, `liquidator_verteilung_beispiele`):** Der Anspruch auf das nach Berücksichtigung der Schulden verbleibende Vermögen folgt der Beteiligung; die Beträge aller Gesellschafter ergeben in jeder Lesart zusammen den Rest (`summe_quote`, `summe_verrechnung`); ohne Salden stimmen die Lesarten überein (`lesarten_gleich_ohne_salden`).
* **Zurückbehalt (`hoechstbetragVorlaeufigeVerteilung`, `zurueckbehalt`):** Vorläufig verteilt wird nur, was nach dem Zurückzubehaltenden bleibt (`hoechstbetrag_und_zurueckbehalt`).
* **Nachschuss (`verhaeltnisAnteile`):** Fehlt das Vermögen für Guthaben, tragen die übrigen Gesellschafter den Fehlbetrag im Verhältnis ihrer Verbindlichkeiten; die Anteile ergeben zusammen den Betrag (`summe_anteile`).
* **Unterschrift (`unterschriftEntsprichtParagraph153`):** Verlangt sind die Liquidationsfirma und der Name.

**Annahmen:**
* Beträge in ganzen Cent; Beteiligungen und Verhältnisse als Brüche mit ganzzahliger Kreuzmultiplikation (Anteil mal Nenner), ohne Rundung.
* Die Beteiligung der Gesellschafter nach § 109 UGB ist `OGAnmeldungBeteiligung.Beteiligung`; ihre Gewichte (Zähler) sind die Gewichte der `Gesellschafter` bei der Verteilung (`Quote` aus `quoteVon` für den einzelnen).
* Von den Verweisungen auf den zweiten und dritten Titel ist nur der Fall des § 122 Abs 1 ausgewertet.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 83 Mutanten, 68 gültig, 67 getötet, 1 überlebt, 15 ungültig (Fehler in einer Definition).
* Überlebender, gleichwertig: `hoechstbetragVorlaeufigeVerteilung`, vertauschte Argumente von `min` (kommutativ).
* Sätze ohne brechenden Mutanten: `weisung_gerichtlich_unerheblich`, `liquidator_ergebnis_beispiele`, `summe_linear`, `summe_anteile` (Aussagen über Definitionen, die nur ungültige Mutanten zulassen; nicht weiter untersucht).
* Definitionen ohne gültigen automatischen Mutanten: `liquidationsergebnisAnteil`, `summeGewichte`, `summeSalden`, `ausfallAnteile`; Handmutanten alle getötet.

## Nicht modelliert

* Der Inhalt der verwiesenen Vorschriften des zweiten und dritten Titels (§ 156) im Einzelnen, das Verfahren der Streitentscheidung über die Verteilung (§ 155 Abs 3) über die Aussetzungspflicht hinaus und die Haftung der Liquidatoren bei Verletzung des Zurückbehaltungsgebots.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 151 bis 156 UGB (Unbeschränkbarkeit der Befugnisse, Bilanz, Verteilung, Nachschuss, Rechtsverhältnis), OGH RS0074939 | `beschraenkung_beispiele`, `liquidator_weisung_beispiele`, `weisung_gerichtlich_unerheblich`, `liquidator_unterschrift_beispiele`, `bilanz_beispiele`, `liquidator_ergebnis_beispiele`

namespace AustrianLawLean.UGB.UnbeschraenkbarkeitBefugnisse

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter (Quote anteilMalNenner)
open AustrianLawLean.UGB.OGAnmeldungBeteiligung (Beteiligung)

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
def liquidationsergebnisAnteil (ergebnis : Int) (b : Quote) : Option Int := anteilMalNenner ergebnis b

/-! ## § 155: Verteilung und Ausgleich -/

/-- Das nach Berücksichtigung der Schulden verbleibende Vermögen (Cent); übersteigen die Schulden das Vermögen, bleibt nichts (null). -/
def restvermoegen (vermoegen schulden : Int) : Nat := (vermoegen - schulden).toNat

/-- Ergebnis der Verteilung an einen Gesellschafter (mit der Summe der Gewichte multipliziert). -/
inductive Verteilung where
  /-- Der Betrag steht fest. -/
  | betrag (mitNenner : Int)
  /-- Der Betrag hängt von der Lesart ab: Er liegt zwischen den beiden Lesarten (kleinerer, größerer Wert). -/
  | zwischen (kleiner groesser : Int)
  deriving DecidableEq, Repr

/-- Ein Gesellschafter bei der Verteilung: sein Gewicht (Zähler seiner Beteiligung nach § 109 zum gemeinsamen Nenner `OGAnmeldungBeteiligung.Beteiligung.nachKapitalanteilen`), sein Guthaben und seine Verbindlichkeit aus dem Gesellschaftsverhältnis (Cent). -/
structure Gesellschafter where
  gewicht : Nat
  guthaben : Nat
  verbindlichkeit : Nat
  deriving DecidableEq, Repr

/-- Übergang von der Beteiligung nach § 109 (OG-Modul) zu den Gewichten der Gesellschafter: Kapitalanteile geben ihre Zähler, gleiche Teile je Gesellschafter 1; bei `Beteiligung.offen` gibt es keine Gewichte (`none`). -/
def gewichteVon (b : Beteiligung) : Option (List Nat) :=
  match b with
  | .nachKapitalanteilen z _ => some z
  | .gleicheTeile n => some (List.replicate n 1)
  | .offen => none

/-- Der Saldo aus Guthaben und Verbindlichkeit (Cent, negativ: Verbindlichkeit überwiegt). -/
def Gesellschafter.saldo (g : Gesellschafter) : Int := (g.guthaben : Int) - (g.verbindlichkeit : Int)

/-- Die Summe der Gewichte aller Gesellschafter (der gemeinsame Nenner). -/
def summeGewichte (gs : List Gesellschafter) : Nat := (gs.map Gesellschafter.gewicht).sum

/-- Die Summe der Salden aller Gesellschafter (Cent). -/
def summeSalden (gs : List Gesellschafter) : Int := (gs.map Gesellschafter.saldo).sum

/-- Lesart 2 des § 155 Abs 1: Nur die Quote am Rest, ohne Berücksichtigung der Guthaben und Verbindlichkeiten (`Gesellschafter.saldo` wird nicht verwendet); jeder Betrag ist mit der Summe der Gewichte multipliziert (Rest mal Gewicht). -/
def anspruchNachQuote (rest : Nat) (gs : List Gesellschafter) : List Int :=
  gs.map (fun g => (rest : Int) * g.gewicht)

/-- Lesart 1 des § 155 Abs 1: Der Rest wird um die Summe der Salden aller Gesellschafter berichtigt (der verteilbare Teil ist Rest minus Summe der Salden), darauf entfällt die Quote, dazu kommt der eigene Saldo.
    Jeder Betrag ist mit der Summe der Gewichte multipliziert: (Rest − Summe der Salden) mal Gewicht plus Saldo mal Summe der Gewichte. Die Beträge aller Gesellschafter ergeben zusammen den Rest (`summe_verrechnung`).
    Einzelne Beträge können negativ sein (Rest kleiner als die Summe der Guthaben, oder eine Verbindlichkeit über dem Anteil): Ein negativer Betrag ist keine Auszahlung, sondern eine Einzahlung des Gesellschafters, also eine Nachschusspflicht, die unter § 155 Abs 4 fällt (`verhaeltnisAnteile`); sie wird hier nicht still verrechnet. -/
def anspruchMitVerrechnung (rest : Nat) (gs : List Gesellschafter) : List Int :=
  gs.map (fun g => ((rest : Int) - summeSalden gs) * g.gewicht + g.saldo * (summeGewichte gs : Int))

/-- § 155 Abs 1: Das nach Berücksichtigung der Schulden verbleibende Vermögen ist nach dem Verhältnis der Beteiligung unter Berücksichtigung der Guthaben und Verbindlichkeiten aus dem Gesellschaftsverhältnis unter die Gesellschafter zu verteilen.
    Die Rechenart der „Berücksichtigung“ nennt der Wortlaut nicht; das Modell rechnet über alle Gesellschafter beide Lesarten, jede ist eine mögliche Verteilung des ganzen Rests (die Summe der Auszahlungen ist gleich dem Rest: `summe_quote`, `summe_verrechnung`), und gibt bei verschiedenem Ergebnis `zwischen`.
    `none`, wenn die Summe der Gewichte null ist (keine Verteilung nach dem Verhältnis möglich).
    @key p155/abs1 -/
def verteilung (rest : Nat) (gs : List Gesellschafter) : Option (List Verteilung) :=
  if summeGewichte gs = 0 then none
  else some (((anspruchMitVerrechnung rest gs).zip (anspruchNachQuote rest gs)).map
    (fun p => if p.1 = p.2 then .betrag p.1 else .zwischen (min p.1 p.2) (max p.1 p.2)))

/-- § 155 Abs 2 Satz 2: Das zur Deckung noch nicht fälliger oder streitiger Verbindlichkeiten sowie zur Sicherung der Schlussverteilungsbeträge Erforderliche ist zurückzubehalten (aus dem verfügbaren Geld, höchstens dieses).
    @key p155/abs2/satz2 -/
def zurueckbehalt (verfuegbaresGeld erforderlich : Nat) : Nat := min verfuegbaresGeld erforderlich

/-- § 155 Abs 2 Satz 1: Das während der Liquidation „entbehrliche“ Geld wird vorläufig verteilt. Was entbehrlich ist, ist eine Wertung der Liquidatoren; die Funktion gibt nur die Obergrenze: das verfügbare Geld abzüglich des Zurückzubehaltenden.
    Mehr als diese Obergrenze ist nie entbehrlich (`hoechstbetrag_und_zurueckbehalt`); dass der Höchstbetrag zu verteilen ist, folgt aus dem Satz nicht.
    @key p155/abs2/satz1 -/
def hoechstbetragVorlaeufigeVerteilung (verfuegbaresGeld erforderlich : Nat) : Nat := verfuegbaresGeld - zurueckbehalt verfuegbaresGeld erforderlich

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

/-- § 156: Bis zur Beendigung der Liquidation kommen für das Rechtsverhältnis der bisherigen Gesellschafter untereinander und der Gesellschaft zu Dritten die Vorschriften des zweiten und dritten Titels zur Anwendung, soweit sich nicht aus dem Titel der Liquidation oder aus dem Zwecke der Liquidation ein anderes ergibt.
    „Soweit“ gilt je Vorschrift: Die Anwendbarkeit wird für eine einzelne Vorschrift bestimmt (`anderesErgibtSich`: ob sich für sie ein anderes ergibt), nicht für den ganzen Titel. Anwendbar (`ja`) bei feststehend keinem anderen, nicht anwendbar (`nein`) bei einem anderen; nach der Beendigung der Liquidation sagt die Vorschrift nichts (`offen`).
    @key p156/t1 -/
def vorschriftAnwendbar (liquidationBeendet : Bool) (anderesErgibtSich : Wertung) : Wertung :=
  if liquidationBeendet then .offen
  else match anderesErgibtSich with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- Die Anwendbarkeit mehrerer Vorschriften des zweiten und dritten Titels während der Liquidation: je (Paragraph, Absatz) die Wertung „anderes ergibt sich“; das Ergebnis je Vorschrift (`vorschriftAnwendbar`). -/
def vorschriftenAnwendbar (liquidationBeendet : Bool) (vorschriften : List (Nat × Nat × Wertung)) : List (Nat × Nat × Wertung) :=
  vorschriften.map (fun v => (v.1, v.2.1, vorschriftAnwendbar liquidationBeendet v.2.2))

/-- Anschluss an die OG-Regeln (§§ 108 bis 130): Für § 122 Abs 1 ergibt sich aus § 155 Abs 2 Satz 3 ein anderes (während der Liquidation nicht anwendbar, `vorschrift122Abs1Anwendbar`); für jede andere Vorschrift sagt § 155 nichts (`offen`).
    Die Gewinnauszahlung nach `OGGewinnVertretung.auszahlbar` (§ 122 Abs 1) bleibt in der Liquidation damit außer Betracht. -/
def anderesNachParagraph155 (paragraph absatz : Nat) : Wertung :=
  if paragraph = 122 && absatz = 1 && vorschrift122Abs1Anwendbar .liquidation = some false then .ja else .offen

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

/-- § 154 Abs 2: Ein Viertel von 1000 Cent Gewinn (mit Nenner 4 multipliziert: 1000), von 400 Cent Verlust −400; ungültige Quote `none`. -/
theorem liquidator_ergebnis_beispiele :
    liquidationsergebnisAnteil 1000 ⟨1, 4⟩ = some 1000 ∧ liquidationsergebnisAnteil (-400) ⟨1, 4⟩ = some (-400) ∧ liquidationsergebnisAnteil 1000 ⟨5, 4⟩ = none := by decide

/-- Beispiel: Drei gleiche Drittel, Guthaben 300 bei A, sonst nichts. -/
def beispielDrittel : List Gesellschafter := [⟨1, 300, 0⟩, ⟨1, 0, 0⟩, ⟨1, 0, 0⟩]

/-- § 155 Abs 1, Rest 0 und Guthaben 300 bei A: Lesart 1 gibt A 600 (200 Cent) und B und C je −300 (−100 Cent), also Einzahlungen; reine Quote 0. Das Ergebnis liegt zwischen den Lesarten, der negative Betrag ist als solcher erkennbar. Die Gewichte stammen aus der Beteiligung nach § 109 (`gewichteVon`). -/
theorem negative_verteilung_beispiel :
    verteilung 0 beispielDrittel = some [.zwischen 0 600, .zwischen (-300) 0, .zwischen (-300) 0] ∧
    gewichteVon (.nachKapitalanteilen [1, 1, 1] 3) = some [1, 1, 1] ∧ gewichteVon (.gleicheTeile 3) = some [1, 1, 1] ∧ gewichteVon .offen = none := by decide

/-- § 155 Abs 1 (Rest 900 Cent, drei Drittel, Guthaben 300 bei A): Die Lesart nach reiner Quote gibt jedem 900 (mal 3: 300 Cent), die Verrechnung A 1500 (500 Cent), B und C je 600 (200 Cent); für jeden Gesellschafter liegt das Ergebnis zwischen den Lesarten.
    Ohne Salden stehen die Beträge fest; ohne Gewichte `none`. -/
theorem liquidator_verteilung_beispiele :
    verteilung 900 beispielDrittel = some [.zwischen 900 1500, .zwischen 600 900, .zwischen 600 900] ∧
    anspruchNachQuote 900 beispielDrittel = [900, 900, 900] ∧ anspruchMitVerrechnung 900 beispielDrittel = [1500, 600, 600] ∧
    verteilung 900 [⟨1, 0, 0⟩, ⟨1, 0, 0⟩, ⟨1, 0, 0⟩] = some [.betrag 900, .betrag 900, .betrag 900] ∧
    verteilung 900 [⟨1, 50, 50⟩, ⟨1, 20, 20⟩] = some [.betrag 900, .betrag 900] ∧
    verteilung 900 [⟨0, 0, 0⟩] = none ∧ verteilung 900 [] = none ∧ restvermoegen 5000 1200 = 3800 ∧ restvermoegen 1000 1500 = 0 := by decide

/-- Hilfssatz: Die Summe der linear aus Gewicht und Saldo berechneten Beträge. -/
theorem summe_linear (a c : Int) (gs : List Gesellschafter) :
    (gs.map (fun g => a * (g.gewicht : Int) + g.saldo * c)).sum = a * (summeGewichte gs : Int) + summeSalden gs * c := by
  induction gs with
  | nil => simp [summeGewichte, summeSalden]
  | cons g gs ih =>
    simp only [List.map_cons, List.sum_cons, ih, summeGewichte, summeSalden] at *
    simp only [Int.natCast_add, Int.mul_add, Int.add_mul]
    omega

/-- § 155 Abs 1, Lesart 2: Die Beträge aller Gesellschafter ergeben zusammen den Rest (mal Summe der Gewichte). -/
theorem summe_quote (rest : Nat) (gs : List Gesellschafter) :
    (anspruchNachQuote rest gs).sum = (rest : Int) * (summeGewichte gs : Int) := by
  have h := summe_linear (rest : Int) 0 gs
  simp only [anspruchNachQuote]
  have e : (gs.map (fun g => (rest : Int) * g.gewicht)) = gs.map (fun g => (rest : Int) * (g.gewicht : Int) + g.saldo * 0) := by
    simp
  rw [e, h]
  simp

/-- § 155 Abs 1, Lesart 1: Auch bei Verrechnung mit Guthaben und Verbindlichkeiten ergeben die Beträge aller Gesellschafter zusammen den Rest (mal Summe der Gewichte): Jede Lesart ist eine mögliche Verteilung. -/
theorem summe_verrechnung (rest : Nat) (gs : List Gesellschafter) :
    (anspruchMitVerrechnung rest gs).sum = (rest : Int) * (summeGewichte gs : Int) := by
  have h := summe_linear ((rest : Int) - summeSalden gs) (summeGewichte gs : Int) gs
  simp only [anspruchMitVerrechnung]
  rw [h]
  rw [Int.sub_mul]
  omega

/-- § 155 Abs 1: Haben alle Gesellschafter den Saldo null, stimmen die beiden Lesarten überein. -/
theorem lesarten_gleich_ohne_salden (rest : Nat) (gs : List Gesellschafter) (h : ∀ g ∈ gs, g.saldo = 0) :
    anspruchMitVerrechnung rest gs = anspruchNachQuote rest gs := by
  have hs : summeSalden gs = 0 := by
    unfold summeSalden
    induction gs with
    | nil => rfl
    | cons g gs ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [h g (by simp), ih (fun x hx => h x (by simp [hx]))]
      rfl
  simp only [anspruchMitVerrechnung, anspruchNachQuote, hs]
  apply List.map_congr_left
  intro g hg
  rw [h g hg]
  simp

/-- § 155 Abs 2: Zurückbehalten und vorläufig Verteilbares ergeben zusammen das verfügbare Geld. -/
theorem hoechstbetrag_und_zurueckbehalt (geld erforderlich : Nat) : hoechstbetragVorlaeufigeVerteilung geld erforderlich + zurueckbehalt geld erforderlich = geld := by
  simp only [hoechstbetragVorlaeufigeVerteilung, zurueckbehalt]
  omega

/-- § 155 Abs 2 Satz 1 und 2 an Beispielen (beidseitig: Geld reicht gerade, reicht nicht). -/
theorem hoechstbetrag_beispiele :
    hoechstbetragVorlaeufigeVerteilung 1000 300 = 700 ∧ zurueckbehalt 1000 300 = 300 ∧ hoechstbetragVorlaeufigeVerteilung 1000 1000 = 0 ∧ hoechstbetragVorlaeufigeVerteilung 1000 1500 = 0 ∧ zurueckbehalt 1000 1500 = 1000 ∧
    hoechstbetragVorlaeufigeVerteilung 1000 0 = 1000 := by decide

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

/-- § 156 („soweit“): Je Vorschrift anwendbar, solange sich nichts anderes ergibt; bei einem anderen nicht; nach der Beendigung offen. Eine Liste von Vorschriften gibt für jede ein eigenes Ergebnis. -/
theorem liquidation_titel_beispiele :
    vorschriftAnwendbar false .nein = .ja ∧ vorschriftAnwendbar false .ja = .nein ∧ vorschriftAnwendbar false .offen = .offen ∧
    vorschriftAnwendbar true .nein = .offen ∧
    vorschriftenAnwendbar false [(121, 2, .nein), (122, 1, .ja), (118, 1, .offen)] = [(121, 2, .ja), (122, 1, .nein), (118, 1, .offen)] := by decide

/-- § 156 mit § 155 Abs 2 Satz 3 und § 122 Abs 1 (OG-Regeln): Für § 122 Abs 1 ergibt sich in der Liquidation ein anderes, die Vorschrift ist nicht anwendbar; für § 121 Abs 2 und § 122 Abs 2 sagt § 155 nichts, die Anwendbarkeit bleibt `offen` (das Ergebnis hängt von der Wertung „anderes ergibt sich“ ab). -/
theorem liquidation_titel_og_beispiele :
    vorschriftAnwendbar false (anderesNachParagraph155 122 1) = .nein ∧ vorschriftAnwendbar false (anderesNachParagraph155 121 2) = .offen ∧
    vorschriftAnwendbar false (anderesNachParagraph155 122 2) = .offen := by decide

end AustrianLawLean.UGB.UnbeschraenkbarkeitBefugnisse
