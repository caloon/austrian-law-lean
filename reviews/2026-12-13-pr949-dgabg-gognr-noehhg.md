# Review PR #949 (caterpillr): Allaussagen statt Einzelwerte, Wiener Dienstgeberabgabe, GOG-NR Anfragen, NÖ Hundehaltegesetz (Führen)

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den drei Reviews des Autors
(`reviews/2026-12-13-wdgag-dienstgeberabgabe-allaussagen.md`, `…gognr-anfragen-allaussagen.md`, `…noehhg-fuehren-allaussagen.md`; zur Kenntnis genommen, nicht übernommen).
Stand: Branch `pr949` (Merge von `main`, kein Konflikt), Unterschied `git diff main...pr949`: neu `LandesAbg/DienstgeberabgabeAllaussagen.lean`, `GOGNR/AnfragenAllaussagen.lean`, `NOeHHG/FuehrenAllaussagen.lean`,
`Fragen/DienstgeberabgabeAllgemein.lean`, `Fragen/NationalratAnfragen.lean`, `Fragen/HundefuehrenNoe.lean`, drei Reviews des Autors; geändert `AustrianLawLean.lean` (sechs Importe), `site/build.py`, `site/module.md`.
Unter `AustrianLawLean/` wird keine bestehende Zeile geändert. Kein `sorry`, `axiom`, `native_decide`, kein neues `structure` (Ratchet 1 457 von 1 457, 0 harte Verstöße, eine alte Warnung `KMG/Prospektverfahren.lean:169`).
Gesetzestext frisch aus dem RIS (`tools/ris.py`, Fassung 13. 12. 2026): WDGAG §§ 3, 5, 7 (Gesetzesnummer 20000133), GOG-NR §§ 91, 92, 93, 97a, 107 (10000576), NÖ HundehalteG §§ 2, 3, 4, 8, 10 und die authentische Interpretation (20000995); Abfrage § 5 WDGAG, § 93 GOG-NR und § 8 NÖ HundehalteG mit dem Fassungsdatum 1. 6. 2027 liefert dieselben Dokumentnummern.
Rechtsprechung: `ris.py judikatur` zu GOG-NR §§ 91, 92, 93, 97a (VfGH, VwGH: je 0 Treffer), zum WDGAG (VwGH 91/15/0155 betrifft § 8 Strafe; VfGH B330/71 F-VG; nichts zu §§ 3, 5, 7), zum NÖ HundehalteG §§ 4, 8, 10 (Rechtssätze VfGH G24/11 ua, G71/11 ua und LVwG-S-1455/001-2026 gelesen, Volltexte nicht; VfGH G35/92 im Wr. Modul nicht erneut gelesen).

## Gesamturteil

**Committen: ja**, mit den Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, fünf der Klasse 3, sechs der Klasse 4, alle bearbeitet, ganzes Gate grün, siehe unten).
Die neuen Sätze sind echte Allaussagen (Beweise durch `omega`, `simp`, `cases`, Induktion; `decide` nur in `example`, Beispielsätzen und Fragen, `decide +kernel` nur bei den Datumsbeispielen); Zahlen, Richtungen und Grenzen stimmen mit dem RIS-Text.
Beanstandet wurde, dass die Köpfe an einigen Stellen mehr sagten, als die Sätze tragen (Sachkundestunden für »jeden« Hund trotz § 4 Abs 2, Frist »immer« sechs Monate trotz § 3 Abs 2 und 3, Hemmung nach § 107 bei § 91, reine Auflösungen von Definitionen nicht als solche ausgewiesen);
das ist jetzt gekennzeichnet. Drei Mutanten überlebten als echte Lücken der Sätze und sind mit neuen Sätzen und Beispielen geschlossen.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 5 | gekennzeichnet (Modelle bleiben, Issue-Kandidaten) |
| 4 Kleinere Unschärfe | 6 | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

* **WDGAG:** § 3 lit a (Gebietskörperschaften mit Ausnahme der verwalteten Betriebe), lit b (»das 55. Lebensjahr überschritten«), lit d, e (»wöchentlich das Ausmaß von zehn Stunden nicht übersteigt«), lit f stimmen mit `dienstgeberBefreit`, `alterBefreit` (55 ≤ Alter, Lesart ausgewiesen), `geringfuegigBefreit` (≤ 600 Minuten);
  § 5 (2 Euro je Dienstnehmer und angefangene Woche) mit `abgabeJeWoche = 200`; § 7 Abs 1 (218,02 Euro »nicht erreicht«, 2 180,19 Euro »nicht überstiegen«, +20 v. H. Ehegatte, +10 v. H. je Unterhaltsberechtigten) mit `entgeltGrenze = 21802`, `einkommensGrenzeBasis = 218019`.
  Nachgerechnet: 218 019 · 130 / 100 = 283 424 (abgerundet, 283 424,7), 218 019 · 140 / 100 = 305 226 (305 226,6); `rueckerstattung_exakt` (100 · Einkommen ≤ Grundbetrag · Prozentsatz) ist die exakte Form, die Abrundung ändert für ganze Cent keine Entscheidung (`Nat.le_div_iff_mul_le`).
  Die Lesart der Zuschläge (nur die Einkommensgrenze, zusammengerechnet) steht in Issue #121 und im Kopf; § 7 Abs 2 (Antragsfrist) ist jetzt in der Frage als nicht modelliert genannt.
  `zitate.py`: nur der Alarm im Altmodul (Stammfassung 1970, kein Wortlaut des geltenden Rechts), identisch auf `main`; in den neuen Dateien kein Alarm.
* **GOG-NR:** § 91 Abs 1 (fünf Unterschriften, den Fragesteller eingeschlossen), Abs 4 (zwei Monate nach Übergabe), § 92 Abs 1 und 2 (fünf Abgeordnete, ein Verlangen je Klub und Sitzungswoche, »innerhalb der letzten zwei Monate eingelangt«), § 93 Abs 1 bis 3 und 5 (15 Uhr, drei Stunden, ein Verlangen je Abgeordneten und Jahr, vier weitere je Klub, Beschluss ohne Kontingent, 20/10/25 Minuten),
  § 97a Abs 1 (48 Stunden ohne Samstage, Sonntage und Feiertage) stimmen mit den Definitionen. Datumsbeispiele nachgerechnet: 30. 11. 2026 + 2 Monate = 30. 1. 2027; 30. 12. 2026 + 2 Monate = 28. 2. 2027 (Klemmregel); 6. 12. 2027 ist ein Montag, 14 + 24 + 10 Stunden = 48.
  **§ 107:** nennt § 92 Abs 2, nicht § 91 Abs 4. Der Kopf sagte, die Hemmung sei »bei § 91 und § 92« nicht angewandt; für § 91 Abs 4 gibt es sie nicht (siehe 3.3). § 92 Abs 1 Satz 3 und 4 (Zurechnung zum Klub des Erstunterzeichners) ist nicht modelliert (siehe 4.2).
  `zitate.py`: neue Dateien ohne Alarm; die drei Alarme in `Anfragen.lean` (Suchwörter, Materialien) bestehen auf `main`.
* **NÖ HundehalteG:** § 4 Abs 5 (beide Sätze), Abs 8 Satz 1 (725 000 Euro pro Hund), § 8 Abs 3, 4, 5, 6, 7, 8, § 10 Abs 1 Z 14 und 15, Abs 2 (7 000 und 10 000 Euro), Abs 3 Satz 1 (Verfall außer Z 2, 3, 4, 5, 8, 11, 14, 16, 19) stimmen mit `haftpflichtGenuegt`, `fristErweiterteSachkunde`, `verletzt`, `hoechst`, `verfallMoeglich`; § 4 Abs 4 und 6 (1 + 2 Stunden, zehn Stunden) mit `sachkundeStunden`.
  Nicht im Kopf: § 4 Abs 2 (die allgemeine Sachkunde gilt auch für weitere Hunde), § 3 Abs 2 und 3 (Fristen bei auffälligen Hunden: sechs Monate ab Rechtskraft, nach erneuter Feststellung drei Monate), § 4 Abs 8 Satz 2 (auch als Einschluss in eine Haushaltsversicherung); jetzt als nicht modelliert genannt (3.1, 3.2).
  `zitate.py`: neue Dateien ohne Alarm; die fünf Alarme in `Fuehren.lean` (Materialien des Landtags, Suchwörter) bestehen auf `main`.
* **Rechtsprechung:** Zu GOG-NR und WDGAG gibt es nichts, was ein Modell einschränkt. Zum NÖ HundehalteG gibt es Rechtssätze, die der Kopf nicht kannte: VfGH G24/11 ua (6. 10. 2011) und G71/11 ua (11. 6. 2012) halten die Maulkorb- und Leinenpflicht beim Führen eines Hundes nach § 2 Abs 2 (damalige Fassung) sowie Anzeige,
  Sachkundenachweis und Haftpflichtversicherung für solche Hunde für nicht unsachlich; LVwG NÖ LVwG-S-1455/001-2026 (13. 8. 2026) ordnet den Verstoß gegen die Meldepflicht des § 13 Abs 6 nicht § 10 Abs 1 Z 7 in Verbindung mit § 4 Abs 8 zu. Beides betrifft keine Aussage des Moduls (Geltung, Strafbarkeit, nicht die Summe);
  im Kopf von `NOeHHG/FuehrenAllaussagen.lean` nachgetragen. Zu »junger Hund« und zum Verhältnis der zwei Sätze des § 4 Abs 5 gibt es keine Entscheidung (die Lesart bleibt gekennzeichnet).

## Achse 2: Prosa gegen Lean-Satz

Alle neuen Sätze beweisen, was ihr Docstring sagt; Richtungen nachgelesen und gegengerechnet: `abgabe_antiton_alter` (älter, nie mehr), `abgabe_monoton_arbeitszeit`, `abgabe_monoton_wochen`, `einkommensGrenze_monoton` (Hypothese `e = true → e' = true`, Schluss `≤`), `rueckerstattung_monoton` (Hypothesen in die richtige Richtung, `he : e' = true → e = true`),
`einkommensGrenze_rundung` (100 · g ≤ X < 100 · g + 100), `angefangeneWochen_grenzen` (t/7 ≤ w ≤ t/7 + 1, w = t/7 genau bei t % 7 = 0), `rechtzeitig_frueher`, `debatte_frueher` (nur Obergrenze, gekennzeichnet), `begruendung_spaeter_eingang`, `begruendung_fenster_gdw` (eingang ≤ 720), `aktuelle_stunde_weniger_feiertage` (weniger Feiertage, mehr gezählte Zeit), `mehr_ausstattung_weniger_verletzungen`
(`b` trägt mindestens, was `a` trägt; was `b` verletzt, verletzt `a` auch), `frist_junger_hund_geburtstag`, `lesarten_unterscheiden_sich_gdw` (12 − a ≠ min 6 (12 − a) genau bei a < 6). Nichts verdreht.
Reine Auflösungen von Definitionen waren beim WDGAG und GOG-NR als »ausgewiesen« gekennzeichnet, beim NÖ HundehalteG nur `haftpflicht_gdw`; ergänzt (3.4). Die Zählungen im Text stimmen. `verify/kernlogik.py`: Exit 0.

## Klasse 3

### 3.1 NÖ HundehalteG § 4 Abs 2: Sachkunde »für jeden Hund« (behoben: gekennzeichnet)

`sachkunde_stunden_zerlegt` und der Kopf sagten, die Stundenzahl sei »für jeden Hund mindestens drei«. Nach § 4 Abs 2 gilt der Erwerb der allgemeinen Sachkunde auch als Nachweis für weitere Hundehaltungen: beim zweiten Hund desselben Halters entfallen die drei Stunden.
Geändert (Arbeitsbaum): Kopf und Docstring nennen »für die erste Haltung«, § 4 Abs 2 steht unter »Nicht modelliert«.

### 3.2 NÖ HundehalteG § 4 Abs 5 und § 3 Abs 2, 3: Frist »immer« sechs Monate (behoben: gekennzeichnet)

`frist_nicht_junger_hund` und der Kopf sagten »immer sechs Monate«. Für auffällige Hunde (§ 3 Abs 2) laufen die Fristen ab Rechtskraft der Feststellung (sechs Monate), nach erneuter Feststellung (§ 3 Abs 3) drei Monate. Außerdem sagte der Kopf, die Frist des jungen Hundes ende »am ersten Geburtstag«; das Modell rechnet in Monaten und sagt nicht,
ob der Geburtstag selbst noch zur Frist gehört (»innerhalb des ersten Lebensjahres«). Geändert: Kopf, Docstrings und »Nicht modelliert« sagen es; Lesart (Satz 2 ersetzt Satz 1) bleibt als solche gekennzeichnet (Issue-Kandidat 3).

### 3.3 GOG-NR § 107: Hemmung »bei § 91 und § 92« (behoben: gekennzeichnet)

`GOGNR/AnfragenAllaussagen.lean` sagte, die Hemmung nach § 107 sei bei § 91 und § 92 nicht angewandt. § 107 nennt aber nur § 92 Abs 2; die Frist des § 91 Abs 4 wird nicht gehemmt. Wer den Satz las, konnte meinen, `beantwortung_letzter_tag` gelte nur außerhalb der tagungsfreien Zeit. Das gilt nur für `debatte_letzter_tag`.
Geändert: Kopf und Docstring trennen die zwei Fristen (ein Beispiel der Hemmung steht in `debatte_gehemmt`, `GOGNR/Anfragen.lean`).

### 3.4 Sätze, die nur die Definition entfalten, waren im NÖ-Modul nicht ausgewiesen (behoben)

`einsatzhund_nie_verletzt`, `privat_nie_verletzt`, `frist_nicht_junger_hund`, `frist_ab_zwoelf_monaten_null`, `sachkunde_stunden_zerlegt`, `sachkunde_monoton` sind `simp [def]` oder `decide` über wenige Fälle; sie sagen, dass das Modell dem Wortlaut folgt, nicht mehr. Der Kopf führt jetzt zwei Listen: reine Auflösungen (ausgewiesen) und Sätze mit Inhalt über die Definition hinaus
(Monotonie, Lesartenvergleich, `abs3_verletzt_dann_abs4`, `mehr_ausstattung_weniger_verletzungen`, Verfall).

### 3.5 GOG-NR `debatteUeberBeantwortung` ohne Untergrenze (ausgewiesen; Modell bleibt)

Die Definition prüft nur `Datum.le heute (plusMonate eingelangt 2)`, nicht `eingelangt ≤ heute`; ein Verlangen vor dem Einlangen gilt im Modell als zulässig (der Autor nennt es im Kopf und in `debatte_frueher`). Neu: ein `example` »Modellgrenze« mit Verlangen am 9. 10. 2027 für ein am 10. 10. 2027 eingelangtes Schreiben (zulässig im Modell, keine Aussage des Gesetzes).
Die Korrektur der Definition liegt in `GOGNR/Anfragen.lean`, nicht im PR (Issue-Kandidat 1).

## Klasse 4

1. **WDGAG, Kopf:** »sinkt mit jeder vollen Woche um genau eins« (`angefangeneWochen_add_sieben`) war verdreht formuliert (der Satz sagt: sieben Tage mehr, eine Woche mehr); umformuliert. »Befreiung nach § 3« in `abgabe_gleich_null_gdw` auf lit b bis f eingegrenzt, lit g und h stecken in der Wochenzahl.
   `abgabeBetrieb_le` hieß »je abgabepflichtiger Woche«; es gilt je gemeldeter Woche (ob abgabepflichtig, entscheidet `abgabe`).
2. **GOG-NR, Kopf:** § 92 Abs 1 Satz 3 und 4 (Zurechnung zum Klub des Erstunterzeichners) und die Lesart der Redezeiten nach § 93 Abs 5 (»steht zu«, »kommt zu« als höchstens zulässig; Liste der Redner eines Klubs ohne Begründer) im Kopf ergänzt; Docstring von `debatte_letzter_tag` nennt Klemmregel und fehlende Hemmung.
3. **WDGAG, Frage `frage_rueckerstattung`:** Antragsfrist § 7 Abs 2 als nicht modelliert genannt.
4. **NÖ, Kopf:** § 4 Abs 8 Satz 2 (Haushaltsversicherung) unter »Nicht modelliert«; Rechtsprechung nachgetragen (siehe Achse 1).
5. **`site/build.py`:** `"HundefuehrenNoe": 6` stand in `THEMA_DATEI` (Schlüssel für Module; die Fragen-Datei heißt `Fragen/HundefuehrenNoe`, der Eintrag griff nie). Die Gruppe der Fragenseite steht in `FRAGEN_GRUPPE`; dorthin verschoben (neben `"Hunde": 6`).
6. **Beispiele:** `abgabeBetrieb_scharf` bekommt ein Beispiel, `verfall_beispiel` den Randfall Abs 5 und die Höchststrafe 7 000 Euro bei Abs 3.

## Neue Sätze (Lücken der Mutationstests)

* `LandesAbg/DienstgeberabgabeAllaussagen.lean`: `abgabeBetrieb_scharf` (die Schranke von `abgabeBetrieb_le` wird erreicht: nicht befreit und alle Dienstverhältnisse abgabepflichtig).
* `NOeHHG/FuehrenAllaussagen.lean`: `getragen_nie_verletzt` (§ 8 Abs 6 und 7: ein ständig getragener Hund verletzt nie; überlebte als Mutant, weil kein Beispiel einen getragenen Listenhund oder Abs 5 mit Tragen prüfte), `deliktZuAbsatz_gdw` (Zuordnung kennt genau 3, 4, 5),
  `verfall_bei_abs4_und_5` (Umkehrung zu `verfall_nur_bei_abs4_oder_5`; ohne sie überlebte die Zuordnung von Abs 5), Beispiele Höchststrafe 7 000 Euro bei Abs 3 und Zuordnung Abs 5.
* `GOGNR/AnfragenAllaussagen.lean`: Modellgrenze als `example` (3.5).

## Mutationstest

Kopien im Scratchpad (`pr949/D.lean`, `G.lean`, `N.lean`: Altmodul, Allaussagen und Fragen zu einer Datei zusammengesetzt), Lean nur über `tools/begrenzt.sh` (5 GB), Kontrolllauf je Datei grün (Exit 0), nie im Arbeitsbaum.
Mechanisch (`mech.py`: Zahlen ±1, ≤/<, ∧/∨, &&/||, true/false, +/−, nur in `def`, Satzaussagen und `example` außerhalb von Beweisen), dazu Hand-Mutanten (Konjunkte weggelassen, Konstruktoren vertauscht, Zuordnungen verschoben, Fristen verschoben, Abrundung gegen Aufrundung).

| Modul | mechanisch getötet / gesamt | davon nur PR-Teil (Allaussagen und Fragen) | Hand-Mutanten |
|---|---|---|---|
| WDGAG (`Dienstgeberabgabe` + Allaussagen + Fragen) | 373 / 570 | 243 / 356 | 39 von 39 |
| GOG-NR (`Anfragen` + Allaussagen + Fragen) | 490 / 952 | 285 / 535 | 41 von 42 |
| NÖ HundeG (`Fuehren` + Allaussagen + Fragen) | 359 / 523 | 230 / 334 | 42 von 43 |
| Summe | 1 222 / 2 045 | 758 / 1 225 | 122 von 124 |

Abhängigkeiten (Overlay-olean, GOG-NR): `Datum.le` (Tag, Monat, Jahr), `folgetag` (vier), `schaltjahr`, `tageImMonat` (Februar), `toTag`, `wochentag`, `plusMonate` (fünf: Klemmregel, `max`, `/ 11`, Monat, Monatszähler), `Fristen.wochenende` (zwei): 18 von 18 getötet, durch die eigenen Sätze und Beispiele der Abhängigkeiten oder des Moduls.
WDGAG und NÖ HundeG haben keine Abhängigkeit, die ein Satz benutzt.

Überlebende (erklärt):
* **Kein Mutant in einer `def` der drei Altmodule überlebt**, bis auf die Hilfswerte der Beispiele (WDGAG `beispielNormal` Alter 29/31 und Arbeitszeit 2399/2401 auf dem Plateau, `unternehmen` mit `verwalteterBetrieb := true` ohne Gebietskörperschaft, äquivalent; NÖ `organstrafverfuegungExkremente` 9000: kein Satz und kein Beispiel des Moduls nutzt den Wert, Altmodul, nicht im PR).
* **Plateau-Werte in `example` und Beispielsätzen** (WDGAG 50 und GOG-NR 186 in den Allaussagen, NÖ 49 im Altmodul): ±1 beim Alter 18/54, bei Wochenzahlen oder Cent-Beträgen ändert das Ergebnis nicht; die Schwellen selbst tötet jeweils ein Satz (WDGAG: 55 Jahre, 600 Minuten, 21 801 Cent, Grenze 218 019; GOG-NR: 5 Unterschriften, 2 Monate ±1 Tag, 719/720/721 Minuten, 48 Stunden; NÖ: 72 500 000 Cent, 6/12 Monate).
* **Schwächende Mutanten in Satzaussagen** (Allaussagen und Fragen zusammen: WDGAG 63, GOG-NR 64, NÖ 104; dazu in Sätzen der Altmodule 79, 212 und 9): ∧ → ∨ oder ≤ → < in Hypothesen, größere Konstanten in Schranken (`abgabe_schritt` +201, `angefangeneWochen_grenzen` t/6): die Aussage bleibt wahr, nur schwächer. Das Gegenstück zu den Schranken zeigen die Beispiele und `abgabeBetrieb_scharf` bzw. `rechtzeitig`/`beantwortung_letzter_tag`.
* **Hand-Mutanten:** GOG-NR `achterDezember` ohne Monat (äquivalent in den Beispielen, nur der 8. Dezember kommt vor); NÖ `organstrafverfuegungExkremente` (s. o.).
* **Vor den neuen Sätzen überlebten** (jetzt getötet): NÖ `verletzt` ohne Tragen bei der Maulkorbalternative und bei der Leine (Listenhund getragen), `deliktZuAbsatz 5` auf `none` oder Z 14, `hoechst` 7 000 Euro ±1, zusätzliche Zeile `| 6` in `deliktZuAbsatz`.

## Gate

Mit Exit-Code (kein `| tail` als Fehlerprüfung), Lauf nach allen Änderungen:

`tools/begrenzt.sh lake build AustrianLawLean --wfail` Exit 0 (2 985 Aufträge), `verify/check_sources.sh` 0, `lake env lean verify/Axioms.lean` 0 (nur `propext`, `Classical.choice`, `Quot.sound`), `python3 verify/test_ris.py` 0 (19 Tests),
`verify/check_snapshots.sh` 0, `verify/check_links.sh` 0, `python3 verify/kernlogik.py` 0 (1 457 von 1 457, 0 harte Verstöße), `verify/check_seitengroesse.sh` 0 (`site/befunde.md`, `site/faelle.md` unverändert), `tools/dot_export.sh --pruefen` 0.
`python3 tools/zitate.py` auf den sechs neuen Dateien: OK. Läufe nach allen Änderungen an Lean-Dateien und `site/build.py`; danach wurde nur diese Review-Datei geschrieben.

## Geänderte Dateien

* `AustrianLawLean/LandesAbg/DienstgeberabgabeAllaussagen.lean` (Kopf, `abgabeBetrieb_scharf`, Beispiel)
* `AustrianLawLean/GOGNR/AnfragenAllaussagen.lean` (Kopf, Docstring, Modellgrenze)
* `AustrianLawLean/NOeHHG/FuehrenAllaussagen.lean` (Kopf, Rechtsprechung, Docstrings, drei Sätze, Beispiele)
* `AustrianLawLean/Fragen/DienstgeberabgabeAllgemein.lean` (Antragsfrist)
* `site/build.py` (`HundefuehrenNoe` nach `FRAGEN_GRUPPE`)
* `reviews/2026-12-13-pr949-dgabg-gognr-noehhg.md` (diese Datei)

Nicht angefasst: `site/befunde.md`, `site/faelle.md`, `PLAN.md`, `paper/`, `CORRECTIONS.md`, `stand.json`, `AustrianLawLean/NOeHHG/Fuehren.lean`, `AustrianLawLean/GOGNR/Anfragen.lean`, `AustrianLawLean/LandesAbg/Dienstgeberabgabe.lean`. Die Namen der neuen Sätze in `site/module.md` (`abgabeBetrieb_scharf`, `getragen_nie_verletzt`, `verfall_bei_abs4_und_5`) wären optional nachzutragen; nicht geschehen.

## Issue-Kandidaten

1. **GOG-NR § 92 Abs 2: Untergrenze fehlt in `debatteUeberBeantwortung`** (Modellfehler im Altmodul, offen vom Autor benannt): `Datum.le eingelangt heute` als dritte Bedingung ergänzen und `debatte_frueher` auf `eingelangt ≤ h` beschränken. Neues Issue oder direkte Korrektur in `GOGNR/Anfragen.lean` mit Zeile in `CORRECTIONS.md` (siehe unten).
2. **GOG-NR § 92 Abs 1 Satz 3 und 4:** Zurechnung eines Verlangens mehrerer Klubs zum Klub des Erstunterzeichners (sonst des Zweitunterzeichners) ist nicht modelliert (`bisherDesKlubs` ist ein Zähler); als Erweiterung (`enhancement`), kein Fehler.
3. **NÖ HundehalteG § 4 Abs 5:** Verhältnis von Satz 2 (»innerhalb des ersten Lebensjahres«) zu Satz 1 (sechs Monate) und die tagesgenaue Lage (der Tag vor dem ersten Geburtstag oder der Geburtstag selbst) sowie »junger Hund«: Auslegungsfrage ohne Entscheidung (VwGH, LVwG: nichts gefunden, nur die Fassung 2010 in einem LVwG-Text); neues Issue, wenn Harald es will.
4. **NÖ HundehalteG, Erweiterung:** § 4 Abs 2 (allgemeine Sachkunde nur einmal je Halter), § 3 Abs 2 und 3 (Fristen für auffällige Hunde), § 4 Abs 8 Satz 2 (Haushaltsversicherung) als nicht modelliert im Kopf; Erweiterung des Moduls, kein Fehler.
5. **WDGAG § 3 lit b:** Beginn der Altersbefreiung (»das 55. Lebensjahr überschritten«: ab dem 55. Geburtstag, so das Modell, oder erst danach) ist Lesart im Altmodul; keine neue Information, kein Issue nötig. Issue #121 (Zuschläge in § 7 Abs 1): nichts Neues.

## CORRECTIONS.md-Kandidat

Keiner für diesen PR (kein Fund der Klasse 1 oder 2; die Funde der Klasse 3 betreffen Köpfe und Docstrings, nicht gelieferte Modelle). Bedingt: Wird `GOGNR/Anfragen.lean` entsprechend Issue-Kandidat 1 korrigiert, kommt eine Zeile
»`debatteUeberBeantwortung`: bisher nur Obergrenze `heute ≤ eingelangt + 2 Monate`, neu auch Untergrenze `eingelangt ≤ heute` (§ 92 Abs 2 GOG-NR: Beantwortung muss eingelangt sein); Commit, Review `2026-12-13-pr949-dgabg-gognr-noehhg`«.
