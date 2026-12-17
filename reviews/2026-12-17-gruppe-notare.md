# Gruppe „Notarstellen-Verordnungen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-notare` (Worktree `austrian-law-lean-no`), lokal committet, nicht gepusht. Fünfte Gruppe nach Pilot, Kaufkraft, Akademischen Graden und
Scheidemünzen: `notare` (Typ V, Bund, Kurztitel mit ‚Notarstelle‘), **244 Verordnungen** des Justizministeriums von 1885 bis 2026, die Notarstellen errichten,
den Amtssitz einer Notarstelle verlegen, eine Notarstelle auflassen oder (zwei Verordnungen von 1885 und 1887) das Verfahren der Besetzung regeln.
Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen, siehe „Prüfungen“.

## Was die Gruppe ist

Rechtsgrundlage ist **§ 9 Notariatsordnung** (`NOR40015658`, im RIS nur in der Fassung seit 1. 6. 1999, bis heute unverändert). Wörtlich (Kopf von
`Notarstellen.lean`): Abs 1 Satz 1 ‚Der Bundesminister für Justiz wird ermächtigt, durch Verordnung weitere Notarstellen zu errichten oder den Amtssitz von
Notarstellen an einen anderen Ort zu verlegen, wenn dies zur ortsnahen Betreuung der Bevölkerung … erforderlich ist‘, Satz 2 ‚Desgleichen wird der Bundesminister
für Justiz ermächtigt, durch Verordnung bestehende Notarstellen aufzulassen, wenn sich die Verhältnisse entsprechend geändert haben‘; Abs 2 verlangt vorher ein
Gutachten der Notariatskammer. **§ 11 Abs 1 BGBlG 2004** (`NOR40045914`) gilt für das Inkrafttreten (Ablauf des Tages der Freigabe) und wird für die Jahrgänge
davor als Annahme übernommen und gegen das RIS geprüft. Der Gesetzesbefehl, die Zahl der Stellen festzulegen, kommt in keiner Verordnung vor (kein Konstruktor).

## Aufbau

* `AustrianLawLean/Gruppen/Notarstellen.lean`: Schema (`Verordnung`, `Massnahme`, `Art`, `Wirkung`, `Organ`, `Grundlage`) und Prüffunktionen. Die Wirksamkeit ‚mit Ablauf des d‘ rechnet
  der Kalender (`Datum.folgetag`), nicht von Hand. Die Lesart der Ordnungszahl ist ein Parameter (`Lesart`), ohne Voreinstellung.
* `AustrianLawLean/Gruppen/NotarstellenDaten.lean`: 244 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe notare` (nicht von Hand).
* `AustrianLawLean/Gruppen/NotarstellenPruefung.lean`: 33 Theoreme mit `decide +kernel`: 19 Sätze über die ganze Liste, 7 Gegenproben, 7 Mutantensätze.
* `tools/gruppen_formal.py`: um die Gruppe erweitert (+ ca. 520 Zeilen: `no_*`-Funktionen, `notar`, `notarstellen_lean`, `Quelle.bgbl_stueck`), `--pruefen` deckt sie ab.
* `verify/test_gruppen_formal.py`: 13 neue Tests mit echten Wortlauten (Namen der Amtsinhaber durch ‚N. N.‘ ersetzt), insgesamt 70.
* `stand/NO-10001677.json` (§ 9) und `stand/BGBlG-20002988.json` (§ 11): `dateien` um `Notarstellen.lean` ergänzt. **Kein `historisch`-Eintrag**: Das RIS führt für § 9 NO keine ältere Fassung
  (Aufruf mit Stichtagen von 1960 bis 1999-05-31 liefert nichts); die Fassungen vor dem 1. 6. 1999 sind unbekannt (Nicht modelliert). Die einzelnen Verordnungen stehen nicht in `stand/`.

## Instanzen (244)

| | Zahl |
|---|---|
| Verordnungen insgesamt | 244 (84 im alten BGBl, 158 BGBl. II, 2 im JMVBl; kein Teil I) |
| Wortlaut gelesen (`massnahmen` nicht `none`) | **244** (kein Wortlaut offen) |
| davon Maßnahmen an einer Stelle | 242 Verordnungen mit **255 Maßnahmen**: 239 Errichtungen, 10 Verlegungen, 6 Auflassungen |
| davon Verfahren (keine Stelle) | 2 (JMVBl 5/1885, 36/1887) |
| **vollständig erfasst** (Fundstelle, Ausgabetag, Eingang mit § 9, Art, Sprengel, Ort, Zahl, Wirksamkeitstag) | **237** (die 242 BGBl-Verordnungen ohne die 5 mit fehlendem Wirksamkeitstag) |
| **teilweise erfasst** | 7: 5 Verordnungen von 1947 bis 1963 ohne Wirksamkeitstag im Wortlaut (20010381, 382, 383, 386, 390: 7 Maßnahmen), 2 Verfahrensverordnungen (kein Ausgabetag, keine Stelle, kein Eingang) |
| Tag der Ausgabe gelesen | 242 (alle BGBl; aus BGBl authentisch ab 2004, sonst aus dem PDF des Stücks, `BgblPdf`) |
| Datum der Verordnung im Titel | 57 (bis 1996; ab 1997 trägt der Titel keines) |
| Fassung der NO im Eingang genannt | 82 |
| Ordnungszahl im Kurztitel (‚einer vierten Notarstelle‘) | bei 46 Errichtungen einer Stelle zugeordnet (alle zuordenbar, keine offene Meldung) |

Die Zahl der Stellen steht bei jeder der 255 Maßnahmen (Zahlwort, ‚je eine‘, ‚zwei Notarstellen mit dem Amtssitz …‘); ein Wert fehlt nirgends.

## Sätze (`NotarstellenPruefung.lean`, alle mit `decide +kernel`)

Jeder Satz ist dreiwertig (`ja`, `nein`, `offen`) und zählt die Instanzen je Ausgang. Nach `ja/nein/offen` in Klammern.

| Satz | Inhalt (Ergebnis) |
|---|---|
| `bestand_zaehlt` | 244 Verordnungen, alle gelesen, 255 Maßnahmen, Verteilung nach Art |
| `inkraft_stimmt` (242/0/2) | Inkrafttreten = Folgetag der Ausgabe (§ 11 Abs 1 BGBlG 2004, für ältere Jahrgänge als Annahme) oder der Tag, den der Wortlaut nennt; die 2 JMVBl-Verordnungen `offen` |
| `inkraft_nach_kundmachung` (242/0/2) | Inkrafttreten nach der Ausgabe des Stücks |
| `verordnet_vor_ausgabe` (57/0/187) | Datum der Verordnung (Titel) nicht nach der Ausgabe; ab 1997 kein Datum im Titel |
| `inkraft_text_nur_276_1963` | nur BGBl. Nr. 276/1963 nennt einen eigenen Tag (1. 7. 1964), das RIS führt ihn |
| `wirksam_nach_inkraft` (236/0/8) | Maßnahmen wirken nicht vor dem Inkrafttreten; 8 `offen` (2 Verfahren, 5 ohne Tag, 1 Rückwirkung) |
| `rueckwirkung_genau_eine` | genau eine Rückwirkung: 20001615 |
| `massnahmen_ohne_tag` | 7 Maßnahmen in 5 Verordnungen ohne Wirksamkeitstag |
| `ermaechtigung_9` (242/0/2), `fassung_nicht_juenger` (82/0/162) | Eingang nennt § 9 NO; genannte Fassung nicht jünger als die Verordnung (Jahr) |
| `titel_art_stimmt` (243/0/1), `titel_nennt_orte` (241/0/3) | Kurztitel gegen Wortlaut: Art und Orte |
| `sprengel_bedarf_wien`, `sprengel_nie_negativ` | Stellenzahl je Sprengel nach Fortschreibung nie negativ: 15 von 16 Sprengeln `ja`, ‚Landesgericht für Zivilrechtssachen Wien‘ `offen` (setzt einen Anfangsbestand von mindestens 3 Stellen voraus); mit 3 `ja`, mit 2 `nein` |
| `stelle_vorhanden` (4/0/10) | Verlegen/Auflassen setzt eine Stelle am alten Ort voraus: 4 durch eine frühere Errichtung der Gruppe gedeckt, 10 `offen` (Anfangsbestand unbekannt), keine `nein`; unabhängig von der Lesart |
| `ordnung_lesart` | **ausdrückliche Lesart** ‚Ordnungszahl im Kurztitel = Zahl der Stellen am Amtssitz nach der Errichtung‘: 46 `ja`, 0 `nein`, 184 `offen`; ohne Lesart alle 230 `offen` |
| `doppelte_sichtbar` | genau ein Schlüssel (Art, Sprengel, Amtssitz, alter Ort, Tag) kommt zweimal vor (Döbling, siehe unten); mit Ordnungszahl keine Doppelten; Fundstelle, Gesetzesnummer, NOR je Verordnung einmalig |
| `sprengel_ohne_liste_offen`, `alle_haben_sprengel` | Sprengel ist Gerichtsbezirk: ohne Liste alle 244 `offen`; alle 255 Maßnahmen haben einen Sprengel |

Gegenproben: `kundmachung_gegenproben`, `wirkung_gegenproben` (Grenztage 12./13. 5., Jahreswechsel, Schalttag 28./29. 2. 1992), `titel_gegenproben`, `fortschreibung_gegenproben`,
`sprengel_gegenproben`, `sprengel_liste_gegenproben`, `doppelte_gegenproben`: jede Prüfung erreicht `ja`, `nein` und `offen`, wo es sinnvoll ist (die Wirksamkeit nie `nein`, siehe Rückwirkung).
Mutanten der Daten (`kundmachung_mutanten`, `wirkung_mutanten`, `titel_mutanten`, `sprengel_mutanten`, `stelle_ordnung_mutanten`, `doppelte_mutanten`, `liste_mutanten`): 2 bis 6 von Hand veränderte Kopien der echten Daten je Satz, jeder Satz schlägt an.
Bei einer ersten Fassung des Mutantensatzes ergab sich: Ein Mutant, der alle Ordnungszahlen um 1 verschiebt, bleibt für `ordnung_lesart` unbemerkt (die Differenzen stimmen weiter); er wurde durch ‚Ordnungszahl 2 wird 7‘ ersetzt.

## Lücken, Doppel, Verletzungen

* **Keine Verletzung** (`nein`) in einem Satz über die ganze Liste. Daher **kein Kandidat für `site/fehler/`** (nicht angelegt).
* **Rückwirkung (offen, kein Fehler):** BGBl. II Nr. 374/2001 (Auflassung der Notarstelle Geras, Gesetzesnummer 20001615): ‚mit Ablauf des 16. Oktober 2001‘ (wirksam ab 17. 10.), ausgegeben am 23. 10. 2001, in Kraft am 24. 10. 2001. § 9 NO
  sagt nichts zur Rückwirkung; das Modell lässt es offen (Wortlaut: nie `nein`).
* **Doppel (sichtbar):** BGBl. Nr. 103/1991 (‚dritte Notarstelle in Wien-Döbling‘, 10003002) und BGBl. Nr. 568/1991 (‚vierte‘, 10003016) errichten beide ‚mit Wirksamkeit vom 1. Februar 1992‘ eine weitere Stelle in Wien-Döbling. Zwei Verordnungen mit verschiedener
  Ordnungszahl, also kein Doppel derselben Maßnahme; ob zwei Stellen an einem Tag so gewollt waren, ist eine Frage an die Quelle, nicht an das Modell.
* **Sieben Maßnahmen ohne Wirksamkeitstag** (5 Verordnungen von 1947 bis 1963, siehe oben): `offen`.
* **Anfangsbestand im Sprengel Wien:** Die Auflassungen von 1960 bis 1978 (Wien-Innere Stadt, Landstraße, Hietzing) setzen vor der ersten Verordnung der Gruppe mindestens 3 Stellen im Sprengel des Landesgerichts für Zivilrechtssachen Wien voraus; das Modell kennt den Anfangsbestand nicht.
* **RIS-Schreibfehler, die das Modell erkennt und angleicht** (nicht berichtigt, nur gelesen): ‚Notariatsverordnung‘ statt ‚Notariatsordnung‘ im Eingang von 20002193 (BGBl. Nr. 310/1967); ‚Zivilrechtsachen‘ statt ‚Zivilrechtssachen‘ in BGBl. Nr. 214/1959;
  ‚Wien – Innere Stadt‘ und ‚Wien-Innere Stadt‘; ‚Wr. Neustadt‘ gegen ‚Wiener Neustadt‘ und ‚Sankt Pölten‘ gegen ‚St. Pölten‘.
* **Kurztitel ohne Art:** BGBl. Nr. 81/1959 (20010384, ‚Notarstellen im Sprengel des Landesgerichtes für Zivilrechtssachen Wien‘) nennt im Kurztitel keine Art; im Wortlaut zwei Verlegungen und eine Auflassung. `offen`.
* **Titel gegen Wortlaut:** BGBl. II Nr. 55/2007 nennt im Kurztitel nur ‚Graz‘, der Wortlaut die Amtssitze Gratkorn, Kalsdorf bei Graz und Unterpremstätten im Sprengel Graz; das ist nur nach einer Lesart gedeckt (`ortImTitel`, im Docstring ausgewiesen).
* **Kreisgericht und Landesgericht:** Bis 1993 heißt der Sprengel teils ‚Kreisgericht X‘ (RIS-Anmerkung: ‚Kreisgericht jetzt Landesgericht, vgl. Art. XI § 3, BGBl. Nr. 91/1993‘); `sprengelSchluessel` führt beide auf ‚Landesgericht X‘ zurück (16 Sprengel).
* **Namen der Amtsinhaber** stehen in einzelnen RIS-Texten in Klammern; sie sind **nicht übernommen** (AGENTS.md 4.12), auch nicht in den Tests.

## Annahmen und Grenzen (bitte beachten)

* **Sprengel ist Gerichtsbezirk:** Die Verordnungen nennen den Sprengel eines Landesgerichts (bis 1993 Kreisgericht), nicht eines Bezirksgerichts. Eine Liste der Gerichte liegt im Projekt nicht vor; das Ergebnis ist ohne Liste `offen` (alle 244).
  § 9 NO spricht vom ‚Gerichtsbezirk‘ in der Begründung des Bedarfs, die Verordnung selbst nennt den Landesgerichtssprengel: ob ein Landesgerichtssprengel ein ‚Gerichtsbezirk‘ im Sinne des § 9 ist, ist nicht entschieden.
* **Reihenfolge:** Fortschreibungen laufen in der Reihenfolge der Liste (Inkrafttreten, Gesetzesnummer), nicht nach dem Tag der Wirksamkeit. Bei Maßnahmen mit gleichem Inkrafttreten entscheidet die Gesetzesnummer; ob eine andere Reihenfolge andere Ergebnisse liefert, ist nicht geprüft.
* **Verlegung:** Die Stellenzahl des Sprengels ändert sich durch eine Verlegung nicht (die Verordnung nennt einen Sprengel; ob Alt- und Neuort darin liegen, steht nicht im Text). Am Amtssitz sinkt der Stand am alten Ort und steigt am neuen.
* **Lesart Ordnungszahl:** ausdrücklich, ohne Voreinstellung (`Lesart.ordnungIstStellenzahl` oder `Lesart.ohne`).
* **Wortlaut vor 1999:** § 9 NO in früheren Fassungen ist im RIS nicht abrufbar; die wörtlichen Zitate gelten für die Fassung seit 1. 6. 1999.
* Nicht modelliert: ob eine Maßnahme ‚erforderlich‘ war (§ 9 Abs 1), das Gutachten der Notariatskammer (§ 9 Abs 2), Ausschreibung und Besetzung (§§ 10, 11 NO), wer eine Stelle innehat.

## Prüfungen (einzeln, laut Auftrag)

| Prüfung | Ergebnis |
|---|---|
| `lake env lean` auf `Notarstellen`, `NotarstellenDaten`, `NotarstellenPruefung` (über `tools/begrenzt.sh`) | ohne Meldung; **0,5 s, 1,2 s, 25,8 s** (1,7 GB Höchstspeicher); die Zeit geht fast ganz in Vergleiche von Zeichenketten im Kernel; erste Fassung 88 s und 6,5 GB, danach Ordnung nach Zahl vor dem Vergleich (`mehrfach`) und Mutanten auf sieben Sätze verteilt |
| `python3 tools/zitate.py` (zwei Dateien) | OK |
| `python3 tools/hinweise.py` (drei Dateien) | 0 Fehler, 0 Hinweise |
| `python3 verify/test_gruppen_formal.py` | 70 Tests OK |
| `python3 tools/gruppen_formal.py --pruefen` | alle fünf Gruppen stimmen überein (Exit 0) |
| `python3 tools/module_erzeugen.py` und `--pruefen` | OK (2661 Module; `AustrianLawLean.lean`, `site/module.md` neu erzeugt) |
| `bash verify/check_sources.sh` | OK |
| `python3 verify/hash_gate.py` | Exit 0; keine neue Norm ohne Hash, der Bestand ist nicht angehoben |
| verbotene Zeichen (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`) in den drei Dateien | keine |

Nicht gelaufen: volles Gate, `--schnell`, Vollbau, `tools/mutiere.py` (Mutanten stehen als Sätze und Gegenproben). Ein Gate steht beim Hauptagenten aus.

## Entscheidungen für den Hauptagenten

1. **CI / Zwischenspeicher:** `--pruefen` liest offline aus `.ris-cache/gruppen/`: 244 Normfassungen, `bgbl-pdf_II_*` (73), `bgbl-alt_*` (die 84 alten Stücke und Nachbarstücke), `bgbl-auth_II_*` (BGBl authentisch). Fehlen sie, endet die Prüfung mit Exit 2 (wie bei den
   Scheidemünzen); zum Holen `python3 tools/gruppen_formal.py --gruppe notare --holen` (1 Abruf pro Sekunde, `pdftotext` nötig).
2. **Stand/Hash:** nur `dateien` ergänzt (§ 9 NO, § 11 BGBlG); kein `historisch`, kein Anheben des Bestands.
3. **Ordnungszahl-Lesart:** soll die Webseite sie zeigen (‚vierte Stelle in Döbling = vier Stellen am Amtssitz‘), dann als ausdrückliche Lesart (46 von 230 prüfbar), nie als Befund.
4. **Fehlerkandidaten für `site/fehler/`:** keine. Die RIS-Tippfehler (‚Notariatsverordnung‘, ‚Zivilrechtsachen‘) sind keine Rechtsfehler; auf Haralds Wunsch könnten sie an offenesrecht.at gemeldet werden (Sammelliste, siehe Memory).
5. **Webseite und Karte nicht angefasst.** Für eine Gruppenseite mit der Karte `notare` genügen je Instanz (Auszug aus `NotarstellenDaten.lean`): Art, Ort(e) (Amtssitz, bei Verlegung alter und neuer Ort, mit Nummer der Stelle), Sprengel (Landesgericht, Schlüssel `sprengelSchluessel`),
   Zahl der Stellen, Ordnungszahl, Tag der Wirksamkeit (`ab` oder ‚mit Ablauf des‘), Fundstelle (BGBl-Teil, Nummer, Jahr), Gesetzesnummer und NOR (Link ins RIS), Tag der Ausgabe, Inkrafttreten, sowie das Ergebnis je Satz (Ampel). Die Seite kann nach Sprengel (16) gruppieren
   und die Karte nach Orten färben; Stellenzahl je Sprengel ist eine Fortschreibung mit unbekanntem Anfangsbestand (Untergrenze), nicht ‚die Zahl der Stellen heute‘.
6. **Mutationsprüfung:** `tools/mutiere.py` ist nicht gelaufen (≤ 2 Jobs möglich, auf Anweisung).
7. **Liste der Gerichte:** Soll ‚Sprengel ist Gerichtsbezirk‘ mehr als `offen` liefern, braucht es eine Liste der Gerichte mit Sprengeln (nicht im Projekt); alternativ den Satz auf die 16 Landesgerichte festlegen (dann eine ausdrückliche Annahme).
