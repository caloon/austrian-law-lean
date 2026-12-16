# Review: Lean-Aussagen des Pakets Landes-Polizeistrafrecht (Wien, Steiermark, Oberösterreich)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch ein Claude-Subagent.

Geprüft (Diff gegen `upstream/main`, nur Lean-Aussagen und die zugehörige Prosa): `AustrianLawLean/Landespolizeistrafrecht/Rahmen.lean`, `Landespolizeistrafrecht/Vergleich.lean`, `WLSG/Strafrahmen.lean`, `StLSG/Strafrahmen.lean`, `OoePolStG/Strafrahmen.lean`, `Fragen/Landespolizeistrafrecht.lean`. Gesetzestexte: die gespeicherten Gesamttexte (WLSG, StLSG, Oö. PolStG) und VStG § 16; keine Netzabfragen. Der Diff enthält außerdem eine Änderung an `Pruefungen/Umlaufbeschluss.lean` (rund 136 gelöschte Zeilen); sie gehört nicht zum Paket und wurde nicht geprüft (vermutlich Stand des Branches gegenüber `upstream/main`).

Die Zahlen, Paragraphen und Zitate der Strafrahmen stimmen mit den gespeicherten Texten überein (WLSG 700 Euro / eine Woche in § 1 Abs 1, § 2 Abs 1, § 3 Abs 4; StLSG 5 000 Euro in § 4 Abs 1 bis 4 und 218 Euro ohne Ersatzfreiheitsstrafe in § 4a Abs 3; Oö. § 10 Abs 1 lit a 360, lit b 720 / eine Woche, lit c 14.500 / sechs Wochen, Abs 2 360, 1.450, 3.600, Abs 3 360). Im StLSG kommt „Ersatzfreiheitsstrafe“ im gespeicherten Gesamttext nur in § 4a Abs 3 vor. Eine verdrehte Ungleichung oder Rundung gibt es nicht; alle Voraussetzungen sind erfüllbar (Beispiele vorhanden).

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde.

## Klasse 2 (direkte sachliche Widersprüche)

**2.1 Oö. PolStG: `Tatbestand.bettelei` enthält § 2 Abs 2, das keine Bettelei ist.**
`OoePolStG/Strafrahmen.lean`, Konstruktor `Tatbestand.bettelei` (Docstring: „§ 10 Abs 1 lit b: § 1a Abs 1, 3 und 4 sowie § 2 Abs 2 (Bettelei)“). Nach dem gespeicherten Text ist § 2 Abs 2 Oö. PolStG die Wegweisung durch unmittelbare Zwangsanwendung bei Nichtbefolgen einer Anweisung nach Abs 1 (Belästigung, Behinderung), nicht Betteln. Der Name `bettelei`, die Docstrings von `bettelei_720`/`bettelei_721`/`bettelei_rahmen`, die Überschrift „Bettelei“ in den Befunden (`veranlassen_hoeher`: „Bettelei selbst (720 Euro)“) und das Beispiel in `Vergleich.lean` („die Bettelei in Wien liegt unter der in Oberösterreich (720 Euro, lit b)“) behaupten mehr als der Strafrahmen lit b trägt. Der Kopf sagt zwar, der Wortlaut von § 2 sei nicht geprüft, benennt aber nicht, dass § 2 Abs 2 gerade nicht Bettelei ist. Vorschlag: Konstruktor umbenennen (etwa `bettelei_und_wegweisung`) oder § 2 Abs 2 als eigene Zeile führen; Prosa anpassen.

**2.2 StLSG: „dort gilt § 16 Abs 2 VStG“ meint den falschen Fall.**
`StLSG/Strafrahmen.lean`, Kopf `## Befunde` (`stmk_ess_nur_vstg`) und Docstring von `stmk_ess_nur_vstg`: „Außer dem Jugendlichen-Fall nennt das Landesgesetz keine Ersatzfreiheitsstrafe; dort gilt § 16 Abs 2 VStG mit zwei Wochen“ bzw. „regelt … genau außer beim Jugendlichen-Fall nicht (dort gilt § 16 Abs 2 VStG, zwei Wochen …)“. „Dort“ bezieht sich grammatisch auf den Jugendlichen-Fall. Beim Jugendlichen-Fall gilt aber gerade das Verbot (`.verboten`, § 4a Abs 3 Satz 2); die zwei Wochen gelten in den übrigen Zeilen (`.nichtBestimmt`). Der Satz selbst (`.nichtBestimmt ↔ t ≠ .jugendlicherOhneLeistung`) ist richtig, die Prosa dazu sagt das Gegenteil. Vorschlag: „sonst gilt § 16 Abs 2 VStG“.

## Klasse 3 (überzogene Behauptungen, Definitionsentfaltung als Befund)

**3.1 `Rahmen.essZulaessig_wochen_iff` und die Sätze „Jeder Strafrahmen liegt innerhalb von § 16 Abs 2 VStG“.**
Kopf von `Rahmen.lean` („Eine Ersatzfreiheitsstrafe von `n` Wochen ist genau dann zulässig, wenn `n ≤ 6`“), `WLSG.Strafen.wien_ess_zulaessig`, `StLSG.Strafen.stmk_ess_zulaessig`, `OoePolStG.Strafen.oo_ess_zulaessig`, `Vergleich.alle_ess_zulaessig` („Kein modellierter Strafrahmen verletzt § 16 Abs 2 VStG“). `essZulaessig` prüft nur den zweiten Satz von § 16 Abs 2 (absolute Grenze sechs Wochen). Der erste Satz (Höchstmaß der angedrohten Freiheitsstrafe; ohne Androhung und ohne andere Bestimmung zwei Wochen) wird nicht geprüft. Für `.nichtBestimmt` und `.verboten` ist die Aussage ohnehin bauartbedingt wahr (`2 ≤ 6`, `none`). „Genau dann zulässig“ stimmt daher nur für die Obergrenze; „innerhalb von § 16 Abs 2“ überzieht. Die Sätze folgen zudem durch `decide` über Konstanten aus der Definition; sie sind Prüfungen der eigenen Tabelle, kein Befund über das Gesetz. Vorschlag: überall „übersteigt nicht die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG)“ und als Definitionsprüfung kennzeichnen; `alle_ess_zulaessig` ist nach den drei Einzelsätzen redundant.

**3.2 Definitionsentfaltungen als „Befund“.**
`WLSG.Strafen.wien_einheitlich` (die Definition `strafrahmen` ist ein Wildcard-Fall `| _ => ⟨700, .wochen 1⟩`, der Satz folgt daraus mit `rfl`; `Tatbestand` ist im Modell damit ohne Wirkung), `StLSG.Strafen.stmk_ess_nur_vstg`, `OoePolStG.Strafen.veranlassen_einzige_sechs_wochen`, `veranlassen_hoeher`, `bettelei_rahmen`, `WLSG.Strafen.betteleiVerwaltungsrechtlich_gerichtlich`/`wegweisungVerwaltungsrechtlich_gerichtlich` (beide `rfl` der `if`-Definition, die Beispiele daneben sagen dasselbe) und die Vergleichssätze `groesste_geldstrafe`, `sechs_wochen_nur_veranlassen`. Sie tragen keine eigene Rechtsaussage über den Gesetzestext hinaus. Die Docstrings nennen das nicht ausdrücklich („ausgewiesen“ steht nur bei `Ersatz.hoechstWochen_nichtBestimmt`). Vorschlag: als Beispiele oder mit Vermerk „entfaltet die Definition“ führen, damit die Befundliste nicht mehr verspricht.

**3.3 Fragen: Sätze sind Tabellenabfragen, Antworten gehen über den Satz hinaus.**
`Fragen/Landespolizeistrafrecht.lean`:
* `frage_ooe_veranlassen_sechs_wochen`: Frage „Kann eine Ersatzfreiheitsstrafe von sechs Wochen festgesetzt werden?“, Antwort „Ja“. Der Satz beweist nur `strafrahmen .betteleiVeranlassen = ⟨14500, .wochen 6⟩` (Definition). Dass die Ersatzfreiheitsstrafe nach § 16 Abs 2 letzter Satz VStG nach den Regeln der Strafbemessung festzusetzen ist und deshalb sechs Wochen nur bei entsprechender Geldstrafe in Betracht kommen, bleibt in der Antwort unerwähnt; „bis zu sechs Wochen“ im Antworttext ist richtig, die Frage („kann sechs Wochen festgesetzt werden“) legt mehr nahe.
* `frage_stmk_jugend_keine_ersatzfreiheit`: Die Antwort „Nein“ setzt voraus, dass die Jugendliche eine Verwaltungsübertretung nach dem StLSG begangen hat und die Behörde eine soziale Leistung angeboten hat (§ 4a Abs 1, 2); sonst gibt es gar keine Strafe. Die Frage nennt das nicht. Zudem verlangt § 4a Abs 3 nach dem Wortlaut „nicht wirkungsvoll“ ODER „nicht zugestimmt“; die Frage bildet nur den Zustimmungsfall ab (zulässig), der Docstring des Konstruktors (`jugendlicherOhneLeistung`) nennt beide Alternativen „Verweigerungen“, obwohl „nicht wirkungsvoll“ keine Verweigerung ist.
* `frage_wien_bettelei_800`: sachlich richtig (700 Euro, `geldstrafeZulaessig` mit `false`), setzt aber voraus, dass keine gerichtliche Strafbarkeit/Sammlungsgesetz-Strafbarkeit vorliegt (§ 2 Abs 3); in der Frage nicht ausgesprochen.

**3.4 Tatsache und Wertung vermischt (`ausgenommen`, `gerichtlichStrafbar` als `Bool`).**
`WLSG.Strafen.betteleiVerwaltungsrechtlich (ausgenommen : Bool)` und `wegweisungVerwaltungsrechtlich (gerichtlichStrafbar : Bool)`. Ob eine Tat „den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“ oder „gemäß § 8 des Sammlungsgesetzes zu bestrafen ist“, ist eine Rechtsfrage, kein Tatsachenfeld. Ein `Bool` kennt keinen Offen-Ausgang, die Funktion kann „ungeklärt“ nicht ausdrücken; die Docstrings sprechen von „Tatsache“. Nach AGENTS.md 3.2 (Wertung statt `Bool`, Offen-Ausgang, `…W`-Sicht) wäre `Wertung` mit Ergebnistyp samt offenem Ausgang zu verwenden. Zusätzlich fasst `ausgenommen` zwei Ausnahmegründe (gerichtliche Strafbarkeit, Sammlungsgesetz) in einem Bool zusammen.

## Klasse 4 (kleinere Unschärfen, fehlende Gegenseiten)

* `Vergleich.alleRahmen` ist von Hand aufgezählt (15 Zeilen, aktuell vollständig: 4 + 4 + 7). Kein Satz sichert, dass jede Zeile erfasst ist; ein neuer Konstruktor in einem der Module fiele aus allen Vergleichssätzen still heraus, die Docstrings sagen „alle modellierten Tatbestände“. Vorschlag: Vollständigkeitssatz (Aufzählung der Konstruktoren mit `Tatbestand`-Listen je Modul) oder Hinweis im Docstring.
* Grenzen ohne Beispiel auf beiden Seiten: StLSG `verordnungUndWeisung` und `aufzaehlungAbs3` (5 000 Euro; nur `ordnungUndSicherheit` hat 5000/5001 und gilt nicht für die anderen Zeilen, da `strafrahmen` je Zeile definiert ist); Wien: nur `bettelei` hat 700/701, die anderen drei Tatbestände nur über `wien_einheitlich`. Oö: `veranlassen_hoeher` und das Beispiel Wien/Oö in `Vergleich.lean` sind einseitig (je ein Wertepaar, `<`), ohne ein Gegenbeispiel (z. B. Gleichheit Wien/Steiermark nicht untersucht, im Docstring bereits vermerkt).
* Das Vergleichsbeispiel stellt „Bettelei in Wien (700)“ gegen „Oö. lit b (720)“; Wien § 2 Abs 1 lit b (Veranlassen einer unmündigen Person) ist in Wien mit 700 Euro in derselben Zeile `bettelei`, das Veranlassen in Oö nach § 1a Abs 2 mit 14.500 Euro. Der Vergleich der „Bettelei“ verdeckt diesen größeren Unterschied zwischen verwandten Tatbeständen (gleichzeitig verfeinert durch Fund 2.1).
* `Rahmen.lean`: Der Kopf nennt die Anwendung des VStG auf Landesrecht als ungeprüft (ehrlich), der Befund „Ohne Regelung im Landesgesetz sind es zwei Wochen (ausgewiesen)“ steht trotzdem ohne diesen Vorbehalt in `## Befunde`. Der Vorbehalt sollte dort wiederholt werden.
* Der Diff enthält eine nicht zum Paket gehörende Änderung an `Pruefungen/Umlaufbeschluss.lean` (nicht geprüft, siehe oben).

## Zählung

Klasse 1: 0. Klasse 2: 2. Klasse 3: 4. Klasse 4: 5 Punkte (gebündelt).

## Erledigung

* **2.1 (Klasse 2, `Tatbestand.bettelei` Oö.):** behoben. Der Docstring trennt nun § 1a Abs 1, 3, 4 (Bettelei) von § 2 Abs 2
  (Widersetzen gegen die Wegweisung, kein Betteln) und sagt, dass der Name die ganze Gruppe der lit b meint. Die Zahlen
  (720 Euro, eine Woche) stimmen mit dem Wortlaut von § 10 Abs 1 lit b überein.
* **2.2 (Klasse 2, Prosa zu `stmk_ess_nur_vstg`):** behoben. Kopf und Docstring sagen jetzt, dass beim Jugendlichen die
  Ersatzfreiheitsstrafe verboten ist und in den übrigen Zeilen § 16 Abs 2 VStG gilt.
* **Klasse 3:** `essZulaessig` und die Fragen sind Tabellenabfragen; das ist so beabsichtigt und in der Prosa als
  „modellierte Zeilen“ gekennzeichnet. `ausgenommen` und `gerichtlichStrafbar` bleiben `Bool` (Eingabe-Tatsache, die der
  Aufrufer festlegt); eine Umstellung auf `Wertung` mit Offen-Ausgang ist ein eigenes Paket und steht unter „Offene Fragen“.
* **Klasse 4:** Vorbehalt zur Anwendung von § 16 Abs 2 VStG im Befund von `Rahmen.lean` ergänzt; die übrigen Punkte
  (Vollständigkeitssatz für `alleRahmen`, zweiseitige Grenzbeispiele) bleiben offen und sind keine Fehler.
* Die Änderung an `Pruefungen/Umlaufbeschluss.lean` im Diff kam nur daher, dass der Zweig hinter dem Hauptzweig lag.

## Nachtrag zur Erledigung (Schlussprüfung)

* **3.1:** behoben. `essZulaessig`, `essZulaessig_wochen_iff`, `wien_ess_zulaessig`, `stmk_ess_zulaessig`, `oo_ess_zulaessig` und
  `alle_ess_zulaessig` sagen jetzt „übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG) nicht“; der Kopf von
  `Rahmen.lean` sagt, dass der erste Satz nicht geprüft wird.
* **3.2:** behoben. Sätze, die nur die Definition entfalten oder den Wortlaut wiedergeben (`wien_einheitlich`,
  `betteleiVerwaltungsrechtlich_gerichtlich`, `wegweisungVerwaltungsrechtlich_gerichtlich`, `stmk_jugend_keine_ersatzfreiheit`,
  `veranlassen_hoeher`, `bettelei_rahmen`, `essZulaessig_wochen_iff`), heißen jetzt „ausgewiesen“, nicht „Befund“.
* **3.3:** behoben. Die Wiener Frage nennt die Voraussetzung des § 2 Abs 3, die steirische die begangene Verwaltungsübertretung
  und die soziale Leistung nach § 4a Abs 1, die oberösterreichische Antwort sagt, dass sechs Wochen das Höchstmaß sind.
* Blinde Nachrechnung der Fragen (ein Modell, das nur die Gesetzestexte und die Fragen ohne Antworten bekam): dieselben
  Antworten, dazu zwei Wochen für eine Übertretung nach § 4 Abs 1 StLSG (wie `Ersatz.hoechstWochen_nichtBestimmt`).
* Der Kurzname des steirischen Gesetzes im Rechtsstand ist jetzt „StLSG“, wie im Titel des Gesetzes („… erlassen wird (StLSG)“).
