# Review (Claude-Subagent, Gemini nicht verfügbar): Lean-Aussagen der Steuern-Allaussagen



Gelesen wurden alle vier neuen Dateien vollständig (nur Lean-Aussagen, Docstrings und Befunde im Kopf; kein Build, kein RIS). Zum Abgleich von Definitionen wurden `EStG/StartUpBeteiligung.lean` und `KommStG/Kommunalsteuer.lean` nachgesehen. Geprüft wurde auf leere oder unerfüllbare Voraussetzungen, `_gdw` ohne echte Äquivalenz, „nie“/„immer“ mit versteckter Hypothese, Sätze, die nur eine Definition entfalten, und Parameter ohne Wirkung.

Ergebnis vorweg: Keine verdrehte Ungleichung und kein direkter Widerspruch gefunden. Alle `_gdw` sind echte Äquivalenzen (`↔`). Jede Hypothese ist durch ein Beispiel im Modul oder im Ausgangsmodul erfüllbar. Kein Parameter ist wirkungslos; `vorAchtz_ja_gdw` mit `_h1 : g.tag ≠ 1` braucht die Voraussetzung wirklich, denn bei Tag 1 ist der Vormonat `offen`.

## Klasse 1 (verdrehte Ungleichung, Rundungsrichtung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

Keine.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

1. **EStG/StartUpBeteiligungAllaussagen.lean, Befund „Begünstigter Teil bei der Zehn-Prozent-Grenze“ zu `beguenstigterTeil_haelt_grenze`:** Der Befund sagt, der begünstigte Teil bringe die Beteiligung „nie über zehn Prozent“. Der Satz hat die Hypothese `v ≤ zehnProzentBp`. Der Docstring nennt sie, der Befund nicht. Bei `v > 10 %` ist der Teil 0, und `v + 0 ≤ 10 %` ist falsch. „Nie“ steht also mit versteckter Hypothese.
2. **ErdgasAbgG/AbgabeAllaussagen.lean, Befund „Rundung“:** Der Befund behauptet, bei mehr Teilmengen verändere die Rundung „entsprechend mehr“, und nennt „zehn Lieferungen zu 1 m³: 70 Cent gegen 66 Cent“. Bewiesen sind nur `rundung_teilung` und `abgabe_teilung_erdgas` für zwei Teile sowie `teilung_teurer` und `teilung_billiger` als Einzelfälle. Es gibt keinen Satz für n Teilmengen, auch kein Beispiel für zehn Lieferungen. Die Zahlen stimmen (10 mal 7 = 70, (66 mal 10 + 5)/10 = 66), sind aber unbelegt.

## Klasse 4 (kleinere Unschärfen)

1. **EStG/KinderzuschlagAllaussagen.lean, `betrag_ohne_grenzbetrag_gegenbeispiel`:** Der Name sagt „Betrag ohne Grenzbetrag“. Bewiesen ist das Gegenteil: Jänner 2028 hat einen Grenzbetrag, aber keinen Betrag (`kinderzuschlagBetrag 2028 1 = none`). Der Docstring ist richtig, der Name verdreht. Vorschlag: `grenzbetrag_ohne_betrag_gegenbeispiel`. Er steht auch im Befund und müsste dort mit umbenannt werden.
2. **EStG/KinderzuschlagAllaussagen.lean, Befund „Zu jedem Monat mit Betrag gibt es einen Grenzbetrag“:** Der Befund sagt, von Jänner bis Juni 2028 gebe es keinen Betrag mehr. Der Satz belegt nur Jänner 2028. Der Rest folgt aus `betrag_isSome_gdw` mit `bescheidjahr_anspruchszeitraum`, steht aber nicht als eigener Satz da. Das ist ein Allsatz mit einem Zahlenbeispiel als Beleg.
3. **EStG/KinderzuschlagAllaussagen.lean, Befund „Bescheidjahr … fällt nie“ zu `bescheidjahr_mono`:** Der Satz verlangt gültige Monate (1 bis 12). Der Befund sagt „fällt mit der Zeit nie“ ohne diese Einschränkung. Dasselbe gilt für „Der Betrag sinkt nie“ (`betrag_mono`). Die Docstrings nennen die Hypothese.
4. **EStG/KinderzuschlagAllaussagen.lean, `vorAchtz_offen_hoechstens_ein_monat`:** Der Satz beweist nur gleiche Monatsnummer. Die Überschrift „höchstens ein Monat“ gilt nur für gültige Monate; bei Monat 13 und Monat 1 des Folgejahres wäre die Monatsnummer gleich. Der Docstring ist genau (zwei offene Monate haben dieselbe Monatsnummer), der Befund spricht von „einem einzigen Monat“.
5. **Sätze, die nur eine Definition entfalten, stehen als Schlüsselsatz in Modultabelle oder Befund.** AGENTS.md 3.2 verlangt, solche Sätze als „ausgewiesen“ zu kennzeichnen und nicht als Schlüsselsatz zu führen.
   - KinderzuschlagAllaussagen: `bescheidjahr_mono` steht in der Modultabelle, der Docstring sagt „ausgewiesen“. `kinderzuschlag_zu_gdw` steht in Tabelle und Befund und ist laut eigenem Docstring eine „Umformung der Definition (ausgewiesen)“. `betrag_mono`, `betrag_nur_drei_werte`, `betrag_durch_zehn`, `grenzbetrag_durch_zehn`, `grenzbetrag_streng_steigend`, `nachzahlung_hoechstens_zwoelf`, `nachzahlung_mono` und `nachzahlung_ab_zwoelf` sind im Docstring „ausgewiesen“, im Befund aber nicht gekennzeichnet (nur der erste Befundpunkt trägt den Vermerk).
   - ErdgasAbgG/AbgabeAllaussagen: `satz_none_gdw`, `satz_nur_vier_werte`, `satz_monoton_zeit`, `satz_biogas_wie_erdgas`, `antrag_gdw`, `faelligkeit_index`, `lieferung_gdw`, `verbrauch_gdw` und `verguetung_gdw` entfalten nur `satz`, `antragRechtzeitig`, `faelligkeit`, `tatbestaende` bzw. `verguetungsgruende` (Beweis: `unfold` plus Fallunterscheidung, `simp` oder `omega`). Sie stehen in Modultabelle und Befund, ohne dass ein Docstring sie als ausgewiesen kennzeichnet.
   - StartUpBeteiligungAllaussagen: `litb_gdw`, `zehnJahresfrist_*_gdw`, `zugeflossen_gdw`, `besteuerungsweg_veranlagung_gdw` und `liegtVor_nein_gdw`/`liegtVor_ja_gdw` sind Entfaltungen mit Fallunterscheidung. Sie stehen in der Modultabelle, ohne dass ein Docstring sie als ausgewiesen kennzeichnet. Nur `alle_ja_gdw` und `unternehmenErfuellt_gdw` sind gekennzeichnet. Das ist eine Frage der Kennzeichnung, nicht der Richtigkeit.
6. **ErdgasAbgG/AbgabeAllaussagen, Befund „Die Absenkung 2022 bis 2024 …“ zu `abgabe_absenkung_millicent` und `absenkung_in_cent_nicht_immer`:** Die Sätze arbeiten mit den Literalen 1196 und 6600 (`abgabe k 1196` gegen `abgabe k 6600`). Die Bindung an `satz` für Erdgas und Biogas in den Jahren 2022 bis 2024 gegen 2025 ist nur durch Beispiele belegt (`satz ⟨2023,1⟩ …`, `satz ⟨2026,1⟩ …`). `satz_konstant_zwischen` und `satz_nur_vier_werte` legen die Werte nicht fest (einen Satz „Zeitraum X hat Wert 1196“ gibt es nicht). Die Klammer „(Erdgas und Biogas)“ im Befund ist deshalb schwächer belegt, als sie klingt.
7. **EStG/StartUpBeteiligungAllaussagen, Befund „Umsatzgrenze“, Schlusssatz „keinen Sprung bei zwölf Monaten“:** `litb_gdw` gilt nur für höchstens 12 Monate, `litb_mono_monate` ist nur Monotonie. Kein Satz sagt, dass die Grenze oberhalb von 12 Monaten gleich der bei 12 Monaten ist (das Modell tut das nach der Notiz „aliquotiert nur unter zwölf Monaten“). Monotonie schließt einen Sprung nach oben nicht aus. Das Beispiel prüft 13 Monate nur mit 4000000001 (nein), nicht mit 4000000000 (ja).
8. **EStG/StartUpBeteiligungAllaussagen, `litb_anti_umsatz`:** Der Docstring sagt „Gilt sie für `u'`“, aber `u'` kommt in der Aussage nicht vor. Gemeint ist `{ u with umsatzerloeseCent := x' }`. Rein sprachlich.
9. **KommStG/SteuerAllaussagen.lean, `abzug_von_der_steuer_waere_negativ`:** Der Satz `110000 * 3 / 100 < 109500` ist eine Rechnung mit Literalen und kommt ohne `steuer` aus. Er prüft keine Eigenschaft des Modells und taugt nur als Rechenbeleg zum Wortlaut-Argument. Der Docstring nennt das ehrlich („spricht dagegen, schließt nicht aus“).

## Geprüft und ohne Fund

- Hypothesen erfüllbar, Beispiele vorhanden oder im Modul ableitbar: `litb_gdw`, `dreiJahre_mono`, `festerSatz_mono_zufluss` (letzte zwei nur über die späteren `example`-Fälle plausibel erfüllbar), `kinderzuschlag_*_gdw`, `verheizen_wasserstoff_gdw_kundmachung`, `kundmachung_aendert_nichts_bestehendes`, `ausschuettung_anti_quote`.
- `_gdw`-Namen sind durchweg echte Äquivalenzen. `haftender_nie_schuldner` und `treibstoff_nie_verguetet` sind echte Allsätze (die zweite mit der Voraussetzung `zweck = treibstoff` als Gegenstand der Aussage).
- Zahlenproben nachgerechnet und stimmig: KommStG (109533, Lücke 1095/4380, Sprung 3285, 2190 gegen 8760), StartUp (33/160, 165k bei 800k), Erdgas (`(66k+5)/10`, 14 gegen 13 Cent, 3 gegen 4 Cent), Kinderzuschlag (Intervall `[E-5, E+5)` aus `valorisiere_nah`).
- `fest_und_rest`: Der Befund sagt „stets den ganzen Vorteil“. Beim zweiten Fall (kein fester Satz) ist es `tarifBasisCent = v`. Das passt zum Docstring und ist keine Abweichung.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 9

## Erledigung

Keine Klasse 1 oder 2. Die zwei Klasse-3-Funde (Hypothese `v ≤ zehnProzentBp` im Befund, nicht bewiesene Aussage zu zehn Lieferungen) sind in den Lesarten-Abschnitten der Modulköpfe klargestellt; Klasse 4 bleibt als Hinweis.
