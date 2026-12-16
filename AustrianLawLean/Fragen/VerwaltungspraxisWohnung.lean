import AustrianLawLean.EStG.GeerbteWohnung

/-!
# Fragen: Verwaltungspraxis: geerbte Wohnung

Beispielfragen an `EStG/GeerbteWohnung` (Hauptwohnsitzbefreiung nach § 30 Abs 2 Z 1 EStG beim Verkauf einer geerbten Wohnung, Gesetz in zwei Lesarten neben der Richtlinie). Fundstellen: EStR 2000, Rz 6639, 6642, 6644 (abgerufen 13. 12. 2026) und Rz 6643 (abgerufen 14. 12. 2026).
Jede Frage nennt zuerst, worauf die Antwort beruht: auf dem Gesetz, auf einer Richtlinie oder auf beidem. Eine Richtlinie (hier die EStR 2000
aus der BMF-Findok) ist ein Auslegungsbehelf der Verwaltung und bindet Gerichte nicht; die Antworten halten „nach dem Gesetz“ und „nach der Richtlinie“
getrennt (`Grundlagen.Richtlinie.Beurteilung`). Wo das Gesetz schweigt oder die Richtlinie den Fall nicht regelt, sagt die Antwort das („nicht geregelt“,
„offen“), und es wird nichts ergänzt. Quelle der Richtlinie: Bundesministerium für Finanzen, Findok (EStR 2000, Fassung 24 ab 21. 4. 2026; Register
`quellen/richtlinien/bmf-findok.json`). Die Antworten gelten im Modell (siehe Dateikopf des Moduls), mit den dort genannten Lesarten und Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: vier Fragen zur geerbten Wohnung, nach Gesetz und nach Richtlinie (EStR 2000, Findok; Auslegungsbehelf, bindet Gerichte nicht) | `frage_geerbt_36_monate`, `frage_geerbt_besitzzeit_erblasserin`, `frage_geerbt_zeit_vor_erwerb`, `frage_geerbt_ohne_aufgabe`

namespace AustrianLawLean.Fragen.VerwaltungspraxisWohnung

/-! ## Geerbte Wohnung: Hauptwohnsitzbefreiung nach Gesetz und nach Richtlinie -/

open EStG.GeerbteWohnung in
/-- **Frage:** *Grundlage: Gesetz (in beiden Lesarten des Modells) und Richtlinie (Auslegungsbehelf, bindet Gerichte nicht), mit
verschiedenem Ergebnis.* Ich habe die Eigentumswohnung meiner Mutter geerbt, bin gleich eingezogen, habe dort 36 Monate durchgehend
meinen Hauptwohnsitz gehabt, gebe ihn auf und verkaufe die Wohnung am 1. Juni 2023. Ist die Veräußerung von der Besteuerung
ausgenommen (§ 30 Abs 2 Z 1 EStG)?
**Antwort:** Nach dem Gesetz ja, nach der Richtlinie nein. Beide Lesarten des Modells (A: die Besitzzeit der Erblasserin zählt, B: nur
der Hauptwohnsitz des Erben zählt) nehmen die Veräußerung nach lit a aus: Die Wohnung war mindestens zwei Jahre durchgehend
Hauptwohnsitz, und der Hauptwohnsitz wird aufgegeben. Die EStR 2000 (Rz 6639 und 6644, Fassung ab 21. 4. 2026) lassen lit a beim
unentgeltlichen Erwerb nie zu, und lit b verlangt fünf Jahre Hauptwohnsitz, hier sind es drei: Die Richtlinie ist enger als das Gesetz.
Welche Lesart des Gesetzes zutrifft, ist nicht entschieden (keine Entscheidung von VwGH oder BFG gefunden). Die Richtlinie bindet
kein Gericht. -/
theorem frage_geerbt_36_monate :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 36,
                             erbeLaengsterIn10Jahren := 36, aufgegeben := true }
    beurteile .nurErbe s = .befreit .litA ∧ beurteile .erblasserZaehlt s = .befreit .litA ∧
    nachRichtlinie s = some .nichtBefreit ∧
    (beurteileMitPraxis .nurErbe s).verhaeltnis = .enger ∧
    (beurteileMitPraxis .erblasserZaehlt s).verhaeltnis = .enger := by
  decide

open EStG.GeerbteWohnung in
/-- **Frage:** *Grundlage: Gesetz (zwei Lesarten, nicht entschieden) und Richtlinie.* Wie vorige Frage, Veräußerung nach dem
31. März 2012: Ändert es etwas, wie lange meine Mutter die Wohnung vor ihrem Tod besessen hat?
**Antwort:** Das hängt von der Lesart des Gesetzes ab. Nach Lesart B und nach der Richtlinie ändert die Besitzzeit der Erblasserin
nichts: Für jede Besitzzeit bleibt das Ergebnis gleich (Rz 6644: Das Hauptwohnsitzerfordernis muss „vom Veräußerer selbst erfüllt
worden sein“). Nach Lesart A (§ 30 Abs 1 Satz 3 EStG: Anschaffungszeitpunkt des Rechtsvorgängers) kann sie entscheiden: Bei 12 Monaten
eigener Wohnzeit und 240 Monaten Besitz der Erblasserin befreit A nach lit a, B und die Richtlinie befreien nicht. Eine Entscheidung
darüber, welche Lesart gilt, fand sich nicht. -/
theorem frage_geerbt_besitzzeit_erblasserin :
    (∀ (s : Sachverhalt) (n : Nat), altesRecht s.veraeusserung = false →
        beurteile .nurErbe { s with erblasserBesitzMonate := n } = beurteile .nurErbe s) ∧
    (∀ (s : Sachverhalt) (n : Nat), nachRichtlinie { s with erblasserBesitzMonate := n } = nachRichtlinie s) ∧
    (let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                              erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                              erbeLaengsterIn10Jahren := 12, aufgegeben := true }
     beurteile .erblasserZaehlt s = .befreit .litA ∧ beurteile .nurErbe s = .nichtBefreit ∧
       nachRichtlinie s = some .nichtBefreit) := by
  refine ⟨fun s n h => ?_, fun s n => rfl, ?_⟩
  · simp only [beurteile, zuHauptwohnsitz, h, Bool.false_eq_true, ↓reduceIte]
    rfl
  · decide

open EStG.GeerbteWohnung in
/-- **Frage:** *Grundlage: Gesetz (in beiden Lesarten des Modells) und Richtlinie, mit gleichem Ergebnis.* Ich habe die
Eigentumswohnung meiner Eltern geerbt, bin aber schon lange ausgezogen, habe in den letzten zehn Jahren vor der Veräußerung also nicht
mehr dort gewohnt, und verkaufe sie am 1. Juni 2023 (Hauptwohnsitz aufgegeben). Ist die Veräußerung ausgenommen? Und wie ist es, wenn
ich in diesen zehn Jahren mindestens fünf Jahre durchgehend dort meinen Hauptwohnsitz hatte (etwa als Kind), auch vor dem Erbfall
(§ 30 Abs 2 Z 1 lit b EStG)?
**Antwort:** Ohne die fünf Jahre nein, mit den fünf Jahren ja (lit b). Das Gesetz (beide Lesarten) und die EStR 2000 (Rz 6642 und
6644, Fassung ab 21. 4. 2026: Zeiten vor dem Erwerb zählen für den zweiten Tatbestand mit; Beispiel in Rz 6644) kommen in beiden
Fällen zum selben Ergebnis. Das Modell nimmt die Dauer des Hauptwohnsitzes als gegeben an (längster durchgehender Zeitraum in den letzten
zehn Jahren). -/
theorem frage_geerbt_zeit_vor_erwerb :
    let k : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := false, erbeMonateSeitErbfall := 0,
                             erbeLaengsterIn10Jahren := 0, aufgegeben := true }
    let k5 : Sachverhalt := { k with erbeLaengsterIn10Jahren := 60 }
    beurteile .nurErbe k = .nichtBefreit ∧ beurteile .erblasserZaehlt k = .nichtBefreit ∧
    nachRichtlinie k = some .nichtBefreit ∧ (beurteileMitPraxis .nurErbe k).verhaeltnis = .deckt ∧
    beurteile .nurErbe k5 = .befreit .litB ∧ beurteile .erblasserZaehlt k5 = .befreit .litB ∧
    nachRichtlinie k5 = some (.befreit .litB) ∧ (beurteileMitPraxis .nurErbe k5).verhaeltnis = .deckt := by
  decide

open EStG.GeerbteWohnung in
/-- **Frage:** *Grundlage: Gesetz (jede Lesart) und Richtlinie, mit gleichem Ergebnis.* Ich habe die Wohnung geerbt, wohne seit sechs
Jahren dort mit Hauptwohnsitz und verkaufe sie am 1. Juni 2023, ziehe aber nicht aus: Der Hauptwohnsitz wird nicht aufgegeben. Ist die
Veräußerung nach § 30 Abs 2 Z 1 EStG ausgenommen?
**Antwort:** Nein. Lit a und lit b verlangen beide, dass „der Hauptwohnsitz aufgegeben wird“; ohne Aufgabe gibt es nach dem Gesetz in
jeder Lesart keine Befreiung, und die EStR 2000 (Rz 6643, Fassung ab 21. 4. 2026) sagen dasselbe: Der Hauptwohnsitz muss mit der
Veräußerung oder grundsätzlich spätestens ein Jahr danach aufgegeben werden. Das Modell kennt nur den Wahrheitswert „rechtzeitig
aufgegeben“; ob die Frist im Einzelfall ausreicht, ist Eingabe. -/
theorem frage_geerbt_ohne_aufgabe :
    (∀ (l : Lesart) (s : Sachverhalt), altesRecht s.veraeusserung = false → s.aufgegeben = false →
        beurteile l s = .nichtBefreit ∧ nachRichtlinie s = some .nichtBefreit ∧
        (beurteileMitPraxis l s).verhaeltnis = .deckt) ∧
    (let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                              erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 72,
                              erbeLaengsterIn10Jahren := 72, aufgegeben := false }
     beurteile .nurErbe s = .nichtBefreit ∧ beurteile .erblasserZaehlt s = .nichtBefreit ∧
       nachRichtlinie s = some .nichtBefreit) := by
  refine ⟨fun l s h ha => ?_, ?_⟩
  · exact ⟨neues_recht_verlangt_aufgabe l s h ha, (richtlinie_ohne_aufgabe_nicht_befreit l s h ha).1,
      (richtlinie_ohne_aufgabe_nicht_befreit l s h ha).2⟩
  · decide

end AustrianLawLean.Fragen.VerwaltungspraxisWohnung
