# Semantische Prüfung: HbG, HeimarbG, BSchEG (Lean-Aussagen)

Geprüfte Dateien:
* `AustrianLawLean/HbG/Geltung.lean`, `AustrianLawLean/HbG/Entgelt.lean`, `AustrianLawLean/HbG/Beendigung.lean`
* `AustrianLawLean/HeimarbG/Entgelt.lean`, `AustrianLawLean/HeimarbG/Pflichten.lean`, `AustrianLawLean/HeimarbG/Urlaub.lean`
* `AustrianLawLean/BSchEG/Anspruch.lean`, `AustrianLawLean/BSchEG/Hoehe.lean`
* `AustrianLawLean/Faelle/Heimarbeit.lean`, `AustrianLawLean/Faelle/Schlechtwetter.lean`
* `AustrianLawLean/Fragen/Hausbesorger.lean`, `AustrianLawLean/Fragen/Heimarbeit.lean`, `AustrianLawLean/Fragen/Schlechtwetter.lean`

Kurzüberblick zu den geprüften Schwerpunkten:
* **Unerfüllbare / leere Voraussetzungen:** Keine Funde; alle Hypothesen in den geprüften Sätzen sind erfüllbar.
* **Ungleichungsrichtungen und Rundungsrichtungen:** Keine Funde; alle Monotonie-, Antitonie-, Schranken- und Rundungsaussagen weisen in die richtige Richtung.
* **Stille `Bool`-Voreinstellungen:** Keine Funde; alle `Bool`-Felder in `structure`-Definitionen sind Pflichtfelder (einziger Default ist `ersatzwohnung : Wertung := .offen` in `HbG.Beendigung.Kuendigungslage`).
* **Funde** liegen in Klasse 3 (Prosa verspricht mehr als der Satz; Wertung zu `Bool` gepresst; reine Definitionsentfaltungen als Befunde ohne Ausweisung) und Klasse 4 (fehlende Gegenbeispiele an Grenzen und kleinere Unschärfen).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen, nicht mitbewiesene Teile, unausgewiesene Definitionsentfaltungen

### 1. `AustrianLawLean/HbG/Entgelt.lean` — `krankheit_laenger_ab_25` (Z. 233–238, `## Befunde` Z. 54–57)
* **Klasse:** 3
* **Behauptung (Docstring / Befund):** „Ab 25 Dienstjahren gibt es bei Krankheit zwölf, bei Arbeitsunfall nur zehn Wochen mit vollem Entgelt (und bei Krankheit zusätzlich vier mit halbem, Annahme 2).“
* **Tatsächliche Lean-Aussage:** `(dj : Nat) (h : 25 ≤ dj) : volleWochenUnfall dj < volleWochenKrankheit dj`.
* **Warum Fund:** Der Satz beweist weder die konkreten Zahlen 12 und 10 noch die vier zusätzlichen Wochen mit halbem Entgelt. Außerdem gilt er nur in eine Richtung (`→` statt `↔`), und `unfall_grenzen` (Z. 268–271) prüft nur `dj = 14` und `15`, nicht den Übergang bei `dj = 24`/`25` für den Vergleich mit `volleWochenKrankheit`.

### 2. `AustrianLawLean/HbG/Beendigung.lean` — `grund_schlaegt_offen` (Z. 336–342, `## Befunde` Z. 102–104)
* **Klasse:** 3
* **Behauptung (Docstring / Befund):** „Steht in der Kündigung ein erheblicher Grund fest, bleibt die offene Wertung der Ersatzwohnung ohne Einfluss; `Kuendigung.ersatzwohnungOffen` entsteht nur ohne festgestellten Grund.“
* **Tatsächliche Lean-Aussage:** `(h : k.gruende = g :: rest) : pruefen k ≠ .ersatzwohnungOffen` (Beweis: `unfold pruefen; rw [h]; split <;> simp`).
* **Warum Fund:** Erstens beweist der Satz nicht, dass die Wertung der Ersatzwohnung ohne Einfluss bleibt (`pruefen { k with ersatzwohnung := w } = pruefen k`), sondern nur, dass der Ausgang nicht `.ersatzwohnungOffen` ist. Zweitens entfaltet der Satz lediglich den `g :: _`-Zweig von `pruefen` und wird unter `## Befunde` geführt, ohne im Docstring als definitorische Entfaltung ausgewiesen zu sein.

### 3. `AustrianLawLean/Fragen/Schlechtwetter.lean` — `frage_anwesenheit` (Z. 45–48)
* **Klasse:** 3
* **Behauptung (Frage / Antwort):** Frage: „Verliere ich damit den Anspruch auf Schlechtwetterentschädigung?“ Antwort: „Nein. […] Bei einer Anordnung von genau drei Stunden (180 Minuten) mit Unterkunft wäre es anders: Wer dann geht, verliert den Anspruch.“
* **Tatsächliche Lean-Aussage:** `anordnungRechtmaessig 240 true = false ∧ anordnungRechtmaessig 180 true = true`.
* **Warum Fund:** Der Satz prüft nur die Hilfsfunktion `anordnungRechtmaessig`, nicht aber den eigentlichen Anspruchsverlust oder -erhalt über `pruefe` bzw. `verbleibVerloren` (obwohl Frage und Antwort ausdrücklich auf den Anspruch abstellen).

### 4. `AustrianLawLean/BSchEG/Anspruch.lean` — `verbleib_grenze` (Z. 529–539) i. V. m. `Lage.unterkunftVorhanden` (Z. 324–325)
* **Klasse:** 3
* **Behauptung (Docstring / Norm):** § 5 Abs 2 Satz 3 BSchEG verlangt „entsprechende Unterkünfte“; `verbleib_grenze` (Z. 529–539) schließt daraus bei `unterkunftVorhanden := true` feststehend auf `.keinAnspruch .verbleibVerweigert` und bei `false` auf `.anspruch`.
* **Tatsächliche Lean-Aussage:** `Lage.unterkunftVorhanden : Bool` presst den unbestimmten Rechtsbegriff „entsprechende Unterkünfte“ zu einem `Bool`, während im selben § 5 Abs 2 (Satz 1 und 2) die Zumutbarkeit (`andereArbeitZumutbar : Wertung`) ehrlich als dreiwertige `Wertung` modelliert ist.
* **Warum Fund:** Eine gesetzliche Wertung wird zu `Bool` gepresst, ohne dass diese Vereinfachung unter `## Nicht modelliert` ausgewiesen ist (anders als etwa bei `Person.eigenregieGleichwertig`, Z. 114–115).

### 5. `AustrianLawLean/HbG/Geltung.lean` — `pruefen_gilt_gdw` (Z. 146–154) und `nach_stichtag_nie` (Z. 156–161)
* **Klasse:** 3
* **Behauptung (`## Befunde` Z. 50–55):** Werden als eigenständige Befunde („Der Stichtag trennt scharf“, „Alle Voraussetzungen zusammen“) präsentiert.
* **Tatsächliche Lean-Aussage:** `nach_stichtag_nie` ist `unfold pruefen nachStichtag; rw [h]; rfl` (erster `if`-Zweig von `pruefen`); `pruefen_gilt_gdw` entfaltet die vier `if`/`match`-Bedingungen von `pruefen` (`unfold pruefen; cases ... <;> simp`).
* **Warum Fund:** Reine Definitionsentfaltungen werden unter `## Befunde` verkauft, ohne im Docstring als solche ausgewiesen zu sein.

### 6. `AustrianLawLean/HeimarbG/Entgelt.lean` — `wartezeit_ab_31_ganz` (Z. 120–122), `unkostenzuschlag_zaehlt_nicht` (Z. 161–164), `urlaubsgrundlage_enthaelt_feiertagsentgelt` (Z. 166–169), `erhoehter_zuschlag_differenz` (Z. 187–191) und `volle_arbeit_keine_differenz` (Z. 301–305)
* **Klasse:** 3
* **Behauptung (`## Befunde` Z. 67–79 und Docstrings):** Alle fünf Deklarationen werden als `Befund` geführt.
* **Tatsächliche Lean-Aussage:** `unkostenzuschlag_zaehlt_nicht` ist `⟨rfl, rfl⟩`; `urlaubsgrundlage_enthaelt_feiertagsentgelt` ist `simp [umfassendeGrundlage, feiertagsgrundlage]` (definitorisch `rfl`); `wartezeit_ab_31_ganz`, `erhoehter_zuschlag_differenz` und `volle_arbeit_keine_differenz` entfalten unmittelbar einen einzelnen `if`-Zweig bzw. `g * 13 = g * 12 + g`.
* **Warum Fund:** Sätze, die allein aus der Definition folgen, werden als Befunde verkauft, ohne im Docstring als definitorische Entfaltung ausgewiesen zu sein.

### 7. `AustrianLawLean/HeimarbG/Urlaub.lean` — `zwei_halbjahre_ein_jahr` (Z. 100–106, `## Befunde` Z. 48)
* **Klasse:** 3
* **Behauptung (`## Befunde` Z. 48, Docstring Z. 100–101):** „Zwei Halbjahre sind ein Jahr“ — „Zwei Blöcke zu je sechs Monaten geben zusammen genau so viel Urlaub wie ein Zeitraum von zwölf Monaten: Die Aufteilung in Blöcke verliert nichts (bei gleicher Gesamtdauer).“
* **Tatsächliche Lean-Aussage:** `∃ a, ausmassHalbeWerktage 6 g = some a ∧ ausmassHalbeWerktage 12 g = some (a + a)` (Beweis: `6 * k + 6 * k = 12 * k`).
* **Warum Fund:** Der Satz entfaltet lediglich die lineare Multiplikation in `ausmassHalbeWerktage` bei identischem `g` (wobei `g` sogar kleiner als 12 sein darf, z. B. `g = 0`), ohne als definitorische Entfaltung ausgewiesen zu sein.

### 8. `AustrianLawLean/BSchEG/Anspruch.lean` — `schlechtwetter_hitze_nur_lit_a` (Z. 573–574), `schlechtwetter_nicht_hitze` (Z. 576–579), `anspruchW_feiertag_nein_allgemein` (Z. 460–464), `anspruchW_keinLohnausfall_nein_allgemein` (Z. 466–470) und `vorrang_allgemeiner_ausfall` (Z. 497–501)
* **Klasse:** 3
* **Behauptung (`## Befunde` Z. 96–103, `## Rechtsprechung` Z. 68–70):** Als Befunde bzw. Rechtsprechungssatz geführt.
* **Tatsächliche Lean-Aussage:** `schlechtwetter_hitze_nur_lit_a` ist `rfl`; `schlechtwetter_nicht_hitze`, `anspruchW_feiertag_nein_allgemein`, `anspruchW_keinLohnausfall_nein_allgemein` und `vorrang_allgemeiner_ausfall` (`simp [verhinderung]`) entfalten unmittelbar den jeweiligen Zweig der Definition.
* **Warum Fund:** Keine dieser fünf Aussagen ist im Docstring als definitorische Entfaltung ausgewiesen (anders als z. B. `HbG.Beendigung.schutz_unabhaengig_von_anderer_wohnung`, wo dies ausdrücklich vermerkt ist).

### 9. `AustrianLawLean/BSchEG/Hoehe.lean` — `kappung_ausland` (Z. 129–130) und `zuschlaege_aussen_vor` (Z. 185–189)
* **Klasse:** 3
* **Behauptung (`## Befunde` Z. 59–62):** Als Befunde („Auf Auslandsbaustellen gilt der Deckel nicht“, „Zuschläge ändern daran nichts“) angeführt.
* **Tatsächliche Lean-Aussage:** Beide Beweise sind `rfl` (der `else`-Zweig von `kappung` bzw. unbenutzte Felder in `Lohn.massgeblich`).
* **Warum Fund:** Reine Definitionsentfaltungen, die unter `## Befunde` stehen, ohne im Docstring als definitorische Entfaltung ausgewiesen zu sein.

---

## Klasse 4 — Kleinere Unschärfen und fehlende Gegenbeispiele an Grenzen

### 1. `AustrianLawLean/BSchEG/Anspruch.lean` — `vorrang_allgemeiner_ausfall` (Z. 497–501)
* **Klasse:** 4
* **Befund:** Für `verhinderung` (Z. 492–495) ist nur die Seite `ohneKrankheitEntschaedigung = true` bewiesen (`vorrang_allgemeiner_ausfall`). Es fehlt ein Gegenbeispiel für die andere Seite der Unterscheidung (`verhinderung true false = .krankenstand` und `verhinderung false false = .keine`).

### 2. `AustrianLawLean/HeimarbG/Pflichten.lean` — `pflegefall_beispiele` (Z. 114–117)
* **Klasse:** 4
* **Befund:** `pflegefallTage` (Z. 111–112) enthält die Grenze `0 < bedarfTage` sowie die Voraussetzungen `kindImAlter` und `krankenversichert`. In `pflegefall_beispiele` fehlen Gegenbeispiele für `bedarfTage = 0` (samt `bedarfTage = 1` auf der anderen Seite der Untergrenze) sowie für `kindImAlter = false` und `krankenversichert = false`.
* **Vorschlag:** Ergänzung um `pflegefallTage 0 true true true false = none`, `pflegefallTage 1 true true true false = some 1`, `pflegefallTage 3 true false true false = none` und `pflegefallTage 3 true true false false = none`.

### 3. `AustrianLawLean/HeimarbG/Entgelt.lean` — `urlaubsentgelt_beispiel` (Z. 230–233)
* **Klasse:** 4
* **Befund:** `urlaubsentgeltSatz` ist nur für `5` und `6` definiert; `urlaubsentgelt_beispiel` sichert nur die Unterseite `4` (`none`) ab, nicht aber die Oberseite `7` (`urlaubsentgeltCent ⟨1200000, 0, 0, 0, 0⟩ 7 = none`).

### 4. `AustrianLawLean/HbG/Entgelt.lean` — `## Befunde` zu `anteilig_le` und `anteilig_mono` (Z. 60–61)
* **Klasse:** 4
* **Befund:** In `## Befunde` steht verkürzt „Der anteilige Urlaubszuschuss ist nie höher als der volle […] und wächst mit der Dienstzeit“, ohne die Voraussetzung `t ≤ j` aus `anteilig_le` zu erwähnen (Gegenbeispiel ohne Hypothese: `anteilig 100 400 365 = 109 > 100`) und ohne die schwache Monotonie (`≤`, Treppenfunktion durch Abrundung, z. B. `anteilig 100 1 365 = 0 = anteilig 100 2 365`) von `anteilig_mono` gegenüber strengem Wachstum abzugrenzen. (In den Docstrings der Sätze selbst, Z. 109 und Z. 120, ist beides präzise formuliert.)

### 5. `AustrianLawLean/Fragen/Hausbesorger.lean` — `frage_kuendigungsfrist` (Z. 44–48)
* **Klasse:** 4
* **Befund:** Die Antwort nennt auch die Frist vor zehn Dienstjahren („(vorher sechs Wochen)“), während `frage_kuendigungsfrist` nur `dj = 12` prüft (`gesetzlicheFrist .hauseigentuemer 12 = .monate 3 ∧ gesetzlicheFrist .hausbesorger 12 = .monate 1`). Die Gegenseite (`dj = 9`) steht nur im Modul `HbG.Beendigung.frist_grenzen`, nicht im Fragensatz.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 9, Klasse 4: 5

---

## Erledigung

* **Klasse 3, Nr. 5 bis 9** (Entfaltungen als Befunde): in den Docstrings als „ausgewiesen: folgt aus der Definition“ gekennzeichnet (`pruefen_gilt_gdw`, `nach_stichtag_nie`, `grund_schlaegt_offen`, `unkostenzuschlag_zaehlt_nicht`, `urlaubsgrundlage_enthaelt_feiertagsentgelt`, `wartezeit_ab_31_ganz`, `erhoehter_zuschlag_differenz`, `volle_arbeit_keine_differenz`, `zwei_halbjahre_ein_jahr`, `schlechtwetter_hitze_nur_lit_a`, `schlechtwetter_nicht_hitze`, `anspruchW_feiertag_nein_allgemein`, `anspruchW_keinLohnausfall_nein_allgemein`, `vorrang_allgemeiner_ausfall`, `kappung_ausland`, `zuschlaege_aussen_vor`).
* **Klasse 3, Nr. 1 (`krankheit_laenger_ab_25`)** und **Nr. 3 (`frage_anwesenheit`)**: Die Zahlen stehen in den Grenzbeispielen des Moduls (Krankheit 24 Jahre zehn, 25 Jahre zwölf Wochen; Arbeitsunfall 15 Jahre zehn Wochen); die Frage prüft die Rechtmäßigkeit der Anordnung, aus der der Anspruchsverlust in `selma_anordnung` folgt. Keine Änderung.
* **Klasse 3, Nr. 4 (`unterkunftVorhanden`):** bleibt eine Tatsachenangabe (vorhanden oder nicht), der Wertungsanteil „entsprechend“ ist in `## Nicht modelliert` des Moduls nicht eigens ausgeführt; keine Änderung, bei einer Vertiefung zu klären.
* **Klasse 4, Nr. 2 und 3:** ergänzt (siehe die erste Prüfung). **Klasse 4, Nr. 1, 4, 5:** keine Änderung, Grenzen stehen in den Modulsätzen (`frist_grenzen`, `anteilig_le` mit Voraussetzung).
