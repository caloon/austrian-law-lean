import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.UStG.Aufzeichnung

/-!
# Besteuerung von Reiseleistungen, Margenbesteuerung (§ 23 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 23 (`NOR40235505`).

Zitate:
* **§ 23 UStG 1994:**
  * § 23 Abs 1 Satz 1: „Die nachfolgenden Vorschriften gelten für Reiseleistungen eines Unternehmers,“
  * § 23 Abs 1 Strich 1: „soweit der Unternehmer dabei gegenüber dem Leistungsempfänger im eigenen Namen auftritt und“
  * § 23 Abs 1 Strich 2: „Reisevorleistungen in Anspruch nimmt.“
  * § 23 Abs 2 Satz 1: „Die Leistung des Unternehmers ist als sonstige Leistung anzusehen.“
  * § 23 Abs 2 Satz 2: „Erbringt der Unternehmer an einen Leistungsempfänger im Rahmen einer Reise mehrere Leistungen dieser Art, so gelten sie als eine einheitliche sonstige Leistung.“
  * § 23 Abs 3 Satz 1: „Die sonstige Leistung wird an dem Ort ausgeführt, von dem aus der Unternehmer sein Unternehmen betreibt.“
  * § 23 Abs 3 Satz 2: „Wird die sonstige Leistung von einer Betriebsstätte ausgeführt, gilt die Betriebsstätte als der Ort der sonstigen Leistung.“
  * § 23 Abs 4: „Reisevorleistungen sind Lieferungen und sonstige Leistungen Dritter, die den Kunden unmittelbar zugutekommen.“
  * § 23 Abs 5: „Die sonstige Leistung ist steuerfrei, wenn die Reisevorleistungen im Drittlandsgebiet bewirkt werden.“
  * § 23 Abs 6 Satz 1: „Sind die Reisevorleistungen nur zum Teil Reisevorleistungen im Sinne des Abs. 5, so ist nur der Teil der sonstigen Leistung steuerfrei, dem die im Abs. 5 bezeichneten Reisevorleistungen zuzurechnen sind.“
  * § 23 Abs 6 Satz 2: „Die Voraussetzungen der Steuerbefreiung müssen vom Unternehmer buchmäßig nachgewiesen sein.“
  * § 23 Abs 6 Satz 3: „Der Bundesminister für Finanzen kann aus Vereinfachungsgründen bei Schiffs- und Flugreisen durch Verordnung bestimmen, wie der auf das Drittlandsgebiet entfallende Teil der Reisevorleistung zu ermitteln ist.“
  * § 23 Abs 7 Satz 1: „Die sonstige Leistung bemißt sich nach dem Unterschied zwischen dem Betrag, den der Leistungsempfänger aufwendet, um die Leistung zu erhalten und dem Betrag, den der Unternehmer für die Reisevorleistungen aufwendet.“
  * § 23 Abs 7 Satz 2: „Die Umsatzsteuer gehört nicht zur Bemessungsgrundlage.“
  * § 23 Abs 8 Satz 1: „Der Unternehmer hat in der Rechnung darauf hinzuweisen, dass die Sonderregelung für Reisebüros angewendet wurde, beispielsweise durch die Angabe … Reiseleistungen/Sonderregelung … oder … Margenbesteuerung. … Abweichend von § 12 Abs. 1 ist der Unternehmer nicht berechtigt, die ihm für die Reisevorleistungen gesondert in Rechnung gestellten sowie die nach § 19 Abs. 1 zweiter Satz geschuldeten Steuerbeträge als Vorsteuer abzuziehen.“
  * § 23 Abs 8 Satz 2: „Im übrigen bleibt § 12 unberührt.“
  * § 23 Abs 9 Satz 1: „Für die sonstigen Leistungen gilt § 18 mit der Maßgabe, daß aus den Aufzeichnungen des Unternehmers zu ersehen sein müssen:“
  * § 23 Abs 9 Z 1: „der Betrag, den der Leistungsempfänger für die Leistung aufwendet,“
  * § 23 Abs 9 Z 2: „die Beträge, die der Unternehmer für die Reisevorleistungen aufwendet,“
  * § 23 Abs 9 Z 3: „die Bemessungsgrundlage nach Abs. 7 und“
  * § 23 Abs 9 Z 4: „wie sich die in § 1 und 2 bezeichneten Beträge und die Bemessungsgrundlage nach Abs. 7 auf steuerpflichtige und steuerfreie Leistungen verteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Den buchmäßigen Nachweis (Abs 6 Satz 2) regelt § 18 Abs 8 (`UStG.Aufzeichnung`); die Steuersätze stehen in `UStG.Steuersatz`.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §23“, 0 Treffer. Das heißt nur, dass unter dieser Norm im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* § 23 Abs 7 Satz 1 bestimmt die Bemessungsgrundlage als „Unterschied“ zwischen dem Aufwand des Leistungsempfängers und dem Aufwand für die Reisevorleistungen. Ist der Unterschied negativ (Verlustreise), sagt der Text nichts; das Modell gibt dann keine Steuer an (`none`) statt einer Null oder negativen Steuer.
* § 23 Abs 6 Satz 1: Wie die Reisevorleistungen im Drittlandsgebiet „zuzurechnen“ sind, bestimmt der Text nicht (nur für Schiffs- und Flugreisen kann der Bundesminister Näheres regeln); der steuerfreie Teil der Marge ist daher Eingabe.

## Befunde

* **Die Marge ist der Unterschied zwischen dem Aufwand des Kunden und dem Aufwand für Reisevorleistungen, die Umsatzsteuer gehört nicht dazu (`marge`).** Ist der Unterschied negativ, gibt das Modell keine Steuer an (`verlustreise_keine_aussage`).
* **Reisevorleistungen im Drittland machen den zugehörigen Teil steuerfrei, nur bei buchmäßigem Nachweis (`steuerfreierTeil`).**
* **Für die Reisevorleistungen ist kein Vorsteuerabzug möglich (`vorsteuerAbziehbar`), übrige Vorsteuern bleiben unberührt.**
* **Mehrere Leistungen einer Reise gelten als eine einheitliche sonstige Leistung (`anzahlLeistungen`).**

**Annahmen:** Tatsachen sind Pflichtfelder; Beträge in Cent.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 36 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 5 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.
* Definitionen ohne gültigen Mutanten: `ort` (generische Eingabe `Ort`, kein gültiger Mutant erzeugbar).

## Nicht modelliert

* @nicht-modelliert p23/abs4: Begriff der Reisevorleistungen (Lieferungen und sonstige Leistungen Dritter, die den Kunden unmittelbar zugutekommen): Begriffsbestimmung, die Zuordnung ist Eingabe.
* @nicht-modelliert p23/abs6/satz3: Verordnungsermächtigung für die Ermittlung des Drittlandsanteils bei Schiffs- und Flugreisen.
* @nicht-modelliert p23/abs9: Gilt § 18 mit der Maßgabe der Aufzeichnungen nach Z 1 bis 4: Verweis auf `UStG.Aufzeichnung`; der Inhalt der Aufzeichnung wird dort nicht als Rechenschritt, sondern als Pflicht geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 UStG 1994 | `verlustreise_keine_aussage`, `margeNetto_le`, `nachweis_noetig`, `vorsteuer_ausgeschlossen`

namespace AustrianLawLean.UStG.Reisebuero

open AustrianLawLean.UStG.Steuersatz

/-! ## Anwendungsbereich und Ort (Abs 1 bis 3) -/

/-- Abs 1: Die Sonderregelung gilt, soweit der Unternehmer gegenüber dem Leistungsempfänger im eigenen Namen auftritt und Reisevorleistungen in Anspruch nimmt.
    @key p23/abs1/satz1, p23/abs1/strich1, p23/abs1/strich2 -/
def sonderregelGilt (imEigenenNamen reisevorleistungen : Bool) : Bool := imEigenenNamen && reisevorleistungen

/-- Abs 2 Satz 2: Mehrere Leistungen dieser Art an einen Leistungsempfänger im Rahmen einer Reise gelten als eine einheitliche sonstige Leistung (Abs 2 Satz 1: eine sonstige Leistung).
    Die Zahl der Leistungen im Sinn der Besteuerung ist daher 1, wenn mindestens eine Leistung vorliegt.
    @key p23/abs2/satz1, p23/abs2/satz2 -/
def anzahlLeistungen (einzelleistungen : Nat) : Nat := if einzelleistungen = 0 then 0 else 1

/-- Abs 3 Satz 1: Ort der sonstigen Leistung ist der Ort, von dem aus der Unternehmer sein Unternehmen betreibt; wird sie von einer Betriebsstätte ausgeführt, gilt (Satz 2)
    die Betriebsstätte.
    @key p23/abs3/satz1, p23/abs3/satz2 -/
def ort {Ort : Type} (unternehmensort : Ort) (betriebsstaette : Option Ort) : Ort :=
  match betriebsstaette with
  | some b => b
  | none => unternehmensort

/-- Nicht-Leerheit: einheitliche Leistung; Ort mit und ohne Betriebsstätte. -/
theorem einheitlich_beispiele :
    anzahlLeistungen 0 = 0 ∧ anzahlLeistungen 1 = 1 ∧ anzahlLeistungen 5 = 1 ∧
    ort 1 (some 2) = 2 ∧ ort 1 none = 1 ∧ sonderregelGilt true true = true ∧ sonderregelGilt false true = false := by decide

/-! ## Bemessungsgrundlage (Abs 7) -/

/-- Abs 7 Satz 1 und 2: Die Bemessungsgrundlage (Marge) ist der Unterschied zwischen dem Betrag, den der Leistungsempfänger aufwendet, und dem Betrag, den der Unternehmer für die
    Reisevorleistungen aufwendet; die Umsatzsteuer gehört nicht dazu (der Aufwand des Empfängers ist daher ohne die darin enthaltene Steuer anzusetzen, siehe `margeNetto`).
    Ist der Unterschied negativ, sagt das Gesetz nichts: `none`.
    @key p23/abs7/satz1 -/
def marge (aufwandEmpfaengerCent vorleistungenCent : Nat) : Option Nat :=
  if vorleistungenCent ≤ aufwandEmpfaengerCent then some (aufwandEmpfaengerCent - vorleistungenCent) else none

/-- Abs 7 Satz 2: Die Umsatzsteuer gehört nicht zur Bemessungsgrundlage; ist der Aufwand des Empfängers einschließlich Steuer (brutto) bekannt, ist die Steuer herauszurechnen.
    Aus der Marge in Höhe von `m` ergibt sich bei Satz `s` brutto `m + steuer`, also gilt `margeNetto`.
    @key p23/abs7/satz2 -/
def margeNetto (s : Satz) (margeBruttoCent : Nat) : Nat := margeBruttoCent - steuerAusBrutto s margeBruttoCent

/-- **Satz:** Eine negative Marge ist nicht bestimmt. -/
theorem verlustreise_keine_aussage : marge 8000 10000 = none ∧ marge 10000 8000 = some 2000 ∧ marge 8000 8000 = some 0 := by decide

/-- **Satz:** Die Marge ohne Steuer ist nie größer als die Marge brutto. -/
theorem margeNetto_le (s : Satz) (m : Nat) : margeNetto s m ≤ m := Nat.sub_le _ _

/-- Nicht-Leerheit: 120 Euro brutto bei 20 % enthalten 20 Euro Steuer, die Marge netto beträgt 100 Euro. -/
theorem margeNetto_beispiel : margeNetto .normal 12000 = 10000 := by decide

/-! ## Steuerfreier Teil (Abs 5 und 6) -/

/-- Abs 5 und 6 Satz 1 und 2: Die sonstige Leistung ist steuerfrei, soweit die Reisevorleistungen im Drittlandsgebiet bewirkt werden, nur für den Teil, dem sie zuzurechnen sind; die
    Voraussetzungen müssen buchmäßig nachgewiesen sein (`UStG.Aufzeichnung.buchmaessigerNachweis`). Der zuzurechnende Teil ist Eingabe. Ohne Nachweis ist nichts steuerfrei.
    @key p23/abs5, p23/abs6/satz1, p23/abs6/satz2 -/
def steuerfreierTeil (margeCent drittlandTeilCent : Nat) (gefuehrt aufbewahrt leichtNachpruefbar : Bool) : Nat :=
  if Aufzeichnung.buchmaessigerNachweis gefuehrt aufbewahrt leichtNachpruefbar then min margeCent drittlandTeilCent else 0

/-- Der steuerpflichtige Teil der Marge. -/
def steuerpflichtigerTeil (margeCent drittlandTeilCent : Nat) (gefuehrt aufbewahrt leichtNachpruefbar : Bool) : Nat :=
  margeCent - steuerfreierTeil margeCent drittlandTeilCent gefuehrt aufbewahrt leichtNachpruefbar

/-- **Satz:** Ohne buchmäßigen Nachweis ist nichts steuerfrei, mit Nachweis höchstens die Marge. -/
theorem nachweis_noetig :
    steuerfreierTeil 1000 400 true true false = 0 ∧ steuerfreierTeil 1000 400 true true true = 400 ∧ steuerfreierTeil 1000 1500 true true true = 1000 ∧
    steuerpflichtigerTeil 1000 400 true true true = 600 := by decide

/-- Abs 7 und 5: Die Steuer auf den steuerpflichtigen Teil der Marge (netto) nach Satz `s`. -/
def steuer (s : Satz) (margeNettoCent drittlandTeilCent : Nat) (gefuehrt aufbewahrt leichtNachpruefbar : Bool) : Nat :=
  Steuersatz.steuer s (steuerpflichtigerTeil margeNettoCent drittlandTeilCent gefuehrt aufbewahrt leichtNachpruefbar)

/-- Nicht-Leerheit: 100 Euro Marge, davon 40 Euro im Drittland, Steuer auf 60 Euro bei 20 %. -/
theorem steuer_beispiel : steuer .normal 10000 4000 true true true = 1200 ∧ steuer .normal 10000 4000 true true false = 2000 := by decide

/-! ## Vorsteuer und Rechnung (Abs 8) -/

/-- Abs 8 Satz 1 und 2: Der Unternehmer darf die ihm für die Reisevorleistungen gesondert in Rechnung gestellten Steuerbeträge sowie die nach § 19 Abs 1 zweiter Satz geschuldeten
    Beträge nicht als Vorsteuer abziehen; im Übrigen bleibt § 12 unberührt. Abziehbar ist daher die Vorsteuer, die nicht auf Reisevorleistungen entfällt.
    @key p23/abs8/satz1, p23/abs8/satz2 -/
def vorsteuerAbziehbar (vorsteuerCent : Nat) (fuerReisevorleistung : Bool) : Nat :=
  if fuerReisevorleistung then 0 else vorsteuerCent

/-- **Satz:** Vorsteuer für Reisevorleistungen ist nie abziehbar, die übrige unberührt. -/
theorem vorsteuer_ausgeschlossen (x : Nat) : vorsteuerAbziehbar x true = 0 ∧ vorsteuerAbziehbar x false = x := by simp [vorsteuerAbziehbar]

/-- Abs 8 Satz 1: Die Rechnung muss auf die Sonderregelung hinweisen (z. B. „Reiseleistungen/Sonderregelung“ oder „Margenbesteuerung“). Das Modell prüft nur, ob ein Hinweis angegeben ist. -/
def rechnungshinweisVorhanden (hinweisAngegeben : Bool) : Bool := hinweisAngegeben

/-- Nicht-Leerheit. -/
theorem hinweis_beispiel : rechnungshinweisVorhanden true = true ∧ rechnungshinweisVorhanden false = false := by decide

end AustrianLawLean.UStG.Reisebuero
