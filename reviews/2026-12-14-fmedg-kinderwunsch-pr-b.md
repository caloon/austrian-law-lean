# Semantische Prüfung der Lean-Aussagen: FMedG, IVFFondsG, Fall Kinderwunsch

Geprüfte Dateien:
* `AustrianLawLean/FMedG/Zulaessigkeit.lean`
* `AustrianLawLean/FMedG/Verfahren.lean`
* `AustrianLawLean/FMedG/Spende.lean`
* `AustrianLawLean/IVFFondsG/Anspruch.lean`
* `AustrianLawLean/Faelle/Kinderwunsch.lean`

## Überblick vorab

* **Leere Voraussetzungen (unerfüllbare Prämissen):** Keine gefunden. Alle Hypothesen in sämtlichen Sätzen der fünf Dateien sind erfüllbar.
* **Voreinstellungen `.ja`/`.nein`:** Keine gefunden. Alle `Wertung`-Felder in `Lage`, `PidLage` und `VorsorgeLage` tragen die Voreinstellung `:= .offen`.
* **Unerreichte Ausgänge in Beispielen:** Keine gefunden. Sämtliche Konstruktoren der Ergebnistypen (`Ergebnis`, `PidErgebnis`, `Fremdsamen`, `Ort`, `Mangel`, `Vorsorge`, `IVFFondsG.Anspruch.Ergebnis`/`Grund`) werden in den Beispielsätzen erreicht.
* **Verdrehte Ungleichungen oder falsche Rundungsrichtung (Klasse 1):** Keine gefunden.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Widerspruch zwischen `## Befunde` und `maengel` / `verzicht_aendert_nichts`
* **Datei / Stelle:** `AustrianLawLean/FMedG/Verfahren.lean`, `## Befunde` (Z. 55–56), `maengel` (Z. 161–162), `verzicht_aendert_nichts` (Z. 224–225)
* **Klasse:** 2
* **Behauptung in `## Befunde`:** „**Verzicht ohne Wirkung** (`verzicht_aendert_nichts`): Die Prüfung **liest** den Verzicht auf die Aufklärung, er ändert das Ergebnis nie (§ 7 Abs 1 letzter Satz).“
* **Tatsächlicher Lean-Code / Docstring:** `maengel` (Z. 161–162) dokumentiert „der Verzicht auf die Aufklärung **wird nicht gelesen**“ und `verzicht_aendert_nichts` (Z. 224–225) beweist `maengel { a with verzichtErklaert := v } = maengel a := rfl` mit dem Docstring „Ausgewiesen: `maengel` **liest das Feld nicht**.“
* **Warum:** Direkter sachlicher Widerspruch zwischen `## Befunde` („liest den Verzicht“) und Code bzw. Satz-Docstring („liest das Feld nicht“).

### 2.2 Stille Projektion einer `Wertung` auf `Bool` (`belastungAusgeschlossenFestgestellt`)
* **Datei / Stelle:** `AustrianLawLean/IVFFondsG/Anspruch.lean`, `belastungAusgeschlossenFestgestellt` (Z. 455–458) und `belastung_ausgeschlossen_wenn_unzulaessig` (Z. 460–469)
* **Klasse:** 2
* **Behauptung / Schnittstelle:** `belastungAusgeschlossenFestgestellt (imEinklangMitFMedG : Wertung) : Bool` bildet `.nein` auf `true` und sowohl `.ja` als auch `.offen` auf `false` ab. Der Satz `belastung_ausgeschlossen_wenn_unzulaessig` wertet zudem `belastungAusgeschlossenFestgestellt .offen = false ∧ belastungAusgeschlossenFestgestellt .ja = false` aus.
* **Warum:** Verstoß gegen AGENTS.md 3.2 und den Grundsatz ehrlicher Ergebnistypen (`SKILL.md`, Achse 1 Nr. 4): Eine dreiwertige `Wertung` wird auf `Bool` projiziert, sodass der offene Fall (`.offen`) und der entschiedene Gegenfall (`.ja`) im Rückgabetyp ununterscheidbar auf `false` zusammenfallen (statt eines eigenen Offen-Ausgangs oder `Option`). Auch der Satzname `belastung_ausgeschlossen_wenn_unzulaessig` legt eine Implikation nahe, während der Satz nur unverbundene Einzelauswertungen nebeneinanderstellt (letzteres ist immerhin im Docstring Z. 463–464 ausgewiesen).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `z3_nennt_ehe_nicht`: fehlende Zusatzbedingung für `keineIndikation` und fehlende Z 2
* **Datei / Stelle:** `AustrianLawLean/FMedG/Zulaessigkeit.lean`, `z3_nennt_ehe_nicht` (Z. 282–293)
* **Klasse:** 3
* **Behauptung im Docstring:** „offen gelassen `offen`, bejaht `zulaessig`, verneint `keineIndikation`. Die Wertungen der **Z 1 und Z 2** spielen keine Rolle (VfGH G14/10).“
* **Tatsächliche Lean-Aussage:**
  1. Für den verneinten Fall (Z. 290) muss zusätzlich `zweckZulaessigePid := .nein` gesetzt werden (`pruefen { zweiEhefrauen with z3EntsprechendFuerEhe := .nein, zweckZulaessigePid := .nein } = .keineIndikation`). **Gegenbeispiel:** Ohne diese im Docstring unerwähnte Zusatzbedingung ergibt `pruefen { zweiEhefrauen with z3EntsprechendFuerEhe := .nein }` den Ausgang `.offen`, nicht `.keineIndikation` (in `## Befunde` Z. 89 ist „(bei verneinter Z 4)“ genannt, im Docstring fehlt es).
  2. Für „Die Wertungen der Z 1 und Z 2 spielen keine Rolle“ prüft der Satz in Z. 291 nur ein einzelnes Beispiel für **Z 1** (`andereBehandlungenErfolglos := .ja`). **Z 2** (`infektionsgefahr`) wird im gesamten Satz gar nicht geprüft, und eine All-Aussage über Z 1 und Z 2 fehlt.

### 3.2 `vorsorge_2026_ne_2027`: `## Befunde` behauptet nicht mitbewiesenen Fall bejahter Indikation
* **Datei / Stelle:** `AustrianLawLean/FMedG/Spende.lean`, `## Befunde` (Z. 85–87) und `vorsorge_2026_ne_2027` (Z. 177–181)
* **Klasse:** 3
* **Behauptung in `## Befunde`:** „Ohne medizinische Indikation ist die Entnahme am 31. 3. 2027 noch unzulässig, am 1. 4. 2027 begrenzt sie § 2b nicht mehr; **bei bejahter Indikation ist sie an beiden Tagen ohne Schranke aus § 2b (vorher `zulaessig`, nachher `keineSchrankeIn2b`).**“
* **Tatsächliche Lean-Aussage:** `vorsorge_2026_ne_2027` beweist ausschließlich den Fall `ernsteGefahr := .nein` am 31. 3. 2027 und 1. 4. 2027. Der zweite Teil der Befund-Aussage (`ernsteGefahr := .ja` an beiden Stichtagen) ist weder in `vorsorge_2026_ne_2027` noch an diesen Tagen in `vorsorge_beispiele` (dort nur `12. 12. 2026`) bewiesen.

### 3.3 `pid_drei_uebertragungen_grenze` / `pid_drei_fehlgeburten_grenze`: überzogene All-Behauptung in `## Befunde`
* **Datei / Stelle:** `AustrianLawLean/FMedG/Zulaessigkeit.lean`, `## Befunde` (Z. 100–102), `pid_drei_uebertragungen_grenze` (Z. 423–428), `pid_drei_fehlgeburten_grenze` (Z. 431–436)
* **Klasse:** 3
* **Behauptung in `## Befunde`:** „**Für jede Lage gilt:** Unter drei Übertragungen und drei Fehl- oder Totgeburten trägt nur die Z 3 die Präimplantationsdiagnostik; **an der Grenze reichen drei, zwei nicht (wenn die Wertung bejaht ist).**“
* **Tatsächliche Lean-Aussage:** Die beiden Grenzsätze sind nur konkrete Einzelbeispiele (`decide`), keine All-Sätze über jede Lage. Außerdem unterschlägt „zwei nicht (wenn die Wertung bejaht ist)“ die nötigen Zusatzbedingungen (`ernsteGefahr = .nein` und `< 3` bei der jeweils anderen Zählung). **Gegenbeispiel:** `{ uebertragungenOhneSchwangerschaft := 2, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja, ernsteGefahr := .ja }` liefert `.zulaessig` (und mit `ernsteGefahr := .offen` liefert es `.offen`, nicht `.unzulaessig`).

### 3.4 `zwei_frauen_notariatsakt`: Hart eingesetztes `keimzellenDritter := true` in `## Befunde` als Befund verkauft
* **Datei / Stelle:** `AustrianLawLean/FMedG/Verfahren.lean`, `## Befunde` (Z. 43–44) und `zwei_frauen_notariatsakt` (Z. 188–195)
* **Klasse:** 3
* **Behauptung in `## Befunde`:** „**Zwei Frauen brauchen stets den Notariatsakt** (`zwei_frauen_notariatsakt`): Weil zwei Frauen den Samen einer dritten Person verwenden müssen, verlangt § 8 Abs 1 Satz 2 bei ihnen **immer** den Notariatsakt, auch in eingetragener Partnerschaft.“
* **Tatsächliche Lean-Aussage:** Im Satz wird `keimzellenDritter` als Konstante `true` eingesetzt (`notariatsaktNoetig b true = true ∧ notarBeratungNoetig b true = true`). Mit `true` gilt `notariatsaktNoetig b true = true` nach Definition für **jedes** `b : Beziehung` (auch `.keine` und `.ehe`), ganz unabhängig von der Prämisse `h : fremdsamen b .zweiFrauen s = .zulaessig`. Zugleich schließt `h` zwei verheiratete Frauen aus (dort liefert `fremdsamen` `.nichtGenannt`), sodass „bei ihnen immer“ über `h` gar nicht abgedeckt ist. Während der Docstring (Z. 190–191) dies als „Teilweise ausgewiesen“ kenntlich macht, verkauft `## Befunde` den Satz ohne diese Einschränkung als Befund.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `insemination_nie_gefoerdert`: Definitionsentfaltung als Befund ohne „Ausgewiesen“-Vermerk
* **Datei / Stelle:** `AustrianLawLean/IVFFondsG/Anspruch.lean`, `insemination_nie_gefoerdert` (Z. 133–135) und `## Befunde` (Z. 82–83)
* **Klasse:** 4
* **Warum:** `istIvf` ist in Z. 129–131 als `| .samenEinbringen => false | _ => true` definiert; `insemination_nie_gefoerdert` (`istIvf m = false ↔ m = .samenEinbringen`) entfaltet lediglich diese Definition. Weder im Docstring noch in `## Befunde` ist der Satz als „Ausgewiesen“ markiert (`SKILL.md`, Achse 1 Nr. 6).

### 4.2 Weitere nicht als „Ausgewiesen“ markierte Definitionsentfaltungen
* **Datei / Stelle:**
  * `AustrianLawLean/FMedG/Zulaessigkeit.lean`: `zwei_frauen_fremdsamen` (Z. 546–550, `rcases hb with rfl | rfl <;> rfl`), `eizellen_dritter_ab_45_nie` (Z. 568–572, `simp [eizellenDritterZulaessig, h]`, direkt unter dem ausgewiesenen `eizellen_dritter_nur_ohne_eigene`)
  * `AustrianLawLean/FMedG/Verfahren.lean`: `widerruf_stets_mangel` (Z. 227–230, `simp [maengel, h]`)
* **Klasse:** 4
* **Warum:** Alle drei Sätze entfalten unmittelbar eine einzelne Fallunterscheidung der zugrunde liegenden Definition, tragen im Gegensatz zu den übrigen vergleichbaren Sätzen im selben Modul aber keinen „Ausgewiesen“-Vermerk im Docstring.

### 4.3 Irreführender Satzname `vorsorge_2026_ne_2027`
* **Datei / Stelle:** `AustrianLawLean/FMedG/Spende.lean`, `vorsorge_2026_ne_2027` (Z. 178)
* **Klasse:** 4
* **Warum:** Der Name suggeriert einen Unterschied zwischen den Jahren 2026 und 2027; tatsächlich vergleicht der Satz `⟨2027, 3, 31⟩` und `⟨2027, 4, 1⟩` (beide im Jahr 2027).

### 4.4 Ungenaue Bezeichner-Zuordnungen in `## Befunde`
* **Datei / Stelle:**
  * `AustrianLawLean/FMedG/Zulaessigkeit.lean`, `## Befunde` (Z. 96–97): Für „Fehlt die Beziehung oder besteht sie nicht mehr (RS0106728)“ ist nur `nach_tod_oder_trennung_unzulaessig` (`beziehungAufrecht = false`) genannt; für „Fehlt die Beziehung“ fehlt der Verweis auf `ohne_beziehung_unzulaessig` (`beziehung = .keine`, Z. 250).
  * `AustrianLawLean/IVFFondsG/Anspruch.lean`, `## Befunde` (Z. 86): „der fünfte ist **nie** gedeckt (`fuenfter_versuch_grenze`)“ — der Satz `fuenfter_versuch_grenze` (Z. 238–240) prüft nur das Einzelbeispiel `[erfolglos, erfolglos, erfolglos, erfolglos]`, keine allgemeine Aussage über alle Folgen.
* **Klasse:** 4
* **Warum:** Leichte Unschärfe zwischen dem genannten Bezeichner in `## Befunde` und dem Umfang des dahinterstehenden Satzes.

### 4.5 Fallfrage in `Faelle/Kinderwunsch.lean` für `lena_tobias` nur teilweise geprüft
* **Datei / Stelle:** `AustrianLawLean/Faelle/Kinderwunsch.lean`, Fallfrage (Z. 21) und `lena_tobias` (Z. 76–82)
* **Klasse:** 4
* **Warum:** Die Fallfrage fragt: „Ist die Behandlung **jeweils** zulässig, welche Form braucht die Zustimmung, wo darf behandelt werden, und zahlt der IVF-Fonds?“ Während `mira_anna` alle vier Punkte prüft, lässt `lena_tobias` Form (`notariatsaktNoetig`, `notarBeratungNoetig`) und Ort (`ort .vereinigungAusserhalb .desPaares`) ungeprüft.

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Prosa berichtigt: `## Befunde` sagt, die Prüfung liest den Verzicht nicht. |
| 2.2 | Kein Fehler: Die Funktion heißt `belastungAusgeschlossenFestgestellt`; AGENTS.md 3.2 nimmt Funktionen mit `…Festgestellt` ausdrücklich aus, ihr `false` bedeutet „nicht festgestellt“ (so im Docstring). Keine Änderung. |
| 3.1 | Docstring von `z3_nennt_ehe_nicht` nennt die Zusatzbedingung der Z 4 und stellt klar, dass nur für Z 1 ein Beispiel besteht. |
| 3.2 | `## Befunde` in `FMedG/Spende.lean` nennt jetzt die tragenden Sätze für bejahte Indikation. |
| 3.3 | `## Befunde` in `FMedG/Zulaessigkeit.lean`: „Für jede Lage“ entfernt, Grenzen als Beispiele gekennzeichnet. |
| 3.4 | `## Befunde` in `FMedG/Verfahren.lean` nennt, dass der Satz `keimzellenDritter` als wahr einsetzt und verheiratete Frauen nicht deckt. |
| 4.1, 4.2 | Bewusst nicht geändert: Entfaltungen von Definitionen, im Docstring nur dort als „Ausgewiesen“ vermerkt, wo sie als Befund auftreten; keine Aussage in `## Befunde` stützt sich darauf. |
| 4.3 | Name beibehalten (steht in `stand.json`, Fragen und Seiten). |
| 4.4 | Zweiter Teil: `## Befunde` in `IVFFondsG/Anspruch.lean` nennt für „höchstens vier“ den allgemeinen Satz, das Beispiel nur als Beispiel. Erster Teil (`ohne_beziehung_unzulaessig`) nicht geändert. |
| 4.5 | Wie Review a, 4.4. |
