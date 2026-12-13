# Review PR #916 (caterpillr): Allaussagen statt Einzelwerte, ASVG Unfallversicherungsbeitrag, TabMG § 38, SchOG Mindestzahlen

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den fünf
Reviews des Autors unter `reviews/2026-12-12-*` (zur Kenntnis genommen, nicht übernommen). Stand: Branch `pr916` (Merge von `main`),
Unterschied `git diff main...pr916 -- AustrianLawLean site stand.json`. Gesetzestext frisch aus dem RIS (Fassung 13. 12. 2026,
`tools/ris.py`: ASVG § 51, § 74, § 45, § 108; TabMG 1996 § 38; TabStG 2022 § 4, § 2) und aus `.ris-cache/` (§ 54 `NOR40174282`, § 108a
`NOR40114513`, Verordnung `NOR40272989`, SchOG `NOR40197611`, `NOR40275485`, `NOR40228131`, `NOR40275500`). Keine Rechtsprechung neu
abgefragt (der PR führt keine neue an).

## Gesamturteil

**Committen: ja**, mit den unten genannten kleinen Änderungen im Arbeitsbaum (nur Klasse 3 und 4, alle schon eingearbeitet, Gate grün).
Kein Fund der Klasse 1 oder 2. Die neuen Sätze sind echte Allaussagen (Beweis durch `omega`/Fallunterscheidung über beliebige
`Nat`/`Int`-Eingaben, nicht durch `decide` über wenige Werte), die Zahlen im Text stimmen mit dem RIS-Text und mit der Nachrechnung überein, keine
bestehende Definition ist verändert (neu nur `spanneAusKvp`; die einzigen entfernten Zeilen sind Prosa).

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 1 | behoben |
| 4 Kleinere Unschärfe | 6 | behoben |

## Achse 1: Zahlen und Normtext gegen das RIS

* **ASVG § 51 Abs 1 Z 2** „in der Unfallversicherung 1,1% der allgemeinen Beitragsgrundlage;“ und **Abs 3** („zur Gänze vom Dienstgeber“) wörtlich
  richtig. **§ 51 Abs 6** (Lehrlinge, ab 60: „aus Mitteln der Unfallversicherung“) richtig wiedergegeben.
* **§ 74 Abs 1** und Anmerkung 1: 12,07 Euro (2025), 12,95 Euro (2026) richtig; Anmerkung 2: 3,04 und 3,26 Euro richtig.
  12,07 mal 1,073 = 12,951 (gerundet 12,95), 3,04 mal 1,073 = 3,2619 (3,26), Aufwertungszahl 2026 laut Anmerkung zu § 108a: 1,073. **§ 74 Abs 3 Z 1** richtig.
  Verordnung BGBl. II Nr. 263/2025 Art. 1 § 2 Z 10 und 11 wörtlich richtig.
* **Höchstbeitragsgrundlage:** § 108 Abs 3, Anmerkung 2: 231,00 Euro je Tag für 2026; § 45 Abs 1: Monat mit 30 Tagen, also 6 930 Euro; 1,1 % davon
  693 000 Cent mal 110 / 10 000 = 7 623 Cent = 76,23 Euro. Nachgerechnet.
* **1 177,28 Euro:** 117 728 mal 110 / 10 000 = 1 295,008 (abgerundet 1 295); 117 727 mal 110 / 10 000 = 1 294,997 (abgerundet 1 294). Die Grenze gilt
  nur bei Abrunden (Annahme 3 im Kopf, § 51 regelt die Rundung nicht; in § 44 steht nur, dass der Arbeitsverdienst auf Cent gerundet ist). Bei kaufmännischer Rundung läge sie bei 1 176,82 Euro (117 682); das steht nun in der Frage
  (4.5).
* **§ 54 Abs 1** („in der Kranken-, Unfall- und Pensionsversicherung Sonderbeiträge“, „bis zum 60fachen Betrag“) wörtlich im Cache; **§ 108a Abs 1** („Die
  Aufwertungszahl ist auf drei Dezimalstellen zu runden; sie darf den Wert 1 nicht unterschreiten.“) wörtlich im Cache. Damit sind die Sätze mit `1000 ≤ az`
  im Rahmen des Gesetzes; `selbstaendig2027_gleich_gdw` ist ohne diese Hypothese formuliert und nennt 0,999 ausdrücklich „kein Fall des Gesetzes“.
* **TabMG § 38** Abs 1 bis 5 und Abs 7 Z 1 (lit c bis e: 0,0369/0,020, 0,0382/0,0207, 0,0395/0,0214 Euro) wörtlich richtig; Abs 3: 53 %, Abs 4: 28,75 %.
  **TabStG § 4:** 32 % und 85,50 Euro (Februar 2026 bis Jänner 2027), 87,50 Euro (ab Februar 2027); Abs 3: 98 %, mindestens 180 Euro (ab Februar 2027 185 Euro). Mindeststeuer
  bei Durchschnittspreis 0,3126 Euro: 98 % von 185,532 Euro = 181,82136, aufgerundet 181,8214 Euro je 1 000 Stück; sie greift bis 0,3010 Euro (32 % mal 0,3010 + 0,0855 = 0,18183 > 0,18182 erst bei 0,3011).
* **Schwellen nachgerechnet** (Nettopreis je Stück = 5/6 des Preises minus Tabaksteuer; Normalsteuer = 32 % des Preises plus 0,0855 Euro): Preis 0,3020 Euro: Steuer 0,18214, Netto 0,069527, Fachgeschäft 53 % = 0,036849 < 0,0369,
  Verkaufsstelle 28,75 % = 0,019989 < 0,020. Preis 0,3021 Euro: Steuer 0,182172, Netto 0,069578, Fachgeschäft 0,036876 < 0,0369 (Mindestbetrag bindet noch), Verkaufsstelle 0,020004 > 0,020 (Prozentsatz bindet).
  Preis 0,3022 Euro: Netto 0,069629, Fachgeschäft 0,036904 > 0,0369. Die Schwellen 0,3021 (Fachgeschäft) und 0,3020 (Verkaufsstelle) sind richtig; 6,04 Euro je 20er-Packung sind 0,3020, 6,05 Euro sind 0,3025, 6,042 Euro sind 0,3021.
  Die Mindeststeuer 181,8214 Euro je 1 000 Stück greift bis 0,3010 Euro (32 % mal 0,3010 + 0,0855 = 0,18182 < 0,1818214) und nicht mehr bei 0,3011 (0,181852). 95 % der Spanne beim Durchschnittspreis: 0,3126 mal 5/6 = 0,2605 minus
  Steuer 0,185532 = 0,074968; 53 % 0,039733; 95 % davon 0,037746, „etwa 0,0377“ richtig.
  Packung 8,50 Euro (0,425 Euro je Stück): Steuer 0,2215 (Dezember 2026) und 0,2235 (Februar 2027), Netto 0,132667 und 0,130667, 53 % = 0,070313 und 0,069253; die Differenz 0,00106 Euro stimmt.
  Billigpreis: 5 K = 6 mal 1 818 214 bei K = 2 181 856,8; K ≤ 2 181 000 negativ, K ≥ 2 182 000 positiv; 0,2181 Euro und 4,36 Euro je Packung richtig.
* **SchOG:** § 8d Abs 1 Satz 3 („mindestens zwei Dritteln“ der Schüler, „mindestens zwei Drittel“ der Lehrer), Abs 3 (15, bei sonstigem Nichtzustandekommen 12), § 8h Abs 2 und 3
  („längstens jedoch vier Mal“, ab acht, „ein oder höchstens zwei Unterrichtsjahre“), Abs 3b (31. März des vorangehenden Schuljahres), § 130e (15. April 2026 für 2026/27),
  § 43 Abs 3 Satz 3 (zehn, Stufen) alle richtig. (2 · g + 2) / 3: g = 20 gibt 14, g = 21 gibt 14, g = 22 gibt 15; 2 · 22 = 44 ≤ 45 und 44 > 42, richtig.
* **Zitate:** `python3 tools/zitate.py` meldet für die sechs geänderten Dateien dieselben zwei Stellen wie auf `main` (VwGH-Zitate 2004/08/0180 und Ro 2019/04/0231, keine
  NOR-Nummer, vom Werkzeug nicht prüfbar); keine neue Meldung. Die neuen wörtlichen Zitate (§ 54, § 108a, § 38 Abs 7 Z 1 mit „[…]“) stehen im RIS-Text.
  Anführungszeichen: vier Stellen mit „…“ für Nicht-Normwortlaut stehen jetzt in »…« (4.4).

## Achse 2: Sind es Allaussagen, stimmen die Annahmen

* Alle `…_gdw`-, `…_monoton`-, `…_scharf`-Sätze quantifizieren über beliebige `Nat`-Eingaben und sind mit `omega` oder Fallunterscheidung bewiesen; `decide` kommt nur bei Beispielen und
  `…_ausgewiesen`-Definitionssätzen vor. Mutationstest (unten) bestätigt: jede Konstante in einer Aussage ist beidseitig geschützt.
* Die `…_gdw`-Sätze entfalten teils nur die Definition (`zweiDrittel_iff`, `deutschfoerderGruppe_gdw`, `klasseNochMoeglich_gdw`, `kursDauerZulaessig_gdw`, `ethikGruppe_eigeneKlasse_gdw`);
  das ist im Kopf des Moduls und in den Docstrings als »ausgewiesen« gekennzeichnet, kein Vortäuschen. Echte Zusatzaussagen sind `zweiDrittel_scharf`, `zweiDrittel_mehrheit`, die Monotonien,
  `tagesbetreuung_zwoelf_bis_vierzehn`, `ethikGruppe_stufen`, `konzept_130e_verlaengert_allgemein`, `spanne_monoton_kvp` (der einzige größere Beweis: Kette Preis, Steuer, Spanne, auch über den Übergang Mindeststeuer/Normalsteuer),
  `spanne_sinkt_mit_steuer`, `spanne_fachgeschaeft_ge_verkaufsstelle`, `steuer_uebersteigt_preis_bis`.
* **Richtungstest:** `dienstgeber_monoton` (nie niedriger bei höherer Grundlage) richtig; `spanne_sinkt_mit_steuer` (`s2 ≤ s1` bei `st1 ≤ st2`: mehr Steuer, nie mehr Spanne) richtig; `mindestspanne_monoton` (später nie weniger) richtig;
  `tagesbetreuung_mono_*` (mehr Anmeldungen, Notfall: Pflicht bleibt) richtig; `selbstaendig2027_schritt` (je Tausendstel höchstens 2 Cent: 1,295 Cent) richtig; `zweiDrittel_mehrheit` (`g < 2 z`) richtig.
* **Annahmen und Lesarten:** Die Rundung des Dienstgeberbeitrags (abgerundet, Annahme 3, übernommen aus `ASVG.Beitragsgrundlage.beitrag`) ist an jeder Stelle gekennzeichnet, wo sie die Zahl 1 177,28 oder die Grenze bei 76,23 bestimmt; die Lesart »Abs 7 ersetzt Abs 5« steht im Kopf,
  im Befund und in der Frage und ist die natürliche Lesart von „Abweichend von Abs. 5“ (die festen Beträge sind nicht 95 % der Spanne, 0,0369 gegen 0,0377). Die Annahmen zum Durchschnittspreis (0,3126 Euro, auch ab Februar 2027) und zur Normallänge sind gekennzeichnet.
* **Keine bestehende Definition geändert:** Die einzigen entfernten Zeilen in `AustrianLawLean/` sind Prosa (ein Befund-Absatz, zwei Kopfzeilen der Fragen-Module, ein Halbsatz). Neu ist nur `spanneAusKvp`; kein neues `structure` mit Voreinstellungen, keine `Wertung`.

## Klasse 3

**3.1 `ASVG/Unfallversicherungsbeitrag.lean` (`dienstgeber_monat_hoechstens`, Befund „im Modell höchstens 76,23 Euro“, `Fragen/Unfallversicherung.lean` `frage_hoechstbeitrag`): Geltungsbereich nicht begrenzt.**
§ 51 Abs 1 gilt auch für freie Dienstnehmer (§ 4 Abs 4); für sie legt § 45 Abs 3 ASVG eine eigene monatliche Höchstbeitragsgrundlage fest (ohne Sonderzahlungen das 35fache der täglichen: 8 085 Euro, im Modell 88,93 Euro Dienstgeberbeitrag; mit Sonderzahlungen das 30fache).
Die Aussage „bei jedem laufenden Entgelt eines Monats höchstens 76,23 Euro“ gilt daher nur für Dienstnehmer mit der 30-Tage-Grenze. Für die Frage („Ich bin Dienstnehmer“) stimmt sie; `Beitragsgrundlage.lean` führt die freien Dienstnehmer unter „Nicht modelliert“, das
UV-Modul nicht. Gegenbeispiel: freier Dienstnehmer mit 8 000 Euro laufendem Entgelt: Grundlage 8 000 Euro, Beitrag 88,00 Euro > 76,23 Euro. **Behoben:** neuer Punkt unter „Nicht modelliert“ im Modulkopf.

## Klasse 4

**4.1 `ASVG/Unfallversicherungsbeitrag.lean` Annahme 2:** schreibt „unter Bedachtnahme“ § 108 Abs 6 zu; der Wortlaut steht in § 74 Abs 1 Satz 2 („unter Bedachtnahme auf § 108 Abs. 6“). § 108 Abs 6 selbst verlangt Satz 1, den am 31. Dezember des Vorjahres
geltenden festen Betrag zu vervielfachen, und Satz 3 „Der vervielfachte Betrag ist auf Cent zu runden.“ Die Rundung auf Cent ist also Normtext, nur die Richtung (kaufmännisch) ist Annahme; die neue Prosa „Rundung, nicht aus dem Normtext“ war zu streng. **Behoben** (Annahme 2 neu gefasst, ohne neue NOR-Nummer).

**4.2 Halber Cent nicht gesichert:** Kein Beispiel traf den Fall, dass 1 295 Cent mal Aufwertungszahl genau auf einen halben Cent fällt (Aufwertungszahl 1,100: 1 424,5 Cent); die Mutante „+499 statt +500“ (Rundung bei genau 0,5 abwärts) überlebte.
**Behoben:** `selbstaendig2027 1100 = 1425` im Beispiel zu `selbstaendig2027_gleich_gdw`.

**4.3 Stichtage der Mindestspanne nur einseitig:** `mindestspanne_steigt` prüft Dezember 2026, Februar 2027, Februar 2028 und Jänner 2026; die Tage davor (Jänner 2027, Jänner 2028) fehlten (PAKET: beidseitig). Die Mutanten „Stufe beginnt Jänner 2027 / Jänner 2028“ wurden nur zufällig durch die Beweisform
von `spanne_vorhanden` gefangen, nicht durch einen Satz. **Behoben:** `mindestspanne_stichtage` (Jänner 2027 und 2028 beider Betriebsarten, Februar 2026), dazu `prozentsaetze_abs3_4` (die Zigarrensätze 45 % und 27 % kamen in keiner Aussage vor; die Mutanten blieben am Leben).

**4.4 Anführungszeichen:** „zulässig“, „nie“, „ausgewiesen“, „aufgerundete“ (Nicht-Normwortlaut) standen in „…“. **Behoben** (jetzt »…«) in `SchOG/MindestzahlenAllaussagen.lean` und `TabMG/Handelsspanne.lean`.

**4.5 `Fragen/Unfallversicherung.lean` `frage_dienstgeberbeitrag`:** Der Schlusssatz „Bei 1 177,28 Euro und mehr zahlt der Dienstgeber mindestens so viel wie ein Selbständiger“ nannte die Rundung nicht, von der er allein abhängt (kaufmännisch: 1 176,82 Euro). **Behoben** (Klammer ergänzt).

**4.6 `site/befunde.md` (neue Zeile Zweidrittelgrenze) verletzt das Seitengrößen-Gate.** `befunde.html` steht in `verify/seitengroesse.json` (Ausnahmeliste, 91 042 Byte, nur schrumpfen); die neue Zeile machte die Seite um 387 Byte größer, `verify/check_seitengroesse.sh` brach mit
Ausgang 1 ab (AGENTS.md 3b, #918; das Gate kam nach dem Entwurf des PR dazu, die Prüfungsliste im PR-Text nennt es nicht). Außerdem sagte die Zeile „Für jede Klassengröße“, für die leere Klasse gilt es nicht (`zweiDrittel_scharf` hat `0 < g`).
**Behoben durch Entfernen der Zeile** (`site/befunde.md` ist jetzt gleich `main`); der Inhalt steht weiter im Kopf von `SchOG.MindestzahlenAllaussagen` und in `Fragen/Schulorganisation.lean`. Wer die Zeile will, setzt sie mit »Für jede Klasse mit mindestens einem Schüler« wieder ein, sobald `befunde` zerlegt ist (#919) oder an anderer Stelle Platz geschaffen wird.

Nur beobachtet, nicht geändert:
* `Fragen/Schulorganisation.lean` `frage_verschraenkt_zustimmung` beweist nur das Beispiel 22; die Allaussage `(2 · Schüler + 2) / 3` steht in der Antwort mit Verweis auf `zweiDrittel_scharf` (anders als bei den Unfallversicherungsfragen, wo der `∀`-Satz mitgeprüft wird). Kein Fehler, nur schwächer.
* Der Satz `steuererhoehung_senkt_spanne` trägt neben der Senkung auch zwei Mindestspannen-Gleichungen; der Name nennt nur die Senkung. Die Prosa im Befund erklärt es.

## Mutationstest

Arbeitskopien (nur im Scratchpad `…/scratchpad/pr916`: `A.lean` = `ASVG/Beitragsgrundlage` + `ASVG/Unfallversicherungsbeitrag` + neue Fragen, `B.lean` = `TabStG/Steuer` + `TabMG/Handelsspanne` + neue Frage,
`C.lean` = `SchOG/Mindestzahlen` + `…Allaussagen` + neue Fragen; Lean nur über `tools/begrenzt.sh lake env lean -M 3072`; Kontrolllauf ohne Mutation in allen drei Dateien: Ausgang 0).
161 Mutanten: 91 an Definitionen und Konstanten (Schwellen ±1, `<`/`≤`, `∧`/`∨`, `min`/`max`, Rundungsrichtung, Sprünge, Zeiträume), 62 an Konstanten in Aussagen und Beispielen, 8 an Definitionen in den Abhängigkeiten
(Steuersätze, 98 %, 180/185 Euro, `aufrunden4`, `kvpAusPackung20`, Wegfall der Mindeststeuer-Grenze).

* **PR-Stand (vor meinen Ergänzungen): 157 von 161 getötet.** Überlebende: „+499“ (halber Cent, 4.2), zwei Zigarrensätze (4.3), „+501“. Zwei weitere (Stufe ab Jänner 2027/2028) wurden nur durch die Beweisform getötet (4.3).
* **Mit meinen Ergänzungen: 160 von 161 getötet.** Einziger Überlebender: `aufwerten` mit `+ 501` statt `+ 500`. Er ist für die modellierten Beträge äquivalent: 1 295 · az ist immer durch 5 teilbar, `(x + 501) / 1000` und `(x + 500) / 1000` unterscheiden sich nur bei `x ≡ 499 (mod 1000)`, das ist unmöglich;
  für 1 207 und 304 (nur `aufwertung_2026_stimmt`) ändert es das Ergebnis bei az = 1,073 nicht.
* Die meisten Kills sind `decide`-Gegenbeispiele oder `omega`-Fehlschläge (der Satz ist dann falsch); einige sind Beweisfehler an der Stelle, an der die Definition die Beweisform ändert (`unsolved goals`, `rewrite failed`: Ethik-Stufen,
  `satz`-Konstanten); dort ist die Aussage ebenfalls falsch oder die Beweisannahme verletzt, die Mutante zählt als getötet.

## Issue-Kandidaten

1. **Rundung der Sozialversicherungsbeiträge prüfen (niedrige Dringlichkeit).** Das Modell rundet alle Beiträge ab (`ASVG.Beitragsgrundlage.beitrag`, Annahme); in § 44, § 51 und § 54 ASVG steht keine Rundungsregel (nur Arbeitsverdienst auf Cent in § 44 Abs 1).
   Ob eine Verordnung, die Satzung oder Verwaltungspraxis eine Richtung verlangt (kaufmännisch?), ist nicht geprüft; davon hängt 1 177,28 Euro (abgerundet) gegen 1 176,82 Euro (kaufmännisch) ab. Kandidat für einen Prüfauftrag, kein Fehler.

## CORRECTIONS.md-Kandidat

Keine. Es gibt keinen Fund der Klasse 1 oder 2; Annahme 2 (4.1) und Geltungsbereich (3.1) sind Prosa-Klarstellungen an neuer Prosa des PR, keine Korrektur eines veröffentlichten Ergebnisses.

## Änderungen im Arbeitsbaum

`AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean` (Annahme 2, Punkt freie Dienstnehmer, Beispiel 1,100), `AustrianLawLean/TabMG/Handelsspanne.lean` (`mindestspanne_stichtage`, `prozentsaetze_abs3_4`, Befundverweis, Anführungszeichen),
`AustrianLawLean/SchOG/MindestzahlenAllaussagen.lean` (Anführungszeichen), `AustrianLawLean/Fragen/Unfallversicherung.lean` (Rundungshinweis), `site/befunde.md` (neue Zeile entfernt, wieder gleich `main`), diese Datei. Nichts in `paper/`, kein Commit.
