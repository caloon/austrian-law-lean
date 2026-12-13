Gemini nicht verfügbar; Review durch ein Claude-Subagent

# Review: Allaussagen K-GGBG und Landesumlagen (semantische Prüfung)

Geprüft: `AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean`, `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`,
`AustrianLawLean/Fragen/Gemeindegrundabgabe.lean`, `AustrianLawLean/Fragen/Landesumlagen.lean`, die Einträge in `site/befunde.md`, `site/module.md`, `site/build.py`
gegen die Definitionen in `AustrianLawLean/GemeindeAbg/Gemeindegrundbenuetzung.lean` und `AustrianLawLean/LandesAbg/Umlagen.lean`.
Nur Lesen; Lean-Build und RIS wurden nicht ausgeführt (kein Netz, kein lake). Die Beweise wurden nicht kompiliert, nur ihre Aussagen gelesen.

## Funde

| Nr | Klasse | Datei / Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 4 | `site/befunde.md` (Eintrag zur Oö. Landesumlage) | „jedes gelesenen Landes“ liest sich, als gelte `umlage_ohne_festbetrag_im_rahmen` auch für Oberösterreich ohne Festbetrag; der Satz schließt Oberösterreich aus (`l ≠ .oberoesterreich`). „springt das Ergebnis mit jedem Cent hin und her“ übertreibt: `ooe_rundung_nicht_monoton` zeigt nur wahr, falsch, wahr an drei Stellen (…288, …289, …301). Die Befristung des FAG 2024 (ab 2029 nicht modelliert) fehlt im Eintrag, steht aber im Modulkopf. | „jedes gelesene Land außer Oberösterreich“; „kann bei einem Cent mehr wieder überschritten sein“; Hinweis auf die nicht modellierte Befristung. |
| 2 | 4 | `GemeindegrundbenuetzungAllaussagen.imRahmen_gdw`, `erfasst_gdw`; `UmlagenAllaussagen.hebesatz_ohne_verordnung_gdw`, `hebesatz_mit_verordnung` | Diese Sätze entfalten im Wesentlichen nur die Definition (`imRahmen`, `erfasst`, `bezirksHebesatzZulaessig`). Im Modulkopf stehen sie unter „Was bewiesen ist“, im Docstring ist die Ausweisung als Entfaltung nicht vermerkt (anders als bei `faelligkeit_folgejahr`). `hebesatz_mit_verordnung` ist als Lesart gekennzeichnet, trägt aber keine Information. | Im Docstring „(Ausweisung der Definition)“ ergänzen oder im Kopf getrennt aufführen. Die substanziellen Sätze (`erfasst_beteiligung_scharf`, `bezirksumlage_ohne_verordnung_hoechstens_viertel`) bleiben davon unberührt. |
| 3 | 4 | `UmlagenAllaussagen` Modulkopf, Absatz „Oberösterreich, Festbetrag“ | „trägt die Rechnung ohne Rundung genau ab 3 Mio. Euro geteilt durch 0,73 Prozentpunkte“: Bewiesen ist nur die Richtung mit Rundung (`ooe_ab_schwelle_im_rahmen` hinreichend, `ooe_unter_schwelle_ueber_rahmen` bis 9 999 unter der Schwelle). Ein Satz „ohne Rundung genau dann“ fehlt. „weit darunter“ ist unscharf (der Satz gilt ab 73 · Betrag + 9999 < 3 · 10¹², also rund 137 Cent unter der Schwelle). | „genau“ streichen oder als Rechnung (nicht Satz) kennzeichnen; „weit darunter“ durch die Schranke ersetzen. |
| 4 | 4 | `UmlagenAllaussagen` Modulkopf, erster Punkt „Jeder gelesene Satz liegt für jedes Jahr im Rahmen“ | Der Vorbehalt (Befristung des FAG 2024 ab 2029, Höchstsatz 7,66 % danach Lesart) steht nur im Befund, nicht beim Punkt. | Vorbehalt in den Punkt aufnehmen. |
| 5 | 4 | `UmlagenAllaussagen.landesumlage_mono` | Docstring „Die Landesumlage wächst nicht mit weniger Ertragsanteilen“ ist missverständlich; der Satz sagt: bei mehr Ertragsanteilen ist die Umlage nie kleiner (schwach monoton). | Docstring umformulieren. |
| 6 | 4 | `site/build.py` (`FRAGEN_GRUPPE`) | `Gemeindegrundabgabe` wurde eingetragen, `Landesumlagen` nicht; die Fragenseite fällt in die Gruppe „Weitere“ (Standard 10**6). Vergleichbar: `Kammerumlagen` hat Gruppe 5. | `"Landesumlagen": 5` ergänzen. |

Keine Funde der Klassen 1 bis 3. Keine Definition ist geändert: Die Dateien sind neu, in den Dateien des Diffs unter `AustrianLawLean` wurde keine bestehende Zeile entfernt; beide neuen Module importieren nur die Ausgangsmodule und öffnen deren Namensraum.

## Prüfpunkte

* **Quantoren und Hypothesen:** Alle Aussagen tragen die behaupteten Quantoren (`∀ s n`, `∀ j ea`, `∀ fks`). Die Zusatzhypothesen sind erfüllbar und stehen im Docstring: `imRahmen (some s) = some true` (`abgabe_hoechstens_bei_rahmen`), `hs : 60 < s` und `0 < k` (`abgabe_ueber_rahmen`), `l ≠ .oberoesterreich` (`umlage_ohne_festbetrag_im_rahmen`), `h : ∀ n, landesumlageSatz l j ≠ .hundertstelProzent n` (`ohne_satz_keine_umlage`; Wien und Niederösterreich erfüllen sie), `0 < fks.sum` (`anteile_*`), `j ≤ 2043` bzw. `2044 ≤ j` (Oberösterreich). Keine leere Voraussetzung.
* **Ungleichungsrichtungen:** `abgabe_scharf` (Abgabe nie über dem genauen Betrag, weniger als einen Cent darunter) stimmt mit der Abrundung überein. `durchleitung_getrennt_gemeinsam` (getrennt höchstens gleich, höchstens einen Cent weniger) stimmt mit Docstring und Befund überein. `ktnSatz_anti` (größere Verminderung, kleinerer Satz) und `kaernten_satz_nicht_fallend` (schwach, Kopf sagt ausdrücklich „strenges Steigen zeigt nur das Beispiel“) stimmen. `anteile_rest_hoechstens` (g + 1 ≤ Summe + n) bedeutet „höchstens n − 1 Cent übrig“, wie im Kopf.
* **Grenzen inklusive/exklusive:** 60 Promille inklusive (`imRahmen_gdw`: `s ≤ 60`), „mehr als 50 vH“ exklusive (`erfasst_beteiligung_scharf`: `501 ≤ b`), 25 v. H. inklusive, 2043 inklusive, 2044 erstes Jahr ohne Festbetrag, FAG „nicht übersteigen“ inklusive (`b * 10000 ≤ ea * 766`).
* **Handrechnungen (alle bestätigt):**
  1. K-GGBG: 33 Promille bei 1001 Cent: 33033 / 1000 = 33 Cent. 1 Promille bei 999 Cent ergibt 0, bei 1000 Cent 1. 60 Promille: 16 Cent ergibt 960 / 1000 = 0, 17 Cent ergibt 1020 / 1000 = 1 (`abgabe_null_gdw`, beide Seiten der Grenze).
  2. Pauschale bei 17 Cent Nettoerlösen: 100 · 1 = 100 ≤ 102, im Rahmen (1/17 ≈ 5,88 v.H.); bei 16 Cent 100 > 96, nicht im Rahmen (6,25 v.H.). Gleichwertig zu „p ≤ Abgabe bei 60 Promille“: ⌊6 · 17 / 100⌋ = 1, ⌊6 · 16 / 100⌋ = 0.
  3. Durchleitung: 50 Promille, je 10 Cent: 500/1000 = 0 und 0, zusammen 1000/1000 = 1: Unterschied genau 1 Cent (Schranke erreicht). 10 000 000 und 5 000 000 Cent: 500 000 + 250 000 = 750 000 = Abgabe auf 15 000 000.
  4. Oberösterreich, Schwelle: 3 · 10¹² / 73 = 41 095 890 410,96 Cent, also kleinste ganze Zahl 41 095 890 411 (410 958 904,11 Euro). Rundung: bei 41 095 890 288 Cent ist 73 · Betrag = 2 999 999 991 024 und der Rest (693 · Betrag) mod 10 000 = 9 584 ≥ 8 976, also im Rahmen; bei …289: Rest 277 < 8 903, über dem Rahmen; bei …301: Rest 8 593 ≥ 8 027, wieder im Rahmen. Entspricht `ooe_rundung_nicht_monoton`. Bei …273 ist 73 · Betrag + 9 999 < 3 · 10¹² (`ooe_unter_schwelle_ueber_rahmen`, Angabe „bis 410 958 902,73 Euro“ stimmt).
  5. Aufteilung: 100 001 Cent auf drei gleiche Finanzkräfte: je 33 333, Summe 99 999, Rest 2 = 3 − 1. Umlage 10 Cent, Finanzkräfte 1, 2, 4 (Summe 7): 1 + 2 + 5 = 8, Rest 2, 11 ≤ 8 + 3.
  6. Bezirksumlage: Grundlage 40 Mio. Euro (4 · 10⁹ Cent): 25 v. H. = 10⁹ (genau ein Viertel), 26 v. H. = 1,04 · 10⁹. Kärnten: 700 · 60 / 100 = 420, 700 · 70 / 100 = 490, 560, 630.
* **Sätze, die nur eine Definition entfalten:** siehe Fund 2; die übrigen Sätze (Rundungsschranken, Monotonie, Schwelle, Summenschranke für beliebige Listen) sind echte Aussagen.
* **Prosa gegen Satz:** Die Befunde des Moduls `GemeindegrundbenuetzungAllaussagen` (Rundung kostet weniger als einen Cent; Rahmen für Satz und Pauschale derselbe Betrag unter der Lesart; Überschreitung nur bei passenden Nettoerlösen, mit Gegenbeispiel `abgabe_ueber_rahmen_beispiel`) und die Befunde des Moduls `UmlagenAllaussagen` stimmen mit den Sätzen überein; Annahmen sind jeweils genannt.
* **Lesarten gekennzeichnet:** Rundung (abgerundet), Pauschale unter der Höchstgrenze, Durchleitung mit gleichem Hundertsatz, Höchstsatz auch für den Festbetrag, Aufteilung im Verhältnis der Finanzkräfte, Hebesatz mit Verordnung ohne Grenze: durchwegs als Lesart oder Annahme ausgewiesen. Keine ungekennzeichnete Lesart gefunden.
* **Fragen (`Fragen/Gemeindegrundabgabe.lean`, `Fragen/Landesumlagen.lean`):** Die Antworten stimmen mit den Sätzen und mit den Definitionen überein: 6,1 v.H. (61 Promille) unzulässig, 61 Cent bei 1000 Cent; Pauschale 125 000 Euro bei 2 Mio. Euro über der Höchstgrenze 120 000 Euro, 120 000 Euro im Rahmen; 50 v.H. nicht erfasst, 51 v.H. erfasst; Tirol nie über 7,66 % (für alle Jahre und Beträge, im Modell); Oberösterreich bei 400 Mio. Euro Ertragsanteilen über dem Rahmen, bei 2 Mrd. Euro im Rahmen, ab 2044 immer im Rahmen; Bezirksumlage 25 v. H. = 10 Mio. Euro, 26 v. H. = 10,4 Mio. Euro nur mit Verordnung. Fachbegriffe entsprechen dem Gesetz („Hundertsatz“, „mehr als 50 vH“, „Pauschalvereinbarungen“). Die Frage zur Pauschale nennt Wortlaut offen, Modell Nein.
* **Offene Voraussetzung:** Die Angabe in `UmlagenAllaussagen`, die Oö. Normen seien am 13. Dezember 2026 gegen das RIS nachgelesen worden, konnte hier nicht überprüft werden (kein Netz). Die Zitate stimmen mit den Zitaten im Kopf von `LandesAbg/Umlagen.lean` überein.
* **Beweise:** Nicht kompiliert. Aufbauend auf `omega`, `Nat.div_mul_le_self` und `decide` sind die Beweisansätze plausibel; Beweisfehler wären im Build sichtbar (`lake build --wfail`).

## Erledigung

| Nr | Was getan wurde |
|----|-----------------|
| 1 | Befund zur Landesumlage in `site/befunde.md`: „außer Oberösterreich“, Rundung statt „hin und her“, Vorbehalt zur Befristung des FAG 2024. Bei der Schlussprüfung sind beide Einträge aus `site/befunde.md` wieder entfernt worden: die Seite „Befunde“ steht in `verify/seitengroesse.json` und darf nicht wachsen (`verify/check_seitengroesse.sh`); die Befunde stehen im Kopf der beiden Module. |
| 2 | Docstrings von `imRahmen_gdw`, `erfasst_gdw`, `hebesatz_ohne_verordnung_gdw`, `hebesatz_mit_verordnung` als Definitionssätze ausgewiesen. |
| 3 | Kopf von `UmlagenAllaussagen`: Schwelle genau benannt, Unterschreitung mit der bewiesenen Schranke (41 095 890 273 Cent) statt „weit darunter“. |
| 4 | Kopf: Vorbehalt zur Befristung des FAG 2024 beim ersten Punkt. |
| 5 | Docstring von `landesumlage_mono`: „in den Ertragsanteilen nicht fallend“. |
| 6 | `"Landesumlagen"` in `FRAGEN_GRUPPE` (`site/build.py`) eingetragen. |

Zitate beider Module mit `tools/zitate.py` gegen das RIS geprüft (ein Fehlalarm: ein Zitat über einen Zeilenumbruch in § 3 Abs 2 K-GGBG, Wortlaut im Text vorhanden).
