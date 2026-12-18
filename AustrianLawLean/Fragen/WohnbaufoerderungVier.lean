import AustrianLawLean.TirWFG.Foerderungswerber
import AustrianLawLean.KtnWBFG.Foerderungswerber
import AustrianLawLean.VbgWBFG.Foerderungswerber
import AustrianLawLean.SbgWFG.Foerderungswerber

/-!
# Fragen: Wohnbauförderung in Tirol, Kärnten, Vorarlberg und Salzburg

Beispielfragen an die Module der Wohnbauförderungsgesetze von Tirol (`TirWFG`), Kärnten (`KtnWBFG`), Vorarlberg
(`VbgWBFG`) und Salzburg (`SbgWFG`). Die Antworten gelten im Modell (siehe Dateikopf der Module): Sie sagen nur, was die
hier modellierten Voraussetzungen ergeben, nicht, ob eine Förderung tatsächlich gewährt wird. Richtlinien, Verordnungen
und Förderhöhen sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungVier

/-! ## Tirol: Förderungswerber, Eigenmittel und Grund -/

open AustrianLawLean.TirWFG.Foerderungswerber in
/-- **Frage:** Ich bin Privatperson mit Grund in Tirol und möchte ein Eigenheim bauen. Ich bin aber weder österreichische
    Staatsbürgerin noch einer solchen gleichgestellt. Bekomme ich einen Förderungskredit?
    **Antwort:** Nein. Nach § 17 Abs 2 lit a TWFG 1991 gibt es Förderungskredite für Eigenheime nur an österreichische
    Staatsbürger; nach § 17a Abs 1 sind unter anderem Unionsbürger gleichgestellt. Fehlt beides, bleibt es bei „nein“,
    auch wenn Grund und Einkommen passen. -/
theorem frage_tirol_staatsbuerger :
    ergebnis { beispielEigenheim with staatsbuergerOderGleichgestellt := false } = .nein := by
  decide

open AustrianLawLean.TirWFG.Foerderungswerber in
/-- **Frage:** Ich baue in Tirol eine Wohnung in einem Wohnhaus mit verdichteter Bauweise und habe kein Geld für Eigenmittel.
    Ist das ein Problem?
    **Antwort:** Ja, es ist ein Hindernis: Nach § 7 TWFG 1991 darf die Förderung für Errichtung oder Ersterwerb von Wohnungen in verdichteter
    Bauweise nur gewährt werden, wenn Eigenmittel aufgebracht werden. Ohne Eigenmittel ist das Ergebnis „nein“ (Annahme: ‚verdichtete Bauweise‘ heißt hier eine Wohnung, kein Eigenheim; für ein Eigenheim entfällt die Pflicht, bei einem Wohnhaus, das nicht verdichtet ist,
    lässt der Text offen, ob sie gilt). -/
theorem frage_tirol_eigenmittel :
    ergebnis beispielVerdichtetOhneEigenmittel = .nein := by
  decide

open AustrianLawLean.TirWFG.Foerderungswerber in
/-- **Frage:** Brauche ich in Tirol Eigenmittel, wenn ich ein Eigenheim baue?
    **Antwort:** Nein. Nach § 7 Satz 2 TWFG 1991 entfällt das Erfordernis der Eigenmittel bei Eigenheimen, beim Mietwohnbau und
    bei Leasing. -/
theorem frage_tirol_eigenheim_ohne_eigenmittel :
    eigenmittelNoetig beispielEigenheim = .nein := by
  decide

open AustrianLawLean.TirWFG.Foerderungswerber in
/-- **Frage:** Ich habe das Grundstück nicht selbst, aber ein Baurecht mit 49 Jahren. Reicht das in Tirol für einen Förderungskredit?
    **Antwort:** Nein. § 17 Abs 1 TWFG 1991 verlangt ein Baurecht von mindestens 50 Jahren. Ab genau 50 Jahren ist die
    Grundstücksbedingung erfüllt. -/
theorem frage_tirol_baurecht :
    grundstueckOk beispielBaurecht49 = false ∧ grundstueckOk beispielBaurecht50 = true := by
  decide

/-! ## Kärnten: Einkommensgrenze, Kürzung und Nutzfläche -/

open AustrianLawLean.KtnWBFG.Foerderungswerber in
/-- **Frage:** Ich lebe mit meiner Partnerin und zwei Kindern in Kärnten, unser Familieneinkommen beträgt 100 000 Euro im Jahr.
    Kann ich eine Eigentumsförderung nach dem K-WBFG 2017 bekommen?
    **Antwort:** Das Einkommen schließt sie nicht aus, aber die Förderung wäre um 25 Prozent zu kürzen (Annahme: die übrigen
    Voraussetzungen des § 5 Z 21 sind erfüllt; ob gefördert wird, entscheiden auch die nicht modellierten Bestimmungen). Die Grenze für
    vier Personen liegt nach der Kärntner Wohnbauförderungsverordnung 2025 (LGBl. Nr. 77/2025, Stand der RIS-Abfrage 18. 12. 2026) bei
    98 000 Euro (§ 5 Z 22: 82 000 Euro für zwei Personen, 8 000 Euro je weitere Person). Die 100 000 Euro liegen rund 2 Prozent darüber,
    also bis 10 Prozent; nach § 5a Abs 3 Z 1 ist die Förderung dann um ein Viertel zu kürzen. Mit den Grundbeträgen des Gesetzestextes
    (88 000 Euro) wären es 13,6 Prozent und eine Kürzung um die Hälfte. Über 30 Prozent wäre die Förderung versagt. -/
theorem frage_ktn_kuerzung :
    ausgang geltend { beispielPerson with haushalt := 4, einkommenCent := 10000000 } = .gefoerdert 25 ∧
    ausgang grundbetraege { beispielPerson with haushalt := 4, einkommenCent := 10000000 } = .gefoerdert 50 := by
  decide

open AustrianLawLean.KtnWBFG.Foerderungswerber in
/-- **Frage:** Ich bin alleinstehend in Kärnten und verdiene 53 000,01 Euro im Jahr. Bekomme ich eine Förderung?
    **Antwort:** Das Einkommen schließt sie nicht aus, die Förderung wäre aber um 25 % zu kürzen (Annahme: die übrigen
    Voraussetzungen des § 5 Z 21 sind erfüllt). Die Grenze von 53 000 Euro (§ 5 Z 22 nach der Verordnung 2025, Stand 18. 12. 2026) ist um einen Cent überschritten, das ist
    eine Überschreitung bis 10 % und nach § 5a Abs 3 Z 1 eine Kürzung um 25 %. Bei der Eigentumsförderung ist die Grenze selbst kein Versagungsgrund (§ 5a Abs 1). -/
theorem frage_ktn_cent :
    ausgang geltend beispielPersonCentUeber = .gefoerdert 25 := by
  decide

open AustrianLawLean.KtnWBFG.Foerderungswerber in
/-- **Frage:** Ich will in Kärnten eine Wohnung mit 140 m² Nutzfläche kaufen, die Familie hat fünf Personen. Geht das beim
    Ersterwerb?
    **Antwort:** Nein, nach der Grenze der Z 5 (die Prüfung der förderbaren Nutzfläche nach Z 12 und § 15 Abs 3 ist nicht modelliert). Nach
    § 22 Abs 1 Z 5 K-WBFG 2017 darf die Nutzfläche bei bis zu fünf Personen im gemeinsamen Haushalt 130 m² nicht übersteigen. Erst bei mehr als fünf Personen gilt 150 m². -/
theorem frage_ktn_nutzflaeche :
    decide (140 ≤ ersterwerbNutzflaecheGrenzeM2 5) = false := by
  decide

/-! ## Vorarlberg: Staatsbürgerschaft, Mietwohnung und Erneuerung -/

open AustrianLawLean.VbgWBFG.Foerderungswerber in
/-- **Frage:** Ich möchte in Vorarlberg eine Mietwohnung mit Förderung errichten lassen, verdiene aber viel. Gilt für mich die
    Einkommensgrenze?
    **Antwort:** Nein. Nach § 4 Abs 2 Satz 2 WFG 1989 gilt die Einkommensgrenze für natürliche Personen nicht bei der Errichtung
    und beim Ersterwerb von Mietwohnungen. Das Ergebnis ist „ja“, sofern die übrigen Voraussetzungen erfüllt sind. -/
theorem frage_vbg_mietwohnung :
    ergebnis beispielMietwohnungOhneGrenze = .ja := by
  decide

open AustrianLawLean.VbgWBFG.Foerderungswerber in
/-- **Frage:** Ich will in Vorarlberg mein Haus erneuern. Die Baubewilligung ist 19 Jahre alt. Kann ich eine Förderung bekommen?
    **Antwort:** Nein, noch nicht. Nach § 10 Abs 1 lit a WFG 1989 muss die Baubewilligung im Zeitpunkt der Antragstellung
    mindestens 20 Jahre zurückliegen. Mit 20 Jahren ist die Grenze erreicht. -/
theorem frage_vbg_erneuerung :
    ergebnis beispielErneuerung19 = .nein ∧ ergebnis beispielErneuerung20 = .ja := by
  decide

/-! ## Salzburg: Übergabe, Grundstück und Wohnnutzfläche -/

open AustrianLawLean.SbgWFG.Foerderungswerber in
/-- **Frage:** Ich habe in Salzburg eine Eigentumswohnung in einem Bau mit drei Wohnungen gekauft, die Übergabe war vor
    13 Monaten. Bekomme ich die Eigentumsförderung?
    **Antwort:** Nein (Annahme: Sie sind nicht der Erstmieter, der die Wohnung erwirbt; dafür sieht das Gesetz eine Ausnahme vor und das
    Modell kennt sie als `erstmieterErwerb`). Nach § 21 Abs 2 Z 3 lit a SWFG 2025 darf die Übergabe im Zeitpunkt der Einbringung des Ansuchens höchstens
    zwölf Monate zurückliegen; bei 13 vollendeten Monaten ist das nicht mehr der Fall. Bei elf vollendeten Monaten wäre es zulässig, bei genau zwölf
    kommt es auf den Tag an (offen). -/
theorem frage_sbg_uebergabe :
    ergebnis beispielUebergabe13 = .nein ∧ ergebnis beispielUebergabe12 = .offen ∧ ergebnis beispielUebergabe11 = .ja := by
  decide

open AustrianLawLean.SbgWFG.Foerderungswerber in
/-- **Frage:** Das Grundstück meiner Salzburger Wohnanlage hat 1 200 m² für drei Wohnungen, also 400 m² je Wohnung. Ist das
    noch förderbar?
    **Antwort:** Nein (Annahme: die 1 200 m² sind der Grundstücksbedarf nach § 21 Abs 2 Z 4, ohne ausgenommene Aufschließungs- und Nebenflächen).
    § 21 Abs 2 Z 4 lit a SWFG 2025 verlangt, dass der Grundstücksbedarf je Wohnung 400 m² unterschreitet.
    Bei 399 m² je Wohnung wäre die Grenze erfüllt. -/
theorem frage_sbg_grundstueck :
    grundstueckOk beispielGrund400 = false ∧ grundstueckOk beispielGrund399 = true := by
  decide

open AustrianLawLean.SbgWFG.Foerderungswerber in
/-- **Frage:** Darf ich in Salzburg mit vier nahestehenden Personen im Haushalt eine geförderte Wohnung mit 90 m²
    Wohnnutzfläche bekommen?
    **Antwort:** Ja, 90 m² ist die förderbare Wohnnutzfläche. Nach § 11 Abs 1 SWFG 2025 sind 90 m² für vier nahestehende Personen die förderbare Wohnnutzfläche (bewiesen ist der Wert, nicht eine Prüfung einer konkreten Wohnung); jede
    weitere Person erhöht die Fläche um 10 m², höchstens 150 m². Erhöhungen nach Abs 2 und 3 sind hier nicht berücksichtigt. -/
theorem frage_sbg_flaeche :
    wohnnutzflaecheM2 4 = 90 ∧ wohnnutzflaecheM2 10 = 150 := by
  decide

end AustrianLawLean.Fragen.WohnbaufoerderungVier
