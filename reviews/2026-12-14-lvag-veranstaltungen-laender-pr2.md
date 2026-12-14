# Semantische Prüfung: Lean-Aussagen der Landes-Veranstaltungsgesetze (NÖ, Stmk, Ktn)

Geprüfte Dateien:
- `AustrianLawLean/NOeVAG/Anzeige.lean`
- `AustrianLawLean/StmkVAG/Anzeige.lean`
- `AustrianLawLean/KtnVAG/Anzeige.lean`
- `AustrianLawLean/Fragen/LandesVeranstaltungen.lean`

Prüfumfang gemäß Auftrag (Fragen 1–5):
1. Leere oder unerfüllbare Voraussetzungen: **keine Funde**. Alle parametrisierten Sätze (`NOeVAG.Anzeige.nachreichung_spaeter_als_anmeldung`, `NOeVAG.Anzeige.ueber_3000_nicht_gemeinde`, `StmkVAG.Anzeige.klein_nicht_gross`, `KtnVAG.Anzeige.versagung_in_antragszeit`) haben erfüllbare Voraussetzungen mit konkreten Zeugen in derselben Datei.
2. Ungekennzeichnete Definitionsentfaltung: **1 Fund** (Klasse 4: `KtnVAG.Anzeige.antragsfrist_werte`; `StmkVAG.Anzeige.fristen_stufen` und `KtnVAG.Anzeige.abc_fristen` sind demgegenüber ordnungsgemäß als Definitionsentfaltung ausgewiesen).
3. Überzogene Docstrings/Befunde gegenüber dem bewiesenen Satz: **3 Funde** (Klasse 3: `NOeVAG.Anzeige.landesregierung_bedingungen`, `NOeVAG.Anzeige.musikfestival_grenze`, `StmkVAG.Anzeige.klein_gefaehrdung`).
4. Fragen-Antworten (Ja/Nein) und Abdeckung durch die Terme: **3 Funde** (2 × Klasse 3: `frage_stmk_kinderfest_melden`, `frage_noe_konzert_nicht_gemeinde`; 1 × Klasse 4: `frage_stmk_fest_anzeigen`).
5. Beispiele für jeden Ausgang von `zustaendigkeit` und `verfahren`: **keine Funde**. `NOeVAG.Anzeige.zustaendigkeit` hat `example`-Deklarationen für alle drei Ausgänge (`.gemeinde` Z. 187, `.bezirksverwaltungsbehoerde` Z. 189–191, `.landesregierung` Z. 193–195); `StmkVAG.Anzeige.verfahren` hat `example`-Deklarationen für alle drei Ausgänge (`.melden` Z. 192, `.anzeigen` Z. 194–195, `.bewilligen` Z. 197–199).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/NOeVAG/Anzeige.lean` — `landesregierung_bedingungen` (Befund Z. 33–35, Deklaration Z. 165–170)
- **Klasse:** 3
- **Behauptung im Befund (Z. 33–35):** „Die Landesregierung ist zuständig, sobald sich die Veranstaltung über mehrere Bezirke erstreckt, ein Motorsport außerhalb der StVO oder ein Freizeitpark hinzukommt (`landesregierung_bedingungen`) …“
- **Tatsächliche Aussage im Lean-Code (Z. 166–170):** Der Satz prüft nur drei konkrete Einzelwerte ausgehend von `beispielBasis` (alle übrigen Felder `false`/`0`):
  `zustaendigkeit { beispielBasis with mehrereBezirke := true } = .landesregierung ∧ zustaendigkeit { beispielBasis with motorsportAusserhalbStvo := true } = .landesregierung ∧ zustaendigkeit { beispielBasis with freizeitparkOderGefaehrlicheTiere := true } = .landesregierung`.
- **Begründung:** Die Formulierung „sobald … hinzukommt“ behauptet eine allgemeine Aussage für beliebige Veranstaltungen `v : Veranstaltung` (einschließlich der Vorrangregel gegenüber Bezirkskriterien wie `mehrereGemeinden = true` oder `besucherGleichzeitig = 5000`). Der Satz ist aber nicht allquantifiziert (`∀ v : Veranstaltung, ...`), sondern nur eine Punktprobe auf `beispielBasis`. (Nebenbei nennt der Befund nur „einen Freizeitpark“, während das Feld `freizeitparkOderGefaehrlicheTiere` gemäß § 4 Abs 1 Z 3 lit c auch Themenparks und gefährliche Tiere abbildet.)

### 2. `AustrianLawLean/NOeVAG/Anzeige.lean` — `musikfestival_grenze` (Befund Z. 33–36, Deklaration Z. 179–185)
- **Klasse:** 3
- **Behauptung im Befund (Z. 33–36):** „Die Landesregierung ist zuständig, sobald … ein Musikfestival über 50 000 Besucher hat (`musikfestival_grenze`)“
- **Tatsächliche Aussage im Lean-Code (Z. 180–185):** Der Satz beweist nur den zweiseitigen Grenzwerttest an den beiden Einzelpunkten `50000` (`.bezirksverwaltungsbehoerde`) und `50001` (`.landesregierung`) auf `beispielBasis`.
- **Begründung:** Während der Docstring (Z. 179) zutreffend nur die beiden konkreten Zahlen 50 000 und 50 001 beschreibt, verkauft der Befund im Dateikopf den Satz als allgemeine Regel für alle Musikfestivals mit mehr als 50 000 Besuchern. Eine universelle Aussage `∀ v : Veranstaltung, v.musikfestival = true → 50000 < v.besucherGleichzeitig → zustaendigkeit v = .landesregierung` wird nicht bewiesen.

### 3. `AustrianLawLean/StmkVAG/Anzeige.lean` — `klein_gefaehrdung` (Befund Z. 40–41, Docstring Z. 157, Deklaration Z. 158–161)
- **Klasse:** 3
- **Behauptung im Befund (Z. 40–41) und Docstring (Z. 157):** „Eine Gefährdung im Sinn des § 4 Abs 2 Z 1 schließt die Kleinveranstaltung aus (`klein_gefaehrdung`).“ / „§ 2 Z 9 lit a: eine zu erwartende Gefährdung schließt die Kleinveranstaltung aus.“
- **Tatsächliche Aussage im Lean-Code (Z. 158–161):** Der Satz beweist nur ein einzelnes Beispiel auf `beispielKlein`:
  `kleinveranstaltung beispielKlein ∧ ¬ kleinveranstaltung { beispielKlein with gefaehrdungZuErwarten := true }`.
- **Begründung:** Sowohl Befund als auch Docstring formulieren einen allgemeinen Ausschluss für jede Veranstaltung mit zu erwartender Gefährdung (`∀ v : Veranstaltung, v.gefaehrdungZuErwarten = true → ¬ kleinveranstaltung v`), der Lean-Satz prüft aber nur das eine konkrete Beispiel `beispielKlein`.

### 4. `AustrianLawLean/Fragen/LandesVeranstaltungen.lean` — `frage_stmk_kinderfest_melden` (Z. 34–40)
- **Klasse:** 3
- **Behauptung in Frage und Antwort (Z. 34–37):** „Mein Kinderfest in der Steiermark hat höchstens 250 Gäste, auch gleichzeitig, dauert einen Tag und läuft von 10 bis 20 Uhr. Genügt eine Meldung?“ — „Ja: Das ist eine Kleinveranstaltung (§ 2 Z 9 Stmk. Veranstaltungsgesetz). Die Meldung ist spätestens zwei Wochen vor Beginn zu erstatten (§ 7 Abs 2).“
- **Tatsächliche Aussage im Lean-Code (Z. 38–40):**
  `StmkVAG.Anzeige.verfahren ⟨250, 250, 10, 20, 1, false⟩ = StmkVAG.Anzeige.Verfahren.melden`.
- **Begründung:**
  1. Weder Frage noch Antwort erwähnen die Voraussetzung, dass keine Gefährdung im Sinn des § 4 Abs 2 Z 1 zu erwarten ist; der Term setzt das Pflichtfeld `gefaehrdungZuErwarten` stillschweigend auf `false`. **Gegenbeispiel:** Für `⟨250, 250, 10, 20, 1, true⟩` (alle Angaben aus der Frage unverändert, aber Gefährdung zu erwarten) liefert `StmkVAG.Anzeige.verfahren` `.anzeigen`, die Antwort wäre also „Nein“.
  2. Der Term prüft nur die exakte Zahl `250` statt „höchstens 250“ (`≤ 250`), und der zweite Teil der Antwort („spätestens zwei Wochen vor Beginn“, `frist .melden = some 14`) wird im Term nicht mitbewiesen.

### 5. `AustrianLawLean/Fragen/LandesVeranstaltungen.lean` — `frage_noe_konzert_nicht_gemeinde` (Z. 17–24)
- **Klasse:** 3
- **Behauptung in Frage und Antwort (Z. 17–20):** „Ich organisiere in Niederösterreich ein Konzert mit 3 500 gleichzeitigen Besuchern, das nur in einer Gemeinde stattfindet. Muss ich bei der Gemeinde anmelden?“ — „Nein: Über 3 000 gleichzeitige Besucher ist die Bezirksverwaltungsbehörde zuständig (§ 4 Abs 1 Z 2 lit b NÖ Veranstaltungsgesetz). Bei 3 000 Besuchern genau bliebe es bei der Gemeinde.“
- **Tatsächliche Aussage im Lean-Code (Z. 21–24):**
  `NOeVAG.Anzeige.zustaendigkeit { NOeVAG.Anzeige.beispielBasis with besucherGleichzeitig := 3500 } ≠ NOeVAG.Anzeige.Stelle.gemeinde`.
- **Begründung:** Das „Nein“ auf die Ja/Nein-Frage deckt der Term ab (`≠ .gemeinde`), nicht aber die positive Behauptung der Antwort, dass die Bezirksverwaltungsbehörde zuständig ist (`= .bezirksverwaltungsbehoerde`; die Ungleichung `≠ .gemeinde` ließe auch `.landesregierung` offen). Ebenso wird der Nachsatz zu genau 3 000 Besuchern in diesem Satz nicht mitbewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/KtnVAG/Anzeige.lean` — `antragsfrist_werte` (Z. 125–130)
- **Klasse:** 4
- **Behauptung im Docstring (Z. 125–126):** „§ 15 Abs 1: die Antragsfristen in Tagen, mit der Lesart aus Annahme 1: vierzehn Tage (ij), ein Monat als 28 Tage (defgh), zwei Monate als 56 Tage (abc).“
- **Tatsächliche Aussage im Lean-Code (Z. 127–130):**
  `tageMindest (antragsfrist .ij) = 14 ∧ tageMindest (antragsfrist .defgh) = 28 ∧ tageMindest (antragsfrist .abc) = 56`.
- **Begründung:** Der Satz ist eine reine Definitionsentfaltung von `tageMindest` und `antragsfrist` (per `decide`), ist aber im Docstring nicht als Definitionsentfaltung ausgewiesen — anders als `abc_fristen` (Z. 102–105) in derselben Datei und `fristen_stufen` in `StmkVAG/Anzeige.lean` (Z. 186). Da `antragsfrist_werte` im Dateikopf nicht als eigener Befund verkauft wird, bleibt es eine Klasse-4-Unschärfe.

### 2. `AustrianLawLean/Fragen/LandesVeranstaltungen.lean` — `frage_stmk_fest_anzeigen` (Z. 42–49)
- **Klasse:** 4
- **Behauptung in Frage und Antwort (Z. 42–46):** „Bei meinem Sommerfest in der Steiermark kommen insgesamt 250 Gäste, aber 350 können gleichzeitig dort sein. Genügt wieder eine Meldung?“ — „Nein: … Es ist eine Anzeige spätestens sechs Wochen vor Beginn (§ 8 Abs 2).“
- **Tatsächliche Aussage im Lean-Code (Z. 47–49):**
  `StmkVAG.Anzeige.verfahren ⟨250, 350, 10, 20, 1, false⟩ = StmkVAG.Anzeige.Verfahren.anzeigen`.
- **Begründung:** Das „Nein“ und das Ergebnis `.anzeigen` stimmen überein (und gelten wegen `350 > 300` und `350 ≤ 20000` unabhängig von Uhrzeit, Dauer und Gefährdung). Die in der Antwort zusätzlich genannte Sechs-Wochen-Frist (`frist .anzeigen = some 42`) ist im Term jedoch nicht mitbewiesen.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 5, Klasse 4: 2

---

## Erledigung

* **Klasse 3, Nr. 1 und 2 (NÖ):** behoben, beide Sätze sind jetzt für alle Veranstaltungen bewiesen (`landesregierung_bedingungen`, `musikfestival_landesregierung`).
* **Klasse 3, Nr. 3 (`klein_gefaehrdung`):** behoben, Allaussage mit Beispiel für die Erfüllbarkeit.
* **Klasse 3, Nr. 4 (Kinderfest):** Frage nennt Gefährdung und Gastgewerbe; die Frist verweist auf `frist`. „Höchstens 250“ bleibt der Beispielwert 250.
* **Klasse 3, Nr. 5 (Konzert):** der Satz beweist jetzt `= .bezirksverwaltungsbehoerde`.
* **Klasse 4, Nr. 1:** als Definitionsentfaltung gekennzeichnet.
* **Klasse 4, Nr. 2 (Sommerfest):** Die Antwort lautet jetzt „Offen“ mit beiden Lesarten (die Blindrechnung kam zu keiner eindeutigen Antwort); die Sechs-Wochen-Frist steht im Text mit Verweis auf § 8 Abs 2, nicht im Satz.
