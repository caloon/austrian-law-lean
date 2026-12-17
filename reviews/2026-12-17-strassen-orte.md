# Orte auf den Karten der Gesetzesgruppen (17. 12. 2026)

Auftrag: Auf den Seiten mit Karte (`gesetze/gruppen/strassenverlauf.html` u. a.) standen Orte unter „nicht zugeordnet“, die keine heutigen
Gemeinden sind (Grambach, Raaba, Spielfeld, Krems, …) oder im Titel falsch geschrieben sind. Ziel: Wo möglich als Punkt zeigen und
Bundesland (und heutige Gemeinde) zuordnen, nie raten.

## Quelle und Lizenz

Statistik Austria, Geodaten-Dienst (WFS, `www.statistik.gv.at/gs-open/GEODATA/ows`), **CC BY 4.0**, Namensnennung „Datenquelle: Statistik Austria –
data.statistik.gv.at“, einmal von Hand am 17. 12. 2026 geholt (5 Anfragen mit Pause; Rohdaten in `~/scratch/strassen-orte/roh`, nicht im Repo):

| Datensatz | Inhalt | Zweck |
|---|---|---|
| `STATISTIK_AUSTRIA_NUTS2_20260101`, `…_GEM_20260101` | Länder, Gemeinden (Polygone) | wie bisher; Gemeinde zu einem Punkt |
| `STATISTIK_AUSTRIA_ORT_MP_20260101` | 16 979 Ortschaften (Mittelpunkte) | Ortschaft → heutige Gemeinde (Punkt in Polygon) |
| `STATISTIK_AUSTRIA_GEM_20140101`, `…_20110101` | Gemeinden früherer Jahre | frühere Gemeinde → heutige Gemeinde (Schwerpunkt in Polygon) |

Alle Datensätze liegen schon in MGI/Austria Lambert (EPSG:31287) wie die Karte; es gibt keine Umrechnung, nur die Verschiebung ins Kilometer-Raster
(`ursprung` neu in `site/gruppen-geo.json`). Der Lauf von `tools/gruppen_geo.py` reproduziert alle bisherigen Felder der Datei unverändert.
Die Webseite lädt nichts von fremden Servern: Die Punkte stehen als Zahlen im Quelltext; die Datei wuchs von 94 auf 100 KiB. Quelle, Lizenz und
Datum stehen im Kopf von `tools/gruppen_geo.py` und unter jeder Karte.

**Prüfung der Koordinaten** (`verify/test_gesetzesgruppen.py`, `test_umrechnung_der_karte`): Länge/Breite bekannter Orte werden mit der
Lambert-Kegelprojektion (Bessel, 2 Standardparallelen 46°/49°, ohne Datumsverschiebung) nach km gerechnet und mit dem Punkt in der Datei verglichen:
Graz 0,6 km, Salzburg 0,1 km, Krems an der Donau 0,4 km, Klagenfurt 2,0 km, Innsbruck 2,5 km (Gemeindepunkt = Schwerpunkt der größten Fläche,
daher Abstand zur Stadtmitte), früherer Ort Spielfeld 0,6 km. Zusätzlich stimmen alle früheren Gemeinden mit der Ortschaft gleichen Namens überein
(zweite, unabhängige Quelle im selben Gemeindegebiet; Test `test_fruehere_gemeinde_stimmt_mit_der_ortschaft_ueberein`).

## Verfahren (`Orte.suchen` in `tools/gesetzesgruppen.py`)

Stufen, die erste mit Treffern entscheidet; bei mehreren Treffern wird **nicht geraten**, es sei denn Bundesland oder die anderen Orte desselben
Titels (höchstens 30 km entfernt) lassen genau einen übrig:
1. heutige Gemeinde (wie bisher); 2. Schreibweise/Schreibfehler laut `TITEL_ABWEICHUNG` (Einzelfälle mit Beleg); 3. früher eigene Gemeinde
(2011/2014), auch Umbenennung bei gleicher Kennziffer; 4. Kurzform („Wolkersdorf“ → „Wolkersdorf im Weinviertel“, „Erlach“ → „Bad Erlach“);
5. Ortschaft. Kurzform und Ortschaft gelten erst im zweiten Durchgang und nur bei den schon zugeordneten Orten des Titels (bzw. eindeutig im Land).
Jede Zuordnung, die keine heutige Gemeinde dieses Namens ist, trägt `art` und einen `hinweis` (Tooltip in der Tabelle, Abschnitt „Orte mit besonderer
Zuordnung“ mit Begründung auf der Seite). Frühere Gemeinden und Ortschaften sind auf der Karte **hohle Punkte** (CSS-Variablen mit `light-dark()`),
alles andere wie bisher; Legende und Text „Was die Karte zeigt“ erklären das.

## Zahlen vorher → nachher (`python3 tools/gesetzesgruppen.py`)

| Gruppe | nicht zugeordnet vorher | nachher |
|---|---|---|
| Bestimmungen des Straßenverlaufs | 25 | **5** |
| Gemeindewappen NÖ | 25 | **10** |
| Notarstellen | 4 | 4 (unverändert) |

## Zuordnungen mit Begründung

**Schreibfehler/Schreibweisen im Titel (nicht still korrigiert, sichtbar auf der Seite):**

| Titel nennt | gemeint | Begründung |
|---|---|---|
| Wels-Siezenheim (A 1, Anschlussstelle Schwarzenbergkaserne; Nr. 10012216) | Wals-Siezenheim (Salzburg) | Text der Verordnung (BGBl. Nr. 593/1993) schreibt „Wals-Siezenheim“, nur der RIS-Titel „Wels“ |
| Keniaten in Tirol (A 12; Nr. 10012009) | Kematen in Tirol | Text (BGBl. Nr. 757/1990) schreibt „Kematen in Tirol“ |
| Prinzendorf (B 1 Wiener Straße; Nr. 20001810) | Prinzersdorf (NÖ) | Text (BGBl. II Nr. 73/2002) schreibt „Prinzersdorf“; die Nachbargemeinden im Titel liegen im Bezirk St. Pölten; „Prinzendorf an der Zaya“ liegt 100 km entfernt und wird nicht genommen |
| Velden am Wörthersee (A 2 Velden/West, Vollausbau) | Velden am Wörther See | amtliche Schreibweise (Statistik Austria); der Titel der Ausbau-Verordnung schreibt so |
| Kirchschlag/Bucklige Welt, Mitterbach/Erlaufsee, Schwarzenbach/Pielach (Wappen) | …in der Buckligen Welt / …am Erlaufsee / …an der Pielach | Kürzung mit Schrägstrich, je einzige Gemeinde |
| Pfaffenschlag bei Waidhofen an der Thaya (Wappen) | Pfaffenschlag bei Waidhofen a.d.Thaya | amtlich abgekürzt |
| Nußdorf an der Traisen (Wappen, 1975) | Nußdorf ob der Traisen | Kundmachung nennt Bezirk St. Pölten; heute einzige Gemeinde dieses Namens dort |

**Früher eigene Gemeinden (Steiermark, Zusammenlegung 2015; hohler Punkt am Ort der früheren Gemeinde):** Gundersdorf und Greisdorf → Sankt Stefan ob Stainz;
Grambach, Raaba → Raaba-Grambach; Unterpremstätten → Premstätten; Seiersberg → Seiersberg-Pirka; Spielfeld → Straß in Steiermark; Röthelstein → Frohnleiten;
Aflenz Land → Aflenz; Sankt Johann-Köppling → Söding-Sankt Johann; Krottendorf (B 64/B 72) → Weiz. Umbenennungen (gleiche Kennziffer): Neudorf bei Staatz →
Neudorf im Weinviertel, Weißenkirchen an der Perschling → Perschling.

**Kurzformen** (einzige Gemeinde im Land bzw. bei den anderen Orten des Titels): Wolkersdorf → Wolkersdorf im Weinviertel (zweimal, A 5 und S 1, neben Gerasdorf bei Wien,
Großebersdorf); Krems → Krems an der Donau (S 33, neben Traismauer, Gedersdorf; „Krems in Kärnten“ liegt weit weg); Wappen: Gerasdorf → Gerasdorf bei Wien (Text: Bezirk
Wien-Umgebung ✓), Götzendorf → Götzendorf an der Leitha, Erlach → Bad Erlach, Traunstein → Bad Traunstein (Text: Bezirk Zwettl ✓), Wimpassing → Wimpassing im Schwarzatale.

**Ortschaften (hohler Punkt):** Wappen Rossatz → Rossatz-Arnsdorf, Irnfritz → Irnfritz-Messern (Text: Bezirk Horn ✓), Zeiselmauer → Zeiselmauer-Wolfpassing.

## Offene Fälle (weiter „nicht zugeordnet“)

* Straßenverlauf (5): Titel nennen keine Gemeinde (Anschlussstelle Gailtal; S 1 „Laxenburgerstraße“; B 50/L 209 (Titel abgeschnitten); B 61a Pullendorfer Straße, zwei Einträge).
  Das sind keine Ortsnamen im Titel; nicht geraten.
* Wappen NÖ (10): Ellend (Ortschaft „Maria Ellend“ ≠ Titel), Etsdorf-Haitzendorf, Gartenbrunn, Groß-Engersdorf, Kleinneusiedl, Pertenschlag-Melon Altmelon, Priglitz,
  Schwadorf an der Fischa, Stratzing-Droß (kein exakter Treffer in den Datensätzen) und Grünau (mehrere Ortschaften in NÖ). Lösbar wären sie nur
  mit dem Text der Kundmachung (Bezirk) oder einer Gemeindeänderungs-Liste vor 2011; nicht Teil dieses Auftrags.
* Notarstellen (4): „Matz“ (Titel im Datensatz abgeschnitten, Ort unvollständig), dreimal Verfahren/Sprengel ohne Ort.

## Kandidaten für „Abweichungen im RIS“ (inzwischen eingetragen, siehe unten „RIS-Abweichungen“)

Der RIS-Titel (Kurztitel/Langtitel in den Metadaten) weicht vom Langtitel im Text der Verordnung ab, geprüft am 17. 12. 2026 im RIS:
Nr. 10012216 („Wels-Siezenheim“ statt Wals-Siezenheim), Nr. 10012009 („Keniaten in Tirol“ statt Kematen in Tirol), Nr. 20001810 („Prinzendorf“ statt Prinzersdorf).
Velden am Wörthersee und die Wappen-Kürzungen sind Schreibweisen, keine Fehler im selben Sinn.

## Geändert

`tools/gruppen_geo.py` (Ortschaften, frühere Gemeinden, `--namen`, `ursprung`), `tools/gesetzesgruppen.py` (`Orte.suchen`, `TITEL_ABWEICHUNG`, `--ortsnamen`, zwei Durchgänge, Hohl-Punkt-Daten),
`site/gruppen-geo.json`, `web/src/components/GruppenKarte.astro`, `web/src/pages/gesetze/gruppen/[gruppe].astro`, `web/src/content.config.ts`, `site/style.css`,
`verify/test_gesetzesgruppen.py` (10 neue Tests, 51 gesamt, grün), `DEVELOPMENT.md`.
Geprüft: Bau mit Astro (2283 Seiten), `verify/check_links.py` (keine Fehler an den Gruppenseiten; 163 Fehler „Modul … gibt es in der API nicht“ stammen vom veralteten API-Index
im Hauptverzeichnis, nicht von dieser Änderung), Seitengröße (Straßenverlauf 138 KB, Wappen 171 KB, beide wie bisher Listen), Sichtprüfung hell/dunkel bei 1280 und 375 px.

## Review-Befunde

Review: `/tmp/claude-1000/review-strassen-orte.md` (kein Muss-Befund). Stand je Befund:

| Befund | Stand |
|---|---|
| S1 Statistik Austria im Impressum | erledigt: Zeile „Karten der Gesetzesgruppen“ in `site/impressum.md`, Abschnitt „Urheberrecht und Lizenzen“ (Quelle, CC BY 4.0, Namensnennung, „lädt nichts nach“) |
| S2 Nußdorf an der Traisen | erledigt: Art „abweichender Name“; der Hinweis nennt den Bezirk St. Pölten aus der Kundmachung (LGBl. 1210/27-0), die einzige Gemeinde dort (Kennziffer 31928) und sagt, dass eine frühere andere Bezeichnung nicht belegt ist; „heute heißt“ ist weg |
| S3 Velden | erledigt: Der Hinweis nennt beide Verordnungen mit Nummer und Schreibweise (10011679 „Wörthersee“, 10012129 „Wörther See“) |
| S4 Kurzform/Ortschaft | erledigt: Neue Tabelle `BEZIRK_BELEG` in `tools/gesetzesgruppen.py` (Götzendorf: Bruck an der Leitha, Wimpassing: Neunkirchen, Rossatz: Melk, Gerasdorf: Wien-Umgebung, Traunstein: Zwettl, Irnfritz: Horn). Der Hinweis nennt den Bezirk als Beleg; bei Erlach und Zeiselmauer steht „gemeint ist vermutlich“, „die Kundmachung nennt keinen Bezirk“ und „belegt ist nur“, dass der Name im Land eindeutig ist. Wolkersdorf und Krems (Straßenverlauf) sagen, dass die Nähe der anderen Orte des Titels trägt. Geprüft: Bezirke aus den Rohtexten (`~/scratch/strassen-orte/roh/ris_*.html`) nachgelesen; Erlach (LGBl. 1212/54-0) und Zeiselmauer (1212/42-0) nennen keinen |
| K1 Größe `gruppen-geo.json` | bewusst nicht geändert (nicht ausgeliefert, +7,8 %) |
| K2 Nähe-Prüfung bei „frueher“ | nicht geändert: mit den echten Daten nicht erreichbar; bleibt offen für eine neue Namensliste |
| K3 `TITEL_ABWEICHUNG` nach Namen | nicht geändert; neu ein Test, dass `BEZIRK_BELEG` nur Namen enthält, die in den Daten vorkommen |
| K4 Legendentext | erledigt: „früher eigene Gemeinde oder Ortschaft, heute Teil einer Gemeinde“ (`GruppenKarte.astro`) |
| K5 Hinweis nur als `title` | nicht geändert: derselbe Text steht im Abschnitt „Orte mit besonderer Zuordnung“ |
| K6 Testlücken | erledigt: 6 neue Tests (57 gesamt): `im_polygon` (auch mit Loch), `flaeche_schwerpunkt`, `namensvarianten`, `punkte_lesen` (selbstgebautes Punkt-Shapefile, Fehler bei Polygon-Datei), Kurzform für Götzendorf/Wimpassing/Gerasdorf/Traunstein, Ortschaft für Irnfritz/Rossatz/Zeiselmauer, Belegsätze, Nußdorf und Velden. Nicht getestet: `orte_ergaenzen` (braucht Shapefiles und `.dbf`; das Werkzeug erzeugt aber `site/gruppen-geo.json` bitgleich, siehe Review) |
| K7 `umbenannt` | nicht geändert (gleiche Koordinaten, siehe Review) |

## RIS-Abweichungen

Die drei Fälle sind unter [Abweichungen im RIS](../site/ris-abweichungen.md) eingetragen (je eine Datei in `site/ris-abweichungen/`).
Geprüft am authentischen Bundesgesetzblatt, PDF aus dem RIS (`BgblPdf`, abgerufen am 17. 12. 2026, 1 Anfrage je Sekunde, Rohdateien
in `~/scratch/strassen-orte/bgbl`, nicht im Repo; Text mit `pdftotext -layout`):

| Fall | Fundstelle (PDF) | Inhaltsverzeichnis des Stücks | Verordnung selbst (Überschrift, Text, Planauflage) |
|---|---|---|---|
| Nr. 10012216 | BGBl. Nr. 593/1993, 216. Stück, 26. 8. 1993 (`1993_593_0`) | „… Gemeinden Salzburg und **Wels**-Siezenheim“ | „Wals-Siezenheim“ (dreimal) |
| Nr. 10012009 | BGBl. Nr. 757/1990, 294. Stück, 14. 12. 1990 (`1990_757_0`) | „… Gemeinde **Keniaten** in Tirol“ | „Kematen in Tirol“ (dreimal) |
| Nr. 20001810 | BGBl. II Nr. 73/2002, 15. 2. 2002 (`2002_73_2`) | „… Markersdorf-Haindorf und **Prinzendorf**“ | „Prinzersdorf“ (viermal, auch „Umfahrung von Prinzersdorf“) |

**Wichtig für die Einordnung:** Der Fehler steht in allen drei Fällen schon im Inhaltsverzeichnis des Bundesgesetzblatt-Stücks; das RIS hat
den Kurztitel von dort übernommen. Die Verordnung selbst (Überschrift und Text, also die Kundmachung) schreibt die Gemeinde richtig.
Die Unterseiten sagen das ausdrücklich („steht so schon im Inhaltsverzeichnis des Stücks“); der Text im RIS (Langtitel, Volltext) stimmt
mit der Verordnung im Bundesgesetzblatt überein, nur der Kurztitel nicht. Aus der Sicht der Seite „Abweichungen im RIS“ (RIS gegen
authentischen Text) ist das eine Abweichung des Titels von der Verordnung, nicht des Volltexts; wer das anders einordnen will, kann die
drei Dateien wieder herausnehmen.

**Technik:** `modul` darf auch `tools/gesetzesgruppen.py` sein (`RIS_ABWEICHUNG_WERKZEUGE` und `ris_abweichung_modul_gueltig` in
`site/build.py`; sonst nur Lean-Dateien unter `AustrianLawLean/`). Die Seite zeigt dann „Werkzeug:“ statt „Modul:“. Die Einordnung nach Thema
(`modul_thema`) liefert für das Werkzeug und für `AustrianLawLean/Gruppen/` das neue Thema 9 „Kleine Vorschriften“ (`THEMEN_ZUSATZ`,
`THEMA_GESETZ`, `THEMA_DATEI`); Folge: Die Module der Gruppen stehen in „Alles, was erfasst ist“ unter „9. Kleine Vorschriften“ statt unter „Weitere“.
Kopf von `build.py` und `site/ris-abweichungen.md` nennen die Regel. Die Gruppenseite verlinkt bei den drei Orten die Abweichungsseite
(`ABWEICHUNG_SEITE`, Feld `seite` je Ort in den Daten, `web/src/content.config.ts`, `[gruppe].astro`).

**Prüfung:** `python3 verify/test_gesetzesgruppen.py` 57 Tests grün; Datenbau (`site/build.py`) und Astro-Bau (2286 Seiten) laufen;
`verify/check_links.py` ohne Fehler an den geänderten Seiten (die übrigen 163 Fehler „Modul … gibt es in der API nicht“ stammen vom veralteten
API-Index aus dem Scratch-Verzeichnis); Seitengröße: Straßenverlauf 139 KB, Wappen 171 KB (Listen), Unterseiten je 8 KB.

## Gate (17. 12. 2026)

Erster Lauf (vor dem Review-Fix): alle Spalten 0. Nach dem Fix: `links` und `size` rot, weil die drei Abweichungsseiten den Python-Namen `TITEL_ABWEICHUNG` in Code-Schrift nannten und die Link-Prüfung ihn als Lean-Namen sucht; in Klartext umformuliert (874ebb2c). Dritter Lauf: alle 19 Spalten 0, Negativkontrollen grün.
