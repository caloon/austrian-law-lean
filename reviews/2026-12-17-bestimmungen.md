# „Bestimmungen“ statt „Dokumente“ (17. 12. 2026)

Entscheidung des Projektinhabers: Die gezählten Einheiten des RIS (Paragraph, Artikel, Anlage, Kopf „§ 0“) heißen auf der
Webseite **Bestimmungen**, nicht mehr „Dokumente“ („9 528 von 269 513 Bestimmungen“, „geltende Bestimmungen“).

## Geändert

* **Erklärung einmal:** `site/karte.md` und `site/gesetze.md` („Wie gezählt wird“): „Eine Bestimmung ist ein Dokument des RIS
  (Paragraph, Artikel, Anlage …)“; ebenso der Einleitungssatz der Gesetzesseiten (`tools/gesetze_seite.py`, `web/src/pages/gesetze/[kurz].astro`).
* **Karte:** `site/karte.md`, `web/src/components/Umfangskarte.astro` (Legende), `web/src/scripts/umfangkarte.ts` (Tooltip, Pfad,
  Zeile „Im Modell: x von y Bestimmungen“), `tools/umfang_karte.py` (Titel, Beschriftung der Zonen, Fuß, Tooltips; „1 Bestimmung“ in der
  Einzahl) und das erzeugte Bild `site/umfang.svg` (neu erzeugt mit `python3 tools/umfang_karte.py`, nicht von Hand). Das längere Wort
  lässt in schmalen Zonen (Wien u. a.) die Zusatzbeschriftung „Bestimmungen“ öfter weg; das ist die vorhandene Regel des Werkzeugs.
* **Gesetze:** `tools/gesetze_seite.py` (Zahlen der Sachgebiete, Spaltenfilter-Einheit, Gruppenliste), `web/src/components/GesetzeTabelle.astro`,
  `GesetzeUebersicht.astro`, `web/src/pages/gesetze/sachgebiet/[id].astro`; Text „kein Dokument im RIS“ → „kein Gegenstück im RIS“.
* **Gruppen:** `web/src/pages/gesetze/gruppen.astro`, `gruppen/[gruppe].astro` (Kennzahl, Tabellenkopf, Regel), `tools/gesetzesgruppen.py`
  (Docstrings und Ausgabe der Übersicht), `site/gesetzesgruppen.json` („das Kopfdokument“ → „der Kopf“).
* **Weitere Texte:** `site/ueber.md` (Karte), `README.md` (Karte), `tools/ris_umfang.py` (Docstring), Regel in `AGENTS.md` (3c).
* **Tests:** `verify/test_umfang_karte.py` (erwartete Texte der Karte), Kommentare in `verify/test_gesetzesgruppen.py`.

## Bewusst nicht geändert

* Andere Bedeutungen: Dokumentenprüfungen, Vertrags- und Musterdokumente, API-Dokumentation, Finanzdokumentation, Dokumentation (Lean-Modul).
* Der Fachbegriff „Dokumentnummer“ (NOR) und die RIS-Adressen `…/Dokumente/Bundesnormen/…`.
* Code-Bezeichner (`dokumente`, `dokumente_modell`, `zusatz_dokumente`, JSON-Schlüssel, Funktionsnamen) und die Schemas in `web/src/content.config.ts`.
* `paper/`, `site/stufenbau.md`, `site/dot/stufenbau*.dot`, `Grundlagen/StufenbauDiagramm.lean`, `reviews/` (frühere Berichte), `plan-archiv/`, `PLAN.md`.
* Erzeugte Dateien außer `site/umfang.svg` (z. B. `site/module.md`) und `site/umfang.json` (Zahlen, unverändert).
* Kommentare in Python/TypeScript, die „Dokument“ im technischen Sinn nennen (etwa `tools/gesetze_seite.py` „Zuordnung: Dokumente des RIS“).
* Docstrings in `tools/gruppen_formal.py`, `site/build.py` u. a. (nicht sichtbar auf der Webseite).

## Prüfung

* `python3 verify/test_umfang_karte.py`, `test_gesetze.py`, `test_gesetzesgruppen.py`, `test_gruppen_formal.py`: OK.
* Kein Lean-Bau, kein Gate, kein Astro-Bau (Speicher): Der Webseiten-Bau (`verify/check_links.sh`, `check_seitengroesse.sh`, `check_astro.sh`)
  bleibt für CI oder eine Sitzung mit Reserve; geändert sind nur Zeichenketten in `.astro`/`.ts`, kein Programmfluss.

## Review und Nachbesserung (17. 12. 2026)

Review: mergen. Behoben: Einzahl „1 Bestimmung“ im Tooltip und in der Infozeile der Karte (`umfangkarte.ts`) und im Bild („1 von 1 Bestimmung im Modell“); „auch wenn beide sie nennen“ (feminin) in `site/karte.md` und `tools/umfang_karte.py`.

## Gate (17. 12. 2026)

Grün: alle 19 Prüfungen 0 (Negativkontrollen gelaufen, weil `tools/` geändert).
