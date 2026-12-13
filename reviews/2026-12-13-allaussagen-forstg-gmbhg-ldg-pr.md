# Semantische Prüfung: Allaussagen-Module (`ForstG`, `GmbHG`, `LDG`) und zugehörige Fragen

Geprüft wurden nach `.agents/skills/semantische-pruefung/SKILL.md` (Prüfachse 1: Rechtstext ↔ Lean-Modell; Prüfachse 2: Prosa ↔ Lean-Satz):

* `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` und `AustrianLawLean/Fragen/WasserWald.lean` (Z. 64–91) gegen § 13 ForstG (`NOR40029310`) und § 82 ForstG (`NOR12132213`)
* `AustrianLawLean/GmbHG/GruendungAllaussagen.lean` und `AustrianLawLean/Fragen/GmbHGruendung.lean` gegen § 6 GmbHG (`NOR40258368`), § 6a GmbHG (`NOR40098230`) und § 10 GmbHG (`NOR40258370`)
* `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean` und `AustrianLawLean/Fragen/Lehrerdienstrecht.lean` (Z. 70–92) gegen § 52 LDG 1984 (`NOR40277182`)
* sowie die Einträge in `site/module.md` und `stand.json`

## Zusammenfassung der geprüften Punkte ohne Befund

* **Ungleichungsrichtungen, Schwellen und Rundung:** Alle Ungleichungen, Monotonie- und Antitoniesätze sowie inklusiven/exklusiven Grenzen (`b ≤ 50` vs. `50 < b`, `600 < l`, `20000 < b * l`, `B ≤ 4 * x` mit impliziter Aufrundung auf volle Cent ab `20 000,01 Euro`, `28 * n ≤ schueler`, `20 * n ≤ werkstaetten`, `30 ≤ abzug`, `46 ≤ abzug`, `lvLow * lvHigh ≤ a * lvHigh + b * lvLow`) sind durchgehend korrekt ausgerichtet.
* **Gesetzeszitate und Zahlenwerte:** Alle wörtlichen Zitate in `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` (§ 13 Abs 2, § 82 Abs 2 ForstG) und `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean` (§ 52 Abs 3, 10, 11, 18 LDG) stimmen wörtlich mit den beigelegten RIS-Quellen überein. Sämtliche Beträge, Fristen und Rechenbeispiele (insbesondere `20 000,01 Euro` / `5 000,0025 Euro` → `5 000,01 Euro`, `142 × 70 = 9 940` vs. `143 × 70 = 10 010`, `840`/`839`, `1288`/`1287`, `600`/`599`, `920`/`919`, `12,66`/`12,65`) sind rechnerisch richtig.
* **Erfüllbarkeit der Hypothesen:** Keine leeren oder widersprüchlichen Hypothesen; alle Bezeichner in `## Befunde` und `site/module.md` existieren unter exakt dem genannten Namen.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/Fragen/WasserWald.lean`, Z. 73–80 — `frage_drei_hektar`
* **Klasse:** 3
* **Behauptung im Docstring (Z. 75–76):** „Wäre er 51 Meter breit und 393 Meter lang (20 043 m², knapp über 2 ha), wäre es einer, denn über 50 Metern Breite zählt die Fläche über 2 ha (lit b); **bei 392 Metern (19 992 m²) nicht**.“
* **Tatsächliche Aussage im Lean-Code (Z. 78–79):**
  `kahlhieb true 50 600 30000 false = .keinGrosskahlhieb ∧ kahlhieb true 51 393 (51 * 393) false = .verboten`
* **Begründung:** Der in der Antwort konkret genannte Gegenfall `51 m × 392 m` (`19 992 m²`) ist im Satztyp von `frage_drei_hektar` nicht mitbewiesen, und es gibt auch keinen Verweis auf das `example` in `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` (Z. 159). Es fehlt das Konjunkt `kahlhieb true 51 392 (51 * 392) false = .keinGrosskahlhieb`.

### 3.2 `AustrianLawLean/Fragen/GmbHGruendung.lean`, Z. 12–20 — `frage_fuenftausend_bis_zwanzigtausend`
* **Klasse:** 3
* **Behauptung im Docstring (Z. 14):** „Bei 20 000,01 Euro sind 5 000 Euro zu wenig, das Viertel beträgt 5 000,0025 Euro und ist im Modell auf den Cent aufgerundet (**5 000,01 Euro**); …“
* **Tatsächliche Aussage im Lean-Code (Z. 17–19):**
  `einzahlungOk mindestStammeinlage false [bareinlage 2000000 500000] = true ∧ einzahlungOk mindestStammeinlage false [bareinlage 2000001 500000] = false`
* **Begründung:** Der Satz beweist für `20 000,01 Euro` nur, dass `5 000 Euro` nicht genügen (`= false`), nicht aber, dass der im Antworttext behauptete aufgerundete Betrag von `5 000,01 Euro` (`500 001` Cent) genügt (anders als das `example` in `AustrianLawLean/GmbHG/GruendungAllaussagen.lean`, Z. 160). Zur vollständigen Deckung der Antwort fehlt das Konjunkt `einzahlungOk mindestStammeinlage false [bareinlage 2000001 500001] = true`.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean`, Z. 34–36, 41, 107–119, 147–160, 269–272 — Nicht als Definitionssätze ausgewiesene Entfaltungen (`leiterLehrverpflichtung_gleich`, `stellvertretungNoetig_iff`, `weitereUnterstuetzung_drei_iff`, `weitere_gdw_stellvertretung`, `hoechstminderungViertel_le`)
* **Klasse:** 4
* **Behauptung in Prosa / Befund:**
  * `## Befunde` (Z. 36): „**Abs 11 Satz 1 und Satz 3 stimmen überein (`weitere_gdw_stellvertretung`):** Weitere Unterstützungspersonen sind im Modell genau dann möglich, wenn eine Stellvertretung zu bestellen ist.“
  * `## Befunde` (Z. 34, 35, 41) und die Docstrings von `leiterLehrverpflichtung_gleich` (Z. 107), `stellvertretungNoetig_iff` (Z. 114), `weitereUnterstuetzung_drei_iff` (Z. 147) und `hoechstminderungViertel_le` (Z. 269) führen diese Sätze ohne Kennzeichnung als Definitionssatz.
* **Tatsächliche Aussage im Lean-Code:** Alle fünf Sätze entfalten lediglich die zugrunde liegenden Definitionen aus `LDG.Berufsschule` (`unfold ...; split/omega` bzw. `cases f <;> simp [hoechstminderungViertel]`). Insbesondere beruht `weitere_gdw_stellvertretung` darauf, dass beide Definitionen (`stellvertretungNoetig` und `weitereUnterstuetzung`) dieselbe modellierte Schwelle `29 < abzug` enthalten.
* **Begründung:** Nach `SKILL.md` (Prüfachse 1, Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein (wie in `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` umgesetzt). Bei `weitere_gdw_stellvertretung` fehlt zudem in `## Befunde` (Z. 36) der im Docstring (Z. 154) vorhandene Hinweis „Lesart“, sodass eine Übereinstimmung von Modell-Definitionen als Gesetzesbefund gelesen werden kann.

### 4.2 `AustrianLawLean/GmbHG/GruendungAllaussagen.lean`, Z. 22–24 und Z. 78–85 — Fehlende Annahme „je Gesellschafter genau eine Einlage“ (§ 6 Abs 3, § 80 GmbHG) bei `tauglich_folgerungen`
* **Klasse:** 4
* **Behauptung in Prosa:** `## Befunde` (Z. 23–24: „höchstens `Stammkapital / 70 Euro` Gesellschafter (bei 10 000 Euro Stammkapital höchstens 142)“) und Docstring von `tauglich_folgerungen` (Z. 79–80: „die Zahl der Gesellschafter mal der Mindestbetrag überschreitet das Stammkapital nicht“).
* **Tatsächliche Aussage im Lean-Code (Z. 85):** `m * v.einlagen.length ≤ stammkapital v.einlagen` beschränkt die Zahl der *Stammeinlagen* (`v.einlagen.length`), nicht unmittelbar die Zahl der Gesellschafter.
* **Begründung:** Der Schluss von der Zahl der Stammeinlagen auf die Zahl der Gesellschafter setzt voraus, dass jeder Gesellschafter genau eine Stammeinlage übernimmt (§ 6 Abs 3 GmbHG) und keine Mitberechtigung mehrerer Personen an einer Stammeinlage vorliegt (§ 80 GmbHG; Gegenbeispiel: Bei gemeinsamer Mitberechtigung zweier Personen an einer der 142 Stammeinlagen hätte die GmbH mit 10 000 Euro Stammkapital 143 Gesellschafter). In `AustrianLawLean/Fragen/GmbHGruendung.lean` (Z. 25) ist diese Annahme ausgewiesen, in `AustrianLawLean/GmbHG/GruendungAllaussagen.lean` fehlt sie jedoch sowohl in `## Befunde` als auch im Docstring von `tauglich_folgerungen`.

### 4.3 `AustrianLawLean/GmbHG/GruendungAllaussagen.lean`, Z. 25 und Z. 101–113 — Fehlender Hinweis auf fehlende Obergrenze `x' ≤ b` bei `einzahlung_einlage_mono`
* **Klasse:** 4
* **Behauptung in Prosa:** `## Befunde` (Z. 25: „Wer mehr einzahlt, verschlechtert nichts (`einzahlung_einlage_mono`)“) und Docstring (Z. 101: „Erfüllt eine Einlage § 10 Abs 1 mit dem Betrag `x`, so auch mit jedem größeren Betrag `x'`.“).
* **Tatsächliche Aussage im Lean-Code (Z. 102–104):** `einzahlung_einlage_mono` trägt keine Hypothese `x' ≤ b`; der Satz gilt daher im Modell auch für Überzahlungen über den Nennbetrag der Bareinlage `b` hinaus (Gegenbeispiel für § 10 Abs 1 GmbHG: `b = 10 000`, `x = 5 000`, `x' = 50 000` Cent).
* **Begründung:** Bei `einzahlung_einzeln_genau` (Z. 135–136) und `einzahlung_einzeln_schwelle` (Z. 144) wird diese Modellannahme (keine Prüfung `x ≤ B`) ausdrücklich offengelegt; direkt bei `einzahlung_einlage_mono` (und beim zugehörigen Befund in Z. 25) fehlt dieser Hinweis.

### 4.4 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean`, Z. 73–78 — Parameter `b` im Docstring von `schaden_spaetestens_jahr_plus_10` nicht als Jahr der Beendigung der Schadholzaufarbeitung benannt
* **Klasse:** 4
* **Behauptung im Docstring (Z. 73):** „Mit zulässiger Verlängerung wegen großflächigen Schadens (Abs 6, höchstens fünf Jahre) ist eine Maßnahme spätestens im Jahr `b + 10` rechtzeitig.“
* **Tatsächliche Aussage im Lean-Code (Z. 74):** `verlaengerungZulaessig .grossflaechigerSchaden v = true → rechtzeitig b v m = true → m ≤ b + 10`.
* **Begründung:** Da `rechtzeitig_gdw` (Z. 50) und `rechtzeitig_beginn_mono` (Z. 61) den Parameter `b` als „Entstehungsjahr“ einführen, ist im Docstring von `schaden_spaetestens_jahr_plus_10` für sich genommen nicht erkennbar, dass `b` im Fall des § 13 Abs 6 Satz 1 ForstG das Jahr der Beendigung der Schadholzaufarbeitung ist (und nicht das Entstehungsjahr der Kahlfläche). Auch wenn `## Befunde` (Z. 32) und das nachfolgende `example` (Z. 85) das richtigstellen, sollte der Docstring von `schaden_spaetestens_jahr_plus_10` selbst vom „Beginnjahr `b` (Ende der Schadholzaufarbeitung)“ sprechen.

### 4.5 `AustrianLawLean/Fragen/GmbHGruendung.lean`, Z. 23–28 — `frage_gesellschafter_hoechstzahl` prüft nur die Produkt-Arithmetik
* **Klasse:** 4
* **Behauptung im Docstring (Z. 24–25):** „Höchstens 142: Jede Stammeinlage muss mindestens 70 Euro betragen (§ 6 Abs 1 GmbHG), und 143 mal 70 Euro sind 10 010 Euro, 142 mal 70 Euro sind 9 940 Euro; bei mehr Gesellschaftern müsste das Stammkapital höher sein (`tauglich_folgerungen`).“
* **Tatsächliche Aussage im Lean-Code (Z. 26–28):**
  `mindestStammeinlage * 142 ≤ mindestStammkapital ∧ mindestStammkapital < mindestStammeinlage * 143`
* **Begründung:** Der Satz prüft lediglich die reine Arithmetik der Produkte `7000 * 142` und `7000 * 143`, beweist aber im Satztyp selbst weder die Schranke für einen mängelfreien Vertrag (`maengel mindestStammeinlage v = [] → stammkapital v.einlagen = mindestStammkapital → v.einlagen.length ≤ 142`, mittels `tauglich_folgerungen`) noch die Erreichbarkeit von 142 Stammeinlagen bei einem mängelfreien Vertrag (z. B. 141 × 70 Euro + 1 × 130 Euro).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | `frage_drei_hektar` beweist jetzt auch 51 m mal 392 m (19 992 m²) als „kein Großkahlhieb“. |
| 3.2 | `frage_fuenftausend_bis_zwanzigtausend` beweist jetzt auch, dass 5 000,01 Euro bei 20 000,01 Euro Bareinlage genügen. |
| 4.1 | Die fünf Entfaltungssätze (`leiterLehrverpflichtung_gleich`, `stellvertretungNoetig_iff`, `weitereUnterstuetzung_drei_iff`, `weitere_gdw_stellvertretung`, `hoechstminderungViertel_le`) sind im Docstring als Definitionssätze ausgewiesen; der Befund zu `weitere_gdw_stellvertretung` nennt die Lesart. |
| 4.2 | Docstring von `tauglich_folgerungen`, Befund und Frage nennen die Annahme je Gesellschafter eine Einlage (§ 6 Abs 3) ohne Mitberechtigung (§ 80 GmbHG). |
| 4.3 | Docstring von `einzahlung_einlage_mono` und Befund nennen, dass das Modell keine Obergrenze `x ≤ B` prüft. |
| 4.4 | Docstring von `schaden_spaetestens_jahr_plus_10` nennt `b` als Beginnjahr (bei Abs 6 das Jahr der Beendigung der Schadholzaufarbeitung). |
| 4.5 | `frage_gesellschafter_hoechstzahl` beweist jetzt auch für jeden mängelfreien Vertrag ohne Ausnahme des § 6a mit 10 000 Euro Stammkapital höchstens 142 Stammeinlagen (aus `tauglich_folgerungen`). Dass 142 Einlagen erreichbar sind, ist nicht bewiesen. |
