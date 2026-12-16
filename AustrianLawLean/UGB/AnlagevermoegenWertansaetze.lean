import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wertansätze für Gegenstände des Anlagevermögens: Anschaffungs- und Herstellungskosten, Abschreibungen (§§ 203, 204 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 203 (`NOR40167596`), § 204 (`NOR40214161`).

Zitate:
* **§ 203 UGB:**
  * § 203 Abs 1: „Gegenstände des Anlagevermögens sind mit den Anschaffungs- oder Herstellungskosten, vermindert um Abschreibungen gemäß § 204, anzusetzen.“
  * § 203 Abs 2 Satz 1: „Anschaffungskosten sind die Aufwendungen, die geleistet werden, um einen Vermögensgegenstand zu erwerben und ihn in einen betriebsbereiten Zustand zu versetzen, soweit sie dem Vermögensgegenstand einzeln zugeordnet werden können.“
  * § 203 Abs 2 Satz 2: „Zu den Anschaffungskosten gehören auch die Nebenkosten sowie die nachträglichen Anschaffungskosten.“
  * § 203 Abs 2 Satz 3: „Anschaffungspreisminderungen sind abzusetzen.“
  * § 203 Abs 3 Satz 1: „Herstellungskosten sind die Aufwendungen, die für die Herstellung eines Vermögensgegenstandes, seine Erweiterung oder für eine über seinen ursprünglichen Zustand hinausgehende wesentliche Verbesserung entstehen.“
  * § 203 Abs 3 Satz 2: „Bei der Berechnung der Herstellungskosten sind auch angemessene Teile dem einzelnen Erzeugnis nur mittelbar zurechenbarer fixer und variabler Gemeinkosten in dem Ausmaß, wie sie auf den Zeitraum der Herstellung entfallen, einzurechnen.“
  * § 203 Abs 3 Satz 3: „Sind die Gemeinkosten durch offenbare Unterbeschäftigung überhöht, so dürfen nur die einer durchschnittlichen Beschäftigung entsprechenden Teile dieser Kosten eingerechnet werden.“
  * § 203 Abs 3 Satz 4: „Aufwendungen für Sozialeinrichtungen des Betriebes, für freiwillige Sozialleistungen, für betriebliche Altersversorgung und Abfertigungen dürfen eingerechnet werden.“
  * § 203 Abs 3 Satz 5: „Kosten der allgemeinen Verwaltung und des Vertriebes dürfen nicht in die Herstellungskosten einbezogen werden.“
  * § 203 Abs 4 Satz 1: „Zinsen für Fremdkapital, das zur Finanzierung der Herstellung von Gegenständen des Anlage- oder des Umlaufvermögens verwendet wird, dürfen im Rahmen der Herstellungskosten angesetzt werden, soweit sie auf den Zeitraum der Herstellung entfallen.“
  * § 203 Abs 4 Satz 2: „Die Anwendung dieses Wahlrechts ist im Anhang anzugeben; mittelgroße und große Gesellschaften (§ 221 Abs. 2 und 3) haben außerdem im Anhang den insgesamt nach dieser Bestimmung im Geschäftsjahr aktivierten Betrag anzugeben.“
  * § 203 Abs 5 Satz 1: „Als Geschäfts(Firmen)wert ist der Unterschiedsbetrag anzusetzen, um den die Gegenleistung für die Übernahme eines Betriebes die Werte der einzelnen Vermögensgegenstände abzüglich der Schulden im Zeitpunkt der Übernahme übersteigt.“
  * § 203 Abs 5 Satz 2: „Die Abschreibung des Geschäfts(Firmen)werts ist planmäßig auf die Geschäftsjahre, in denen er voraussichtlich genutzt wird, zu verteilen.“
  * § 203 Abs 5 Satz 3: „In Fällen, in denen die Nutzungsdauer des Geschäfts(Firmen)werts nicht verlässlich geschätzt werden kann, ist der Geschäfts(Firmen)wert über 10 Jahre gleichmäßig verteilt abzuschreiben.“
  * § 203 Abs 5 Satz 4: „Im Anhang ist der Zeitraum zu erläutern, über den der Geschäfts(Firmen)wert abgeschrieben wird.“
* **§ 204 UGB:**
  * § 204 Abs 1 Satz 1: „Die Anschaffungs- oder Herstellungskosten sind bei den Gegenständen des Anlagevermögens, deren Nutzung zeitlich begrenzt ist, um planmäßige Abschreibungen zu vermindern.“
  * § 204 Abs 1 Satz 2: „Der Plan muß die Anschaffungs- oder Herstellungskosten auf die Geschäftsjahre verteilen, in denen der Vermögensgegenstand voraussichtlich wirtschaftlich genutzt werden kann.“
  * § 204 Abs 1a: „Anschaffungs- oder Herstellungskosten geringwertiger Vermögensgegenstände des abnutzbaren Anlagevermögens dürfen im Jahr ihrer Anschaffung oder Herstellung voll abgeschrieben werden.“
  * § 204 Abs 2 Satz 1: „Gegenstände des Anlagevermögens sind bei voraussichtlich dauernder Wertminderung ohne Rücksicht darauf, ob ihre Nutzung zeitlich begrenzt ist, außerplanmäßig auf den niedrigeren am Abschlussstichtag beizulegenden Wert abzuschreiben.“
  * § 204 Abs 2 Satz 2: „Bei Finanzanlagen dürfen solche Abschreibungen auch vorgenommen werden, wenn die Wertminderung voraussichtlich nicht von Dauer ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 203 (1 Treffer), § 204 (0). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0133702** (`ECLI:AT:OGH0002:2021:RS0133702`, 6 Ob 18/21x, 23. 6. 2021), zu § 203 Abs 3: »Die Abbruchkosten von – nach dem Erwerb der Liegenschaft vom Erwerber errichteten und jahrelang vermieteten – Wohngebäuden sind nicht nach § 203 Abs 3 UGB als nachträgliche Herstellungskosten des Vermögensgegenstands „Grund und Boden“ zu qualifizieren.«
  Das Modell führt diese Konstellation als Rechtsprechungssatz (`abbruchkostenAlsHerstellungskostenGrundBoden`, `abbruch_nicht_herstellungskosten`): Alle drei Merkmale vorliegend `nein`, sonst offen (der Rechtssatz sagt für andere Abbrüche nichts).

## Spannungen

* **Wortlautfrage zu § 203 Abs 2 Satz 1:** „soweit sie dem Vermögensgegenstand einzeln zugeordnet werden können“: Das Modell nimmt nur die einzeln zurechenbaren Aufwendungen als Eingabe; Gemeinkosten stehen nur bei den Herstellungskosten (Abs 3).
* **Wortlautfrage zu § 203 Abs 3 Satz 3:** „offenbare Unterbeschäftigung“ ist eine Wertung; bei `offen` und verschiedenen Beträgen ist die Herstellungskostenrechnung `none`, nicht der eine oder der andere Betrag.
* **Wortlautfrage zu § 203 Abs 5 Satz 2 und 3:** „planmäßig auf die Geschäftsjahre, in denen er voraussichtlich genutzt wird“; ist die Nutzungsdauer nicht verlässlich schätzbar, über 10 Jahre gleichmäßig verteilt. Ob „verlässlich“ erfüllt ist, ist eine Wertung; das Modell rundet bei der gleichmäßigen Verteilung so, dass die ersten Jahre den Rest erhalten (der Text nennt keine Rundung).
* **Wortlautfrage zu § 204 Abs 1 Satz 2:** „die Anschaffungs- oder Herstellungskosten … verteilen“: Der Text nennt keinen Restwert; das Modell lässt einen Restwert als Eingabe zu (`planGenuegt`), der Wert 0 ist der Wortlautfall.
* **Wortlautfrage zu § 204 Abs 1a:** „geringwertige“ nennt keinen Betrag (anders als steuerrechtliche Grenzen); das Modell führt es als Wertung.
* **Wortlautfrage zu § 204 Abs 2:** Satz 1 spricht von „voraussichtlich dauernder Wertminderung“; ist sie nicht dauernd, verlangt der Text die Abschreibung nicht, außer bei Finanzanlagen, wo sie nach Satz 2 erlaubt ist. Ein Verbot für andere Anlagen nennt er nicht; das Modell nennt das `keine` (weder Pflicht noch ausdrücklich erlaubt).
* **Redaktionelle Wortlautfrage zu § 204 Abs 2 Satz 3:** Der RIS-Text hat einen dritten „Satz“ mit der Anmerkung „Abs. 3 aufgehoben durch BGBl. Nr. 304/1996“; er ist keine Norm.

## Befunde

* **Anschaffungskosten (`anschaffungskosten_rechnung`):** § 203 Abs 2: Kaufpreis, Nebenkosten und nachträgliche Kosten, abzüglich der Preisminderungen.
* **Herstellungskosten (`herstellungskosten_rechnung`, `gemeinkosten_unterbeschaeftigung`, `verwaltung_vertrieb_nie`):** Abs 3: Einzelkosten und angemessene Gemeinkosten; bei offenbarer Unterbeschäftigung nur der Teil bei durchschnittlicher Beschäftigung; Verwaltung und Vertrieb nie.
* **Wahlrechte (`wahlrechte_herstellungskosten`):** Sozialaufwendungen (Abs 3 Satz 4) und Fremdkapitalzinsen (Abs 4) dürfen, müssen nicht eingerechnet werden.
* **Anhangangaben (`anhang_pflichten`):** Abs 4 Satz 2 und Abs 5 Satz 4.
* **Firmenwert (`geschaeftswert_unterschied`, `geschaeftswert_nutzungsdauer`, `geschaeftswert_raten`):** Abs 5.
* **Planmäßige Abschreibung (`plan_genuegt`) und außerplanmäßige (`ausserplanmaessig_folgen`):** § 204 Abs 1 und Abs 2.
* **Sofortabschreibung geringwertiger Güter (`gwg_nur_abnutzbar`):** Abs 1a.

**Annahmen:** Beträge in ganzen Cent. Eine Preisminderung, die die Summe übersteigt, ergibt Anschaffungskosten von 0 (Rechnung mit natürlichen Zahlen). Die Einzelheiten der Abschreibung (Methode, Nutzungsdauer) liefert der Aufrufer.

## Nicht modelliert

* Die Methode der planmäßigen Abschreibung (linear, degressiv: der Text verlangt nur die Verteilung auf die Nutzungsjahre) und die Schätzung der Nutzungsdauer.
* Die Aufteilung der Gemeinkosten auf einzelne Erzeugnisse (Abs 3 Satz 2: „angemessene Teile … in dem Ausmaß, wie sie auf den Zeitraum der Herstellung entfallen“ ist Eingabe `gemeinkosten`).

@nicht-modelliert 10001702/p204/abs2/satz3: Anmerkung des RIS („Abs. 3 aufgehoben durch BGBl. Nr. 304/1996“), kein Normtext.

## Mutationstest

`verwaltung_vertrieb_nie` ist ein Dokumentationssatz (Verwaltung und Vertrieb ändern die Herstellungskosten nicht; der Wert bleibt ohne Wirkung). Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. Die Monotoniesätze (`…_monoton`, Schnittstelle `Verfeinerbar`) sind Aussagen für alle Eingaben und brechen keinen Mutanten; sie hängen an den getesteten Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 203, 204 UGB (Anschaffungs- und Herstellungskosten, Firmenwert, Abschreibungen), OGH RS0133702 | `anschaffungskosten_rechnung`, `herstellungskosten_rechnung`, `gemeinkosten_unterbeschaeftigung`, `wahlrechte_herstellungskosten`, `verwaltung_vertrieb_nie`, `ansatz_anlagevermoegen`

namespace AustrianLawLean.UGB.AnlagevermoegenWertansaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)

/-! ## § 203: Anschaffungs- und Herstellungskosten -/

/-- Die einzeln zurechenbaren Aufwendungen für den Erwerb (§ 203 Abs 2). -/
structure Anschaffung where
  /-- Die Aufwendungen, um den Vermögensgegenstand zu erwerben und in einen betriebsbereiten Zustand zu versetzen. -/
  aufwendungen : Nat
  /-- Die Nebenkosten. -/
  nebenkosten : Nat
  /-- Die nachträglichen Anschaffungskosten. -/
  nachtraeglich : Nat
  /-- Die Anschaffungspreisminderungen. -/
  preisminderungen : Nat
  deriving DecidableEq, Repr

/-- Abs 2: Anschaffungskosten: Aufwendungen, Nebenkosten und nachträgliche Anschaffungskosten, abzüglich der Anschaffungspreisminderungen.
    @key 10001702/p203/abs2/satz1, 10001702/p203/abs2/satz2, 10001702/p203/abs2/satz3 -/
def anschaffungskosten (a : Anschaffung) : Nat := a.aufwendungen + a.nebenkosten + a.nachtraeglich - a.preisminderungen

/-- Die Aufwendungen der Herstellung (§ 203 Abs 3 und 4). -/
structure Herstellung where
  /-- Die Aufwendungen für die Herstellung, Erweiterung oder wesentliche Verbesserung (Einzelkosten). -/
  einzelkosten : Nat
  /-- Die angemessenen Teile mittelbar zurechenbarer fixer und variabler Gemeinkosten, soweit sie auf den Zeitraum der Herstellung entfallen. -/
  gemeinkosten : Nat
  /-- Der Teil dieser Gemeinkosten, der einer durchschnittlichen Beschäftigung entspricht. -/
  gemeinkostenBeiDurchschnitt : Nat
  /-- Satz 3: Die Gemeinkosten sind durch offenbare Unterbeschäftigung überhöht (Wertung). -/
  offenbareUnterbeschaeftigung : Wertung
  /-- Satz 4: Aufwendungen für Sozialeinrichtungen, freiwillige Sozialleistungen, betriebliche Altersversorgung und Abfertigungen. -/
  sozialaufwendungen : Nat
  /-- Satz 4: Der Unternehmer rechnet sie ein (Wahlrecht). -/
  sozialEinrechnen : Bool
  /-- Satz 5: Kosten der allgemeinen Verwaltung und des Vertriebes (dürfen nie einbezogen werden). -/
  verwaltungVertrieb : Nat
  /-- Abs 4: Zinsen für Fremdkapital, soweit sie auf den Zeitraum der Herstellung entfallen. -/
  fremdkapitalzinsen : Nat
  /-- Abs 4: Der Unternehmer setzt sie an (Wahlrecht). -/
  zinsenAnsetzen : Bool
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2 und 3: Die Gemeinkosten, die einzurechnen sind: bei offenbarer Unterbeschäftigung nur der Teil bei durchschnittlicher Beschäftigung. Ist die Unterbeschäftigung offen und
    unterscheiden sich die Beträge, ist der Ansatz nicht bestimmt (`none`).
    @key 10001702/p203/abs3/satz2, 10001702/p203/abs3/satz3 -/
def gemeinkostenAnsatz (h : Herstellung) : Option Nat :=
  match h.offenbareUnterbeschaeftigung with
  | .ja => some (min h.gemeinkosten h.gemeinkostenBeiDurchschnitt)
  | .nein => some h.gemeinkosten
  | .offen => if min h.gemeinkosten h.gemeinkostenBeiDurchschnitt = h.gemeinkosten then some h.gemeinkosten else none

/-- Abs 3 und 4: Herstellungskosten: Einzelkosten, Gemeinkosten, dazu auf Wunsch Sozialaufwendungen (Satz 4) und Fremdkapitalzinsen (Abs 4); Verwaltung und Vertrieb nie (Satz 5).
    @key 10001702/p203/abs3/satz1, 10001702/p203/abs3/satz4, 10001702/p203/abs3/satz5, 10001702/p203/abs4/satz1 -/
def herstellungskosten (h : Herstellung) : Option Nat :=
  (gemeinkostenAnsatz h).map fun g =>
    h.einzelkosten + g + (if h.sozialEinrechnen then h.sozialaufwendungen else 0) + (if h.zinsenAnsetzen then h.fremdkapitalzinsen else 0)

/-- Abs 1: Der Ansatz eines Gegenstands des Anlagevermögens: Anschaffungs- oder Herstellungskosten, vermindert um Abschreibungen gemäß § 204.
    @key 10001702/p203/abs1 -/
def ansatzAnlagevermoegen (kosten abschreibungen : Nat) : Nat := kosten - abschreibungen

/-- Die Angaben im Anhang zu § 203. -/
inductive Angabe where
  /-- Die Anwendung des Wahlrechts der Zinsen (Abs 4 Satz 2). -/
  | zinsenWahlrechtAngewandt
  /-- Der insgesamt im Geschäftsjahr aktivierte Betrag der Zinsen (Abs 4 Satz 2, mittelgroße und große Gesellschaften). -/
  | aktivierterZinsbetrag
  /-- Der Zeitraum, über den der Geschäfts(Firmen)wert abgeschrieben wird (Abs 5 Satz 4). -/
  | abschreibungszeitraumGeschaeftswert
  deriving DecidableEq, Repr

/-- Abs 4 Satz 2 und Abs 5 Satz 4: Die Anhangangaben.
    @key 10001702/p203/abs4/satz2, 10001702/p203/abs5/satz4 -/
def anhangPflichten (zinsenAktiviert : Bool) (klasse : Klasse) (geschaeftswertAbgeschrieben : Bool) : List Angabe :=
  (if zinsenAktiviert then [Angabe.zinsenWahlrechtAngewandt] else []) ++
  (if zinsenAktiviert && (klasse == .mittel || klasse == .gross) then [Angabe.aktivierterZinsbetrag] else []) ++
  (if geschaeftswertAbgeschrieben then [Angabe.abschreibungszeitraumGeschaeftswert] else [])

/-- Abs 5 Satz 1: Der Geschäfts(Firmen)wert: der Betrag, um den die Gegenleistung für die Übernahme eines Betriebes die Werte der einzelnen Vermögensgegenstände abzüglich der Schulden übersteigt.
    @key 10001702/p203/abs5/satz1 -/
def geschaeftswert (gegenleistung vermoegensgegenstaende schulden : Nat) : Nat :=
  Int.toNat ((gegenleistung : Int) - ((vermoegensgegenstaende : Int) - (schulden : Int)))

/-- Abs 5 Satz 2 und 3: Die Jahre der Abschreibung: die voraussichtliche Nutzungsdauer; ist sie nicht verlässlich schätzbar, 10 Jahre; ist die Schätzbarkeit offen, ist es offen (`none`).
    @key 10001702/p203/abs5/satz2, 10001702/p203/abs5/satz3 -/
def abschreibungsjahre (nutzungsdauerVerlaesslichSchaetzbar : Wertung) (geschaetzteJahre : Nat) : Option Nat :=
  match nutzungsdauerVerlaesslichSchaetzbar with
  | .ja => some geschaetzteJahre
  | .nein => some 10
  | .offen => none

/-- Die Raten einer gleichmäßigen Verteilung auf `jahre` Jahre: jede Rate `betrag / jahre`, die ersten Jahre erhalten den Rest je einen Cent (Rundung nicht im Text). -/
def gleichmaessigeRaten (betrag jahre : Nat) : List Nat :=
  (List.range jahre).map fun i => betrag / jahre + (if i < betrag % jahre then 1 else 0)

/-- RS0133702: Ob die Abbruchkosten nachträgliche Herstellungskosten des Grund und Bodens sind: nein, wenn das Wohngebäude vom Erwerber nach dem Erwerb errichtet und jahrelang vermietet war; sonst sagt der Rechtssatz nichts (`offen`).
    @key 10001702/p203/abs3/satz1 -/
def abbruchkostenAlsHerstellungskostenGrundBoden (gebaeudeVomErwerberErrichtet jahrelangVermietet wohngebaeude : Bool) : Wertung :=
  if gebaeudeVomErwerberErrichtet && jahrelangVermietet && wohngebaeude then .nein else .offen

/-! ## § 204: Abschreibungen im Anlagevermögen -/

/-- Abs 1 Satz 1 und 2: Genügt der Abschreibungsplan: Er verteilt die Anschaffungs- oder Herstellungskosten (abzüglich eines Restwerts) auf die Geschäftsjahre der voraussichtlichen Nutzung (eine Rate je Jahr)?
    @key 10001702/p204/abs1/satz1, 10001702/p204/abs1/satz2 -/
def planGenuegt (kosten restwert nutzungsjahre : Nat) (raten : List Nat) : Bool :=
  raten.length == nutzungsjahre && raten.sum + restwert == kosten

/-- Abs 1a: Ob geringwertige Vermögensgegenstände des abnutzbaren Anlagevermögens im Jahr der Anschaffung voll abgeschrieben werden dürfen (Wahlrecht): nur abnutzbare, und nur bei Geringwertigkeit (Wertung).
    @key 10001702/p204/abs1a -/
def sofortabschreibungErlaubt (abnutzbar : Bool) (geringwertig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool abnutzbar) geringwertig

/-- Die Folge für eine außerplanmäßige Abschreibung. -/
inductive Abschreibung where
  /-- Pflicht, auf den niedrigeren Wert (Betrag) abzuschreiben. -/
  | pflicht (betrag : Nat)
  /-- Wahlrecht (Finanzanlagen bei nicht dauernder Wertminderung). -/
  | wahlrecht (betrag : Nat)
  /-- Weder Pflicht noch ausdrücklich erlaubt. -/
  | keine
  /-- Ob die Wertminderung dauernd ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 2: Die außerplanmäßige Abschreibung auf den niedrigeren beizulegenden Wert: Pflicht bei voraussichtlich dauernder Wertminderung (Satz 1), bei Finanzanlagen darf es auch ohne Dauer sein (Satz 2).
    Ist der beizulegende Wert nicht niedriger, gibt es nichts abzuschreiben.
    @key 10001702/p204/abs2/satz1, 10001702/p204/abs2/satz2 -/
def ausserplanmaessig (buchwert beizulegenderWert : Nat) (voraussichtlichDauernd : Wertung) (finanzanlage : Bool) : Abschreibung :=
  if beizulegenderWert < buchwert then
    match voraussichtlichDauernd with
    | .ja => .pflicht (buchwert - beizulegenderWert)
    | .nein => if finanzanlage then .wahlrecht (buchwert - beizulegenderWert) else .keine
    | .offen => .offen
  else .keine

/-! ## Sätze -/

/-- Abs 2: Anschaffungskosten: 1000 Kaufpreis, 50 Nebenkosten, 20 nachträglich, 30 Minderung ergeben 1040; die Minderung kann auch alles abdecken. -/
theorem anschaffungskosten_rechnung :
    anschaffungskosten ⟨1000, 50, 20, 30⟩ = 1040 ∧ anschaffungskosten ⟨0, 0, 0, 0⟩ = 0 ∧ anschaffungskosten ⟨1000, 0, 0, 1000⟩ = 0 ∧
    anschaffungskosten ⟨0, 50, 0, 0⟩ = 50 ∧ anschaffungskosten ⟨0, 0, 20, 0⟩ = 20 ∧ anschaffungskosten ⟨1000, 0, 0, 1⟩ = 999 := by decide

/-- Ein Beispiel für die Herstellung: Einzelkosten 1000, Gemeinkosten 300 (bei durchschnittlicher Beschäftigung 200), Sozialaufwendungen 40, Verwaltung und Vertrieb 90, Zinsen 25. -/
def beispielHerstellung : Herstellung where
  einzelkosten := 1000
  gemeinkosten := 300
  gemeinkostenBeiDurchschnitt := 200
  offenbareUnterbeschaeftigung := .nein
  sozialaufwendungen := 40
  sozialEinrechnen := false
  verwaltungVertrieb := 90
  fremdkapitalzinsen := 25
  zinsenAnsetzen := false

/-- Abs 3: Einzelkosten und Gemeinkosten ergeben die Herstellungskosten (ohne Wahlrechte). -/
theorem herstellungskosten_rechnung : herstellungskosten beispielHerstellung = some 1300 := by decide

/-- Abs 3 Satz 3: Bei offenbarer Unterbeschäftigung zählt nur der Teil bei durchschnittlicher Beschäftigung; ist es offen, ist der Ansatz nicht bestimmt, solange die Beträge verschieden sind. -/
theorem gemeinkosten_unterbeschaeftigung :
    herstellungskosten { beispielHerstellung with offenbareUnterbeschaeftigung := .ja } = some 1200 ∧
    herstellungskosten { beispielHerstellung with offenbareUnterbeschaeftigung := .offen } = none ∧
    herstellungskosten { beispielHerstellung with offenbareUnterbeschaeftigung := .offen, gemeinkostenBeiDurchschnitt := 300 } = some 1300 ∧
    herstellungskosten { beispielHerstellung with offenbareUnterbeschaeftigung := .ja, gemeinkostenBeiDurchschnitt := 400 } = some 1300 := by decide

/-- Abs 3 Satz 4 und Abs 4: Sozialaufwendungen und Zinsen dürfen eingerechnet werden (Wahlrecht), jedes für sich. -/
theorem wahlrechte_herstellungskosten :
    herstellungskosten { beispielHerstellung with sozialEinrechnen := true } = some 1340 ∧
    herstellungskosten { beispielHerstellung with zinsenAnsetzen := true } = some 1325 ∧
    herstellungskosten { beispielHerstellung with sozialEinrechnen := true, zinsenAnsetzen := true } = some 1365 := by decide

/-- Abs 3 Satz 5: Kosten der allgemeinen Verwaltung und des Vertriebes sind nie einzubeziehen: Sie ändern die Herstellungskosten nicht. -/
theorem verwaltung_vertrieb_nie (v : Nat) :
    herstellungskosten { beispielHerstellung with verwaltungVertrieb := v } = herstellungskosten beispielHerstellung := rfl

/-- Abs 1: Der Ansatz ist Kosten minus Abschreibungen; mehr Abschreibungen als Kosten ergeben 0. -/
theorem ansatz_anlagevermoegen :
    ansatzAnlagevermoegen 1000 300 = 700 ∧ ansatzAnlagevermoegen 1000 1000 = 0 ∧ ansatzAnlagevermoegen 1000 0 = 1000 := by decide

/-- Abs 4 Satz 2 und Abs 5 Satz 4: Die Anhangangaben; der Betrag der Zinsen nur bei mittelgroßen und großen Gesellschaften. -/
theorem anhang_pflichten :
    anhangPflichten false .gross false = [] ∧ anhangPflichten true .klein false = [.zinsenWahlrechtAngewandt] ∧
    anhangPflichten true .kleinst false = [.zinsenWahlrechtAngewandt] ∧
    anhangPflichten true .mittel false = [.zinsenWahlrechtAngewandt, .aktivierterZinsbetrag] ∧
    anhangPflichten true .gross false = [.zinsenWahlrechtAngewandt, .aktivierterZinsbetrag] ∧
    anhangPflichten false .mittel false = [] ∧
    anhangPflichten false .gross true = [.abschreibungszeitraumGeschaeftswert] ∧
    anhangPflichten true .klein true = [.zinsenWahlrechtAngewandt, .abschreibungszeitraumGeschaeftswert] := by decide

/-- Abs 5 Satz 1: Der Unterschiedsbetrag, nur wenn die Gegenleistung höher ist. -/
theorem geschaeftswert_unterschied :
    geschaeftswert 1000 900 100 = 200 ∧ geschaeftswert 800 900 100 = 0 ∧ geschaeftswert 801 900 100 = 1 ∧ geschaeftswert 1000 900 0 = 100 ∧
    geschaeftswert 0 0 100 = 100 := by decide

/-- Abs 5 Satz 2 und 3: Die Nutzungsdauer, wenn verlässlich schätzbar, sonst 10 Jahre, offen bleibt offen. -/
theorem geschaeftswert_nutzungsdauer :
    abschreibungsjahre .ja 7 = some 7 ∧ abschreibungsjahre .nein 7 = some 10 ∧ abschreibungsjahre .offen 7 = none := by decide

/-- Abs 5 Satz 3: Die gleichmäßige Verteilung über 10 Jahre; die Raten summieren sich zum Betrag (Beispiele mit und ohne Rest). -/
theorem geschaeftswert_raten :
    (gleichmaessigeRaten 1000 10).sum = 1000 ∧ (gleichmaessigeRaten 1003 10).sum = 1003 ∧ gleichmaessigeRaten 1003 10 = [101, 101, 101, 100, 100, 100, 100, 100, 100, 100] ∧
    (gleichmaessigeRaten 1000 10).length = 10 ∧ gleichmaessigeRaten 7 3 = [3, 2, 2] ∧ gleichmaessigeRaten 0 3 = [0, 0, 0] := by decide

/-- RS0133702: Nur wenn alle drei Merkmale zutreffen, sind die Abbruchkosten nicht nachträgliche Herstellungskosten des Grund und Bodens; sonst ist es offen. -/
theorem abbruch_nicht_herstellungskosten :
    abbruchkostenAlsHerstellungskostenGrundBoden true true true = .nein ∧ abbruchkostenAlsHerstellungskostenGrundBoden false true true = .offen ∧
    abbruchkostenAlsHerstellungskostenGrundBoden true false true = .offen ∧ abbruchkostenAlsHerstellungskostenGrundBoden true true false = .offen := by decide

/-- Abs 1 Satz 2: Ein Plan über 5 Jahre für Kosten 1000 mit Rate 200 je Jahr genügt; zu wenige oder zu viele Jahre, oder Raten, die nicht zu den Kosten passen, nicht; ein Restwert wird berücksichtigt. -/
theorem plan_genuegt :
    planGenuegt 1000 0 5 [200, 200, 200, 200, 200] = true ∧ planGenuegt 1000 0 5 [250, 250, 250, 250] = false ∧
    planGenuegt 1000 0 4 [200, 200, 200, 200, 200] = false ∧ planGenuegt 1000 0 5 [200, 200, 200, 200, 199] = false ∧
    planGenuegt 1000 100 5 [180, 180, 180, 180, 180] = true ∧ planGenuegt 1000 100 5 [200, 200, 200, 200, 200] = false := by decide

/-- Abs 1a: Nur abnutzbare Gegenstände und nur bei Geringwertigkeit. -/
theorem gwg_nur_abnutzbar :
    sofortabschreibungErlaubt true .ja = .ja ∧ sofortabschreibungErlaubt false .ja = .nein ∧ sofortabschreibungErlaubt true .nein = .nein ∧
    sofortabschreibungErlaubt true .offen = .offen := by decide

/-- Abs 2: Dauernde Wertminderung: Pflicht; nicht dauernd: nur Finanzanlagen dürfen; der beizulegende Wert nicht niedriger: nichts; offen bleibt offen. -/
theorem ausserplanmaessig_folgen :
    ausserplanmaessig 1000 800 .ja false = .pflicht 200 ∧ ausserplanmaessig 1000 800 .ja true = .pflicht 200 ∧
    ausserplanmaessig 1000 800 .nein true = .wahlrecht 200 ∧ ausserplanmaessig 1000 800 .nein false = .keine ∧
    ausserplanmaessig 1000 1000 .ja false = .keine ∧ ausserplanmaessig 1000 1200 .ja true = .keine ∧
    ausserplanmaessig 1000 999 .ja false = .pflicht 1 ∧ ausserplanmaessig 1000 800 .offen true = .offen := by decide

/-- `Abschreibung` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Abschreibung.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Abschreibung := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Abschreibung.offen

/-- **Monotonie (§ 204 Abs 2):** Entscheidet man die voraussichtlich dauernde Wertminderung, verfeinert sich die Abschreibung. -/
theorem ausserplanmaessig_monoton (b v : Nat) (f : Bool) : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w => ausserplanmaessig b v w f) := by
  intro a a' h
  cases a <;> cases a' <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, ausserplanmaessig] <;> (repeat' split) <;> simp_all

end AustrianLawLean.UGB.AnlagevermoegenWertansaetze
