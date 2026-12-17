# Gruppe „Section-Control-Messstreckenverordnungen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-section-control` (Worktree `austrian-law-lean-sc`), lokal committet, nicht gepusht. Sechste Gruppe nach Pilot, Kaufkraft, Akademischen Graden, Scheidemünzen,
Notaren und VfGH-Kundmachungen: `section-control` (Typ V, Bund, Kurztitel beginnt mit „Section Control-Messstreckenverordnung“), **44 Verordnungen** (BGBl. II Nr. 168/2007 bis 278/2026) mit
158 Bestimmungen (Kopf, § 1 Messstrecke, § 2 Ankündigung, teils § 3 und § 4). Kein Gate, kein Vollbau, kein Dev-Server, ein einziger Astro-Bau am Ende (für die Karte); die Prüfungen sind einzeln
gelaufen, siehe „Prüfungen“.

## Was die Gruppe ist

Rechtsgrundlage ist **§ 98a StVO 1960** (RIS `NOR40220070`, geltende Fassung; `NOR40104586`, Fassung vom 1. 1. 2012 ohne den vierten Satz von Abs 1). Wörtlich (Kopf von
`SectionControl.lean`): Abs 1 ‚… darf die Behörde zur automationsunterstützten Feststellung einer Überschreitung einer ziffernmäßig festgesetzten zulässigen Höchstgeschwindigkeit bildverarbeitende technische
Einrichtungen verwenden, mit denen die durchschnittliche Fahrgeschwindigkeit eines Fahrzeuges auf einer festgelegten Wegstrecke gemessen werden kann. … **Die Messstrecke ist durch Verordnung festzulegen.**‘, in der
geltenden Fassung dazu Satz 4 (‚Der Einsatz dieser technischen Einrichtungen ist der Landespolizeidirektion … sieben Tage vor seinem Beginn … mitzuteilen‘); Abs 4 ‚**Beginn und Ende der … überwachten Messstrecke sind anzukündigen.**‘
Dazu **§ 100 Abs 5b StVO 1960** in der alten Fassung (`NOR40065127`, Stand 2007: die Messstrecke gilt als Ort der Begehung; heute Abs 5d, `NOR40261458`) und **§ 11 Abs 1 BGBlG 2004** (`NOR40045914`, Inkrafttreten mit Ablauf des
Tages der Freigabe).

**§ 98a hat in keiner Fassung eine Beschränkung auf Autobahnen oder Schnellstraßen und keine Mindest- oder Höchstlänge der Messstrecke** (im RIS beide Fassungen gelesen). Deshalb gibt es keinen Satz „die Strecke liegt auf einer
erlaubten Straße“ und keinen Satz „die Länge liegt zwischen Mindest- und Höchstlänge“: Beide hätten keinen Rechtswert. Keine der 44 Verordnungen nennt eine **Länge** oder eine **zulässige Höchstgeschwindigkeit** (§ 43 StVO,
andere Verordnungen); das Schema hat ein Feld `laenge` (immer `none`), aber keines für die Höchstgeschwindigkeit. Die Rechtsgrundlagen stehen jetzt in `site/gesetzesgruppen.json` (`rechtsgrundlagen`: StVO 1960, BGBlG).

## Aufbau

* `AustrianLawLean/Gruppen/SectionControl.lean`: Schema (`Verordnung`, `Abschnitt`, `Strasse`, `Grundlage`, `Aufhebung`, `Ort`, `Einrichtung`, `Ankuendigung`) und Prüffunktionen. Tag der Wirkung („mit Ablauf des d“) rechnet der Kalender (`Datum.folgetag`).
* `AustrianLawLean/Gruppen/SectionControlDaten.lean`: 44 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe section-control` (nicht von Hand); jede mit Gesetzesnummer, Dokumentnummer des Kopfs und aller Bestimmungen.
* `AustrianLawLean/Gruppen/SectionControlPruefung.lean`: 32 Theoreme mit `decide +kernel`: 21 Sätze über die ganze Liste, 5 Gegenproben an einer Mustervorlage, 6 Mutantensätze (kein `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`).
* `tools/gruppen_formal.py`: um die Gruppe erweitert (+ ca. 370 Zeilen: `sc_*`-Funktionen, `Sc`, `sc`, `section_control_lean`), `--pruefen` deckt sie ab (alle sieben Gruppen stimmen mit der Datei überein).
* `verify/test_gruppen_formal.py`: 20 neue Tests mit echten Wortlauten (Klagenfurt 2018, Wechselabschnitt 2015, Hummelhof 2014, A 21 Vösendorf–Steinhäusl), insgesamt 123.
* Karte: `tools/gesetzesgruppen.py` (`section_control_instanzen`, `mehrdeutig`, Zweig `section-control` in `gruppe_daten`), `site/gesetzesgruppen.json` (`karte: "section-control"`), `web/src/content.config.ts` und
  `web/src/pages/gesetze/gruppen/[gruppe].astro` (Text der Karte), `verify/test_gesetzesgruppen.py` (2 Tests, einer ersetzt „keine Karte“).
* `stand/StVO-1960-10011336.json`: neu § 98a (`NOR40220070`, `historisch: NOR40104586`) und § 100 (`NOR40261458`, `historisch: NOR40065127`), Hash nachgetragen; `stand/BGBlG-20002988.json` (§ 11): `dateien` ergänzt. Die einzelnen Verordnungen stehen nicht in `stand/`.
* `AustrianLawLean.lean`, `site/module.md`: erzeugt (`python3 tools/module_erzeugen.py`).

## Instanzen (44)

Je Instanz: Fundstelle (BGBl. II Nr./Jahr), Gesetzesnummer, Dokumentnummern, **Tag der Ausgabe aus ‚BGBl. authentisch‘** (nicht das Inkrafttreten des RIS), Inkrafttreten (RIS) und der Tag im Wortlaut, Ermächtigung aus dem Eingang
(Paragraph, Absatz, Fundstelle der StVO, Fassung), Einrichtung, Ankündigung, Straße im Kurztitel und in § 1, Abschnitte (Richtungsfahrbahn, Fahrtrichtung, Beginn und Ende in Metern, beide Richtungen), Aufhebungen, Ortsangaben.

* **Vollständig erfasst: 37** (alle Felder gelesen, 59 Abschnitte, davon 12 für beide Richtungen). Drei davon sind in geänderter Fassung (`geaendertDurch`; die Daten stammen aus der geänderten Fassung): 168/2007, 154/2015, 248/2025.
* **Teilweise erfasst: 7** (`abschnitte := none`, alle Sätze über Abschnitte `offen`, nicht geraten): BGBl. II Nr. 287/2014 (Linz-Hummelhof: Rampen), 273/2021 (S 33: Anmerkung des RIS und ‚k 2,745‘), 12/2023
  (A 7 Urfahr–Dornach: Rampen, ‚bzw.‘; zusätzlich in geänderter Fassung), 49/2023 (Nordbrücke: Rampe), 173/2024 (Stockerau: A 22 und S 3, Rampen), 95/2025 (Prater Hochstraße: Rampen), 278/2026 (A 7 Franzosenhausweg: Rampen).
  Straße, Eingang, Einrichtung, Ankündigung, Ausgabetag, Aufhebungen und Orte sind dort gelesen.
* Nichts ist erraten: Was der Parser nicht sicher liest, ist `none` und steht im Lauf von `tools/gruppen_formal.py` unter ‚offen‘.

## Sätze (`SectionControlPruefung.lean`)

| Satz | ja | nein | offen | Inhalt |
|---|---|---|---|---|
| `bestand_zaehlt` | | | | Zählsatz (kein Rechtswert): 44 Instanzen, Gesetzesnummern, Dokumentnummern und Fundstellen ohne Doppelte, 37 mit Abschnitten, 59 Abschnitte, 41 mit genau einer Straße |
| `inkraft_stimmt` | 44 | 0 | 0 | Inkrafttreten = Folgetag der Ausgabe (§ 11 Abs 1 BGBlG) oder der Tag im Wortlaut (4 Verordnungen) |
| `inkraft_nach_kundmachung` | 44 | 0 | 0 | Inkrafttreten nach dem Ausgabetag aus dem BGBl |
| `ermaechtigung_98a` | 42 | 2 | 0 | Eingang nennt § 98a Abs 1; `nein`: 168/2007 und 307/2015 (§ 100 Abs 5b) |
| `stvo_fundstelle` | 13 | 6 | 25 | StVO als BGBl. Nr. 159/1960 zitiert; `nein`: 159/1969 |
| `fassung_nicht_juenger` | 19 | 0 | 25 | im Eingang genannte Fassung nicht jünger als die Verordnung |
| `einrichtung_wortlaut` | 1 | 0 | 43 | ‚bildverarbeitend‘ wie § 98a; sonst nur Abweichung im Wortlaut (`offen`, nie `nein`) |
| `ankuendigung_abs4` | 42 | 2 | 0 | ‚anzukündigen‘ wie § 98a Abs 4; `nein`: ‚anzuzeigen‘ |
| `strasse_im_titel` | 17 | 0 | 27 | Straße des Kurztitels steht in § 1 |
| `strecke_positiv` | 37 | 0 | 7 | Beginn ≠ Ende |
| `laenge_stimmt` | 0 | 0 | 44 | genannte Länge = Ende − Beginn; keine Verordnung nennt eine Länge (an Muster geprüft) |
| `zaehlrichtung` | 21 | 4 | 19 | gleiche Straße und Richtung zählen in allen Verordnungen gleich (steigend/fallend) |
| `doppel_zwei` (`doppelFrei`) | 31 | 2 | 11 | keine zwei Verordnungen mit überlappender Strecke, Richtung und Geltung auf derselben Straße |
| `aufhebung_aelter` | 23 | 0 | 21 | jede aufgehobene Verordnung ist älter |
| `ersatz_nahtlos` | 2 | 0 | 42 | ‚mit Ablauf des d‘ + 1 = Inkrafttreten (Monats-, Jahres-, Schaltjahresgrenzen als Gegenproben) |
| `ersetzt_nicht_im_bestand` | 23 | 0 | 21 | keine aufgehobene Verordnung steht noch im Bestand der 44 |
| `fassung_unveraendert` | 40 | 0 | 4 | das RIS führt keine Änderung (sonst `offen`) |

Dazu `inkraft_text_vier`, `fassung_nicht_juenger`, `doppel_ueberlappung_340`, `doppel_beide_geltend`, `zaehlrichtung_ein_ausreisser` (Befunde als Sätze) und die Gegenproben und Mutantensätze. Fristgrenzen und Stichtage (Folgetag am Monatsende, Jahresende, 29. 2.) stehen
als Gegenproben in `muster_gegenproben` und `aufhebung_gegenproben`.

## Lücken, Doppel, Verletzungen: nur Kandidaten, nichts gemeldet

Kein Befund ist am Text und am BGBl-PDF geprüft; keiner ist an `site/fehler/`, NEOS oder das RIS gemeldet.

1. **Doppel auf der A 8** (`doppel_zwei`): BGBl. II Nr. 282/2014 (20008978, Weibern–Haag, Richtungsfahrbahn Voralpenkreuz, beide Richtungen, km 37,60 bis 41,80) und BGBl. II Nr. 374/2016 (20009723, Haag–Ried, ab km 41,46):
   überlappen auf **340 m** (km 41,46 bis 41,80), beide laut RIS geltend, keine hebt die andere auf. Kandidat für eine Lücke der Aufhebung oder eine Doppelregelung.
2. **A 2, Tunnel Kollmann, BGBl. II Nr. 33/2018** (20010152; `zaehlrichtung`): Für die Fahrtrichtung Italien steht der Abschnitt ‚von km 272,52 bis km 271,67‘ (fallend), für Wien ‚von km 272,41 bis km 271,69‘ (ebenfalls fallend);
   in allen anderen Verordnungen der A 2 wird die Richtung Italien steigend gezählt. Wahrscheinlich sind Beginn und Ende des ersten Abschnitts vertauscht (oder der Name der Richtung). Mit vertauschtem Abschnitt sind alle 4 `ja`; die anderen drei
   `nein` (28/2018, 243/2018, 244/2018) sind nur Folgen dieses einen Abschnitts.
3. **StVO ‚BGBl. Nr. 159/1969‘ statt 159/1960** im Eingang (`stvo_fundstelle`): BGBl. II Nr. 273/2021, 12/2023, 41/2023, 239/2024, 95/2025, 97/2025. Wahrscheinlich ein Schreibfehler, der sich fortpflanzt (13 andere schreiben 1960).
4. **Eingang nennt § 100 Abs 5b StVO 1960** (`ermaechtigung_98a`): BGBl. II Nr. 168/2007 (A 22, Kaisermühlentunnel; 2007 war Abs 5b alt die Tatortregel, keine ausdrückliche Verordnungsermächtigung, aber zur Zeit der Verordnung vielleicht die einzige Grundlage; § 98a
   erscheint in den Verordnungen ab 2009) und BGBl. II Nr. 307/2015 (A 2 Wechselabschnitt 2015): 2015 steht § 98a Abs 1 längst im Gesetz, und Abs 5b ist heute eine andere Bestimmung. Für 2015 ist das ein **Kandidat**, für 2007 nur eine Beobachtung.
5. **‚anzuzeigen‘ statt ‚anzukündigen‘** (`ankuendigung_abs4`): dieselben zwei Verordnungen (168/2007, 307/2015); § 98a Abs 4 sagt ‚anzukündigen‘.
6. **‚bildgebend‘ statt ‚bildverarbeitend‘** (`einrichtung_wortlaut`): 41 Verordnungen schreiben ‚bildgebende technische Einrichtung‘, 2 ‚automatisches Geschwindigkeitsmesssystem‘, § 98a Abs 1 sagt ‚bildverarbeitende‘; nur BGBl. II Nr. 28/2018 sagt wie das Gesetz. Nur Wortlaut, `offen`, kein Kandidat.
7. Aufhebungen: Alle 25 aufgehobenen Verordnungen sind älter und stehen nicht mehr im Bestand (kein Kandidat); bei BGBl. II Nr. 307/2015 und 224/2017 schließt die neue nahtlos an den Tag der alten an.

Lücken im Datenbestand: 7 Verordnungen ohne gelesene Abschnitte (siehe oben); eine Lücke zwischen den Verordnungen derselben Strecke (etwa Tunnel ohne Nachfolge) ist nicht Gegenstand eines Satzes (§ 98a verlangt keine Dauerregelung).

## Karte

Die Gruppenseite hat eine Österreich-Karte wie Notare und Straßenverlauf (`karte: "section-control"`, gleiche Geodaten `site/gruppen-geo.json`, Statistik Austria CC BY 4.0, schon im Impressum; nichts von fremden Servern zur Laufzeit; Farben nur über
die vorhandenen CSS-Variablen). Die Orte kommen aus den **Instanzen** (`SectionControlDaten.lean`: Kurztitel, Langtitel, § 1), nicht noch einmal aus dem RIS.

* 62 Ortsangaben in 44 Verordnungen. **Zugeordnet: 16** (14 Gemeinden, 13 Verordnungen; Niederösterreich 6, Oberösterreich 5, Steiermark 1, Kärnten 1 Verordnungen je Land), **nicht zugeordnet: 46** und 1 Verordnung ohne Ort (A 4 Generalerneuerung):
  * 24 **Bauwerke** (Tunnel, Brücken, Hochstraßen, Talübergang): keine Gemeinden, nie geraten.
  * 3 **mehrdeutige Namen**: Gmünd (Niederösterreich und Kärnten), Heiligenkreuz (drei Gemeinden), Bruck (vier). Der erste Treffer wird nicht genommen; nur wo ein anderer Ort derselben Verordnung nah genug liegt, entscheidet die Nähe (Haag → Haag am Hausruck bei Weibern, Hartberg bei Lafnitz).
  * 19 Namen ohne Gemeinde: Amras, Dornach, Flughafen, Franzosenhausweg, Graz Ost, Hochstraß, Hummelhof, Larzenbach, Linz Zentrum, Matzleinsdorf, Mayerling, Oberaich, Prater, Schön, Spittal/Millstätter See, St. Pölten Nord, Urfahr, Wechselabschnitt, Wienerstraße (Ortsteile, Anschlussstellen
    und Bezeichnungen; in den Geodaten der Gruppen stehen Ortschaften nur für Namen, die schon früher gesammelt wurden). Sie stehen auf der Seite unter „nicht zugeordnet“.
* Die Karte zeigt **nicht den Verlauf** der Messstrecken (Straßenkilometer sind keine Koordinaten) und sagt nicht, ob sie heute in Betrieb sind.
* Astro-Bau (einmal, `web/.daten` aus `site/build.py --daten`, dann `pnpm bau`): 2721 Seiten, Schema der Daten ohne Fehler; die Seite `gesetze/gruppen/section-control.html` hat die Karte (14 Punkte). Nicht geprüft: Aussehen im Browser (kein Preview gestartet).

## Handmutanten der Daten

Lokales Skript (nicht im Repo; `tools/mutiere.py` kann getrennte Module nicht): ändert je Mutante eine Stelle in `SectionControlDaten.lean`, baut `SectionControlPruefung` (ein Lean-Prozess zugleich) und erwartet einen Fehler in der Prüfdatei; danach wird die Datei
wiederhergestellt (byteweise geprüft). **24 Mutanten, alle erkannt** (Zahl der Bau-Versuche je Mutante 5 bis 11 s): Inkrafttreten +1 Tag, Ausgabe = Inkrafttreten (zwei Varianten), falscher Tag im Wortlaut, Paragraph 98b, StVO-Fundstelle 1969 → 1960, Fassung im Jahr 2100,
bildgebend statt bildverarbeitend, ankündigen ↔ anzeigen (beide Richtungen), andere Straße im Titel, Beginn = Ende, genannte Länge 100 m, Beginn und Ende der Kollmann-Strecke vertauscht, Wien-Abschnitt gedreht, A-8-Strecke verschoben und verkürzt, aufgehobene Verordnung jünger,
Tag der Aufhebung −1, eine aufgehobene Verordnung noch im Bestand, Änderung entfernt, eine Verordnung fehlt, Gesetzesnummer doppelt, falscher Teil des BGBl. Jeder Satz scheitert an mindestens einem Mutanten; `inkraft_nach_kundmachung`, `ermaechtigung_98a`, `stvo_fundstelle`, `einrichtung_wortlaut`,
`ankuendigung_abs4`, `strasse_im_titel`, `ersatz_nahtlos`, `fassung_unveraendert` scheitern allein, `laenge_stimmt` nur zusammen mit `bestand_zaehlt` (der Bestand zählt die Längen), `ersetzt_nicht_im_bestand` zusammen mit `doppel_zwei`. Die Mutantensätze in der Prüfdatei decken dieselben Stellen
im Lean-Modul ab (Fassung der Daten als Liste, kein zweiter Bau).

## Annahmen und Grenzen (bitte beachten)

* Der **Tag der Kundmachung** ist der Ausgabetag aus dem BGBl-Kopf (‚BGBl. authentisch‘), nicht das Inkrafttreten des RIS; sonst wäre `inkraft_nach_kundmachung` trivial. Wo er fehlt, wäre er `none` (hier fehlt er nie).
* Alle 44 Verordnungen gelten laut RIS (das RIS führt aufgehobene nicht): Zwei überlappende Strecken sind damit zugleich geltend (`doppel_beide_geltend`). Eine befristete Geltung, die nicht im Text der Verordnung steht (‚2017-2018‘ im Kurztitel), ist nicht modelliert.
* Richtung: Die Fahrtrichtung geht vor der Richtungsfahrbahn; ‚beide‘ gilt für beide Richtungen. Die Zählung (steigend/fallend) ist aus Beginn und Ende gelesen; die Sätze gelten für Straßen mit genau einer Straße in § 1 (41 von 44).
* Die 4 Verordnungen in geänderter Fassung sind `offen` bei `fassung_unveraendert`; ob die Stammfassung dasselbe sagte, ist nicht geprüft.
* Ortsnamen sind die der Verordnung, wörtlich; Gemeinden sind aus den Geodaten zugeordnet, nicht aus dem Text.

## Prüfungen (einzeln, laut Auftrag)

* `lake build AustrianLawLean.Gruppen.SectionControl` (Schema): 0,6 s; `…SectionControlDaten`: 0,4 s; `…SectionControlPruefung`: 8,3 s (alle drei zusammen 8,8 s, weit unter 60 s).
* `python3 tools/zitate.py` und `python3 tools/hinweise.py` auf die drei Module: ohne Befund. Zitate: § 98a (beide Fassungen), § 100 Abs 5b alt, § 11 Abs 1 BGBlG im Wortlaut des RIS im Modulkopf.
* `python3 verify/test_gruppen_formal.py`: 123 Tests ok; `python3 verify/test_gesetzesgruppen.py`: 58 ok.
* `python3 tools/gruppen_formal.py --pruefen`: alle sieben Gruppen stimmen; `python3 tools/gruppen_erfasst.py`: 44 Instanzen, 158 Dokumente; `python3 tools/module_erzeugen.py --pruefen`: ok.
* `bash verify/check_sources.sh`: ohne Fehler (eine bekannte Warnung in `KMG/Prospektverfahren.lean`, nicht dieser Auftrag); `python3 verify/hash_gate.py`: ok.
* **Nicht geprüft:** Kein Gate, kein `lake build AustrianLawLean` (Vollbau), kein `verify/check_links.sh`, `check_astro.sh`, keine Negativkontrollen (kein Prüfcode im Sinn von `verify/check_negative.sh` geändert, aber `tools/`-Dateien schon: im PR das Label setzen, wenn gewünscht). Die BGBl-PDFs
  der Kandidaten sind nicht geholt und nicht gelesen. Die Seite im Browser ist nicht angesehen. Keine Ortschaften nachgeladen (Geodaten unverändert).

## Entscheidungen für den Hauptagenten

1. Kandidaten 1 bis 3 am BGBl-PDF prüfen (sparsam holen, 1 Abruf je Sekunde); erst danach entscheiden, ob etwas nach `site/fehler/` oder an offenesrecht.at geht.
2. Ortschaften für die 19 Namen ohne Gemeinde (Amras, Urfahr, Dornach, Matzleinsdorf, …) kämen mit `tools/gesetzesgruppen.py --ortsnamen` und den Statistik-Austria-Datensätzen (`tools/gruppen_geo.py --namen`); das ändert die Geodaten aller Gruppen und braucht neue Downloads, deshalb hier nicht gemacht.
3. Die 7 teilweise erfassten Verordnungen (Rampen) bräuchten ein Schema für Rampenabschnitte; sie sind jetzt ehrlich `offen`.
