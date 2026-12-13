# Semantische Prüfung: ArbVG Betriebsratswahl — Allaussagen und Fragen (§§ 52, 53, 55, 62 ArbVG)

Reviewer: Gemini (Modell eines anderen Anbieters), ohne Kenntnis der Begründungen des Autors. Unabhängige Prüfung nach `SKILL.md` (Prüfachse 1: Rechtstext & Judikatur ↔ Lean-Modell; Prüfachse 2: Prosa ↔ Lean-Satz) gegen die lokalen Normtexte in `sources/` (§ 52 `NOR40229115`, § 53 `NOR40123091`, § 55 `NOR40123092`, § 62 `NOR12097030` ArbVG; § 108 BAO `NOR12043881`, § 33 AVG `NOR40095824`).

## Geprüfte Dateien

* `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean`
* `AustrianLawLean/Fragen/Betriebsratswahl.lean`
* `site/befunde.md` (neue Zeile 331)
* `site/module.md` (neue Zeile 1082)

## Gesamtbild zu den fünf Prüfpunkten

1. **Richtung, Quantoren, Grenzen und Definitionsentfaltungen:** Alle Ungleichungen, Monotonie-Aussagen und `Nat`-Rechnungen in `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean` haben die richtige Richtung und tragen die nötigen Hypothesen (insbesondere `5 ≤ a ∧ a ≤ 100`, `3 ≤ soll`, `1 ≤ soll`, gültige Daten ab 2000). Keine verdrehte Ungleichung, keine Rundungs- oder `Nat`-Subtraktionsfalle. Einige `iff`-Sätze (`endetVorzeitig_ja_iff`, `endetVorzeitig_nein_iff`, `indiz_ja_iff`, `indiz_sonst_offen`) entfalten allerdings bloß die zugrunde liegende Definition, ohne dies im jeweiligen Docstring auszuweisen (Fund 4.2).
2. **`wahlvorschlag_iff` und § 55 Abs 4 ArbVG:** Mathematisch exakt. Für `5 ≤ a ≤ 100` ist die erforderliche Unterschriftenzahl `2 * mitgliederzahl a` stets gerade (`2` bis `8`), sodass die Abrundung auf die nächstniedrigere ganze Zahl (§ 55 Abs 4 Satz 5) in diesem Bereich nicht wirkt und `2 * m ≤ u + min w (2 * m / 2)` äquivalent zu `m ≤ u ∧ 2 * m ≤ u + w` ist. Die Satzzählung im Zitat („Satz 2 bis 4“ statt „Satz 2, 4 und 5“) ist unscharf (Fund 4.1).
3. **Sechsmonatsfrist (181/184 Tage) und Zählregel:** Die Tagesschranken `181` und `184` für `sechsMonateBeschaeftigt` (`plusMonate 6 ≤ ausschreibung` mit Monatsende-Klemmregel) sind rechnerisch richtig und über alle zwölf Kalendermonate (Schalt- und Nichtschaltjahre) scharf (Minimum 181 etwa 31. Jänner → 31. Juli 2026 oder 31. August 2026 → 28. Februar 2027; Maximum 184 etwa 1. März → 1. September). Sie sind auch als Lesart ausgewiesen. **Sachlich widersprüchlich** ist jedoch die Darstellung der Zählregel in der ersten Frage (`frage_kandidatur_sechs_monate`) sowie verkürzt im Modulkopf und in `site/befunde.md`, weil die „Ablauf des Tages“-Regel als Gegensatz zu § 32 Abs 2 AVG dargestellt wird, obwohl sie gerade dessen Wortlaut entspricht (Fund 2.1).
4. **Die drei Fragen (`AustrianLawLean/Fragen/Betriebsratswahl.lean`):** Alle drei Antworten beginnen unmittelbar mit der Antwort („Nein am 30. Juli, ja am 31. Juli“, „Nein, nicht allein“, „Indiz ‚ja‘ bei zwei Mitgliedern, offen bei vier“), stimmen mit den bewiesenen Termen überein und nennen ihre Annahmen (alle Felder von `Kandidat` in Frage 1, kein nachrückendes Ersatzmitglied in Frage 3). Neben Fund 2.1 in Frage 1 enthält Frage 3 eine ungenaue Begründung zu den „übrigen Gründen“ (Fund 4.5).
5. **RS0050976:** In `indiz_ja_iff` und `frage_betriebsrat_ein_mitglied_weg` wird RS0050976 wörtlich und korrekt als Lesart für die Anwendung auf § 62 Z 2 zitiert. In `indiz_ein_ausscheiden` wird der Rechtssatz sprachlich unscharf auch dem 1-Mitglied-Betriebsrat zugeordnet, obwohl dort bereits der Gesetzeswortlaut greift (Fund 4.3).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Widersprüchliche Darstellung von § 32 Abs 2 AVG und „Ablauf des Tages“ bei der Sechsmonatsfrist

* **Ort:** `AustrianLawLean/Fragen/Betriebsratswahl.lean`, Z. 16–19 (`frage_kandidatur_sechs_monate`); ferner `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean`, Z. 26–27 (Modulkopf) und `site/befunde.md`, Z. 331.
* **Behauptung in der Prosa:** In `frage_kandidatur_sechs_monate` (Z. 17–18) heißt es:
  > „Das Modell zählt bis zum Tag der Ausschreibung und mit der Monatsrechnung des § 32 Abs 2 AVG (**Lesart**, `ArbVG.Wahlrecht`): sechs Monate nach dem 31. Jänner ist der 31. Juli, 181 Tage später. Rechnete man dagegen den Beginntag nicht mit (Ablauf des Tages), wäre der Kandidat erst am 1. August wählbar und die Schranken lägen bei 182 und 185 Tagen; das Modell folgt dieser strengeren Lesart nicht, das Gesetz nennt keine Zählregel.“
  Modulkopf (Z. 26–27: „Gleichsetzung der Monatsrechnung mit § 32 Abs 2 AVG“) und `site/befunde.md` (Z. 331: „nach § 32 Abs 2 AVG“) berufen sich ohne weitere Einschränkung auf § 32 Abs 2 AVG.
* **Tatsächlicher Code und Rechtsnorm:** `sechsMonateBeschaeftigt` prüft `(k.beschaeftigtSeit.plusMonate 6).le k.ausschreibung`, also einen inklusiven Vergleich (`≤`), bei dem der Zieltag selbst bereits als erfüllt zählt. § 32 Abs 2 AVG (textgleich mit § 108 Abs 2 BAO in `sources/NOR12043881.txt`) lautet hingegen: „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden **mit dem Ablauf** desjenigen Tages der letzten Woche oder des letzten Monates, der durch seine Benennung oder Zahl dem für den Beginn der Frist maßgebenden Tag entspricht.“
* **Warum das ein Widerspruch ist:** Die Prosa stellt die Monatsrechnung des § 32 Abs 2 AVG in Gegensatz zur Regel „Ablauf des Tages“ („Rechnete man dagegen … (Ablauf des Tages) … das Modell folgt dieser strengeren Lesart nicht“). Tatsächlich ist gerade das Ende mit **Ablauf** des gleichzahligen Tages der Inhalt von § 32 Abs 2 AVG. Das Modell übernimmt aus § 32 Abs 2 AVG nur die Kalenderabbildung (`plusMonate 6`: gleiche Tageszahl mit Klemmregel am Monatsende), wertet aber den Zieltag selbst bereits als erfüllt (entspricht dem Mitzählen des Beginntags bzw. der Erfüllung ab Tagesbeginn statt ab Tagesablauf).
* **Gegenbeispiel:** Beginn 31. Jänner 2026. Nach der Ablauf-Regel des § 32 Abs 2 AVG endet die Sechsmonatsfrist erst mit Ablauf des 31. Juli 2026 (24:00 Uhr); Wählbarkeit läge erst am 1. August 2026 vor (182 Tage). Das Modell gibt bereits am 31. Juli 2026 `true` bzw. `ja` aus (181 Tage).
* **Vorschlag:** Klarstellen, dass das Modell aus § 32 Abs 2 AVG nur die Datumszuordnung (gleiche Tageszahl, Klemmregel am Monatsende) übernimmt und den Zieltag selbst (`≤`, Beginntag mitgezählt) als erfüllt wertet, während die strenge Ablauf-Regel des § 32 Abs 2 AVG erst den Folgetag (1. August; Schranken 182/185 Tage) genügen ließe.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine Funde.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Ungenaue Satzzählung bei § 55 Abs 4 ArbVG

* **Ort:** `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean`, Z. 15 (Modulkopf) und Z. 120–123 (`wahlvorschlag_iff`).
* **Befund:** Beide Stellen zitieren „§ 55 Abs 4 Satz 2 bis 4“, obwohl `wahlvorschlag_iff` (Z. 122–123) ausdrücklich auf die Abrundungsregel Bezug nimmt („die Abrundung des Gesetzes spielt für Betriebe bis 100 Arbeitnehmer keine Rolle“). Nach `sources/NOR40123092.txt` regelt **Satz 3** Betriebe ab 101 Arbeitnehmern (im Modul ausdrücklich nicht modelliert), **Satz 4** die Anrechnung der Wahlwerber-Unterschriften bis zur Hälfte und erst **Satz 5** die Abrundung auf die nächstniedrigere ganze Zahl.
* **Vorschlag:** „§ 55 Abs 4 Satz 2, 4 und 5“ zitieren.

### 4.2 Definitionsentfaltungen im Docstring nicht ausgewiesen

* **Ort:** `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean`, Z. 276–290 (`endetVorzeitig_ja_iff`, `endetVorzeitig_nein_iff`) und Z. 300–326 (`indiz_ja_iff`, `indiz_sonst_offen`); `site/module.md`, Z. 1082.
* **Befund:** Nach `SKILL.md` (Prüfachse 1, Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein. `endetVorzeitig_ja_iff` und `endetVorzeitig_nein_iff` sind zwar im Modulkopf (Z. 23) als „Rechenregel der Verknüpfung“ bezeichnet, tragen in ihren eigenen Docstrings aber nur `**Satz (§ 62 Z 1 bis 7, für alle Sachverhalte):**` bzw. `**Satz (§ 62, für alle Sachverhalte):**` ohne Hinweis, dass sie bloß die `oder`-Kette von `endetVorzeitig` ausrollen (und `endetVorzeitig_ja_iff` wird in `site/module.md` Z. 1082 unter den sechs zentralen Sätzen des Moduls aufgeführt). Ebenso entfalten `indiz_ja_iff` und `indiz_sonst_offen` direkt die `if`-Bedingung von `funktionsunfaehigkeitsIndiz`.
* **Vorschlag:** In den Docstrings dieser vier Sätze ausdrücklich vermerken, dass sie die jeweilige Definition (`endetVorzeitig` bzw. `funktionsunfaehigkeitsIndiz`) entfalten.

### 4.3 Unscharfe Zuordnung von RS0050976 bei einem Sollmitglied

* **Ort:** `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean`, Z. 340–343 (`indiz_ein_ausscheiden`).
* **Befund:** Der Docstring formuliert: „Nach der Lesart des Moduls `ArbVG.Wahlrecht` (RS0050976 auf § 62 Z 2 angewandt) liefert das Indiz also bei Betriebsräten mit einem Mitglied (5 bis 9 Arbeitnehmer) und mit zwei Mitgliedern (10 bis 19 Arbeitnehmer) nach dem Ausscheiden eines Mitglieds `ja`“. RS0050976 bezieht sich aber nur auf einen Betriebsrat mit **zwei** Mitgliedern. Bei einem Sollmitglied (`soll = 1`, `verbleibend = 0`) folgt `ja` unmittelbar aus dem Gesetzeswortlaut des § 62 Z 2 („unter die Hälfte“, `2 * 0 < 1`), nicht aus der Lesart zu RS0050976.
* **Vorschlag:** Trennen: Bei einem Mitglied (5 bis 9 Arbeitnehmer) folgt `ja` direkt aus dem Wortlaut (`2 * 0 < 1`), bei zwei Mitgliedern (10 bis 19 Arbeitnehmer) aus der Lesart zu RS0050976.

### 4.4 Missverständliche Formulierung bei `sechsMonate_unter_181` und im 183-Tage-Gegenbeispiel

* **Ort:** `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean`, Z. 187 (`sechsMonate_unter_181`) und Z. 238–243 (Gegenbeispiel zu `sechsMonate_ab_184`).
* **Befund:**
  1. In Z. 187 ist „181 Tage kommen bei einem Beginn am 31. Jänner bis 31. Juli vor“ doppeldeutig (liest sich wie jeder Beginn zwischen 31. Jänner und 31. Juli; am 1. März sind es 184 Tage) und gilt überdies nur in einem Nichtschaltjahr (31. Jänner bis 31. Juli 2024 sind 182 Tage).
  2. In Z. 238–239 verspricht der Kommentar zum Gegenbeispiel „noch nicht erfüllt, einen Tag später (184 Tage) erfüllt“, das folgende `example` (Z. 240–243) prüft aber nur den 183-Tage-Fall (`false`); der 184-Tage-Fall steht im vorangehenden `example` (Z. 234–235).
* **Vorschlag:** In Z. 187 präzisieren („etwa vom 31. Jänner bis 31. Juli eines Nichtschaltjahres wie 2026“) und in Z. 238–239 auf das vorangehende Beispiel verweisen oder den 184-Tage-Fall dort mitführen.

### 4.5 Ungenaue Begründung in der Antwort der dritten Frage

* **Ort:** `AustrianLawLean/Fragen/Betriebsratswahl.lean`, Z. 39 (`frage_betriebsrat_ein_mitglied_weg`).
* **Befund:** Die Antwort schränkt ein: „ob dadurch die Tätigkeitsdauer endet, beantwortet der Satz nicht (er prüft nur das Indiz des § 62 Z 2, nicht die übrigen Gründe).“ Da `endetVorzeitig` eine Oder-Verknüpfung der sieben Gründe ist (`endetVorzeitig_ja_iff`), können die übrigen sechs Gründe bei bejahtem § 62 Z 2 das Ende der Tätigkeitsdauer nicht verhindern — sie sind nur für den 4-Mitglieder-Fall (`offen`) relevant. Beim 2-Mitglieder-Fall bleibt das Ende der Tätigkeitsdauer im Satz deshalb unbeantwortet, weil der Satz nur `funktionsunfaehigkeitsIndiz` (nicht `endetVorzeitig`) prüft und die Gleichsetzung mit „dauernder“ Funktionsunfähigkeit eine Lesart ist.
* **Vorschlag:** Den Klammerzusatz präzisieren (etwa: „er prüft nur das Indiz des § 62 Z 2, nicht `endetVorzeitig` und im Vier-Mitglieder-Fall nicht die übrigen Gründe“).

---

## Ohne Befund geprüft

* `aktiv_unter_sechzehn`, `aktiv_nicht_am_wahltag`, `aktiv_nicht_am_stichtag`, `aktiv_ab_sechzehn` und Beispiel (Z. 48–74): Alle Richtungen, Quantoren und Grenzen (15/16) stimmen mit § 52 Abs 1 ArbVG (`NOR40229115`) und den Docstrings überein.
* `unterschriften_doppelte_mitgliederzahl`, `unterschriften_none_iff`, `unterschriften_mono`, `wahlvorschlag_iff`, `wahlvorschlag_wahlwerber_allein`, `wahlvorschlag_wahlwerber_deckel`, `wahlvorschlag_mono` und Beispiele (Z. 78–168): Äquivalenz `m ≤ u ∧ 2 * m ≤ u + w ↔ 2 * m ≤ u + min w (2 * m / 2)` für `5 ≤ a ≤ 100` rechnerisch geprüft; Monotonie-Richtungen, Deckel und `none`-Bereich stimmen mit § 55 Abs 4 ArbVG (`NOR40123092`) überein; Eingabe-Annahme zur Wahlberechtigung in `wahlvorschlag_iff` dokumentiert.
* `sechsMonate_iff_tage`, `sechsMonate_mono_ausschreibung`, `sechsMonate_mono_beginn` (Z. 177–184, 209–227): Alle Ungleichungsrichtungen und Datums-Voraussetzungen (`gueltig`, `2000 ≤ jahr`) stimmen.
* `wahlbar_unter_achtzehn`, `wahlbar_ausgeschlossen` und Beispiel (Z. 247–264): Stimmen mit § 53 Abs 1 Z 1, Abs 3 und Abs 5 ArbVG (`NOR40123091`) überein.
* `indiz_ab_drei_mitgliedern` (Z. 328–338): `3 ≤ soll` ist notwendig und vorhanden; Richtung beider Äquivalenzen (`offen ↔ soll ≤ 2 * v`, `ja ↔ 2 * v < soll`) stimmt mit „unter die Hälfte“ in § 62 Z 2 ArbVG (`NOR12097030`) überein.
* `frage_wahlvorschlag_kandidaten_unterschreiben` (`Fragen/Betriebsratswahl.lean`, Z. 27–35): Antwort beginnt mit „Nein, nicht allein“, Zahlen (20 Arbeitnehmer → 3 Mitglieder → 6 Unterschriften, davon mindestens 3 andere Wahlberechtigte) stimmen.
* Alle in `site/befunde.md` (Z. 331) und `site/module.md` (Z. 1082) genannten Bezeichner existieren unter exakt diesen Namen.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 0, Klasse 4: 5

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Angenommen als Prosafehler. Die Antwort von `frage_kandidatur_sechs_monate` sagt jetzt: Das Modell übernimmt aus § 32 Abs 2 AVG nur die Datumszuordnung und wertet den Tag selbst schon als erfüllt; nach der „Ablauf“-Regel des § 32 Abs 2 AVG, streng angewandt, wäre der Kandidat erst am 1. August wählbar (Schranken 182 und 185 Tage); ob § 32 AVG über § 169 ArbVG für eine Beschäftigungsdauer gilt, ist nicht belegt. Der Kopf von `ArbVG/WahlrechtAllaussagen.lean` beschreibt die Lesart ebenso. Die Zeile in `site/befunde.md` ist entfallen (Größenwächter, `befunde.html` steht auf der Ausnahmeliste). Die Definition `sechsMonateBeschaeftigt` und der Kopf von `ArbVG/Wahlrecht.lean` bleiben unverändert (nicht Teil des Beitrags); die Frage steht unter „Offene Fragen“ im PR-Text. |
| 4.1 | Zitat auf „§ 55 Abs 4 Satz 2, 4 und 5“ berichtigt (Kopf und `wahlvorschlag_iff`). |
| 4.2 | `unterschriften_none_iff`, `endetVorzeitig_ja_iff`, `endetVorzeitig_nein_iff`, `indiz_ja_iff`, `indiz_sonst_offen` als **Ausgewiesen** gekennzeichnet (entfalten die Definition bzw. die Verknüpfung `oder`). |
| 4.3 | `indiz_ein_ausscheiden`: ein Mitglied nach dem Wortlaut, zwei Mitglieder nach der Lesart zu RS0050976. |
| 4.4 | `sechsMonate_unter_181`: „etwa zwischen einem Beginn am 31. Jänner und einer Ausschreibung am 31. Juli eines Gemeinjahres“; das 183-Tage-Gegenbeispiel verweist auf das Beispiel davor (1. September 2027). |
| 4.5 | Klammer der dritten Antwort präzisiert (prüft nur das Indiz, nicht `endetVorzeitig`; „dauernd“ ist die Lesart). Die Antwort beginnt jetzt mit „Ja bei zwei Mitgliedern“ (CONTRIBUTING: Fragen beginnen mit Ja, Nein oder Offen). |
