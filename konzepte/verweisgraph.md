# Verweisgraph: Wie hängen die Paragraphen zusammen? (Konzept)

> **Stand: 15. Dezember 2026.** Haralds Wunsch: eine Seite, die die Gesetze als Netzwerk zeigt, mit Vor- und Rückverweisen. Der erste
> Plan (gleicher Tag, vor dem Astro-Umstieg) sah einen großen Graphen mit WebGL-Bibliothek vor. Dieses Konzept ersetzt ihn: Es beruht auf
> **gemessenen Zahlen** aus dem Zwischenspeicher (Abschnitt 3) und schlägt eine **Fokusansicht ohne Graph-Bibliothek** vor. Umgesetzt ist
> nur Schritt V1a, das Werkzeug `tools/verweisgraph.py` mit Tests (Abschnitt 8). Offene Fragen an Harald stehen in Abschnitt 9, jeweils mit
> Vorschlag.

## 0. Kurzfassung

* **Knoten** sind Bestimmungen (Paragraph, Artikel), Schlüssel wie in AGENTS.md 3d: `10001622/p1295`. Absatz, Ziffer und litera sind
  zunächst nur **Angaben an der Kante** („verweist auf § 1295 Abs 2“), keine eigenen Knoten. Gesetze sind die zweite, gröbere Ebene.
* **Kanten** sind Verweise im Gesetzestext, aufgelöst in fünf Arten: `selbst` (Abs. 2 derselben Bestimmung), `intern` (dasselbe Gesetz),
  `extern` (anderes Gesetz, Name aufgelöst), `eu` (Unionsrecht) und `unbekannt` (anderes Gesetz, Name nicht aufgelöst). Jede Kante ist
  **sicher** oder **unsicher mit Grund** und trägt den Wortlaut des Verweises als Beleg. Lean-Kanten (Modul → Norm, Modul → Modul) kommen
  später als eigene Ebene.
* **Gemessen** über alle 615 Gesamtfassungen im Zwischenspeicher (341 Bund, 274 Land, 39 963 Bestimmungen, Fassung vom 13. 12. 2026):
  248 302 Verweise, davon 168 265 intern, 30 239 extern, 2 977 Unionsrecht, 6 781 nicht aufgelöst; **112 096 verschiedene
  Paragraphenpaare** mit sicherer Kante, 32 984 Paragraphen mit mindestens einer Kante. Ein Lauf dauert unter einer Minute, ohne RIS-Abfrage.
* **Nicht zu viel auf einmal:** Eine Nachbarschaft der Tiefe 1 hat im Median 4 Paragraphen (90 % höchstens 13), Tiefe 2 schon 67 (90 %
  höchstens 285), der stärkste Knoten (ASVG § 8) hat 166 direkte Nachbarn und 1 565 in Tiefe 2. Darum zeigt die Seite **immer eine Stelle
  im Fokus**: links wer sie zitiert, rechts worauf sie verweist, nach Gesetz gruppiert und ab einer Schwelle eingeklappt („+ 37 Stellen aus
  9 Gesetzen“). Tiefe 2 gibt es nur auf Klick, nie als ganzes Bild.
* **Daten:** Python rechnet die Kanten aus dem Zwischenspeicher. Weil CI keinen Zwischenspeicher hat, werden die Kanten auf
  Paragraphenebene **eingecheckt** (Vorschlag: `site/verweise/`, 130 087 Zeilen, rund 3,3 MB, gepackt 0,55 MB) und mit jedem Gesamtlauf
  erneuert, wie `site/umfang.json`. Der Bau macht daraus je Gesetz eine Datei mit Vor- **und** Rückverweisen, die die Seite erst lädt, wenn
  sie gebraucht wird (Median 11 KB, größte das ASVG).
* **Weg:** sieben kleine PRs (V1a bis V4), Abschnitt 8. V1a (dieser PR) ist das Werkzeug mit 20 Tests, ohne Seite und ohne neue Daten im Repo.

## 1. Wozu?

* **Lesende** sehen, welche Normen eine Bestimmung braucht und wer sie braucht, auch über Gesetzesgrenzen („ASVG § 4 wird von 110
  Paragraphen zitiert“), und springen von Norm zu Norm.
* **Das Projekt** sieht, welche Normen viele andere tragen. Die meistzitierten Paragraphen der Messung: ASVG §§ 8, 5, 4, 108, StGB §§ 61
  und 1, B-VG Art. 15a, ASVG § 292, AVG § 13. Für „Breite vor Tiefe“ ist das eine zusätzliche Rangliste.
* **Fehlerfunde:** Kanten, deren Ziel in der geltenden Fassung fehlt, sind Kandidaten für Verweise ins Leere (`tools/verweise.py`, Issue
  #911, Seite „Fehler“). Der Graph ersetzt diese Prüfung nicht, er macht die Kandidaten nur sichtbar; jeder Fund wird weiter von Hand und
  gegen das Übergangsrecht geprüft (AGENTS.md 3.4).

## 2. Knoten und Kanten

### 2.1 Knoten

| Ebene | Schlüssel | Quelle | Ab |
|---|---|---|---|
| Gesetz | Bund: Gesetzesnummer `10001622`; Land: `<Code>_<Nr>`, etwa `LrT_20000910` | Dateiname im Zwischenspeicher, `site/umfang.json` | V1a |
| Bestimmung | `10001622/p1295`, `…/art7`, `…/art1p23` (AGENTS.md 3d) | Gesamtfassung, `saetze.bez_pid` | V1a |
| Stelle (Absatz, Ziffer, litera) | nur als Angabe an der Kante: Quelle `p12/abs1/z2`, Ziel `p1295/abs2` | Gliederung des RIS | V1a (Angabe), V5 (Knoten) |
| Satz | `…/abs1/satz2` | `tools/saetze.py` | V5 |
| Lean-Modul | `AustrianLawLean.ABGB.Eigentum` | `import`-Zeilen, `stand.json` (`dateien`), `@key` | V3 |

* **Landesrecht braucht den Code des Landes**: Gesetzesnummern der Länder überschneiden sich (in `site/umfang.json` haben 2 216 Nummern
  mehrere Länder). Der Code ist derselbe wie im Dateinamen des Zwischenspeichers (`GF_LrT_…`).
* **Gleich bezeichnete Bestimmungen** (Übergangsrecht, etwa ABGB „Art. 10“ mehrmals): Die Gesamtfassung nennt keine Dokumentnummer je
  Block. V1a schreibt deshalb `art10~2` (zweites Vorkommen); V1c ordnet die Dokumentnummer über `site/gesetze/*.json` bzw. `stand.json` zu
  und schreibt den kanonischen Schlüssel `art10@NOR…`. Verweise **auf** eine mehrdeutige Bezeichnung bleiben unsicher.
* **Warum nicht Absätze als Knoten?** Der Graph würde etwa dreimal größer (Stellenebene 6,9 MB statt 3,3 MB), und die meisten Verweise
  nennen ohnehin einen Paragraphen. Die Angabe an der Kante genügt für die Liste („§ 1295 Abs 2“) und für einen späteren Zoom.

### 2.2 Kanten aus dem Gesetzestext

| Art | Beispiel | Zahl (sicher) |
|---|---|---|
| `selbst` | „nach Abs. 1“ in derselben Bestimmung | 40 040 (39 922) |
| `intern` | „gemäß § 5 Abs. 2“, „§ 8 dieses Bundesgesetzes“, „§ 7 ABGB“ im ABGB | 168 265 (155 356) |
| `extern` | „§ 1295 ABGB“, „§ 4 Abs. 4 des Allgemeinen Sozialversicherungsgesetzes“ | 30 239 (26 467) |
| `eu` | „Art. 6 der Verordnung (EU) 2016/679“, „DSGVO“ | 2 977 |
| `unbekannt` | „§ 1 ErwSchVG“ (Abkürzung nicht im Verzeichnis), „KO“, „HGB“ (alte Namen) | 6 781 |

`selbst` erscheint nicht im Graphen der Paragraphen (es wäre eine Schleife), wohl aber später in der Satz-Ebene.

### 2.3 Auflösung

Erkennen und Zerlegen übernimmt `tools/verweise.py` (seit #911 an tausenden Verweisen geschärft): „§ n Abs m Z k lit a“, „Art n“,
Aufzählungen („§§ 5 und 6 sowie 9“), Bereiche („§§ 14 bis 16“), Buchstabenparagraphen, relative Verweise („Abs. 2“, „Z 3“), „dieses
Bundesgesetzes“, Anmerkungen des RIS ausgeblendet. Neu in `tools/verweisgraph.py`:

1. **Ziel als Schlüssel.** Paragraphen und Artikel werden zu Kennungen; „§ 5“ in einem Gesetz, das nur „Art. 1 § 5“ kennt (AngG), wird
   zu `art1p5`, wenn es genau einen solchen gibt; in einem Artikelgesetz meint „§ 5“ zuerst den Paragraphen desselben Artikels.
2. **Bereiche** werden in der Reihenfolge des **Zielgesetzes** aufgelöst („§§ 2 bis 5“ → § 2, § 3, § 5, wenn es § 4 nicht gibt). Fehlt ein
   Ende oder ist der Bereich länger als 200 Bestimmungen, bleibt er eine unsichere Kante `p2-p5`.
3. **Relative Verweise** („Abs. 3“) gehören zur eigenen Bestimmung, außer sie hängen in einer Aufzählung an einem Paragraphen („§ 1 Abs. 1
   Z 2 und Abs. 3 KSchG“: Abs. 3 des KSchG).
4. **Andere Gesetze:** Der Text hinter dem Verweis wird nach dem **längsten** bekannten Namen abgesucht. Das Namensverzeichnis hat drei
   Quellen: die Abkürzung im Kopf jeder Gesamtfassung im Zwischenspeicher („ABGB“, „EStG 1988“, „K-BO 1996“), die Kurznamen in `stand.json`
   und die Titel aller 19 117 geltenden Gesetze in `site/umfang.json`. Beugung wird abgeschliffen („des Allgemeinen bürgerlichen
   Gesetzbuches“ = „Allgemeines bürgerliches Gesetzbuch“), Landestitel umgestellt („Raumordnungsgesetz 2022, Tiroler“), ein Kürzel nach
   Gedankenstrich wird zum Namen („… – TROG 2022“). „EStG“ findet „EStG 1988“, „Aktiengesetz 1965“ findet „Aktiengesetz“, beides nur, wenn
   eindeutig; „EStG 1972“ findet nicht „EStG 1988“.
5. **Mehrdeutige Namen:** zuerst das Gesetz desselben Landes (bei Bundesrecht des Bundes); sonst das Gesetz mit mindestens fünfmal so vielen
   Dokumenten wie jedes andere (EMRK vor ihren Zusatzprotokollen, die im RIS ebenfalls „EMRK“ heißen), dann aber **unsicher**. Sonst bleibt
   die Kante `unbekannt` („MSchG“: Markenschutz- und Mutterschutzgesetz).
6. **Unionsrecht** wird als `eu` mit Nummer gezählt („Verordnung 2016/679/art6“), nicht weiter aufgelöst (kein CELEX-Abgleich in diesem
   Konzept).
7. **Unsicher** ist eine Kante, wenn das Ziel in der geltenden Fassung fehlt, der Verweis mehrdeutig ist („Abs. 1 und 2 Z 3“), ein anderes
   Gesetz unmittelbar davor oder in der Einleitung einer Aufzählung steht („folgender Bestimmungen des AVG: § 18 …“), das Gesetz über
   fremde Wörter hinweg übernommen wurde („§ 1208 Z 3, 4 oder 5, der Kündigung der Gesellschaft nach § 339 Abs. 1 EO“: § 1208 ist ABGB, der
   Fund stammt aus der Messung), das Zielgesetz nicht im Zwischenspeicher liegt oder der Name nur über Größe gewählt wurde.

**Ergebnis der Messung:** Von 40 000 Verweisen auf andere Gesetze sind 83 % aufgelöst (extern und eu). Die häufigsten nicht aufgelösten
Namen: „KO“ (143, Konkursordnung, heute IO), „des Bundesgesetzes über die …“ (117, Langtitel, nicht im Verzeichnis), „HGB“ (101), „der
Durchführungsverordnung“ (98), „BPG“ (96), „UStG 1994“ (92, zwei Einträge in `stand.json`), „MSchG“ (84), „GTelG 2012“, „ElWOG 2010“.
Der größte Hebel sind die **Abkürzungen des RIS** für alle Gesetze (Frage 9.3). Alte Namen (KO, HGB) werden **nicht** auf heutige Gesetze
umgebogen: Das HGB ist nicht das UGB, Paragraphen haben sich verschoben; eine solche Kante wäre eine Rechtsbehauptung.

**Grenzen, die bleiben** (auf der Seite zu sagen): Generalverweise („nach den Bestimmungen dieses Abschnitts“, „sinngemäß“) und
Verweise ohne Paragraph („nach dem ABGB“) sind keine Kanten; Verweise auf frühere Fassungen („in der Fassung vor …“) zeigen auf die
geltende; ein vorhandenes Ziel kann inhaltlich das falsche sein (`tools/verweise.py`, Kopf).

### 2.4 Weitere Kantenarten (später)

| Art | Von → Nach | Quelle, Zahl heute | Ab |
|---|---|---|---|
| Modell zitiert Norm | Lean-Datei → Bestimmung | `stand.json` (`dateien`): 9 142 Paare, 1 726 Dateien; genauer `@key`: 1 238 Tags in 114 Dateien | V3 |
| Modell importiert Modell | Lean-Modul → Lean-Modul | `import`-Zeilen: 3 980 in 2 052 Dateien | V3 |
| Rechtsprechung | Rechtssatz → Bestimmung | `stand.json` (`judikatur`): 2 263 Einträge | später |

Die Lean-Kanten sind eine **eigene Ebene** mit eigenem Schalter, nie mit Textverweisen vermischt: „Das Gesetz verweist“ und „unser Modell
importiert“ sind verschiedene Aussagen.

## 3. Daten

### 3.1 Wo gerechnet wird

* `tools/verweisgraph.py` liest **nur den Zwischenspeicher** (`.ris-cache/GF_…`, eigener Checkout, Haupt-Checkout, `RIS_CACHE_DIRS`, wie
  `tools/saetze.py`). Er fragt das RIS nie ab. Fehlt ein Gesetz, holt es der Gesamtlauf von `tools/verweise.py --stand-alle` (eine Abfrage je
  Gesetz, mit Pause). Ein Lauf über alle 615 Gesetze dauert 35 bis 50 Sekunden.
* **CI hat keinen Zwischenspeicher**, und 615 Abfragen je Bau wären gegen die Regel „sparsam“. Deshalb werden die Kanten
  **eingecheckt** (Frage 9.1), wie `site/umfang.json` und `site/gesetze/*.json`, und mit jedem Gesamtlauf erneuert.

### 3.2 Was eingecheckt wird (Vorschlag, V1c)

`site/verweise/<Gesetz>.json`, je Gesetz eine Datei, Kanten auf **Paragraphenebene** zusammengefasst, je Zeile
`[von, nach-Gesetz, nach, Art, sicher, Anzahl, genauer, Beleg]` (Spaltenform, keine Objekte). Belege werden auf den ersten Wortlaut je Paar
gekürzt (der volle Text steht im RIS, die Seite verlinkt ihn). Gemessen ohne Beleg: 130 087 Zeilen, 3,3 MB, gepackt 0,55 MB; größte
Datei ASVG (177 KB), dann GehG und BWG. Mit Beleg und Angabe der Stelle rechnerisch etwa das Doppelte. Kopf jeder Datei: `format`, Gesetz,
Fassung (Datum der Gesamtfassung), Quelle (RIS, CC BY 4.0), Liste der nicht aufgelösten Namen mit Zahl.

### 3.3 Was der Bau daraus macht (V2a)

Python (`site/build.py --daten`, heute schon der Weg für alle Daten der Seite) schreibt nach `web/.daten/verweise/`:

| Datei | Inhalt | Größe (geschätzt) | Geladen |
|---|---|---|---|
| `index.json` | je Gesetz: Kennung, Kurzname, Titel, Kreis, Zahl der Paragraphen mit Kanten, Zahl ein/aus | 615 Einträge, rund 60 KB | beim ersten Fokus auf die Suche der Seite |
| `<Gesetz>.json` | je Paragraph des Gesetzes die **ausgehenden und eingehenden** Kanten (die eingehenden aus allen anderen Dateien umgedreht), Zählungen, Belege | Median rund 20 KB, ASVG etwa 400 KB (gepackt etwa 60 KB) | wenn ein Paragraph dieses Gesetzes im Fokus ist |
| `gesetze.json` | Kanten zwischen Gesetzen (4 167 Paare, 542 Gesetze), Gewicht = Zahl der Paragraphenpaare | rund 100 KB | nur auf der Übersicht der Gesetze (V4) |

Astro legt die Dateien als statische Dateien unter `verweise/` ab (Muster: Umfangskarte, `umfang-karte.json`), prüft sie mit einem
Zod-Schema und lädt sie mit `fetch` erst bei Bedarf. **Tiefe 2** braucht die Dateien der Nachbargesetze; die Seite lädt sie einzeln beim
Aufklappen (typisch ein bis fünf Dateien). Eine Datei je Paragraph wäre feiner, aber es wären über 30 000 Dateien; je Gesetz ist der
bessere Schnitt.

## 4. Darstellung

### 4.1 Grundsatz: immer eine Stelle im Fokus

Der ganze Graph (33 000 Knoten, 112 000 Paragraphenpaare) ist als Bild nicht lesbar und wird nicht gezeigt. Die Seite `verweise.html` hat zwei
Ansichten:

1. **Fokus** (Hauptansicht). Eine Bestimmung in der Mitte, **links „wird zitiert von“** (eingehend), **rechts „verweist auf“** (ausgehend).
   Jede Seite ist nach Gesetz gruppiert, das eigene Gesetz zuerst, dann nach Zahl. Eine Gruppe mit mehr als acht Einträgen ist eingeklappt:
   „ASVG: 37 Stellen“ mit Aufklappen. Über allem die Zählung: „wird von 110 Paragraphen aus 14 Gesetzen zitiert, verweist auf 6 Stellen
   in 2 Gesetzen“. Ein Klick auf einen Nachbarn macht ihn zum neuen Fokus (Browserverlauf: Zurück geht zurück). „Nachbarn zeigen“ an einem
   Eintrag klappt dessen Nachbarn in Tiefe 2 darunter auf, nur für diesen einen Eintrag.
2. **Gesetze** (V4). Ein Knoten je Gesetz, Kanten nach Zahl der Paragraphenpaare, mit Schwelle (Vorgabe: die 60 meistverbundenen Gesetze,
   Kanten ab 5 Paaren); Klick auf ein Gesetz zeigt dessen stärkste Nachbarn als Liste.

### 4.2 Zeichnung ohne Bibliothek

Die Fokusansicht ist eine **Liste mit Linien**, kein Kraftlayout: drei Spalten in HTML (Listen, ohne JavaScript lesbar, Screenreader
lesen sie in der richtigen Reihenfolge), dazu ein SVG, das die Linien von der Mitte zu den sichtbaren Einträgen zieht. Das sind wenige
Dutzend Zeilen TypeScript. Für die Gesetzesübersicht genügt ein festes, im Bau gerechnetes Layout (Python, Kreis nach Gruppen) mit SVG.
**Keine Graph-Bibliothek** im ersten Durchgang (Frage 9.4). Abwägung:

| Möglichkeit | Für | Gegen |
|---|---|---|
| eigenes HTML + SVG (Vorschlag) | keine Abhängigkeit, wenige KB, zugänglich, Dunkelmodus über CSS-Variablen | kein freies Herumziehen, kein Kraftlayout |
| Cytoscape.js | ausgereift, Layouts | mehrere hundert KB, Canvas (Text für Screenreader extra), neue Lieferkette |
| Sigma.js + graphology | große Graphen flüssig | WebGL, mehrere Pakete; die Messung zeigt, dass wir keine großen Graphen zeichnen wollen |
| Graphviz im Bau | schon im Projekt | statische Bilder für 33 000 Fokusansichten wären zu viel |

### 4.3 Kantenart, Unsicherheit, Farben

* Kantenart als **Text und Linienform**, nicht nur Farbe: intern durchgezogen, extern mit Pfeilkopf und Gesetzesname, `eu` und `unbekannt`
  als graue Einträge ohne Link ins Modell. Filter als Schalter über den Listen: „nur andere Gesetze“, „unsichere zeigen“ (Vorgabe aus),
  „nur erfasste“ (Paragraphen mit Lean-Modell).
* **Unsicher** heißt gestrichelt und mit Grund im Titel („Ziel fehlt in der geltenden Fassung“). Nicht in Ocker: Ocker heißt „offen“ im Sinn
  einer Wertung (AGENTS.md 3c), Grün, Rot und Ocker bleiben tabu. Farben nur über Variablen in `style.css` mit `light-dark()`; der Graph
  braucht nur Text, Tintenblau (Akzent, Fokus) und Grau.
* **Erfasst** (Paragraph steht mit Hash in `stand.json` und hat ein Lean-Modul) wird mit einem Zeichen und dem Wort markiert, wie auf den
  Gesetzesseiten.

### 4.4 Springen und Verlinken

* **Adresse:** `verweise.html#10001622/p1295` (der Schlüssel aus AGENTS.md 3d, Landesrecht `#LrT_20000910/p5`). Die Seite ist statisch;
  der Teil nach `#` wählt den Fokus. Ohne `#`: Suchfeld und eine kurze Liste von Einstiegen (meistzitierte Paragraphen, die Gesetze mit
  eigener Seite).
* **Suche:** „ABGB 1295“, „§ 1295 ABGB“, „asvg 4“ über `index.json` (Kurznamen und Titel) und die Paragraphen der geladenen Datei.
* **Gesetzesseiten** (`gesetze/<kurz>/<einheit>.html`, heute acht Gesetze): Jede Zeile eines Paragraphen bekommt einen Anker (`id="p1295"`)
  und eine Spalte „Verweise“ mit zwei Zahlen (ein/aus), die auf `verweise.html#…` zeigt. Die Fokusansicht verlinkt zurück auf die Zeile der
  Gesetzesseite, wenn es sie gibt, sonst ins RIS (Dokumentnummer aus `stand.json` oder Suche nach Gesetz und Paragraph).
* **API:** Für erfasste Paragraphen nennt die Fokusansicht die Lean-Module (aus `stand.json`, Komponente `Module.astro`, Link in die
  API-Dokumentation). Umgekehrt bekommt die API-Dokumentation (doc-gen4) keinen Eingriff; die Modultabellen unter `inhalt/` können später
  eine Spalte „Verweise“ bekommen.
* **Ohne JavaScript:** Die Seite erklärt, was der Graph zeigt, und listet die Einstiege; die Zahlen auf den Gesetzesseiten stehen im HTML.
  Eine statische Fassung je Paragraph (33 000 Seiten) bauen wir nicht.

### 4.5 Text auf der Seite

Liste vor Text (AGENTS.md 3c): oben Suche und Fokus, darunter „Was der Graph zeigt“: Verweise im geltenden Text (Fassung vom …), erkannt
von einem Werkzeug, mit den Grenzen aus Abschnitt 2.3 und dem Anteil unsicherer und nicht aufgelöster Verweise als Zahl. Hinweis
„Darstellung von Textverweisen, keine Rechtsauskunft“.

## 5. Prüfung

* **Tests mit Fixtures** (`verify/test_verweisgraph.py`, V1a, 20 Tests, ohne Netz, in CI): Beugung und Längster-Treffer der Namen, Jahreszahlen,
  Land vor Bund, mehrdeutige Namen und Größenregel, Unionsrecht, interne Ziele mit genauer Stelle, relative Verweise, Bereiche in der
  Reihenfolge des Gesetzes, fehlendes Ziel, unbekannter Name, Gesetz über fremde Lücke, „dieses Bundesgesetzes“, Artikelgesetz, Zielgesetz
  außerhalb des Zwischenspeichers. Die vorhandenen 74 Tests von `tools/verweise.py` sichern das Erkennen.
* **Stichprobe gegen den Text** (V1b): 100 zufällige sichere Kanten und 50 unsichere (fester Zufallswert, über alle Arten), von Hand am
  RIS-Text beurteilt, als `verify/verweisgraph_stichprobe.tsv` mit Urteil (richtig, falsches Ziel, falsches Gesetz, kein Verweis)
  eingecheckt. Ziel: unter 2 % falsche sichere Kanten. Jede falsche Kante wird ein Test mit Fixture. Bei der Messung fiel ein falsch
  zugeordnetes Gesetz auf (ABGB § 1214, oben), das V1a schon als unsicher führt; eine grobe Durchsicht von 50 zufälligen sicheren Kanten fand
  keinen weiteren Fehler. Das ersetzt die Stichprobe nicht.
* **Gate** (V1c): eine Spalte für die eingecheckten Daten, offline und schnell: Format und Schema, jede sichere Kante zeigt auf einen
  vorhandenen Knoten (Ziel in der Reihenfolge des Zielgesetzes), keine Kante ohne Beleg, Anteil der aufgelösten Namen nicht unter dem
  eingecheckten Wert (Hinweis, kein Fehler: eine neue Fassung kann ihn ändern). Liegt der Zwischenspeicher vor, rechnet die Spalte die acht
  Gesetze mit eigener Seite neu und vergleicht (rund 3 Sekunden).
* **Seite** (V2b): Test über `web/dist`, dass jede Adresse `verweise.html#…` aus den Gesetzesseiten in `index.json` vorkommt;
  Größenwächter wie für alle Seiten.

## 6. Risiken

* **Falsche Kanten wiegen schwerer als fehlende.** Darum: unsicher statt raten, Grund an jeder Kante, Stichprobe mit Schwelle, alte
  Gesetzesnamen nicht umbiegen.
* **Hubs:** ASVG § 8 hat 166 direkte Nachbarn. Eingeklappte Gruppen und Zählung halten das lesbar; eine Liste mit 166 Zeilen ist lang,
  aber nicht unübersichtlich, wenn sie nach Gesetz gruppiert ist.
* **Daten im Repo:** 3 bis 7 MB, bei jedem Gesamtlauf neu (Diff je geänderter Fassung klein, weil je Gesetz eine Datei und feste
  Reihenfolge).
* **Veralten:** Der Graph trägt das Datum der Gesamtfassungen; die Seite nennt es. Gesetze mit älterer Fassung im Zwischenspeicher werden
  im Index markiert.

## 7. Verbindungen

* **Astro-Umstieg** ([astro-umstieg.md](astro-umstieg.md)): Datenfluss Python → `web/.daten` → Astro, Nachladen wie bei der Umfangskarte,
  Zod-Schema mit `format`.
* **Stellenschlüssel und Satzabdeckung** (AGENTS.md 3d): dieselben Schlüssel; V5 (Satz-Ebene) setzt auf `tools/saetze.py` auf.
* **Verweisprüfung** (`tools/verweise.py`, `Grundlagen.Verweispruefung`, Seite „Fehler“): gemeinsames Erkennen; die Befunde dort bleiben
  die Quelle für Fehlerfunde.
* **Umfangskarte:** dieselben Gesetzeskennungen; ein Klick auf ein Gesetz in der Karte kann später auf die Übersicht der Verweise führen.
* **Offenes Recht:** gleiches Schlüsselschema; deren Verweisdaten wurden nicht geprüft und sind nicht Teil dieses Konzepts.

## 8. Schritte (je ein PR)

| Schritt | Inhalt | Braucht Entscheidung |
|---|---|---|
| **V1a** (dieser PR) | `tools/verweisgraph.py` (Kanten eines Gesetzes aus dem Zwischenspeicher, Namensverzeichnis, `--bericht`, `--aus`), `verify/test_verweisgraph.py` (auch in `lean.yml`), dieses Konzept | nein |
| V1b | Stichprobe 150 Kanten von Hand, Fehler als Tests; Schlüssel `@NOR…` für gleich bezeichnete Bestimmungen | nein |
| V1c | Daten nach `site/verweise/` einchecken, Gate-Spalte, Erneuerung im Ablauf des Gesamtlaufs (AGENTS.md 3d) | 9.1, 9.2 |
| V2a | Python → `web/.daten/verweise/` (Index, je Gesetz mit Rückverweisen), Zod-Schema | 9.1 |
| V2b | Seite `verweise.html`: Fokusansicht, Suche, Adresse, Filter, Text; Menüeintrag | 9.4, 9.5, 9.6 |
| V2c | Gesetzesseiten: Anker je Paragraph, Spalte „Verweise“ | nein (nach V2b) |
| V3 | Lean-Ebene: Modul → Norm (`stand.json`, `@key`), Modul → Modul (Importe), Schalter | nein |
| V4 | Übersicht der Gesetze | nein |
| später | Satz-Ebene, Rechtsprechung, Abkürzungen des RIS (9.3), Export als offene Daten | 9.3 |

Aufwand grob: V1b bis V2a zwei Tage, V2b zwei Tage, Rest je ein halber bis ein Tag.

## 9. Fragen an Harald (mit Vorschlag)

1. **Daten einchecken?** Die Kanten (Paragraphenebene, 3 bis 7 MB in 615 Dateien) unter `site/verweise/` ins Repo, erneuert mit jedem
   Gesamtlauf. *Vorschlag: ja.* Die Alternative (Zwischenspeicher in CI, 615 Abfragen je Bau) widerspricht der Sparsamkeit beim RIS.
2. **Welche Gesetze?** Alle 615 im Zwischenspeicher (Bund und Land, also alle, aus denen `stand.json` etwas führt) als Quelle; Ziele in
   anderen Gesetzen als graue Einträge. *Vorschlag: alle 615, Landesrecht von Anfang an* (es kostet nichts extra, die Länder verweisen viel
   auf ihre eigenen Gesetze und auf Bundesrecht).
3. **Abkürzungen aller Gesetze:** `tools/ris_umfang.py` speichert heute nur Kurztitel; die RIS-Antwort enthält auch die Abkürzung.
   *Vorschlag:* beim nächsten regulären Lauf von `ris_umfang.py zaehlen` (ohnehin rund 2 700 Abfragen) das Feld mitnehmen; keine eigene
   Abfragewelle. Das löst den größten Teil der 6 781 unbekannten Verweise (BPG, GTelG 2012, ElWOG 2010 …).
4. **Bibliothek:** *Vorschlag: keine;* Fokusansicht und Gesetzesübersicht selbst in HTML und SVG. Eine Bibliothek erst, wenn eine Ansicht
   sie wirklich braucht, dann mit eigener Abwägung im PR.
5. **Unsichere Kanten:** *Vorschlag:* in der Liste zeigen (gestrichelt, mit Grund, Schalter „unsichere zeigen“, Vorgabe aus), aber nicht in
   die Zählung „von N Stellen aus M Gesetzen“ nehmen; ihre Zahl steht getrennt daneben.
6. **Name und Ort:** *Vorschlag:* Seite „Verweise“ unter `verweise.html`, im Menü in der Gruppe der Gesetze (`MENUE`, AGENTS.md 3c).

*Inoffiziell, keine Rechtsauskunft.*
