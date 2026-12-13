# Review PR #938 (caterpillr): Allaussagen statt Einzelwerte, ForstG Wiederbewaldungsfrist und Großkahlhieb, GmbHG Gründung (Einzahlung), LDG Berufsschulleitung

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den vier Reviews des Autors
(`reviews/2026-12-13-forstg-grosskahlhieb-allgemein.md`, `…-gmbhg-gruendung-allaussagen.md`, `…-ldg-berufsschule-allaussagen.md`, `…-allaussagen-forstg-gmbhg-ldg-pr.md`; zur Kenntnis genommen, nicht übernommen).
Stand: Branch `pr938` (Merge von `main`, Konflikt in `AustrianLawLean.lean` gelöst), Unterschied `git diff main...pr938 -- AustrianLawLean site stand.json`:
`ForstG/WiederbewaldungAllaussagen.lean`, `GmbHG/GruendungAllaussagen.lean`, `LDG/BerufsschuleAllaussagen.lean`, `Fragen/GmbHGruendung.lean` neu; `Fragen/Lehrerdienstrecht.lean` (zwei Fragen) und `Fragen/WasserWald.lean`
(drei Fragen) ergänzt; `AustrianLawLean.lean` (vier Importe), `site/build.py` (`FRAGEN_GRUPPE`: `GmbHGruendung`), `site/module.md` (drei Zeilen), `stand.json`.
Gesetzestext frisch aus dem RIS (Fassung 13. 12. 2026, `tools/ris.py`): ForstG § 1a, § 13 (`NOR40029310`), § 80, § 82 (`NOR12132213`), § 85; GmbHG § 6 (`NOR40258368`), § 6a (`NOR40098230`), § 10 (`NOR40258370`);
FlexKapGG § 3, § 5, § 12; LDG § 52 (`NOR40277182`). Rechtsprechung: eine Abfrage `ris.py judikatur "ForstG 1975 §82" --gericht Vwgh --text` (drei Treffer, einer erheblich, siehe 3.1).

## Gesamturteil

**Committen: ja**, mit den unten genannten Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, ein Fund der Klasse 3, vier der Klasse 4, alle bearbeitet, ganzes Gate grün). Die neuen Sätze sind echte Allaussagen (Beweise durch
`omega`, `simp`, `cases`, `Nat.le_div_iff_mul_le`; `decide` nur in `example`, in den Fragen und in Rechenhilfen), Annahmen und Lesarten sind benannt, die Zahlen stimmen mit dem RIS-Text, keine bestehende Definition ist geändert
(`git diff main...pr938 -- AustrianLawLean` hat keine entfernte Zeile; in `stand.json` sind drei `dateien`-Listen erweitert und ein Eintrag `FristenÜbk Art 11` umgestellt, Inhalt gleich: als Menge verglichen 4 487 Einträge vor und nach),
kein neues `structure`, keine Bool-Voreinstellung (Ratchet 1 460 von 1 460), kein `sorry`, `axiom`, `native_decide`. Die Änderungen an `Fragen/Lehrerdienstrecht.lean` und `Fragen/WasserWald.lean` sind nur angehängte neue Fragen; keine
bestehende Frage ändert ihre Antwort. Einzige inhaltliche Beanstandung: die Rechtsprechung zu § 82 (3.1) war nicht abgefragt; die Sätze gelten im Wortlaut-Modell, das ist jetzt gekennzeichnet, das Modell selbst bleibt (Issue-Kandidat).

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 1 | gekennzeichnet (Modell bleibt, Issue-Kandidat) |
| 4 Kleinere Unschärfe | 4 | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

* **§ 13 ForstG:** Abs 2 „bis längstens Ende des fünften, dem Entstehen … nachfolgenden Kalenderjahres“: Maßnahme im Jahr ≤ Beginnjahr + 5 (`rechtzeitig_gdw`, `verspaetet_gdw`: ab Beginnjahr + 6 zu spät) stimmt. Abs 5 „um höchstens zwei Jahre“,
  Abs 6 Satz 2 „um höchstens fünf Jahre“, Abs 6 Satz 1 Fristbeginn mit Beendigung der Schadholzaufarbeitung: Höchstgrenzen Y + 7 und Y + 10 (`notlage_spaetestens_jahr_plus_7`, `schaden_spaetestens_jahr_plus_10`) richtig, die Voraussetzung „ein
  Verlängerungsgrund“ ist benannt; dass Abs 5 sich auf „die gemäß den Abs. 2 und 3 vorgeschriebenen“ Fristen bezieht und deshalb vielleicht zu einer Abs-6-Frist hinzutritt (Y + 12), ist als offen gekennzeichnet (Wortlaut stützt beide Lesarten). Abs 5 Satz 2 (Notlage gilt
  nicht für Wälder nach §§ 21, 25 Abs 1, 27 Abs 1) fehlte in den Modellannahmen des neuen Moduls (nur in der Frage), jetzt ergänzt (4.1). Abs 8 „mindestens drei Wachstumsperioden“: `gesichert_mono`, ✓. § 1a Abs 7: Räumde unter drei Zehnteln,
  Kahlfläche ohne jeglichen Bewuchs: `pflichtig_gdw` ✓.
* **§ 82 ForstG:** Abs 2 lit a „bei einer Breite bis zu 50 Meter über eine Länge von 600 Metern hinausgeht“ (`b ≤ 50`, `600 < l`), lit b „bei einer Breite über 50 Meter ein Ausmaß von 2 ha überschreitet“ (`50 < b`, `20000 < Fläche`): `grosskahlhieb_schmal`, `grosskahlhieb_breit`
  richtig; Nachrechnung: 10 m mal 601 m = 6 010 m², 50 m mal 600 m = 30 000 m² (nicht), 51 m mal 393 m = 20 043 m² (ja), 51 m mal 392 m = 19 992 m² (nein), 100 m mal 200 m = genau 20 000 m² (nein), `kein_grosskahlhieb_flaeche_max` (30 000, erreicht von 50 mal 600) ✓,
  `grosskahlhieb_kleine_flaeche` (≤ 20 000 m² und Großkahlhieb ⇒ Breite ≤ 50 und Länge ≥ 601) ✓, `grosskahlhieb_breite_mono` (51 mal 601 = 30 651 > 20 000) ✓. Abs 2 Satz 2 „angrenzende Kahlflächen oder noch nicht gesicherte Verjüngungen … anzurechnen“:
  `grosskahlhieb_anrechnung_mono` ist als Lesart gekennzeichnet (bei gleicher Breite). **Aber:** die Untergrenze aus der Rechtsprechung fehlt, siehe 3.1.
* **§ 6, § 6a, § 10 GmbHG:** 10 000 Euro Mindeststammkapital, 70 Euro je Stammeinlage, § 6 Abs 3 eine Einlage je Gesellschafter, § 6a Abs 1 „mindestens die Hälfte des Stammkapitals … bar“, § 10 Abs 1 „mindestens ein Viertel, jedenfalls aber ein Betrag von 70 Euro“,
  „Bareinlage voll eingezahlt“ unter 70 Euro, „mindestens insgesamt 5 000 Euro“: wie im Modell. `maengel_nil_iff` (alle Bedingungen von `maengel` zugleich) stimmt mit der Definition; `tauglich_folgerungen` (Stammkapital ≥ 10 000, `10 000 ≤ 2 · bar`, Einzahlung ≥ 5 000,
  `m · Anzahl ≤ Stammkapital`) richtig, ohne Ausnahme § 6a Abs 2 bis 4 (Hypothese `ausnahme6a = false`). `einzahlung_einzeln_genau` (eine Bareinlage B ≥ m: ok genau dann, wenn `B ≤ 4x`, `m ≤ x`, `5 000 Euro ≤ x`) und `einzahlung_einzeln_schwelle` (bis B = 20 000 Euro
  entscheidet `500 000 ≤ x`, ab 20 000 Euro `B ≤ 4x`): Nachgerechnet, bei B = 2 000 001 Cent ist ein Viertel 500 000,25 Cent, im Modell aufgerundet 500 001 (gekennzeichnet, § 10 sagt nichts zu Cent-Bruchteilen); die Beispiele auf beiden Seiten (2 000 000/500 000 ja,
  2 000 001/500 000 nein) stimmen. Die Obergrenze „x ≤ B“ fehlt im Modell: als Annahme dreimal ausgewiesen. Frage 142: 142 · 70 = 9 940 ≤ 10 000 < 10 010 = 143 · 70 ✓. FlexKapGG § 3 (Stammeinlage mindestens 1 Euro, abweichend von § 6 Abs 1 GmbHG), § 5 (Einzahlung
  mindestens ein Viertel, jedenfalls 1 Euro) und § 12 (Anwaltsurkunde bei Anteilsübertragung): wie zitiert; `tauglich_antitone` sagt nur etwas über die Prüfung `maengel`, das ist so benannt.
* **§ 52 LDG:** Abs 3 (Z 1 und 2: eine Wochenstunde, bei mehr als vier Anspruchsberechtigungen zwei; „nicht mehr als vier Wochenstunden“; „Darüber hinaus … 0,25 Wochenstunden“ an lehrgangsmäßigen Berufsschulen; Viertel-Satz), Abs 4 (EDV: bis 10 Anlagen 2, 11 bis 25 2,5, ab 26 3;
  Klassen bis 10 0,5, 11 bis 20 eine, ab 21 1,5), Abs 6, Abs 10 (je 28 Schüler, Werkstätten je 20), Abs 11 („mehr als 29 Abzugsstunden“: ab 30; „höchstens um so viele Wochenstunden, als … 23 übersteigt“; „ab 46 Abzugsstunden … bis zu drei weitere“), Abs 12 (Stichtag 31. Dezember;
  lehrgangsmäßig: alle Lehrgänge), Abs 18: Zahlen und Satzteile stimmen mit dem RIS-Text. Nachrechnung der Schwellen: 30 · 28 = 840, 46 · 28 = 1 288, 30 · 20 = 600, 46 · 20 = 920; `stellvertretung_summe` (23 bis 46 Abzugsstunden: Minimum + Überhang = 23) und
  `stellvertretungMinimum_null_iff` (genau ab 46) richtig; 4,25 = 4 + 0,25, 4,5 = 3 + 1,5 ✓. `gesamtminderung_deckel_wirkungslos`: Z 1 und Z 2 je höchstens 2 Wochenstunden, der Deckel von vier bindet nie; ob der Zuschlag unter den Deckel fällt, sagt der Text nicht (Lesart, im Kopf,
  in `gesamtminderung_hoechstens` und in der Frage gekennzeichnet). Die Lesart Abrundung auf volle Gruppen ist #277.
* **`stand.json`:** die Einträge ForstG § 13 (`NOR40029310`), § 82 (`NOR12132213`) und LDG § 52 (`NOR40277182`) tragen jetzt zusätzlich die neue Datei: richtig. Die Einträge GmbHG § 4, § 6, § 6a, § 10 fehlten (4.2), ergänzt. `FristenÜbk Art 11` ist nur an eine andere Stelle der Liste gerückt.
* **Zitate:** `python3 tools/zitate.py` auf den vier neuen Dateien und den zwei geänderten Fragen-Dateien: Ausgang 0 (HEAD und Arbeitsbaum). Anführungszeichen: „…“ steht bei Normwortlaut („nicht mehr als vier Wochenstunden“, „Darüber hinaus“, „mehr als 29“, „Breite“, „Länge“,
  „Anspruchsberechtigungen“, mit Auslassung „[…]“ bei Abs 11 Satz 3), Modellwerte stehen in »…«. Die Rechtsprechung zu 3.1 ist als sinngemäße Wiedergabe ohne Anführungszeichen geschrieben (`tools/zitate.py` findet Rechtssätze nicht im Normtext).

## Achse 2: Allaussagen, Annahmen, Lesarten

* **Echte Allaussagen:** Alle neuen Sätze quantifizieren über beliebige `Nat`-Eingaben (Jahre, Breite, Länge, Schüler, Abzugsstunden, Beträge) und beliebige `Einlage`, `Vertrag`, `Fassung` und sind bewiesen; `decide` steht nur in `example`, in den Fragen (Einzelwerte neben den
  Allaussagen) und in `frage_*`-Teilen. `einzahlung_einzeln_genau` und `abzugsstunden_ge_iff` sind Äquivalenzen für alle `n`, `x`, `B`. Ausgewiesene Entfaltungen („Definitionssatz“) sind als solche bezeichnet (`grosskahlhieb_schmal`, `stellvertretungNoetig_iff`, `weitere_gdw_stellvertretung` u. a.).
* **Richtungstest** (Wort für Wort, mit Zahlenbeispiel in beide Richtungen): `rechtzeitig_beginn_mono` (späterer Beginn schadet nie), `gesichert_mono` (mehr Perioden: bleibt gesichert), `pflichtig_mono` (weniger Überschirmung: Pflicht bleibt), `grosskahlhieb_breite_mono` (breiter: bleibt Großkahlhieb;
  50 mal 601 und 60 mal 601), `grosskahlhieb_anrechnung_mono`, `einzahlung_einlage_mono` (mehr einzahlen), `einzahlung_einlage_antitone`/`tauglich_antitone` (kleinerer Mindestbetrag: nicht strenger), `abzugsstunden_mono`, `leiterLehrverpflichtung_anti` (Leitung unterrichtet bei mehr Schülern nie mehr),
  `stellvertretungMinimum_anti`, `weitereUnterstuetzung_mono`, `erfuellt_mono`: alle in der richtigen Richtung, die Docstrings sagen »nie mehr/weniger« passend.
* **Keine bestehende Definition geändert:** keine entfernte Zeile in `AustrianLawLean/`. `Fragen/Lehrerdienstrecht.lean` und `Fragen/WasserWald.lean`: je ein zusätzlicher Import und neue Fragen am Ende; die bestehenden Fragen und ihre Antworten sind unverändert. `Fragen/GmbHGruendung.lean` neu (in `site/build.py` mit Gruppe 5 eingetragen).
  Kein neues `structure`, keine Bool-Voreinstellung (Ratchet 1 460 von 1 460, `python3 verify/kernlogik.py` Ausgang 0, eine bekannte Warnung `KMG/Prospektverfahren.lean`), keine `Wertung`-Projektion.
* **Größenwächter:** `site/befunde.md`, `site/faelle.md` nicht angefasst; `site/module.md` plus drei Zeilen (keine Ausnahmeseite); `verify/check_seitengroesse.sh` Ausgang 0, alle Ausnahmen unverändert.

## Klasse 3

**3.1 ForstG: Rechtsprechung zu § 82 nicht abgefragt; die Rechtecksätze gelten nur im Wortlaut-Modell** (`ForstG/WiederbewaldungAllaussagen.lean`, `laenge_ueber_600` Zeile 148, Befund »Ein Großkahlhieb kann klein sein«, Beispiel 1 m mal 601 m).
Der PR schreibt „keine neue Rechtsprechung“ und hat zu § 82 nichts abgefragt. Das Review fand mit einer Abfrage den Rechtssatz **VwGH 2003/10/0223** (3. 10. 2008, ECLI:AT:VWGH:2008:2003100223.X01): Ein Großkahlhieb im Hochwald im Sinn des § 82 Abs 1 lit b liegt
nach Abs 2 nur bei der Bildung von Kahlflächen vor, die das nach § 174 Abs 1 lit a Z 30 iVm § 85 Abs 1 lit a und b ForstG tatbildliche Flächenmaß von einem halben Hektar übersteigen. Das ist eine Untergrenze über den Wortlaut des Abs 2 hinaus (§ 85 Abs 1 lit a: „ab einer Größe von einem halben Hektar“,
der Rechtssatz sagt „übersteigen“). Das Modell `istGrosskahlhieb` (Bestand, `ForstG/Wiederbewaldung.lean`) kennt sie nicht. Folge für den PR: `laenge_ueber_600` (»jede Länge über 600 m bei jeder Breite«) und das Beispiel 1 m mal 601 m (601 m²) sagen für Rechtecke mit höchstens 5 000 m²
(länger als 600 m, also höchstens 8 m breit) mehr, als die Rechtsprechung gelten lässt; die Kernaussagen (Sprung bei 50 m, 2 ha, Monotonie, 10 m mal 601 m = 6 010 m² > 5 000 m², die Fragen mit 7 000 m² und 3 ha) bleiben richtig. **Behoben (nur Kennzeichnung, Modell unverändert):** Abschnitt »Rechtsprechung« im Kopf mit dem Rechtssatz
und dem zweiten Treffer (VwGH 87/10/0126, ohne Einfluss), eine Modellannahme »Untergrenze von einem halben Hektar (Rechtsprechung, nicht modelliert)«, Eintrag unter »Nicht modelliert«, Zusatz im Befund, im Docstring von `laenge_ueber_600` und im Beispiel-Docstring, ein Satz in der Frage `frage_schmaler_streifen`;
`stand.json` bekommt die Beobachtungszeile `ForstG §82 (Vwgh)` für `WiederbewaldungAllaussagen.lean`. Eine Änderung von `istGrosskahlhieb` wäre eine Definitionsänderung eines veröffentlichten Moduls (siehe Issue-Kandidaten).

## Klasse 4

**4.1 ForstG, Abs 5 Satz 2:** Das neue Modul behauptet »beide Grenzen werden erreicht« (Y + 7, Y + 10), ohne dass im Modul steht, dass die Notlage-Verlängerung für Wälder nach §§ 21, 25 Abs 1, 27 Abs 1 nicht gilt (nur in `Fragen/WasserWald.lean` und im Bestandsmodul). **Behoben:** in der Modellannahme »Ein Verlängerungsgrund« ergänzt, mit dem Hinweis, dass die Grenze Y + 7 für diese Wälder nicht erreichbar ist.

**4.2 `stand.json`, GmbHG § 4, § 6, § 6a, § 10:** `GmbHG/GruendungAllaussagen.lean` zitiert alle vier Normen (Kopf und Docstrings), ist aber nur für ForstG und LDG eingetragen worden; die vier `dateien`-Listen nannten nur `Gruendung.lean`. **Behoben:** je die neue Datei ergänzt (Menge der Einträge sonst unverändert).

**4.3 `Fragen/GmbHGruendung.lean`:** (a) `frage_fuenftausend_bis_zwanzigtausend` fragt »und wo hört das auf?« und antwortet allgemein (`einzahlung_einzeln_schwelle`), der Lean-Satz bewies nur drei Einzelwerte. **Behoben:** zwei Allaussage-Teile (`∀ B x`, bis und ab 20 000 Euro) ergänzt und im Docstring benannt.
(b) `frage_gesellschafter_hoechstzahl`: Die Frage lautete »kann eine GmbH … höchstens haben«, der Satz zählt die Stammeinlagen eines Gründungsvertrags (Annahme steht, aber nicht in der Frage); dass 142 erreicht wird, war nicht gezeigt. **Behoben:** »bei der Gründung« in die Frage, Beispiel mit 141 Einlagen zu 70 Euro und einer zu 130 Euro (siehe 4.4).

**4.4 Beispiele schließen Lücken in Definitionen der Abhängigkeit `GmbHG/Gruendung.lean`** (Mutationstest): `mindestStammeinlage` (7 000 Cent) war durch keinen Satz fest (6 999 und 7 001 überlebten; auch `frage_gesellschafter_hoechstzahl` hält 142 für jeden Wert von 6 994 bis 7 042), ebenso die Grenze `minBetrag ≤ Stammeinlage` (genau 70 Euro),
die Sacheinlage in `Einlage.stammeinlage` (`bar + sach`), die Grenze »genau die Hälfte in bar« (`stammkapital ≤ 2 · bar`), die Ausnahme `ausnahme6a` bei `barAnteilOk` und `einzahlungGesamtOk` (gar kein Beispiel mit `ausnahme6a = true`) und `vereinfachtMoeglich` (`&&` statt `||`). **Behoben:** Abschnitt
»Ergänzungen aus dem Review (Mutationstest)« in `GmbHG/GruendungAllaussagen.lean` (Zeile 204 ff.): vier `example` (142 Einlagen und 69,99 Euro; Hälfte bar mit Sacheinlage, auch 4 999,99 Euro; Ausnahme § 6a mit 3 000 Euro bar und voll eingezahlt, ohne Ausnahme und mit 2 999,99 Euro; vereinfachte Gründung). Keine Definition geändert.

## Mutationstest

Arbeitskopien nur im Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/27ecc629-fd1a-4d6b-8c31-00359541f4a5/scratchpad/pr938` (keine Datei im Arbeitsbaum): `FQ.lean` = `ForstG/Wiederbewaldung.lean` + `WiederbewaldungAllaussagen.lean` + die drei neuen Fragen aus `Fragen/WasserWald.lean` in einer Datei
(damit die Definitionen mutierbar sind), `GQ.lean` = `GmbHG/Gruendung.lean` + `GruendungAllaussagen.lean` + `Fragen/GmbHGruendung.lean`, `LQ.lean` = `LDG/Berufsschule.lean` + `BerufsschuleAllaussagen.lean` + die zwei neuen Fragen aus `Fragen/Lehrerdienstrecht.lean`; Skripte `mech.py`, `hand.py`, `hand_F.py`, `hand_G.py`, `hand_L.py`.
Lean nur über `tools/begrenzt.sh lake env lean -M 3072` (`BEGRENZT_MAX=5G`); **Kontrolllauf** ohne Mutation: alle sechs Dateien (die drei Kombidateien und die drei Fragen-Dateien) Ausgang 0. Mutiert wurde nur Code außerhalb von Kommentaren und Beweisen (Definitionen, Satzaussagen, Beispiele): jede Zahl um ± 1, `≤`/`<`/`≥`/`>`,
`∧`/`∨`, `&&`/`||`, `+`/`-`, `min`/`max`, `true`/`false`, `some true`/`some false`, einzeln. Dazu **gezielt von Hand** (je Definition und Satz: Zweige vertauscht, Bedingung gestrichen, Konstanten vertauscht, Schwellen und Richtungen der Sätze).

* **Mechanisch, PR-Teil (neue Sätze, Beispiele und Fragen):** Stand des PR **545 von 916** getötet (ForstG 174 von 353, GmbHG 111 von 180, LDG 260 von 383). Arbeitsbaum nach meinen Ergänzungen **613 von 996** (GmbHG 179 von 260; ForstG und LDG unverändert; die Messung der GmbHG-Datei ist vor dem letzten Beispiel zu `vereinfachtMoeglich`,
  das einzeln nachgetestet ist: 3 von 3).
* **Mechanisch, Definitionen der Abhängigkeiten** (`Wiederbewaldung`, `Gruendung`, `Berufsschule`, jede Zeile eines `def`): Stand des PR **220 von 234** (ForstG 36 von 36, LDG 130 von 134, GmbHG 54 von 64); Arbeitsbaum **228 von 234** (GmbHG 62 von 64).
* **Von Hand an Definitionen und Satzaussagen:** Stand des PR **128 von 138** (ForstG 42 von 43, GmbHG 39 von 47, LDG 47 von 48); Arbeitsbaum **135 von 138** (GmbHG 46 von 47). Zusammen **getötet/gesamt: Stand des PR 893 von 1 288, Arbeitsbaum 976 von 1 368** (ohne das letzte `vereinfachtMoeglich`-Beispiel).
* **Überlebende im PR-Teil** (Arbeitsbaum: 383 von 996 mechanisch, 3 von Hand), erklärt: (a) **Abschwächungen** von Sätzen (kein Mangel; schärfere Fassung getötet): `≤` → `<` in Voraussetzungen der Monotoniesätze (`rechtzeitig_beginn_mono`, `pflichtig_mono`, `gesichert_mono`, `einzahlung_einlage_mono`,
  `leiterLehrverpflichtung_anti`, `stellvertretungMinimum_anti`, `weitereUnterstuetzung_mono`, `grosskahlhieb_anrechnung_mono`, EDV-Monotonie), schwächere Schranken (`m ≤ b + 8` bei `notlage`, `≤ 30 001`, `≤ 451`, `lv / 3`, `Länge ≥ 600`, `Breite ≤ 51`); die scharfen Fassungen (`+ 6`, `+ 9`, `29 999`, `449`, `lv / 5`) sind getötet. Besonders: `stellvertretung_summe` gilt
  auch ab `abzug = 22` und darunter (`h1 : 23 ≤ abzug` ist nicht nötig; die Bedingung stammt aus der Prosa »zwischen 23 und 46«, harmlos).
  (b) **Beispiele, Plateau:** ein Zahlenwert im selben `example`, den eine zweite Auswertung festlegt (2026 in `rechtzeitig 2026 2 2033` neben `… 2034`; 7 000 m² statt 8 000; 4 statt 5 Anspruchsberechtigungen u. ä.); die Grenzen selbst sind durch die Allaussagen getötet (alle Schwellen 50/600/20 000, 29/30, 45/46, 840/1 288, 600/920,
  2 000 000, 500 000 mutiert und getötet). (c) **Bool-Argumente von Fragen:** `kahlhieb false …` (Nicht-Hochwald) oder `waldzustand 29 false` (Bewuchs falsch, aber Kahlfläche ist ebenfalls wiederzubewalden) geben dasselbe Ergebnis; `einzahlungOk … true` bei Beträgen über 5 000 Euro (die Ausnahme greift nur unter 5 000 Euro Bar). (d) `∧` → `∨` in `example`-Konjunktionen
  über wahre Glieder.
* **Überlebende in den Definitionen der Abhängigkeiten, Arbeitsbaum** (6 von 234): vier gleichwertige in `LDG/Berufsschule.lean` (`23 - min abzug 24` und `min (abzug - 23) 24` ergeben in `Nat` dasselbe wie 23; zwei Datumsgrenzen mit Tag 0 statt 1 unterscheiden sich für gültige Daten nicht) und zwei in `GmbHG/Gruendung.lean`:
  Zeile 163 `bar < 5 000 Euro` → `≤` (gleichwertig: bei genau 5 000 Euro Bar ist der erste Teil schon wahr) und `stammkapitalOk` (**ungenutzte Definition**, kein Satz ruft sie auf; `maengel` rechnet `mindestStammkapital ≤ k` selbst; kein Fund, nur Hinweis). Im Stand des PR überlebten in `Gruendung.lean` außerdem
  acht Definitionsmutanten (`mindestStammeinlage` 7 000 ± 1, `bar - sach`, `<` statt `≤` bei der Mindesteinlage, Faktor 1 statt 2 und `<` bei der Hälfte in bar, `<` bei der Einzahlung der Ausnahme, `&&` → `||` bei `vereinfachtMoeglich`), alle durch 4.4 getötet, und vier Zahlen der Beispieldefinition `vertragKleineEinlage` (Plateau, im Arbeitsbaum dem PR-Teil zugerechnet).
  Von Hand überlebten im Arbeitsbaum drei von 138: `stammkapitalOk` (s. o.), die abgeschwächte Hypothese `notlage` statt `grossflaechigerSchaden` in `schaden_spaetestens_jahr_plus_10` und `h1 : 22 ≤ abzug` in `stellvertretung_summe` (beide Sätze bleiben wahr, schwächere Fassung).
* **Nicht mutiert:** `site/`-Dateien und die Prosa der Befunde und Docstrings sind kein Code; deren Zahlen (Y + 7, Y + 10, 10 m mal 601 m, 142, 4,25, 4,5, 840, 1 288, 600, 920) von Hand gegen das RIS nachgerechnet (Achse 1).

## Gate (Arbeitsbaum nach meinen Änderungen)

`tools/begrenzt.sh lake build AustrianLawLean --wfail`: 0; `verify/check_sources.sh`: 0; `tools/begrenzt.sh lake env lean verify/Axioms.lean`: 0; `python3 verify/test_ris.py`: 0; `verify/check_snapshots.sh`: 0; `verify/check_links.sh`: 0; `python3 verify/kernlogik.py`: 0 (1 460 von 1 460, 0 harte Verstöße, eine bekannte Warnung `KMG/Prospektverfahren.lean`);
`verify/check_seitengroesse.sh`: 0 (alle Ausnahmen unverändert, `site/befunde.md` und `site/faelle.md` nicht angefasst). `python3 tools/zitate.py` auf den neuen und geänderten Dateien: 0.

## Geänderte Dateien (Arbeitsbaum, nicht committet)

`AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` (Rechtsprechung, Modellannahme und Hinweise zu 3.1 und 4.1; Kommentare, keine Aussage geändert), `AustrianLawLean/GmbHG/GruendungAllaussagen.lean` (Abschnitt »Ergänzungen aus dem Review«, vier Beispiele), `AustrianLawLean/Fragen/GmbHGruendung.lean` (Allaussage-Teile, Frage präzisiert),
`AustrianLawLean/Fragen/WasserWald.lean` (ein Satz im Docstring), `stand.json` (GmbHG vier `dateien`-Listen, Beobachtungszeile `ForstG §82`), diese Berichtsdatei.

## Issue-Kandidaten

1. **ForstG § 82 Abs 2: `istGrosskahlhieb` kennt die Untergrenze von einem halben Hektar nicht (VwGH 2003/10/0223, RS vom 3. 10. 2008, ECLI:AT:VWGH:2008:2003100223.X01).** Das Modell nennt einen Streifen von 1 m mal 601 m (601 m²) einen Großkahlhieb; nach dem Rechtssatz liegt ein Großkahlhieb nur bei einer Kahlfläche über einem halben Hektar vor (§ 85 Abs 1 lit a und b:
   „ab einer Größe von einem halben Hektar“ für die Fällungsbewilligung; Rechtssatz und Norm unterscheiden sich in »übersteigen« und »ab«). Vorschlag: zusätzlicher Parameter oder Bedingung in `istGrosskahlhieb`, Rechtssatz als Rechtsprechungssatz kennzeichnen, die Sätze `laenge_ueber_600` und die 1-m-Beispiele danach anpassen; weitere Rechtsprechung zu § 85 und § 82 vorher abfragen.
   Betrifft nur Rechtecke unter 5 000 m².
2. **ForstG § 13 Abs 5 und 6:** Ob die Verlängerung wegen Notlage (bis zu zwei Jahre, Abs 5 „die gemäß den Abs. 2 und 3 vorgeschriebenen Fristen“) zu einer nach Abs 6 verlängerten Frist hinzutreten kann (dann bis Y + 12): vom Autor als offen gekennzeichnet; erst bei einer Fundstelle in Rechtsprechung oder Lehre ein Issue.

## CORRECTIONS.md-Kandidat

Keine. Es gibt keinen Fund der Klasse 1 oder 2; 3.1 ist eine Kennzeichnung der Reichweite neuer Sätze (Wortlaut-Modell), keine Korrektur eines veröffentlichten Ergebnisses (`istGrosskahlhieb` ist unverändert; erst eine Änderung der Definition, Issue-Kandidat 1, wäre ein Eintrag).
