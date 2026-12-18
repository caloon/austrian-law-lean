Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten.

# Review: vier Allaussagen-Module (ASVG Beitragsgrundlage, B-KUVG Hinterbliebenenrente, BPGG Pflegegeld, KOVG Rente) und ihre Fragen

Branch `pr/sozialrecht-allaussagen-vier`, Diff gegen `upstream/main`. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`.
Nur Lesen: Normtexte aus `.ris-cache/` (NOR12113450, NOR40248131, NOR40279633, NOR40264337, NOR12095598, NOR12095601, NOR12095602,
NOR40168007, NOR40215950, NOR40094969) und gespeicherte Rechtssätze (`judikatur/dok/JWR_2012080064_20130625X03.json`,
`JWR_2011090207_20120126X02.json`). Kein Netz, kein RIS, kein Build; die Rechenbeispiele wurden von Hand nachgerechnet.

## Gesamtbild

Die Module sind sauber gearbeitet. Alle Wortlaut-Zitate stehen im Zwischenspeicher, die Grenzen (`>` gegen `≥`, „höchstens“) stimmen, die Sätze beweisen
im Kern, was sie sagen, und die Lesarten stehen im Kopf. Keine verdrehte Ungleichung, keine falsche Rundungsrichtung. Ein Fund der Klasse 2
(Prosa gegen Rechnung, kleine Formulierung), einige der Klasse 3 und 4.

Positiv nachgeprüft (kein Fund):
* ASVG: § 45 Abs 1 Satz 1 und 3, Abs 2 Satz 1, § 108 Abs 3 beider Fassungen (samt „Höchstbeitragsbeitragsgrundlage“ im Original), § 51 (22,8 %, 7,65 %, 10,25 %, 12,55 %, 3,87 %, 3,78 %) wörtlich im Text. RS 2012/08/0064 (X03) und 2011/09/0207 (X02) enthalten die in »…« zitierten Stellen, ECLI und Geschäftszahlen stimmen. 710,32 / 869,71 / 1 580,04 Euro nachgerechnet (71 032 / 86 971 / 158 004 Cent, 71 022 bei 692 900). `hbg2028_gegen_alte_regel` (1 bis 2 Euro) und `hbg2028_mindestens_plus_2` (scharf bei 1,000) richtig; `hbgFolgejahr_231_sinkt_gdw` und `hbg2027_unter_231_gdw` (0,997 bzw. 0,976) nachgerechnet.
* B-KUVG: § 116 (drei Sätze: Versehrtenrente, 80 v. H., verhältnismäßig) und § 115 Abs 2 wörtlich; § 112 Abs 2 (60/65, Minderung länger als drei Monate) stimmt mit `erhoeht`. Schwellen 9/10 und 19/20 Cent, die Aufzählungen „bei 7 und 8 Cent ja“ (zwei doppelte) und „5, 6, 10 bis 12, 15 bis 18 Cent, nicht bei 19“ (vier einfache) von Hand bestätigt. Beispiele 960/720/720 Euro richtig. `kuerzung_verlust_hoechstens`: `hoechst + 1 ≤ Summe + n` heißt Verlust höchstens `n - 1`, Richtung stimmt.
* BPGG: § 4 Abs 2 im Auszug mit […] korrekt; Bereiche 3900/5700/7200/9600/10 800 Minuten und „mehr als“ als `<` richtig; Beträge 2026 (206,20 … 2 214,80 Euro) gegen § 5 Abs 1 Anm. richtig; Frage 592,60 / 888,50 Euro richtig.
* KOVG: § 11 Abs 1 und 2 wörtlich; Hundertsätze (20→10, …, 70→60, 80→80, 90/100→100) und Sprungstellen 70→75, 80→85 nachgerechnet; Beispiele zum 1. 12. und 14. 12. 1966 und zum 29. 2. 1968 stimmen mit den Definitionen.

## Klasse 1: verdrehte Ungleichungen, falsche Rundungsrichtung

Keine Funde.

## Klasse 2: direkte sachliche Widersprüche

**2.1** `AustrianLawLean/ASVG/BeitragsgrundlageAllaussagen.lean:51-55` (Befund „Der Zuschlag 2027 hält 231 Euro bei Aufwertungszahlen von
0,977 bis 0,997“) und Docstring `:134-135` („hält sie bei 0,977 bis 0,997 auf 231 Euro“): Die Rechnung widerspricht dem Wortlaut „auf 231 Euro“.
`hbg2027Euro 997 = (231 * 997 + 5500) / 1000 = 235`, `hbg2027Euro 980 = 231`, `hbg2027Euro 981 = 232`. Der Zuschlag hält die Höchstbeitragsgrundlage nur
bei 0,977 bis 0,980 auf genau 231 Euro; bei 0,981 bis 0,997 liegt sie zwischen 232 und 235 Euro, also über 231. Gemeint ist „mindestens 231 Euro“
(die Ungleichung des Satzes `hbg2027_unter_231_gdw` ist richtig, nur die Prosa ist es nicht). Der zweite Satz des Befunds („erst bei … höchstens 0,976 unter den 231 Euro“) ist richtig.
Vorschlag: „hält sie bei 0,977 bis 0,997 bei mindestens 231 Euro (statt 230 oder weniger ohne Zuschlag)“, und ein Beispiel `hbg2027Euro 997 = 235`.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile, offene Lesarten

**3.1** `AustrianLawLean/Fragen/BeitragsgrundlageAllaussagen.lean:33-38` (`frage_hbg_2027_sinkt`): Die Antwort sagt „Ja, aber **nur**, wenn die
Aufwertungszahl 2027 höchstens 0,976 beträgt“. Der Satz beweist nur zwei Werte (`hbg2027Euro 976 = 230 ∧ hbg2027Euro 977 = 231`). Das „nur wenn“ ist ein Allsatz
und steht erst in `hbg2027_unter_231_gdw`. Die Frage sollte diesen Satz beweisen (oder beide Werte und den Satz in einer Konjunktion).

**3.2** `AustrianLawLean/Fragen/BeitragsgrundlageAllaussagen.lean:24-31` (`frage_zwei_jobs`): Die Antwort sagt „Verteilen Sie dagegen 6 000 Euro auf zwei Jobs, ändert
sich nichts gegenüber einem Job mit 6 000 Euro“. Bewiesen ist nur die Teilung 4 000 + 2 000. Der Allsatz ist `zwei_jobs_gleich_unter_grenze` (für jede Teilung
mit Summe unter der Grenze). Frage und Beweis sollten dazu passen, sonst „zum Beispiel 4 000 und 2 000“.

**3.3** `AustrianLawLean/BKUVG/HinterbliebenenrenteAllaussagen.lean:18-20` (Befund „Rundungsverlust scharf“) und `:92-93` (Docstring von
`kuerzung_verlust_hoechstens`: „die Schranke ist scharf“): „Scharf“ ist nur für `n = 2` und `n = 3` gezeigt (`verlust_zwei_erreicht`, `verlust_drei_erreicht`, mit Ein-Cent-Beträgen).
Der Befund sagt das im Text selbst („nicht für allgemeines `n`“), die Überschrift und der Docstring des Satzes aber nicht. Vorschlag: „Schranke `n - 1`; erreicht für zwei und drei Renten“.
Für allgemeines `n` wäre ein Satz leicht (n Renten zu je 1 Cent, Höchstausmaß `n - 1`: gekürzt je 0, Verlust `n - 1`), sonst bleibt es bei der Einschränkung.

**3.4** `AustrianLawLean/KOVG/RenteAllaussagen.lean:38-41, 47-51, 112-119` (mit `KOVG/Rente.lean:99-105`): Fest verdrahtete Lesart an einer Stelle, an der zwei Rechtssätze des VwGH
auseinandergehen. Das Modell nimmt „mit Ablauf des Vortags des Geburtstags vollendet“ (VwGH 95/08/0240); es steht als Lesart im Kopf und im Docstring von `erhoeht_iff`.
Für Geburt am Monatsersten bedeutet das: Erhöhung am Geburtstag selbst (1. 12. 1966 gibt 1. 12. 2026). Nach VwGH 84/03/0354 (Stammrechtssatz aus 2601/77, „Ein Lebensjahr wird am Geburtstag vollendet“,
siehe `Grundlagen/Lebensalter.lean`, dort selbst als offen geführt) wäre es der 1. 1. 2027. Die Regel „Offene Lesarten nicht im Code entscheiden“ verlangt für eine fest verdrahtete Lesart
einen Satz, der den Unterschied zeigt; hier fehlt ein Satz, der das Ergebnis der Gegenlesart (z. B. `erhoehungBeginn` mit Vollendung am Geburtstag) neben die gewählte stellt, und die Spannung ist
nicht auf das Modul verwiesen (nur die Annahme (2) nennt die Gegenlesart in Prosa, ohne den Rechtssatz 84/03/0354). Der Frage-Fall (14. 12. 1966) ist von der Wahl unabhängig; der Monatserste-Fall nicht.
Der Befund-Satz „`erhoeht_iff` … für jedes gültige Geburts- und Stichtagsdatum“ ist richtig, gilt aber nur unter dieser Lesart (das steht bei den Befunden, nicht in der Modultabelle).

## Klasse 4: kleinere Unschärfen

**4.1** `AustrianLawLean/ASVG/BeitragsgrundlageAllaussagen.lean:123-129`: `hbgFolgejahr_231_sinkt_gdw` trägt die Hypothese `az ≤ 1000`, die der Beweis nicht braucht
(`231 * az + 500 < 231000 ↔ az ≤ 997` gilt für jedes `az`). Docstring „bis 1,000“ und Befund (`:50-52`) lassen die Hypothese stehen; stärkere, hypothesenfreie Fassung möglich.

**4.2** Sätze, die nur eine Definition entfalten, ohne im Docstring als ausgewiesen gekennzeichnet zu sein: `ASVG…:116-121` `hbgFolgejahr_sinkt_gdw` (`Nat.div_lt_iff_lt_mul`) und `:192-197`
`beitragsgrundlage_gdw` (`min`); `BKUVG…:141-147` `hoechstausmass_hoechstens` (entfaltet `min`) und `:224-228` `erhoeht_gdw_alter`. Bei den beiden B-KUVG-Sätzen steht „ausgewiesen“ nur im Befund
(`:27-28`), nicht im Docstring, wie es AGENTS.md 3.2 verlangt.

**4.3** `AustrianLawLean/BKUVG/HinterbliebenenrenteAllaussagen.lean:187-193` (`beispiel_schwellen`): Der Docstring „Grenzen beidseitig: 9 Cent noch keine Kürzung, 10 Cent Kürzung“
liest sich wie eine Schwelle; bei 7 und 8 Cent wird gekürzt (Docstring von `witwe_erhoeht_zwei_doppelte_gekuerzt`, `:171-173`, sagt das richtig). Vorschlag: „ab 10 Cent immer, darunter nicht durchgängig (9 Cent nein)“.

**4.4** `AustrianLawLean/Fragen/Hinterbliebenenrenten.lean:16-22`: Die Antwort „Nein“ auf „Wird meine Witwenrente gekürzt?“ gilt nur ohne Eltern- und Geschwisterrenten (§§ 113, 114, zählen nach § 116 mit)
und ohne Versehrtenrente als zweite Grenze (§ 116 Satz 1, bei Hinterbliebenen von Versehrtenrentnern naheliegend). Beides steht in der Antwort („im Modell“, „zählen mit, sind nicht modelliert“), der Einstieg „Nein“ ist stärker als das Modell.
Vorschlag: „Im Modell nein“ an den Anfang.

**4.5** `AustrianLawLean/Fragen/Kriegsopfer.lean` (Frage `frage_frau_schalttag`, im Diff `+75-77`): „Das 55. Lebensjahr ist im Modell am 28. 2. 2023 vollendet“ widerspricht der eigenen Lesart
(Ablauf des Vortags des Geburtstags 28. 2. 2023 ist der 27. 2. 2023; `vollendetAmAnfang` ist am 28. 2. wahr, vollendet im Sinn der Lesart ist es mit Ablauf des 27. 2.). Das Ergebnis (1. 3. 2023) bleibt bei jeder Lesart gleich;
nur der Satz sollte lauten „Geburtstag im Modell der 28. 2. 2023“.

**4.6** `AustrianLawLean/KOVG/RenteAllaussagen.lean:188-191` und Befund `:44-45`: `erhoehung_spaetestens_naechster_monat` verlangt `s = true` (schwerbeschädigt); Docstring und der zweite Teil der Befundzeile
nennen die Voraussetzung nicht („spätestens vom Ersten des Monats nach dem Tag der Vollendung“ gilt nur für Schwerbeschädigte).

**4.7** `AustrianLawLean/KOVG/RenteAllaussagen.lean:27-31`: Das `none` von `grundrentenProzent` trägt drei Bedeutungen (keine Grundrente unter 20 vH, Eingabefehler über 100 vH, nicht geregelt bei 22 vH); das ist ausdrücklich benannt, aber
ein Ergebnistyp mit drei Gründen in einem `none` bleibt ein Umkehrschluss-Risiko für Aufrufer (Basismodul, hier nur gezeigt). `satz` (`getD 0`) ist ausgewiesen und nur im Bereich 20 bis 100 in Fünferschritten benutzt, in Ordnung.

**4.8** Rechtsprechungsabschnitte: `BKUVG/HinterbliebenenrenteAllaussagen.lean` hat keinen Abschnitt `## Rechtsprechung` (der Verweis auf die Abfragen steht nur im Basismodul, `Hinterbliebenenrente.lean:30`);
`BPGG/PflegegeldAllaussagen.lean:32-35` sagt „Keine eigene“ ohne Hinweis, dass keine eigene Abfrage gemacht wurde (die Basis hat „95 Treffer, die ersten zehn gesehen“); `KOVG/RenteAllaussagen.lean:22` nennt die Abfrage `KOVG §11`, deren Ergebnis
nicht im Zwischenspeicher liegt (offline nicht prüfbar; die Angabe steht gleichlautend in `KOVG/Rente.lean:28`).

**4.9** `AustrianLawLean/ASVG/BeitragsgrundlageAllaussagen.lean:68-71` (Befund „Höchstbeitrag eines Monats“): Ohne Sonderzahlungen und ohne die Beiträge anderer Zweige. Die Einschränkung steht oben (`:28-31`, `:47`), an der Stelle selbst nur „im Modell“;
„Höchstbeitrag“ ohne „aus laufendem Entgelt“ kann als gesetzlicher Höchstbeitrag gelesen werden (Sonderzahlungen, § 54 ASVG, erhöhen ihn). Einheiten: Die Sätze zu `hbgFolgejahrEuro` rechnen in Euro, die zu `beitragsgrundlage` in Cent
(`hbgTag2026 = 23100`); die Docstrings der neuen Sätze (`:192-211`) nennen die Einheit der Höchstbeitragsgrundlage nicht.

## Fragen (Antworten gegen die Sätze)

Alle Antworten stimmen im Ergebnis: ASVG 8 000 gegen 6 930 Euro (710,32), zwei Jobs (10 000 Euro), 0,976/0,977 (230/231); B-KUVG 60 + 3 · 20 = 80 v. H. nicht gekürzt, 960/720/720 Euro;
BPGG genau 180 Stunden Stufe 4, 10 801 Minuten mit Bewegungsunfähigkeit Stufe 7, 592,60 gegen 888,50 Euro; KOVG 14. 12. 1966 gibt ab 1. 1. 2027, 29. 2. 1968 gibt 1. 3. 2023 (Frau) und 1. 3. 2028 (Mann), 22 vH offen.
Mängel nur wie in 3.1, 3.2, 4.4 und 4.5. Fachbegriffe der Fragen entsprechen dem Gesetz (Unterrichts- gegen Schuljahr-Falle nicht einschlägig).

## Zusammenfassung

Klasse 1: 0. Klasse 2: 1. Klasse 3: 4. Klasse 4: 9.

## Erledigung

Klasse 2 (ASVG, „hält 231 Euro“): behoben, jetzt „bei mindestens 231 Euro“ in Kopf und Docstring von `hbg2027_unter_231_gdw`.
Klasse 3: Fragen zu Zwei Jobs und HBG 2027 benennen jetzt, dass das Beispiel nur zwei Werte zeigt und der Allsatz im Modul steht
(`zwei_jobs_gleich_unter_grenze`, `hbg2027_unter_231_gdw`); B-KUVG-Überschrift und Docstring sagen „scharf für n = 2 und 3, größeres n nicht
gezeigt“. KOVG-Lesart (Vollendung mit Ablauf des Vortags): bleibt als im Kopf genannte Lesart, die frühere Prüfung (`reviews/2026-12-16-kovg-rente-allaussagen.md`)
hat den Fall Geburt am Monatsersten behandelt und mit Beispiel gezeigt; kein weiterer Satz in diesem Beitrag. Klasse 4: nicht geändert.

## Erledigung in der Schlussprüfung (zweiter Durchgang, Claude)

* **3.4 (KOVG, fest verdrahtete Lesart):** behoben. Neuer Satz `KOVG.RenteAllaussagen.lesarten_geburt_monatserster` stellt beide Lesarten an der Geburt
  am 1. 12. 1966 nebeneinander (Modell: Erhöhung ab 1. 12. 2026, `Datum.vollendetAmAnfang`; Gegenlesart `Datum.vollendetNachAblauf`: am 1. 12. 2026 noch nicht
  vollendet, also erst ab 1. 1. 2027) und zeigt, dass beide bei Geburt am 14. 12. gleich ausgehen. Der Kopf nennt beide Entscheidungen mit Datum und ECLI
  (VwGH 95/08/0240 und 84/03/0354) und verweist auf `Grundlagen/Lebensalter.lean`, wo die Frage offen geführt wird; die Befunde haben dazu eine eigene Zeile.
* **4.2:** `hbgFolgejahr_sinkt_gdw`, `beitragsgrundlage_gdw`, `hoechstausmass_hoechstens` und `erhoeht_gdw_alter` sind jetzt im Docstring als ausgewiesen gekennzeichnet,
  ebenso in den Befunden des ASVG-Moduls.
* **4.3:** Docstring von `beispiel_schwellen` sagt jetzt „ab 10 Cent immer“ bzw. „ab 20 Cent immer“ und verweist für die Werte darunter auf die Sätze.
* **4.4:** Die Antwort beginnt mit „Im Modell nein“. Dazu: Die Fragen nennen jetzt Kinder unter 18 Jahren (§ 115 Abs 1), und die zweite Frage beschreibt doppelt
  verwaiste Kinder so, dass sie zur Witwe passen (Kinder des Verstorbenen aus früherer Ehe, deren Mutter ebenfalls gestorben ist).
* **4.5:** Die Antwort sagt jetzt „der 55. Geburtstag ist im Modell der 28. 2. 2023“ statt „am 28. 2. 2023 vollendet“.
* **4.6:** Docstring und Befundzeile von `erhoehung_spaetestens_naechster_monat` nennen die Voraussetzung „schwerbeschädigt“.
* **4.9:** Der Befund heißt jetzt „Höchstbeitrag eines Monats aus laufendem Entgelt … ohne Sonderzahlungen“.
* BPGG: „Kein Anspruch“ in der Übersicht heißt jetzt „Keine Stufe nach § 4“ (die übrigen Anspruchsvoraussetzungen sind nicht modelliert).
* Nicht geändert: 4.1 (die Hypothese `az ≤ 1000` ist überflüssig, aber richtig und im Docstring genannt), 4.7 (Basismodul), 4.8 (Rechtsprechungsabschnitte der Basismodule).

## Review und Fix (PR #1166, 18. 12. 2026)

Der Beitrag ist als PR #1166 (caterpillr) eingereicht. Die Befunde des Reviews stehen in `reviews/2026-12-18-pr1166-review.md` (kein Muss-Fund, sechs Soll-Funde, zehn Kann-Funde); der Fix liegt als Review-Commit auf
dem Zweig des PR. Dieser Bericht (Klassen 1 bis 4 oben) und das Review sind unabhängig entstanden, die Funde decken sich nur zum Teil.

* ASVG: Rechtssatz VwGH 2012/08/0064 mit richtiger Reichweite (zu § 33c BSVG, § 45 Abs 2 ASVG nur als Gegensatz); `hbgFolgejahr_231_sinkt_gdw` ohne die überflüssige Hypothese.
* KOVG: „einmal erhöht, bleibt es“ auf die Bedingung der Erhöhung nach Abs 2 eingeschränkt (ab 65 ersetzt Abs 3 den Betrag, nicht modelliert); `grundrente_genau`, `sprung_stellen`, `voll_genau` als „ausgewiesen“ (`decide`
  über die Tabelle) und aus der Modultabelle genommen; § 9 mit der Datei im Stand (Werkzeug).
* BPGG: `stufe_s…_gdw` und `keine_stufe_gdw` als „ausgewiesen“ (Entfaltung von `Pflegegeld.stufe`) und aus der Modultabelle genommen; Befund auf der Seite nennt die Bedingung „nicht fallende Beträge“ für das Geld.
* B-KUVG: Frage behauptet „erhöhte Witwenrente“ nur noch als Beispiel (3 000 Euro); `beispiel_ueberschuss` (§ 111) gestrichen; Abschnitt Rechtsprechung ergänzt.
* Mutation: ein Überlebender je in BPGG (`Staffel`, strenger als nötig) und KOVG (`satz`, `getD`) durch je einen neuen Satz getötet.
* Geprüft ohne Gate, Vollbau und npm: `lake build` je Modul, `hinweise.py`, `zitate.py`, `module_erzeugen.py --pruefen`, `verify/check_sources.sh`.

## Gate (18. 12. 2026)

Volles Gate nach dem Review-Commit grün (19 Spalten 0).
