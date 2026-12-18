Review vom 18. 12. 2026 (Fassung zum Stand des Branchs `gruppe-markt-stadt`, Commit aadd8730), unverändert beigelegt; der Bericht `reviews/2026-12-17-gruppe-markt-stadt.md` nennt im Abschnitt „Review und Fix“, was daraus geändert wurde.

---

# Review Gruppe `markt-stadterhebung` (Branch `gruppe-markt-stadt`, Commit aadd8730), 18. 12. 2026

Nur gelesen: im Repo nichts geändert, kein Gate, kein Vollbau. Schreibfläche waren nur das Scratchpad, `/home/hsy/scratch/mut/ms-review/` und diese Datei.
Der Anhang mit den Funden aus dem RIS steht am Ende dieser Datei.

**Klassen:** 1 = falsche Aussage in Bericht, Kopf oder Daten, oder Befund, der durch eine Quelle im RIS widerlegt ist (vor Merge beheben).
2 = wesentliche Lücke oder Verbesserung mit großer Wirkung auf die Sätze. 3 = Qualität der Sätze oder Konzept. 4 = Kleinigkeit.

**Methode:** RIS-API (Landesrecht, Apps `LrKons`, `Lgbl`, `LgblAuth`, höchstens 1 Abruf/s über `tools/ris.py`), die gedruckten Landesgesetzblätter des Burgenlands
(die RIS-Titel verlinken sie: `apps.bgld.gv.at/…/N Stück JAHR LGBl …pdf`, eingescannte Seiten ohne Textebene; ich habe die Köpfe und Texte der 31 Stücke als Bild gelesen),
das RIS-PDF des Salzburger LGBl 44/2001. Das ÖNB-Portal (ANNO) für Salzburg 1987/2000 hat eine Cloudflare-Sperre, dort habe ich nichts abgerufen.

---

## Klasse 1

### 1. Falsche Aussage: „Im RIS steht von jeder Norm nur die heutige Fassung“ (stimmt nicht)
`reviews/2026-12-17-gruppe-markt-stadt.md:19-20`, `AustrianLawLean/Gruppen/MarktStadt.lean:19` („nur die hier genannte Fassung“) und `:34-35`, `MarktStadtPruefung.lean:20-22`.
Das RIS führt die Fassungen. Abfrage `Applikation=LrKons` mit `Gesetzesnummer` und `Abschnitt.Von/Bis` liefert **alle** Fassungen eines Paragraphen:

| Norm | Fassungen im RIS (Dokumentnummer, Gültigkeit) |
|---|---|
| Burgenländische Gemeindeordnung (GemO 1965, wv. 55/2003), Gesetzesnummer `10000055`, § 3 | `LBG12000806`, 1. 1. 1992 bis 12. 8. 2003, Wortlaut mit der GemO 2003 gleich (Markt Abs 1, Stadt Abs 2, „über Antrag des Gemeinderates durch Verordnung“) |
| Salzburger GdO 1976 (`10000261`), § 3 | 3. 8. 1976 bis 30. 11. 1994: Stadt durch Landesgesetz, **Markt durch „Beschluß der Landesregierung“, „im Landesgesetzblatt kundzumachen“** |
| Salzburger GdO 1994 (`10000813`), § 3 | 1. 12. 1994 bis 29. 2. 2000 und 1. 3. 2000 bis 31. 12. 2019, inhaltlich wie 1976 (Beschluss, kundzumachen) |
| Art 35 Bgld. L-VG (`10000141`) | sechs Fassungen seit 4. 10. 1982 (`LBG12002423`, `…2747`, `…3730`, `LBG40002479`, `…5501`, `…15243`) |
| Art 35 Abs 2 in allen fünf älteren Fassungen | „… beginnt, wenn … nicht ausdrücklich anderes bestimmt ist, nach Ablauf des Tages, an dem das Stück des Landesgesetzblattes, das die Kundmachung enthält, **herausgegeben und versendet** wird“ |
| Vbg. Kundmachungsgesetz § 9 (`20000033`) | 1. 1. 1990 bis 31. 12. 2014 (`LVB40023636`, anderer Inhalt: Amtsblatt), ab 1. 1. 2015 `LVB40000476` |
| TGO 2001 § 10 (`20000101`) | sechs Fassungen seit 1. 7. 2001 |
| Bgld. Verlautbarungsgesetz 1990 (`10000251`, 1. 2. 1992 bis 31. 12. 2014) und 2015 (`20001010`, § 12 Abs 1: „nach Ablauf des Tages ihrer Verlautbarung“) | beide im RIS |

Folge: Die Aussage „Burgenländische GemO 1965, Salzburger GdO 1976 und 1994 stehen nicht im RIS“ ist falsch (Bgld. nur teilweise: erst ab 1. 1. 1992). Das ist die Begründung für die 56 `offen` (siehe 4).
**Vorschlag:** Kopf und Bericht korrigieren; `Land.grundlageBeginn`/`verlautbarungBeginn` durch Fassungslisten je Land ersetzen (Beginn, Ende, Ermächtigung, Form, Bezeichnung, Verlautbarungsregel), Zitate der älteren Fassungen wörtlich in den Kopf, ältere Fassungen in `stand/` unter `historisch`.

### 2. Falsche Aussage: „Andere Länder: im RIS kein Titel dieser Art, das RIS führt sie nicht als eigene Vorschrift“
`reviews/…-markt-stadt.md:82`, `MarktStadt.lean:61`, `gesetzesgruppen.json` (Beschreibung und `regel_text`), Test `verify/test_gesetzesgruppen.py` (`test_markt_stadt_titelregel`, Kreis-Ausschluss).
Das RIS führt sie sehr wohl, nur nicht in der konsolidierten Fassung (`LrKons`, Grundlage von `umfang.json`), sondern als Landesgesetzblatt (`Lgbl`, `LgblAuth`): Steiermark etwa 60 („Verordnung der Steiermärkischen Landesregierung … über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“/„Stadtgemeinde“ …“, 1974 bis 2015),
Oberösterreich etwa 60 („Kundmachung der Oö. Landesregierung … über die Erhebung der Gemeinde X zum Markt / Marktgemeinde X zur Stadt“, 1952 bis 2001), Kärnten 2 (Seeboden 28/2000, Frantschach-St. Gertraud 22/2001), Vorarlberg 4 (Wolfurt 10/1982, Lauterach 26/1985, Nenzing 19/1993, Frastanz 20/1993), Tirol Völs 24/1999. Dazu kommt in `LrKons` Tirol, „Erhebung der Marktgemeinde Wörgl zur Stadt“ (Gesetz 16. 2. 1951, LGBl. 11/1951, **aufgehoben** LGBl. 32/2017, daher nicht in `umfang.json`) und Oberösterreich `10000054` „Erklärung Wels zur Stadt mit eigenem Statut“ (LG, geltend; passt nicht auf die Titelregel, der Auftrag nennt „Stadt mit eigenem Statut nur falls vorkommend“).
Liste: Anhang. Die Burgenländischen, Salzburger (außer Parkabgabe, kein Treffer) und Vorarlberger Egg-Akte sind vollständig: **im Burgenland fehlt kein Rechtsakt** (kein Treffer der `Lgbl`/`LgblAuth`-Suche mit Burgenländischem Titel liegt außerhalb der Gruppe), Salzburg ebenso (der eine Salzburger Treffer außerhalb ist ein Parkgebührengesetz, kein Fall).
**Vorschlag:** Ob der Bestand um die `Lgbl`-Einträge wächst, ist eine Entscheidung (die Gruppe lebt von `umfang.json`, das nur `LrKons` kennt); mindestens Bericht, Kopf und Gruppenbeschreibung ehrlich formulieren („im konsolidierten Bestand“, mit Zahl und Anhang der übrigen), `regel_text` nicht als Vollständigkeit lesen lassen, Wörgl und Wels nennen.

### 3. Datenfehler im RIS: „Sankt Martin im Burgenland“ ist **Sankt Michael im Burgenland** (LGBl. Nr. 63/1993)
Quelle: LGBl. für das Burgenland 1993, 33. Stück, ausgegeben 20. 7. 1993, Inhaltsverzeichnis: „63. Verordnung … vom 13. Juli 1993 betreffend die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die Gemeinde **Sankt Michael im Burgenland**“. Das RIS (Titel, Kurztitel, § 1) schreibt „Sankt Martin im Burgenland“.
`AustrianLawLean/Gruppen/MarktStadtDaten.lean:280-` (Gesetzesnummer 20000402), `verify/test_gesetzesgruppen.py:580-581` und `test_markt_stadt_karte` (pinnt „Sankt Martin“ als nicht zugeordnet), Bericht `:88`.
Das ist die „nicht zugeordnete“ Gemeinde (Frage 6): kein Gemeindeverzeichnis-Problem, sondern ein Schreibfehler im RIS. Folge: Sankt Michael im Burgenland hat Markt 1977 (12/1977) **und** 1993; `einzigeVerleihung` müsste dort `nein` zeigen.
**Vorschlag:** Titel und Wortlaut unverändert lassen (wie bei Heiligekreuz), aber als RIS-Schreibfehler mit LGBl-Beleg melden; die Karte soll „Sankt Michael im Burgenland“ zuordnen (Hinweis „RIS schreibt Sankt Martin; LGBl. Nr. 63/1993: Sankt Michael“); Test anpassen.

### 4. Die 56 `offen` bei Form/Bezeichnung sind großteils vermeidbar (Folge von 1)
`MarktStadt.lean:177-190` (`grundlageBeginn`, `verlautbarungBeginn`), `Pruefung.lean:79-90`.
Mit den Fassungen aus 1 sind anwendbar:
* Burgenland: 17 weitere Rechtsakte (alle erlassen 1. 1. 1992 bis 12. 8. 2003: 47, 48, 74, 75, 76/1992, 63, 81, 95/1993, 16/1994, 16, 22, 23, 41/1997, 51/1998, 18/2000, 66/2002, 24/2003; nachgezählt aus den Daten). Form (Verordnung) und Bezeichnung passen laut Wortlaut. Nur die 29 vor 1992 bleiben `offen` (8 sind heute schon `ja`).
* Salzburg: Eugendorf 1987 (GdO 1976 § 3 Abs 2: **Beschluss der Landesregierung, kundzumachen**; der Datensatz hat `art := .kundmachung`, passt), die fünf Märkte/Städte 2000 (GdO 1994 § 3, beide Fassungen; Stichtag 1. 3. 2000 trennt `22/2000` von den anderen), Oberndorf 2001 und Mittersill 2008 (Stadt durch Landesgesetz).
  Wichtig: Die Form „Verordnung“ für Salzburger Markterhebungen gilt erst seit der GdO 2019; vor 2020 ist es ein **Beschluss (Kundmachung)**. `Land.form` (`MarktStadt.lean:193`) wäre für 2000 mit Verordnung falsch (`nein`), wenn man nur die Beginndaten verschiebt.
* Von heute 10 `ja` (8 Burgenland, Mariapfarr, Reutte) würden 36 von 66 (17 + 9 neu; rund 55 %). Salzburg: 9 von 10 (Mariapfarr schon heute `ja`).
**Vorschlag:** `Fassung` als Struktur (Beginn, Ende, Form je Stufe, Bezeichnung je Stufe, Absatz), `Land.fassung : Land → Datum → Option Fassung`; Gegenproben für die Grenzen 31. 12. 1991/1. 1. 1992, 29. 2./1. 3. 2000, 30. 11./1. 12. 1994, 12./13. 8. 2003.

### 5. Kundmachungstag: es gibt eine Quelle für alle 43 Burgenländischen (50 fehlen, 43 davon lösbar)
`reviews/…-markt-stadt.md:46-48`, `MarktStadtDaten.lean` (`kundmachung := none` bei 50).
Das RIS führt für das Burgenland die Köpfe erst ab 2000 (`Lgbl`), aber die RIS-Titel der Burgenländischen Rechtsakte **verlinken die gedruckten Stücke** (`apps.bgld.gv.at/web/landesrecht.nsf/…/N Stück JAHR LGBl a-b.pdf`; Abruf 200 OK, Bildscans, daher kein `pdftotext`, aber der Kopf lautet „Ausgegeben und versendet am …“). Art 35 Abs 2 L-VG (alle Fassungen seit 1982, Tabelle in 1) macht genau diesen Tag zum Tag der Kundmachung („herausgegeben und versendet“): Das ist also die richtige Quelle und die Rechtsgrundlage dafür, nicht eine Ersatzgröße. Von mir gelesen (31 Stücke, 43 Rechtsakte):

| LGBl. (Jahr, Nr.) | Ausgegeben am | | LGBl. | Ausgegeben am |
|---|---|---|---|---|
| 1964, 19 | 15. 7. 1964 | | 1991, 74 | 1. 8. 1991 |
| 1967, 19 | 18. 7. 1967 | | 1991, 79, 80, 81 | 10. 9. 1991 |
| 1971, 20 | 25. 6. 1971 | | 1991, 85, 86 | 2. 10. 1991 |
| 1973, 4, 5 | 20. 2. 1973 | | 1992, 47 | 9. 6. 1992 |
| 1973, 15, 16 | 28. 3. 1973 | | 1992, 48 | 29. 6. 1992 |
| 1975, 15 | 24. 4. 1975 | | 1992, 74, 75 | 22. 9. 1992 |
| 1977, 10 | 23. 2. 1977 | | 1992, 76 | 5. 10. 1992 |
| 1977, 12, 13 | 14. 4. 1977 | | 1993, 63 | 20. 7. 1993 |
| 1979, 36 | 20. 4. 1979 | | 1993, 81 | 6. 10. 1993 |
| 1979, 47 | 27. 7. 1979 | | 1993, 95 | 29. 11. 1993 |
| 1982, 5, 6, 7 | 25. 1. 1982 | | 1994, 16 | 17. 3. 1994 |
| 1983, 8 | 25. 4. 1983 | | 1997, 16 | 18. 4. 1997 |
| 1986, 7 | 3. 2. 1986 | | 1997, 22, 23 | 26. 5. 1997 |
| 1986, 59 | 1. 8. 1986 | | 1997, 41 | 7. 7. 1997 |
| 1988, 26 | 11. 5. 1988 | | 1998, 51 | 3. 8. 1998 |
| 1990, 46, 47, 48 | 19. 7. 1990 | | | |

Sicherheit: Daten von Hand von Bildern gelesen (80 bis 130 dpi), die Köpfe sind eindeutig; bei 1983/8, 1986/7, 1992/47, 1997/16, 1998/51 sah ich die Zeile der betreffenden Nummer nicht im Ausschnitt, nur den Stückkopf und den PDF-Namen („LGBl 7-10“ usw.). Vor dem Eintragen die Nummer im Stück gegenprüfen. Für die 2000er-Akte des Burgenlands gilt das RIS-PDF `…/Dokumente/Lgbl/LGBL_BU_JJJJMMTT_N/…pdf` (das Datum steht im Pfad).
Salzburg (7: 94/1987, 22/2000, 83, 84, 95, 96, 97/2000): Links führen zu ÖNB-ANNO (Cloudflare-Sperre), `Lgbl` im RIS beginnt in Salzburg 2001 (44/2001 hat `LGBL_SA_20010522_44.pdf`, Textebene vorhanden); die sieben bleiben ohne Quelle, die ich abrufen kann: handschriftlich oder weglassen.
**Wirkung auf die Sätze (wichtig):** Mit diesen Tagen wird `inkraftNachKundmachung` (heute 15 ja, 1 nein, 50 offen) für das Burgenland aussagekräftig: **13 Burgenländische Rechtsakte treten laut Wortlaut vor oder am Tag der Ausgabe in Kraft** (12 davor, einer am selben Tag; nachgerechnet gegen die Daten: Heiligenkreuz 20/1971: 1. 6. vor 25. 6.; 4 und 5/1973 rückwirkend mit 1. 1. 1971, ausgegeben 20. 2. 1973; Mariasdorf 26/1988: 1. 5. vor 11. 5.; 74/1991: gleicher Tag 1. 8.; 85, 86/1991: 1. 10. vor 2. 10.; 47/1992: 1. 6. vor 9. 6.; 48/1992: 15. 6. vor 29. 6.; Neuhaus 74/1992 und Wolfau 75/1992: 5. 9. vor 22. 9.; 76/1992: 13. 9. vor 5. 10.; Oggau 16/1994: 10. 3. vor 17. 3.) plus Oberndorf 44/2001 = **14 statt 1 „nein“**. Das ist der eigentliche Rechtsbefund der Gruppe (siehe 12) und fehlt dem Bericht. Gleichzeitig fällt bei `erlassenVorKundmachung` genau Frauenkirchen 5/1982 durch (Erlassung 23. 12. **1982** laut RIS-Titel, Ausgabe 25. 1. 1982): Der Satz fängt den RIS-Fehler, wenn der Ausgabetag da ist.

### 6. Auffälligkeiten am Original (Frage 5): fünf Fälle stehen so im LGBl, fünf sind Schreibfehler im RIS
Der Bericht lässt offen, wo der Fehler liegt (`reviews/…:73-80`, `:125`). Ergebnis der Prüfung am gedruckten LGBl und am RIS-PDF:

| Auffälligkeit | Befund am Original | Fehler in |
|---|---|---|
| Oberndorf 44/2001, wirkt „vom 30. April 2001“, ausgegeben 22. 5. 2001 | RIS-PDF `LGBL_SA_20010522_44.pdf`: „Gesetz vom 7. Februar 2001 … wird mit Wirksamkeit vom 30. April 2001 zur Stadt erhoben“, 17. Stück, „Ausgegeben am 22. Mai 2001“ | **weder noch**, so im LGBl (Rückwirkung eines Gesetzes) |
| Wolfau 75/1992, Neuhaus am Klausenbach 74/1992 (Inkrafttreten 5. 9. vor Erlassung 9. 9.) | LGBl 1992, 43. Stück, ausgegeben 22. 9. 1992: „vom 9. September 1992 … § 2 tritt mit 5. September 1992 in Kraft“ | so im **LGBl** |
| Mariasdorf 26/1988 (Inkrafttreten 1. 5. vor Erlassung 4. 5.) | LGBl 1988, 19. Stück, 11. 5. 1988: „vom 4. Mai 1988 … tritt mit 1. Mai 1988 in Kraft“ | so im **LGBl** |
| Weiterverleihungen 4, 5/1973 (rückwirkend) | LGBl 1973, 3. Stück, 20. 2. 1973: „tritt rückwirkend mit 1. 1. 1971 in Kraft“ (RIS-Text „1.1 1971“ nur ein Satzzeichen) | so im **LGBl** |
| Frauenkirchen 5/1982: Titel „vom 23. Dezember **1982**“, Inkrafttreten 1. 2. 1982 | LGBl 1982, 3. Stück, 25. 1. 1982: „vom 23. Dezember **1981**“ (Stückkopf und Kopf der Nr. 5, zugleich 6 und 7/1982 vom selben Tag) | **RIS** (Titel) |
| „Heiligekreuz im Lafnitztal“ (§ 1, 20/1971) | LGBl 1971, 7. Stück, 25. 6. 1971: Titel und § 1 „Heiligenkreuz im Lafnitztal“ | **RIS** (§ 1) |
| „Jennerdorf“ im Titel (10/1977) | LGBl 1977, 5. Stück, 23. 2. 1977, Verzeichnis: „… an die Marktgemeinde Jennersdorf“ | **RIS** (Titel) |
| „37/**2965**“ (Neufeld 23/1997, Purbach 22/1997) | LGBl 1997, 9. Stück, 26. 5. 1997: „LGBl. Nr. 37/1965“ | **RIS** (Eingang) |
| „Sankt Martin im Burgenland“ (63/1993) | siehe 3 | **RIS** |

Der Erzeuger liest die RIS-Texte richtig; in `Pruefung.lean:132-138` und im Bericht `:73-80` steht „vermutlich Tippfehler“ bei Frauenkirchen: nun belegt. Sechs „Inkrafttreten vor Erlassung“ sind also **fünf** echte (4/1973, 5/1973, 74/1992, 75/1992, 26/1988), Frauenkirchen ist ein RIS-Fehler. Die Instanz `20000425` hat `erlassen := some ⟨1982, 12, 23⟩` (`MarktStadtDaten.lean:131`); das darf als Wert des RIS bleiben, aber der Satz `inkraft_nach_erlass_daten` pinnt damit einen RIS-Fehler als „nein“ (siehe 8).
**Vorschlag:** im Bericht je Fall „RIS-Fehler“ oder „so im LGBl“ nennen; die RIS-Fehler (5) sammeln (nicht melden).

---

## Klasse 2

### 7. Bezeichnung bei Salzburg: Bericht und `Land.bezeichnung` gehen von der GdO 2019 aus
`MarktStadt.lean:203-212`. Für Akte vor 2020 (GdO 1976/1994) lautet die Formel „zur Stadt erhoben“ / „zum Markt erklärt“ (§ 3), das gleiche Wort wie jetzt; kein Fehler. Aber § 3 (nicht § 2 Abs 2) ist die Ermächtigung: `Land.ermaechtigung` (`:215-221`) liefert `(2, 2)` für alle Salzburger Akte. Mit Fassungsliste (4) auf `(3, 1/2)` für 1976–2019 erweitern.

### 8. `Land.ermaechtigung` für Tirol (Abs 2) ist durch keinen Satz gebunden
Handmutant `| .tirol, _ => (10, 2)` → `(10, 3)` überlebt (siehe Mutation). Reutte hat keinen Eingang, die Gegenproben prüfen nur Burgenland.
**Vorschlag:** Gegenprobe `grundlageAbsatzPasst` mit Tiroler Muster (`.tgo2001`, § 10, Abs 2: ja, Abs 1: nein).

### 9. Verlautbarungsnorm Burgenland: Art 35 L-VG allein, aber die Seite nennt das Verlautbarungsgesetz
`gesetzesgruppen.json` `rechtsgrundlagen` enthält `["Burgenland","20001010"]` (Bgld. Verlautbarungsgesetz 2015), im Kopf von `MarktStadt.lean` (`:20-31`), in `stand/` und im Bericht kommt es nicht vor (dort Art 35 Abs 2 L-VG). Die Gruppenseite verlinkt also eine Norm, die das Modell nicht benutzt.
Sachlich: Seit 1. 1. 2015 gilt für Burgenländische Verordnungen § 12 Abs 1 Bgld. Verlautbarungsgesetz 2015; von 1992 bis 2014 das Verlautbarungsgesetz 1990 (`10000251`); Art 35 Abs 2 L-VG gilt daneben seit 1982 mit dem Wortlaut aus 1 (der „Ausgabetag“ ist der Tag der Kundmachung). Für Akte 1982–2025 ist Art 35 Abs 2 L-VG in der jeweiligen Fassung ausreichend; dann aber `20001010` aus `rechtsgrundlagen` streichen oder in Kopf und `stand/` aufnehmen.

### 10. `inkraftRegel` und Fassung von Art 35: die 8 Burgenländischen Akte 2002–2012 sind lösbar
`MarktStadt.lean:185-190`, `Pruefung.lean:96-101` (`inkraft_regel_luecke`: „Kundmachung vor dem 18. 12. 2013: offen“). Alle Fassungen von Art 35 Abs 2 seit 4. 10. 1982 haben den Folgetagssinn, daher kann die Regel für alle 8 geprüft werden; nach meiner Rechnung auf den Kundmachungstagen im Bestand wären sie alle `ja` (66/2002: 25. 6. → 26. 6.; 24/2003; 50/51/2004; 24/2007; 62/2007; 49/2009; 71/2012). 22/2006 und 18/2000 haben eigene Tage.
Für Vorarlberg 2019 (Egg) und Tirol/Salzburg stimmt die heutige Fassung.

### 11. Sankt Michael im Burgenland und weitere echte Doppelverleihungen: bestätigt, aber Weiterverleihung 1973 ist nicht „Doppel“
`einzigeVerleihung` (`MarktStadt.lean:348`) zählt Kohfidisch (7/1982 und 81/1993: beide im LGBl bestätigt, 3. Stück 1982 und 39. Stück 1993) und die Gemeinden der Weiterverleihung 1973 (Titel: „an jene Gemeinden, deren Recht … durch das Gemeindestrukturverbesserungsgesetz untergegangen ist“) als `nein`. Die 1973er Akte stellen ein untergegangenes Recht wieder her; „Doppelverleihung“ ist dafür nicht der richtige Name (die Gemeinde hatte die Bezeichnung nicht mehr). Der Satz ist als Hinweis dennoch ehrlich, aber die Zählung „8“ im Bericht mischt zwei Fälle. **Vorschlag:** die Weiterverleihung (`weiter = true`) aus dem Satz nehmen oder getrennt ausweisen; Sankt Michael (1977 und 1993) ergänzt Kohfidisch als echte Doppelverleihung (nach 3).

### 12. Kein Rechtswert-Satz „Inkrafttreten nicht vor Kundmachung“
Der Auftrag nennt ihn ausdrücklich; implementiert ist nur der Hinweis `inkraftNachKundmachung` (`:313`) mit Begründung „die Verlautbarungsgesetze lassen ‚ausdrücklich anderes‘ zu“. Das ist vertretbar (Hinweis statt `nein`), aber nach 5 trifft es 15 Akte. Wer Art 18 B-VG und die Rechtsprechung zur Rückwirkung von Verordnungen heranzieht, kann Verordnungen mit Inkrafttreten vor der Kundmachung als Kandidaten für einen Verstoß behandeln. Das ist eine Frage an Harald; der Bericht soll sie als Entscheidung nennen, nicht still als Hinweis führen.

---

## Klasse 3

### 13. `bezeichnungPasst` ist für Burgenland, Tirol, Vorarlberg nahezu zirkulär
`MarktStadt.lean:250-253`, Erzeuger `tools/gruppen_formal.py:2806` (`MS_STUFE`), `:2986-2993` (`MS_V1`, `MS_V1B` lassen nur `Marktgemeinde|Stadtgemeinde` zu). Die Stufe der Verleihung wird **aus dem Wort der Bezeichnung** abgeleitet (`MS_STUFE[b]`), der Satz vergleicht dann die Bezeichnung mit der Soll-Bezeichnung dieser Stufe: Für Burgenland/Tirol kann es nur dann `nein` geben, wenn der Erzeuger ein Wort liest, das er nicht liest (Muster verlangen die Wörter). `bezeichnung_passt_daten` (10 `ja`) sagt damit nur, dass der Parser seine eigenen Muster erkannt hat. Nur Salzburg (Markt/Stadt) und Vorarlberg (Stadt ohne -gemeinde) unterscheiden sich. Der Mutant „Bgld Stadt: Wort“ ist deshalb nur über eine erfundene Gegenprobe tot.
**Vorschlag:** Bezeichnung aus dem Wortlaut mit offener Regel lesen (Wort in Anführungszeichen hinter „Bezeichnung“), Stufe aus der Norm-Ermächtigung ableiten (§ 3 Abs 1 Markt/Abs 2 Stadt laut Eingang) und beides vergleichen, oder den Satz als Konsistenz kennzeichnen.

### 14. Sätze ohne oder mit geringem Rechtswert
* `bestand_eindeutig` (`Pruefung.lean:72`): Zählsatz (66 Rechtsakte ohne Doppel). Reine Datenhygiene, im Auftrag ausgeschlossen („keine Zählsätze“). Sinnvoll als Prüfung, nicht als Satz der Gruppe.
* `fundstelle_schreibfehler` (`:111`): kein Rechtswert, aber wertvoll (RIS-Fehler `37/2965`). Besser unter „Konsistenz“.
* `stufe_wie_titel_daten` (66 `ja`) und `inkraft_wie_wortlaut_daten` (53 `ja`, 0 `nein`): beide **leer erfüllt in dem Sinn, dass sie nie fallen**; sie prüfen Erzeuger gegen RIS und sind Regressionsschutz. Als solche kennzeichnen.
* `erlassen_vor_kundmachung_daten` (15 `ja`, 51 `offen`): nach 5 wird die Prüfung mit 43 weiteren Tagen aussagekräftig; gegen die Daten gerechnet liegen alle Erlassungen vor dem Ausgabetag **außer Frauenkirchen** (RIS-Titelfehler, siehe 5/6). Der Satz hat dann einen echten Befund (`nein 1`).
* `inkraft_nach_erlass_daten`: pinnt den RIS-Fehler bei Frauenkirchen (`nein 6` statt 5). Entweder der Erlassungstag wird bei Frauenkirchen aus 6/1982 abgeleitet (gleiches Datum) und mit Hinweis geführt, oder der Satz nennt Frauenkirchen als „RIS-Fehler, siehe Bericht“.
* `stadt_nach_markt_daten` (3 `ja`, **12 `nein`**, 51 `offen`): Der Satz sagt vor allem, dass der Bestand 1964 beginnt; die Markterhebung liegt bei den 12 vor dem Bestand. Die `nein` sind nicht Auffälligkeiten der Rechtsakte, sondern des Bestands (Lücke). Als Hinweis in Ordnung, aber `offen` wäre ehrlicher, wo die Markterhebung vor dem ältesten Akt der Gruppe liegen *kann* (hier: die Marktgemeinde war schon bekannt, `vorher = markt` im Wortlaut). Mehr als Hinweis kann man daraus nicht machen.
* `nein` nur bei echten Verstößen: Der Entwurf hält das ein (kein `nein` bei Form/Bezeichnung/Regel). Mit 4 und 10 kommen echte `ja` dazu; ob ein `nein` auftaucht (Verordnung mit Inkrafttreten vor Kundmachung), ist Frage 12.

### 15. Gruppe „Doppel“ im Bericht: „8 Rechtsakte“ gemischt
`reviews/…:77`: Kohfidisch (Markt 1982/1993) ist echt, Mogersdorf (1964/1973), Neuhaus am Klausenbach (1973/1992), Großpetersdorf (1973/2000), Eberau (1973/1993), Kittsee (1973/2009) sind „1973 Weiterverleihung, später erneut“. Letztere sind im LGBl dieselbe Gemeinde nach der Strukturverbesserung (siehe 11), aber auch dort bleibt die Frage: Wieso wird den Gemeinden 1973 weiterverliehen, wenn sie dann (1992, 1993, 2000, 2009) wieder die Marktgemeinde erhalten? Möglich: Gemeindezusammenlegung 1971, neue Gemeinde mit gleichem Namen. Das Modell kann es nicht unterscheiden (Gemeinde = Name). Als Auffälligkeit richtig; Erklärung im Bericht ergänzen.

---

## Klasse 4

### 16. Titelregel (`site/gesetzesgruppen.json`, `regel.titel`)
* `zum Markt` ohne Wortgrenze trifft auch „… zum Marktplatz/Marktgebiet“; `zur Stadt(gemeinde)? erhoben` setzt „erhoben“ voraus, ein Titel wie Tirol Wörgl „Erhebung der Marktgemeinde X zur Stadt“ fiele durch (Reutte heißt „… zur Stadtgemeinde“, deshalb nicht aufgefallen). Muster mit `\b` und `zur Stadt(gemeinde)?\b` ohne „erhoben“.
* Test `test_markt_stadt_titelregel` pinnt die Zahl 66 und prüft „jeder passende Titel ist in der Gruppe“: Die zweite Behauptung ist tautologisch (die Gruppe wird durch die Regel gebildet). Der Wert liegt in den Negativfällen (gut).
* Keine falschen Treffer unter den 66; keine fehlenden unter den 4 Ländern im konsolidierten Bestand (außer Wels, siehe 2).

### 17. Wörtliche Zitate (Frage 2): alle acht stimmen
Die acht Zitate im Kopf von `MarktStadt.lean:21-31` (Dokumentnummern `LBG40004107`, `LSB40023417`, `LTI40046668`, `LVB40000617`, `LBG40015243`, `LSB40006566`, `LTI40046653`, `LVB40000476`) sind nach Normalisierung von Anführungszeichen und Leerraum **wörtlich im RIS-Text** der Fassung (skript, jeder Absatz). Art 35 Bgld. L-VG ist für das Inkrafttreten passend (Abs 2; für die Kundmachung Abs 1 und der Ausgabetag, siehe 5), ergänzt um die Verlautbarungsgesetze (9). Vbg. § 13: „Fassung seit 31. 12. 1965“ stimmt (einzige Fassung im RIS).
`python3 verify/test_ris.py`: 87 Tests OK. `stand/`: die acht neuen Dateien tragen keine `historisch`-Einträge; mit 1 sind es mehrere Fassungen von Art 35, GemO 1965 § 3 (Burgenland), GdO 1976/1994 § 3 (Salzburg), TGO § 10. Eigene Einträge für historische Fassungen einer geltenden Norm gibt es nicht (gut): Die `LBG12000806` (GemO 1965) ist eine **eigene Gesetzesnummer** (`10000055`, außer Kraft), kein Fall für `historisch`, sondern eine eigene `stand/`-Datei oder Fassungsliste im Kopf.

### 18. Karte (Frage 6)
Nachgerechnet mit `python3 tools/gesetzesgruppen.py --daten` im Worktree und im Hauptcheckout (Scratchpad): **77 Gemeinden** (18 Stadt, 59 Markt), nicht zugeordnet 1 (`20000402`, siehe 3); die 11 anderen Gruppen sind **Byte für Byte gleich** (`cmp`). Gemeindezusammenlegungen: Burgenland hat seit 1971 keine; Namensvergleich über Statistik Austria genügt für die 77. Zuordnung `St Johann im Pongau` → `St. Johann im Pongau`, `St. Michael` → `Sankt Michael im Burgenland` laut Test; die Heiligenkreuz-Ersetzung trägt ihren Hinweis im Daten-JSON (`zeilen[…].orte[].hinweis`, nicht in `karte.orte`) – ob die Seite ihn anzeigt, habe ich nicht im Browser geprüft.
Hinweis: Hauptzweig `main` steht inzwischen auf `8122810c` (Merge `mutiere.py --saetze-in`); der Vergleich der anderen Gruppen lief gegen diesen Stand, Ergebnis gleich.

---

## Mutation (Frage 7)
Im Worktree gibt es `--saetze-in` nicht (nur auf main); nach dem Merge `python3 tools/mutiere.py --saetze-in …` nachfahren. Handmutanten 5 in `/home/hsy/scratch/mut/ms-review/mut.py` (ein Lean-Prozess je Mutant, höchstens 2 parallel; drei Module zusammengefügt wie bei `scratch/mut/ms`):

| Nr | Änderung | Ergebnis |
|---|---|---|
| 0 | `Land.ermaechtigung`: `.tirol, _ => (10, 2)` → `(10, 3)` | **überlebt** (kein Satz bindet Tirol; Reutte ohne Eingang) |
| 1 | `Land.bezeichnung`: `.tirol, .markt` „Marktgemeinde“ → „Markt“ | getötet |
| 2 | `Land.form`: `.vorarlberg, _ => .verordnung` → `.gesetz` | getötet |
| 3 | `Land.ermaechtigung`: `.salzburg, _ => (2, 2)` → `(2, 1)` | getötet |
| 4 | Daten Mogersdorf 1964: `art := .beschluss` → `.verordnung` | **überlebt** (Satz `offen`; `art` der 56 älteren Rechtsakte ist durch keinen Satz gebunden, erwartbar, mit Fassungen aus 4 behoben) |

Zusammen mit den 73 Mutanten des Agenten: gute Bindung bis auf die genannten Lücken (8).

## Nicht geprüft
Kein Gate, kein `lake build` (nur Lese- und Mutationsläufe der Handmutanten), keine Anzeige im Browser. Der Wortlaut der Burgenländischen Akte wurde nur dort am Original gelesen, wo oben genannt (Köpfe aller 31 Stücke; Texte: 20/1971, 4/1973, 22, 23/1997, 74, 75/1992, 26/1988, 5, 6, 7/1982, 63/1993, 81/1993). Der Vergleich von 66 RIS-Wortlauten mit den gedruckten Stücken ist nicht gemacht. Salzburg 1987/2000 (7 Kundmachungstage) und Vorarlberg/Tirol nicht am Original gelesen. Ob die `Lgbl`-Funde (Anhang) vollständig sind, ist offen: Stichwortsuche, nicht systematisch.

**Urteil: nachbessern (nicht mergen)** — der Bau ist sauber, die Zitate stimmen wörtlich und die anderen Gruppen sind unberührt, aber Bericht, Kopf und Beschreibung enthalten mehrere falsche Tatsachenaussagen (RIS führt ältere Fassungen und die Gemeindeordnungen von 1965/1976/1994 sehr wohl; andere Länder sind im RIS als Landesgesetzblatt vorhanden; „Sankt Martin“ ist ein RIS-Fehler für Sankt Michael); mit den Fassungen aus dem RIS und den 43 Ausgabetagen aus dem gedruckten LGBl steigt der Rechtswert der Sätze deutlich (ja von 10 auf 36; „Inkrafttreten nicht nach Kundmachung“ trifft 14 Akte statt 1). Befunde 1 bis 6 vor dem Merge beheben, 7 bis 12 im selben Paket oder als Folgepaket, 13 bis 18 nach Ermessen.

---

# Anhang zum Review Gruppe markt-stadterhebung: Markt-/Stadterhebungen im RIS (Lgbl/LgblAuth), die nicht in der Gruppe stehen

Suche 18. 12. 2026 mit `Applikation=Lgbl|LgblAuth`, Titel ‚Verleihung Bezeichnung Marktgemeinde/Stadtgemeinde‘, ‚Erhebung Marktgemeinde Stadt‘, ‚Erhebung Ortschaft Markt‘ u. a. (RIS-API, 1 Abruf/s). Land = Feld `Bundesland` des Treffers. Nicht vollständig geprüft (Treffer mit Titel nach Stichwort).

## Kärnten (2)

* LGBl. Nr. 28/2000 (Lgbl): Verleihung der Bezeichnung "Marktgemeinde" an die Gemeinde Seeboden
* LGBl. Nr. 22/2001 (Lgbl): Verleihung der Bezeichnung "Marktgemeinde" an die Gemeinde Frantschach-St. Gertraud

## Oberösterreich (63)

* LGBl. Nr. 34/1952 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Ortschaft Altmünster zu einem Markt, die Verleihung der Berechtigung zur Führung der B
* LGBl. Nr. 35/1952 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Ortschaft Goisern zum Markte, die Verleihung der Berechtigung zur Führung der Bezeichn
* LGBl. Nr. 31/1955 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Ortschaft Attnang im politischen Bezirk Vöcklabruck zum Markte sowie die Verleihung de
* LGBl. Nr. 37/1958 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Ortschaft Garsten im politischen Bezirk Steyr zum Markt sowie die Verleihung der Berec
* LGBl. Nr. 38/1959 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Ortschaft Münzkirchen im politischen Bezirke Schärding zum Markt sowie die Verleihung 
* LGBl. Nr. 26/1973 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Traun zur Stadt
* LGBl. Nr. 57/1975 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde St. Thomas am Blasenstein zum Markt
* LGBl. Nr. 63/1975 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Leonding zur Stadt
* LGBl. Nr. 19/1977 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Sierning zum Markt
* LGBl. Nr. 25/1977 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Seewalchen am Attersee zum Markt
* LGBl. Nr. 41/1977 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Molln zum Markt
* LGBl. Nr. 16/1979 (Lgbl): Kundmachung über die Erhebung der Gemeinde Naarn im Machlande zum Markt
* LGBl. Nr. 81/1979 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Wilhering zum Markt
* LGBl. Nr. 41/1980 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Saxen zum Markt
* LGBl. Nr. 28/1981 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde St. Georgen am Walde zum Markt
* LGBl. Nr. 84/1981 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Kronstorf zum Markt
* LGBl. Nr. 110/1981 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Oberkappel zum Markt
* LGBl. Nr. 72/1982 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Wartberg an der Krems zum Markt
* LGBl. Nr. 81/1982 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Vorchdorf zum Markt
* LGBl. Nr. 97/1982 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Reichersberg zum Markt
* LGBl. Nr. 98/1982 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Wallern an der Trattnach zum Markt
* LGBl. Nr. 35/1983 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Wartberg ob der Aist zum Markt
* LGBl. Nr. 43/1983 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Liebenau zum Markt
* LGBl. Nr. 78/1983 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde St. Martin Im Innkreis zum Markt
* LGBl. Nr. 88/1983 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Altenfelden zum Markt
* LGBl. Nr. 7/1984 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Eberschwang zum Markt
* LGBl. Nr. 38/1984 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Lenzing zum Markt
* LGBl. Nr. 58/1984 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Laakirchen zum Markt
* LGBl. Nr. 65/1984 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Asten zum Markt
* LGBl. Nr. 71/1984 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Kollerschlag zum Markt
* LGBl. Nr. 78/1984 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde St. Martin im Mühlkreis zum Markt
* LGBl. Nr. 18/1985 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Marchtrenk zum Markt
* LGBl. Nr. 25/1985 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Ternberg zum Markt
* LGBl. Nr. 27/1985 (Lgbl): Kundmachung der o.ö. Landesregierung vom 4. März 1985 über die Erhebung der Gemeinde Prambachkirchen zum Markt
* LGBl. Nr. 38/1985 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Rainbach im Mühlkreis zum Markt
* LGBl. Nr. 59/1985 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Feldkirchen an der Donau zum Markt
* LGBl. Nr. 7/1986 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Marktgemeinde Mattighofen zur Stadt
* LGBl. Nr. 14/1986 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Marktgemeinde Rohrbach in Oberösterreich zur Stadt
* LGBl. Nr. 48/1987 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Lohnsburg am Kobernaußerwald zum Markt
* LGBl. Nr. 62/1987 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Ansfelden zur Stadt
* LGBl. Nr. 73/1988 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Gunskirchen zum Markt
* LGBl. Nr. 12/1990 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Kopfing im Innkreis zum Markt
* LGBl. Nr. 18/1990 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Marktgemeinde Attnang-Puchheim zur Stadt
* LGBl. Nr. 41/1990 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Taiskirchen im Innkreis zum Markt
* LGBl. Nr. 35/1991 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Hagenberg im Mühlkreis zum Markt
* LGBl. Nr. 109/1991 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Pettenbach zum Markt
* LGBl. Nr. 45/1993 (Lgbl): Kundmachung der o.ö. Landesregierung über die Erhebung der Gemeinde Hörsching zum Markt
* LGBl. Nr. 61/1993 (Lgbl): Kundmachung der Oö. Landesregierung über die Erhebung der Gemeinde Gaspoltshofen zum Markt
* LGBl. Nr. 64/1994 (Lgbl): Kundmachung der Oö. Landesregierung über die Erhebung der Gemeinde Wolfern zum Markt
* LGBl. Nr. 107/1994 (Lgbl): Kundmachung der Oö. Landesregierung über die Erhebung der Marktgemeinde Peuerbach zur Stadt
* LGBl. Nr. 50/1996 (Lgbl): Kundmachung der Oö. Landesregierung vom 13. Mai 1996 über die Erhebung der Gemeinde Micheldorf in Oberösterreich zum Markt
* LGBl. Nr. 73/1999 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Sattledt zum Markt
* LGBl. Nr. 95/1999 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Buchkirchen zum Markt
* LGBl. Nr. 96/1999 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Marktgemeinde Marchtrenk zur Stadt
* LGBl. Nr. 110/1999 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde St. Peter am Wimberg zum Markt
* LGBl. Nr. 10/2000 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Baumgartenberg zum Markt
* LGBl. Nr. 32/2000 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Regau zum Markt
* LGBl. Nr. 51/2000 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Thalheim bei Wels zum Markt
* LGBl. Nr. 108/2000 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Pram zum Markt
* LGBl. Nr. 17/2001 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Marktgemeinde Bad Leonfelden zur Stadt
* LGBl. Nr. 18/2001 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Marktgemeinde Gallneukirchen zur Stadt
* LGBl. Nr. 38/2001 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Gemeinde Niederwaldkirchen zum Markt
* LGBl. Nr. 109/2001 (Lgbl): Kundmachung der Oö. Landesregierung betreffend die Erhebung der Marktgemeinde Bad Hall zur Stadt

## Steiermark (63)

* LGBl. Nr. 35/1974 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 22. April 1974 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die 
* LGBl. Nr. 58/1974 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 1. Juli 1974 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die Ge
* LGBl. Nr. 45/1975 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 26. Mai 1975 über die Verleihung des Rechtes zur Führung der Bezeichnung „Stadtgemeinde" an die Ma
* LGBl. Nr. 26/1977 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 14. März 1977 über die Verleihung des Rechtes zur Führung der Bezeichnung "Stadtgemeinde" an die M
* LGBl. Nr. 10/1978 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 20. Februar 1978 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 26/1978 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 19. Juni 1978 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die G
* LGBl. Nr. 44/1978 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 30. Oktober 1978 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 48/1978 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 27. November 1978 über die Verleihung des Rechtes zur Führung der Bezeichnung "Stadtgemeinde" an d
* LGBl. Nr. 12/1979 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 19. Februar 1979 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 68/1979 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 15. Oktober 1979 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 82/1979 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 19. November 1979 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an d
* LGBl. Nr. 15/1980 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 11. Februar 1980 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 91/1981 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 30. Juli 1981 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die G
* LGBl. Nr. 27/1982 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 26. April 1982 über die Verleihung des Rechtes zur Führung der Bezeichnung "Stadtgemeinde" an die 
* LGBl. Nr. 47/1982 (Lgbl): Verordnung der Steiennärkischen Landesregierung vonl 12. Juli 1982 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die 
* LGBl. Nr. 69/1982 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 8. November 1982 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 84/1983 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 12. Dezember 1983 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an d
* LGBl. Nr. 24/1984 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 14. Mai 1984 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Ge
* LGBl. Nr. 28/1984 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 4. Juni 1984 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Ge
* LGBl. Nr. 57/1984 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 24. September 1984 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an 
* LGBl. Nr. 64/1984 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 24. September 1984 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an 
* LGBl. Nr. 65/1984 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 24. September 1984 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an 
* LGBl. Nr. 24/1985 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 18. Februar 1985 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an di
* LGBl. Nr. 60/1985 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 8. Juli 1985 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Ge
* LGBl. Nr. 92/1985 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 25. November 1985 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an d
* LGBl. Nr. 19/1986 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 3. März 1986 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Ge
* LGBl. Nr. 85/1986 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 27. Oktober 1986 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an di
* LGBl. Nr. 86/1988 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 19. September 1988 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an 
* LGBl. Nr. 94/1988 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 26. September 1988 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an 
* LGBl. Nr. 56/1989 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 19. Juni 1989 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die G
* LGBl. Nr. 45/1991 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 3. Juni 1991 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die Ge
* LGBl. Nr. 44/1994 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 13. Juni 1994 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 45/1994 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 13. Juni 1994 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 46/1994 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 13. Juni 1994 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 75/1994 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 26. September 1994 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an 
* LGBl. Nr. 104/1994 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 12. Dezember 1994 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an d
* LGBl. Nr. 105/1994 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 12. Dezember 1994 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an d
* LGBl. Nr. 42/1996 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 10. Juni 1996 über die Verleihung des Rechtes zur Führung der Bezeichnung „Stadtgemeinde" an die M
* LGBl. Nr. 51/1996 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 1. Juli 1996 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die Ge
* LGBl. Nr. 53/1997 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 23. Juni 1997 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 67/1997 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 29. September 1997 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an 
* LGBl. Nr. 79/1997 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 10. November 1997 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an d
* LGBl. Nr. 49/1998 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 11. Mai 1998 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die Ge
* LGBl. Nr. 54/1998 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 25. Mai 1998 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die Ge
* LGBl. Nr. 61/1998 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 6. Juli 1998 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die Ge
* LGBl. Nr. 39/1999 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 19. April 1999 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die 
* LGBl. Nr. 40/1999 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 26. April 1999 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die 
* LGBl. Nr. 59/1999 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 14. Juni 1999 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 60/1999 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 14. Juni 1999 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 72/1999 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 21. Juni 1999 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 100/1999 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 27. September 1999 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an 
* LGBl. Nr. 39/2000 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 22. Mai 2000 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Ge
* LGBl. Nr. 58/2001 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 10. September 2001 über die Verleihung des Rechtes zur Führung der Bezeichnung "Stadtgemeinde" an 
* LGBl. Nr. 63/2003 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 7. Juli 2003 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Ge
* LGBl. Nr. 109/2003 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 15. Dezember 2003 über die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an d
* LGBl. Nr. 17/2004 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 26. April 2004 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die 
* LGBl. Nr. 21/2004 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 3. Mai 2004 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die Gem
* LGBl. Nr. 57/2007 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 25. Juni 2007 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 58/2007 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 25. Juni 2007 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde" an die G
* LGBl. Nr. 66/2009 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 13. Juli 2009 über die Verleihung des Rechtes zur Führung der Bezeichnung „Stadtgemeinde“ an die M
* LGBl. Nr. 40/2010 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 10. Mai 2010 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die Ge
* LGBl. Nr. 75/2010 (Lgbl): Verordnung der Steiermärkischen Landesregierung vom 12. Juli 2010 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die G
* LGBl. Nr. 71/2015 (LgblAuth): Verlautbarung der Steiermärkischen Landesregierung vom 10. September 2015 über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ 

## Tirol (2)

* LGBl. Nr. 11/1951 (LrKons): Erhebung der Marktgemeinde Wörgl zur Stadt
* LGBl. Nr. 24/1999 (Lgbl): Verleihung der Bezeichnung "Marktgemeinde" an die Gemeinde Völs

## Vorarlberg (4)

* LGBl. Nr. 10/1982 (Lgbl): Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die Gemeinde Wolfurt
* LGBl. Nr. 26/1985 (Lgbl): Lauterach, Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“
* LGBl. Nr. 19/1993 (Lgbl): Nenzing, Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde"
* LGBl. Nr. 20/1993 (Lgbl): Frastanz, Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde"

