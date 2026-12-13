# Semantische Prüfung: Landesabgaben-Allaussagen und Fragen

Review durch Gemini (ein anderes Modell als das der Autoren) über den ganzen Diff.

Geprüft wurden die vier neuen Allaussagen-Module (`AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, `AustrianLawLean/LandesAbg/NaturabgabenAllaussagen.lean`, `AustrianLawLean/LandesAbg/VerwaltungsabgabenAllaussagen.lean`, `AustrianLawLean/LandesAbg/JagdFischereiAllaussagen.lean`), die vier zugehörigen Fragen-Dateien (`AustrianLawLean/Fragen/Sonderabgaben.lean`, `AustrianLawLean/Fragen/Naturabgaben.lean`, `AustrianLawLean/Fragen/Verwaltungsabgaben.lean`, `AustrianLawLean/Fragen/Jagdabgaben.lean`), die Zitatkorrektur im Kopf von `AustrianLawLean/LandesAbg/Verwaltungsabgaben.lean` sowie die zugehörige Änderung in `site/module.md` nach `.agents/skills/semantische-pruefung/SKILL.md`.

Die Richtungstests aller übrigen Ungleichungen, Rundungsabschätzungen, Inklusiv-/Exklusivgrenzen, Quantoren und Rechenbeispiele sind ohne Beanstandung; leere Voraussetzungen wurden nicht gefunden.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

1. **`AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, `bauabgabe_erdgeschoss_teurer` (Zeilen 408–414)**
   * **Behauptung im Docstring (Zeile 409):** „Verlegt man `x` m² vom übrigen Geschoss ins Erdgeschoss, **steigt** die Abgabe nie.“
   * **Tatsächliche Aussage im Lean-Code (Zeile 410):** `bauabgabe s e (u + x) ≤ bauabgabe s (e + x) u`. Links steht der Zustand *vor* der Verlegung (`e` m² Erdgeschoss, `u + x` m² übriges Geschoss), rechts der Zustand *nach* der Verlegung (`e + x` m² Erdgeschoss, `u` m² übriges Geschoss). Bewiesen ist also `vorher ≤ nachher` — die Abgabe **sinkt** nie (sie wird nie niedriger), sondern steigt bei Verlegung ins Erdgeschoss.
   * **Gegenbeispiel:** Für `s = .geltend`, `e = 0`, `u = 0`, `x = 100` ergibt sich vor der Verlegung `bauabgabe .geltend 0 100 = 65200` (652 Euro) und nach der Verlegung `bauabgabe .geltend 100 0 = 130400` (1.304 Euro). Die Abgabe steigt um 652 Euro. Der zweite Halbsatz des Docstrings widerspricht sowohl dem Lean-Satz als auch dem ersten Halbsatz desselben Docstrings („Fläche im Erdgeschoss … ist nie billiger“).
   * **Korrekturvorschlag:** „Verlegt man `x` m² vom übrigen Geschoss ins Erdgeschoss, **sinkt** die Abgabe nie.“

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

2. **`AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, Kopf `## Befunde` (Zeilen 34–35) zu `sport_neu_gt_alt_ab_40` (Zeilen 159–164)**
   * **Behauptung im Befund (Zeile 35):** „Der Satz ab 1. 3. 2026 ist für jedes Entgelt und jeden Bruttonutzen nie niedriger als der bisherige und ab einer Bemessungsgrundlage von 40 Cent höher“ (ohne Einschränkung auf den vollen Satz).
   * **Tatsächliche Aussage im Lean-Code (Zeilen 160–161):** `sport_neu_gt_alt_ab_40` beweist `sportBeitrag .bisFebruar2026 false e b < sportBeitrag .abMaerz2026 false e b` — also **nur für den vollen Satz (`erm = false`)**, nicht für den ermäßigten Satz (`erm = true`). Während der Docstring des Theorems „beim vollen Satz“ nennt, fehlt diese wesentliche Hypothese im Abschnitt `## Befunde`.
   * **Korrekturvorschlag:** In `## Befunde` präzisieren: „… und beim vollen Satz ab einer Bemessungsgrundlage von 40 Cent höher“.

3. **`AustrianLawLean/LandesAbg/Verwaltungsabgaben.lean`, Kopf Zitate (Zeile 57) und `## Befunde` (Zeilen 82–83) sowie `AustrianLawLean/LandesAbg/VerwaltungsabgabenAllaussagen.lean`, `## Befunde` (Zeilen 53–55)**
   * **Befund:** Die Zitatkorrektur in `Verwaltungsabgaben.lean` (Zeile 57) ergänzt für Oberösterreich § 1 Abs 2 lit e (`LOO40021239`) nun den Wortlaut: „nicht befreit ist die Verleihung der Staatsbürgerschaft **oder die Erstreckung der Verleihung der Staatsbürgerschaft sowie eine damit im Zusammenhang stehende Ausstellung eines Staatsbürgerschaftsnachweises**.“ Damit ist zwar `.verleihung => .nichtBefreit` in `geburtBefreit` (Zeile 213) nun durch das Zitat gedeckt, das bestehende Modell liefert jedoch für `geburtBefreit .oberoesterreich e .nachweis m` bei `m ≤ 24` ausnahmslos `.befreit`, ohne die im Zitat ausdrücklich genannte Gegenausnahme (Staatsbürgerschaftsnachweis im Zusammenhang mit einer Verleihung oder Erstreckung der Verleihung) abzubilden oder in `## Befunde` bzw. `## Nicht modelliert` auszuweisen.
   * **Korrekturvorschlag:** In `## Befunde` und `## Nicht modelliert` von `Verwaltungsabgaben.lean` (und entsprechend in `VerwaltungsabgabenAllaussagen.lean`) vermerken, dass die Erstreckung der Verleihung sowie ein damit im Zusammenhang stehender Staatsbürgerschaftsnachweis in Oberösterreich nicht modelliert sind.

---

## Klasse 4 — Kleinere Unschärfen

4. **`AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, Kopf `## Befunde` (Zeile 42) zu `seuche_bis_3500` (Zeilen 317–321)**
   * **Befund:** Der Befund formuliert „bis 3.500 Liter gilt der Sockel“, ohne die Voraussetzung `h0 : 1 ≤ l` (Volumen über null) aus `seuche_bis_3500` zu nennen.
   * **Gegenbeispiel:** Bei `l = 0` gilt `seuche f s 0 = 0`, nicht der Sockel (`1500` bzw. `1690` Cent). Im Docstring von `seuche_bis_3500` ist die Bedingung genannt („für jedes Volumen über null“), im Befund fehlt sie.

5. **`AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, `motorboot_befreit_gdw` (Zeilen 195–202), `kurabgabe_none_gdw` (Zeilen 349–357), `kurabgabe_befreit` (Zeilen 359–363), `kurabgabe_voll` (Zeilen 365–370)**
   * **Befund:** Diese Sätze entfalten im Wesentlichen die `if`-Zweige der zugrundeliegenden Definitionen (`motorboot` bzw. `kurabgabe`) und werden in `## Befunde` (Zeilen 38, 44) aufgeführt, ohne im Docstring als Entfaltung der Definition ausgewiesen zu sein (anders als `gewerbsmaessig_gdw` in derselben Datei oder die `faelltAn_*_gdw`-Sätze in `NaturabgabenAllaussagen.lean`).

6. **`AustrianLawLean/Fragen/Sonderabgaben.lean`, `frage_orf_steiermark_kaernten` (Zeilen 16–23) und `frage_motorboot_2027` (Zeilen 27–33)**
   * **Befund:** Beide Antworten enthalten je eine zusätzliche Aussage („In Tirol (20 vH) ist sie für jede Zahl nie höher als in Kärnten.“ in Zeile 18; „Befreit bleibt, wer unter 1 kW (E-Antrieb unter 4,4 kW) hat, in beiden Jahren.“ in Zeile 29), die im zugehörigen Fragetheorem nicht mitbewiesen wird und nicht per Bezeichner auf den jeweiligen Satz in `SonderabgabenAllaussagen` (`orf_tirol_le_kaernten`, `motorboot_befreit_gdw`) verweist.

7. **`AustrianLawLean/LandesAbg/JagdFischereiAllaussagen.lean`, `prozent_gefunden_iff` (Zeilen 88–92)**
   * **Befund:** Der Docstring (Zeile 88) behauptet zwei Dinge: „Kein Satz des Modells liegt über 35 vH, und ein Satz wird genau in den fünf Ländern gefunden.“ Der Satz beweist jedoch nur den zweiten Teil; die Obergrenze von 35 vH steht im nachfolgenden Hilfssatz `prozent_hoechstens_35` (Zeilen 94–97).

8. **`AustrianLawLean/LandesAbg/JagdFischereiAllaussagen.lean`, Kopf (Zeilen 15–16) zu `ktn_abgabe_untergrenze` (Zeilen 73–84)**
   * **Befund:** Die Zusammenfassung im Kopf („auch bei niedrigem Pachtzins zahlt jede Schuldnergruppe mindestens 22 vH des Mindestjagdwerts“) lässt die im Docstring des Satzes (Zeilen 74–75) und unter „Nicht modelliert“ genannten Einschränkungen weg (verkürzte Schuldnergruppen nach Annahme 4; nicht modellierter Antrag nach § 6a Abs 2 K-JAG mit 20 vH bei Schalenwildbeschränkung).

9. **`site/module.md`, Zeile 607**
   * **Befund:** In der Tabellenzeile für `LandesAbg/Naturabgaben.lean` wurde der Bezeichner `vbg_steine_halb` durch `vbg_steine_halb_allgemein` ersetzt. `vbg_steine_halb_allgemein` steht jedoch nicht in `LandesAbg/Naturabgaben.lean` (das Modul wurde nicht geändert), sondern in `LandesAbg/NaturabgabenAllaussagen.lean` (wo der Satz ebenfalls eingetragen ist).

---

Funde: Klasse 1: 1, Klasse 2: 0, Klasse 3: 2, Klasse 4: 6

## Erledigung

* Fund 1 (Klasse 1, `bauabgabe_erdgeschoss_teurer`): richtig erkannt; der Docstring sagte „steigt nie“, der Satz beweist „sinkt nie“. Docstring berichtigt.
* Fund 2 (Klasse 3, `sport_neu_gt_alt_ab_40`): Befund nennt jetzt „beim vollen Satz“.
* Fund 3 (Klasse 3, Oberösterreich): Erstreckung der Verleihung und der damit zusammenhängende Nachweis stehen jetzt unter „Nicht modelliert“ in `VerwaltungsabgabenAllaussagen`. Der Wortlaut (`LOO40021239`, § 1 Abs 2 lit e) wurde im RIS nachgelesen.
* Funde 7 und 8 (Klasse 4): Docstring von `prozent_gefunden_iff` auf den bewiesenen Teil beschränkt; Kopf von `JagdFischereiAllaussagen` nennt den nicht modellierten Antrag nach § 6a Abs 2 K-JAG.
* Fund 9 (Klasse 4): Die Tabellenzeile von `LandesAbg/Naturabgaben.lean` in `site/module.md` war durch ein Ersetzen im ganzen Text versehentlich verändert worden; zurückgesetzt. Der Bezeichner `vbg_steine_halb_allgemein` steht nur in der Zeile des neuen Moduls.
* Fund 4 (Klasse 4): Befund nennt jetzt „bei einem Volumen über null“.
* Fund 5 (Klasse 4): Docstring von `motorboot_befreit_gdw` weist die Entfaltung der Definition aus und nennt, dass nur die Befreiung nach der Antriebsleistung modelliert ist (ebenso der Befund); die Sätze zur Kurabgabe sind im Kopf als Aussagen über das Modell benannt, nicht geändert.
* Fund 6 (Klasse 4): Die Zusatzaussagen in den Fragen nennen jetzt die Sätze, die sie beweisen (`orf_tirol_le_kaernten`, `motorboot_befreit_gdw`).
