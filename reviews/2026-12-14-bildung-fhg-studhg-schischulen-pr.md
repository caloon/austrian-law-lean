# Semantische Prüfung: FHG, StudHG und TSchischG

Geprüft wurden alle neuen Dateien der drei Gesetzespakete gegen die jeweiligen Gesetzestexte im RIS-Cache (`sources/`):

- **Fachhochschulgesetz (FHG):** `AustrianLawLean/FHG/Zugang.lean`, `AustrianLawLean/FHG/Anerkennung.lean`, `AustrianLawLean/FHG/Beitrag.lean`, `AustrianLawLean/FHG/Pruefungen.lean`, `AustrianLawLean/Faelle/Fachhochschulstudium.lean`, `AustrianLawLean/Fragen/Fachhochschule.lean` (Quellen: `NOR40278441`, `NOR40278442`, `NOR40278443`, `NOR40278446`, `NOR40269711`, `NOR40261609`, `NOR40129978`, `NOR40129979`, `NOR40225392`, `NOR40225393`, `NOR40129982`, `NOR40129985`).
- **Studentenheimgesetz (StudHG):** `AustrianLawLean/StudHG/Vertrag.lean`, `AustrianLawLean/StudHG/Verlaengerung.lean`, `AustrianLawLean/StudHG/Heimbetrieb.lean`, `AustrianLawLean/Fragen/Studentenheim.lean` (Quellen: `NOR40212076`, `NOR40212094`, `NOR40212077`, `NOR40212078`, `NOR40212079`, `NOR40212083`, `NOR40212085`, `NOR40212086`, `NOR40212088`).
- **Tiroler Schischulgesetz 1995 (TSchischG):** `AustrianLawLean/TSchischG/Vorbehalt.lean`, `AustrianLawLean/TSchischG/Bewilligung.lean`, `AustrianLawLean/TSchischG/Lehrkraefte.lean`, `AustrianLawLean/TSchischG/Betrieb.lean`, `AustrianLawLean/Fragen/Schischulen.lean` (Quellen: `LTI40029379`, `LTI40053632`, `LTI40029381`, `LTI40043251`, `LTI40049729`, `LTI40029388`, `LTI40035718`, `LTI40029392`, `LTI40041911`, `LTI40029394`, `LTI40029396`, `LTI40029398`, `LTI40029400`, `LTI40029402`, `LTI40029404`, `LTI40029406`, `LTI40029408`, `LTI40029410`, `LTI40029417`).

Alle wörtlichen Gesetzeszitate in den Dateiköpfen sowie die angegebenen Dokumentnummern (`NOR…`, `LTI…`) und Fassungsstände stimmen mit den Gesetzestexten in `sources/` überein. Verdrehte Ungleichungen oder falsche Rundungsrichtungen wurden nicht gefunden.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/TSchischG/Bewilligung.lean` — `verlaesslich`, `voraussetzungen`, `erteilung` (Z. 61, 91–93, 211, 225–227, 268)

- **Behauptung im Dateikopf / Docstring:** Unter `## Nicht modelliert` (Z. 61) stellt die Datei selbst fest: *„Abs 4 Satz 1 nennt Fälle der Unverlässlichkeit; `verlaesslich` prüft nur diese Regelfälle, nicht, ob jemand aus anderen Gründen unverlässlich ist (Lücke, kein ‚ja‘ im Rechtssinn).“* Zugleich beschreibt der Docstring von `erteilung` (Z. 225–226): *„`ja`: alle Voraussetzungen stehen fest.“*
- **Tatsächlicher Lean-Code:** `verlaesslich` (Z. 91–93) liefert `Bool` (`true`, wenn keine der in § 5 Abs 4 Satz 1 genannten ungetilgten gerichtlichen Verurteilungen vorliegt), `voraussetzungen` (Z. 211) übernimmt dies per `Wertung.ofBool (verlaesslich a.verurteilungen)` als `Wertung.ja`, und `erteilung` gibt bei erfüllten übrigen Feldern `.ja` zurück (`erteilung beispielAntrag = .ja`, Z. 268).
- **Widerspruch & Gegenbeispiel:** § 5 Abs 4 Satz 1 TSchischG nennt nur zwingende Ausschlussgründe („Als nicht verläßlich sind Personen anzusehen, die…“), keine abschließende Verlässlichkeitsdefinition. Ein nicht modellierter Prüfungsbereich wird damit entgegen Z. 61 („kein ‚ja‘ im Rechtssinn“) als `.ja` („alle Voraussetzungen stehen fest“) ausgegeben. Gegenbeispiel: `beispielAntrag` mit `verurteilungen := []` liefert `erteilung beispielAntrag = .ja`, obwohl sonstige Unverlässlichkeitsgründe ungeprüft sind.

### 2.2 `AustrianLawLean/TSchischG/Betrieb.lean` — `## Befunde` (Z. 44) und `fortbetrieb_nicht_uebernaechste_saison` (Z. 228–233)

- **Behauptung in Prosa / Docstring:** `## Befunde` (Z. 44) behauptet: *„**Nur** die jeweilige Saison ist gedeckt, nicht die übernächste (`fortbetrieb_nicht_uebernaechste_saison`, ein Beispiel).“* Der Docstring von `fortbetrieb_nicht_uebernaechste_saison` (Z. 228–229) nennt beim Tod am 20. Dezember 2026 (in der Saison 2026/27) den 15. Dezember 2027 (`betriebszeitBeginn 2027`) *„Beginn der übernächsten Saison“*.
- **Tatsächlicher Lean-Code:** `fortbetriebEnde (tod : Datum) := ⟨tod.jahr + 1, 5, 15⟩` (Z. 204).
- **Widerspruch & Gegenbeispiel:**
  1. Bei Tod am 20. Dezember 2026 (Saison 2026/27) ist der 15. Dezember 2027 der Beginn der **nächsten** Saison (2027/28), nicht der übernächsten (2028/29) — im Gegensatz zu `AustrianLawLean/Fragen/Schischulen.lean` (Z. 45), wo derselbe Termin korrekt als „die nächste Saison“ bezeichnet wird.
  2. Die Aussage „**Nur** die jeweilige Saison ist gedeckt“ ist im Modell falsch: Stirbt der Inhaber zwischen 1. Jänner und 20. März einer laufenden Saison — Gegenbeispiel `tod := ⟨2027, 1, 10⟩` (Saison 2026/27) —, endet das Fortbetriebsrecht nach `fortbetriebEnde` erst am `⟨2028, 5, 15⟩`. Es deckt damit sowohl die laufende Saison 2026/27 (`betriebszeitEnde 2026 = ⟨2027, 3, 20⟩`) als auch die gesamte nächste Saison 2027/28 (`fortbetriebBerechtigt ⟨2027, 1, 10⟩ (betriebszeitEnde 2027) = true`).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / fehlende Ausnahmen

### 3.1 `AustrianLawLean/StudHG/Verlaengerung.lean` — `anspruch` (Z. 113–120) und `## Nicht modelliert` (Z. 67–75)

- **Rechtstext:** § 5a Abs 6 Satz 1 StudHG (`NOR40212076`) gewährt den Verlängerungsanspruch ausdrücklich nur *„[n]ach Ablauf des Zeitraums nach Abs. 1, 2, 3 oder 4“*. Verkürzte Benützungsverträge auf Wunsch des Studierenden nach **§ 5a Abs 5** (sowie Gastverträge nach **§ 5b**) sind davon ausgenommen.
- **Lücke im Modell:** Weder enthält `Studienlage` / `anspruch` eine Bedingung für die ursprüngliche Vertragsart, noch wird der Ausschluss von Verträgen nach § 5a Abs 5 (und § 5b) unter `## Nicht modelliert` (Z. 67–75) erwähnt.

### 3.2 `AustrianLawLean/StudHG/Heimbetrieb.lean` — `ohneHeimvertretungHandeln` (Z. 171–175) und `## Nicht modelliert` (Z. 70–74)

- **Rechtstext:** § 8 Abs 2 Satz 3 StudHG (`NOR40212079`) schränkt Satz 1 („kann der Studentenheimbetreiber sämtliche Maßnahmen, bei denen die Mitwirkung der Heimvertretung vorgesehen ist, ohne diese vornehmen“) ausdrücklich ein: *„Das Anhörungsrecht der Ombudsstelle für Studierende gemäß § 12 Abs. 2 wird davon nicht berührt.“*
- **Lücke in `## Nicht modelliert`:** Unter `## Nicht modelliert` (Z. 70–74) werden § 8 Abs 1, Abs 2 Satz 2 und Abs 3–6 aufgeführt, **§ 8 Abs 2 Satz 3** fehlt jedoch.

### 3.3 `AustrianLawLean/TSchischG/Vorbehalt.lean` — `tatbestandLitA` und `anbieten_gleich_ausueben` (Z. 235–248)

- **Rechtstext:** § 57 Abs 1 lit a TSchischG (`LTI40043251`) stellt ausdrücklich nur *„das Anbieten der Erteilung von **Schiunterricht**“* der Ausübung gleich, nicht das Anbieten des Führens oder Begleitens auf Schitouren und Abfahrten im freien Schiraum.
- **Tatsächlicher Lean-Code:** `tatbestandLitA` ignoriert den Parameter `_h : Handlung` vollständig, und `anbieten_gleich_ausueben` (Z. 247–248) beweist `tatbestandLitA e .anbieten b = tatbestandLitA e .ausueben b` allgemein für jedes `e : Eingabe`.
- **Gegenbeispiel:** Für `e := { beispielUnterricht with art := .fuehrenFreierSchiraum }` liefert `tatbestandLitA e .anbieten false = .ja`, obwohl die Gleichhaltung in § 57 Abs 1 lit a nur für `e.art = .unterricht` gilt (die Versuchsstrafbarkeit nach § 57 Abs 2 ist nicht modelliert).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/FHG/Zugang.lean` — `## Nicht modelliert` (Z. 74)

- **Befund:** Z. 74 verweist für Zielgruppenbeschränkung und Sprachnachweise auf *(Abs 4 Satz 5 und 6)*. § 4 Abs 4 FHG (`NOR40278443`) umfasst jedoch nur fünf Sätze (Satz 1 ist durch ein Semikolon unterteilt); die beiden Regelungen stehen in **Abs 4 Satz 4 und 5** (vgl. auch § 3 Abs 2 Z 2 FHG: „§ 4 Abs. 4 vierter Satz“).

### 4.2 `AustrianLawLean/StudHG/Vertrag.lean` — Dateikopf Zitate (Z. 27)

- **Befund:** Z. 27 kündigt `§ 12 Abs 1 StudHG (Einleitung und Z 2 bis 4)` an, zitiert im Anschluss aber auch Z 6 wörtlich (richtig: „Einleitung, Z 2 bis 4 und Z 6“).

### 4.3 `AustrianLawLean/StudHG/Heimbetrieb.lean` — `## Lesarten` (Z. 47–49) zu `ohneHeimvertretungHandeln` (Z. 174–183)

- **Befund:** Die Lesart in Z. 47–49 formuliert zugleich, das Recht des Betreibers beginne *„an dem Tag […], der zwei Monate nach dem Beginntag des Studentenheimjahres liegt“* (`plusMonate jahresbeginn 2`, bei 1. 9. 2026 also 1. 11. 2026) und *„dass bis zu diesem Tag die Heimvertretung noch eingerichtet werden kann“*. Im Code (`Datum.le (plusMonate jahresbeginn 2) heute`) ist `ohneHeimvertretungHandeln ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ false = true`; die Einrichtung muss also **vor** diesem Tag (bis einschließlich 31. 10. 2026) erfolgt sein, nicht „bis zu diesem Tag“ (Off-by-one im Erläuterungstext).

### 4.4 `AustrianLawLean/TSchischG/Bewilligung.lean` — `fortbildung_noetig_aber_fehlt` (Z. 150–152)

- **Befund:** Im Beispiel liegt das Antragsdatum am `2025-03-02`, während die drei weiteren Prüfungen (`schifuehrer`, `snowboardlehrer`, `langlauflehrer`) auf `2026-01-11`, `2026-01-12` und `2026-01-13` — also zehn Monate **nach** Antragstellung — datiert sind (offenbar aus `taetigkeit_grenze_beidseitig` übernommen) und `befaehigt` dennoch `true` liefert.

### 4.5 `AustrianLawLean/TSchischG/Lehrkraefte.lean` — `vorgesehen` (Z. 136)

- **Befund:** Der Docstring verweist für die nicht gemessene „vorübergehende“ Dauer der Vertretung auf *(siehe `Nicht modelliert` in `Betrieb`)*. `TSchischG/Betrieb.lean` enthält jedoch nichts zur Vertretung nach § 9, und auch unter `## Nicht modelliert` in `Lehrkraefte.lean` fehlt der Hinweis.

### 4.6 `AustrianLawLean/TSchischG/Lehrkraefte.lean` — `alter_grenze_beidseitig`, `zulassung_beispiele` (Z. 339–342, 359–365)

- **Befund:** Von den drei Altersgrenzen in `mindestalter` (16, 17 und 18 Jahre) ist nur die 17-Jahres-Grenze beidseitig abgesichert (`alter_grenze_beidseitig`, `zulassung_beispiele`). Für 16 Jahre fehlt ein beidseitiger Grenzsatz in `Lehrkraefte.lean`, für 18 Jahre fehlt die negative Seite.
- **Vorschlag für fehlende Sätze:**
  ```lean
  theorem alter_grenzen_16_18 :
      zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 11⟩ = .nein ∧
      zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 12⟩ = .ja ∧
      zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .monate 3⟩ ⟨2028, 3, 11⟩ = .nein ∧
      zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .monate 3⟩ ⟨2028, 3, 12⟩ = .ja := by decide
  ```

### 4.7 `AustrianLawLean/Fragen/Schischulen.lean` — `frage_verein` (Z. 30–31)

- **Befund:** Im Klammerzusatz der Antwort steht: *„(Für den Aufwand sind nach § 2 Abs 2 trotzdem § 8 Abs 4 und § 9 Abs 5 und 6 sinngemäß einzuhalten…)“*. § 2 Abs 2 TSchischG bezieht sich nicht auf „den Aufwand“, sondern auf *„die Ausübung von Tätigkeiten nach § 1 Abs. 1 im Fall des Abs. 1 lit. d“* (Gruppengröße, Sicherheit, Erste Hilfe, Rettung).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 7

## Erledigung

* 2.1 (`TSchischG/Bewilligung.lean`, `erteilung`): Docstrings von `erteilung` und `erteilung_alle_ausgaenge` sagen jetzt, dass `ja` nur die modellierten Voraussetzungen meint, die Verlässlichkeit nur im Rahmen der Regelfälle des Abs 4 Satz 1 (kein „ja“ im Rechtssinn).
* 2.2 (`TSchischG/Betrieb.lean`): „übernächste“ durch „nächste“ ersetzt, Satz in `fortbetrieb_endet_im_mai` umbenannt, `## Befunde` benennt die Folge der Lesart von `fortbetriebEnde` (Tod im Jänner bis 20. März deckt auch die nächste Saison) und ein Beispiel dafür; Wortlaut sagt dazu nichts.
* 3.1 und 3.2 (StudHG): `## Nicht modelliert` ergänzt (Vertragsart nach § 5a Abs 6 Satz 1; § 8 Abs 2 Satz 3).
* 3.3 (`tatbestandLitA`): Anbieten des Führens im freien Schiraum ist nicht gleichgehalten, Ergebnis `offen`; `anbieten_gleich_ausueben` gilt nur für `Art.unterricht`, neues Beispiel `anbieten_fuehren_offen`.
* 4.1 bis 4.7: Satznummern (FHG Abs 4 Satz 4 und 5), Z 6 im Kopf von `StudHG/Vertrag`, Off-by-one-Text der Lesart zu § 8 Abs 2, Beispieldaten in `fortbildung_noetig_aber_fehlt`, Verweis in `vorgesehen`, Grenzsätze 16 und 18 Jahre (`alter_grenzen_16_18`), Wortlaut in `frage_verein` korrigiert.

## Erledigung (Endprüfung)

* 2.1 jetzt an der Wurzel behoben (`TSchischG/Bewilligung.lean`): Liegt kein Regelfall des § 5 Abs 4 Satz 1 vor, ist die Verlässlichkeit nicht mehr `ja`, sondern die Wertung des neuen Pflichtfelds `Antrag.verlaesslichSonst`; neuer Satz `ohne_regelfall_bleibt_verlaesslichkeit_wertung` (offen bleibt offen, ein ungetilgtes Vermögensdelikt ergibt `nein`). Das Beispiel `beispielAntrag` setzt die Wertung ausdrücklich auf `ja`.
* Zusätzlich (Endprüfung): `TSchischG/Vorbehalt.lean` nennt unter „Nicht modelliert“ die Lesart zu § 1 Abs 1 lit b („im Rahmen des Betriebes von Schischulen“) und zur „Tätigkeit als Schilehrer“ beim Führen; der Abschnitt „Rechtsprechung“ nennt die Volltextsuche beim Landesverwaltungsgericht (35 Treffer) und zwei Entscheidungen zum Anbieten von Langlauf-Training (LVwG-2019/27/2220-7, LVwG-2020/48/0554-4), beide im Einklang mit `anbieten_gleich_ausueben`. `StudHG/Vertrag.lean`: Begründung der Lesart zum Semesterende vor Ablauf des Folgemonats richtiggestellt. `StudHG/Heimbetrieb.lean`: § 8 Abs 2 Satz 1 und 2 als ungeklärtes Verhältnis beschrieben, nicht als Widerspruch. `Fragen/Schischulen.lean`: `frage_gruppe_vierzehn` beginnt mit „Offen“.
