# Endprüfung: Eltern-Kind-Pass (EKPG, EKPUV) und Kleingartengesetz (KlGG)

Datum: 17. 12. 2026. Gegenstand: `AustrianLawLean/KlGG/Begriff.lean`, `AustrianLawLean/KlGG/Kuendigung.lean`,
`AustrianLawLean/KlGG/Pachtzins.lean`, `AustrianLawLean/Fragen/Kleingartengesetz.lean`, `AustrianLawLean/EKPG/Untersuchungsprogramm.lean`,
`AustrianLawLean/EKPG/Datenhaltung.lean`, `AustrianLawLean/Faelle/ElternKindPass.lean`, `AustrianLawLean/Fragen/ElternKindPass.lean`.
Zwei Teile: (A) die Endprüfung durch einen Claude-Agenten (Opus), der die Funde gleich behoben hat; (B) danach eine unabhängige
Gegenprüfung der KlGG-Module durch einen frischen Claude-Agenten nach `.agents/skills/semantische-pruefung/SKILL.md`
(**Gemini nicht verfügbar**: Kontingent erschöpft), mit Erledigung.

## A. Endprüfung

### Klasse 1

* **A1 `KlGG.Kuendigung.eintrittsErklaerungRechtzeitig`, `eintritt_grenzen`, `Fragen.Kleingartengesetz.frage_tod_unterpaechter`:** Die
  Frist des § 15 Abs 1 („binnen zwei Monaten“) endete ohne Verschiebung. Beide Beispiele lagen an Wochenenden: Das rechnerische Ende
  28. 2. 2027 ist ein Sonntag (rückt nach § 903 Satz 3 ABGB und Art 5 EuFrÜb auf Montag, 1. 3.), das Ende 15. 5. 2027 ein Samstag (rückt
  über Sonntag und Pfingstmontag, 17. 5., auf Dienstag, 18. 5.). Die Frage antwortete „Nein“ für eine Erklärung am 1. 3. 2027.
  **Behoben:** Fristende über `Grundlagen.Fristende` (Regel als Parameter, Beispiele mit `Regel.zivilrecht`), Ergebnis als `Wertung`;
  die Frage antwortet „Ja“.
* **A2 `KlGG.Kuendigung.verhaltenVerfristet`, `verfristung_grenze`:** Verhalten am 10. 1. 2027, das halbe Jahr endet am Samstag,
  10. 7. 2027; das Modell nannte den 11. 7. „verfristet“. **Behoben** wie A1 (Ende Montag, 12. 7.).
* **A3 `KlGG.Kuendigung.Bewerber.rang`:** `ris.py judikatur "KlGG §15"` liefert sieben Rechtssätze, das Modul kannte keinen. RS0126069
  (OGH 1 Ob 87/10s): »Der Begriff „Kinder der Verstorbenen“ erfasst auch Enkelkinder. Auch innerhalb der ersten Gruppe der potentiell
  Eintrittsberechtigten gehen Personen (Ehegatte, Kinder), die den Kleingarten in den letzten fünf Jahren maßgeblich bewirtschaftet haben,
  den übrigen vor.« Das Modell hatte als Lesart das Gegenteil (Ehegatte und Kinder ohne Rücksicht auf die Bewirtschaftung vorn) und
  Enkelkinder nicht als Kinder. **Behoben:** `Beziehung.enkel`, Rang aus Gruppe und Bewirtschaftung, `in_betracht_beispiele`; RS0112512,
  RS0063787 und RS0130822 im Kopf.

### Klasse 2

* **A4** Fristen „von Hand“ (AGENTS 3.2): Rückstand nach § 6 Abs 2 lit d und § 12 Abs 2 lit a, Rückforderung nach § 5 Abs 4 und § 11
  Abs 5 und 6, Abrechnung nach § 11a Abs 1. **Behoben:** dieselben Bausteine, Grenzfälle an freien Tagen (`rueckstand_samstag`,
  Pfingstmontag 5. 6. 2028 in `rueckforderung_grenzen`, Samstag 30. 6. 2029 in `abrechnung_grenzen`).

### Klasse 3

* **A5** Namen sagten mehr als die Sätze: `eintrittMoeglich` („nur … wenn“ ist nur notwendig) → `eintrittNachAbs3NichtGesperrt`;
  `weitererKleingartenGestattet` → `weitererNachAbs1NichtGesperrt`; `entschaedigung_nicht_bei_verschulden` → `zugUmZug_nur_bei_a_b_c_f`.
* **A6** § 11a Abs 3 (Vorausschau): fest verdrahtete Lesart ohne Satz zum Unterschied. **Behoben:** `vorausschauRechtzeitigW`,
  `vorausschau_lesarten`.
* **A7** EKPG § 3 Abs 5: „die Untersuchungskosten“ im zweiten Halbsatz als Lesart ausgewiesen; § 2 Abs 3 Z 1 ist Allgemeinmedizin.
  `Fragen.ElternKindPass.frage_nicht_versichert` antwortete „Nein“ auf „Zahle ich etwas?“, obwohl das Modell das nicht sagt:
  zurückgenommen.
* **A8** `Faelle/ElternKindPass.lean` nannte erfundene Personen; jetzt Rollen.

## B. Gegenprüfung der KlGG-Module (Claude, Gemini nicht verfügbar)

Geprüft gegen den Text des KlGG (Gesamtfassung und Einzeldokumente), die Rechtssätze und `Grundlagen/Fristende.lean`, auf dem Stand
nach Teil A. Bestätigt: Wochentage und Feiertage aller Beispieldaten; Beginn, Länge, Ende und Verschiebung der Vorwärtsfristen;
„länger als“ und „mehr als“ als Stichtag nach dem Fristende; keine Verschiebung der rückgerechneten Kündigungsfristen nach Art 5;
`weitergabe_nie_ueber_gesamtkosten`; `Bewerber.rang` und `inBetracht` entsprechen § 15 Abs 1 mit RS0126069; Normzitate in „…“ und
Rechtssatzzitate in »…« stehen in den Quellen.

### Klasse 1

Keine.

### Klasse 2

* **B2.1 RS0075141:** Die zweite Entscheidung der Kette, OGH 8 Ob 240/01d, ist im RIS als ‚Gegenteilig‘ vermerkt (Beisatz T1: keine
  Analogie zum MRG). `KlGG/Begriff.lean`, `KlGG/Kuendigung.lean` und `frage_fuenf_jahre` führten sie als „u. a.“ und zitierten gerade den
  Satz zur MRG-Analogie als geltende Rechtsprechung.

### Klasse 3

* B3.1 Rückgerechnete Kündigungsfristen: „nicht verschoben“ fest entschieden, obwohl RS0116194 für sie die §§ 902 bis 904 ABGB nennt
  (Beispiel: Termin 31. 3. 2029, letzter Zugangstag Sonntag, 31. 12. 2028, dann Neujahr); ebenso `bekanntmachungRechtzeitig`.
* B3.2 Wahlkinder als Kinder fest eingebaut, ohne Satz zum Unterschied, und zugleich unter „Nicht modelliert“.
* B3.3 Fristbeginn ab der Mahnung fest eingebaut; die Lesart „ab Fälligkeit“ ist nicht rechenbar.
* B3.4 § 11a: Der 30. Juni rückt, der 31. Dezember nicht; `vorausschauRechtzeitigW` sagt „nein“ für einen Beginn am 2. 1. 2029, obwohl
  ein Ende am 31. 12. 2028 (Sonntag) unter Art 5 auf den 2. 1. rückte.
* B3.5 Befund zur Abrechnung nennt seine Annahmen nicht (Art 5 statt § 903 Satz 3).
* B3.6 `…KuendigungZulaessig` heißen „zulässig“, prüfen aber nur Termin und Frist.
* B3.7 `…InVerzug`: `ja` heißt „Rückstand länger als die Frist“, nicht „im Verzug“.
* B3.8 `endetVonSelbst`: „nur, wenn die Parteien das ausdrücklich so wollen“ steht in keinem Rechtssatz.
* B3.9 Kein Abschnitt `## Spannungen`, obwohl RS0126069 (Ergänzung), RS0063787 gegen RS0130822 und RS0075141 gegen 8 Ob 240/01d belegt sind.

### Klasse 4

* B4.1 „…“ für Suchbegriffe, eigene Wörter und Abschnittstitel. B4.2 RS0119536: gerade statt typografische Anführungszeichen im Zitat.
  B4.3 RS0102762 betrifft Ablösen vom späteren an den früheren Unterpächter, nicht § 11 Abs 5 Satz 1. B4.4 `bekanntmachungRechtzeitig`:
  „mindestens 14 Tage zwischen“ ungenau. B4.5 `⟨.mitwirkender, false⟩` eingebbar; Maßstab „maßgeblich“ für alle Gruppen. B4.6 Bezug von
  „unter diesen“ ist Lesart. B4.7 `frage_tod_unterpaechter`: Auflösung nur, wenn niemand rechtzeitig erklärt; Vorrang nur ohne Einigung.
  B4.8 `frage_rueckstand`: frühester Termin und gerichtliche Form fehlen. B4.9 `frage_flaechenanteil`: „Gesamtfläche“ mehrdeutig. B4.10
  Sätze, die nur Definitionen entfalten, nicht ausgewiesen. B4.11 `weiterer_beispiele`: „gestattet“. B4.12 `Pachtdauer.bestimmt` in
  Monaten. B4.13 Anerkennungsfrist des § 15 Abs 1 Satz 2 wäre mit beiden Beginnen rechenbar. B4.14 `vorausschauRechtzeitig` prüft nur den Beginn.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 9, Klasse 4: 14

## Erledigung

| Fund | Erledigung |
|---|---|
| B2.1 | Im RIS bestätigt (Rechtssatz RS0075141, Entscheidungstexte: 8 Ob 240/01d „Gegenteilig“, Beisatz T1). Spannung (Art: Gerichte) in `KlGG/Begriff.lean`; RS0075141 nur noch nach 7 Ob 562/95; die MRG-Analogie in `KlGG/Kuendigung.lean` als abgelehnt und nicht modelliert gekennzeichnet; `frage_fuenf_jahre` nennt die gegenteilige Entscheidung. Volltext nicht gelesen, das steht dort. |
| B3.1 | `fristGewahrtW` und `unterpachtTerminW` rechnen beide Lesarten (ohne Verschiebung und nach § 903 Satz 3 ABGB) und geben dazwischen `offen`; `unterpacht_feiertag_lesarten` zeigt das Beispiel des Reviews (1. und 2. 1. 2029 `offen`, 3. 1. `nein`). Die Befunde „in jedem Jahr“ nennen ihre Lesart. `bekanntmachungRechtzeitig`: Lesart genauer beschrieben (B4.4), keine Verschiebung bleibt Lesart (rückgerechnet, Art 5 gilt nicht). |
| B3.2 | `Bewerber.ersteGruppeMit`, `Bewerber.rangMit`, `inBetrachtMit` mit dem Parameter `wahlkindAlsKind`; `wahlkind_lesarten` zeigt den Unterschied; der Kopf führt es als Lesart, nicht mehr unter „Nicht modelliert“. |
| B3.3 | Nicht geändert: Der Wortlaut („trotz einer nach Eintritt der Fälligkeit … erfolgten Mahnung … länger als einen Monat im Rückstande bleibt“) knüpft die Dauer an die Mahnung; die Lesart steht im Docstring, Fälligkeit ist keine Eingabe. |
| B3.4 | `vorausschauRechtzeitigW` gibt `offen` auch für einen Beginn nach dem 31. Dezember bis zu dem Tag, auf den ein Ende am 31. Dezember nach der gewählten Regel rückt; Beispiel 2028/2029 in `vorausschau_lesarten`. |
| B3.5 | Befund nennt beide Annahmen; `abrechnung_grenzen` zeigt den Ausgang mit `Regel.abgb903`. |
| B3.6 | Umbenannt: `unterpachtTerminGewahrt`, `generalpachtTerminGewahrt`; Docstrings sagen, dass Grund und Form nicht geprüft werden. |
| B3.7 | Umbenannt: `unterpaechterRueckstandUeberFrist`, `generalpaechterRueckstandUeberFrist`; Docstrings ohne „Verzug“. |
| B3.8 | Als Annahme des Modells gekennzeichnet, RS0130823 wörtlich daneben. |
| B3.9 | `## Spannungen` in `KlGG/Kuendigung.lean` (RS0126069; RS0063787 und RS0130822 zur Form) und `KlGG/Begriff.lean` (RS0075141); `KlGG` und `EKPG` in `THEMA_GESETZ` (`site/build.py`). |
| B4.1 | Suchbegriffe, eigene Wörter und Abschnittstitel stehen in ‚…‘. |
| B4.2 | Nicht geändert: `tools/hinweise.py` vergleicht das Zitat mit dem gespeicherten Rechtssatz und meldet keinen Fehler. |
| B4.3 | Wortlaut des Rechtssatzes übernommen, Abgrenzung zu § 11 Abs 5 Satz 1 genannt. |
| B4.4 | Docstring beschreibt die Zählung und nennt die strengere Lesart. |
| B4.5 | Nicht geändert: Wer eintrittsberechtigt ist, nimmt der Aufrufer auf (Docstring von `Bewerber`); der Maßstab „maßgeblich“ stammt aus RS0126069 für die erste Gruppe, für die übrigen ist es die Eingabe des Aufrufers. |
| B4.6 | In der Spannung zu RS0126069 als Lesart genannt (gestützt auf das ‚Auch‘ des Rechtssatzes). |
| B4.7, B4.8, B4.9 | Fragen ergänzt (Erklärung anderer, Einigung; Termin 30. 11. 2027 mit `terminNachFrist` und gerichtliche Form; Fläche der Unterpachtgärten). |
| B4.10 | Als *ausgewiesen* gekennzeichnet; die Modultabelle von `KlGG/Begriff.lean` nennt andere Sätze. |
| B4.11 | Docstring: „sperrt § 3 Abs 1 nicht“. |
| B4.12 | Nicht geändert: § 2 spricht von „zehn Jahren“; Verträge, die um Tage kürzer sind, sind ein Randfall, offen für ein späteres Paket. |
| B4.13 | Nicht geändert: steht unter „Nicht modelliert“; offen für ein späteres Paket. |
| B4.14 | Docstring: geprüft wird der Beginn, die Dauer prüft `auflageDauerGenuegt`. |
