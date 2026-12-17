# Karte: Instanzen formal erfasster Gruppen zählen als „im Modell“ (17. 12. 2026)

Auftrag des Projektinhabers: Fünf Gruppen kleiner Vorschriften sind formal erfasst (Schema und je Verordnung eine Instanz in Lean,
689 Vorschriften), auf der Karte war davon nichts grün, weil sie nur `stand/` zählte. Jetzt zählen die Instanzen mit. Die frühere Regel
„Gruppen ändern nichts an den Zahlen der Karte“ ist in `AGENTS.md` (3.2 und 11a), auf `gesetze/gruppen.html` und auf den Gruppenseiten ersetzt.

## Was geändert ist

* **Quelle der Wahrheit:** neuer kleiner Leser `tools/gruppen_erfasst.py`. Er nimmt die Gruppen aus `GRUPPEN` in
  `tools/gruppen_formal.py` (eine neue Gruppe, etwa die VfGH-Kundmachungen, kommt mit ihrem Eintrag dort von selbst dazu) und liest je
  erzeugter `…Daten.lean` und Instanz die Felder `gesetzesnummer`, `nor`, weitere `nor…` (`norGrad`, `norKopf`) und `bestimmungen`; offline,
  ohne RIS und ohne Zwischenspeicher. Die Dokumente der Rechtsgrundlagen (`Beleg.fassung "NOR…"`) und Blöcke ohne `gesetzesnummer`
  (die Münz-Belege) zählen nicht. Den Rechtskreis liefert die Regel der Gruppe auf `site/umfang.json` (gleiche Gesetzesnummern gibt es in
  mehreren Rechtskreisen).
* **Zählung:** `Deckung` in `tools/umfang_karte.py` vereinigt je Gesetz die Dokumentnummern aus `stand/` und aus der Instanz (Mengenvereinigung: ein
  Dokument höchstens einmal, Deckel bei den Dokumenten des Gesetzes im RIS). `zeichnen`, `karte_daten` und die Gruppenseiten
  (`tools/gesetzesgruppen.py`) nutzen sie, es gibt nur diese eine Zählung. Gruppen ohne Daten-Datei (nur Navigation) zählen nichts.
* **Darstellung:** derselbe Grünton (Anteil der Dokumente), dazu ein **gestrichelter Rand** für „als Gruppe erfasst“ (alles Gezählte kommt aus
  einer Gruppe); Tooltip und Info nennen es. Legende und Erklärtexte (`site/karte.md`: „Was die Karte zeigt“, „Wie gezählt wird“;
  `Umfangskarte.astro`; Fuß des SVG) sind angepasst. Zeilen von `umfang-karte.json` haben ein siebtes Feld (davon als Gruppe). Das SVG lässt bei
  winzigen Gruppen-Kästen den Titel weg (469 KiB, unter 0,5 MB).
* **Zahlen auf den Seiten:** `gesetze/alle.html` (Summen, Gruppenliste mit „davon x im Modell“), `gesetze/gruppen.html` (Spalte „Dokumente (im
  Modell)“, Kennzahl), Gruppenseiten (Kennzahl, Spalte „Im Modell“: „ja (als Gruppe)“, Hinweis auf die Lean-Datei). `site/gesetze.md` hat einen Punkt
  zur Zählung. Die Sachgebiete selbst und die Top 40 bleiben unverändert (Gesetze aus `stand/`).
* `site/umfang.svg` neu erzeugt (das eingecheckte Bild war älter als `stand/`: 4 218 Dokumente).

## Zahlen vorher / nachher

| | vorher | nachher |
|---|---|---|
| Karte: Dokumente im Modell | 8 268 von 269 513 (3,07 %) | **9 528** von 269 513 (**3,54 %**) |
| Karte: Gesetze mit Modell | 691 | **1 380** |
| `gesetze/alle.html`: Gesetze und Dokumente | 691 Gesetze, 8 081 von 43 487 (18,6 %) | 691 Gesetze und 689 Vorschriften der Gruppen, 9 341 von 45 120 (20,7 %) |

| Gruppe | Vorschriften | Dokumente im RIS | im Modell vorher | im Modell nachher |
|---|---|---|---|---|
| Notarstellen-Verordnungen | 244 | 492 | 0 | 492 |
| Kaufkraftausgleichszulagen | 231 | 464 | 0 | 464 |
| Akademische Grade | 90 | 274 | 0 | 180 |
| Scheidemünzen (Bundesgesetze) | 95 | 345 | 0 | 95 |
| Bundesrechnungsabschlüsse | 29 | 58 | 0 | 29 |
| **zusammen** | **689** | **1 633** | **0** | **1 260** |

Keine Überschneidung mit `stand/` (kein Dokument der Instanzen steht dort); die Gesamtzunahme 9 528 − 8 268 = 1 260 ist genau die Summe der
Instanz-Dokumente. Nicht erfasste Gruppen (VfGH, Gemeindewappen NÖ, Straßenverlauf, ADR, Section Control, Embleme) zählen 0.

**Entscheidung zur Zählung (bitte prüfen):** Gezählt werden nur die Dokumente, deren Nummern in den Instanzen stehen (`nor`, `norGrad`, `norKopf`,
`bestimmungen`), wie beauftragt. Bei den Scheidemünzen (nur `nor`) und den Akademischen Graden bleiben damit Anlagen und weitere Dokumente der
Verordnung ungezählt, obwohl ihre Inhalte (Legierung, Masse, Grad) in den Instanzen stehen. Zählte man jeweils alle Dokumente der erfassten
Verordnung, wären es 1 633 statt 1 260 (+373; Karte 9 901, 3,67 %). Das ist eine Zeile in `Deckung` und eine Entscheidung des Projektinhabers.

## Tests

* neu `verify/test_umfang_karte.py` (24 Tests, im Gate in `verify/check_sources.sh`): Leser (Felder, Rechtsgrundlagen zählen nicht, leere Datei);
  die echten Daten (jede `…Daten.lean` ist in `GRUPPEN`, alle Instanzen gelesen und unabhängig nachgezählt, Rechtskreis gefunden, jede Instanz ein
  Mitglied ihrer Gruppe und umgekehrt); Zählung synthetisch (Instanz zählt, kein Doppelzählen mit `stand/`, Rechtskreise getrennt, nicht im RIS zählt
  nicht, Deckel, ohne Gruppen wie `abgedeckt`); Karte, Daten, SVG; Gruppenseiten und `alle.html` gegen die Karte; Gruppen nur mit
  Navigation zählen nichts. Mutanten (Gruppen ignoriert, Doppelzählung, `bestimmungen` oder `norGrad` nicht gelesen, Navigationsgruppe zählt,
  Zeile `modell` falsch) lassen 2 bis 10 Tests scheitern.
* `verify/test_gesetze.py` (Arbeitskopie bekommt die Daten der Gruppen), `test_gesetzesgruppen.py` (41), `test_gruppen_formal.py` (78),
  `test_stand_daten.py`: grün.
* Bau mit Astro (`verify/bau_webseite.sh` ohne `lake`, mit dem vorhandenen älteren API-Index): Daten und 2 283 Seiten gebaut, Schema geprüft;
  `verify/check_seitengroesse.py`: OK (größte Seite 391 KB, `karte.html` 14 KB, `umfang-karte.json` 1,7 MB als Nachladedatei);
  `verify/check_links.py`: alle 163 Fehler sind „Modul … gibt es in der API nicht“ des älteren Index (aus dem älteren Index, keiner betrifft die geänderten Seiten), sonst keine.
  `site/build.py` meldet mit dem alten Index 619 nicht auflösbare API-Namen aus Seiten, die diese Änderung nicht berührt; geschrieben wird trotzdem.
* Sichtprüfung mit dem Browser (hell und dunkel): `karte.html` (689 gestrichelte Kästen, Legende, Fußzeile), `gesetze/gruppen.html`
  (Tabelle passt in die Spalte; die zusätzliche Spalte „Im Modell“ machte sie zu breit, darum steht die Zahl in der Spalte „Dokumente (im Modell)“),
  `gesetze/gruppen/notare.html`.

Kein Gate, kein `lake build`.

## Review-Befunde

Stand nach der Überarbeitung (Review `/tmp/claude-1000/review-karte-gruppen.md`); Zahlen jetzt Kaufkraft 464 von 464, zusammen 1 260 Dokumente
in 689 Vorschriften, Karte 9 528 von 269 513 (3,54 %), 1 380 Gesetze mit Modell, `gesetze/alle.html` 9 341 von 45 120 (20,7 %).

* **M1 (positionale `Nachtrag`-Nummern) – behoben.** Der Leser nimmt jetzt jede Zeichenkette `"NOR…"` im Block einer Instanz, außer den Verweisen
  `Beleg.fassung "NOR…"` (Rechtsgrundlagen) und `abbildung := some "NOR…"`; künftige Felder mit Dokumentnummern zählen von selbst. Der Test
  „unabhängig nachgezählt“ zählt alle `NOR\d+` der Datei ohne Feldnamen und ohne Blockzerlegung des Lesers und findet jede Lücke in beiden
  Richtungen; mit dem alten Muster scheitert er (Mutant geprüft, ebenso die zwei neuen Lese-Tests mit Nachtrag und Abbildung).
* **M2 (SVG läuft über) – behoben.** Kopfzeile gekürzt (822 px statt über 1 200), Fuß in zwei Zeilen (links die Summe, rechts der Hinweis, darunter
  „Darunter … in … Vorschriften formal erfasster Gruppen“ und die Zahl der ausgelassenen Normen); dazu Dezimalkomma und Tausenderleerzeichen
  (K5). Gerendert im Browser (Hell) gemessen: größte rechte Kante der Texte 1 188 von 1 200, keine Überlagerung; aufgefallen und mitbehoben: die
  Beschriftung der Zone „Wien“ lief schon vorher über den Rand (steht jetzt ohne „Dokumente“). Neuer Test `test_svg_texte_laufen_nicht_ueber_die_breite`
  schätzt die Breite mit einer breiten Schrift und prüft Rand und Überlagerung je Zeile.
* **S1/S2 (Texte) – behoben.** `site/karte.md`, `site/gesetze.md`, `AGENTS.md` (3.2 und 11a), `gesetze/gruppen.html`, Gruppenseiten, `gesetze/alle.html`:
  gezählt werden die Dokumente, die die Instanzen nennen, nicht jedes Dokument der Verordnung (Scheidemünzen: nur der Kopf). Die Zelle „Im Modell“ der
  Gruppenseiten zeigt „x von y Dokumenten“ (sortier- und filterbar als Zahl).
* **S3 (Leser schweigt) – behoben.** `instanzen` bricht ab, wenn eine Daten-Datei keine Instanz liefert, die Zahl der Instanzen von der der Zeilen
  `gesetzesnummer :=` abweicht oder eine Instanz keine Dokumentnummer hat (Test mit geänderter Einrückung in einer Kopie).
* **S4 (Nummern gehören zum Gesetz) – behoben.** Dauertest `test_nummern_sind_dokumente_ihres_gesetzes`: nicht mehr Nummern je Instanz als das Gesetz Dokumente hat
  (`site/umfang.json`, kleine Zugabe für den jüngeren Stichtag), und wo der Zwischenspeicher `gruppen/<Gesetzesnummer>_2026-12-16.json` führt (auch der des
  Haupt-Checkouts), jede Nummer als Dokument des Gesetzes; ohne Zwischenspeicher bleibt der erste Teil und eine Meldung auf stderr. Hier lief der volle Teil
  grün.
* **S5 (`gruppen.astro` fest „(0)“) – behoben.** Die Tabelle zeigt immer `dokumente_modell`.
* **K1–K4 – K4 behoben, K1–K3 offen.** K4: der Satz zur früheren Regel steht nicht mehr in `AGENTS.md` (nur hier). Offen, nicht beauftragt: K1 (Tabelle
  der Dateien statt Import von `gruppen_formal`), K2 (`--umfang` bestimmt die Gruppen nicht mit), K3 (gestrichelter Rand bei sehr kleinen Kästen kaum sichtbar).
* **Entfallen: Liste „Am weitesten abgedeckt“ auf `karte.html`** (Wunsch des Projektinhabers: sie würde bald nur noch grün). Entfernt: `rangliste_html`, der
  Einschub-Parameter `rangliste` (`site/build.py`, `web/src/content.config.ts`, `Umfangskarte.astro`), der Test; es gab keinen Anker und keinen Link darauf.
* **Folgearbeit, nicht umgesetzt (Review (2)):** Der Erzeuger könnte jedes Dokument, aus dem er ein Feld liest, in die Instanz schreiben (`norWeitere`:
  Rechnungsabschlüsse § 0, Akademische Grade § 2 bis § 4, Scheidemünzen § 1, § 2 und Art. 1). Dann zählten rund 1 554 statt 1 260 Dokumente (Karte rund 9 822,
  3,64 %), und jeder gezählte Wert hängt an einem gelesenen Feld. Das ändert Erzeuger, Schemas und Lean-Dateien und braucht `lake build` und Gate, also eine
  eigene Sitzung; dann die Regel in `AGENTS.md` 3.2 entsprechend fassen.

Geprüft: `verify/test_umfang_karte.py` (28), `test_gesetzesgruppen.py` (41), `test_gruppen_formal.py` (78), `test_gesetze.py` (37), `python3 tools/umfang_karte.py`
(`site/umfang.svg` neu, 469 KiB), Bau mit Astro (2 283 Seiten, ältere API-Index), `check_seitengroesse.py` OK, `check_links.py` nur die 163 bekannten API-Namen.

## Gate (17. 12. 2026)

Nach dem Review-Fix und dem Merge von `main` (Konflikt mit den Orten in den Gruppenkarten in `tools/gesetzesgruppen.py` und `[gruppe].astro` von Hand zusammengeführt, 02dbce5c): alle 19 Spalten 0, Negativkontrollen grün.
