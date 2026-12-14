# Semantische Prüfung (Auftrag B: Lean-Aussagen) — Bestattungsrecht vier Länder

Geprüfte Dateien:
- `AustrianLawLean/BgldLBG/Fristen.lean`
- `AustrianLawLean/OoeLBG/Fristen.lean`
- `AustrianLawLean/StmkLBG/Fristen.lean`
- `AustrianLawLean/StmkLBG/Angehoerige.lean`
- `AustrianLawLean/KtnBStG/Fristen.lean`
- `AustrianLawLean/KtnBStG/Angehoerige.lean`
- `AustrianLawLean/Fragen/BestattungLaender.lean`

Prüfungsgegenstand waren ausschließlich die Lean-Aussagen (Sätze, Beispiele, Fragen) im Verhältnis zu ihrer Prosa (Dateikopf, `## Befunde`, Docstrings) sowie Vollständigkeit der erreichten Ausgänge und Erfüllbarkeit der Voraussetzungen, ohne Abgleich mit dem Gesetzestext. Leere (nie erfüllbare) Voraussetzungen oder Beispiele ohne Nicht-Leerheit wurden nicht gefunden.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/StmkLBG/Angehoerige.lean` — `## Befunde` (Z. 35–36) / `ehegatte_vor_kindern` (Z. 84–86)
* **Behauptung in `## Befunde`:** „Ist eine Ehegattin bzw. ein Ehegatte oder eine eingetragene Partnerin bzw. ein eingetragener Partner vorhanden, bestimmt diese Person Art und Ort, gleichgültig, wer sonst da ist.“
* **Tatsächliche Lean-Aussage:** `theorem ehegatte_vor_kindern (vorhanden : Gruppe → Bool) (h : vorhanden .ehegatteOderPartner = true) : bestimmung vorhanden true = .gruppe .ehegatteOderPartner`
* **Warum Fund:** `## Befunde` verschweigt die wesentliche Zusatzvoraussetzung `einig = true` (im Docstring des Satzes steht „und einig“, in `## Befunde` fehlt sie).
* **Gegenbeispiel:** Für `vorhanden := fun g => g == .ehegatteOderPartner` und `einig := false` gilt `bestimmung vorhanden false = .erdbestattungKraftGesetzes`.

### 2. `AustrianLawLean/StmkLBG/Angehoerige.lean` — `## Befunde` (Z. 38–39) / `eltern_ohne_vorrang_bestimmen` (Z. 89–93)
* **Behauptung in `## Befunde`:** „Umgekehrt gilt: Sind weder Ehegatte noch Kinder da und die Berechtigten einig, bestimmen die Eltern (`eltern_ohne_vorrang_bestimmen`, hinreichend).“
* **Tatsächliche Lean-Aussage:** `theorem eltern_ohne_vorrang_bestimmen` verlangt zusätzlich `(h3 : vorhanden .eltern = true)`.
* **Warum Fund:** `## Befunde` lässt die wesentliche Voraussetzung weg, dass Eltern überhaupt vorhanden sind.
* **Gegenbeispiel:** Für `vorhanden := fun _ => false` (oder `fun g => g == .haushaltsgemeinschaft`) und `einig := true` sind weder Ehegatte noch Kinder da und `einig = true`, dennoch bestimmen nicht die Eltern, sondern es ergibt sich `.erdbestattungKraftGesetzes` bzw. `.gruppe .haushaltsgemeinschaft`.

### 3. `AustrianLawLean/StmkLBG/Fristen.lean` — `example` (Z. 96–97)
* **Behauptung im Docstring:** „Vor dem Todestag ist die Bestattung **nie** rechtzeitig (der 12. Dezember 2026 liegt vor dem Tod am 13. Dezember).“
* **Tatsächliche Lean-Aussage:** `example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 12⟩ = false := by decide`
* **Warum Fund:** Das Wort „nie“ verspricht eine Allaussage (`∀ tod bestattung, bestattung.toTag < tod.toTag → rechtzeitig tod bestattung = false`), bewiesen wird aber nur ein einzelnes konkretes Datumspaar.

### 4. `AustrianLawLean/StmkLBG/Fristen.lean` — `example` (Z. 79–81)
* **Behauptung im Docstring:** „Die Bestattung am Todestag selbst ist rechtzeitig (ob sie tatsächlich vor dem Schein möglich ist, regelt der Schein, nicht die Frist).“
* **Tatsächliche Lean-Aussage:** `example : erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 13⟩ = true := by decide`
* **Warum Fund:** Allgemeine Behauptung ohne Quantor (`∀ d, rechtzeitig d d = true`), bewiesen nur für ein einzelnes Datum `⟨2026, 12, 13⟩` (und über `erlaubt true` statt `rechtzeitig`).

### 5. `AustrianLawLean/OoeLBG/Fristen.lean` — `## Befunde` (Z. 33–34) / `obergrenze_ohne_kuehlung` (Z. 65–66) & `obergrenze_mit_kuehlung` (Z. 69–70)
* **Behauptung in `## Befunde`:** „Ohne Kühlung endet der Zeitraum mit der Stunde 96 (`obergrenze_ohne_kuehlung`), mit Kühlung mit der Stunde 240 (`obergrenze_mit_kuehlung`).“
* **Tatsächliche Lean-Aussage:** `obergrenze_ohne_kuehlung` beweist nur `erlaubt false 95 = true ∧ erlaubt false 96 = false`, `obergrenze_mit_kuehlung` nur `erlaubt true 239 = true ∧ erlaubt true 240 = false`.
* **Warum Fund:** Anders als bei der Untergrenze (`vor_48_nie` mit `∀ stunden < 48`) gibt es für beide Obergrenzen keinen allquantifizierten Satz (`∀ stunden, 96 ≤ stunden → erlaubt false stunden = false` bzw. `240 ≤ stunden → erlaubt true stunden = false`); bewiesen sind nur Einzelwerte.

### 6. `AustrianLawLean/KtnBStG/Angehoerige.lean` — `example` (Z. 96–101)
* **Behauptung im Docstring (Z. 96):** „Die Nachkommen gehen den Vorfahren vor, die Vorfahren den Geschwistern (Rangfolge des Abs 3 Satz 2).“
* **Tatsächliche Lean-Aussage:** Zwei konkrete Einzelwert-`example`s (`fun s => s == .volljaehrigeNachkommen || s == .vorfahren` in Z. 97–98 und `fun s => s == .vorfahren || s == .volljaehrigeGeschwister` in Z. 100–101).
* **Warum Fund:** Die Prosa formuliert allgemeine Vorrangregeln ohne `∀` über beliebige `vorhanden`-Belegungen (z. B. unabhängig davon, ob `haushalt` vorhanden ist). Zudem deckt das erste `example`, über dem der Docstring steht, nur den ersten Teil („Nachkommen vor Vorfahren“) ab, während der zweite Teil erst im nächsten unkommentierten `example` steht.

### 7. `AustrianLawLean/Fragen/BestattungLaender.lean` — `frage_stmk_kinder_vor_eltern` (Z. 34–40)
* **Behauptung in Frage/Antwort:** „Gehen in der Steiermark die volljährigen Kinder den Eltern vor, wenn weder eine Ehegattin oder ein Ehegatte noch eine eingetragene Partnerin oder ein eingetragener Partner lebt, aber Kinder und Eltern da sind und sich die Berechtigten einig sind? **Antwort:** Ja, …“
* **Tatsächliche Lean-Aussage:** `theorem frage_stmk_kinder_vor_eltern : bestimmung (fun g => g == .volljaehrigeKinder || g == .eltern) true = .gruppe .volljaehrigeKinder := by decide`
* **Warum Fund:** Die Frage formuliert eine allgemeine Regel ohne Festlegung zu `.haushaltsgemeinschaft`; der Satz beweist sie aber nur für eine einzige feste Einzelbelegung (mit `haushaltsgemeinschaft = false`) statt allquantifiziert über alle `vorhanden : Gruppe → Bool` mit `vorhanden .ehegatteOderPartner = false`, `vorhanden .volljaehrigeKinder = true` und `vorhanden .eltern = true`.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/StmkLBG/Angehoerige.lean` — `bestimmung` (Z. 77–80) / `example` (Z. 115–119)
* **Warum Fund:** Nicht alle Ausgänge der Entscheidungsfunktion `bestimmung` werden durch Beispiele erreicht. Von den fünf möglichen Ergebnissen erreichen die `example`-Deklarationen nur `.gruppe .volljaehrigeKinder` (Z. 115) und `.erdbestattungKraftGesetzes` (Z. 119, nur über „niemand da“, nicht über `einig = false`). `.gruppe .ehegatteOderPartner` und `.gruppe .eltern` werden von keinem `example` erreicht; `.gruppe .haushaltsgemeinschaft` wird sogar von **keinem** `example` und **keinem** `theorem` in der gesamten Datei (und auch nicht in `Fragen/BestattungLaender.lean`) erreicht.

### 2. `AustrianLawLean/KtnBStG/Angehoerige.lean` — `obsorge` (Z. 73–76) / `example` (Z. 97–111)
* **Warum Fund:** Der Ausgang `.stufe .volljaehrigeGeschwister` der Entscheidungsfunktion `obsorge` wird von keinem `example` (und auch von keinem `theorem`) erreicht. Im Beispiel Z. 100 sind Geschwister zwar vorhanden, werden aber von `.vorfahren` verdrängt.

### 3. `AustrianLawLean/StmkLBG/Fristen.lean` — `ohne_schein_nie` (Z. 83–85) / `## Befunde` (Z. 41)
* **Warum Fund:** `ohne_schein_nie` folgt in einem Schritt unmittelbar aus der Definition `def erlaubt := scheinVorliegt && rechtzeitig tod bestattung` (`by simp [erlaubt]`), wird aber in `## Befunde` als eigener Befund geführt, ohne diese bloße Definitionsentfaltung im Docstring auszuweisen.

### 4. `AustrianLawLean/KtnBStG/Fristen.lean` — `keine_obergrenze` (Z. 45–50) / `## Befunde` (Z. 25–27)
* **Warum Fund:** `keine_obergrenze` entfaltet lediglich die Definition `def fruehestensZulaessig (stunden : Nat) : Bool := decide (36 ≤ stunden)` (`unfold fruehestensZulaessig; simp only [decide_eq_true_eq]; exact h`) und wird in `## Befunde` als Befund verkauft, ohne dies im Docstring auszuweisen.

### 5. `AustrianLawLean/OoeLBG/Fristen.lean` — `vor_48_nie` (Z. 52–57) / `## Befunde` (Z. 32)
* **Warum Fund:** `vor_48_nie` entfaltet lediglich das erste Konjunkt `decide (48 ≤ stunden)` der Definition `erlaubt`, ohne dies im Docstring auszuweisen.

### 6. `AustrianLawLean/StmkLBG/Angehoerige.lean` — `ehegatte_vor_kindern` (Z. 84–86), `eltern_ohne_vorrang_bestimmen` (Z. 89–93), `keiner_da_erdbestattung` (Z. 103–106), `uneinig_erdbestattung` (Z. 109–112) / `## Befunde` (Z. 35–40)
* **Warum Fund:** Alle vier Sätze sind einzeilige `simp`-Entfaltungen der Definition `bestimmung` / `rangfolge`, die in `## Befunde` als Befunde angeführt werden, ohne im Docstring als bloße Definitionsentfaltungen ausgewiesen zu sein.

### 7. `AustrianLawLean/KtnBStG/Angehoerige.lean` — `ehegatte_vor_allen` (Z. 79–81), `niemand_da_gemeinde` (Z. 92–94) / `## Befunde` (Z. 35–39)
* **Warum Fund:** Beide Sätze sind einzeilige `simp`-Entfaltungen der Definition `obsorge` / `rangfolge`, die in `## Befunde` als Befunde angeführt werden, ohne im Docstring als bloße Definitionsentfaltungen ausgewiesen zu sein.

### 8. `AustrianLawLean/BgldLBG/Fristen.lean` — Dateikopf (Z. 18–19), `erlaubtAbTotenbeschau` (Z. 52–55), `anker_totenbeschau` (Z. 63–66)
* **Warum Fund:** Der im Dateikopf (Z. 18–19) und im Docstring von `erlaubtAbTotenbeschau` (Z. 52–53) ausdrücklich genannte Fall „Liegt die Bestattung vor der Totenbeschau, ist sie unzulässig (Nat-Differenz 0)“ wird durch keinen Satz und kein Beispiel geprüft (z. B. `∀ beschau bestattung, bestattung < beschau → erlaubtAbTotenbeschau beschau bestattung = false`). Zudem weist `anker_totenbeschau` den Anker „Totenbeschau“ nur an einem einzigen Wertepaar (`20`, `30`) nach.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 7, Klasse 4: 8

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 3 Nr. 1, 2 (Befunde ohne „einig“ bzw. „Eltern da“) | Befunde ergänzt. |
| Klasse 3 Nr. 3, 4 (`example` mit „nie“ bzw. allgemeiner Aussage) | `vor_tod_nie` und `todestag_rechtzeitig` als Allaussagen bewiesen; die Beispiele dazu bleiben. |
| Klasse 3 Nr. 5 (Obergrenzen nur Einzelwerte) | `ab_96_ohne_kuehlung_nie` und `ab_240_nie` für alle Stunden. |
| Klasse 3 Nr. 6 (Ktn-Rangfolge Einzelwerte) | Aussage des Docstrings bezieht sich auf die Beispiele; Beispiel für Geschwister ergänzt. Allaussage nicht ergänzt: die Rangfolge ist eine Liste, ihre Wirkung zeigen `ehegatte_vor_allen` und die Beispiele. |
| Klasse 3 Nr. 7 (Frage Stmk Kinder vor Eltern) | Unverändert: die Frage nennt ihre Annahmen und der Satz beantwortet genau diese Belegung. |
| Klasse 4 Nr. 1, 2 (nicht erreichte Ausgänge) | Beispiele für Ehegatte, Eltern, Haushalt (Stmk) und Geschwister (Ktn) ergänzt. |
| Klasse 4 Nr. 3 bis 7 (Entfaltungen als Befund) | In Docstrings als Entfaltung ausgewiesen (Stmk `ohne_schein_nie`, Ktn `keine_obergrenze`, Oö `vor_48_nie`); im Kopf von `StmkLBG/Angehoerige.lean` als Gruppe ausgewiesen. Ktn-Sätze: nicht gesondert (Rangfolge-Eigenschaften der Liste, keine Definitionswiederholung im engeren Sinn). |
| Klasse 4 Nr. 8 (Bgld vor der Totenbeschau) | `vor_beschau_nie` für alle Stunden ergänzt. |
