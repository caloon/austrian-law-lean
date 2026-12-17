# Angekündigte Fassungen nachziehen (`ris.py stand --nachziehen`, Issue #1160)

Stand: 17. 12. 2026. Am Bestand `stand/` ist nichts geändert; das passiert am oder nach dem 1. 1. 2027.

## Was gebaut ist

* **`tools/stand_nachziehen.py`** (neu), aufgerufen über `python3 tools/ris.py stand --nachziehen [--gesetz KURZ] [--datum JJJJ-MM-TT]
  [--speichern] [--offline] [--frisch] [--pause S] [--max-abfragen N]`.
  * Stichtag ist heute, wenn `--datum` fehlt (streng JJJJ-MM-TT). Je Norm mit `bekannt` fragt es dieselbe Funktion wie `ris.py stand` ab
    (`ris.fassung`, Fassung vom Stichtag; eine Abfrage, 1 s Pause). Die Antworten eines Tages liegen in `.ris-cache/nachziehen/<Stichtag>.json`
    (gelten nur am Tag des Abrufs, werden nach jeder Antwort geschrieben, nach 14 Tagen weggeräumt); ein zweiter Lauf am selben Tag (etwa
    Probelauf, dann `--speichern`) fragt nichts mehr ab. `--offline` fragt gar nichts ab. Nach 3 ausgefallenen Abfragen in Folge bricht der
    Lauf ab („RIS nicht erreichbar“, nichts geändert).
  * Gilt am Stichtag eine Nummer aus `bekannt` und ist sie **jünger** als die `dokumentnummer` (Inkrafttretensdatum aus dem Dokument im
    Zwischenspeicher `.ris-cache/NOR….html`, sonst Abfrage des Dokuments; bei Landesrecht, dessen Dokumente es unter dieser URL nicht gibt: die
    Fassung am Tag davor muss die `dokumentnummer` sein), wird sie zur `dokumentnummer`. Die alte Nummer kommt unter `historisch`, die neue
    verschwindet aus `bekannt`. Übrige `bekannt`-Nummern, die vor dem Stichtag ausgelaufen sind, kommen ebenfalls unter `historisch`; künftige oder
    undatierte bleiben unter `bekannt` (Hinweis „von Hand prüfen“ in der Liste; bei Landesrecht ohne Dokument entscheidet die Fassung am Tag
    vor dem Inkrafttreten).
  * `hash`, `hash_art`, `hash_stand` gehören zur alten Fassung und entfallen. **Ausnahme:** `hash_stand` liegt am oder nach dem Inkrafttreten der
    neuen Fassung, dann ist es der Hash der neuen und bleibt (nie überschrieben). Ein `befristet`, das vor dem Inkrafttreten endete, entfällt.
    `notiz` und alle übrigen Felder bleiben unverändert (die `notiz` nennt oft die Nummern; das Werkzeug zählt solche Einträge und lässt sie von
    Hand lesen).
  * **Bewusst vorgezogen:** Ist die `dokumentnummer` jünger als die geltende Fassung (ASGG § 7, BAO § 86: dort steht die ab 1. 1. 2027 geltende
    Fassung als `dokumentnummer`, die geltende unter `bekannt`), zieht das Werkzeug nie zurück („vorgezogen“, unverändert). **Gilt die
    `dokumentnummer` dann (ab 1. 1. 2027, „aktuell“), räumt es die abgelaufene Nummer unter `bekannt` nach `historisch`** („aufgeräumt“; auch eine
    eigene `dokumentnummer` unter `bekannt` entfällt dort), sonst bliebe der Eintrag dauerhaft unter `bekannt` und ohne Hash.
  * **Ohne RIS-Antwort** (Netzfehler, Bestimmung am Stichtag nicht gefunden, `--offline` ohne Zwischenspeicher): keine Änderung, die Norm steht als
    `UNENTSCHIEDEN` mit Grund in der Liste. Nur mit ausdrücklichem `--offline` entscheidet es nach dem Zwischenspeicher (alte Fassung abgelaufen,
    genau eine angekündigte gilt); solche Einträge sind in der Liste mit „[ohne RIS-Antwort, nur Zwischenspeicher]“ gekennzeichnet und im Kopf gezählt.
  * Ohne `--speichern` ist es ein reiner Probelauf (Liste, je Gesetz gezählt, Hash-Bestand vorher und nachher laut `verify/hash_gate.py`).
    **`--speichern` gilt nur für den Stichtag heute**, weil `--hash-nachtragen` den Text von heute hasht; jedes andere `--datum` ist nur Probelauf.
* **`ris.py stand` ohne Option** meldet einen Eintrag als OFFEN, wenn die heute geltende Fassung unter `bekannt` steht („angekündigte Fassung X
  gilt seit …, die dokumentnummer ist noch Y: `ris.py stand --nachziehen`“). Das schweigt, wenn die `dokumentnummer` die Folgefassung der
  geltenden ist (Kette der Außerkrafttretensdaten, die `stand` ohnehin abfragt; keine zusätzliche Abfrage). Echt geprüft gegen das RIS:
  ABGB § 1159, ASGG § 7 und BAO § 86 bleiben `ok`.
* **Tests** (`verify/test_ris.py`, Klasse `TestNachziehen`, 31 Fälle, offline): Stichtag davor/danach, mehrere bekannte Fassungen (vergangene →
  `historisch`, künftige und undatierte bleiben, zwei Stufen auf einmal), Rückfall ohne Metadaten, Hash der neuen Fassung wird nie überschrieben,
  Probelauf ändert die Datei nicht, vorgezogene `dokumentnummer`, Einträge ohne `bekannt`/außer Kraft/`gilt_ab`, Parser der Dokumentdaten, OFFEN-Meldung
  in `ris.py stand`, Option-Ausschlüsse; seit dem Review zusätzlich Aufräumen bei `aktuell` (ASGG-§-7-Muster), alle Grenztage (`bis`, `hash_stand`,
  `befristet`, `ausser_kraft`, `gilt_ab`, Rückfall), Landesrecht online mit nachgebildeter Vortagsabfrage, Tageszwischenspeicher (Tag, `--frisch`, fremdes
  Verzeichnis, Schreiben nach Abbruch, Wegräumen), Abbruch nach 3 Netzfehlern, Abfragegrenze, Entscheidung ohne RIS-Antwort, strenges `--datum`,
  `--speichern` nur heute, globaler Zustand von `ris`, Hash-Bestand mit Zahlen, doppelte neue Nummer, GSVG-Hinweis. Eine Probe mit Mutationen der
  Grenzen (29 Einzeländerungen an `stand_nachziehen.py`) fällt bis auf eine gleichwertige Änderung überall auf.
* `AGENTS.md` (Abschnitt Rechtsstand), Kopf von `tools/ris.py` und der Hinweis in `verify/hash_gate.py` nennen den Befehl und die Reihenfolge.

## Probelauf zum 1. 1. 2027 (`ris.py stand --nachziehen --datum 2027-01-01`, 17. 12. 2026)

**68 Fassungen nachzuziehen** (57 Bundesrecht, 11 Landesrecht), die übrigen 69 Einträge mit `bekannt` bleiben (68 schon aktuell, 1 außer Kraft), 0 unentschieden, 0 vorgezogen. Je Gesetz:

| Gesetz | Normen | Gesetz | Normen |
|---|---:|---|---:|
| BAO | 8 | KMG | 7 |
| EStG 1988 | 7 | ASVG | 4 |
| VersStG 1953 | 4 | FSchStG 1952 | 4 |
| ZPO (§§ 501, 517, 518) | 3 | LMSVG | 3 |
| Sbg. TourismusG 2003 | 3 | GSVG | 2 |
| K-MBAG | 2 | StabAbgG | 2 |
| je 1: AlVG 1977, AlkStG 2022, BSVG, FSVG, Feuerschutzsteuergesetz 1952, HAG, IESG, K-KBBG, KfzStG 1992, NVG, NoVAG 1991, NÖ TourismusG 2023, ORF-G, PG 1965, Stmk. Nächtigungsabgabe-Festsetzungsverordnung, UStG 1994, VoGrG (Anl. 2), Wr. BaumschutzG, Wr. GebrauchsabgabeG 1966 | 19 | | |

**Gegenprobe gegen das Issue:** Das RIS meldet heute für 70 Normen mit `bekannt` ein Außerkrafttreten am 31. 12. 2026. Davon sind 2 die
vorgezogenen (ASGG § 7, BAO § 86), bleiben 68. Das Issue nannte 55. **Die Zählung im Issue ist nicht reproduzierbar:** Sie nennt insgesamt 106 Normen mit
angekündigter Fassung, die Tagesantwort des RIS kennt heute 136 (7 davon ohne `bis`), und auch bei den Stichtagen 2027-12-31 (23 gegen 24) und 2028-12-31 (3 gegen 5)
sowie beim Datum 2028-03-03 (KBGG, 2 Normen, nicht im Issue) weichen die Zahlen ab. Der Bestand `stand/` hat seit dem Anlegen des Issues keine neuen Einträge mit
`bekannt` bekommen (138 Einträge vor, 137 nach dem Issue), „neu eingetragen“ erklärt die Differenz also nicht; das Issue hat offenbar mit einem anderen oder unvollständigen
Verfahren gezählt. Maßgeblich ist die Zählung dieses Werkzeugs gegen das RIS (Landesrecht 11, Bundesrecht 57). EStG, BAO, ASVG, KMG, VersStG und ZPO §§ 501, 517, 518 sind alle dabei. Die übrigen Stichtage
(31. 1. 2027 bis 31. 12. 2033) liefert derselbe Befehl mit dem jeweiligen `--datum`.

Hinweise im Probelauf: 6 Einträge (BAO §§ 85, 118, FSchStG §§ 3, 5, 7, 9) verlieren ein `befristet 2026-12-31`; GSVG § 27f gilt in der neuen Fassung nur bis
31. 12. 2027, und genau dieses Datum steht dort schon als `befristet`: Das Werkzeug meldet dann keine „fehlende Folgefassung“ (und `ris.py stand` keinen
offenen Punkt); bei 48 Einträgen nennt die `notiz` die Nummern (von Hand anpassen). ASGG § 7 und BAO § 86 sind am 1. 1. 2027 „aktuell“, und der Lauf
mit RIS-Abfrage räumt dort die abgelaufene Nummer unter `bekannt` weg (der Offline-Probelauf kann das nicht: für diese Nummern fehlen die Dokumente im Zwischenspeicher).

**Hash-Bestand** (`verify/hash_bestand.json`: `bekannt` 118, `ohne_grund` 15): direkt nach dem Nachziehen würde das Gate `bekannt` 118 → 61, aber
`ohne_grund` 15 → 82 melden, weil die Einträge keinen Hash mehr haben und kein `bekannt` mehr führen. Das ist nur der Zwischenstand bis
`--hash-nachtragen`; danach sinkt `ohne_grund` wieder auf 15, und `hash_gate.py --aktualisieren` senkt `bekannt` auf 61. Wichtig: Nachgezogen und
gehasht wird im selben Arbeitsgang, nicht mit einem Commit dazwischen (das Gate wäre dazwischen rot).

## Befehlsfolge am oder nach dem 1. 1. 2027

```
python3 tools/ris.py stand --nachziehen                     # Probelauf: Liste prüfen, UNENTSCHIEDEN von Hand klären
python3 tools/ris.py stand --nachziehen --speichern
python3 tools/ris.py stand --hash-nachtragen                # holt die Gesamtfassungen (je Gesetz eine Abfrage), setzt die neuen Hashes
python3 verify/hash_gate.py                                 # grün; sonst fehlt noch ein Hash
python3 verify/hash_gate.py --aktualisieren                 # senkt `bekannt`
# notiz der betroffenen Einträge lesen und anpassen
python3 tools/ris.py stand --speichern                      # offen sollte 0 sein
python3 tools/stand_daten.py pruefen
```

Nachziehen und Hash im selben Arbeitsgang, ohne Commit dazwischen. `--speichern` nur ohne `--datum` (Stichtag heute).

Danach nach jedem weiteren Stichtag wiederholen (`ris.py stand` meldet OFFEN, sobald eine bekannte Fassung gilt).

## Offene Punkte

* `--hash-nachtragen` ist nicht mit dem Stichtag verknüpft (Standard: heute); am 1. 1. 2027 selbst oder später laufen lassen, nicht davor
  (ein `hash_stand` in der Zukunft verwirft das Gate). Der Lauf davor ist nur als Probelauf gedacht.
* Landesrecht: Die Dokumente der Landesnormen (`LWI…`, `LKT…`) gibt es unter der Bundesnormen-URL nicht; das Werkzeug versucht sie gar nicht mehr zu holen.
  Dort entscheidet die Abfrage der Fassung am Vortag des Inkrafttretens, auch für vergangene `bekannt`-Nummern (nur die unmittelbare Vorgängerin);
  alle anderen bleiben mit Hinweis „von Hand prüfen“ unter `bekannt` (im Probelauf zum 1. 1. 2027 ist keine betroffen).
* `hash_gate.hash_ausschluss_art`: Eine Norm mit mehreren künftigen Fassungen bleibt auch nach dem Nachziehen unter `bekannt` und bekommt keinen
  Hash, bis die letzte angekündigte Fassung gilt. Im Probelauf zum 1. 1. 2027 betrifft das keine Norm.

## Review-Befunde

Review vom 17. 12. 2026 (Commit `6e6125ab`, 15 Befunde: 0 muss, 6 sollte, 9 kann). Stand der Behebung (Commit auf dem Zweig `ris-nachziehen`):

| Nr. | Stufe | Befund | Stand |
|---:|---|---|---|
| 1 | sollte | `aktuell`/vorgezogene Einträge räumen abgelaufene `bekannt`-Nummern nicht weg (ASGG § 7, BAO § 86) | **behoben:** `aufraeumen` verschiebt bei `aktuell` die Nummern mit `bis` vor dem Stichtag nach `historisch`; Test im ASGG-§-7-Muster und an den Grenzen |
| 2 | sollte | `--speichern` mit früherem Stichtag kann den Hash einer falschen Fassung ergeben | **behoben:** `--speichern` nur mit Stichtag = heute, sonst Abbruch mit Erklärung; Kopf von `ris.py`, Hilfe und `AGENTS.md` angepasst |
| 3 | sollte | `--datum` nicht als ISO-Datum geprüft | **behoben:** streng `JJJJ-MM-TT` (Regex und echtes Datum), sonst Abbruch vor jeder Abfrage; getestet mit `1.1.2027`, `2027-1-1`, `20270101`, `2027-13-01`, `2027-02-30` u. a. |
| 4 | sollte | Abbruch verliert alle Abfragen, keine Abbruchregel bei Netzfehlern | **behoben:** Antworten werden nach jeder Antwort geschrieben (Zwischendatei, dann Umbenennen) und im `finally` noch einmal; nach 3 Ausfällen in Folge Abbruch „RIS nicht erreichbar … nichts geändert“; Abfragegrenze und `RIS-Fehler` werden gezielt gemeldet bzw. gezählt |
| 5 | sollte | Entscheidung ohne RIS-Antwort unsichtbar und speicherbar | **behoben:** Online ohne Antwort wird die Norm `UNENTSCHIEDEN` (nie gespeichert); nur mit ausdrücklichem `--offline` entscheidet der Zwischenspeicher, in der Liste „[ohne RIS-Antwort, nur Zwischenspeicher]“ und im Kopf gezählt |
| 6 | sollte | Tests decken Randfälle kaum ab (1 von 13 Mutationen fällt auf) | **behoben:** 20 neue Tests (siehe oben); von 29 Mutationen der Grenzen bleibt nur eine gleichwertige unentdeckt (Suchreihenfolge des Zwischenspeichers) |
| 7 | kann | GSVG-Hinweis „keine Folgefassung“ falsch bei gleichem `befristet` | **behoben:** Hinweis nur, wenn `bis` weder `befristet` noch `ausser_kraft` ist; Bericht und Befehlsfolge angepasst |
| 8 | kann | Erklärung „68 statt 55, neu eingetragen“ nicht plausibel | **behoben:** Bericht sagt jetzt, dass die Zählung im Issue nicht reproduzierbar ist (Issue 106 Normen, RIS heute 136); „vermutlich neu eingetragen“ gestrichen. Die Stichtagstabelle für das Issue ist zu nennen, wenn es kommentiert wird (nicht Teil dieser Änderung) |
| 9 | kann | Lage und Lebensdauer der Tagesantwort-Datei | **behoben:** `.ris-cache/nachziehen/<Stichtag>.json` statt lose im Wurzelverzeichnis (die ältere Lage wird noch gelesen); gilt nur am Tag des Abrufs; Dateien über 14 Tage werden weggeräumt; in `AGENTS.md` und im Modulkopf beschrieben |
| 10 | kann | Landesdokumente werden vergeblich abgefragt | **behoben:** `nor_dokument` nur für `NOR…`-Nummern; ein 404 zählt nicht als Netzfehler |
| 11 | kann | Globaler Zustand von `ris` bleibt verändert | **behoben:** `PAUSE_SEKUNDEN`, `MAX_ABFRAGEN` und die Zähler werden im `finally` zurückgesetzt (auch nach Abbruch); getestet |
| 12 | kann | `AGENTS.md` unklar/uneinheitlich | **behoben:** Absatz neu gefasst (nur heute, selber Arbeitsgang ohne Commit dazwischen, Zwischenstand des Gates, Abfragezahl, Befehlsfolge wie im Bericht ohne GSVG und `module_erzeugen`) |
| 13 | kann | Landesrecht mit mehreren `bekannt`-Nummern hängt unter `bekannt` | **teilweise behoben:** Die unmittelbare Vorgängerin der geltenden Fassung (Abfrage am Vortag) wandert nach `historisch`; übrige Nummern ohne Metadaten bleiben mit Hinweis „von Hand prüfen“ |
| 14 | kann | Integrieren alter Paketzweige schreibt die geltende Nummer wieder nach `bekannt` | **abgefangen, `integrieren.py` unverändert:** `--nachziehen` räumt die eigene `dokumentnummer` unter `bekannt` weg und meldet es (Test) |
| 15 | kann | `--gesetz` mit unbekanntem Kurznamen läuft still durch | **behoben:** Abbruch „Kein Gesetz mit dem Kurznamen …“ |

Außerdem: Das Standardlimit je Lauf steht jetzt bei 400 statt 300 Abfragen, weil das Aufräumen bei `aktuell` für die rund 70 Einträge mit künftiger `bekannt`-Nummer
deren Dokumente holt (etwa 137 Fassungen + 11 Vortage + 70 Dokumente; 1 s Pause, nie parallel).

## Gate (17. 12. 2026)

Nach dem Review-Fix (74f8f630) und dem Merge von `main`: alle 19 Spalten 0, Negativkontrollen grün.
