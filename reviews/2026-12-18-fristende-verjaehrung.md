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
* **`vorangehenderWerktag`:** Montag bis Freitag, der nicht nach `Regel.art5` frei ist; der Karfreitag zählt als Werktag, der Samstag nicht (Annahme 8).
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
3. **Rückwärts:** Der Samstag gilt als Nicht-Werktag (Annahme 8); die Lehrmeinung von Kolmasch (nach den Zitaten in 10 ObS 90/20p) ist nicht gelesen. Der **nächste** Werktag ist bewusst keine Lesart mehr.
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
