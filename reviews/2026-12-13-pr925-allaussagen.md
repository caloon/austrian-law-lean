# Review PR #925 (caterpillr): Allaussagen statt Einzelwerte, GOG-NR Fristen, LAG Ruhezeit, PKG Kostenbeiträge

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den Reviews des Autors
(`reviews/2026-12-12-gognr-*`, `…lag-ruhezeit-*`, `…pkg-kosten-*`, `2026-12-13-allaussagen-bundle-pr.md`, `…gognr-fristen-allaussagen-pr.md`; zur Kenntnis
genommen, nicht übernommen). Stand: Branch `pr925` (Merge von `main`), Unterschied `git diff main...pr925 -- AustrianLawLean site stand.json`
(`GOGNR/FristenAllaussagen.lean` neu, Ergänzungen in `LAG/Ruhezeit.lean`, `PKG/Kosten.lean`, `Fragen/LandarbeitsG.lean`, `Fragen/Nationalrat.lean`,
`AustrianLawLean.lean`, `site/module.md`). Gesetzestext frisch aus dem RIS (Fassung 13. 12. 2026, `tools/ris.py`): LAG 2021 §§ 159, 161, 162, 163
(`NOR40232778` bis `NOR40232782`), PKG § 16a (`NOR40209131`), GOG-NR § 24 (`NOR12017123`) und § 107 (`NOR40223641`); § 26, § 33, § 46 über `tools/zitate.py`
gegen den Kopf von `GOGNR/Fristen.lean`; Landarbeitsordnungen Wien, Salzburg und Tirol aus `.ris-cache/` (`LWI40007710`, `LSB40022632`, `LTI40042448`).
Keine Rechtsprechung neu abgefragt (der PR führt keine neue an; Abfragen stehen in den Dateiköpfen).

## Gesamturteil

**Committen: ja**, mit den unten genannten Änderungen im Arbeitsbaum (eine Klasse 3, mehrere Klasse 4, alle schon eingearbeitet, ganzes Gate grün). Kein Fund der
Klasse 1 oder 2. Die neuen Sätze sind echte Allaussagen (Beweise durch `omega`, Induktion über die Zählung, Fallunterscheidung; `decide` nur bei Beispielen und
bei den ausdrücklich ausgewiesenen Prüfungen an 30 Jahren), die Zahlen stimmen mit dem RIS-Text, keine bestehende Definition ist geändert (die einzigen entfernten
Zeilen in `AustrianLawLean/` und `site/` sind eine Prosazeile unter „Nicht modelliert“ in `LAG/Ruhezeit.lean` und zwei Tabellenzeilen in `site/module.md`, alle
nur erweitert), das Kernlogik-Ratchet steigt nicht (1467 von 1467), es gibt kein `sorry`, kein `native_decide`, kein `axiom`, kein neues `structure`.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 1 | behoben |
| 4 Kleinere Unschärfe | 8 | behoben (4.1 bis 4.6), 4.7 und 4.8 nur beobachtet |

## Achse 1: Zahlen und Normtext gegen das RIS

* **PKG § 16a:** Abs 2 („höchstens 1,0 vH des Unverfallbarkeitsbetrages“, „300 Euro je Unverfallbarkeitsbetrag“), Abs 3 („höchstens 0,5 vH der jeweiligen Deckungsrückstellung“,
  „100 Euro je beitragsfreier Anwartschaft“), Abs 4a („0,55 vH des der Sicherheits-VRG zugeordneten Vermögens“, „pro Geschäftsjahr“), Abs 5 (Valorisierung, Kundmachung der FMA), Abs 6 Satz 2 wörtlich und
  in den Zahlen richtig. Rechnungen: 1,0 vH = Teiler 100 (nicht 50), 0,5 vH = Teiler 200, 0,55 vH = 55/10 000 (nicht 5/1 000). Nachgerechnet: 12 345,67 Euro gibt 123,45 Euro (abgerundet), 1 234,56 Euro gibt
  12,34 Euro, 30 000,00 Euro gibt genau 300,00 Euro, 250 000,00 Euro Vermögen gibt 1 375,00 Euro (137 500 Cent; 137 501 Cent überschritten, `137501 * 10000 > 25000000 * 55`), 25 000 001 Cent bleibt bei 137 500. Die Abrundung auf ganze
  Cent ist als Lesart im Kopf („Annahmen“) und in den neuen Docstrings gekennzeichnet; der Gesetzestext regelt die Rundung nicht.
* **LAG §§ 161 bis 163:** Wortlaut aller Zitate im Kopf stimmt mit dem RIS (Elf Stunden, 19 bis 5 Uhr, 36 Stunden, Samstag 18 Uhr, 24 Stunden, vier Wochen, die dreizehn Feiertage des Abs 7, Abs 8 Satz 3 und 4, Abs 9). § 162: sechs
  Stunden, „eine Ruhepause von mindestens einer halben Stunde“, zwei Viertelstunden nur nach Satz 2. § 159 Abs 3 letzter Satz („drohende Wetterschläge“, „Gefahren für das Vieh“) trägt die Frage zum Unwetter. Wien (§ 61 Wr. LAO), Salzburg (§ 74a)
  und Tirol (§ 77a) nennen in ihren Listen keinen Feiertag über Abs 7 hinaus; die Karfreitagsregelung steht nur in Wien § 61 Abs 1 („Für die Angehörigen der evangelischen Kirchen AB und HB, … gilt auch der Karfreitag als Feiertag“), wie
  in `istFeiertagImLand_ohne_zusatz` angegeben. Zahlenproben: Wochenendruhe ab Samstag 12 Uhr (Minute 720) bis Sonntag 24 Uhr (Minute 2 880) sind 36 Stunden; Beginn 6 Uhr deckt nur die ersten 18 Stunden des Sonntags; Plan 24, 24, 48, 48 gleicht
  12 + 12 Stunden Kürzung durch 12 + 12 Überschreitung aus; die dreizehn Feiertage 2027 (Ostern 28. März: Ostermontag 29. 3., Himmelfahrt 6. 5., Pfingstmontag 17. 5., Fronleichnam 27. 5.) stimmen; 29. 6. kann weder Fronleichnam (spätestens 24. 6.) noch ein anderer Abs-7-Feiertag
  sein, daher gilt `sonstige_nie_abs7_2027_bis_2056` tatsächlich für alle Jahre (siehe 4.7).
* **GOG-NR:** § 24 Abs 2 („innerhalb eines Monates“, „Nach weiteren vier Monaten … jedenfalls ein Bericht“) und § 107 (Liste der Fälle, „gehemmt“) stimmen mit dem RIS vom 13. 12. 2026 überein. Alle neuen Kurzzitate im Kopf von
  `GOGNR/FristenAllaussagen.lean` („binnen sechs Monaten nach Zuweisung“, „innerhalb von acht Wochen nach der Übergabe“, „innerhalb von sechs Monaten nach Zuweisung überreicht“, „binnen vier Wochen“, „innerhalb weiterer vier Wochen“, „binnen zwei Wochen“) sind
  wörtliche Teile der geprüften Zitate im Kopf von `GOGNR/Fristen.lean`. Nachgerechnet: Sommerpause 16. 7. bis 14. 9. = 61 Tage; 12. 6. 2027 + 25 Monate (ohne Pause) = 12. 7. 2029, 800 Tage danach = 20. 8. 2029 (in der Pause, `deckel_mit_sommerpause`);
  7. 10. 2027 ist ein Donnerstag (`wochentag` 3), +28 = 4. 11., +56 = 2. 12.; 31. 1. 2027: zweistufig 28. 2. und 28. 6., fünf Monate 30. 6. (Abstand 2); mit Hemmung (Sommerpause, Zuweisung 10. 7. 2027) zweistufig 10. 2. 2028, Gesamtfrist 9. 2. 2028.
  § 107 nennt § 33 Abs 6 und § 46 Abs 2 nicht, die Aussage „Wochenfristen ohne Hemmung“ für sie ist daher richtig.
* **Zitate:** `python3 tools/zitate.py` über alle sechs geänderten Dateien: dieselben vier Meldungen wie auf `main` (drei Stellen im Kopf von `GOGNR/Fristen.lean`: Materialien und Fachinformation der Parlamentsdirektion, vom Werkzeug nicht
  prüfbar; eine in `LAG/Ruhezeit.lean`: § 166 Abs 5 LAG, Zeilenumbruch im Zitat), keine neue Meldung. Anführungszeichen: „…“ nur bei Normwortlaut; sieben Stellen mit eigenen Wörtern standen in „…“ (4.3).

## Achse 2: Sind es Allaussagen, stimmen die Annahmen

* **`GOGNR/FristenAllaussagen.lean`:** alle Sätze quantifizieren über beliebige gültige Daten ab 2000 (`Brauchbar`) und beliebige tagungsfreie Zeiten `frei`, Beweise durch Induktion über die Zählgrenze, `omega` und
  Fallunterscheidung (`zaehleBis_mindestens`, `zaehleBis_frei_nur_am_deckel`, `endeMitHemmung_ohne_pause`, `endeMitHemmung_nicht_frueher`, `vorberatung_erster_tag`, `vorberatung_verlangbar_gdw`, `verlangbar_mit_hemmung_ohne_hemmung`,
  `berichtsverlangen_letzter_tag`, `wochenfrist_wochentag`, `zweistufig_hoechstens_zwei_tage` mit dem Hilfssatz `tage_vier_monate_spaeter`). `decide +kernel` kommt nur bei Beispielen und den ausdrücklich als Modellgrenze bezeichneten `deckel_*`
  und `…_gehemmt_*` vor. **Richtungstest:** `endeMitHemmung_nicht_frueher` (gehemmtes Ende nie vor dem rechnerischen) richtig, auch an der Zählgrenze, weil dort `min rest f = rest` bleibt; `ende_nie_in_der_pause` sagt richtig „Ende in der Pause nur an der
  Zählgrenze“; `zweistufig_hoechstens_zwei_tage`: zweistufig `≤` fünf Monate `≤` zweistufig + 2, also „nie später, höchstens zwei Tage früher“ (nicht umgekehrt); `zweistufig_gehemmt_spaeter` zeigt die Gegenrichtung mit Hemmung (zweistufig 10. 2., Gesamtfrist 9. 2.); `berichtsverlangen_frueher` benennt die
  fehlende untere Grenze des Modells selbst. Die Zählgrenze von 800 Schritten ist als Grenze des Modells gekennzeichnet (Kopf, Befund, `deckel_*`).
* **`LAG/Ruhezeit.lean`:** `…_gdw`, `schicht_laenge`, `istFeiertagImLand_abs7`, `sonstigerFeiertag_kvErsatz` sind im Kopf als ausgewiesen gekennzeichnet; echte Zusatzaussagen sind `ruhepause_teilung_schadet_nicht`,
  `ruhepause_weitere_pause_schadet_nicht` (Induktion über `filter`/`++`), `schicht_ok_monoton`, `schicht_kuerzung_braucht_ausgleich` (Fehlstunden unter 36 höchstens so groß wie die Überschreitungen: Richtung richtig, bei 36, 36, 36, 60 ist die Kürzung 0 und die Überschreitung 24),
  `wochenendruhe_36h_deckt_sonntag`, `istFeiertagImLand_ohne_zusatz`, `istFeiertagImLand_bestimmt`. Lesarten sind an jeder Stelle gekennzeichnet, an der sie das Ergebnis bestimmen: Ausgleichshöhe `11 − s` (Annahme 2, Frage, Befund), keine Zusammenrechnung kürzerer
  Pausen (Docstring, Befund; in der Antwort der Frage nicht, siehe 3.1), „ganzer Sonntag“ (Docstring, Befund), Satz 3 von Abs 5 (alle vier Wochenruhen mindestens 24 Stunden, sonst Plan abgelehnt). `sonstige_nie_abs7_2027_bis_2056` ist ehrlich als Prüfung von 30 Jahren bezeichnet.
* **`PKG/Kosten.lean`:** `kostenbeitrag_ub_scharf`, `kostenbeitrag_beitragsfrei_scharf` und `verguetung_sicherheits_vrg_groesster` sind richtig (Gleichheit bei `ub = 100 * h` auf beiden Seiten, der Höchstbetrag kürzt „wirklich“ erst ab `100 * (h + 1)` Cent: Docstring stimmt),
  `kostenbeitrag_ub_monoton` und `…_monoton_hoechstbetrag` zeigen die richtige Richtung (mehr Betrag, nie weniger), `beitragsfrei_halber_satz` (`2 * x / 200 = x / 100`) ist ein echter Zusammenhang der beiden Absätze, der Hinweis auf verschiedene Grundbeträge steht dabei. Alle Beispiele nachgerechnet.
* **Keine bestehende Definition geändert** (Diff der entfernten Zeilen geprüft: Prosa, siehe Gesamturteil). Keine neue `structure`, keine `Wertung`, keine Bool-Voreinstellung, `verify/kernlogik.py`: 1467 von 1467, 0 harte Verstöße.

## Klasse 3

**3.1 `Fragen/LandarbeitsG.lean:78` (`frage_ruhepause_zwei_mal_15`): Lesart in der Antwort nicht genannt.** Die Antwort „Nein“ hängt allein an der Lesart, dass kürzere Pausen nicht zusammengezählt werden (`ruhepause_ohne_teilung_gdw`; § 162 Satz 1: „eine Ruhepause
von mindestens einer halben Stunde“, Satz 2 lässt zwei Viertelstunden nur unter Bedingungen zu); die Lesart stand im Docstring des Satzes und im Befund, aber nicht dort, wo der Leser die Antwort liest (AGENTS.md 3: „nennt die Annahme dort, wo der Leser das Ergebnis liest“), und der PR-Text führt die Frage selbst als offen
(„Offene Fragen“). **Behoben:** zwei Sätze in der Antwort (Lesart, Wortlaut, keine Rechtsprechung im RIS gefunden). Siehe Issue-Kandidat 1.

## Klasse 4

**4.1 `sonstigerFeiertag` (`LAG/Ruhezeit.lean`, Datums-Konjunktionen `d.monat == 11 && d.tag == 11` usw.) ungeschützt.** Mutationstest: Alle sieben Mutanten „`&&` durch `||`“ in den Armen Burgenland, Kärnten (zwei), Niederösterreich, Oberösterreich, Steiermark (zwei) überlebten, ebenso „Steiermark
plus 11. November“: Kein Satz und kein Beispiel prüfte einen Tag, der nur im Monat oder nur im Tag mit dem Landesfeiertag übereinstimmt (PAKET.md: jede Schwelle beidseitig; AGENTS 3: Äquivalenz zum Gesetzestext). `istFeiertagImLand_ohne_zusatz` deckt nur Wien, Salzburg, Tirol, die Beispiele nur die Feiertage selbst.
**Behoben:** `sonstigerFeiertag_tabelle` (für jedes Datum: genau dann sonstiger Feiertag, wenn Monat und Tag beide passen; Wien, Salzburg, Tirol nie; als ausgewiesen gekennzeichnet) und ein Beispiel mit Nachbartagen (12. 11., 11. 10., 20. 3., 30. 6., 11. 11., 10. 11.). Alle acht Mutanten danach getötet.

**4.2 § 163 Abs 7: Die Liste der dreizehn Feiertage ist für das LAG nirgends gegen den Wortlaut gestellt.** `feiertage_wie_arg` ist `rfl`, `karfreitag_kein_feiertag_lag` prüft vier Tage. Mutanten in der Abhängigkeit `ARG.Feiertage.istFeiertag` (15. 8., 8. 12., 6. 1. nicht mehr Feiertag)
überlebten im LAG-Modul. Der Befund sagt „dieselben dreizehn“ ohne Satz dazu. **Behoben:** `feiertage_abs7_2027` (alle dreizehn Tage des Jahres 2027 sind Feiertage und im ganzen Jahr 2027 gibt es genau dreizehn; `decide +kernel`, 365 Tage, 4 s). Die drei Mutanten danach getötet.

**4.3 Anführungszeichen „…“ für eigene Wörter statt »…«:** `GOGNR/FristenAllaussagen.lean` („höchstens zwei Tage“ als Zitat der eigenen Kommentarzeile, zweimal; „nie in der Pause“), `LAG/Ruhezeit.lean` („der ganze Sonntag“, „ganz“, „keine Pause“, „weiß das Modell nicht“). **Behoben** (jetzt »…«). Normwortlaut („nach weiteren vier Monaten“,
„höchstens“, „entsprechend“, „anstelle“, „zu fallen“, „innerhalb weiterer vier Wochen“) bleibt in „…“.

**4.4 „Ausgewiesen“ unvollständig gekennzeichnet:** `nachtruhe_ausgleich_summe`, `ruhepause_halbe_stunde_genuegt` (Kopf `LAG/Ruhezeit.lean`) sowie `kostenbeitrag_ub_scharf`, `kostenbeitrag_beitragsfrei_scharf`, `kostenbeitrag_ub_groesster` (`PKG/Kosten.lean`) entfalten im Kern die Definition (`min`, `/`) und standen nicht in der
Liste der ausgewiesenen Sätze, anders als die `…_gdw`. **Behoben** (Kopf und Docstrings; die Aussage „größter Cent-Betrag“ und die scharfe Stelle sind als Kennzeichnung des Ergebnisses von `min` und Abrundung benannt, nicht als neue Rechtsaussage).

**4.5 `LAG/Ruhezeit.lean`, Befund „Allaussagen“, Satz zu `schicht_kuerzung_braucht_ausgleich`:** „durch die Summe der Überschreitungen ausgeglichen“ liest sich wie Gleichheit, der Satz beweist `≤` (Gegenbeispiel 36, 36, 36, 60). **Behoben** („höchstens so groß wie die Summe der Überschreitungen“).

**4.6 `GOGNR/FristenAllaussagen.lean:302` (`vorberatung_erster_tag`):** „für jede tagungsfreie Zeit“ ohne Hinweis, dass das Fristende das von `endeMitHemmung` ist, also mit der Zählgrenze von 800 Schritten; ob an einem Tag der tagungsfreien Zeit selbst verlangt werden kann, sagt der Satz nicht
(`vorberatungVerlangbar` prüft das nicht). **Behoben** (zwei Sätze im Docstring mit Verweis auf `deckel_mit_sommerpause`).

Nur beobachtet, nicht geändert:

**4.7** `sonstige_nie_abs7_2027_bis_2056` ist eine Prüfung an 30 Jahren, gilt aber für alle Jahre: Fronleichnam fällt höchstens auf den 24. Juni (Ostern spätestens 25. April plus 60), Pfingstmontag höchstens auf den 14. Juni, die übrigen Feiertage sind fest und passen auf keinen der fünf Tage; ein Beweis wäre kurz.
Die Datumsliste des Satzes ist von der Definition `sonstigerFeiertag` getrennt (Mutationen der Liste überleben, Mutationen der Definition sind durch die Tabelle getötet). Kein Fehler, nur schwächer als möglich.
**4.8** `wochenendruhe_36h_deckt_sonntag`: Das Konjunkt `b ≤ 1440` ist unter `hb : b ≤ 1080` leer (Mutanten 1440 ± 1 überleben); es gehört zur Lesart „der Sonntag liegt ganz in der Ruhezeit“ und schadet nicht. Der Befund `FristenAllaussagen` sagt „jedes gültige Anfangsdatum“, die Sätze verlangen ab 2000 (der Kopf nennt es). Auf `main` unberührt:
`feiertageBeispiel` (`GOGNR/Fristen.lean`, 26. 10. ± 1 und 1. 11. ± 1) wird von `sitzung_acht_werktage` nicht unterschieden (drei überlebende Mutanten, nicht Teil des PR; die Sitzungsfrist ist im Kopf als nicht bewiesen bezeichnet).

## Mutationstest

Arbeitskopien nur im Scratchpad `…/scratchpad/pr925` (keine Datei im Arbeitsbaum): `A.lean` = `LAG/Ruhezeit` plus neue Fragen, `B.lean` = `PKG/Kosten`, `C.lean` = `GOGNR/Fristen` plus `FristenAllaussagen` plus neue Fragen in einer Datei. Lean nur über `tools/begrenzt.sh lake env lean -M 3072` (`BEGRENZT_MAX=5G`);
Kontrolllauf ohne Mutation in A, B, C: Ausgang 0. Mutiert wurde nur Code außerhalb von Kommentaren und Beweisen (Definitionen, Satzaussagen, Beispiele): jede Zahl um ± 1, jedes `≤`/`<`/`≥`, `&&`/`||`, `==`/`!=`, `min`/`max`, `+`/`-`, `= true`/`= false` einzeln.

* **Mechanisch, Stand des PR:** A 409 von 728, B 116 von 177, C 964 von 1 298 getötet (zusammen **1 489 von 2 203**). Mit meinen Ergänzungen (A neu gezählt, 887 Mutanten): A 510 von 887, zusammen **1 590 von 2 362**.
* **Definitionen:** B 14 von 14, C 109 von 116 (die 7 Überlebenden stehen alle in `naechsterArbeitstag` und `feiertageBeispiel` aus `main`, nicht im PR), A 92 von 99 im Stand des PR (die 7 Überlebenden sind 4.1), **99 von 99 mit meinen Ergänzungen**.
* **Gezielt (111 Mutanten):** B 16 (min/max, Aufrunden und kaufmännische Rundung in Abs 2, 3 und 4a, falsche Prozentsätze, Höchstbetrag oder Prozentsatz ignoriert, Grundbeträge, erfundene Kundmachung, Belastbarkeit je Kostenart); A 47 (Ausgleich `12 − s`, konstanter Ausgleich, Ausnahmegrund invertiert,
  Pausen summiert, Teilung ohne Erlaubnis, Schichtplan ohne 24-Stunden-Minimum, ohne Länge, Maximum statt Summe, Wochenendruhe ohne Sonntag oder ohne Beginn, Landesfeiertage je Land, Vorarlberg, Ersatz durch Kollektivvertrag, Abs 7 nicht beachtet) plus 9 an der Abhängigkeit `ARG.Feiertage.istFeiertag` (acht Tage ändern; als Schattendefinition) plus 7
  an den Landesfeiertagen; C 32 (Zählung: Zweige vertauscht, nie zählen, Pause ignoriert, Zählgrenze 799, `lt`/`le`, `beginn`, acht Wochen nicht gehemmt, Berichtsverlangen mit `lt`, `||`, gehemmt, Bericht 11 Monate, Volksbegehren einstufig oder zweistufig ungehemmt, Untersuchungsausschuss 30 Tage, acht Wochen 60 Tage, Sommerpause, und an der Abhängigkeit `Datum`:
  `plusMonate` ohne Klemmregel, Wochentag um eins verschoben, `folgetag` springt zwei Tage; als Schattendefinitionen, ein Teil der Kills sind dort Beweisbrüche, die meisten `decide`-Gegenbeispiele). **Im Stand des PR überlebten 4 davon** (Steiermark mit 11. 11., und 15. 8., 8. 12., 6. 1. in der Abhängigkeit); alle vier sind durch 4.1 und 4.2 getötet, **111 von 111**. Ein
  weiterer Mutant (Fronleichnam im Schatten um einen Tag verschoben, nur wenn der Folgetag Feiertag ist und der Monat der Juni) ist für alle getesteten Daten äquivalent und nicht mitgezählt.
* **Erklärung der Überlebenden** (714 mechanisch im PR-Stand, dazu 4 gezielte; 772 mechanisch mit meinen Ergänzungen, weil die neuen Beispiele selbst Eingabewerte enthalten; keine in Definitionen außer den genannten): (a) der weit überwiegende Teil sind Verschiebungen eines Eingabewerts in einem `decide`-Beispiel, bei denen die Aussage wahr bleibt (Plateau: 3 000 000 gegen 3 000 001 Cent beim Höchstbetrag, ein Datum, das nicht mehr an der Grenze liegt); die
  Grenzen selbst sind durch die Paare im selben Satz und durch die Allaussagen `…_scharf`, `…_gdw`, `…_letzter_tag` geschützt, deren Mutanten (jeweils die stärkere Aussage) alle getötet sind; (b) Abschwächungen von Allaussagen (`<` statt `≤` in einer Voraussetzung, Konstante nach der falschen Seite verschoben: der Satz wird schwächer, nicht falsch), die zeigen, dass die Originale scharf sind; (c) Zeugen in
  Ungleichungen (`137 501 * 10 000 > 25 000 000 * 55` gilt auch für 137 502); (d) die unter 4.7 und 4.8 genannten. Die meisten Kills sind `decide`-Gegenbeispiele oder `omega`-Fehlschläge; einige sind Beweisbrüche an der Stelle, an der die Definition die Beweisform ändert.

## Gate (Arbeitsbaum nach meinen Änderungen)

`tools/begrenzt.sh lake build AustrianLawLean --wfail`: 0; `verify/check_sources.sh`: 0 (Kernlogik 1 467 von 1 467); `lake env lean verify/Axioms.lean`: 0 (203 401 Deklarationen); `python3 verify/test_ris.py`: 0 (19 Tests); `verify/check_snapshots.sh`: 0; `verify/check_links.sh`: 0;
`python3 verify/kernlogik.py`: 0; `verify/check_seitengroesse.sh`: 0 (`plan.html` Reserve 5 556 Byte, unverändert; `site/befunde.md` und `site/faelle.md` nicht angefasst; `site/module.md` unverändert gegenüber dem PR).

## Issue-Kandidaten

1. **LAG § 162: Sind mehrere kürzere Ruhepausen zusammenzuzählen?** (Auslegungsfrage; das Modell rechnet ohne Zusammenzählung, `LAG.Ruhezeit.ruhepause_ohne_teilung_gdw`, `frage_ruhepause_zwei_mal_15`.) Beispiel: neun Stunden Tagesarbeitszeit, Pausen 20 und 10 Minuten. Zu suchen: Rechtsprechung zu § 11 AZG (gleichlautend „eine Ruhepause von mindestens einer halben Stunde“, dort Satz 2 und 3), Kommentare. Im RIS beim OGH zu LAG 2021 keine Entscheidung gefunden (Abfrage im Kopf).
2. **LAG § 163 Abs 8 Satz 3 und Abs 9: Bleibt die Karfreitagsregelung der Landarbeitsordnungen (Wr. LAO § 61 Abs 1 und gleichlautende) ein »sonstiger Feiertag«?** Das Modell kennt sie nicht (`some false` am Karfreitag); der Kopf nennt die Frage „offen“. Hängt mit der Unwirksamkeit nach Abs 9 und dem Feiertagsentgelt nach § 166 Abs 5 zusammen.
3. **LAG § 163 Abs 1: Heißt „in die der Sonntag zu fallen hat“, dass der ganze Sonntag in der Ruhezeit liegen muss?** Das Modell prüft das getrennt (`sonntagEnthalten`) und rechnet die Folge nur als Lesart (`wochenendruhe_36h_deckt_sonntag`: bei genau 36 Stunden Beginn frühestens Samstag 12 Uhr). Niedrige Dringlichkeit.

Optional, kein Issue nötig: `sonstige_nie_abs7_2027_bis_2056` für alle Jahre beweisen (4.7); die Zählgrenze von 800 Schritten in `GOGNR.Fristen.zaehleBis` durch einen Beweis ersetzen, dass sie bei Fristen bis sechs Monaten und Pausen bis zu 600 Tagen nie erreicht wird (Grenze des Modells, nicht des Gesetzes).

## CORRECTIONS.md-Kandidat

Keine. Es gibt keinen Fund der Klasse 1 oder 2; 3.1 und die Fälle unter Klasse 4 sind Klarstellungen und neue Prüfungen an neuer Prosa des PR, keine Korrektur eines veröffentlichten Ergebnisses.
