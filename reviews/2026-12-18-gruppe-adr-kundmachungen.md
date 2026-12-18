# Gruppe „Kundmachungen zum ADR“ formal erfasst: Bericht (18. 12. 2026)

Branch `gruppe-adr` (Worktree `austrian-law-lean-adr`), lokal committet, nicht gepusht. Der Bericht ist nach dem Review und dem Fix (siehe „Review und Fix“ am Ende) auf dem Stand des Fixes. Gruppe `adr-kundmachungen`: **98 Kundmachungen** zu den Sondervereinbarungen nach Art. 4 Abs 3 ADR. Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen. Issue #1143 ist nicht geändert. An das RIS wurde nichts gemeldet; es gibt keine Seite unter `site/ris-abweichungen/`.

## Was die Gruppe ist

Regel in `site/gesetzesgruppen.json`: Typ `K` oder `Vertrag – Multilateral`, Titel beginnt mit „ADR“, Kreis Bund, **ohne** das ADR selbst (Staatsvertrag 10011448). Das sind **81 Kundmachungen des Bundesministers (Typ K)** (Widerrufe, BGBl. alt 1990 bis 1996 und BGBl. III 1997 bis 1999) und **17 Sondervereinbarungen** („Vertrag – Multilateral“, M-Nummern).

| Art | Zahl | Teil des BGBl. |
|---|---|---|
| Widerruf mit Schreiben und Bestätigung (`widerruf`) | 26 | 69 Widerrufe + 10 Vereinbarungen im ungeteilten BGBl. (79); 12 Widerrufe + 7 Vereinbarungen im Teil III (19) |
| Kundmachung, dass die Vereinbarung ‚für obsolet erklärt‘ wurde (`obsolet`): 53 ohne Schreiben durch Änderungen der Anlagen A und B des ADR, BGBl. Nr. 634/1996 durch eine neuere Vereinbarung (BGBl. Nr. 525/1996), BGBl. Nr. 232/1996 mit Schreiben Deutschlands (Seite ‚andere‘) | 55 | |
| Sondervereinbarung (`vereinbarung`) | 17 | |

**Vollständig erfasst:** alle 98 haben Fundstelle, Art, **Ausgabetag (= Tag der Kundmachung)** und Inkrafttreten; den Ausgabetag liefern 96 gedruckte Stücke (BgblAlt/BgblPdf), 2 BgblAuth (BGBl. III Nr. 41/2025 und 162/2025). Bei den 81 Widerrufen sind außerdem gelesen: Eingang (Paragraph, Absatz, Ziffer, Jahr), Außerkrafttreten der Vereinbarung, widerrufene Fundstellen (156, alle verschieden), Fußnote (67), Schreiben (24), Datierung der Kundmachung des Ministers (7). Bei den 17 Sondervereinbarungen: Nummer (7 mit ‚M …‘), Staaten (89 von 98 gelesen, siehe unten), Beitritte und Geltungsbereich (16 mit Staatenliste), Unterzeichnung (7), Geltung ab/bis, Grundlage im ADR (Randnummer oder Abschnitt).

**Teilweise erfasst (`none`, nie geraten):** Staaten bei 9 Kundmachungen nicht gelesen (zwei Widerrufe, die mehrere Abkommen mit verschiedenen Staatenlisten zusammenfassen: 10012763 und 10012764; sieben Sondervereinbarungen, deren Titel kein „zwischen …“ trägt). Fußnote bei 31 nicht vorhanden (nicht anwendbar). Unterzeichnung bei den 91 anderen nicht gelesen.

## Rechtsgrundlagen (wörtlich im Kopf von `AdrKundmachungen.lean`)

* Art. 4 Abs 3 ADR (Sonderabkommen); Anl. 1 zum ADR, Anmerkung (Anlagen A und B mit Wirkung 1. 7. 2001 und 1. 1. 2003 vollkommen geändert, nur durch Auflage kundgemacht).
* **BGBlG 1985** § 2 Abs 1 lit. b, Abs 2 (sonstige Kundmachungen der Bundesminister) und Abs 3, § 4 Abs 1; **Bundesgesetzblatt 1996** (BGBl. Nr. 660/1996) § 2 Abs 5 Z 1 und Z 5 (Teil III) und Abs 6, § 4; **BGBlG 2004** § 5 Abs 1 Z 1 und 6, § 11 Abs 1. Fassungen je Tag, lückenlos ab 24. 5. 1985: `kundmachung` zehn Fassungen (NOR12011373 … NOR40263273), `beginn` drei (NOR12011375, NOR12015591, NOR40045914), als `rechtsgrundlagen` in den Daten (Dokumentnummern nur im Modulkopf und in den Daten). Alle zitierten Fassungen stehen seit dem Fix in `stand/` (Einträge zu BGBlG 1985 § 2, Bundesgesetzblatt 1996 § 2, BGBlG 2004 § 5 und die neue Datei `stand/ADR-10011448.json` für Art. 4 und Anl. 1 des ADR).
* Die ADR-Anlagen A und B (Rn. 2010, Rn. 10 602, Abschnitt 1.5.1) stehen **nicht** im RIS. Die Fünf-Jahres-Regel (1.5.1.3) und der Tag der Umstellung sind deshalb **Eingaben ohne Voreinstellung** (`laufzeitHoechstens jahre`, `grundlageZurZeit umstellung`).

## Aufbau

* `AustrianLawLean/Gruppen/AdrKundmachungen.lean`: Schema (`Art`, `Beleg`, `Seite`, `Eingang`, `Fassung`, `Rechtsgrundlagen`, `Kundmachung`), Prüffunktionen; baut in unter 1 s.
* `AdrKundmachungenDaten.lean`: die 98 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe adr-kundmachungen` (nicht von Hand); baut in unter 1 s.
* `AdrKundmachungenPruefung.lean`: 39 Theoreme mit `decide +kernel`; baut in rund 10 s (Gesamtbau der drei Module rund 13 s).
* `tools/gruppen_formal.py`: Abschnitt „Gruppe 11: Kundmachungen zum ADR“ (`adr`, `adr_fund`, `adr_staaten`, `adr_stueck_ausgabe`, `adr_widerrufene`, `adr_bgblg_fassungen`, `adr_lean` …), Teil III bei `Quelle.bgbl_auth` und `bgbl_stueck`.
* `verify/test_gruppen_formal.py`: `TestAdr` mit 15 Tests aus echten Textbeispielen (BGBl. Nr. 120/1990-Widerruf, BGBl. Nr. 410/1994 im Stück 119, M 361, M 76, M 368, Stück 15 von 1996 und Stück 119 von 1994); `verify/test_gesetzesgruppen.py`: die unabhängige Zählung beachtet `regel["ohne"]`.
* `site/gesetzesgruppen.json`, `AustrianLawLean.lean`, `site/module.md` (Modultabellen-Zeile in beiden Modulen). **Nichts in `stand/`**: die Kundmachungen stehen nur als Instanzen, die Rechtsgrundlagen als Daten.

## Sätze (39 Theoreme)

Art: **R** Rechtssatz, **H** Hinweis (`nein` ist auffällig, kein Verstoß), **K** Konsistenz des Bestands (kein Rechtssatz), **Ratsche** Zählsatz.

| Satz | Art | Inhalt |
|---|---|---|
| `adr_bestand_zaehlt` | Ratsche | 98 Kundmachungen; 26/55/17 je Art; 79/19 je Teil; keine Dopplungen; Ausgabetag überall |
| `fassungen_belege` | K | Fassungsketten lückenlos, erste am 24. 5. 1985, letzte ohne Ende, Wechsel am 1. 1. 1997 und 1. 1. 2004 |
| `adr_inkraft_stimmt_daten` | R | Widerruf tritt am Folgetag des Ausgabetags in Kraft (§ 4 Abs 1 / § 11 Abs 1): 81 `ja`, 0 `nein`, 17 `offen` (Sondervereinbarungen nicht anwendbar; Annahme: verbindlicher Inhalt des Widerrufs) |
| `teil_passt_daten` | R | Teil des BGBl. passt zum Ausgabetag: 98 `ja` |
| `adr_eingang_passt_daten` | H | Eingang nennt die am Tag geltende Vorschrift: 80 `ja`, 1 `nein` (BGBl. Nr. 585/1990), 17 `offen` |
| `reihenfolge_daten` | H | Schreiben ≤ Außerkrafttreten ≤ Ausgabetag, Datierung ≤ Ausgabetag: 81 `ja` |
| `inkraft_nach_ausgabe_daten` | H | Inkrafttreten nach Ausgabetag: 87 `ja`, 11 `nein` (10 Verträge 1995/96, BGBl. III Nr. 162/2025) |
| `ende_und_laufzeit_daten` | H | Ende der Geltung stimmt mit dem Wortlaut (M 361 `ja`, M 368 `nein`); Laufzeit ≤ 5 Jahre (Eingabe) |
| `grundlage_zur_zeit_daten` | H (Eingabe) | Randnummer vor, Abschnitt ab der Umstellung (Tag als Eingabe, 1. 7. 2001 und 1. 1. 2003 liefern dasselbe) |
| `zahl_stimmt_daten` | H | Zahl im Titel = Zahl der Fundstellen im Wortlaut: 81 `ja` |
| `widerruf_einmal_daten` | H | keine Vereinbarung wird zweimal widerrufen |
| `unterzeichnet_daten` | H | Unterzeichnung vor Ausgabetag: 7 `ja`, 91 `offen` |
| `jahrgang_passt_daten` | K | Jahrgang = Jahr des Ausgabetags (98) |
| `aelter_daten` | K | widerrufene Vereinbarung und Fußnote sind älter als der Widerruf |
| `adr_seite_passt_daten` | K | Seite des Widerrufs passt zu Art und Schreiben (‚obsolet‘ nur ohne Schreiben): 81 `ja` |
| `adr_staaten_passen_daten` | K | Staatenliste nennt Österreich, ≥ 2 Staaten, ohne Wiederholung; bei den 9 Vereinbarungen 1995/96 gleich den eigenen Beitritten im Kopf: 89 `ja` |
| `adr_stelle_folgt_daten` | K | Ressortbezeichnung wechselt nur in der Reihenfolge der Zeit (3 Bezeichnungen): 81 `ja` |
| `adr_felder_zaehlt` | Ratsche | Verteilung von Seite, Ressort, Grundlage und Staaten (hält fest, was kein zweites Feld belegt) |
| `beitritt_daten` | K | kein Beitritt vor der Vereinbarung; Geltungsbereich stimmt mit den Beitritten (8 mit Kopf) |
| 14 Gegenproben (`adr_inkraft_` … `adr_fassungen_`, `hilfen_gegenproben`, dazu `adr_seite_`, `adr_staaten_`, `adr_stelle_gegenproben`) | | erfundene Kundmachung (`muster`, `musterV`): jede Prüfung liefert `ja`, `nein`, `offen`, an jeder Fassungsgrenze |
| 6 `handmutanten_*` (davon `adr_handmutanten_felder`) | | je eine Angabe der echten Daten verändert, der Datensatz fällt |

Nicht in den Sätzen: Zählsätze über Regressionen (nur als Ratsche), RIS-Nummern der Einzelfälle (Fundstellen statt Nummern), Zeit-Verstöße als `nein`, die keine sind (nur Hinweise).

## Lücken, Dubletten, Auffälliges

* **Lücke (nicht in der Gruppe):** BgblAuth-Titelsuche findet für 2004 bis 2026 mindestens **216** weitere Kundmachungen zu Sondervereinbarungen (76 verschiedene M-Nummern, M 100 bis M 368; nur M 361 und M 368 sind im konsolidierten Bestand), dazu 8 „Änderungen der Anlagen A und B“ (BGBl. III Nr. 156/2004 …). Sie sind kein Teil des Bestands im RIS (`site/umfang.json`). Nicht auf Vollständigkeit geprüft.
* **Bewusst nicht in der Gruppe:** 20000516 (RID), 20009961 (ADN LNG), 20012983 (RID 4/2025), 20010706 (Gefahrgutbeförderungsverordnung Geringe Mengen); das ADR selbst (10011448).
* Keine Dubletten: 156 widerrufene Fundstellen alle verschieden, keine steht noch im Bestand; 21 Widerrufe fassen mehrere zusammen (bis 14).
* 15 der 17 Sondervereinbarungen haben im RIS kein Ende der Geltung, obwohl die Randnummern der Anlagen A und B seit 2001/2003 nicht mehr bestehen (auffällig, kein Befund über die Wirksamkeit).
* Zehn Sondervereinbarungen (1995/96) sind **vor** dem Ausgabetag in Kraft (längste Verspätung: BGBl. Nr. 407/1996, in Kraft 30. 10. 1995, ausgegeben 14. 8. 1996); M 368 in Kraft 21. 9. 2025, ausgegeben 16. 10. 2025. Staatsverträge dürfen das (§ 11 Abs 1 BGBlG 2004: „soweit … ausdrücklich anderes bestimmt“).

## RIS-Kandidaten (nicht gemeldet, nicht auf der Seite)

1. **BGBl. Nr. 585/1990** (10011965): RIS-Text „Bundesgesetzblatt **1983**“, das gedruckte Stück 232 vom 18. 9. 1990 (BgblAlt-PDF) sagt „Bundesgesetzblatt **1985**“; außerdem „Rn. **2O**10“ (Buchstabe O) und im Titel „Bundesminister“ statt „Bundesministers“. Am gedruckten Stück bestätigt; Kandidat für einen Schreibfehler im RIS.
2. **BGBl. III Nr. 162/2025 (M 368)**: Wortlaut „bis zum **20.** September 2030“, RIS-Außerkrafttreten **19. 9. 2030** (M 361: Wortlaut und RIS 31. 12. 2026 stimmen überein). **Am Original nicht bestätigbar**: BgblAuth-PDF/HTML enthalten nur die Anlagen („siehe Anlagen“).
3. Kleinere Schreibfehler im RIS-Text: „diesen Widerrufen zugestimmt“ (BGBl. Nr. 481/1992), „Vereinbarung zwischen, dem“ (692/1990), „in Kraft getreten Änderungen“ (475/1993); Kopf des RIS schneidet „Tschechische R“ ab. Keine Kandidaten mit Rechtswirkung; der Parser toleriert sie.

## Prüfungen

* `lake build AustrianLawLean.Gruppen.AdrKundmachungen` (0,5 s), `…Daten` (0,7 s), `…Pruefung` (10 s; zusammen 13 s): alle OK, kein `native_decide`, kein `sorry`, kein Axiom.
* `python3 tools/zitate.py` (beide Lean-Dateien), `python3 tools/hinweise.py` (drei Dateien: 0 Fehler, 0 Hinweise), `python3 tools/gruppen_formal.py --pruefen` (Daten stimmen mit der erzeugten Fassung überein; offen nur 10012763 und 10012764 „Staaten nicht gelesen“), `python3 tools/gruppen_erfasst.py` (98 Instanzen, 196 Dokumente), `python3 tools/module_erzeugen.py --pruefen` (2803 Module), `bash verify/check_sources.sh`, `verify/hash_gate.py`, `verify/test_ris.py` (87 Tests), `verify/zitate_gate.py` (4464 Fehlzitate, Bestand 4494: nicht mehr), `verify/test_gruppen_formal.py` (190 Tests), `verify/test_gesetzesgruppen.py` (69 Tests): alle OK.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/AdrKundmachungen.lean --saetze-in …Pruefung.lean --mut ~/scratch/mut/adr -j 2`:

* **Erster Lauf:** 150 Mutanten, 128 gültig, 124 getötet, **4 überlebt**: `keine` (zwei Mutanten; die Funktion war **ungenutzt**, gelöscht), `lueckenlos` (`none => false` → `true`; neue Gegenprobe `lueckenlos [{ f1 with bis := none }, f2] = false`), `fussnoteAelter` (`none => offen` bei verschiedenen Teilen im selben Jahrgang → `ja`; neue Gegenprobe mit Fußnote im Teil III desselben Jahrgangs `offen`).
* **Zweiter Lauf (Endstand):** 147 Mutanten, 126 gültig, **126 getötet, 0 überlebt**, 21 ungültig (Fehler in der Definition, kein Mutant).
* Sätze ohne brechenden Mutanten: `adr_bestand_zaehlt` (Ratsche über die **Daten**; die Datei mutiert nur Prüffunktionen, die Ratsche fällt mit jeder Änderung des Bestands, nicht der Definition). Definitionen ohne gültigen Mutanten: `fassungAm` und `istAbschnitt` (jeder Mutant ist ein Typfehler); beide haben Gegenproben (`adr_fassungen_gegenproben`, `grundlage_gegenproben`) an jeder Grenze. Die Warnung „Zwischenmodul bleibt unverändert“ betrifft `AdrKundmachungenDaten` (0 Sätze, nur Daten, keine Prüfung dort); `--zwischen-neu` wurde nicht eigens gelaufen.

## Nicht geprüft

* ADR Anlagen A und B (Rn. 2010, Rn. 10 602, 1.5.1) nicht im RIS: die Regeln dazu sind Eingaben (Fünf-Jahres-Grenze, Umstellungstag), keine Rechtssätze.
* Zuständigkeit des Ministers für die Kundmachung (Bundesministeriengesetz) nicht modelliert.
* Die 216 nur in BgblAuth stehenden Kundmachungen 2004 bis 2026 nicht aufgenommen; der Bestand ist der des konsolidierten Rechts.
* M 368: Original-Text nicht prüfbar (nur Anlagen im PDF).
* Staaten bei 9 Kundmachungen nicht gelesen, Unterzeichnung bei 91 nicht gelesen.
* Kein Gate, kein Vollbau, kein Astro-Build (Auftrag); die Karte/Seite der Gruppe im Browser nicht angesehen.

## Review und Fix (18. 12. 2026)

Der Review steht in `reviews/2026-12-18-gruppe-adr-kundmachungen-review.md` (Commit 8027cb2e, Empfehlung: nach Fixes mergen). Der Fix auf demselben Branch:

**A) Gate: Fassungen in `stand/`.** `verify/check_sources.sh` meldete acht zitierte Fassungen, die in `stand/` fehlten: NOR12011373 (BGBlG 1985 § 2), NOR12015589, NOR12016978, NOR40018124 (Bundesgesetzblatt 1996 § 2), NOR40045908, NOR40263273 (BGBlG 2004 § 5), NOR40084665 (ADR Art. 4) und NOR40104517 (ADR Anl. 1). Eingetragen: BGBlG 1985 § 2 (`ausser_kraft` 1996-12-31, wie § 4), Bundesgesetzblatt 1996 § 2 (letzte Fassung NOR40018124, `historisch` NOR12015589 und NOR12016978, `ausser_kraft` 2003-12-31), BGBlG 2004 § 5 (geltende Fassung NOR40263273, `historisch` NOR40045908; die vier mittleren Fassungen stehen nur als Dokumentnummern in den Daten), neue Datei `stand/ADR-10011448.json` (Art. 4 mit Hash, Anl. 1 ohne Hash: Anlagen haben keinen). Hash über `python3 tools/ris.py stand --hash-nachtragen --gesetz …` (zwei Abfragen); die schon vorhandenen Einträge zu § 4 und § 11 nennen die Datei jetzt auch. `python3 tools/stand_daten.py pruefen`: 751 Dateien OK; `bash verify/check_sources.sh`: Ausgang 0 („zitierte Fassung … fehlt“ kommt nicht mehr vor).

**Muss.**

* **M1 (Inkrafttreten der Sondervereinbarungen):** „Staatsverträge dürfen das“ ist gestrichen (Kopf, `inkraftNachAusgabe`, `inkraftStimmt`, Satzkommentar, Bericht). Stattdessen: Der Text der Kundmachung nennt das Inkrafttreten selbst; das ist eine Mitteilung des völkerrechtlichen Inkrafttretens, keine Aussage über die innerstaatliche Verbindlichkeit (nicht modelliert; Einordnung der Sondervereinbarungen als Vereinbarungen der zuständigen Behörden, ‚Nicht modelliert‘ im Kopf). Neu im Kopf, wörtlich und gegen die Dokumente gelesen: § 2 Abs 1 lit. b und Abs 3 BGBlG 1985, § 2 Abs 6 des Bundesgesetzblattes 1996 (in allen drei Fassungen gleich). Der Satz bleibt Hinweis, `nein` kein Verstoß.
* **M2 (M 368):** als am Original bestätigt dargestellt (authentische Anlagen: deutsch „… jedoch frühestens ab 21. September 2025 bis zum 20. September 2030“, englisch „from 21 September 2025 until 20 September 2030“; Ausgabetag und Unterzeichnungstage vom Stück bestätigt); im Bericht, im Kopf der Prüfung und im Satzkommentar. **Weiterhin keine Seite** unter `site/ris-abweichungen/` und **nichts gemeldet**; vermerkt in `~/scratch/ris-kandidaten.md` (außerhalb des Repos).
* **M3 (`seite`, `obsolet`):** Erzeuger `tools/gruppen_formal.py` (`adr_seite`): ‚seitens …‘ (Schreiben der anderen Seite) wird vor ‚obsolet‘ geprüft; Test `test_obsolet_mit_schreiben_ist_andere_seite` mit dem echten Text von BGBl. Nr. 232/1996 (und der Gegenprobe Nr. 262/1993 ohne Schreiben); Daten neu erzeugt: genau eine Zeile ändert sich (`seite := some .andere` bei BGBl. Nr. 232/1996), `--pruefen` stimmt. Die Beschreibung von `Art.obsolet`, `Seite` und `fussnote` sagt jetzt: ‚für obsolet erklärt‘, meist durch Änderung der Anlagen, einmal (BGBl. Nr. 634/1996) durch eine neuere Vereinbarung (BGBl. Nr. 525/1996), einmal (Nr. 232/1996) mit Schreiben Deutschlands; die Tabelle ‚Art‘ ist angepasst. Die Art `obsolet` wurde nicht getrennt (der Satz `fussnoteAelter` bleibt richtig).
* **M4 (Satznamen):** Vorsilbe `adr_` für `bestand_zaehlt`, `inkraft_stimmt_daten`, `eingang_passt_daten`, `inkraft_gegenproben`, `eingang_gegenproben`, `fassungen_gegenproben` (Prüfmodul, Bericht, Modultabelle); `python3 tools/module_erzeugen.py` hat `site/module.md` nachgezogen. Alle neuen Sätze tragen die Vorsilbe; es gibt keine Doppelung mehr in den `theorem`-Namen des Repos.

**Soll.**

* **S1 (Felder ohne Satz):** neue Konsistenzfunktionen `seitePasst`, `staatenPasst`, `stelleFolgt` (Schema) und Sätze `adr_seite_passt_daten`, `adr_staaten_passen_daten`, `adr_stelle_folgt_daten` mit je einer Gegenprobe über erfundene Kundmachungen, dazu `adr_handmutanten_felder`. Sie töten: `seite` bei Nr. 232/1996 (der alte Fehler), `staaten` bei Nr. 564/1995 (Frankreich statt Vereinigtes Königreich; der Kopf des RIS nennt die Beitritte, damit zwei Quellen: bei den neun Vereinbarungen 1995/96 stimmt die Liste aus dem Titel mit den eigenen Beitritten überein), `staaten` bei Nr. 120/1990 ohne Österreich, `stelle` bei Nr. 120/1990 (unbekannte Bezeichnung oder Bezeichnung zur falschen Zeit). **Grenze:** Was kein zweites Feld belegt (Staaten eines Widerrufs: Frankreich statt Vereinigtes Königreich bei Nr. 120/1990; die Grundlage im ADR) fällt nur bei der Ratsche `adr_felder_zaehlt` (Verteilung von Seite, Ressort, Grundlage, Staaten je Staat); die Ratsche ist als solche gekennzeichnet, ein Rechtssatz ist sie nicht.
* **S2:** `site/gesetzesgruppen.json` (`beschreibung`, `regel_text`) nennt jetzt: nur der Bestand des konsolidierten Bundesrechts, Kundmachungen ab 2004 (mindestens 216, M 100 bis M 368) stehen überwiegend nur im Bundesgesetzblatt.
* **S3:** Kopf: ‚Eingang‘ nur bei den Widerrufen; die Sondervereinbarungen haben keinen (Beispieltitel ‚Multilaterale Vereinbarung M76 nach Rn. 10 602 des ADR über …‘). § 5 BGBlG 2004 auf die erste Fassung beschränkt, die Änderung 2024 (Z 1: ‚Art. 49 Abs. 2 und Art. 50 Abs. 2 Z 4 B-VG‘, Z 6 gleich) genannt.
* **S4:** In der Beschreibung von `inkraftStimmt` steht: bei sechs Teil-III-Vereinbarungen (BGBl. III Nr. 143, 144, 159/1998, 14/1999, 20/2003, 41/2025) liegt das Inkrafttreten im RIS am Folgetag des Ausgabetags (an den Daten nachgerechnet); eine Beobachtung, keine Prüfung, kein neuer Hinweis.

**Kann.**

* **K1 gemacht:** Annahme ‚Kundmachung des Widerrufs ist verbindlich‘ im Docstring von `inkraftStimmt` und am Satz.
* **K2 gemacht:** Konstante (Daten von Nr. 120/1990), redundante Konjunkte (`teilPasst`, `widerrufEinmal`) und ‚69 - 1‘ (jetzt 68) in den Sätzen entfernt beziehungsweise ersetzt; die Daten von M 368 stehen nur noch im Kommentar.
* **K3 gemacht:** `grundlage_zur_zeit_daten` im Bericht als Hinweis (Eingabe).
* **K4 gemacht:** Modultabelle nur mit Rechtssätzen und Hinweisen (`adr_inkraft_stimmt_daten`, `teil_passt_daten`, `adr_eingang_passt_daten`, `reihenfolge_daten`, `widerruf_einmal_daten`, `ende_und_laufzeit_daten`, `grundlage_zur_zeit_daten`, `fassungen_belege`); Ratsche und Konsistenz heraus.
* **K5 nicht gemacht (nicht gelesen):** Die Unterzeichnung der zehn Verträge 1995/96 steht nur als ‚Ort, am Datum‘ am Ende des Wortlauts; die Zuordnung der Orte zu Staaten (London, Bern, Karlstad, Prag, …) ist kein sicheres Muster, `unterzeichnet` bleibt `none` (im Bericht als ‚nicht gelesen‘).

**Prüfungen nach dem Fix** (einzeln, kein Gate, kein Vollbau): `lake build` der drei Module (zusammen rund 14 s; Prüfmodul rund 10 s), `python3 tools/zitate.py` (OK; die neuen Zitate zusätzlich programmatisch gegen die Texte im Zwischenspeicher gelesen), `python3 tools/hinweise.py` (0 Fehler), `python3 tools/gruppen_formal.py --pruefen` (Daten stimmen überein), `python3 tools/gruppen_erfasst.py` (98 Instanzen, 196 Dokumente), `python3 tools/module_erzeugen.py --pruefen` (OK), `bash verify/check_sources.sh` (Ausgang 0, kein „zitierte Fassung … fehlt“), `verify/hash_gate.py` (Ausgang 0), `verify/test_ris.py` (87), `verify/zitate_gate.py` (4464 Fehlzitate, Bestand 4494: nicht mehr), `verify/test_gruppen_formal.py` (191), `verify/test_gesetzesgruppen.py` (69): alle OK.

**Mutation nach dem Fix** (`python3 tools/mutiere.py AustrianLawLean/Gruppen/AdrKundmachungen.lean --saetze-in …Pruefung.lean --mut ~/scratch/mut/adr-fix -j 2`): 196 Mutanten, 173 gültig, **172 getötet, 1 überlebt**, 23 ungültig. Sätze ohne brechenden Mutanten: `adr_bestand_zaehlt` und `adr_felder_zaehlt` (beides Ratschen über die Daten, nicht über die Definitionen); Definitionen ohne gültigen Mutanten: `fassungAm`, `istAbschnitt` (wie vorher). **Überlebender:** `ressortRang` Zeile 371, Rang 2 → 3 für ‚Wissenschaft und Verkehr‘: gleichwertig, denn die Ränge werden nur verglichen (`≤`), nur ihre Reihenfolge zählt. Warnung wegen unverändertem Zwischenmodul `AdrKundmachungenDaten` (0 Sätze): kein Überlebender daran, `--zwischen-neu` nicht gelaufen.
**Handmutanten der Daten** (in `adr_handmutanten_felder` als Satz): `seite` bei Nr. 232/1996, `staaten` bei Nr. 564/1995 und Nr. 120/1990, `stelle` bei Nr. 120/1990 (zwei Arten) werden von den Konsistenzsätzen gefangen; Frankreich statt Vereinigtes Königreich bei Nr. 120/1990 und eine verkürzte `grundlage` bei Nr. 564/1995 von der Ratsche `adr_felder_zaehlt`.

**Offen:** K5 (Unterzeichnung 1995/96 nicht gelesen); Staaten bei einem Widerruf haben keine zweite Quelle (nur die Ratsche); Linkprüfung der Namen in Code-Schrift gegen die API nicht gelaufen (kein Webseitenbau, nur nachgesehen, dass die neuen Namen eindeutig sind); `--zwischen-neu` nicht gelaufen.

## Gate (18. 12. 2026)

Erster Lauf auf 8027cb2e: `src` rot (acht zitierte Fassungen fehlten in `stand/`), dadurch auch `neg` (Grundprobe). Nach dem Fix (649599ce, main gemergt) volles Gate grün: build, src, ax, ris, richtlinien, verweise, hoeflich, snap, links, kern, size, dot, neg, golden, karte, stellen, hinweise, zitate und werkzeuge.
