import AustrianLawLean.EStG.Wertpapiere

/-!
# Fragen: Verwaltungspraxis: Wertpapiere im Depot

Beispielfragen an `EStG/Wertpapiere` (Teilverkauf gleicher Wertpapiere aus Alt- und Neubestand). Fundstelle: EStR 2000, Rz 6103e (abgerufen 13. 12. 2026).
Jede Frage nennt zuerst, worauf die Antwort beruht: auf dem Gesetz, auf einer Richtlinie oder auf beidem. Eine Richtlinie (hier die EStR 2000
aus der BMF-Findok) ist ein Auslegungsbehelf der Verwaltung und bindet Gerichte nicht; die Antworten halten „nach dem Gesetz“ und „nach der Richtlinie“
getrennt (`Grundlagen.Richtlinie.Beurteilung`). Wo das Gesetz schweigt oder die Richtlinie den Fall nicht regelt, sagt die Antwort das („nicht geregelt“,
„offen“), und es wird nichts ergänzt. Quelle der Richtlinie: Bundesministerium für Finanzen, Findok (EStR 2000, Fassung 24 ab 21. 4. 2026; Register
`quellen/richtlinien/bmf-findok.json`). Die Antworten gelten im Modell (siehe Dateikopf des Moduls), mit den dort genannten Lesarten und Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: zwei Fragen zum Teilverkauf aus Alt- und Neubestand (EStR 2000, Findok; Auslegungsbehelf, bindet Gerichte nicht) | `frage_teilverkauf_ohne_zuordnung`, `frage_teilverkauf_dokumentiert`

namespace AustrianLawLean.Fragen.VerwaltungspraxisWertpapiere

/-! ## Wertpapiere: Teilverkauf aus Alt- und Neubestand -/

open EStG.Wertpapiere in
/-- **Frage:** *Grundlage: Das Gesetz sagt dazu nichts; die Antwort beruht allein auf einer Richtlinie (Auslegungsbehelf, bindet
Gerichte nicht).* Mein Depot enthält 100 Stück derselben Aktie aus dem Altbestand und 100 Stück aus dem Neubestand (Anschaffungskosten
3 000 Euro). Ich verkaufe 100 Stück und ordne nichts zu: Welche Stücke gelten als verkauft, und was geschieht mit den
Anschaffungskosten des Neubestands?
**Antwort:** Das Gesetz regelt die Zuordnung nicht (§ 27 Abs 3 und § 27a Abs 4 Z 3 EStG nennen keine Verkaufsreihenfolge, der
gleitende Durchschnittspreis betrifft nur den Neubestand). Die EStR 2000 (Rz 6103e, Fassung ab 21. 4. 2026) gehen „grundsätzlich“ davon
aus, dass die früher erworbenen Wertpapiere zuerst veräußert werden (FIFO): alle 100 Stück aus dem Altbestand, die Anschaffungskosten
des Neubestands bleiben unberührt. Wird mehr verkauft als der Altbestand hergibt (150 Stück), kommen 100 aus dem Altbestand und 50 aus
dem Neubestand, und von den 3 000 Euro werden 1 500 Euro verbraucht. Die Richtlinie ergänzt das Gesetz, sie deckt keine Regel des
Gesetzes. Eine Entscheidung eines Gerichts dazu fand sich nicht. -/
theorem frage_teilverkauf_ohne_zuordnung :
    let t : Teilverkauf := { alt := 100, neu := 100, verkauft := 100, dokumentiertAlt := none }
    let f : Teilverkauf := { t with verkauft := 150 }
    (beurteileTeilverkauf t).nachGesetz = .ungeregelt ∧ nachRichtlinie t = some (.stueck 100 0) ∧
    (beurteileTeilverkauf t).verhaeltnis = .ergaenzt ∧
    verbrauchteNeukosten ⟨100, 300000⟩ (.stueck 100 0) = some 0 ∧
    nachRichtlinie f = some (.stueck 100 50) ∧ (beurteileTeilverkauf f).verhaeltnis = .ergaenzt ∧
    verbrauchteNeukosten ⟨100, 300000⟩ (.stueck 100 50) = some 150000 := by
  decide

open EStG.Wertpapiere in
/-- **Frage:** *Grundlage: Das Gesetz sagt dazu nichts; die Antwort beruht auf einer Richtlinie, wo diese die Frage regelt, sonst ist
sie offen.* Gleiches Depot (100 Stück Altbestand, 100 Stück Neubestand zu 3 000 Euro Anschaffungskosten), ich verkaufe 100 Stück,
habe den Bestand aber mit dem Depotauszug dokumentiert und ordne alle verkauften Stücke dem Neubestand zu. Gilt meine Zuordnung? Und
wenn ich 150 Stück verkaufe und 150 davon dem Altbestand zuordne?
**Antwort:** Nach der Richtlinie (EStR 2000, Rz 6103e, Fassung ab 21. 4. 2026) kann bei dokumentiertem Bestand „eine Zuordnung durch
den Steuerpflichtigen erfolgen“: Im ersten Fall 0 Stück aus dem Altbestand und 100 aus dem Neubestand, dann werden die gesamten 3 000
Euro Anschaffungskosten des Neubestands verbraucht (bei FIFO wären es null). Das Gesetz sagt weiter nichts. Das Modell
prüft nur, ob die Zuordnung zum Depot passt, nicht, ob die Dokumentation genügt. Der zweite Fall passt nicht zum Depot (der
Altbestand hat nur 100 Stück): Hier sagt die Richtlinie im Modell nichts, die Antwort ist offen, und das Gesetz sagt ebenfalls nichts. -/
theorem frage_teilverkauf_dokumentiert :
    let d : Teilverkauf := { alt := 100, neu := 100, verkauft := 100, dokumentiertAlt := some 0 }
    let z : Teilverkauf := { alt := 100, neu := 100, verkauft := 150, dokumentiertAlt := some 150 }
    nachRichtlinie d = some (.stueck 0 100) ∧ (beurteileTeilverkauf d).verhaeltnis = .ergaenzt ∧
    (beurteileTeilverkauf d).nachGesetz = .ungeregelt ∧
    verbrauchteNeukosten ⟨100, 300000⟩ (.stueck 0 100) = some 300000 ∧
    nachRichtlinie z = none ∧ (beurteileTeilverkauf z).verhaeltnis = .offen ∧
    (beurteileTeilverkauf z).nachGesetz = .ungeregelt := by
  decide

end AustrianLawLean.Fragen.VerwaltungspraxisWertpapiere
