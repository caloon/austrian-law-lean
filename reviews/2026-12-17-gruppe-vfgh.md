# Gruppe „VfGH-Kundmachungen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-vfgh` (Worktree `austrian-law-lean-vk`), lokal committet, nicht gepusht. Sechste Gruppe nach Pilot, Kaufkraft, Akademischen Graden, Scheidemünzen und Notarstellen:
`vfgh-kundmachungen` (Typ K/k, Kurztitel mit ‚VfGH …‘ bzw. ‚Kompetenzfeststellung durch den VfGH‘), **501 Kundmachungen**: 472 im Bundesgesetzblatt (213 im alten BGBl bis zur
Teilung, 82 BGBl. I, 177 BGBl. II) und 29 in Landesgesetzblättern (28 Burgenland, 1 Niederösterreich). Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen.

## Was die Gruppe ist

Rechtsgrundlagen (wörtlich im Kopf von `VfghKundmachungen.lean`, in `rechtsgrundlagen` der Gruppe eingetragen, Einträge in `stand/` weiterverwendet, nichts doppelt angelegt):
**Art 140 Abs 5 bis 7 B-VG** (Kundmachung der Aufhebung eines Gesetzes, Frist höchstens 18 Monate, davor ein Jahr; Wiederinkrafttreten früherer Bestimmungen; Weitergeltung für frühere
Tatbestände), **Art 139 Abs 5** (dasselbe für Verordnungen, Frist sechs Monate, bei gesetzlichen Vorkehrungen ein Jahr bzw. 18 Monate; die älteren Fassungen NOR12012646, NOR12013669,
NOR12012645, NOR12006233 sind zitiert), **Art 138 Abs 2** (Kompetenzfeststellung), **§ 56 Abs 4, § 59 Abs 2, § 64 Abs 2 VfGG** (Kundmachung der Aussprüche) und **§ 11 Abs 1 BGBlG 2004** (Inkrafttreten
am Folgetag). Die Fristobergrenzen kommen aus den B-VG-Fassungen im RIS ab 19. 12. 1945; davor `offen`.
Eine Instanz ist eine Kundmachung. Die Einzelkundmachungen stehen nicht in `stand/`.

## Aufbau

* `AustrianLawLean/Gruppen/VfghKundmachungen.lean`: Schema (`Kundmachung`, `Erkenntnis`, `Gz`, `Ausspruch`, `Widrigkeit`, `Wirkung`, `Wieder`, `Anwendung`, `Absender`, `Normart`, `Organ`) und Prüffunktionen. Fristen rechnet der Kalender (`Datum.plusMonate`, `folgetag`, `vortag`), nichts von Hand.
* `AustrianLawLean/Gruppen/VfghKundmachungenDaten.lean`: 501 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe vfgh-kundmachungen`, dazu `rechtsstand` (718 Gesetzesnummern aus `stand/`).
* `AustrianLawLean/Gruppen/VfghKundmachungenPruefung.lean`: 35 Theoreme mit `decide +kernel`: Zählsätze, Sätze über die ganze Liste, Gegenprobe mit erfundenem Muster, 12 Handmutanten, Datenmutanten.
* `tools/gruppen_formal.py`: um Landesrecht (`Quelle.bestimmungen(…, land=…)`, `Quelle.text(…, url=…)`, `Eintrag.land`) und die Gruppe erweitert (Parser `vf_*`, `vfgh`, `vfgh_lean`), `--pruefen` deckt sie ab.
* `verify/test_gruppen_formal.py`: 19 neue Tests mit echten Wortlauten (Tiroler Ladenschlußverordnung BGBl. Nr. 676/1989, Universität Salzburg BGBl. II Nr. 256/2010, Satzung einer Pädagogischen
  Hochschule BGBl. II Nr. 214/2017, Burgenland LGBl. Nr. 82/2018, Bundesvergabegesetz BGBl. I Nr. 200/1999, Wiener Ladenschluß BGBl. Nr. 550/1989), insgesamt 97.
* `stand/B-VG-10000138.json`, `stand/VfGG-10000245.json`, `stand/BGBlG-20002988.json`: nur `dateien` ergänzt. Keine neue Norm, kein `historisch`-Eintrag.
* `site/gesetzesgruppen.json`: nur `rechtsgrundlagen` der Gruppe. Die Webseite sonst unverändert.

## Instanzen (501)

| | Zahl |
|---|---|
| Kundmachungen insgesamt | 501 (472 Bund, 29 Land: 28 Burgenland, 1 Niederösterreich) |
| Aussprüche | nur Aufhebung 164, nur Feststellung 242, beides 23, Kompetenzfeststellung 71 (1926 bis 1999), 1 ohne (Geschäftsordnung, 20008523) |
| Widrigkeit | verfassungswidrig 139, gesetzwidrig 290, leer (Kompetenz) 71, 1 `none` |
| **vollständig erfasst** (Ausspruch, Widrigkeit, Erkenntnis mit allen Geschäftszahlen, Außerkrafttreten, Absender, Wiederinkrafttreten, Anwendung gelesen) | **420** |
| **teilweise erfasst** | **81**: 71 Kompetenzfeststellungen (in 67 steht im Wortlaut kein Erkenntnisdatum, die Rechtssätze sind nicht erfasst) und 10 weitere (9 mit nicht gelesener Geschäftszahl, 20010738 ohne ‚Erkenntnis vom‘, 20008523 ohne Ausspruch) |
| Erkenntnis gelesen | 432 (69 `none`: 67 Kompetenz ohne Datum, 20008523, 20010738) |
| alle Geschäftszahlen gelesen | 423 (9 nicht gelesen: 10000092, 10000095, 10000103, 10001011, 20000863, 20003469, 20004307, 20008644, 20011490) |
| Zustellung genannt / Datum der Kundmachung genannt / Ausgabetag bekannt | 342 / 154 / 176 |
| Frist für das Außerkrafttreten | 63 (62 ‚mit Ablauf des …‘, 1 ‚mit …‘), dazu 3 ‚am Tage der Kundmachung‘ |
| Anwendung auf frühere Tatbestände | 80 ‚nicht mehr anzuwenden‘, 0 ‚weiterhin anzuwenden‘ |
| Wiederinkrafttreten genannt | 24 ‚treten nicht wieder in Kraft‘, 0 ‚treten wieder in Kraft‘, 476 nicht genannt |

Der Tag der Kundmachung ist der Ausgabetag, wo er bekannt ist (BGBl. I/II ab 2004 authentisch, 175 von 175 stimmen mit dem Folgetag-Inkrafttreten im RIS), sonst die **Annahme**: Vortag des
Inkrafttretens (`Kundmachung.tag`).

## Sätze (`VfghKundmachungenPruefung.lean`, alle mit `decide +kernel`)

Dreiwertig (`ja/nein/offen`), Ergebnisse in Klammern.

| Satz | Inhalt (Ergebnis) |
|---|---|
| `bestand_zaehlt`, `aussprueche_zaehlen`, `widrigkeiten_zaehlen`, `lesbarkeit_zaehlt`, `fristen_zaehlen`, `absender_zaehlt` | Zählsätze zum Bestand (siehe Tabelle oben) |
| `frist_halt` (33/0/468) | Frist ≤ Obergrenze des Art 140 Abs 5 bzw. 139 Abs 5; `ja` schon ab dem ersten Erkenntnis, `nein` nur wenn selbst ab Kundmachung überschritten (+ 1 Tag Spielraum), sonst `offen` |
| `kundmachungstag_ist_keine_frist` | 3 Kundmachungen ‚am Tage der Kundmachung‘ zählen nicht als Frist |
| `ausser_kraft_nach_kundmachung` (65/1/435) | Außerkrafttreten nicht vor der Kundmachung |
| `erkenntnis_vor_kundmachung` (432/0/69) | Erkenntnis liegt vor der Kundmachung |
| `reihenfolge_stimmt` (430/2/69) | Erkenntnis ≤ Zustellung ≤ Datum der Kundmachung ≤ Tag der Kundmachung |
| `inkraft_stimmt` (175/0/326) | Inkrafttreten = Folgetag der Ausgabe (nur wo Ausgabe bekannt; ‚zuletzt geändert‘ ⇒ `offen`) |
| `land_passt` (501/0/0) | Landesblatt nur bei Landesnorm, Bundesblatt sonst |
| `titel_art_stimmt` (477/20/4) | Art im Kurztitel gegen Wortlaut (Aufhebung/Feststellung/Kompetenz) |
| `widrigkeit_passt` (342/2/157) | ‚verfassungswidrig‘ bei Gesetz (Art 140), ‚gesetzwidrig‘ bei Verordnung (Art 139) |
| `absender_passt_ergebnis` (150/0/351) | Art 140: Bundeskanzler, Art 139 Verordnung: zuständiger Bundesminister bzw. Landeshauptmann (197 verlangen den Bundeskanzler); Bundeskanzleramt, Vizekanzler, Landesregierung ⇒ `offen` |
| `wieder_genannt` (20/2/479) | Bei Aufhebung eines Gesetzes sagt die Kundmachung etwas zum Wiederinkrafttreten (Art 140 Abs 6); 22 hebt ein Gesetz auf |
| `norm_im_rechtsstand` (66/0/435) | Das genannte Bundesgesetz (genau ein Kurztitel im Spruch bis zu ‚in der Fassung‘) steht im `stand/` (73 genannt); reine Heuristik |
| `gz_jahr_passt` (423/0/78) | Jahr der Geschäftszahl nicht nach dem Erkenntnisjahr |
| `doppelte_gz` | 17 Geschäftszahlen kommen in mehr als einer Kundmachung vor, 2 davon mit gleicher Widrigkeit (sichtbar, nicht verboten) |
| `basis_besteht` | Gegenprobe: erfundenes Muster `basisGesetz`/`basisVerordnung` erreicht `ja`, `nein`, `offen` |
| 12 Handmutanten (`mutant_*`) | je Satz 2 bis 3 Fälle, z. B. Frist knapp über/unter der Grenze, Außerkraft 27.2./28.2., Eingang vertauscht, Absender Minister statt Kanzler |
| `mutanten_der_daten` | 12 Datenmutationen mit exakten Zählungen (Frist +3 Jahre: 61 `nein`; Erkenntnis spät: 432 `nein`; Zustellung 1900: 90 `ja`/342 `nein`; Inkraft + 1: 175 `nein`; Land entfernt: 472 `ja`/29 `nein` usw.) |
| `mutant_doppelte_daten` | echtes Paar mit verschobener Geschäftszahl wird nicht mehr als Doppel gezählt |

## Lücken, Doppel, Verletzungen

Alle Verletzungen sind **Kandidaten für `site/fehler/`**, nicht angelegt. Die Daten sind aus dem RIS gelesen, **nicht gegen die BGBl-PDFs geprüft**.

* **BGBl. Nr. 676/1989** (Tiroler Ladenschlußverordnung, 10001003): Erkenntnis 14. 3. 1988, Kundmachung datiert 14. 12. 1989, in Kraft 30. 12. 1989, aber die Aufhebung gilt ‚mit Ablauf des 30. November 1988‘
  (`ausser_kraft_nach_kundmachung`: `nein`; das Außerkrafttreten liegt vor der Kundmachung).
* **BGBl. II Nr. 256/2010** (20006922) und **Nr. 364/2010** (20006986): ‚zugestellt am 15. Juli 2008‘ bzw. ‚9. November 2008‘ liegt vor dem Erkenntnis (17. 6. 2010 bzw. 23. 9. 2010), vermutlich Jahrfehler
  im Text (`reihenfolge_stimmt`: 2 `nein`).
* **LGBl. Burgenland Nr. 24/2009** (20000721, Naturschutzgesetz) und **Nr. 82/2018** (20001193, Mindestsicherungsgesetz): Aufhebung eines Landesgesetzes ohne Aussage zum Wiederinkrafttreten (`wieder_genannt`: 2 `nein`).
* **Kurztitel-Art gegen Wortlaut** (`titel_art_stimmt`: 20 `nein`): 11 Titel mit ‚Aufhebung‘, im Wortlaut nur Feststellung; 9 mit ‚Ausspruch‘, im Wortlaut Aufhebung. Wahrscheinlich redaktionell im RIS.
* **Satzungen** werden bei Art 139 ‚als verfassungswidrig aufgehoben‘ (`widrigkeit_passt`: 2 `nein`: BGBl. II Nr. 346/2013, Nr. 104/2017). Satzungen sind Verordnungen, aber das Erkenntnis nennt Verfassungswidrigkeit, nicht Gesetzwidrigkeit; ob das ein Fehler ist, bleibt offen.
* **Doppelte Geschäftszahl:** 17 Gruppen. Zwei davon mit gleicher Widrigkeit: **BGBl. Nr. 555/1988 und Nr. 550/1989** (Wiener Ladenschlußverordnung; beide ‚V 82/87‘, im zweiten steht ‚-33‘, die Zusätze der Geschäftszahl
  sind nicht erfasst; zwei Erkenntnisse 14. 6. 1988 und 28. 9. 1989), und **LGBl. Burgenland Nr. 48/2020 und Nr. 7/2021** (Trausdorf, die zweite ‚Berichtigung‘).
* **Absender:** 46 ‚Bundeskanzleramt‘ (nur Kompetenzfeststellungen 1926 bis 1969), 6 ‚Bundesregierung‘ (Verordnungen 2000 bis 2007, Art 139), 1 ‚Vizekanzler‘ (BGBl. I Nr. 81/2025): alle `offen`.
* **RIS-Besonderheiten:** 5 Einträge mit RIS-Inkrafttreten ≠ Inkraft des Art. 1; 20010738 ohne ‚Erkenntnis vom‘; BGBl. II Nr. 156/2006 hebt eine Kundmachung durch eine Kundmachung auf (ohne Ausspruch);
  10001159 ‚zuletzt geändert‘; 20008523 ist keine Entscheidungskundmachung (Geschäftsordnung, ohne Art. 1).
* **Nicht gelesen** (laut `offen`-Liste des Erzeugers): 9 Geschäftszahlen (siehe oben), 67 Erkenntnisdaten bei Kompetenzfeststellungen, einige Fristen/Anwendungen/Wiederinkrafttreten bei Sonderfällen.

## Annahmen und Grenzen

* **Fristlesart:** Ob die Frist des Art 140 Abs 5 vom Erkenntnis oder von der Kundmachung zählt, ist im Wortlaut nicht klar (‚das Erkenntnis kann … Frist … bestimmen‘ ohne Bezugspunkt). `ja` nur bei strengster Lesart, `nein` nur bei lockerster; dazwischen `offen`.
* **Tag der Kundmachung** bei Jahrgängen ohne bekannten Ausgabetag: Vortag des RIS-Inkrafttretens (Annahme, an 175 BGBl I/II ab 2004 bestätigt).
* **`genannt`** (Bundesgesetz im Spruch): Suchtreffer mit gebeugten Wortmustern, nur Heuristik; bei mehreren oder keinem Treffer `none`. Der Rechtsstand für Verordnungen ist nicht geprüft.
* **Kompetenzfeststellungen** (71): die Rechtssätze sind nicht erfasst, 67 ohne Erkenntnisdatum im Wortlaut.
* **Doppelte Geschäftszahl:** Zusätze wie ‚-33‘ oder ‚/87‘ werden nicht getrennt geführt, nur die Nummern.
* Nicht modelliert: ob das Erkenntnis inhaltlich richtig war, die Wirkung auf anhängige Verfahren (Art 140 Abs 7 nur als `Anwendung` erfasst), Anlassfall, Rechtssätze, Kosten.

## Baudauer (über `tools/begrenzt.sh`, `lake env lean`, je Modul)

| Modul | Zeit | Speicher |
|---|---|---|
| `VfghKundmachungen` (Schema) | 2,3 s | 348 MB |
| `VfghKundmachungenDaten` (501 Instanzen) | 3,7 s | 538 MB |
| `VfghKundmachungenPruefung` (35 Theoreme) | **29,3 s** | 2,2 GB |

Alle unter 60 s, keine Meldungen oder Warnungen. Die Daten brauchen `set_option maxRecDepth 100000` für das Listenliteral; die Geschäftszahl-Doppelten sind in 64 Fächer (`% 64`) gestreut,
weil der Kernel bei einer Einfügesortierung über alle 501 Einträge den Speicher überschritt (`excessive memory consumption`); der Datenmutant der Doppelten arbeitet nur mit dem echten Paar, nicht mit der ganzen Liste.

## Prüfungen (einzeln, laut Auftrag)

| Prüfung | Ergebnis |
|---|---|
| `lake env lean` auf die drei Module | ohne Meldung, Zeiten siehe oben |
| `python3 tools/zitate.py --offline`, `python3 tools/hinweise.py` (drei Dateien) | OK, 0 Fehler, 0 Hinweise |
| `python3 verify/test_gruppen_formal.py` | 97 Tests OK (vorher 78) |
| `python3 verify/test_gesetzesgruppen.py` | 41 Tests OK |
| `python3 tools/gruppen_formal.py --pruefen` | alle sechs Gruppen stimmen überein (Exit 0) |
| `python3 tools/module_erzeugen.py` und `--pruefen` | OK (2684 Module; `AustrianLawLean.lean`, `site/module.md` neu erzeugt) |
| `bash verify/check_sources.sh` | durchgelaufen (20 Tests OK, ZPO-Gesamtfassung übersprungen), Exit-Code nicht eigens erfasst |
| `python3 verify/hash_gate.py` | Exit 0 |
| verbotene Zeichen (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`) | keine |

**Nicht gelaufen:** volles Gate, `--schnell`, Vollbau, `tools/mutiere.py` (204 Mutanten im Schema; bei etwa 35 s je Mutant rund eine Stunde mit `-j 2`; die Mutanten stehen als Sätze),
Negativkontrollen, Abgleich der Texte mit den BGBl-PDFs (alles aus dem RIS, auch die Verletzungen oben).

## Entscheidungen für den Hauptagenten

1. Die Kandidaten oben für `site/fehler/` prüfen (zuerst BGBl. Nr. 676/1989 und die zwei Jahrfehler 2010 gegen die PDFs) und gegebenenfalls anlegen.
2. Gate und `mutiere.py` laufen lassen (nicht von mir erledigt).
3. Der Name `genannt` (Bundesgesetz im Spruch) ist eine Heuristik, der Satz `norm_im_rechtsstand` daher nur ein Hinweis; wenn das nicht gewünscht ist, den Satz streichen (nur Prüfung, Schema bleibt).
4. Ob die 71 Kompetenzfeststellungen mit den Rechtssätzen (RIS-Judikatur) nachgezogen werden sollen: eigenes Paket.

## Vorschlag für die Grafik `vfgh` (nicht umgesetzt)

Balken je Jahr oder Jahrzehnt mit Aufhebung, Feststellung und Kompetenzfeststellung (gestapelt); daneben der Anteil Gesetz (Art 140) gegen Verordnung (Art 139); dazu die Verteilung der Fristen
(Monate zwischen Erkenntnis und Außerkrafttreten mit den Obergrenzen 6/12/18 Monate als Linien) und die Verletzungen als markierte Punkte mit Link auf `site/fehler/`.
