# Bericht: GmbHG Paket 5 (§§ 84 bis 127), 20. 12. 2026

Branch `gmbhg-paket-5`, frisch von `origin/main` (`a80a9f0c`, Merge von Paket 4). Es gibt sieben neue Module in `AustrianLawLean/GmbHG/`:

* `Aufloesung84`
* `Liquidation89`
* `Verschmelzung96`
* `Verfahren102`
* `Konzern115`
* `AuslaendischeGesellschaften107`
* `Schlussbestimmungen121`

Das ist Paket 5 der Paketliste `reviews/gmbhg-pakete.json` (Auflösung, Liquidation, Verschmelzung, ausländische Gesellschaften, Strafbestimmungen) mit 26 Dokumenten.

Gearbeitet wurde mit drei Teil-Agenten, höchstens zwei gleichzeitig:

* A: `Aufloesung84`, `Liquidation89`
* B: `Verschmelzung96`, `Verfahren102`, `Konzern115`
* C: `AuslaendischeGesellschaften107`, `Schlussbestimmungen121`

Den Stand, den vollen Mutationslauf für A, die Rückgabe der Überlebenden und die Durchsicht hat der Hauptagent des Pakets gemacht. Das geschah im eigenen Klon mit der Build-Kopie unter `~/scratch/lean/builds/austrian-law-lean-btcat/`.

Die Lehren aus den Reviews von Paket 1 bis 4 waren von Anfang an Teil des gemeinsamen Auftrags. Neu aus Paket 4 kamen hinzu:

* Eine Grenze aus „nur“ gilt auch bei abweichender Vertragsbestimmung.
* Ausnahmen werden wörtlich gelesen, Gegenlesarten sind eine eigene Sicht (`Lesart…`), nicht pauschal `offen`.
* Verweise rechnen über die Verweis-Funktion, dazu je ein Satz über den Umfang.
* Keine Zählsätze.
* Jede `**Wortlaut:**`-Zeile trägt eine NOR-Nummer.

## Ergebnis

`stellen.py --streng` über alle sieben Module: 104/104 Absätze, 174/174 Sätze, 0 Fehler, 0 Warnungen (mitgezählt sind die Verweisziele § 211 AktG und § 24 FBG).

| Modul | Paragraphen | Absätze | Sätze | Lean-Sätze (`theorem`) | Spannungen |
|---|---|---|---|---|---|
| `Aufloesung84` | §§ 84, 86, 88 | 9/9 | 22/22 | 17 | 2 |
| `Liquidation89` | §§ 89 bis 95 (mit § 211 AktG) | 31/31 | 47/47 | 44 | 4 |
| `Verschmelzung96` | §§ 96 bis 101 (Verweisziele §§ 220 bis 232 AktG im Kopf) | 14/14 | 27/27 | 28 | 1 |
| `Verfahren102` | §§ 102, 104 | 2/2 | 2/2 | 5 | 1 |
| `Konzern115` | § 115 | 2/2 | 2/2 | 6 | 2 |
| `AuslaendischeGesellschaften107` | §§ 107, 112 bis 114 | 11/11 | 17/17 | 28 | 1 |
| `Schlussbestimmungen121` | §§ 121, 125, 127 (mit § 24 FBG) | 35/35 | 57/57 | 25 | 1 |

`@nicht-modelliert`, je mit Grund im Kopf:

* § 86 Abs 4 Satz 1: ‚bleibt unberührt‘; das Ziel (KWG, heute BWG) ist nicht modelliert.
* § 86 Abs 4 Satz 2: RIS-Fußnote.
* § 93 Abs 2: aufgehoben.
* § 107 Abs 7 Satz 2: Verweis auf § 12 Abs 4 UGB, der auch in `UGB.FirmenbuchFuehrung` nicht modelliert ist.
* § 121: aufgehoben (BGBl. Nr. 475/1990).
* § 127 Abs 15 Satz 2 und Abs 22 Satz 3: nur RIS-Anmerkungen über aufgehobene Absätze.
* § 24 FBG Abs 1: vom Verweis des § 125 Satz 2 nicht erfasst (`verweis125_umfang`).
* § 24 FBG Abs 3 Satz 2: Zustellform ohne genannte Folge eines Mangels.
* § 24 FBG Abs 5 Satz 2: Größenklasse ist Eingabe.

## Spannungen

Alle mit `**Art:** Ergänzung`, außer RW0001068 (`Gerichte`).

* **Aufloesung84:**
  * Abänderung des Sanierungsverfahrens in ein Konkursverfahren löst auf (RS0133941).
  * Keine Auflösung aus wichtigem Grund ohne Bestimmung im Vertrag (RS0114677).
* **Liquidation89:**
  * Antrag auf Ernennung anderer Liquidatoren (RS0132583).
  * Ermächtigung nach § 150 Abs 2 UGB (RS0049011).
  * Löschung: Erklärung aller Liquidatoren zusätzlich zur Entlastung, als Lesart (RW0001068, OLG Wien).
  * Einsicht gegenüber dem Verwahrer (RS0118726).
* **Verschmelzung96:** Verschmelzung down stream (RS0112744, RS0112745, RS0112786).
* **Verfahren102:** Informationsansprüche im Außerstreitverfahren (RS0060104, RS0005796).
* **Konzern115:**
  * Der Konzern ist nicht rechtsfähig (RS0049295).
  * Überwachung der Töchter durch den Geschäftsführer der Dachgesellschaft (RS0059544).
* **AuslaendischeGesellschaften107:** Komplementärin nur mit eingetragener Niederlassung (RS0060165).
* **Schlussbestimmungen121:** Anfechtung der Zwangsstrafe durch die Gesellschaft (RS0112094).

Wortlautfragen mit eigener Lesart:

* § 97: 14 Tage als Differenz oder volle Tage (`Lesart97`).
* § 100 Abs 1: ‚alle Gesellschafter‘ (`Lesart100`) und Prüfung ohne Verlangen (`LesartPruefung100`).
* § 101: der veraltete Verweis ‚§ 53 Abs. 2 Z 1‘ (`Lesart101`).
* § 104: KWG oder BWG (`Lesart104`).
* § 84: Insolvenz nach Wortlaut und Rechtsprechung (`insolvenz84`).

Fristen mit freien Tagen haben überall einen offenen Rahmen (keine Verschiebung bis Art 5 EuFrÜb) und ein Beispiel am Feiertag 8. 12. 2026.

## Befunde: Abgleich mit älteren Modulen

Die älteren Module sind nicht geändert. Jede Abweichung ist als Satz bewiesen und im Kopf als Befund eingetragen.

* **Gleich gerechnet**, Konsistenzsätze möglichst für alle Eingaben:
  * § 48 (Minderheit) und § 50 (Mehrheit, für § 84 Z 2, § 90 Abs 4).
  * § 74 Abs 2 gegen § 91 Abs 3 (gleiche Frist) und § 82 gegen § 91 Abs 3 Satz 2 (`anteil91` rechnet nach dem Review über `Kapitalerhaltung82.anspruchAufGewinnanteil82`).
  * §§ 15a, 25 über § 92; § 1 Abs 2 gegen § 86 Z 1; § 86 gegen § 94 Abs 3.
  * § 149 UGB (`befugt90_wie_149`) und § 157 UGB beim Verwahrer.
  * `UmgrStG.Gesellschaftsrecht`: Übersendung entspricht `Lesart97.differenz` ohne Verschiebung.
  * `Gesellschaftsvertrag4` stimmt mit § 127 überein.
* **Abweichungen:**
  * **UGB §§ 131, 133, 146 bis 148, 152, 157 gegen §§ 84, 89, 90, 93:** nicht rechtskräftige Konkurseröffnung, geborene Liquidatoren, Abberufung mit Mehrheit statt einstimmig, Weisungen, Gläubiger bei der Einsicht.
  * **§ 63 gegen ‚stets‘ in § 90 Abs 3; § 45 gegen die 5 % des § 211 AktG.**
  * **`UmgrStG.Gesellschaftsrecht.fristGewahrt`** verschiebt die neun Monate nicht; hier ist der Rahmen offen (Anmeldung am 9. 12. 2026 dort verspätet, hier `offen`).
  * **`beschlussGmbH`** lässt einen Beschluss mit 0 Ja und 0 Nein zu; `mehrheit98` nicht (wie `Generalversammlung34.angenommen39`).
  * **§ 99 Abs 1 gegen `Vertragsaenderung49`:** keine Zustimmung bei gleichwertigen Rechten, § 50 Abs 4 verlangt sie.
  * **`Aufsichtsrat29.erfasst29`:** feste Schwelle über 50 %, § 115 Abs 2 hängt an einer Wertung.
  * **`Geschaeftsfuehrer15.disqualifiziert15`** übergeht § 127 Abs 28 (`disqualifiziert127_abweichung`).
  * **`Aufsichtsrat29.wahlNichtig30`** kennt keinen Zeitpunkt der Wahl; nach § 127 Abs 24 ist eine Wahl vor 2018 ‚nicht geregelt‘.
  * **`Anmeldung9.gruendungsprivilegierungEinzutragen11`** gibt `offen`, wo § 127 Abs 29 und 30 § 10b nicht mehr anwenden.
  * **UGB § 283 gegen § 125 mit § 24 FBG:** gleicher Faktor, aber ohne Untergrenze, ohne kleinere Obergrenze für Kleinstgesellschaften, Faktor erst ab der dritten Strafe.
  * **UGB § 12 gegen § 107:** § 107 Abs 4 vollständig heißt § 12 Abs 2 vollständig, nicht umgekehrt; § 107 Abs 5 verlangt die Eintragung des Vertreters.
* RS0059704, in `Generalversammlung34` als nicht modelliert geführt, ist in `Aufloesung84` über `Vertragsaenderung49.wirkung49` gerechnet.

## Mutationstest

`tools/mutiere.py`: Für A habe ich den vollen Lauf mit `-j 2` gemacht, B und C liefen mit `-j 1`. Die Nachläufe gingen nur per `--def` über die geänderten Definitionen.

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Aufloesung84` (voller Lauf) | 91 | 65 | 59 | 6 | 26 |
| `Aufloesung84` (Nachlauf) | 13 | 9 | 9 | 0 | 4 |
| `Liquidation89` (voller Lauf) | 193 | 166 | 154 | 12 | 27 |
| `Liquidation89` (Nachlauf) | 24 | 18 | 16 | 2 | 6 |
| `Verschmelzung96` (voller Lauf) | 290 | 237 | 194 | 43 | 53 |
| `Verschmelzung96` (Nachlauf) | 130 | 106 | 101 | 5 | 24 |
| `Verfahren102` | 10 | 10 | 7 | 3 | 0 |
| `Konzern115` | 24 | 19 | 17 | 2 | 5 |
| `AuslaendischeGesellschaften107` | 65 | 63 | 56 | 7 | 2 |
| `Schlussbestimmungen121` (voller Lauf) | 400 | 373 | 328 | 45 | 27 |
| `Schlussbestimmungen121` (Nachlauf) | 204 | 199 | 197 | 2 | 5 |

* **Mit neuen Teilsätzen getötet**, unter anderem:
  * Grenzen in `pruefung91` (5 %, 350 000 Euro);
  * der Beginntag in `amtswegig88` und `aufbewahrung93`;
  * 18 Überlebende in `Verschmelzung96`, dabei eine berichtigte Grenze in `berichtNach100`;
  * die neuen Teilsätze in `Schlussbestimmungen121`.
* **Gestrichen**, weil wirkungslos: `insolvenzBeide84` (rechnete wie der Wortlaut) und eine Datumsprüfung in `fassungAnzuwenden125`.
* **Übrige Überlebende** sind gleichwertig und je im Kopf begründet:
  * Tausche in kommutativem `Wertung.und`/`oder` und `beide49`;
  * Tausch des Verweisziels zwischen Zielen mit gleichem Ergebnis;
  * Argumenttausch von `Nachschuesse72.anwenden73`, wo das Ziel nie `ausgeschlossen` gibt;
  * eine nicht gelesene Eingabe von `Vertragsaenderung49.wirkung49`.
* **Handmutanten** für Definitionen ohne gültigen Werkzeug-Mutanten sind alle getötet (A: 10, B: 8, C: 4). Kopien liegen unter `~/scratch/gmbhg/tmp-*/`.

## Stand

* `stand/GmbHG-10001720.json`: 26 Bestimmungen des Pakets. Dazu kommt § 6 in der Fassung vom 1. 1. 2013 (`NOR12040497`) als `historisch`. § 121 hat eine Notiz, weil es ohne Normtext ist (aufgehoben).
* Fremde Gesetze per `integrieren.stand_mergen`, weil `--eintraege` nur ein Gesetz je Modul kennt:
  * AktG §§ 211, 220, 220a, 220b, 220c, 221, 221a, 222, 225a, 226, 232;
  * FBG § 24 (neue Datei `stand/FBG-10002997.json`);
  * BWG § 76.
* Die NOR-Nummern habe ich einzeln im RIS nachgeschlagen (ein Abruf je Sekunde). Danach lief `ris.py stand --hash-nachtragen` je Gesetz: 0 abweichend, 0 Fehler.

## Einzelprüfungen (kein Gate)

* **Build:**
  * `lake build --wfail` der sieben Module war erfolgreich.
  * `lake build AustrianLawLean` lief in der eigenen Build-Kopie (5809 Jobs).
* **`tools/zitate.py`:** OK.
* **`tools/hinweise.py`:** 0 Fehler, 0 Hinweise, 107 Rechtssatz-Zitate geprüft.
* **Quellen:** `verify/check_sources.sh` endet mit Exit 0 (mit `hash_gate`). `tools/module_erzeugen.py --pruefen` ist OK.
* **Richtlinien:** `verify/richtlinien_gate.py` meldet 0 Fehler.
* **Linkprüfung:** `verify/ApiIndex.lean` und `site/build.py --check-only` enden mit Exit 0. Die zwei Warnungen betreffen BPGG (Bestand).
* **Namen:** Die Deklarationsnamen sind projektweit eindeutig. Es gibt kein `sorry`, `axiom` und kein `native_decide`.
* **`rfl`-Sätze:** Nach dem Review gibt es keine mehr; die beiden Abgleiche `sperrfrist91_wie_74` und `anteil91_wie_82` sind gestrichen (Befund 12).
* **Geänderte Dateien:**
  * sieben neue Dateien in `AustrianLawLean/GmbHG/`;
  * in `stand/` die Dateien GmbHG, AktG, BWG und neu FBG;
  * `AustrianLawLean.lean` und `site/module.md`, beide über `tools/module_erzeugen.py`;
  * `reviews/`.

  `PLAN.md` ist nicht angefasst.

## Review und Fix

Das Review zu PR #1184 (Head `4ac103fc`) steht in `reviews/2026-12-20-gmbhg-paket-5-review.md` (15 Befunde, im PR-Kommentar zu sieben Punkten zusammengefasst). `origin/main` war vor dem Fix schon enthalten (kein neuer Commit). Die Fixes haben die Teil-Agenten A (`Aufloesung84`, `Liquidation89`) und C (`AuslaendischeGesellschaften107`, `Schlussbestimmungen121`) gemacht, die zu `Verschmelzung96` und `Verfahren102` der Hauptagent des Pakets.

| Befund | Stelle | Fix |
|---|---|---|
| 1 | `fusion84` (§ 84 Abs 1 Z 3) | Rechnet über `Verschmelzung96.mehrheit98` statt `UmgrStG.Gesellschaftsrecht.beschlussGmbH`, mit Enthaltungen als Eingabe. 0:0 ist nicht mehr `besteht`. Satz `fusion84_null_und_98` zeigt die Abweichung von `beschlussGmbH` bei 0:0; das UmgrStG-Modul ist nicht geändert. |
| 2 | `ersteZwangsstrafe125` (§ 24 Abs 3, 4 FBG) | ‚nicht geregelt‘ statt `ausgeschlossen`, wenn Androhung und Zwangsstrafverfügung fehlen oder der Verstoß nicht naheliegt. |
| 3 | `fassungAnzuwenden125` (§ 127 Abs 10) | Gibt `Ausgang`; die frühere Fassung ist ‚nicht geregelt‘, solange § 127 keine neuere anordnet; ordnet er eine an, `ausgeschlossen` (Annahme ‚je Verstoß eine Fassung‘ im Kopf). |
| 4 | `disqualifiziert127` (§ 127 Abs 28) | Neue Lesart `LesartAbs28_127` (wörtlich ‚nicht geregelt‘, Gegenlesart ‚nur spätere Rechtskraft‘ `ausgeschlossen`) mit `abs28Anzuwenden127`. `disqualifiziert127_abweichung` zeigt `ja` (§ 15), `nein` (Gegenlesart), `offen` (wörtlich). |
| 5 | `solcheGesellschaft127` (§ 127 Abs 30) | Eintragung vor dem 1. 3. 2014 ist `offen`, kein `none` mehr; abhängige Funktionen geben `Ausgang` ohne `Option`. Zweifel von Teil-Agent C: Nach § 127 Abs 13 trat § 10b erst am 1. 3. 2014 in Kraft, das GesRÄG 2013 senkte nur das Stammkapital. Die Prämisse des Reviews (Privilegierung schon seit 1. 7. 2013) ist deshalb nicht belegt; `offen` ist trotzdem gesetzt und begründet. |
| 6 | `fehlendeAngaben107` (§ 107 Abs 5) | Neue Funktion `angabenVollstaendig107` nimmt die Angaben nach §§ 3 und 5 FBG als Wertung auf (Kleene-‚und‘ mit `fehlendeAngaben107`). Docstring und Kopf sagen, dass `fehlendeAngaben107` nur § 11 und § 12 Abs 3 UGB rechnet. |
| 7 | `sicherheit96` (§ 226 AktG) | Neue Eingabe ‚Vorrecht aus einer Deckungsmasse‘: `ausgeschlossen` nach § 226 Abs 2 AktG über `verweisung96`. Neu `rechteInhaber96` für § 226 Abs 3 AktG. Wortlaut beider Absätze im Kopf. |
| 8 | `amtswegig88` (§ 88 Abs 3) | ‚nicht geregelt‘ statt `ausgeschlossen` ohne Wiederholung, ohne Beisatz und vor Fristablauf. |
| 9 | `ernennung89`, `sonstigerGrund84` | `ausgeschlossen` bleibt, im Docstring und in den Spannungen jetzt ausdrücklich als Folgerung aus dem Wortlaut gekennzeichnet (das Review lässt diesen Weg zu); Überschrift ‚Beschränkung der Antragsteller (Folgerung)‘. |
| 10 | `verteilung91` (§ 91 Abs 3) | Neue `Lesart91` (`bedingung` oder `objekt`) mit `verteilungNach91` und Satz `verteilung91_lesarten`. `verteilung91` bleibt die Lesart ‚Bedingung‘, weil § 113 in `AuslaendischeGesellschaften107` darauf aufbaut. |
| 11 | `verbot89` (§ 89 Abs 5) | Neu `anwenden92`: ein Ausschluss im Verweis gibt `ausgeschlossen`. `verbot89`, `haftung92`, `notliquidator92` und `bestellungNotliquidator92` laufen darüber; `verbot89_nie` zeigt `ausgeschlossen`. |
| 12 | Entfaltungssätze | `sperrfrist91_wie_74`, `anteil91_wie_82` und `inKraftAb127_tage` sind gestrichen; `anteil91` rechnet über `Kapitalerhaltung82.anspruchAufGewinnanteil82`. `verweisung96_umfang` bleibt (bindet den Umfang des Verweises für den Mutationstest, wie in Paket 4 verlangt), ist im Docstring als Entfaltung gekennzeichnet und steht nicht mehr in der Modultabelle. |
| 13 | Überschrift `Liquidation89` | ‚… zusätzlich zur Entlastung (Lesart)‘. |
| 14 | Docstring `wahlNichtig127_und_30` | Klar formuliert: ohne § 127 Abs 24 wäre die Wahl nichtig, mit ihm ist sie ‚nicht geregelt‘. |
| 15 | `Verfahren102`, KWG | Dass das KWG außer Kraft ist, steht jetzt als Annahme (nur aus dem BWG-Text erschlossen) im Kopf und im Docstring von `Lesart104`. |

Mutation nach dem Fix, nur `--def` über die geänderten Definitionen (`-j 1`):

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Aufloesung84` | 18 | 12 | 12 | 0 | 6 |
| `Liquidation89` | 26 | 19 | 16 | 3 | 7 |
| `Verschmelzung96` | 17 | 12 | 9 | 3 | 5 |
| `AuslaendischeGesellschaften107` | 4 | 3 | 3 | 0 | 1 |
| `Schlussbestimmungen121` | 162 | 153 | 148 | 5 | 9 |

Alle Überlebenden sind gleichwertig und im jeweiligen Kopf begründet:

* Tausche des Verweisziels zwischen Zielen mit gleichem Ergebnis: `haftung92`, `sicherheit96`, drei Ziele in `verweis125`, zweimal `p127Abs16und17` statt `p10b` (gleicher letzter Tag).
* `verbot89`: `anwenden92 .p24` gibt immer `ausgeschlossen`.
* Ein kommutatives Kleene-‚und‘ in `sicherheit96`.

Der Handmutant für `beendigungDurchZeitablauf127` ist neu gelaufen und getötet.

Prüfungen nach dem Fix:

* `lake build --wfail` der sieben Module und `lake build AustrianLawLean` (5827 Jobs) waren erfolgreich.
* `stellen --streng`: 104/104 Absätze, 174/174 Sätze, 0 Fehler, 0 Warnungen.
* `zitate` ist OK; `hinweise` meldet 0 Fehler und 0 Hinweise bei 107 Rechtssatz-Zitaten.
* `check_sources` endet mit Exit 0, `richtlinien_gate` meldet 0 Fehler, `module_erzeugen --pruefen` ist OK.
* Die Linkprüfung endet mit Exit 0 (zwei BPGG-Warnungen, Bestand).
* Die Namen sind eindeutig, und alle Namen der Modultabellen gibt es.

## Offen und nicht geprüft

* **Gate und Vollbau sind nicht gelaufen** (nicht verlangt). `verify/zitate_gate.py` ist nicht gelaufen (der RIS-Zwischenspeicher des Klons ist unvollständig).
* **Kein Mensch hat den Inhalt geprüft.** Das unabhängige Review des Projekt-Hauptagenten (`reviews/2026-12-20-gmbhg-paket-5-review.md`) ist ebenfalls maschinell; seine Befunde sind unter „Review und Fix“ behandelt. Der Hauptagent des Pakets hat die Berichte und Prüfungen durchgesehen und einzelne Definitionen gelesen (§ 98, § 125), die Module aber nicht Zeile für Zeile gegen den Text.
* **Annahmen, die ein Review prüfen sollte:**
  * § 89 Abs 1: Konkurs gibt `offen`, weil die IO nicht modelliert ist.
  * § 88 Abs 2: Eintragungsweg bei ‚mangels Vermögens‘, Fusion und vertraglichen Gründen gibt `none`.
  * § 86 Abs 3: Rechtszug an den Bundesminister neben der Verwaltungsgerichtsbarkeit, nicht geprüft.
  * § 95 Abs 1: Die Erklärung wird in beiden Alternativen verlangt.
  * § 211 AktG: sinngemäß für Gesellschafter, Stammeinlagen und Stammkapital gelesen.
  * § 100 Abs 2 Satz 4: Die Erklärung wirkt wie ein Widerspruch nach der Beschlussfassung.
  * § 97 Abs 2: Das Auskunftsrecht hat kein Ende.
  * § 102: Andere Gerichte sind ‚nicht geregelt‘ (kein ‚ausschließlich‘ im Text).
  * § 127: § 6 vor dem GesRÄG 2013 mit 35 000 Euro.
  * § 127: frühere Fassung des § 125 für Verstöße vor 2011 (Umkehrschluss aus Abs 10).
  * § 127: Abs 18 Satz 3 geht als besondere Regel Satz 1 vor.
  * § 127: Die Kundmachungstage (Abs 1, Abs 31) sind Eingaben.
  * Dass das KWG außer Kraft ist, ist nur aus dem BWG-Text erschlossen.
* **Dünne Definitionen**, fast Tabellen: `zustaendig94`, `erlag91`, `liquidatorImAmt93`, `fortbestand93`. Die beiden letzten sind Rechtsprechungsregeln ohne eigene Stelle im Gesetz.
* **`AuslaendischeGesellschaften107.veroeffentlichungAenderung107`** hat einen Parameter (Veröffentlichungsart) ohne Wirkung, wie `veroeffentlichung51`. Kein Satz stützt sich darauf.
* **Importe:** `Verschmelzung96`, `Liquidation89` und andere importieren `Nachschuesse72` nur wegen `anwenden73`.
* **Rechtsprechung:**
  * RS0130284 (Antrag an den VfGH) ist nicht modelliert.
  * VwGH und VfGH sind nicht abgefragt.
  * Bei Paragraphen mit mehr als zehn Treffern (§§ 84, 89, 90, 93, 96) ist nur ein Ausschnitt gelesen.
* **Fassungsdatum:** Die Köpfe nennen den 20. Dezember 2026 (Tag des Abrufs).

## Vorschläge außerhalb des Pakets

* `Geschaeftsfuehrer15.disqualifiziert15` und `Aufsichtsrat29.wahlNichtig30` um die Übergangsregeln des § 127 (Abs 28, 24) ergänzen.
* `UmgrStG.Gesellschaftsrecht.fristGewahrt`: Rahmen der Verschiebung offen lassen; `beschlussGmbH` ohne abgegebene Stimmen ausschließen.
* `Anmeldung9.gruendungsprivilegierungEinzutragen11`: § 127 Abs 29 und 30 berücksichtigen.

## Gate (20. Dezember 2026)

Erstes Gate vor dem Fix: alles grün bis auf `stellen` (Text von § 24 FBG fehlte im Zwischenspeicher; nachgeladen). Nach dem Fix bc7c9231 und dem Review-Commit 57e7ecb4 (die Sätze `fusion84_null_und_98` und `mehrheit98_und_umgrstg` an die Berichtigung von `beschlussGmbH` in f6bf60c7 angepasst) volles Gate: alles grün bis auf `stellen`, dessen Fehler aus einem StPO-Modul auf main kam (f95b37f4 behoben); danach `tools/stellen.py` über alle Module 0 Fehler, 0 Warnungen. neg übersprungen. Den Fix hat der Hauptagent an den Kernstellen gegen die Befunde gelesen; kein zweites Review.
