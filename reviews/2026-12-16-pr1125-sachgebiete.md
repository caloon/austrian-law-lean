# Review-Fixes PR #1125 (RIS-Sachgebiete, Issue #1122, 16. 12. 2026)

Beitrag: Kopffeld `indizes` in `stand/*.json`, `ris.py indizes`, Seiten `gesetze/alle.html` (Übersicht) und
`gesetze/sachgebiet/<id>.html`. Die Fixes liegen auf dem Zweig `pr1125` (main ist hineingemergt). Geprüft ohne Lean:
Python-Tests, `verify/check_sources.sh`, `python3 tools/stand_daten.py pruefen`. Der Astro-Bau wurde nicht gemacht
(`web/node_modules` fehlt; der Bau läuft im Gate nach dem Merge), die Astro- und Schema-Änderungen sind klein und nur gelesen.

## Befunde und Erledigung

**2.1 Namen ohne Quelle: erledigt, mit amtlicher Quelle.**
Das RIS führt den „Index des Bundesrechts“ mit allen Sachgebieten (1–9) und Hauptgruppen (zweistellig) selbst:
<https://www.ris.bka.gv.at/UI/Bund/Bundesnormen/IndexBundesrecht.aspx?TabbedMenuSelection=BundesrechtTab>, abgerufen am
16. 12. 2026 (drei Abrufe mit 1,2 s Pause, einer davon ein 404). Ergebnis: `tools/ris_systematik.json` mit Wortlaut, URL und Abrufdatum (9 Sachgebiete,
90 Hauptgruppen; das RIS schreibt sie in Großbuchstaben). `GRUPPEN_NAMEN` und `SACHGEBIETE` in `tools/gesetze_seite.py` werden
daraus gebildet, nichts ist mehr von Hand gesetzt.
* Die Anzeige (`anzeige_name`) setzt nur die Schreibung um (Satzanfang und Hauptwörter groß, „und“, „oder“, „gemäß“, „für“ und
  einige Eigenschaftswörter klein, „SS“ → „ß“ in vier Wörtern). `verify/test_gesetze.py` prüft für jeden Namen,
  dass `name.upper()` dem RIS-Wortlaut gleicht: Kein Wort wird geändert.
* Die handgesetzten Namen wichen zum Teil vom RIS ab, z. B. 31 „Budget- und Haushaltsrecht“ (RIS: „Bundeshaushalt“), 64 „Öffentlicher
  Dienst der Länder und Gemeinden“ (RIS: „Besonderes Dienst- und Besoldungsrecht“), 74 „Kirchen und Religionsgemeinschaften“ (RIS: „Kirchen,
  Religionsgemeinschaften“), 81 „Wasserrecht“ (RIS: „Wasserrecht, Wasserbauten“), 20 „Privatrecht“ (RIS: „Privatrecht allgemein“),
  26 „Wettbewerbs-, Marken- und Urheberrecht“ (RIS: „Gewerblicher Rechtsschutz“); die neun Sachgebietsnamen („Justiz, Zivil- und
  Strafrecht“ usw.) waren eigene Kurzfassungen und sind jetzt die amtlichen Bezeichnungen.
* Nicht im RIS vergebene Gruppen („FREI“) und unbekannte Codes fallen auf „Gruppe XX“ zurück (`gruppe_name`).
* Die Seiten nennen die Herkunft (Link auf den Index, Abrufdatum): `gesetze/alle.html` und jede Sachgebietsseite.
  Die Seitennamen (`verfassung`, `justiz` …) sind unsere und stehen nicht für eine Rechtsaussage.
* Tests: `test_namen_amtlich_und_ohne_raten`, `test_jeder_code_im_stand_hat_einen_namen` (jeder in `stand/` vorkommende Code
  hat einen Namen oder „Gruppe XX“).

**2.2 Veraltete Verweise: erledigt (nur die Textzeilen).** `web/src/pages/gesetze/gruppen.astro` (Zeile 23),
`web/src/pages/gesetze/gruppen/[gruppe].astro` (Zeile 32), `site/gesetze.md` (Zeile 8), dazu `DEVELOPMENT.md`: „steht auch in
seinem Sachgebiet“ mit Link auf die Übersicht der Sachgebiete. `site/build.py`, `Seite.astro` und die Menüs sind nicht angefasst.

**2.3 Gate und neue Gesetze: erledigt.**
* `stand_daten.py pruefen` meldet ein fehlendes `indizes` nur als Hinweis („N Gesetz(e) ohne `indizes` …“, Exit 0);
  ein ungültiger Wert (keine Liste nicht-leerer Zeichenketten) bleibt ein Fehler. Neu: `stand_daten.ohne_indizes`;
  `pruefen(indizes_pflicht=…)` und `--ohne-indizes` entfallen.
* `tools/ris.py`: neue Funktion `indizes_ergaenzen` (alle Gesetze ohne Feld, eine Abfrage je Gesetz, ohne Netz oder bei
  RIS-Fehlern nur ein Hinweis auf stderr). Aufgerufen von `ris.py stand --hash-nachtragen` und von `tools/integrieren.py`
  (Paket und `--eintraege`, nicht bei `--trocken`). Bewusst in den Befehlen, nicht in `stand_mergen`/`eintraege`, damit deren Tests
  offline bleiben. (`ris.py stand --speichern` setzt `indizes` für neue Gesetze schon im PR.)
* Die Webseite ordnet ein Gesetz ohne Indizes unter „Ohne Zuordnung“ (Bund) bzw. bei seinem Bundesland ein.
* Doku: `AGENTS.md` (Rechtsstand je Gesetz: Kopffeld, feste Reihenfolge, Ablauf, Unterbefehl), `CONTRIBUTING.md`, Kopf von
  `tools/ris.py`, `DEVELOPMENT.md`. Tests: `verify/test_stand_daten.py` (kein Fehler ohne Feld, Hinweis, ungültige Werte),
  `verify/test_ris.py` (`TestIndizesBefehl`: Pause, Abbruch, Ergänzen ohne Netz).

**2.4 Pause: erledigt.** `PAUSE_SEKUNDEN = max(pause, hoeflich.STANDARD_PAUSE)` (1,0 s); eine längere angegebene Pause bleibt.
Test: `test_mindestpause_eine_sekunde`.

**3.1 Speichern bei Abbruch: erledigt.** `indizes_befehl` sammelt in `updates` und schreibt im `finally` (auch bei `SystemExit`
aus `ris.abfrage`, Strg-C und anderen Fehlern); die Pause wird dort ebenfalls zurückgesetzt. Test: `test_abbruch_speichert_gesammeltes`.

**3.3 Reihenfolge der Kopffelder: erledigt.** `stand_daten.kopf_zuerst` (und gleich `merge_stand.kopf_zuerst`) setzt bei jeder
Gesetzesdatei `land`, `gesetzesnummer`, `indizes` vor den Rest; `formatieren` (beide) benutzt es. Folgen: Der Merge-Treiber schreibt
`indizes` nie hinter `abdeckung`; `pruefen` meldet jede andere Reihenfolge als „nicht im Format“; `ordnen` richtet sie.
Ein Merge mit dem **älteren** Treiber eines Branches (er liegt im Branch, nicht in main) setzt `indizes` ans Ende; das hat
`verify/test_integrieren.py` (Fall `main-in-erzeugung`) gezeigt. Darum bringt `integrieren.py --nach-merge` das Format jetzt in
Ordnung (`speichern(laden())`, meldet die geänderten Dateien). Tests: `test_kopffeld_indizes_bleibt_vorn` in
`verify/test_merge_stand.py` (beide Merge-Richtungen, Landesrecht, schon falsche Seite), `test_kopffelder_feste_reihenfolge` in
`verify/test_stand_daten.py`; der Test fällt ohne die Änderung durch (kurz geprüft).

**3.7 Seite je Bundesland: erledigt.** Landesrecht steht auf eigenen Seiten `gesetze/sachgebiet/landesrecht-<land>.html`
(„Landesrecht Wien“ usw., 22–53 Gesetze je Seite); `ohne-zuordnung.html` (vorher 308 Zeilen, 107 KB Markdown) enthält nur noch
Bundesnormen ohne Index und entfällt, wenn es keine gibt. `verify/check_seitengroesse.py` brauchte keine Änderung (Präfix
`gesetze/sachgebiet/`); `test_seitengroesse` gilt jetzt auch für die Sachgebietsseiten (alle unter `MD_MAX`).
`alle.astro` und die Übersicht erwähnen die Landesseiten; `[id].astro` hat je einen Hinweis für Landesrecht und „Ohne Zuordnung“.

## Geprüft

* `bash verify/check_sources.sh`: OK.
* `python3 tools/stand_daten.py pruefen`: OK (690 Dateien, alle mit `indizes`).
* Python-Tests grün: `test_ris`, `test_gesetze`, `test_gesetzesgruppen`, `test_stand_daten`, `test_merge_stand`, `test_integrieren`.
* Kein `lake`, kein Lean-Gate, kein Mutationstest, kein Astro-Bau. RIS: drei Abrufe (Startseite des Bundesrechts, eine erfolglose URL, Index).

## Folgearbeit (nicht angefasst)

* Befunde 3.2, 3.5, 3.6, 3.8–3.10 des Reviews.
* Astro-Bau und `verify/check_seitengroesse.py` einmal nach dem Merge laufen lassen (Seiten `landesrecht-*`, Schema-Feld `systematik`).
* `tools/ris_systematik.json` bei Änderungen des RIS-Index neu abrufen (derselbe Link, Abrufdatum anpassen); ein
  Abhol-Werkzeug dafür gibt es nicht (bei Bedarf ein Unterbefehl von `ris.py`).
* Das Muster `ris.py`-Änderung → Branch mit altem Treiber: Wer einen Branch von vor diesem PR mergt, soll danach
  `python3 tools/integrieren.py --nach-merge` laufen lassen (AGENTS.md sagt das schon).
