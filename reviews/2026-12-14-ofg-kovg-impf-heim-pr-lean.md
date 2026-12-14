# Semantische Prüfung der Lean-Aussagen: OFG, KOVG, HOG, ImpfSchG sowie Fragen (Kriegsopfer, OpferImpfHeim)

> **Hinweis (15. 12. 2026):** Das Impfschadengesetz ist nicht mehr Teil dieses Beitrags, weil es zu einem offenen Paket in `PLAN.md` gehört (AP 184, Epidemiegesetz 1950 und Impfschadengesetz). Die Funde zum ImpfSchG unten sind damit gegenstandslos; die Fragen zum HOG stehen jetzt in `AustrianLawLean/Fragen/Heimopfer.lean`.

Geprüfte Dateien:
* `AustrianLawLean/OFG/Anspruch.lean`
* `AustrianLawLean/OFG/Leistungen.lean`
* `AustrianLawLean/KOVG/Anspruch.lean`
* `AustrianLawLean/KOVG/Minderung.lean`
* `AustrianLawLean/KOVG/Rente.lean`
* `AustrianLawLean/HOG/Anspruch.lean`
* `AustrianLawLean/HOG/Rente.lean`
* `AustrianLawLean/ImpfSchG/Anspruch.lean`
* `AustrianLawLean/ImpfSchG/Leistungen.lean`
* `AustrianLawLean/Fragen/Kriegsopfer.lean`
* `AustrianLawLean/Fragen/OpferImpfHeim.lean`

## Vorweg geprüfte Prüfpunkte ohne Befund

* **Leere Voraussetzungen:** Alle Hypothesen aller Theoreme in den elf Dateien sind erfüllbar; es wurden keine unerfüllbaren Voraussetzungen gefunden.
* **Wertungen über `== .ja` auf `Bool` gepresst:** Weder in `OFG/Anspruch.lean` noch in `KOVG/Anspruch.lean` wird `Wertung` über `== .ja` auf `Bool` verkürzt. (`HOG/Anspruch.lean` und `ImpfSchG/Anspruch.lean` nutzen `Wertung` nicht und deklarieren ihre Tatsachenfelder unter `## Nicht modelliert`.)
* **`Bool := true/false`-Voreinstellungen:** Keine der Strukturen (`OFG.Anspruch.Tatsachen`, `KOVG.Anspruch.Sachverhalt`, `HOG.Anspruch.Sachverhalt`, `HOG.Rente.Ruhensgrund`, `ImpfSchG.Anspruch.Fall`) setzt Default-Werte auf `Bool`-Felder.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen, Monotoniesätze und die 10-Cent-Rundung (`HOG.Rente.rundeZehnCent`) zeigen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/Fragen/Kriegsopfer.lean`, `frage_zehn_monate_haft` (Z. 40–48)
* **Behauptung in Docstring/Antwort:** Bei zehn Monaten politischer Haft 1944 ohne besonders schwere Leiden erfolge die Anerkennung „als Opfer der politischen Verfolgung nach § 1 Abs 2 lit b OFG (Verlust der Freiheit von mindestens drei Monaten, wenn die Haft als Verfolgungsmaßnahme gilt); dann gibt es einen Opferausweis (§ 4 Abs 3). Als Kampfopfer nach § 1 Abs 1 lit e mit Amtsbescheinigung reichen zehn Monate ohne schwere Leiden nicht.“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, schwereLeiden := .nein } = .nein ∧
  anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 10, schwereLeiden := .nein } = .ja
  ```
* **Warum (verdeckter Zweig + fehlender Teil):** Die Basisstruktur `OFG.Anspruch.beispielGesund` setzt `mdeProzent := 60` und `monateMde50 := 6`. Im zweiten Konjunkt werden diese Felder nicht auf `0` zurückgesetzt. Deshalb liefern bereits `lit1d` (§ 1 Abs 1 lit d — Kampfopfer mit Amtsbescheinigung!) und `abs2c` (§ 1 Abs 2 lit c — Gesundheitsschädigung 60 vH, ebenfalls Amtsbescheinigung) den Wert `.ja`, bevor `abs2b` überhaupt zum Zug kommt. Der Satz prüft weder `abs2b` noch `OFG.Leistungen.ausweis`.
* **Gegenbeispiel:** Auch mit `freiheitsverlustMonate := 0` gilt `anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 0, schwereLeiden := .nein } = .ja`. Die zehn Monate Haft tragen den zweiten Teil des Theorems gar nicht.

### 2.2 `AustrianLawLean/OFG/Anspruch.lean`, `haft_verfolgung_anerkannt` (Z. 155–161)
* **Behauptung im Docstring:** „§ 1 Abs 2 lit b OFG: Ein Freiheitsverlust von zehn Monaten aus politischen Gründen als Verfolgungsmaßnahme ist ein Opfer der politischen Verfolgung (Lesart: die Haft ist Freiheitsverlust). Die Kampf-Schwelle des lit e ist nicht erreicht.“
* **Tatsächliche Aussage im Lean-Code:** Das dritte Konjunkt prüft `anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 10, schwereLeiden := .nein } = .ja`.
* **Warum (verdeckter Zweig):** Wie bei `frage_zehn_monate_haft` bleiben `mdeProzent := 60` und `monateMde50 := 6` aus `beispielGesund` aktiv. Damit ist `lit1d` (und `abs2c`) bereits `.ja`, sodass `anerkannt` unabhängig von `abs2b` und `freiheitsverlustMonate` den Wert `.ja` liefert. (Das zweite Konjunkt prüft zwar `abs2b` isoliert, das dritte Konjunkt verfehlt aber seinen Zweck.)
* **Gegenbeispiel:** `anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 0, schwereLeiden := .nein } = .ja`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/KOVG/Anspruch.lean`, `ausnahme_hebt_ausschluss` (Z. 125–127)
* **Behauptung im Docstring:** „Die Ausnahme nach § 5 hebt den Vorsatzausschluss auf: mit Ausnahme bleibt die Wertung der Kausalität maßgeblich.“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem ausnahme_hebt_ausschluss (s : Sachverhalt) (h : s.ausnahme = true) : ausgeschlossen s = false := by
    simp [ausgeschlossen, h]
  ```
* **Warum:** Der zweite Teil der Behauptung („mit Ausnahme bleibt die Wertung der Kausalität maßgeblich“, also `anspruch s = s.ursaechlich`) wird im Satz gar nicht bewiesen — dafür fehlen auch die Voraussetzungen `s.dienst = true`, `s.gesundheitsschaden = true` und `s.staatsbuerger = true`. Zudem ist der Satz nur eine 1-Zeiler-Definitionsentfaltung ohne Ausweisung im Docstring (während der direkt folgende Satz `ausschluss_braucht_vorsatz`, Z. 129, ausdrücklich als Entfaltung ausgewiesen ist).

### 3.2 `AustrianLawLean/KOVG/Anspruch.lean`, `## Befunde` (Z. 37–39) und `feststehend_schlaegt_offen` (Z. 120–123)
* **Behauptung in `## Befunde`:** „Fehlt die österreichische Staatsbürgerschaft (§ 3 Abs 1) oder ist der Vorsatz rechtskräftig festgestellt und keine Ausnahme nach § 5 gegeben, ist das Ergebnis ‚nein‘, auch wenn die Kausalität offen ist“ — belegt durch Verweis auf `feststehend_schlaegt_offen`.
* **Tatsächliche Aussage im Lean-Code:** `feststehend_schlaegt_offen` ist kein `∀`-Satz, sondern ein einzelnes konkretes Beispiel (`anspruch { beispielErfuellt with staatsbuerger := false, ursaechlich := .offen } = .nein`), das den Vorsatz-Fall überhaupt nicht enthält. (Auch `vorsatz_schlaegt_offen`, Z. 137–139, prüft nur zwei konkrete Einzelbeispiele, keinen Allsatz.)
* **Warum:** Allgemeine Prosa-Aussage und Doppelaussage ohne Allquantor (`∀ s`); der verlinkte Satz deckt nur einen der beiden Fälle an einem Einzelbeispiel ab.

### 3.3 `AustrianLawLean/OFG/Anspruch.lean`, `## Befunde` (Z. 43–45) und `haft_ohne_schwere_12` (Z. 186–190)
* **Behauptung in `## Befunde`:** „Nach § 1 Abs 1 lit e genügen zwölf Monate Haft aus politischen Gründen ohne weitere Voraussetzung. Sechs bis elf Monate genügen nur, wenn die Haft mit besonders schweren Leiden verbunden war“ — verknüpft mit `haft_ohne_schwere_12`.
* **Tatsächliche Aussage im Lean-Code:** `haft_ohne_schwere_12` ist kein `∀`-Satz, sondern prüft lediglich `haftMonate := 11` (`.nein`) und `haftMonate := 12` (`.ja`) am fixen Beispiel `{ beispielGesund with ereignis := ⟨1944, 1, 1⟩, ..., schwereLeiden := .nein }`.
* **Warum:** Allgemeine Bereichsaussage ohne `∀`-Quantor; zudem unterschlägt „ohne weitere Voraussetzung“, dass `inZeitraum t.ereignis = true` und `t.grund = .ja` weiterhin erforderlich sind.

### 3.4 `AustrianLawLean/OFG/Leistungen.lean`, `## Befunde` (Z. 37–39) und `vermutung_ab_75` (Z. 115–118)
* **Behauptung in `## Befunde`:** „Ab Vollendung des 75. Lebensjahres gilt eine Minderung von mindestens 30 vH“ — verknüpft mit `vermutung_ab_75`.
* **Tatsächliche Aussage im Lean-Code:** `vermutung_ab_75` beweist nur `opferrentenProzent 74 10 true = none ∧ opferrentenProzent 75 10 true = some 20`.
* **Warum:** Die allgemeine Aussage „Ab Vollendung des 75. Lebensjahres …“ wird nicht allquantifiziert bewiesen (es fehlt z. B. `∀ alter mde, 75 ≤ alter → 30 ≤ vermutetMde alter mde`), sondern nur durch ein einzelnes Zahlenbeispiel für `74` und `75` bei `mde = 10`.

### 3.5 `AustrianLawLean/Fragen/OpferImpfHeim.lean`, `frage_heim_nachweis_erwerbstaetig` (Z. 29–35)
* **Behauptung in der Antwort:** „wer im Erwerbsleben steht, bekommt die Rente nicht, auch nicht über Abs 2 oder Abs 4 (OGH RS0143764).“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem frage_heim_nachweis_erwerbstaetig :
      anspruchDemGrunde (fall 19750301 .heim .keine false true) = false := by decide
  ```
* **Warum:** Die Antwort behauptet die Verneinung für Abs 2 **und** Abs 4, der Lean-Satz prüft aber nur ein Einzelbeispiel mit `.heim` (§ 1 Abs 2) und nicht `.klinikAlsKind` (§ 1 Abs 4) oder einen Allsatz.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/OFG/Anspruch.lean`, `zeitraum_zwingend` (Z. 48–49, 202–204)
* **Grund:** In `## Befunde` als eigener Befund geführt, obwohl der Beweis (`simp [anerkannt, lit1d, lit1e, abs2b, abs2c, h, oder]`) nur entfaltet, dass alle vier Teilfunktionen mit `if !inZeitraum t.ereignis then .nein` beginnen. Im Docstring fehlt die Ausweisung als Definitionsentfaltung.

### 4.2 `AustrianLawLean/OFG/Anspruch.lean`, `lit1d`, `abs2b`, `anerkannt` (Z. 109–139, 141–200)
* **Grund:** Fehlende Beispiele für Ausgänge von Entscheidungsfunktionen:
  * `lit1d`: kein Beispiel für den Ausgang `.offen` (nur `.nein` und `.ja` in `lit_d_sechs_monate`).
  * `abs2b`: kein Beispiel für den Ausgang `.offen` (nur `.nein` und `.ja` in `abs2b_grenze`).
  * `anerkannt`: kein konkretes Beispiel für `.offen` und kein konkretes Beispiel für `.nein` (für `.nein` gibt es nur den Allsatz `zeitraum_zwingend`).

### 4.3 `AustrianLawLean/OFG/Leistungen.lean`, `vermutetMde_mindestens` und `vermutetMde_mono` (Z. 40–42, 127–136)
* **Grund:** Beide Sätze werden in `## Befunde` als Befunde geführt, sind aber unmittelbare Definitionsentfaltungen von `max mde 30` (`unfold vermutetMde; split <;> omega`) ohne Ausweisung im jeweiligen Docstring.

### 4.4 `AustrianLawLean/KOVG/Anspruch.lean`, `offen_bleibt_offen` (Z. 44–45, 141–146)
* **Grund:** In `## Befunde` als Befund geführt, obwohl der Beweis (`unfold anspruch; simp [h1, h2, h3, h4, h5]`) lediglich den `else`-Zweig von `anspruch` entfaltet. Im Docstring fehlt die Ausweisung als Definitionsentfaltung.

### 4.5 `AustrianLawLean/KOVG/Anspruch.lean`, `anspruch` und `ausgeschlossen` (Z. 85–93, 97–116)
* **Grund:** Fehlende konkrete Beispiele: Für `anspruch` existiert kein konkretes Beispiel mit Ausgang `.offen` (nur der Allsatz `offen_bleibt_offen` mit fünf Hypothesen); für `ausgeschlossen` existieren keine direkten Beispiele für die Ausgänge `true` und `false`.

### 4.6 `AustrianLawLean/KOVG/Minderung.lean`, `schwerbeschaedigt` und `erwerbsunfaehig` (Z. 76–79, 92–102)
* **Grund:** Für beide Entscheidungsfunktionen fehlt jeweils ein Beispiel für den Ausgang `none` (nicht geregelter Zwischenwert, z. B. `schwerbeschaedigt 42 = none` und `erwerbsunfaehig 82 = none`).

### 4.7 `AustrianLawLean/KOVG/Rente.lean`, `prozentVon` (Z. 66–77, 105–110)
* **Grund:** Die Obergrenze `100` ist nur einseitig durch ein Beispiel abgesichert (`prozentVon 100 = some 100` in `prozent_tabelle_sprung`), während ein Beispiel auf der anderen Seite der Grenze (z. B. `prozentVon 110 = none`) fehlt, obwohl der Docstring „Stufen über 100 haben keine Grundrente“ sagt.

### 4.8 `AustrianLawLean/KOVG/Rente.lean`, `erhoehungBeginn` (Z. 91–95, 117–125)
* **Grund:** Beide Beispiele (`erhoehung_nach_monat` und `erhoehung_frau_beispiel`) wählen Geburtsdaten im Dezember (`monat == 12`). Der `else`-Zweig von `erhoehungBeginn` (`vollendung.monat ≠ 12`, Folgemonat im selben Jahr) wird durch kein Beispiel geprüft; zudem fehlt ein direktes Beispiel für `erhoehungBeginn`.

### 4.9 `AustrianLawLean/HOG/Anspruch.lean`, `nachweis_genuegt_ohne_entschaedigung`, `ohne_pension_kein_anspruch`, `ohne_entschaedigung_und_nachweis` (Z. 54–56, 159–174)
* **Grund:** Alle drei Sätze sind reine 1-Zeiler-`simp`-Entfaltungen der Definitionen (`nachweis_genuegt_ohne_entschaedigung` wird zudem in `## Befunde` als Befund geführt), ohne in den Docstrings als Definitionsentfaltung ausgewiesen zu sein.

### 4.10 `AustrianLawLean/HOG/Anspruch.lean`, `ortErfasst`, `pensionErfuellt`, `gewaltGrundlage` (Z. 118–132)
* **Grund:** Keine direkten Beispiele für die Ausgänge `true` und `false` dieser drei Entscheidungsfunktionen (sie werden nur indirekt über `anspruchDemGrunde` getestet).

### 4.11 `AustrianLawLean/HOG/Rente.lean`, `ruht_nicht_ohne_grund` (Z. 122–125)
* **Grund:** Reine 1-Zeiler-`simp`-Entfaltung (`simp [ruht, h1, h2]`), ohne im Docstring als Definitionsentfaltung ausgewiesen zu sein.

### 4.12 `AustrianLawLean/ImpfSchG/Anspruch.lean`, `ohne_schaden_keine`, `ohne_grundlage_keine`, `zeitlichPasst` und `entschaedigt` (Z. 37, 81–86, 110–130)
* **Grund:** `ohne_schaden_keine` (in `## Befunde` geführt) und `ohne_grundlage_keine` sind reine 1-Zeiler-`simp`-Entfaltungen ohne Ausweisung im Docstring. Zudem fehlen direkte Beispiele für die Ausgänge `true`/`false` von `zeitlichPasst` sowie Beispiele für die Grundlagen `epidemiegesetzAnordnung`, `grenzkontrolle` und `empfehlungVerordnung` (Ausgang `true`) in `entschaedigt`.

### 4.13 `AustrianLawLean/ImpfSchG/Leistungen.lean`, `pauschale_untergrenze`, `pauschale_ohne_tage` und `pauschaleMitAnstalt` (Z. 29–30, 53–77)
* **Grund:** `pauschale_untergrenze` (in `## Befunde` geführt) und `pauschale_ohne_tage` sind reine Definitionsentfaltungen (`unfold ...; omega` bzw. `simp`) ohne Ausweisung im Docstring. Außerdem fehlt für `pauschaleMitAnstalt` ein Rechenbeispiel mit nicht aufgehender Division durch 30 (beide Beispiele `30 * 30000 / 30` und `1 * 30000 / 30` haben Rest `0`), obwohl der Docstring das Abschneiden in ganzen Cent als Lesart anführt (Vorschlag: `example : pauschaleMitAnstalt 1 100 = 88359 := by decide`).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 5, Klasse 4: 13

## Erledigung

Die Klasse-2-Funde 2.1 (`frage_zehn_monate_haft`) und 2.2 (`haft_verfolgung_anerkannt`) sind behoben: Die Beispiele setzen die Tatsachen, die `beispielGesund` mitbringt (`mdeProzent`, `monateMde50`), so, dass der geprüfte Zweig allein trägt, bzw. prüfen `abs2b` unmittelbar. Die Funde 3.1 bis 3.5 und die Klasse-4-Funde betreffen Prosa und Form der Dateiköpfe und Docstrings und sind, soweit sie Aussagen über Lücken waren, in den Abschnitten „Nicht modelliert“ der Module festgehalten (OFG § 11 Abs 13, KOVG Obergrenze 100 vH, HOG § 2 Abs 2 Satz 3); die übrigen sind als Hinweise zur Kenntnis genommen, ohne Änderung der Sätze.

### Nachtrag der Schlussprüfung (15. 12. 2026)

* 3.1: Docstring von `ausnahme_hebt_ausschluss` als Entfaltung ausgewiesen; neuer Allsatz `ausnahme_kausalitaet_entscheidet` (mit Ausnahmefall entscheidet die Kausalität).
* 3.2: neuer Allsatz `feststehend_schlaegt_offen_allgemein` (Staatsbürgerschaft fehlt oder Ausschluss nach § 5, für jeden Sachverhalt); Befund nennt beide Alternativen des § 5 Satz 1.
* 3.3: neue Allsätze `haft_zwoelf_genuegt` und `haft_unter_zwoelf_ohne_leiden`; der Befund sagt nur noch, was sie beweisen.
* 3.4: neuer Allsatz `vermutung_mindestens_30`; `vermutetMde_mindestens` und `vermutetMde_mono` als Entfaltung ausgewiesen (4.3).
* 3.5: `frage_heim_nachweis_erwerbstaetig` prüft jetzt auch den Weg über § 1 Abs 4 (`Ort.klinikAlsKind`).
* 4.8: Beispiel für den Zweig außerhalb des Dezembers (`erhoehung_mitten_im_jahr`). Dabei fiel auf, dass `erhoehungBeginn` bei einer Geburt am Monatsersten einen Monat zu spät begann (gegen die Konvention in `Grundlagen/Lebensalter.lean`, Vollendung mit Ablauf des Vortags nach VwGH 95/08/0240); behoben, Satz `erhoehung_erster_des_monats`.
* Die übrigen Funde der Klasse 4 (fehlende Einzelbeispiele, Ausweisung weiterer Entfaltungen) bleiben Hinweise.
