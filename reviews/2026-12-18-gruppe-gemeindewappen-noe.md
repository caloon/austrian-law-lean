# Gruppe „Gemeindewappen und Gemeindefarben in Niederösterreich“ formal erfasst: Bericht (18. 12. 2026)

Branch `gruppe-gemeindewappen-noe` (Worktree `austrian-law-lean-gw`), lokal committet, nicht gepusht. Gruppe `gemeindewappen-noe` (Landesrecht Niederösterreich): **333 Kundmachungen** der NÖ Landesregierung, mit denen eine
niederösterreichische Gemeinde ein Wappen verliehen (oder bestätigt) und die Gemeindefarben genehmigt bekommt (326 mit dem Kurztitel ‚Wappen Gemeindefarben …‘, sieben mit anderem Kurztitel). Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen,
siehe „Prüfungen“. Issue #1143 ist nicht geändert. An die Betreiber des RIS wurde nichts gemeldet; es gibt keine Seite unter `site/ris-abweichungen/`.

Der erste Stand (Commit ea81e225, 326 Kundmachungen) wurde reviewt (`reviews/2026-12-18-gruppe-gemeindewappen-noe-review.md`); der Abschnitt „Review und Fix“ am Ende sagt, was daraufhin geändert wurde. Dieser Bericht beschreibt den Stand **nach** dem Fix; wo der erste Stand etwas Falsches behauptet hat, steht es dort.

## Was die Gruppe ist

**Bestand.** Die Gruppe ist der Bestand des konsolidierten Landesrechts Niederösterreich im RIS (App `LrKons`, Grundlage von `site/umfang.json`), der Kundmachungen über Wappen und Gemeindefarben einer Gemeinde enthält: **333 Kundmachungen**, je zwei RIS-Dokumente (Kopf `§ 0` und `Art. 1`), zusammen 666 Dokumente.
326 haben den Kurztitel ‚Wappen Gemeindefarben …‘ (Titelregel); sieben haben einen anderen und stehen in `site/gesetzesgruppen.json` unter `regel.liste` (Gesetzesnummern): ‚Wappen Mistelbach‘ (20000154), ‚Wappen Neustadtl an der Donau‘ (20000184), ‚Gemeindefarben Aspang-Markt‘ (20000237), ‚gebessertes Gemeindewappen Reichenau an der Rax‘ (20000434)
und die drei Verleihungen ‚Verleihung eines Gemeindewappens und die Genehmigung der Gemeindefarben für die … Gemeinde …‘ für Hohenruppersdorf (2021, 20001313), Groß-Enzersdorf (2023, 20001382) und Glinzendorf (2025, 20001461). Mistelbach und Reichenau betreffen nur das Wappen, Aspang-Markt nur die Gemeindefarben.
Die Gruppe ist **keine vollständige Liste der Wappenverleihungen in Niederösterreich**: Eine Gemeinde, deren Kundmachung das RIS nicht als eigene Vorschrift führt, fehlt (Kopf von `Gemeindewappen.lean`); Gablitz (LGBl. 1210/45-0) steht im LrKons, aber nicht im Altbestand `LgblNO` (siehe unten).

**Rechtsgrundlage** ist § 4 der NÖ Gemeindeordnung 1973 (Gesetzesnummer `20000105`): das Wappen (Verleihung durch die Landesregierung auf Antrag des Gemeinderats), die Kundmachung im Landesgesetzblatt, die Gemeindefarben (Festsetzung durch den Gemeinderat, Genehmigung der Landesregierung).
Drei Fassungen sind im RIS belegt (Abfragen vom 18. 12. 2026), alle im Kopf von `Gemeindewappen.lean` mit den wörtlichen Absätzen zitiert (mit […] für Auslassungen):

| Fassung | gilt | Quelle | Wappen / Kundmachung / Farben |
|---|---|---|---|
| `LRNI_2007084` bis `LRNI_2014039` (elf Gesamttextstufen 1000-13 bis 1000-23, **wortgleich** in § 4) | 25. 10. 2007 bis 31. 12. 2014 | Altbestand des Landesgesetzblatts (`LgblNO`) | Abs 1 / Abs 2 / Abs 4 |
| `LNO40001669` | 1. 1. bis 19. 8. 2015 | `LrKons` | Abs 1 / Abs 2 / Abs 4 |
| `LNO40015490` | ab 20. 8. 2015 | `LrKons` | Abs 1 (beides) / Abs 2 (Farben) |

Die Stufe 1000-13 ist der Gesamttext vom 25. 10. 2007; die Kundmachung LGBl. Nr. 108/2015 (Februar 2015) zitiert noch „LGBl. 1000-23“, also gab es zwischen 1000-23 und 1. 1. 2015 keine weitere Stufe. Die elf Stufen und die Fassung `LNO40001669` haben für § 4 denselben Wortlaut (1050 Zeichen, nachgeprüft).
Im `stand/` (`stand/NOe-GemO-1973-20000105.json`, über `tools/stand_patch.py`) stehen jetzt alle zwölf unter `historisch`. **Vor dem 25. 10. 2007 führt das RIS keine Fassung** (Gemeindeordnung 1965, ältere Stufen der Gemeindeordnung 1973): dort bleibt alles `offen`.

**Folge: die meisten Rechtssätze sind `offen`.** Von den 333 Kundmachungen haben **17** einen Bescheid ab dem 25. 10. 2007 (12 Loseblatt-Kundmachungen 2008 bis 2014, Ottenthal bis Münichreith-Laimbach, und die fünf Kundmachungen ab 2017: Raasdorf, Weiden an der March, Hohenruppersdorf, Groß-Enzersdorf, Glinzendorf). Nur bei ihnen sind die Rechtssätze `ja`; bei den übrigen 316 sind sie `offen`, **nie `nein`**
(Schweigen des RIS ist kein Verstoß; ein Rechtssatz liefert in dieser Gruppe nie `nein`, Kopf von `Gemeindewappen.lean`).

## Aufbau

* `AustrianLawLean/Gruppen/Gemeindewappen.lean`: Schema (`Ordnung`, `Fundstelle`, `Bezeichnung`, `Akt`, `FarbenAkt`, `GemeindeStatus` mit `umbenannt`, `Umbenennung`, `Eingang`, `Kundmachung`), die Norm in ihren **drei** Fassungen (`Fassung`, `fassungen`, `fassungAm`), Belege im Kopf, Prüffunktionen. Baut in unter 1 s.
* `AustrianLawLean/Gruppen/GemeindewappenDaten.lean`: 333 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe gemeindewappen-noe` (nicht von Hand). Baut in 2 s.
* `AustrianLawLean/Gruppen/GemeindewappenPruefung.lean`: Theoreme mit `decide +kernel` über die Fassungen (Lückenlosigkeit, Grenzen), den Bestand (Nummern, Gemeinden, Vollständigkeit, Gegenprobe der Prüfung auf Doppelte), die Daten (Tag der Kundmachung, Umbenennungen) und **alle Sätze über die ganze Liste** (siehe „Sätze“), dazu Gegenproben. Baut in rund 12 s (höchstens 1,1 GB); der erste Stand brauchte 25 bis 34 s und hatte die Hälften-Theoreme.
* `tools/gruppen_formal.py`: Abschnitt „Gemeindewappen“ (`gw`, `gw_eingang`, `gw_beschreibung`, `gw_titel_teile`, `gw_gemeinde_status`, `gemeindewappen_lean`; `Quelle.lgblno_wappen`, `Quelle.lgblno_gemo`, `Quelle.lgblno_text`); `GRUPPEN` und `--pruefen` kennen die Gruppe. `verify/test_gruppen_formal.py` (155 Tests, 16 für diese Gruppe, alle mit im Speicher gehaltenem `LgblNO`: kein Zugriff auf den Zwischenspeicher), `verify/test_gesetzesgruppen.py` (66).
* `tools/gesetzesgruppen.py`: `gw_suchen` (**gemeinsame Zuordnung Gemeinde ↔ Ort für Status und Karte**), Tafel `GW_ZUORDNUNG`, `gemeindewappen_instanzen` (die Karte liest die Gemeinde aus den Instanzen); `tools/zitate.py` erkennt `LRNI_…`-Nummern des Altbestands.
* `stand/NOe-GemO-1973-20000105.json`, `site/gesetzesgruppen.json` (`regel.liste`, `ort_muster` als Liste, `rechtsgrundlagen`), `AustrianLawLean.lean` und `site/module.md` (von `tools/module_erzeugen.py`).

## Instanzen (333)

Eine Instanz ist eine Kundmachung: Kurztitel, Teil vor dem Namen (`titelVor`) und Gemeinde nach dem Kurztitel (`ort`), Fundstelle im Landesgesetzblatt, Tag im Langtitel, Tag des Bescheids laut Wortlaut, **Tag der Kundmachung (Ausgabetag) mit Beleg und Stücknummer**, Inkrafttreten im RIS, Gemeinde, Bezeichnung (Gemeinde 225, Marktgemeinde 98, Stadtgemeinde 10),
Art des Wappenakts, Rechtsgrundlage laut Eingang, Beschreibung des Wappens und Gemeindefarben (wörtlich, nur die Anführungszeichen des RIS gerade), Umbenennung, früherer Bescheid.

**Tag der Kundmachung (Ausgabetag): 332 von 333.** Die Loseblatt-Fundstellen (‚LGBl. 1210/1-0‘) stehen im RIS im Altbestand `LgblNO` mit **Ausgabedatum und Stücknummer** (327 Kundmachungen, Beleg ‚RIS (LgblNO)‘; das Stück kann einen Buchstaben haben, ‚22b‘); die fünf Kundmachungen mit Nummer (Raasdorf, Weiden an der March, Hohenruppersdorf, Groß-Enzersdorf, Glinzendorf: ‚LGBl. Nr. 56/2017‘) im Kopf des Landesgesetzblatts ‚LgblAuth‘ (Beleg ‚RIS (LgblAuth)‘).
**`none` nur bei Gablitz** (LGBl. 1210/45-0): die Titelsuche in `LgblNO` findet es nicht. **Inkrafttreten im RIS = Ausgabetag + 1 Tag bei 330 von 332** (Ausnahmen: Prellenkirchen und Schwarzenbach, siehe „Auffälligkeiten“; Gablitz ohne Ausgabetag): das Inkrafttreten im RIS ist bei den Loseblatt-Kundmachungen also **doch ein Rechtsdatum** (Folgetag der Ausgabe),
nur die Norm dafür wurde nicht geprüft; `inkraftFolgetag` ist deshalb ein Hinweis auf die Konsistenz, kein Rechtssatz. Der erste Stand hatte das Gegenteil behauptet („Tag der Eintragung, bei 324 kein Ausgabetag“); das war falsch (Review M1).

Was sonst fehlt, ist immer `none`, nie geraten:

* **Tag des Bescheids: bei 1 `none`** (Drasenhofen: der Wortlaut nennt keinen Bescheid). **Tag im Langtitel: bei 181 `none`** (‚Kundmachung über …‘ ohne Tag).
* **Eingang (Rechtsgrundlage laut Wortlaut):** Wappen: 313 Gemeindeordnung 1973 Abs 1 (3 davon ‚in sinngemäßer Anwendung‘, die bestätigten Wappen), 15 Gemeindeordnung 1965 Abs 1, 5 ohne Eingang (kein § 4 im ersten Absatz oder keine Wappenverleihung). Farben und Kundmachung wie im ersten Stand, mit den sieben neuen.
* **Eingang der Kundmachung (‚verlautbart gemäß § 4 Abs. 2 …‘):** 181 haben ihn in der Präambel.
* **Bezirk:** 190 Wortlaute nennen ihn, 143 nicht.
* **Gemeinde heute** (Statistik Austria, Stand 1. 1. 2026, früher 2014 und 2011): 323 `heute`, 2 `umbenannt`, 8 `unbekannt` (Irnfritz, Grünau, Gartenbrunn, Stratzing-Droß, Rossatz, Zeiselmauer, Erlach, Etsdorf-Haitzendorf: Schreibweise, Kurzform oder Ortschaft statt Gemeinde; nicht geraten).
* **Umbenennungen** (im RIS belegt, am 18. 12. 2026 nachgelesen): Weißenkirchen an der Perschling → **Perschling** (LGBl. Nr. 108/2015, in Kraft 1. 12. 2015, Bescheid vom 10. 2. 2015) und Neudorf bei Staatz → **Neudorf im Weinviertel** (LGBl. Nr. 33/2019, in Kraft 30. 4. 2019, Bescheid vom 26. 4. 2019). Sie sind als `umbenannt` mit neuem Namen, Nummer, Jahr und Inkrafttreten erfasst
  (nicht mehr als „Gemeinde besteht nicht“).
* **Früherer Bescheid:** Rabenstein an der Pielach (Bescheid 14. 4. 1982) nennt ein früheres Wappen, das im Bestand fehlt.

## Sätze (Gemeindewappen und Gemeindefarben)

Jeder Satz sagt in der Datei, welche Art er ist (`nein` bedeutet je Art etwas anderes; Kopf von `Gemeindewappen.lean`).

**Rechtssätze** (kein `nein`; die Fassung gilt am Tag des Bescheids, sonst `offen`):

* `wappenOrgan` (§ 4 Abs 1 aller drei Fassungen): Daten **17 `ja`, 0 `nein`, 316 `offen`**. Wo der Wortlaut die Landesregierung als Organ nicht nennt, ist der Satz `offen`.
* `farbenGenehmigt` (§ 4 Abs 4, ab 20. 8. 2015 Abs 2): **17 `ja`, 0 `nein`, 316 `offen`**. Wo der Wortlaut den Gemeinderat nicht nennt, ist der Satz `offen` (Schweigen ist kein Verstoß).

**Hinweise** (`nein` ist auffällig, kein Verstoß):

* `eingangPasst`: Wappen, Farben und Kundmachung nennen den Absatz, den die Fassung am Tag des Bescheids (bzw. der Kundmachung) hat. **17 `ja`, 0 `nein`, 316 `offen`.** Der Satz ist strenger als im ersten Stand: `nein` bei **irgendeinem** falschen Absatz, `ja` nur, wo alle genannten Absätze stimmen, `offen` wo ein genannter nicht prüfbar ist; die Kundmachung (`kundEingang`) wird gegen die Fassung am Tag der Kundmachung geprüft.
* `fruehereVorhanden`: Nennt der Wortlaut einen früheren Bescheid (`fruehererBescheid`), so ist dazu ein Eintrag im Bestand. **0 `ja`, 1 `nein` (Rabenstein: die Lücke), 332 `offen`.** Das ersetzt die beiden Sätze `wappenGeltend` und `farbenGeltend`, die im Bestand leer erfüllt waren (keine Gemeinde kommt zweimal vor; das beweist schon `gemeinden_eindeutig`).
* `gemeindeBesteht`: Abgleich mit der Gemeindeliste (siehe oben): **325 `ja`** (323 heute, 2 umbenannt nach dem Bescheid), 0 `nein`, 8 `offen`.
* `gemeindeImTitel`: Die Gemeinde im Wortlaut ist die im Kurztitel und im Langtitel: 314 `ja`, 19 `nein` (Schreibweisen, siehe unten), 0 `offen`.
* `aktWieTitel`: Langtitel und Wortlaut nennen dieselbe Art des Wappenakts: 329 `ja`, 2 `nein` (Hennersdorf ‚Bildung‘; Rabenstein ‚Änderung‘), 2 `offen` (Aspang-Markt: nur Farben; Aspangberg-St. Peter: der Langtitel nennt keine Art).
* `wappenGeltend`, `farbenGeltend`: weiter vorhanden, im Bestand **leer erfüllt** (keine Gemeinde hat zwei Kundmachungen, `gemeinden_eindeutig`), im Kopf so gekennzeichnet. Es gibt **keinen Satz über die Daten** mehr (die vier Hälften-Theoreme sind weg); nur Gegenproben (`wappen_geltend_gegenproben`, `farben_geltend_gegenproben`) zeigen, dass die Prüfung bei zwei Kundmachungen derselben Gemeinde `nein` liefert.

**Konsistenz des Bestands** (`nein` ist ein Datenfehler oder ein Befund über das Landesgesetzblatt, **keine Rechtssätze**): `bescheidVorTitelTag` (151 `ja`, 1 `nein`, 181 `offen`), `inkraftNachBescheid` (332 `ja`, 1 `offen`), `bescheidVorKundmachung` (330 `ja`, 1 `nein` Schwarzenbach, 2 `offen` Drasenhofen und Gablitz), `inkraftFolgetag` (330 `ja`, 2 `nein`: Prellenkirchen, Schwarzenbach; 1 `offen`: Gablitz).

Dazu Theoreme über die Fassungen (Lückenlosigkeit, Grenzen 24. 10. 2007 / 25. 10. 2007 / 31. 12. 2014 / 1. 1. 2015 / 19.–20. 8. 2015, Absätze), den Bestand (keine Gesetzesnummer, Dokumentnummer oder Gemeinde doppelt; `ortNr = zahl ort` für alle 333), die Umbenennungen und den Tag der Kundmachung; **für jede Prüffunktion eine Gegenprobe** mit einer erfundenen Kundmachung (`muster`),
die `ja`, `nein` und `offen` und die Grenzen jeder Fassung zeigt. Keine RIS-Nummern einzelner Instanzen im Prüfmodul (die Instanzen sind mit dem Namen der Gemeinde benannt).

**Ehrlich zu den Datenfeldern:** Nicht jedes Datenfeld hat einen Satz. Ohne Satz und nur ausgewiesen sind: `bezirk` (kein Rechtssatz, nur Auskunft), `farben` (Text, gleiche Zeichenkette wie im Wortlaut, nur über die Beschreibung des Erzeugers gesichert; der Abgleich mit LgblNO in der Review fand alle 322 Farben gleich), `beschreibung`, `zusatz` und `titel`. Das Prüfmodul sichert die **Struktur** (Fassungen, Bescheid ↔ Kundmachung ↔ Inkrafttreten, Eingang,
Gemeinde, Status, Umbenennung), nicht den Wortlaut der Beschreibung; der steht im RIS und ist mit `tools/zitate.py` an die zitierten Stellen gebunden, aber nicht je Instanz.

## Auffälligkeiten (RIS-Kandidaten, nichts gemeldet)

Alle folgenden Funde sind **Kandidaten**; nichts davon ist am gedruckten Landesgesetzblatt (Loseblattfassung, nicht im Netz) geprüft. **Keine Meldung an das RIS oder sonst jemanden, keine Seite unter `site/ris-abweichungen/`;** Harald entscheidet. Der Vergleich ist der der beiden Abschriften im RIS: `LrKons` (konsolidiert, das die Gruppe liest) und `LgblNO` (Altbestand des Landesgesetzblatts, am 18. 12. 2026 abgerufen).

| Gemeinde | `LrKons` | `LgblNO` | Einordnung |
|---|---|---|---|
| **Priglitz** (20000324) | Kurztitel ‚Wappen Gemeindefarben **Priglitz**‘ (Wortlaut: Prigglitz) | Titel und Text ‚Gemeinde **Prigglitz**‘ (LRNI_1991113, Stück 113/1991, 4. 10. 1991) | **Schreibfehler nur im Kurztitel des LrKons** (Kandidat) |
| **Altenmarkt an der Triesting** (20000250) | Wortlaut ‚Marktgemeinde Altenmarkt an **derTriesting**‘ (fehlendes Leerzeichen) | Titel und Text ‚Altenmarkt an der Triesting‘ (LRNI_1983123, Stück 123/1983, 14. 10. 1983) | **Fehler nur in der LrKons-Abschrift** (Kandidat); ähnliche fehlende Leerzeichen (‚1983,II/1‘, ‚Gemeindeordnung1973‘) auch in Altenmarkt und Prellenkirchen |
| **Hennersdorf** (20000307) | Langtitel ‚über die **Bildung** eines Wappens‘ (Wortlaut ‚verliehen‘) | Titel ‚Verleihung‘ (LRNI_1981077, Stück 77/1981, 26. 6. 1981) | **Abweichung nur im LrKons-Langtitel** (Kandidat); `aktWieTitel` `nein` ist ein Befund über das LrKons |
| **Schwarzenbach** (1212/5-0, 20000357) | Bescheid 11. 4. 1988, Inkrafttreten 26. 5. 1988 | Ausgabe **31. 3. 1988** (Stück 48), Bescheid 11. 4. 1988 | Ausgabetag vor dem Bescheid: **einer der beiden Tage ist falsch** (im LGBl selbst oder in der Abschrift; vermutlich der Ausgabetag, denn das nächste Stück 49 hat 25. 5. 1988); `bescheidVorKundmachung` `nein`, `inkraftFolgetag` `nein` |
| **Prellenkirchen** (20000314) | Inkrafttreten **11. 8. 1981** (Bescheid 23. 6. 1981) | Ausgabe **8. 10. 1981** (Stück 121), Bescheid 23. 6. 1981 | Inkrafttreten im RIS liegt **vor** der Ausgabe (kein Folgetag, 9. 10. 1981 erwartet): Kandidat für einen Eintragungsfehler; `inkraftFolgetag` `nein` |
| **Mitterndorf an der Fischa** (20000321) | Titel 3. 11. 1981, Bescheid 9. 11. 1981 | Stück 2/1982 (15. 1. 1982): **derselbe Widerspruch im Text** | **steht schon im Landesgesetzblatt**, kein RIS-Fehler; `bescheidVorTitelTag` `nein` ist ein Befund über das LGBl |
| **Rabenstein an der Pielach** | Titel ‚Änderung‘, Wortlaut ‚verliehen‘, Farben ‚§ 4 Abs. 3‘ (ohne Jahr), früherer Bescheid vom 14. 4. 1982 | im LgblNO gleich | im **LGBl selbst**; § 4 Abs 3 betrifft nach dem Gesamttext den Gebrauch des Wappens, nicht die Farben (Abs 4): ein Fehler des Kundmachenden. Das frühere Wappen vom 14. 4. 1982 ist im Bestand nicht (`fruehereVorhanden` `nein`, Lücke) |
| **Aspangberg-St. Peter** | Langtitel nennt keine Art des Wappenakts | – | `aktWieTitel` `offen` |
| **Drasenhofen** | Wortlaut nennt keinen Bescheid | – | Bescheid-, Titel- und Kundmachungstag fehlen teilweise (`none`) |

Außerdem ein Vergleich der Beschreibungen aller 322 Dokumente in der Review (10 Abweichungen, fast alle Kleinigkeiten, jeweils unklar, welche Abschrift stimmt: Sitzenberg-Reidling ‚gevierteter/geviertelter‘, Wieselburg, Lichtenwörth, Gresten-Land, St. Georgen an der Leys, Hernstein ‚silbener/silberner‘, Waldkirchen an der Thaya, Rabenstein, Puchenstuben, Götzendorf);
**Farben, Gemeindenamen und Bescheid-Tage stimmen in allen 322 überein.** Gablitz fehlt in `LgblNO` (Titelsuche 0 Treffer): Kandidat für eine Lücke im Altbestand.

**Namen im Wortlaut anders als im Kurztitel (19):** u. a. Groß-Schweinbarth/Großschweinbarth, Furth an der Triesting/Furth a. d. Triesting, Pertenschlag-Melon Altmelon/Pertenschlag-Melon, Trautmannsdorf an der Leitha/Trautmannsdorf, Schwadorf an der Fischa/Schwadorf, Weissenbach an der Triesting/Weißenbach, Groß-Gerungs/Groß Gerungs,
Gerasdorf/Gerasdorf bei Wien, Schwarzenbach/Pielach, Kirchschlag/Bucklige Welt, Priglitz/Prigglitz, Mitterbach/Erlaufsee, Ellend/Haslau-Maria Ellend; ungeprüft (Kandidaten). **Tag im Langtitel anders als der Tag des Bescheids (6):** Jedenspeigen, Sitzenberg-Reidling, Gießhübl, Nappersdorf-Kammersdorf, Dorfstetten (der Tag im Langtitel ist der Tag der Landesregierung, der dem Bescheid folgen kann) und Mitterndorf an der Fischa (davor, siehe oben).

## Karte

Die Gruppenseite zeigt die Niederösterreich-Karte (Typ `gemeinden`, Punkte statt Wappenbilder, Farben nur über CSS-Variablen mit `light-dark()`). **330 von 333 sind einer Gemeinde zugeordnet**, 3 nicht (Etsdorf-Haitzendorf, Gartenbrunn, Stratzing-Droß: Statistik Austria führt für den Namen weder eine heutige noch eine frühere Gemeinde noch eine eindeutige Ortschaft).
Der erste Stand hatte 316 von 326 (10 nicht zugeordnet) und eine **zweite, abweichende Zuordnung** für Status und Karte; jetzt benutzen beide dieselbe Funktion (`gesetzesgruppen.gw_suchen`), die Karte liest die Gemeinde aus den Instanzen (Kurztitel in `GemeindewappenDaten.lean`, nicht aus dem auf 100 Zeichen gekürzten Titel von `site/umfang.json`).
Neu zugeordnet über die Tafel `GW_ZUORDNUNG` (je mit Beleg und Status): Ellend → Haslau-Maria Ellend, Priglitz → Prigglitz, Schwadorf an der Fischa → Schwadorf, Groß-Engersdorf → Großengersdorf, Kleinneusiedl → Klein-Neusiedl, Pertenschlag-Melon Altmelon → Altmelon, Grünau → Hofstetten-Grünau (Ortschaft im Bezirk St. Pölten, Status `unbekannt`).
`site/gruppen-geo.json` ist unverändert. **Die Daten aller elf anderen Gruppen sind byte-gleich** vor und nach den Änderungen (`tools/gesetzesgruppen.py --daten` für alle Gruppen verglichen); nur `gemeindewappen-noe` ändert sich.

## Prüfungen

Einzeln gelaufen (kein Gate, kein Vollbau, kein `npm run build`):

| Prüfung | Ergebnis |
|---|---|
| `lake build` der drei Gruppenmodule | ✔ (Schema unter 1 s, Daten 2 s, Prüfung rund 12 s, höchstens 1,1 GB) |
| `python3 tools/zitate.py` (drei Module; online, danach `--offline`) | ✔ „OK: Zitate“ (mit `LRNI_…`-Nummern) |
| `python3 tools/hinweise.py` (drei Module) | ✔ 0 Fehler, 0 Hinweise |
| `verify/test_gruppen_formal.py` / `verify/test_gesetzesgruppen.py` / `verify/test_ris.py` | 155 / 66 / 87 Tests ✔ |
| `python3 tools/gruppen_formal.py --pruefen` | ✔ (Datei stimmt mit der erzeugten Fassung überein) |
| `python3 tools/gruppen_erfasst.py` | `gemeindewappen-noe`: 333 Instanzen, 666 Dokumente |
| `python3 tools/module_erzeugen.py --pruefen` | ✔ (2768 Module) |
| `bash verify/check_sources.sh` | ✔ |
| `python3 verify/hash_gate.py`, `python3 tools/stand_daten.py pruefen` | ✔ |
| `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by` | keine |

**Kernel und Zeichenketten.** Der Vergleich jedes Paars von Zeichenketten war im Kernel zu teuer; gelöst durch eine Zahl je Gemeinde (`ortNr`, die Zeichen als Ziffern zur Basis 1114112), die das Prüfmodul gegen `zahl ort` prüft (alle 333). Die Hälften-Theoreme über `wappenGeltend` und `farbenGeltend` (326 mal 326 im Kernel) sind gestrichen: Die Aussage folgt im Bestand aus `gemeinden_eindeutig`; der gehaltvolle Ersatz ist `fruehereVorhanden`. Daher 12 s statt 25 bis 34 s.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/Gemeindewappen.lean --saetze-in AustrianLawLean/Gruppen/GemeindewappenPruefung.lean --mut ~/scratch/mut/gw-fix -j 2` (Schema; nach `lake build` der Prüfung):
**171 Mutanten, 160 gültig, 157 getötet, 3 überlebt, 11 ungültig** (Fehler in einer Definition, zählen nicht). Definitionen ohne Killer: keine. Sätze ohne brechenden Mutanten: 2 von 27 (`kundmachung_daten`, `umbenennungen_daten`; Begründung unten). Das Werkzeug warnt, dass das Zwischenmodul `GemeindewappenDaten` unverändert bleibt (es enthält nur die Liste, keine Sätze und nichts Ausgewertetes).

* **Die drei Überlebenden sind äquivalent** (wie im ersten Stand): Sie ändern in `andere` die Zähler für spätere, gleichzeitige und unklare Kundmachungen derselben Gemeinde um eins; ausgewertet wird nur, ob ein Zähler größer als 0 ist.
* **`kundmachung_daten` und `umbenennungen_daten`** prüfen Daten, keine Definition des Schemas: ein Mutant des Schemas kann sie nicht brechen. Sie sind an die Handmutanten gebunden (m04, m11, m19 brechen `kundmachung_daten`; m08, m15 `umbenennungen_daten`).
* **Elf ungültige Mutanten** betreffen `fassungAm`, `Kundmachung.fassung`, `Kundmachung.fassungKundmachung`, `Kundmachung.farbenOrdnung` und `Kundmachung.kundOrdnung` (reine Verkettungen von `find?`, `bind` und `orElse`, deren Mutanten nicht übersetzen). Ihr Verhalten bindet `fassung_grenzen` und die Gegenproben (jede Grenze von 24./25. 10. 2007, 31. 12. 2014, 1. 1. 2015, 19. und 20. 8. 2015).

**Handmutanten der Daten** (eine Instanz ändern, die drei Module gegen eine Kopie übersetzen; Skript `~/scratch/mut/gw-hand/mutanten.py`): **22 von 22 getötet.**

| Mutant | gebrochene Sätze |
|---|---|
| m01 Raasdorf: Eingang Abs 2 statt Abs 1 beim Wappen | `eingang_passt_daten` |
| m02 Raasdorf: Organ nicht die Landesregierung | `wappen_organ_daten`, `farben_genehmigt_daten`, `eingang_passt_daten`, `bestand_vollstaendig` |
| m03 Weiden an der March: Bescheid 2014 (Fassung 2007–2014, Eingang passt nicht mehr) | `eingang_passt_daten` |
| m04 Weiden an der March: Kundmachung vor dem Bescheid | `kundmachung_daten`, `bescheid_vor_kundmachung_daten`, `inkraft_folgetag_daten` |
| m05 Raasdorf: Gemeinderat im Farbensatz nicht genannt | `farben_genehmigt_daten` |
| m06 Eichgraben (1972): Bescheid 2016 | sechs, u. a. `wappen_organ_daten`, `bescheid_vor_titel_tag_daten` |
| m07 Mitterndorf an der Fischa: Tag im Langtitel nach dem Bescheid | `bescheid_vor_titel_tag_daten` |
| m08 Neudorf bei Staatz: Gemeinde besteht heute, keine Umbenennung | `umbenennungen_daten` |
| m09 Hennersdorf: Langtitel und Wortlaut dieselbe Art | `akt_wie_titel_daten` |
| m10 Eichgraben ein zweites Mal (andere Nummern) | 13 Sätze (u. a. `gemeinden_eindeutig`) |
| m11 Raasdorf: Tag der Kundmachung ohne Beleg | `kundmachung_daten` |
| m12 Drasenhofen: Tag des Bescheids ergänzt | `inkraft_nach_bescheid_daten`, `bescheid_vor_kundmachung_daten` |
| m13 Ottenthal (2008, dritte Fassung): Eingang Abs 2 | `eingang_passt_daten` |
| m14 Münichreith-Laimbach: Bescheid 24. 10. 2007 (keine Fassung) | `wappen_organ_daten`, `farben_genehmigt_daten`, `eingang_passt_daten` |
| m15 Perschling: Umbenennung vor dem Bescheid | `umbenennungen_daten`, `gemeinde_besteht_daten` |
| m16 Rabenstein: früherer Bescheid entfernt | `fruehere_vorhanden_daten` |
| m17 Prellenkirchen: Inkrafttreten Folgetag der Ausgabe | `inkraft_folgetag_daten` |
| m18 Schwarzenbach: Ausgabetag nach dem Bescheid | `bescheid_vor_kundmachung_daten` |
| m19 Gablitz: erfundener Ausgabetag | `kundmachung_daten`, `bescheid_vor_kundmachung_daten`, `inkraft_folgetag_daten` |
| m20 Eichgraben: Teil des Kurztitels geändert | `bestand_vollstaendig` |
| m21 Raasdorf: Eingang der Kundmachung Abs 3 | `eingang_passt_daten` |
| m22 Raasdorf: Eingang der Farben nach der Gemeindeordnung 1965 | `eingang_passt_daten` |

Die Handmutanten des Reviews (Eichgraben `wappenEingang`, Raasdorf `kundEingang`, Raasdorf `farbenEingang`, Eichgraben `farbenGemeinderat`) sind mit m01/m13, m21, m22, m05 abgedeckt. Beachte: Eichgraben (1972) hat keine Fassung, dort sind die Rechtssätze `offen`, ein Mutant an seinem Eingang oder Gemeinderat bleibt deshalb ohne Wirkung (richtig so: ohne belegte Fassung nichts zu prüfen). Die Daten selbst sind nicht mit `tools/mutiere.py` mutiert.

## Nicht geprüft

* **Kein Abgleich mit dem gedruckten Landesgesetzblatt** (Loseblattfassung, nicht im Netz): alle Auffälligkeiten sind Kandidaten, keine bestätigten Fehler.
* **Das Recht vor dem 25. 10. 2007** (Gemeindeordnung 1965, ältere Stufen der Gemeindeordnung 1973, Wappenrecht und Wappenurkunden): nicht im RIS, die Rechtssätze sind dort `offen`; ebenso, ob die Voraussetzungen vorlagen (Antrag des Gemeinderats, Heraldik, Verwechselbarkeit) und ob die Gemeinde das Wappen führt.
* **Die Norm, nach der die Kundmachung am Tag nach der Ausgabe in Kraft tritt** (Inkrafttreten = Ausgabetag + 1 bei 330 von 332): nicht geprüft, deshalb nur als Konsistenz (`inkraftFolgetag`), kein Rechtssatz.
* **Der Bestand der Gemeinde**: nur der Abgleich mit der Gemeindeliste, keine Gemeindefusionen im Einzelnen (außer den zwei Umbenennungen).
* **Der Webbau** (`npm run build`, Astro): nicht gelaufen; die Daten der Seite sind in `verify/test_gesetzesgruppen.py` (66 Tests) geprüft. Kein `web/.daten`, kein `web/dist` angelegt.
* Kein Gate, kein Vollbau.

## Review und Fix

Der Review (`reviews/2026-12-18-gruppe-gemeindewappen-noe-review.md`, Commit ea81e225, Urteil „nach Fixes mergen“) hatte drei Muss-Punkte, sieben Soll-Punkte und sechs Kann-Punkte. Umgesetzt im Fix-Commit:

**Muss**

1. **Kundmachungstag aus `LgblNO`** (M1): Ausgabetag und Stücknummer der 327 Loseblatt-Kundmachungen stammen jetzt aus dem Altbestand `LgblNO` (`Quelle.lgblno_wappen`, drei Titelsuchen, 100 je Seite; Fundstelle ‚1210/1-0‘ = Gliederungszahl); das Schema hat `stueck`, `kundmachungBeleg` nennt die Quelle. Die Aussagen im Bericht und im Kopf von `Gemeindewappen.lean` zu Ausgabe und Inkrafttreten sind berichtigt (siehe „Instanzen“).
2. **Sieben fehlende Kundmachungen** (M2): in `site/gesetzesgruppen.json` (`regel.liste`, `ort_muster` als Liste von fünf Mustern, `regel_text`), `Gw`/Erzeuger kennen jetzt die Formen ‚nur Wappen‘ (Mistelbach, Reichenau an der Rax), ‚nur Farben‘ (Aspang-Markt), ‚gebessertes‘ und die drei langen Titel; Tests mit den echten Texten von Mistelbach und Aspang-Markt (`test_nur_wappen_und_nur_farben`, `test_gruppe_wappen_sieben_kurztitel_und_zuordnungen`).
3. **Dritte Fassung** (M3): § 4 aus den `LgblNO`-Stufen 1000-13 bis 1000-23 als belegte Fassung 25. 10. 2007 bis 31. 12. 2014 (`fassungen` hat drei Einträge; `fassung_grenzen` prüft die Grenzen 24. 10. 2007 / 25. 10. 2007); `stand/` um die elf `LRNI_…`-Nummern ergänzt (nur über `tools/stand_patch.py`). Die Stufen 1000-13 bis -23 sind in § 4 wortgleich; vor 25. 10. 2007 bleibt `offen`. 17 statt 2 Kundmachungen haben jetzt `ja` bei den Rechtssätzen.

**Soll**

* **S1 Datenfelder ohne Satz:** neue Sätze `eingangPasst` (strenger, auch Kundmachung), `fruehereVorhanden`, `inkraftFolgetag`, `kundmachung_daten`, `umbenennungen_daten`; `kundEingang` und `fassungKundmachung` werden jetzt verwendet. Bewusst ohne Satz und so ausgewiesen: `bezirk`, `farben`, `beschreibung`, `zusatz` (siehe „Ehrlich zu den Datenfeldern“).
* **S2 Gemeindeabgleich = Karte:** `gesetzesgruppen.gw_suchen` ist die einzige Zuordnung für Status und Karte; die sieben sicheren Zuordnungen stehen in `GW_ZUORDNUNG`; Zahl der nicht Zugeordneten von 10 auf 3.
* **S3 Zitate:** der Kopf von `Gemeindewappen.lean` zitiert § 4 aus allen drei Fassungen mit […]; `tools/zitate.py` kennt `LRNI_…`.
* **S4 Anführungszeichen:** überzählige `"` am Ende der 15 Beschreibungen sind im Erzeuger beseitigt (auch vor dem Punkt: ‚… wird”.‘), mit Test.
* **S5 Leer erfüllte Sätze:** `wappenGeltend` und `farbenGeltend` sind im Kopf als im Bestand leer erfüllt gekennzeichnet und haben keinen Datensatz mehr (nur Gegenproben); der gehaltvolle Ersatz ist `fruehereVorhanden` (findet die Lücke bei Rabenstein); die vier Hälften-Theoreme und `befund` sind entfernt.
* **S6 Schweigen:** `wappenOrgan` und `farbenGenehmigt` liefern bei Schweigen des Wortlauts (Landesregierung, Gemeinderat) einheitlich `offen`, nie `nein`; jede Art von Satz sagt im Kopf, was `nein` bedeutet.
* **S7 Umbenennungen:** Perschling (LGBl. Nr. 108/2015) und Neudorf im Weinviertel (LGBl. Nr. 33/2019) sind als `GemeindeStatus.umbenannt` mit Struktur `Umbenennung` erfasst; `gemeindeBesteht` liefert `ja`, wenn die Umbenennung nach dem Bescheid liegt.

**Kann/Auffälligkeiten:** Priglitz-Kurztitel, ‚derTriesting‘, Hennersdorf ‚Bildung‘, Schwarzenbach (Ausgabe vor Bescheid), Prellenkirchen (Inkrafttreten vor Ausgabe), Mitterndorf, Rabenstein, Aspangberg-St. Peter und Drasenhofen stehen im Abschnitt „Auffälligkeiten“ als RIS-Kandidaten mit dem Vergleich `LrKons`/`LgblNO`. **Keine Seite, keine Meldung.**

**Noch offen / bewusst nicht gemacht:** Gablitz hat keinen Ausgabetag (fehlt im Altbestand); die Norm für ‚Inkrafttreten = Ausgabetag + 1‘ ist nicht geprüft; Beschreibung, Farben und Bezirk haben keinen Satz; die Daten-Instanzen sind nur von Hand mutiert (22 Handmutanten). Vor dem 25. 10. 2007 und für die Norm selbst bleibt das Ergebnis `offen`.

## Gate (18. 12. 2026)

Volles Gate auf 56072a21 (Fix e0dd2aff mit origin/main 870bcb18): alle Spalten 0, FERTIG. Danach origin/main 12f32cc1 (PR #1172) konfliktfrei nachgezogen, `module_erzeugen --pruefen` grün.
