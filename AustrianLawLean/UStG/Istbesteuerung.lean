import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Besteuerung nach vereinnahmten Entgelten (§ 17 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 17 (`NOR40205149`).

Zitate:
* **§ 17 UStG 1994:**
  * § 17 Abs 1 Satz 1: „Unternehmer, die der Art nach eine Tätigkeit im Sinne des § 22 Z 1 des Einkommensteuergesetzes 1988 ausüben, haben die Steuer für die mit diesen Tätigkeiten zusammenhängenden Umsätze nach den vereinnahmten Entgelten zu berechnen (Istbesteuerung).“
  * § 17 Abs 1 Satz 2: „Das gleiche gilt bei Unternehmen, welche Gas-, Wasser-, Elektrizitäts- oder Heizwerke betreiben, und bei Anstalten zur Müllbeseitigung und zur Abfuhr von Spülwasser und Abfällen, für alle Umsätze, die mit dem Betrieb von solchen Werken oder Anstalten regelmäßig verbunden sind, wobei mit der Rechnungslegung das Entgelt als vereinnahmt und die Lieferungen und sonstigen Leistungen als ausgeführt anzusehen sind; Teilzahlungsanforderungen für Gas-, Wasser-, Elektrizitäts- und Wärmelieferungen gelten auch dann als Rechnungen im Sinne des § 11, wenn sie die im § 11 Abs. 1 Z 3 lit. c und d geforderten Angaben nicht enthalten.“
  * § 17 Abs 1 Satz 3: „Das Finanzamt hat auf Antrag zu gestatten, daß ein Unternehmer im Sinne des § 17 Abs. 1 erster Satz die Steuer für die mit diesen Tätigkeiten zusammenhängenden Umsätze nach den vereinbarten Entgelten berechnet (Sollbesteuerung).“
  * § 17 Abs 2 Satz 1: „Unternehmer,“
  * § 17 Abs 2 Z 1: „die hinsichtlich ihrer Umsätze aus Tätigkeiten im Sinne der §§ 21 und 23 des Einkommensteuergesetzes 1988 nicht buchführungspflichtig sind, oder“
  * § 17 Abs 2 Z 2: „deren Gesamtumsatz aus Tätigkeiten, die nicht unter die §§ 21 und 23 des Einkommensteuergesetzes 1988 fallen, in einem der beiden vorangegangenen Kalenderjahre nicht mehr als 110 000 Euro betragen hat,“
  * § 17 Abs 2 Schlussteil Satz 1: „haben die Steuer nach den vereinnahmten Entgelten zu berechnen (Istbesteuerung).“
  * § 17 Abs 2 Schlussteil Satz 2: „Ist der Unternehmer nur hinsichtlich einzelner Betriebe nicht buchführungspflichtig, so erstreckt sich die Verpflichtung zur Berechnung der Steuer nach vereinnahmten Entgelten gemäß Z 1 nur auf diese Betriebe.“
  * § 17 Abs 2 Schlussteil Satz 3: „Das Finanzamt hat auf Antrag zu gestatten, daß ein Unternehmer im Sinne der Z 1 und 2 die Steuer für die mit diesen Tätigkeiten zusammenhängenden Umsätze nach den vereinbarten Entgelten berechnet (Sollbesteuerung).“
  * § 17 Abs 2 Schlussteil Satz 4: „Der Antrag kann auf einen von mehreren Betrieben desselben Unternehmers beschränkt werden.“
  * § 17 Abs 3 Satz 1: „Die Steuer ist nach vereinbarten Entgelten zu berechnen:“
  * § 17 Abs 3 Strich 1: „in den Fällen des Abs. 2 Z 1 mit Beginn des Kalenderjahres, für das die Buchführungspflicht eingetreten ist,“
  * § 17 Abs 3 Strich 2: „in den Fällen des Abs. 2 Z 2, wenn der Gesamtumsatz in zwei aufeinanderfolgenden Kalenderjahren 110 000 Euro überstiegen hat, mit Ablauf dieses Zeitraumes.“
  * § 17 Abs 4 Satz 1: „Bei einem Wechsel der Besteuerungsart dürfen Umsätze nicht doppelt erfaßt werden oder unversteuert bleiben.“
  * § 17 Abs 4 Satz 2: „Bei dem Übergang von der Istbesteuerung zu der Sollbesteuerung hat der Unternehmer bereits früher bewirkte Umsätze, für die ein Entgelt noch nicht vereinnahmt wurde, als Umsatz für den ersten Voranmeldungszeitraum nach dem Übergang zu versteuern.“
  * § 17 Abs 4 Satz 3: „Der Wechsel in der Besteuerungsart ist nur zum Beginn eines Veranlagungsjahres zuzulassen.“
  * § 17 Abs 5 Satz 1: „Hängt die Anwendung einer Besteuerungsvorschrift vom Gesamtumsatz ab, so ist bei der Sollbesteuerung von den steuerbaren Lieferungen und sonstigen Leistungen, bei der Istbesteuerung von den vereinnahmten Entgelten und den Umsätzen gemäß § 3 Abs. 2 und § 3a Abs. 1a auszugehen.“
  * § 17 Abs 5 Satz 2: „Außer Betracht bleiben die steuerfreien Umsätze mit Ausnahme der nach § 6 Abs. 1 Z 1 bis 6 befreiten Umsätze sowie die Geschäftsveräußerungen nach § 4 Abs. 7.“
  * § 17 Abs 5 Satz 3: „Ist die Besteuerung von der Summe der Umsätze eines Kalenderjahres abhängig und ist der Veranlagungszeitraum kürzer als ein Kalenderjahr, so ist der tatsächliche Umsatz in einen Jahresumsatz umzurechnen.“
  * § 17 Abs 6: „Bei der Istbesteuerung treten an die Stelle der Entgelte für die ausgeführten Lieferungen und sonstigen Leistungen die vereinnahmten Entgelte.“
  * § 17 Abs 7: „Die Bestimmungen der Abs. 1 und 2 finden auf die Geschäftsveräußerung im ganzen (§ 4 Abs. 7) keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Der Gesamtumsatz der Kleinunternehmer (§ 6 Abs 1 Z 27) steht in `UStG.Kleinunternehmer`; hier geht es um die Besteuerungsart. Die Steuersätze liefert
`UStG.Steuersatz`, die Folgen für den Vorsteuerabzug bei Istbesteuerern `UStG.Vorsteuer` (§ 12 Abs 1 Z 1 lit a).

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §17“ (2 Treffer, beide gelesen); VwGH und VfGH nicht abgefragt.
* OGH **RS0108087** (`ECLI:AT:OGH0002:1997:RS0108087`, 1Ob131/97i; 1997-06-24): »Jedenfalls soweit der Hauptgegenstand der Leistung durch eine Novation (hier: Vergleich) keine Änderung erfährt, unterliegt die novierte Leistung demselben Steuersatz wie jene aufgrund der ursprünglichen Obligation.« Der Rechtssatz sagt „jedenfalls soweit“ und nichts darüber, was bei geändertem Hauptgegenstand gilt. **Anwendung:** `steuersatzNachNovation` liefert bei unverändertem Hauptgegenstand den alten Satz, sonst `none` (der Rechtssatz trifft keine Aussage).
* OGH **RS0108092** (`ECLI:AT:OGH0002:1997:RS0108092`, 1Ob131/97i; 1997-06-24): »Steuerrechtlich erfolgt eine Vereinnahmung der Gegenleistung aus der ursprünglichen Obligation unbeschadet deren Novierung dann, wenn der Unternehmer aufgrund der Novation die freie Verfügungsmacht über einen Vermögenswert erlangte.« **Anwendung:** `vereinnahmtNachNovation` liefert `ja` bei freier Verfügungsmacht; im anderen Fall `offen`, weil der Rechtssatz „dann, wenn“ als hinreichende Bedingung formuliert und das Gegenteil nicht aussagt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* Abs 2 Z 2 spricht von einem Gesamtumsatz „in einem der beiden vorangegangenen Kalenderjahre“ von höchstens 110 000 Euro; Abs 3 Strich 2 verlangt für den Übergang zur Sollbesteuerung, dass der Gesamtumsatz in zwei aufeinanderfolgenden Kalenderjahren 110 000 Euro überstiegen hat. Das Modell liest beides als Gegenstücke (`ist_oder_soll_nach_umsatz`): Istbesteuerung, wenn in mindestens einem der beiden Jahre die Grenze nicht überschritten wurde.
* Abs 5 Satz 3 verlangt die Umrechnung auf einen Jahresumsatz, nennt aber das Verfahren nicht. Das Modell rechnet nach vollen Kalendermonaten (`jahresumsatz`); eine Umrechnung nach Tagen wäre eine andere Lesart.

## Befunde

* **Die Grenze von 110 000 Euro gilt einschließlich (`ist_oder_soll_nach_umsatz`):** Wer in einem der beiden Vorjahre genau 110 000 Euro hatte, bleibt Istbesteuerer; erst zwei Jahre über 110 000 Euro führen zur Sollbesteuerung.
* **Wer Werke betreibt (Abs 1 Satz 2), kann nicht zur Sollbesteuerung wechseln (`werke_ohne_wahlrecht`);** alle anderen können den Antrag nach Abs 1 Satz 3 und Abs 2 stellen.
* **Beim Wechsel Ist zu Soll werden offene Forderungen im ersten Voranmeldungszeitraum erfasst, vereinnahmte nicht (`uebergang_offene_nicht_vereinnahmte`).**
* **Der Gesamtumsatz lässt sonstige steuerfreie Umsätze und Geschäftsveräußerungen außer Betracht, nicht aber die nach § 6 Abs 1 Z 1 bis 6 befreiten (`gesamtumsatz_beispiel`).**
* **Bei Geschäftsveräußerung im ganzen gibt Abs 7 keine Besteuerungsart vor (`geschaeftsveraeusserung_keine_aussage`).**

**Annahmen:** Beträge in Cent; die Eingaben gelten je Betrieb (Abs 2 Satz 2 und 4). Ob Tätigkeiten dem § 22 Z 1, § 21 oder § 23 EStG 1988 zuzuordnen sind und ob Buchführungspflicht besteht, ist Eingabe. Das „Veranlagungsjahr“ des Abs 4 Satz 3 ist das Kalenderjahr (Beginn als Eingabe).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 68 Mutanten, 62 gültig, 61 getötet, 1 überlebt, 6 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.
* Überlebender: `istbesteuerung` mit vertauschten Jahresumsätzen in `istNachUmsatz`: gleichwertig, denn `istNachUmsatz` ist symmetrisch (zwei gleichartige Grenzen mit „oder“).

## Nicht modelliert

* @nicht-modelliert p17/abs1/satz2: Rechnungslegung als Zeitpunkt der Vereinnahmung bei Werken und die Rechnungseigenschaft von Teilzahlungsanforderungen (Verweis auf § 11 Abs 1 Z 3 lit c und d): Der Zeitpunkt der Rechnungslegung ist Eingabe, die Rechnungsmerkmale regelt `UStG.Rechnung`.
* @nicht-modelliert p17/abs2/s1/satz2: Beschränkung der Verpflichtung auf einzelne Betriebe: Das Modell rechnet je Betrieb, die Aufteilung auf Betriebe ist Eingabe.
* @nicht-modelliert p17/abs2/s1/satz4: Beschränkung des Antrags auf einen von mehreren Betrieben: ebenso je Betrieb.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 UStG 1994, OGH RS0108087, RS0108092 | `ist_oder_soll_nach_umsatz`, `werke_ohne_wahlrecht`, `geschaeftsveraeusserung_keine_aussage`, `uebergang_offene_nicht_vereinnahmte`, `gleichgestellte_zaehlen_bei_ist`

namespace AustrianLawLean.UStG.Istbesteuerung

open AustrianLawLean.UStG.Steuersatz AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Istbesteuerung und Sollbesteuerung (Abs 1 bis 3, 7) -/

/-- Grenze des Gesamtumsatzes in Cent: 110 000 Euro (Abs 2 Z 2 und Abs 3 Strich 2). -/
def grenzeCent : Nat := 11000000

/-- Die Angaben eines Betriebes für die Besteuerungsart. -/
structure Betrieb where
  /-- Abs 1 Satz 1: Der Unternehmer übt der Art nach eine Tätigkeit im Sinne des § 22 Z 1 EStG 1988 aus. -/
  taetigkeitNachParagraph22Z1 : Bool
  /-- Abs 1 Satz 2: Gas-, Wasser-, Elektrizitäts- oder Heizwerk, Anstalt zur Müllbeseitigung oder zur Abfuhr von Spülwasser und Abfällen
      (für die mit dem Betrieb regelmäßig verbundenen Umsätze). -/
  werkOderAnstalt : Bool
  /-- Abs 2 Z 1: Der Unternehmer ist hinsichtlich der Umsätze aus Tätigkeiten im Sinne der §§ 21 und 23 EStG 1988 nicht buchführungspflichtig. -/
  nichtBuchfuehrungspflichtig : Bool
  /-- Abs 2 Z 2: Gesamtumsatz des vorvorigen Kalenderjahres in Cent -/
  gesamtumsatzVorvorjahrCent : Nat
  /-- Abs 2 Z 2: Gesamtumsatz des vorigen Kalenderjahres in Cent -/
  gesamtumsatzVorjahrCent : Nat
  /-- Abs 1 Satz 3, Abs 2 Schlussteil Satz 3: Das Finanzamt hat auf Antrag die Sollbesteuerung gestattet. -/
  sollbesteuerungGestattet : Bool
  /-- Abs 7: Es handelt sich um eine Geschäftsveräußerung im ganzen (§ 4 Abs 7). -/
  geschaeftsveraeusserung : Bool

/-- Abs 2 Z 2 und Abs 3 Strich 2: Nach den Umsätzen des vorvorigen und vorigen Jahres Istbesteuerung, wenn mindestens in einem der beiden
    Jahre der Gesamtumsatz nicht mehr als 110 000 Euro betrug.
    @key p17/abs2/z2 -/
def istNachUmsatz (vorvor vor : Nat) : Bool := decide (vorvor ≤ grenzeCent) || decide (vor ≤ grenzeCent)

/-- Abs 3 Strich 2: Sollbesteuerung, wenn der Gesamtumsatz in zwei aufeinanderfolgenden Kalenderjahren 110 000 Euro überstiegen hat.
    @key p17/abs3/satz1, p17/abs3/strich2 -/
def sollNachUmsatz (vorvor vor : Nat) : Bool := decide (grenzeCent < vorvor) && decide (grenzeCent < vor)

/-- **Satz:** Nach dem Umsatz ist die Besteuerungsart eindeutig: Ist oder Soll, nie beides und nie keines. -/
theorem ist_oder_soll_nach_umsatz (a b : Nat) : istNachUmsatz a b = !sollNachUmsatz a b := by
  unfold istNachUmsatz sollNachUmsatz
  by_cases h1 : a ≤ grenzeCent <;> by_cases h2 : b ≤ grenzeCent <;> simp [h1, h2] <;> omega

/-- Abs 1 Satz 1 bis 3, Abs 2 und Abs 7: Muss der Betrieb die Steuer nach vereinnahmten Entgelten berechnen (`some true`) oder nach vereinbarten
    (`some false`)? Werke und Anstalten (Satz 2) sind stets Istbesteuerer; für die übrigen Fälle (Satz 1, Abs 2 Z 1 und Z 2) gilt das nur
    ohne gestatteten Antrag auf Sollbesteuerung. Bei Geschäftsveräußerung im ganzen finden Abs 1 und 2 keine Anwendung (`none`).
    @key p17/abs1/satz1, p17/abs1/satz3, p17/abs2/satz1, p17/abs2/z1, p17/abs2/s1/satz1, p17/abs2/s1/satz3, p17/abs7 -/
def istbesteuerung (b : Betrieb) : Option Bool :=
  if b.geschaeftsveraeusserung then none
  else some (b.werkOderAnstalt ||
    (!b.sollbesteuerungGestattet &&
      (b.taetigkeitNachParagraph22Z1 || b.nichtBuchfuehrungspflichtig || istNachUmsatz b.gesamtumsatzVorvorjahrCent b.gesamtumsatzVorjahrCent)))

/-- **Satz:** Bei Werken und Anstalten hilft der Antrag auf Sollbesteuerung nicht. -/
theorem werke_ohne_wahlrecht (b : Betrieb) (h : b.werkOderAnstalt = true) (h2 : b.geschaeftsveraeusserung = false) :
    istbesteuerung b = some true := by
  simp [istbesteuerung, h, h2]

/-- **Satz (Abs 7):** Bei Geschäftsveräußerung im ganzen gibt § 17 Abs 1 und 2 keine Besteuerungsart vor. -/
theorem geschaeftsveraeusserung_keine_aussage (b : Betrieb) (h : b.geschaeftsveraeusserung = true) : istbesteuerung b = none := by
  simp [istbesteuerung, h]

/-- Beispiel: ein Betrieb mit hohem Umsatz in beiden Vorjahren, nicht freiberuflich, buchführungspflichtig. -/
def beispielBetrieb : Betrieb where
  taetigkeitNachParagraph22Z1 := false
  werkOderAnstalt := false
  nichtBuchfuehrungspflichtig := false
  gesamtumsatzVorvorjahrCent := 12000000
  gesamtumsatzVorjahrCent := 12000000
  sollbesteuerungGestattet := false
  geschaeftsveraeusserung := false

/-- Nicht-Leerheit: Grenzfälle der 110 000 Euro und alle Auslöser der Istbesteuerung. -/
theorem istbesteuerung_beispiele :
    istbesteuerung beispielBetrieb = some false ∧
    istbesteuerung { beispielBetrieb with gesamtumsatzVorjahrCent := 11000000 } = some true ∧
    istbesteuerung { beispielBetrieb with gesamtumsatzVorjahrCent := 11000001 } = some false ∧
    istbesteuerung { beispielBetrieb with gesamtumsatzVorvorjahrCent := 11000000 } = some true ∧
    istbesteuerung { beispielBetrieb with taetigkeitNachParagraph22Z1 := true } = some true ∧
    istbesteuerung { beispielBetrieb with nichtBuchfuehrungspflichtig := true } = some true ∧
    istbesteuerung { beispielBetrieb with werkOderAnstalt := true } = some true ∧
    istbesteuerung { beispielBetrieb with taetigkeitNachParagraph22Z1 := true, sollbesteuerungGestattet := true } = some false ∧
    istbesteuerung { beispielBetrieb with werkOderAnstalt := true, sollbesteuerungGestattet := true } = some true ∧
    istbesteuerung { beispielBetrieb with geschaeftsveraeusserung := true } = none := by decide

/-- Abs 3 Strich 1 und Strich 2: Ab welchem Kalenderjahr Sollbesteuerung gilt: bei Buchführungspflicht mit Beginn des Kalenderjahres, für das
    sie eingetreten ist; bei Überschreiten der Umsatzgrenze in zwei aufeinanderfolgenden Jahren „mit Ablauf dieses Zeitraumes“, also ab dem
    Jahr nach dem zweiten Jahr.
    @key p17/abs3/strich1 -/
def erstesSollJahr (buchfuehrungspflichtSeit : Option Nat) (zweitesUeberschreitungsjahr : Option Nat) : Option Nat :=
  match buchfuehrungspflichtSeit, zweitesUeberschreitungsjahr with
  | some j, some k => some (min j (k + 1))
  | some j, none => some j
  | none, some k => some (k + 1)
  | none, none => none

/-- Nicht-Leerheit: Buchführungspflicht ab 2027; Umsatzüberschreitung in 2025 und 2026 führt ab 2027 zur Sollbesteuerung. -/
theorem soll_jahr_beispiele :
    erstesSollJahr (some 2027) none = some 2027 ∧ erstesSollJahr none (some 2026) = some 2027 ∧
    erstesSollJahr (some 2030) (some 2026) = some 2027 ∧ erstesSollJahr none none = none := by decide

/-! ## Wechsel der Besteuerungsart (Abs 4) -/

/-- Abs 4 Satz 2: Beim Übergang von der Ist- zur Sollbesteuerung sind bereits früher bewirkte Umsätze, für die ein Entgelt noch nicht vereinnahmt wurde,
    im ersten Voranmeldungszeitraum nach dem Übergang zu versteuern. Die Liste enthält je Umsatz das Entgelt in Cent und ob es schon vereinnahmt wurde;
    Ergebnis: das im Übergangszeitraum zusätzlich zu erfassende Entgelt (Abs 4 Satz 1: nichts doppelt, nichts unversteuert).
    @key p17/abs4/satz1, p17/abs4/satz2 -/
def uebergangIstZuSoll (umsaetze : List (Nat × Bool)) : Nat :=
  (umsaetze.filter (fun p => !p.2)).foldl (fun a p => a + p.1) 0

/-- **Satz:** Schon vereinnahmte Umsätze werden beim Übergang nicht noch einmal erfasst. -/
theorem uebergang_offene_nicht_vereinnahmte :
    uebergangIstZuSoll [(1000, true), (500, false), (300, false)] = 800 ∧ uebergangIstZuSoll [(1000, true)] = 0 ∧
    uebergangIstZuSoll [] = 0 := by decide

/-- Abs 4 Satz 3: Der Wechsel in der Besteuerungsart ist nur zum Beginn eines Veranlagungsjahres zuzulassen. Der Beginn des Veranlagungsjahres ist Eingabe: bei einem abweichenden
    Wirtschaftsjahr (§ 20 Abs 1) ist es nicht der 1. Jänner. Beide Daten müssen gültige Kalendertage sein.
    @key p17/abs4/satz3 -/
def wechselZulaessig (wirkung beginnVeranlagungsjahr : Datum) : Bool :=
  Datum.gueltig wirkung && Datum.gueltig beginnVeranlagungsjahr && Datum.le wirkung beginnVeranlagungsjahr && Datum.le beginnVeranlagungsjahr wirkung

/-- Nicht-Leerheit: Wechsel zum 1. Jänner zulässig, unterjährig nicht. -/
theorem wechsel_beispiele :
    wechselZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = true ∧ wechselZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ = false ∧
    wechselZulaessig ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ = true ∧ wechselZulaessig ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = false ∧ wechselZulaessig ⟨2027, 2, 30⟩ ⟨2027, 2, 30⟩ = false := by decide

/-! ## Gesamtumsatz (Abs 5 und 6) -/

/-- Art eines Umsatzes für die Berechnung des Gesamtumsatzes. -/
inductive Postenart where
  /-- steuerpflichtiger Umsatz -/
  | steuerpflichtig
  /-- steuerfreier Umsatz nach § 6 Abs 1 Z 1 bis 6 -/
  | befreitZ1bis6
  /-- anderer steuerfreier Umsatz -/
  | sonstigSteuerfrei
  /-- Geschäftsveräußerung im Sinne des § 4 Abs 7 -/
  | geschaeftsveraeusserung
  deriving DecidableEq, Repr

/-- Ein Umsatz mit den Beträgen in Cent. -/
structure Posten where
  /-- Art des Umsatzes -/
  art : Postenart
  /-- vereinbartes Entgelt bzw. Bemessungsgrundlage in Cent -/
  vereinbartCent : Nat
  /-- vereinnahmtes Entgelt in Cent -/
  vereinnahmtCent : Nat
  /-- Der Umsatz ist ein Umsatz gemäß § 3 Abs 2 oder § 3a Abs 1a (ohne Entgelt; zählt auch bei Istbesteuerung mit seiner Bemessungsgrundlage). -/
  gleichgestellt : Bool
  deriving DecidableEq, Repr

/-- Abs 5 Satz 2: Außer Betracht bleiben die steuerfreien Umsätze mit Ausnahme der nach § 6 Abs 1 Z 1 bis 6 befreiten Umsätze sowie die
    Geschäftsveräußerungen.
    @key p17/abs5/satz2 -/
def zaehltFuerGesamtumsatz : Postenart → Bool
  | .steuerpflichtig => true
  | .befreitZ1bis6 => true
  | .sonstigSteuerfrei => false
  | .geschaeftsveraeusserung => false

/-- Abs 5 Satz 1 und Abs 6: Bei der Sollbesteuerung ist von den steuerbaren Lieferungen und sonstigen Leistungen (vereinbarte Entgelte) auszugehen, bei
    der Istbesteuerung von den vereinnahmten Entgelten und den Umsätzen gemäß § 3 Abs 2 und § 3a Abs 1a.
    @key p17/abs5/satz1, p17/abs6 -/
def postenBetrag (soll : Bool) (p : Posten) : Nat :=
  if !zaehltFuerGesamtumsatz p.art then 0
  else if soll || p.gleichgestellt then p.vereinbartCent else p.vereinnahmtCent

/-- Gesamtumsatz in Cent. -/
def gesamtumsatz (soll : Bool) (posten : List Posten) : Nat := (posten.map (postenBetrag soll)).foldl (· + ·) 0

/-- Abs 5 Satz 3: Ist der Veranlagungszeitraum kürzer als ein Kalenderjahr, wird der tatsächliche Umsatz in einen Jahresumsatz umgerechnet (hier nach
    vollen Kalendermonaten).
    @key p17/abs5/satz3 -/
def jahresumsatz (umsatzCent monate : Nat) : Option Nat := if monate = 0 then none else some (umsatzCent * 12 / monate)

/-- **Satz:** Beispiele des Jahresumsatzes: ein Monat wird mit zwölf vervielfacht, ohne Monate gibt es keinen Jahresumsatz (`none`). -/
theorem jahresumsatz_randfaelle : jahresumsatz 1000 1 = some 12000 ∧ jahresumsatz 1000 0 = none ∧ jahresumsatz 600 6 = some 1200 := by decide

/-- **Satz (Abs 5 Satz 2):** Geschäftsveräußerungen und sonstige Steuerfreie zählen nicht zum Gesamtumsatz, die nach § 6 Abs 1 Z 1 bis 6 befreiten schon. -/
theorem gesamtumsatz_beispiel :
    gesamtumsatz true [⟨.steuerpflichtig, 1000, 400, false⟩, ⟨.befreitZ1bis6, 500, 500, false⟩, ⟨.sonstigSteuerfrei, 9000, 9000, false⟩,
      ⟨.geschaeftsveraeusserung, 99999, 99999, false⟩] = 1500 ∧
    gesamtumsatz false [⟨.steuerpflichtig, 1000, 400, false⟩, ⟨.befreitZ1bis6, 500, 500, false⟩, ⟨.sonstigSteuerfrei, 9000, 9000, false⟩,
      ⟨.geschaeftsveraeusserung, 99999, 99999, false⟩] = 900 := by decide

/-- **Satz (Abs 5 Satz 1):** Umsätze nach § 3 Abs 2 und § 3a Abs 1a zählen bei der Istbesteuerung mit ihrer Bemessungsgrundlage, obwohl nichts vereinnahmt wird. -/
theorem gleichgestellte_zaehlen_bei_ist :
    gesamtumsatz false [⟨.steuerpflichtig, 700, 0, true⟩] = 700 ∧ gesamtumsatz false [⟨.steuerpflichtig, 700, 0, false⟩] = 0 := by decide

/-- Nicht-Leerheit der Umrechnung: sechs Monate mit 50 000 Euro ergeben einen Jahresumsatz von 100 000 Euro. -/
theorem jahresumsatz_beispiel : jahresumsatz 5000000 6 = some 10000000 ∧ jahresumsatz 5000000 12 = some 5000000 ∧ jahresumsatz 5000000 0 = none := by decide

/-! ## Novation (Rechtsprechung) -/

/-- OGH RS0108087: Erfährt der Hauptgegenstand der Leistung durch eine Novation keine Änderung, unterliegt die novierte Leistung demselben Steuersatz;
    sonst trifft der Rechtssatz keine Aussage (`none`). -/
def steuersatzNachNovation (hauptgegenstandGeaendert : Bool) (alterSatz : Satz) : Option Satz :=
  if hauptgegenstandGeaendert then none else some alterSatz

/-- OGH RS0108092: Eine Vereinnahmung der Gegenleistung aus der ursprünglichen Obligation erfolgt unbeschadet der Novierung, wenn der Unternehmer
    aufgrund der Novation die freie Verfügungsmacht über einen Vermögenswert erlangte; sonst ist das offen. -/
def vereinnahmtNachNovation (freieVerfuegungsmacht : Bool) : Wertung := if freieVerfuegungsmacht then ja else offen

/-- Nicht-Leerheit: Vergleich ohne Änderung des Hauptgegenstandes; Verfügungsmacht erlangt oder nicht. -/
theorem novation_beispiele :
    steuersatzNachNovation false .normal = some .normal ∧ steuersatzNachNovation true .normal = none ∧
    vereinnahmtNachNovation true = ja ∧ vereinnahmtNachNovation false = offen := by decide

end AustrianLawLean.UStG.Istbesteuerung
