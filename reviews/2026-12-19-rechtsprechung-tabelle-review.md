# Review Commit 83f0323b (Rechtsprechung als Tabelle), Branch rechtsprechung-tabelle

Geprüft nur lesend (Parser aus Python, `tools/rechtsprechung_seite.py`), kein Gate, kein Vollbau. Alle Zahlen aus den Lean-Quellen des Worktrees.

## Befunde

1. **hoch: In der Tabelle steht Rechtsprechungs-Wortlaut ohne »…«** (Hausregel verletzt; `tools/rechtsprechung_seite.py:248` `kurz_einordnung`, Test `verify/test_rechtsprechung.py:360`).
   a) 121 Zeilen, in denen die Spalte „Einordnung“ (mindestens 50 Zeichen) wortgleich im Rechtssatz-Wortlaut vorkommt (z. B. ZPO.Aufkuendigung560 RS0044775, RS0041748; ZPO.Berufung461 RS0036258, RS0041880). Quelle ist die Einordnung im Modul, die den Rechtssatz abschreibt; die Tabelle macht daraus sichtbar „Wortlaut ohne Anführung“. Auf der Detailseite steht daneben der Wortlaut in »…«, in der Tabelle nicht.
   b) 364 Zeilen mit „…“ oder ‚…‘ in der Kurz-Einordnung; darunter echte Rechtssatz-Zitate: ABGB.AbstammungNichtabstammung RS0130937 („‚Ist der Ehemann der Mutter verstorben, kann bis zur Einantwortung …“), RS0128912, ABGB.Bevollmaechtigung RS0019318/RS0019723, EO.Gewaltschutz RS0124434/RS0118055, StGG.Schranken RS0075696. 76 Kürzungen enden mitten in einem offenen „… (z. B. ABGB.Eigentum RS0010872, ABGB.Dienstbarkeiten RS0012112); 201 mitten in einer offenen Klammer.
   Der Test `test_tabellen_ohne_wortlaut` prüft nur `»`/`«` und sieht das nicht. Richtig wäre: Kurz-Einordnung leer („—“), sobald sie ein „ oder ‚ enthält oder (Teil-)Text des Wortlauts ist (Vergleich mit `wortlaut`, auch mit dem Wortlaut anderer Module desselben Rechtssatzes), und Test auf `„ ‚ “ ‘` und auf Substring-Treffer.

2. **hoch: Weitere Rechtssätze eines Listenpunkts gehen verloren, ein Teil wird dem falschen Rechtssatz zugeschrieben.** `parse_punkt` (Zeile 375) und `FETT_NUMMER` (371).
   a) „**§ 908, OGH RS0014052, RS0017740** (je gelesen): …“: nur die erste Nummer wird Rechtssatz. 1 145 Nummernnennungen in 394 umgestellten Listenpunkten sind danach nicht Eintrag oder Zeile (944 davon in dem Gesetz nirgends sonst als Eintrag, 210 stehen nicht einmal im Einordnungstext). Beispiele: ABGB.AngeldReugeld RS0017740, ABGB.Aufrechnung RS0019454/RS0033300/RS0119629/RS0143778, ABGB.BuergschaftInanspruchnahme (6 Nummern), StGB.Urkundenfaelschung. Auch „RS0016304 und RS0025305“: RS0025305 fehlt. Der Punkt verschwindet ganz aus der Liste, die Tabelle zeigt nur eine Zeile; die Detailseite erwähnt die übrigen höchstens im Einordnungstext. Das widerspricht „Unklares bleibt Liste“.
   b) Folge-Rechtssätze in der Form „**RS0009939:** Text“ (mit Doppelpunkt in der Fettschrift) erkennt `FETT_NUMMER` nicht; sie werden zum Teil der Einordnung des vorigen. In ABGB.BauAufFremdem RS0015108 (Wortlaut „§ 418 kann nicht angewendet werden …“) lautet die Kurz-Einordnung in der Tabelle „RS0009939: Der Grundsatz, dass das Eigentum am Gebäude …“, also die Beschreibung eines anderen Rechtssatzes. 37 Rechtssätze mit solchen Nummern mitten in der Einordnung, 346 mit irgendeiner fremden Nummer in der Einordnung.
   Richtig wäre: Listenpunkte mit mehr Nummern, als geparst wurden (Prüfung wie im Test: alle `R[A-Z]{1,3}\d{7}` außerhalb ECLI), bleiben Liste (oder werden als Gruppenzeile mit allen Nummern umgestellt). Eine Prüfung „jede Nummer im Punkt ist Zeile oder bewusst Teil der Einordnung“ gehört in `seite_ersetzen` und in den Test.

3. **mittel: Wortlaut wird nicht erkannt, wenn zwischen Klammer und Doppelpunkt Normangaben stehen.** `parse_eintrag` (Zeilen 330 bis 350, „Normen im RIS: § 12 Abs 1, … : »…«“): AlVG.UebergangsgeldUmschulungsgeld RS0109050 und RS0106995, ein ABGB-Fall. Wortlaut = `None`, Einordnung = „§ 12 Abs 1, § 12 Abs 6, § 39 Abs 4: »Arbeitslosigkeit setzt …«“, Tabelle zeigt „§ 12 Abs 1, § 12 Abs 6, § 39 Abs 4…“, die Detailseite sagt „Das Modul gibt den Wortlaut nicht wieder“ (falsch). Nur 3 Fälle. Ähnlich: StPO.Durchsuchung RS0125171 „(14Os46/09k ua; StPO §§ 107 Abs 4, …)“, „(Norm § 393)“, „(PHG § 1)“: Stelle bleibt leer (9 Fälle mit Stelle im Kopf).

4. **mittel: Zeitraum zu kurz.** `datum_iso` kennt nur ISO- und „20. 4. 2010“-Datum; „zuletzt 2020“ und „zuletzt 2026“ werden ignoriert (131 Rechtssätze, z. B. ABGB.AngeldReugeld RS0017711: „1979“ statt „1979–2020“; ABGB.Aufrechnung RS0032790: „1980“ statt „1980–2026“). Ebenso StPO/KSchG-Fälle ohne ECLI: „—“ (Jahr aus Gz ist nicht ablesbar, ok, aber „zuletzt 2020“ wäre es). Richtig: `zuletzt (\d{4})\b` als Endjahr lesen.

5. **mittel: Modell-Spalte hat Fehlgriffe.** `modell_aus` (Zeile 204): „(Wertung `urkunde`; zum Urkundenbegriff siehe Nicht modelliert)“ (StGB.Urkundenfaelschung RS0130519) gibt „nicht modelliert“, obwohl „Nicht modelliert“ dort der Titel eines Abschnitts ist und die Wertung modelliert ist. Bei Punkten mit mehreren Rechtssätzen gilt „Beide … nicht modelliert“ nur für den zweiten (RS0015358 „—“, RS0012815 „nicht modelliert“). Der Satz „Das Modell führt …“ (z. B. ABGB.ErbfolgeAufhebungAusfall RS0134832) gibt „—“. Der Bericht räumt Teile ein; 360 „nein“-Zeilen sind Gruppenzeilen mit einer Aussage für mehrere Nummern („Barkaution (RS0011282), …. Nicht modelliert.“). Vorschlag: Spalte nur zeigen, wenn die Aussage an der Nummer selbst hängt, oder die Spalte weglassen (Falschaussagen in einer Rechtsspalte sind schlimmer als eine leere).

6. **mittel: Kurz-Einordnung oft ohne Aussage.** 1 086 leer („—“, im Bericht genannt); 371 mit höchstens 8 Zeichen oder Kleinbuchstaben am Anfang (Rest von „gelesen: …“), 85 beginnen mit „gelesen“/„Abgefragt“ („gelesen, nicht modelliert.“, „nicht verwertet.“), z. B. MRG.AenderungAndererGesetze RS0069536: die Einordnung enthält durch träge Fortsetzung den Absatz „Abgefragt am 15. Dezember 2026, Justiz, mit Text, …“ (ebenso auf der Detailseite). BPGG.Anspruchsberechtigung RS0129314: Kurz = „und…“ (Wortlaut in zwei »…« zerteilt, der zweite Teil wird Einordnung). Der Satzfragment-Fall könnte als „—“ gezeigt werden.

7. **gering: Roh-Markup auf den Detailseiten.** `inline_html` (Zeile 674) wandelt nur `code` und `**…**`. 2 Einordnungen mit `{{RL RL0000218 | …}}` und `{{RW … }}` (StGB.Urkundenfaelschung RS0130519, StGB.TierquaelereiGerichtlich RS0096657) zeigen die Platzhalter wörtlich; 3 mit `*kursiv*` zeigen die Sterne; 90 haben mindestens ein einzelnes `*` (meist `**RS…:**`, siehe 2b).

8. **gering: Prüfung in `seite_ersetzen` zu schwach** (`rechtsprechung_seite.py:899`). Die Nummer wird im Text des Listenpunkts gesucht, steht aber auch in der ECLI desselben Punkts; ein Listenpunkt mit anderer Nummer, aber gleicher ECLI-Endung besteht die Prüfung („Nummer falsch“ ergibt in meinem Versuch `umgestellt`). Besser: die Nummer im fetten Teil oder vor der ECLI suchen, oder die Reihenfolge aller Nummern des Punkts vergleichen. Die Zahl der Listenpunkte wird dagegen richtig geprüft (zusätzlicher `<li>` ergibt `Zählung`; `<ol>` ergibt `geordnete Liste`).

9. **gering: Offene-Punkte-Zahl im Bericht stimmt nicht.** `reviews/2026-12-19-rechtsprechung-tabelle.md`, Abschnitt „Offene Punkte“ nennt „rund 40 OGH-Punkte“ mit Wortlaut in „…“. Tatsächlich bleiben 799 Listenpunkte mit RS-Nummer (ohne VwGH/VfGH, ohne „gelesen“) in 298 Modulen als Liste, weil der Rechtssatz in „…“ statt »…« steht (dazu 332 mit »…« aber mehreren Rechtssätzen/unklar, 153 Sonstige). Das ist die größere Lücke als VwGH. Außerdem steht dort „eine Frage an Harald“ im Repo; ein Vorname eines Beteiligten in einer öffentlichen Datei, besser „Rückfrage an den Projektleiter“ (Hausregel: nur Rollen, keine Namen in internen Verfahren).

10. **gering: Intro-Text der Modulseite.** Der doc-gen4-Absatz endet mit „Rechtssätze im Wortlaut:“, darunter steht dann eine Tabelle ohne Wortlaut (Wortlaut nur auf der Detailseite). Ein Satz vor der Tabelle („Wortlaut und Einordnung: siehe Nummer“) würde das auflösen.

11. **gering: Abschnittsüberschrift.** Nur `## Rechtsprechung` genau wird erkannt (2 121 Module). 21 Module mit Varianten („## Rechtsprechung (Rechtssätze des VfGH, …)“, „## Rechtsprechung und Materialien“, „(OGH-Rechtssätze, im RIS gelesen)“) bleiben unverändert, ohne Meldung im Bau. Hinweis oder Aufnahme der Varianten.

12. **gering: Seitengrößen.** 24 von 154 Detailseiten über 100 KB (Hinweis, nicht Fehler nach AGENTS.md 3b), 4 über 200 KB (größte `rechtsprechung/ugb.html` 247 KB, `zpo/500-524.html` 223 KB). Der Wert `SEITE_MAX = 300_000` liegt über dem Richtwert; dass die Hinweise ab 100 KB im Bericht stehen, ist in Ordnung. ABGB: 207 Rechtssätze ohne Bestimmung auf einer Seite `abgb/ohne-angabe.html`.

Positiv geprüft (kein Befund):
- Ersetzung gegen das echte doc-gen4-HTML (`/home/hsy/scratch/rst/594.html`): `<h2 id="Rechtsprechung" class="markdown-heading">`, `<ul><li>` passt; Ergebnis `umgestellt`, relative Links `../../../rechtsprechung/zpo/575-599.html#RS…` stimmen für Tiefe 1 bis 3, Escaping mit `html.escape`, kaputte Tags und Entities entstehen nicht (Backticks werden vor dem Kürzen entfernt, Kürzung am Wortende).
- Abschnittsende in den Lean-Dateien (`-/` oder `## `): in keinem Modul mitten in einer Zeile. Keine Modul-Mehrfachabschnitte.
- Detailseiten: 155 Seiten, 7,4 MB; keine doppelten ids; alle Links (Seite, Anker, Rückverweise auf `docs/…#rs-…`) lösen auf; nichts von fremden Servern (kein `http`, `<script>`, `style=`, Farbwerte); Dateinamen ohne Umlaute; „Bestimmung(en)“ statt „Dokumente“ (das Wort „Dokumentation“ nur in „API-Dokumentation“); `site/style.css` nutzt nur `var(--rule|--accent|--muted|--code-bg|--sans)` (alle mit `light-dark()` definiert); `DOCS_CSS` für doc-gen4 nutzt dessen Variablen `--header-bg`, `--code-bg`, `--tags-border-color` (in `style.css` von doc-gen4 vorhanden, hell und dunkel getrennt, kein `light-dark()` möglich, begründet im Bericht).
- Blockaufteilung: ABGB 32 Seiten (Blöcke zu 50), ZPO 25 (zu 25), StGB 14 (zu 25); 2 bis 207 Einträge je Seite; keine leere Seite.

## Abdeckung

Aus dem Abschnitt `## Rechtsprechung` (2 121 Module, 8 866 Listenpunkte):
- umgestellt: 5 724 Listenpunkte in 775 Modulen (6 996 Rechtssätze, 6 371 verschieden in 83 Gesetzen),
- Liste bleibt: 3 142 Listenpunkte in 1 040 Modulen (davon 1 346 Module nur mit Hinweisen ohne Nummer).

Was bleibt (3 142), nach grobem Grund:

| Grund | Listenpunkte |
|---|---|
| VwGH/VfGH (VwGH 1 124 + VfGH 255 + 19 mit Unterpunkten) | 1 379 |
| RS-Nummer, Wortlaut in „…“ statt »…« (OGH u. a.) | 799 |
| RS-Nummer, »…« vorhanden, aber mehrere Rechtssätze oder unklar | 332 |
| RS-Nummer sonst (kein Wortlaut, Hinweis) | 153 |
| „gelesen“, „nicht verwertet“, „keine Treffer“ ohne Wortlaut | 175 + 139 mit Nummer |
| ohne RS-Nummer, sonst | 162 + 132 |
| mit Unterpunkten (verschachtelte Liste) | 87 |

**Top 10 Module mit den längsten verbleibenden Listen** (Listenpunkte, Zeichen, in der Reihenfolge nach Punkten; „Tab.“ = Modul hat sonst eine Tabelle):
1. BPGG.Uebergang1993BPGG: 17 Punkte, 14 628 Zeichen
2. StVO.HaltenParken: 17 Punkte, 13 556 Zeichen
3. StVO.Ueberholen: 17 Punkte, 8 905
4. StVO.Unfall: 15 Punkte, 10 750
5. Grundlagen.Fristende: 14 Punkte, 12 051 (Tab.)
6. EKHG.Haftung: 13 Punkte, 7 221
7. StGB.RaubErpressung: 13 Punkte, 6 038
8. VwGVG.VerhandlungStrafsachen: 13 Punkte, 5 272
9. StGB.Krida: 12 Punkte, 8 255
10. FamZeitbG.Anspruch: 12 Punkte, 7 438 (Tab.)
Nach Zeichen vorn außerdem ABGB.VerjaehrungHemmung (12 193), VersG.Anzeige (10 369), StGB.Koerperverletzung (9 820, Tab.), StbG.Lebensunterhalt (8 642). Allein VwGH/VfGH-Punkte: StVO.HaltenParken 16, VwGVG.VerhandlungStrafsachen 12, StGG.Meinung 11, AlVG.Inkrafttreten79 10, StVO.Unfall 10, UIG.Schranken 10, VwGG.AufwandersatzMehrere 10.

**VwGH/VfGH: Formate** (1 379 Punkte in 431 Modulen; 1 160 mit ECLI, 969 mit Wortlaut in „…“, 245 mit »…«, 165 ohne Zitat). Zehn Beispiele, Varianten:
1. `**VwGH 2013/07/0102** (29. Oktober 2015, ECLI:AT:VWGH:2015:2013070102.X02, Rechtssatz): »…« Das deckt sich mit dem Wortlaut …` (AVG.Zustellung)
2. `**VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L01): „…“` (GGG.ErwerbVonTodesWegen)
3. `**VwGH Ra 2019/03/0068 (13. 8. 2019), Rechtssatz** (`ECLI:…RA2019030068.L04`): „…“ Das entspricht dem Modell …` (LMSVG.Verfolgung; Datum und „Rechtssatz“ in der Fettschrift)
4. `**VwGH 2013/11/0099** (Rechtssatz, `…X03`): … Dasselbe VwGH Ra 2021/11/0124 (`ECLI…`).` (ZDG.Zivildiensterklaerung; abgekürzte ECLI, zweite Entscheidung im selben Punkt)
5. `**VwGH Ra 2024/04/0428, 27. 4. 2026, Rechtssatz `L04`** (UVPG 2000 § 3 Abs 7, § 3a): „…“` (UVPG.Aenderung; Norm in der Klammer statt ECLI)
6. `**VwGH 2009/11/0112** (Rechtssatz, Normen WehrG 2001 §17 Abs2, §18 Abs1): …; der Wortlaut wird hier nicht zitiert.` (WG.Stellung; ohne ECLI)
7. `**Überschrift (VwGH 2003/02/0240, 21. 11. 2003, `ECLI…2003020240.X02`, Dokumentnummer `JWR_2003020240_20031121X02`):** …` (StVO.HaltenParken; Titel zuerst, Gericht in der Klammer)
8. `**VwGH 2000/14/0001** (ECLI:AT:VWGH:2005:2000140001.X02): „…“ (`Tat.erfolgEintritt = none` …)` (FinStrG.Verjaehrung)
9. `**VwGH 21. 7. 2020, Ra 2020/02/0092** (ECLI:…, RS L03): „…“. Modell: `terminalbetrieb`` (WrWettG.Bewilligung; Datum vor Gz)
10. `VwGH 2008/08/0120 (ECLI…): … »an sich abänderbar« …` (AlVG.Altersteilzeit82; ohne Fettschrift)
Die ECLI-Endungen: VwGH `RA9999999999.L99` (516), `9999999999.X99` (292), `RO….J99` (160), `FR….F99` (21); VfGH `G223.2022`, `B1234.2019`, `WI11.2022`, `E…` (171 von 255 mit ECLI). Es gibt keine RS-Nummer.

Aufwand einer zweiten Parser-Familie (Vorschlag): Anker `vwgh-RA2025160085-L01` bzw. `vfgh-G223-2022` aus der ECLI; ohne ECLI (219 Punkte) aus der Geschäftszahl (`2013/11/0099` → `vwgh-2013-11-0099`, bei mehreren Rechtssätzen derselben Gz mit Zusatz `-rs`, keine Stabilität garantiert). Gericht aus „VwGH“/„VfGH“, Jahre aus ECLI-Jahr (Datum der Entscheidung vorhanden in etwa der Hälfte), Stelle aus „Normen …“, „(UVPG 2000 § 3)“ oder dem Modul. Der Wortlaut steht hier meist in „…“, was nach der Hausregel nicht gilt: Entweder der Parser akzeptiert für diese Familie „…“ (und zeigt den Wortlaut nur auf der Detailseite, dann in »…« umgesetzt) oder die Module werden umgeschrieben (Entscheidung Projektleitung). Schätzung: rund 2 bis 3 Stunden Parser plus Tests für die vier Grundformen (1, 2, 3, 8 decken geschätzt 60 bis 70 Prozent), Rest bleibt Liste; die Vielfalt der Köpfe (Beispiele 4 bis 7, 9) macht die Genauigkeit zum Problem, nicht den Umfang. Eine Detailseite `rechtsprechung/<gesetz>.html` kann Einträge ohne RS-Nummer mit Überschrift „VwGH 2013/07/0102“ führen (vwgh-Anker). Dringender als VwGH sind die 799 OGH-Punkte mit „…“ (Befund 9), weil ein eigener Parser dafür kaum nötig ist, nur ein Format `„…“` zusätzlich zu `»…«`.

## Tests

- `python3 verify/test_rechtsprechung.py`: 33 Tests, OK, 1,1 s (Python-Standardbibliothek).
- Gut abgedeckt: Parser an den Formaten (Paragraph/Gericht/Nummer fett, alles fett, Gericht zuerst, nur Nummer mit „zu §“, zweite Instanz, Artikel, ohne Wortlaut, mehrere Rechtssätze), Ersetzung am Ausschnitt 594 samt Mutationen (Zählung, Nummer fehlt), `docs_umstellen` mit CSS, doppelte Nummern im Modul, `check_links.py` mit und ohne `docs/`, alle Links Modul ↔ Detailseite für das ganze Repository, Anker eindeutig, Blockaufteilung, Kurz-Einordnung höchstens 121 Zeichen.
- Lücken: (1) Wortlaut-Test nur für `»«`, nicht für „…“, ‚…‘ oder Teilstrings des Wortlauts (Befund 1). (2) Kein Test auf verlorene Nummern in Listenpunkten (Befund 2): ein Test „jede Nummer eines umgestellten Punkts ist Zeile oder bleibt in der Liste“ über das ganze Repository würde 1 145 Funde melden. (3) Keine Tests für Zeitraum mit „zuletzt JJJJ“, `{{RL …}}`, Modell-Fehlgriffe, „Normen im RIS: …“. (4) Die Schwelle „mehr als 5000 Listenpunkte umgestellt“ ist locker (Ratsche bei 5 724 wäre enger). (5) Mutationstest „Nummer falsch“ besteht fälschlich (Befund 8). (6) Keine Tests für verschachtelte `<ul>` in der doc-gen4-Seite, mehr als eine Liste im Abschnitt, `<h3>` im Abschnitt, lose Liste (`<li><p>`).
- **Laufzeit:** `rechtsprechung_seite.lade()` (alle 2 121 Lean-Dateien lesen und parsen) 0,93 s; `seiten_html` plus `uebersicht_html` 0,08 s; eine Seite mit 215 KB ersetzen 0,3 ms, für 775 Seiten rund 0,2 s plus Lesen und Schreiben der Dateien. Insgesamt unter 2 s je Bau, vernachlässigbar. `check_links.py` ohne `docs/` lädt die Daten ein zweites Mal (+1 s).
- Lokale Linkprüfung: `uv run … python3 site/build.py --check-only` (ohne API-Index): Exit 0, 64 s (davon der größte Teil die bestehende Spannungsprüfung), nur bekannte `WARNUNG`-Zeilen zu Spannungen und die neue Zählzeile; keine Fehler aus den neuen Seiten. Worktree danach unverändert (`git status` leer).

## Nicht geprüft

- Kein Browser-Rendering der Tabelle (weder Modul- noch Detailseiten, hell/dunkel, schmale Breite); `preview_*` bewusst nicht genutzt.
- Kein echter `lake`-/doc-gen4-Bau: die lokale doc-gen4-Ausgabe (`/home/hsy/scratch/lean/builds/austrian-law-lean/docbuild/.lake/build/doc`) ist von 3. 12. und enthält nur 6 Seiten von `AustrianLawLean/…`; getestet wurde mit dem Ausschnitt `594.html` (Python-Markdown wäre kein Ersatz für cmark). Ob cmark bei den 6 Fällen mit Zählung/geordneter Liste abweicht, ist offen.
- Kein npm/`pnpm bau`, kein Astro-Lauf: die Aufnahme der neuen Seiten in die Navigation, das JS der sortierbaren Tabellen (`data-filter`) auf den 155 Seiten, die Seitengrößen nach dem Bau und `check_links.py web/dist` sind nicht gelaufen.
- Inhaltliche Richtigkeit der Einordnungen und des Gerichts je Rechtssatz gegen RIS (nur Quelle gegen Parser verglichen).
- Die Dateien `verify/check_sources.sh`, `AGENTS.md` nur gelesen, nicht geändert; der Stand der Hash-Ratsche und anderer Gates unberührt.
