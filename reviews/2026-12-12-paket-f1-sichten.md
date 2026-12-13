# Semantisches Review vom 12. Dezember 2026: Paket F1 (Bericht A1, Issue #601 Teil, AP 209c „Grund im Ergebnis“): Sichten `…W` neben `NAeG.entscheide`, `VbVG.ergebnis`, `UrhG.pruefePrivatkopie`, `AUeG.pruefeBewilligung`

Geprüft nach `AGENTS.md` (3 „Verbindliche Arbeitsweise“, 3.2 Wertung und Ehrliche Ergebnistypen mit dem neuen Satz zur `…W`-Sicht, Kernlogik-Regeln) und `.agents/skills/semantische-pruefung/SKILL.md`; Anforderung: `paket/entscheidungen-empfehlungen.md`, Abschnitt A1 (gitignoriert), Option 3. Gegenstand sind die **ungestagten** Änderungen im Arbeitsbaum (8 Dateien): `NAeG/Namensaenderung` (`wahlW`, `bewilligtW`, `bewilligtW_ja_gdw`, `bewilligtW_offen_dann_gewichtigeGruendeOffen`, `bewilligtW_monoton_exakt`, `…_monoton`, `…_exakt`, `bewilligtW_beispiele`, Hilfssätze), `VbVG/Verantwortlichkeit` (`verantwortlichBeiAnknuepfung`, `verantwortlichW`, vier Sätze und `verantwortlichW_beispiele`), `UrhG/Nutzung` (`schrankeOhneAbs5`, `schrankeW`, vier Sätze und `schrankeW_beispiele`), `AUeG/Grenzueberschreitend` (`voraussetzungenAbs4`, `erteilbarW`, vier Sätze und `erteilbarW_beispiele`), `Grundlagen/WertungSchnittstelle` (`Monoton.nicht`, `Monoton.ofBool_und_fest`, `Exakt.ofBool_und_fest`), `AGENTS.md` 3.2, `PLAN.md`, `site/module.md`.

Im Arbeitsbaum habe ich zusätzlich geändert (klein, keine Definition des Autors): in `Grundlagen/WertungSchnittstelle` die zwei Gegenbeispiele `ofBool_und_fest_braucht_hb_exakt` und `ofBool_und_fest_braucht_hb_monoton` samt Hinweis im Modultext (Fund 1); in `NAeG/Namensaenderung` die Angabe des nachgerechneten Gitters im Modultext (Fund 2); in den vier Fach-Modulen die Frage-Formulierung im Modultext ohne „…“ (Fund 3); in `AGENTS.md` den Zeilenumbruch des neuen Satzes (Fund 4); in `PLAN.md` die Mutationszahl im Eintrag „Paket F1“. Keine git- oder gh-Schreibaktion, kein Issue; `CORRECTIONS.md`, `paket/`, `paper/` unberührt.

## Gesamturteil: committen: ja

**Bestehende Ergebnisse unverändert; die Sichten sind genau das, was behauptet wird; kein Fund der Klasse 1 oder 2.** Der Diff berührt an den vier Funktionen (`entscheide`, `ergebnis`, `pruefePrivatkopie`, `pruefeBewilligung`) und ihren Typen nur vier Docstring-Zeilen beim jeweiligen Offen-Konstruktor (Verweis auf die Sicht); alles andere ist neu hinzugefügt. Die Zahlen des Implementierers sind unabhängig nachgerechnet und stimmen (AUeG 8/7/7/1; VbVG 1 296/324/972; UrhG 512/449/63 mit 368 und 81; NAeG 3 078/3 030/48). Darüber hinaus habe ich jede Sicht über das **ganze Gitter** gegen die **Supervaluation der praktischen Antwort** verglichen (Antwort über alle Verfeinerungen der offenen Wertungen: überall `ja` ⇒ `ja`, überall `nein` ⇒ `nein`, sonst `offen`): **0 Abweichungen** in allen vier Modulen, und nie `ja` bei offenem Ergebnis, nie `offen` bei entschiedenem Ergebnis. Die **UrhG-Wahl** (`nurMitEinwilligungAbs8` ist `nein`) ist rechtlich sauber (§ 42 Abs 8 UrhG: „stets nur mit Einwilligung des Berechtigten zulässig“). Mutationstest: **88 von 88 nicht äquivalenten Mutanten getötet** (85 an den vier Sichten und ihren Beispielen, 3 an der Schnittstelle); keine Lücke. Das Gate ist grün.

1. **Klasse 3 (Lücke in der Absicherung), im Arbeitsbaum behoben:** Die Schnittstellenerweiterung hatte keinen Satz gegen ein Gegenbeispiel: `Exakt.ofBool_und_fest` und `Monoton.ofBool_und_fest` brauchen `hb` („die Verfeinerung ändert die Tatsache nicht“), aber nichts zeigte, dass die Bedingung nötig ist. Ergänzt: `ofBool_und_fest_braucht_hb_exakt` (`ofBool (w == offen) ∧ w` ist nicht exakt: bei `offen` offen, jede Verfeinerung ergibt `nein`) und `ofBool_und_fest_braucht_hb_monoton` (`ofBool (w != offen) ∧ w` ist nicht monoton: `offen ↦ nein`, `ja ↦ ja`). Beide ohne `sorry`/`native_decide`; Gate grün.
2. **Klasse 4 (nicht reproduzierbare Zahl), im Arbeitsbaum behoben:** „Im 42 048er-Gitter … 3 078 / 3 030 / 48“ nannte die acht Gründe nicht; die Zahl hängt an ihrer Wahl (vier andere Wahlen, die ich zuerst versuchte, gaben 3 737 bis 5 101 offene). Es gibt genau eine Zusammensetzung der acht Gründe nach Typ (3 × Grund ohne Ausnahme, 2 × Grund mit allen Ausnahmen, 1 × Z 9a, 2 × Grund, der nicht vorliegt), die 3 078 / 3 030 / 48 ergibt; ein Beispiel steht jetzt im Modultext (z1, z2, z11, z5, z7, z9a, z3 mit 30 Monaten, z10 ohne Glaubhaftmachung; in Lean nachgerechnet).
3. **Klasse 4 (Zitatwerkzeug), im Arbeitsbaum behoben:** `tools/zitate.py` meldete drei neue Zitate, weil die Modultexte die Frage in Anführungszeichen setzten („kann die Bewilligung erteilt werden?“, „trägt eine Schranke die Kopie ohne Einwilligung?“, „ist der Verband verantwortlich?“); das sind keine Gesetzesstellen. Jetzt als Satz formuliert („die Antwort auf die Frage, ob …“); gegen `HEAD` keine neue Meldung mehr (AUeG, NAeG, UrhG, VbVG, Schnittstelle).
4. **Klasse 4 (Form), im Arbeitsbaum behoben:** Der neue Satz in `AGENTS.md` 3.2 hatte eine Zeile von 190 Zeichen; umgebrochen wie die Nachbarzeilen. Inhaltlich stimmig: der Satz trennt „praktische Antwort“ (`…W`) und „Ergebnistyp, der den Grund trägt“; #601 (`MarkSchG.Verletzung.verbot`) und #777 (BTVG, „Ja“-Frage) betreffen die Antwort, nicht den Grund; die Vorbilder gibt es (`MarkSchG.hatVerbotsrecht` ist eine `Wertung`-Sicht, `bewilligtW`, `verantwortlichW`).
5. **Hinweis, kein Fund (nicht behoben):** Die Überschrift in `UrhG/Nutzung` („Sicht ohne Grund: Greift die Schranke?“) ist knapper als der Docstring von `schrankeW` („trägt eine Schranke die Kopie **ohne Einwilligung**“). Wer nur die Überschrift liest, könnte bei einer Kopie des ganzen Buchs (`nurMitEinwilligungAbs8`) ein `ja` erwarten. Der Docstring und der Modultext sagen es richtig; kein Anlass für eine Änderung.
6. **Hinweis, kein Fund:** Die Mutanten A11, A12, U14, U15, N14, N15 (`if ergebnis … then .nein/.offen else …` um die Sicht) scheitern daran, dass der Beweis `…_monoton_exakt` nicht mehr zur Definition passt (Kombinator-Form), nicht an einem inhaltlichen Satz. Sie sind aber auch inhaltlich falsch (nicht monoton): kein Grund zur Sorge, nur die Art des Tötens.

## Werkzeuge und Quellen

* **RIS:** `python3 tools/ris.py "Urheberrechtsgesetz" § 42` (`NOR40241392`, Fassung 13. 12. 2026), `"Arbeitskräfteüberlassungsgesetz" § 16` (`NOR12103821`), `"Verbandsverantwortlichkeitsgesetz" § 3` (`NOR40071334`), je einmal. Nur die Normen, die die Docstrings der Sichten zitieren; nichts Neues aufgemacht. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
* **Gelesen:** `AGENTS.md`, Vorlage `reviews/2026-12-12-paket-e2-epg-pkg-eheg.md`, der volle Diff (`git diff`), die vier Fach-Module an den betroffenen Stellen (`Hindernisse`, `Grund`, `entscheideBei`, `Tat`, `ergebnis`, `anknuepfungW`, `Kopie`, `abs1/abs4/abs8Einwilligung`, `Antrag`, `ausschlussW`), die Schnittstelle (`Monoton`, `Exakt`, `offen_gdw`, Kombinatoren).
* **Unabhängige Rechnung (Scratchpad, nicht im Repo):** `scratchpad/f1/Count.lean` (AUeG 96 Eingaben; VbVG 13 824; UrhG 3 072; je gegen Supervaluation und die Sätze `…_ja_gdw`/`…_offen_dann_…` als Zählung), `CountN.lean` (NAeG, 42 048 je Wahl der Gründe), `nae.py` (Python-Nachbau von `versagungenBei`/`entscheideBei`, alle 1 287 Zusammensetzungen von acht Gründen nach Typ; Treffer: 3 × Typ A, 2 × Typ B, 1 × Typ D, 2 × nicht vorliegend), jeweils `lake env lean` über die gebauten `.olean`-Dateien.
* **Mutationstest:** Schattenkopien außerhalb des Arbeitsbaums (`scratchpad/f1/mut.py` auf `scratchpad/mutlib.py`, Symlink-Overlay auf die gebauten `.olean`; je Mutant das Modul neu übersetzt). Kontrolllauf der unveränderten Dateien: baut, alle vier Module.
* **Gate:** siehe unten.

## Die Prüfaufträge

### (1) Bestehende Ergebnisse unverändert

* **Diff:** Alle entfernten Zeilen (`git diff -U0 AustrianLawLean | grep '^-[^-]'`) sind Docstring- oder Kopfzeilen: vier Offen-Konstruktoren (`Bewilligung.ausschlussOffen`, `Entscheidung.gewichtigeGruendeOffen`, `Privatkopie.abs5Offen`, `Ergebnis.anknuepfungstatOffen`: nur ein Satzteil „(die Sicht … sagt dort `nein`)“ angehängt) und eine Zeile im Kopf der Schnittstelle. Hinzugefügt sind nur neue Deklarationen (`def`, `theorem`, `private def/theorem`); keine bestehende Definition, kein Typ, keine Instanz ist verändert.
* **Aufrufer:** `grep -rlE "Namensaenderung|Verantwortlichkeit|UrhG.Nutzung|Grenzueberschreitend|pruefePrivatkopie|pruefeBewilligung"` gibt 34 Dateien (die vier Module selbst und 30 weitere: Fälle, Fragen, Strafmodule, `VbVG/Geldbusse` usw.); keine der 30 verwendet eine der neuen Sichten, alle bauen mit `--wfail` ohne Änderung (Schnappschüsse der Prüfungsseiten gleich). Die neuen Namen kommen nur in den vier Modulen, `AGENTS.md`, `PLAN.md` und `site/module.md` vor.

### (2) Semantik der Sichten

| Modul | Gitter | `ergebnis` offen | Sicht `nein` | Sicht `offen` | Sicht `ja` | Abweichung von Supervaluation |
|---|---|---|---|---|---|---|
| AUeG `erteilbarW` | 96 (5 Tatsachen, 3 Wertungen) | 8 | 7 | 1 | 0 | 0 von 96 |
| VbVG `verantwortlichW` | 13 824 (8 Stellungen, 6 Tatsachen, 27 Wertungen) | 1 296 | 324 | 972 | 0 | 0 von 13 824 |
| UrhG `schrankeW` | 3 072 (9 Tatsachen, 3 Wertungen) | 512 | 449 (368 `keineSchrankeImModell`, 81 `nurMitEinwilligungAbs8`) | 63 | 0 | 0 von 3 072 |
| NAeG `bewilligtW` | 42 048 (73 Listen aus acht Gründen, 6 Tatsachen, 3 Monatswerte, 3 Wertungen) | 3 078 | 3 030 | 48 | 0 | 0 von 42 048 |

* **„Sicht `ja` gdw. Ergebnis positiv“ und „Ergebnis offen ⇒ Sicht offen oder nein“:** in allen Gittern gezählt (Spalte „Sicht `ja`“ bei offenem Ergebnis: 0; „Sicht `offen`“ bei entschiedenem Ergebnis: 0) und als Satz bewiesen (`…_ja_gdw`, `…_offen_dann_…`).
* **Eingaben mit Sicht `nein` bei offenem Ergebnis (der Zweck):** AUeG: eine der drei Voraussetzungen des Abs 4 fehlt, die Wertung „erheblich verletzt“ ist offen: `ausschlussOffen` (Grund `ausgeschlossen` gegen `voraussetzungFehlt`), in beiden Fällen nicht erteilbar. VbVG: Mitarbeiter ohne Organisationsmangel bei offener Anknüpfungstat. UrhG: kommerzielle Kopie, juristische Person, mehr als einzelne Stücke, oder Einwilligungspflicht nach Abs 8 bei offener Vorlage. NAeG: zum Verwechslungsrisiko kommt ein weiteres Hindernis (mehrere Namen, Kindeswohl), das in beiden Annahmen versagt.
* **Name `erteilbarW` (AUeG), RIS gelesen:** Abs 4: „Die Bewilligung … **kann** … erteilt werden, wenn“ (Ermessen); Abs 5: „darf nicht erteilt werden“ (Anspruch ausgeschlossen). `erteilbar` heißt im Modell also „Voraussetzungen erfüllt, kein Ausschlussgrund, die Behörde kann erteilen“; `erteilbarW` sagt dasselbe (`ja` ist nicht „wird erteilt“) und der Docstring betont ausdrücklich „„kann“ ist Ermessen, kein „wird erteilt““. Name passt.
* **VbVG, RIS gelesen:** § 3 Abs 2: „rechtswidrig und schuldhaft“; Abs 3: „1. … rechtswidrig verwirklicht … und 2. … Entscheidungsträger … Sorgfalt außer acht gelassen“. Die Z 2 (Organisationsmangel) ist bei Mitarbeitern kumulativ zur Z 1; fehlt sie fest, ist der Verband in jeder Verfeinerung nicht verantwortlich, `verantwortlichW` ist `nein`. Stimmt.
* **Beurteilung der UrhG-Wahl:** `schrankeW` meint „eine Schranke (Abs 1 oder Abs 4) trägt die Kopie **ohne Einwilligung**“. Abs 8 lautet: „Die folgenden Vervielfältigungen sind – unbeschadet des Abs. 6 – jedoch stets nur mit Einwilligung des Berechtigten zulässig: 1. … ganzer Bücher, ganzer Zeitschriften oder von Musiknoten … 2. … Werk der Baukunst“. Für die praktische Frage „darf ich das ohne Einwilligung?“ ist `nurMitEinwilligungAbs8` also `nein`; die Einwilligung bleibt möglich, die Sicht sagt nicht „verboten“ (so auch der Docstring: „die Schranke trägt die Kopie nicht oder nur mit Einwilligung“). Abs 5 Satz 1 („liegt … nicht vor“, wenn Zugänglichmachen oder offensichtlich rechtswidrige Vorlage) wird als Kleene-`oder` aus fester Tatsache und Wertung behandelt, die Verneinung davon ist die Voraussetzung der Schranke. Auch die Tatsache `schrankeOhneAbs5 = (abs1 ∨ abs4) ∧ ¬abs8Einwilligung` stimmt mit `pruefePrivatkopie` (ja genau bei `zulaessigAbs1`/`zulaessigAbs4`, `schrankeW_ja_gdw`). Die im Modell nicht abgebildeten Ausnahmen des Abs 8 (Abs 7: Kulturerbe) stehen schon im Dateikopf unter „Nicht modelliert“. **Rechtlich sauber, mit der Einschränkung, die der Docstring nennt.**

### (3) Sätze

* **`…_ja_gdw`, `…_offen_dann_…`, `…_monoton_exakt`, `…_beispiele`** in allen vier Modulen und die drei Kombinatoren: gelesen, gebaut mit `--wfail`, kein `sorry`, kein `native_decide` im Diff, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound` (`verify/Axioms.lean`, 202 142 Deklarationen). Die Beweise gehen über echte Fallunterscheidungen (`cases … <;> simp [Wertung.und, …]`), nicht über `decide` auf dem ganzen Raum; die `decide`-Beispiele sind klein.
* **`Exakt` ist nicht trivial erfüllt.** Die Definition verlangt für jedes nicht entschiedene Ergebnis zwei Verfeinerungen mit **entschiedenen** Ergebnissen, von denen das erste das zweite nicht verfeinert; die konstante `offen` ist nicht exakt (`konstante_offen_nicht_exakt`), `tertium_nicht_exakt` zeigt ein echtes Gegenbeispiel. Zusammen mit `offen_gdw` (Monotonie, Exaktheit, maximale Entschiedene) sind `…_ja_gdw` + `…_monoton_exakt` eine eindeutige Kennzeichnung: Die Sicht ist die Supervaluation. Das passt zur Zählung (0 Abweichungen).
* **`Exakt.ofBool_und_fest` und `Monoton.ofBool_und_fest`:** `hb : ∀ a a', Verfeinert a a' → b a' = b a` ist genau die Bedingung, die in den vier Modulen mit `rintro … ⟨w, rfl, _⟩; rfl` bewiesen wird. Der Beweis von `Exakt.ofBool_und_fest` behandelt `b a = false` als Widerspruch zu „nicht entschieden“ (die Sicht ist dort stets `nein`) und `b a = true` über `f` mit dem Beweis, dass `b` auf den beiden Verfeinerungen gleich bleibt. Richtig.
* **Absicherung gegen ein Gegenbeispiel:** fehlte (Fund 1), jetzt `ofBool_und_fest_braucht_hb_exakt` und `…_monoton`.

### (4) Mutationstest

85 Mutanten an den vier Sichten und ihren Beispielen und 3 an der Schnittstelle; **88 von 88 getötet**, keine Lücke, kein Mutant syntaktisch ungültig oder äquivalent.

| Modul | Mutanten | getötet | Arten |
|---|---|---|---|
| `AUeG/Grenzueberschreitend` | 17 (A01–A17) | 17 | `und` ↔ `oder`; `nicht` entfernt; `ofBool` gekippt oder `true`; `ausschlussW` durch `erheblicheVerletzung` ersetzt oder ohne Abs 5 Z 1; `voraussetzungenAbs4` (zweites `&&` zu `||`, Konjunkt weggelassen, gekippt); Sicht an `pruefeBewilligung` geknüpft (`nein`/`offen` bei `ausschlussOffen`); fünf Beispielzeilen gekippt |
| `VbVG/Verantwortlichkeit` | 21 (V01–V21) | 21 | `verantwortlichBeiAnknuepfung` (`||` zu `&&`, ein Konjunkt weg, `organisationsmangel` gekippt, `istMitarbeiter`); `und` ↔ `oder`; `ofBool` gekippt oder `true`; `nicht` um die Anknüpfung; falsche Anknüpfung (`entscheidungstraegerTatW`, `mitarbeiterTatW`); Sicht an `ergebnis` geknüpft; acht Beispielzeilen gekippt |
| `UrhG/Nutzung` | 22 (U01–U22) | 22 | `schrankeOhneAbs5` (ohne Abs 8, `&&` statt `||`, nur Abs 1, nur Abs 4, Abs 8 gekippt, zusätzlich `!kommerziell`); `und` ↔ `oder`; `nicht` entfernt; `ofBool` gekippt oder `true`; `abs5AusschlussW` durch die Wertung allein oder das Zugänglichmachen allein ersetzt; Sicht an `pruefePrivatkopie` geknüpft; sieben Beispielzeilen gekippt |
| `NAeG/Namensaenderung` | 25 (N01–N25) | 25 | `wahlW` (`ja`/`nein`-Zweig vertauscht, `offen`-Zweig: `ja`/`nein`/umgekehrt/`!x`); `bewilligtW` (Annahmen `true`/`false` vertauscht, `==` zu `!=` je Annahme, eine Annahme doppelt); Sicht an `entscheide` geknüpft; **Verfeinerungsrichtung `ofBool (x == pos)` in `richtung` gekippt** (`!= pos`, andere Annahme, nur `pos`); Beweis `.1` ↔ `.2`; sechs Beispielzeilen gekippt |
| `Grundlagen/WertungSchnittstelle` | 3 (S01–S03) | 3 | `Exakt` trivialisiert (`¬ Verfeinert (f a1) (f a2)` zu `True`), ohne die Entschieden-Bedingung, `Monoton` zu `True` |

Die Beispiele sind keine zusätzliche Kennzeichnung der Definition (die Sätze legen sie bereits eindeutig fest), dienen aber als lesbare Belege, und jede gekippte Zeile wird getötet. Ein Mutant, der nur von einem Beispiel und von keinem Satz getötet würde, wurde nicht gefunden: in jedem Fall scheitert schon `…_ja_gdw` oder `…_monoton_exakt`.

### (5) Docs

* **`AGENTS.md` 3.2:** Satz zur `…W`-Sicht stimmig (Fund 4); Verweis auf `paket/entscheidungen-empfehlungen.md` (A1) ist ein gitignorierter Pfad, im Text steht nur „Bericht A1“: in Ordnung.
* **`PLAN.md`:** Berichtigung „#601 betrifft `MarkSchG`, nicht SchUG“ in beiden Fundstellen (Warteschlange und AP 209c) stimmt mit dem Titel von #601 überein („Soll verbot bei feststehend fehlendem Tatbestand oder feststehendem Verbotsrecht ein nicht offenes Etikett liefern?“, `MarkSchG.Verletzung.verbot`). Eintrag „Paket F1“: Zahlen stimmen (siehe Tabelle; die UrhG-Zeile „davon 368 ‚keine Schranke‘“ meint `keineSchrankeImModell`); die Mutationszahl ist nachgetragen.
* **`site/module.md`:** vier Zeilen ergänzt (`schrankeW`, `erteilbarW`, `verantwortlichW`, `bewilligtW` als „Sicht ohne Grund“) und `Exakt.ofBool_und_fest` in der Zeile der Schnittstelle; `verify/check_links.sh` grün (alle Namen auflösbar).
* **Seitengrenzen:** `verify/check_seitengroesse.sh`: OK, keine Seite über ihrer Grenze.

## Beurteilung der Punkte aus den Prüfaufträgen

* **UrhG-Wahl:** rechtlich sauber (Abs 8: „stets nur mit Einwilligung“), mit der im Docstring genannten Bedeutung („ohne Einwilligung“; nicht „verboten“).
* **Name `erteilbarW`:** passt zu Abs 4 („kann … erteilt werden“, Ermessen) und Abs 5 („darf nicht“).
* **Zahlen:** alle reproduziert; die NAeG-Zahl nur mit einer bestimmten Wahl der Gründe (Fund 2, behoben).
* **Schnittstelle:** `Exakt` ist nicht trivial; Gegenbeispiele für die Bedingung `hb` ergänzt (Fund 1).

## Offen, ohne Folgen für den Commit

* **Paket F2** (Sichten für `MarkSchG` mit `eintragbarW`, `NOeJagdG`, `PassG`, `NOeKGG`, `BAO.Saeumnis`, `UGB.Maengelruege`, `ArbVG`, `FinStrG`, `FamZeitbG`) steht im PLAN; dort greift der neue Satz in `AGENTS.md` 3.2 erst. Bis dahin hat jeder Ergebnistyp mit einem „Offen wegen des Grundes“-Ausgang außerhalb von F1 noch keine Sicht.
* **Antwort an Harald** zu #601 (Teil): Die Sicht für `MarkSchG` kommt mit F2; #601 bleibt bis dahin offen.

## Issue-Kandidaten

Keine. (Die Lücke bei der Absicherung der Schnittstelle ist behoben; Paket F2 steht im PLAN, kein neues Issue nötig.)

## CORRECTIONS.md-Kandidat

**Keiner.** Kein bestehendes Ergebnis ändert sich: Die vier Funktionen, ihre Typen und alle Aufrufer sind unverändert (Diff, Aufrufer, Gate, Schnappschüsse); neu sind nur zusätzliche Sichten und Sätze. Eine Zeile in `CORRECTIONS.md` ist für eine Änderung bestehender Aussagen gedacht (AGENTS.md 3.4), nicht für eine zusätzliche Ansicht.

## Gate

Von mir gelaufen, nach allen meinen Änderungen, im echten Baum (`source ~/scratch/lean/env.sh`, `BEGRENZT_MAX=5G`; Rückgabewerte geprüft, nicht über `| tail`):

* `tools/begrenzt.sh lake build AustrianLawLean --wfail`: **grün**, Exit 0 (2 927 Jobs, 0 Warnungen).
* `verify/check_sources.sh`: **OK: Quellen**, Exit 0 (Kernlogik: 1 467 Bool-Voreinstellungen in 267 Dateien, Bestand 1 467, 0 harte Verstöße, 1 Warnung in `KMG/Prospektverfahren`, nicht aus diesem Paket); `python3 verify/kernlogik.py` einzeln: dasselbe.
* `tools/begrenzt.sh lake env lean verify/Axioms.lean`: **OK**, 202 142 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: **OK**.
* `verify/check_snapshots.sh`: **OK**, Ausgaben aller Prüfungsseiten stimmen mit den Schnappschüssen überein.
* `verify/check_links.sh`: **OK**, alle Verweise auf die API auflösbar (181 512 Einträge).
* `verify/check_seitengroesse.sh`: **OK**, keine Seite über ihrer Grenze.
* `python3 tools/zitate.py` auf die fünf geänderten Lean-Dateien, gegen die `HEAD`-Fassung verglichen: keine neue Meldung.
* Die Arbeitsverzeichnisse der Mutanten sind gelöscht; keine eigenen Prozesse übrig.
