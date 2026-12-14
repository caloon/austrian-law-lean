# Semantische Prüfung: Wiener Landesgesetze (WrBaumSchG, WrKGG, WrWettG, WWFSG)

Geprüft wurden ausschließlich die Lean-Aussagen (`theorem` und `example`), Docstrings, `## Befunde`-Abschnitte, `site/befunde.md` (Z. 335–338) sowie die zugehörigen `Fragen/`- und `Faelle/`-Dateien der vier Wiener Landesgesetze:

* **Wiener Baumschutzgesetz:** `AustrianLawLean/WrBaumSchG/Schutz.lean`, `Bewilligung.lean`, `Strafen.lean`, `AustrianLawLean/Fragen/Baumschutz.lean`, `AustrianLawLean/Faelle/Baumfaellung.lean`
* **Wiener Kindergartengesetz:** `AustrianLawLean/WrKGG/Gruppen.lean`, `Personal.lean`, `Betrieb.lean`, `AustrianLawLean/Fragen/WienerKindergarten.lean`, `AustrianLawLean/Faelle/Kindergartenplatz.lean`
* **Wiener Wettengesetz:** `AustrianLawLean/WrWettG/Bewilligung.lean`, `Spielerschutz.lean`, `AustrianLawLean/Fragen/Wetten.lean`, `AustrianLawLean/Faelle/Wettlokal.lean`
* **Wiener Wohnbauförderungs- und Wohnhaussanierungsgesetz:** `AustrianLawLean/WWFSG/Beguenstigte.lean`, `Finanzierungsbeitrag.lean`, `Eigenmittelersatz.lean`, `AustrianLawLean/Fragen/Wohnbaufoerderung.lean`, `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`

## Gesamtbild

* **Keine leeren oder unerfüllbaren Hypothesen** in den geprüften Sätzen.
* **Keine inklusiven/exklusiven Grenzfehler** gegenüber dem jeweiligen zitierten Gesetzestext aus `sources/`.
* **Keine Abweichung zwischen Frage-Antwort und bewiesenem Theorem** in den vier `Fragen/`-Dateien; auch die vier `Faelle/`-Dateien stimmen mit ihren Sätzen überein.
* **Keine Funde der Klasse 1 oder Klasse 2.** Alle gefundenen Mängel betreffen Klasse 3 (Prosa verspricht mehr als der Satz beweist, insbesondere fehlende Allquantifizierungen oder fehlende Ziffern/Fälle) und Klasse 4 (nicht als Definitionsentfaltung ausgewiesene Sätze in `## Befunde`, Docstrings oder `site/befunde.md`, ein Alters-Off-by-one im Beispieltext, ein abweichendes Beispielargument und ein ungenauer Satzname mit Platzhalter).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/WrBaumSchG/Bewilligung.lean`, `ein_grund_genuegt` (Z. 187–192) — Klasse 3**
   * **Behauptung (Docstring Z. 187):** „Befund: Jeder Grund allein gibt den Anspruch, auch wenn alle anderen offen sind.“
   * **Tatsächliche Aussage im Lean-Code:** `theorem ein_grund_genuegt (g : Gruende) (h : g.z4 = .ja) : anspruch g = .anspruch` beweist dies ausschließlich für `g.z4 = .ja`. Die übrigen fünf Bewilligungsgründe (`z1`, `z2`, `z3`, `z5`, `z6`) werden im Satz nicht bewiesen.

2. **`AustrianLawLean/WrBaumSchG/Bewilligung.lean`, `ersatz_angefangene_15` (Z. 254–258; `## Befunde` Z. 75–76) — Klasse 3**
   * **Behauptung (Docstring Z. 254–255, `## Befunde` Z. 75–76):** „Bei Z 4 und Z 5 ist die Zahl der Ersatzbäume die Zahl der angefangenen 15 cm: Ein Baum mit Umfang `u ≥ 1` braucht `n` Ersatzbäume mit `15 · (n − 1) < u ≤ 15 · n`.“
   * **Tatsächliche Aussage im Lean-Code:** `theorem ersatz_angefangene_15 (u : Nat) (hu : 1 ≤ u) : ∃ n, ersatz .z4 u = .genau n ∧ 15 * n - 15 < u ∧ u ≤ 15 * n` beweist die Aussage nur für `.z4`, nicht für `.z5`.

3. **`AustrianLawLean/WrBaumSchG/Bewilligung.lean`, `z1_nie_mehr_als_z4` (Z. 271–276; `## Befunde` Z. 79–80) — Klasse 3**
   * **Behauptung (Docstring Z. 271, `## Befunde` Z. 79–80):** „Ab 1 cm Stammumfang verlangt das Verhältnis 1:1 (Z 1, 3, 6) nie mehr Ersatzbäume als die Staffel (Z 4, 5).“
   * **Tatsächliche Aussage im Lean-Code:** Der Satz beweist nur `(ersatz .z1 u).hoechstzahl ≤ (ersatz .z4 u).hoechstzahl ∧ (ersatz .z6 u).hoechstzahl ≤ (ersatz .z4 u).hoechstzahl`; die im Docstring genannten Ziffern `.z3` und `.z5` kommen im Satz nicht vor.

4. **`AustrianLawLean/WrBaumSchG/Strafen.lean`, `zulaessig_schwer_grenzen` (Z. 133–138) — Klasse 3**
   * **Behauptung (Docstring Z. 133–134):** „Befund: Jede Strafe der Z 1 bis 4 liegt, wenn zulässig, nie unter 1.000 und nie über 70.000 Euro, und beidseitig an der Grenze: 99.999 Cent nicht, 100.000 Cent ja; 7.000.000 Cent ja, 7.000.001 nicht.“
   * **Tatsächliche Aussage im Lean-Code:** Der Satz prüft lediglich vier konkrete Zahlenwerte (`99999`, `100000`, `7000000`, `7000001`) für einen einzigen Konstruktor (`.verbotenerEingriff`). Die allquantifizierte Aussage über alle Übertretungen der Z 1 bis 4 und alle zulässigen Beträge (`∀ u c, u.schwer = true → zulaessig u c = true → 100000 ≤ c ∧ c ≤ 7000000`) wird nicht bewiesen.

5. **`AustrianLawLean/WrKGG/Gruppen.lean`, `aufnahme_grenzen` (Z. 256–265) — Klasse 3**
   * **Behauptung (Docstring Z. 257–258):** „am 14. August 2026 unzulässig, gleich wie die Wertung ausgeht; am 15. November 2026 (dritter Geburtstag) zulässig, gleich wie die Wertung ausgeht.“
   * **Tatsächliche Aussage im Lean-Code:** Geprüft wird am 14. August 2026 nur die Wertung `.ja` (Z. 263) und am 15. November 2026 nur die Wertung `.nein` (Z. 264), nicht `∀ w : Wertung` (anders als in `aufnahme_alter_geht_vor`, Z. 283–286).

6. **`AustrianLawLean/WrKGG/Personal.lean`, `leiter_grenzen` (Z. 158–171) — Klasse 3**
   * **Behauptung (Docstring Z. 159–160):** „mit 13 Monaten oder mit 49 Einheiten ungeeignet, gleich wie die Wertung ausgeht; 59 Monate Erfahrung nie geeignet.“
   * **Tatsächliche Aussage im Lean-Code:** Alle drei Konjunkte (Z. 166, 167, 169) prüfen jeweils nur eine einzelne Wertung (`.ja`) und bei 59 Monaten nur feste übrige Parameter (`100`, `1`), statt über `w : Wertung` (bzw. alle übrigen Felder) zu quantifizieren.

7. **`AustrianLawLean/WrKGG/Betrieb.lean`, `inklusion_grenzen` (Z. 166–180) — Klasse 3**
   * **Behauptung (Docstring Z. 167–168):** „ohne Diagnose, ohne Konzept und mit Anzeige am 16. September (15. Tag nach der Kenntnis) nicht erfüllt, gleich wie die Wertung ausgeht.“
   * **Tatsächliche Aussage im Lean-Code:** Die Konjunkte (Z. 177–179) prüfen jeweils nur die Wertung `.offen`, nicht `∀ w : Wertung`. Dass auch `.ja` und `.nein` zu `.nichtErfuellt` führen, ergibt sich erst mittelbar aus `inklusion_monoton_exakt`, wird aber in `inklusion_grenzen` nicht mitbewiesen.

8. **`AustrianLawLean/WWFSG/Beguenstigte.lean`, `ueber_grenze_schlaegt_offen` (Z. 454–462; `## Befunde` Z. 73–74) — Klasse 3**
   * **Behauptung (Docstring Z. 454–456, `## Befunde` Z. 73–74):** „Liegt das Einkommen über der Grenze, ist das Ergebnis `einkommenUeberGrenze`, auch wenn die Absicht offen ist; liegt es darunter und die Absicht ist offen, ist das Ergebnis offen. Mit entschiedener Absicht ändert sich nichts an der Überschreitung.“
   * **Tatsächliche Aussage im Lean-Code:** Der Satz ist keine allgemeine Aussage über alle Anträge mit überschrittener Grenze, sondern ein konkretes `decide`-Beispiel (`beispielMiete 5320001`). Zudem enthält kein einziges Konjunkt eine Überschreitung (`5320001`) mit entschiedener Absicht (`.ja` oder `.nein`) — beide Konjunkte mit `5320001` setzen `absicht := .offen`. Der letzte Satz des Docstrings ist damit nicht einmal am Beispiel mitbewiesen.

---

## Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/WrBaumSchG/Schutz.lean`, unbenanntes `example` (Z. 279–286) — Klasse 4**
   * **Behauptung (Docstring Z. 280–281):** „ein Schnitt mit offenem Pflegezweck und offener Beschädigung ist `offen`.“
   * **Tatsächliche Aussage im Lean-Code:** In Z. 285 steht `verboten .ja (.schneiden ⟨.ja, .offen, .nein⟩ .ja) = .offen`; das Argument `beschaedigt` ist auf `.ja` gesetzt, nicht auf `.offen`.

2. **`AustrianLawLean/WrBaumSchG/Bewilligung.lean`, `## Befunde` (Z. 86) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 86):** Verweist auf `aufrunden10_*`.
   * **Tatsächlicher Stand im Code:** Es existiert nur ein einziger Satz namens `aufrunden10_eigenschaften` (Z. 350); der Platzhalter-Bezeichner ist ungenau.

3. **`AustrianLawLean/WrBaumSchG/Strafen.lean`, `verjaehrung_beginn`, `rahmen_z3`, `rahmen_z5`, `schwer_hoeher` (Z. 40–46, 127–164) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 40–46, Docstrings Z. 127–160):** Als Befunde geführt.
   * **Tatsächliche Aussage im Lean-Code:** `verjaehrungBeginn` gibt unmittelbar das zweite Argument zurück (`:= ersatzpflanzung`); `verjaehrung_beginn` ist zwar in `## Befunde` (Z. 45) als „ausgewiesen: das Beispiel entfaltet die Definition“ gekennzeichnet, nicht jedoch im eigenen Docstring (Z. 159–160). Ebenso entfalten `rahmen_z3`, `rahmen_z5` und `schwer_hoeher` lediglich die Fallunterscheidung und die festen Konstanten von `rahmen` (`1200000 < 7000000`, `2 < 6`), ohne dass dies in Docstrings oder `## Befunde` als Definitionsentfaltung ausgewiesen wäre.

4. **`AustrianLawLean/WrKGG/Gruppen.lean`, `aufnahme_alter_geht_vor` (Z. 281–286) — Klasse 4**
   * **Behauptung (Docstring Z. 282):** „ein zweijähriges Kind passt immer für lit a, ein fünfjähriges nie“.
   * **Tatsächliche Aussage im Lean-Code:** Das zweite Konjunkt (Z. 285) prüft Geburtsdatum `⟨2020, 6, 1⟩` am Stichtag `⟨2026, 9, 1⟩`. An diesem Tag ist das Kind 6 Jahre und 3 Monate alt, also **sechsjährig**, nicht fünfjährig (Off-by-one im Beispieltext).

5. **`AustrianLawLean/WrKGG/Personal.lean`, `einsatzEnde_august` (Z. 71, 305–308) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 71, Docstring Z. 305):** „Das Ende des Einsatzes liegt immer am 31. August (`einsatzEnde_august`, `einsatzEnde_grenze`)“.
   * **Tatsächliche Aussage im Lean-Code:** `kindergartenjahrEnde` (Z. 302–303) gibt in beiden `if`-Zweigen ein Datum mit Monat `8` und Tag `31` zurück; `einsatzEnde_august` entfaltet unmittelbar diese Definition (`split <;> simp`), ohne im Docstring oder in `## Befunde` als Definitionsentfaltung ausgewiesen zu sein.

6. **`AustrianLawLean/WrKGG/Betrieb.lean`, `z1_unabhaengig_vom_entscheidungszeitpunkt` (Z. 78–80, 279–282) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 78–80, Docstring Z. 279–280):** Als Befund / Rechtsprechungssatz geführt.
   * **Tatsächliche Aussage im Lean-Code:** `z1Erfasst` ist direkt als `if zumErwerb then .ja else ...` definiert; der Satz `z1Erfasst true e = .ja` beweist durch `simp [z1Erfasst]` lediglich den ersten Zweig der Definition, ist aber anders als `strafen_grenzen` in derselben Datei (Z. 76, 259) nicht als „ausgewiesen (folgt aus der Definition)“ markiert.

7. **`AustrianLawLean/WrWettG/Bewilligung.lean`, `feststehend_schlaegt_offen`, `ohne_grund_offen`, `je_terminal_zehntausend` (Z. 86–94, 159–163, 311–319) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 86–94, Docstrings Z. 159, 311, 316):** Als Befunde geführt.
   * **Tatsächliche Aussage im Lean-Code:** `feststehend_schlaegt_offen` (`simp [zuverlaessig, h]`), `ohne_grund_offen` (`simp [zuverlaessig, h, w, Wertung.nicht]`) und `je_terminal_zehntausend` (direkte Entfaltung von `+ 1000000 * wettterminals`) folgen unmittelbar aus den jeweiligen Definitionen, ohne in Docstrings oder `## Befunde` als „ausgewiesen“ gekennzeichnet zu sein (anders als `buchmacher_deckt_terminals_nicht` in derselben Datei, Z. 495).

8. **`AustrianLawLean/WrWettG/Spielerschutz.lean`, `livewette_zulaessig_gdw` (Z. 89–91, 381–386) und `site/befunde.md` (Z. 337) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 89–91 und `site/befunde.md` Z. 337):** Als Befund ohne Hinweis auf bloße Definitionsentfaltung geführt.
   * **Tatsächliche Aussage im Lean-Code:** Im Docstring (Z. 381) ist `livewette_zulaessig_gdw` ausdrücklich als „ausgewiesen, er entfaltet die Definition von `Livewette.zulaessig`“ markiert; genau diese Kennzeichnung fehlt in `## Befunde` (Z. 89–91) und in `site/befunde.md` (Z. 337), wo der Satz als Beleg für den Befund zitiert wird.

9. **`AustrianLawLean/WrWettG/Spielerschutz.lean`, `mit_schalter_zulaessig`, `ohne_schalter_hoechstens_fuenfzig`, `mindest_nie_ueber_hoechst`, `mindeststrafe_ein_zehntel` (Z. 102–105, 331–341, 492–501) — Klasse 4**
   * **Behauptung (`## Befunde` Z. 102–105, Docstrings Z. 331, 335, 492, 497):** Als Befunde geführt.
   * **Tatsächliche Aussage im Lean-Code:** Alle vier Sätze entfalten unmittelbar die zugehörigen Definitionen (`t.wettannahmeschalter || ...` bzw. die festen Konstanten `220000` und `2200000`), ohne im Docstring oder in `## Befunde` als Definitionsentfaltung ausgewiesen zu sein.

10. **`AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean`, `anspruch_wgg` (Z. 65–66, 184–187) — Klasse 4**
    * **Behauptung (`## Befunde` Z. 65–66, Docstring Z. 184–185):** Als Befund geführt.
    * **Tatsächliche Aussage im Lean-Code:** `anspruch_wgg` ist `⟨rfl, rfl⟩` auf `if wgg then .keinNachAbs2 else .betrag (rueckzahlung beitrag jahre)`. Anders als `auszahlungsfrist_gleich` (Z. 211) und `nachmieter_gleich` (Z. 221) in derselben Datei fehlt die Kennzeichnung „Ausgewiesen“.

11. **`AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, `insolvenz_schliesst_aus` (Z. 90–91, 165–168) — Klasse 4**
    * **Behauptung (`## Befunde` Z. 90–91, Docstring Z. 165–166):** Als Befund geführt.
    * **Tatsächliche Aussage im Lean-Code:** `insolvenz_schliesst_aus` ist `cases w <;> rfl` auf dem `if insolvenz then .ausgeschlossenInsolvenz`-Zweig von `voraussetzung` und entfaltet damit allein die Definition, ohne im Docstring oder in `## Befunde` als „ausgewiesen“ markiert zu sein.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 8, Klasse 4: 11

## Erledigung

| Nr. | Ergebnis |
|---|---|
| K3-1 | behoben: `ein_grund_genuegt` für alle sechs Gründe |
| K3-2 | behoben: `ersatz_angefangene_15` für Z 4 und Z 5 |
| K3-3 | behoben: `z1_nie_mehr_als_z4` für Z 1, 3, 6 gegen Z 4, 5 |
| K3-4 | behoben: allgemeine Schranke in `zulaessig_schwer_grenzen` ergänzt |
| K3-5 | behoben: `aufnahme_grenzen` quantifiziert für 14. August und 15. November über jede Wertung |
| K3-6 | behoben: `leiter_grenzen` quantifiziert über jede Wertung; Docstring nennt die festen Nebenwerte (100 Einheiten) |
| K3-7 | behoben: `inklusion_grenzen` quantifiziert über jede Wertung für die drei Nicht-Erfüllt-Fälle |
| K3-8 | behoben: `ueber_grenze_schlaegt_offen` ist als Beispiel bezeichnet (Docstring, Befund), Überschreitung mit `.ja` und `.nein` ergänzt, dazu `.ja` und Geschäftsraum für `beguenstigtW` |
| K4-1 | behoben: Docstring des Beispiels korrigiert (Beschädigung `.ja`, Pflegezweck offen) |
| K4-2 | behoben: `aufrunden10_eigenschaften` statt Platzhalter |
| K4-3 | behoben: `rahmen_z3`, `rahmen_z5`, `schwer_hoeher`, `verjaehrung_beginn` im Docstring als ausgewiesen (Definitionsentfaltung) gekennzeichnet |
| K4-4 | behoben: Beispieltext „sechsjähriges“ (Geburt 1. 6. 2020, Stichtag 1. 9. 2026) |
| K4-5 | behoben: `einsatzEnde_august` in Docstring und Befund als ausgewiesen gekennzeichnet |
| K4-6 | behoben: `z1_unabhaengig_vom_entscheidungszeitpunkt` als ausgewiesen gekennzeichnet (Rechtsprechungssatz bleibt) |
| K4-7 | behoben: `feststehend_schlaegt_offen`, `ohne_grund_offen`, `je_terminal_zehntausend` als ausgewiesen gekennzeichnet |
| K4-8 | behoben: Kennzeichnung auch in `## Befunde` und in `site/befunde.md` |
| K4-9 | behoben: vier Sätze in Docstring und `## Befunde` als ausgewiesen gekennzeichnet |
| K4-10 | behoben: `anspruch_wgg` als ausgewiesen gekennzeichnet |
| K4-11 | behoben: `insolvenz_schliesst_aus` als ausgewiesen gekennzeichnet |
