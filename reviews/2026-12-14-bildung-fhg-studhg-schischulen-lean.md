# Semantische Prüfung: Lean-Aussagen (FHG, StudHG, TSchischG)

Geprüfte Dateien:
- `AustrianLawLean/FHG/Anerkennung.lean`, `Beitrag.lean`, `Pruefungen.lean`, `Zugang.lean`
- `AustrianLawLean/StudHG/Heimbetrieb.lean`, `Verlaengerung.lean`, `Vertrag.lean`
- `AustrianLawLean/TSchischG/Betrieb.lean`, `Bewilligung.lean`, `Lehrkraefte.lean`, `Vorbehalt.lean`
- `AustrianLawLean/Faelle/Fachhochschulstudium.lean`
- `AustrianLawLean/Fragen/Fachhochschule.lean`, `Studentenheim.lean`, `Schischulen.lean`

Kurzprüfung der Querschnittskriterien:
- **Leere Voraussetzungen (nie erfüllbar):** Keine gefunden; alle bedingten Sätze besitzen erfüllbare Hypothesen.
- **Stille Tatsachen-Defaults:** Keine gefunden; alle `structure`-Definitionen verlangen sämtliche Felder als Pflichtfelder ohne Voreinstellung.
- **Ungleichungsrichtungen:** Alle geprüften Monotonie- und Grenzungleichungen (`zulaessig_mono`, `pruefe_mono`, `lage_satzung_mono`, `zutritt_frueher_genuegt`, `kaution_monoton`, `kuendigungsende_dauer`, `semesterfrist_frueher_auch`, `wirksamesEnde_le_vereinbart`, `wirksamesEnde_ge_gesetzlich`, `wirksamesEnde_wichtiger_grund`, `gruppe_kleiner_bleibt_zulaessig`, `Dauer.genuegt`) zeigen in die richtige Richtung.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/TSchischG/Betrieb.lean` — `## Befunde` (Z. 43–44) und `fortbetrieb_nicht_uebernaechste_saison` (Z. 228–233)
- **Behauptung in Prosa:** `## Befunde` behauptet: „**Nur** die jeweilige Saison ist gedeckt, nicht die übernächste (`fortbetrieb_nicht_uebernaechste_saison`, ein Beispiel).“ Der Docstring zu `fortbetrieb_nicht_uebernaechste_saison` (Z. 228–229) nennt den 15. Dezember 2027 (bei Tod am 20. Dezember 2026 in der Saison 2026/27) den „Beginn der übernächsten Saison“.
- **Tatsächliche Aussage im Lean-Code:** `fortbetriebEnde tod` ist `⟨tod.jahr + 1, 5, 15⟩`. Stirbt der Inhaber in der laufenden Saison 2026/27 erst im neuen Kalenderjahr (Jänner bis 20. März 2027), endet das Fortbetriebsrecht erst am 15. Mai 2028 und deckt **zwei** Saisonen vollständig ab (die laufende Saison 2026/27 *und* die gesamte nächste Saison 2027/28), nicht „nur die jeweilige Saison“. Außerdem ist der 15. Dezember 2027 bezogen auf die Saison 2026/27 der Beginn der **nächsten** Saison (2027/28), nicht der „übernächsten“ (2028/29).
- **Gegenbeispiel:** `tod = ⟨2027, 1, 10⟩` liegt in `inBetriebszeit 2026` (`true`), und es gilt `fortbetriebEnde tod = ⟨2028, 5, 15⟩`, sodass sowohl `fortbetriebBerechtigt tod (betriebszeitEnde 2026) = true` als auch `fortbetriebBerechtigt tod (betriebszeitBeginn 2027) = true` und `fortbetriebBerechtigt tod (betriebszeitEnde 2027) = true` gelten.

### 2.2 `AustrianLawLean/TSchischG/Vorbehalt.lean` — `tatbestandLitA` und `anbieten_gleich_ausueben` (Z. 240–248)
- **Behauptung in Prosa / Satz:** `anbieten_gleich_ausueben` beweist für *jedes* `e : Eingabe` und `b : Bool`: `tatbestandLitA e .anbieten b = tatbestandLitA e .ausueben b := rfl` („Das Anbieten und das Ausüben ergeben dasselbe Ergebnis“).
- **Widerspruch zum Normtext und Definitionsentfaltung:** Erstens ignoriert `tatbestandLitA` den Parameter `_h : Handlung` vollständig, sodass der Satz rein definitorisch per `rfl` folgt, ohne als ausgewiesen markiert zu sein. Zweitens stellt der zitierte § 57 Abs 1 lit a TSchischG (Z. 30–31) ausdrücklich nur „das Anbieten der Erteilung von **Schiunterricht**“ der Ausübung gleich, nicht das Anbieten des Führens im freien Schiraum (`Art.fuehrenFreierSchiraum`). Der Allsatz gilt dennoch auch für `e.art = .fuehrenFreierSchiraum`.
- **Gegenbeispiel:** Für `e = { beispielUnterricht with art := .fuehrenFreierSchiraum }` und `b = false` liefert `tatbestandLitA e .anbieten false = .ja`, obwohl § 57 Abs 1 lit a die Gleichstellung des Anbietens auf Schiunterricht beschränkt.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / Bool-Projektionen

### 3.1 `AustrianLawLean/TSchischG/Betrieb.lean` — `gruppe_dreizehn_haengt_an_wertung` (Z. 138–139) und `## Befunde` (Z. 38–39)
- **Behauptung in Prosa:** „Zwischen 13 und 15 Personen entscheidet allein die Wertung: Sind beide offen, ist das Ergebnis offen.“ (`## Befunde`: „Zwischen 13 und 15 hängt alles an dieser Wertung (`gruppe_dreizehn_haengt_an_wertung`).“)
- **Tatsächliche Aussage im Lean-Code:** Der Satz prüft nur zwei konkrete Einzelbeispiele (`gruppeZulaessig 13 .offen .offen = .offen ∧ gruppeZulaessig 14 .ja .offen = .offen`), nicht den Wert `15` und nicht allquantifiziert `∀ n z k, 13 ≤ n → n ≤ 15 → gruppeZulaessig n z k = Wertung.und z k`.

### 3.2 `AustrianLawLean/TSchischG/Lehrkraefte.lean` — `diplomschilehrer_fremdes_fach_nur_vertretung` (Z. 180–185) und `## Befunde` (Z. 56–57)
- **Behauptung in Prosa:** „Ein Diplomschilehrer ist für Snowboard und Langlauf nur vorgesehen, wenn die vorrangige Lehrkraft nicht zur Verfügung steht. **Im alpinen Fach ist er stets vorgesehen.**“
- **Tatsächliche Aussage im Lean-Code:** Bewiesen wird nur die eine Implikationsrichtung `vorgesehen .diplomSchilehrer fach g v = true → fach = .alpin ∨ ((fach = .snowboard ∨ fach = .langlauf) ∧ v = false)`. Der zweite Satz („Im alpinen Fach ist er stets vorgesehen“, also `∀ g v, vorgesehen .diplomSchilehrer .alpin g v = true`) wird nicht mitbewiesen; die Implikation wäre auch bei `vorgesehen .diplomSchilehrer .alpin g v = false` wahr.

### 3.3 `AustrianLawLean/FHG/Zugang.lean` — `rueckerstattungPflicht` (Z. 302–305) und `rueckerstattung_beispiele` (Z. 307–310)
- **Befund (Bool-Projektion einer Wertung):** § 4 Abs 5a FHG knüpft die Rückerstattung der Kaution u. a. daran, ob die Person „die Zugangsvoraussetzungen erfüllt“. Dasselbe Modul modelliert die Zugangsvoraussetzungen (`universitaetsreife`, `bachelor`, `master`) ausdrücklich als wertungsabhängig mit Ausgang `.offen`. `rueckerstattungPflicht (echtUndRichtig zugangserfuellt : Bool) : Bool` projiziert diese Wertungsfrage jedoch stillschweigend auf `Bool` (und liefert `Bool`), ohne dass dies unter `## Nicht modelliert` (Z. 68–76) ausgewiesen wäre (dort ist nur die Echtheitsprüfung genannt).

### 3.4 `AustrianLawLean/TSchischG/Bewilligung.lean` — `voraussetzungen` (Z. 211), `erteilung` (Z. 225–227) und `erteilung_alle_ausgaenge` (Z. 265–272)
- **Befund (Bool-Projektion einer Wertung / Spannung zu `## Nicht modelliert`):** In `## Nicht modelliert` (Z. 61) wird offengelegt, dass `verlaesslich` nur die Regelfälle des § 5 Abs 4 Satz 1 prüft („Lücke, kein ‚ja‘ im Rechtssinn“). In `voraussetzungen` (Z. 211) wird `verlaesslich a.verurteilungen` dennoch über `Wertung.ofBool` zu `Wertung.ja` erhoben, sodass `erteilung beispielAntrag` den Ausgang `.ja` ergibt. Die Docstrings zu `erteilung` (Z. 225: „`ja`: alle Voraussetzungen stehen fest“) und `erteilung_alle_ausgaenge` (Z. 265: „`ja` (alles erfüllt)“) behaupten damit eine feststehende Erfüllung, die das Modell für die Verlässlichkeit gerade nicht leistet.

### 3.5 `AustrianLawLean/FHG/Anerkennung.lean` — `gesamt_hoechstens_90` (Z. 127–131), `postsekundaer_zaehlt_nicht` (Z. 163–166), `konservatorium_zaehlt_nicht` (Z. 168–171) und `bhs_zaehlt` (Z. 173–176)
- **Befund (nicht ausgewiesene Definitionsentfaltungen als Befund verkauft):** `postsekundaer_zaehlt_nicht`, `konservatorium_zaehlt_nicht` und `bhs_zaehlt` tragen im Docstring das Präfix `Befund:`, entfalten aber per `simp [schulpruefungenEcts, zaehltFuerDeckel]` nur einen einzelnen `cons`-Schritt der Definition. Ebenso liest `gesamt_hoechstens_90` lediglich die drei Konjunktionsglieder aus `zulaessig` zurück. Keiner dieser Sätze ist im Docstring als Definitionsentfaltung ausgewiesen.

### 3.6 `AustrianLawLean/FHG/Zugang.lean` — `reife_ja` (Z. 145–148), `bachelor_reife_ja` (Z. 156–159), `master_fh_bachelor_ja` (Z. 239–241) und `zusatz_frist_hoechstens_drittes_semester` (Z. 285–289)
- **Befund (nicht ausgewiesene Definitionsentfaltungen als Befund verkauft):** `bachelor_reife_ja` (`cases b <;> rfl`) und `master_fh_bachelor_ja` (`cases a <;> rfl`) geben wörtlich den ersten Pattern-Match-Arm (`| .ja, _ => .ohneAuflage`) ihrer Definition wieder, sind aber als `Befund:` bezeichnet (im Gegensatz zum unmittelbar benachbarten `bachelor_beruflich_mit_zusatz`, Z. 161, das korrekt als „Ausgewiesen (folgt aus der Definition `bachelor`)“ markiert ist). Ebenso entfaltet `reife_ja` nur `universitaetsreife` per `simp`, und `zusatz_frist_hoechstens_drittes_semester` prüft nur, dass die beiden Rückgabeliterale `3` und `2` von `letztesSemester` im Intervall `[2, 3]` liegen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/TSchischG/Lehrkraefte.lean` — `alter_grenze_beidseitig` (Z. 339–342) und `zulassung_beispiele` (Z. 359–365)
- **Befund (fehlende beidseitige Grenzabsicherung):** Von den drei modellierten Altersgrenzen in `mindestalter` (16, 17, 18 Jahre) ist nur die 17-Jahres-Grenze beidseitig abgesichert (`alter_grenze_beidseitig` und `zulassung_beispiele`). Für 16 Jahre (§§ 18, 26, 30 TSchischG) fehlt jeder Grenzsatz im Modul; für 18 Jahre (§§ 22, 32b TSchischG) prüft `zulassung_beispiele` (Z. 362) nur die positive Seite (`⟨2028, 3, 12⟩ = .ja`), nicht den Vortag (`⟨2028, 3, 11⟩ = .nein`).
- **Vorschlag für fehlende Sätze:**
  - `zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 11⟩ = .nein ∧ zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 12⟩ = .ja`
  - `zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .monate 3⟩ ⟨2028, 3, 11⟩ = .nein`

### 4.2 `AustrianLawLean/TSchischG/Bewilligung.lean` — `fortbildung_noetig_aber_fehlt` (Z. 148–152)
- **Befund (anachronistisches Beispiel):** Im Beispiel ist der Antragstag der 2. März 2025 (`⟨2025, 3, 2⟩`), die Schiführer-, Snowboardlehrer- und Langlauflehrerprüfung sind aber auf Jänner 2026 (`⟨2026, 1, 11⟩` bis `⟨2026, 1, 13⟩`) datiert — zehn Monate *nach* Antragstellung. Der Test wird nur grün, weil `befaehigt` nicht prüft, ob die Prüfungsdaten vor dem Antragstag liegen.

### 4.3 `AustrianLawLean/TSchischG/Vorbehalt.lean` — `vereinsausnahme_nein_trotz_umgehung_offen` (Z. 196–200)
- **Befund (Docstring-Überschuss):** Der Docstring nennt am Ende zusätzlich „bei Z 1 bis 3 gegeben entscheidet Z 4 allein“, was nicht in diesem Satz, sondern erst im nachfolgenden Satz `vereinsausnahme_entscheidet_umgehung` (Z. 202–205) bewiesen wird.

### 4.4 `AustrianLawLean/TSchischG/Lehrkraefte.lean` — `vorgesehen` (Z. 136)
- **Befund (Verweis ins Leere):** Der Docstring verweist für die nicht gemessene „vorübergehende“ Dauer der Vertretung auf „`Nicht modelliert` in `Betrieb`“. In `AustrianLawLean/TSchischG/Betrieb.lean` (Z. 48–57) wird diese Frage jedoch gar nicht erwähnt.

### 4.5 `AustrianLawLean/TSchischG/Bewilligung.lean` — `getilgte_verurteilung_schadet_nicht` (Z. 95–97), `ungetilgte_vermoegensstraftat_unverlaesslich` (Z. 99–101) und `allein_kein_buero_noetig` (Z. 250–254)
- **Befund (nicht ausgewiesene Definitionsentfaltungen):** Alle drei Sätze entfalten lediglich einzelne Zweige von `verlaesslich` bzw. `voraussetzungen` per `simp`, ohne dies im Docstring als Definitionsentfaltung auszuweisen.

### 4.6 `AustrianLawLean/Fragen/Schischulen.lean` — `frage_tod_in_der_saison` (Z. 43–49)
- **Befund (einseitiger Randfall in der Frage):** Die Antwort betont „bis 15. Mai 2027 (Lesart: einschließlich)“, der Satz prüft aber nur `fortbetriebBerechtigt ⟨2026, 12, 20⟩ ⟨2027, 5, 16⟩ = false` (nicht `⟨2027, 5, 15⟩ = true`, das nur in `TSchischG/Betrieb.lean` steht).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 6, Klasse 4: 6

## Erledigung

* 2.1 und 2.2: wie im Bericht zur Gesamtprüfung (Fortbetrieb: Text und Beispiele; `tatbestandLitA`: Anbieten nur für Schiunterricht gleichgehalten, Satz auf `Art.unterricht` eingeschränkt und als ausgewiesen gekennzeichnet).
* 3.1: `gruppe_dreizehn_haengt_an_wertung` ist jetzt für jede Größe von 13 bis 15 allquantifiziert (`= Wertung.und z k`), die Einzelwerte stehen als Beispiele.
* 3.2: Prosa und Docstring zu `diplomschilehrer_fremdes_fach_nur_vertretung` sagen nur noch, was der Satz beweist.
* 3.3: `rueckerstattungPflicht` dokumentiert, dass `zugangserfuellt` die bereits entschiedene Frage ist.
* 3.4: wie 2.1 des anderen Berichts. 3.5, 3.6, 4.5: Sätze, die nur Definitionen entfalten, heißen jetzt „Ausgewiesen“ statt „Befund“ (FHG); in `TSchischG/Bewilligung` bleibt der Hinweis in den Docstrings der Sätze als einfache Beispiele.
* 4.1, 4.2, 4.4, 4.6: Grenzsätze 16/18 Jahre, Beispieldaten, Verweis, Randfall 15. Mai 2027 in `frage_tod_in_der_saison`. 4.3 (Docstring-Überschuss in `vereinsausnahme_nein_trotz_umgehung_offen`) bleibt unverändert, klasse 4.

## Erledigung (Endprüfung)

* 3.4 (und 2.1 des anderen Berichts) jetzt im Code behoben: `TSchischG.Bewilligung.voraussetzungen` setzt die Verlässlichkeit außerhalb der Regelfälle auf die Wertung `Antrag.verlaesslichSonst` statt auf `ja`; Satz `ohne_regelfall_bleibt_verlaesslichkeit_wertung`.
