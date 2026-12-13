# Semantisches Review vom 13. Dezember 2026: Paket H2 (SchBG Z 3 und Dauer als Wertung, Kleinsätze, BTVG; Gruppe 9 aus `paket/entscheidungen-empfehlungen.md` C5; Issues #789, #791, #777)

Geprüft nach `AGENTS.md` (3 »Verbindliche Arbeitsweise«, 3.2 Wertung und Ehrliche Ergebnistypen, 3b, Kernlogik-Regeln, Verfahren für `CORRECTIONS.md`) und `.agents/skills/semantische-pruefung/SKILL.md`; Maßstab: `reviews/2026-12-13-paket-h1-pflichtfelder.md` und `reviews/2026-12-12-paket-b-freiwg.md`. Geprüft ist der Arbeitsbaum (nichts committet): `SchBG/Anspruch.lean`, `SchBG/Hoehe.lean`, `SchBG/Besondere.lean`, `BTVG/Ratenplan.lean`, `Faelle/Schulbeihilfe.lean`, `Fragen/Schuelerbeihilfe.lean`, `Fragen/Bautraeger.lean`, `PLAN.md`, `site/module.md`. Der Bericht des Implementierers war der Ausgangspunkt, nicht der Beleg; jede Zahl unten ist neu gerechnet.

Im Arbeitsbaum habe ich zusätzlich geändert (nichts am Verhalten): `SchBG/Anspruch.lean` (neue Sätze `ausserBetracht_vollstaendig`, `grund_vollstaendig` und Hilfssatz `Stellung.verfeinert_gleich`; Prosa zu Annahme 2 und 5; neuer Rechtsprechungseintrag BVwG W128 2344811-2; erweiterter Absatz »Abfragen«), `Fragen/Schuelerbeihilfe.lean` (ein Satz der Antwort zu `frage_ehegatte_arbeitet_weiter`: Zweck und Dauer als Wertung `ja`) und `PLAN.md` (Mutationszahl im Eintrag »Paket H2«). `CORRECTIONS.md` und `paper/` sind unberührt.

## Gesamturteil: committen: ja

**Kein Fund der Klasse 1 oder 2.** Die Beweise sind echt (`lake env lean verify/Axioms.lean` grün, nur `propext`, `Classical.choice`, `Quot.sound`), die neuen Pflichtfelder haben keine Voreinstellung (Ratchet unverändert 1460), `Monoton` und `Exakt` für `Aufgabe`, `Antrag`, `Grund` sind echt (Lesen-einmal-Ausdrücke, nicht trivial), und alle bisherigen Eingaben rechnen wirklich gleich (Gitter unten, 0 Abweichungen). Alle 22 Beträge von `betraegeGesetz`, `betraege2025`, `betraege2026` und die drei Beträge des § 10 Abs 1a stimmen mit dem RIS überein. Die Mutationsprüfung ergab im Stand des Implementierers 5 Überlebende (Prüflücke, Klasse 3), die jetzt durch zwei Sätze getötet sind; danach 317 von 317 nicht äquivalenten Mutanten getötet.

## Funde

### Klasse 1 und 2

Keine.

### Klasse 3 (Prüflücke, im Arbeitsbaum geschlossen)

1. **`Entschieden` der Eingabe-Instanzen von `Aufgabe` und `Antrag` (und `Stellung`) war durch keinen Satz festgelegt.** Fünf Mutanten (`Entschieden` immer wahr beziehungsweise immer falsch, ein Feld weggelassen; a31, a32, a38, a39, a45) überlebten, weil `ausserBetracht_monoton`, `ausserBetracht_exakt`, `grund_monoton` und `grund_exakt` die Instanz zwar verwenden, aber nicht bestimmen, was »entschieden« heißt. Neu: `ausserBetracht_vollstaendig` und `grund_vollstaendig` (über `Exakt.vollstaendig`; Hilfssatz `Stellung.verfeinert_gleich`). Beide Sätze sind echt: Zwei entschiedene Eingaben, von denen die eine die andere verfeinert, sind gleich. Danach sterben alle fünf.

### Klasse 4 (Prosa, im Arbeitsbaum behoben)

2. **Annahme 2 (`mindestensEinJahr`): »bei Antragstellung zu Beginn des Schulbesuchs eine Prognose, später eine Tatsache«** stand als Tatsachenbehauptung über das Gesetz. Der Wortlaut des § 3 Abs 6 (»für mindestens ein Jahr aufgegeben wurde«) sagt nicht, ob rückblickend oder vorausblickend gemeint ist. Jetzt als Lesart formuliert (am Beginn des Schulbesuchs kann das Jahr noch nicht vergangen sein, dann Prognose, sonst Tatsache), mit dem Satz »zu dieser Frage keine Rechtsprechung gefunden«. Die Wertung ist der ehrliche Typ.
3. **Annahme 5 (Z 3, derselbe Elternteil)** sagte nichts dazu, ob die fünf Jahre zusammenhängen müssen. Jetzt: »und ob die fünf Jahre zusammenhängen müssen, sagt der Text nicht«. Die Annahme selbst (derselbe Elternteil muss beides erfüllen) ist richtig: § 1a Z 3 lautet »zumindest ein Elternteil in Österreich durch wenigstens fünf Jahre einkommensteuerpflichtig war und in Österreich den Mittelpunkt seiner Lebensbeziehungen hatte«.
4. **BVwG 29. 6. 2026, W128 2344811-2 (§ 3 Abs 6) fehlte im Kopf.** Das Erkenntnis passt unmittelbar zu `aufgegeben : Bool`: „Eine Einschränkung auf bloß geringfügige Einkommen ist damit ausgeschlossen.“ und „Damit wurde die Berufstätigkeit nicht im Sinne des § 3 Abs. 6 SchBeihG aufgegeben.“ (beide Sätze gegen den Entscheidungstext geprüft; ECLI:AT:BVWG:2026:W128.2344811.2.00). Eingetragen, mit dem Vermerk, dass die dort genannten Erläuterungen (ErläutRV 1593 BlgNR 18. GP 6) so zitiert und nicht selbst gelesen sind. Die Abfrage `SchBeihG 1983 §3` am BVwG liefert 6 Entscheidungen; fünf davon habe ich im Volltext auf „mindestens ein Jahr“ und „Intensivierung“ durchsucht; nur W128 2344811-2 und W277 2316443-1 behandeln Abs 6.
5. **»Mittelpunkt der Lebensbeziehungen« ohne Beleg dafür, dass es eine Wertung ist.** Zu § 1a Z 3 gibt es keine Rechtsprechung (VwGH: 0 Treffer; BVwG: ein Treffer, W203 2309164-2, der § 1a nur zitiert und Z 1 betrifft). Die Wertung stützt jetzt der Absatz »Abfragen« durch zwei Entsprechungen, ausdrücklich nur als Analogie: § 1 Abs 7 und 8 MeldeG (»bei einer Gesamtbetrachtung der beruflichen, wirtschaftlichen und gesellschaftlichen Lebensbeziehungen«, mit VwGH Ro 2016/01/0011) und § 2 Abs 8 FLAG (»zu dem sie die engeren persönlichen und wirtschaftlichen Beziehungen hat«). Sie binden unter § 1a SchBG nicht.
6. **`frage_ehegatte_arbeitet_weiter`:** Die Antwort sagte »Zweck als Wertung `ja`«; das Beispiel setzt aber zwei Wertungen (Zweck und Dauer). Jetzt »Zweck und Dauer („mindestens ein Jahr“) als Wertung `ja`«.

### Hinweise (nicht behoben, kein Fehler)

7. **Z 3 steht in zwei getrennten Feldern** (`fuenfJahreSteuerpflichtig`, `mittelpunktLebensbeziehungen`). Ein Aufrufer kann die fünf Jahre des Elternteils A mit dem Mittelpunkt des Elternteils B mischen; das gäbe fälschlich `ja`. Das Modell dokumentiert die Annahme; der saubere Weg ist eine Liste der Elternteile (»es gibt einen«), siehe Issue-Kandidat.
8. **Die Einkommensteuerpflicht (§ 1 EStG; unbeschränkt oder beschränkt, zusammenhängend oder nicht) wird nicht geprüft**; `fuenfJahreSteuerpflichtig` ist ein Tatsachenfeld des Antragstellers. Die fünf Jahre selbst sind im Kern eine Tatsache.
9. **`Faelle/Schulbeihilfe`** gibt für eine österreichische Staatsbürgerin `fuenfJahreSteuerpflichtig = false` und `mittelpunktLebensbeziehungen = .offen` an. Harmlos, weil Z 1 (Staatsbürger) schon genügt; aber das Beispiel zeigt dann nichts über Z 3.
10. **Erläuterungen ErläutRV 1593 BlgNR 18. GP 6** sind nur zitiert, nicht gelesen (siehe 4).

## Werkzeuge und Quellen

Gesetzestext und Verordnungen aus dem RIS (`tools/ris.py`): § 1a, § 3 Abs 6, §§ 5 bis 12 SchBG; Schulbeihilfenverordnung 2025 (NOR40271518) und 2026 (NOR40281165) samt Anmerkungen in den §§ 9, 10, 11, 11a, 12; § 10 BTVG. Rechtsprechung: BVwG (RIS Bundesverwaltungsgericht) und VwGH (Justiz und Entscheidungstexte), jeweils mit Volltext, wo oben gesagt. Rechnen und Gegenproben: Lean (`#eval` gegen ein aus HEAD gebautes Schwestermodul `AltH2/AnspruchAlt`), Python (`mut.py`, `mutlib.py` mit Überlagerung der gebauten `.olean`-Dateien; alles im Scratchpad unter `h2r/`, nichts im Repo). Lean nur über `tools/begrenzt.sh`.

## Die Prüfaufträge

### Rechtslage

- **§ 1a Z 3:** Wortlaut bestätigt, Annahme 5 richtig (siehe Fund 3). Die fünf Jahre sind im Kern eine Tatsache; der Rechtsgehalt liegt in »einkommensteuerpflichtig« (Hinweis 8). »Mittelpunkt der Lebensbeziehungen« ist eine Gesamtbeurteilung, also eine Wertung; das Modell trennt sie von den fünf Jahren (Pflichtfeld `Wertung`), wie AGENTS 3.2 verlangt (Tatsache und Rechtsfrage in getrennten Feldern).
- **§ 3 Abs 6:** `aufgegeben : Bool` trägt (BVwG W128 2344811-2: jede fortlaufende, auch geringfügige Tätigkeit heißt nicht aufgegeben). `mindestensEinJahr : Wertung` ist der ehrliche Typ (Fund 2); `ausserBetracht` rechnet Kleene: `aufgegeben = false` gibt `nein` (feststehend schlägt offen), Zweck `nein` gibt `nein`, sonst `offen`, und `ja` nur, wenn alle `ja` sind.
- **Beträge:** Alle 22 Beträge der drei Tabellen (`betraegeGesetz`, `betraege2025`, `betraege2026`) habe ich per Skript gegen Z 2 und Z 6 bis 26 beider Verordnungen und gegen die Anmerkungslisten der §§ 9, 11, 11a, 12 SchBG verglichen: alle gleich; die »statt«-Beträge 2026 sind die »mit«-Beträge 2025. § 10 Abs 1a: 962/450/170 (Gesetz), 1168/546/206 (2025), 1200/561/212 (2026): gleich. Die neuen Beispiele in `Hoehe` und `Besondere` (`eltern_und_ehegatte` 1182/1611/1467; `behindertes_kind_beihilfe` 2983/3403/3966/4386; `monatsbetrag_bestandteile`) habe ich von Hand nachgerechnet: richtig.
- **§ 10 BTVG (#777):** Plan B 10/30/20/12/17/9 Prozent plus der Rest von 2 Prozent; Plan A 15/35/20/12/12/4. Der Satz `vor_baubeginn_feststehender_mangel` und die »Ja«-Frage `frage_ratenplan_b_rohinstallationen` (60 Prozent bis zur Fertigstellung der Rohinstallationen) stimmen mit dem Gesetz überein; `pruefen` ist unverändert, der Fragetext ist mit dem Satz im Einklang.
- **Zitatzeichen:** `python3 tools/zitate.py` über die 7 geänderten Lean-Dateien: 49 Meldungen in HEAD, 49 im Arbeitsbaum, nach Abzug der Zeilennummern identisch. Es gibt keine neue Meldung; die 49 sind vorbestehende Auszüge aus Entscheidungen.

### Modell

- `Verfeinerbar` für `Aufgabe`, `Antrag`, `Grund` sind echt; `grund_monoton`, `grund_exakt` (über `Antrag.entscheide` und `grund_entscheide`), `ausserBetracht_monoton` und `ausserBetracht_exakt`, `einkuenfte_*_exakt` sind nicht trivial. Die Lücke in `Entschieden` ist geschlossen (Fund 1).
- `z3Elternteil = Wertung.und (ausBool fuenfJahreSteuerpflichtig) mittelpunktLebensbeziehungen` ist Kleene (nein schlägt offen, `ja` nur bei beidem `ja`).
- Pflichtfelder: `fuenfJahreSteuerpflichtig` und `mittelpunktLebensbeziehungen` sowie `Aufgabe.mindestensEinJahr` haben keine Voreinstellung; alle Aufrufer (`Faelle/Schulbeihilfe`, `Fragen/Schuelerbeihilfe`, die Beispiele im Modul selbst) schreiben sie aus.
- `Hoehe`, `Besondere`, `Ratenplan`: laut Quelldiff nur neue Sätze, Prosa und ein neues `def` (`Betraege.inVerordnungsreihenfolge`); `pruefen` und die Höhenformeln sind unverändert.

### Vollständige Liste der Ergebnisänderungen

Ich habe sie unabhängig gerechnet: das Schwestermodul aus HEAD (`AltH2/AnspruchAlt`, alter `elternteilFuenfJahre : Bool`) und die neue Fassung über ein Gitter von 170 100 Eingaben (alle Staatsangehörigkeits- und Z-2-Stellungen, Z 3, Heim und Schule, Wertungen aller Felder) nebeneinander ausgewertet.

| Eingabe | Abweichung gegen die alte Fassung |
|---|---|
| `fuenfJahreSteuerpflichtig = true`, Mittelpunkt `ja` | 0 Abweichungen (= alter `true`) |
| `fuenfJahreSteuerpflichtig = false`, jeder Mittelpunkt | 0 Abweichungen (= alter `false`) |
| `true`, Mittelpunkt `nein` | 1330 von 28 350 Eingaben: `ja` wird `nein`, `offen` wird `nein`; wo Z 2 `offen` ist, wird `ja` zu `offen` (`oder offen nein` ist `offen`) |
| `true`, Mittelpunkt `offen` | 700 von 28 350 Eingaben: `ja` wird `offen`; Heim `ja`, Schule `nein` wird `offen` |
| `Aufgabe` mit `mindestensEinJahr` in `{ja, nein}` | 0 Abweichungen auf 144 Paaren; 180 neue Paare mit `offen` sind jetzt ausdrückbar |

Die Abweichungen treten nur bei Eingaben auf, die vorher nicht ausdrückbar waren (Z 3 erfüllt, Mittelpunkt `nein` oder `offen`), und nur bei den Stellungen EWR (Z 2 `nein` oder `offen`), Drittstaat (Z 2 `nein` oder `offen`) und »sonstige«. Für Österreicher, Flüchtlinge und EWR oder Drittstaat mit Z 2 `ja` ändert sich nichts. **Die Behauptung des Implementierers »alle bisherigen Eingaben rechnen gleich« ist bestätigt.** (Seine eigene Zahl, 1218 von 48 600 mit 630 `nein` und 588 `offen`, stammt aus einem anderen Gitter; das Muster ist dasselbe.) Hoehe, Besondere, Ratenplan: keine Ergebnisänderung.

### Mutationsprüfung

Kopien im Scratchpad, Lean nur über `tools/begrenzt.sh`; Kontrolläufe mit unveränderten Kopien bauen und überleben erwartungsgemäß.

| Modul | Mutanten | Ergebnis |
|---|---|---|
| `SchBG/Anspruch` | 80 | 80 getötet (vor den neuen Sätzen: 67 von 72, die 5 Überlebenden sind Fund 1; a81 bis a88 laufen erst nach den Ergänzungen) |
| `SchBG/Hoehe` | 173 | 172 getötet, 1 äquivalent (`+ 10001` statt `+ 10000` in `teilEuro`: alle erreichbaren Werte sind durch 5 teilbar, 9999 nie erreichbar). Darin 132 Beträge (22 × 3 Tabellen × ±1) und 41 Formel- und Anwendungsmutanten |
| `SchBG/Besondere` | 25 | 25 getötet (9 Beträge ±1 und Formelmutanten) |
| `BTVG/Ratenplan` | 38 | 38 getötet (alle 12 Raten ±1 und die übrige Logik) |
| `Fragen/Bautraeger` | 2 | 2 getötet (Rohinstallationen 19 und 21 Prozent) |
| Summe | 318 | **317 von 317 nicht äquivalenten getötet**, 1 äquivalent; im Stand des Implementierers 5 Überlebende |

## Issue-Kandidaten

Nicht angelegt (laut Auftrag).

1. **Z 3 als Liste der Elternteile.** `Antrag.elternteile : List Elternteil` mit `fuenfJahreSteuerpflichtig : Bool` und `mittelpunktLebensbeziehungen : Wertung` je Elternteil, und Z 3 als »es gibt einen Elternteil, der beides erfüllt« (Kleene-`oder` über die Liste). Das beseitigt das Mischen zweier Elternteile (Hinweis 7). Dazu die Rechtsfrage: Was heißt »einkommensteuerpflichtig« (unbeschränkt oder auch beschränkt, zusammenhängend oder nicht)? Quellen suchen: Erläuterungen zur Einführung des § 1a, Lehre.
2. **»Mindestens ein Jahr« in § 3 Abs 6: Prognose oder Tatsache?** ErläutRV 1593 BlgNR 18. GP 6 lesen (bisher nur über BVwG W128 2344811-2 zitiert) und, falls sie es klären, die Lesart im Kopf von `SchBG/Anspruch` festschreiben.
3. **`Vollstaendig` für die übrigen `Verfeinerbar`-Instanzen.** Die Lücke aus Fund 1 (kein Satz bestimmt `Entschieden` der Eingabe-Instanz) dürfte in anderen Modulen mit selbstgeschriebenen `Verfeinerbar`-Instanzen genauso bestehen; mit dem Muster `Exakt.vollstaendig` und einem Mutationslauf über die Instanzen prüfen.

## CORRECTIONS.md-Kandidat

Fertige Zeilen für die Tabelle (Kopfzeile des Formats wie bei den Zeilen von Paket H1; `<Commit>` ist ein Platzhalter). Keine Zeile für #791 und #777: dort kommen nur Sätze, Prosa und eine Frage dazu, keine Ergebnisänderung.

| 13. 12. 2026 | `SchBG/Anspruch.lean` (`anspruchsberechtigt`, `z3Elternteil`, `Antrag`; § 1a Z 3 SchBG) | Der Parameter `elternteilFuenfJahre : Bool` stand für beide Voraussetzungen der Z 3 zugleich (fünf Jahre einkommensteuerpflichtig und Mittelpunkt der Lebensbeziehungen in Österreich); der Mittelpunkt, eine Gesamtbeurteilung, war damit als Tatsache `true` oder `false` gesetzt und konnte nicht offen bleiben. | Zwei Pflichtfelder (Parameter und `Antrag`-Felder) ohne Voreinstellung: `fuenfJahreSteuerpflichtig : Bool` und `mittelpunktLebensbeziehungen : Wertung`; `z3Elternteil` rechnet `Wertung.und` (Kleene). Alle bisherigen Eingaben rechnen gleich (der alte `true` ist `(true, ja)`, der alte `false` ist `false` mit jedem Mittelpunkt); neu ausdrückbar und mit anderem Ergebnis: fünf Jahre erfüllt und Mittelpunkt `nein` (Z 3 `nein`) oder `offen` (Z 3 `offen`), für EWR, Drittstaat und »sonstige« (keine Auswirkung bei Österreichern, Flüchtlingen und Z 2 `ja`). Neu: `Verfeinerbar`-Instanzen für `Antrag` und `Grund` samt `grund_monoton`, `grund_exakt`, `grund_vollstaendig`. | Issue #789, `reviews/2026-12-13-paket-h2-schbg-btvg.md`, `<Commit>`, Paket H2, 13. 12. 2026 |
| 13. 12. 2026 | `SchBG/Anspruch.lean` (`Aufgabe.mindestensEinJahr`, `ausserBetracht`; § 3 Abs 6 SchBG) | `Aufgabe.mindestensEinJahr` war ein `Bool`; ob die Erwerbstätigkeit »für mindestens ein Jahr« aufgegeben wurde, ist am Beginn des Schulbesuchs noch nicht entschieden (und der Wortlaut sagt nicht, ob rück- oder vorausblickend). | `mindestensEinJahr : Wertung` (Pflichtfeld); `ausserBetracht` rechnet Kleene (`aufgegeben = false` oder Zweck `nein` ergibt `nein`, sonst `offen`, `ja` nur wenn alle `ja`); neu `ausserBetracht_monoton`, `ausserBetracht_exakt`, `ausserBetracht_vollstaendig`. Für `ja` und `nein` rechnet es wie das alte `true` und `false` (144 Paare, 0 Abweichungen); neu ist nur `offen`. | Issue #789, `reviews/2026-12-13-paket-h2-schbg-btvg.md`, `<Commit>`, Paket H2, 13. 12. 2026 |

## Gate (mit Exitcodes)

Letzter Lauf nach allen meinen Änderungen (einschließlich der Antwort in `Fragen/Schuelerbeihilfe.lean`), Lean-Werkzeugpfad `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc1/bin`.

| Befehl | Exitcode | Anmerkung |
|---|---|---|
| `tools/begrenzt.sh lake build AustrianLawLean --wfail` | 0 | 2961 Aufträge |
| `verify/check_sources.sh` | 0 | Kernlogik 1460, Bestand 1460, 0 harte Verstöße, 1 vorbestehende Warnung (`KMG/Prospektverfahren.ruecktrittRechtzeitig`) |
| `tools/begrenzt.sh lake env lean verify/Axioms.lean` | 0 | nur `propext`, `Classical.choice`, `Quot.sound` |
| `python3 verify/test_ris.py` | 0 | |
| `verify/check_snapshots.sh` | 0 | |
| `verify/check_links.sh` | 0 | |
| `python3 verify/kernlogik.py` | 0 | 1460 |
| `verify/check_seitengroesse.sh` | 0 | `plan.html` 167 275 von 186 368 Byte (Reserve 19 093); `befunde.html` und `faelle.html` unverändert |
