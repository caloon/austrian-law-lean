import AustrianLawLean.BauRG.Erloeschen
import AustrianLawLean.BauRG.Wert

/-!
# Fragen: Baurecht

Beispielfragen an die Module zum Baurechtsgesetz (`BauRG/Bestellung.lean`, `BauRG/Erloeschen.lean`, `BauRG/Wert.lean`).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Baurecht

/-! ## Baurecht für ein Eigenheim -/

open BauRG.Bestellung in
/-- **Frage:** Ich will auf einem fremden Grundstück ab dem 1. März 2027 ein Haus bauen und bekomme dafür ein Baurecht auf
    acht Jahre. Geht das?
    **Antwort:** Nein, nach § 3 Abs 1 BauRG kann das Baurecht nicht auf weniger als zehn Jahre bestellt werden; mit Ende am
    1. März 2037 (zehn Jahre) wäre es zulässig, ebenso mit Ende am 1. März 2127 (hundert Jahre), mit Ende am 2. März 2127 nicht
    mehr (im Modell: das Baurecht erlischt mit Beginn des Endtages). -/
theorem frage_dauer :
    dauerZulaessig ⟨2027, 3, 1⟩ ⟨2035, 3, 1⟩ = false ∧ dauerZulaessig ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ = true ∧
    dauerZulaessig ⟨2027, 3, 1⟩ ⟨2127, 3, 1⟩ = true ∧ dauerZulaessig ⟨2027, 3, 1⟩ ⟨2127, 3, 2⟩ = false := by decide

open BauRG.Bestellung in
/-- **Frage:** Der Bauzins in unserem Baurechtsvertrag soll jedes Jahr mit dem Wert von Grund und Boden steigen. Ist das
    erlaubt? Und wenn er an einen Verbraucherpreisindex gebunden ist?
    **Antwort:** Nein, nach § 3 Abs 2 BauRG darf das Ausmaß des Bauzinses nicht durch die Bezugnahme auf den Wert von Grund
    und Boden bestimmt werden; Ja, eine Wertsicherung nach einem Index ist zulässig, wenn Ausmaß und Fälligkeit bestimmt
    sind. -/
theorem frage_bauzins_wertsicherung :
    bauzinsZulaessig (some ⟨true, true, .wertGrundstueck⟩) = false ∧
    bauzinsZulaessig (some ⟨true, true, .sonstige⟩) = true := by decide

open BauRG.Bestellung in
/-- **Frage:** Im Vertrag steht, dass der Grundeigentümer das Baurecht beenden kann, wenn ich den Bauzins ein Jahr lang nicht
    zahle. Gilt das?
    **Antwort:** Nach § 4 Abs 2 BauRG kann das Erlöschen wegen Verzugs nur für den Fall vereinbart werden, dass der
    Bauzins für wenigstens zwei aufeinanderfolgende Jahre rückständig bleibt (im Modell: in vollen Jahren gezählt); eine
    Klausel mit einem Jahr entspricht dem nicht. Welche Folge das für den Vertrag hat, entscheidet das Modell nicht. -/
theorem frage_verzug :
    verfallZulaessig (some 1) = false ∧ verfallZulaessig (some 2) = true := by decide

/-! ## Ende des Baurechts und Wert -/

open BauRG.Erloeschen in
/-- **Frage:** Das Baurecht ist abgelaufen, das Haus hat einen Bauwert von 240 000 €, im Vertrag steht nichts über eine
    Entschädigung. Was bekomme ich?
    **Antwort:** Mangels anderer Vereinbarung ein Viertel des vorhandenen Bauwertes (§ 9 Abs 2 BauRG), also 60 000 €; das
    Haus fällt an den Grundeigentümer (§ 9 Abs 1, nicht modelliert). Steht eine andere Entschädigung im Vertrag, geht sie vor (modelliert am Beispiel null). -/
theorem frage_entschaedigung :
    entschaedigung none 24000000 = 6000000 ∧ entschaedigung (some 0) 24000000 = 0 := by decide

open BauRG.Wert in
/-- **Frage:** Die Liegenschaft ist ohne Baurecht 300 000 € wert und das Baurecht läuft noch 60 Jahre. Wie viel davon wird
    für die Gebührenbemessung dem Baurecht, wie viel dem Grundstück zugerechnet?
    **Antwort:** Nach § 16 BauRG sind es so viele Hundertstel des Gesamtwerts, wie die Restdauer Jahre hat: 60 Hundertstel,
    also 180 000 € für das Baurecht und 120 000 € für das Grundstück, soweit nicht das bedungene Entgelt die Grundlage der
    Gebührenbemessung bildet (§ 16 Satz 1, nicht modelliert). Ob und wie diese Wertregel heute noch eine Gebühr bemisst, sagt
    das Modell nicht; für die Grunderwerbsteuer bewertete der VwGH den Bauzins nach dem Bewertungsgesetz (siehe
    `BauRG/Wert.lean`). -/
theorem frage_wert :
    wertBaurecht 30000000 720 = 18000000 ∧ wertGrundstueck 30000000 720 = 12000000 := by decide

end AustrianLawLean.Fragen.Baurecht
