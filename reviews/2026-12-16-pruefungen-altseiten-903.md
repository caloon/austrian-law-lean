# Umstellung der vier älteren Prüfungsseiten auf `formularText` aus dem Lean-Wert (Issue #903)

**Datum:** 2026-12-16  
**Basis:** `main` (`0c9d558a`), in den Branch gemergt (`0fb3a1a5`); Review-Fixes darauf  
**Ergebnis:** Alle vier Altfälle aus `ALT_BESTAND` von `verify/pruefungen_formular_gate.py` wurden auf parametrisierte `formularText`-Funktionen umgestellt (`ALT_BESTAND` ist nun leer: 0 Altfälle).

## Überblick der umgestellten Seiten

| Nr | Modul | Neue `formularText`-Signatur | Abgleich-Satz | Zusatz-Schnappschüsse (`-- NUR SCHNAPPSCHUSS`) |
|---:|---|---|---|---|
| 1 | `Pruefungen/Vereinsstatuten.lean` | `formularText (titel : String) (s : Statuten) : String` | `rechtswegArt_unzulaessig` (gegen `pruefeSchlichtung`) | `wsdvStatuten`, `entwurfWeitere`, `entwurfLeer`, Obmann mit echtem ZPO-Schiedsgericht |
| 7 | `Pruefungen/Rechnung.lean` | `formularText (titel : String) (b : Bezug) (d : UgbDaten) : String` | `stufenText_kleinbetrag` (gegen die Prüfstufenzeile von `ustgTeil`) | Kleinbetragsrechnung (300 €), Reverse Charge ohne UID (als OG ohne natürlichen Vollhafter), offene Vordruck-Wertung + Liquidation + fehlende FN, Einzelunternehmer mit Pkw/Istbesteuerung/Teilabzug |
| 10 | `Pruefungen/Mietvertragscheck.lean` | `formularText (titel : String) (v : Vertrag) : String` | `ausmalenStatus_offen` | `musterVertrag`, unbefristet ohne Kaution/Ablöse mit offenen Wertungen, fehlende Pflichtangaben + offene Vermittlungsablöse, Einzelvertrag mit starren Ausmalintervallen und Kündigungsgrundverzicht |
| 11 | `Pruefungen/Arbeitsvertragscheck.lean` | `formularText (titel : String) (v : Vertrag) : String` | `konkurrenzStatus_offen` | `musterVertrag`, `beispielAlt` (4. Jänner 2016), Arbeiterin mit Kettenbefristung und offener Konkurrenzklausel, Minderjährige mit Quartalsende und Ausbildung mit Zustimmung |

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

## Review (Fixes nach PR #1135)

Die Review-Fixes ändern nur den Dokumenttext (`formularText` und seine Hilfsfunktionen), die Abgleich-Sätze, die Seitentexte
und die Zusatz-Schnappschüsse. **Alle `PRÜFBERICHT`-Blöcke der vier Schnappschüsse sind vor und nach den Fixes zeichengleich**
(maschinell verglichen: je Schnappschuss alle Blöcke von „PRÜFBERICHT:“ bis „Keine Rechtsauskunft …“ vorher/nachher mit `cmp`).

| Nr | Befund | Behandlung |
|---|---|---|
| 2.1 | Mietvertrag: `formularText` ließ vom Prüfer gelesene Felder weg (`v.objekt`, `zins.ausstattung`, `zins.abs1`, `zins.katD`, Zu-/Abschläge) | Fünf neue Zeilen aus `objektText` (alle 18 Felder von `Anwendungsbereich.Objekt`, die `bereich` liest), `ausstattungText` (alle 8 Felder, auch `wasserWcBrauchbar`), `abs1Text` (5), `katDText` (2), `zuschlaegeText` (alle 7 Felder). Jedes Feld von `zuP2`/`zuP9` kommt damit im Text vor. |
| 2.2 | Rechnung: Vorsteuerfelder, die `abzug` liest, fehlten | Neue Zeile „Vorsteuer (§ 12 UStG): …“ mit allen 9 Feldern von `Bezug`, die `abzug` liest (`imInland`, `steuerTatsaechlichGeschuldet`, `unternehmerAnteil`, `ausgabenNichtAbzugsfaehig`, `fahrzeug`, `istbesteuerer`, `gezahlt`, `ueberrechnung`, `vorjahresumsatz`; über `zahlungNoetig` auch die letzten vier). |
| 2.3 | Rechnung: „Vollhafter natürliche Person“ und „Name ≠ Firma“ standen bei jeder Rechtsform | Nur bei OG/KG bzw. Einzelunternehmer (wie `UGB.Geschaeftsbriefe.fehlend`); sonst „bei dieser Rechtsform nicht erheblich“. Ebenso „Einlagen ausstehend“ (nur GmbH/AG). |
| 2.4 | Abgleich-Sätze nur per Konstruktion | `rechtswegArt_unzulaessig` beweist jetzt `(pruefeSchlichtung sc).contains .rechtswegUnzulaessigAusgeschlossen = (rechtswegArt sc == .unzulaessigAusgeschlossen)`. `stufenText_kleinbetrag` beweist, dass die Prüfstufenzeile (`(ustgTeil b)[1]?`) genau `stufenText` nennt und „Kleinbetragsrechnung“ genau bei `kleinbetrag` steht; dazu wurde der Wortlaut von `stufenText` an den Bericht angeglichen („Kleinbetragsrechnung (Abs 6)“, „volle Rechnung (Abs 1 Z 3, Abs 1a)“; die Zeile im Dokumenttext heißt „Prüfstufe (§ 11 UStG): …“). |
| 2.5 | Mietvertrag: „7 Posten“, aber neun Namen (Posten `rauchfangKanalUnrat` als drei) | `Kostenposten.text` gibt „Rauchfangkehrung/Kanal/Müll“ (ein Posten); wird nur im Dokumenttext verwendet, nicht im Bericht. |
| 2.6 | Seitentexte `mietvertrag.md`, `arbeitsvertrag.md` | Sinngemäß wiederhergestellt: Der Text zeigt nur Klauseln mit Feld im Wert, die Nummern folgen dem ursprünglichen Formular; die harmlosen Klauseln (Mietvertrag 13 und 15, Arbeitsvertrag 4, 9, 12, 13, 14) haben kein Feld, der Prüfer beanstandet sie nicht. |
| K3 | Veraltete Zählungen | Mietvertragscheck: „dreizehn Klauseln mit Feld im Wert (Nummern 1 bis 12 und 14 des ursprünglichen Formulars mit fünfzehn)“, „zwölf der dreizehn“; Arbeitsvertragscheck: „neun Klauseln mit Feld (1 bis 3, 5 bis 8, 10, 11 des ursprünglichen Formulars mit vierzehn)“, „acht der neun“ (Kopf, `beispielVertrag`, `beispiel_maengel`). |
| K3 | `ALT_BESTAND` | AGENTS.md (3a und Befehlsliste), `verify/check_sources.sh` und Kopf von `verify/pruefungen_formular_gate.py`: „leer, darf nicht wachsen“ statt „darf nur schrumpfen“. |
| K3 | `rechnung.md`: Wert erfasst nur das Vorhandensein | Text sagt wieder, dass `Rechnung` nur das Vorhandensein von Name, Anschrift, Bezeichnung und Datum erfasst, nicht den Inhalt, und dass der Text keine Namen oder Waren nennt; ebenso im Lean-Kopf („Geprüftes Musterdokument“). |
| K3 | Etikett „ausgewiesene Steuer“ im Dokumenttext | Dort jetzt „Steuer (für den Vorsteuerabzug)“ (`Bezug.steuer` ist bei Reverse Charge die geschuldete, nicht die ausgewiesene Steuer); im `PRÜFBERICHT` bleibt „ausgewiesene Steuer“ unverändert. |
| K3 | „1 Monate“ | Mietvertrag und Arbeitsvertrag: `monateText` („1 Monat“, „24 Monate“) in Dauer, Kündigungsverzicht, Frist, Ausmalintervall, Probezeit, Konkurrenz, Ausbildungsbindung, Verfall (Schwelle); Arbeitsvertrag zusätzlich `fristDauerFormText` („1 Woche“, „1 Monat“) nur im Dokumenttext (der Bericht verwendet `fristDauerText` unverändert). |
| K3 | „auszumalen. (Wertung …)“ | Der Satzpunkt steht jetzt nach der Klammer: „… auszumalen (Wertung gröblich benachteiligend: ja).“ |
| K3 | Doppelter Titel im 2. Arbeitsvertrag-Zusatz | Titel „Beispielvertrag, alte Rechtslage (Beginn 4. Jänner 2016)“ (das Abschlussdatum steht schon in der Kopfzeile). |
| K3 | Ungedeckte Zweige | Je Seite ein weiterer Zusatz-Schnappschuss: Vereinsstatuten (`entwurfObmann` mit echtem ZPO-Schiedsgericht, Wartefrist 1 Monat), Mietvertrag (`keinFormblatt`, Ausmalintervall 1 Monat, Kündigungsgrundverzicht, abweichende Objektmerkmale), Arbeitsvertrag (Minderjährige, Quartalsende, Ausbildung mit Zustimmung, 1 Woche/1 Monat), Rechnung (Einzelunternehmer, Pkw, Istbesteuerung, Teilabzug); außerdem der Reverse-Charge-Zusatz als OG ohne natürlichen Vollhafter. |

Nicht behandelt: `nichtGeprueft` der Ausmalpflicht (Mietvertrag) bleibt ohne eigenen Schnappschuss, weil je Seite nur ein weiterer Zusatz vorgesehen ist.

Geprüft nach den Fixes: die vier Module einzeln gebaut (kein Vollbau), `python3 verify/pruefungen_formular_gate.py` (0 Altfälle),
`python3 verify/test_pruefungen_formular.py` (26/26) und `bash verify/check_sources.sh` (OK).

## Gate

- `ALT_BESTAND` in `verify/pruefungen_formular_gate.py` geleert (`frozenset()`).
- `python3 verify/pruefungen_formular_gate.py` meldet `OK: formularText-Gate (0 Altfälle im Bestand)`.

Inoffiziell, keine Rechtsauskunft.
