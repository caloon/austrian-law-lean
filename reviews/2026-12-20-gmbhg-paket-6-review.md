# Review GmbHG Paket 6 (PR #1185, Head 7b7650d6), 20. 12. 2026

Prüfung ohne Gate, Vollbau und RIS-Abfragen. Das Worktree ist nicht gebaut; eigene Mutanten waren deshalb nicht möglich.

## Befunde

1. Klasse 3, Uebergang1997 `ziffer12_zuordnung` (Uebergang1997.lean:199-206): Sechs der sieben Teilsätze sind `rfl` über die Tabelle `ziffer12`, also reine Entfaltungssätze (Hausregel). Der Satz ist als „ausgewiesen“ gekennzeichnet; nur die letzte Aussage (jede Ziffer wird von Abs 3 oder Abs 11 genannt) hat Gehalt. Richtig wäre, nur diese Aussage zu behalten; die Zuordnung Ziffer → Paragraph bleibt Annahme (laut Bericht nicht im BGBl nachgelesen).
2. Klasse 3 (Annahme, kein sicherer Fehler), Uebergang1980 `verweisKapBGA3p5`, `berichtA3p5`, `gleichstellungA3p5` (Uebergang1980.lean:~320-345) und `stand/KapBG-10002092.json`: § 2 Abs 5 und 6 KapBG sind in der geltenden Fassung gelesen und gehasht, Art III § 5 verweist auf die Fassung von 1980. Ob Absatzzählung und Inhalt 1980 gleich waren, ist ungeprüft (im Bericht erwähnt, im Modul nicht als Befund geführt). Richtig wäre, die Lücke im Modulkopf unter Befunde oder Annahmen zu nennen.
3. Klasse 3 (Annahme), Uebergang1982 `erfasstA5` (Uebergang1982.lean:~126): Die Ziffern 1, 2, 4 bis 6 von § 30j Abs 5 liest das Modell in der heutigen Zählung (`Aufsichtsrat30h.Ziffer30j`); die Fassung von 1982 ist ungelesen. Steht im Kopf als Annahme; zu bestätigen wäre sie an der Fassung 1982.
4. Klasse 3, Uebergang1990 `geschaeftsjahr11_90` (Uebergang1990.lean:118) gegen `frueher11_10_90` (:123): Für ein Geschäftsjahr bis 31. 12. 1991 liefert Art. 11 Abs 1 `ausgeschlossen`, Abs 11 derselben Bestimmung `besteht` (bei Anwendung insgesamt). Das ist in den Docstrings begründet („keine Pflicht“), der Typ `Ausgang` trägt die Unterscheidung „nicht verpflichtet“ gegen „nicht erlaubt“ aber nicht. Wer nur `geschaeftsjahr11_90` liest, sieht `ausgeschlossen`. Besser wäre `nichtGeregelt` (Text sagt nur „erstmals“) oder ein Hinweis im Modulkopf.
5. Klasse 3, Uebergang2001 `inKraftA96` (Uebergang2001.lean:~97): Z 1 gilt „soweit im Folgenden nichts anderes bestimmt ist“; Z 2, 3 und 5 sind im Zwischenspeicher nur Fragmente („und 3.“, „- 30.“). Das Modell rechnet Z 1 für Art 55 als einzige Regel. Für Art 55 ist das durch Z 4 gedeckt; für einen Satz wie `inKraftA96_wie_z4` gilt der Vorbehalt nur, solange Z 2, 3, 5 Art 55 nicht nennen (ist im Kopf nicht ausdrücklich gesagt).
6. Klasse 4, Uebergang1991: Der Paketbericht (reviews/2026-12-20-gmbhg-paket-6.md:12) schreibt „BGBl. I Nr. 10/1991“, das Modul zu Recht „BGBl. Nr. 10/1991“ (Uebergang1991.lean:7, 37). Im Bericht berichtigen.

Keine Befunde der Klasse 1 (falsches Recht) und 2 (fehlende Stelle, unehrlicher Ergebnistyp) in den gelesenen Teilen.

## Werkzeuge

* stellen (`--streng`, alle neun Module): nicht aussagekräftig. Ausgabe: „71/71 Absätze, 87/87 Sätze zugeordnet; 60 Fehler, 0 Warnungen“. Alle 60 Fehler sind „kein Text für … im Zwischenspeicher“ (die Übergangsnormen dieses PR fehlen im lokalen Cache; ohne RIS-Abfrage nicht zu beheben). Andere Fehlerarten gab es nicht. Die 94/94 und 123/123 des Paketberichts sind hier nicht nachvollziehbar. Folge: Die Gate-Läufe stellen/saetze müssen mit gefülltem Cache wiederholt werden.
* stellen, `@nicht-modelliert`: Uebergang1980 (3), 1990 (3), 1991 (10), 1997 (11), 2001 (2), Umsetzungshinweise2004 (6). Stichprobe gelesen: Uebergang1997 (Inhalt der AktG- und früherer GmbHG-Fassungen) und Umsetzungshinweise2004 tragen; es ist keine Rechenregel nur zitiert.
* hinweise: 0 Fehler, 0 Hinweise, 7 Rechtssatz-Zitate geprüft, 0 nicht prüfbar (rc=0).
* mutiere: nicht gelaufen. Endstände aus den Modulköpfen und dem Paketbericht: 1980 256/221/210 getötet/11 überlebt, 1982 40/33/31/2, 1990 236/208/197/11 und Nachlauf 60/50/48/2, 1991 74/72/72/0, 1994 100/81/81/0, 1997 82/80/73/7 und Nachlauf 21/21/21/0, 1998 155/141/138/3, 2001 38/32/30/2. Alle Überlebenden sind in den Köpfen begründet (vertauschbare Argumente, gleichwertige Ziele, `n < b` gegen `n ≤ b` in `aufloesung10_90`, Rundung bei 17 500 Euro). Unbehandelte Zeilen: keine gefunden. Die Plausibilität der Begründung für `aufloesung10_90` ist geprüft (Rest mit 0 gibt dieselbe Liste).

## Datumsrechnung vor 2000

Geprüft, ob eine Definition der Module mit Daten vor 2000 über `toTag`, Fristende oder Wochentage rechnet.

* `Datum.toTag` liefert vor 2000 den Tag im Jahr (`tageVorJahr` kürzt `j - 2000` auf 0). Sicher falsch wären Wochentage und Tagesdifferenzen.
* Uebergang1980 (:192-216): `spaeter400` verschiebt um 400 Jahre; 146 097 Tage sind genau 20 871 Wochen, die Schaltjahrregel wiederholt sich nach 400 Jahren. Wochentag und Schaltjahre stimmen daher. `freierTag1980` wird mit dem Datum vor der Verschiebung aufgerufen (`d.jahr - 400`); `istFeiertag` und `osterTag d.jahr` kürzen beide gleich, und der Osteralgorithmus nimmt das echte Jahr. Die 13 Feiertage des ARG waren in den 1980er Jahren dieselben. Der Karfreitag steht im Prädikat, `karfreitagNotifiziert := .nein`. Die Beispiele sind richtig (31. 12. 1986 Mittwoch, 8. 12. 1987 Dienstag, 31. 12. 1983 Samstag, Ostersonntag 19. 4. 1987). Ergebnis: rechnet richtig, nur für `Regel.keine` und `Regel.art5` gedacht (so im Docstring).
* `nachfristEndeA3` rechnet `Datum.plusMonate` auf dem unverschobenen Datum (reine Jahr/Monat/Tag-Rechnung, `schaltjahr` auf echtem Jahr) und verschiebt erst danach: in Ordnung.
* Uebergang1982 nutzt `tag1980`/`endeA3` (31. 12. 1983 Samstag, Rahmen bis 2. 1. 1984): in Ordnung.
* Uebergang1990, 1991, 1997, 1998 rechnen vor 2000 nur mit `Datum.lt`, `plusJahre`/`plusMonate`, ohne `toTag` und Fristende; `jahre10_90` (Uebergang1990.lean:157) ist auch bei Stichtag vor Inkrafttreten sicher (Nat-Subtraktion ergibt 0). Uebergang1991 hat die frühere `toTag`-Rechnung ersetzt.
* Uebergang1994: `Generalversammlung34.fristgerechtZ1_35` (rechnet über `toTag`) wird nur mit Daten von 2025 aufgerufen (:302-304); in Ordnung.
* Uebergang1998 `anpassungA10_wie_49` und Uebergang2001 rufen `toTag`-abhängige Funktionen nur mit Daten ab 2002 auf.
* Ergebnis: keine Definition rechnet still falsch. Vorschlag des Pakets (`toTag`/`ofTag` für Jahre vor 2000 ablehnen oder regeln) bleibt sinnvoll, weil weitere ältere Module betroffen sein können.

## Euro und Schilling

* Kurs 13,7603 (`kursA10p6` = 137603, Zehntausendstel): 35 000 Euro = 481 610,50 S, 17 500 Euro = 240 805,25 S, 70 Euro = 963,221 S, 3 600 Euro = 49 537,08 S; alle Zahlen im Modul stimmen. Der Kurs steht nicht im Text von Art 10 (Annahme, im Kopf belegt).
* Rundung: `erreichtNachA10p6 .genau` rechnet exakt in Zehntausendstel; `aufGroschenA10p6` rundet kaufmännisch. `rundungA10p6_unerheblich` trägt für 35 000 und 17 500 Euro, nicht für 70 Euro (richtig als `offen` geführt).
* Stammkapital-Schwellen (Uebergang1998.lean:~190-260): § 5 bisherige Fassung 500 000 S, 1 000 S, 250 000 S; § 6 umgerechnet; § 29 nur in § 5 Z 2 (`genanntA10p6`): entspricht dem Text. `kapitalA10` meldet 490 000 S für § 5 `ausgeschlossen`, für § 6 `besteht`.
* Abweichung zu `Schlussbestimmungen121` (35 000 €): `stammkapitalA10_und_127` (:524) beweist, dass `mindestStammkapitalAm127` 35 000 Euro gibt, `kapitalA10 .p5` aber `ausgeschlossen`, und dass 490 000 S über 35 000 Euro liegen. Trägt. Gleiches gilt für `stammkapital1986_und_127` (Uebergang1980.lean:962).
* Abweichung zu `Gesellschaftsvertrag4.maengel6` (`schillingA10_und_6`, :534): Der Satz beweist beide Seiten (Mangel `nichtInEuro` im älteren Modul, `schillingA10 .p5 = .besteht`). Trägt. Die Abweichung wäre im älteren Modul zu beheben (Folgearbeit, nicht in diesem PR).
* `zwangsstrafeA96_wie_125` (Uebergang2001.lean:~225): Für jeden Betrag und jede Klasse gleich `betrag125 klasse 1 c` bei Handlung am 1. 1. 2002. Der Beweis ist allgemein über `c`, nicht Beispiel; trägt. `fassung125A96_und_127` ist als Ergänzung (Lücke in § 127) richtig begründet.

## stand/

* `stand/KapBG-10002092.json`: gleiche Felder wie die anderen Dateien (`gesetzesnummer`, `indizes`, `normen` mit `kurz`, `art`, `nummer`, `dokumentnummer`, `hash`, `hash_art` norm-text-v1, `hash_stand`, `dateien`). Der Hash ist der Text der geltenden Fassung (siehe Befund 2).
* `historisch` in `stand/GmbHG-10001720.json`: § 6 (NOR12022991 neben vorhandenem NOR12040497), § 10 (NOR12037440, NOR12040498), § 125 (NOR12023123, NOR40021730). Format wie der bestehende Eintrag (Liste von NOR). Die Begründung (Fassungen, die das Modul wörtlich zitiert) steht in den Modulköpfen Uebergang1998 und Uebergang2001, nicht in der JSON-Datei. Die „Fassung:“-Zeilen nennen sie nicht, wie im Paketbericht begründet. Nicht geprüft wurde, ob `verify/test_gesetze.py` und `hash_gate.py` grün sind (Gate nicht verlangt). Offen laut Paketbericht: das ändernde BGBl der Fassung NOR12037440 (Fassung vom 1. 6. 1998) ist nicht ermittelt.

## Umsetzungshinweise2004

Alle sechs Texte (Uebergang: Art 8 § 1, Art 11 § 1, Art 10, Art 15, Art 8, Art 7) sind reine „umgesetzt“/„dient der Umsetzung“-Sätze ohne Voraussetzung, Rechtsfolge und Tag (im Modul wörtlich zitiert). `@nicht-modelliert` mit Begründung je Stelle trägt. Das Modul hat zu Recht keine Definition. Hinweis: Schlüssel mit `@NOR…` für Art 10 und Art 8 wegen mehrfacher Nummern sind nachvollziehbar.

## Satz für Satz

Der Gesetzestext liegt hier nicht im Zwischenspeicher (siehe stellen); geprüft wurde Definition gegen das im Modulkopf zitierte Wort (vom Gate bereits auf Wortlaut geprüft), nicht gegen `saetze.py`-Ausgabe.

* Uebergang1980: Art III §§ 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13 und Art IV § 1 Abs 1 bis 5, § 2: Definitionen gelesen (Zeilen 150-690); in Ordnung bis auf Befund 2. Art III § 3 Satz 3 (nur wegen bezeichneter Mängel) ist notwendige Bedingung, `ausgeschlossen` bei fehlender Bezeichnung: richtig. Nicht im Einzelnen nachgerechnet: `verlustabzugA4p1` (Kreuzmultiplikation, Lesarten), `insgesamtA4p1`.
* Uebergang1982: Art 5 Abs 1 bis 3, Art 6: in Ordnung bis auf Befund 3; die Sicht Wortlaut/Rechtsprechung und der 31. 12. 1983 (`offen`) sind begründet.
* Uebergang1990: Art. 11 Abs 1, Art. 10 Abs 1 bis 9, 11, 13, 14 gelesen (Zeilen 100-335 und 378-392): in Ordnung bis auf Befund 4. Abs 10 (`pruefung10_90`) und Abs 12 nicht Zeile für Zeile gelesen. Die Größenordnungen von Abs 8 (500/1000/1000 und 420/840/1000) sind nicht am Text geprüft (der Text im RIS ist laut Kopf verschmolzen).
* Uebergang1991: Art. 23 Abs 1 bis 3, 5, 11, 13: in Ordnung; „nur dann“ (Abs 2) als notwendige Bedingung, „letztmalig“ (Abs 13) mit Textgrundlage, „nicht geregelt“ bei Schweigen.
* Uebergang1994: Art. 8 Abs 1 bis 7: Abs 4, 5, 6 und die Beispielsätze gelesen; in Ordnung. Definitionen Abs 1 bis 3 und 7 nur an den Beispielsätzen geprüft.
* Uebergang1997: Art. 12 Abs 3 und 11: in Ordnung bis auf Befund 1; die Zuordnung der Klammern (Z 6 → § 28a, Z 10 bis 13 → §§ 30g bis 30j, Z 4 → § 22, Z 7 → § 30a) stimmt mit dem Wortlaut der Aufzählung überein.
* Uebergang1998: Art. 10 § 5 (Satz 1, Z 1 bis 3), § 6 (Satz 1, Z 1 bis 3): in Ordnung (Gruppen, Kurs, Rundung, notwendige Bedingung in Z 3, § 29 in § 6 nicht genannt, Lücke „angemeldet nach 1998, eingetragen nach 2001“ als `keine` geführt).
* Uebergang2001: Art. 96 Z 1 und Z 4: Aufzählung der Artikel und Ziffern stimmt mit dem Zitat überein (Art 83 Z 2 doppelt, Art 94 Z 4 bis 6 und 10); in Ordnung bis auf Befund 5.
* Umsetzungshinweise2004: in Ordnung.

Auffälligkeiten (Schritt 5): Der Schlusssatz „Keine Rechtsauskunft. Siehe README.“ steht in allen neun Modulen genau einmal. Alle 42 Namen aus den `-- Modultabelle`-Zeilen der acht Rechenmodule kommen als `def` oder `theorem` genau einmal in AustrianLawLean vor; keiner der Typnamen (`inductive`, `structure`) dieser Module ist projektweit doppelt. Keine Zählsätze (`length`) in den Sätzen. Nur ein `rfl` im Beweis außerhalb von Kommentaren (Uebergang2001.lean:190, Beweisschritt, kein Entfaltungssatz) und Befund 1. Die Aussagen zur Rechtsprechung sind belegt (RS0087590, RS0060246, RS0059893, RS0059918) oder ausdrücklich „nicht abgefragt“.

## Eigene Mutanten

Keine (Worktree nicht gebaut, kein Vollbau erlaubt).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Gesetzestext je Stelle (`saetze.py`; Cache fehlt) und damit die Zuordnung `stellen`.
* Mutationstest (nur Endstände gelesen), Build, Gate, `verify/*`.
* Nicht Zeile für Zeile gelesen: Uebergang1980 Zeilen 1-150 und die Beispielsätze ab 700, Art IV Berechnungen im Einzelnen; Uebergang1990 Abs 10, 12 und die Sätze ab 395; Uebergang1994 Abs 1 bis 3 und 7 (nur Beispielsätze); Uebergang1998 Sätze ab 330 (nur die Abgleichssätze).
* Der Inhalt der Verweisziele (StruktVG 1969, KapErhStG, Fassung 1980 des KapBG, § 30j Abs 5 in der Fassung 1982) und die Größenordnungen von Art. 10 Abs 8 (1990).
