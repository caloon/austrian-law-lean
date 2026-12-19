# Rechtsprechung als Tabelle (19. 12. 2026)

Auftrag: Der Abschnitt „Rechtsprechung“ im Kopf der Module ist in der API-Dokumentation eine sehr lange Liste (je Rechtssatz eine Zeile mit
Wortlaut). Er wird eine kompakte Tabelle; Wortlaut und Einordnung stehen auf Detailseiten je Gesetz. Stand nach Review und Fix (Abschnitt
„Review und Fix“ unten; der Review selbst: `reviews/2026-12-19-rechtsprechung-tabelle-review.md`).

## Gestaltung

**Modulseite (API-Dokumentation).** `site/build.py` (`docs_rechtsprechung`, neben `docs_lokal`) ruft `tools/rechtsprechung_seite.py`
(`docs_umstellen`) auf. Es liest den Abschnitt `## Rechtsprechung` (auch Überschriften mit Zusatz wie „## Rechtsprechung (Rechtssätze des
VfGH, …)“) aus der Lean-Datei (nicht aus dem HTML), prüft die doc-gen4-Seite (Überschrift `<h2 id="Rechtsprechung…">`, gleiche Zahl von
Listenpunkten wie in der Quelle, dieselben Nummern und ECLI im Listenpunkt wie in der Quelle) und ersetzt die Liste durch die Tabelle
**§ | Rechtssatz | Gericht | Zeitraum | (Modell) | Einordnung**:

* Der einleitende Absatz (Abfragedatum, Treffer) bleibt; darunter steht ein Satz, dass Wortlaut und Einordnung auf der Seite stehen, die die
  Nummer öffnet.
* *Rechtssatz* ist die Nummer als Link auf `rechtsprechung/<gesetz>.html#<Nummer>`; bei VwGH/VfGH die Geschäftszahl aus der ECLI
  (`Ra 2025/16/0085 (L01)`, `G 223/2022`) mit der Kennung als Anker (`vwgh-RA2025160085-L01`, `vfgh-G223-2022`). *Zeitraum* geht vom Jahr
  der ECLI (erste Entscheidung) bis zum Jahr der letzten Entscheidung (Datum, „zuletzt 2020“, einzelnes Jahr); *Einordnung* ist die
  **Kurz-Einordnung**, höchstens 120 Zeichen, als reiner Text:
  * der erste brauchbare Teilsatz der Einordnung; steht „(Entscheidungen von … bis …)“ da (davor meist eine Nacherzählung des Rechtssatzes),
    kommt der erste ganze Satz **danach** zuerst;
  * **nicht brauchbar** (der Teilsatz fällt weg, der nächste gilt, sonst „—“): ein Teilsatz mit »…« oder mit Anführungen über 39 Zeichen
    („…“, ‚…‘), einer mit 40 oder mehr gleichen Zeichen wie der Wortlaut des Rechtssatzes (ohne Satzzeichen und Groß-/Kleinschreibung; auch gegen den
    Wortlaut desselben Rechtssatzes in anderen Modulen), ein Bruchstück (unter 12 Zeichen, „und …“, „gelesen …“, „Abgefragt am …“);
    ein Wort in Anführungszeichen unter 40 Zeichen steht ohne die Zeichen da;
  * Kürzung am Wortende, nie mitten in einer Klammer (die offene Klammer fällt mit weg); Backticks (Code) entfallen vorher.
* **Zusatz „Modell“** (nur in Modulen, in denen mindestens eine Zeile sicher ablesbar ist): „modelliert“ nur bei ausdrücklichem „modelliert
  in/im/durch/als/über/von“ oder „Umgesetzt in“, „nicht modelliert“ nur als eigener Teilsatz („Vorlagepflicht, nicht modelliert“) oder bei „nicht ins
  Modell“, „nicht abgebildet“. Leer („—“), wenn die Einordnung weitere Rechtssatznummern nennt, „teils/teilweise/soweit“ sagt, auf einen Abschnitt „Nicht
  modelliert“ verweist („siehe Nicht modelliert“), „Beide/Alle/Ebenso …“ sagt (gilt für mehrere), beides sagt oder nur vom „Modell“ spricht;
  Punkte mit mehreren Nummern im Kopf haben nie eine Aussage.
* Jede Zeile hat einen Anker `rs-<Nummer>` (kommt die Nummer im Modul zweimal vor, `rs-<Nummer>-2`); der Rückverweis der Detailseite
  zeigt darauf. Nicht umgestellte Listenpunkte stehen darunter als Liste („Weitere Angaben zur Rechtsprechung (nicht in der Tabelle)“).
* Die Tabelle hat keine eigenen Farben: Die CSS-Regeln (`DOCS_CSS`, wird an `docs/style.css` angehängt) nutzen die Variablen von doc-gen4
  (`--header-bg`, `--code-bg`, `--tags-border-color`), die dort hell und dunkel unterscheiden. `light-dark()` geht dort nicht, weil doc-gen4
  `color-scheme` nicht setzt.

**Was ein Listenpunkt sein darf** (Parser `parse_punkt`; alles andere bleibt Liste):

* ein Rechtssatz mit Nummer (`RS0133230`, `RW…`, `RI…`) und dem Wortlaut in »…« oder ohne Wortlaut mit Einordnung;
* **mehrere Nummern im Kopf** („**§ 908, OGH RS0014052, RS0017740** (je gelesen): …“, „RS0016304 und RS0025305“): je Nummer eine Zeile mit der
  gemeinsamen Einordnung; die Kurz-Einordnung ist der Teil, in dem die Nummer steht („Barkaution (RS0011282), … (RS0110471)“), sonst die gemeinsame;
  mit Wortlaut dahinter bleibt der Punkt Liste (welcher Rechtssatz gemeint ist, steht nicht da);
* **Folgesätze** „**RS0009939:** Text“, „**RS0020132**: Text“, „**RS… und RS…**“ in einem Punkt: je Rechtssatz eine Zeile mit der **eigenen** Einordnung
  (Gericht und Stelle gelten weiter);
* „Normen im RIS: § 12 Abs 1, …: »…«“ und „Norm im RIS: …“ (Normen sind die Stelle); „(… StPO §§ 107 Abs 4)“ als Stelle, wenn das Gesetz das des
  Moduls ist; „(Norm § 393)“;
* `{{RL RL0000218 | Text}}`-Zeilen (Verweis auf einen weiteren Rechtssatz) werden eigene Zeilen; die Detailseite zeigt kein Roh-Markup (auch `*kursiv*` nicht);
* **VwGH und VfGH ohne Rechtssatznummer** (die vier Grundformen): `**VwGH 2013/07/0102** (Datum, ECLI, Rechtssatz): »…«`,
  `**VwGH Ra 2025/16/0085** (ECLI): »…«`, `**VwGH Ra … (Datum), Rechtssatz** (`ECLI…`): »…« Einordnung`, `**VwGH … (ECLI), zu § 45 Abs 2: »…« (Modell …)`: genau eine
  ECLI im Kopf, Wortlaut in »…« gleich nach dem Kopf; Kennung aus der ECLI (Endungen `RA…`, `RO…`, `FR…`, `EU…` mit `.L01`/`.J01`/`.F01`, alte Form
  `2013070102.X02`, VfGH `G223.2022`, `WI11.2022`);
* **Prüfung:** Jede Nummer des Listenpunkts (außer in ECLI) ist eine Zeile oder steht im Text der Einordnung einer Zeile (auf der Detailseite sichtbar);
  sonst bleibt der Punkt Liste. Die Prüfung in `seite_ersetzen` vergleicht die Nummern (ohne die in ECLI) und die ECLI jeder Zeile mit dem HTML.

**Detailseiten (Webseite).** Je Gesetz (Verzeichnis unter `AustrianLawLean/`, Kürzel wie in `site/gesetze/liste.json`, sonst das
Verzeichnis) `rechtsprechung/<kürzel>.html`: kurze Einleitung, „Übersicht nach Bestimmung“ (sortierbare Tabelle: Bestimmung, Zahl, Nummern
als Links), darunter je Bestimmung die Einträge. Eintrag = Anker `RS0133230` oder `vwgh-RA2025160085-L01`, Gericht, Zeitraum, Bestimmung(en), (bei
VwGH/VfGH „Kennung: ohne Rechtssatznummer, aus der ECLI“), ECLI, Geschäftszahlen, letzte Entscheidung, Wortlaut in »…« (der längste, falls Module
verschieden kürzen) und je zitierendem Modul dessen Einordnung samt Link zurück auf die Zeile der Modultabelle. Ein Rechtssatz, den mehrere Module
anführen, hat einen Eintrag und mehrere Einordnungen. Namen in Code-Schrift in der Einordnung bleiben ohne API-Link (kein neuer Fehlerfall im Bau).

* **Große Gesetze** (mehr als 500 Rechtssätze: ABGB, ZPO, StGB) sind nach Paragraphennummern auf mehrere Seiten verteilt
  (`rechtsprechung/zpo/500-524.html`); die Blockgröße (100, 50, 25, 10) ist die größte, bei der keine Seite über rund 300 KB geschätzt liegt.
  `rechtsprechung/zpo.html` ist dann die Übersicht der Blöcke.
* **Übersicht** `rechtsprechung.html`: Tabelle der 93 Gesetze (Kürzel als Link, Titel, Rechtssätze, Module, Gerichte; sortier- und
  filterbar) und „Wie gezählt wird“. **Menü:** unter „Gesetze“ neben „Richtlinien“ („Rechtsprechung“), nicht in den Kopf.
* Wort „Bestimmung(en)“; Farben nur über `site/style.css` mit `light-dark()`; nichts von fremden Servern; Dateinamen ohne Umlaute.

## Zahlen (vorher = Commit 83f0323b, nachher = dieser Stand)

Aus den Lean-Quellen (`python3 tools/rechtsprechung_seite.py --statistik`, der Bau gibt dieselbe Zählung aus):

| | vorher | nachher |
|---|---|---|
| Module mit Abschnitt `## Rechtsprechung` | 2 121 | 2 146 (+25 mit Überschrift-Variante; davon 5 mit Zeilen, 30 Zeilen) |
| Listenpunkte im Abschnitt | 8 866 | 8 986 |
| **umgestellt** (mindestens eine Tabellenzeile) | 5 724 in 775 Modulen | **5 852 in 800 Modulen** |
| Zeilen (Rechtssätze in Tabellen) | 6 996 (6 371 verschiedene in 83 Gesetzen) | **7 788** (7 071 verschiedene in 93 Gesetzen), davon 105 VwGH/VfGH |
| bleiben Liste | 3 142 | 3 134 |
| Detailseiten | 155 (7,4 MB) | 189 Seiten, 192 Dateien (9,0 MB, größte `ugb.html` 251 KB, 27 ab 100 KB; ABGB 60, ZPO 25, StGB 14 Seiten) |
| Zeilen mit Kurz-Einordnung „—“ | 1 086 | 2 173 (davon 1 100 ohne Einordnung im Modul, 480 Einordnung = Wortlaut, 450 mit Anführung, 140 Bruchstück) |
| Zeile mit „modelliert“ / „nicht modelliert“ | 967 / 1 816 | 957 / 1 264 (5 567 ohne Aussage) |
| Kurz-Einordnung mit „ ‚ » oder 40 Zeichen Wortlaut | 364 + 121 + weitere | 0 |
| Nummern, die in einem umgestellten Punkt weder Zeile noch Einordnung waren | 1 145 in 394 Punkten | 0 (497 Nummern in 216 Punkten stehen im Text der Einordnung, z. B. „ebenso RS0093194“) |

Was Liste bleibt (3 134 Listenpunkte), nach Grund (`liste_grund`; im Bau ausgegeben):

| Grund | Listenpunkte |
|---|---|
| Rechtssatznummer, Wortlaut in „…“ statt »…« (OGH u. a.) | 801 |
| VwGH/VfGH mit Wortlaut in „…“ statt »…« | 676 |
| ohne Rechtssatznummer, sonst (Hinweise, Quellen ohne Nummer) | 579 |
| Rechtssatznummer, »…« vorhanden, aber mehrere Rechtssätze oder Form unklar | 289 |
| Hinweis „gelesen“, „nicht verwertet“, „keine Treffer“ | 222 |
| VwGH/VfGH ohne ECLI | 153 |
| Rechtssatznummer, sonst (kein Wortlaut, Kopf unklar) | 128 |
| VwGH/VfGH ohne Wortlaut | 95 |
| mit Unterpunkten (verschachtelte Liste) | 92 |
| VwGH/VfGH mit mehreren ECLI | 50 |
| VwGH/VfGH mit »…«, Kopf anders als die vier Grundformen | 49 |

Vorher stand dort nach Review: VwGH/VfGH 1 379, Wortlaut in „…“ 799, »…« mit mehreren Rechtssätzen oder unklar 332, Rechtssatznummer sonst 153,
„gelesen“ 175 + 139, ohne Nummer 162 + 132, Unterpunkte 87 (3 142). Die Gruppen sind nicht ganz gleich geschnitten (VwGH/VfGH jetzt nach Grund aufgeteilt).

**Vorhersage nach der Umstellung der Module auf »…«** (läuft auf dem Branch `rs-anfuehrung`; hier nur simuliert: das erste „…“ hinter dem Kopf
durch »…« ersetzt, ohne Schachtelungen): rund **6 943** Listenpunkte umstellbar (+1 091: 467 VwGH/VfGH, 624 OGH u. a.); es blieben Liste: 253 ohne Nummer
(sonst), 156 mit mehreren Rechtssätzen/unklar, 68 VwGH/VfGH mit anderem Kopf, 64 VwGH/VfGH ohne ECLI, 26 mit mehreren ECLI.

## Tests und Prüfungen

* `verify/test_rechtsprechung.py` (66 Tests, in `verify/check_sources.sh` und in AGENTS.md eingetragen; 3 s): Parser an allen Formaten
  (Paragraph/Gericht/Nummer fett, alles fett, Gericht zuerst mit Stelle in der Klammer, nur Nummer mit „zu §“, zweite Instanz, Artikel,
  ohne Wortlaut, mehrere Rechtssätze und mehrere Nummern in einem Punkt, Folgesätze mit Doppelpunkt, `{{RL …}}`, „Normen im RIS“, Stelle in der
  Klammer mit Gesetz, „zuletzt JJJJ“, Modell nur bei sicherer Aussage, Kurz-Einordnung ohne Anführung, Abschrift, Bruchstück und offene Klammer,
  „eigene Einordnung nach der Jahresangabe“); die vier Grundformen für VwGH/VfGH und was dort Liste bleibt (sieben Fälle); Ersetzung am
  gekürzten Ausschnitt aus doc-gen4 (`verify/fixtures/rechtsprechung/594-ausschnitt.html`) samt Mutationen (Zählung, Nummer fehlt, **Nummer falsch bei
  gleicher ECLI**, eine Nummer mehr, ECLI fehlt) und Sonderformen der HTML-Seite (verschachtelte Liste, zwei Listen, `<h3>`, lose Liste,
  geordnete Liste, abweichende Überschrift, VwGH-Punkt); Querverweise Modul ↔ Detailseite am Ausschnitt und am ganzen Repository; Aufteilung großer
  Gesetze; `check_links.py` an einer kleinen gebauten Seite (mit und ohne `docs/`).
* **Am ganzen Repository:** Tabellen ohne Anführungszeichen jeder Art (»« „“ ‚‘ \"); Kurz-Einordnung ohne 40 Zeichen Gleichheit mit dem Wortlaut der Zeile
  und des Rechtssatzes (unabhängig mit `difflib` gerechnet); Klammern ausgeglichen, keine Bruchstücke; keine Nummer geht verloren; ABGB.BauAufFremdem
  (RS0015108, RS0009939) und ABGB.AngeldReugeld; jede Datei mit Überschrift „## Rechtsprechung …“ ist ein Modul des Parsers; VwGH/VfGH-Zeilen;
  Ratsche: mehr als 5 800 umgestellte Listenpunkte (jetzt 5 852), mehr als 90 VwGH/VfGH-Zeilen (105), jeder Rest hat einen Grund.
* `verify/check_links.py` kennt die Anker (auch `rs-vwgh-…`, `rs-vfgh-…`): ohne gebaute `docs/` prüft es `docs/<Modul>.html#rs-…`/`#Rechtsprechung` gegen die Zeilen,
  die der Parser aus den Lean-Dateien erzeugt; mit `docs/` steht der Anker in der Datei.
* `python3 site/build.py --check-only` (mit `uv run --with markdown==3.7 --with pygments==2.21.0`): Exit 0, 63 s, nur die bekannten `WARNUNG`-Zeilen
  zu Spannungen und die Zählung.
* **Ein** `pnpm bau` (3 077 Seiten, 5 s) und `verify/check_links.py web/dist --api-index <Index aus dem veralteten Scratch-Build dieses Worktrees>`:
  1 292 Meldungen, **alle** „Modul … gibt es in der API nicht“ für 36 ZPO-Module (ZPO Paket 16, im Scratch-Build nicht gebaut) und 4 Module
  `Gruppen.*`; keine Anker- oder Seitenfehler. (1 094 davon auf den Seiten `rechtsprechung/…`, wie vor dem Fix; der Rest `spannungen/`, `gesetze/`,
  `inhalt`, `diagramme/` ohne Bezug.) `verify/check_seitengroesse.py web/dist`: keine Seite über der harten Grenze, Hinweise ab 100 KB (27 Seiten der Rechtsprechung).
  In CI (`docs.yml`) läuft derselbe Bau mit echter API-Dokumentation und gebautem Index.
* Sichtprüfung: Die Modulseite habe ich am erzeugten HTML der `594.html`-Attrappe (echte doc-gen4-Seite, `~/scratch/rst/docs-attrappe0`) gelesen: 42 von 42
  Listenpunkten umgestellt, Spalten, Links `../../../rechtsprechung/zpo/…#RS…`, Zeilen-ids, Hinweis-Satz; die Detailseite am Eintrag
  `vwgh-1996080387-X01` (`rechtsprechung/alvg.html`). Im Browser gerendert habe ich nichts (keine Browserprüfung verlangt), das ist offen.

## Review und Fix (19. 12. 2026)

Das Review (`reviews/2026-12-19-rechtsprechung-tabelle-review.md`) fand zwölf Befunde; umgesetzt sind:

1. **Wortlaut ohne »…«** (hoch): Kurz-Einordnung wie oben (nie „…“/‚…‘ über 39 Zeichen, nie 40 Zeichen Gleichheit mit dem Wortlaut, auch gegen die
   Wortlaute anderer Module, nie mitten in einer Klammer). Test über alle Module, auch auf Teilstrings. Folge: mehr Zellen „—“ (2 173 statt 1 086).
2. **Verlorene Rechtssätze** (hoch): Mehrere Nummern im Kopf, Folgesätze mit Doppelpunkt und `{{RL …}}` werden Zeilen mit eigener Einordnung;
   Prüfung „jede Nummer ist Zeile oder im Text der Einordnung“ im Parser (Punkt bleibt sonst Liste) und im Test. ABGB.BauAufFremdem RS0015108 hat keine fremde
   Einordnung mehr, RS0009939 ist eine Zeile.
3. **Normen im RIS, Zeitraum, Modell, Fragmente** (mittel): „Normen/Norm im RIS: …:“ gelesen (AlVG-Fälle), Stelle aus Klammer mit Gesetz des Moduls, „zuletzt JJJJ“ und
   einzelne Jahre als Endjahr (`1979–2020`), Monatsnamen in Daten („29. Oktober 2015“); Modell nur bei sicherer Aussage am Rechtssatz (nicht bei Abschnittsverweis,
   Gruppenpunkten, „Beide …“); Fragmente („und…“, „Abgefragt am …“) werden „—“, „Abgefragt am …“ wird nicht mehr Teil der Einordnung (MRG.AenderungAndererGesetze).
4. **Markup, Prüfung, Überschriften** (gering): `{{RL …}}` und `*kursiv*` auf den Detailseiten aufgelöst; die Nummernprüfung in `seite_ersetzen` zählt die Nummern ohne ECLI
   und prüft die ECLI jeder Zeile (Mutation „Nummer falsch“ besteht jetzt nicht mehr); die 25 Module mit Überschrift-Variante werden gelesen (5 haben Zeilen);
   Intro-Satz über der Tabelle (Befund 10).
5. **VwGH/VfGH-Zweig** (Entscheidung der Projektleitung: einbauen): 105 Zeilen in Tabellen (99 VwGH, 6 VfGH), Anker und Geschäftszahl aus der ECLI. Der Wortlaut in „…“ bleibt
   Liste, bis die Module auf »…« umgestellt sind (anderer Branch); dann kommen rund 470 VwGH/VfGH-Zeilen dazu (Vorhersage oben).
6. **Tests:** Lücken (1) bis (6) des Reviews geschlossen; die Ratsche ist enger (5 800 statt 5 000).

Offen aus dem Review: Befund 5 (Modell) ist entschärft, nicht „weggelassen“: die Spalte erscheint nur bei sicherer Aussage; Befund 12 (Seitengrößen) ist ein Hinweis, keine Änderung
(`SEITE_MAX` 300 KB, größte Seite 251 KB).

## Offene Punkte

* **Wortlaut in „…“** (801 OGH-Punkte und 676 VwGH/VfGH-Punkte, zusammen 1 477) bleibt Liste, bis die Module auf »…« umgestellt sind (Entscheidung der Projektleitung: „…“ → »…«
  in den Modulen, macht ein anderer Agent auf dem Branch `rs-anfuehrung`). Der Parser arbeitet mit »…«; danach genügt ein neuer Bau, die Zählung steigt (Vorhersage oben).
* **VwGH/VfGH ohne ECLI** (153) und mit anderem Kopf (49 + 95 ohne Wortlaut + 50 mit mehreren ECLI) bleiben Liste; sie auch zu erfassen hieße, die Kennung aus Geschäftszahl und
  Rechtssatznummer (`Ra 2024/04/0428 L04`) zu bilden, was nicht stabil ist.
* Doc-gen4-Ausgabe: die echte Zählung („Module mit Tabelle / unverändert / Grund“) kennt erst ein Bau mit `--api-docs`; CI (`docs.yml`) prüft
  mit `check_links.sh web/dist` Seite und Anker. Weicht cmark in einzelnen Modulen vom Markdown ab, bleiben diese bei der Liste. Die Überschrift-Varianten:
  welchen `id` doc-gen4 für „## Rechtsprechung (Rechtssätze des VfGH, …)“ vergibt, ist nicht geprüft (die Ersetzung nimmt jede Überschrift `id="Rechtsprechung…"`; der Rückverweis
  der Detailseite zeigt bei nicht umgestellten Modulen auf `#Rechtsprechung`, was dort nicht gelten würde; es betrifft nur Module mit Variante und Zeilen, derzeit 5).
* Einordnungen älterer Module sind teils Kommentar statt Einordnung („Das trägt Feld …“) oder Abschrift des Wortlauts (dann „—“ in der Tabelle, volle Einordnung auf der Detailseite).
* Gericht fehlt bei 82 Rechtssätzen, Bestimmung bei den meisten VwGH/VfGH-Zeilen (steht dann „—“ bzw. „ohne Angabe“); das Modul nennt sie nicht.
* Bei Punkten mit zwei Wortlauten in »…« („»A« und »B«“) steht der zweite Teil in der Einordnung (BPGG.Anspruchsberechtigung RS0129314); die Kurz-Einordnung bleibt dort „—“.
* Die Detailseiten verlinken auf `gesetze/<kürzel>.html` nur für die 40 Gesetze mit eigener Seite.

## Gate (19. Dezember 2026)

Volles Gate auf 7660571a (mit main): alle Spalten grün. Davor zweimal nur `hinweise` rot, beide Male durch neue Einträge im gemeinsamen RIS-Zwischenspeicher in Modulen, die dieser Branch nicht ändert; behoben auf main (bcf244aa) und hier (7660571a: ECLI RS0062380, GlBG-Satz zu RS0017546).
