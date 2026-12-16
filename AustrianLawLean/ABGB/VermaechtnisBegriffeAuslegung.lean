/-!
# Auslegung bestimmter Begriffe im Vermächtnis: Kinder, Verwandte, Dienstnehmer (§§ 681 bis 683 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 681 (`NOR40172910`), § 682 (`NOR40172911`), § 683 (`NOR40172912`). Die gesetzliche Erbfolge steht in `ABGB.Erbrecht`, die Verwandtschaft in `ABGB.Verwandtschaft`, die Erbeinsetzung mehrerer Personen (§ 555) steht in einem anderen Paket und ist hier nur im Text erwähnt; das Dienstverhältnis steht in `ABGB.DienstvertragBegriff`.

Zitate:
* **§ 681 ABGB** (Überschrift „9. Auslegung bestimmter Begriffe a) Kinder“): „Unter dem Wort Kinder werden, wenn der Verstorbene die Kinder eines anderen bedacht hat, nur dessen Söhne und Töchter, wenn er aber seine eigenen Kinder bedacht hat, auch die an deren Stelle tretenden Nachkommen verstanden, die beim Ableben des Verstorbenen schon gezeugt waren.“
* **§ 682 ABGB** („b) Verwandte“): „Ein ohne nähere Bestimmung für die Verwandten ausgesetztes Vermächtnis wird den nach der gesetzlichen Erbfolge nächsten Verwandten zugewendet. § 555 ist sinngemäß anzuwenden.“
* **§ 683 ABGB** („c) Dienstnehmer“): „Hat der Verstorbene seinen Dienstnehmern ein Vermächtnis hinterlassen und sie bloß durch das Dienstverhältnis bezeichnet, so wird vermutet, dass es diejenigen erhalten sollen, die im Zeitpunkt seines Ablebens in einem Dienstverhältnis zu ihm stehen.“

Zur sinngemäß anzuwendenden Bestimmung (RIS, abgefragt am 15. 12. 2026, nicht Gegenstand dieses Pakets): § 555 ABGB bestimmt, dass mehrere unbestimmt als Erben Eingesetzte zu gleichen Teilen erben.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 681 (2 Treffer, beide gelesen), § 682 (0 Treffer), § 683 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 681, OGH RS0012550** (`ECLI:AT:OGH0002:1936:RS0012550`, 2 Ob 959/36 u. a.; zuletzt 22. 4. 2009): »Die Auslegungsregel des § 681 ABGB gilt auch in Substitutionsfällen; der anzunehmende Wille des Erblassers ist unter Berücksichtigung dieser Auslegungsregel zu ermitteln.« **RS0009306** (`ECLI:AT:OGH0002:1981:RS0009306`, 5 Ob 638/81, 2 Ob 644/87; 25. 10. 1988) betrifft die Bedingungen eines Architektenwettbewerbs (»Kinder von Juroren«), die »nach dem Zweck der Regelung weit auszulegen« seien, sodass sie auch Stiefkinder umfassen; ob und wie § 681 dort herangezogen wurde, sagt der Rechtssatz nicht. Nicht modelliert.
* **§ 682 und § 683:** keine Rechtsprechung im RIS (0 Treffer).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 681 „nur dessen Söhne und Töchter“ (Kinder eines anderen) und „auch die an deren Stelle tretenden Nachkommen“ (eigene Kinder): Ob Adoptivkinder, Stiefkinder oder Wahlkinder „Söhne und Töchter“ sind, sagt § 681 nicht (RS0009306 betrifft einen anderen Text). Das Modell kennt nur Söhne und Töchter und die an ihre Stelle tretenden Nachkommen.
* § 681 „die beim Ableben des Verstorbenen schon gezeugt waren“: Der Relativsatz steht hinter „Nachkommen“; ob er sich auch auf die Kinder selbst bezieht, sagt der Wortlaut nicht ausdrücklich. Das Modell bezieht ihn nur auf die an Stelle tretenden Nachkommen. Ein Nachkomme, der beim Ableben nicht gezeugt war, ist vom „auch“-Teil nicht erfasst; ob er sonst vom Wort „Kinder“ gedeckt ist, sagt § 681 nicht (keine Aussage, nie „nein“).
* § 681 „an deren Stelle tretenden“: ob jemand an die Stelle tritt (Vorversterben, Ausschlagung, Erbunwürdigkeit), ist hier Tatsache; § 681 sagt nicht, in welchen Fällen.
* § 682 „ohne nähere Bestimmung“: Ob ein Hinweis wie „meine Nichten und Neffen“ schon eine nähere Bestimmung ist, sagt der Wortlaut nicht; das Modell nimmt sie als Tatsache (Eingabe, Annahme: keine Wertung, obwohl es eine Auslegungsfrage ist).
* § 682 „den nach der gesetzlichen Erbfolge nächsten Verwandten“: Ob „nächste“ nach dem Grad der Verwandtschaft oder nach der Ordnung der gesetzlichen Erbfolge (Linien) zu verstehen ist, sagt der Wortlaut nicht ausdrücklich; die Wendung „nach der gesetzlichen Erbfolge“ spricht für die Ordnung der Erbfolge. Das Modell lässt den Rang als Eingabe (kleiner heißt näher) und hängt von der Wahl des Aufrufers ab. Ehegatten sind nicht Verwandte im Sinn der Norm; ob sie hier mitgemeint sind, sagt § 682 nicht, das Modell führt sie nicht.
* § 682 Satz 2 „§ 555 ist sinngemäß anzuwenden“: § 555 regelt die unbestimmt eingesetzten Erben („zu gleichen Teilen“). Das Modell liest „sinngemäß“ so, dass mehrere gleich nahe Verwandte zu gleichen Teilen bedacht werden; die Rundung bei Beträgen (Rest) steht nicht im Gesetz.
* § 683 „bloß durch das Dienstverhältnis bezeichnet“: Wenn die Dienstnehmer auch anders bezeichnet sind (Namen, Funktion), greift die Vermutung nicht (keine Aussage). Nach dem Wortlaut gilt die Vermutung für die Dienstnehmer im Zeitpunkt des Ablebens; über früher Ausgeschiedene sagt § 683 nichts ausdrücklich, das Modell gibt dafür keine Aussage aus und schließt sie nicht aus.

## Befunde

* **Kinder (`fremde_kinder_nur_soehne_toechter`, `eigene_kinder_nachkomme_gezeugt`, `eigene_kinder_nachkomme_ungezeugt_keine_aussage`, `soehne_toechter_immer_erfasst`, `beispiel_681`):** Bei den Kindern eines anderen sind nur Söhne und Töchter gemeint; bei eigenen Kindern auch die an ihre Stelle tretenden Nachkommen, die beim Ableben schon gezeugt waren; für später Gezeugte trifft § 681 keine Aussage.
* **Verwandte (`naechste_gdw`, `naechste_nie_leer`, `ohne_nahere_bestimmung_naechste`, `ohne_verwandte_keine_aussage`, `gleiche_teile_summe_hoechstens`, `beispiel_682`):** Ein Vermächtnis für „die Verwandten“ geht ohne nähere Bestimmung an die nächsten nach der Erbfolge, bei mehreren zu gleichen Teilen; mit näherer Bestimmung (oder ohne Verwandte) trifft § 682 keine Aussage.
* **Dienstnehmer (`dienstnehmer_vermutet`, `dienstnehmer_ausgeschieden_keine_aussage`, `dienstnehmer_anders_bezeichnet_keine_aussage`, `beispiel_683`):** Sind die Dienstnehmer bloß durch das Dienstverhältnis bezeichnet, wird vermutet, dass es die im Zeitpunkt des Ablebens Beschäftigten erhalten sollen.

**Annahmen:** Alle Eingaben sind Tatsachen (Zeugung beim Ableben, nähere Bestimmung, Dienstverhältnis beim Ableben, Rang), ohne Voreinstellung. „Vermutet“ ist als Regel für den Fall ohne abweichenden Beweis modelliert, nicht als Beweisregel. Der Rang in der Erbfolge ist eine Zahl, die der Aufrufer aus der gesetzlichen Erbfolge bestimmt (`ABGB.Erbrecht`); die Beträge sind ganze Cent, die Teilung rundet ab.

## Nicht modelliert

* § 681: die Begriffe Sohn und Tochter im Einzelnen (Abstammung, Adoption), „an deren Stelle tretend“ (Eintrittsrecht), das Wort „Kinder“ in anderen Zusammenhängen (RS0009306).
* § 682: die Bestimmung des Ranges aus der gesetzlichen Erbfolge (Parentelen, `ABGB.Erbrecht`), Ehegatten und Lebensgefährten, die Rundung beim Teilen (ein Rest in Cent), die „nähere Bestimmung“ im Einzelnen.
* § 683: der Begriff des Dienstverhältnisses (`ABGB.DienstvertragBegriff`), die Bezeichnung der Dienstnehmer im Einzelnen, ausgeschiedene Dienstnehmer, Karenzierte und Ruhende, die Gegenbeweise gegen die Vermutung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 681, 682, 683 ABGB, OGH RS0012550, RS0009306 | `fremde_kinder_nur_soehne_toechter`, `naechste_gdw`, `naechste_nie_leer`, `gleiche_teile_summe_hoechstens`

namespace AustrianLawLean.ABGB.VermaechtnisBegriffeAuslegung

/-! ## § 681: Kinder -/

/-- Wessen Kinder der Verstorbene bedacht hat (§ 681). -/
inductive Bedachte where
  /-- Die Kinder eines anderen. -/
  | kinderEinesAnderen
  /-- Seine eigenen Kinder. -/
  | eigeneKinder
  deriving DecidableEq, Repr

/-- Die Person, bei der gefragt wird, ob sie unter das Wort „Kinder“ fällt. -/
inductive Person where
  /-- Ein Sohn oder eine Tochter. -/
  | sohnOderTochter
  /-- Ein Nachkomme, der an die Stelle eines Kindes tritt; mit der Tatsache, ob er beim Ableben des Verstorbenen schon gezeugt war. -/
  | nachkommeAnStelle (beimAblebenSchonGezeugt : Bool)
  deriving DecidableEq, Repr

/-- § 681 ABGB: Wird die Person vom Wort „Kinder“ erfasst? Bei den Kindern eines anderen nur Söhne und Töchter (some true für sie, some false für Nachkommen); bei eigenen Kindern auch die an deren Stelle tretenden Nachkommen, die beim Ableben schon gezeugt waren (some true); für später gezeugte Nachkommen trifft § 681 keine Aussage (none). -/
def kinderErfasst (b : Bedachte) (p : Person) : Option Bool :=
  match b, p with
  | _, .sohnOderTochter => some true
  | .kinderEinesAnderen, .nachkommeAnStelle _ => some false
  | .eigeneKinder, .nachkommeAnStelle gezeugt => if gezeugt then some true else none

/-- **Befund (§ 681):** Bei den Kindern eines anderen sind „nur“ Söhne und Töchter erfasst; ein an die Stelle tretender Nachkomme ist es nie. -/
theorem fremde_kinder_nur_soehne_toechter (p : Person) :
    kinderErfasst .kinderEinesAnderen p = some (decide (p = .sohnOderTochter)) := by
  cases p with
  | sohnOderTochter => rfl
  | nachkommeAnStelle g => simp [kinderErfasst]

/-- **Befund (§ 681):** Bei eigenen Kindern ist ein an die Stelle tretender, beim Ableben schon gezeugter Nachkomme erfasst. -/
theorem eigene_kinder_nachkomme_gezeugt : kinderErfasst .eigeneKinder (.nachkommeAnStelle true) = some true := rfl

/-- **Befund (§ 681):** Für einen beim Ableben noch nicht gezeugten Nachkommen trifft die Norm keine Aussage; er gilt nicht als „nicht erfasst“. -/
theorem eigene_kinder_nachkomme_ungezeugt_keine_aussage : kinderErfasst .eigeneKinder (.nachkommeAnStelle false) = none := rfl

/-- **Befund (§ 681):** Söhne und Töchter sind in beiden Fällen erfasst. -/
theorem soehne_toechter_immer_erfasst (b : Bedachte) : kinderErfasst b .sohnOderTochter = some true := by
  cases b <;> rfl

/-- Nicht-Leerheit: Vermacht jemand „den Kindern der Schwester“: Enkelkinder der Schwester sind nicht gemeint (some false). Vermacht er „meinen Kindern“: ein Enkel, an die Stelle eines vorverstorbenen Kindes tretend und beim Ableben schon gezeugt, ist gemeint; ein erst danach gezeugter Enkel: keine Aussage. -/
theorem beispiel_681 :
    kinderErfasst .kinderEinesAnderen .sohnOderTochter = some true ∧ kinderErfasst .kinderEinesAnderen (.nachkommeAnStelle true) = some false ∧
    kinderErfasst .eigeneKinder (.nachkommeAnStelle true) = some true ∧ kinderErfasst .eigeneKinder (.nachkommeAnStelle false) = none := by
  decide

/-! ## § 682: Verwandte -/

/-- Ein Verwandter mit seinem Rang in der gesetzlichen Erbfolge (kleiner heißt näher). -/
structure Verwandter where
  /-- Kennung der Person. -/
  kennung : Nat
  /-- Rang nach der gesetzlichen Erbfolge; kleiner heißt näher. -/
  rang : Nat
  deriving DecidableEq, Repr

/-- Die nach der gesetzlichen Erbfolge nächsten Verwandten: jene, die keinem anderen im Rang nachstehen. Gibt es mehrere gleichen Ranges, sind es alle. -/
def naechste (vs : List Verwandter) : List Verwandter :=
  vs.filter fun v => vs.all fun w => decide (v.rang ≤ w.rang)

/-- § 682 Satz 1 ABGB: Wem wird ein „ohne nähere Bestimmung für die Verwandten“ ausgesetztes Vermächtnis zugewendet? Den nächsten Verwandten. Gibt es eine nähere Bestimmung oder gar keinen Verwandten (die Liste ist leer), trifft § 682 keine Aussage (none); „keine Empfänger“ wird nicht behauptet. -/
def empfaenger (nahereBestimmung : Bool) (vs : List Verwandter) : Option (List Verwandter) :=
  if nahereBestimmung then none
  else match naechste vs with
    | [] => none
    | l => some l

/-- § 682 Satz 2 mit § 555 ABGB (sinngemäß): der Anteil eines der gleich nahen Verwandten an einem Betrag (ganze Cent, abgerundet). -/
def gleicheTeile (betrag : Nat) (nae : List Verwandter) : Nat := betrag / nae.length

/-- **Befund (§ 682):** Ein Verwandter ist genau dann unter den nächsten, wenn er in der Liste steht und kein anderer näher ist. -/
theorem naechste_gdw (vs : List Verwandter) (v : Verwandter) :
    v ∈ naechste vs ↔ v ∈ vs ∧ ∀ w ∈ vs, v.rang ≤ w.rang := by
  simp [naechste, List.mem_filter, List.all_eq_true]

/-- Hilfssatz: Jede nicht leere Liste von Verwandten hat einen, dem keiner im Rang vorgeht. -/
theorem kleinster_rang (l : List Verwandter) (h : l ≠ []) : ∃ x ∈ l, ∀ w ∈ l, x.rang ≤ w.rang := by
  induction l with
  | nil => exact absurd rfl h
  | cons a t ih =>
    by_cases ht : t = []
    · subst ht
      exact ⟨a, by simp, by simp⟩
    · obtain ⟨x, hx, hmin⟩ := ih ht
      by_cases hax : a.rang ≤ x.rang
      · refine ⟨a, by simp, ?_⟩
        intro w hw
        rcases List.mem_cons.mp hw with rfl | hw
        · exact Nat.le_refl _
        · exact Nat.le_trans hax (hmin w hw)
      · refine ⟨x, List.mem_cons_of_mem _ hx, ?_⟩
        intro w hw
        rcases List.mem_cons.mp hw with rfl | hw
        · omega
        · exact hmin w hw

/-- **Befund (§ 682):** Gibt es überhaupt einen Verwandten, gibt es auch nächste (die Menge der nächsten ist dann nicht leer). -/
theorem naechste_nie_leer (vs : List Verwandter) (h : vs ≠ []) : naechste vs ≠ [] := by
  intro hne
  obtain ⟨x, hx, hmin⟩ := kleinster_rang vs h
  have : x ∈ naechste vs := (naechste_gdw _ _).2 ⟨hx, hmin⟩
  rw [hne] at this
  exact absurd this (by simp)

/-- **Befund (§ 682):** Ohne nähere Bestimmung gehen die Vermächtnisse an die nächsten Verwandten, wenn es welche gibt. -/
theorem ohne_nahere_bestimmung_naechste (vs : List Verwandter) (h : vs ≠ []) : empfaenger false vs = some (naechste vs) := by
  have hne := naechste_nie_leer vs h
  simp only [empfaenger]
  cases hn : naechste vs with
  | nil => exact absurd hn hne
  | cons a t => simp

/-- **Befund (§ 682):** Gibt es keine Verwandten, trifft § 682 keine Aussage; es wird weder ein Empfänger noch „niemand“ festgestellt. -/
theorem ohne_verwandte_keine_aussage : empfaenger false [] = none := rfl

/-- **Befund (§ 682):** Mit näherer Bestimmung trifft § 682 keine Aussage. -/
theorem mit_naherer_bestimmung_keine_aussage (vs : List Verwandter) : empfaenger true vs = none := rfl

/-- **Befund (§ 682 Satz 2, § 555):** Die gleichen Teile ergeben zusammen höchstens den Betrag; ein Rest in Cent bleibt, wenn die Teilung nicht aufgeht. -/
theorem gleiche_teile_summe_hoechstens (betrag : Nat) (nae : List Verwandter) :
    nae.length * gleicheTeile betrag nae ≤ betrag := by
  simp only [gleicheTeile]
  exact Nat.mul_div_le betrag nae.length

/-- Nicht-Leerheit: Hinterlässt der Verstorbene Kinder (Rang 1) und Geschwister (Rang 3), erhalten die Kinder das Vermächtnis „für die Verwandten“; sind es zwei Kinder, zu je der Hälfte von 10 000 Euro (in Cent). Mit näherer Bestimmung oder ohne Verwandte trifft § 682 keine Aussage. -/
theorem beispiel_682 :
    empfaenger false [⟨1, 1⟩, ⟨2, 1⟩, ⟨3, 3⟩] = some [⟨1, 1⟩, ⟨2, 1⟩] ∧
    gleicheTeile 1000000 [⟨1, 1⟩, ⟨2, 1⟩] = 500000 ∧ empfaenger true [⟨1, 1⟩] = none ∧
    empfaenger false [⟨3, 3⟩] = some [⟨3, 3⟩] ∧ empfaenger false [] = none := by
  decide

/-! ## § 683: Dienstnehmer -/

/-- § 683 ABGB: Wird vermutet, dass die Person das Vermächtnis erhalten soll? Hat der Verstorbene seinen Dienstnehmern ein Vermächtnis hinterlassen und sie bloß durch das Dienstverhältnis bezeichnet, ja für die im Zeitpunkt des Ablebens in einem Dienstverhältnis zu ihm Stehenden. Für alle anderen Fälle (anders bezeichnet, nicht im Dienstverhältnis beim Ableben) trifft § 683 keine Aussage (none). -/
def erhaeltVermutet (blossDurchDienstverhaeltnisBezeichnet imDienstverhaeltnisBeiAbleben : Bool) : Option Bool :=
  if blossDurchDienstverhaeltnisBezeichnet && imDienstverhaeltnisBeiAbleben then some true else none

/-- **Befund (§ 683):** Wer beim Ableben im Dienstverhältnis steht, erhält das nur durch das Dienstverhältnis bezeichnete Vermächtnis vermutlich. -/
theorem dienstnehmer_vermutet : erhaeltVermutet true true = some true := rfl

/-- **Befund (§ 683):** Für einen beim Ableben nicht mehr Beschäftigten trifft die Norm keine Aussage; er gilt nicht als ausgeschlossen. -/
theorem dienstnehmer_ausgeschieden_keine_aussage : erhaeltVermutet true false = none := rfl

/-- **Befund (§ 683):** Sind die Dienstnehmer anders als bloß durch das Dienstverhältnis bezeichnet, trifft die Norm keine Aussage. -/
theorem dienstnehmer_anders_bezeichnet_keine_aussage (b : Bool) : erhaeltVermutet false b = none := by
  simp [erhaeltVermutet]

/-- Nicht-Leerheit: Der beim Ableben beschäftigte Arbeiter erhält vermutlich das Vermächtnis „an meine Dienstnehmer“; der vor einem Jahr ausgeschiedene: keine Aussage; wurden die Dienstnehmer namentlich bezeichnet: keine Aussage. -/
theorem beispiel_683 :
    erhaeltVermutet true true = some true ∧ erhaeltVermutet true false = none ∧ erhaeltVermutet false true = none ∧
    erhaeltVermutet false false = none := by
  decide

end AustrianLawLean.ABGB.VermaechtnisBegriffeAuslegung
