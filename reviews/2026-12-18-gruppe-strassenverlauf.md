# Gruppe „Bestimmungen des Straßenverlaufs“ formal erfasst: Bericht (18. 12. 2026)

Branch `gruppe-strassenverlauf` (Worktree `austrian-law-lean-sv`), lokal committet, nicht gepusht. Gruppe `strassenverlauf`: **160 Verordnungen**, die den Verlauf einer Bundesstraße (Autobahn, Schnellstraße, Bundesstraße) oder einer Landesstraße bestimmen: 151 im Bundesgesetzblatt, 9 im Landesgesetzblatt des Burgenlandes. Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen (siehe „Prüfungen“). Issue #1143 ist nicht geändert. An die Betreiber des RIS wurde nichts gemeldet; es gibt keine Seite unter `site/ris-abweichungen/`.

## Was die Gruppe ist

**Bestand.** Der Bestand ist der des RIS (Stichtag von `site/umfang.json`, 9. 12. 2026). Die Regel in `site/gesetzesgruppen.json` (`regel`): Typ `V`, Kurztitel enthält „Straßenverlauf“ (Bund: „Bestimmung des Straßenverlaufes …“, „Änderung“ und „Verlegung des Straßenverlaufes …“, „Aufhebung der Verordnung betreffend die Bestimmung des Straßenverlaufes …“), dazu zwei Verordnungen des Burgenlandes mit anderem Kurztitel (`regel.liste`: 20001138 „Umfahrung Therme Lutzmannsburg“, 20001364 „Verlauf der L 274 Zufahrt Krankenhaus Oberwart“). Das sind **160 Einträge** (151 Bund, 9 Burgenland) mit 334 Bestimmungen im RIS; 330 davon nennen die Instanzen.
Der alte Zuschnitt der Gruppe („Bestimmung des Straßenverlaufes“ am Titelanfang) traf nur 142. Die 18 neuen Mitglieder waren vorher **keiner** Gruppe zugeordnet; die Zuordnung aller anderen Einträge ist byte-gleich (vorher/nachher verglichen).

**Lücke (nicht formalisiert, im Bestand der Gruppe fehlend).** Das RIS führt rund **201 weitere** „Bestimmung des Straßenverlaufes …“-Verordnungen, die es als **aufgehoben** zeigt (194 davon durch BGBl. I Nr. 61/2018 und weitere); die Gruppe enthält nur, was `site/umfang.json` als geltend führt. Dazu kommen zwei aufgehobene Landesstraßen-Verordnungen Vorarlbergs (LGBl. Nr. 20/2006, 37/2003). Die Titelsuche im Altbestand `BgblAlt` ist nicht brauchbar; die Suche in `BgblAuth` fand 27 Treffer (2004 bis 2009). Nicht dazu gehören die Burgenländische „Landesstraßenverordnung“ (20000636) und die Salzburger „Straßenbaugebietsverordnung“.

**Rechtsgrundlage** (alle drei haben jetzt einen Eintrag in `stand/`):

* **Bundesstraßengesetz 1971, § 4** (`stand/BStG-1971-10011428.json`): Der Bundesminister bestimmt den Straßenverlauf (Abs 1, in der Fassung ab 1. 1. 2005 durch Bescheid, Abs 1a: Grundlage ist die Trassenverordnung nach UVP-G). **Neun Fassungen** ab 1. 1. 1994 (NOR12147774 bis NOR40236005), lückenlos, im `stand/` als `historisch`; Anlage 1 (Verzeichnis 1, Autobahnen) und Anlage 2 (Verzeichnis 2, Schnellstraßen) mit **35 Straßen** (18 A und 17 S) als Verzeichnis der Prüfung. Form: „Verordnung“ bis 31. 12. 2004, „Bescheid“ ab 1. 1. 2005; Ressort: Wirtschaftliche Angelegenheiten bis 31. 3. 2002, Verkehr, Innovation und Technologie bis 27. 7. 2021, dann Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie.
* **Burgenländisches Straßengesetz 2005, § 4 Abs 5 und 6** (`stand/Bgld-StrG-2005-20000352.json`): Die Landesregierung bestimmt den Straßenverlauf durch Verordnung; eine Fassung ab 1. 10. 2005.
* **Bundesgesetzblattgesetz 2004, § 11** (`stand/BGBlG-20002988.json`, `dateien` ergänzt): Die Rechtsvorschrift tritt, wenn nichts anderes bestimmt ist, mit Ablauf des Ausgabetags in Kraft (Folgetag).
**Vor dem 1. 1. 1994 führt das RIS keine Fassung von § 4**: dort sind die Zuständigkeits-, Form- und Fassungssätze `offen`, nicht `nein` (56 Verordnungen vor 1994). Schweigen des RIS ist kein Verstoß.

## Aufbau

* `AustrianLawLean/Gruppen/Strassenverlauf.lean`: Schema (`Fundstelle` BGBl/LGBl, `Art`, `Beleg`, `Organ`, `Gesetz`, `Grundlage`, `StrassenArt`, `Strasse`, `Aufhebung`, `Form`, `Fassung`, `Rechtsgrundlagen`, `Verordnung`), die Fassungen und die Sätze; im Kopf die wörtlichen Zitate von § 4 BStG 1971 (je Fassung), § 4 Abs 1a, Bgld. StrG § 4 Abs 5 und 6 und § 11 BGBlG 2004. Baut in unter 1 s.
* `AustrianLawLean/Gruppen/StrassenverlaufDaten.lean`: Rechtsgrundlagen (neun BStG-Fassungen, eine des Bgld. StrG), Verzeichnis (35 Straßen) und **160 Instanzen**, **erzeugt** von `tools/gruppen_formal.py --gruppe strassenverlauf` (nicht von Hand). Baut in 1 s.
* `AustrianLawLean/Gruppen/StrassenverlaufPruefung.lean`: die Sätze als Theoreme mit `decide +kernel` über Fassungen, Bestand und Daten, je mit Gegenproben und Handmutanten. Baut in rund 7 s (siehe „Kernel-Speicher“ unten); 30 Theoreme.
* `tools/gruppen_formal.py`: Abschnitt „Straßenverlauf“ (`sv`, `sv_art`, `sv_organ`, `sv_grundlage`, `sv_aufhebungen`, `sv_gemeinden_land`, `sv_abschnitt_km`, `sv_strassen`, `sv_koerper`, `sv_stueck_ausgabe`, `sv_bstg_fassungen`, `sv_verzeichnis`, `strassenverlauf_lean`); `GRUPPEN` und `--pruefen` kennen sie.
* `tools/gesetzesgruppen.py`: `strassenverlauf_instanzen` (die Karte liest Kurztitel, Straßen, Gemeinden und Länder aus den Instanzen); `sc_orte_zuordnen` kennt jetzt die Länder der Instanz.
* `web/src/pages/gesetze/gruppen/[gruppe].astro`: Hinweistext der Karte (nur dort, wo `strassen`).
* `site/gesetzesgruppen.json`, `stand/*`, `AustrianLawLean.lean`, `site/module.md` (von `tools/module_erzeugen.py`), `verify/test_gruppen_formal.py` (11 Tests `TestStrassenverlauf` mit echten Textbeispielen: BGBl. Nr. 168/1987 B 81, BGBl. II Nr. 366/2005, Stück 1996, LGBl. Nr. 37/2022 Burgenland; dazu `test_gemeinden_aus_dem_wortlaut`), `verify/test_gesetzesgruppen.py` (3 neue Tests für Instanzen, Karte, Länder).

## Instanzen (160)

Eine Instanz ist eine Verordnung: Kurztitel und Art (`bestimmung` 144, `verlauf` 10, `verlegung` 2, `teilweiseAufhebung` 2, `aenderung` 1, `aufhebung` 1), **Fundstelle** (Teil des BGBl., Nummer, Jahr; LGBl.), **Tag der Kundmachung = Ausgabetag** mit Beleg, **Inkrafttreten** (RIS und, wenn der Wortlaut ein anderes Datum nennt, wörtlich), **verordnende Stelle**, Rechtsgrundlage laut Eingang (Gesetz, Paragraph, Absätze, Fassung, „in sinngemäßer Anwendung“), **Straßen** (Kurztitel und Langtitel getrennt), **Gemeinden und Länder**, **Abschnitt** (km a bis km b wörtlich, nur wo genau ein Bereich im Wortlaut steht), **Verlauf** (Wortlaut), **aufgehobene Verordnungen** (mit „teilweise“), Zusatz „geändert/aufgehoben durch“ aus dem RIS.

**Instanzen je Gesetzblatt:**

| Gesetzblatt | Instanzen | Zeitraum |
|---|---|---|
| BGBl. (Altbestand, ohne Teil) | 68 | 1987 bis 1996 |
| BGBl. II | 83 | 1997 bis 2009 (24 ab 2004) |
| **Bund zusammen** | **151** | |
| LGBl. Burgenland | 9 | 2009 bis 2026 |
| **Länder zusammen** | **9** | andere Länder: keine im Bestand |

**Vollständig oder teilweise.** Als *vollständig* gilt eine Instanz, bei der Ausgabetag, verordnende Stelle, Rechtsgrundlage laut Eingang, Straße (Kurztitel), Gemeinde und Verlauf gelesen sind: **148 von 160**. **12 sind teilweise** (`none` oder leer, nie geraten): 3 ohne Rechtsgrundlage im Eingang (BGBl. Nr. 396/1988 und BGBl. II Nr. 153/2000 sowie 293/2000: Aufhebungsverordnungen, deren Eingang keine Ermächtigung liest), 3 ohne Straße im Kurztitel (BGBl. Nr. 689/1993 Graz, BGBl. II Nr. 284/2001 Wien, LGBl. Nr. 52/2017 Lutzmannsburg), 9 ohne Gemeinde (siehe „Karte“). Sonst:

* **Tag der Kundmachung (Ausgabetag): 160 von 160.** 24 aus dem authentischen BGBl. II (`BgblAuth`, ab 2004), 127 aus dem PDF des Stücks (BGBl. 1987 bis 2003; die Stücknummer steht im RIS, das Stück wird im PDF der Ausgabe nachgelesen), 9 aus dem LGBl. (Landesgesetzblatt, `lgbl`). Inkrafttreten im RIS = Ausgabetag + 1 Tag bei **158 von 160** (Ausnahmen: BGBl. II Nr. 366/2005 am Ausgabetag selbst; LGBl. Nr. 25/2011: Ausgabe 23. 3. 2011, RIS-Inkrafttreten 11. 11. 2011, geänderte Fassung).
* **Erlassen (Datum der Verordnung):** nur bei 45 im Langtitel; bei **115 `none`** (alte Langtitel ohne Datum), bewusst nicht als „offen“ gemeldet.
* **Abschnitt (km a bis km b):** 67 mit genau einem Bereich, 93 `none` (kein oder mehrere Bereiche).
* **Straßen** im Kurztitel: 97 Autobahnen, 27 Schnellstraßen, 50 Bundesstraßen, 3 Landesstraßen (in Summe mit Mehrfachnennungen; 29 Verordnungen nennen mehr als eine Straße).
* **Gemeinden:** 151 Verordnungen nennen mindestens eine (Kurztitel, sonst Langtitel oder Wortlaut), 9 keine; **Länder:** 153 nennen mindestens eines (nach den Ämtern der Landesregierungen im Wortlaut, im Burgenland das Land).
* **Eingang:** 148 nennen § 4 BStG, 9 § 4 Bgld. StrG, 3 keinen; 46 Eingänge nennen das UVP-G.
* **Aufhebungen:** 12 Verordnungen heben 17 ältere auf (4 ganz, 13 teilweise).

## Sätze

Alle Rechtssätze sind dreiwertig (`ja`/`nein`/`offen`); `nein` nur bei echtem Verstoß oder echtem Widerspruch im RIS, Hinweise stehen getrennt von Rechtssätzen. Die Sätze sind **an die Fassung der Norm am Tag der Kundmachung** gebunden (`fassungAm`).

| Satz (Name) | Art | Aussage | Ergebnis |
|---|---|---|---|
| `organ_zustaendig_daten` (`organZustaendig`) | Rechtssatz | Die verordnende Stelle ist nach der Fassung von § 4 BStG (Bundesminister) beziehungsweise Bgld. StrG (Landesregierung) am Kundmachungstag zuständig; Ressort stimmt mit der Fassung überein | 69 `ja`, 0 `nein`, 91 `offen` (56 vor 1994 ohne Fassung; 33 Verordnungen des BMVIT zwischen 30. 5. 2000 und 31. 3. 2002, die die Fassung noch beim Wirtschaftsressort führt; 2 Aufhebungen ohne Eingang) |
| `inkraft_stimmt_daten` (`inkraftStimmt`) | Rechtssatz | Ab 2004 tritt die Verordnung mit dem Folgetag der Ausgabe in Kraft (§ 11 Abs 1 BGBlG 2004), außer der Wortlaut sagt anderes | 23 `ja`, 1 `nein` (BGBl. II Nr. 366/2005), 136 `offen` (vor 2004 und Land) |
| `inkraft_nach_kundmachung_daten` (`inkraftNachKundmachung`) | Rechtssatz | Das Inkrafttreten liegt nach dem Tag der Kundmachung | 159 `ja`, 1 `nein` (dieselbe), 0 `offen` |
| `form_wie_fassung_daten` (`formWieFassung`) | Hinweis | Die Form (Verordnung oder Bescheid) entspricht der Fassung am Kundmachungstag | 83 `ja`, 19 `nein` (BGBl. II 2005 bis 2009, die Fassung sagt „durch Bescheid“; kein Verstoßurteil, Übergangsrecht nicht gelesen), 58 `offen` |
| `fundstelle_passt_daten` (`fundstellePasst`) | Konsistenz | Das Gesetzblatt passt zur verordnenden Stelle (Bundesminister: BGBl.; Landesregierung: LGBl.) und die Fundstelle zum Teil des BGBl. (vor 1997 ohne, ab 1997 Teil II) | 160 `ja` |
| `eingang_wie_norm_daten` (`eingangWieNorm`) | Hinweis | Der Eingang nennt die Ermächtigung (§ 4 Abs 1 BStG beziehungsweise § 4 Abs 5 und 6 Bgld. StrG) | 150 `ja`, 3 `nein` (BGBl. Nr. 689/1993 Graz, BGBl. II Nr. 284/2001 Wien, BGBl. II Nr. 261/2004 A 14 Vorarlberg: § 1 Abs 1), 7 `offen` (4 mit § 4 Abs 6 oder 8 und 2, 3 ohne Eingang) |
| `eingang_fassung_daten` (`eingangFassungNichtSpaeter`) | Konsistenz | Die im Eingang genannte Fassung des Gesetzes liegt nicht nach der Verordnung | 154 `ja`, 0 `nein`, 6 `offen` |
| `strasse_im_verzeichnis_daten` (`strasseImVerzeichnis`) | Hinweis | Jede Autobahn oder Schnellstraße des Kurztitels steht heute im Verzeichnis 1 beziehungsweise 2 des BStG | 116 `ja`, 6 `nein` (A 23 in fünf Verordnungen und A 15 in BGBl. Nr. 396/1988: stehen dort nicht mehr), 38 `offen` (B- und L-Straßen, keine Straße) |
| `strasse_im_langtitel_daten` (`strasseImLangtitel`) | Hinweis | Jede Straße des Kurztitels steht auch im Langtitel | 155 `ja`, 2 `nein` (BGBl. Nr. 395/1990, BGBl. II Nr. 366/2005: Kandidaten für Fehler im RIS), 3 `offen` |
| `aufhebung_aelter_daten` (`aufhebungAelter`) | Konsistenz | Jede aufgehobene Verordnung ist älter als die aufhebende | 12 `ja`, 0 `nein`, 148 `offen` (keine Aufhebung) |
| `ersetzt_nicht_im_bestand_daten` (`ersetztNichtImBestand`) | Konsistenz (Hinweis auf Ersetzung) | Eine **ganz** aufgehobene Verordnung steht nicht mehr im Bestand | 2 `ja` (BGBl. Nr. 396/1988: drei Verordnungen der A 15; BGBl. II Nr. 284/2001: eine für Wien), 0 `nein`, 158 `offen` |
| `abschnitt_einmal_daten` (`abschnittEinmal`) | Hinweis (Doppelgänger) | Keine zwei Verordnungen derselben Straße nennen denselben Kilometerbereich, ohne dass eine die andere aufhebt | 67 `ja`, 0 `nein`, 93 `offen` |

Dazu **Ratschen** (gekennzeichnet, keine Rechtssätze): `bestand_zaehlt` (160 / 151 / 9 / 68 / 83, keine Doppelten bei Gesetzesnummer, Dokumentnummer des Kopfs, Fundstelle), `verzeichnis_zaehlt` (35), `eingang_zaehlt`, `strassen_zaehlt`, `gemeinden_zaehlt` (151 und 153) und `fassungen_lueckenlos`, `fassungen_grenzen`, `fassungen_form` (die neun Fassungen schließen lückenlos aneinander, Grenzen und Form). Die **Gegenproben** (`organ_gegenproben` und die weiteren `*_gegenproben`) zeigen an erfundenen Verordnungen, dass jede Wertung auch `nein` liefern kann. **Handmutanten der Daten** (`handmutanten_daten`, neun Mutanten d1 bis d9, siehe „Mutation“).

Keine Zähl- oder Regressionssätze als Rechtssätze, keine zirkulären Sätze; **keine RIS-Nummern einzelner Instanzen im Prüfmodul**: Die Instanzen werden mit Fundstelle benannt (zum Beispiel `zwei 366 2005`, `alt 395 1990`). **Kernel-Speicher:** Eindeutigkeit über Zahlen je Zeichenkette (`zahl`, `fundZahl`, `ordne`, `ohneDoppelteZahlen`), da `eraseDups` auf 160 Zeichenketten `-M 3072` sprengte.

## Auffälligkeiten (RIS-Kandidaten, nichts gemeldet)

Nur Kandidaten: nicht am gedruckten BGBl geprüft, **keine Meldung ohne Go**, kein Eintrag unter `site/ris-abweichungen/`. Sie stehen mit Quelle in `~/scratch/ris-kandidaten.md` (nicht im Repo).

| Verordnung | Auffälligkeit | Stand |
|---|---|---|
| **BGBl. II Nr. 366/2005** | Kurztitel „A 23 Autobahn Südosttangente Wien im Bereich der Stadt Wien“, Langtitel und Wortlaut betreffen die **A 25 Welser Autobahn** (Weißkirchen, Oberösterreich); dazu Inkrafttreten am Ausgabetag (8. 11. 2005), sonst immer Ausgabetag + 1 | Kandidat (Titelfehler und Datum), das Stück 2005 nicht abgerufen. Auf der Karte nicht zugeordnet (Wien widerspricht Oberösterreich) |
| **BGBl. Nr. 395/1990** (10011981) | Kurztitel A 22 Korneuburg, Langtitel und Wortlaut A 21 Alland | Kandidat |
| **BGBl. Nr. 237/1994** (10012307) | Langtitel „… Feistritz an der Gailtal“, Wortlaut „Feistritz an der Gail“ | Kandidat (Schreibweise); auf der Karte nicht zugeordnet |
| LGBl. Nr. 25/2011 (Burgenland) | Ausgabe 23. 3. 2011, Inkrafttreten laut RIS 11. 11. 2011 (geänderte Fassung) | Quelle offen |
| 20001470 | Der Eingang zitiert die Novelle als „BGBl. II Nr. 142/2000“ (statt Teil I) | Verordnungstext selbst |
| 19 Verordnungen BGBl. II 2005 bis 2009 | Sie liegen in einer Fassung von § 4, die „durch Bescheid“ sagt, die Verordnung ist aber eine Verordnung (`formWieFassung` `nein`) | Hinweis, **kein** Fehler; Übergangsrecht nicht gelesen |
| BGBl. Nr. 689/1993 (Graz), BGBl. II Nr. 284/2001 (Wien), BGBl. II Nr. 261/2004 (A 14 Vorarlberg) | Eingang nennt § 1 Abs 1 BStG (Verzeichnisse) statt § 4 | Hinweis (`eingangWieNorm` `nein`), kein Fehler |

Weitere Beobachtungen ohne Kandidatenstatus: bei 3 Verordnungen steht „Verlauf“ oder „Straßenverlauf“ ohne Straße im Kurztitel (10012280 Graz, 20001468 Wien, 20001138 Lutzmannsburg); 6 Meldungen des Erzeugers sind `offen` (siehe oben).

## Karte

Die Gruppenseite zeigt die Österreich-Karte (Typ `strassen`, die Straßen-Karte wie bei `section-control`, Gemeinden der Verordnungen als Punkte; Farben nur über CSS-Variablen mit `light-dark()`, keine Daten fremder Server zur Laufzeit; Quelle im Impressum, `site/gruppen-geo.json` unverändert, keine neuen Downloads). Sie zeigt **nicht den Verlauf der Straßen**, nur die genannten Gemeinden.

**151 von 160 Verordnungen haben Gemeinden, 288 Orte sind genannt, 286 davon sind einer Gemeinde zugeordnet, 2 nicht** (209 Punkte auf der Karte, 9 Länder: Burgenland 13, Niederösterreich 40, Wien 12, Kärnten 14, Steiermark 28, Oberösterreich 18, Salzburg 11, Tirol 12, Vorarlberg 10).

* Die Karte liest Kurztitel, Straßen, Gemeinden und Länder aus den Instanzen (`StrassenverlaufDaten.lean`), nicht aus dem auf 100 Zeichen gekürzten Titel in `site/umfang.json`: **keine abgeschnittenen Titel** mehr. Der alte Weg über den Titel (142 Verordnungen) hatte fünf Fälle ohne Gemeinde im Titel.
* **Gemeinden aus dem Wortlaut** (Kurztitel zuerst, dann Langtitel, dann Wortlaut „im Bereich der Gemeinde(n) …“ oder „im Gemeindegebiet von …“): sieben Verordnungen, die der Kurztitel nicht nennt, haben jetzt Gemeinden (zum Beispiel Neustift-Innermanzing, Arnoldstein und Hohenthurn, Laakirchen und Roitham, Bregenz, Lochau und Kennelbach, Mannersdorf an der Rabnitz). Ein Name am Satzende (nach „wird“, „durch“, „nach“) wird abgeschnitten, nichts geraten.
* **Länder bestimmen bei mehrdeutigen Namen** („Gmünd“, „Leopoldsdorf“, „Krems“, „Höflein“): Zugeordnet wird nur, wenn die Länder der Verordnung oder ein anderer Ort derselben Verordnung genau eine Gemeinde übrig lassen; sonst „nicht zugeordnet“ mit Grund.
* **Nicht zugeordnet (2 Orte, 9 Verordnungen ohne Gemeinde):** „Wien“ in BGBl. II Nr. 366/2005 (Kurztitel Wien, Wortlaut Oberösterreich: Widerspruch) und „Feistritz an der Gailtal“ in BGBl. Nr. 237/1994 (Langtitel; keine Gemeinde, frühere Gemeinde oder Ortschaft dieses Namens); keine Gemeinde nennen: 20003384 (S 1 Laxenburger Straße: Vösendorf steht nur bei der Einsicht der Unterlagen, nicht als Ort der Straße), 20003410 (A 14 Vorarlberg), 10012280 (Graz), 20001468 (Wien), und die Burgenland-Verordnungen 20001036, 20001138, 20001213, 20001364, 20001599 (Ortsangaben nur durch Straßennamen und km).
* **Besondere Zuordnungen** (frühere Gemeinde 13, Schreibweise 4, Kurzform 4): im Abschnitt „Orte mit besonderer Zuordnung“ mit Begründung; Schreibfehler im Titel (Wels-Siezenheim, Keniaten in Tirol, Prinzendorf) verlinken auf die bestehenden Seiten unter `site/ris-abweichungen/` (keine neue Seite).
* **Die Daten aller elf anderen Gruppen sind byte-gleich** vor und nach den Änderungen (`tools/gesetzesgruppen.py --daten` gegen den Hauptzweig verglichen); nur `strassenverlauf` ändert sich. `site/gruppen-geo.json`, `site/gruppen-titel.json` unverändert.
* **Sichtprüfung:** Ein einziger `npm run build`-Lauf der Seite (Astro, 8 s, 2804 Seiten) und die Seite im T3-Browser angesehen (Karte mit neun Ländern, 209 Punkten und Tooltips). Danach wurden `web/.daten` und `web/dist` gelöscht. Beim Bau der Daten (`site/build.py` mit dem Index der API aus dem Hauptzweig vom 16. 12.) meldet das Werkzeug 1079 „gibt es in der API nicht“-Hinweise für andere Seiten (veralteter Index, keine der neuen Seiten); die letzte Änderung am Hinweistext der Karte (Wörter „Titel und Text“) wurde nach dem Bau gemacht und nicht noch einmal gebaut.

## Prüfungen

Einzeln gelaufen (kein Gate, kein Vollbau):

| Prüfung | Ergebnis |
|---|---|
| `lake build AustrianLawLean.Gruppen.StrassenverlaufPruefung` (baut Schema und Daten mit) | ✔ (Schema unter 1 s, Daten 1 s, Prüfung rund 7 s) |
| `python3 tools/zitate.py` (drei Module) | ✔ „OK: Zitate“ |
| `python3 tools/hinweise.py` (drei Module) | ✔ 0 Fehler, 0 Hinweise |
| `python3 -m unittest verify.test_gruppen_formal verify.test_gesetzesgruppen` | 236 Tests ✔ (167 + 69) |
| `python3 verify/test_ris.py` | 87 Tests ✔ |
| `python3 tools/gruppen_formal.py --pruefen` | ✔ (alle 11 Daten stimmen mit der erzeugten Fassung überein) |
| `python3 tools/gruppen_erfasst.py` | `strassenverlauf`: 160 Instanzen, 330 Dokumente |
| `python3 tools/module_erzeugen.py --pruefen` | ✔ (2793 Module) |
| `python3 tools/stand_daten.py pruefen` | ✔ (747 Dateien) |
| `bash verify/check_sources.sh` | ✔ |
| `python3 verify/hash_gate.py` | ✔ |
| `python3 verify/zitate_gate.py` | ✔ (Bestand nicht verschlechtert: 4464 Fehlzitate, Bestand 4494) |
| `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by` | keine |

**Behobener Fehler beim Erzeugen:** Das RIS liefert im Zusatz „geändert durch“ einen Zeilenumbruch mit Wagenrücklauf (`\r\n`); `--pruefen` las die Datei mit normalisiertem Zeilenende und meldete eine Abweichung. Jetzt wird der Umbruch beim Erzeugen vereinheitlicht.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/Strassenverlauf.lean --saetze-in AustrianLawLean/Gruppen/StrassenverlaufPruefung.lean --mut ~/scratch/mut/sv2 -j 2` (Schema; nach `lake build` der Prüfung; rund 5 Minuten, zwei Mutanten gleichzeitig):
**128 Mutanten, 116 gültig, 116 getötet, 0 überlebt, 12 ungültig** (Fehler in einer Definition, zählen nicht). Definitionen ohne Killer: keine. Sätze ohne brechenden Mutanten: 6 von 30 (`bestand_zaehlt`, `fassungen_form`, `verzeichnis_zaehlt`, `eingang_zaehlt`, `strassen_zaehlt`, `gemeinden_zaehlt`; Begründung unten). Das Werkzeug warnt, dass das Zwischenmodul `StrassenverlaufDaten` unverändert bleibt (0 Sätze): Die Daten haben keine Definition, die sich mutieren ließe.

**Erster Lauf:** 129 Mutanten, 111 getötet, **6 überlebt**. Daraufhin: Die Definition `anzahl` (ungenutzt) ist gestrichen. Die fünf anderen sind durch neue Gegenproben (`fassungen_gegenproben`, erfundene Fassungen) getötet: `lueckenlos [] = false` und `&&` zu `||` (leere Liste; Lücke nur im ersten oder nur im zweiten Paar), `lueckenlos` mit offener Fassung vor einer weiteren (`none => true`), `organZustaendig` mit einer Fassung ohne Ressort (`_, none => ja`), `formWieFassung` mit einer Fassung ohne Form (`none => ja`). Der zweite Lauf: 0 Überlebende.

* **Die sechs Sätze ohne Mutanten-Killer** prüfen **Daten** (Zählungen, Eindeutigkeit, Grenzen der Fassungen und Form), keine Definition des Schemas: Ein Mutant des Schemas kann sie nicht brechen. Sie sind Ratschen (gekennzeichnet, ohne Rechtswert) und an die Handmutanten d8 und d9 gebunden (eine Verordnung ohne Gemeinde: 150 statt 151; eine doppelte Fundstelle: 161 und `ohneDoppelteZahlen` falsch).
* **Zwölf ungültige Mutanten** betreffen `Fundstelle.jahr`, `fassungAm`, `Rechtsgrundlagen.fassungen`, `Strasse.imVerzeichnis` und `Verordnung.gemeindeNamen` (reine Projektionen und Verkettungen von `find?`, `contains` und `match`, deren Mutanten nicht übersetzen). Ihr Verhalten binden `fassungen_grenzen`, `organ_gegenproben`, `strasse_gegenproben` und die Handmutanten (`Verordnung.gemeindeNamen` ist die Schnittstelle der Karte und wird in Lean nicht weiter benutzt).

**Handmutanten der Daten** (im Prüfmodul selbst als Theorem `handmutanten_daten`, eine Instanz ändern und die Auswirkungen zählen; neun Mutanten, alle brechen die erwarteten Sätze):

| Mutant | Wirkung |
|---|---|
| d1 BGBl. II Nr. 6/2005: Inkrafttreten einen Tag später | `inkraftStimmt` `nein`: 2 statt 1 |
| d2 BGBl. II Nr. 366/2005: Ausgabetag einen Tag früher | `inkraftStimmt` und `inkraftNachKundmachung` ohne `nein`, 24 `ja` |
| d3 BGBl. II Nr. 6/2005: Landesregierung Burgenland als Organ | `organZustaendig` `nein` (1), `fundstellePasst` `nein` (1) |
| d4 BGBl. II Nr. 366/2005: Ausgabetag 31. 12. 1993 | `formWieFassung` 18 `nein`, 59 `offen`; Zuständigkeit 68 `ja` |
| d5 BGBl. II Nr. 366/2005: Straße A 2 statt A 23 | `strasseImVerzeichnis` 5 `nein`, `strasseImLangtitel` weiter 2 `nein` |
| d6 BGBl. Nr. 395/1990: Langtitel-Straße wie Kurztitel | `strasseImLangtitel` 1 `nein`, 156 `ja` |
| d7 BGBl. Nr. 38/1987 hebt BGBl. Nr. 50/1988 (jünger) auf | `aufhebungAelter` `nein` 1, `ersetztNichtImBestand` `nein` 1 |
| d8 BGBl. Nr. 38/1987: ohne Gemeinde | `gemeinden_zaehlt` 150 statt 151 |
| d9 eine zweite Verordnung mit derselben Fundstelle | 161 statt 160, `ohneDoppelteZahlen` `false` |

## Nicht geprüft

* **Kein Gate** (`verify/gate-run.sh`) und kein Vollbau: Der Auftrag schloss beides aus; die Vollständigkeit der Modulliste prüft `module_erzeugen.py --pruefen`.
* Die 19 BGBl.-II-Verordnungen 2005 bis 2009 mit „Bescheid“ in der Fassung, das Übergangsrecht des BStG und die Frage, ob die Trassenverordnung nach UVP-G ein anderer Rechtsakt ist: **nicht gelesen**; `formWieFassung` ist darum ein Hinweis.
* Die **Wortlaute** der Verordnungen wurden **nicht am gedruckten BGBl/LGBl** verglichen (nur RIS-Text, Ausgabetage der Stücke 1987 bis 2003 aus dem PDF); die Kandidaten sind ungeprüft und **nicht gemeldet**.
* Die 115 `erlassen`-Datumswerte (alte Langtitel) wurden nicht aus anderen Quellen ergänzt.
* **Zuständigkeit vor 1994** und die Ressortzuständigkeit der 33 BMVIT-Verordnungen 2000 bis 2002 (Fassung führt noch das Wirtschaftsressort): `offen`, nicht geprüft, ob eine Bundesministeriengesetz-Novelle das Ressort wechselte.
* Die rund 201 **aufgehobenen** Verordnungen und die zwei aufgehobenen Vorarlberger Verordnungen sind nicht in der Gruppe.
* Eine **andere Landesstraßen-Gesetzgebung** (außer Burgenland) wurde nicht gelesen: im Bestand sind keine Landesverordnungen anderer Länder.
* Die Karte wurde nur in einem Bau und im T3-Browser angesehen (Desktop-Breite); Hell/Dunkel nicht zusätzlich; der Hinweistext nach der letzten Änderung wurde nicht noch einmal gebaut.
