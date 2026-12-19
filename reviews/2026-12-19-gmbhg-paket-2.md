# Bericht: GmbHG Paket 2 (§§ 18 bis 33), 19. 12. 2026

Branch `gmbhg-paket-2`, frisch von `origin/main` (`20838351`). Acht neue Module in `AustrianLawLean/GmbHG/`: `Vertretung18`, `Pflichten21`, `Haftung25`, `Aufsichtsrat29`, `Aufsichtsrat30a`, `Ausschuesse30g`, `Aufsichtsrat30h`, `Aufsichtsrat30k`. Paket 2 der Paketliste `reviews/gmbhg-pakete.json` (30 Dokumente). Umgesetzt mit vier Teil-Agenten, höchstens zwei gleichzeitig, je zwei Module. Die Zusammenführung, die Vereinheitlichung der Fristen (§ 26, § 30f, § 33) und die Durchsicht hat der Hauptagent des Pakets gemacht. Gearbeitet wurde wie in Paket 1 im eigenen Klon mit der Build-Kopie unter `~/scratch/lean/builds/austrian-law-lean-btcat/`.

## Ergebnis

30 Bestimmungen (§§ 18, 19, 20, 21, 22, 23, 24, 24a, 25, 26, 27, 28, 28a, 29, 30, 30a bis 30l, 31, 32, 33). Alle Absätze und Sätze sind zugeordnet. Geprüft mit `tools/stellen.py --streng` nach `integrieren.py --eintraege`: 93/93 Absätze, 196/196 Sätze, 0 Fehler, 0 Warnungen.

| Modul | Paragraphen | Absätze | Sätze | Lean-Sätze (`theorem`) | Spannungen | Rechtsprechungszeilen |
|---|---|---|---|---|---|---|
| `Vertretung18` | §§ 18 bis 20 | 9/9 | 12/12 | 25 | 6 | 35 |
| `Pflichten21` | §§ 21 bis 24a | 11/11 | 17/17 | 27 | 3 | 32 |
| `Haftung25` | §§ 25 bis 28a | 15/15 | 23/23 | 33 | 4 | 43 |
| `Aufsichtsrat29` | §§ 29, 30 | 7/7 | 21/21 | 24 | 1 | 5 |
| `Aufsichtsrat30a` | §§ 30a bis 30f | 22/22 | 35/35 | 31 | 3 | 6 |
| `Ausschuesse30g` | § 30g | 6/6 | 32/32 | 27 | 1 | 2 |
| `Aufsichtsrat30h` | §§ 30h bis 30j | 12/12 | 35/35 | 35 | 4 | 7 |
| `Aufsichtsrat30k` | §§ 30k bis 33 | 11/11 | 21/21 | 35 | 5 | 16 |

Es gibt keine `@nicht-modelliert`-Stelle. Die Modellierung folgt `AGENTS.md`:

* Ausgänge laufen über `Ausgang` mit `folgeWenn`, `ausschlussWenn`, `notwendigeBedingung` und `kombiniere` (`ZPO.Revisionszulaessigkeit502`, wie in Paket 1).
* Unbestimmte Begriffe sind `Wertung`-Eingaben ohne Voreinstellung.
* Offene Lesarten sind Eingaben, etwa ‚vierteljährlich‘ in § 30i und § 28a oder die Fassungen des § 30k Abs 2.
* Unmögliche Eingaben geben `none`.
* Fristen laufen über `Grundlagen.Fristende`, und der Rahmen der Verschiebung ist offen.

**Strukturfelder:** In den neuen Modulen gibt es keine Feld-Voreinstellungen, weder `Option … := none` noch `Bool := …`. Die Zählung in `verify/check_sources.sh` ist unverändert: 1457 Bool-Voreinstellungen, 185 Option-none-Felder, beide gleich dem Bestand. Von den bestehenden Modulen ist nach dem Review nur `GmbHG.Organe` geändert (siehe „Review und Fix“).

## Rechtsprechung

Justiz-Rechtssätze, je Paragraph die ersten zehn Treffer mit Text, abgefragt am 19. 12. 2026. Treffer je Paragraph: 18: 84, 19: 10, 20: 27, 21: 9, 22: 27, 23: 3, 24: 14, **24a: 0**, 25: 111, 26: 22, **27: 0**, 28: 9, **28a: 0**, 29: 5, **30: 0**, **30a: 0**, 30b: 4, 30c: 2, 30d: 1, 30e: 1, **30f: 0**, 30g: 2, **30h: 0**, 30i: 3, 30j: 2, **30k: 0**, 30l: 1, **31: 0**, 32: 5, 33: 13.

* Wo es mehr als zehn Treffer gibt, steht im Modulkopf, dass die gelesenen ein Ausschnitt sind.
* 0 Treffer heißt nur, dass im RIS unter der Norm nichts verzeichnet ist.
* Wörtliche Zitate stehen nur in »…« (Rechtssätze) oder „…“ (Gesetzestext), eigene Wörter in ‚…‘. Jede Rechtsprechungszeile hat eine Einordnung.
* `tools/hinweise.py` über alle acht Module: 0 Fehler, 0 Hinweise, 221 Rechtssatz-Zitate geprüft.

VwGH und VfGH sind nicht abgefragt. Materialien sind nicht gelesen.

## Spannungen

27 Spannungen, je mit `Art`, Wortlaut, Rechtsprechung, Modell und unterscheidendem Satz oder Eingabe:

* `Vertretung18` (6):
  * Ermächtigung eines Gesamtgeschäftsführers zur Einzelvertretung.
  * Gültigkeit des Insichgeschäfts bei unverzüglicher Urkunde (RS0112611).
  * Kollusion: Die Beschränkung wirkt gegen den Dritten.
  * Erkannter Missbrauch ohne Kollusion.
  * Ein absolut nichtiger Gesellschafterbeschluss bindet nicht.
  * Kein Entzug jeder Geschäftsführung.
* `Pflichten21` (3):
  * Ein Widerspruch wirkt auch bei Gefahr im Verzug.
  * Verweigerte Einsicht rechtfertigt die Anfechtung.
  * Unterlassungsanspruch neben den Rechten des § 24 Abs 3.
* `Haftung25` (4):
  * Die fünf Jahre laufen erst ab Kenntnis (RS0121358).
  * Keine Verkürzung durch Vertrag (RS0133277).
  * Der einzige Geschäftsführer ohne Aufsichtsrat braucht die Gesellschafter (RS0059772).
  * Eine Weisung befreit in der Regel, eine nichtige nicht (RS0118354).
* `Aufsichtsrat29` (1): Gelten die gesetzlichen Regeln für einen freiwilligen Aufsichtsrat?
* `Aufsichtsrat30a` (3):
  * Das namentlich eingeräumte Entsendungsrecht ist höchstpersönlich.
  * Die Entsendung ist nicht befristet.
  * Das Firmenbuchgericht darf die Eintragung einer unvereinbaren Wahl abweisen.
* `Ausschuesse30g` (1): Fehlende Beschlussfähigkeit macht den Beschluss nichtig (RS0049282).
* `Aufsichtsrat30h` (4):
  * Einberufung durch ein einzelnes Mitglied.
  * Heilung durch Teilnahme aller Mitglieder.
  * Ohne Betragsgrenzen sind alle Geschäfte der Z 4 bis 6 zustimmungspflichtig.
  * Kein Weisungsrecht.
* `Aufsichtsrat30k` (5):
  * Prozessvertretung auch bei uneinigen Gesamtvertretern.
  * Der betroffene Geschäftsführer ist von der Vertretung ausgeschlossen.
  * §§ 32 und 33 beim fakultativen Aufsichtsrat.
  * Die Geschäftsführung kann nicht übertragen werden.
  * Haftung für die Interessenwahrung nur bei eklatanter Überschreitung (RS0116166).

## Zusammenführung (Hauptagent)

Die Teil-Agenten arbeiteten parallel. Drei Stellen rechneten deshalb dieselbe Frist mit verschiedenen Rahmen. Sie sind jetzt vereinheitlicht:

* **§ 26 Abs 2 und § 30f Abs 2:** Bisher rechnete `Aufsichtsrat30a` § 30f mit einem eigenen Parameter `Regel`. Jetzt rechnet es mit `Haftung25.fuenfJahreAb25`, also offen zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb, wie § 25 Abs 6 und § 26 Abs 2. `Aufsichtsrat30a` importiert dafür `Haftung25`. Der neue Allsatz `haftung30f_wie_haftung26` zeigt für alle Eingaben: Die Haftung nach § 30f ist die Haftung nach § 26 Abs 2 für die Stammeinlage, und die Verjährung ist dieselbe. `verjaehrung30f_feiertag` rechnet zwei Fälle:
  * Ende am Feiertag 8. 12. 2026: Es rückt auf den 9. 12.
  * Ende am Samstag 12. 12. 2026: Die Klage am 14. 12. ist `offen`.
* **§ 33 Abs 1 mit § 25 Abs 6:** Bisher rechnete § 33 mit dem festen Rahmen `Regel.zivilrecht`. Jetzt rechnet es mit `Haftung25.verjaehrungsende25`. Das ändert den Samstagsfall: Ende am 28. 11. 2026 gibt `offen` zwischen 28. und 30. 11. (`verjaehrung33_freie_tage`). Neu ist `sorgfalt33_wie_sorgfalt25`: Der Sorgfaltsmaßstab für Aufsichtsratsmitglieder ist für alle Eingaben derselbe wie `Haftung25.sorgfaltsgemaess25`.
* **§ 18:** `zeichnungsbefugt18` gibt jetzt einen `Ausgang` statt `Bool`:
  * Geschäftsführer: `besteht`.
  * Mit Prokurist: je nach Vertrag `besteht` oder `ausgeschlossen`.
  * Sonst: ‚nicht geregelt‘.
* **Schlüssel in `Pflichten21`:** Der Kopf zitiert § 260 AktG als Verweisziel des § 23. Deshalb stehen die Schlüssel mit Gesetzesnummer (`10001720/p21/abs1` und so weiter).

## Befunde: Abgleich mit älteren Modulen

* **`GmbHG.Organe`:**
  * § 18 und § 20: `organe_abgleich18_gesamt`, `organe_abgleich18_einzel`, `organe_abgleich20`. Die Abweichung steht in `organe_abweichung18`.
  * § 25 Abs 1a: Im ersten Stand kannte `Organe.sorgfalt` das dritte Merkmal des Abs 1a nicht, die Annahme, zum Wohle der Gesellschaft zu handeln, und sagte ‚jedenfalls sorgfaltsgemäß‘ zu früh. Nach dem Review ist `Organe` angeglichen; mit denselben drei Tatsachen rechnen beide für alle Eingaben gleich (`organe_abgleich_hafen25`, `sorgfalt33_abgleich_organe`, `sorgfalt33_ohne_wohl_wie_organe`). Siehe „Review und Fix“.
  * § 28: Die Prokura rechnet wie die Gesamtvertretung in `Organe` (`prokura28_wie_gesamtvertretung`).
* **`IO.InsolvenzGmbH`:** § 25 Abs 3 Z 2 (Zahlungen nach Insolvenzreife) stimmt für alle Tage mit `zahlungErsatzpflichtigWortlaut` überein, nach dem Wortlaut und nach der Rechtsprechung (`z2_wie_io_wortlaut25`, `z2_wie_io_rechtsprechung25`).
* **`AktG.Grundzuege`:** Von drei bis zwanzig Mitgliedern stimmt § 30 mit `aufsichtsratGroesseOk` überein. Das GmbHG kennt keine Höchstzahl, das AktG schon (`mitgliederzahl30_wie_aktg`, `mitgliederzahl30_ohne_hoechstzahl`). `vergleich_aktg30e` vergleicht § 30e mit § 90 AktG.
* **UGB:**
  * § 23 rechnet über `UGB.EigenkapitalGuV` (`ruecklagen23_wie_ugb`).
  * § 29 Abs 1 Z 6 ist für alle Eingaben ein Unternehmen von öffentlichem Interesse nach § 189a Z 1 UGB (`z6_ist_oeffentliches_interesse29`).
  * § 30g nutzt `UGB.AbschlusspruefungUnabhaengigkeit` und `UGB.RechnungslegungBegriffe`.
* **`Pruefungen.Gesellschaftsvertrag`:** Die Folge ‚nur im Innenverhältnis‘ stimmt mit § 20 überein (`pruefung_abgleich20`).
* **`Anmeldung9`:** § 25 Abs 7 rechnet wie § 10 Abs 6 (`verjaehrung25_wie_10`).
* §§ 21 bis 24a, 30a bis 30f und 30g bildet kein älteres Modul ab.

## Mutationstest

`tools/mutiere.py`, Verzeichnisse unter `~/scratch/mut/gmbhg/`. Die Teilläufe liefen mit `-j 1`, der Nachlauf mit `-j 2`.

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Vertretung18` | 75 | 61 | 58 | 3 | 14 |
| `Pflichten21` | 166 | 132 | 128 | 4 | 34 |
| `Haftung25` | 176 | 141 | 134 | 7 | 35 |
| `Aufsichtsrat29` | 194 | 174 | 166 | 8 | 20 |
| `Aufsichtsrat30a` | 322 | 284 | 277 | 7 | 38 |
| `Ausschuesse30g` | 196 | 171 | 164 | 7 | 25 |
| `Aufsichtsrat30h` | 271 | 218 | 215 | 3 | 53 |
| `Aufsichtsrat30k` | 145 | 123 | 112 | 11 | 22 |

* **Überlebende:** Alle sind gleichwertig. Die meisten vertauschen die Operanden der kommutativen `Wertung.und` und `Wertung.oder`. Dazu kommen Grenzen, die wegen der `Nat`-Subtraktion dasselbe ergeben. Die Begründung steht je Modul im Kopf. In `Aufsichtsrat30k` sind von den 11 Überlebenden zwei nicht gleichwertig. Sätze, die später ergänzt wurden, töten sie (`pruefen30k_cg_und_zahlung`, `verjaehrung33_werktag`); das ist nur als Handmutant an der ergänzten Datei geprüft, nicht im ganzen Lauf.
* **Nachlauf nach der Zusammenführung (`-j 2`, `--def`):**
  * `zeichnungsbefugt18`: 3 Mutanten, alle getötet.
  * `sorgfaltsgemaess33`, `verjaehrungsende33`, `klageRechtzeitig33`: 12 Mutanten, davon 8 gültig, 7 getötet und 1 gleichwertig überlebt.
  * `verjaehrungsendeGesellschaft30f`, `verjaehrt30f` und `verjaehrungsende33` haben keinen gültigen Werkzeug-Mutanten, weil sie nur weiterreichen. Dafür gibt es zehn Handmutanten: fester Rahmen `abgb903`, `art5` oder `keine`; Beginn ein Jahr später; fester Kalender; `Wertung.nicht` weggelassen. Alle sind durch einen `decide`-Satz getötet.
* Die Handmutanten der Teilläufe stehen je Modul im Abschnitt „Mutationstest“.

## Einzelprüfungen (kein Gate)

* `lake build --wfail` der acht Module: erfolgreich. Für den API-Index lief zusätzlich `lake build AustrianLawLean` in der eigenen Build-Kopie (nur neue Module und Wurzelmodul zu bauen).
* `tools/zitate.py` über die acht Module: OK. `tools/hinweise.py`: siehe oben.
* `tools/integrieren.py --eintraege`, dann `tools/ris.py stand --hash-nachtragen --gesetz GmbHG`: 30 Bestimmungen, 27 neu, 36 unverändert, 0 abweichend, 0 Fehler.
* **`stand/AktG-10002070.json`:** Diese Datei liegt außerhalb der vereinbarten Pfade. `Pflichten21` zitiert § 260 AktG (`NOR40109419`), und `verify/check_sources.sh` verlangt jede zitierte Dokumentnummer im Stand. Deshalb gibt es einen neuen Eintrag für § 260. Angelegt ist er mit `integrieren.stand_mergen`, weil `--eintraege` nur eine Gesetzesnummer je Modul kennt; den Hash hat `ris.py stand --hash-nachtragen --gesetz AktG` nachgetragen. Bei § 86 AktG ist nur `Aufsichtsrat29` in `dateien` dazugekommen. Danach `verify/check_sources.sh`: Exit 0.
* `tools/module_erzeugen.py` und `--pruefen`: OK (2856 Module).
* `verify/richtlinien_gate.py`: 0 Fehler.
* **`verify/zitate_gate.py`:** lokal Exit 1, aber kein Treffer in einem der acht neuen Module. Die Fehlzitate (1822, Bestand 1581) liegen in älteren Dateien anderer Gesetze und in `GmbHG/GesellschafterGeschaeftsfuehrer`. Sie kommen daher, dass der eigene RIS-Zwischenspeicher dieses Klons unvollständig ist. In Paket 1 lief das Gate mit Exit 0; der Unterschied ist nicht weiter untersucht.
* Lokale Linkprüfung (`verify/ApiIndex.lean`, `site/build.py --check-only --api-index …`): Exit 0. Die zwei Warnungen betreffen BPGG.
* Satznamen sind projektweit eindeutig (per Skript geprüft). Es gibt keine verbotenen Konstrukte (`sorry`, `axiom`, `native_decide`) und keine Zählsätze.
* Geändert sind:
  * `AustrianLawLean/GmbHG/` (acht neue Dateien)
  * `stand/GmbHG-10001720.json`, `stand/AktG-10002070.json` (siehe oben)
  * `AustrianLawLean.lean` und `site/module.md` (über `tools/module_erzeugen.py`)
  * `reviews/`

  `PLAN.md` und `Grundlagen/` sind nicht angefasst; von den bestehenden Modulen nach dem Review nur `GmbHG/Organe.lean`.

## Offen und nicht geprüft

* **Gate und Vollbau: nicht gelaufen** (nicht verlangt).
* **Kein unabhängiges Review.** Die Module der Teil-Agenten hat der Hauptagent durchgesehen und an den Nahtstellen geändert, aber nicht Zeile für Zeile gegen den Text gelesen.
* **Mutationszahlen:** Die Zahlen der Tabelle stammen aus den Teilläufen vor der Zusammenführung. Nach den Änderungen an den Fristen ist nur der Nachlauf über die geänderten Definitionen gelaufen, kein ganzer Lauf.
* **§ 30k Abs 2:** Laut RIS-Vermerk konnte Art. 4 Z 6 NaBeG nicht eingearbeitet werden; die Fassung danach verlangt mehr Konzernunterlagen. `berichtVollstaendig30k` rechnet beide Fassungen und gibt `offen`, wo sie auseinandergehen. Ab wann welche Fassung gilt, ist nicht modelliert.
* RS0121278 ist nur mit dem ersten Satz zitiert; den zweiten Satz (anders bezeichnetes Gremium) gibt der Kopf von `Aufsichtsrat29` in eigenen Worten wieder.
* Die Fassungsgeschichte der älteren Rechtssätze ist nicht geprüft. VwGH und VfGH sind nicht abgefragt. Bei Paragraphen mit mehr als zehn Treffern ist nur ein Ausschnitt gelesen.
* Handmutanten liegen unter `~/scratch/mut/gmbhg/`, nicht im Repository.

## Vorschläge außerhalb des Pakets

* Wie in Paket 1 bleibt der Umzug von `Ausgang` nach `Grundlagen` außerhalb dieses Pakets.

## Review und Fix

Grundlage: Review im PR (#1179, Kommentar vom 19. 12. 2026, Bericht in `reviews/2026-12-19-gmbhg-paket-2-review.md`), Befunde 1 bis 10 (Nummern der Kurzliste im Kommentar). Umgesetzt als Fix-Commit auf `gmbhg-paket-2`; kein Gate, kein Vollbau.

| Befund | Umsetzung |
|---|---|
| 1. `Organe.sorgfalt`, drittes Merkmal des § 25 Abs 1a | `Handlung.unternehmerischeEntscheidung` hat das dritte Bool `zumWohl`; der sichere Hafen verlangt alle drei Merkmale. `ausschuettung_nie_sorgfaltsgemaess` rechnet den Fall ohne das Merkmal mit (`offenNachAbs1`). `organe_abgleich_hafen25` und `sorgfalt33_abgleich_organe` gelten jetzt für alle drei Bool; `sorgfalt33_abweichung_organe` heißt `sorgfalt33_ohne_wohl_wie_organe` und zeigt die Übereinstimmung. Aufrufer: nur `Haftung25` und `Aufsichtsrat30k` (`grep`); `Geschaeftsfuehrer15`, `Vertretung18`, `Pruefungen/Gesellschaftsvertrag` importieren `Organe` und bauen unverändert mit `--wfail`. |
| 2. § 30f Abs 2 auch für Dritte | `verjaehrt30f` nimmt `Haftung25.Glaeubiger26` und den Sachverhalt nach § 1489 ABGB und rechnet über `Haftung25.klageRechtzeitig26` (Gesellschaft: fünf Jahre ab Anmeldung; Dritter: § 1489 ABGB). Der falsche Kopfsatz („§ 1489 ABGB ist im Projekt nicht modelliert“) ist ersetzt. `verjaehrung30f_feiertag` rechnet beide Gläubiger. |
| 3. § 25 Abs 4, Schaden | `haftungAbs4_25` hat die Wertung `schaden`; ohne Zustimmung gibt es `folgeWenn schaden` statt `besteht`. |
| 4. § 28 Abs 2, „nur durch sämtliche“ | `prokuraBestellung28` ist eine notwendige Bedingung: fehlt einer, `ausgeschlossen`; wirken alle mit, ‚nicht geregelt‘. `prokura28_wie_gesamtvertretung` zeigt jetzt: ausgeschlossen genau dort, wo `Organe.wirksamVertreten .gesamt` unwirksam ist. |
| 5. § 30 Satz 3 mit § 86 Abs 9 Satz 3 AktG | `getrennt30` nimmt das Aufrechterhalten des Widerspruchs je Seite und den vereinbarten Verzicht als Wertungen. Neuer Satz `verzicht30_widerspruch`: Ein Verzicht nimmt auch dem rechtzeitigen Widerspruch die Wirkung (für alle Eingaben). |
| 6. § 30b Abs 1 Satz 4, „Diese Vorschrift“ | Lesart `Bezug30b` (`nurSatz3`, `satz2und3`), `abgesonderteWahlNach30b` je Lesart, `abgesonderteWahl30b` beide zusammen: Mit einem Minderheitsmitglied im Aufsichtsrat ist das Verlangen nach Satz 2 `offen`. Satz 3 ist nach beiden Lesarten gesperrt. Neu: `abgesondert30b_nurSatz3_ohne_minderheit`. |
| 7. `fristvereinbarung25` | Vergleich mit dem rechnerischen und dem spätesten verschobenen Ende (`fuenfJahreAb25`): davor `ausgeschlossen`, dazwischen `offen`, danach ‚nicht geregelt‘. `fristvereinbarung25_grenze` zeigt den Sonntagsfall (2. 3. 2031: `offen`) und einen Werktag. |
| 8. Fristen einheitlich | Rahmen: § 24 Abs 4 rechnet jetzt wie § 25 Abs 6, § 26, § 30f und § 33 mit `Regel.abgb903` und `Regel.art5` (RS0088260 nennt sie eine Verjährungsfrist, RS0017550). Klage vor dem Beginn: `none` in allen fünf (`klageRechtzeitig25`, `klageRechtzeitig26`, `verjaehrt30f`, `rechtzeitig24`, `klageRechtzeitig33`); `klageRechtzeitig33` reicht an `klageRechtzeitig25` weiter. Die Linie steht in den Köpfen von `Haftung25` und `Pflichten21`. |
| 9. Reichweite RS0059863 | Doc-Kommentare von `Fakultativ29` und `gesetzlicheRegelnNach29` und das Modell der Spannung nennen die Ausweitung auf alle gesetzlichen Regeln eine Analogie; für §§ 32 und 33 selbst gilt `Aufsichtsrat30k.anwendbarNach3233`. |
| 10. Zählrest und Mutantenliste | `.length = 9` in `pruefen30k_beispiele` entfernt. In `Aufsichtsrat30k` stehen `wortlaut_wie_2002_3233` und `beide33_symmetrisch` unter den Sätzen ohne brechenden Mutanten (4 von 35), in `Aufsichtsrat30a` `verjaehrung30f_feiertag` (2 von 31). |

**Prüfungen nach dem Fix:**

* `lake build --wfail` der acht Module, von `Organe` und aller Module, die die geänderten importieren (`Geschaeftsfuehrer15`, `Pruefungen/Gesellschaftsvertrag`): erfolgreich.
* `stellen.py --streng` über die acht Module: 93/93 Absätze, 196/196 Sätze, 0 Fehler. `zitate.py` und `hinweise.py` über die geänderten Dateien: OK, 0/0.
* `module_erzeugen.py --pruefen` und `check_sources.sh`: OK; Bool- und Option-Voreinstellungen unverändert (1457 / 185).
* **Mutation, `-j 2`, `--def` über die geänderten Definitionen** (`~/scratch/mut/gmbhg/p2review`):

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Organe` (`sorgfalt`) | 10 | 10 | 10 | 0 | 0 |
| `Haftung25` | 50 | 34 | 29 | 5 | 16 |
| `Pflichten21` | 13 | 6 | 5 | 1 | 7 |
| `Aufsichtsrat29` (`getrennt30`) | 8 | 7 | 5 | 2 | 1 |
| `Aufsichtsrat30a` | 30 | 24 | 23 | 1 | 6 |
| `Aufsichtsrat30k` (`klageRechtzeitig33`) | 1 | 1 | 1 | 0 | 0 |

  Gleichwertig überlebt: vertauschte `Wertung.oder` in `getrennt30`, `verjaehrungsende25` statt `fuenfJahreAb25` (gleicher Rumpf) und das Minderheitsmitglied in der Lesart `nurSatz3` (bewiesen). Nicht gleichwertig überlebt haben `≤` statt `<` bei der Klage am Tag des Beginns, in `klageRechtzeitig26` (zweimal) und in `rechtzeitig24`. Die ergänzten Zeilen (Klage am selben Tag rechtzeitig) töten sie. Das ist mit fünf Handmutanten geprüft, dazu die beiden Grenzen von `fristvereinbarung25`. Die Abschnitte „Mutationstest“ der Köpfe nennen das.
* **Nicht gelaufen:** kein Gate, kein Vollbau, kein ganzer Mutationslauf über die Module nach dem Fix. `Organe` hat keinen Abschnitt „Mutationstest“; der Lauf über `sorgfalt` steht nur hier.


## Gate (19. Dezember 2026)

Volles Gate nach dem Fix f2514f02 (main hineingemergt): alle Spalten grün, neg übersprungen (keine Änderung am Prüfcode). Den Fix hat der Hauptagent an den Kernstellen gegen die Befunde gelesen; kein zweites Review.
