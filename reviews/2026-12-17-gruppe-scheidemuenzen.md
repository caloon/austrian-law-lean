# Gruppe „Ausgabe von Scheidemünzen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-scheidemuenzen` (Worktree `austrian-law-lean-sm`), lokal committet, nicht gepusht. Vierte Gruppe nach Pilot, Kaufkraft und Akademischen
Graden: `scheidemuenzen` (Typ BG, Bund, 95 Instanzen), die Verordnungen über die Ausgabe von Scheidemünzen (Groschen und Schilling) von 1948 bis 1988.
Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen, siehe „Prüfungen“.

## Was die Gruppe ist

Die 95 „Bundesgesetze“ sind **Verordnungen des Bundesministers für Finanzen** (Eingang: ‚Auf Grund des § 1 des Scheidemünzengesetzes …‘). Das RIS führt sie als BG,
weil **§ 20 Abs 1 Scheidemünzengesetz 1988** (`NOR12050039`) bestimmt: Die auf Grund der älteren Scheidemünzengesetze erlassenen Verordnungen
„gelten als Bundesgesetze“ und treten „jeweils nach Maßgabe einer Einziehung der entsprechenden Scheidemünzen gemäß § 10 außer Kraft“. Deshalb ist
bei allen 95 das RIS-Inkrafttreten der 1. 1. 1989 (§ 19 Abs 1, `NOR40180184`) und das „zuletzt geändert“ BGBl. Nr. 597/1988 (das Scheidemünzengesetz 1988). Der
Auftragstext „Bundesgesetz“ stimmt also nur für die RIS-Einordnung. Das Schema führt deshalb `inkraftRis` (RIS-Wert, einheitlich) getrennt von
`ausgabeBgbl`, `verordnet` und `ausgabeAb` (die tatsächlichen Daten der Verordnung).

## Aufbau

| Datei | Inhalt | Von Hand? |
|---|---|---|
| `Gruppen/Scheidemuenzen.lean` | Schema (`Muenze`, `Metall`, `Anteil`, `Grenze`, `Ermaechtigung`, `Beleg`), Rechtsstände der Nennwertreihen, Prüffunktionen, Modulkopf mit Zitaten | ja |
| `Gruppen/ScheidemuenzenDaten.lean` | `belege` (11 Stücke des alten BGBl mit Ausgabetag und wörtlichen Auszügen), `daten` (95 Instanzen) | nein, erzeugt von `tools/gruppen_formal.py` |
| `Gruppen/ScheidemuenzenPruefung.lean` | Sätze über die ganze Liste, Muster, Gegenproben, Datenmutanten | ja |

`tools/gruppen_formal.py` ist erweitert, nicht kopiert: neue Gruppe in `GRUPPEN`; `Quelle.bgbl_alt` (Text eines Stücks des alten BGBl aus RIS `BgblPdf`,
Textebene mit `pdftotext`, im Zwischenspeicher als `bgbl-alt_<jahr>_<nr>.txt`); Parser `muenze_nennwert`, `muenze_verordnet`, `muenze_ausgabe_ab`, `muenze_anlass`,
`muenze_legierung`, `muenze_masse`, `muenze_annahme`, `muenze_ermaechtigung`, `muenze_abbildungen`, `bgbl_alt_ausgabe`; `muenze_belege` (prüft die Auszüge der
Rechtsgrundlagen und deren Ausgabetage gegen den Text, sonst Fehler); `muenze`, `scheidemuenzen_lean`. `--pruefen` deckt die Datei mit ab (alle vier Gruppen: Exit 0).
`verify/test_gruppen_formal.py` hat 53 Tests (13 neu, alle mit echten Textproben: Titel mit „Feber“, „Ab 14. November 1985 … „… III.“ ausgegeben“ mit Punkt im
Namen der Münze, Typo „Feingehalt 10'4 Feinsilber“ ohne Einheit, „Durchmesser der Münze hat 27,7 mm“, „20g“, Dezimalzeichen `'`, `‘`, `,`, die Eingänge von
1946 (‚B. G. Bl.‘), 1963 (mit zwei Fassungen, mit §§ 1 und 5) und 1955 (Fassung nur mit Datum), BGBl-Seite mit Ziffern ‚4 7 1 .‘ und ‚Ausgegeben a m … Feber‘).

## Rechtsgrundlage

* **Scheidemünzengesetz 1988** (Gesetzesnummer 10004576), Fassung vom 16. 12. 2026, wörtlich im Modulkopf: § 20 Abs 1 (`NOR12050039`), § 19 Abs 1 (`NOR40180184`), § 8 Abs 1 Z 3
  und Abs 2 (`NOR40062809`), § 10 Abs 3 (`NOR40180182`). `tools/zitate.py`: OK. Stand: `stand/SMG-1988-10004576.json` (vier Normen, mit Hash), nicht die
  95 Instanzen.
* **Ältere Gesetze** (Scheidemünzengesetz 1946, 1953, 1963, Silbermünzengesetz 1955 und die Novellen) stehen **nicht** im konsolidierten RIS (`ris.py` findet
  sie nicht). Gelesen sind sie im **BGBl authentisch** (RIS `BgblPdf`). Die Nennwertreihen der Zeit (`rechtsstaende`) beruhen auf wörtlichen Auszügen,
  die der Erzeuger prüft (`MUENZ_BELEGE`, 11 Stücke: 146/1946, 115/1950, 64/1953, 63/1955, 109/1958, 132/1960, 178/1963, 115/1973, 773/1974, 118/1980, 264/1988). Weil die Textebene der zweispaltigen Seiten die Spalten mischt, stehen die Auszüge in Teilstücken (Trennzeichen „[…]“ in `belege`); der Vergleich
  ignoriert Leerraum (die alten Stücke sperren einzelne Wörter: ‚u n d‘).
* **Reihen** (in Groschen; Quellen in `belege`): 1946: unedel 1, 2, 5, 10, 50 g, 1, 2, 5 S; 1950: dazu 20 g; 1953 (neues Gesetz): gleich; Silbermünzengesetz 1955: Silber 10, 20, 25, 50 S;
  132/1960: Silber 5, 10, 20, 25, 50 S; Scheidemünzengesetz 1963: unedel wie 1953, Silber 5, 10, 20, 25, 50 S; 115/1973: unedel dazu 10 S; 773/1974: unedel dazu 20 S, Silber dazu 100 S;
  118/1980: Silber 25, 50, 100, 500 S (5, 10, 20 S Silber entfallen). Die Novellen, die nur den Umlaufhöchstbetrag je Kopf ändern (109/1958, 53/1959, 154/1967, 276/1969,
  331/1970, 264/1988), stehen nicht in der Tabelle; § 19 Abs 3 Z 1 des Scheidemünzengesetzes 1988 führt genau 154/1967, 276/1969, 331/1970, 115/1973, 773/1974, 118/1980 und 264/1988 als
  Novellen des Gesetzes von 1963 auf.

## Instanzen (95)

* **Vollständig 94, teilweise 1.** Vollständig heißt: Fundstelle, Gesetzesnummer, NOR, Ausgabetag des Stücks, Tag der Verordnung, Nennwert (Kurztitel und Titel), Ausgabe ab, Werkstoff, Gewicht,
  Durchmesser, Ermächtigung (Stammgesetz, Paragraph, Fassungen), RIS-Inkrafttreten und Bild sind gelesen. Teilweise: **10004156** (BGBl. Nr. 234/1973, 50 S, Verordnung vom 4. 5. 1973): Der Tag der
  Ausgabe fehlt, weil das PDF unter der Nummer 234/1973 im RIS ein anderes Stück (52. Stück, ab 238) enthält.
* **Anteile der Legierung in Tausendteilen:** 89 (6 Instanzen von 1948 bis 1959 – 1, 5 g Zink; 2, 10 g Aluminium mit Magnesium; 1 S und 50 g aus Kupfer mit Aluminiumgehalt – nennen keine Tausendteile, nur
  ‚aus Zink geprägt‘ oder ‚Aluminiumgehalt von 8'5 v. H.‘; `none`).
* **Feingewicht** bei den 80 Silbermünzen: 79 gelesen; **10004125** (BGBl. Nr. 135/1972, 25 S) nennt ‚Feingehalt 10'4 Feinsilber‘ ohne Einheit (RIS-Text; `none`).
* **Anlass** („Anläßlich …“ im § 1): 59; 14 Instanzen mit Bezeichnung im Kurztitel haben einen § 1 ohne diesen Satz (‚mit der Abbildung der Burg …‘ u. ä.), dort steht das Motiv nur in `bezeichnung`.
  22 Instanzen tragen keine Bezeichnung (Kursmünzen, darunter die zwei mit Einziehungsanordnung).
* **Annahmegrenzen** (Kassen, Privatverkehr): in 20 Texten genannt (3 mit 2 S und 1 S, 2 mit 50 S und 25 S, 15 ‚ohne Begrenzung‘), für 75 `none`.
* **Auflage, Höchstbetrag, Millionen:** in keinem der 95 Texte (gesucht). Das Schema hat dafür kein Feld; ein Feld, das immer `none` ist, wäre ein Scheinfeld. Der Umlaufhöchstbetrag
  je Kopf (40 S bis 750 S) steht nur in den Gesetzen, nicht in den Verordnungen.
* **Bilder:** alle 95 tragen genau ein eingebettetes Bild (`hauptdokument.img1is.png`): 74 im § 3, 19 im Art. 1, eines im § 1 (10004045), eines in der Anl. 1 (10004184). Heruntergeladen wurde nichts.
* **Zeit:** Fundstellen 1948 bis 1988 (1940er: 2, 1950er: 10, 1960er: 8, 1970er: 34, 1980er: 41). Zwischen Verordnung und Ausgabe des Stücks liegen 0 bis 50 Tage, zwischen
  Ausgabe des Stücks und Ausgabe der Münzen 1 bis 139 Tage.
* Nennwerte: 1, 2, 5, 10 und 50 Groschen sowie 1 S, 5 S und 10 S je einmal, 20 S 7-mal, 25 S 12-mal, 50 S 13-mal, 100 S 21-mal, 500 S 34-mal.

## Sätze (`ScheidemuenzenPruefung.lean`, alle mit `decide +kernel`)

Ergebnis je Instanz dreiwertig (`ja`/`nein`/`offen`), Sammelfunktionen `alle`, `zaehle`:

* `nennwert_zulaessig` (+ `nennwert_grenzfall_1980`, `nennwert_grenzfall_1974`): Der Nennwert gehört zur Reihe der Zeit (Rechtsstand am Tag der Verordnung) für Silber oder unedle Metalle. **95 `ja`.**
  Drei Verordnungen liegen auf dem ersten Tag eines neuen Rechtsstands (BGBl. Nr. 136/1980: 500 S am 26. 3. 1980; BGBl. Nr. 774/1974: 100 S am 21. 12. 1974; BGBl. Nr. 195/1963: 50 S am 27. 7. 1963);
  einen Tag früher wären die ersten beiden unzulässig (Beweis im Satz, beide Seiten).
* `werkstoff_zulaessig`: Magnesium (Aluminium mit Magnesium bei den 2 g und 10 g von 1950 und 1951) steht nicht in der Aufzählung des Scheidemünzengesetzes 1946/1953 (‚Nickel, Kupfer, Aluminium, Zink oder
  Legierungen solcher Metalle‘); ob die Aufzählung abschließend ist, sagt der Text nicht: **93 `ja`, 2 `offen`**, die Prüfung kennt kein `nein` (nicht als Fehler gewertet).
* `ermaechtigung_passt` (+ `ermaechtigung_grenzfall_1963`): Der Eingang nennt das Gesetz, das am Tag der Verordnung für den Werkstoff galt (Silber: Silbermünzengesetz 1955, ab 27. 7. 1963 das Gesetz von 1963;
  unedel: 1946, 1953, 1963). **95 `ja`.** BGBl. Nr. 195/1963 (27. 7. 1963) stützt sich auf das Gesetz von 1963 am ersten Tag; einen Tag früher wäre der Eingang falsch (Satz).
* `fassungen_in_kraft`: Jede im Eingang genannte Fassung ist am Tag der Verordnung schon in Kraft (Folgetag der Ausgabe des Stücks aus `belege`). **95 `ja`.** Nicht geprüft: ob die *jüngste* Fassung zitiert ist (20 Verordnungen zitieren
  keine Fassung, viele zitieren eine ältere).
* `zeitfolge_beobachtet`: Verordnung nicht nach der Ausgabe des Stücks, Münzausgabe nach der Ausgabe des Stücks: **94 `ja`, 1 `offen`** (BGBl. Nr. 234/1973).
* `titel_stimmt`: Nennwert im Kurztitel = Nennwert im Titel: 95 `ja`.
* `anteile_ganz` (89 `ja`, 6 `offen`) und `feingewicht_stimmt` (Feingewicht · 1000 = Gewicht · Silberanteil in Milligramm, ohne Rundung; 79 Silbermünzen `ja`, 1 `offen`, 15 Münzen ohne Silber nennen
  kein Feingewicht: insgesamt 94 `ja`, 1 `offen`).
* `annahme_stimmt`: Die Annahmegrenzen der Verordnung entsprechen § 3 des Scheidemünzengesetzes 1963 (1946 § 4, 1953 § 3 gleich): **20 `ja`, 75 `offen`.**
* Bestand: `bestand` (95), `jede_hat_abbildung`, `abbildungen_verschieden`, `inkraft_ris_einheitlich` (§ 19 Abs 1), `silbermuenzen_anzahl` (80), `anlaesse_verschieden` (keine Doppelten nach Nennwert und Bezeichnung), `fundstellen_verschieden`,
  `nor_verschieden`, `rechtsstaende_aus_belegen` (jeder Beginn eines Rechtsstands = Folgetag der Ausgabe des Stücks in `belege`).
* Gegenproben: `nennwert_`, `werkstoff_`, `ermaechtigung_`, `fassungen_`, `zeitfolge_`, `legierung_`, `annahme_`, `bestand_gegenproben` erreichen jeden Ausgang jeder Prüfung (`ja`, `nein`, `offen`) auf Mustern (ein erfundenes Silber-Muster, eine
  erfundene Kursmünze) mit Grenztagen auf beiden Seiten (1950-06-24/25, 1955-04-29/30, 1960-07-12/13, 1963-07-26/27, 1973-03-06/07, 1974-12-20/21, 1980-03-25/26, 31. 12. 1988/1. 1. 1989).
  **`datenmutanten`:** 20 Mutanten der echten Daten (Nennwert +1, Verordnungstag 1946, falsches Stammgesetz, falsche Fassung, Ausgabe vor/am Stück, falscher Titel-Nennwert, Anteil fehlt, Feingewicht ±1 mg, vertauschte Annahmegrenzen,
  doppelte Instanz, gleicher Anlass, falsches Inkrafttreten, fehlendes Bild, doppelte Fundstelle, verschobener Rechtsstand), jeder schlägt an.

## Lücken, Doppel, Verstöße

* **Doppel:** keine. Kein Anlass (Nennwert + Bezeichnung) kommt zweimal vor, keine Fundstelle, kein Dokument, kein Bild. Die 22 Kursmünzen ohne Bezeichnung dürfen denselben Nennwert mehrfach tragen (kein Doppel).
* **Verstöße:** **keine** in den geprüften Sätzen. Damit gibt es **keinen Kandidaten für `site/fehler/`** (nicht angelegt).
* **Lücken im Bestand:** Der Text von BGBl. Nr. 174/1974 (§ 4, 5) verweist auf die Verordnung vom 19. 2. 1957, BGBl. Nr. 54 (10 S Silber), die mit Ablauf des 31. 3. 1977 ihre Wirksamkeit verliert; sie steht nicht im Bestand
  (vermutlich, weil sie am Stichtag nicht mehr in Kraft ist; nicht geprüft). Weitere Verordnungen, die vor 1989 erloschen sind, fehlen dann ebenfalls; ihre Zahl ist ungeprüft.
* **Auffälligkeiten (keine Rechtsfehler):**
  * RIS-Text 10004184 (BGBl. Nr. 174/1974): ‚Zum Außerkrafttreten vgl. § 20 Scheidemünzengesetz 1988, BGBl. Nr. **579**/1988‘ (statt 597/1988) in allen Dokumenten der Verordnung. Daneben kommt ‚Zum Außerkrafttretensdatum‘ vor (z. B. 10004439); das stört nichts.
  * BGBl. Nr. 118/1980 (Art. I Eingang) nennt als Fassung ‚BGBl. Nr. 115/1973 und **73**/1974‘ (gemeint 773/1974): Druckfehler im Stück selbst (Textebene des authentischen PDF).
  * RIS-Typos: ‚Rauhgweicht‘ (10004238), ‚Feingehalt 18 g Feinsilber‘ / ‚Feingehalt 10'4 Feinsilber‘ statt ‚Feingewicht …‘ (10004099, 10004125, 10004183, 10004185), ‚20g‘ ohne Leerzeichen (10004185): vom Erzeuger gelesen oder `none`, nie geraten.
  * Der RIS-Titel von 10004045 und 10004184 ordnet zwei Gegenstände (Ausgabe neuer und Einziehung alter Münzen) in einer Verordnung; die Einziehung ist nicht modelliert.

## Annahmen und Grenzen (bitte beachten)

1. **Inkrafttreten der Novellen = Folgetag der Ausgabe (Art. 49 B-VG).** Am Text geprüft für 773/1974, 115/1973 und 118/1980 (jeweils nur Vollziehungsartikel, keine eigene Inkrafttretensbestimmung); für 146/1946, 115/1950, 64/1953, 63/1955, 109/1958,
   132/1960, 178/1963 nicht am Text geprüft. Davon hängen die Grenzfälle 1974 und 1980 ab; sie wären bei einem späteren Inkrafttreten Verstöße.
2. **Aufzählung der Metalle 1946/1953** (Magnesium): Lesart offen, Ergebnis `offen`, nicht entschieden.
3. Die Rechtsstände ändern nur die Nennwertreihen; Umlaufhöchstbetrag je Kopf, Einziehungen und Gold sind nicht modelliert (siehe Modulkopf „Nicht modelliert“).
4. Ausgabe des BGBl: Seite 1 des Stücks, gefunden nur, wenn die Verordnung mit Nennwert im Inhaltsverzeichnis steht (Nummer oder Titel); sonst `none` (1 Fall: BGBl. Nr. 234/1973).
5. Alle Fundstellen sind **BGBl. vor 1997 (`BglTeil.alt`)**; BGBl authentisch führt kein Ausgabedatum vor 2004 im RIS-Datensatz, deshalb die Stücke aus `BgblPdf`.

## Prüfungen (einzeln, laut Auftrag)

| Prüfung | Ergebnis |
|---|---|
| `lake env lean` auf `Scheidemuenzen`, `ScheidemuenzenDaten`, `ScheidemuenzenPruefung` | ohne Meldung; **0,4 s, 0,6 s, 10,1 s** (Baulauf der drei Module mit `lake build`: 14 Jobs inkl. Importe, Pruefung 13 s) |
| `python3 tools/zitate.py` (3 Dateien) | OK |
| `python3 tools/hinweise.py` (3 Dateien) | 0 Fehler, 0 Hinweise |
| `python3 verify/test_gruppen_formal.py` | 53 Tests OK |
| `python3 tools/gruppen_formal.py --pruefen` | alle vier Gruppen stimmen überein (Exit 0) |
| `python3 tools/module_erzeugen.py --pruefen` | OK (2611 Module) |
| `bash verify/check_sources.sh` | Exit 0 (die Warnung zu `ruecktrittRechtzeitig` in KMG ist vorbestehend) |
| `python3 verify/hash_gate.py` | Exit 0; die vier neuen Normen haben Hash (`stand/SMG-1988-10004576.json`), der Bestand ist nicht angehoben |
| verbotene Zeichen (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`) in den drei Dateien | keine |

Nicht gelaufen: volles Gate, `--schnell`, Vollbau, `tools/mutiere.py` (Mutanten stehen als Sätze in `datenmutanten` und den Gegenproben). Ein Gate steht beim Hauptagenten aus.

## Entscheidungen für den Hauptagenten

1. **Stand/Hash:** `stand/SMG-1988-10004576.json` ist neu (vier Normen, mit Hash); Anlegen von Hand über `integrieren.stand_mergen` (wie im Pilot), denn `integrieren.py --eintraege` kennt das Gesetz nicht (`Gesetzesnummer … unbekannt`).
2. **CI:** `--pruefen` braucht die Texte der alten BGBl-Stücke im Zwischenspeicher (`bgbl-alt_*.txt`, 106 Dateien: 95 Instanzen und 11 Rechtsgrundlagen); fehlen sie, meldet die Prüfung Exit 2 und `check_sources.sh` überspringt sie (wie für die anderen Gruppen).
   Zum Holen ist `pdftotext` (Poppler) nötig; `python3 tools/gruppen_formal.py --gruppe scheidemuenzen --holen`.
3. **Website:** nicht angefasst (Auftrag). Für eine spätere Übersichtsseite mit Bildern genügen je Instanz: Nennwert (Groschen), Bezeichnung, Anlass, Tag der Ausgabe, Werkstoff (Metalle, Anteile), Gewicht, Durchmesser, Fundstelle, Gesetzesnummer, NOR des
   Bild-Dokuments (`abbildung`, z. B. `NOR12046092`; Bild unter `…/Dokumente/Bundesnormen/<NOR>/hauptdokument.img1is.png`, Auszug aus der RIS-Dokumentliste, nicht heruntergeladen) und die Darstellung der Rückseite (Beschreibung steht im Text, ist nicht modelliert).
   Die Seite kann nach Nennwert und Jahrzehnt gruppieren (Tabelle statt langer Liste).
4. **Mögliche Fehlerkandidaten für `site/fehler/`:** keine. Die in „Auffälligkeiten“ genannten Druck- und Schreibfehler (BGBl. 118/1980 ‚73/1974‘, RIS ‚579/1988‘) sind keine Rechtsfehler; ob sie dem RIS gemeldet werden, entscheidest du.
5. **Mutationsprüfung:** `tools/mutiere.py` ist für die neuen Module nicht gelaufen (≤ 2 Jobs möglich).
6. Die zwei Verordnungen mit Einziehung (BGBl. Nr. 439/1968, 174/1974) könnten als eigenes Merkmal modelliert werden, wenn die Einziehung von Silbermünzen (§ 20 Abs 1 Satz 2, § 10) später ein Thema wird.
