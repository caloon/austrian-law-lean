# Gruppe „VfGH-Kundmachungen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-vfgh` (Worktree `austrian-law-lean-vk`), lokal committet, nicht gepusht. Stand nach dem Review (Abschnitt „Review und Fix“ unten; der Review selbst liegt als `reviews/2026-12-17-gruppe-vfgh-review.md` bei). Sechste Gruppe nach Pilot, Kaufkraft, Akademischen Graden, Scheidemünzen und Notarstellen:
`vfgh-kundmachungen` (Typ K/k, Kurztitel mit ‚VfGH …‘ bzw. ‚Kompetenzfeststellung durch den VfGH‘), **501 Kundmachungen**: 472 im Bundesgesetzblatt (213 im alten BGBl bis zur
Teilung, 82 BGBl. I, 177 BGBl. II) und 29 in Landesgesetzblättern (28 Burgenland, 1 Niederösterreich). Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen.

## Was die Gruppe ist

Rechtsgrundlagen (wörtlich im Kopf von `VfghKundmachungen.lean`, in `rechtsgrundlagen` der Gruppe eingetragen; die Einzelkundmachungen stehen nicht in `stand/`):
**Art 140 Abs 5 bis 7 B-VG** (Kundmachung der Aufhebung eines Gesetzes, Frist höchstens 18 Monate, davor ein Jahr), **Art 139 Abs 5** (dasselbe für Verordnungen: sechs Monate, bei gesetzlichen
Vorkehrungen ein Jahr bzw. 18 Monate), **Art 138 Abs 2** (Kompetenzfeststellung), **Art 140a** (Staatsverträge, nur im Kopf erwähnt, keine Instanz), **§ 56 Abs 4, § 59 Abs 2, § 64 Abs 2 VfGG**
und **§ 11 Abs 1 BGBlG 2004** (Inkrafttreten am Folgetag; BGBlG jetzt auch in `rechtsgrundlagen`). Die Fassungen, die der Code anwendet, stehen im Kopf **und** als `historisch` in `stand/`
(Art 139: NOR12002818, 12006233, 12008237, 12012645, 12016022, 40045848; Art 140: NOR12002819, 12008238, 12012617, 12012646, 12013669, 40045849, 40094646; § 56 VfGG: NOR12004610, NOR40095760).
Vor dem 19. 12. 1945 hat das RIS keine B-VG-Fassung, dort sind die Fristobergrenzen `offen`.
Eine Instanz ist eine Kundmachung.

## Aufbau

* `AustrianLawLean/Gruppen/VfghKundmachungen.lean`: Schema (`Kundmachung` mit `tag : Option Datum`, `Erkenntnis`, `Gz`, `Ausspruch`, `Widrigkeit`, `Wirkung`, `Wieder`, `Anwendung`, `Absender`, `Normart`, `Organ`) und Prüffunktionen. Fristen rechnet der Kalender (`Datum.plusMonate`, `folgetag`, `vortag`), nichts von Hand.
* `AustrianLawLean/Gruppen/VfghKundmachungenDaten.lean`: 501 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe vfgh-kundmachungen`. Kein `rechtsstand` mehr: die Daten hängen nur am RIS, nicht an `stand/`.
* `AustrianLawLean/Gruppen/VfghKundmachungenPruefung.lean`: 37 Theoreme mit `decide +kernel`: Sätze über die ganze Liste, Bindung der Fristgrenzen und Stichtage, Gegenprobe mit erfundenem Muster, 15 Handmutanten, Datenmutanten.
* `tools/gruppen_formal.py`: Landesrecht (`Quelle.bestimmungen(…, land=…)`, `Eintrag.land`), Parser `vf_*`, `vfgh`, `vfgh_lean`; neu: Ausgabetag aus dem BGBl-Stück (`vf_stueck_ausgabe`, `Quelle.bgbl_stueck_oder_nichts`), neuer Eingang-Leser, Geschäftszahlen mit Leerzeichen/Bindestrich-Jahr. `--pruefen` deckt die Gruppe ab.
* `verify/test_gruppen_formal.py`: 103 Tests (davon 25 für diese Gruppe, mit echten Wortlauten, u. a. Tiroler Ladenschlußverordnung BGBl. Nr. 676/1989, Universität Salzburg BGBl. II Nr. 256/2010, Pädagogische Hochschule BGBl. II Nr. 214/2017, Burgenland LGBl. Nr. 82/2018, BVergG BGBl. I Nr. 200/1999, Wiener Ladenschluß BGBl. Nr. 550/1989).
* `stand/B-VG-10000138.json`, `stand/VfGG-10000245.json`: `historisch` für die angewandten Fassungen, `notiz`; Art 140a: Datei ergänzt.
* `site/gesetzesgruppen.json`: nur `rechtsgrundlagen` der Gruppe (BGBlG ergänzt). Die Webseite sonst unverändert.

## Instanzen (501)

| | Zahl |
|---|---|
| Kundmachungen insgesamt | 501 (472 Bund, 29 Land: 28 Burgenland, 1 Niederösterreich) |
| Aussprüche | nur Aufhebung 164, nur Feststellung 242, beides 23, Kompetenzfeststellung 71 (1926 bis 1999), 1 ohne (Geschäftsordnung, 20008523) |
| Widrigkeit | verfassungswidrig 139, gesetzwidrig 290, leer (Kompetenz) 71, 1 `none` |
| Eingang | Art 139: 289, Art 140: 135, kein Eingang im Wortlaut (`[]`): 77 (71 Kompetenz, 6 ältere), nicht gelesen (`none`): 0 (vorher 75) |
| **vollständig erfasst** (Ausspruch, Widrigkeit, Erkenntnis mit allen Geschäftszahlen, Außerkrafttreten, Absender, Wiederinkrafttreten, Anwendung gelesen) | **422** |
| **teilweise erfasst** | **79**: 71 Kompetenzfeststellungen (in 67 steht im Wortlaut kein Erkenntnisdatum, die Rechtssätze sind nicht erfasst) und 8 weitere (7 mit nicht gelesener Geschäftszahl, 20010738 ohne ‚Erkenntnis vom‘, 20008523 ohne Ausspruch) |
| Erkenntnis gelesen | 432 (69 `none`: 67 Kompetenz ohne Datum, 20008523, 20010738) |
| alle Geschäftszahlen gelesen | 425 (7 nicht gelesen, siehe „Offen“) |
| Zustellung genannt / Datum der Kundmachung genannt / Ausgabetag belegt | 342 / 154 / **466** (176 authentisch BGBl. I/II ab 2004, 290 aus dem BGBl-Stück) |
| Frist für das Außerkrafttreten | 63 (62 ‚mit Ablauf des …‘, 1 ‚mit …‘), dazu 3 ‚am Tage der Kundmachung‘; 59 mit Frist **und** belegtem Ausgabetag, 4 LGBl-Fristen ohne |
| Anwendung auf frühere Tatbestände | 80 ‚nicht mehr anzuwenden‘, 0 ‚weiterhin anzuwenden‘ |
| Wiederinkrafttreten genannt | 24 ‚treten nicht wieder in Kraft‘, 0 ‚treten wieder in Kraft‘, 476 nicht genannt, 1 `none` |

**Tag der Kundmachung** (`Kundmachung.tag : Option Datum`): der **Ausgabetag** des BGBl, wo er belegt ist (466). Sonst: bei Kundmachungen mit Frist `none` (Tag unbekannt, die Sätze sagen `offen`); ohne Frist die
**Annahme** ‚Vortag des RIS-Inkrafttretens‘ (31 Fälle). Die Annahme ist im Satz `annahme_tag_stimmt` an 399 Fällen mit Ausgabetag bestätigt, an 3 widerlegt (BGBl. Nr. 600/1991, 72/1992, 60/1992:
RIS-Inkrafttreten = Ausgabetag) und an 99 nicht prüfbar (`offen`).

## Sätze (`VfghKundmachungenPruefung.lean`, alle mit `decide +kernel`)

Dreiwertig (`ja/nein/offen`), Ergebnisse in Klammern.

| Satz | Inhalt (Ergebnis) |
|---|---|
| `bestand_ratsche` | einzige Zählung: 501 Kundmachungen (Ratsche, kein Rechtssatz); die fünf früheren Zählsätze sind gestrichen |
| `tag_der_kundmachung` | 466 mit Ausgabetag, 31 ohne Ausgabe und ohne Frist (Annahme), 4 mit Frist ohne Ausgabe (`tag := none`) |
| `annahme_tag_stimmt` (399/3/99) | Annahme ‚Vortag des Inkrafttretens = Ausgabetag‘ gegen die belegten Ausgabetage |
| `inkraft_wirkungstag` | 21 Kundmachungen mit Frist: RIS-Inkrafttreten ist der Wirkungstag der Aufhebung (18 mit Ausgabe, 3 LGBl) |
| `frist_halt` (33/0/468) | Frist ≤ Obergrenze des Art 140 Abs 5 bzw. 139 Abs 5; `ja` ab erstem Erkenntnis, `nein` nur wenn selbst ab Kundmachung überschritten (+ 1 Tag), sonst `offen` |
| `fristgrenzen_stichtage`, `fristgrenzen_an_den_raendern` | binden die Obergrenzen samt Stichtagen: Gesetz 12 Monate bis 5. 6. 1992, 18 ab 6. 6. 1992; Verordnung (6,6) bis 30. 6. 1976, (6,12) bis 29. 11. 1996, (6,18) ab 30. 11. 1996; je Stichtag ±1 Tag, Grenze ±1 Tag |
| `ausser_kraft_nach_kundmachung` (58/1/442) | Außerkrafttreten nicht vor der Kundmachung; 59 mit Frist und Ausgabetag, **nicht mehr leer erfüllt**; die eine Verletzung ist NOR11001006 (BGBl. Nr. 676/1989) |
| `erkenntnis_vor_kundmachung` (428/0/73) | Erkenntnis liegt vor dem Tag der Kundmachung |
| `reihenfolge_stimmt` (430/2/69) | Erkenntnis ≤ Zustellung ≤ Datum der Kundmachung ≤ Tag der Kundmachung; die 2 `nein` sind BGBl. II Nr. 256/2010 und 364/2010 |
| `widrigkeit_passt` (421/0/80) | Art 139 mit ‚gesetzwidrig‘ ⇒ `ja`; Art 139 mit ‚verfassungswidrig‘ (Satzungen) ⇒ `offen`; Art 140 mit ‚verfassungswidrig‘ ⇒ `ja`, mit ‚gesetzwidrig‘ ⇒ `nein` |
| `absender_passt_ergebnis` (156/0/345) | Art 140: Bundeskanzler (§ 56 Abs 4 VfGG, Fassung ab 5. 7. 1953; davor `offen`), Art 139: zuständiger Bundesminister bzw. Landeshauptmann; Bundeskanzleramt, Vizekanzler, Landesregierung ⇒ `offen` |
| `wieder_genannt` (23/2/476) | Bei Aufhebung eines Gesetzes sagt die Kundmachung etwas zum Wiederinkrafttreten (Art 140 Abs 6); 25 heben ein Gesetz auf |
| `gz_jahr_passt` (425/0/76) | Jahr der Geschäftszahl nicht nach dem Erkenntnisjahr; das zweistellige Jahr wird jetzt **unabhängig vom Erkenntnis** ergänzt (27 bis 99 → 19xx, 0 bis 25 → 20xx, nur 26 nach dem Erkenntnis), der Satz ist nicht mehr zirkulär |
| `doppelte_gz`, `gz_nummer_eindeutig`, `gz_faecher_vollstaendig` | 18 Gruppen mit gleicher Geschäftszahl, 3 davon mit gleicher Widrigkeit (BGBl. I Nr. 85/2004 und 53/2005, BGBl. Nr. 555/1988 und 550/1989, LGBl. Burgenland Nr. 48/2020 und 7/2021); die Nummer ist eindeutig; die 64 Fächer sind mit `List.range` vollständig |
| `ris_titel_passt` (477/20/4), `ris_inkraft` (461/3/37), `land_passt` (501/0/0) | **RIS-Hinweise**, kein Recht: Art im RIS-Kurztitel gegen Wortlaut; RIS-Inkrafttreten gegen Folgetag der Ausgabe (3 `nein`: BGBl. Nr. 600/1991, 72/1992, 60/1992); Landesblatt nur bei Landesnorm |
| `basis_besteht`, `basis_frist_ja` | Gegenprobe: erfundenes Muster `basisGesetz`/`basisVerordnung` erreicht `ja`, `nein`, `offen` |
| 15 Handmutanten (`mutant_*`) | u. a. `mutant_tag` (Tag := Inkrafttreten stirbt), `mutant_frist_*` (Grenzen, Fassungswechsel), `mutant_absender` (4./5. 7. 1953), `mutant_gz_nr`, `mutant_doppelte`, `mutant_inkraft` |
| `mutanten_der_daten` | 13 Datenmutationen mit exakten Zählungen (Frist +3 Jahre: 59 `nein`; Erkenntnis spät: 428 `nein`; Ausgabe spät: 59 `nein`; Ausgabe früh: 59 `ja`; Inkraft + 1: 458 `nein` usw.) |
| `mutant_doppelte_daten` | echtes Paar mit verschobener Geschäftszahl wird nicht mehr als Doppel gezählt |

## Review und Fix

Der Review (`reviews/2026-12-17-gruppe-vfgh-review.md`, Stand b271db57) fand keinen Fehler der Klasse 1 (falsches Recht) und 19 Befunde in den Klassen 2 bis 4. Befund → Behebung:

| # | Befund | Behebung |
|---|---|---|
| 1 | Tag der Kundmachung bei 21 Kundmachungen mit Frist falsch (RIS-Inkrafttreten = Wirkungstag), `ausser_kraft_nach_kundmachung` dort leer erfüllt | Ausgabetag aus dem BGBl-Stück (290 PDF-Texte, RIS, ≤ 1 Abruf/s; 6 Stücke von 1926 bis 1933 liefern 404, Marker `bgbl-fehlt_*`). `Kundmachung.tag : Option Datum`: Ausgabetag, sonst `none` mit Frist, sonst Annahme. `inkraftStimmt` kennt den Wirkungstag (`inkraft_wirkungstag`: 21, 18 mit Ausgabe). `ausser_kraft_nach_kundmachung` jetzt (58/1/442) auf 59 echten Fristfällen, `mutant_tag` und `ausgabeSpaet` töten die Handmutante `tag := inkraft` |
| 2 | `rechtsstand` in den Daten macht `--pruefen` instabil | `vf_rechtsstand` und die Liste entfernt, Daten neu erzeugt; ein neues `stand/*.json` ändert sie nicht mehr |
| 3 | aufgehobene Stelle nicht erfasst | **Nicht umgesetzt**, siehe „Offen“. `genannt` bleibt als Suchtreffer, im Schema so gekennzeichnet, kein Satz hängt daran |
| 4 | Eingang bei 75 Fällen nicht gelesen, `none` mischt zwei Bedeutungen | `vf_ingress` neu (Eingang ab ‚Gemäß/Auf Grund/Nach … wird kundgemacht‘, ‚verlautbart gemäß … :‘, Tippfehler ‚§ 139 Abs. 5‘, 700 Zeichen Reichweite). Jetzt 0 `none`; `[]` heißt ‚kein Eingang im Wortlaut‘ (77, dabei alle 71 Kompetenzfeststellungen). Gesetzesaufhebungen 25 statt 22 |
| 5 | Doppel BGBl. I Nr. 85/2004 / 53/2005 unentdeckt | Geschäftszahl ‚G 198 200/01 10‘ (Leerzeichen als Bereich) und ‚V 535-2020-17‘ (Bindestrich vor 4-stelligem Jahr) werden gelesen. `doppelte_gz`: 18 Gruppen, 3 gleicher Art, das Paar ist enthalten |
| 6 | B-VG-Fassungen nicht in `stand/` und nicht alle im Kopf | NOR12002818, 12012617, 40045848, 40045849, 40094646 im Kopf; alle angewandten Fassungen als `historisch` in `stand/B-VG-10000138.json`; ebenso § 56 VfGG. Lücke 2014 (Fassungen nicht geholt) in der `notiz` genannt |
| 7 | Art 140a und BGBlG fehlen | Art 140a im Kopf (Paraphrase, keine Instanz), Datei in `stand/B-VG`; `20002988` in `rechtsgrundlagen` |
| 8 | `norm_im_rechtsstand` | gestrichen samt Abschnitt und Modultabelle |
| 9 | Fristen: Hälfte `offen` | unverändert und ehrlich (Lesart des Fristbeginns bleibt `offen`); durch Befund 4 sind 2 weitere Fristen lesbar |
| 10 | `widrigkeit_passt` verlangt Konvention | Art 139 + ‚verfassungswidrig‘ ⇒ `offen`; `nein` nur bei Art 140 + ‚gesetzwidrig‘. Die 2 Fehlalarme sind weg (421/0/80) |
| 11 | `titel_art_stimmt` meldet RIS-Eigenheit als Verletzung | umbenannt `risTitelPasst`/`ris_titel_passt`, im Docstring und unter „RIS-Hinweise“ als RIS-Kurztitel, kein Recht |
| 12 | Zählsätze ohne Rechtswert | fünf Zählsätze und `kundmachungstag_ist_keine_frist` gestrichen; `bestand_ratsche` bleibt als einzige Ratsche; Zahlen stehen im Bericht |
| 13 | `gz_jahr_passt` zirkulär | Jahr unabhängig vom Erkenntnis ergänzt (`vf_gz_jahr`), Test `test_geschaeftszahl_jahr_unabhaengig_vom_erkenntnis`; Datenmutant `gzJahr+1000` und `mutant_gz` |
| 14 | § 56 Abs 4 VfGG in Fassung 2013 auf alte Kundmachungen | Fassungen NOR12004610 (5. 7. 1953 bis 30. 6. 2008), NOR40095760 (1. 7. 2008 bis 28. 2. 2013) und die geltende tragen denselben Satz; Satz gilt ab 5. 7. 1953. Davor (VfGG 1925, im RIS nicht belegt) `offen` (`vfgg1953`, `mutant_absender`) |
| 15 | doppelte Alternative im Regex | `nicht mehr anzuwenden\|nicht anzuwenden` |
| 16 | ‚an 175 BGBl I/II bestätigt‘ gilt nur dort | Bericht und Kopf korrigiert (399 bestätigt, 3 widerlegt, 31 Annahme), Ausgabetage aus 290 BGBl-Stücken gelesen |
| 17 | Pruefung-Kopf ‚zu prüfen gegen das PDF‘ | erledigt, Befund BGBl. Nr. 676/1989 steht unten |
| 18 | Doppelte im `rechtsstand` | entfällt mit Befund 2 |
| 19 | Fristobergrenzen, Stichtage, `tag` nicht gebunden (Mutation) | `fristgrenzen_stichtage` (alle Stichtage ±1 Tag), `fristgrenzen_an_den_raendern` (Grenzen ±1 Tag), `mutant_frist_fassung` (Erkenntnis und Kundmachung in verschiedenen Fassungen), `mutant_tag`, Schwelle der `nein`-Grenze (Frist genau + 1 Tag); `gzNr` und `gzGruppen` mit `gzFaecher := 64` und `List.range`, `gz_faecher_vollstaendig` und `mutant_gz_nr` |

Die volle Mutation wurde **nicht** wiederholt (nicht erlaubt in diesem Auftrag); gebunden ist, was oben als Handmutant oder Datenmutant steht und kompiliert.

### Echte Fehler im Bundesgesetzblatt (kein Lese- und kein RIS-Fehler)

Am authentischen BGBl-PDF des RIS geprüft (Review). **Keine Meldung** an Behörden oder Dritte; hier nur festgehalten.

* **BGBl. Nr. 676/1989** (274. Stück, ‚Ausgegeben am 29. Dezember 1989‘, S. 4343):
  ‚676. Kundmachung des Bundesministers für wirtschaftliche Angelegenheiten vom 14. Dezember 1989 über die Aufhebung des § 2 Abs. 2 der Tiroler Ladenschlußverordnung durch den Verfassungsgerichtshof. Gemäß Art. 139 B-VG und gemäß §§ 60 Abs. 2 und 61 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, in der Fassung des Bundesgesetzes BGBl. Nr. 311/1976 wird kundgemacht: 1. Der Verfassungsgerichtshof hat mit Erkenntnis vom 14. März 1988, V 36/86-13, V 22/87-8, V 88/87-18, V 22/88-6, in der Fassung der Berichtigung vom 27. April 1988, … den § 2 Abs. 2 der Verordnung des Landeshauptmannes von Tirol vom 15. Juni 1965 über die Regelung des Ladenschlusses an Werktagen (Tiroler Ladenschlußverordnung 1965), LGBl. Nr. 19/1965, als gesetzwidrig aufgehoben. 2. Die Aufhebung tritt mit Ablauf des 30. November 1988 in Kraft.‘
  Verspätete Kundmachung: 21 Monate nach dem Erkenntnis, das Fristende liegt 13 Monate vor der Ausgabe (Satz `ausser_kraft_nach_kundmachung`: `nein`, NOR11001006). Ob ‚1988‘ ein Tippfehler für 1989 ist, ist unwahrscheinlich, aber nicht belegt.
* **BGBl. II Nr. 256/2010** (ausgegeben 13. August 2010): ‚Der Verfassungsgerichtshof hat mit Erkenntnis vom 17. Juni 2010, V 6/10-9, der Bundesministerin für Wissenschaft und Forschung zugestellt am 15. Juli 2008, ausgesprochen, dass die Verordnung des Rektorats (der Universität Salzburg) … gesetzwidrig war.‘
* **BGBl. II Nr. 364/2010** (ausgegeben 29. November 2010): ‚Der Verfassungsgerichtshof hat mit Erkenntnis vom 23. September 2010, V 5/10, der Bundesministerin für Wissenschaft und Forschung zugestellt am 9. November 2008, ausgesprochen, dass § 2 der Verordnung des Rektorats (der Leopold-Franzens-Universität Innsbruck) … gesetzwidrig war.‘
  In beiden steht als Jahr der Zustellung 2008, vermutlich 2010 gemeint (die Zustellung läge sonst vor dem Erkenntnis; `reihenfolge_stimmt`: 2 `nein`). Eine Berichtigung wurde im RIS nicht gefunden (nicht erschöpfend gesucht). Beide PDFs sind 2017 neu signiert, der Text ist unverändert.

### Offen (ehrlich)

* **Aufgehobene Stelle** (Review 3): nicht als Feld erfasst. Der Wortlaut ist frei (‚§ 2 Abs. 2 der Verordnung …‘, ‚Tarifpost 7 …‘, ‚die Wortfolge …‘); ein Muster würde raten. Das Schema hat dafür kein Feld, daher kann kein Satz prüfen, ob die Stelle im Projekt modelliert ist. Entscheidung für den Hauptagenten.
* **7 Geschäftszahlen nicht gelesen:** 10000092, 10000095, 10000103 (‚Z‘ ohne Nummer), 10001011 (‚V 32-88-16‘), 20000863, 20004307 (‚V 71‘ ohne Jahr), 20008644 (‚GZ 35-40/2013-22‘).
* **35 Kundmachungen ohne belegten Ausgabetag:** 29 Landesgesetzblätter (Originale nicht geprüft) und 6 BGBl 1926 bis 1933 (86/1926, 345/1927, 346/1927, 171/1928, 113/1931, 1/1933: RIS liefert 404). Von den LGBl haben 4 eine Frist (`tag := none`, Sätze `offen`), 3 davon mit Wirkungstag = RIS-Inkrafttreten.
* **Annahme ‚Tag = Vortag des Inkrafttretens‘** gilt nicht allgemein (3 Abweichungen 1991/92); sie wird nur ohne Frist und ohne belegten Ausgabetag verwendet (31 Fälle).
* **1996:** 6 Stücke mit verstümmelten Ziffern im PDF-Text werden über den RIS-Titel zugeordnet (Fallback), `inkraft_stimmt` dient als Gegenprobe.
* **Texte gegen PDFs:** gelesen wurden alle 290 Köpfe (Ausgabetag), nicht die Texte; die übrigen rund 495 Kundmachungen sind nicht Zeile für Zeile gegen das BGBl abgeglichen (Review: 12 Stichproben).
* **B-VG 2014** (Art 139/140): Fassungen nicht geholt, als unverändert angenommen; keine Fristkundmachung 2014 im Bestand.
* **Wiederinkrafttreten:** LGBl. Burgenland Nr. 24/2009 und 82/2018 bleiben Kandidaten (`wieder_genannt`: 2 `nein`); LGBl-Originale nicht geprüft.
* **Vollständigkeit der 501** (Titelfilter, nur Burgenland und Niederösterreich als Länder) nicht geprüft; **Lesart des Fristbeginns** (Erkenntnis oder Kundmachung) nicht recherchiert.
* **Werkzeug:** `tools/mutiere.py` kann Gruppen mit Schema und Sätzen in getrennten Modulen nicht mutieren (Empfehlung des Reviews, nicht umgesetzt).

## Lücken, Doppel, Verletzungen

Alle Verletzungen sind **Kandidaten für `site/fehler/`**, nicht angelegt, nicht gemeldet.

* **BGBl. Nr. 676/1989, BGBl. II Nr. 256/2010 und Nr. 364/2010**: siehe oben (Wortlaut am BGBl-PDF belegt).
* **LGBl. Burgenland Nr. 24/2009** (Naturschutzgesetz) und **Nr. 82/2018** (Mindestsicherungsgesetz): Aufhebung eines Landesgesetzes ohne Aussage zum Wiederinkrafttreten (`wieder_genannt`: 2 `nein`).
* **BGBl. Nr. 600/1991, 72/1992, 60/1992**: RIS-Inkrafttreten = Ausgabetag statt Folgetag (`ris_inkraft`: 3 `nein`), RIS-Eigenheit, kein Fehler im BGBl.
* **Kurztitel-Art gegen Wortlaut** (`ris_titel_passt`: 20 `nein`): 11 Titel mit ‚Aufhebung‘, im Wortlaut nur Feststellung; 9 mit ‚Ausspruch‘, im Wortlaut Aufhebung. RIS-Redaktion.
* **Satzungen** werden bei Art 139 ‚als verfassungswidrig aufgehoben‘ (BGBl. II Nr. 346/2013, 104/2017, 214/2017): jetzt `offen`, kein Fehlalarm mehr.
* **Doppelte Geschäftszahl:** 18 Gruppen, 3 mit gleicher Widrigkeit: **BGBl. I Nr. 85/2004 und Nr. 53/2005** (G 198–200/2001, berichtigte Neukundmachung, gleiche Frist 30. 6. 2005), **BGBl. Nr. 555/1988 und Nr. 550/1989** (Wiener Ladenschlußverordnung, beide ‚V 82/87‘, zwei Erkenntnisse 14. 6. 1988 und 28. 9. 1989) und **LGBl. Burgenland Nr. 48/2020 und Nr. 7/2021** (Trausdorf, die zweite ‚Berichtigung‘).
* **Absender:** 46 ‚Bundeskanzleramt‘ (Kompetenzfeststellungen 1926 bis 1969), 6 ‚Bundesregierung‘ (Verordnungen 2000 bis 2007), 1 ‚Vizekanzler‘ (BGBl. I Nr. 81/2025): alle `offen`.
* **RIS-Besonderheiten:** 20010738 ohne ‚Erkenntnis vom‘; BGBl. II Nr. 156/2006 hebt eine Kundmachung durch eine Kundmachung auf (ohne Ausspruch); 10001159 ‚zuletzt geändert‘; 20008523 ist keine Entscheidungskundmachung (Geschäftsordnung).

## Annahmen und Grenzen

* **Fristlesart:** Ob die Frist des Art 140 Abs 5 vom Erkenntnis oder von der Kundmachung zählt, ist im Wortlaut nicht klar. `ja` nur bei strengster Lesart, `nein` nur bei lockerster; dazwischen `offen`.
* **Tag der Kundmachung** ohne belegten Ausgabetag: siehe oben (Annahme nur ohne Frist).
* **§ 56 Abs 4 VfGG** vor dem 5. 7. 1953 nicht belegt (`offen`); die drei Fassungen danach tragen denselben Satz.
* **`genannt`** (Bundesgesetz im Spruch): Suchtreffer mit gebeugten Wortmustern, Heuristik, von keinem Satz verwendet.
* **Kompetenzfeststellungen** (71): Rechtssätze nicht erfasst, 67 ohne Erkenntnisdatum im Wortlaut.
* **Doppelte Geschäftszahl:** Zusätze wie ‚-33‘ oder ‚/87‘ werden nicht getrennt geführt, nur die Nummern.
* Nicht modelliert: ob das Erkenntnis inhaltlich richtig war, die Wirkung auf anhängige Verfahren (Art 140 Abs 7 nur als `Anwendung`), Anlassfall, Rechtssätze, Kosten, aufgehobene Stelle.

## Baudauer (`lake build`/`lake env lean`, je Modul)

| Modul | Zeit |
|---|---|
| `VfghKundmachungen` (Schema) | 0,6 s |
| `VfghKundmachungenDaten` (501 Instanzen) | 3,3 s |
| `VfghKundmachungenPruefung` (37 Theoreme) | 27 s |

Die Daten brauchen `set_option maxRecDepth 100000` für das Listenliteral; die Geschäftszahl-Doppelten sind in 64 Fächer (`% 64`) gestreut, weil der Kernel bei einer Einfügesortierung über alle 501 Einträge den Speicher überschritt.
Aus demselben Grund steht im Satz `gz_faecher_vollstaendig` nur ‚Anzahl und Zuordnung‘, nicht ‚jedes Fach belegt‘ (Kernel: `excessive memory consumption`).

## Prüfungen (einzeln, laut Auftrag)

| Prüfung | Ergebnis |
|---|---|
| `lake build` der drei Gruppenmodule | ohne Meldung |
| `python3 tools/zitate.py --offline` (Schema, Prüfung), `python3 tools/hinweise.py` | OK, 0 Fehler |
| `python3 verify/test_gruppen_formal.py` | 103 Tests OK (vorher 97) |
| `python3 verify/test_gesetzesgruppen.py`, `test_ris.py`, `test_merge_stand.py`, `test_stand_daten.py`, `test_mutiere.py` | OK |
| `python3 tools/gruppen_formal.py --pruefen` | Exit 0 |
| `python3 tools/module_erzeugen.py` und `--pruefen`, `python3 tools/stand_daten.py pruefen` | OK |
| `python3 verify/hash_gate.py`, `python3 verify/kernlogik.py` | Exit 0; kernlogik: 0 harte Verstöße, 1 bekannte Warnung (KMG/Prospektverfahren) |
| verbotene Zeichen (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`) | keine |

**Nicht gelaufen:** volles Gate, Vollbau, `tools/mutiere.py`, Negativkontrollen (Auftrag).

## Entscheidungen für den Hauptagenten

1. Die Kandidaten für `site/fehler/` entscheiden (BGBl. Nr. 676/1989, BGBl. II Nr. 256/2010 und 364/2010 sind am PDF belegt); eine Meldung nach außen ist nicht erfolgt.
2. Gate und `mutiere.py` laufen lassen (nicht erledigt); danach prüfen, ob die neuen Handmutanten die Fristgrenzen und `tag` binden.
3. Ob die aufgehobene Stelle als Feld ins Schema soll (Review 3), und ob die 71 Kompetenzfeststellungen mit Rechtssätzen nachgezogen werden: eigene Pakete.
4. `mutiere.py` für Gruppen mit getrenntem Schema und Sätzen erweitern.

## Vorschlag für die Grafik `vfgh` (nicht umgesetzt)

Balken je Jahr oder Jahrzehnt mit Aufhebung, Feststellung und Kompetenzfeststellung (gestapelt); daneben der Anteil Gesetz (Art 140) gegen Verordnung (Art 139); dazu die Verteilung der Fristen
(Monate zwischen Erkenntnis und Außerkrafttreten mit den Obergrenzen 6/12/18 Monate als Linien) und die Verletzungen als markierte Punkte mit Link auf `site/fehler/`.

## Gate (17. 12. 2026)

Nach Merge von `origin/main` und zwei Fix-Runden grün: alle 19 Prüfungen 0.
