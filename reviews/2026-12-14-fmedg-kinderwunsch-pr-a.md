# Semantische Prüfung: Fortpflanzungsmedizin und IVF-Fonds

Geprüfte Module:
- `AustrianLawLean/FMedG/Zulaessigkeit.lean`
- `AustrianLawLean/FMedG/Verfahren.lean`
- `AustrianLawLean/FMedG/Spende.lean`
- `AustrianLawLean/IVFFondsG/Anspruch.lean`
- `AustrianLawLean/Faelle/Kinderwunsch.lean`
- `AustrianLawLean/Fragen/Kinderwunsch.lean`

Prüfungsmaßstab: `SKILL.md` (Achse 1: Rechtstext & Judikatur ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz). Alle zitierten Normtexte wurden mit den Dateien in `sources/` abgeglichen.

## Gesamtbild der geprüften Schwerpunkte

- **Zahlen, Grenzen, Operatoren und beidseitige Absicherung:** Die gesetzlichen Schwellen (PID: `3 ≤`, Altersgrenzen: 45/40/50/18/30/14, Fristen: 14 Tage / 2 Jahre / 3 Monate / 10 Jahre, Versuche: `< 4` bzw. `≤ 4`, drei Paare: `≤ 3`, Barauslagen: `<`, 70-%-Anteil, 28 Tage für die 5. Woche nach Embryotransfer) sind richtungsrichtig formalisiert und jeweils beidseitig durch Randbeispiele abgesichert. Keine verdrehten Ungleichungen oder falschen Rundungsrichtungen.
- **Fassung nach VfGH G52/2024 (Fristsetzung 31. 3. 2027):** `abs1Gilt` (`Datum.le d ⟨2027, 3, 31⟩`) und der eigene Ausgang `Vorsorge.keineSchrankeIn2b` ab 1. 4. 2027 bilden die Aufhebung ehrlich ab, ohne ab 1. 4. 2027 unzulässig „erlaubt“ zu behaupten; die Übertragung des Verbots auf Samen/Gewebe ist als Lesart gekennzeichnet.
- **Ehe zweier Frauen:** In `FMedG/Zulaessigkeit.lean` ist die offene Auslegungsfrage für § 2 Abs 2 Z 3 sauber als eigene Wertung (`Lage.z3EntsprechendFuerEhe`, Default `.offen`) und für § 3 Abs 2 als `Fremdsamen.nichtGenannt` geführt; in `IVFFondsG/Anspruch.lean` sind die Analogien für § 4 Abs 4 Z 1 und Z 2 ausdrücklich ausgewiesen.
- **Rechtsprechungssätze:** OGH RS0106728, OGH RS0102743, VfGH G14/10, VfGH G16/2013, VfGH G52/2024 und VwGH Ro 2025/13/0034 sind wortlautgetreu wiedergegeben; Anwendungen, Lesarten und ausgewiesene Entfaltungen sind sauber getrennt.
- **Ehrliche Ergebnistypen:** Offene Wertungen werden in `pruefen`, `pid` und `vorsorge` über eigene `.offen`-Konstruktoren (samt Monotonie- und Exaktheitsbeweisen) abgebildet und nicht als „nein“ oder „zulässig“ ausgegeben.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `fremdsamen` gibt für eingetragene Partner verschiedenen Geschlechts bei fortpflanzungsfähigem Samen `nichtGenannt` statt `unzulaessig` aus
- **Datei:** `AustrianLawLean/FMedG/Zulaessigkeit.lean`, Zeilen 511–513 (`Fremdsamen.nichtGenannt`) und Zeilen 521–527 (`fremdsamen`)
- **Behauptung / Prosa:** `Fremdsamen.nichtGenannt` beschreibt: „Die Konstellation nennt der Wortlaut des § 3 Abs 2 nicht (zwei verheiratete Frauen; Frau und Mann in eingetragener Partnerschaft); ob die Ausnahme entsprechend gilt, entscheidet das Modell nicht.“
- **Tatsächliche Aussage im Lean-Code & Abgleich mit dem Rechtstext:** § 3 Abs 1 FMedG (`NOR40168491`) nennt „eingetragenen Partner“ ausdrücklich im Grundsatzverbot: „Für eine medizinisch unterstützte Fortpflanzung dürfen außer in den in Abs. 2 und 3 geregelten Fällen nur die Eizellen und der Samen der Ehegatten, **eingetragenen Partner** oder Lebensgefährten verwendet werden.“ § 3 Abs 2 erlaubt Fremdsamen bei Frau und Mann nur, wenn der Samen des Partners **nicht fortpflanzungsfähig** ist. Ist der Samen des eingetragenen Partners jedoch fortpflanzungsfähig (`samenPartnerFortpflanzungsfaehig := true`), ist Fremdsamen sowohl nach dem Wortlaut (§ 3 Abs 1) als auch bei entsprechender Anwendung (Analogie) des § 3 Abs 2 zwingend **unzulässig** — es gibt keine offene Auslegungsfrage. Dennoch fällt dieser Fall im `match` von `fremdsamen` in den Auffangzweig `| _, _ => .nichtGenannt`.
- **Gegenbeispiel:** `fremdsamen .eingetragenePartnerschaft .frauUndMann true` ergibt `.nichtGenannt` statt `.unzulaessig`. Nur für `samenPartnerFortpflanzungsfaehig = false` ist die Analogiefrage zu § 3 Abs 2 offen.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `## Befunde` schreibt `vorsorge_2026_ne_2027` den Fall bejahter Indikation zu, den der Satz nicht beweist
- **Datei:** `AustrianLawLean/FMedG/Spende.lean`, Zeilen 85–87 (`## Befunde`) und Zeilen 178–181 (`vorsorge_2026_ne_2027`)
- **Behauptung / Prosa:** „**Ein Tag Unterschied** (`vorsorge_2026_ne_2027`): Ohne medizinische Indikation ist die Entnahme am 31. 3. 2027 noch unzulässig, am 1. 4. 2027 begrenzt sie § 2b nicht mehr; bei bejahter Indikation ist sie an beiden Tagen ohne Schranke aus § 2b (vorher `zulaessig`, nachher `keineSchrankeIn2b`).“
- **Tatsächliche Aussage im Lean-Code:** `vorsorge_2026_ne_2027` beweist ausschließlich den Fall `ernsteGefahr := .nein`:
  `vorsorge { entnahme := ⟨2027, 3, 31⟩, ernsteGefahr := .nein } = .unzulaessig ∧ vorsorge { entnahme := ⟨2027, 4, 1⟩, ernsteGefahr := .nein } = .keineSchrankeIn2b`.
  Die Aussage „bei bejahter Indikation ist sie an beiden Tagen … (vorher `zulaessig`, nachher `keineSchrankeIn2b`)“ wird von `vorsorge_2026_ne_2027` nicht mitbewiesen (für den 31. 3. 2027 mit `ernsteGefahr := .ja` gibt es gar keinen Satz; `vorsorge_beispiele` prüft nur den 12. 12. 2026, `vorsorge_ab_april_2027` nur Tage ab 1. 4. 2027).

### 3.2 `zustimmungAktuell` prüft nur die Obergrenze und akzeptiert eine nach dem Einbringen erteilte Zustimmung
- **Datei:** `AustrianLawLean/FMedG/Verfahren.lean`, Zeilen 96–99 (`zustimmungAktuell`) und Zeilen 168–169 (`maengel`)
- **Behauptung / Prosa:** `zustimmungAktuell` modelliert § 8 Abs 5 FMedG (`NOR40204955`): „Die Zustimmung ist beim Einbringen nicht älter als zwei Jahre“. `## Nicht modelliert` (Zeile 64) klammert nur Uhrzeiten am selben Tag aus, nicht aber verkehrte Kalendertage.
- **Tatsächliche Aussage im Lean-Code:** `zustimmungAktuell (zustimmung einbringen : Datum) : Bool := Datum.le einbringen (Datum.plusJahre zustimmung 2)` prüft nicht `Datum.le zustimmung einbringen`. Eine erst *nach* dem Einbringen erteilte Zustimmung erfüllt `einbringen ≤ zustimmung + 2 Jahre` automatisch und löst in `maengel` keinen Mangel aus, obwohl § 8 Abs 1 und Abs 5 eine Zustimmung *zum Zeitpunkt des Einbringens* voraussetzen (anders als `beratungRechtzeitig` in Zeile 80, das über `toTag beratung + 14 ≤ toTag eingriff` die zeitliche Reihenfolge erzwingt).
- **Gegenbeispiel:** `zustimmungAktuell ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = true` (Zustimmung drei Monate nach dem Einbringen). *(Hinweis: Dieselbe implizite Vorbedingung `beginn ≤ stichtag` bzw. `ergebnis ≤ meldung` fehlt auch in `aufbewahrungZulaessig` in `FMedG/Spende.lean`, Z. 336, und `meldungRechtzeitig` in `IVFFondsG/Anspruch.lean`, Z. 439.)*

### 3.3 Die Paar-Voraussetzung des § 1a Abs 1 IVF-Fonds-Gesetz ist im Kopf zitiert, aber in `Antrag` und `pruefen` nicht modelliert und nicht als unmodelliert ausgewiesen
- **Datei:** `AustrianLawLean/IVFFondsG/Anspruch.lean`, Zeilen 15–16 (Zitat § 1a Abs 1), Zeilen 277–303 (`Antrag`), Zeilen 339–349 (`pruefen`), Zeilen 102–116 (`## Nicht modelliert`)
- **Behauptung / Prosa:** Der Dateikopf zitiert § 1a Abs 1 (`NOR40168411`: „Als Paar im Sinne dieses Bundesgesetzes sind zwei in Ehe, in eingetragener Partnerschaft oder in eheähnlicher Lebensgemeinschaft lebende Personen zu verstehen“) und `muster` (Z. 351) spricht von einer „Ehe aus Frau … und Mann“.
- **Tatsächliche Aussage im Lean-Code:** `Antrag` enthält kein Feld für die Beziehungsform (insbesondere weder Ehe/eingetragene Partnerschaft/eheähnliche Lebensgemeinschaft noch `keine`), und `pruefen` prüft § 1a Abs 1 nicht. `## Nicht modelliert` weist diese Auslassung bzw. Vorannahme nicht aus. Damit liefert `pruefen` auch für Personen ohne Ehe, eingetragene Partnerschaft oder eheähnliche Lebensgemeinschaft `.anspruch`, sobald die übrigen Felder erfüllt sind.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Docstring von `z3_nennt_ehe_nicht` verschweigt die Zusatzbedingung „bei verneinter Z 4“
- **Datei:** `AustrianLawLean/FMedG/Zulaessigkeit.lean`, Zeilen 282–285 und 290 (`z3_nennt_ehe_nicht`)
- **Behauptung / Prosa:** Der Docstring sagt: „das Ergebnis hängt an der offenen Frage, ob Z 3 entsprechend gilt: offen gelassen `offen`, bejaht `zulaessig`, verneint `keineIndikation`.“
- **Tatsächliche Aussage im Lean-Code:** In Zeile 290 muss für `.keineIndikation` zusätzlich `zweckZulaessigePid := .nein` gesetzt werden (`pruefen { zweiEhefrauen with z3EntsprechendFuerEhe := .nein, zweckZulaessigePid := .nein } = .keineIndikation`). Setzt man nur `z3EntsprechendFuerEhe := .nein`, liefert `pruefen` wegen des Defaults `zweckZulaessigePid := .offen` weiterhin `.offen`. In `## Befunde` (Zeile 89) ist der Zusatz „(bei verneinter Z 4)“ vorhanden, im Docstring von `z3_nennt_ehe_nicht` fehlt er.

### 4.2 Widersprüchliche Formulierung in `## Befunde` zu `verzicht_aendert_nichts`
- **Datei:** `AustrianLawLean/FMedG/Verfahren.lean`, Zeile 55 (`## Befunde`) gegen Zeile 162 (`maengel`) und Zeile 224 (`verzicht_aendert_nichts`)
- **Behauptung / Prosa:** `## Befunde` (Zeile 55) sagt: „Die Prüfung **liest** den Verzicht auf die Aufklärung, er ändert das Ergebnis nie (§ 7 Abs 1 letzter Satz).“
- **Tatsächliche Aussage im Lean-Code:** `maengel` greift auf das Feld `verzichtErklaert` überhaupt nicht zu — wie Zeile 162 („der Verzicht auf die Aufklärung wird nicht gelesen“) und Zeile 224 („`maengel` liest das Feld nicht“) zutreffend angeben.

### 4.3 14-Tage-Aufklärung der Eizellspenderin (§ 7 Abs 1 FMedG) nicht modelliert und nicht in `## Nicht modelliert` genannt
- **Datei:** `AustrianLawLean/FMedG/Verfahren.lean`, Zeilen 10–13 (Zitat § 7 Abs 1), Zeilen 58–65 (`## Nicht modelliert`), Zeilen 118–170 (`Ablauf`, `maengel`)
- **Behauptung / Prosa:** § 7 Abs 1 FMedG (`NOR40168494`, im Kopf zitiert) verpflichtet den Arzt zur Aufklärung spätestens 14 Tage vor der Behandlung auch gegenüber „einer dritten Person, der Eizellen entnommen werden“.
- **Tatsächliche Aussage im Lean-Code:** `Ablauf` bildet nur ein Datum `aerztlicheBeratung` (für das Paar) ab; die eigene Aufklärungsfrist gegenüber der Eizellspenderin wird in `maengel` auch bei `keimzellenDritter = true` nicht geprüft und ist unter `## Nicht modelliert` nicht erwähnt.

### 4.4 `Faelle/Kinderwunsch.lean`: `lena_tobias` beantwortet Zustimmungsform und Behandlungsort aus der Sachverhaltsfrage nicht mit
- **Datei:** `AustrianLawLean/Faelle/Kinderwunsch.lean`, Zeile 21 (`## Sachverhalt`) und Zeilen 76–82 (`lena_tobias`)
- **Behauptung / Prosa:** `## Sachverhalt` (Zeile 21) stellt für beide Paare die Frage: „Ist die Behandlung **jeweils** zulässig, welche Form braucht die Zustimmung, wo darf behandelt werden, und zahlt der IVF-Fonds?“
- **Tatsächliche Aussage im Lean-Code:** Während `mira_anna` (Zeilen 95–102) alle vier Teile beweist, beweist `lena_tobias` nur Zulässigkeit (`pruefen`) und IVF-Fonds (`IVFFondsG.Anspruch.pruefen`, `fondsanteil`, `versuchGedeckt`), nicht aber Zustimmungsform (`notariatsaktNoetig .ehe false = false`, `notarBeratungNoetig .ehe false = false`) und Behandlungsort (`ort .vereinigungAusserhalb .desPaares = .nurZugelasseneKrankenanstalt`). Da `## Was der Fall zeigt` diese Punkte für Lena und Tobias nicht behauptet, liegt nur eine kleinere Unschärfe vor.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Richtig, im Fall eines fortpflanzungsfähigen Samens: `fremdsamen` gibt für Frau und Mann in eingetragener Partnerschaft nun `unzulaessig` aus (auch eine entsprechende Anwendung des § 3 Abs 2 verlangt Unfruchtbarkeit); bei nicht fortpflanzungsfähigem Samen bleibt es `nichtGenannt` (Analogiefrage). Beispiel in `fremdsamen_beispiele`. |
| 3.1 | `## Befunde` in `FMedG/Spende.lean` nennt jetzt die Sätze, die den Fall bejahter Indikation tragen (`vorsorge_beispiele`, `vorsorge_ab_april_2027`). |
| 3.2 | Als Annahme unter `## Nicht modelliert` in `FMedG/Verfahren.lean` ausgewiesen (Reihenfolge der Tage ist Tatsache); Modell nicht geändert. |
| 3.3 | § 1a Abs 1 unter `## Nicht modelliert` in `IVFFondsG/Anspruch.lean` aufgenommen. |
| 4.1 | Docstring von `z3_nennt_ehe_nicht` nennt die Z 4 und den Umfang der Aussage zu Z 1. |
| 4.2 | Prosa berichtigt: die Prüfung liest den Verzicht nicht. |
| 4.3 | Aufklärung der Eizellspenderin unter `## Nicht modelliert` aufgenommen. |
| 4.4 | Bewusst nicht geändert: Der Fall zeigt für Lena und Tobias nur Zulässigkeit und Fonds; Form und Ort stehen im zweiten Paar. |
