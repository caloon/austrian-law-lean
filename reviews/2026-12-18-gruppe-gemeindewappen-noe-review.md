# Review: Gruppe `gemeindewappen-noe` (Worktree `austrian-law-lean-gw`, Commit ea81e225), 18. 12. 2026

Nur gelesen, im Repo nichts geändert oder committiert. Nichts gemeldet. RIS-Abrufe: höchstens 1/s, Zwischenstände unter dem Scratchpad der Sitzung. Mutanten unter `/home/hsy/scratch/mut/gw-review/`.
Gelaufen: `verify/test_ris.py` (87 ✔), `verify/test_gruppen_formal.py` (150 ✔), `verify/test_gesetzesgruppen.py` (65 ✔). Kein Gate, kein Vollbau, kein npm.

## Kurzfassung

Die Arbeit ist sauber gebaut: Schema, Erzeuger, Sätze und Bericht stimmen miteinander überein, die Daten lesen sich gegen das RIS fast durchweg richtig (siehe Stichprobe unten), Rechtssätze und Hinweise sind getrennt, Gegenproben sind vorhanden.
Der Bericht behauptet aber an zwei zentralen Stellen etwas, das so nicht stimmt, weil das RIS eine Quelle führt, die der Agent nicht benutzt hat: die Anwendung **`LgblNO`** (Landesgesetzblatt Niederösterreich, Altbestand 1972 bis 2014, im Landesrecht-Endpunkt mit `Applikation=LgblNO`).
Sie liefert:

* den **Ausgabetag** (und die Stücknummer) für 323 der 324 Loseblatt-Kundmachungen, die Gliederungszahl ist die Fundstelle (`LGBl. 1210/1-0` ↔ `1210/1-0`);
* den **Originaltext** der Kundmachungen als zweite, unabhängige RIS-Abschrift (Html/Pdf), mit der sich die Auffälligkeiten klären lassen;
* die **Fassung von § 4 NÖ GemO 1973 für 25. 10. 2007 bis 2014** (Loseblatt-Stufen 1000-13 bis 1000-23, Gesamttext, § 4 in allen elf Stufen wortgleich) und die Tafel der Stufen 1000-0 bis 1000-23 mit Novelle, LGBl-Nummer und Datum.

Dazu fehlen im Bestand sieben Wappen-/Farbenkundmachungen, darunter drei mit Bescheid ab 2021.

## Befunde

### MUSS

**M1. Tag der Kundmachung: für 323 von 324 gibt es eine Quelle im RIS.**
`reviews/2026-12-18-gruppe-gemeindewappen-noe.md:41-42`, `GemeindewappenPruefung.lean:20-21`, `:127-132`, `:210-211`, `Gemeindewappen.lean:58`, `tools/gruppen_formal.py` (`gw`, `kundmachung` nur über `lgbl_kundmachung`/LgblAuth).
Der Bericht sagt, das RIS führe für die Loseblatt-Kundmachungen keinen Ausgabetag. Das ist falsch:
`Applikation=LgblNO` mit `Titel=Gemeindefarben` liefert 324 Dokumente (plus `Titel=Gemeindewappens` weitere, darunter Langenrohr) mit `Ausgabedatum`, `StueckNummer`, `Gliederungszahl`. Abgleich mit den Daten (Fundstelle `lose g l s` ↔ `g/l-s`):
322 von 324 treffen sofort, Langenrohr (1211/17-0, Ausgabe 15. 1. 1982) über die zweite Suche. **Nur Gablitz (1210/45-0) fehlt in LgblNO** (die Nachbarn 1210/44-0 und 1210/46-0 haben Ausgabe 27. 7. 1976, der Inkrafttretenstag im LrKons ist 28. 7. 1976; geraten wird nicht, bleibt `none`).
Vorschlag: im Erzeuger je Kundmachung `lgbl_kundmachung`-artig über LgblNO nachschlagen (Abruf je Gesetzesnummer wie bisher oder ein Sammelabruf mit `Titel=Gemeindefarben`/`Gemeindewappens`, zwei Suchen mit je 4 Seiten genügen und liefern alle 323), `kundmachungBeleg := some "RIS (LgblNO, n. Stück)"`, danach `kundmachung_daten` (Z. 127-132) umstellen (323 statt 2) und den Bericht ändern.
Gewinn: Das ist genau der „Ausgabetag“, den der Auftrag verlangt. Außerdem wird die Behauptung „das Inkrafttreten im RIS ist bei den Loseblatt-Kundmachungen der Tag der Eintragung, kein Rechtsdatum“ (Bericht Z. 42, Prüfung Z. 21 und 211) **widerlegt**: bei 320 von 322 Kundmachungen mit Ausgabetag ist `Inkrafttreten = Ausgabetag + 1` (die „fünf am 4. 12. 1982“ sind die Stücke 117 bis 121, alle am 3. 12. 1982 ausgegeben). Der Satz im Kopf und im Bericht muss weg oder berichtigt werden.
Neuer, echter Satz mit Rechtswert (Inkrafttreten mit Ablauf des Ausgabetages, Hinweis oder Konsistenz, je nachdem, ob die NÖ Kundmachungsregel im RIS belegbar ist) und zwei neue Auffälligkeiten, die nur so sichtbar werden (siehe S2).

**M2. Vollständigkeit des Bestands: sieben einschlägige Kundmachungen fehlen.**
`site/gesetzesgruppen.json` (Regel `^Wappen Gemeindefarben (.+)$`), Bericht Z. 5-8 („keine vollständige Liste“ ist ehrlich, aber hier bekannt und leicht behebbar).
RIS-Suche Landesrecht NÖ (`LrKons`), Index „12 Gemeindename, Wappen und Farben“ (687 Dokumente, 343 Gesetzesnummern; 326 davon die Gruppe, 10 Namensänderungen, **7 Wappen/Farben mit anderem Kurztitel**):

| Gesetzesnummer | Kurztitel | Inhalt | Fundstelle |
|---|---|---|---|
| 20000154 | Wappen Mistelbach | Verleihung eines Wappens, Stadtgemeinde Mistelbach (1974) | LGBl. 1210/16-0 |
| 20000184 | Wappen Neustadtl an der Donau | Wappen und Farben (1977) | 1210/57-0 |
| 20000237 | Gemeindefarben Aspang-Markt | nur Farben (1982) | 1211/23-0 |
| 20000434 | gebessertes Gemeindewappen Reichenau an der Rax | gebessertes Wappen (2003) | 1213/9-0 |
| 20001313 | Verleihung eines Gemeindewappens und die Genehmigung der Gemeindefarben für die Marktgemeinde Hohenruppersdorf | Wappen und Farben, LGBl. Nr. 42/2021 | |
| 20001382 | … Stadtgemeinde Groß-Enzersdorf | LGBl. Nr. 30/2023 | |
| 20001461 | … Gemeinde Glinzendorf | LGBl. Nr. 55/2025 | |

Die letzten drei sind **Bescheide ab 2015**, also genau die, für die das RIS § 4 in Fassungen führt: Mit ihnen gäbe es fünf statt zwei Kundmachungen, bei denen die Rechtssätze `ja` sind. Der Bericht nennt Raasdorf und Weiden als „die einzigen“ (Z. 20-21) und das Prüfmodul pinnt das (`kundmachung_daten`, `wappen_organ_daten`: `= 324`, `= 2`).
Vorschlag: Die Regel in `gesetzesgruppen.json` um `liste` (`[["Niederösterreich", "20000154"], …]`; `passt` kennt `regel["liste"]`) erweitern oder die Titelregel verbreitern, und den Parser (`GW_TITEL_*`, Eingang) auf die Neufassung der Titel einstellen; der Wortlaut der drei neuen ist gleich gebaut wie Raasdorf. Falls Harald das nicht will: in Bericht und Kopf von `Gemeindewappen.lean` die sieben namentlich nennen (statt „fehlt, wer nicht als eigene Vorschrift geführt wird“, das nicht stimmt; die sieben sind eigene Vorschriften).
Gruppenzähler (326, 652 Dokumente, 316 Karte) würden sich ändern (333); `test_gesetzesgruppen.py` (neuer Test) muss mit.

**M3. Rechtsgrundlage: ältere Fassungen sind teilweise im RIS.**
`Gemeindewappen.lean:22-24`, Bericht Z. 12-17.
`lrkons` hat § 4 tatsächlich erst ab 1. 1. 2015 (bestätigt: `Fassung.FassungVom` 31. 12. 2014 und früher liefert 0 Treffer, 1. 1. 2015 `LNO40001669` bis 19. 8. 2015, ab 20. 8. 2015 `LNO40015490`, § 4 hat keine weitere Fassung). Die Aussage „das RIS führt keine Fassung vor 2015“ stimmt für `LrKons`, **nicht für das RIS überhaupt**:
`Applikation=LgblNO` führt die NÖ Gemeindeordnung 1973 als Loseblatt-Gesamttext in den Stufen **1000-13 (LGBl. 84/2007, ausgegeben 25. 10. 2007, `LRNI_2007084`) bis 1000-23 (LGBl. 39/2014, ausgegeben 16. 5. 2014, `LRNI_2014039`)**, dazwischen `LRNI_2009024`, `…2009085`, `…2009116`, `…2011066`, `…2012027`, `…2012028`, `…2012050`, `…2012128`, `…2013060`.
§ 4 „Wappen und Farben“ ist in allen elf **wortgleich** (geprüft: ein Hash, 1085 Zeichen) und ist auch inhaltlich die Fassung ab 1. 1. 2015 (Abs 1 Wappen, Abs 2 Kundmachung, Abs 4 Farben; Abs 3 Gebrauch des Wappens, Abs 5 Verwaltungsübertretung, beide im Zitat im Kopf stillschweigend ausgelassen: Auslassung mit „…“ kennzeichnen).
Wirkung: **zwölf weitere Kundmachungen** haben einen Bescheid zwischen 25. 10. 2007 und 31. 12. 2014 (Ottenthal 2008, Aderklaa 2009, Unterstinkenbrunn, Haugschlag, Kirnberg an der Mank, Wildendürnbach, Reinsberg, Ladendorf 2010, Mannsdorf an der Donau 2011, Untersiebenbrunn 2013, Parbasdorf, Münichreith-Laimbach 2014); für sie wären Rechtssätze `ja` statt `offen`.
So in den Erzeuger/das Schema: `Fassung` um eine dritte Zeile erweitern (`dok := "LRNI_2007084"…`, `von := 2007-10-25`, `bis := 2014-12-31`, Absätze 1, 2, 4), mit Beleg im Kopf (wörtlich, Dokumentnummern) und im `stand/`-Eintrag (`historisch: ["LRNI_2007084", …]`, falls die Stand-Datei LgblNO-Nummern kennt; sonst nur im Kopf) und in `fassungen_lueckenlos` (die Lückenlosigkeit gilt dann ab 25. 10. 2007). Die Grenzen: ab Ausgabetag der Novelle 84/2007 (Stufe 1000-13); die Loseblatt-Stufen vor 1000-13 (1973 bis 2007) stehen nicht im RIS (Titelsuche `Gemeindeordnung` findet nur 1000-13 bis -23 und `1000/1-0`), die Bescheide 1972 bis 25. 10. 2007 (rund 280) bleiben `offen`. Die Tafel (Novelle, Datum, Blattzahlen) aus dem Kopf der Stufen 1000-23 zeigt alle Stufen 1000-0 bis -23; welche § 4 geändert hat, geht daraus nicht sicher hervor (Blattnummern, § 4 steht vermutlich auf Blatt 4), also **nicht raten**. Erwähnen im Bericht: die Wortlaute von 1981 bis 2001 zitieren Abs 4 für Farben (und Abs 1 für das Wappen), das passt zur Gliederung ab 2007, ist aber kein Beleg.
Konsequenz für die Zahl im Bericht: 14 `ja` statt 2 bei den Rechtssätzen und `eingangPasst`.

### SOLL

**S1. Hinweise und Daten, die keinen Satz belasten (Daten 324-fach ungeprüft).**
Mutation von Hand (`/home/hsy/scratch/mut/gw-review/H1` bis `H5`, je Schema- oder Datenmodul, Prüfmodul gegen die Mutanten übersetzt, 31 bis 44 s, höchstens 1,25 GB, nie mehr als ein Lean-Prozess):

| Mutant | Änderung | Ergebnis |
|---|---|---|
| H1 | Eichgraben: `wappenEingang` Abs 1 → Abs 3 | **überlebt** (Fassung `none`, `eingangPasst` `offen`) |
| H2 | Raasdorf: `kundEingang` Abs 1 → Abs 2 | **überlebt** (`kundEingang` wird nirgends geprüft) |
| H3 | Raasdorf: `farbenEingang` Ordnung 1973 → 1965 | **überlebt** (`eingangPasst`: ein `ja` genügt, das Wappen stimmt) |
| H4 | Eichgraben: `farbenGemeinderat` true → false | **überlebt** (kein Satz, weil `farbenGenehmigt` dort `offen`) |
| H5 | Schema: `eingangPasst` vergleicht mit `absatzKundmachung` statt `absatzWappen` | **getötet** (`eingang_gegenproben`, Grenze 19./20. 8. 2015) |

Das ist ehrlich zu lesen: Die Datenfelder, die an einem Tag ohne Fassung stehen (324 von 326), sind durch keinen Satz gedeckt; sie sind Text. Die Gegenproben (Muster) decken die Logik, nicht die Daten. Dazu:
* **`kundEingang` und `Kundmachung.fassungKundmachung` sind toter Code.** Der Kopf (`Gemeindewappen.lean:23`) und der Docstring von `eingangPasst` (Z. 221: „… und (soweit genannt) für die Kundmachung …“) behaupten, der Eingang der Kundmachung werde gegen die Fassung am Tag der Kundmachung geprüft. Der Code prüft nur Wappen und Farben (Z. 223-241). Entweder die Prüfung ergänzen (`kundEingang` ↔ `absatzKundmachung` der Fassung am Tag der Kundmachung; mit M1 ist das jetzt möglich) oder die Docstrings und `fassungKundmachung` streichen.
* H3: `eingangPasst` mit „ein `ja` genügt“ ist schwach; besser: `ja` nur, wenn alles Genannte stimmt (Wappen und Farben und Kundmachung), ein `offen` bei einem der drei ändert dann nichts am `ja` der übrigen, aber eine Ordnung 1965 bei einer Aussage und 1973 bei der anderen ist selbst auffällig.
* Mit M3 (14 statt 2 Kundmachungen mit Fassung) und M2 (5 mit Bescheid ab 2015) wird die Datenabdeckung merklich besser; eine Stichprobe der übrigen gehört in den Bericht („nicht mit `mutiere.py` mutiert“ steht dort schon, der Befund oben nennt die Folge).

**S2. Neue Auffälligkeiten, die sich nur mit dem Ausgabetag zeigen (Kandidaten, nichts melden).**
* **Schwarzenbach (1212/5-0)**: Ausgabe (LgblNO, Stück 48/1988) **31. 3. 1988**, Bescheid laut Wortlaut **11. April 1988** (in LrKons und in der LgblNO-Abschrift gleich), Inkrafttreten im LrKons 26. 5. 1988. Stück 49 (Schwarzenbach an der Pielach, 1212/6-0): Ausgabe 25. 5. 1988. Der Ausgabetag von Stück 48 ist vermutlich falsch (oder das Datum des Bescheids). `bescheidVorKundmachung` würde hier `nein` liefern, ein echter Fund.
* **Prellenkirchen (1211/15-0)**: Ausgabe (Stück 121/1981) **8. 10. 1981**, Inkrafttreten im LrKons **11. 8. 1981**, also 58 Tage **vor** der Ausgabe. Dort stimmt vermutlich das Inkrafttretensdatum im LrKons nicht (erwartet 9. 10. 1981); `inkraftNachBescheid` merkt das nicht (Bescheid 23. 6. 1981).
* Beide gehören unter „Auffälligkeiten“ im Bericht, mit dem Beleg und ohne Meldung.

**S3. Gemeindeabgleich: `gemeindeStatus` liest den Namen im Wortlaut, die Karte den Kurztitel.**
`tools/gruppen_formal.py:3304` (`gw_gemeinde_status(orte, gemeinde)` mit `gemeinde` = Wortlaut). Folge: Ellend, Priglitz und Schwadorf an der Fischa sind `heute` (über „Haslau-Maria Ellend“, „Prigglitz“, „Schwadorf“), stehen aber bei den zehn „Nicht zugeordnet“ der Karte (Kurztitel). Der Bericht (Z. 99ff.) begründet das mit „keine heutige Gemeinde“, tatsächlich gibt es für alle drei eine heutige Gemeinde. Außerdem liegen Altenmarkt (Wortlaut „an derTriesting“), Groß-Schweinbarth (Wortlaut „Großschweinbarth“), Trautmannsdorf u. a. wegen des Wortlauts bei `offen`, obwohl der Kurztitel eindeutig eine Gemeinde trifft: Status zuerst mit dem Kurztitel (`ort`), dann mit dem Wortlaut versuchen, bei Abweichung `unbekannt`.
Die 23 `offen`: Neun davon sind vermutlich Umbenennungen oder Zusammenlegungen (heutige Namen aus dem Gedächtnis, nicht geprüft), die ein Abgleich mit dem Bezirk aus dem Wortlaut (die ersten drei Ziffern der Gemeindekennziffer sind der Bezirk; 188 der Wortlaute nennen ihn) lösen würde: Irnfritz (heute Irnfritz-Messern), Nußdorf an der Traisen (Nußdorf ob der Traisen), Rossatz (Rossatz-Arnsdorf), Götzendorf (…an der Leitha), Wimpassing (…im Schwarzatale), Zeiselmauer (Zeiselmauer-Wolfpassing), Traunstein, Erlach, Trautmannsdorf. Das ist Gemeindenamenskunde; die vorhandene Tafel `BEZIRK_BELEG` in `tools/gesetzesgruppen.py` kennt davon schon mehrere und ist der richtige Ort. Wo nicht, `offen` lassen: die Behauptung im Bericht („nie geraten“) ist in Ordnung.
Die beiden `nein` sind Umbenennungen mit Kundmachung im RIS (selber Index 12): Weißenkirchen an der Perschling → „Perschling“ (LGBl. Nr. 108/2015, in Kraft 1. 12. 2015, Bescheid 10. 2. 2015, § 2 Abs 1 und 3 GemO) und Neudorf bei Staatz → „Neudorf im Weinviertel“ (LGBl. Nr. 33/2019, in Kraft 30. 4. 2019). Weder ein Verstoß noch eine Zusammenlegung: den Docstring „(zusammengelegt oder umbenannt …)“ (Z. 274) und den Prüfsatz (Z. 181-185) mit dieser Fundstelle belegen (beides stimmt als Hinweis, ist aber ein Beleg wert).

**S4. Stray Anführungszeichen in 15 Beschreibungen.**
`tools/gruppen_formal.py:3221` (`re.sub(rf"\s*{_GW_ANF}$", "", b)`) entfernt nur ein schließendes Zeichen am Ende; steht der Punkt hinter dem Anführungszeichen (`wird”.`), bleibt `…wird".` übrig. Betroffen (Daten `beschreibung`): Kirchschlag, Gießhübl, Puchenstuben, Matzendorf-Hölles, Winklarn, Furth an der Triesting, Japons, Eggendorf, St. Andrä-Wördern, Breitenau, Palterndorf-Dobermannsdorf, Loich, Großmugl, Tulbing, Waidmannsfeld. (Kasten bei Böheimkirchen `"Y"` und Gablitz `"G"` sind Buchstaben in Zeichen, richtig.) Das widerspricht „ohne Anführungszeichen“ im Docstring und im Bericht; der Test deckt nur den Fall ohne Punkt. Vorschlag: `”?\.?$`-artig mit Test.

**S5. Rechtswert und Zirkularität der Sätze (Z. 144-150, 138-142, 160-179 der Prüfung).**
* `wappenOrgan` und `farbenGenehmigt` sind keine Kandidaten für ein `nein` in den Daten: `bestand_vollstaendig` (Z. 119) verlangt `organ = true` bei **allen**; mit nur zwei Kundmachungen mit Fassung (nach M1/M3: 14 bzw. 17) ist das immer `ja`. Das ist ehrlich als Rechtssatz beschriftet, aber `a.organ` ist kein Rechtsinhalt, sondern „das Wort ‚Landesregierung‘ steht im Wortlaut“ (alle 326 sind Kundmachungen **der** Landesregierung): es ist eine nahezu zirkuläre Prüfung des Wortlauts gegen den Wortlaut. Sage das im Kopf und im Bericht klar („Zwei Rechtssätze, beide an der Gestalt der Kundmachung, nicht an Voraussetzungen wie Antrag des Gemeinderats“).
* Inkonsequenz: `farbenGenehmigt` liefert `nein`, wenn die Landesregierung im Wortlaut nicht genannt ist (Z. 218), obwohl derselbe Satz bei fehlender Nennung des Gemeinderats `offen` liefert („Schweigen ist kein Verstoß“). `wappenOrgan` (Z. 210) ebenso `ofBool a.organ`. Ein fehlendes Wort im Wortlaut ist Schweigen: `offen`, nicht `nein` (kommt in den Daten nicht vor, aber in den Gegenproben als „Verstoß“ festgeschrieben, `wappen_organ_gegenproben`, `farben_genehmigt_gegenproben`).
* Zählsätze: In den Rechtssatz-Theoremen steckt mehr Zählung als Recht (`offen = 324`, `daten.filter … length = 324`, `(daten.filter … ).length = 323`, Z. 138-150). Das ist als Regressionsschutz unschädlich, gehört aber in eigene `Konsistenz`-Theoreme, damit der Rechtssatz nur sagt, was er rechtlich sagt (`nein = 0` und die Namen der `ja`).
* **`wappenGeltend` und `farbenGeltend` sind leer erfüllt:** `gemeinden_eindeutig` beweist 326 verschiedene Gemeinden, daher ist der Satz außer bei Drasenhofen immer `ja`; er kostet den größten Teil der Bauzeit (vier Hälften-Theoreme, 326 × 326 im Kernel, Z. 160-179). Die Aussage („höchstens ein Wappen je Gemeinde“) folgt in Wahrheit aus `gemeinden_eindeutig`, die Wiederholung sagt nichts Neues. Besser: den Hinweis auf Gemeinden nach heutigem Namen (die Gemeindeliste, also `gemeindeStatus` oder die Karte) beziehen: dann kann es echte Treffer geben (z. B. „Rabenstein 1983“ ersetzt laut eigenem Wortlaut „das mit Bescheid vom 14. 4. 1982 verliehene Gemeindewappen“, das **nicht** im Bestand ist: Datenlücke, die der Hinweis nicht sieht). Wenn nicht, die zwei Sätze samt Hälften streichen und `andere` als `Kundmachung`-Prüffunktion in `gemeinden_eindeutig` aufgehen lassen; Bauzeit deutlich kürzer (nicht gemessen).
* Hinweis `Rabenstein`: Der vorletzte Absatz nennt ein früheres Wappen vom 14. 4. 1982; dafür gibt es im RIS keine Kundmachung in der Gruppe (auch nicht in LgblNO). Das gehört in „Lücken“.

**S6. Auffälligkeiten am Original: der Bericht ist zu vorsichtig, `LgblNO` klärt die meisten (Auftrag Punkt 5).**
Vergleich LrKons ↔ LgblNO (Html/Pdf der Abschrift des Landesgesetzblatts, „Ausgegeben am …, Stück …“; kein Scan, sondern gesetzte Seite):

| Auffälligkeit | Befund im LgblNO | Wo der Fehler liegt |
|---|---|---|
| Priglitz/Prigglitz | Titel und Text: „Prigglitz“ (LRNI_1991113, Stück 113/1991, 4. 10. 1991) | **nur der Kurztitel im LrKons** ist falsch (Langtitel und Wortlaut im LrKons: „Prigglitz“); Gemeinde Prigglitz gibt es (Kennziffer 31825) |
| „Altenmarkt an derTriesting“ | LgblNO (LRNI_1983123, Stück 123/1983): „Altenmarkt an der Triesting“, fünfmal mit Leerzeichen | Fehler im **LrKons-Wortlaut** (`LNO40002358`, Abs 1, zweimal in der Vorlesefassung) |
| Hennersdorf „Bildung“ | LgblNO-Titel und Text: „Verleihung“; „Kundmachung … vom 21. April 1981 über die Verleihung eines Wappens“ | Fehler im **LrKons-Langtitel** (`Bildung`); der Wortlaut ist „verliehen“ |
| Mitterndorf an der Fischa (Titel 3. 11. 1981, Bescheid 9. 11. 1981) | LgblNO (Stück 2/1982, 15. 1. 1982): derselbe Widerspruch im Text | **steht schon im Landesgesetzblatt**; kein RIS-Fehler, `bescheidVorTitelTag` `nein` ist ein Befund über das LGBl, nicht über „Datenfehler im RIS“ (Docstring Z. 295 und Prüfung Z. 203-204 anpassen) |
| Rabenstein: Titel „Änderung“, Text „verliehen“, Farben „§ 4 Abs. 3“ | LgblNO-Titel und -Text gleich (Änderung / verliehen / Abs 3) | im **LGBl selbst**; § 4 Abs 3 betrifft nach dem Gesamttext (Stufen 1000-13 bis -23) den **Gebrauch** des Wappens, Farben stehen in Abs 4: ein Fehler des Kundmachenden, **kein** RIS-Fehler. Ohne Fassung `offen` (richtig; sähe man die Fassung, wäre `eingangPasst` `nein`) |
| `gemeindeBesteht` `nein` (2) | siehe S3 | Umbenennungen, keine Fehler |

Außerdem Texte, die im LrKons und in der LgblNO-Abschrift voneinander abweichen (Vergleich der Beschreibung aller 322 Dokumente, normalisiert; 10 Abweichungen, fast alle Kleinigkeiten, jeweils unklar, welche Abschrift stimmt, alle nur Kandidaten): Sitzenberg-Reidling (LrKons „gevierteter“, LgblNO „geviertelter“; Komma nach „Türmen“), Wieselburg („ebensolchen“/„ebensolchem Turm“), Lichtenwörth („über den“/„über dem“), Gresten-Land („hangend“/„hängend“), St. Georgen an der Leys („auf den“/„auf dem der Hl. Georg“), Hernstein („silbener“/„silberner“), Waldkirchen an der Thaya (LrKons-Beschreibung endet mit „…ebensolchem Turm.“, im Auszug der LgblNO-Abschrift nicht gefunden, mein Muster kann hier zu kurz greifen), Rabenstein (LgblNO verliert „Durc…“ am Absatzanfang), Puchenstuben (stray `"`, siehe S4), Götzendorf (nur Leerzeichen). **Farben, Gemeindenamen und Bescheid-Tage stimmen in allen 322 überein.** Die Stichprobe ist ein guter Befund für die Qualität des Erzeugers (kein Datenfehler im Parser außer S4).
Für `site/ris-abweichungen/`: Priglitz (Kurztitel), Altenmarkt (Wortlaut), Hennersdorf (Langtitel) sind jetzt an einer zweiten RIS-Quelle (LgblNO, Altbestand des Landesgesetzblatts) bestätigt; ob Harald das als „am Original bestätigt“ gelten lässt (kein Scan des gedruckten Stücks), ist seine Entscheidung; ohne Seite wie bisher nur im Bericht, aber mit diesem Beleg statt „ungeprüft“. Nichts melden.

**S7. Karte: von den zehn lassen sich fünf bis sechs zuordnen.**
Datenquelle `~/scratch/strassen-orte/roh/` (Statistik Austria, GEM 2011/2014/2026, ORT_MP); der Bezirk im Wortlaut ist in `BEZIRK_BELEG` das vorgesehene Beleg-Mittel, `TITEL_ABWEICHUNG` die Tafel für Schreibweisen:

| Kurztitel | Wortlaut/Langtitel | Zuordnung (heutige Gemeinde, Kennziffer) | Art |
|---|---|---|---|
| Ellend | Haslau-Maria Ellend | **Haslau-Maria Ellend** (30711), seit 2011 unverändert | gekürzter Name im Titel (Langtitel im LrKons und LgblNO nennt den vollen Namen) |
| Priglitz | Prigglitz | **Prigglitz** (31825) | Schreibfehler im Kurztitel (siehe S6, mit Seite) |
| Schwadorf an der Fischa | Schwadorf (Bezirk Wien-Umgebung 1980) | **Schwadorf** (30739; 2014 noch 32418) | Wortlaut „Schwadorf“, Langtitel „… an der Fischa“ |
| Groß-Engersdorf | Groß-Engersdorf (Mistelbach) | **Großengersdorf** (31615) | andere Schreibweise |
| Kleinneusiedl | Kleinneusiedl (Wien-Umgebung 1986) | **Klein-Neusiedl** (30733) | andere Schreibweise |
| Pertenschlag-Melon Altmelon | Pertenschlag-Melon (Zwettl) | **Altmelon** (32519), der Kurztitel nennt den heutigen Namen mit | Kurztitel führt Alt- und Neunamen; Zusammenlegung/Umbenennung, Beleg über Bezirk Zwettl |
| Grünau | Marktgemeinde Grünau, Bezirk St. Pölten (1979) | Kandidat **Hofstetten-Grünau** (31909, einzige Gemeinde „-Grünau“ im Bezirk); mehrdeutig im Land, aber mit dem Bezirk aus dem Wortlaut eindeutig | Beleg: nur der Bezirk, `BEZIRK_BELEG` |
| Etsdorf-Haitzendorf | Marktgemeinde, 2002 | keine heutige Gemeinde; Ortschaften Etsdorf am Kamp und Haitzendorf (ORT_MP 04182, 04185) stehen neben Grafenegg (04183): vermutlich Grafenegg (31308); **nicht belegt**, also unzugeordnet lassen | |
| Stratzing-Droß | Marktgemeinde, Krems | zwei heutige Gemeinden (Stratzing 31347, Droß 31356): mehrdeutig, unzugeordnet lassen | |
| Gartenbrunn | Gemeinde, Mistelbach | keine Ortschaft dieses Namens im Datensatz: unzugeordnet lassen | |

Das heißt: sechs lassen sich mit dem schon vorhandenen Mittel (`TITEL_ABWEICHUNG` mit Beleg, `BEZIRK_BELEG`) sicher zuordnen (Ellend, Priglitz, Schwadorf, Groß-Engersdorf, Kleinneusiedl, Altmelon), eine mit dem Bezirk (Grünau); drei bleiben richtigerweise offen (Etsdorf-Haitzendorf, Stratzing-Droß, Gartenbrunn). Die Aussage im Bericht „keine heutige oder frühere Gemeinde“ ist für die ersten sechs falsch (siehe S3). Andere Gruppen: `git diff` zeigt nur die eine Zeile `rechtsgrundlagen` in `site/gesetzesgruppen.json`, `site/gruppen-geo.json` ist unverändert, `test_gesetzesgruppen.py` ✔: unverändert, wie behauptet.

### KANN

* **K1.** `Kundmachung.fassung` knüpft die Norm an den Tag des Bescheids. Rechtlich knüpft § 4 Abs 2 bzw. 1 (neu) an die Kundmachung im LGBl; sagen, warum der Bescheid der Stichtag ist (Verleihung durch Bescheid, Kundmachung als Pflicht danach), und mit M1 einen Satz „Kundmachung nach dem Bescheid und vor/mit dem Inkrafttreten“ ergänzen (`bescheidVorKundmachung` gibt es als Konsistenz; ein Satz „Inkrafttreten = Ausgabetag + 1“ wäre der rechtliche Teil).
* **K2.** `Gemeindewappen.lean:28-29`: Zitat § 4 in zwei Fassungen im Kopf, Auslassung von Abs 3 und Abs 5 mit „(…)“ kenntlich machen; bei M3 kommt eine dritte Fassung dazu.
* **K3.** `ortNr`/`zahl` (Z. 162-163): Für Mutanten und Leser sehr technisch; der Kommentar im Kopf des Prüfmoduls erklärt das gut. Keine Änderung nötig.
* **K4.** Bericht: Zeile „Die Daten selbst … nicht mit `tools/mutiere.py` mutiert“ ist ehrlich; ergänzen: die vier überlebenden Handmutanten (S1) und was sie bedeuten.
* **K5.** `test_gruppen_formal.py` hat echte Texte, aber keinen für Kundmachung mit Stray-Quote und keinen mit LgblNO (nach M1 nötig); Test für `Priglitz`-artige Kurztitel-Abweichung gegen Langtitel.
* **K6.** Nur der Vollständigkeit halber: Titelregel und Tests passen zu den 326; `passt` mit `liste` ist der Weg für M2. Zahl „326“ steht dann in `verify/test_gesetzesgruppen.py`, im Prüfmodul (`daten.length = 326`) und im Bericht.

## Antworten auf die sieben Punkte des Auftrags

1. **Bestand:** nicht vollständig, sieben fehlen (M2); die erfassten 326 gehören alle dazu; Titelregel und Tests passen.
2. **Rechtsgrundlage:** § 4 in beiden Fassungen von `LrKons` wörtlich richtig (Dokumentnummern, Grenzen 31. 12. 2014/1. 1. 2015/19.–20. 8. 2015 bestätigt, `python3 verify/test_ris.py` ✔). Ältere Fassung: im RIS in `LgblNO`, Stufen 1000-13 (25. 10. 2007) bis -23, wortgleich; vor 25. 10. 2007 nichts (M3).
3. **Kundmachungstag:** ja, `LgblNO` (M1).
4. **Sätze:** siehe S5; keine RIS-Nummern einzelner Instanzen im Prüfmodul (nur die zwei Fassungsnummern, richtig); Hinweise sind klar getrennt.
5. **Auffälligkeiten:** S6.
6. **Karte:** S7.
7. **Mutation:** S1, vier von fünf Handmutanten überleben, alle in nicht geprüften Daten (kein Mangel der Gegenproben).

## Urteil: nach Fixes mergen

Nach Fixes mergen: M1 (Ausgabetag aus LgblNO, Bericht und Kopf berichtigen), M2 (sieben fehlende Kundmachungen aufnehmen oder ausdrücklich nennen), M3 (dritte Fassung 25. 10. 2007 bis 31. 12. 2014 aufnehmen oder, wenn Harald das nicht will, im Bericht benennen, dass die Fassung im RIS vorhanden und noch nicht eingebaut ist). S1 bis S7 sollen mit, S4 und S3 sind kleine Erzeugerfixes. Das Schema und die Gegenproben sind tragfähig; Aufwand vorwiegend im Erzeuger (LgblNO-Abruf, drei Zeilen Fassung, Parser für drei Titelformen).
