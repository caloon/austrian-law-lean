Gemini nicht verfügbar.

# Semantische Prüfung: Allaussagen EisbBFG-Zeitkarte, Gartenhaus-Grenzen, WKlG-Nachtrag

Geprüft (nur lesend, offline gegen `.ris-cache/`): `EisbBFG/ZeitkarteAllaussagen.lean`, `Fragen/Zeitkarte.lean`,
`Bauordnung/GartenhausGrenzen.lean`, `Fragen/BauenGrenzen.lean`, die Änderungen in `WKlG/Bebauung.lean` und
`WKlG/Verfahren.lean` sowie die schon beiliegenden Reviews (`2026-12-15-wklg-nachtrag-1047`,
`2026-12-16-bauordnung-gartenhaus-freigrenzen`, `2026-12-16-eisbbfg-zeitkarte-allaussagen`). Kein RIS-Abruf, kein Build.
Die Wortlaute stammen aus `NOR40263470`, `NOR40263471`, `NOR40263482` (Cache-Fassung 1. 1. 2025; das im Kopf genannte
Fassungsdatum 10. Dezember 2026 ist offline nicht nachprüfbar).

## Gesamteinschätzung

Die Sätze beweisen, was ihre Docstrings sagen. Ungleichungsrichtungen, „genau dann“ und Allquantoren stimmen, die
Hypothesen sind erfüllbar (jeweils ein Beispiel). Alle „…“-Zitate stehen wörtlich im Normtext: „Beträge von 1 bis 25 Cent
sowie von 51 bis 75 Cent“, „mindestens 10%“, „kann … geltend gemacht werden“, „unter vier Euro pro Person“,
„können … ausgeschlossen werden“. Es gibt keine Klasse-1-Funde.

Von Hand nachgerechnet:
* `runde50Cent_abstand`: Abrunden höchstens 25 (Rest 1 bis 25), Aufrunden höchstens 24 (Rest 26 bis 49). Die Behauptung
  „Schranken plus Teilbarkeit legen das Ergebnis fest“ stimmt, denn ein Fenster `[c-25, c+24]` enthält genau ein Vielfaches von 50.
* `runde50Cent_null_gdw`: `c ≤ 25` ist richtig. 50 ergibt 50, nicht 0.
* `monatsEntschaedigungCent_null_gdw`: `⌊⌊b/l⌋/10⌋ ≤ 25 ↔ ⌊b/l⌋ < 260` stimmt.
* `unaufgefordert_gdw_ab_sechs_monate` und `bagatell_null_oder_mindestens_400`: richtig für beide Lesarten, auch bei
  null verfehlten Monaten.
* `einzelmonat_nie_mehr_als_gesamtbetrag`: richtig, das Gegenbeispiel (0 gegen 600 Cent) zeigt, dass die Ungleichung strikt sein kann.
* Gartenhaus: Jede `grenze_*`-Aussage deckt sich mit der Definition im jeweiligen Querschnitt. Die Höhen- und Seitenwerte
  (Wien 250, NÖ 300, Sbg Seite 400, Tirol 280, Vbg/Ktn 350) tragen `hoehe_seite_ohne_einfluss` mit `h ≤ 250`, `s ≤ 300`.
* WKlG: `ausgang` prüft jetzt Untersagung, Versagung, fehlende Zustimmung, Unwirksamkeit und Fiktion in dieser Reihenfolge.
  Die Beispiele 14. 6. 2027 (`schwebend`) und 15. 6. 2027 (`unvollstaendig`) stimmen mit `plusMonate ⟨2027,3,15⟩ 3` überein.
  Die Huetten- und Wohnhausbeispiele (fünf Merkmale; Feldreihenfolge `freistehend, fensterlos, unterkellert`) stimmen.

## Klasse 1 (verdrehte Ungleichung, Rundungsrichtung, falsches Ergebnis)

Keine Funde.

## Klasse 2 (Aussage in Prosa oder Frage reicht weiter als der Beweis)

1. **`Fragen/BauenGrenzen.lean`, `frage_fuenfundvierzig_quadratmeter`.** Die Antwort beginnt mit „Nein (im Modell)“ und sagt
   „Über 40 m² verlangt jedes der neun Länder die Baubewilligung“. Der Satz `ueber_40_qm_immer_bewilligung` liefert im Burgenland
   aber `none` (das Modell weiß es nicht). Der Nachsatz räumt das ein; die Eröffnung und „jedes der neun Länder“ widersprechen ihm.
   Für das Burgenland ist „Nein“ nicht bewiesen, dort steht nur „offen“. Das ist der Umkehrschluss „Schweigen gleich nein“
   (AGENTS.md 3.2). Vorschlag: „Nein in acht Ländern; im Burgenland offen (`none`)“. Der Satz selbst (Folgerung nur für
   `some v`) ist in Ordnung, der Befundtitel „kein Land etwas Milderes“ im Modulkopf ebenfalls erst nach dem Zusatz im Text.

## Klasse 3 (fehlende Annahme, Lesart oder Beispiel gegen die Kernlogik-Regeln)

1. **`EisbBFG/ZeitkarteAllaussagen.lean`, `monatsEntschaedigungCent_null_gdw` und das Beispiel 259/260.** Das Modell schneidet
   den Cent-Bruchteil vor dem Runden ab (`⌊⌊b/l⌋/10⌋`). Der Wortlaut „mindestens 10%“ mit „Beträge von 1 bis 25 Cent
   … abgerundet“ lässt offen, ob 25,9 Cent als „1 bis 25“ gelten (dann 0) oder unter „alle anderen“ fallen (dann 50). Die
   Lesart ist im Docstring benannt, aber kein Satz und kein Beispiel zeigt den Unterschied. Im Gegenteil: Das Beispiel
   `⟨1, 259, 1, true⟩ = 0` legt genau ein Ergebnis fest, das der Text offen lässt. Dasselbe gilt für das Abschneiden von
   `bahnanteilCent / laufzeitMonate` (2599 Cent bei 10 Monaten ergeben 259,9 Cent). Die Regel zu offenen Lesarten (AGENTS.md 3.2:
   „ein Satz den Unterschied an einem Beispiel zeigt“) ist nicht erfüllt. Vorschlag: ein `example`, das 255 bis 259 Cent
   ausdrücklich als „Lesart: Abschneiden, bei genauer Rechnung 50“ ausweist, und die Nullgrenze im Befund als
   „im Modell 260, bei genauer Rechnung 251“ nennen.
2. **`WKlG/Verfahren.lean`, `untersagungsfristEnde`, `ausgang`, `zustimmung_am_fristende`.** Die neue Zeitabhängigkeit
   („erst ab dem Fristende maßgeblich“) hängt am Fristende `plusMonate vorlage 3`. Das Ende wird nicht über die
   Kalender-Bausteine (`Grundlagen/Fristende.lean`) gerechnet und der Rahmen der Verschiebung (§ 33 Abs 2 AVG) ist nicht
   Parameter, sondern im Kopf als „verschiebt nicht (Lesart)“ festgeschrieben. Ein Grenzfall mit Fristende auf Wochenende
   oder Feiertag fehlt (15. 6. 2027 ist ein Dienstag). Die neuen Beispiele setzen damit eine Lesart fest, die nicht an einem
   Beispiel mit Verschiebung gezeigt wird. Der Stand ist vorbestehend und im Kopf offengelegt; wegen der Änderung hier berührt
   und nach der Regel zu Fristen (Rahmen, Beginn, Richtung) nachzuziehen oder als eigenes Issue zu führen.

## Klasse 4 (kleinere Unschärfen)

1. **Definitionsentfaltungen als Schlüsselsatz.** Die Modultabellen führen `unaufgefordert_gdw_ab_sechs_monate` (Eisb),
   `grenze_wien` (Gartenhaus) und `zustimmung_am_fristende` (WKlG, dort immerhin als „Ausgewiesen“ gekennzeichnet) als
   Beispielsätze. Die ersten beiden entfalten nur die Definition (`unfold`/`simp only`). Bei `unaufgefordert_gdw_ab_sechs_monate`
   fehlt der Docstring-Vermerk „Ausgewiesen“ ganz, bei den `grenze_*` steht er (aber `grenze_wien` bleibt Schlüsselsatz in der
   Tabelle). Besser als Schlüsselsatz: `streifen_10_bis_12`, `ueber_40_qm_immer_bewilligung`, `einzelmonat_nie_mehr_als_gesamtbetrag`.
2. **`zustimmung_am_fristende`: Voraussetzung `hf` zu stark für den Vorlage-Fall.** Der Docstring sagt „fehlt sie bei der Vorlage
   … gilt der Bau nie als bewilligt“; der Satz verlangt für beide Fälle `stichtag ≥ Fristende`. Für `zustimmungBeiVorlage = false` gilt
   die Folgerung nach der Definition an jedem Stichtag (siehe Docstring von `ausgang`), wird aber nur in einem `decide`-Beispiel für
   den 1. 8. 2027 gezeigt. Die frühere Allaussage ist damit für diesen Fall verloren gegangen. Vorschlag: zwei Sätze
   (Vorlage ohne `hf`, Fristende mit `hf`).
3. **`fehlende_zustimmung_vor_fristende_schwebend`: `hw` ist überflüssig, der Satz nennt nur den Fall ohne Baubeginn.** Vor dem
   Fristende ist `einreichungWirksam v stichtag none none` schon aus `hf` ableitbar (zwei Jahre ab Vorlage). Mit Baubeginn
   liefert `ausgang` ebenfalls `schwebend`, der Satz sagt das nicht. Kein Fehler, nur schwächer als das Modell.
4. **`Fragen/BauenGrenzen.lean`, `frage_elf_quadratmeter`.** Die Frage lautet „ohne Baubewilligung, Anzeige oder Mitteilung“.
   Die Antwort „Ja … in Wien, Salzburg, Oberösterreich, Tirol; Nein in Niederösterreich“ nennt dann Steiermark, Kärnten, Burgenland
   („genügt eine Mitteilung“) und Vorarlberg (Anzeige) als Zusatz. Für diese Länder ist die Antwort auf die gestellte Frage ebenfalls
   „Nein“. Vorschlag: sie in den „Nein“-Satz aufnehmen.
5. **`Bauordnung/GartenhausGrenzen.lean`, Kopf.** Der Befund `nie_frei_in_vier_laendern` steht zweimal (einmal als Teil
   „Die Grenzen sind scharf“, einmal eigener Punkt, dazwischen eine Leerzeile). Der Punkt „Höhe und Seite ändern in diesem
   Bereich nichts“ gehört zu den Annahmen; der Titel „nichts“ gilt nur bis 2,50 m und 3 m (steht im Text).
6. **`EisbBFG/ZeitkarteAllaussagen.lean`.** Der Befund zu `unaufgefordert_gdw_ab_sechs_monate` sagt „für jede Karte und beide
   Einstellungen der Bagatellgrenze“. Für Laufzeit 6 und mehr kommt die Bagatellgrenze im Modell nie zur Anwendung (kein Satz sagt,
   dass das für § 4 Abs 5 aus dem Text folgt, das Ausgangsmodul tut es per `ab_sechs_monaten_keine_bagatellgrenze`). Ein
   Verweis darauf im Kopf hilft dem Leser.
7. **`WKlG/Bebauung.lean`, `wohnhaus_ohne_aufenthaltsraum`.** Die Lesart ist gekennzeichnet und das Beispiel zeigt den
   Unterschied. Das Ergebnis `keineZulaessigeArt` (statt „nicht modelliert“) für ständiges Wohnen ohne Aufenthaltsraum ist
   die Lesart; der Docstring sollte sagen, dass der Text von Abs 8 nur die Definition des Kleingartenwohnhauses nennt und die
   Zulässigkeit anderer Wohngebäude nicht ausdrücklich ausschließt.

## Nicht beanstandet

* Fristen: Kein neuer Satz rechnet Fristen von Hand; die WKlG-Beispiele nutzen `untersagungsfristEnde`.
* Schweigen: Burgenland `none` bleibt `none` in allen Sätzen; kein `false`/`.nein` für fehlende Regelung.
* Zitatformen: Rechtssatz VwGH 2006/05/0265 steht als Analogie (ältere Fassung, Z 1 gegenüber Z 1a) gekennzeichnet.
* Die Korrekturenzeile in `CORRECTIONS.md` nennt alt und neu richtig.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, `frage_fuenfundvierzig_quadratmeter` | Antwort umformuliert: „Nein“ nur für die acht Länder mit Antwort, das Burgenland bleibt `none` (weder „Nein“ noch „frei“). |
| Klasse 3.1, Lesart Abschneiden | Beispiel in `EisbBFG/ZeitkarteAllaussagen.lean` ergänzt, das 259 Cent (Modell 0) gegen die genaue Rechnung (50) zeigt, Nullgrenze 260 gegen 251 im Docstring. |
| Klasse 3.2, Fristende über `plusMonate` | Vorbestehende, im Kopf offengelegte Lesart; nicht geändert. Steht unter „Offene Fragen“ im PR-Text. |
| Klasse 4.1, Entfaltungen als Schlüsselsatz | Modultabellen: `grenze_wien` durch `nie_frei_in_vier_laendern`, `unaufgefordert_gdw_ab_sechs_monate` durch `bagatell_null_oder_mindestens_400` ersetzt; beide Entfaltungen im Docstring und im Befund als ausgewiesen gekennzeichnet, mit Verweis auf `ab_sechs_monaten_keine_bagatellgrenze` (zugleich 4.6). |
| Klasse 4.2, Vorlage-Fall | Eigener Satz `zustimmung_bei_vorlage_fehlt` (an jedem Stichtag, ohne Annahme zum Fristende) mit Beispiel am Tag der Vorlage. |
| Klasse 4.4, `frage_elf_quadratmeter` | Antwort umformuliert: die übrigen fünf Länder stehen im Nein-Teil. |
| Dazu (Schlussdurchsicht) | Modulkopf von `Bauordnung/GartenhausGrenzen.lean` und `site/befunde.md`: „kein Land mit Antwort“ statt „kein Land“, Burgenland über 20 m² als `none` genannt (wie der Klasse-2-Fund). |
| Klasse 4.3, 4.5, 4.7 | Zur Kenntnis genommen, nicht geändert (schwächer als das Modell oder Darstellung; keine falsche Aussage). |

## Review und Fix (PR #1171)

Review: `reviews/2026-12-18-pr1171-review.md`. Behoben im Review-Commit: Burgenland-Aussage ehrlich als Schweigen des Modells
(`nie_frei_in_drei_laendern_burgenland_schweigt`), die 45-m²-Frage mit bewiesener Antwort der acht Länder (`ausser_burgenland_antwort`),
Rundung über 100 Cent als Lesart mit Beispiel (110 Cent ergeben 100, wörtlich 150), `hoehe_seite_ohne_einfluss` und
`zustimmung_am_fristende` nicht mehr in den Modultabellen, eigene Wörter in ‚…‘, `stand/` über `integrieren.py --eintraege`, Lesart
des Fristendes im Docstring von `ausgang`. Offen: Fristende ohne Verschiebung nach § 33 Abs 2 AVG (Issue folgt).

## Gate (18. 12. 2026)

Volles Gate auf 5ecee5db (mit origin/main 4db15fff): alle Spalten 0 außer zitate=1 (19 VwGH-Zitate in `WKlG/Bebauung.lean` und `WKlG/Verfahren.lean` in „…“ statt »…«). Nach der Umstellung auf »…« `verify/zitate_gate.py` grün (Exit 0), `lake build` der beiden WKlG-Module grün.
