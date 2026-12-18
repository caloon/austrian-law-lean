import AustrianLawLean.BRPG.Pruefung

/-!
# BRPG § 8b: Anerkennung und Anerkennungsgrenze für alle Eingaben (Vertiefung zu `BRPG.Pruefung`)

Fassung: wie `AustrianLawLean.BRPG.Pruefung` (RIS, geltende Fassung am 13. Dezember 2026, Berufsreifeprüfungsgesetz, Gesetzesnummer `10010064`;
§ 8b (`NOR40275531`), § 9 (`NOR40192074`), § 3 (`NOR40192069`)). Dieses Modul ändert keine Definition von `Pruefung`; es beweist für alle Eingaben, was dort an einzelnen
Werten mit `decide` gezeigt ist, und macht an zwei Stellen den Abstand zwischen zwei Lesarten sichtbar (Issue #1055).

Quellen: § 8b Abs 2a BRPG: „(2a) Weiters sind erfolgreich abgelegte Teilprüfungen von Studienberechtigungsprüfungen in den Pflichtfächern „Mathematik 3“ und „Lebende
Fremdsprache 2“ gemäß dem Studienberechtigungsgesetz, […] und dem Hochschul-Studienberechtigungsgesetz, […] als Teilprüfungen gemäß § 3 Abs. 1 Z 2 und 3 anzuerkennen, wie auch
erfolgreich abgelegte Teilprüfungen in den Pflichtfächern „Mathematik“ und „Lebende Fremdsprache“ gemäß dem Universitätsgesetz 2002, […] sofern diese dem Anforderungsniveau der Reife- bzw.
Reife- und Diplomprüfung entsprechen.“ § 8b Abs 4: „Die Anerkennung von Prüfungen gemäß Abs. 1, 2 und 2a ist nur in dem Maß zulässig, als zumindest eine Teilprüfung gemäß § 3 Abs. 1 vor der
zuständigen Prüfungskommission (§ 5) abzulegen ist.“ (Auszüge, Wortlaut wie im Kopf von `Pruefung`.)

Materialien (gelesen am 15. Dezember 2026 und noch einmal am 18. Dezember 2026 auf parlament.gv.at; Auslegungshilfen, keine Rechtsprechung):
* **ErläutRV 368 BlgNR XXVIII. GP**, Art. 5, zu Z 7 und 8 (§ 8b Abs. 2a, 3 und 4, BGBl. I Nr. 2/2026): ‚Die bisherige Anrechnungsbestimmung des Abs. 2 zweiter Satz soll im neuen Abs. 2a bestehen bleiben und
  aufgrund der Änderung der Rechtslage ergänzt werden. Mit dem Außerkrafttreten des Studienberechtigungsgesetzes […] und des Hochschul-Studienberechtigungsgesetzes […] fiel die Studienberechtigungsprüfung
  weitestgehend in den autonomen Gestaltungsspielraum der jeweiligen tertiären Bildungseinrichtung […]. Dies führt zur Verwendung von unterschiedlichen Begrifflichkeiten im Bereich der einzelnen Teilprüfungen der
  Studienberechtigungsprüfung (insbesondere im Hinblick auf die vormaligen Niveaustufen 3 bei „Mathematik“ und 2 bei „Lebenden Fremdsprachen“).‘ Und weiter: ‚Um die Anrechnung dieser Teilprüfungen weiterhin zu gewährleisten, soll eine
  terminologische Klarstellung erfolgen und die Anrechnung der Pflichtfächer „Mathematik“ und „Lebende Fremdsprachen“ zu gewährleisten, wenn diese dem Anforderungsniveau der Reife- bzw. Reife- und Diplomprüfung entsprechen.‘ Zu Abs 3 und 4: ‚Hier erfolgt eine
  Anpassung der Verweise aufgrund des neuen Abs. 2a.‘
* **ErläutRV 975 BlgNR XXII. GP**, Art. 12 (zu § 8b, BGBl. I Nr. 91/2005): ‚Wie bereits derzeit soll jedenfalls eine Teilprüfung vor der zuständigen Externistenprüfungskommission abzulegen sein, die dann
  jedenfalls das (Gesamt)Zeugnis über die Berufsreifeprüfung auszustellen hat (§ 9a).‘

## Rechtsprechung

Abgefragt am 15. Dezember 2026: Norm „BRPG §8b“ bei Justiz und beim VwGH, je 0 Treffer; am 18. Dezember 2026 (Review PR #1169) bei Justiz, VwGH und VfGH ebenso 0, beim Bundesverwaltungsgericht **2 Treffer**
(beide führt `Pruefung` an). Zu § 8b Abs 2a oder zur Frage der entfallenen Teilprüfungen (Abs 4) gibt es keine Entscheidung; auch Issue #1055 nennt keine.
* **BVwG W111 2294156-2** (17. 7. 2024, `ECLI:AT:BVWG:2024:W111.2294156.2.00`, RIS-Dokumentnummer `BVWGT_20240717_W111_2294156_2_00`, Verwaltungsgericht; Anwendung durch ein Verwaltungsgericht, im Zusammenhang mit dem Widerspruch nach
  § 10 BRPG): Die Abschlussprüfung an einem anerkannten Lehrgang (§ 8a) ist »bereits begrifflich nicht um eine vor der Prüfungskommission abzulegende Teilprüfung der Berufsreifeprüfung«. Das berührt das Wort „abzulegen“ in Abs 4 nur so weit,
  dass die Lehrgangsprüfung, aus der die Anerkennung folgt, keine vor der Kommission abzulegende Teilprüfung ist (das Modell zählt Anerkanntes auch nicht, `vorKommission`); zu entfallenen Teilprüfungen oder zu Abs 2a sagt die Entscheidung nichts,
  sie entscheidet die Lesarten dieses Moduls nicht.
* **BVwG W203 2240626-1** (26. 1. 2022, `ECLI:AT:BVWG:2022:W203.2240626.1.00`, RIS-Dokumentnummer `BVWGT_20220126_W203_2240626_1_00`, Verwaltungsgericht): zur Gleichwertigkeit einer früheren Prüfung nach Abs 2 (im Modell eine `Wertung` als Eingabe);
  nichts zu Abs 2a und Abs 4.

## Befunde

* **Abs 2a, die Reichweite von „sofern diese“ (Issue #1055, erste Frage):** Das Modul `Pruefung` bezieht den Nachsatz nur auf die zweite Gruppe (Lesart A). Die Lesart B bezieht ihn auf beide Gruppen
  (`anerkennungNiveau`, das Niveau der Studienberechtigungsprüfung als eigene Wertung `niveauStud`). Die beiden Lesarten gehen genau dann verschieden aus, wenn die Quelle eine Studienberechtigungsprüfung im richtigen Fach (Mathematik oder
  Fremdsprache) ist und das Niveau nicht `ja` ist (`lesarten_verschieden_gdw`; Einzelheiten `lesarten_abstand_niveau`), und Lesart A ist der Sonderfall der Lesart B mit „Niveau erreicht“ (`lesart_a_ist_niveau_ja`). Die Materialien (ErläutRV 368 BlgNR XXVIII. GP) sagen, die
  bisherige Anrechnungsbestimmung ‚soll im neuen Abs. 2a bestehen bleiben‘; Anlass sei, dass nach dem Außerkrafttreten der Studienberechtigungsgesetze unterschiedliche Begrifflichkeiten bei den Teilprüfungen der Studienberechtigungsprüfung verwendet werden (vormals Niveaustufen 3
  bei Mathematik und 2 bei Fremdsprachen), und die Anrechnung der Pflichtfächer „Mathematik“ und „Lebende Fremdsprachen“ soll gewährleistet sein, ‚wenn diese dem Anforderungsniveau‘ entsprechen. Das macht Lesart A naheliegend (die Niveaubedingung hängt an den neu bezeichneten Pflichtfächern, die alten
  Stufen bleiben bestehen). Eine ausdrückliche Aussage über den Nachsatz gibt es aber nicht, und die Wendung ‚terminologische Klarstellung‘ lässt sich auch im Sinn der Lesart B lesen: Die Entscheidung bleibt eine **Lesart** (Materialien nicht eindeutig, keine Rechtsprechung).
* **Abs 4 und § 9, die Ausgänge der Gesamtbeurteilung sind genau bestimmt** (`gesamt_unzulaessig_gdw`, `gesamt_bestanden_gdw`, `gesamt_gescheitert_gdw`): Die Anerkennungsgrenze greift genau dann, wenn jede der vier Teilprüfungen entfallen oder
  anerkannt ist (`Pruefung.alle_anerkannt_unzulaessig` beweist nur diese Richtung); „Bestanden“ gilt genau dann, wenn jede Teilprüfung erledigt ist und mindestens eine vor der Kommission abgelegt wurde; „gescheitert“ genau dann, wenn eine
  Teilprüfung weder erledigt ist noch einen weiteren Antritt hat (Teilergebnis „gescheitert“). Ist auch nur eine Teilprüfung noch abzulegen oder beurteilt, lautet das Ergebnis nie „Anerkennung unzulässig“ (`abgelegt_nie_unzulaessig`; das führt nicht von selbst zu „Bestanden“).
  **Die Rechtsfolge des Abs 4 ist eine Begrenzung,** nicht die Unzulässigkeit jeder Anerkennung: Das Gesetz sagt „nur in dem Maß zulässig“, als eine Teilprüfung vor der Kommission abzulegen ist, und nicht, welche der anerkannten Prüfungen dann abzulegen bleibt.
  Das Modell zeigt nur, **dass** die Begrenzung greift („Anerkennung unzulässig“ ist sein Name für diesen Ausgang), nicht welche Prüfung abzulegen ist.
* **Abs 4, die Frage der entfallenen Teilprüfungen (Issue #1055, zweite Frage):** Zählt eine nach § 3 Abs 2 entfallene Teilprüfung als „abzulegen“ (Lesart B, `gesamtEntfallZaehlt`), lautet das Ergebnis in genau den
  Fällen anders, in denen alle vier Teilprüfungen entfallen oder anerkannt und mindestens eine entfallen ist (`gesamt_lesarten_abstand`; der Satz beweist nur, **dass** die Ergebnisse dort verschieden sind, die Ausgänge „Anerkennung unzulässig“ gegen „Bestanden“ zeigt das Beispiel). Die Materialien
  (ErläutRV 975 BlgNR XXII. GP zum Entwurf 2005: ‚jedenfalls eine Teilprüfung vor der zuständigen Externistenprüfungskommission abzulegen‘; ErläutRV 368 BlgNR XXVIII. GP: zu Abs 4 nur ‚Anpassung der Verweise‘) sagen nichts ausdrücklich zu entfallenen Teilprüfungen;
  die erste Stelle gibt höchstens ein Zweckargument für Lesart A (entfallene zählen nicht), der Wortlaut „abzulegen ist“ ebenso. Lesart B ist mechanisch ein Gegenstück, aber nicht gleich stark: Sie ließe „Bestanden“ auch zu, wenn keine Prüfung vor
  der Kommission stattfand, und im Modell auch bei entfallenem Deutsch oder entfallener Mathematik, die nach § 3 Abs 2 nie entfallen (`Stand` schließt das nicht aus). Auch hier bleibt es eine **Lesart**, eine Entscheidung gibt es nicht.
  Alle Sätze gelten für das Modell `Pruefung` (vier Teilprüfungen mit Stand und Fehlversuchen) und unter dessen Annahmen, nicht für das ganze Gesetz.
* **Wo die Anerkennung offen bleibt (ausgewiesen: Fallunterscheidungen über die Definition `anerkennung`, keine eigenen Rechtssätze)** (`offen_abschliessend`, `offen_pflichtfach`, `lehrgang_und_studienberechtigung_nie_offen`): Ein Lehrgang (Abs 1) und die Studienberechtigungsprüfung
  „Mathematik 3“ bzw. „Lebende Fremdsprache 2“ (Abs 2a, erster Teil) liefern nie „offen“, die Studienberechtigungsprüfung nur in Lesart A (in Lesart B hängt sie am Niveau). Offen ist die Anerkennung nur im richtigen Fach und nur, wenn eine Wertung offen ist:
  die Gleichwertigkeit nach Abs 2 Satz 1 (nicht bei der „jedenfalls“-Klausur in Deutsch und Mathematik) oder das Anforderungsniveau eines Pflichtfachs nach Abs 2a (nur Mathematik und Fremdsprache). Für eine Studienberechtigungsprüfung in Deutsch oder im Fachbereich nennt Abs 2a keine Quelle;
  das `nein` des Modells (`studienberechtigung_ja_gdw`) ist dort Schweigen des Textes, keine Aussage des Gesetzes. Dazu **mehr Bestimmtheit ändert nichts Festes** (`anerkennung_mono_abschliessend`, `anerkennung_mono_pflichtfach`): Wird eine offene Gleichwertigkeit oder ein offenes Niveau später entschieden, bleiben
  `ja` und `nein` der übrigen Fälle, wie sie sind.

## Nicht modelliert

Alles, was `Pruefung` „Nicht modelliert“ nennt. Insbesondere: wer Lehrgänge anerkennt (§§ 8, 8a), ob eine Prüfung „im Inhalt und der Dauer“ gleichwertig ist (Eingabe als `Wertung`), das Zeugnis (§ 9a),
Abs 3 (Aufbewahrung). Das Niveau der Studienberechtigungsprüfung in Lesart B ist eine Eingabe, kein Befund.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8b Abs 1, 2, 2a, 4 und § 9 BRPG; ErläutRV 368 BlgNR XXVIII. GP und 975 BlgNR XXII. GP (Materialien); BVwG W111 2294156-2 und W203 2240626-1 (nur Hinweise, nichts zu Abs 2a und zu entfallenen Teilprüfungen, Kopf) | `lesarten_verschieden_gdw`, `lesarten_abstand_niveau`, `gesamt_unzulaessig_gdw`, `gesamt_bestanden_gdw`, `gesamt_lesarten_abstand`

namespace AustrianLawLean.BRPG.AnerkennungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BRPG.Pruefung

/-! ## Anerkennung nach § 8b Abs 1, 2, 2a: wann ja, nein, offen -/

/-- **Ein Lehrgang und die Studienberechtigungsprüfung liefern nie „offen“** (§ 8b Abs 1; Abs 2a erster Teil, Lesart A):
    für jedes Fach der Quelle und jede Teilprüfung. Ausgewiesen: Fallunterscheidung über die Definition `anerkennung`
    (Wertetabelle, kein eigener Rechtssatz). -/
theorem lehrgang_und_studienberechtigung_nie_offen (f t : Teilpruefung) :
    anerkennung (.lehrgang f) t ≠ .offen ∧ anerkennung (.studienberechtigung f) t ≠ .offen := by
  cases f <;> cases t <;> decide

/-- **Wann die Studienberechtigungsprüfung anerkannt wird** (§ 8b Abs 2a erster Teil, Lesart A): genau dann, wenn
    ihr Fach die Teilprüfung ist und das Fach Mathematik oder Fremdsprache ist. Ausgewiesen: Fallunterscheidung über die
    Definition `anerkennung`. Das `nein` für alle anderen Fälle ist teils Antwort des Textes (anderes Fach als die
    Teilprüfung: Abs 2a verlangt das „entsprechende“ Fach), teils Schweigen: Für eine Studienberechtigungsprüfung in Deutsch oder
    im Fachbereich nennt Abs 2a keine Quelle, das Modell gibt dort `nein`, ohne dass das Gesetz es sagt. -/
theorem studienberechtigung_ja_gdw (f t : Teilpruefung) :
    anerkennung (.studienberechtigung f) t = .ja ↔ f = t ∧ (f = .mathematik ∨ f = .fremdsprache) := by
  cases f <;> cases t <;> decide

/-- **Wo die Gleichwertigkeit (Abs 2 Satz 1) offen bleibt:** Die Anerkennung einer abschließenden Prüfung ist genau
    dann `offen`, wenn ihr Fach die Teilprüfung ist, die Gleichwertigkeit `offen` ist und es nicht die
    „jedenfalls“-Klausur (standardisiert, Deutsch oder Mathematik, Abs 2 Satz 2) ist. Ausgewiesen: Fallunterscheidung über die
    Definition `anerkennung`. -/
theorem offen_abschliessend (f t : Teilpruefung) (st : Bool) (w : Wertung) :
    anerkennung (.abschliessendePruefung f st w) t = .offen ↔
      f = t ∧ w = .offen ∧ ¬ (st = true ∧ (f = .deutsch ∨ f = .mathematik)) := by
  cases f <;> cases t <;> cases st <;> cases w <;> decide

/-- **Wo das Niveau (Abs 2a zweiter Teil) offen bleibt:** Die Anerkennung eines Pflichtfachs ist genau dann `offen`,
    wenn sein Fach die Teilprüfung ist, das Fach Mathematik oder Fremdsprache ist und das Niveau `offen` ist. Ausgewiesen:
    Fallunterscheidung über die Definition `anerkennung`. -/
theorem offen_pflichtfach (f t : Teilpruefung) (n : Wertung) :
    anerkennung (.pflichtfach f n) t = .offen ↔
      f = t ∧ (f = .mathematik ∨ f = .fremdsprache) ∧ n = .offen := by
  cases f <;> cases t <;> cases n <;> decide

/-- **Anerkannt heißt: im richtigen Fach.** Für jede Quelle und jede Teilprüfung: Ist die Anerkennung `ja` oder
    `offen`, ist das Fach der Quelle die Teilprüfung (Folgerung aus `anerkennung_nur_gleiches_fach`). -/
theorem anerkennung_nicht_nein_fach (q : Quelle) (t : Teilpruefung) (h : anerkennung q t ≠ .nein) : q.fach = t := by
  refine Classical.byContradiction fun hne => ?_
  exact h (anerkennung_nur_gleiches_fach q t hne)

/-- **Mehr Bestimmtheit ändert nichts Festes** (abschließende Prüfung): Verfeinert sich die Wertung der
    Gleichwertigkeit (`w ⊑ w'`), verfeinert sich das Ergebnis; ein festes `ja` oder `nein` bleibt. -/
theorem anerkennung_mono_abschliessend (f t : Teilpruefung) (st : Bool) {w w' : Wertung} (h : w ⊑ w') :
    anerkennung (.abschliessendePruefung f st w) t ⊑ anerkennung (.abschliessendePruefung f st w') t := by
  cases f <;> cases t <;> cases st <;> cases w <;> cases w' <;> first | decide | (exfalso; revert h; decide)

/-- **Mehr Bestimmtheit ändert nichts Festes** (Pflichtfach nach Abs 2a): wie `anerkennung_mono_abschliessend` für
    das Niveau. -/
theorem anerkennung_mono_pflichtfach (f t : Teilpruefung) {n n' : Wertung} (h : n ⊑ n') :
    anerkennung (.pflichtfach f n) t ⊑ anerkennung (.pflichtfach f n') t := by
  cases f <;> cases t <;> cases n <;> cases n' <;> first | decide | (exfalso; revert h; decide)

/-- Beispiele zu den vier Sätzen: Studienberechtigung in Mathematik für Mathematik `ja`, in Deutsch (kein Pflichtfach
    der Gruppe) `nein`; eine nicht standardisierte Mathematikklausur mit offener Gleichwertigkeit `offen`, die
    standardisierte nicht; ein Pflichtfach Fremdsprache mit offenem Niveau `offen`, mit entschiedenem `ja`. -/
example :
    anerkennung (.studienberechtigung .mathematik) .mathematik = .ja ∧
    anerkennung (.studienberechtigung .deutsch) .deutsch = .nein ∧
    anerkennung (.abschliessendePruefung .mathematik false .offen) .mathematik = .offen ∧
    anerkennung (.abschliessendePruefung .mathematik true .offen) .mathematik = .ja ∧
    anerkennung (.pflichtfach .fremdsprache .offen) .fremdsprache = .offen ∧
    anerkennung (.pflichtfach .fremdsprache .ja) .fremdsprache = .ja := by decide

/-! ## § 8b Abs 2a: Lesart B (Nachsatz „sofern diese“ auch bei der Studienberechtigungsprüfung) -/

/-- § 8b Abs 2a, **Lesart B** (Anwendung des Wortlauts, nicht Gesetzessatz): Der Nachsatz „sofern diese dem Anforderungsniveau
    der Reife- bzw. Reife- und Diplomprüfung entsprechen“ gilt auch für die Studienberechtigungsprüfung in „Mathematik 3“ und
    „Lebende Fremdsprache 2“; ihr Niveau ist die Wertung `niveauStud`. Sonst wie `anerkennung`. -/
def anerkennungNiveau (q : Quelle) (t : Teilpruefung) (niveauStud : Wertung) : Wertung :=
  match q with
  | .studienberechtigung f =>
      if f ≠ t then .nein
      else if f == .mathematik || f == .fremdsprache then niveauStud else .nein
  | _ => anerkennung q t

/-- **Lesart A ist der Sonderfall von Lesart B mit „Niveau erreicht“:** Mit `niveauStud := .ja` stimmen beide Lesarten
    für jede Quelle und jede Teilprüfung überein. -/
theorem lesart_a_ist_niveau_ja (q : Quelle) (t : Teilpruefung) : anerkennungNiveau q t .ja = anerkennung q t := by
  cases q with
  | lehrgang f => rfl
  | abschliessendePruefung f st w => rfl
  | pflichtfach f n => rfl
  | studienberechtigung f => cases f <;> cases t <;> decide

/-- **Abstand der Lesarten zum Niveau (Abs 2a):** Außerhalb der Studienberechtigungsprüfung im richtigen Fach (Mathematik oder
    Fremdsprache) stimmen beide Lesarten für jedes `niveauStud` überein; dort ist Lesart A `ja`, Lesart B das Niveau. -/
theorem lesarten_abstand_niveau (q : Quelle) (t : Teilpruefung) (n : Wertung) :
    (anerkennungNiveau q t n = anerkennung q t ∨
      ∃ f, q = .studienberechtigung f ∧ f = t ∧ (f = .mathematik ∨ f = .fremdsprache)) ∧
    ∀ f, q = .studienberechtigung f → f = t → (f = .mathematik ∨ f = .fremdsprache) →
      anerkennung q t = .ja ∧ anerkennungNiveau q t n = n := by
  cases q with
  | lehrgang f => exact ⟨Or.inl rfl, by intro f' h; cases h⟩
  | abschliessendePruefung f st w => exact ⟨Or.inl rfl, by intro f' h; cases h⟩
  | pflichtfach f m => exact ⟨Or.inl rfl, by intro f' h; cases h⟩
  | studienberechtigung f =>
    refine ⟨?_, ?_⟩
    · by_cases h : f = t ∧ (f = .mathematik ∨ f = .fremdsprache)
      · exact Or.inr ⟨f, rfl, h.1, h.2⟩
      · left
        revert h
        cases f <;> cases t <;> cases n <;> decide
    · intro f' h hft hm
      cases h
      subst hft
      rcases hm with rfl | rfl <;> cases n <;> decide

/-- **Die Lesarten gehen genau dann verschieden aus,** wenn die Quelle eine Studienberechtigungsprüfung im richtigen Fach
    (Mathematik oder Fremdsprache) ist und das Niveau nicht `ja` ist. -/
theorem lesarten_verschieden_gdw (q : Quelle) (t : Teilpruefung) (n : Wertung) :
    anerkennungNiveau q t n ≠ anerkennung q t ↔
      ∃ f, q = .studienberechtigung f ∧ f = t ∧ (f = .mathematik ∨ f = .fremdsprache) ∧ n ≠ .ja := by
  cases q with
  | lehrgang f => simp [anerkennungNiveau]
  | abschliessendePruefung f st w => simp [anerkennungNiveau]
  | pflichtfach f m => simp [anerkennungNiveau]
  | studienberechtigung f =>
    cases f <;> cases t <;> cases n <;> simp [anerkennungNiveau, anerkennung, Quelle.fach, Wertung.ofBool] <;> decide

/-- Beispiele: Eine Studienberechtigungsprüfung „Mathematik 3“ im Fach Mathematik: Lesart A `ja`; Lesart B `ja`, `nein` oder
    `offen`, je nach Niveau. Die Studienberechtigung in Deutsch ist in beiden Lesarten `nein`; ein Lehrgang in Deutsch beide `ja`. -/
example :
    anerkennung (.studienberechtigung .mathematik) .mathematik = .ja ∧
    anerkennungNiveau (.studienberechtigung .mathematik) .mathematik .nein = .nein ∧
    anerkennungNiveau (.studienberechtigung .mathematik) .mathematik .offen = .offen ∧
    anerkennungNiveau (.studienberechtigung .mathematik) .mathematik .ja = .ja ∧
    anerkennungNiveau (.studienberechtigung .deutsch) .deutsch .ja = .nein ∧
    anerkennungNiveau (.lehrgang .deutsch) .deutsch .nein = .ja := by decide

/-! ## § 8b Abs 4 mit § 9: die Gesamtbeurteilung -/

/-- Hilfssatz: Ein entfallener oder anerkannter Stand ist „erledigt“, nie „gescheitert“. -/
theorem teilergebnis_erledigt_of (t : Teilstand) (h : t.stand = .anerkannt ∨ t.stand = .entfallen) :
    teilergebnis t = .erledigt := by
  rcases h with h | h <;> simp [teilergebnis, h]

/-- Beispiele zu `teilergebnis` (bindet die vier Ausgänge, auch den Unterschied „ausstehend“ gegen „wiederholbar“, den die Sätze dieses
    Moduls nicht brauchen): noch nicht abgelegt mit Antritt `ausstehend`, ohne Antritt `gescheitert`; negativ beurteilt mit weiterem Antritt `wiederholbar`,
    ohne ihn `gescheitert`; anerkannt `erledigt`. -/
example :
    teilergebnis ⟨.abzulegen, 0⟩ = .ausstehend ∧ teilergebnis ⟨.abzulegen, 4⟩ = .gescheitert ∧
    teilergebnis ⟨.beurteilt .nichtGenuegend, 1⟩ = .wiederholbar ∧ teilergebnis ⟨.beurteilt .nichtGenuegend, 4⟩ = .gescheitert ∧
    teilergebnis ⟨.anerkannt, 0⟩ = .erledigt := by decide

/-- Hilfssatz: `vorKommission` ist genau dann falsch, wenn die Teilprüfung anerkannt oder entfallen ist. -/
theorem vorKommission_false_iff (t : Teilstand) :
    vorKommission t = false ↔ (t.stand = .anerkannt ∨ t.stand = .entfallen) := by
  obtain ⟨st, f⟩ := t
  cases st <;> simp [vorKommission]

/-- **Gescheitert genau dann, wenn eine Teilprüfung weder erledigt ist noch einen weiteren Antritt hat** (§ 9 mit § 7 Abs 4, Lesart des
    Moduls `Pruefung`, Annahme 2). Die Reihenfolge der Zweige in `gesamt` ist dafür unerheblich (die Zweige schließen einander aus). -/
theorem gesamt_gescheitert_gdw (s : Pruefungsstand) :
    gesamt s = .gescheitert ↔ ∃ t ∈ s.liste, teilergebnis t = .gescheitert := by
  unfold gesamt
  constructor
  · intro h
    split at h
    · rename_i h1
      obtain ⟨t, ht, hg⟩ := List.any_eq_true.mp h1
      exact ⟨t, ht, by simpa using hg⟩
    · split at h <;> (try split at h) <;> simp at h
  · rintro ⟨t, ht, hg⟩
    have : s.liste.any (fun t => teilergebnis t == .gescheitert) = true :=
      List.any_eq_true.mpr ⟨t, ht, by simpa using hg⟩
    simp [this]

/-- **Die Anerkennungsgrenze des Abs 4 greift genau dann, wenn alle vier Teilprüfungen entfallen oder anerkannt
    sind** (Lesart A: Entfallene zählen nicht als „abzulegen“; `Pruefung.alle_anerkannt_unzulaessig` beweist nur die
    Richtung „wenn“). Für jeden Stand, auch mit beliebigen Fehlversuchen. Die Rechtsfolge des Gesetzes ist eine Begrenzung
    („nur in dem Maß zulässig“); der Satz zeigt, **wann** sie greift (Ausgang „Anerkennung unzulässig“), nicht, welche Prüfung abzulegen bleibt. -/
theorem gesamt_unzulaessig_gdw (s : Pruefungsstand) :
    gesamt s = .anerkennungUnzulaessig ↔ ∀ t ∈ s.liste, t.stand = .anerkannt ∨ t.stand = .entfallen := by
  unfold gesamt
  constructor
  · intro h
    split at h
    · simp at h
    · rename_i h1
      split at h
      · rename_i h2
        intro t ht
        have hv : s.liste.any vorKommission = false := by simpa using h2
        have := List.any_eq_false.mp hv t ht
        exact (vorKommission_false_iff t).mp (by simpa using this)
      · split at h <;> simp at h
  · intro h
    have hnot : s.liste.any (fun t => teilergebnis t == .gescheitert) = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [teilergebnis_erledigt_of t (h t ht)]
    have hv : s.liste.any vorKommission = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [(vorKommission_false_iff t).mpr (h t ht)]
    simp [hnot, hv]

/-- **„Bestanden“ genau dann, wenn alles erledigt und mindestens eine Teilprüfung vor der Kommission abgelegt ist**
    (§ 9 Satz 1 mit § 8b Abs 4, Lesart A). -/
theorem gesamt_bestanden_gdw (s : Pruefungsstand) :
    gesamt s = .bestanden ↔
      (∀ t ∈ s.liste, teilergebnis t = .erledigt) ∧ ∃ t ∈ s.liste, vorKommission t = true := by
  unfold gesamt
  constructor
  · intro h
    split at h
    · simp at h
    · rename_i h1
      split at h
      · simp at h
      · rename_i h2
        split at h
        · rename_i h3
          refine ⟨?_, ?_⟩
          · intro t ht
            simpa using List.all_eq_true.mp h3 t ht
          · have : s.liste.any vorKommission = true := by simpa using h2
            obtain ⟨t, ht, hv⟩ := List.any_eq_true.mp this
            exact ⟨t, ht, hv⟩
        · simp at h
  · rintro ⟨hall, t0, ht0, hv0⟩
    have hnot : s.liste.any (fun t => teilergebnis t == .gescheitert) = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [hall t ht]
    have hv : (!(s.liste.any vorKommission)) = false := by
      have : s.liste.any vorKommission = true := List.any_eq_true.mpr ⟨t0, ht0, hv0⟩
      simp [this]
    have hal : s.liste.all (fun t => teilergebnis t == .erledigt) = true :=
      List.all_eq_true.mpr (fun t ht => by simp [hall t ht])
    simp [hnot, hv, hal]

/-- **Eine abzulegende oder beurteilte Teilprüfung schließt „Anerkennung unzulässig“ immer aus:** Steht auch nur eine der vier
    Teilprüfungen auf „abzulegen“ oder ist beurteilt, ist die Gesamtbeurteilung nie „Anerkennung unzulässig“. -/
theorem abgelegt_nie_unzulaessig (s : Pruefungsstand) (t : Teilstand) (ht : t ∈ s.liste)
    (h : vorKommission t = true) : gesamt s ≠ .anerkennungUnzulaessig := by
  intro hg
  have := (gesamt_unzulaessig_gdw s).mp hg t ht
  have hf : vorKommission t = false := (vorKommission_false_iff t).mpr this
  rw [hf] at h
  cases h

/-- Beispiele (jeder Ausgang einmal, je beidseitig): Alle vier anerkannt oder entfallen: unzulässig; dieselben, aber die
    Mathematik noch abzulegen: läuft; Mathematik beurteilt „Genügend“ und der Rest erledigt: bestanden; eine
    Teilprüfung ohne weiteren Antritt: gescheitert. -/
example :
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 5⟩⟩ = .anerkennungUnzulaessig ∧
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.abzulegen, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .laeuft ∧
    gesamt ⟨⟨.anerkannt, 0⟩, beurteiltPositiv .genuegend, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .bestanden ∧
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.beurteilt .nichtGenuegend, 4⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .gescheitert := by
  decide

/-! ## § 8b Abs 4: Lesart B (entfallene Teilprüfungen zählen als „abzulegen“) -/

/-- Lesart B zu § 8b Abs 4 (Anwendung, nicht Gesetzessatz): Auch eine nach § 3 Abs 2 entfallene Teilprüfung zählt zu
    den Teilprüfungen, die vor der zuständigen Prüfungskommission (§ 5) abzulegen sind; nur eine anerkannte nicht. -/
def vorKommissionB (t : Teilstand) : Bool :=
  match t.stand with
  | .anerkannt => false
  | _ => true

/-- Gesamtbeurteilung in Lesart B: wie `gesamt`, nur mit `vorKommissionB` in der Anerkennungsgrenze. -/
def gesamtEntfallZaehlt (s : Pruefungsstand) : Gesamt :=
  if s.liste.any (fun t => teilergebnis t == .gescheitert) then .gescheitert
  else if !(s.liste.any vorKommissionB) then .anerkennungUnzulaessig
  else if s.liste.all (fun t => teilergebnis t == .erledigt) then .bestanden
  else .laeuft

/-- **Abstand der Lesarten bei Abs 4:** Die beiden Gesamtbeurteilungen unterscheiden sich genau dann, wenn alle vier
    Teilprüfungen entfallen oder anerkannt sind und mindestens eine entfallen ist; dann ist Lesart A Anerkennung unzulässig (`.anerkennungUnzulaessig`), Lesart B „Bestanden“. Der Satz beweist nur, **wann** die beiden Gesamtbeurteilungen verschieden ausgehen (`≠`); die
    Ausgänge selbst zeigt das Beispiel unten. -/
theorem gesamt_lesarten_abstand (s : Pruefungsstand) :
    gesamt s ≠ gesamtEntfallZaehlt s ↔
      (∀ t ∈ s.liste, t.stand = .anerkannt ∨ t.stand = .entfallen) ∧ ∃ t ∈ s.liste, t.stand = .entfallen := by
  have hA := gesamt_unzulaessig_gdw s
  constructor
  · intro hne
    have hu : gesamt s = .anerkennungUnzulaessig := by
      refine Classical.byContradiction fun hu => ?_
      apply hne
      unfold gesamt gesamtEntfallZaehlt
      split
      · rfl
      · rename_i h1
        have hv : (!(s.liste.any vorKommission)) = false := by
          refine Classical.byContradiction fun hv' => ?_
          apply hu
          exact hA.mpr (by
            have hv'' : s.liste.any vorKommission = false := by simpa using hv'
            intro t ht
            have h0 := List.any_eq_false.mp hv'' t ht
            exact (vorKommission_false_iff t).mp (by simpa using h0))
        have hvB : (!(s.liste.any vorKommissionB)) = false := by
          have : s.liste.any vorKommission = true := by simpa using hv
          obtain ⟨t, ht, hvt⟩ := List.any_eq_true.mp this
          have : s.liste.any vorKommissionB = true := by
            apply List.any_eq_true.mpr
            refine ⟨t, ht, ?_⟩
            obtain ⟨st, f⟩ := t
            cases st <;> simp_all [vorKommission, vorKommissionB]
          simp [this]
        simp [hv, hvB]
    have hall := hA.mp hu
    refine ⟨hall, ?_⟩
    refine Classical.byContradiction fun hno => ?_
    apply hne
    have hnoent : ∀ t ∈ s.liste, t.stand = .anerkannt := by
      intro t ht
      rcases hall t ht with h | h
      · exact h
      · exact absurd ⟨t, ht, h⟩ hno
    unfold gesamt gesamtEntfallZaehlt
    have hnot : s.liste.any (fun t => teilergebnis t == .gescheitert) = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [teilergebnis_erledigt_of t (hall t ht)]
    have h1 : s.liste.any vorKommission = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [(vorKommission_false_iff t).mpr (hall t ht)]
    have h2 : s.liste.any vorKommissionB = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [vorKommissionB, hnoent t ht]
    simp [hnot, h1, h2]
  · rintro ⟨hall, t0, ht0, he0⟩ hgl
    have hu : gesamt s = .anerkennungUnzulaessig := hA.mpr hall
    rw [hu] at hgl
    unfold gesamtEntfallZaehlt at hgl
    have hnot : s.liste.any (fun t => teilergebnis t == .gescheitert) = false := by
      apply List.any_eq_false.mpr
      intro t ht
      simp [teilergebnis_erledigt_of t (hall t ht)]
    have h2 : s.liste.any vorKommissionB = true :=
      List.any_eq_true.mpr ⟨t0, ht0, by simp [vorKommissionB, he0]⟩
    have hall' : s.liste.all (fun t => teilergebnis t == .erledigt) = true :=
      List.all_eq_true.mpr (fun t ht => by simp [teilergebnis_erledigt_of t (hall t ht)])
    simp [hnot, h2, hall'] at hgl

/-- Beispiele zum Abstand: Fremdsprache und Fachbereich entfallen, Deutsch und Mathematik anerkannt: Lesart A
    „unzulässig“, Lesart B „bestanden“. Sind alle vier anerkannt (keine entfallen), gehen beide Lesarten gleich aus
    („unzulässig“); mit einer abzulegenden Teilprüfung ebenso („läuft“). -/
example :
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .anerkennungUnzulaessig ∧
    gesamtEntfallZaehlt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .bestanden ∧
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩⟩ = .anerkennungUnzulaessig ∧
    gesamtEntfallZaehlt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩⟩ = .anerkennungUnzulaessig ∧
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.abzulegen, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ =
      gesamtEntfallZaehlt ⟨⟨.anerkannt, 0⟩, ⟨.abzulegen, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ := by
  decide

end AustrianLawLean.BRPG.AnerkennungAllaussagen
