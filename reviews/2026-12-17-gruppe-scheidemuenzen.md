# Gruppe „Ausgabe von Scheidemünzen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-scheidemuenzen` (Worktree `austrian-law-lean-sm`), lokal committet, nicht gepusht. Vierte Gruppe nach Pilot, Kaufkraft und Akademischen
Graden: `scheidemuenzen` (Typ BG, Bund, 95 Instanzen), die Verordnungen über die Ausgabe von Scheidemünzen (Groschen und Schilling) von 1948 bis 1988.
Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen, siehe „Prüfungen“.

## Was die Gruppe ist

Die 95 ‚Bundesgesetze‘ sind **Verordnungen des Bundesministers für Finanzen** (Eingang: ‚Auf Grund des § 1 des Scheidemünzengesetzes …‘). Das RIS führt sie als BG.
**§ 20 Abs 1 Scheidemünzengesetz 1988** (`NOR12050039`) bestimmt: Die auf Grund der älteren Scheidemünzengesetze erlassenen Verordnungen
„gelten als Bundesgesetze“ und treten „jeweils nach Maßgabe einer Einziehung der entsprechenden Scheidemünzen gemäß § 10 außer Kraft“. Das ist die Deutung (nicht ein Satz
des RIS), warum bei allen 95 das RIS-Inkrafttreten der 1. 1. 1989 (§ 19 Abs 1, `NOR40180184`) und das „zuletzt geändert“ BGBl. Nr. 597/1988 (das Scheidemünzengesetz 1988)
steht. Der Auftragstext ‚Bundesgesetz‘ stimmt also nur für die RIS-Einordnung. Das Schema führt deshalb `inkraftRis` (der **RIS-Wert**, einheitlich) getrennt von
`ausgabeBgbl`, `verordnet` und `ausgabeAb` (die tatsächlichen Daten der Verordnung).

## Aufbau

| Datei | Inhalt | Von Hand? |
|---|---|---|
| `Gruppen/Scheidemuenzen.lean` | Schema (`Muenze`, `Metall`, `Anteil`, `Grenze`, `Ermaechtigung`, `Beleg`), Rechtsstände der Nennwertreihen, Prüffunktionen, Modulkopf mit Zitaten | ja |
| `Gruppen/ScheidemuenzenDaten.lean` | `belege` (12 Stücke des alten BGBl mit Ausgabetag, geändertem Gesetz und wörtlichen Auszügen), `daten` (95 Instanzen) | nein, erzeugt von `tools/gruppen_formal.py` |
| `Gruppen/ScheidemuenzenPruefung.lean` | Sätze über die ganze Liste, Muster, Gegenproben, Datenmutanten | ja |

`tools/gruppen_formal.py` ist erweitert, nicht kopiert: neue Gruppe in `GRUPPEN`; `Quelle.bgbl_alt` (Text eines Stücks des alten BGBl aus RIS `BgblPdf`,
Textebene mit `pdftotext`, im Zwischenspeicher als `bgbl-alt_<jahr>_<nr>.txt`); Parser `muenze_nennwert`, `muenze_verordnet`, `muenze_ausgabe_ab`, `muenze_anlass`,
`muenze_legierung`, `muenze_masse`, `muenze_annahme`, `muenze_ermaechtigung`, `muenze_abbildungen`, `bgbl_alt_ausgabe`; `muenze_belege` (prüft die Auszüge der
Rechtsgrundlagen, deren Ausgabetage und das geänderte Gesetz gegen den Text, sonst Fehler), `muenz_reihen` und `muenz_rechtsstaende_pruefen` (leiten die Nennwertreihen und Annahmegrenzen der Rechtsstände aus den Teilstücken der Auszüge ab und vergleichen sie mit `rechtsstaende` in `Scheidemuenzen.lean`; Abweichung: Exit 1, Review K3-3),
`muenze_ausgabe_des_stuecks` (Ausgabetag mit Rückgriff auf Nachbarstücke), `muenze`, `scheidemuenzen_lean`. `--pruefen` deckt die Datei mit ab (alle vier Gruppen: Exit 0).
`verify/test_gruppen_formal.py` hat 57 Tests (17 für die Scheidemünzen, alle mit echten Textproben: Titel mit „Feber“, „Ab 14. November 1985 … „… III.“ ausgegeben“ mit Punkt im
Namen der Münze, Typo „Feingehalt 10'4 Feinsilber“ ohne Einheit, „Durchmesser der Münze hat 27,7 mm“, „20g“, Dezimalzeichen `'`, `‘`, `,`, die Eingänge von
1946 (‚B. G. Bl.‘), 1963 (mit zwei Fassungen, mit §§ 1 und 5) und 1955 (Fassung nur mit Datum), BGBl-Seite mit Ziffern ‚4 7 1 .‘ und ‚Ausgegeben a m … Feber‘).

## Rechtsgrundlage

* **Scheidemünzengesetz 1988** (Gesetzesnummer 10004576), Fassung vom 16. 12. 2026, wörtlich im Modulkopf: § 20 Abs 1 (`NOR12050039`), § 19 Abs 1 (`NOR40180184`), § 8 Abs 1 Z 3
  und Abs 2 (`NOR40062809`), § 10 Abs 3 (`NOR40180182`). `tools/zitate.py`: OK. Stand: `stand/SMG-1988-10004576.json` (vier Normen, mit Hash), nicht die
  95 Instanzen.
* **Ältere Gesetze** (Scheidemünzengesetz 1946, 1953, 1963, Silbermünzengesetz 1955 und die Novellen) stehen **nicht** im konsolidierten RIS (`ris.py` findet
  sie nicht). Gelesen sind sie im **BGBl authentisch** (RIS `BgblPdf`). Die Nennwertreihen der Zeit (`rechtsstaende`) beruhen auf wörtlichen Auszügen,
  die der Erzeuger prüft (`MUENZ_BELEGE`, 12 Stücke: 146/1946, 115/1950, 64/1953, 63/1955, 109/1958, 132/1960, 178/1963, 115/1973, 773/1974, 118/1980, 131/1981, 264/1988). Weil die Textebene der zweispaltigen Seiten die Spalten mischt, stehen die Auszüge in Teilstücken (Trennzeichen „[…]“ in `belege`); der Vergleich
  ignoriert Leerraum (die alten Stücke sperren einzelne Wörter: ‚u n d‘).
* **Reihen** (in Groschen; Quellen in `belege`): 1946: unedel 1, 2, 5, 10, 50 g, 1, 2, 5 S; 1950: dazu 20 g; 1953 (neues Gesetz): gleich; Silbermünzengesetz 1955: Silber 10, 20, 25, 50 S;
  132/1960: Silber 5, 10, 20, 25, 50 S; Scheidemünzengesetz 1963: unedel wie 1953, Silber 5, 10, 20, 25, 50 S; 115/1973: unedel dazu 10 S; 773/1974: unedel dazu 20 S, Silber dazu 100 S;
  118/1980: Silber 25, 50, 100, 500 S (5, 10, 20 S Silber entfallen). Die Gesetze, die die Nennwertreihen nicht ändern, stehen nicht in `rechtsstaende`: 109/1958 und 53/1959 (§ 1 Abs 4, Umlaufhöchstbetrag), 154/1967, 331/1970 und 264/1988 (§ 1 Abs 3, Höchstbetrag je Kopf),
  276/1969 (Art II einer Nationalbankgesetz-Novelle: § 4 Abs 2 Satz 3 SMG 1963 entfällt) und die Kundmachung BGBl. 131/1981 (berichtigt in 118/1980 Art. I ‚73/1974‘ zu ‚773/1974‘; sie steht in `belege`, weil sie zur Fassungskette des Gesetzes von 1963 gehört). Die Novellen sind im Wortlaut gelesen (Stücke im Zwischenspeicher). § 19 Abs 3 Z 1 des Scheidemünzengesetzes 1988 führt genau 154/1967, 276/1969, 331/1970, 115/1973, 773/1974, 118/1980 und 264/1988 als
  Novellen des Gesetzes von 1963 auf.

## Instanzen (95)

* **Vollständig 95.** Vollständig heißt: Fundstelle, Gesetzesnummer, NOR, Ausgabetag des Stücks, Tag der Verordnung, Nennwert (Kurztitel und Titel), Ausgabe ab, Werkstoff, Gewicht,
  Durchmesser, Ermächtigung (Stammgesetz, Paragraph, Fassungen), RIS-Inkrafttreten und Bild sind gelesen. **10004156** (BGBl. Nr. 234/1973, 50 S, Verordnung vom 4. 5. 1973): Das PDF unter der Nummer 234/1973 enthält im RIS ein anderes Stück (52. Stück, Ausgabe 30. 5. 1973); der Tag der
  Ausgabe (22. 5. 1973, 51. Stück) steht im Inhaltsverzeichnis der Nachbarstücke 235 und 236 mit ‚2 3 4 . Verordnung: Ausgabe von Scheidemünzen zu 50 Schilling‘ und kommt über den dokumentierten Rückgriff des Erzeugers in die Daten (Review K3-2).
* **Anteile der Legierung in Tausendteilen:** 88 (7 nicht: 6 Instanzen von 1948 bis 1959 – 1, 5 g Zink; 2, 10 g Aluminium mit Magnesium; 1 S und 50 g aus Kupfer mit Aluminiumgehalt – nennen nicht beide Anteile in Tausendteilen: nur
  ‚aus Zink geprägt‘ oder ‚Aluminiumgehalt von 8'5 v. H.‘ bzw. Magnesiumgehalt, also nur ein Anteil; `none`; und BGBl. Nr. 174/1974, 10 S: ‚Legierung von 750 Tausendteilen Kupfer mit einem Kern aus Reinnickel‘, ein Kern aus Reinnickel ist kein Anteil in Tausendteilen: `none`, Review K3-5).
* **Feingewicht** bei den 80 Silbermünzen: 79 gelesen; **10004125** (BGBl. Nr. 135/1972, 25 S) nennt ‚Feingehalt 10'4 Feinsilber‘ ohne Einheit (RIS-Text; `none`).
* **Anlass** („Anläßlich …“ im § 1): 59; 14 Instanzen mit Bezeichnung im Kurztitel haben einen § 1 ohne diesen Satz (‚mit der Abbildung der Burg …‘ u. ä.), dort steht das Motiv nur in `bezeichnung`.
  22 Instanzen tragen keine Bezeichnung im Kurztitel (Kurs- und ältere Gedenkmünzen; 13 davon aus Silber, z. B. 25 S 1955 Bundestheater 171/1955, 50 S 1959 Andreas Hofer 15/1959, 50 S 1963 600 Jahre Tirol 195/1963, 50 S 1963 Olympia 1964 332/1963); sie sind nicht alle Kursmünzen.
  Mehrfach erscheint nur ein Anlass: ‚der XII. Olympischen Winterspiele in Innsbruck im Jahre 1976‘ (100 S) in vier Ausgaben (BGBl. Nr. 774/1974, 436/1975, 454/1975, 619/1975).
* **Annahmegrenzen** (Kassen, Privatverkehr): **20 gelesen, 21 genannt, eine nicht gelesen.** Gelesen: 13 Silbermünzen (ohne Begrenzung) und 7 unedle (3 mit 2 S und 1 S: 1 g, 5 g, 2 g; 2 mit 50 S und 25 S: 1 S und 50 g von 1959; 2 ohne Begrenzung: 5 S 1968, 10 S 1974); für 75 `none`.
  Genannt, aber nicht gelesen: BGBl. Nr. 241/1951 (‚bis zum Betrag von 20 S‘, ‚in einem 10 S übersteigenden Betrag‘): der Parser trifft die Formulierung nicht und bleibt bei `none`, geraten wird nicht.
* **Auflage, Höchstbetrag, Millionen:** in keinem der 95 Texte (gesucht). Das Schema hat dafür kein Feld; ein Feld, das immer `none` ist, wäre ein Scheinfeld. Der Umlaufhöchstbetrag
  je Kopf (40 S bis 750 S) steht nur in den Gesetzen, nicht in den Verordnungen.
* **Bilder:** alle 95 tragen genau ein eingebettetes Bild (`hauptdokument.img1is.png`): 74 im § 3, 19 im Art. 1, eines im § 1 (10004045), eines in der Anl. 1 (10004184). Heruntergeladen wurde nichts.
* **Zeit:** Fundstellen 1948 bis 1988 (1940er: 2, 1950er: 10, 1960er: 8, 1970er: 34, 1980er: 41). Zwischen Verordnung und Ausgabe des Stücks liegen 0 bis 50 Tage, zwischen
  Ausgabe des Stücks und Ausgabe der Münzen 1 bis 139 Tage.
* Zählprobe: 73 Instanzen tragen eine Bezeichnung im Kurztitel, 22 keine (73 + 22 = 95).
* Nennwerte: 1, 2, 5, 10 und 50 Groschen sowie 1 S, 5 S und 10 S je einmal, 20 S 7-mal, 25 S 12-mal, 50 S 13-mal, 100 S 21-mal, 500 S 34-mal.

## Sätze (`ScheidemuenzenPruefung.lean`, alle mit `decide +kernel`)

Ergebnis je Instanz dreiwertig (`ja`/`nein`/`offen`), Sammelfunktionen `alle`, `zaehle`:

* `nennwert_zulaessig` (+ `nennwert_grenzfall_1980`, `nennwert_grenzfall_1974`): Der Nennwert gehört zur Reihe der Zeit (Rechtsstand am Tag der Verordnung) für Silber oder unedle Metalle. **95 `ja`.**
  Drei Verordnungen liegen auf dem ersten Tag eines neuen Rechtsstands (BGBl. Nr. 136/1980: 500 S am 26. 3. 1980; BGBl. Nr. 774/1974: 100 S am 21. 12. 1974; BGBl. Nr. 195/1963: 50 S am 27. 7. 1963);
  einen Tag früher wären die ersten beiden unzulässig (Beweis im Satz, beide Seiten). Das ist **vom Modell gedeckt** (Rechtsstand am Tag der Verordnung, Inkrafttreten am Folgetag der Ausgabe des Stücks), nicht vom Text belegt, ob die Verordnung selbst vor dem Rechtsstand wirksam wäre; dazu der zweite Satz `nennwert_zulaessig_bei_ausgabe` (Rechtsstand am Tag der Ausgabe der Münzen, **95 `ja`**).
* `werkstoff_zulaessig`: Magnesium (Aluminium mit Magnesium bei den 2 g und 10 g von 1950 und 1951) steht nicht in der Aufzählung des Scheidemünzengesetzes 1946/1953 (‚Nickel, Kupfer, Aluminium, Zink oder
  Legierungen solcher Metalle‘); ob die Aufzählung abschließend ist, sagt der Text nicht: **93 `ja`, 2 `offen`**, die Prüfung kennt kein `nein` (nicht als Fehler gewertet). BGBl. Nr. 241/1951 (2 g) ist durch BGBl. Nr. 427/1979 geändert (Magnesium nicht mehr nötig); der Satz wertet den Werkstoff nach dem Gesetz von 1946/1953.
* `ermaechtigung_passt` (+ `ermaechtigung_grenzfall_1963`): Der Eingang nennt das Gesetz, das am Tag der Verordnung für den Werkstoff galt (Silber: Silbermünzengesetz 1955, ab 27. 7. 1963 das Gesetz von 1963;
  unedel: 1946, 1953, 1963). **95 `ja`.** BGBl. Nr. 195/1963 (27. 7. 1963) stützt sich auf das Gesetz von 1963 am ersten Tag; einen Tag früher wäre der Eingang falsch (Satz).
* `fassungen_in_kraft`: Jede im Eingang genannte Fassung ist am Tag der Verordnung schon in Kraft (Folgetag der Ausgabe des Stücks aus `belege`). **95 `ja`;** jede genannte Fassung muss das Stammgesetz der Ermächtigung ändern (`aendert` im Beleg, K3-1). Nicht geprüft: ob die *jüngste* Fassung zitiert ist (20 Verordnungen zitieren
  keine Fassung, viele zitieren eine ältere).
* `zeitfolge_beobachtet`: Verordnung nicht nach der Ausgabe des Stücks, Münzausgabe nach der Ausgabe des Stücks: **95 `ja`.**
* `titel_stimmt`: Nennwert im Kurztitel = Nennwert im Titel: 95 `ja`.
* `anteile_ganz` (88 `ja`, 7 `offen`) und `feingewicht_stimmt` (Feingewicht · 1000 = Gewicht · Silberanteil in Milligramm, ohne Rundung; 79 Silbermünzen `ja`, 1 `offen`, 15 Münzen ohne Silber nennen
  kein Feingewicht: insgesamt 94 `ja`, 1 `offen`).
* `annahme_stimmt` (+ `annahme_zeitabhaengig`): Die Annahmegrenzen der Verordnung entsprechen der Annahmepflicht des Rechtsstands am Tag der Verordnung (Review K1-1): 1946 § 4 und 1953 § 3: Kassen 2/20/50 S, Privatverkehr 1/10/25 S, die höheren Werte im Privatverkehr nur bis 100 S, bei den Kassen unbegrenzt;
  Silbermünzengesetz 1955 § 3 Abs 1: Silbermünzen bei Kassen und im Privatverkehr ohne Begrenzung; Scheidemünzengesetz 1963 § 3: die übrigen Werte auch im Privatverkehr ohne Begrenzung. **20 `ja`, 0 `nein`, 75 `offen`.** `annahme_zeitabhaengig` zeigt: dieselbe Verordnung mit Datum 1950 statt der echten Zeit hat 2 `nein`.
* Bestand: `bestand` (95), `jede_hat_abbildung`, `abbildungen_verschieden`, `inkraft_ris_einheitlich` (RIS-Wert, § 19 Abs 1), `silbermuenzen_anzahl` (80, Zählprobe), `bezeichnungen_je_nennwert_verschieden` (keine Doppelten nach Nennwert und Bezeichnung; früher `anlaesse_verschieden`, falsch benannt), `ausgabetage_je_nennwert_verschieden` (zweiter Satz über Nennwert und `ausgabeAb`), `anlass_serie_olympia` (der einzige Anlass mit mehreren Ausgaben: 100 S, vier Ausgaben), `fundstellen_verschieden`,
  `nor_verschieden`, `rechtsstaende_aus_belegen` (jeder Beginn eines Rechtsstands = Folgetag der Ausgabe des Stücks in `belege`).
* Gegenproben: `nennwert_`, `werkstoff_`, `ermaechtigung_`, `fassungen_`, `zeitfolge_`, `legierung_`, `annahme_`, `bei_ausgabe_`, `bestand_gegenproben` erreichen jeden Ausgang jeder Prüfung (`ja`, `nein`, `offen`) auf Mustern (ein erfundenes Silber-Muster, eine
  erfundene Kursmünze) mit Grenztagen auf beiden Seiten (1950-06-24/25, 1955-04-29/30, 1960-07-12/13, 1963-07-26/27, 1973-03-06/07, 1974-12-20/21, 1980-03-25/26, 31. 12. 1988/1. 1. 1989).
  **`datenmutanten`:** 30 Mutanten der echten Daten (Nennwert +1, Verordnungstag 1946, Ausgabe der Münzen vor/nach allen Rechtsständen, falsches Stammgesetz, falsche Fassung, Beleg ändert ein anderes Gesetz, Ausgabe vor/am Stück, falscher Titel-Nennwert, Anteil fehlt, Feingewicht ±1 mg, Magnesium im Werkstoff, vertauschte Annahmegrenzen, Verordnungstag 1950 bei der Annahme,
  doppelte Instanz, gleiches Paar aus Nennwert und Bezeichnung oder Ausgabetag, zweite Serie, falsches Inkrafttreten, fehlendes Bild, doppelte Fundstelle, verschobener Rechtsstand), jeder schlägt an.

## Lücken, Doppel, Verstöße

* **Doppel:** keine. Kein Anlass (Nennwert + Bezeichnung) kommt zweimal vor, keine Fundstelle, kein Dokument, kein Bild. Die 22 Münzen ohne Bezeichnung dürfen denselben Nennwert mehrfach tragen (kein Doppel). Die Olympia-Serie (100 S, ‚XII. Olympische Winterspiele‘) ist gleicher Anlass in vier Ausgaben, kein Doppel (verschiedene Ausgabetage).
* **Verstöße:** **keine** in den geprüften Sätzen. Damit gibt es **keinen Kandidaten für `site/fehler/`** (nicht angelegt).
* **Lücken im Bestand:** Der Text von BGBl. Nr. 174/1974 (§ 4, 5) verweist auf die Verordnung vom 19. 2. 1957, BGBl. Nr. 54 (10 S Silber), die mit Ablauf des 31. 3. 1977 ihre Wirksamkeit verliert; sie steht nicht im Bestand
  (vermutlich, weil sie am Stichtag nicht mehr in Kraft ist; nicht geprüft). Weitere Verordnungen, die vor 1989 erloschen sind, fehlen dann ebenfalls; ihre Zahl ist ungeprüft.
* **Auffälligkeiten (keine Rechtsfehler):**
  * RIS-Text 10004184 (BGBl. Nr. 174/1974): ‚Zum Außerkrafttreten vgl. § 20 Scheidemünzengesetz 1988, BGBl. Nr. **579**/1988‘ (statt 597/1988) in allen Dokumenten der Verordnung. Daneben kommt ‚Zum Außerkrafttretensdatum‘ vor (z. B. 10004439); das stört nichts.
  * BGBl. Nr. 118/1980 (Art. I Eingang) nennt als Fassung ‚BGBl. Nr. 115/1973 und **73**/1974‘ (gemeint 773/1974): Druckfehler im Stück selbst, **amtlich berichtigt** durch die Kundmachung BGBl. Nr. 131/1981 (Z 6, ausgegeben 17. 3. 1981: ‚Im Art. I erster Satz hat es statt ‚73/1974‘ richtig ‚773/1974‘ zu lauten‘). Damit ist es keine offene Frage und nicht dem RIS zu melden.
  * RIS-Text 10004188 (§ 3 Abs 1) nennt die ‚XIII. Olympischen Winterspiele‘, das Stück BGBl. Nr. 774/1974 druckt ‚XII.‘: kein Kandidat für `site/fehler/` (Abweichung der Zählung der Spiele, nicht modelliert).
  * RIS-Typos: ‚Rauhgweicht‘ (10004238), ‚Feingehalt 18 g Feinsilber‘ / ‚Feingehalt 10'4 Feinsilber‘ statt ‚Feingewicht …‘ (10004099, 10004125, 10004183, 10004185), ‚20g‘ ohne Leerzeichen (10004185): vom Erzeuger gelesen oder `none`, nie geraten.
  * Der RIS-Titel von 10004045 und 10004184 ordnet zwei Gegenstände (Ausgabe neuer und Einziehung alter Münzen) in einer Verordnung; die Einziehung ist nicht modelliert.

## Annahmen und Grenzen (bitte beachten)

1. **Inkrafttreten der Gesetze = Folgetag der Ausgabe (Art. 49 Abs 1 B-VG).** Art 49 Abs 1 B-VG ist wörtlich zitiert („Ihre verbindende Kraft beginnt, wenn nicht ausdrücklich anderes bestimmt ist, nach Ablauf des Tages, an dem das Stück des Bundesgesetzblattes, das die Kundmachung enthält, herausgegeben und versendet wird“), in drei historischen Fassungen gleich (`NOR12002723` bis 6. 4. 1964, `NOR12006362` 7. 4. 1964 bis 13. 4. 1972, `NOR12007528` 14. 4. 1972 bis 31. 12. 1996; in `stand/B-VG-10000138.json`, mit Hash).
   Die Annahme „herausgegeben und versendet“ = ‚Ausgegeben am‘ auf Seite 1 des Stücks bleibt eine Gleichsetzung. Die neun Gesetze, die die Reihen ändern (146/1946, 115/1950, 64/1953, 63/1955, 132/1960, 178/1963, 115/1973, 773/1974, 118/1980), sind auf eine eigene Inkrafttretensbestimmung gelesen: keine. (Das ‚tritt mit 1. Jänner 1980 in Kraft‘ im Stück 118/1980 gehört zum Presseförderungsgesetz in der Nachbarspalte.) Davon hängen die Grenzfälle 1974 und 1980 ab; sie wären bei einem späteren Inkrafttreten Verstöße.
2. **Aufzählung der Metalle 1946/1953** (Magnesium): Lesart offen, Ergebnis `offen`, nicht entschieden.
3. Die Rechtsstände ändern nur die Nennwertreihen; Umlaufhöchstbetrag je Kopf, Einziehungen und Gold sind nicht modelliert (siehe Modulkopf „Nicht modelliert“).
4. Ausgabe des BGBl: Seite 1 des Stücks, gefunden nur, wenn die Verordnung mit Nennwert im Inhaltsverzeichnis steht (Nummer, oder Titel mit dem Datum der Verordnung im Text des Stücks); BGBl. Nr. 234/1973 über das Nachbarstück (Nummer und Titel). Sonst `none` (0 Fälle).
5. Alle Fundstellen sind **BGBl. vor 1997 (`BglTeil.alt`)**; BGBl authentisch führt kein Ausgabedatum vor 2004 im RIS-Datensatz, deshalb die Stücke aus `BgblPdf`.

## Prüfungen (einzeln, laut Auftrag)

| Prüfung | Ergebnis |
|---|---|
| `lake build` auf `Scheidemuenzen`, `ScheidemuenzenDaten`, `ScheidemuenzenPruefung` (gleich `lake env lean`, aber mit neuen .olean) | ohne Meldung; **0,2 s (bereits gebaut), 0,9 s, 14,5 s** (1,4 GB Höchstspeicher, 14 Jobs inkl. Importe) |
| `python3 tools/zitate.py` (3 Dateien) | OK |
| `python3 tools/hinweise.py` (3 Dateien) | 0 Fehler, 0 Hinweise |
| `python3 verify/test_gruppen_formal.py` | 57 Tests OK |
| `python3 tools/gruppen_formal.py --pruefen` | alle vier Gruppen stimmen überein (Exit 0) |
| `python3 tools/module_erzeugen.py --pruefen` | OK (2611 Module) |
| `bash verify/check_sources.sh` | Exit 0 (die Warnung zu `ruecktrittRechtzeitig` in KMG ist vorbestehend) |
| `python3 verify/hash_gate.py` | Exit 0; die vier neuen Normen haben Hash (`stand/SMG-1988-10004576.json`) und die drei neuen historischen Fassungen von Art 49 B-VG ebenso (`stand/B-VG-10000138.json`), der Bestand ist nicht angehoben |
| verbotene Zeichen (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`) in den drei Dateien | keine |

Nicht gelaufen: volles Gate, `--schnell`, Vollbau, `tools/mutiere.py` (Mutanten stehen als Sätze in `datenmutanten` und den Gegenproben). Ein Gate steht beim Hauptagenten aus.

## Entscheidungen für den Hauptagenten

1. **Stand/Hash:** `stand/SMG-1988-10004576.json` ist neu (vier Normen, mit Hash); Anlegen von Hand über `integrieren.stand_mergen` (wie im Pilot), denn `integrieren.py --eintraege` kennt das Gesetz nicht (`Gesetzesnummer … unbekannt`).
2. **CI:** `--pruefen` braucht die Texte der alten BGBl-Stücke im Zwischenspeicher (`bgbl-alt_*.txt`, 112 Dateien: 95 Instanzen, 12 Rechtsgrundlagen, die Nachbarstücke 235 und 236/1973 für BGBl. Nr. 234/1973 und weitere; fehlt das Nachbarstück, hätte 234/1973 keinen Ausgabetag und `--pruefen` meldet es); fehlen sie, meldet die Prüfung Exit 2 und `check_sources.sh` überspringt sie (wie für die anderen Gruppen).
   Zum Holen ist `pdftotext` (Poppler) nötig; `python3 tools/gruppen_formal.py --gruppe scheidemuenzen --holen`.
3. **Website:** nicht angefasst (Auftrag). Für eine spätere Übersichtsseite mit Bildern genügen je Instanz: Nennwert (Groschen), Bezeichnung, Anlass, Tag der Ausgabe, Werkstoff (Metalle, Anteile), Gewicht, Durchmesser, Fundstelle, Gesetzesnummer, NOR des
   Bild-Dokuments (`abbildung`, z. B. `NOR12046092`; Bild unter `…/Dokumente/Bundesnormen/<NOR>/hauptdokument.img1is.png`, Auszug aus der RIS-Dokumentliste, nicht heruntergeladen) und die Darstellung der Rückseite (Beschreibung steht im Text, ist nicht modelliert).
   Die Seite kann nach Nennwert und Jahrzehnt gruppieren (Tabelle statt langer Liste).
4. **Mögliche Fehlerkandidaten für `site/fehler/`:** keine. Die in „Auffälligkeiten“ genannten Druck- und Schreibfehler (RIS ‚579/1988‘ u. ä.) sind keine Rechtsfehler; das Druckfehlerbeispiel 118/1980 ist amtlich berichtigt (131/1981); die RIS-Typos ‚579/1988‘ u. ä. zu melden entscheidest du.
5. **Mutationsprüfung:** `tools/mutiere.py` ist für die neuen Module nicht gelaufen (≤ 2 Jobs möglich).
6. Die zwei Verordnungen mit Einziehung (BGBl. Nr. 439/1968, 174/1974) könnten als eigenes Merkmal modelliert werden, wenn die Einziehung von Silbermünzen (§ 20 Abs 1 Satz 2, § 10) später ein Thema wird.

## Review-Fixes (17. 12. 2026)

Umsetzung des Reviews `review-sm.md` (Hauptagent), Reihenfolge wie dort. Ein Commit auf dem Branch, nicht gepusht; weiterhin kein Gate und kein Vollbau.

| Befund | Umsetzung |
|---|---|
| **K1-1** `annahmeErwartet` zeitabhängig | `Rechtsstand` trägt `kassen`, `privat` (Beträge der drei Stufen in S) und `privatHoeher` (Grenze für die höheren Werte im Privatverkehr). Wörtlich gelesen: 1946 § 4 und 1953 § 3 (Privatverkehr: die höheren Werte nur bis zu einem Gesamtbetrag von 100 S), Silbermünzengesetz 1955 § 3 Abs 1 (Silber bei allen Kassen und im Privatverkehr ohne Begrenzung), Scheidemünzengesetz 1963 § 3 (die übrigen Werte ohne Begrenzung). `annahmeErwartet` nimmt Rechtsstand und Werkstoff; `annahmeStimmt` nimmt den Tag der Verordnung. Neu: `annahme_zeitabhaengig`. Ergebnis unverändert **20 `ja`, 75 `offen`**; dieselben Daten mit Verordnungstag 1950 haben 2 `nein` (Mutant). |
| **K2-1, K2-2** Sätze und „Kursmünzen“ | `anlaesse_verschieden` heißt `bezeichnungen_je_nennwert_verschieden`; zweiter Satz `ausgabetage_je_nennwert_verschieden` (Nennwert, `ausgabeAb`); `anlass_serie_olympia` (der einzige Anlass mit mehreren Ausgaben). ‚Kursmünzen‘ ersetzt durch ‚ohne Bezeichnung im Kurztitel‘ (22, davon 13 Silber); Annahmegrenzen: 20 gelesen, 21 genannt, eine (241/1951) nicht gelesen. |
| **K2-3** Art 49 B-VG | Wörtlich im Modulkopf zitiert; drei historische Fassungen (`NOR12002723`, `NOR12006362`, `NOR12007528`) mit Hash in `stand/B-VG-10000138.json`, Datei `Scheidemuenzen.lean`, `ausser_kraft` gesetzt. Der Bericht zitiert sie unter „Annahmen“. |
| **K3-1** BGBl. 131/1981 | Als Beleg in der Fassungskette (Z 6 berichtigt 118/1980 Art. I); `Beleg.aendert` nennt das Gesetz, das das Stück ändert; `fassungenInKraft` verlangt, dass die genannte Fassung das Stammgesetz ändert. Nicht in den Reihen (sie ändert keine Reihe). |
| **K3-2** Ausgabetag 234/1973 | Rückgriff in `muenze_ausgabe_des_stuecks`: ein Nachbarstück (±3), dessen Verzeichnis die Verordnung mit Nummer und Titel führt (hier 235 und 236, Ausgabe 22. 5. 1973). Der Treffer nur über den Titel zählt nur noch mit dem Datum der Verordnung im Text. Tests mit echter Textprobe. `zeitfolge_beobachtet` jetzt **95 `ja`**. |
| **K3-3** Reihen an die Auszüge | `muenz_reihen` leitet die Reihen und Annahmegrenzen aus den Teilstücken ab; `muenz_rechtsstaende_pruefen` vergleicht sie mit `rechtsstaende`; `gruppen_formal.py` bricht mit Exit 1 bei Abweichung ab (Tests: Übereinstimmung und drei Abweichungen). |
| **K3-4** Tag der Münzausgabe | Zweite Sätze `nennwert_zulaessig_bei_ausgabe` und `ermaechtigung_passt_bei_ausgabe` am Tag von `ausgabeAb`: je 95 `ja`; Gegenproben (`bei_ausgabe_gegenproben`) und Mutanten (1946, 1989). |
| **K3-5** Werkstoff und Legierung | BGBl. Nr. 241/1951 ist durch BGBl. Nr. 427/1979 geändert (Magnesium nicht mehr nötig): im Bericht beim Werkstoff vermerkt, die Instanz bleibt `offen`. 174/1974: ‚… mit einem Reinnickelkern‘ liefert `anteile := none` (der Kern ist kein Anteil in Tausendteilen), `anteile_ganz` jetzt 88/0/7. Die sechs Instanzen mit einem Gehalt in v. H. ‚nennen nur einen Anteil‘ (statt ‚keine Tausendteile‘). |
| **K3-6** `werkstoff_zulaessig` in `datenmutanten` | Zwei Mutanten (Magnesium in 10003910; Magnesium bei Verordnungstag 1955), der Satz zählt das Ergebnis (`ja ≠ 93`). |
| **K3-7** `fassungen_in_kraft` | Wie K3-1: `Beleg.aendert`; jede genannte Fassung muss das Stammgesetz ändern. Gegenproben (115/1973 als Fassung des Silbermünzengesetzes) und Mutant (`aendert` auf ein anderes Gesetz). |
| **K3-8** Zählsätze, RIS-Wert | `bestand` und `silbermuenzen_anzahl` im Docstring als ‚Zählprobe‘; `inkraft_ris_einheitlich` und der Modulkopf nennen den ‚RIS-Wert‘, die Ableitung aus § 20 Abs 1 steht als Deutung. |
| **K3-9** § 19 Abs 3 Z 1 | Im Modulkopf wörtlich zitiert (`NOR40180184`, gelesen aus dem Zwischenspeicher): ‚treten außer Kraft: 1. Das Bundesgesetz … (Scheidemünzengesetz 1963) in der Fassung der Bundesgesetze BGBl. Nr. 154/1967, 276/1969, 331/1970, 115/1973, 773/1974, 118/1980 und 264/1988‘. |
| **K3-10** Novellen | Der Bericht sagt ‚ändern die Nennwertreihen nicht‘ und nennt die geänderten Absätze (109/1958, 53/1959: § 1 Abs 4; 154/1967, 331/1970, 264/1988: § 1 Abs 3; 276/1969: § 4 Abs 2 SMG 1963); 109/1958, 53/1959, 154/1967 sind neu gelesen. |
| **Klasse 4** Stil | ‚…‘ statt „…“ für alles außer Normwortlaut (Modulkopf, Prüfungsdatei, Bericht, Auszüge in `belege`); ‚weil‘ als Deutung gekennzeichnet; ‚Am Text geprüft für 773/1974 …‘ neu gefasst (Art 49 B-VG). |

**Nicht umgesetzt, mit Grund:**

* BGBl. Nr. 241/1951 (Annahme ‚bis zum Betrag von 20 S‘): bleibt `none`; die Formulierung weicht ab, geraten wird nicht.
* `tools/mutiere.py` und ein Gate sind nicht gelaufen (Auftrag); stattdessen vier Datenmutanten in `ScheidemuenzenDaten.lean` von Hand, jeder wurde von einem Satz gefangen und danach zurückgesetzt (Annahme der Kassen unbegrenzt: `annahme_stimmt`, `annahme_zeitabhaengig`; `ausgabeAb` 1940: `nennwert_zulaessig_bei_ausgabe`, `ermaechtigung_passt_bei_ausgabe`, `zeitfolge_beobachtet`; Ausgabe des Stücks von 234/1973 gelöscht: `zeitfolge_beobachtet`; Magnesium in 10003910: `werkstoff_zulaessig`).

## Gate (17. 12. 2026)

Erster Lauf rot in `ris`: `verify/test_ris.py` meldete den doppelten Eintrag Art 49 B-VG (drei Altfassungen als eigene Einträge neben der geltenden Fassung `NOR40152501`). Doppelte Bezeichnungen mit eigenem `ausser_kraft` sind nur bei außer Kraft getretenen Gesetzen erlaubt. Die Altfassungen `NOR12002723`, `NOR12006362` und `NOR12007528` stehen jetzt als `historisch` beim geltenden Eintrag (wie AbgEO § 9). Zweiter Lauf: alle 19 Spalten 0 (Negativkontrollen liefen, weil `tools/gruppen_formal.py` geändert ist).
