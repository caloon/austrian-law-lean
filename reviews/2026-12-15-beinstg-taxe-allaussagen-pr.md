# Semantische Prüfung: `BEinstG.TaxeAllaussagen` und neue Fragen in `Fragen.Behinderung`

Gegenstand der Prüfung:
* `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`
* `AustrianLawLean/Fragen/Behinderung.lean` (`frage_taxe_99_auf_100`, `frage_einstellung_ueber_stufe`)
* begleitende Einträge in `site/module.md`

Prüfgrundlagen: Normtexte des BEinstG aus `sources/` (§ 1 `NOR12116769`, § 4 `NOR40066768`, § 5 `NOR12096100`, § 7 `NOR12096102`, § 9 `NOR40124735`, Verordnung 2026 BGBl. II Nr. 280/2025 `NOR40273186` sowie die gespeicherte Gesamtfassung `2-beinstg-gesamt.html.txt`).

## Gesamtbild zu den Schwerpunkten

* **(a) Übereinstimmung Prosa ↔ Lean-Satz:** Alle Ungleichungsrichtungen (`≤`, `<`, `↔`) in `pflichtzahl_grenzen`, `pflichtzahl_ab_eins_gdw`, `stufe_gdw`, `satz_stufen_steigen`, `satz_jahre_steigen`, `taxe_ohne_behinderte_monoton`, `anrechnung_mindestens_eins`, `einstellung_ueber_stufengrenze` und `einstellung_nicht_entlohnt_erhoeht` stimmen mit den jeweiligen Docstrings und `## Befunde` überein. Der Jahresbereich `2024 ≤ jahr ≤ 2027` ist konsistent abgegrenzt, alle Hypothesen sind erfüllbar. Zwei Sätze (`stufe_gdw`, `taxe_ohne_behinderte_form`) entfalten im Kern nur bestehende Definitionen, ohne dies im Docstring auszuweisen (Klasse 4).
* **(b) Nachrechnung der Beispiele und Fragen:** Alle Zahlenwerte wurden mit `Pflichtzahl = (gesamt − Begünstigte) / 25` und `Taxe = 100 · Satz · fehlend` (2026: 344 / 485 / 512 Euro) nachgerechnet und stimmen vollständig:
  * Pflichtzahl-Grenzen: 24 → 0, 25 → 1, 49 → 1, 50 → 2.
  * 2026 ohne Begünstigte: 99 DN → 3 × 344 = 1 032 Euro (`103200`), 100 DN → 4 × 485 = 1 940 Euro (`194000`), 399 DN → 15 × 485 = 7 275 Euro (`727500`), 400 DN → 16 × 512 = 8 192 Euro (`819200`).
  * 2026 Einstellung begünstigt, entlohnt (60 vH, 40 Jahre): 100 DN → Pflichtzahl 3, Anrechnung 1, fehlend 2 → 2 × 485 = 970 Euro (`97000`); 400 DN → Pflichtzahl 15, Anrechnung 1, fehlend 14 → 14 × 512 = 7 168 Euro (`716800`).
  * 2026 Einstellung begünstigt, nicht entlohnt (`entlohnt := false`): 100 DN → Pflichtzahl 3, Anrechnung 0, fehlend 3 → 3 × 485 = 1 455 Euro (`145500`), echt höher als 1 032 Euro (`103200`).
  * Stufenübergänge 2024–2027 bei `einstellung_ueber_stufengrenze`: 2 × Satz(100) ≤ 3 × Satz(99) (902 ≤ 960; 944 ≤ 1 005; 970 ≤ 1 032; 1 002 ≤ 1 068) und 14 × Satz(400) ≤ 15 × Satz(100) (6 678 ≤ 6 765; 6 986 ≤ 7 080; 7 168 ≤ 7 275; 7 406 ≤ 7 515).
* **(c) Wörtliche Zitate und Beträge:** Alle vier Zitate im Dateikopf von `TaxeAllaussagen.lean` (§ 1 Abs 1 Satz 1, § 4 Abs 3, § 5 Abs 1, § 9 Abs 2 Satz 1 und 2 BEinstG) entsprechen wörtlich den gespeicherten RIS-Normtexten; ebenso stimmen alle Monatsbeträge für 2024 bis 2027 mit den Anmerkungen 1 bis 3 zu § 9 Abs 2 (`NOR40124735`) überein.
* **(d) Kennzeichnung von Lesarten und Modellbefunden:** Die Abrundungs-Lesart (Modellannahme 1) ist in `pflichtzahl_grenzen` und `pflichtzahl_ab_eins_gdw` ausgewiesen; `einstellung_ueber_stufengrenze` ist in `## Befunde`, im Docstring und in `frage_einstellung_ueber_stufe` klar als Modellbefund (und nicht als Gesetzesaussage) gekennzeichnet.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine Funde.

---

### Klasse 4 — Kleinere Unschärfen

#### F4.1: Rein definitorische Sätze ohne Ausweisung im Docstring (`stufe_gdw`, `taxe_ohne_behinderte_form`)
* **Datei / Stelle:** `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`, Zeilen 98–104 (`stufe_gdw`) und Zeilen 145–149 (`taxe_ohne_behinderte_form`)
* **Klasse:** 4
* **Behauptung im Docstring:** Die Docstrings stellen beide Sätze als eigenständige inhaltliche Aussagen dar („Stufen genau an den Grenzen 100 und 400 der Gesamtzahl“ bzw. „Die Monatstaxe ist `100 · Satz · (g / 25)` Cent“), ohne zu kennzeichnen, dass lediglich vorhandene Definitionen entfaltet werden.
* **Tatsächliche Aussage im Lean-Code:** `stufe_gdw` zerlegt unmittelbar die `if`-Verzweigung von `Betrieb.stufe` (`unfold Betrieb.stufe; split <;> (try split) <;> simp <;> omega`), und `taxe_ohne_behinderte_form` vereinfacht in einer Zeile die Definitionen für `behinderte = []` (`simp [taxeMonatCent, Betrieb.fehlend, Betrieb.pflichtzahl, zaehle, angerechnet]`).
* **Begründung:** Nach dem Prüfstandard (Prüfachse 1, Punkt 6) sollen Sätze, die nur eine Definition entfalten, im Docstring entsprechend ausgewiesen sein (analog zur Kennzeichnung „Hilfssatz:“ bei `anrechnung_mindestens_eins` in Z. 172).

#### F4.2: Abschnittsüberschrift und Modulübersicht weiter gefasst als die leere Liste `[]`
* **Datei / Stelle:** `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`, Zeile 143 (`/-! ## Taxe ohne begünstigte Beschäftigte -/`) sowie `site/module.md`, Zeile 484 (Eintrag zu `BEinstG/TaxeAllaussagen.lean`)
* **Klasse:** 4
* **Behauptung in Prosa:** Die Abschnittsüberschrift nennt „Taxe ohne begünstigte Beschäftigte“, `site/module.md` fasst zusammen „Taxe ohne Begünstigte wächst mit der Betriebsgröße“.
* **Tatsächliche Aussage im Lean-Code (`taxe_ohne_behinderte_form`, Z. 147–148; `taxe_ohne_behinderte_monoton`, Z. 153–155):** Beide Theoreme gelten im Lean-Typ nur für die leere Liste `⟨g, []⟩`, nicht für beliebige Listen `l` mit `∀ x ∈ l, x.beguenstigt = false` (z. B. `⟨g, [{ grad := 45 }]⟩`).
* **Begründung:** Während `## Befunde` (Z. 43–45) und die Docstrings beider Theoreme (Z. 145, 151) bereits präzise auf „ohne beschäftigte behinderte Personen (leere Liste)“ einschränken, weichen Abschnittsüberschrift und `site/module.md` noch davon ab.

#### F4.3: Unschärfe beim Querverweis auf `taxe_ohne_behinderte_monoton` in `frage_taxe_99_auf_100`
* **Datei / Stelle:** `AustrianLawLean/Fragen/Behinderung.lean`, Zeilen 44–51 (`frage_taxe_99_auf_100`)
* **Klasse:** 4
* **Behauptung in der Antwort (Z. 46–48):** „Ja, und zwar stark: Mit 100 Dienstnehmern gilt die zweite Stufe (485 statt 344 Euro je fehlender Person) und die Pflichtzahl steigt von 3 auf 4: 1 032 Euro im Monat gegen 1 940 Euro (…; im Modell für jede Gesamtzahl: `taxe_ohne_behinderte_monoton`).“
* **Tatsächliche Aussage im Lean-Code (`TaxeAllaussagen.lean`, Z. 153–155):** `taxe_ohne_behinderte_monoton` gilt nur für `2024 ≤ jahr ∧ jahr ≤ 2027`, nur für `behinderte = []` und beweist lediglich schwache Monotonie (`n ≤ m`, also „nie weniger“).
* **Begründung / Gegenbeispiel:** Im Anschluss an „Ja, und zwar stark“ (Anstieg) suggeriert „im Modell für jede Gesamtzahl: `taxe_ohne_behinderte_monoton`“ ohne Zusatz, dass die Taxe mit jedem Dienstnehmer steigt und zeitlich unbegrenzt gilt. Tatsächlich steigt die Taxe zwischen den 25er- und Stufengrenzen nicht (z. B. bleibt sie 2026 von 98 auf 99 Dienstnehmer ohne Behinderte konstant bei 1 032 Euro), und ab 2028 liefert `satzEuro` im Modell `none`. (In `frage_einstellung_ueber_stufe` direkt darunter sind Jahresbereich und schwache Monotonie sauber angegeben.)

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 3

## Erledigung

| Fund | Was geschah |
|---|---|
| F4.1 | Docstrings von `stufe_gdw` und `taxe_ohne_behinderte_form` sagen, dass sie die Definitionen entfalten. |
| F4.2 | Abschnittsüberschrift und Zeile in `site/module.md` nennen „ohne beschäftigte behinderte Personen“ statt „ohne Begünstigte“. |
| F4.3 | Antwort in `frage_taxe_99_auf_100` nennt Jahre 2024 bis 2027, leere Liste und „sinkt nie“ statt „für jede Gesamtzahl“. |
