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
  Dokument höchstens einmal, Deckel bei den Dokumenten des Gesetzes im RIS). `zeichnen`, `rangliste_html`, `karte_daten` und die Gruppenseiten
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
| Karte: Dokumente im Modell | 8 268 von 269 513 (3,07 %) | **9 526** von 269 513 (**3,53 %**) |
| Karte: Gesetze mit Modell | 691 | **1 380** |
| `gesetze/alle.html`: Gesetze und Dokumente | 691 Gesetze, 8 081 von 43 487 (18,6 %) | 691 Gesetze und 689 Vorschriften der Gruppen, 9 339 von 45 120 (20,7 %) |

| Gruppe | Vorschriften | Dokumente im RIS | im Modell vorher | im Modell nachher |
|---|---|---|---|---|
| Notarstellen-Verordnungen | 244 | 492 | 0 | 492 |
| Kaufkraftausgleichszulagen | 231 | 464 | 0 | 462 |
| Akademische Grade | 90 | 274 | 0 | 180 |
| Scheidemünzen (Bundesgesetze) | 95 | 345 | 0 | 95 |
| Bundesrechnungsabschlüsse | 29 | 58 | 0 | 29 |
| **zusammen** | **689** | **1 633** | **0** | **1 258** |

Keine Überschneidung mit `stand/` (kein Dokument der Instanzen steht dort); die Gesamtzunahme 9 526 − 8 268 = 1 258 ist genau die Summe der
Instanz-Dokumente. Nicht erfasste Gruppen (VfGH, Gemeindewappen NÖ, Straßenverlauf, ADR, Section Control, Embleme) zählen 0.

**Entscheidung zur Zählung (bitte prüfen):** Gezählt werden nur die Dokumente, deren Nummern in den Instanzen stehen (`nor`, `norGrad`, `norKopf`,
`bestimmungen`), wie beauftragt. Bei den Scheidemünzen (nur `nor`) und den Akademischen Graden bleiben damit Anlagen und weitere Dokumente der
Verordnung ungezählt, obwohl ihre Inhalte (Legierung, Masse, Grad) in den Instanzen stehen. Zählte man jeweils alle Dokumente der erfassten
Verordnung, wären es 1 633 statt 1 258 (+375; Karte 9 901, 3,67 %). Das ist eine Zeile in `Deckung` und eine Entscheidung des Projektinhabers.

## Tests

* neu `verify/test_umfang_karte.py` (24 Tests, im Gate in `verify/check_sources.sh`): Leser (Felder, Rechtsgrundlagen zählen nicht, leere Datei);
  die echten Daten (jede `…Daten.lean` ist in `GRUPPEN`, alle Instanzen gelesen und unabhängig nachgezählt, Rechtskreis gefunden, jede Instanz ein
  Mitglied ihrer Gruppe und umgekehrt); Zählung synthetisch (Instanz zählt, kein Doppelzählen mit `stand/`, Rechtskreise getrennt, nicht im RIS zählt
  nicht, Deckel, ohne Gruppen wie `abgedeckt`); Karte, Daten, SVG, Rangliste; Gruppenseiten und `alle.html` gegen die Karte; Gruppen nur mit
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
