import AustrianLawLean.GemeindeAbg.Vergnuegungssteuer

/-!
# Vergnügungssteuer der Gemeinden: Allaussagen zu Rundung, Freikarten, Flächenabgabe und Kartenpreis

Ergänzt `GemeindeAbg.Vergnuegungssteuer` um Sätze für **alle** Eingaben dort, wo das Modul nur einzelne Werte prüft. Das Modul `Vergnuegungssteuer` und seine Definitionen
bleiben unverändert; neu sind nur Sätze und Beispiele.

Fassung: wie `GemeindeAbg.Vergnuegungssteuer` (RIS, Landesrecht, geltende Fassung am 7. Dezember 2026, CC BY 4.0). Salzburger Vergnügungssteuergesetz 1998: § 7 Abs 4 (`LSB40002318`),
§ 9 Abs 2 (`LSB12013871`), § 18 Abs 1 (`LSB40030599`); Burgenländisches Lustbarkeitsabgabegesetz 1969: § 10 (`LBG40002102`).

Zitate (Wortlaut RIS):
* **Salzburg § 7 Abs 4:** „Die Abgabensumme ist auf den nächsten durch 10 teilbaren Centbetrag zu runden; dabei sind Beträge ab einschließlich 5 Cent aufzurunden und Beträge unter 5 Cent abzurunden.“
* **Salzburg § 9 Abs 2 Z 1 (Freikarten, Beruf und öffentliche Aufgabe):** „Bei der Abgabenbemessung für die im § 2 Abs. 2 Z 1 bis 3, 5 und 7 bis 12 genannten Veranstaltungen haben außer Betracht zu bleiben: 1. Freikarten, die an Personen ausgegeben werden, die an der Durchführung der Veranstaltung in Ausübung ihres Berufes oder ihrer öffentlichen Aufgabe beteiligt sind bis zum Ausmaß von 25 % aller für die Veranstaltungen ausgegebenen Eintrittskarten;“
* **Salzburg § 9 Abs 2 Z 2 (Freikarten):** „sonstige Freikarten bis zum Ausmaß von 5% aller für die Veranstaltungen ausgegebenen Eintrittskarten, höchstens aber 50 Stück.“
* **Salzburg § 18 Abs 1:** „Die Bauschabgabe kann von der Gemeinde bis zu einem Satz von 1,34 € für je angefangene 10 m2 des benützten Raumes, für die im Freien gelegenen Teile mit der Hälfte dieses Satzes, festgelegt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine; siehe `GemeindeAbg.Vergnuegungssteuer` (zur Vergnügungssteuer für Veranstaltungen keine gefestigte Rechtsprechung mit Zahlen gefunden). Hier wurde nichts Neues abgefragt.

## Befunde

Alle Befunde gelten für die Funktionen des Moduls `Vergnuegungssteuer` (Annahmen dort); sie sind Eigenschaften des Modells, keine Aussagen des Gesetzes.

* **Die Rundung auf 10 Cent ist die Rundung auf das nächste Vielfache von 10** (`runde10_gesetz`): ab 5 Cent Rest auf, darunter ab; der Betrag ändert sich um höchstens 5 Cent nach oben und 4 Cent nach unten
  (`runde10_abstand`, beide Grenzen erreicht, `runde10_grenzen`), und das Ergebnis ist bei erneuter Rundung stabil (`runde10_idempotent`, `runde10_mono`). Die Salzburger Kartensteuer ist deshalb stets durch
  10 teilbar und weicht von der auf ganze Cent abgerundeten Abgabe um höchstens fünf Cent nach oben ab (`sbg_kartenabgabe_vielfaches`, `sbg_kartenabgabe_abstand`).
* **Salzburg, Freikarten: Beim Schritt um genau eine ausgegebene Karte kann die Zahl der Karten in der Bemessung sinken** (`sbg_karten_nicht_monoton`): Wegen der Obergrenzen in Hundertteilen wächst die Zahl der freien Karten mit der Zahl der
  ausgegebenen. Bei 5 Berufs- und einer sonstigen Freikarte sind es bei 19 ausgegebenen Karten 15 in der Bemessung, bei 20 nur 14. Der Rückgang beträgt beim Schritt auf eine ausgegebene Karte mehr höchstens eine Karte
  (`sbg_karten_fast_monoton`); ab zwei zusätzlichen Karten gibt es keinen Rückgang mehr (`sbg_karten_ab_zwei_mehr_nie_weniger`, mit `a + 2 ≤ a'`: die Obergrenzen steigen nur um eine Karte je vier bzw. je zwanzig zusätzliche Karten). Der Rückgang entsteht, weil beim Schritt von 19 auf 20 Karten beide Obergrenzen zugleich um eine Karte steigen: 25 % von 4 auf 5 (bei 19 Karten wird die fünfte Berufs-Freikarte mitgezählt, bei 20 nicht mehr) und 5 % von 0 auf 1 (die sonstige Freikarte ebenso). Eine Karte mehr ausgegeben, zwei Karten mehr außer Betracht; steigt nur eine Obergrenze, bleibt die Zahl gleich. **Annahmen:** die Zahl der tatsächlich vergebenen Freikarten ist Eingabe und bleibt gleich; im Gesetz sind sie nur nach oben beschränkt. Die beiden Obergrenzen (25 % für Berufs- und öffentliche-Aufgaben-Freikarten, § 9 Abs 2 Z 1, und 5 % bzw. 50 Stück für sonstige) werden wie im Basismodul getrennt gerechnet; ihre Summe von 30 % (Grundlage der „sieben Zehntel“) ist eine Lesart. § 9 Abs 2 gilt nur für bestimmte Veranstaltungen nach § 2 Abs 2 (nicht alle); das Modell prüft das nicht.
* **Salzburg, Freikarten, Schranken für alle Eingaben:** Mindestens sieben Zehntel der ausgegebenen Karten bleiben in der Bemessung (`sbg_karten_mindestens_sieben_zehntel`); je mehr Freikarten, desto weniger
  Karten in der Bemessung (`sbg_karten_antiton`); ohne Freikarten alle (`sbg_karten_ohne_frei`); die sonstigen Freikarten verringern die Zahl höchstens um 50 (`sbg_sonstige_hoechstens_50`).
* **Kartenpreis: Grundlage und Abgabe zusammen liegen höchstens zwei Cent unter dem Kartenpreis, nie darüber** (`kartenpreis_abstand`, für jeden Hundertsatz unter 100 und jeden Preis); bei den Höchstsätzen 25 und 10 Hundertteilen (Teiler von 100) fehlt höchstens ein Cent (`kartenpreis_abstand_25`, `kartenpreis_abstand_10`; bei 15 Hundertteilen können es zwei sein, die Schranke gilt also nicht für jeden Satz unter 25). Bewiesen für Kärnten (Bemessung ohne Abgabe, `abgabeAusKartenpreis`; die Rechnung ist für die anderen Länder ohne Abgabe dieselbe, hier nicht gesondert bewiesen); es ist die Lesart des Moduls, dass die Abgabe im Kartenpreis enthalten ist.
* **Flächenabgabe:** Die Zahl der angefangenen Zehner liegt für jede Fläche zwischen `m2 / 10` und `m2 / 10 + 1` und deckt die Fläche (`zehner_angefangen`); die Abgabe wächst mit der Fläche (`flaechenabgabe_monoton`), im Freien ist sie nie
  höher als sonst (`flaechenabgabe_freien_nie_mehr`), und in Salzburg überschreitet sie die auf 10 Cent gerundete Rechnung mit dem Höchstsatz nie (`flaechenabgabe_sbg_hoechstens`). Wie das Modul `Vergnuegungssteuer` rundet
  das Modell die Hälfte im Freien ab (Lesart, das Gesetz regelt die Rundung nicht).

## Nicht modelliert

Wie in `GemeindeAbg.Vergnuegungssteuer`. Insbesondere keine Aussage über die Freikarten nach Berufs- und öffentlicher Aufgabe über 25 % hinaus (siehe dort), über Pauschalen und Befreiungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Vergnügungssteuer der Gemeinden: Allaussagen zur Rundung auf 10 Cent (Salzburg § 7 Abs 4), zu Freikarten (Salzburg § 9 Abs 2: beim Schritt um eine ausgegebene Karte kann die Zahl der Karten in der Bemessung sinken), zum Kartenpreis und zur Flächenabgabe | `runde10_gesetz`, `runde10_abstand`, `sbg_karten_nicht_monoton`, `sbg_karten_fast_monoton`, `sbg_karten_mindestens_sieben_zehntel`, `kartenpreis_abstand`, `flaechenabgabe_monoton`, `flaechenabgabe_sbg_hoechstens`

namespace AustrianLawLean.GemeindeAbg.VergnuegungssteuerAllaussagen

open AustrianLawLean.GemeindeAbg.Vergnuegungssteuer

/-! ## Rundung auf 10 Cent (Salzburg § 7 Abs 4) -/

/-- § 7 Abs 4 Satz 1 und 2: Beträge mit Rest ab 5 Cent werden aufgerundet, mit Rest unter 5 Cent abgerundet (Gleichwertigkeit von `runde10` mit dem Gesetzestext, für jeden Betrag). -/
theorem runde10_gesetz (n : Nat) :
    (5 ≤ n % 10 → runde10 n = n - n % 10 + 10) ∧ (n % 10 < 5 → runde10 n = n - n % 10) := by
  unfold runde10
  constructor <;> intro h <;> omega

/-- Das Ergebnis ist ein Vielfaches von 10. -/
theorem runde10_vielfaches (n : Nat) : runde10 n % 10 = 0 := by
  unfold runde10
  omega

/-- Die Rundung verändert den Betrag um höchstens 5 Cent nach oben und höchstens 4 Cent nach unten. -/
theorem runde10_abstand (n : Nat) : runde10 n ≤ n + 5 ∧ n ≤ runde10 n + 4 := by
  unfold runde10
  omega

/-- Beide Schranken von `runde10_abstand` werden erreicht (5 Cent werden zu 10, 4 Cent zu 0); 15 wird 20, 14 wird 10. -/
theorem runde10_grenzen :
    runde10 5 = 5 + 5 ∧ 4 = runde10 4 + 4 ∧ runde10 15 = 20 ∧ runde10 14 = 10 := by
  decide

/-- Wiederholte Rundung ändert nichts mehr. -/
theorem runde10_idempotent (n : Nat) : runde10 (runde10 n) = runde10 n := by
  unfold runde10
  omega

/-- Die Rundung ist monoton: ein höherer Betrag wird nie zu einem niedrigeren gerundet. -/
theorem runde10_mono {a b : Nat} (h : a ≤ b) : runde10 a ≤ runde10 b := by
  unfold runde10
  omega

/-- Die Salzburger Kartensteuer ist für jede Grundlage und jeden Hundertsatz durch 10 teilbar. -/
theorem sbg_kartenabgabe_vielfaches (g s : Nat) : kartenabgabe .salzburg g s % 10 = 0 := by
  simp only [kartenabgabe]
  exact runde10_vielfaches _

/-- Die Salzburger Kartensteuer weicht von der auf ganze Cent abgerundeten Abgabe (`g * s / 100`) um höchstens 5 Cent nach oben und 4 Cent nach unten ab. -/
theorem sbg_kartenabgabe_abstand (g s : Nat) :
    kartenabgabe .salzburg g s ≤ g * s / 100 + 5 ∧ g * s / 100 ≤ kartenabgabe .salzburg g s + 4 := by
  simp only [kartenabgabe]
  exact runde10_abstand _

/-- Beispiel: Grundlage 10 Euro, 25 Hundertteile: 2,50 Euro; 10,01 Euro und 10,19 Euro: 2,50 Euro (2,5025 und 2,5475 auf ganze Cent abgerundet, dann auf 10 Cent); 10,20 Euro: 2,55 Euro wird 2,60 Euro. -/
example : kartenabgabe .salzburg 1000 25 = 250 ∧ kartenabgabe .salzburg 1001 25 = 250 ∧
    kartenabgabe .salzburg 1019 25 = 250 ∧ kartenabgabe .salzburg 1020 25 = 260 := by
  decide

/-! ## Freikarten in Salzburg (§ 9 Abs 2) -/

/-- Hilfssatz (Definitionssatz, ausgewiesen): Die Zahl der Karten in der Bemessung in Salzburg als Formel. -/
theorem sbg_karten_formel (a b c : Nat) :
    kartenInBemessung .salzburg a b c =
      some (a - (min b (a * 25 / 100) + min c (min (a * 5 / 100) 50))) := rfl

/-- Mindestens sieben Zehntel der ausgegebenen Karten bleiben in der Bemessung, für jede Zahl vergebener Freikarten. -/
theorem sbg_karten_mindestens_sieben_zehntel (a b c x : Nat)
    (h : kartenInBemessung .salzburg a b c = some x) : 7 * a ≤ 10 * x := by
  rw [sbg_karten_formel] at h
  simp only [Option.some.injEq] at h
  omega

/-- Je mehr Freikarten, desto weniger Karten in der Bemessung (beide Arten). -/
theorem sbg_karten_antiton (a b b' c c' x y : Nat) (hb : b ≤ b') (hc : c ≤ c')
    (hx : kartenInBemessung .salzburg a b c = some x) (hy : kartenInBemessung .salzburg a b' c' = some y) :
    y ≤ x := by
  rw [sbg_karten_formel] at hx hy
  simp only [Option.some.injEq] at hx hy
  omega

/-- Ohne Freikarten bleiben alle ausgegebenen Karten in der Bemessung. -/
theorem sbg_karten_ohne_frei (a : Nat) : kartenInBemessung .salzburg a 0 0 = some a := by
  simp [kartenInBemessung]

/-- Die sonstigen Freikarten verringern die Zahl der Karten in der Bemessung um höchstens 50 („höchstens aber 50 Stück“), wie viele es auch sind. -/
theorem sbg_sonstige_hoechstens_50 (a b c x y : Nat)
    (hx : kartenInBemessung .salzburg a b 0 = some x) (hy : kartenInBemessung .salzburg a b c = some y) :
    x ≤ y + 50 := by
  rw [sbg_karten_formel] at hx hy
  simp only [Option.some.injEq] at hx hy
  omega

/-- Mehr ausgegebene Karten können weniger Karten in der Bemessung ergeben: Bei 5 Berufs- und 1 sonstigen Freikarte sind es bei 19 ausgegebenen Karten 15, bei 20 nur 14
    (die Obergrenzen von 25 und 5 Hundertteilen steigen von 4 auf 5 und von 0 auf 1). -/
theorem sbg_karten_nicht_monoton :
    kartenInBemessung .salzburg 19 5 1 = some 15 ∧ kartenInBemessung .salzburg 20 5 1 = some 14 := by
  decide

/-- Der Rückgang ist je ausgegebener Karte höchstens eins: Mit einer ausgegebenen Karte mehr sinkt die Zahl der Karten in der Bemessung um höchstens eine. -/
theorem sbg_karten_fast_monoton (a b c x y : Nat)
    (hx : kartenInBemessung .salzburg a b c = some x) (hy : kartenInBemessung .salzburg (a + 1) b c = some y) :
    x ≤ y + 1 := by
  rw [sbg_karten_formel] at hx hy
  simp only [Option.some.injEq] at hx hy
  omega

/-- Ab zwei zusätzlichen ausgegebenen Karten gibt es keinen Rückgang mehr: Bei `a + 2 ≤ a'` ausgegebenen Karten kommen nie weniger Karten in die Bemessung als bei `a` (bei gleichen Freikarten; die Obergrenzen steigen nur um eine Karte je vier bzw. zwanzig zusätzliche Karten). -/
theorem sbg_karten_ab_zwei_mehr_nie_weniger (a a' b c x y : Nat) (h : a + 2 ≤ a')
    (hx : kartenInBemessung .salzburg a b c = some x) (hy : kartenInBemessung .salzburg a' b c = some y) :
    x ≤ y := by
  rw [sbg_karten_formel] at hx hy
  simp only [Option.some.injEq] at hx hy
  omega

/-- Beispiel zu `sbg_karten_ab_zwei_mehr_nie_weniger` an der Stelle des Rückgangs: Bei 5 Berufs- und 1 sonstigen Freikarte sind es bei 19 Karten 15, bei 21 Karten ebenfalls 15 (nicht weniger), nur bei 20 Karten 14 (Schritt um eine Karte). -/
example : kartenInBemessung .salzburg 19 5 1 = some 15 ∧ kartenInBemessung .salzburg 21 5 1 = some 15 ∧
    kartenInBemessung .salzburg 20 5 1 = some 14 := by decide

/-! ## Kartenpreis und Grundlage -/

/-- Grundlage und Abgabe zusammen (Länder mit Bemessung ohne Abgabe, hier Kärnten) liegen für jeden Kartenpreis und jeden Hundertsatz unter 100 höchstens zwei Cent unter dem Preis, nie darüber.
    Die Abgabe ist hier die auf ganze Cent abgerundete Kartensteuer aus der abgerundeten Grundlage. -/
theorem kartenpreis_abstand (p s : Nat) (hs : s < 100) :
    grundlageAusKartenpreis .kaernten p s + abgabeAusKartenpreis .kaernten p s ≤ p ∧
    p ≤ grundlageAusKartenpreis .kaernten p s + abgabeAusKartenpreis .kaernten p s + 2 := by
  simp only [abgabeAusKartenpreis, grundlageAusKartenpreis, bemessung, kartenabgabe]
  have hd := Nat.div_add_mod (p * 100) (100 + s)
  have hr := Nat.mod_lt (p * 100) (show 0 < 100 + s by omega)
  generalize p * 100 / (100 + s) = g at hd ⊢
  generalize p * 100 % (100 + s) = r at hd hr
  have hd2 := Nat.div_add_mod (g * s) 100
  have hr2 := Nat.mod_lt (g * s) (show 0 < 100 by omega)
  generalize g * s / 100 = a at hd2 ⊢
  generalize g * s % 100 = r2 at hd2 hr2
  rw [Nat.add_mul] at hd
  rw [Nat.mul_comm s g] at hd
  omega

/-- Bei 25 Hundertteilen (Höchstsatz, Teiler von 100) fehlen Grundlage und Abgabe zusammen höchstens einen Cent zum Kartenpreis, nie ist die Summe höher (Kärnten, für jeden Preis). Das gilt nicht für jeden Satz unter 25: bei 15 Hundertteilen und 0,08 Euro sind es zwei Cent (Grundlage 6, Abgabe 0; Beispiel unten). -/
theorem kartenpreis_abstand_25 (p : Nat) :
    grundlageAusKartenpreis .kaernten p 25 + abgabeAusKartenpreis .kaernten p 25 ≤ p ∧
    p ≤ grundlageAusKartenpreis .kaernten p 25 + abgabeAusKartenpreis .kaernten p 25 + 1 := by
  simp only [abgabeAusKartenpreis, grundlageAusKartenpreis, bemessung, kartenabgabe]
  have hd := Nat.div_add_mod (p * 100) (100 + 25)
  have hr := Nat.mod_lt (p * 100) (show 0 < 100 + 25 by omega)
  generalize p * 100 / (100 + 25) = g at hd ⊢
  generalize p * 100 % (100 + 25) = r at hd hr
  have hd2 := Nat.div_add_mod (g * 25) 100
  have hr2 := Nat.mod_lt (g * 25) (show 0 < 100 by omega)
  generalize g * 25 / 100 = a at hd2 ⊢
  generalize g * 25 % 100 = r2 at hd2 hr2
  omega

/-- Wie `kartenpreis_abstand_25` bei 10 Hundertteilen (Höchstsatz bei Filmvorführungen, Teiler von 100): höchstens ein Cent fehlt, nie ist die Summe höher. -/
theorem kartenpreis_abstand_10 (p : Nat) :
    grundlageAusKartenpreis .kaernten p 10 + abgabeAusKartenpreis .kaernten p 10 ≤ p ∧
    p ≤ grundlageAusKartenpreis .kaernten p 10 + abgabeAusKartenpreis .kaernten p 10 + 1 := by
  simp only [abgabeAusKartenpreis, grundlageAusKartenpreis, bemessung, kartenabgabe]
  have hd := Nat.div_add_mod (p * 100) (100 + 10)
  have hr := Nat.mod_lt (p * 100) (show 0 < 100 + 10 by omega)
  generalize p * 100 / (100 + 10) = g at hd ⊢
  generalize p * 100 % (100 + 10) = r at hd hr
  have hd2 := Nat.div_add_mod (g * 10) 100
  have hr2 := Nat.mod_lt (g * 10) (show 0 < 100 by omega)
  generalize g * 10 / 100 = a at hd2 ⊢
  generalize g * 10 % 100 = r2 at hd2 hr2
  omega

/-- Beispiel zu `kartenpreis_abstand_25` und `kartenpreis_abstand_10`: Preis 0,35 Euro, 25 und 10 Hundertteile: höchstens ein Cent fehlt (28 + 7 = 35, 31 + 3 = 34); bei 15 Hundertteilen und 0,08 Euro fehlen dagegen zwei Cent (Grundlage 6, Abgabe 0). -/
example : grundlageAusKartenpreis .kaernten 35 25 + abgabeAusKartenpreis .kaernten 35 25 = 35 ∧
    grundlageAusKartenpreis .kaernten 35 10 + abgabeAusKartenpreis .kaernten 35 10 + 1 = 35 ∧
    grundlageAusKartenpreis .kaernten 8 15 + abgabeAusKartenpreis .kaernten 8 15 + 2 = 8 := by decide

/-- Beispiel: Preis 0,35 Euro, 3 Hundertteile: Grundlage 33, Abgabe 0, zwei Cent unter dem Preis; Preis 9,01 Euro, 25 Hundertteile: 720 + 180 = 900, ein Cent darunter. -/
example : grundlageAusKartenpreis .kaernten 35 3 + abgabeAusKartenpreis .kaernten 35 3 + 2 = 35 ∧
    grundlageAusKartenpreis .kaernten 901 25 + abgabeAusKartenpreis .kaernten 901 25 + 1 = 901 := by
  decide

/-! ## Flächenabgabe (Burgenland § 10, Salzburg § 18) -/

/-- „für je angefangene 10 m2“: Die Zahl der angefangenen Zehner ist `m2 / 10` und höchstens um eins größer; sie deckt die Fläche und überschreitet sie um weniger als 10 m². (Entfaltung von `zehner`, Definitionssatz, ausgewiesen.) -/
theorem zehner_angefangen (m2 : Nat) :
    m2 ≤ zehner m2 * 10 ∧ zehner m2 * 10 < m2 + 10 ∧ m2 / 10 ≤ zehner m2 ∧ zehner m2 ≤ m2 / 10 + 1 := by
  unfold zehner
  omega

/-- Die Flächenabgabe wächst mit der Fläche (jedes Land und jeder Satz, auch im Freien). -/
theorem flaechenabgabe_monoton (l : Land) (m2 m2' : Nat) (f : Bool) (s x y : Nat) (h : m2 ≤ m2')
    (hx : flaechenabgabe l m2 f s = some x) (hy : flaechenabgabe l m2' f s = some y) : x ≤ y := by
  have hz : zehner m2 ≤ zehner m2' := by unfold zehner; omega
  have hm : s * zehner m2 ≤ s * zehner m2' := Nat.mul_le_mul_left _ hz
  have hm2 : 105 * zehner m2 ≤ 105 * zehner m2' := Nat.mul_le_mul_left _ hz
  have hm3 : 134 * zehner m2 ≤ 134 * zehner m2' := Nat.mul_le_mul_left _ hz
  cases l <;> cases f <;> simp [flaechenabgabe, flaechensatz, runde10] at hx hy <;> omega

/-- Im Freien ist die Flächenabgabe nie höher als sonst (jedes Land, jede Fläche, jeder Satz; „mit der Hälfte dieses Satzes“, Hälfte abgerundet, Lesart). -/
theorem flaechenabgabe_freien_nie_mehr (l : Land) (m2 : Nat) (s x y : Nat)
    (hx : flaechenabgabe l m2 true s = some x) (hy : flaechenabgabe l m2 false s = some y) : x ≤ y := by
  cases l <;> simp [flaechenabgabe, flaechensatz, runde10] at hx hy <;> omega

/-- Burgenland: Die Flächenabgabe ist 1,05 Euro je angefangene 10 m², unabhängig vom eingegebenen Satz (Hilfssatz, Definitionssatz, ausgewiesen, zu `burgenland_flaeche_fest`, mit der Formel). -/
theorem burgenland_flaeche_formel (m2 s : Nat) :
    flaechenabgabe .burgenland m2 false s = some (105 * zehner m2) := by
  simp [flaechenabgabe, flaechensatz]

/-- Salzburg: Ein Satz über 1,34 Euro je angefangene 10 m² ist unzulässig (`none`), für jede Fläche, im Freien wie sonst. (Definitionssatz, ausgewiesen.) -/
theorem flaechenabgabe_sbg_ueber (m2 s : Nat) (f : Bool) (h : 134 < s) :
    flaechenabgabe .salzburg m2 f s = none := by
  simp [flaechenabgabe, flaechensatz]
  omega

/-- Salzburg: Die Flächenabgabe überschreitet die auf 10 Cent gerundete Rechnung mit dem Höchstsatz 1,34 Euro nie (für jede Fläche und jeden zulässigen Satz). -/
theorem flaechenabgabe_sbg_hoechstens (m2 s x : Nat) (f : Bool)
    (hx : flaechenabgabe .salzburg m2 f s = some x) : x ≤ runde10 (134 * zehner m2) := by
  have hm : s * zehner m2 ≤ 134 * zehner m2 := Nat.mul_le_mul_right _ (by
    simp [flaechenabgabe, flaechensatz] at hx; omega)
  cases f <;> simp [flaechenabgabe, flaechensatz, runde10] at hx ⊢ <;> omega

/-- Beispiel (scharfe Stelle von `flaechenabgabe_sbg_hoechstens`): 25 m² sind drei Zehner, `runde10 (134 * 3)` ist 400, und die Abgabe im Saal bei 1,34 Euro Satz ist genau 400. -/
example : flaechenabgabe .salzburg 25 false 134 = some (runde10 (134 * zehner 25)) ∧ runde10 (134 * zehner 25) = 400 := by decide

/-- Beispiel (scharfe Stelle von `sbg_karten_mindestens_sieben_zehntel`, Schranke `7 * a ≤ 10 * x` mit Gleichheit): 20 ausgegebene Karten, 5 Berufs- und 1 sonstige Freikarte: 14 Karten in der Bemessung, `7 * 20 = 10 * 14`. Dazu `sbg_karten_antiton`: bei 3 statt 5 Berufs-Freikarten sind es 16 (nicht weniger). -/
example : kartenInBemessung .salzburg 20 5 1 = some 14 ∧ 7 * 20 = 10 * 14 ∧ kartenInBemessung .salzburg 20 3 1 = some 16 := by decide

/-- Beispiel (scharfe Stelle von `sbg_sonstige_hoechstens_50`): bei 2 000 ausgegebenen Karten und 60 sonstigen Freikarten bleiben 1 950 in der Bemessung, ohne sie 2 000; der Unterschied ist genau 50. -/
example : kartenInBemessung .salzburg 2000 0 60 = some 1950 ∧ kartenInBemessung .salzburg 2000 0 0 = some 2000 := by decide

/-- Beispiel: 25 m² sind drei angefangene Zehner; Burgenland 3,15 Euro, im Freien 1,57 Euro; Salzburg bei 1,34 Euro: 4,02 Euro wird 4,00 Euro, im Freien 2,01 Euro wird 2,00 Euro. -/
example : flaechenabgabe .burgenland 25 false 0 = some (105 * zehner 25) ∧ flaechenabgabe .burgenland 25 true 7 = some 157 ∧
    flaechenabgabe .salzburg 25 false 134 = some 400 ∧ flaechenabgabe .salzburg 25 true 134 = some 200 := by
  decide

/-- Beispiele zu `runde10_mono`, `runde10_idempotent` und `flaechenabgabe_sbg_ueber` an Zahlen: 2,54 Euro (gerundet 2,50) wird nie höher gerundet als 2,55 Euro
(gerundet 2,60); 2,60 Euro bleiben bei erneuter Rundung; ein Salzburger Satz von 1,35 Euro je angefangene 10 m² ist unzulässig. -/
example : runde10 254 ≤ runde10 255 ∧ runde10 (runde10 255) = runde10 255 ∧ flaechenabgabe .salzburg 25 false 135 = none :=
  ⟨runde10_mono (by decide), runde10_idempotent 255, flaechenabgabe_sbg_ueber 25 135 false (by decide)⟩

/-- Beispiele zu `flaechenabgabe_monoton` und `flaechenabgabe_freien_nie_mehr` (Annahmen an Zahlen erfüllt): Burgenland 25 m² (drei Zehner, 3,15 Euro) gegen
31 m² (vier Zehner, 4,20 Euro); Salzburg 25 m² bei 1,34 Euro im Freien 2 Euro, im Saal 4 Euro. -/
example : 315 ≤ 420 ∧ 200 ≤ 400 :=
  ⟨flaechenabgabe_monoton .burgenland 25 31 false 0 315 420 (by decide) (by decide) (by decide),
    flaechenabgabe_freien_nie_mehr .salzburg 25 134 200 400 (by decide) (by decide)⟩

end AustrianLawLean.GemeindeAbg.VergnuegungssteuerAllaussagen
