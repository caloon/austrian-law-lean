# Semantische Prüfung: Vier neue Allaussagen-Module (`EStG`, `LMSVG`, `ForstG`, `MSchG`)

Geprüfte Dateien:
* `AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean` und `AustrianLawLean/Fragen/Absetzbetraege.lean` (gegen `NOR40279893`, `NOR40280617`)
* `AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean` und `AustrianLawLean/Fragen/Lebensmittel.lean` (Zeilen 68–88)
* `AustrianLawLean/ForstG/WaldAllaussagen.lean` und `AustrianLawLean/Fragen/WaldBegriff.lean` (gegen `NOR40256546`, `NOR40054054`)
* `AustrianLawLean/MSchG/SchutzfristenAllgemein.lean` und `AustrianLawLean/Fragen/Mutterschutz.lean` (Zeilen 83–97, gegen `NOR40178133`, `NOR12018626`)
* Zugehörige Einträge in `site/befunde.md` (Zeilen 331–334) und `site/module.md`

## Gesamtbild

Alle Ungleichungs- und Rundungsrichtungen in den vier neuen Modulen sind mathematisch korrekt (`einschleifen_nie_ueber_einkommenszuwachs`, `vab_nie_mehr_verlust_als_mehreinkommen`, `pab_nie_mehr_verlust_als_mehreinkommen`, `runde_grenzen`, `schwelle_prozent`, `rundung_fassungen_hoechstens_fuenf_cent`, `valorisiert_nie_niedriger`, `ausnahmeLitA_mono`, `ausnahmeKurzumtrieb_mono`, `naturverjuengung_mono`, `hochlage_nie_frueher`, `modul_gleich_tag`, `schutz_endet_endgueltig`). Leere Voraussetzungen wurden nicht festgestellt. In der Prosa (Docstrings, `## Befunde`, `Fragen/` und `site/befunde.md`) bestehen jedoch zwei direkte sachliche Widersprüche (Klasse 2), drei überzogene bzw. unvollständig gedeckte Behauptungen (Klasse 3) und sechs kleinere Unschärfen (Klasse 4).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

1. **`site/befunde.md`, Zeile 331 (Eintrag zu `AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean`, `kindermehrbetrag_schranken`) — Fehlender Zusatz „je Kind“ bei der Nullgrenze des Kindermehrbetrags**
   * **Behauptung in der Prosa:** „Tarifsteuer plus Kindermehrbetrag ergeben bei bestehendem Anspruch, mindestens einem Kind und Tarifsteuer unter 700 Euro je Kind genau 700 Euro je Kind, ab 700 Euro Tarifsteuer ist er null (§ 33 Abs 5, 6, 7 EStG).“
   * **Tatsächliche Aussage im Lean-Code und Gesetz:** `kindermehrbetrag_schranken` (`AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean`, Zeilen 273–277) beweist `70000 * kinder ≤ t → kindermehrbetragCent ber kinder t = 0`, also Null erst ab 700 Euro **je Kind** Tarifsteuer (entsprechend § 33 Abs 7 Satz 3 EStG, `NOR40279893`: „Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den Betrag von 700 Euro.“). Im Modul selbst (Zeile 25) steht korrekt „ab 700 Euro je Kind Tarifsteuer“, in `site/befunde.md` fehlt „je Kind“.
   * **Gegenbeispiel:** Bei 2 Kindern und 700 Euro Tarifsteuer (`t = 70000`) beträgt der Kindermehrbetrag nicht 0 Euro, sondern 700 Euro (`kindermehrbetragCent true 2 70000 = 70000`); erst ab 1 400 Euro Tarifsteuer ist er null.

2. **`AustrianLawLean/MSchG/SchutzfristenAllgemein.lean`, Zeilen 227–234 (`schutzende_mono`) — „nicht kürzer geschützt“ (Dauer) statt „endet nicht früher“ (Enddatum)**
   * **Behauptung im Docstring:** „**Wer später entbindet, ist nicht kürzer geschützt:** Liegt die Entbindung `b` nicht nach `b'`, so ist jeder Tag, an dem die Entbindung `b` geschützt ist, auch für `b'` geschützt […]“
   * **Tatsächliche Aussage im Lean-Code:** `schutzende_mono` beweist `Datum.le b b' = true → geschuetztNachEntbindungAm b k = true → geschuetztNachEntbindungAm b' k = true`, also dass das **Enddatum** `plusMonate b' 4` nicht vor `plusMonate b 4` liegt. Die Überschrift behauptet dagegen, die **Schutzdauer** werde bei späterer Entbindung nicht kürzer („nicht kürzer geschützt“), was sowohl im Modell als auch nach § 902 Abs 2 ABGB falsch ist.
   * **Gegenbeispiel:** Eine Entbindung am 30. Oktober 2026 endet am 28. Februar 2027 (121 Tage nach der Entbindung); eine spätere Entbindung am 31. Oktober 2026 endet wegen der Klemmregel ebenfalls am 28. Februar 2027 (120 Tage, also 1 Tag kürzer). Über verschiedene Monate hinweg: 1. Mai 2026 → 1. September 2026 (123 Tage) gegenüber 1. November 2026 → 1. März 2027 (120 Tage, 3 Tage kürzer).

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/ForstG/WaldAllaussagen.lean`, Zeilen 46–51 (`## Befunde`), 190–195 (`aufforstung_gdw`), 216–219 (`aufforstung_erster_tag`), 251–254 (`naturverjuengung_gdw`) sowie `site/befunde.md`, Zeile 333 — Ausgelassene gesetzliche Ausnahme (§ 4 Abs 1 Satz 2 ForstG, IV. Abschnitt)**
   * **Behauptung in Prosa und Docstrings:** Die Aufforstung bzw. Naturverjüngung „unterliegt dem Gesetz genau an den Tagen nach dem Ende der Zehnjahresfrist; der Tag des Fristendes selbst noch nicht“ (`WaldAllaussagen.lean`, Z. 46–47, 190–191, 216, 251) bzw. „Eine Aufforstung unterliegt dem Forstgesetz genau an den Tagen nach Ablauf von zehn Jahren“ (`site/befunde.md`, Z. 333).
   * **Tatsächliche Aussage im Gesetz und Lean-Code:** Nach § 4 Abs 1 Satz 2 ForstG (`NOR40054054`) sind die Bestimmungen des IV. Abschnitts (Waldschutz) „jedoch bereits ab dem Vorhandensein des Bewuchses anzuwenden“. Im Zitat in `WaldAllaussagen.lean` (Zeile 18) ist Satz 2 durch `[…]` weggelassen, und weder in `## Befunde`, den Docstrings, `## Nicht modelliert` noch in `site/befunde.md` wird diese gesetzliche Ausnahme genannt (anders als in `AustrianLawLean/Fragen/WaldBegriff.lean`, Zeilen 23 und 31). Die uneingeschränkte „genau dann“-Aussage über die Geltung des Forstgesetzes überzieht damit den Umfang des Modells.

2. **`AustrianLawLean/MSchG/SchutzfristenAllgemein.lean`, Zeilen 41–42 (`## Befunde`) und 204–210 (`schutz_gdw_tageszahl`) — Uneingeschränkte „genau dann“-Behauptung ohne Ausschluss von Tagen vor der Entbindung, ohne Lesart- und Kenntnisvorbehalt**
   * **Behauptung im Docstring und Befund:** „Der Schutz nach § 10 Abs 1 MSchG besteht am Tag `k` genau dann, wenn die Tageszahl von `k` nicht größer ist als die des Tages `plusMonate b 4` (einschließlich).“
   * **Tatsächliche Aussage im Lean-Code:** `schutz_gdw_tageszahl` beweist `Schutzfristen.geschuetztNachEntbindungAm b k = true ↔ toTag k ≤ toTag (plusMonate b 4)` ohne Voraussetzung `Datum.le b k` (Tag `k` nach der Entbindung). Anders als bei `schutzende_mono` (Zeile 230) und Befund 3 (Zeile 46) fehlt im Docstring und in Befund 2 der Hinweis, dass Tage vor der Entbindung nicht Gegenstand sind, ebenso wie ein Hinweis auf die Modell-Lesart (Issue #99) und die Dienstgeberkenntnis nach § 10 Abs 1 MSchG.
   * **Gegenbeispiel:** Für `b = ⟨2026, 10, 31⟩` und `k = ⟨2020, 1, 1⟩` (knapp sieben Jahre vor der Entbindung) gilt `toTag k ≤ toTag (plusMonate b 4)` und `geschuetztNachEntbindungAm b k = true`, obwohl am 1. Jänner 2020 kein Kündigungsschutz nach § 10 Abs 1 MSchG besteht.

3. **`AustrianLawLean/Fragen/Mutterschutz.lean`, Zeilen 84–95 (`frage_schutzende_februar`) — Falscher Satzverweis und überzogener Geltungsbereich in der Antwort**
   * **Behauptung in der Antwort (Zeilen 88–91):** „[…] das Modell rechnet das Ende nach § 902 Abs 2 ABGB auf den entsprechenden Tag, im Februar auf dessen letzten Tag, also den 28. Februar 2027 (einschließlich). […] Dass das für jede Entbindung und jeden Tag gilt, beweist `MSchG.SchutzfristenAllgemein.modul_gleich_tag`.“
   * **Tatsächliche Aussage im Lean-Code:** Erstens beweist `modul_gleich_tag` nicht die einschließliche Berechnung des Schutzendes `plusMonate b 4` (das leistet `schutz_gdw_tageszahl`), sondern die Übereinstimmung von `geschuetztNachModulAm` und `geschuetztNachEntbindungAm` (die zweite Zählung wird in Frage und Antwort gar nicht erwähnt). Zweitens gelten beide Sätze nur für **gültige Daten ab dem Jahr 2000**, nicht für „jede Entbindung und jeden Tag“.

---

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/Fragen/Absetzbetraege.lean`, Zeilen 38–45 (`frage_unterhalt_teilzahlung`) — „ab 4 800 Euro“ im Theorem nur an einem Einzelwert bewiesen**
   * **Behauptung in der Antwort:** „bei 479 988 Cent sind es elf Monate; zwölf genau ab 4 800 Euro.“
   * **Tatsächliche Aussage im Lean-Code:** Das Theorem beweist die All-Aussage unterhalb der Schwelle (`∀ g, g < 12 * 40000 → uabErfuellteMonate g 40000 < 12`), oberhalb aber nur den Einzelpunkt `uabErfuellteMonate 480000 40000 = 12` statt `∀ g, 12 * 40000 ≤ g → uabErfuellteMonate g 40000 = 12` (obwohl `uabErfuellteMonate_grenzen` diese Richtung unmittelbar bereitstellt).

2. **`AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`, Zeilen 69–72 (`runde_vielfaches`), 136–152 (`valorisiere_ueber_schwelle`, `valorisiere_unter_schwelle`), 344–387 (`regel_p62_nach_jahr`, `regel_p64_p66_nach_jahr`), 414–417 (`bundestarif_ohne_zerlegung`) — Definitionsentfaltungen als „Befund“ bezeichnet**
   * **Behauptung:** Der Dateikopf (Zeilen 36–38) weist nur die `_gdw`-Sätze und `schwelle_prozent` als Definitionsentfaltungen aus; die genannten Sätze tragen im Docstring jeweils die Bezeichnung „Befund“.
   * **Tatsächliche Aussage im Lean-Code:** Auch diese Sätze entfalten im Kern nur die Definition bzw. einzelne `if`-Zweige (`unfold ...; simp` bzw. `Nat.mul_mod_right`) und sollten im Docstring als Definitionsentfaltung ausgewiesen sein.

3. **`AustrianLawLean/Fragen/Lebensmittel.lean`, Zeilen 70–76 (`frage_valorisierung_zwei_prozent`) — Unstimmigkeit zwischen Antworttext und Theorem-Konjunkten**
   * **Behauptung in der Antwort:** „bei genau 2 % bleibt er, und die Erhöhung zählt nach der Lesart des Modells im Folgejahr weiter gegen dieselbe Basis (Satz 2). […] an einem Beispiel: Basis 1000, Index 1020 lässt 100,00 Euro unverändert, Index 1021 ergibt 102,10 Euro.“
   * **Tatsächliche Aussage im Lean-Code:** Die Folgejahr-Aussage (Satz 2) wird im Theorem `frage_valorisierung_zwei_prozent` nicht geprüft und `folgejahr_ohne_anpassung_allgemein` nicht genannt; umgekehrt enthält das Theorem als drittes Konjunktionsglied den fallenden Index `900`, der in Frage und Antwort nicht vorkommt.

4. **`AustrianLawLean/ForstG/WaldAllaussagen.lean`, Zeilen 38 (`## Befunde`), 67–159, 251–276 (`*_gdw`-Sätze) — Unvollständige Ausweisung der Definitionsentfaltungen**
   * **Behauptung:** Der Absatz `*Ausgewiesen:*` (Zeile 38) zählt die Definitionsentfaltungen auf.
   * **Tatsächliche Aussage im Lean-Code:** `waldeigenschaft_wald_gdw` (Zeile 137) fehlt in dieser Liste, obwohl der Satz ebenfalls nur `waldeigenschaft` (und `mindestmassErreicht`) entfaltet; außerdem tragen die einzelnen Docstrings der Definitionssätze selbst keine Ausweisung.

5. **`AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean`, Zeilen 22–28 (`## Befunde`), 272–285 (`kindermehrbetrag_schranken`), 301–312 (`svRueckerstattung_schranken`) — Ungenaue Monotonie-Prosa, fehlende Voraussetzung `0 < m` in `## Befunde` und nicht ausgewiesene Definitionsentfaltungen**
   * **Behauptung:** `## Befunde` spricht von „wächst mit der Zahlung“ (Zeile 22) und „wächst mit den Beiträgen“ (Zeile 27) statt schwacher Monotonie („sinkt nie“ / „nie weniger“, wie in den Docstrings der Sätze) und lässt bei „zwölf genau ab zwölf vollen Monatsbeträgen“ (Zeile 23) die Voraussetzung `0 < m` weg (bei `m = 0` liefert `uabErfuellteMonate g 0 = 0`, nicht `12`). Zudem sind die reinen Definitionsentfaltungen `kindermehrbetrag_schranken` und `svRueckerstattung_schranken` nicht als solche ausgewiesen.

6. **`site/befunde.md`, Zeilen 333–334 (Einträge zu `ForstG/WaldAllaussagen.lean` und `MSchG/SchutzfristenAllgemein.lean`) — Ausgelassene Gültigkeits- und Jahresvoraussetzungen**
   * **Behauptung:** „Zehnjahresfrist für jedes Datum“ (Zeile 333) bzw. „für jede Entbindung und jeden Tag ab 2000“ (Zeile 334).
   * **Tatsächliche Aussage im Lean-Code:** Die Sätze `aufforstung_gdw`, `aufforstung_erster_tag`, `modul_gleich_tag` und `schutz_gdw_tageszahl` verlangen jeweils gültige Daten (`gueltig = true`) ab dem Jahr 2000 (`2000 ≤ .jahr`).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 6

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2 Nr. 1 (`site/befunde.md`, „je Kind“) | Die Zeile steht nicht mehr in `site/befunde.md` (Seitengrößen-Gate); Modulkopf und Fragen sagen „je Kind“. |
| Klasse 2 Nr. 2 (`schutzende_mono`, „nicht kürzer geschützt“) | Docstring berichtigt: nicht früheres Schutzende, nicht nicht kürzere Schutzdauer. |
| Klasse 3 Nr. 1 (ForstG § 4 Abs 1 Satz 2) | Vorverlagerung des IV. Abschnitts in Befund, Docstring von `aufforstung_gdw` und „Nicht modelliert“ genannt. |
| Klasse 3 Nr. 2 (`schutz_gdw_tageszahl`) | Docstring und Befund: nur Tage nach der Entbindung gemeint, ab 2000, ohne Kenntnis des Dienstgebers, Lesart Issue #99. |
| Klasse 3 Nr. 3 (`frage_schutzende_februar`) | Antwort nennt `schutz_gdw_tageszahl` für die einschließliche Grenze und beschränkt `modul_gleich_tag` auf gültige Daten ab 2000. |
| Klasse 4 Nr. 5 (EStG „wächst“) | „sinkt nie“, Voraussetzung Monatsbetrag über null im Kopf. |
| Klasse 4 Nr. 1, 2, 3, 4, 6 | Prosa-Unschärfen ohne Einfluss auf eine Aussage (Fragen-Theorem prüft nur Einzelpunkt oberhalb; weitere Sätze sind Definitionsentfaltungen); nicht geändert. |

## Endprüfung (Nachtrag)

Bei der Endprüfung wurde § 33 Abs 7 EStG (`NOR40279893`) noch einmal im Wortlaut gelesen: „Ergibt sich […] nach Abs. 1 eine
Einkommensteuer unter 700 Euro, gilt bei Vorhandensein eines Kindes (§ 106 Abs. 1) Folgendes: Die Differenz zwischen 700 Euro und der
Einkommensteuer nach Abs. 1 ist als Kindermehrbetrag zu erstatten […]. Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um
den Betrag von 700 Euro.“ Die Schwelle ist danach eine Einkommensteuer unter 700 Euro; der Satz über jedes weitere Kind erhöht den Betrag,
nicht die Schwelle. Die Begründung in Klasse 2 Nr. 1 oben („entsprechend § 33 Abs 7 Satz 3“) trägt die Schwelle von 700 Euro je Kind
deshalb nicht. `Absetzbetraege.kindermehrbetragCent` im Ausgangsmodul rechnet mit 700 Euro je Kind; bei zwei Kindern und einer
Tarifsteuer zwischen 700 und 1 400 Euro weichen Modell und Wortlaut voneinander ab. Die Sätze und die Frage zum Kindermehrbetrag sind
deshalb aus diesem Beitrag entfernt (Hinweis unter „Nicht modelliert“ in `EStG.AbsetzbetraegeAllaussagen`); das Ausgangsmodul ist
nicht geändert.
