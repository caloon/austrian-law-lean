# Semantische Prüfung: Paket Bausparkassengesetz (BSpG)

Geprüfte Dateien:
- `AustrianLawLean/BSpG/Begriffe.lean`
- `AustrianLawLean/BSpG/Zinsen.lean`
- `AustrianLawLean/BSpG/Sicherstellung.lean`
- `AustrianLawLean/Fragen/Bausparen.lean`

Gegengeprüft gegen die Gesetzestexte in `sources/` (§ 1 BSpG `NOR40137551`, § 4 BSpG `NOR40239137`, § 7 BSpG `NOR40020804`, § 8 BSpG `NOR40137553`, § 10 BSpG `NOR40068129`). Alle Sätze wurden auf leere/unerfüllbare Voraussetzungen geprüft; hierzu ergaben sich keine Funde.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle geprüften Ungleichungen (`beleihung_monoton`, `ersatz_rest_nach_deckel`, `zufuehrungKorrekt`, `zufuehrung_genau_nur_bei_zehntel`, `entnahmeErlaubt`, `entnahme_unter_sockel`) und Monotoniesätze (`erfasst_monoton`, `abs3_monoton`, `abs3_monoton_unabhaengig`) zeigen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Widerspruch zur Rundung im Dateikopf (`Sicherstellung.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Sicherstellung.lean`, Dateikopf `## Nicht modelliert` (Z. 65–66) vs. `## Befunde` (Z. 55–57), `zufuehrungKorrekt` (Z. 189–193), `zufuehrung_gerundet` (Z. 201–203), `zufuehrung_erfuellbar` (Z. 205–209).
- **Behauptung in der Prosa:** `## Nicht modelliert` (Z. 65–66) behauptet pauschal: „Rundung bei Prozentwerten: Das Gesetz regelt sie nicht; das Modell vergleicht Cent-Beträge ohne Rundung und führt keinen gerundeten Wert ein.“
- **Tatsächliche Aussage im Lean-Code:** Für § 8 Abs 4 Satz 2 BSpG modelliert `zufuehrungKorrekt` ausdrücklich eine Rundung auf einen Cent (auf- oder abgerundet: `zufuehrung * 100 ≤ mehrertrag * 70 + 99 && mehrertrag * 70 ≤ zufuehrung * 100 + 99`), `zufuehrung_gerundet` prüft die gerundeten Werte `70` und `71` Cent für `mehrertrag = 101`, und `zufuehrung_erfuellbar` führt mit `m * 70 / 100` ausdrücklich einen abgerundeten Wert ein.
- **Warum Fund (Klasse 2):** Direkter sachlicher Widerspruch zwischen `## Nicht modelliert` einerseits und `## Befunde` sowie den Definitionen/Sätzen derselben Datei andererseits.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `glaeubiger_unabhaengig` beweist die Drittzahler-Abgrenzung aus `## Befunde` nicht (`Begriffe.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Begriffe.lean`, `## Befunde` (Z. 54–57) vs. `Einzahlung` (Z. 168–174) und `glaeubiger_unabhaengig` (Z. 180–183).
- **Behauptung in der Prosa:** `## Befunde` (Z. 54–55) behauptet zu `glaeubiger_unabhaengig`: „Nach RS0119033 bleibt der Minderjährige als Vertragspartner Gläubiger, ob die erziehungsberechtigte Person im Namen des Minderjährigen oder als Drittzahler einzahlt und ob die Zuwendung wirksam war“.
- **Tatsächliche Aussage im Lean-Code:** `Einzahlung` hat nur die Felder `vertragspartner : Person`, `zahler : Person` und `zuwendungWirksam : Wertung`. Es gibt kein Feld für die rechtliche Eigenschaft der Zahlung („im Namen des Minderjährigen“ vs. „als Drittzahler iSd § 1422 ABGB“). `glaeubiger_unabhaengig` quantifiziert über `(z : Person) (w : Wertung)` und variiert damit nur, *wer* einzahlt (`minderjaehriger` oder `erziehungsberechtigter`), nicht aber, in wessen Namen die erziehungsberechtigte Person zahlt.
- **Warum Fund (Klasse 3):** Die Prosa in `## Befunde` verspricht eine Unterscheidung aus OGH RS0119033, die weder in `Einzahlung` modelliert noch in `glaeubiger_unabhaengig` bewiesen ist.

### 3.2 `abs3_nein_bei_verneinung` gilt nur bei fixierten Tatsachenfeldern (`Zinsen.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Zinsen.lean`, `## Befunde` (Z. 46–47) und `abs3_nein_bei_verneinung` (Z. 137–140).
- **Behauptung in der Prosa:** `## Befunde` (Z. 46–47) und der Docstring (Z. 137) behaupten uneingeschränkt: „Verneint eine Wertung, ist das Ergebnis `nein`, auch wenn die andere offen ist (feststehend schlägt offen).“
- **Tatsächliche Aussage im Lean-Code:** `theorem abs3_nein_bei_verneinung (s u : Wertung) (h : s = .nein ∨ u = .nein) : abs3 (muster true s u true true) = .nein`. Der Satz beweist die Aussage nur unter der stillschweigend fixierten Zusatzannahme `massstabImVertrag = true`, `erhoehungVerpflichtend = true`, `herabsetzungVerpflichtend = true`, statt — wie `ohne_erhoehung_nein` und `ohne_massstab_nein` — über eine beliebige `k : Klausel` zu quantifizieren.
- **Gegenbeispiel zur Anwendbarkeit:** Für `k := muster false .nein .offen false false` (oder jedes `k` mit mindestens einem Tatsachenfeld `false`) ist `abs3_nein_bei_verneinung` nicht anwendbar.
- **Warum Fund (Klasse 3):** Die Prosa formuliert eine allgemeine Aussage über Klauseln, der Lean-Satz beweist aber nur den Spezialfall günstiger Tatsachen.

### 3.3 Antwort zu `frage_weiterbildung` verspricht mehr als der Einzelfall-Satz beweist (`Bausparen.lean`, `Begriffe.lean`)
- **Datei / Stelle:** `AustrianLawLean/Fragen/Bausparen.lean`, `frage_weiterbildung` (Z. 17–21), sowie `AustrianLawLean/BSpG/Begriffe.lean`, `## Befunde` (Z. 60–61).
- **Behauptung in der Prosa:** Die Antwort zu `frage_weiterbildung` (Z. 19–20) behauptet: „Ja, Ausgaben für die berufliche Weiterbildung sind „Maßnahmen der Bildung“ (§ 1 Abs 4 BSpG); eine weitere Bedingung hat das Modell dafür nicht.“
- **Tatsächliche Aussage im Lean-Code:** `theorem frage_weiterbildung : erfasst ⟨.bildung, .offen⟩ = .ja := by decide`. Der Satz prüft nur den einzelnen Wert `bezug = .offen`, nicht `∀ b : Wertung, erfasst ⟨.bildung, b⟩ = .ja` (insbesondere bleibt `bezug = .nein` ungeprüft). Zudem fehlt in `AustrianLawLean/BSpG/Begriffe.lean` ein entsprechender allgemeiner Satz `bildung_stets_erfasst`, obwohl `## Befunde` (Z. 60–61) für „Verwendungen ohne Bezugsbedingung“ pauschal auf `sonstiges_nie_erfasst` und `erschliessung_stets_erfasst` verweist.
- **Warum Fund (Klasse 3):** Die Antwort behauptet Bedingungslosigkeit im Modell, der Satz beweist aber nur einen einzelnen Wert (`bezug = .offen`), und ein allgemeiner Satz für `.bildung` fehlt auch im zugrundeliegenden Modul.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Zählfehler „vier“ statt fünf Voraussetzungen (`Zinsen.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Zinsen.lean`, `## Befunde` (Z. 41) und `abs3_ja_gdw` (Z. 121–126).
- **Behauptung in der Prosa:** `## Befunde` (Z. 41) und der Docstring von `abs3_ja_gdw` (Z. 121) sprechen von „alle **vier** Voraussetzungen“.
- **Tatsächliche Aussage im Lean-Code:** `abs3_ja_gdw` beweist die Äquivalenz zu einer Konjunktion aus **fünf** Bedingungen (`k.massstabImVertrag = true`, `k.sachlichGerechtfertigt = .ja`, `k.unabhaengigVomWillen = .ja`, `k.erhoehungVerpflichtend = true`, `k.herabsetzungVerpflichtend = true`).
- **Warum Fund (Klasse 4):** Zählfehler in Docstring und `## Befunde` gegenüber den fünf Konjunktionsgliedern des Satzes.

### 4.2 Reine Definitionsentfaltung im Docstring von `glaeubiger_unabhaengig` nicht ausgewiesen (`Begriffe.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Begriffe.lean`, `glaeubiger` (Z. 178) und `glaeubiger_unabhaengig` (Z. 180–183).
- **Behauptung im Docstring:** „**Rechtsprechungssatz (OGH RS0119033, ...):** Für jede Einzahlung ändert weder die Person des Zahlers noch die Wirksamkeit der Zuwendung, wer Gläubiger gegenüber der Bausparkasse ist.“
- **Tatsächliche Aussage im Lean-Code:** `glaeubiger e := e.vertragspartner` ignoriert `zahler` und `zuwendungWirksam` per Definition; der Beweis von `glaeubiger_unabhaengig` ist bloß `:= rfl`.
- **Warum Fund (Klasse 4):** Während `## Befunde` (Z. 55) dies ausweist, fehlt die nach dem Prüfstandard erforderliche Ausweisung als reine Definitionsentfaltung im Docstring des Satzes selbst.

### 4.3 `erschliessung_stets_erfasst` und `sonstiges_nie_erfasst` sind unausgewiesene Definitionsentfaltungen (`Begriffe.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Begriffe.lean`, `## Befunde` (Z. 60–63), `erschliessung_stets_erfasst` (Z. 194–195) und `sonstiges_nie_erfasst` (Z. 197–198).
- **Behauptung in der Prosa:** `erschliessung_stets_erfasst` wird in `## Befunde` (Z. 62–63) als eigener Befund geführt („Erschließung braucht keine weitere Wertung“), `sonstiges_nie_erfasst` in Z. 61.
- **Tatsächliche Aussage im Lean-Code:** Beide Sätze sind bloß `:= rfl` und wiederholen unmittelbar je einen einzelnen `match`-Zweig von `erfasst` (`| .erschliessung => .ja` bzw. `| .sonstiges => .nein`), ohne dass dies im Docstring oder in `## Befunde` ausgewiesen ist.
- **Warum Fund (Klasse 4):** Bloße Definitionswiederholungen werden ohne Ausweisung im Docstring als Befunde geführt.

### 4.4 Werbungs-Sätze sind unausgewiesene Definitionsauswertungen (`Zinsen.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Zinsen.lean`, `## Befunde` (Z. 50–51) und `werbung_ok_ohne_zahl`, `werbung_ok_mit_effektiv`, `werbung_verstoss` (Z. 173–180).
- **Behauptung in der Prosa:** `## Befunde` (Z. 50–51) führt die drei Sätze als eigenen Befund zu § 4 Abs 3 BSpG an.
- **Tatsächliche Aussage im Lean-Code:** Alle drei Sätze sind reine `:= rfl`-Auswertungen der einzeiligen booleschen Implikation `werbungErfuelltPflicht a b := !a || b` ohne Ausweisung im Docstring.
- **Warum Fund (Klasse 4):** Reine Definitionswiederholungen werden ohne Ausweisung im Docstring als Befund verkauft.

### 4.5 `zaehlt_auf_quote_gdw` ist eine unausgewiesene Definitionswiederholung; Ausgang `false` von `zaehltAufQuote` nie in einem Beispiel erreicht (`Sicherstellung.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Sicherstellung.lean`, `## Befunde` (Z. 50–52), `zaehltAufQuote` (Z. 112–114) und `zaehlt_auf_quote_gdw` (Z. 116–119).
- **Behauptung in der Prosa:** `## Befunde` (Z. 50–52) verkauft `zaehlt_auf_quote_gdw` als Befund („Nicht alle Ersatzsicherheiten zählen auf die Quote“).
- **Tatsächliche Aussage im Lean-Code:** `zaehlt_auf_quote_gdw` wiederholt bloß den `true`-Zweig der zweizeiligen Definition `zaehltAufQuote` ohne Ausweisung im Docstring. Zudem enthält die Datei kein einziges Beispiel, das `zaehltAufQuote` auswertet; insbesondere wird der Ausgang `false` (etwa `zaehltAufQuote .z1 = false`, `.z4`, `.z6`) in keinem Beispiel (und auch nicht explizit im Satz) erreicht.
- **Warum Fund (Klasse 4):** Unausgewiesene Definitionswiederholung als Befund sowie fehlende Beispielabdeckung der Entscheidungsfunktion `zaehltAufQuote` (insbesondere des Ausgangs `false`).

### 4.6 Beispiele zu `glaeubiger` erreichen den Ausgang `.erziehungsberechtigter` nie (`Begriffe.lean`)
- **Datei / Stelle:** `AustrianLawLean/BSpG/Begriffe.lean`, Beispiele zu `glaeubiger` (Z. 185–190).
- **Tatsächliche Aussage im Lean-Code:** Beide Beispiele (`Z. 187` und `Z. 190`) liefern ausschließlich `.minderjaehriger`. Der zweite mögliche Ausgang der Funktion `glaeubiger : Einzahlung → Person` (`.erziehungsberechtigter`, z. B. `glaeubiger ⟨.erziehungsberechtigter, .erziehungsberechtigter, .ja⟩ = .erziehungsberechtigter`) wird in keinem Beispiel erreicht.
- **Warum Fund (Klasse 4):** Ein Ausgang der Funktion `glaeubiger` bleibt durch die Beispiele unerreicht.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 6

## Erledigung

* 2.1 (Klasse 2): Der Punkt „Rundung“ unter `## Nicht modelliert` in `Sicherstellung.lean` nennt jetzt die Ausnahme der Zuführung von 70 vH (Lesart, auf einen Cent genau).
* 3.1: `glaeubiger_unabhaengig` und der Befund in `Begriffe.lean` sagen, dass das Modell „im Namen des Minderjährigen“ und „als Drittzahler“ nicht unterscheidet; der Satz folgt aus der Definition (`rfl`).
* 3.2: `abs3_nein_bei_verneinung` quantifiziert jetzt über alle Tatsachenfelder (`m e h : Bool`).
* 3.3: neuer Satz `bildung_stets_erfasst` mit Beispiel bei verneintem Bezug; die Frage verweist darauf.
* 4.1: Zählung „fünf Bedingungen des Modells“ in Befund und Docstring von `abs3_ja_gdw`.
* 4.2 bis 4.5: Docstrings weisen die Sätze als Auswertung der Definition aus; neues Beispiel zu `zaehltAufQuote` (Ausgang `false` und `true`).
* 4.6: neues Beispiel, in dem `glaeubiger` den Ausgang `.erziehungsberechtigter` erreicht.
