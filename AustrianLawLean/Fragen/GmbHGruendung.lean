import AustrianLawLean.GmbHG.GruendungAllaussagen

/-!
# Fragen: Einzahlung bei der GmbH-Gründung

Beispielfragen an `GmbHG.GruendungAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GmbHGruendung

open GmbHG.Gruendung in
/-- **Frage:** Ich gründe allein eine GmbH und leiste das Stammkapital ganz in bar. Genügen 5 000 Euro Einzahlung auch bei einem Stammkapital von 20 000 Euro, und wo hört das auf?
    **Antwort:** Ja bei genau 20 000 Euro: Verlangt sind mindestens ein Viertel der Bareinlage und insgesamt mindestens 5 000 Euro (§ 10 Abs 1 GmbHG), und ein Viertel von 20 000 Euro sind 5 000 Euro.
    Bei 20 000,01 Euro sind 5 000 Euro zu wenig, das Viertel beträgt 5 000,0025 Euro und ist im Modell auf den Cent aufgerundet (5 000,01 Euro); allgemein gilt das für jede einzige Bareinlage
    ab 20 000 Euro (`einzahlung_einzeln_schwelle`; die zwei letzten Teile des Satzes sind diese Aussage für alle Bareinlagen und Einzahlungen). Darunter, ab dem Mindeststammkapital von 10 000 Euro (§ 6 Abs 1), entscheidet allein die 5 000-Euro-Grenze. Annahme: eine einzige Bareinlage,
    keine Ausnahme nach § 6a Abs 2 bis 4; das Modell prüft keine Obergrenze der Einzahlung. -/
theorem frage_fuenftausend_bis_zwanzigtausend :
    einzahlungOk mindestStammeinlage false [bareinlage 2000000 500000] = true ∧
    einzahlungOk mindestStammeinlage false [bareinlage 2000001 500000] = false ∧
    einzahlungOk mindestStammeinlage false [bareinlage 2000001 500001] = true ∧
    (∀ B x : Nat, mindestStammeinlage ≤ B → B ≤ 2000000 → (einzahlungOk mindestStammeinlage false [bareinlage B x] = true ↔ 500000 ≤ x)) ∧
    (∀ B x : Nat, mindestStammeinlage ≤ B → 2000000 ≤ B → (einzahlungOk mindestStammeinlage false [bareinlage B x] = true ↔ B ≤ 4 * x)) := by
  refine ⟨by decide, by decide, by decide, fun B x hB h => ?_, fun B x hB h => ?_⟩
  · exact (einzahlung_einzeln_schwelle B x hB).1 h
  · exact (einzahlung_einzeln_schwelle B x hB).2 h

open GmbHG.Gruendung in
/-- **Frage:** Wie viele Gesellschafter kann eine GmbH mit 10 000 Euro Stammkapital bei der Gründung höchstens haben?
    **Antwort:** Höchstens 142 (die Zahl wird erreicht: 141 Einlagen zu 70 Euro und eine zu 130 Euro, Beispiel in `GmbHG.GruendungAllaussagen`): Jede Stammeinlage muss mindestens 70 Euro betragen (§ 6 Abs 1 GmbHG), und 143 mal 70 Euro sind 10 010 Euro, 142 mal 70 Euro sind 9 940 Euro; bei mehr Gesellschaftern
    müsste das Stammkapital höher sein (`tauglich_folgerungen`). Annahme: Je Gesellschafter genau eine Einlage (§ 6 Abs 3), ohne gemeinschaftliche Anteile mehrerer Personen (§ 80 GmbHG);
    der Satz zählt die Stammeinlagen eines mängelfreien Vertrags ohne Ausnahme des § 6a Abs 2 bis 4 mit 10 000 Euro Stammkapital. -/
theorem frage_gesellschafter_hoechstzahl :
    mindestStammeinlage * 142 ≤ mindestStammkapital ∧ mindestStammkapital < mindestStammeinlage * 143 ∧
    (∀ v : Vertrag, maengel mindestStammeinlage v = [] → v.ausnahme6a = false →
      stammkapital v.einlagen = mindestStammkapital → v.einlagen.length ≤ 142) := by
  refine ⟨by decide, by decide, fun v h ha hs => ?_⟩
  have := (tauglich_folgerungen mindestStammeinlage v h ha).2.2.2
  simp only [mindestStammeinlage, mindestStammkapital] at this hs
  omega

end AustrianLawLean.Fragen.GmbHGruendung
