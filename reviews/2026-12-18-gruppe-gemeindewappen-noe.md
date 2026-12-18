# Gruppe „Gemeindewappen und Gemeindefarben in Niederösterreich“ formal erfasst: Bericht (18. 12. 2026)

Branch `gruppe-gemeindewappen-noe` (Worktree `austrian-law-lean-gw`), lokal committet, nicht gepusht. Gruppe `gemeindewappen-noe` (Landesrecht Niederösterreich): **326 Kundmachungen** der NÖ Landesregierung, mit denen eine
niederösterreichische Gemeinde ein Wappen verliehen (oder bestätigt) und die Gemeindefarben genehmigt bekommt (Kurztitel ‚Wappen Gemeindefarben …‘). Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen,
siehe „Prüfungen“. Issue #1143 ist nicht geändert. An die Betreiber des RIS wurde nichts gemeldet.

## Was die Gruppe ist

**Bestand.** Die Gruppe ist der **Bestand des konsolidierten Landesrechts Niederösterreich im RIS** (App `LrKons`, Grundlage von `site/umfang.json`) mit diesem Kurztitel: 326 Kundmachungen, je zwei RIS-Dokumente (Kopf `§ 0` und `Art. 1`), zusammen 652 Dokumente.
Sie ist **keine vollständige Liste der Wappenverleihungen in Niederösterreich**: Eine Gemeinde, deren Kundmachung das RIS nicht als eigene Vorschrift führt, fehlt (Kopf von `Gemeindewappen.lean`). Es gibt kein zweites Land: alle 326 sind niederösterreichisch.

**Rechtsgrundlage** ist § 4 der NÖ Gemeindeordnung 1973 (Gesetzesnummer `20000105`): Abs 1 das Wappen (Verleihung durch die Landesregierung auf Antrag des Gemeinderats), die Kundmachung im Landesgesetzblatt, die Gemeindefarben (Festsetzung durch den Gemeinderat, Genehmigung der Landesregierung).
Das RIS führt § 4 **erst ab 1. 1. 2015** in Fassungen (Abfrage mit `Gesetzesnummer`, `Abschnitt.Von`/`Abschnitt.Bis` und `Fassung.FassungVom`, am 18. 12. 2026): `LNO40001669` (1. 1. bis 19. 8. 2015: Wappen Abs 1, Kundmachung Abs 2, Farben Abs 4) und `LNO40015490` (ab 20. 8. 2015:
Wappen und Kundmachung Abs 1, Farben Abs 2). Beide Fassungen sind im Kopf von `Gemeindewappen.lean` wörtlich zitiert, die Norm ist in `stand/NOe-GemO-1973-20000105.json` (mit `historisch`: `LNO40001669`) eingetragen, in `site/gesetzesgruppen.json` unter `rechtsgrundlagen`.
Die Kundmachungen selbst stehen **nicht** einzeln unter `stand/`.

**Folge: fast alle Rechtssätze sind `offen`.** Für Bescheide vor dem 1. 1. 2015 führt das RIS keine Fassung (Gemeindeordnung 1965, ältere Fassungen der Gemeindeordnung 1973: nicht im RIS). Von den 326 Kundmachungen haben nur **zwei** einen Bescheid ab 2015 (Raasdorf, Bescheid 31. 7. 2017, LGBl. Nr. 56/2017;
Weiden an der March, Bescheid 4. 6. 2019, LGBl. Nr. 55/2019). Nur bei ihnen sind die Rechtssätze `ja`; bei den übrigen 324 sind sie `offen`, **nie `nein`**: das Schweigen des RIS ist kein Verstoß.

## Aufbau

* `AustrianLawLean/Gruppen/Gemeindewappen.lean`: Schema (`Ordnung`, `Fundstelle`, `Bezeichnung`, `Akt`, `FarbenAkt`, `GemeindeStatus`, `Eingang`, `Kundmachung`), die Norm in ihren Fassungen (`Fassung`, `fassungen`, `fassungAm`), Belege im Kopf (beide Fassungen wörtlich), Prüffunktionen. Baut in unter 1 s.
* `AustrianLawLean/Gruppen/GemeindewappenDaten.lean`: 326 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe gemeindewappen-noe` (nicht von Hand). Baut in unter 2 s.
* `AustrianLawLean/Gruppen/GemeindewappenPruefung.lean`: 27 Theoreme mit `decide +kernel`: 2 über die Fassungen (Lückenlosigkeit, Grenzen), 5 über den Bestand (Nummern, Gemeinden, Vollständigkeit, Tag der Kundmachung, Gegenprobe der Prüfung auf Doppelte), 13 Sätze über die ganze Liste (2 Rechtssätze, 8 Hinweise, 3 Konsistenz; `wappenGeltend` und `farbenGeltend` je in zwei Hälften der Daten) und 7 Gegenproben. Baut in 25 bis 34 s (unter 2 GB).
* `tools/gruppen_formal.py`: Abschnitt „Gemeindewappen“ (`gw`, `gw_eingang`, `gw_beschreibung`, `gw_gemeinde_status`, `gemeindewappen_lean`); `GRUPPEN` und `--pruefen` kennen die Gruppe. `verify/test_gruppen_formal.py` (11 neue Tests mit echten Texten, insgesamt 150), `verify/test_gesetzesgruppen.py` (1 neuer Test, insgesamt 65).
* `stand/NOe-GemO-1973-20000105.json` (neu), `site/gesetzesgruppen.json` (`rechtsgrundlagen`), `AustrianLawLean.lean` und `site/module.md` (von `tools/module_erzeugen.py`).

Die Karte (`"karte": "gemeinden"`) und die Zuordnung der Titel zu Gemeinden gab es schon; sie ist nicht geändert. Statistik Austria (CC BY 4.0, schon im Impressum), keine Daten von fremden Servern zur Laufzeit.

## Instanzen (326)

Eine Instanz ist eine Kundmachung: Kurztitel und Gemeinde (nach dem Kurztitel, `ort`), Fundstelle im Landesgesetzblatt, Tag im Langtitel (‚Kundmachung der NÖ Landesregierung vom …‘), Tag des Bescheids laut Wortlaut, **Tag der Kundmachung (Ausgabetag, nicht das Inkrafttreten im RIS)**,
Inkrafttreten im RIS, Gemeinde, Bezeichnung (Gemeinde 223, Marktgemeinde 95, Stadtgemeinde 8), Art des Wappenakts, Rechtsgrundlage laut Eingang, Beschreibung des Wappens und Gemeindefarben (wörtlich, nur die Anführungszeichen des RIS gerade).

| Land | Kundmachungen | Vollständig gelesen | Teilweise |
|---|---|---|---|
| Niederösterreich | 326 | 325 (alle Felder, die der Wortlaut hat) | 1 (Drasenhofen: kein Tag des Bescheids im Wortlaut) |

Was fehlt, ist immer `none`, nie geraten:

* **Tag der Kundmachung: bei 324 `none`.** Alle 324 Kundmachungen mit Fundstelle in der Loseblattfassung des Landesgesetzblatts (‚LGBl. 1210/1-0‘: Gliederungszahl, laufende Nummer, Stufe) haben im RIS keinen Ausgabetag. Nur Raasdorf (17. 8. 2017) und Weiden an der March (9. 7. 2019) haben einen
  (Kopf des Landesgesetzblatts im RIS, ‚LgblAuth‘, 1 Abruf je Kundmachung). Das **Inkrafttreten im RIS ist bei den Loseblatt-Kundmachungen kein Rechtsdatum**, sondern der Tag der Eintragung (derselbe Tag steht bei mehreren Kundmachungen, z. B. 4. 12. 1982 bei fünf): es wird nie an die Stelle der Kundmachung gesetzt.
* **Tag des Bescheids: bei 1 `none`** (Drasenhofen: der Wortlaut nennt keinen Bescheid).
* **Tag im Langtitel: bei 177 `none`:** der Langtitel nennt nur bei 149 einen Tag; die übrigen sind ‚Kundmachung über …‘ ohne Tag.
* **Eingang (Rechtsgrundlage laut Wortlaut):** Wappen: 307 Gemeindeordnung 1973 Abs 1 (3 davon ‚in sinngemäßer Anwendung‘, die drei bestätigten Wappen), 15 Gemeindeordnung 1965 Abs 1, 4 ohne Eingang (Wolfsgraben, Heidenreichstein, Rossatz, Enzersdorf an der Fischa: kein § 4 im ersten Absatz). Farben: 285 Gemeindeordnung 1973 Abs 4, 34 ‚der NÖ Gemeindeordnung‘ ohne Jahr (nicht geraten, `none`) Abs 4,
  1 ohne Jahr Abs 3 (Rabenstein an der Pielach), 2 Gemeindeordnung 1973 Abs 2 (Raasdorf, Weiden), 4 ohne Eingang (Neumarkt an der Ybbs, Wullersdorf, Pöchlarn: abgeleitete Farben; Rossatz).
* **Eingang der Kundmachung (‚verlautbart gemäß § 4 Abs. 2 …‘):** 177 Kundmachungen haben ihn in der Präambel (175 Abs 2, 2 Abs 1), 149 nicht.
* **Bezirk:** 188 Wortlaute nennen ihn (‚politischer Bezirk Melk‘, ‚Verwaltungsbezirk St. Pölten‘), 138 nicht.

## Sätze (Gemeindewappen und Gemeindefarben)

Jeder Satz sagt in der Datei, welche Art er ist (`nein` bedeutet je Art etwas anderes; Kopf von `Gemeindewappen.lean`):

**Rechtssätze** (`nein` ist ein Verstoß, ein Kandidat; nur bei Fassung am Tag des Bescheids, sonst `offen`):

* `wappenOrgan` (§ 4 Abs 1 beider Fassungen): Die Landesregierung ist das Organ der Verleihung. Daten: 2 `ja` (Raasdorf, Weiden an der March), 0 `nein`, 324 `offen`. Die Verleihung allein ist Gegenstand (bestätigtes oder gebessertes Wappen: `offen`, die Norm sagt dazu nichts).
* `farbenGenehmigt` (§ 4 Abs 4 der Fassung bis 19. 8. 2015, Abs 2 danach): Die Gemeindefarben sind vom Gemeinderat festgesetzt und von der Landesregierung genehmigt. Daten: 2 `ja`, 0 `nein`, 324 `offen`. Wo der Wortlaut den Gemeinderat nicht nennt (z. B. Langau 1981), ist der Satz `offen`
  (kein Verstoß durch Schweigen); bei den drei Kundmachungen, die die Farben aus dem Wappen ableiten (Neumarkt an der Ybbs, Wullersdorf, Pöchlarn), ebenso.

**Hinweise** (`nein` ist auffällig, kein Verstoß):

* `eingangPasst`: Der Eingang nennt für Wappen und Farben den Absatz, den die Fassung am Tag des Bescheids hat (Farben bis 19. 8. 2015 Abs 4, danach Abs 2). Daten: 2 `ja`, 0 `nein`, 324 `offen`.
* `wappenGeltend`, `farbenGeltend`: Je Gemeinde gilt höchstens ein Wappen und ein Farbenbeschluss (später ersetzt früher, als Hinweis sichtbar, nicht als Verstoß). Daten: 325 `ja`, 0 `nein`, 1 `offen` (Drasenhofen ohne Tag des Bescheids); keine Gemeinde kommt zweimal vor.
* `gemeindeBesteht`: Abgleich mit der Gemeindeliste der Statistik Austria (Stand 1. 1. 2026, früher 2011 und 2014). 301 `ja`, 2 `nein` (Neudorf bei Staatz, Weißenkirchen an der Perschling: zusammengelegt oder umbenannt), 23 `offen` (nicht eindeutig zugeordnet, nie geraten; siehe unten).
* `gemeindeImTitel`: Die Gemeinde im Wortlaut ist die im Kurztitel und im Langtitel. 308 `ja`, 18 `nein` (Schreibweisen, siehe unten).
* `aktWieTitel`: Langtitel und Wortlaut nennen dieselbe Art des Wappenakts. 323 `ja`, 2 `nein` (Hennersdorf: ‚Bildung‘ gegen ‚verliehen‘; Rabenstein an der Pielach: ‚Änderung‘ gegen ‚verliehen‘), 1 `offen`.

**Konsistenz des Bestands** (`nein` ist ein Datenfehler, **keine Rechtssätze**; Regressionsschutz des Erzeugers): `bescheidVorTitelTag` (148 `ja`, 1 `nein`, 177 `offen`), `inkraftNachBescheid` (325 `ja`, 1 `offen`), `bescheidVorKundmachung` (2 `ja`, 324 `offen`).

Dazu Theoreme über die Fassungen (Lückenlosigkeit, Grenzen 31. 12. 2014 / 1. 1. 2015 / 19.–20. 8. 2015, Absätze), den Bestand (keine Gesetzesnummer, Dokumentnummer oder Gemeinde doppelt) und den Tag der Kundmachung; **für jede Prüffunktion eine Gegenprobe** mit einer erfundenen Kundmachung
(`muster`), die `ja`, `nein` und `offen` und die Grenzen jeder Fassung zeigt (31. 12. 2014, 1. 1. 2015, 19. und 20. 8. 2015, ein Tag davor und danach bei den Tagen). Keine RIS-Nummern einzelner Instanzen im Prüfmodul (die Instanzen sind mit dem Namen der Gemeinde benannt); `ort` ist der Kurztitel ohne ‚Wappen Gemeindefarben ‘, nicht geraten.

## Lücken, Doppelte, Auffälligkeiten

Nichts davon ist bestätigt (kein Abgleich mit dem gedruckten Landesgesetzblatt, das für die Loseblattfassung nicht im Netz liegt); **nichts wurde als Fehler im RIS gemeldet** und keine Seite unter `site/ris-abweichungen/` angelegt.

* **Keine Doppelten:** Alle 326 Gemeinden kommen genau einmal vor, auch nach Gesetzesnummer und Dokumentnummer des Kopfs.
* **Namen im Wortlaut anders als im Kurztitel (18, Kandidaten für Schreibfehler im RIS, ungeprüft):** Groß-Schweinbarth/Großschweinbarth, Furth an der Triesting/Furth a. d. Triesting, Pertenschlag-Melon Altmelon/Pertenschlag-Melon, St. Margarethen an der Sierning/St. Margarethen a. d. Sierning,
  Trautmannsdorf an der Leitha/Trautmannsdorf, Schwadorf an der Fischa/Schwadorf, Weissenbach an der Triesting/Weißenbach, Pfaffenschlag bei Waidhofen an der Thaya/Pfaffenschlag, Weißenkirchen an der Perschling/Weißenkirchen a.d. Perschling, St. Martin-Karlsbach/St.Martin-Karlsbach,
  Groß-Gerungs/Groß Gerungs, Altenmarkt an der Triesting (im Wortlaut ‚Altenmarkt an derTriesting‘, ein fehlendes Leerzeichen), Gerasdorf/Gerasdorf bei Wien, Schwarzenbach/Pielach, Kirchschlag/Bucklige Welt, **Priglitz (Kurztitel) gegen Prigglitz (Wortlaut)**, Mitterbach/Erlaufsee, Ellend/Haslau-Maria Ellend.
  Priglitz/Prigglitz und das fehlende Leerzeichen sind die wahrscheinlichsten Schreibfehler; ob sie am Landesgesetzblatt so stehen, ist **nicht geprüft** (Kandidaten, erst nach Prüfung am gedruckten Stück zu melden).
* **Tag im Langtitel anders als der Tag des Bescheids (6):** Jedenspeigen (Titel 29. 4. 1975, Bescheid 27. 4. 1975), Sitzenberg-Reidling (22. 2. 1977 / 21. 11. 1975), Gießhübl (15. 2. 1977 / 14. 10. 1976), Nappersdorf-Kammersdorf (28. 6. 1977 / 21. 4. 1977), Dorfstetten (29. 1. 1980 / 12. 12. 1979),
  **Mitterndorf an der Fischa (Titel 3. 11. 1981 vor dem Bescheid 9. 11. 1981, `bescheidVorTitelTag` `nein`)**. Der Tag im Langtitel ist der Tag der Kundmachung der Landesregierung, der dem Bescheid folgen kann; bei Mitterndorf liegt er davor (Datenfehler oder Schreibfehler im RIS, ungeprüft).
* **Rabenstein an der Pielach:** Langtitel ‚Änderung des Wappens und der Gemeindefarben‘, Wortlaut ‚verliehen‘ mit einem vierten Absatz (‚Durch diese Verteilung wird das … verliehene Gemeindewappen verbessert‘); Farben ‚§ 4 Abs. 3‘ der Gemeindeordnung ohne Jahr. Kein Verstoß, nur auffällig. Hennersdorf: Langtitel ‚Bildung‘, Wortlaut ‚verliehen‘.
* **Drasenhofen:** der Wortlaut nennt keinen Bescheid; Bescheid-, Titel- und Kundmachungstag fehlen (`none`).
* **Gemeinde nicht eindeutig zugeordnet (23, `gemeindeBesteht` `offen`):** Groß-Schweinbarth, Irnfritz, Nußdorf an der Traisen, Traunstein, Furth an der Triesting, Grünau, Pertenschlag-Melon Altmelon, Gartenbrunn, St. Margarethen an der Sierning, Trautmannsdorf an der Leitha, Weissenbach an der Triesting,
  Pfaffenschlag bei Waidhofen an der Thaya, St. Martin-Karlsbach, Groß-Engersdorf, Stratzing-Droß, Altenmarkt an der Triesting, Rossatz, Kleinneusiedl, Götzendorf, Wimpassing, Zeiselmauer, Erlach, Etsdorf-Haitzendorf (Schreibweise, Kurzform oder frühere Gemeinde; nicht geraten).

## Karte

Die Gruppenseite zeigt die Niederösterreich-Karte (Typ `gemeinden`, Titel ‚Wappen Gemeindefarben X‘ → Gemeinde im Titel, Punkte statt Wappenbilder, Farben nur über CSS-Variablen mit `light-dark()`); sie ist unverändert (ihre Daten und die aller anderen Gruppen sind **byte-gleich** vor und nach meinen Änderungen:
`tools/gesetzesgruppen.py --daten` für alle Gruppen verglichen, nur die Daten der Wappen-Gruppe selbst haben sich geändert: Rechtsgrundlage). **316 von 326 sind einer Gemeinde zugeordnet**, 10 nicht, weil Statistik Austria für den Namen weder eine heutige noch eine frühere Gemeinde noch eine
eindeutige Ortschaft in Niederösterreich führt: Ellend, Etsdorf-Haitzendorf, Gartenbrunn, Groß-Engersdorf, Grünau (mehrere Ortschaften), Kleinneusiedl, Pertenschlag-Melon Altmelon, Priglitz, Schwadorf an der Fischa, Stratzing-Droß. Sie stehen auf der Seite unter ‚Nicht zugeordnet‘.
`site/gruppen-geo.json` ist mit denselben Datensätzen (`~/scratch/strassen-orte/roh/`, Stand 1. 1. 2026, 2014 und 2011) **neu erzeugt und byte-gleich** zur vorhandenen Datei; es gab nichts nachzuziehen und nichts herunterzuladen.

## Prüfungen

Einzeln gelaufen (kein Gate, kein Vollbau, kein `npm run build`):

| Prüfung | Ergebnis |
|---|---|
| `lake build AustrianLawLean.Gruppen.Gemeindewappen` | ✔, unter 1 s |
| `lake build AustrianLawLean.Gruppen.GemeindewappenDaten` | ✔, unter 2 s |
| `lake build AustrianLawLean.Gruppen.GemeindewappenPruefung` | ✔, 25 bis 34 s (ganze Kette 28 bis 36 s, während anderes lief) |
| `python3 tools/zitate.py` (drei Module, online gegen alle 652 RIS-Dokumente und die Fassungen von § 4; danach offline nach den letzten Änderungen) | ✔ „OK: Zitate“ |
| `python3 tools/hinweise.py` (drei Module) | ✔ 0 Fehler, 0 Hinweise |
| `verify/test_gruppen_formal.py` / `verify/test_gesetzesgruppen.py` / `verify/test_ris.py` | 150 / 65 / 87 Tests ✔ |
| `python3 tools/gruppen_formal.py --pruefen` | ✔ (Datei stimmt mit der erzeugten Fassung überein) |
| `python3 tools/gruppen_erfasst.py` | `gemeindewappen-noe`: 326 Instanzen, 652 Dokumente |
| `python3 tools/module_erzeugen.py --pruefen` | ✔ (2768 Module) |
| `bash verify/check_sources.sh` | ✔ |
| `python3 verify/hash_gate.py` | ✔ |
| `python3 tools/stand_daten.py pruefen` | ✔ (745 Dateien) |
| `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by` | keine |

**Kernel und Zeichenketten.** Der Vergleich jedes Paars von Zeichenketten (`List.eraseDups`, die Suche nach der Gemeinde in `wappenGeltend`) war bei 326 Kundmachungen im Kernel zu teuer („excessive memory consumption“). Gelöst durch eine Zahl je Gemeinde (`ortNr`, die Zeichen als Ziffern zur Basis 1114112;
verschiedene Namen haben verschiedene Zahlen), die das Prüfmodul gegen `zahl ort` prüft (alle 326), und durch eine nach Zahlen geordnete Prüfung auf Doppelte; `String.foldl` ist im Kernel nicht auswertbar (Wohlfundierung), `String.toList.foldl` schon. `wappenGeltend` und `farbenGeltend` durchsuchen für jede Kundmachung die ganze Liste (326 mal 326); der Speicher des Kernels wächst dabei mit der Zahl der Schritte und blieb auch mit einem Durchgang (`andere` als Faltung) bei 2 GB, deshalb stehen die Sätze je für eine Hälfte der Daten (163 Kundmachungen gegen die ganze Liste), je Theorem unter 1,5 GB. Das Prüfwerkzeug `tools/mutiere.py` übersetzt mit `-M 2048`.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/Gemeindewappen.lean --saetze-in AustrianLawLean/Gruppen/GemeindewappenPruefung.lean --mut ~/scratch/mut/gw -j 2` (Schema; nach `lake build` der Prüfung, `-M 2048`):
**129 Mutanten, 123 gültig, 120 getötet, 3 überlebt, 6 ungültig** (Fehler in einer Definition, zählen nicht). Definitionen ohne Killer: keine. Sätze ohne brechenden Mutanten: 1 von 27 (`kundmachung_daten`).

* **Die drei Überlebenden sind äquivalent:** Sie ändern in `andere` die Zähler für spätere, gleichzeitige und unklare Kundmachungen derselben Gemeinde um eins (`+ 1` zu `+ 2`). Ausgewertet wird nur, ob ein Zähler größer als 0 ist (`wappenGeltend`, `farbenGeltend`); die Zahl selbst hat keine Bedeutung.
  (Statt zu begründen, hätte `andere` auf Wahrheitswerte umgestellt werden können; das hätte den Lauf, rund 35 Minuten, wiederholt.)
* **`kundmachung_daten`** prüft Daten (Tag der Kundmachung der zwei Kundmachungen, Beleg, Loseblatt), keine Definition des Schemas: ein Mutant des Schemas kann ihn nicht brechen. Er ist an den Handmutanten (unten) gebunden: `weiden-kundmachung-vor-bescheid` und `kundmachung-ohne-beleg` brechen ihn.
* **Sechs ungültige Mutanten** betreffen `fassungAm`, `Kundmachung.fassung`, `Kundmachung.fassungKundmachung` und `Kundmachung.farbenOrdnung` (reine Verkettungen von `find?`, `bind` und `orElse`, deren Mutanten nicht übersetzen). Ihr Verhalten bindet `fassung_grenzen` über die Fassungen und die Gegenproben
  (jede Grenze von 31. 12. 2014, 1. 1. 2015, 19. und 20. 8. 2015).

**Handmutanten der Daten** (eine Instanz ändern, Daten und Prüfung gegen eine Kopie übersetzen; `~/scratch/mut/gw-hand`): **12 von 12 getötet.**

| Mutant | gebrochene Sätze |
|---|---|
| Raasdorf: Eingang Abs 2 statt Abs 1 beim Wappen | `eingang_passt_daten` |
| Raasdorf: Organ nicht die Landesregierung | `wappen_organ_daten`, `farben_genehmigt_daten`, `bestand_vollstaendig` |
| Weiden an der March: Bescheid 2014 (keine Fassung) | `wappen_organ_daten`, `farben_genehmigt_daten`, `eingang_passt_daten` |
| Weiden an der March: Kundmachung vor dem Bescheid | `bescheid_vor_kundmachung_daten`, `kundmachung_daten` |
| Raasdorf: Gemeinderat im Farbensatz nicht genannt | `farben_genehmigt_daten` |
| Eichgraben (1972): Bescheid 2016 | `wappen_organ_daten`, `farben_genehmigt_daten`, `bescheid_vor_titel_tag_daten`, `inkraft_nach_bescheid_daten` |
| Mitterndorf an der Fischa: Tag im Langtitel nach dem Bescheid | `bescheid_vor_titel_tag_daten` |
| Neudorf bei Staatz: Gemeinde besteht heute | `gemeinde_besteht_daten` |
| Hennersdorf: Langtitel und Wortlaut dieselbe Art | `akt_wie_titel_daten` |
| Eichgraben ein zweites Mal (andere Nummern) | zahlreiche (u. a. `gemeinden_eindeutig`, beide `farben_geltend_…`) |
| Raasdorf: Tag der Kundmachung ohne Beleg | `kundmachung_daten` |
| Drasenhofen: Tag des Bescheids ergänzt | `wappen_geltend_erste_haelfte`, `farben_geltend_erste_haelfte`, `inkraft_nach_bescheid_daten` |

Die Daten selbst (`GemeindewappenDaten.lean`) sind nicht mit `tools/mutiere.py` mutiert (Stichprobe nur auf Wunsch).

## Nicht geprüft

* **Kein Abgleich mit dem gedruckten Landesgesetzblatt** (Loseblattfassung, nicht im Netz): alle Auffälligkeiten sind Kandidaten, keine bestätigten Fehler; keine Meldung, keine Seite unter `site/ris-abweichungen/`.
* **Das Recht vor dem 1. 1. 2015** (Gemeindeordnung 1965, ältere Fassungen der Gemeindeordnung 1973, Wappenrecht und Wappenurkunden): nicht im RIS, die Rechtssätze sind dort `offen`; ebenso, ob die Voraussetzungen vorlagen (Antrag des Gemeinderats, Heraldik, Verwechselbarkeit) und ob die Gemeinde das Wappen führt.
* **Der Tag der Kundmachung der 324 Loseblatt-Kundmachungen**: `none`, das RIS führt ihn nicht.
* **Der Bestand der Gemeinde**: nur der Abgleich mit der Gemeindeliste, keine Gemeindefusionen und Namensänderungen im Einzelnen.
* **Der Webbau** (`npm run build`, Astro): nicht gelaufen. Die Seiten-Codes (`web/`, `tools/gesetzesgruppen.py`, `site/style.css`) sind unverändert; die Daten der Seite sind in `verify/test_gesetzesgruppen.py` (65 Tests) geprüft. Kein `web/.daten`, kein `web/dist` angelegt.
* Kein Gate, kein Vollbau, keine Mutation der Daten-Instanzen (Stichprobe von Hand, siehe unten).
