# Review (Claude-Subagent, Gemini nicht verfügbar): Steuern-Allaussagen EStG, KommStG, ErdgasAbgG, gegen den Gesetzestext



Prüfumfang: `AustrianLawLean/EStG/StartUpBeteiligungAllaussagen.lean`, `EStG/KinderzuschlagAllaussagen.lean`, `KommStG/SteuerAllaussagen.lean`,
`ErdgasAbgG/AbgabeAllaussagen.lean`, `Fragen/StartUpBeteiligung.lean`, `Fragen/Kinderzuschlag.lean`, `Fragen/KommunalsteuerAllaussagen.lean`,
`Fragen/Erdgasabgabe.lean`, gegen die Normtexte in `.ris-cache/` (NOR40258475, NOR40274904, NOR40025065, NOR40259170, NOR40254822/24/25, NOR40258751/52, NOR40218273)
und die Basismodule. Kein Lean-Lauf, kein Netz. Nachgerechnet und bestätigt (kein Fund): alle Grenzen und Richtungen der Sätze und der Fragen-Antworten
(litb 26 666 666 Cent bei acht Monaten, Zehnjahresfrist 2030 ja und 2031 nein, 20,625 % und 800-Cent-Schärfe, Rundung `(66k+5)/10`, Grenzbetrag inklusive,
Bescheidjahr, 60 / 61,60 / 63,70 Euro, Grenzbeträge 25 725 / 26 419,60 / 27 317,90 Euro, Satz 1 196 / 6 600 / 380 / 2 100 Millicent, Mai 2022 bis Dezember 2024,
Fälligkeit zwei Monate später, Antragsfrist Folgejahr, Zitate in den Köpfen gegen den Cache). Keine verdrehte Ungleichung, keine falsche Rundungsrichtung gefunden.

## Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Keine.

## Klasse 2 (direkter sachlicher Widerspruch Text/Default/Rechnung gegen Prosa)

Keine.

## Klasse 3 (überzogene Behauptung, nicht mitbewiesener Teil, fest verdrahtete Lesart)

1. **`KommStG/SteuerAllaussagen.lean`: `steuer_null_gdw`, `steuer_ab_grenze_abgerundet`, Befund „Steuerfrei bis 1 095,33 Euro“, `Fragen/KommunalsteuerAllaussagen.lean`: `frage_steuerfrei`.**
   Die Abrundung auf volle Cent ist als Lesart genannt („§ 9 sagt nichts zur Rundung“), aber das Repository selbst führt in `Energieabgaben/Gemeinsam.lean`
   § 204 BAO wörtlich an (Abs 1: „Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden“, Abs 2: für die Selbstberechnung „sinngemäß“). Die Kommunalsteuer
   wird selbst berechnet (§ 11, vom Modul als „nicht modelliert“ geführt). Das Modul nennt die Konkurrenznorm nicht und zeigt den Unterschied nicht an einem Satz
   (Regel „Offene Lesarten nicht im Code entscheiden“). Gegenbeispiel: Mit kaufmännischer Rundung ist die Steuer bis 109 516 Cent null (16 mal 3 / 100 = 0,48 Cent) und ab 109 517 Cent
   ein Cent; die Überschrift „Steuerfrei bis 1 095,33 Euro“ und die Schranken `3 * b < 100 * steuer + 100` gelten dort nicht. Die Frage-Antwort („Nein … bis 1 095,33 Euro“)
   hängt an derselben Lesart (für 1 095 Euro selbst bleibt „Nein“ in beiden Lesarten richtig). Vorschlag: § 204 BAO nennen, den Unterschied als Satz oder Beispiel zeigen,
   oder die Rundung als Parameter führen.
2. **`EStG/StartUpBeteiligungAllaussagen.lean`: `litb_mono_monate` („auch über zwölf“), Befund „ein längeres Wirtschaftsjahr erlaubt nie weniger“, Beispiel mit 13 Monaten (`… wirtschaftsjahrMonate := 13, umsatzerloeseCent := 4000000001 } = false`).**
   § 67a Abs 2 Z 2 letzter Satz: „Der Wert gemäß lit. b ist bei Vorliegen eines nicht zwölf Kalendermonate umfassenden Wirtschaftsjahres zu aliquotieren.“ Der Text nennt auch längere Jahre.
   Das Basismodell (`litb`) aliquotiert nur unter zwölf Monaten (in „Nicht modelliert“ erwähnt, aber nicht als Lesart ausgewiesen). Das Beispiel legt für 13 Monate „nein“ fest und der Satz
   „keine Sprünge, nie weniger“ stellt das Modellverhalten als Ergebnis dar; nach dem Wortlaut wäre die Grenze bei 13 Monaten höher (40 Mio mal 13/12). Kein Beispiel soll ein Ergebnis festlegen,
   das der Text offen lässt. Vorschlag: Beispiel streichen oder als „Modell, nicht Text“ kennzeichnen, im Befund die Lesart nennen.
3. **`ErdgasAbgG/AbgabeAllaussagen.lean`: `tatbestaende_ausserhalb`, Befund „Außerhalb des Steuergebiets entsteht nie ein Tatbestand“, `verbrauch_gdw`.**
   Das hängt an Annahme 3 des Basismoduls („im Steuergebiet“ am Ende der Z 2 gilt für beide Alternativen). Im Wortlaut (§ 1 Abs 1 Z 2: „Der Verbrauch von Erdgas durch Erdgasunternehmen sowie der Verbrauch von selbst hergestelltem
   oder in das Steuergebiet verbrachtem Erdgas im Steuergebiet“) steht „im Steuergebiet“ nur hinter der zweiten Alternative; die Bezugsfrage ist offen (Regel „Bedingungswörter und Bezug genau lesen“).
   Das neue Modul nennt diese Lesart weder im Kopf noch im Befund noch im Docstring und formuliert mit „nie“ und „für jeden Sachverhalt“. Vorschlag: „im Modell (Lesart: …)“ im Befund und im Docstring.
4. **`EStG/StartUpBeteiligungAllaussagen.lean`: `vorteil_null_gdw`, `vorteil_mono` (Docstring: „Die Zahlungen nach Abs 2 Z 1 mindern den Vorteil“).**
   Wortlaut Abs 4 Z 1: „… in allen anderen Fällen nach dem gemeinen Wert in dem nach Abs. 3 maßgeblichen Zeitpunkt; der gemeine Wert gilt in weiterer Folge als Anschaffungskosten und ist um Zahlungen gemäß Abs. 2 Z 1 zu vermindern.“
   Grammatisch ist Subjekt der Verminderung „der gemeine Wert“ (zweiter Strich); das Basismodell mindert auch den Veräußerungserlös und zieht bei den Anschaffungskosten (`anschaffungskosten`) nichts ab.
   Die Bezugsgröße der Verminderung ist eine Lesart; die neuen Sätze (Null-Fall `Erlös ≤ Zahlungen`) stellen sie ohne Hinweis als Ergebnis dar. Mit Vorbehalt gemeldet (der Basis-Kopf zitiert den Schlussteil, nennt aber keine Lesart).
5. **`EStG/KinderzuschlagAllaussagen.lean`: `betragOffen_vor_nein`, Befund „Grenze des Modells“.**
   Ehrlich dokumentiert, aber ungelöst: Ein feststehender Ausschluss (kein Kinderabsetzbetrag, Alter ab 18) ergibt bei fehlendem Betrag `betragOffen`, nicht `stehtNichtZu`. AGENTS 3.2 verlangt für einen
   offenen Ergebnistyp, der den Grund trägt, eine `…W`-Sicht („Feststehend schlägt offen gilt für die praktische Antwort“). Das Modul berührt `kinderzuschlag` (zwei vollständige „gdw“-Sätze), fügt die Sicht aber nicht hinzu
   und baut den Bestand nicht ab. Vorschlag: `kinderzuschlagW` (oder gleichwertig) mit einem Satz, dass feststehendes „nein“ vor `betragOffen` gilt.

## Klasse 4 (kleinere Unschärfen)

1. **Entfaltungssätze nicht als ausgewiesen gekennzeichnet, aber als Schlüsselsatz geführt** (Regel: Sätze, die nur eine Definition entfalten, sind im Docstring als ausgewiesen zu kennzeichnen und stehen nicht in Modultabelle oder Befund).
   - `StartUpBeteiligungAllaussagen`: `zugeflossen_gdw`, `besteuerungsweg_veranlagung_gdw` (beide in der Modultabelle), `festerSatz_tod`, `festerSatz_beendigung`, `festerSatz_uebrige` (im Befund „`festerSatz_*`“), `besteuerungsweg_bestehend`,
     `vorteil_veraeusserung`, `vorteil_sonst`; `unternehmenErfuellt_gdw` und `alle_ja_gdw` sind dagegen ausgewiesen (Vorbild).
   - `ErdgasAbgG/AbgabeAllaussagen`: `antrag_gdw`, `antrag_scharf`, `verguetung_gdw`, `lieferung_gdw`, `verbrauch_gdw`, `faelligkeit_index`, `haftender_gdw`, `haftender_nie_schuldner` (in der Modultabelle bzw. im Befund) entfalten `antragRechtzeitig`, `verguetungsgruende`, `tatbestaende`, `faelligkeit`, `haftender`, `schuldner` ohne Kennzeichnung.
2. **`StartUpBeteiligungAllaussagen`: `fest_und_rest`** („Die Aufteilung verliert keinen Cent“; Befund „ergeben im Modell stets den ganzen Vorteil“) ist wegen `tarifBasisCent := v - festBasisCent v` tautologisch und trägt die Lesart „übrige 25 % nach Abs 10“. Die Lesart ist genannt (gut), der Satz sollte aber als Entfaltung ausgewiesen sein und im Befund nicht als Ergebnis stehen.
3. **`StartUpBeteiligungAllaussagen`: `festerSatz_beendigung`** („der Zuflusstag … spielt keine Rolle“): Für `anlass = .beendigung` mit `dienstverhaeltnisEnde = none` (im Modell darstellbar, widersprüchlich) liest `zweiJahreGedauert` den `zuflussTag`; der Satz selbst (Gleichheit mit `zweiJahreGedauert f`) stimmt, der Docstring-Zusatz gilt nur für Fälle mit gesetztem Ende.
4. **`StartUpBeteiligungAllaussagen`: `besteuerungsweg_veranlagung_gdw`**: Ein Zufluss am letzten Tag des Dienstverhältnisses gilt als „nicht nach Beendigung“ (`Datum.lt e zuflussTag`); das ist im neuen Modul nicht als Lesart genannt (Abs 4 Z 3: „erst nach Beendigung des Dienstverhältnisses zufließt“).
5. **`KommStG/SteuerAllaussagen.lean`: `aufteilung`, Befund „Aufteilen auf mehrere Unternehmen kann die Steuer senken, erhöht sie nie“**: Bewiesen ist nur der Fall zweier Unternehmen (`steuer a + steuer b ≤ steuer (a + b)`); „mehrere“ folgt durch Induktion, ist aber nicht eigens bewiesen. „zwei Unternehmen“ schreiben oder die Verallgemeinerung beweisen.
6. **`ErdgasAbgG/AbgabeAllaussagen.lean`: `haftender_gdw`** („genau bei Verwendung des Netzes gegen Entgelt“): § 4 Abs 2 verlangt zusätzlich Lieferung im Steuergebiet oder Verbringung in das Steuergebiet und Entnahme aus dem Netz dieses Betreibers. Das „genau“ gilt nur für den Eingabewert `netzGegenEntgelt` des Modells; die weiteren Voraussetzungen sollten im Docstring als Annahme stehen.
7. **`Fragen/Kinderzuschlag.lean`: `frage_weniger_einkuenfte`**: Die Antwort ist allquantifiziert („Wer bei höherem Gesamtbetrag … Anspruch hat, hat ihn bei niedrigeren Einkünften“) und nennt `kinderzuschlag_mono_einkuenfte`, der Fragen-Satz selbst beweist aber nur den Einzelfall `kinderzuschlag {beispiel with gesamtbetragEinkuenfte := 2000000} = .zu 6160`. Ebenso `frage_achtzehn_geburtstag` (nur Alterbedingung, nicht der Anspruch insgesamt; die Antwort sagt „im Modell die Altersbedingung“, ausreichend) und `frage_satz_jaenner` (Einzelwerte; Allsatz im Text mit Verweis, Annahme genannt). Besser den Allsatz im Fragen-Theorem mitführen.
8. **`ErdgasAbgG`, Fälligkeit/Antrag**: `antrag_vor_verwendung` hält die Lücke ehrlich fest (ein Antrag vor der Verwendung gilt als rechtzeitig); die Fälligkeit rechnet nur den Monat, der 15. ist kein Tag im Modell (kein Kalender, keine Verschiebung). Das steht im Gemeinsam-Modul als „nicht modelliert“, im Befund „Antrag und Fälligkeit für jedes Jahr und jeden Monat“ aber nicht; ein Halbsatz „nur Monat, nicht Tag“ genügt.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 5, Klasse 4: 8

## Erledigung

Keine Klasse 1 oder 2. Klasse 3: Die Lesarten (Abrundung gegen § 204 BAO, Wirtschaftsjahr über zwölf Monate, Ortsangabe in § 1 Abs 1 Z 2 ErdgasAbgG, Abzug nach § 67a Abs 4 Z 1) stehen jetzt als Lesart im Kopf des jeweiligen Moduls; die fehlende `…W`-Sicht beim Kinderzuschlag ist Grenze des Ausgangsmoduls und im Kopf genannt, nicht geändert. Klasse 4: nicht geändert, soweit Prosa; Entfaltungssätze tragen im Docstring den Vermerk „ausgewiesen“ (für `StartUpBeteiligungAllaussagen` und `AbgabeAllaussagen` erst mit dem Nachtrag unten).

## Nachtrag (Endprüfung vor dem PR)

Gegen den Gesetzestext (§ 67a und § 104 EStG, § 9 KommStG, §§ 3, 5, 6, 8 ErdgasAbgG im Zwischenspeicher) und die Diffs noch einmal gelesen:

* `site/befunde.md`, Kinderzuschlag: Dort stand noch „der Betrag steigt nie“, obwohl `betrag_mono` „sinkt nie“ beweist (Klasse 1 aus `reviews/2026-12-16-estg-kinderzuschlag-allaussagen.md`, im Modul schon berichtigt, im Befund nicht). Berichtigt; „offen“ dort auf `lesartOffen` eingegrenzt, weil `betragOffen` ebenfalls offen ist.
* ErdgasAbgG, `satz_monoton_zeit`, Befund im Kopf und in `site/befunde.md`: „Der Satz nimmt nie ab“ gilt nur ab Mai 2022 (davor rechnet das Modell nicht; für Vorgänge nach dem 30. April 2022 senkte § 8 Abs 6 den Satz von 0,066 auf 0,01196 Euro je m³). Eingeschränkt.
* Klasse 4, Punkte 1, 3, 4, 5, 6: Entfaltungssätze in `StartUpBeteiligungAllaussagen` und `AbgabeAllaussagen` als ausgewiesen gekennzeichnet und aus den Modultabellen genommen (ebenso `kinderzuschlag_zu_gdw` und `bescheidjahr_mono`); `festerSatz_beendigung` nennt den Fall ohne eingetragenes Ende, `besteuerungsweg_veranlagung_gdw` die Lesart zum Zufluss am letzten Tag, `haftender_gdw` die übrigen Voraussetzungen des § 4 Abs 2 als Annahme; KommStG-Befund „zwei Unternehmen“ statt „mehrere“.
* KommStG: Auch `aufteilung` hängt an der Lesart Abrundung (mit kaufmännischer Rundung bei zweimal 146 050 Cent 87,64 gegen 87,63 Euro); im Kopf und im Docstring ergänzt.
* Stand: `KommStG/SteuerAllaussagen.lean` bei § 9 KommStG eingetragen.


## Review und Fix (18. 12. 2026, PR #1164)

Review: `reviews/2026-12-18-pr1164-review.md` (Urteil „nach Fixes mergen“; eine Muss-Stelle, acht Soll-, zehn Kann-Punkte). Die Fixes stehen in einem eigenen Review-Commit; die Erledigung je Punkt steht am Ende des Reviews.

* **M1 (Antragsfrist § 6 Abs 6 ErdgasAbgG):** „für jede Verwendung verspätet“ und „nie“ sind gestrichen; die Sätze `antrag_gdw` und `antrag_scharf` sind als Jahresgranularität ohne Fristverschiebung gekennzeichnet. Neu `antragEnde` und `antragRechtzeitigAm` über `Grundlagen.Fristende` (Fristfunktion als Eingabe), `antrag_ende_nie_vor_31_12` und `antrag_ende_sonntag_2028`: Bei Ende am Sonntag, 31. 12. 2028, ist ein Antrag am 2. 1. 2029 ohne Verschiebung verspätet, nach § 108 Abs 3 BAO und nach Art 5 EuFrÜb rechtzeitig. Welche Regel die Frist erfasst, ist offene Lesart (Rechtsprechung nicht gesucht). Noch offen: `antragRechtzeitig` im Bestand (`Energieabgaben.Gemeinsam`, auch ElAbgG und KohleAbgG) auf `Fristende` umstellen; das gehört in ein eigenes Issue.
* **Soll- und Kann-Punkte:** S1 bis S8 und K1 bis K5, K7 bis K9 behoben (Einzelheiten im Review). Nicht geändert: K6 (Stand-Notizen im Bestand). Der Stand wurde nur über `tools/integrieren.py --eintraege` ergänzt. Eine `…W`-Sicht beim Kinderzuschlag (K9) fehlt weiter; sie gehört in ein eigenes Issue.
* **Geprüft:** `lake build` je geänderter Modul (acht Module, grün), `tools/stellen.py --streng` (keine Opt-in-Module), `tools/hinweise.py` (0 Fehler, 0 Hinweise), `tools/zitate.py` (OK), `tools/module_erzeugen.py --pruefen` (OK), `verify/check_sources.sh` (OK). Mutation (K10) nur für `antragEnde`: 7 von 8 gültigen Mutanten getötet; der überlebende (Karfreitags-Wertung `.ja` statt `.offen`) ist hier ohne Wirkung, weil der 31. Dezember nie Karfreitag ist. Für die übrigen Module ist keine Mutation gelaufen (nicht geändert). Kein Gate, kein Vollbau, kein npm.

## Gate (18. 12. 2026)

Volles Gate nach dem Review-Commit grün (19 Spalten 0).
