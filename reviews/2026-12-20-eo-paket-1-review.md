## Review EO Paket 0 und 1

Danke! Gate: alle Spalten grün. Paket 0 (`reviews/eo-pakete.json`: 26 Pakete, 630 Dokumente, vollständig, ohne Doppelte) ist in Ordnung. Das unabhängige Review hat 11 Befunde, keinen der Klasse 1; bitte als Fix-Commit:

1. **§ 8 Abs 1 Satz 1** – `Bewilligung7.lean:496` `zugUmZug8`: „nicht abhängig“ verneint den Nachweis ausdrücklich → `ausgeschlossen` (wie `nachweisBasiszinssatz8a`), nicht `nichtGeregelt`.
2. **§ 6a Abs 2** – `Zustaendigkeit5b.lean:320/324/328`: „nicht bezüglich aller“ und der Fall „Vollzug aller beim Bewilligungsgericht“: Wortlautfrage ausweisen (Lesart als Eingabe oder `offen`), nicht still `nichtGeregelt`.
3. **Klasse 3**:
   - `abs3_ohne_beweis8` (`Bewilligung7.lean:928`): reine Entfaltung mit wirkungslosem Parameter `w` – streichen oder § 8 Abs 3 wirklich rechnen.
   - `ohneKalender7` (`Bewilligung7.lean:396`): `frist409` (Beginn Rechtskraft) begründen und mit Beispiel testen (Handmutant `| .frist409 .. => true` überlebt).
   - § 1 Z 13 (`Exekutionstitel1.lean:194`): `inhaltNach229BAO` an `AbgEO.Vollstreckbarkeit.Rueckstandsausweis.pruefe` anbinden (Verweis rechnen).
   - `verweis5c_umfang` (`Zustaendigkeit5b.lean:372`) nur Entfaltung; in `gerichte5b` (Z. 151) ist der `if` immer `lage` – vereinfachen.
   - `exekutionsgericht3_und_49` (`Zustaendigkeit3.lean:263`): zwei unabhängige Aussagen; die behauptete Unerheblichkeit des Werts beweisen oder Satz teilen.
   - § 7 Abs 4, § 8, § 10 (`Bewilligung7.lean:433`): Verweise als Eingaben statt gegen `Exekutionstitel1`/`Akt1` gerechnet; `wahl6` (`Zustaendigkeit5b.lean:267`): RS0126599 trägt `ausgeschlossen` nicht für das Gericht der Naturalexekution.
4. **Klasse 4**: Parameternamen in Docstrings in Code-Schrift (`Bewilligung7.lean:359, 367, 372, 376, 580, 596, 665, 729`; `Zustaendigkeit5b.lean:204, 214, 263, 278`).

Nach dem Fix-Commit hole ich den Stand, prüfe die Stellen, lasse das Gate laufen und merge.

<details><summary>Vollständiger Review-Bericht</summary>

# Review EO Paket 1 (PR 1186, Head 15b41c05): §§ 1 bis 15 EO

## Befunde

1. **Klasse 2/3, § 8 Abs 1 Satz 1 (`p8/abs1/satz1`), `Bewilligung7.lean:496`.** `zugUmZug8` gibt nach dem Wortlaut außer bei § 367 stets `nichtGeregelt`, obwohl der Satz das Nachweiserfordernis ausdrücklich verneint („nicht abhängig“); `nachweisBasiszinssatz8a` (Z. ~585) behandelt dasselbe Muster („bedarf es nicht“) als `ausgeschlossen`. Richtig wäre ein einheitlicher Ergebnistyp: das Erfordernis des Nachweises der Gegenleistung ist für die Zug-um-Zug-Exekution im Wortlaut `ausgeschlossen`, die Sichten weichen dann bei § 350 (RS0000267) ab.
2. **Klasse 3, § 8 Abs 3 mit Abs 2 Z 2 Satz 2, `Bewilligung7.lean:928`.** `abs3_ohne_beweis8 (w : Wertung)` trägt den Namen und Docstring „Gilt nach Abs 3 der Verbraucherpreisindex als Schlüssel, entfällt der Beweis“, beweist aber nur `wertsicherung8 1 .verbraucherpreisindex w = some .besteht` per `simp [wertsicherung8]` (Entfaltung, `w` wirkungslos); § 8 Abs 3 (`anspruch8`) kommt im Satz nicht vor, und er ist nicht als „ausgewiesen“ gekennzeichnet. Richtig: als Entfaltung kennzeichnen oder Abs 3 (Schlüssel = VPI) und Abs 2 im Satz verbinden.
3. **Klasse 3, § 7 Abs 2 Satz 2, `Bewilligung7.lean:396` (`ohneKalender7`).** Nur `nachTatsache` gilt als „ohne Kalender“; für `frist409` (Frist ab Rechtskraft/Wirksamkeit, Anfangspunkt nicht kalendermäßig im Titel) ist die Lesart nicht begründet und nicht getestet: Handmutant `| .frist409 .. => true` überlebt (`$MUT/m1.lean`, `lake env lean` Exit 0). Richtig: Lesart ausdrücklich begründen (Rechtskraft wird vom Gericht bestätigt) oder als Eingabe/Lesart führen, und `urkundenbeweis7 (.frist409 ..)` in `urkundenbeweis7_beispiele` testen.
4. **Klasse 2/3, § 6a Abs 2, `Zustaendigkeit5b.lean:320` und `:328` (`zustellung6a`, `trennung6a`).** Abs 2 gilt dem Wortlaut nach, wenn die Voraussetzungen des Abs 1 „nicht bezüglich aller“ Exekutionsmittel vorliegen. Das schließt den Fall ein, dass der Vollzug aller dem Bewilligungsgericht obliegt (Abs 1 für keines erfüllt); das Modell gibt dort `nichtGeregelt` (Zeile 324), ohne die Wortlautfrage im Kopf zu nennen. Richtig: `Zustellung6a.bewilligungsgericht` bzw. `offen`, oder die Lesart ausdrücklich als Spannung/Wortlautfrage anführen (der Test `ersuchen6a_beispiele` pinnt `nichtGeregelt`).
5. **Klasse 3, § 1 Z 13 / § 229 BAO, `Exekutionstitel1.lean:194` (`inhaltNach229BAO`).** Der Inhalt des Rückstandsausweises ist eine freie Wertung; `AbgEO.Vollstreckbarkeit.Rueckstandsausweis.pruefe` (§ 229 BAO, `AbgEO/Vollstreckbarkeit.lean:264ff`) rechnet dieselben Angaben bereits, wird aber nicht angebunden (Doppelung, Verweis nicht gerechnet). Richtig: `inhaltNach229BAO` aus `Rueckstandsausweis.pruefe` ableiten oder einen Abgleichssatz stellen (Name und Anschrift, Zergliederung; die Klausel gehört zur Vollstreckbarkeit).
6. **Klasse 3, `Zustaendigkeit5b.lean:372` (`verweis5c_umfang`) und `:151` (`gerichte5b`).** `verweis5c_umfang` ist eine reine Entfaltung (`simp [gerichte5]`), im Docstring zwar „ausgewiesen“, steht aber im Bericht/Kopf (Bullet „Umfang des Verweises“) wie ein Befund. In `gerichte5b` ist `if lage = buchgericht then buchgericht else lage` immer `lage` (der Bericht nennt den Mutanten gleichwertig); `vollzug5b_lage` beweist damit nur diese Entfaltung. Richtig: `if` streichen (Vollzug = `lage`, Satz 2 im Docstring), Entfaltungssätze nicht als Schlüsselsätze führen.
7. **Klasse 3, § 3 / § 49 JN, `Zustaendigkeit3.lean:263` (`exekutionsgericht3_und_49`).** Der Satz verbindet zwei unabhängige Aussagen (JN-Zuständigkeit über 15 000 Euro und `exekutionsgericht3 .besteht .nein = .besteht`); der Wert `w` wirkt nur im ersten Glied, das zweite ist ein Zahlenbeispiel. „Abweichung von § 49 JN für alle Werte“ ist damit nicht bewiesen, dass der Wert der Forderung für § 3 unerheblich ist. Richtig: Unerheblichkeit zeigen (`exekutionsgericht3` hat keinen Wertparameter; Aussage als Beispiel kennzeichnen) oder Name auf „Beispiel“ ändern.
8. **Klasse 3, § 7 Abs 4/5, § 8 Abs 1, § 10: Verweise als Eingabe, nicht gerechnet.** `Titelart7.p1z13` (`Bewilligung7.lean:433`) ist ein eigener Konstruktor, nicht `Exekutionstitel1.Akt1` (`zahlungsauftragAbgaben`/`rueckstandsausweis`); `Beweis10` (§ 10) und `Exekutionsart8` verweisen auf §§ 7, 8, 9, 350, 367 ohne Rechnung gegen diese Definitionen (`urkundlichErbringbar` ist Eingabe). Zumindest bei § 7 Abs 4 ist ein Abgleich mit `Akt1` ohne Mehraufwand möglich.
9. **Klasse 3, § 6 Rechtsprechung, `Zustaendigkeit5b.lean:267` (`wahl6`).** Nach RS0126599 ist für die Kostenforderungsexekution neben einer Naturalexekution `ausgeschlossen`, die Definition gibt `ausgeschlossen` aber für jedes Gericht `g` der Liste, auch für das Gericht der Naturalexekution selbst. Richtig: nur für Gerichte, die ausschließlich wegen der Kostenexekution zuständig wären.
10. **Klasse 4, Parameternamen in Prosa ohne Code-Schrift in Docstrings:** `Bewilligung7.lean:359` („tage“), `:367`/`:372`/`:376` („Tag tag“), `:580` („basisBp“), `:596` („x“), `:665` („anzahlLeistungen“, „gewuenscht 0“), `:729` („entscheidet die Eingabe unabhaengig“), `Zustaendigkeit5b.lean:204`, `:214`, `:263`, `:278` („g“, „zustaendig“). Richtig: in Code-Schrift oder umformulieren.
11. **Klasse 4, Umfang gelesener Rechtsprechung:** `Exekutionstitel1.lean` (Kopf, Abschnitt Rechtsprechung): zu § 1 nur 10 von 171 Treffern gelesen (ehrlich benannt, aber 161 ungelesen). Kein Fehler, ein Rest für spätere Pakete.

Nicht beanstandet (geprüft): § 11 fehlt im Zwischenspeicher/EO.json (kein Dokument im RIS, `site/gesetze/EO.json` kennt es nicht), das Modul führt § 11 folgerichtig nicht.

## Werkzeuge

* `stellen --streng`: Exekutionstitel1 21/21 Absätze, 22/22 Sätze, 0 Fehler, 0 Warnungen; Zustaendigkeit3 7/7, 11/11, 0/0; Zustaendigkeit5b 11/11, 15/15, 0/0; Bewilligung7 16/16, 28/28, 0/0.
* `@nicht-modelliert`: nur `p7/abs5/satz2` (Bewilligung7.lean:279), RIS-Anmerkung zum aufgehobenen Abs 6, kein Normtext: trägt. Keine Rechenregel „nur zitiert“. In den drei anderen Modulen keine.
* `hinweise`: alle vier Module 0 Fehler, 0 Hinweise (Rechtssatz-Zitate geprüft: 20, 21, 11, 84; 0 nicht prüfbar).
* `mutiere`: Bericht der Agenten gelesen (Modulköpfe, nicht neu gelaufen): Exekutionstitel1 130 Mutanten, 111 gültig, 73 getötet, 38 überlebt (29 durch die gestrichene Hilfsfunktion, 9 gleichwertig kommutativ), Nachlauf 0 überlebt; Zustaendigkeit3 46/34/34/0; Zustaendigkeit5b 57/34/32/2 (beide gleichwertig, plus 1 gleichwertiger Handmutant in `gerichte5b`, Hinweis auf Befund 6); Bewilligung7 169/136/125/11 (alle gleichwertig, begründet). Die Zahlen sind in sich stimmig. Handmutanten für Definitionen ohne Killer sind genannt. Unbehandelt: `ohneKalender7` für `frist409` (Befund 3).

## Satz für Satz

* § 1 Satz 1 und 2, Z 1 bis 18: in Ordnung (Voraussetzungen je Ziffer, Z 1 Kleene-„oder“, Z 2 Alternative, Z 4 und, Z 5 Notar offen, Z 7 beide Lesarten, Z 14 Überweisung). Befund 5 (BAO).
* § 1 Fristen Z 2 bis 4 (`fristOhneBehelfAbgelaufen1`): Richtung ≤/< stimmt (Ende gilt als noch offen, Behelf am Fristende rechtzeitig, vor Zustellung `none`); vier Wochen für Aufkündigung gegen `ZPO.Aufkuendigung560.einwendungsfristEnde562` (28 Tage) bestätigt; Verweise rechnen gegen ZPO-Module.
* § 2 Abs 1 und 2: in Ordnung (Z 1 bis 10 und 12 bis 15; Abs 2 alle Akte).
* § 3: in Ordnung; Befund 7 (Satz zu § 49 JN).
* § 4 Abs 1 und 2 Satz 1 bis 3: in Ordnung (Abs 1 vor Abs 2, Belegenheit der Geldforderung nach § 66 JN über `allgemeineGerichtsstaende`).
* § 5 Abs 1 bis 3, § 5a Satz 1 bis 3: in Ordnung (notwendige Bedingung bei „nur dann“ und Satz 2 mit Eignung; Verteilungsverfahren `ausgeschlossen`).
* § 5b Abs 1, 2, § 5c Abs 1 bis 3: in Ordnung; Befund 6.
* § 6: in Ordnung; Befund 9. Historischer Eintrag `NOR12038075` (Fassung 1. 10. 1995 bis 30. 6. 2021, im Zwischenspeicher `.ris-cache/NOR12038075.txt` gelesen): begründet, alte Z 2 „mehrerer Exekutionsarten“ entspricht heutigem Z 1 „mehrere Exekutionsmittel“; in `stand/EO-10001700.json` als `historisch` geführt.
* § 6a Abs 1 bis 3: Abs 1 und 3 in Ordnung; Abs 2 Befund 4.
* § 7 Abs 1: in Ordnung (notwendige Bedingung, § 308a Abs 5 mit § 292g). Abs 2 Satz 1: in Ordnung (Rahmen statt Ein-Tag-Annahme, Verweis auf `ZPO.Urteilsinhalt404.leistungsfristEndeOffen`, `Raeumungsfrist573`); Satz 2: Befund 3. Abs 3 bis 5: in Ordnung; Befund 8.
* § 8 Abs 1: Befund 1. Abs 2 und 3: in Ordnung in der Rechnung (Schwelle „übersteigen“ = strikt größer, `anspruch8_schwelle`), Befund 2 zum Satz.
* § 8a: in Ordnung (Lesarten, UGB-Abgleich `zinsen8a_wie_456UGB`).
* § 9: in Ordnung. § 10: in Ordnung (Sichten, Klage nur bei erfassten Beweisen); Verweise Befund 8. Abfindung (`abfindung12`, Zeile 699) übernimmt `ZPO.Urteilsinhalt404.exekutionAufAbfindungsleistung` (RS0001415 unter § 12 und § 410 ZPO geführt); die Konstante ist `ausgeschlossen`, `abfindung12_*` im Satz `wahlrecht12_sichten` festgenagelt: trägt.
* § 12 Abs 1 und 2, § 13, § 14, § 15 Satz 1 und 2: in Ordnung („kann“ ohne Umkehrschluss, „nur“ als notwendige Bedingung, „sobald“ und „solange“ als Annahme dokumentiert).

## Eigene Mutanten

* `Bewilligung7.lean:398` (Kopie `$MUT/m1.lean`): `ohneKalender7` mit `| .frist409 .. => true` ergänzt: `lake env lean` Exit 0, überlebt (Befund 3).
* `Zustaendigkeit5b.lean:324` (Kopie `$MUT/m2.lean`): `zustellung6a` für `alleBeimBewilligungsgericht` auf `.bewilligungsgericht`: getötet (`ersuchen6a_beispiele`, Test pinnt die Annahme, Befund 4).

## Paket 0

* `reviews/eo-pakete.json`: 26 Pakete, 630 Dokumente, vollständig und ohne Doppelte; Reihenfolge und Inhalt stimmen mit `site/gesetze/EO.json` (631 Einträge, `§ 0` ausgenommen, Kopfzahl 631) überein. Grenzen an Gliederungswechseln bei den Paketen 2, 3, 4, 6, 7, 9, 13, 16, 18, 19, 20, 22 bis 26; Pakete 5, 8, 10 bis 12, 14, 15, 17 und 21 teilen eine Einheit nach Größe (20 bis 33 Dokumente): vertretbar, Titel nennen die Paragraphenbereiche.
* `site/gesetze/EO.json`: Format wie die anderen Gliederungsdateien, Überschriften und `g`-Stufen vorhanden (Erzeugung mit `tools/gesetze_gliederung.py` laut Bericht, nicht von mir neu abgeholt); `liste.json`: Eintrag EO angehängt, JSON gültig. `AustrianLawLean.lean` (4 Importe) und `site/module.md` (4 Zeilen) ergänzt. Satznamen in den Modultabellen: alle 25 Namen genau einmal als `theorem` über AustrianLawLean; keine Zählsätze.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Gate, kein Vollbau, keine RIS- oder offenesrecht-Abfragen, kein neuer `mutiere`-Lauf (Mutationsberichte der Agenten gelesen, zwei Handmutanten). Nicht geprüft: Gesamtfassung der Rechtssätze zu § 1 (161 Treffer ungelesen) gegen den Text; die Gliederungsdatei `EO.json` nicht neu abgeholt; Hausregel „Gericht bei Nicht-OGH-Rechtssätzen genau“ nur an LG Eisenstadt, LG ZRS Wien und LG ZRS Graz stichprobenartig (dort in Ordnung). Keine Rechtsauskunft.

</details>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

