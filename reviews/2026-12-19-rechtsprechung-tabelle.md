# Rechtsprechung als Tabelle (19. 12. 2026)

Auftrag: Der Abschnitt „Rechtsprechung“ im Kopf der Module ist in der API-Dokumentation eine sehr lange Liste (je Rechtssatz eine Zeile mit
Wortlaut). Er wird eine kompakte Tabelle; Wortlaut und Einordnung stehen auf Detailseiten je Gesetz.

## Gestaltung

**Modulseite (API-Dokumentation).** `site/build.py` (`docs_rechtsprechung`, neben `docs_lokal`) ruft `tools/rechtsprechung_seite.py`
(`docs_umstellen`) auf. Es liest den Abschnitt `## Rechtsprechung` aus der Lean-Datei (nicht aus dem HTML), prüft die doc-gen4-Seite
(Überschrift `<h2 id="Rechtsprechung">`, gleiche Zahl von Listenpunkten wie in der Quelle, jede Nummer im Listenpunkt) und ersetzt die
Liste durch die Tabelle **§ | Rechtssatz | Gericht | Zeitraum | (Modell) | Einordnung**:

* Der einleitende Absatz (Abfragedatum, Treffer) bleibt.
* *Rechtssatz* ist die Nummer als Link auf `rechtsprechung/<gesetz>.html#<Nummer>`; *Zeitraum* geht vom Jahr der ECLI (erste Entscheidung)
  bis zum Jahr der letzten Entscheidung (`2004–2015`, sonst ein Jahr); *Einordnung* ist der erste Teilsatz der Einordnung, ohne die Angabe
  „(eine Entscheidung von 2020)“, auf 120 Zeichen mit „…“ gekürzt, als reiner Text. Wortlaut in »…« steht nie in der Tabelle (der Test
  prüft das für alle Module).
* **Zusatz „Modell“** (nur in Modulen, in denen mindestens eine Zeile sicher ablesbar ist): „modelliert“ nur bei ausdrücklichem „modelliert
  in/im/durch/als/über/von“ oder „Umgesetzt in“, „nicht modelliert“ nur bei „nicht (eigens/weiter/hier) modelliert“, „nicht ins Modell“,
  „nicht abgebildet“; steht beides da oder spricht die Einordnung nur vom „Modell“, steht „—“. Zahlen: 967 „modelliert“, 1 816 „nicht
  modelliert“, 4 213 ohne Aussage.
* Jede Zeile hat einen Anker `rs-<Nummer>` (kommt die Nummer im Modul zweimal vor, `rs-<Nummer>-2`); der Rückverweis der Detailseite
  zeigt darauf. Nicht umgestellte Listenpunkte stehen darunter als Liste („Weitere Angaben zur Rechtsprechung (nicht in der Tabelle)“).
* Die Tabelle hat keine eigenen Farben: Die CSS-Regeln (`DOCS_CSS`, wird an `docs/style.css` angehängt) nutzen die Variablen von doc-gen4
  (`--header-bg`, `--code-bg`, `--tags-border-color`), die dort hell und dunkel unterscheiden. `light-dark()` geht dort nicht, weil doc-gen4
  `color-scheme` nicht setzt.

**Detailseiten (Webseite).** Je Gesetz (Verzeichnis unter `AustrianLawLean/`, Kürzel wie in `site/gesetze/liste.json`, sonst das
Verzeichnis) `rechtsprechung/<kürzel>.html`: kurze Einleitung, „Übersicht nach Bestimmung“ (sortierbare Tabelle: Bestimmung, Zahl, Nummern
als Links), darunter je Bestimmung die Einträge. Eintrag = Anker `RS0133230`, Gericht, Zeitraum, Bestimmung(en), ECLI, Geschäftszahlen, letzte
Entscheidung, Wortlaut in »…« (der längste, falls Module verschieden kürzen; 65 Fälle) und je zitierendem Modul dessen Einordnung samt Link
zurück auf die Zeile der Modultabelle. Ein Rechtssatz, den mehrere Module anführen, hat einen Eintrag und mehrere Einordnungen. Namen in
Code-Schrift in der Einordnung bleiben ohne API-Link (kein neuer Fehlerfall im Bau).

* **Große Gesetze** (mehr als 500 Rechtssätze: ABGB, ZPO, StGB) sind nach Paragraphennummern auf mehrere Seiten verteilt
  (`rechtsprechung/zpo/500-524.html`); die Blockgröße (100, 50, 25, 10) ist die größte, bei der keine Seite über rund 300 KB geschätzt liegt.
  `rechtsprechung/zpo.html` ist dann die Übersicht der Blöcke. Größte Seite: `rechtsprechung/ugb.html` mit 244 KB, keine über 1 MB; 155
  Seiten, zusammen 7,4 MB HTML.
* **Übersicht** `rechtsprechung.html`: Tabelle der 83 Gesetze (Kürzel als Link, Titel, Rechtssätze, Module, Gerichte; sortier- und
  filterbar) und „Wie gezählt wird“. **Menü:** unter „Gesetze“ neben „Richtlinien“ („Rechtsprechung“), nicht in den Kopf.
* Wort „Bestimmung(en)“; Farben nur über `site/style.css` mit `light-dark()`; nichts von fremden Servern; Dateinamen ohne Umlaute.

## Zahlen

Aus den Lean-Quellen (`python3 tools/rechtsprechung_seite.py --statistik`, der Bau gibt dieselbe Zählung aus):

| | Module | Listenpunkte |
|---|---|---|
| Abschnitt `## Rechtsprechung` | 2 121 | 8 866 |
| **umgestellt** (mindestens eine Tabellenzeile) | 775 | 5 724 (= 6 996 Rechtssätze, 6 371 verschiedene in 83 Gesetzen) |
| **unverändert** | 1 346 (nur Hinweise ohne Nummer) | 3 142 |

Die 3 142 unverändert bleibenden Listenpunkte: 1 362 beginnen mit VwGH/VfGH (Verwaltungs- und Verfassungsgerichtshof ohne Rechtssatznummer,
meist „…“-Wortlaut), dazu Hinweise („gelesen, nicht verwertet“, „keine Treffer“), Punkte mit Wortlaut in „…“ statt »…« und Punkte mit
mehreren Rechtssätzen, bei denen ein Teil unklar ist. Die Quelle der Zählung in der API-Dokumentation ist die Ausgabe des Baus mit
`--api-docs` („API-Dokumentation: n Module mit Tabelle …, Nicht umgestellt trotz Rechtssätzen: Grund: Zahl“). Ich hatte hier keine volle
doc-gen4-Ausgabe; eine Simulation der Seiten aus dem Markdown (Python-Markdown statt cmark) ergibt 769 von 775 Modulen umstellbar, 6 fallen
auf „Zählung“ oder „geordnete Liste“ zurück (bleiben Liste, die Detailseite verweist dort auf `#Rechtsprechung`).

## Tests und Prüfungen

* `verify/test_rechtsprechung.py` (32 Tests, in `verify/check_sources.sh` und in AGENTS.md eingetragen): Parser an allen Formaten
  (Paragraph/Gericht/Nummer fett, alles fett, Gericht zuerst mit Stelle in der Klammer, nur Nummer mit „zu §“, zweite Instanz, Artikel,
  ohne Wortlaut, mehrere Rechtssätze in einem Punkt) und was Liste bleibt; Ersetzung an dem gekürzten Ausschnitt aus doc-gen4
  (`verify/fixtures/rechtsprechung/594-ausschnitt.html` mit `Durchfuehrung594.lean`) samt Mutationen (Zählung, Nummer fehlt); Querverweise Modul ↔
  Detailseite am Ausschnitt und am ganzen Repository; Aufteilung großer Gesetze; Tabellen ohne Wortlaut; Kurz-Einordnung höchstens 121
  Zeichen; `check_links.py` an einer kleinen gebauten Seite (mit und ohne `docs/`).
* `verify/check_links.py` kennt die Anker: ohne gebaute `docs/` prüft es `docs/<Modul>.html#rs-…`/`#Rechtsprechung` gegen die Zeilen, die der
  Parser aus den Lean-Dateien erzeugt; mit `docs/` steht der Anker in der Datei, und die Links der Modulseiten mit Tabelle auf
  `rechtsprechung/…` werden (Seite und Anker) geprüft (sonst sind `docs/`-Seiten ausgenommen).
* `site/build.py --check-only --api-index …`: Der Index aus dem veralteten Scratch-Build dieses Worktrees (ZPO Paket 16 nicht gebaut)
  meldet 637 Namen nicht auflösbar, **mit und ohne meine Änderung gleich viele** (Stand `main` verglichen); die neuen Seiten fügen keinen hinzu.
* **Ein** `pnpm bau` (3 039 Seiten, 5 s) und `check_links.py web/dist --api-index …`: Der Lauf fand einen echten Fehler, den ich behoben
  habe: Die Übersichtstabelle einer Blockseite (z. B. `abgb/900-949`) verlinkte auch Bestimmungen, die nur mitgenannt sind und ihre Überschrift
  auf einer anderen Blockseite haben (1 397 + 200 Meldungen, davon etwa 75 Anker, Rest siehe unten). Jetzt stehen sie dort als Text; neuer Test
  `test_anker_auf_der_eigenen_seite` (33 Tests). Das `dist` ist vom Lauf davor und enthält den Fehler noch; ein zweiter Bau war nicht erlaubt.
  Übrige Meldungen: 1 094 Verweise von Detailseiten auf 36 ZPO-Module, die im veralteten API-Index (Stand vor Paket 16) fehlen; die Dateien
  gibt es alle. Seitengrößen: größte 244 KB, nur Hinweise ab 100 KB, keine Seite über der harten Grenze.
* Sichtprüfung: Die Modulseite habe ich am erzeugten HTML der `594.html`-Attrappe gelesen (Spalten, Links `../../../rechtsprechung/zpo/…#RS…`,
  Zeilen-ids, doc-gen4-Variablen); gerendert im Browser habe ich sie nicht (das Render-Werkzeug stand nicht zur Verfügung), das ist offen.

## Offene Punkte

* **VwGH/VfGH** (rund 1 360 Listenpunkte) bleiben Liste: Sie haben keine Rechtssatznummer (Identität nur über ECLI `…RA2023120127.L03`),
  und die Formate sind sehr uneinheitlich. Lässt sich später mit einer zweiten Familie im Parser lösen (Anker = ECLI-Teil).
* **Wortlaut in „…“** (rund 40 OGH-Punkte älterer Module) bleibt bewusst Liste, weil „…“ nur für Normen gilt; sie in »…« umzuschreiben wäre eine
  Änderung der Module (eine Frage an Harald).
* Doc-gen4-Ausgabe: die echte Zählung („Module mit Tabelle / unverändert / Grund“) kennt erst ein Bau mit `--api-docs`; CI (`docs.yml`) prüft
  mit `check_links.sh web/dist` Seite und Anker. Weicht cmark in einzelnen Modulen vom Markdown ab, bleiben diese bei der Liste.
* Einordnungen älterer Module sind teils Kommentar statt Einordnung („Das trägt Feld …“); der erste Teilsatz ist dort manchmal knapp.
  1 086 Rechtssätze haben gar keine Einordnung („—“).
* Gericht fehlt bei 47 Rechtssätzen, Bestimmung bei 593 (steht dann „—“ bzw. „ohne Angabe“); das Modul nennt sie nicht.
* Die Detailseiten verlinken auf `gesetze/<kürzel>.html` nur für die 40 Gesetze mit eigener Seite.
