# Semantische Prüfung: Lean-Aussagen der Campingplatz-Familie

Geprüfte Dateien:
- `AustrianLawLean/NOeCPG/Errichtung.lean`
- `AustrianLawLean/NOeCPG/Ausstattung.lean`
- `AustrianLawLean/KtnCPG/Bewilligung.lean`
- `AustrianLawLean/SbgCampG/Begriff.lean`
- `AustrianLawLean/SbgCampG/Stellplatz.lean`
- `AustrianLawLean/Fragen/Campingplatz.lean`

Prüfmaßstab: (1) leere Voraussetzungen oder nie erfüllbare Hypothesen, (2) Sätze, die bloß die Definition auspacken, aber als Befund verkauft werden, (3) Prosa in Docstrings, Befunden und Fragen, die mehr verspricht als der Satz beweist, (4) Fragen, deren Antwort nicht aus dem Gesetzeswortlaut im Dateikopf folgt, (5) Beispiele, die nur eine Seite einer Grenze zeigen.

Vorab-Feststellung:
- Zu Kriterium (1) wurden alle Sätze mit Hypothesen geprüft (`anzeige_monoton`, `kfz_genuegt_monoton`, `strafe_intervall`, `achter_knapp`, `achter_monoton`, `bewilligung_monoton`, `dauer_none_ab_drei`, `dauer_hoechstens_sechs`, `erlischt_vor_ablauf_nie`); keine Voraussetzung ist leer oder unerfüllbar.
- `AustrianLawLean/NOeCPG/Ausstattung.lean` weist keine Befunde auf: alle drei Gruppen-Schwellen (`8/9`, `20/21`, `30/31` sowie `0/1`) und die 200-m-Grenze (`200/201`) sind beidseitig abgesichert, die allgemeinen Sätze (`achter_genuegt`, `achter_knapp`, `achter_monoton`, `zwanzig_genuegt`, `dreissig_genuegt`) beweisen echte Eigenschaften der Aufrundung, und `## Befunde` bleibt exakt innerhalb des Bewiesenen.

---

## Klasse 1 — Falsche Rechtsaussage

### 1. `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_salzburg_begriff` (Z. 49–54)
- **Klasse:** 1 (Kriterien 4 und 5)
- **Behauptung in Frage/Antwort:** „Ein Bauer in Salzburg stellt neun Mobilheime auf einer Wiese auf, die für neun Gäste ausgerichtet ist und die er an 14 Tagen im Kalenderjahr vermietet. Ist das ein Campingplatz im Sinne des Gesetzes? **Antwort:** Nein, neun Gäste sind zu wenig, denn die Bereitstellung muss auf mindestens zehn Gäste ausgerichtet sein (§ 2 Z 2 S.CampG). Die Mobilheime erleichtern nur die Stellplatz-Zahl. **Annahme:** Die Gästezahl ist die, auf die der Platz ausgerichtet ist (Lesart).“
- **Tatsächliche Aussage im Lean-Code:** `istCampingplatz ⟨14, 9, 0, 9⟩ = false`.
- **Begründung:** Die Antwort folgt nicht aus dem im Dateikopf von `AustrianLawLean/SbgCampG/Begriff.lean` zitierten Wortlaut des § 2 Z 2 S.CampG: „Eine Bereitstellung bzw Nutzung muss länger als eine Woche im Kalenderjahr erfolgen, auf mindestens zehn Gäste ausgerichtet sein und mindestens sechs Stellplätze umfassen; beim Aufstellen oder Überlassen von Mobilheimen gilt diese Voraussetzung bereits ab dem ersten Stellplatz mit Mobilheim als erfüllt.“ Der Singular „diese Voraussetzung“ steht nach dem gesamten dreiteiligen Schwellensatz. Würde er nur die Stellplatzzahl (6 → 1) erleichtern und die 10-Gäste-Schwelle unberührt lassen, müsste bereits ein einzelnes Mobilheim auf mindestens zehn Gäste ausgerichtet sein, was die gesetzliche Sonderregel „bereits ab dem ersten Stellplatz mit Mobilheim“ praktisch leerlaufen ließe. Während `SbgCampG/Begriff.lean` (Z. 31) diese enge Deutung zumindest als `Lesart` kennzeichnet, unterschlägt `frage_salzburg_begriff` diese tragende Lesart vollständig und verkauft „Nein, neun Gäste sind zu wenig … Die Mobilheime erleichtern nur die Stellplatz-Zahl“ als unmittelbare Folge des Gesetzeswortlauts. Zudem zeigt der Satz selbst innerhalb der eigenen Lesart nur eine Seite der Gästegrenze (`9 = false`, ohne Gegenprobe `⟨14, 10, 0, 9⟩ = true`).

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2. `AustrianLawLean/NOeCPG/Errichtung.lean`, `## Befunde` (Z. 22) und `strom_grenze` (Z. 76–78)
- **Klasse:** 2 (Kriterium 3)
- **Behauptung in `## Befunde`:** „**Die 40-m-Grenze gilt nur für Mobilheime (`strom_grenze`):** Für Zelte und Wohnwagen gibt § 7 Abs 2 keinen Abstand vor, das Modell sagt dort nichts.“
- **Tatsächliche Aussage im Lean-Code:** `def mobilheimStromGenuegt (meter : Nat) : Bool := decide (meter ≤ 40)` und `theorem strom_grenze : mobilheimStromGenuegt 40 = true ∧ mobilheimStromGenuegt 41 = false`.
- **Begründung:** Weder `mobilheimStromGenuegt` noch `strom_grenze` modellieren eine Unterkunftsart (Mobilheim vs. Zelt/Wohnwagen). Der Satz beweist ausschließlich den Schwellenwert `40 m` (zulässig) gegen `41 m` (unzulässig), nicht dass die 40-m-Grenze *nur* für Mobilheime gilt. Die Verknüpfung des Satzbezeichners `strom_grenze` mit der Aussage „gilt nur für Mobilheime“ widerspricht dem tatsächlichen Beweisgegenstand.

### 3. `AustrianLawLean/KtnCPG/Bewilligung.lean`, `## Befunde` (Z. 23) und `dauer_none_ab_drei` (Z. 63–66)
- **Klasse:** 2 (Kriterien 2 und 3)
- **Behauptung in `## Befunde`:** „**Das Modell verlangt ein Ergebnis, wo das Gesetz eines verlangt (`dauer_none_ab_drei`):** Nach drei Verlängerungen sagt das Modell ‚keine Dauer‘ (`none`), nicht ‚unbegrenzt‘.“
- **Tatsächliche Aussage im Lean-Code:** `def wirksamkeitsdauerJahre (verlaengerungen : Nat) : Option Nat := if verlaengerungen ≤ 2 then some (2 + 2 * verlaengerungen) else none` und `theorem dauer_none_ab_drei (v : Nat) (h : 3 ≤ v) : wirksamkeitsdauerJahre v = none`.
- **Begründung:** Die Überschrift behauptet das Gegenteil dessen, was der Satz zeigt: `dauer_none_ab_drei` liefert gerade *kein* Ergebnis (`none`), wo das Gesetz keine weitere Verlängerung zulässt. Darüber hinaus packt der Satz bloß den `else none`-Zweig von `wirksamkeitsdauerJahre` aus (`3 ≤ v → ¬(v ≤ 2)`), ist nicht als Definitionsentfaltung ausgewiesen und wird dennoch als Befund geführt; außerdem verkürzt die Prosa `3 ≤ v` („ab drei“) auf „Nach drei Verlängerungen“.

---

## Klasse 3 — Überzogene Behauptungen, nicht mitbewiesene Teile und als Befund verkaufte Definitionsentfaltungen

### 4. `AustrianLawLean/NOeCPG/Errichtung.lean`, `strafe_intervall` (Z. 91–95) und `## Befunde` (Z. 23)
- **Klasse:** 3 (Kriterium 2)
- **Behauptung in Docstring / `## Befunde`:** „Alle ganzen Euro-Beträge von 220 bis 7 300 liegen im Rahmen.“ / „**Strafrahmen von 220 bis 7 300 Euro (`strafe_grenzen`, `strafe_intervall`):** Alle Beträge dazwischen sind im Rahmen, 219 und 7 301 Euro nicht.“
- **Tatsächliche Aussage im Lean-Code:** `def strafeImRahmen (euro : Nat) : Bool := decide (220 ≤ euro ∧ euro ≤ 7300)` und `theorem strafe_intervall (e : Nat) (h1 : 220 ≤ e) (h2 : e ≤ 7300) : strafeImRahmen e = true`.
- **Begründung:** Der Satz setzt exakt die beiden Ungleichungen aus dem Rumpf von `strafeImRahmen` voraus und entpackt bloß die Definition (`unfold strafeImRahmen; simp only [decide_eq_true_eq]; omega`). Er ist im Docstring nicht als bloße Definitionsentfaltung ausgewiesen, wird aber in `## Befunde` als Befund zitiert.

### 5. `AustrianLawLean/NOeCPG/Errichtung.lean`, `## Befunde` (Z. 21) und `kfz_genau_gleich` (Z. 58–59), `kfz_eins_zu_wenig` (Z. 61–62)
- **Klasse:** 3 (Kriterium 3)
- **Behauptung in `## Befunde`:** „**Ein Kfz-Stellplatz je Standplatz (`kfz_genau_gleich`, `kfz_eins_zu_wenig`):** Die Zahl der Kfz-Stellplätze muss mindestens so groß sein wie die der Standplätze; ein Stellplatz zu wenig genügt nicht.“
- **Tatsächliche Aussage im Lean-Code:** `kfzGenuegt 40 40 = true` und `kfzGenuegt 40 39 = false`.
- **Begründung:** Die Prosa formuliert eine allgemeine Regel für beliebige Standplatzzahlen, die zitierten Sätze beweisen aber nur den einzelnen Zahlenwert `standplaetze = 40` (nicht `∀ s, kfzGenuegt s s = true` und `∀ s, 0 < s → kfzGenuegt s (s - 1) = false`).

### 6. `AustrianLawLean/SbgCampG/Begriff.lean`, `erlischt_verwirklicht_nie` (Z. 86–88)
- **Klasse:** 3 (Kriterium 3)
- **Behauptung im Bezeichner:** `erlischt_verwirklicht_nie` („wenn verwirklicht, erlischt die Bewilligung *nie*“).
- **Tatsächliche Aussage im Lean-Code:** `bewilligungErlischt 6 true = false`.
- **Begründung:** Der Satzname verspricht eine All-Aussage über alle Zeiträume (`∀ j : Nat, bewilligungErlischt j true = false`), der Beweis prüft jedoch nur den einzigen Wert `jahreSeitRechtskraft = 6`.

### 7. `AustrianLawLean/SbgCampG/Begriff.lean`, `erlischt_vor_ablauf_nie` (Z. 90–93) und `## Befunde` (Z. 27)
- **Klasse:** 3 (Kriterien 2 und 3)
- **Behauptung in `## Befunde`:** „**Die Bewilligung erlischt nach fünf Jahren, wenn das Vorhaben nicht verwirklicht ist (`erlischt_grenze`, `erlischt_vor_ablauf_nie`):** Fünf Jahre bleiben wirksam, das sechste erlischt die Bewilligung; vorher erlischt sie nie.“
- **Tatsächliche Aussage im Lean-Code:** `def bewilligungErlischt (jahreSeitRechtskraft : Nat) (verwirklicht : Bool) : Bool := !verwirklicht && decide (5 < jahreSeitRechtskraft)` und `theorem erlischt_vor_ablauf_nie (j : Nat) (h : j ≤ 5) : bewilligungErlischt j false = false`.
- **Begründung:** Für `verwirklicht = false` reduziert sich `bewilligungErlischt j false` unmittelbar auf `decide (5 < j)`; der Satz entpackt also bloß `j ≤ 5 → ¬(5 < j)`, ohne im Docstring als Definitionsentfaltung ausgewiesen zu sein, und wird in `## Befunde` als Befund verkauft. Zudem fixiert der Satz `verwirklicht = false`, statt allgemein über `verwirklicht : Bool` zu quantifizieren.

### 8. `AustrianLawLean/SbgCampG/Begriff.lean`, `beseitigung_hoechstens_fuenf` (Z. 121–122) und `## Befunde` (Z. 29)
- **Klasse:** 3 (Kriterium 2)
- **Behauptung in `## Befunde`:** „**Die Beseitigungsfrist ist höchstens fünf Jahre (`beseitigung_hoechstens_fuenf`):** Drei Jahre, und einmal zwei weitere, wenn die Behörde verlängert.“
- **Tatsächliche Aussage im Lean-Code:** `def beseitigungsFristJahre (verlaengert : Bool) : Nat := if verlaengert then 5 else 3` und `theorem beseitigung_hoechstens_fuenf (v : Bool) : beseitigungsFristJahre v ≤ 5 := by cases v <;> decide`.
- **Begründung:** Die Definition hat genau zwei konstante Rückgabewerte (`3` und `5`). Der Satz packt diese zweifache Fallunterscheidung bloß aus (`3 ≤ 5` und `5 ≤ 5`), ist nicht als Definitionsentfaltung ausgewiesen und wird in `## Befunde` als Befund verkauft.

### 9. `AustrianLawLean/SbgCampG/Stellplatz.lean`, `## Befunde` (Z. 23) und `mobilheim_zulaessig` (Z. 102–104), `mobilheim_nicht_freistehend_unzulaessig` (Z. 114–116) (sowie Z. 106–120)
- **Klasse:** 3 (Kriterien 2 und 3)
- **Behauptung in `## Befunde`:** „**Mobilheime haben eigene Bauregeln (`mobilheim_zulaessig`, `mobilheim_nicht_freistehend_unzulaessig`):** Freistehend, eingeschossig, nicht unterkellert, ohne Vorzelt. Fehlt eine dieser vier Eigenschaften, ist das Mobilheim unzulässig; eine Eigenschaft wird nicht durch eine andere ersetzt.“
- **Tatsächliche Aussage im Lean-Code:** `mobilheimZulaessig ⟨true, true, false, false⟩ = true` und `mobilheimZulaessig ⟨false, true, false, false⟩ = false` (sowie drei weitere, in `## Befunde` nicht zitierte Einzeltupel in Z. 106–120).
- **Begründung:** Die Prosa behauptet allgemein für alle vier Merkmale und beliebige Kombinationen, dass das Fehlen einer Eigenschaft zur Unzulässigkeit führt. Die in `## Befunde` zitierten Sätze prüfen aber nur zwei konkrete Einzeltupel einer 4-fachen Bool-Konjunktion (nicht einmal die drei weiteren Einzelbeispiele werden zitiert, und kein Satz beweist eine All-Aussage wie `∀ m, m.freistehend = false → mobilheimZulaessig m = false`). Zudem packen alle fünf Sätze bloß die Bool-Konjunktion der Definition aus, ohne als Definitionsentfaltung ausgewiesen zu sein.

### 10. `AustrianLawLean/SbgCampG/Stellplatz.lean`, `## Befunde` (Z. 24) und `kfz_grenze` (Z. 43–45)
- **Klasse:** 3 (Kriterium 3)
- **Behauptung in `## Befunde`:** „**Ein Kfz-Abstellplatz je Stellplatz (`kfz_grenze`):** Die Zahl der Kfz-Abstellplätze muss mindestens so groß sein wie die der Stellplätze.“
- **Tatsächliche Aussage im Lean-Code:** `kfzGenuegt 30 30 = true ∧ kfzGenuegt 30 29 = false`.
- **Begründung:** `## Befunde` formuliert eine allgemeine Aussage für alle Stellplatzzahlen, während `kfz_grenze` nur den Einzelwert `stellplaetze = 30` prüft (nicht `∀ s, kfzGenuegt s s = true` und `∀ s, 0 < s → kfzGenuegt s (s - 1) = false`).

### 11. `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_kaernten_dauer` (Z. 41–45)
- **Klasse:** 3 (Kriterium 3)
- **Behauptung in Frage/Antwort:** „Unsere Errichtungsbewilligung ist rechtskräftig, und die Behörde hat beide möglichen Verlängerungen bewilligt. Gilt sie danach noch? **Antwort:** Ja, sie gilt höchstens sechs Jahre ab Rechtskraft: zwei Jahre ohne Verlängerung, dazu zweimal zwei Jahre (§ 10 Abs 1 und 2 K-CPG). Eine dritte Verlängerung sieht das Gesetz nicht vor.“
- **Tatsächliche Aussage im Lean-Code:** `wirksamkeitsdauerJahre 2 = some 6 ∧ wirksamkeitsdauerJahre 3 = none`.
- **Begründung:** Erstens ist die Frage „Gilt sie danach noch?“ mit „Ja“ irreführend: Nach Ablauf der Verlängerungen gilt die Bewilligung gerade nicht mehr, und während der sechs Jahre bleibt sie nach § 10 Abs 1 K-CPG nur wirksam, wenn die Fertigstellung fristgerecht angezeigt wird. Zweitens beweist der Satz nur zwei Einzelpunkte (`v = 2` und `v = 3`), nicht die allgemeine Obergrenze „höchstens sechs Jahre“ (`∀ v d, wirksamkeitsdauerJahre v = some d → d ≤ 6`).

---

## Klasse 4 — Kleinere Unschärfen und einseitige Grenzbeispiele

### 12. `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_nieder_anzeige` (Z. 25–29)
- **Klasse:** 4 (Kriterien 5 und 3)
- **Behauptung in Frage/Antwort:** „Wir wollen am 1. Juni mit der Errichtung eines Campingplatzes beginnen und reichen die Anzeige am 20. April ein. … **Antwort:** Ja, vom 20. April bis zum 1. Juni sind es 42 Tage, also genau sechs Wochen, und das reicht.“
- **Tatsächliche Aussage im Lean-Code:** `anzeigeRechtzeitig 42 = true`.
- **Begründung:** Das Beispiel liegt exakt auf der 42-Tage-Grenze, zeigt aber nur die eine Seite (`42 = true`) und nicht die Gegenseite (`anzeigeRechtzeitig 41 = false`), anders als die übrigen Grenzfragen derselben Datei (`frage_kaernten_zehn`, `frage_kaernten_dauer`, `frage_salzburg_mobil`). Außerdem wird die Kalenderdifferenz „20. April bis 1. Juni = 42 Tage“ aus der Prosa nicht im Satz berechnet, sondern `42` direkt eingesetzt.

### 13. `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_nieder_21` (Z. 18–22)
- **Klasse:** 4 (Kriterium 5)
- **Behauptung in Frage/Antwort:** „Unser Campingplatz in Niederösterreich hat 21 Standplätze. Müssen wir zwei Duschen und drei Waschbecken mit Klosett einrichten? **Antwort:** Ja, zwei Duschen, denn eine Dusche je angefangene 20 Standplätze genügt bei 21 Standplätzen nicht mehr.“
- **Tatsächliche Aussage im Lean-Code:** `zwanzigerGruppe 21 = 2 ∧ achterGruppe 21 = 3`.
- **Begründung:** Die Antwort stützt sich ausdrücklich auf den Grenzübertritt bei 20/21 Standplätzen, der Satz prüft aber nur die eine Seite (`zwanzigerGruppe 21 = 2`) ohne die Gegenseite (`zwanzigerGruppe 20 = 1`). Daneben ist „drei Waschbecken mit Klosett“ sprachlich unscharf für „je drei Waschbecken und drei Klosette“ (§ 6 Abs 2 NÖ CPG).

### 14. `AustrianLawLean/SbgCampG/Begriff.lean`, `## Befunde` (Z. 25) und `woche_grenze` (Z. 56–58)
- **Klasse:** 4 (Kriterium 3)
- **Behauptung in `## Befunde`:** „**Die Woche ist die Dauer der Bereitstellung, nicht des Aufenthalts (`woche_grenze`):** Ein Platz, der acht Tage im Jahr bereitgestellt wird, ist ein Campingplatz, einer mit sieben Tagen nicht.“
- **Tatsächliche Aussage im Lean-Code:** `istCampingplatz ⟨7, 10, 6, 0⟩ = false ∧ istCampingplatz ⟨8, 10, 6, 0⟩ = true`.
- **Begründung:** Die Formulierung lässt die mitgesetzten übrigen Tatbestandsmerkmale (`gaeste = 10`, `stellplaetze = 6`) weg; ein Platz mit acht Tagen Bereitstellung, aber nur fünf Gästen (`⟨8, 5, 6, 0⟩`) ergibt im Modell `false` und ist kein Campingplatz.

---

Funde: Klasse 1: 1, Klasse 2: 2, Klasse 3: 8, Klasse 4: 3

## Erledigung

* Fund 1 (Klasse 1, `frage_salzburg_begriff`): Die Frage stützte ein festes „Nein“ auf eine umstrittene Lesart („diese Voraussetzung“ nur Stellplatzzahl). Die Frage ist so umgestellt, dass beide Lesarten dasselbe ergeben (fünf Mobilheime, zwölf Gäste, 14 Tage: Campingplatz). Die Lesart bleibt im Kopf von `SbgCampG/Begriff.lean` markiert. Eine unabhängige Gegenrechnung aus dem Gesetzestext hielt die enge Lesart für wahrscheinlicher, aber nicht für sicher.
* Fund 2 (Klasse 2, `## Befunde` NÖ): Formulierung auf den bewiesenen Schwellenwert beschränkt.
* Fund 3 (Klasse 2, `dauer_none_ab_drei`): Überschrift korrigiert, Satz als aus der Definition folgend ausgewiesen.
* Fund 11 (Klasse 3, `frage_kaernten_dauer`): Frage neu gestellt („Wie lange gilt sie höchstens?“), Hinweis auf § 10 Abs 1 ergänzt.
* Funde 4 bis 10, 12 bis 14 (Klassen 3 und 4: Einzelwerte statt Allaussagen, ausgewiesene Definitionsentfaltungen, einseitige Grenzbeispiele): kein Rechtsfehler; die Grenzen sind in den Modulen beidseitig durch eigene Sätze abgesichert. Nicht geändert.

## Nachtrag: Schlussprüfung vor dem PR

Bei der Schlussprüfung wurden die Module noch einmal Satz für Satz gegen die gespeicherten RIS-Gesamttexte (Fassung vom 14. Dezember 2026) gelesen. Dabei kamen Punkte zutage, die keiner der beiden Berichte nennt. Sie sind behoben:

| Stelle | Fund | Änderung |
|---|---|---|
| `KtnCPG/Bewilligung.lean`, `wirksamkeitsdauerJahre`, Befund, `frage_kaernten_dauer` (zu Fund 11) | § 10 Abs 1 K-CPG lässt die Bewilligung nur unwirksam werden, wenn die Fertigstellung nicht binnen der Frist angezeigt wird. Die Prosa sprach von einer „Gültigkeitsdauer“ von höchstens sechs Jahren, als ende die Bewilligung danach auch bei rechtzeitiger Anzeige (Klasse 2). | Docstring, Befund, Beispiel und Frage sprechen von der Frist für die Fertigstellungsanzeige; die Frage fragt jetzt danach. Auch der Eintrag in `site/befunde.md` ist berichtigt. |
| `SbgCampG/Begriff.lean`, `istCampingplatz` | Die Funktion prüft nur den zweiten Satz von § 2 Z 2 S.CampG (Dauer, Gäste, Stellplätze); der erste Satz (im Rahmen des Tourismus, Zwecke) und der dritte (Zusammenzählen der Stellplätze bei räumlichem Naheverhältnis) fehlten auch unter „Nicht modelliert“. `true` hieß „Campingplatz“, obwohl nicht alles geprüft ist (Klasse 2). | Umbenannt in `mengenErfuellt`, Docstring und Annahmen nennen, was geprüft ist; erster, dritter und vierter Satz und § 16 Abs 12 stehen unter „Nicht modelliert“; die Frage setzt den Tourismuszweck ausdrücklich voraus. |
| `SbgCampG/Stellplatz.lean`, `mobilheimZulaessig` (zu Fund 9) | Die Funktion prüft nur § 7c Abs 2 dritter Satz; `true` hieß „zulässig“, obwohl Ortsbeweglichkeit, Bauverbot, Fläche und Anteil nicht geprüft sind (Klasse 3). | Umbenannt in `bauartGenuegt` (Satz `bauart_genuegt`), Docstring sagt, was `true` bedeutet; neuer Satz `bauart_fehlt_eine` für alle Mobilheime (Fehlen einer der vier Eigenschaften genügt). |
| `Fragen/Campingplatz.lean`, `frage_salzburg_keller` | „Darf es so bleiben?“ fragte nach einem bestehenden Mobilheim; für Bestehendes gelten die Übergangsfristen des § 16 Abs 7 und 8 S.CampG, die das Modell nicht kennt (Klasse 2). | Die Frage betrifft jetzt ein neues Mobilheim (2027); der Hinweis auf § 16 Abs 7 und 8 steht in der Annahme. |
| `NOeCPG/Errichtung.lean`, `SbgCampG/Stellplatz.lean` (Funde 5 und 10) | Allgemeine Aussage nur an einem Zahlenwert gezeigt. | Neue Sätze `kfz_gleich_genuegt` und `kfz_einer_weniger` für alle Stell- bzw. Standplatzzahlen. |
| `SbgCampG/Begriff.lean`, `erlischt_verwirklicht_nie` (Fund 6) | Name versprach eine Allaussage. | Für alle Jahreszahlen bewiesen. |
| `SbgCampG/Begriff.lean`, Befunde zu § 7 Abs 2 und § 12 | Ganze Jahre: Zwischen fünf und sechs Jahren ist die Frist in Wirklichkeit schon abgelaufen; die Prosa „das sechste erlischt“ verdeckte das. | Befund nennt die Lesart „ganze, genau abgelaufene Jahre“ und die Lücke. |
| `KtnCPG/Bewilligung.lean`, Rechtsprechung | VwGH 2011/06/0159 ohne ECLI; die gespeicherte RIS-Seite des Rechtssatzes nennt keinen. | RIS-Dokumentnummer des Rechtssatzes angegeben, fehlender ECLI vermerkt. Das Modell stützt sich nicht auf diese Entscheidung. |
| alle fünf Module | Allgemeine Sätze ohne Anwendung auf Zahlen. | Je ein Abschnitt mit `example`s, die die allgemeinen Sätze an Zahlen anwenden. |
| `site/befunde.md`, `NOeCPG/Errichtung.lean`, `SbgCampG/Begriff.lean` | „Geschirrspülbecken und Waschmaschine“ statt „ein Geschirrspülbecken und ein Wäschespülbecken oder eine Waschmaschine“; „Kalenderwochen“; ein unverständlicher Satz zur Fassung. | Berichtigt. |
