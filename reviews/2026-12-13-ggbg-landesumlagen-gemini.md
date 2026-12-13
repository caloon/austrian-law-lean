# Semantische Prüfung: K-GGBG Allaussagen und Landesumlagen Allaussagen

Review durch ein zweites Modell (Gemini 4 Neon), ohne Shell und ohne Netz; ihm lagen der Diff, die geänderten Dateien, `.agents/skills/semantische-pruefung/SKILL.md` und die zitierten RIS-Texte vor (`sources/` meint diese Beilage). Zeilenangaben beziehen sich auf den geprüften Stand.

Geprüft wurden nach `SKILL.md` alle im Diff enthaltenen neuen und geänderten Dateien:
* `AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean`
* `AustrianLawLean/Fragen/Gemeindegrundabgabe.lean`
* `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`
* `AustrianLawLean/Fragen/Landesumlagen.lean`
* `AustrianLawLean.lean`, `site/module.md`, `site/build.py`

**Prüfgrenzen:** `site/befunde.md` ist im Diff nicht enthalten. Von den herangezogenen Gesetzestexten liegt in `sources/` lediglich § 7 FAG 2024 (`sources/NOR40258535.txt`) bei; die Landesgesetze (K-GGBG, Oö. Bezirksumlagegesetz 1960, Oö. Landesumlagegesetz 2008) sowie die Basismodule `Gemeindegrundbenuetzung.lean` und `Umlagen.lean` liegen nicht als Volltext bei, sodass Wortlautzitate der Landesgesetze hier nicht gegen Originalquellen verifiziert werden konnten. Alle Sätze, Richtungen, Grenzen und Zahlenbeispiele wurden vollständig von Hand nachgerechnet.

---

## Übersicht der Funde

| Nr | Klasse | Datei | Deklaration / Zeile | Kurzbeschreibung |
|----|--------|-------|---------------------|------------------|
| 1 | 2 | `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean` | `ooe_rundung_nicht_monoton` (Z. 237–243) | Docstring behauptet „bei einem weiteren [Cent] wieder“ im Rahmen; tatsächlich ist `41 095 890 290` Cent noch `some false`, der Satz springt um **12 Cent** auf `41 095 890 301` Cent. |
| 2 | 3 | `AustrianLawLean/Fragen/Landesumlagen.lean` / `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean` | `frage_ooe_festbetrag` (Z. 22–30), `ooe_ab_2044_im_rahmen` (Z. 197–198) | Aussage für das Jahr **2044** („für jeden Betrag eingehalten“) ohne Vorbehalt zur gesetzlichen Befristung des § 7 FAG 2024 mit 31.12.2028; `frage_ooe_festbetrag` beweist für 2044 zudem nur einen Einzelbetrag ohne Verweis auf `ooe_ab_2044_im_rahmen`. |
| 3 | 4 | `AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean` | `abgabe_ueber_rahmen_beispiel` (Z. 113–117) | Docstring behauptet „das Vielfache von 1000 Cent ist also nötig“; es ist nur hinreichend, nicht notwendig (Gegenbeispiel: `s = 61`, `n = 984` Cent). |
| 4 | 4 | `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean` | Beispiel zu `landesumlage_ohne_festbetrag` (Z. 367–370) | Docstring schreibt „genau 9 456 790,04 Cent“; der exakte Wert ist `9 456 790,0374` Cent (also gerundet). |
| 5 | 4 | `site/module.md` | Eintrag `LandesAbg/UmlagenAllaussagen.lean` (Z. 1096) | „keine Rechtsprechung“ widerspricht dem Modulkopf von `UmlagenAllaussagen.lean` (Z. 46–47: „Keine eigene“, Rechtsprechung zur Landesumlage VfGH A31/04, A6/83 steht in `Umlagen.lean`). |
| 6 | 4 | `AustrianLawLean/Fragen/Landesumlagen.lean` | `frage_bezirksumlage` (Z. 32–39) | Materielle Voraussetzung des § 3 Abs 4 Oö. Bezirksumlagegesetz 1960 („unbedingt notwendiger Bedarf“) wird nicht als Vorbehalt genannt; kein Verweis auf `bezirksumlage_ohne_verordnung_hoechstens_viertel`. |
| 7 | 4 | `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean` | Modulkopf (Z. 24, 35, 39–40), `bezirksumlage_mono_grundlage` (Z. 247), `bezirksumlage_mono_hebesatz` (Z. 252), `anteil_mono` (Z. 277) | Prosa sagt „wächst mit …“, bewiesen ist schwache Monotonie (`≤`, Treppenfunktion durch Abrundung; bei `anteil_mono` mit `s = 0` konstant `0`). |
| 8 | 4 | `AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean` | `abgabe_null_gdw` (Z. 74–75), `durchleitung_getrennt_gemeinsam` (Z. 148–151) | Einzel-Docstrings nennen nicht die Abhängigkeit von Annahme 2 (Abrundung auf ganze Cent), anders als `abgabe_scharf` (Z. 63) und der Modulkopf. |

---

## Detailbefunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung
Keine Funde. Alle Ungleichungen, Rundungsschranken und Monotonierichtungen in beiden Modulen sind formal und inhaltlich in der richtigen Richtung.

### Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`, `ooe_rundung_nicht_monoton` (Z. 237–243)**
   * **Behauptung im Docstring (Z. 237–238):** „bei Ertragsanteilen von 41 095 890 288 Cent liegt die Umlage 2026 im Rahmen, bei einem Cent mehr nicht mehr **(und bei einem weiteren wieder)**.“
   * **Tatsächliche Aussage im Lean-Code (Z. 240–242):** Geprüft werden `41095890288` (`some true`), `41095890289` (`some false`) und `41095890301` (`some true`). Der dritte Wert liegt nicht einen Cent, sondern **zwölf Cent** über `41095890289`.
   * **Gegenbeispiel (Nachrechnung):** Für `ea = 41 095 890 290` (genau ein weiterer Cent nach `…289`) gilt:
     `73 · 41 095 890 290 = 2 999 999 991 170` (Abstand zu `3 · 10¹²`: `8 830`),
     `(41 095 890 290 · 693) mod 10 000 = 970 < 8 830`.
     Damit ist `imFagRahmen .oberoesterreich 2026 41095890290 = some false` (ebenso für alle Beträge bis einschließlich `41 095 890 300`). Erst bei `41 095 890 301` (`r = 8 593 ≥ 8 027`) ist der Rahmen wieder eingehalten.
   * **Korrekturvorschlag:** „(und zwölf Cent darüber, bei 41 095 890 301 Cent, wieder)“.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

2. **`AustrianLawLean/Fragen/Landesumlagen.lean`, `frage_ooe_festbetrag` (Z. 22–30) sowie `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`, `ooe_ab_2044_im_rahmen` (Z. 197–198)**
   * **Behauptung:** In `frage_ooe_festbetrag` (Z. 25): „Ab dem Jahr 2044 entfällt der Festbetrag, dann ist er für jeden Betrag eingehalten.“ Ähnlich im Docstring von `ooe_ab_2044_im_rahmen` (Z. 197).
   * **Problem:**
     1. Nach `sources/NOR40258535.txt` gilt § 7 FAG 2024 vom `01.01.2024` bis `31.12.2028`. Während `frage_tirol_rahmen` (Z. 16) ausdrücklich darauf hinweist, dass die Befristung des FAG 2024 ab 2029 nicht modelliert ist, fehlt dieser Vorbehalt in `frage_ooe_festbetrag` und `ooe_ab_2044_im_rahmen` — obwohl dort ausdrücklich eine Aussage über das Jahr **2044** (15 Jahre nach Auslaufen des FAG 2024) getroffen wird.
     2. In `frage_ooe_festbetrag` beweist der Lean-Satz für 2044 nur den Einzelbetrag `40 000 000 000` Cent (400 Mio. €), nicht „für jeden Betrag“, und verweist im Docstring auch nicht auf den allgemeinen Satz `ooe_ab_2044_im_rahmen`.
   * **Korrekturvorschlag:** Vorbehalt zur Befristung des FAG 2024 ab 2029 ergänzen und in `frage_ooe_festbetrag` auf `ooe_ab_2044_im_rahmen` verweisen (oder `∀ ea, imFagRahmen .oberoesterreich 2044 ea = some true` direkt aufnehmen).

### Klasse 4 — Kleinere Unschärfen

3. **`AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean`, `abgabe_ueber_rahmen_beispiel` (Z. 113–117)**
   * **Behauptung (Z. 113–114):** „Bei 100 Cent verschluckt die Abrundung die Überschreitung (6 Cent, genau 6 v.H.); **das Vielfache von 1000 Cent ist also nötig**.“
   * **Tatsächliche Lage:** Eine Zusatzbedingung an die Nettoerlöse ist wegen der Abrundung nötig, ein Vielfaches von `1000` Cent ist aber nur hinreichend, nicht notwendig.
   * **Gegenbeispiel:** Bei `s = 61` und `n = 984` Cent gilt `abgabe 61 984 = 60 024 / 1000 = 60` und `100 · 60 = 6 000 > 5 904 = 6 · 984`; ebenso bei `n = 1001` (`100 · 61 = 6 100 > 6 006 = 6 · 1001`).

4. **`AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`, Beispiel zu `landesumlage_ohne_festbetrag` (Z. 367–370)**
   * **Behauptung (Z. 368):** „(9 456 790 Cent, **genau 9 456 790,04 Cent**)“.
   * **Nachrechnung:** `123 456 789 · 766 / 10 000 = 94 567 900 374 / 10 000 = 9 456 790,0374` Cent. `9 456 790,04` ist gerundet, nicht „genau“.

5. **`site/module.md`, Eintrag zu `LandesAbg/UmlagenAllaussagen.lean` (Z. 1096)**
   * **Behauptung:** `(Ergänzung zu LandesAbg/Umlagen.lean; keine Rechtsprechung)`.
   * **Abweichung:** Laut Modulkopf von `UmlagenAllaussagen.lean` (Z. 46–47) gibt es „Keine eigene“ Rechtsprechung, aber Rechtsprechung zur Landesumlage (`VfGH A31/04`, `A6/83`) im Hauptmodul `Umlagen.lean`. Konsistent mit den übrigen Ergänzungsmodulen in `site/module.md` wäre „Rechtsprechung dort“ bzw. „keine eigene Rechtsprechung; Rechtsprechung dort“.

6. **`AustrianLawLean/Fragen/Landesumlagen.lean`, `frage_bezirksumlage` (Z. 32–39)**
   * **Unschärfe:** Die Antwort sagt „26 v. H. wären 10,4 Mio. Euro und gehen nur mit Verordnung nach § 3 Abs 4“, ohne den im Modell nicht abgebildeten Vorbehalt zu nennen, dass eine solche Verordnung nach dem Wortlaut nur bei nicht mehr gedecktem „unbedingt notwendigem Bedarf“ zulässig ist (in `hebesatz_mit_verordnung` steht dieser Hinweis). Zudem fehlt ein Verweis auf `bezirksumlage_ohne_verordnung_hoechstens_viertel` (der Lean-Satz prüft nur `h = 25` und `h = 26`).

7. **`AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`, Modulkopf (Z. 24, 35, 39–40) sowie `bezirksumlage_mono_grundlage` (Z. 247), `bezirksumlage_mono_hebesatz` (Z. 252), `anteil_mono` (Z. 277)**
   * **Unschärfe:** Die Prosa formuliert „wächst mit …“, die Sätze beweisen schwache Monotonie (`≤`, Treppenfunktion wegen Abrundung; bei `anteil_mono` mit `s = 0` ist der Wert konstant `0`). Bei `landesumlage_mono` (Z. 140) und `kaernten_satz_nicht_fallend` (Z. 26–27) ist bereits präziser „nicht fallend“ verwendet.

8. **`AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean`, `abgabe_null_gdw` (Z. 74–75) und `durchleitung_getrennt_gemeinsam` (Z. 148–151)**
   * **Unschärfe:** Beide Aussagen hängen unmittelbar von Annahme 2 (Abrundung auf ganze Cent) ab. Im Modulkopf und Befund ist dies ausgewiesen, in den beiden Einzel-Docstrings fehlt der Hinweis (anders als bei `abgabe_scharf`, Z. 63).

---

## Zusammenfassung der Prüfpunkte

1. **Sätze, Grenzen, Richtungen und Handrechnungen:** Alle übrigen Sätze und Rechenbeispiele wurden beidseitig an den Grenzen nachgerechnet und bestätigt (`abgabe_scharf`: 33·1001 = 33 033; `abgabe_null_gdw`: 60·16 = 960 → 0, 60·17 = 1020 → 1; `pauschale_gdw_hoechstabgabe`: 1/17 ≈ 5,88 v.H., 1/16 = 6,25 v.H.; `durchleitung_getrennt_gemeinsam`: 50·10/1000 = 0 vs. 50·20/1000 = 1; `erfasst_beteiligung_scharf`: 500 vs. 501 Promille; Oö.-Schwelle: `3·10¹² / 73 = 41 095 890 410,96` → `41 095 890 411` Cent, Unterschreitungsgrenze `41 095 890 273` Cent; Bezirksumlage 25 v.H. vs. 26 v.H.; Aufteilung `[1,1,1]` auf `100 001` Cent → Rest 2 = 3 − 1; `[1,2,4]` auf `10` Cent → Summe 8, Rest 2). Ausnahme: Fund 1 (`ooe_rundung_nicht_monoton`) und Fund 4 (`9 456 790,0374` Cent).
2. **Definitionssätze & erfüllbare Hypothesen:** `imRahmen_gdw`, `erfasst_gdw`, `faelligkeit_folgejahr`, `hebesatz_ohne_verordnung_gdw` und `hebesatz_mit_verordnung` sind im Docstring als Definitionssätze ausgewiesen. Alle Hypothesen sind erfüllbar (bei `kaernten_satz_nicht_fallend` ist `_h2025` ungenutzt, aber inhaltlich stimmig und erfüllbar).
3. **Lesarten:** Abrundung, Obergrenze für Pauschale bzw. Festbetrag, Durchleitung mit gleichem Hundertsatz, Aufteilung im Verhältnis der Finanzkraft und Beteiligung in ganzen Promille sind in den Modulköpfen, Befunden und weitgehend auch in den Docstrings und Fragen ausgewiesen (kleinere Lücken: Funde 2, 6, 8).
4. **Zitate gegen `sources/`:** § 7 FAG 2024 (`NOR40258535.txt`) bestätigt „7,66 %“, „nicht übersteigen“ und die Geltung bis `31.12.2028` wörtlich. Landesgesetze lagen in `sources/` nicht bei.
5. **Fragen und `site/`:** Antworten sachlich richtig und mit den Fachbegriffen des Gesetzes formuliert; Vorbehalte und Verweise mit den genannten Lücken in `frage_ooe_festbetrag` (Fund 2) und `frage_bezirksumlage` (Fund 6). `site/build.py` und `AustrianLawLean.lean` sind konsistent; `site/module.md` enthält Fund 5.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 6

## Erledigung

Jeder Fund wurde nachgerechnet; alle treffen zu.

| Nr | Was getan wurde |
|----|-----------------|
| 1 | Nachgerechnet: von 41 095 890 289 bis 41 095 890 300 Cent ist der Rahmen überschritten, erst ab …301 wieder eingehalten. Docstring von `ooe_rundung_nicht_monoton` berichtigt („erst zwölf Cent darüber … wieder“). Der Satz selbst (drei Werte) war richtig. |
| 2 | Docstring von `ooe_ab_2044_im_rahmen` und Antwort von `frage_ooe_festbetrag` nennen die Befristung des § 7 FAG 2024 (bis 31. 12. 2028, nicht modelliert); die Antwort verweist auf `ooe_ab_2044_im_rahmen` für jeden Betrag. |
| 3 | Beispiel `abgabe_ueber_rahmen_beispiel`: „eine Bedingung an die Nettoerlöse ist nötig, ein Vielfaches von 1000 Cent reicht, nötig ist es nicht“; die Gegenbeispiele 984 und 1001 Cent sind in den Satz aufgenommen. |
| 4 | „genau 9 456 790,0374 Cent“. |
| 5 | `site/module.md`: „keine eigene Rechtsprechung, Rechtsprechung dort“. |
| 6 | Antwort von `frage_bezirksumlage` nennt die Voraussetzung des § 3 Abs 4 („unbedingt notwendige Bedarf“, nicht modelliert) und verweist auf `bezirksumlage_ohne_verordnung_hoechstens_viertel`. |
| 7 | Kopf und Docstrings von `bezirksumlage_mono_grundlage`, `bezirksumlage_mono_hebesatz`, `anteil_mono` und `landesumlage_mono` sagen „nicht fallend“ (nicht streng wegen der Abrundung). |
| 8 | Docstrings von `abgabe_null_gdw` und `durchleitung_getrennt_gemeinsam` nennen Annahme 2 (abgerundet). |

Zur Prüfgrenze: Die Zitate der Landesgesetze sind mit `tools/zitate.py` gegen den RIS-Text geprüft (einziger Bericht: ein Zitat aus § 3 Abs 2 K-GGBG über einen Zeilenumbruch, Wortlaut im RIS-Text vorhanden).
