import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zuzugsbegünstigung für Wissenschaft, Forschung, Kunst und Sport (§ 103 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 103 (`NOR40223551`).

§ 103 sieht zwei Begünstigungen für Personen vor, deren Zuzug aus dem Ausland im öffentlichen Interesse liegt: Beseitigung steuerlicher Mehrbelastungen (Abs 1, Ermessen) und einen Freibetrag von 30 % der Einkünfte aus
wissenschaftlicher Tätigkeit für fünf Jahre (Abs 1a). Abs 2 sperrt beides für Personen, die erst vor kurzem aus Österreich weggezogen sind. Die Berücksichtigung des Freibetrags bei der Lohnverrechnung steht in `EStG.Veranlagung`
(Z 8: Freibetrag nach § 103 Abs 1a berücksichtigt).

Zitate:
* **§ 103 EStG 1988:**
  * § 103 Abs 1 Satz 1: „Bei Personen, deren Zuzug aus dem Ausland der Förderung von Wissenschaft, Forschung, Kunst oder Sport dient und aus diesem Grunde im öffentlichen Interesse gelegen ist, kann das Finanzamt Österreich für die Dauer des im öffentlichen Interesse gelegenen Wirkens dieser Personen steuerliche Mehrbelastungen bei nicht unter § 98 fallenden Einkünften beseitigen, die durch die Begründung eines inländischen Wohnsitzes eintreten.“
  * § 103 Abs 1 Satz 2: „Dabei kann auch die für eine Begünstigung in Betracht kommende Besteuerungsgrundlage oder die darauf entfallende Steuer mit einem Pauschbetrag festgesetzt werden.“
  * § 103 Abs 1a Satz 1: „Bei Personen, deren Zuzug aus dem Ausland der Förderung von Wissenschaft oder Forschung dient und aus diesem Grunde im öffentlichen Interesse gelegen ist, kann das Finanzamt Österreich, unabhängig von der Gewährung einer Begünstigung gemäß Abs. 1 aufgrund des Zuzugs für einen Zeitraum von fünf Jahren ab dem Zeitpunkt des Zuzugs einen Freibetrag in Höhe von 30% der zum Tarif besteuerten Einkünfte aus wissenschaftlicher Tätigkeit festsetzen.“
  * § 103 Abs 1a Satz 2: „Wird der Freibetrag gewährt, können daneben keine weiteren Betriebsausgaben, Werbungskosten oder außergewöhnliche Belastungen, die im Zusammenhang mit dem Zuzug stehen, geltend gemacht werden.“
  * § 103 Abs 2 Satz 1: „Abs. 1 ist auf Personen, die den Mittelpunkt ihrer Lebensinteressen aus Österreich wegverlegt haben, nur dann anzuwenden, wenn zwischen diesem Wegzug und dem Zuzug mehr als zehn Jahre verstrichen sind.“
  * § 103 Abs 2 Satz 2: „Für Abs. 1a ist eine Frist von fünf Jahren maßgeblich.“
  * § 103 Abs 3 Satz 1: „Der Bundesminister für Finanzen wird ermächtigt, das Verfahren betreffend die Erteilung der Zuzugsbegünstigung im Sinne des Abs. 1 und des Abs. 1a mit Verordnung zu regeln.“
  * § 103 Abs 3 Satz 2: „Dabei ist auch näher zu bestimmen, unter welchen Voraussetzungen der Zuzug aus dem Ausland der Förderung von Wissenschaft, Forschung, Kunst oder Sport dient und aus diesem Grunde im öffentlichen Interesse gelegen ist.“
  * § 103 Abs 3 Satz 3: „Ebenso kann die Verordnung den sachlichen Umfang und die Dauer von Zuzugsbegünstigungen im Sinne des Abs. 1 regeln.“
  * § 103 Abs 3 Satz 4: „In dieser Verordnung kann festgelegt werden, dass die Beseitigung der steuerlichen Mehrbelastung im Sinne des Abs. 1 in Form der Anwendung eines Durchschnittssteuersatzes, der sich aus der tatsächlichen Steuerbelastung vor dem Zuzug ergibt, erfolgt.“
  * § 103 Abs 3 Satz 5: „Dieser Steuersatz darf 15% nicht unterschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 103 (0 Treffer; 0 Treffer heißt nur: unter der Norm „EStG 1988 §103“ ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gelesen).

**Wortlautfragen:**
* Jahrestag (einheitliche Regel im Paket EStG 5): Weil der Text hier mit „vor Ablauf“, „mehr als“, „Frist von“ oder „nach dem Beginn“ formuliert und die Richtung am Jahrestag nicht eindeutig ist, ist der Jahrestag `offen`; Fristen mit „binnen“, „innerhalb“, „bis“ oder „mindestens“ enden dagegen am Jahrestag (Lesart nach § 108 Abs 2 BAO, nicht gelesen) und geben ein sicheres Ergebnis (siehe `ZinsenLizenzgebuehren`).
* Abs 1 sagt „kann das Finanzamt Österreich … beseitigen“: Die Beseitigung der Mehrbelastung steht im Ermessen. Das Modell gibt nur an, ob die Voraussetzungen erfüllt sind (`voraussetzungenAbs1`), nicht, ob das Finanzamt sie gewährt.
* Abs 1a: „für einen Zeitraum von fünf Jahren ab dem Zeitpunkt des Zuzugs“. Ob der Tag des Zuzugs mitzählt und der Jahrestag nach fünf Jahren noch im Zeitraum liegt, sagt der Text nicht. Das Modell nennt den Jahrestag
  `offen` (`zeitraumAbs1a`), die Tage davor `ja`, die danach `nein`.
* Abs 2: „mehr als zehn Jahre verstrichen“ (Abs 1: der Zuzug liegt nach dem zehnten Jahrestag, `sperreErfuellt`) bzw. eine Frist von fünf Jahren (Abs 1a, „Frist von fünf Jahren maßgeblich“). Für Abs 1a sagt der Text nicht „mehr als“: Am fünften Jahrestag des Wegzugs ist das Ergebnis `offen`
  (`sperreAbs1aErfuellt`).
* Abs 1a Satz 1: Welche Einkünfte „aus wissenschaftlicher Tätigkeit“ sind und ob sie „zum Tarif besteuert“ werden, ist Eingabe (die Summe der betroffenen Einkünfte).

## Befunde

* **Die Sperre betrifft nur Wegverlegte (`sperre_nur_fuer_wegverlegte`):** Wer nie den Mittelpunkt der Lebensinteressen aus Österreich wegverlegt hat, hat keine Sperre; für Wegverlegte gilt genau „mehr als zehn“ bzw. „mehr als fünf“ Jahre.
* **Der Freibetrag beträgt 30 % der Einkünfte, ohne Obergrenze im Text (`freibetrag_dreissig_prozent`).**
* **Mit dem Freibetrag sind weitere Abzüge im Zusammenhang mit dem Zuzug ausgeschlossen (`weitere_abzuege_ausgeschlossen`).**

**Annahmen:**
* Beträge in Cent. Der Freibetrag wird auf ganze Cent abgerundet (der Text sagt dazu nichts). Der Satz der Verordnung nach Abs 3 ist in Promille angegeben (15 % sind 150).
* Ob der Zuzug der Förderung dient und im öffentlichen Interesse liegt, ist eine Wertung (`Wertung`), die erst die Verordnung nach Abs 3 näher bestimmt; die Verordnung ist hier nicht gelesen.

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 43 Mutanten, 43 gültig, 42 getötet, 1 überlebt (0 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine. Der eine Überlebende vertauscht die Argumente von `Wertung.und` in `voraussetzungenAbs1`; `Wertung.und` ist kommutativ, der Mutant ist äquivalent.

## Nicht modelliert

* @nicht-modelliert p103/abs1/satz2: Ermessen: Das Finanzamt „kann“ die Besteuerungsgrundlage oder die Steuer mit einem Pauschbetrag festsetzen; der Text nennt keine Höhe, Frist oder Voraussetzung
* @nicht-modelliert p103/abs3/satz1: Verordnungsermächtigung für das Verfahren der Erteilung der Zuzugsbegünstigung
* @nicht-modelliert p103/abs3/satz2: Verordnungsermächtigung: nähere Bestimmung, wann der Zuzug der Förderung dient und im öffentlichen Interesse liegt
* @nicht-modelliert p103/abs3/satz3: Verordnungsermächtigung: sachlicher Umfang und Dauer der Zuzugsbegünstigungen nach Abs 1
* @nicht-modelliert p103/abs3/satz4: Die Verordnung „kann“ einen Durchschnittssteuersatz vorsehen (Ermächtigung); die Untergrenze steht in Satz 5 und ist modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 103 EStG 1988 | `freibetrag_dreissig_prozent`, `zeitraum_grenzen`, `weitere_abzuege_ausgeschlossen`

namespace AustrianLawLean.EStG.Zuzugsbeguenstigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Abs 2: Sperre nach dem Wegzug -/

/-- § 103 Abs 2 Satz 1: Für Personen, die den Mittelpunkt ihrer Lebensinteressen aus Österreich wegverlegt haben, ist Abs 1 nur anzuwenden, wenn zwischen Wegzug und Zuzug **mehr als** zehn Jahre verstrichen sind (der Zuzug liegt nach dem zehnten Jahrestag des Wegzugs). Wer nicht weggezogen war, ist von der Sperre nicht betroffen.
    @key p103/abs2/satz1 -/
def sperreErfuellt (wegverlegt : Bool) (wegzug zuzug : Datum) : Bool :=
  !wegverlegt || (wegzug.plusJahre 10).lt zuzug

/-- § 103 Abs 2 Satz 2: Für Abs 1a ist eine Frist von fünf Jahren maßgeblich. Der Text sagt hier nicht „mehr als“: Liegt der Zuzug nach dem fünften Jahrestag des Wegzugs, ist die Frist abgelaufen (`ja`); am Jahrestag selbst ist offen, ob sie es ist; davor `nein`.
    Wer nicht weggezogen war, ist von der Sperre nicht betroffen (`ja`).
    @key p103/abs2/satz2 -/
def sperreAbs1aErfuellt (wegverlegt : Bool) (wegzug zuzug : Datum) : Wertung :=
  if !wegverlegt then .ja
  else if (wegzug.plusJahre 5).lt zuzug then .ja
  else if zuzug = wegzug.plusJahre 5 then .offen
  else .nein

/-- **Satz (Sperre nur für Wegverlegte):** Wer nie weggezogen war, ist nicht gesperrt; für Wegverlegte genügt genau zehn Jahre nicht (Wegzug 1. Jänner 2010, Zuzug 1. Jänner 2020), zehn Jahre und ein Tag genügen; für Abs 1a sind fünf Jahre und ein Tag `ja`, genau fünf Jahre `offen`, weniger `nein`. -/
theorem sperre_nur_fuer_wegverlegte :
    sperreErfuellt false ⟨2019, 1, 1⟩ ⟨2020, 1, 1⟩ = true ∧
    sperreErfuellt true ⟨2010, 1, 1⟩ ⟨2020, 1, 1⟩ = false ∧ sperreErfuellt true ⟨2010, 1, 1⟩ ⟨2020, 1, 2⟩ = true ∧
    sperreAbs1aErfuellt false ⟨2019, 1, 1⟩ ⟨2020, 1, 1⟩ = .ja ∧
    sperreAbs1aErfuellt true ⟨2015, 3, 1⟩ ⟨2020, 3, 1⟩ = .offen ∧ sperreAbs1aErfuellt true ⟨2015, 3, 1⟩ ⟨2020, 3, 2⟩ = .ja ∧
    sperreAbs1aErfuellt true ⟨2016, 3, 1⟩ ⟨2020, 3, 1⟩ = .nein := by decide +kernel

/-! ## Abs 1: Beseitigung steuerlicher Mehrbelastungen -/

/-- § 103 Abs 1 Satz 1: Die Voraussetzungen der Beseitigung der Mehrbelastung: Der Zuzug dient der Förderung von Wissenschaft, Forschung, Kunst oder Sport und liegt aus diesem Grund im öffentlichen Interesse (Wertung), und die Sperre nach Abs 2
    (zehn Jahre) steht nicht entgegen. Ob das Finanzamt die Mehrbelastung beseitigt („kann“), regelt der Text als Ermessen; das Ergebnis sagt nur, ob die Voraussetzungen erfüllt sind. Feststehend schlägt offen: Eine feststehende Sperre ergibt „nein“, auch wenn die Förderung offen ist.
    @key p103/abs1/satz1 -/
def voraussetzungenAbs1 (dientFoerderungImOeffentlichenInteresse : Wertung) (sperreAbgelaufen : Bool) : Wertung :=
  Wertung.und dientFoerderungImOeffentlichenInteresse (Wertung.ofBool sperreAbgelaufen)

/-- **Satz (feststehend schlägt offen):** Mit abgelaufener Sperre entscheidet die Wertung; eine bestehende Sperre ergibt „nein“, auch bei offener Förderung. -/
theorem voraussetzungen_abs1 :
    voraussetzungenAbs1 .ja true = .ja ∧ voraussetzungenAbs1 .offen true = .offen ∧ voraussetzungenAbs1 .nein true = .nein ∧
    voraussetzungenAbs1 .ja false = .nein ∧ voraussetzungenAbs1 .offen false = .nein := by decide

/-! ## Abs 1a: Freibetrag für wissenschaftliche Einkünfte -/

/-- § 103 Abs 1a Satz 1: Der Freibetrag beträgt 30 % der zum Tarif besteuerten Einkünfte aus wissenschaftlicher Tätigkeit (auf Cent abgerundet, Annahme).
    @key p103/abs1a/satz1 -/
def freibetrag (einkuenfteAusWissenschaft : Nat) : Nat := einkuenfteAusWissenschaft * 30 / 100

/-- Ob `heute` in den fünf Jahren ab dem Zuzug liegt: `ja` vor dem fünften Jahrestag, `offen` am Jahrestag, `nein` danach und vor dem Zuzug (siehe Wortlautfragen).
    @key p103/abs1a/satz1 -/
def zeitraumAbs1a (zuzug heute : Datum) : Wertung :=
  if heute.lt zuzug then .nein
  else if heute.lt (zuzug.plusJahre 5) then .ja
  else if heute = zuzug.plusJahre 5 then .offen
  else .nein

/-- § 103 Abs 1a Satz 2: Wird der Freibetrag gewährt, können daneben keine weiteren Betriebsausgaben, Werbungskosten oder außergewöhnlichen Belastungen im Zusammenhang mit dem Zuzug geltend gemacht werden.
    Sonst sagt der Satz nichts (`none`).
    @key p103/abs1a/satz2 -/
def weitereAbzuege (freibetragGewaehrt imZusammenhangMitZuzug : Bool) : Option Bool :=
  if freibetragGewaehrt && imZusammenhangMitZuzug then some false else none

/-- **Satz (30 Prozent):** 100 000 Euro wissenschaftliche Einkünfte: 30 000 Euro Freibetrag; 0,03 Euro: 0 Cent (abgerundet); der Freibetrag ist nie größer als die Einkünfte. -/
theorem freibetrag_dreissig_prozent :
    freibetrag 10000000 = 3000000 ∧ freibetrag 3 = 0 ∧ freibetrag 4 = 1 ∧ (∀ e : Nat, freibetrag e ≤ e) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro e
  unfold freibetrag
  omega

/-- **Satz (der Fünfjahreszeitraum):** Zuzug am 1. März 2026: der Tag des Zuzugs und der Tag vor dem Jahrestag zählen (`ja`), der fünfte Jahrestag (1. März 2031) ist offen, der Tag danach nicht mehr; ein Tag vor dem Zuzug auch nicht. -/
theorem zeitraum_grenzen :
    zeitraumAbs1a ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ zeitraumAbs1a ⟨2026, 3, 1⟩ ⟨2031, 2, 28⟩ = .ja ∧
    zeitraumAbs1a ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = .offen ∧ zeitraumAbs1a ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = .nein ∧
    zeitraumAbs1a ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein := by decide +kernel

/-- **Satz (kein weiterer Abzug):** Mit Freibetrag und Zusammenhang mit dem Zuzug sind weitere Abzüge ausgeschlossen; sonst sagt Satz 2 nichts. -/
theorem weitere_abzuege_ausgeschlossen :
    weitereAbzuege true true = some false ∧ weitereAbzuege true false = none ∧ weitereAbzuege false true = none ∧
    weitereAbzuege false false = none := by decide

/-! ## Abs 3: Untergrenze des Durchschnittssteuersatzes -/

/-- § 103 Abs 3 Satz 5: Der Durchschnittssteuersatz der Verordnung darf 15 % nicht unterschreiten (Satz in Promille: 15 % sind 150).
    @key p103/abs3/satz5 -/
def durchschnittssteuersatzZulaessig (satzPromille : Nat) : Bool := 150 ≤ satzPromille

/-- **Satz (Grenzfall 15 Prozent):** 15,0 % sind zulässig, 14,9 % nicht. -/
theorem satz_untergrenze :
    durchschnittssteuersatzZulaessig 150 = true ∧ durchschnittssteuersatzZulaessig 149 = false ∧ durchschnittssteuersatzZulaessig 275 = true := by decide

end AustrianLawLean.EStG.Zuzugsbeguenstigung
