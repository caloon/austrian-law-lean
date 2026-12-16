# Semantische Prüfung: Lean-Aussagen im FSVG-Paket

Geprüft wurden ausschließlich die Aussagen (`theorem`, `example`) sowie die zugehörige Prosa (`## Befunde`, `## Was der Fall zeigt`, Docstrings, Fragen) und Struktur-/Wertungsdefinitionen in:

* `AustrianLawLean/FSVG/Pflichtversicherung.lean`
* `AustrianLawLean/FSVG/Beitrag.lean`
* `AustrianLawLean/FSVG/Einkauf.lean`
* `AustrianLawLean/Fragen/Freiberufler.lean`
* `AustrianLawLean/Faelle/Wahlarztpraxis.lean`

## Gesamtbild der Prüfpunkte

* **Leere Voraussetzungen:** Keine gefunden. Alle Hypothesen in den allgemeinen Sätzen sind erfüllbar.
* **Richtung von Ungleichungen und Rundung:** Alle geprüften Ungleichungen (`selbst_hoeher_als_gsvg`, `bund_niedriger_als_gsvg`, `teile_nie_mehr_als_ganzes`, `teile_hoechstens_ein_cent_weniger`, `abs6_2027_hoeher_als_gsvg`, `bglPv_hoechstens_hoechst`, `anteile_summe_hoechstens_hoechst`, `frauen_billiger`) zeigen in die richtige Richtung und wurden an Zahlenbeispielen gegenprüft.
* **Wertungen und Struktur-Defaults:** Keine Verstöße. `Wertung` wird nirgends still zu `Bool` gepresst (`Pflicht` und `Zahlungsweise` führen jeweils `.offen`); in `Lage` hat nur die Wertung `freiberuflich` den Default `.offen`, alle Tatsachenfelder in `Lage` und `Teile` sind Pflichtfelder ohne Default.
* **Grenzen (beide Seiten):** Alle modellierten Grenzen (Alter 14/15 in `pv_grenze_15`, Höchstbeitragsgrundlage in `bglPv_beispiel`, Monatserster in `beginn_z3_beispiele`, Härtefall-Viertel und Obergrenze in `haerte_grenze`, Ratenanzahl 0/1 und 60/61 in `rate_grenze`, Verzug 2/3 in `verzug_grenze`, Zweijahresfrist in `antrag_grenze`) sind beidseitig abgesichert.
* **`AustrianLawLean/Faelle/Wahlarztpraxis.lean`:** Ohne Befund; alle vier Sätze (`anna_landesdienst`, `ben_nicht_ausgenommen`, `anna_beginn`, `anna_beitrag`) decken die Aussagen in `## Was der Fall zeigt` und den Sachverhalt vollständig ab.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2: Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/FSVG/Beitrag.lean` — `## Befunde` (Z. 63–66) und `teile_nie_mehr_als_ganzes` (Z. 169–172)

* **Klasse:** 3
* **Behauptung in Prosa:** `## Befunde` schreibt: „Auf Cent abgerundet ergeben die Teile nie mehr als 22,8 Prozent, und bei der Zweiteilung (Versicherte und Bund, bis 2026 und ab 2027 ohne § 27 Abs 6 GSVG) höchstens einen Cent weniger (`teile_hoechstens_ein_cent_weniger`, Annahme 2). Bei der Dreiteilung ab 2027 nach § 27 Abs 6 GSVG können es zwei Cent sein (`dreiteilung_zwei_cent`).“
* **Tatsächliche Aussage im Lean-Code:** `teile_nie_mehr_als_ganzes` beweist `(teile2026 false bgl).versicherte + (teile2026 false bgl).bund ≤ beitrag bgl pvGesamt` — also ausschließlich die Zweiteilung. Durch die sprachliche Gegenüberstellung („ergeben die Teile nie mehr als 22,8 Prozent, und bei der Zweiteilung …“) verspricht `## Befunde` die Obergrenze auch für die Dreiteilung ab 2027 (`teile2027 false true bgl`), für die jedoch kein entsprechender Satz bewiesen ist.
* **Vorschlag:** Entweder einen Satz für die Dreiteilung ergänzen (`(teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + (teile2027 false true bgl).bund ≤ beitrag bgl pvGesamt`) oder `## Befunde` auf die Zweiteilung einschränken.

### 2. `AustrianLawLean/FSVG/Beitrag.lean` — `bund_niedriger_als_gsvg` (Z. 161–166) und `abs6_2027_hoeher_als_gsvg` (Z. 212–218)

* **Klasse:** 3
* **Behauptung in Prosa:** Der Docstring von `bund_niedriger_als_gsvg` lautet: „Der Bund trägt nach dem FSVG nie mehr als nach dem GSVG: 2,8 % statt 4,3 % (für jede Beitragsgrundlage).“ Der Docstring von `abs6_2027_hoeher_als_gsvg` lautet: „In den Fällen des § 27 Abs 6 GSVG zahlt die Person ab 2027 nach dem FSVG nie weniger als nach dem GSVG (11,01 % statt 10,18 %).“
* **Tatsächliche Aussage im Lean-Code:** Beide Sätze fixieren im Lean-Typ stillschweigend die Zusatzhypothese `pflegeAbs9 := false` (`teile2026 false bgl` bzw. `teile2027 false true bgl`), ohne diese Einschränkung im Docstring zu nennen — im Gegensatz zu `selbst_hoeher_als_gsvg` (Z. 154), das ausdrücklich „ohne Pflegefall nach § 33 Abs 9 GSVG“ vermerkt.
* **Gegenbeispiel im Modell bei `pflegeAbs9 := true` (`bgl = 10000`):**
  * `(teile2026 true 10000).bund = 2280`, aber `GSVG.Beitrag.beitrag 10000 GSVG.Beitrag.pvBund = 430` (`2280 ≤ 430` ist falsch).
  * `(teile2027 true true 10000).versicherte = 0`, aber `(GSVG.Beitrag.pvPerson2027 true 10000).selbst = 1018` (`1018 ≤ 0` ist falsch).

### 3. `AustrianLawLean/FSVG/Einkauf.lean` — `## Befunde` (Z. 68–69) und `rate_faellig_beispiele` (Z. 180–182)

* **Klasse:** 3
* **Behauptung in Prosa:** `## Befunde` behauptet allgemein: „**Fälligkeit (`rate_faellig_beispiele`):** Die erste Rate ist am 20. des auf die Zustellung folgenden Kalendermonats fällig, jede weitere am 20. des folgenden Monats.“
* **Tatsächliche Aussage im Lean-Code:** `rate_faellig_beispiele` enthält keinen Allquantor (`∀`), sondern prüft nur drei konkrete Einzelfälle (`k = 0` und `k = 2` für den 31. 10. 2026 sowie `k = 0` für den 1. 12. 2026). Ein allgemeiner Satz wie `∀ zustellung k, (rateFaellig zustellung k).tag = 20` fehlt.

### 4. `AustrianLawLean/FSVG/Pflichtversicherung.lean` — `## Befunde` (Z. 73–78) und `pv_ziviltechniker_oeffDienst_egal` (Z. 296–305)

* **Klasse:** 3
* **Behauptung in Prosa:** `## Befunde` schreibt unter Verweis auf `pv_ziviltechniker_oeffDienst_egal`: „Eine Ärztin, ein Apotheker oder eine Patentanwältin im Dienstverhältnis zu einer öffentlich-rechtlichen Körperschaft mit Pensionsanwartschaft ist von der Pensionsversicherung nach dem FSVG ausgenommen (§ 5 Z 2), eine Ziviltechnikerin in derselben Lage nicht (VwGH Ro 2014/08/0060).“
* **Tatsächliche Aussage im Lean-Code:** `pv_ziviltechniker_oeffDienst_egal` beweist ausschließlich die Unabhängigkeit von `oeffDienst` für Ziviltechniker (`l.gruppe = .ziviltechniker`). Dass die übrigen Berufsgruppen bei `oeffDienst = true` ausgenommen sind, wird nicht als allgemeiner Satz bewiesen, sondern nur an zwei Einzelbeispielen (Apotheker in Z. 308–310, Ärztin in `oeffDienst_arzt_nur_unfall` Z. 314–316); für Patentanwältinnen und Zahnärzte gibt es weder Satz noch Beispiel.

---

## Klasse 4: Kleinere Unschärfen

### 5. `AustrianLawLean/FSVG/Pflichtversicherung.lean` — `abs2a_freiberuflich` (Z. 279–282) und `## Befunde` (Z. 83–84)

* **Klasse:** 4
* **Grund:** `abs2a_freiberuflich` entfaltet nur die `if`-Definition von `freiberuflichWert` (`simp [freiberuflichWert, h]`), ist aber im Docstring nicht als Definitionsentfaltung ausgewiesen (anders als `pflege_bund_traegt_alles` in `Beitrag.lean` oder `haerte_zulaessig_gdw` in `Einkauf.lean`) und wird unter `## Befunde` als eigener Befund geführt.

### 6. `AustrianLawLean/FSVG/Einkauf.lean` — `## Befunde` (Z. 62–65), `haerte_zulaessig_gdw` (Z. 134–137) und `zahlungsweise_ja` / `zahlungsweise_nein` / `zahlungsweise_offen` (Z. 157–162)

* **Klasse:** 4
* **Grund:** Die genannten Sätze sind reine Definitionsentfaltungen (`simp [haerteZulaessig]` bzw. `:= rfl`). Sie sind in ihren Docstrings zwar korrekt als Entfaltung ausgewiesen, werden in `## Befunde` jedoch ohne diesen Hinweis als Befunde verkauft; beim Punkt „Härtefall“ fehlt dort zudem der Verweis auf den eigentlichen Grenzsatz `haerte_grenze`.

### 7. `AustrianLawLean/FSVG/Beitrag.lean` — fehlende konkrete Beispiele zu allgemeinen Sätzen und zum `none`-Zweig (`bund_niedriger_als_gsvg` Z. 162, `teile_hoechstens_ein_cent_weniger` Z. 175, `abs6_2027_hoeher_als_gsvg` Z. 214, `anteile_summe_hoechstens_hoechst` Z. 263, `bglPv` Z. 234)

* **Klasse:** 4
* **Grund:**
  * Zu `bund_niedriger_als_gsvg` fehlt in `Beitrag.lean` ein konkretes Vergleichsbeispiel mit `GSVG.Beitrag.pvBund` (`hbg2026_beispiel` prüft für GSVG nur `.selbst`; der Bund-Vergleich steht erst in `Fragen/Freiberufler.lean`).
  * Zu `teile_hoechstens_ein_cent_weniger` fehlt ein konkretes Beispiel, in dem die 1-Cent-Abweichung auftritt (z. B. `bgl = 71`: `14 + 1 = 15` gegenüber `16`).
  * Zu `abs6_2027_hoeher_als_gsvg` fehlt ein konkretes Vergleichsbeispiel mit `GSVG.Beitrag.pvPerson2027` (Z. 210 berechnet nur den FSVG-Beitrag; zudem spricht `## Befunde` Z. 69 von „0,83 Prozentpunkte mehr“, während der Satz nur die schwache Ungleichung `≤` beweist).
  * Zu `anteile_summe_hoechstens_hoechst` fehlt ein konkretes Beispiel für die Summe beider Anteile (`bglPv_beispiel` berechnet nur den FSVG-Anteil), und für den `none`-Zweig von `bglPv` (`eFsvg + eGewerbe = 0`) gibt es kein Beispiel.

### 8. `AustrianLawLean/FSVG/Pflichtversicherung.lean` — fehlende konkrete Beispiele für `pv_unter15_nie_offen` bei offener Tatbestandswertung (Z. 320) und für `uv` mit `orden := true` (§ 5b, Z. 227–231)

* **Klasse:** 4
* **Grund:** Die konkreten Beispiele mit `alter := 14` (Z. 251 und `pv_grenze_15` Z. 265) verwenden `musterApotheker`, bei dem `tatbestandPv` die Wertung `freiberuflich` gar nicht auswertet. Ein Beispiel mit `musterAerztin` (`alter := 14`, `freiberuflich := .offen`), das zeigt, wie das Alter eine tatsächlich offene Tatbestandswertung überstimmt, fehlt. Ebenso fehlt im Modul ein konkretes Beispiel für `uv` mit `orden := true` (§ 5b FSVG).

### 9. `AustrianLawLean/Fragen/Freiberufler.lean` — `frage_beitrag_hoechst` (Z. 63–74) und `frage_beginn_wegfall` (Z. 77–83)

* **Klasse:** 4
* **Grund:** Die Antworten stimmen inhaltlich und rechnerisch vollständig mit dem überein, was die Beweise zeigen, beginnen aber nicht mit „Ja“, „Nein“ oder „Offen“, sondern mit „1 617,00 Euro …“ bzw. „Ab dem 1. Juni 2027. …“ (da beide als W-Fragen gestellt sind). Falls alle Antworten in `Fragen/` mit Ja, Nein oder Offen beginnen sollen, müssen beide Fragen entsprechend als Entscheidungsfragen formuliert werden.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 5

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 3 Nr. 1 (Befund Dreiteilung) | wie im ersten Bericht: Befund umformuliert. |
| Klasse 3 Nr. 2 (fehlende Annahme `pflegeAbs9 := false` in zwei Docstrings) | Beide Docstrings nennen „ohne Pflegefall nach § 33 Abs 9 GSVG“. |
| Klasse 3 Nr. 3 (Fälligkeit nur an Beispielen) | Befund sagt jetzt „an Beispielen gezeigt, kein ∀-Satz“. |
| Klasse 3 Nr. 4 (Ausnahme der öffentlichen Hand nur an Beispielen) | Befund trennt: für alle Ziviltechniker bewiesen, für Ärztin und Apotheker an Beispielen. |
| Klasse 4 Nr. 5, 6 (Entfaltungssätze als Befund) | In `## Befunde` als „ausgewiesen“ gekennzeichnet; Verweis auf `haerte_grenze`. |
| Klasse 4 Nr. 7 (fehlende Beispiele) | `bglPv_einkuenfte_beispiel` (auch `none`-Zweig) ergänzt; weitere Vergleichsbeispiele bleiben offen (Beispiele im Fragenmodul: `frage_beitrag_hoechst`). |
| Klasse 4 Nr. 8 (Beispiel mit `orden`) | `uv_orden_alter_beispiel`; ein Beispiel mit Alter 14 bei offener Wertung für `pv` besteht bereits als allgemeiner Satz `pv_unter15_nie_offen`. |
| Klasse 4 Nr. 9 (Antworten beginnen nicht mit Ja/Nein/Offen) | Offene W-Fragen; bewusst nicht geändert (Betragsfrage, Datumsfrage). |
| Nachtrag Schlussprüfung (Fall) | Die Sätze im Fall heißen jetzt nach den Rollen: `aerztin_landesdienst`, `ziviltechniker_nicht_ausgenommen`, `aerztin_beginn`, `aerztin_beitrag` (früher mit Vornamen). |
| Nachtrag Schlussprüfung (Einkauf) | `Zahlungsweise` hat jetzt eine Instanz `Verfeinerbar` und die Sätze `zahlungsweise_monoton` und `zahlungsweise_exakt` (AGENTS.md 3.2). Der Befund zum Einkauf nennt den Betrag nach Abs 5 als Grundbetrag ohne die Erhöhung nach Abs 8. |
