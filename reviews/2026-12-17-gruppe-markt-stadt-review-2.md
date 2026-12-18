# Nachprüfung (Re-Review) Gruppe `markt-stadterhebung`, Branch `gruppe-markt-stadt`, Fix-Commit 2232840a, 18. 12. 2026

**Urteil: nach Fixes mergen.** Alle 18 Befunde des ersten Reviews sind behoben oder als Entscheidung für Harald benannt (Tabelle unten). Die neuen Fassungen, Zitate und Ausgabetage stimmen mit RIS und gedrucktem LGBl überein, ich habe keinen Fehler in den Daten gefunden. Offen sind nur Kleinigkeiten in Bericht und Seitentexten. Davon sollte eine vor dem Merge raus: der Vorspann der LGBl-Seiten sagt „Maßgeblich ist das authentische **Bundes**gesetzblatt“ (Befund S1).

Geprüft wurde der Stand `48ed96f2` (HEAD, enthält 2232840a und den Merge von main); `git status` ist sauber, ich habe nichts geändert. Schreibfläche waren nur das Scratchpad, `/home/hsy/scratch/mut/ms-review2/` (PDFs, Skripte) und diese Datei. RIS: nur `tools/ris.py` (1 Abruf/s), dazu 12 Abrufe der gedruckten Stücke auf `apps.bgld.gv.at` (1,2 s Pause) und 2 Abrufe der ELI-Links. Kein Gate, kein Vollbau; gebaut habe ich einmal `lake build AustrianLawLean.Gruppen.MarktStadt{,Daten,Pruefung}` (erfolgreich, 12 Jobs, nichts neu zu bauen).

## 1. Behoben? Tabelle Befund → Stand

| Nr | Befund (erstes Review) | Stand | Beleg |
|---|---|---|---|
| 1 | „Im RIS nur die heutige Fassung“ | **behoben** | `MarktStadt.lean:24` (Kopf „Fassung“), `:240` `Land.fassungen` (13), `:277` `Land.verlautbarungen` (10); Bericht `:14-26`. Keine Restaussage mehr (grep). |
| 2 | „Andere Länder: kein Titel im RIS“ | **behoben** | `MarktStadt.lean:12` (Bestand = konsolidiertes Landesrecht, 63/63/2/1/4 im Bericht), `site/gesetzesgruppen.json` (Beschreibung, `regel_text`), Bericht „Ausblick“ `:184-188`. Entscheidung über die Aufnahme bleibt bei Harald (als „offen für Harald“ benannt, Bericht `:256`). |
| 3 | „Sankt Martin“ = Sankt Michael | **behoben** | Lesart in den Daten (`lesarten_daten`, `Pruefung.lean:256`), Seite `site/ris-abweichungen/lgbl-bgld-1993-63-sankt-michael.md`, `einzige_verleihung_daten` (`:266`: Sankt Michael 1977/1993 `nein`), Karte 77 Gemeinden, nicht zugeordnet 0. Am Stück gelesen (siehe 3.4). |
| 4 | 56 `offen` vermeidbar | **behoben** | `form_passt_daten` 36/0/30 (`:166`), `offen_ohne_fassung` (`:~170`: 29 Burgenland vor 1992 + Egg). Von mir nachgezählt: 25 Burgenland (ab 1992) + 10 Salzburg + 1 Tirol = 36. |
| 5 | Kundmachungstage der Burgenländischen | **behoben** | 31 Stücke / 43 Rechtsakte in `tools/gruppen_formal.py:2813` (`MS_BGLD_AUSGABE`), Beleg je Instanz in `kundmachungBeleg`; 11 Stück-Köpfe von mir selbst gelesen, alle gleich (3.3). |
| 6 | Auffälligkeiten am Original | **behoben** | Bericht `:147-164` (5 RIS-Fehler, 4 „so im LGBl“), fünf Seiten unter `site/ris-abweichungen/`; Frauenkirchen getrennt von den fünf echten Fällen. |
| 7 | Salzburg § 3 statt § 2 Abs 2, Kundmachung statt Verordnung | **behoben** | `Land.fassungen` Salzburg (3, 1/2 bis 2019; `AktArt.kundmachung`), `salzburg_form_daten` (`:180`). |
| 8 | Tirol-Absatz ungebunden | **behoben** | `absatz_gegenproben` (`:357`): Tirol Abs 2 `ja`, Abs 1 und 3 `nein`, je Stufe. |
| 9 | Verlautbarungsgesetz 2015 auf der Seite | **behoben** | `20001010` aus `rechtsgrundlagen` gestrichen (`gesetzesgruppen.json`), Kopf `MarktStadt.lean` nennt beide Verlautbarungsgesetze nur als „dieselbe Regel“. |
| 10 | 8 Akte 2002–2012 | **behoben** | `inkraft_regel_daten` 10/0/56 (`:193`), Art 35 in sechs Fassungen. |
| 11, 15 | Doppelverleihung gemischt | **behoben** | `einzigeVerleihung` (`:432`, nur echte), `weiterverleihungSonst` (`:439`), Kohfidisch erklärt: LGBl. Nr. 49/1992 (28. Stück, 29. 6. 1992) „Trennung der Gemeinde Kohfidisch … tritt am 1. Jänner 1993 in Kraft“, am Stück gelesen. |
| 12 | Kein „Inkrafttreten nicht vor Kundmachung“ | **teilweise (bewusst)** | Hinweis `inkraftNachKundmachung` (`:395`) mit 14 `nein`, Frage an Harald (Bericht `:126-145`). Nachgerechnet: 13 Burgenland + Oberndorf = 14 (identische Liste). Als Entscheidung geführt, nicht still: in Ordnung. |
| 13 | `bezeichnungPasst` zirkulär | **behoben** | `MarktStadt.lean:320-338`: Stufe aus dem Absatz des Eingangs, nicht aus dem Wort; Gegenproben `bezeichnung_gegenproben` (widersprechendes Wort `nein`). Rest siehe K1. |
| 14 | Sätze ohne Rechtswert | **behoben** | `MarktStadt.lean:60` „Art der Sätze“ (Rechtssatz/Hinweis/Konsistenz), Docstrings je Satz, `bestand_eindeutig` nicht in der Modultabelle. |
| 16 | Titelregel | **behoben** | `gesetzesgruppen.json`: `\\b` und `zur Stadt(gemeinde)?\\b` ohne „erhoben“; `test_gesetzesgruppen.py` 64 Tests OK. |
| 17, 18 | Zitate, Karte | **in Ordnung** | `tools/zitate.py` OK, `tools/hinweise.py` 0/0; Karte siehe 3. |
| Mutation | 1 Handmutant Tirol überlebte | **behoben** | durch 8; 410/410 laut Bericht (nicht nachgefahren: CPU-Regel). |

## 2. Neue Fehler durch den Fix: keine in Daten oder Sätzen

Geprüft und in Ordnung:

* `python3 tools/gruppen_formal.py --pruefen --gruppe markt-stadterhebung`: „stimmt mit der erzeugten Fassung überein“ (offline).
* `verify/test_gruppen_formal.py` (139), `test_gesetzesgruppen.py` (64), `test_stand_daten.py`, `test_merge_stand.py`: OK.
* Alle 23 Dokumentnummern in `Land.fassungen` und `Land.verlautbarungen` stehen in `stand/` (als `dokumentnummer` oder `historisch`), jede mit dem richtigen `ausser_kraft` (Skript, kein Fehlen).
* Lean-Namen in Code-Schrift in den drei Modulen: alle existieren (Skript über Docstrings; Rest sind RIS-Nummern, Parameter `d p w` und die `Wertung`-Konstruktoren). Eindeutig: alle in `namespace AustrianLawLean.Gruppen.MarktStadt`, `tools/hinweise.py` meldet keinen Modulverweis ins Leere.
* Nummern: in der Gruppe stimmen Zahlen im Bericht und in den Docstrings mit den Daten überein (nachgerechnet: 66 = 54+10+1+1; 59 mit Kundmachung = 16 RIS + 43 gedruckt; 7 Salzburg ohne; 14 `inkraft ≤ kundmachung`; 6 `inkraft < erlassen`; 39 Theoreme = 6 + 19 + 14).

## 3. Schwerpunkte

### 3.1 `stand/`-Dateien gegen das RIS

`stand/` enthält keinen Wortlaut (nur Dokumentnummer, Geltungsende, Notiz); den Wortlaut zitieren die Köpfe von `MarktStadt.lean`. Ich habe beides abgefragt (Abfrage mit `Gesetzesnummer`, `Abschnitt.Von/Bis`, `Fassung.FassungVom`, jede Grenze am Tag selbst und am Tag davor/danach):

| Norm | Dokumentnummer und Geltung im RIS | Wortlaut im Kopf |
|---|---|---|
| Bgld GemO 1965 § 3 (`10000055`) | `LBG12000806`, 1. 1. 1992 bis 12. 8. 2003; am 1. 6. 1991 keine Fassung | wörtlich gleich (RIS-Doppelapostroph `''` übernommen) |
| Bgld GemO 2003 § 3 (`20000221`) | `LBG40004107`, ab 13. 8. 2003 | wörtlich gleich |
| Sbg GdO 1976 § 3 (`10000261`) | `LSB12003121`, 3. 8. 1976 bis 30. 11. 1994; am 2. 8. 1976 keine | wörtlich gleich (Abs 1 bis 2 zitiert) |
| Sbg GdO 1994 § 3 (`10000813`) | `LSB12009043` 1. 12. 1994 bis 29. 2. 2000; `LSB40000881` 1. 3. 2000 bis 31. 12. 2019 | Abs 2 und 1 wörtlich gleich („z.B.“ im RIS, „z. B.“ im Kopf bei der Verweisformel „gleichlautend“: unerheblich) |
| Sbg GdO 2019 § 2 (`20001240`) | `LSB40023417`, ab 1. 1. 2020 | wörtlich gleich |
| Sbg LGBlG § 7 (`10000766`) | `LSB12008157`, 4. 6. 1993 bis 31. 3. 2005; am 3. 6. 1993 keine | wörtlich gleich |
| TGO 2001 § 10 (`20000101`) | sechs Fassungen, Grenzen 1. 7. 2001, 31. 3. 2017, 1. 1. 2020, 20. 11., 23. 11. 2021, 1. 1. 2022: alle stimmen mit `Land.fassungen` | Abs 2 wörtlich gleich in allen sechs (Tirol: „mit Verordnung“ erst ab 23. 11. 2021) |
| Bgld L-VG Art 35 (`10000141`) | sechs Fassungen, Grenzen 4. 10. 1982, 16. 3. 1983, 9. 6. 1990, 7. 2. 2002, 26. 7. 2005, 18. 12. 2013: alle stimmen mit `Land.verlautbarungen` | Abs 2 wörtlich gleich (3 Zitate, Artikel 80/82 und Landeshauptfrau richtig zugeordnet) |
| Vbg GG § 13 (`20000047`) | `LVB40000617`, ab 31. 12. 1965; am 30. 12. 1965 keine | wörtlich gleich |

Die Notizen in den neuen `stand/`-Dateien (außer-Kraft-Daten, Nachfolgegesetz) stimmen; `ausser_kraft` ist wie in `tools/ris.py:520` der letzte Geltungstag. Zwei Einträge in `Sbg-GdO-1994` mit gleicher Bezeichnung sind nach AGENTS.md (3d, eigene Einträge je Fassung eines außer Kraft getretenen Gesetzes) erlaubt.

### 3.2 Richtige Fassung je Verleihungsdatum

`Rechtsakt.fassung` wählt die Fassung nach dem **Tag der Erlassung** (Titel), `Rechtsakt.verlautbarung` nach dem **Tag der Kundmachung**: rechtlich richtig (die Ermächtigung muss bei der Erlassung gelten, die Verlautbarungsnorm bei der Kundmachung). Je Land und Grenze wie 3.1. Nachgerechnet gegen die Daten (Skript):

* Burgenland: erlassen 27. 5. 1992 bis 28. 4. 2003 → GemO 1965 (Eingang nennt `bgld1965`), ab 19. 7. 2004 → GemO 2003 (Eingang `bgld2003`); der 12./13. 8. 2003 trennt, kein Akt liegt dort. Erlassungen vor 1. 1. 1992 (29) und Egg (kein Tag): `offen`, nie `nein`.
* Salzburg: 94/1987 → GdO 1976; 22/2000 (19. 1. 2000) → `LSB12009043`; 83, 84/2000 (29. 3.), 95 bis 97/2000 (10. 5.) → `LSB40000881` (Stichtag 1. 3. 2000 trennt richtig); 44/2001 und 33/2008 → 1994 in der zweiten Fassung; 53/2023 → GdO 2019. Form je Fassung: Markt vor 2020 als Kundmachung, Stadt als Gesetz, Markt 2023 als Verordnung. Das RIS-Rechtsakt-Titel bestätigt: „Kundmachung der Salzburger Landesregierung … über die Erklärung der Gemeinde Eugendorf/Obertrum am See zum Markt“.
* Tirol 20/2024 → TGO-Fassung ab 1. 1. 2022; Vorarlberg: einzige Fassung.
* Kundmachungsregel: Burgenland alle sechs Fassungen von Art 35 Abs 2 (Folgetag; seit 18. 12. 2013 „Ablauf des Tages ihrer Kundmachung“), Salzburg § 7 LGBlG bis 31. 3. 2005, danach § 9 Landes-Verlautbarungsgesetz (Folgetag der Freigabe), Tirol ab 1. 1. 2022, Vorarlberg ab 1. 1. 2015. Die Grenzfälle stehen als Gegenproben (`fassung_grenzen` `:102`, `verlautbarung_grenzen` `:113`, `inkraft_regel_gegenproben`).

Keine falsch gewählte Fassung gefunden.

### 3.3 Ausgabetage der Burgenländischen (Stichproben am LGBl-PDF)

Die RIS-Titel verlinken die Scans (`apps.bgld.gv.at/…`). Selbst gelesen (Kopf und Wortlaut, 110 dpi):

| LGBl. | Stück | Kopf „Ausgegeben und versendet am“ | Daten (kundmachung) | erlassen / in Kraft | Ergebnis |
|---|---|---|---|---|---|
| 8/1983 (Horitschon) | 3. | 25. April 1983 | 25. 4. 1983 | 23. 3. 1983 / 1. 5. 1983 | stimmt |
| 7/1986 (Pöttsching) | 5. | 3. Feber 1986 | 3. 2. 1986 | 22. 1. 1986 / 1. 3. 1986 | stimmt |
| 47/1992 (Rohrbach b. M.) | 27. | 9. Juni 1992 | 9. 6. 1992 | 27. 5. 1992 / 1. 6. 1992 | stimmt |
| 16/1997 (Strem) | 6. | 18. April 1997 | 18. 4. 1997 | 14. 4. 1997 | stimmt |
| 51/1998 (Wallern) | 19. | 3. August 1998 | 3. 8. 1998 | 21. 7. 1998 / 1. 10. 1998 | stimmt |
| 20/1971 | 7. | 25. Juni 1971 | 25. 6. 1971 | 12. 5. 1971 / 1. 6. 1971 | stimmt |
| 10/1977 | 5. | 23. Feber 1977 | 23. 2. 1977 | 26. 1. 1977 / 1. 3. 1977 | stimmt |
| 12/1977 | 7. | 14. April 1977 | 14. 4. 1977 | 16. 3. 1977 / 1. 5. 1977 | stimmt |
| 5/1982 | 3. | 25. Jänner 1982 | 25. 1. 1982 | 23. 12. **1981** / 1. 2. 1982 | stimmt |
| 48/1992 | 28. | 29. Juni 1992 | 29. 6. 1992 | 10. 6. 1992 / 15. 6. 1992 | stimmt |
| 63/1993 | 33. | 20. Juli 1993 | 20. 7. 1993 | 13. 7. 1993 / 25. 7. 1993 | stimmt |
| 22, 23/1997 | 9. | 26. Mai 1997 | 26. 5. 1997 | 6. 5. 1997 / 22. 6., 1. 6. 1997 | stimmt |

Das sind 11 von 31 Stücken; die fünf Stücke (1983/8, 1986/7, 1992/47, 1997/16, 1998/51), bei denen das erste Review nur den Stückkopf sah, sind jetzt mit der Zeile der Nummer bestätigt. Auch die Stückzahl im Beleg stimmt in allen zwölf Fällen. Die Tabelle des Berichts (`:65-97`) stimmt mit `MS_BGLD_AUSGABE` und mit der Tabelle des ersten Reviews überein (alle 31 Zeilen, Skript).

### 3.4 Die fünf Seiten `site/ris-abweichungen/lgbl-bgld-*`

Jede Aussage über das RIS habe ich im RIS nachgesehen (Kurz-/Langtitel, § 1, Präambel, Inkrafttreten), jede über das Landesgesetzblatt am Stück (Stück, Seite, Datum, Wortlaut). Alle ELI-Links (`…/eli/lgbl/BU/…`) liefern 200.

| Seite | RIS (geprüft) | LGBl (geprüft) | Urteil |
|---|---|---|---|
| Heiligenkreuz 20/1971 | § 1 „Heiligekreuz“, Titel „Heiligenkreuz“, in Kraft 1. 6. 1971 | 7. Stück, S. 53, 25. 6. 1971, „Heiligenkreuz“, 12. Mai 1971, § 3 Absatz 1 | belegt; Satz „(ein Fehler bei der Übernahme in das RIS)“ ist unbelegte Vermutung (K3) |
| Jennersdorf 10/1977 | Kurz- und Langtitel „Jennerdorf“, § 1 „Jennersdorf“ | 5. Stück, 23. Feber 1977, Verzeichnis und Kopf „Jennersdorf“ | belegt |
| Frauenkirchen 5/1982 | Langtitel „23. Dezember 1982“, in Kraft 1. 2. 1982, Schwestern 6/7 mit 1981 | 3. Stück, S. 5, 25. Jänner 1982, Verzeichnis und Kopf „23. Dezember 1981“, 6 Kukmirn, 7 Kohfidisch | belegt; Schluss „Fehler des RIS“ ist zwingend |
| Sankt Michael 63/1993 | Kurztitel, Langtitel, § 1 „Sankt Martin im Burgenland“; 12/1977 „St. Michael“ | 33. Stück, S. 150, 20. 7. 1993, Verzeichnis und Nr. 63 „Sankt Michael im Burgenland“; 12/1977 im 7. Stück „Sankt Michael im Burgenland“ | belegt |
| Purbach/Neufeld 22, 23/1997 | Präambel „LGBl. Nr. 37/2965“ (beide) | 9. Stück, S. 49, 26. 5. 1997, „37/1965“ | belegt; „Alle übrigen“ und „48“ ungenau (S2) |

**Neutral formuliert, keine Meldung:** Kein Wort über Meldung, Korrektur oder Redaktion auf den Seiten (grep `meld|offenesrecht|NEOS|Redaktion|korrig`: 0 Treffer). Zusätzlich steht im Bericht `:164` und im Prüfmodul „nicht gemeldet, nur gesammelt“. Sprachlich sachlich („steht nur im Titel des RIS“, „so im Landesgesetzblatt“). Zwei Kleinigkeiten (K3).

### 3.5 Sätze nicht zirkulär

* `formPasst`: Form des Akts (`art`, aus dem Titel) gegen die Form, die die Fassung am Tag der Erlassung für die Stufe verlangt (Stufe aus dem Wort): zwei Quellen, nicht zirkulär.
* `bezeichnungPasst`: Stufe aus dem Absatz des Eingangs (Wortlaut), nicht aus dem Wort der Bezeichnung: nicht zirkulär; ohne Eingang oder bei anderer Ordnung nur „eine der beiden Bezeichnungen der Norm“ (schwach, aber ehrlich so beschrieben). 27 der 36 `ja` laufen über den Eingang.
* `inkraftRegel`: RIS-Inkrafttreten gegen Folgetag des Ausgabetags (RIS-`Lgbl`-Kopf beziehungsweise gedrucktes Stück), also zwei Quellen.
* Konsistenzsätze (`stufe_wie_titel_daten`, `inkraft_wie_wortlaut_daten`, `erlassen_vor_kundmachung_daten`, `bestand_eindeutig`, `kundmachung_beleg_daten`, `lesarten_daten`) sind im Docstring als „kein Rechtssatz“ gekennzeichnet und nicht in der Modultabelle: ehrlich.
* `fassung_formen`, `fassung_absaetze`, `fassung_grenzen`, `verlautbarung_grenzen` geben die Definition der Fassungen in Sätzen wieder (Regression gegen den zitierten Kopf). Sie sind als „Gegenprobe“ beziehungsweise „Konsistenz“ bezeichnet; das reicht, ein Zusatz „entfaltet die Definition“ wäre noch ehrlicher (K2).

### 3.6 RIS-Nummern einzelner Instanzen im Prüfmodul

* Dokumentnummern (NOR) der Instanzen (`LBG3…`, `LBG4006…`): **keine** im Prüfmodul (Schnittmenge mit `MarktStadtDaten.lean` leer). Die 23 verschiedenen Nummern im Prüfmodul sind Fassungen der Normen (`LBG12000806` usw.), also keine Instanzen, und gehören dort hin.
* Gesetzesnummern der Instanzen (8-stellig): **124 Vorkommen, 50 verschiedene** (`nummern … = ["20000397", …]` in `form_passt_daten` `:166`, `inkraft_regel_daten`, `absatz_passt_daten`, `inkraft_nach_kundmachung_daten`, `inkraft_nach_erlass_daten`, `einzige_verleihung_daten`, …, dazu `ra "…"`). Schon im ersten Stand waren es 57; `SectionControlPruefung` (91) und `VfghKundmachungenPruefung` (42) haben es ebenso. In AGENTS.md steht dazu keine Regel (die Zählung der Dokumente liest nur `…Daten.lean`, `tools/gruppen_erfasst.py`). Wenn für dieses Paket die Regel „keine Nummern einzelner Instanzen im Prüfmodul“ gelten soll: K6.

## 4. Befunde

### muss

Keine.

### soll

* **S1. Vorspann der LGBl-Seiten sagt „Bundesgesetzblatt“.** `site/build.py:493` setzt über jede RIS-Abweichung: „Maßgeblich ist das authentische Bundesgesetzblatt; diese Seite vergleicht es mit dem Text im RIS.“ Auf den fünf Burgenländischen Seiten ist das falsch (maßgeblich ist das Landesgesetzblatt) und steht öffentlich da; der Fix hat nur die Übersichtsseite (`site/ris-abweichungen.md`, 48ed96f2) angepasst, nicht den Seitenvorspann. Vorschlag: im Kopf der Seite ein Feld oder aus `fundstelle` abgeleitet „Bundes-“ oder „Landesgesetzblatt“ einsetzen (ein Ausdruck, `LGBl`/`BGBl` in `fundstelle` erkennen). Ebenfalls: Bericht oder Seite sagt „gedrucktes Landesgesetzblatt“, die Quelle ist aber ein Scan auf der Website der Landesregierung; „PDF der Landesregierung“ auf den Seiten stimmt, im Prüfmodul steht „gedruckt“: gleichbleibend, unproblematisch.
* **S2. Seite Purbach/Neufeld, zwei ungenaue Sätze** (`lgbl-bgld-1997-22-23-gemeindeordnung-fundstelle.md:12` und `:20`). „Alle übrigen Verordnungen der Gruppe nennen die Gemeindeordnung mit ‚LGBl. Nr. 37/1965‘“ stimmt nicht wörtlich: 43 nennen 37/1965, aber die Verordnungen ab 2004 nennen die Gemeindeordnung 2003 (55/2003), Salzburg, Tirol und Vorarlberg eigene Gemeindeordnungen, und einige Eingänge nennen keine Fundstelle. „Zwei von 48 Eingängen“: 48 ist die Zahl aller Eingänge mit Jahr in vier Ländern, der Satz `ordnungFundstelle` vergleicht je Gemeindeordnung (Burgenländische Gemeindeordnung 1965: 2 von 45). Vorschlag: „Die 43 übrigen Eingänge, die die Gemeindeordnung 1965 mit Fundstelle nennen, schreiben ‚LGBl. Nr. 37/1965‘“ und „zwei von 45 Eingängen der Gemeindeordnung 1965“.
* **S3. Bericht `reviews/2026-12-17-gruppe-markt-stadt.md:56`: „Eingang fehlt bei 11 … die 8 Salzburger Stadterhebungen“.** Nachgezählt (Skript über die Daten): **10** ohne Eingang, davon **7** Salzburger Gesetze (83, 84, 95, 96, 97/2000, 44/2001, 33/2008), dazu Reutte, Steinbrunn, Mogersdorf. Dieselbe Zeile stand schon im ersten Stand (nicht im Review beanstandet). Zahl und Wort korrigieren.

### kann

* **K1.** `bezeichnungPasst` und `grundlageAbsatzPasst` prüfen, wo ein Eingang mit derselben Ordnung vorliegt, dieselbe Beziehung (Absatz ↔ Stufe aus dem Wort): `bezeichnung ja` und `absatz ja` fallen dort zusammen (`bezeichnung_passt_daten` `nummern … = nummern … formPasst`; 27 gemeinsame). Rechtssatz und Hinweis zeigen dasselbe, mit verschiedenem Status; der Docstring von `bezeichnungPasst` könnte das sagen („gleiche Beziehung wie `grundlageAbsatzPasst`, dort als Hinweis“).
* **K2.** Die vier Sätze `fassung_formen`, `fassung_absaetze`, `fassung_grenzen`, `verlautbarung_grenzen` entfalten Definitionen (`decide`); im Docstring dazuschreiben „entfaltet die Definition, Regression gegen den Kopf“ (AGENTS.md, Abschnitt Sätze).
* **K3. Seitentexte.** (a) `lgbl-bgld-1971-20-heiligenkreuz.md:18`: „(ein Fehler bei der Übernahme in das RIS)“ ist Vermutung über die Entstehung, nicht belegt; Klammer streichen („steht also nur im RIS“). (b) `art:` bei Frauenkirchen und Purbach/Neufeld heißt „Zahlendreher“; 1981→1982 und 1965→2965 sind falsche Ziffern, keine Vertauschung: „falsche Ziffer“ oder „Zahlenfehler“. (c) `tools/gesetzesgruppen.py:703`: der Kartenhinweis nennt bei der Lesart „St. Michael“ → „Sankt Michael“ (12/1977) „Schreibfehler im RIS“; „St.“ ist eine Abkürzung (die Zuordnung funktioniert ohnehin über `MS_SANKT`), nur für 63/1993 ist es ein Schreibfehler.
* **K4.** Bericht `:56` und Kopf: „Eingang fehlt“ ist `none`, nicht „nicht erkannt“ für Mogersdorf (dort Meldung „im Eingang nicht erkannt (burgenländischen Gemeindeordnung)“ bei `--pruefen`); der Bericht erklärt das (Beschluss 1964, ohne Fundstelle), die Erzeugermeldung klingt wie ein Fehler: Meldung im Erzeuger auf „ohne Fundstelle“ umstellen.
* **K5.** Der Prüfmodul-Satz `inkraft_nach_erlass_daten` pinnt den RIS-Fehler bei Frauenkirchen als `nein` mit Hinweis im Docstring: das war eine Möglichkeit aus dem ersten Review und ist so in Ordnung (dort als „5 echte, 1 RIS-Fehler“ gekennzeichnet).
* **K6.** (nur wenn die Regel gilt, siehe 3.6): die `nummern`-Listen mit Gesetzesnummern (124 Vorkommen) durch Eigenschaften ersetzen (zum Beispiel „Burgenland, erlassen ab 1. 1. 1992“), oder im Docstring ausdrücklich als „Beobachtung zum Stichtag“ kennzeichnen. Betrifft nur den Fall, dass Harald die Regel für dieses Paket will.

## 5. Nicht geprüft

Kein Gate, keine Mutation (Handmutanten und 410 Mutanten nicht nachgefahren; Zahlen aus dem Bericht), keine Anzeige im Browser (kein npm, `site/build.py` braucht `markdown`), Karte nicht neu erzeugt (`web/.daten` unberührt; `test_markt_stadt_karte` im Python-Test grün). Gelesen am gedruckten Stück: 12 der 31 Stücke (Köpfe und die Nummer der Gruppe), nicht alle 66 Wortlaute. Salzburg 1987/2000 (7 Ausgabetage) weiter ohne Quelle. Burgenland vor 1. 1. 1992: die Gemeindeordnung 1965 vor der Wiederverlautbarung steht nicht im RIS, die Sätze dort sind `offen`.
