/-!
# Mehrfache Verwandtschaft, Beschränkung auf vier Linien, außerordentliches Erbrecht der Vermächtnisnehmer, Sonderregeln (§§ 742, 743, 749, 751 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Dreizehntes Hauptstück ‚Von der gesetzlichen Erbfolge‘: § 742 (`NOR40173038`, „Mehrfache Verwandtschaft“), § 743 (`NOR40173039`, „Ausschluss von entfernten Verwandten“), § 749 (`NOR40173045`, „Außerordentliches Erbrecht der Vermächtnisnehmer“), § 751 (`NOR40172969`, „Abweichungen von der allgemeinen Erbfolge“). Die vier Linien selbst (§§ 731 bis 741), den Ehegatten (§§ 744 bis 746), das außerordentliche Erbrecht des Lebensgefährten (§ 748) und die Aneignung durch den Bund (§ 750) enthält `ABGB.Erbrecht`.

Zitate:
* **§ 742 ABGB:** „Wenn jemand mit dem Verstorbenen mehrfach verwandt ist, genießt er von jeder Seite das Erbrecht, das ihm als einem Verwandten von dieser Seite gebührt.“
* **§ 743 ABGB:** „Auf diese vier Linien der Verwandtschaft (§ 731) wird die gesetzliche Erbfolge eingeschränkt.“
* **§ 749 ABGB:** „Gelangt weder ein gesetzlicher Erbe noch der Lebensgefährte des Verstorbenen zur Verlassenschaft, so werden die vom Verstorbenen bedachten Vermächtnisnehmer verhältnismäßig als Erben betrachtet.“
* **§ 751 ABGB:** „Abweichungen von der in diesem Hauptstück bestimmten gesetzlichen Erbfolge, insbesondere für land- und forstwirtschaftliche Betriebe, sind gesondert geregelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: §§ 742, 743, 749 und 751 je 0 Treffer. Nicht abgefragt: VwGH und VfGH. Unter der Nummer § 726 fand die Abfrage Rechtssätze, die nach ihrem Inhalt das außerordentliche Erbrecht der Vermächtnisnehmer betreffen, das nach dem heutigen Wortlaut in § 749 steht; sie sind vor dem ErbRÄG 2015 ergangen, ihre Übertragbarkeit ist an den Rechtssätzen selbst nicht geprüft:
* **OGH RS0012811** (`ECLI:AT:OGH0002:1970:RS0012811`, zuletzt 6Ob10/14k, 26. 6. 2014): »Das Erbrecht der Legatare tritt immer dann ein, wenn die gesetzlichen Erben aus welchen Gründen immer nicht zum Nachlaß gelangen, daher auch in dem Fall, daß sie durch den Erblasser durch ein sogenanntes negatives Testament ausgeschlossen.« Das Modell führt den Tatbestand ohne Gründe des Nichtgelangens (`erbrecht749`).
* **OGH RS0012808** (`ECLI:AT:OGH0002:1988:RS0012808`, zuletzt 3Ob227/04k, 24. 11. 2004): »Mehrere Legatare sind verhältnismäßig, dh nach dem Verhältnis des Wertes ihrer Vermächtnisse berufen.« Das Modell verteilt nach beliebigen Gewichten (`verhaeltnismaessig`); mit dem Wert der Vermächtnisse als Gewicht gibt es den Rechtssatz wieder (`gewicht_wert_beispiel`). Siehe Wortlautfragen.
* **OGH RS0109930** (`ECLI:AT:OGH0002:1998:RS0109930`, 2Ob508/96, 6. 5. 1998): »Ist nur ein Legatar vorhanden, so erhält er den ganzen Nachlaß oder doch die Nachlaßquote, auf die § 726 ABGB anwendbar ist, auch wenn der Wert seines Vermächnisses (zum Beispiel Familienbilder und Familienandenken) gleich Null ist.« Das Modell entscheidet den Fall eines Vermächtnisses mit Wert null nicht (siehe Wortlautfragen).
* **OGH RS0012810, RS0012812, RS0109928** (je gelesen): Rechtsnatur des außerordentlichen Erbrechts, Zweck, Gültigkeit des Vermächtnisses. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 742 sagt „von jeder Seite das Erbrecht, das ihm als einem Verwandten von dieser Seite gebührt“; wie die Seiten abzugrenzen sind (etwa bei Kindern aus zwei Wegen zum selben Elternteil), sagt der Wortlaut nicht. Das Modell nimmt die Anteile je Seite als Eingabe und zählt sie zusammen.
* § 749 sagt „verhältnismäßig“, ohne den Maßstab zu nennen. Das Modell nimmt Gewichte als Eingabe; die Rechtsprechung zur früheren Fassung (RS0012808) nennt den Wert der Vermächtnisse. Ein Vermächtnis mit Wert null hat Gewicht null und erhielte danach nichts; RS0109930 spricht für den Fall nur eines Legatars anderes. Das Modell entscheidet das nicht.
* § 749 sagt „gelangt weder ein gesetzlicher Erbe noch der Lebensgefährte … zur Verlassenschaft“; ob das auch gilt, wenn ein gesetzlicher Erbe nur teilweise zur Verlassenschaft gelangt, sagt der Wortlaut nicht. Das Modell trifft nur für den Fall eine Aussage, dass keiner von beiden gelangt, und sonst keine.
* § 743 sagt „diese vier Linien“; Verwandte außerhalb der vier Linien kommen nach dem Wortlaut nicht als gesetzliche Erben in Betracht. Das Modell zählt die Linien ab eins; null ist keine Linie.
* § 751 sagt „gesondert geregelt“ ohne Nennung der Vorschriften (etwa Anerbengesetz, Höfeordnungen); das Modell führt sie nicht.

## Befunde

* **§ 742: Wer mehrfach verwandt ist, erbt von jeder Seite; sein Anteil ist die Summe der Anteile je Seite und mindestens jeder einzelne (`summe_mindestens_jede_seite`, `mehrfach_mehr_als_einfach`).**
* **§ 743: Gesetzlicher Erbe kann nur sein, wer der ersten bis vierten Linie angehört (`vier_linien_grenze`).**
* **§ 749: Gelangt weder ein gesetzlicher Erbe noch der Lebensgefährte zur Verlassenschaft, werden die Vermächtnisnehmer verhältnismäßig Erben; sonst trifft § 749 keine Aussage (`erbrecht749_gdw`, `verhaeltnismaessig_summe_hoechstens`, `gleiche_gewichte_gleiche_teile`).**
* **Nicht-Leerheit:** `beispiele_742`, `beispiele_743`, `beispiele_749` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent, Teile werden abgerundet; die abgerundeten Teile ergeben zusammen höchstens die Verlassenschaft. (2) Linien zählen ab eins. (3) Die Gewichte der Vermächtnisnehmer sind Eingabe.

## Nicht modelliert

* § 742: die Abgrenzung der Seiten und die Berechnung des Anteils je Seite im Einzelnen (siehe `ABGB.Erbrecht`).
* § 743: die Bestimmung der Linie eines Verwandten (siehe `ABGB.Erbrecht`, §§ 731 bis 741).
* § 749: die Gültigkeit der Vermächtnisse (siehe `ABGB.TestamentVermaechtnis`), die Gründe des Nichtgelangens, die Haftung der Vermächtnisnehmer als Erben (siehe `ABGB.Erbantritt`).
* § 751: die Sonderregeln für land- und forstwirtschaftliche Betriebe selbst; die Vorschrift ist ein Verweis und wird nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 742, 743, 749, 751 ABGB (mehrfache Verwandtschaft, vier Linien, außerordentliches Erbrecht der Vermächtnisnehmer) | `vier_linien_grenze`, `in_den_vier_linien_gdw`, `erbrecht749_gdw`, `verhaeltnismaessig_summe_hoechstens`, `gleiche_gewichte_gleiche_teile`

namespace AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis

/-! ## § 742: Mehrfache Verwandtschaft -/

/-- § 742: Wer mit dem Verstorbenen auf mehreren Seiten verwandt ist, genießt von jeder Seite das Erbrecht, das ihm von dieser Seite gebührt. Sein Anteil (in Cent) ist die Summe der Anteile je Seite. -/
def anteilMehrfach (anteileJeSeite : List Nat) : Nat := anteileJeSeite.sum

/-- **Befund (§ 742):** Der Anteil ist mindestens der Anteil jeder einzelnen Seite. -/
theorem summe_mindestens_jede_seite (xs : List Nat) (x : Nat) (h : x ∈ xs) : x ≤ anteilMehrfach xs := by
  unfold anteilMehrfach
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.sum_cons]
    rcases List.mem_cons.mp h with rfl | hm
    · omega
    · have := ih hm
      omega

/-- **Befund (§ 742):** Hat jemand von zwei Seiten einen Anteil größer null, ist sein Anteil größer als der von jeder einzelnen Seite allein. -/
theorem mehrfach_mehr_als_einfach (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    a < anteilMehrfach [a, b] ∧ b < anteilMehrfach [a, b] := by
  unfold anteilMehrfach
  simp only [List.sum_cons, List.sum_nil]
  omega

/-- **Beispiele (§ 742, jeder Ausgang):** Ein Anteil von 25 000 Cent von einer Seite und 10 000 Cent von der anderen ergibt 35 000 Cent; eine Seite allein ergibt ihren Anteil; ohne Seite null. -/
theorem beispiele_742 :
    anteilMehrfach [25000, 10000] = 35000 ∧ anteilMehrfach [25000] = 25000 ∧ anteilMehrfach [] = 0 := by
  decide

/-! ## § 743: Beschränkung auf vier Linien -/

/-- § 743: Ist die Verwandtschaftslinie (gezählt ab eins) eine der vier Linien, auf die die gesetzliche Erbfolge eingeschränkt ist? -/
def inDenVierLinien (linie : Nat) : Bool := decide (1 ≤ linie ∧ linie ≤ 4)

/-- **Befund (§ 743, Grenze beidseitig):** Die erste bis vierte Linie gehören dazu; die fünfte und alle weiteren nicht; null ist keine Linie. -/
theorem vier_linien_grenze :
    inDenVierLinien 1 = true ∧ inDenVierLinien 4 = true ∧ inDenVierLinien 5 = false ∧ inDenVierLinien 0 = false := by
  decide

/-- **Befund (§ 743):** Genau die Linien eins bis vier sind eingeschlossen. -/
theorem in_den_vier_linien_gdw (n : Nat) : inDenVierLinien n = true ↔ (1 ≤ n ∧ n ≤ 4) := by
  unfold inDenVierLinien
  simp

/-- **Beispiele (§ 743, jeder Ausgang):** Urgroßeltern (vierte Linie) sind eingeschlossen, Ururgroßeltern (fünfte Linie) nicht. -/
theorem beispiele_743 : inDenVierLinien 4 = true ∧ inDenVierLinien 5 = false := by
  decide

/-! ## § 749: Außerordentliches Erbrecht der Vermächtnisnehmer -/

/-- § 749: Gelangt weder ein gesetzlicher Erbe noch der Lebensgefährte zur Verlassenschaft, werden die Vermächtnisnehmer als Erben betrachtet (`some true`); gelangt einer von beiden, trifft § 749 keine Aussage (`none`). -/
def erbrecht749 (gesetzlicherErbeGelangt lebensgefaehrteGelangt : Bool) : Option Bool :=
  if !gesetzlicherErbeGelangt && !lebensgefaehrteGelangt then some true else none

/-- § 749: Verhältnismäßige Verteilung eines Betrags in Cent auf Gewichte; jeder Teil wird abgerundet. Ein Gewicht ist ein Verhältniswert (etwa der Wert des Vermächtnisses). -/
def verhaeltnismaessig (betrag : Nat) (gewichte : List Nat) : List Nat :=
  gewichte.map (fun w => betrag * w / gewichte.sum)

/-- **Befund (§ 749):** Die Folge tritt genau ein, wenn weder ein gesetzlicher Erbe noch der Lebensgefährte zur Verlassenschaft gelangt; sonst keine Aussage. -/
theorem erbrecht749_gdw (g l : Bool) : erbrecht749 g l = some true ↔ (g = false ∧ l = false) := by
  cases g <;> cases l <;> decide

/-- Hilfssatz: Die Summe der abgerundeten Teile mal der Gewichtssumme ist höchstens Betrag mal Gewichtssumme. -/
theorem teile_mal_summe_aux (betrag s : Nat) (ws : List Nat) :
    (ws.map (fun w => betrag * w / s)).sum * s ≤ betrag * ws.sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 : betrag * w / s * s ≤ betrag * w := Nat.div_mul_le_self _ _
    have h2 : (betrag * w / s + (ws.map (fun w => betrag * w / s)).sum) * s
        = betrag * w / s * s + (ws.map (fun w => betrag * w / s)).sum * s := Nat.add_mul _ _ _
    have h3 : betrag * (w + ws.sum) = betrag * w + betrag * ws.sum := Nat.mul_add _ _ _
    omega

/-- Hilfssatz: Die Summe lauter Nullen ist null. -/
theorem summe_null_aux (ws : List Nat) : (ws.map (fun _ => (0 : Nat))).sum = 0 := by
  induction ws with
  | nil => rfl
  | cons w ws ih => simp [ih]

/-- **Befund (§ 749):** Die abgerundeten Teile ergeben zusammen höchstens den verteilten Betrag, nie mehr. -/
theorem verhaeltnismaessig_summe_hoechstens (betrag : Nat) (ws : List Nat) :
    (verhaeltnismaessig betrag ws).sum ≤ betrag := by
  unfold verhaeltnismaessig
  by_cases hs : ws.sum = 0
  · have h0 : ∀ w : Nat, betrag * w / ws.sum = 0 := by
      intro w
      rw [hs]
      exact Nat.div_zero _
    have hm : ws.map (fun w => betrag * w / ws.sum) = ws.map (fun _ => 0) :=
      List.map_congr_left (fun a _ => h0 a)
    rw [hm, summe_null_aux]
    omega
  · have hpos : 0 < ws.sum := Nat.pos_of_ne_zero hs
    have h := teile_mal_summe_aux betrag ws.sum ws
    have h2 : (ws.map (fun w => betrag * w / ws.sum)).sum * ws.sum ≤ betrag * ws.sum := h
    exact Nat.le_of_mul_le_mul_right h2 hpos

/-- **Befund (§ 749):** Bei gleichen Gewichten bekommt jeder Vermächtnisnehmer denselben Teil. -/
theorem gleiche_gewichte_gleiche_teile :
    verhaeltnismaessig 900 [1, 1, 1] = [300, 300, 300] ∧ verhaeltnismaessig 1000 [1, 1, 1] = [333, 333, 333] := by
  decide

/-- Wert der Vermächtnisse als Gewicht (Rechtsprechung zur früheren Fassung, RS0012808): 60 000 Cent und 20 000 Cent aus einem Nachlass von 40 000 Cent ergeben drei Viertel und ein Viertel. -/
theorem gewicht_wert_beispiel : verhaeltnismaessig 40000 [60000, 20000] = [30000, 10000] := by
  decide

/-- **Beispiele (§ 749, jeder Ausgang):** Gelangt niemand, werden die Vermächtnisnehmer Erben; gelangt der Lebensgefährte oder ein gesetzlicher Erbe, keine Aussage. -/
theorem beispiele_749 :
    erbrecht749 false false = some true ∧ erbrecht749 false true = none ∧ erbrecht749 true false = none ∧
    erbrecht749 true true = none := by
  decide

end AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis
