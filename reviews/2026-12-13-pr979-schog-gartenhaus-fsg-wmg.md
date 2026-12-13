# Review PR #979 (caterpillr): Allaussagen statt Einzelwerte (SchOG § 7 Schulversuche, Gartenhaus in neun Bauordnungen, FSG §§ 10 bis 13 Fahrprüfung, WMG Rundungsfenster)

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den fünf Reviews des Autors (`reviews/2026-12-13-schulversuche-gartenhaus-fahrpruefung-pr.md` und vier Modul-Reviews; zur Kenntnis genommen, nicht übernommen).
Stand: Branch `pr979` (mit `main` gemergt, kein Konflikt). Neu: `Bauordnung/GartenhausMonoton.lean`, `FSG/PruefungAllaussagen.lean`, `SchOG/SchulversucheAllaussagen.lean`, `Fragen/{Fahrpruefung,Schulversuche}.lean`, fünf Reviews des Autors;
geändert: `Fragen/Bauen.lean` (+32, nur Zusatz: ein Import, zwei neue Fragen), `WMG/Zeitreihe.lean` (+84, nur Zusatz: ein Befundpunkt, ein Abschnitt am Ende mit sechs Sätzen und vier Beispielen; `git diff` zeigt keine entfernte oder geänderte Zeile außer dem Zusatz), `AustrianLawLean.lean` (fünf Importe), `site/build.py` (zwei Einträge in `FRAGEN_GRUPPE`), `site/module.md` (vier Zeilen/ein Zusatz). `stand.json` ändert der PR nicht (ich schon, siehe unten).
Kein `sorry`, `axiom`, `native_decide` (`decide +kernel` nur für Datumsrechnung in kleinen Beispielen), kein neues `structure` (`verify/kernlogik.py`: 1 457 von 1 457, 0 harte Verstöße, die eine alte Warnung `KMG/Prospektverfahren.lean:169`). **Kein bestehendes Ergebnis ändert sich.**

Gesetzestext frisch aus dem RIS (`tools/ris.py`, Fassung 13. 12. 2026): SchOG § 7 (`NOR40264621`, Abs 1, 3, 7, 8 Wort für Wort), FSG §§ 10 bis 13 (`NOR40172239`, `NOR40277401`, `NOR40277338`, `NOR40277339`), AVG §§ 32 und 33, und für die Bauordnungen die Gartenhaus-Bestimmungen aller neun Länder (Wien § 62a Z 5 `LWI40018196`; NÖ § 17 Z 8 `LNO40085455`, § 15 Z 9 `LNO40085453`; OÖ § 26 Z 11 `LOO40025040`, § 25 Abs 1 Z 9 `LOO40025038`; Salzburg § 2 Abs 2 Z 1 `LSB40029650`; Steiermark § 21 Abs 1 Z 2 lit g `LST40035841`; Tirol § 28 Abs 3 lit f `LTI40055071`; Vorarlberg § 19 lit a `LVB40009319`; Kärnten § 7 Abs 1 lit a Z 1 `LKT40020954`; Burgenland § 16 Abs 3 Z 3 `LBG40020734`).
`python3 tools/zitate.py` auf alle neuen Dateien: sauber bis auf einen Alarm in `GartenhausMonoton.lean` (ein in „…“ gesetzter Ausdruck des Modells „nicht strenger und nicht unbekannter“, kein Normzitat, Klasse 4, behoben). Die fünf Alarme in `WMG/Zeitreihe.lean` (Zeilen 93 bis 120) liegen im Altbestand (Zitate der Materialien mit Zeilenumbruch), nicht in den neuen Zeilen.
Rechtsprechung: `ris.py judikatur "SchOG §7"` (Vwgh: 5 Rechtssätze zu 2001/10/0121, Fassung 1996, gelesen nach Normenliste: nicht Dauer, Zustimmung, 5 vH; Vfgh 0), `"FSG 1997 §10/§11/§12/§13"` (6/6/0/15 Treffer, §§ 10, 11 wie im Kopf von `Pruefung`; bei § 13 die Rechtssätze gelesen: Ra 2015/11/0072, Ra 2016/11/0023, Ra 2020/11/0115 betreffen den Feststellungsbescheid, Ra 2025/11/0188 vom 15. 9. 2026 die Erteilungsfiktion; keiner zu Fristzählung oder Vierwochenfrist). Die Bauordnungen und die WMG-Verordnungen habe ich nicht neu nach Rechtsprechung abgefragt (die Köpfe der Querschnitte tragen sie; der PR fügt keinen Gesetzestext hinzu).

## Gesamturteil

**Committen: ja**, mit den Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, drei der Klasse 3, sieben der Klasse 4, alle bearbeitet, ganzes Gate grün).
Die Sätze sind echte Allaussagen (`omega`, `simp`, `cases`, `grind` über alle neun Länder, Induktion nicht nötig); die reinen Entfaltungen (`…_gdw`, `…_mem_gdw`, `dauer_scharf`, `ueberGerundet_gdw`) sind im Kopf oder Docstring als „ausgewiesen“ gekennzeichnet. `decide`/`decide +kernel` nur in `example`, Beispielsätzen mit Datumsangaben und Fragen.
Richtungen und Zahlen nachgerechnet:
* SchOG: `(2 · gesamt + 2) / 3` ist der Aufschlag auf zwei Drittel (22 Schüler: 15 genügen, 14 nicht; 7 Lehrer: 5 gegen 4); `100 · v ≤ 5 · k` ist `20 · v ≤ k` (39 Klassen: 2/39 = 5,13 vH); Höchstdauer `2n + 2` bzw. `2n + 4` stimmt mit Abs 3 Satz 2 und 3.
* FSG: 18 Monate sind 546 bis 550 Tage (31. 1. 2026 bis 31. 7. 2027: 365 + 181; 1. 3. 2027 bis 1. 9. 2028: 366 + 184), der früheste Wiederholungstag nach Täuschung 547 bis 551 Tage; 13 Tage nach einem Donnerstag ist ein Mittwoch (10. 12. gegen 23. 12. 2026); vier Wochen, Aushändigungstag mitgezählt, sind 29 Kalendertage (7. 1. 2027 ist wieder ein Donnerstag); zwei Wochen für den Feststellungsantrag 15 Tage.
* WMG: 115 584 · 700 / 1000 = 80 908,8 (abgerundet 80 908, gerundet 80 909), 120 901 · 700 / 1000 = 84 630,7 (84 630 gegen 84 631), 122 989 · 700 / 1000 = 86 092,3 (kein Fenster 2026): alles wie behauptet; `rund_hoechstens_ein_cent` und `rundungsfenster` stimmen mit dem Beweis und der Prosa überein (Zahlenbeispiel in beide Richtungen).
* Bauordnungen: alle neun Gartenhaus-Zweige der Querschnitte stimmen mit dem heutigen RIS-Text überein (Wien 12 m² und 2,50 m, NÖ 10 m² und 3 m, OÖ 15/35 m², Salzburg 12 m², 4 m und 2,5 m, Steiermark 40 m², Tirol 15 m² und 2,80 m bei drei zugänglichen Seiten, Vorarlberg 25 m² und 3,5 m, Kärnten 25 m² und 3,50 m, Burgenland 20 m²); die Dokumentnummern sind seit der Fassung vom 4. 12. 2026 unverändert. **Die Aussage „kleiner ist nie strenger“ stimmt im Modell für jedes der neun Länder** (jeder Zweig ist in Fläche, Höhe und Seite monoton; kein Zweig mischt Mitteilung und Anzeige; die Steiermark braucht die Annahme der eingehaltenen Abstandsflächen, im Satz und mit Gegenbeispiel). `git diff main` auf `Fragen/Bauen.lean` und `WMG/Zeitreihe.lean`: nur Zusatz.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen / fehlender Vorbehalt | 3 | behoben (Vorbehalte nachgetragen) |
| 4 Kleinere Unschärfe | 7 | behoben |

## Klasse 3

### 3.1 FSG § 12 Abs 2: Prüfungsfahrzeug gilt nicht für A1, A2, A und F (behoben)
`pruefungsfahrzeug_nur_zwei_ausnahmen` ist im Kopf (Bullet „Prüfungsfahrzeug“) und im Docstring „für alle Klassenpaare“ ohne Vorbehalt formuliert. § 12 Abs 2 Satz 1 sagt: „Die Prüfung von Bewerbern um eine Lenkberechtigung, ausgenommen für die Klassen A1, A2, A und F, ist auf Fahrzeugen der angestrebten Klasse abzunehmen“ (`NOR40277338`). Für diese vier Klassen verlangt das Gesetz die angestrebte Klasse also nicht; das Modell (`pruefungsfahrzeugKlasse`, im Ausgangsmodul dokumentiert) prüft nur die Klassenfrage und behandelt sie wie alle anderen. Der Satz ist eine Aussage über das Modell.
Vorbehalt in Kopf und Docstring nachgetragen.

### 3.2 SchOG § 7 Abs 8: Zählung „Klassen an Schulen, an denen Schulversuche durchgeführt werden“ ist Lesart (behoben)
Befund „Fünf von hundert heißt ein Zwanzigstel der Klassen“ und `frage_zwanzigstel_der_klassen` stellen es als Gesetzesinhalt dar. Der Wortlaut: „Die Anzahl der Klassen an öffentlichen und mit dem Öffentlichkeitsrecht ausgestatteten Schulen, an denen Schulversuche durchgeführt werden, darf 5 vH der Klassen an diesen Schulen im Bundesgebiet […] nicht übersteigen“. Das Ausgangsmodul (Annahme 3) zählt die Klassen mit Schulversuch; der Satzbau (Relativsatz hinter „Schulen“) erlaubt auch, alle Klassen der Schulen mit Schulversuchen zu zählen. Die Frage nennt zudem die Bezugsmenge nicht klar („39 Klassen an den betroffenen Schulen“).
Im Kopf als Lesart gekennzeichnet; in der Antwort der Frage Vorbehalt (ganze Bezugsmenge, nicht die Klassen einer Schule; andere Zählung möglich). Issue-Kandidat 1.

### 3.3 Burgenland in der Antwort von `gartenhaus_kleiner_nicht_strenger` (behoben)
Die Antwort sagt, ein kleineres Häuschen sei „in keinem Land strenger behandelt“. Wo das größere Häuschen `none` hat (Burgenland über 20 m², Steiermark ohne Abstandsflächen), sagt `kleiner_nie_strenger` nichts (Rang 5); der Kopf des Moduls sagt das, die Frage nicht. Für die Frage selbst (10 m² gegen 6 m²) hat jedes Land eine Antwort, die Aussage stimmt dort. Antwort um den Satz ergänzt.

## Klasse 4

1. `FSG/PruefungAllaussagen.lean`, „Nicht modelliert“: Die Verschiebung eines auf Samstag, Sonntag oder Feiertag fallenden Fristendes steht in **§ 33 Abs 2 AVG**, nicht in § 32 Abs 2 AVG (der regelt das Ende von Wochen-, Monats- und Jahresfristen; beide Texte gegen das RIS gelesen: `NOR40254631`, `NOR12063019`). Berichtigt; ergänzt, dass nach VwGH 2000/11/0081 die Frist des § 10 Abs 4 Z 1 keine verfahrensrechtliche Frist ist (Wortlaut im Kopf von `Pruefung`).
2. `FSG/PruefungAllaussagen.lean`, Rechtsprechung: Zur Erteilungsfiktion des § 13 Abs 1 Satz 1 (Grundlage von `gilt_als_erteilt_*`) stehen VwGH Ra 2015/11/0072 und Ra 2025/11/0188 (15. 9. 2026, `ECLI:AT:VWGH:2026:RA2025110188.L02`) im RIS; beide bestätigen den Wortlaut (Fiktion, Führerschein nur Bestätigung). Als Quelle in den Kopf aufgenommen (kein Rechtsprechungssatz, ändert am Modell nichts).
3. `stand.json`: `dateien` fehlten: `SchOG/SchulversucheAllaussagen.lean` bei SchOG § 7 (`NOR40264621`), `FSG/PruefungAllaussagen.lean` bei FSG §§ 10 bis 13 (vier Normen) und bei den Judikaturabfragen „FSG 1997 §10“ und „FSG 1997 §13“ (der Kopf zitiert 2000/11/0081 und die Rechtssätze zu § 13). Nachgetragen (sortiert); `verify/check_sources.sh` grün. Für `GartenhausMonoton` kein Eintrag nötig (der Kopf zitiert keine neue Norm).
4. `GartenhausMonoton.lean`: Der Kopf nannte keine Fassung. Nachgetragen: Stand der Querschnitte (4. 12. 2026) und die Dokumentnummern der Gartenhaus-Bestimmungen aller neun Länder, am 13. 12. 2026 unverändert.
5. `GartenhausMonoton.lean`, Docstring von `rang`: ein Ausdruck des Modells in „…“ (Alarm von `zitate.py`), ersetzt durch Prosa.
6. `GartenhausMonoton.lean`, Mutationslücke: Die acht Zahlen von `strenge` waren durch keinen Satz festgelegt (jede gröbere Ordnung beweist die Sätze ebenso). Neuer Satz `strenge_ordnung` (die fünf Verfahren streng aufsteigend, `none` darüber); im Kopf genannt.
7. `SchOG/SchulversucheAllaussagen.lean`: `zustimmung_mono_eb` und `…_lehrer` kennen keine Obergrenze (mehr Zustimmende als Schüler sind im Modell erlaubt); das ist rechnerisch harmlos und ändert die scharfe Grenze nicht, daher nicht geändert, hier festgehalten.

Nicht geändert, kein Fund: Die Lesart `2n + 2` für Abs 3 Satz 2 („das Doppelte der Zahl an Schulstufen … zuzüglich zwei Schuljahre“) ist die natürliche und im Ausgangsmodul dokumentiert. Der Befund, dass `abstandsflaechen_voraussetzung` nur in der Steiermark gezeigt ist, ist im Kopf richtig formuliert („ob sie in den übrigen Ländern entbehrlich wäre, beweist das Modul nicht“).

## Mutationstest

Kopien im Scratchpad (`/tmp/claude-1000/-home-hsy-p-austrian-law-lean/27ecc629-fd1a-4d6b-8c31-00359541f4a5/scratchpad/pr979`; `base_S/F/B/W.lean`: Ausgangsmodul, Allaussagen und Fragen zu einer Datei zusammengesetzt, WMG nur Mutanten im neuen Abschnitt gezählt), Lean nur über `tools/begrenzt.sh` (5 GB, `-M 2048`), Kontrolllauf je Datei Exit 0 (mit eingefügtem Fehler als Gegenprobe), nie im Arbeitsbaum.
Mechanisch (Zahlen ±1, `≤`/`<`, `∧`/`∨`, `true`/`false`, `+`/`−`, `*`/`+`, `/`/`*`, `=`/`≠`) in `def`, Satzaussagen, `example` und Fragen außerhalb von Beweisen; im Ausgangsmodul nur `def`.

| Modul | getötet / gesamt | davon PR-Teil | Altmodul (nur `def`) |
|---|---|---|---|
| SchOG § 7 | 341 / 496 | 311 / 459 | 30 / 37 |
| FSG §§ 10 bis 13 | 614 / 896 | 567 / 849 | 47 / 47 |
| Bauordnung (nach Ergänzung `strenge_ordnung`) | 84 / 223 | 72 / 159 | (Fragen/Bauen alt: 12 / 64) |
| WMG (neuer Abschnitt) | 141 / 180 | 141 / 180 | |
| Summe | 1 180 / 1 795 | 1 091 / 1 647 | |

Vor der Ergänzung überlebten in `GartenhausMonoton` zusätzlich alle acht Mutanten von `strenge`; mit `strenge_ordnung` getötet (Lauf wiederholt).

Überlebende im PR-Teil, erklärt:
* **Kein Mutant in einer `def` des PR-Teils überlebt** (die PR-Dateien enthalten außer `strenge` und `rang` keine `def`; `rang` ist durch `rang_none` gebunden).
* **Schwächende Mutanten in Sätzen** (`≤ → <` in Hypothesen: `hoechstdauer_mono_schulstufen`, `klassenanteil_mono_versuchsklassen`, `ueber_mono`, `wiederholung_monoton`, `theorie_gilt_frueher`, `pruefungsfahrtGenuegt_monoton`, `gilt_als_erteilt_alter_monoton`; schwächere Schranken in `dauer_scharf`, `taeuschung_laenge` 547 → 546 und 551 → 552, `hindernisse_laenge_hoechstens_vier` 4 → 5, `klassenanteil_scharf` in einer von zwei Stellen; `zustimmung_scharf`: Mutationen in dem Teil, der in der jeweiligen Behauptung nicht entscheidet): die Aussage wird schwächer oder bleibt wahr; das scharfe Gegenstück zeigen die Originalsätze und die Randbeispiele (546 Tage bei Abschluss am 31. 1. 2026, 550 Tage bei Abschluss am 1. 3. 2027).
* **Plateauwerte in `example`, Beispielsätzen und Fragen** (Jahr, Monat, Tag, Minuten, Klassenzahlen abseits der Schwelle, `∧ → ∨` in Konjunktionen wahrer Aussagen): der Wert liegt nicht an einer Schwelle; die Schwellen selbst töten die Allaussagen und je ein Randpaar (39 gegen 40 Klassen, 14 gegen 15 Zustimmende bei 22 Schülern, 7. gegen 8. Jänner 2027, 22. gegen 23. Dezember 2026). Bei WMG: je Randpaar überlebt die Mutation nur einer Seite (`80909 → 80910` bei `ueberExakt`, `80909 → 80908` bei `ueberGerundet`), die andere tötet sie; die ∀-Sätze `rund_hoechstens_ein_cent`, `ueberGerundet_impl_ueberExakt`, `rundungsfenster`, `ueberExakt_gdw` haben keinen überlebenden Mutanten außer `ueber_mono` (`≤ → <` in der Hypothese).
* **Datumsbeispiele „Grenze des Modells“** (`zulassungPraxis_vor_abschluss`, `theorie_gilt_vor_bestehen`, `wiedererteilung_vor_erloeschen`) und `frist_18_monate_beispiele`/`taeuschung_beispiele`/`vorlaeufig_beispiele`: `decide +kernel` auf Zahlen ohne Gültigkeitsprüfung; Mutationen am Tag (31 → 32 usw.) bleiben wahr, weil `plusMonate` klemmt. Die Allaussagen sind für gültige Daten bewiesen (`Brauchbar`).
* **Bauordnung, Beispiele** (`strenger_beispiel`, `gartenhaus_kleiner_nicht_strenger`, `gartenhaus_stmk_abstandsflaechen_offen`, `abstandsflaechen_voraussetzung`): Maße abseits der Schwelle und Felder, die das Land ignoriert (Steiermark: 41 m² mit oder ohne eingehaltene Abstandsflächen gleich `bewilligungVereinfacht`, Zugänglichkeit nur in Tirol relevant); die Grenzmaße selbst töten die Mutanten.
* **Altmodul `SchOG/Schulversuche.lean`:** 7 überlebende `def`-Mutanten in `beispiel` (Beispieldaten; `hindernisse_beispiele` verschiebt jeweils um ±1 relativ dazu), nicht PR-Code.

## Gate

Mit Exit-Code (Lauf nach allen Änderungen):
`tools/begrenzt.sh lake build AustrianLawLean --wfail` Exit 0 (3 039 Aufträge), `verify/check_sources.sh` 0, `lake env lean verify/Axioms.lean` 0 (nur `propext`, `Classical.choice`, `Quot.sound`), `python3 verify/test_ris.py` 0, `verify/check_snapshots.sh` 0, `verify/check_links.sh` 0, `python3 verify/kernlogik.py` 0 (1 457 von 1 457, 0 harte Verstöße), `verify/check_seitengroesse.sh` 0 (`plan.html` Reserve 28 697 Byte, `befunde`/`faelle` unverändert), `tools/dot_export.sh --pruefen` 0.

## Geänderte Dateien

* `AustrianLawLean/FSG/PruefungAllaussagen.lean` (Vorbehalt § 12 Abs 2, § 33 statt § 32 AVG, Rechtsprechung zur Erteilungsfiktion)
* `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean` (Lesart Abs 8)
* `AustrianLawLean/Fragen/Schulversuche.lean` (Vorbehalt in der Antwort)
* `AustrianLawLean/Bauordnung/GartenhausMonoton.lean` (Fassung, `strenge_ordnung`, Docstring `rang`)
* `AustrianLawLean/Fragen/Bauen.lean` (Burgenland in der Antwort)
* `stand.json` (`dateien` bei sieben Einträgen)
* `reviews/2026-12-13-pr979-schog-gartenhaus-fsg-wmg.md` (diese Datei)

Nicht angefasst: `site/befunde.md`, `site/faelle.md`, `PLAN.md`, `paper/`, `CORRECTIONS.md`, `site/build.py`, `site/module.md`, `AustrianLawLean.lean`, `WMG/Zeitreihe.lean`, `Fragen/Fahrpruefung.lean`.

## Issue-Kandidaten

1. **SchOG § 7 Abs 8: Was zählt zu den „5 vH“?** (Frage): Wortlaut: „Die Anzahl der Klassen an öffentlichen und mit dem Öffentlichkeitsrecht ausgestatteten Schulen, an denen Schulversuche durchgeführt werden, darf 5 vH der Klassen an diesen Schulen im Bundesgebiet […] nicht übersteigen“ (`NOR40264621`). Das Modell zählt die Klassen mit Schulversuch (`SchOG.Schulversuche.klassenanteilZulaessig`), die andere Lesart zählt alle Klassen der Schulen mit Schulversuch. Im RIS gesucht: VwGH und VfGH zu „SchOG §7“ (fünf Rechtssätze zu 2001/10/0121 zu anderen Fragen, VfGH null); nicht gesucht: Materialien (ErläutRV zur SchOG-Novelle), Erlässe des Bildungsministeriums zu Schulversuchen. Helfen würde: ErläutRV oder Erlass. Label `question`, `help wanted`.
2. **FSG: Fristzählung der 18 Monate, zwölf Tage, vier Wochen** (Frage): Das Modell rechnet nach § 32 AVG (Folgetag, Monatsende am entsprechenden Tag), obwohl VwGH 2000/11/0081 die Frist des § 10 Abs 4 Z 1 als nicht verfahrensrechtlich bezeichnet; keine Entscheidung zur Zählung der Fristen in §§ 10, 11 und 13 gefunden (Abfragen s. o.). Offen bleibt auch die Verschiebung auf den nächsten Werktag (§ 33 Abs 2 AVG). Label `question`. (Besteht im Kern schon als Lesart im Kopf von `Pruefung`; hier nur nachschauen, ob ein Issue existiert, sonst anlegen.)
3. **FSG § 12 Abs 2: Prüfungsfahrzeug für A1, A2, A und F** (Erweiterung): das Gesetz nimmt die Klassen aus, das Modell nicht; die Fahrzeuganforderungen (Z 1 und 2, Verordnung nach Abs 4) fehlen. Label `enhancement`.
4. **Bauordnungen: Gartenhaus im Grünland und bei angebauten Häuschen** (Erweiterung): Burgenland (über 20 m²) und die Steiermark ohne eingehaltene Abstandsflächen liefern `none`, wo das Gesetz eine Bewilligung oder eine andere Antwort kennt; `kleiner_nie_strenger` ist dort leer bzw. braucht die Annahme. Label `enhancement`, `modellarbeit`.
5. **Qualitätssicherung `SchOG/Schulversuche.lean`**: sieben überlebende Mutanten in `beispiel` (Beispieldaten ohne Randbezug); mit Randbeispielen festnageln. Label `enhancement`.

Bestehend: Lesart-Hinweise in den Köpfen von `FSG/Pruefung.lean` (Issue-Kandidat der Wiedererteilung vor dem Erlöschen) und `SchOG/Schulversuche.lean`, von diesem PR nicht berührt.

## CORRECTIONS.md-Kandidat

Keiner. Kein Fund der Klasse 1 oder 2; `Fragen/Bauen.lean` und `WMG/Zeitreihe.lean` sind reine Zusätze, kein bestehendes Ergebnis ändert sich. Die Funde der Klasse 3 betreffen Köpfe, Docstrings und Fragetexte der neuen Module (Vorbehalte zu § 12 Abs 2 FSG, Abs 8 SchOG, Burgenland), nicht veröffentlichte Ergebnisse.
