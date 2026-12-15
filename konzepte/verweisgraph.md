# Verweisgraph: Wie hängen die Paragraphen zusammen? (Konzept)

> **Stand: 15. Dezember 2026.** Haralds Wunsch: eine Seite, die die Gesetze als Netzwerk zeigt, mit Vor- und Rückverweisen. Der erste
> Plan (gleicher Tag, vor dem Astro-Umstieg) sah einen großen Graphen mit WebGL-Bibliothek vor. Dieses Konzept ersetzt ihn: Es beruht auf
> **gemessenen Zahlen** aus dem Zwischenspeicher (Abschnitt 3). Nach Haralds Antworten (Abschnitt 9, alle sechs Fragen beantwortet)
> zeigt die Seite einen **wachsenden Ausschnitt** des Graphen: Klick klappt einen Paragraphen auf, die offenen stehen als Pills über dem
> Graphen, über fünf offenen schließt der älteste (Abschnitt 4). Gezeichnet wird mit `d3-force` als npm-Paket, gebündelt und von der
> eigenen Seite ausgeliefert, nie vom CDN; das kommt als eigener Schritt V2d, die erste Seite (V2b) startet mit Pills und Listen.
> Umgesetzt ist nur Schritt V1a, das Werkzeug `tools/verweisgraph.py` mit Tests (Abschnitt 8).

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
  höchstens 285); ASVG § 8 hat 166 direkte Nachbarn und 1 565 in Tiefe 2, Übergangsbestimmungen wie ABGB § 1503 bis 435 (ein- und
  ausgehend zusammen). Darum zeigt die Seite nie das ganze Bild, sondern einen **Ausschnitt, der auf Klick wächst**: Jeder geöffnete Paragraph bringt seine Nachbarn mit,
  höchstens **fünf** sind offen (Pills mit × in einer Zeile über dem Graphen, der älteste fällt), und ein Paragraph mit mehr als 25
  Nachbarn zeigt sie nach Gesetz gebündelt („ASVG: 37“), alle erst auf Klick. Mit fünf offenen sind im Median 27 Knoten zu sehen, in 90 %
  höchstens 47 (Abschnitt 4.2). Daneben stehen für den zuletzt geöffneten die Listen „wird zitiert von“ und „verweist auf“ als Text.
* **Daten:** Python rechnet die Kanten aus dem Zwischenspeicher. Weil CI keinen Zwischenspeicher hat, werden die Kanten auf
  Paragraphenebene **eingecheckt** (entschieden: `site/verweise/`, 130 087 Zeilen, rund 3,3 MB, gepackt 0,55 MB) und mit jedem Gesamtlauf
  erneuert, wie `site/umfang.json`. Der Bau macht daraus je Gesetz eine Datei mit Vor- **und** Rückverweisen, die die Seite erst lädt, wenn
  sie gebraucht wird (Median 11 KB, größte das ASVG).
* **Weg:** neun kleine PRs (V1a bis V4), Abschnitt 8. V1a (dieser PR) ist das Werkzeug mit 20 Tests, ohne Seite und ohne neue Daten im Repo.
  Die Zeichnung des Graphen (V2d, mit `d3-force`) ist ein eigener späterer Schritt und blockiert die Daten und die erste Seite nicht.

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
  **eingecheckt** (Frage 9.1, von Harald so entschieden), wie `site/umfang.json` und `site/gesetze/*.json`, und mit jedem Gesamtlauf erneuert.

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
| `<Gesetz>.json` | je Paragraph des Gesetzes die **ausgehenden und eingehenden** Kanten (die eingehenden aus allen anderen Dateien umgedreht), Zählungen, Belege | Median rund 20 KB, ASVG etwa 400 KB (gepackt etwa 60 KB) | wenn ein Paragraph dieses Gesetzes geöffnet wird |
| `gesetze.json` | Kanten zwischen Gesetzen (4 167 Paare, 542 Gesetze), Gewicht = Zahl der Paragraphenpaare | rund 100 KB | nur auf der Übersicht der Gesetze (V4) |

Astro legt die Dateien als statische Dateien unter `verweise/` ab (Muster: Umfangskarte, `umfang-karte.json`), prüft sie mit einem
Zod-Schema und lädt sie mit `fetch` erst bei Bedarf. **Aufklappen** braucht die Datei des Gesetzes, zu dem der geöffnete Paragraph
gehört (sie enthält seine Vor- und Rückverweise); bei fünf offenen Paragraphen sind das höchstens fünf Dateien, meist weniger, weil
Nachbarn oft im selben Gesetz stehen. Für die Beschriftung der Nachbarn genügt `index.json` (Kurzname) und der Schlüssel. Eine Datei je
Paragraph wäre feiner, aber es wären über 30 000 Dateien; je Gesetz ist der bessere Schnitt.

**Datenformat und Aufklappen:** Der wachsende Ausschnitt braucht kein anderes Format. Die Kanten des V1a-Werkzeugs (`von`, `nach`,
`ziel`, `art`, `sicher`, `grund`, `beleg`) und die Dateien je Gesetz mit Rückverweisen (V2a) reichen: Ein Klick lädt eine Datei, die
Seite fügt die Kanten des Paragraphen in eine Karte `Schlüssel → Nachbarn` ein. Einzige Ergänzung in V2a: je Paragraph die **Zahl** der
Nachbarn, damit ein Knoten schon vor dem Öffnen zeigen kann, wie viel an ihm hängt (Ringgröße, Titel „33 Verweise“). Werkzeug und Tests
von V1a ändern sich dafür nicht.

## 4. Darstellung

### 4.1 Grundsatz: ein Ausschnitt, der auf Klick wächst

Der ganze Graph (33 000 Knoten, 112 000 Paragraphenpaare) ist als Bild nicht lesbar und wird nicht gezeigt. Haralds Vorbild ist die
Netzwerkansicht eines anderen eigenen Projekts (Bilanzanalysator): man öffnet einige Knoten, der älteste geöffnete verschwindet, und eine
Zeile mit Pills über dem Graphen zeigt genau, welche Knoten offen sind. Die Seite `verweise.html` hat zwei Ansichten:

1. **Ausschnitt** (Hauptansicht), von oben nach unten:
   * **Pills-Zeile** (wie eine Brotkrumen-Zeile): je offenem Paragraphen eine Pill „§ 1295 ABGB ×“, in der Reihenfolge des Öffnens, der
     älteste links. Klick auf die Pill macht den Paragraphen zum **aktuellen** (seine Listen erscheinen, er ist im Graphen hervorgehoben),
     × schließt ihn. Daneben „alle schließen“ und das Suchfeld, über das ein Paragraph geöffnet wird.
   * **Graph:** die offenen Paragraphen und ihre Nachbarn. Klick auf einen Nachbarn **öffnet** ihn: seine Nachbarn kommen dazu, er bekommt
     eine Pill und wird aktuell. Klick auf einen schon offenen macht ihn nur aktuell (keine Doppelten, er bleibt an seiner Stelle). Über der
     **Höchstzahl von fünf** offenen schließt der älteste; seine Nachbarn verschwinden, soweit sie nicht Nachbarn eines anderen offenen
     sind. Wird der aktuelle geschlossen, rückt die Pill links davon nach (sonst die rechts davon).
   * **Listen** neben dem Graphen (auf schmalen Bildschirmen darunter), für den aktuellen Paragraphen: „wird zitiert von“ (eingehend) und
     „verweist auf“ (ausgehend), nach Gesetz gruppiert, das eigene Gesetz zuerst, dann nach Zahl; eine Gruppe mit mehr als acht Einträgen
     ist eingeklappt („ASVG: 37 Stellen“). Über den Listen die Zählung: „wird von 110 Paragraphen aus 14 Gesetzen zitiert, verweist auf 6
     Stellen in 2 Gesetzen“. Jeder Eintrag ist ein Link, der den Paragraphen öffnet. Die Listen sind die **zugängliche Textfassung** des
     Graphen: alles, was der Graph zeigt, steht auch hier, in Lesereihenfolge und ohne Maus erreichbar.
2. **Gesetze** (V4). Ein Knoten je Gesetz, Kanten nach Zahl der Paragraphenpaare, mit Schwelle (Vorgabe: die 60 meistverbundenen Gesetze,
   Kanten ab 5 Paaren); Klick auf ein Gesetz zeigt dessen stärkste Nachbarn als Liste und öffnet auf Wunsch seine meistzitierten Paragraphen
   im Ausschnitt.

**Deckel für große Knoten:** Hat ein Paragraph mehr als **25** Nachbarn (3,2 % aller Paragraphen mit Kanten, darunter ASVG § 8 mit 166
und Übergangsbestimmungen wie ABGB § 1503 mit 435, ein- und ausgehend zusammen), zeigt der Graph statt der einzelnen Nachbarn **einen
Bündelknoten je Gesetz** („ASVG: 37“, Größe nach Zahl). Klick auf einen Bündelknoten löst nur dieses Gesetz auf; „alle anzeigen“ an der
Pill löst alle auf. Die Listen zeigen immer alle (eingeklappt nach Gesetz). Das entspricht dem Deckel mit „alle anzeigen“ im Vorbild.

### 4.2 Wie viel auf einmal: Messung und Höchstzahl

Gemessen am ungerichteten Graphen der sicheren Kanten zwischen Paragraphen (`intern` und `extern`, 32 988 Knoten): Nachbarn je Paragraph
im Median 4, 90 % höchstens 14, 99 % höchstens 47, größter 435. Simuliert wurden 3 000 Wege (fester Zufallswert): Start bei einem zufälligen
Paragraphen, dann jeweils ein zufälliger sichtbarer Nachbar geöffnet, Deckel 25 mit Bündelung je Gesetz. Sichtbare Knoten:

| offen | Median | 90 % höchstens | größter Wert |
|---|---|---|---|
| 1 | 5 | 13 | 59 |
| 2 | 10 | 24 | 70 |
| 3 | 17 | 32 | 71 |
| 4 | 22 | 40 | 81 |
| **5** | **27** | **47** | **90** |
| 6 | 32 | 56 | 98 |
| 7 | 37 | 62 | 104 |
| 8 | 42 | 69 | 113 |

**Vorschlag: höchstens fünf offene Paragraphen.** Ein Kräftebild mit Beschriftung bleibt bis etwa 50 Knoten lesbar; mit fünf offenen
liegen 90 % der Wege darunter, mit sieben (der Wert im Vorbild, das kleinere Nachbarschaften hat) nicht mehr. Ohne Deckel wären es schon
bei einem offenen Paragraphen bis 435 Knoten. Höchstzahl und Deckel stehen als Konstanten an einer Stelle (`HOECHSTZAHL_OFFEN = 5`,
`DECKEL_NACHBARN = 25`) und werden nach den ersten Rückmeldungen nachgestellt.

### 4.3 Zeichnung: Bibliothek gebündelt, nie vom CDN

Projektregel (AGENTS.md 3c): **nichts von fremden Servern.** Das Vorbild lädt Plotly und d3 vom CDN; das geht hier nicht. Eine Bibliothek
kommt als **npm-Abhängigkeit in `web/`** (`package.json`, Lockdatei), Vite bündelt sie nach `_astro/`, und der Browser lädt sie von unserer
eigenen Seite. Am Datenschutzabschnitt des Impressums ändert das nichts (keine Anfrage an Dritte); der PR prüft das ausdrücklich.

| | `d3-force` (Vorschlag) | Plotly (`plotly.js-dist-min`) | Cytoscape.js |
|---|---|---|---|
| Was es ist | nur das Kräftelayout; zeichnen tun wir selbst (SVG) | Diagramm-Bibliothek, Graph als Streudiagramm | fertige Graph-Bibliothek (Layout, Zeichnen, Interaktion) |
| Größe (minifiziert / gzip) | rund 17 KB / 7 KB mit `d3-quadtree`, `d3-dispatch`, `d3-timer` | 4,8 MB / 1,5 MB | 444 KB / 139 KB |
| Lizenz | ISC | MIT | MIT |
| Hell/Dunkel mit `light-dark()` | direkt: SVG-Elemente tragen Klassen, `stroke`/`fill` über `var(--…)` aus `style.css`, Umschalten ohne JavaScript | Farben als Werte im JavaScript; CSS-Variablen müssen ausgelesen und bei jedem Wechsel neu gezeichnet werden | Stylesheet im JavaScript, zeichnet auf Canvas; dasselbe Auslesen und Neuzeichnen |
| Tastatur, Screenreader | Knoten sind `<a href="#…">` im SVG mit `<title>`, mit Tab erreichbar, Enter öffnet; Lesereihenfolge wie die Listen | Canvas/SVG ohne fokussierbare Knoten | Canvas ohne fokussierbare Knoten; Textfassung extra |
| Wartung | Teil von d3, stabil seit Jahren, Version 3.0.x (zuletzt November 2026), keine weiteren Abhängigkeiten | aktiv, aber groß und mit vielen Teilen, die wir nicht brauchen | aktiv (3.35, Dezember 2026) |
| Passt zu | wenigen Dutzend Knoten, die wir selbst gestalten | Diagrammen; im Vorbild schon vorhanden | großen, frei bearbeiteten Graphen |

**Vorschlag: `d3-force`.** Es ist dasselbe Kräftelayout wie im Vorbild, rund 7 KB gepackt statt 139 KB oder 1,5 MB, und weil wir selbst
in SVG zeichnen, greifen die Farbvariablen mit `light-dark()`, der Fokusrahmen und die Tastaturbedienung der Seite ohne Zusatzarbeit.
Was eine fertige Bibliothek mehr kann (Ziehen, Zoomen, große Graphen), brauchen wir bei höchstens rund 50 Knoten nicht. Sigma.js (WebGL)
und Graphviz im Bau scheiden aus wie im ersten Konzept: große Graphen wollen wir nicht zeichnen, und statische Bilder passen nicht zu
einem Ausschnitt, der wächst.

**Wie gezeichnet wird** (Muster aus dem Vorbild, `graph.ts`):

* **Ruhiges Bild:** Simulation mit festem Zufallswert und fester Zahl von Schritten, ohne Timer und ohne Animation (auch für
  `prefers-reduced-motion`); derselbe Ausschnitt gibt dasselbe Bild. Knoten, die schon zu sehen waren, starten an ihrer letzten Position,
  der aktuelle ist in der Mitte fixiert. So springt beim Aufklappen nichts herum.
* **Form statt nur Farbe:** offene Paragraphen groß mit Rahmen, der aktuelle mit Tintenblau (Akzent), Nachbarn klein in Text-Grau,
  Bündelknoten als Kreis mit Zahl; Kanten wie in 4.4. Beschriftung „§ 1295 ABGB“ an offenen und aktuellen immer, an Nachbarn ab einer
  Größe des Bildes oder beim Darüberfahren und Fokus.
* **Ohne JavaScript** gibt es keinen Graphen; die Seite erklärt das und zeigt die Einstiege (4.5).

Die Gesetzesübersicht (V4) nutzt dasselbe Layout, gerechnet im Browser oder fest im Bau; das entscheidet V4.

### 4.4 Kantenart, Unsicherheit, Farben

* Kantenart als **Text und Linienform**, nicht nur Farbe: intern durchgezogen, extern mit Pfeilkopf und Gesetzesname, `eu` und `unbekannt`
  als graue Einträge ohne Link ins Modell. Im Graphen zeigt die Linie die Richtung mit Pfeilkopf. Filter als Schalter über Graph und Listen: „nur andere Gesetze“, „unsichere zeigen“ (Vorgabe aus),
  „nur erfasste“ (Paragraphen mit Lean-Modell).
* **Unsicher** heißt gestrichelt und mit Grund im Titel („Ziel fehlt in der geltenden Fassung“). Nicht in Ocker: Ocker heißt „offen“ im Sinn
  einer Wertung (AGENTS.md 3c), Grün, Rot und Ocker bleiben tabu. Farben nur über Variablen in `style.css` mit `light-dark()`; der Graph
  braucht nur Text, Tintenblau (Akzent, aktueller Paragraph) und Grau. Im SVG tragen Knoten und Linien Klassen, die Farben kommen
  aus diesen Variablen; der Wechsel zwischen hell und dunkel braucht kein JavaScript.
* **Erfasst** (Paragraph steht mit Hash in `stand.json` und hat ein Lean-Modul) wird mit einem Zeichen und dem Wort markiert, wie auf den
  Gesetzesseiten.

### 4.5 Springen und Verlinken

* **Adresse mit dem ganzen Zustand,** damit ein Link genau denselben Ausschnitt zeigt: `verweise.html#10001622/p1295` öffnet einen
  Paragraphen (der Schlüssel aus AGENTS.md 3d, Landesrecht `#LrT_20000910/p5`); mehrere offene stehen mit Komma in der Reihenfolge des
  Öffnens, der älteste zuerst: `#10001622/p1295,10001622/p1311,10008147/p8`. Der aktuelle ist der letzte; ist es ein anderer, folgt
  `;hier=10001622/p1311`. Ein `+` am Schlüssel heißt „alle anzeigen“ (Deckel aufgehoben), Filter folgen als `;extern`, `;unsicher`. Komma,
  Schrägstrich und Semikolon bleiben im Teil nach `#` lesbar (kein `%2C`). Beim Lesen fallen Doppelte weg und über fünf bleiben die
  letzten fünf (wie `navigiere`/`entferne` im Vorbild). Jedes Öffnen und Schließen ist ein Eintrag im Browserverlauf, Zurück stellt den
  vorigen Ausschnitt her. Der Teil nach `#` geht nie an den Server; die Seite bleibt statisch. Ohne `#`: Suchfeld und eine kurze Liste von
  Einstiegen (meistzitierte Paragraphen, die Gesetze mit eigener Seite).
* **Suche:** „ABGB 1295“, „§ 1295 ABGB“, „asvg 4“ über `index.json` (Kurznamen und Titel) und die Paragraphen der geladenen Datei.
* **Gesetzesseiten** (`gesetze/<kurz>/<einheit>.html`, heute acht Gesetze): Jede Zeile eines Paragraphen bekommt einen Anker (`id="p1295"`)
  und eine Spalte „Verweise“ mit zwei Zahlen (ein/aus), die auf `verweise.html#…` zeigt. Die Liste des aktuellen Paragraphen verlinkt zurück auf die Zeile der
  Gesetzesseite, wenn es sie gibt, sonst ins RIS (Dokumentnummer aus `stand.json` oder Suche nach Gesetz und Paragraph).
* **API:** Für erfasste Paragraphen nennt die Liste des aktuellen Paragraphen die Lean-Module (aus `stand.json`, Komponente `Module.astro`, Link in die
  API-Dokumentation). Umgekehrt bekommt die API-Dokumentation (doc-gen4) keinen Eingriff; die Modultabellen unter `inhalt/` können später
  eine Spalte „Verweise“ bekommen.
* **Ohne JavaScript:** Die Seite erklärt, was der Graph zeigt, und listet die Einstiege; die Zahlen auf den Gesetzesseiten stehen im HTML.
  Eine statische Fassung je Paragraph (33 000 Seiten) bauen wir nicht.

### 4.6 Text auf der Seite

Liste vor Text (AGENTS.md 3c): oben Suche, Pills, Graph und Listen, darunter „Was der Graph zeigt“: Verweise im geltenden Text (Fassung vom …), erkannt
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
  Größenwächter wie für alle Seiten. Der Zustand (Öffnen, Schließen, Höchstzahl, Lesen und Schreiben der Adresse, Deckel) ist eine reine
  TypeScript-Funktion ohne DOM und bekommt Tests in `web/test/` (`node --test`).
* **Graph** (V2d): Test, dass im gebauten `_astro/` keine Adresse eines fremden Servers steht und die Seite nichts von außen lädt;
  gleicher Ausschnitt gibt dieselben Positionen (fester Zufallswert); Sichtprüfung hell und dunkel und mit Tastatur allein.

## 6. Risiken

* **Falsche Kanten wiegen schwerer als fehlende.** Darum: unsicher statt raten, Grund an jeder Kante, Stichprobe mit Schwelle, alte
  Gesetzesnamen nicht umbiegen.
* **Hubs:** ASVG § 8 hat 166 direkte Nachbarn, ABGB § 1503 (Übergangsrecht) 435. Im Graphen hält der Deckel mit Bündeln je Gesetz das
  Bild klein, in den Listen eingeklappte Gruppen und die Zählung; eine Liste mit 166 Zeilen ist lang, aber nicht unübersichtlich, wenn sie
  nach Gesetz gruppiert ist.
* **Neue Abhängigkeit:** `d3-force` (mit drei kleinen d3-Paketen) kommt in die Lieferkette von `web/`. Feste Versionen in der Lockdatei,
  genaue Durchsicht wie bei jeder Änderung an Abhängigkeiten (AGENTS.md). Fällt das Paket weg, bleiben Pills und
  Listen voll benutzbar.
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

| Schritt | Inhalt | Entscheidung |
|---|---|---|
| **V1a** (dieser PR) | `tools/verweisgraph.py` (Kanten eines Gesetzes aus dem Zwischenspeicher, Namensverzeichnis, `--bericht`, `--aus`), `verify/test_verweisgraph.py` (auch in `lean.yml`), dieses Konzept | keine nötig |
| V1b | Stichprobe 150 Kanten von Hand, Fehler als Tests; Schlüssel `@NOR…` für gleich bezeichnete Bestimmungen | keine nötig |
| V1c | Daten nach `site/verweise/` einchecken, Gate-Spalte, Erneuerung im Ablauf des Gesamtlaufs (AGENTS.md 3d) | 9.1, 9.2 entschieden |
| V2a | Python → `web/.daten/verweise/` (Index, je Gesetz mit Rückverweisen und Zahl der Nachbarn je Paragraph), Zod-Schema | 9.1 entschieden |
| V2b | Seite `verweise.html` **ohne Graph**: Suche, Pills-Zeile mit ×, Höchstzahl fünf, Zustand in der Adresse, Listen „wird zitiert von / verweist auf“ mit Deckel und „alle anzeigen“, Filter, Text; Menüeintrag. Ein Klick in der Liste öffnet wie später im Graphen; der Zustand ist schon der endgültige | 9.5, 9.6 entschieden |
| V2c | Gesetzesseiten: Anker je Paragraph, Spalte „Verweise“ | keine nötig (nach V2b) |
| V2d | **Graph** über den Pills: `d3-force` als npm-Abhängigkeit in `web/`, gebündelt (nie CDN), Zeichnen in SVG, Bündelknoten, ruhiges Layout, Tastatur; eigener späterer Schritt, blockiert V1b bis V2c nicht | 9.4 entschieden |
| V3 | Lean-Ebene: Modul → Norm (`stand.json`, `@key`), Modul → Modul (Importe), Schalter | keine nötig |
| V4 | Übersicht der Gesetze (mit dem Layout aus V2d) | keine nötig |
| später | Satz-Ebene, Rechtsprechung, Abkürzungen des RIS (9.3), Export als offene Daten | 9.3 entschieden |

Aufwand grob: V1b bis V2a zwei Tage, V2b zwei Tage, V2d ein bis zwei Tage, Rest je ein halber bis ein Tag.

## 9. Fragen an Harald (alle beantwortet)

Harald hat am 15. 12. 2026 geantwortet: einverstanden mit allen Vorschlägen außer „keine Graph-Bibliothek“. Die Antworten:

1. **Daten einchecken?** Die Kanten (Paragraphenebene, 3 bis 7 MB in 615 Dateien) unter `site/verweise/` ins Repo, erneuert mit jedem
   Gesamtlauf. **Beantwortet: ja, wie vorgeschlagen.** Die Alternative (Zwischenspeicher in CI, 615 Abfragen je Bau) widerspräche der
   Sparsamkeit beim RIS.
2. **Welche Gesetze?** **Beantwortet: alle 615 im Zwischenspeicher, Landesrecht von Anfang an,** wie vorgeschlagen; Ziele in anderen
   Gesetzen als graue Einträge.
3. **Abkürzungen aller Gesetze:** **Beantwortet: wie vorgeschlagen** beim nächsten regulären Lauf von `ris_umfang.py zaehlen` (ohnehin rund
   2 700 Abfragen) das Feld mitnehmen, keine eigene Abfragewelle. Das löst den größten Teil der 6 781 unbekannten Verweise (BPG, GTelG
   2012, ElWOG 2010 …).
4. **Bibliothek:** Der Vorschlag war „keine“. **Beantwortet von Harald, anders als vorgeschlagen:** eine Graph-Bibliothek wie in seiner
   Netzwerkansicht im Bilanzanalysator; nur einen Teil des Graphen zeigen, der durch Aufklappen wächst; einige Knoten offen, der älteste
   geöffnete verschwindet; darüber eine Zeile mit Pills, die ein × zum Schließen haben, damit man genau steuert, welche Knoten im Graphen
   sind und aufgeklappt werden. Die Bibliothek darf ein späterer Schritt sein, wenn sie zu aufwendig ist. Umgesetzt in Abschnitt 4:
   `d3-force`, gebündelt aus npm, eigener Schritt V2d; V2b startet mit Pills und Listen.
5. **Unsichere Kanten:** **Beantwortet: wie vorgeschlagen** in Liste und Graph zeigen (gestrichelt, mit Grund, Schalter „unsichere
   zeigen“, Vorgabe aus), aber nicht in die Zählung „von N Stellen aus M Gesetzen“ nehmen; ihre Zahl steht getrennt daneben.
6. **Name und Ort:** **Beantwortet: wie vorgeschlagen** Seite „Verweise“ unter `verweise.html`, im Menü in der Gruppe der Gesetze
   (`MENUE`, AGENTS.md 3c).

*Inoffiziell, keine Rechtsauskunft.*
