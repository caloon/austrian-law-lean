# Angekündigte Fassungen nachziehen (`ris.py stand --nachziehen`, Issue #1160)

Stand: 17. 12. 2026. Am Bestand `stand/` ist nichts geändert; das passiert am oder nach dem 1. 1. 2027.

## Was gebaut ist

* **`tools/stand_nachziehen.py`** (neu), aufgerufen über `python3 tools/ris.py stand --nachziehen [--gesetz KURZ] [--datum JJJJ-MM-TT]
  [--speichern] [--offline] [--frisch] [--pause S] [--max-abfragen N]`.
  * Stichtag ist heute, wenn `--datum` fehlt. Je Norm mit `bekannt` fragt es dieselbe Funktion wie `ris.py stand` ab (`ris.fassung`, Fassung
    vom Stichtag; eine Abfrage, 1 s Pause). Die Antworten eines Tages liegen in `.ris-cache/NACHZIEHEN_<Stichtag>.json`; ein zweiter Lauf am
    selben Tag (etwa Probelauf, dann `--speichern`) fragt nichts mehr ab. `--offline` fragt gar nichts ab.
  * Gilt am Stichtag eine Nummer aus `bekannt` und ist sie **jünger** als die `dokumentnummer` (Inkrafttretensdatum aus dem Dokument im
    Zwischenspeicher `.ris-cache/NOR….html`, sonst Abfrage des Dokuments; bei Landesrecht, dessen Dokumente es unter dieser URL nicht gibt: die
    Fassung am Tag davor muss die `dokumentnummer` sein), wird sie zur `dokumentnummer`. Die alte Nummer kommt unter `historisch`, die neue
    verschwindet aus `bekannt`. Übrige `bekannt`-Nummern, die vor dem Stichtag ausgelaufen sind, kommen ebenfalls unter `historisch`; künftige oder
    undatierte bleiben unter `bekannt` (Hinweis in der Liste).
  * `hash`, `hash_art`, `hash_stand` gehören zur alten Fassung und entfallen. **Ausnahme:** `hash_stand` liegt am oder nach dem Inkrafttreten der
    neuen Fassung, dann ist es der Hash der neuen und bleibt (nie überschrieben). Ein `befristet`, das vor dem Inkrafttreten endete, entfällt.
    `notiz` und alle übrigen Felder bleiben unverändert (die `notiz` nennt oft die Nummern; das Werkzeug zählt solche Einträge und lässt sie von
    Hand lesen).
  * **Bewusst vorgezogen:** Ist die `dokumentnummer` jünger als die geltende Fassung (ASGG § 7, BAO § 86: dort steht die ab 1. 1. 2027 geltende
    Fassung als `dokumentnummer`, die geltende unter `bekannt`), zieht das Werkzeug nie zurück („vorgezogen“, unverändert).
  * **Ohne Metadaten** (RIS nicht erreichbar, `--offline` ohne Zwischenspeicher, Bestimmung am Stichtag nicht gefunden): keine Änderung, die Norm
    steht als `UNENTSCHIEDEN` mit Grund in der Liste. Offline entscheidet es nur, wenn der Zwischenspeicher die Daten der alten und genau einer
    angekündigten Fassung hat.
  * Ohne `--speichern` ist es ein reiner Probelauf (Liste, je Gesetz gezählt, Hash-Bestand vorher und nachher laut `verify/hash_gate.py`). Mit
    einem Stichtag in der Zukunft ist `--speichern` verboten.
* **`ris.py stand` ohne Option** meldet einen Eintrag als OFFEN, wenn die heute geltende Fassung unter `bekannt` steht („angekündigte Fassung X
  gilt seit …, die dokumentnummer ist noch Y: `ris.py stand --nachziehen`“). Das schweigt, wenn die `dokumentnummer` die Folgefassung der
  geltenden ist (Kette der Außerkrafttretensdaten, die `stand` ohnehin abfragt; keine zusätzliche Abfrage). Echt geprüft gegen das RIS:
  ABGB § 1159, ASGG § 7 und BAO § 86 bleiben `ok`.
* **Tests** (`verify/test_ris.py`, Klasse `TestNachziehen`, 11 Fälle, offline): Stichtag davor/danach, mehrere bekannte Fassungen (vergangene →
  `historisch`, künftige und undatierte bleiben, zwei Stufen auf einmal), Rückfall ohne Metadaten (nichts geändert, offline mit Zwischenspeicher
  entscheidet es), Hash der neuen Fassung wird nie überschrieben, Probelauf ändert die Datei nicht, Zukunft nie speichern, vorgezogene
  `dokumentnummer`, Einträge ohne `bekannt`/außer Kraft/`gilt_ab`, Parser der Dokumentdaten, OFFEN-Meldung in `ris.py stand`, Option-Ausschlüsse.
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
vorgezogenen (ASGG § 7, BAO § 86), bleiben 68. Das Issue nannte 55; die Zählung von dort ist nicht reproduzierbar (Landesrecht 11, Bundesrecht 57; die 2 Normen Unterschied beim Bundesrecht
sind nicht geklärt, vermutlich seit dem Issue neu eingetragene Einträge). EStG, BAO, ASVG, KMG, VersStG und ZPO §§ 501, 517, 518 sind alle dabei. Die übrigen Stichtage
(31. 1. 2027 bis 31. 12. 2033) liefert derselbe Befehl mit dem jeweiligen `--datum`.

Hinweise im Probelauf: 6 Einträge (BAO §§ 85, 118, FSchStG §§ 3, 5, 7, 9) verlieren ein `befristet 2026-12-31`; GSVG § 27f gilt in der neuen Fassung nur bis
31. 12. 2027 ohne bekannte Folgefassung (danach meldet `ris.py stand` das als OFFEN, bis `befristet` oder die Folge eingetragen ist); bei 48 Einträgen
nennt die `notiz` die Nummern (von Hand anpassen).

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
# notiz der betroffenen Einträge lesen und anpassen; GSVG § 27f befristet/Folge prüfen
python3 tools/ris.py stand --speichern                      # offen sollte 0 sein
python3 tools/stand_daten.py pruefen
python3 tools/module_erzeugen.py --pruefen
```

Danach nach jedem weiteren Stichtag wiederholen (`ris.py stand` meldet OFFEN, sobald eine bekannte Fassung gilt).

## Offene Punkte

* `--hash-nachtragen` ist nicht mit dem Stichtag verknüpft (Standard: heute); am 1. 1. 2027 selbst oder später laufen lassen, nicht davor
  (ein `hash_stand` in der Zukunft verwirft das Gate). Der Lauf davor ist nur als Probelauf gedacht.
* Landesrecht: Die Dokumente der Landesnormen (`LWI…`, `LKT…`) holt `nor_dokument` nicht (HTTP 404 unter der Bundesnormen-URL). Dort entscheidet die
  Abfrage der Fassung am Vortag; vergangene `bekannt`-Nummern bleiben dann mit Hinweis unter `bekannt` (hier keine betroffen).
* `hash_gate.hash_ausschluss_art`: Eine Norm mit mehreren künftigen Fassungen bleibt auch nach dem Nachziehen unter `bekannt` und bekommt keinen
  Hash, bis die letzte angekündigte Fassung gilt. Im Probelauf zum 1. 1. 2027 betrifft das keine Norm.
