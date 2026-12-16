# Review: Lean-Aussagen im Paket Dienstleistungsscheckgesetz (DLSG)

Geprüft wurden ausschließlich die Lean-Aussagen (Sätze und Beispiele) sowie die zugehörige Prosa (Docstrings, Dateiköpfe, `site/befunde.md`) in:

* `AustrianLawLean/DLSG/Geltungsbereich.lean`
* `AustrianLawLean/DLSG/Scheck.lean`
* `AustrianLawLean/DLSG/Pflichten.lean`
* `AustrianLawLean/Faelle/Dienstleistungsscheck.lean`
* `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`
* `site/befunde.md` (neuer Eintrag zu DLSG)

## Prüfergebnis in Kürze

* **Leere oder unerfüllbare Voraussetzungen:** keine. Alle Hypothesen (`e.arbeitsberechtigt = false`, `innerhalbGrenze grenze (xs ++ ys) = true`, `uvSatz ≤ 200`, `w ≤ w'`) sind erfüllbar.
* **Ungleichungsrichtungen und Rundungsrichtung (Klasse 1):** keine Fehler. `innerhalbGrenze` (`≤`), `hoechstensEinMonat`, `zuschlag_zwei_vh` (`100 * zuschlag wert ≤ 2 * wert < 100 * zuschlag wert + 100`), `preis_monoton`, `verwaltungskosten_le_zuschlag`, `rechtzeitig` sowie die `<`-Vergleiche in `beispiel_ueber_grenze_mit_zuschlaegen` und `fall_grenze_und_preis` stimmen in beiden Richtungen mit den Docstrings überein.
* **Sachliche Widersprüche (Klasse 2):** 2 Funde.
* **Überzogene Behauptungen / nicht mitbewiesene Teile (Klasse 3):** 4 Funde.
* **Kleinere Unschärfen (Klasse 4):** 6 Funde.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 `## Befunde` verwechselt Tag des Erhalts mit Tag der Einreichung

* **Datei:** `AustrianLawLean/DLSG/Pflichten.lean`, Dateikopf `## Befunde` (Z. 52–53), `frist_gleich_im_monat` (Z. 101–102) und `rechtzeitig` (Z. 97).
* **Behauptung:** „Der Tag der Einreichung spielt innerhalb eines Monats keine Rolle (`frist_gleich_im_monat`).“
* **Tatsächlich:** `frist_gleich_im_monat` beweist `uebermittlungsfrist ⟨j, m, t⟩ = uebermittlungsfrist ⟨j, m, t'⟩`. Das Argument von `uebermittlungsfrist` ist der Tag des **Erhalts** (`erhalten`, wie der Docstring in Z. 99 richtig schreibt), nicht der Tag der Einreichung (`abgabe`).
* **Gegenbeispiel:** Auch innerhalb desselben Monats spielt der Tag der Einreichung (`abgabe`) für `rechtzeitig` sehr wohl eine Rolle: Für `erhalten = ⟨2026, 3, 15⟩` gilt `rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = false`, aber `rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 16⟩ = true`.

### 2.2 Falsche Umkehrung im Docstring von `entgeltgrenze_teilmenge`

* **Datei:** `AustrianLawLean/DLSG/Geltungsbereich.lean`, `entgeltgrenze_teilmenge` (Z. 207–216).
* **Behauptung:** „Umgekehrt rettet das Zerteilen einer überschrittenen Summe keinen Teil (Folgerung aus der Summenbildung, Ausgewiesen: entfaltet die Summe).“
* **Tatsächlich:** Der Satz beweist `innerhalbGrenze grenze (xs ++ ys) = true → innerhalbGrenze grenze xs = true ∧ innerhalbGrenze grenze ys = true`. Die Kontraposition („Umgekehrt“) besagt, dass eine Überschreitung in *einem Teil* zur Überschreitung der *Gesamtsumme* führt — nicht, dass das Zerteilen einer überschrittenen Summe keinen Teil unter die Grenze brächte. Dass die Entgeltgrenze auf die Gesamtliste `xs ++ ys` angewendet wird, beweist der Satz nicht.
* **Gegenbeispiel:** Mit `grenze = 55110`, `xs = [⟨40000, 0, 0⟩]` und `ys = [⟨40000, 0, 0⟩]` (wie in `beispiel_zwei_arbeitgeber`) ist `innerhalbGrenze 55110 (xs ++ ys) = false`, aber für beide Teile gilt `innerhalbGrenze 55110 xs = true` und `innerhalbGrenze 55110 ys = true`.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `## Befunde` behauptet „eine feststehende Voraussetzung“, Satz prüft nur `arbeitsberechtigt`

* **Datei:** `AustrianLawLean/DLSG/Geltungsbereich.lean`, Dateikopf `## Befunde` (Z. 58–59) und `erfasst_nein_bei_feststehendem_ausschluss` (Z. 193–195).
* **Behauptung:** „Fehlt eine feststehende Voraussetzung, ist das Ergebnis `nein`, auch wenn die Wertung ‚haushaltstypisch‘ offen ist.“
* **Tatsächlich:** `erfasst_nein_bei_feststehendem_ausschluss` hat die Hypothese `h : e.arbeitsberechtigt = false` und beweist die Aussage nur für diese eine der sechs feststehenden Voraussetzungen in `erfasst`. Für `arbeitgeberNatuerlichePerson = false`, `imPrivathaushalt = false`, `hoechstensEinMonat = .nein`, `innerhalbGrenze = false` und `scheckVereinbart = false` bei `haushaltstypisch = .offen` existiert kein Satz (auch `beispiel_erfasst_und_gegenproben` testet diese fünf Fälle nur mit `haushaltstypisch := .ja`).

### 3.2 „Jede weitere Übertretung“ ist nicht allquantifiziert bewiesen

* **Dateien:** `AustrianLawLean/DLSG/Pflichten.lean`, Dateikopf `## Befunde` (Z. 56–58) mit `beispiel_folgen` (Z. 179–183) und `ermahnung_dann_geldstrafe` (Z. 174–176); `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`, `frage_erstmalig_ermahnung` (Z. 76–82).
* **Behauptung:** „jede weitere Übertretung kostet bis zu 200 Euro“ (`Pflichten.lean` Z. 57) bzw. „erst jede weitere Übertretung kostet bis zu 200 Euro“ (`Fragen/Dienstleistungsscheck.lean` Z. 78).
* **Tatsächlich:** `beispiel_folgen` prüft nur den Einzelwert `bisherigeUebertretungen = 3`, `frage_erstmalig_ermahnung` nur `bisherigeUebertretungen = 1` (und `ermahnung_dann_geldstrafe` nur `1` und `7`). Es fehlt ein allquantifizierter Satz `∀ n, 0 < n → folge false .ja n = .geldstrafeBis geldstrafeHoechst`.

### 3.3 `site/befunde.md` zitiert zwei Sätze, die die behaupteten Zahlen nicht beweisen

* **Datei:** `site/befunde.md` (Z. 331) in Verbindung mit `AustrianLawLean/DLSG/Geltungsbereich.lean` (`entgeltgrenze_ohne_zuschlaege`, Z. 199–205) und `AustrianLawLean/DLSG/Scheck.lean` (`preis_zerlegung`, Z. 92–98).
* **Behauptung:** „500 Euro Stundenlohn plus 60 Euro Urlaubsersatz und 50 Euro Sonderzahlung ergeben einen Scheck über 610 Euro, obwohl die Grenze nur 551,10 Euro beträgt (`DLSG.Geltungsbereich.entgeltgrenze_ohne_zuschlaege`); der Scheck kostet 622,20 Euro (`DLSG.Scheck.preis_zerlegung`).“
* **Tatsächlich:** `entgeltgrenze_ohne_zuschlaege` entfaltet lediglich `fuerGrenze` für beliebige Listen und erwähnt weder 500/60/50/610 Euro noch `Scheckentgelt.wert` oder die Grenze 551,10 Euro (das beweist `DLSG.Geltungsbereich.beispiel_ueber_grenze_mit_zuschlaegen` bzw. `Faelle.Dienstleistungsscheck.fall_grenze_und_preis`). `preis_zerlegung` beweist die allgemeine Zerlegung `preis wert = wert + uvAnteil uvSatz wert + verwaltungskostenanteil uvSatz wert`, nicht den Preis 622,20 Euro (diesen zeigt `DLSG.Scheck.beispiel_preis_mit_zuschlaegen` bzw. `Faelle.Dienstleistungsscheck.fall_grenze_und_preis`).

### 3.4 `frage_hausanbau_verputzen` verspricht Allgemeinheit („auch wenn alles andere passt“) für einen Einzelfall mit gesetzter Eingabe

* **Datei:** `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`, `frage_hausanbau_verputzen` (Z. 58–63).
* **Behauptung:** „der Einsatz fällt nicht unter das Gesetz, auch wenn alles andere passt.“
* **Tatsächlich:** Das Theorem prüft nur `{ musterEinsatz with haushaltstypisch := .nein }` als einzelnen Beispielwert (nicht allgemein `∀ e, e.haushaltstypisch = .nein → erfasst grenze e = .nein`). Zudem fehlt im Docstring der Hinweis (der in `Geltungsbereich.haushaltstypisch_bauarbeiten_aussen` steht), dass `.nein` als Eingabe gesetzt und nicht aus der Tätigkeit hergeleitet wird.

---

## Klasse 4: Kleinere Unschärfen

### 4.1 Unausgewiesene Definitionsentfaltungen (`rfl`) in `Pflichten.lean`

* **Datei:** `AustrianLawLean/DLSG/Pflichten.lean`, `arbeitsberechtigt_keine_uebertretung` (Z. 163–165) und `ausserhalb_abs1_ist_auslbg` (Z. 167–170).
* **Befund:** Beide Sätze sind unmittelbare Entfaltungen je eines Zweigs von `folge` mit Beweis `:= rfl`, tragen im Docstring aber keinen Hinweis „Ausgewiesen (entfaltet die Definition)“.

### 4.2 Unausgewiesene Folge der Rest-Definition in `Scheck.lean`

* **Datei:** `AustrianLawLean/DLSG/Scheck.lean`, `preis_zerlegung` (Z. 90–98) und `zuschlag_unabhaengig_vom_uv_satz` (Z. 100–109).
* **Befund:** Da `verwaltungskostenanteil` als `zuschlag wert - uvAnteil uvSatz wert` definiert ist und `preis wert` den Parameter `uvSatz` gar nicht erhält, folgen beide Sätze direkt aus der Definition (`a + (b - a) = b` mit `uvAnteil ≤ zuschlag` aus `uvSatz ≤ 200`). Die Docstrings der beiden Sätze weisen nicht darauf hin, dass diese Eigenschaft aus der Rest-Definition folgt.

### 4.3 Irreführender Satzname `verwaltungskosten_traegt_dienstgeber`

* **Datei:** `AustrianLawLean/DLSG/Scheck.lean`, `verwaltungskosten_traegt_dienstgeber` (Z. 130–134).
* **Befund:** Der Satz beweist `preisFuer e - e.wert = zuschlag e.wert` (Arithmetik ohne Parteien und ohne `verwaltungskostenanteil`). Docstring und `## Befunde` (Z. 41–42) stellen zwar klar, dass die Kostentragung nach § 4 Abs 3 Satz 3 nicht modelliert ist, der Bezeichner selbst behauptet aber weiterhin mehr als der Satz.

### 4.4 Untergrenze von `rechtzeitig` nicht beidseitig abgesichert

* **Datei:** `AustrianLawLean/DLSG/Pflichten.lean`, `rechtzeitig` (Z. 97) und `rechtzeitig_grenze` (Z. 114–119).
* **Befund:** `rechtzeitig` prüft `le erhalten abgabe && le abgabe (uebermittlungsfrist erhalten)`. `rechtzeitig_grenze` sichert nur die Obergrenze beidseitig ab (`30. April` `true`, `1. Mai` `false`). Für die Untergrenze fehlen der erste passende und der letzte unpassende Tag; Vorschlag: Ergänzung um `rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true ∧ rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = false`.

### 4.5 Falsche Zeitspanne „zwei Monate“ im Docstring von `beispiel_erfasst_und_gegenproben`

* **Datei:** `AustrianLawLean/DLSG/Geltungsbereich.lean`, `beispiel_erfasst_und_gegenproben` (Z. 233–246).
* **Befund:** Der Docstring nennt „zwei Monate“ für die Gegenprobe der Befristung; tatsächlich läuft `{ musterEinsatz with ende := ⟨2026, 6, 20⟩ }` vom 5. Mai bis zum 20. Juni 2026 (1 Monat und 15 Tage, nicht zwei Monate).

### 4.6 Offener Grenztag in `frage_ueber_einen_monat` nicht mitbewiesen

* **Datei:** `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`, `frage_ueber_einen_monat` (Z. 48–55).
* **Befund:** Die Antwort im Docstring nennt ausdrücklich „(am 5. Juni selbst ist die Frage offen: Zählung des Beginntages)“, das Theorem beweist aber nur `hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 6⟩ = .nein` und `hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 4⟩ = .ja`, nicht `hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 5⟩ = .offen`.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 6

## Erledigung

Klasse 1: keine. Klasse 2 (Befund zu `frist_gleich_im_monat` sprach vom Tag der Einreichung statt des Erhalts; Docstring von `entgeltgrenze_teilmenge` mit falscher Umkehrung): beide am Text geprüft und im Dateikopf bzw. Docstring berichtigt. Klasse 3 und 4: Befund zu „feststehend schlägt offen“ auf den bewiesenen Fall eingegrenzt, Verweise in `site/befunde.md` auf die Sätze mit den Zahlen gesetzt, Untergrenze von `rechtzeitig_grenze` und der offene Grenztag in `frage_ueber_einen_monat` ergänzt, Entfaltungssätze als „Ausgewiesen“ markiert, Docstring „zwei Monate“ berichtigt. Nicht geändert: allquantifizierte Sätze zu „jede weitere Übertretung“ (Einzelwerte 1, 3, 7 genügen als Beispiel; die Definition unterscheidet nur 0 und größer 0), Name `verwaltungskosten_traegt_dienstgeber` (Docstring stellt die Grenze klar), Abdeckung: § 3 Abs 1, 3, 4 jetzt unter „Nicht modelliert“ in `Pflichten.lean`.
