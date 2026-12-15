import AustrianLawLean.Grundlagen.Wertung

/-!
# Ersatzerbschaft: Berufung, vermutete Ersatzerben, Rechte und gegenseitige Ersatzerben (§§ 604 bis 607 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zehntes Hauptstück „Von der Ersatz- und Nacherbschaft“: § 604 (`NOR40172869`, „Ersatzerbschaft“), § 605 (`NOR40172870`, „Vermutete Ersatzerbschaft“), § 606 (`NOR40172871`, „Rechte und Pflichten des Ersatzerben“), § 607 (`NOR40172872`, „Gegenseitige Ersatzerbschaft“). Die Anwachsung (§ 560) und die Bedingungen (§ 702) stehen in anderen Paketen und werden nur genannt. Die Nacherbschaft (§§ 608 bis 613) steht in `ABGB.NacherbschaftVorerbe`, ihre Auslegung und ihr Erlöschen (§§ 614 bis 617) in `ABGB.NacherbschaftAuslegungErloeschen`.

Zitate:
* **§ 604 ABGB:** „(1) Für den Fall, dass der eingesetzte oder gesetzliche Erbe die Erbschaft nicht erlangt, können ein Ersatzerbe, und wenn auch dieser sie nicht erlangt, ein zweiter oder auch noch weitere Ersatzerben berufen werden. (2) Ersatzerben gehen Anwachsungsberechtigten (§ 560) jedenfalls vor.“
* **§ 605 ABGB:** „Es wird vermutet, dass der Verstorbene die Nachkommen eingesetzter Kinder zu Ersatzerben einsetzen wollte.“
* **§ 606 ABGB:** „Die Rechte und Pflichten des Erben kommen auch dem an seine Stelle tretenden Ersatzerben zu, sofern sie nicht nach dem ausdrücklichen Willen des Verstorbenen oder nach den Umständen des Falles allein die Person des Erben betreffen. Für einschränkende Bedingungen gilt § 702.“
* **§ 607 ABGB:** „Sind allein Miterben gegenseitig zu Ersatzerben berufen, so wird vermutet, dass der Verstorbene die in der Einsetzung bestimmten Teile auch auf die Ersatzerbschaft ausdehnen wollte. Ist aber in der Ersatzerbschaft außer den Miterben auch eine andere Person zum Ersatzerben berufen, so fällt der frei gewordene Erbteil allen zu gleichen Teilen zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 604 (15 Treffer): die ersten zehn gelesen; § 605 (1 Treffer): gelesen; § 606 und § 607: je 0 Treffer. Nicht abgefragt: die übrigen Treffer zu § 604, VwGH und VfGH. Viele Rechtssätze zu § 604 betreffen die fideikommissarische Substitution (Nacherbschaft) und das Verlassenschaftsverfahren; sie stehen unter `ABGB.NacherbschaftVorerbe` und `ABGB.NacherbschaftAuslegungErloeschen`.
* **§ 605, OGH RS0015473** (`ECLI:AT:OGH0002:1981:RS0015473`, 1981): »Bei der Anordnung des § 605 ABGB handelt es sich um eine Auslegungsregel, die nur im Zweifelsfall Platz zu greifen hat, dh dann, wenn die letztweillige Anordnung nicht eindeutig ist oder der wahre Wille des Erblassers nicht im Auslegungsweg ermittelt werden kann.« Das Modell führt es als Zweifelsregel (Eingabe: der Wille ist ausdrücklich, verneinend oder unklar).
* **§ 604, OGH RS0107196** (`ECLI:AT:OGH0002:1997:RS0107196`, 13 Entscheidungen, zuletzt 2026): Sind nach Anordnung eines Erblassers aus dem dem Erben zugekommenen Nachlass beim Tod des Erben oder beim Eintritt eines sonstigen Termins oder einer Bedingung bestimmte Sachen an begünstigte Personen auszufolgen, liege ein uneigentliches Nachlegat vor, für das § 652 sinngemäß gelte; danach seien die §§ 604 bis 617 anzuwenden, »soweit sich aus der Natur des Vermächtnisses nichts anderes ergibt«. Siehe `ABGB.VermaechtnisGattungWahl` (§ 652).
* **§ 604, OGH RS0006035** (`ECLI:AT:OGH0002:1962:RS0006035`, 4 Entscheidungen, zuletzt 2012): »Gibt der eingesetzte Erbe die Erbserklärung ab und wird diese vom Gericht angenommen, so kommt der Ersatzerbe nicht zum Zuge und ist nicht als Beteiligter des Verlassenschaftsverfahrens anzusehen.« Das Modell führt es als Wegfall der Ersatzberufung, wenn der eingesetzte Erbe die Erbschaft erlangt (Eingabe der Kette).
* **§ 604, OGH RS0119477** (`ECLI:AT:OGH0002:2004:RS0119477`, zuletzt 2021): Grundrechte seien wegen ihrer mittelbaren Drittwirkung auch im Privatrecht zu beachten; eine Differenzierung nach adeliger Abstammung und der Ausschluss nicht adeliger Personen als Nacherben sei aus gleichheitswidrigen Gründen unbeachtlich. Nicht modelliert.
* **§ 604, OGH RS0012354** (`ECLI:AT:OGH0002:1984:RS0012354`): Die Ungültigkeit von Legaten beeinflusse die Wirksamkeit der Erbseinsetzung (oder einer Substitution) nicht. **RS0038393**, **RS0126859**, **RS0012519**, **RS0007994**, **RS0006668**, **RS0007990**, **RS0008328**: Nacherbschaft und Verlassenschaftsverfahren: gelesen, nicht modelliert (Zuständigkeit, Parteien, Einantwortung).

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 604 Abs 1 „die Erbschaft nicht erlangt“: Der Wortlaut nennt keine Gründe (Vorversterben, Ausschlagung, Erbunwürdigkeit, Enterbung); das Modell nimmt das Ergebnis als Eingabe je Person.
* § 604 Abs 1 „ein zweiter oder auch noch weitere“: Die Reihenfolge der Berufenen ergibt sich nach dem Wortlaut aus der Anordnung; das Modell nimmt sie als Reihenfolge der Liste.
* § 604 Abs 2 „jedenfalls“: Der Vorrang vor den Anwachsungsberechtigten gilt nach dem Wortlaut ohne Rücksicht auf einen abweichenden Willen; das Modell folgt dem Wortlaut (`ersatzerbe_geht_anwachsung_vor`). Ob die Anwachsung nach § 560 sonst (ohne Ersatzerben) eintritt, bestimmt § 560 (nicht in diesem Paket).
* § 605 „eingesetzter Kinder“: Der Wortlaut sagt nicht, ob auch Wahl- und Stiefkinder gemeint sind; das Modell nimmt als Eingabe, ob der Eingesetzte ein Kind ist.
* § 606 „nach den Umständen des Falles“: ein unbestimmter Rechtsbegriff; das Modell nimmt das Ergebnis als Eingabe.
* § 607 „allen“: Der Wortlaut sagt nicht, ob „allen“ nur die berufenen Miterben und die andere Person meint oder alle Miterben; das Modell verteilt auf die verbleibenden berufenen Miterben und die anderen berufenen Personen.
* § 607 Satz 1: Bei gegenseitiger Berufung ausschließlich von Miterben nennt der Wortlaut kein Verhältnis der Erbteile; die „in der Einsetzung bestimmten Teile“ legt das Modell als Verhältnis der Teile der verbleibenden Miterben aus (`anteile_nach_verhaeltnis_summe`).

## Befunde

* **§ 604: Der erste Berufene, der die Erbschaft erlangt, erhält sie; ein Ersatzerbe geht den Anwachsungsberechtigten vor (`erster_erlangende_erhaelt`, `zweiter_nur_wenn_erster_nicht`, `ersatzerbe_geht_anwachsung_vor`); erlangt keiner, trifft § 604 keine Aussage über die weitere Zuordnung (`keiner_erlangt`).**
* **§ 605: Die Vermutung für die Nachkommen eingesetzter Kinder gilt nur im Zweifel; ein ausdrücklicher Wille geht vor (`vermutung_nur_im_zweifel`, `unklar_folgt_vermutung`).**
* **§ 606: Rechte und Pflichten gehen auf den Ersatzerben über, es sei denn, sie betreffen nach ausdrücklichem Willen oder nach den Umständen allein die Person des Erben (`uebergang_gdw`).**
* **§ 607: Bei gegenseitiger Berufung allein von Miterben wird der Erbteil im Verhältnis der Teile verteilt (`anteile_nach_verhaeltnis_summe`); ist auch eine andere Person berufen, zu gleichen Teilen (`gleiche_teile_summe`, `verteilung607_gleich_bei_anderen`); die Summe der Anteile übersteigt nie den frei gewordenen Erbteil (`verteilung607_summe_hoechstens`).**

**Annahmen:** (1) Wer die Erbschaft erlangt, die Reihenfolge der Berufenen, ob ein Kind eingesetzt ist, und die Zahl der anderen berufenen Personen sind Tatsachen und Eingaben ohne Voreinstellung. (2) „Im Zweifel“ ist als Zweifelsregel modelliert: Ein ausdrücklicher Wille (ja oder nein) geht vor, bei unklarem Willen gilt die Vermutung; die Beweislast wird nicht modelliert. (3) Erbteile sind ganzzahlige Anteile über einem gemeinsamen Nenner (Rundung nach unten, ein Rest bleibt unverteilt); es bleibt mindestens ein Miterbe mit Erbteil größer als 0. (4) Personen sind Nummern.

## Nicht modelliert

* § 604: Gründe des Nichterlangens, Anwachsung (§ 560), Gestaltung der Ersatzerbschaft durch Bedingungen (§ 702), Verfahren (RS0006035 und die Rechtssätze zum Verlassenschaftsverfahren).
* § 605: Auslegung im Einzelfall, wer „Kinder“ sind.
* § 606: Welche Rechte und Pflichten allein die Person betreffen; einschränkende Bedingungen (§ 702: nur Verweis).
* § 607: Rundungsreste und die Frage, wer sie erhält; Erbteile, die nicht in der Einsetzung bestimmt sind.
* §§ 606, 607: keine Rechtsprechung abgefragt gefunden (0 Treffer).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.ErsatzerbschaftRegeln

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Der Wille des Verstorbenen bei Zweifelsregeln -/

/-- Was feststeht, wenn eine Zweifelsregel im Spiel ist (OGH RS0015473: Auslegungsregel, die nur im Zweifelsfall Platz greift). -/
inductive WilleZweifel where
  /-- Der Verstorbene wollte die vermutete Rechtsfolge ausdrücklich oder erkennbar. -/
  | bejaht
  /-- Der Verstorbene wollte das Gegenteil ausdrücklich oder erkennbar. -/
  | verneint
  /-- Der Wille ist nicht eindeutig oder nicht ermittelbar: Die Zweifelsregel greift. -/
  | unklar
  deriving DecidableEq, Repr

/-- Zweifelsregel: Ein feststehender Wille geht vor, bei unklarem Willen gilt die Vermutung (`vermutung`: gilt die vermutete Rechtsfolge?). -/
def folgeImZweifel (vermutung : Bool) : WilleZweifel → Bool
  | .bejaht => true
  | .verneint => false
  | .unklar => vermutung

/-! ## Ersatzerbschaft (§ 604 ABGB) -/

/-- Wer den frei gewordenen Erbteil erhält (§ 604). Personen sind Nummern. -/
inductive Anfall604 where
  /-- Der erste Berufene in der Kette, der die Erbschaft erlangt. -/
  | ersatzerbe (person : Nat)
  /-- Kein Ersatzerbe erlangt sie, aber Anwachsungsberechtigte (§ 560) sind vorhanden. -/
  | anwachsungBerechtigte
  /-- Kein Ersatzerbe erlangt sie und es gibt keine Anwachsungsberechtigten: § 604 trifft keine Aussage. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 604 Abs 1: Der erste in der Kette der Ersatzerben, der die Erbschaft erlangt. -/
def erstenErlangenden (kette : List Nat) (erlangt : Nat → Bool) : Option Nat :=
  kette.find? erlangt

/-- § 604: Wer erhält den frei gewordenen Erbteil? Abs 2: Ein Ersatzerbe geht den Anwachsungsberechtigten jedenfalls vor. -/
def anfall604 (kette : List Nat) (erlangt : Nat → Bool) (anwachsungVorhanden : Bool) : Anfall604 :=
  match erstenErlangenden kette erlangt with
  | some p => .ersatzerbe p
  | none => if anwachsungVorhanden then .anwachsungBerechtigte else .nichtGeregelt

/-- **Befund (§ 604 Abs 1):** Erlangt der erste Berufene die Erbschaft, erhält er sie, auch wenn weitere berufen sind. -/
theorem erster_erlangende_erhaelt (p : Nat) (rest : List Nat) (erlangt : Nat → Bool) (a : Bool)
    (h : erlangt p = true) : anfall604 (p :: rest) erlangt a = .ersatzerbe p := by
  simp [anfall604, erstenErlangenden, List.find?, h]

/-- **Befund (§ 604 Abs 1):** Erlangt der erste Berufene sie nicht, aber der zweite, erhält der zweite sie. -/
theorem zweiter_nur_wenn_erster_nicht (p q : Nat) (rest : List Nat) (erlangt : Nat → Bool) (a : Bool)
    (h1 : erlangt p = false) (h2 : erlangt q = true) : anfall604 (p :: q :: rest) erlangt a = .ersatzerbe q := by
  simp [anfall604, erstenErlangenden, List.find?, h1, h2]

/-- **Befund (§ 604 Abs 2):** Erlangt irgendein Berufener die Erbschaft, geht ein Ersatzerbe den Anwachsungsberechtigten vor, ob sie
    vorhanden sind oder nicht. -/
theorem ersatzerbe_geht_anwachsung_vor (kette : List Nat) (erlangt : Nat → Bool) (a : Bool)
    (h : ∃ p, p ∈ kette ∧ erlangt p = true) : ∃ q, anfall604 kette erlangt a = .ersatzerbe q := by
  obtain ⟨p, hp, hpe⟩ := h
  have : (kette.find? erlangt).isSome = true := List.find?_isSome.2 ⟨p, hp, hpe⟩
  cases hf : kette.find? erlangt with
  | none => simp [hf] at this
  | some q => exact ⟨q, by simp [anfall604, erstenErlangenden, hf]⟩

/-- **Befund (§ 604):** Erlangt keiner der Berufenen die Erbschaft, trifft § 604 selbst keine Aussage, wer sie erhält: Anwachsungsberechtigte
    (§ 560, nicht in diesem Paket) oder nichts Geregeltes. -/
theorem keiner_erlangt (kette : List Nat) (erlangt : Nat → Bool) (h : ∀ p, p ∈ kette → erlangt p = false) (a : Bool) :
    anfall604 kette erlangt a = (if a then .anwachsungBerechtigte else .nichtGeregelt) := by
  have : kette.find? erlangt = none := List.find?_eq_none.2 (fun p hp => by simp [h p hp])
  simp [anfall604, erstenErlangenden, this]

/-- Nicht-Leerheit: alle drei Ausgänge. -/
theorem anfall604_beispiele :
    anfall604 [1, 2, 3] (fun n => n == 2) false = .ersatzerbe 2 ∧
    anfall604 [1, 2, 3] (fun _ => false) true = .anwachsungBerechtigte ∧
    anfall604 [1, 2, 3] (fun _ => false) false = .nichtGeregelt ∧
    anfall604 [] (fun _ => true) true = .anwachsungBerechtigte := by
  decide

/-! ## Vermutete Ersatzerbschaft (§ 605 ABGB) -/

/-- § 605: Sollen die Nachkommen eines eingesetzten Kindes Ersatzerben sein? Die Vermutung gilt, wenn der Eingesetzte ein Kind ist, aber nur im
    Zweifel: Ein ausdrücklicher oder erkennbarer Wille geht vor (OGH RS0015473). -/
def nachkommenErsatzerben (eingesetzterIstKind : Bool) (w : WilleZweifel) : Bool :=
  folgeImZweifel eingesetzterIstKind w

/-- **Rechtsprechung (OGH RS0015473, `ECLI:AT:OGH0002:1981:RS0015473`):** Die Vermutung greift nur im Zweifelsfall: Bei bejahtem oder verneintem Willen
    entscheidet er, gleich ob der Eingesetzte ein Kind ist. -/
theorem vermutung_nur_im_zweifel (k : Bool) :
    nachkommenErsatzerben k .bejaht = true ∧ nachkommenErsatzerben k .verneint = false := by
  cases k <;> decide

/-- **Befund (§ 605):** Bei unklarem Willen gilt die Vermutung genau für Kinder. -/
theorem unklar_folgt_vermutung (k : Bool) : nachkommenErsatzerben k .unklar = k := rfl

/-! ## Rechte und Pflichten des Ersatzerben (§ 606 ABGB) -/

/-- Ein Recht oder eine Pflicht des Erben und ob sie allein die Person des Erben betrifft (Satz 1). -/
structure Recht606 where
  /-- Nach dem ausdrücklichen Willen des Verstorbenen betrifft es allein die Person des Erben. -/
  nurPersonNachWille : Bool
  /-- Nach den Umständen des Falles betrifft es allein die Person des Erben. -/
  nurPersonNachUmstaenden : Bool
  deriving DecidableEq, Repr

/-- § 606: Das Recht oder die Pflicht kommt dem Ersatzerben zu, sofern es nicht nach Wille oder Umständen allein die Person des Erben betrifft. -/
def Recht606.uebergehend (r : Recht606) : Bool :=
  !r.nurPersonNachWille && !r.nurPersonNachUmstaenden

/-- **Befund (§ 606):** Es geht über genau dann, wenn weder der Wille noch die Umstände es allein an die Person des Erben binden. -/
theorem uebergang_gdw (r : Recht606) :
    r.uebergehend = true ↔ r.nurPersonNachWille = false ∧ r.nurPersonNachUmstaenden = false := by
  cases r with
  | mk a b => cases a <;> cases b <;> simp [Recht606.uebergehend]

/-- Nicht-Leerheit: übergehend, durch Willen und durch Umstände ausgeschlossen. -/
theorem recht606_beispiele :
    (Recht606.mk false false).uebergehend = true ∧ (Recht606.mk true false).uebergehend = false ∧
    (Recht606.mk false true).uebergehend = false := by
  decide

/-! ## Gegenseitige Ersatzerbschaft (§ 607 ABGB) -/

/-- Die Summe einer Liste von Zahlen ist durch eine Division je Summand nach unten abgerundet höchstens so groß wie die Division der Summe. -/
theorem summe_div_le (frei s : Nat) (hs : 0 < s) (ts : List Nat) :
    (ts.map fun t => frei * t / s).sum ≤ frei * ts.sum / s := by
  induction ts with
  | nil => simp
  | cons t rest ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    refine Nat.le_trans (Nat.add_le_add_left ih _) ?_
    refine (Nat.le_div_iff_mul_le hs).2 ?_
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)

/-- § 607 Satz 1: Der frei gewordene Erbteil `frei` wird im Verhältnis der in der Einsetzung bestimmten Teile `teile` der verbleibenden
    Miterben verteilt (Rundung nach unten). -/
def anteileNachVerhaeltnis (frei : Nat) (teile : List Nat) : List Nat :=
  teile.map fun t => frei * t / teile.sum

/-- Die Summe einer konstanten Liste ist ihre Länge mal der Konstanten. -/
theorem summe_konstant {α : Type} (l : List α) (x : Nat) : (l.map fun _ => x).sum = l.length * x := by
  induction l with
  | nil => simp
  | cons a rest ih => simp [ih, Nat.add_mul, Nat.add_comm]

/-- **Befund (§ 607 Satz 1):** Die Summe der Anteile ist höchstens der frei gewordene Erbteil. -/
theorem anteile_nach_verhaeltnis_summe (frei : Nat) (teile : List Nat) :
    (anteileNachVerhaeltnis frei teile).sum ≤ frei := by
  unfold anteileNachVerhaeltnis
  by_cases hs : teile.sum = 0
  · simp only [hs, Nat.div_zero]
    rw [summe_konstant]
    simp
  · have hpos : 0 < teile.sum := Nat.pos_of_ne_zero hs
    have h := summe_div_le frei teile.sum hpos teile
    rw [Nat.mul_div_cancel frei hpos] at h
    exact h

/-- § 607 Satz 2: Ist auch eine andere Person berufen, fällt der frei gewordene Erbteil allen zu gleichen Teilen zu; `n` ist die Zahl aller
    berufenen Personen (verbleibende berufene Miterben und andere), Rundung nach unten. -/
def gleicheTeile (frei n : Nat) : List Nat :=
  (List.range n).map fun _ => frei / n

/-- **Befund (§ 607 Satz 2):** Die Summe der gleichen Teile ist höchstens der frei gewordene Erbteil. -/
theorem gleiche_teile_summe (frei n : Nat) : (gleicheTeile frei n).sum ≤ frei := by
  unfold gleicheTeile
  rw [summe_konstant, List.length_range]
  exact Nat.mul_div_le frei n

/-- Die Verteilung des frei gewordenen Erbteils nach § 607: Anteile der verbleibenden berufenen Miterben, dann der anderen Personen. -/
structure Verteilung607 where
  miterben : List Nat
  andere : List Nat
  deriving DecidableEq, Repr

/-- § 607: Allein Miterben berufen: im Zweifel im Verhältnis der Teile (Satz 1, `none` bei verneintem Willen: dann trifft § 607 keine Aussage);
    ist auch eine andere Person berufen, zu gleichen Teilen (Satz 2). `anzahlAndere` ist die Zahl der anderen berufenen Personen. -/
def verteilung607 (w : WilleZweifel) (frei : Nat) (teile : List Nat) (anzahlAndere : Nat) : Option Verteilung607 :=
  if anzahlAndere = 0 then
    if folgeImZweifel true w then some ⟨anteileNachVerhaeltnis frei teile, []⟩ else none
  else
    some ⟨teile.map fun _ => frei / (teile.length + anzahlAndere),
      (List.range anzahlAndere).map fun _ => frei / (teile.length + anzahlAndere)⟩

/-- **Befund (§ 607 Satz 2):** Mit einer anderen berufenen Person erhalten alle denselben Anteil, auch bei verneintem Willen zur Vermutung. -/
theorem verteilung607_gleich_bei_anderen (w : WilleZweifel) (frei : Nat) (teile : List Nat) (k : Nat) (hk : 0 < k) :
    verteilung607 w frei teile k =
      some ⟨teile.map (fun _ => frei / (teile.length + k)), (List.range k).map (fun _ => frei / (teile.length + k))⟩ := by
  have : k ≠ 0 := Nat.pos_iff_ne_zero.mp hk
  simp [verteilung607, this]

/-- **Befund (§ 607):** In jedem Fall ist die Summe der verteilten Anteile höchstens der frei gewordene Erbteil. -/
theorem verteilung607_summe_hoechstens (w : WilleZweifel) (frei : Nat) (teile : List Nat) (k : Nat) (v : Verteilung607)
    (h : verteilung607 w frei teile k = some v) : v.miterben.sum + v.andere.sum ≤ frei := by
  unfold verteilung607 at h
  by_cases hk : k = 0
  · simp only [hk, ite_true] at h
    by_cases hw : folgeImZweifel true w = true
    · simp [hw] at h
      subst h
      simpa using anteile_nach_verhaeltnis_summe frei teile
    · simp [hw] at h
  · simp only [hk, ite_false] at h
    simp at h
    subst h
    simp only [summe_konstant, List.length_range]
    rw [← Nat.add_mul]
    exact Nat.mul_div_le frei (teile.length + k)

/-- Nicht-Leerheit: Erbteile 1/2, 1/4, 1/4 (als 2, 1, 1 von 4); der Miterbe mit 1/4 fällt weg, sein Erbteil sind 12 Einheiten.
    Die verbleibenden Miterben (2 und 1 von 3) erhalten 8 und 4; mit einer anderen Person zu gleichen Teilen je 4. -/
theorem verteilung607_beispiele :
    verteilung607 .unklar 12 [2, 1] 0 = some ⟨[8, 4], []⟩ ∧
    verteilung607 .verneint 12 [2, 1] 0 = none ∧
    verteilung607 .unklar 12 [2, 1] 1 = some ⟨[4, 4], [4]⟩ ∧
    verteilung607 .bejaht 10 [1, 1, 1] 0 = some ⟨[3, 3, 3], []⟩ := by
  decide

end AustrianLawLean.ABGB.ErsatzerbschaftRegeln
