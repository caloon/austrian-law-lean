# Verweisgraph: Wie hängen die Paragraphen zusammen? (Plan)

> **Stand: Plan vom 15. Dezember 2026, noch nichts umgesetzt.** Haralds Wunsch: eine weitere Seite, **nach** dem Astro-Umstieg
> (Konzept: [astro-umstieg.md](astro-umstieg.md)), mit einem großen Graphen aller Paragraphen und Sätze, in dem man herumspringen kann.
> Dieser Plan soll die Idee in der Pipeline halten; er wird erst gebaut, wenn Astro (mindestens U3 mit den Seiten „Gesetze“) steht.

## 0. Kurzfassung

* **Was die Seite zeigt:** ein Graph, dessen **Knoten** Paragraphen sind (später auch Absätze und Sätze) und dessen **Kanten** Verweise sind: im
  Gesetzestext („§ 1295 ABGB“, „nach Abs. 2“) und in unserem Lean-Code (ein Modul importiert ein anderes oder zitiert eine Norm).
* **Beide Richtungen:** Wer eine Stelle anklickt, sieht, **worauf sie verweist** (ausgehend) und **wer sie als Bezugspunkt nutzt** (eingehend), mit
  Zahlen („von 37 Stellen aus 9 Gesetzen zitiert“).
* **Farbe = Gesetz.** Jeder Knoten trägt die Farbe seines Gesetzes; Kanten zwischen Gesetzen sind sofort sichtbar. Gesetze gleicher Gruppe
  (zum Beispiel Zivilrecht, Steuerrecht, Verfassung) bekommen verwandte Farbtöne.
* **Springen:** Klick auf einen Knoten zentriert ihn, zeigt die Nachbarn und seine Seite (Link zur Gesetzesseite, ins RIS, zum Lean-Modul in der
  API-Dokumentation). Suche nach „ABGB § 1295“, Zurück/Vor im Browserverlauf, Teilgraph per Adresse teilbar.
* **Eingebettete Graph-Bibliothek,** lokal gebündelt (keine CDN, keine Cookies, Haralds Regel aus AGENTS.md 3c), geladen erst auf dieser Seite
  (Lazy Loading, wie in Astro-Konzept Abschnitt 0). Ohne JavaScript bleibt eine **Textfassung**: je Gesetz und je Paragraph die Listen
  „verweist auf“ und „wird zitiert von“.
* **Weg:** Messen (V0), Daten (V1), Seite mit Graph (V2), Satz-Ebene und Lean-Kanten (V3), Feinschliff und Prüfungen (V4). Aufwand grob 6 bis 9 Tage,
  davon die Hälfte Daten, die Hälfte Seite.

## 1. Wozu ist das gut?

* **Für Lesende:** Man sieht, welche Normen das Rückgrat eines Rechtsgebiets sind (zum Beispiel ABGB § 1295, § 879, § 1431 mit vielen eingehenden
  Verweisen), und kann von einer Norm zu allem springen, was sie berührt, auch über Gesetzesgrenzen.
* **Für das Projekt:** Die Reihenfolge der Formalisierung („Breite vor Tiefe“) kann nach **eingehenden Verweisen** gewählt werden: Normen, die
  viele andere brauchen, zuerst. Verweise auf Normen, die wir noch nicht erfasst haben, zeigt der Graph als graue Randknoten („offen“) und macht
  Lücken sichtbar.
* **Für Fehlerfunde:** Verweise ins Leere (Werkzeug `tools/verweise.py`, Issue #911) und Verweise auf aufgehobene Normen werden als rote Kanten
  markiert; die Seite macht diese Befunde auffindbar.
* **Für Prüfungen von Lean:** Die Importe zwischen unseren Modulen sind die zweite Kantenart; Zyklen und Hubs im Code werden sichtbar.

## 2. Daten

### 2.1 Knoten

| Ebene | Schlüssel | Quelle | Wann |
|---|---|---|---|
| Gesetz | Gesetzesnummer (`10001622`), Kurzname (`ABGB`) | `stand.json`, `site/gesetze/*.json` | V1 |
| Paragraph, Artikel, Anlage | `10001622/p1295`, `…/art7`, `…/anl2` (Schema von Offenes Recht, siehe AGENTS.md 3d) | RIS-Gesamtfassung (`.ris-cache`), `tools/saetze.py` | V1 |
| Absatz, Ziffer, litera, Satz | `…/p1295/abs1/z2/lita`, Satz `…/satz2` | `tools/saetze.py` | V3 |
| Lean-Modul | `AustrianLawLean.ABGB.Eigentum` | `import`-Zeilen, `stand.json` (`dateien`) | V3 |

Attribute je Paragraph: Gesetz, Gruppe (Bund/Land, Rechtsgebiet), Titel („§ 1295“), **erfasst?** (Hash in `stand.json`), Lean-Dateien,
Zahl eingehender und ausgehender Verweise, Stand (`hash_stand`).

### 2.2 Kanten

| Art | Von → Nach | Quelle | Bemerkung |
|---|---|---|---|
| Textverweis | Stelle → Stelle im Gesetzestext | `tools/verweise.py` erweitert (heute: Befund „existiert / existiert nicht“ je Verweis) | Hauptkante; Bereiche („§§ 14 bis 16“) werden zu mehreren Kanten oder einer Bereichskante |
| Verweis auf anderes Gesetz | Stelle → Stelle in anderem Gesetz | gleiche Quelle; „des ABGB“, „der Strafprozessordnung“ auflösen (heute erkannt und übersprungen) | Namen auf Gesetzesnummern abbilden (Tabelle der Kurznamen, Abkürzungen, Langtitel) |
| Dynamischer/Generalverweis | „nach den Bestimmungen des Gesetzes“, „sinngemäß“ | Hinweisklasse | unsichere Kanten gestrichelt, nicht verschweigen |
| Modell-Import | Lean-Modul → Lean-Modul | `import`-Zeilen | Ebene „Code“ (V3) |
| Modell-Zitat | Lean-Modul → Norm | `@key`-Tags und Zitatköpfe (`tools/stellen.py`) | zeigt, welche Normen modelliert sind (V3) |
| Rechtsprechung | Rechtssatz → Norm | `stand.json` (`judikatur`) | optional (V5), eigene Ebene |

Jede Kante trägt: Art, **Stärke** (sicher/unsicher), **Beleg** (Fundstelle im Text mit dem Wortlaut des Verweises, gekürzt) und bei Textverweisen
das Ergebnis der Existenzprüfung. Nichts wird ohne Beleg gezeichnet.

### 2.3 Größenordnung (zu messen in V0)

Bisher bekannt: 692 Gesetze mit erfassten Normen, rund 5 700 erfasste Normen, ABGB 1 380 Dokumente. Der RIS-Bestand (Bundesrecht) hat grob 10 000
Gesetze und über 150 000 Dokumente; Landesrecht kommt dazu. Das Gesamtbild wäre weit zu groß für eine übersichtliche Zeichnung. Deshalb Messung vorab
(Abschnitt 6, V0) und **Ebenen**: Standardansicht = die **erfassten** Normen und ihre unmittelbaren Nachbarn (einige zehntausend Knoten), alles
andere wird bei Bedarf nachgeladen.

## 3. Wie der Graph entsteht (Python, Teil der Pipeline)

* Neues Werkzeug `tools/verweisgraph.py` (baut auf `tools/verweise.py` und `tools/saetze.py` auf, nutzt den vorhandenen RIS-Cache, **keine** neuen
  RIS-Abfragen im Standardbetrieb): liest je Gesetz die Gesamtfassung, zerlegt sie, löst Verweise auf (inklusive Verweise auf andere Gesetze) und
  schreibt **Daten für Astro** nach `web/.daten/verweisgraph/`:
  * `knoten.json` (kompakt, Spaltenform statt Objekte, damit 100 000 Knoten klein bleiben),
  * `kanten.json` (Paare von Knotennummern plus Art/Stärke als kleine Zahlen),
  * `gesetze.json` (Farbe, Gruppe, Name, Zähler) und je Gesetz eine Datei mit den Nachbarschaftslisten (**zum Nachladen**),
  * `belege.json` (Wortlaut der Verweise, erst beim Anklicken geladen).
* **Auflösung der Gesetzesnamen** („des Allgemeinen bürgerlichen Gesetzbuchs“, „ABGB“, „ZPO“, „dieses Bundesgesetz“) über eine Tabelle, die aus `stand.json`
  und den RIS-Titeln gespeist wird; nicht aufgelöste Namen werden gezählt und als Liste ausgegeben (Datenqualität sichtbar, nicht still verworfen).
* **Prüfung im Gate** (neue Spalte, zunächst nur Information): Zahl der Knoten/Kanten, Anteil aufgelöster Verweise, Kanten ohne Beleg = 0, jede Kante
  zeigt auf einen vorhandenen Knoten oder einen markierten Randknoten, Größe der Dateien unter Grenze.
* Neue Verweise des RIS-Texts ändern sich mit jeder Fassung: der Graph trägt das **Abrufdatum** (`hash_stand`) und die Seite nennt es.

## 4. Die Seite

### 4.1 Verhalten

* **Einstieg:** Suchfeld („ABGB § 879“, „Zivilrecht“, „Kaufvertrag“) und eine Auswahl der Gesetze nach Gruppe; vorgewählt ist ein kleines, sprechendes
  Beispiel (zum Beispiel § 1295 ABGB mit Nachbarn), nicht der ganze Graph.
* **Ansichten:** (a) **Nachbarschaft** um eine gewählte Stelle (1 bis 3 Schritte, getrennt nach ausgehend und eingehend, Richtung als Pfeil),
  (b) **Gesetzesübersicht** (ein Knoten je Gesetz, Kantendicke = Zahl der Verweise, Farbe wie das Gesetz), (c) **Gesamtbild** der erfassten Normen
  (Kraftlayout, verschiebbar, zoombar).
* **Springen:** Klick auf einen Knoten = neues Zentrum, Doppelklick = Seite der Stelle (Gesetzesseite, RIS, Lean-Modul), Tastatursteuerung
  (Tab, Pfeile zwischen Nachbarn, Eingabe zum Springen), **Adresszeile bildet die Ansicht ab** (`verweisgraph.html#10001622/p1295?tiefe=2&richtung=beide`),
  damit man Ansichten verlinken kann.
* **Farbkodierung:** Knotenfarbe = Gesetz (kategorisch, Legende nach Gruppen einklappbar); Kantenfarbe = Art (Text, Import, Zitat); Rand der Knoten =
  erfasst/nicht erfasst; **Form** zusätzlich zur Farbe (nicht nur Farbe, wegen Farbsehschwäche).
* **Filter:** Gesetz, Gruppe (Bund/Land), erfasst/nicht erfasst, Kantenart, nur Verweise über Gesetzesgrenzen, Mindestzahl eingehender Verweise.
* **Info-Karte** zu einer gewählten Stelle: Titel, Gesetz, erfasst (mit Link zum Lean-Modul), Zahl der Verweise, die Listen **verweist auf** und **wird
  zitiert von** als Text (zugleich die barrierefreie Fassung), Wortlaut der Verweise.
* **Ohne JavaScript:** Statische Unterseiten je Gesetz („ABGB: Verweise“) mit denselben Listen und Zählern (Daten sind ohnehin da); der Graph ist
  eine Verbesserung, keine Voraussetzung (wie alle anderen Seiten).

### 4.2 Farben und Regeln dieser Seite

* **Vorgabe AGENTS.md 3c:** Farben nur über Variablen in `site/style.css`, jede mit hellem und dunklem Wert; **Grün, Rot und Ocker sind für ja/nein/offen
  reserviert und tabu**, der Akzent ist Tintenblau. Das Palette-Problem: Für 20 bis 30 Gesetzesgruppen braucht es viele unterscheidbare Farben ohne
  Grün, Rot, Ocker. Lösung: **Farbfamilien je Rechtsgebiet** (Blau-, Violett-, Türkis-, Braun-, Grautöne in mehreren Helligkeiten) plus Form/Muster; die
  Zuordnung Gesetz → Farbe liegt in einer Datei im Repo und ist stabil (ein Gesetz ändert seine Farbe nie). Fehlende/ungeprüfte Daten: grau.
  Die Palette wird vor dem Bau mit einem Kontrast- und Farbsehschwäche-Test geprüft (Skript im Gate).
* **Rote Kanten** sind dann nicht erlaubt; Verweise ins Leere werden **gestrichelt mit Symbol** markiert, nicht rot.
* Nichts von fremden Servern; Datenschutzabschnitt in `site/impressum.md` ist durch die Seite nicht berührt (keine Cookies, kein Tracking).

## 5. Welche Graph-Bibliothek?

Anforderungen: läuft ohne Server, lokal gebündelt, Lizenz frei (MIT/BSD/Apache, mit Namensnennung in der Lizenzliste), Größe sinnvoll, Tastatur und
Textalternative möglich, Kraftlayout, Zoom, Klick/Hover, Nachladen von Nachbarn, auch mit zehntausenden Knoten.

| Kandidat | Stärken | Schwächen | Eignung |
|---|---|---|---|
| **Sigma.js + graphology** (WebGL) | zehntausende bis hunderttausende Knoten flüssig; graphology liefert Algorithmen (Gemeinschaften, Zentralität, Layout ForceAtlas2) | Beschriftungen, Zugänglichkeit und Menüs selbst bauen; mehrere Pakete | **erste Wahl für das Gesamtbild** |
| **Cytoscape.js** | reich an Funktionen, gute Layouts, Zugänglichkeit besser, ausgereift | Canvas, ab einigen tausend Knoten zäh | gut für **Nachbarschaftsansichten** (bis ~2 000 Knoten) |
| d3-force (+ SVG/Canvas) | volle Kontrolle, klein, schon im Umfeld üblich | alles selbst bauen (Interaktion, Hit-Tests, Layout-Tuning) | Rückfall, falls eine Bibliothek ausscheidet |
| vis-network | schnell zu Ergebnissen | Wartungsstand, Größe, Anpassung | nicht bevorzugt |
| Graphviz/DOT (bestehende Technik im Projekt, `site/dot/`) | vorhanden, statisch, SVG | nicht interaktiv, nicht für Zehntausende | nur für **kleine feste Ausschnitte** (Beispielseiten), nicht für den großen Graphen |

**Entscheidungsvorschlag:** Zwei Ansichten, **eine** Bibliothek zuerst: Sigma.js + graphology (Skalierung, ForceAtlas2, Nachladen von Nachbarn). Falls die
Zugänglichkeit oder die Nachbarschaftsansicht damit zu aufwendig wird, Cytoscape.js nur für die Nachbarschaft (bis tausende Knoten). Vor der
Entscheidung ein **Spike in V0** (je 1 Tag Zeitrahmen halbiert): 20 000 Knoten und 100 000 Kanten laden, Layout, Klicksprung, Nachladen, Tastatur, Größe der
Bündel (Ziel: Seite unter 400 KB JS gzip, Daten lazy), Verhalten auf Telefon. Die gewählte Bibliothek kommt in `web/package.json` (pnpm, fest
gepinnt, Lizenz im Impressum/Quellenverzeichnis), nicht aus einem CDN.

## 6. Schritte

* **V0 Messen und Spike (1 bis 1,5 Tage).** Zählen: wie viele Verweise gibt es in den erfassten Gesetzen und im Gesamtbestand (mit `tools/verweise.py`
  aus dem RIS-Cache, ohne neue Abrufe)? Wie viele sind Verweise auf andere Gesetze, wie viele aufgelöst? Kantenverteilung (Hubs). Spike mit Sigma.js
  und Cytoscape.js auf einem Auszug (ABGB + ZPO + StGB + EStG). Ergebnis: Größenschätzung und Bibliothekswahl.
* **V1 Daten (2 Tage).** `tools/verweisgraph.py`, Datenschema (`web/src/schemas`, Astro prüft es beim Bau), Auflösung der Gesetzesnamen, Gate-Spalte
  (Information). Tests unter `verify/test_verweisgraph.py` mit kleinen künstlichen Gesetzen (Bereiche, Aufzählungen, „dieses Bundesgesetz“, Verweis
  ins Leere).
* **V2 Seite (2 bis 3 Tage).** Astro-Seite `verweisgraph.html` mit Suchfeld, Nachbarschaftsansicht, Info-Karte, Adresszeile, Farben, Filter; statische
  Textfassung je Gesetz; Menü-Eintrag in der passenden Gruppe (`MENUE`, bzw. Astro-Pendant); Gate: `links`, `size`, `snap`, Gleichstand.
* **V3 Satz-Ebene und Lean-Kanten (1 bis 2 Tage).** Absätze/Ziffern/Sätze als Knoten (nur beim Hineinzoomen nachgeladen), Lean-Imports und
  `@key`-Zitate als Kanten, Umschalter „Gesetzestext / Modell“. Hier zahlt sich der Stellenschlüssel (AGENTS.md 3d) aus.
* **V4 Feinschliff (1 Tag).** Tastatur und Screenreader-Text, Telefon, Dunkelmodus, Kontrasttest, Ladezeit, Beschreibung auf der Seite (Was zeigt der
  Graph, Was nicht, Grenzen der Verweiserkennung), Verweis von `verwandte.html`/„Umfang“, Eintrag in `site/plan.md`.
* **V5 (später, optional).** Rechtsprechungs-Ebene (Rechtssätze → Normen), Zeitreise (Fassungen), Export (GraphML/JSON) als offene Daten, Verlinkung
  mit dem Stufenbau (Bund/Land) und der Karte.

## 7. Risiken und offene Fragen

* **Der Knäuel („Hairball“):** Ein Graph mit Zehntausenden Knoten ist ohne Filter nicht lesbar. Gegenmittel: Start mit kleinem Beispiel, Ebenen,
  Gemeinschaftsfärbung nur als Hilfe, Gesetzesübersicht als Karte, Suche statt Suchen-Blick. **Das ist die größte Gefahr für den Nutzen der Seite.**
* **Verweiserkennung ist Heuristik:** „§ 5 Abs. 2 und 3“, „Z 1 bis 3“, „die Bestimmungen des Abschnitts“, „sinngemäß“, „wie in“ sind schwer. Fehlt
  ein Verweis, fehlt eine Kante; falsch aufgelöste sind schlimmer. Darum: unsichere Kanten gestrichelt, Anteil unsicherer Kanten offen sagen, Beleg zu jeder
  Kante, Stichproben im Review (zum Beispiel 100 zufällige Kanten gegen den Text).
* **Zugänglichkeit:** Ein Graph ist für Screenreader schwer; die **Textfassung** (Listen) ist deshalb Pflicht und gleichwertig, nicht Beiwerk.
* **Datenmenge und Ladezeit:** Spaltenform, Teilung je Gesetz, Lazy Loading; Obergrenze für die Startdaten (zum Beispiel 300 KB gzip); Prüfung im Gate.
* **Farben:** Reservierte Farben (Grün, Rot, Ocker) verbieten die naheliegende Palette; ohne Prüfung (Kontrast, Farbsehschwäche) wäre die
  Zuordnung Gesetz → Farbe beliebig. Form und Muster als zweiter Kanal.
* **Lizenz und Abhängigkeiten:** Neue pnpm-Pakete erhöhen die Angriffsfläche (Dependabot-Meldungen gab es schon, siehe PR #1083); fest pinnen, wenige
  Pakete, Lizenzliste pflegen.
* **Abhängigkeit von Astro:** Der Plan setzt U3 (Seiten „Gesetze“) und das JSON-Datenmodell voraus; vorher nur V0 (Messen, Spike) ohne Wirkung auf die
  Seite. Frühestmöglich nach dem Astro-Umstieg (Entscheidung Haralds, noch offen).
* **Rechtliche Aussage:** Ein Verweisgraph ist eine **Darstellung von Textverweisen, keine Rechtsauskunft**; Hinweis auf der Seite, Haftungsausschluss
  wie überall.

## 8. Fragen an Harald (vor V0)

1. Soll der Graph das **gesamte Bundesrecht** (auch nicht erfasste Normen als Randknoten) zeigen oder nur **erfasste Normen plus ihre Nachbarn**
   (Vorschlag: Letzteres als Standard, das Ganze als Schalter)?
2. **Landesrecht** von Anfang an mit (mehr Daten, mehr Farben) oder zunächst nur Bund (Vorschlag: zuerst Bund)?
3. Reihenfolge: erst **V0–V2** (Textverweise zwischen Paragraphen), Satz-Ebene und Lean-Kanten danach (Vorschlag), oder alles zugleich?
4. In welche Menügruppe gehört die Seite? Vorschlag: „Gesetze“, neben der Umfangskarte (Entscheidung über `MENUE`, siehe AGENTS.md 3c).

## 9. Verbindungen zu anderen Plänen

* **Astro-Umstieg:** Datenfluss Python → JSON → Astro; Lazy Loading; Schema-Prüfung (Konzept Abschnitt 0, 6).
* **Satzabdeckung und Stellenschlüssel (AGENTS.md 3d):** Knoten- und Kantenschlüssel auf Satzebene; Verweise im Modell (`@key`) werden zu Kanten
  „Modell → Norm“.
* **Verweisprüfung (`tools/verweise.py`, `Grundlagen.Verweispruefung`):** liefert heute je Verweis den Befund „existiert / nicht / unsicher“; der
  Graph baut darauf auf, die Befunde bleiben die Quelle der Wahrheit.
* **Umfangskarte (`karte.html`):** Gleiche Gesetzesfarben und Gruppen sollen zur Karte passen; die Karte zeigt Größe, der Graph Beziehungen.
* **Offenes Recht:** Gleiches Schlüsselschema erlaubt später den Abgleich der Stellen; ihr Graph/Verweise wurden nicht geprüft (nicht Teil dieses Plans).

*Inoffiziell, keine Rechtsauskunft.*
