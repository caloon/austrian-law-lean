# Review PR #957 (caterpillr): Allaussagen statt Einzelwerte, Kärntner Gemeindegrund-Benützungsabgabe, Landesumlage und Bezirksumlage

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den vier Reviews des Autors
(`reviews/2026-12-13-ggbg-abgabe-allaussagen.md`, `…landesumlagen-allaussagen.md`, `…ggbg-landesumlagen-pr.md`, `…ggbg-landesumlagen-gemini.md`; zur Kenntnis genommen, nicht übernommen).
Stand: Branch `pr957` (mit `main` aktuell), Unterschied `git diff main...pr957`: neu `GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean`, `LandesAbg/UmlagenAllaussagen.lean`, `Fragen/Gemeindegrundabgabe.lean`, `Fragen/Landesumlagen.lean`,
vier Reviews des Autors; geändert `AustrianLawLean.lean` (vier Importe), `site/build.py` (zwei Einträge in `FRAGEN_GRUPPE`), `site/module.md` (zwei Zeilen). Unter `AustrianLawLean/` wird keine bestehende Zeile geändert.
Kein `sorry`, `axiom`, `native_decide`, kein neues `structure` (`verify/kernlogik.py`: 1 457 von 1 457, 0 harte Verstöße, eine alte Warnung `KMG/Prospektverfahren.lean:169`).

Gesetzestext frisch aus dem RIS (`tools/ris.py`, Fassung 13. 12. 2026, Abfrage mit dem Fassungsdatum 1. 1. 2027 liefert bei K-GGBG und Oö. Landesumlagegesetz 2008 dieselben Dokumentnummern):
K-GGBG §§ 1 bis 3 (`LKT12000051`, `LKT40009269` ab 1. 1. 2014, `LKT40005896` ab 30. 11. 2010; Gesetzesnummer 10000019), Oö. Landesumlagegesetz 2008 §§ 1, 2 (`LOO40017421` ab 1. 1. 2017, `LOO40008433`),
Oö. Bezirksumlagegesetz 1960 §§ 1 bis 5 (`LOO40022455`, `LOO12000416`, `LOO40022456`, `LOO12000418`, `LOO12000419`), K-LUG §§ 1 bis 3 (`LKT40020081` bis 31. 12. 2028, ab 2029 `LKT40020083` nur Abs 1 und 2 mit 7,0 vH),
FAG 2024 § 7 (`NOR40258535`, laut RIS gültig 1. 1. 2024 bis 31. 12. 2028), § 16 (`NOR40261443`), § 33 (`NOR40258562`), Burgenländisches Landesumlagegesetz §§ 2, 3 (`LBG40026263`, `LBG40027466`), Salzburger ALHG 2018 § 36 (`LSB40020584`).
Rechtsprechung: `ris.py judikatur --suchworte "Landesumlage"` beim VfGH (drei Rechtssätze: A31/04, A5/01, A6/83, gelesen), beim VwGH kein Treffer; „Bezirksumlage“ beim VfGH kein Treffer; `ris.py judikatur "Oö. Bezirksumlagegesetz 1960"`, `"FAG 2024 §7"`, `"K-LUG"` beim VfGH je 0 Treffer;
zum K-GGBG die Abfragen im Kopf von `Gemeindegrundbenuetzung` (VfGH, VwGH, LVwG je 0); „Benützungsabgabe“ beim VfGH (11 Treffer, durchgesehen) mit einem einschlägigen Rechtssatz, VfGH G152/06 ua zum Tiroler Gebrauchsabgabegesetz (gelesen).

## Gesamturteil

**Committen: ja**, mit den Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, drei der Klasse 3, fünf der Klasse 4, alle bearbeitet, ganzes Gate grün, siehe unten).
Die Sätze sind echte Allaussagen (`omega`, `simp`, `cases`, Induktion über Listen, `Nat.div_*`-Lemmata; `decide` nur in `example`, Beispielsätzen und Fragen); Zahlen, Richtungen und Grenzen stimmen mit dem RIS-Text und sind nachgerechnet.
Reine Auflösungen von Definitionen (`imRahmen_gdw`, `erfasst_gdw`, `hebesatz_ohne_verordnung_gdw`, `hebesatz_mit_verordnung`, `faelligkeit_folgejahr`) sind im Docstring als solche ausgewiesen.
Beanstandet wurde: ein falsch wiedergegebenes Wortlautzitat (das der Autor als Fehlalarm von `zitate.py` abgetan hat), das Wort „für jedes Jahr“, das ohne Jahresgrenzen mehr behauptet, als das Gesetz hergibt, und zwei übersehene Rechtssätze des VfGH.
Zwei Lücken der Sätze (Grenzjahre Burgenland, Schranke des Kärntner Satzes) waren mutationsgetestet nicht gedeckt und sind mit Beispielen geschlossen.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 3 | gekennzeichnet (Modelle bleiben, Issue-Kandidaten) |
| 4 Kleinere Unschärfe | 5 | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

* **K-GGBG:** § 1 Abs 1 („mit mehr als 50 vH der Anteile bzw. des Kapitals beteiligt“) stimmt mit `istGemeindeunternehmen` (`500 < Promille`); § 2 Abs 1 (6 v.H. der Bemessungsgrundlage, Pauschalvereinbarungen zulässig) mit `hoechstsatzPromille = 60`, `imRahmen`, `pauschaleImRahmen`;
  § 2 Abs 2 (31. Jänner des nachfolgenden Jahres) mit `faelligkeit`; § 3 Abs 2 (Durchleitung) mit `durchleitung` als Lesart (derselbe Hundertsatz). Nachgerechnet: 33 Promille bei 1 001 Cent = 33,033 Cent, Abgabe 33; 60 Promille bei 16 Cent = 0,96, bei 17 Cent = 1,02 Cent;
  Pauschale 1 Cent bei 17 Cent Nettoerlös (100 ≤ 102, rund 5,88 v.H.) im Rahmen, bei 16 Cent (100 > 96, 6,25 v.H.) nicht; 61 Promille bei 984 Cent = 60,02 (Abgabe 60, 6 000 > 5 904), bei 1 001 Cent = 61,06 (6 100 > 6 006), bei 100 Cent = 6,1 (6 = genau 6 v.H.);
  50 Promille bei je 10 Cent: getrennt 0 + 0, zusammen (20 Cent) 1 Cent. Keine Änderung der Fassung: § 2 gilt seit 1. 1. 2014, § 3 seit 30. 11. 2010, die Fassung ab 1. 1. 2027 hat dieselben Dokumente.
  **Fehler (Klasse 4, siehe 4.1):** Das Zitat zu § 3 Abs 2 im Kopf lautete „die Abgabe ist auch für diese Benützungen zu entrichten“; der Wortlaut ist „ist die Abgabe auch für diese Benützungen zu entrichten“ (Stellung von „ist“). `tools/zitate.py` hatte das gemeldet; der Autor
  hat es in `reviews/2026-12-13-ggbg-landesumlagen-pr.md` und `…gemini.md` als Zeilenumbruch-Fehlalarm erklärt, das war es nicht.
* **Landesumlage:** § 7 FAG 2024 („nicht übersteigen“, 7,66 %, `b * 10000 ≤ ea * 766` inklusive) stimmt; Burgenland § 2 (7,6 % für 2024 bis 2028), Kärnten § 1 Abs 2 und 3 K-LUG (7,0 vH, Verminderung 2025 bis 2028 um 40, 30, 20, 10 vH, danach 7,0 vH; 700 · (100 − v) / 100 = 420, 490, 560, 630),
  Oö. § 1 Abs 2 Landesumlagegesetz 2008 (6,93 % zuzüglich 3 Mio. Euro „bis zum Jahr 2043“, Lesart: 2043 eingeschlossen), Salzburg, Steiermark, Tirol, Vorarlberg wie im Kopf von `Umlagen`. Schwelle Oö.: 3 · 10¹² / 73 = 41 095 890 410,96, kleinste ganze Zahl 41 095 890 411 Cent (410 958 904,11 Euro);
  Unterschreitung nachgerechnet: 73 · 41 095 890 273 + 9 999 = 2 999 999 999 928 < 3 · 10¹²; 41 095 890 411 − 41 095 890 273 = 138 Cent. Rundungsfolge 288 (im Rahmen), 289 bis 300 (darüber), 301 (im Rahmen): (693 · Betrag) mod 10 000 = 9 584, 277, 8 593 gegen die jeweils nötigen 8 976, 8 903, 8 027.
  Bezirksumlage: § 3 Abs 2 („höchstens 25 v.H. der Berechnungsgrundlage“), Abs 4 (Verordnung bei „unbedingt notwendigem Bedarf“) stimmen; 25 v.H. von 4 · 10⁹ Cent = 10⁹ (ein Viertel), 26 v.H. = 1,04 · 10⁹.
  Befristung: § 7 FAG 2024 gilt nach RIS nur bis 31. 12. 2028, K-LUG § 1 Abs 3 läuft mit Ablauf des 31. 12. 2028 aus (Art. X Abs 4 LGBl Nr 96/2024); beides ist im Kopf von `Umlagen` genannt.
* **Rechtsprechung (Vorbehalte nachgetragen, siehe 3.2):**
  * VfGH 6. 12. 2001, A5/01 (ECLI:AT:VFGH:2001:A5.2001), Rechtssatz zu § 3 Abs 2 F-VG 1948 iVm § 21 Abs 1 FAG 1967: eine Umlageberechtigung der Länder, „die sich nicht mehr an einem durch sonstige Einnahmen nicht gedeckten Bedarf orientiert“; die Rechtslage lasse die Erhebung
    der Landesumlage „unabhängig davon zu, ob nun der finanzielle Bedarf der beklagten Partei durch sonstige Einnahmen gedeckt ist oder nicht“. Das stützt das Modell der Landesumlage (keine Bedarfsprüfung); es trennt sie von der Bezirksumlage, deren Gesetz den Bedarf ausdrücklich nennt (§ 1 Abs 1: „zur Bestreitung des durch sonstige Einzahlungen nicht gedeckten Finanzbedarfes“, § 3 Abs 4: „unbedingt notwendigen Bedarf“).
  * VfGH 3. 3. 2007, G152/06 ua (ECLI:AT:VFGH:2007:G152.2006), Rechtssatz zum Tiroler Gebrauchsabgabegesetz idF LGBl 110/2002: Die Tiroler Gebrauchsabgabe „bemisst sich nach den Entgelten für die von diesen Unternehmen erbrachten Leistungen (somit am Umsatz); sie darf 6 v H der Bemessungsgrundlage nicht übersteigen“,
    ein Ausmaß, das „noch verhältnismäßig“ sei; auch die Einbeziehung nicht gemeindeeigener Versorgungsunternehmen verstoße nach dem Leitsatz nicht gegen die Verfassung. Betrifft ein anderes Land und ein anderes Gesetz, entscheidet weder die Pauschale noch die Bemessungsgrundlage der Durchleitung nach § 3 Abs 2 K-GGBG; als Analogie gekennzeichnet, im Kopf nachgetragen.
  * A31/04 (Oö. Landesumlagegesetz 2001) und A6/83 (Vorarlberg): im Kopf von `Umlagen`; sie betreffen die Finanzkraft als Verteilungsmaßstab, nicht die Rundung und nicht die Summe der Anteile.
* **`zitate.py`:** auf den vier Dateien nach den Änderungen fünf Meldungen, alle ohne Befund: die vier zitierten Stellen aus Rechtssätzen und eine aus dem Oö. Bezirksumlagegesetz § 1 Abs 1 (die Datei hat die Norm nicht im Cache) sind gegen den RIS-Text (`ris.py … --text`) einzeln geprüft und wörtlich vorhanden;
  die Teilzitate „im Verhältnis ihrer Finanzkraft“ stehen wörtlich in Burgenland § 3 Abs 1 und Salzburg § 36 Abs 2. Das Zitat zu § 3 Abs 2 K-GGBG ist nach der Berichtigung nicht mehr gemeldet. (Das Skript hat keine Dokumente für Rechtssätze; Ausgang 1 ohne Fehler im Wortlaut.)

## Achse 2: Prosa gegen Lean-Satz

Alle Sätze beweisen, was ihr Docstring sagt; Richtungen mit Zahlen in beide Richtungen gegengerechnet. `abgabe_scharf` (Abgabe nie über dem genauen Betrag, weniger als einen Cent darunter), `abgabe_null_gdw`, `abgabe_ueber_rahmen` (Voraussetzung `0 < k`, `60 < s`, positives Vielfaches von 1 000 Cent hinreichend, nicht notwendig),
`pauschale_gdw_hoechstabgabe` (100 p ≤ 6 n gdw p ≤ ⌊60 n / 1000⌋), `durchleitung_getrennt_gemeinsam` (getrennt ≤ gemeinsam ≤ getrennt + 1), `erfasst_beteiligung_scharf` (501), `satz_hoechstens`, `kaernten_satz_nicht_fallend` (schwach), `ooe_ab_schwelle_im_rahmen`, `ooe_unter_schwelle_ueber_rahmen`
(Schranke 73 · Betrag + 9 999 < 3 · 10¹², die Schranke ist ganzzahlig nicht verbesserbar: Gleichheit hat keine ganzzahlige Lösung, Mutant mit `< 3 000 000 000 001` überlebte als äquivalent), `ooe_rundung_nicht_monoton`, `anteile_summe_hoechstens` und `anteile_rest_hoechstens` (höchstens n − 1 Cent übrig) stimmen.
Die nicht-trivialen Hypothesen sind erfüllbar (Beispiele in jedem Fall). `kaernten_satz_nicht_fallend` trägt die Hypothese `_h2025 : 2025 ≤ j` ohne Verwendung (für j < 2025 ist im Modell kein Satz gelesen, die Hypothese `ha` widerspricht selbst); harmlos, aber nur Beschreibung, keine Voraussetzung.
Die Auflösungen von Definitionen sind im Docstring ausgewiesen (siehe Gesamturteil). `satz_hoechstens` und `satz_im_rahmen_jedes_jahr` prüfen die Tabelle von `landesumlageSatz` für alle Jahre gegen 7,66 %; sie sagen nichts über das Gesetz, das nur ein Zeitfenster hat (3.1).

## Klasse 3

### 3.1 „Für jedes Jahr“ ohne Jahresgrenzen (behoben: gekennzeichnet)

Der Kopf (erster Punkt), `satz_im_rahmen_jedes_jahr`, `umlage_ohne_festbetrag_im_rahmen` und `frage_tirol_rahmen` sagten, jeder gelesene Satz liege „für jedes Jahr“ im Rahmen; vermerkt war nur die Befristung des FAG 2024 ab 2029.
Das Modell hat für Oberösterreich (Gesetz erst ab 1. 1. 2017), Salzburg, Steiermark und Tirol aber weder nach unten noch nach oben eine Jahresgrenze, und § 7 FAG 2024 gilt nach dem RIS nur vom 1. 1. 2024 bis 31. 12. 2028 (`NOR40258535`). „Jedes Jahr“ heißt im Modell: jede natürliche Zahl, für die `landesumlageSatz` einen Satz liefert.
Geändert: Kopf (Vorbehalt samt Erklärung, dass die Sätze die Tabelle prüfen, nicht die Gesetzeslage) und Antwort der Tirol-Frage; kein Satz geändert (Issue-Kandidat 1).

### 3.2 Rechtsprechung übersehen: VfGH A5/01 und G152/06 ua (behoben: Vorbehalt nachgetragen)

* `UmlagenAllaussagen.lean` nannte „keine eigene“ Rechtsprechung und verwies auf A31/04 und A6/83 im Kopf von `Umlagen`; der Rechtssatz A5/01 (siehe oben) fehlte. Er bestätigt, dass die Landesumlage nicht an einen Bedarf gebunden ist, wie das Modell sie rechnet, und stellt die Bezirksumlage ab (dort ist der Bedarf im Wortlaut). Nachgetragen im Kopf (Rechtslage 1997 bis 2001, kein Satz zum FAG 2024).
* `GemeindegrundbenuetzungAllaussagen.lean` sagte „Keine“; zu einem Landesgesetz mit demselben Rahmen von 6 v H des Umsatzes und der Einbeziehung nicht gemeindeeigener Unternehmen liegt VfGH G152/06 ua vor. Nachgetragen als Analogie mit Vorbehalt (andere Rechtsnorm, entscheidet keine der offenen Fragen des Moduls).
* `site/module.md`: beide Zeilen nennen die Rechtsprechung (K-GGBG: keine, Analogie Tirol; Umlagen: dort, dazu A5/01).

### 3.3 Aufteilung nach Finanzkraft: Wortlaut genauer (behoben)

Der Kopf sagte, das Gesetz sage nur „richtet sich nach deren Finanzkraft“. Das gilt für Oberösterreich (§ 2) und Kärnten (§ 2 Abs 1 K-LUG); das Burgenländische Landesumlagegesetz § 3 Abs 1 („im Verhältnis ihrer Finanzkraft aufgeteilt“) und das Salzburger ALHG 2018 § 36 Abs 2 („im Verhältnis ihrer Finanzkraft des Vorjahres“) sagen es ausdrücklich.
Die Lesart des Modells bleibt: Bruchteil der Summe aller Finanzkräfte und Abrundung je Gemeinde. Im Kopf getrennt.

## Klasse 4

1. **Falsches Wortlautzitat (K-GGBG § 3 Abs 2):** „die Abgabe ist auch …“ statt „ist die Abgabe auch für diese Benützungen zu entrichten“; berichtigt.
2. **`abgabe_scharf` (Name „scharf“):** Das bestehende Beispiel (33 Promille, 1 001 Cent) liegt mitten im Bereich und zeigt nicht, dass die Schranke erreicht wird. Neu: `example` (1 Promille: 2 000 Cent geben 2, 1 999 Cent geben 1, es fehlen 999 Tausendstel Cent).
3. **Nicht modelliert (Bezirksumlage):** Der Hebesatz ist eine ganze Zahl v. H. (24,5 v. H. ist nicht darstellbar), die Bezirksumlage trifft nicht die Städte mit eigenem Statut (§ 1 Abs 1), der Hebesatz ist im Kalenderjahr nur einmal änderbar (§ 3 Abs 3), der Bedarf (§ 1 Abs 1, § 3 Abs 2 Satz 2, Abs 4) ist keine Eingabe. Ergänzt.
4. **Beispiele ohne Schranke:** `ktnSatz_hoechstens` (≤ 700) hatte kein Beispiel, das die Schranke trifft (Mutant `≤ 701` überlebte); `example` mit `ktnSatz 0 = 700`.
5. **`site/module.md`:** siehe 3.2. `site/build.py` ist richtig (beide Fragen-Dateien stehen in `FRAGEN_GRUPPE` mit Gruppe 5, wie `Kammerumlagen`).

## Neue Sätze und Beispiele (Lücken der Mutationstests)

* `LandesAbg/UmlagenAllaussagen.lean`: Beispiel Burgenland (2024 und 2028 mit 760, 2023 und 2029 nicht gelesen, `satzImRahmen … 2029 = none`); überlebt hatten fünf Mutanten der Grenzjahre in `landesumlageSatz` (`2025 ≤ jahr`, `jahr ≤ 2027`, `jahr ≤ 2029`, `<` statt `≤` an beiden Grenzen), die kein Satz und kein Beispiel des Moduls `Umlagen` traf.
  Beispiel Kärnten `ktnSatz 0 = 700`, 2028 = 630, 2029 = 700.
* `GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean`: Beispiel zur Schranke von `abgabe_scharf`.

## Mutationstest

Kopien im Scratchpad (`pr957/Gf.lean`, `pr957/Uf.lean`: Altmodul, Allaussagen und Fragen zu einer Datei zusammengesetzt, Stand nach den Änderungen), Lean nur über `tools/begrenzt.sh` (5 GB), Kontrolllauf je Datei grün (Exit 0), nie im Arbeitsbaum.
Mechanisch (`mech.py`: Zahlen ±1, ≤/<, ≥/>, ∧/∨, &&/||, true/false, +/−, `min`/`max`, `some true`/`some false`; nur in `def`, Satzaussagen und `example` außerhalb von Beweisen), dazu Hand-Mutanten
(Aufrunden statt Abrunden bei Abgabe, Durchleitung, Umlage, Bezirksumlage, Anteil; anderer Satz bei Durchleitung; Pauschale `<`, 5 v.H., ohne 100; Gemeindeunternehmen `≤`, `&&`, ohne eigen; Art ohne Verkehr oder ohne Versorgung; Rahmen `<`, `none` als `some`; Fälligkeit Februar, gleiches Jahr;
Kärntner Verminderung falsch, Jahre vertauscht, 2029 verschoben; Burgenland Jahre und Satz; Oö. Satz, Festbetrag für andere Länder, Jahresgrenze 2043, Betrag; `imFagRahmen` `<` und umgekehrt; `none` als „im Rahmen“; Hebesatz `<`, `&&`, 26, ohne Verordnung; Anteil umgekehrt, Summe 0; Finanzkraft-Schlüssel).

| Modul | mechanisch getötet / gesamt | davon nur PR-Teil (Allaussagen und Fragen) | Hand-Mutanten |
|---|---|---|---|
| K-GGBG (`Gemeindegrundbenuetzung` + Allaussagen + Fragen) | 297 / 541 | 208 / 406 | 19 von 19 |
| Umlagen (`Umlagen` + Allaussagen + Fragen) | 472 / 783 | 231 / 438 | 38 von 39 |
| Summe | 769 / 1 324 | 439 / 844 | 57 von 58 |

Überlebende (erklärt):
* **Kein Mutant in einer `def` der zwei Altmodule überlebt**, bis auf einen äquivalenten: `landesumlageSatz` Kärnten `2029 ≤ jahr` → `2028 ≤ jahr` (der Fall `jahr = 2028` wird vorher abgefangen). Beim Hand-Mutanten `ktnSatz` mit `(700 · (100 − v) + 99) / 100` ist 700 · (100 − v) ein Vielfaches von 100, äquivalent.
  Vor den neuen Beispielen überlebten die Burgenländer Grenzjahre (fünf mechanische Mutanten, ein Hand-Mutant `jahr ≤ 2029`); jetzt getötet.
* **Plateau-Werte in `example`, Beispielsätzen und Fragen** (K-GGBG 142, Umlagen 150 mechanische Mutanten mit ±1): Beträge weit über oder unter der Schwelle (`pauschaleImRahmen 12 500 000 …`, 2 Mrd. Euro, Jahreszahlen 2025/2027 statt 2026, 41 095 890 301 ± 1 und 41 095 890 288/289 ± 1 außerhalb der Randwerte),
  `abgabe hoechstsatzPromille 200 000 001` (12 000 000,06 abgerundet). Die Schwellen selbst tötet jeweils ein Satz oder ein Randbeispiel (60 und 61 Promille, 1 000 Cent, 16 und 17 Cent, 500 und 501 Promille, 12 000 000 und 12 000 001 Cent, 41 095 890 273 und …411, 2043 und 2044, 25 und 26 v.H.).
* **Schwächende Mutanten in Satzaussagen** (∧ → ∨ 37 und 37; ≤ → < in Hypothesen und `<` → `≤` in Schlüssen; größere Konstanten in Schranken wie `ktnSatz v ≤ 701`, `abgabe_scharf` mit 999 oder 1 001, `bezirksumlage … * 3 ≤ g`, `ooe_ab_2044_im_rahmen` mit `2045 ≤ j`): die Aussage bleibt wahr, nur schwächer. Das Gegenstück zeigen die Beispiele an den Rändern (neu `ktnSatz 0 = 700`, `abgabe 1 1999`).
* **`ooe_unter_schwelle_ueber_rahmen` mit `< 3 000 000 000 001`:** die Gleichung 73 · Betrag + 9 999 = 3 · 10¹² hat keine ganzzahlige Lösung (3 · 10¹² − 9 999 ist nicht durch 73 teilbar), also äquivalent in `Nat`.
* **Bool-Mutanten in Beispielen** (`erfasst .versorgung true 501`, `.sonstige` zweimal gleich): kein Verlust, `erfasst_gdw` deckt es für alle Eingaben.

## Gate

Mit Exit-Code (Lauf nach allen Änderungen an Lean-Dateien und `site/module.md`; danach wurde nur diese Review-Datei geschrieben):
`tools/begrenzt.sh lake build AustrianLawLean --wfail` Exit 0 (2 993 Aufträge), `verify/check_sources.sh` 0, `lake env lean verify/Axioms.lean` 0 (nur `propext`, `Classical.choice`, `Quot.sound`), `python3 verify/test_ris.py` 0, `verify/check_snapshots.sh` 0,
`verify/check_links.sh` 0, `python3 verify/kernlogik.py` 0 (1 457 von 1 457, 0 harte Verstöße), `verify/check_seitengroesse.sh` 0 (`site/befunde.md`, `site/faelle.md` unverändert), `tools/dot_export.sh --pruefen` 0.
`python3 tools/zitate.py` auf den vier Dateien: Ausgang 1 mit den fünf oben erklärten Meldungen (Rechtssätze und nicht gecachte Norm; Wortlaut einzeln gegen `ris.py` geprüft), keine Meldung zu einem Normzitat im Kopf.

## Geänderte Dateien

* `AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean` (Zitat § 3 Abs 2, Rechtsprechung VfGH G152/06 ua, Beispiel zu `abgabe_scharf`)
* `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean` (Vorbehalt Jahresgrenzen, Rechtsprechung A5/01, Aufteilung nach Finanzkraft, „Nicht modelliert“, drei Beispiele)
* `AustrianLawLean/Fragen/Landesumlagen.lean` (Antwort Tirol)
* `site/module.md` (zwei Zeilen: Rechtsprechung)
* `reviews/2026-12-13-pr957-gemeindegrund-umlagen.md` (diese Datei)

Nicht angefasst: `site/befunde.md`, `site/faelle.md`, `PLAN.md`, `paper/`, `CORRECTIONS.md`, `stand.json`, `AustrianLawLean/GemeindeAbg/Gemeindegrundbenuetzung.lean`, `AustrianLawLean/LandesAbg/Umlagen.lean`, `site/build.py`.

## Issue-Kandidaten

1. **Landesumlage: Jahresgrenzen der gelesenen Sätze und Nachfolge des FAG 2024** (Erweiterung, kein Fehler): `landesumlageSatz` hat für Oberösterreich, Salzburg, Steiermark, Tirol keine Jahresgrenze; § 7 FAG 2024 gilt 2024 bis 2028 (§ 33 Abs 2 FAG 2024: vorläufige Weitergeltung bis zur Neuregelung, Lesart);
   K-LUG § 1 Abs 2 verweist selbst auf das FAG 2024. Vorschlag: Stichtage in `landesumlageSatz` und in den Sätzen (`2024 ≤ j ∧ j ≤ 2028`), Rahmen nach 2028 als `none`. Sinnvoll, wenn das FAG-Nachfolgegesetz kundgemacht wird. Titel etwa „Landesumlage: Jahresgrenzen und Befristung des FAG 2024 § 7 modellieren“, Label `enhancement`, `modellarbeit`.
2. **K-GGBG § 2 Abs 1 und § 3 Abs 2: Pauschale über 6 v.H.? Bemessungsgrundlage der Durchleitung?** Die zwei Fragen stehen im Kopf von `Gemeindegrundbenuetzung` („Frage für ein Issue“) und noch nicht als Issue; neu: VfGH G152/06 ua (Tiroler Gebrauchsabgabegesetz, 6 v H des Umsatzes, Vermeidung der Doppelbesteuerung der Netznutzungsentgelte) als Analogie und Wegweiser; Label `question`, `help wanted`, `rechtsfrage-offen`. Fundstelle, die helfen würde: Materialien des Kärntner Landtags zu LGBl Nr 85/2013 oder Entscheidung des Kärntner Landesverwaltungsgerichts.
3. **Oö. Bezirksumlage: Berechnungsgrundlage und Bedarf** (Erweiterung): § 3 Abs 1 (Aufkommen an Grundsteuer zu 500 v.H., Kommunalsteuer, Getränkesteuer, Nettoertragsanteile; zweitvorhergegangenes Jahr), § 1 Abs 1 (Bedarf der Bezirksgemeindeverbände), § 3 Abs 3 (Hebesatz nur einmal im Jahr änderbar), § 3 Abs 4 („unbedingt notwendiger Bedarf“) und der Ausschluss der Städte mit eigenem Statut als Eingabe und Prüfung; die Sätze bleiben richtig, das Modell wird ausdrucksstärker.
4. **Landesumlage anderer Länder:** Niederösterreich und Wien sind „nicht gefunden“ (steht im Kopf von `Umlagen`); keine neue Information, kein Issue nötig.

## CORRECTIONS.md-Kandidat

Keiner (kein Fund der Klasse 1 oder 2; die Funde der Klasse 3 betreffen Köpfe, Docstrings, Fragen und Rechtsprechungsnachweise, nicht gelieferte Modelle). Das falsche Zitat (Klasse 4) gehört nicht hinein.
