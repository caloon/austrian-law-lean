# Semantische Gegenprüfung: Rechtstext gegen Modell (vier Landesbestattungsgesetze)

Geprüfte Dateien:
- `AustrianLawLean/StmkLBG/Fristen.lean`
- `AustrianLawLean/StmkLBG/Angehoerige.lean`
- `AustrianLawLean/OoeLBG/Fristen.lean`
- `AustrianLawLean/KtnBStG/Fristen.lean`
- `AustrianLawLean/KtnBStG/Angehoerige.lean`
- `AustrianLawLean/BgldLBG/Fristen.lean`
- `AustrianLawLean/Fragen/BestattungLaender.lean`

## Hinweis zur Quellenlage in `sources/`

- **`NOR12018626` (§ 902 Abs 1 ABGB):** Volltext in `sources/NOR12018626.txt` vorhanden. Das wörtliche Zitat in `AustrianLawLean/StmkLBG/Fristen.lean` (Zeile 20) stimmt zeichengenau mit der Quelle überein.
- **Landesgesetze (`LST40035726`, `LST40000218`, `LOO40024874`, `LKT40017354`, `LBG40020402`):** Diese fünf Dokumentnummern sind in `sources/` nicht enthalten (`sources.txt` listet ausschließlich `NOR…`-Dokumente). Die Gegenprüfung der fünf Landesnormen erfolgte daher anhand der in den Dateiköpfen zitierten Gesetzestexte; eine Volltextprüfung der wörtlichen Zitate gegen das RIS sowie eine Prüfung nicht zitierter Paragraphen derselben Gesetze (etwa Begriffsbestimmungen, weitere Ausnahmen oder Übergangsrecht) war mangels Quelldateien in `sources/` nicht möglich.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`≤`, `<`) und Implikationen in den geprüften Dateien entsprechen der behaupteten Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/StmkLBG/Angehoerige.lean`, `## Nicht modelliert` (Zeile 47)**
   - **Behauptung in der Prosa:** „Die Reihenfolge innerhalb der volljährigen Kinder und der Eltern (nach dem Alter bzw. der Nähe).“
   - **Widerspruch zum Rechtstext und zur eigenen Rechnung:** Der im Dateikopf zitierte § 17 Abs 1 Satz 2 StLBG (Zeilen 9–11) ordnet ausschließlich eine Reihung für die Kinder an („den volljährigen Kindern dem Alter nach“); für die Eltern sieht der Gesetzestext weder eine Reihung nach dem Alter noch „nach der Nähe“ vor. Die Angabe in Zeile 47 widerspricht damit unmittelbar sowohl dem zitierten Normtext als auch `## Rechnung (Lesart)` derselben Datei (Zeile 20: „für die Eltern und die Haushaltsperson sagt der Wortlaut nichts zur Reihung innerhalb der Gruppe“).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/StmkLBG/Angehoerige.lean`, `ehegatte_vor_kindern` (Zeilen 84–86) und `## Befunde` (Zeilen 35–36)**
   - **Behauptung in `## Befunde`:** „Ist eine Ehegattin bzw. ein Ehegatte oder eine eingetragene Partnerin bzw. ein eingetragener Partner vorhanden, bestimmt diese Person Art und Ort, gleichgültig, wer sonst da ist.“
   - **Tatsächliche Aussage im Lean-Satz:** `ehegatte_vor_kindern` beweist `bestimmung vorhanden true = .gruppe .ehegatteOderPartner`. Der Satz fixiert also die Zusatzhypothese `einig = true` (im Docstring Zeile 82–83 genannt, in `## Befunde` Zeilen 35–36 jedoch ausgelassen).
   - **Gegenbeispiel:** Für `vorhanden := fun g => g == .ehegatteOderPartner` und `einig := false` liefert das Modell `bestimmung vorhanden false = .erdbestattungKraftGesetzes`, obwohl die Ehegattin bzw. der Ehegatte vorhanden ist.

2. **`AustrianLawLean/KtnBStG/Angehoerige.lean`, `Stufe` und `obsorge` (Zeilen 53–59, 73–76) sowie `## Rechnung (Lesart)` / `## Nicht modelliert` (Zeilen 20–27, 41–46)**
   - **Übersehene Fälle bzw. nicht ausgewiesene Verengungen gegenüber § 14 Abs 2–4 K-BStG:**
     - **Minderjährige Nachkommen und Geschwister:** Nach § 14 Abs 3 Satz 1 K-BStG sind alle „Verwandten des Verstorbenen in gerader Linie und dessen Geschwister“ Angehörige im Sinne des Gesetzes; nach Abs 2 greift der gemeinsame Haushalt erst „in Ermangelung solcher“. Abs 3 Satz 2 nennt bei der Erfüllungsreihenfolge hingegen nur „volljährige Nachkommen“ und „volljährige nach dem Alter gereihte Geschwister“. `Stufe` enthält ausschließlich `volljaehrigeNachkommen` und `volljaehrigeGeschwister`; sind etwa nur minderjährige Nachkommen und eine Haushaltsperson vorhanden, liefert `obsorge` im Modell `.stufe .haushalt` (bzw. `.gemeinde`), ohne dass diese Behandlung minderjähriger Angehöriger als Lesart oder unter `## Nicht modelliert` offengelegt ist.
     - **Subsidiäre Gemeindepflicht bei vorhandenen, aber untätigen Angehörigen (§ 14 Abs 4 Satz 1 K-BStG):** Der Wortlaut („Trägt niemand für die Bestattung Sorge“) löst die Zuständigkeit der Gemeinde nicht nur aus, wenn keine Angehörigen oder Haushaltsmitglieder existieren, sondern auch, wenn vorhandene Pflichtige tatsächlich nicht Sorge tragen. `obsorge` liefert `.gemeinde` jedoch ausschließlich bei `∀ s, vorhanden s = false` („Ist niemand da“, Zeilen 25, 61); diese Verengung ist weder als Lesart noch unter `## Nicht modelliert` genannt.

---

## Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/StmkLBG/Angehoerige.lean`, `## Befunde` (Zeile 41) und `## Nicht modelliert` (Zeile 46)**
   - Beide Stellen sprechen verkürzt nur vom „ausdrücklichen Willen“ der/des Verstorbenen („Die Reihenfolge gilt nur ohne ausdrücklichen Willen (Lesart)“ bzw. „Der ausdrückliche Wille der oder des Verstorbenen“). § 17 Abs 1 Satz 2 StLBG setzt aber kumulativ voraus, dass keine ausdrückliche Willenserklärung vorliegt **und** der Wille „auch sonst nicht eindeutig erkennbar“ ist. Zudem ergibt sich der Vorrang des Willens der/des Verstorbenen unmittelbar aus dem Wortlaut des Abs 1 Satz 1–2 und ist keine „Lesart“.

2. **`AustrianLawLean/KtnBStG/Fristen.lean`, `keine_obergrenze` (Zeilen 45–50) und `## Befunde` (Zeile 25)**
   - `keine_obergrenze (stunden : Nat) (h : 36 ≤ stunden) : fruehestensZulaessig stunden = true` entfaltet lediglich die Definition `fruehestensZulaessig` (`decide (36 ≤ stunden)`), weist dies im Docstring aber nicht aus (vgl. `SKILL.md`, Achse 1 Punkt 6).

3. **`AustrianLawLean/KtnBStG/Angehoerige.lean`, `## Rechnung (Lesart)` (Zeilen 20–23)**
   - Zeile 22 nennt bei der nicht modellierten Feinreihung nur Nachkommen und Vorfahren und übergeht die „nach dem Alter gereihten Geschwister“ (§ 14 Abs 3 Satz 2; in `## Nicht modelliert`, Zeilen 43–44, korrekt genannt). Zudem ordnet Zeile 21 den Klammerzusatz „(Verwandte in gerader Linie)“ nur den Vorfahren zu, obwohl auch die Nachkommen Verwandte in gerader Linie sind.

4. **`AustrianLawLean/OoeLBG/Fristen.lean`, `erlaubt` (Zeilen 47–50), `## Rechnung (Lesart)` (Zeilen 19–21) und `## Befunde` (Zeilen 32–36)**
   - § 15 Abs 1 Satz 2 OoeLBG knüpft die Zehntagesfrist an „geeignete Kühl- **oder Konservierungs**möglichkeiten“. Parameter (`kuehlung : Bool`), Docstrings und Befunde sprechen durchgehend nur von „Kühlung“, ohne Konservierungsmöglichkeiten als gleichgestellten Alternativfall zu erwähnen.

---

## Geprüft ohne Beanstandung

- **`AustrianLawLean/StmkLBG/Fristen.lean`:** Kalendertagsrechnung nach § 902 Abs 1 ABGB (Zitat wortgetreu gegen `sources/NOR12018626.txt` geprüft), 14. Tag inklusiv / 15. Tag exklusiv als Lesart ausgewiesen, Unter- und Obergrenze beidseitig abgesichert (`rechtzeitig_plusTage`, Beispiele für 12./13./27./28. Dezember), `erlaubt_fruehere_bestattung` und `ohne_schein_nie` stimmen mit Docstrings und `## Befunde` überein, Aufschub als nicht modelliert deklariert.
- **`AustrianLawLean/OoeLBG/Fristen.lean`:** Stundenrechnung (`48 ≤ stunden`, `< 96` bzw. `< 240`) als Lesart ausgewiesen; alle drei Grenzen beidseitig abgesichert (`vor_48_nie`, `untergrenze`, `obergrenze_ohne_kuehlung`, `obergrenze_mit_kuehlung`); `kuehlung_verlaengert` korrekt; Ausnahmen nach Satz 3 als nicht modelliert ausgewiesen.
- **`AustrianLawLean/KtnBStG/Fristen.lean`:** Untergrenze `36 ≤ stunden` („nicht vor Ablauf von 36 Stunden“) als Lesart ausgewiesen und beidseitig abgesichert (`untergrenze`: 35/36); fehlende Obergrenze im Gesetz und Nichtmodellierung der „sanitären Interessen“ korrekt ausgewiesen.
- **`AustrianLawLean/BgldLBG/Fristen.lean`:** Anker Totenbeschau (`erlaubtAbTotenbeschau`, `anker_totenbeschau`), Grenzen `24 ≤ stunden ≤ 192` („acht Tage“ = 192 Stunden als Lesart ausgewiesen) beidseitig abgesichert (`untergrenze`: 23/24, `obergrenze`: 192/193), `Nat`-Klemmen bei `bestattung < beschau` sicher (`false`) und dokumentiert, `zulaessig_nichtleer` korrekt, Ausnahmen und Kühlpflicht als nicht modelliert deklariert.
- **`AustrianLawLean/Fragen/BestattungLaender.lean`:** Alle zehn Fragen sind eindeutig als Ja-/Nein-Fragen formuliert, alle zehn Antworten beginnen zutreffend mit „Ja“ bzw. „Nein“ und passen zu den bewiesenen Lean-Sätzen.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 4

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2: `StmkLBG/Angehoerige.lean`, „Nicht modelliert“ nennt eine Reihung der Eltern „nach der Nähe“ | Gestrichen; die Kinder „dem Alter nach“, für Eltern und Haushaltsperson nennt der Wortlaut keine Reihung. |
| Klasse 3: `ehegatte_vor_kindern`, Befund ohne „einig“ | Befund nennt die Einigung und verweist auf `uneinig_erdbestattung`; Beispiel für den Ausgang ohne Einigung ergänzt. |
| Klasse 3: `KtnBStG/Angehoerige.lean`, minderjährige Nachkommen und Geschwister, Gemeinde bei untätigen Angehörigen | Beides unter „Nicht modelliert“ ausgewiesen. |
| Klasse 4: Wille der oder des Verstorbenen | Kopf nennt beide Voraussetzungen des Satzes 2 (keine ausdrückliche Erklärung und sonst nicht eindeutig erkennbar); nicht mehr als „Lesart“ bezeichnet. |
| Klasse 4: `keine_obergrenze` | Im Docstring als Entfaltung der Definition ausgewiesen. |
| Klasse 4: Ktn Rechnung, Geschwister und „gerader Linie“ | Text berichtigt. |
| Klasse 4: Konservierungsmöglichkeiten (Oö) | Docstring und Befund sagen, dass `kuehlung` beide meint. |
| Zusätzlich (eigene Durchsicht): Stmk § 17 „bzw.“ zwischen Eltern und Haushaltsperson | Als Lesart gekennzeichnet (Rangfolge der Haushaltsperson nach den Eltern, gleicher Rang denkbar). |
| Endprüfung (Claude, gegen den RIS-Text der Landesgesetze): `OoeLBG/Fristen.lean`, „Nicht modelliert“ sagte, das Gesetz nenne keine Rangfolge der Angehörigen | Falsch: § 15 Abs 4 Oö. LBG verweist auf § 10 Abs 5 und ordnet die Pflicht „in der im § 10 Abs. 5 angeführten Reihenfolge“ an. Kopf berichtigt; die Rangfolge ist als nicht modelliert genannt. Diesen Fund konnte der Prüfer nicht sehen, weil ihm die Landesgesetze fehlten. |
| Endprüfung: `KtnBStG/Fristen.lean`, „sanitäre Interessen“ als § 14 Abs 1 Satz 2 bezeichnet | Es ist Satz 4; berichtigt. |
| Endprüfung: `KtnBStG/Angehoerige.lean`, Rechnung, „(Verwandte in gerader Linie)“ stand noch bei den Vorfahren | Gestrichen (die Nachkommen sind ebenso Verwandte in gerader Linie, das steht im nächsten Satz). |
| Endprüfung: `StmkLBG/Angehoerige.lean`, wer sich nach § 17 Abs 1 Satz 3 einigen muss („diese“) | Als Lesart ausgewiesen; dazu, dass die Einigung nach dem Wortlaut nur die Bestattungsart betrifft. |
| Endprüfung: `BgldLBG/Fristen.lean`, `anker_totenbeschau` verglich mit `decide (24 ≤ 30)` | Vergleicht jetzt mit `erlaubt 30` (die Frist ab dem Tod gerechnet). |

Hinweis: Die Landesgesetze lagen dem Prüfer nicht in `sources/`; die Zitate sind mit `tools/zitate.py` gegen das RIS geprüft (alle gefunden).
