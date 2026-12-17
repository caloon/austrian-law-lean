import AustrianLawLean.FSG.VormerksystemAllaussagen

/-!
# Fragen: Vormerkungen im Führerscheinregister

Beispielfragen an `FSG/VormerksystemAllaussagen.lean`. Die Antworten gelten im Modell von `FSG/Vormerksystem.lean` (Zeitpunkte in ganzen Monaten, „innerhalb von zwei Jahren“ als höchstens 24 Monate,
„drei Jahre“ als höchstens 36 Monate; das tagesgenaue Gesetz kann im Einzelfall abweichen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vormerkungen

open AustrianLawLean.FSG.Vormerksystem
open AustrianLawLean.FSG.VormerksystemAllaussagen

/-- **Frage:** Ich habe eine Vormerkung wegen eines Vormerkdelikts (etwa zu geringer Sicherheitsabstand) und begehe genau 24 Monate später (am selben Tag des Monats) das nächste. Gibt es eine besondere Maßnahme (etwa Nachschulung)?
    **Antwort:** Ja, im Modell (Monatsraster, Lesart: höchstens 24 Monate): Das zweite Delikt liegt noch innerhalb von zwei Jahren (§ 30a Abs 4 Satz 1, § 30b Abs 1 Z 2 FSG). Nach 25 Monaten bleibt es bei einer weiteren
    Vormerkung (`ein_fruehere_folge`, Grenze beidseitig im Raster). Bei genau 24 Monaten und abweichendem Tag im Monat (etwa 1. 1. 2024 und 31. 1. 2026) ist tagesgenau nicht entschieden, ob es noch „innerhalb von zwei Jahren“ ist;
    sicher ist nur: bis 23 Monate ja, ab 25 Monaten nein. -/
theorem frage_zweites_delikt :
    folge { fruehere := [0] } { monat := 24 } = .besondereMassnahme ∧
    folge { fruehere := [0] } { monat := 25 } = .nurVormerkung := by
  decide

/-- **Frage:** Ich hatte zwei Vormerkdelikte, beide im selben Monat. Wie lange nach dem ersten kann das dritte noch die Verkehrsunzuverlässigkeit als bestimmte Tatsache (§ 7 Abs 3 Z 14 FSG; die Entziehung nach § 25 ist nicht modelliert) auslösen? Die beiden früheren Delikte sind zu berücksichtigende, rechtskräftig bestrafte Eintragungen.
    **Antwort:** Im Modell nach der Lesart des Grundmoduls bis 36 Monate nach dem ersten, weil das zweite Delikt innerhalb der ersten zwei Jahre lag und sich der Zeitraum dadurch auf drei Jahre verlängert (§ 30a Abs 4 Satz 2 FSG; dass der
    Zeitraum mit dem früheren der beiden Delikte beginnt, sagt der Wortlaut nicht ausdrücklich, ein Neubeginn mit dem zweiten Delikt wäre eine andere Lesart); das dritte
    Delikt nach 37 Monaten ist nur noch eine Vormerkung (`dritte_grenzen`, scharf im Monatsraster). Auch bei Delikten in den Monaten 0 und 24 endet Z 14 mit dem Monat 36; im Monat 37 folgt dort aber
    die besondere Maßnahme, weil das Delikt aus dem Monat 24 noch keine zwei Jahre zurückliegt (`dritte_drei_fruehere`). Mit nur einem früheren Delikt (Monat 0) wäre das Delikt im Monat 36
    bloß eine weitere Vormerkung. -/
theorem frage_drittes_delikt :
    folge { fruehere := [0, 0] } { monat := 36 } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [0, 0] } { monat := 37 } = .nurVormerkung ∧
    folge { fruehere := [0] } { monat := 36 } = .nurVormerkung := by
  decide

/-- **Frage:** Gegen mich wurde schon einmal eine besondere Maßnahme angeordnet. Hilft es, wenn bei einem neuen Vormerkdelikt, das innerhalb des Zeitfensters des § 30a Abs 4 (zwei Jahre) liegt, eine Nachschulung angeordnet wird?
    **Antwort:** Nein, wenn das neue Delikt innerhalb des Zeitfensters des § 30a Abs 4 liegt: Eine Nachschulung (§ 30b Abs 2 Z 2 FSG) ersetzt nur die besondere Maßnahme; ist schon früher eine angeordnet worden und das Delikt wird rechtskräftig bestraft, gilt § 7 Abs 3 Z 15 FSG
    (`nachschulung_aendert_nur_massnahme`). Das Zeitfenster prüft das Modell nicht, es steckt in der Eingabe `massnahmeBereits` (`z15_ohne_fenster`). Liegt die frühere Maßnahme länger zurück, gilt Z 15 nicht, und die Nachschulung
    führt wieder zum Abstand von der Maßnahme (§ 30b Abs 2 Z 2; Zeile 2 des Satzes). -/
theorem frage_nachschulung_bei_z15 :
    folge { fruehere := [0], massnahmeBereits := true } { monat := 12, nachschulungAngeordnet := true } = .bestimmteTatsacheZ15 ∧
    folge { fruehere := [0] } { monat := 12, nachschulungAngeordnet := true } = .abstandVonMassnahme := by
  decide

end AustrianLawLean.Fragen.Vormerkungen
