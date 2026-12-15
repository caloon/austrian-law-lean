# Semantische Prüfung: Wählerevidenzgesetz 2018 (WEviG 2018)

Geprüfte Dateien:
* `AustrianLawLean/WEviG/Eintragung.lean` (§§ 2, 3, 13 WEviG)
* `AustrianLawLean/WEviG/Berichtigung.lean` (§§ 4, 6 bis 11, 13 WEviG; § 22 Abs 1 VStG)
* `AustrianLawLean/WEviG/Kosten.lean` (§§ 14, 19 WEviG)
* `AustrianLawLean/Fragen/Waehlerevidenz.lean`
* `AustrianLawLean/Faelle/Waehlerevidenz.lean`

Quellen: Konsolidierte Gesetzestexte im Cache (`sources/NOR40251002.txt`, `NOR40251003.txt`, `NOR40188289.txt`, `NOR40251004.txt`, `NOR40188282.txt`, `NOR40271277.txt`, `NOR40188284.txt`, `NOR40251006.txt`, `NOR40188286.txt`, `NOR40188287.txt`, `NOR40147707.txt`, `NOR40188290.txt`, `NOR40271278.txt`). Die Kundmachungen BGBl. II Nr. 80/2023 und Nr. 94/2026 liegen nicht vor (wie vorgegeben nicht gemeldet).

## Zusammenfassung der geprüften Punkte ohne Befund

* **Wörtliche Zitate, Paragraphen, Absätze, Dokumentnummern (`NOR…`):** Alle wörtlichen Zitate und `NOR`-Nummern in den Dateiköpfen von `WEviG/Eintragung.lean`, `WEviG/Berichtigung.lean` und `WEviG/Kosten.lean` stimmen wortgetreu mit den Quellen in `sources/` überein.
* **Altersgrenzen (§ 2 Abs 1, § 3 Abs 1):** Die Konvention der Vollendung (`vollendetAmAnfang` aus `Grundlagen/Lebensalter.lean`) ist als Lesart ausgewiesen; die Gleichwertigkeit beider Wendungen (`inland_gleich_ausland`) sowie die beidseitige Grenze (`neujahr_geboren`: 1. Jänner 2012 vs. 2. Jänner 2012) sind korrekt und nachvollziehbar.
* **Zwei-Wochen-Fristen (§§ 7, 10, 11 iVm § 13 WEviG) und Kalendervierteljahre (§ 8):** Alle sechs Fristen, die Lesart zu § 11 Abs 2 („ab dem Tage der Streichung“), die Verschiebung über Weihnachten und Ostern (inklusive unverschobenem Gegenbeispiel) sowie alle vier Quartalsgrenzen und `einberufungErforderlich` (0 vs. 1) sind korrekt und beidseitig abgesichert.
* **Verwaltungsstrafen (§ 4 Abs 4, § 6 Abs 4 und 5):** Strafrahmen (218 Euro / 2 Wochen bzw. 25 000 Euro / 6 Wochen), die Lesart zur Subsidiarität nach § 22 Abs 1 VStG bei § 6 Abs 4 sowie der ehrliche Ergebnistyp `Strafausgang` (mit `.offen` statt „straflos“/„erlaubt“) und die Monotonie (`strafausgang_monoton`) stimmen.
* **Kosten (§ 14 Abs 1 und 2, § 19 Abs 1 Z 2):** Alle drei Stichtagsgrenzen (`satz_grenzen`), die 10-%-Schwelle in beiden Richtungen (`schwelle_grenze`, `schwelle_gdw`), die kaufmännische Rundung einschließlich Gleichstand `.5` (`neuerSatz`, `rechenbeispiel`, `rundung_gleichstand`) sowie die Kennzeichnung der Lesarten zu § 14 Abs 2 und Abs 3 (`satzFuerJahr`) sind korrekt.
* **Fragen und Fall (`Fragen/Waehlerevidenz.lean`, `Faelle/Waehlerevidenz.lean`):** Alle sechs Fragen und der Fall Mira stimmen in Daten, Wochentagen, Euro-/Cent-Rechnungen und Ergebnissen mit den Modellen überein.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 „Keine Entscheidung / keine Rechtsprechung“ zu § 14 WEviG ohne Abfrage zu § 14

* **Datei / Stelle:** `AustrianLawLean/WEviG/Kosten.lean`, Dateikopf `## Rechtsprechung` (Z. 40–43) und `## Lesarten und Annahmen` (Z. 66–67)
* **Behauptung:** „Zu § 14 WEviG 2018 gibt es im RIS keine Entscheidung“ (Z. 41) und „Eine Rechtsprechung dazu gibt es nicht (Abfrage oben).“ (Z. 66–67).
* **Tatsächlicher Befund:** Laut der unmittelbar angegebenen Abfrage (Z. 40–42) wurden nur `ris.py judikatur "WählerevidenzG 2018 §2"` sowie die Volltextsuche „Wählerevidenz Berichtigungsantrag“ beim VfGH ausgeführt — eine gezielte Abfrage zu § 14 (oder zu Pauschalentschädigung/Kosten) ist dort gar nicht dokumentiert. Zudem darf ein fehlender Suchtreffer nicht als „gibt es nicht“ formuliert werden (vgl. korrekt „Mit diesen Abfragen fand sich … keine Entscheidung“ in `WEviG/Berichtigung.lean`, Z. 66–68).

### 3.2 `## Befunde` zur Zwei-Jahres-Frist behauptet mehr als `anweisungsfrist_beispiel` beweist

* **Datei / Stelle:** `AustrianLawLean/WEviG/Kosten.lean`, Dateikopf `## Befunde` (Z. 56–58) und `anweisungsfrist_beispiel` (Z. 212–219)
* **Behauptung:** Unter `## Befunde` steht mit Verweis auf `anweisungsfrist_beispiel`: „Die Pauschale für das Jahr `J` ist spätestens bis zum Ablauf des 31. Dezember des Jahres `J + 1` anzuweisen (§ 14 Abs 3 Satz 1; Abs 1 nennt den 31. Dezember des Vorjahres als Zeitpunkt), bei einem freien Tag am Fristende der nächste Werktag.“
* **Tatsächlicher Befund:** `anweisungsfrist_beispiel` beweist weder die allgemeine Regel für ein beliebiges Jahr `J` noch irgendeinen Fall mit Verschiebung über einen freien Tag. Beide geprüften Jahre (`2025` → Donnerstag, 31. Dezember 2026; `2026` → Freitag, 31. Dezember 2027) enden auf einem Werktag ohne Verschiebung. Es fehlt ein allgemeiner Satz (analog zu `erklaerungsfrist_zehn_jahre` in `WEviG/Eintragung.lean`, z. B. für `1 ≤ jahr` und werktäglichen 31. Dezember des Jahres `jahr + 1`) sowie ein Beispiel, in dem der 31. Dezember von `J + 1` auf einen freien Tag fällt und sich verschiebt (z. B. `jahr = 2021`, wo der 31. Dezember 2022 ein Samstag ist, oder `jahr = 2027`, wo der 31. Dezember 2028 ein Sonntag ist).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Nicht existierender Satzname `information_grenze` in `## Befunde`

* **Datei / Stelle:** `AustrianLawLean/WEviG/Eintragung.lean`, Dateikopf `## Befunde` (Z. 90)
* **Behauptung:** „Die Information drei Monate vor der Streichung ist ein Datumsvergleich (`information_grenze`): am letzten rechtzeitigen Tag eine Monatsfrist von drei Monaten, einen Tag später nicht mehr.“
* **Tatsächlicher Befund:** Eine Deklaration namens `information_grenze` existiert in `WEviG/Eintragung.lean` nicht. Die zugehörige beidseitige Prüfung (`informationRechtzeitig ⟨2035, 12, 18⟩ ⟨2036, 3, 18⟩ = true` und `⟨2035, 12, 19⟩ → false`) steht im Satz `erklaerungsfrist_beispiel` (Z. 476–481).

### 4.2 Docstring von `reihenfolge_benachbart` nennt „Z 1 bis 7“, prüft aber erst ab Z 2

* **Datei / Stelle:** `AustrianLawLean/WEviG/Eintragung.lean`, `reihenfolge_benachbart` (Z. 416–430)
* **Behauptung:** „Die Reihenfolge des § 3 Abs 2 für jedes benachbarte Paar (Z 1 bis 7)“.
* **Tatsächlicher Befund:** `reihenfolge_benachbart` prüft die benachbarten Paare Z 2/Z 3 bis Z 6/Z 7 (sowie Z 7 allein); das erste benachbarte Paar Z 1/Z 2 (`geburtsort` vor `ehegatte`) steht nicht in `reihenfolge_benachbart`, sondern im vorangehenden Satz `geburtsort_vor_ehegatte` (Z. 410–414).

### 4.3 `example` zur Nicht-Leerheit der Verwaltungsstrafen lässt `.offen` bei zwei Funktionen aus

* **Datei / Stelle:** `AustrianLawLean/WEviG/Berichtigung.lean`, `example` (Z. 326–337)
* **Behauptung:** „Jeder Ausgang jeder Entscheidungsfunktion wird erreicht (Nicht-Leerheit).“
* **Tatsächlicher Befund:** `Strafausgang` hat vier Konstruktoren (`.keinTatbestand`, `.gerichtlichZuBestrafen`, `.verwaltungsstrafe`, `.offen`). Während für `strafeMutwillig` alle vier Ausgänge geprüft werden, fehlt im `example` der Ausgang `.offen` sowohl für `strafeUnwahreAngabe` (z. B. `strafeUnwahreAngabe true .offen = .offen`) als auch für `strafeZeWaeR` (z. B. `strafeZeWaeR true .offen = .offen`).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 3

## Erledigung

Ein zweiter Prüflauf nur über die Lean-Aussagen (gleiches Modell) fand zusätzlich zwei Funde der Klasse 2, vier der Klasse 3 und vier der Klasse 4; sie sind hier mit erledigt:

* `Berichtigung.strafeUnwahreAngabe` und `strafeZeWaeR` nehmen jetzt eine `Wertung` statt eines `Bool` (Wissentlichkeit und Zweckwidrigkeit sind Wertungen und können offen sein); die Nicht-Leerheit zeigt auch den Ausgang `.offen`.
* Befund zur Zwei-Jahres-Frist (`Kosten`): Prosa sagt jetzt, dass nur die Beispiele für 2025 und 2026 bewiesen sind; die Aussage zur Rechtsprechung zu § 14 ist als „mit diesen Abfragen keine gefunden“ formuliert.
* `Eintragung`: Verweis `information_grenze` heißt `erklaerungsfrist_beispiel`; der Docstring von `reihenfolge_benachbart` nennt die geprüften Paare.
* `Faelle.Waehlerevidenz.mira_inland` prüft auch den 1. Juni 2024.
* Nicht geändert: Der Hinweis, mehrere Sätze entfalteten nur Definitionen, ist in den Befunden nicht als „Rechtsprechungssatz“ verkauft; die Ausweisung im Docstring bleibt Klasse 4. `inland_jahrgangsgrenze`: der Grenztag 1. Jänner 2012 steht in `neujahr_geboren`.
