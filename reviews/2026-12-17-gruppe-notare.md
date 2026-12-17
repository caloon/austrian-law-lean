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
davor als Annahme übernommen und gegen das RIS geprüft. Die in der Gruppenbeschreibung der Webseite genannte Art ‚Notarstellen eines Sprengels festlegen‘ kommt in keiner Verordnung vor (kein Konstruktor); § 9 Abs 1 NO in der Fassung seit 1. 6. 1999 sieht nur Errichten, Verlegen und Auflassen vor.
Die Grenze liegt im Mai/Juni 1999: 105 BGBl-Verordnungen davor (die letzte BGBl. II Nr. 154/1999, in Kraft am 15. 5. 1999), 137 danach (die erste BGBl. II Nr. 190/1999, am 25. 6. 1999); für die 105 ist der damalige Wortlaut von § 9 NO unbekannt, für die 2 Verfahrensverordnungen gibt es keine Ermächtigung aus § 9.

## Aufbau

* `AustrianLawLean/Gruppen/Notarstellen.lean`: Schema (`Verordnung`, `Massnahme`, `Art`, `Wirkung`, `Organ`, `Grundlage`) und Prüffunktionen. Die Wirksamkeit ‚mit Ablauf des d‘ rechnet
  der Kalender (`Datum.folgetag`), nicht von Hand. Die Lesart der Ordnungszahl ist ein Parameter (`Lesart`), ohne Voreinstellung.
* `AustrianLawLean/Gruppen/NotarstellenDaten.lean`: 244 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe notare` (nicht von Hand).
* `AustrianLawLean/Gruppen/NotarstellenPruefung.lean`: 36 Theoreme mit `decide +kernel`: 21 Sätze über die ganze Liste, 7 Gegenproben, 8 Mutantensätze.
* `tools/gruppen_formal.py`: um die Gruppe erweitert (+ ca. 520 Zeilen: `no_*`-Funktionen, `notar`, `notarstellen_lean`, `Quelle.bgbl_stueck`), `--pruefen` deckt sie ab.
* `verify/test_gruppen_formal.py`: 21 neue Tests mit echten Wortlauten (Namen der Amtsinhaber durch ‚N. N.‘ ersetzt), insgesamt 78.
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
| im RIS geändert (`Aenderung` im Kopf) | 2 (JMVBl. Nr. 36/1887, BGBl. II Nr. 20/2015): die Daten stammen aus der geänderten Fassung, Ergebnis `offen` (`fassung_unveraendert`) |

Die Zahl der Stellen steht bei jeder der 255 Maßnahmen: bei den 239 Errichtungen aus dem Zahlwort des Textes (‚je eine‘, ‚zwei Notarstellen mit dem Amtssitz …‘), bei den 10 Verlegungen und 6 Auflassungen als 1 aus der Einzahl des Musters (‚der Notarstelle …‘; der Text nennt keine Zahl); ein Wert fehlt nirgends.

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
| `ermaechtigung_9` (242/0/2), `fassung_nicht_juenger` (82/0/162) | Eingang nennt § 9 NO (für die 105 Verordnungen vor dem 1. 6. 1999 nur die Nennung, nicht der Inhalt der damaligen Fassung); genannte Fassung nicht jünger als die Verordnung (Jahr) |
| `grenze_juni_1999` | 105 BGBl-Verordnungen treten vor dem 1. 6. 1999 in Kraft (die letzte BGBl. II Nr. 154/1999), 137 danach (die erste BGBl. II Nr. 190/1999) |
| `fassung_unveraendert` (242/0/2) | das RIS führt bei 242 keine Änderung; bei JMVBl. Nr. 36/1887 und BGBl. II Nr. 20/2015 schon (Daten aus der geänderten Fassung, `offen`) |
| `titel_art_stimmt` (243/0/1), `titel_nennt_orte` (241/0/3) | Kurztitel gegen Wortlaut: Art und Orte |
| `sprengel_bedarf`, `sprengel_nie_negativ` | Stellenzahl je Sprengel nach Fortschreibung nie negativ, in zwei Fällen gerechnet (jede Verlegung bleibt im Sprengel / verlässt ihn): 13 von 16 Sprengeln `ja`, 3 `offen` (Anfangsbestand nötig: Wien 3 bis 5, Korneuburg 0 bis 1, Leoben 0 bis 2); mit Wien 5, Korneuburg 1, Leoben 2 alle `ja`, mit Wien 3 bleibt Wien `offen`, mit Wien 2 `nein`; Gegenbeispiel zu „Verlegungen bleiben im Sprengel“: BGBl. Nr. 81/1959, Wien-Innere Stadt nach Mödling |
| `stelle_vorhanden` (4/0/10) | Verlegen/Auflassen setzt eine Stelle am alten Ort voraus: 4 durch eine frühere Errichtung der Gruppe gedeckt, 10 `offen` (Anfangsbestand unbekannt), keine `nein`; unabhängig von der Lesart |
| `ordnung_lesart` | **ausdrückliche Lesart** ‚Ordnungszahl im Kurztitel = Zahl der Stellen am Amtssitz nach der Errichtung‘: 46 `ja`, 0 `nein`, 184 `offen` (je Verordnung mit Errichtung, 230); ohne Lesart alle 230 `offen` |
| `doppelte_sichtbar` | genau ein Schlüssel (Art, Sprengel, Amtssitz, alter Ort, erster Tag der Wirksamkeit, ‚ab‘ und ‚mit Ablauf des Vortags‘ gleich) kommt zweimal vor (Döbling, siehe unten); mit Ordnungszahl keine Doppelten; Fundstelle, Gesetzesnummer, NOR je Verordnung einmalig |
| `sprengel_gegen_liste`, `alle_haben_sprengel` | Sprengel ist Gerichtsbezirk: ohne Liste alle 244 `offen`, mit der Liste der 16 Sprengel der Daten 242 `ja` (nur der Weg zu `ja`); alle 255 Maßnahmen haben einen Sprengel |

Gegenproben: `kundmachung_gegenproben`, `wirkung_gegenproben` (Grenztage 12./13. 5., Jahreswechsel, Schalttag 28./29. 2. 1992), `titel_gegenproben`, `fortschreibung_gegenproben`,
`sprengel_gegenproben`, `sprengel_liste_gegenproben`, `doppelte_gegenproben`: jede Prüfung erreicht `ja`, `nein` und `offen`, wo es sinnvoll ist (die Wirksamkeit nie `nein`, siehe Rückwirkung).
Mutanten der Daten (`kundmachung_mutanten`, `wirkung_mutanten`, `titel_mutanten`, `sprengel_mutanten`, `stelle_ordnung_mutanten`, `doppelte_mutanten`, `doppelte_grob_mutanten`, `liste_mutanten`): mindestens 2 von Hand veränderte Kopien der echten Daten je Satz (nach dem Review auch für `fassung_nicht_juenger`, `titel_nennt_orte`, `verordnet_vor_ausgabe`, `rueckwirkung_genau_eine`, `massnahmen_ohne_tag`, `sprengel_nie_negativ`, `alle_haben_sprengel`, `inkraft_text_nur_276_1963` und den groben Schlüssel von `doppelte_sichtbar`), jeder Satz schlägt an. Ausnahme: der Teil ‚ohne Liste alle `offen`‘ von `sprengel_gegen_liste` ist eine Konstante, die an keinen Daten hängt (Datenmutanten betreffen den Teil mit Liste).
Bei einer ersten Fassung des Mutantensatzes ergab sich: Ein Mutant, der alle Ordnungszahlen um 1 verschiebt, bleibt für `ordnung_lesart` unbemerkt (die Differenzen stimmen weiter); er wurde durch ‚Ordnungszahl 2 wird 7‘ ersetzt.

## Lücken, Doppel, Verletzungen

* **Keine Verletzung** (`nein`) in einem Satz über die ganze Liste. Daher **kein Kandidat für `site/fehler/`** (nicht angelegt).
* **Rückwirkung (offen, kein Fehler):** BGBl. II Nr. 374/2001 (Auflassung der Notarstelle Geras, Gesetzesnummer 20001615): ‚mit Ablauf des 16. Oktober 2001‘ (wirksam ab 17. 10.), ausgegeben am 23. 10. 2001, in Kraft am 24. 10. 2001. § 9 NO
  sagt nichts zur Rückwirkung; das Modell lässt es offen (Wortlaut: nie `nein`).
* **Geänderte Verordnungen (Fassungsfall, `offen`):** BGBl. II Nr. 20/2015 (Gesetzesnummer 20009088, Braunau; Ausgabe 10. 2. 2015, Inkrafttreten 11. 2. 2015) ist durch BGBl. II Nr. 39/2015 geändert (ausgegeben 27. 2. 2015, Inkrafttreten 28. 2. 2015): Die Stammfassung nannte den Amtssitz ‚Braunau Schärding‘, die Änderung berichtigt auf ‚Braunau‘. Die Daten haben Ausgabe und Inkrafttreten der Stammfassung, Ort und Wortlaut der geänderten Fassung. Ebenso JMVBl. Nr. 36/1887 (geändert durch StGBl. Nr. 95/1919; nur Verfahren, keine Maßnahme). Der Erzeuger meldet beide in `offen`; `fassung_unveraendert` ist dort `offen`.
* **Doppel (sichtbar):** BGBl. Nr. 103/1991 (‚dritte Notarstelle in Wien-Döbling‘, 10003002) und BGBl. Nr. 568/1991 (‚vierte‘, 10003016) errichten beide ‚mit Wirksamkeit vom 1. Februar 1992‘ eine weitere Stelle in Wien-Döbling. Zwei Verordnungen mit verschiedener
  Ordnungszahl, also kein Doppel derselben Maßnahme; ob zwei Stellen an einem Tag so gewollt waren, ist eine Frage an die Quelle, nicht an das Modell.
* **Sieben Maßnahmen ohne Wirksamkeitstag** (5 Verordnungen von 1947 bis 1963, siehe oben): `offen`.
* **Anfangsbestand in drei Sprengeln:** Die Auflassungen von 1960 bis 1978 (Wien-Innere Stadt, Landstraße, Hietzing) setzen vor der ersten Verordnung der Gruppe im Sprengel des Landesgerichts für Zivilrechtssachen Wien mindestens 3 Stellen voraus, nach der Spanne der Verlegungen bis zu 5 (Verlegung nach Mödling, also aus dem Sprengel hinaus: Gegenbeispiel zur Annahme ‚Verlegungen bleiben im Sprengel‘, deshalb nicht 3 allein); in Korneuburg 0 bis 1, in Leoben 0 bis 2 (Verlegungen, deren Neuort im Text nicht als im Sprengel liegend belegt ist). Das Modell kennt die Anfangsbestände nicht.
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
* **Verlegung:** Die Verordnung nennt einen Sprengel; ob der neue Ort darin liegt, steht nicht im Text (BGBl. Nr. 81/1959: Mödling, Niederösterreich, im Sprengel Wien). Je Sprengel werden deshalb zwei Fälle gerechnet (Verlegung bleibt im Sprengel / verlässt ihn); `ja` gilt nur, wenn schon der zweite Fall nie negativ wird, `nein` nur, wenn schon der erste zu wenig hat. Angenommen sind: Die Stelle am alten Ort liegt im genannten Sprengel, und keine Stelle wird von außen in ihn verlegt. Am Amtssitz sinkt der Stand am alten Ort und steigt am neuen.
* **Nicht gelesene Verordnungen:** Heute gibt es keine. Käme eine, wären ihre Ergebnisse `offen`, und der Stand der Amtssitze und der Sprengel danach wäre unbekannt (alle späteren Ergebnisse `offen`), statt dass sie still nichts ändert.
* **Lesart Ordnungszahl:** ausdrücklich, ohne Voreinstellung (`Lesart.ordnungIstStellenzahl` oder `Lesart.ohne`).
* **Wortlaut vor 1999:** § 9 NO in früheren Fassungen ist im RIS nicht abrufbar; die wörtlichen Zitate gelten für die Fassung seit 1. 6. 1999, nicht für die 105 BGBl-Verordnungen davor (`ermaechtigung_9` ist dort nur ‚der Eingang nennt § 9‘, siehe `grenze_juni_1999`).
* **§ 11 BGBlG 2004 und Vorgängernorm:** Abs 2 (im Fall des § 7 Abs 3: Ablauf des Tages der Herausgabe und Versendung) ist im Kopf von `Notarstellen.lean` wörtlich zitiert; ob eine Verordnung darunter fällt, ist nicht geprüft (§ 7 Abs 3 nicht gelesen). Für 1985 bis 1996 steht § 4 Abs 1 BGBlG 1985 (Gesetzesnummer 10000816, im RIS gelesen, nicht in `stand/` aufgenommen, nicht zitiert) mit demselben Inhalt; für 1885 bis 1984 und 1997 bis 2003 wurde keine Vorgängernorm gesucht, dort bleibt es bei der Annahme.
* Nicht modelliert: ob eine Maßnahme ‚erforderlich‘ war (§ 9 Abs 1), das Gutachten der Notariatskammer (§ 9 Abs 2), Ausschreibung und Besetzung (§§ 10, 11 NO), wer eine Stelle innehat.

## Prüfungen (einzeln, laut Auftrag)

| Prüfung | Ergebnis |
|---|---|
| `lake env lean` auf `Notarstellen`, `NotarstellenDaten`, `NotarstellenPruefung` (über `tools/begrenzt.sh`) | ohne Meldung; **0,9 s, 1,3 s, 28,9 s** nach dem Review (zuvor 0,5 s, 1,2 s, 25,8 s, 1,7 GB Höchstspeicher); die Zeit geht fast ganz in Vergleiche von Zeichenketten im Kernel; erste Fassung 88 s und 6,5 GB, danach Ordnung nach Zahl vor dem Vergleich (`mehrfach`) und Mutanten auf sieben Sätze verteilt |
| `python3 tools/zitate.py` (zwei Dateien) | OK |
| `python3 tools/hinweise.py` (drei Dateien) | 0 Fehler, 0 Hinweise |
| `python3 verify/test_gruppen_formal.py` | 78 Tests OK (nach dem Review; zuvor 70) |
| `python3 tools/gruppen_formal.py --pruefen` | alle fünf Gruppen stimmen überein (Exit 0) |
| `python3 tools/module_erzeugen.py` und `--pruefen` | OK (2661 Module; `AustrianLawLean.lean`, `site/module.md` neu erzeugt) |
| `bash verify/check_sources.sh` | OK |
| `python3 verify/hash_gate.py` | Exit 0; keine neue Norm ohne Hash, der Bestand ist nicht angehoben |
| verbotene Zeichen (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`) in den drei Dateien | keine |

Nicht gelaufen: volles Gate, `--schnell`, Vollbau, `tools/mutiere.py` (Mutanten stehen als Sätze und Gegenproben). Ein Gate steht beim Hauptagenten aus.

## Entscheidungen für den Hauptagenten

1. **CI / Zwischenspeicher:** `--pruefen` liest offline aus `.ris-cache/gruppen/`: 244 Normfassungen, `bgbl-pdf_II_*` (73), `bgbl-alt_*` (die 84 alten Stücke und Nachbarstücke), `bgbl-auth_II_*` (BGBl authentisch). Fehlen sie (auch nur das eigene Stück `bgbl-alt_*`), endet die Prüfung mit Exit 2 (wie bei den
   Scheidemünzen; nach dem Review auch bei teilweisem Zwischenspeicher, vorher Exit 1 „weicht ab“); zum Holen `python3 tools/gruppen_formal.py --gruppe notare --holen` (1 Abruf pro Sekunde, `pdftotext` nötig).
2. **Stand/Hash:** nur `dateien` ergänzt (§ 9 NO, § 11 BGBlG); kein `historisch`, kein Anheben des Bestands.
3. **Ordnungszahl-Lesart:** soll die Webseite sie zeigen (‚vierte Stelle in Döbling = vier Stellen am Amtssitz‘), dann als ausdrückliche Lesart (46 von 230 prüfbar), nie als Befund.
4. **Fehlerkandidaten für `site/fehler/`:** keine. Die RIS-Tippfehler (‚Notariatsverordnung‘, ‚Zivilrechtsachen‘) sind keine Rechtsfehler; auf Haralds Wunsch könnten sie an offenesrecht.at gemeldet werden (Sammelliste, siehe Memory).
5. **Webseite und Karte nicht angefasst.** Für eine Gruppenseite mit der Karte `notare` genügen je Instanz (Auszug aus `NotarstellenDaten.lean`): Art, Ort(e) (Amtssitz, bei Verlegung alter und neuer Ort, mit Nummer der Stelle), Sprengel (Landesgericht, Schlüssel `sprengelSchluessel`),
   Zahl der Stellen, Ordnungszahl, Tag der Wirksamkeit (`ab` oder ‚mit Ablauf des‘), Fundstelle (BGBl-Teil, Nummer, Jahr), Gesetzesnummer und NOR (Link ins RIS), Tag der Ausgabe, Inkrafttreten, sowie das Ergebnis je Satz (Ampel). Die Seite kann nach Sprengel (16) gruppieren
   und die Karte nach Orten färben; Stellenzahl je Sprengel ist eine Fortschreibung mit unbekanntem Anfangsbestand (Untergrenze), nicht ‚die Zahl der Stellen heute‘.
6. **Mutationsprüfung:** `tools/mutiere.py` ist nicht gelaufen (≤ 2 Jobs möglich, auf Anweisung).
7. **Liste der Gerichte:** Soll ‚Sprengel ist Gerichtsbezirk‘ mehr als `offen` liefern, braucht es eine Liste der Gerichte mit Sprengeln (nicht im Projekt); alternativ den Satz auf die 16 Landesgerichte festlegen (dann eine ausdrückliche Annahme).
8. **Offene Frage (Rückwirkung, nur Notiz, nicht an Harald):** BGBl. II Nr. 374/2001 (Auflassung der Notarstelle Geras, Gesetzesnummer 20001615) wirkt mit Ablauf des 16. 10. 2001 sieben Tage vor ihrem Inkrafttreten (24. 10. 2001) zurück. Ob eine Verordnung nach § 9 NO oder allgemein
   zurückwirken darf, ist eine Rechtsfrage, die der Bericht nicht entscheidet; das Modell sagt `offen` (nie `nein`). Kandidat für `site/fehler/` erst nach Prüfung der Rückwirkungsregeln; bleibt `offen`.

## Review (17. 12. 2026)

Review `/tmp/claude-1000/review-gruppe-notare.md` (1 muss, 6 sollte, 9 kann), abgearbeitet in einem Folge-Commit. Es sind kein Gate und kein Vollbau gelaufen; die Prüfungen standen einzeln (siehe unten). Die Daten selbst waren ohne Fehler (alle 244 Instanzen gegen den Zwischenspeicher, 26 von Hand gegen den RIS-Wortlaut); die Änderungen betreffen Modellannahmen, einen Link-Check, einen Exit-Code, eine Fassungsfrage und Mutanten.

| Nr. | Schwere | Befund | gelöst |
|---|---|---|---|
| 1 | muss | `sprengel_bedarf` in Code-Schrift ohne Deklaration (Link-Check der Webseite bricht ab) | gelöst: Das Theorem heißt jetzt `sprengel_bedarf` (Inhalt geändert, siehe 2), alle Namen in Code-Schrift in den drei Dateien gegen die Deklarationen der Bibliothek geprüft (eindeutig oder vom eigenen Modul entschieden; das Feld `summeV` hieß wie eine Funktion in `FlexKapGG`, ist jetzt `summeAus`/`mindAus`); der Bau der Webseite selbst ist nicht gelaufen |
| 2 | sollte | Verlegung ändert die Stellenzahl des Sprengels nicht: BGBl. Nr. 81/1959 verlegt nach Mödling (aus dem Sprengel hinaus), Anfangsbestand 3 war unter der unbelegten Annahme berechnet | gelöst (weder (a) noch (b) allein, sondern beides in einem): `sprengelDelta` liefert ein Paar (günstigster, ungünstigster Fall); eine Verlegung ist `0` oder `-1`. `SprengelLauf` rechnet beide Fälle (`mind`/`mindAus`), `sprengelBedarf` nennt (mindestens, höchstens): Wien 3 bis 5, Korneuburg 0 bis 1, Leoben 0 bis 2. `sprengelNieNegativ`: `ja` nur, wenn schon der ungünstigste Fall nie negativ wird, `nein` nur, wenn schon der günstigste zu wenig hat, sonst `offen`. Das Mödling-Gegenbeispiel steht als Satz in `sprengel_bedarf`; Docstrings, Kopf, Bericht (Lücken, Annahmen, Sätze) angepasst; 13 von 16 `ja`, 3 `offen` (vorher 15/1) |
| 3 | sollte | `--pruefen` endet bei teilweisem Zwischenspeicher mit Exit 1 statt 2 | gelöst: In `no_ausgabe_des_stuecks` kommt `NichtImSpeicher` für das eigene Stück heraus (Nachbarstücke wie bisher „nicht gefunden“; `ValueError` für ein nicht abrufbares PDF). Tests: eigenes Stück fehlt → `NichtImSpeicher`; Nachbar fehlt → Tag trotzdem gefunden / `None`; PDF nicht abrufbar → `None`; `main(["--pruefen", "--gruppe", "notare"])` ohne Zwischenspeicher und mit teilweisem → Exit 2 |
| 4 | sollte | Zwei Verordnungen sind im RIS geändert, die Daten mischen Fassungen (BGBl. II Nr. 20/2015) | gelöst: Neues Feld `geaendertDurch` (Kopf § 0 `Aenderung`), `doc_felder` liefert `aenderung`, der Erzeuger meldet beide in `offen`; neue Prüfung `fassungUnveraendert` und Satz `fassung_unveraendert` (242 `ja`, 2 `offen`, mit den beiden Gesetzesnummern) mit 2 Mutanten und einer Gegenprobe; Bericht „Lücken“ führt beide, mit ‚Braunau Schärding‘ als Fassungsfall |
| 5 | sollte | zu wenige Mutanten je Satz, grober Doppelter-Schlüssel ohne Mutant | gelöst: je ein zweiter Mutant für `fassung_nicht_juenger` (Verordnung im Jahr 1800), `titel_nennt_orte` (`titelOrte := some []`), `verordnet_vor_ausgabe` (Jahr 2100), `rueckwirkung_genau_eine` (`nachAblauf` des Inkrafttretens bei allen), `massnahmen_ohne_tag` (nur bei Errichtungen), `sprengel_nie_negativ` (Zahl 10 bei Auflassungen → `nein`), `alle_haben_sprengel` (nur bei Verlegungen), `inkraft_text_nur_276_1963` (2 Mutanten); für den groben Schlüssel in `doppelte_grob_mutanten` (3 Maßnahmen doppelt, alle Orte entfernt) mit dem Nachweis, dass ‚ab‘ statt ‚nachAblauf‘ ihn nicht ändert; `liste_mutanten` Nr. 2 ersetzt: Der Satz `sprengel_gegen_liste` hat jetzt den Teil mit der Liste der 16 Sprengel (242 `ja`, 2 `offen`), die Mutanten (fremder Sprengel, fehlender Sprengel, fehlender Sprengel in der Liste) schlagen an. Der Teil ‚ohne Liste alle `offen`‘ bleibt konstant (kein Datenmutant möglich, siehe Mutantenabschnitt) |
| 6 | sollte | Doppel-Schlüssel nach `Wirkung` statt nach dem Tag | gelöst: `schluessel` und `schluesselGenau` bilden `m.wirkung.map Wirkung.tag` (Datum allein), `wirkungNr` ist `notarTagNr`; neue Gegenproben: ‚ab 1. 6.‘ gegen ‚mit Ablauf des 31. 5.‘ ist ein Doppel (grob und genau), ‚ab 1. 6.‘ gegen ‚mit Ablauf des 1. 6.‘ nicht; Kommentar korrigiert. Das Ergebnis über die echten Daten bleibt: ein Doppel (Döbling) |
| 7 | sollte | Aussage über § 9 NO vor dem 1. 6. 1999 zu stark/grob | gelöst: Docstring von `ermaechtigungParagraph9` und `ermaechtigung_9` auf „der Eingang nennt § 9“ für die 105 Verordnungen vor dem 1. 6. 1999 begrenzt; Kopf nennt die Grenze (BGBl. II Nr. 154/1999, in Kraft am 15. 5. 1999 / BGBl. II Nr. 190/1999, am 25. 6. 1999; 105/137, die 2 Verfahrensverordnungen ohne Ermächtigung); neuer Satz `grenze_juni_1999` mit 3 Mutanten |
| 8 | kann | zwei ungenaue Sätze im Bericht | gelöst: Zahl der Stellen (Singularform bei Verlegung und Auflassung) und ‚Gesetzesbefehl‘ (Gruppenbeschreibung der Webseite, nicht § 9 NO) im Bericht, im Kopf von `Notarstellen.lean` (Docstring `Art` und `Massnahme.zahl`) berichtigt. Die Webseite ist nicht angefasst; die Beschreibung der Gruppe könnte gekürzt werden |
| 9 | kann | Generator rät bei Mehrfachdatum × Mehrfachort | gelöst: `no_massnahmen` gibt `None` bei mehreren Tagen mit mehreren Orten oder mehreren Ortsteilen, bei mehreren Tagen ohne „je eine“, bei erstem Tag „mit Ablauf des“ und bei mehreren Orten ohne „je“; die Maßnahmen der Daten bleiben unverändert (alle 244 gelesen), 1 Test mit 5 Fällen (`test_mehrere_tage_und_orte_werden_nicht_geraten`) |
| 10 | kann | doppelte Orte in `titelOrte` | gelöst: `no_titel` führt jeden Ort einmal auf (Reihenfolge des Kurztitels); die Daten ändern sich bei 20010391, 20010392 (beide ‚Auflassung einer Notarstelle in Wien‘) und 20010407 (Wien-Hietzing doppelt), sonst nicht, Test `test_titel_orte_ohne_doppelte` |
| 11 | kann | toter Code `alle` | gelöst: gestrichen |
| 12 | kann | „230 Errichtungen“ sind 230 Verordnungen | gelöst: „230 Verordnungen mit Errichtung“ in Kopf, Docstrings und Bericht (239 Errichtungen, 255 Maßnahmen) |
| 13 | kann | nicht gelesene Verordnungen fallen in den Fortschreibungen still weg | gelöst: `lauf` gibt für `massnahmen = none` `offen`/`offen` und setzt den Stand aller Amtssitze zurück; `sprengelZustand` macht dann alle Sprengel unvollständig (`offen`); Gegenproben mit einer nicht gelesenen Verordnung zwischen zwei Errichtungen und Auflassungen |
| 14 | kann | § 11 Abs 2 BGBlG und Vorgängernorm | gelöst: Abs 2 wörtlich im Kopf zitiert (von `tools/zitate.py` geprüft), mit dem Satz, dass nicht geprüft ist, ob eine Verordnung unter § 7 Abs 3 fällt; die Vorgängernorm § 4 Abs 1 BGBlG 1985 (Gesetzesnummer 10000816, bis 31. 12. 1996, im RIS am 17. 12. 2026 gelesen) steht sinngemäß im Kopf, nicht zitiert und nicht in `stand/` (kein `historisch`-Eintrag, kein neuer Hash), mit dem Hinweis, dass für 1885 bis 1984 und 1997 bis 2003 keine Vorgängernorm gesucht wurde |
| 15 | kann | Rückwirkung BGBl. II Nr. 374/2001 (Geras) | nicht als Entscheidung gelöst, wie im Auftrag: bleibt `offen`; als offene Frage unter „Entscheidungen“ (Nr. 8) eingetragen, nicht an Harald |
| 16 | kann | Tests: Ausgang `main` und mehrere Tage × Orte, „mit Ablauf des“ am Monatsende | gelöst: 8 neue Tests (`TestNotareAusgang` mit 5, 3 in `TestNotare`: mehrere Tage und Orte, Ablauf am Monatsende 28. 2. 1991 und 31. 12. 1977, doppelte Titel-Orte) |

Danach einzeln gelaufen: `lake env lean` auf `NotarstellenPruefung` (28,9 s, über `tools/begrenzt.sh`) sowie `lake build` der Module `Notarstellen` und `NotarstellenDaten` (für die Oleans, 2,5 s); `python3 verify/test_gruppen_formal.py` (78 Tests OK); `python3 tools/gruppen_formal.py --pruefen` (alle fünf Gruppen stimmen, Exit 0); `tools/zitate.py`, `tools/hinweise.py` (0 Fehler, 0 Hinweise); `tools/module_erzeugen.py --pruefen` (OK); `bash verify/check_sources.sh` (OK); `python3 verify/hash_gate.py` (Exit 0); keine verbotenen Wörter in den drei Lean-Dateien. Nicht gelaufen: volles Gate, `--schnell`, Vollbau, Bau der Webseite (Link-Check), `tools/mutiere.py`.

## Gate (17. 12. 2026)

Erster Lauf rot in `links` und `size`: Die neue Hilfsfunktion `tagNr` machte den Namen `tagNr` auf der Seite `praxisfaelle/schubhaft-wochenfrist.html` mehrdeutig (dort ist `AVG.Fristen.tagNr` gemeint). Sie heißt jetzt `notarTagNr`. Zweiter Lauf: alle Spalten 0, Negativkontrollen grün.
