# Zweite Gegenprüfung: ArbVG-Allaussagen (Kündigungsverfahren, Betriebsratsschutz, Betriebsratsgröße)

Gemini nicht verfügbar (Kontingent erschöpft); zwei frische Claude-Prüfer nach `.agents/skills/semantische-pruefung/SKILL.md`, einer für Recht und Text, einer nur für die Lean-Aussagen. Dazu eine blinde Nachrechnung der Fragen aus den Gesetzestexten allein: alle Antworten (Fristende 14./15. 12. 2026, 4. 1. 2027 für Zugang 18., 19., 21. 12., Schutz bis 30. 6. 2027, 12 und 13 Mitglieder bei 900 und 901, Freistellung 2 getrennt gegen 1 gemeinsam bei 151+151 und 302) stimmen mit dem Modell überein.

## Prüfer Recht

Prüfmaßstab: `.agents/skills/semantische-pruefung/SKILL.md`, Aufgabe `task-law.md`. Gelesen: die drei neuen Module und die drei Fragen-Dateien vollständig, dazu die Basismodule
(`ArbVG/Kuendigungsverfahren.lean`, `ArbVG/Betriebsratsschutz.lean`, `ArbVG/Betriebsrat.lean` (§ 50, § 117), `AVG/Fristen.lean`) und die Normtexte in `.ris-cache/`
(§§ 50, 105, 106, 107, 117, 120, 121, 122 ArbVG). Kein Lauf von `lake`, keine Änderung am Repository. Die Beweise wurden nicht gebaut; geprüft wurde, ob jeder Satz die Aussage
von Docstring und Befund trägt, und jede Zahl (Wochentage, Tagesdifferenzen) wurde von Hand nachgerechnet.

## Ergebnis in Kürze

Keine Funde der Klassen 1 und 2. Alle Ungleichungsrichtungen, Grenzen (Fristende inklusive, „vor Ablauf" = bis einschließlich Endtag), Wochentagsrechnungen (7/8/9, 14/15/16, 3/4/5 Tage),
Sprungstellen von § 50 und die Beispielzahlen der Fragen stimmen mit dem Gesetzestext und den Definitionen überein. Rechtssätze (RS0051100, RS0132155, RS0051587, RS0133000, RS0111403,
RS0110651) stehen im Wortlaut der Basismodule; Lesarten und Analogien sind gekennzeichnet. Kernlogik-Regeln eingehalten (keine Bool-Defaults, keine Projektion einer Wertung auf Bool,
Feststehend-schlägt-offen bewiesen, `Monoton` für `voraussetzung121`/`122`).

## Klasse 3 (überzogene oder nicht mitbewiesene Behauptung, Wortlauttreue)

**3.1 RS0133000 wird für die Aussage „Betriebsrat ficht nur auf Verlangen des Arbeitnehmers an" herangezogen.**
- `AustrianLawLean/ArbVG/KuendigungsverfahrenAllaussagen.lean`, `betriebsrat_nur_nach_widerspruch_und_verlangen` (Docstring: „§ 105 Abs 4 ArbVG, RS0133000"); ebenso
  `AustrianLawLean/Fragen/Kuendigungsverfahren.lean`, `frage_betriebsrat_ohne_widerspruch` („nur auf Verlangen des gekündigten Arbeitnehmers (OGH RS0133000)").
- Grund: RS0133000 (Wortlaut im Kopf von `Kuendigungsverfahren`) sagt nur, dass das Anfechtungsrecht auch dann nicht auf den Arbeitnehmer übergeht, wenn der Betriebsrat einem (nicht gestellten)
  Verlangen jedenfalls nicht entsprochen hätte. Dass der Betriebsrat nur auf Verlangen anficht, steht im Gesetzeswortlaut (§ 105 Abs 4 Satz 2: „auf Verlangen des gekündigten Arbeitnehmers"), nicht im Rechtssatz.
  Der Rechtssatz betrifft die Seite des Arbeitnehmers (Folge der Nicht-Stellung des Verlangens). Vorschlag: RS0133000 nur dort nennen, wo es um das Recht des Arbeitnehmers nach Widerspruch geht
  (`arbeitnehmer_nach_widerspruch`), für den Betriebsrat nur den Wortlaut.

## Klasse 4 (kleinere Unschärfen)

**4.1 Falsche Satzangabe in der Frage.** `AustrianLawLean/Fragen/Kuendigungsverfahren.lean`, `frage_betriebsrat_ohne_widerspruch`: „nach § 105 Abs 4 Satz 1 ArbVG nur anfechten, wenn er der Kündigungsabsicht
ausdrücklich widersprochen hat". Satz 1 ist die Pflicht des Betriebsinhabers, den Betriebsrat vom Ausspruch zu verständigen; Widerspruch und Verlangen stehen in Satz 2 (so auch der Dateikopf von
`Kuendigungsverfahren`, „Abs 4 Satz 2").

**4.2 Befund lässt die Bedingung „auf Verlangen" beim Arbeitnehmer weg.** `KuendigungsverfahrenAllaussagen.lean`, Befund „Die Anfechtungsfristen für alle Zugangstage": „nach Widerspruch kommt die Frist des
Arbeitnehmers mindestens 14 Tage nach der des Betriebsrats (`arbeitnehmer_nach_widerspruch`)". Der Satz setzt `verlangtVonBetriebsrat = true` voraus; ohne Verlangen liefert `anfechtungsfrist` für den
Arbeitnehmer nach Widerspruch `keinAnfechtungsrecht`. Die Hypothese steht im Satz selbst und im Docstring, nicht im Befund (der Satz davor nennt das Verlangen nur für den Betriebsrat).

**4.3 Docstring des Beispiels behauptet mehr, als das Beispiel zeigt.** `AustrianLawLean/ArbVG/BetriebsratAllaussagen.lean`, `example` nach `freistellung_mono`: „von 701 auf 3000 bleibt es bei zwei, bei 3001 sind es drei".
Der Beispielsatz beweist nur `freistellungMindestens 701 ≤ freistellungMindestens 3001`. Die Werte 2 und 3 sind richtig (`n ≤ 3000` gibt 2, 3001 gibt 3), stehen aber nicht im Satz; entweder die Zahlen mitbeweisen (`decide`) oder den Docstring kürzen.

**4.4 „nie scharf" nicht bewiesen.** `BetriebsratAllaussagen.lean`, `freistellung_le_mitgliederzahl_beispiele`: „Ab fünf Arbeitnehmern ist die Schranke nie scharf". Die Aussage stimmt (nachgerechnet für 151 bis 700, 701 bis 1000, 1001 bis 3000 und darüber), ist aber weder Satz noch durch die drei Beispielwerte
belegt; der Satz `freistellung_le_mitgliederzahl` beweist nur `≤`. Als Satz `5 ≤ n → freistellungMindestens n < mitgliederzahl n` nachziehbar oder als nicht bewiesen kennzeichnen.

**4.5 `schutz_laufend` übergeht die dauernde Einstellung.** `AustrianLawLean/ArbVG/BetriebsratsschutzAllaussagen.lean`, `schutz_laufend`: „Solange die Mitgliedschaft besteht, ist jeder Tag ab der Annahme der Wahl geschützt (kein Ende)". Im Modell gilt das auch bei
`betriebDauerndEingestellt = true`, weil `brMandatsschutz` bei `erloschenAm = none` immer `laufend` liefert; § 120 Abs 3 lässt den Schutz bei dauernder Einstellung „mit Ablauf der Tätigkeitsdauer" enden. Der Satz folgt der Definition der
Basisdatei (dort nicht neu), sollte aber den Vorbehalt im Docstring nennen (Modellgrenze: Einstellung nur bei erloschener Mitgliedschaft berücksichtigt).

**4.6 RS0051100 für „keine Errichtungspflicht".** `KuendigungsverfahrenAllaussagen.lean`, `ohne_betriebsrat_kein_vorverfahren`: „Besteht kein Betriebsrat (mit oder ohne Errichtungspflicht) ... (RS0051100)". Der Rechtssatz spricht von Fällen, in denen ein Betriebsrat nicht besteht, und
nennt § 107 (also die Errichtungspflicht); die Anwendung auf Betriebe unter fünf Arbeitnehmern (`keineErrichtungspflicht`) ist eine Erweiterung (dort kann kein Betriebsrat bestehen, das Ergebnis ist unstreitig, aber nicht vom Rechtssatz gedeckt). Als Anwendung kennzeichnen.

## Hinweise (nicht gezählt)

- Modulkopf `BetriebsratsschutzAllaussagen`, „Nicht bewiesen": Exaktheit von `voraussetzung121` (read-once, laut Kopf `einmalig_exakt` anwendbar) ist offen gelassen und ehrlich ausgewiesen. AGENTS.md 3.2 verlangt `Exakt` „wo der Offen-Ausgang exakt ist"; das wäre ein Folgepaket.
- Kopf von `KuendigungsverfahrenAllaussagen`, „Nicht modelliert": Tippfehler „Fuel" (gemeint Suchtiefe).
- `anfechtung_zugang_mono` nutzt `BAO.Fristen.verschiebe_mono` für eine AVG-Rechnung (Import BAO); sachlich richtig, die Abhängigkeit AVG-Rechnung auf BAO-Modul ist unschön (der Lemma-Ort wäre `AVG.Fristen`).
- Geprüft und in Ordnung: `mitgliederzahl_sprung_gdw` (Sprungstellen 5, 10, 20, 51, 101 bis 901, 1001, 1401 ...), 89 und 92 Tage sind scharf erreichbar (31. 1. gibt 30. 4. in 89 Tagen, 31. 5. gibt 31. 8. in 92 Tagen), `dritterArbeitstag_montagBisFreitag`
  (Montag, Dienstag, Sonntag 3; Samstag 4; Mittwoch bis Freitag 5), Beispiele 18./19./21. 12. 2026 mit Fristende 4. 1. 2027, alle wörtlichen Zitate (§ 50, § 105, § 106, § 107, § 117, § 120, § 122).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 6

## Prüfer Lean-Aussagen

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Zuschnitt laut `task-lean.md`: die drei neuen Module
`ArbVG/KuendigungsverfahrenAllaussagen.lean`, `ArbVG/BetriebsratsschutzAllaussagen.lean`, `ArbVG/BetriebsratAllaussagen.lean` und die
drei Fragen-Dateien (`Fragen/Betriebsrat.lean`, `Fragen/Betriebsratsschutz.lean`, `Fragen/Kuendigungsverfahren.lean`), gelesen gegen die Definitionen in
`ArbVG/Kuendigungsverfahren.lean`, `Betriebsratsschutz.lean`, `Betriebsrat.lean`, `AVG/Fristen.lean`. Kein Build, kein Netz; die Beweise
selbst (Kompilierbarkeit) sind nicht Gegenstand, das Gate prüft sie. Zahlen und Wochentage wurden von Hand nachgerechnet, die Subadditivität
von `mitgliederzahl` mit einem kurzen Python-Skript (Wertebereich bis 2500).

Ergebnis in Kürze: Keine verdrehte Ungleichung und keine leere oder unerfüllbare Voraussetzung gefunden. Alle Richtungstests bestanden
(Schranken 89/92+14, 7/21, 14/28, Sprungstellen von `mitgliederzahl`, Reihenfolge der Ketten nach dem Wochentag: `drei_schritte` und `sw` stimmen
mit Samstag = `wtNr` 5). Ein sachlicher Widerspruch zwischen Prosa und Modell (Klasse 2), ein überzogener Satz (Klasse 3), sechs kleinere Punkte.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine.

Geprüft, ohne Beanstandung: `schutzende_untergrenze` (`e + 89 ≤ Ende`), `schutzende_obergrenze` (`Ende ≤ e + 92 + 14`), `schutz_mindestens_89_tage`,
`kein_schutz_nach_obergrenze` (Richtung und Randwerte `≤` gegen `<` stimmen mit `brSchutzAm` = `Datum.le tag e`), `wochenfrist_grenzen`,
`zweiWochenEnde_grenzen`, `kuendigung_bis_sieben_tage` (`tag ≤ v + 7`, Kündigung am Fristende noch unwirksam, wie `lt` im Modell),
`kuendigung_nach_einundzwanzig_tagen` (`v + 21 < tag`), `kuendigung_ohne_feiertage_scharf`, `anfechtung_zugang_mono` (`e ≤ e'`, nicht streng, Beispiel
18./19./21. 12. 2026 mit demselben Ende 4. 1. 2027 nachgerechnet), `arbeitnehmer_nach_widerspruch`, `dritterArbeitstag_montagBisFreitag`
(3 für Montag, Dienstag, Sonntag; 4 für Samstag; 5 für Mittwoch bis Freitag, nachgerechnet) und `mitgliederzahl_sprung_gdw` (Sprungstellen 5, 10, 20, 51,
101, 201, …, 901, 1001, 1401, … gegen die Definition).

## Klasse 2: direkte sachliche Widersprüche

**F2-1. `ArbVG/BetriebsratAllaussagen.lean`, Kopf (`## Befunde`, letzter Punkt) und `mitgliederzahl_gruppen_unvergleichbar`, erstes Konjunkt (Zeugen 4 und 4).**
Der Befund sagt: „zwei Gruppen zu je 4 haben keinen Betriebsrat, 8 zusammen einen (ob so kleine Gruppen eigene Betriebsräte wählen, regeln §§ 40, 41 Abs 3, hier nicht
modelliert)“. Das Modell regelt genau das: `Betriebsrat.brOrganisation` und der Satz `organisation_nur_eine_gruppe` (Betriebsrat.lean) ergeben für 4 + 4 einen
**gemeinsamen** Betriebsrat (acht Beschäftigte, ein Mitglied), und § 40 Abs 2 verlangt für getrennte Betriebsräte, dass jede Gruppe für sich die Schwelle fünf erreicht.
Die Aussage „nicht modelliert“ ist also falsch, und der Zeuge (4, 4) ist keine Konfiguration, in der die Gruppen einzeln gezählt werden.
Vorschlag: den Satz im Befund streichen oder auf das Modell verweisen (4 + 4 gibt einen gemeinsamen Betriebsrat mit einem Mitglied, kein Gegenbeispiel zur Vergleichbarkeit).

## Klasse 3: überzogene Behauptung, nicht mitbewiesene Teile

**F3-1. `ArbVG/BetriebsratAllaussagen.lean`, `mitgliederzahl_gruppen_unvergleichbar` (Docstring „können kleiner oder größer sein“; Befund „Ebenso bei der Mitgliederzahl“).**
Das erste Konjunkt `∃ a b, mitgliederzahl a + mitgliederzahl b < mitgliederzahl (a + b)` hat nur den unzulässigen Zeugen (4, 4) (siehe F2-1). Für Gruppen, die je für sich die
Schwelle fünf erreichen (die einzige Lage, in der § 40 Abs 2 getrennte Betriebsräte kennt), gilt nach einer Prüfung aller Paare 5 ≤ a, b < 2500:
`mitgliederzahl (a + b) ≤ mitgliederzahl a + mitgliederzahl b` (keine Ausnahme). Die „Unvergleichbarkeit“ der Mitgliederzahl ist damit für zulässige Eingaben eine
Richtung, nicht zwei; anders als bei der Freistellung, wo beide Zeugen (100 + 100, 151 + 151) zulässig sind. Der Satz beweist, was er sagt, der Befund verkauft ihn aber
als Parallele zu `freistellung_getrennt_unvergleichbar`. Vorschlag: Hypothesen `5 ≤ a`, `5 ≤ b` ergänzen und nur die zweite Richtung behaupten (oder die Aussage als
Satz „Aufteilen auf Gruppen kann die Mitgliederzahl nur senken“ für `5 ≤ a, b` beweisen; das wäre der aussagekräftigere Allsatz).

## Klasse 4: kleinere Unschärfen

**F4-1. Definitionsentfaltungen ohne Kennzeichnung „Ausgewiesen“, teils als Befund geführt.** In `BetriebsratsschutzAllaussagen`: `kuendigung_unwirksam_gdw`,
`entlassung_nachtraeglich_gdw`, `schutz_laufend`, `schutz_bei_einstellung`, `voraussetzung121_erfuellt_gdw`, `voraussetzung121_nichtErfuellt_gdw`, `voraussetzung122_erfuellt_gdw`
(nur Umformung der Kleene-Definition in eine Aussage über die Eingaben; `schutz_intervall` folgt aus `brSchutzAm = le ∧ le`). In `KuendigungsverfahrenAllaussagen`:
`stellungnahme_genuegt` (`true || …`), `ohne_verstaendigung_unwirksam` (`rfl`), `ohne_betriebsrat_kein_vorverfahren` (`rfl`), `kuendigung_am_gdw`, `kuendigung_unwirksam_gdw`.
Nur `schutzende_nach_erloeschen` trägt „Ausgewiesen (Auswertung der Definition)“; die übrigen stehen in `## Befunde` bzw. in der Satzliste des Kopfes ohne diesen Hinweis, obwohl
AGENTS.md (Rechtsprechung vs. Gesetzessatz, „Ausgewiesen (Definition, kein Befund)“) das verlangt. Bei den Sätzen mit echter Allquantifizierung über Daten (Fristgrenzen, Monotonie) stimmt der Befundcharakter.
Der Name `voraussetzung121_erfuellt_gdw` in „taxativ nach RS0110651“ suggeriert mehr als die Umformung der Definition belegt (die Taxativität steckt in der Definition selbst).

**F4-2. Doppelte Hilfssätze.** `verschiebe_hoechstens` steht schon in `BBG/Verfahren.lean` (Zeile 272) und neu gleich zweimal (`BetriebsratsschutzAllaussagen`, `KuendigungsverfahrenAllaussagen`);
`le_iff_toTag` gibt es in `MSchG/SchutzfristenAllgemein.lean`, `Grundlagen/Pflichtschablone.lean` und neu zweimal; `lt_iff_toTag` ebenso. Kein Namenskonflikt (eigene Namensräume), aber
Wartungslast; besser einmal in `AVG.Fristen` bzw. `Grundlagen.Datum` beweisen.

**F4-3. `Fragen/Kuendigungsverfahren.lean`, `frage_klage_nach_jahreswechsel`.** Die Antwort verweist auf „das Beispiel dort und der Satz unten“, wo es keinen weiteren Satz gibt (der Satz selbst
beweist die drei gleichen Fristenden). Ebenso hat `frage_betriebsrat_ohne_widerspruch` im Satz eine Zeile für `.zustimmung`, die die Frage („weder zugestimmt noch widersprochen“) nicht stellt (harmlos, aber Frage und Satz decken sich nicht).

**F4-4. `ArbVG/BetriebsratAllaussagen.lean`, Docstrings der Beispiele.** „Zu `freistellung_mono`: von 701 auf 3000 bleibt es bei zwei, bei 3001 sind es drei“: das `example` beweist nur
`freistellungMindestens 701 ≤ freistellungMindestens 3001`. Ebenso behauptet `freistellung_le_mitgliederzahl_beispiele` im Docstring „Ab fünf Arbeitnehmern ist die Schranke nie scharf“; das ist
zutreffend (nachgerechnet), aber nicht Teil des Satzes (nur drei Werte). Entweder die Aussage als Satz (`5 ≤ n → freistellungMindestens n < mitgliederzahl n`) beweisen oder den Satz streichen.

**F4-5. `BetriebsratsschutzAllaussagen`, Nicht-Leerheit.** Für `klausel_schliesst_z3_aus_auch_bei_offenem_rest` gibt es keinen Beispielsatz mit tatsächlich offenem Rest (`beharrlich := offen`,
`unzumutbarDisziplin := offen`); `mandatsklausel_schliesst_aus` im Altmodul prüft nur `ja`/`offen` für die Klausel. Ebenso fehlen Anwendungsbeispiele für `schutz_mindestens_89_tage`,
`kein_schutz_nach_obergrenze` und `voraussetzung122_kein_grund` (die Hypothesen sind erfüllbar, aber kein Beispiel wendet den Satz an). Das einzige `example` (Zeilen 221 ff.) wertet `brSchutzAm` direkt aus.

**F4-6. `Befunde`, `KuendigungsverfahrenAllaussagen`, Punkt „Das Vorverfahren (§ 105 Abs 2 Satz 2) für alle Tage“.** Der Klammerzusatz „bei zweifelhafter Verständigung bleibt der Ausgang offen“
steht unter den Allaussagen, wird aber in diesem Modul von keinem Satz getragen (nur an einem Datum in `kuendigungAusgesprochen_grenzen` des Altmoduls). Entweder als Verweis kennzeichnen oder den Satz
`kuendigungAusgesprochen k .betriebsratBesteht .zweifelhaft st tag = .offen` ergänzen (`rfl`).

## Geprüft ohne Beanstandung (Auswahl)

* Zahlen im Text gegen Sätze: 89/92/14, 7/21, 14/28, Beispiele zum 5. bis 7. 12. 2026 (Samstag, Sonntag, Montag), 18. bis 22. 12. 2026, 2. 3. bis 24. 3. 2026, Betriebsratsgröße 4/5/12/13/14/15, Freistellung 151/701/3001. Alle stimmen.
* Ehrliche Grenzen: die Modellgrenze `maxVerschiebung = 14` ist an allen Stellen (Kopf, Docstrings, Befund) als Modellgrenze und nicht als Gesetzesinhalt gekennzeichnet; die Grenze der Eingabe
  (Kündigung vor Verständigung) ist im Docstring und im Gegenbeispiel (`example` zum 1. 3. 2026) offen genannt; Exaktheit der Offen-Ausgänge ist ausdrücklich „nicht bewiesen“.
* Quantoren: `anfechtung_zugang_mono` und `anfechtung_zwei_wochen` benennen ihre Einschränkung auf `keineStellungnahme` bzw. `Widerspruch` ausdrücklich in Docstring und Befund; `betriebsrat_nur_nach_widerspruch_und_verlangen` ist
  einseitig (nur „nur wenn“), und so ist es auch beschrieben; die Gegenrichtung steht im Altmodul `anfechtungsfrist_nach_widerspruch`.
* Fragen: Antworten stimmen mit den bewiesenen Aussagen überein (Wochentage 30. 6. 2027 Mittwoch, 14. 12. 2026 Montag, 4. 1. 2027 Montag nachgerechnet).

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 6

## Erledigung

* Klasse 2 (`mitgliederzahl_gruppen_unvergleichbar`, Zeuge 4 + 4 widerspricht `organisation_nur_eine_gruppe`): bestätigt. Der Satz heißt jetzt `mitgliederzahl_gruppen_getrennt_mehr`, verlangt je Gruppe mindestens fünf Arbeitnehmer und behauptet nur die Richtung 100 + 100 (8 gegen 5); Kopf und Befund angepasst.
* Klasse 3 (RS0133000 für „nur auf Verlangen“): Wortlaut von § 105 Abs 4 Satz 2 als Quelle genannt, der Rechtssatz nur für die Seite des Arbeitnehmers; ebenso in der Frage.
* Klasse 4: Satz 2 statt Satz 1 in der Frage; „auf Verlangen“ im Befund ergänzt; Docstrings der Beispiele zu `freistellung_mono` und `freistellung_le_mitgliederzahl` auf das Bewiesene gekürzt; Modellgrenze bei `schutz_laufend` genannt; RS0051100 als nicht gedeckte Anwendung gekennzeichnet; der Verweis auf einen nicht vorhandenen „Satz unten“ entfernt.
* Nachgezogen bei der Schlussprüfung (Klasse 4, F4-1): Sätze, die nur eine Definition entfalten, sind im Docstring als *ausgewiesen* gekennzeichnet; der Eintrag in `site/befunde.md` zum Betriebsratsschutz nennt die Schutzdauer als Befund und die nachträgliche Zustimmung als Wiedergabe des Wortlauts.
* Offen gelassen (Klasse 4): Hilfssätze zu Datumsordnung und `verschiebe` doppelt zu anderen Modulen; fehlende Beispiele mit offenem Rest; Exaktheit von `voraussetzung121` (im Kopf als nicht bewiesen ausgewiesen).
