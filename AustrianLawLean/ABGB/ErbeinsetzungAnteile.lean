import AustrianLawLean.Grundlagen.Wertung

/-!
# Erbeinsetzung: einziger Erbe, mehrere Erben, bestimmte und unbestimmte Anteile (§§ 554 bis 559 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neuntes Hauptstück „Gewillkürte Erbfolge“: § 554 (`NOR40172836`, „Einsetzung eines einzigen Erben“), § 555 (`NOR40172790`, „Einsetzung mehrerer Erben“), § 556 (`NOR40172837`), § 557 (`NOR40172838`, „Bestimmte und unbestimmte Einsetzung nebeneinander“), § 558 (`NOR40172839`), § 559 (`NOR40172840`, „Erbeinsetzung mehrerer Personen zu unbestimmten Anteilen“). Die Anwachsung bei Wegfall eines Erben (§§ 560, 563) steht in `ABGB.ErbeinsetzungAnwachsung`, die Quoten der gesetzlichen Erbfolge in `ABGB.Erbrecht`, die Abgrenzung von Erbeinsetzung und Vermächtnis (§ 535) in `ABGB.ErbrechtBegriffeTitel`.

Zitate:
* **§ 554 ABGB:** „Hat der Verstorbene nur eine Person unbestimmt, also ohne ihren Erbteil festzulegen, als Erben eingesetzt, so erhält sie die gesamte Verlassenschaft. Hat er einer Person nur einen bestimmten Erbteil zugedacht, so fällt der übrige Teil an die gesetzlichen Erben.“
* **§ 555 ABGB:** „Hat der Verstorbene mehrere Personen unbestimmt als Erben eingesetzt, so erben sie zu gleichen Teilen.“
* **§ 556 ABGB:** „Hat der Verstorbene mehrere Personen als Erben zu bestimmten, die Verlassenschaft nicht erschöpfenden Erbteilen eingesetzt, so fällt der übrige Teil an die gesetzlichen Erben. Hat der Verstorbene die Erben zur gesamten Verlassenschaft berufen, so schließt dies im Zweifel das gesetzliche Erbrecht aus, selbst wenn der Verstorbene sich verrechnet oder die Erbstücke unvollständig aufgezählt hat.“
* **§ 557 ABGB:** „Hat der Verstorbene nur den Anteil eines oder mehrerer Erben bestimmt, die Anteile der übrigen Erben aber nicht, so erhalten diese den Rest zu gleichen Teilen.“
* **§ 558 ABGB:** „Wenn danach für einen unbestimmt eingesetzten Erben nichts übrig bleibt, muss für ihn von sämtlichen bestimmten Teilen der anderen Erben verhältnismäßig so viel abgezogen werden, dass er den gleichen Anteil erhält wie der am geringsten bedachte Erbe.“
* **§ 559 ABGB:** „Sind unter mehreren unbestimmt eingesetzten Erben auch solche Personen, die nach der gesetzlichen Erbfolge als eine Person anzusehen sind (etwa die Kinder des einen Bruders gegenüber dem anderen Bruder des Verstorbenen), so gelten sie im Zweifel auch bei testamentarischer Einsetzung als eine Person. Hat der Verstorbene als Erben bestimmbare Personen eingesetzt, so wird vermutet, dass er sie nebeneinander zu einzelnen Anteilen als Erben einsetzen wollte. Wird eine Mehrheit unbestimmbarer Personen eingesetzt, so ist sie im Zweifel als eine Person zu betrachten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 554 (7 Treffer, alle gelesen), § 555 (8 Treffer, alle gelesen), § 556 (5 Treffer, alle gelesen), § 557 (1 Treffer, gelesen), § 558 (0 Treffer), § 559 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Die gelesenen Rechtssätze sind alle nach 2012 ergangen und zu den §§ 554 ff idF ErbRÄG 2015 oder (zu RS0012375) zum damaligen § 562.
* **§§ 554, 556, 557, OGH RS0128893** (`ECLI:AT:OGH0002:2013:RS0128893`, 2Ob251/12v, 25. 4. 2013): »Bei der Einsetzung von Erben ist grundsätzlich zwischen der unbestimmten, die nach § 554 Satz 1 ABGB die gesetzliche Erbfolge ausschließt, und der bestimmten Erbeinsetzung, bei der der Testamentserbe neben den gesetzlichen Erben zum Zuge kommt, zu unterscheiden.« Das Modell führt es als `gesetzlichRest` (ohne unbestimmte Erben möglich, mit ihnen nie).
* **§§ 554, 556, OGH RS0128894** (`ECLI:AT:OGH0002:2013:RS0128894`, 2Ob251/12v, 25. 4. 2013): »Mehrere auf bestimmte Quoten oder gemeinsam auf eine Quote eingesetzte Erben teilen entsprechend § 554 Satz 2 ABGB mit den gesetzlichen Erben, wenn der Erblasser nicht über den gesamten Nachlass verfügt hat. Wollte der Erblasser hingegen über den gesamten Nachlass verfügen, hat er sich aber verrechnet, schließt dies die gesetzlichen Erben aus und die Quoten der Testamentserben erhöhen sich proportional.« Das Modell führt es als `Lesart556.rechtsprechung`. Siehe Spannungen.
* **§§ 554, 560, 562 (alt), OGH RS0012375** (`ECLI:AT:OGH0002:1984:RS0012375`, 7 Ob 663/84, zuletzt 2Ob251/12v, 2013): Eine Ersteinsetzung zu gleichen Teilen sei dann eine bestimmte im Sinne des § 562 ABGB, wenn die Quoten ziffernmäßig („hier »je ein Drittel«“) festgesetzt sind. Das Modell nimmt die Einordnung bestimmt oder unbestimmt als Eingabe (bestimmte, unbestimmte).
* **§§ 554, 555, 577, 594, OGH RS0128895, RS0128897, RS0128898, RS0128896** (je gelesen, 2Ob251/12v, 4Ob110/14a): Zeugnis über die Erbeinsetzung bei mündlichem Testament und Zeugen, die zugleich Erben sind. Nicht modelliert.
* **§§ 535, 550, 555, OGH RS0127905, RS0127906, RS0127907, RS0127908, RS0127914** (je gelesen, 2Ob41/11k, 2012): Teilungsanordnung und Vorausvermächtnis; insbesondere ändere eine Teilungsanordnung nichts an den Erbquoten (RS0127907). Nicht modelliert.
* **§ 556, OGH RS0012434** (gelesen): Beweislast der Testierunfähigkeit. Nicht modelliert.
* **§ 559, OGH RS0015371** (`ECLI:AT:OGH0002:1950:RS0015371`, 2Ob572/50, 1950): Die Bezirksverwaltungsbehörde sei zur Abgabe von Erbserklärungen für die Armen einer Gemeinde ihres Sprengels legitimiert. Für die Zählung der Personen nach § 559 nicht verwertet.
* **§ 558:** Kein Rechtssatz gefunden.

## Spannungen

### § 556: Rest bei einer Verfügung über die gesamte Verlassenschaft
**Art:** Ergänzung

**Wortlaut:** § 556 „Hat der Verstorbene die Erben zur gesamten Verlassenschaft berufen, so schließt dies im Zweifel das gesetzliche Erbrecht aus, selbst wenn der Verstorbene sich verrechnet oder die Erbstücke unvollständig aufgezählt hat.“ (`NOR40172837`)

**Rechtsprechung:** OGH RS0128894 (2Ob251/12v, 25. 4. 2013): »Wollte der Erblasser hingegen über den gesamten Nachlass verfügen, hat er sich aber verrechnet, schließt dies die gesetzlichen Erben aus und die Quoten der Testamentserben erhöhen sich proportional.«

**Modell:** Der Wortlaut schließt das gesetzliche Erbrecht aus, sagt aber nicht, wer den ungeregelten Rest erhält (`Lesart556.wortlaut` gibt in diesem Fall kein Ergebnis, `none`). Die Rechtsprechung erhöht die bestimmten Quoten proportional (`Lesart556.rechtsprechung` gibt die Aufteilung mit dem Summenzähler als Nenner). Die Lesarten gehen genau dann auseinander, wenn nur bestimmte Erben eingesetzt sind, ihre Teile die Verlassenschaft nicht erschöpfen und der Erblasser über die gesamte Verlassenschaft verfügen wollte (`lesarten_556_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 554 sagt „unbestimmt, also ohne ihren Erbteil festzulegen“; die Einordnung einer Zuwendung als bestimmt oder unbestimmt (etwa „zu gleichen Teilen“, RS0012375) ist eine Auslegungsfrage, die das Modell als Eingabe nimmt.
* § 556 sagt „im Zweifel“; die Ermittlung, ob der Erblasser über die gesamte Verlassenschaft verfügen wollte, nimmt das Modell als Eingabe (`gesamt`).
* § 556 sagt „sich verrechnet“; wenn die bestimmten Teile die Verlassenschaft übersteigen (ohne unbestimmte Erben), sagt der Wortlaut nicht, wie gekürzt wird, und die gelesenen Rechtssätze äußern sich nur zum Fall zu geringer Quoten. Das Modell gibt dann kein Ergebnis.
* § 558 sagt „verhältnismäßig so viel abgezogen“; wie die Verhältnisse gerundet werden, sagt der Wortlaut nicht. Das Modell rechnet in ganzen Zählern über einem gemeinsamen Nenner und ändert den Nenner, statt zu runden.
* § 559 sagt „im Zweifel“ und „vermutet“; die Gruppeneinordnung nimmt das Modell als Eingabe. Ob die Vermutung widerlegt ist (der Verstorbene hat anderes gewollt), nimmt es ebenfalls als Eingabe; ist sie widerlegt, nennt es keine Zahl.

## Befunde

* **§ 554 Satz 1: Eine einzige unbestimmt eingesetzte Person erhält die gesamte Verlassenschaft (`einziger_erbe_alles`).**
* **§ 554 Satz 2, § 556 Satz 1: Bestimmte Teile, die die Verlassenschaft nicht erschöpfen, lassen den Rest an die gesetzlichen Erben fallen, außer der Erblasser wollte über die gesamte Verlassenschaft verfügen (`rest_an_gesetzliche`, `lesarten_556_weichen_ab`).**
* **§ 555: Mehrere unbestimmt eingesetzte Personen erben zu gleichen Teilen (`gleiche_teile`).**
* **§ 557: Neben bestimmten Teilen erhalten die unbestimmt Eingesetzten den Rest zu gleichen Teilen; das gesetzliche Erbrecht ist dann ausgeschlossen (`unbestimmte_erhalten_rest`, `mit_unbestimmten_kein_gesetzlicher_rest`).**
* **§ 558: Bleibt nichts übrig, erhält jeder unbestimmt Eingesetzte so viel wie der am geringsten bedachte Erbe, und die bestimmten Teile verringern sich im gleichen Verhältnis; Grenze zwischen § 557 und § 558 ist, dass die bestimmten Teile genau die Verlassenschaft erreichen (`unbestimmter_gleich_geringster`, `unbestimmter_hoechstens_jeder`, `bestimmte_sinken`, `beispiele_557_558`).**
* **Summe: In jedem Fall mit Ergebnis ergeben die Zähler zusammen genau den Nenner (`summe_gleich_nenner`).**
* **§ 559: Eine Gruppe nach dem Gesetz als eine Person angesehener Personen zählt einmal, bestimmbare Personen einzeln, eine unbestimmbare Mehrheit einmal im Zweifel beziehungsweise nach der Vermutung; ist sie widerlegt, kennt das Modell die Zahl nicht (`kopfzahl_eine_person`, `kopfzahl_bestimmbar`, `kopfzahl_mehrheit`, `widerlegte_vermutung_keine_zahl`, `personen_bekannt_gdw`).**
* **Nicht-Leerheit:** `beispiele_554_556`, `beispiele_557_558`, `beispiele_559` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Erbteile haben einen gemeinsamen Nenner `d` (positiv); die bestimmten Erbteile sind positive Zähler über `d`. (2) Die Aufteilung wird als Zähler über einem Nenner ausgegeben, der vom Eingabenenner abweichen kann; es wird nicht gerundet. (3) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (4) Das Ergebnis `none` heißt, dass das Modell den Fall nicht entscheidet (keine Erben oder Teile über der Verlassenschaft ohne unbestimmte Erben, oder in der Lesart des Wortlauts der Rest bei Verfügung über die gesamte Verlassenschaft).

## Nicht modelliert

* § 554 bis 558: die Erbeinsetzung als Gegenstück zum Vermächtnis (siehe `ABGB.ErbrechtBegriffeTitel`), das Anwachsen und der Ersatzerbe (siehe `ABGB.ErbeinsetzungAnwachsung`), die Teilungsanordnung (RS0127905 bis RS0127914), das mündliche Testament mit Zeugen (RS0128895 bis RS0128898), die Quoten der gesetzlichen Erben, an die der Rest fällt (siehe `ABGB.Erbrecht`).
* § 559: die Anwendung der Zählung auf konkrete Personengruppen und die Ermittlung, wer bestimmbar ist; das Modell zählt nur.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 554 bis 559 ABGB (Erbeinsetzung: einziger Erbe, mehrere Erben, bestimmte und unbestimmte Anteile), OGH RS0128893, RS0128894 | `einziger_erbe_alles`, `rest_an_gesetzliche`, `lesarten_556_weichen_ab`, `gleiche_teile`, `unbestimmte_erhalten_rest`, `mit_unbestimmten_kein_gesetzlicher_rest`, `unbestimmter_gleich_geringster`, `unbestimmter_hoechstens_jeder`, `bestimmte_sinken`, `summe_gleich_nenner`

namespace AustrianLawLean.ABGB.ErbeinsetzungAnteile

/-! ## Hilfen -/

/-- Das Minimum einer Liste natürlicher Zahlen (für die leere Liste null). -/
def kleinster : List Nat → Nat
  | [] => 0
  | a :: r => r.foldl min a

/-- Das Minimum der leeren Liste ist null (Festlegung ohne rechtliche Bedeutung; die Aufteilung ruft es nur bei nichtleeren Listen mit positivem Nenner auf). -/
theorem kleinster_nil : kleinster [] = 0 := rfl

/-- Der Anfangswert einer Minimumsfaltung ist eine obere Schranke des Ergebnisses. -/
theorem foldl_min_le_init (r : List Nat) (a : Nat) : r.foldl min a ≤ a := by
  induction r generalizing a with
  | nil => exact Nat.le_refl a
  | cons b r ih => exact Nat.le_trans (ih (min a b)) (Nat.min_le_left a b)

/-- Jedes Listenelement ist eine untere Schranke gegenüber dem Ergebnis der Minimumsfaltung. -/
theorem foldl_min_le_mem (r : List Nat) (a x : Nat) (h : x ∈ r) : r.foldl min a ≤ x := by
  induction r generalizing a with
  | nil => simp at h
  | cons b r ih =>
    rcases List.mem_cons.mp h with hb | hr
    · subst hb
      exact Nat.le_trans (foldl_min_le_init r (min a x)) (Nat.min_le_right a x)
    · exact ih (min a b) hr

/-- Das Ergebnis der Minimumsfaltung ist der Anfangswert oder ein Listenelement. -/
theorem foldl_min_mem (r : List Nat) (a : Nat) : r.foldl min a = a ∨ r.foldl min a ∈ r := by
  induction r generalizing a with
  | nil => exact Or.inl rfl
  | cons b r ih =>
    rcases ih (min a b) with h | h
    · by_cases hab : a ≤ b
      · exact Or.inl (by simp only [List.foldl_cons]; rw [h]; exact Nat.min_eq_left hab)
      · exact Or.inr (by
          simp only [List.foldl_cons]
          rw [h, Nat.min_eq_right (Nat.le_of_not_le hab)]
          exact List.mem_cons_self)
    · exact Or.inr (by simp only [List.foldl_cons]; exact List.mem_cons_of_mem _ h)

/-- Das Minimum einer nichtleeren Liste ist ein Element der Liste. -/
theorem kleinster_mem (b : List Nat) (h : b ≠ []) : kleinster b ∈ b := by
  cases b with
  | nil => exact absurd rfl h
  | cons a r =>
    show r.foldl min a ∈ a :: r
    rcases foldl_min_mem r a with h1 | h1
    · rw [h1]; exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ h1

/-- Das Minimum ist höchstens jedes Listenelement. -/
theorem kleinster_le (b : List Nat) (x : Nat) (h : x ∈ b) : kleinster b ≤ x := by
  cases b with
  | nil => simp at h
  | cons a r =>
    show r.foldl min a ≤ x
    rcases List.mem_cons.mp h with h1 | h1
    · subst h1; exact foldl_min_le_init r x
    · exact foldl_min_le_mem r a x h1

/-! ## Die Aufteilung nach den §§ 554 bis 558 -/

/-- Die Aufteilung als Zähler über einem gemeinsamen Nenner. -/
structure Aufteilung where
  /-- Der gemeinsame Nenner aller Teile. -/
  nenner : Nat
  /-- Die Zähler der bestimmt eingesetzten Erben, in der Reihenfolge der Eingabe. -/
  bestimmte : List Nat
  /-- Der Zähler je unbestimmt eingesetztem Erben (alle gleich). -/
  unbestimmt : Nat
  /-- Der Zähler des Rests, der an die gesetzlichen Erben fällt. -/
  gesetzlichRest : Nat
  deriving DecidableEq, Repr

/-- Lesarten zum Rest bei Verfügung über die gesamte Verlassenschaft (siehe Spannungen). -/
inductive Lesart556 where
  /-- Wortlaut: das gesetzliche Erbrecht ist ausgeschlossen, mehr sagt § 556 nicht. -/
  | wortlaut
  /-- OGH RS0128894: die bestimmten Quoten erhöhen sich proportional. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Aufteilung der Verlassenschaft nach den §§ 554 bis 558 bei Nenner `d`, bestimmten Zählern `b`, `m` unbestimmt eingesetzten Erben und der Angabe, ob der Erblasser über die gesamte Verlassenschaft verfügen wollte. Ohne unbestimmte Erben: erschöpfen die Teile die Verlassenschaft, bleibt es dabei; bleibt ein Rest, fällt er an die gesetzlichen Erben (§§ 554, 556), außer der Erblasser wollte über die gesamte Verlassenschaft verfügen (Lesart der Rechtsprechung: proportionale Erhöhung). Mit unbestimmten Erben: bleibt ein Rest, erhalten sie ihn zu gleichen Teilen (§ 557), sonst erhalten sie so viel wie der am geringsten bedachte (§ 558). `none`, wenn das Modell den Fall nicht entscheidet. -/
def aufteilen (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (gesamt : Bool) : Option Aufteilung :=
  if m = 0 then
    if b = [] then none
    else if b.sum = d then some ⟨d, b, 0, 0⟩
    else if b.sum < d then
      if gesamt then
        match l with
        | .wortlaut => none
        | .rechtsprechung => some ⟨b.sum, b, 0, 0⟩
      else some ⟨d, b, 0, d - b.sum⟩
    else none
  else
    if b.sum < d then some ⟨m * d, b.map (· * m), d - b.sum, 0⟩
    else some ⟨b.sum + m * kleinster b, b, kleinster b, 0⟩

/-- Die Summe der mit einem Faktor multiplizierten Zähler. -/
theorem sum_map_mul (b : List Nat) (m : Nat) : (b.map (· * m)).sum = b.sum * m := by
  induction b with
  | nil => simp
  | cons x r ih => simp [List.sum_cons, ih, Nat.add_mul]

/-- **Befund (Summe):** In jedem Fall mit Ergebnis ergeben die Zähler der bestimmten und unbestimmten Erben und der Rest der gesetzlichen Erben zusammen genau den Nenner. -/
theorem summe_gleich_nenner (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (g : Bool) (a : Aufteilung)
    (h : aufteilen l d b m g = some a) :
    a.bestimmte.sum + m * a.unbestimmt + a.gesetzlichRest = a.nenner := by
  unfold aufteilen at h
  split at h
  · rename_i hm
    subst hm
    split at h
    · simp at h
    · split at h
      · rename_i h1
        cases h
        simp [h1]
      · split at h
        · split at h
          · split at h
            · simp at h
            · cases h; simp
          · rename_i h2
            cases h
            simp only [Nat.mul_zero, Nat.add_zero]
            omega
        · simp at h
  · split at h
    · rename_i h2
      cases h
      simp only [sum_map_mul, Nat.add_zero]
      obtain ⟨k, rfl⟩ : ∃ k, d = b.sum + k := ⟨d - b.sum, by omega⟩
      rw [Nat.add_sub_cancel_left, Nat.mul_add, Nat.mul_comm m b.sum]
    · cases h
      simp [Nat.add_comm]

/-- **Befund (§ 554 Satz 1, § 555, Grenze m = 1):** Ohne bestimmte Teile erhalten die `m ≥ 1` unbestimmt eingesetzten Erben gleiche Teile und das gesetzliche Erbrecht ist ausgeschlossen. -/
theorem gleiche_teile (l : Lesart556) (d : Nat) (m : Nat) (g : Bool) (hd : 0 < d) (hm : 0 < m) :
    ∃ a, aufteilen l d [] m g = some a ∧ a.unbestimmt * m = a.nenner ∧ a.gesetzlichRest = 0 := by
  have hm' : m ≠ 0 := Nat.pos_iff_ne_zero.mp hm
  refine ⟨⟨m * d, [], d - 0, 0⟩, ?_, ?_, rfl⟩
  · simp [aufteilen, hm', hd]
  · simp [Nat.mul_comm]

/-- **Befund (§ 554 Satz 1):** Eine einzige unbestimmt eingesetzte Person erhält die gesamte Verlassenschaft: ihr Zähler ist der Nenner. -/
theorem einziger_erbe_alles (l : Lesart556) (d : Nat) (g : Bool) (hd : 0 < d) :
    aufteilen l d [] 1 g = some ⟨d, [], d, 0⟩ := by
  simp [aufteilen, hd]

/-- **Befund (§ 554 Satz 2, § 556 Satz 1):** Erschöpfen die bestimmten Teile die Verlassenschaft nicht und wollte der Erblasser nicht über die gesamte Verlassenschaft verfügen, fällt der Rest an die gesetzlichen Erben. -/
theorem rest_an_gesetzliche (l : Lesart556) (d : Nat) (b : List Nat) (hb : b ≠ []) (h : b.sum < d) :
    aufteilen l d b 0 false = some ⟨d, b, 0, d - b.sum⟩ := by
  have h1 : b.sum ≠ d := Nat.ne_of_lt h
  simp [aufteilen, hb, h1, h]

/-- **Befund (§ 556 Satz 1, Grenze beidseitig):** Erschöpfen die bestimmten Teile die Verlassenschaft genau, bleibt kein Rest. -/
theorem erschoepfend_kein_rest (l : Lesart556) (d : Nat) (b : List Nat) (hb : b ≠ []) (h : b.sum = d) (g : Bool) :
    aufteilen l d b 0 g = some ⟨d, b, 0, 0⟩ := by
  simp [aufteilen, hb, h]

/-- **Befund (§ 557, Grenze beidseitig):** Mit unbestimmt eingesetzten Erben fällt nie etwas an die gesetzlichen Erben. -/
theorem mit_unbestimmten_kein_gesetzlicher_rest (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (g : Bool)
    (a : Aufteilung) (hm : m ≠ 0) (h : aufteilen l d b m g = some a) : a.gesetzlichRest = 0 := by
  unfold aufteilen at h
  split at h
  · exact absurd ‹m = 0› hm
  · split at h <;> (cases h; rfl)

/-- **Befund (§ 557):** Bleibt ein Rest, erhalten die unbestimmten Erben ihn zu gleichen Teilen: Alle bestimmten Teile behalten ihr Verhältnis zur Verlassenschaft, und die unbestimmten zusammen erhalten genau den Rest. -/
theorem unbestimmte_erhalten_rest (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (g : Bool)
    (hm : m ≠ 0) (h : b.sum < d) :
    ∃ a, aufteilen l d b m g = some a ∧ a.unbestimmt * m * d = (d - b.sum) * a.nenner ∧
      (∀ y ∈ a.bestimmte, ∃ x ∈ b, y * d = x * a.nenner) := by
  refine ⟨⟨m * d, b.map (· * m), d - b.sum, 0⟩, by simp [aufteilen, hm, h], ?_, ?_⟩
  · show (d - b.sum) * m * d = (d - b.sum) * (m * d)
    rw [Nat.mul_assoc]
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    refine ⟨x, hx, ?_⟩
    show x * m * d = x * (m * d)
    rw [Nat.mul_assoc]

/-- **Befund (§ 558):** Bleibt nichts übrig, erhält jeder unbestimmt Eingesetzte so viel wie der am geringsten bedachte Erbe: Sein Zähler ist einer der bestimmten Zähler. -/
theorem unbestimmter_gleich_geringster (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (g : Bool)
    (hd : 0 < d) (hm : m ≠ 0) (h : d ≤ b.sum) :
    ∃ a, aufteilen l d b m g = some a ∧ a.unbestimmt ∈ b := by
  have hb : b ≠ [] := by
    intro e; subst e; simp at h; omega
  refine ⟨⟨b.sum + m * kleinster b, b, kleinster b, 0⟩, ?_, kleinster_mem b hb⟩
  have : ¬ b.sum < d := Nat.not_lt.mpr h
  simp [aufteilen, hm, this]

/-- **Befund (§ 558):** Der unbestimmt Eingesetzte erhält höchstens so viel wie jeder bestimmt Eingesetzte. -/
theorem unbestimmter_hoechstens_jeder (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (g : Bool)
    (hm : m ≠ 0) (h : d ≤ b.sum) :
    ∃ a, aufteilen l d b m g = some a ∧ ∀ x ∈ b, a.unbestimmt ≤ x := by
  refine ⟨⟨b.sum + m * kleinster b, b, kleinster b, 0⟩, ?_, fun x hx => kleinster_le b x hx⟩
  have : ¬ b.sum < d := Nat.not_lt.mpr h
  simp [aufteilen, hm, this]

/-- **Befund (§ 558):** Die bestimmten Teile werden verhältnismäßig verringert: Der Anteil jedes bestimmt Eingesetzten über dem neuen Nenner ist höchstens sein ursprünglicher Anteil über `d` (in Kreuzmultiplikation). -/
theorem bestimmte_sinken (l : Lesart556) (d : Nat) (b : List Nat) (m : Nat) (g : Bool)
    (hm : m ≠ 0) (h : d ≤ b.sum) :
    ∃ a, aufteilen l d b m g = some a ∧ ∀ x ∈ a.bestimmte, x * d ≤ x * a.nenner := by
  refine ⟨⟨b.sum + m * kleinster b, b, kleinster b, 0⟩, ?_, ?_⟩
  · have : ¬ b.sum < d := Nat.not_lt.mpr h
    simp [aufteilen, hm, this]
  · intro x _
    exact Nat.mul_le_mul_left x (Nat.le_trans h (Nat.le_add_right _ _))

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau dann auseinander, wenn nur bestimmte Erben eingesetzt sind, ihre Teile die Verlassenschaft nicht erschöpfen und der Erblasser über die gesamte Verlassenschaft verfügen wollte. -/
theorem lesarten_556_weichen_ab (d : Nat) (b : List Nat) (m : Nat) (g : Bool) :
    aufteilen .wortlaut d b m g ≠ aufteilen .rechtsprechung d b m g ↔
      (m = 0 ∧ b ≠ [] ∧ b.sum < d ∧ g = true) := by
  unfold aufteilen
  by_cases hm : m = 0 <;> by_cases hb : b = [] <;> by_cases h1 : b.sum = d <;> by_cases h2 : b.sum < d <;>
    cases g <;> simp [hm, hb, h1, h2]

/-! ## § 559: Zählung der Personen -/

/-- Die Art einer Gruppe unbestimmt eingesetzter Personen nach § 559. -/
inductive Gruppe where
  /-- Personen, die nach der gesetzlichen Erbfolge als eine Person anzusehen sind (Satz 1). -/
  | alsEinePerson (anzahl : Nat)
  /-- Bestimmbare Personen, die nebeneinander zu einzelnen Anteilen eingesetzt sind (Satz 2). -/
  | bestimmbar (anzahl : Nat)
  /-- Eine Mehrheit unbestimmbarer Personen (Satz 3). -/
  | unbestimmbareMehrheit (anzahl : Nat)
  deriving DecidableEq, Repr

/-- Eine Einsetzung nach § 559: die Gruppe und die Angabe, ob die Auslegungsregel („im Zweifel“, „wird vermutet“) widerlegt ist, weil der Verstorbene etwas anderes gewollt hat. Keine Voreinstellung. -/
structure Einsetzung where
  /-- Die Gruppe. -/
  gruppe : Gruppe
  /-- Der Verstorbene hat etwas anderes gewollt: Die Vermutung ist widerlegt. -/
  vermutungWiderlegt : Bool
  deriving DecidableEq, Repr

/-- § 559: Als wie viele Personen zählt die Gruppe bei der Verteilung? Nur „im Zweifel“ und „vermutet“: Ist die Vermutung widerlegt, sagt § 559 nichts (`none`, das Modell kennt die Zahl nicht). Sonst: eine Gruppe, die nach der gesetzlichen Erbfolge als eine Person gilt, einmal; bestimmbare Personen einzeln; eine Mehrheit unbestimmbarer Personen einmal. -/
def kopfzahl (e : Einsetzung) : Option Nat :=
  if e.vermutungWiderlegt then none
  else match e.gruppe with
    | .alsEinePerson _ => some 1
    | .bestimmbar n => some n
    | .unbestimmbareMehrheit _ => some 1

/-- Die Zahl der unbestimmt eingesetzten Personen aller Einsetzungen zusammen; `none`, wenn bei einer die Vermutung widerlegt ist. -/
def personen : List Einsetzung → Option Nat
  | [] => some 0
  | e :: r =>
      match kopfzahl e, personen r with
      | some a, some b => some (a + b)
      | _, _ => none

/-- **Befund (§ 559 Satz 1):** Eine Gruppe, die nach der gesetzlichen Erbfolge als eine Person gilt, zählt im Zweifel einmal, wie viele Köpfe sie hat (Festhalten des Wortlauts, der Beweis ist die Definition). -/
theorem kopfzahl_eine_person (n : Nat) : kopfzahl ⟨.alsEinePerson n, false⟩ = some 1 := rfl

/-- **Befund (§ 559 Satz 2):** Bestimmbare Personen zählen vermutlich einzeln (Festhalten des Wortlauts, der Beweis ist die Definition). -/
theorem kopfzahl_bestimmbar (n : Nat) : kopfzahl ⟨.bestimmbar n, false⟩ = some n := rfl

/-- **Befund (§ 559 Satz 3):** Eine Mehrheit unbestimmbarer Personen zählt im Zweifel einmal (Festhalten des Wortlauts, der Beweis ist die Definition). -/
theorem kopfzahl_mehrheit (n : Nat) : kopfzahl ⟨.unbestimmbareMehrheit n, false⟩ = some 1 := rfl

/-- **Befund (§ 559, Vermutung):** Ist die Vermutung widerlegt, sagt § 559 zur Zahl nichts; das Modell nennt keine Zahl. -/
theorem widerlegte_vermutung_keine_zahl (g : Gruppe) : kopfzahl ⟨g, true⟩ = none := by
  cases g <;> rfl

/-- **Befund (§ 559):** Die Zahl der Personen mehrerer Einsetzungen ist genau dann bekannt, wenn bei keiner die Vermutung widerlegt ist. -/
theorem personen_bekannt_gdw (es : List Einsetzung) :
    (personen es).isSome = true ↔ ∀ e ∈ es, e.vermutungWiderlegt = false := by
  induction es with
  | nil => simp [personen]
  | cons e r ih =>
    obtain ⟨g, w⟩ := e
    cases w
    · cases g <;> (simp only [personen, kopfzahl]; cases h : personen r <;> simp_all)
    · cases g <;> simp [personen, kopfzahl]

/-! ## Beispiele -/

/-- **Beispiele (§§ 554 bis 556, jeder Ausgang):** Ein bestimmter Viertelsanteil lässt drei Viertel den gesetzlichen Erben; ein einziger unbestimmter Erbe erhält alles, drei unbestimmte je ein Drittel; erschöpfende Teile lassen keinen Rest; zu hohe Teile ohne unbestimmte Erben und fehlende Erben sind nicht entschieden; bei Verfügung über die gesamte Verlassenschaft ist der Rest nach dem Wortlaut nicht entschieden, nach der Rechtsprechung erhöhen sich die Quoten. -/
theorem beispiele_554_556 :
    aufteilen .wortlaut 4 [1] 0 false = some ⟨4, [1], 0, 3⟩ ∧
    aufteilen .wortlaut 1 [] 1 false = some ⟨1, [], 1, 0⟩ ∧
    aufteilen .wortlaut 1 [] 3 false = some ⟨3, [], 1, 0⟩ ∧
    aufteilen .wortlaut 10 [6, 4] 0 false = some ⟨10, [6, 4], 0, 0⟩ ∧
    aufteilen .wortlaut 10 [6, 5] 0 false = none ∧ aufteilen .wortlaut 10 [] 0 false = none ∧
    aufteilen .wortlaut 10 [3, 3] 0 true = none ∧
    aufteilen .rechtsprechung 10 [3, 3] 0 true = some ⟨6, [3, 3], 0, 0⟩ := by
  decide

/-- **Beispiele (§§ 557, 558, Grenze beidseitig, jeder Ausgang):** Bei zehn Zehnteln und bestimmten Teilen von neun Zehnteln erhält der unbestimmte Erbe das übrige Zehntel (§ 557); bei bestimmten Teilen von genau zehn Zehnteln erhält er so viel wie der am geringsten bedachte (§ 558): Aus sechs, vier und vier Zählern über vierzehn werden sechs Vierzehntel, vier und vier. -/
theorem beispiele_557_558 :
    aufteilen .wortlaut 10 [6, 3] 1 false = some ⟨10, [6, 3], 1, 0⟩ ∧
    aufteilen .wortlaut 4 [2] 2 false = some ⟨8, [4], 2, 0⟩ ∧
    aufteilen .wortlaut 10 [6, 4] 1 false = some ⟨14, [6, 4], 4, 0⟩ ∧
    aufteilen .wortlaut 10 [6, 4] 2 false = some ⟨18, [6, 4], 4, 0⟩ := by
  decide

/-- **Beispiele (§ 559, jeder Ausgang):** Die Kinder des einen Bruders (drei) gegenüber dem anderen Bruder zählen zusammen als zwei Personen; mit einer unbestimmbaren Mehrheit dazu drei Personen, die zu gleichen Teilen erben (drei Personen, Nenner 3: je ein Drittel); ist bei einer Gruppe die Vermutung widerlegt, kennt das Modell die Zahl nicht. -/
theorem beispiele_559 :
    personen [⟨.alsEinePerson 3, false⟩, ⟨.bestimmbar 1, false⟩] = some 2 ∧
    personen [⟨.alsEinePerson 3, false⟩, ⟨.bestimmbar 1, false⟩, ⟨.unbestimmbareMehrheit 50, false⟩] = some 3 ∧
    personen [⟨.alsEinePerson 3, true⟩, ⟨.bestimmbar 1, false⟩] = none ∧
    (personen [⟨.alsEinePerson 3, false⟩, ⟨.bestimmbar 1, false⟩, ⟨.unbestimmbareMehrheit 50, false⟩]).bind
      (fun m => aufteilen .wortlaut 1 [] m false) = some ⟨3, [], 1, 0⟩ := by
  decide

end AustrianLawLean.ABGB.ErbeinsetzungAnteile
