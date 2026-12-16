# Semantische Prüfung: Dienstleistungsscheckgesetz (DLSG, §§ 1 bis 4 und 10)

Geprüfte Dateien:
- `AustrianLawLean/DLSG/Geltungsbereich.lean`
- `AustrianLawLean/DLSG/Scheck.lean`
- `AustrianLawLean/DLSG/Pflichten.lean`
- `AustrianLawLean/Faelle/Dienstleistungsscheck.lean`
- `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`
- sowie die zugehörigen Einträge in `site/befunde.md` und `site/module.md`

Abgeglichen gegen die RIS-Normtexte im Cache (`NOR40064822` § 1, `NOR40210865` § 2, `NOR40210866` § 3, `NOR40210867` § 4, `NOR40064831` § 10, `NOR40161707` § 16 DLSG).

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`innerhalbGrenze`, `hoechstensEinMonat`, `zuschlag_zwei_vh`, `preis_monoton`, `verwaltungskosten_le_zuschlag`, `rechtzeitig`, `beispiel_ueber_grenze_mit_zuschlaegen`) und Rundungsrichtungen in den Beweisen stimmen mit den jeweiligen Aussagen überein.

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 Verwechslung von Erhalt und Einreichung im Befund zu `frist_gleich_im_monat`
- **Datei / Stelle:** `AustrianLawLean/DLSG/Pflichten.lean`, `## Befunde` Z. 52–53 sowie `frist_gleich_im_monat` (Z. 99–102) und `rechtzeitig` (Z. 97)
- **Behauptung im Befund:** „Der Tag der **Einreichung** spielt innerhalb eines Monats keine Rolle (`frist_gleich_im_monat`).“
- **Tatsächliche Aussage im Lean-Code:** `frist_gleich_im_monat` beweist `uebermittlungsfrist ⟨j, m, t⟩ = uebermittlungsfrist ⟨j, m, t'⟩ := rfl`. Das Argument von `uebermittlungsfrist` ist `erhalten : Datum` — also der Tag des **Erhalts** der Schecks (wie es der Docstring in Z. 99 auch zutreffend formuliert), nicht der Tag der Einreichung (`abgabe`).
- **Gegenbeispiel:** Bei Erhalt am 15. März 2026 (`erhalten := ⟨2026, 3, 15⟩`) ergibt `rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = false`, dagegen `rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true`. Der Tag der Einreichung innerhalb des Monats ist für `rechtzeitig` also durchaus erheblich; unerheblich für das Fristende ist allein der Tag des *Erhalts* innerhalb desselben Kalendermonats.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `entgeltgrenze_teilmenge` beweist nicht, dass das Zerteilen einer überschrittenen Summe keinen Teil rettet
- **Datei / Stelle:** `AustrianLawLean/DLSG/Geltungsbereich.lean`, `entgeltgrenze_teilmenge` (Z. 207–216)
- **Behauptung im Docstring (Z. 208–209):** „Umgekehrt rettet das Zerteilen einer überschrittenen Summe keinen Teil (Folgerung aus der Summenbildung, Ausgewiesen: entfaltet die Summe).“
- **Tatsächliche Aussage im Lean-Code:** `innerhalbGrenze grenze (xs ++ ys) = true → innerhalbGrenze grenze xs = true ∧ innerhalbGrenze grenze ys = true`.
- **Begründung und Gegenbeispiel:** Der Satz hat die Voraussetzung, dass die *Gesamtsumme* innerhalb der Grenze liegt. Seine Kontraposition lautet lediglich: Überschreitet mindestens ein Teil die Grenze, überschreitet auch das Ganze die Grenze. Über eine *überschrittene* Gesamtsumme (`innerhalbGrenze grenze (xs ++ ys) = false`), deren Teile jeweils unter der Grenze liegen (etwa `xs = [⟨30000, 0, 0⟩]`, `ys = [⟨30000, 0, 0⟩]`, `grenze = 55110`: `innerhalbGrenze grenze xs = true` und `innerhalbGrenze grenze ys = true`, aber `innerhalbGrenze grenze (xs ++ ys) = false`), sagt das Theorem nichts aus. Dass das Zerteilen die Grenze nicht umgeht, beruht darauf, dass § 1 Abs 4 Satz 2 die Gesamtsumme `entgelteImMonat` prüft (Modellierungsannahme der Eingabe), nicht auf einer Umkehrung von `entgeltgrenze_teilmenge`.

### 3.2 Befund „Feststehend schlägt offen“ ist allgemeiner als der zitierte Satz `erfasst_nein_bei_feststehendem_ausschluss`
- **Datei / Stelle:** `AustrianLawLean/DLSG/Geltungsbereich.lean`, `## Befunde` Z. 58–59 sowie `erfasst_nein_bei_feststehendem_ausschluss` (Z. 191–195)
- **Behauptung im Befund:** „Fehlt **eine** feststehende Voraussetzung, ist das Ergebnis `nein`, auch wenn die Wertung ‚haushaltstypisch‘ offen ist.“
- **Tatsächliche Aussage im Lean-Code:** `erfasst_nein_bei_feststehendem_ausschluss` beweist die Aussage nur für `h : e.arbeitsberechtigt = false`. Die fünf übrigen feststehenden Voraussetzungen (`arbeitgeberNatuerlichePerson = false`, `imPrivathaushalt = false`, `hoechstensEinMonat e.beginn e.ende = .nein`, `innerhalbGrenze grenze e.entgelteImMonat = false`, `scheckVereinbart = false`) werden bei `haushaltstypisch = .offen` weder in diesem Satz noch in `beispiel_erfasst_und_gegenproben` (dort ist `haushaltstypisch := .ja`) mitbewiesen. (Im Modell gilt die Aussage wegen Kleene-`Wertung.und` zwar auch für diese fünf Fälle, der zitierte Satz belegt aber nur eine der sechs Voraussetzungen.)

---

## Klasse 4: Kleinere Unschärfen

### 4.1 Falscher Satzverweis im Befund auf der Übersichtsseite `site/befunde.md`
- **Datei / Stelle:** `site/befunde.md`, Z. 331
- **Behauptung:** „500 Euro Stundenlohn plus 60 Euro Urlaubsersatz und 50 Euro Sonderzahlung ergeben einen Scheck über 610 Euro, obwohl die Grenze nur 551,10 Euro beträgt (`DLSG.Geltungsbereich.entgeltgrenze_ohne_zuschlaege`); der Scheck kostet 622,20 Euro (`DLSG.Scheck.preis_zerlegung`).“
- **Tatsächliche Aussage im Lean-Code:** Weder `entgeltgrenze_ohne_zuschlaege` noch `preis_zerlegung` beweist diese konkreten Zahlenbeispiele. Das 610-Euro-Beispiel beweist `DLSG.Geltungsbereich.beispiel_ueber_grenze_mit_zuschlaegen`, den Preis von 622,20 Euro beweist `DLSG.Scheck.beispiel_preis_mit_zuschlaegen`.

### 4.2 Abdeckungsangabe im Kopf von `DLSG/Pflichten.lean` verschweigt nicht modellierte Absätze des § 3 DLSG
- **Datei / Stelle:** `AustrianLawLean/DLSG/Pflichten.lean`, Titel Z. 6 und `## Nicht modelliert` Z. 72–77 (sowie `site/module.md`)
- **Befund:** Der Dateikopf nennt pauschal `(§§ 3, 10 DLSG)`, modelliert aber nur § 3 Abs 2 (Übermittlungsfrist). Unter `## Nicht modelliert` werden zwar § 2 Abs 1, 2, 4 bis 7, § 8 und § 9 aufgezählt, jedoch fehlen § 3 Abs 1 (Vorlage der e-card und Nachweis der Arbeitsberechtigung durch den Arbeitnehmer), § 3 Abs 3 und 4 (Beiblatt des Arbeitnehmers; nur in `Scheck.lean` erwähnt) sowie der Hinweis, dass die Rechtsfolge einer verspäteten Übermittlung nach § 3 Abs 2 im Gesetz nicht geregelt und nicht modelliert ist.

### 4.3 Reine Entfaltungssätze (`:= rfl`) in `DLSG/Pflichten.lean` nicht als `Ausgewiesen` markiert
- **Datei / Stelle:** `AustrianLawLean/DLSG/Pflichten.lean`, `arbeitsberechtigt_keine_uebertretung` (Z. 163–165) und `ausserhalb_abs1_ist_auslbg` (Z. 167–170)
- **Befund:** Beide Sätze entfalten lediglich die Definition `folge` mittels `:= rfl`, tragen im Docstring aber nicht den Hinweis `Ausgewiesen (entfaltet die Definition)` (anders als `frist_gleich_im_monat` in Z. 99 und `erfasst_eq` in `Geltungsbereich.lean` Z. 174).

### 4.4 Untergrenze von `rechtzeitig` nicht beidseitig abgesichert
- **Datei / Stelle:** `AustrianLawLean/DLSG/Pflichten.lean`, `rechtzeitig` (Z. 97) und `rechtzeitig_grenze` (Z. 114–119)
- **Befund:** `rechtzeitig` prüft sowohl die Untergrenze (`le erhalten abgabe`) als auch die Obergrenze (`le abgabe (uebermittlungsfrist erhalten)`). `rechtzeitig_grenze` sichert die Obergrenze beidseitig ab (30. April `true`, 1. Mai `false`), prüft an der Untergrenze aber nur `⟨2026, 3, 16⟩ = true` statt des Erhaltstages und seines Vortages.
- **Vorschlag:** Ergänzung um `rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true ∧ rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = false`.

### 4.5 `frage_ueber_einen_monat` lässt den in der Antwort hervorgehobenen offenen Grenztag im Theorem weg
- **Datei / Stelle:** `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`, `frage_ueber_einen_monat` (Z. 48–55)
- **Befund:** Die Antwort nennt ausdrücklich den offenen Grenztag („am 5. Juni selbst ist die Frage offen: Zählung des Beginntages“), das Theorem prüft aber nur den 6. Juni (`.nein`) und den 4. Juni (`.ja`). `hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 5⟩ = .offen` wird erst in `Geltungsbereich.beispiel_befristung_grenzen` gezeigt und sollte in `frage_ueber_einen_monat` mitgeführt werden.

### 4.6 Ungenaue Rundungsangabe im Beispieltext von `preis_beispiel`
- **Datei / Stelle:** `AustrianLawLean/DLSG/Scheck.lean`, `preis_beispiel` (Z. 143–144)
- **Befund:** Der Docstring lautet „33,33 Euro: Aufschlag 66 Cent, davon 36 Cent Unfallversicherung und 30 Cent Verwaltungskosten (Rundung nach unten)“. Exakt sind 0,9 vH von 33,33 Euro gleich 29,997 Cent; bei direkter Rundung nach unten wären es 29 Cent. Die 30 Cent ergeben sich aus der in Z. 79–80 als Lesart deklarierten Restbildung (`66 - 36 = 30`), bei der der Abrundungsrest des UV-Anteils dem Verwaltungskostenanteil zugeschlagen wird. Der Klammerzusatz „(Rundung nach unten)“ direkt nach „30 Cent Verwaltungskosten“ ist daher missverständlich.

---

## Geprüfte Punkte ohne Befund

- **Wortlaut-Abgleich (§§ 1, 2 Abs 3, 3 Abs 2, 4, 10, 16 DLSG):** Alle Zitate in den Dateiköpfen stimmen wörtlich mit den RIS-Normtexten im Cache überein. Die Zahlen und Grenzen (`55110` Cent inklusive `≤`, `200` Hundertstel Prozent für `2 vH`, `110` für `1,1 %` UV-Beitrag, `20000` Cent Höchststrafe, `0` vs. `≥ 1` bisherige Übertretungen, Fristende letzter Tag des Folgemonats inklusive Schaltjahr und Jahreswechsel) sind im Code korrekt umgesetzt und an den Obergrenzen beidseitig abgesichert (`grenze_genau`, `preis_beispiel` mit 49/50 Cent, `beispiel_befristung_grenzen`, `beispiel_befristung_monatsende`, `ermahnung_dann_geldstrafe`).
- **Lesarten und `.offen`-Wertungen:** Alle Lesarten (Monatsfrist inkl. Klemmregel am Monatsende, Entgelte „im Sinne des Abs 1“, Gleichsetzung des Entgelts nach § 4 Abs 2 mit § 2 Abs 3, Abrundung und Restbildung beim Verwaltungskostenanteil, Lesart von § 10 ohne Arbeitsberechtigung, „erstmalig“ als `0`, Fristende am letzten Tag des Folgemonats) sind ausdrücklich als Lesart bzw. Annahme gekennzeichnet. `haushaltstypisch` hat den Default `.offen`, der kritische Monatstag in `hoechstensEinMonat` sowie `ende < beginn` liefern `.offen`, und `Folge.offen` verfeinert sauber und monoton (`erfasst_monoton`, `folge_monoton`).
- **Rechtsprechung (VwGH Ra 2021/08/0127, Ro 2018/09/0007):** Ra 2021/08/0127 ist ehrlich als Wortlautbestätigung (kein eigener Rechtsprechungssatz) geführt; Ro 2018/09/0007 (J01) wird in `haushaltstypisch_bauarbeiten_aussen` ausdrücklich als Eingabe-Anwendung (`.nein`) ausgewiesen; Ro 2018/09/0007 (J02) in `Pflichten.lean` trägt den Verweis auf § 28 AuslBG (`auslbgPruefen`), wobei die Übertragung auf alle übrigen Merkmale des § 1 Abs 1 im Kopf offen als Analogie benannt ist.
- **Fall (`Faelle/Dienstleistungsscheck.lean`) und übrige Fragen (`Fragen/Dienstleistungsscheck.lean`):** Der Fall und die sechs weiteren Fragen stimmen mit ihren Theoremen und den zugrunde liegenden Normen überein.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 6

## Erledigung

Klasse 1: keine. Klasse 2 (Befund zu `frist_gleich_im_monat` sprach vom Tag der Einreichung statt des Erhalts; Docstring von `entgeltgrenze_teilmenge` mit falscher Umkehrung): beide am Text geprüft und im Dateikopf bzw. Docstring berichtigt. Klasse 3 und 4: Befund zu „feststehend schlägt offen“ auf den bewiesenen Fall eingegrenzt, Verweise in `site/befunde.md` auf die Sätze mit den Zahlen gesetzt, Untergrenze von `rechtzeitig_grenze` und der offene Grenztag in `frage_ueber_einen_monat` ergänzt, Entfaltungssätze als „Ausgewiesen“ markiert, Docstring „zwei Monate“ berichtigt. Nicht geändert: allquantifizierte Sätze zu „jede weitere Übertretung“ (Einzelwerte 1, 3, 7 genügen als Beispiel; die Definition unterscheidet nur 0 und größer 0), Name `verwaltungskosten_traegt_dienstgeber` (Docstring stellt die Grenze klar), Abdeckung: § 3 Abs 1, 3, 4 jetzt unter „Nicht modelliert“ in `Pflichten.lean`.
