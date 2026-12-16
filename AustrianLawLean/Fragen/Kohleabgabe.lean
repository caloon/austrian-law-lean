import AustrianLawLean.KohleAbgG.AbgabeAllaussagen

/-!
# Fragen: Kohleabgabe (Abgabe je Menge, 50-Euro-Grenze)

Beispielfragen an `KohleAbgG.AbgabeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung vom
7. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: KohleAbgG: drei Fragen (900 kg im Monat, Rundung bei Aufteilung, Jahr knapp unter der Grenze) | `frage_neunhundert_kilo`, `frage_rundung_aufteilung`, `frage_jahr_knapp_unter_grenze`

namespace AustrianLawLean.Fragen.Kohleabgabe

open Energieabgaben.Gemeinsam
open KohleAbgG.Abgabe
open KohleAbgG.AbgabeAllaussagen

/-- **Frage:** Ich liefere oder verbrauche als Abgabenschuldner nach § 4 (im Fall des § 1 Abs 1 Z 1 der Lieferer, im Fall der Z 2 derjenige, der die Kohle verbraucht) im Monat insgesamt nur 900 kg Kohle. Muss die Abgabe dafür entrichtet werden?
    **Antwort:** Nein, nach der Lesart je Kalendermonat (`KohleAbgG.Abgabe`, Annahme 4; offen, falls der Jahresausgleich ihn erfasst): 900 kg sind 45 Euro, und Beträge
    unter 50 Euro sind nicht zu entrichten (§ 6 Abs 1 Satz 2 KohleAbgG). Ab 1 000 kg im Monat ist der volle Betrag zu entrichten. Maßgeblich ist die Menge des Schuldners insgesamt im Kalendermonat (§ 6 Abs 1: „die im Kalendermonat gelieferte oder verbrauchte Menge“), nicht die Menge, die ein einzelner Empfänger bekommt (der Empfänger einer Lieferung ist nicht Abgabenschuldner, § 4 Abs 1; die Haftung des inländischen Empfängers bei einem ausländischen Lieferer, § 4 Abs 2, bleibt unberührt): Liefert ein Lieferer einem Haushalt 900 kg und anderen Abnehmern (nicht Kohlehändlern zur Weiterlieferung, § 1 Abs 1 Z 1) im selben Monat 5 000 kg, ist die Abgabe für alle 5 900 kg zu entrichten (295 Euro). Ob der
    Jahresausgleich (§ 6 Abs 2) den Betrag wieder erfasst, sagt der Wortlaut nicht (offen). -/
theorem frage_neunhundert_kilo :
    inCentGerundet (abgabe 900) = 4500 ∧ zuEntrichten (inCentGerundet (abgabe 900)) = 0 ∧
    zuEntrichten (inCentGerundet (abgabe 1000)) = 5000 ∧ zuEntrichten (inCentGerundet (abgabe (900 + 5000))) = 29500 := by
  decide

/-- **Frage:** Kommt es bei der Kohleabgabe wegen der Rundung auf Cent darauf an, wie die Menge auf Lieferungen verteilt ist?
    **Antwort:** Nein, für die Rundung: 0,05 Euro je kg sind genau 5 Cent je kg; die Abgabe ist für jede Menge `5 * kg` Cent (`abgabe_cent`), und für beliebige
    Teilmengen ist die Summe gleich (`abgabe_add`). Das heißt nicht, dass die Verteilung auf Monate egal wäre: Wegen der 50-Euro-Grenze kann das Entrichtete davon abhängen
    (`zuEntrichten_superadditiv`, Lesart je Kalendermonat). -/
theorem frage_rundung_aufteilung (a b : Nat) :
    inCentGerundet (abgabe (a + b)) = inCentGerundet (abgabe a) + inCentGerundet (abgabe b) := (abgabe_add a b).2

/-- **Frage:** Als Abgabenschuldner liefere oder verbrauche ich über das Jahr jeden Monat insgesamt knapp unter 1 000 kg. Bleibt dann die Abgabe unentrichtet?
    **Antwort:** Offen. Nach der Lesart je Kalendermonat wäre in jedem Monat mit 999 kg nichts zu entrichten, im Jahr bei 11 988 kg (59 940 Cent);
    ob der Ausgleich zum letzten Fälligkeitstag (§ 6 Abs 2) diese Beträge erfasst, regelt der Wortlaut nicht (`Abgabe`, Befund zur Bagatellgrenze).
    Der Satz zeigt nur, was die Lesart ergäbe, nicht die Antwort. -/
theorem frage_jahr_knapp_unter_grenze :
    ((List.replicate 12 999).map (fun kg => zuEntrichten (inCentGerundet (abgabe kg)))).foldl (· + ·) 0 = 0 := by
  decide

end AustrianLawLean.Fragen.Kohleabgabe
