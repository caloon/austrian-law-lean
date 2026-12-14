import AustrianLawLean.HOG.Anspruch
import AustrianLawLean.HOG.Rente

/-!
# Fragen: Heimopferrente

Beispielfragen an die Module zum HOG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heimopfer

/-! ## Heimopferrente -/

open HOG.Anspruch in
/-- **Frage:** Ich war 1975 als Kind in einem Heim und habe dort Gewalt erlitten. Die Heimstelle hat mir
    eine Entschädigung gezahlt. Ich habe inzwischen das Regelpensionsalter erreicht. Habe ich Anspruch auf
    die monatliche Heimopferrente?
    **Antwort:** Ja, dem Grunde nach: die Gewalt liegt im Zeitraum, das Heim ist eine erfasste Einrichtung, die
    Entschädigung ist erhalten und das Regelpensionsalter ist erreicht (§ 1 Abs 1 HOG). Wann die Zahlung beginnt,
    regelt § 5 Abs 1 HOG; das Modell prüft nur den Anspruch dem Grunde nach. -/
theorem frage_heim_entschaedigung_regelpension :
    anspruchDemGrunde (fall 19750301 .heim .regelpensionsalter true false) = true := by
  decide

open HOG.Anspruch in
/-- **Frage:** Dasselbe Heim, dieselbe Gewalt, aber ich arbeite noch und beziehe keine Pension. Bekomme ich
    die Rente trotzdem, wenn ich nachweisen kann, dass ich Opfer war?
    **Antwort:** Nein. Der Nachweis der Gewalt (§ 1 Abs 2) ersetzt die Entschädigung, nicht die Pension: wer
    im Erwerbsleben steht, bekommt die Rente nicht, auch nicht über Abs 2 oder Abs 4 (OGH RS0143764). -/
theorem frage_heim_nachweis_erwerbstaetig :
    anspruchDemGrunde (fall 19750301 .heim .keine false true) = false ∧
    anspruchDemGrunde (fall 19750301 .klinikAlsKind .keine false true) = false := by
  decide

open HOG.Anspruch in
/-- **Frage:** Die Gewalt in dem Kinderheim war im März 2003. Habe ich Anspruch, auch wenn ich schon Pension
    beziehe und keine Entschädigung bekommen habe?
    **Antwort:** Nein, der Zeitraum endet am 31. Dezember 1999 (§ 1 Abs 1 und Abs 2 HOG). -/
theorem frage_heim_nach_1999 :
    anspruchDemGrunde (fall 20030301 .heim .eigenpension false true) = false := by
  decide

end AustrianLawLean.Fragen.Heimopfer
