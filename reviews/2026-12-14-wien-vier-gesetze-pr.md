# Semantische Prüfung: Paket der vier Wiener Landesgesetze (WrBaumSchG, WrKGG, WrWettG, WWFSG)

**Prüfumfang:** 19 neue Lean-Dateien aus vier Wiener Landesgesetzen samt zugehörigen Fragen und Fällen, geprüft gegen die jeweiligen RIS-Gesetzestexte in `sources/` nach dem Standard `semantische-pruefung` (`SKILL.md`):

1. **Wiener Baumschutzgesetz (WrBaumSchG):** `AustrianLawLean/WrBaumSchG/Schutz.lean`, `AustrianLawLean/WrBaumSchG/Bewilligung.lean`, `AustrianLawLean/WrBaumSchG/Strafen.lean`, `AustrianLawLean/Fragen/Baumschutz.lean`, `AustrianLawLean/Faelle/Baumfaellung.lean`
2. **Wiener Kindergartengesetz (WKGG / WrKGG):** `AustrianLawLean/WrKGG/Gruppen.lean`, `AustrianLawLean/WrKGG/Personal.lean`, `AustrianLawLean/WrKGG/Betrieb.lean`, `AustrianLawLean/Fragen/WienerKindergarten.lean`, `AustrianLawLean/Faelle/Kindergartenplatz.lean`
3. **Wiener Wettengesetz (WrWettG):** `AustrianLawLean/WrWettG/Bewilligung.lean`, `AustrianLawLean/WrWettG/Spielerschutz.lean`, `AustrianLawLean/Fragen/Wetten.lean`, `AustrianLawLean/Faelle/Wettlokal.lean`
4. **Wiener Wohnbauförderungs- und Wohnhaussanierungsgesetz (WWFSG):** `AustrianLawLean/WWFSG/Beguenstigte.lean`, `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, `AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean`, `AustrianLawLean/Fragen/Wohnbaufoerderung.lean`, `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`

**Gesamteindruck:** Alle vier Gesetzespakete sind handwerklich sorgfältig modelliert. Insbesondere sind keine verdrehten Ungleichungen oder Rundungsfehler (Klasse 1) vorhanden, alle wörtlichen RIS-Zitate stimmen mit den hinterlegten Volltexten überein, Strukturen verzichten konsequent auf stille `Bool`-Voreinstellungen und die `Wertung`-Logik („feststehend schlägt offen“) ist durchgehend konsistent umgesetzt. Die nachstehenden Funde betreffen vier direkte sachliche Widersprüche bzw. unehrliche Randfall-Ausgaben (Klasse 2), sechs überzogene Prosa-Behauptungen bzw. fehlende Vorbedingungen (Klasse 3) sowie 17 kleinere Unschärfen und Abdeckungslücken bei Randfällen/Beispielen (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

*Keine Funde.* Alle Ungleichungen, Implikationen, Kreuzmultiplikationen, Monotonie-Sätze und Ganzzahl-Rundungsformeln (u. a. `aufrunden10`, `nachAbs2a`, `rundeZehnEuro`, `berechnungsgrundlage`, `rueckzahlung`, `stundenAbs4`, `elternabendPflicht`, `weitereAnzeigeZulaessig`, `grundgarantieCent`, `mindest_nie_ueber_hoechst`) wurden mit dem Richtungstest geprüft und sind korrekt.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Heutiger Einheitssatz schlägt auf Stichtage vor dem 15. 1. 2024 durch
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Bewilligung.lean`, Z. 299–302
* **Bezeichner:** `einheitssatz`
* **Behauptung im Docstring:** „§ 9 Abs 3: Einheitssatz in Cent nach dem Wortlaut der am Stichtag geltenden Fassung: 5.000 Euro bis zum 31. 12. 2026 (`LWI40016883`), 5.230 Euro ab 1. 1. 2027 (`LWI40018471`).“
* **Rechtstext (`LWI40016883`):** § 9 Abs 3 WrBaumSchG in der Fassung LGBl. Nr. 19/2024 gilt laut RIS-Kopfdaten erst ab **15. 1. 2024** (bis 31. 12. 2026); vor dem 15. 1. 2024 galt ein anderer (niedrigerer) Einheitssatz.
* **Tatsächliche Aussage im Lean-Code:** `if Datum.lt stichtag ⟨2027, 1, 1⟩ then 500000 else 523000` prüft kein Unterdatum und wendet den ab 2024 geltenden Betrag pauschal auf alle früheren Stichtage an.
* **Gegenbeispiel:** `einheitssatz ⟨2023, 6, 1⟩ = 500000` (5.000 Euro), obwohl am 1. 6. 2023 die Fassung `LWI40016883` noch nicht in Kraft war. Erforderlich wäre ein ehrlicher Ergebnistyp (`Option Nat`) mit `none` für Stichtage vor dem 15. 1. 2024.

### 2.2 Unehrlicher Ergebnistyp (`true` für „nicht geregelt“) in `weitereAnzeigeZulaessig`
* **Datei & Zeilen:** `AustrianLawLean/WrKGG/Personal.lean`, Z. 323–335
* **Bezeichner:** `weitereAnzeigeZulaessig`, `weitereAnzeige_grenzen`
* **Rechtstext (`LWI40016940`, § 3b Abs 6 WKGG):** „Sollte bereits in der Hälfte aller Gruppen eines Kindergartens nicht entsprechend ausgebildetes Betreuungspersonal eingesetzt sein, so ist eine weitere Anzeige gemäß Abs. 1 nicht zulässig. Dies gilt nicht für Gruppen gemäß § 3 Abs. 1 Z 2.“
* **Behauptung vs. Lean-Code:** Die Funktion hat den Rückgabetyp `Bool`: `sonderform || decide (2 * gruppenBetroffen < gruppenGesamt)`. Der Docstring von `weitereAnzeige_grenzen` (Z. 329–330) räumt ausdrücklich ein: „Sonderform immer zulässig (auch in einem Randfall mit null Gruppen, den der Wortlaut nicht regelt)“ — und testet diesen Randfall in `weitereAnzeige_grenzen` nicht einmal. Ein vom Gesetz nicht geregelter Fall (`gruppenGesamt = 0`) darf aber nicht als `true` („zulässig“) ausgegeben werden (vgl. den eigenen Stil in `WrKGG/Gruppen.lean`, wo `stundenAbs4 0 = none` und `ausreichend 0 _ _ = none` liefern).
* **Gegenbeispiel:** `weitereAnzeigeZulaessig 0 0 true = true` (und sogar `weitereAnzeigeZulaessig 0 5 true = true`). Rückgabetyp sollte `Option Bool` mit `none` für `gruppenGesamt = 0` sein.

### 2.3 Subsumtion einer Pflicht der Leitung (§ 4 Abs 4 WKGG) unter die Träger-Strafnorm (§ 13 Abs 3 WKGG)
* **Dateien & Zeilen:** `AustrianLawLean/Faelle/Kindergartenplatz.lean`, Z. 37–38 und 86–90; `AustrianLawLean/WrKGG/Betrieb.lean`, Z. 246–247
* **Bezeichner:** `fall_elternabend`, `Uebertretung.elternpflichtVerletzt`
* **Rechtstext:**
  * **§ 4 Abs 4 WKGG (`LWI40015677`):** „Wenn die Erziehungsberechtigten von mindestens einem Viertel der Kinder des Kindergartens dies schriftlich verlangen, ist **von der Leiterin oder dem Leiter des Kindergartens** für einen Zeitpunkt innerhalb der nächsten drei Betriebswochen ein Elternabend einzuberufen.“
  * **§ 13 Abs 3 WKGG (`LWI40015683`):** „**Die Trägerin oder der Träger** begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 500 Euro zu bestrafen, wenn **sie/er den ihr/ihm in § 4 auferlegten Verpflichtungen** nicht nachkommt.“
* **Widerspruch:** § 4 WKGG trennt ausdrücklich zwischen Pflichten der Trägerin/des Trägers (Abs 1 und Abs 6) und Pflichten der Leiterin/des Leiters (Abs 3, 4 und 5). § 13 Abs 3 sanktioniert nach dem Wortlaut nur die der Trägerin/dem Träger in § 4 auferlegten Pflichten. Dennoch behauptet `Faelle/Kindergartenplatz.lean` (Z. 37–38) ohne Kennzeichnung als Lesart/Annahme: „die Leiterin muss einberufen, der Termin liegt in den nächsten drei Betriebswochen. Unterbleibt es, droht dem Träger eine Geldstrafe bis zu 500 Euro (§ 13 Abs 3)“, und `fall_elternabend` (Z. 87–90) verknüpft `elternabendPflicht 24 6 = true` unmittelbar mit `hoechststrafeEuro .elternpflichtVerletzt = 500`. In `Betrieb.lean` (Z. 246) fehlt im Docstring von `elternpflichtVerletzt` ebenfalls die Einschränkung auf die der Trägerin/dem Träger auferlegten Pflichten.

### 2.4 Unzutreffende Normbehauptung zu „Livewetten nach § 13 Abs 2“
* **Datei & Zeilen:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, Z. 116
* **Bezeichner:** Abschnitt `## Nicht modelliert` (Dateikopf)
* **Behauptung in der Prosa:** „Livewetten in Betriebsstätten mit Wettterminals nach § 13 Abs 2 und die Stilllegung von Wettterminals (§ 14).“
* **Rechtstext (`LWI40014285`, § 13 Abs 2 WrWettG):** § 13 Abs 2 regelt **keine** Livewetten, sondern ausschließlich technische Beschaffenheits- und Nutzungsanforderungen an Wettterminals (lit a: Gerätetype/Seriennummer; lit b: Sicherung gegen Stromausfall/EMV; lit c: Papierbestätigung; lit d: Ergebnis-/Zwischenstandsanzeige *nach Abschluss* jeder sportlichen Veranstaltung; lit e: Eigentümerhinweis). Livewetten sind in §§ 16a lit b, 19 Abs 8 Z 5 und 25 Abs 1 Z 4 geregelt.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `ein_grund_genuegt` behauptet „Jeder Grund“, beweist aber nur `z4`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Bewilligung.lean`, Z. 187–192
* **Bezeichner:** `ein_grund_genuegt`
* **Behauptung im Docstring:** „Befund: **Jeder Grund** allein gibt den Anspruch, auch wenn alle anderen offen sind.“
* **Tatsächliche Aussage im Lean-Code:** `theorem ein_grund_genuegt (g : Gruende) (h : g.z4 = .ja) : anspruch g = .anspruch` beweist dies ausschließlich für `z4`; die Gründe `z1`, `z2`, `z3`, `z5` und `z6` sind nicht mitbewiesen.

### 3.2 `ersatz_angefangene_15` nennt „Z 4 und Z 5“, beweist aber nur `.z4`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Bewilligung.lean`, Z. 75–76 (`## Befunde`) und Z. 254–258
* **Bezeichner:** `ersatz_angefangene_15`
* **Behauptung im Docstring / Befund:** „Bei **Z 4 und Z 5** ist die Zahl der Ersatzbäume die Zahl der angefangenen 15 cm …“
* **Tatsächliche Aussage im Lean-Code:** `∃ n, ersatz .z4 u = .genau n ∧ 15 * n - 15 < u ∧ u ≤ 15 * n` enthält `ersatz .z5 u` nicht.

### 3.3 `z1_nie_mehr_als_z4` nennt „(Z 1, 3, 6)“ und „(Z 4, 5)“, beweist aber weder `.z3` noch `.z5`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Bewilligung.lean`, Z. 79–80 (`## Befunde`) und Z. 271–276
* **Bezeichner:** `z1_nie_mehr_als_z4`
* **Behauptung im Docstring / Befund:** „Ab 1 cm Stammumfang verlangt das Verhältnis 1:1 (**Z 1, 3, 6**) nie mehr Ersatzbäume als die Staffel (**Z 4, 5**).“
* **Tatsächliche Aussage im Lean-Code:** `(ersatz .z1 u).hoechstzahl ≤ (ersatz .z4 u).hoechstzahl ∧ (ersatz .z6 u).hoechstzahl ≤ (ersatz .z4 u).hoechstzahl` deckt weder `.z3` noch `.z5` ab.

### 3.4 `zulaessig_schwer_grenzen` behauptet universelle Schranken für Z 1 bis 4, beweist aber nur 4 Punkte für `.verbotenerEingriff`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Strafen.lean`, Z. 133–138
* **Bezeichner:** `zulaessig_schwer_grenzen`
* **Behauptung im Docstring:** „Befund: **Jede Strafe der Z 1 bis 4 liegt, wenn zulässig, nie unter 1.000 und nie über 70.000 Euro**, und beidseitig an der Grenze …“
* **Tatsächliche Aussage im Lean-Code:** Der Satz prüft lediglich vier konkrete Zahlen (`99999`, `100000`, `7000000`, `7000001`) für eine einzige Übertretung (`.verbotenerEingriff`). Die allgemeine Aussage `∀ u c, u.schwer = true → zulaessig u c = true → 100000 ≤ c ∧ c ≤ 7000000` fehlt.

### 3.5 `zustaendigBeiEntfernung` liefert bei `0` Bäumen still `.magistrat`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Strafen.lean`, Z. 117–120
* **Bezeichner:** `zustaendigBeiEntfernung`
* **Rechtstext (`LWI40016888`, § 13 Abs 2 Z 3 WrBaumSchG):** Eine Verwaltungsübertretung begeht, wer „**einen Baum** entgegen den Bestimmungen der §§ 4 oder 5 ohne vorherige Bewilligung entfernt oder entfernen lässt“.
* **Tatsächliche Aussage im Lean-Code:** `if 20 < anzahl then .gericht else .magistrat` ordnet ohne Vorbedingung `1 ≤ anzahl` auch `0` Bäume der Zuständigkeit des Magistrats zu.
* **Gegenbeispiel:** `zustaendigBeiEntfernung 0 = .magistrat`, obwohl bei null entfernten Bäumen keine Übertretung vorliegt (`Option Zustaendig` oder Vorbedingung `1 ≤ anzahl` erforderlich).

### 3.6 `## Befunde` schreibt `assistenz_genuegt` einen nicht mitbewiesenen Negativteil zu
* **Datei & Zeilen:** `AustrianLawLean/WrKGG/Personal.lean`, Z. 66–68 (`## Befunde`) vs. Z. 253–257 (`assistenz_genuegt`) und Z. 264–272 (`nurAssistenz_beispiel`)
* **Bezeichner:** `assistenz_genuegt`
* **Behauptung in `## Befunde`:** „**Eine Assistenzpädagogin braucht nur die 16 Einheiten (`assistenz_genuegt`):** Wer nach § 3 Abs 2 Z 7 ausgebildet ist, kann an Stelle einer Elementar- oder Hortpädagogin eingesetzt werden, **an Stelle einer inklusiven Fachkraft nicht** …“
* **Tatsächliche Aussage im Lean-Code:** `assistenz_genuegt` beweist ausschließlich `untersagungsPflicht .elementar n = false ∧ untersagungsPflicht .hort n = false`. Der Negativteil für inklusive Stellen fehlt dort (und gilt allgemein auch nicht, wenn zusätzlich eine Elementar- oder Hortpädagogik-Ausbildung vorliegt); er wird nur für das konkrete Einzelbeispiel `nurAssistenz` in `nurAssistenz_beispiel` (Z. 267–272) gezeigt, das in `## Befunde` nicht zitiert wird.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Falscher Bezeichner `Eingriff.geschnitten` im Dateikopf
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Schutz.lean`, Z. 60 (vs. Z. 245)
* **Bezeichner:** `Eingriff.geschnitten` (tatsächlich `Eingriff.schneiden`)
* **Befund:** In den Annahmen/Lesarten steht in Backticks `Eingriff.geschnitten`; der Konstruktor in `inductive Eingriff` (Z. 245) heißt `Eingriff.schneiden`.

### 4.2 Beispiel-Docstring nennt „offene Beschädigung“, Code übergibt `.ja`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Schutz.lean`, Z. 279–286
* **Bezeichner:** `example` (Z. 282)
* **Befund:** Der Docstring (Z. 281) beschreibt den dritten Fall als „ein Schnitt mit offenem Pflegezweck und **offener Beschädigung** ist `offen`“, der Code (Z. 285) übergibt jedoch `verboten .ja (.schneiden ⟨.ja, .offen, .nein⟩ .ja) = .offen` (also `.ja`, nicht `.offen` für `beschaedigt`).

### 4.3 Fehlende Beispielabdeckung für Zweige von `schnittNichtVerboten` und `verboten`
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Schutz.lean`, Z. 231–286
* **Bezeichner:** `schnittNichtVerboten`, `verboten`
* **Befund:** Die zweite Alternative von § 3 Abs 2 Satz 1 (`zwingendOeffentlich = .ja`), der Fall `ohneGefaehrdung = .nein` bei `nurPflegezweck = .ja` sowie der positive Ausgang `.ja` für `Eingriff.lebensraum` und `Eingriff.beschaedigen` werden durch kein Beispiel abgedeckt.
* **Vorschlag:**
  ```lean
  example :
      verboten .ja (.schneiden ⟨.nein, .nein, .ja⟩ .ja) = .nein ∧
      verboten .ja (.schneiden ⟨.nein, .ja, .nein⟩ .ja) = .ja ∧
      verboten .ja (.lebensraum .ja) = .ja ∧
      verboten .ja (.beschaedigen .ja) = .ja := by decide
  ```

### 4.4 `erstattungRechtzeitig` prüft keine Untergrenze ab Verzicht
* **Datei & Zeilen:** `AustrianLawLean/WrBaumSchG/Bewilligung.lean`, Z. 419–420
* **Bezeichner:** `erstattungRechtzeitig`
* **Befund:** `decide (geltendGemacht.jahr ≤ verzicht.jahr + 1)` prüft nicht, ob `geltendGemacht` überhaupt am oder nach dem Tag des Verzichts liegt (`erstattungRechtzeitig ⟨2026, 3, 15⟩ ⟨2025, 1, 1⟩ = true`), und nennt diese Vorbedingung auch nicht im Docstring.

### 4.5 Fehlender Verneinungsfall in `frage_fruehaufnahme`
* **Datei & Zeilen:** `AustrianLawLean/Fragen/WienerKindergarten.lean`, Z. 18–23
* **Bezeichner:** `frage_fruehaufnahme`
* **Befund:** Die Antwort nennt ausdrücklich „(bejaht ist die Aufnahme zulässig, **verneint nicht**)“, das Theorem prüft aber nur `.offen` und `.ja`, nicht `.nein`.
* **Vorschlag:** Ergänzung um `∧ aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .nein = .unzulaessig`.

### 4.6 Ungenauer Gesetzesbegriff in `frage_hort_inklusion`
* **Datei & Zeilen:** `AustrianLawLean/Fragen/WienerKindergarten.lean`, Z. 48
* **Bezeichner:** `frage_hort_inklusion`
* **Befund:** Die Frage spricht von „**besonderem** Betreuungsbedarf“ statt vom gesetzlichen Fachbegriff „**erhöhten** Betreuungsbedarf“ (§ 3c Abs 1 WKGG, `LWI40016942`).

### 4.7 Abweichung zwischen `## Befunde` und `strafen_grenzen`
* **Datei & Zeilen:** `AustrianLawLean/WrKGG/Betrieb.lean`, Z. 76–77 (`## Befunde`) vs. Z. 262–267 (`strafen_grenzen`)
* **Bezeichner:** `strafen_grenzen`
* **Befund:** `## Befunde` nennt „verspätete Meldungen“ (`meldepflichtVersaeumt`) und sagt, die Verletzung der Elternrechte nach § 4 wiege „am wenigsten“. `strafen_grenzen` prüft stattdessen `hoechstzahlUeberschritten = 3000` und beweist nur die obere Schranke (`∀ u, hoechststrafeEuro u ≤ hoechststrafeEuro .betriebOhneBewilligung`), nicht die untere (`∀ u, hoechststrafeEuro .elternpflichtVerletzt ≤ hoechststrafeEuro u`).
* **Vorschlag:** Ergänzung in `strafen_grenzen` um `∧ hoechststrafeEuro .meldepflichtVersaeumt = 3000 ∧ (∀ u, hoechststrafeEuro .elternpflichtVerletzt ≤ hoechststrafeEuro u)`.

### 4.8 `entziehungLesartSumme`: Ausgang `false` (untere Seite der Schwelle `2`) fehlt im Beispiel
* **Datei & Zeilen:** `AustrianLawLean/WrWettG/Bewilligung.lean`, Z. 414–420
* **Bezeichner:** `entziehungLesartSumme`
* **Befund:** Das Beispiel (Z. 419–420) testet `entziehungLesartSumme` nur für `true` (`[1, 1]`, `[2, 0]`), nicht für `false` (Summe `< 2`).
* **Vorschlag:** Ergänzung um `entziehungLesartSumme [1, 0] = false`.

### 4.9 `entziehungWegenFehlenderAnzeige`: Verspätete Anzeige (`some a` → `true`) fehlt im Beispiel
* **Datei & Zeilen:** `AustrianLawLean/WrWettG/Bewilligung.lean`, Z. 454–469
* **Bezeichner:** `entziehungWegenFehlenderAnzeige`
* **Befund:** Für den Zweig `some a` testet das Beispiel nur die rechtzeitige Anzeige (`some ⟨2026, 2, 28⟩` → `false`), nicht die verspätete Gegenseite (`some ⟨2026, 3, 1⟩` → `true`), obwohl der Docstring dafür eine ausdrückliche Lesart formuliert.
* **Vorschlag:** Ergänzung um `entziehungWegenFehlenderAnzeige ⟨2025, 12, 31⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ = true`.

### 4.10 `imGrundrahmen`: Zifferngrenzen `0` (`false`) und `18` (`true`) nicht beidseitig getestet
* **Datei & Zeilen:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, Z. 485–487 und 505–511
* **Bezeichner:** `imGrundrahmen`
* **Befund:** Das Beispiel prüft `ziffer = 1` (`true`) und `ziffer = 19` (`false`), aber weder die untere Gegenseite `ziffer = 0` (`false`) noch die obere Grenze `ziffer = 18` (`true`).
* **Vorschlag:** Ergänzung um `imGrundrahmen 0 220000 = false ∧ imGrundrahmen 18 220000 = true`.

### 4.11 `betriebszeitErlaubt`: Nicht modellierte Ausnahme des § 18 Abs 1 Satz 2 unerwähnt
* **Datei & Zeilen:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, Z. 109–117 und 393–396
* **Bezeichner:** `betriebszeitErlaubt`
* **Befund:** § 18 Abs 1 Satz 2 WrWettG (`LWI40012704`) erlaubt auf Antrag bescheidmäßige Verlängerungen der Öffnungszeiten aus Anlass internationaler sportlicher Großereignisse. Weder der Docstring von `betriebszeitErlaubt` (der pauschal `§ 18 Abs 1` zitiert) noch `## Nicht modelliert` erwähnt diese Ausnahme.

### 4.12 `frage_geburtstag`: Prosa verengt Teilnahmeverbot auf Minderjährigkeit
* **Datei & Zeilen:** `AustrianLawLean/Fragen/Wetten.lean`, Z. 16–23
* **Bezeichner:** `frage_geburtstag`
* **Befund:** Die Antwort sagt „verbietet die Wette **nur** Personen, die das 18. Lebensjahr noch nicht vollendet haben (§ 25 Abs 1 Z 1)“, während nach § 19 Abs 1 auch selbstgesperrte Personen ausgeschlossen sind und der Lean-Satz stillschweigend `selbstgesperrt := false` setzt. Ein kurzer Zusatz „(sofern keine Selbstsperre vorliegt, § 19 Abs 1)“ stellt die Übereinstimmung her.

### 4.13 `Faelle/Wettlokal.lean`: Verwendete `§§ 2 und 3` fehlen in der Normaufzählung
* **Datei & Zeilen:** `AustrianLawLean/Faelle/Wettlokal.lean`, Z. 8, 38 und 56–58
* **Bezeichner:** `terminals_brauchen_vermittler`, Dateikopf / `## Verwendete Normen`
* **Befund:** `terminals_brauchen_vermittler` verwendet `darfAusueben` und `terminalbetrieb` (§ 2 Z 1 bis 3, § 3 WrWettG); in den Normaufzählungen (Z. 8 und Z. 38) stehen nur `§§ 6, 11, 12, 19, 21d, 25`.

### 4.14 Ungenaue Befund-Überschrift zu Zehn-Euro-Beträgen bei `hoechstzulaessig`
* **Datei & Zeilen:** `AustrianLawLean/WWFSG/Beguenstigte.lean`, Z. 68–70 (`## Befunde`) und Z. 259–267 (`hoechstzulaessig_ohne_rest`)
* **Bezeichner:** `grenzeAbs2_zehn_euro`, `hoechstzulaessig_ohne_rest`
* **Befund:** Die fette Überschrift „**Die Grenzen sind ganze Zehn-Euro-Beträge** (`grenzeAbs2_zehn_euro`, `hoechstzulaessig_ohne_rest`)“ gilt nur für `grenzeAbs2`. Nach dem Aufschlag von 140 vH oder 160 vH (`hoechstzulaessig`) entsteht zwar immer ein ganzer Euro-Betrag (Vielfaches von 2 Euro), aber kein zwingendes Vielfaches von 10 Euro (Gegenbeispiel: bei `beispielIndex = ⟨1342, 1000⟩` und 1 Person gilt `grenzeAbs2 = 34.220 €`, aber `hoechstzulaessig = 47.908 €`, `4790800 % 1000 = 800 ≠ 0`).

### 4.15 Unvollständige Ausgangsabdeckung für `Ergebnis.beguenstigtW`
* **Datei & Zeilen:** `AustrianLawLean/WWFSG/Beguenstigte.lean`, Z. 353–356 und 457–462
* **Bezeichner:** `Ergebnis.beguenstigtW`, `ueber_grenze_schlaegt_offen`
* **Befund:** Von den drei Ausgängen von `Ergebnis.beguenstigtW` werden nur `.offen` und `.nein` (bei Einkommensüberschreitung) getestet; der Ausgang `.ja` sowie `.nichtAnwendbar.beguenstigtW = .nein` fehlen.
* **Vorschlag:**
  ```lean
  example :
      (pruefen none (beispielMiete 5320000 .ja)).beguenstigtW = .ja ∧
      (pruefen none { beispielMiete 0 .ja with wohnform := .geschaeftsraum }).beguenstigtW = .nein := by decide
  ```

### 4.16 Unspezifischer Absatzverweis „nach Abs 3“ statt „nach § 19 Abs 3“
* **Datei & Zeilen:** `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, Z. 98–101
* **Bezeichner:** `Lesarten und Annahmen` (5), `jahreszinsen`
* **Befund:** Unmittelbar nach Punkt (4), in dem „In Abs 3“ auf **§ 17 Abs 3** verweist, schreibt Punkt (5) „Die Zinsen nach Abs 3 stehen als Jahresbetrag (`jahreszinsen`)“ und meint **§ 19 Abs 3**, ohne `§ 19` zu nennen.

### 4.17 Fehlender Fassungshinweis für den Einzug 2014 in `Faelle/GefoerderteMietwohnung.lean`
* **Datei & Zeilen:** `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`, Z. 10–16 und 42–46
* **Bezeichner:** Sachverhalt / `## Nicht modelliert`
* **Befund:** Bewerbung und Einzug liegen im Jahr 2014, die Prüfung nutzt aber die Module auf Basis der Fassung ab 1. Jänner 2025 (`LWI40017123`, LGBl. Nr. 42/2024). Da die verwendeten Grundbeträge bereits vor 2006 galten, entsteht kein falscher Betrag; ein kurzer Hinweis unter `## Nicht modelliert`, dass auch für den Einzug 2014 die Fassung 2025/2026 zugrunde gelegt wird, fehlt jedoch.

---

Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 6, Klasse 4: 17

## Erledigung

| Nr. | Ergebnis |
|---|---|
| 3.1 | behoben: `ein_grund_genuegt` beweist jetzt für jeden der sechs Gründe (Disjunktion über z1 bis z6) |
| 3.2 | behoben: `ersatz_angefangene_15` beweist Z 4 und Z 5 |
| 3.3 | behoben: `z1_nie_mehr_als_z4` quantifiziert über Z 1, 3, 6 gegen Z 4, 5 |
| 3.4 | behoben: `zulaessig_schwer_grenzen` enthält die allgemeine Schranke für jede schwere Übertretung, die Randwerte bleiben |
| 3.5 | behoben (Prosa): Docstring nennt die Vorbedingung `1 ≤ anzahl`; Definition unverändert |
| 3.6 | behoben: `## Befunde` trennt `assistenz_genuegt` (Elementar, Hort) vom Beispiel `nurAssistenz_beispiel` (inklusive Stellen) |
| 4.1 | behoben: `Eingriff.schneiden` |
| 4.2 | behoben: Docstring nennt jetzt „offenem Pflegezweck, der den Baum beschädigt“ |
| 4.3 | behoben: weiteres Beispiel für zweite Alternative, `ohneGefaehrdung = .nein`, `lebensraum`, `beschaedigen` |
| 4.4 | behoben (Prosa): Docstring nennt, dass nur die Obergrenze geprüft wird |
| 4.5 | behoben: Verneinungsfall `.nein = .unzulaessig` in `frage_fruehaufnahme` ergänzt |
| 4.6 | behoben: „erhöhtem Betreuungsbedarf“ (Wortlaut im RIS-Cache bestätigt) |
| 4.7 | behoben: `strafen_grenzen` um 3000 für verspätete Meldung und die untere Schranke ergänzt |
| 4.8 | behoben: Beispiel `entziehungLesartSumme [1, 0] = false` (auch Lesart A) |
| 4.9 | behoben: Beispiel verspätete Anzeige ergibt `true` |
| 4.10 | behoben: Ziffern 0 und 18 im Beispiel |
| 4.11 | behoben: § 18 Abs 1 Satz 2 im Docstring von `betriebszeitErlaubt` und unter `## Nicht modelliert` genannt |
| 4.12 | behoben: Antwort nennt die Selbstsperre (§ 19 Abs 1) und die Annahme |
| 4.13 | behoben: §§ 2 und 3 in beiden Normaufzählungen |
| 4.14 | behoben: Befund trennt `grenzeAbs2` (Zehn-Euro-Beträge) von `hoechstzulaessig` (ganzer Betrag, Vielfaches von 14 bzw. 16 Euro); Review-Rechnung geprüft (Vielfaches von 14 Euro, nicht von 10) |
| 4.15 | behoben: Beispiele für `.ja` und `nichtAnwendbar` (Geschäftsraum) |
| 4.16 | behoben: „nach § 19 Abs 3“ |
| 4.17 | behoben: Hinweis unter `## Nicht modelliert`, dass die Fassung 2025 auch für den Einzug 2014 zugrunde liegt |

### Klasse 2 (vom Bearbeiter vor den Funden der Klassen 3 und 4 behoben)

| Fund | Erledigung |
|---|---|
| 2.1 | behoben: `WrBaumSchG.Bewilligung.einheitssatz` liefert `Option Nat`; vor dem 15. 1. 2024 `none` (die damalige Fassung ist nicht modelliert), Beispiele und Fragen angepasst, Satz `einheitssatz_wechsel` zeigt beide Seiten. |
| 2.2 | behoben: `WrKGG.Personal.weitereAnzeigeZulaessig` liefert `Option Bool`; ohne Gruppen `none`, Beispiel in `weitereAnzeige_grenzen`. |
| 2.3 | behoben (Prosa): Fall, Docstring von `Uebertretung.elternpflichtVerletzt` und Satzbeschreibung sagen, dass § 13 Abs 3 die dem Träger in § 4 auferlegten Pflichten nennt und dass die Erfassung der Pflicht der Leiterin aus § 4 Abs 4 offen ist. |
| 2.4 | behoben (Prosa): „Nicht modelliert“ nennt § 13 Abs 2 jetzt als technische Anforderungen an Wettterminals. |
