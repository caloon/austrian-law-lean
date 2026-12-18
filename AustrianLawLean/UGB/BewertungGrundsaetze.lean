import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.UGB.AnlagevermoegenWertansaetze
import AustrianLawLean.Grundlagen.Wertung

/-!
# Allgemeine Bewertungsgrundsätze, Einlagen und Umgründungen (§§ 201, 202 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 201 (`NOR40167595`), § 202 (`NOR12040483`).

Zitate:
* **§ 201 UGB:**
  * § 201 Abs 1: „Die Bewertung hat den Grundsätzen ordnungsmäßiger Buchführung zu entsprechen.“
  * § 201 Abs 2 Satz 1: „Insbesondere gilt folgendes:“
  * § 201 Abs 2 Z 1: „Die auf den vorhergehenden Jahresabschluß angewendeten Bilanzierungs- und Bewertungsmethoden sind beizubehalten.“
  * § 201 Abs 2 Z 2: „Bei der Bewertung ist von der Fortführung des Unternehmens auszugehen, solange dem nicht tatsächliche oder rechtliche Gründe entgegenstehen.“
  * § 201 Abs 2 Z 3: „Die Vermögensgegenstände und Schulden sind zum Abschlußstichtag einzeln zu bewerten.“
  * § 201 Abs 2 Z 4 Satz 1: „Der Grundsatz der Vorsicht ist einzuhalten, insbesondere sind“
  * § 201 Abs 2 Z 4 lit a: „nur die am Abschlußstichtag verwirklichten Gewinne auszuweisen,“
  * § 201 Abs 2 Z 4 lit b: „erkennbare Risken und drohende Verluste, die in dem Geschäftsjahr oder einem früheren Geschäftsjahr entstanden sind, zu berücksichtigen, selbst wenn die Umstände erst zwischen dem Abschlußstichtag und dem Tag der Aufstellung des Jahresabschlusses bekannt geworden sind,“
  * § 201 Abs 2 Z 4 lit c: „Wertminderungen unabhängig davon zu berücksichtigen, ob das Geschäftsjahr mit einem Gewinn oder einem Verlust abschließt.“
  * § 201 Abs 2 Z 5: „Aufwendungen und Erträge des Geschäftsjahrs sind unabhängig vom Zeitpunkt der entsprechenden Zahlungen im Jahresabschluß zu berücksichtigen.“
  * § 201 Abs 2 Z 6: „Die Eröffnungsbilanz des Geschäftsjahrs muß mit der Schlußbilanz des vorhergehenden Geschäftsjahrs übereinstimmen.“
  * § 201 Abs 2 Z 7 Satz 1: „Ist die Bestimmung eines Wertes nur auf Basis von Schätzungen möglich, so müssen diese auf einer umsichtigen Beurteilung beruhen.“
  * § 201 Abs 2 Z 7 Satz 2: „Liegen statistisch ermittelbare Erfahrungswerte aus gleich gelagerten Sachverhalten vor, so sind diese zu berücksichtigen.“
  * § 201 Abs 3 Satz 1: „Ein Abweichen von diesen Grundsätzen ist nur bei Vorliegen besonderer Umstände und unter Beachtung der in § 195 dritter Satz beschriebenen Zielsetzung, bei Gesellschaften im Sinn des § 189 Abs. 1 Z 1 und 2 nur unter Beachtung der in § 222 Abs. 2 erster Satz umschriebenen Zielsetzung zulässig.“
  * § 201 Abs 3 Satz 2: „Die angeführten Gesellschaften haben die Abweichung im Anhang anzugeben, zu begründen und ihren Einfluss auf die Vermögens-, Finanz- und Ertragslage des Unternehmens darzulegen.“
* **§ 202 UGB:**
  * § 202 Abs 1 Satz 1: „Einlagen und Zuwendungen sowie Entnahmen sind mit dem Wert anzusetzen, der ihnen im Zeitpunkt ihrer Leistung beizulegen ist, soweit sich nicht aus der Nutzungsmöglichkeit im Unternehmen ein geringerer Wert ergibt.“
  * § 202 Abs 1 Satz 2: „Werden Betriebe oder Teilbetriebe eingelegt oder zugewendet, so gilt § 203 Abs. 5 sinngemäß.“
  * § 202 Abs 2 Satz 1: „Bei Umgründungen (Verschmelzungen, Umwandlungen, Einbringungen, Zusammenschlüssen, Realteilungen und Spaltungen) gilt folgendes:“
  * § 202 Abs 2 Z 1 Satz 1: „Abweichend von Abs. 1 dürfen die Buchwerte aus dem letzten Jahresabschluß oder einer Zwischenbilanz, die nach den auf den letzten Jahresabschluß angewandten Bilanzierungs- und Bewertungsmethoden zu erstellen ist, fortgeführt werden.“
  * § 202 Abs 2 Z 1 Satz 2: „Der Stichtag der zugrundegelegten Bilanz darf höchstens neun Monate vor der Anmeldung zum Firmenbuch liegen; ist eine Anmeldung zum Firmenbuch nicht vorgesehen, so ist der Tag des Abschlusses der zugrundeliegenden Vereinbarung maßgeblich.“
  * § 202 Abs 2 Z 1 Satz 3: „War der Rechtsvorgänger (der Übertragende) zur Führung von Büchern nicht verpflichtet, dürfen die steuerrechtlichen Werte angesetzt werden.“
  * § 202 Abs 2 Z 2: „Übersteigt der Gesamtbetrag der Gegenleistung die fortgeführten Werte nach Z 1, so darf der Unterschiedsbetrag unter die Posten des Anlagevermögens aufgenommen werden; der Gesamtbetrag der Gegenleistung ergibt sich aus dem Gesamtausgabebetrag der neuen Anteile, dem Buchwert eigener oder untergehender Anteile und den baren Zuzahlungen.“
  * § 202 Abs 2 Z 3 Satz 1: „Jener Teil des Unterschiedsbetrags, der den Aktiven und Passiven des übertragenen Vermögens zugeordnet werden kann, ist als Umgründungsmehrwert gesondert auszuweisen; auf diesen Wert sind die für Vermögensgegenstände und Schulden geltenden Bestimmungen anzuwenden.“
  * § 202 Abs 2 Z 3 Satz 2: „Ein danach verbleibender Restbetrag darf als Firmenwert angesetzt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 201 (1 Treffer), § 202 (0). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0131828** (`ECLI:AT:OGH0002:2017:RS0131828`, 6 Ob 250/16g, 25. 10. 2017), zu § 201 Abs 2 Z 4 lit b: »Erhellend sind zusätzliche Informationen über zum Bilanzstichtag bereits bestehende und somit objektiv erkennbare Verhältnisse.«
  Gelesen. Das Modell trennt in `erkenntnisBeruecksichtigen` das Ereignis, das zum Stichtag schon bestand (zu berücksichtigen, auch wenn es erst bis zur Aufstellung bekannt wird), von dem, das erst danach entsteht.
* § 202: keine Rechtsprechung gefunden (0 Treffer heißt nur: unter der Norm im RIS (Justiz) nichts verzeichnet).

## Spannungen

* **Wortlautfrage zu § 201 Abs 2 Z 4 lit b:** Wird eine Erkenntnis erst nach der Aufstellung bekannt, sagt der Wortlaut nichts; das Modell gibt `offen`, nicht `nein`.
* **Wortlautfrage zu § 202 Abs 2 Z 1 Satz 2:** „höchstens neun Monate vor der Anmeldung“ ist eine zurückgerechnete Frist. Fällt der gerechnete Tag auf einen freien Tag, ist offen, ob er gilt oder der vorangehende Werktag (nie der nächste; `RechnungslegungFristen.fruehesterTag`, zwei Lesarten). Dass das Rückblickfenster als zurückberechnete Frist mit möglichem vorangehendem Werktag gilt, ist eine Annahme (Analogie zu den Erklärungsfristen; siehe `Grundlagen.Fristende`, Annahme 10, und die Annahmen in `RechnungslegungFristen`).
* **Wortlautfrage zu § 202 Abs 2 Z 1 Satz 3:** „dürfen die steuerrechtlichen Werte angesetzt werden“ nennt keine Bilanz; das Modell lässt sie an die Stelle der Buchwerte treten.
* **Wortlautfrage zu § 201 Abs 3 Satz 1:** „§ 195 dritter Satz“ ist die Zielsetzung des möglichst getreuen Bildes; ob die Zielsetzung beachtet ist, ist eine Eingabe (Wertung).

## Befunde

* **Grundsätze ordnungsmäßiger Bewertung (`bewertung_grundsaetze`):** § 201 Abs 1 und 2: sieben Grundsätze; ist einer feststehend verletzt, ist die Bewertung nicht ordnungsgemäß.
* **Abweichung (`abweichung_zulaessig`, `abweichung_anhang`):** Abs 3.
* **Werterhellung (`erkenntnis_beruecksichtigen`):** Z 4 lit b.
* **Einlagen (`einlage_wert`):** § 202 Abs 1: der beizulegende Wert, höchstens der geringere Nutzungswert.
* **Umgründung (`umgruendung_rechnung`, `umgruendung_stichtag`):** Abs 2: Unterschiedsbetrag, Umgründungsmehrwert und Firmenwert ergeben zusammen den Unterschiedsbetrag.

**Annahmen:** Beträge in ganzen Cent. Die Wertungen (umsichtige Beurteilung, besondere Umstände, Beachtung der Zielsetzung, Entgegenstehen von Gründen) sind Eingaben ohne Voreinstellung.

## Nicht modelliert

* Der Inhalt der Grundsätze ordnungsmäßiger Buchführung selbst und die Einzelheiten der Zuordnung des Unterschiedsbetrags (Abs 2 Z 3).

## Mutationstest

`fortfuehrungAnzunehmen` (Negation einer Wertung) und `jahrDerBeruecksichtigung` (der Parameter `_zahlungsjahr` ist ohne Wirkung; Dokumentationsdefinition nach Z 5) haben keinen gültigen Mutanten. Die Liste der Grundsätze in `bewertungOrdnungsgemaess` ist durch `jeder_grundsatz_zaehlt` festgelegt. In `firmenwertRest` ist der Mutant mit vertauschten Argumenten von `umgruendungsmehrwert` gleichwertig (`min` ist symmetrisch). Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. `jahr_unabhaengig_von_zahlung` ist ein Dokumentationssatz für den ignorierten Parameter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 201, 202 UGB (Bewertungsgrundsätze, Einlagen und Umgründungen), OGH RS0131828 | `bewertung_grundsaetze`, `einzelgrundsaetze`, `erkenntnis_beruecksichtigen`, `wertminderung_unabhaengig`, `schaetzung_ordnungsgemaess`, `abweichung_zulaessig`

namespace AustrianLawLean.UGB.BewertungGrundsaetze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.RechnungslegungFristen (fruehesterTag nichtFrueherAls)
open AustrianLawLean.UGB.AnlagevermoegenWertansaetze (geschaeftswert)

/-! ## § 201: Allgemeine Grundsätze -/

/-- Die Grundsätze des Abs 2. -/
inductive Grundsatz where
  | methodenstetigkeit
  | fortfuehrung
  | einzelbewertung
  | vorsicht
  | periodenabgrenzung
  | bilanzidentitaet
  | schaetzung
  deriving DecidableEq, Repr

/-- Abs 1 und Abs 2 Satz 1: Die Bewertung entspricht den Grundsätzen, wenn alle sieben eingehalten sind (`ja`); ist einer feststehend verletzt, nicht (`nein`); sonst offen.
    @key 10001702/p201/abs1, 10001702/p201/abs2/satz1 -/
def bewertungOrdnungsgemaess (eingehalten : Grundsatz → Wertung) : Wertung :=
  [Grundsatz.methodenstetigkeit, .fortfuehrung, .einzelbewertung, .vorsicht, .periodenabgrenzung, .bilanzidentitaet, .schaetzung].foldl
    (fun w g => Wertung.und w (eingehalten g)) .ja

/-- Z 1: Die Methoden sind beizubehalten, wenn sie gleich sind; Abweichung ist nur nach Abs 3 zulässig.
    @key 10001702/p201/abs2/z1 -/
def methodeBeibehalten (vorherigeMethode jetzigeMethode : Nat) : Bool := vorherigeMethode == jetzigeMethode

/-- Z 2: Von der Fortführung ist auszugehen, solange dem keine tatsächlichen oder rechtlichen Gründe entgegenstehen (Wertung).
    @key 10001702/p201/abs2/z2 -/
def fortfuehrungAnzunehmen (gruendeEntgegen : Wertung) : Wertung := Wertung.nicht gruendeEntgegen

/-- Z 3: Einzelbewertung: ein Wert je Vermögensgegenstand oder Schuld; ein Sammelwert verletzt sie (§ 209 lässt Ausnahmen zu).
    @key 10001702/p201/abs2/z3 -/
def einzeln (anzahlGegenstaende anzahlWerte : Nat) : Bool := anzahlGegenstaende == anzahlWerte

/-- Z 4 lit a: Nur die am Abschlussstichtag verwirklichten Gewinne dürfen ausgewiesen werden.
    @key 10001702/p201/abs2/z4/satz1, 10001702/p201/abs2/z4/lita -/
def gewinnAusweisbar (verwirklicht : Bool) : Bool := verwirklicht

/-- Z 4 lit b: Ob ein Umstand zu berücksichtigen ist: er muss zum Stichtag bereits bestanden haben (Werterhellung, RS0131828); dann ist er zu berücksichtigen, wenn er bis zur Aufstellung bekannt wird (`ja`).
    Wird er erst danach bekannt, sagt der Wortlaut nichts (`offen`). Bestand er zum Stichtag nicht, ist er nicht zu berücksichtigen (`nein`).
    @key 10001702/p201/abs2/z4/litb -/
def erkenntnisBeruecksichtigen (bestandZumStichtag : Bool) (bekanntAm aufstellung : Datum) : Wertung :=
  if bestandZumStichtag then (if bekanntAm.toTag ≤ aufstellung.toTag then .ja else .offen) else .nein

/-- Das Ergebnis des Geschäftsjahrs. -/
inductive Ergebnis where
  | gewinn
  | verlust
  deriving DecidableEq, Repr

/-- Z 4 lit c: Wertminderungen sind unabhängig vom Ergebnis zu berücksichtigen.
    @key 10001702/p201/abs2/z4/litc -/
def wertminderungBeruecksichtigen : Ergebnis → Bool
  | _ => true

/-- Z 5: Aufwendungen und Erträge gehören in das Jahr, dem sie wirtschaftlich zuzuordnen sind, unabhängig vom Zahlungsjahr.
    @key 10001702/p201/abs2/z5 -/
def jahrDerBeruecksichtigung (wirtschaftlichesJahr : Nat) (_zahlungsjahr : Nat) : Nat := wirtschaftlichesJahr

/-- Z 6: Die Eröffnungsbilanz stimmt mit der vorherigen Schlussbilanz überein.
    @key 10001702/p201/abs2/z6 -/
def bilanzidentisch (eroeffnung vorigeSchluss : Nat) : Bool := eroeffnung == vorigeSchluss

/-- Z 7 Satz 1 und 2: Schätzungen beruhen auf umsichtiger Beurteilung (Wertung); liegen statistisch ermittelbare Erfahrungswerte vor, sind sie zu berücksichtigen.
    @key 10001702/p201/abs2/z7/satz1, 10001702/p201/abs2/z7/satz2 -/
def schaetzungOrdnungsgemaess (umsichtig : Wertung) (erfahrungswerteVorhanden erfahrungswerteBeruecksichtigt : Bool) : Wertung :=
  Wertung.und umsichtig (Wertung.ofBool (!erfahrungswerteVorhanden || erfahrungswerteBeruecksichtigt))

/-- Abs 3 Satz 1: Ob die Abweichung zulässig ist: besondere Umstände (Wertung) und Beachtung der Zielsetzung (Bool).
    @key 10001702/p201/abs3/satz1 -/
def abweichungZulaessig (besondereUmstaende : Wertung) (zielsetzungBeachtet : Bool) : Wertung :=
  Wertung.und besondereUmstaende (Wertung.ofBool zielsetzungBeachtet)

/-- Die Angaben bei einer Abweichung. -/
inductive Angabe where
  | abweichungAngeben
  | abweichungBegruenden
  | einflussDarlegen
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2: Die in Abs 3 Satz 1 angeführten Gesellschaften (§ 189 Abs 1 Z 1 und 2) geben die Abweichung an, begründen sie und legen ihren Einfluss dar.
    @key 10001702/p201/abs3/satz2 -/
def abweichungAnhang (gesellschaftNachParagraph189 : Bool) : List Angabe :=
  if gesellschaftNachParagraph189 then [.abweichungAngeben, .abweichungBegruenden, .einflussDarlegen] else []

/-! ## § 202: Einlagen, Zuwendungen, Entnahmen und Umgründungen -/

/-- Abs 1 Satz 1: Der Wert einer Einlage, Zuwendung oder Entnahme: der beizulegende Wert im Zeitpunkt der Leistung, soweit sich nicht aus der Nutzungsmöglichkeit im Unternehmen ein geringerer ergibt.
    @key 10001702/p202/abs1/satz1 -/
def einlageWert (beizulegenderWert : Nat) (nutzungswert : Option Nat) : Nat :=
  match nutzungswert with
  | some n => min beizulegenderWert n
  | none => beizulegenderWert

/-- Abs 1 Satz 2: Bei der Einlage eines Betriebs oder Teilbetriebs gilt der Firmenwert nach § 203 Abs 5 sinngemäß.
    @key 10001702/p202/abs1/satz2 -/
def einlageBetriebFirmenwert (gegenleistung vermoegen schulden : Nat) : Nat := geschaeftswert gegenleistung vermoegen schulden

/-- Abs 2 Satz 1 und Z 1 Satz 1: Bei einer Umgründung dürfen die Buchwerte fortgeführt werden (Wahlrecht): der Ansatz ist dann der Buchwert, sonst der beizulegende Wert nach Abs 1.
    @key 10001702/p202/abs2/satz1, 10001702/p202/abs2/z1/satz1 -/
def umgruendungsAnsatz (buchwertWahl : Bool) (buchwert beizulegenderWert : Nat) : Nat :=
  if buchwertWahl then buchwert else beizulegenderWert

/-- Z 1 Satz 2: Ob der Stichtag der zugrunde gelegten Bilanz höchstens neun Monate vor der Anmeldung (oder vor dem Tag des Abschlusses der Vereinbarung) liegt: `ja` ab dem späteren, `nein` vor dem früheren möglichen Tag, dazwischen offen.
    @key 10001702/p202/abs2/z1/satz2 -/
def stichtagZulaessig (anmeldung stichtag : Datum) : Wertung := nichtFrueherAls (fruehesterTag anmeldung 9) stichtag

/-- Z 1 Satz 3: War der Rechtsvorgänger nicht buchführungspflichtig, dürfen die steuerrechtlichen Werte angesetzt werden.
    @key 10001702/p202/abs2/z1/satz3 -/
def steuerwerteZulaessig (rechtsvorgaengerBuchfuehrungspflichtig : Bool) : Bool := !rechtsvorgaengerBuchfuehrungspflichtig

/-- Z 2: Der Gesamtbetrag der Gegenleistung: Gesamtausgabebetrag der neuen Anteile, Buchwert eigener oder untergehender Anteile und bare Zuzahlungen.
    @key 10001702/p202/abs2/z2 -/
def gegenleistung (neueAnteile buchwertEigeneAnteile zuzahlungen : Nat) : Nat := neueAnteile + buchwertEigeneAnteile + zuzahlungen

/-- Z 2: Der Unterschiedsbetrag: Übersteigt die Gegenleistung die fortgeführten Werte, der Überschuss (der unter die Posten des Anlagevermögens aufgenommen werden darf), sonst 0. -/
def unterschiedsbetrag (gegenleistung fortgefuehrt : Nat) : Nat := gegenleistung - fortgefuehrt

/-- Z 3 Satz 1: Der Umgründungsmehrwert: der den Aktiven und Passiven zuordenbare Teil des Unterschiedsbetrags, höchstens dieser.
    @key 10001702/p202/abs2/z3/satz1 -/
def umgruendungsmehrwert (unterschied zuordenbar : Nat) : Nat := min unterschied zuordenbar

/-- Z 3 Satz 2: Der verbleibende Restbetrag darf als Firmenwert angesetzt werden.
    @key 10001702/p202/abs2/z3/satz2 -/
def firmenwertRest (unterschied zuordenbar : Nat) : Nat := unterschied - umgruendungsmehrwert unterschied zuordenbar

/-! ## Sätze -/

/-- § 201 Abs 1 und 2: Alle sieben eingehalten: ja; einer feststehend verletzt: nein; einer offen: offen. -/
theorem bewertung_grundsaetze :
    bewertungOrdnungsgemaess (fun _ => .ja) = .ja ∧ bewertungOrdnungsgemaess (fun g => if g = .vorsicht then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .schaetzung then .offen else .ja) = .offen ∧
    bewertungOrdnungsgemaess (fun g => if g = .fortfuehrung then .nein else .offen) = .nein := by decide

/-- Z 1 bis Z 3, Z 5 und Z 6, Z 4 lit a: einfache Fälle beidseitig. -/
theorem einzelgrundsaetze :
    methodeBeibehalten 1 1 = true ∧ methodeBeibehalten 1 2 = false ∧ fortfuehrungAnzunehmen .nein = .ja ∧ fortfuehrungAnzunehmen .ja = .nein ∧
    fortfuehrungAnzunehmen .offen = .offen ∧ einzeln 3 3 = true ∧ einzeln 3 1 = false ∧ gewinnAusweisbar true = true ∧ gewinnAusweisbar false = false ∧
    bilanzidentisch 100 100 = true ∧ bilanzidentisch 100 101 = false ∧ jahrDerBeruecksichtigung 2026 2027 = 2026 := by decide

/-- Z 5: Das Zahlungsjahr ändert das Jahr der Berücksichtigung nie (Dokumentationssatz zum unbenutzten Parameter). -/
theorem jahr_unabhaengig_von_zahlung (w z : Nat) : jahrDerBeruecksichtigung w z = w := rfl

/-- Z 4 lit b: Werterhellung: am Tag der Aufstellung noch `ja`, einen Tag später `offen`; kein Bestand zum Stichtag: `nein`. -/
theorem erkenntnis_beruecksichtigen :
    erkenntnisBeruecksichtigen true ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = .ja ∧ erkenntnisBeruecksichtigen true ⟨2027, 4, 30⟩ ⟨2027, 4, 30⟩ = .ja ∧
    erkenntnisBeruecksichtigen true ⟨2027, 5, 1⟩ ⟨2027, 4, 30⟩ = .offen ∧ erkenntnisBeruecksichtigen false ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = .nein := by decide +kernel

/-- Z 4 lit c: Dokumentationssatz; der Parameter bleibt ohne Wirkung (die Pflicht gilt bei Gewinn und Verlust). -/
theorem wertminderung_unabhaengig : wertminderungBeruecksichtigen .gewinn = true ∧ wertminderungBeruecksichtigen .verlust = true := by decide

/-- Z 7: Beide Bedingungen nötig. -/
theorem schaetzung_ordnungsgemaess :
    schaetzungOrdnungsgemaess .ja false false = .ja ∧ schaetzungOrdnungsgemaess .ja true true = .ja ∧ schaetzungOrdnungsgemaess .ja true false = .nein ∧
    schaetzungOrdnungsgemaess .nein true true = .nein ∧ schaetzungOrdnungsgemaess .offen false false = .offen := by decide

/-- Abs 3: Zulässigkeit der Abweichung braucht beides; die Anhangangaben nur bei den genannten Gesellschaften. -/
theorem abweichung_zulaessig :
    abweichungZulaessig .ja true = .ja ∧ abweichungZulaessig .ja false = .nein ∧ abweichungZulaessig .nein true = .nein ∧ abweichungZulaessig .offen true = .offen := by decide

theorem abweichung_anhang :
    abweichungAnhang true = [.abweichungAngeben, .abweichungBegruenden, .einflussDarlegen] ∧ abweichungAnhang false = [] := by decide

/-- § 202 Abs 1: Der geringere Nutzungswert begrenzt; ein höherer ändert nichts. -/
theorem einlage_wert :
    einlageWert 1000 none = 1000 ∧ einlageWert 1000 (some 700) = 700 ∧ einlageWert 1000 (some 1500) = 1000 ∧ einlageWert 1000 (some 1000) = 1000 := by decide

/-- Abs 1 Satz 2: Der Firmenwert eines eingelegten Betriebs ist der Überschuss. -/
theorem einlage_betrieb :
    einlageBetriebFirmenwert 1000 900 100 = 200 ∧ einlageBetriebFirmenwert 800 900 100 = 0 := by decide

/-- Abs 2 Z 1 Satz 1 und 3: Buchwert oder beizulegender Wert nach Wahl; Steuerwerte nur ohne Buchführungspflicht. -/
theorem umgruendung_ansatz :
    umgruendungsAnsatz true 500 800 = 500 ∧ umgruendungsAnsatz false 500 800 = 800 ∧ steuerwerteZulaessig false = true ∧ steuerwerteZulaessig true = false := by decide

/-- Z 1 Satz 2: Anmeldung am 30. 9. 2026: neun Monate zurück ist der 30. 12. 2025 (Dienstag); ein Stichtag am 30. 12. 2025 ist zulässig, der 29. 12. 2025 nicht mehr.
    Fällt der gerechnete Tag auf einen Sonntag (Anmeldung 29. 3. 2026 gibt 29. 6. 2025), ist offen, ob dieser Tag oder der vorangehende Werktag (Samstag, 28. 6. 2025; der Samstag zählt rückwärts als Werktag) der früheste ist; der nächste Werktag ist keine Lesart. -/
theorem umgruendung_stichtag :
    stichtagZulaessig ⟨2026, 9, 30⟩ ⟨2025, 12, 30⟩ = .ja ∧ stichtagZulaessig ⟨2026, 9, 30⟩ ⟨2025, 12, 29⟩ = .nein ∧
    stichtagZulaessig ⟨2026, 3, 29⟩ ⟨2025, 6, 26⟩ = .nein ∧ stichtagZulaessig ⟨2026, 3, 29⟩ ⟨2025, 6, 27⟩ = .nein ∧ stichtagZulaessig ⟨2026, 3, 29⟩ ⟨2025, 6, 28⟩ = .offen ∧
    stichtagZulaessig ⟨2026, 3, 29⟩ ⟨2025, 6, 29⟩ = .ja ∧ stichtagZulaessig ⟨2026, 3, 29⟩ ⟨2025, 6, 30⟩ = .ja := by decide +kernel

/-- Z 2 und 3: Gegenleistung 600 + 100 + 50 = 750, fortgeführte Werte 500: Unterschiedsbetrag 250; davon 180 zuordenbar (Mehrwert) und 70 Firmenwert; Mehrwert und Rest ergeben den Unterschiedsbetrag; ein unter
    den fortgeführten Werten liegender Betrag gibt keinen Unterschiedsbetrag. -/
theorem umgruendung_rechnung :
    gegenleistung 600 100 50 = 750 ∧ unterschiedsbetrag 750 500 = 250 ∧ unterschiedsbetrag 400 500 = 0 ∧
    umgruendungsmehrwert 250 180 = 180 ∧ firmenwertRest 250 180 = 70 ∧ umgruendungsmehrwert 250 300 = 250 ∧ firmenwertRest 250 300 = 0 ∧
    umgruendungsmehrwert 250 180 + firmenwertRest 250 180 = 250 := by decide

/-- Der Umgründungsmehrwert und der Rest ergeben stets den Unterschiedsbetrag. -/
theorem mehrwert_plus_rest (u z : Nat) : umgruendungsmehrwert u z + firmenwertRest u z = u := by
  unfold firmenwertRest umgruendungsmehrwert; omega

/-- Jeder der sieben Grundsätze zählt: Ist genau einer feststehend verletzt, ist die Bewertung nicht ordnungsgemäß. -/
theorem jeder_grundsatz_zaehlt :
    bewertungOrdnungsgemaess (fun g => if g = .methodenstetigkeit then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .fortfuehrung then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .einzelbewertung then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .vorsicht then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .periodenabgrenzung then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .bilanzidentitaet then .nein else .ja) = .nein ∧
    bewertungOrdnungsgemaess (fun g => if g = .schaetzung then .nein else .ja) = .nein := by decide

end AustrianLawLean.UGB.BewertungGrundsaetze
