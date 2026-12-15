# Semantische Prüfung: Lean-Aussagen zur Rezeptgebühr-Aufwertung

Geprüfte Dateien und Deklarationen:
- `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean` (Dateikopf, alle Sätze und das `example`)
- `AustrianLawLean/Fragen/Krankenversicherung.lean` (`frage_rezeptgebuehr_2026_nicht_aufgewertet`, `frage_rezeptgebuehr_2027_schwelle`)
- `site/befunde.md` (Zeile 331, Eintrag zur Rezeptgebühr-Aufwertung)

## Zusammenfassung der Prüfpunkte

- **Leere oder unerfüllbare Voraussetzungen:** Keine gefunden. Alle Hypothesen (`a ≤ b` in `fortschreibung_mono_az`, `u ≤ v` in `fortschreibung_mono_betrag`, `v % 5 = 0` und `1000 ≤ az` in `fortschreibung_nie_unter_vorjahr`, `1000 ≤ az`, `az ≤ 1003`, `1004 ≤ az` in `gebuehr2027_schwelle` und `frage_rezeptgebuehr_2027_schwelle`) sind erfüllbar und nicht leer.
- **Ungleichungsrichtungen:** Alle Ungleichungen in `fortschreibung_abweichung`, `fortschreibung_mono_az`, `fortschreibung_mono_betrag`, `fortschreibung_nie_unter_vorjahr`, `gebuehr2027_schwelle` und `frage_rezeptgebuehr_2027_schwelle` zeigen in die korrekte Richtung und decken sich mit der Prosa (einschließlich schwacher Monotonie und beidseitiger 2,5-Cent-Schranke ohne `Nat`-Subtraktionsfalle).
- **Zwei neue Fragen (`AustrianLawLean/Fragen/Krankenversicherung.lean`):** Sowohl `frage_rezeptgebuehr_2026_nicht_aufgewertet` (Zeilen 91–99) als auch `frage_rezeptgebuehr_2027_schwelle` (Zeilen 101–108) decken sich mit ihren Docstrings; die Verweise auf `kundgemacht_nachgerechnet` und `gebuehr2027_schwelle` stimmen exakt, und die konkrete Arithmetik (`630..755`, `810`, `755/760/765`) ist korrekt.
- **Sätze aus Definitionen und Prosa-Unschärfen:** Zwei kleinere Unschärfen (Klasse 4) in `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean` (mit Ausstrahlung in `site/befunde.md`).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine Funde.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean`, Zeilen 131–134 (`fortschreibung_vielfaches`), sowie Dateikopf Zeile 42 und `site/befunde.md`, Zeile 331
- **Klasse:** 4
- **Behauptung in Docstring / Prosa:** „**Satz (Vielfaches von fünf Cent, ∀):** Jede Fortschreibung ist ein Vielfaches von fünf Cent.“ (Dateikopf Zeile 42 und `site/befunde.md` Zeile 331 führen diese Eigenschaft ohne Einschränkung neben den inhaltlichen Sätzen als Befund an.)
- **Tatsächliche Aussage im Lean-Code:** `theorem fortschreibung_vielfaches (v az : Nat) : fortschreibung v az % 5 = 0` folgt unmittelbar aus dem abschließenden `* 5` in `def auf5Runden (p : Nat) : Nat := (p + 2500) / 5000 * 5` (Zeile 68) und `def fortschreibung (vorjahr az : Nat) : Nat := auf5Runden (vorjahr * az)` (Zeile 72).
- **Warum:** Der Satz entfaltet lediglich die Definition von `auf5Runden` (jeder Ausdruck der Form `… * 5` ist durch 5 teilbar, unabhängig von der eigentlichen Rundungsformel). Weder der Docstring von `fortschreibung_vielfaches` noch der Dateikopf oder `site/befunde.md` weisen aus, dass die Eigenschaft direkt aus der Definition folgt.

### 2. `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean`, Zeilen 100–105 (`kundgemacht_nachgerechnet`)
- **Klasse:** 4
- **Behauptung im Docstring:** „**Satz (Nachrechnung der Kundmachungen 2021 bis 2025):** Für jedes Jahr, für das Vorjahresbetrag, Aufwertungszahl und kundgemachter Betrag vorliegen, stimmt `fortschreibung` mit der Kundmachung überein.“
- **Tatsächliche Aussage im Lean-Code:** `fortschreibung 630 1033 = 650 ∧ fortschreibung 650 1021 = 665 ∧ fortschreibung 665 1031 = 685 ∧ fortschreibung 685 1035 = 710 ∧ fortschreibung 710 1063 = 755`
- **Warum:** Der Satz prüft fünf fest eingetragene Zahlenpaare und greift gar nicht auf die Tabellen `kundgemacht` und `aufwertungszahl` zu (diese Anbindung erfolgt erst in `kundgemacht_tabellen`, Zeilen 115–118). Zudem liegen in den Tabellen des Moduls (Zeilen 76–94) auch für das Jahr **2026** alle drei Einträge vor (`kundgemacht 2025 = some 755`, `aufwertungszahl 2026 = some 1073`, `kundgemacht 2026 = some 755`), wobei `fortschreibung 755 1073 = 810 ≠ 755` wegen § 809 Abs 3 ASVG gerade *nicht* übereinstimmt (`jahrStimmt 2026 = false`). Zwar grenzt der Klammerzusatz im Titel auf „2021 bis 2025“ ein, die Formulierung „Für jedes Jahr, für das … vorliegen“ bleibt gegenüber der konkreten Konjunktion und der Tabelle `kundgemacht` aber unscharf.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 2

## Erledigung
Die zwei Funde der Klasse 4 sind in den Docstrings von `kundgemacht_nachgerechnet` und `fortschreibung_vielfaches` geklärt (Zahlenpaare von Hand eingesetzt, nicht 2026; Vielfaches folgt aus der Rundungsform).
