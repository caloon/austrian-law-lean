# Semantisches Review vom 13. Dezember 2026: Paket I (Bericht A2): Sicht bei Lesartendivergenz (`Grundlagen.Lesarten` und acht Fachmodule)

Geprüft nach `AGENTS.md` (3 „Verbindliche Arbeitsweise“, 3.2 Wertung und Kernlogik-Regeln, 3b Seitengrößen) und `.agents/skills/semantische-pruefung/SKILL.md`; Maßstab: `reviews/2026-12-13-paket-f2-sichten.md` und `reviews/2026-12-12-paket-f1-sichten.md`. Gegenstand sind die **ungestagten** Änderungen im Arbeitsbaum: neues Modul `Grundlagen/Lesarten` (`Lesartergebnis`, `vergleich`, `zusammen`, `sichtBool`, `sichtVon`, Instanz `Verfeinerbar (Lesartergebnis α)`, `nachWahl`, `wahlBool`), `FLAG/Kalender` (`anspruchImMonatW`, `…Lesarten`), `HSG/Beitrag` (`beitragLesarten`), `LAG/UrlaubKarenz` (`verjaehrtW`), `IESG/Zuschlag` (`zuschlagLesarten`), `BPGG/Einstufung` (`blindW`, `sehNrLesarten`), `KFG/Begutachtung` (`fristgerechtAmTagJahr`, `fristgerecht2027Sicht`), `LAG/Abfertigung` (`verfuegungMoeglichW`), `PKG/Standardprodukt` (`anspruchUebertragungLesarten`), `site/module.md`, `PLAN.md`.

Im Arbeitsbaum habe ich zusätzlich geändert (klein, keine Definition des Autors, keine bestehende Funktion): in `Grundlagen/Lesarten` die Sätze `lesartergebnis_verfeinert_gdw`, `lesartergebnis_entschieden_gdw`, `mem_moegliche_vergleich`, `nachWahl_vollstaendig`, `zusammen_monoton`, `zusammen_nicht_exakt` (Funde 1 und 2); je ein Beispiel für `anspruchImMonatLesarten` (FLAG), `blindLesarten` (BPGG), `anspruchUebertragungLesarten` (PKG, neuer Satz `anspruchUebertragungLesarten_beispiele`) (Fund 3); in `LAG/Abfertigung` ein Datum (Fund 4); in `FLAG/Kalender` den Satz zur Rechtsprechung (Fund 5); in neun Dateien die Anführungszeichen neuer Zeilen (Fund 6); in `PLAN.md` die Mutationszahl im Eintrag „Paket I“. Keine git- oder gh-Schreibaktion, kein Issue; `CORRECTIONS.md`, `paket/`, `paper/` unberührt.

## Gesamturteil: committen: ja

**Bestehende Ergebnisse unverändert; die Sichten tun genau das, was behauptet wird; kein Fund der Klasse 1 oder 2.** Der Diff entfernt nur fünf Docstring- und Kopfzeilen (eine Anführungszeichen-Korrektur in `HSG/Beitrag`, zwei Zeilen im Docstring von `stichtag_2028_frueh` und eine Zeile des Dateikopfs in `KFG/Begutachtung`, die lange Befundzeile in `PKG/Standardprodukt`, die dort um den Absatz zur Sicht verlängert wird); keine Definition, kein Typ, kein Beweis eines bestehenden Satzes ist verändert. Jede Zahl der Modultexte habe ich mit einem **eigenen Zähler** über das ganze Gitter nachgerechnet (die Sicht gegen die Lesarten einzeln aus den Basisfunktionen, nicht gegen die Sicht selbst): **0 Abweichungen**, alle Zahlen stimmen; ein Datum (Fund 4) war falsch. **Mutationstest: 84 von 84 nicht äquivalenten Mutanten getötet** (85 Mutanten, 1 äquivalent; sechs Überlebende des ersten Laufs waren echte Lücken und sind durch Beispiele geschlossen). Gate grün.

## Funde

Kein Fund der Klasse 1 oder 2.

1. **Klasse 3 (nicht mitbewiesener Teil), im Arbeitsbaum behoben:** Die Instanz `Verfeinerbar (Lesartergebnis α)` war nur durch ihre Benutzer (`nachWahl_monoton`, `nachWahl_exakt`, `lesartergebnis_maximal`) festgelegt. Von `Verfeinert` und `moegliche` liest keiner den Fall »abhängig, verfeinert durch ein *beliebiges* einiges Ergebnis«. Ohne die neuen Sätze überlebten (Kontrolllauf gegen eine Kopie ohne sie) der Mutant X17 (`∃ e, y = .einig e` statt `∃ e ∈ x.moegliche, …`) und X09 (`moegliche (.einig a) = []`). Ergänzt: `lesartergebnis_verfeinert_gdw` (`Verfeinert x y ↔ x = y ∨ ∃ a b, x = abhaengig a b ∧ (y = einig a ∨ y = einig b)`), `mem_moegliche_vergleich` (die möglichen Ergebnisse des Vergleichs sind genau die beiden verglichenen), `lesartergebnis_entschieden_gdw` (`Entschieden x ↔ ∃ a, x = einig a`) und `nachWahl_vollstaendig` (`Vollstaendig`, wie `…_vollstaendig` in F2). Das `Entschieden` war schon durch `lesartergebnis_maximal` festgelegt (die Mutanten `False`, `True` und `istEinig = false` scheitern auch ohne die neuen Sätze); jetzt zusätzlich ausdrücklich.
2. **Klasse 3 (überzogene Behauptung ohne Gegenbeispiel), im Arbeitsbaum behoben:** Die Befunde des Moduls sagen, Monotonie und Exaktheit gälten »in der Wahl der Lesart, nicht in den beiden Ergebnissen«. Für das »nicht« stand nur das Beispiel `zusammen_ja_nein` (`zusammen ja nein = offen`), kein Satz. Ergänzt: `zusammen_nicht_exakt : ¬ Exakt (fun p : Wertung × Wertung => zusammen p.1 p.2)` (bei `(ja, nein)` ist die Sicht offen, das Paar hat aber nur sich selbst als Verfeinerung; Gegenstück zu `tertium_nicht_exakt` und dem F1-Muster `…braucht_hb_*`) und `zusammen_monoton` (dieselbe Funktion in der Sprache der Schnittstelle). Die Behauptung stimmt also; `zusammen` ist monoton, nicht exakt. Die Kombinatoren `nachWahl_*` und `wahlBool_*` brauchen keine Zusatzvoraussetzung (sie gelten für jedes `a`, `b`; bei `a = b` ist `nachWahl a b .offen` einig, die Exaktheit ist dort leer).
3. **Klasse 3 (nicht mitbewiesener Teil), im Arbeitsbaum behoben:** Drei der neuen `…Lesarten`-Funktionen hatten weder Satz noch Beispiel, das die **Reihenfolge** der beiden Lesarten festlegt (die Docstrings behaupten »erste: …, zweite: …«, die `…W`-Sichten sind symmetrisch und sehen die Vertauschung nicht): `FLAG.Kalender.anspruchImMonatLesarten` (Mutant F06), `BPGG.Einstufung.blindLesarten` (B03, B06), `PKG.Standardprodukt.anspruchUebertragungLesarten` (P01 bis P03, auch die Mutanten »beide Lesarten gleich« und »Ausnahme `true`«). Ergänzt: in `lesarten_sicht_beispiele` zwei Gleichungen (März 2026, geboren 1. März 2002: `.abhaengig .berufsausbildung .zuAlt`; 15. Mai 2002: `.einig .berufsausbildung`), in `blindW_beispiele` drei (1/55 ohne Einschränkung `.abhaengig true false`, 2/60 mit Quadrantenanopsie `.abhaengig false true`, 1/100 `.einig true`), in `PKG` der neue Satz `anspruchUebertragungLesarten_beispiele` (vier Ausgänge). Alle sechs Mutanten sind danach getötet.
4. **Klasse 4 (falsches Datum), im Arbeitsbaum behoben:** `LAG/Abfertigung`, Dateikopf: »neun Tage im Abstand von 20 Tagen ab 1. 10. 2027 (bis 10. 3. 2028)«. Der neunte Tag ist der **9. 3. 2028** (1. 10. 2027 plus 160 Tage; 2028 ist ein Schaltjahr; Lean: `Datum.plusTage ⟨2027, 10, 1⟩ 160 = ⟨2028, 3, 9⟩`). Die Zählung (45 Paare, 10 / 15 / 20) stimmt.
5. **Klasse 4 (Rechtsprechung falsch beschrieben), im Arbeitsbaum behoben:** `FLAG/Kalender`, neuer Abschnitt »Sicht über beide Lesarten«: »VwGH 2601/77, einen Rechtssatz zum FamLAG, das dem FLAG vorausging«. `FamLAG 1967` ist die RIS-Bezeichnung **desselben** Gesetzes (Familienlastenausgleichsgesetz 1967; der Entscheidungstext nennt es selbst »(FLAG)«), kein Vorgänger. Ich habe beide Entscheidungen im **Volltext** gelesen (`JWT_…X00`, siehe unten) und den Satz entsprechend und um zwei Punkte ergänzt, die für die Güte der Belege sprechen (Rechtsprechungs-Abschnitt):
   * **2601/77** (29. 9. 1978): Das Kind ist am 1. Juli 1959 geboren, es geht um § 5 Abs 1 und § 10 Abs 2 FamLAG (Familienbeihilfe für Juli 1977, Rückforderung). Der VwGH hebt den Bescheid auf: Der Geburtstag zählt noch zum Anspruch (»Geburtstag … als jener Tag anzusehen ist, an dem ein Lebensjahr erst vollendet wird«; bei Rechtsverlust gilt das Ende, 24.00 Uhr, des Geburtstags). Das ist **genau** die Konstellation Monatserster und Altersgrenze und stützt `amGeburtstag` für die Altersgrenzen unmittelbar; für die Altersstufen (Erwerb; der Entscheidungstext unterscheidet Erwerb, Beginn 0.00 Uhr des Geburtstags, und Verlust) bleibt es eine Anwendung, ebenfalls des Geburtstagsmonats.
   * **95/08/0240** (19. 3. 1996, KUEG, AlVG § 31): weicht von 2601/77 ausdrücklich ab (»Der erkennende Senat vermag daher auch der … im hg. Erkenntnis vom 29. September 1978, Slg. Nr. 5301/F, vertretenen gegenteiligen Rechtsauffassung … nicht beizutreten«) und hält das Abweichen ohne verstärkten Senat für zulässig, »weil es sich im bezogenen Vorerkenntnis um eine Angelegenheit des Familienlastenausgleichsgesetzes … gehandelt hat«. Die spätere Entscheidung lässt 2601/77 für das FLAG also unberührt.
   * **Rechtsprechung für `mitAblaufVortag` im FLAG gibt es nicht** (RIS-Abfragen: `FamLAG 1967 §2` mit »Geburtstag«: nur 2601/77; mit mehreren Suchworten und `FLAG 1967 §2`: 0 Treffer). Die Gegenlesart ist eine Analogie aus 95/08/0240 (so schon der Kopf). Der Satz im Modul sagt das jetzt.
   Die Behauptung des Implementierers, `amGeburtstag` sei besser belegt, **stimmt**.
6. **Klasse 4 (Anführungszeichen), im Arbeitsbaum behoben:** In neun neuen Zeilen standen „…“ um Umschreibungen (»blind?«, »verjährt?«, »fristgerecht«, »nicht erfasst«, »kein Grund im Modell« …); nach AGENTS.md und `tools/zitate.py` ist „…“ dem Normwortlaut und Rechtssätzen vorbehalten. Auf »…« umgestellt (`BPGG/Einstufung`, `FLAG/Kalender`, `HSG/Beitrag`, `KFG/Begutachtung`, `LAG/UrlaubKarenz`, `Grundlagen/Lesarten`). Die Wörter „für die Begutachtung im Jahr 2027“ stehen weiter in „…“: das ist Normwortlaut (§ 132 Abs 37 Z 3 KFG).
7. **Hinweis, kein Fund (nicht behoben):** `FLAG.anspruchImMonatW` fragt nach `Anspruch.besteht`, nicht nach dem Anspruchsgrund. Verschiedene Gründe mit gleichem `besteht` (etwa `minderjaehrig` gegen `berufsausbildung` am 18. Geburtstag eines am Ersten Geborenen) geben `ja` bei `anspruchImMonatLesarten = abhaengig`. Das sagt die Docstring (»besteht nach dem Modell ein Anspruchsgrund?«) und `anspruchImMonatW_offen_gdw` (rechte Seite: `besteht` verschieden). Im Gitter des Modultextes sind beide Zählungen gleich (36).
8. **Hinweis, kein Fund:** `HSG.beitragLesarten` ist in zehn Jahren abhängig, obwohl der Befund im selben Modul die Lesart vom Ausgangswert durch die veröffentlichten Beträge stützt (Anwendung, keine Entscheidung). Das ist kein Widerspruch: Die Sicht sagt nur, dass die Wahl den Betrag ändert; das steht in der Docstring (»Keine wählt der Aufruf still«).

## Zahlen-Nachrechnung

Eigener Zähler in Lean (Scratchpad, nicht im Repo), das Gitter jeweils wie im Modultext; die Sicht wurde gegen die aus den **Basisfunktionen einzeln** gebildete Antwort (`ja` nur bei beiden `ja`/`true`, `nein` nur bei beiden `nein`/`false`, sonst `offen`) verglichen und die Lesarten selbst gegeneinander.

| Modul | Gitter | Eingaben | verschiedene Lesarten | `ja` | `nein` | `offen` | Abweichung |
|---|---|---|---|---|---|---|---|
| FLAG `anspruchImMonatW` | 730 Geburtstage 2002 und 2003 (24 Monatserste), 36 Monate 2025 bis 2027, behindert ja/nein, ohne Berufsausbildung oder im Studium (0 Semester, nicht erstes Jahr, Leistungsnachweis) | 105 120 | 36 | 42 150 | 62 934 | 36 | 0 |
| FLAG `vollendungsmonatLesarten` | dieselben 730 Geburtstage, Lebensjahr 3, 10, 19, 24 | 2 920 | 96 (24 mal 4) | | | | 0 |
| FLAG `grundbetragImMonatLesarten` | 365 Geburtstage 2023, 24 Monate 2025 und 2026 | 8 760 | 12 | | | | 0 |
| HSG `beitragLesarten` | Studienjahre 2010 bis 2030 | 21 | 10 (2017 bis 2026) | | | | 0; einig 11 (2015, 2016 und 9 mal `none`) |
| LAG `verjaehrtW` | Urlaubsjahr bis 31. 12. 2026, Karenz 2, 6, 12, 18 Monate, Beginn am Ersten der 12 Monate 2027, Stichtage 1. 1. 2029 bis 1. 1. 2032 (1 096 Tage) | 52 608 | 84 | 38 712 | 13 812 | 84 | 0 |
| IESG `zuschlagLesarten` | Beitragsgrundlage 0 bis 2 000 Cent, Sätze 100, 185, 450 | 6 003 | 4 239 abhängig | | | | 0; einig 1 764 (1 000 + 541 + 223) = genau Zuschlag 0, unabhängig mit `bgl * satz / 100000 = 0` gerechnet |
| BPGG `blindW` | Zähler 0 bis 12, Nenner 1 bis 120, vier Gesichtsfelder | 6 240 | 102 | 1 754 | 4 384 | 102 | 0; `offen` bei drei Gesichtsfeldern, nie bei `roehrenfoermig` |
| BPGG `sehNrLesarten` | dazu `taub` ja/nein | 12 480 | 204 | | | | 0 |
| KFG `fristgerecht2027Sicht` | fünf Kategorien, 27 Stichtage Oktober 2026 bis Dezember 2028, 51 Tage (1., 15., 28. von November 2026 bis März 2028) | 6 885 | 72 (Annahme 7) | 1 427 | 5 383 | 75 | 0; `fristgerecht2027` allein: 1 499 / 5 383 / 3; in allen 72 sagt es `ja`, die Sicht `offen` |
| LAG `verfuegungMoeglichW` | neun Tage ab 1. 10. 2027 im Abstand von 20 Tagen (**bis 9. 3. 2028**), Verfügung nicht vor Beendigung | 45 Paare | 20 | 10 | 15 | 20 | 0 (Lebensversicherung und Standardprodukt; Auszahlung 45 mal `ja`) |
| PKG `anspruchUebertragungW .offen` | dieselben 45 Paare mit und ohne § 14 Abs 2 BMSVG | 90 | 20 | 10 | 60 | 20 | 0; gleich `sichtBool` und gegen `anspruchUebertragungLesarten.istEinig` |

Die Gegenlesart habe ich für KFG **unabhängig** neu geschrieben (`gegen`: wörtlich »Begutachtung im Jahr 2027« mit Stichtag Februar bis Juli in **jedem** Jahr, ohne die Einschränkung auf 2028 aus `fristgerechtAmTagJahr`): 0 Abweichungen gegen `fristgerechtAmTagJahr`, `fristgerecht2027Jahr` und die Sicht. Die Einschränkung auf 2028 verliert also nichts: für Stichtage ab 2029 und vor 2027 liegt die Begutachtung im Jahr 2027 in beiden Fenstern (alt und neu) außerhalb.

## Prüfaufträge

### (1) Bestehende Ergebnisse unverändert

* **Diff der entfernten Zeilen** (`git diff -U0 AustrianLawLean AustrianLawLean.lean | grep '^-[^-]'`): fünf Zeilen, alle Docstring oder Kopf (siehe Gesamturteil). Neu sind `def`, `theorem`, `instance` (`Verfeinerbar (Lesartergebnis α)`), `import AustrianLawLean.Grundlagen.Lesarten` in neun Dateien und der Eintrag in `AustrianLawLean.lean`.
* **Aufrufer:** `lake build AustrianLawLean --wfail`, 2 963 Jobs, **Exit 0** (nach allen meinen Änderungen, auch alle Abhängigen von `Lesarten`), keine Warnung; `verify/check_snapshots.sh` Exit 0.
* **Sicht `offen` ⇔ Lesarten verschieden; `ja`/`nein` nur bei gleichen Lesarten:** in Lean bewiesen (`sichtBool_offen_gdw`, `sichtBool_ja_gdw`, `sichtBool_nein_gdw`, `sichtVon_vergleich`, `sichtVon_offen_gdw`) und im Gitter gegengerechnet (Tabelle). Zwei Stellen, an denen »Lesarten verschieden« genauer zu lesen ist: `anspruchImMonatW` (`besteht`, Hinweis 7) und `fristgerecht2027Sicht` (verschieden unter vier Antworten, `fristgerecht2027Sicht_gdw`).

### (2) Rechtlich (RIS, `tools/ris.py`)

* **FLAG:** Fund 5 (Volltext von 2601/77 und 95/08/0240, `ris.py judikatur … --text`, Entscheidungstexte unter `https://ris.bka.gv.at/Dokument.wxe?Abfrage=Vwgh&Dokumentnummer=JWT_1977002601_19780929X00` und `JWT_1995080240_19960319X00`; der Rechtssatz-Text allein steht unter `…X01`/`…X02`). § 2 Abs 1 FLAG gelesen (`NOR40280887`): Altersgrenzen und Wortlaut des Kopfes unverändert.
* **HSG § 38** (`NOR40256629`): Abs 3 Satz 1 bis 5 gelesen; Satz 4 (Ausgangswert Juni 2014) und Satz 1 (»erhöht sich je Studienjahr«) tragen beide Lesarten, wie der Modulkopf sagt. 28,00 gegen 25,50 Euro für 2026/27 stimmt (Lean: `beitragLesarten 2026 = .abhaengig (some 2800) (some 2550)`).
* **LAG § 100 Abs 7** (`NOR40232719`): Wortlaut im Kopf stimmt mit dem RIS-Text überein; »um den Zeitraum der Karenz« ist nach Monaten oder Tagen lesbar (beides Lesarten, keine Rechtsprechung, Abfragen im Kopf). Die Sicht ist auf eine Karenz in ganzen Monaten beschränkt (die einzige Karenz, die beide Rechnungen verstehen); Docstring sagt es (»für dieselbe Karenz«, `Karenzteil.ganzeMonate`).
* **IESG § 12** (`NOR40248364`): Abs 1 Z 4 »Zuschlag zu dem vom Dienstgeber zu leistenden Anteil des Arbeitslosenversicherungsbeitrages« trägt beide Lesarten (Beitragsgrundlage gegen Anteil); Abs 3 Satz 1 (0,45 vH) passt zum dritten Satz im Gitter. `zuschlagLesarten_einig_gdw` ist echt: einig genau bei Zuschlag 0, bewiesen mit `vomAnteil_klein`.
* **BPGG § 4a Abs 5:** Der Wortlaut (»kleiner oder gleich 0,02 (1/60)«, 0,03 (2/60), 0,06 (4/60), 0,1 (6/60)) nennt Dezimalzahl und Bruch, die in Abs 5 nicht dasselbe sind; beide Lesarten sind echt, keine Rechtsprechung dazu (Kopf des Moduls). Die Sicht ist genau auf diesen Streifen beschränkt (drei Gesichtsfelder, nie `roehrenfoermig`: 0,1 = 6/60).
* **KFG § 132 Abs 37 Z 3** (`NOR40279611`, Kopf mit `tools/zitate.py` gegen RIS geprüft): Der Wortlaut »Für Fahrzeuge, deren Stichtag … in den Monaten Februar bis Juli liegt, gelten für die Begutachtung im Jahr 2027 die … Fristen … auch nach dem 18. Mai 2027 weiter« lässt beide Lesarten zu: Stichtag im Jahr 2027 (Modell) oder Begutachtung im Kalenderjahr 2027 (Gegenlesart). **`fristgerechtAmTagJahr` stimmt wörtlich mit der zweiten Lesart überein** (siehe unabhängiger Nachbau; Die Mutanten K01 bis K22 töten die Grenzen (Jahr, Monat 2 und 7 beidseitig, `vorNovelle`, beide `LesartZ3`, Kategorien), bis auf den äquivalenten K18); sie ist als »Gegenlesart zu Annahme 7« gekennzeichnet, im Dateikopf, in Annahme 7 und im Befund als Lesart, die das Modell nicht wählt, **kein neuer Rechtssatz und keine neue Rechtsbehauptung** (der Fund-Klasse-1/2-Risiko-Fall tritt nicht ein). Die Sätze `fristgerechtAmTagJahr_nur_2028` und `fristgerechtAmTagJahr_zusaetzlich` sind echt (der zweite beweist über alle Kategorien und Tage, dass unter `zusaetzlich` die Gegenlesart nichts ändert, mit der Voraussetzung `t.monat ≤ 12`, die dasteht).
* **PKG/LAG (BMSVG § 17 Abs 4, § 73 Abs 43; LAG § 95):** Beide Module sagen, dass das Gesetz die Anknüpfung nicht regelt (Issue #179 und #323); die Sicht ist die Sicht beider Anknüpfungen, kein Urteil. `anspruchUebertragungW_offen_eq_sichtBool` ist bewiesen, `verfuegungMoeglichW_entschieden_gleiche_fassung` ist echt.
* **Zitate** (`python3 tools/zitate.py` über die acht geänderten Fachdateien und `Lesarten.lean`, verglichen mit der `HEAD`-Fassung, Zeilennummern bereinigt): 37 Meldungen vorher, 37 nachher, **keine neue**.

### (3) Modell: `Lesarten.lean`

* **Sätze echt:** keiner trivial (`zusammen_comm`, `zusammen_assoc`, `…_gdw` sind Fallunterscheidungen über drei Werte, `sichtVon_offen_gdw` hat die nötige Voraussetzung `∀ a, f a ≠ .offen`). `sichtVon_einig_entschieden` verlangt ebenfalls `hf`. Das Beispiel `zusammen_ja_nein` ist jetzt durch `zusammen_nicht_exakt` begründet (Fund 2).
* **Instanz `Verfeinerbar (Lesartergebnis α)`:** richtig (Fund 1): reflexiv, abhängig wird genau durch die beiden Lesarten verfeinert, entschieden heißt einig, `lesartergebnis_maximal` bewiesen. Ob `Verfeinert` transitiv ist, ist nicht Teil der Schnittstelle (AGENTS.md; `Grundlagen.WertungSchnittstelle` verlangt es nicht).
* **`Exakt` in den Ergebnissen gilt nicht:** stimmt, jetzt als Satz (Fund 2). `nachWahl_exakt` und `wahlBool_exakt` gelten; `offen_gdw` liefert beide `…_offen_gdw`.
* **Keine Bool-Voreinstellungen, kein `sorry`, kein `native_decide`:** `python3 verify/kernlogik.py` Bestand 1 457 unverändert, 0 harte Verstöße; `verify/Axioms.lean` OK (204 688 Deklarationen). Kein `structure` mit Voreinstellung in `Lesarten.lean`.
* **Kombinatoren mit Voraussetzung:** `nachWahl_*` und `wahlBool_*` brauchen keine Zusatzvoraussetzung (kein `…braucht_hb_*` nötig). `sichtVon_offen_gdw` und `sichtVon_einig_entschieden` tragen die Voraussetzung `hf : ∀ a, f a ≠ .offen` im Satz; sie ist nötig (bei `f a = .offen` ist die Sicht auch bei gleichen Lesarten `offen`), die Docstrings nennen sie.
* **Namen und Seiten:** `site/module.md` nennt alle neuen Namen, `verify/check_links.sh` grün (182 823 Einträge); `befunde.html`, `inhalt/faelle.html`, `diagramme/ablaeufe.html` und die übrigen Ausnahmeseiten **nicht gewachsen** (`verify/check_seitengroesse.sh`: alle »Ausnahme, unverändert«); `plan.html` 174 268 Byte von 186 368, Reserve 12 100 Byte.

### (4) Mutationstest

85 Mutanten, **84 getötet**, 1 äquivalent (K18: `neu || alt || neu` statt `alt || neu`, dieselbe Bool-Funktion). Methode wie in F2: Schattenkopie der Datei je Mutant, `lake env lean` über die gebauten `.olean`, `tools/begrenzt.sh`, `BEGRENZT_MAX=5G`; Kontrolllauf der neun unveränderten Dateien: alle bauen. Getötet heißt: Lean meldet einen Fehler (Beweis oder Beispiel).

| Datei | Mutanten | Arten |
|---|---|---|
| `Grundlagen/Lesarten` | 32 (L01 bis L32) | `vergleich` (Zweige und Reihenfolge), `istEinig`, `erste`, `zweite`, `spiegel`, `moegliche` (beide Fälle), `sichtVon` (beide Fälle, `=`/`≠`), `zusammen` (drei Fälle), `sichtBool`, Instanz (`Verfeinert`: beliebiges `e`, `istEinig = true`, ohne `x = y`; `Entschieden`: `false`, `True`, `False`), `nachWahl` (drei Zweige), `wahlBool` (drei Zweige), vier Beispiele gekippt |
| `FLAG/Kalender` | 8 | beide `…Lesarten` (gleiche Lesart zweimal, vertauscht), `anspruchImMonatLesarten` (zweite Lesart, Reihenfolge), `anspruchImMonatW` (`!besteht`, `== .berufsausbildung`) |
| `HSG/Beitrag` | 2 | zweimal dieselbe, vertauscht |
| `IESG/Zuschlag` | 2 | vertauscht, zweimal dieselbe |
| `BPGG/Einstufung` | 6 | `blindW` (zweimal dieselbe Lesart), `blindLesarten` (vertauscht, gleich), `sehNrLesarten` (vertauscht, gleich) |
| `KFG/Begutachtung` | 22 (K01 bis K22) | `fristgerechtAmTagJahr`: `vorNovelle` gekippt, Jahr 2027 und 2028, Monat 2 gegen 1 und 3, Monat 7 gegen 6 und 8, beide Fassungen je Lesart, `&&` statt `||`, Rückfall, Vorzeichen des Abstands, Einschränkung auf Pkw und auf `≥ 2028`; `fristgerecht2027Jahr` (`ja`/`nein` vertauscht), `…Lesarten` (vertauscht), `…Sicht` (zweimal dieselbe), `…Antworten` (eine Antwort weg), ein Beispiel gekippt |
| `LAG/UrlaubKarenz` | 5 | vertauscht, `k + 1` je Seite, gleiche Lesart zweimal, Karenz leer |
| `LAG/Abfertigung` | 5 | vertauscht, beide Anknüpfungen gleich, Ausnahme `false` |
| `PKG/Standardprodukt` | 3 | vertauscht, gleich, Ausnahme `true` |

**Überlebende des ersten Laufs (alle erklärt und geschlossen):** F06, B03, B06, P01, P02, P03 sind keine äquivalenten Mutanten, sondern echte Lücken (Fund 3: kein Satz und kein Beispiel hält die Reihenfolge der Lesarten fest, weil die `…W`-Sichten symmetrisch sind). Nach den Beispielen alle getötet. K18 ist äquivalent (siehe oben). Ohne die Sätze aus Fund 1 überlebten außerdem X09 und X17 (Kontrolllauf gegen die Kopie ohne `lesartergebnis_verfeinert_gdw`, `mem_moegliche_vergleich`, `lesartergebnis_entschieden_gdw`, `nachWahl_vollstaendig`); mit ihnen sind sie getötet. Das `Entschieden` der Instanz ist durch `lesartergebnis_maximal` und `lesartergebnis_entschieden_gdw` festgelegt (Mutanten L20 bis L22 getötet, auch ohne die neuen Sätze). Die BAD-COUNT-Meldungen des ersten Laufs (K04, K05, K12) waren Fehler meiner Ersetzungsmuster, nicht Überlebende; sie sind mit eindeutigen Mustern nachgelaufen und getötet.

## Issue-Kandidaten

Keine.

## CORRECTIONS.md-Kandidat

**Keiner.** Kein bestehendes Ergebnis ändert sich (Diff, Bau, Schnappschüsse, Zählung); neu sind nur zusätzliche Sichten und Sätze. Die Berichtigungen der Funde 4 bis 6 sind Prosa der Klasse 4 (AGENTS.md 3.4: keine Zeile).

## Gate

Von mir gelaufen, nach allen meinen Änderungen, im echten Baum (`source ~/scratch/lean/env.sh`, `BEGRENZT_MAX=5G`; Rückgabewerte geprüft, nicht über `| tail`):

* `tools/begrenzt.sh lake build AustrianLawLean --wfail`: **Exit 0** (2 963 Jobs, 0 Warnungen).
* `verify/check_sources.sh`: **Exit 0**, `OK: Quellen` (Kernlogik: Bestand 1 457, 0 harte Verstöße, 1 Warnung `KMG/Prospektverfahren`, nicht aus diesem Paket).
* `tools/begrenzt.sh lake env lean verify/Axioms.lean`: **Exit 0**, 204 688 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: **Exit 0**.
* `verify/check_snapshots.sh`: **Exit 0**, alle Schnappschüsse gleich.
* `verify/check_links.sh`: **Exit 0**, 182 823 Einträge.
* `python3 verify/kernlogik.py`: **Exit 0**, Bestand 1 457.
* `verify/check_seitengroesse.sh`: **Exit 0**, keine Seite über ihrer Grenze; keine Ausnahmeseite gewachsen; `plan.html` Reserve 12 100 Byte.
* `tools/dot_export.sh --pruefen`: **Exit 0**.
* `python3 tools/zitate.py` (Fachdateien und `Lesarten.lean`) gegen `HEAD`: keine neue Meldung.

## Geänderte Dateien (im Arbeitsbaum, ungestaged)

`AustrianLawLean/Grundlagen/Lesarten.lean` (sechs Sätze, ein Anführungszeichen), `AustrianLawLean/FLAG/Kalender.lean` (Rechtsprechungssatz, zwei Beispielgleichungen, Anführungszeichen), `AustrianLawLean/BPGG/Einstufung.lean` (drei Beispielgleichungen, Anführungszeichen), `AustrianLawLean/PKG/Standardprodukt.lean` (Satz `anspruchUebertragungLesarten_beispiele`), `AustrianLawLean/LAG/Abfertigung.lean` (Datum), `AustrianLawLean/HSG/Beitrag.lean`, `AustrianLawLean/KFG/Begutachtung.lean`, `AustrianLawLean/LAG/UrlaubKarenz.lean` (nur Anführungszeichen), `PLAN.md` (Mutationszahl im Eintrag „Paket I“), `reviews/2026-12-13-paket-i-lesarten.md`.

## Werkzeuge und Quellen

* **RIS (je einmal):** `ris.py "Hochschülerinnen- und Hochschülerschaftsgesetz 2014" § 38`, `"Insolvenz-Entgeltsicherungsgesetz" § 12`, `"Bundespflegegeldgesetz" § 4a`, `"Landarbeitsgesetz 2021" § 100`, `"Familienlastenausgleichsgesetz 1967" § 2`; Judikatur `FamLAG 1967 §2` (Suchwort »Geburtstag«, VwGH) und je zwei Zusatzabfragen; Volltexte von 2601/77 und 95/08/0240 über `ris.bka.gv.at/Dokument.wxe`; Stand 13. 12. 2026; Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
* **Unabhängige Rechnung (Scratchpad, nicht im Repo):** `scratchpad/ir/z/{flag,mix,kfg,ab}.lean` (Zähler je Modul), Mutationen `scratchpad/ir/mutants.py` (85 Mutanten, je Mutant eine Schattenkopie in `mut/`).
