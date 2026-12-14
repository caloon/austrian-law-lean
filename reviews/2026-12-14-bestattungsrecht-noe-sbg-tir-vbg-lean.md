# Semantische Prüfung: Lean-Aussagen der Bestattungsfrist-Module (NÖ, Salzburg, Vorarlberg) und `Fragen/BestattungRest.lean`

Geprüfte Dateien:
- `AustrianLawLean/NOeBestG/Fristen.lean`
- `AustrianLawLean/SbgLBG/Fristen.lean`
- `AustrianLawLean/VbgBestG/Fristen.lean`
- `AustrianLawLean/Fragen/BestattungRest.lean`
- `site/befunde.md` (Eintrag „Drei Landesgesetze, drei Zeitpunkte“, Z. 331)

Geprüft wurden ausschließlich die Lean-Aussagen (`theorem` und `example`), ihre Docstrings, `## Befunde`, `site/befunde.md`, die Fragen und Antworten sowie die Grenzwerte gegen die gespeicherten RIS-Normtexte unter `sources/` (`A-NOe-par6.html.txt`, `A-NOe-par11.html.txt`, `A-Sbg-par6.html.txt`, `A-Sbg-par19.html.txt`, `A-Sbg-par20.html.txt`, `A-Vbg-par7.html.txt`, `A-Vbg-par22.html.txt`).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`≤`, `<`) in den geprüften Theoremen und Beispielen zeigen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde. Keine Hypothese der geprüften Theoreme ist unerfüllbar oder leer, die Grenzwerte der Definitionen und Grenzsätze passen zu den im Dateikopf dokumentierten Lesarten der zitierten Gesetzestexte, und keine Antwort in `AustrianLawLean/Fragen/BestattungRest.lean` widerspricht dem jeweiligen Theorem.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/NOeBestG/Fristen.lean` — `kuehlung_verlaengert` (Z. 99–103) und `## Befunde` (Z. 45–46)
- **Behauptung in Docstring und `## Befunde`:**
  - Docstring (Z. 99): „Eine Kühlung verlängert die Frist: Was ohne Kühlung rechtzeitig ist, ist mit Kühlung erst recht rechtzeitig.“
  - `## Befunde` (Z. 45–46): „**Vier Tage ohne, zehn Tage mit Kühlung (`kuehlung_verlaengert`):** Was ohne geeignete Kühlung rechtzeitig ist, ist mit Kühlung erst recht rechtzeitig; die Frist wird also durch die Kühlung verlängert, nicht verkürzt.“
- **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem kuehlung_verlaengert (n : Nat) (h : bestattungRechtzeitig false n = true) :
      bestattungRechtzeitig true n = true
  ```
- **Warum das ein Fund ist:** Der Satz beweist ausschließlich **schwache Monotonie** (Kühlung verkürzt die Frist nicht), aber weder eine **strikte Verlängerung** (es fehlt ein Gegenbeispiel/Existenzsatz wie `bestattungRechtzeitig true 5 = true ∧ bestattungRechtzeitig false 5 = false`, vgl. `VbgBestG.Fristen.kuehlung_verlaengert_strikt`) noch die in `## Befunde` genannten Fristlängen „vier Tage ohne, zehn Tage mit Kühlung“. Der Satz bliebe auch wahr, wenn `bestattungsfristTage` für beide Fälle `4` liefern würde. Zudem entfaltet er nur `4 ≤ 10` aus `bestattungsfristTage`, ohne dies im Docstring auszuweisen.

### 2. `AustrianLawLean/NOeBestG/Fristen.lean` — `offen_nur_nach_zehn` (Z. 138–141) und `## Befunde` (Z. 55–56)
- **Behauptung in `## Befunde` (Z. 55–56) und Docstring (Z. 138):**
  - `## Befunde`: „**Eine Wertung bleibt offen, wo sie offen ist (`offen_nur_nach_zehn`):** Bis zum zehnten Tag entscheidet das Gesetz selbst; ab dem elften Tag ist das Ergebnis genau die Wertung des Aufschubs.“
  - Docstring (Z. 138): „Bis zum zehnten Tag ist das Ergebnis nie offen: § 11 Abs 1 entscheidet dort selbst.“
- **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem offen_nur_nach_zehn :
      ∀ kuehl : Bool, ∀ n : Nat, n < 11 → bestattungsfristW kuehl n .offen ≠ .offen
  ```
- **Warum das ein Fund ist:**
  1. Der Satz beweist weder die Überschrift („bleibt offen, wo sie offen ist“) noch den zweiten Teil des Befunds („ab dem elften Tag ist das Ergebnis genau die Wertung des Aufschubs“ — dieser Teil steht erst in `ab_elftem_tag_wertung`, das in diesem Punkt nicht genannt wird). Er zeigt nur, dass das Ergebnis für `n < 11` nicht `.offen` ist.
  2. Selbst für `n < 11` ist der Parameter `aufschubGeeignet` im Satz auf `.offen` festgenagelt statt allgemein über `∀ w : Wertung` zu quantifizieren.

### 3. `AustrianLawLean/NOeBestG/Fristen.lean` — `ab_elftem_tag_wertung` (Z. 128–136), `nein_zwischen_fuenf_und_zehn` (Z. 120–126) und `## Befunde` (Z. 49–54)
- **Behauptung in `## Befunde` (Z. 51–54):** „**Die Lage ist nicht monoton in den Tagen:** Ohne Kühlung ist der zehnte Tag `nein`, der elfte kann `ja` sein, wenn geeignete Maßnahmen vorliegen (`ab_elftem_tag_wertung`). Das folgt aus der Struktur des § 11: Der Aufschub ist ein eigener Tatbestand ab dem elften Tag.“
- **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem ab_elftem_tag_wertung (kuehl : Bool) (n : Nat) (w : Wertung) (h : 11 ≤ n) :
      bestattungsfristW kuehl n w = w
  ```
- **Warum das ein Fund ist:**
  1. `ab_elftem_tag_wertung` macht keine Aussage über den zehnten Tag (`nein`) und beweist die behauptete Nicht-Monotonie daher nicht allein (dafür braucht es zusätzlich `nein_zwischen_fuenf_und_zehn`, das hier nicht zitiert wird).
  2. Beide Sätze (`nein_zwischen_fuenf_und_zehn` und `ab_elftem_tag_wertung`) entfalten unmittelbar den zweiten bzw. dritten `if`-Zweig von `bestattungsfristW`, ohne dass dies im Docstring ausgewiesen wäre, und die Nicht-Monotonie (`bestattungsfristW false 10 .ja = .nein`, aber `bestattungsfristW false 11 .ja = .ja` bzw. Beispiel Z. 147 `bestattungsfristW false 12 .ja = .ja`) entsteht erst als Artefakt der Modellierung (völlig unabhängige Parameter `kuehl : Bool` und `aufschubGeeignet : Wertung`), wird in `## Befunde` aber als Befund „aus der Struktur des § 11“ präsentiert.

### 4. `site/befunde.md` — Eintrag „Drei Landesgesetze, drei Zeitpunkte“ (Z. 331)
- **Behauptung in `site/befunde.md` (Z. 331):** „Die Bestattungsfrist läuft in Niederösterreich ab der Todesbescheinigung in Tagen, in Salzburg in der Regel zwischen der 48. und der 96. Stunde nach dem Tod, in Vorarlberg 72 Stunden nach Eintritt des Todes, Auffindung oder Enterdigung. Mit geeigneter Kühlung gilt in Niederösterreich und Vorarlberg eine Frist von zehn Tagen; in Salzburg ist der Kühlraum ein zweiter Weg neben der behördlichen Ausnahme.“
- **Warum das ein Fund ist:**
  1. Der Eintrag nennt entgegen der Einleitung von `site/befunde.md` (Z. 5–6) weder eine gesetzliche Bestimmung noch einen einzigen bewiesenen Lean-Satz; es existiert auch kein länderübergreifendes Theorem. Der Absatz gibt lediglich die Definitionen der drei Einzelmodule als Befund wieder.
  2. Die Aussage zu Salzburg („in Salzburg ist der Kühlraum ein zweiter Weg neben der behördlichen Ausnahme“) unterschlägt sowohl die **Zehntagesgrenze** (`h ≤ 240`, § 19 Abs 4 Satz 1 Sbg. LBG 1986, `nach_zehn_tagen_nur_ausnahme`) als auch das Erfordernis der **behördlich festgestellten Eignung** (`geeignet`, § 19 Abs 4 Satz 3, `kuehlraum_verlaengert`).
  3. „zwischen der 48. und der 96. Stunde“ ist gegenüber `48 ≤ h ∧ h < 96` (`SbgLBG.Fristen.inRegel_iff`, Z. 114) ungenau, weil die 48. Stunde vor Ablauf von 48 Stunden liegt (`erdbestattungLage 47 = .vorRegel`).

---

## Klasse 4 — Kleinere Unschärfen

### 5. `AustrianLawLean/VbgBestG/Fristen.lean` — `kuehlung_verlaengert` (Z. 100–104)
- **Behauptung im Docstring (Z. 100):** „Eine Kühlung verlängert die Frist: Was ohne Kühlung rechtzeitig ist, ist mit Kühlung erst recht rechtzeitig.“
- **Tatsächliche Aussage im Lean-Code:** `bestattungRechtzeitig false h = true → bestattungRechtzeitig true h = true`.
- **Warum das ein Fund ist:** Wie in `NOeBestG/Fristen.lean` beweist der Satz nur schwache Monotonie (Kühlung verkürzt nicht) und entfaltet lediglich `72 ≤ 240` aus `bestattungsfristStunden`, ohne dies im Docstring auszuweisen. Da `## Befunde` (Z. 49–50) hier korrekt auf den strikten Satz `kuehlung_verlaengert_strikt` (Z. 128–130) verweist, bleibt es bei einer kleineren Unschärfe im Docstring.

### 6. `AustrianLawLean/SbgLBG/Fristen.lean` — `totenbeschau_grenze` (Z. 161–164, ebenso Z. 74)
- **Behauptung im Docstring (Z. 161):** „Totenbeschau: die dritte Stunde ist die früheste zulässige, die zweite nicht.“ (Z. 74: „‚nicht vor Ablauf von drei Stunden‘ heißt ab der dritten Stunde zulässig“).
- **Tatsächliche Aussage im Lean-Code:** `totenbeschauZeitpunktZulaessig 2 = false ∧ totenbeschauZeitpunktZulaessig 3 = true` (mit `3 ≤ stunden`).
- **Warum das ein Fund ist:** Off-by-one in der Ordinalzahl-Formulierung gegenüber § 6 Abs 1 Sbg. LBG 1986 („nicht vor Ablauf von drei Stunden“): Die *dritte Stunde* (Zeitspanne von 2 bis 3 Stunden nach dem Tod) liegt **vor** Ablauf von drei Stunden und ist noch nicht zulässig. Das Modell zählt abgelaufene volle Stunden (`3 ≤ stunden`, also nach Ablauf von drei Stunden / ab Beginn der vierten Stunde), der Docstring bezeichnet `3` aber fälschlich als „die dritte Stunde“.

### 7. `AustrianLawLean/SbgLBG/Fristen.lean` — `inRegel_iff` (Z. 113–116), `erdbestattungW_ausserhalb` (Z. 118–125), `kuehlraum_verlaengert` (Z. 127–133), `ohne_kuehlraum_nur_ausnahme` (Z. 135–141), `nach_zehn_tagen_nur_ausnahme` (Z. 143–150) und `## Befunde` (Z. 47–55)
- **Warum das ein Fund ist:** Alle fünf Theoreme entfalten direkt die `if`- bzw. `match`-Zweige von `erdbestattungLage`, `erdbestattungW` und `erdbestattungGesamtW`, ohne dass die Docstrings dies als reine Definitionsentfaltung ausweisen, während `## Befunde` sie als Befunde aufführt. Bei `kuehlraum_verlaengert` nennt `## Befunde` (Z. 52–53) zudem Folgerungen aus `Wertung.oder` („Ist die Einrichtung geeignet, reicht das allein; sonst bleibt die Ausnahme, und die Ausnahme hebt der Kühlraum nie auf“), die der Satz selbst nicht eigens ausspricht (er beweist nur `erdbestattungGesamtW h true g a = Wertung.oder g a`).

### 8. `AustrianLawLean/NOeBestG/Fristen.lean` — `## Befunde` (Z. 47–48)
- **Behauptung in `## Befunde` (Z. 47–48):** „Die Grenze liegt beidseitig fest (`bestattungRechtzeitig` am vierten und fünften Tag, am zehnten und elften Tag mit Kühlung).“
- **Warum das ein Fund ist:** Der Punkt nennt in Backticks die Definition `bestattungRechtzeitig` statt der tatsächlich bewiesenen Grenzsätze `bestattung_grenze_ohne_kuehlung` (Z. 111–113) und `bestattung_grenze_mit_kuehlung` (Z. 116–118).

---

## Geprüft und ohne Befund

- **Erfüllbarkeit der Hypothesen:** Alle Theoreme mit Voraussetzungen in `NOeBestG/Fristen.lean`, `SbgLBG/Fristen.lean` und `VbgBestG/Fristen.lean` haben erfüllbare, nicht-leere Hypothesen.
- **Inklusiv-/Exklusivgrenzen gegen den Gesetzeswortlaut:** Die Schwellen in `NOeBestG/Fristen.lean` (`≤ 24` Stunden, `≤ 4` und `≤ 10` Tage, Aufschub ab `11`), `SbgLBG/Fristen.lean` (`3 ≤ h`, `48 ≤ h < 96`, Kühlraum `≤ 240`, danach `240 < h`) und `VbgBestG/Fristen.lean` (`≤ 12`, `≤ 72`, `≤ 240` Stunden) sind jeweils beidseitig durch Theoreme oder Beispiele abgesichert und entsprechen den im Dateikopf dokumentierten Lesarten der gespeicherten RIS-Normtexte.
- **`AustrianLawLean/Fragen/BestattungRest.lean` (alle sechs Theoreme, Z. 20–63):** Alle sechs Antworten (`frage_noe_fuenfter_tag`, `frage_noe_kuehlraum_fuenfter_tag`, `frage_sbg_50_stunden`, `frage_sbg_40_stunden_offen`, `frage_vbg_80_stunden_ohne_genehmigung`, `frage_vbg_80_stunden_klaerung_offen`) stimmen rechnerisch (1. bis 6. Dezember = 5 Tage; Montag 8 Uhr bis Mittwoch 10 Uhr = 50 Stunden) und im Ergebnis mit dem jeweiligen Lean-Theorem überein.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 4

## Erledigung

Keine Funde der Klasse 1 und 2. Klasse 3: `NOeBestG.Fristen.kuehlung_verlaengert_strikt` ergänzt (Kühlung verlängert strikt); `offen_nur_nach_zehn` über alle Wertungen und mit der Aussage „`ja` oder `nein`“ bewiesen, Befund neu formuliert; der Eintrag in `site/befunde.md` nennt die Grenzen „nach Ablauf von 48 und vor Ablauf von 96 Stunden“, die zehn Tage und die festgestellte Eignung im Kühlraum. Die Nicht-Monotonie in Niederösterreich ist als Folge der Zweiteilung von § 11 Abs 1 und 2 beschrieben, nicht als Befund über mehrere Gesetze. Klasse 4: Docstring-Unschärfen zur schwachen Monotonie bleiben bewusst (Vorarlberg hat den strikten Satz).
