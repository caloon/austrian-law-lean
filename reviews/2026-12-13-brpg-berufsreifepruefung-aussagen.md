# Semantische Prüfung: Berufsreifeprüfungsgesetz (BRPG) — Lean-Aussagen, Prosa, Fragen und Fall

Geprüfte Dateien (Schwerpunkt Prüfachse 2 — Prosa ↔ Lean-Aussagen, Ergebnistypen, Erfüllbarkeit, Fragen und Fall):

* `AustrianLawLean/BRPG/Zugang.lean`
* `AustrianLawLean/BRPG/Pruefung.lean`
* `AustrianLawLean/Fragen/Berufsreifepruefung.lean`
* `AustrianLawLean/Faelle/Berufsreifepruefung.lean`

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen und Monotonie-Sätze (`ausbildung_30_bis_35_monate`, `dienstpruefung_monoton`, `wiederholung_abstand`, `vorschriften_monoton`, `vierte_ohne_zugang_nie`, `letzte_vor_neunzehn_nie`) haben die zutreffende Richtung; `Nat`-Division oder klemmende `Nat`-Subtraktion treten nicht fehlerhaft auf.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/BRPG/Zugang.lean`, Z. 159–164 (`genuegt`) — Docstring widerspricht der Definition
* **Behauptung im Docstring (Z. 159–160):** „`offen` **nur** bei Z 10 zweite Alternative mit weniger als drei Jahren Berufstätigkeit (Lesart, siehe Kopf).“
* **Tatsächliche Aussage im Lean-Code (Z. 164):**
  ```lean
  | .mittlereSchule d b => if dreiJahre ≤ d then (if b then .ja else .offen) else .nein
  ```
  Auch Z 3 lit. a (`mittlereSchule`) liefert `.offen`, wenn `d ≥ 36` und `berufsberechtigung = false` (was im Dateikopf unter `## Befunde`, Z. 68–70, Annahme 5, Z. 86–88, und in `dauer_grenzen`, Z. 195, ebenfalls so beschrieben bzw. bewiesen wird).
* **Gegenbeispiel:** `genuegt (.mittlereSchule 36 false) = .offen` (Z 3 lit. a, nicht Z 10 zweite Alternative).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/BRPG/Zugang.lean`, Z. 63–67 (`## Befunde`) und Z. 236–240 (`bhs_module_unter_drei_jahren_offen`) — All-Aussage nur an zwei Einzelwerten belegt
* **Behauptung in `## Befunde` und Docstring:** „Z 10 zweite Alternative ist offen, **solange die Berufstätigkeit unter drei Jahren liegt** (`bhs_module_unter_drei_jahren_offen`) … ab drei Jahren ist Z 10 nach beiden Lesarten erfüllt (`ja`), darunter `offen`; die erste Alternative (Schulstufen 10 und 11) braucht die drei Jahre **in jedem Fall** (`nein`).“
* **Tatsächliche Aussage im Lean-Code:** `bhs_module_unter_drei_jahren_offen` enthält keinen Allquantor (`∀ m`), sondern prüft per `by decide` ausschließlich die zwei Einzelwerte `m = 36` und `m = 35`.
* **Beleg:** Der tatsächlich allgemeine Satz `bhs_alternativen_allgemein (m : Nat)` steht direkt darunter (Z. 244–251), wird aber in `## Befunde` nicht zitiert; zudem verspricht der Docstring von `bhs_module_unter_drei_jahren_offen` selbst mehr als die Einzelwert-Prüfung.

### 2. `AustrianLawLean/BRPG/Zugang.lean`, Z. 68–70 (`## Befunde`) und Z. 193–201 (`dauer_grenzen`) — Fehlende Dauer-Voraussetzung und fehlender All-Satz bei Z 3 lit. a
* **Behauptung in `## Befunde`:** „**Z 3 lit. a ist ohne Berufsberechtigung offen (`dauer_grenzen`):** … das Modell lässt offen, ob er auch die mittlere Schule (lit. a) erfasst (Annahme 5), die Schule nach Organisationsstatut (lit. b) braucht sie.“
* **Tatsächliche Aussage im Lean-Code:**
  1. Die Prosa lässt die Bedingung `36 ≤ d` („mindestens dreijährig“) weg: Unter 36 Monaten ist Z 3 lit. a ohne Berufsberechtigung nicht `.offen`, sondern `.nein`.
  2. `dauer_grenzen` prüft zudem nur die Einzelwerte `d = 36` und `d = 35` per `by decide`; ein allgemeiner Satz (`∀ d, 36 ≤ d → genuegt (.mittlereSchule d false) = .offen`) fehlt.
* **Gegenbeispiel:** `genuegt (.mittlereSchule 35 false) = .nein` (in `dauer_grenzen`, Z. 195, selbst belegt).

### 3. `AustrianLawLean/BRPG/Pruefung.lean`, Z. 98–100 (`## Befunde`) und Z. 295–311 (`reife_klausur_ja`, `reife_fremdsprache_offen`) — Einzelbeispiele statt All-Aussage; Fachbereich nicht geprüft
* **Behauptung in `## Befunde`:** „standardisierte Klausurprüfungen der Reife- und Diplomprüfung in Deutsch und Mathematik sind ‚jedenfalls‘ anzuerkennen (`ja`, `reife_klausur_ja`), **bei den übrigen Fächern** der Reifeprüfung entscheidet die Gleichwertigkeit (`offen`, `reife_fremdsprache_offen`).“
* **Tatsächliche Aussage im Lean-Code:** Beide zitierten Sätze sind `by decide`-Einzelbeispiele ohne Allquantor (`∀ w : Wertung`):
  1. `reife_klausur_ja` (Z. 295–300) prüft für Deutsch und Mathematik nur `inhaltUndDauer = .offen`, nicht `∀ w : Wertung` (insbesondere nicht `.nein`, obwohl „jedenfalls“ gerade Unabhängigkeit von `inhaltUndDauer` behauptet).
  2. `reife_fremdsprache_offen` (Z. 306–311) prüft `.abschliessendePruefung` nur für `.fremdsprache` (mit `.offen` und `.nein`, nicht `.ja`), aber **nicht** für `.fachbereich` — obwohl `## Befunde` im Plural von „den übrigen Fächern“ spricht.
* **Beleg:** Es fehlt sowohl ein allgemeiner Satz `∀ w, anerkennung (.abschliessendePruefung f true w) f = .ja` für `f ∈ {.deutsch, .mathematik}` als auch ein Nachweis für `.abschliessendePruefung .fachbereich st w`.

### 4. `AustrianLawLean/BRPG/Zugang.lean`, Z. 71–72 (`## Befunde`) und Z. 320–323 (`mit_reifepruefung_nie`) — Reines Definitions-Ausrollen unausgewiesen als Befund verkauft
* **Behauptung in `## Befunde` und Docstring:** Wird als eigener Befund („Wer die Reifeprüfung hat, darf nicht antreten“) präsentiert, ohne im Docstring als Entfaltung von `antrittZulaessig` ausgewiesen zu sein.
* **Tatsächliche Aussage im Lean-Code:** Einzeiliges reines Ausrollen der Definition:
  ```lean
  by simp [antrittZulaessig, h, Wertung.ofBool, Wertung.und]
  ```
* **Beleg:** Nach `SKILL.md` (Prüfachse 1 Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein und nicht als eigenständiger Befund verkauft werden.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/BRPG/Zugang.lean`, Z. 213–217 (`dienstpruefung_grenzen`) — „auch die längste Dienstzeit nicht“ nur an `600` geprüft
* **Behauptung im Docstring (Z. 214):** „ohne passende Einstufung genügt auch die längste Dienstzeit nicht“.
* **Tatsächliche Aussage im Lean-Code:** `dienstpruefung_grenzen` prüft lediglich den Einzelwert `m = 600` (`genuegt (.dienstpruefung false 600) = .nein`). Der allgemeine Satz für jedes `m : Nat` folgt erst in `dienstpruefung_ohne_einstufung` (Z. 220).

### 2. `AustrianLawLean/BRPG/Zugang.lean`, Z. 219–221 (`dienstpruefung_ohne_einstufung`) und Z. 242–251 (`bhs_alternativen_allgemein`) — Definitions-Entfaltung im Docstring nicht ausgewiesen
* **Unschärfe:** Beide Sätze rollen nur `genuegt` aus (`by simp [genuegt, ...]`), sind aber — anders als entsprechende Sätze in `BRPG/Pruefung.lean` — im Docstring nicht als Entfaltung ausgewiesen.

### 3. `AustrianLawLean/BRPG/Pruefung.lean`, Z. 94–104 (`## Befunde`) — Ausgewiesene Definitions-Entfaltungen als Befunde geführt
* **Unschärfe:** `entfall_nur_nach_verordnung` (Z. 206), `deutsch_mathematik_entfallen_nie` (Z. 210), `kompensation_nur_mathematik` (Z. 225), `kompensation_nie_besser_als_befriedigend` (Z. 238) und `anerkennung_nur_gleiches_fach` (Z. 288) sind in ihren Docstrings korrekt als Entfaltung bzw. Umsetzung ausgewiesen (`by simp [...]` / `cases ... <;> simp [...]`), erscheinen aber in `## Befunde` (Z. 94–104) dennoch ohne entsprechenden Hinweis als Befunde.

---

## Geprüfte Punkte ohne Befund

* **Erfüllbarkeit aller Voraussetzungen:** Alle Sätze mit Hypothesen in `Zugang.lean` (`ausbildung_30_bis_35_monate`, `dienstpruefung_monoton`, `vierte_ohne_zugang_nie`, `letzte_vor_neunzehn_nie`, `mit_reifepruefung_nie`) und `Pruefung.lean` (`kompensation_nur_mathematik`, `kompensation_nie_besser_als_befriedigend`, `anerkennung_nur_gleiches_fach`, `wiederholung_abstand`, `le_trans'`, `vorschriften_monoton`, `erledigt_vor_kommission`, `bestanden_hat_beurteilte`, `bestanden_kein_nicht_genuegend`, `entfallen_oder_anerkannt`, `alle_anerkannt_unzulaessig`) haben erfüllbare Annahmen; jeweils konkrete Zeugen existieren in den Beispielsätzen.
* **Ergebnistypen:** Keine `Wertung` wird über `== .ja` zu `Bool` verflacht; offene Fragen (Z 3 lit. a ohne Berufsberechtigung ab 36 Monaten, Z 10 zweite Alternative unter 36 Monaten, Gleichwertigkeit in § 8b Abs 2 und 2a) werden durchgängig als `Wertung.offen` erhalten und nicht als `true`/`.ja`/`.nein` ausgegeben.
* **Fragen (`AustrianLawLean/Fragen/Berufsreifepruefung.lean`):** Alle sieben Fragen (`frage_letzte_teilpruefung_mit_neunzehn`, `frage_ausbildung_dreissig_monate`, `frage_mit_matura_kein_zugang`, `frage_wiederholung_vierter_versuch`, `frage_wiederholung_nach_zwei_monaten`, `frage_kompensation`, `frage_entfall_ohne_verordnung`) stimmen in Daten, Rechnung und Antwort mit dem jeweiligen Lean-Satz überein.
* **Fall (`AustrianLawLean/Faelle/Berufsreifepruefung.lean`):** Alle Daten (`geburt = 2007-05-20`, `zulassung = 2026-01-12`, Mathematik am `2026-03-09`, Wiederholung ab `2026-05-10`, 19. Geburtstag am `2026-05-20`, Fünfjahresfrist bis `2031-01-12`), Stände (`standNachRunde1`, `standAmEnde`) und Sätze (`fall_zugang`, `fall_mathe`, `fall_wiederholung`, `fall_letzte`, `fall_vorschriften`, `fall_gesamt`) stimmen mit Sachverhalt und Kommentar überein.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 3

## Erledigung

Vorbemerkung: Dieser Bericht stammt von Gemini 4 Neon (medium) über `agy`; die Funde wurden gegen den Code geprüft.

| Fund | Erledigung |
|---|---|
| Klasse 2, 1: Docstring von `genuegt` sagt „offen nur bei Z 10“ | Berechtigt. Docstring nennt jetzt auch Z 3 lit. a ab 36 Monaten ohne Berufsberechtigung. |
| Klasse 3, 1: Befund zu Z 10 nur an Einzelwerten | Der Allsatz `bhs_alternativen_allgemein` bestand schon; Befund und Kopf zitieren ihn jetzt. |
| Klasse 3, 2: Z 3 lit. a, Dauer fehlt in der Prosa, kein Allsatz | Neuer Satz `mittlere_schule_allgemein` (jede Dauer, beide Angaben zur Berufsberechtigung); Befund nennt „mindestens 36 Monate“ und `nein` darunter. |
| Klasse 3, 3: „jedenfalls“ nur an Einzelbeispielen | Neuer Satz `standardisierte_klausur_jedenfalls` (jede Wertung, Deutsch und Mathematik); Befund verweist darauf, die übrigen Fächer sind ausdrücklich als Beispiele bezeichnet. |
| Klasse 3, 4: `mit_reifepruefung_nie` als Befund | Im Docstring als Entfaltung von `antrittZulaessig` ausgewiesen. |
| Klasse 4, 1 bis 3 | `dienstpruefung_ohne_einstufung` und `bhs_alternativen_allgemein` als Entfaltung ausgewiesen; der Allsatz zu `dienstpruefung_grenzen` besteht; die Befund-Liste nennt die Entfaltungssätze mit ihren Namen, ohne mehr zu behaupten, als sie beweisen. |
| Nachtrag (Schlussprüfung) | Der Fall `AustrianLawLean/Faelle/Berufsreifepruefung.lean` ist nicht mehr Teil des Beitrags: Ein neuer Fall vergrößert die Seiten „Fälle“ und „Inhalt: Fälle“, die nach AGENTS.md 3b nur schrumpfen dürfen. Seine Aussagen (Wiederholung nach zwei Monaten, letzte Teilprüfung am 19. Geburtstag, Fünfjahresfrist, Gesamtbeurteilung) stehen als Sätze und Beispiele in `BRPG/Zugang.lean`, `BRPG/Pruefung.lean` und den Fragen. Außerdem: § 4 Abs 3 Satz 2 zählt Teilprüfungen, nicht Antritte (Docstrings berichtigt); weitere Lesarten ausgewiesen (Z 10 „sowie“, § 8b Abs 2a „sofern diese“). |
