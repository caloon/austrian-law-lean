import AustrianLawLean.BSpG.Begriffe
import AustrianLawLean.BSpG.Zinsen
import AustrianLawLean.BSpG.Sicherstellung

/-!
# Fragen: Bausparen

Beispielfragen an die Module `BSpG.Begriffe`, `BSpG.Zinsen` und `BSpG.Sicherstellung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bausparen

/-! ## Bausparen -/

open BSpG.Begriffe in
/-- **Frage:** Ich möchte mit dem Bauspardarlehen eine berufliche Weiterbildung bezahlen. Nennt das Bausparkassengesetz das als
    Zweck?
    **Antwort:** Ja, Ausgaben für die berufliche Weiterbildung sind „Maßnahmen der Bildung“ (§ 1 Abs 4 BSpG); eine weitere
    Bedingung hat das Modell dafür nicht (`bildung_stets_erfasst`). -/
theorem frage_weiterbildung : erfasst ⟨.bildung, .offen⟩ = .ja := by decide

open BSpG.Begriffe in
/-- **Frage:** Ich will mit dem Darlehen eine Urlaubsreise bezahlen. Ist das ein Zweck nach § 1 Abs 3 bis 5 BSpG?
    **Antwort:** Nein, die Urlaubsreise kommt in § 1 Abs 3 bis 5 nicht vor; das Modell wertet das als „nicht erfasst“. Ob eine
    Bausparkasse in ihren Bedingungen anderes vorsieht, ist nicht geprüft. -/
theorem frage_urlaub : erfasst ⟨.sonstiges, .ja⟩ = .nein := by decide

open BSpG.Zinsen in
/-- **Frage:** Als Verbraucher habe ich einen Bausparvertrag. Die Bausparkasse muss den Einlagenzinssatz nach dem im Vertrag
    angeführten Maßstab senken, wenn der Maßstab fällt, muss ihn aber bei steigendem Maßstab nicht erhöhen. Ist die Klausel nach
    § 7 Abs 3 BSpG für mich verbindlich?
    **Antwort:** Nein, ohne verpflichtend vorgesehene Erhöhung ist die Klausel für einen Verbraucher nach § 7 Abs 3 BSpG nicht
    verbindlich, auch wenn der Maßstab sachlich gerechtfertigt und von der Bausparkasse unabhängig ist (das zeigt dieser Fall;
    für jede Klausel ohne verpflichtende Erhöhung gilt es nach `ohne_erhoehung_nein`). -/
theorem frage_nur_senken : abs3 (muster true .ja .ja false .ja) = .nein := by decide

open BSpG.Zinsen in
/-- **Frage:** Die Klausel in meinem Bausparvertrag koppelt den Einlagenzinssatz an einen Maßstab im Vertrag, der sachlich
    gerechtfertigt ist, und sieht bei dessen Änderung eine verpflichtende Erhöhung und Herabsetzung vor. Ob die Änderungen des
    Maßstabes vom Willen der Bausparkasse unabhängig sind, ist nicht entschieden. Ist die Klausel für mich als Verbraucher nach
    § 7 Abs 3 BSpG verbindlich?
    **Antwort:** Offen, das Modell entscheidet die Wertung der Unabhängigkeit nicht; die übrigen Voraussetzungen sind erfüllt. -/
theorem frage_massstab_unabhaengig : abs3 (muster true .ja .offen true .ja) = .offen := by decide

open BSpG.Zinsen in
/-- **Frage:** Die Bausparkasse muss meinen Einlagenzinssatz erhöhen, wenn der vertragliche Maßstab steigt. Fällt er, darf sie ihn senken, muss
    aber nicht. Der Maßstab ist sachlich gerechtfertigt und von ihr unabhängig. Ist die Klausel für mich als Verbraucher nach § 7 Abs 3 BSpG
    verbindlich?
    **Antwort:** Offen. Verlangt Z 2 auch eine verpflichtende Herabsetzung, ist sie nicht verbindlich; genügt die verpflichtende Erhöhung, steht Abs 3
    nicht entgegen. Eine Entscheidung dazu wurde nicht gefunden. -/
theorem frage_herabsetzung_nur_moeglich :
    abs3Lesart .beideVerpflichtend (muster true .ja .ja true .nein) = .nein ∧
    abs3Lesart .erhoehungGenuegt (muster true .ja .ja true .nein) = .ja ∧
    abs3Lesarten (muster true .ja .ja true .nein) = .offen := by decide

open BSpG.Sicherstellung in
/-- **Frage:** Eine Wohnung hat den Verkehrswert 300 000 Euro. Darf die Bausparkasse ein Pfandrecht für ein Darlehen von
    240 000 Euro einverleiben, und für 240 000,01 Euro?
    **Antwort:** Nach der Grenze des § 10 Abs 1 Satz 2 BSpG: Ja für 240 000 Euro (genau 80 vH des Verkehrswertes), Nein für
    240 000,01 Euro, wenn keine vorrangigen Pfandrechte bestehen (sonst `frage_beleihung_vorlast`). Die übrigen Voraussetzungen prüft das
    Modell nicht. -/
theorem frage_beleihung :
    beleihungErlaubt 24000000 30000000 = true ∧ beleihungErlaubt 24000001 30000000 = false := by decide

open BSpG.Sicherstellung in
/-- **Frage:** Auf der Wohnung (Verkehrswert 300 000 Euro) liegt schon ein vorrangiges Pfandrecht über 100 000 Euro. Wie viel darf die Bausparkasse nach
    § 10 Abs 1 Satz 2 BSpG noch gegen ein weiteres Pfandrecht verleihen?
    **Antwort:** 140 000 Euro jedenfalls. Für höhere Beträge bis 240 000 Euro ist es offen, weil das Gesetz nicht ausdrücklich sagt, ob Vorlasten zur
    „Beleihung“ zählen; darüber nein. -/
theorem frage_beleihung_vorlast :
    beleihung 14000000 10000000 30000000 = .ja ∧ beleihung 14000001 10000000 30000000 = .offen ∧
    beleihung 24000000 10000000 30000000 = .offen ∧ beleihung 24000001 10000000 30000000 = .nein := by decide

open BSpG.Sicherstellung in
/-- **Frage:** Eine Bausparkasse erzielt einen Mehrertrag von 1 000 Euro aus der Zwischenveranlagung. Muss sie genau 700 Euro in den Fonds geben?
    **Antwort:** Weniger als 700 Euro genügen nicht, 700 Euro genügen. Ob sie freiwillig mehr zuführen darf, sagt § 8 Abs 4 BSpG nicht ausdrücklich; das bleibt
    offen. -/
theorem frage_zufuehrung :
    zufuehrung 100000 69999 = .nein ∧ zufuehrung 100000 70000 = .ja ∧ zufuehrung 100000 70001 = .offen := by decide

end AustrianLawLean.Fragen.Bausparen
