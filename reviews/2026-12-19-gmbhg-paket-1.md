# Bericht: GmbHG Paket 1 (§§ 1 bis 17), 19. 12. 2026

Branch `gmbhg-paket-1`, frisch von `origin/main` (`ad41e16d`). Vier neue Module in `AustrianLawLean/GmbHG/`: `Errichtung1`, `Gesellschaftsvertrag4`, `Anmeldung9`, `Geschaeftsfuehrer15`. Die Paketliste für das ganze GmbHG steht in `reviews/gmbhg-pakete.json` (sechs Pakete, 153 Dokumente; § 0 ausgelassen). Umgesetzt von einem Opus-Agenten mit zwei Teil-Agenten (§§ 1 bis 8 und §§ 9 bis 12); `Geschaeftsfuehrer15` und die Durchsicht aller vier Module hat der Hauptagent des Pakets gemacht.

**Arbeitsverzeichnis:** Abweichend vom Auftrag (Worktree `~/p/austrian-law-lean-gmbhg`) lief die Arbeit im eigenen Klon `~/p/austrian-law-lean-btcat` mit eigener Build-Kopie (`~/scratch/lean/builds/austrian-law-lean-btcat/.lake`, kopiert aus der Haupt-Build-Kopie), damit keine weitere Build-Kopie entsteht. Der Hauptcheckout `~/p/austrian-law-lean` ist nicht angefasst.

## Ergebnis

20 Bestimmungen (§§ 1, 2, 3, 4, 5, 6, 6a, 7, 8, 9, 9a, 10, 10a, 11, 12, 15, 15a, 16, 16a, 17). Die §§ 13 und 14 stehen nicht in der geltenden Fassung des RIS, § 10b ist seit Ablauf des 31. 12. 2023 außer Kraft und steht nicht mehr in der Liste des RIS (siehe „Offen“). Alle Absätze und Sätze sind zugeordnet, `tools/stellen.py --streng` je Modul nach `integrieren.py --eintraege`:

| Modul | Paragraphen | Absätze | Sätze | Lean-Sätze (`theorem`) | Spannungen | Rechtsprechungszeilen |
|---|---|---|---|---|---|---|
| `Errichtung1` | §§ 1 bis 3 | 7/7 | 11/11 | 13 | 5 | 25 |
| `Gesellschaftsvertrag4` | §§ 4 bis 8 | 19/19 | 27/27 | 27 | 5 | 42 |
| `Anmeldung9` | §§ 9 bis 12 | 23/23 | 40/40 | 29 | 1 | 26 |
| `Geschaeftsfuehrer15` | §§ 15 bis 17 | 18/18 | 30/30 | 26 | 4 | 45 |

Jeweils 0 Fehler, 0 Warnungen. Die Modellierung folgt `AGENTS.md`: Ausgänge über `Ausgang` mit `folgeWenn`, `ausschlussWenn`, `notwendigeBedingung` und `kombiniere` (`ZPO.Revisionszulaessigkeit502`), unbestimmte Begriffe als `Wertung`-Eingaben ohne Voreinstellung, offene Lesarten als Eingaben (`LesartZweck1`, `LesartHandelnde2`, `LesartFrist2`, `LesartVertrag3`, `LesartNeufassung4`, `LesartVorvertrag4`, `LesartVerguetung8` und andere), Fristen über `Grundlagen.Fristende` (`Regel`, `Ende.aus`, `kalender2026`; der Rahmen der Verschiebung ist nirgends fest verdrahtet).

`@nicht-modelliert` (fünf Stellen):

* `p5/abs3`, `p5/abs4`: aufgehoben durch BGBl. I Nr. 120/2005, kein geltender Text.
* `p9a/abs4/satz2`, `p9a/abs5/satz2`, `p9a/abs7/satz2`: Verordnungsermächtigungen des Bundesministers für Justiz (technische Einzelheiten der vereinfachten Gründung); keine Voraussetzung oder Folge zwischen den Beteiligten.

Was darüber hinaus nicht abgebildet ist (Haftung der Vorgesellschaft, GesBR-Haftung der Vorgründungsgesellschaft, Organhaftung allgemein, Anstellungsvertrag des Geschäftsführers und anderes), steht je Modul unter „Nicht modelliert“.

**Bestehende Module:** `Gesellschafter`, `GesellschafterGeschaeftsfuehrer`, `Gruendung`, `GruendungAllaussagen` und `Organe` sind unverändert. Die neuen Module importieren `GmbHG.Gruendung` und vergleichen sich in Konsistenzsätzen mit ihm (siehe Befunde); kein Name ist weggefallen.

## Rechtsprechung

Justiz-Rechtssätze, je Paragraph die ersten zehn Treffer mit Text, abgefragt am 19. 12. 2026. Treffer je Paragraph: 1: 12, 2: 63, 3: 5, 4: 34, 5: 49, 6: 24, 6a: 16, 7: 1, 8: 1, 9: 4, **9a: 0**, 10: 47, 10a: 1, 11: 9, 12: 3, 15: 55, 15a: 38, 16: 67, 16a: 5, 17: 25. Wo es mehr als zehn Treffer gibt, steht im Modulkopf, dass die gelesenen ein Ausschnitt sind (bei §§ 3, 7 und 8 sind alle gelesen). Wörtliche Zitate nur in »…« (Rechtssätze) oder „…“ (Gesetzestext), eigene Wörter in ‚…‘. Jede Rechtsprechungszeile hat eine Einordnung. `tools/hinweise.py`: 0 Fehler, 0 Hinweise in allen vier Modulen (31 + 47 + 28 + 54 Rechtssatz-Zitate geprüft).

Gekennzeichnet:

* **Rechtssätze zu früheren Fassungen:** RS0059727 (mindestens zwei Gesellschafter bei der Eintragung, 1962) widerspricht dem geltenden § 1 Abs 1 und § 3 Abs 2; das Modell folgt dem Wortlaut. RS0133093 (Mindeststammkapital 35 000 Euro) erging vor der Novelle; das Modell rechnet mit 10 000 Euro. RS0059173 nennt das Handelsregister, RS0059370 die Gliederung ‚§ 3 Z 1‘. Die Fassungsgeschichte ist nicht geprüft.
* **Gericht unterhalb des OGH:** RI0100226 (§ 15) ist ein Rechtssatz des OLG Innsbruck und als solcher gekennzeichnet.
* **Zeichensetzung:** RIS-Rechtssätze mit „…" (schließendes gerades Zeichen) sind wie in Paket 16 der ZPO angeglichen, damit `tools/zitate.py` die Zitate nicht über die Zeile hinweg zusammenzieht.

VwGH und VfGH: nicht abgefragt. Materialien: nicht gelesen.

## Spannungen

15 Spannungen, je mit `Art`, Wortlaut, Rechtsprechung, Modell und unterscheidendem Satz oder Eingabe:

* `Errichtung1` (5): Handelnder ist nur der Geschäftsführer der Vorgesellschaft (RS0059530, RS0059405); keine Handelndenhaftung im Stadium der Vorgründungsgesellschaft (RS0109826); unerlaubter Zweck, Eintragung abzulehnen (RS0059173); mindestens zwei Gesellschafter (RS0059727, Novelle); undeutlicher Gesellschaftsvertrag erfüllt § 3 Abs 1 Z 1 nicht (RS0059370).
* `Gesellschaftsvertrag4` (5): Neufassung nach voller Einzahlung ohne Stammeinlagen (RS0059777); Notariatsform auch für den Vorvertrag (RS0059756); verdeckte Sacheinlage, die Bareinlagepflicht bleibt (RS0114160); qualifizierte Unterkapitalisierung trotz Unternehmens (RS0121193); 35 000 Euro (RS0133093, Novelle).
* `Anmeldung9` (1): Mindestersatz bei falschen Angaben, fingierte ordnungsgemäße Dotierung (RS0059448 zu § 10 Abs 4).
* `Geschaeftsfuehrer15` (4): Zustimmung des Bestellten (RS0059717); Notgeschäftsführer bei Lahmlegung (RS0060010) und Vorrang der Selbstabhilfe (RS0059953); Nachweis beim Erlöschen der Vertretungsbefugnis (RS0107656).

Daneben stehen in jedem Modul Wortlautfragen ohne eigenen Rechtssatz, unter anderem: Rahmen der Verschiebung der Dreimonatsfrist des § 2 Abs 2 (offen zwischen keiner Verschiebung und Art 5 EuFrÜb) und ob sie auch die Mitteilung erfasst; ‚soweit‘ in § 6a Abs 4 als Teilausnahme; fester Betrag oder Mindestbetrag in § 9a Abs 2; Verschulden bei § 10 Abs 4; Ende der Verjährung nach § 10 Abs 6 an einem Samstag (Sonntag und Feiertag verschieben nach RS0017550, der Samstag ist `offen`); der Verweis auf § 10b in § 11 Satz 4; Ende der Rücktrittsfrist des § 16a an einem Feiertag (Zugang 11. 12. 2026 gibt `Ende.offen` zwischen 25. und 28. 12.).

## Befunde

* **§ 6a Abs 2 gegen `GmbHG.Gruendung`:** In `Gruendung` befreit `ausnahme6a` ganz vom Bareinlageanteil. Nach § 6a Abs 2 gilt Abs 1 aber weiter für den Teil, der nicht durch das eingebrachte Unternehmen aufgebracht wird. Satz `abs2_6a_enger_als_gruendung`. Ohne Ausnahme stimmen beide Modelle für alle Einlagen überein (`barAnteil6a_wie_gruendung`, `kapital6_wie_gruendung`).
* **§ 9a gegen `Gruendung.vereinfachtMoeglich`:** gleich bis 5 000 Euro Bareinzahlung; darüber gibt das neue Modell `offen`, `Gruendung` `false` (`vereinfacht9a_abweichung_gruendung`). Das ist eine stillschweigende Lesart in `Gruendung`.
* **§ 10 Abs 1:** rechnet für alle Einlagen gleich wie `Gruendung.einzahlungOk` (bewiesen).
* **§ 15 Abs 1a:** Die Disqualifikation endet drei Jahre nach Rechtskraft; am Jahrestag selbst ist sie `offen` (Satz `drei_jahre_grenze15`, Schaltjahr in `disqualifikation15_schaltjahr`). Jedes Katalogdelikt disqualifiziert bei mehr als sechs Monaten Freiheitsstrafe (Allsatz).
* **§ 16 Abs 2:** die gerichtliche Abberufung verlangt die Klage aller übrigen Gesellschafter; das Modell stützt sich auf den Verweis auf § 117 Abs 1 und § 127 UGB.

`Gruendung` ist nicht geändert; ob die vereinfachte Fassung dort angepasst werden soll, entscheidet der Merge.

## Mutationstest

`tools/mutiere.py`, `-j 1`, Verzeichnisse unter `~/scratch/mut/gmbhg/`, Musterdaten mit `--ohne` ausgenommen:

| Modul | Mutanten | gültig | getötet | überlebt | ungültig | Handmutanten |
|---|---|---|---|---|---|---|
| `Errichtung1` | 70 | 59 | 54 | 5 | 11 | 0 |
| `Gesellschaftsvertrag4` | 154 | 150 | 143 | 7 | 4 | 2 |
| `Anmeldung9` | 180 | 157 | 155 | 2 | 23 | 15 |
| `Geschaeftsfuehrer15` | 161 | 151 | 147 | 4 | 10 | 2 |

* **Überlebende (18), alle gleichwertig:** 16 vertauschen oder klammern die Operanden der kommutativen und assoziativen `Wertung.und` und `Wertung.oder` um (durch Fallunterscheidung bewiesen, Hilfsdateien außerhalb des Repos); einer ändert in `barAnteilErfuellt6a` im Zweig Abs 2 und Abs 4 eine 0 zu 1 (mit Abs 4 gilt die Bedingung für jeden Abzug, mit `omega` bewiesen); einer ersetzt `<` durch `≤` beim Zugang der Rücktrittserklärung (am gleichen Tag dasselbe Ergebnis).
* **Definitionen ohne gültigen Werkzeug-Mutanten:** mit 19 Handmutanten abgedeckt (`bestimmungWiderDasGesetz4`, `ruecktrittspflicht16a` und sieben Definitionen in `Anmeldung9`), alle gültig und getötet.
* **Sätze ohne brechenden Mutanten:** `disqualifikation_schliesst_aus15`, `differenzhaftung10a_nur_anmeldetag` und fünf Invarianz- und Hilfssätze in `Gesellschaftsvertrag4`; die Begründung steht im jeweiligen Modulkopf.

## Einzelprüfungen (kein Gate)

* `lake build --wfail` der vier Module: erfolgreich. Für den API-Index lief zusätzlich `lake build AustrianLawLean` (Wurzelmodul) in der eigenen Build-Kopie; da die Kopie aus der Haupt-Build-Kopie stammt, waren nur die neuen Module und das Wurzelmodul zu bauen.
* `tools/zitate.py` je Modul: OK. `tools/hinweise.py`: siehe oben.
* `tools/integrieren.py --eintraege` (20 Bestimmungen, 13 neu in `stand/GmbHG-10001720.json`), dann `tools/ris.py stand --hash-nachtragen --gesetz GmbHG`: 13 neu, 23 unverändert, 0 abweichend, 0 Fehler. Jede im Kopf zitierte Dokumentnummer (`NOR…`) steht in `stand/` (per Skript geprüft).
* `tools/module_erzeugen.py` und `--pruefen`: OK (2839 Module).
* `verify/zitate_gate.py`: Exit 0.
* Lokale Linkprüfung (`verify/ApiIndex.lean`, `site/build.py --check-only --api-index …`): Exit 0, keine Fehler; die zwei Warnungen betreffen BPGG-Spannungen, nicht dieses Paket.
* Satz- und Definitionsnamen projektweit eindeutig. Keine verbotenen Konstrukte (`sorry`, `axiom`, `native_decide` und so weiter); ‚sorry‘ steht nur in der Befund-Prosa, wie in den anderen Modulen.
* Geändert sind nur `AustrianLawLean/GmbHG/` (vier neue Dateien), `stand/GmbHG-10001720.json`, `AustrianLawLean.lean` und `site/module.md` (beide über `tools/module_erzeugen.py`) und `reviews/`. `PLAN.md`, `Grundlagen/`, `tools/`, `verify/`, `site/` sonst, `web/`, `paper/` sind nicht angefasst.

## Offen und nicht geprüft

* **Gate und Vollbau: nicht gelaufen** (nicht verlangt).
* **Kein unabhängiges Review.** Die Teilmodule hat der Hauptagent des Pakets durchgesehen und nachgeprüft, aber nicht Zeile für Zeile gegen den Text gelesen.
* **§ 10b:** Der Paragraph ist mit Ablauf des 31. 12. 2023 außer Kraft (§ 127 Abs 29), gilt nach § 127 Abs 30 aber für Altfälle weiter. § 11 Satz 4 verweist darauf; für Eintragungen ab dem 1. 1. 2024 ist das Ergebnis `offen`. § 127 gehört zu Paket 5; die Übergangsregel ist dort zu modellieren.
* **„Geschaftsführer“** in § 11 Satz 2 ist ein Schreibfehler im RIS-Text (schon in der Fassung von 2014); das Zitat bleibt wörtlich.
* Die Fassungsgeschichte der älteren Rechtssätze ist nicht geprüft. VwGH und VfGH sind nicht abgefragt; bei Paragraphen mit mehr als zehn Treffern ist nur ein Ausschnitt gelesen.
* Eingetragene Partner in § 6a Abs 3 sind auf `offen` abgebildet. Bei § 6a Abs 4 ist mit einer einzigen Wertung nicht abbildbar, dass nur ein Teil der Sacheinlagen nach Aktienrecht geprüft ist.
* Handmutanten und die Gleichwertigkeitsbeweise liegen in Hilfsdateien unter `~/scratch/gmbhg/`, nicht im Repository.

## Vorschläge außerhalb des Pakets

* **Baustein für `Ausgang`:** Wie die anderen Gesetze importieren die GmbHG-Module `Ausgang` und die Bausteine aus `ZPO.Revisionszulaessigkeit502`. Ein Modul `Grundlagen.Ausgang` mit denselben Bausteinen würde diese Abhängigkeit aus dem Gesellschaftsrecht nehmen; das betrifft `Grundlagen/` und ist hier nicht geändert.
* **`GmbHG.Gruendung`:** Die zwei Befunde zu § 6a Abs 2 und § 9a sprechen dafür, `Gruendung` an die neuen Module anzupassen oder auf sie umzustellen. Das ist hier nicht gemacht, weil `GruendungAllaussagen` und Seiten darauf verweisen.
