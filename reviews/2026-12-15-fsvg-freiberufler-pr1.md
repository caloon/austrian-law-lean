# Semantische Prüfung: FSVG-Paket (`FSVG.Pflichtversicherung`, `FSVG.Beitrag`, `FSVG.Einkauf`, `Fragen.Freiberufler`, `Faelle.Wahlarztpraxis`)

Geprüft wurden die fünf Dateien `AustrianLawLean/FSVG/Pflichtversicherung.lean`, `AustrianLawLean/FSVG/Beitrag.lean`, `AustrianLawLean/FSVG/Einkauf.lean`, `AustrianLawLean/Fragen/Freiberufler.lean` und `AustrianLawLean/Faelle/Wahlarztpraxis.lean` gegen die RIS-Gesetzestexte in `sources/` (FSVG §§ 2, 5, 5b, 6, 7, 8 bis 31. 12. 2026 und ab 1. 1. 2027, 20, 38; GSVG § 33 Abs 9) nach den Kriterien aus `SKILL.md`.

## Gesamtbild der Gegenprüfung

* **Gesetzestreue der Definitionen (Achse 1):** Alle geprüften Definitionen (`tatbestandPv`, `tatbestandUv`, `ausnahmePv`, `pvBei`, `uv`, `teile2026`, `teile2027`, `teile2026Abs6`, `bglPv`, `beginnZ1` bis `endeZ3`, `viertel`, `haerteZulaessig`, `zahlungsweise`, `ratenZahlZulaessig`, `rateFaellig`, `bewilligungErloschen`, `neufeststellungAb`, `antragNichtVerspaetet`, `ausgeschlossen`) stimmen mit dem Wortlaut, den Beträgen, den Prozentsätzen und den inklusiven/exklusiven Grenzen der zitierten FSVG-Paragraphen überein.
* **Richtungstest und Rechenbeispiele:** Alle Ungleichungen (`selbst_hoeher_als_gsvg`, `bund_niedriger_als_gsvg`, `teile_nie_mehr_als_ganzes`, `teile_hoechstens_ein_cent_weniger`, `abs6_2027_hoeher_als_gsvg`, `bglPv_hoechstens_hoechst`, `anteile_summe_hoechstens_hoechst`, `frauen_billiger`) zeigen in die richtige Richtung. Die Cent-Rechenbeispiele (8 085,00 €, 551,10 €, 6 000,00 €, 0,71 €, 120 Monate, Viertel-Grenzen, Datumsbeispiele inkl. Schaltjahr 2028) sind rechnerisch richtig.
* **Lesarten, Wertungen und Rangfolge:** Die offenen Wertungen (`freiberuflich : Wertung := .offen`, `zumutbar : Wertung := .offen`) werden nicht zu `Bool` gepresst; die Rangfolge „feststehend schlägt offen“ ist in `tatbestandPv`, `pvBei` und `uv` korrekt umgesetzt (`pv_ausnahme_schlaegt_offen`, `pv_unter15_nie_offen`, `pv_monoton_freiberuflich`). Die Lesarten zu Rundung (Beitragsteile, § 7-Anteil, aufgerundetes Viertel nach § 20 Abs 9) und zur Zweijahresfrist (§ 20 Abs 3) sind als solche gekennzeichnet; für die vor 2027 ungeklärte Geltung des § 27 Abs 6 GSVG gibt `teile2026Abs6` ehrlich `none` zurück.
* **Rechtsprechungszuschreibungen:** Die vier in den Dateiköpfen zitierten VwGH-Rechtssätze (`Ro 2014/08/0060`, `2000/08/0140`, `Ra 2022/08/0069`, `2013/08/0264`) sind — gemessen am im Dateikopf wiedergegebenen Rechtssatzwortlaut; die RIS-Judikatur-Volltexte selbst liegen in `sources/` nicht vor — zutreffend dem Modell zugeordnet, ohne mehr zu behaupten als der jeweilige Rechtssatz trägt.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/FSVG/Beitrag.lean` (Z. 63–66 `## Befunde` vs. `teile_nie_mehr_als_ganzes` Z. 169–170, `teile_hoechstens_ein_cent_weniger` Z. 175–176, `dreiteilung_zwei_cent` Z. 183–184)
* **Klasse:** 3
* **Behauptung in `## Befunde`:** „**Zahlen die Teile mehr als das Ganze? Nie (`teile_nie_mehr_als_ganzes`):** Auf Cent abgerundet ergeben die Teile nie mehr als 22,8 Prozent, und bei der Zweiteilung (Versicherte und Bund, bis 2026 und ab 2027 ohne § 27 Abs 6 GSVG) höchstens einen Cent weniger (`teile_hoechstens_ein_cent_weniger`, Annahme 2). Bei der Dreiteilung ab 2027 nach § 27 Abs 6 GSVG können es zwei Cent sein (`dreiteilung_zwei_cent`).“
* **Tatsächliche Aussage im Lean-Code:** `teile_nie_mehr_als_ganzes` beweist nur `(teile2026 false bgl).versicherte + (teile2026 false bgl).bund ≤ beitrag bgl pvGesamt` — also ausschließlich die Zweiteilung `teile2026 false`, nicht die Dreiteilung `teile2027 false true`. Auch `teile_hoechstens_ein_cent_weniger` ist nur für `teile2026 false` formuliert (nicht ausdrücklich für `teile2027 false false`, auch wenn beide definitionsgleich sind). Für die Dreiteilung ab 2027 (`teile2027 false true`) ist weder die Obergrenze (`versicherte + pensionsversicherung + bund ≤ beitrag bgl pvGesamt`) noch die allgemeine Untergrenze (`beitrag bgl pvGesamt ≤ versicherte + pensionsversicherung + bund + 2`) bewiesen, sondern nur das Einzelbeispiel `bgl = 71` in `dreiteilung_zwei_cent`.
* **Begründung:** Der Befund stellt die Obergrenze „nie mehr als 22,8 Prozent“ allgemein voran und schließt die Dreiteilung ab 2027 unmittelbar an, ohne dass `teile_nie_mehr_als_ganzes` die Dreiteilung mitbeweist.

### 2. `AustrianLawLean/FSVG/Beitrag.lean` (Z. 67–69 `## Befunde` vs. `abs6_2027_hoeher_als_gsvg` Z. 214–215)
* **Klasse:** 3
* **Behauptung in `## Befunde`:** „Nach dem GSVG sind es 10,18 und 8,32 Prozent; die Personen nach dem FSVG zahlen in diesen Fällen 0,83 Prozentpunkte mehr (`abs6_2027_hoeher_als_gsvg`).“
* **Tatsächliche Aussage im Lean-Code:** `abs6_2027_hoeher_als_gsvg` beweist nur die schwache Ungleichung `(GSVG.Beitrag.pvPerson2027 true bgl).selbst ≤ (teile2027 false true bgl).versicherte` („nie weniger“, wie der Docstring des Satzes in Z. 212–213 richtig formuliert). Weder die Differenz von 0,83 Prozentpunkten noch der GSVG-Anteil von 8,32 % werden in diesem Satz bewiesen.
* **Gegenbeispiel (zur strengeren Formulierung „zahlen mehr“ auf Cent-Ebene):** Für `bgl = 0` oder `bgl = 9` Cent ergeben sowohl `(GSVG.Beitrag.pvPerson2027 true bgl).selbst` als auch `(teile2027 false true bgl).versicherte` den Wert `0` Cent (keine streng höhere Zahlung).

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/FSVG/Pflichtversicherung.lean` (`uv`, Z. 227–231; Beispiele/Sätze ab Z. 247)
* **Klasse:** 4
* **Befund:** Für die Ausnahme des § 5b FSVG (`orden := true` in der Unfallversicherung) existiert kein einziger Satz und kein einziges Beispiel. Ebenfalls ungetestet bleiben in `uv` die Rangfolge „feststehend schlägt offen“ (`orden := true, freiberuflich := .offen`), die Monotonie von `uv` in `freiberuflich` sowie das Fehlen der Altersgrenze von 15 Jahren in der Unfallversicherung (`alter := 14`).
* **Vorschlag:** Ergänzen um `uv { musterAerztin with orden := true } = .nichtVersichert`, `uv { musterAerztin with orden := true, freiberuflich := .offen } = .nichtVersichert`, `uv { musterAerztin with alter := 14 } = .pflichtversichert` sowie `uv_monoton_freiberuflich`.

### 2. `AustrianLawLean/FSVG/Pflichtversicherung.lean` (`Lage`, Z. 129–154; `## Annahmen`, Z. 90–93)
* **Klasse:** 4
* **Befund:** § 2 Abs 1 und Abs 2 FSVG gelten ausdrücklich nur, „soweit es sich um natürliche Personen handelt“. `Lage` hat kein Feld für diese Voraussetzung (sie wird über `alter : Nat` stillschweigend vorausgesetzt), ohne dass diese Einschränkung unter `## Annahmen` oder `## Nicht modelliert` ausgewiesen wird.

### 3. `AustrianLawLean/FSVG/Pflichtversicherung.lean` (`wohnsitzarzt_nicht_fsvg` Z. 268–272, `dentist_nicht_fsvg` Z. 274–277)
* **Klasse:** 4
* **Befund:** Die Docstrings formulieren allgemein („Ein Wohnsitzarzt ist nach dem FSVG nicht pflichtversichert…“, „Ein Dentist ist als Zahnarzt nicht pflichtversichert…“), die Sätze beweisen die Aussage aber nur für das konkrete Beispiel `musterAerztin` (ohne Kennzeichnung als Beispiel, anders als bei `oeffDienst_arzt_nur_unfall` in Z. 313).

### 4. `AustrianLawLean/FSVG/Beitrag.lean` (`bglPv` Z. 232–235, `bglPv_beispiel` Z. 240–243)
* **Klasse:** 4
* **Befund:** Der `none`-Zweig von `bglPv` (`eFsvg + eGewerbe = 0` bei `bglFsvg + bglGewerbe > hoechst`) ist durch kein Beispiel abgedeckt. Zudem sind in allen drei Fällen von `bglPv_beispiel` Beitragsgrundlagen und Einkünfte paarweise gleich (`bglFsvg = eFsvg`, `bglGewerbe = eGewerbe`), sodass kein Rechenbeispiel vorführt, dass gemäß § 7 FSVG und VwGH `2013/08/0264` das Verhältnis der *Einkünfte* und nicht der *Beitragsgrundlagen* den Anteil bestimmt.
* **Vorschlag:** Je ein Beispiel für `bglPv GSVG.Beitragsgrundlage.hbgMonat2026 600000 400000 0 0 = none` und für abweichende Einkünfte (z. B. `bglFsvg = 600000, bglGewerbe = 400000, eFsvg = 300000, eGewerbe = 700000` → `some 242550`).

### 5. `AustrianLawLean/FSVG/Einkauf.lean` (`ratenZahlZulaessig` Z. 164–170, Zitatkopf Z. 11, `## Nicht modelliert` Z. 77–85)
* **Klasse:** 4
* **Befund:**
  * `ratenZahlZulaessig` lässt `n = 1` als „Teilzahlungen“ zu (`1 ≤ n ∧ n ≤ 60`), ohne dies als Lesart zu kennzeichnen; nach § 20 Abs 6 Satz 2 treten Teilzahlungen an die Stelle der unzumutbaren „Zahlung in einem Betrag“, sodass auch eine Untergrenze von `2` Monatsraten vertretbar wäre.
  * Die Sechsmonatsfrist ab Rechtskraft des Bewilligungsbescheids für die Einmalzahlung (§ 20 Abs 6 Satz 1) ist nicht modelliert und in `## Nicht modelliert` nicht aufgeführt.
  * Im Zitatkopf (Z. 11) heißt es „§ 20 Abs 1 Satz 1 und 4 bis 7 FSVG“, obwohl die Ausschlussgründe Z 1 bis 3 im Normtext (`NOR40210494`) ein einziger Satz (Satz 4) sind.

### 6. `AustrianLawLean/Fragen/Freiberufler.lean` (`frage_gruppenpraxis`, Z. 48–58)
* **Klasse:** 4
* **Befund:** Die Antwort (Z. 50) lautet „Ja, in der Pensions- und in der Unfallversicherung (sofern keine Ausnahme nach § 5 FSVG zutrifft)“. Für die Unfallversicherung gilt jedoch nicht § 5, sondern § 5b FSVG (daneben bleiben die übrigen Tatbestandsvoraussetzungen wie Kammermitgliedschaft und fehlende Eintragung als Wohnsitzarzt erforderlich).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 6

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 3 Nr. 1 (Befund Teile nie mehr als das Ganze, Dreiteilung) | Befund in `FSVG/Beitrag.lean` umformuliert: allgemein bewiesen nur für die Zweiteilung, für die Dreiteilung nur das Beispiel `dreiteilung_zwei_cent`. |
| Klasse 3 Nr. 2 (0,83 Prozentpunkte) | Befund: bewiesen ist nur die schwache Ungleichung `abs6_2027_hoeher_als_gsvg`; die Differenz steht nicht im Satz. |
| Klasse 4 Nr. 1 (§ 5b ohne Beispiel) | Satz `uv_orden_alter_beispiel` (Orden, Orden mit offener Wertung, Alter 14 in der Unfallversicherung). |
| Klasse 4 Nr. 2 (natürliche Personen) | Annahme (3) in `FSVG/Pflichtversicherung.lean` ergänzt. |
| Klasse 4 Nr. 3 (Docstrings allgemein, Satz an Beispiel) | Docstrings als Beispiele an `musterAerztin` gekennzeichnet. |
| Klasse 4 Nr. 4 (`none`-Zweig, Einkünfte statt Beitragsgrundlagen) | Satz `bglPv_einkuenfte_beispiel`. |
| Klasse 4 Nr. 5 (Einkauf: n = 1, Sechsmonatsfrist, Zitatkopf) | Zitatkopf präzisiert; n = 1 und die Sechsmonatsfrist bleiben offen und stehen hier als Hinweis (nicht modelliert, Lesart). |
| Klasse 4 Nr. 6 (Antwort nennt § 5 statt § 5b) | Antwort in `frage_gruppenpraxis` berichtigt (§ 5 für die Pensions-, § 5b für die Unfallversicherung). |
