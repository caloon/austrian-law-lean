# Fristende an einem freien Tag: Verjährung, Erklärungsfristen, Rückwärtsfristen (18. 12. 2026)

Bericht zur Umsetzung der Recherche `reviews/2026-12-18-fristende-verjaehrung-recherche.md`. Rechtsauskunft ist es nicht.

## Ergebnis in einem Satz

Das Ende einer Verjährungsfrist und einer materiellrechtlichen Handlungsfrist (Erklärung muss zugehen, Zahlung/Leistung) rückt an einem Samstag, Sonntag oder gesetzlichen
Feiertag auf den nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; OGH 1 Ob 55/13i, RS0017550, 7 Ob 157/07z). Das Modell hat dafür jetzt keine zwei Lesarten mehr, sondern
eine begründete Voreinstellung; offen bleibt der Karfreitag. Rückwärtsfristen und reine Zeitablauffristen werden getrennt behandelt.

## Was sich in `Grundlagen/Fristende.lean` geändert hat

* **`Regel.keine`:** ohne Verschiebung (Vereinbarung nach § 903 Satz 3 „vorbehaltlich gegenteiliger Vereinbarung“, RS0017527; gesetzliche Abweichung, RS0028167; reiner Zeitablauf).
* **`Fristfunktion`** mit drei Arten: `.handlung r` (Ende rückt nach `r`, Voreinstellung `Fristfunktion.zivilrecht = .handlung Regel.zivilrecht`), `.zeitablauf` (keine Verschiebung,
  Erläuternder Bericht Nr 30) und `.rueckwaerts` (Ende zwischen dem rechnerischen Tag und dem **vorangehenden** Werktag, nie dem nächsten; 10 ObS 90/20p).
* **`vorangehenderWerktag`:** jeder Tag außer Sonntag und anerkanntem Feiertag (wie `Regel.abgb903`): Der Samstag zählt als Werktag, der Karfreitag auch (Annahme 8; geändert im Review-Fix, siehe unten).
* **Karfreitag** bleibt `offen` (Notifikation von 1983, seit 2019 kein Feiertag nach ARG, keine Entscheidung).
* **Sätze:** Monotonie und Schranken von `Ende`/`rechtzeitig` (`handlung_nie_frueher`, `spaet_lt_of_rechtzeitig_nein`, `le_frueh_of_rechtzeitig_ja`), `rueckVerschiebeP_*`,
  `vorangehenderWerktag_*`, `ende_keine*`, `zeitablauf_*`, `rueckwaerts_*`, `fristfunktion_beispiele` (Grenzfälle: Samstag, Sonntag, Feiertag, Karfreitag, 24. 12., Rückwärts am Wochenende),
  `argKalender_vorgabe`.
* **Kopf:** Rechtsprechung mit geprüften Wortlauten (RIS), Spannungen (RS0028167 gegen OLG Wien 8 Rs 110/25t), Annahmen (6) bis (9); die Aussage „keine Entscheidung zur Verjährungsfrist“
  ist entfernt (auch in `ABGB/VerjaehrungHemmung`).

## Geänderte Module nach Gruppen

**Gruppe C, Rückwärtsfristen (Fehler: der nächste Werktag war als Lesart enthalten):**
`UGB/OGAufloesung` (§ 132 Abs 1), `UGB/UmladungVerdeckLadezeit` (§ 570 Abs 1 und 2; das Ende der Ladezeit nach § 573 Abs 1 bleibt unverändert), `UGB/RechnungslegungFristen`
(`fruehesterTag`: der frühere Rand ist der vorangehende Werktag; `rechtzeitigBisZwischen` rückt nach `Fristfunktion.zivilrecht`, `rechtzeitigBis` ist jetzt am verschobenen Tag `ja`),
`KlGG/Kuendigung` (`fristGewahrtW` mit `letzterZugang`), `KlGG/Pachtzins` (`bekanntmachungEnde`, `bekanntmachungRechtzeitigW` mit Kalender; die Rückforderungs- und
Abrechnungsfrist rechnen ohne Lesarten nach `Fristfunktion.zivilrecht`), `ZivMediatG/Eintragung` (`antragRechtzeitigW`, bisher ohne Verschiebung).

**Folgen aus `RechnungslegungFristen`** (Beispielwerte und Texte, `offen` wird `ja` oder `nein`): `UGB/AbschlusspruefungPflichtBestellung`, `PruefungsberichtBestaetigungsvermerkHaftung`,
`BuchfuehrungInventar`, `BewertungGrundsaetze`, `AbschlusspruefungUnabhaengigkeit`, `StilleGesellschaftBeendigung`, `Jahresabschluss`, `OffenlegungJahresabschluss`,
`UmlaufvermoegenWertansaetze`, `UeberwachungUebermittlungspflicht`.

**Gruppe A, Verjährung und materielle Handlungsfristen (eine begründete Sicht statt zwei Lesarten):**
`UGB/OGGesellschafterpflichten` (`verjaehrungsende` über `Fristfunktion.zivilrecht`), `UGB/ZeitlicheBegrenzungHaftung`, `UGB/SpeditionFesteSpesenVerjaehrung`,
`UGB/UnternehmensuebergangHaftung` (Widerspruch, Einstellung durch Erben), `UGB/RuecknahmeGutes` und `UGB/Ablieferungshindernisse` (Verjährungsende), `ABGB/VerjaehrungHemmung`
(Text), `GlBG/Fristen`, `GlBG/GueterRechtsfolgen` (RS0017546 als überholt gekennzeichnet; der Parameter `Verschiebung` bleibt), `VersVG/Praemienverzug` (Text, Ende rückt auf den nächsten Werktag,
nicht modelliert), `BTVG/Ruecktritt` (Text), `Fragen/Verjaehrungsfristen` (Antworttext).

**Gruppe B, reiner Zeitablauf (keine Verschiebung):** `UGB/Lagergeschaeft` und `UGB/RuecknahmeGutes`: Voreinstellung `Regel.keine` statt `Regel.zivilrecht`; die Beispiele nennen den
Vergleich mit `Regel.zivilrecht`.

**Nur Hinweis im Text (zwei Lesarten bleiben):** `UGB/FirmenbuchFuehrung`, `UGB/FirmaAnmeldungUnterscheidbarkeit`, `UGB/FirmenbuchVerlegungPublizitaet` (Ordnungs-, Gerichts- und Schutzfristen,
Anwendung von Art 5 unklar).

**Gruppe D (öffentliches Recht):** nicht angefasst.

Dazu `CORRECTIONS.md` (vier Zeilen), `site/module.md` (erzeugt) und die Recherche `reviews/2026-12-18-fristende-verjaehrung-recherche.md`.

## API-Änderungen

* `KlGG/Pachtzins`: entfernt `rueckforderungInFristW`, `abrechnungRechtzeitigW`, `beideLesarten` (Sätze `rueckforderung_wochenende`, `abrechnung_wochenende` statt `*_lesarten`);
  `bekanntmachungRechtzeitigW` nimmt jetzt den Kalender `k`.
* `UGB/UmladungVerdeckLadezeit`: `erklaerungRechtzeitig` hat den Parameter `r` verloren.
* `UGB/Lagergeschaeft`, `UGB/RuecknahmeGutes`: Voreinstellung von `r` jetzt `Regel.keine`.
* `UGB/UnternehmensuebergangHaftung`: `Regel.zivilrecht.ende k …` statt `endeBeiderLesarten`.

## Prüfungen

| Prüfung | Ergebnis |
|---|---|
| `lake build AustrianLawLean --wfail` (ganz, am Ende) | erfolgreich, 5467 Jobs |
| `tools/stellen.py --streng` | 7118/7118 Absätze, 15625/15625 Sätze, 0 Fehler, 0 Warnungen |
| `tools/hinweise.py --nur-fehler` | 0 Fehler (13 neue `rechtssatz-angaben`-Fehler behoben: Geschäftszahlen vor die RS-Nummer) |
| `tools/zitate.py --offline` auf allen geänderten Dateien | keine neue Meldung gegenüber `main` (die bekannten, vorher vorhandenen Meldungen bleiben) |
| `tools/module_erzeugen.py --pruefen` | OK, `site/module.md` neu erzeugt |
| `bash verify/check_sources.sh` | OK |

**Mutationsprüfung (`tools/mutiere.py -j 2`):**

| Modul (Definitionen) | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| `Grundlagen/Fristende` (ganz) | 95 | 86 | 82 | 4 |
| `UGB/RechnungslegungFristen` (ganz) | 70 | 60 | 46 | 14 |
| `UGB/OGAufloesung` (ganz) | 54 | 48 | 44 | 4 |
| `UGB/UmladungVerdeckLadezeit` (ganz) | 73 | 66 | 61 | 5 |
| `UGB/OGGesellschafterpflichten` (`verjaehrungsende`) | 2 | 1 | 0 | 1 |
| `KlGG/Kuendigung` (`letzterZugang*`, `fristGewahrtW`) | 9 | 7 | 5 | 2 |
| `KlGG/Pachtzins` (`bekanntmachung*`) | 8 | 6 | 6 | 0 |
| `ZivMediatG/Eintragung` (`antragSpaetEnde`, `spaetesterAntragSuche`, `antragRechtzeitigW`) | 19 | 16 | 12 | 4 |
| `UGB/UnternehmensuebergangHaftung` (`erbeEinstellungRechtzeitig`, `widerspruchMoeglich`) | 19 | 15 | 15 | 0 |
| `UGB/Lagergeschaeft` (`zeitraum*`, `sonstigeKostenFaellig`) | 16 | 9 | 9 | 0 |
| `UGB/RuecknahmeGutes` (`sperreAbgelaufen`, `kuendigungsfristAbgelaufen`, `verjaehrungsende`) | 9 | 2 | 2 | 0 |

Alle Überlebenden sind gleichwertig: Suchgrenzen der Rückrechnung (Zahlen 31·n+62, 400, 400 Tage; ein Tag mehr oder weniger ändert nichts), Vertauschung der Argumente kommutativer
`Wertung.und`, und die Notifikation des Karfreitags (`argKalender .ja` statt `.offen`) dort, wo die Funktion sie nicht liest (`avg33`, `vorangehenderWerktag`/`rueckwaerts`) oder wo nur das späte Ende
zählt. Zwei echte Lücken wurden mit neuen Sätzen geschlossen: `argKalender_vorgabe` (Voreinstellung der Notifikation) und `verjaehrung_karfreitag` (`verjaehrungsende` am Karfreitag; getötet nach Nachlauf).
`KlGG/Kuendigung`: Die beiden Überlebenden sind die Zahlen der Suchgrenze in `letzterZugang`.

## Offene Punkte

1. **Samstag-Verjährung:** Nach 2012 gibt es keine gefundene OGH-Entscheidung zum Samstag als Ende einer Verjährungsfrist; das Modell nimmt Art 5 EuFrÜb (Samstag) an (7 Ob 157/07z; OLG Wien 8 Rs 110/25t).
   Das ist eine Annahme, nicht `offen`.
2. **Karfreitag** bleibt `offen` (keine Entscheidung, keine gefundene Änderungs-Notifikation).
3. **Rückwärts:** Der Samstag zählt als Werktag; ein Ende am Samstag bleibt der Samstag (beide Lesarten stimmen überein, `samstag_rueckwaerts`, Annahme 8). Die Lehrmeinung von Kolmasch (nach den Zitaten in 10 ObS 90/20p) ist nicht gelesen. Der **nächste** Werktag ist bewusst keine Lesart mehr.
4. **Spannung:** RS0028167 (gesetzliche Abweichung geht vor) gegen OLG Wien 8 Rs 110/25t („Das EuFrÜb derogiert …“); im Kopf von `Grundlagen/Fristende` festgehalten, `Regel.keine` führt die Abweichung.
5. **Ladezeit** in `UmladungVerdeckLadezeit` (§ 573 Abs 1, `nachAblaufLadezeit`) bleibt unverändert (Zeitablauf, nicht die Rückrechnung).
6. **`fruehesterTag`** in `RechnungslegungFristen` ist neu gedeutet (vorangehender Werktag statt zwei Rechenlesarten am Wochenende); die Beispielwerte der abhängigen Module sind mitgezogen.
7. **Gruppe B – Entscheidung nötig:** In `Lagergeschaeft` und `RuecknahmeGutes` war die Voreinstellung `Regel.zivilrecht` (Paket G); jetzt `Regel.keine`, weil es Zeitablauffristen sind (Sperre, Kündigungsfrist
   ohne Erklärungsmoment, Dreimonatszeitraum). Das widerspricht der damaligen Vorgabe; bitte bestätigen oder zurücknehmen.
8. **Zwei Lesarten bleiben** in `FirmenbuchFuehrung`, `FirmaAnmeldungUnterscheidbarkeit`, `FirmenbuchVerlegungPublizitaet` (Ordnungs-, Gerichts-, Schutzfristen; ob Art 5 gilt, ist unklar).
9. **GlBG:** Der Parameter `Verschiebung` hat weiter keine Voreinstellung im Code; die Texte nennen RS0017546 als überholt.
10. **VersVG/Praemienverzug:** Die Fristverschiebung (nächster Werktag) ist nur im Text, nicht im Modell.
11. **Nicht geändert:** `ZPO/RuhenVerfahren168` und `TEG/Verschollenheit` (Gruppe D beziehungsweise bereits ohne Verschiebung), `AStG`/`ZivMediatG` Hemmung (nutzen schon `zivilEnde`), TNG, AHG,
    `Faelle/Wasserschaden`, `Fragen/Grundstuecksteilung`, `Fragen/Streitbeilegung`.
12. `site/befunde.md` enthält zu diesen Modulen keinen Text „offen wegen Verschiebung“; unverändert.
13. `lake build -j4` kennt dieses `lake` nicht („unknown short option '-j'“); der Bau läuft ohne die Option.

## Review und Fix (18. 12. 2026)

Unabhängiges Review: `reviews/2026-12-18-fristende-verjaehrung-review.md` (Urteil: nach Fixes mergen, kein „muss“-Befund). Behoben im Fix-Commit:

**„soll“**
1. `UGB/Lagergeschaeft`: Der veraltete Satz zur Verjährung (`RuecknahmeGutes`, `Ablieferungshindernisse` lasse ein Ende an einem freien Tag `offen`) ist durch die richtige Aussage ersetzt (Verjährung rückt nach `Regel.zivilrecht`, offen nur der Karfreitag).
2. `KlGG/Kuendigung`, `frist_weit_zu_spaet`: Wochentag berichtigt (31. 8. 2027 Dienstag, 1. 9. 2027 Mittwoch).
3. **Samstag rückwärts:** `vorangehenderWerktag` rechnet jetzt wie § 903 Satz 3 ABGB (`Regel.abgb903`: nur Sonntag und anerkannter Feiertag sind frei, der Samstag ist Werktag). Beide Lesarten (spiegelbildliches § 903, Lehrmeinung ohne Wirkung des freien Tages) lassen ein Ende am Samstag auf dem Samstag; das Modell liefert dort `Ende.am` statt `offen` (neuer Satz `samstag_rueckwaerts`, mit der Voraussetzung, dass der Samstag kein Feiertag ist). Eine dritte Lesart „Samstag frei wie nach Art 5“ setzt Art 5 rückwärts voraus (Art 1 Abs 1 letzter Satz, RS0116194) und ist keine Lesart. Annahme (8) neu gefasst; Beispiele und Texte in `Fristende`, `OGAufloesung` (neuer Sonntagsfall 2024), `UmladungVerdeckLadezeit` (Ende am 22. 12. neu), `RechnungslegungFristen`, `KlGG/Kuendigung`, `KlGG/Pachtzins`, `ZivMediatG/Eintragung` (Sonntagsfall 2026 ergänzt), `BewertungGrundsaetze`, `StilleGesellschaftBeendigung` nachgezogen.
4. **Rechtsprechung abgeschwächt:** 10 ObS 160/20g (Rn 17 f) trägt nur, dass das Übereinkommen auf eine Altersstufe nicht anzuwenden ist (Bericht Punkt 8); OLG Wien 33 R 165/25i (RIS-Text gelesen, Punkt 3) nennt die Benutzungsschonfrist eine Zeitdauer. Dass Sperr-, Warte- und Kündigungsfristen Zeitablauf sind, steht jetzt als Annahme (Folgerung aus Art 5 und dem Bericht Nr 30), nicht als Rechtsprechung. 7 Ob 157/07z: Befristung einer einstweiligen Verfügung, entschieden ein Sonntag, der Samstag steht im Grundsatz (Wiedergabe von Art 5). `VersVG/Praemienverzug`, `BTVG/Ruecktritt`, `GlBG/*`: Das Rücken auf den nächsten Werktag ist als Folgerung (Analogie) gekennzeichnet; RS0017546 gilt „nach den RIS-Angaben“ als überholt, eine Entscheidung speziell zu § 38 VersVG oder zu GlBG-Fristen fand sich nicht. `CORRECTIONS.md` entsprechend.
5. **Hausstil:** Wörtliches aus Rechtssätzen und Entscheidungen steht in »…« (RS0017546, RS0017550 mit dem vollen Rechtssatztext, 5 Ob 147/98y), „spiegelbildlich“ und das ›…‹ in `RechnungslegungFristen` sind in ‚…‘ bzw. »…« umgestellt. `tools/hinweise.py --nur-fehler`: 0 Fehler.
6. **Theoremqualität:** `rueckwaerts_spaet`, `rueckwaerts_frueh`, `zeitablauf_ende` und `argKalender_vorgabe` sind im Docstring als ausgewiesene Entfaltungen gekennzeichnet, `zeitablauf_eq_keine` als fast definitorisch. `rueckwaerts_spaet` steht nicht mehr in der Modultabelle (dort `samstag_rueckwaerts`); der Befund sagt, dass „der nächste Werktag ist keine Lesart“ per Konstruktion gilt und durch 10 ObS 90/20p und Art 1 Abs 1 letzter Satz belegt ist, nicht durch einen Satz.
7. `UGB/FirmenbuchVerlegungPublizitaet`: Die Einordnung der 15-Tage-Frist (§ 15 Abs 2) bleibt offen, ist aber jetzt gleich begründet: vom Gesetz her Zeitraum mit Rechtsfolge (Zeitablauf), von der Rechtshandlung des Dritten her Frist mit Handlung (Art 5). Unterschied zu `Lagergeschaeft` ausdrücklich begründet (dort bloße Fälligkeitsgrenze ohne Handlung, darum `Regel.keine`). Offene Frage an Harald bleibt Punkt 7 oben.

**„kann“**
1. `erklaerung_rechtzeitig_nein`: Doc-Kommentar berichtigt. 2. `bekanntmachung_freier_tag`: Titel und Text berichtigt (der freie Tag ist der Tag der strengeren Zählung, Sonntag, 28. 2.; der Samstag davor ist jetzt `ja`).
3. **Mutationszahlen:** `UGB/OGAufloesung` und `Grundlagen/Fristende` mit `tools/mutiere.py -j 2` neu gemessen: OGAufloesung 54 / 48 gültig / 44 getötet / 4 überlebt / 6 ungültig (gleich geblieben, dieselben vier gleichwertigen Überlebenden); Fristende 95 / 86 / 82 / 4 / 9 (Überlebende jetzt: dreimal Karfreitag-Wertung bei `avg33`, einmal `karfreitagFrei` bei `vorangehenderWerktag`, alle gleichwertig; die Voreinstellung `argKalender` wird von `argKalender_vorgabe` getötet). Die Modultexte sind angepasst.
4. Der Bericht führte `Ablieferungshindernisse` unter den geänderten Modulen; im Diff ist das Modul nicht enthalten (es übernimmt die Regel über `SpeditionFesteSpesenVerjaehrung`). 5. `Lagergeschaeft` verweist jetzt auf `zeitablauf_eq_keine` (`Regel.keine` direkt ist dieselbe Rechnung wie `Fristfunktion.zeitablauf`).
6. Namen in Code-Schrift: `site/build.py` mit dem API-Index (ohne `web/.daten` zu berühren, in ein Scratch-Verzeichnis gebaut) löst alle Namen auf, Exit 0, nur die zwei bekannten BPGG-Warnungen. Der zweite Schritt von `verify/check_links.sh` (Linkziele der gebauten Seite, braucht Astro/pnpm) ist nicht gelaufen.
7. Annahme (10) in `Grundlagen/Fristende` und im Kopf von `RechnungslegungFristen` sowie je ein Satz in `AbschlusspruefungUnabhaengigkeit`, `BewertungGrundsaetze`, `BuchfuehrungInventar`, `StilleGesellschaftBeendigung`, `KonzernabschlussInhalt`: Die Einordnung der Rückblickfenster als zurückberechnete Frist und die der Einreichung als Handlungsfrist sind Analogien. 8. `CORRECTIONS.md`: RS0017546 mit der Einschränkung.

**Prüfungen nach dem Fix:** geänderte Module und alle Importeure von `Grundlagen.Fristende` bzw. der geänderten Rechnungslegungs-, Pacht- und Kündigungsmodule einzeln gebaut (kein Gate, kein Vollbau); `tools/stellen.py --streng` 0 Fehler, `tools/hinweise.py --nur-fehler` 0 Fehler, `tools/module_erzeugen.py --pruefen` OK (`site/module.md` neu erzeugt), `verify/check_sources.sh` OK.

## Gate (18. 12. 2026)

Volles Gate nach den Review-Fixes: alle Spalten 0 außer `zitate=1` (Art 5 EuFrÜb wörtlich in `UGB/FirmenbuchVerlegungPublizitaet.lean`, EuFrÜb nicht in `stand/`). Das Zitat ist umschrieben; danach `tools/zitate.py --offline` für die Datei OK und das Modul gebaut.
