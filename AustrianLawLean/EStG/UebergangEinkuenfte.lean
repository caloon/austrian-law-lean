import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen zu den Einkünften: Zehntelabsetzungen, Veräußerungsvorgänge, Pensionskassenübertragung (§§ 119, 120, 124 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): § 119 (`NOR12055128`), § 120 (`NOR12050051`), § 124 (`NOR40274905`).

§ 119 und § 120 gehören zu den Übergangsbestimmungen der Stammfassung (BGBl. Nr. 400/1988) und regeln, wie das neue Recht von 1989 an die
Zehntelabsetzungen des EStG 1972 und die Veräußerungsvorgänge vor und nach dem 1. 1. 1989 behandelt. § 124 regelt die Übertragung von
Pensionszusagen auf Pensionskassen und betriebliche Kollektivversicherungen. Die Anwendungsbeginne anderer Übergangsbestimmungen
(§§ 124a, 125, 127, 130 bis 134) stehen in `Anwendungsbeginn`, die Vorauszahlungen und Freibetragsbescheide (§§ 121, 122) in
`UebergangVorauszahlung` und die Kapitalertragsteuer (§ 123) in `UebergangKapitalertrag`. Die Regeln, auf die verwiesen wird (§§ 27, 28, 30, 31, 4,
116 EStG 1988), stehen im Gesetz selbst; sie sind hier nur genannt, nicht nachgebaut.

Zitate:
* **§ 119 EStG 1988:**
  * § 119 Abs 1: „§ 27 Abs. 3 ist auch auf Genußscheine und junge Aktien anzuwenden, die vor dem 1. Jänner 1989 erworben worden sind.“
  * § 119 Abs 2: „Bei Erwerben von Todes wegen gelten Zehntelabsetzungen gemäß § 28 Abs. 2 EStG 1972 als Teilbeträge im Sinne des § 28 Abs. 3.“
  * § 119 Abs 3: „Wurden Werbungskosten nach § 28 Abs. 2 EStG 1972 auf zehn Jahre verteilt geltend gemacht, so sind die restlichen Teilbeträge auch nach Inkrafttreten dieses Bundesgesetzes in unveränderter Höhe zu berücksichtigen.“
  * § 119 Abs 4: „§ 28 Abs. 6 gilt nicht, soweit vor dem Inkrafttreten dieses Bundesgesetzes Anschaffungs- oder Herstellungskosten sowie Instandhaltungs- oder Instandsetzungsaufwand als Werbungskosten berücksichtigt wurden.“
  * § 119 Abs 5 Satz 1: „Für die Ermittlung der besonderen Einkünfte aus Vermietung und Verpachtung (§ 28 Abs. 7) gelten Zehntelabsetzungen gemäß § 28 Abs. 2 EStG 1972 insoweit als Teilbeträge gemäß § 28 Abs. 3, als sie auf Herstellungsaufwand entfallen.“
  * § 119 Abs 5 Satz 2: „Eine Verrechnung von Herstellungsaufwand nach § 116 Abs. 5 ist im Rahmen des § 28 Abs. 7 einer Absetzung von Herstellungsaufwand in Teilbeträgen nach § 28 Abs. 3 gleichzuhalten.“
* **§ 120 EStG 1988:**
  * § 120: „Die §§ 30 und 31 gelten für Veräußerungsvorgänge nach dem 31. Dezember 1988.“
* **§ 124 EStG 1988:**
  * § 124 Satz 1: „Werden Anwartschaften und Leistungsverpflichtungen aus Pensionszusagen und direkten Leistungszusagen (§ 14 Abs. 6) nach Maßgabe des Betriebspensionsgesetzes auf Pensionskassen im Sinne des Pensionskassengesetzes und betriebliche Kollektivversicherungen im Sinne des § 93 des VAG 2016 übertragen, gilt folgendes:“
  * § 124 Z 1: „Für die Übertragung ist die Zehnprozentgrenze des § 4 Abs. 4 Z 2 lit. a nicht anzuwenden.“
  * § 124 Z 2 Satz 1: „Das Deckungserfordernis (§ 48 des Pensionskassengesetzes und § 96 des VAG 2016) ist zum Übertragungsstichtag zu passivieren.“
  * § 124 Z 2 Satz 2: „Der Unterschiedsbetrag zwischen der steuerwirksam gebildeten Pensionsrückstellung und dem Deckungserfordernis ist zu aktivieren und gleichmäßig auf zehn Jahre verteilt abzusetzen.“
  * § 124 Z 3: „Fällt der Übertragungsstichtag auf einen Bilanzstichtag, ist die steuerwirksam zu bildende Pensionsrückstellung zum Übertragungsstichtag heranzuziehen, andernfalls ist die steuerwirksam gebildete Pensionsrückstellung zu dem dem Übertragungsstichtag unmittelbar vorangegangenen Bilanzstichtag heranzuziehen.“
  * § 124 Z 4 Satz 1: „Der Übertragungsstichtag kann – sofern dies in der Betriebsvereinbarung oder der Vereinbarung nach §§ 3 Abs. 2 oder 6a Abs. 2 des Betriebspensionsgesetzes vorgesehen ist – mit steuerlicher Wirkung auf einen Zeitpunkt vor der Unterfertigung des Pensionskassenvertrages oder des betrieblichen Kollektivversicherungsvertrages oder seiner Änderung, längstens aber auf den Beginn des Wirtschaftsjahres zurückbezogen werden.“
  * § 124 Z 4 Satz 2: nur Anmerkung (Anm.: Z 5 aufgehoben durch Art. 1 Z 22, BGBl. I Nr. 97/2025)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §119`, `EStG §120`, `EStG §124`, mit Text, erste 10 Treffer): jeweils 0 Treffer. 0 Treffer heißt nur,
dass unter dieser Norm im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht
geprüft. VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Vorzeichen des Unterschiedsbetrags (§ 124 Z 2 Satz 2):** Der Text spricht vom „Unterschiedsbetrag zwischen der steuerwirksam gebildeten
  Pensionsrückstellung und dem Deckungserfordernis“, der „zu aktivieren“ ist. Er unterscheidet nicht, ob die Rückstellung das Deckungserfordernis
  übersteigt oder umgekehrt. Das Modell führt den Unterschied mit Vorzeichen (`unterschiedCent`); bei negativem Wert (Deckungserfordernis über der
  Rückstellung) trifft der Text keine Aussage, und `zuAktivierenCent` liefert dann `none`, es wird nichts verteilt.
* **Einleitungsvoraussetzung (§ 124 Z 2 und Z 3):** Der Einleitungssatz verlangt eine Übertragung „nach Maßgabe des Betriebspensionsgesetzes“. Das Modell prüft das für alle
  Ziffern gleich (`zehnprozentgrenze`, `passiviertCent`, `massgeblicheRueckstellungCent`, `rueckbezugGedeckt`); ohne sie sagen Z 2 und Z 3 nichts (`none`).
* **Welches Wirtschaftsjahr (§ 124 Z 4 Satz 1):** Der Rückbezug darf „längstens aber auf den Beginn des Wirtschaftsjahres“ gehen. Der Text sagt nicht,
  ob das Wirtschaftsjahr der Unterfertigung oder des Übertragungsstichtags gemeint ist; das Modell nimmt den Beginn als Eingabe.
* **„soweit“ in § 119 Abs 4:** Der Text nimmt nur den Teil des Aufwands aus, der früher als Werbungskosten berücksichtigt wurde. Für den Rest sagt
  § 119 Abs 4 nichts; ob § 28 Abs 6 dafür gilt, regelt § 28 Abs 6 selbst (`nichtAusgenommenCent` beschreibt nur das, was nicht ausgenommen ist).

## Befunde

* **§ 120 (`veraeusserungAngeordnet`):** Der 31. Dezember 1988 gehört nicht mehr zu den Veräußerungsvorgängen „nach dem 31. Dezember 1988“, der
  1. Jänner 1989 schon. Für frühere Vorgänge sagt § 120 nichts, das Modell liefert dort `Anordnung.hierNichtGeregelt`, nicht „gilt nicht“.
* **§ 119 Abs 4 (`ausgenommen_und_rest`):** Ausgenommenes und nicht Ausgenommenes ergeben zusammen den Aufwand; war nichts früher berücksichtigt,
  wird nichts ausgenommen, und ein früher berücksichtigter Betrag über dem Aufwand nimmt nur den Aufwand aus.
* **§ 119 Abs 3 (`restsumme`):** Die restlichen Teilbeträge bleiben „in unveränderter Höhe“: Anzahl mal Betrag, auch ohne dass sich etwas ändert.
* **§ 119 Abs 5 (`verrechnung_wie_teilbetrag`):** Eine Verrechnung nach § 116 Abs 5 zählt im Rahmen des § 28 Abs 7 wie eine Absetzung in Teilbeträgen
  nach § 28 Abs 3; die Zehntelabsetzungen zählen nur, soweit sie auf Herstellungsaufwand entfallen.
* **§ 124 Z 2 (`verteilung_summe`):** Die zehn Jahresbeträge ergeben zusammen genau den Unterschiedsbetrag.
* **§ 124 Z 3 (`massgebliche_rueckstellung`):** Am Bilanzstichtag zählt die zu bildende, sonst die am vorangegangenen Bilanzstichtag gebildete Rückstellung.
* **§ 124 Z 4 (`rueckbezug_grenzen`):** Der Rückbezug auf den Beginn des Wirtschaftsjahres ist noch gedeckt, der Tag davor nicht; ohne Vereinbarung ist er nicht gedeckt.
* **Nicht-Leerheit:** `beispiel_uebertragung` rechnet eine Übertragung mit Unterschiedsbetrag durch.

**Annahmen:** Beträge in ganzen Cent. Die zehn Jahresbeträge teilt `verteilung` so auf, dass neun gleich hoch sind und das zehnte den Rest trägt (der Text
verlangt „gleichmäßig“ und nennt keine Rundung; der Rest im letzten Jahr ist eine Annahme des Modells). Wer Eingaben wie „vor 1989 erworben“ oder
„Erwerb von Todes wegen“ feststellt, tut das außerhalb des Modells (Tatsachen als Pflichtfelder).

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 68 Mutanten, 56 gültig, 55 getötet, 1 überlebt, 12 ungültig (Fehler in einer Definition).

* **Überlebender:** Vertauschte Argumente in `nichtAusgenommenCent` (`ausgenommenCent` bisherBeruecksichtigtCent aufwandCent statt aufwandCent bisherBeruecksichtigtCent). `ausgenommenCent` ist ein `min`, und `min` ist symmetrisch; der Mutant ist gleichwertig und kann nicht gebrochen werden.
* **Satz ohne brechenden Mutanten, `verrechnung_wie_teilbetrag`:** Er stellt die Gleichheit zweier Fälle von `alsTeilbetragAbs7Cent` fest und prüft an einem Beispiel (1 000 und 400 Cent) den Wert. Von Hand geprüft: Setzt man den Fall der Verrechnung auf `min` statt auf den ganzen Betrag, bricht der Satz.
* **Definition ohne gültigen Mutanten, `restsumme`:** Die Mutationswerkzeuge finden an der Definition keine übersetzbare Änderung; von Hand geprüft: `+ 1` auf die Summe bricht `restsumme_eq` und die Beispielsätze.

## Nicht modelliert

* @nicht-modelliert p124/z4/satz2: Anmerkung des RIS („Z 5 aufgehoben durch Art. 1 Z 22, BGBl. I Nr. 97/2025“), keine geltende Regel; der Wortlaut der aufgehobenen Z 5 steht nicht mehr im Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 119, 120, 124 EStG 1988 (Übergangsbestimmungen zu Einkünften, Zehntelabsetzung, Pensionsübertragung) | `abs2_nur_todes_wegen`, `unterschied_grenzen`, `genussschein_grenzen`

namespace AustrianLawLean.EStG.UebergangEinkuenfte

open AustrianLawLean.Grundlagen

/-! ## Ergebnis „angeordnet“ -/

/-- Was eine Übergangsbestimmung zu einem Fall sagt: Sie ordnet etwas an, oder sie sagt zu dem Fall nichts. „Nichts gesagt“ ist
    ausdrücklich nicht „gilt nicht“ (Umkehrschluss ausgeschlossen). -/
inductive Anordnung where
  /-- Die Bestimmung ordnet die Rechtsfolge an. -/
  | angeordnet
  /-- Die Bestimmung sagt zu diesem Fall nichts; anwendbar ist das, was das übrige Gesetz sagt. -/
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-! ## § 120: Veräußerungsvorgänge -/

/-- Letzter Tag vor dem neuen Recht: 31. Dezember 1988 („nach dem 31. Dezember 1988“, § 120). -/
def stichtag1988 : Datum := ⟨1988, 12, 31⟩

/-- § 120: Die §§ 30 und 31 gelten für Veräußerungsvorgänge nach dem 31. Dezember 1988. Für Vorgänge am 31. 12. 1988 oder früher sagt § 120
    nichts.
    @key p120/t1 -/
def veraeusserungAngeordnet (vorgang : Datum) : Anordnung :=
  if Datum.lt stichtag1988 vorgang then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle des Stichtags beidseitig: 31. 12. 1988 nicht, 1. 1. 1989 ja; der Tag davor ebenfalls nicht. -/
theorem veraeusserung_grenzen :
    veraeusserungAngeordnet ⟨1988, 12, 31⟩ = .hierNichtGeregelt ∧ veraeusserungAngeordnet ⟨1989, 1, 1⟩ = .angeordnet ∧
    veraeusserungAngeordnet ⟨1988, 12, 30⟩ = .hierNichtGeregelt ∧ veraeusserungAngeordnet ⟨1989, 1, 2⟩ = .angeordnet := by decide

/-! ## § 119: Zehntelabsetzungen des EStG 1972 -/

/-- § 119 Abs 1: Wird § 27 Abs 3 auf einen Genußschein oder eine junge Aktie angewendet, die vor dem 1. Jänner 1989 erworben wurde? Der Text
    sagt „auch“: Für Erwerbe vor 1989 ordnet er die Anwendung an, für spätere Erwerbe sagt § 119 Abs 1 nichts.
    @key p119/abs1 -/
def genussscheinErwerb (erwerb : Datum) : Anordnung :=
  if Datum.lt erwerb ⟨1989, 1, 1⟩ then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle: 31. 12. 1988 wird erfasst, 1. 1. 1989 nicht (dort gilt § 27 Abs 3 ohne § 119). -/
theorem genussschein_grenzen :
    genussscheinErwerb ⟨1988, 12, 31⟩ = .angeordnet ∧ genussscheinErwerb ⟨1989, 1, 1⟩ = .hierNichtGeregelt := by decide

/-- Eine Zehntelabsetzung nach § 28 Abs 2 EStG 1972 (Tatsachen als Pflichtfelder). -/
structure Zehntelabsetzung where
  /-- Höhe eines Zehntels in Cent. -/
  betragJeZehntelCent : Nat
  /-- Zahl der noch nicht abgesetzten Zehntel (Teilbeträge). -/
  restlicheZehntel : Nat
  /-- Der Erwerb war ein Erwerb von Todes wegen. -/
  erwerbVonTodesWegen : Bool
  /-- Die Werbungskosten wurden nach § 28 Abs 2 EStG 1972 auf zehn Jahre verteilt geltend gemacht. -/
  aufZehnJahreVerteilt : Bool

/-- § 119 Abs 2: Bei Erwerben von Todes wegen gelten Zehntelabsetzungen als Teilbeträge im Sinne des § 28 Abs 3. Für andere Erwerbe sagt Abs 2
    nichts.
    @key p119/abs2 -/
def alsTeilbetragAbs2 (z : Zehntelabsetzung) : Anordnung :=
  if z.erwerbVonTodesWegen then .angeordnet else .hierNichtGeregelt

/-- Befund zu Abs 2: Nur bei Erwerb von Todes wegen gilt die Zehntelabsetzung als Teilbetrag; sonst sagt Abs 2 nichts. -/
theorem abs2_nur_todes_wegen :
    alsTeilbetragAbs2 ⟨1000, 3, true, false⟩ = .angeordnet ∧ alsTeilbetragAbs2 ⟨1000, 3, false, false⟩ = .hierNichtGeregelt ∧
    alsTeilbetragAbs2 ⟨1000, 3, true, true⟩ = .angeordnet := by decide

/-- § 119 Abs 3: Wurden Werbungskosten auf zehn Jahre verteilt geltend gemacht, sind die restlichen Teilbeträge auch nach Inkrafttreten in
    unveränderter Höhe zu berücksichtigen: so viele Beträge, wie Zehntel übrig sind, je in der bisherigen Höhe. Sonst sagt Abs 3 nichts.
    @key p119/abs3 -/
def restlicheTeilbetraege (z : Zehntelabsetzung) : Option (List Nat) :=
  if z.aufZehnJahreVerteilt then some (List.replicate z.restlicheZehntel z.betragJeZehntelCent) else none

/-- Summe der restlichen Teilbeträge nach Abs 3. -/
def restsumme (z : Zehntelabsetzung) : Option Nat := (restlicheTeilbetraege z).map List.sum

/-- Befund zu Abs 3: Die Summe ist Anzahl mal Betrag („in unveränderter Höhe“); ohne Verteilung auf zehn Jahre liefert das Modell nichts. -/
theorem restsumme_eq (z : Zehntelabsetzung) :
    restsumme z = if z.aufZehnJahreVerteilt then some (z.restlicheZehntel * z.betragJeZehntelCent) else none := by
  unfold restsumme restlicheTeilbetraege
  split
  · simp [List.sum_replicate_nat]
  · rfl

/-- Nicht-Leerheit zu Abs 3: Vier Zehntel zu 50 000 Cent ergeben 200 000 Cent, genauso viele Beträge. -/
theorem restsumme_beispiel :
    restsumme ⟨50000, 4, false, true⟩ = some 200000 ∧ (restlicheTeilbetraege ⟨50000, 4, false, true⟩).map List.length = some 4 ∧
    restsumme ⟨50000, 4, false, false⟩ = none := by decide

/-- § 119 Abs 4: Der Teil des Aufwands (Anschaffungs- oder Herstellungskosten sowie Instandhaltungs- oder Instandsetzungsaufwand), der vor dem
    Inkrafttreten schon als Werbungskosten berücksichtigt wurde; für diesen Teil gilt § 28 Abs 6 nicht („soweit“).
    @key p119/abs4 -/
def ausgenommenCent (aufwandCent bisherBeruecksichtigtCent : Nat) : Nat := min aufwandCent bisherBeruecksichtigtCent

/-- Der Teil des Aufwands, den Abs 4 nicht ausnimmt. Ob § 28 Abs 6 dafür gilt, sagt Abs 4 nicht; das regelt § 28 Abs 6. -/
def nichtAusgenommenCent (aufwandCent bisherBeruecksichtigtCent : Nat) : Nat :=
  aufwandCent - ausgenommenCent aufwandCent bisherBeruecksichtigtCent

/-- Befund zu Abs 4: Ausgenommenes und nicht Ausgenommenes ergeben den Aufwand; ohne frühere Berücksichtigung wird nichts ausgenommen, bei
    früherer Berücksichtigung über dem Aufwand wird nur der Aufwand ausgenommen. -/
theorem ausgenommen_und_rest (a b : Nat) :
    ausgenommenCent a b + nichtAusgenommenCent a b = a ∧ ausgenommenCent a 0 = 0 ∧ ausgenommenCent a (a + 1) = a := by
  simp only [nichtAusgenommenCent, ausgenommenCent]
  omega

/-- Nicht-Leerheit zu Abs 4: Von 1 000 Cent Aufwand sind 300 früher berücksichtigt, 700 sind nicht ausgenommen. -/
theorem ausgenommen_beispiel : ausgenommenCent 1000 300 = 300 ∧ nichtAusgenommenCent 1000 300 = 700 := by decide

/-- Form, in der Herstellungsaufwand bei den besonderen Einkünften aus Vermietung und Verpachtung (§ 28 Abs 7) abgesetzt wurde. -/
inductive Absetzungsart where
  /-- Absetzung von Herstellungsaufwand in Teilbeträgen nach § 28 Abs 3. -/
  | teilbetraegeAbs3
  /-- Zehntelabsetzung nach § 28 Abs 2 EStG 1972. -/
  | zehntel1972
  /-- Verrechnung von Herstellungsaufwand nach § 116 Abs 5. -/
  | verrechnungParagraph116Abs5
  deriving DecidableEq, Repr

/-- § 119 Abs 5: Der Betrag, der für die Ermittlung der besonderen Einkünfte aus Vermietung und Verpachtung (§ 28 Abs 7) als Teilbetrag nach
    § 28 Abs 3 gilt. Zehntelabsetzungen zählen nur, soweit sie auf Herstellungsaufwand entfallen (Satz 1); eine Verrechnung nach § 116 Abs 5 ist einer
    Absetzung von Herstellungsaufwand in Teilbeträgen gleichzuhalten (Satz 2).
    @key p119/abs5/satz1
    @key p119/abs5/satz2 -/
def alsTeilbetragAbs7Cent (art : Absetzungsart) (betragCent herstellungsanteilCent : Nat) : Nat :=
  match art with
  | .teilbetraegeAbs3 => betragCent
  | .verrechnungParagraph116Abs5 => betragCent
  | .zehntel1972 => min betragCent herstellungsanteilCent

/-- Befund zu Abs 5 Satz 2: Eine Verrechnung nach § 116 Abs 5 zählt genauso viel wie eine Absetzung in Teilbeträgen. -/
theorem verrechnung_wie_teilbetrag (b h : Nat) :
    alsTeilbetragAbs7Cent .verrechnungParagraph116Abs5 b h = alsTeilbetragAbs7Cent .teilbetraegeAbs3 b h ∧
    alsTeilbetragAbs7Cent .verrechnungParagraph116Abs5 1000 400 = 1000 ∧ alsTeilbetragAbs7Cent .teilbetraegeAbs3 1000 400 = 1000 := by
  simp [alsTeilbetragAbs7Cent]

/-- Befund zu Abs 5 Satz 1: Eine Zehntelabsetzung zählt nie mehr als ihr Herstellungsanteil und nie mehr als sie selbst; entfällt nichts auf
    Herstellungsaufwand, zählt sie nicht. -/
theorem zehntel_nur_herstellung (b h : Nat) :
    alsTeilbetragAbs7Cent .zehntel1972 b h ≤ h ∧ alsTeilbetragAbs7Cent .zehntel1972 b h ≤ b ∧
    alsTeilbetragAbs7Cent .zehntel1972 b 0 = 0 := by
  simp only [alsTeilbetragAbs7Cent]
  omega

/-- Nicht-Leerheit zu Abs 5: Von einer Zehntelabsetzung zu 1 000 Cent entfallen 400 auf Herstellungsaufwand, nur 400 zählen. -/
theorem zehntel_beispiel : alsTeilbetragAbs7Cent .zehntel1972 1000 400 = 400 := by decide

/-! ## § 124: Übertragung von Pensionszusagen auf Pensionskassen -/

/-- Eine Übertragung von Anwartschaften und Leistungsverpflichtungen aus Pensionszusagen und direkten Leistungszusagen (§ 14 Abs 6) auf eine
    Pensionskasse oder betriebliche Kollektivversicherung (Tatsachen als Pflichtfelder). -/
structure Pensionsuebertragung where
  /-- Die Übertragung erfolgt „nach Maßgabe des Betriebspensionsgesetzes“ (Voraussetzung des Einleitungssatzes). -/
  nachBetriebspensionsgesetz : Bool
  /-- Der Übertragungsstichtag ist ein Bilanzstichtag. -/
  stichtagIstBilanzstichtag : Bool
  /-- Die zum Übertragungsstichtag steuerwirksam zu bildende Pensionsrückstellung (Cent). -/
  rueckstellungZuBildenCent : Nat
  /-- Die am unmittelbar vorangegangenen Bilanzstichtag steuerwirksam gebildete Pensionsrückstellung (Cent). -/
  rueckstellungVorigerBilanzstichtagCent : Nat
  /-- Das Deckungserfordernis (§ 48 PKG, § 96 VAG 2016) zum Übertragungsstichtag (Cent). -/
  deckungserfordernisCent : Nat

/-- Was § 124 Z 1 zur Zehnprozentgrenze des § 4 Abs 4 Z 2 lit a sagt. -/
inductive Zehnprozentgrenze where
  /-- Die Grenze ist für die Übertragung nicht anzuwenden. -/
  | nichtAnzuwenden
  /-- Z 1 sagt nichts, weil keine Übertragung nach dem Betriebspensionsgesetz vorliegt. -/
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- § 124 Z 1: Für die Übertragung ist die Zehnprozentgrenze des § 4 Abs 4 Z 2 lit a nicht anzuwenden.
    @key p124/t1/satz1
    @key p124/z1 -/
def zehnprozentgrenze (u : Pensionsuebertragung) : Zehnprozentgrenze :=
  if u.nachBetriebspensionsgesetz then .nichtAnzuwenden else .hierNichtGeregelt

/-- § 124 Z 3: Die maßgebliche Pensionsrückstellung: Fällt der Übertragungsstichtag auf einen Bilanzstichtag, die zum Übertragungsstichtag
    steuerwirksam zu bildende, andernfalls die zum unmittelbar vorangegangenen Bilanzstichtag steuerwirksam gebildete. Wie Z 1 und Z 4 gilt auch Z 3
    nur bei einer Übertragung nach Maßgabe des Betriebspensionsgesetzes (Einleitung); sonst sagt § 124 nichts (`none`).
    @key p124/z3 -/
def massgeblicheRueckstellungCent (u : Pensionsuebertragung) : Option Nat :=
  if u.nachBetriebspensionsgesetz then
    some (if u.stichtagIstBilanzstichtag then u.rueckstellungZuBildenCent else u.rueckstellungVorigerBilanzstichtagCent)
  else none

/-- § 124 Z 2 Satz 1: Das Deckungserfordernis ist zum Übertragungsstichtag zu passivieren; der Betrag, der passiviert wird. Nur bei einer Übertragung nach
    Maßgabe des Betriebspensionsgesetzes (Einleitung), sonst `none`.
    @key p124/z2/satz1 -/
def passiviertCent (u : Pensionsuebertragung) : Option Nat :=
  if u.nachBetriebspensionsgesetz then some u.deckungserfordernisCent else none

/-- § 124 Z 2 Satz 2: Der Unterschiedsbetrag zwischen der (nach Z 3 maßgeblichen) steuerwirksam gebildeten Pensionsrückstellung und dem
    Deckungserfordernis, mit Vorzeichen (Rückstellung minus Deckungserfordernis); `none` ohne Übertragung nach dem Betriebspensionsgesetz. -/
def unterschiedCent (u : Pensionsuebertragung) : Option Int :=
  (massgeblicheRueckstellungCent u).map fun r => (r : Int) - (u.deckungserfordernisCent : Int)

/-- § 124 Z 2 Satz 2: Der zu aktivierende Unterschiedsbetrag in Cent. Der Text sagt nur „zu aktivieren“; liegt das Deckungserfordernis über der Rückstellung (negativer
    Unterschied), trifft er keine Aussage, das Ergebnis ist dann `none` (siehe Spannungen).
    @key p124/z2/satz2 -/
def zuAktivierenCent (u : Pensionsuebertragung) : Option Nat :=
  match unterschiedCent u with
  | some d => if 0 ≤ d then some d.toNat else none
  | none => none

/-- § 124 Z 2 Satz 2: Der zu aktivierende Betrag ist gleichmäßig auf zehn Jahre verteilt abzusetzen: Neun gleiche Jahresbeträge und
    ein zehnter, der den Rest trägt (Annahme des Modells; der Text nennt keine Rundung). -/
def verteilung (betragCent : Nat) : List Nat :=
  List.replicate 9 (betragCent / 10) ++ [betragCent - 9 * (betragCent / 10)]

/-- Befund zu Z 2: Zehn Jahresbeträge, zusammen genau der zu aktivierende Betrag. -/
theorem verteilung_summe (n : Nat) : (verteilung n).length = 10 ∧ (verteilung n).sum = n := by
  unfold verteilung
  refine ⟨by simp, ?_⟩
  simp
  omega

/-- Befund zu Z 3: Am Bilanzstichtag zählt die zu bildende Rückstellung, sonst die des vorangegangenen Bilanzstichtags; ohne Übertragung nach dem Betriebspensionsgesetz nichts. -/
theorem massgebliche_rueckstellung (a b d : Nat) :
    massgeblicheRueckstellungCent ⟨true, true, a, b, d⟩ = some a ∧ massgeblicheRueckstellungCent ⟨true, false, a, b, d⟩ = some b ∧
    massgeblicheRueckstellungCent ⟨false, true, a, b, d⟩ = none ∧ massgeblicheRueckstellungCent ⟨false, false, a, b, d⟩ = none := by
  simp [massgeblicheRueckstellungCent]

/-- Befund zu Z 2 und Z 3: Ohne Übertragung nach dem Betriebspensionsgesetz sagen Z 2 und Z 3 nichts; bei negativem Unterschied wird nichts zu aktivieren festgelegt,
    bei Unterschied null ist null zu aktivieren. -/
theorem unterschied_grenzen :
    passiviertCent ⟨false, true, 120000, 90000, 100000⟩ = none ∧ unterschiedCent ⟨false, true, 120000, 90000, 100000⟩ = none ∧
    zuAktivierenCent ⟨false, true, 120000, 90000, 100000⟩ = none ∧
    unterschiedCent ⟨true, true, 90000, 90000, 100000⟩ = some (-10000) ∧ zuAktivierenCent ⟨true, true, 90000, 90000, 100000⟩ = none ∧
    zuAktivierenCent ⟨true, true, 100000, 90000, 100000⟩ = some 0 ∧ zuAktivierenCent ⟨true, true, 100001, 90000, 100000⟩ = some 1 ∧
    zuAktivierenCent ⟨true, true, 99999, 90000, 100000⟩ = none ∧ zuAktivierenCent ⟨true, false, 99999, 100005, 100000⟩ = some 5 := by decide

/-- § 124 Z 4 Satz 1: Der Übertragungsstichtag kann mit steuerlicher Wirkung auf einen Zeitpunkt vor der Unterfertigung des Vertrags oder seiner
    Änderung zurückbezogen werden, sofern dies in der Betriebsvereinbarung oder der Vereinbarung nach § 3 Abs 2 oder § 6a Abs 2 des
    Betriebspensionsgesetzes vorgesehen ist, längstens aber auf den Beginn des Wirtschaftsjahres. Gedeckt ist ein Rückbezug nur, wenn
    die Voraussetzungen vorliegen; ein darüber hinausgehender Rückbezug ist durch Z 4 nicht gedeckt.
    @key p124/z4/satz1 -/
def rueckbezugGedeckt (u : Pensionsuebertragung) (vereinbarungSiehtVor : Bool) (wirtschaftsjahrBeginn gewuenschterStichtag : Datum) : Bool :=
  u.nachBetriebspensionsgesetz && vereinbarungSiehtVor && Datum.le wirtschaftsjahrBeginn gewuenschterStichtag

/-- Grenzfälle zu Z 4: Der Beginn des Wirtschaftsjahres selbst ist gedeckt, der Tag davor nicht; ohne Vereinbarung nicht gedeckt. -/
theorem rueckbezug_grenzen (u : Pensionsuebertragung) (h : u.nachBetriebspensionsgesetz = true) :
    rueckbezugGedeckt u true ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ rueckbezugGedeckt u true ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = false ∧
    rueckbezugGedeckt u false ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = false := by
  simp [rueckbezugGedeckt, h, Datum.le]

/-- Nicht-Leerheit: Stichtag ist Bilanzstichtag; zu bildende Rückstellung 120 000 Cent, Deckungserfordernis 100 000 Cent: Unterschied 20 000, zehn
    Jahresbeträge zu 2 000 Cent. -/
theorem beispiel_uebertragung :
    let u : Pensionsuebertragung := ⟨true, true, 120000, 90000, 100000⟩
    massgeblicheRueckstellungCent u = some 120000 ∧ unterschiedCent u = some 20000 ∧ zuAktivierenCent u = some 20000 ∧
    verteilung 20000 = List.replicate 10 2000 ∧ zehnprozentgrenze u = .nichtAnzuwenden ∧ passiviertCent u = some 100000 := by decide

end AustrianLawLean.EStG.UebergangEinkuenfte
