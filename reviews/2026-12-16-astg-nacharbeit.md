# AStG-Nacharbeit: Wertungen, Hemmung nach § 18, Fristenden (#992, #993)

Branch `astg/nacharbeit-992-993`, Stand `origin/main` vom 16. 12. 2026. Grundlage: Issues #992 und #993 samt Kommentaren und
`reviews/2026-12-13-pr984-astg.md`. Bericht des ausführenden Agenten, kein unabhängiges Review. Inoffiziell, keine Rechtsauskunft.

## Quellen (gelesen am 16. 12. 2026)

* RIS: AStG §§ 1, 6, 12, 14, 17, 18; ZivMediatG § 22; RS0034849, RS0117534; ABGB § 903 Satz 3 und Art 5 EuFrÜb (über `Grundlagen/Fristende.lean`).
* Materialien: ErläutRV 697 BlgNR XXV. GP, zu §§ 1, 6, 12, 14, 17 und 18 (`https://www.parlament.gv.at/dokument/XXV/I/697/fnameorig_423840.html`).
* Rechtsprechung zu § 18 AStG und § 22 ZivMediatG: keine gefunden. Normsuche („AStG §18“, „ZivMediatG §22“, „ZivMediatG“, „PFAG“) je 0 Treffer;
  Volltext „Alternative-Streitbeilegung-Gesetz“: Justiz, VwGH, VfGH je 0, BVwG 11 Treffer (zehn gelesen: Gerichtsgebühren, § 18 nicht genannt).

Die Ausnahmen Gesundheit, öffentliche Bildung und Immobilienkauf stehen in **§ 1 Abs 2** Z 1, 2 und 4 AStG; der Auftrag nannte § 2 Abs 2. § 2 regelt die Kollision
mit anderen Vorschriften.

## Was geändert wurde

1. **Wertungen (`AStG/Anwendungsbereich.lean`).** `verbraucher`, `gesundheitsdienstleistung`, `oeffentlicheBildung`, `kaufUnbeweglicheSache` sind `Wertung := .offen`.
   Sätze: `feststehend_schlaegt_offen` (Antwort `nein` genau dann, wenn ein Ausschluss feststeht), `offen_bleibt_offen` (offen genau dann, wenn nichts ausschließt
   und ein Merkmal offen ist), `anwendbarW_ja_gdw`, `pruefen_monoton`, `pruefen_exakt`, `pruefen_wie_bisher`.
   Neuer Ausgang `Ergebnis.nichtAnwendbarGrundOffen`: Das Gesetz gilt feststehend nicht, offen ist nur der Grund (Immobilienkauf, Verbraucher offen). Ohne ihn müsste
   das Modell „offen“ sagen oder einen Grund nennen, den eine spätere Entscheidung wieder ändert.
2. **Hemmung (`AStG/Verjaehrungshemmung.lean`, neu; aus `Verfahren.lean` herausgelöst).** Anfangs- und Fortlaufshemmung sind getrennte Wirkungen
   (`Wirkung`, `anfangshemmung_ende`, `fortlaufshemmung_ende`, `keine_wirkung_ende`), gerechnet mit `ABGB.VerjaehrungHemmung.hemmungsEnde` (dort ein neuer
   Hemmungsgrund). Zwei Lesarten für den Fall, dass die gehörige Fortsetzung fehlt (`Lesart`), dazwischen `offen`. Wann sie auseinandergehen:
   `lesarten_unterscheiden_fortlauf`; Reihenfolge: `lesarten_geordnet`.
3. **Fristenden (`AStG/Verfahren.lean`).** `fristende` rechnet mit `Grundlagen/Fristende.lean` beide Lesarten (ohne und mit Verschiebung auf den nächsten Werktag), wie
   das OG-Modul zu § 113 UGB. Grenzfälle an Werktag, Samstag, Feiertag und Karfreitag: `ergebnislage_beispiele`, `ergebnislage_samstag`, `ergebnislage_feiertag`,
   `verstaendigung_grenze`.
4. **Abnehmer.** `AStG/Informationspflicht.lean`, `AStG/Beispielfall.lean`, `Fragen/Streitbeilegung.lean` (drei neue Fragen), ein Hinweis auf die zweite Lesart in
   `EisbBFG/Schlichtung.lean`. Rechtsstand: § 17 AStG und die Beobachtung „AStG §18“ neu, Dateilisten nachgezogen.

## Ergebnisänderungen

| Fall | bisher | jetzt | Beleg |
|---|---|---|---|
| Ergebnis nach § 14 am nächsten Werktag, 90. Tag an Samstag, Sonntag, Feiertag oder Karfreitag, nicht verlängert | verspätet | offen | nicht entschieden, ob die Mitteilung der Stelle eine „Erklärung“ im Sinn des § 903 Satz 3 ABGB ist und ob Art 5 EuFrÜb für diese Höchstfrist gilt (Art 5 zählt Samstag und Sonntag mit und verschiebt nur das Ende; ‚binnen 90 Kalendertagen‘, ErläutRV zu § 14, spricht deshalb nicht dagegen) |
| dasselbe, verlängert, hochkomplex entschieden | ohne Grenze bzw. verspätet | offen | ebenso |
| Beispielfall, Mitteilung am Montag, 3. 5. 2027 | verspätet | offen | Ende Sonntag, 2. 5. 2027 |
| Verständigung nach § 6 Abs 7 am nächsten Werktag nach freiem Endtag | nicht rechtzeitig (`false`) | offen | wie § 14 |
| Hemmung, gehörige Fortsetzung verneint, zuständige Stelle | nein | offen | Wortlaut „und“ gegen ‚jedenfalls bereits mit dem Einlangen‘ (ErläutRV zu § 12); § 22 Abs 1 ZivMediatG hat dieselbe Doppelstruktur |
| Verjährungsende der Hemmung (`AStG/Verjaehrungshemmung.lean`) an Samstag, Sonntag, Feiertag | bloßer Kalendertag | nächster Werktag (`zivilEnde` = `ABGB.VerjaehrungHemmung.endeZivil`, RS0017550, Art 5 EuFrÜb) | Beispiel: Ende 29. 3. 2027 (Ostermontag) → 30. 3.; Klage am 30. 3. bei verneinter Fortsetzung `offen` statt `nein`; Ende 4. 5. 2030 (Samstag) → 6. 5., 31. 3. 2030 (Sonntag) → 1. 4. |
| `EisbBFG/Schlichtung.lean`, `fristEndeMitHemmung … .nein` | `.fristEnde` (ursprüngliches Ende) | `.fristEndeZwischen` (ursprüngliches Ende bis höchstens Ende plus Hemmungsdauer) | nur die strenge Lesart war gerechnet |
| Verbraucher oder Ausnahme Z 1, 2, 4 offen | nicht eingebbar | offen, bei feststehendem Ausschluss nein | § 1 AStG |

Unverändert: alle ausdrücklich angegebenen Fälle des Anwendungsbereichs (`pruefen_wie_bisher`), Fristenden an Werktagen, gehörig fortgesetzte Verfahren, unzuständige
Stellen. Am Dienstag, 4. 5. 2027, ist die Mitteilung im Beispielfall weiter verspätet.

## Offene Rechtsfragen

1. **§ 18 AStG ohne gehörige Fortsetzung (#993).** Die Materialien beantworten, wann die Hemmung beginnt (Einlangen der Beschwerde) und endet (Mitteilung des
   Ergebnisses), und nennen sie eine einheitliche »Fortlaufhemmung«. Sie sagen nicht, ob sie bei fehlender Fortsetzung rückwirkend entfällt oder nur endet.
   Die Lesart „Einbringen hemmt den Anfang, Fortsetzung den Fortlauf“ ist deshalb nicht gerechnet (so auch der Kommentar in #993).
2. **Verschiebung des Fristendes bei § 14 und § 6 Abs 7.** Ob die Mitteilung der Stelle eine „Erklärung“ im Sinn des § 903 Satz 3 ABGB ist und ob Art 5 EuFrÜb für diese
   Höchstfristen gilt, ist nicht entschieden.
3. **`EisbBFG/Schlichtung.lean`**: Die gleich lautende Hemmung des § 6 Abs 3 PFAG hat bei verneinter gehöriger Fortsetzung jetzt den Ausgang `fristEndeZwischen` (beide Lesarten).
   Kalendersonderregeln (§ 903 ABGB) rechnet dieses Modul weiter nicht.
4. **Beschwerde am Tag nach einem freien rechnerischen Fristende.** `wirkung` vergleicht das Einlangen mit dem rechnerischen Ende; fiele es auf einen freien Tag, hemmte eine Beschwerde am
   Werktag danach noch, das Modell sagt „keine Wirkung“ (im Kopf von `AStG/Verjaehrungshemmung.lean` unter „Nicht modelliert“).
5. Einreichfrist (§ 6 Abs 6 Z 4) und Löschzeitraum (§ 8 Abs 2) rechnen weiter den Kalendertag; beide stehen nicht in #992.

## Review-Umsetzung

* Verjährungsende der Hemmung an freien Tagen: `zivilEnde`/`spanne` in `AStG/Verjaehrungshemmung.lean` (wie `ABGB.VerjaehrungHemmung.endeZivil`); Beispiele neu gerechnet
  (`hemmung_fortlauf_beispiele`: Ostermontag 29. 3. 2027 → 30. 3., Klage am 30. 3. bei verneinter Fortsetzung `offen` statt `nein`; `hemmung_anfang_beispiele`: 4. 5. 2030 →
  6. 5., 31. 3. 2030 → 1. 4.; `hemmung_grenzen`: Ende am Montag, 1. 2. 2027). `Fragen/Streitbeilegung.lean`, `frage_klage_nach_schlichtung` angepasst.
* § 22 Abs 1 ZivMediatG (`NOR40041427`) im Kopf und im Stand; Materialien-Zitate in ‚…‘; `FristenÜbk` Art 5 und `ZivMediatG` § 22 im Stand.
* `EisbBFG/Schlichtung.lean`: `fristEndeMitHemmung … .nein` ergibt `fristEndeZwischen` (beide Lesarten); Abnehmer (`Fragen/Fahrgastrechte.lean`, `Faelle/Bahnverspaetung.lean`) rechnen unverändert (`.ja`, `.offen`).

## Mutationstest (`tools/mutiere.py`)

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `Anwendungsbereich` | 60 | 58 | 2 |
| `Verfahren` | 41 | 41 | 0 |
| `Verjaehrungshemmung` | 38 | 38 | 0 |
| `Informationspflicht` | 28 | 28 | 0 |

Beide Überlebenden sind gleichwertig: vertauschte Argumente von `Wertung.oder` in `ausnahme` (kommutativ) und ein anderer zulässiger Wohnsitz in der Hilfsfunktion
`pruefenAus`. Zwei weitere aus dem ersten Lauf (`Ergebnis.entschiedenB`) tötet jetzt `entschieden_faelle`.

## Gates

Lokal, vor dem Commit, Basis `5243d9d9`.

| Gate | Exit |
|---|---|
| `lake build AustrianLawLean --wfail` | 0 |
| `bash verify/check_sources.sh` | **2** (siehe unten) |
| `lake env lean verify/Axioms.lean` | 0 |
| `python3 verify/kernlogik.py` | 0 |
| `python3 verify/zitate_gate.py` | 0 |
| `python3 tools/hinweise.py --nur-fehler` | 0 |
| `python3 tools/stellen.py` | **1** (siehe unten) |
| `verify/check_snapshots.sh` | 0 |
| `verify/check_negative.sh` | 0 |
| `verify/check_golden.sh` | 0 |
| `tools/dot_export.sh --pruefen` | 0 |
| `verify/check_links.sh` | 0 |
| `verify/check_seitengroesse.sh` | 0 |

* `check_sources.sh` bricht bei Schritt 17 ab, dem bekannten Fehler: Dem lokalen Zwischenspeicher fehlen Texte der Gesetzesgruppen, `gruppen_formal.py --pruefen`
  endet mit 2, und `set -e` beendet das Skript, bevor es diesen Fall überspringt. Die Schritte davor liefen ohne Fehler durch. Das Skript ist hier nicht geändert. PR #1144
  ändert es entgegen der Annahme im Auftrag ebenfalls nicht; der Fehler besteht auf `main` weiter.
* `stellen.py` (nicht verlangt) meldet im lokalen Zwischenspeicher fehlende RIS-Texte anderer Module, keinen zu den hier geänderten.
