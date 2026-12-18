import AustrianLawLean.FSVG.BeitragAllaussagen

/-!
# Fragen: Pensionsversicherungsbeitrag nach dem FSVG ab 2027

Beispielfragen an `FSVG.BeitragAllaussagen` (§ 8 FSVG ab 1. Jänner 2027 mit § 27 Abs 6 GSVG). Beträge in Cent; jeder Beitragsteil ist auf Cent abgerundet
(Lesart von `FSVG.Beitrag`, der Normtext regelt die Rundung nicht). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FsvgBeitragAllaussagen

open AustrianLawLean.FSVG.Beitrag AustrianLawLean.FSVG.BeitragAllaussagen

/-- **Frage:** Eine Ärztin bezieht nach dem Regelpensionsalter ihre Alterspension und arbeitet daneben weiter (angenommen: ein Fall des § 27 Abs 6 GSVG) und hat 8 085,00 Euro Beitragsgrundlage im Monat. Liegt
    die Summe der drei Teile (Versicherte, Pensionsversicherung, Bund) nach dem FSVG ab 2027 um mehr als zwei Cent unter dem abgerundeten Gesamtbeitrag von 22,8 %, weil
    jeder Teil für sich abgerundet wird?
    **Antwort:** Nein, im Modell. Auf 8 085,00 Euro ergeben die drei Teile 1 843,37 Euro, der Gesamtbeitrag 1 843,38 Euro (das Beispiel); für jede Beitragsgrundlage fehlen höchstens zwei Cent
    (`dreiteilung_hoechstens_zwei_cent`), mehr als der Gesamtbeitrag kommt nie heraus (`dreiteilung_nie_mehr`). -/
theorem frage_abrundung :
    (∀ bgl, beitrag bgl pvGesamt ≤
      (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + (teile2027 false true bgl).bund + 2) ∧
    beitrag GSVG.Beitragsgrundlage.hbgMonat2026 pvGesamt = 184338 ∧
    (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).versicherte +
      (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).pensionsversicherung +
      (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).bund = 184337 :=
  ⟨dreiteilung_hoechstens_zwei_cent, by decide, by decide⟩

/-- **Frage:** Zahlt eine nach dem FSVG pflichtversicherte Person in den Fällen des § 27 Abs 6 GSVG ab 2027 auf jede Beitragsgrundlage mindestens 0,83 Prozentpunkte
    (abgerundet) mehr selbst als eine nach dem GSVG versicherte Person?
    **Antwort:** Ja, im Modell. Das Beispiel bei 4 000,00 Euro zeigt 33,20 Euro mehr; für jede Beitragsgrundlage `bgl` ist der Mehrbetrag mindestens `bgl · 83 / 10000` und höchstens ein Cent mehr als dieser Wert
    (`abs6_abstand_person`); im Beispiel 440,40 gegenüber 407,20 Euro. -/
theorem frage_mehrbetrag :
    (∀ bgl, bgl * 83 / 10000 ≤ (teile2027 false true bgl).versicherte - (GSVG.Beitrag.pvPerson2027 true bgl).selbst) ∧
    (teile2027 false true 400000).versicherte - (GSVG.Beitrag.pvPerson2027 true 400000).selbst = 3320 :=
  ⟨fun bgl => (abs6_abstand_person bgl).1, by decide⟩

/-- **Frage:** Ändert sich der Beitrag, den der Bund trägt, wenn die Person in den Fällen des § 27 Abs 6 GSVG ab 2027 nur 11,01 % selbst zahlt?
    **Antwort:** Nein, im Modell. Der Anteil des Bundes (2,8 %) ist für jede Beitragsgrundlage derselbe (`abs6_bund_unveraendert`; Lesart: die Maßgabe in § 8 Satz 4 FSVG
    betrifft nur den Anteil der Person, zum Bund sagt der Wortlaut nichts); das Beispiel zeigt es bei 4 000,00 Euro. Im Pflegefall nach § 33 Abs 9 GSVG trägt der Bund im Modell den ganzen
    Beitrag, ob die Fälle des § 27 Abs 6 GSVG vorliegen oder nicht, für jede Beitragsgrundlage (`pflege_abs6_unerheblich`; Lesart: der Pflegefall geht vor, der Wortlaut sagt zum
    Zusammentreffen nichts). Beide Sätze entfalten `teile2027`, die Frage zeigt also die Lesarten, keinen Rechtssatz. -/
theorem frage_bund :
    (∀ bgl, (teile2027 false true bgl).bund = (teile2027 false false bgl).bund) ∧
    (∀ bgl, teile2027 true true bgl = teile2027 true false bgl) ∧
    (teile2027 false true 400000).bund = (teile2027 false false 400000).bund :=
  ⟨fun bgl => abs6_bund_unveraendert bgl, fun bgl => pflege_abs6_unerheblich bgl, by decide⟩

end AustrianLawLean.Fragen.FsvgBeitragAllaussagen
