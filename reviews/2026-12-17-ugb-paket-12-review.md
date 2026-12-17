# Review UGB Paket 12 (§ 554 bis § 585), Branch `ugb-paket-12`, Commit ac0b14b4

Geprüft im Worktree `austrian-law-lean-ug` (nur gelesen), sieben Module unter `AustrianLawLean/UGB/`. Kein Gate, kein Vollbau, kein RIS-Zugriff. Dateinamen ohne Pfad meinen `AustrianLawLean/UGB/<Name>.lean`.

## Befunde

Klasse 1 (falsches Recht) habe ich nicht gefunden. Die Befunde 1 bis 6 sind Klasse 3, die Befunde 7 bis 11 Klasse 4. Wo es um Auslegung geht, ist das vermerkt; die Entscheidung liegt beim Hauptagenten.

1. **Klasse 3: § 580 Abs 1, § 583, § 584; die Reiseart „ändert nichts“ ist zu weit gefasst.**
   `WartezeitRuecktrittFautfracht.lean:207-220` (`fautfrachtHaelfte`, `fautfracht_reiseart_unerheblich`; Befundtext Zeile 62). Dazu `FautfrachtZusammengesetzteReisen.lean:40` (Befundtext zu § 583).
   - Der Satz und sein Docstring „Die Art der Reise ändert die Fautfracht nicht“ gelten nur für § 580 Abs 1 allein. Für zusammengesetzte Reisen geben § 583 (zwei Dritteile) und § 584 (volle Fracht abzüglich höchstens der Hälfte) andere Beträge. Der Befundtext sagt flach „beträgt die Fautfracht zwei Dritteile“ (§ 583) und „gegen die halbe Fracht“ (§ 580).
   - `fautfrachtHaelfte f .zusammengesetzt` liefert ohne Warnung `(f/2, ⌈f/2⌉)`. Der Ergebnistyp `Nat × Nat` zeigt nur die Rundungsspanne, nicht den ungeklärten Vorrang.
   - Die Module widersprechen sich. `FautfrachtZusammengesetzteReisen.lean:36` (§ 585) sagt „Welche der drei Vorschriften im Einzelfall gilt, richtet sich nach Reise und Zeitpunkt“. Das setzt eine Aufteilung nach Reiseart voraus, nämlich § 580 für die einfache Reise, § 583 für Rückladung und Anfahrt, § 584 für andere zusammengesetzte Reisen. Im Kopf desselben Moduls (Zeile 31) und im Kopf von `WartezeitRuecktrittFautfracht` (Zeile 48) heißt es dagegen, der Text sage nichts zum Verhältnis und das Modell führe keine Rangfolge ein.
   - Richtig wäre:
     - Die „keine Rangfolge“-Entscheidung ist vertretbar und ehrlich. Gegen eine Aufteilung nach Reiseart spricht § 580 Abs 1 „sei diese eine einfache oder eine zusammengesetzte“. Für sie sprechen § 583 „statt der vollen Fracht nur“, § 584 „Bei anderen zusammengesetzten Reisen“ und die Aufzählung „§§ 580, 583, 584“ in § 585.
     - Die Formulierungen müssen sagen, dass § 580 Abs 1 allein gemeint ist, und auf §§ 583, 584 verweisen: Docstring in Zeile 205, Docstring von `fautfracht_reiseart_unerheblich`, die Befundtexte in Zeile 62 und in `FautfrachtZusammengesetzteReisen` Zeile 40.
     - Der Satz in Zeile 36 sollte neutral lauten („je nach Reise und Zeitpunkt kommen §§ 580, 583, 584 in Betracht; der Text ordnet das nicht“).
     - Empfehlenswert ist ein Beispielsatz, der die Konkurrenz sichtbar macht, etwa `fautfrachtHaelfte 90000 .zusammengesetzt = (45000, 45000)` gegen `zweiDritteilSpanne 90000 = (60000, 60000)`.
   - Zu den Beträgen selbst: Die Hälfte (≤ 1/2) liegt unter zwei Dritteln und unter jedem Wert nach § 584 (≥ 1/2); `abzug_hoechstens_haelfte` und `fautfracht_584_spanne` bilden das richtig ab. Die Rundung ist richtig (abgerundet bis aufgerundet; bei der Hälfte `f/2` bis `(f+1)/2`, bei zwei Dritteln `2f/3` bis `(2f+2)/3`).

2. **Klasse 3: § 567 Abs 2; die zweite Zählweise des Beginntags hat im Text keine Stütze.**
   `UmladungVerdeckLadezeit.lean:290-292` (`ladezeitEnde`, Schalter `beginntagZaehltMit = false`), Spannungen Zeile 59, Beispiele Zeile 387.
   - „Mit dem auf die Anzeige folgenden Tage beginnt die Ladezeit“ macht den Folgetag zum ersten Tag der Ladezeit. Die Lesart „Ende = Beginntag + Dauer“ lässt die Ladezeit praktisch einen Tag später beginnen. Sie macht in jedem Fall den letzten Tag `offen` (Beispiele: 17. 12. und 21. 12. `offen`).
   - Das Ergebnis `offen` ist hier vorsichtiger als der Text. Wenn die Lesart mit Literatur oder Handelsbrauch begründet werden kann, gehört die Begründung in die Spannungen; sonst sollte sie entfallen, und `nachAblaufLadezeit` rechnet nur mit der Verschiebung (siehe Nr 3).
   - Das ist ein Auslegungspunkt, kein Rechenfehler: Die Zählung mit Beginntag (`tage - 1`) ist richtig gerechnet (14. 12. 2026 + 1 + 5 = 20. 12.).

3. **Klasse 3: freie Tage am Ende von Lade- und Überliegezeit; § 573 Abs 1 und § 570 Abs 3 fehlen in der Begründung.**
   `UmladungVerdeckLadezeit.lean:60` und `:62` (Spannungen), `LiegegeldLadezeitBerechnung.lean:47` und `:190-192`.
   - Die Spannungen sagen, die §§ 567 bis 570 sagten nichts dazu, ob ein auf einen freien Tag fallendes Ende verschoben wird (Art 5 EuFrÜb, `anspruchBisAblauf` mit Spanne `offen`). § 573 Abs 1 („Tage in ununterbrochen fortlaufender Reihenfolge gezählt; insbesondere kommen in Ansatz die Sonntage und die Feiertage“) steht im selben Abschnitt und spricht für ein Ende ohne Verschiebung. Der Text wird im Modul `LiegegeldLadezeitBerechnung` modelliert (`in_ansatz_sonntag_feiertag_unerheblich`), aber in keinem Modul mit der Verschiebung der Enden zusammengeführt.
   - Dazu kommt die Rückwärtsfrist in § 570 Abs 3 („in allen Fällen als ununterbrochen fortlaufende Tage nach dem Kalender“). Sie ist im Kopf (Zeile 62) erwähnt, die Folgerung für das Ende selbst nicht.
   - Das Modell bleibt mit `offen` auf der sicheren Seite. Zu ergänzen ist in den Spannungen beider Module der Querverweis auf § 573 Abs 1 und eine Aussage, ob er die Verschiebung ausschließt (Auslegungsfrage).

4. **Klasse 3: § 563 Abs 1 Satz 2; die Lesart „Angaben des Satzes 1“ steht nur in der Prosa.**
   `GueterAngabenGefaehrlicheGueter.lean:170` (`haftungWegenAngaben`, Docstring Zeile 168-169; Spannungen Zeile 54 bis 55).
   - Die Funktion hat keinen Parameter vom Typ `Angabe`. Der Docstring sagt „(Maß, Zahl, Gewicht, Merkzeichen)“, und die Spannungen nennen das die Lesart des Modells. Wer `unrichtig = .ja` für eine Angabe über Art oder Beschaffenheit eingibt, erhält ohne Verschulden `ja`. Nach der eigenen Lesart gilt dafür § 564 mit Verschulden.
   - Richtig wäre ein Parameter `a : Angabe`, der für `artBeschaffenheit` und `andere` das Ergebnis `offen` gibt (oder auf `haftungNach564` verweist), und ein Satz dazu.
   - Daneben: Satz 3 sagt „haftet er **nur**, wenn“ (notwendige Bedingung). Das Modell gibt dort bei Verschulden `ja`. Die Spannungen (Zeile 55) begründen das mit der Rechnung „wie Satz 2 plus Verschulden“. Das ist offengelegt, bleibt aber ein Umkehrschluss.

5. **Klasse 3: § 566 Abs 2; Voreinstellung `offen` trotz Derogationsvermerk.**
   `UmladungVerdeckLadezeit.lean:136` (`verbotNach566`, `ausnahmeKueste := .offen`).
   - Ohne eine Eingabe zur Küstenausnahme ist das Verbot auf dem Verdeck nie `ja`: `verbotNach566 .verdeck .nein = .offen` (Beispiel Zeile 396), obwohl § 566 Abs 1 es ausspricht und Abs 2 laut RIS-Vermerk „derogiert“ ist. Der Aufrufer muss `.nein` für die Ausnahme ausdrücklich übergeben.
   - Das ist so im Kopf (Zeile 13, 58) begründet („rechnet nach dem RIS-Text“). Ob die Voreinstellung mit dem Vermerk zu vereinbaren ist, ist eine Entscheidung. Der Docstring sollte sie benennen („ohne Eingabe bleibt das Verdeckverbot `offen`“).

6. **Klasse 3: `tage_in_ansatz_spanne` beweist weniger als Docstring und Befund sagen.**
   `LiegegeldLadezeitBerechnung.lean:203-204`.
   - Der Docstring sagt „ein Tag mit feststehender Verhinderung zählt in keiner der beiden Zahlen“. Bewiesen ist nur `(tageInAnsatz tage).1 ≤ (tageInAnsatz tage).2`. Das ist Prüfpunkt 3d der AGENTS.md („Befunde halten, was bewiesen ist“).
   - Richtig wäre ein Zusatz im Satz (etwa: Die Zahlen ändern sich nicht, wenn ein Tag mit feststehender Verhinderung (`inAnsatz u = .nein`) vorangestellt wird) oder ein gekürzter Docstring. Das Beispiel (`(1, 2)`) deckt die Aussage nur an einer Stelle.
   - Im selben Zug: `UmladungVerdeckLadezeit.lean:362`. Im Zweig `.nein` von `wartepflicht` ist `if ende.toTag < (e.plusTage 3).toTag then e.plusTage 3 else ende` immer der Zweig `then` (`.nein` bedeutet `e + 3 > ende`). Das `else ende` ist nie erreichbar; einfacher wäre `anspruchBisAblauf (e.plusTage 3) tag` (unschädlich, kein falsches Ergebnis).

7. **Klasse 4: `_gdw` ohne Äquivalenz.**
   `FrachtvertragSeetuechtigkeitLadeplatz.lean:317` (`kosten_561_gdw`: nur Implikationen) und `SchifferTodSchiffsverlust.lean:137` (`pflicht_nach_verlust_gdw`: nur Gleichungen, keine Äquivalenz). AGENTS.md: „`…_gdw` nur bei einer Äquivalenz“. Umbenennen (etwa `kosten_561_folgen`, `pflicht_nach_verlust_werte`) und die Verweise in Modultabelle und Befundtexten nachziehen.

8. **Klasse 4: `rfl`-Sätze als Schlüsselsatz in Modultabelle und Befund.**
   AGENTS.md: Sätze, die nur eine Definition entfalten (`rfl`), werden im Docstring so ausgewiesen und stehen nicht in Modultabelle oder Befund. Hier sind es:
   - in der Modultabelle: `sorge_art_unerheblich` (`FrachtvertragSeetuechtigkeitLadeplatz.lean:193`), `verschulden_unerheblich` (`GueterAngabenGefaehrlicheGueter.lean:339`), `wartepflicht_ohne_erklaerung` (`UmladungVerdeckLadezeit.lean:366`);
   - in den Befundtexten der Köpfe: `verbot_566_im_schiff_offen` (`:157`), `ueberliegezeit_beginn_vertraglich` (`:324`), `ueberliegezeit_beginn_ohne_erklaerung` (`:328`), `in_ansatz_sonntag_feiertag_unerheblich` (`LiegegeldLadezeitBerechnung.lean:191`), `in_ansatz_bedungene_ladung_unerheblich` (`:195`), `liegegeld_phase_unerheblich` (`:235`), `fautfracht_reiseart_unerheblich` (`WartezeitRuecktrittFautfracht.lean:219`).
   - Der Bericht sagt „behandelt wie in Paket 11“. Entweder der Docstring kennzeichnet sie („entfaltet die Definition, vom Text verlangte Unerheblichkeit“), und sie verlassen Modultabelle und Befund, oder die Regel wird für diesen Fall geändert (Entscheidung des Hauptagenten).

9. **Klasse 4: Annahmen behaupten Voreinstellungen `offen`, die der Code nicht hat.**
   - `WartezeitRuecktrittFautfracht.lean:66` („Wertungen (Weigerung, Anweisung, Rücktritt, Erfüllung von Forderungen) haben die Voreinstellung ‚offen‘“): keine Definition des Moduls hat einen Vorgabewert.
   - `FautfrachtZusammengesetzteReisen.lean:45`: dasselbe.
   - `UmladungVerdeckLadezeit.lean:71`: nur `ausnahmeKueste` hat `:= .offen`.
   - `LiegegeldLadezeitBerechnung.lean:62`: Voreinstellung nur in `Tagesumstand`, nicht bei Weigerung und abweichender Bestimmung.
   - Richtig wäre „Pflichteingaben“ oder eine genaue Aufzählung der Parameter mit Vorgabewert.

10. **Klasse 4: vier Beispielsätze ohne Docstring.**
    `SchifferTodSchiffsverlust.lean:181` (`tod_verlust_beispiele`), `GueterAngabenGefaehrlicheGueter.lean:309` (`fracht_564a_beispiele`), `:378` (`gefaehrliche_gueter_beispiele`), `:398` (`angaben_beispiele`). Die anderen Module haben dort einen Docstring.

11. **Klasse 4: kleinere Prosa.**
    - `GueterAngabenGefaehrlicheGueter.lean:368` und Spannungen Zeile 62: § 564b Abs 2 Satz 2 beginnt mit „**Auch** in diesem Fall“. Das Modell gibt für den Fall des Absatzes 1 `offen` und sagt, der Text sage nichts zum Ersatz. Das „auch“ deutet an, dass der Ausschluss dort ebenfalls gilt; das gehört in die Spannungen.
    - `WartezeitRuecktrittFautfracht.lean:48` zitiert in ‚…‘ „zwei Dritteln statt der vollen Fracht“; der Wortlaut ist „statt der vollen Fracht nur zwei Dritteile“. In ‚…‘ ist das erlaubt, es sieht aber wie ein Zitat aus.
    - `reviews/2026-12-17-ugb-paket-12.md`: Die Tabelle nennt als Grund für `p563/abs2` „die Vorschriften anderer Gesetze bleiben unberührt“. Im Modul steht richtig: Verpflichtungen des Verfrachters aus dem Frachtvertrag gegenüber anderen Personen als Befrachter und Ablader (`GueterAngabenGefaehrlicheGueter.lean:79`). Der Satz „Namen in Code-Schrift in den Köpfen: nur Namen der Module“ stimmt nicht; die Köpfe nennen viele Namen (siehe `## Werkzeuge`, alle lösen sich auf).

## Werkzeuge

- **`tools/stellen.py … --streng` (sieben Module):** 65/65 Absätze, 91/91 Sätze, 0 Fehler, 0 Warnungen. Die zwei `@nicht-modelliert` stehen in `GueterAngabenGefaehrlicheGueter.lean:79` und `:80`. Beide tragen: `p563/abs2` und `p564b/abs2/satz3` sind Vorbehalte ohne Rechenregel, mit wörtlichem Zitat und Verweis, wo die Pflichten stehen (der Absatz selbst enthält keine Zahl, Frist, Voraussetzung oder Ausnahme). Die Abdeckung je Paragraph (`stellen.py --bericht --paket 12`) zeigt für die §§ 571 bis 585 jeweils alle Stellen genannt, der Rest stimmt mit dem Bericht überein.
- **`tools/hinweise.py` (sieben Module):** 0 Fehler, 0 Hinweise. Wirkungslose Parameter sind mit `_` gekennzeichnet (`_reiseart`, `_g`, `_u`, `_abschnitt`, `_verschulden`, `_wartezeitUeberschritten`); alle sind vom Text verlangte Unerheblichkeit und mit einem Satz abgesichert. Die Befunde 7 und 8 betreffen aber die Benennung.
- **`tools/mutiere.py` (MUTBERICHT `ug12/mutiere.json` ist der Erstlauf, den Endstand der drei geänderten Module hat `ug12b/mutiere.json`):**
  - Zusammen 367 Mutanten, 339 gültig, 321 getötet, **18 überlebt**. Die Zahlen im Bericht stimmen mit beiden JSON-Dateien überein.
  - Die 18 Überlebenden sind vertauschte Operanden von `Wertung.und`, `Wertung.oder` oder `lesartenGleich` und damit gleichwertig: `haftungWegenMangel`, `befolgungGestattet`, `ueberBordWerfenBefugt`, zweimal `haftungOhneKenntnis`, `umladungVerboten`, `verbotNach566`, `liegegeldAnspruch`, `beideLesarten`, `inAnsatz`, `fall577`, zweimal `wartetInUeberliegezeit`, `befugnisAntritt579`, `reiseAlsAngetreten`, `kostenEinUndWiederausladung`, `ruecktrittNachAntritt`, `annahmeBegruendet`. Behandelt.
  - „Definitionen ohne Killer“: keine. „Sätze ohne brechenden Mutanten“ und „Definitionen ohne gültigen Mutanten“ sind im Bericht einzeln aufgeführt und begründet (Einzeiler mit `nurJa`, Beispielsätze decken sie).
  - Eigener gezielter Lauf: `UmladungVerdeckLadezeit` mit `--def wartepflicht erklaerungRechtzeitig ladezeitEnde nachAblaufLadezeit ladezeitLaeuft ueberliegezeitBegonnen ueberliegezeitEnde`, `-j 2`: 41 Mutanten, 36 gültig, 36 getötet, 0 überlebt (`/home/hsy/scratch/mut/ug12-review/umladung.json`). Der Rechenkern der Ladezeit ist also durch die Beispiele und Sätze gebunden.
- **Namen in Code-Schrift (Link-Prüfung der Webseite):** `site/build.py` (`api_links`) löst die Namen in den Köpfen auf. Für alle sieben Köpfe habe ich die Namen in Code-Schrift mit einem Hilfsskript gegen die Deklarationen von `AustrianLawLean` (alle Namensräume, Konstruktoren, Felder) aufgelöst, mit der Regel des Baus (eigenes Modul, dann Importe). Der Skriptlauf ist eine Näherung; den Bau selbst habe ich nicht laufen lassen.
  - Ergebnis: Kein Name von der Form eines Deklarationsnamens fehlt oder ist mehrdeutig. Namen wie `und`, `oder`, `offen`, `none`, `some`, `true` sind keine Namensform (`NAMENSFORM` trifft sie nicht) und erzeugen keinen Fehler.
  - Parameternamen in Code-Schrift (`ausnahmeKueste`, `verschuldenErforderlich`, `wartepflichtBesteht`, `nachLadezeit`, `gegenteilDargetan`, `kostenErspart`, `gelegenheitAnderweitig`) stehen nur in Docstrings der Definitionen, nicht in den Köpfen. Im Bau gehen Docstrings als Codeblöcke ein, wo nicht auflösbare Namen kein Fehler sind (Vorbild in anderen Modulen, etwa `StGB/Wilderei.lean:64`). Sie wären in den Köpfen ein Fehler.
- **Namenskollisionen:** Kein Name der sieben Module kommt in einer anderen Datei von `AustrianLawLean` im Hauptrepo oder im Worktree `austrian-law-lean-agy` als Deklaration vor (Hilfsskript, volle Namen mit Namensraum). Der Branch liegt genau einen Commit vor `main`. Jeder der 35 Paragraphen steht in `stand/UGB-10001702.json` genau einem Modul zugeordnet.
- Alle sieben Module enden mit „Keine Rechtsauskunft. Siehe README.“; `sorry`, `axiom`, `native_decide` kommen nicht vor.

## Satz für Satz

Gelesen am Code, mit Stellenliste aus `tools/saetze.py UGB 571-585 --offline` und dem Wortlaut der Köpfe.

- § 554 Abs 1 und 2 (`heuerAnspruch`, `beerdigungskosten`, `belohnungGeschuldet`, `belohnungBetrag`): in Ordnung (Docstring von `tod_verlust_beispiele` fehlt, Nr 10).
- § 555 Satz 1 bis 3 (`pflichtNachVerlust`, `fortbezugHeuerUndUnterhalt`, `anspruchWahl`): in Ordnung; die Lesart „Verklarung unabhängig von der Erforderlichkeit“ ist offengelegt und gesichert (`verklarung_unabhaengig`). Name `pflicht_nach_verlust_gdw`: Nr 7.
- § 556 (`bezug`), § 557 (`chartepartieVerlangen`), § 558 (`kajueteEinbegriffen`, `verladenInKajueteVerboten`): in Ordnung (Stückgüter und andere Personen `offen`, nicht `nein`).
- § 559 Abs 1 (`seetuechtig`, `sorgePflichtErfuellt`) in Ordnung; Name `sorge_art_unerheblich`: Nr 8. § 559 Abs 2 (`haftungWegenMangel`): in Ordnung (Kleene-`und`; `nein` nur bei fehlendem Mangel, fehlender Ursächlichkeit oder nicht entdeckbarem Mangel).
- § 560 Abs 1 und 2 (`derselbePlatz`, `befolgungGestattet`, `ladeplatz`): in Ordnung; jeder der drei Gründe genügt allein (`ladeplatz_ortsueblich`), Grenzfälle durch die Beispiele gedeckt.
- § 561 (`anderesBestimmt`, `lieferungsKosten`, `einladungsKosten`): in Ordnung; Name `kosten_561_gdw`: Nr 7.
- § 562 (`annahmepflichtAndereGueter`): in Ordnung (hinreichend, nicht notwendig; speziell bezeichnete Güter `nein`).
- § 563 Abs 1 (`verantwortlichFuerRichtigkeit`, `haftungWegenAngaben`): Nr 4. § 563 Abs 2: `@nicht-modelliert`, trägt.
- § 564 Abs 1 bis 3 (`haftungNach564`) und Abs 4 (`verweigerungWegenBeschlagnahmeBerechtigt`), Abs 5 (`ansLandSetzenBefugt`, `ueberBordWerfenBefugt`): in Ordnung (Verschulden in allen drei Fällen des Abs 2; Zustimmung des Schiffers gegenüber dem Verfrachter `offen`).
- § 564a (`haftungOhneKenntnis`, `ansLandSetzenOhneKenntnis`, `ueberBordWerfenOhneKenntnis`, `frachtFuerBehalteneGueter`): in Ordnung; die Lesart zum Verschulden ist Eingabe mit `lesartenGleich`.
- § 564b (`haftungGefaehrlicheGueter`, `befugtBeiGefaehrlichenGuetern`, `befugtNachZustimmung`, `ersatzpflichtVerfrachterUndSchiffer`): in Ordnung; „auch“ in Abs 2 Satz 2: Nr 11. Abs 2 Satz 3 `@nicht-modelliert`, trägt.
- § 564c (`Kenntnis.liegtVor`): in Ordnung.
- § 565 Abs 1 und 2 (`umladungVerboten`, `verantwortlichNach565`): in Ordnung (die zwei Teile der Ausnahme in Satz 2 sind zu einer Wertung zusammengefasst und offengelegt).
- § 566 Abs 1 und 2 (`verbotNach566`): Nr 5.
- § 567 Abs 1 bis 4 (`anzeigepflicht`, `ladezeitBeginn`, `ueberliegezeitVereinbart`, `verguetungFuerLadezeit`, `liegegeldAnspruch`): in Ordnung. § 567 Abs 2 Zeitrechnung (`ladezeitEnde`, `nachAblaufLadezeit`, `ladezeitLaeuft`): Beginntag Nr 2, freie Tage Nr 3.
- § 568 Abs 1 bis 3 (`ladezeitquelle`, `ueberliegezeitTage`): in Ordnung (vierzehn Tage, auch beim bloßen Liegegeld, mit dargetanem Gegenteil `none`).
- § 569 Abs 1 und 2 (`ueberliegezeitBegonnen`): in Ordnung (am maßgeblichen Tag selbst `offen`, davor `nein`, danach nach Ablauf der Ladezeit `ja`; Befund 3 betrifft nur die Verschiebung des Endes).
- § 570 Abs 1 bis 3 (`erklaerungRechtzeitig`, `wartepflicht`): nachgerechnet: rechtzeitig, wenn `Erklärung + 3 ≤ Ende`; verspätet: Ende `max(Ende, Abgabe + 3)`; ohne Erklärung läuft die Zeit nie ab. Das stimmt mit „spätestens drei Tage vor dem Ablaufe“ und „seit dem Tage der Abgabe drei Tage verstrichen“ überein (Beispiele 20./21. 12.). Die Vereinfachung im Zweig `.offen` (kein neues Ergebnis durch die Lesart „verspätet“) habe ich geprüft: Liegt `Abgabe + 3` zwischen dem Ende und dem spätesten verschobenen Ende, so ist jeder dazwischenliegende Tag ein freier Tag und die Verschiebung führt zum selben Tag. Dead branch: Nr 6.
- § 571 (`besondereFormErforderlich`, `befugnisOeffentlicheUrkunde`, `urkundeKosten`), § 572 (`liegegeldBetrag`, `rueckSichtZuNehmen`): in Ordnung.
- § 573 Abs 1 und 2 (`inAnsatz`, `tageInAnsatz`): in Ordnung gegen den Text (nicht in Ansatz bei Verhinderung jeder Art von Ladung oder der Übernahme; Verhinderung nur der bedungenen Ladung und Sonn- und Feiertage ändern nichts); Nr 6 und Nr 8 betreffen Docstring und Kennzeichnung.
- § 574 Satz 1 und 2 (`liegegeldBeiVerhinderung`), § 575 (`anwendungDer573Und574`), § 576 (`laengeresWartenDurchVerhinderung`): in Ordnung (beide Verhinderungen am selben Tag `offen`).
- § 577 Abs 1 und 2 (`fall577`, `benachrichtigungspflicht`, `wartetInUeberliegezeit`, `ladezeitAusUngeteilterFrist`): in Ordnung (Hälfte abgerundet bis aufgerundet).
- § 578 (`antrittspflicht`, `summe`, `anderweitigeSicherheitFordern`), § 579 (`befugnisAntritt579`): in Ordnung; die Verbindung der Wartezeit mit `wartepflicht` ist Aufgabe des Aufrufers (`nicht (wartepflicht …)`) und dokumentiert.
- § 580 Abs 1 und 2 (`ruecktrittVorAntritt`, `reiseAlsAngetreten`, `fautfrachtHaelfte`): Nr 1. Abs 2 (Z 1, Z 2 mit „und“) in Ordnung.
- § 581 Abs 1 und 2 (`kostenEinUndWiederausladung`, `liegegeldTageWiederausladung`, `liegegeldWiederausladung`, `beschleunigungGeboten`, `duldungspflicht`, `anspruchNachWartezeit` = Maximum): in Ordnung.
- § 582 Abs 1 bis 3 (`ruecktrittNachAntritt`, `ersatzBeiWiederausladung`, `pflichtReiseaenderung`): in Ordnung. „Nur gegen“ ist als notwendige Bedingung gelesen und mit `ja` bei allen drei Leistungen als Gewährung des Rücktrittsrechts (vertretbare Lesart, im Docstring so benannt).
- § 583 (`zweiDrittelFall`, `zweiDritteilSpanne`), § 584 Abs 1 und 2 (`abzugsfall`, `annahmeBegruendet`, `abzugBegrenzt`, `fautfracht584`), § 585 (`verfrachterGebunden585`, `anspruchWieBeiRuecktritt`): in Ordnung gegen den Wortlaut; Zahlen (Rundung, Kappung bei `⌊F/2⌋`) richtig; Konkurrenz mit § 580 Abs 1: Nr 1. Die Einteilung `Zusammensetzung` (Rückladung, Anfahrt, andere) schließt „Rückladung und Anfahrt zugleich“ aus; die Aussage von § 583 bleibt für jeden der beiden Fälle richtig.

## Eigene Mutanten

- `WartezeitRuecktrittFautfracht.lean:208` (`fautfrachtHaelfte`): erste Komponente `bedungeneFrachtCent / 2` ersetzt durch `(bedungeneFrachtCent + 1) / 2` (beide Seiten aufgerundet). Ergebnis: getötet, `fautfracht_haelfte_spanne` bricht (`omega`).
- `FautfrachtZusammengesetzteReisen.lean:76-79` (`zweiDrittelFall`): Zweig `.anfahrtAusAnderemHafen` auf `.offen` statt `fruehererRuecktritt`. Ergebnis: getötet, `zwei_drittel_fall_gdw` bricht.

Kopien unter `/home/hsy/scratch/mut/ug12-review/` (`A.lean`, `B.lean`); Originale unverändert.

## Gegenprobe Offenes Recht

Nicht gemacht (kein Zugriff von diesem Lauf, die Aufgabe nennt sie als optional).

## Nicht geprüft

- Der Webseitenbau (`verify/check_links.sh`) und das Gate sind nicht gelaufen; die Auflösung der Namen in Code-Schrift ist eine Näherung mit Hilfsskript (siehe `## Werkzeuge`).
- Rechtsprechungsabfragen („0 Treffer“ je Paragraph) kann ich offline nicht nachprüfen; VwGH und VfGH sind laut Bericht nicht abgefragt.
- § 512 Abs 1 (Kreis der „übrigen Personen“) und §§ 614, 615 UGB habe ich nicht gelesen; das Modell nimmt ihren Inhalt als Eingabe.
- Das Verhältnis von `Datum`-Rechnung (`toTag`, `plusTage`, `Regel.zivilrecht`) selbst ist Bestand und nicht Teil dieses Reviews.
- Nicht ausgeführt: ein Vollauf von `tools/mutiere.py` über alle sieben Module (Endstand aus den JSON-Berichten des Agenten gelesen, der Rechenkern der Ladezeit gezielt neu gelaufen).
