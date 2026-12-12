# Semantisches Review vom 12. Dezember 2026: GKTG-Pull-Request (Gebühren des Notars als Gerichtskommissär), dritte Prüfung

Gegenstand: `AustrianLawLean/GKTG/Tarif.lean`, `AustrianLawLean/GKTG/Amtshandlungen.lean`, `AustrianLawLean/Fragen/Notargebuehren.lean`,
`AustrianLawLean/Faelle/Verlassenschaftsgebuehr.lean`, `site/befunde.md` (Zeile 331), `site/module.md` (Zeile 1078 bis 1080 und 1262).
Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` gegen die RIS-Texte (GKTG, beide Zuschlagsverordnungen,
Rechtssätze, VfGH G 27/2014, Entscheidungstexte 2 Ob 67/25d und 1 Ob 25/98b) und die Texterkennung der RV 760. Nicht ausgeführt: RIS-Abfragen, `lake build`.
Keine Datei außer diesem Bericht geändert. Die beiden früheren Reviews (`reviews/2026-12-12-gktg-notargebuehren.md` und
`…-lean.md`) sind eingearbeitet; die Funde unten sind die, die dort nicht stehen.

## Gesamturteil

Die Beträge, Klammergrenzen, Stichtage und Zitate stimmen. Die Rechenbeispiele in Lean und Prosa habe ich nachgerechnet, sie stimmen.
Die Funde betreffen eine Rundungsrichtung bei der Bemessungsgrundlage (Klasse 1), zwei Stellen, an denen eine offene Wertung als
„nein“ ausgegeben oder eine Prosa-Aussage für das Gesetz falsch ist (Klasse 2), vier unmarkierte Lesarten bzw. Befunde ohne
Annahme (Klasse 3) und einige Unschärfen (Klasse 4).

| Klasse | Zahl |
|---|---|
| 1 (falsche Rundungsrichtung, verdrehte Ungleichung) | 1 |
| 2 (direkter Widerspruch zwischen Rechtstext/Prosa und Code) | 2 |
| 3 (überzogen, unmarkierte Lesart, Befund ohne Annahme) | 4 |
| 4 (Unschärfe) | 8 |

## Klasse 1: falsche Rundungsrichtung

### 1.1 `Amtshandlungen.lean:196` (`unternehmenswert`), Befund Zeile 132 bis 134, Docstring Zeile 191 bis 193, Satz `unternehmen_viertel` Zeile 238

* **Gesetz** § 3 Abs 1 Satz 3 GKTG: „… der Wert des Unternehmens nach Abzug der darauf bezüglichen Schulden, **mindestens aber ein
  Viertel** des Wertes ohne Abzug dieser Schulden zugrunde zu legen“.
* **Lean:** `unternehmenswert wert schulden := max (wert - schulden) (wert / 4)`. `wert / 4` ist `Nat`-Division, rundet also ab.
  Die Untergrenze liegt damit bis zu 0,75 Cent unter dem Gesetzeswert. Richtung: die Bemessung sinkt unter das Minimum des Gesetzes,
  die Gebühr sinkt mit.
* **Gegenbeispiel an einer Schwelle:** Unternehmen mit Wert 28001 Cent (280,01 Euro) und Schulden 28000 Cent.
  Lean: `unternehmenswert 28001 28000 = 7000`, also Bemessung 70,00 Euro. Gesetz: Viertel = 70,0025 Euro, also „über 70 Euro“ und
  Z 2. Gebühr 2023 nach Lean 1 710 Cent (17,10 Euro, `grenzen_bis_220`), nach Gesetz 2 570 Cent (25,70 Euro). Differenz 8,60 Euro.
* **Prosa:** Der Befund sagt „nie unter ein Viertel des Werts, bis auf höchstens einen Cent wegen der Abrundung“ und der Docstring
  „der Unterschied ist kleiner als ein Cent“. Das stimmt nur für den Betrag. Die Gebühr springt an Schwellen wie 70 Euro, und dort
  entscheidet der Bruchteil. Der Satz `unternehmen_viertel` (`w / 4 ≤ unternehmenswert w s`) beweist deshalb nicht „zwischen einem
  Viertel seines Werts und dem vollen Wert“ (so der Docstring am Satz).
* **Fix:** aufrunden (`(wert + 3) / 4`) oder den Viertel-Vergleich ohne Division führen (`4 * u ≥ wert`); Satz mit 28001/28000 ergänzen;
  Befund und Docstring auf „nie unter ein Viertel“ ohne Abrundungsrest umstellen.

Weitere Funde der Klasse 1: keine.

## Klasse 2: direkter Widerspruch

### 2.1 `Faelle/Verlassenschaftsgebuehr.lean:69` bis 72 (`rechnung`), Befund Zeile 84, Satz Zeile 89

* **Gesetz** § 5 Abs 2 GKTG: Erhöhung um die Hälfte bei Amtshandlung zur Nachtzeit oder an Wochenenden/Feiertagen, „aus gerechtfertigten
  Gründen vornehmen muß **oder** auf Verlangen der Partei vornimmt“. § 21 gibt dafür den Zuschlag (Hälfte der Gebühr nach § 14).
* **Befund Zeile 84:** „Die Samstagsregel greift, weil die Kinder es verlangt haben (ohne Samstag **oder ohne Verlangen** bleibt es
  bei 3 309,40 Euro)“. Das ist falsch, sobald der Notar aus gerechtfertigten Gründen am Samstag handeln muss: dann greift § 21, Ergebnis
  3 629,60 Euro (Zuschlag 320,20 Euro).
* **Lean:** `rechnung` hat keinen Parameter für die Wertung „gerechtfertigt“ und fixiert sie auf `.offen` (`erhoehungUmHaelfte … .offen = .ja`,
  Zeile 71). Der Fall „Samstag, ohne Verlangen“ wird damit auf „kein Zuschlag“ gesetzt, obwohl die Wertung offen ist. Der Satz
  `rechnung verlassenschaft 600 true false = 330940` (Zeile 89, bewiesen in `gebuehr_fall`) ist also ein Ergebnis, das aus einer offenen
  Wertung gepresst wurde. Das verletzt die Kernlogik-Regel „keine stille Projektion einer Wertung auf Bool“ (AGENTS 3.2).
* **Gegenbeispiel:** `erhoehungUmHaelfte 600 true false .ja = .ja` (Samstag, kein Verlangen, gerechtfertigt): Gesetz und Modell mit diesem
  Wert ergeben 362 960 Cent; `rechnung` kann diesen Wert gar nicht erreichen (Wertung fehlt als Eingabe).
* **Fix:** `gerechtfertigt : Wertung` als Eingabe von `rechnung` führen und das Ergebnis dreiwertig ausgeben (`Option`/`Festsetzung`
  wie bei `zuschlag21`); Befund auf „ohne Verlangen hängt es an den gerechtfertigten Gründen (Wertung; im Fall offen)“ umstellen;
  den Satz `rechnung … 600 true false` streichen oder als `= none` führen.

### 2.2 `site/befunde.md:331` (Startseite-Befund zu § 13 GKTG)

* **Text:** „Schulden des Nachlasses senken sie nicht.“
* **Gesetz** § 3 Abs 1 Satz 3 GKTG: Bei einem Unternehmen oder Gesellschaftsanteil werden die darauf bezüglichen Schulden abgezogen (bis
  zum Viertel). Das Modell tut das in `bemessungsgrundlage` (`Amtshandlungen.lean:221`).
* **Gegenbeispiel:** Einzelunternehmen Wert 60 000 Euro, Schulden 50 000 Euro: Bemessung 15 000 Euro (`Faelle/Verlassenschaftsgebuehr`,
  `bemessung_fall`), nicht 60 000 Euro. Der Satz gilt nur für die übrigen Verlassenschaftsschulden (etwa der Konsumkredit).
* **Fix:** „Schulden der Verlassenschaft senken sie nicht; die Schulden eines Unternehmens oder Anteils mindern sie, aber höchstens bis
  auf ein Viertel seines Werts.“

Weitere Funde der Klasse 2: keine.

## Klasse 3: überzogen, unmarkierte Lesart, Befund ohne Annahme

### 3.1 `Faelle/Verlassenschaftsgebuehr.lean:26` bis 27 und `rechnung`: § 21-Zuschlag neben § 19

* **Gesetz** § 19 Satz 1: „die Summe der Gebühren [darf] die sich für die Durchführung des gesamten Verfahrens nach dem § 13 ergebende
  Gebühr nicht übersteigen“, vorbehaltlich § 5. § 13 Abs 3: die Gebühr „erfasst alle Amtshandlungen nach Abs. 1 einschließlich der
  Todesfallaufnahme“. § 21: Zuschlag „außer der Gebühr nach dem § 13“.
* Der Fall addiert den Zuschlag (320,20 Euro) zur Gebühr nach § 13 (3 309,40 Euro) und nennt „Zusammen 3 629,60 Euro“, ohne den Konflikt
  zu erwähnen. `gesamt` in `Amtshandlungen.lean` schließt § 21 nicht ein. Ob die Summe mit dem Zuschlag an der § 13-Gebühr zu messen ist,
  entscheidet der Wortlaut nicht eindeutig; die Gegenlesart ergibt 3 309,40 Euro.
* **Fix:** im Fall und im Kopf von `Amtshandlungen.lean` als Lesart ausweisen („§ 21 steht neben § 19; der Zuschlag ist nicht in die
  Deckelung einbezogen“), oder beide Lesarten als `decide`-Beispiel zeigen.

### 3.2 `Faelle/Verlassenschaftsgebuehr.lean:32` bis 35: OGH-Aussage auf Miterben übertragen

* Der Fall schreibt: „Den Anspruch muss Kind B nach dem OGH (der § 24 Abs 2 GGG hier **analog** anwendet) mit Klage geltend machen …“.
  Der Entscheidungstext 2 Ob 67/25d (Punkt 5, Rn [14] bis [15]) entscheidet einen Rückgriff des Erben gegen einen **Vermächtnisnehmer**.
  Dass der Anspruch auch unter Miterben besteht, ist Lesart des Modells. Der Kopf von `Amtshandlungen.lean` kennzeichnet sie so
  (Abschnitt RS0135467), der Fall nicht. Das Ergebnis „je ein Drittel“ hängt außerdem an der Lesart „Verhältnis der Werte“ (das ist im
  Fall gekennzeichnet).
* **Fix:** „Nach dem OGH (Rückgriff gegen einen Vermächtnisnehmer) ist der Anspruch im Klagsweg geltend zu machen; dass er auch unter
  Miterben besteht, ist Lesart des Modells.“

### 3.3 `Amtshandlungen.lean:270` bis 272 (`Rolle.sonstige`) gegen den Kopf Zeile 107 bis 110

* Im Kopf stehen zwei Zitate: 2 Ob 67/25d, Rn [14]: „Dazu gehören jedenfalls die Erben und auch die Pflichtteilsberechtigten
  (1 Ob 25/98b).“ und 1 Ob 25/98b: „Dazu gehören auch Pflichtteilsberechtigte … und somit zweifelsfrei auch Erben.“ Danach sind
  Pflichtteilsberechtigte allgemein Parteien. Das Modell hält aber einen „Pflichtteilsberechtigten, der nicht Erbe ist“ für offen
  (`zahlungspflichtig .sonstige = .offen`) und sagt nicht, dass dies gegen das zitierte Wort geht.
* Offen zu lassen ist vertretbar. Der Widerspruch zwischen zitiertem Text und Modell muss aber benannt werden, als Lesart im Kopf
  oder als Spannung (Skill Punkt 8, Abschnitt `## Spannungen`).

### 3.4 `Amtshandlungen.lean:150` (Befund) und `:623` bis 627 (`kleine_verlassenschaft`): § 153 Abs 1 ohne Eintragungsvorbehalt

* **Gesetz** § 153 Abs 1 AußStrG (`AussStrG/Verlassenschaftsverfahren.lean:27` bis 31): „… übersteigen sie nicht den Wert von 5 000 Euro
  **oder** tritt die Rechtsnachfolge … von Gesetzes wegen ein **und** sind keine Eintragungen in die öffentlichen Bücher erforderlich,
  so unterbleibt die Abhandlung …“.
* Das Modell (`abhandlungUnterbleibt`, `AussStrG/Verlassenschaftsverfahren.lean:234` bis 236) liest „A oder (B und C)“. Die andere
  Lesart „(A oder B) und C“ ist als `abhandlungUnterbleibtStreng` im Modul.
* **Gegenbeispiel:** 4 800 Euro Aktiven, Liegenschaft im Nachlass, Eintragung nötig: `abhandlungUnterbleibt 480000 false true false = true`,
  `abhandlungUnterbleibtStreng 480000 false true false = false`.
* Der Befund sagt unbedingt: „Bei Aktiven bis 5 000 Euro unterbleibt die Abhandlung, wenn niemand die Fortsetzung beantragt.“ Die
  Klammerung wird nur für das Beispiel erwähnt, nicht als Voraussetzung des Satzes. Die Frage `frage_kleine_verlassenschaft` nennt die
  Bedingung (keine Eintragung) richtig.
* **Fix:** Befund „sofern keine Eintragung in öffentliche Bücher nötig ist (Lesart; die Klammerung ist offen)“.

Weitere Funde der Klasse 3: keine weiteren.

## Klasse 4: Unschärfen

* **4.1** `Tarif.lean:170` bis 171 (Docstring `standAm`): „die am Tag *beendet* beendet wird“, Wort doppelt.
* **4.2** `Tarif.lean:414` (Docstring `sockel_mono`): „steigen, wenn die Beträge selbst steigen“. Der Satz beweist Monotonie in der
  Bemessungsgrundlage `b` bei `z1 ≤ z2 ≤ z3`. Docstring präzisieren.
* **4.3** `Tarif.lean:154`: `aufZehnCent` wird nirgends verwendet (Totcode). Die Rundung läuft über `vH` und die Tarifwerte.
* **4.4** `Amtshandlungen.lean:233` (`schulden_mindern_nicht`) ist `rfl`, ausgewiesen, steht aber in `site/module.md:1080` als eines der
  Schlüsselergebnisse. AGENTS 3 verlangt einen nicht-trivialen Satz. In der Tabelle durch `unternehmen_grenze` ersetzen.
* **4.5** `Fragen/Notargebuehren.lean:51`: „seit 2008 nicht mehr gedeckt“. Der Rechtssatz RKL0000125 sagt „seit der Novellierung
  des § 12 Abs 1 GKTG durch BGBl I 111/2007“. Die Jahreszahl 2008 ist eine eigene Ableitung (Inkrafttreten § 12 ab 1. 8. 2008 laut Kopf);
  belegt sie im Text oder nenne die Novelle.
* **4.6** `Amtshandlungen.lean:295` (`ersatz`): Abrundung (als Lesart gekennzeichnet). Im Fall ergibt 362 960 / 3 = 120 986,67 Cent, also
  1 209,86 Euro; kaufmännisch wären es 1 209,87 Euro. Die Abrundung wirkt zu Lasten des Ersatzberechtigten. Gesetzliche Grundlage gibt
  es nicht; Befund oder Fall kurz nennen.
* **4.7** `site/befunde.md:331`: „kostet beim Notar 202,10 Euro mehr“. Der Kopf von `Tarif.lean` sagt seit der letzten Korrektur
  „erhöht die Gebühr um“. Angleichen; die Startseite ist nicht mitgezogen.
* **4.8** `Tarif.lean` (Befund „nicht monoton“, `landwirtschaft_nicht_monoton`): Die Verdopplung der Abzüge (Z 9 = 2 × Z 8 im Gesetzestext,
  2010 nicht mehr: 245,30 gegen 2 × 122,80 = 245,60) und der Sprung der Gebühr für Höfe über 1 090 090 Euro sind Zahlenverhältnisse
  im geltenden Text. AGENTS 8a sieht dafür einen Eintrag in `site/fehler/` vor, wenn es sich um einen Fehler des Textes handelt. Der
  Befund spricht bisher nur von „Wortlaut“; das prüfen und entscheiden.

## Geprüft ohne Fund

* **§ 13 Abs 1 Z 1 bis 14 und Abs 2 Z 1 bis 9:** Alle Beträge für Gesetz, 2010 und 2023 gegen den RIS-Text der §§ 13 und 14 (Anmerkungen 1 bis 20) und
  die Verordnungen. Alle Klammergrenzen („über“ ausschließlich, „bis einschließlich“ einschließlich, „je angefangene“ als Aufrundung) stimmen,
  ebenso die Schritte (70, 180, 360, 730, 1 820, 3 630, 7 270 Euro) und die Obergrenze 3 633 640 Euro.
* **§ 14 Abs 1 Z 1 bis 10, Abs 2 (75 vH, § 11 aufgerundet):** richtig; Obergrenze 1 816 820 Euro richtig.
* **§ 12a:** Die Schwelle „weniger als 50 vH“ ist strikt richtig (`hoechstStufen`: `2r < s` zählt nicht). Sie wirkt nur in Z 4, 5, 6, 11,
  12 (§ 13 Abs 1) und Abs 2 Z 4 bis 6, wie der Befund sagt. Die Materialien (RV 760, S. 7, OCR) stützen die Lesart „Steigerungsbetrag =
  Schritt der Bemessungsgrundlage“ (dort im RAT-Teil ausdrücklich so verwendet).
* **§ 7:** 40 Euro richtig; Ausnahme für Teile eines größeren Vermögens richtig.
* **§ 11 und § 23 Satz 2:** Aufrundung auf volle 10 Cent in `vH` (Decke) richtig.
* **§ 19 (min mit § 13), § 21 (Hälfte, §§ 14 bis 17), § 5 Abs 2 (18:00 einschließlich, 8:00 ausschließlich als Lesart gekennzeichnet),
  § 6 (Hälfte nicht unterschritten, aufgerundet):** richtig umgesetzt.
* **Verordnungen 2010 und 2023:** alle 34 Beträge sind vH(120) bzw. vH(130) des Vorstands und stimmen mit den Anmerkungen überein
  (Stichprobe der Sprungstellen: 5 090 Euro, 1 090 090 Euro, 36 340 Euro).
* **Richtung der Theoreme:** `gebuehr13_monoton`, `gebuehr14_monoton`, `mit12a_nie_hoeher`, `landwirtschaft_nie_teurer`, `ersatz_hoechstens_gebuehr`,
  `teilakt_nie_teurer_als_verfahren` entsprechen den Prosasätzen.
* **Rechtssätze und Entscheidungen:** RS0110031, RS0135467, RKL0000125, RES0000064, RES0000086 und der VfGH-Rechtssatz G 27/2014 sind
  wörtlich zitiert (gegen die Rechtssätze im RIS). Die Aussagen über den Entscheidungstext 2 Ob 67/25d (Vermächtnisnehmer,
  Rn [14] und [15]) und 1 Ob 25/98b stimmen. Der VfGH-Satz „relativ moderate stufenweise Erhöhung“ ist wörtlich.
* **Materialien:** Die Zitate aus RV 760 (S. 6 und 7) stimmen mit der OCR überein, die Berichtigung der Z 8 ist richtig wiedergegeben.
* **Fragen und Fall:** Alle Rechenergebnisse (1 394,30; 2 810,80; 202,10; 159,20; 175,70; 192; 585,50 und 55,40; 3 309,40 und 3 629,60;
  4 694,40 und 5 363,30; 1 733,70; 418,30; 731,40; 1 525,80; 2 999,10; 487,60; 3 974,20; 2 564,80; 4 949,40) stimmen mit den Lean-Sätzen.
* **Kernlogik-Gate:** Keine `Bool := true/false` oder `Wertung := .ja/.nein` in Strukturen dieser Dateien; `hof`, `antrag` und die Zeit
  sind Tatsachen-Parameter ohne Default.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 Viertel abgerundet | `unternehmenswert` rundet das Viertel auf (`(wert + 3) / 4`); `unternehmen_viertel` sagt jetzt `w ≤ 4 * unternehmenswert w s`; Beispiel 280,01 Euro Wert, 280 Euro Schulden ergibt 70,01 Euro (`unternehmen_grenze`); Befund und Docstring angepasst. |
| 2.1 Fall rechnet offene Wertung als „kein Zuschlag“ | `rechnung` bekommt die Wertung „gerechtfertigt“ als Eingabe und gibt `Option Nat` aus (`none` bei offener Erhöhung); Sätze für Samstag ohne Verlangen mit `.ja`, `.nein`, `.offen`; Fallprosa angepasst. |
| 2.2 Befund zu Schulden | Startseite und Kopf nennen den Unternehmensabzug (höchstens bis auf ein Viertel). |
| 3.1 § 21 neben § 19 | Im Fall als Lesart gekennzeichnet. |
| 3.2 OGH unter Miterben | Fall und Kopf: entschieden für den Rückgriff gegen einen Vermächtnisnehmer, Miterben sind Lesart. |
| 3.3 Pflichtteilsberechtigte ohne Erbenstellung | Im Docstring von `Rolle.sonstige` als Abweichung vom zitierten Text benannt (offen gelassen, Lesart). |
| 3.4 § 153 ohne Eintragungsvorbehalt | Befund nennt die Bedingung und die offene Klammerung. |
| 4.1, 4.4, 4.5, 4.7 | Doppeltes Wort entfernt; Schlüsselsatz in `site/module.md` ersetzt; „seit der Novelle BGBl I Nr. 111/2007“ statt „seit 2008“; Befund der Startseite angeglichen. |
| 4.2, 4.3, 4.6, 4.8 | Nicht geändert: Docstring von `sockel_mono` bleibt, `aufZehnCent` bleibt als Hilfsfunktion, Abrundung des Ersatzes ist als Lesart gekennzeichnet, zur Z 8/Z 9-Verdopplung siehe den Nachtrag unten (kein Fehler des Textes belegt). |

Nachtrag der Schlussprüfung zu 4.8: Der Ausgangspunkt stimmt nicht. Auch im Gesetzestext ist der Abzug der Z 9 nicht das Doppelte
des Abzugs der Z 8 (204,40 Euro gegen 2 × 102,30 = 204,60 Euro). Der Kopf von `Tarif.lean` sagt jetzt „fast doppelt so hoch“ und nennt
die Beträge; ein Fehler des Textes ist nicht belegt, daher kein Eintrag unter `site/fehler/`.
