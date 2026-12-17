# Review: Branch `gesetze-seiten-kompakt` (Worktree austrian-law-lean-gs, HEAD d6375c11)

Geprüft: Diff `origin/main...HEAD`, die Python-Tests (`verify/test_gesetze.py`, `test_gesetzesgruppen.py`, `test_ris.py`,
`hash_gate.py`, `stand_daten.py pruefen`), der Bau in `web/dist` (Kopie im Scratchpad, 390 Seiten unter `gesetze/`),
`verify/check_links.py` und `check_seitengroesse.py` auf dieser Kopie, Sichtprüfung mit den `preview_*`-Werkzeugen
(hell und dunkel, 1280 und 375 px; Server und Tab sind wieder zu). Nichts im Worktree geändert, nichts committet, kein Gate.

Ergebnis in Kürze: 14 Befunde (1 muss, 7 sollte, 6 kann). Die Status-Punkte stimmen in der Stichprobe mit den Daten überein,
alle Links lösen auf, Farben laufen nur über Variablen, nichts kommt von fremden Servern.

## Was geprüft wurde und stimmt

* **Status je Paragraph (Frage 1).** Alle 4 607 Zeilen von ABGB, StGB, UGB und ZPO nachgerechnet gegen `stand/` und die Tags der
  Module (`tools/stellen.py`): kein Punkt ohne Eintrag mit `dateien`, kein grüner Punkt (`ja`) ohne Hash, kein „formalisiert“ ohne
  `@key` (auch für `art10@NOR…`-Schlüssel), kein fehlender Punkt trotz Hash und Modul. Zehn Zeilen einzeln gegen die Lean-Dateien gelesen:
  * ABGB § 184 (NOR40146796): grün „erfasst“, kein `@key` in ObsorgePflegeeltern, richtig.
  * ABGB § 274: grau (kein Hash, `bekannt` = Fassung ab 2029). Richtig.
  * ABGB Art. 4 § 9 und Art. 10 § 1: umrandet, nur `@nicht-modelliert`. Richtig.
  * ABGB Art. 10 (NOR12160106 und NOR12160107): beide „formalisiert“ über `@key art10@NOR…`. Richtig.
  * UGB § 7 und § 281b: umrandet, alle Stellen `@nicht-modelliert`. Richtig.
  * UGB § 390: formalisiert (`@key 10001702/p390/abs1`). Richtig.
  * UGB § 778: ohne Eintrag, kein Punkt. Richtig.
  * ZPO § 209 (`@key p209/abs1`): formalisiert. ZPO § 517 und § 518: grau mit „künftige Fassung angekündigt“. ZPO § 519: nur in Prosa
    eines anderen Moduls genannt, kein Eintrag, kein Punkt. Alles richtig.
  * StGB § 303 (`@key p303/t1`): formalisiert. StGB § 0: kein Eintrag, kein Punkt.

  Die Seite behauptet nirgends mehr als die Daten. Der Schluss „nur `@nicht-modelliert` ⇒ nicht formalisiert“ ist tragfähig, weil
  `tools/stellen.py` für jede Datei mit Tags verlangt, dass jeder Absatz von einem Tag berührt wird.
* **Links (Frage 3).** `check_links.py` auf der Kopie: 113 683 Ziele, 0 Fehler. Die 40 Kürzel in der Top-40-Tabelle: alle 18 Gesetze
  mit Seite führen auf `gesetze/<kürzel>.html` (die Ziele existieren, der H1 passt) und haben den kleinen RIS-Link. Die übrigen 22 gehen
  wie bisher an das RIS. Die Zahlen in „Fälle: 1, 2 · Frage: 1“ sind Links mit `title`; die Zuordnung kommt aus `modul_ziele`
  (`site/build.py:2569ff`) und ist nach `dateien` des Standes gebaut, also konsistent.
* **Barrierefreiheit (Frage 4).** Der versteckte Text `.sr` ist 1×1 px und wird gelesen. Der Punkt ist ein `::before` mit `content: ""`
  und wird nicht doppelt gesprochen. `<progress aria-hidden>` mit Text daneben ist richtig. Die Legende hat `aria-hidden` an den
  Schmuckpunkten. Kontrast nach WCAG:

  | | hell | dunkel |
  |---|---|---|
  | `--ja` auf `--bg` | 5,7 | 9,1 |
  | `--unklar` auf `--bg` | 3,2 | 4,5 |
  | `--ja` auf Balkenspur | 4,3 | 6,0 |

  Alle Werte liegen über 3:1 (nichttextlich). Farben nur als Variablen mit `light-dark()`. `ext` (Links, Skripte, Bilder von fremden
  Servern) ist leer.
* **Test-Lauf.** `test_gesetzesgruppen.py` 41 OK, `test_ris.py` 56 OK, `hash_gate.py` OK, `stand_daten.py pruefen` OK. Bei
  `test_gesetze.py` schlägt 1 von 27 fehl (Befund 1).

## Befunde

### 1. [muss] `test_aufgehobene_mit_hinweis_und_link` schlägt auf HEAD fehl

`verify/test_gesetze.py:281-291`. Der Test erwartet auf `gesetze/abgb.html` den Link „heute: § 184“ vom aufgehobenen § 184 auf die
Zeile der geltenden Fassung. Nach dem Commit ef9e751a (§ 184 ist jetzt der Eintrag der geltenden Fassung, die alte NOR steht nur
unter `historisch`) gibt es auf ABGB keine überholte Zeile mehr. Der Lauf zeigt `AssertionError: kein Link vom aufgehobenen § 184`. Der
Test läuft in `check_sources.sh`, also würde das Gate rot. Im ganzen Bau gibt es jetzt auch kein einziges „heute:“ mehr
(`grep 'heute: <a' dist/gesetze` leer). Wunsch 7 (Link zurück auf das, was ersetzt) hat damit keinen echten Fall, und `Hinweis.astro`
und `hinweis_html` mit `ersetzt` werden nirgends mehr geprüft.

Vorschlag: den Fall mit einer Arbeitskopie nachstellen, `kopie_mit` gibt es schon. Im Wegwerf-`stand.json` ABGB § 184 auf den
Zustand vor ef9e751a setzen (`ausser_kraft`, `bekannt: [NOR40146796]`, `dokumentnummer` NOR12017905 plus eine geltende Zeile), dann
`gs.baue(wurzel)` und dieselben Zusicherungen wie bisher. Den UGB-§-474-Teil (RIS-Vermerk) und die Zählung `' id="NOR'` behalten.
Dazu ein Test für Weg (1) von `nachfolger_zuordnen` auf Seitenebene, nicht nur als Einheitentest.

### 2. [sollte] Der umrandete Punkt heißt „erfasst“, wird aber nicht mitgezählt

`tools/gesetze_seite.py:122-124`, `:155-174` (`status_von`), `:30` (Docstring), `verify/test_gesetze.py:185-201` (`ohne_hash`),
`site/gesetze.md:21-30`.

Zeilen ohne Hash, die `ausser_kraft` oder `ohne_normtext` sind, bekommen den grün umrandeten Punkt („erfasst, nicht formalisiert“,
`sr`-Text „erfasst, …“), zählen in „x von y“ aber nicht. Gemessen an den gebauten Seiten: ZPO, ABGB, StGB stimmen (Punkte grün +
umrandet = erfasst). UGB zeigt 373 Punkte bei „372 von 774“ (§ 474, `ohne_normtext` ohne Hash). In der Tabelle „Im Modell, aber nicht
in der geltenden Fassung“ stehen Zeilen mit dem „erfasst“-Punkt, deren Einleitung sagt „sie zählen oben nicht mit“ (AlVG § 26,
§ 26a). Der Test zementiert das mit `ohne_hash`. Das widerspricht dem Auftrag („umrandet = erfasst“) und `gesetze.md`
(„Erfasst heißt: … mit Hash“).

Vorschlag, eins von beiden: (a) `erfasst_ist` zählt auch `ausser_kraft`/`ohne_normtext` mit `dateien` mit (Zahlen auf gesetze.html
ändern sich minimal; `stand_daten`/Karte rechnen anders, das gegenprüfen), oder (b) diese Zeilen bekommen den grauen Punkt mit
Tooltip „zitiert, aber kein Normtext/aufgehoben“. Auf jeden Fall in Legende und „Wie gezählt wird“ sagen, was zählt. Das ist eine
Entscheidung für Harald.

### 3. [sollte] Zahlen in der Gliederung summieren sich nicht zur Gesamtzahl

`tools/gesetze_seite.py:708-711` (Zeile „Kopf des Gesetzes“ nur bei eigener Seite), `:640-700`.

Die Zeilen der obersten Ebene ergeben in 17 von 18 Gesetzen eins weniger als „x von y“ im Kopf, weil § 0 (Kopf) auf der Unterseite
steht (ABGB „Einleitung“: Gliederung „13 von 13“, Unterseite „14 von 14“), aber in keiner Gliederungszeile mitgezählt wird. Gemessen:

| Gesetz | Kopf der Seite | Summe der obersten Ebene |
|---|---|---|
| ABGB | 1 379 von 1 380 | 1 378 von 1 379 |
| ZPO | 332 von 636 | 331 von 635 |
| AlVG | 92 von 93 | 86 von 86 |

Bei AlVG fehlen sieben Zeilen: Artikel-Überschriften ohne Gliederungsknoten. Nur UStG stimmt, weil dort die Kopfzeile erscheint. Das
ist schon auf `main` so, aber der Auftrag fragt ausdrücklich nach übereinstimmenden Zahlen.

Vorschlag: § 0 immer in die erste Einheit zählen (oder immer die Zeile „Kopf des Gesetzes“ ausgeben) und für AlVG die Artikelzeilen
zu einem Knoten machen. Dazu in `test_gliederung_mit_schmalem_balken` (`:350`) prüfen: Summe der Zeilen mit `--t:0` = `erfasst`/`gesamt`.

### 4. [sollte] Testlücken bei den Statusregeln

`verify/test_gesetze.py:203-227`, `:229-253`, `:255-262`.

* `:225-227`: Bei Paragraphen ohne jedes Tag und ohne `ausser_kraft` wird `status in ("ja","formal","nf")` zugelassen. „nf“ darf
  dort nicht vorkommen (es wäre ein Fehler der Regel). Verschärfen auf `("ja", "formal")`.
* Die Gegenrichtung fehlt: Wer „nf“ ohne `ausser_kraft`/`ohne_normtext` trägt, muss im Quelltext mindestens ein
  `@nicht-modelliert` und kein `@key` haben (dieselbe Regex wie oben). Ohne sie hätte eine falsche `status_von` zu viele „nf“
  nicht bemerkt.
* Keine Prüfung, dass `STATUS_KURZ`/`STATUS_TITEL`/`STATUS_KLASSE` und die Legende in Python und in
  `web/src/components/StatusPunkt.astro:7-11` und `StatusLegende.astro:4` gleich sind (zwei Kopien; die Tests laufen nur gegen die
  Python-HTML, veröffentlicht wird die Astro-Ausgabe). Ein kleiner Test, der die Tabellen aus dem TS-Quelltext liest und vergleicht,
  oder ein Test gegen `web/dist` im Astro-Gate.
* Keine Fälle für Anlagen ohne Hash (19 im Stand, grau, aber mit Tooltip „kein Hash des Normtexts“) und für `gilt_ab` in der Zukunft
  (3 Einträge, werden grau ohne Hinweis auf die künftige Fassung).
* `test_module_zellen_der_seiten_haben_links` (`:316-324`) hängt an fünf festen Fallnamen; besser aus den Seiten von `site/build.py`
  ableiten oder `ziele` aus der gebauten `web/.daten`.

### 5. [sollte] Linktext „1“, „2“ in „Fälle: 1, 2“ ist für Screenreader nichtssagend

`tools/gesetze_seite.py:300-312` (`modul_zelle`), `web/src/components/Module.astro`.

Der Titel steht nur als `title` an `<a>…1</a>`. Bei der Linkliste eines Screenreaders heißen alle „1“, „2“, „1“. Vorschlag:
`aria-label="Fall 2.13: Katharina will sich weiterbilden …"` zusätzlich zum `title`, oder den Linktext „Fall 1“, „Frage“.

### 6. [sollte] Gliederung auf dem Telefon ist höher als vorher, nicht kompakter

`site/style.css:504-516`.

Bei 375 px bleibt für den Namen nur etwa 135 px (die rechte Spalte mit Zahl und Balken nimmt 200 px). Zeilen sind 47 bis 111 px
hoch (UGB „Vierter Titel“ 107 px). Vorschlag: unter 32 rem zweizeilig (`grid-template-areas: "name name" "zahl balken"`)
oder die Zahl unter dem Namen in kleiner Schrift, die Spalte mit dem Balken auf 3 rem.

### 7. [sollte] Die Hierarchie im UGB ist verrutscht (Datenfehler, schon auf `main`)

`site/gesetze/UGB.json:61` (§ 115 hat nur `["g1","Geschäftsführung durch mehrere Gesellschafter;"]`).

Dieser Satz aus dem RIS ist als Gliederungsebene 0 eingegangen. In der Gliederung steht „Zweites Buch … 10 von 10“ und „Erster
Abschnitt Offene Gesellschaft 10 von 10“, darunter Titel mit 3, 7, 8, 12, 14, 2 Zeilen, und danach auf Ebene 0 „Geschäftsführung
durch mehrere Gesellschafter; 72 von 72“. Die Zahlen für das Buch und den Abschnitt sind damit zu klein. Durch die Einrückung fällt das
jetzt viel stärker auf als vorher. Vorschlag: den Eintrag in `UGB.json` von Hand auf die richtige Ebene setzen (Hauptstück/Titel aus dem
RIS prüfen) und in `gesetze_gliederung.py pruefen` eine Warnung für Überschriften auf Ebene 0 ohne Gliederungswort ergänzen.

### 8. [sollte] „formalisiert“ sagt mehr, als die Daten tragen, und filtert nicht mit „erfasst“

`tools/gesetze_seite.py:128-134` (`STATUS_KURZ`, `STATUS_TITEL`), `web/src/components/StatusPunkt.astro`.

* „formalisiert“ steht schon, wenn **eine** Stelle (ein Absatz) ein `@key` trägt, auch wenn die übrigen `@nicht-modelliert` sind.
  Auf der Seite und im Tooltip steht aber nur „formalisiert“. Vorschlag: „mit formalisierten Stellen“ oder, wo `tools/stellen.py`
  die Stellen kennt, „teilweise/ganz“; zumindest im Tooltip „mindestens eine Stelle formalisiert“.
* Der versteckte Text der grünen Zeilen ist je nach Fall „erfasst“ oder nur „formalisiert“. Wer in der Tabelle nach „erfasst“ filtert
  (Auswahl, `tabelle.ts:114ff`) oder per Text sucht, verliert alle 1 100+ „formalisiert“-Zeilen. Vorschlag: „erfasst, formalisiert“
  als Text, damit „erfasst“ darin vorkommt (und das Auswahlfeld sie als eigenen Wert zeigt).

### 9. [kann] Hoher Kontrast / erzwungene Farben (Windows)

`site/style.css:518-522`.

Bei `forced-colors: active` fallen Hintergründe weg, die Ränder werden einheitlich. Dann sehen „erfasst“ (gefüllt) und „nicht
formalisiert“ (nur Rand) gleich aus (ein Ring), „unklar“ ebenfalls. Vorschlag: `@media (forced-colors: active) { .punkt, td.st::before
{ forced-color-adjust: none; } }` oder die Zustände über `border-style`/Form unterscheiden (gefüllt, Ring, gestrichelter Ring).

### 10. [kann] Seitengröße: leichte Einsparungen (Frage 6)

Gemessen an `dist/gesetze` (390 Dateien, 5,08 MB roh, 1,10 MB gzip):

| Posten | Menge | Bytes roh |
|---|---|---|
| Legende (`legende_html`, `StatusLegende.astro`) | 342 Seiten | 200 KB |
| `<td class="st …"><span class="sr">…</span></td>` | 4 607 | 317 KB |
| `title="…"` an Fall-/Fragelinks | 449 | 58 KB |
| `title="formalisiert"` (wiederholt den `sr`-Text) | 2 193 | 54 KB |
| `<small class="dazu">` | 315 | 70 KB |
| `href="/austrian-law-lean/…` (alle Seiten, schon vorher) | 22 296 | 557 KB |

Das Wachstum von 3,30 auf 3,75 MB erklären im Wesentlichen Legende, `sr`-Spans und `title`. Leichte Mittel:

* Legende auf eine Zeile kürzen („● erfasst · ○ erfasst, nicht formalisiert · ● unklar · kein Punkt: nicht erfasst. Wie gezählt wird:
  Link“) und die Erklärungen in den Abschnitt „Wie gezählt wird“ legen. Spart etwa 100 bis 150 KB.
* `title="formalisiert"` nur an Zellen mit mehr Aussage lassen oder `aria-hidden` weglassen; spart 54 KB.
* Den langen Fall-Titel nur beim ersten Link je Seite mit `title`; oder kürzen („Fall 2.13“).
* Nicht in diesem Branch: absolute `/austrian-law-lean/`-Pfade in Moduldateien (557 KB) durch relative ersetzen, wenn `ziel()` das zulässt.

Alle Seiten bleiben unter 60 KB; die größte `gesetze/`-Seite liegt weit unter dem 100-KB-Hinweis (`check_seitengroesse.py`: keine
Gesetze-Seite unter den Hinweisen).

### 11. [kann] ABGB § 184 (Frage 7): der Commit ist schlüssig, zwei Anmerkungen

`stand/ABGB-10001622.json:12087-12102`.

Die geltende Fassung NOR40146796 trägt Hash, `hash_art`, `hash_stand` und die beiden Module. Der Hash ist derselbe, den die alte Notiz
für den Textstand 15. 12. nannte. Die alte NOR12017905 steht unter `historisch`. `ausser_kraft` und `bekannt` sind weg, die Notiz erklärt den
Wechsel. `stand_daten.py pruefen`, `hash_gate.py` und `test_ris.py` sind grün, der Bau zeigt § 184 als „erfasst“ mit
`ObsorgePflegeeltern` und `AdoptionEnde`. Anmerkungen:
* `hash_stand` steht auf 2026-12-17, die Notiz nennt Textstand 15. 12. 2026. Wurde der Hash heute neu abgeglichen
  (`ris.py hash`), passt es; sonst auf 2026-12-15 setzen.
* `historisch` meint in `integrieren.py`/`saetze.norm_zu_nor` die ältere Fassung **derselben** Bestimmung. NOR12017905 war ein anderer
  Gegenstand (Widerrufsregel); die Notiz sagt es. Folge: ein Zitat `…NOR12017905` löst auf den heutigen Pflegeeltern-Eintrag auf, und
  AdoptionEnde steht als „Modul“ der geltenden Zeile, obwohl es die Regel bis 2013 zitiert. Wenn ein Feld `ersetzt_durch` oder
  `vormals` kommt, wäre es der richtige Platz; sonst reicht die Notiz.

### 12. [kann] „100 %“ bei 1 379 von 1 380

`tools/gesetze_seite.py:75-81` und `web/src/lib/zahlen.ts:21-26`.

ABGB (1 379 von 1 380) und StGB (455 von 456) stehen in der Tabelle und im Kopf der Seite mit „100 %“, in der Gliederung zeigen die
Zeilen mit 186 von 187 „99 %“. Wer nicht vollständig ist, sollte nie „100 %“ lesen. Vorschlag: bei `x < y` höchstens „99,9 %“ ausgeben
(und in beiden Implementierungen gleich, die Prozente stehen auch in der Karte).

### 13. [kann] Leerer Text-Hash zählt als erfasst; Überschrift aus dem RIS ist Müll

`stand/ABGB-10001622.json` (§ 1059, `sha256:e3b0c442…`, `ausser_kraft` 1979-09-30), VersG § 3 (ebenfalls leerer Hash),
`site/gesetze/ABGB.json:928` (Überschrift „c) nicht gesetzwidrig sein.“).

Der Hash des leeren Textes bedeutet, dass nichts gelesen werden konnte; die Zeile zählt aber in „x von y“ und zeigt den Ring. Und die
Überschriftenzelle zeigt als Überschrift den Rest von § 1058. Vorschlag: `erfasst_ist` den leeren Hash als „kein Hash“ behandeln
(passt zu Befund 2, Variante a oder b) und die Überschrift in `ABGB.json` leeren.

### 14. [kann] Doppelter Hinweistext bei aufgehobenen Bestimmungen

`tools/gesetze_seite.py:537-545`, `web/src/pages/gesetze/[kurz].astro` (Tabelle „Im Modell, aber nicht in der geltenden Fassung“).

AlVG § 26/§ 26a: Spalte „Hinweis“ zeigt erst die Notiz („außer Kraft seit 1.4.2025 …“, 140 Zeichen abgeschnitten) und darunter
„Fassung gilt bis 31. 3. 2025“. Das ist doppelt und mitten im Wort abgeschnitten. Vorschlag: den abgeschnittenen Notiztext bei
`ausser_kraft` weglassen oder an einer Satzgrenze kürzen.

## Stand nach dem Review-Fix (Commit 330789e4)

Alle 14 Befunde sind bearbeitet:

1. Test: gelöst. `test_aufgehobene_mit_hinweis_und_link` stellt § 184 in einer Arbeitskopie wie vor ef9e751a nach; dazu ein Test für Weg (1) von `nachfolger_zuordnen` auf Seitenebene und ein Test für den heutigen Zustand (kein „heute:“-Link).
2. Zählung: Variante (a). `ohne_normtext` mit Modul zählt als erfasst (UGB 373 von 774). Aufgehobene Zeilen zählen in der geltenden Fassung nicht mit, behalten aber den umrandeten Punkt. Legende, „Wie gezählt wird“ und `site/gesetze.md` sagen das.
3. Summen: gelöst. § 0 zählt in die erste Einheit, bei AlVG ist „Artikel I“ eine Einheit; ein Test prüft die Summe der obersten Ebene in allen 18 Gesetzen.
4. Testlücken: gelöst (kein „nf“ ohne Tag, Gegenrichtung, Vergleich der Statustabellen Python/Astro, Anlagen ohne Hash, `gilt_ab`, Fallziele aus `Faelle/`).
5. Linktext: `aria-label` an Fall- und Fragelinks.
6. Telefon: Name über die ganze Breite, darunter Zahl und Balken.
7. UGB § 115: Typ `g1min`, die Gliederung stimmt wieder; `gesetze_gliederung.py pruefen` warnt bei verrutschten Überschriften. Dasselbe Muster in ZPO, B-VG, StGB, EPG, UStG und VfGG bleibt eine Folgearbeit.
8. „erfasst, formalisiert“ als Text, Tooltip „mindestens eine Stelle formalisiert“.
9. `forced-colors`: Punkte unterscheiden sich in der Form.
10. Legende auf eine Zeile gekürzt; absolute Pfade unberührt.
11. `hash_stand` bleibt 2026-12-17, der Hash ist gegen die heutige Gesamtfassung bestätigt.
12. „100 %“ nur bei x = y, sonst höchstens 99,9 % (ABGB jetzt 1 378 von 1 380).
13. Leerer Hash gilt als kein Hash; Überschrift bei ABGB § 1059 geleert.
14. Hinweisspalte ohne doppelten Notiztext, Kürzung an einer Satzgrenze.

## Gate (17. 12. 2026)

Erster Lauf: alle Spalten 0 außer `src` und den Negativkontrollen, beide wegen Befund 1. Nach dem Review-Fix zweiter Lauf: alle 19 Spalten 0, Negativkontrollen grün.
