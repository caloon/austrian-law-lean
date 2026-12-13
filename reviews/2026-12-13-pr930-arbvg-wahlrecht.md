# Review PR #930 (caterpillr): ArbVG Betriebsratswahl, Allaussagen statt Einzelwerte (§§ 52, 53, 55, 62)

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den drei Reviews des Autors
(`reviews/2026-12-13-arbvg-wahlrecht-allaussagen*.md`; zur Kenntnis genommen, nicht übernommen). Stand: Branch `pr930` (Merge von `main`),
Unterschied `git diff main...pr930 -- AustrianLawLean site stand.json` (`ArbVG/WahlrechtAllaussagen.lean` und `Fragen/Betriebsratswahl.lean` neu,
`AustrianLawLean.lean`, `site/build.py` mit `FRAGEN_GRUPPE`, `site/module.md`). Gesetzestext frisch aus dem RIS (Fassung 13. 12. 2026, `tools/ris.py`):
ArbVG § 50 (`NOR40123089`), § 52 (`NOR40229115`), § 53 (`NOR40123091`), § 55 (`NOR40123092`), § 62 (`NOR12097030`), § 169 (`NOR12112274`); AVG § 32
(`NOR12063019`). Rechtsprechung: eine Abfrage `§ 53 ArbVG` (Justiz, 4 Treffer: RS0121025, RS0050989, RS0050980, RS0083151; keiner zur Zählung der
Sechsmonatsfrist) und RS0050976 (Wortlaut im Abfrageergebnis zu `§ 50 ArbVG`, Normen § 50 Abs 1, § 68 Abs 1).

## Gesamturteil

**Committen: ja**, mit den unten genannten Änderungen im Arbeitsbaum (eine Klasse 3, vier Klasse 4, alle schon eingearbeitet, ganzes Gate grün). Kein Fund der
Klasse 1 oder 2. Die neuen Sätze sind echte Allaussagen (Beweise durch `omega`, Fallunterscheidung über `Nat`, `Datum.monate_laenge`; `decide` nur in `example`
und in den als **ausgewiesen** gekennzeichneten Hilfssätzen), die Zahlen stimmen mit dem RIS-Text, keine bestehende Definition ist geändert (die einzige entfernte Zeile
ist die `FRAGEN_GRUPPE`-Zeile in `site/build.py`, in die `"Betriebsratswahl": 2` eingefügt wurde), keine Bool-Voreinstellung in einer Eingabestruktur (Ratchet 1 467 von
1 467), kein `sorry`, `axiom`, `native_decide`.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 1 | behoben |
| 4 Kleinere Unschärfe | 4 | behoben |

## Achse 1: Normtext und Zahlen gegen das RIS

* **§ 52 Abs 1:** „Wahlberechtigt sind alle Arbeitnehmer … das 16. Lebensjahr vollendet haben und an diesem Tag und am Tag der Wahl im Rahmen des Betriebes beschäftigt sind“:
  `aktiv_unter_sechzehn` (`< 16`), `aktiv_nicht_am_stichtag`, `aktiv_nicht_am_wahltag`, `aktiv_ab_sechzehn` (`16 ≤`, beide Tage) richtig, beidseitig (15 nein, 16 offen/ja im Beispiel).
  Feststehend schlägt offen (`nein` auch bei offener Arbeitnehmereigenschaft) ist die Regel aus AGENTS.md 3.2.
* **§ 53 Abs 1, 3, 5:** 18. Lebensjahr am Tag der Ausschreibung (Z 1), sechs Monate (Z 2), Abs 3 Z 1 bis 3 (Angehörige des Inhabers, Angehörige von Organmitgliedern, Heimarbeiter), Abs 5 (neuerrichtet, Saison) richtig.
  `wahlbar_ausgeschlossen`: Abs 3 geht Abs 5 vor, weil Abs 5 nur die Sechsmonatsfrist des Abs 1 Z 2 aufhebt („auch Arbeitnehmer wählbar, die noch nicht sechs Monate … beschäftigt sind“): richtig.
* **§ 55 Abs 4 (weniger als 101 Arbeitnehmer):** „mindestens doppelt so vielen wahlberechtigten Arbeitnehmern durch Unterschrift unterstützt … wie Betriebsratsmitglieder zu wählen sind“; „Unterschriften von Wahlwerbern werden … nur bis zur Hälfte
  dieser Zahl angerechnet. Ist diese Hälftezahl keine ganze Zahl, so ist die nächstniedrigere ganze Zahl heranzuziehen.“ Mitgliederzahl nach § 50 Abs 1: 5 bis 9: 1, 10 bis 19: 2, 20 bis 50: 3, 51 bis 100: 4; also 2, 4, 6, 8 Unterschriften.
  `wahlvorschlag_iff` nachgerechnet: `n ≤ u + min w (n/2)` mit `n = 2m` ist gleichwertig zu `m ≤ u ∧ 2m ≤ u + w` (aus `2m ≤ u + w` und `2m ≤ u + m`); die Abrundung ist bei geradem `n` wirkungslos, wie im Text gesagt. `wahlvorschlag_wahlwerber_allein`
  (u = 0 ist nie gültig, weil `m ≥ 1`), `wahlvorschlag_wahlwerber_deckel` (ab `w ≥ m` keine Änderung) und `wahlvorschlag_mono` richtig. Die Annahme, dass `u` nur wahlberechtigte Arbeitnehmer zählt, steht im Docstring.
* **§ 62 Z 2:** „der Betriebsrat dauernd funktionsunfähig wird, insbesondere wenn die Zahl der Mitglieder unter die Hälfte der im § 50 Abs. 1 festgesetzten Mitgliederzahl sinkt“: `indiz_ja_iff` (`2 v < soll`), `indiz_ab_drei_mitgliedern`, `indiz_ein_ausscheiden` richtig
  (Sollzahl 1: 0 ist unter der Hälfte; Sollzahl 2: Lesart RS0050976; ab 3 verbleibt beim Ausscheiden eines Mitglieds mindestens die Hälfte: 3 → 2 ist mehr als 1,5, 4 → 3 mehr als 2). RS0050976 (Wortlaut: „Scheidet bei einem Betriebsrat mit nur zwei Mitgliedern ein Mitglied aus, wird der Betriebsrat
  funktionsunfähig.“, Normen § 50 Abs 1 und § 68 Abs 1) wird nur als Rechtssatz mit der Lesart „auch dauernd im Sinn des § 62 Z 2“ benutzt; die Lesart steht im Modulkopf, in `indiz_ja_iff`, `indiz_ein_ausscheiden` und in der dritten Frage.
* **Sechsmonatsfrist (§ 53 Abs 1 Z 2):** § 169 ArbVG („Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991“) und § 32 Abs 2 AVG
  („Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablauf desjenigen Tages … der durch seine Benennung oder Zahl dem Tag entspricht, an dem die Frist begonnen hat. Fehlt dieser Tag im letzten Monat, so endet die Frist mit Ablauf des letzten Tages dieses Monats.“) stimmen mit der Beschreibung
  im PR. Nachgerechnet: 31. Jänner bis 31. Juli (Gemeinjahr) 28 + 31 + 30 + 31 + 30 + 31 = 181 Tage; 1. März bis 1. September 31 + 30 + 31 + 30 + 31 + 31 = 184 Tage; 31. August 2027 ist der 183. Tag nach dem 1. März 2027. Nach der strengeren Ablauf-Lesart (erfüllt erst am Folgetag) wären es 182 und 185 Tage, wie PR-Text und erste Frage sagen.
  Dass das Modell diese Lesart nicht wählt und ob § 32 AVG über § 169 ArbVG für eine Beschäftigungsdauer gilt, ist offen und im PR, im Modulkopf und in der Frage ehrlich als **Lesart** gekennzeichnet (kein Fund, aber Issue-Kandidat 1). Rechtsprechung dazu fand die Abfrage nicht.
* **Zitate:** `python3 tools/zitate.py` auf `Wahlrecht.lean` meldet dieselben drei Stellen wie auf `main` (RS0120847 und RS0050976 ohne NOR-Nummer, vom Werkzeug nicht prüfbar; Wortlaut im RIS nachgelesen: stimmt), auf `WahlrechtAllaussagen.lean` und `Fragen/Betriebsratswahl.lean` keine neue Meldung (Ausgang 0).
  Anführungszeichen: „…“ steht in den neuen Dateien bei Normwortlaut („seit mindestens sechs Monaten“, „mit dem Ablauf“, „unter die Hälfte“, „dauernd funktionsunfähig“, „insbesondere“) und beim Rechtssatz; vier Stellen mit „…“ für Nicht-Normwortlaut sind in »…« gesetzt (4.4).

## Achse 2: Allaussagen, Annahmen, Lesarten

* Alle `…_iff`-, `…_mono`-, `…_unter_181`-, `…_ab_184`-, `…_ab_drei_mitgliedern`-Sätze quantifizieren über beliebige `Nat`- bzw. `Datum`-Eingaben (gültig, ab 2000) und sind mit `omega`, Fallunterscheidung oder `Datum.monate_laenge` bewiesen. `decide` steht nur in den
  `example` und in den Hilfssätzen `oder_eq_ja`, `oder_eq_nein`, `indiz_ja_iff` (nur für die Abweisung `ja ≠ offen`), alle gekennzeichnet.
* **Richtungstest:** `sechsMonate_unter_181` (`toTag aus < toTag beginn + 181 → nicht erfüllt`) richtig (kürzer als 181 Tage reicht nie); `sechsMonate_ab_184` (`beginn + 184 ≤ aus → erfüllt`) richtig; `sechsMonate_mono_ausschreibung` (spätere Ausschreibung, bleibt erfüllt) und `…_mono_beginn` (früherer Beginn, bleibt erfüllt) richtig;
  `unterschriften_mono` (mehr Arbeitnehmer, nie weniger Unterschriften) richtig; `wahlvorschlag_mono` (mehr Unterschriften machen nichts ungültig) richtig; `indiz_ab_drei_mitgliedern` (`offen ↔ soll ≤ 2 v`) richtig; `indiz_ein_ausscheiden` (`ja ↔ soll ≤ 2`) richtig.
* **Gekennzeichnet als Entfaltung der Definition (ausgewiesen):** `unterschriften_none_iff`, `endetVorzeitig_ja_iff`, `endetVorzeitig_nein_iff`, `indiz_ja_iff`, `indiz_sonst_offen`: im Kopf des Moduls und in den Docstrings so bezeichnet, kein Vortäuschen. Nicht gekennzeichnet war das erste Glied von `unterschriften_doppelte_mitgliederzahl` (4.2).
* **Keine bestehende Definition geändert:** die Diff-Zeilen mit `-` sind allein die `FRAGEN_GRUPPE`-Zeile; `ArbVG/Wahlrecht.lean` ist unverändert (`git diff main...pr930 -- AustrianLawLean/ArbVG/Wahlrecht.lean` leer). Kein neues `structure`, keine Voreinstellung (Ratchet 1 467 von 1 467), keine `Wertung := .ja/.nein`.
* **Größenwächter:** `site/befunde.md`, `site/faelle.md` nicht angefasst; `site/module.md` plus eine Zeile (kein Ausnahmefall); `verify/check_seitengroesse.sh` Ausgang 0, alle Ausnahmen unverändert.

## Klasse 3

**3.1 `Fragen/Betriebsratswahl.lean` Zeile 21, `frage_kandidatur_sechs_monate`: „Kürzer als 181 Tage reicht für niemanden, 184 Tage genügen immer“ ohne die Hypothese der Sätze.** `sechsMonate_unter_181` und `sechsMonate_ab_184` gelten für gültige Daten ab dem Jahr 2000
(`h1`–`h4`); die Antwort verschwieg das, die Aussage „für niemanden … immer“ ging über die bewiesenen Sätze hinaus. Dasselbe fehlte im Modulkopf von `WahlrechtAllaussagen.lean`. **Behoben:** Antwort („bewiesen für gültige Daten ab dem Jahr 2000“) und Kopf („alle Sätze für gültige Daten ab dem Jahr 2000“) ergänzt.

## Klasse 4

**4.1 `wahlbar` (`Wahlrecht.lean`): die Arbeitnehmereigenschaft (`k.arbeitnehmer`) war durch keinen Satz und kein Beispiel geschützt** (Mutationstest: Mutant „Arbeitnehmer nicht in `wahlbar`“ überlebte; die Beispiele des PR haben Arbeitnehmer `ja`, oder das Ergebnis ist schon wegen 17 Jahren `nein`). `aktivWahlberechtigt` hat das über `aktiv_ab_sechzehn`.
**Behoben:** neue Sätze `wahlbar_kein_arbeitnehmer` (Zeile 260: kein Arbeitnehmer, nie wählbar, gleich was sonst zutrifft) und `wahlbar_arbeitnehmer_offen_nie_ja` (Zeile 268: bei offener Arbeitnehmereigenschaft nie `ja`), zwei Beispiele im `example` zu den Wählbarkeitssätzen (`arbeitnehmer := nein` ergibt `nein`, `offen` ergibt `offen`), Eintrag im Modulkopf.

**4.2 `unterschriften_doppelte_mitgliederzahl` (Zeile 80):** als »Satz« bezeichnet, aber das erste Glied (`unterschriftenNoetig n = some (2 * mitgliederzahl n)`) entfaltet nur die Definition; neu sind die Schranken 2 und 8. **Behoben:** Docstring sagt es (»ausgewiesen«).

**4.3 `WahlrechtAllaussagen.lean`, Modulkopf, Wählbarkeits-Aufzählung:** nannte nur „Z 1 und Abs 3“; die Sätze betreffen auch Abs 1 allgemein (Arbeitnehmer); mit 4.1 angepasst („§ 53 Abs 1 und Abs 3“).

**4.4 Anführungszeichen:** „…“ für Nicht-Normwortlaut an vier Stellen: `Fragen/Betriebsratswahl.lean` Zeile 43 („dauernde“, Normwortlaut ist „dauernd“), Zeile 44 („nein“, „offen“ sind Modellwerte); `WahlrechtAllaussagen.lean` „Nicht modelliert“ (Kopf) und („feststehend schlägt offen“) (Docstring `endetVorzeitig_ja_iff`).
**Behoben:** in »…« gesetzt.

## Mutationstest

Arbeitskopien nur im Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/27ecc629-fd1a-4d6b-8c31-00359541f4a5/scratchpad/pr930` (keine Datei im Arbeitsbaum): `A.lean` = `ArbVG/Wahlrecht.lean` + `ArbVG/WahlrechtAllaussagen.lean` + `Fragen/Betriebsratswahl.lean` in einer Datei, dazu eine Kopie von `mitgliederzahl`
samt `mitgliederzahl_mono` und `mitgliederzahl_pos_iff` aus `ArbVG/Betriebsrat.lean` (damit sie mutierbar ist). Lean nur über `tools/begrenzt.sh lake env lean -M 3072` (`BEGRENZT_MAX=5G`); Kontrolllauf ohne Mutation: Ausgang 0. Mutiert wurde nur Code außerhalb von Kommentaren und Beweisen (Definitionen, Satzaussagen, Beispiele): jede Zahl um ± 1,
`≤`/`<`/`≥`/`>`, `∧`/`∨`, `&&`/`||`, `+`/`-`, `min`/`max`, `true`/`false`, `some true`/`some false`, `ja`/`nein`/`offen` untereinander, `.le`/`.lt`, einzeln.

* **Mechanisch, Arbeitsbaum nach meinen Änderungen:** **688 von 1 020** getötet. Davon im PR (`WahlrechtAllaussagen`, `Fragen/Betriebsratswahl`): 442 von 608; die Satzaussagen (`theorem`) 310 von 371, die `example` und Fragen-Beispiele 132 von 237. Im Stand des PR (vor meinen Ergänzungen, Zählung mit etwas gröberem Erkennen von Strukturaktualisierungen `{ k with … }`): 498 von 695.
* **Gezielt (55 Mutanten an den Definitionen von `Wahlrecht.lean` und `mitgliederzahl`):** **52 von 55** getötet (aktives Wahlrecht ohne Wahltag oder Stichtag oder Arbeitnehmer, `oder` statt `und`; Sechsmonatsfrist 5 und 7 Monate, `lt`, verdreht, ohne Ausschreibung; `wahlbar` ohne eine der Ausschlussgründe, Heimarbeiter invertiert, Abs 5 ignoriert oder mit `und`; Schwellen
  5/101 für die Unterschriften, doppelte/einfache/`+ 1` Zahl; Wahlvorschlag mit Drittel, ohne Deckel, ohne Wahlwerber, `<`, `max`, Deckel `+ 1`; Indiz mit `≤`, ohne Rechtssatz, `< 1`, Drittel, `und`, sonst `nein`; `endetVorzeitig` mit `und` oder ohne Z 1 oder Z 7; Mitgliederstaffel an allen Schwellen). **Im Stand des PR überlebte 1** (Arbeitnehmer in `wahlbar`, 4.1),
  durch meine Ergänzung getötet; die übrigen 3 Überlebenden sind äquivalent oder Plateau: `und x ja` statt `x` (gleich), Schwelle `n < 100` statt `n < 101` bei `mitgliederzahl` (4 + 99/100 = 4, gleich), Zeuge `20 2 4` → `20 2 5` im Beispiel von `Wahlrecht.lean` (beide ungültig).
* **Abhängigkeit `Datum` (`plusMonate`, `le`, `tageImMonat`, `toTag`):** 14 von 14 getötet (Klemmregel weg oder `max`, `monat - 1` fehlt, `/ 13`, `% 12`, `le` mit `≤` im Jahr oder Monat, `<` oder verdreht im Tag, 30 statt 31 Tage, Februar ohne Schaltjahr, April mit 31, `toTag` ohne `- 1`); alle schon in `Datum.lean` selbst durch die Sätze `monate_laenge` und Verwandte, gemessen mit Überlagerung der mutierten `Datum.lean`.
  Gesamt: **754 von 1 089** (688 + 52 + 14).
* **Definitionen:** `Wahlrecht.lean` 45 von 45 getötet (ohne die Kopie von `beispielKandidat`, ein Testwert: 9 von 16, die übrigen sind Plateau: Alter 29 oder 31 ändert keine Aussage); `mitgliederzahl` bis 100 Arbeitnehmer 19 von 19.
* **Erklärung der Überlebenden** (332 von 1 020: 20 in der Kopie von `mitgliederzahl`, 146 in den schon bestehenden Sätzen und Beispielen von `Wahlrecht.lean`, 166 im PR): (a) **Kopie von `mitgliederzahl`:** nur die Zweige ab 101 Arbeitnehmern (`n < 101` → `≤ 101`/`< 102`/`< 100`, `+ 1`/`- 1` im Hundertersatz und im Vierhundertersatz); die Sätze des PR betreffen höchstens 100 Arbeitnehmer
  (`unterschriftenNoetig` gibt ab 101 `none`), im Original sichern `mitgliederzahl_grenzen` und `mitgliederzahl_hundert_bruchteile` diese Zweige. (b) **Bestehende Beispiele in `Wahlrecht.lean`:** nicht Teil des PR, Plateaus (Beispielwerte, die nicht an der Grenze stehen). (c) **PR, `theorem`-Aussagen (61):** ausnahmslos Abschwächungen der Voraussetzung oder Schlussfolgerung
  (`h : a ≤ 100` → `< 100`, `h : w.alterAmStichtag < 16` → `< 15`, `3 ≤ soll` → `4 ≤ soll`, `1 ≤ soll` → `2 ≤ soll`, `+ 184 ≤` → `+ 185 ≤`, `+ 181 <` → `+ 180 <`, `2 ≤ 2 * mitgliederzahl n` → `1 ≤ …`, `≤ 8` → `≤ 9`); die schärferen Fassungen (`+ 183`, `+ 182`, `soll ≥ 2`, `≤ 7`) sind getötet, die Originale also scharf.
  (d) **PR, Beispiele (105, davon 28 mit `∧` → `∨`):** `∧` → `∨` über wahre Gliedern bleibt wahr; Verschiebung eines Werts, der nicht an der Grenze steht (Plateau: 99 statt 100 Arbeitnehmer gibt wieder acht Unterschriften, ein Wahlwerber mehr oder weniger bei zehn). Die Grenzen selbst sind durch die Allaussagen und die Paare im selben Beispiel
  geschützt (180/181 und 183/184 Tage, 2/3 Unterstützer): deren Mutanten sind getötet.
* **Nicht mutiert:** `site/`-Dateien und die Prosa der Fragen und Docstrings sind kein Code; Zahlen in der Prosa (181, 184, 182, 185, 6 Unterschriften, 8) wurden von Hand nachgerechnet (Achse 1).

## Gate (Arbeitsbaum nach meinen Änderungen)

`tools/begrenzt.sh lake build AustrianLawLean --wfail`: 0; `verify/check_sources.sh`: 0 (Kernlogik 1 467 von 1 467, 0 harte Verstöße); `tools/begrenzt.sh lake env lean verify/Axioms.lean`: 0 (203 700 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`);
`python3 verify/test_ris.py`: 0 (19 Tests); `verify/check_snapshots.sh`: 0; `verify/check_links.sh`: 0; `python3 verify/kernlogik.py`: 0; `verify/check_seitengroesse.sh`: 0 (alle Ausnahmen unverändert, `site/befunde.md` und `site/faelle.md` nicht angefasst);
`python3 tools/zitate.py` auf beiden neuen Dateien: 0.

## Geänderte Dateien (Arbeitsbaum, nicht committet)

`AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean` (zwei Sätze und zwei Beispielglieder zu `wahlbar`, Ausweisung, Anführungszeichen, Kopf), `AustrianLawLean/Fragen/Betriebsratswahl.lean` (Hypothese „ab dem Jahr 2000“, Anführungszeichen), diese Berichtsdatei.

## Issue-Kandidaten

1. **ArbVG § 53 Abs 1 Z 2: Wie wird die Sechsmonatsfrist gezählt, und gilt § 32 AVG (über § 169 ArbVG) für eine Beschäftigungsdauer?** Das Modell (`ArbVG.Wahlrecht.sechsMonateBeschaeftigt`) wertet den Tag sechs Monate nach Beginn schon als erfüllt; nach § 32 Abs 2 AVG im strengen Wortlaut („mit dem Ablauf“) wäre es der Folgetag, die Schranken lägen bei
   182 und 185 Tagen. Der Kopf von `Wahlrecht.lean` nennt die Rechnung »Monatsregel des § 32 Abs 2 AVG«, ohne den Unterschied; die Beispiele `wahlbar_sechs_monate` (15. Jänner bis 15. Juli) und `wahlbar_sechs_monate_klemmregel` tragen dieselbe Lesart. Zu suchen: Rechtsprechung (die eine Abfrage `§ 53 ArbVG` fand keine), Kommentare, ob der Tag des Beschäftigungsbeginns als voller Tag zählt.
2. **ArbVG § 55 Abs 4 Satz 3: Unterstützungsunterschriften ab 101 Arbeitnehmern** (`unterschriftenNoetig` gibt `none`; „für je weitere 100 Arbeitnehmer … je eine weitere Unterschrift“, ab 1001 je weitere 400). Der Wortlaut lässt offen, ob bei 101 schon eine weitere Unterschrift fällig ist (Bruchteile?). Modellierungsauftrag, niedrige Dringlichkeit.
3. **Brücke von der Arbeitnehmerzahl zur Sollzahl des Indizes:** `funktionsunfaehigkeitsIndiz` nimmt die Sollzahl als Eingabe; ein Satz `mitgliederzahl` → Indiz bei einem ausgeschiedenen Mitglied (für 5 bis 19 Arbeitnehmer `ja`, ab 20 `offen`) könnte die Aussage von `indiz_ein_ausscheiden` für den Leser an die Arbeitnehmerzahl binden (Docstring verweist heute nur darauf). Optional.

## CORRECTIONS.md-Kandidat

Keine. Es gibt keinen Fund der Klasse 1 oder 2; 3.1 und die Klasse-4-Funde sind Klarstellungen und neue Absicherungen an neuer Prosa des PR, keine Korrektur eines veröffentlichten Ergebnisses.
