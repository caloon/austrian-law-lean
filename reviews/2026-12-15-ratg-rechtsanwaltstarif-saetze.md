# Semantisches Review: Lean-Aussagen zu RATG § 10 Z 1, Z 1a und § 26a Abs 8

Geprüfte Dateien:
- `AustrianLawLean/RATG/Tarif.lean`
- `AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`

Prüfgegenstand waren ausschließlich die Lean-Aussagen, ihre Voraussetzungen, ihr Verhältnis zu den Definitionen, die Übereinstimmung mit Prosa (`## Befunde`, `## Annahmen und Lesarten`, Docstrings, Fragen/Antworten) sowie die beidseitige Absicherung der Zeitgrenze `fassung112Anwendbar`.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. Prosa behauptet „sagt nichts / bleibt offen“ ab 1. Jänner 2031, aber `fassung112Anwendbar` entscheidet `false`
- **Dateien / Stellen:**
  - `AustrianLawLean/RATG/Tarif.lean`, Z. 41 (`## Annahmen und Lesarten`), Z. 78–79 (`fassung112Anwendbar`), Z. 100–103 (`fassung112_grenzen`)
  - `AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`, Z. 33–39 (`frage_nach_2030`)
- **Behauptung in der Prosa:** In `AustrianLawLean/RATG/Tarif.lean`, Z. 41 heißt es: *„Für Klagen ab 1. Jänner 2031 sagt es nichts; ob die Fassung dann anders als nach Z 1 weitergilt, bleibt offen (**Issue-Kandidat**).“*
- **Tatsächliche Aussage im Lean-Code:** `fassung112Anwendbar : Datum → Bool` gibt für Daten ab dem 1. Jänner 2031 nicht „offen“/„nicht geregelt“ (z. B. `Option Bool` mit `none`) zurück, sondern ausdrücklich `false`. Genau dieses `false` wird in `fassung112_grenzen` (`fassung112Anwendbar ⟨2031, 1, 1⟩ = false`) bewiesen und in `frage_nach_2030` (`fassung112Anwendbar ⟨2031, 2, 1⟩ = false`) als *„Nein“* auf die Frage nach der Geltung der 40-Euro-Fassung ausgegeben.
- **Gegenbeispiel:** `eingebracht = ⟨2031, 1, 1⟩` oder `⟨2031, 2, 1⟩` liefert `fassung112Anwendbar eingebracht = false`, statt die Frage offenzulassen.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 2. `## Befunde` behauptet zeitliche Beschränkung des Betrags, aber `bewertung` und `fassung112Anwendbar` sind nicht gekoppelt
- **Dateien / Stellen:**
  - `AustrianLawLean/RATG/Tarif.lean`, Z. 34 (`## Befunde`), Z. 59–65 (`Stoerungsklage`), Z. 72–75 (`bewertung`), Z. 78–79 (`fassung112Anwendbar`)
  - mittelbar `AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`, Z. 14–28 (`frage_anerkenntnis_fruh`, `frage_streitig_800`)
- **Behauptung in der Prosa:** In `AustrianLawLean/RATG/Tarif.lean`, Z. 34 (`## Befunde`) heißt es: *„Zeitliche Anwendung (§ 26a Abs 8 Z 1): die Fassung 112/2025 gilt für Klagen, die nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht werden (`fassung112Anwendbar`, Grenzen beidseitig). Außerhalb dieses Zeitraums sagt das Modell nichts über den Betrag.“*
- **Tatsächliche Aussage im Lean-Code:** `bewertung (k : Stoerungsklage) : Option Nat` nimmt kein Einbringungsdatum entgegen, und `Stoerungsklage` besitzt kein `Datum`-Feld. Es existiert weder eine zeitlich geschützte Bewertungsfunktion noch ein Theorem, das `fassung112Anwendbar d = false` mit `none` für den Betrag verknüpft. `bewertung` liefert den 40-Euro- bzw. 800-Euro-Betrag völlig unabhängig vom Stichtag; die beiden Funktionen stehen unverbunden nebeneinander.
- **Gegenbeispiel:** Für eine Klage mit `⟨true, true, true⟩` liefert `bewertung` stets `some 4000`, ohne dass eine Einbringung im Zeitraum 2026–2030 vorausgesetzt oder geprüft würde.

### 3. Reine Definitions-Entfaltungen werden in `## Befunde` als Befunde verkauft und im Docstring nicht ausgewiesen
- **Datei / Stellen:** `AustrianLawLean/RATG/Tarif.lean`, Z. 31 und Z. 33 (`## Befunde`), Z. 83–85 (`z1a_nur_mit_kfz_und_fruehem_ende`), Z. 87–89 (`kfz_streitig_bleibt_800`), Z. 91–93 (`sonst_nicht_bewertet`)
- **Behauptung in der Prosa:**
  - `## Befunde`, Z. 31 führt `kfz_streitig_bleibt_800` als Befund (*„Beweis mit `besitzstoerung = true`“*) an.
  - `## Befunde`, Z. 33 führt `sonst_nicht_bewertet` als Befund an.
  - Keiner der Docstrings von `z1a_nur_mit_kfz_und_fruehem_ende`, `kfz_streitig_bleibt_800` und `sonst_nicht_bewertet` weist aus, dass der Satz lediglich die Definition von `bewertung` (bzw. `faelltUnterZ1a`) entfaltet.
- **Tatsächliche Aussage im Lean-Code:** Alle drei Theoreme folgen direkt per `by decide` durch bloßes Auswerten der 3-zweigigen `if / else if / else`-Definition `bewertung` über `Bool`-Werte (`kfz_streitig_bleibt_800` und `sonst_nicht_bewertet` prüfen dabei jeweils lediglich drei konkrete Eingabetupel). Gemäß Prüfstandard müssen Sätze, die nur eine Definition entfalten, im Docstring ausdrücklich als solche ausgewiesen sein und dürfen nicht als eigenständige inhaltliche Befunde dargestellt werden.

---

## Klasse 4 — Kleinere Unschärfen

### 4. `## Befunde` verweist auf Definitionen statt auf benannte Sätze; fehlende benannte Sätze für Eigentumsstörung und Hinrichtung von Z 1a
- **Datei / Stellen:** `AustrianLawLean/RATG/Tarif.lean`, Z. 30, 32, 34 (`## Befunde`), Z. 83–85 (`z1a_nur_mit_kfz_und_fruehem_ende`), Z. 100–103 (`fassung112_grenzen`), Z. 117 (anonymes `example`)
- **Befund:**
  - In `## Befunde` verweisen Z. 30 (`bewertung`), Z. 32 (`bewertung`) und Z. 34 (`fassung112Anwendbar`, obwohl der zugehörige Grenzwertsatz `fassung112_grenzen` heißt) lediglich auf `def`-Bezeichner statt auf Theoreme.
  - Für die in Z. 32 genannte Lesart (Eigentumsstörung durch Kraftfahrzeug mit frühem Ende ergibt 40 €: `bewertung ⟨false, true, true⟩ = some 4000`) gibt es kein benanntes `theorem`, sondern nur ein anonymes `example` in Z. 117.
  - Für die in Z. 30 formulierte hinreichende Richtung (*„außer die Störung erfolgt mittels Kraftfahrzeugs und … Dann gilt 40 €“*, d. h. `∀ b, bewertung ⟨b, true, true⟩ = some 4000`) fehlt ein allquantifiziertes Theorem; `z1a_nur_mit_kfz_und_fruehem_ende` beweist nur die notwendige Richtung (`bewertung ⟨b, c, d⟩ = some 4000 → c = true ∧ d = true`) und wird in `## Befunde` gar nicht referenziert.

---

## Geprüft ohne Beanstandung

- **Leere Voraussetzungen:** Keine. Die einzige Implikation (`z1a_nur_mit_kfz_und_fruehem_ende`) hat erfüllbare Prämissen (`⟨true, true, true⟩` und `⟨false, true, true⟩`, bezeugt durch `drei_ausgaenge_erreicht` und die Beispiele in Z. 108 und Z. 117). Alle übrigen Sätze sind unbedingte Gleichungen bzw. über `Bool` allquantifiziert.
- **Fragen und Antworten (`AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`):** Alle drei bewiesenen Werte stimmen mit Frage und Antwort überein:
  - `frage_anerkenntnis_fruh`: `bewertung ⟨true, true, true⟩ = some 4000` ↔ „Ja … 40 Euro“ (4 000 ct = 40 €).
  - `frage_streitig_800`: `bewertung ⟨true, true, false⟩ = some 80000` ↔ „Nein … 800 Euro“ (80 000 ct = 800 €).
  - `frage_nach_2030`: `fassung112Anwendbar ⟨2031, 2, 1⟩ = false` ↔ „Nein“.
- **Beidseitige Grenzfälle von `fassung112Anwendbar` (`Datum.lt`):** Beide Kalendergrenzen des § 26a Abs 8 Z 1 RATG sind in `fassung112_grenzen` beidseitig abgesichert: Untergrenze `⟨2025, 12, 31⟩` (`false`) vs. `⟨2026, 1, 1⟩` (`true`), Obergrenze `⟨2030, 12, 31⟩` (`true`) vs. `⟨2031, 1, 1⟩` (`false`). (Die in § 26a Abs 8 Z 2 genannte Außerkrafttretensgrenze 31.12.2033 ist unter `## Nicht modelliert` deklariert.)

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 1

---

## Erledigung

1. **Klasse 2, Nr. 1 (`false` gegen „sagt nichts“):** richtig gesehen. Der Docstring von `fassung112Anwendbar` sagt jetzt, dass `false` nur heißt, § 26a Abs 8 Z 1 ordne die Fassung für diese Klage nicht an, und dass das Modell dann keinen Betrag nennt; die Antwort zu `frage_nach_2030` ist entsprechend vorsichtiger formuliert („ordnet ihre Anwendung nur … an“).
2. **Klasse 3, Nr. 2 (keine Kopplung):** der Befund im Dateikopf sagt jetzt ausdrücklich, dass `bewertung` nicht an das Datum gekoppelt ist und die Beträge nur für Klagen mit `fassung112Anwendbar = true` gelten.
3. **Klasse 3, Nr. 3 (Entfaltungen):** die drei Sätze sind im Docstring als „Ausgewiesene Entfaltung der Definition `bewertung`“ gekennzeichnet.
4. **Klasse 4, Nr. 4:** neuer Satz `z1a_hinreichend` (alle Besitzstörungs-Werte, Kraftfahrzeug und frühes Ende ergeben 40 €); der Befund nennt `fassung112_grenzen`.
