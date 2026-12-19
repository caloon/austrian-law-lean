# Bericht: GmbHG Paket 4 (§§ 61 bis 83), 19. 12. 2026

Branch `gmbhg-paket-4`, frisch von `origin/main` (`648de8fe`, Merge von Paket 3). Es gibt sechs neue Module in `AustrianLawLean/GmbHG/`:

* `Stammeinlagen61`
* `Kaduzierung66`
* `Nachschuesse72`
* `Geschaeftsanteile75`
* `Teilung79`
* `Kapitalerhaltung82`

Das ist Paket 4 der Paketliste `reviews/gmbhg-pakete.json` mit 22 Dokumenten (§ 62 ist aufgehoben und nicht im Paket).

Gearbeitet wurde mit drei Teil-Agenten, höchstens zwei gleichzeitig, je zwei Module. Die Zusammenführung, die Nachläufe der Mutation und die Durchsicht hat der Hauptagent des Pakets gemacht. Das geschah im eigenen Klon mit der Build-Kopie unter `~/scratch/lean/builds/austrian-law-lean-btcat/`.

Die Lehren aus dem Review von Paket 3 waren von Anfang an Teil des gemeinsamen Auftrags:

* keine `rfl`-Sätze über wirkungslose Parameter;
* unmögliche Eingaben geben `none`;
* neue Funktionen mit Tagen nehmen `KalenderTag` (`ZPO.UebergangRegel`);
* die Schlüssel für `**Art:**` sind festgelegt.

## Ergebnis

Alle Absätze und Sätze sind zugeordnet. Das hat `tools/stellen.py --streng` nach `integrieren.py --eintraege` geprüft: 68/68 Absätze, 94/94 Sätze, 0 Fehler, 0 Warnungen.

| Modul | Paragraphen | Absätze | Sätze | Lean-Sätze (`theorem`) | Spannungen | Rechtsprechungszeilen |
|---|---|---|---|---|---|---|
| `Stammeinlagen61` | §§ 61, 63 bis 65 | 13/13 | 16/16 | 25 | 3 | 22 |
| `Kaduzierung66` | §§ 66 bis 71 | 16/16 | 26/26 | 31 | 2 | 22 |
| `Nachschuesse72` | §§ 72 bis 74 | 11/11 | 11/11 | 24 | 1 | 20 |
| `Geschaeftsanteile75` | §§ 75 bis 78 | 11/11 | 19/19 | 28 | 5 | 30 |
| `Teilung79` | §§ 79 bis 81 (mit § 65 AktG) | 7/7 | 11/11 | 15 | 3 | 16 |
| `Kapitalerhaltung82` | §§ 82, 83 | 10/10 | 11/11 | 27 | 4 | 14 |

**Nicht modelliert** sind zwei Stellen, jede ist begründet:

* `p61/abs3`: aufgehoben durch BGBl. I Nr. 120/2005, der Absatz hat keinen Normtext.
* `p76/abs3/satz3`: Das ist eine Anmerkung des RIS (Abs 4 ist aufgehoben durch BGBl. I Nr. 86/2021) und keine geltende Regel.

Die Modellierung folgt `AGENTS.md` und den Paketen 1 bis 3:

* Rechtsfolgen sind `Ausgang` mit `folgeWenn`, `ausschlussWenn`, `notwendigeBedingung` und `kombiniere`.
* ‚nur‘ ist eine notwendige Bedingung.
* Unbestimmte Begriffe (Gutgläubigkeit, Durchgriff, Vollwertigkeit) sind `Wertung` ohne Voreinstellung.
* Lesarten sind Eingaben, zum Beispiel `Lesart74` und die Sichten Wortlaut und Rechtsprechung.
* Fristen laufen über `Grundlagen.Fristende` mit offenem Rahmen.

**Strukturfelder:** In den neuen Modulen gibt es keine Feld-Voreinstellungen. Die Zählung von `check_sources.sh` ist unverändert: 1457 Bool-Voreinstellungen und 185 Option-none-Felder, je gleich dem Bestand. Bestehende Module sind nicht geändert.

## Rechtsprechung

Abgefragt wurden Justiz-Rechtssätze am 19. 12. 2026, je Paragraph die ersten zehn Treffer mit Text. Treffer je Paragraph:

| § | 61 | 63 | 64 | 65 | 66 | 67 | 68 | 69 | 70 | 71 | 72 | 73 | 74 | 75 | 76 | 77 | 78 | 79 | 80 | 81 | 82 | 83 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Treffer | 21 | 29 | 3 | 2 | 17 | 10 | 2 | 1 | 10 | **0** | 9 | 1 | 24 | 7 | 119 | 4 | 17 | 10 | 1 | 5 | 46 | 19 |

* Wo es mehr als zehn Treffer gibt, sagt der Modulkopf, dass nur ein Ausschnitt gelesen ist. Bei § 76 sind das 10 von 119 Treffern.
* Rechtssätze von Gerichten zweiter Instanz sind als solche gekennzeichnet. RI0100166 und RI0100147 standen im Skelett als OGH, laut ECLI sind sie vom OLG; der Kopf vermerkt das.
* Wörtliche Zitate stehen nur in »…« (Rechtssätze) oder „…“ (Gesetzestext). Jede Rechtsprechungszeile hat eine Einordnung.
* `tools/hinweise.py` über alle sechs Module: 0 Fehler, 0 Hinweise, 158 Rechtssatz-Zitate geprüft.

VwGH und VfGH sind nicht abgefragt. Materialien sind nicht gelesen.

## Spannungen

Es gibt 18 Spannungen, je mit `Art`, Wortlaut, Rechtsprechung, Modell und unterscheidendem Satz oder Eingabe.

* **`Stammeinlagen61` (3):**
  * Gesellschafter haften im Durchgriff über das Gesellschaftsvermögen hinaus.
  * Die Gesellschaft kann gegen die Einlageforderung aufrechnen.
  * Eine verdeckte Sacheinlage befreit nicht von der Bareinlagepflicht.
* **`Kaduzierung66` (2):**
  * Die Ausfallhaftung setzt die Kaduzierung voraus (RS0113645).
  * Im Konkurs der Gesellschaft greift die Ausfallhaftung ohne Verkaufsversuch (RS0103846).
* **`Nachschuesse72` (1):** Vor den Nachschüssen sind die offenen Stammeinlagen einzufordern (RS0131800).
* **`Geschaeftsanteile75` (5):**
  * Heilung der formlosen Verpflichtung zur Abtretung durch tatsächliche Ausführung (RS0060234).
  * Die Übertragung der Treugeberstellung braucht den Notariatsakt (RS0134718).
  * Zustimmung zur Abtretung durch Beschluss mit einfacher Mehrheit (RS0123221).
  * Keine gerichtliche Ersetzung der Zustimmung zur Abtretung eines Teils.
  * Legitimation gegenüber der Gesellschaft vor der Eintragung und bis zur Löschung.
* **`Teilung79` (3):**
  * Zustimmung sämtlicher Gesellschafter statt Gestattung im Vertrag (RS0135239).
  * Formfreie Zustimmung zur Teilung unter Erben (RS0106970).
  * Der verbotswidrige Erwerb bleibt auch in den Fällen des Satzes 3 wirkungslos (RS0129661).
* **`Kapitalerhaltung82` (4):**
  * Verboten ist jede Zuwendung, die nicht Gewinnverwendung ist (RS0105518).
  * Verbotswidrige Geschäfte sind nichtig (RS0105535).
  * Dritte sind bei Kollusion und grober Fahrlässigkeit rückgabepflichtig (RS0105536).
  * Neben den fünf Jahren gilt die lange Frist des Bereicherungsrechts (RS0128167).

## Zusammenführung (Hauptagent)

* **Verweise zwischen den neuen Modulen:**
  * `Kaduzierung66` baut auf `Stammeinlagen61` auf, `Teilung79` auf `Geschaeftsanteile75`.
  * `Nachschuesse72` rechnet den Verweis des § 73 auf §§ 66 bis 69 über `Kaduzierung66`.
  * Die Rückzahlung nach § 74 rechnet über `Kapitalerhaltung82` (Rückersatz und Ausfallhaftung nach § 83), den Gläubigeraufruf wie § 55 über `Kapitalherabsetzung54` und die Haftung der Geschäftsführer über `Haftung25.ersatzpflichtZ1_25`.
* **Mutation von Teil B nachgeholt:** Die Läufe von Teil B waren abgebrochen. Der Hauptagent hat sie mit `-j 2` nachgeholt (`~/scratch/mut/gmbhg-p4/`). Danach hat Teil B die Überlebenden behandelt, dabei kamen zwei Modellierungsfehler heraus:
  * `verweisung73` unterschied zwischen §§ 66 bis 69 nicht, darum war der übergebene Paragraph wirkungslos. Die Bausteine rechnen jetzt unmittelbar mit `anwendbar73`. `verweisung73` zeigt nur noch, dass §§ 70 und 71 nicht verwiesen sind.
  * Die Zusammenfassung beider Sichten ‚verbot82‘ gab immer das Ergebnis des Wortlauts, darum war ein Argument tot. Nur diese Zusammenfassung ist gestrichen; die Regel rechnet weiter `verbotNach82` je Sicht. `verbot82_abweichung_offen` zeigt: Wo Wortlaut und Rechtsprechung auseinandergehen, ist das Ergebnis `offen`.
* **Stand:**
  * `integrieren.py --eintraege` über die sechs Module: 22 Bestimmungen, 18 neu. Danach `ris.py stand --hash-nachtragen --gesetz GmbHG`: 18 neu, 0 Fehler.
  * In `stand/AktG-10002070.json` ist § 65 AktG (`NOR40167747`) als Verweisziel des § 81 Satz 3 neu. Angelegt ist er mit `integrieren.stand_mergen`, der Hash kam über `ris.py stand --hash-nachtragen --gesetz AktG`: 1 neu, 0 Fehler.

## Befunde: Abgleich mit älteren Modulen

Für jede Abweichung gibt es einen Satz und einen Befund im Kopf. Kein älteres Modul ist geändert.

* **`GmbHG.Gesellschafter`:**
  * § 76 Abs 2: Die Form rechnet in der Sicht des Wortlauts wie `brauchtNotariatsakt` (`form76_wie_gesellschafter`).
  * § 76 Abs 3: `Gesellschafter.wirkung` hält eine mündliche Verpfändung für gültig, hier ist sie ‚nicht geregelt‘.
  * Ein ausgeführtes Abtretungsversprechen ist dort ‚kein Geschäft‘, hier in der Sicht der Rechtsprechung ‚nicht geregelt‘ (Heilung).
  * § 82 Abs 5: `ausschuettbar` zieht die Schmälerung ab, ohne die Voraussetzungen des § 82 Abs 5 zu prüfen, und gibt 0, wo dieses Modul `none` gibt.
  * § 82 Abs 2: `anteil` gibt bei einer Summe 0 den Wert 0, hier ist das unmöglich (`none`).
* **`Pruefungen/Gesellschaftsvertrag`:** § 76 Abs 2 und § 82 rechnen gleich (`form76_wie_pruefung`, `klauseln82_wie_pruefung`).
* **`Faelle/Kommanditgesellschaft`:** `offeneEinlage` zählt eine bewirkte Sacheinlage als offen und eine Überzahlung als 0, `offenerBetrag63` gibt dafür `none`. `gmbhGlaeubigerzugriff` kennt keinen Durchgriff.
* **`Anmeldung9`:** § 71 schließt den Erlass ganz aus. `unwirksamerTeil10` macht ihn nur so weit wirkungslos, wie die Gläubiger es brauchen (`erlass71_und_10`).
* **`Haftung25`:**
  * Die Verjährung des § 83 rechnet mit `fuenfJahreAb25` (`rueckersatz83_wie_25`, `erlass83_und_25`).
  * Der gutgläubig bezogene Gewinnanteil ist vor dem Rückersatz geschützt, die Geschäftsführer haften nach § 25 weiter (`gutglaeubig83_und_25`).
  * Das Erlöschen nach § 78 Abs 3 bleibt offen zwischen keiner Verschiebung und Art 5 EuFrÜb, während die fünf Jahre des § 25 nach § 903 ABGB verschieben.
* **`Kapitalerhoehung52`:** § 63 Abs 2 verteilt nach Bareinlagen, § 70 nach ganzen Stammeinlagen; beide rechnen über `imVerhaeltnis52` (`verhaeltnis63_und_70`).
* **`Kapitalherabsetzung54`:** Die Bekanntmachung des § 74 rechnet wie die des § 55. Die Wartezeit des § 74 hat einen weiteren offenen Rahmen als die Meldefrist des § 55.
* **`Vertragsaenderung49`:** Die Einführung einer Nachschusspflicht ist nach § 50 nie `offen`, weil alle Gesellschafter betroffen sind (`einfuehrung72_nie_offen`).
* **`Gesellschaftsvertrag4`:** § 66 rechnet mit `bestimmungWiderDasGesetz4` ohne Abweichung.
* **`GruendungAllaussagen`:** Dort ist die Zahl der Stammeinlagen begrenzt, nicht die der Personen; das Modul nennt diese Annahme selbst.
* **FlexKapG:** Für die Übertragung genügt dort die Anwaltsurkunde, bei der GmbH nicht (`flexkapg76_abweichung`).
* **`FlexKapGG.Anteile`** rechnet §§ 61 bis 71 und §§ 14, 15 FlexKapGG nicht, darum gibt es keinen Vergleichssatz.
* **`UGB.EigenkapitalGuV`:** Die Rücklage für eigene Anteile nach § 81 rechnet wie § 229 UGB (`belastung81_wie_229`).

## Mutationstest

`tools/mutiere.py`. Teil A und C liefen mit `-j 1`, die Läufe für Teil B mit `-j 2`. Die Verzeichnisse liegen unter `~/scratch/mut/gmbhg/` und `~/scratch/mut/gmbhg-p4/`.

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Stammeinlagen61` | 63 | 52 | 49 | 3 | 11 |
| `Kaduzierung66` | 185 | 135 | 132 | 3 | 50 |
| `Nachschuesse72` (voller Lauf) | 101 | 82 | 64 | 18 | 19 |
| `Nachschuesse72` (Nachlauf `--def`, `-j 2`) | 21 | 17 | 16 | 1 | 4 |
| `Geschaeftsanteile75` | 140 | 100 | 94 | 6 | 40 |
| `Teilung79` (voller Lauf) | 90 | 73 | 67 | 6 | 17 |
| `Teilung79` (Nachlauf `--def`) | 29 | 27 | 27 | 0 | 2 |
| `Kapitalerhaltung82` (voller Lauf) | 107 | 87 | 78 | 9 | 20 |
| `Kapitalerhaltung82` (Nachlauf `--def`, `-j 2`) | 19 | 17 | 14 | 3 | 2 |

* **Überlebende:** Nach den Nachläufen und Korrekturen sind alle gleichwertig.
  * Die meisten vertauschen Argumente von Kleene-‚und‘/‚oder‘ oder `kombiniere`.
  * Andere ändern Argumente, die eine Lesart oder ein fremdes Modul an dieser Stelle nicht liest. Jeder Fall ist im Kopf begründet.
  * In `Nachschuesse72` sind die übrigen nicht gleichwertigen Überlebenden durch neue Teilsätze getötet. Betroffen waren `einforderungBeide72`, `verlust73`, `haftungsbetrag73`, `innerhalbDerGrenze74` (`<`/`≤`) und `pflichtZumPassivposten74`.
* **Handmutanten:** Es gibt Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten, alle getötet. Die Kopien liegen unter `~/scratch/gmbhg/tmp-*/`, nicht im Repository.
* **Nicht neu gelaufen:**
  * Nach dem Streichen der Zusammenfassung ‚verbot82‘ ist `Kapitalerhaltung82` nicht neu gelaufen; die Änderung entfernt nur eine Definition.
  * Für die geänderten Bausteine des § 73 lief nur der `--def`-Nachlauf.

## Einzelprüfungen (kein Gate)

* **Build:** `lake build --wfail` der sechs Module war erfolgreich. Für den API-Index lief `lake build AustrianLawLean` in der eigenen Build-Kopie (5775 Jobs).
* **`tools/zitate.py`:** OK. **`tools/hinweise.py`:** 0 Fehler, 0 Hinweise, 158 Rechtssatz-Zitate geprüft.
* **Quellen:** `verify/check_sources.sh` endet mit Exit 0. `tools/module_erzeugen.py` und `--pruefen` sind OK.
* **Richtlinien:** `verify/richtlinien_gate.py` meldet 0 Fehler.
* **Linkprüfung:** lokal mit `verify/ApiIndex.lean` und `site/build.py --check-only --api-index …`, Exit 0. Die zwei Warnungen betreffen BPGG (Bestand).
* **Namen:** Die Deklarationsnamen sind projektweit eindeutig, per Skript geprüft. Es gibt keine verbotenen Konstrukte (`sorry`, `axiom`, `native_decide`), keine `rfl`-Sätze und keine Zählsätze.
* **Geänderte Dateien:**
  * sechs neue Dateien in `AustrianLawLean/GmbHG/`
  * `stand/GmbHG-10001720.json`, `stand/AktG-10002070.json`
  * `AustrianLawLean.lean` und `site/module.md`, beide über `tools/module_erzeugen.py`
  * `reviews/`

  `PLAN.md` ist nicht angefasst.

## Review und Fix

Das Review zu PR #1181 (Head `f21c9191`) steht in `reviews/2026-12-19-gmbhg-paket-4-review.md`. Vor dem Fix ist `origin/main` (`5dd27c2e`, nur `tools/rechtsprechung.py` und `tools/zitate.py`) hineingemergt.

| Punkt | Befund | Fix |
|---|---|---|
| 1 | § 82 Abs 1: Mit besonderer Bestimmung gab `anspruchAufGewinnanteil82` immer ‚nicht geregelt‘. | Auch mit besonderer Bestimmung ist ein Begehren über `verteilbar` `ausgeschlossen`; nur innerhalb bleibt das Verhältnis (Abs 2) ‚nicht geregelt‘. Zwei neue Beispiele an der Grenze. |
| 2 | § 73 Abs 1: Eine später getroffene andere Bestimmung gab `offen`. | `Lesart73` mit `wortlaut` (`besteht`) und `vertragsaenderungGehtVor` (‚nicht geregelt‘), `anwendbarNach73` rechnet je Lesart, `anwendbar73` ist der Wortlaut. Satz `lesarten73_abweichung`: Die Lesarten weichen nur bei der späteren Bestimmung ab. |
| 3 | `verweisung73` wurde von keinem Baustein benutzt. | Die Bausteine rechnen wieder über `verweisung73 b` mit ihrem Paragraphen (§ 66: `androhung73`, `ausschluss73`; § 67: `haftungDesVormanns73`; § 68: `verkauf73`; § 69: `verlust73`). Satz `verweisung73_umfang`: §§ 66 bis 69 wie `anwendbar73 b`, §§ 70 und 71 ‚nicht geregelt‘. |
| 4 | `personen80` war ein Zählsatz ohne Rechtsfolge. | Gestrichen. `mitberechtigte80_und_gruendung` rechnet jetzt mit `rechtsausuebung80` (Grenze bei 72 Personen). |
| 5 | Prosa: ‚nur zum Bilanzwert‘ (§ 68 Abs 2) und fehlende NOR-Nummern hinter Wortlaut-Zitaten. | ‚nur‘ entfernt. NOR-Nummern an allen `**Wortlaut:**`-Zeilen in `Geschaeftsanteile75` (5) und `Teilung79` (3) ergänzt, nicht nur an der genannten Stelle. |
| 6 | Bericht und Kopf sprachen von ‚`verbot82` gestrichen‘. | Richtiggestellt: Gestrichen ist nur die damalige Zusammenfassung beider Sichten ‚verbot82‘; die Regel `verbotNach82` bleibt. |

Mutation nach dem Fix, `-j 2`, nur `--def` über die geänderten Definitionen:

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Kapitalerhaltung82` (`anspruchAufGewinnanteil82`) | 11 | 9 | 9 | 0 | 2 |
| `Nachschuesse72` (Definitionen zu § 73) | 14 | 11 | 6 | 5 | 3 |

Die fünf Überlebenden in `Nachschuesse72` sind gleichwertig: vier Paragraphentausche innerhalb der §§ 66 bis 69 (`verweisung73` gibt für alle vier dasselbe) und die vertauschten Argumente von `anwenden73` in `verkauf73` (bereits im Kopf begründet). Drei Handmutanten (Tausch auf § 70 oder § 71, `offen` für die spätere Bestimmung im Wortlaut) sind getötet. Die Kopien liegen unter `~/scratch/gmbhg/tmp-review4/`.

Prüfungen nach dem Fix:

* `lake build` der geänderten Module sowie `lake build AustrianLawLean` (5795 Jobs) waren erfolgreich.
* `stellen --streng`: 68/68 Absätze, 94/94 Sätze, 0 Fehler, 0 Warnungen.
* `zitate` ist OK, `check_sources` endet mit Exit 0, `richtlinien_gate` meldet 0 Fehler.
* `module_erzeugen --pruefen` ist OK.
* Die Linkprüfung endet mit Exit 0; die eine Warnung betrifft BPGG (Bestand).
* `hinweise`: 0 Fehler, 0 Hinweise, 158 Rechtssatz-Zitate geprüft.

## Offen und nicht geprüft

* **Gate und Vollbau sind nicht gelaufen** (nicht verlangt). `verify/zitate_gate.py` ist ebenfalls nicht gelaufen, weil der RIS-Zwischenspeicher des Klons unvollständig ist.
* **Kein Mensch hat den Inhalt geprüft.** Der Hauptagent des Pakets hat die Berichte der Teil-Agenten und die Prüfungen durchgesehen, die Module aber nicht Zeile für Zeile gegen den Text gelesen. Das unabhängige Review des Projekt-Hauptagenten (`reviews/2026-12-19-gmbhg-paket-4-review.md`) ist ebenfalls maschinell; seine Befunde sind im Abschnitt „Review und Fix“ behandelt.
* **Lesarten, die als Annahme im Kopf stehen:**
  * Folge einer zu kurzen Nachfrist (§ 66).
  * Beginn des Monats nach § 68 Abs 2.
  * § 73 verweist nur auf §§ 66 bis 69; die Preisgabe kennt der Text nicht.
  * Eine später getroffene andere Bestimmung (§ 73 Abs 1): Wortlaut `besteht`, die Gegenlesart ‚Vertragsänderung geht vor‘ als eigene Sicht (`Lesart73`).
  * Welche Teile des § 65 AktG § 81 Satz 3 anwendet.
  * Mindestzahlung je Teil bei der Teilung (§ 79 Abs 4).
  * Der wirksame Ausschluss als Voraussetzung des § 68 Abs 1, angelehnt an RS0111451.
* **Import aus `Faelle/`:** `Stammeinlagen61` importiert `Faelle/Kommanditgesellschaft`, nur für den Abgleichsatz mit `offeneEinlage`.
* **Rechtsprechung:** Die Fassungsgeschichte der älteren Rechtssätze ist nicht geprüft. VwGH und VfGH sind nicht abgefragt. Bei Paragraphen mit mehr als zehn Treffern ist nur ein Ausschnitt gelesen.

## Vorschläge außerhalb des Pakets

* `Gesellschafter.ausschuettbar` und `Gesellschafter.anteil` angleichen (Voraussetzungen des § 82 Abs 5; Summe 0 als unmögliche Eingabe).
* Bei `Gesellschafter.wirkung` die Form der Verpfändung (§ 76 Abs 3) prüfen.

## Gate (20. Dezember 2026)

Volles Gate nach dem Fix fe01a8d0 (main hineingemergt): alle Spalten grün, neg übersprungen (keine Änderung am Prüfcode). Das erste Gate vor dem Fix war bis auf eine `hinweise`-Meldung aus einem ZPO-Modul grün; deren Ursache (ECLI-Fehler im RIS) ist auf main mit 5dd27c2e behoben. Den Fix hat der Hauptagent an den Kernstellen gegen die Befunde gelesen; kein zweites Review.
