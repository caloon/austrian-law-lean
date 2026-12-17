# Bericht: Diagramme zum Zivilprozess (ZPO), 17. 12. 2026

Branch `zpo-diagramme` (Worktree `austrian-law-lean-zd`), nur lokal, nicht gepusht. Kein volles Gate, kein Vollbau: gebaut wurden nur die betroffenen Module (und das Wurzelmodul `AustrianLawLean`, damit der API-Index die neuen Module kennt; alles andere war aktuell).

## Ergebnis

Neue Seite **Zivilprozess (ZPO)** unter `diagramme/zpo.html` (Quelle `site/zpo-diagramme.md`, Karte auf `site/diagramme.md`, eingetragen in `DIAGRAMM_SEITEN`). Sechs Diagramme, jeder Knoten ein klickbarer Link.

| Diagramm | Datei | Abgeleitet aus | Sätze (Auswahl) |
|---|---|---|---|
| Gang eines Verfahrens erster Instanz mit sechs gestrichelten Fristkanten (28/28/28/21/21/28 Tage) | `zpo-ablauf` (`ZPO/DiagrammAblauf.lean`) | `Verfahrensgang.mahnverfahren`, Fristkonstanten aus `Klage226`, `Mahnverfahren245`, `VorbereitendeTagsatzung257`, `Verfahrensgang.fristTage` | `ablaufWeg_endet_im_ergebnis`, `ablaufWeg_folgt_kanten`, `frist_kanten`, vier `*_diagramm`-Sätze (Frist im Bild = Konstante im Modell), `ablauf_verlinkt` |
| Mahnverfahren § 244 (Entscheidungsbaum der Hindernisse) | `zpo-mahnverfahren` (`ZPO/DiagrammVerfahrensgang.lean`) | `Verfahrensgang.mahnverfahren` | `mahnWeg_endet_im_ergebnis`, `mahnWeg_folgt_kanten`, `mahn_endknoten_erreichbar`, `mahn_verlinkt` |
| Berufungsgründe § 501 (Grenze 2 700 € bis 31. 12. 2026, danach 3 500 €) mit Berufungsfrist | `zpo-berufung` (gleiches Modul) | `Verfahrensgang.berufungsgrundZulaessig`, `fristTage` | `berufungWeg_endet_im_ergebnis`, `berufungsfrist_diagramm`, `berufung_endknoten_erreichbar` |
| Revision § 502 Abs 2 und 3 (gelb statt „zulässig“, weil die Zulassung nicht modelliert ist) | `zpo-revision` (gleiches Modul) | `Verfahrensgang.revisionJedenfallsUnzulaessig` | `revisionWeg_endet_im_ergebnis`, `revision_grenze_nicht_zugelassen` (die 30 000 € standen in `Verfahrensgang` nur als Zahl; jetzt als Konstante des Diagramms, durch den Satz an die Funktion gebunden) |
| Wiedereinsetzung §§ 146, 148, dreiwertiger Voraussetzungs-Baum mit Frist von 14 Tagen | `zpo-wiedereinsetzung` (`ZPO/DiagrammWiedereinsetzung.lean`) | `wiedereinsetzungPflicht` | `weg_endet_im_ergebnis`, `weg_folgt_kanten`, `endknoten_erreichbar`, `wertung_nein_nicht_geregelt`, `antragsfrist_diagramm` |
| Verweise zwischen den 68 ZPO-Modulen (51 Knoten, 78 Kanten) | `zpo-verweise` (`ZPO/DiagrammVerweise.lean`, Daten `DiagrammVerweiseDaten.lean`) | **erzeugte Daten**: `tools/zpo_verweise.py` liest `-- Modultabelle:` der Module und `tools/verweisgraph.py` (Zwischenspeicher der RIS-Gesamtfassung, nur sichere interne Verweise) | `verweise_wohlgeformt`, `verweise_ohne_doppel`, `diagramm_zaehlen`, `jeder_knoten_hat_kante`, `diagramm_verlinkt` |

Gemeinsames in `Grundlagen/DiagrammLinks.lean`: Adressen (`docs`, `risUrl`, `verweis`), `markiere` (Weg als markierte Knoten), `folgtKanten`, `alleKnotenVerlinkt`, `euroText`.

Ausnahme zur Vorgabe „aus Lean“: nur das Verweisbild (Python-Erzeuger, im Gate geprüft, s. u.). Die Zuständigkeit (JN) und Instanzenzüge sind **nicht** als eigenes Bild gezeichnet; die Rechtsmittelbilder zeigen die Stufen der Instanzen nur über § 501/§ 502 (Entscheidung des Main-Agenten, ob ein JN-Bild folgen soll).

## Links: Aufbau und Prüfung

* `Knoten` und `Kante` haben optionale Felder `url` (Standard leer) und `Knoten.ris`. Leer erzeugt **nichts** in der DOT-Zeile; bewiesen in `Diagramm.knoten_zeile_ohne_link` und `Diagramm.kante_linkTeil_leer`. Alle bisherigen Sätze bleiben (angepasst, nicht abgeschwächt); neu: `linkTeil_kein_zeilenumbruch`, `kante_zeile_mit_url`, `linkTeil_beginnt_mit_url`.
* Ziel eines Knotens: `docs/<Modul>.html#<volle Deklaration>` (API-Dokumentation; die Deklaration steht im Lean-Text in doppelten Backticks und wird vom Compiler geprüft), dazu `ris="…"` (eigenes DOT-Attribut, Graphviz zeichnet es nicht; die Seite liest es für die Tabelle) mit der Bestimmung im RIS. Auf der Webseite gibt es keine Anker je Paragraph (nur je Gliederungseinheit), deshalb zeigen die Links auf die API-Dokumentation und das RIS, nicht auf `gesetze/…`.
* Einbettung: `site/build.py` bettet die SVG **inline** ein (`<!-- SVG:name|Beschreibung -->`: ohne Kopf, Doctype, Kommentare und `<title>`, `xlink:href` → `href`, Größe über `viewBox`, `role="img"` mit `aria-label`) und stellt eine aufklappbare **Tabelle aller Knoten mit Links** darunter (Textalternative, auch für Tastatur und Screenreader). Das Verweisbild (4 100 px breit) ist seitlich verschiebbar (`.dot-bild { overflow-x: auto }`).
* Geprüft: `verify/check_links.sh` (voller Bau mit Astro, 2 262 Seiten, 62 950 Ziele in die API): **alle Linkziele existieren, auch jede Deklaration in den eingebetteten SVG**. Dabei fand sie einen echten Fehler (Link auf `Verfahrensgang.grenzeRevisionNichtZugelassen`, die Konstante steht im Diagramm-Modul), behoben. Die Anker `diagramme/zpo.html#mahnverfahren` und `#rechtsmittel` (Links aus dem Ablaufbild) existieren.
* Browser (T3-Vorschau, Dunkelmodus): Bild lesbar, Seite lädt, das breite Bild scrollt. Das Anklicken der Links in der Vorschau ist nicht geprüft (docs/ ist lokal nicht mitgebaut), die Ziele prüft `check_links`.
* **Dunkelmodus:** Das SVG liegt auf heller Fläche (`.dot-bild`, wie die bisherigen Bilder `main img[src$=".svg"]`), weil die Füllfarben Pastell mit schwarzer Schrift sind. Rahmen und Hervorhebung beim Überfahren/Fokussieren folgen den Variablen. Eine echte Umfärbung (Knoten in Dunkelfarben) wäre ein eigener Auftrag.

## Ergänzung (bestehende Diagramme)

`pflicht-beispiel` (`Pflicht.diagramm`), `abgb-verzug` (`ablaufDiagramm`, mit RIS § 918 ABGB), `kschg-ruecktritt` (neu `RuecktrittAblauf.verlinkt`, mit RIS § 3 KSchG, Satz `verlinkt_knoten_id`: Kennungen und Kanten unverändert) und `emrk-eingriff` (15 Knoten auf `EMRK/Eingriff.lean`) tragen Links und sind auf `site/dot.md` inline und klickbar eingebettet. Die Sätze der Module gelten unverändert. Ihre DOT-Dateien ändern sich dadurch erwartungsgemäß (nur `URL`/`tooltip`/`ris`); **`site/dot/stufenbau.dot`/`.svg`, `StufenbauDiagramm.lean`, `site/stufenbau.md` und `paper/` sind unberührt** (`git status` leer).

## Prüfungen (einzeln, ohne Gate)

* `lake build` der betroffenen Module und des Wurzelmoduls: fehlerfrei. Zeiten (`lake env lean`, je Modul): `Diagramm` 2,1 s, `DiagrammLinks` 0,3 s, `DiagrammAblauf` 0,5 s, `DiagrammVerfahrensgang` 1,0 s, `DiagrammWiedereinsetzung` 0,3 s, `DiagrammVerweiseDaten` 0,3 s, `DiagrammVerweise` 5,3 s (Ziel < 60 s erreicht).
* Axiome der zehn berührten Module (1 195 Deklarationen): nur `propext`, `Classical.choice`, `Quot.sound` (eigene Prüfung wie `verify/Axioms.lean`, nur über diese Module). Kein `sorry`, `axiom`, `native_decide`, `#exit`, `implemented_by`; `decide +kernel` ist erlaubt und wird für Zeichenketten-Fakten genutzt.
* `tools/dot_export.sh --pruefen`: OK. `tools/module_erzeugen.py --pruefen`: OK (2 655 Module). `tools/zitate.py` für die sechs Diagramm-Module: OK. `tools/hinweise.py` (zehn Module): 0 Fehler, 0 Hinweise.
* `verify/check_links.sh`: OK. `verify/check_seitengroesse.sh`: **Hinweis** `diagramme/zpo.html` 209 KB (ab 100 KB; Grund: sechs eingebettete SVG, davon das Verweisbild mit 93 KB; keine harte Grenze verletzt). Option: Verweisbild auf eine eigene Unterseite.
* `verify/check_sources.sh`: OK; neu Schritt 18 (`verify/test_zpo_verweise.py`, 17 Tests offline, und `tools/zpo_verweise.py --pruefen`, Ausgang 2 = kein Zwischenspeicher = übersprungen wie bei Schritt 17). Python-Tests `test_hinweise`, `test_module_erzeugen`, `test_verweisgraph`, `test_zitate`, `test_gruppen_formal`: OK. Keine Mutation.

## Was nicht funktioniert hat / Besonderheiten

* **Graphviz-Schriftmetrik:** Die Maschine hat Graphviz 14.1.2; ein voller Lauf `tools/dot_export.sh` schreibt dadurch auch unveränderte SVG (u. a. `stufenbau.svg`) neu. Ich habe deshalb nur die zehn betroffenen SVG gerendert (`dot -Grankdir=TB -Tsvg`) und die Stufenbau-Dateien nicht angefasst. Wer `tools/dot_export.sh` vollständig ausführt, muss `stufenbau.svg` zurücksetzen (Entscheidung nötig: SVG-Prüfung im Gate oder Graphviz-Version festschreiben).
* `String.splitOn` und `Name.toString` reduzieren im Kernel nicht; dafür eigene Hilfen (`nameText`, `enthaelt`).
* `decide` (ohne `+kernel`) scheitert bei Sätzen über Knoten mit Link-Zeichenketten an der Rekursionstiefe (`revision_verlinkt`); `decide +kernel` löst es.

## Entscheidungen für den Main-Agenten

1. Seitengröße 209 KB: Verweisbild auf eigene Unterseite auslagern, oder so lassen.
2. Schritt 18 in `verify/check_sources.sh` und `tools/zpo_verweise.py` mitnehmen (in der CI nur die Offline-Tests).
3. Graphviz-Versionsfrage (siehe oben).
4. Soll es ein JN-Zuständigkeitsbild geben (nicht gezeichnet)?
5. Dunkelmodus: helle Fläche beibehalten oder die SVG neu einfärben?
6. `ris`-Attribut: Falls die Seiten später Links je Paragraph bekommen, die `url` der Knoten dorthin umstellen.

## Review (17. 12. 2026)

Befunde des Reviews (`/tmp/claude-1000/review-zpo-diagramme.md`) und ihre Lösung. Geprüft einzeln, ohne Gate: `lake build` der betroffenen Module, `tools/dot_export.sh --pruefen`, `tools/zpo_verweise.py --pruefen`, `verify/test_zpo_verweise.py` (20 Tests),
`tools/module_erzeugen.py --pruefen`, `tools/hinweise.py`, `verify/check_sources.sh` (im Worktree und in einer Kopie **ohne** `.git` und `.ris-cache`, wie in der CI: beide OK), `verify/bau_webseite.sh` und `verify/check_links.sh web/dist` (OK),
Sichtprüfung im Dunkelmodus im Browser. Axiome der neuen Sätze: nur `propext`, `Classical.choice`, `Quot.sound`. Zwei Mutationsproben (‚ja‘ und ‚nein‘ an einer Kante vertauscht) brechen die neuen Sätze.

**Muss**

1. **Schritt 18 ohne Zwischenspeicher:** gelöst. `tools/zpo_verweise.py` `erzeugen()` wirft `FileNotFoundError`, wenn `gid` nicht in `bst.dateien` steht (das Namensverzeichnis kennt die ZPO auch ohne Gesamtfassung); `--pruefen` endet dann mit 2. Neue Tests `OhneZwischenspeicher` (`saetze.cache_verzeichnisse` auf `[]`: `erzeugen()` wirft, `main(["--pruefen"])` und `main([])` liefern 2). `check_sources.sh` läuft in der Kopie ohne Zwischenspeicher durch.

**Sollte**

2. **‚Klage zurückzuweisen‘ führte zum Auftrag:** gelöst. Neuer grauer Endknoten `zurueckweisung` (‚Klage zurückzuweisen oder zu verbessern, § 230 Abs 2, nicht modelliert‘); `Mahnausgang.ablaufKnoten` leitet `.keinZahlungsbefehl .klageZurueckzuweisen` dorthin, die Kante zum Auftrag heißt ‚nein: anderes Hindernis‘. `ablaufWeg_endet_im_ergebnis` hat einen vierten Zweig. Seite, Modulkopf und ‚Nicht modelliert‘ nennen die Lücke (`beantwortungsAuftrag` kennt § 230 Abs 2 nicht).
3. **Seitentext behauptete mehr Beweise:** gelöst durch Beschränkung des Textes. Die Seite trennt jetzt Entscheidungsbäume (voll bewiesen) und Ablaufbild (nur Verzweigung nach der Klage, Fristen, zwei Bedingungen; der übrige Hauptweg ist von Hand, ‚Zahlungsbefehl rechtskräftig‘ und ‚Berufung‘ erreicht kein Weg). Der optionale Weg `ablaufWegVoll` ist nicht gebaut.
4. **‚ja‘/‚nein‘ und Fragen nicht gebunden:** teilweise gelöst. Neu `antwortenAufWeg` (liest die Beschriftungen ‚ja‘, ‚nein‘, ‚offen‘ der Kanten eines Weges aus dem Diagramm) und `bisErstesJa` in `DiagrammLinks`; Sätze `mahnWeg_antworten`, `berufungWeg_antworten`, `revisionWeg_antworten`, `weg_antworten` (Wiedereinsetzung): Die Antworten an den durchlaufenen Kanten sind genau die Antworten auf die Bedingungen der Funktion. Nicht gelöst: der **Text der Fragen** in den Knoten ist nicht formal an das Prädikat gebunden (nur über den Link); die Seite sagt das ausdrücklich. Ebenso sind im Ablaufbild die Kanten ‚ja‘/‚nein‘ nach der ersten Phase nicht gebunden.
5. **Doppelte `id`:** gelöst. `svg_inline` setzt den Namen des Bildes vor jede `id`; geprüft am gebauten HTML: `zpo.html` und `ablaeufe.html` ohne doppelte `id`.
6. **Hinweistexte nie sichtbar:** gelöst. `xlink:title` am Link wird zu `<title>` im `<a>`; ein wörtliches `\n` wird zum Leerzeichen (117 Titel in `zpo.html`, keine `data-titel` mehr).
7. **Feste Farben im CSS:** gelöst. Variablen `--dot-flaeche`, `--dot-text`, `--dot-akzent`, `--farbe-*` mit `light-dark()` in `:root`; echter Dunkelmodus: Fläche dunkel, SVG mit `filter: invert(.92) hue-rotate(180deg)` (Media Query und `data-theme`); die Legendenfarben im Dunkeln sind die Töne nach dem Filter. Neuer Test `Farben`: die hellen Werte von `--farbe-*` stimmen mit `Knotenart.farbe` überein. Im Browser geprüft (lesbar, Farbtöne erhalten).
8. **Falsche Zählungen:** gelöst. Docstrings korrigiert (Ablauf 14 Knoten/14 Kanten nach der neuen Kante, Berufung 7 Kanten, Revision 3 Entscheidungsknoten/2 Endknoten/6 Kanten, Wiedereinsetzung 8 Kanten, Knotenname ‚Zahlungsbefehl zu erlassen?‘); neue Sätze `ablaufDiagramm_zaehlen`, `berufungDiagramm_zaehlen`, `revisionDiagramm_zaehlen` (`decide +kernel`).
9. **Legende ‚grau‘:** gelöst. ‚Zahlungsbefehl rechtskräftig‘ ist jetzt grün (`inRechtskraftOhneEinspruch true false = besteht`); die Legende nennt grau auch als ‚Ende des gezeichneten Ablaufs‘ (‚Berufung‘, Prüfung im Berufungsbild).
10. **Neue ZPO-Module verlangen einen Lauf:** gelöst. Der Test hat eine Meldung, `AGENTS.md` (Abschnitt zu `module_erzeugen.py`) und der Kopf von `tools/zpo_verweise.py` nennen den Lauf und das mögliche VERALTET gegen den lokalen Zwischenspeicher.

**Kann**

11. Grammatik: gelöst (‚Berufung binnen 28 Tagen‘, `berufungsfrist_diagramm` angepasst).
12. Rot im Mahnbild: gelöst. ‚nicht nur Zahlung‘ und ‚über der Grenze‘ sind grau (`.ende`), Seite und Modulkopf erklären den Unterschied zu Abs 2.
13. Textalternative: überwiegend gelöst. Link ‚Lean‘ nur bei `docs/…`, sonst ‚Abschnitt‘; zweite aufklappbare Liste ‚Alle Übergänge‘ (bis 60 Kanten, also nicht beim Verweisbild); `role="group"` statt `img`; sichtbarer Fokusrahmen; `tabindex="0"` am seitlich scrollbaren Bereich (Bilder über 640 px).
14. Zitatform: gelöst in den Diagramm-Modulen, `DiagrammLinks`, `tools/zpo_verweise.py` und dem Test (‚…‘ statt „…“ für Namen und Fragen); `DiagrammVerweiseDaten.lean` neu erzeugt (nur zwei Kommentarzeilen).
15. Grobe Links der bestehenden Diagramme (EMRK, KSchG, Zahlungsauftrag-Knoten): nicht gelöst. Nicht einfach: je Knoten bräuchte es feinere Deklarationen, und die Zuordnung ist eine eigene Aufgabe; die Links sind brauchbar, nur nicht je Knoten aussagekräftig.
16. Konstante `Klage226` für die 28 Tage: nicht gelöst (eigener Auftrag laut Review; der Satz `beantwortungsfrist_diagramm` bindet bis dahin).
17. Prozesshinweise: Fehlermeldung bei fehlender SVG nennt nicht mehr fest `zpo-diagramme.md` (gelöst). Label `negativkontrollen` am PR und die Seitengröße sind Sache des Hauptagenten; `zpo.html` ist jetzt 228 KB (Hinweis ab 100 KB), `ablaeufe.html` 99 KB.

Entscheidung 5 der ersten Fassung (Dunkelmodus) ist damit getroffen: Filter, siehe 7. Ein voller Lauf `tools/dot_export.sh` schreibt `stufenbau.svg` neu (Graphviz-Schrift); ich habe sie zurückgesetzt, gesperrte Dateien sind unverändert.

Keine Rechtsauskunft.

## Gate (17. 12. 2026)

Erster Lauf: alle Spalten 0 außer den Negativkontrollen. Die Grundprobe `check_sources.sh` in der Kopie ohne `.ris-cache` schlug fehl (Schritt 18, der muss-Befund des Reviews). Nach dem Review-Fix zweiter Lauf: alle Spalten 0, Negativkontrollen grün.
