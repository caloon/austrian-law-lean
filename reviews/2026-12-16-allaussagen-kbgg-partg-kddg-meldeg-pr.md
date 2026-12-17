Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten.

# Review: Allaussagen KBGG, PartG, KDDG, MeldeG (Diff gegen `main`, nur `AustrianLawLean/`)

Geprüft: `KBGG/KinderbetreuungsgeldAllaussagen.lean`, `Fragen/KinderbetreuungsgeldAllaussagen.lean`, `PartG/SpendenAllaussagen.lean`,
`Fragen/ParteienSpendenGrenzen.lean`, `KDDG/StrafenAllaussagen.lean` (neue Sätze), `MeldeG/Meldepflicht.lean` (neue Sätze).
Kein Lean-Build, kein Netz. Alle Rechenwerte (KBGG 17,64 / 446 Cent / 456 / 1063 / 749 / 5143 / 10015 / 4114, PartG 120 bis 123 Tage,
KDDG `n / 2`) von Hand nachgerechnet und stimmen mit den Sätzen überein; Richtungen der Ungleichungen stimmen mit den Zitaten der
Basismodule überein (Abs 5 „nur in der Höhe von insgesamt“ und Abs 1a „höchstens“ = `≤`; Z 6 bis 9 „übersteigt/mehr als“ = `<`;
§ 5b 40 % / 60 %; § 24a Abs 2 höchstens 80,12 Euro). Kein Fund der Klasse 1.

## Klasse 1 (falsche Aussage)

Keine.

## Klasse 2 (Prosa oder Antwort sagt mehr, als der Satz oder das Gesetz trägt; Annahme fehlt)

1. **`KBGG/KinderbetreuungsgeldAllaussagen.lean`, Z. 42 ff. (Befund) und Z. 205 ff. (`bonus_gdw_hoechstens_60`): „Äquivalenz zum Gesetzestext“ ist eine Lesart.**
   Befund und Docstring sagen, Modellformel (jeder mindestens 40 %) und Gesetzestext („der eine Elternteil mindestens 40 % und der andere Elternteil
   maximal 60 %“) sagten „für alle Tage dasselbe“. Bewiesen ist die Gleichwertigkeit mit der **symmetrischen** Fassung `100 * a ≤ 60 * (a + b) ∧ 100 * b ≤ 60 * (a + b)`
   („keiner über 60 %“). Der Wortlaut „der eine … der andere“ ist nicht so formalisiert: Wörtlich als „es gibt eine Zuordnung“ gelesen, wäre er für beliebige
   Tage fast immer erfüllt (der größere Teil hat stets mindestens 40 %, der kleinere höchstens 60 %), die 40-%-Grenze also wirkungslos; sinnvoll ist nur die symmetrische Lesart.
   Die Wahl dieser Lesart muss als **Lesart** gekennzeichnet sein, nicht als bewiesene Äquivalenz zum Wortlaut. Vorschlag: „Die Modellformel ist für alle Tage gleichwertig mit
   der symmetrischen Lesart des Satzes 2 (keiner über 60 %); der Wortlaut „der eine … der andere“ ist dafür auszulegen“; Überschrift „Der Partnerschaftsbonus ist genau“ entsprechend mit „(Lesart)“.

2. **`Fragen/ParteienSpendenGrenzen.lean`, Z. 14 bis 21 (`frage_spender_an_der_grenze`): Beträge unter der Grenze von § 2 Z 5b lit h, Annahme nicht genannt.**
   Die Frage fragt nach einer Spende von 100 Euro bzw. 100,01 Euro. Nach dem Kopf von `PartG/Spenden.lean` sind „Einzelzuwendungen … im Wert von bis zu € 150,-“ **keine Spende**
   (`keineSpendeBagatell`); `pruefe` prüft lit h nicht. Die Antwort „mit einem Cent mehr … rückzuerstatten“ trifft für eine Zuwendung von 100,01 Euro nach dem eigenen Wortlaut des Kopfes
   nicht zu (sie ist nach lit h keine Spende; wie sie in die Jahressumme einzurechnen wäre, sagt das Modell nicht). Dasselbe Muster in `grenzen_2026_beidseitig` (`SpendenAllaussagen.lean`, Betrag 1000 Cent = 10 Euro; dort ist es nur ein Beispiel der Rechenfunktion, kein Satz über das Gesetz).
   Vorschlag: Beträge über 150 Euro wählen (etwa 200 Euro bei Jahressumme 9 900 Euro bzw. 9 900,01 Euro, Vorsumme 9 700 Euro) oder in der Antwort ausdrücklich annehmen, dass die Zuwendung als Spende zählt (lit h hier nicht geprüft).

## Klasse 3 (Lesart oder Annahme nicht deutlich genug, Prosa breiter als das Theorem)

3. **`PartG/SpendenAllaussagen.lean`, Z. 24 (Befund Bagatellgrenze):** „… ist die Zuwendung eine Spende (nicht mehr lit h)“. Bewiesen ist nur `keineSpendeBagatell n = false`, also dass die Ausnahme der lit h nicht greift
   (der Docstring von `bagatell_luecke_alle` sagt das richtig: „keine Ausnahme nach lit h“). Ob es eine Spende ist, hängt auch von § 2 Z 5 (ohne Gegenleistung) und Z 5b lit a bis g, i bis l ab. Formulierung im Befund angleichen.
   Außerdem hängt der dritte Teil (Z 8 bei 150 bis 180 Euro) davon ab, dass die Z-8-Schwelle des Modells die valorisierte (180 Euro) ist, während das Zitat im Kopf von `Spenden` „mehr als € 150,-“ lautet; der Befund nennt nur „(Schwelle 2026)“. Die Annahme „Schwelle nach Verlautbarung, § 14 Abs 2“ ausdrücklich nennen.

4. **`KBGG/KinderbetreuungsgeldAllaussagen.lean`, Z. 98 bis 111 (`bezug_grenzen`):** Das Beispiel `bezugGueltig 365 ⟨1, 1, 1, 61⟩ = true` (zwei Tage insgesamt, kürzester Block 61) zeigt, dass das Modell
   Blocklänge und Tage nicht verknüpft und die unübertragbaren 91 Tage je Elternteil (§ 3 Abs 2 Satz 2) nicht prüft. Das ist eine Eigenschaft des Basismodells, aber die Überschrift „an beiden Seiten jeder Grenze“ und der Kopf („Zahlen des Gesetzes an beiden Seiten ihrer Grenze“) lassen das nicht erkennen,
   und „Nicht modelliert“ im Kopf nennt es nicht. Ergänzen: „unübertragbarer Anteil von 91 Tagen und Übereinstimmung von Blöcken und Tagen sind nicht modelliert“.

5. **`Fragen/ParteienSpendenGrenzen.lean`, Z. 14 bis 21:** „Das gilt nach `abwicklung_keine_gdw` für jede Summe“ trägt nur „nicht `.keine`“; die Rechtsfolge `rueckerstattenSonstRechnungshof` zeigt nur das Beispiel (und nur ohne Verbotsgrund). Im Text „für jede Summe“ auf die Grenze („zulässig genau dann, wenn Summe ≤ Grenze“) beziehen.

## Klasse 4 (Prosa, Kleinigkeiten)

6. **`KDDG/StrafenAllaussagen.lean`, Z. 54 und Z. 291:** „bei Aufrundung kehrte sich die Richtung um“ ist nicht bewiesen (stimmt: `⌈s/2⌉` summiert ist nie größer als die Summe der Aufrundungen), steht aber als Tatsache. Als Hinweis („nicht bewiesen“) kennzeichnen oder streichen.
   Der Befund „bei `n` Strafen höchstens `n / 2` Cent“ setzt voraus, dass die Liste die Strafen **eines** Jahres enthält (Abs 6 „jährlich“); der Satz selbst spricht von einer beliebigen Liste. Im Befund „einer Jahresliste“ nennen.

7. **`MeldeG/Meldepflicht.lean`, Z. 607 bis 609 (Beispiel):** Der Docstring nennt nur die Fälle mit Kennung 2; die zwei Gleichstand-Fälle (Kennungen 1 und 2 mit gleichem Naheverhältnis, beide Reihenfolgen) sind im Docstring nicht erwähnt. Ergänzen.
   Der Satz `hauptwohnsitz_perm` sagt „Das Gesetz kennt keine Reihenfolge der Wohnsitze“: Das ist eine Feststellung über den Wortlaut ohne Fundstelle; als „im Wortlaut des § 1 Abs 7 kommt keine Reihenfolge vor“ formulieren.

8. **`Fragen/ParteienSpendenGrenzen.lean`, `frage_barspende_schwelle`:** Die Antwort nennt nicht die Annahmen, dass kein anderer Verbotsgrund zutrifft und die Spendergrenze (Abs 5) davon getrennt zu prüfen ist; „Wer darf?“ wird allein für Z 7 beantwortet. Ein Halbsatz „(nur Z 7 geprüft)“ genügt.

9. **`KBGG/KinderbetreuungsgeldAllaussagen.lean`, Befund Ruhen (Z. 58 ff.):** sauber als „Anwendung“ gekennzeichnet; der Satz „Das Ruhen trifft nur die Tage mit Wochengeld; danach gebührt der Tagesbetrag voll“ ist eine Aussage über das Gesetz ohne Satz, aber mit dem Zusatz „(die Tage selbst sind nicht modelliert)“ ausreichend gedeckt. Kein Handlungsbedarf, nur zur Kenntnis.

## Gegenprüfung ohne Fund

- KBGG: `konto_rundungsverlust` (`gesamt % d < d`, auch für `d > gesamt`), `konto_tagesbetrag_365_gdw`, `konto_max_*` (Werte 454/456/1063/1064 nachgerechnet, 749 bei 600), `bonus_bei_124_gdw` (186 = 60 % von 310), `bonus_bis_310_nur_124`, `eae_*_gdw` (51,43 und 100,15 Euro nachgerechnet, Lesart „abgerundet“ benannt), `ruhen_eae_gdw` (`≤ 4114` und `eae w ≤ w ↔ 4114 ≤ w`). Fragen 1 und 3: Ja/Nein/Offen am Anfang, Annahmen (Antrag und übrige Voraussetzungen; Rundung) genannt, Satz deckt Zahlen.
- PartG: `mem_verbotsgruende` (`<` = „übersteigt/mehr als“), `abwicklung_keine_gdw` und Monotonie (nur `≠ .keine` behauptet, so benannt), `spenderGrenze_zwischen`, `gesamtgrenze_*` (`gesamtgrenze_beide_zuschlaege` als Modellgrenze und reine Umformulierung ausgewiesen), `rueckerstattung_laenge` (31. 10. 2026 gibt 120, 1. 5. 2026 gibt 123 Tage, beide Enden belegt). Hypothesen von `bagatell_luecke_alle` (`15000 < n ≤ 18000`) erfüllbar.
- KDDG: `rtr_liste_gegen_einzeln` (`l.sum = 2 * S + Anzahl ungerader`, `≤ length`), `rtr_liste_scharf` (`n` Strafen zu 1 Cent gibt `n / 2`), Beispiel 5 Strafen gibt 2, `[3, 5, 4]` gibt 5 gegen 6.
- MeldeG: `hauptwohnsitz_perm` und `ohne_mittelpunkt_ueberall_egal` sind keine Umformulierung einer Definition; Hypothese `∀ w ∈ extra, mittelpunkt = false` erfüllbar (Beispiel); Ergebnis enthält nur Kennungen, nicht Positionen, daher ist die Reihenfolge-Aussage zutreffend.


## Erledigung

| Klasse | Fund | Erledigung |
|---|---|---|
| 2 | `bonus_gdw_hoechstens_60` als Äquivalenz zum Gesetzestext | Kopf, Befund und Docstring: Äquivalenz zur symmetrischen **Lesart** „keiner über 60 %“; wörtliche Lesart genannt |
| 2 | `frage_spender_an_der_grenze` ohne Annahme zu lit h | Annahme in der Frage genannt (`pruefe` prüft lit h nicht); „für jede Summe“ auf „keine Abwicklung genau bei Summen höchstens an der Grenze“ eingeengt |
| 3 | `bagatell_luecke_alle`: „ist eine Spende“ | Befund: „fällt nicht mehr unter lit h“, Schwelle 180 Euro als Annahme |
| 3 | `bezug_grenzen`: 91 unübertragbare Tage nicht modelliert | im Kopf genannt |
| 4 | `frage_barspende_schwelle` ohne Annahmen | Annahmen genannt |
| 4 | KDDG „bei Aufrundung kehrte sich die Richtung um“ | im Kopf und im Docstring von `rtr_liste_gegen_einzeln` als „nicht bewiesen“ gekennzeichnet (Schlussprüfung) |
| 4 | MeldeG: Fundstelle zur Reihenfolge, Gleichstand im Beispiel | Docstring von `hauptwohnsitz_perm`: „Im Wortlaut des § 1 Abs 7 kommt keine Reihenfolge der Wohnsitze vor“; Docstring des Beispiels nennt die Gleichstand-Fälle (Schlussprüfung) |

### Schlussprüfung (eigene Funde)

| Klasse | Fund | Erledigung |
|---|---|---|
| 2 | `PartG/SpendenAllaussagen.lean`, Befund zu `bagatell_luecke_alle`: Beträge über 150 bis 180 Euro lägen „über der Meldeschwelle 2026“; der Satz beweist das Gegenteil (`n ≤ betraege2026.meldeschwelle`, also keine Meldepflicht nach § 6 Abs 2, `PartG.Meldung.meldepflichtig`) | Befund berichtigt: „liegt nicht über der Meldeschwelle 2026 (also keine Meldepflicht nach § 6 Abs 2)“ |
| 4 | Eigene Wörter in „…“ (Hausstil: „…“ nur für Normtext): ‚keiner über 60 %‘ (KBGG-Kopf, `bonus_gdw_hoechstens_60`, `site/befunde.md`), ‚zulässig‘, ‚keine‘ (PartG), ‚Spenden‘, ‚keine Abwicklung‘ (Fragen PartG) | auf ‚…‘ umgestellt |
| 2 | `Fragen/ParteienSpendenGrenzen.lean`, `frage_spender_an_der_grenze`: Einzelbetrag 100 Euro liegt unter den 150 Euro der lit h, die Annahme rettete die Antwort nur halb | Beispiel auf 200 Euro (Vorsumme 9 700 Euro) und 200,01 Euro umgestellt; Annahme „Spenden im Sinn des § 2 Z 5 und 5b“ genannt |
| 3 | `KBGG/KinderbetreuungsgeldAllaussagen.lean`, Konto bei 851 Tagen: Die Informationsseite des Bundeskanzleramts zum Kinderbetreuungsgeld-Konto (abgerufen am 17. 12. 2026) nennt ‚17,65 Euro täglich‘, das Modell (abgerundet) 17,64 Euro | Kopf und Frage nennen die veröffentlichte Zahl; neuer Satz `konto_851_rundung_vergleich` (17,64 Euro: 4,46 Euro unter dem Gesamtbetrag; 17,65 Euro: 4,05 Euro darüber); der Verweis auf ein nicht vorhandenes `konto_rundungsverlust_beispiele` im Kopf ist ersetzt |

## Review und Erledigung (17. 12. 2026)

Zweiter Durchgang am Stand `9e700da8` (origin/main eingemergt). Keine Definition geändert, keine Klasse 1; ein Befund der Klasse 3 mit zwei Teilen, drei der Klasse 4. Nur Texte und ein Beispiel.

| Klasse | Fund | Erledigung |
|---|---|---|
| 3 | `frage_rueckerstattung_frist` (§ 6 Abs 7 PartG): „bis zum 28. Februar 2027“ legte still fest, dass das Fristende nicht rückt; der 28. 2. 2027 ist ein Sonntag | Antwort „Offen“ mit beiden Enden (Sonntag, 28. 2. 2027, ohne Verschiebung; Montag, 1. 3. 2027, bei Verschiebung nach § 903 Satz 3 ABGB oder Art 5 EuFrÜb); Beispiel im Satz: Wochentag (`wtNr = 6`) und `Ende.aus` mit `Regel.zivilrecht.ende` ergibt `.offen` 28. 2. und 1. 3. 2027 (Import `Grundlagen.Fristende`) |
| 3 | `spenderGrenze_erstesAntreten`: Lesart „Satz 3 vor Satz 4“ ohne Beispiel | neues Beispiel `spenderGrenze_satz3_vor_satz4_beispiel` (2026: 49 500 Euro mit Satz 3 gegen 19 800 Euro mit Satz 4 allein), im Kopf verwiesen |
| 4 | `abwicklung_keine_gdw` und `site/befunde.md`: „zulässig“, „genau über der Schwelle“ ohne Bedingungen | Docstring, Kopf und Befund: „im Modell ist nach Abs 7 nichts zu tun genau dann, wenn kein Verbotsgrund des Abs 6 zutrifft und die Summen höchstens an der Grenze liegen“, „ob die Spende zulässig ist, ist nicht bewiesen“ (Abs 8 bis 10 usw. nicht modelliert); Ausnahme der Z 6 mit dem RIS-Wortlaut („ausgenommen von dieser Beschränkung sind EU-Bürger mit Wohnsitz in Österreich“, `NOR40269640`); Befund ergänzt „Verbot gilt, wenn Merkmal und Betrag über der Schwelle“ |
| 4 | Partnerschaftsbonus: „genau“ ohne Lesart im Befund und in der Überschrift | Überschrift und `site/befunde.md`: Lesart ‚keiner über 60 %‘, § 5b Satz 2 „nur dann, wenn“, Modellformel, Antrag und übrige Voraussetzungen nicht geprüft |
| 4 | `konto_tagesbetrag_bereich`: Lesart „abgerundet“ nicht im Docstring; „höchstens einen Cent je Tag“ gegen „weniger als d Cent insgesamt“ | Docstring nennt die Lesart (mit Rundung auf 17,65 Euro läge die Untergrenze bei 1765 Cent, `konto_851_rundung_vergleich`); Kopf und Befund: „insgesamt weniger als einen Cent je Tag der Dauer“ |

**Nebenbefund auf main, nicht diesem PR anzulasten:** `PartG/Spenden.lean` `rueckerstattungBis := plusMonate 4` und das Beispiel `rueckerstattung_beispiel` (28. 2. 2027) legen „ohne Verschiebung“ fest, ohne Eingabe mit `.offen`; eigenes Issue.

Keine Rechtsauskunft. Siehe README.
