# Semantische Gegenprüfung: Jagdkarte in vier Bundesländern (Sätze und Beispiele)

Geprüfte Dateien:
* `AustrianLawLean/TirJagdG/Jagdkarte.lean`
* `AustrianLawLean/StmkJagdG/Jagdkarte.lean`
* `AustrianLawLean/VbgJagdG/Jagdkarte.lean`
* `AustrianLawLean/BgldJagdG/Jagdkarte.lean`
* `AustrianLawLean/Fragen/JagdLaender.lean`

Prüfmaßstab: Sätze (`theorem`, `example`), zugehörige Docstrings, `## Befunde`, Ergebnistypen und Grenzen. Keine Prüfung von Stil oder Syntax.

Vorab-Befund zu leeren/unerfüllbaren Voraussetzungen: Alle allquantifizierten Sätze mit Hypothesen (`TirJagdG.Jagdkarte.unter_18_nein`, `unter_sechzehn_nein_immer`, `gast_unter_18_nein`; `StmkJagdG.Jagdkarte.unter_sechzehn_nein`; `VbgJagdG.Jagdkarte.unter_18_nein`, `gast_unter_18_nein`; `BgldJagdG.Jagdkarte.unter_sechzehn_nein`) haben erfüllbare Voraussetzungen (jeweils durch die zugehörigen Beispiele belegt).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle geprüften Altersgrenzen (`< 16`, `16 ≤ x < 18`, `18 ≤ x`) und Ordnungsrelationen sind in der richtigen Richtung formuliert.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/BgldJagdG/Jagdkarte.lean`: `gastkarte` (Zeile 173), `gast_ohne_jagdkarte_nein` (Zeile 264–266), `## Befunde` (Zeile 74–75) — Klasse 2
* **Behauptung im Befund/Docstring:** `## Befunde` (Zeile 74) lautet „Gastkarte nur mit Jagdkarte eines anderen Bundeslandes (`gast_ohne_jagdkarte_nein`, `gast_mit_karte_ja`)“; der Docstring von `gast_ohne_jagdkarte_nein` (Zeile 264) lautet „§ 62 Z 1: Ohne Jagdkarte eines anderen Bundeslandes gibt es keine Gastkarte.“
* **Tatsächliche Aussage im Lean-Code:** `def gastkarte (b : Bewerber) : Bool := b.jagdkarteAnderesLand && b.haftpflichtNachgewiesen` gibt `Bool` zurück, und `gast_ohne_jagdkarte_nein` zeigt `gastkarte { beispiel 30 with jagdkarteAnderesLand := false } = false`.
* **Warum (Widerspruch + unehrlicher Ergebnistyp):** § 62 Abs 1 BgldJagdG 2017 sieht neben Z 1 ausdrücklich zwei weitere Anspruchsgrundlagen vor (Z 2: Staatsangehörige eines EU-/EWR-Staates oder der Schweiz mit Hauptwohnsitz ausschließlich im Ausland und gültiger EU-/EWR-Jagdkarte; Z 3: andere Staatsangehörige mit Wohnsitz ausschließlich im Ausland und ausländischem Nachweis). Diese Fälle stehen zwar unter `## Nicht modelliert` (Zeile 86), werden aber durch den Rückgabetyp `Bool` stillschweigend auf `false` („keine Gastkarte“) abgebildet. „Nicht modelliert“ wirkt damit wie „nein“, und der Befund beansprucht Geltung für die Gastkarte insgesamt statt nur für Z 1.
* **Gegenbeispiel:** Ein EU-Bürger mit Hauptwohnsitz ausschließlich im Ausland, gültiger EU-Jagdkarte und Haftpflichtversicherung (`jagdkarteAnderesLand := false`, `haftpflichtNachgewiesen := true`) erfüllt § 62 Abs 1 Z 2, erhält im Modell aber `gastkarte = false`.

### 2. `AustrianLawLean/TirJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 63–64) und `faehigkeit_nein` (Zeile 249–251) — Klasse 2
* **Behauptung im Befund:** „Bleibt die Geringfügigkeit offen, bleibt auch die Karte offen; lit c wirkt ohne diese Klausel (`faehigkeit_nein`).“
* **Tatsächliche Aussage im Lean-Code:**
  1. Für die Behauptung „Bleibt die Geringfügigkeit offen, bleibt auch die Karte offen“ existiert in der gesamten Datei **kein einziger Satz**. Überdies ist sie im Modell in dieser Allgemeinheit **falsch**, weil feststehende Gründe nach lit a oder c sowie ein Mangel nach § 28 die offene Geringfügigkeit schlagen.
  2. `faehigkeit_nein` beweist `ausstellbar { beispiel 30 with faehigkeitAbgesprochen := true } = nein`. In `beispiel 30` ist `geringfuegig := nein` (Zeile 204), nicht `ja` oder `offen`. Der Satz zeigt also nicht, dass lit c ohne die Geringfügigkeitsklausel wirkt (das zeigt erst `geringfuegig_nur_bdef`, Zeile 274–277).
* **Gegenbeispiel:** `{ beispiel 30 with wiederholtJagdUebertretung := true, geringfuegig := offen, waffenverbot := true }` hat `geringfuegig = offen`, aber `ausstellbar = nein` (nicht `offen`).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3. `AustrianLawLean/TirJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 61–62, 67–68), `waffenverbot_schlaegt_offen` (Zeile 225–227), `wiederholt_schlaegt_offen` (Zeile 230–232), `geringfuegig_keine_versagung` (Zeile 235–237), `geringfuegig_nur_bdef` (Zeile 274–277) — Klasse 3
* **Behauptung im Befund/Docstring:**
  * `## Befunde` (Zeile 61–62): „Liegt eine Tatsache der lit b, d, e oder f fest und ist die Geringfügigkeit ausdrücklich verneint, ist die Jagdkarte `nein`, auch wenn die Verlässlichkeit nach lit a offen ist.“
  * `## Befunde` (Zeile 67–68) und Docstring von `geringfuegig_keine_versagung` (Zeile 234): „Steht sie fest, wird die Karte bei lit b, d, e, f nicht versagt; bei lit a und c bleibt die Versagung.“
* **Tatsächliche Aussage im Lean-Code:**
  * `wiederholt_schlaegt_offen` prüft nur ein Einzelbeispiel (`beispiel 30`) für **lit b** mit `gefahrVerhalten := offen` — kein `∀`, kein Test für lit d, e, f und kein Test für `unzuverlaessigWaffG := offen`. Auch `waffenverbot_schlaegt_offen` ist nur ein Einzelbeispiel.
  * `geringfuegig_keine_versagung` prüft nur ein Einzelbeispiel (`beispiel 30`) für **lit d** (`eingriffFremdesJagdrecht := true`) — kein `∀` und kein Test für lit b, e, f. Zudem gilt die Aussage nur, wenn sonst kein Grund nach lit a oder c vorliegt und § 28 erfüllt ist.
  * `geringfuegig_nur_bdef` prüft nur zwei Einzelbeispiele (`waffenverbot := true` und `faehigkeitAbgesprochen := true` auf `beispiel 30`), ohne `∀` und ohne die Wertungsfälle von lit a (`unzuverlaessigWaffG := ja`, `gefahrVerhalten := ja`).
* **Warum:** Prosa und Befunde versprechen allgemeine Aussagen über alle vier Tatbestände lit b, d, e, f (und beide Teile von lit a), die Sätze belegen aber jeweils nur einzelne `decide`-Beispiele.

### 4. `AustrianLawLean/StmkJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 61–62) und `fristlaeuft_nein` (Zeile 215–219) — Klasse 3
* **Behauptung im Befund:** „Ein Verweigerungsgrund mit Frist gilt nur, solange die Frist läuft (`fristlaeuft_nein`): Die Tatbestände der lit f, g, h verweigern nur, solange die Frist läuft“.
* **Tatsächliche Aussage im Lean-Code:** `fristlaeuft_nein` prüft ausschließlich **lit f** (`verbrechen`) am Einzelbeispiel `beispiel 30` (ohne `∀`).
* **Warum:** Für **lit g** (`vermoegensvergehen`) und **lit h** (`tierschutzBestraft`) gibt es in der Datei keinen einzigen Satz; der Befund verspricht alle drei Tatbestände.

### 5. `AustrianLawLean/StmkJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 63–64), `grenze_sechzehn` (Zeile 194–198), `waffenausnahme_ersetzt_zustimmung` (Zeile 200–203) — Klasse 3
* **Behauptung im Befund/Docstring:** `## Befunde` behauptet „Unter 16 nie, 16 bis 18 nur mit Zustimmung oder Ausnahmebewilligung“; der Docstring von `waffenausnahme_ersetzt_zustimmung` behauptet „Die Ausnahmegenehmigung nach dem Waffengesetz ersetzt die Zustimmung“.
* **Tatsächliche Aussage im Lean-Code:** `altersgrund` (Zeile 141–144) modelliert `!(b.zustimmungVertreter || b.waffenAusnahme)` (alternativ). Die Sätze `grenze_sechzehn` und `waffenausnahme_ersetzt_zustimmung` zeigen am Einzelbeispiel 16 bzw. 17 Jahre (ohne `∀` für den Bereich 16–18), dass je eine der beiden Ausnahmen genügt.
* **Warum:** Ob in § 41 Abs 1 lit b („insofern nicht … und sofern nicht …“) eine Ausnahme allein genügt oder beide kumulativ nötig sind, ist eine offene Auslegungsfrage (wie `Fragen/JagdLaender.lean`, Zeile 47–48, selbst einräumt). In `StmkJagdG/Jagdkarte.lean` steht der Hinweis „Lesart“ aber nur im Docstring von `def altersgrund` (Zeile 140), weder in `## Befunde` noch unter `**Annahmen:**` (Zeile 72–75) noch in den Satz-Docstrings. Damit erscheinen Befund und Satz als unbedingte Gesetzesaussage, obwohl sie bei kumulativer Lesart falsch wären.

### 6. `AustrianLawLean/StmkJagdG/Jagdkarte.lean`: `waffenverbot_schlaegt_offen` (Zeile 229–232) — Klasse 3
* **Behauptung im Docstring:** „§ 41 lit i: Ein Waffenverbot verweigert, auch wenn die Wertungen offen sind.“
* **Tatsächliche Aussage im Lean-Code:** `ausstellbar { beispiel 30 with waffenverbot := true, gesundheitGefaehrdet := offen } = nein`.
* **Warum:** Der Docstring spricht allgemein und im Plural von „den Wertungen“, der Satz prüft aber nur ein Einzelbeispiel (`beispiel 30`) mit genau einer offenen Wertung (`gesundheitGefaehrdet := offen`), während die drei übrigen Wertungen (`sachwalterBedeutsam`, `verhaltenGefahr`, `ermessen`) auf `nein` stehen.

### 7. `AustrianLawLean/StmkJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 69–70), `gastGilt` (Zeile 253), `gast_ohne_jagdkarte_nein` (Zeile 256–257), `geltung_tage` (Zeile 260) — Klasse 3
* **Behauptung im Befund:** „Gast: drei Tage oder vier Wochen, nur mit Jagdkarte eines anderen Landes (`geltung_tage`, `gast_ohne_jagdkarte_nein`): Zwei Geltungsarten, kein Mindestalter im Gesetz.“
* **Tatsächliche Aussage im Lean-Code:** `geltung_tage` wertet nur `def Geltung.tage` für beide Konstruktoren aus. In `gastGilt` ist `g.tage ≤ 28` für alle `g : Geltung` immer `true`, sodass `gast_ohne_jagdkarte_nein` (`gastGilt false g = false`) lediglich `false && _ = false` ausrollt.
* **Warum:** Beide Sätze rollen nur Definitionen aus, werden aber im Befund ohne Kennzeichnung als Erkenntnis ausgegeben. Zudem ist der Zusatz „kein Mindestalter im Gesetz“ nicht formalisiert, und die Gegenseite (`gastGilt true g = true`) wird nicht einmal an einem Beispiel gezeigt.

### 8. `AustrianLawLean/BgldJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 71–73) und `dauer_grenzen` (Zeile 249–251) — Klasse 3
* **Behauptung im Befund/Docstring:** `## Befunde`: „Die Mindestdauer ist ein Jahr, die Höchstdauer drei Jahre (`dauer_grenzen`)“; Docstring von `dauer_grenzen` (Zeile 249): „§ 64 Abs 2 und Abs 1 Z 8 bis 10: Die Mindestdauer der Verweigerung ist ein Jahr, die Höchstdauer drei Jahre.“
* **Tatsächliche Aussage im Lean-Code:** `dauer_grenzen` beweist `dauerUntergrenze = 1 ∧ dauerObergrenze = 3 ∧ dauerUntergrenze ≤ dauerObergrenze` für zwei Konstanten, die in keiner Funktionsdefinition des Moduls verwendet werden.
* **Warum:** Der Satz rollt lediglich zwei unbenutzte Konstanten aus, wird aber im Befund ohne entsprechenden Hinweis als Befund geführt. Zudem überdehnt der Docstring den Geltungsbereich auf „Z 8 bis 10“ insgesamt, obwohl die Dreijahresgrenze laut Zitat (Zeile 41–44) und `## Befunde` (Zeile 71–72) nur für Z 8, Z 9 und Z 10 zweiter Fall gilt.

### 9. `AustrianLawLean/Fragen/JagdLaender.lean`: `frage_tirol_gast_siebzehn` (Zeile 31–38) — Klasse 3
* **Behauptung in Frage/Antwort:** Frage: „Darf ich in Tirol als Gast jagen, und bekomme ich eine Jagdgastkarte?“ Antwort: „Nein, die Jagdgastkarte erfordert das vollendete 18. Lebensjahr (§ 27a Abs 2 Tiroler Jagdgesetz 2004), auch mit einer Jagdkarte aus einem anderen Land. Mit 18 Jahren wäre es ja.“
* **Tatsächliche Aussage im Lean-Code:** `gastkarte { lebensjahre := 17, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = false ∧ gastkarte { lebensjahre := 18, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = true`.
* **Warum:** Doppelfrage, nur halb bewiesen: Der Satz prüft allein `gastkarte` (§ 27a Abs 2), nicht die allgemeinere Frage des Gastjagens (Jagderlaubnis, Haftpflichtversicherung nach § 27a Abs 3, vollständige Vermerke/Unterschrift nach § 27a Abs 4 oder eine etwaige Tiroler Jagdkarte ab 16 bei Berufsjägerausbildung). Entsprechend ist „Mit 18 Jahren wäre es ja“ (gestützt auf `gastkarte ... = true : Bool`) für das volle Gesetz überzogen, da die nicht modellierten Voraussetzungen nach § 27a Abs 1, 3 und 4 fehlen.

### 10. `AustrianLawLean/Fragen/JagdLaender.lean`: `frage_vbg_gast_ohne_pruefung` (Zeile 77–83) — Klasse 3
* **Behauptung in Frage/Antwort:** Frage: „Darf ich in Vorarlberg eine Gästejagdkarte für eine Woche bekommen?“ Antwort: „Ja, für die Gästejagdkarte genügt die jagdliche Verlässlichkeit, nicht die Jagdprüfung (§ 24 Abs 3). Die Karte gilt höchstens eine Woche; die Höchstzahl von drei Karten je Jagdjahr prüft das Modell nicht.“
* **Tatsächliche Aussage im Lean-Code:** `gaestejagdkarte { beispiel 30 with eignung := false } = ja`.
* **Warum:** Die Antwort behauptet, es „genüge“ die jagdliche Verlässlichkeit (neben den in der Frage genannten Punkten Haftpflicht und Beitrag), obwohl § 24 Abs 3 Satz 2 VbgJagdG zwingend eine **Jagderlaubnis nach § 23** verlangt, die im Modell fehlt (`## Nicht modelliert`) und in der Frage nicht erwähnt wird. Zudem wird die Dauer „für eine Woche“ im Satz nicht mitgeprüft.

---

## Klasse 4 — Kleinere Unschärfen

### 11. `AustrianLawLean/VbgJagdG/Jagdkarte.lean`: `## Befunde` (Zeile 59) und `waffenverbot_nein` (Zeile 199–202) — Klasse 4
* **Behauptung im Befund:** „Ein feststehender Mangel schlägt offene Wertung (`verurteilt_schlaegt_offen`, `waffenverbot_nein`)“.
* **Tatsächliche Aussage im Lean-Code:** In `waffenverbot_nein` ist `gesundheitMangel := nein` (aus `beispiel 30`), nicht `offen`. Erst der im nächsten Satz zitierte Satz `waffenverbot_schlaegt_offen` (Zeile 205–207) setzt `gesundheitMangel := offen`.
* **Warum:** Falscher Satzname in der Überschrift des Befundes. Ergänzend sind die Sätze `gesundheit_offen_offen`, `verurteilt_schlaegt_offen`, `frist_abgelaufen_ja`, `waffenverbot_schlaegt_offen`, `ohne_eignung_nein` und `gast_ohne_eignung_ja` nur Einzelbeispiele (`beispiel 30`) ohne `∀`, und § 26 lit e (`vorsatzUebertretung`, `mehrfachFahrlaessig`, `vorsatzFristLaeuft`) wird durch keinen Satz abgedeckt.

### 12. `AustrianLawLean/BgldJagdG/Jagdkarte.lean`: `tierschutz_wiederholt_nein` (Zeile 236–239), `entziehen_wie_verweigern` (Zeile 257–258) und `beispiel` (Zeile 175) — Klasse 4
* **Befund im Einzelnen:**
  * `tierschutz_wiederholt_nein` prüft die Fristgrenze des § 64 Abs 1 Z 10 zweiter Fall nur einseitig (`tierschutzWiederholtFristLaeuft := true` → `nein`); das Gegenbeispiel für `tierschutzWiederholtFristLaeuft := false` → `ja` fehlt (anders als bei Z 8).
  * `entziehen_wie_verweigern` (`entziehen b = verweigert b := rfl`) entfaltet nur `def entziehen`, ohne dass der Docstring dies ausweist.
  * Der Docstring von `def beispiel` (Zeile 175) spricht von „30 Jahre“, obwohl `lebensjahre : Nat` ein Parameter ist.

### 13. `AustrianLawLean/StmkJagdG/Jagdkarte.lean`: `entziehen_wie_verweigern` (Zeile 234–235) und Paragrafenverweis zu `Geltung` / `gastGilt` (Zeile 237–260) — Klasse 4
* **Befund im Einzelnen:**
  * `entziehen_wie_verweigern` (`entziehen b = verweigert b := rfl`) entfaltet lediglich `def entziehen`, ohne dies im Docstring auszuweisen (die Formulierung „Gleichheit, keine Frage der Entscheidung“ suggeriert eine materielle Aussage).
  * Die Docstrings zu `Geltung`, `gastGilt`, `gast_ohne_jagdkarte_nein` und `geltung_tage` (Zeile 237, 239, 252, 255, 259) verweisen auf „§ 39 Abs 2“, obwohl die zitierten Regeln (drei Tage / vier Wochen, Jagdkarte eines anderen Landes) laut RIS-Normtext (`LST40034290`) in **§ 39 Abs 3** stehen.

### 14. `AustrianLawLean/TirJagdG/Jagdkarte.lean`: `dauern_ordnung` (Zeile 253–259), `gast_dauer` (Zeile 316–317), `einziehen_bei_mangel` (Zeile 279–281), `gast_ohne_berechtigung_nein` (Zeile 311–314) — Klasse 4
* **Befund im Einzelnen:**
  * `dauern_ordnung` und `gast_dauer` entfalten nur Konstantendefinitionen (`dauerLitB` bis `dauerLitF`, `gastDauerTage := 14`), ohne dies im Docstring auszuweisen.
  * `einziehen_bei_mangel` und `gast_ohne_berechtigung_nein` belegen allgemein formulierte Docstrings nur durch ein einzelnes Beispiel (`beispiel 30` bzw. `lebensjahre := 30`) ohne `∀`.

### 15. `AustrianLawLean/VbgJagdG/Jagdkarte.lean`: `jagdjahre_grenzen` (Zeile 217–218) und `gast_konstanten` (Zeile 220–221) — Klasse 4
* **Befund im Einzelnen:** Beide Sätze entfalten lediglich unbenutzte Konstanten (`jahreMin`, `jahreMax`, `gastMaxTage`, `gastMaxProJahr`), ohne dies in ihren Docstrings auszuweisen (für `gast_konstanten` wird es immerhin in `## Befunde`, Zeile 62–63, offengelegt).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 8, Klasse 4: 5

---

## Erledigung

* **Fund 1 (Klasse 2, Gastkarte Burgenland):** behoben. `gastkarte` heißt jetzt `gastkarteFestgestellt`; Docstring und Befund sagen, dass `false` nur „Z 1 nicht erfüllt“ heißt und Z 2 und Z 3 nicht modelliert sind.
* **Fund 2 (Klasse 2, Tirol Geringfügigkeit):** behoben. Neuer Satz `geringfuegig_offen_offen`; der Befund nennt den Fall genau (nur lit b, sonst nichts) und sagt, dass die Sätze Beispielpersonen zeigen, nicht jede Person.
* **Fund 5 (Klasse 3, Steiermark lit b):** Lesart „Alternativen“ steht jetzt im Befund und im Docstring des Satzes; die Frage dazu hängt von der Lesart nicht mehr ab (beide Ausnahmen vorhanden: ja; keine: nein).
* **Fund 9 und 10 (Fragen):** Fragen und Antworten nennen, was das Modell nicht prüft (Haftpflicht, Entgelt, Vermerke; Jagderlaubnis nach § 23).
* **Fund 8 (Klasse 3, Dauer Burgenland):** Docstring nennt Z 8, Z 9, Z 10 zweiter Fall und weist den Satz als Gleichung der Konstanten aus.
* **Fund 13 (Klasse 4):** die Gastregeln stehen in § 39 Abs 3 (nicht Abs 2); Kopf und Docstrings sind korrigiert.
* **Funde 3, 4, 6, 7, 11, 12, 14, 15 (Klassen 3 und 4):** Einzelbeispiele statt Allaussagen; der Befund von Tirol nennt dies jetzt ausdrücklich. Für die übrigen Module bleibt es bei der Beschreibung „Beispiel“ in den Docstrings; keine weitere Änderung, weil die Sätze nichts anderes behaupten als ihr Beispiel (Stmk lit g und h ohne eigenen Satz: offen, nicht modelliert als Satz).
