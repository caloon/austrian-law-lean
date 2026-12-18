# Gruppe „Bestimmungen des Straßenverlaufs“ formal erfasst: Bericht (18. 12. 2026)

Branch `gruppe-strassenverlauf` (Worktree `austrian-law-lean-sv`), lokal committet, nicht gepusht. Gruppe `strassenverlauf`: **161 Verordnungen**, die den Verlauf einer Bundesstraße (Autobahn, Schnellstraße, Bundesstraße) oder einer Landesstraße bestimmen: 152 im Bundesgesetzblatt, 9 im Landesgesetzblatt des Burgenlandes. Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen (siehe „Prüfungen“). Issue #1143 ist nicht geändert. An die Betreiber des RIS wurde nichts gemeldet; es gibt keine Seite unter `site/ris-abweichungen/`.

Der erste Stand (Commit `edcf3d52`, 160 Verordnungen) wurde von einem Review geprüft (`reviews/2026-12-18-gruppe-strassenverlauf-review.md`); der Abschnitt **„Review und Fix“** am Ende sagt, was daraufhin geändert ist. Zahlen und Sätze unten sind die des Fix-Stands.

## Was die Gruppe ist

**Bestand.** Der Bestand ist der des RIS (Stichtag von `site/umfang.json`, 9. 12. 2026). Die Regel in `site/gesetzesgruppen.json` (`regel`): Typ `V`, Kurztitel enthält „Straßenverlauf“ (Bund: „Bestimmung des Straßenverlaufes …“, „Änderung“ und „Verlegung des Straßenverlaufes …“, „Aufhebung der Verordnung betreffend die Bestimmung des Straßenverlaufes …“), dazu drei Verordnungen mit anderem Kurztitel (`regel.liste`): zwei des Burgenlandes (20001138 „Umfahrung Therme Lutzmannsburg“, 20001364 „Verlauf der L 274 Zufahrt Krankenhaus Oberwart“) und **BGBl. II Nr. 446/2004** (20003779, A 6 Nordost Autobahn, Spange A 4 – Kittsee), deren Kurztitel im RIS der einer ASVG-Aufwertungsverordnung ist (Review M2). Das sind **161 Einträge** (152 Bund, 9 Burgenland) mit 336 Bestimmungen im RIS; 331 davon nennen die Instanzen. Der Alt-Zuschnitt (Titelanfang) traf nur 142; die 19 anderen Mitglieder waren vorher keiner Gruppe zugeordnet, die Zuordnung aller anderen Einträge ist byte-gleich.

**Lücke (nicht formalisiert, im Bestand der Gruppe fehlend).**

* Das RIS führt rund **201 weitere** „Bestimmung des Straßenverlaufes …“-Verordnungen, die es als **aufgehoben** zeigt (195 durch BGBl. I Nr. 61/2018 zum 31. 12. 2018, sechs früher); die Gruppe enthält nur, was `site/umfang.json` als geltend führt (Regel wie bei den anderen Gruppen). Dazu kommen zwei aufgehobene Landesstraßen-Verordnungen Vorarlbergs (LGBl. Nr. 20/2006, 37/2003). Die Beschreibung der Seite nennt den Zuschnitt (`regel_text`: nur der geltende Bestand). Die Titelsuche im Altbestand `BgblAlt` ist nicht brauchbar; die Suche in `BgblAuth` fand 27 Treffer (2004 bis 2009), alle im Bestand bis auf zwei VfGH-Aufhebungen (Typ K, BGBl. II Nr. 278/2006 und 225/2007) und eine aufgehobene (Nr. 177/2006). Nicht dazu gehören die Burgenländische „Landesstraßenverordnung“ (20000636), die Verordnungen über „Straßenbaugebiet“ (Salzburg) und „Landesstraßenplanungsgebiet“ (Niederösterreich) und die Fahrverbindungen im Zuge eines Betriebes.
* **Salzburg (Review S1): bewusst nicht in der Gruppe, offen.** Das RIS führt für Salzburg **23 geltende Verordnungen der Landesregierung**, die den Verlauf einer Landesstraße neu bestimmen, unter anderem Titelschema und anderer Rechtsgrundlage (Salzburger Landesstraßengesetz): 18 Typ V („Umlegung eines Teilstückes der … Landesstraße (L …)“: 10000532, 10000588, 10000618, 10000647, 10000726, 10000823, 10000983; „Verordnung, mit der ein Teil der … Straße umgelegt wird“: 20000591, 20000592, 20000601, 20000662; „Straßenumlegungsverordnung …“: 20000886, 20000887, 20000995, 20001097, 20001158, 20001567; „Trassenverordnung – Verkehrsentlastung Schüttdorf“: 20001255) und fünf Typ `VO` (10000616, 10000619, 10001145, 20000230, 20000387). Sie gehören inhaltlich zum Thema, haben aber eine andere Rechtsgrundlage (kein Bundesstraßengesetz, kein Burgenländisches Straßengesetz), ein anderes Titelschema (‚Umlegung‘, ‚Trasse‘ statt ‚Straßenverlauf‘) und je eigene Fassungen des Landesstraßengesetzes je Tag; das Schema der Gruppe (Eingang, Verzeichnis, Fassungen von § 4) passt nicht, und `organZustaendig` für Landesregierungen prüft das Land nicht. Sie als **zweites Schema nach diesem Merge** zu erfassen („Breite vor Tiefe“) ist offen, keine Aufgabe dieses Fix-Commits. Tirol, Kärnten, Steiermark, Wien und Oberösterreich haben im RIS nichts Entsprechendes (Titelsuche „Straßenverlauf*“, „Trasse*“, „Umlegung*“, „Verlegung*“, Review).

**Rechtsgrundlage** (Einträge in `stand/`):

* **Bundesstraßengesetz 1971, § 4** (`stand/BStG-1971-10011428.json`): Der Bundesminister bestimmt den Straßenverlauf (Abs 1, in der Fassung ab 1. 1. 2005 durch Bescheid, Abs 1a: Grundlage ist die Trassenverordnung nach UVP-G). **Neun Fassungen** ab 1. 1. 1994 (NOR12147774 bis NOR40236005), lückenlos, im `stand/` als `historisch`; Anlage 1 (Verzeichnis 1, Autobahnen) und Anlage 2 (Verzeichnis 2, Schnellstraßen) mit **36 Straßen** (19 A, darunter die A 23, und 17 S) als Verzeichnis der Prüfung. Form: „Verordnung“ bis 31. 12. 2004, „Bescheid“ ab 1. 1. 2005; Ressort: Wirtschaftliche Angelegenheiten bis 31. 3. 2002, Verkehr, Innovation und Technologie bis 27. 7. 2021, dann Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie. **§ 34 Abs 4 und 5** (NOR40245719, neu in `stand/`): Übergangsrecht der Novelle BGBl. I Nr. 154/2004, für die Form der Verordnungen aus 2005 bis 2009.
* **Bundesministeriengesetz 1986, Anlage zu § 2** (neu, `stand/BMG-1986-10000873.json`): die Fassungen des Teils, der die Bundesstraßen einem Ressort zuweist (bis 31. 3. 1987 Bundesministerium für Bauten und Technik, ‚des Straßenbaues‘; bis 31. 3. 2000 für wirtschaftliche Angelegenheiten; danach für Verkehr, Innovation und Technologie, ‚Angelegenheiten der Bundesstraßen‘): **zwölf Fassungen** von 21. 2. 1986 bis 30. 6. 2012 (NOR12011691 bis NOR40103952), je Tag die Fassung. Danach sind die Teile zusammengelegt und nicht ohne Deutung lesbar; die letzte Verordnung des Bundes ist BGBl. II Nr. 268/2009.
* **Burgenländisches Straßengesetz 2005, § 4 Abs 5 und 6** (`stand/Bgld-StrG-2005-20000352.json`): Die Landesregierung bestimmt den Straßenverlauf durch Verordnung; eine Fassung ab 1. 10. 2005.
* **Beginn der Rechtsverbindlichkeit** (neu `stand/BGBlG-1985-10000816.json`, `stand/BGBlG-1996-10001415.json`, `stand/BGBlG-20002988.json`): § 4 Abs 1 BGBlG 1985 (24. 5. 1985 bis 31. 12. 1996), § 4 Abs 1 des Bundesgesetzblattgesetzes 1996 (im RIS ‚Bundesgesetzblatt 1996‘, BGBl. Nr. 660/1996, 1. 1. 1997 bis 31. 12. 2003) und § 11 Abs 1 BGBlG 2004: überall ‚nach Ablauf des Tages der Kundmachung‘ (Tag der Herausgabe), also der Folgetag der Ausgabe.

**Vor dem 1. 1. 1994 führt das RIS keine Fassung von § 4**: dort ist die **Form** `offen` (56 Verordnungen vor 1994); die **Zuständigkeit** ist über das Bundesministeriengesetz (ab 21. 2. 1986) trotzdem belegt, der Inkrafttretens-Satz über das BGBlG ab 24. 5. 1985. Schweigen des RIS ist kein Verstoß.

## Aufbau

* `AustrianLawLean/Gruppen/Strassenverlauf.lean`: Schema (`Fundstelle` BGBl/LGBl, `Art`, `Beleg`, `Organ`, `Gesetz`, `Grundlage`, `StrassenArt`, `Strasse`, `Aufhebung`, `Form`, `Fassung`, `Rechtsgrundlagen`, `Verordnung`), die Fassungen und die Sätze; im Kopf die wörtlichen Zitate von § 4 BStG 1971 (je Fassung), § 4 Abs 1a, § 34 Abs 4 und 5, Bgld. StrG § 4 Abs 5 und 6, der Anlage zu § 2 des Bundesministeriengesetzes 1986 (Teil C 1986 und Teil K 2009), § 4 Abs 1 BGBlG 1985, § 4 Abs 1 des Bundesgesetzblattgesetzes 1996 und § 11 BGBlG 2004. Baut in unter 1 s.
* `AustrianLawLean/Gruppen/StrassenverlaufDaten.lean`: Rechtsgrundlagen (`bstg`: neun BStG-Fassungen, `bgld`: eine, `bmg`: zwölf, `bgblg`: drei), Verzeichnis (36 Straßen), die Fassungen des Bundesministeriengesetzes und der Vorschriften über den Beginn der Rechtsverbindlichkeit und **161 Instanzen**, **erzeugt** von `tools/gruppen_formal.py --gruppe strassenverlauf` (nicht von Hand). Baut in 1 s.
* `AustrianLawLean/Gruppen/StrassenverlaufPruefung.lean`: die Sätze als Theoreme mit `decide +kernel` über Fassungen, Bestand und Daten, je mit Gegenproben und Handmutanten. Baut in rund 25 s (siehe „Kernel-Speicher“ unten); 41 Theoreme.
* `tools/gruppen_formal.py`: Abschnitt „Straßenverlauf“ (`sv`, `sv_art`, `sv_organ`, `sv_grundlage`, `sv_aufhebungen`, `sv_gemeinden_land`, `sv_abschnitt_km`, `sv_strassen`, `sv_koerper`, `sv_stueck_ausgabe`, `sv_bstg_fassungen`, `sv_bmg_fassungen`, `sv_bgblg_fassungen`, `sv_verzeichnis`, `sv_titel_widerspruch`, `sv_stammfassung`, `strassenverlauf_lean`); `GRUPPEN` und `--pruefen` kennen sie.
* `tools/gesetzesgruppen.py`: `strassenverlauf_instanzen` (die Karte liest Titel, Straßen (die geltenden, `strassenGelten`), Gemeinden, Länder und den Hinweis aus den Instanzen); `sc_orte_zuordnen` kennt die Länder der Instanz; bei Widerspruch zeigt die Spalte „Straße“ den Zusatz „(Kurztitel im RIS weicht ab)“, der Ort trägt den Hinweis als Tooltip.
* `web/src/pages/gesetze/gruppen/[gruppe].astro`: Hinweistext der Karte (nur dort, wo `strassen`).
* `site/gesetzesgruppen.json`, `stand/*`, `AustrianLawLean.lean`, `site/module.md` (von `tools/module_erzeugen.py`), `verify/test_gruppen_formal.py` (`TestStrassenverlauf`, 20 Tests mit echten Textbeispielen: BGBl. Nr. 168/1987 B 81, BGBl. II Nr. 366/2005, Stück 1996, LGBl. Nr. 37/2022 Burgenland, die Anlagen 1 und 2 des BStG im Wortlaut, Kurz-/Langtitel-Widersprüche, Ämter der Landesregierungen, Stammfassung LGBl. Nr. 25/2011, BMG-Kette, BGBlG-Fassungen; dazu `test_gemeinden_aus_dem_wortlaut`), `verify/test_gesetzesgruppen.py` (Tests für Instanzen, Karte, Länder, Widerspruch).

## Instanzen (161)

Eine Instanz ist eine Verordnung: Kurztitel und Art (`bestimmung` 145, `verlauf` 10, `verlegung` 2, `teilweiseAufhebung` 2, `aenderung` 1, `aufhebung` 1), **Fundstelle** (Teil des BGBl., Nummer, Jahr; LGBl.), **Tag der Kundmachung = Ausgabetag** mit Beleg, **Inkrafttreten** (RIS und, wenn der Wortlaut ein anderes Datum nennt, wörtlich), **verordnende Stelle**, Rechtsgrundlage laut Eingang (Gesetz, Paragraph, Absätze, Fassung, „in sinngemäßer Anwendung“), **Straßen** (Kurztitel und Langtitel getrennt), **Gemeinden und Länder**, **Abschnitt** (km a bis km b wörtlich, nur wo genau ein Bereich im Wortlaut steht), **Verlauf** (Wortlaut, bei den Burgenland-Verordnungen weitere Dokumente in `wortlautWeitere`), **aufgehobene Verordnungen** (mit „teilweise“), Zusatz „geändert/aufgehoben durch“ aus dem RIS, der **Langtitel** und, wo Kurztitel und Langtitel des RIS einander widersprechen, ein `titelHinweis`.

**Instanzen je Gesetzblatt:**

| Gesetzblatt | Instanzen | Zeitraum |
|---|---|---|
| BGBl. (Altbestand, ohne Teil) | 68 | 1987 bis 1996 |
| BGBl. II | 84 | 1997 bis 2009 (25 ab 2004) |
| **Bund zusammen** | **152** | |
| LGBl. Burgenland | 9 | 2009 bis 2026 |
| **Länder zusammen** | **9** | andere Länder: keine im Bestand, Salzburg siehe „Lücke“ |

**Vollständig oder teilweise.** Als *vollständig* gilt eine Instanz, bei der Ausgabetag, verordnende Stelle, Rechtsgrundlage laut Eingang, Straße (Kurztitel), Gemeinde und Verlauf gelesen sind: **149 von 161**. **12 sind teilweise** (`none` oder leer, nie geraten): 3 ohne Rechtsgrundlage im Eingang (BGBl. Nr. 396/1988 und BGBl. II Nr. 153/2000 sowie 293/2000: Aufhebungsverordnungen, deren Eingang keine Ermächtigung liest), 3 ohne Straße im Kurztitel (BGBl. Nr. 689/1993 Graz, BGBl. II Nr. 284/2001 Wien, LGBl. Nr. 52/2017 Lutzmannsburg), 9 ohne Gemeinde (siehe „Karte“). Sonst:

* **Tag der Kundmachung (Ausgabetag): 161 von 161.** 25 aus dem authentischen BGBl. II (`BgblAuth`, ab 2004), 127 aus dem PDF des Stücks (BGBl. 1987 bis 2003; die Stücknummer steht im RIS, das Stück wird im PDF der Ausgabe nachgelesen), 9 aus dem LGBl. (`lgbl`). Inkrafttreten im RIS = Ausgabetag + 1 Tag bei **160 von 161** (Ausnahme: BGBl. II Nr. 366/2005 am Ausgabetag selbst). **LGBl. Nr. 25/2011** (Ausgabe 23. 3. 2011): Die Daten nennen jetzt die **Stammfassung** (Inkrafttreten 24. 3. 2011, Dokumente `LBG40011911` bis `LBG40011913`); der Beginn 11. 11. 2011 im RIS ist die Änderung durch LGBl. Nr. 61/2011 (Review S5: ein Fehler des Erzeugers, kein RIS-Fehler).
* **Erlassen (Datum der Verordnung):** nur bei 45 im Langtitel; bei **116 `none`** (alte Langtitel ohne Datum), bewusst nicht als „offen“ gemeldet.
* **Abschnitt (km a bis km b):** 67 mit genau einem Bereich, 94 `none` (kein oder mehrere Bereiche).
* **Straßen** (die geltenden, `strassenGelten`): 98 Autobahnen, 27 Schnellstraßen, 50 Bundesstraßen, 3 Landesstraßen (in Summe mit Mehrfachnennungen; 30 Verordnungen nennen mehr als eine Straße).
* **Gemeinden:** 152 Verordnungen nennen mindestens eine (Kurztitel, sonst Langtitel oder Wortlaut), 9 keine; **Länder:** 156 nennen mindestens eines (nach den Ämtern der Landesregierungen im Wortlaut, im Burgenland das Land).
* **Eingang:** 149 nennen § 4 BStG (je nach Zählweise), 9 § 4 Bgld. StrG, 3 keinen; 47 Eingänge nennen das UVP-G.
* **Aufhebungen:** 12 Verordnungen heben 17 ältere auf (4 ganz, 13 teilweise).

## Sätze

Alle Rechtssätze sind dreiwertig (`ja`/`nein`/`offen`); `nein` nur bei echtem Verstoß oder echtem Widerspruch im RIS, Hinweise stehen getrennt von Rechtssätzen. Die Sätze sind **an die Fassung der Norm am Tag der Kundmachung** gebunden (`fassungAm`).

| Satz (Name) | Art | Aussage | Ergebnis |
|---|---|---|---|
| `organ_zustaendig_daten` (`organZustaendig`) | Rechtssatz | Die verordnende Stelle ist am Kundmachungstag zuständig: Ressort wie in § 4 BStG (Bundesminister) **oder** wie in der Anlage zu § 2 BMG 1986 (Fassung je Tag), Landesregierung nach Bgld. StrG | 158 `ja`, 0 `nein`, 3 `offen` (die drei Aufhebungen ohne Eingang); vor 1994 55 `ja` (BMG ab 21. 2. 1986), 1 `offen` (vor 1986) |
| `inkraft_stimmt_daten` (`inkraftStimmt`) | Rechtssatz | Das Inkrafttreten ist der Folgetag der Ausgabe (§ 4 Abs 1 BGBlG 1985, § 4 Abs 1 Bundesgesetzblattgesetz 1996, § 11 Abs 1 BGBlG 2004, je nach Ausgabetag), außer der Wortlaut sagt anderes | 151 `ja`, 1 `nein` (BGBl. II Nr. 366/2005), 9 `offen` (Landesblätter) |
| `inkraft_nach_kundmachung_daten` (`inkraftNachKundmachung`) | Rechtssatz | Das Inkrafttreten liegt nach dem Tag der Kundmachung | 160 `ja`, 1 `nein` (dieselbe), 0 `offen` |
| `form_wie_fassung_daten` (`formWieFassung`) | Hinweis | Die Form (Verordnung oder Bescheid) entspricht der Fassung am Kundmachungstag; sagt sie ‚Bescheid‘, gilt die im Eingang genannte Fassung (Jahrgang vor 2005: noch ‚durch Verordnung‘, § 34 Abs 4 und 5 BStG) | 103 `ja`, **0 `nein`** (vorher 19), 58 `offen` (56 vor 1994, 2 Aufhebungen ohne Eingang); ein `nein` ist nicht vorgesehen |
| `fundstelle_passt_daten` (`fundstellePasst`) | Konsistenz | Das Gesetzblatt passt zur verordnenden Stelle und die Fundstelle zum Teil des BGBl. | 161 `ja` |
| `eingang_wie_norm_daten` (`eingangWieNorm`) | Hinweis | Der Eingang nennt die Ermächtigung (§ 4 Abs 1 BStG beziehungsweise § 4 Abs 5 und 6 Bgld. StrG) | 151 `ja`, 3 `nein` (BGBl. Nr. 689/1993 Graz, BGBl. II Nr. 284/2001 Wien, BGBl. II Nr. 261/2004 A 14 Vorarlberg: § 1 Abs 1), 7 `offen` |
| `eingang_fassung_daten` (`eingangFassungNichtSpaeter`) | Konsistenz | Die im Eingang genannte Fassung des Gesetzes liegt nicht nach der Verordnung | 155 `ja`, 0 `nein`, 6 `offen` |
| `strasse_im_verzeichnis_daten` (`strasseImVerzeichnis`) | Hinweis | Jede (geltende) Autobahn oder Schnellstraße steht heute im Verzeichnis 1 beziehungsweise 2 des BStG | 122 `ja`, **1 `nein`** (A 15 in BGBl. Nr. 396/1988; **die A 23 steht im Verzeichnis**, Review M1: das Verzeichnis hatte sie wegen des Erzeugers nicht), 38 `offen` |
| `strasse_im_langtitel_daten` (`strasseImLangtitel`) | Hinweis | Jede Straße des Kurztitels steht auch im Langtitel | 156 `ja`, 2 `nein` (BGBl. Nr. 395/1990, BGBl. II Nr. 366/2005: Kandidaten für Fehler im RIS), 3 `offen` |
| `widerspruch_gemeldet_daten` (`widerspruchGemeldet`) | Konsistenz | Wo Kurztitel und Langtitel in der Straße einander widersprechen, trägt die Verordnung einen `titelHinweis` | 2 `ja`, 0 `nein`, 159 `offen` |
| `erlassen_vor_kundmachung_daten` (`erlassenVorKundmachung`) | Hinweis | Die Verordnung ist nicht nach dem Tag der Kundmachung erlassen | 45 `ja`, 0 `nein`, 116 `offen` (kein Datum im Langtitel) |
| `gemeinde_im_wortlaut_daten`, `gemeinde_im_wortlaut_teil1` bis `teil3` (`gemeindeImWortlaut`) | Hinweis | Jede Gemeinde (so wie auf der Karte) kommt im Langtitel oder Wortlaut vor | 149 `ja`, 3 `nein` (Schreibfehler im Kurztitel: BGBl. Nr. 757/1990 ‚Keniaten in Tirol‘, 593/1993 ‚Wels-Siezenheim‘, BGBl. II Nr. 73/2002 ‚Prinzendorf‘), 9 `offen` (keine Gemeinde); in drei Sätzen, weil die Suche den Kernel-Speicher sprengt |
| `aufhebung_aelter_daten` (`aufhebungAelter`) | Konsistenz | Jede aufgehobene Verordnung ist älter als die aufhebende | 12 `ja`, 0 `nein`, 149 `offen` (keine Aufhebung) |
| `ersetzt_nicht_im_bestand_daten` (`ersetztNichtImBestand`) | Konsistenz | Eine **ganz** aufgehobene Verordnung steht nicht mehr im Bestand | 2 `ja` (BGBl. Nr. 396/1988: drei Verordnungen der A 15; BGBl. II Nr. 284/2001: eine für Wien), 0 `nein`, 159 `offen` |
| `abschnitt_einmal_daten` (`abschnittEinmal`) | Hinweis (Doppelgänger) | Keine zwei Verordnungen derselben Straße nennen denselben Kilometerbereich, ohne dass eine die andere aufhebt | 67 `ja`, 0 `nein`, 94 `offen` |

Dazu **Ratschen** (gekennzeichnet, keine Rechtssätze): `bestand_zaehlt` (161 / 152 / 9 / 68 / 84, 25 Belege aus BgblAuth, 127 aus dem PDF, keine Doppelten bei Gesetzesnummer, Dokumentnummer des Kopfs, Fundstelle), `verzeichnis_zaehlt` (36: 19 A, 17 S, A 23 darin, A 15 nicht), `eingang_zaehlt`, `strassen_zaehlt`, `gemeinden_zaehlt` (152 und 156) und `fassungen_lueckenlos` (BStG 9, BGBlG 3 lückenlos, BMG 12 `aneinander`, letzte bis 30. 6. 2012), `fassungen_grenzen`, `fassungen_form` (Grenzen und Form). Die **Gegenproben** (`organ_gegenproben`, `form_gegenproben`, `inkraft_gegenproben`, `strasse_gegenproben`, `titel_gegenproben`, `abschnitt_gegenproben`, `fassungen_gegenproben` und die weiteren) zeigen an erfundenen Verordnungen (`muster`, nicht aus dem RIS), dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert (`formWieFassung` nur `ja`/`offen`) und an jeder Grenze einer Fassung umspringt.

Keine Zähl- oder Regressionssätze als Rechtssätze, keine zirkulären Sätze; **keine RIS-Nummern einzelner Instanzen im Prüfmodul**: Die Instanzen werden mit Fundstelle benannt (zum Beispiel `zwei 366 2005`, `alt 395 1990`). **Kernel-Speicher:** Eindeutigkeit über Zahlen je Zeichenkette (`zahl`, `fundZahl`, `ordne`, `ohneDoppelteZahlen`), da `eraseDups` auf 160 Zeichenketten `-M 3072` sprengte; die Suche nach Gemeinden im Wortlaut (`teilVon`) und die Handmutanten stehen deshalb in mehreren Theoremen (je ein Teil der Daten, nie alle 161 in einer Suche).

## Auffälligkeiten (RIS-Kandidaten, nichts gemeldet)

Vier Fälle (die ersten vier Zeilen) sind am Original (RIS, `BgblPdf` und `BgblAuth`, authentisch) geprüft (Review Punkt 5, für BGBl. Nr. 546/1994 im Fix am PDF des Stücks 1994 gelesen). **Keine Meldung ohne Go**, kein Eintrag unter `site/ris-abweichungen/`. Sie stehen mit Quelle in `~/scratch/ris-kandidaten.md` (nicht im Repo). Seit dem Fix werden die vier Fälle in den Daten **richtig** geführt (Straße, Gemeinden und Titel aus dem Langtitel und dem Wortlaut, `titelHinweis` an der Verordnung, `widerspruchGemeldet`).

| Verordnung | Original (Gesetzblatt) | Ergebnis |
|---|---|---|
| **BGBl. II Nr. 366/2005** (20004415) | Ausgegeben 8. 11. 2005, Titel „A 25 Welser Autobahn – Anschlussstelle Weißkirchen (Vollausbau) … Weißkirchen an der Traun“, Eingang „… in der Fassung BGBl. I Nr. 95/2004“, kein Inkrafttretensdatum | **Fehler im RIS**: der Kurztitel „A 23 … Stadt Wien“ widerspricht dem Gesetzblatt und BgblAuth (A 25); das Inkrafttreten im RIS 8. 11. 2005 statt 9. 11. 2005 (Folgetag, § 11 BGBlG). Daten: A 25, Weißkirchen an der Traun (Oberösterreich); `inkraftStimmt` und `inkraftNachKundmachung` bleiben `nein` (die beiden einzigen) |
| **BGBl. Nr. 395/1990** (10011981) | Stück 158, ausgegeben 12. 7. 1990, Titel „A 21 Wiener Außenring Autobahn – Anschlußstelle Alland/West im Bereich der Marktgemeinde Alland“ | **Fehler im RIS**: der Kurztitel (A 22 Korneuburg West/Leobendorf, B 208, B 3, B 6) stammt von einer anderen Verordnung (1992). Daten: A 21, Alland |
| **BGBl. Nr. 546/1994** (10012414) | Stück 1994 (Ausgabe 15. 7. 1994), Inhaltsverzeichnis: „Bestimmung des Straßenverlaufes der A 1 West Autobahn – Anschlußstelle Melk (Umbau) im Bereich der Stadtgemeinde Melk“ | **Fehler im RIS** (neuer Fund des Fixes): der Kurztitel nennt „Anschlußstelle ‚Loosdorf‘ im Bereich der Gemeinden Loosdorf und Hürm“. Daten: A 1, Melk |
| **BGBl. II Nr. 446/2004** (20003779) | `BgblAuth`: „A 6 Nordost Autobahn, Abschnitt Spange A 4 – Kittsee“ (25. 11. 2004) | **Fehler im RIS**: der Kurztitel der Gesetzesnummer ist der der ASVG-Aufwertung für 2006 (das RIS hat Nr. 446/2004 und 446/2005 verwechselt). In die Gruppe aufgenommen (`regel.liste`), Titel, Straße, Gemeinden und Länder (Niederösterreich, Burgenland) aus dem Langtitel und den Ämtern der Landesregierungen im Wortlaut |
| **BGBl. Nr. 237/1994** (10012307) | Stück 72, ausgegeben 29. 3. 1994, Titel „… Feistritz an der Gail“ | **Fehler im RIS**: der Langtitel schreibt „Feistritz an der Gailtal“, der Wortlaut „Feistritz an der Gail“. Beide Schreibweisen stehen in den Daten; auf der Karte der Ort „Feistritz an der Gailtal“ nicht zugeordnet (Review K5, unverändert) |
| 20001470 (BGBl. II Nr. 286/2001) | Ausgegeben 10. 8. 2001: „… zuletzt geändert durch das Bundesgesetz BGBl. II Nr. 142/2000“ | **Fehler im Gesetzblatt selbst** (die Novelle ist BGBl. I Nr. 142/2000); RIS und Erzeuger geben es getreu wieder; kein RIS-Kandidat |
| LGBl. Nr. 25/2011 (Burgenland) | Ausgabe 23. 3. 2011 | **Kein Fehler im RIS**: die Daten hatten den Beginn der geänderten Fassung (11. 11. 2011); behoben (Stammfassung, 24. 3. 2011) |
| 19 Verordnungen BGBl. II 2005 bis 2009 | – | Hinweis, kein Fehler: nennen im Eingang die Fassung vor der Novelle BGBl. I Nr. 154/2004, Übergangsrecht § 34 Abs 4 und 5 BStG; `formWieFassung` nicht mehr `nein` |
| BGBl. Nr. 689/1993 (Graz), BGBl. II Nr. 284/2001 (Wien), BGBl. II Nr. 261/2004 (A 14 Vorarlberg) | – | Hinweis (`eingangWieNorm` `nein`), kein Fehler: der Eingang nennt § 1 Abs 1 BStG (Verzeichnisse) statt § 4 |

Weiter Schreibfehler im Kurztitel (`gemeindeImWortlaut` `nein`, bereits im Abweichungsverzeichnis der Webseite): BGBl. Nr. 757/1990 (‚Keniaten in Tirol‘ statt Kematen), BGBl. Nr. 593/1993 (‚Wels-Siezenheim‘ statt Wals-Siezenheim), BGBl. II Nr. 73/2002 (‚Prinzendorf‘). Bei 3 Verordnungen steht „Verlauf“ oder „Straßenverlauf“ ohne Straße im Kurztitel (10012280 Graz, 20001468 Wien, 20001138 Lutzmannsburg); 6 Meldungen des Erzeugers sind `offen` (396/1988, 689/1993, 153/2000, 293/2000, 20001138, 284/2001).

## Karte

Die Gruppenseite zeigt die Österreich-Karte (Typ `strassen`, die Straßen-Karte wie bei `section-control`, Gemeinden der Verordnungen als Punkte; Farben nur über CSS-Variablen mit `light-dark()`, keine Daten fremder Server zur Laufzeit; Quelle im Impressum, `site/gruppen-geo.json` unverändert, keine neuen Downloads). Sie zeigt **nicht den Verlauf der Straßen**, nur die genannten Gemeinden.

**152 von 161 Verordnungen haben Gemeinden, 294 Orte sind genannt, 293 davon sind einer Gemeinde zugeordnet, 1 nicht** (218 Punkte auf der Karte, 9 Länder: Burgenland 14, Niederösterreich 41, Wien 12, Kärnten 14, Steiermark 28, Oberösterreich 19, Salzburg 11, Tirol 12, Vorarlberg 10).

* Die Karte liest Titel, Straßen, Gemeinden, Länder und Hinweis aus den Instanzen (`StrassenverlaufDaten.lean`), nicht aus dem auf 100 Zeichen gekürzten Titel in `site/umfang.json`: **keine abgeschnittenen Titel**.
* **Straße und Gemeinden bei Widerspruch** (Fix, Review M3): Wo der Kurztitel des RIS dem Langtitel widerspricht (A 22 gegen A 21, A 23 gegen A 25; Loosdorf und Hürm gegen Melk), gelten die Straße und die Gemeinden des Langtitels und des Wortlauts: BGBl. Nr. 395/1990 sitzt in **Alland** (vorher Korneuburg und Leobendorf), BGBl. II Nr. 366/2005 in **Weißkirchen an der Traun** (vorher „nicht zugeordnet“), BGBl. Nr. 546/1994 in **Melk** (statt Loosdorf und Hürm). Die Spalte „Straße“ trägt den Zusatz „(Kurztitel im RIS weicht ab)“, der Ort den Hinweis als Tooltip.
* **Gemeinden aus dem Wortlaut** (Kurztitel zuerst, dann Langtitel, dann Wortlaut „im Bereich der Gemeinde(n) …“ oder „im Gemeindegebiet von …“): sieben Verordnungen, die der Kurztitel nicht nennt, haben Gemeinden. Ein Name am Satzende (nach „wird“, „durch“, „nach“) wird abgeschnitten, nichts geraten.
* **Länder bestimmen bei mehrdeutigen Namen** („Gmünd“, „Leopoldsdorf“, „Krems“, „Höflein“): Zugeordnet wird nur, wenn die Länder der Verordnung oder ein anderer Ort derselben Verordnung genau eine Gemeinde übrig lassen; sonst „nicht zugeordnet“ mit Grund.
* **Nicht zugeordnet (1 Ort, 9 Verordnungen ohne Gemeinde):** „Feistritz an der Gailtal“ in BGBl. Nr. 237/1994 (Langtitel; keine Gemeinde, frühere Gemeinde oder Ortschaft dieses Namens); keine Gemeinde nennen: 20003384 (S 1 Laxenburger Straße: Vösendorf steht nur bei der Einsicht der Unterlagen, nicht als Ort der Straße), 20003410 (A 14 Vorarlberg), 10012280 (Graz), 20001468 (Wien) und die Burgenland-Verordnungen ohne Gemeinde im Titel.
* **Besondere Zuordnungen** (frühere Gemeinde 13, Schreibweise 4, Kurzform 4): im Abschnitt „Orte mit besonderer Zuordnung“ mit Begründung; Schreibfehler im Titel (Wels-Siezenheim, Keniaten in Tirol, Prinzendorf) verlinken auf die bestehenden Seiten unter `site/ris-abweichungen/` (keine neue Seite).
* **Die Daten aller elf anderen Gruppen sind unverändert** (`tools/gesetzesgruppen.py`: `strassenverlauf` ändert sich, die Tests der anderen Gruppen laufen unverändert). `site/gruppen-geo.json`, `site/gruppen-titel.json` unverändert.
* **Sichtprüfung:** am ersten Stand gemacht (ein Bau der Seite und Ansicht im T3-Browser); nach dem Fix **nicht** noch einmal gebaut (kein npm, Auftrag): Geändert ist nur der Inhalt der Spalte „Straße“ und die Zuordnung dreier Verordnungen, nicht der Aufbau der Seite.

## Prüfungen

Einzeln gelaufen (kein Gate, kein Vollbau), Stand des Fix-Commits:

| Prüfung | Ergebnis |
|---|---|
| `lake build AustrianLawLean.Gruppen.StrassenverlaufPruefung` (baut Schema und Daten mit) | ✔ (Schema unter 1 s, Daten 1 s, Prüfung rund 25 s) |
| `python3 tools/zitate.py` (drei Module) | ✔ „OK: Zitate“ (auch die neuen Zitate: BMG Teile C und K, BGBlG 1985, Bundesgesetzblattgesetz 1996, § 34 Abs 4) |
| `python3 tools/hinweise.py` (drei Module) | ✔ 0 Fehler, 0 Hinweise |
| `python3 verify/test_gruppen_formal.py` | 175 Tests ✔ |
| `python3 verify/test_gesetzesgruppen.py` | 69 Tests ✔ |
| `python3 verify/test_ris.py` | 87 Tests ✔ |
| `python3 verify/test_umfang_karte.py` | 29 Tests ✔ |
| `python3 tools/gruppen_formal.py --pruefen` | ✔ (alle 10 Daten stimmen mit der erzeugten Fassung überein) |
| `python3 tools/gruppen_erfasst.py` | `strassenverlauf`: 161 Instanzen, 331 Dokumente |
| `python3 tools/module_erzeugen.py --pruefen` | ✔ (2793 Module) |
| `python3 tools/stand_daten.py pruefen` | ✔ (750 Dateien: drei neue, `BStG-1971` ergänzt) |
| `bash verify/check_sources.sh` | ✔ |
| `python3 verify/hash_gate.py` | ✔ |
| `python3 verify/zitate_gate.py` | ✔ (Ratsche gehalten: 4464 Fehlzitate, Bestand 4494) |
| `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by` | keine |

**Behobener Fehler beim Erzeugen (erster Stand):** Das RIS liefert im Zusatz „geändert durch“ einen Zeilenumbruch mit Wagenrücklauf (`\r\n`); `--pruefen` las die Datei mit normalisiertem Zeilenende und meldete eine Abweichung. Jetzt wird der Umbruch beim Erzeugen vereinheitlicht.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/Strassenverlauf.lean --saetze-in AustrianLawLean/Gruppen/StrassenverlaufPruefung.lean --mut ~/scratch/mut/sv-fix2 -j 2` (Schema; nach `lake build` der Prüfung; **rund 40 Minuten**, zwei Mutanten gleichzeitig; Stand nach dem Fix, vor den beiden letzten Gegenproben):
**177 Mutanten, 157 gültig, 149 getötet, 8 überlebt, 20 ungültig** (Fehler in einer Definition, zählen nicht). Definitionen ohne Killer: keine. Das Werkzeug warnt, dass das Zwischenmodul `StrassenverlaufDaten` unverändert bleibt (0 Sätze): Die Daten haben keine Definition, die sich mutieren ließe.

**Die 8 Überlebenden** (alle im Fix neu hinzugekommener oder erweiterter Code): `aneinander` (die Liste der BMG-Fassungen; `[] => false`, `&&` zu `||`, `none => true`: drei Mutanten, weil bisher nur `lueckenlos` Gegenproben hatte) und der neue Zweig von `formWieFassung` für ‚Bescheid‘ (Übergangsrecht: Stichtag 31. 12. des Jahrgangs, `< 2005` zu `< 2006` und `≤ 2005`, `&&` zu `||`: fünf Mutanten). Daraufhin zwei neue Sätze mit erfundenen Fassungen: `aneinander_gegenproben` (leer, eine, anschließende Fassungen; Lücke im ersten und im zweiten Paar; offene Fassung vor einer weiteren) und `form_uebergang_gegenproben` (Jahrgang 2004 mit Verordnung am 31. 12. `ja`; Jahrgang 2005 und ‚Verordnung‘ am 31. 12. `offen`; Jahrgang 2004 mit ‚Bescheid‘ am 31. 12. `offen`; keine Fassung am 31. 12. und kein Jahrgang im Eingang `offen`; die Fassungen enden am 30. und beginnen am 31. 12., damit auch der Tag selbst gebunden ist). **Nachlauf** (`--def aneinander --def formWieFassung`, `~/scratch/mut/sv-fix3`): 29 Mutanten, 24 gültig, **24 getötet, 0 überlebt**, 5 ungültig. Der volle Lauf wurde danach nicht wiederholt (die Gegenproben ändern nur das Prüfmodul).

**Erster Lauf des ersten Stands:** 129 Mutanten, 6 überlebt (unter anderem `lueckenlos`, `organZustaendig` mit Fassung ohne Ressort); damals durch `fassungen_gegenproben` getötet und die ungenutzte Definition `anzahl` gestrichen.

* **Die sieben Sätze ohne Mutanten-Killer** (`bestand_zaehlt`, `fassungen_form`, `verzeichnis_zaehlt`, `eingang_zaehlt`, `strassen_zaehlt`, `gemeinden_zaehlt`, `gemeinde_im_wortlaut_daten`) prüfen **Daten** (Zählungen, Eindeutigkeit, Grenzen der Fassungen und Form, die Zahl der Verordnungen ohne Gemeinde), keine Definition des Schemas: Ein Mutant des Schemas kann sie nicht brechen. Sie sind Ratschen (gekennzeichnet, ohne Rechtswert) und an die Handmutanten d8 und d9 gebunden (eine Verordnung ohne Gemeinde: 151 statt 152; eine doppelte Fundstelle: 162 und `ohneDoppelteZahlen` falsch).
* **Zwanzig ungültige Mutanten** betreffen `Fundstelle.jahr`, `fassungAm`, `Rechtsgrundlagen.fassungen`, `Strasse.imVerzeichnis` und `Verordnung.gemeindeNamen` (reine Projektionen und Verkettungen von `find?`, `contains` und `match`, deren Mutanten nicht übersetzen). Ihr Verhalten binden `fassungen_grenzen`, `organ_gegenproben`, `strasse_gegenproben` und die Handmutanten (`Verordnung.gemeindeNamen` ist die Schnittstelle der Karte und wird in Lean nicht weiter benutzt).

**Handmutanten der Daten** (im Prüfmodul selbst als Theoreme `handmutanten_daten`, `_strasse`, `_aufhebung`, `_hinweis`, `_gemeinde`: eine Instanz ändern und die Auswirkungen zählen; 14 Mutanten, alle brechen die erwarteten Sätze):

| Mutant | Wirkung |
|---|---|
| d1 BGBl. II Nr. 6/2005: Inkrafttreten einen Tag später | `inkraftStimmt` `nein`: 2 statt 1 |
| d2 BGBl. II Nr. 366/2005: Ausgabetag einen Tag früher | `inkraftStimmt` und `inkraftNachKundmachung` ohne `nein`, 152 `ja` |
| d3 BGBl. II Nr. 6/2005: Landesregierung Burgenland als Organ | `organZustaendig` `nein` (1), `fundstellePasst` `nein` (1) |
| d10 dieselbe: Bundesminister „Bauten und Technik“ (2005) | `organZustaendig` `nein` (1), 157 `ja` |
| d4 BGBl. II Nr. 366/2005: Ausgabetag 31. 12. 1993 | `formWieFassung` 102 `ja`, 59 `offen`; Zuständigkeit 157 `ja`, 1 `nein` |
| d5 BGBl. Nr. 38/1987: Straße A 15 | `strasseImVerzeichnis` 2 `nein`, `strasseImLangtitel` weiter 2 `nein` |
| d6 BGBl. Nr. 395/1990: Langtitel-Straße wie Kurztitel | `strasseImLangtitel` 1 `nein`, 157 `ja`, `widerspruchGemeldet` `ja` 1 |
| d7 BGBl. Nr. 38/1987 hebt BGBl. Nr. 50/1988 (jünger) auf | `aufhebungAelter` `nein` 1, `ersetztNichtImBestand` `nein` 1 |
| d8 BGBl. Nr. 38/1987: ohne Gemeinde | `gemeinden_zaehlt` 151 statt 152 |
| d9 eine zweite Verordnung mit derselben Fundstelle | 162 statt 161, `ohneDoppelteZahlen` `false` |
| d11 BGBl. Nr. 38/1987: `erlassen` ein Jahr nach der Ausgabe | `erlassenVorKundmachung` `nein` 1, `ja` 44 |
| d12 BGBl. Nr. 38/1987: Inkrafttreten um fünf Tage verschoben | `inkraftStimmt` `nein` 2 |
| d13 BGBl. Nr. 395/1990: Gemeinden aus dem falschen Kurztitel | `gemeindeImWortlaut` `nein` 3 statt 2 (erster Teil der Daten) |
| d14 BGBl. Nr. 395/1990: Hinweis gestrichen | `widerspruchGemeldet` `nein` 1 |

**Handmutanten des Reviewers** (`~/scratch/mut/sv-review/run.py`, Kopie mit angepassten Mutanten, nur das Datenmodul wird ersetzt, danach das unveränderte Prüfmodul; Lauf in `~/scratch/mut/sv-fix2-hand/`): m1 Ressort (getötet: `organ_zustaendig_daten`), m2 Inkrafttreten vor Ausgabe LGBl. (`inkraft_nach_kundmachung_daten`), m3 falsches Gesetz (`eingang_wie_norm_daten`, `organ_zustaendig_daten`), m4 Aufhebung einer Verordnung im Bestand (`aufhebung_aelter_daten`, `ersetzt_nicht_im_bestand_daten`), m5 doppelter Abschnitt (`abschnitt_einmal_daten`), **s6** `erlassen` nach Ausgabe (`erlassen_vor_kundmachung_daten`), **s7** Inkrafttreten vor 2004 um fünf Tage (`inkraft_stimmt_daten`), **s9** falsche Gemeinde (`gemeinde_im_wortlaut_teil1`): **alle getötet**; s6, s7 und s9 überlebten im ersten Stand. **Überlebt: s8** (Länder einer Verordnung falsch: Daten nur für die Karte) und **s10** (Text des Verlaufs ersetzt: Prosa): beide wie im Review bewusst ohne Satz (Zählung ≥ `isSome`).

## Nicht geprüft

* **Kein Gate** (`verify/gate-run.sh`), kein Vollbau, kein `npm`: Der Auftrag schloss das aus; die Vollständigkeit der Modulliste prüft `module_erzeugen.py --pruefen`. Die Seite wurde nach dem Fix nicht noch einmal gebaut.
* Die **Form** der 56 Verordnungen **vor dem 1. 1. 1994** (Stammfassung BGBl. Nr. 286/1971 und Novellen im alten BGBl): `offen`, nicht gelesen (Review S3, letzter Punkt: Handarbeit je Novelle). Die **Zuständigkeit** ist seit dem Fix über das Bundesministeriengesetz belegt (ab 21. 2. 1986); vor dem 21. 2. 1986 gibt es im Bestand keine Verordnung.
* Die **Wortlaute** der Verordnungen wurden **nicht am gedruckten BGBl/LGBl** verglichen (nur RIS-Text, Ausgabetage der Stücke 1987 bis 2003 aus dem PDF; am Gesetzblatt selbst die Fälle der Tabelle „Auffälligkeiten“); die Kandidaten sind **nicht gemeldet**.
* Die 116 `erlassen`-Datumswerte (alte Langtitel) wurden nicht aus anderen Quellen ergänzt.
* Die rund 201 **aufgehobenen** Verordnungen und die zwei aufgehobenen Vorarlberger Verordnungen sind nicht in der Gruppe.
* **Salzburg** (23 Umlegungs- und Trassenverordnungen): nicht erfasst, siehe „Lücke“; **andere Länder** (außer Burgenland und Salzburg): im RIS nichts Entsprechendes gefunden (Review), die Landesstraßengesetze selbst nicht gelesen.
* Das Bundesministeriengesetz ist nur bis zum 30. 6. 2012 (Ende der letzten gelesenen Fassung) und nur für den Bund gelesen; die letzte Verordnung des Bundes ist von 2009.

## Review und Fix

Der erste Stand (`edcf3d52`) wurde von einem unabhängigen Review geprüft (`reviews/2026-12-18-gruppe-strassenverlauf-review.md`, Urteil: nach Fixes mergen). Der Fix-Commit behebt die Befunde so:

| Befund | Fix |
|---|---|
| **M1** A 23 fehlt im Verzeichnis (Regex verlangte mindestens ein Wort vor „Autobahn“) | `SV_VERZEICHNIS_ROW` verlangt höchstens vier Wörter, auch keines; das Verzeichnis hat 36 Straßen (19 A, 17 S), `verzeichnis_zaehlt`, Gegenproben (`strasse_gegenproben`: A 23 `ja`, A 15 `nein`), Handmutant d5 (A 15 statt A 23) und der Bericht sind berichtigt; Test `test_verzeichnis_echter_text` mit dem echten Text von Anlage 1 und 2 (19 + 17 Zeilen) |
| **M2** BGBl. II Nr. 446/2004 fehlt (falscher Kurztitel im RIS) | `["Bund", "20003779"]` in `regel.liste`; der Erzeuger nimmt Titel, Straße, Gemeinden und Länder (Ämter der Landesregierungen, `SV_LAND_AEMTER`) aus dem Langtitel und dem Wortlaut und setzt den Hinweis; RIS-Kandidat im Bericht und in `~/scratch/ris-kandidaten.md`; 161 Verordnungen (152 Bund) |
| **M3** Gemeinden bei Widerspruch Kurztitel/Langtitel (395/1990 Alland, 366/2005 Weißkirchen) | `sv_titel_widerspruch`: Straße des Kurztitels fehlt im Langtitel, oder keine Gemeinde des Kurztitels steht im Wortlaut (ohne Schreibfehler-Ähnlichkeit) → Straße und Gemeinden aus Langtitel und Wortlaut, `titelHinweis` an der Verordnung; Lean: `Verordnung.strassenGelten`, `widerspruchGemeldet`; Karte: Spalte „Straße“ mit Zusatz, Hinweis am Ort; dabei als dritter Fall BGBl. Nr. 546/1994 gefunden (Loosdorf/Hürm gegen Melk, am PDF des Stücks bestätigt) |
| **S1** Salzburg („keine anderen Länder“ stimmt nicht) | **Nicht aufgenommen, als offen geführt** (Begründung unter „Lücke“: anderes Landesgesetz, Titelschema, je eigene Fassungen; zweites Schema nach dem Merge); der Satz „keine anderen Länder“ ist ersetzt (Kopf, Bericht, `regel_text`, Modulkopf) |
| **S2** Form „Bescheid“: 19 `nein` | `formWieFassung` prüft bei ‚Bescheid‘ die im Eingang genannte Fassung (Jahrgang vor 2005 → `ja`, § 34 Abs 4 und 5 BStG), sonst `offen`; **0 `nein`**; § 34 im Kopf (Zitat) und in `stand/` (NOR40245719, mit Hash); der Kopf („Übergangsrecht … nicht gelesen“) ist berichtigt |
| **S3** Zuständigkeit: `offen` bei 89 | zweite Fassungsliste `bmg` (Anlage zu § 2 BMG 1986, zwölf Fassungen 21. 2. 1986 bis 30. 6. 2012): `ja`, wo das Ressort das von § 4 BStG **oder** das des BMG am Tag ist; 158 `ja`, 0 `nein`, 3 `offen` (vorher 69 `ja`, 91 `offen`); Handmutant d10 (Bauten und Technik nach 1987) und d3/d4; `stand/BMG-1986-10000873.json` (historisch). Offen bleibt die **Form vor 1994** (Handarbeit je Novelle) |
| **S4** Inkrafttreten vor 2004 | `inkraftStimmt` wählt die Fassung der Vorschrift nach dem Ausgabetag (§ 4 BGBlG 1985, § 4 Bundesgesetzblattgesetz 1996, § 11 BGBlG 2004, `bgblg`); 151 `ja`, 1 `nein`, 9 `offen` (vorher 23 `ja`, 136 `offen`); `stand/` BGBlG 1985 und 1996 (mit `ausser_kraft`); Handmutanten d1, d12 (s7 des Reviewers stirbt) |
| **S5** LGBl. Nr. 25/2011 | `sv_stammfassung`: bei geänderter Fassung mit späterem Beginn die Stammfassung am Folgetag der Ausgabe (Inkrafttreten 24. 3. 2011); Test `test_stammfassung_bei_geaenderter_fassung`; nicht mehr als RIS-Auffälligkeit geführt |
| **S6** Sätze für ‚erlassen‘ und ‚Gemeinde im Wortlaut‘ | `erlassenVorKundmachung` (45 `ja`) und `gemeindeImWortlaut` (149 `ja`, 3 `nein`), Gegenproben (`titel_gegenproben`), Handmutanten d11 und d13/d9: die überlebenden Handmutanten **s6, s7 und s9** des Reviewers sterben (siehe „Mutation“) |
| **S7** Auffälligkeiten | Tabelle „Auffälligkeiten“ mit dem Ergebnis des Vergleichs am Original (Review Punkt 5, dazu 546/1994); `~/scratch/ris-kandidaten.md` nachgetragen; 286/2001 (20001470) als Fehler im Gesetzblatt selbst |
| **K1** Zählsätze | unverändert als gekennzeichnete Ratschen (`bestand_zaehlt` usw.); `gemeinde_im_wortlaut_teil1` bis `teil3` sind Zählungen, weil der Kernel die Suche in einem Satz nicht trägt |
| **K2** doppelte Wertung 366/2005 | unverändert, im Bericht benannt (Datumsfehler des RIS, ein Kandidat) |
| **K3** Kurzname-Kollisionen | unverändert (Altlast der Vorlagen, verschiedene Namensräume) |
| **K4** Beschreibung der Seite | `regel_text` nennt den geltenden Bestand, die Ausnahme 446/2004 und die Abgrenzung zu Salzburg |
| **K5** Feistritz an der Gailtal | unverändert (kein Fehler des Fixes; bleibt „nicht zugeordnet“ mit Grund) |
| **K6** `organZustaendig` prüft das Land nicht | unverändert (nur Burgenland im Bestand) |

**Nachgezogen bei der Abnahme des Fix-Stands** (zweiter Fix-Lauf): (1) `verify/check_sources.sh` war rot: das neue Feld `titelHinweis` hatte die Voreinstellung `Option … := none` (Ratsche `verify/option_alle.json`); das Feld ist jetzt ein Pflichtfeld ohne Voreinstellung (der Erzeuger schreibt es ohnehin in jede Instanz, `muster` trägt `none`), die Ratsche bleibt unverändert. (2) `verify/test_umfang_karte.py` (`test_nummern_sind_dokumente_ihres_gesetzes`) kannte die Dokumentnummern der Stammfassung von LGBl. Nr. 25/2011 (S5) nicht, weil sie nur im Zwischenspeicher der Fassung vom 24. 3. 2011 stehen; der Test liest jetzt auch die Fassungen anderer Tage desselben Gesetzes. (3) Der neue Mutationslauf (Abschnitt „Mutation“) fand acht Überlebende im neuen Code (`aneinander`, Übergangsrecht in `formWieFassung`): zwei neue Sätze `aneinander_gegenproben` und `form_uebergang_gegenproben` töten sie. (4) Der Abschnitt „Mutation“ ist auf den Stand nach dem Fix berichtigt (Zahlen, Handmutanten, Handmutanten des Reviewers). Ein verwaister Lean-Prozess des abgebrochenen ersten Mutationslaufs wurde beendet; der Worktree enthielt keinen Mutanten (Mutanten liegen nur in Kopien unter `~/scratch/mut/`).

**Kernel-Speicher:** Die Suche `gemeindeImWortlaut` und die Handmutanten brauchten mehr als `-M 3072`; sie stehen in je drei beziehungsweise fünf Theoremen. **Gegenproben:** Wo `strassen` im `muster` verändert wird, wird `strassenLangtitel` mitgesetzt (sonst gilt der Langtitel). **Sicherung:** `sv_bmg_fassungen` bricht ab, wenn das RIS für den Folgetag dieselbe Fassung liefert (keine Endlosschleife).

## Gate (18. 12. 2026)

Volles Gate auf e9eb7d23 (Fix 8352a9d8 mit main gemergt): build, src, ax, ris, richtlinien, verweise, hoeflich, snap, links, kern, size, dot, neg, golden, karte, stellen, hinweise, zitate und werkzeuge grün.
