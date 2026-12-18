import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.OGGesellschafterpflichten

/-!
# Spedition zu festen Spesen, Sammelladung und Verjährung der Ansprüche gegen den Spediteur (§§ 413, 414 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 413 (`NOR40070038`), § 414 (`NOR40070039`).

Viertes Buch, Vierter Abschnitt „Speditionsgeschäft“. Modelliert ist, wann der Spediteur nur die Rechte und Pflichten eines Frachtführers hat (bestimmter Satz der Beförderungskosten, Sammelladung für eigene Rechnung), dass er Provisionen dann nur bei besonderer Vereinbarung verlangen kann (notwendige Bedingung, nicht hinreichend) und wie hoch die Fracht bei der Sammelladung höchstens ist (§ 413), und die einjährige Verjährung der Ansprüche gegen den Spediteur wegen Verlustes, Minderung, Beschädigung oder verspäteter Ablieferung mit ihrem Beginn, der vertraglichen Verlängerung, der Aufrechnung nach Vollendung der Verjährung bei früherer Anzeige oder gleichgestelltem Schritt und dem Vorsatz des Spediteurs als Ausnahme (§ 414). Die Verjährung rechnet in Kalendertagen: Sie beginnt mit dem Ablauf des Tages und endet mit dem Ablauf des Tages, der dem Beginntag nach der Zahl entspricht (§ 902 ABGB); ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, ist für Verjährungsfristen nicht entschieden, das Modell rechnet beide Lesarten wie `OGGesellschafterpflichten.verjaehrungsende` und lässt dazwischen `offen`. Die Aufrechnung nach dem ABGB steht in `ABGB.Aufrechnung` und `ABGB.AufrechnungGrenzen`, die Verjährung im ABGB in `ABGB.Verjaehrung`; die Pflichten des Spediteurs und der Selbsteintritt in `Speditionsgeschaeft`. Das Frachtgeschäft (§§ 425 ff, darunter § 662 und § 663) ist nicht Teil des Pakets.

Zitate:
* **§ 413 UGB:**
  * § 413 Abs 1 Satz 1: „Hat sich der Spediteur mit dem Versender über einen bestimmten Satz der Beförderungskosten geeinigt, so hat er ausschließlich die Rechte und Pflichten eines Frachtführers.“
  * § 413 Abs 1 Satz 2: „Er kann in einem solchen Falle Provisionen nur verlangen, wenn es besonders vereinbart ist.“
  * § 413 Abs 2 Satz 1: „Bewirkt der Spediteur die Versendung des Gutes zusammen mit den Gütern anderer Versender auf Grund eines für seine Rechnung über eine Sammelladung geschlossenen Frachtvertrags, so finden die Vorschriften des Abs. 1 Anwendung, auch wenn eine Einigung über einen bestimmten Satz der Beförderungskosten nicht stattgefunden hat.“
  * § 413 Abs 2 Satz 2: „Der Spediteur kann in diesem Falle eine den Umständen nach angemessene Fracht, höchstens aber die für die Beförderung des einzelnen Gutes gewöhnliche Fracht verlangen.“
* **§ 414 UGB:**
  * § 414 Abs 1 Satz 1: „Die Ansprüche gegen den Spediteur wegen Verlustes, Minderung, Beschädigung oder verspäteter Ablieferung des Gutes verjähren in einem Jahre.“
  * § 414 Abs 1 Satz 2: „Die Verjährungsfrist kann durch Vertrag verlängert werden.“
  * § 414 Abs 2: „Die Verjährung beginnt im Falle der Beschädigung oder Minderung mit dem Ablaufe des Tages, an welchem die Ablieferung stattgefunden hat, im Falle des Verlustes oder der verspäteten Ablieferung mit dem Ablaufe des Tages, an welchem die Ablieferung hätte bewirkt sein müssen.“
  * § 414 Abs 3 Satz 1: „Die im Abs. 1 bezeichneten Ansprüche können nach der Vollendung der Verjährung nur aufgerechnet werden, wenn vorher der Verlust, die Minderung, die Beschädigung oder die verspätete Ablieferung dem Spediteur angezeigt oder die Anzeige an ihn abgesendet worden ist.“
  * § 414 Abs 3 Satz 2: „Der Anzeige an den Spediteur steht es gleich, wenn gerichtliche Beweisaufnahme zur Sicherung des Beweises beantragt oder in einem zwischen dem Versender und dem Empfänger oder einem späteren Erwerber des Gutes wegen des Verlustes, der Minderung, der Beschädigung oder der verspäteten Ablieferung anhängigen Rechtsstreite dem Spediteur der Streit verkündet wird.“
  * § 414 Abs 4: „Diese Vorschriften finden keine Anwendung, wenn der Spediteur den Verlust, die Minderung, die Beschädigung oder die verspätete Ablieferung des Gutes vorsätzlich herbeigeführt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 413 (0 Treffer), § 414 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Zu § 413 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §413“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft).
* § 414, OGH **RS0132093** (`ECLI:AT:OGH0002:2018:RS0132093`, 7Ob116/17k; 2018-04-20): »Die Vereinbarung der Verjährungsfrist des § 64 AÖSp ist eine dem § 662 UGB widersprechende und daher unzulässige Begünstigung des Frächters. Für Schäden im Anwendungsbereich des § 663 Abs 2 Z 2 UGB ist eine Verkürzung der Verjährungsfrist gemäß § 64 AÖSp zulässig und wirksam.« Der Rechtssatz betrifft Frächter (Frachtführer) und die Allgemeinen Österreichischen Spediteurbedingungen sowie die §§ 662 und 663 des Frachtrechts, nicht den Text des § 414; er zeigt, dass eine Verkürzung der gesetzlichen Verjährung durch Bedingungen im Frachtrecht an § 662 scheitert. Das Modell wendet das nicht auf § 414 an: Eine vereinbarte Verkürzung ist hier `offen` (**Wortlautfrage**, siehe unten).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Der Rechtssatz betrifft die Frachtvorschriften (§§ 662, 663), die nicht Teil des Pakets sind; zu § 414 selbst sagt er nichts Eigenes.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 413 Abs 1 Satz 2 sagt, der Spediteur könne Provisionen „nur“ verlangen, „wenn“ es besonders vereinbart ist: eine notwendige Bedingung. Das Modell sagt ohne Vereinbarung `nein`, mit Vereinbarung nicht `ja`, sondern `offen` (`provisionVerlangbar`); die Lesart ‚die vereinbarte Provision begründet den Anspruch‘ ist nicht modelliert.
* § 414 Abs 1 Satz 2 lässt die Verlängerung der Verjährungsfrist durch Vertrag zu; eine vereinbarte Verkürzung erwähnt der Text nicht. Das Modell nimmt eine Vereinbarung von mindestens zwölf Monaten als Verlängerung (`vereinbarteDauerWirksam`: `ja`), eine kürzere als nicht geregelt (`offen`); zur Frachtführer-Parallele siehe RS0132093 oben, die der Text von § 414 nicht trägt.
* § 414 Abs 2 setzt den Beginn „mit dem Ablaufe des Tages“ der Ablieferung oder des Tages, an dem sie hätte bewirkt sein müssen; ein Anspruch wegen teilweisen Verlustes oder bei gemischten Schäden ist nicht geregelt. Das Modell nimmt eine Schadensart je Anspruch.
* § 414 Abs 3 sagt, nach der Vollendung der Verjährung könnten die Ansprüche „nur aufgerechnet werden“, wenn vorher die Anzeige abgesendet wurde; sind die Voraussetzungen erfüllt, sagt der Text nicht, dass die Aufrechnung zulässig ist (`offen`, die sonstigen Voraussetzungen der Aufrechnung sind nicht geprüft).
* § 414 Abs 4 nimmt den Vorsatz von „diesen Vorschriften“ aus; was an die Stelle tritt (die allgemeine Verjährung nach dem ABGB), sagt der Text nicht: Das Modell sagt dann `offen`.

## Befunde

* **Feste Spesen (`feste_spesen_beispiele`, `frachtanspruch_beispiele`, `sammelladung_ohne_einigung`):** Ein bestimmter Satz der Beförderungskosten oder eine Sammelladung für eigene Rechnung macht den Spediteur zum Frachtführer; Provision gebührt dann nur bei besonderer Vereinbarung (ohne Vereinbarung `nein`, mit Vereinbarung `offen`); bei Sammelladung ohne Einigung gebührt die angemessene Fracht, höchstens die gewöhnliche.
* **Verjährungsbeginn und Ende (`beginn_beispiele`, `verjaehrung_grenzfaelle`, `verjaehrung_wochenende`):** Bei Beschädigung oder Minderung gilt die tatsächliche Ablieferung, bei Verlust oder verspäteter Ablieferung der Tag, an dem sie hätte erfolgen müssen; die Verjährung endet nach zwölf Monaten, beidseitig am Tag des Endes und am Tag danach.
* **Verlängerung und Vorsatz (`dauer_beispiele`, `vorsatz_beispiele`):** Eine vertragliche Verlängerung gilt, eine kürzere Vereinbarung nicht (`offen`); bei Vorsatz des Spediteurs gelten die Vorschriften des § 414 nicht.
* **Aufrechnung (`aufrechnung_beispiele`, `gleichgestellt_beispiele`):** Nach der Vollendung ist die Aufrechnung ausgeschlossen, wenn vorher keine Anzeige abgesendet und kein gleichgestellter Schritt (Beweissicherung, Streitverkündung) gesetzt wurde; ein früherer Schritt genügt.

**Annahmen:**
* Beträge sind ganze Cent; Tage sind Kalendertage; die Schadensart je Anspruch ist eine Tatsache der Eingabe.
* Die Verjährungsdauer ist in Monaten gerechnet (ein Jahr = 12 Monate); die vertragliche Verlängerung ist eine Dauer von mindestens 12 Monaten.
* Der Tag der Absendung der Anzeige, des Antrags auf gerichtliche Beweisaufnahme und der Streitverkündung sind Eingaben; der früheste zählt.

## Nicht modelliert

* Die Haftung des Spediteurs dem Grunde und der Höhe nach (Haftungsbeschränkungen, Frachtrecht) und die Voraussetzungen der Aufrechnung nach dem ABGB.
* Die Hemmung und Unterbrechung der Verjährung durch Klage (ABGB); ein teilweiser Verlust.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 413, 414 UGB, OGH RS0132093 | `feste_spesen_beispiele`, `sammelladung_ohne_einigung`, `verjaehrung_grenzfaelle`, `verjaehrung_wochenende`, `dauer_beispiele`, `vorsatz_beispiele`, `aufrechnung_beispiele`

namespace AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.UGB.OGGesellschafterpflichten (verjaehrungsende)

/-- Die Vereinbarung über die Beförderungskosten. -/
structure Spedition where
  /-- Der mit dem Versender vereinbarte bestimmte Satz der Beförderungskosten in Cent, falls es einen gibt. -/
  bestimmterSatz : Option Nat
  /-- Der Spediteur versendet das Gut zusammen mit den Gütern anderer Versender auf Grund eines für seine Rechnung über eine Sammelladung geschlossenen Frachtvertrags. -/
  sammelladungFuerEigeneRechnung : Bool
  /-- Eine Provision ist besonders vereinbart. -/
  provisionBesondersVereinbart : Bool
  deriving DecidableEq, Repr

/-- § 413 Abs 1 Satz 1 und Abs 2 Satz 1: Der Spediteur hat ausschließlich die Rechte und Pflichten eines Frachtführers, wenn er sich auf einen bestimmten Satz der Beförderungskosten geeinigt hat oder bei Sammelladung für eigene Rechnung (auch ohne Einigung).
    @key 10001702/p413/abs1/satz1, 10001702/p413/abs2/satz1 -/
def festeSpesen (s : Spedition) : Bool := s.bestimmterSatz.isSome || s.sammelladungFuerEigeneRechnung

/-- § 413 Abs 1 Satz 1: Ausschließlich die Rechte und Pflichten eines Frachtführers (`ja`); sonst sagt § 413 nichts (`offen`).
    @key 10001702/p413/abs1/satz1 -/
def nurFrachtfuehrerRechteUndPflichten (s : Spedition) : Wertung := if festeSpesen s then .ja else .offen

/-- § 413 Abs 1 Satz 2: Der Spediteur kann in diesem Falle Provisionen „nur“ verlangen, „wenn“ es besonders vereinbart ist: ohne Vereinbarung `nein`; mit Vereinbarung `offen`, denn die Vereinbarung ist nur eine notwendige, keine hinreichende Bedingung (wie § 390 Abs 2 im Kommissionsrecht); sonst sagt § 413 nichts (`offen`).
    @key 10001702/p413/abs1/satz2 -/
def provisionVerlangbar (s : Spedition) : Wertung :=
  if festeSpesen s then (if s.provisionBesondersVereinbart then .offen else .nein) else .offen

/-- § 413 Abs 2 Satz 2: Bei der Sammelladung ohne Einigung kann der Spediteur eine den Umständen nach angemessene Fracht verlangen, höchstens die für das einzelne Gut gewöhnliche; bei vereinbartem Satz gilt dieser; ohne beides sagt § 413 nichts (`none`).
    @key 10001702/p413/abs2/satz2 -/
def frachtanspruch (s : Spedition) (angemesseneFracht gewoehnlicheFrachtDesEinzelnenGutes : Nat) : Option Nat :=
  match s.bestimmterSatz with
  | some satz => some satz
  | none => if s.sammelladungFuerEigeneRechnung then some (min angemesseneFracht gewoehnlicheFrachtDesEinzelnenGutes) else none

theorem feste_spesen_beispiele :
    festeSpesen ⟨some 500, false, false⟩ = true ∧ festeSpesen ⟨none, true, false⟩ = true ∧ festeSpesen ⟨none, false, false⟩ = false ∧
    nurFrachtfuehrerRechteUndPflichten ⟨some 500, false, false⟩ = .ja ∧ nurFrachtfuehrerRechteUndPflichten ⟨none, false, true⟩ = .offen ∧
    provisionVerlangbar ⟨some 500, false, true⟩ = .offen ∧ provisionVerlangbar ⟨some 500, false, false⟩ = .nein ∧
    provisionVerlangbar ⟨none, true, false⟩ = .nein ∧ provisionVerlangbar ⟨none, false, true⟩ = .offen := by decide

theorem frachtanspruch_beispiele :
    frachtanspruch ⟨some 500, false, false⟩ 400 450 = some 500 ∧ frachtanspruch ⟨none, true, false⟩ 400 450 = some 400 ∧
    frachtanspruch ⟨none, true, false⟩ 450 450 = some 450 ∧ frachtanspruch ⟨none, true, false⟩ 451 450 = some 450 ∧
    frachtanspruch ⟨none, false, false⟩ 400 450 = none := by decide

/-- Bei der Sammelladung ohne Einigung übersteigt die Fracht nie die gewöhnliche Fracht des einzelnen Gutes. -/
theorem sammelladung_ohne_einigung (p : Bool) (a g : Nat) :
    ∀ f, frachtanspruch ⟨none, true, p⟩ a g = some f → f ≤ g := by
  intro f h
  simp only [frachtanspruch, ite_true, Option.some.injEq] at h
  omega

/-- Die Art des Schadens, für den der Anspruch gegen den Spediteur erhoben wird. -/
inductive Schadensart where
  /-- Verlust des Gutes. -/
  | verlust
  /-- Minderung des Gutes. -/
  | minderung
  /-- Beschädigung des Gutes. -/
  | beschaedigung
  /-- Verspätete Ablieferung. -/
  | verspaeteteAblieferung
  deriving DecidableEq, Repr

/-- § 414 Abs 2: Die Verjährung beginnt im Falle der Beschädigung oder Minderung mit dem Ablauf des Tages der Ablieferung, im Falle des Verlustes oder der verspäteten Ablieferung mit dem Ablauf des Tages, an dem die Ablieferung hätte bewirkt sein müssen.
    @key 10001702/p414/abs2 -/
def verjaehrungsbeginn (art : Schadensart) (tagDerAblieferung tagAnDemAblieferungHaetteBewirktSeinMuessen : Datum) : Datum :=
  match art with
  | .beschaedigung => tagDerAblieferung
  | .minderung => tagDerAblieferung
  | .verlust => tagAnDemAblieferungHaetteBewirktSeinMuessen
  | .verspaeteteAblieferung => tagAnDemAblieferungHaetteBewirktSeinMuessen

/-- § 414 Abs 1 Satz 2: Die Verjährungsfrist kann durch Vertrag verlängert werden: Eine vereinbarte Dauer von mindestens zwölf Monaten ist wirksam (`ja`); eine kürzere sagt der Text nicht (`offen`).
    @key 10001702/p414/abs1/satz2 -/
def vereinbarteDauerWirksam (monate : Nat) : Wertung := if 12 ≤ monate then .ja else .offen

/-- § 414 Abs 1 Satz 1 und 2: Die Dauer der Verjährung in Monaten: zwölf (ein Jahr), oder die vereinbarte, wenn sie länger ist; eine kürzere vereinbarte Dauer bleibt ungeregelt (`none`).
    @key 10001702/p414/abs1/satz1 -/
def dauerInMonaten : Option Nat → Option Nat
  | none => some 12
  | some m => if 12 ≤ m then some m else none

/-- § 414 Abs 1 und 2: Das Ende der Verjährung: Beginn nach Abs 2 plus die Dauer, mit dem auf den nächsten Werktag verschobenen Fristende (`Ende`, wie `OGGesellschafterpflichten.verjaehrungsende`; nur der Karfreitag ist `offen`); `none`, wenn die Dauer nicht geregelt ist.
    @key 10001702/p414/abs1/satz1, 10001702/p414/abs2 -/
def endeDerVerjaehrung (art : Schadensart) (ablieferung ablieferungHaetteSeinMuessen : Datum) (vereinbarteMonate : Option Nat) : Option Ende :=
  (dauerInMonaten vereinbarteMonate).map fun m =>
    verjaehrungsende (Datum.plusMonate (verjaehrungsbeginn art ablieferung ablieferungHaetteSeinMuessen) m)

/-- § 414 Abs 1 und 4: Ist der Anspruch am Tag `tag` verjährt? `nein` bis zum Ende, `ja` danach; `offen` bei einem Ende am Karfreitag und bei nicht geregelter Dauer; bei Vorsatz des Spediteurs gelten die Vorschriften des § 414 nicht (`offen`).
    @key 10001702/p414/abs1/satz1, 10001702/p414/abs4 -/
def verjaehrt (art : Schadensart) (ablieferung ablieferungHaetteSeinMuessen : Datum) (vereinbarteMonate : Option Nat) (spediteurHandeltVorsaetzlich : Bool) (tag : Datum) : Wertung :=
  if spediteurHandeltVorsaetzlich then .offen
  else match endeDerVerjaehrung art ablieferung ablieferungHaetteSeinMuessen vereinbarteMonate with
    | none => .offen
    | some e => Wertung.nicht (e.rechtzeitig tag.toTag)

/-- Der frühere von zwei möglichen Tagen. -/
def frueher (a b : Option Datum) : Option Datum :=
  match a, b with
  | none, x => x
  | x, none => x
  | some x, some y => some (if Datum.le x y then x else y)

/-- § 414 Abs 3 Satz 1 und 2: Der maßgebliche Tag vor der Vollendung der Verjährung: der früheste von dem Tag, an dem die Anzeige an den Spediteur abgesendet wurde, dem Tag, an dem gerichtliche Beweisaufnahme zur Sicherung des Beweises beantragt wurde, und dem Tag der Streitverkündung (diese stehen der Anzeige gleich).
    @key 10001702/p414/abs3/satz1, 10001702/p414/abs3/satz2 -/
def massgeblicherTagDerAnzeige (anzeigeAbgesendetAm beweissicherungBeantragtAm streitVerkuendetAm : Option Datum) : Option Datum :=
  frueher anzeigeAbgesendetAm (frueher beweissicherungBeantragtAm streitVerkuendetAm)

/-- § 414 Abs 3: Die Aufrechnung ist ausgeschlossen (`ja`), wenn die Verjährung zum Tag der Aufrechnung vollendet ist und weder die Anzeige abgesendet noch ein gleichgestellter Schritt (Antrag auf Beweisaufnahme, Streitverkündung) vorher gesetzt wurde; sonst ist sie durch § 414 Abs 3 nicht ausgeschlossen (`nein`: die weiteren Voraussetzungen der Aufrechnung sind nicht geprüft). Bei Vorsatz des Spediteurs gilt Abs 3 nicht (Abs 4, `offen`); ist das Ende der Verjährung oder die Verjährung offen, ist das Ergebnis offen oder bestimmt.
    @key 10001702/p414/abs3/satz1, 10001702/p414/abs3/satz2, 10001702/p414/abs4 -/
def aufrechnungAusgeschlossen (e : Ende) (spediteurHandeltVorsaetzlich : Bool) (aufrechnungstag : Datum) (anzeigeTag : Option Datum) : Wertung :=
  if spediteurHandeltVorsaetzlich then .offen
  else
    Wertung.und (Wertung.nicht (e.rechtzeitig aufrechnungstag.toTag))
      (match anzeigeTag with
        | none => .ja
        | some a => Wertung.nicht (e.rechtzeitig a.toTag))

/-- Beispiel: Beschädigung, Ablieferung am Donnerstag, 18. 3. 2027 (Ende 18. 3. 2028, ein Samstag); der Verlust hätte am 1. 4. 2027 geliefert sein müssen. -/
theorem beginn_beispiele :
    verjaehrungsbeginn .beschaedigung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ = ⟨2027, 3, 18⟩ ∧ verjaehrungsbeginn .minderung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ = ⟨2027, 3, 18⟩ ∧
    verjaehrungsbeginn .verlust ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ ∧
    verjaehrungsbeginn .verspaeteteAblieferung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Grenzfälle (§ 414 Abs 1 und 2, beidseitig): Beschädigung, Ablieferung am Montag, 15. 3. 2027, Ende am Mittwoch, 15. 3. 2028: am Vortag und am Ende nicht verjährt, am Tag danach verjährt; beim Verlust beginnt es erst am Tag, an dem die Ablieferung hätte erfolgen müssen (Ende am Samstag, 1. 4. 2028, rückt auf Montag, 3. 4.: bis dahin nicht verjährt, am 4. 4. verjährt). -/
theorem verjaehrung_grenzfaelle :
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 14⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 15⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 16⟩ = .ja ∧
    verjaehrt .verlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 16⟩ = .nein ∧
    verjaehrt .verlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 4, 1⟩ = .nein ∧
    verjaehrt .verlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 4, 3⟩ = .nein ∧
    verjaehrt .verlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 4, 4⟩ = .ja := by decide +kernel

/-- Fristende am Samstag, 18. 3. 2028 (Beginn Donnerstag, 18. 3. 2027): Die Frist endet am Montag, 20. 3.; bis dahin nicht verjährt, ab Dienstag verjährt. -/
theorem verjaehrung_wochenende :
    verjaehrt .beschaedigung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 18⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 19⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 20⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 18⟩ ⟨2027, 4, 1⟩ none false ⟨2028, 3, 21⟩ = .ja := by decide +kernel

theorem dauer_beispiele :
    dauerInMonaten none = some 12 ∧ dauerInMonaten (some 12) = some 12 ∧ dauerInMonaten (some 24) = some 24 ∧ dauerInMonaten (some 11) = none ∧
    vereinbarteDauerWirksam 11 = .offen ∧ vereinbarteDauerWirksam 12 = .ja ∧ vereinbarteDauerWirksam 13 = .ja ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 24) false ⟨2028, 3, 16⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 24) false ⟨2029, 3, 15⟩ = .nein ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 24) false ⟨2029, 3, 16⟩ = .ja ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 11) false ⟨2028, 3, 16⟩ = .offen := by decide +kernel

theorem vorsatz_beispiele :
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none true ⟨2028, 3, 16⟩ = .offen ∧
    verjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none true ⟨2027, 3, 16⟩ = .offen ∧
    aufrechnungAusgeschlossen (.am (Datum.toTag ⟨2028, 3, 15⟩)) true ⟨2028, 3, 16⟩ none = .offen := by decide +kernel

/-- Der Beispielfall der Aufrechnung: Ende der Verjährung am Mittwoch, 15. 3. 2028. -/
def beispielEnde : Ende := .am (Datum.toTag ⟨2028, 3, 15⟩)

/-- Grenzfälle (§ 414 Abs 3, beidseitig): Aufrechnung am Ende selbst noch nicht ausgeschlossen, am Tag danach ausgeschlossen, wenn nicht vorher angezeigt wurde; Anzeige am letzten Tag genügt, am Tag danach nicht mehr. -/
theorem aufrechnung_beispiele :
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 15⟩ none = .nein ∧
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 16⟩ none = .ja ∧
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 16⟩ (some ⟨2028, 3, 15⟩) = .nein ∧
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 16⟩ (some ⟨2028, 3, 16⟩) = .ja ∧
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 16⟩ (some ⟨2027, 5, 1⟩) = .nein := by decide +kernel

theorem gleichgestellt_beispiele :
    massgeblicherTagDerAnzeige none none none = none ∧ massgeblicherTagDerAnzeige (some ⟨2027, 5, 1⟩) none none = some ⟨2027, 5, 1⟩ ∧
    massgeblicherTagDerAnzeige none (some ⟨2027, 6, 1⟩) none = some ⟨2027, 6, 1⟩ ∧ massgeblicherTagDerAnzeige none none (some ⟨2027, 7, 1⟩) = some ⟨2027, 7, 1⟩ ∧
    massgeblicherTagDerAnzeige (some ⟨2027, 5, 1⟩) (some ⟨2027, 4, 1⟩) (some ⟨2027, 7, 1⟩) = some ⟨2027, 4, 1⟩ ∧
    massgeblicherTagDerAnzeige (some ⟨2027, 5, 1⟩) (some ⟨2027, 5, 1⟩) none = some ⟨2027, 5, 1⟩ ∧
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 16⟩ (massgeblicherTagDerAnzeige none none (some ⟨2028, 1, 10⟩)) = .nein ∧
    aufrechnungAusgeschlossen beispielEnde false ⟨2028, 3, 16⟩ (massgeblicherTagDerAnzeige none none none) = .ja := by decide +kernel

end AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung
