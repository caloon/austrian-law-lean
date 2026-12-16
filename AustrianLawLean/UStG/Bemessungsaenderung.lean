import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.Grundlagen.Datum

/-!
# Änderung der Bemessungsgrundlage (§ 16 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 16 (`NOR12053215`).

Zitate:
* **§ 16 UStG 1994:**
  * § 16 Abs 1 Satz 1: „Hat sich die Bemessungsgrundlage für einen steuerpflichtigen Umsatz im Sinne des § 1 Abs. 1 Z 1 und 2 geändert, so haben“
  * § 16 Abs 1 Z 1: „der Unternehmer, der diesen Umsatz ausgeführt hat, den dafür geschuldeten Steuerbetrag, und“
  * § 16 Abs 1 Z 2 Satz 1: „der Unternehmer, an den dieser Umsatz ausgeführt worden ist, den dafür in Anspruch genommenen Vorsteuerabzug entsprechend zu berichtigen.“
  * § 16 Abs 1 Z 2 Satz 2: „Die Berichtigungen sind für den Veranlagungszeitraum vorzunehmen, in dem die Änderung des Entgeltes eingetreten ist.“
  * § 16 Abs 2 Satz 1: „Die Berichtigung des Vorsteuerabzuges kann unterbleiben, wenn ein dritter Unternehmer den auf die Minderung des Entgeltes entfallenden Steuerbetrag an das Finanzamt entrichtet; in diesem Fall ist der dritte Unternehmer Schuldner der Steuer.“
  * § 16 Abs 2 Satz 2: „Die Steuer ist für den Veranlagungszeitraum zu entrichten, in dem die Änderung des Entgeltes eingetreten ist.“
  * § 16 Abs 3 Satz 1: „Abs. 1 gilt sinngemäß, wenn“
  * § 16 Abs 3 Z 1 Satz 1: „das Entgelt für eine steuerpflichtige Lieferung oder sonstige Leistung uneinbringlich geworden ist.“
  * § 16 Abs 3 Z 1 Satz 2: „Wird das Entgelt nachträglich vereinnahmt, so sind Steuerbetrag und Vorsteuerabzug erneut zu berichtigen;“
  * § 16 Abs 3 Z 2: „für eine vereinbarte Lieferung oder sonstige Leistung ein Entgelt entrichtet, die Lieferung oder sonstige Leistung jedoch nicht ausgeführt worden ist;“
  * § 16 Abs 3 Z 3: „eine steuerpflichtige Lieferung oder sonstige Leistung rückgängig gemacht worden ist.“
  * § 16 Abs 4 Satz 1: „Ist eine Einfuhrumsatzsteuer, die als Vorsteuer abgezogen worden ist, herabgesetzt, erlassen oder erstattet worden, so hat der Unternehmer den Vorsteuerabzug entsprechend zu berichtigen.“
  * § 16 Abs 4 Satz 2: „Der letzte Satz des Abs. 1 gilt sinngemäß.“
  * § 16 Abs 5: „Werden die Entgelte für unterschiedlich besteuerte Lieferungen oder sonstige Leistungen eines bestimmten Zeitabschnittes gemeinsam geändert (zB Jahresboni, Jahresrückvergütungen), so hat der Unternehmer dem Abnehmer der Lieferungen oder dem Empfänger der sonstigen Leistungen einen Beleg zu erteilen, aus dem zu ersehen ist, wie sich die Änderung der Entgelte auf die unterschiedlich besteuerten Umsätze verteilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Steuersätze liefert `UStG.Steuersatz`; der Vorsteuerabzug selbst steht in `UStG.Vorsteuer`.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §16“, 0 Treffer. Das heißt nur, dass unter dieser Norm im RIS (Justiz)
nichts verzeichnet ist; ob Rechtsprechung die Bestimmung anders zitiert, ist nicht geprüft. VwGH und VfGH nicht abgefragt. Ein Rechtssatz zu Abs 2 steht
im RIS unter der Norm „UStG 1994 §21“ und wurde dort gelesen:
* OGH **RS0064902** (`ECLI:AT:OGH0002:1979:RS0064902`, 5Ob312/79; 5Ob343/87; 6Ob37/01m; 2001-04-26): »Auch durch die Pflicht des Bestellers, die vom Unternehmer in der Rechnung ausgewiesenen Umsatzsteuerbeträge zu tragen, bleibt der Unternehmer Steuerschuldner und wird die Umsatzsteuer im Konkurs des Bestellers zu keiner bevorrechteten Forderung. Für eine analoge Anwendung des § 16 Abs 2 UStG ist kein Raum.« **Anwendung** (nicht im Rechtssatz): Das Modell lässt das Unterbleiben der Vorsteuerberichtigung nur zu, wenn ein dritter Unternehmer den auf die Minderung entfallenden Steuerbetrag an das Finanzamt entrichtet (`berichtigungKannUnterbleiben`); der Rechtssatz stützt diese enge Lesart, den Konkursfall selbst modelliert es nicht.

## Spannungen

Keine belegte Spannung. Offene Wortlautfrage:

**Wortlautfragen:**
* Abs 1 Z 2 Satz 2 und Abs 4 sagen, die Berichtigung sei für den Veranlagungszeitraum vorzunehmen, in dem die Änderung des Entgeltes eingetreten ist; für die Fälle der Uneinbringlichkeit (Abs 3 Z 1) und der nachträglichen Vereinnahmung gilt das nach dem Wort „sinngemäß“ ebenso. Ob „Veranlagungszeitraum“ hier das Kalenderjahr oder das abweichende Wirtschaftsjahr (§ 20) meint, sagt § 16 nicht; das Modell rechnet mit dem Kalenderjahr des Änderungstages (`berichtigungsjahr`).

## Befunde

* **Leistender und Empfänger berichtigen gespiegelt (`berichtigung_vorzeichen`):** Sinkt das Entgelt, sinkt die geschuldete Steuer des Leistenden um denselben Betrag wie der Vorsteuerabzug des Empfängers.
* **Der Zeitpunkt der Änderung entscheidet, nicht der der Leistung (`berichtigungsjahr_unabhaengig_von_leistung`).**
* **Uneinbringlichkeit und nachträgliche Vereinnahmung heben einander auf (`uneinbringlich_dann_vereinnahmt_ausgleich`).**
* **Wird ein vorausgezahltes Entgelt nicht verbraucht (Leistung nicht ausgeführt) oder die Leistung rückgängig gemacht, entfällt die Steuer auf das ganze Entgelt (`rueckgaengig_entfaellt_ganz`).**
* **Einfuhrumsatzsteuer: Die abgezogene Vorsteuer sinkt um die erstattete Einfuhrumsatzsteuer, höchstens auf null (`eust_herabsetzung_hoechstens_null`).**
* **Gemeinsame Entgeltänderung: Ein Beleg ist nur nötig, wenn mehr als eine Besteuerungsart betroffen ist (`beleg_beispiele`).**

**Annahmen:** Beträge in Cent, die Steuer rundet auf volle Cent ab (wie `Steuersatz.steuer`). Eine Änderung rechnet das Modell als Unterschied der Steuer auf das neue und das alte Entgelt (positiv: höhere Steuer bzw. höherer Vorsteuerabzug). Wie der Unternehmer die Berichtigung in der Voranmeldung darstellt, ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 20 Mutanten, 19 gültig, 19 getötet, 0 überlebt, 1 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `berichtigungsjahr_unabhaengig_von_leistung` (Unerheblichkeitssatz: der Leistungstag kommt in der Definition nicht vor).
* Definitionen ohne gültigen Mutanten: `berichtigungsjahr` (das Werkzeug erzeugt keinen gültigen Mutanten).

## Nicht modelliert

* @nicht-modelliert p16/abs2/satz2: Zeitraum der Entrichtung der Steuer durch den dritten Unternehmer (gleicher Veranlagungszeitraum wie die Entgeltänderung): Verfahrensrecht ohne eigenen Rechenschritt; Zeitraum wie in `berichtigungsjahr`.
* @nicht-modelliert p16/abs4/satz2: Verweis auf den letzten Satz des Abs 1 (Veranlagungszeitraum der Berichtigung): sinngemäß wie `berichtigungsjahr`, im Modell ohne eigene Definition.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 UStG 1994, OGH RS0064902 | `berichtigungsjahr_unabhaengig_von_leistung`, `uneinbringlich_dann_vereinnahmt_ausgleich`, `rueckgaengig_entfaellt_ganz`, `eust_herabsetzung_hoechstens_null`

namespace AustrianLawLean.UStG.Bemessungsaenderung

open AustrianLawLean.UStG.Steuersatz AustrianLawLean.Grundlagen

/-- Änderung der Steuer in Cent (positiv: höher, negativ: niedriger), wenn das Entgelt von `alt` auf `neu` wechselt. -/
def steueraenderung (s : Satz) (alt neu : Nat) : Int := (steuer s neu : Int) - (steuer s alt : Int)

/-- § 16 Abs 1 Z 1: Der Unternehmer, der den Umsatz ausgeführt hat, berichtigt den dafür geschuldeten Steuerbetrag.
    @key p16/abs1/satz1, p16/abs1/z1 -/
def berichtigungLeistender (s : Satz) (alt neu : Nat) : Int := steueraenderung s alt neu

/-- § 16 Abs 1 Z 2 Satz 1: Der Unternehmer, an den der Umsatz ausgeführt worden ist, berichtigt den dafür in Anspruch genommenen
    Vorsteuerabzug entsprechend.
    @key p16/abs1/z2/satz1 -/
def berichtigungEmpfaenger (s : Satz) (alt neu : Nat) : Int := steueraenderung s alt neu

/-- **Satz (Vorzeichen):** Sinkt das Entgelt, sinken Steuerschuld des Leistenden und abziehbare Vorsteuer des Empfängers (Änderung höchstens null); steigt es, steigen beide (mindestens null).
    Beide Berichtigungen sind nach dem Wortlaut („entsprechend“) dieselbe Rechnung. -/
theorem berichtigung_vorzeichen (s : Satz) (alt neu : Nat) :
    (neu ≤ alt → berichtigungLeistender s alt neu ≤ 0 ∧ berichtigungEmpfaenger s alt neu ≤ 0) ∧
    (alt ≤ neu → 0 ≤ berichtigungLeistender s alt neu ∧ 0 ≤ berichtigungEmpfaenger s alt neu) := by
  unfold berichtigungLeistender berichtigungEmpfaenger steueraenderung steuer
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have : neu * s.promille / 1000 ≤ alt * s.promille / 1000 :=
      Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
    omega
  · have : alt * s.promille / 1000 ≤ neu * s.promille / 1000 :=
      Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
    omega

/-- § 16 Abs 1 Z 2 Satz 2: Die Berichtigungen sind für den Veranlagungszeitraum vorzunehmen, in dem die Änderung des Entgeltes eingetreten ist
    (Kalenderjahr des Änderungstages; der Tag der Leistung bleibt außer Betracht).
    @key p16/abs1/z2/satz2 -/
def berichtigungsjahr (_leistung aenderung : Datum) : Nat := aenderung.jahr

/-- **Satz:** Der Zeitpunkt der Leistung ändert das Berichtigungsjahr nicht. -/
theorem berichtigungsjahr_unabhaengig_von_leistung (l l' a : Datum) : berichtigungsjahr l a = berichtigungsjahr l' a := rfl

/-- § 16 Abs 2 Satz 1: Die Berichtigung des Vorsteuerabzuges kann unterbleiben, wenn ein dritter **Unternehmer** den auf die Minderung des Entgeltes
    entfallenden Steuerbetrag an das Finanzamt entrichtet; dieser ist dann Schuldner der Steuer. Beide Voraussetzungen müssen vorliegen; ob das Finanzamt die Berichtigung
    tatsächlich unterlässt, regelt der Text nicht (`kann`).
    @key p16/abs2/satz1 -/
def berichtigungKannUnterbleiben (dritterIstUnternehmer entrichtetAufMinderungEntfallendenBetrag : Bool) : Bool :=
  dritterIstUnternehmer && entrichtetAufMinderungEntfallendenBetrag

/-- Anlass einer Berichtigung (Abs 1 und Abs 3). -/
inductive Anlass where
  /-- Abs 1: Änderung des Entgeltes auf den neuen Betrag -/
  | aenderung (neu : Nat)
  /-- Abs 3 Z 1 Satz 1: Das Entgelt ist in Höhe des Betrages uneinbringlich geworden. -/
  | uneinbringlich (betrag : Nat)
  /-- Abs 3 Z 1 Satz 2: Das Entgelt wird nachträglich in Höhe des Betrages vereinnahmt. -/
  | nachtraeglichVereinnahmt (betrag : Nat)
  /-- Abs 3 Z 2: Ein Entgelt wurde entrichtet, die Leistung jedoch nicht ausgeführt. -/
  | nichtAusgefuehrt
  /-- Abs 3 Z 3: Die Leistung wurde rückgängig gemacht. -/
  | rueckgaengig
  deriving DecidableEq, Repr

/-- Das Entgelt nach dem Anlass, ausgehend vom geltenden Entgelt `alt`. -/
def entgeltNach (alt : Nat) : Anlass → Nat
  | .aenderung neu => neu
  | .uneinbringlich b => alt - b
  | .nachtraeglichVereinnahmt b => alt + b
  | .nichtAusgefuehrt => 0
  | .rueckgaengig => 0

/-- § 16 Abs 3: Abs 1 gilt sinngemäß bei Uneinbringlichkeit (mit erneuter Berichtigung bei nachträglicher Vereinnahmung), bei Entrichtung
    eines Entgeltes ohne Ausführung der Leistung und bei Rückgängigmachung: Berichtigung der Steuer (und des Vorsteuerabzugs) in Cent.
    @key p16/abs3 -/
def berichtigung (s : Satz) (alt : Nat) (a : Anlass) : Int := steueraenderung s alt (entgeltNach alt a)

/-- **Satz:** Wird ein uneinbringlich gewordenes Entgelt nachträglich vereinnahmt, hebt die erneute Berichtigung die erste auf. -/
theorem uneinbringlich_dann_vereinnahmt_ausgleich (s : Satz) (alt b : Nat) (h : b ≤ alt) :
    berichtigung s alt (.uneinbringlich b) + berichtigung s (alt - b) (.nachtraeglichVereinnahmt b) = 0 := by
  unfold berichtigung steueraenderung
  simp only [entgeltNach]
  have : alt - b + b = alt := by omega
  rw [this]
  omega

/-- **Satz:** Bei Rückgängigmachung entfällt die Steuer auf das ganze bisherige Entgelt. -/
theorem rueckgaengig_entfaellt_ganz (s : Satz) (alt : Nat) :
    berichtigung s alt .rueckgaengig = -(steuer s alt : Int) ∧ berichtigung s alt .nichtAusgefuehrt = -(steuer s alt : Int) := by
  unfold berichtigung entgeltNach steueraenderung steuer
  simp

/-- § 16 Abs 4 Satz 1: Ist eine als Vorsteuer abgezogene Einfuhrumsatzsteuer herabgesetzt, erlassen oder erstattet worden, ist der Vorsteuerabzug
    entsprechend zu berichtigen: der verbleibende Vorsteuerabzug in Cent.
    @key p16/abs4/satz1 -/
def vorsteuerNachEinfuhrumsatzsteuerAenderung (abgezogen herabgesetzt : Nat) : Nat := abgezogen - herabgesetzt

/-- **Satz:** Die Berichtigung kann den Vorsteuerabzug höchstens auf null senken. -/
theorem eust_herabsetzung_hoechstens_null (a h : Nat) :
    vorsteuerNachEinfuhrumsatzsteuerAenderung a h ≤ a ∧ vorsteuerNachEinfuhrumsatzsteuerAenderung a a = 0 := by
  unfold vorsteuerNachEinfuhrumsatzsteuerAenderung
  omega

/-- § 16 Abs 5: Werden die Entgelte für unterschiedlich besteuerte Lieferungen oder sonstige Leistungen eines Zeitabschnittes gemeinsam geändert
    (zB Jahresboni), ist dem Abnehmer ein Beleg zu erteilen, aus dem zu ersehen ist, wie sich die Änderung auf die unterschiedlich besteuerten Umsätze
    verteilt: erforderlich, wenn gemeinsam geändert wird und mindestens zwei Besteuerungsarten betroffen sind.
    @key p16/abs5 -/
def belegErforderlich (gemeinsamGeaendert : Bool) (zahlBesteuerungsarten : Nat) : Bool :=
  gemeinsamGeaendert && decide (2 ≤ zahlBesteuerungsarten)

/-- Nicht-Leerheit: Entgeltsenkung von 1 000 Euro auf 800 Euro bei 20 % (Steuer 200 Euro auf 160 Euro), Uneinbringlichkeit von 120 Euro, Beleg. -/
theorem berichtigung_beispiele :
    berichtigungLeistender .normal 100000 80000 = -4000 ∧ berichtigungEmpfaenger .normal 100000 80000 = -4000 ∧
    berichtigung .normal 100000 (.aenderung 120000) = 4000 ∧ berichtigung .normal 100000 (.uneinbringlich 12000) = -2400 ∧
    berichtigung .normal 100000 (.nachtraeglichVereinnahmt 12000) = 2400 ∧ berichtigung .normal 100000 .rueckgaengig = -20000 ∧
    berichtigungsjahr ⟨2025, 3, 1⟩ ⟨2026, 1, 15⟩ = 2026 ∧ berichtigungKannUnterbleiben true true = true ∧ berichtigungKannUnterbleiben true false = false ∧ berichtigungKannUnterbleiben false true = false ∧
    vorsteuerNachEinfuhrumsatzsteuerAenderung 5000 2000 = 3000 ∧ vorsteuerNachEinfuhrumsatzsteuerAenderung 2000 5000 = 0 := by decide

/-- Nicht-Leerheit für den Beleg: nur bei gemeinsamer Änderung und mindestens zwei Besteuerungsarten. -/
theorem beleg_beispiele :
    belegErforderlich true 2 = true ∧ belegErforderlich true 1 = false ∧ belegErforderlich false 3 = false := by decide

end AustrianLawLean.UStG.Bemessungsaenderung
