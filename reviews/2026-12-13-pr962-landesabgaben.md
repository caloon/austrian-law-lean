# Review PR #962 (caterpillr): Landesabgaben, Allaussagen statt Einzelwerte (Sonder-, Natur-, Verwaltungs-, Jagd- und Fischereiabgaben)

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den Reviews des Autors
(`reviews/2026-12-13-landes-allaussagen-pr.md` und die weiteren Reviews des PR; zur Kenntnis genommen, nicht übernommen; die dort gefundenen Fehler stehen in `a34facce` und `65b8ca2c` schon behoben).
Stand: Branch `pr962` (mit `main` aktuell). Neu: `LandesAbg/{Sonder,Natur,Verwaltungs}abgabenAllaussagen.lean`, `LandesAbg/JagdFischereiAllaussagen.lean`, `Fragen/{Jagd,Natur,Sonder,Verwaltungs}abgaben.lean`, Reviews des Autors;
geändert `AustrianLawLean.lean` (acht Importe), `site/build.py` (vier Einträge in `FRAGEN_GRUPPE`), `site/module.md` (vier Zeilen), `stand.json`, und eine Zeile in `LandesAbg/Verwaltungsabgaben.lean` (nur Docstring, siehe unten).
Kein `sorry`, `axiom`, `native_decide`, kein neues `structure` (`verify/kernlogik.py`: 1 457 von 1 457, 0 harte Verstöße, eine alte Warnung `KMG/Prospektverfahren.lean:169`).

Gesetzestext frisch aus dem RIS (`tools/ris.py`, Fassung 13. 12. 2026): K-JAG § 6a, Oö. Jagdabgabegesetz § 4, Stmk. Jagdabgabegesetz § 8 und Jagdkartenabgabegesetz 1999 § 1 (`LST40036618`, Fassung LGBl. Nr. 84/2026; die alte Fassung `LST40009688` gilt nicht mehr),
Vbg. Jagdabgabegesetz § 4, Stmk. Kurabgabegesetz 1980 §§ 2, 3, Stmk. Baugesetz § 15, Wiener Sportförderungsbeitragsgesetz § 3, NÖ Landschaftsabgabegesetz §§ 5, 6, Oö. Naturschutzabgabe § 4, Tiroler Naturschutzgesetz § 19 (Verordnung LGBl. Nr. 84/2025, `LTI40053568`),
K-Motorbootabgabegesetz § 3, Vbg. Naturschutzgesetz § 13, Oö. Verwaltungsabgaben (`LOO40021239` § 1 Abs 2 lit e, Wortlaut mit der Ausnahme geprüft).
`python3 tools/zitate.py` auf den vier Allaussagen-Dateien: zwei Meldungen, beide einzeln gegen das RIS geprüft (Wortlaut „bewilligte Bruttogeschoßfläche“ steht im Rechtssatz VwGH 2007/17/0084, nicht im Normtext; „deren unterhaltsberechtigte Familienangehörige“ steht wörtlich in § 2 Abs 2 lit a Kurabgabegesetz 1980, `zitate.py` findet die Stelle nicht).
Die Alarme in den vier Altmodulen (Kärntner und steirische Verordnungen, Motorboot-VO, LGBl-Suchdokumente) betreffen keine Zeile des PR.
Rechtsprechung: `ris.py judikatur`: VfGH „Jagdabgabe“ (3 Treffer, G36/11 und G212/98 gelesen, B229/05 nur über die Normenkette), „Bauabgabe“ (2 Treffer, nicht einschlägig), „Kurabgabe“ und „Sportförderungsbeitrag“ (VfGH und VwGH 0 Treffer),
VwGH „Stmk BauG §15“ (45 Treffer, Ro 2023/13/0022 mit Rechtssätzen J01 bis J06, 2007/17/0084, 2007/17/0096, Ra 2018/16/0068 gelesen), VwGH „Kurabgabe Steiermark“ (19 Treffer, stichprobenartig, z. B. 2010/17/0122 zu § 2 Abs 3, nicht einschränkend).

## Gesamturteil

**Committen: ja**, mit den Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, vier der Klasse 3, sieben der Klasse 4, alle bearbeitet, ganzes Gate grün, siehe unten).
Die Sätze sind echte Allaussagen (`omega`, `simp`, `cases`, `Nat.div_*`-Lemmata; `decide` nur in `example`, Beispielsätzen und Fragen); Zahlen, Rundungsrichtungen und Grenzen sind gegen das RIS nachgerechnet.
Beanstandet wurde: eine übersehene Rechtsprechung zur steirischen Bauabgabe, die das Modell einschränkt; die Vorarlberger Halbierung, die nur für den Gesetzesbetrag gilt; die Kurabgabe-Befreiung, die weitere Tatbestände auslässt; eine Lücke bei Oberösterreich (Verwaltungsabgaben, Geburt).
Sechs Hand-Mutanten (fünf Verwaltungsabgaben, einer Naturabgaben) waren nicht gedeckt und sind mit Beispielen geschlossen; dazu ein Beispiel für die scharfe Schwelle beim Sportförderungsbeitrag.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 4 | gekennzeichnet (Modelle bleiben, Issue-Kandidaten) |
| 4 Kleinere Unschärfe | 7 | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

Alle Wortlaute, Sätze (vH, Cent, Höchstbeträge, Schwellen) und die Jahresstände stimmen mit dem RIS überein; geprüft einzeln: Kärnten Jagdabgabe 22 und 30 vH (§ 6a), Oö. (§ 4 Abs 2), Steiermark 85 und 15 vH sowie 100 vH Land bei nicht verpachteten Jagden (§ 8),
Vorarlberg 15 und 35 vH (§ 4), Steiermark Jagdkartenabgabe 38,40 / 18,20 / 23,10 / 57,30 (LGBl. Nr. 84/2026), Kurabgabe (Höchstbetrag 1 Euro, § 3 Abs 1), Bauabgabe (Erdgeschosse zur Gänze, sonstige Geschosse zur Hälfte, § 15 Abs 3),
Sportförderungsbeitrag (12,5 vH, „kann bis auf 6 vH ermäßigt werden“), NÖ Landschaftsabgabe (0,18 und 0,05), Tirol (35,11 / 1,17 / 2,34 Euro nach LGBl. Nr. 84/2025), Motorbootabgabe, Vorarlberg § 13 (20,70 und 41,40 Cent).
Der Wortlaut des Oö. Befreiungstatbestands (`LOO40021239` § 1 Abs 2 lit e) ist mit der Ausnahmeklausel wörtlich; die Zitierung „Abs 1 lit e“ im Altmodul war falsch und ist im PR schon auf „Abs 2“ berichtigt.

## Achse 2: Prosa gegen Lean-Satz

Jede Behauptung im Kopf, in den Docstrings und in den Fragen wurde mit dem Lean-Satz verglichen und die Rundung (Abrunden mit `Nat`-Division, Beträge in Hundertstel Cent) nachgerechnet.
Die entfaltenden Sätze (`*_gdw`) sind als „ausgewiesen“ gekennzeichnet. Kein Fund der Klasse 1 oder 2.

## Klasse 3

### 3.1 Bauabgabe: Rechtsprechung übersehen (behoben: Vorbehalt nachgetragen)

Das Modell nimmt die Bruttogeschoßfläche als Eingabe. VwGH 28. 8. 2007, 2007/17/0084 (Rechtssatz): „bewilligte Bruttogeschoßfläche“, Abgabentatbestand ist die Baubewilligung; bei Nichtgebrauch keine Erstattung, sondern Anrechnung auf spätere Bewilligungen
(ebenso VwGH 26. 2. 2026, Ro 2023/13/0022, Rechtssätze). Dazu § 15 Abs 2 („entsprechend der neugewonnenen Bruttogeschoßfläche“ bei Zu- und Umbauten) und Abs 8 (Entfall bei Wiedererrichtung und Nebengebäuden).
Die Sätze `bauabgabe_nah`, `bauabgabe_mono`, `bauabgabe_geltend_ge` und `bauabgabe_erdgeschoss_teurer` sagen nur, wie die Abgabe aus einer angesetzten Fläche folgt; das steht jetzt im Kopf von `SonderabgabenAllaussagen` (Rechtsprechung, Nicht modelliert) und in `site/module.md`.

### 3.2 Vorarlberg: Halbierung nur für den Gesetzesbetrag (behoben)

`vbg_steine_halb_allgemein` gilt nur für den Gesetzesbetrag (§ 13 Abs 2: 20,70 und 41,40 Cent, `Stufe.grundbetrag`). Für den nach dem Baukostenindex angepassten Satz gilt Abs 4 Satz 2 („die Hälfte dieses abgerundeten Abgabensatzes“), und dieser Wert wird im Modell nicht gelesen.
Kopfzeile, Befund und Docstring wurden entsprechend präzisiert; dazu das neue Beispiel `tirol_vorhaben_sonstige_beispiele` (Tirol: 35,11 / 1,17 / 2,34 Euro gegen 33,00 / 1,10 / 2,20 Euro).

### 3.3 Kurabgabe: `kurabgabe_voll` ohne die weiteren Befreiungen (behoben: gekennzeichnet)

§ 2 Abs 2 Kurabgabegesetz 1980 kennt über den Hauptwohnsitz hinaus „deren unterhaltsberechtigte Familienangehörige“, lit c bis i und die Ermäßigung nach Abs 3. Der Docstring von `kurabgabe_voll` sagt jetzt „im Modell“, `## Nicht modelliert` führt die weiteren Tatbestände auf.

### 3.4 Oö. Verwaltungsabgaben, Geburt: Erstreckung und Nachweis (behoben: gekennzeichnet)

Die Oö. Befreiung nimmt zusätzlich die Erstreckung der Verleihung und einen damit im Zusammenhang stehenden Staatsbürgerschaftsnachweis aus; das Modell kennt dafür keinen eigenen Fall. Der Autor hat es unter „Nicht modelliert“ aufgeführt, im Befund von `Verwaltungsabgaben.lean` fehlte es; nachgetragen.

## Klasse 4

1. `stand.json`: `dateien` bei 17 Einträgen fehlten für `VerwaltungsabgabenAllaussagen` (7 Einträge: LBG40013532, LBG40022449, LKT40016143, LOO40021239, LSB12002025, LSB40024865, LST40036614) und `JagdFischereiAllaussagen` (10 Einträge: LKT12000312, LKT40011973, LOO40001942, LOO40001943, LSB40011199, LST40009800, LST40009805, LTI40004819, LTI40009620, LVB40004799); nachgetragen.
   Der Eintrag NOR40013404 (ABGB § 1374) wurde vom PR vom Ende verschoben; Reihenfolge wie in `main` hergestellt.
2. `JagdFischereiAllaussagen` hatte keinen Abschnitt `## Rechtsprechung`: VfGH G36/11 und G212/98 gelesen, B229/05 nur über die Normenkette, „Fischereiabgabe“ nur ein Rechtssatz von 1962; keine Rechtssätze zu Zahlen, Rundung, Oö. Neubemessung, Mindestjagdwert, Steirischer Aufteilung. Nachgetragen.
3. `motorboot_2027_nicht_niedriger`: Docstring zu schwach; die Aussage ist „jeder Wert 2026 ist höchstens jeder Wert 2027“. Präzisiert.
4. `sport_neu_gt_alt_ab_40`: Die Schwelle 40 Cent ist hinreichend, aber nicht scharf (scharf ab 32 Cent: bei 31 Cent 3 gegen 3, bei 32 Cent 3 gegen 4; mit allen Grundlagen bis 100 durchgerechnet). Beispiel nachgetragen.
5. Zitat im Kopf von `SonderabgabenAllaussagen`: „neugewonnene“ statt wörtlich „neugewonnenen Bruttogeschoßfläche“ (§ 15 Abs 2). Berichtigt.
6. Oö. Zitierung in `Verwaltungsabgaben.lean` im Befund (Abs 1 lit e statt Abs 2 lit e): Der PR berichtigt das; die Änderung ist nur Docstring, kein Ergebnis ändert sich.
7. `site/module.md`: die Zeilen zu Sonderabgaben und JagdFischerei nennen jetzt die neue Rechtsprechung.

**Änderung am Altmodul `Verwaltungsabgaben.lean`:** zwei Zeilen im Befund, keine Definition, kein Satz, kein Ergebnis ändert sich (Build und Beispiele unverändert); kein CORRECTIONS-Eintrag nötig.

## Neue Sätze und Beispiele (Lücken der Mutationstests)

* `LandesAbg/VerwaltungsabgabenAllaussagen.lean`: `geburt_reichweite_beispiele` (Salzburg `.nachweis` mit 6 Euro `nichtGeregelt`; Burgenland `.bestaetigung` 24 befreit, 25 nicht befreit; Steiermark `.bestaetigung` 6 `nichtGeregelt`) und `hoechstbetrag_beispiele` (Wien 400000, OÖ 120000, Kärnten 87200 Grundbetrag und 156700 geltend, Salzburg `nichtGeregelt`); sie töten fünf überlebende Hand-Mutanten.
* `LandesAbg/NaturabgabenAllaussagen.lean`: `tirol_vorhaben_sonstige_beispiele` (Schnee 3511 gegen 3300, Strom 117 gegen 110, Seilbahn 234 gegen 220 Cent); tötet den Hand-Mutanten `tv_schnee`.
* `LandesAbg/SonderabgabenAllaussagen.lean`: Beispiel zur scharfen Schwelle 32 Cent des Sportförderungsbeitrags.

## Mutationstest

Kopien im Scratchpad (`pr962/Sf.lean`, `Nf.lean`, `Vf.lean`, `Jf.lean`: Altmodul, Allaussagen und Fragen zu einer Datei zusammengesetzt), Lean nur über `tools/begrenzt.sh` (5 GB), Kontrolllauf je Datei grün (Exit 0), nie im Arbeitsbaum.
Mechanisch (`mech.py`: Zahlen ±1, ≤/<, ≥/>, ∧/∨, &&/||, true/false, +/−, `min`/`max`; nur in `def`, Satzaussagen und `example` außerhalb von Beweisen), dazu 173 Hand-Mutanten (gerundete Sätze falsch herum, Schwellen, Jahresgrenzen, Länderfälle vertauscht, Befreiungsgrenzen, Aufteilung 85/15, Neubemessung, Mindestjagdwert, Höchstbeträge).

| Modul | mechanisch getötet / gesamt | davon nur PR-Teil (Allaussagen und Fragen) | Hand-Mutanten |
|---|---|---|---|
| Sonderabgaben | 735 / 1 058 | 391 / 569 | 51 von 51 |
| Naturabgaben | 565 / 691 | 220 / 273 | 41 von 41 (nach neuem Beispiel) |
| Verwaltungsabgaben | 223 / 426 | 79 / 162 | 38 von 38 (nach neuen Beispielen) |
| Jagd und Fischerei | 743 / 1 071 | 337 / 557 | 43 von 43 |
| Summe | 2 266 / 3 246 | 1 027 / 1 561 | 173 von 173 |

Insgesamt 3 419 Mutanten (3 246 mechanisch, 173 von Hand), davon 2 439 getötet (2 266 und 173), der Rest erklärt.
Vor den neuen Beispielen überlebten sechs Hand-Mutanten (`tv_schnee`; `g_sbg_nachweis`, `g_bgld_ohne_best`, `g_stmk_best`, `hb_wien`, `hb_ooe`); jetzt getötet.

Überlebende (erklärt):
* **Kein Mutant in einer `def` des PR-Teils überlebt.** In den Altmodulen überleben Mutanten in `def`: Sonderabgaben 0, Naturabgaben 0, Verwaltungsabgaben 50, Jagd und Fischerei 21 (nicht PR-Code, siehe Issue-Kandidat 3).
  Verwaltungsabgaben: Tarifposten und Höchstbeträge (Burgenland geltend, Tirol, Vorarlberg, `tarifbetrag`, `stmkLandesTarifBisNovember2026`) ohne Satz oder Beispiel, und `imRahmen` `≤` → `<` (Gleichheit kommt in den Daten nie vor).
  Jagd und Fischerei: Plateauwerte der Jahrestabellen (NÖ Jagdkarte 2024 bis 2026, Steiermark 2026 Gastkarten, 2027 Grundbetrag ermäßigt und Gastkarten, das Jahr 2027 in `geltend`) und `ooeNeubemessung` `≤` → `<` (äquivalent: beide Seiten gleich null bei Gleichheit).
* **Plateauwerte in `example`, Beispielsätzen und Fragen** (Jagd und Fischerei 121 Zahlenmutanten im PR-Teil; ähnlich in den anderen Modulen): Beträge weit von den Schwellen entfernt; die Schwellen selbst tötet jeweils ein Satz oder Randbeispiel.
* **Schwächende Mutanten in Satzaussagen** (∧ → ∨, ≤ → < in Hypothesen von `*_mono`, `<` → `≤` in Schlüssen wie `bgld_verordnung_steigt` oder `ktn_mindestjagdwert_rundung`): die Aussage bleibt wahr, nur schwächer; das Gegenstück zeigen die Randbeispiele.
* **Bool-Mutanten bei `Schuldner` in Beispielen** (42 im PR-Teil Jagd und Fischerei): äquivalent, weil in Kärnten bei `euEwr = true` und in Vorarlberg bei `hauptwohnsitzInland = true` oder `euEwr = true` die übrigen Felder nicht mitspielen (`ktn_zwei_saetze`, `vbg_zwei_saetze`), und `eigenjagd` in Vorarlberg, Salzburg und Oberösterreich keine Rolle hat.
* **Schwellenmutanten, die wahr bleiben:** `39 ≤ sportGrundlage` (gilt ab 32), `menge < 40001` beim Tiroler Höchstbetrag (äquivalent), `allgemeine_posten_im_grundbetrag` mit strenger Ungleichung (auch wahr).

## Gate

Mit Exit-Code (Lauf nach allen Änderungen an Lean-Dateien und `site/module.md`; danach wurde nur diese Review-Datei geschrieben):
`tools/begrenzt.sh lake build AustrianLawLean --wfail` Exit 0 (3 017 Aufträge), `verify/check_sources.sh` 0, `lake env lean verify/Axioms.lean` 0 (nur `propext`, `Classical.choice`, `Quot.sound`), `python3 verify/test_ris.py` 0, `verify/check_snapshots.sh` 0,
`verify/check_links.sh` 0, `python3 verify/kernlogik.py` 0 (1 457 von 1 457, 0 harte Verstöße), `verify/check_seitengroesse.sh` 0 (`site/befunde.md`, `site/faelle.md` unverändert), `tools/dot_export.sh --pruefen` 0.

## Geänderte Dateien

* `AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean` (Rechtsprechung Bauabgabe, Nicht modelliert, Docstrings `kurabgabe_voll` und `motorboot_2027_nicht_niedriger`, Beispiel Schwelle 32 Cent, Zitat berichtigt)
* `AustrianLawLean/LandesAbg/NaturabgabenAllaussagen.lean` (Vorarlberg Gesetzesbetrag, Beispiel Tirol)
* `AustrianLawLean/LandesAbg/JagdFischereiAllaussagen.lean` (Abschnitt Rechtsprechung)
* `AustrianLawLean/LandesAbg/VerwaltungsabgabenAllaussagen.lean` (zwei Beispielsätze)
* `AustrianLawLean/LandesAbg/Verwaltungsabgaben.lean` (Befund: Oö. Erstreckung und Nachweis)
* `site/module.md` (zwei Zeilen: Rechtsprechung)
* `stand.json` (`dateien` bei 17 Einträgen; Reihenfolge ABGB § 1374 wie in `main`)
* `reviews/2026-12-13-pr962-landesabgaben.md` (diese Datei)

Nicht angefasst: `site/befunde.md`, `site/faelle.md`, `PLAN.md`, `paper/`, `CORRECTIONS.md`, `site/build.py`, `AustrianLawLean.lean`, die Fragen-Dateien.

## Issue-Kandidaten

1. **Bauabgabe Steiermark: bewilligte Fläche, Anrechnung, Zu- und Umbau, Entfall** (Erweiterung, kein Fehler): § 15 Abs 2 (neugewonnene Fläche), Abs 7 und 8 (Entfall bei Wiedererrichtung und Nebengebäuden), Anrechnung und Einmaligkeitsgrundsatz (VwGH 2007/17/0084, Ro 2023/13/0022) als Eingabe oder eigener Fall. Label `enhancement`, `modellarbeit`.
2. **Verwaltungsabgaben Geburt: Oö. Erstreckung und Nachweis, Stmk. und Bgld. „alle damit im Zusammenhang stehenden Amtshandlungen“, Gemeindeebene** (Erweiterung): eigener `Gegenstand` für die Erstreckung der Verleihung und den Nachweis im Zusammenhang mit der Verleihung; die Sätze bleiben richtig.
3. **Tarifposten und Höchstbeträge der Verwaltungsabgaben und Jahrestabellen Jagd (50 und 21 überlebende `def`-Mutanten)** (Qualitätssicherung): Werte gegen die Kundmachungen im LGBl prüfen und mit Beispielen festnageln (Burgenland geltend, Tirol, Vorarlberg, Steiermark bis November 2026; NÖ Jagdkarte 2024 bis 2026, Steiermark 2026 und 2027 Gastkarten). Ich habe sie nicht festgenagelt, weil ich die Tarifwerte nicht gegen die LGBl-PDFs geprüft habe.
4. **Kurabgabe Steiermark: weitere Befreiungen** (Erweiterung): Familienangehörige (§ 2 Abs 2 lit a zweiter Teil), lit c bis i, Ermäßigung nach Abs 3.
5. **Vorarlberg Naturschutzabgabe: Baukostenindex und geltender Satz** (Erweiterung): Abs 4 (indexierter Satz, Halbierung des abgerundeten Satzes) wird nicht gelesen; erst dann ist die Halbierung über den Gesetzesbetrag hinaus ein Satz.
6. **Tirol § 19 Abs 5a: Valorisierung kann Beträge auch senken** (Hinweis): „geltend ≥ Grundbetrag“ ist eine Tatsache der gelesenen Daten, keine Folge des Gesetzes.

## CORRECTIONS.md-Kandidat

Keiner (kein Fund der Klasse 1 oder 2; die Funde der Klasse 3 betreffen Köpfe, Docstrings und Rechtsprechungsnachweise, nicht gelieferte Modelle; die Änderung an `Verwaltungsabgaben.lean` ist reiner Docstring ohne Ergebnisänderung). Die berichtigte Zitierung „Abs 2 lit e“ gehört als Klasse 4 nicht hinein.
