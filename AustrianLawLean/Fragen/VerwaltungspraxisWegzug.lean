import AustrianLawLean.EStG.WegzugBetrieb

/-!
# Fragen: Verwaltungspraxis: Wegzug eines Betriebs

Beispielfragen an `EStG/WegzugBetrieb` (Raten bei Überführung ins Ausland nach § 6 Z 6 lit c EStG). Fundstelle: EStR 2000, Rz 2518b (abgerufen 13. 12. 2026).
Jede Frage nennt zuerst, worauf die Antwort beruht: auf dem Gesetz, auf einer Richtlinie oder auf beidem. Eine Richtlinie (hier die EStR 2000
aus der BMF-Findok) ist ein Auslegungsbehelf der Verwaltung und bindet Gerichte nicht; die Antworten halten „nach dem Gesetz“ und „nach der Richtlinie“
getrennt (`Grundlagen.Richtlinie.Beurteilung`). Wo das Gesetz schweigt oder die Richtlinie den Fall nicht regelt, sagt die Antwort das („nicht geregelt“,
„offen“), und es wird nichts ergänzt. Quelle der Richtlinie: Bundesministerium für Finanzen, Findok (EStR 2000, Fassung 24 ab 21. 4. 2026; Register
`quellen/richtlinien/bmf-findok.json`). Die Antworten gelten im Modell (siehe Dateikopf des Moduls), mit den dort genannten Lesarten und Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: zwei Fragen zu Raten bei Überführung ins Ausland (EStR 2000, Findok; Auslegungsbehelf, bindet Gerichte nicht) | `frage_raten_an_verbundenen`, `frage_raten_innerhalb_betrieb`

namespace AustrianLawLean.Fragen.VerwaltungspraxisWegzug

/-! ## Wegzug des Betriebs: Raten nach § 6 Z 6 lit c EStG -/

open EStG.WegzugBetrieb in
/-- **Frage:** *Grundlage: Gesetz (§ 6 Z 6 lit c EStG), die Richtlinie sagt dasselbe.* Ich führe als Einzelunternehmer ein
Wirtschaftsgut meines inländischen Betriebes an eine Kapitalgesellschaft in einem anderen EU-Staat über, an der ich zu mehr als 25 %
beteiligt bin. Kann ich die Abgabenschuld auf Antrag in Raten entrichten?
**Antwort:** Nein, auch nicht mit Antrag. Die Überführung an einen anderen Rechtsträger mit Verbindung nach lit a löst den Tatbestand
aus, aber lit c gibt Raten nur bei der Überführung „innerhalb eines Betriebes desselben Steuerpflichtigen“ und der Verlegung von
Betrieben oder Betriebsstätten. Die EStR 2000 (Rz 2518b, Fassung ab 21. 4. 2026) beschränken die Ratenzahlung auf Überführungen innerhalb
eines einheitlichen Betriebes desselben Steuerpflichtigen: Gesetz und Richtlinie sagen dasselbe. Das gilt im Modell für jeden Zielstaat
und mit oder ohne Antrag. Eine Entscheidung eines Gerichts dazu fand sich nicht. -/
theorem frage_raten_an_verbundenen :
    tatbestand (.ueberfuehrtAnVerbundenen .euEwr) = true ∧
    (∀ (z : Zielstaat) (antrag : Bool), ratenMoeglich (.ueberfuehrtAnVerbundenen z) antrag = false) ∧
    (∀ (z : Zielstaat) (antrag : Bool),
        (beurteileRaten (.ueberfuehrtAnVerbundenen z) antrag).nachGesetz = .ausgeschlossen ∧
        (beurteileRaten (.ueberfuehrtAnVerbundenen z) antrag).nachRichtlinie = some .ausgeschlossen ∧
        (beurteileRaten (.ueberfuehrtAnVerbundenen z) antrag).verhaeltnis = .deckt) := by
  refine ⟨rfl, fun z antrag => ?_, fun z antrag => rz_2518b_deckt_verbundenen z antrag⟩
  cases z <;> cases antrag <;> rfl

open EStG.WegzugBetrieb in
/-- **Frage:** *Grundlage: Gesetz; zur Richtlinie sagt das Modell nichts, die Randzahl regelt diese Fälle nicht.* Ich überführe ein
Wirtschaftsgut innerhalb meines Betriebes in eine Betriebsstätte in einem anderen EU-Staat und beantrage Raten. Geht das? Und wenn die
Betriebsstätte in einem Drittstaat liegt?
**Antwort:** Nach dem Gesetz in den EU/EWR-Staat auf Antrag ja (§ 6 Z 6 lit c erster Teilstrich EStG), ohne Antrag und in einen
Drittstaat nein. Was die EStR 2000 dazu sagen, bildet das Modell nicht ab: Rz 2518b (Fassung ab 21. 4. 2026) sagt nichts zu
EU/EWR-Staat, Antrag oder Drittstaat, die Beurteilung nach der Richtlinie bleibt leer und das Verhältnis offen, nicht „deckt“. Dass die
Richtlinie dasselbe sagt wie das Gesetz, lässt sich daraus nicht schließen. -/
theorem frage_raten_innerhalb_betrieb :
    (beurteileRaten (.ueberfuehrt .euEwr) true).nachGesetz = .moeglich ∧
    (beurteileRaten (.ueberfuehrt .euEwr) false).nachGesetz = .ausgeschlossen ∧
    (beurteileRaten (.ueberfuehrt .drittstaat) true).nachGesetz = .ausgeschlossen ∧
    (beurteileRaten (.ueberfuehrt .euEwr) true).nachRichtlinie = none ∧
    (beurteileRaten (.ueberfuehrt .euEwr) true).verhaeltnis = .offen ∧
    (beurteileRaten (.ueberfuehrt .drittstaat) true).nachRichtlinie = none ∧
    (beurteileRaten (.ueberfuehrt .drittstaat) true).verhaeltnis = .offen := by
  decide

end AustrianLawLean.Fragen.VerwaltungspraxisWegzug
