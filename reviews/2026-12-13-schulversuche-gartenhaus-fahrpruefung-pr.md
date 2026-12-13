# Semantische Prüfung: Allaussagen zu SchOG § 7, Bauordnungen, FSG §§ 10–13 und WMG-Rundungsfenster

Geprüfte Dateien:
- `AustrianLawLean/Bauordnung/GartenhausMonoton.lean` und `AustrianLawLean/Fragen/Bauen.lean`
- `AustrianLawLean/FSG/PruefungAllaussagen.lean` und `AustrianLawLean/Fragen/Fahrpruefung.lean`
- `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean` und `AustrianLawLean/Fragen/Schulversuche.lean`
- `AustrianLawLean/WMG/Zeitreihe.lean` (Abschnitt „Höchstsatzvergleich für alle Beträge“ und neuer Befundpunkt)
- Einbindung in `AustrianLawLean.lean`, `site/build.py`, `site/module.md`

Prüfungsmaßstab: `SKILL.md` (Prüfachsen 1 und 2), abgeglichen mit den verfügbaren RIS-Normtexten (`NOR40172239`, `NOR40277401`, `NOR40277338`, `NOR40277339`, `NOR40270820`).

## Zusammenfassung der Prüfschwerpunkte

* **Richtungstests, Rundung und Grenzen:** Alle Ungleichungen, Monotonien, Äquivalenzen und Rundungsrichtungen in sämtlichen neuen Sätzen sind korrekt gerichtet (`kleiner_nie_strenger`, `kleiner_bleibt_modelliert`, `pruefungsfahrtGenuegt_monoton`, `zulassungPraxis_nach_frist`, `zulassungPraxis_ja_gdw`, `wiederholung_gdw`, `wiederholung_monoton`, `wiederholung_wochentag`, `theorie_gilt_frueher`, `taeuschung_laenge`, `wiedererteilung_zu_spaet`, `wiedererteilung_in_frist`, `gilt_als_erteilt_alter_monoton`, `vorlaeufig_tage`, `vorlaeufig_wochentag`, `feststellungsantrag_tage`, `hoechstdauer_mono_schulstufen`, `hoechstdauer_verlaengerung_hilft`, `zustimmung_mono_eb`, `zustimmung_mono_lehrer`, `zustimmung_scharf`, `klassenanteil_gdw`, `klassenanteil_scharf`, `ueberExakt_gdw`, `rund_hoechstens_ein_cent`, `ueberGerundet_impl_ueberExakt`, `ueber_mono`, `rundungsfenster`). Keine verdrehten Ungleichungen, keine falschen Rundungsrichtungen.
* **Leere Voraussetzungen:** Keine gefunden; sämtliche Hypothesen (`Brauchbar`, `0 < s`, `0 < n`, `habst`, `f' ≤ f` usw.) sind erfüllbar und durch konkrete Beispiele belegt.
* **Wortlaute und Lesarten:** Die Zitate in `AustrianLawLean/FSG/PruefungAllaussagen.lean` stimmen mit den RIS-Texten zu §§ 10–13 FSG überein. Die zentralen Modell-Lesarten (`strenge`/`rang` in `GartenhausMonoton`, Fristberechnung nach `Datum.plusMonate` und Tageszählung ab dem Folgetag in `PruefungAllaussagen`, leere Gesamtheit in `SchulversucheAllaussagen`, kaufmännische Rundung in `WMG/Zeitreihe`) sind offen als Lesarten gekennzeichnet.
* **Fragen (`Fragen/Bauen.lean`, `Fragen/Fahrpruefung.lean`, `Fragen/Schulversuche.lean`):** Die Antworten der neuen Fragen stimmen inhaltlich mit den zugehörigen Sätzen und den allgemeinen Modulen überein.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 „Nur in der Steiermark nötig“ nicht mitbewiesen
* **Datei / Deklaration:** `AustrianLawLean/Bauordnung/GartenhausMonoton.lean`, `## Befunde` (Zeilen 40–41) und `abstandsflaechen_voraussetzung` (Zeilen 156–161)
* **Behauptung in Prosa:** „**Die Voraussetzung ist nur in der Steiermark nötig (`abstandsflaechen_voraussetzung`; sie steht trotzdem im Satz für alle Länder, weil er für alle gelten soll)**“
* **Tatsächliche Aussage im Lean-Code:** `abstandsflaechen_voraussetzung` beweist lediglich an einem Gegenbeispiel für `.steiermark` (41 m² ergibt `some .bewilligungVereinfacht`, 40 m² ergibt `none` bei `abstandsflaechenEingehalten := false`), dass die Voraussetzung `habst` *in der Steiermark* nötig ist. Dass sie in den übrigen acht Bundesländern (`land ≠ .steiermark`) entbehrlich ist, beweist weder `abstandsflaechen_voraussetzung` noch ein anderer Satz des Moduls.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Irreführender Vergleich zwischen Bewilligungsfreiheit und Monotonie
* **Datei / Deklaration:** `AustrianLawLean/Bauordnung/GartenhausMonoton.lean`, `## Befunde` (Zeile 35) zu `kleiner_nie_strenger` (Zeilen 100–114)
* **Behauptung in Prosa:** „`Bauordnung.gartenhaus_10qm_nie_bewilligung` ist der Fall eines einzigen Häuschens; hier gilt es für alle.“
* **Tatsächliche Aussage im Lean-Code:** `Bauordnung.gartenhaus_10qm_nie_bewilligung` sagt aus, dass ein 10-m²-Gartenhaus keine Baubewilligung braucht. `kleiner_nie_strenger` beweist das nicht für alle Gartenhäuser (ein größeres Gartenhaus, z. B. 13 m² in Wien, ist bewilligungspflichtig), sondern beweist nur die Monotonie beim Verkleinern (`rang kleiner ≤ rang größer`).

### 4.2 Konkrete Verfahrensarten in `strenger_beispiel` nicht im Satztyp
* **Datei / Deklaration:** `AustrianLawLean/Bauordnung/GartenhausMonoton.lean`, `## Befunde` (Zeilen 47–51) und `strenger_beispiel` (Zeilen 163–174)
* **Behauptung in Prosa:** „Wien 12 m² frei, 12 m² und 1 dm² bewilligungspflichtig; Salzburg 10 m² und 4 m längste Seite frei, 4,01 m bewilligungspflichtig; Kärnten 25 m² und 3,50 m mitteilungspflichtig, 25 m² und 1 dm² bewilligungspflichtig.“
* **Tatsächliche Aussage im Lean-Code:** `strenger_beispiel` beweist nur strenge Ungleichungen zwischen `rang`-Werten (`rang (...) < rang (...)`), nicht die im Text genannten konkreten Ergebnisse (`some .frei`, `some .mitteilung`, `some .bewilligung`). Formal schließt `rang < rang` auf der größeren Seite nicht einmal `none` (Rang 5) aus.

### 4.3 Off-by-one zwischen Sperrende und frühestem Prüfungstag in `## Was bewiesen ist`
* **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Was bewiesen ist` (Zeile 33) zu `taeuschung_laenge` (Zeilen 293–297)
* **Behauptung in Prosa:** „die Sperre nach Täuschung endet 547 bis 551 Tage nach dem Abbruch (`taeuschung_laenge`).“
* **Tatsächliche Aussage im Lean-Code:** Die 18-Monate-Sperre selbst läuft 546 bis 550 Tage nach dem Abbruch ab (`tage_18_monate`). Erst der *früheste wieder zulässige Prüfungstag* (`taeuschungWiederholungFruehestens`, der Folgetag des Fristendes) liegt 547 bis 551 Tage nach dem Abbruch (Gegenbeispiel: Abbruch 31. Jänner 2026 → 18 Monate enden am 31. Juli 2027 nach 546 Tagen, Wiederholung ab 1. August 2027 nach 547 Tagen). Im Docstring von `taeuschung_laenge` (Zeilen 293–294) steht es richtig, im Kopf (Zeile 33) noch um einen Tag verschoben.

### 4.4 Verschobener Ordnungszahl-Verweis bei den drei Modellgrenzen
* **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Befunde` (Zeilen 64–66)
* **Behauptung in Prosa:** Nennt drei Modellgrenzen in der Reihenfolge (1) `zulassungPraxis_vor_abschluss`, (2) `theorie_gilt_vor_bestehen`, (3) `wiedererteilung_vor_erloeschen` und fährt fort: „Der Modul-Kopf von `Pruefung` nennt die zweite Lesart ausdrücklich (Issue-Kandidat im Review); die erste ist eine Voraussetzung der Eingabe (die Ausbildung ist abgeschlossen).“
* **Tatsächliche Aussage:** Durch das Einfügen von `theorie_gilt_vor_bestehen` an zweiter Stelle zielt „die zweite Lesart“ nun auf `theorie_gilt_vor_bestehen` statt auf die tatsächlich gemeinte dritte (`wiedererteilung_vor_erloeschen`, vgl. Docstring Zeile 351: `Lesart von ohneGutachtenWiedererteilung`), während die dritte unkommentiert bleibt.

### 4.5 Klasse `F` im Docstring des Beispiels genannt, aber nicht geprüft
* **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, unbenanntes `example` (Zeilen 162–166)
* **Behauptung im Docstring:** „Ausgewiesen (Beispiele): AM und F ohne Mindestdauer, B 25, C 45, C mit Grundqualifikation 90“
* **Tatsächliche Aussage im Lean-Code:** Das `example` prüft nur `pruefungsfahrtMinuten .AM = none`, nicht `pruefungsfahrtMinuten .F = none` (die Allaussage `pruefungsfahrt_ohne_mindestdauer` deckt `.F` ab).

### 4.6 „ab 60 drei“ nicht im zitierten Satz `klassenanteil_grenzfaelle`
* **Datei / Deklaration:** `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean`, `## Befunde` (Zeilen 44–46) und `klassenanteil_grenzfaelle` (Zeilen 179–182)
* **Behauptung in Prosa:** „bei 39 Klassen ist höchstens eine Versuchsklasse zulässig (zwei wären 5,13 vH), bei 40 bis 59 Klassen zwei, ab 60 drei (`klassenanteil_grenzfaelle`).“
* **Tatsächliche Aussage im Lean-Code:** `klassenanteil_grenzfaelle` prüft nur die Klassenzahlen `39`, `40` und `59`, nicht `60` (und ab 80 sind vier Versuchsklassen zulässig; die allgemeine Formel steht in `klassenanteil_scharf`).

### 4.7 Veralteter Klammerzusatz und „Befund“-Etikett bei reiner Definitionsentfaltung
* **Datei / Deklaration:** `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean`, `dauer_scharf` (Zeilen 87–92)
* **Behauptung im Docstring:** „Befund (scharfe Grenze, beidseitig, für jede Zahl von Schulstufen): … (Die Gleichungen für die Höchstdauer sind *ausgewiesen*, sie entfalten `hoechstdauer`.)“
* **Tatsächliche Aussage im Lean-Code:** `dauer_scharf` enthält keine Gleichungen, sondern vier Ungleichungen, und wird vollständig durch `simp [hoechstdauer]` (reine Definitionsentfaltung) bewiesen. Der Klammerzusatz passt nicht mehr zum Satztyp, und der Satz ist trotz reiner Entfaltung als „Befund“ statt als „Kennzeichnung (ausgewiesen)“ beschriftet.

### 4.8 Definitionssatz ohne „ausgewiesen“ und mit falschem Definitionsverweis
* **Datei / Deklaration:** `AustrianLawLean/WMG/Zeitreihe.lean`, `ueberGerundet_gdw` (Zeilen 734–738)
* **Behauptung im Docstring:** „Befund (alle Beträge, folgt aus der Definition von `Mindeststandards.rund`)“
* **Tatsächliche Aussage im Lean-Code:** `ueberGerundet ms basis promille = true ↔ rund basis promille < ms` wird durch `simp [ueberGerundet]` bewiesen; der Satz entfaltet ausschließlich `ueberGerundet` (nicht `Mindeststandards.rund`) und ist im Gegensatz zu anderen Entfaltungssätzen derselben Datei (Zeilen 663, 668, 676) nicht ausdrücklich als „ausgewiesen“ gekennzeichnet.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 8

## Erledigung

Alle Funde sind Prosa; kein Satz und keine Definition wurde geändert.

| Fund | Klasse | Erledigung |
|---|---|---|
| 3.1 | 3 | Befund umformuliert: die Voraussetzung ist in der Steiermark nötig (Gegenbeispiel); dass sie anderswo entbehrlich ist, steht nicht mehr da. |
| 4.1 | 4 | Vergleich mit `gartenhaus_10qm_nie_bewilligung` berichtigt. |
| 4.2 | 4 | Befund sagt jetzt, dass `strenger_beispiel` nur den Rang vergleicht. |
| 4.3 | 4 | Kopf: der früheste Prüfungstag liegt 547 bis 551 Tage nach dem Abbruch, nicht das Sperrende. |
| 4.4 | 4 | Verweis auf die dritte Modellgrenze berichtigt. |
| 4.5 | 4 | Docstring: F wird durch `pruefungsfahrt_ohne_mindestdauer` gedeckt. |
| 4.6 | 4 | Kopf nennt die geprüften Klassenzahlen 39, 40, 59. |
| 4.7 | 4 | `dauer_scharf` als „Ausgewiesen“ gekennzeichnet. |
| 4.8 | 4 | `ueberGerundet_gdw` als „Ausgewiesen“ gekennzeichnet, Verweis auf `ueberGerundet`. |
