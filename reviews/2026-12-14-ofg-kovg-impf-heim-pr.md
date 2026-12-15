# Semantische Prüfung: OFG, KOVG, HOG, ImpfSchG und Fragen

> **Hinweis (15. 12. 2026):** Das Impfschadengesetz ist nicht mehr Teil dieses Beitrags, weil es zu einem offenen Paket in `PLAN.md` gehört (AP 184, Epidemiegesetz 1950 und Impfschadengesetz). Die Funde zum ImpfSchG unten sind damit gegenstandslos; die Fragen zum HOG stehen jetzt in `AustrianLawLean/Fragen/Heimopfer.lean`.

Geprüft wurden alle neun neuen Gesetzesmodule (`AustrianLawLean/OFG/Anspruch.lean`, `AustrianLawLean/OFG/Leistungen.lean`, `AustrianLawLean/KOVG/Anspruch.lean`, `AustrianLawLean/KOVG/Minderung.lean`, `AustrianLawLean/KOVG/Rente.lean`, `AustrianLawLean/HOG/Anspruch.lean`, `AustrianLawLean/HOG/Rente.lean`, `AustrianLawLean/ImpfSchG/Anspruch.lean`, `AustrianLawLean/ImpfSchG/Leistungen.lean`) sowie die beiden Fragendateien (`AustrianLawLean/Fragen/Kriegsopfer.lean`, `AustrianLawLean/Fragen/OpferImpfHeim.lean`) gegen die zitierten RIS-Normtexte (`sources/NOR*.txt`) nach dem Standard aus `SKILL.md`.

---

## Klasse 1 — Falsche Rechtsaussage im Modell

### 1. Fehlende Kausalitätsprüfung („und hiefür“) in `lit1e`
* **Datei / Deklaration:** `AustrianLawLean/OFG/Anspruch.lean`, `lit1e` (Z. 116–120)
* **Klasse:** 1
* **Rechtstext / Behauptung:** § 1 Abs 1 Eingangssatz OFG (`NOR40067003`) verlangt für alle Buchstaben des Abs 1, dass die Person für ein freies Österreich gekämpft oder sich rückhaltlos eingesetzt hat „**und hiefür** in der Zeit vom 6. März 1933 bis zum 9. Mai 1945 … e) nachweisbar aus politischen Gründen mindestens ein Jahr … in Haft waren“. Auch der Dateikopf (Z. 31–35) betont die Trennung von Grund (`grund`) und Kausalität (`kausal`).
* **Tatsächlicher Lean-Code:** `lit1e` prüft `t.kausal` überhaupt nicht, sondern gibt bei `12 ≤ t.haftMonate` oder `12 ≤ t.freiheitsbeschraenkungMonate` unmittelbar `t.grund` und bei `6 ≤ t.haftMonate` nur `und t.schwereLeiden t.grund` zurück.
* **Gegenbeispiel:** `{ beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 12, kausal := .nein }` liefert `lit1e ... = .ja`, obwohl die Kausalität („hiefür“) ausdrücklich verneint ist.

---

## Klasse 2 — Aussage ohne Beleg oder zu weit

### 2. Falsches Gesetz für den geschilderten Sachverhalt („Präsenzdienst“)
* **Datei / Deklaration:** `AustrianLawLean/Fragen/Kriegsopfer.lean`, `frage_fuenfzehn_keine_grundrente` (Z. 19–23)
* **Klasse:** 2
* **Behauptung in Frage/Antwort:** Die Frage schildert eine Dienstbeschädigung „Bei meinem **Präsenzdienst**“ mit 15 vH MdE; die Antwort verneint die Grundrente unter Berufung auf § 9 Abs 1 und § 7 Abs 1 KOVG (`KOVG.Rente.grundrentenProzent 15 = none`).
* **Sachlicher Widerspruch:** Das KOVG 1957 gilt nach § 1 Abs 1 KOVG (`NOR12094283`) für Kriegsopfer (militärische Dienste für die Monarchie, die Republik vor 1938 oder nach dem 13. März 1938 in der deutschen Wehrmacht). Gesundheitsschädigungen im österreichischen Präsenzdienst (Bundesheer) fallen nicht unter das KOVG 1957, sondern unter das Heeresentschädigungsgesetz (HEG, vormals HVG 1964). Die Antwort wendet auf den geschilderten Fall das falsche Gesetz an.

### 3. Verdeckter Zweig durch `beispielGesund` und unbewiesener, widersprüchlicher Antwortteil zum Ausweis
* **Datei / Deklaration:** `AustrianLawLean/Fragen/Kriegsopfer.lean`, `frage_zehn_monate_haft` (Z. 40–48)
* **Klasse:** 2
* **Behauptung in Frage/Antwort:** Zehn Monate politische Haft 1944 ohne schwere Leiden führten (a) zur Anerkennung nach § 1 Abs 2 lit b OFG, (b) „dann gibt es einen Opferausweis (§ 4 Abs 3)“, während (c) § 1 Abs 1 lit e nicht erfüllt sei.
* **Tatsächlicher Lean-Code:**
  ```lean
  lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, schwereLeiden := .nein } = .nein ∧
  anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 10, schwereLeiden := .nein } = .ja
  ```
* **Warum:**
  1. `beispielGesund` (`OFG/Anspruch.lean`, Z. 144–146) setzt `mdeProzent := 60` und `monateMde50 := 6`. Dadurch sind im zweiten Konjunktionsglied bereits `lit1d` und `abs2c` gleich `.ja`; `anerkannt ... = .ja` bliebe selbst mit `freiheitsverlustMonate := 0` wahr. Anders als in `OFG.Anspruch.haft_verfolgung_anerkannt` wird `abs2b` hier gar nicht geprüft.
  2. Die Aussage „dann gibt es einen Opferausweis (§ 4 Abs 3)“ wird im Theorem nicht bewiesen (`OFG.Leistungen.ausweis` wird nicht aufgerufen) und widerspricht sogar dem übergebenen Datensatz, der wegen 60 vH MdE über 6 Monate eine Amtsbescheinigung (§ 4 Abs 1 OFG) auslösen würde.

---

## Klasse 3 — Lücke oder Unschärfe

### 4. Vermischung von Kampfopfer-Grund (§ 1 Abs 1) und Verfolgungsgrund (§ 1 Abs 2) in einem Feld
* **Datei / Deklaration:** `AustrianLawLean/OFG/Anspruch.lean`, `Tatsachen.grund`, `lit1d`, `lit1e`, `abs2b`, `abs2c`, `anerkannt` (Z. 87–89, 109–139)
* **Klasse:** 3
* **Problem:** § 1 Abs 1 OFG verlangt aktiven Kampf oder rückhaltlosen Einsatz für ein freies Österreich, § 1 Abs 2 OFG hingegen politische Verfolgung (etwa aus Gründen der Abstammung oder Religion) durch Behörden- oder NSDAP-Maßnahmen. Im Modell teilen sich alle vier Tatbestände ein einziges Feld `grund : Wertung`.
* **Folge / Gegenbeispiel:** Für einen bloß nach § 1 Abs 2 Verfolgten (ohne aktiven Widerstand nach Abs 1) führt `grund := .ja` bei 12 Monaten Haft oder 6 Monaten MdE ≥ 50 vH automatisch zu `lit1e = .ja` bzw. `lit1d = .ja`, obwohl die Unterscheidung zwischen Abs 1 und Abs 2 für den Ausweis (§ 4 Abs 1 vs. Abs 3 OFG) rechtserheblich ist.

### 5. Übersehene gesetzliche Ausnahme des § 11 Abs 13 OFG bei fehlender Amtsbescheinigung
* **Datei / Deklaration:** `AustrianLawLean/OFG/Leistungen.lean`, `opferrentenProzent`, `ohne_amtsbescheinigung_keine` (Z. 50–56, 98–102, 123–125)
* **Klasse:** 3
* **Problem:** `opferrentenProzent` verlangt ausnahmslos `amtsbescheinigung = true`, und der Docstring zu `ohne_amtsbescheinigung_keine` (Z. 123) behauptet pauschal: „Ohne Amtsbescheinigung keine Opferrente, auch nicht mit Vermutung.“
* **Rechtstext:** § 11 Abs 13 OFG (`NOR40170130`) bestimmt jedoch ausdrücklich: „Der Anspruch auf Rentenfürsorge besteht auch dann, wenn ein Anspruch auf Ausstellung einer Amtsbescheinigung ausschließlich wegen Fehlens der österreichischen Staatsbürgerschaft nach dem 27. April 1945 nicht gegeben ist oder war.“ Diese Ausnahme fehlt sowohl im Modell als auch unter `## Nicht modelliert` (Z. 50–56).

### 6. Fehlende Obergrenze `m ≤ 100` in `mitumfasst`, `schwerbeschaedigt`, `erwerbsunfaehig` und `rentenAnspruch`
* **Datei / Deklaration:** `AustrianLawLean/KOVG/Minderung.lean`, `mitumfasst`, `rentenAnspruch`, `schwerbeschaedigt`, `erwerbsunfaehig` (Z. 67–79)
* **Klasse:** 3
* **Problem:** § 9 Abs 2 KOVG (`NOR40094968`) begrenzt die Erwerbsunfähigkeit auf „90 v. H. und 100 v. H.“; eine Minderung der Erwerbsfähigkeit über 100 vH existiert rechtlich nicht. Während `KOVG.Rente.prozentVon` Werte über 100 korrekt mit `none` abweist, fehlt diese Schranke in `KOVG/Minderung.lean`.
* **Gegenbeispiel:** `mitumfasst 105 = some 110`, `mitumfasst 110 = some 110`, `schwerbeschaedigt 110 = some true`, `erwerbsunfaehig 110 = some true`, `rentenAnspruch 150 = true`. Dies schlägt auch auf `OFG.Anspruch.abs2c` durch (`abs2c { beispielGesund with mdeProzent := 110 } = .ja`).

### 7. `Ort.sonstige` vermischt „nicht modelliert“ mit „kein Anspruch“
* **Datei / Deklaration:** `AustrianLawLean/HOG/Anspruch.lean`, `Ort.sonstige`, `ortErfasst`, `anspruchDemGrunde` (Z. 69–70, 81–87, 118–122)
* **Klasse:** 3
* **Problem:** Zwar wird `Ort.sonstige` nicht fälschlich als `true` ausgegeben und die Engführung unter `## Nicht modelliert` (Z. 69–70) genannt. Dennoch bündelt derselbe Konstruktor echte Ausschlussfälle (z. B. Klinikaufenthalt als Erwachsener, Z. 176–178) mit den gesetzlich erfassten, aber nicht modellierten „vergleichbaren Einrichtungen“ (§ 1 Abs 1, Abs 4 HOG) und liefert pauschal `false` statt eines eigenen Zustands für „nicht geregelt/nicht modelliert“ (`Option Bool` oder `Wertung`).

### 8. Fehlende jährliche Rundungsbasis (§ 2 Abs 2 Satz 3 HOG), fehlender geltender Betrag und Division durch 0 in `rentenCent`
* **Datei / Deklaration:** `AustrianLawLean/HOG/Rente.lean`, `rentenCent`, `rente_mono_faktor` (Z. 9–13, 35–36, 56–57, 80–86)
* **Klasse:** 3
* **Problem:**
  1. § 2 Abs 2 Satz 3 HOG (`NOR40260610`) lautet: „Der gerundete Betrag ist die Basis der Anpassung für das jeweilige Folgejahr.“ Dieser Satz fehlt im Zitat (Z. 9–13) und im Modell: `rentenCent z n` vervielfacht stets nur den Grundbetrag 2017 (`30000`) mit einem einzigen Bruch `z/n` und bildet die jährliche Zwischenrundung nicht ab. Zudem fehlt der geltende angepasste Betrag samt Fundstelle der Anpassungsverordnung/-kundmachung (`SKILL.md`, Punkt 6).
  2. In `rentenCent z n := rundeZehnCent (grundbetragCent * z / n)` fällt die `Nat`-Division bei `n = 0` stillschweigend auf `0` (`rentenCent z 0 = 0`), und der Satz `rente_mono_faktor` („bei jedem Nenner“) wird für `n = 0` trivial (`0 ≤ 0`).

### 9. Ungeprüfte Betragsanpassungsverordnungen für den Pauschalbetrag 883,56 €
* **Datei / Deklaration:** `AustrianLawLean/ImpfSchG/Leistungen.lean`, `pauschaleCent` (Z. 34–37, 48–49)
* **Klasse:** 3
* **Problem:** Der Dateikopf (Z. 35–37) vermerkt ausdrücklich, dass die Betragsanpassungen nach BGBl. II Nr. 419/2022, 402/2023, 364/2024 und 247/2025 „**nicht geprüft**“ wurden; das Modell enthält daher nur den Grundbetrag der Fassung ab 1. Jänner 2002 (883,56 €) ohne geltenden Wert und ohne Prüfung der Verordnungen. Nach `SKILL.md`, Punkt 6 („Ein angepasster Betrag steht als Grundbetrag des Gesetzes und als geltender Wert mit Fundstelle; fehlt die Verordnung oder Kundmachung, die ihn ändert, ist das ein Fund“) ist dies eine offene Lücke.

### 10. Verengter Umfang und zu weiter Docstring bei `heilkostenAnspruch`
* **Datei / Deklaration:** `AustrianLawLean/ImpfSchG/Leistungen.lean`, `heilkostenAnspruch` (Z. 79–82)
* **Klasse:** 3
* **Problem:** § 2a Abs 1 ImpfSchG (`NOR40020001`) gilt für „eine Entschädigung im Sinne des § 2 Abs. 1 **lit. a und b**“, umfasst also neben den Behandlungskosten (lit a) auch die Kosten für **Maßnahmen zur Rehabilitation** (lit b); Name und Docstring verengen dies auf „Heilkosten“. Zudem formuliert der Docstring „mit Dauerfolgen immer“ zu weit, weil `heilkostenAnspruch` den Grundanspruch nach §§ 1, 1a, 1b ImpfSchG nicht voraussetzt.

---

## Klasse 4 — Form

### 11. Verdeckter Zweig im Beispielsatz `haft_verfolgung_anerkannt`
* **Datei / Deklaration:** `AustrianLawLean/OFG/Anspruch.lean`, `haft_verfolgung_anerkannt` (Z. 155–161)
* **Klasse:** 4
* **Warum:** Der dritte Konjunktionszweig (`anerkannt { beispielGesund with ... } = .ja`) erbt `mdeProzent := 60` und `monateMde50 := 6` aus `beispielGesund`, sodass `anerkannt` dort bereits über `lit1d` und `abs2c` wahr ist. Da der zweite Konjunktionszweig `abs2b` eigens prüft, ist der Fehler hier rein formaler Natur (unschöne Testkonstruktion).

### 12. Kleinere Prosa- und Docstring-Unschärfen in `KOVG/Anspruch.lean`
* **Datei / Deklaration:** `AustrianLawLean/KOVG/Anspruch.lean`, `## Befunde`, `beispielAusnahme`, `ausnahme_hebt_ausschluss` (Z. 37–39, 110–112, 125–127)
* **Klasse:** 4
* **Warum:**
  1. In `## Befunde` (Z. 38) heißt es ungenau „oder ist der Vorsatz rechtskräftig festgestellt“ (unterschlägt dort die erste Alternative des § 5 Satz 1 ohne Strafurteil), und der zugeordnete Satz `feststehend_schlaegt_offen` (Z. 122–123) prüft nur `staatsbuerger := false` (der Vorsatzfall steht erst in `vorsatz_schlaegt_offen`).
  2. `beispielAusnahme` (Z. 110–112) kommentiert „Selbstmord durch die Dienstverhältnisse“ (§ 5 Z 1), baut aber auf `beispielVorsatz` (`vorsatzStrafurteil := true`) statt auf `beispielHerbeigefuehrt` (`vorsatzHerbeigefuehrt := true`) auf.
  3. Der Docstring zu `ausnahme_hebt_ausschluss` (Z. 125) verspricht „mit Ausnahme bleibt die Wertung der Kausalität maßgeblich“, der Satz beweist aber nur `ausgeschlossen s = false`.

### 13. Fehlende Abschnittsüberschrift `## Nicht modelliert`
* **Datei / Deklaration:** `AustrianLawLean/HOG/Rente.lean`, Dateikopf (Z. 40–42)
* **Klasse:** 4
* **Warum:** Die beiden Aufzählungspunkte zu nicht modellierten Teilen (VOG-Anrechnung, Neubemessung, Steuerfreiheit, Rückforderung, Leistungsbeginn nach § 5 Abs 1) stehen ohne eigene Überschrift `## Nicht modelliert` unmittelbar unter `## Befunde`.

### 14. Ungünstiges Beispieljahr 1978 für die Pocken-Impfpflicht nach § 1 Z 2 ImpfSchG
* **Datei / Deklaration:** `AustrianLawLean/Fragen/OpferImpfHeim.lean`, `frage_impfung_pocken_1978` (Z. 48–54)
* **Klasse:** 4
* **Warum:** Die Frage wählt das Jahr 1978 für „gegen Pocken impfen lassen müssen“ nach dem Pockengesetz 1948 (§ 1 Z 2 ImpfSchG). Gerade für die Kalenderjahre 1977 und 1978 galt jedoch das Ausnahmegesetz BGBl. Nr. 167/1977 (§ 1 Z 4 ImpfSchG, im Modul nicht modelliert). Ein Beispieljahr vor 1977 (z. B. 1975) wäre für § 1 Z 2 stimmiger.

---

Funde: Klasse 1: 1, Klasse 2: 2, Klasse 3: 7, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 1, `lit1e` ohne `kausal`) | Keine Änderung. Das „hiefür“ des Eingangssatzes bezieht sich auf den Kampf; bei lit e ist der Zusammenhang („nachweisbar aus politischen Gründen … in Haft“) im Merkmal `grund` enthalten, und `kausal` ist laut Feldkommentar für lit c, d und Abs 2 vorgesehen. Wortlaut (`NOR40067003`) gelesen; die Lesart steht im Dateikopf. Kein Rechtssatz verlangt mehr. |
| 2 | `Fragen/Kriegsopfer.lean`: Frage spricht jetzt von Kriegsdienst und Dienstbeschädigung nach dem KOVG, nicht von Präsenzdienst. |
| 3 | Satz zu `frage_zehn_monate_haft` beweist jetzt `lit1e = .nein` und `abs2b = .ja` (ohne den verdeckten Zweig über `beispielGesund`); der Satz über den Opferausweis ist aus der Antwort gestrichen. |
| 4 | Keine Änderung: Die gemeinsame Wertung `grund` ist im Feldkommentar als „Kampf, politisch“ bzw. Verfolgungsgrund gekennzeichnet; die Unterscheidung für den Ausweis (§ 4) ist nicht modelliert. |
| 5 | § 11 Abs 13 OFG unter „Nicht modelliert“ in `OFG/Leistungen.lean` aufgenommen; Docstring von `ohne_amtsbescheinigung_keine` auf „im Modell“ eingeschränkt. |
| 6 | Obergrenze 100 vH unter „Nicht modelliert“ in `KOVG/Minderung.lean` genannt. |
| 7 | Keine Änderung: `Ort.sonstige` ist im Kopf als Engführung unter „Nicht modelliert“ genannt. |
| 8 | § 2 Abs 2 Satz 3 HOG (Basis der Anpassung) und Nenner 0 unter „Nicht modelliert“ in `HOG/Rente.lean`. |
| 9 | Keine Änderung: Die Betragsanpassungen sind im Kopf als ungeprüft genannt. |
| 10 | Docstring von `heilkostenAnspruch` nennt lit a (lit b nicht modelliert) und den vorausgesetzten Grundanspruch. |
| 11 | Beispiel `haft_verfolgung_anerkannt` setzt `mdeProzent` und `monateMde50` auf 0, damit `anerkannt` allein über Abs 2 lit b wahr ist. |
| 12 bis 13 | Form, nicht geändert. |
| 14 | Frage zur Pocken-Impfung nennt das Jahr 1975 statt 1978 (`frage_impfung_pocken_1975`). |

### Nachtrag der Schlussprüfung (15. 12. 2026)

* 1 und 4: Der Grund ist jetzt nach Absätzen getrennt: `kampf` (§ 1 Abs 1 Eingangssatz mit „hiefür“, bei lit e „nachweisbar aus politischen Gründen“) für lit d und e, `verfolgung` (§ 1 Abs 2 Eingangssatz) für Abs 2 lit b und c. Ein nur nach Abs 2 Verfolgter ist kein Opfer nach Abs 1 lit e (`verfolgung_ohne_kampf`). Die Lesart, dass lit e das „hiefür“ in der Wertung `kampf` trägt und `kausal` nicht eigens abfragt, steht jetzt als Annahme 4 im Kopf von `OFG/Anspruch.lean`; die Frage bleibt offen.
* 7: `Ort.vergleichbar` für die vergleichbaren und entsprechenden Einrichtungen des § 1 Abs 1 und 4 HOG; ob eine Einrichtung dazugehört, entscheidet der Aufrufer. `Ort.sonstige` ist nur noch, was nicht dazugehört.
* Zusätzlich: ImpfSchG § 1 Z 4 ist eine eigene Grundlage (`pockenAusnahmen1977bis1980`, Wortlaut im Kopf), statt unter `keine` ausgeschlossen zu sein; das Merkmal „im Bundesgebiet“ des § 1a ist ein Tatsachenfeld (`impfgesetz_nur_im_bundesgebiet`), statt eine Impfung im Ausland zu Unrecht zu erfassen.
* 13: `HOG/Rente.lean` hat jetzt den Abschnitt „Nicht modelliert“.
