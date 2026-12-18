# Review ZPO Paket 11 (§§ 391 bis 426), Commit 5fa62620, Branch zpo-paket-11

Geprüft im Worktree `/home/hsy/p/austrian-law-lean-z11` (nur gelesen). Offline, keine RIS-Abfrage, kein Gate, kein Vollbau. Die Module wurden nicht neu gebaut: Die sieben Module waren gebaut, die zwei Handmutanten liefen per `lake env lean` auf Kopien unter `/home/hsy/scratch/mut/z11-review/`.

**Urteil: nach Fixes mergen.**
* **muss:** Befund 1 (§ 411 fehlt).
* **soll:** Befunde 2 bis 7 und 11. Das sind vor allem überdehnte „nur … wenn“-Bedingungen (2, 3, 7), zwei fest verdrahtete Lesarten (4, 6), die Begründung zu § 126 Abs 2 (5) und die Gerichtsangaben der Rechtssätze (11).
* **kann:** der Rest.

Das Gerüst ist sonst gut: `stellen` und `hinweise` sind sauber, die Wertungen im Versäumungsurteil sind ehrlich, und die Lesarten sind als Pflichtparameter geführt (`Lesart398`, `Lesart419`). Kein Befund der Klasse 1 (falsches Recht im engen Sinn).

## Befunde

**1. (Klasse 2, muss) § 411 ZPO „Rechtskraft des Urteiles“ fehlt im Paket und in jedem anderen Paket.**
* **Ort:** `NOR12020548`, Schlüssel `p411/abs1/satz1`, `p411/abs1/satz2`, `p411/abs1/satz3`, `p411/abs2`; Bericht `reviews/2026-12-18-zpo-paket-11.md:7` („nicht geprüft“).
* **Befund:** Der Bericht prüft nicht, ob §§ 411 und 420 bis 422 im RIS fehlen. Meine Gegenprobe ohne RIS-Abfrage:
  * § 411 steht mit Text im Zwischenspeicher (4 Stellen, zum Beispiel „Die Entscheidung über den Bestand oder Nichtbestand einer vom Beklagten zur Compensation geltend gemachten Gegenforderung ist der Rechtskraft nur bis zur Höhe des Betrages theilhaft …“).
  * § 411 steht in `site/gesetze/ZPO.json:388` (`NOR12020548`, „Rechtskraft des Urtheiles“).
  * § 411 steht in keiner Paketliste, auch nicht in Nr 10 (355 bis 390) und Nr 12 (427 bis 467); `stand/ZPO-10001699.json` kennt ihn nur als zitiert (`Grundlagen/Auslegungsquellen.lean`).
  * In der Gliederung `site/gesetze/ZPO.json` ist § 411 der einzige Paragraph zwischen 385 und 430, der in keiner Paketliste steht.
* **Richtig wäre:** § 411 in Paket 11 nachziehen (oder in ein eigenes Mini-Paket eintragen), denn er hat Zahlen und Ausnahmen (Teilrechtskraft, Aufrechnung nur bis zur Höhe, Amtswegigkeit) und hängt an `Teilurteil391` (Gegenforderung).
* **§§ 420 bis 422:** Sie fehlen in der Gliederung (`site/gesetze/ZPO.json`, 419 gefolgt von 423) und im Zwischenspeicher. Das spricht dafür, dass es im RIS keine geltenden Dokumente gibt. Bestätigt habe ich das nicht (keine RIS-Abfrage, laut Auftrag). Der Bericht sollte den Satz „nicht geprüft“ durch diesen Befund ersetzen.

**2. (Klasse 2, soll) § 406 Satz 1 `verurteilungZulaessig`: „nur zulässig, wenn“ wird zu `besteht`.**
* **Ort:** `Urteilsinhalt404.lean:245` (Zweig `faelligkeit ≤ massgebend → .besteht`), Test `faelligkeit_beispiele`.
* **Befund:** Der Text nennt die Fälligkeit als notwendige Bedingung. Das Modell macht sie zur hinreichenden („besteht“) und nennt die Funktion „…Zulaessig“. AGENTS 3.2 („Bedingungswörter“, „zulässig nur, wenn alle Voraussetzungen geprüft sind“) verlangt etwas anderes. Der Test legt `besteht` fest: Mein Handmutant, der `besteht` durch `nichtGeregelt` ersetzt, bricht `faelligkeit_beispiele`.
* **Richtig wäre:** Bei eingetretener Fälligkeit `nichtGeregelt` (die Fälligkeit allein macht die Verurteilung nicht zulässig). Bei fehlender Fälligkeit `ausgeschlossen`. Alternativ den Namen auf „Faelligkeit erfuellt“ ändern. Der Alimente-Zweig (Satz 2 „kann auch“) mit Rechtssatz-Voraussetzung ist als Befugnis in Ordnung.

**3. (Klasse 2, soll) § 412 Abs 1 `urteilFaellenBefugt`: „kann nur von … gefällt werden“ wird zu `besteht`.**
* **Ort:** `Urteilsfaellung412.lean:171`, Test `richterwechsel_beispiele`. Dasselbe Muster erbt `Beschluesse425.lean:129` (`beschlussFassenBefugt`, Test `richterwechsel_beschluss_beispiele`).
* **Befund:** Die Teilnahme an der Verhandlung ist notwendig, nicht hinreichend; „Befugt … besteht“ überdehnt das. Handmutant (`besteht` → `nichtGeregelt`) bricht `richterwechsel_beispiele`. Der Test legt die Überdehnung also fest.
* **Richtig wäre:** Teilnahme → `nichtGeregelt`; ohne Teilnahme → `ausgeschlossen`.

**4. (Klasse 2, soll) § 409 Abs 3 `fristEreignis` / `leistungsfristEnde`: Lesart des Fristbeginns fest verdrahtet.**
* **Ort:** `Urteilsinhalt404.lean:360` bis `366`, Test `leistungsfristende_beispiele`.
* **Befund:** Im ersten Fall heißt es im Text „von dem Tage an … mit dem das Urteil … wirksam geworden ist“, im zweiten „von dem Tage nach Eintritt der Rechtskraft“. Der Docstring nennt selbst, dass „der Ereignistag zählt nicht mit“ im ersten Fall „nicht zwingend“ ist, aber das Modell rechnet stets `ereignis + tage`. Kein Satz zeigt den Unterschied (`W+13` gegen `W+14`). Das Beispiel `.am (tagNr 2026 12 15)` für Ereignis 1. 12. legt ein Ergebnis fest, das der Text offen lässt (AGENTS 3.2: Fristen, „kein Beispiel legt ein Ergebnis fest, das der Text offen lässt“; Offene Lesarten).
* **Richtig wäre:** Im ersten Fall die Lesart als Parameter oder `Ende.offen` zwischen `W+13` und `W+14`, mit einem Satz, der den Unterschied zeigt. Dazu die Beispiele anpassen.

**5. (Klasse 4, soll) Begründung zu § 126 Abs 2 bei gerichtlichen Fristen stimmt nicht mit dem Text.**
* **Ort:** `reviews/2026-12-18-zpo-paket-11.md:87`; Docstrings `Versaeumungsurteil396.lean:285`, `Versaeumungsurteil396.lean:110` bis `114` (Wortlautfragen), `SaeumnisantragZurueckweisung402.lean:195`, `Urteilsfaellung412.lean:238`, `Urteilsfaellung412.lean:287`, `Urteilsfaellung412.lean:422`, `Urteilsinhalt404.lean:363`.
* **Befund:** „§ 126 Abs 2 ist für gerichtliche Fristen nicht gesagt“ stimmt nicht. § 126 Abs 1 nennt „gesetzliche und richterliche Fristen“, Abs 2 sagt „das Ende einer Frist“ ohne Einschränkung. Die Klagebeantwortungsfrist (richterliche Frist; Zeile 114: „sagt der Text nicht“) fällt damit nach dem Wortlaut unter §§ 125 und 126. Offen ist höchstens, ob an das Gericht gerichtete Ordnungsfristen (§§ 397, 402, 414, 415, 417a) „Fristen“ im Sinn des Abs 2 sind.
* **Richtig wäre:** Die Begründung auf diese engere Frage stützen. `Ende.offen` ist als vorsichtige Lesart vertretbar, passt zu `Grundlagen.Fristende` und ist ehrlich. Die Aussage „Text sagt nichts“ gehört aber korrigiert und als Spannung oder Wortlautfrage ausgewiesen. Für die Klagebeantwortungsfrist gilt der Wortlaut ohnehin (Eingabe `Ende`).
* **Zu Parteifristen:** Die Parteifristen (14 Tage Widerspruch, `Versaeumungsurteil396.lean:338`; 14 Tage Ergänzung, `Urteilsberichtigung419.lean:241`) über `tagesfristEnde` passen. `Regel.zpo126` nennt den Karfreitag und lässt den 24. Dezember aus, wie der Text; `tagesfristEnde_ist_zpo126_ende` beweist die Gleichheit. `Fristfunktion` ist nicht nötig (reine Vorwärtsfristen mit Handlung).

**6. (Klasse 2, soll) § 397a Abs 1 `widerspruchZulaessig`: Spannung RS0111095 gegen RS0040874 im Code entschieden.**
* **Ort:** `Versaeumungsurteil396.lean:312` bis `315`, Test `widerspruch_nur_gegen_klagebeantwortung`, Spannung im Kopf (Zeilen 99 bis 106).
* **Befund:**
  * Das Modell verdrahtet `.nachRechtzeitigerKlagebeantwortung → .ausgeschlossen` (RS0040874) und nennt die Gegenseite (RS0111095, „echtes Versäumungsurteil gegen den Kläger, gegen das Widerspruch erhoben werden kann“) nur als „nicht geprüft“.
  * Der Wortlaut sagt zu den anderen Arten nichts (`nichtGeregelt` wäre der ehrliche Ausgang).
  * `.wegenVorbereitenderTagsatzung → .ausgeschlossen` stützt sich allein auf RS0130319 zu § 442a (nicht Gegenstand des Moduls). Der Konstruktor nennt „klagestattgebend“ nur im Docstring, nicht im Typ.
* **Richtig wäre:** Wie bei `Lesart398`: Lesart als Pflichtparameter (oder `.offen`) mit einem Satz, der den Unterschied zeigt. Die Fassungsfrage von RS0111095 steht ohnehin als offen im Kopf.

**7. (Klasse 2, soll) RS0040918 `verstossBeachtlich`: notwendige Bedingung wird zu `besteht`.**
* **Ort:** `Teilurteil391.lean:409`, Test `zwischenurteil_kosten_beispiele` (`verstossBeachtlich true = .besteht`).
* **Befund:** Der Rechtssatz sagt „muss ausdrücklich gerügt werden, um … Beachtung finden zu können“. Bei Rüge ergibt sich daraus nicht schon „beachtlich“. Die Regel „nur … wenn“ in AGENTS 3.2 gilt sinngemäß.
* **Richtig wäre:** Rüge → `nichtGeregelt` (oder `offen`), keine Rüge → `ausgeschlossen`.

**8. (Klasse 3, kann) § 419 `rechtsmittelfristBeginntNeu`: Ausnahme RS0041765 wirkt in beiden Lesarten.**
* **Ort:** `Urteilsberichtigung419.lean:201` bis `207`, Beispiel `rechtsmittelfrist_lesarten`.
* **Befund:** Die dritte Aussage (RS0041765, unanfechtbare Kostenentscheidung) steht vor der Fallunterscheidung und wirkt auch unter `stetsNeuerBeginn` (RS0041797, „stets“). Das ist dokumentiert, aber eine fest verdrahtete Auflösung zwischen RS0041797 und RS0041765.
* **Richtig wäre:** Die Ausnahme als Teil der Lesarten ausweisen (jede Lesart sagt, wie sie mit der Ausnahme verfährt) oder im Docstring ausdrücklich als Entscheidung benennen.

**9. (Klasse 2, kann) § 423 `ergaenzungGeboten`: „geboten“ ohne Antrag und Frist.**
* **Ort:** `Urteilsberichtigung419.lean:231`.
* **Befund:** Die Funktion liefert `besteht` für eine Lücke, ohne den Antrag und die Frist nach Abs 2 zu verlangen. Daneben sagt `nichtErledigtesScheidetAus` (Zeile 279), ohne Antrag scheide der Teil aus. Beides gilt in getrennten Funktionen, kein Satz verbindet Abs 1 und Abs 2.
* **Richtig wäre:** Ein zusammengesetzter Ausgang „Ergänzungsurteil zu fällen“ aus Lücke, Antrag und Frist (`ergaenzungsantragRechtzeitig`), oder der Name „…Moeglich/Beantragbar“.

**10. (Klasse 3, kann) § 391 Abs 3 `teilurteilBeiGegenforderung`: `ausgeschlossen` bei außerprozessualer Aufrechnung.**
* **Ort:** `Teilurteil391.lean:208` bis `212` (Docstring Zeile 206).
* **Befund:** RS0033824 sagt „kein Raum für … ein Teilurteil im Sinne des § 391 ZPO“ über die Gegenforderung; die Funktion betrifft nur Abs 3. Der Docstring „kein Teilurteil im Sinn des § 391 möglich“ liest sich, als wären auch Abs 1 und 2 ausgeschlossen.
* **Richtig wäre:** Docstring auf „kein Teilurteil nach Abs 3 über die Gegenforderung“ einengen, oder `nichtGeregelt` (Abs 3 gilt nicht).

**11. (Klasse 4, soll) Gericht und Instanz der Rechtssätze stimmen nicht.**
* **Ort:**
  * Köpfe „OGH **RW…**“: `Teilurteil391.lean:62` (RW0000187), `SaeumnisantragZurueckweisung402.lean:37` (RW0000001), `Urteilsfaellung412.lean:74` (RW0000755), `Versaeumungsurteil396.lean:84` (RW0000656), `Beschluesse425.lean:43` (RW0000522).
  * Köpfe „OGH **RG…**“: `Urteilsfaellung412.lean:66`, `Beschluesse425.lean:29` (RG0000203, ECLI `OLG0639`).
  * Docstrings: `SaeumnisantragZurueckweisung402.lean:177` („OGH-Landesgerichts-Rechtssatz RW0000001“) und `Beschluesse425.lean:54` („Landesgericht“).
  * `Urteilsinhalt404.lean:68` (RS0105174).
* **Befund:**
  * Die ECLI nennt für alle fünf `RW…` `OLG0009`, das ist das Oberlandesgericht Wien, nicht das Landesgericht und nicht der OGH.
  * RS0105174 ist ein Reichsgerichts-Spruch von 1940 (`RG00002`), der im Docstring von `nachtraeglicheSicherheit` (`Urteilsinhalt404.lean:281`, § 407 Abs 1 Satz 2, „‚inzwischen‘ ist nach dem Schluss der Verhandlung“) ohne Nummer und Gericht als Tatsache steht.
* **Richtig wäre:** Gericht und Instanz aus der ECLI übernehmen („OLG Wien, Rechtssatz RW…“), „OGH“ nur bei OGH-Sprüchen. Der Reichsgerichts-Spruch ist als solcher zu kennzeichnen (AGENTS 3.2: Rechtssätze auf Fassung, Instanz und Reichweite prüfen).

**12. (Klasse 4, kann) Parameternamen in Code-Schrift ohne Deklaration.**
* **Ort:** `Urteilsberichtigung419.lean:199` (`unanfechtbarerTeil`: dieser Name gibt es nirgends, der Parameter heißt `berichtigungBetrifftNurUnanfechtbarenTeil`), `Urteilsberichtigung419.lean:198` (`zweifelOhneBerichtigung`), `Urteilsinhalt404.lean:242` (`verzugOderDrohendeVerletzung`), `Urteilsinhalt404.lean:341` (`abweichendNachGesetz`), `Urteilsinhalt404.lean:220` (`zugesprochen`), `Versaeumungsurteil396.lean:291` (`entschiedenAm`).
* **Befund:** Diese Namen sind Parameter, keine Deklarationen. Der Webbau löst Namen in Code-Schrift gegen die API auf und meldet unbekannte (AGENTS 3.2, „Namen in Code-Schrift“). Gebaut habe ich die Seite nicht; dass `zugesprochen` schon in `Kosten.lean:140` steht, deutet darauf hin, dass Parameternamen im Bestand toleriert werden (offen).
* **Richtig wäre:** Den falschen Namen `unanfechtbarerTeil` berichtigen. Die übrigen in `site/code-ohne-api.txt` eintragen oder ohne Code-Schrift schreiben, falls der Bau sie meldet.
* **Sonst:** Die übrigen Namen in Code-Schrift habe ich gegen die Deklarationen des Projekts geprüft und gefunden; die Zeichenfolgen `NOR…` und `sorry` ausgenommen. Mehrdeutige Namen (ein Name in mehreren Modulen) sind im Bestand üblich (`…_beispiele`); neu und im Fließtext ohne Modulpräfix sind zum Beispiel `ergaenzungsfristEnde` (auch `Kostenentscheidung48.ergaenzungsfristEnde`), `leistungsfristEnde` (auch `VwGG.AufwandersatzAntrag`) und `entscheidungsfristEnde` (auch `AVG.Anbringen`). Ob der Bau sie auflöst, zeigt erst der Bau.

**13. (Klasse 4, kann) Parameter verdeckt Definition.**
* **Ort:** `Versaeumungsurteil396.lean:371`: `aufhebungsbeschlussAnfechtbar (widerspruchZulaessig : Bool)` verdeckt die Definition `widerspruchZulaessig` (Zeile 312).
* **Richtig wäre:** Den Parameter umbenennen (zum Beispiel `widerspruchWarZulaessig`).

**14. (Klasse 3, kann) `einlassung_trennt_abs2_und_399`: Docstring „gegenseitig“, Satz einseitig.**
* **Ort:** `Versaeumungsurteil396.lean:637` bis `640`.
* **Befund:** Der Satz zeigt nur „Einlassung ⇒ kein Abs-2-Urteil“. Die Gegenrichtung („§ 399 nur nach Einlassung“) steht nur in der Definition. Der Docstring „schließt … gegenseitig aus“ geht darüber hinaus.
* **Richtig wäre:** Docstring auf die bewiesene Richtung kürzen, oder die Gegenrichtung als Satz beweisen.

**15. (Klasse 3, kann) Kleinere Punkte ohne Folge für das Ergebnis.**
* `Versaeumungsurteil396.lean:204`: „noch wahrzunehmende Prozesseinrede“ ist ein Rechtsbegriff, hier ein `Bool`. Eine Wertung wäre ehrlicher.
* `Urteilsfaellung412.lean:285`: `getD 0` als Ersatz für fehlende Ereignistage (AGENTS: „nicht angegeben ist `none`, nie 0“; hier nur Neutralelement von `max`, durch `fristereignis415_ohne_weitere_ereignisse` abgesichert). Besser ein Fold über `Option`.
* `Beschluesse425.lean:129`: § 412 Abs 2 (neue Verhandlung bei Besetzungswechsel) ist über „sinngemäß“ nicht übertragen und steht nicht unter „Nicht modelliert“.
* `Teilurteil391.lean:497`: `restschuldAnerkannt … ausgeschlossen`. RS0014276 sagt nur „nicht zu erschließen“ (AGENTS: ein „nicht“-Rechtssatz macht kein „ausgeschlossen“). Besser `nichtGeregelt` oder ein Docstring-Hinweis.
* `Urteilsinhalt404.lean` (`leistungsfristZuBestimmen .reineUnterlassung → ausgeschlossen`): Einschränkung des Wortlauts („Verbindlichkeit zu einer Leistung“) allein durch RS0041265 und RS0041260. Sie fehlt in den Spannungen des Moduls.
* **Merge:** `main` hat seit dem Basiscommit `1cba9c5f` `AustrianLawLean.lean` und `site/module.md` geändert. Der Branch ändert beide Dateien. Bei den Mergen ist mit Konflikten zu rechnen (Werkzeug `tools/module_erzeugen.py` neu laufen lassen).
* Doppelte Module oder Namenskollisionen: keine (kein gleichnamiges Modul in `main` oder in den anderen Worktrees; der Schlusssatz „Keine Rechtsauskunft. Siehe README.“ steht in allen sieben Modulen).

## Werkzeuge

* **`tools/stellen.py … --streng` (alle sieben Module):** 82/82 Absätze, 140/140 Sätze zugeordnet, 0 Fehler, 0 Warnungen. Die drei `@nicht-modelliert` sind in Ordnung: zwei Verordnungsermächtigungen (§ 417 Abs 4 Satz 2, § 418 Abs 1 Satz 4) und die Aufhebungsanmerkung zu § 417a Abs 3 tragen keine prüfbare Rechenregel.
* **`tools/hinweise.py` (alle sieben):** 0 Fehler, 0 Hinweise, 231 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Also keine Einstufung nötig; die Umkehrschlüsse (Befunde 2, 3, 7, 15) hat das Werkzeug nicht gemeldet.
* **`tools/mutiere.py`:** MUTBERICHT `~/scratch/mut/z11/mutiere-final.json` gelesen (Kennzahlen laut Bericht: 418 Mutanten, 397 gültig, 383 getötet, 14 überlebt, 21 ungültig).
  * Die 14 Überlebenden sind kommutative Vertauschungen (`Wertung.und`, `Ereignis + Tage`) und gleichwertig, wie behauptet.
  * Unbehandelt ist keine Zeile: Die „30 Sätze ohne brechenden Mutanten“ und die „48 Definitionen ohne gültigen Mutanten“ haben im Modulkopf je eine Liste mit Handmutanten.
  * Ich habe den Lauf nicht wiederholt. Meine zwei Handmutanten (unten) wurden getötet, wie erwartet.

## Satz für Satz

Geprüft sind alle Paragraphen mit Zahl, Frist, Ausnahme, `Ausgang`-, `Bool`- oder `Option`-Ergebnis oder Lesart. Verweis- und Definitionsnormen nur Kopf und Zuordnung.

| Paragraph | Ergebnis |
|---|---|
| § 391 Abs 1 bis 3, `teilurteilMoeglich`, `teilurteilBeiWiderklage`, `teilurteilBeiGegenforderung` | in Ordnung (Quantor „genau eine von beiden reif“ stimmt; „nicht im rechtlichen Zusammenhang“ korrekt mit `Wertung.nicht`); Befund 10 (Docstring) |
| § 392, § 393, § 393a (`alsEndurteilImRechtsmittel`, `verhandlungGehemmt`, `aussetzungAnordnen`, `zwischenurteilUeberVerjaehrung`) | in Ordnung; Hemmung bei § 393 Abs 3 Satz 2 und 3 und § 393a Satz 2 stimmt; Befund 7 für `verstossBeachtlich`. Zwischenurteil bei Schaden (RS0102003) ist als Rechtssatz-Einschränkung mit Satz `wortlaut_und_rechtssatz_zum_schadenseintritt` ausgewiesen |
| § 394, § 395 | in Ordnung (Antrag als `ausgeschlossen` nach RS0040816 durch den Wortlaut „auf Antrag“ getragen); `restschuldAnerkannt` siehe Befund 15 |
| § 396 Abs 1 bis 4 (`erledigung396`) | in Ordnung: ohne Antrag `nichtGeregelt`, unerledigte Prozesseinrede vor jeder Wertung, Säumnis, Schlüssigkeit und Widerlegung mit Voreinstellung `.offen` (Satz `voreinstellung_offen`), Monotonie in allen drei Wertungen bewiesen; Befund 15 (Rechtsbegriff als `Bool`) |
| § 397, § 397a | Befund 6 (Art des Versäumungsurteils); Frist, Zuständigkeit und Aufhebung in Ordnung; § 397 Satz 2 Beginn der Achttagesfrist ist als Annahme „Einlangen“ ausgewiesen; Befund 5 |
| § 398, § 399, § 400 | in Ordnung; `Lesart398` als Pflichtparameter ohne Voreinstellung, `lesarten_398_verschieden` zeigt den Unterschied; Befund 14 |
| § 401, § 402, § 403 | in Ordnung (Streitgenossenschaft: „auch nur betreffs eines“ als `any`, feststehend vor offen; Z 3 gehört nicht zu Abs 2, durch Beispiele belegt); Befund 11 (Gerichtsangabe), Befund 5 |
| § 404, § 405 | in Ordnung (Ausnahmen „früher entschieden“, „vorbehalten“; Minus gegenüber Antrag zulässig) |
| § 406 | Befund 2 |
| § 407, § 408 | in Ordnung; Befund 11 (Reichsgerichts-Spruch als Tatsache) |
| § 409 | Befund 4, Befund 5 |
| § 410 | in Ordnung (Geldbetrag ausgenommen, Klageabweisung gegenstandslos) |
| § 412, § 413 | Befund 3 |
| § 414 Abs 1 bis 4 | in Ordnung; Frist vier Wochen (28 Tage) und Beispiele nachgerechnet (17. 12. 2026 + 28 = 14. 1. 2027 stimmt); `alsNichtGefaelltAnzusehen` beschränkt „In allen anderen Fällen“ auf die Lage „verkündet in Gegenwart aller Parteien“, im Docstring ausgewiesen; Befund 5 |
| § 415, § 416 | in Ordnung; `fristereignis415` mit Annahme „spätester Tag“ im Docstring und im Beispiel `faellungsfrist_beispiele`; § 416 Abs 3 „nur auf Verlangen“ stimmt; Befund 15 (`getD 0`) |
| § 417, § 417a | in Ordnung (Z 1 bis Z 4, Abs 2, Abs 3, Abs 4; Frist 14 Tage mit Beispielen am 14. 12. und 11. 12. 2026); `.offen` in `gekuerzteAusfertigungZulaessig` passt zu `Ende.offen`; Befund 5 |
| § 418 | in Ordnung |
| § 419 | in Ordnung (Abs 1 „jederzeit“, „offenbare Unrichtigkeiten“ nur bei den anderen Unrichtigkeiten, Abs 2 bis 4); Befund 8 (Lesarten der Rechtsmittelfrist), Befund 12 |
| § 423, § 424 | Befund 9; Antragsfrist 14 Tage über `tagesfristEnde` stimmt (Beispiele 10. 12. und 11. 12. 2026), `ergaenzungHemmtRechtsmittelfrist` stimmt |
| § 425, § 426 | in Ordnung; Befund 3 (Übernahme von § 412 Abs 1), Befund 15 (§ 412 Abs 2); `wirkungenDerZustellung`: der Zweig „Zustellung vorgeschrieben, noch nicht zugestellt → ausgeschlossen“ beschreibt nur, dass die Wirkungen der Zustellung erst mit der Zustellung eintreten, das ist kein Umkehrschluss |

**Verweisdiagramm** (`site/dot/zpo-verweise.dot`, 29 neue Zeilen): Knoten und Kanten sind stimmig. Die RIS-Verknüpfungen zeigen auf die jeweils erste Dokumentnummer (`NOR12020527`, `NOR12020538`, `NOR12020541`, `NOR12020549`, `NOR40243667`, `NOR40243671`, `NOR12020563`).
* Die Kanten folgen den Verweisen im Gesetzestext: `Beschluesse425 → Urteilsfaellung412` (§ 425 → § 412, § 426 → § 414), `SaeumnisantragZurueckweisung402 → Streitgenossenschaft` (§ 14) und `→ Versaeumungsurteil396`, `Teilurteil391 → Klagsaenderung235` (§ 236), `→ VorbereitendeTagsatzung257` (§ 259), `→ Kostenentscheidung48` (§ 52), die Kanten von `Urteilsfaellung412` (§ 417 → § 75a, § 179, § 180, § 275, § 278; § 415 → § 193), `Urteilsinhalt404 → Verbindung187`, `→ Endurteil390` und `→ Urteilsfaellung412`, `Versaeumungsurteil396 → RuhenVerfahren168`, `→ VersaeumungWiedereinsetzung`.
* Die neuen Kanten von `Verfahrensgang` (§ 464 → § 416) und `Verhandlungsprotokoll207` (§ 207 → § 418) zu `Urteilsfaellung412` sind sachlich richtig.
* Es fehlt keine Kante zu einer Bestimmung, die das Paket modelliert; die zusätzlichen Kanten zu § 411 gibt es mangels Modul nicht (Befund 1).
* Das `zpo_verweise.py --pruefen` habe ich nicht erneut gestartet.

## Eigene Mutanten

* `Urteilsfaellung412.lean:171`: `urteilFaellenBefugt`, `besteht` durch `nichtGeregelt` ersetzt (Kopie `/home/hsy/scratch/mut/z11-review/M1.lean`). Ergebnis: getötet, `richterwechsel_beispiele` bricht (Test legt die Überdehnung aus Befund 3 fest).
* `Urteilsinhalt404.lean:245`: `verurteilungZulaessig`, Zweig `faelligkeit ≤ massgebend → .besteht` durch `.nichtGeregelt` ersetzt (Kopie `…/M2.lean`). Ergebnis: getötet, `faelligkeit_beispiele` bricht (Test legt die Überdehnung aus Befund 2 fest).

## Gegenprobe Offenes Recht

Nicht gemacht (keine Abfrage am Netz; die Abdeckung der Paragraphen ergab sich aus der Gliederung und dem Zwischenspeicher).

## Nicht geprüft

* **Webbau, Gate, Vollbau, `check_links.sh`, Negativkontrollen:** nicht gelaufen (laut Auftrag); damit nicht belegt, ob die Namen in Code-Schrift (Befund 12) beim Bau gemeldet werden.
* **Wortlautzitate, Hashes und Rechtssatz-Zitate in »…«:** Aufgabe der Automatik; nicht wiederholt.
* **RIS:** keine Abfragen; Fassungsgeschichte von § 392 Abs 2 (Verweis auf § 52 Abs 2), von § 399 und § 442 (ZVN 2002) und ob RS0111095 noch gilt, bleiben offen wie im Bericht. Den Text von § 52 Abs 2 habe ich im Zwischenspeicher gelesen: Satz 2 („Bei Erlassung … eines Versäumungs-, Verzichts- oder Anerkenntnisurteils ist ein Vorbehalt der Kostenentscheidung jedenfalls unzulässig“) stimmt zu `nebengebuehren_vorbehalt_beim_versaeumungsurteil`.
* **Mutationstests des Agenten:** die 90 Handmutanten und 35 gezielten Mutanten habe ich nicht wiederholt, nur gelesen.
* **`Grundlagen.Wertung` und `Verfeinerbar`-Beweise:** nur nach Aufbau gelesen (Monotonie-Sätze), nicht nachgerechnet; sie wurden gebaut und tragen keine Axiome (Angabe des Berichts, nicht von mir wiederholt).
* **Reichweite:** Rechtssätze, die der Bericht nur als „zitiert und nicht modelliert“ führt (124 Stück), habe ich nicht einzeln gelesen. Auf Reichweite habe ich nur diejenigen geprüft, die ein Modell trägt: RS0040918, RS0033824, RS0014276, RS0041765, RS0041760, RS0041797, RS0040884, RS0036451, RW0000001, RS0124527, RW0000522, RS0105174.
