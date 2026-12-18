# Review: Fristende Lagergeschäft (§§ 420, 422 UGB), Commit 2e94511d

Worktree `/home/hsy/p/austrian-law-lean-fl`, Branch `fristende-lager`, Diff `origin/main...HEAD` (6 Dateien). Nur gelesen, nichts geändert oder committet. Keine Rechtsauskunft.

**Urteil: nach Fixes mergen.** Kein Muss. Vier kleine Soll-Punkte (Docstring-Rest, Kündigungstermin, Gegenansicht, RIS-Abfrage im Kopf), der Rest ist Kann.

## Was ich geprüft habe

* `lake build AustrianLawLean.UGB.Lagergeschaeft AustrianLawLean.UGB.RuecknahmeGutes`: ohne Fehler, ohne Warnungen. Kein `sorry`, `axiom`, `native_decide` im Diff.
* `tools/zitate.py --offline` (beide Dateien): OK. `tools/hinweise.py --nur-fehler`: 0 Fehler. `tools/module_erzeugen.py --pruefen`: OK. Kein Gate, kein Vollbau, kein npm.
* Wörtliche Zitate gegen die Quelle: Gesetz aus `.ris-cache`, Rechtsprechung und Bericht aus dem RIS-Volltext beziehungsweise `rm.coe.int/16800c96c6` (je ein Abruf, mit Pause von über 1 s).

## 1. Setzt der Commit die Entscheidung um?

* **Vorwärtsfristen bleiben Zeitablauf ohne Verschiebung:** ja. `zeitraumEnde`, `zeitraumAbgelaufen`, `sonstigeKostenFaellig`, `sperreAbgelaufen`, `kuendigungsfristAbgelaufen`, `ruecknahmeNachAbs1`, `ruecknahmeVerlangbar` nehmen `f : Fristfunktion := Fristfunktion.zeitablauf`.
* **Vereinbarter Rücknahmetermin ist Handlung und rückt:** ja. `ruecknahmeterminEnde` und `ruecknahmeRechtzeitig` sind neue Funktionen mit der Voreinstellung `Fristfunktion.zivilrecht`. Die Abbedingung ist `Fristfunktion.handlung Regel.keine`. Es ist eine eigene Eingabe und keine Lesart der Sperre. Das stimmt mit der Entscheidung überein.
* **Kündigungstermin rückwärts mit zwei Lesarten:** nur als Text, nicht als Code (siehe Soll 2).

## 2. Ändern sich Rechenergebnisse?

Nein.
* Die Voreinstellung wechselt von `Regel.keine` auf `Fristfunktion.zeitablauf`. Beide rechnen gleich (`Grundlagen.Fristende.zeitablauf_eq_keine`, `zeitablauf_ende`).
* Alle Beispielsätze (`faelligkeit_*`, `ruecknahme_wochenende`) sind im Diff nur umbenannt (`Regel.zivilrecht` zu `Fristfunktion.zivilrecht`, `Regel.abgb903` zu `Fristfunktion.handlung Regel.abgb903`). Zahlen und Ergebnisse sind gleich geblieben.
* Aufrufer außerhalb der zwei Module gibt es nicht. `Frachtgeschaeft` und `Ablieferungshindernisse` importieren `Lagergeschaeft`, nennen aber keine der geänderten Funktionen (grep). Ein positionales `Regel` als Argument gibt es nirgends.
* Neu sind nur `ruecknahmeterminEnde`, `ruecknahmeRechtzeitig`, `ruecknahmetermin_wochenende`, `ruecknahmetermin_karfreitag`, `sperre_am_folgetag_abgelaufen`, `ruecknahme_am_termin_rechtzeitig`. Dazu kommt der `@key p422/abs1/satz2` an `kuendigungsfristAbgelaufen`, der zur Funktion passt.

## 3. Wörtliche Zitate

Alle stimmen.
* **Gesetz („…“):**
  * Art 5 EuFrÜb „vor deren Ablauf eine Handlung vorzunehmen ist“ (`NOR12010626`): ✓.
  * § 903 ABGB „für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag“ und „für eine Leistung bestimmte letzte Tag“ (zusammenhängend im Text), Satz 2 und „vorbehaltlich gegenteiliger Vereinbarung“ (`NOR12018627`): ✓.
  * § 420 Abs 2 und § 422 Abs 1 (`NOR40070044`, `NOR40070046`): ✓.
* **Rechtsprechung (»…«):**
  * 10 ObS 90/20p (1. 9. 2020), Rn 17: »Derjenige, der fristgebunden handeln muss, soll davor bewahrt werden, entweder an einem Ruhetag tätig werden zu müssen oder die Frist nicht vollständig ausnützen zu können«: ✓ (Randzahl [17] stimmt).
  * Rn 23 bis 25 (überwiegende Lehre vorangehender Werktag; Kolmasch aA; offengelassen): ✓.
  * 4 Ob 18/75 (22. 4. 1975): »Der Tag der Kündigungserklärung ist somit nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst.«: ✓. Es ist AngG, im Text steht „zwingendes Recht“.
  * RS0017537 (`ECLI:AT:OGH0002:1992:RS0017537`): »gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art)«: ✓.
  * 10 ObS 160/20g (26. 2. 2021), Rn 17 f: Alter ist keine „Frist“ im Sinn des Übereinkommens (Bericht Punkt 8), Bericht als „wichtige Auslegungshilfe“: ✓. Die Entscheidung sagt nichts zu Sperren oder Mindestdauern. Das benennen die Köpfe richtig.
* **Erläuternder Bericht (‚…‘, englisch):** Nr 30 „the mere passing of a certain period of time entails certain legal effects“ ✓. Nr 10 (Mietvertrag über einen Monat ab 1. März endet am 31. März; „clearly did not constitute time-limits“) ✓. Nr 17 (zurückberechnete Fristen) ✓. Abschnitt II („does not constitute an instrument providing an authoritative interpretation“) ✓. Die Form ‚…‘ für Bericht und Materialien entspricht AGENTS.md (Zeile 236).
* **Nicht unabhängig geprüft:** OLG Wien 15 R 157/24d (11. 2. 2025). Die Suche im RIS nach der Geschäftszahl findet nichts. Es steht ohne »…« nur als Verweis in der Gegenansicht und ist aus `Grundlagen/Fristende.lean:80` übernommen, wo die Stelle schon stand.

## 4. Tragen die neuen Sätze Gehalt?

* `ruecknahmetermin_wochenende` und `ruecknahmetermin_karfreitag`: ja. Sie stellen Termin und Sperre mit demselben Datum nebeneinander (Samstag 17. 4. 2027: Sperre am Sonntag abgelaufen, Rücknahme bis Montag rechtzeitig; Karfreitag 26. 3. 2027: dazwischen `offen`). Die Kalendertage stimmen (17. 4. 2027 Samstag, Ostersonntag 28. 3. 2027).
* `ruecknahme_am_termin_rechtzeitig`: ja. Am Terminstag ist die Rücknahme für jede Regel `r` `ja`, auch beim offenen Karfreitag. Der Beweis stützt sich auf `handlung_nie_frueher` und `rechtzeitig_ja_wenn_le_frueh`.
* `sperre_am_folgetag_abgelaufen`: gering, aber brauchbar. Es ist im Kern das Ausrollen von `zeitablauf` (Ende gleich rechnerischer Tag) für alle gültigen Daten ab 2000, also ein Regressionsanker für die Voreinstellung. Laut Bericht bricht ihn die Mutation „Voreinstellung auf `zivilrecht`“. Der Docstring sagt „Der Satz trennt die beiden Tatsachen“. Das stimmt nur zusammen mit dem Beispiel `ruecknahmetermin_wochenende`; der Allsatz zeigt allein nur die eine Hälfte (siehe Kann 3).
* Die Beispiele Samstag und Karfreitag sind richtig und bei der Sperre auch kein doppeltes Material: Am Karfreitag steht die Vergleichsrechnung `faelligkeit_karfreitag` schon da, hier geht es um den Termin.

## 5. Behauptung zu `Grundlagen.Fristende` und anderen Modulen (grep)

Die Behauptung im Bericht stimmt, ein Nachziehen ist nicht nötig.
* `grep "160/20g"` in `AustrianLawLean`: nur `Grundlagen/Fristende.lean` (Z. 79, 89, 405) und die zwei Lager-Module. Z. 89 und 405 sagen schon: „reicht nur bis zu Altersstufen (OGH 10 ObS 160/20g) und einer Zeitdauer (OLG Wien 33 R 165/25i)“ und „die Einordnung … ist eine Annahme“. Das deckt sich mit der neuen Fassung. Z. 79 zitiert 10 ObS 160/20g für etwas anderes (Zugang statt Absendung, RS0122645), ebenfalls zutreffend.
* Kein anderes Modul nennt 10 ObS 160/20g als Stütze für Sperren oder Mindestdauern. `FirmenbuchVerlegungPublizitaet` (Nr 30) führt die Einordnung ausdrücklich als offen. `CORRECTIONS.md` hat die Zeile angepasst; weitere Zeilen mit 160/20g gibt es dort nicht. `site/`, `README.md`, `PLAN.md`, `AGENTS.md`: keine Treffer.
* Optional: `Fristende.lean:89` und `:405` könnten Bericht Nr 9 bis 11 und 10 ObS 90/20p Rn 17 als weitere Stütze nennen. Nötig ist es nicht.

## 6. Namen in Code-Schrift

Alle genannten Namen gibt es und sie sind eindeutig: `Fristfunktion.zeitablauf/.zivilrecht/.rueckwaerts/.handlung`, `Regel.abgb903/.keine/.zivilrecht`, `Grundlagen.Fristende.zeitablauf_eq_keine`, `handlung_nie_frueher`, `rechtzeitig_ja_wenn_le_frueh`, `ruecknahmeterminEnde`, `ruecknahmeRechtzeitig`, `Datum.folgetag`, `Datum.toTag_folgetag`, `Lagergeschaeft.zeitraumEnde`. Die Beispielnamen im Bericht (`ruecknahmetermin_karfreitag` usw.) gibt es.

## Muss

Keine.

## Soll

1. **Veralteter Docstring:** `RuecknahmeGutes.lean:142` (Beispiel `ruecknahme_wochenende`) sagt noch „rückt nicht (Voreinstellung `Regel.keine`)“. Die Eingabe heißt jetzt `f`, die Voreinstellung ist `Fristfunktion.zeitablauf`. Das ist der einzige Rest der alten Benennung in einer Behauptung. Die übrigen `Regel.keine` im Diff sind Vergleiche (`zeitablauf_eq_keine`, Abbedingung) und richtig.
2. **Kündigungstermin klären:** Die Entscheidung nennt „Kündigungstermin rückwärts mit zwei Lesarten“. Der Commit hat dafür nur Text („nicht modelliert … hätte `Fristfunktion.rueckwaerts`“), keine Funktion und kein Beispiel. Wenn gemeint war, dass er im Kopf benannt wird, genügt es. Wenn das Modell die zwei Lesarten rechnen soll, fehlt eine kleine Funktion (zum Beispiel späteste Kündigung zu einem Termin mit `Fristfunktion.rueckwaerts`) samt Beispiel mit Samstag und Sonntag. Das bitte beim Maintainer nachfragen oder im Bericht ausdrücklich als bewusst nicht umgesetzt festhalten.
3. **Gegenansicht vollständiger zitieren:** 10 ObS 90/20p Rn 17 beginnt mit „Normiert wird eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen des Privatrechts“. Das spricht eher für die Gegenansicht (Verschiebung bei jeder vorwärtsberechneten materiell-rechtlichen Frist). Beide Köpfe zitieren nur den Zwecksatz. Ein Satz in der Gegenansicht („Rn 17 fasst die Ablaufhemmung für vorwärtsberechnete Fristen allgemein; der OGH spricht dort von Fristen, bei denen jemand handeln muss“) macht die Stütze ehrlicher.
4. **RIS-Abfrage im Kopf ungenau:** Beide Köpfe schreiben „RIS ‚UGB §422‘ und ‚HGB §422‘: nur ein Rechtssatz zu § 417“.
   * Abfrage vom 18. 12. 2026: `UGB §420` und `UGB §422` je 0 Treffer. `HGB §422` liefert RS0062432 (1 Ob 17/51; Normen HGB § 417 **und** § 422; der Rechtssatz nennt § 422 Abs 2 HGB, nichts zum Fristende). `HGB §420` liefert RS0029501 (3 Ob 649/54, Lagergebühr bei fremdem Gut) und RS0062440 (1 Ob 380/53, Haftung für Lagerkosten), beide nichts zum Fristende.
   * Die Aussage „keine Entscheidung zum Fristende“ bleibt richtig. Für § 420 fehlt aber die HGB-Abfrage im Text, und der Dateikopf von `Lagergeschaeft` (Z. 39, 43) sagt weiter „keine Rechtssätze gefunden“, ohne die HGB-Abfrage. Vorschlag: „UGB §420/§422: 0 Treffer; HGB §420: RS0029501, RS0062440; HGB §422: RS0062432; nichts davon zum Fristende“.

## Kann

1. **Kündigungsfrist als Rücknahmefrist:** Im Kopf von `RuecknahmeGutes` steht die Gegenansicht nur für die Lagerzeit. Die Lesart „Einlagerer muss bis zum Ende der Kündigungsfrist abholen, also Leistung mit letztem Tag“ steht nur in der Recherche (3.4), nicht in der Datei. Ein Satz im Kopf genügt, damit die Lesart auch am Modul sichtbar ist.
2. **Modultabelle und Befunde:** Die Tabelle (und `site/module.md`) nennt von den neuen Sätzen nur `ruecknahmetermin_wochenende`. Die Befunde im Kopf nennen alle vier. Die anderen drei (`ruecknahmetermin_karfreitag`, `sperre_am_folgetag_abgelaufen`, `ruecknahme_am_termin_rechtzeitig`) kann man ergänzen, dann `python3 tools/module_erzeugen.py`.
3. **Docstring `sperre_am_folgetag_abgelaufen`:** „Der Satz trennt die beiden Tatsachen“ zu „Gegenstück zu `ruecknahmetermin_wochenende`“ abschwächen. Der Satz allein zeigt nur die Sperre.
4. **RS0017537:** Der Rechtssatz betrifft Erklärungen. Eine Rücknahme ist eine Leistung. § 903 Satz 3 nennt die Leistung im Gesetzestext ausdrücklich; die Stütze ist daher sinngemäß. Ein „sinngemäß“ oder „Erklärungstermine, Leistung nach dem Wortlaut des Satzes 3“ macht das ehrlich.
5. **Recherche:** In `reviews/2026-12-18-fristende-lager-recherche.md` Z. 154 ein Halbgeviert „–“ (Hausstil). Der Satz „Der Maintainer hat für keine der drei Fristen Recht“ in 1. liest sich wie eine Wertung gegen die Entscheidung. Neutraler: „Die Quellen tragen die Verschiebung für diese Fristen nicht“. Das ist nicht ausgeliefert, nur Verfahrensdoku.
6. **`OLG Wien 15 R 157/24d`:** am RIS-Volltext nicht abgefragt (siehe 3). Wenn der Volltext nicht greifbar ist, im Bericht „nicht unabhängig geprüft“ nennen.

## Ergebnis

Die Umsetzung entspricht der Entscheidung. Die Rechenergebnisse sind unverändert, Zitate stimmen. Die Gegenansicht und die Lücken sind offen benannt. Nach den vier Soll-Punkten (1 und 4 sind Textkorrekturen, 2 eine Rückfrage, 3 ein Satz) kann der Branch gemergt werden.
