# Review: ZivMediatG, LiegTeilG, JournG, KatFG (neu), zweite Durchsicht

Gemini nicht verfügbar (Kontingent erschöpft); zwei unabhängige Durchsichten durch je einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`: Teil A (Rechtstext gegen Logik gegen Lean), Teil B (nur die Lean-Aussagen). Dazu eine blinde Nachrechnung der 20 Fragen aus den reinen Gesetzestexten (alle Ergebnisse stimmen mit dem Modell überein; Abweichung nur bei der Postlauf-Frage zu § 6 Abs 2 LiegTeilG und der Zählung der Kündigungsfrist in § 4 JournG, beides als Lesart ausgewiesen, siehe Erledigung). Keine Funde der Klasse 1 oder 2.

## Erledigung (Klasse 3)

| Fund | Erledigung |
|---|---|
| `einspruchHemmt`: „hemmt“ gilt nur beim Einspruch nach § 4, nicht nach § 14 und § 20 | Docstring unterscheidet jetzt die drei Fälle |
| Postlauf-Lesart als geklärt dargestellt; `frage_einspruch_post` sagt „Offen“, der Satz beweist „nein“ | Antwort nennt beide Lesarten und sagt, dass der Satz nur für die Lesart „Einlangen entscheidet“ gilt; Befund heißt „im Modell (Lesart, Wortlaut zweideutig)“ |
| `frage_freie_mitarbeiterin`: „Ja“ trotz offener Wertungen | Antwort beginnt mit „Offen“ |
| `frage_wien_ohne_sockel`: „außergewöhnlich“ (§ 5a Abs 1) fehlt | Antwort nennt die Voraussetzung als Wertung |
| JournG: „wächst nur an den Fünfjahresgrenzen“ nicht bewiesen | Befund (Modul und `site/befunde.md`) auf das Bewiesene zurückgenommen |
| `site/befunde.md` KatFG: „überhaupt keine Fondsmittel“ ohne Lesart und Zeitbezug | Satz nennt Lesart, Fassung und was `uebertragene_strasse_nie_z1` wirklich beweist |
| KatFG `Landesmittel`: § 5b Abs 3 als „nicht modelliert“ und doch modelliert | Eintrag sagt „nur vergröbert“ und nennt `zuschussMitNachweis` eine Vereinfachung |
| Modultabelle nannte `folge_genau_eines` | Name auf `folge_anspruch_gdw` geändert (Modul und `site/module.md`) |

Klasse 4 (Schreibweisen, fehlende Verfeinerungsschnittstelle für `Sanktion.offen` und `zuschussMitNachweis`, einzelne Nicht-Leerheits-Beispiele): nicht geändert, als Hinweise im PR-Text unter „Offene Fragen“ genannt.

## Schlussprüfung (Claude, vor dem PR)

Alle in den Modulen genannten Rechtssätze (18 RS-Nummern des OGH, die VwGH-Rechtssätze zu 2006/06/0220, Ra 2020/03/0048, 2007/06/0316,
2006/17/0381 und 2013/15/0149) wurden am 17. 12. 2026 im RIS abgerufen und mit den Zitaten verglichen: alle Zitate stehen im Wortlaut.
Danach geändert:

| Punkt | Änderung |
|---|---|
| Hausstil: wörtliche Rechtsprechung stand in „…“ statt »…« | 31 Zitate aus Rechtssätzen in »…« gesetzt; `tools/hinweise.py` prüft jetzt 20 davon gegen den gespeicherten Wortlaut (0 Fehler), eigene Wörter in ‚…‘ |
| `ZivMediatG/Eintragung.lean`: ‚Art 1 Abs 2 Satz 2 EuFrÜb‘ | Die Ausnahme für zurückberechnete Fristen steht in Art 1 Abs 1 letzter Satz; die Nicht-Verschiebung des letzten Antragstags ist jetzt als Lesart mit Grund (VwGH Ra 2020/03/0048, Rechtssatz L01: zumindest drei Monate für die Behörde) und mit dem Gegenbeispiel (15. 3. 2031 ist ein Samstag) im Kopf und an `fenster_grenzen` genannt |
| `JournG/Kuendigung.lean`: Zählung des § 4 fest verdrahtet, ohne Satz zur anderen Lesart | `kuendigungsfristMonateSpaet`, `lesarten_zaehlung`, `lesarten_hoechstens_ein_monat`; Frage `frage_kuendigungsfrist_sieben_jahre` antwortet ‚Im Modell ja, nach einer Lesart‘ und nennt fünf Monate nach der anderen |
| Befund zu § 4 JournG sprach von ‚der Kündigungsfrist‘ | jetzt ‚die gesetzliche Kündigungsfrist des § 4‘ (eine längere Vereinbarung bleibt möglich) |
| `LiegTeilG/Aufforderung.lean`: `einspruchHemmt` (Bericht A, Klasse 3 Nr. 1; nur der Docstring war angepasst) | umbenannt in `einspruchRechtzeitig`, Satz `einspruch_vor_ende_rechtzeitig` |
| `KatFG/Landesmittel.lean`, Befund zur Rücklage (Bericht A, Klasse 4 Nr. 3) | nennt jetzt die Grundregel des § 5 Abs 1 Satz 3 und was außen vor bleibt (§ 5 Abs 2a, § 5a Abs 5) |
| Abdeckung: Übergangs- und Inkrafttretensbestimmungen nirgends erwähnt | unter ‚Nicht modelliert‘ ergänzt: LiegTeilG § 39 und Art II BGBl. Nr. 166/1961, JournG §§ 13, 21, 24, ZivMediatG §§ 35, 36, KatFG § 6 |
| `site/befunde.md`, LiegTeilG: ‚darf …, wenn‘ | ‚nur …, wenn‘, mit ‚offenbar‘ und der Dienstbarkeit (§ 13 Abs 3 und Abs 4 Z 4) |

## Bericht A (Rechtstext, Logik, Lean)

### Review A: ZivMediatG, LiegTeilG, JournG, KatFG (Module, Fragen, Fälle)

Zuschnitt: alle neuen Dateien unter `AustrianLawLean/ZivMediatG`, `LiegTeilG`, `JournG`, `KatFG`, `Fragen/{Mediation,Grundstuecksteilung,Journalisten,Katastrophenfonds}.lean`,
`Faelle/{Mediationsvergleich,Grundstuecksabtrennung}.lean`. Gegengeprüft gegen die Normtexte in `fleet/state/ris-cache/NOR<nr>.txt` (Wortlaut der Zitate,
Zahlen, Daten). Nichts gebaut, nichts verändert. Das lokale Verzeichnis `.ris-cache/` enthält keine Rechtssatztexte; alle RS-Zuschreibungen (X01, X04, L01, L02,
RS0121708, RS0122077, RS0127270, RS0063083, RS0112496, RS0121566, VwGH 2006/17/0381) konnten daher offline **nicht** gegen den Rechtssatzwortlaut geprüft
werden; intern sind sie widerspruchsfrei und überall als Anwendung oder Analogie gekennzeichnet, wo sie über den Wortlaut gehen.

Methode: Jede Zahl, Grenze und Verknüpfung wurde gegen den Normtext nachgerechnet (Wochentage 2026/2027 und Ostern 2027 nachgeprüft, Summe der KatFG-Anteile je
Zeitraum = 100 vH, Sockelanteile = 1 000 Promille, Rechenbeispiele 2024 und Burgenland, 77 Hemmungstage, 16. 6. 2027). Alle Grenzen sind beidseitig abgesichert.

## Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Keine Funde. Geprüft: `Eintragung.antragRechtzeitig` (Fenster ein Jahr bis drei Monate vor Ende, Richtung stimmt), `Pflichten.darfVernichten`, `Abschreibung.abs3`, `abs4Z1`,
`abs4Z3`, `flaecheOk` (100 mal Summe höchstens 5 mal Fläche), `Veraeusserung.halbeJahresentgelte` (angefangenes Jahrfünft nach zehn Jahren: 10 J + 1 Tag = 4 halbe,
15 J = 4, 15 J + 1 Tag = 5), `kuendigungsfristMonate`, `urlaubWerktage`, `Verteilung.teile` (Abrunden, Summe 0 bis 5 Cent unter der Basis),
`zuschussInnerhalbGrenze`, `Landesmittel.gekuerzt`, `ruecklageNach`.

## Klasse 2 (direkter sachlicher Widerspruch)

Keine Funde.

## Klasse 3 (überzogene Behauptung, nicht mitbewiesene Teile)

1. **`LiegTeilG/Aufforderung.lean`, `einspruchHemmt`, `einspruch_vor_ende_hemmt`, Docstring von `rechnerischesEnde`.** Die Funktion wird als Frist für den Einspruch nach
   § 4 (Aufforderung), § 14 Abs 1 und § 20 Abs 1 beschrieben, ihr Ergebnis `ja` aber als „der Einspruch hemmt die Abschreibung (§ 9 Abs 1)“. § 9 Abs 1 gilt nur für den
   Einspruch gegen die Aufforderung vor der Bewilligung. Beim Einspruch nach § 14 und § 20 ist die Abschreibung schon bewilligt, es gibt nichts zu hemmen (§ 14 Abs 1
   Satz 5 verweist nur auf § 6 Abs 2, § 7 und § 10, nicht auf § 9; die Folge ist die Wiederherstellung des früheren Grundbuchsstandes, Satz 4). Name und Docstring sagen
   mehr als die Norm für zwei der drei Anwendungsfälle. Vorschlag: Ergebnis als „rechtzeitig“ benennen (`einspruchRechtzeitig`), die Hemmung nur im Fall des § 4 nennen.
2. **`LiegTeilG/Aufforderung.lean`, Befund „Die Postlaufzeit hilft nicht“, Docstring `einspruchHemmt` (Postlauf), Annahme (9); `Fragen/Grundstuecksteilung.lean`,
   `frage_einspruch_post`.** Befund-Überschrift und Docstring behandeln die Deutung von § 6 Abs 2 Satz 2 (Einlangen entscheidet) als geklärt; die Frage antwortet
   dagegen zu Recht „Offen“ und nennt beide Lesarten, und Annahme (9) gibt zu, dass die allgemeine Regel für die Postaufgabe gerichtlicher Eingaben „nicht geprüft“ ist.
   Der Ergebnistyp hat für diese Unsicherheit keinen Offen-Ausgang: `einspruchHemmt … ⟨2026, 11, 13⟩ = .nein` (bewiesen in `frage_einspruch_post`) gibt „verspätet,
   zurückzuweisen“ aus, obwohl der Autor die Gegenlesart für möglich hält. Nach AGENTS.md (ehrliche Ergebnistypen) darf eine offene Rechtsfrage nicht als `nein`
   erscheinen; mindestens müsste die Postlauf-Lesart als Wertungsparameter (wie `karfreitag`) in der Funktion stehen, die Befund-Überschrift „Lesart“ tragen.
3. **`Fragen/Journalisten.lean`, `frage_freie_mitarbeiterin`.** Die Frage nennt: schreibt frei, regelmäßig, nicht nebenbei, ohne eigene Firma. Offen bleiben „kein
   Arbeitsverhältnis“, „im Wesentlichen persönlich“ und (nach der Lesart des Modells zusätzlich verlangt) „wirtschaftliche Abhängigkeit“. Die Antwort beginnt trotzdem mit
   „Ja, wenn alle Wertungen so ausfallen“, bewiesen wird nur `staendigerFreier musterFreie = .ja`, das alle Wertungen als `ja` setzt. Richtig wäre „Offen“ (die
   Tatsachen der Frage allein ergeben `.offen`, nicht `.ja`), mit Nennung der drei offenen Merkmale.
4. **`Fragen/Katastrophenfonds.lean`, `frage_wien_ohne_sockel`, ebenso `frage_landesstrassen_burgenland` (Annahmen).** Die Frage nach „kleinen Schäden“ wird mit „Ja“ beantwortet
   (jeder Euro sei Bemessungsgrundlage, der Fonds ersetze 50 vH). § 5a Abs 1 verlangt „außergewöhnliche Schäden an Straßen“; das Modul führt das ausdrücklich unter
   „Nicht modelliert“. Die Antwort nennt als Annahmen Schadensjahr, Übertragung und Mittelreichweite, aber nicht „außergewöhnlich“; bei „kleinen“ Schäden ist gerade
   das fraglich. Die Antwort müsste „Offen“ lauten oder die Annahme „außergewöhnlicher Schaden“ nennen; dasselbe gilt für die Annahmenliste in der Burgenland-Frage.

## Klasse 4 (kleinere Unschärfen)

1. **`JournG/Veraeusserung.lean`, Zeile `-- Modultabelle: … folge_genau_eines …` und `site/module.md` (Zeile zu `JournG/Veraeusserung.lean`).** Der Satz `folge_genau_eines`
   gibt es nicht mehr (heißt `folge_anspruch_gdw`). Der Name steht in Code-Schrift und wird beim Bau gegen die API aufgelöst (`verify/check_links.sh`); er kann dort
   als unauflösbar scheitern. Modultabelle nachziehen, dann `python3 tools/module_erzeugen.py`.
2. **`KatFG/Landesmittel.lean`, Abschnitt „Nicht modelliert“, erster Punkt.** „`fondsquelle` und `zuschussVolkszahl` … gelten für die Fassung ab 2022“: Für `fondsquelle` gilt § 5a
   Abs 1 und § 3 Z 1 letzter Satz erst ab 2008 (§ 7 Abs 2g), nur § 5b gilt ab 2022. Zeitangabe trennen.
3. **`KatFG/Landesmittel.lean`, Befund „Die Rücklage ist nie über 30 Millionen Euro“ (`ruecklage_summe`).** Der Befund gilt nur für die Grundregel des § 5 Abs 1 Satz 3. Die
   Erhöhung nach § 5 Abs 2a und die gesondert geführte Rücklage nach § 5a Abs 5 (nach Satz 3 dort „nicht auf die Begrenzung anzurechnen“) stehen nur an anderer Stelle des
   Kopfes. Die Annahme gehört in den Befund selbst (AGENTS.md, Befunde abgrenzen).
4. **`ZivMediatG/Hemmung.lean`, `Mediation.fristende`, `fristende_verschiebung`.** Beschrieben als „Beginnt die Mediation innerhalb der laufenden Frist“, geprüft wird aber
   nur `beginn ≤ e0`. Ohne Eingabe für den Fristbeginn rechnet die Funktion für eine Mediation vor Fristbeginn alle Tage als Hemmung (Überhang), obwohl der Kopf die
   Hemmung des Anfangs als „nicht modelliert“ führt. Die Voraussetzung „nach Fristbeginn“ im Docstring und Befund nennen.
5. **`ZivMediatG/Eintragung.lean`, `streichungNachAbs2`, Parameter `antragUnentschieden`.** Docstring: „fristgerecht gestellter, noch nicht entschiedener Antrag“; der Parameter
   heißt und prüft nur „unentschieden“. Ein verspäteter Antrag (`antragRechtzeitig = false`) würde, wenn der Aufrufer `true` übergibt, die Streichung verhindern. Parameter
   als `antragFristgerechtUnentschieden` führen oder `antragRechtzeitig` in der Funktion verknüpfen.
6. **`JournG/FreieMitarbeiter.lean`, `anzeigeRechtzeitig`.** § 22 Abs 2 sagt „nach Ablauf der Kündigungsfrist“. Das Modell rechnet in `gesamtvertragEnde` den Monatsletzten,
   `anzeigeRechtzeitig` bekommt „ende“, ohne zu sagen, ob das Fristende der drei Monate (z. B. 15. 4.) oder der Monatsletzte (30. 4.) gemeint ist; `anzeige_grenze` benutzt
   den Monatsletzten, der Kopf nennt dazu nichts. Außerdem sagt der Kopf, eine Handlung „vor“ dem Abschluss gelte nicht als „nach“ ihm, rechnet aber die Hinterlegung am
   Abschlusstag selbst als rechtzeitig (anders als die Anzeige, die den Tag nach dem Ende verlangt); die Ungleichbehandlung als Lesart kennzeichnen.
7. **Neue Ergebnistypen mit Offen-Ausgang ohne Schnittstelle (AGENTS.md, AP 209b):** `ZivMediatG/Pflichten.lean`, `Sanktion` (Konstruktor `offen`) hat keine Instanz
   `Verfeinerbar` und keinen Satz `Monoton`; `KatFG/Landesmittel.lean`, `zuschussMitNachweis : Option Nat` (`none` für offen) ebenso. Zudem führt `zuschussMitNachweis` die
   Tatfrage (Nachweis erbracht) und die Wertung („vorwiegend für Zwecke der Feuerwehren“) in einer `Wertung` zusammen; das Modul gibt das zu, die Kernlogik-Regel (Tat- und
   Rechtsfrage getrennt) verbietet es in neuen Modulen. Folge ist hier gering (`nein` und `offen` sind getrennt ausgegeben, beide Fälle der Vermischung führen zum
   selben `some 0`), aber die Regel gilt für neue Module.
8. **`LiegTeilG/Aufforderung.lean`, Annahme (2), und Abschnitt „Befunde“ zur Frist.** Es heißt, eine Entscheidung zum Fristende für die Einspruchsfristen des LiegTeilG fand
   sich nicht. Die RIS-Dokumentation von § 6 selbst (`NOR40046946`) trägt aber den Hinweis: „Im Abs. 2 ist den Worten „Sonn- oder Feiertage“ durch das Europäische
   Übereinkommen über die Berechnung von Fristen, BGBl. Nr. 254/1983, derogiert worden.“ Das ist ein Beleg für die Anwendung des EuFrÜb gerade auf diese Frist und gehört in
   den Kopf (Fundstelle statt „nichts gefunden“). Er stützt Annahme (2), ändert das Ergebnis nicht.
9. **`LiegTeilG/Aufforderung.lean`, `rs0121708_ganzer_grundbuchskoerper`, `aufforderungAnwendbar`.** Der Rechtssatz betrifft den „nur aus einem Grundstück bestehenden
   Grundbuchskörper“; Theoremname und Docstring sagen „den ganzen Grundbuchskörper“ (für einen Körper aus mehreren Grundstücken trifft der Rechtssatz nichts). Die
   Konstruktor-Dokumentation `Gegenstand.ganzerGrundbuchskoerper` ist richtig, Name und Satz-Docstring zu weit.
10. **`LiegTeilG/Abschreibung.lean`, Annahme (5).** „… gilt als außerhalb des Zeitraums nicht, d. h. `abs4Z3` ist dann `false`“ ist eine verschachtelte Verneinung; gemeint ist: Eine
    spätere Abschreibung als die Bewilligung gilt als im Zeitraum (blockiert). Klarer formulieren. Der Kopf behauptet zudem „den Fall, den Menschen am häufigsten erleben“ ohne
    Beleg (Prosa).
11. **`KatFG/Verteilung.lean`, Befund zu Hagel und Frost.** Zitiert `hagel_versicherbar_nein_anerkennbar` für „versicherbare Schäden sind nicht anzuerkennen“; der Name sagt das
    Gegenteil („nein“ = nicht versicherbar, dann anerkennbar). Für die Aussage ist `versicherbar_schlaegt_offen` der passende Beleg (die Aussage steht als zweiter Teil des
    zitierten Satzes, ist also bewiesen, nur der Name führt in die Irre).
12. **`JournG/Kuendigung.lean`, `kuendigungsfristAuflassung (vereinbart jahre)`, `geltung`.** `vereinbart = 0` wird als „nichts vereinbart“ gelesen (Sentinel, in den Beispielen
    `auflassung_beispiele`); ein `Option Nat` wäre ehrlicher. `geltung` meldet bei Abs 2 `ja` („Das Gesetz gilt“), obwohl Abs 2 nur „sinngemäß“ gilt (der Docstring von
    `geltungAbs2` gibt das zu, der von `geltung` nicht). `Fragen/Journalisten.lean`, `frage_kuendigungsfrist_sieben_jahre`: Die Antwort „Ja, sechs Monate“ nennt nicht, dass
    ein Kündigungstermin nicht modelliert ist (RS0112496 betrifft nur die Auflassung, aber Beginn und Ende der Frist werden im Modul nicht berechnet).

## Bestätigt (keine Funde)

* ZivMediatG: § 9 (28 Jahre, 400 000 Euro), § 13 (fünf Jahre, Fenster, zehn Jahre), § 14 Abs 2, § 17 Abs 3 (Klemmregel 29. 2.), § 31 (6 Monate, 360 Tagessätze), § 32 (3 500 Euro,
  Liste §§ 15 Abs 2, 16, 17, 19, 21, 27; Pflicht nach § 15 Abs 1 Z 2 und § 20 ohne Strafdrohung stimmt mit dem Wortlaut), Hemmung 77 Tage.
* LiegTeilG: § 13 Abs 3 bis 5 (2 000 Euro, fünf vH, fünf Jahre, Last-Ausnahmen) stimmen mit `NOR40155669` überein; § 20 Abs 2 (drei Jahre ab Ablauf des Kenntnistags, ein Jahr nach
  Rechtskraft, zehn Jahre) richtig umgesetzt, die Lesarten zu Verbrechen und unbekanntem Schaden sind im Kopf benannt.
* JournG: § 1, § 3 (30/39 Werktage), § 4 (Lesart 5 Jahre = 4 Monate bis 13 Jahre = 12 Monate, entspricht der üblichen Zählung), § 8 Abs 2 (Jahrfünfte), § 10, § 12 Abs 3 (485 Euro).
* KatFG: alle Anteile in § 3 Z 1 bis 4, Vorwegabzug 10 und 30 Millionen Euro, 60 vH, 480 Minuten, „mehr als 100“, 200 Euro, Sockel und 50 vH in § 5a, 20 Millionen Euro in § 5b.
* Fälle: `Faelle/Grundstuecksabtrennung.lean` (4 vH, 1 800 Euro, früher 20. 5. 2023 blockiert, 12. 12. 2021 nicht) und `Faelle/Mediationsvergleich.lean` (31. 3. 2027 plus 77 Tage =
  16. 6. 2027) rechnen richtig; ihre Annahmen (Werklohn drei Jahre, gehörige Fortsetzung bejaht, Umsetzung `nein`) stehen im Text.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 12

## Bericht B (Lean-Aussagen)

### Review B: ZivMediatG, LiegTeilG, JournG, KatFG (Lean-Aussagen, Fragen, Fälle)

Zuschnitt: nur die Lean-Aussagen (Sätze, `theorem`, `example`) der neuen Module unter `AustrianLawLean/ZivMediatG/`, `LiegTeilG/`,
`JournG/`, `KatFG/`, der Fragen (`Fragen/Mediation.lean`, `Grundstuecksteilung.lean`, `Journalisten.lean`, `Katastrophenfonds.lean`)
und der Fälle (`Faelle/Mediationsvergleich.lean`, `Faelle/Grundstuecksabtrennung.lean`) nach `SKILL.md`. Alles direkt im Quelltext gelesen,
Zahlenbeispiele von Hand nachgerechnet (Kalendertage, Wochentage, Halbcent, Prozentsätze). Kein Build, kein RIS (kein Netz). Die vorhandenen
Berichte unter `reviews/2026-12-13-*.md` wurden nicht gelesen. Ob ein Beweis kompiliert, habe ich nicht geprüft.

## Gesamtbild

Die Ungleichungsrichtungen und Rundungen halten (Abschnitt „Geprüft und in Ordnung“). Kein Fund der Klassen 1 und 2. Die meisten Voraussetzungen
sind erfüllbar. Die Offen-Ausgänge werden durchgängig als `Wertung` geführt, und es gibt keine stillen `Bool := true/false`-Voreinstellungen.
Die Funde betreffen Prosa, die mehr verspricht als der Satz beweist (Klasse 3), und Unschärfen bei Kennzeichnung, Beleg und
Nicht-Leerheit (Klasse 4).

## Klasse 1 (verdrehte Ungleichungen, Rundungsrichtung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

Keine.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

**3.1 `JournG/Veraeusserung.lean`, Befund „Die Entschädigung wächst nur an den Fünfjahresgrenzen“ (`halbe_5_bis_10`, `halbe_unter_5`,
`halbe_alle_fuenf`; ebenso `site/befunde.md`, Eintrag „Journalistengesetz: Die Entschädigung … wächst nur an den Fünfjahresgrenzen … für alle Dauern“).**
Die Behauptung lautet: Zwischen den Grenzen ist der Wert konstant. Bewiesen ist weniger. `halbe_alle_fuenf` sagt nur `h(j+5) = h(j)+1` für `j ≥ 10`.
`halbe_5_bis_10` und `halbe_unter_5` decken die Bereiche bis zehn Jahre ab. `halbe_monoton` sagt „nicht fallend“. Für 10 bis 15 Jahre
(und darüber) gibt es außer den Punktwerten in `halbe_grenzen` keinen Satz „konstant zwischen den Grenzen“. Ein Wert, der schon bei elf
Jahren steigt, würde `halbe_alle_fuenf`, `halbe_monoton` und `halbe_grenzen` ebenfalls erfüllen, solange er bei `j` und `j+5` passt.
Vorschlag: `∀ d d', 10 ≤ d.jahre → (d.jahre + a + 4) / 5 = (d'.jahre + a' + 4) / 5 → halbe d = halbe d'` oder ein Satz je Fünfjahresband,
oder die Aussage auf „je fünf weitere Jahre genau ein halbes mehr, nie weniger“ abschwächen.

**3.2 `site/befunde.md`, Eintrag „Katastrophenfonds …“, Satz „Für Straßen, die seit 1. April 2002 an ein Land übertragen wurden, gibt es für Schäden
vor 2005 überhaupt keine Fondsmittel (`uebertragene_strasse_nie_z1`)“.**
- Die Aussage ist hier unbeschränkt formuliert. Im Modul `KatFG/Landesmittel.lean` ist sie eine **Lesart** („ausschließlich gemäß § 5a“ schließt Z 1 aus) und gilt nur für die Fassung ab 2008 (siehe „Nicht modelliert“: `fondsquelle` hat kein Jahr als Eingabe).
- Der zitierte Satz `uebertragene_strasse_nie_z1` beweist nur `fondsquelle u s ≠ .nachZ1` für übertragene Straßen.
- Das Ergebnis „keine Fondsmittel“ für vor 2005 steht in `fondsquelle_grenzen` und ist reine Definition.
- Nach AGENTS.md („Befunde klar abgrenzen“) gehören Lesart und Zeitbezug in den Satz. Zudem passt der Verweis nicht zur Aussage.

**3.3 `Fragen/Grundstuecksteilung.lean`, `frage_einspruch_post`.** Die Antwort beginnt mit „Offen.“. Der Lean-Satz beweist
`einspruchHemmt .offen ⟨2026,10,13⟩ ⟨2026,11,13⟩ = .nein` (und `.ja` am 12.11.). Das Modell hat keine Eingabe für die zweite Lesart
(Postaufgabe genügt), `Aufforderung.lean` Annahme 9 nennt das „offener Punkt“. Die Frage fragt nach Rechtzeitigkeit, die Antwort
sagt „offen“, der Satz zeigt „nein“, und kein Satz zeigt „offen“. Das Modell kann diese Offenheit nicht ausdrücken. Entweder ein
Parameter für die Postlauf-Lesart (mit `.offen`-Ausgang, dann stimmt „Offen“), oder die Antwort lautet „Im Modell nein (Lesart)“.
Dasselbe Spannungsfeld steht im Dateikopf `LiegTeilG/Aufforderung.lean` („Die Postlaufzeit hilft nicht“), wo die Lesart als gewählt dargestellt wird.

**3.4 `KatFG/Landesmittel.lean`, `zuschussMitNachweis` und `beispiel_nachweis` (§ 5b Abs 3).**
- Der Kopf führt § 5b Abs 3 unter „Nicht modelliert“ und zitiert nur Abs 1 und 2. Der Code bildet Abs 3 aber ab: `.nein ⇒ some 0`, `.offen ⇒ none`, `.ja ⇒ Zuschuss`. Der Wortlaut von Abs 3 steht nirgends in der Datei und ist daher nicht gegen das RIS geprüft.
- Der Kopf räumt ein, dass `nachweis` Tat- und Rechtsfrage in einer `Wertung` vermischt („`nein` kann beides bedeuten“). Das verstößt gegen die Kernlogik-Regel „Tat- und Rechtsfrage getrennt“ (AGENTS.md 3.2) in einem **neuen** Modul.
- Außerdem ist `.nein ⇒ some 0` („kein Zuschuss“) ein hartes Ergebnis aus der vermischten Wertung.
- Vorschlag: Abs 3 wörtlich zitieren und prüfen, Tatfrage (Nachweis erbracht, Bool-Pflichtfeld) und Wertung („vorwiegend“) trennen, und den Kopf („Nicht modelliert“ vs. Code) in Einklang bringen.

**3.5 `LiegTeilG/Aufforderung.lean`, `einspruchHemmt`.**
- Der Docstring sagt für `ja`: „rechtzeitig, der Einspruch hemmt die Abschreibung (§ 9 Abs 1)“.
- Dieselbe Funktion rechnet laut Docstring auch die Fristen des Einspruchs nach § 14 und § 20 (`rechnerischesEnde`: „bewilligender Beschluss nach § 14 und § 20“).
- § 9 Abs 1 betrifft den Einspruch gegen die Aufforderung nach § 4. Für § 14 Abs 1 Satz 5 sind nur § 6 Abs 2, §§ 7 und 10 sinngemäß anwendbar, nicht § 9.
- Daraus, dass ein fristgerechter Einspruch nach § 14 oder § 20 die Abschreibung „hemmt“, folgt nichts. Der Name `einspruchHemmt` und der `ja`-Text sind für diese Fälle überzogen.
- Vorschlag: Funktion `einspruchRechtzeitig` nennen und die Hemmung nur für § 4 erwähnen.

## Klasse 4 (kleinere Unschärfen)

**4.1 Sätze, die nur eine Definition entfalten und nicht als „ausgewiesen“ gekennzeichnet sind** (SKILL.md Achse 1 Nr. 6: „Sätze, die nur eine Definition entfalten, müssen im Docstring ausgewiesen sein“). In `ZivMediatG` ist das durchgehend sauber gemacht, in den anderen Modulen nicht:
- `LiegTeilG/Abschreibung.lean`: `zulaessig_ja_abs3_ja` (ist `(und_eq_ja.mp h).1`, im Kopf als Befund „Abs 4 verschärft nur“), `zulaessig_ohne_last`, `zustimmung_macht_unbelastet`.
- `LiegTeilG/Aufforderung.lean`:
  - `rs0121708_ganzer_grundbuchskoerper` und `rs0127270_einspruchsgrund` sind als „Rechtsprechungssatz“ gekennzeichnet, geben aber die Definition von `aufforderungAnwendbar` bzw. `einspruch20Traegt` wörtlich wieder (letzterer per `cases g <;> simp`). Die Rechtsprechung steckt allein in der Definition.
  - `einspruch14_ausgaenge` ist reine Wahrheitstafel von `&&`/`!`.
  - `rechnerischesEnde_tag` ist `toTag_plusTage`.
- `JournG/Kuendigung.lean`: `konkurs_keine_auflassung` (als „Rechtsprechungssatz zu RS0063083“ bezeichnet; `konkurseroeffnung` und `sonstiger` sind per Definition gleich, der Docstring sagt das immerhin).
- `JournG/Veraeusserung.lean`: `verspaetet_ist_sperre` und `folge_anspruch_gdw` (die Lesart steckt in `folge`, der Satz wiederholt sie), `anrechnung_*` (Eigenschaften von Nat-Subtraktion).
- `ZivMediatG/Hemmung.lean`: `fristende_verschiebung` und `fristende_spaet_unveraendert` entfalten `fristende`, sind aber im Kopf als Befund „verlängert genau um die Zahl der Hemmungstage“ ausgegeben, ohne den Hinweis „folgt aus der Definition“.
- `KatFG/Einsatzkraefte.lean`: `zuschuss_le`, `zuschuss_append`, `ohne_anerkennung_kein_zuschuss`; im Kopf-Befund „Die Pauschale ist je Einsatztag fix und nie mehr als 200 Euro“ ist `zuschuss_le` die Definition mit `List.length_filter_le`.
- `KatFG/Landesmittel.lean`: `uebertragene_strasse_nie_z1` ist als Befund im Dateikopf und in `site/befunde.md` verkauft, ist aber Definitionsentfaltung von `fondsquelle`; der rechtliche Gehalt (Lesart „ausschließlich“) steckt in der Definition.
Vorschlag: im Docstring „ausgewiesen: folgt aus der Definition“ ergänzen und Befunde auf Sätze stützen, die mehr als die Definition sagen.

**4.2 `JournG/Veraeusserung.lean`, Zeile `-- Modultabelle: … `folge_genau_eines` …`.** Diese Deklaration gibt es nirgends (gesucht in `JournG`, `KatFG`, `LiegTeilG`). Der Name wird beim Bau der Seiten
gegen die API aufgelöst (`site/module.md` wird aus der Zeile erzeugt). Vermutlich gemeint: `folge_ausgaenge` oder `folge_anspruch_gdw`. Das Gate `check_links` müsste das melden.

**4.3 Nicht-Leerheit und fehlende Ausgänge.**
- `JournG/Veraeusserung.lean`, `schiedsspruch_bindet` (Voraussetzung `s ≠ .offen`): Kein Beispiel (weder in `aufloesung_ausgaenge` noch in `aufloesung_verspaetet_nein`) ruft `aufloesung` mit einem **entschiedenen** Schiedsspruch auf. Alle Beispiele benutzen `.offen`, der Zweig `| w => w` in `massgeblich` ist an keinem konkreten Fall vorgeführt. Der Befund „Ein Schiedsspruch geht dem Modell vor“ hat deshalb nur den abstrakten Satz. Vorschlag: `aufloesung .nein .ja .ja …`, `aufloesung .ja .ja .nein …` mit `decide`.
- `ZivMediatG/Eintragung.lean`: `Eingetragen.streichung` (Abs 1 und Abs 2 zusammen) hat keine konkreten Ausgänge. Es gibt nur den allgemeinen Satz `abs2_zwingend`; `nein` und `offen` der zusammengesetzten Funktion werden nicht gezeigt.
- `ZivMediatG/Hemmung.lean`: `fristendeSicher` mit `.offen ⇒ none` hat kein Beispiel; `fristende_beispiel` benutzt `fristende`, die Frage nur `.ja`.

**4.4 `LiegTeilG/Aufforderung.lean`, `lastenfreiMoeglich` (Bool).** `true` heißt nur „kein Mitglied hat widersprochen“, der Name sagt „möglich“. Der Befund im Kopf stellt das richtig („heißt nur: nicht durch Widerspruch verhindert“), der Name lädt aber zur falschen Lesart ein. Zudem gilt es auch für `[]` und für leere Gemeinschaften (`true`), ohne dass das genannt ist. Der Name sollte `…NichtVerhindert` lauten, oder es braucht einen Docstring-Satz zu `[]`.

**4.5 `ZivMediatG/Eintragung.lean`, `quellberuf_aendert_nichts` und `frage_notar_ohne_ausbildung`.**
- Der Satz beweist nur „`fachlich` ist unabhängig von `quellberuf`“ (`rfl`). Der Docstring sagt auch „Fehlt die Ausbildung in Mediation, ist der Bewerber nicht fachlich qualifiziert“, das ist nur im `example` direkt darunter und in der Frage (je `.nein`) gezeigt, nicht im Satz.
- § 10 Abs 2 (Quellberufe) wird im Dateikopf **nicht zitiert**, obwohl das Feld `quellberuf` und die Frage auf ihn bauen. Dass der „Notar“ einer der Berufe nach § 10 Abs 2 ist, ist in der Datei weder zitiert noch gegen das RIS belegt.
- Die Übertragung auf § 9 und § 10 insgesamt ist als Analogie gekennzeichnet (gut).

**4.6 `LiegTeilG/Abschreibung.lean`, `abs4Z3` und Annahme (5).**
- Eine Eingabe `fruehere` **nach** der Bewilligung wird still zu `false` (Z 3 „nicht erfüllt“), und `zulaessig` wird dann `nein`. Das ist ein Eingabefehler, der wie ein feststehendes „nein“ aussieht.
- Der Satz in den Annahmen („gilt als außerhalb des Zeitraums nicht, d. h. `false`“) ist als doppelte Verneinung kaum lesbar.
- Vorschlag: Eingabefehler als `Option`/Hypothese ausschließen oder klarer formulieren.

**4.7 `LiegTeilG/Aufforderung.lean`, Befund „Der Ersatzanspruch nach § 20 Abs 2 verjährt nie vor einem Jahr nach Rechtskraft der Eintragung“.** Der Satz `verjaehrung_nach_rechtskraft` hat die Hypothesen `some k` und `verbrechen = false`. Annahme (7) nimmt ausgerechnet den Fall „Schaden nie bekannt“ von der Untergrenze aus. Die Überschrift „nie“ ist darum gegenüber dem Satz und der Annahme zu weit. Für `verbrechen = true` fehlt der Satz zwar nicht logisch (`max kurz lang ≥ kurz`), ist aber nicht bewiesen. Außerdem ist „wird er schon lange vor der Rechtskraft bekannt, gilt ein Jahr nach der Rechtskraft“ unscharf: Das gilt erst, wenn der Schaden mehr als zwei Jahre vor der Rechtskraft bekannt wurde, sonst gilt `k+3 Jahre`.

**4.8 `ZivMediatG/Hemmung.lean`, `hemmungWirkt` und Lesarten.** Ein `gehoerigFortgesetzt = .nein` macht die gesamte Mediation wirkungslos (kein Hemmungstag), auch für den Zeitraum davor, in dem sie noch gehörig fortgesetzt wurde. Das ist eine Lesart (Hemmung endet mit dem Wegfall der gehörigen Fortsetzung, die Tage davor zählen als gehemmt), die weder unter „Lesarten“ noch unter „Nicht modelliert“ steht.

**4.9 `ZivMediatG/Eintragung.lean`, `Eingetragen.fortbildungVerletzt` und `streichungNachAbs1`.**
- Mit `fortbildungszeitraumAbgelaufen = false` ist `fortbildungVerletzt = false`; `streichungNachAbs1` liefert dann `.nein` (siehe `streichung_ausgaenge`: 49 Stunden, Zeitraum läuft, `.nein`). Das Bool-`false` heißt hier „noch nicht fällig“, nicht „nein“. Das ist als Lesart genannt, wirkt aber als feststehendes `nein`. Ein Name `…Festgestellt` oder eine eigene Dreiwertigkeit (laufend) wäre ehrlicher.
- § 14 Abs 1 setzt voraus, dass dem Minister der Wegfall „zur Kenntnis gelangt“. Das steht weder in `Nicht modelliert` noch in den Lesarten; `.ja` heißt „zu streichen, wenn bekannt“.

**4.10 `LiegTeilG/Aufforderung.lean`, `einspruch_verspaetet_zurueckzuweisen`.** Der Docstring nennt das Beispiel „ein Beispiel für die Regel, dass es keine Wiedereinsetzung gibt“. Das Modell hat aber keine Eingabe für Wiedereinsetzung oder Erstreckung. Das Beispiel zeigt nur, dass ein später Tag `nein` ergibt. Die Zurückweisung ist ebenfalls nicht modelliert (Ergebnis `.nein`). Name und Docstring versprechen mehr.

**4.11 Befund-Verweise, die nicht zur Aussage passen.**
- `KatFG/Verteilung.lean`, Befund 4: Als Beleg für „Versicherbare Hagel- und Frostschäden sind nicht anzuerkennen“ steht `hagel_versicherbar_nein_anerkennbar` (Name sagt „anerkennbar“; Das Gesuchte steckt im zweiten Konjunkt). Besser `versicherbar_schlaegt_offen`.
- `KatFG/Verteilung.lean`, Befund 2: „der Vorwegabzug ändert den Anteil des einzelnen Zwecks nicht, nur die Basis (`basis_abzug_2022`)“. `basis_abzug_2022` zeigt nur Basiswerte. Dass `anteil` kein `mittel` kennt, ist Definition (kein Satz).
- `site/befunde.md`, Eintrag „Katastrophenfonds“: siehe 3.2.

**4.12 Lesart-abhängige Antworten in den Fragen und Eingaben.**
- `JournG/FreieMitarbeiter.lean`: `wirtschaftlicheAbhaengigkeit` ist als zusätzliche Bedingung eingebaut (Lesart zu RS0121566, im Kopf offen als Lesart genannt, ohne Prüfung einer Spannung zum Wortlaut). Ein feststehendes `nein` bei dieser Wertung macht `staendigerFreier` hart `nein`, obwohl der Rechtssatz „hängt davon ab“ sagt. Die Frage (`frage_freie_mitarbeiterin`) übernimmt das („Ja, wenn alle Wertungen so ausfallen … zusätzliche Voraussetzung gelesen“). Die Wortlauttreue-Regel für Rechtssätze ist eingehalten, weil es als Lesart steht; der Hinweis auf eine mögliche Spannung (Wortlaut ohne diese Voraussetzung) sollte in `## Spannungen` oder als Issue geführt werden.
- `Fragen/Journalisten.lean`, `frage_kuendigungsfrist_sieben_jahre`: „Ja“ für sechs Monate, obwohl der Kopf `JournG/Kuendigung.lean` sagt, das Gesetz zähle die Erhöhungen nicht aus. Die Antwort nennt „(Lesart)“ im Text, die Kopfzeile „Ja“ ist stärker als die Rechtslage. Ebenso `frage_kuerzere_vereinbarung` (zwölf Monate ab dem 13. vollendeten Jahr).

**4.13 Randpunkt zum Gesamtstand (außerhalb der Lean-Aussagen).** `git diff upstream/main --stat` zeigt Löschungen in `AGENTS.md` (10 Zeilen), `CONTRIBUTING.md` (4) und `PAKET.md` (5). Das sieht nach einem Branch aus, der hinter `upstream/main` liegt (oder nach unbeabsichtigtem Revert). Vor dem PR prüfen, damit keine fremden Änderungen zurückgenommen werden.

## Geprüft und in Ordnung (Auswahl, mit Zahlenbeispiel in beide Richtungen)

- `ZivMediatG/Eintragung.lean`:
  - Fenster der Aufrechterhaltung: Ende 15. 6. 2031 gibt Antrag 15. 6. 2030 ja, 14. 6. 2030 nein, 15. 3. 2031 ja, 16. 3. 2031 nein.
  - Alter 28 und Klemmregel 29. 2.: 28.2.2024 false, 29.2.2024 true.
  - Beträge `haftpflicht_grenzen` (400 000 / 399 999) und 50/49 Stunden.
  - Kleene-Reihenfolge `tatsache_fehlt_dann_nein`.
  - `unter_fuenfzig_streichung_ja` (`und w (nicht ja) = nein`).
  - `streichungNachAbs2` am Tag des Endes false, am Folgetag true.
- `ZivMediatG/Hemmung.lean`: 1. 12. 2026 bis 15. 2. 2027 sind 31 + 31 + 15 = 77 Tage, 31. 3. 2027 plus 77 Tage ist der 16. 6. 2027. Beginn am Enddatum verschiebt um einen Tag, einen Tag später nicht. Der Umfang nach Abs 2 stimmt in allen sechs Kombinationen.
- `ZivMediatG/Pflichten.lean`: Aufbewahrung 15. 2. 2034 aufbewahren, 16. 2. vernichten. `sanktion`: Zuordnung deckt sich mit § 32 Z 1 und Z 2 (§§ 15 Abs 2, 16, 17, 19, 21, 27); § 15 Abs 1 Z 2, § 18 und § 20 stehen nicht in der Liste. 485/360-Konstanten stimmen.
- `Faelle/Mediationsvergleich.lean`: 31. 3. 2027 plus 77 Tage gleich 16. 6. 2027; 10. 6. 2027 liegt dazwischen.
- `LiegTeilG/Abschreibung.lean`: 20 mal Summe ≤ Fläche (`flaeche_iff`), 500/501 m² bei 10 000 m². `abs4Z1`: 5 000 000 − (4 000 000 + 800 000) = 200 000 (ja), bei 799 999 nein. Frist 13. 12. 2021 → 13. 12. 2026 nein, 12. 12. 2021 ja. Fall `Grundstuecksabtrennung` rechnet nach (400 m² sind 4 %, 180 000 Cent Verringerung, 20. 5. 2023 nein, 12. 12. 2021 ja).
- `LiegTeilG/Aufforderung.lean`: Wochentage nachgerechnet. 7. 9. 2026 Montag, +30 gleich Mittwoch 7. 10.; 5. 12. 2026 Samstag, Fristende Montag 7. 12.; 26. 3. 2027 Karfreitag, nächster Werktag Dienstag 30. 3. (Ostermontag 29. 3.). Verjährung 13. 12. 2029 (drei Jahre ab Kenntnis, rk plus 1 Jahr früher), 1. 6. 2030 (Rechtskraft 1. 6. 2029 plus 1 Jahr, Kenntnis 10. 1. 2026 plus 3 Jahre früher). Zehn Jahre und Verbrechen: `max kurz lang` entspricht der Lesart 4.
- `JournG`: Kündigungsfrist 5 vollendete Jahre gleich 4, 7 gleich 6, 13 gleich 12 Monate (`min 12 (j-1)` ab 5). `halbeJahresentgelte` für (4,true)=2, (5,false)=3, (10,false)=3, (10,true)=4, (15,false)=4, (15,true)=5 stimmt mit der Formel. 5 432 167 × 3 = 16 296 501 Halbcent. 60 000 Euro × 3 / 2 = 90 000 Euro (18 000 000 Halbcent). `halbe_monoton` gilt auch beim Wechsel `angebrochen true → false` bei höherer Jahreszahl (z. B. (9,true)=3 ≤ (10,false)=3, (14,true)=4 ≤ (15,false)=4). Fristen der Gesamtverträge (14 Tage, 7 Tage, 3 Tage) und `gesamtvertragEnde` (15. 1. → 30. 4.; 1. 2. → 31. 5.) richtig. `mutwillensstrafe` 48 500 / 48 501.
- `KatFG`: Anteile 266+316+869+811+402+7336 = 10 000 (2002); 123+331+909+849+421+7367 = 10 000 (2003/04); 123+331+909+889+421+7327 = 10 000 (ab 2005). Beispiel 2024: Basis 97 000 000 000 Cent, alle sechs Teile stimmen (Summe gleich Basis). Sockel Burgenland 3,4 % von 12 Mio gleich 40 800 000 Cent; Beispiel 500 000 Euro gleich 4 600 000 Cent Ersatz (46 000 Euro). Wien 1 000 Euro gleich 500 Euro. Kürzung 6+6 Mio auf 10 Mio gleich 5 Mio je Land. `anerkennung`: alle zehn Konjunkte von `hagel_versicherbar_nein_anerkennbar` von Hand durchgerechnet, stimmen; `versicherbar_schlaegt_offen` und `nicht_aussergewoehnlich_schlaegt_offen` folgen der Reihenfolge der Zweige. 60-vH-Grenze: 1 Cent bei 3 Cent Beihilfe zulässig, 2 Cent nicht.
- Offene Voraussetzungen: für alle Sätze mit Hypothesen (`halbe_5_bis_10`, `fenster_vor_ende`, `fristende_verschiebung`, `verjaehrung_drei_jahre_dominiert`, `teile_summe_grenzen`, `gekuerzt_summe_le`, `rs0122077_einer_genuegt` …) gibt es Beispiele, die sie erfüllen.
- Kein `Bool := true/false` und kein `Wertung := .ja/.nein` in Strukturfeldern; Wertungsfelder mit Default nur `.offen`. Keine Projektion einer Wertung auf `Bool` außer in `…Festgestellt`-ähnlichen Fällen gibt es nicht.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 5, Klasse 4: 13

## Dritte Durchsicht (Review PR #1153) und Erledigung

Eine weitere Durchsicht fand keine Befunde der Klasse 1, fünf der Klasse 2, elf der Klasse 3 und acht der Klasse 4. Erledigt am 17. 12. 2026
(nur die betroffenen Module mit `lake build … --wfail` gebaut, kein Vollbau; Gates `module_erzeugen --pruefen`, `zitate_gate`, `hinweise`, `check_sources` grün).

| Fund | Erledigung |
|---|---|
| 2.1 `ZivMediatG/Hemmung`: kumulative Lesart still im Code | Das Modul rechnet mit den Bausteinen aus `AStG.Verjaehrungshemmung` (`Mediation.alsVerfahren`): `Lesart.kumulativ` und `Lesart.abEinbringen`, dazwischen `offen`; Kopf nennt die Lesart (Issue #993); Sätze `lesarten_unterscheiden_beispiel`, `lesarten_geordnet`, `gehemmt_ausgaenge` |
| 2.2 `fristende` von Hand, Scheinparameter Fristbeginn | Fristbeginn ist Eingabe (Anfang und Fortlauf), Ende über `hemmungsEnde` und `Regel.zivilrecht` (RS0017550, Karfreitag offen); `Faelle/Mediationsvergleich` rechnet damit |
| 2.3 `LiegTeilG/Aufforderung`: Verjährung unverschoben, falsche Begründung | `verjaehrungEnde` über `Regel.zivilrecht.ende`, `verjaehrt` als `Wertung` mit Karfreitag als Eingabe; Begründung im Kopf berichtigt; `verjaehrungEnde_nie_frueher` |
| 2.4 `JournG/Veraeusserung`: Fristen von Hand | `erklaerungRechtzeitig` und `aufloesungRechtzeitig` über `Regel.zivilrecht.ende`, Ergebnis `Wertung`; `Folge.offen`; Sätze `erklaerung_grenze`, `erklaerung_karfreitag`, `folge_ausgaenge`, `aufloesung_ausgaenge` |
| 2.5 Befund „lastenfrei“ fehlt | `site/befunde.md` und Docstring von `zulaessig` sagen „lastenfrei und im vereinfachten Verfahren“ |
| 3.1 `quellberuf` Scheinparameter | Feld entfernt, Satz `fachlich_ist_ausbildung`, `frage_notar_ohne_ausbildung` auf „nicht allein“ umformuliert |
| 3.3 `Offenbarung.strafbar` ohne Vorsatz und Schuld | Feld `vorsatzSchuld` (Voreinstellung `offen`); Befund zu § 14 und § 20 präzisiert; Verbot nach Beendigung als Lesart gekennzeichnet |
| 3.4 Einspruch und Post | `einspruchRechtzeitigPost` rechnet beide Lesarten (`offen`, wenn sie auseinandergehen), `einspruch_post_lesarten`; `frage_einspruch_post` passt zum Satz |
| 3.5 RS0122077 zu weit | Docstring und `nichtVerhindert` (früher `lastenfreiMoeglich`) auf das Servitutsrecht der Mit- und Wohnungseigentümer der herrschenden Liegenschaft eng gefasst |
| 3.6 `urlaub_grenzen` als Höchstwert | `urlaub_mindestwerte` (kein Höchstwert); Randzählung als Lesart in `frage_urlaub_zehn_jahre` und `frage_kuerzere_vereinbarung`; RS0063083 eng gefasst |
| 3.7 Randzählung im Befund als Gesetz | Befund nennt die Lesart |
| 3.8 `frage_freie_mitarbeiterin` | Antwort nach den Angaben `offen`, mit Ergänzung `ja`; Satz `abhaengigkeit_lesart` |
| 3.9 „ausschließlich“ und `keineFondsmittel` | Fundstelle § 3 Z 1 letzter Satz; Konstruktor heißt `keineMittelNach5aOderZ1` |
| 3.11 Burgenland-Frage | Ausgaben- und Schadensjahr getrennt, § 5a Abs 3 letzter Satz |
| Klasse 4 | `frueherNachAbschnitt18` heißt `fruehereAbschreibungNach18`; `anteile_summe` als `Verteilung.anteile_summe`; § 902-Einträge in `stand/ABGB-10001622.json` (über `tools/stand_patch.py`); „fiktiv“ im Titel des Falls; § 5b Abs 3 in den Zitaten von `KatFG/Landesmittel` |

Mutation (`tools/mutiere.py -j 2`) für `erklaerungRechtzeitig`, `aufloesungRechtzeitig`, `folge`, `ZivMediatG/Hemmung` (ganzes Modul) und `verjaehrungEnde`, `verjaehrt`, `einspruchRechtzeitigNach`, `einspruchRechtzeitigPost`: alle gültigen Mutanten getötet; ein Überlebender in `gehemmtAmNach` (`≤` gegen `<` am letzten gehörigen Tag) durch einen zusätzlichen Fall in `gehemmt_ausgaenge` getötet.

**Offen (Folge-Issue):**
- 3.2 `aufrechterhaltung`: doppelte Qualifikationsfrage, kein zeigender Satz, bei Nichterfüllung `nein` statt `offen`.
- 3.6 Rest: Lesart der Kündigungsfristen nur im Docstring; Insolvenzordnung § 25 nicht nachgelesen.
- 3.8 Rest: Fristen in `JournG/FreieMitarbeiter` (14 Tage, 1 Woche, 3 Tage, 1 Jahr, 3 Monate) ohne Verschiebung; Lesart von `wirtschaftlicheAbhaengigkeit` nur teilweise mit Satz.
- 3.9 Rest: Teile von `KatFG/Verteilung`.
- 3.10 `KatFG/Einsatzkraefte` und `frage_entgeltfortzahlung_hochwasser`: Lesarten ohne Satz (§ 7 Abs 2i).
- Klasse 4 Rest: `einspruch14Statthaft` (`Bool`), `Last.raeumlichBegrenztOhneBezug`, `abs3Alle []`, „Vortag/Ende“ bei `erklaerung_grenze` und `anzeigeRechtzeitig`, `hagel_versicherbar_nein_anerkennbar` (lange Konjunktion, „soweit“-Vorbehalt).
- Nicht ausgeführt: `verify/check_links.sh`, `verify/Axioms.lean`, `verify/check_snapshots.sh`, Negativkontrollen, vollständige Mutation aller Module.
