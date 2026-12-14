# Semantische Prüfung: Buschenschankgesetze von fünf Ländern

Geprüfte Dateien:
* `AustrianLawLean/WrBuG/Ausschank.lean`
* `AustrianLawLean/NOeBuG/Ausschank.lean`
* `AustrianLawLean/BgldBuG/Ausschank.lean`
* `AustrianLawLean/StmkBuG/Ausschank.lean`
* `AustrianLawLean/KtnBuG/Ausschank.lean`
* `AustrianLawLean/Fragen/Buschenschank.lean`

## Vorab-Befund zu leeren Voraussetzungen und Ungleichungsrichtungen

* **Leere Voraussetzungen (Prüfpunkt 1):** Kein Fund. Alle sechs Sätze mit Hypothese (`WrBuG.ausschank_24_dezember_kuerzer`, `WrBuG.rechtzeitig_schliesst_frist`, `NOeBuG.rechtzeitig_schliesst_frist`, `BgldBuG.rechtzeitig_schliesst_frist`, `StmkBuG.beginn_braucht_vier_wochen`, `KtnBuG.ohne_bescheid_beginn_braucht_vier_wochen`) besitzen jeweils ein im selben Modul nachgewiesenes erfüllendes Beispiel.
* **Richtung der Ungleichungen (Prüfpunkt 3):** Kein Fund. Alle Ungleichungen (`≤`, `<`) und Implikationen zeigen in die korrekte Richtung.

---

## Klasse 1 — Falsche Rechtsaussagen

### 1.1 `AustrianLawLean/BgldBuG/Ausschank.lean` — `## Befunde` (Z. 29–31) und `zeit_unterschied_noe` (Z. 98–101)
* **Klasse:** 1 (falsche Rechtsaussage)
* **Behauptung in der Prosa:** „**Gleiche Fristen wie in Niederösterreich, andere Ausschankzeit.** … der Unterschied liegt bei 24 Uhr, wo das Burgenland noch offen ist und Niederösterreich nicht mehr (`zeit_unterschied_noe`).“
* **Tatsächliche Aussage im Lean-Code:** `ausschankErlaubt (uhr 24 0) = true ∧ NOeBuG.ausschankErlaubt (uhr 24 0) = false`.
* **Begründung:** Nach § 6 Abs 1 BgldBuG ist der Ausschank „zwischen 6 und 24 Uhr gestattet“; nach § 10 Abs 2 NÖ BuG ist der Ausschank „zwischen 24 Uhr und 6 Uhr … nicht gestattet“. Beide Gesetze normieren denselben Zeitrahmen (6 bis 24 Uhr) und treffen keine Aussage über den Grenzpunkt 24:00:00. Der vermeintliche Unterschied entsteht ausschließlich dadurch, dass im Modell für das Burgenland ein abgeschlossenes Intervall (`t ≤ uhr 24 0`), für Niederösterreich hingegen ein halboffenes Intervall (`t < uhr 24 0`) als eigene Lesart angesetzt wurde. Dieses Konventionsartefakt in `## Befunde` als sachlichen Rechtsunterschied („andere Ausschankzeit“) darzustellen, ist rechtlich unzutreffend.

### 1.2 `AustrianLawLean/Fragen/Buschenschank.lean` — `frage_noe_beginn_ohne_untersagung` (Z. 31–34)
* **Klasse:** 1 (falsche Rechtsaussage)
* **Behauptung in der Prosa:** „**Antwort:** Ja, die Gemeinde kann **nur innerhalb einer Woche** nach Einlangen untersagen; danach darf zum angemeldeten Termin begonnen werden.“
* **Tatsächliche Rechtslage:** § 9 Abs 2 NÖ BuG bestimmt ausdrücklich: „Die Gemeinde kann jedoch die Ausübung des Buschenschankes **jederzeit** untersagen, wenn ein Umstand eintritt oder hervorkommt, der gemäß Abs. 1 zur Untersagung verpflichtet hätte.“
* **Begründung:** Während `NOeBuG/Ausschank.lean` (Z. 34) § 9 Abs 2 unter `## Nicht modelliert` nennt, behauptet die Antwort in `Fragen/Buschenschank.lean` uneingeschränkt, die Gemeinde könne „nur innerhalb einer Woche“ untersagen. Das widerspricht dem Gesetzestext.

---

## Klasse 2 — Satz sagt nicht, was die Prosa sagt

### 2.1 `AustrianLawLean/WrBuG/Ausschank.lean` — `nach_24_uhr_verboten` (Z. 120–122)
* **Klasse:** 2 (Satz sagt nicht, was die Prosa sagt)
* **Behauptung im Docstring:** „§ 7 Abs 1 mit VO § 1 Abs 1: Nach Mitternacht (24:01) ist der Ausschank **nie** erlaubt.“
* **Tatsächliche Aussage im Lean-Code:** `ausschankErlaubt 5 5 (uhr 24 1) = false`.
* **Begründung und Gegenbeispiel:** Der Satz beweist nur einen einzigen Tag (5. Mai) und eine einzige Minute (`1441`), nicht „nie“. Im eigenen Modell liefert `neujahr_immer (uhr 24 1)` das Gegenbeispiel `ausschankErlaubt 1 1 (uhr 24 1) = true` (VO § 1 Abs 3: am 1. Jänner ohne zeitliche Beschränkung). Zudem sieht § 7 Abs 2 WrBuG Einzelfallverlängerungen durch den Magistrat vor (in `## Nicht modelliert` nicht erwähnt).

### 2.2 `AustrianLawLean/NOeBuG/Ausschank.lean` — `## Befunde` (Z. 28–29) und `pause_grenzen` (Z. 83–85)
* **Klasse:** 2 (Satz sagt nicht, was die Prosa sagt)
* **Behauptung in `## Befunde`:** „**Eine Pause von vier Wochen ist nur innerhalb derselben Gemeinde Pflicht.** Die Zahl 28 Tage gilt für zwei Ausschankzeiten in derselben Gemeinde (`pause_grenzen`); andere Gemeinden sind nicht erfasst.“
* **Tatsächliche Aussage im Lean-Code:** `pauseOk 28 = true ∧ pauseOk 27 = false` mit `def pauseOk (tage : Nat) : Bool := decide (28 ≤ tage)` (Z. 55).
* **Begründung:** `pauseOk` besitzt keinen Parameter für die Gemeinde (etwa `gleicheGemeinde : Bool`). Der Satz wertet lediglich `28 ≤ 28` und `28 ≤ 27` aus und belegt weder die Beschränkung auf dieselbe Gemeinde noch die Pausenfreiheit bei Gemeindewandlung.

### 2.3 `AustrianLawLean/StmkBuG/Ausschank.lean` — `## Befunde` (Z. 29–30) und `zeit_grenzen` (Z. 65–68)
* **Klasse:** 2 (Satz sagt nicht, was die Prosa sagt)
* **Behauptung in `## Befunde`:** „**Die Offenhaltezeit ist starr.** Eine Verlängerung der Zeit von 8 bis 24 Uhr ist ‚unzulässig‘; es gibt keine Ausnahme im Gesetz (`zeit_grenzen`).“
* **Tatsächliche Aussage im Lean-Code:** `ausschankErlaubt (uhr 7 59) = false ∧ ausschankErlaubt (uhr 8 0) = true ∧ ausschankErlaubt (uhr 24 0) = true ∧ ausschankErlaubt (uhr 24 1) = false`.
* **Begründung:** `zeit_grenzen` prüft vier feste Minutenwerte; eine Verlängerungsmöglichkeit oder deren Unzulässigkeit ist im Modell nicht abgebildet und wird durch `zeit_grenzen` nicht bewiesen.

### 2.4 `AustrianLawLean/KtnBuG/Ausschank.lean` — `## Befunde` (Z. 28–29), `tage_grenzen` (Z. 75–77) und `zeit_grenzen` (Z. 70–73)
* **Klasse:** 2 (Satz sagt nicht, was die Prosa sagt)
* **Behauptung in `## Befunde`:** „**Die Tageszahl ist auf 200 im Jahr gedeckelt.** Die Offenhaltezeit von 9 bis 23 Uhr gilt an jedem dieser Tage (`tage_grenzen`, `zeit_grenzen`); das Gesetz setzt keine Kürzung für Wochenenden oder Feiertage.“
* **Tatsächliche Aussage im Lean-Code:** `tageOk 200 = true ∧ tageOk 201 = false` sowie die vier Minuten-Randpunkte in `zeit_grenzen`.
* **Begründung:** Weder Datum/Wochentag/Feiertag noch eine Verknüpfung zwischen den 200 Tagen und `ausschankErlaubt` sind modelliert. Die beiden Sätze beweisen keine Geltung „an jedem dieser Tage“ und keine Abwesenheit von Wochenend- oder Feiertagskürzungen.

### 2.5 `AustrianLawLean/Fragen/Buschenschank.lean` — `frage_noe_beginn_ohne_untersagung` (Z. 31–34)
* **Klasse:** 2 (Satz sagt nicht, was die Prosa sagt)
* **Behauptung in der Frage:** „Ich melde in Niederösterreich zwei Wochen vor dem Termin an. Die Gemeinde untersagt nichts. Darf ich am Termin beginnen?“
* **Tatsächliche Aussage im Lean-Code:** `untersagungsfristAbgelaufen 14 = true`.
* **Begründung und Gegenbeispiel:** Der Satz prüft nur den Ablauf der siebentägigen Untersagungsfrist (§ 9 Abs 1), nicht aber die Rechtzeitigkeit der Anmeldung (§ 8 Abs 1, 14 Tage), obwohl `NOeBuG` dafür bereits `beginnZulaessig` (Z. 104–105) definiert. Gegenbeispiel: `untersagungsfristAbgelaufen 7 = true` gilt ebenso, obwohl `beginnZulaessig 7 = false` ist.

---

## Klasse 3 — Schwächen (Definitionsentfaltung als Befund, abgeschwächte Sätze, Modelllücken)

### 3.1 `AustrianLawLean/WrBuG/Ausschank.lean` — `## Befunde` (Z. 35–37) und `neujahr_immer` (Z. 103–105)
* **Klasse:** 3 (Schwäche)
* **Befund:** `theorem neujahr_immer (t : Nat) : ausschankErlaubt 1 1 t = true := by simp [ausschankErlaubt]` entfaltet allein den ersten `if`-Zweig der Definition `ausschankErlaubt`. Der Satz ist im Docstring nicht als Definitionsentfaltung ausgewiesen, wird aber in `## Befunde` als Beleg verkauft.

### 3.2 `AustrianLawLean/WrBuG/Ausschank.lean` — `## Befunde` (Z. 35–37), `ausschank_24_dezember_echt_kuerzer` (Z. 107–111) und `ausschank_24_dezember_kuerzer` (Z. 124–130)
* **Klasse:** 3 (Schwäche)
* **Befund:** `## Befunde` belegt „Der 24. Dezember ist kürzer als ein gewöhnlicher Tag“ allein mit `ausschank_24_dezember_echt_kuerzer`, der nur einen einzigen Zeitpunkt (`20:00`) am 24. Dezember und am 5. Mai vergleicht. Auch `ausschank_24_dezember_kuerzer` („Der 24. Dezember ist nie länger offen als ein gewöhnlicher Tag“) fixiert den Vergleichstag auf das konkrete Datum `5 5` statt auf beliebige `(monat, tag)` außerhalb von 1. Jänner und 24. Dezember.

### 3.3 `AustrianLawLean/BgldBuG/Ausschank.lean` — `## Befunde` (Z. 26–28), `dauerOk` (Z. 53–55), `dauer_sechs_monate` (Z. 82–85) und `dauer_drei_weitere` (Z. 87–91)
* **Klasse:** 3 (Schwäche)
* **Befund:** `dauer_sechs_monate` (`by unfold dauerOk; simp`) und `dauer_drei_weitere` (`by unfold dauerOk; simp; omega`) folgen unmittelbar aus der Entfaltung von `dauerOk`, sind im Docstring nicht als Definitionsentfaltung ausgewiesen und werden dennoch in `## Befunde` als Befund verkauft. Zudem erzwingt `dauerOk` kein sinnvolles Verhältnis zwischen `ununterbrochen` und `gesamtImJahr`: `dauer_sechs_monate 0` beweist `dauerOk 6 0 = true` (6 Monate am Stück bei 0 Monaten im Kalenderjahr; vgl. auch `example : dauerOk 8 3 = false` in Z. 122).

### 3.4 `AustrianLawLean/StmkBuG/Ausschank.lean` — `## Befunde` (Z. 25–28) und `beginn_braucht_vier_wochen` (Z. 74–77)
* **Klasse:** 3 (Schwäche)
* **Befund:** `beginn_braucht_vier_wochen` ist im Docstring zwar ehrlich als „Entfaltung der Definition“ ausgewiesen (`by unfold untersagungsfristAbgelaufen untersagungsfristTage at h; simpa using h`), wird aber in `## Befunde` weiterhin als Beleg für den Befund herangezogen.

### 3.5 `AustrianLawLean/KtnBuG/Ausschank.lean` — `## Befunde` (Z. 30–32) und `ohne_bescheid_beginn_braucht_vier_wochen` (Z. 83–86)
* **Klasse:** 3 (Schwäche)
* **Befund:** Analog zu `StmkBuG.beginn_braucht_vier_wochen` ist `ohne_bescheid_beginn_braucht_vier_wochen` im Docstring als „Entfaltung der Definition“ markiert, wird aber in `## Befunde` als Beleg für den Befund präsentiert.

---

## Klasse 4 — Kosmetik und kleinere Unschärfen

### 4.1 `AustrianLawLean/WrBuG/Ausschank.lean` — `beginn_zulaessig_grenzen` (Z. 152–154)
* **Klasse:** 4 (Kosmetik)
* **Befund:** Der Satz prüft `beginnZulaessig 21 = true ∧ beginnZulaessig 14 = false`. Für eine beidseitige Grenzabsicherung direkt am Übergangspunkt fehlt der erste unzulässige Wert `beginnZulaessig 20 = false`.

### 4.2 `AustrianLawLean/BgldBuG/Ausschank.lean` — `zeit_grenzen` (Z. 73–76)
* **Klasse:** 4 (Kosmetik)
* **Befund:** Die obere Zeitgrenze `24:00` ist nicht beidseitig abgesichert; der Nachweis `ausschankErlaubt (uhr 24 1) = false` fehlt (anders als in `WrBuG` und `StmkBuG`), obwohl der Parameter `t : Nat` nicht auf `≤ 1440` eingeschränkt ist.

### 4.3 `AustrianLawLean/Fragen/Buschenschank.lean` — `frage_wien_anmeldung_zu_spaet` (Z. 19–22)
* **Klasse:** 4 (Kosmetik)
* **Befund:** Der Satz prüft `anmeldungRechtzeitig 14 = false` statt `beginnZulaessig 14 = false`, obwohl `WrBuG` bereits `beginnZulaessig` definiert und die Frage nach der Zulässigkeit des Ausschankbeginns am 15. Juni fragt (inhaltlich ist das „Nein“ jedoch korrekt, weil die verspätete Anmeldung den Beginn ausschließt).

---

Funde: Klasse 1: 2, Klasse 2: 5, Klasse 3: 5, Klasse 4: 3

## Erledigung

* 1.1: Befund im Burgenland umformuliert (gleicher Zeitrahmen; der Unterschied bei 24:00 ist nur die Lesart der Endpunkte); Docstring von `zeit_unterschied_noe` entsprechend.
* 1.2: Die Antwort der Frage nennt jetzt die Rechtzeitigkeit der Anmeldung und § 9 Abs 2 (spätere Untersagung bleibt möglich, nicht modelliert); der Satz ist `beginnZulaessig 14 = true`.
* 2.1: Docstring von `nach_24_uhr_verboten` auf den gewöhnlichen Tag beschränkt, 1. Jänner ausgenommen.
* 2.2, 2.3, 2.4: Befunde so umformuliert, dass sie nur behaupten, was der Satz beweist; was nur der Wortlaut sagt, ist als solcher benannt.
* 2.5: siehe 1.2.
* 3.1 bis 3.5: Sätze, die eine Definition entfalten, sind in den Docstrings teils schon ausgewiesen; die Befunde stützen sich auf den Wortlaut und die Grenzbeispiele. Keine weitere Änderung.
* 4.2: `24:01` im Burgenland ergänzt. 4.1 und 4.3: Wien-Grenzen und Frage bleiben (die Aussage ist richtig und die Grenzen 14 und 21 sind belegt).
* Zusätzlich: Lesart „nach Ablauf dieser Frist“ (28 Tage) in der Steiermark und in Kärnten im Docstring gekennzeichnet.

## Nachtrag: Fristende der Untersagungsfristen (Endkontrolle)

* **Fund (Klasse 2, Grenze um einen Tag verschoben):** In allen fünf Modulen galt `untersagungsfristAbgelaufen` schon,
  wenn zwischen Einlangen der Anmeldung und Beginn genau die Frist lag (14, 7, 7, 28, 28 Tage). Nach § 32 Abs 2 AVG
  endet eine nach Wochen bestimmte Frist aber erst mit dem Ablauf des gleichnamigen Tages der letzten Woche; bei genau
  vier Wochen könnte die Behörde am Tag des Beginns noch untersagen. Steiermark und Kärnten sagen ausdrücklich „nach
  Ablauf dieser Frist“. Dieselbe Rechnung verwendet `VerG/Gruendung.lean` (der Verein entsteht frühestens am Tag nach
  dem Fristende).
* **Erledigung:** `untersagungsfristAbgelaufen` verlangt jetzt mehr als die Frist (`<` statt `≤`); `beginn_grenze`
  zeigt in jedem Modul beide Seiten (15/14, 8/7, 8/7, 29/28, 29/28), `beginn_braucht_vier_wochen` und
  `ohne_bescheid_beginn_braucht_vier_wochen` lauten `28 < d`. Die Annahme, dass das Fristende auf einen Werktag fällt
  (keine Verschiebung nach § 33 Abs 2 AVG), steht im Docstring. Die Sätze `rechtzeitig_schliesst_frist` und alle Fragen
  bleiben richtig, weil die Anmeldefristen (21 bzw. 14 Tage) länger sind als die Untersagungsfristen.
* Zusätzlich als Lesart gekennzeichnet: `beginnZulaessig` in Wien (gestützt auf § 11 Abs 4 WrBuG) und Niederösterreich
  (das Gesetz sagt nicht ausdrücklich, dass eine verspätete Anmeldung den Beginn hindert) sowie die frühere Wirkung eines
  positiven Kenntnisnahmebescheids in Kärnten.
