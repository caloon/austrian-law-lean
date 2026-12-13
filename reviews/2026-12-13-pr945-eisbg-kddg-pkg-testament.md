# Review PR #945 (caterpillr): Allaussagen statt Einzelwerte, EisbKrV Verhalten an Eisenbahnkreuzungen, KDD-G § 6, PKG Ertrag, ABGB Testament (Widerruf)

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den vier Reviews des Autors
(`reviews/2026-12-13-eisbg-*`, `…kddg-*`, `…pkg-ertrag-*`, `…testament-widerruf-*`; zur Kenntnis genommen, nicht übernommen).
Stand: Branch `pr945` (Merge von `main`, kein Konflikt), Unterschied `git diff main...pr945 -- AustrianLawLean site stand.json`:
`EisbG/VerhaltenAllaussagen.lean`, `KDDG/StrafenAllaussagen.lean`, `PKG/ErtragAllaussagen.lean`, `Fragen/EisenbahnkreuzungAllgemein.lean`, `Fragen/PensionskasseErtrag.lean` neu;
`ABGB/TestamentWiderruf.lean` (Abschnitt »Allaussagen«), `Fragen/Digitales.lean`, `Fragen/Testament.lean` ergänzt; `AustrianLawLean.lean`, `site/build.py` (`FRAGEN_GRUPPE`: `PensionskasseErtrag`, `EisenbahnkreuzungAllgemein`), `site/module.md`.
Gesetzestext und Rechtsprechung frisch aus dem RIS (`tools/ris.py`): EisbKrV §§ 96, 97, 99, 102, VwGH Ra 2022/03/0229 (Volltext gelesen); KDD-G § 6, § 10; PKG § 2, § 12a, § 24;
ABGB §§ 584, 713, 714, 717 bis 719, 721 bis 724, Rechtssätze RS0012766, RS0012770, RS0012774, RS0153228, RS0120603 (12 Treffer zu § 721).

## Gesamturteil

**Committen: ja**, mit den unten genannten Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, zwei der Klasse 3, mehrere der Klasse 4, alle bearbeitet, ganzes Gate grün). Die neuen Sätze sind echte Allaussagen
(Beweise durch `cases`, `simp`, `omega`, `rfl`; `decide` nur in `example` und in den Fragen), Annahmen und Lesarten sind benannt, die Zahlen stimmen mit dem RIS-Text. Keine bestehende Definition ist geändert:
die zwei entfernten Zeilen des Unterschieds stehen in `site/build.py` (Zeile `FRAGEN_GRUPPE` mit zwei neuen Einträgen umbrochen) und `site/module.md` (Zeile `TestamentWiderruf` um vier Namen erweitert); unter `AustrianLawLean/`
wird keine Zeile entfernt oder geändert. Kein neues `structure`, keine Bool-Voreinstellung (Ratchet 1 457 von 1 457), kein `sorry`, `axiom`, `native_decide`.
Mutationstest: alle echten Lücken geschlossen (siehe unten). Beanstandet wurde, dass die Modelle an drei Stellen mehr zu sagen schienen, als der Stoff trägt (VwGH-Entscheidung, Widerrufswille, Irrtum); das ist jetzt gekennzeichnet, die Modelle bleiben (Issue-Kandidaten).

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 2 | gekennzeichnet (Modelle bleiben, Issue-Kandidaten) |
| 4 Kleinere Unschärfe | 3 Gruppen | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

* **EisbKrV §§ 96, 97, 99:** § 96 Abs 2 (Länge über 20 m, Höhe über 4,00 m bei Oberleitung) und Abs 3 stimmen mit `uebersetzen`. § 97 Abs 4 (Haltelinie, Andreaskreuz, Lichtzeichen, Schrankenbaum, Bewachung: 3 m) und Abs 5
  (über 7,5 t, Zugmaschinen, Fuhrwerke, Motorkarren: etwa 100 m) stimmen mit `haltepunkt` und `haltepflicht100m`; die Lesart, dass die Gewichtsgrenze nicht für Zugmaschinen gilt, ist sprachlich vertretbar und steht schon im Altmodul.
  § 99 Abs 1 (Z 1 bis 9, Satz 2 Gelb) und Abs 2 (Z 1 bis 4: Gelb, rot blinkend, akustisch, rotierendes Warnsignal) stimmen mit `gebot` und `verlassenBeiZeichen`.
* **VwGH Ra 2022/03/0229 (Volltext):** Die Entscheidung hebt auf, weil das Verwaltungsgericht die Art der Sicherung verkannt hatte. Rn 14: die Richtigkeit »hänge zunächst von der Art der Sicherung ab«; Rn 16: entscheidungserheblich,
  wenn die Lichtzeichen nur rotes Blinklicht zeigen (Altanlagen nach § 8 Abs 5 und 6 EisbKrV 1961, beibehalten nach § 102 Abs 1 und 3 EisbKrV 2012 bis längstens 1. 9. 2034). Der Rechtssatz sagt allgemein »akustisch oder optisch«.
  Die Übertragung auf Gelb, rotierendes Warnsignal und akustisches Zeichen ist daher eine Lesart (siehe 3.1).
* **KDD-G § 6 Abs 1, 2 (Satz 2, 3), 5, 6, § 10 Abs 1:** Wortlaut und Zahlen stimmen (Höchststrafe, Zwangsgeld 5 Prozent des Tagesumsatzes je Tag, Zählung der Tage, Abrundung); keine Rechtsprechung (VwGH, VfGH, BVwG) vorhanden.
  Nachgerechnet: `hoechststrafe_scharf` (6 u/100 ≤ 6 (u/100) + 5, Beispiel 199 mit 1/11), `zwangsgeld_ganzes_jahr`, `zwangsgeld_gegen_tageweise` (d f₁ ≤ f_d < d f₁ + d), `zwangsgeld_teilen`, Beispielwert
  498 633 879,78 Euro bei 365 und 366 Tagen; `kopl_g_letzter_tag` ist als Lesart (»gleichzeitig«) ausgewiesen. Richtung und Rundung überall richtig.
* **PKG § 2 Abs 1 Satz 5, Abs 2, 3, § 12a Abs 1 Z 3, 4, Abs 2, § 24 Abs 4:** Satzzählung nachgezählt (Satz 5: leistungsorientiert und Nachschuss), alle Verweise stimmen. Richtungen: `fehlbetrag_mono_ertrag`, `fehlbetrag_mono_rendite`,
  `kein_fehlbetrag_gdw` (Int-Division als Aufrundung), `fehlbetrag_gdw_aufzinsung`, `zuschuss_*`, `wechsel_zulaessig_gdw`, `sollwert_gdw` (v ≤ 10 s ∧ 5 s ≤ v), `sollwert_vorhanden_gdw` richtig.
  Die Lesart »(Rendite : 2) − 0,75« ist vom Autor ausgewiesen; sekundäre Quellen (FMA-Beschreibung) stützen »Hälfte des Durchschnitts minus 0,75 Prozentpunkte«, die FMA-Seite selbst war nicht abrufbar (HTTP 403), also nur sekundär bestätigt.
  Das Wiederaufleben der Garantie bei Säumnis auch mit Vereinbarung ist als Lesart ausgewiesen.
* **ABGB §§ 713, 714, 717 bis 719, 721 bis 724, 584 Abs 2:** Wortlaut und Modell stimmen. Die zwei Rechtssatz-Zitate im Kopf (RS0012766, RS0012770) stehen wörtlich im RIS; `zitate.py` meldet nur zwei Zeilenumbruch-Fehlalarme,
  identisch auf `main`. Neue Rechtssätze zu § 721 siehe 3.2.

## Achse 2: Prosa gegen Lean-Satz

Alle neuen Sätze sind echte Allaussagen über das Modell und beweisen, was die Prosa sagt; schwache oder nur definitionsentfaltende Sätze (`gebot_auf_kreuzung`, `termin_gleich_gemeinschaft` durch `rfl`, `durchrechnung_ganze_jahre`)
sind als »ausgewiesen« gekennzeichnet. `aufhebung_fortbestand_nie_mehr` ist fast leer, aber ehrlich benannt. Die Zählungen im Text stimmen (22 Sätze EisbG, 13 Sätze und 3 Beispiele Testament). `decide` steht nur in `example` und in den Fragen.
Kernlogik: `python3 verify/kernlogik.py` Exit 0, 1 457 von 1 457, 0 harte Verstöße, eine bekannte Warnung (`KMG/Prospektverfahren.lean:169`, nicht aus diesem PR).

## Klasse 3

### 3.1 VwGH Ra 2022/03/0229: Art der Sicherung (behoben: gekennzeichnet)

Das Modell und die Sätze lesen das Nicht-mehr-Anhalten-Können bei jedem ersten Zeichen (Gelb, rot blinkend, akustisch, rotierend) als erheblich. Die Entscheidung trägt das nur für Altanlagen, deren Lichtzeichen allein rot blinken
(§ 102 Abs 3 EisbKrV 2012, bis 1. 9. 2034); das war weder im Modell noch in den Sätzen noch in der Frage `frage_rot_blinkend` zu sehen. Geändert (Arbeitsbaum): neuer Abschnitt »Rechtsprechung« im Kopf von
`EisbG/VerhaltenAllaussagen.lean` (Rn 14 bis 17, Übertragung ist Lesart, Annahme 6, Gelb regelt § 99 Abs 1 Satz 2), und die Antwort in `Fragen/EisenbahnkreuzungAllgemein.lean` sagt, dass der VwGH es für eine Anlage entschieden hat, bei der nur das rote Blinklicht
Halt gebietet. Das Modell bleibt (Issue-Kandidat 1).

### 3.2 ABGB Widerruf durch Zerstören: Widerrufswille und Irrtum (behoben: gekennzeichnet)

`widerruft_zerstoerung_gdw` und die Fragen lasen sich, als sei jede Zerstörung durch den Testierenden ein Widerruf. Der OGH verlangt konkludenten Widerruf nur bei unzweideutigem Schluss auf das Außerkraftsetzen (RS0012774), wendet die
Irrtumsregeln der §§ 570 bis 572 auch auf den Widerruf an (RS0153228, 2 Ob 111/26a, 15. 9. 2026) und lässt bei Vernichtung nur eines von zwei Originalen den Widerruf zu, wenn der Wille klar auf Vernichtung gerichtet war und die zweite Vernichtung
nur aus Irrtum unterblieb (RS0120603, 4 Ob 17/06p; Ausnahme zu § 721 Satz 2). Geändert (Arbeitsbaum): Rechtsprechungsblock und »Annahmen« im Kopf von `ABGB/TestamentWiderruf.lean` (ohne neue wörtliche Zitate, daher kein neuer `zitate.py`-Alarm), Docstring von
`widerruft_zerstoerung_gdw` (»Im Modell wirkt …«, Widerrufswille und Irrtum werden nicht modelliert), `frage_eine_von_zwei_urkunden` (RS0120603 als Ausnahme, »im Modell widerrufen«) und `frage_zweites_testament_zerrissen` in `Fragen/Testament.lean`.
Die Spannung zwischen RS0012766 (1956) und § 713 Abs 2 neu (nur Testament über die gesamte Verlassenschaft hebt das Kodizill im Zweifel auf) steht schon im Kopf (Abs 2 bleibt im Wortlaut); kein Fund.

## Klasse 4

1. **Anführungszeichen:** `„…“` stand an mehreren Stellen für Modellbegriffe (»(Rendite : 2) − 0,75«, »(Rendite − 0,75) : 2«, »zweifach«, »kein Fehlbetrag«, »keinen Fehlbetrag«, »Nicht modelliert«, Abschnitt »Allaussagen«). Auf »…« umgestellt in
   `PKG/ErtragAllaussagen.lean`, `KDDG/StrafenAllaussagen.lean`, `ABGB/TestamentWiderruf.lean`. Normauszüge („je nachdem, was sie zuerst erreichen“, „im Zweifel“, „jährlich“) bleiben in „…“.
2. **Definitionslücke `verlassenBeiZeichen` / `istSignal` (EisbG):** Mutanten (rot blinkend und akustisch nach `false`; rotierendes Warnsignal und akustisch als Nicht-Signal; fünf Nicht-Signale als Signal) überlebten, weil
   `rechtsprechung_weicht_ab_gdw` über `istSignal` quantifiziert und `gebot_auf_kreuzung` durch Entfalten bewiesen ist. Geschlossen durch zwei neue Sätze in `EisbG/VerhaltenAllaussagen.lean`:
   `gebot_auf_kreuzung_verlassen_gdw` (das Gebot »Kreuzung rasch verlassen« gilt bei erstem Zeichen z genau dann, wenn z Gelb, rot blinkend, akustisch oder rotierendes Warnsignal ist) und `rechtsprechung_erstes_signal_gdw`
   (die Rechtsprechungs-Lesart gebietet Weiterfahren genau bei Gelb, Rot, rot blinkend, rotierend, akustisch; die sechs Nicht-Signale stehen im Docstring). Beide durch `cases z <;> simp`, im Kopf unter »Was bewiesen ist« erwähnt.
3. **Fragen-Texte** `frage_rot_blinkend` und Testament-Antworten: Hinweise auf Lesart/Nichtmodelliertes ergänzt (siehe 3.1, 3.2).

## Mutationstest

Kopien im Scratchpad, Lean nur über `tools/begrenzt.sh` (5 GB). Kontrolllauf je Modul grün (Exit 0). Mechanische Mutanten (`mech.py`: Zahlen ±1, ≤/<, ∧/∨, &&/||, true/false, +/−; nur in `def`, Satzaussagen und `example` außerhalb von Beweisen),
dazu Hand-Mutanten (Konstruktoren vertauscht, Konjunkte weggelassen) und Mutanten in den Abhängigkeiten (Overlay-olean).

| Modul (mit Altmodul) | mechanisch getötet / gesamt | davon nur PR-Teil | Hand-Mutanten |
|---|---|---|---|
| EisbG (`Verhalten` + `VerhaltenAllaussagen`) | 321 / 567 | 164 / 296 | 50, davon 49 getötet (nach den zwei neuen Sätzen) |
| KDDG (`Strafen` + `StrafenAllaussagen`) | 337 / 422 | 261 / 338 | 21 + 3 (`euro`) = 24 / 24 |
| PKG (`Ertrag` + `ErtragAllaussagen`) | 424 / 725 | 245 / 418 | 31 von 32 |
| ABGB (`TestamentWiderruf`) | 152 / 211 | 73 / 89 | 32 / 32 |
| Summe | 1 234 / 1 925 | 743 / 1 141 | 136 von 138 |

Abhängigkeiten (`Datum.le`, `lt`, `folgetag`, `schaltjahr`, `tageVorMonat`, `tageVorJahr`, `toTag`, Gemeinschaft `bis31Oktober`, `termin2027`, TestamentForm `nottestamentBesteht`, `Pruefung.istGueltig`): 31 von 31 getötet,
30 durch die eigenen Sätze der Abhängigkeit, einer (`ig_mangel`) erst durch `TestamentWiderruf`. Die zwei neuen EisbG-Sätze töten ihre eigenen Mutanten 4 von 4 und 7 von 7.

Überlebende (erklärt):
* **Plateau-Werte in `example` (EisbG 58 Zahlen und 28 Bool, KDDG 49, PKG 118):** Beispiele liegen auf einem Plateau (Gebot ändert sich bei 299 → 300 nicht, ±1 bei Tageszahl hält die Kette); die Schwellen selbst tötet jeweils ein Satz (EisbG: 3 m, 100 m, 7,5 t, 20 m, 4,00 m; KDDG: 5 Prozent, 6 Prozent, 365/366; PKG: 150 Basispunkte, 5 bis 10 Sekunden, Garantie).
  Kein überlebender Zahlenmutant in einer Satzaussage von KDDG, keiner in `def`-Zeilen von KDDG, PKG, ABGB.
* **Schwächende Mutanten (EisbG 46, KDDG 24, PKG 49, ABGB 6):** ∧ → ∨ oder ≤ → < in Hypothesen machen den Satz schwächer, nicht falsch; sie sind vom Satz nicht unterscheidbar, weil die Aussage dann noch wahr bleibt (Beweis geht weiter).
  Die Fälle mit Wirkung sind durch Gegenbeispiele (`example`) gedeckt.
* **KDDG vier `+`/`−`-Mutanten in `rtr`-Aussagen:** bleiben wahr (schwächer).
* **EisbG `sig_gelb`** (Gelb als Nicht-Signal): äquivalenter Mutant, das Gebot bei Gelb ist schon Weiterfahren.
* **PKG `z_ohne_lt`** (Weglassen von `neuCent < garantiertCent`): äquivalent, die Nat-Subtraktion beschneidet auf 0.
* **ABGB:** 7 Bool, 3 Zahlen, in `example` auf Plateau.

## Gate

Mit Exit-Code (kein `| tail` als Fehlerprüfung), Lauf nach allen Änderungen:
`tools/begrenzt.sh lake build AustrianLawLean --wfail` Exit 0 (zweiter Lauf nach den letzten Textänderungen ebenfalls 0), `verify/check_sources.sh` 0, `lake env lean verify/Axioms.lean` 0, `python3 verify/test_ris.py` 0,
`verify/check_snapshots.sh` 0, `verify/check_links.sh` 0 (auch nach den letzten Änderungen), `python3 verify/kernlogik.py` 0 (1 457 von 1 457), `verify/check_seitengroesse.sh` 0 (`site/befunde.md`, `site/faelle.md` unverändert),
`tools/dot_export.sh --pruefen` 0. `python3 tools/zitate.py` auf den sechs geänderten Dateien: nur die zwei alten Zeilenumbruch-Fehlalarme in `ABGB/TestamentWiderruf.lean`, keine neuen.

## Geänderte Dateien

* `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean` (Abschnitt Rechtsprechung, zwei neue Sätze, Kopf)
* `AustrianLawLean/Fragen/EisenbahnkreuzungAllgemein.lean` (Antwort `frage_rot_blinkend`)
* `AustrianLawLean/ABGB/TestamentWiderruf.lean` (Rechtsprechung, Annahmen, Docstring, Anführungszeichen)
* `AustrianLawLean/Fragen/Testament.lean` (zwei Antworten)
* `AustrianLawLean/KDDG/StrafenAllaussagen.lean` (Anführungszeichen)
* `AustrianLawLean/PKG/ErtragAllaussagen.lean` (Anführungszeichen)
* `reviews/2026-12-13-pr945-eisbg-kddg-pkg-testament.md` (diese Datei)

Nicht angefasst: `site/befunde.md`, `site/faelle.md`, `PLAN.md`, `paper/`, `stand.json`. Die vier neuen Satznamen in `site/module.md` (Zeile EisbG) wären optional nachzutragen; nicht geschehen.

## Issue-Kandidaten

1. **Kommentar in #389** (EisbG: Rotlicht und Anhaltemöglichkeit, offen): Volltext Ra 2022/03/0229 Rn 14 bis 16 (Art der Sicherung, § 102 Abs 3 EisbKrV 2012, Altanlagen bis 1. 9. 2034); Übertragung auf Gelb, rotierendes Warnsignal und akustisches Zeichen ist Analogie, nicht entschieden. Kein neues Issue nötig.
2. **Neues Issue ABGB Widerruf durch Zerstören:** Widerrufswille und Irrtum (RS0012774, RS0153228, RS0120603) nicht modelliert; Modell sagt »Zerstörung ⇒ Widerruf«.
3. **PKG-Lesart (Rendite : 2) − 0,75** als offene Frage des Autors: sekundär gestützt (FMA-Beschreibung), Primärquelle der FMA nicht abrufbar; als Kommentar zu #467 oder neues Issue, falls Harald es will.
4. KDD-G Tagesumsatz und Rundung: offene Frage steht im Kopf, keine Rechtsprechung; kein Issue nötig.

## CORRECTIONS.md-Kandidat

keine (kein Fund der Klasse 1 oder 2).
