# Umstellung der vier älteren Prüfungsseiten auf `formularText` aus dem Lean-Wert (Issue #903)

**Datum:** 2026-12-16  
**Basis:** `origin/main` (`d25b3e8f`)  
**Ergebnis:** Alle vier Altfälle aus `ALT_BESTAND` von `verify/pruefungen_formular_gate.py` wurden auf parametrisierte `formularText`-Funktionen umgestellt (`ALT_BESTAND` ist nun leer: 0 Altfälle).

## Überblick der umgestellten Seiten

| Nr | Modul | Neue `formularText`-Signatur | Abgleich-Satz | Zusatz-Schnappschüsse (`-- NUR SCHNAPPSCHUSS`) |
|---:|---|---|---|---|
| 1 | `Pruefungen/Vereinsstatuten.lean` | `formularText (titel : String) (s : Statuten) : String` | `rechtswegArt_unzulaessig` | `wsdvStatuten`, `entwurfWeitere`, `entwurfLeer` |
| 7 | `Pruefungen/Rechnung.lean` | `formularText (titel : String) (b : Bezug) (d : UgbDaten) : String` | `stufenText_kleinbetrag` | Kleinbetragsrechnung (300 €), Reverse Charge ohne UID, offene Vordruck-Wertung + Liquidation + fehlende FN |
| 10 | `Pruefungen/Mietvertragscheck.lean` | `formularText (titel : String) (v : Vertrag) : String` | `ausmalenStatus_offen` | `musterVertrag`, unbefristet ohne Kaution/Ablöse mit offenen Wertungen, fehlende Pflichtangaben + offene Vermittlungsablöse |
| 11 | `Pruefungen/Arbeitsvertragscheck.lean` | `formularText (titel : String) (v : Vertrag) : String` | `konkurrenzStatus_offen` | `musterVertrag`, `beispielAlt` (4. Jänner 2016), Arbeiterin mit Kettenbefristung und offener Konkurrenzklausel |

## Begründung der Snapshot-Änderungen je Seite

Alle Prüfberichte (`PRÜFBERICHT: …`) in allen vier Schnappschüssen sind unverändert geblieben. Geändert haben sich ausschließlich der Dokumenttext am Anfang (nun vollständig aus dem geprüften Lean-Wert erzeugt) und die drei neuen `ZUSATZ-SCHNAPPSCHUSS`-Blöcke am Ende (erscheinen nicht auf der Webseite).

### 1. `verify/snapshots/pruefungen/vereinsstatuten.txt`
- **Dokumenttext (`beispielEntwurf`):** Neu erscheinen im Text alle bisher nur im Wert sichtbaren Prüfmerkmale: Rechnungsjahr in Monaten (`12 Monate`), Namenswertungen (Schluss auf Zweck, nicht irreführend, nicht verwechselbar), Sitzmerkmale (nicht im Inland, Ort der Hauptverwaltung), Zweckmerkmale (nicht ideell, auf Gewinn berechnet, Vermögen nicht zweckgebunden), alle Organ-Unterfelder (Leitungsorgan-Größe/Natürlichkeit/Klarheit/Außenvertretung, Aufsichtsorgan, Rechnungsprüfer-Anzahl/Unabhängigkeit/Auswahl), alle Schlichtungsmerkmale (Art, beiderseitiges Gehör, Rechtswegausschluss über `rechtswegArt`, Wartefrist 6 Monate) sowie der fehlende Pflichtpunkt `§ 10 Auflösung und Vermögensverwertung: fehlt.`.
- **Satz:** `rechtswegArt_unzulaessig` beweist, dass `rechtswegArt sc == .unzulaessigAusgeschlossen` exakt der Prüfbedingung `sc.schliesstRechtswegAus && !sc.echtesZpoSchiedsgericht` entspricht.
- **Seitentext:** `site/pruefungen/vereinsstatuten.md` aktualisiert („von Hand gemacht“ ersetzt durch Verweis auf `formularText` und `rechtswegArt_unzulaessig`).

### 2. `verify/snapshots/pruefungen/rechnung.txt`
- **Dokumenttext (`muster` + `musterUgb`):** Die bisherige handgeschriebene Musterrechnung enthielt Freitext (Adressen, Produktbezeichnung), der im Lean-Wert (`UStG.Rechnung.Rechnung` mit Bool-Flags, `Umstaende`, `UgbDaten`) gar nicht stand, ließ aber Umstände (`leistenderInland`, `anUnternehmer`, `vorsteuerabzugsrecht`, `kleinunternehmer`, `reverseCharge`, `reverseChargeEu`), Unternehmer-Merkmale, Schriftstück-Wertungen (`anBestimmtenEmpfaenger`, `vordruck`) und die Sonderangaben des § 14 Abs 1–3 UGB weg. Der neue Text erzeugt alle diese Felder direkt aus `Bezug` und `UgbDaten`.
- **Satz:** `stufenText_kleinbetrag` beweist, dass Text und `ustgTeil` jede Rechnung mit derselben Funktion `kleinbetrag` einordnen.
- **Seitentext:** `site/pruefungen/rechnung.md` aktualisiert.

### 3. `verify/snapshots/pruefungen/mietvertrag.txt`
- **Dokumenttext (`beispielVertrag`):** Datum weiter mit ausgeschriebenem Monat („1. März 2026“, `datumTextLang`, „Jänner“ im Zusatz-Schnappschuss). Neu erscheinen die vom Prüfer gelesenen Felder: Anwendungsbereich (`bereichText (bereich v)`), Wohnungsmerkmal, Nutzfläche/Richtwert/Lagezuschlag-Bekanntgabe/ausgewiesener unbefristeter Zins, Schriftlichkeit der Befristung, Postenzahl der Betriebskosten (`7 Posten`), Ablöse-Anzahl und § 10-Ersatz, Formblatt-Merkmal sowie die beiden Wertungen (`ausmalenGroeblich` über `ausmalenStatus`, `intransparent`). Die reinen Prosa-Klauseln 13 und 15 (ohne Feld im Lean-Wert) entfallen.
- **Satz:** `ausmalenStatus_offen` beweist für jeden Vertrag, dass `ausmalenStatus v == .groeblichOffen` mit `ausmalenOffen v` übereinstimmt.
- **Seitentext:** `site/pruefungen/mietvertrag.md` aktualisiert.

### 4. `verify/snapshots/pruefungen/arbeitsvertrag.txt`
- **Dokumenttext (`beispielVertrag`):** Daten weiter mit ausgeschriebenem Monat („2. Februar 2026“, „1. März 2026“; „4. Jänner 2016“ in `beispielAlt`). Neu erscheinen alle vom Prüfer gelesenen Felder: Minderjährigkeit, Nettoentgelt, All-in-Flag, fehlendes Grundgehalt, Geschäftszweig-Flag und Unbilligkeitswertung der Konkurrenzklausel (über `konkurrenzStatus`), sämtliche Ausbildungskosten-Felder, Urlaubsverfall/-ablöse, alle Arbeitszeit-/Ruhepausen-/Ruhezeit-Parameter, Prüferschwelle/sachlicher Grund der Verfallsklausel sowie die fehlenden Dienstzettelangaben nach `dienstzettelMaengel (dienstzettelP4 v)`. Die reinen Prosa-Klauseln 4, 9, 12, 13, 14 (ohne eigenes Feld in `Vertrag`) entfallen.
- **Satz:** `konkurrenzStatus_offen` beweist für jeden Vertrag, dass `konkurrenzStatus v == .offen` mit `konkurrenzOffen v` übereinstimmt.
- **Seitentext:** `site/pruefungen/arbeitsvertrag.md` aktualisiert.

## Gate

- `ALT_BESTAND` in `verify/pruefungen_formular_gate.py` geleert (`frozenset()`).
- `python3 verify/pruefungen_formular_gate.py` meldet `OK: formularText-Gate (0 Altfälle im Bestand)`.

Inoffiziell, keine Rechtsauskunft.
