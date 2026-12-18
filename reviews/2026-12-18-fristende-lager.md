# Fristende an freien Tagen: Lagergeschäft (§§ 420, 422 UGB), Umsetzung (18. 12. 2026)

Bericht zur Umsetzung der Recherche `reviews/2026-12-18-fristende-lager-recherche.md` nach der Entscheidung des Maintainers (18. 12. 2026). Rechtsauskunft ist es nicht.

## Entscheidung und Ergebnis in einem Satz

Die Fristen in `UGB/Lagergeschaeft.lean` (Fälligkeit der sonstigen Lagerkosten nach je drei Monaten, § 420 Abs 2 Satz 2) und `UGB/RuecknahmeGutes.lean` (Sperre bei bedungener Lagerzeit und nach drei Monaten, Kündigungsfrist von einem Monat, § 422 Abs 1) bleiben **reiner Zeitablauf ohne Verschiebung**; neu ist die richtige Begründung, ein eigener Eingang für eine vereinbarte Rücknahme „bis …“ (Leistungstermin mit Handlung, der verschoben wird) und die ehrliche Benennung dessen, was die Quellen nicht tragen. **Die Rechenergebnisse ändern sich nicht.**

## Was sich geändert hat

### `UGB/Lagergeschaeft.lean`

* **Kopf (Abschnitt „Wortlautfragen ohne Rechtssatz“, § 420 Abs 2 Satz 2):** Neu begründet. Niemand muss vor dem Ende handeln (Art 5 EuFrÜb: Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“; § 903 Satz 3 ABGB: der „für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag“); Erläuternder Bericht Nr 30 und Nr 9 bis 11; Zweck der Verschiebung nach OGH 10 ObS 90/20p Rn 17 (wörtlich in »…«, am RIS-Volltext geprüft); wer die Verschiebung tragen würde (der Lagerhalter, nicht der Einlagerer, der vor dem Ende nichts tun muss). Ehrlich benannt: **keine Entscheidung zu §§ 420, 422 UGB**; die Einordnung ist eine **Übertragung vom Bericht** (Miet- und Dienstverträge, nicht der Lagervertrag); **10 ObS 160/20g trägt nur „Alter ist keine Frist“** (Rn 17 f) und ist hier als Stütze für Sperren und Fälligkeitsfristen **ausdrücklich verneint** (die ältere Stütze stand in `Grundlagen.Fristende` und in `CORRECTIONS.md`; dort siehe unten). Die Gegenansicht (Zahlungstermin, OLG Wien 15 R 157/24d) ist genannt.
* **Zusätzlich zitierte Normen:** Art 5 EuFrÜb (`NOR12010626`) und ABGB § 903 (`NOR12018627`) stehen in einem eigenen Absatz unter „Fassung“ (nicht in der Fassungszeile, damit `tools/stellen.py` keine Stellen beansprucht), damit das Zitate-Gate den Wortlaut prüfen kann.
* **Code:** `zeitraumEnde`, `zeitraumAbgelaufen`, `sonstigeKostenFaellig` nehmen statt `r : Regel := Regel.keine` jetzt `f : Fristfunktion := Fristfunktion.zeitablauf`. Das ist dieselbe Rechnung (`Grundlagen.Fristende.zeitablauf_eq_keine`), aber die Voreinstellung nennt jetzt die Art der Frist statt eines Ersatzes. Die Beispiele `faelligkeit_wochenende` und `faelligkeit_karfreitag` nennen als Vergleichsrechnung `Fristfunktion.zivilrecht` (vorher `Regel.zivilrecht`); **alle Zahlen und Ergebnisse der Beispiele sind unverändert**.

### `UGB/RuecknahmeGutes.lean`

* **Kopf:** Veralteter Satz („Sperre und Kündigungsfrist mit der Regel `Regel.zivilrecht` als Voreinstellung“) ersetzt. Neuer Abschnitt in „Spannungen“: gleiche Begründung für die bedungene Lagerzeit (Vertragsdauer), die Dreimonatsfrist (gesetzlich unterstellte Mindestlagerzeit) und die Kündigungsfrist (Zeitraum zwischen Kündigung und Wirkung; 4 Ob 18/75: »Der Tag der Kündigungserklärung ist somit nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst.« am Volltext geprüft; AngG, zwingendes Recht, keine Aussage zum UGB), dazu die Gegenansicht (§ 902 Abs 1 und § 903 Satz 2 sind mit dem Modell vereinbar; Satz 3 betrifft nur einen für eine Erklärung oder Leistung bestimmten letzten Tag).
* **Vereinbarter Rücknahmetermin** (neu, eigener Punkt im Kopf): Eine Rücknahme „bis zum 30. 6.“ ist ein Leistungstermin mit Handlung, nicht die bedungene Lagerzeit (RS0017537: § 903 Satz 3 „bezieht sich gleichermaßen auf Erklärungsfristen und Erklärungstermine“).
* **Kündigungstermin:** Im Kopf als **nicht modelliert** benannt (kommt in § 422 nicht vor, das Modell berührt ihn nicht): zurückberechnet (Art 1 Abs 1 letzter Satz EuFrÜb, Bericht Nr 17), die zwei Lesarten (das rechnerische Ende und der vorangehende Werktag, dazwischen `offen`, nie der nächste Werktag; 10 ObS 90/20p Rn 23 bis 25) wären `Fristfunktion.rueckwaerts`. Kein Code, weil der Kündigungstermin im Modell nicht vorkommt. Ebenfalls als nicht modelliert genannt: Zugang der Kündigung, Geschäftsstunden bei der Rücknahme (§ 418 UGB, Art 3 Abs 2 EuFrÜb).
* **Code:** `sperreAbgelaufen`, `kuendigungsfristAbgelaufen`, `ruecknahmeNachAbs1`, `ruecknahmeVerlangbar` nehmen `f : Fristfunktion := Fristfunktion.zeitablauf` statt `r : Regel := Regel.keine`; Docstring von `sperreAbgelaufen` berichtigt (er nannte noch die Voreinstellung `Regel.zivilrecht`), `kuendigungsfristAbgelaufen` trägt jetzt `@key p422/abs1/satz2` und die Einordnung. `ruecknahme_wochenende` unverändert in den Ergebnissen (Vergleich mit `Fristfunktion.zivilrecht`, `Fristfunktion.handlung Regel.abgb903`).
* **Neu:** `ruecknahmeterminEnde` (Ende eines vereinbarten Rücknahmetermins, Voreinstellung `Fristfunktion.zivilrecht`, also `handlung Regel.zivilrecht`; Abbedingung: `Fristfunktion.handlung Regel.keine`) und `ruecknahmeRechtzeitig` (`ja` bis zum Ende einschließlich, `nein` danach, dazwischen `offen`). Eigene Eingabe, nicht Lesart der Sperre; § 422 regelt den Termin nicht.
  * `ruecknahmetermin_wochenende`: Termin am **Samstag, 17. 4. 2027** rückt auf Montag, 19. 4. (rechtzeitig am Samstag, Sonntag und Montag, nicht mehr am Dienstag); abbedungen und nach dem Wortlaut des § 903 Satz 3 (Samstag nicht genannt) ist es ab Sonntag versäumt. **Derselbe Tag als Ende der bedungenen Lagerzeit:** Die Sperre ist am Sonntag schon abgelaufen (`ja`), die Rücknahme aber noch rechtzeitig (`ja`).
  * `sperre_am_folgetag_abgelaufen` (Allsatz): Am Tag nach dem Datum ist die Sperre für jedes gültige Datum ab 2000 abgelaufen. Mit dem Beispiel zeigt er den Unterschied zum Termin.
  * `ruecknahme_am_termin_rechtzeitig` (Allsatz): Am Terminstag selbst ist die Rücknahme für jede Regel `r` rechtzeitig (stützt sich auf `handlung_nie_frueher`).

### Weitere Dateien

* `site/module.md` (erzeugt, `python3 tools/module_erzeugen.py`): neues Beispiel `ruecknahmetermin_wochenende` in der Modultabelle von `UGB/RuecknahmeGutes`.
* `CORRECTIONS.md`: Zeile vom 18. 12. 2026 zu `Lagergeschaeft`/`RuecknahmeGutes` an den Stand angepasst (Voreinstellung jetzt `Fristfunktion.zeitablauf`, Begründung, Bericht).
* `reviews/2026-12-18-fristende-lager-recherche.md` (Recherche, unverändert, mitcommittet).
* `site/befunde.md`: **keine Änderung nötig**; sie nennt weder die Lesart zum Lagerfristende noch diese Module (geprüft mit `grep` nach `Lager`, `Zeitablauf`, den Modul- und Funktionsnamen). Auch `Fragen`, `Faelle` und `Pruefungen` nennen sie nicht.
* Abhängige Module (`Ablieferungshindernisse`, `Frachtgeschaeft`, `HaftungGehilfenFolgefrachtfuehrer`, `VerfuegungsrechtEmpfaenger`, `PfandrechtFrachtfuehrer`, `Ladeschein`) rufen weder `zeitraumEnde` noch `sperreAbgelaufen` noch `kuendigungsfristAbgelaufen` auf; sie bauen unverändert (`lake build --wfail`).

## Prüfungen (einzeln, ohne Gate, ohne Vollbau, ohne npm)

* `lake build --wfail` der zwei Module und ihrer Abhängigen (`Lagergeschaeft`, `RuecknahmeGutes` und sechs Module, die sie importieren): ohne Fehler und Warnungen.
* `python3 tools/hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise. (Ein erster Lauf meldete eine Geschäftszahl hinter RS0116194 in derselben Zeile; umformuliert.)
* `python3 tools/zitate.py --offline` für beide Dateien und `python3 verify/zitate_gate.py`: Ausgang 0, keine Fehlzitate in beiden Dateien (die Wortlaute aus Art 5 EuFrÜb und § 903 ABGB werden gefunden; Gesetzeswortlaut nur in „…“, Rechtsprechung nur in »…« mit Geschäftszahl oder RS-Nummer, eigene Wörter in ‚…‘).
* `python3 tools/module_erzeugen.py --pruefen`: OK. `python3 tools/stellen.py`: 0 Fehler, 0 Warnungen.
* `bash verify/check_sources.sh`: OK.
* Mutation: siehe unten.

## Mutationsprüfung

`python3 tools/mutiere.py AustrianLawLean/UGB/Lagergeschaeft.lean AustrianLawLean/UGB/RuecknahmeGutes.lean --mut /home/hsy/scratch/mut/fl -j 2` (rund 40 Sekunden):

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Lagergeschaeft` | 103 | 89 | 86 | 3 | 14 |
| `RuecknahmeGutes` | 64 | 45 | 42 | 3 | 19 |

Vorher (Bericht `reviews/2026-12-17-ugb-paket-09.md`): `Lagergeschaeft` 103/89/86/3, `RuecknahmeGutes` 60/44/41/3. **Die Überlebenden sind dieselben wie zuvor**: Vertauschungen der Argumente bei den symmetrischen Kleene-Verknüpfungen `und` und `oder` (`mitLesart`, `benachrichtigungVersaeumt`, `pfandrechtWegenLagerkosten`, zwei in `ruecknahmeNachAbs1`, eine in `ruecknahmeVerlangbar`), gleichwertig. Die Mutation `argKalender .offen` zu `.ja` in `ruecknahmeterminEnde` überlebte im ersten Lauf (kein Beispiel mit Termin am Karfreitag); dafür gibt es jetzt `ruecknahmetermin_karfreitag`, ebenso fehlte ein Beispiel für die Voreinstellung von `ruecknahmeterminEnde` (`ruecknahmetermin_wochenende` ruft sie jetzt ohne Argument auf).

Das Werkzeug meldet für `sperre_am_folgetag_abgelaufen`, `ruecknahme_am_termin_rechtzeitig` und `ruecknahmetermin_wochenende` „ohne brechenden Mutanten“ (und `sperreAbgelaufen`, `ruecknahmeRechtzeitig` „ohne gültigen Mutanten“): Die Definitionen sind zu kurz für gültige Mutanten seiner festen Arten. **Von Hand gegengeprüft** (Kopien unter `/home/hsy/scratch/mut/fl/hand/`, je ein Mutant, Übersetzen mit `lake env lean`): (1) Voreinstellung von `ruecknahmeterminEnde` auf `Fristfunktion.zeitablauf`, (2) `argKalender .ja`, (3) `rechtzeitig` mit `Wertung.nicht`, (4) `sperreEnde` mit `Datum.folgetag e`, (5) Terminstag plus 1, (6) Voreinstellung von `sperreAbgelaufen` auf `Fristfunktion.zivilrecht`: alle sechs bricht mindestens ein Satz (1 erst nach Ergänzung des Beispiels).

## Offen und nicht geprüft

* **Webseitenbau** (`verify/check_links.sh`, Namensauflösung der Namen in Code-Schrift) ist nicht gelaufen (kein npm). Neu im Text stehen nur Namen, die es gibt (`ruecknahmeterminEnde`, `ruecknahmeRechtzeitig`, `sperre_am_folgetag_abgelaufen`, `ruecknahme_am_termin_rechtzeitig`, `ruecknahmetermin_wochenende`, `Fristfunktion.zeitablauf`, `Fristfunktion.zivilrecht`, `Fristfunktion.rueckwaerts`, `Regel.*`).
* **Keine Entscheidung zu §§ 420, 422 UGB.** Die Einordnung ruht auf Gesetzestext, Bericht (selbst gelesen, nicht authentisch) und 10 ObS 90/20p (Zweck). Die Lehre (Reischauer, Kolmasch, Klang) ist nur über die OGH-Zitate gesehen. Wo ein Vertrag oder die AÖSp eine Rücknahme „bis zum Ende der Lagerzeit“ verlangen, ist es ein Leistungstermin: dafür `ruecknahmeRechtzeitig`.
* `Grundlagen/Fristende.lean` nennt weiterhin „die Rechtsprechung reicht nur bis zu Altersstufen und einer Zeitdauer (10 ObS 160/20g, 33 R 165/25i)“ und „Das Modell rechnet solche Fristen mit `Fristfunktion.zeitablauf`“; das ist dort offen als Annahme des Aufrufers gekennzeichnet und stimmt mit der Berichtigung hier überein. Nicht angefasst (nicht im Auftrag).

## Review und Fix

Review `reviews/2026-12-18-fristende-lager-review.md` (Urteil „nach Fixes mergen“, keine Muss-Punkte). Behoben: Docstring von `ruecknahme_wochenende` nennt die Voreinstellung `Fristfunktion.zeitablauf`; der Satz aus 10 ObS 90/20p Rn 17 zur Ablaufhemmung vorwärtsberechneter Fristen steht jetzt bei der Gegenansicht; die Angabe zu den Rechtssätzen im RIS ist genauer (RS0062432, RS0029501, RS0062440, keiner zum Fristende). Der Kündigungstermin bleibt bewusst ohne Funktion: § 422 kennt ihn nicht, ein vertraglicher Termin wäre `Fristfunktion.rueckwaerts` mit den zwei Lesarten (Entscheidung des Maintainers 18. 12. 2026, Text im Kopf).

## Gate (18. 12. 2026)

Volles Gate auf 2e94511d: build=0 src=0 ax=0 ris=0 richtlinien=0 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=- golden=0 karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0, FERTIG. Nach den Textfixes: `lake build` der beiden Module, `zitate.py`, `hinweise.py` grün.
