# Semantische Prüfung: HbG, HeimarbG und BSchEG (Fragen, Fälle und Modulstellen)

Gegenprüfung der im Auftrag benannten Stellen gegen die zitierten Gesetzestexte (`NOR40124809`, `NOR40157318`, `NOR12096153`, `NOR12096156`, `NOR12096162`, `NOR12094748`, `NOR12094749`, `NOR40108516`, `NOR40108518`, `NOR12094758`, `NOR40009485`, `NOR40181304`, `NOR12094767`, `NOR40279685`, `NOR40163642`) und gegen die verwendeten Lean-Definitionen nach dem Maßstab von `SKILL.md`.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/BSchEG/Anspruch.lean` — `anspruchW_feiertag_nein` (Z. 551–553)
* **Behauptung im Docstring (Z. 551):** „Feststehend schlägt offen: Am Feiertag **und ohne Lohnausfall** ist die Antwort ‚nein‘, auch bei offenen Wertungen.“
* **Tatsächliche Aussage im Lean-Code (Z. 552–553):** `anspruchW { musterAnspruch with tag := ⟨2026, 12, 8⟩, schlechtwetter := .offen, ausnahme := .offen } = .nein`.
* **Begründung:** In `musterAnspruch` (Z. 513) gilt `lohnausfall := true`. Der Satz `anspruchW_feiertag_nein` beweist daher nur den Feiertagsfall, nicht aber den Fall „ohne Lohnausfall“. Dieser steht erst im separaten nachfolgenden Satz `anspruchW_keinLohnausfall_nein` (Z. 556–558). Der Docstring von `anspruchW_feiertag_nein` behauptet damit zwei Sachverhalte, von denen der Satz nur einen beweist.

### 2. `AustrianLawLean/Fragen/Schlechtwetter.lean` — `frage_acht_stunden` (Z. 16–22)
* **Behauptung in der Antwort (Z. 17):** „Ja. Die Schlechtwetterentschädigung beträgt 60 vH des Lohns, der ohne Ausfall gebührt hätte (§ 6 Abs 1 BSchEG), bei 20 Euro und acht Stunden also 96 Euro. Annahmen: Das Schlechtwetter ist nach § 3 festgestellt, ich bin kein Angestellter und nicht sonst ausgenommen (§ 2), der Ausfall ist mit Lohnausfall verbunden, und ich habe keine zumutbare andere Arbeit verweigert.“
* **Tatsächliche Aussage im Lean-Code (Z. 18–22):** `pruefe` setzt zusätzlich `geltung := geltung .dachdecker false false` (keine Metalltechnik-Gewerbeberechtigung, § 1 Abs 6) und `anwesenheitAngeordnetMin := none` (keine rechtmäßige Anwesenheitsanordnung verweigert, § 5 Abs 2 Satz 3). Für den Betrag rechnet der Satz nur `entschaedigung 2000 16 = 960000` ohne `kappung` und ohne weitere einrechenbare Zulagen (§ 6 Abs 1 Satz 2).
* **Begründung und Gegenbeispiel:** Für das konkrete „Ja … 96 Euro“ fehlt in den aufgezählten Annahmen vor allem, dass das jährliche Höchstausmaß von 320 Stunden im Schlechtwetterjahr (§ 4 Abs 3 BSchEG, `BSchEG.Hoehe.kappung`) auf einer Inlandsbaustelle noch nicht ausgeschöpft ist. Gegenbeispiel: Sind bereits 639 Halbstunden (319,5 Stunden) verbraucht, liefert `kappung true 639 16 = 1`, sodass trotz `pruefe … = .anspruch` nur 6 Euro (`entschaedigung 2000 1 = 60000`) statt 96 Euro gebühren. Ebenso fehlt in den Annahmen, dass kein Verbleib nach § 5 Abs 2 Satz 3 rechtmäßig angeordnet und verweigert wurde.

### 3. `AustrianLawLean/Faelle/Schlechtwetter.lean` — Sachverhalt, `## Was der Fall zeigt` und `selmaLage` (Z. 13–14, 25–26, 63–73)
* **Behauptung im Kopf (Z. 13–14, 25–26):** Der Sachverhalt schildert für Donnerstag, den 10. Dezember 2026: „ordnet der Chef an, dass Selma vier Stunden auf der Baustelle auf das Ende des Regens wartet; sie geht heim.“ Unter `## Was der Fall zeigt` heißt es dazu: „Die Anordnung von vier Stunden ist nicht rechtmäßig; Selma behält den Anspruch, obwohl sie geht. **Bei drei Stunden wäre der Anspruch verloren.**“
* **Tatsächliche Aussage im Lean-Code (`selmaLage`, Z. 72; `selma_anordnung`, Z. 88–90):** `selmaLage` setzt still `unterkunftVorhanden := true` (sowie `lohnausfall := true` und `andereArbeitVerweigert := false`).
* **Begründung und Gegenbeispiel:** Nach § 5 Abs 2 Satz 3 BSchEG (`NOR40163642`) darf die Anwesenheit nur „für nicht länger als drei Stunden im Tag **und nur dann angeordnet werden, wenn entsprechende Unterkünfte zur Verfügung stehen**“. Weder der Sachverhalt noch `## Was der Fall zeigt` erwähnen eine (entsprechende) Unterkunft auf der Baustelle. Gegenbeispiel: Bei `unterkunftVorhanden := false` liefert `pruefe { selmaLage ⟨2026, 12, 10⟩ (some 180) with unterkunftVorhanden := false } = .anspruch` — bei drei Stunden wäre der Anspruch ohne entsprechende Unterkunft also **nicht** verloren. (Daneben nennt `## Nicht modelliert` Z. 39 nur die Schlechtwetter-Wertung für den 9. Dezember, nicht auch für den 10. Dezember.)

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/Fragen/Hausbesorger.lean` — Dateikopf (Z. 9–11)
* **Behauptung im Dateikopf (Z. 9–11):** „Das Gesetz gilt nur für Dienstverträge, die vor dem 1. Juli 2000 geschlossen wurden (§ 31 Abs 5); wer 2026 noch darunter fällt, ist also seit mindestens 26 Jahren im Dienst. Die Fragen gehen von solchen Altverträgen aus und rechnen mit dem Stand 2026.“
* **Begründung und Gegenbeispiel:** Nach § 31 Abs 5 HbG (`NOR40124809`) gilt das Gesetz für Dienstverhältnisse, die bis einschließlich 30. Juni 2000 abgeschlossen wurden (wie `frage_stichtag` Z. 23–25 selbst zeigt). Im ersten Halbjahr 2026 (1. Jänner bis 29. Juni 2026) hat ein am 30. Juni 2000 geschlossener Vertrag erst **25** vollendete Dienstjahre, nicht mindestens 26; erst ab dem 30. Juni / 1. Juli 2026 (und damit zum Stand der Module, 13. Dezember 2026) sind es 26 vollendete Jahre (sofern der Dienst bei Vertragsschluss begann und ununterbrochen dauerte). Die in den einzelnen Fragen gewählten Vertragsjahre (1985, 1990, 1992, 1995, 1998) passen hingegen alle zu § 31 Abs 5 HbG und ergeben 2026 durchwegs 28 bis 41 Jahre.

### 2. `AustrianLawLean/Fragen/Hausbesorger.lean` — `frage_tod` (Z. 71–76)
* **Behauptung in Frage und Antwort (Z. 71–74):** Die Frage lautet: „Mein Vater war seit 1985 Hausbesorger in unserem Haus und ist 2026 gestorben. Dürfen wir länger als einen Monat in der Dienstwohnung bleiben?“ Die Antwort lautet: „Ja, drei Monate, weil das Dienstverhältnis **mehr als zehn Jahre ohne Unterbrechung** gedauert hat; verrichten wir die Hausbesorgerdienste weiter, fünf Monate (§ 24 Abs 2 und 3 HbG)…“
* **Tatsächliche Rechtslage und Lean-Code:**
  1. § 24 Abs 2 Satz 2 HbG (`NOR12096162`) erhöht die Räumungsfrist „auf drei Monate, wenn es **zehn Jahre** gedauert hat“ — nicht erst bei *mehr* als zehn Jahren. Entsprechend prüft `raeumungsfristTodMonate` (`HbG/Beendigung.lean` Z. 463) `10 ≤ dienstjahre`, sodass bereits genau 10 Jahre genügen (`tod_grenzen`: `raeumungsfristTodMonate 10 false = 3`). Zwar sind 41 Jahre faktisch mehr als zehn Jahre, die Formulierung in der Antwort verschiebt aber sprachlich die gesetzliche Schwelle.
  2. Anders als in `frage_krankenstand` (Z. 31: „seither ununterbrochen“) enthält die Frage in `frage_tod` nicht die Angabe „ohne Unterbrechung“; die Antwort unterstellt dies stillschweigend, ohne es als Annahme auszuweisen.

### 3. `AustrianLawLean/Fragen/Schlechtwetter.lean` — `frage_anwesenheit` (Z. 45–55)
* **Behauptung in der Antwort (Z. 46):** „Annahmen: Dachdeckerbetrieb, ein Werktag (10. Dezember 2026), Schlechtwetter festgestellt, keine Ausnahme nach § 2, Lohnausfall, eine Unterkunft ist vorhanden.“
* **Tatsächliche Aussage im Lean-Code (Z. 49–55):** `pruefe` setzt zudem `andereArbeitVerweigert := false` (und `metalltechnikBerechtigung := false`).
* **Begründung:** In der Annahmenliste fehlt — anders als in `frage_acht_stunden` (Z. 17) — die Annahme, dass keine andere zumutbare Arbeit verweigert wurde (§ 5 Abs 2 Satz 1 BSchEG). Bei `andereArbeitVerweigert := true, andereArbeitZumutbar := .ja` entfiele der Anspruch auch bei 240 Minuten Anordnung (`.keinAnspruch .andereArbeitVerweigert`). Außerdem spricht der Text nur von „vorhandenen Unterkünften“ bzw. „eine Unterkunft ist vorhanden“, während § 5 Abs 2 Satz 3 BSchEG „**entsprechende** Unterkünfte“ verlangt (in `BSchEG/Anspruch.lean` unter `## Nicht modelliert` ausgewiesen, in der Frage aber verkürzt).

---

## Geprüfte Stellen ohne Befund

* **`AustrianLawLean/Fragen/Hausbesorger.lean`:** `frage_krankenstand` (1990 → 36 Jahre, ununterbrochen genannt, § 14 Abs 1 Satz 2 und Abs 4 HbG, `unfall_laenger_gdw` stimmt), `frage_urlaub` (1998 → 28 Jahre, 42 vs. 35 Kalendertage, § 15 Abs 1 HbG, Annahme zu Vordienstzeiten genannt), `frage_kuendigungsfrist` (1995 → 31 Jahre, drei Monate vs. ein Monat, § 18 Abs 3–5 HbG), `frage_ersatzwohnung` (1992, § 18 Abs 6–7 HbG, alle drei Fälle im Satz bewiesen).
* **`AustrianLawLean/Fragen/Heimarbeit.lean`:** `frage_feiertagsentgelt` (§ 18 Abs 2–3 HeimarbG, 4 vH = 200 €, 4 1/3 vH abgerundet = 216,66 €, Annahme zu Urlaubs-/Krankenentgelt genannt), `frage_urlaub_verjaehrung` (§ 21 Abs 5 HeimarbG, Annahme 4 des Moduls, 31. 12. 2028 nicht verjährt / 1. 1. 2029 verjährt), `frage_pflegefall` (§ 26 Abs 1 HeimarbG, 6 von 8 Tagen, Krankenversicherung, Annahmen zu § 122 ASVG und Erstbezug im Kalenderjahr genannt).
* **`AustrianLawLean/Fragen/Schlechtwetter.lean`:** `frage_feiertag` (Dienstag, 8. Dezember 2026, Mariä Empfängnis nach § 7 Abs 2 ARG, § 5 Abs 4 BSchEG, `schlechtwetter := .offen`). Alle Wochentage im Dezember 2026 (Dienstag 8. 12., Mittwoch 9. 12., Donnerstag 10. 12.) sind kalendarisch korrekt.
* **`AustrianLawLean/HbG/Beendigung.lean`:** `grund_ersatzwohnung_ohne_einfluss` (Z. 344–350) — der Docstring gibt exakt wieder, was der Satz beweist (einschließlich Ausweisung als Entfaltung eines Zweigs und Übereinstimmung mit `## Befunde`, Z. 102–104).
* **`AustrianLawLean/BSchEG/Anspruch.lean`:** `musterAnspruch` (Dienstag, 15. 12. 2026, nach Inkrafttreten von § 4 am 1. 11. 2026), `feiertag_grenze` (8. 12. vs. 9. 12. 2026), das Feld `Lage.unterkunftVorhanden` (Z. 326–328) und der neue Punkt unter `## Nicht modelliert` (Z. 119–120) sind ehrlich und decken sich mit § 5 Abs 2 Satz 3 und Abs 4 BSchEG.
* **`AustrianLawLean/Faelle/Heimarbeit.lean`:** Kopf, Sachverhalt (inkl. Sonntag, 27. Dezember 2026), Zahlen, Normzitate und Sätze stimmen überein.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 3

---

## Erledigung

* **Klasse 3, Nr. 1 (`anspruchW_feiertag_nein`):** richtig. Der Docstring nennt nur noch den Feiertag und verweist für den fehlenden Lohnausfall auf `anspruchW_keinLohnausfall_nein`.
* **Klasse 3, Nr. 2 (`frage_acht_stunden`):** richtig. Die Antwort nennt jetzt auch Inlandsbaustelle, keine missachtete Anordnung zu bleiben und dass im Schlechtwetterjahr noch keine Stunden entschädigt sind; der Satz rechnet den Betrag über `kappung true 0 16`.
* **Klasse 3, Nr. 3 (Fall Schlechtwetter):** richtig. Der Sachverhalt nennt jetzt die Unterkunft (Aufenthaltscontainer), „Was der Fall zeigt“ begründet den Verlust bei drei Stunden damit, und `## Nicht modelliert` nennt die Wertung „entsprechend“ und das Schlechtwetter am 10. Dezember.
* **Klasse 4, Nr. 1 (Dateikopf Hausbesorger):** richtig. „im Dezember 2026“ statt „2026“.
* **Klasse 4, Nr. 2 (`frage_tod`):** richtig. Die Frage nennt „ohne Unterbrechung“, die Antwort die Schwelle von zehn Jahren wie § 24 Abs 2.
* **Klasse 4, Nr. 3 (`frage_anwesenheit`):** richtig. Die Annahmen nennen jetzt die nicht verweigerte andere Arbeit und eine „entsprechende“ Unterkunft (als Annahme, nicht gewertet).
