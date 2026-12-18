# Gruppe „Markt- und Stadterhebungen“ formal erfasst: Bericht (17. 12. 2026, korrigiert 18. 12. 2026)

Branch `gruppe-markt-stadt` (Worktree `austrian-law-lean-ms`), lokal committet, nicht gepusht. Gruppe `markt-stadterhebung` (Typ V, Länder): **66 Rechtsakte** der Länder Burgenland (54), Salzburg (10), Tirol (1) und Vorarlberg (1),
mit denen eine Gemeinde die Bezeichnung ‚Marktgemeinde‘ oder ‚Stadtgemeinde‘ (Salzburg: ‚Markt‘, ‚Stadt‘) erhält. Die Instanzen verleihen zusammen 87 Bezeichnungen (die beiden Weiterverleihungen vom 24. 1. 1973 betreffen viele Gemeinden in einem Rechtsakt).
Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen, siehe „Prüfungen“. Issue #1143 ist nicht geändert.

Der Bericht wurde am 18. 12. 2026 nach dem Review (`reviews/2026-12-17-gruppe-markt-stadt-review.md`) korrigiert; der Abschnitt „Review und Fix“ am Ende nennt, was sich geändert hat. Aussagen des ersten Stands, die falsch waren (nur die heutige Fassung im RIS, keine Titel anderer Länder), sind im Text berichtigt.

## Was die Gruppe ist

**Bestand.** Die Gruppe ist der **Bestand des konsolidierten Landesrechts im RIS** (App `LrKons`, Grundlage von `site/umfang.json`) mit Titeln dieser Art: 66 Rechtsakte in vier Ländern. Sie ist **keine vollständige Liste** der Markt- und Stadterhebungen Österreichs: Die übrigen Länder
(und einzelne Erhebungen in Tirol und Vorarlberg) führt das RIS nur als Kundmachung im Landesgesetzblatt (App `Lgbl`/`LgblAuth`), die nicht zum konsolidierten Bestand gehört; siehe „Ausblick: Landesgesetzblätter anderer Länder“. Kopf von `MarktStadt.lean`, Beschreibung und Regeltext der Gruppe (`site/gesetzesgruppen.json`) sagen das jetzt so.

Rechtsgrundlage sind die Gemeindeordnungen der Länder, **je nach Fassung zum Tag der Erlassung** (Kopf von `MarktStadt.lean`, mit Dokumentnummern des RIS, abgerufen am 18. 12. 2026): Das RIS führt auch ältere Fassungen (Abfrage mit `Gesetzesnummer` und `Abschnitt.Von`/`Abschnitt.Bis`).

| Land | Ermächtigung (Fassungen) | Verlautbarungsnorm (Folgetag der Kundmachung) |
|---|---|---|
| Burgenland | § 3 Gemeindeordnung, Wiederverlautbarung der Fassung 1965 (Gesetzesnummer `10000055`, `LBG12000806`, 1. 1. 1992 bis 12. 8. 2003); § 3 Gemeindeordnung 2003 (`LBG40004107`, ab 13. 8. 2003) | Art 35 Abs 2 L-VG in sechs Fassungen (`LBG12002423`, `LBG12002747`, `LBG12003730`, `LBG40002479`, `LBG40005501`, `LBG40015243`; 4. 10. 1982 bis heute: bis 17. 12. 2013 ‚herausgegeben und versendet‘, danach ‚Kundmachung‘) |
| Salzburg | § 3 Gemeindeordnung 1976 (`10000261`, `LSB12003121`, 3. 8. 1976 bis 30. 11. 1994); § 3 Gemeindeordnung 1994 (`10000813`, `LSB12009043` bis 29. 2. 2000, `LSB40000881` bis 31. 12. 2019); § 2 Abs 2 Gemeindeordnung 2019 (`LSB40023417`, ab 1. 1. 2020) | § 7 Gesetz über das Landesgesetzblatt (`10000766`, `LSB12008157`, 4. 6. 1993 bis 31. 3. 2005); § 9 Landes-Verlautbarungsgesetz (`LSB40006566`, ab 1. 4. 2005) |
| Tirol | § 10 Abs 2 Gemeindeordnung 2001 in sechs Fassungen (`LTI40016975` ab 1. 7. 2001 bis `LTI40046668` ab 1. 1. 2022) | § 17 Abs 1 Landes-Verlautbarungsgesetz 2021 (`LTI40046653`, ab 1. 1. 2022) |
| Vorarlberg | § 13 Gemeindegesetz (`LVB40000617`, einzige Fassung, seit 31. 12. 1965) | § 9 Kundmachungsgesetz (`LVB40000476`, ab 1. 1. 2015; die Fassung davor regelt das Amtsblatt) |

Was sich je Fassung ändert: **Salzburg** verlangt für die Markterhebung bis 31. 12. 2019 keine Verordnung, sondern einen **Beschluss der Landesregierung, der im Landesgesetzblatt kundzumachen ist** (Form: Kundmachung); die Stadt ist ein Landesgesetz; ab 1. 1. 2020 gilt für den Markt die Verordnung.
**Tirol** nennt für die Marktgemeinde erst ab 23. 11. 2021 eine Form (Verordnung; zuvor `offen`), für die Stadtgemeinde immer das Landesgesetz. Die Verlautbarungsgesetze des Burgenlands (1990 und 2015) enthalten dieselbe Regel wie Art 35 Abs 2 L-VG und stehen nur im Kopf, nicht als eigene Zitate; deshalb ist das Verlautbarungsgesetz 2015 (20001010) nicht mehr unter den Rechtsgrundlagen der Gruppenseite.

**Wo am Tag der Erlassung keine Fassung im RIS steht, sind die Rechtssätze `offen`, nie `nein`:** das sind die 29 Burgenländischen Rechtsakte vor dem 1. 1. 1992 (Wiederverlautbarung der Gemeindeordnung 1965 im RIS erst ab diesem Tag; Art 35 L-VG erst ab 4. 10. 1982) und Egg (Vorarlberg 2019, im Titel kein Tag der Erlassung).

## Aufbau

* `AustrianLawLean/Gruppen/MarktStadt.lean`: Schema (`Land`, `Stufe`, `AktArt`, `LgblRef`, `Ordnung`, `InkraftText`, `Grundlage`, `Verleihung`, `Rechtsakt`), die Normen in ihren Fassungen (`ErmFassung`, `VerlFassung`, `Land.fassungen`, `Land.verlautbarungen`, `Land.fassungAm`, `Land.verlautbarungAm`), Belege im Kopf, Prüffunktionen; baut in unter 1 s.
* `AustrianLawLean/Gruppen/MarktStadtDaten.lean`: 66 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe markt-stadterhebung` (nicht von Hand); baut in unter 1 s.
* `AustrianLawLean/Gruppen/MarktStadtPruefung.lean`: 39 Theoreme mit `decide +kernel`: 6 über die Fassungen (Lückenlosigkeit, Grenzen, Formen, Absätze und Gemeindeordnungen, Zuordnung der Gemeindeordnung zum Land), 19 über die ganze Liste (Konsistenz des Bestands, Rechtssätze, Hinweise) und 14 Gegenproben. Baut in 6 bis 8 s (unter 1 GB; vorher 13 bis 18 s und über 2 GB).
* `tools/gruppen_formal.py`: Abschnitt „Markt- und Stadterhebungen“ (Eingang, Inkrafttreten, Verleihungen, Kundmachung mit Beleg, Lesarten), Tabelle der 31 Burgenländischen Ausgabetage (`MS_BGLD_AUSGABE`) und der Lesarten (`MS_LESARTEN`).
* `tools/gesetzesgruppen.py`, `site/gesetzesgruppen.json`, `web/…`, `site/style.css`: Gruppenseite mit Karte (siehe „Karte“); die Karte liest die Lesarten aus den Instanzen.
* `verify/test_gruppen_formal.py`: zwei neue Tests (`test_ms_ausgabetage`, `test_ms_lesarten`; insgesamt 139); `verify/test_gesetzesgruppen.py`: 64 Tests, die Tests der Gruppe sind um Lesarten, Seiten und Titelregel erweitert.
* `stand/`: neue Dateien `Bgld-GemO-2003-20000221.json`, `Sbg-GdO-2019-20001240.json`, `TGO-2001-20000101.json`, `Vbg-GG-20000047.json`, `Sbg-L-VerlautG-20000379.json`, `T-L-VerlautG-2021-20000888.json`, `Vbg-KundmG-20000033.json`; neu im Review-Fix die außer Kraft getretenen Gesetze
  `Bgld-GemO-1965-10000055.json`, `Sbg-GdO-1976-10000261.json`, `Sbg-GdO-1994-10000813.json` (zwei Fassungen), `Sbg-LGBlG-10000766.json` (je Fassung ein Eintrag mit eigenem `ausser_kraft`, AGENTS.md 3d) und die älteren Fassungen geltender Normen unter `historisch`
  (TGO § 10: fünf, Bgld. L-VG Art 35: fünf). Die Gesetzesnummer `10000141` des Bgld. L-VG ist gegen den RIS-Bestand geprüft.
* `site/ris-abweichungen/`: fünf neue Seiten (siehe „Fehler im RIS“).

## Instanzen (66)

Eine Instanz ist ein Rechtsakt: Land, Art, Fundstelle im LGBl, Tag der Erlassung (laut Titel), **Tag der Kundmachung (Ausgabetag des LGBl, nicht das Inkrafttreten im RIS)** mit Beleg, Inkrafttreten (RIS und Wortlaut), Gemeinde(n) mit Stufe und Bezeichnung, Rechtsgrundlage laut Eingang, Lesarten.

| Land | Rechtsakte | Art | Kundmachung |
|---|---|---|---|
| Burgenland | 54 | 53 Verordnungen der Landesregierung, 1 Beschluss (Mogersdorf 1964) | 54 (11 RIS, 43 gedrucktes Stück) |
| Salzburg | 10 | 7 Gesetze (Stadterhebungen), 2 Kundmachungen (Eugendorf 1987, 2000), 1 Verordnung (Mariapfarr 2023) | 3 |
| Tirol | 1 | Gesetz (Reutte 2024) | 1 |
| Vorarlberg | 1 | Verordnung (Egg 2019) | 1 |

Was fehlt, ist immer `none`, nie geraten:

* **Kundmachung (7 fehlen, nur Salzburg):** 94/1987, 22/2000 und 83, 84, 95, 96, 97/2000. Das RIS führt die Köpfe der Salzburger Landesgesetzblätter erst ab 2001; die gedruckten Stücke liegen im ÖNB-Portal ANNO, das hinter einer Cloudflare-Sperre liegt (nicht abgerufen).
  Das RIS führt den Ausgabetag für 16 Rechtsakte (Burgenland 18/2000, 66/2002, 24/2003, 51/2004, 50/2004, 22/2006, 24/2007, 62/2007, 49/2009, 71/2012, 44/2025; Salzburg 44/2001, 33/2008, 53/2023; Tirol 20/2024; Vorarlberg 76/2019); die **43 Burgenländischen vor 2000** stammen aus dem Kopf des gedruckten Stücks (siehe „Quelle der Ausgabetage“).
* **Eingang (Rechtsgrundlage laut Wortlaut) fehlt bei 10:** die 7 Salzburger Stadterhebungen und Reutte (Gesetze haben keinen Ermächtigungseingang), Steinbrunn (Burgenland 2006, Verordnung ohne Eingang, 20000487) und Mogersdorf (Beschluss 1964: ‚Auf Grund des § 1 Abs. 3 der burgenländischen Gemeindeordnung‘ ohne Fundstelle, nicht geraten).
* **Tag der Erlassung fehlt bei 1:** Egg (Vorarlberg 2019; der Titel nennt kein Datum).

### Quelle der Ausgabetage (Burgenland, 31 Stücke, 43 Rechtsakte)

Das RIS führt die Köpfe der Burgenländischen Landesgesetzblätter erst ab 2000. Der Titel jedes Burgenländischen Rechtsakts im RIS **verlinkt aber das gedruckte Stück** (`apps.bgld.gv.at/web/landesrecht.nsf/…/N Stück JAHR LGBl a-b.pdf`, Bildscans ohne Textebene). Der Kopf nennt ‚Ausgegeben und versendet am …‘;
das ist nach Art 35 Abs 2 Bgld. L-VG (alle Fassungen seit 4. 10. 1982: ‚herausgegeben und versendet‘) der Tag der Kundmachung. Alle 31 Köpfe habe ich am Bild gelesen und mit der Liste des Reviews verglichen: **alle 43 Tage stimmen mit der Tabelle des Reviews überein**, auch die fünf, bei denen der Review nur den Stückkopf gesehen hatte
(1983/8: 25. 4. 1983; 1986/7: 3. 2. 1986; 1992/47: 9. 6. 1992; 1997/16: 18. 4. 1997; 1998/51: 3. 8. 1998). Die Tabelle steht im Erzeuger (`MS_BGLD_AUSGABE`); der Beleg je Instanz steht in `kundmachungBeleg` (‚LGBl. Burgenland JAHR, N. Stück (gedruckt; Kopf: Ausgegeben und versendet am)‘). Heruntergeladene PDFs nur unter `/home/hsy/scratch/markt-stadt/` (nicht im Repo), höchstens 1 Abruf/s.

| Jahr | Stück | Ausgegeben am | LGBl. Nr. | Datei am RIS-Link |
|---|---|---|---|---|
| 1964 | 10. | 15. 7. 1964 | 19 | `10 Stück 1964 LGBl 18-19.pdf` |
| 1967 | 7. | 18. 7. 1967 | 19 | `7 Stück 1967 LGBl 17-19.pdf` |
| 1971 | 7. | 25. 6. 1971 | 20 | `7 Stück 1971 LGBl 15-23.pdf` |
| 1973 | 3. | 20. 2. 1973 | 4, 5 | `3 Stück 1973 LGBl 3-6.pdf` |
| 1973 | 7. | 28. 3. 1973 | 15, 16 | `7 Stück 1973 LGBl 15-17.pdf` |
| 1975 | 6. | 24. 4. 1975 | 15 | `6 Stück 1975 LGBl 15-16.pdf` |
| 1977 | 5. | 23. 2. 1977 | 10 | `5 Stück 1977 LGBl 10.pdf` |
| 1977 | 7. | 14. 4. 1977 | 12, 13 | `7 Stück 1977 LGBl 12-14.pdf` |
| 1979 | 14. | 20. 4. 1979 | 36 | `14 Stück 1979 LGBl 36.pdf` |
| 1979 | 19. | 27. 7. 1979 | 47 | `19 Stück 1979 LGBl 46-48.pdf` |
| 1982 | 3. | 25. 1. 1982 | 5, 6, 7 | `3 Stück 1982 LGBl 5-7.pdf` |
| 1983 | 3. | 25. 4. 1983 | 8 | `3 Stück 1983 LGBl 7-10.pdf` |
| 1986 | 5. | 3. 2. 1986 | 7 | `5 Stück 1986.pdf` |
| 1986 | 34. | 1. 8. 1986 | 59 | `34 Stück 1986 LGBl 56-60.pdf` |
| 1988 | 19. | 11. 5. 1988 | 26 | `19 Stück 1988 LGBl 25-26.pdf` |
| 1990 | 27. | 19. 7. 1990 | 46, 47, 48 | `27 Stück 1990 LGBl 45-48.pdf` |
| 1991 | 40. | 1. 8. 1991 | 74 | `40 Stück 1991 LGBl 72-74.pdf` |
| 1991 | 44. | 10. 9. 1991 | 79, 80, 81 | `44 Stück 1991 LGBl 79-81.pdf` |
| 1991 | 47. | 2. 10. 1991 | 85, 86 | `47 Stück 1991 LGBl 85-86.pdf` |
| 1992 | 27. | 9. 6. 1992 | 47 | `27 Stück 1992 LGBl 46-47.pdf` |
| 1992 | 28. | 29. 6. 1992 | 48 | `28 Stück 1992 LGBl 48-49.pdf` |
| 1992 | 43. | 22. 9. 1992 | 74, 75 | `43 Stück 1992 LGBl 74-75.pdf` |
| 1992 | 44. | 5. 10. 1992 | 76 | `44 Stück 1992 LGBl 76.pdf` |
| 1993 | 33. | 20. 7. 1993 | 63 | `33 Stück 1993 LGBl 62-63.pdf` |
| 1993 | 39. | 6. 10. 1993 | 81 | `39 Stück 1993 LGBl 78-81.pdf` |
| 1993 | 47. | 29. 11. 1993 | 95 | `47 Stück 1993 LGBl 95-96.pdf` |
| 1994 | 11. | 17. 3. 1994 | 16 | `11 Stück 1994 LGBl 16.pdf` |
| 1997 | 6. | 18. 4. 1997 | 16 | `6 Stück 1997.pdf` |
| 1997 | 9. | 26. 5. 1997 | 22, 23 | `9 Stück 1997 LGBl 21-24.pdf` |
| 1997 | 14. | 7. 7. 1997 | 41 | `14 Stück 1997 LGBl 36-42.pdf` |
| 1998 | 19. | 3. 8. 1998 | 51 | `19 Stück 1998 LGBl 51-53.pdf` |

## Sätze (`MarktStadtPruefung.lean`, alle mit `decide +kernel`)

Jede Prüfung ist dreiwertig (`ja`/`nein`/`offen`). **Rechtssätze** haben `nein` nur für einen Verstoß gegen eine Norm, deren Fassung am Tag der Erlassung im RIS steht; **Hinweise** (`nein` = auffällig, kein Verstoß); **Konsistenz des Bestands** (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**, im Kopf und im Docstring so gekennzeichnet und nicht in der Modultabelle).

| Satz | Art | vorher (ja/nein/offen) | nachher |
|---|---|---|---|
| `form_passt_daten` (Form je Stufe und Fassung) | Rechtssatz | 10/0/56 | **36/0/30** |
| `bezeichnung_passt_daten` (Stufe aus dem Absatz des Eingangs, nicht aus dem Wort der Bezeichnung) | Rechtssatz | 10/0/56 | **36/0/30** |
| `inkraft_regel_daten` (Inkrafttreten ohne eigenen Tag am Folgetag) | Rechtssatz | 2/0/64 | **10/0/56** |
| `absatz_passt_daten` (Absatz im Eingang) | Hinweis | 9/0/57 | **27/0/39** |
| `fundstelle_schreibfehler` (37/2965) | Hinweis | 46/2/18 | 46/2/18 |
| `inkraft_nach_kundmachung_daten` | Hinweis (Rechtsbefund, Frage unten) | 15/1/50 | **45/14/7** |
| `inkraft_nach_erlass_daten` | Hinweis | 59/6/1 | 59/6/1 (5 echte, 1 RIS-Fehler) |
| `gemeinde_im_titel_daten` | Hinweis | 61/3/2 | 61/3/2 |
| `einzige_verleihung_daten` (echte Verleihungen; Weiterverleihungen 1973 zählen nicht) | Hinweis | 58/8/0 | **60/4/2** |
| `weiterverleihung_sonst_daten` (neu) | Hinweis | – | 1/1/64 |
| `stadt_nach_markt_daten` | Hinweis (nie `nein`) | 3/12/51 | **3/0/63** |
| `inkraft_wie_wortlaut_daten` | Konsistenz | 53/0/13 | 53/0/13 |
| `erlassen_vor_kundmachung_daten` | Konsistenz | 15/0/51 | **57/1/8** (Frauenkirchen = RIS-Fehler) |
| `stufe_wie_titel_daten` | Konsistenz | 66/0/0 | 66/0/0 |
| `bestand_eindeutig`, `kundmachung_beleg_daten`, `lesarten_daten`, `offen_ohne_fassung` | Konsistenz | 1 (Zählsatz) | 4 |

Die 30 `offen` bei Form und Bezeichnung sind genau die Rechtsakte ohne Fassung am Tag der Erlassung (Satz `offen_ohne_fassung`: 29 Burgenländische vor 1992 und Egg). Neue Sätze zu den Fassungen: `fassungen_lueckenlos` (die Fassungen schließen in jedem Land lückenlos aneinander an), `fassung_grenzen` und `verlautbarung_grenzen`
(jede Grenze springt am richtigen Tag um), `fassung_formen`; dazu `salzburg_form_daten` (alle zehn Salzburger Rechtsakte haben die Form, die ihre Fassung verlangt: zwei Kundmachungen, sieben Landesgesetze, eine Verordnung).
**Die Konsistenzsätze sind keine Rechtssätze**: ihr `nein` heißt Datenfehler oder Lücke im RIS; `bestand_eindeutig` ist kein Rechtssatz und steht nicht in der Modultabelle. **Gegenproben** (14): je Prüfung ein erfundener Rechtsakt `muster`, `ja`, `nein`, `offen`; die Fassungsgrenzen aller vier Länder (Tag selbst und Tag davor),
Tirol (Marktgemeinde bis 22. 11. 2021 `offen`, danach Verordnung `ja`/Gesetz `nein`; Abs 2 `ja`, Abs 1 und 3 `nein`), Salzburg vor 2020 (Markt als Kundmachung `ja`, als Verordnung `nein`), Weiterverleihungen, Lesarten, `stadtNachMarkt` nie `nein`.

## Rechtsbefund: Inkrafttreten vor oder am Tag der Kundmachung (Frage an Harald)

Mit den 43 Ausgabetagen trifft `inkraftNachKundmachung` **14 Rechtsakte** (`nein`): 13 im Burgenland und Oberndorf bei Salzburg. Die Verlautbarungsnormen lassen ‚ausdrücklich anderes‘ zu; deshalb steht der Satz als **Hinweis**, nicht als Rechtssatz. Ob eine Verordnung der Landesregierung
(oder ein Landesgesetz) mit Inkrafttreten **vor ihrer Kundmachung** rechtmäßig ist, ist eine Frage der Rückwirkung (Art 18 B-VG und Rechtsprechung des VfGH zur Rückwirkung von Verordnungen), die dieses Modell nicht beurteilt. **Entscheidung für Harald: soll der Satz ein Rechtssatz (`nein` = Kandidat für Verstoß) werden?**

| LGBl. | Gemeinde | Erlassen | Kundmachung (Ausgabe) | In Kraft | Art |
|---|---|---|---|---|---|
| 20/1971 | Heiligenkreuz im Lafnitztal | 12. 5. 1971 | 25. 6. 1971 | 1. 6. 1971 | vor der Kundmachung |
| 4/1973, 5/1973 | Weiterverleihungen (Städte, Märkte) | 24. 1. 1973 | 20. 2. 1973 | 1. 1. 1971 | rückwirkend, ausdrücklich |
| 26/1988 | Mariasdorf | 4. 5. 1988 | 11. 5. 1988 | 1. 5. 1988 | vor Erlassung und Kundmachung |
| 74/1991 | Loretto | 19. 7. 1991 | 1. 8. 1991 | 1. 8. 1991 | am Tag der Kundmachung |
| 85/1991, 86/1991 | Andau, Ollersdorf | 25. 9. 1991 | 2. 10. 1991 | 1. 10. 1991 | vor der Kundmachung |
| 47/1992 | Rohrbach bei Mattersburg | 27. 5. 1992 | 9. 6. 1992 | 1. 6. 1992 | vor der Kundmachung |
| 48/1992 | Wulkaprodersdorf | 10. 6. 1992 | 29. 6. 1992 | 15. 6. 1992 | vor der Kundmachung |
| 74/1992, 75/1992 | Neuhaus am Klausenbach, Wolfau | 9. 9. 1992 | 22. 9. 1992 | 5. 9. 1992 | vor Erlassung und Kundmachung |
| 76/1992 | Podersdorf am See | 11. 9. 1992 | 5. 10. 1992 | 13. 9. 1992 | vor der Kundmachung |
| 16/1994 | Oggau am Neusiedler See | 8. 3. 1994 | 17. 3. 1994 | 10. 3. 1994 | vor der Kundmachung |
| 44/2001 (Salzburg) | Oberndorf bei Salzburg | 7. 2. 2001 | 22. 5. 2001 | 30. 4. 2001 | Gesetz, ‚mit Wirksamkeit vom 30. April 2001‘ |

(13 Burgenländische und Oberndorf = 14 Rechtsakte; die Tabelle fasst Rechtsakte mit gleichen Tagen zusammen: 4/5/1973, 85/86/1991, 74/75/1992.) Mit dem Wortlaut verglichen: alle Tage stehen so im gedruckten Landesgesetzblatt (Burgenland: gelesen; Oberndorf: RIS-PDF des Salzburger LGBl. Nr. 44/2001).

## Fehler im RIS (am Landesgesetzblatt bestätigt; Seiten unter `site/ris-abweichungen/`)

Verglichen mit dem gedruckten Stück: **fünf Schreibfehler im RIS**, die das Modell als Lesart oder als Hinweis führt, und fünf Auffälligkeiten, die **so im Landesgesetzblatt stehen** (kein Fehler des RIS).

| Fall | Im RIS | Im Landesgesetzblatt | Fehler in | Seite |
|---|---|---|---|---|
| Frauenkirchen, LGBl. Nr. 5/1982 | Titel ‚vom 23. Dezember 1982‘ | ‚vom 23. Dezember 1981‘ (Stück ausgegeben 25. 1. 1982; ebenso 6 und 7/1982) | RIS | `lgbl-bgld-1982-5-frauenkirchen` |
| Heiligenkreuz im Lafnitztal, 20/1971 | § 1 ‚Heiligekreuz‘ | ‚Heiligenkreuz‘ | RIS (Wortlaut) | `lgbl-bgld-1971-20-heiligenkreuz` |
| Jennersdorf, 10/1977 | Titel ‚Jennerdorf‘ | ‚Jennersdorf‘ | RIS (Titel) | `lgbl-bgld-1977-10-jennersdorf` |
| Neufeld an der Leitha 23/1997, Purbach 22/1997 | Eingang ‚LGBl. Nr. 37/2965‘ | ‚37/1965‘ | RIS (Eingang) | `lgbl-bgld-1997-22-23-gemeindeordnung-fundstelle` |
| 63/1993 | Gemeinde ‚Sankt Martin im Burgenland‘ (Titel, § 1) | ‚Sankt Michael im Burgenland‘ | RIS | `lgbl-bgld-1993-63-sankt-michael` |
| Oberndorf bei Salzburg 44/2001 | in Kraft 30. 4. vor Kundmachung 22. 5. 2001 | so im LGBl (Gesetz ‚mit Wirksamkeit vom 30. April 2001‘) | weder noch | – |
| Wolfau 75/1992, Neuhaus am Klausenbach 74/1992 | in Kraft 5. 9. vor Erlassung 9. 9. | so im LGBl (43. Stück, ausgegeben 22. 9. 1992) | weder noch | – |
| Mariasdorf 26/1988 | in Kraft 1. 5. vor Erlassung 4. 5. | so im LGBl (19. Stück, 11. 5. 1988) | weder noch | – |
| Weiterverleihungen 4 und 5/1973 | rückwirkend mit 1. 1. 1971 (im RIS ‚1.1 1971‘) | so im LGBl (3. Stück, 20. 2. 1973) | weder noch (Satzzeichen) | – |

Die sechs ‚Inkrafttreten vor dem Tag der Erlassung‘ sind also **fünf echte** (4 und 5/1973, 74 und 75/1992, 26/1988) und **ein Fehler im RIS** (Frauenkirchen). Das Modell lässt den Wortlaut des RIS unverändert in den Daten (`gemeinde`, `erlassen`) und führt für die Gemeindenamen eine **Lesart** (`lesarten`, Name im RIS → Name im gedruckten Landesgesetzblatt),
die für `einzigeVerleihung`, `weiterverleihungSonst`, `stadtNachMarkt` und die Karte gilt. **Sankt Michael im Burgenland** ist so zugeordnet (Lesart mit Begründung: das Landesgesetzblatt verleiht der Gemeinde ‚Sankt Michael im Burgenland‘ das Recht, es gibt keine Gemeinde ‚Sankt Martin im Burgenland‘). Die Fehler werden nicht an das RIS gemeldet, nur gesammelt.

## Doppelverleihungen und Weiterverleihungen

Vorher ‚acht Rechtsakte‘ gemischt; jetzt getrennt (`einzigeVerleihung` zählt nur echte Verleihungen, `weiterverleihungSonst` die Weiterverleihungen vom 24. 1. 1973):

* **Echte Doppelverleihung derselben Stufe (4 Rechtsakte, 2 Gemeinden):**
  **Sankt Michael im Burgenland** (Markt 1977 und 1993; das RIS schreibt 1977 ‚St. Michael‘, 1993 ‚Sankt Martin‘: nach der Lesart dieselbe Gemeinde) und **Kohfidisch** (Markt 1982 und 81/1993). Für Kohfidisch erklärt LGBl. Nr. 49/1992 (28. Stück, ausgegeben 29. 6. 1992) die Trennung der Gemeinde (Badersdorf/Kohfidisch) zum 1. 1. 1993: die Verleihung 1993 betrifft die neu entstandene Gemeinde Kohfidisch. Für Sankt Michael habe ich die Erklärung nicht gesucht (Vereinigung oder Teilung denkbar, nicht belegt).
* **Weiterverleihungen vom 24. 1. 1973** (nach dem Gemeindestrukturverbesserungsgesetz 1971 untergegangene Rechte, 4 und 5/1973): `einzigeVerleihung` `offen` (nur Weiterverleihungen). `weiterverleihungSonst`: die Weiterverleihung der Stadtgemeinden (Mattersburg, Oberwart, Pinkafeld, 4/1973) `ja`; die der Marktgemeinden (5/1973) `nein`:
  mindestens eine Gemeinde hat die Marktstufe auch durch einen anderen Rechtsakt der Gruppe (Mogersdorf 1964, Neuhaus am Klausenbach 1992, Eberau 1993, Großpetersdorf 2000, Kittsee 2009). Auffällig, kein Verstoß; Gemeinde ist hier der Name, eine Vereinigung oder Teilung kann dahinterstehen (nur bei Kohfidisch belegt). Das Modell kann es nicht unterscheiden.

## Lücken und Auffälligkeiten

Keine ist ein belegter Verstoß gegen eine Norm; alles ist Hinweis oder Datenlücke.

* **Stadt nach Markt:** Von 15 Rechtsakten, die eine Marktgemeinde zur Stadt machen, steht bei 3 (Güssing, Jennersdorf, Stadtschlaining) die Markterhebung im Bestand (`ja`); bei den übrigen 12 ist der Satz `offen` (die Markterhebung kann vor dem ältesten Rechtsakt der Gruppe liegen); nie `nein`.
* **Mogersdorf (20000408):** Beschluss von 1964 mit ‚Auf Grund des § 1 Abs. 3 der burgenländischen Gemeindeordnung‘ ohne Fundstelle: Eingang `none`, Meldung ‚im Eingang nicht erkannt‘, nicht geraten.
* **Egg (Vorarlberg 2019):** der Titel nennt keinen Tag der Erlassung (`none`).
* **Burgenland, Verordnungen 2002 bis 2012 (8) ohne eigenen Tag im Wortlaut:** jetzt für die Regel des Folgetags anwendbar (Art 35 Abs 2 L-VG seit 1982): alle stimmen (`inkraft_regel_daten`).

## Ausblick: Landesgesetzblätter anderer Länder (nicht aufgenommen; Entscheidung des Projektinhabers steht aus)

Das RIS führt die Markt- und Stadterhebungen der übrigen Länder (und einzelne in Tirol und Vorarlberg) nur als Kundmachungen im Landesgesetzblatt (App `Lgbl`/`LgblAuth`), nicht im konsolidierten Bestand. Stichwortsuche am 18. 12. 2026 (nicht vollständig; Liste im Anhang des Reviews `reviews/2026-12-17-gruppe-markt-stadt-review.md`):
**Steiermark 63, Oberösterreich 63, Kärnten 2, Vorarlberg 4 (Wolfurt 1982, Lauterach 1985, Nenzing und Frastanz 1993), Tirol 1 (Völs 1999)**, dazu Wörgl (Tirol, Gesetz 11/1951, ‚Erhebung der Marktgemeinde Wörgl zur Stadt‘: laut RIS mit LGBl. Nr. 32/2017 aufgehoben, daher nicht im konsolidierten Bestand; die Titelregel trifft solche Titel jetzt)
und Wels (Oberösterreich, Stadt mit eigenem Statut, Gesetzesnummer 10000054; passt nicht auf die Titelregel). Ob diese Rechtsakte als Instanzen der Gruppe aufgenommen werden (je Land eigene Normen und Formen: Oberösterreich ‚Kundmachung der Landesregierung‘, Steiermark Verordnung), ist offen. Im Burgenland, in Salzburg und in Vorarlberg (Egg) fehlt nach dieser Suche im konsolidierten Bestand kein Rechtsakt.

## Karte

Die Gruppenseite hat eine Österreich-Karte wie bei `notare`: Karte `markt-stadt`, **Kreis = Marktgemeinde, Raute = Stadtgemeinde**, hat eine Gemeinde beide Stufen, steht die Stadt. Gemeinden stammen aus dem Wortlaut der Rechtsakte (bei Schreibfehlern des RIS aus der Lesart) und werden gegen Statistik Austria (CC BY 4.0, schon im Repo, keine neuen Downloads) im Land des Rechtsakts gesucht.

* **Zugeordnet: alle 66 Rechtsakte, 77 Gemeinden** (18 Städte, 59 Märkte); nicht zugeordnet 0. Sankt Michael im Burgenland (1977 und 1993) liegt jetzt auf einem Punkt, die Zeile von 63/1993 trägt Hinweis und Seite unter ‚Abweichungen im RIS‘; ebenso Heiligenkreuz im Lafnitztal (Lesart) und Jennersdorf (Titel).
* Bau: ein einziger Astro-Bau (2761 Seiten, siehe „Prüfungen“), danach `web/.daten` und `web/dist` gelöscht.
* **Andere Gruppen unverändert:** die Daten der 11 anderen Gruppen (`tools/gesetzesgruppen.py --daten`, vorher/nachher in getrennten Checkouts) sind Byte für Byte gleich; Test `test_markt_stadt_karte` und die übrigen Tests laufen.

## Mutanten

`python3 tools/mutiere.py AustrianLawLean/Gruppen/MarktStadt.lean --saetze-in AustrianLawLean/Gruppen/MarktStadtPruefung.lean -j 2` (Schema mutiert, Sätze im Prüfmodul):

| Lauf | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| erster Lauf (37 Sätze) | 456 | 411 | 365 | 46 | 45 |
| nach den Gegenproben (39 Sätze) | 455 | 410 | 410 | **0** | 45 |

Die 46 Überlebenden des ersten Laufs waren: die Absätze, Paragraphen und Gemeindeordnungen der älteren Fassungen (Salzburg 1976 und 1994, Tirol 2001 bis 2021; die Gegenproben prüften nur die jeweils neueste Fassung), die vier Zweige von `Ordnung.land`, der Zweig ‚mit dem der Kundmachung folgenden Tag‘ von `inkraftRegel` für ein Land ohne Fassung der Verlautbarungsnorm, der Zweig ‚ohne Tag der Erlassung‘ von `marktBis` und die ungenutzte Hilfsfunktion `anzahl` (gelöscht).
Neu sind die Sätze `fassung_absaetze` (Gemeindeordnung, Paragraph, Absätze, Wörter und Formen je Fassung) und `ordnung_land` sowie vier Gegenproben zu `inkraftRegel` und eine zu `stadtNachMarkt`.

* **Sätze ohne brechenden Mutanten (3 von 39):** `bestand_eindeutig`, `kundmachung_beleg_daten`, `lesarten_daten`. Sie prüfen Eigenschaften der Daten (keine Doppelten, Beleg und Lesarten gesetzt), nicht das Schema; ein Mutant des Schemas kann sie nicht brechen. Ihre Wirksamkeit prüfen die Tests des Erzeugers (`verify/test_gruppen_formal.py`).
* **Definitionen ohne gültigen Mutanten (7):** `ErmFassung.absatz`, `.form`, `.wort`, `Land.fassungAm`, `Land.verlautbarungAm`, `Rechtsakt.fassung`, `Rechtsakt.verlautbarung`: jede Änderung dieser kurzen Definitionen lässt das Modul nicht mehr übersetzen (45 ungültige Mutanten); `fassung_absaetze` prüft `absatz`, `form` und `wort` zusätzlich unmittelbar.
* **Handmutanten des Reviews** (Tirol: Ermächtigung Abs 3 statt Abs 2; Tirol Markt ‚Markt‘ statt ‚Marktgemeinde‘; Vorarlberg: Gesetz statt Verordnung; Salzburg ab 2020: Abs 1 statt Abs 2; Daten Mogersdorf 1964: Verordnung statt Beschluss): **4 von 5 getötet**. Der fünfte (Mogersdorf 1964) überlebt erklärbar: der Rechtsakt ist von 1964, vor der ersten Fassung im RIS, alle Rechtssätze sind dort `offen`; das ist der Zweck der Wertung `offen`, kein Mangel.

## Annahmen und Grenzen (bitte beachten)

* **Tag der Kundmachung:** das RIS (Apps `Lgbl`/`LgblAuth`), wo es genau einen Ausgabetag zur Fundstelle führt; im Burgenland vor 2000 der Kopf des gedruckten Stücks (mit Beleg); sonst `none`. Das RIS-Inkrafttreten ist **nicht** der Tag der Kundmachung und wird nie dafür eingesetzt.
* **`offen` ist zweierlei:** ‚nicht gelesen‘ und ‚nicht anwendbar‘ (für den Tag steht keine Fassung der Norm im RIS).
* **Verleihungen im Wortlaut** sind per Muster gelesen (Weiterverleihungen als Absatzlisten mit Bezirksüberschriften). Wo kein Muster sicher trifft, ist die Liste leer und es gibt eine Meldung; kein Rechtsakt der Gruppe hat eine leere Verleihungsliste (Satz `bestand_eindeutig`).
* **Gemeinde = Name** (nach der Lesart): keine Gemeindevereinigungen und Namensänderungen im Modell (siehe Doppelverleihungen).
* **Die Rechtsfolge** (wer wann welche Bezeichnung führt) und die Voraussetzungen (Bedeutung der Gemeinde, Antrag des Gemeinderats) sind nicht modelliert.
* Die Rechtsgrundlagen im Burgenland vor dem 1. 1. 1992 (Gemeindeordnung 1965 im Wortlaut vor der Wiederverlautbarung) stehen nicht im RIS: dort `offen`.

## Prüfungen (einzeln, laut Auftrag)

Alle einzeln, kein Gate, kein Vollbau:

* `lake build AustrianLawLean.Gruppen.MarktStadtPruefung` (und die beiden Vorgänger): erfolgreich, 6 bis 8 s, unter 1 GB (auch mit `-M 2048`); `grep` auf `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by` in den drei Dateien: kein Treffer.
* `tools/zitate.py` (MarktStadt, Prüfmodul, fünf neue Seiten) und `tools/hinweise.py` (drei Lean-Dateien): ohne Befund.
* `tools/gruppen_formal.py --pruefen`: Daten stimmen mit dem Erzeuger; `tools/gruppen_erfasst.py`: 66 Instanzen, 180 Dokumente, keine ohne Rechtskreis; `tools/module_erzeugen.py --pruefen`: in Ordnung (2734 Module).
* `bash verify/check_sources.sh`, `python3 verify/hash_gate.py`: in Ordnung.
* Python-Tests: `verify/test_gruppen_formal.py` 139, `verify/test_gesetzesgruppen.py` 64, `verify/test_ris.py` 87, alle in Ordnung.
* Daten der 11 anderen Gruppen: Byte für Byte gleich zum Haupt-Checkout.
* Webseite: `site/build.py --daten` (ohne API-Index, der einen Vollbau der Bibliothek verlangt) und ein einziger Astro-Bau: 2761 Seiten in 4,6 s, die fünf Seiten unter ‚RIS-Abweichungen‘ und die Karte sind dabei; danach `web/.daten`, `web/dist` und `web/node_modules` gelöscht. Nicht gelaufen: `verify/check_links.sh` (braucht den API-Index) und das Gate.

## Review und Fix (18. 12. 2026)

Der Review (`reviews/2026-12-17-gruppe-markt-stadt-review.md`, mit Anhang der Landesgesetzblätter anderer Länder) hatte 18 Befunde in vier Klassen; alle sind behoben oder als Entscheidung benannt:

| Befund | Behebung |
|---|---|
| 1 Falsche Aussage ‚nur die heutige Fassung‘; 4 die 56 `offen` vermeidbar | Fassungen je Land aus dem RIS (`Land.fassungen`, `Land.verlautbarungen`), Sätze je Tag der Erlassung/Kundmachung; ältere Gesetze unter `stand/`; ja bei Form/Bezeichnung 10 → 36 |
| 2 Falsche Aussage ‚Andere Länder: im RIS kein Titel dieser Art‘ | Bestand ehrlich benannt (konsolidiertes Landesrecht), Ausblick mit Zahlen; Entscheidung des Projektinhabers offen |
| 3, 6 Sankt Martin = Sankt Michael; RIS-Fehler am Landesgesetzblatt | Lesarten, fünf Seiten unter `site/ris-abweichungen/`, Karte ordnet Sankt Michael zu |
| 5 Kundmachung der Burgenländischen aus dem gedruckten Stück | 31 Stücke, 43 Rechtsakte in den Erzeugern mit Beleg; 50 fehlende → 7 (Salzburg) |
| 7 Salzburg vor 2020: Markt = Kundmachung eines Beschlusses | `AktArt.kundmachung`, Form je Fassung |
| 8 Tirol-Absatz ohne Satz | Gegenproben mit Abs 1, 2, 3 für beide Stufen |
| 9 Verlautbarungsgesetz 2015 | nur im Kopf, nicht mehr unter den Rechtsgrundlagen |
| 10 die 8 Akte 2002 bis 2012 | `inkraft_regel_daten` 2 → 10 |
| 11, 15 Doppelverleihungen gemischt | Trennung echt/Weiterverleihung, Kohfidisch erklärt (LGBl. 49/1992) |
| 12 ‚Inkrafttreten nach Kundmachung‘ | Rechtsbefund mit 14 Fällen als Frage an Harald (oben) |
| 13 `bezeichnungPasst` zirkulär | Stufe aus dem Absatz des Eingangs; Gegenproben mit widersprechendem Wort |
| 14 Sätze ohne Rechtswert | als Konsistenz gekennzeichnet, nicht in der Modultabelle |
| 16 Titelregel | Wortgrenzen, ‚zur Stadt(gemeinde)‘ ohne ‚erhoben‘ bei ‚Erhebung der Marktgemeinde … zur Stadt‘; Gegenfälle im Test |
| 17, 18 Zitate, Karte | Zitate wörtlich je Fassung geprüft (`tools/zitate.py`), Karte nicht zugeordnet 1 → 0 |

**Offen für Harald:** (1) der Rechtsbefund `inkraftNachKundmachung` (14 Fälle): Rechtssatz oder Hinweis? (2) Aufnahme der Erhebungen der übrigen Länder (Steiermark 63, Oberösterreich 63, Kärnten 2, Vorarlberg 4, Tirol 1, Wels). (3) Salzburg 1987 und 2000: sieben Ausgabetage nur über ANNO oder Archive.

**Nicht geprüft:** Gate und Vollbau (Auftrag), Anzeige im Browser (kein Dev-Server), `astro check`, der Wortlaut der 66 Rechtsakte gegen die gedruckten Stücke (nur die Köpfe der 31 Burgenländischen Stücke und die Texte der Auffälligkeiten sind gelesen), Salzburg 1987/2000 am Original, Vorarlberg und Tirol am Original, der Text des Burgenlands vor 1992 gegen die Gemeindeordnung 1965.

## Nachprüfung und Gate (18. 12. 2026)

Nachprüfung (`-review-2.md`): alle 18 Befunde behoben oder als Entscheidung benannt; drei Soll-Punkte danach behoben (Vorspann der Abweichungsseiten nennt Bundes- oder Landesgesetzblatt, zwei Sätze auf der Seite Purbach/Neufeld, Zählung der fehlenden Eingänge 10 statt 11). Volles Gate vor diesen Korrekturen grün (19 Spalten 0), danach erneut grün (19 Spalten 0, mit Negativkontrollen wegen `site/build.py`).
