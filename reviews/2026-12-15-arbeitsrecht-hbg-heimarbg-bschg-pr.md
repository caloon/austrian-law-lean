# Semantische Prüfung: Hausbesorgergesetz (HbG), Heimarbeitsgesetz 1960 (HeimarbG) und Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG)

Geprüft wurden alle 13 neuen bzw. geänderten Lean-Dateien der drei Gesetze (`HbG/Geltung.lean`, `HbG/Entgelt.lean`, `HbG/Beendigung.lean`, `Fragen/Hausbesorger.lean`; `HeimarbG/Entgelt.lean`, `HeimarbG/Pflichten.lean`, `HeimarbG/Urlaub.lean`, `Fragen/Heimarbeit.lean`, `Faelle/Heimarbeit.lean`; `BSchEG/Anspruch.lean`, `BSchEG/Hoehe.lean`, `Fragen/Schlechtwetter.lean`, `Faelle/Schlechtwetter.lean`) gegen die zugehörigen RIS-Normtexte (`NOR…`) sowie auf interne Konsistenz zwischen Definitionen, Theoremen, Docstrings, `## Befunde`, Fragen, Fällen und zitierten Rechtssätzen.

**Gesamteindruck:** Die eigentliche Formalisierung der drei Gesetze ist ausgesprochen sorgfältig. Alle Ungleichungen, Monotonie- und Antitoniesätze, Rundungen (`Nat`-Division, Hundertstelcent, Tausendstelcent, Dreihundertstel), Einheiten, „Feststehend schlägt offen“-Eigenschaften, ehrlichen Ergebnistypen (`Option`, `Wertung`, `Geltung`, `Wirkung`), als Lesart gekennzeichneten Stellen und die Zuordnung der zitierten OGH-Rechtssätze stimmen mit den zugrundeliegenden Normtexten und Beweisen überein. Die wesentlichen Befunde betreffen Übergangsrecht/Stichtage in Beispielen, Fragen und Fällen sowie eine unvollständige Ausnahmebelehrung in einer Beispielfrage.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/HbG/Entgelt.lean` — `beispiel_anteilig` (Zeilen 137–141)
* **Klasse:** 2
* **Behauptung im Docstring:** „Beginnt das Dienstverhältnis am 1. Oktober 2026, sind es 92 Dienstzeittage von 365; bei einem Entgelt von 3 000 Euro (300 000 Cent) im Mai gebühren 75 616 Cent (abgerundet), im Vollbeschäftigungsjahr 300 000 Cent.“
* **Befund:** Widerspruch zum Übergangsrecht des § 31 Abs 5 HbG (`NOR40124809`): Das HbG ist auf Dienstverhältnisse, die nach dem 30. Juni 2000 abgeschlossen werden, **nicht mehr anzuwenden** (wie `HbG.Geltung.nach_stichtag_nie` selbst beweist). Ein am 1. Oktober 2026 beginnendes Dienstverhältnis fällt daher nicht unter das HbG; im Jahr 2026 kann ein HbG-Dienstverhältnis nur noch *enden*, nicht mehr *beginnen*. Zudem hätte ein erst am 1. Oktober beginnendes Dienstverhältnis gar kein „für den Monat Mai gebührendes Entgelt“ (§ 7 Abs 2 Satz 1 HbG).
* **Gegenbeispiel:** `HbG.Geltung.pruefen { abgeschlossenAm := ⟨2026, 10, 1⟩, … } = .nachStichtagGeschlossen`. Für ein korrektes Rechenbeispiel im Jahr 2026 müsste der Fall auf ein *Enden* eines vor dem 1. Juli 2000 begründeten Altvertrags (z. B. Ende am 2. April 2026 mit 92 Dienstzeittagen) oder auf ein historisches Kalenderjahr vor 2000 abstellen.

### 2. `AustrianLawLean/Fragen/Hausbesorger.lean` — `frage_krankenstand`, `frage_urlaub`, `frage_kuendigungsfrist`, `frage_tod` (Zeilen 29–70)
* **Klasse:** 2
* **Behauptung in Fragen und Antworten:** Die vier Fragen sind im Präsens ohne historisches Bezugsjahr gestellt und gehen von Dienstzeiten von **vier, sechs, sieben, zwölf bzw. 24 Jahren** aus („Ich bin Hausbesorger und seit sechs Jahren im Dienst… Und wie ist es nach vier Jahren?“, „Ich bin seit 24 Jahren Hausbesorger…“, „ich bin seit zwölf Jahren Hausbesorger…“, „Mein Vater, Hausbesorger seit sieben Jahren, ist gestorben…“). Die Antworten wenden ohne Vorbehalt §§ 14, 15, 18 Abs 4 und 24 HbG an.
* **Befund:** Widerspruch zu § 31 Abs 5 HbG (`NOR40124809`) am ausgewiesenen Stand des Projekts (13. Dezember 2026). Ein vor dem 1. Juli 2000 abgeschlossenes Dienstverhältnis dauert am 13. Dezember 2026 bereits mindestens **26 vollendete Jahre**. Wer im Jahr 2026 erst seit 4, 6, 7, 12 oder 24 Jahren als Hausbesorger beschäftigt ist, hat seinen Vertrag zwingend nach dem 30. Juni 2000 geschlossen und unterliegt dem HbG überhaupt nicht (`HbG.Geltung.nach_stichtag_nie`). Ohne ausdrückliche zeitliche Verortung in einem früheren Jahr (z. B. 1995–2024) und ohne die Annahme eines Altvertrags vor dem 1. Juli 2000 (die auch in `frage_ersatzwohnung`, Zeilen 51–62, nicht genannt wird) sind die Antworten für die Gegenwart sachlich unzutreffend.

### 3. `AustrianLawLean/Faelle/Schlechtwetter.lean` — `selma_dienstag_hoehe` sowie `## Sachverhalt`, `## Was der Fall zeigt` und `## Verwendete Normen` (Zeilen 9–35, 81–85)
* **Klasse:** 2
* **Behauptung im Fall:** Der Sachverhalt spielt im **Dezember 2025** („im Dezember 2025“, „in diesem Schlechtwetterjahr (seit dem 1. November 2025) bisher 100 Halbstunden“), wendet aber die 320-Stunden-Jahresgrenze des § 4 Abs 3 BSchEG an (`kappung true 100 16 = 16`, „Die Grenze von 320 Stunden spielt keine Rolle, 100 von 640 Halbstunden sind verbraucht“).
* **Befund:** Nach dem zitierten RIS-Text `NOR40279685` (BGBl. I Nr. 66/2026) und dem eigenen Dateikopf von `BSchEG/Hoehe.lean` (Zeile 10) gilt diese Fassung des § 4 BSchEG (einheitlicher Zeitraum 1. November bis 31. Oktober mit höchstens 320 Stunden) erst **ab 1. November 2026**. Hier schlägt eine spätere Rechtsfassung auf einen früheren Stichtag (Dezember 2025) durch. Der Hinweis in Zeile 34–35 („Der Fall rechnet mit der heutigen Fassung; ob 2025 dieselben Beträge und Sätze galten, ist nicht geprüft“) löst den Widerspruch nicht auf, da das Inkrafttretensdatum 1. 11. 2026 in `BSchEG/Hoehe.lean` bereits festgehalten ist (für Dezember 2026 wäre der Fall hingegen stimmig).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/Fragen/Schlechtwetter.lean` — `frage_erstattung` (Zeilen 39–42)
* **Klasse:** 3
* **Behauptung in der Antwort:** „Ja, 124,80 Euro. Rückerstattet werden die ausbezahlten Beträge zuzüglich eines Pauschbetrags von 30 vH als Abgeltung für die Sozialabgaben in der Zeit des Ausfalls (§ 8 BSchEG); 30 vH von 96 Euro sind 28,80 Euro. Voraussetzung ist ein Antrag innerhalb von drei Monaten nach Ablauf des Abrechnungszeitraums (§ 10 Abs 1).“
* **Befund:** Die Antwort nennt als Voraussetzung nur die dreimonatige Antragsfrist des § 10 Abs 1 BSchEG und übergeht zwei gesetzliche Ausnahmen aus denselben geprüften Normen:
  1. Nach **§ 4 Abs 4 BSchEG** (`NOR40279685`) sind § 8 und § 10 Abs 1 und 2 auf **Baustellen im Ausland** nicht anzuwenden (in `frage_jahresgrenze` unmittelbar darüber wird diese Einschränkung ausdrücklich genannt, hier fehlt sie).
  2. Nach **§ 5 Abs 3 Satz 2 BSchEG** (`NOR40163642`) besteht für über das Höchstausmaß gemäß § 4 Abs 3 (320 Stunden) hinaus gewährte Schlechtwetterentschädigungen kein Anspruch auf Rückerstattung gemäß § 8.

---

## Klasse 4 — Kleinere Unschärfen

### 1. Nicht als Definitionsentfaltung ausgewiesene `rfl`-Sätze
* **Dateien und Deklarationen:**
  * `AustrianLawLean/HbG/Entgelt.lean` — `volle_wochen_unfall_wie_efzg` (Zeilen 255–257)
  * `AustrianLawLean/HbG/Beendigung.lean` — `termin_ist_monatsletzter` (Zeilen 255–256)
  * `AustrianLawLean/HeimarbG/Entgelt.lean` — `unkostenzuschlag_zaehlt_nicht` (Zeilen 161–164)
  * `AustrianLawLean/BSchEG/Anspruch.lean` — `schlechtwetter_hitze_nur_lit_a` (Zeilen 573–574)
  * `AustrianLawLean/BSchEG/Hoehe.lean` — `kappung_ausland` (Zeilen 129–130) und `zuschlaege_aussen_vor` (Zeilen 185–189)
* **Klasse:** 4
* **Befund:** Diese Sätze werden ausschließlich durch `rfl` (bzw. `⟨rfl, rfl⟩`) bewiesen, entfalten also nur die jeweilige Definition (oder vergleichen zwei identische Definitionen). Anders als bei `schutz_unabhaengig_von_anderer_wohnung` (`HbG/Beendigung.lean`) sowie `zusammenrechnung_wie_lag` und `verjaehrung_wie_lag` (`HeimarbG/Urlaub.lean`) ist dies im jeweiligen Docstring nicht als „ausgewiesen“ vermerkt.

### 2. `AustrianLawLean/HeimarbG/Pflichten.lean` — `pflegefall_beispiele` (Zeilen 114–117)
* **Klasse:** 4
* **Befund:** In `pflegefallTage` (Zeile 112) enthält die Bedingung die untere Schwelle `0 < bedarfTage` sowie die Pflichtparameter `kindImAlter` und `krankenversichert`. In `pflegefall_beispiele` wird die Obergrenze `6` beidseitig geprüft (`6` vs. `7`), nicht jedoch die Untergrenze `0 < bedarfTage` (`0` vs. `1`) sowie das Fehlen von `kindImAlter` bzw. `krankenversichert`.
* **Vorschlag:** Ergänzung um `pflegefallTage 0 true true true false = none ∧ pflegefallTage 1 true true true false = some 1` (sowie ggf. `kindImAlter := false` und `krankenversichert := false`).

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 1, Klasse 4: 2

---

## Erledigung

* **Klasse 2, Nr. 1 (`beispiel_anteilig`):** richtig erkannt. Das Beispiel spricht jetzt von einem Altvertrag (vor dem 1. Juli 2000), der in einem Kalenderjahr nur 92 Dienstzeittage hat (etwa weil er nach 92 Tagen endet); die Zahlen sind unverändert.
* **Klasse 2, Nr. 2 (`Fragen/Hausbesorger.lean`):** richtig erkannt. Der Dateikopf nennt jetzt den Zeitbezug: Das Gesetz gilt nur für Altverträge, die Dienstzeiten der Fragen liegen daher vor dem Jahr 2026.
* **Klasse 2, Nr. 3 (Fall Schlechtwetter):** richtig erkannt. Der Fall spielt jetzt im Dezember 2026 (Fassung des § 4 ab 1. 11. 2026); Wochentage, Jahreszahlen und die Namen der Sätze (`selma_anspruch`, `selma_anspruch_hoehe`, `selma_anordnung`) sind angepasst.
* **Klasse 3, Nr. 1 (`frage_erstattung`):** übernommen: Antwort nennt jetzt die Ausnahmen des § 4 Abs 4 und des § 5 Abs 3 Satz 2 (beides am Text von `NOR40279685` und `NOR40163642` gelesen) als nicht modelliert.
* **Klasse 4, Nr. 1:** Die fünf `rfl`-Sätze und die weiteren in der zweiten Prüfung genannten Entfaltungen sind jetzt im Docstring als „ausgewiesen“ gekennzeichnet.
* **Klasse 4, Nr. 2 (`pflegefall_beispiele`):** Gegenbeispiele für Untergrenze und die beiden Voraussetzungen ergänzt. **Nr. 4/Lean-Prüfung 4.3:** `urlaubsentgelt_beispiel` um die Oberseite 7 ergänzt.
