# Semantische Prüfung: Alternative-Streitbeilegung-Gesetz (AStG)

Geprüfte Dateien:
* `AustrianLawLean/AStG/Anwendungsbereich.lean` (§§ 1, 4 AStG)
* `AustrianLawLean/AStG/Verfahren.lean` (§§ 6, 8, 12, 14, 18 AStG; § 902 ABGB)
* `AustrianLawLean/AStG/Informationspflicht.lean` (§§ 19, 29 AStG)
* `AustrianLawLean/Fragen/Streitbeilegung.lean`
* `AustrianLawLean/AStG/Beispielfall.lean`

## Gesamtbild zu den Schwerpunkten

* **Zahlen, Grenzen und beidseitige Absicherung:** Alle gesetzlichen Zahlen und inklusiven/exklusiven Grenzen stimmen mit den RIS-Texten überein und sind beidseitig durch Beispiele abgesichert: 90 Tage inkl. letztem Tag (§ 14 Abs 1, `ergebnislage_beispiele`), 21 Tage / drei Wochen inkl. letztem Tag (§ 6 Abs 7, `verstaendigung_grenze`), mindestens zwölf Monate inkl. zwölftem Monat und inkl. letztem Tag der Frist (§ 6 Abs 6 Z 4, `einreichfrist_beispiele`), Löschzeitraum von drei Monaten nach Ablauf von drei Jahren an beiden Übergängen (§ 8 Abs 2, `loeschlage_beispiele`, inkl. Schaltjahr-Klemmregel `loeschlage_klemmregel`), Höchststrafe bis zu 750 Euro = 75.000 Cent inkl. Grenze (§ 29, `geldstrafe_grenze`).
* **Lesarten:** Alle vier zentralen Lesarten (Fristrechnung nach § 902 ABGB ohne Wochenend-/Feiertagsverschiebung, alle Merkmale des § 1 Abs 1 als kumulative Voraussetzungen, § 19 Abs 3 unabhängig von der Einbindung nach Abs 1, Auffangstelle nach § 4 Abs 2 exklusiv für Fälle außerhalb der Z 1 bis 7) sind juristisch vertretbar und in den Dateiköpfen sowie Docstrings transparent als Lesart bzw. Annahme gekennzeichnet.
* **Ergebnistypen:** Die Ergebnistypen (`Ergebnis`, `Ergebnislage`, `Loeschlage`, `Wertung`) sind ehrlich gestaltet; insbesondere wird nirgends „nicht geregelt“ oder „nicht anwendbar“ als „erlaubt“ ausgegeben, und `verlaengerungOhneGrenze`, `nochNichtFaellig` sowie das `nein` bei `verstossW` sind sauber abgegrenzt.
* **Gesetzeszitate:** Alle im Dateikopf zitierten Normtexte (§§ 1, 4, 6, 8, 12, 14, 18, 19, 29, 31 AStG sowie § 902 Abs 1 ABGB) stimmen wörtlich mit den herangezogenen RIS-Fassungen (`NOR40173782`, `NOR40173785`, `NOR40173787`, `NOR40202322`, `NOR40173793`, `NOR40173795`, `NOR40173799`, `NOR40173800`, `NOR40173810`, `NOR40202323`, `NOR12018626`) überein.
* **Richtungstests und Sätze:** Alle Ungleichungen, Monotonie- und Exaktheitsaussagen (`ablehnbar_mono_monate`, `pruefen_monoton_exakt`, `ergebnislage_monoton_exakt`, `verstoss_monoton`, `hemmung_monoton`, `feststehend_schlaegt_offen`, `anwendbarW_offen_gdw`, `verstoss_offen_gdw`, `zustaendige_auffang_gdw`) weisen in die richtige Richtung; bloße Definitionsentfaltungen (`zustaendige_faelle`, `verbraucher_stets_frei`) sind als solche ausgewiesen.

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/AStG/Verfahren.lean`, Zeilen 206–210 (`ablehnbarWegenFrist`) — Klasse 3**
   * **Behauptung im Docstring:** „Die Beschwerde darf wegen Versäumens der Einreichfrist abgelehnt werden, wenn sie nach dem Ende der Frist von `monate` Monaten ab dem Vorbringen beim Unternehmer eingereicht wird (Lesart der Rechnung: `Datum.plusMonate`). Dass die Verfahrensregeln die Ablehnung vorsehen, ist vorausgesetzt („kann vorgesehen werden“).“
   * **Tatsächliche Aussage im Lean-Code:** `ablehnbarWegenFrist vorgebracht eingereicht monate` prüft ausschließlich `Datum.toTag (Datum.plusMonate vorgebracht monate) < Datum.toTag eingereicht`, nicht aber `einreichfristZulaessig monate` (`12 ≤ monate`), und nennt diese Voraussetzung im Docstring auch nicht.
   * **Gegenbeispiel:** `ablehnbarWegenFrist ⟨2027, 1, 1⟩ ⟨2027, 8, 1⟩ 6 = true`, obwohl eine sechsmonatige Einreichfrist nach § 6 Abs 6 Z 4 AStG unzulässig ist (`einreichfristZulaessig 6 = false`) und die Beschwerde daher nicht wegen Fristversäumnis abgelehnt werden darf. (In `einreichfrist_ein_jahr_nie_abgelehnt` wird `einreichfristZulaessig monate = true` hingegen korrekt als Hypothese mitgeführt.)

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/AStG/Beispielfall.lean`, Zeilen 9, 13, 18–19 und 53 (`fall_ergebnis`) — Klasse 4**
   * **Behauptung in `## Was der Fall zeigt`:** Für einen ausdrücklich als **Online-Kauf** geschilderten Sachverhalt („kauft am 15. Oktober 2026 online bei einem Händler mit Sitz in Graz eine Waschmaschine“) heißt es ohne Vorbehalt: „keine Fachstelle passt, also ist die Auffangstelle zuständig (§ 4 Abs 2)“, und `fall_ergebnis` wertet `Anwendungsbereich.zustaendige none = .verbrauchergeschaefte` aus.
   * **Tatsächliche Lage:** § 4 Abs 1 Z 6 AStG nennt ausdrücklich den **Internet Ombudsmann** als Fachstelle, der in Österreich gerade für Streitigkeiten aus Online-Verträgen zuständig ist. Zwar klammert `AustrianLawLean/AStG/Anwendungsbereich.lean` die Zuständigkeitsabgrenzung der einzelnen Fachstellen unter `## Nicht modelliert` aus und nimmt die Fachstelle als Eingabe entgegen; dennoch ist die unbedingte Sachverhaltsaussage „keine Fachstelle passt“ bei einem Online-Kauf irreführend (anders als in `AustrianLawLean/Fragen/Streitbeilegung.lean`, Zeile 17, wo ausdrücklich konditional „wenn keine Fachstelle … passt“ gefragt wird). Ein Kauf im stationären Handel oder ein expliziter Hinweis auf die Annahme `fachstelle = none` würde die Unschärfe beseitigen.

2. **`AustrianLawLean/AStG/Verfahren.lean`, Zeilen 31, 76–86 und 119–128 (`ergebnislage`) — Klasse 4**
   * **Befund:** § 14 Abs 2 Satz 2 AStG („Darüber sind die Parteien zu informieren“) wird im Dateikopf wörtlich zitiert, in `ergebnislage` jedoch nicht als Tatbestandsmerkmal einer zulässigen Verlängerung abgebildet (`.verlaengerungOhneGrenze` hängt nur an `verlaengert = true` und `hochkomplex = .ja`) und auch nicht unter `## Nicht modelliert` aufgeführt. Entsprechendes gilt am Rande für die Informationspflicht vor Verfahrensdurchführung (§ 12 Abs 2 Satz 3) sowie Form und Begründung der Ablehnungsverständigung (§ 6 Abs 7).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 2

## Erledigung

* **Klasse 3 (`ablehnbarWegenFrist` ohne zulässige Frist):** behoben. `ablehnbarWegenFrist` verlangt jetzt `einreichfristZulaessig monate`
  (eine Frist unter zwölf Monaten trägt keine Ablehnung); `ablehnbar_mono_monate` hat die Hypothese `einreichfristZulaessig m = true`;
  neues Beispiel mit sechs Monaten in `einreichfrist_beispiele`.
* **Klasse 4, Fall (Online-Kauf und Internet Ombudsmann):** Der Fall nennt die Annahme `fachstelle = none` jetzt ausdrücklich und weist auf
  § 4 Abs 1 Z 6 hin.
* **Klasse 4, § 14 Abs 2 Satz 2:** Die Information der Parteien über die Verlängerung (auch § 12 Abs 2 Satz 3 und die Form der
  Verständigung nach § 6 Abs 7) steht jetzt unter „Nicht modelliert“.

## Nachtrag (Endprüfung)

* Die Beispiele zur 90-Tage-Frist in `AStG/Verfahren.lean` (`ergebnislage_beispiele`) und die Frage `frage_neunzig_tage` endeten an
  einem Sonntag (4. April 2027), sagten aber ohne Vorbehalt, eine Mitteilung am Montag sei verspätet; gerade die Verschiebung über freie
  Tage modelliert das Modul nicht. Jetzt Eingang am Mittwoch, 6. Jänner 2027, Ende am Dienstag, 6. April 2027 (Werktag). Im Fall
  `AStG/Beispielfall.lean` erfolgt die Mitteilung am Dienstag, 4. Mai 2027, und ist damit auch bei einer Verschiebung auf den
  Montag verspätet.
* Neu `ergebnislage_offen_gdw` (der Befund „offen genau dann, wenn …“ war nur Prosa) und `unzulaessige_frist_nie_ablehnbar`; dass eine
  Frist unter zwölf Monaten überhaupt keine Ablehnung trägt, ist jetzt als Lesart ausgewiesen.
* Verweis auf `EisbBFG/Schlichtung.lean`, das §§ 1, 4, 6, 14, 18 und 19 AStG für die Agentur für Passagier- und Fahrgastrechte schon
  verwendet (dieselbe Rechnung der Fristen, dieselbe Lesart zur Auffangstelle).
* Überschriften der als Entfaltung ausgewiesenen Sätze berichtigt.
* Der Fall liegt jetzt in `AStG/Beispielfall.lean` statt unter `Faelle/` (er betrifft nur das AStG; Pfade in diesem Bericht nachgezogen).
