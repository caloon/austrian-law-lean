# Semantische Prüfung: Alternative-Streitbeilegung-Gesetz (AStG)

Geprüfte Dateien:
- `AustrianLawLean/AStG/Anwendungsbereich.lean`
- `AustrianLawLean/AStG/Verfahren.lean`
- `AustrianLawLean/AStG/Informationspflicht.lean`
- `AustrianLawLean/Fragen/Streitbeilegung.lean`
- `AustrianLawLean/Faelle/Verbraucherschlichtung.lean`

Geprüfte Gesetzestexte (`sources/`): `NOR40173782` (§ 1 AStG), `NOR40173785` (§ 4 AStG), `NOR40173787` (§ 6 AStG), `NOR40202322` (§ 8 AStG), `NOR40173793` (§ 12 AStG), `NOR40173795` (§ 14 AStG), `NOR40173799` (§ 18 AStG), `NOR40173800` (§ 19 AStG), `NOR40173810` (§ 29 AStG), `NOR40202323` (§ 31 AStG), `NOR12018626` (§ 902 ABGB).

## Überblick der geprüften Schwerpunkte

- **Wortlautzitate:** Alle zitierten Gesetzesstellen in den Dateiköpfen stimmen mit den mitgelieferten Texten in `sources/` überein.
- **Leere oder nicht erfüllbare Voraussetzungen:** Keine gefunden; sämtliche Hypothesen in den Sätzen sind erfüllbar (und überwiegend durch Beispiele belegt).
- **Richtung der Ungleichungen & Monotonie:** Keine verdrehten Ungleichungen; `ablehnbar_mono_monate`, `einreichfrist_ein_jahr_nie_abgelehnt`, `pruefen_monoton_exakt`, `ergebnislage_monoton_exakt`, `hemmung_monoton` und `verstoss_monoton` weisen in die richtige Richtung.
- **Inklusive/exklusive Grenzen & beidseitige Absicherung:** Alle Fristen und Schwellen (90 Tage nach § 14 Abs 1, 12 Monate Mindestfrist und Jahresfrist nach § 6 Abs 6 Z 4, 21 Tage nach § 6 Abs 7, 3 Jahre + 3 Monate nach § 8 Abs 2, 750 Euro / 75.000 Cent nach § 29) sind korrekt abgegrenzt und beidseitig durch Beispiele abgesichert.
- **Ergebnistypen:** Ehrlich gestaltet (`voraussetzungFehlt`, `ausgenommen`, `verlaengerungOhneGrenze`, `nochNichtFaellig`, `offen`); „ausgenommen“ oder „nicht geregelt“ wird nirgends als „erlaubt“ ausgegeben.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 `ablehnbarWegenFrist` lässt Ablehnung bei unzulässiger Frist (< 12 Monate) zu
- **Datei / Ort:** `AustrianLawLean/AStG/Verfahren.lean`, Z. 206–210 (`ablehnbarWegenFrist`), sowie Z. 229–236 (`ablehnbar_mono_monate`)
- **Klasse:** 2
- **Behauptung im Docstring:** „Die Beschwerde darf wegen Versäumens der Einreichfrist abgelehnt werden, wenn sie nach dem Ende der Frist von `monate` Monaten ab dem Vorbringen beim Unternehmer eingereicht wird (Lesart der Rechnung: `Datum.plusMonate`). Dass die Verfahrensregeln die Ablehnung vorsehen, ist vorausgesetzt („kann vorgesehen werden“).“
- **Tatsächliche Aussage im Lean-Code:** `Datum.toTag (Datum.plusMonate vorgebracht monate) < Datum.toTag eingereicht` prüft `einreichfristZulaessig monate` (`12 ≤ monate`) nicht und weist eine zulässige Frist im Docstring auch nicht als Voraussetzung aus.
- **Widerspruch zum Rechtstext (§ 6 Abs 6 Z 4 AStG, `NOR40173787`):** Eine Ablehnung ist nur zulässig, wenn die in den Verfahrensregeln festgesetzte Frist „zumindest ein Jahr“ beträgt.
- **Gegenbeispiel:** `ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2027, 9, 1⟩ 6 = true`, obwohl `einreichfristZulaessig 6 = false`. Eine nach sieben Monaten eingereichte Beschwerde darf wegen einer unzulässigen Sechs-Monats-Frist gerade nicht abgelehnt werden.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `## Befunde` schreibt `ergebnislage_monoton_exakt` eine nicht bewiesene Offen-Charakterisierung zu (und `ohne_verlaengerung_nie_offen` eine stärkere Disjunktion)
- **Datei / Ort:** `AustrianLawLean/AStG/Verfahren.lean`, Z. 66–68 (`## Befunde`), Z. 158–162 (`ohne_verlaengerung_nie_offen`), Z. 166–198 (`ergebnislage_monoton_exakt`)
- **Klasse:** 3
- **Behauptung in `## Befunde`:** „Hat die AS-Stelle nicht verlängert, ist die Mitteilung rechtzeitig oder verspätet, unabhängig von der Wertung ‚hochkomplex‘; nur wer verlängert hat und dessen Streit ‚hochkomplex‘ offen ist, bekommt kein Ergebnis (`ergebnislage_monoton_exakt`).“
- **Tatsächliche Aussage im Lean-Code:**
  1. `ergebnislage_monoton_exakt` beweist `Monoton (fun w => ergebnislage eingang mitteilung v w) ∧ Exakt (fun w => ergebnislage eingang mitteilung v w)`. Es beweist **nicht**, unter welchen Bedingungen `ergebnislage ... = .offen` gilt (einen Satz `ergebnislage_offen_gdw` wie in `Anwendungsbereich.lean` oder `Informationspflicht.lean` enthält `Verfahren.lean` nicht). Zudem fehlt im Prosa-Satz die Voraussetzung, dass die 90-Tage-Frist bereits abgelaufen ist: Für `eingang = ⟨2027, 1, 4⟩`, `mitteilung = ⟨2027, 4, 4⟩`, `verlaengert = true`, `hochkomplex = .offen` ergibt `ergebnislage` `.rechtzeitig` (nicht `.offen`).
  2. `ohne_verlaengerung_nie_offen` beweist nur `ergebnislage eingang mitteilung false w = ergebnislage eingang mitteilung false .nein ∧ ergebnislage eingang mitteilung false w ≠ .offen`, aber nicht ausdrücklich `= .rechtzeitig ∨ = .verspaetet` (schließt `.verlaengerungOhneGrenze` im Satztyp nicht explizit aus).

---

## Klasse 4: Kleinere Unschärfen

### 4.1 `zustaendige_auffang_gdw` entfaltet nur die Definition, wird aber als Befund geführt
- **Datei / Ort:** `AustrianLawLean/AStG/Anwendungsbereich.lean`, Z. 62–63 (`## Befunde`), Z. 293–299 (`zustaendige_auffang_gdw`)
- **Klasse:** 4
- **Begründung:** `zustaendige_auffang_gdw` entfaltet lediglich das dreizeilige Pattern-Matching der Definition `zustaendige` (Beweis: `cases f` / `simp [zustaendige]`). Anders als `zustaendige_faelle` unmittelbar darunter ist der Satz im Docstring nicht als Definitionsentfaltung ausgewiesen und wird in `## Befunde` als eigener Befund („Auffangstelle ist exklusiv“) verkauft.

### 4.2 `hemmung_feststehend` entfaltet nur den `else`-Zweig von `hemmung`, wird aber als Befund geführt
- **Datei / Ort:** `AustrianLawLean/AStG/Verfahren.lean`, Z. 73–74 (`## Befunde`), Z. 308–311 (`hemmung_feststehend`)
- **Klasse:** 4
- **Begründung:** `hemmung` ist als `if beschwerdeEingebracht && zustaendigeStelle then gehoerigeFortsetzung else .nein` definiert; `hemmung_feststehend` entfaltet unmittelbar den `else`-Zweig (`rcases h with rfl | rfl <;> simp [hemmung]`). Der Satz ist im Docstring nicht als Definitionsentfaltung ausgewiesen (anders als `verbraucher_stets_frei` direkt darüber) und wird in `## Befunde` als Befund geführt.

### 4.3 `ergebnisfristEnde_toTag` ist ein einzeiliger Wrapper um die Definition, wird aber als Befund geführt
- **Datei / Ort:** `AustrianLawLean/AStG/Verfahren.lean`, Z. 63 (`## Befunde`), Z. 130–134 (`ergebnisfristEnde_toTag`)
- **Klasse:** 4
- **Begründung:** `ergebnisfristEnde_toTag` ist lediglich die direkte Anwendung von `Datum.toTag_plusTage eingang 90` auf die Definition `ergebnisfristEnde := Datum.plusTage eingang 90`, ist im Docstring nicht als Definitionsentfaltung ausgewiesen und wird in `## Befunde` als Befund („Neunzig Tage sind Tage“) präsentiert.

### 4.4 `verstoss_feststehend` ist eine unmittelbare Definitionsentfaltung, wird aber als Befund geführt
- **Datei / Ort:** `AustrianLawLean/AStG/Informationspflicht.lean`, Z. 45–46 (`## Befunde`), Z. 130–134 (`verstoss_feststehend`)
- **Klasse:** 4
- **Begründung:** `verstoss_feststehend` entfaltet unmittelbar den `match l.anwendung` in `verstossW` zusammen mit `und .nein _ = .nein` (`rcases h with h | ⟨g, h⟩ <;> simp [verstossW, h, und]`), ist im Docstring nicht als Definitionsentfaltung ausgewiesen und steht als erster Punkt in `## Befunde`.

### 4.5 `frage_teilnahme_pflicht` beweist für den Verbraucher nur einen Einzelwert statt „nie“
- **Datei / Ort:** `AustrianLawLean/Fragen/Streitbeilegung.lean`, Z. 31–35 (`frage_teilnahme_pflicht`)
- **Klasse:** 4
- **Begründung:** Die Antwort behauptet allgemein: „Der Verbraucher ist nie verpflichtet.“ Der Satz beweist für `.verbraucher` jedoch nur den Einzelwert `Verfahren.teilnahmeFrei .verbraucher true = true` (nicht `∀ a, Verfahren.teilnahmeFrei .verbraucher a = true`, obwohl `Verfahren.verbraucher_stets_frei` im Verfahrensmodul bereitsteht).

### 4.6 `frage_einreichfrist` beweist die Unzulässigkeit der Ablehnung nur für 12 Monate
- **Datei / Ort:** `AustrianLawLean/Fragen/Streitbeilegung.lean`, Z. 49–57 (`frage_einreichfrist`)
- **Klasse:** 4
- **Begründung:** Die Antwort stützt das „Nein“ allgemein darauf, dass jede zulässige Einreichfrist „zumindest“ ein Jahr betragen muss (§ 6 Abs 6 Z 4 AStG). Der Satz beweist `Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ 12 = false` jedoch nur für den Einzelwert `12`, nicht für alle zulässigen Fristen (`∀ m, Verfahren.einreichfristZulaessig m = true → …`, wie in `Verfahren.einreichfrist_ein_jahr_nie_abgelehnt`).

### 4.7 `fall_ergebnis` isoliert im Fall nicht, dass die fehlenden Website-/AGB-Angaben folgenlos sind
- **Datei / Ort:** `AustrianLawLean/Faelle/Verbraucherschlichtung.lean`, Z. 24–27 (`## Was der Fall zeigt`), Z. 48–59 (`fall_ergebnis`)
- **Klasse:** 4
- **Begründung:** `## Was der Fall zeigt` hebt hervor: „Ob seine Angaben in den Geschäftsbedingungen und auf der Website fehlerhaft waren, ist nicht Gegenstand, weil er nicht eingebunden ist“, und der Docstring von `fall_ergebnis` sagt, der Tatbestand sei „durch das fehlende Hinweisen erfüllt“. Da `haendler` zugleich `aufWebsite := false`, `inAgb := false`, `darstellungKlar := .offen` und `hinweisInForm := false`, `teilnahmeAngegeben := false` trägt, belegt `Informationspflicht.verstossW haendler = .ja` allein nicht die Trennung zwischen Abs 2 und Abs 3; dafür fehlt eine Gegenprobe wie `Informationspflicht.verstossW { haendler with hinweisInForm := true, teilnahmeAngegeben := true } = .nein`.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 7

## Erledigung

* **2.1 (Klasse 2, `ablehnbarWegenFrist`):** bestätigt und behoben wie im Bericht `2026-12-13-astg-streitbeilegung-pr.md` (dort Klasse 3 eingestuft):
  Prüfung von `einreichfristZulaessig` in der Definition, Hypothese in `ablehnbar_mono_monate`, Beispiel mit sechs Monaten.
* **3.1 (Klasse 3, Befund zu `ergebnislage_monoton_exakt`):** Der Befund sagt jetzt, was die Sätze beweisen: ohne Verlängerung nie offen
  und dasselbe wie bei „nein“; offen nur bei abgelaufener Frist, Verlängerung und offener Wertung; `ergebnislage_monoton_exakt` beweist
  Verfeinerung und Exaktheit.
* **4.1 bis 4.4:** Die vier Sätze sind im Docstring als Entfaltung der Definition ausgewiesen; sie bleiben als Befund, weil sie die
  Aussage für den Leser lesbar machen.
* **4.5, 4.6:** `frage_teilnahme_pflicht` und `frage_einreichfrist` beweisen jetzt die Allaussage (`verbraucher_stets_frei`,
  `einreichfrist_ein_jahr_nie_abgelehnt`).
* **4.7:** behoben in der Endprüfung: `fall_ergebnis` enthält die Gegenprobe (mit Hinweis und Angabe zur Teilnahme kein Verstoß, obwohl
  Website und Geschäftsbedingungen keine Stelle nennen).
