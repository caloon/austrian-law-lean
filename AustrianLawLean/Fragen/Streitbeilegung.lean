import AustrianLawLean.AStG.Informationspflicht
import AustrianLawLean.AStG.Verfahren
import AustrianLawLean.AStG.Verjaehrungshemmung

/-!
# Fragen: Schlichtung bei Streit mit einem Unternehmer (Alternative-Streitbeilegung-Gesetz)

Beispielfragen an die Module zum Alternative-Streitbeilegung-Gesetz (`AStG/Anwendungsbereich.lean`, `AStG/Verfahren.lean`,
`AStG/Verjaehrungshemmung.lean`, `AStG/Informationspflicht.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Streitbeilegung

open AustrianLawLean.AStG

/-- **Frage:** Ich habe als Privatperson in Wien bei einem Online-Händler mit Sitz in Graz eine Waschmaschine gekauft und streite
    mit ihm über die Gewährleistung. Regelt das Alternative-Streitbeilegung-Gesetz die Schlichtung dafür, und wer ist zuständig,
    wenn keine Fachstelle (wie die Energie-Control oder die Telekom-Schlichtungsstelle) passt?
    **Antwort:** Ja. Verbraucher, in Österreich niedergelassener Unternehmer, Wohnsitz in Österreich und ein entgeltlicher Vertrag
    liegen vor (§ 1 Abs 1 AStG), und keine Ausnahme des Abs 2 greift (angenommen: Z 3 „nichtwirtschaftliche Dienstleistungen von
    allgemeinem Interesse“ ist nicht gegeben). Passt keine der Fachstellen, ist die Schlichtung für Verbrauchergeschäfte als
    Auffangstelle zuständig (§ 4 Abs 2). Beim Kauf einer Wohnung wäre das Gesetz nicht anwendbar (§ 1 Abs 2 Z 4). -/
theorem frage_schlichtung_online_kauf :
    Anwendungsbereich.pruefen Anwendungsbereich.beispielOnlineKauf = .anwendbar ∧
    Anwendungsbereich.zustaendige none = .verbrauchergeschaefte ∧
    Anwendungsbereich.pruefen { Anwendungsbereich.beispielOnlineKauf with kaufUnbeweglicheSache := .ja } =
      .ausgenommen .immobilienkauf := by decide

/-- **Frage:** Ich habe einen Vertrag über eine Wohnung geschlossen und weiß nicht, ob ich dabei überhaupt Verbraucherin war. Gilt das Gesetz?
    **Antwort:** Nein. Kaufverträge über unbewegliche Sachen sind ausgenommen (§ 1 Abs 2 Z 4 AStG); ob auch die Verbrauchereigenschaft fehlt,
    ändert daran nichts. Beim Kauf einer Waschmaschine kommt es dagegen darauf an: Solange offen ist, ob Sie Verbraucherin sind (§ 1 KSchG), ist auch
    offen, ob das Gesetz gilt. -/
theorem frage_verbraucher_unklar :
    Anwendungsbereich.anwendbarW { Anwendungsbereich.beispielOnlineKauf with verbraucher := .offen, kaufUnbeweglicheSache := .ja } = .nein ∧
    Anwendungsbereich.anwendbarW { Anwendungsbereich.beispielOnlineKauf with verbraucher := .offen } = .offen := by decide

/-- **Frage:** Der Händler will an der Schlichtung nicht teilnehmen. Muss er?
    **Antwort:** Nein, grundsätzlich nicht: Die Teilnahme am Verfahren ist freiwillig, und die Parteien können es in jedem Stadium
    abbrechen (§ 12 Abs 2 AStG); für den Unternehmer gilt das aber nur, „sofern nicht vertraglich oder gesetzlich etwas anderes
    vorgesehen ist“ (§ 12 Abs 7). Ist er etwa durch eine Branchenvereinbarung zur Teilnahme verpflichtet, ist er nicht frei. Der
    Verbraucher ist nie verpflichtet. -/
theorem frage_teilnahme_pflicht :
    Verfahren.teilnahmeFrei .unternehmer false = true ∧ Verfahren.teilnahmeFrei .unternehmer true = false ∧
    (∀ a, Verfahren.teilnahmeFrei .verbraucher a = true) := by
  refine ⟨by decide, by decide, fun a => ?_⟩
  exact Verfahren.verbraucher_stets_frei a

/-- **Frage:** Die Schlichtungsstelle hat meine vollständige Beschwerde am Mittwoch, 6. Jänner 2027, erhalten. Bis wann muss sie mir das
    Ergebnis mitteilen?
    **Antwort:** Binnen 90 Tagen nach Eingang (§ 14 Abs 1 AStG); der Eingangstag zählt nicht mit (§ 902 Abs 1 ABGB), die Frist endet
    am Dienstag, 6. April 2027. Eine Mitteilung am 7. April ist ohne Verlängerung verspätet (zum Ende an einem freien Tag siehe
    `frage_frist_am_samstag`); bei einer „hochkomplexen Streitigkeit“ kann die Stelle verlängern (Abs 2), eine Höchstdauer nennt
    das Gesetz nicht. -/
theorem frage_neunzig_tage :
    Verfahren.ergebnisfristEnde ⟨2027, 1, 6⟩ = ⟨2027, 4, 6⟩ ∧
    Verfahren.ergebnislage ⟨2027, 1, 6⟩ ⟨2027, 4, 6⟩ false .nein = .rechtzeitig ∧
    Verfahren.ergebnislage ⟨2027, 1, 6⟩ ⟨2027, 4, 7⟩ false .nein = .verspaetet ∧
    Verfahren.ergebnislage ⟨2027, 1, 6⟩ ⟨2027, 4, 7⟩ true .ja = .verlaengerungOhneGrenze := by decide +kernel

/-- **Frage:** Die 90 Tage der Schlichtungsstelle enden an einem Samstag (8. Mai 2027). Reicht es, wenn sie mir das Ergebnis am Montag mitteilt?
    **Antwort:** Das ist nicht entschieden. Das Gesetz sagt nur „binnen 90 Tagen“ (§ 14 Abs 1 AStG). Ob ein Ende an einem Samstag, Sonntag oder Feiertag
    auf den nächsten Werktag rückt (§ 903 Satz 3 ABGB, Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen), ist für diese Frist nicht
    geklärt. Am Samstag ist die Mitteilung sicher rechtzeitig, am Dienstag ohne Verlängerung sicher verspätet. -/
theorem frage_frist_am_samstag :
    Verfahren.ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 8⟩ false .nein = .rechtzeitig ∧
    Verfahren.ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 10⟩ false .nein = .offen ∧
    Verfahren.ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 11⟩ false .nein = .verspaetet := by decide +kernel

/-- **Frage:** Ich habe mich am 31. Jänner 2027 beim Händler beschwert und wende mich erst am 31. Jänner 2028 an die
    Schlichtungsstelle. Darf sie meine Beschwerde wegen Fristversäumnis ablehnen?
    **Antwort:** Nein, wenn ihre Verfahrensregeln überhaupt eine Frist vorsehen: Sie muss „zumindest“ ein Jahr ab dem Vorbringen beim
    Unternehmer betragen (§ 6 Abs 6 Z 4 AStG), und die Beschwerde kommt am letzten Tag des Jahres. Einen Tag später (1. Februar 2028)
    dürfte sie eine Frist von zwölf Monaten als versäumt behandeln, eine Frist von dreizehn Monaten nicht (ob die Ablehnung im Einzelfall
    zulässig ist, hängt zusätzlich daran, dass sie den Zugang der Verbraucher zum Verfahren nicht erheblich beeinträchtigt, § 6 Abs 6 letzter
    Satz; das Modell prüft das nicht). -/
theorem frage_einreichfrist :
    Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ 12 = false ∧
    Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 12 = true ∧
    Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 13 = false ∧
    (∀ m, Verfahren.einreichfristZulaessig m = true →
      Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ m = false) := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, fun m hm => ?_⟩
  exact Verfahren.einreichfrist_ein_jahr_nie_abgelehnt _ _ m (by decide) (by decide) hm (by decide +kernel)

/-- **Frage:** Der Händler hat uns nach dem gescheiterten Streit nicht auf die zuständige Schlichtungsstelle hingewiesen und nicht
    gesagt, ob er teilnimmt. Verstößt er gegen das Gesetz?
    **Antwort:** Ja, wenn das Gesetz anwendbar ist: Ohne Einigung hat der Unternehmer den Verbraucher „auf Papier oder einem anderen
    dauerhaften Datenträger“ auf die zuständige AS-Stelle hinzuweisen und anzugeben, ob er teilnimmt (§ 19 Abs 3 AStG). Wer die
    Informationspflichten nicht oder nicht vollständig erfüllt, begeht eine Verwaltungsübertretung mit einer Geldstrafe bis zu
    750 Euro (§ 29); ob sie verhängt wird, hängt von Verschulden und Verfolgung ab, die das Modell nicht prüft. -/
theorem frage_hinweis_fehlt :
    Informationspflicht.verstossW Informationspflicht.beispielNichtEingebunden = .ja ∧
    Informationspflicht.geldstrafeZulaessig 75000 = true ∧ Informationspflicht.geldstrafeZulaessig 75001 = false := by decide

/-- **Frage:** Hemmt meine Beschwerde bei der Schlichtungsstelle die Verjährung meiner Ansprüche?
    **Antwort:** Ja, wenn das Verfahren bei einer zuständigen Stelle „gehörig fortgesetzt“ wird (§ 18 AStG): Die Hemmung beginnt mit dem Einlangen der
    Beschwerde und endet mit der Mitteilung des Ergebnisses (§ 17 Abs 2 AStG und die Erläuterungen zur Regierungsvorlage). Bei einer unzuständigen
    Stelle hemmt § 18 nicht. Wird das Verfahren nicht gehörig fortgesetzt, ist nicht entschieden, ob es nie eine Hemmung gab oder ob sie bis dahin
    wirkte. Ob die Fortsetzung „gehörig“ war, ist eine Wertung. -/
theorem frage_hemmung :
    Verjaehrungshemmung.hemmung true true .ja = .ja ∧ Verjaehrungshemmung.hemmung true true .offen = .offen ∧
    Verjaehrungshemmung.hemmung true true .nein = .offen ∧ Verjaehrungshemmung.hemmung true false .ja = .nein := by decide

/-- **Frage:** Mein Anspruch verjährt am 1. März 2027. Meine Beschwerde ist am 1. Februar 2027 bei der zuständigen Stelle eingelangt, das Ergebnis kam am
    4. Mai 2027. Bis wann kann ich noch klagen?
    **Antwort:** Wurde das Verfahren gehörig fortgesetzt, bis 2. Juni 2027: Die 93 Tage vom 1. Februar bis zum 4. Mai zählen nicht mit. Haben Sie nach
    dem 28. Februar ungewöhnlich lange nichts getan und wurde das Verfahren deshalb nicht gehörig fortgesetzt, ist nur der 1. März sicher; die Frist endet
    dann spätestens 28 Tage später, am 29. März. Das ist der Ostermontag, ein freier Tag: Die Frist endet erst am Dienstag, 30. März 2027 (§ 903 Satz 3 ABGB
    nach RS0017550). Bis 30. März ist es also offen, ab 31. März verjährt. (Verjährungsfrist von drei Jahren ab 1. März 2024, ob der Rest in Tagen zu rechnen ist,
    regelt das Gesetz nicht.) -/
theorem frage_klage_nach_schlichtung :
    Verjaehrungshemmung.nichtVerjaehrt 3 ⟨2024, 3, 1⟩
      { Verjaehrungshemmung.beispielSchlichtung with gehoerigeFortsetzung := .ja } ⟨2027, 6, 2⟩ = .ja ∧
    Verjaehrungshemmung.nichtVerjaehrt 3 ⟨2024, 3, 1⟩
      { Verjaehrungshemmung.beispielSchlichtung with gehoerigeFortsetzung := .ja } ⟨2027, 6, 3⟩ = .nein ∧
    Verjaehrungshemmung.nichtVerjaehrt 3 ⟨2024, 3, 1⟩
      { Verjaehrungshemmung.beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 1⟩ = .ja ∧
    Verjaehrungshemmung.nichtVerjaehrt 3 ⟨2024, 3, 1⟩
      { Verjaehrungshemmung.beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 29⟩ = .offen ∧
    Verjaehrungshemmung.nichtVerjaehrt 3 ⟨2024, 3, 1⟩
      { Verjaehrungshemmung.beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 30⟩ = .offen ∧
    Verjaehrungshemmung.nichtVerjaehrt 3 ⟨2024, 3, 1⟩
      { Verjaehrungshemmung.beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 31⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.Streitbeilegung
