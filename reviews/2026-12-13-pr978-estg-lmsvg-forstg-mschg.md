# Review PR #978 (caterpillr): Allaussagen statt Einzelwerte (EStG § 33 Absetzbeträge, LMSVG-Valorisierung, ForstG Waldbegriff, MSchG § 10 Abs 1)

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den Reviews des Autors (`reviews/2026-12-13-allaussagen-estg-lmsvg-forstg-mschg-pr.md` und die vier Modul-Reviews des PR; zur Kenntnis genommen, nicht übernommen).
Stand: Branch `pr978` (mit `main` gemergt, kein Konflikt). Neu: `EStG/AbsetzbetraegeAllaussagen.lean`, `ForstG/WaldAllaussagen.lean`, `LMSVG/ValorisierungAllaussagen.lean`, `MSchG/SchutzfristenAllgemein.lean`, `Fragen/Absetzbetraege.lean`, `Fragen/WaldBegriff.lean`, fünf Reviews des Autors;
geändert `Fragen/Mutterschutz.lean` (+15), `Fragen/Lebensmittel.lean` (+23/−1), `AustrianLawLean.lean` (sechs Importe), `site/build.py` (ein Eintrag `WaldBegriff` in `FRAGEN_GRUPPE`), `site/module.md` (fünf Zeilen), `stand.json`.
Kein `sorry`, `axiom`, `native_decide` (`decide +kernel` nur in zwei Beispielsätzen und einer Frage zu Datumsrechnung), kein neues `structure` (`verify/kernlogik.py`: 1 457 von 1 457, 0 harte Verstöße, eine alte Warnung `KMG/Prospektverfahren.lean:169`).

Gesetzestext frisch aus dem RIS (`tools/ris.py`, Fassung 13. 12. 2026, für LMSVG auch `--datum 2027-01-02`): EStG § 33 (`NOR40279893`, Abs 4 bis 8 Wort für Wort gegen die Zahlen 2026), Inflationsanpassungsverordnung 2027 § 3 (`NOR40280617`, alle 22 Beträge gegen `betraege2027`),
LMSVG §§ 62, 64, 66 (heutige Fassungen `NOR40259018`, `NOR40240883`, `NOR40259019` und ab 1. 1. 2027 `NOR40279512`, `NOR40279513`, `NOR40279499`), ForstG §§ 1a, 4, 13 Abs 8 (`NOR40256546`, `NOR40054054`, `NOR40029310`), MSchG § 10 (`NOR40178133`) und § 15 Abs 4 (`NOR40255811`), ABGB § 902 (`NOR12018626`).
`python3 tools/zitate.py` auf alle sechs neuen Dateien: fünf sauber, `WaldAllaussagen.lean` mit vier Meldungen; alle vier einzeln gegen das RIS geprüft: keine ist ein Normzitat, es sind in „…“ gesetzte Ergebnisnamen des Modells (`.keinWald …`), die wie Wortlaut aussehen (Klasse 4, behoben).
Rechtsprechung: `ris.py judikatur "EStG 1988 §33" --gericht Vwgh` (132 Treffer, die ersten zehn: Familienbonus, DBA, Kinderabsetzbetrag; keiner zu Einschleifen oder Unterhaltsabsetzbetrag), Volltext „Verkehrsabsetzbetrag einschleifend“ (0), „Unterhaltsabsetzbetrag Teilzahlung“ (0),
„Pensionistenabsetzbetrag Einschleifregelung“ (1: Ro 2015/15/0010, Rechtssatz J01, gelesen: nennt die Einschleifregelung des Abs 6 nur als Gegensatz zur früheren Begrenzung in Abs 2, ändert nichts). Für ForstG, LMSVG und MSchG gelten die Abfragen in den Köpfen (Issue #99 für das Fristende), die ich nicht wiederholt habe.

## Gesamturteil

**Committen: ja**, mit den Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, zwei der Klasse 3, sieben der Klasse 4, alle bearbeitet, ganzes Gate grün).
Die Sätze sind echte Allaussagen (`omega`, `simp`, `cases`, `Nat.div_*`-Lemmata, Listenlemmata, Induktion über die Frist), `decide` nur in `example`, Beispielsätzen und Fragen. Die Sätze, die nur eine Definition entfalten (`*_gdw`, `schwelle_prozent`), sind in den Köpfen von `ValorisierungAllaussagen` und `WaldAllaussagen` als „ausgewiesen“ gekennzeichnet; `modul_gleich_tag` ist im Kopf ausdrücklich als innere Übereinstimmung zweier Formulierungen des Modells, nicht als unabhängige Bestätigung gegen das Gesetz bezeichnet (richtig so).
Zahlen, Richtungen und Rundung sind nachgerechnet: Einschleifen rundet den Abzug ab (Absetzbetrag auf), `runde_grenzen` stimmt mit „ab der Hälfte auf“ (Obergrenze mit Gleichheit), `50 · neu > 51 · Basis` ist „mehr als 2 %“, der Unterschied der Rundungen (10 Cent gegen 1 Cent) ist höchstens fünf Cent und wird mit 10,30 gegen 10,25 Euro erreicht.
Der Autor hat die Kindermehrbetrag-Sätze nach eigener Endprüfung entfernt; ich habe das gegen den Wortlaut nachgelesen (siehe Issue-Kandidat 1).
`git diff main` auf `Fragen/Lebensmittel.lean` und `Fragen/Mutterschutz.lean`: nur Zusatz (Lebensmittel: zwei neue Fragen mit `open … in`, ein Import, im Kopf der Seitentitel um „Valorisierung“ erweitert; Mutterschutz: eine neue Frage, ein Import); **kein bestehendes Ergebnis ändert sich**.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen / fehlender Vorbehalt | 2 | behoben (Vorbehalt nachgetragen) |
| 4 Kleinere Unschärfe | 7 | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

* **EStG § 33:** Alle Zahlen 2026 (612, 828, 273, 7 411; 38, 56, 75; 496, 853, 15 069, 16 056; 804, 19 761, 30 259; 2 720, 1 502, 24 616, 31 494, 1 020, 21 614; SV 496/750/804/723) stimmen mit `NOR40279893`; alle 2027-Werte mit § 3 der Verordnung. Das Einschleifen („gleichmäßig einschleifend … auf 496 Euro“ bzw. „auf null“) ist die Lesart des Altmoduls (Rundung nicht geregelt, Modell zugunsten des Steuerpflichtigen), im Kopf der Allaussagen als Annahme genannt.
  Unterhaltsabsetzbetrag Abs 4 Z 3 lit d („nur für jene Monate …, für die rechnerisch die volle Unterhaltsleistung erfüllt wurde“) stimmt mit `uabErfuellteMonate`; die Tilgungsreihenfolge im selben Satz berührt die Zahl der Monate nicht. SV-Rückerstattung: 55 % (Arbeitnehmer), 80 % (Pensionisten), Deckel, SV-Bonus, Begrenzung durch die negative Steuer (Z 5) stimmen; die Summe mit der Erstattung des Alleinverdienerabsetzbetrags ist im Kopf ausdrücklich als nicht bewiesen genannt (Z 5 begrenzt die Summe aller drei).
* **LMSVG:** „mehr als 2 %“, Zeitraum Juni des vorvergangenen bis Juni des vorangegangenen Jahres, Folgejahrsregel (Satz 2), „auf volle 10 Cent“ (bis 31. 12. 2026) und „auf zwei Kommastellen“ (ab 1. 1. 2027) kaufmännisch gerundet, Ausgangsbasis (Satz 4): alle drei Paragraphen wörtlich wie im Kopf des Ausgangsmoduls. § 62 hat bis 31. 12. 2026 keine Valorisierung (`NOR40259018` hat nur den Tarif ohne Abs 2). Bundestarif: „mehr als 1000 Großvieheinheiten … 150 000 Stück Geflügel … 250 Tonnen“ stimmt (Strikt-größer).
* **ForstG:** § 1a Abs 1 (1 000 m², 10 m), Abs 4 lit a (60 Jahre, drei Zehntel), Abs 5 (30 Jahre, nicht auf Waldboden, Meldung binnen 10 Jahren), § 4 Abs 1 Z 1 und 2 (zehn Jahre, fünf Zehntel, 3 m), Abs 2 und 3 (Hochlage: 500 Höhenmeter unter der natürlichen Baumgrenze) und § 13 Abs 8 (drei Wachstumsperioden, Pflanzenzahl, keine erkennbare Gefährdung) stimmen. § 4 Abs 1a legt nur eine „abweichende“ Bewuchshöhe fest, nicht ausdrücklich eine niedrigere; `naturverjuengung_mono` setzt `m2 ≤ m1` ausdrücklich voraus und sagt das im Kopf (kein Fund).
* **MSchG/ABGB:** § 10 Abs 1 („bis zum Ablauf von vier Monaten nach der Entbindung“) und § 902 Abs 2 ABGB (Ende am entsprechenden Tag, sonst letzter Tag des Monats) stimmen; die Zählung 31. Oktober gleich 28. Februar (29. im Schaltjahr) ist die richtige Lesart des Modells, die Gegenlesart steht als Issue #99 offen und ist im Kopf genannt.

## Achse 2: Prosa gegen Lean-Satz

Jede Behauptung im Kopf, in den Docstrings und den Fragen wurde gegen den Satz gelesen und an Zahlenbeispielen in beide Richtungen geprüft (`einschleifen` bei `x = unter`, `ober`, Rundung; `uabErfuellteMonate_grenzen` bei `g = 12 · m` und `12 · m − 1`; `runde_grenzen` bei Mitte; `fassung_gdw` am 31. 12. 2026 und 1. 1. 2027).
Kein Fund der Klassen 1 und 2. Schwächende Formulierungen, die der Autor selbst genannt hat („Aussage über das Modell“, „Annahme: Absetzbetrag allein, ohne Tarifsteuer“, „nicht bewiesen“), stimmen mit dem Beweisten überein.

## Klasse 3

### 3.1 MSchG: Kündigungsschutz bei Karenz fehlt als Vorbehalt (behoben)

`SchutzfristenAllgemein` und die Frage `frage_schutzende_februar` sagen „der Schutz endet am 28. Februar 2027“. Wird Karenz in Anspruch genommen, „erstreckt sich der Kündigungs- und Entlassungsschutz nach den §§ 10 und 12 bis zum Ablauf von vier Wochen nach Beendigung der Karenz“ (§ 15 Abs 4 MSchG, `NOR40255811`).
Der Satz über das Ende gilt also nur ohne Karenz. Das Ausgangsmodul führt „Kündigungsschutz bei Karenz“ unter „Nicht modelliert“, die neue Frage und der neue Kopf nannten es nicht. Nachgetragen im Kopf (`## Nicht modelliert`, mit wörtlichem Zitat) und in der Antwort der Frage.

### 3.2 LMSVG: „Gebühr für Kontrollen“ in den Fragen (behoben)

`frage_valorisierung_zwei_prozent` sprach von „der Gebühr für Kontrollen (§ 64 Abs 6 LMSVG)“. § 64 Abs 6 betrifft nur die Gebühren nach Abs 4, also die bundesweit durch Verordnung festgesetzten Gebühren für Schlachttier- und Fleischuntersuchung in Großbetrieben (Bundestarif); die Gebühren nach Abs 1 sind Landes(Gemeinde)abgaben ohne diese Valorisierung.
Die Frage nennt jetzt die Gebühr für die Schlachttier- und Fleischuntersuchung in einem Großbetrieb (§ 64 Abs 4 und 6); `frage_valorisierung_rundung_2027` nennt § 64 Abs 6 oder § 66 Abs 2 als Grundlage.

## Klasse 4

1. `stand.json`: `dateien` fehlten bei sechs Einträgen: `ValorisierungAllaussagen` bei LMSVG §§ 62, 64, 66 und 95 (`NOR40259018`, `NOR40240883`, `NOR40259019`, `NOR40279515`), `AbsetzbetraegeAllaussagen` bei der Inflationsanpassungsverordnung 2027 § 3 (`NOR40280617`; im Kopf zitiert), `SchutzfristenAllgemein` bei ABGB § 902 (`NOR12018626`). Nachgetragen (sortiert); die vier PR-Einträge (EStG § 33, ForstG §§ 1a und 4, MSchG § 10) stimmen.
2. `WaldAllaussagen.lean`: vier in „…“ gesetzte Ergebnisnamen des Modells („kein Wald wegen einer Ausnahme“ usw.) sahen wie Normzitate aus (Alarme von `zitate.py`); ersetzt durch die Namen in Code-Schrift (`.keinWald …`, `.keinWaldMindestmassOderBewuchs`).
3. `WaldAllaussagen.lean`, Befund „Wald heißt …“: Hinweis ergänzt, dass die Flächen nach § 1a Abs 2 und 3 (vorübergehend vermindert, dauernd unbestockt mit forstbetrieblichem Zusammenhang), die auch Wald sind, nicht modelliert sind (stand sonst nur über den Verweis „wie in `ForstG.Wald`“).
4. `ValorisierungAllaussagen.lean`, `basis_wandert_betrag_bleibt`: Der Befund sagte „die Fassung bis 2026 rundet auf zehn Cent zurück“; auch ab 2027 (Einheit ein Cent) bleiben 10,21 Cent bei zehn Cent. Satz um die Fassung ab 2027 ergänzt, Prosa „beide Fassungen“.
5. `AbsetzbetraegeAllaussagen.lean`, Beispiel Verkehrsabsetzbetrag: ohne Dienstverhältnis steht nichts zu; im Docstring nachgetragen (Beispiel dazu unter „Neue Sätze und Beispiele“).
6. `Fragen/Mutterschutz.lean`: Antwort sagt jetzt „am 1. März nein, wenn keine Karenz in Anspruch genommen wird“ (siehe 3.1).
7. `LMSVG/ValorisierungAllaussagen.lean`, Kopf: `regel_p62_nach_jahr` lässt das Jahr 2017 „außen vor“; die Grenze 25. April 2017 war dadurch nirgends beidseitig abgesichert (Mutationstest, siehe unten); Beispiel ergänzt.

Bewusst nicht geändert: Der Kopf von `WaldAllaussagen` zitiert § 4 Abs 1a nicht; die Zahl der Lesarten ist im Kopf klar genannt („der Wortlaut des Abs 1a ist hier nicht zitiert, der Satz setzt nur `m2 ≤ m1` voraus“).

## Neue Sätze und Beispiele (Lücken der Mutationstests)

* `EStG/AbsetzbetraegeAllaussagen.lean`: `example` zu den Zweigen (Verkehrsabsetzbetrag 2026 im Zuschlagsbereich 89 877 Cent bei 25 000 Euro, Obergrenze 30 259 Euro mit 49 601 gegen 49 600 Cent, Pendler 2027 mit 155 529 Cent, ohne Dienstverhältnis 0; Pensionistenabsetzbetrag erhöht 150 200 Cent bei Partnereinkünften bis einschließlich 2 720 Euro, einfach 71 008 Cent bei 2 721 Euro, bei Anspruch auf den Alleinverdienerabsetzbetrag und bei fehlender Verheiratung, 76 302 Cent bei 28 000 Euro, ohne Pension und mit Dienstverhältnis 0, einfach 2027 43 480 Cent);
  `example` für `vab_nie_mehr_verlust_als_mehreinkommen` und `pab_nie_mehr_verlust_als_mehreinkommen` mit den Werten 2027 (Instanzen der Sätze); `example` zur SV-Rückerstattung (Prozentsatz 55 und 80 bindet, Deckel 723 Euro bindet). Sie töten die Mutanten im erhöhten Zweig des Pensionistenabsetzbetrags (`100 · pabErhoeht`, `≤` gegen `<` bei der Partnergrenze), im Zuschlagsbereich des Verkehrsabsetzbetrags, bei `if !dienstverhaeltnis then 0`, die `∨ → ∧`-Mutante der Voraussetzung `b = betraege2026 ∨ b = betraege2027` und die Prozentmutanten.
* `LMSVG/ValorisierungAllaussagen.lean`: `example` zur Grenze des Jahres 2017 für § 62 (1. 1., 24. 4., 25. 4., 31. 12. 2017); tötet die Mutanten `4 → 5` und `25 → 26` im Stichtag 25. April 2017 von `valorisierungsregel`. `basis_wandert_betrag_bleibt` um die Fassung ab 2027 erweitert.

## Mutationstest

Kopien im Scratchpad (`/tmp/claude-1000/-home-hsy-p-austrian-law-lean/27ecc629-fd1a-4d6b-8c31-00359541f4a5/scratchpad/pr978`, `base_{E,L,F,M}.lean`: Altmodul, Allaussagen und Fragen zu einer Datei zusammengesetzt, Mutanten `mut_*/m*.lean`), Lean nur über `tools/begrenzt.sh` (5 GB, `-M 2048` je Mutant), Kontrolllauf je Datei Exit 0, nie im Arbeitsbaum. Beim Modul `M` (MSchG) steht von `Fragen/Mutterschutz.lean` nur die neue Frage in der Kopie, weil `ASVG.Wochengeld` das Ausgangsmodul schon importiert.
Mechanisch (Zahlen ±1, `≤`/`<`, `≥`/`>`, `∧`/`∨`, `&&`/`||`, `true`/`false`, `+`/`−`, `*`/`+`, `/`/`*`, `%`/`/`, `min`/`max`, `=`/`≠`, `.ab2027`/`.bis2026`, Aufteilungen) in `def`, Satzaussagen und `example` außerhalb von Beweisen; im Altmodul nur `def` (MSchG: auch dessen Sätze und Beispiele).
Das Ergebnis nach den Ergänzungen (EStG und LMSVG neu gelaufen):

| Modul | getötet / gesamt | davon PR-Teil (neue Datei und Fragen) | davon Altmodul |
|---|---|---|---|
| EStG § 33 | 608 / 841 | 327 / 511 | 281 / 330 (nur `def`) |
| LMSVG | 636 / 922 | 569 / 847 (Fragen-Datei enthält auch alte Fragen) | 67 / 75 (nur `def`) |
| ForstG | 424 / 741 | 393 / 710 | 31 / 31 (nur `def`) |
| MSchG | 693 / 1 075 | 273 / 416 | 420 / 659 (`def`, Sätze, Beispiele) |
| Summe | 2 361 / 3 579 | 1 562 / 2 484 | 799 / 1 095 |

Vor den Ergänzungen überlebten im PR-Teil zusätzlich: erhöhter Pensionistenabsetzbetrag (4 in `def`), Zuschlag und `dienstverhaeltnis` im Verkehrsabsetzbetrag (2 in `def`), Prozentsätze der SV-Rückerstattung (Beispiele), die `∨`-Mutante der Voraussetzung in `pab_nie_mehr_verlust_als_mehreinkommen` und die Grenze 25. April 2017 (2 in `def`); alle jetzt getötet (der Lauf nach den Ergänzungen bestätigt es; `if !dienstverhaeltnis then 1` nachträglich einzeln gegen die endgültige Datei geprüft und getötet).

Überlebende im PR-Teil, erklärt:
* **Kein Mutant in einer `def` des PR-Teils überlebt** (`vabEinschleifenOrdnung` ausgenommen, siehe unten); die PR-Dateien enthalten außer dieser keine `def`.
* **`vabEinschleifenOrdnung` `≤` → `<` (4):** Die Ordnung der Grenzen 2026 und 2027 gilt auch strikt (357 < 987, 365 < 1 009 usw.); die strengere Voraussetzung lässt den Satz richtig und beide Instanzen beweisbar. Äquivalent bei den benutzten Daten, kein Mangel.
* **Schwächende Mutanten in Sätzen** (`≤ → <` in Hypothesen, `12 → 13`, `0 → 1` in Voraussetzungen von `svRueckerstattung_schranken`, `uabErfuellteMonate_grenzen`, `ausnahme*_mono`, `naturverjuengung_mono`, `aufforstung_monoton`, `schutz_endet_endgueltig`, `bundestarif_mono`, `bundestarif_genau_an_den_schwellen_nein`, `mindestmass_*`, `regel_p62_nach_jahr`, `regel_p64_p66_nach_jahr`): die Aussage wird schwächer oder bleibt wahr; das Gegenstück (scharfe Grenze) zeigen jeweils die Randbeispiele (z. B. `uabErfuellteMonate 479999 40000 = 11` gegen `480000 = 12`).
* **Plateauwerte in `example`, Beispielsätzen und Fragen** (Einkommen ±1 Cent, Beträge, Datumsangaben abseits der Grenze, `fass` bei Beträgen, die ein Vielfaches von zehn Cent sind): der Wert liegt nicht an einer Schwelle; die Schwellen selbst töten die allgemeinen Sätze und je ein Randpaar (28. Februar gegen 1. März 2027; 1020 gegen 1021 bei Basis 1000; 479 999 gegen 480 000 Cent). Bei einem Randpaar überlebt die Mutation nur einer Seite, die andere tötet sie.
* **Äquivalent:** Monat `1 → 0` in `fassungAm` und `valorisierungsregel` (für gültige Daten gleich, `fassung_gdw`); `hatAvab` im einfachen Pensionistenabsetzbetrag (spielt ohne Verheiratung keine Rolle).
* **Altmodul MSchG** (nicht PR-Code): 239 überlebende Mutanten in Beispielen und `def` zu den Beschäftigungsverboten (`ersterTagVerbot` 56 Tage, `verbot_normal_113`, `verbot_besonders_*`, `fruehgeburt_beispiel`) und in den Beispieldaten von `grenztag_stimmt`, `schutzende_beispiele`, `lesart_vortag_unterschied` (Datumswerte ohne Grenzbezug). Siehe Issue-Kandidat 3.
* **Altmodul EStG:** 48 überlebende `def`-Mutanten, die kein Satz des PR trifft: `avabAnspruch` und `aeabAnspruch` (12: kein Beispiel mit Anspruch), `kindermehrbetragCent` (9), `pendlereuroCent` (5), `svDeckelArbeitnehmerCent` (4), die Jahreszahl in `betraege2026`/`betraege2027` (4), Aufteilungen (4), `fbpJahrCent` (3), `steuerUmgekehrteReihenfolge` (2), `avabErstattungCent` (2), `steuerNachAbsetzbetraegen` `min`/`max` (1) u. a. Siehe Issue-Kandidat 3.

## Gate

Mit Exit-Code (Lauf nach allen Änderungen an Lean-Dateien und `stand.json`; danach wurde nur diese Review-Datei geschrieben):
`tools/begrenzt.sh lake build AustrianLawLean --wfail` Exit 0 (3 029 Aufträge), `verify/check_sources.sh` 0, `lake env lean verify/Axioms.lean` 0 (Axiome nur `propext`, `Classical.choice`, `Quot.sound`), `python3 verify/test_ris.py` 0, `verify/check_snapshots.sh` 0,
`verify/check_links.sh` 0, `python3 verify/kernlogik.py` 0 (1 457 von 1 457, 0 harte Verstöße), `verify/check_seitengroesse.sh` 0 (Hinweis: `plan.html` Reserve nur noch 4 896 Byte, `site/befunde.md` und `site/faelle.md` unverändert), `tools/dot_export.sh --pruefen` 0.

## Geänderte Dateien

* `AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean` (drei Beispiele: Zweige, Werte 2027, SV-Prozentsätze; Docstring)
* `AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean` (Beispiel 2017, `basis_wandert_betrag_bleibt` beide Fassungen, Prosa)
* `AustrianLawLean/ForstG/WaldAllaussagen.lean` (vier Ergebnisnamen statt Anführungszeichen, Hinweis Abs 2 und 3)
* `AustrianLawLean/MSchG/SchutzfristenAllgemein.lean` (Karenz unter „Nicht modelliert“)
* `AustrianLawLean/Fragen/Mutterschutz.lean` (Karenz in der Antwort)
* `AustrianLawLean/Fragen/Lebensmittel.lean` (Gebühr nach § 64 Abs 4 und 6 genauer bezeichnet)
* `stand.json` (`dateien` bei sechs Einträgen)
* `reviews/2026-12-13-pr978-estg-lmsvg-forstg-mschg.md` (diese Datei)

Nicht angefasst: `site/befunde.md`, `site/faelle.md`, `PLAN.md`, `paper/`, `CORRECTIONS.md`, `site/build.py`, `site/module.md`, `AustrianLawLean.lean`.

## Issue-Kandidaten

1. **Kindermehrbetrag § 33 Abs 7 EStG: Schwelle je Kind oder fest 700 Euro?** (Frage / Spannung Wortlaut gegen Verwaltungspraxis): Wortlaut: „Ergibt sich … nach Abs. 1 eine Einkommensteuer unter 700 Euro, … Die Differenz zwischen 700 Euro und der Einkommensteuer … ist als Kindermehrbetrag zu erstatten … Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den Betrag von 700 Euro“ (`NOR40279893`).
   Das Modell (`kindermehrbetragCent`) rechnet mit der Schwelle 700 Euro je Kind; bei zwei Kindern und 700 bis 1 400 Euro Tarifsteuer gäbe der Wortlaut (Schwelle fest) null, das Modell einen Betrag. Eine Websuche (Auszug des BMF-Kommentars zu den Lohnsteuerrichtlinien 2024 bei einem Fachverlag) nennt die Rechnung „Schwelle erhöht sich um 700 Euro je weiteres Kind“, also wie das Modell; nur als Wegweiser, im Original (LStR) noch nicht gelesen. Erlass bindet die Gerichte nicht. Label `question`, `help wanted`. Der Autor hat die Sätze dazu zu Recht nicht aufgenommen.
2. **Zehnjahresfrist § 4 Abs 1 Z 1 ForstG: Fristrechnung** (Frage): Das Modell rechnet „nach Ablauf von zehn Jahren ab der Durchführung“ wie § 902 Abs 2 ABGB (Ende am entsprechenden Tag, 29. Februar auf den 28. Februar; erster Tag danach), im Ausgangsmodul mit Hinweis auf das Muster § 32 Abs 2 AVG; ob das Forstgesetz so zählt, ist ungeprüft. Gesucht wurde in den Köpfen (56 Treffer, nach Normenkette, nicht im Volltext). Welche Fundstelle hilft: VwGH-Entscheidung zur Fristberechnung bei der Neubewaldung. Label `question`.
3. **Qualitätssicherung der Altmodule `EStG/Absetzbetraege.lean` und `MSchG/Schutzfristen.lean`** (Qualitätssicherung): 48 überlebende `def`-Mutanten in `Absetzbetraege.lean` (kein Beispiel für `avabAnspruch`/`aeabAnspruch` mit Anspruch, `kindermehrbetragCent`, `pendlereuroCent`, `svDeckelArbeitnehmerCent`, `steuerUmgekehrteReihenfolge`, `avabErstattungCent`) und 239 in `Schutzfristen.lean` (Beschäftigungsverbote, Beispieldaten ohne Grenzbezug). Mit Rechenbeispielen aus dem Gesetzestext festnageln (vorher Kindermehrbetrag, Kandidat 1, klären). Label `enhancement`.
4. **MSchG: Kündigungsschutz bei Karenz (§ 15 Abs 4) und Teilzeit** (Erweiterung, kein Fehler): Der Schutz endet bei Karenz erst vier Wochen nach deren Ende; das Modell kennt nur die Viermonatsfrist. Label `enhancement`, `modellarbeit`.
5. **ForstG: Flächen nach § 1a Abs 2 und 3, Verordnung nach Abs 1a (weitere Arten), Hochlage und Baumgrenze** (Erweiterung): bleiben Eingabe oder fehlen; die Allaussagen gelten für das Modell ohne sie. Label `enhancement`.
6. **LMSVG: tatsächlich kundgemachte Beträge und Übergang der ersten Valorisierung nach § 62 Abs 2** (Erweiterung): die Verordnung nach § 64 Abs 4 und die Kundmachungen der Agentur wurden nicht gelesen (Annahme 7 des Ausgangsmoduls); Annahme 4 (erste Valorisierung 1. 1. 2027 mit Index Juni 2025 und Juni 2026, Übergangsregel nicht gefunden) ist Lesart. Label `enhancement`.

Bestehend: Issue #99 (Fristende § 10 Abs 1 MSchG), von diesem PR nicht berührt, nur verwiesen.

## CORRECTIONS.md-Kandidat

Keiner. Kein Fund der Klasse 1 oder 2; `Fragen/Lebensmittel.lean` und `Fragen/Mutterschutz.lean` sind reine Zusätze (neue Fragen, ein Import, der Seitentitel der Lebensmittel-Fragen), kein bestehendes Ergebnis ändert sich; die Funde der Klasse 3 betreffen Köpfe und Fragetexte der neuen Module (Vorbehalt Karenz, Bezeichnung der Gebühr), nicht veröffentlichte Ergebnisse. Eine Korrektur am Altmodul `Absetzbetraege.kindermehrbetragCent` wäre erst nötig, wenn Issue-Kandidat 1 gegen das Modell ausgeht.
