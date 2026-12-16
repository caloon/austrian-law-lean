# Gruppe „Kaufkraftausgleichszulagen“ formal erfasst: Bericht (16. 12. 2026)

Branch `gruppe-kaufkraft` (Worktree `austrian-law-lean-kk`), lokal committet, nicht gepusht. Dritte Gruppe nach dem Pilot
(`reviews/2026-12-16-gruppen-pilot.md`): `kaufkraftausgleichszulagen` (Typ V, Bund), die monatlichen Verordnungen, die die Hundertsätze der
Kaufkraftausgleichszulage für im Ausland verwendete Bundesbedienstete festsetzen.

## Aufbau

Wie im Pilot drei Lean-Dateien, dazu der erweiterte Erzeuger:

| Datei | Inhalt | Von Hand? |
|---|---|---|
| `Gruppen/Kaufkraftzulagen.lean` | Schema (`Verordnung`, `Zeile`, `Satz`, `Nachtrag`, `Monat`), Belege (wörtliche RIS-Zitate), Prüffunktionen | ja |
| `Gruppen/KaufkraftzulagenDaten.lean` | `orteNamen` (167 Dienstorte) und `daten` (228 Verordnungen) | nein, erzeugt von `tools/gruppen_formal.py` |
| `Gruppen/KaufkraftzulagenPruefung.lean` | Sätze über die ganze Liste, Muster, Gegenproben | ja |

`tools/gruppen_formal.py` ist erweitert, nicht kopiert: neue Gruppe in `GRUPPEN`, `Quelle.bgbl_auth(…, teil)` auch für BGBl. II, Parser
`kaufkraft_monat`, `kaufkraft_titel_monat`, `kaufkraft_tabelle`, `kaufkraft_grundlage`, `kaufkraft`, `kaufkraft_lean`. `--pruefen` deckt die Datei
mit ab (alle drei Gruppen: Exit 0). `verify/test_gruppen_formal.py` hat jetzt 37 Tests (15 neue, alle mit echten Textproben aus dem RIS: alte
Schreibweise mit Punktreihen, neue Spaltenform mit Nachspann, ASCII-Strich und nicht umbrechende Leerzeichen, Name mit Gedankenstrich, Dienstort ohne
Wert, Tabelle fehlt, unsicher gelesene Tabelle, Nachtrag-Paragraph, Ingress).

Dienstorte stehen in den Daten als Nummer in `orteNamen`, nicht als Zeichenkette: Die Eindeutigkeit je Tabelle ist sonst im Kernel nicht zu
beweisen (Vergleich von Zeichenketten sprengt den Speicher, `(kernel) excessive memory consumption`). Mit Nummern und einer Bitmaske läuft sie in
Sekunden. Die Sätze nennen Dienstorte über `ort "Beirut"`.

## Rechtsgrundlage

§ 21b Abs 1 bis 3 GehG, wörtlich im Modulkopf: Abs 1 (Zulage im Ausmaß des Hundertsatzes, ‚solange … ein Hundertsatz … festgesetzt ist‘), Abs 2
(die Ministerin oder der Minister setzt ‚durch Verordnung monatliche Hundertsätze‘ fest; ‚Der kundgemachte Hundertsatz gilt jeweils für den in der
Verordnung festgesetzten Monat‘), Abs 3 (Kaufkrafterhebungsverfahren). Zwei Fassungen: geltend am 16. 12. 2026 (`NOR40274328`) und am 23. 8. 2007, dem
Inkrafttreten der ältesten Verordnung der Gruppe (`NOR40088993`; nur die Ressortbezeichnung unterscheidet sich im zitierten Satz). Dazu § 4 Abs 1 Z 2
BGBlG 2004 (Verordnungen der Bundesminister im BGBl. II, `NOR40263272`). Alle Zitate gegen den RIS-Text geprüft (`tools/zitate.py`: OK; ein
absichtlich verfälschtes Zitat wird gemeldet). Stand: § 21b GehG neu in `stand/GehG-1956-10008163.json` (Hash nachgetragen, 2007er-Fassung als
`historisch`), `dateien` von § 4 BGBlG ergänzt über `integrieren.stand_mergen`; die 228 Verordnungen nicht einzeln in `stand/`.

**Rahmen für die Hundertsätze:** § 21b setzt keinen (weder Mindest- noch Höchstwert). Die Zahlen sind deshalb Kennzahlen, keine Pflicht.

## Instanzen

* **228 Verordnungen** für August 2007 bis November 2026 (BGBl. II, 2007 bis 2026), alle mit Geltungsmonat, Kurztitel-Monat, Fundstelle, Ausgabedatum
  (BGBl authentisch, Teil II, ab 2007 vorhanden), Inkrafttreten, Gesetzesnummer, NOR und Rechtsgrundlage aus dem Ingress.
* **Tabelle vollständig gelesen: 218**, **teilweise erfasst (Metadaten, aber `zeilen := none`): 10.** Bei den 10 endet der RIS-Text bei „festgesetzt:“
  (Februar, Jänner, Mai, Juni 2010; April 2020, Mai 2021, März 2022, Jänner 2023, April 2023, Mai 2025). Bei BGBl. II Nr. 37/2010 steht dort ein Bild
  (am HTML geprüft), bei den übrigen neun nicht geprüft. Nicht erraten, nicht eingetippt.
* Eine Tabelle hat eine Zeile ohne Wert: BGBl. II Nr. 45/2008 (Februar 2008) endet im RIS-Text bei „Zürich“ (`Satz.ohneWert`).
* Zwei Verordnungen haben eine zweite Tabelle (`Nachtrag`): BGBl. II Nr. 432/2020 § 2 (für Juli 2020) und Nr. 61/2021 § 2 (für Jänner 2021). Eine hat die
  Tabelle in `Anl. 1` statt `Art. 1` (Nr. 274/2016), zwei in `§ 1` (Nr. 432/2020, Nr. 61/2021).
* 29 076 Zeilen: 14 528 Hundertsätze, 14 547 Striche (im Wortlaut steht ein Strich, kein Wert), 1 ohne Wert. 121 bis 140 Dienstorte je Tabelle.

## Sätze (alle `decide +kernel`, kein `native_decide`)

* `lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `hoechstens_eine_je_monat`, `alle_im_bereich`, `zahl_der_verordnungen`: jeder der 232 Monate von
  August 2007 bis November 2026 genau einmal, außer den **eingetragenen Lücken** Jänner 2017, April 2022, September 2022, Juni 2023 (Grund „nicht im
  Bestand“, Ursache ungeprüft); `doppelt` ist leer, kein Monat hat zwei Verordnungen. `lueckenlos_schlaegt_an`: ein Doppel, ein fehlender Monat, eine
  eingetragene Lücke mit Verordnung machen den Satz falsch; ein ausdrücklich eingetragener Doppelmonat besteht.
* `titel_weicht_nur_einmal_ab`: Kurztitel-Monat gegen Wortlaut: 227 gleich, 1 verschieden (Nr. 124/2014: Kurztitel Mai 2014, Wortlaut „für den Monat Juni 2014“).
* `grundlage_ueberall`: alle 228 Ingresse nennen „§ 21b Abs. 2 und 3 des Gehaltsgesetzes 1956“.
* `inkraft_folgetag_der_ausgabe`: bei allen 228 liegt das Inkrafttreten am Tag nach der Ausgabe (Beobachtung; eine Norm dafür für Verordnungen ist nicht belegt).
* `rueckwirkung_beobachtet`, `rueckwirkung_nie_nein`, `lage_der_ausgabe`: 16 treten spätestens am Monatsersten in Kraft (`ja`), 212 später (`offen`); nie
  `nein`, weil § 21b Abs 2 Rückwirkung weder erlaubt noch verbietet. Ausgabe vor dem Monat 16, im Monat 209, **nach dem Monatsende 3** (Nr. 332/2022 für August
  2022, Nr. 216/2024 für Juli 2024, Nr. 230/2026 für Juli 2026).
* `fundstellen_aufsteigend`, `inkraft_aufsteigend`: nach Monat geordnet steigen BGBl-Nummer und Inkrafttreten streng an.
* `hundertsaetze_grenzen`, `ueber_hundert_nur_beirut`: Kennzahlen 1 bis 325; 325 bei Beirut, BGBl. II Nr. 56/2022. Werte über 100 gibt es nur bei Beirut (12 Verordnungen,
  2021 bis 2023). Eine Obergrenze 100 wäre falsch gewesen und steht nirgends.
* `tabelle_kennzahlen`, `orte_eindeutig_beobachtet`, `wert_je_ort_beobachtet`: 218 lesbare Tabellen, 10 `offen`; kein Dienstort doppelt; genau eine Tabelle mit Zeile ohne Wert.
* `nachtraege_aendern_werte`: genau zwei Nachträge, beide für einen früheren Monat, und beide ändern jeden genannten Wert (Juli 2020: Jeddah und Riyadh Strich gegen 5 und 4;
  Jänner 2021: Prag 1 gegen 6).
* `pruefungen_erreichen_jeden_ausgang`, `nachtrag_erreicht_jeden_ausgang`: ein Muster erreicht jeden Ausgang jeder Prüffunktion (auch die Grenzen 31. 12./1. 1./31. 1./1. 2. der Lage).

## Befunde, Lücken, Doppel, Verletzungen

* **Lücken:** Jänner 2017, April 2022, September 2022, Juni 2023. Ursache nicht geprüft (Verordnung nicht ergangen, anders betitelt, nicht in `site/umfang.json`, oder nicht im RIS).
  Eine Titelsuche im BGBl authentisch nach „Kaufkraftausgleichszulagen <Monat Jahr>“ ergab 0 Treffer, das ist aber nicht aussagekräftig (der Titel führt keinen Monat).
* **Doppel:** keine.
* **Verletzungen (Kandidaten für `site/fehler/`, nicht angelegt, keine gesicherten Funde):**
  1. BGBl. II Nr. 124/2014 (RIS `20008853`): Kurztitel „Mai 2014“, Art. 1 „für den Monat Juni 2014“. Der Monat des Wortlauts gilt (§ 21b Abs 2 Satz 2).
  2. BGBl. II Nr. 45/2008 (`20005658`, Februar 2008): Die Tabelle endet im RIS-Text bei „Zürich“ ohne Wert. Am authentischen BGBl nicht geprüft; kann ein Fehler des RIS-Textes sein.
* **Spannung (keine Verletzung):** Für Juli 2020 (Jeddah, Riyadh) und Jänner 2021 (Prag) stehen zwei verschiedene Festsetzungen nebeneinander (Hauptverordnung und
  Nachtrag einer späteren). Welche gilt, regelt § 21b nicht; das Modell entscheidet nicht. Eine Spannungsseite wäre denkbar, nicht angelegt.
* **Rückwirkung:** 212 Verordnungen gelten für einen schon begonnenen Monat teilweise rückwirkend, 3 sogar für einen Monat, der bei der Ausgabe schon vorbei war. `offen`, nicht `nein`.
* **Beirut:** Hundertsätze von 108 bis 325 in 12 Verordnungen von 2021 bis 2023.

## Bauzeit

Schema unter 1 s, Daten 10,8 s, Sätze 36 s (jeweils `lake build` des einzelnen Moduls, gemessen mit `time`). Vorher hatte die erste Fassung der Sätze 46 bis 61 s;
sie wurde schneller gemacht (Monate als Zahlen, gemeinsame Konstanten `zeilenAlle`, `prozentAlle`, ein Satz mit sechs Mal derselben Auswertung auf drei gekürzt, `ohneDoppelte` mit Bitmaske).
Alle 228 Tabellen vollständig in den Daten: 811 KB Lean-Quelltext, 29 076 Zeilen, ohne Einschränkung des Zeitraums.

## Gegenproben (Handmutanten)

Drei Mutanten an den erzeugten Daten, je von Hand, danach zurückgesetzt (`--pruefen` wieder Exit 0), jeder lässt das Satzmodul scheitern:
* M1: Geltungsmonat einer Verordnung März 2012 → April 2012: sieben Sätze scheitern (die Monats- und Lückensätze `lueckenlos_…`, `luecken_genau_diese`, `hoechstens_eine_je_monat`, außerdem Titel-, Nachtrags- und Reihenfolgesätze, die an den Monat gebunden sind).
* M2: Inkrafttreten Nr. 319/2026 um einen Tag später: `inkraft_folgetag_der_ausgabe` scheitert.
* M3: Hundertsatz 325 → 425: `hundertsaetze_grenzen`, `ueber_hundert_nur_beirut` scheitern.
* M4: zwei Zeilen einer Tabelle zeigen auf denselben Dienstort: `orte_eindeutig_beobachtet` scheitert.
`tools/mutiere.py` nicht benutzt (CPU-Last).

## Geprüft

* `lake build` der drei Module einzeln, `--wfail`: grün, keine Warnungen. Keine `sorry`, `axiom`, `native_decide`, `#exit`, `implemented_by` (per `grep`).
* `python3 tools/zitate.py` (Schema, Sätze): OK; `python3 tools/hinweise.py` (alle drei): 0 Fehler, 0 Hinweise.
* `python3 verify/test_gruppen_formal.py`: 37 Tests OK. `python3 tools/gruppen_formal.py --pruefen`: Exit 0 für alle drei Gruppen.
* `python3 tools/module_erzeugen.py --pruefen`: OK (2547 Module). `bash verify/check_sources.sh`: OK. `python3 verify/hash_gate.py`: Exit 0 (die neue Norm hat einen Hash, keine neue Norm ohne Hash).
* `python3 tools/stellen.py`: 0 Fehler. `python3 verify/zitate_gate.py`: Bestand unverändert (4489, Obergrenze 4495).
* Nicht gelaufen: Gate, `--schnell`-Gate, Vollbau, `tools/mutiere.py`, Seitenbau.

## Nicht geprüft

* Warum die vier Monate fehlen; ob es weitere Verordnungen gibt, die `site/umfang.json` nicht zählt (BGBl. II Nr. 365/2026 vom 9. 12. 2026, Dezember 2026, ist im RIS, aber nicht in der Gruppe).
* Die zehn fehlenden Tabellen am BGBl authentisch (neun davon nicht einmal am RIS-HTML), Nr. 45/2008 „Zürich“ am BGBl.
* Die Fassung von § 21b GehG am Inkrafttreten jeder einzelnen Verordnung (belegt sind 2007 und 2026; die Zwischenfassungen nicht), eine Norm für das Inkrafttreten von Verordnungen allgemein, die Höhe der Zulage, die Richtigkeit der Hundertsätze (§ 21b Abs 3), ob Rückwirkung zulässig ist.
* Dienstorte, die in verschiedenen Schreibweisen (Agram/Zagreb, Wilna/Vilnius) vorkommen, werden nicht zusammengeführt; `orteNamen` führt sie getrennt.
* Judikatur zu § 21b GehG nicht abgefragt.

## Zur Entscheidung des Hauptagenten

1. **Datengröße:** `KaufkraftzulagenDaten.lean` hat 811 KB und 1 382 Zeilen (je Verordnung eine lange Zeile mit der Tabelle). Das ist im Repo ungewöhnlich groß; Alternative: Tabellen nur für den
   Zeitraum ab 2020 aufnehmen (rund 80 Verordnungen) und davor nur die Metadaten. Gebaut ist alles in 11 s, also kein Zwang.
2. **Fehlerkandidaten** `20008853` (Titelmonat) und `20005658` („Zürich“ ohne Wert) vor einer Fehlerseite gegen das authentische BGBl prüfen. Die Doppelfestsetzung (Juli 2020, Jänner 2021) ggf. als Spannung.
3. **Lücken** (Jänner 2017, April 2022, September 2022, Juni 2023) einmal im RIS nachsehen, bevor sie auf der Webseite stehen.
4. **Webseite** nicht angefasst (Spalten für ja/nein/offen, Zähler `instanzen`/`erfasst`/`vollstaendig` wie im Pilot vorgeschlagen).
5. **Gate:** Dauer der Sätze (36 s) gemessen auf dieser VM; bei Last kann sie darüber liegen.
