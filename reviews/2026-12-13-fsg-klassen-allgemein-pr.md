# Semantische Prüfung: `AustrianLawLean/FSG/Klassen.lean` (Allgemeine Sätze über den Klassenumfang)

Geprüft nach `SKILL.md` (Achse 1: Rechtstext im Modulkopf ↔ Lean-Modell; Achse 2: Prosa in `## Befunde` und Docstrings ↔ Lean-Sätze). Keine Definition wurde geändert; Gegenstand sind der neue Befund-Absatz im Modulkopf (`AustrianLawLean/FSG/Klassen.lean`, Z. 86–89) sowie der neue Abschnitt „Allgemeine Sätze über den Klassenumfang (Tiefe)“ (Z. 448–565) mit den neun Sätzen (`kraftwagen_hat_klasse`, `kraftwagen_klassen_getrennt`, `kraftraeder_geschachtelt`, `berechtigt_mono`, `deckt_mono`, `abs1a_allgemein`, `abs1a_mono`, `a1_mit_b_allgemein`, `ohne_lenkberechtigung_allgemein`) und den sechs zugehörigen `example`-Blöcken.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

Alle Ungleichungs- und Implikationsrichtungen wurden gegen die Prosa geprüft:
* `kraftwagen_klassen_getrennt`: `inC1 f = true → inC f = true` („C1 liegt in C“), `inB` schließt `C1`, `C`, `D` aus, `inD` schließt `B`, `C1`, `C` aus.
* `kraftraeder_geschachtelt`: `inA1 → inKlasse .A`, `inA2 → inKlasse .A`, `a1Motorrad → abgeleitet = false → inA2` (11 kW ≤ 35 kW, 100 W/kg ≤ 200 W/kg).
* `berechtigt_mono` und `deckt_mono`: `∀ b, b ∈ besitz → b ∈ besitz'` impliziert Erhalt der Deckung („mehr Besitz deckt nie weniger“).
* `abs1a_allgemein` und `abs1a_mono`: `masseKg ≤ 4250`, `3500 < masseKg → … → 24 ≤ monate`, `m' ≤ m` („weniger Masse“) und `n ≤ n'` („mehr Besitzmonate“).
* `a1_mit_b_allgemein` und `ohne_lenkberechtigung_allgemein`: `n ≤ n'` (monoton in Monaten), `v' ≤ v` (antiton in der Bauartgeschwindigkeit), `a ≤ a'` (monoton im Alter).

Rundungen treten in den neuen Sätzen nicht auf.

---

## Klasse 2: Direkte sachliche Widersprüche

Keine Funde.

Die inhaltlichen Aussagen der Sätze stimmen mit den im Modulkopf zitierten Gesetzesbestimmungen (§ 1 Abs 3, 5, § 2 Abs 1 Z 2–5, 7, 9, 11, 13, Abs 1a mit 4250 kg, fünf Voraussetzungen und 24 Monaten, Abs 3 FSG) überein. Die Modellgrenzen (`inB` ohne Abs 1a, `inD1` ohne Untergrenze, `klasseBMitAbs1a` ohne Prüfung von Plätzen, Fahrzeugart und Österreich-Beschränkung) sind im Befund bzw. in den Docstrings offengelegt; die Lesarten sind im Befund, im Abschnittskopf und bei `kraftwagen_hat_klasse`, `kraftwagen_klassen_getrennt`, `kraftraeder_geschachtelt` sowie `abs1a_allgemein` als solche markiert.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `ohne_lenkberechtigung_allgemein`: Zweite Klausel („unter 16 Jahren gibt es sie nie“) ist wegen der Voraussetzung `h` leer (ex falso)

* **Datei / Deklaration:** `AustrianLawLean/FSG/Klassen.lean`, `ohne_lenkberechtigung_allgemein`, Z. 554–560.
* **Behauptung im Docstring:** „§ 1 Abs 5: Die Befreiung von der Lenkberechtigung ist in der Bauartgeschwindigkeit antiton und im Alter monoton; unter 16 Jahren gibt es sie nie.“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem ohne_lenkberechtigung_allgemein (v v' a a' : Nat) (hv : v' ≤ v) (ha : a ≤ a')
      (h : ohneLenkberechtigungErlaubt v a = true) :
      ohneLenkberechtigungErlaubt v' a' = true ∧ (a < 16 → ohneLenkberechtigungErlaubt v a = false)
  ```
* **Begründung:** Die Prämisse `h : ohneLenkberechtigungErlaubt v a = true` erzwingt bereits `16 ≤ a`. Zusammen mit `a < 16` ist die Voraussetzung der zweiten Implikation unerfüllbar (`False`), sodass die zweite Konjunktionshälfte leer wahr ist und den Satz „unter 16 Jahren gibt es sie nie“ inhaltlich nicht mitbeweist.
* **Konkretes Gegenbeispiel zur Anwendbarkeit:** Für `v = 5, a = 15` (wie im `example` Z. 563) lässt sich `ohneLenkberechtigungErlaubt 5 15 = false` nicht aus `ohne_lenkberechtigung_allgemein` ableiten, weil die erforderliche Prämisse `h : ohneLenkberechtigungErlaubt 5 15 = true` falsch ist. Die Aussage „unter 16 Jahren nie“ braucht eine eigene Klausel oder einen eigenen Satz ohne `h` (`∀ v a, a < 16 → ohneLenkberechtigungErlaubt v a = false`).

### 3.2 `a1_mit_b_allgemein`: Die drei Negativklauseln gelten nur unter der Prämisse `hh`, die jeweils die beiden anderen Voraussetzungen auf `true` bzw. `false` festlegt

* **Datei / Deklaration:** `AustrianLawLean/FSG/Klassen.lean`, `a1_mit_b_allgemein`, Z. 544–548.
* **Behauptung im Docstring:** „§ 2 Abs 1 Z 5 lit c: Die A1-Berechtigung mit Klasse B ist in den Monaten des Besitzes monoton; ohne jede der drei weiteren Voraussetzungen gibt es sie für keine Besitzdauer.“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem a1_mit_b_allgemein (n n' : Nat) (p a c : Bool) (h : n ≤ n') (hh : a1MitB n p a c = true) :
      a1MitB n' p a c = true ∧ (∀ k, a1MitB k true a c = false) ∧ (∀ k, a1MitB k p false c = false) ∧ (∀ k, a1MitB k p a false = false)
  ```
* **Begründung:** Weil `hh : a1MitB n p a c = true` vor der gesamten Konjunktion steht, sind `p = false`, `a = true` und `c = true` festgenagelt. Der Satz beweist `a1MitB k true a c = false` daher nicht für beliebige `a, c : Bool`, sondern nur für `a = true, c = true` (und analog bei den beiden übrigen Klauseln).
* **Konkretes Gegenbeispiel zur Anwendbarkeit:** Für eine Person in der Probezeit ohne praktische Ausbildung (`p = true, a = false, c = true`, z. B. `a1MitB 120 true false true = false`) ist `a1_mit_b_allgemein` nicht anwendbar, da `hh` mit `a = false` unerfüllbar ist. Die drei Negativklauseln gehören ohne `hh` und allquantifiziert über die übrigen Bool-Parameter formuliert.

### 3.3 Modulkopf `## Befunde` zu `kraftraeder_geschachtelt`: Deckung eines abgeleiteten A1-Motorrads durch Besitz von A2 ist nicht allgemein bewiesen

* **Datei / Deklaration:** `AustrianLawLean/FSG/Klassen.lean`, Modulkopf `## Befunde`, Z. 87–88, in Verbindung mit `kraftraeder_geschachtelt` (Z. 479–485) und `example` (Z. 489–492).
* **Behauptung im Befund:** „… ein A1-Motorrad auch in A2, außer es ist von einem Fahrzeug mit mehr als doppelter Leistung abgeleitet (`kraftraeder_geschachtelt`; dann deckt der Besitz von A2 das Fahrzeug dennoch über die Klasse A1).“
* **Tatsächliche Aussage im Lean-Code:** `kraftraeder_geschachtelt` enthält weder `deckt` noch `umfasst`, sondern beweist nur `(inA1 f = true → inKlasse .A f = true) ∧ (inA2 f = true → inKlasse .A f = true) ∧ (a1Motorrad f = true → f.abgeleitetVonDoppelterLeistung = false → inA2 f = true)`. Dass der Besitz von A2 ein abgeleitetes A1-Motorrad über A1 deckt, wird nur für ein einziges konkretes Motorrad `m` (125 ccm, 11 kW, 110 kg) im `example` Z. 489–492 geprüft (`deckt [.A2] m = true`), nicht allgemein für alle abgeleiteten A1-Motorräder.

---

## Klasse 4: Kleinere Unschärfen

### 4.1 Reine Definitionsentfaltungen nicht als solche im Docstring ausgewiesen

* **Datei / Deklarationen:** `AustrianLawLean/FSG/Klassen.lean`, `abs1a_allgemein` (Z. 521–530), `abs1a_mono` (Z. 532–536), `a1_mit_b_allgemein` (Z. 544–548), `ohne_lenkberechtigung_allgemein` (Z. 554–560) sowie `deckt_mono` (Z. 507–512) und `## Befunde` (Z. 88–89).
* **Begründung:** Nach `SKILL.md` (Abschnitt 2 Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein. `abs1a_allgemein` und `abs1a_mono` entfalten lediglich die einzeilige Definition `klasseBMitAbs1a` (Z. 386–388), `a1_mit_b_allgemein` nur die viergliedrige Konjunktion `a1MitB` (Z. 430–431) und `ohne_lenkberechtigung_allgemein` nur `bauartgeschwindigkeitKmh ≤ 10 && 16 ≤ alter` (`ohneLenkberechtigungErlaubt`, Z. 440–441). Anders als `berechtigt_mono` (Z. 494: „Eigenschaft des Modells, keine eigene Aussage des Gesetzes“) weisen weder diese Docstrings noch `deckt_mono` (Z. 507) darauf hin; im Befund (Z. 88–89) stehen `deckt_mono`, `abs1a_allgemein` und `abs1a_mono` wie eigenständige Rechtsbefunde.

### 4.2 Fehlende oder unvollständige Beispiele für die Voraussetzungen der allgemeinen Sätze

* **Datei / Deklarationen:** `AustrianLawLean/FSG/Klassen.lean`, Z. 487–564.
* **Begründung:**
  * `kraftraeder_geschachtelt` (Z. 479–492): Das einzige `example` (Z. 489–492) setzt `abgeleitetVonDoppelterLeistung := true` und erfüllt damit gerade **nicht** die Voraussetzung der dritten Klausel (`abgeleitetVonDoppelterLeistung = false`); auch `inKlasse .A m = true` (erste Klausel) und ein A2-Motorrad (zweite Klausel) werden im Beispiel nicht gezeigt.
  * `berechtigt_mono` (Z. 495–505): Hat kein eigenes `example` (insbesondere keines für den im Docstring hervorgehobenen Fall des Besitzes von D nach § 2 Abs 3 Z 6).
  * `a1_mit_b_allgemein` (Z. 545–552) und `ohne_lenkberechtigung_allgemein` (Z. 555–564): Die Beispiele prüfen nur einen einzelnen positiven Wert (`72` Monate bzw. `8 km/h, 17 Jahre`) und kein zweites Wertepaar `(n', …)` bzw. `(v', a')` für die Monotonie/Antitonie. Für die zweite Klausel von `ohne_lenkberechtigung_allgemein` ist wegen Fund 3.1 überhaupt kein Beispiel möglich, das ihre Voraussetzungen erfüllt.

### 4.3 Fehlplatzierter Klammerzusatz und ungenaue Bezeichnerzuordnung in `## Befunde`

* **Datei / Stelle:** `AustrianLawLean/FSG/Klassen.lean`, Modulkopf `## Befunde`, Z. 88–89.
* **Behauptung im Befund:** „Abs 1a reicht nie über 4250 kg (`a1_mit_b_allgemein` und `ohne_lenkberechtigung_allgemein` zeigen dasselbe für die A1-Berechtigung mit Klasse B und die Befreiung nach § 1 Abs 5; `berechtigt_mono` ist der Hilfssatz zu `deckt_mono`) und verlangt oberhalb von 3500 kg alle fünf Voraussetzungen und 24 Monate (`abs1a_allgemein`, `abs1a_mono`).“
* **Begründung:** Der Einschub „zeigen dasselbe“ steht grammatisch unmittelbar hinter „Abs 1a reicht nie über 4250 kg“, obwohl weder § 2 Abs 1 Z 5 lit c noch § 1 Abs 5 eine 4250-kg-Grenze kennen. Zudem steht `abs1a_mono` direkt hinter „verlangt oberhalb von 3500 kg alle fünf Voraussetzungen und 24 Monate“, obwohl `abs1a_mono` Monotonie in Masse und Monaten beweist (die in diesem Satz nicht genannt wird).

### 4.4 Ungenaue Verweise im Abschnittskopf und im Docstring von `kraftwagen_hat_klasse`

* **Datei / Stellen:** `AustrianLawLean/FSG/Klassen.lean`, Abschnittskopf Z. 450–451 und Docstring `kraftwagen_hat_klasse`, Z. 453–454.
* **Begründung:**
  * Z. 451 verweist auf „`umfasst` und `inKlasse` unten“ — beide Definitionen stehen *oben* im Modul (Z. 209 und Z. 251). Außerdem nennt der Abschnittskopf nur § 2 Abs 1 und 3, obwohl der Abschnitt auch § 2 Abs 1a und § 1 Abs 3, 5 umfasst.
  * Z. 454 nennt „Abs 3 Satz 2 ff“ unmittelbar nach „§ 2 Abs 1 Z 5, 7, 9, 11, 13“ ohne „§ 1“, was wie § 2 Abs 3 Satz 2 ff liest; gemeint ist § 1 Abs 3 Satz 2 ff (Feuerwehr, Rettungsdienst, Polizei; vgl. Z. 97).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 4

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 3.1 | `ohne_lenkberechtigung_allgemein` auf die Monotonie beschränkt; "unter 16 Jahren nie" jetzt als eigener Satz `ohne_lenkberechtigung_unter_16` ohne die leere Voraussetzung; Beispiel angepasst. |
| 3.2 | Die drei Negativklauseln stehen nun in `a1_mit_b_ohne_voraussetzung`, für alle Werte der übrigen Parameter; `a1_mit_b_allgemein` behält nur die Monotonie; Beispiel erweitert. |
| 3.3 | Befund im Modulkopf: die Deckung durch A2 wird nur am Beispiel gezeigt und ausdrücklich als nicht allgemein bewiesen bezeichnet. |
| 4.1 | Docstrings von `a1_mit_b_allgemein`, `ohne_lenkberechtigung_allgemein` nennen "Entfaltung ... Eigenschaft des Modells"; der Befund fasst diese Sätze als Eigenschaften des Modells zusammen, nicht als Aussage des Gesetzes. |
| 4.2 | Beispiel für ein nicht abgeleitetes Motorrad in A1, A2 und A ergänzt; Beispiele für Monotonie bei `a1MitB` und `ohneLenkberechtigungErlaubt` ergänzt. Kein eigenes Beispiel für `berechtigt_mono` (Hilfssatz, durch das Beispiel zu `deckt_mono` abgedeckt). |
| 4.3 | Befund-Absatz neu gegliedert, Zuordnung der Sätze korrigiert. |
| 4.4 | Verweise im Abschnittskopf ("oben", § 1 Abs 3 und 5, § 2 Abs 1, 1a, 3) und "§ 1 Abs 3 Satz 2 ff" korrigiert. |
