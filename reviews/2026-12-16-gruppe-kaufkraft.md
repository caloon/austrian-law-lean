# Gruppe „Kaufkraftausgleichszulagen“ formal erfasst: Bericht (16. 12. 2026)

Branch `gruppe-kaufkraft` (Worktree `austrian-law-lean-kk`), lokal committet, nicht gepusht. Dritte Gruppe nach dem Pilot
(`reviews/2026-12-16-gruppen-pilot.md`): `kaufkraftausgleichszulagen` (Typ V, Bund), die monatlichen Verordnungen, die die Hundertsätze der
Kaufkraftausgleichszulage für im Ausland verwendete Bundesbedienstete festsetzen. Die Zahlen unten sind die **nach den Review-Fixes**; was sich
geändert hat, steht im Abschnitt „Review und Fixes“.

## Aufbau

Wie im Pilot drei Lean-Dateien, dazu der erweiterte Erzeuger:

| Datei | Inhalt | Von Hand? |
|---|---|---|
| `Gruppen/Kaufkraftzulagen.lean` | Schema (`Verordnung`, `Zeile`, `Satz`, `Nachtrag`, `Monat`), Belege (wörtliche RIS-Zitate), Prüffunktionen | ja |
| `Gruppen/KaufkraftzulagenDaten.lean` | `orteNamen` (165 Dienstorte) und `daten` (231 Verordnungen) | nein, erzeugt von `tools/gruppen_formal.py` |
| `Gruppen/KaufkraftzulagenPruefung.lean` | Sätze über die ganze Liste, Muster, Gegenproben | ja |

`tools/gruppen_formal.py` ist erweitert, nicht kopiert: neue Gruppe in `GRUPPEN`, `Quelle.bgbl_auth(…, teil)` auch für BGBl. II, Parser
`kaufkraft_monat`, `kaufkraft_titel_monat`, `kaufkraft_tabelle`, `kaufkraft_grundlage`, `kaufkraft_verschmolzen` (neu), `kaufkraft_namen_pruefen` (neu),
`kaufkraft`, `kaufkraft_lean`. `--pruefen` deckt die Datei mit ab (alle drei Gruppen: Exit 0). `verify/test_gruppen_formal.py` hat 40 Tests
(18 für diese Gruppe, alle mit echten Textproben aus dem RIS: alte Schreibweise mit Punktreihen, neue Spaltenform mit Nachspann, ASCII-Strich und nicht
umbrechende Leerzeichen, Name mit Gedankenstrich, Dienstort ohne Wert, Tabelle fehlt, unsicher gelesene Tabelle, Nachtrag-Paragraph, Ingress, und neu:
Mai 2008 „Plassnik Abidjan“, Juni 2009 „London  Rio de Janeiro 5“).

Dienstorte stehen in den Daten als Nummer in `orteNamen`, nicht als Zeichenkette: Die Eindeutigkeit je Tabelle ist sonst im Kernel nicht zu
beweisen (Vergleich von Zeichenketten sprengt den Speicher, `(kernel) excessive memory consumption`). Mit Nummern und einer Bitmaske läuft sie in
Sekunden. Die Sätze nennen Dienstorte über `ort "Beirut"`.

## Rechtsgrundlage

§ 21b Abs 1 bis 3 GehG, wörtlich im Modulkopf: Abs 1 (Zulage im Ausmaß des Hundertsatzes, ‚solange … ein Hundertsatz … festgesetzt ist‘), Abs 2
(die Ministerin oder der Minister setzt ‚durch Verordnung monatliche Hundertsätze‘ fest; ‚Der kundgemachte Hundertsatz gilt jeweils für den in der
Verordnung festgesetzten Monat‘), Abs 3 (Kaufkrafterhebungsverfahren, Satz 1 und neu Satz 2: näherungsweise Festsetzung bei außerordentlichen
Ereignissen). Zwei Fassungen: geltend am 16. 12. 2026 (`NOR40274328`) und am 23. 8. 2007, dem Inkrafttreten der ältesten Verordnung der Gruppe
(`NOR40088993`; nur die Ressortbezeichnung unterscheidet sich im zitierten Satz). Dazu § 4 Abs 1 Z 2 BGBlG 2004 (Verordnungen der Bundesminister im
BGBl. II, `NOR40263272`) und neu **§ 11 Abs 1 BGBlG 2004** (`NOR40045914`, Stammfassung BGBl. I Nr. 100/2003): „Verlautbarungen im Bundesgesetzblatt mit
verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in
Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“ Alle Zitate gegen den RIS-Text geprüft (`tools/zitate.py`: OK; ein absichtlich
verfälschtes Zitat wird gemeldet). Stand: § 21b GehG neu in `stand/GehG-1956-10008163.json` (Hash nachgetragen, 2007er-Fassung als `historisch`),
§ 4 und § 11 BGBlG in `stand/BGBlG-20002988.json` (§ 11 mit Hash, `ris.py stand --hash-nachtragen --gesetz BGBlG`); die 231 Verordnungen nicht einzeln
in `stand/`.

**Rahmen für die Hundertsätze:** § 21b setzt keinen ziffernmäßigen Rahmen; Maßstab ist Abs 2 (Dienstorte, „an denen die Kaufkraft des Euro geringer ist
als in Wien“) und Abs 3 (Kaufkrafterhebungen; näherungsweise Festsetzung bei außerordentlichen Ereignissen, Satz 2). Die Zahlen sind deshalb Kennzahlen,
keine Pflicht.

## Instanzen

* **231 Verordnungen** für August 2007 bis November 2026 (BGBl. II, 2007 bis 2026), alle mit Geltungsmonat, Kurztitel-Monat, Fundstelle, Ausgabedatum
  (BGBl authentisch, Teil II, ab 2007 vorhanden), Inkrafttreten, Gesetzesnummer, NOR und Rechtsgrundlage aus dem Ingress. Mitglieder nach
  `site/umfang.json` vom 9. 12. 2026 (nicht erneuert).
* **Tabelle gelesen: 219**, **ohne gelesene Tabelle (Metadaten, aber `zeilen := none`): 12.** Bei zehn endet der RIS-Text bei „festgesetzt:“ (Februar,
  Jänner, Mai, Juni 2010; April 2020, Mai 2021, März 2022, Jänner 2023, April 2023, Mai 2025). Bei BGBl. II Nr. 37/2010 steht dort ein Bild (am HTML geprüft),
  bei den übrigen neun nicht geprüft. Bei zwei weiteren verschmilzt der Lesevorgang einen Namen ohne Wert still mit dem nächsten (neu, siehe
  „Review und Fixes“): Mai 2008 (BGBl. II Nr. 135/2008) und Juni 2009 (BGBl. II Nr. 170/2009). Nicht erraten, nicht eingetippt.
* Eine Tabelle hat eine Zeile ohne Wert: BGBl. II Nr. 45/2008 (Februar 2008) endet im RIS-Text bei „Zürich“ (`Satz.ohneWert`); im authentischen BGBl steht
  dort 18 (am Bild des BGBl geprüft). Ein Defekt des RIS-Textes.
* Zwei Verordnungen haben eine zweite Tabelle (`Nachtrag`): BGBl. II Nr. 432/2020 § 2 (für Juli 2020) und Nr. 61/2021 § 2 (für Jänner 2021). Eine hat die
  Tabelle in `Anl. 1` statt `Art. 1` (Nr. 274/2016), zwei in `§ 1` (Nr. 432/2020, Nr. 61/2021).
* 29 226 Zeilen: 14 619 Hundertsätze, 14 606 Striche (im Wortlaut steht ein Strich, kein Wert), 1 ohne Wert. 121 bis 140 Dienstorte je Tabelle.

## Sätze (alle `decide +kernel`, kein `native_decide`)

* `lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `hoechstens_eine_je_monat`, `alle_im_bereich`, `zahl_der_verordnungen`: jeder der 232 Monate von
  August 2007 bis November 2026 genau einmal, außer der **eingetragenen Lücke** Jänner 2017 (Grund: „BGBl. II Nr. 33/2017 (ausgegeben 24. 1. 2017) authentisch
  kundgemacht, im RIS nicht konsolidiert“); `doppelt` ist leer, kein Monat hat zwei am Stichtag geltende Verordnungen. `lueckenlos_schlaegt_an`: ein Doppel
  (jetzt wirklich: März 2010 doppelt, Bereich bis 2026-11), ein fehlender Monat, eine eingetragene Lücke mit Verordnung machen den Satz falsch; ein
  ausdrücklich eingetragener Doppelmonat besteht.
* `titel_weicht_nur_einmal_ab`: Kurztitel-Monat gegen Wortlaut: 230 gleich, 1 verschieden (Nr. 124/2014).
* `grundlage_ueberall`: alle 231 Ingresse nennen „§ 21b Abs. 2 und 3 des Gehaltsgesetzes 1956“.
* `inkraft_folgetag_der_ausgabe`: bei allen 231 liegt das Inkrafttreten am Tag nach der Ausgabe, der Regelfall des § 11 Abs 1 BGBlG 2004 (Annahme:
  Ausgabedatum gleich Tag der Freigabe zur Abfrage).
* `ohne_rueckwirkung_beobachtet`, `ohne_rueckwirkung_nie_nein`, `lage_der_ausgabe`: 16 treten spätestens am Monatsersten in Kraft (`ja` = ohne
  Rückwirkung), 215 später (`offen`); nie `nein`, weil § 21b Abs 2 Satz 2 den Hundertsatz dem Monat zuordnet, aber nicht geklärt ist, ob das für Tage vor
  der Kundmachung gilt. Ausgabe vor dem Monat 16, im Monat 212, **nach dem Monatsende 3** (Nr. 332/2022 für August 2022, Nr. 216/2024 für Juli 2024,
  Nr. 230/2026 für Juli 2026).
* `fundstellen_aufsteigend`, `inkraft_aufsteigend`: nach Monat geordnet steigen BGBl-Nummer und Inkrafttreten streng an.
* `hundertsaetze_grenzen`, `ueber_hundert_nur_beirut`: Kennzahlen 1 bis 325 in den gelesenen Tabellen; 325 bei Beirut, BGBl. II Nr. 56/2022. Werte über 100 gibt es nur
  bei Beirut (14 Verordnungen, 2021 bis 2023; 108 bis 325). Eine Obergrenze 100 wäre falsch gewesen und steht nirgends.
* `tabelle_kennzahlen`, `orte_eindeutig_beobachtet`, `wert_je_ort_im_ris_text`: 219 gelesene Tabellen, 12 `offen` (die zwölf BGBl-Nummern stehen im Satz); kein
  Dienstort doppelt; genau eine Tabelle mit Zeile ohne Wert (Zürich 45/2008, ein Defekt des RIS-Textes); die RIS-Tippfehler „Ammam“ und „Rio de Janeira“ stehen
  nur in Nr. 45/2008 und 85/2008.
* `nachtraege_aendern_werte`: genau zwei Nachträge, beide für einen früheren Monat, und beide ändern jeden genannten Wert (Juli 2020: Jeddah und Riyadh Strich gegen 5 und 4;
  Jänner 2021: Prag 1 gegen 6). Mögliche Lesart (Hinweis, nicht belegt): die jüngere Verordnung gleichen Rangs geht vor.
* `pruefungen_erreichen_jeden_ausgang`, `nachtrag_erreicht_jeden_ausgang`: ein Muster erreicht jeden Ausgang jeder Prüffunktion (auch die Grenzen 31. 12./1. 1./31. 1./1. 2. der Lage
  und neu die Grenze „am Monatsersten in Kraft“ bei `ohneRueckwirkung`).

## Befunde, Lücken, Doppel, Verletzungen

* **Lücke:** nur Jänner 2017: BGBl. II Nr. 33/2017 (ausgegeben 24. 1. 2017) ist authentisch kundgemacht (am BGBl authentisch geprüft), im RIS nicht konsolidiert.
  Dezember 2026 (BGBl. II Nr. 365/2026, ausgegeben 9. 12. 2026) fehlt, weil `site/umfang.json` den Stand 9. 12. 2026 hat; das ist keine Lücke im Bestand, sondern der Stichtag.
* **Doppel:** keine im Bestand. Im authentischen BGBl gab es für Juli 2024 zwei: Nr. 195/2024 (9. 7. 2024) wurde durch Nr. 206/2024 (23. 7. 2024) aufgehoben, danach setzte
  Nr. 216/2024 (1. 8. 2024) den Juli 2024 fest. „Kein Monat doppelt“ gilt für die am Stichtag geltenden Verordnungen der Gruppe (steht im Kopf von `KaufkraftzulagenPruefung.lean`).
* **Fehlerkandidaten (für `site/fehler/`, nicht angelegt; beide Fehler im RIS, nicht in der Verordnung):**
  1. BGBl. II Nr. 124/2014 (RIS `20008853`): Der Kurztitel im RIS nennt Mai 2014, Wortlaut und authentisches BGBl (ausgegeben 4. 6. 2014) Juni 2014; der BGBl-Titel
     trägt keinen Monat. Redaktionsfehler des RIS-Kurztitels (am authentischen BGBl geprüft).
  2. BGBl. II Nr. 45/2008 (`20005658`, Februar 2008): Im RIS-Text fehlt der Wert bei „Zürich“; im authentischen BGBl steht 18 (am Bild des BGBl geprüft). Dazu die RIS-Tippfehler
     „Ammam“ (authentisch „Amman“) und „Rio de Janeira“ (authentisch „Rio de Janeiro“) in Nr. 45/2008 und Nr. 85/2008.
* **Spannung (keine Verletzung):** Für Juli 2020 (Jeddah, Riyadh) und Jänner 2021 (Prag) stehen zwei verschiedene Festsetzungen nebeneinander (Hauptverordnung und
  Nachtrag einer späteren). Welche gilt, regelt § 21b nicht; das Modell entscheidet nicht (Hinweis auf die Lesart „jüngere Verordnung gleichen Rangs“ im Satz). Eine Spannungsseite wäre denkbar, nicht angelegt.
* **Rückwirkung:** 215 Verordnungen gelten für einen schon begonnenen Monat teilweise rückwirkend, 3 sogar für einen Monat, der bei der Ausgabe schon vorbei war. `offen`, nicht `nein`.
* **Beirut:** Hundertsätze von 108 bis 325 in 14 Verordnungen von 2021 bis 2023.

## Bauzeit

Schema unter 1 s, Daten 9,6 s, Sätze 32 s (jeweils `lake build` des einzelnen Moduls, gemessen mit `time`; Spitzenspeicher 1,8 GB). Alle 231 Tabellen
(soweit gelesen) vollständig in den Daten: 817 KB Lean-Quelltext, 1 400 Zeilen, 29 226 Zeilen der Tabellen, ohne Einschränkung des Zeitraums.

## Gegenproben (Handmutanten)

Je von Hand an den Dateien, danach zurückgesetzt (Dateien byteweise wie vorher, `--pruefen` Exit 0); `tools/mutiere.py` nicht benutzt (CPU-Last). Kein Mutant überlebt:
* M1: Geltungsmonat der neu erfassten Nr. 157/2022 von April auf Mai 2022: sieben Sätze scheitern (`lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `hoechstens_eine_je_monat`,
  `titel_weicht_nur_einmal_ab`, `ohne_rueckwirkung_beobachtet`, `lage_der_ausgabe`, `lueckenlos_schlaegt_an`).
* M2: Inkrafttreten der neu erfassten Nr. 343/2022 um einen Tag später: `inkraft_folgetag_der_ausgabe` scheitert.
* M3: `monatStimmtZ` erkennt ein Doppel nicht mehr (`≥ 1` statt `== 1`): nur `lueckenlos_schlaegt_an` scheitert (mit dem alten ersten Fall wäre dieser Mutant übersehen worden, siehe Fix 4).
* M4: `ohneRueckwirkung` mit `Datum.lt` statt `Datum.le`: `ohne_rueckwirkung_beobachtet` und `pruefungen_erreichen_jeden_ausgang` scheitern.
* M5: Zürich (45/2008) mit Wert 18 statt ohne Wert: `hundertsaetze_grenzen`, `tabelle_kennzahlen` und `wert_je_ort_im_ris_text` scheitern.
* Python: `kaufkraft_verschmolzen` mit Schwelle 1 statt 2 (vorn, hinten) und ohne die Bedingung „Name steht in genau einer Tabelle“: jeder der drei Mutanten lässt einen Test scheitern
  (zwei überlebten zuerst und wurden durch Tests mit nur einem Beleg getötet). Die Gruppenregel ohne `\s+(… | für im Ausland verwendete)`: der neue Regeltest scheitert.

## Geprüft

* `lake build` der drei Module einzeln, `--wfail`: grün, keine Warnungen. Keine `sorry`, `axiom`, `native_decide`, `#exit`, `implemented_by` (per `grep`).
* `python3 tools/zitate.py` (Schema, Sätze): OK; `python3 tools/hinweise.py` (alle drei): 0 Fehler, 0 Hinweise.
* `python3 verify/test_gruppen_formal.py`: 40 Tests OK. `python3 verify/test_gesetzesgruppen.py`: 41 Tests OK. `python3 tools/gruppen_formal.py --pruefen`: Exit 0 für alle drei Gruppen.
* `python3 tools/module_erzeugen.py --pruefen`: OK (2554 Module). `bash verify/check_sources.sh`: OK. `python3 verify/hash_gate.py`: Exit 0 (die neue Norm § 11 BGBlG hat einen Hash).
* `python3 tools/stellen.py`: 0 Fehler. `python3 verify/zitate_gate.py`: Bestand unverändert (4489, Obergrenze 4495).
* Nicht gelaufen: Gate, `--schnell`-Gate, Vollbau, `tools/mutiere.py`, Seitenbau.

## Nicht geprüft

* Warum Jänner 2017 im RIS nicht konsolidiert ist; ob es weitere Verordnungen gibt, die `site/umfang.json` vom 9. 12. 2026 nicht zählt (BGBl. II Nr. 365/2026 gehört dazu).
* Die zehn fehlenden Tabellen am BGBl authentisch (neun davon nicht einmal am RIS-HTML); Mai 2008 und Juni 2009 am BGBl authentisch nur durch Ansehen von Juni 2009 (London 4, Rio de Janeiro 5) bestätigt.
* Die Fassung von § 21b GehG am Inkrafttreten jeder einzelnen Verordnung (belegt sind 2007 und 2026; die Zwischenfassungen nicht), die Höhe der Zulage, die Richtigkeit der Hundertsätze (§ 21b Abs 3), ob Rückwirkung zulässig ist, die Anwendung auf Vertragsbedienstete.
* Ob alle 231 Verordnungen keine eigene Inkrafttretensbestimmung haben: Gelesen wurde keine; der Satz prüft nur das Ergebnis.
* Dienstorte, die in verschiedenen Schreibweisen (Agram/Zagreb, Wilna/Vilnius) vorkommen, werden nicht zusammengeführt; `orteNamen` führt sie getrennt.
* Judikatur zu § 21b GehG nicht abgefragt.

## Review und Fixes (16. 12. 2026)

Das Review (mit Belegen aus dem authentischen BGBl) hat Mängel an der ersten Fassung gefunden; behoben im zweiten Commit auf `gruppe-kaufkraft`.

**Muss**

1. **Gruppenregel verfehlte drei Verordnungen** (Nr. 157/2022 April 2022, `20011887`; Nr. 178/2023 Juni 2023, `20012283`: Doppelleerzeichen im Kurztitel; Nr. 343/2022
   September 2022, `20012011`: „Kaufkraftausgleichszulagen“ fehlt im Kurztitel). Regel in `site/gesetzesgruppen.json` jetzt
   `^Festsetzung von Hundertsätzen für die Bemessung von\s+(Kaufkraftausgleichszulagen|für im Ausland verwendete)`; sie trifft in `site/umfang.json` genau diese drei zusätzlich (231 statt
   228, nichts Fremdes; Regeltest `test_kaufkraft_regel_…` in `verify/test_gesetzesgruppen.py`, bricht ohne die Änderung). Die Lücken April 2022, September 2022 und Juni 2023 waren damit
   keine; es bleibt Jänner 2017 (33/2017 am BGBl authentisch geprüft). Juli 2024 und Dezember 2026: im Kopf der Sätze erklärt (siehe oben). Folgeänderung an Daten der Gruppe, nicht an der Seite:
   `site/gruppen-titel.json` bekommt die drei vollen Kurztitel (sonst fehlen sie im Raster der Seite und zwei Tests der Gruppenseite scheitern); `tools/gruppen_titel.py` sucht dazu je Gruppe mit mehreren
   Suchwörtern („Hundertsätze“ findet Nr. 343/2022). Zahlen nachgezogen (siehe Tabelle).
2. **Der Parser verschmolz still einen Namen ohne Wert mit dem nächsten:** Mai 2008 (Nr. 135/2008) „Plassnik Abidjan 25“ (die Unterschrift steht im RIS-Text vor der Tabelle, Abidjan fehlt als
   eigener Name) und Juni 2009 (Nr. 170/2009) „London  Rio de Janeiro 5“ (am Bild des BGBl London 4 und Rio de Janeiro 5). Fix in `tools/gruppen_formal.py` (`kaufkraft_verschmolzen`,
   `kaufkraft_namen_pruefen`): Nach dem Parsen zählt es die Namen über alle Tabellen; eine Tabelle mit einem Namen, der in genau einer Tabelle steht und sich an einer Wortgrenze so teilen lässt,
   dass ein Teil als eigener Name in mindestens zwei Tabellen vorkommt, wird `zeilen := none` und steht in `offen`. Das trifft in den echten Daten genau diese zwei Tabellen und sonst keine
   (die anderen Einmal-Namen „Confingnon“, „Mezőberény“ haben keinen bekannten Teil, „Ammam“, „Rio de Janeira“, „Ferney–Voltaire“ stehen in mehreren Tabellen); eine Ausnahmeliste war nicht nötig.
   Tests mit den echten Textproben (Mai 2008, Juni 2009), den Schwellen und der ganzen Kette bis zur Lean-Datei.
3. **Inkrafttreten:** § 11 Abs 1 BGBlG 2004 (NOR40045914) mit dem Wortlaut aus dem RIS im Modulkopf zitiert, `stand/BGBlG-20002988.json` ergänzt (Hash). `inkraft_folgetag_der_ausgabe` ist der Regelfall dieser Norm;
   „Beobachtung“/„nicht belegt“ gestrichen; die Annahme „Ausgabedatum = Tag der Freigabe zur Abfrage“ steht im Kopf, bei der Funktion und beim Satz.

**Sollte**

4. `lueckenlos_schlaegt_an`: erster Fall testet jetzt wirklich ein Doppel (`{ muster with monat := some ⟨2010, 3⟩ } :: daten`, Bereich bis 2026-11, muss `false` liefern). Mutant M3 bestätigt es.
5. `rueckwirkung` → `ohneRueckwirkung` (`ja` heißt „keine Rückwirkung“), Sätze `ohne_rueckwirkung_beobachtet`, `ohne_rueckwirkung_nie_nein`; Formulierung „§ 21b Abs 2 Satz 2 ordnet den Hundertsatz dem Monat zu; ob das für Tage vor der Kundmachung gilt, ist nicht geklärt“.
6. Beirut/Höchstwert: „in den gelesenen Tabellen“.
7. 45/2008 und 124/2014 entschieden formuliert (siehe Fehlerkandidaten); `wertJeOrt` heißt jetzt `wertJeOrtImRisText` und misst einen Defekt des RIS-Textes (Satz `wert_je_ort_im_ris_text`, mit den Tippfehlern „Ammam“ und „Rio de Janeira“).
8. „§ 21b setzt keinen Rahmen“ → „keinen ziffernmäßigen Rahmen; Maßstab Abs 2 und Abs 3 (Satz 1 und Satz 2)“, Zitate wörtlich (Abs 3 Satz 2 neu im Modulkopf, von `tools/zitate.py` bestätigt).

**Kann**

* Vertragsbedienstete: unter „Nicht modelliert“. Doppelfestsetzung Juli 2020/Jänner 2021: Hinweis auf die Lesart „jüngere Verordnung gleichen Rangs“ im Befund (nicht belegt, ohne Entscheidung).

**Zahlen vorher → nachher**

| | vorher | nachher |
|---|---|---|
| Verordnungen | 228 | **231** |
| Lücken (Monate ohne Verordnung) | 4 (Jänner 2017, April 2022, September 2022, Juni 2023) | **1** (Jänner 2017) |
| Dienstorte in `orteNamen` | 167 | 165 |
| Tabellen gelesen / `none` | 218 / 10 | **219 / 12** |
| Zeilen der Tabellen | 29 076 | 29 226 |
| Hundertsätze / Striche / ohne Wert | 14 528 / 14 547 / 1 | 14 619 / 14 606 / 1 |
| Kurztitel gleich / verschieden | 227 / 1 | 230 / 1 |
| ohne Rückwirkung (`ja`) / `offen` | 16 / 212 | 16 / 215 |
| Ausgabe vor / im / nach dem Monat | 16 / 209 / 3 | 16 / 212 / 3 |
| Werte über 100 (Beirut) | 12 Verordnungen | 14 |
| Wert je Ort im RIS-Text `ja` / `nein` / `offen` | 217 / 1 / 10 | 218 / 1 / 12 |
| Datenzeilen / Größe | 1 382 / 811 KB | 1 400 / 817 KB |
| Bauzeit Daten / Sätze | 10,8 s / 36 s | 9,6 s / 32 s |
| Tests `test_gruppen_formal` / `test_gesetzesgruppen` | 37 / 40 | 40 / 41 |

**Nicht umgesetzt:** `site/umfang.json` nicht erneuert (Auftrag; Dezember 2026 fehlt deshalb, im Kopf genannt). Keine Webseite, kein `site/fehler/`. Mai 2008 und Juni 2009 nicht per Hand als Tabelle eingetippt (nie raten).

## Zur Entscheidung des Hauptagenten

1. **Datengröße:** `KaufkraftzulagenDaten.lean` hat 817 KB und 1 400 Zeilen (je Verordnung eine lange Zeile mit der Tabelle). Das ist im Repo ungewöhnlich groß; Alternative: Tabellen nur für den
   Zeitraum ab 2020 aufnehmen (rund 80 Verordnungen) und davor nur die Metadaten. Gebaut ist alles in 10 s, also kein Zwang.
2. **Fehlerkandidaten** `20008853` (Kurztitel-Monat, RIS-Redaktionsfehler) und `20005658` („Zürich“, RIS-Textfehler) sind belegt; sie wären Fehler im RIS, nicht in der Verordnung.
3. **Webseite** nicht angefasst (Spalten für ja/nein/offen, Zähler `instanzen`/`erfasst`/`vollstaendig` wie im Pilot vorgeschlagen). Die Gruppenseite zählt jetzt 231 statt 228 und füllt im Raster April 2022,
   September 2022 und Juni 2023 (über `site/gruppen-titel.json`); `site/umfang.svg` und Seitenzahlen nicht geprüft.
4. **Gate:** Dauer der Sätze (32 s) gemessen auf dieser VM; bei Last kann sie darüber liegen.
5. **`site/umfang.json`** (Stand 9. 12. 2026) bei Gelegenheit erneuern: Dann kommt Dezember 2026 (Nr. 365/2026) in die Gruppe, und Bereich, Zahlen und Kopf der Sätze müssen mit.

## Gate (16. 12. 2026)

Erster Lauf: alle Spalten 0 außer `zitate=1`, ausgelöst durch `ZustG/Zustellung.lean` (nicht Teil dieser Gruppe): Seit ihr Normtext im Zwischenspeicher liegt, prüft das Gate die Datei; sechs Rechtsprechungszitate standen in „…“. Sie stehen jetzt in »…« (AGENTS.md), eine Umschreibung ohne Anführungszeichen. Zweiter Lauf: alle 19 Spalten 0, FERTIG.
