## Review EO Paket 2

Danke! Gate: alle Spalten grün. Das unabhängige Review hat 17 Befunde; bitte als Fix-Commit:

1. **Klasse 1, § 32 Abs 3 Satz 2** – `Mitwirkung27a.lean:461` `vollzugInAbwesenheit32`: „Gläubiger kommt nicht zum Termin“ fehlt als Eingabe; ist er erschienen, darf nicht `besteht` herauskommen.
2. **Klasse 1, § 32 Abs 1** – `Mitwirkung27a.lean:427-431` `anwesenheit32`: die bloße Befugnis zur Entfernung nimmt das Anwesenheitsrecht nicht; erst die tatsächliche Entfernung.
3. **Klasse 2, § 25b Abs 2a Satz 2** – `Vollzugsort25b.lean:188` `anfrageVorVersuch25b`: `none` nur für unmögliche Eingaben; „nicht geregelt“ ist `some .nichtGeregelt`.
4. **Klasse 3**:
   - `grund26a` (`Vollzugsort25b.lean:395`): `jetztVersperrt` nur in Z 3 – für Z 1, 2, 4 klären oder Parameter trennen.
   - `fortfuehrung34_und_155ZPO` (`Verbindung33.lean:329`): ohne Parameter für die anwaltliche Vertretung trägt die behauptete Abweichung nicht – Parameter einführen oder Satz streichen.
   - 6:00-Abweichung zu § 9 AbgEO (`Mitwirkung27a.lean:648`): gleicher Wortlaut, `AbgEO/Vollzug.lean:117` hat 6:00 als Modellentscheidung – als Uneinheitlichkeit der Modelle (Lesart, beide Sichten) führen, nicht als Rechtsabweichung.
   - `antragsgericht34` (`Verbindung33.lean:222`): Prosa „nur bei Dringlichkeit“ gegen Code – angleichen (notwendige Bedingung, wenn „nur“ im Text).
   - `anordnung23` (`Verbindung23.lean:153`): Lesart als Eingabe statt fest verdrahtet.
   - `mehrerloes22` (`Exekutionspaket19.lean:338`): Rechenregel ohne Normtext – belegen oder streichen.
   - Tautologien/Entfaltungen streichen: `quittungen25a_unberuehrt`, `beginn16_wie_6a`, `paket19_pfaendbar_wie_291a`.
   - Umkehrschlüsse → `nichtGeregelt`: `aufforderung25a` (`Vollstreckungsorgan24.lean:196`), `verbinden33` bei verschiedenen Verpflichteten (`Verbindung33.lean:147`), `vonAmtsWegen18` (`Vollzug16.lean:244`).
   - `sachverstaendiger27a` (`Mitwirkung27a.lean:259`): „nachgeholt vor der Aufforderung“ → `none`.
   - Konsistenz: `Sicht27a`/`beide27a` durch `Zustaendigkeit5b.Sicht5b`/`beide5b` ersetzen; den offenen Fristrahmen nur einmal bauen (mit `rahmen7`) und Brücke; Module von Teil B mit `Vollstreckungsorgan24` verbinden (mindestens ein Brückensatz zur Zuständigkeit, eine Organ-Aufzählung).
5. **Klasse 4**: Docstring `begonnen16` (`Vollzug16.lean:172`) an den Code angleichen; `@nicht-modelliert` § 30 Abs 1 Satz 2: „ohne Rechtsfolge“ als Annahme formulieren.

Nach dem Fix-Commit hole ich den Stand, prüfe die Stellen, lasse das Gate laufen und merge.

<details><summary>Vollständiger Review-Bericht</summary>

# Review EO Paket 2 (§§ 16 bis 34), PR #1187, Head 975aa252

Pfade relativ zu `/home/hsy/p/austrian-law-lean-p1187/AustrianLawLean/EO/`.

## Befunde

Klasse 1 (falsches Recht)

1. **§ 32 Abs 3 Satz 2** (`p32/abs3/satz2`), `Mitwirkung27a.lean:461` `vollzugInAbwesenheit32`: Die Voraussetzung „kommt der betreibende Gläubiger nicht zu diesem Termin“ fehlt als Eingabe; `besteht` bei jedem `antrag && verstaendigt`, auch wenn der Gläubiger erschienen ist (Satz im Kopf und `beteiligung32_abs3` lesen „nicht gekommen“ nur in der Prosa). Richtig: Parameter `nichtGekommen`, sonst `nichtGeregelt`.
2. **§ 32 Abs 1 Satz 1 und 2** (`p32/abs1/satz1`), `Mitwirkung27a.lean:427-431` `anwesenheit32`: Die bloße Befugnis zur Entfernung (`entfernung32 = besteht`) macht das Anwesenheitsrecht `ausgeschlossen`, auch für einen noch nicht entfernten Beteiligten (Test `beteiligung32_beispiele`: `anwesenheit32 true (entfernung32 .ja .nein) = .ausgeschlossen`). „können entfernt werden“ sagt nicht, dass das Recht entfällt. Richtig: Eingabe `entfernt : Bool` (erst dann `ausgeschlossen`), sonst `nichtGeregelt`/`offen`.

Klasse 2 (unehrlicher Ergebnistyp)

3. **§ 25b Abs 2a Satz 2** (`p25b/abs2a/satz2`), `Vollzugsort25b.lean:188-189` `anfrageVorVersuch25b` (Test Zeile 516ff): Der Docstring sagt „ohne Exekution auf bewegliche Sachen ‚nicht geregelt‘“, der Code gibt `none`; `none` ist für unmögliche Eingaben reserviert, der Typ `Option Wertung` kann „nicht geregelt“ nicht ausdrücken. Richtig: Ergebnis `Ausgang` (`.nichtGeregelt` ohne bewegliche Sachen, sonst `.besteht`/`.ausgeschlossen`/`.offen` aus `zuvor27a`) oder eine `Wertung`, die das Schweigen anders trägt.

Klasse 3 (schwacher Satz/Test, Konsistenz)

4. **§ 26a Abs 1 Satz 1** (`p26a/abs1/z1,z2,z4`), `Vollzugsort25b.lean:395-404` `grund26a`: `jetztVersperrt` wirkt nur in Z 3; für Z 1, 2 und 4 liefert die Funktion `besteht` auch bei unversperrter Tür (Satz 1 gilt nur für „verschlossene“ Türen). wirkungsloser Parameter in drei von vier Ziffern, von `hinweise.py` nicht erkannt. Richtig: `jetztVersperrt = false` gibt `nichtGeregelt` für das Ganze, mit Satz dazu.
5. **§ 34 und § 155 ZPO**, `Verbindung33.lean:329-334` `fortfuehrung34_und_155ZPO` (Funktion `:194-204`): Der Satz soll die Abweichung „ausgeschlossen, wie immer der Verpflichtete vertreten war“ tragen, aber `fortfuehrung34` hat keinen Parameter für die Vertretung; das „wie immer“ steht nur in der Prosa. Der Satz ist eine Konjunktion von vier Punktwerten zu verschiedenen Fragen (Unterbrechung gegen Fortführung, beide `ausgeschlossen`) und beweist keine Abweichung. Zusätzlich ist das `ausgeschlossen` ohne Erbantrittserklärung, Kurator oder Vertreter eine Folgerung aus „Sonst muss … beantragen“/„zu diesem Behufe“ (im Kopf als solche benannt). Richtig: Eingabe `anwaltlichVertreten` und ein Satz „Ergebnis unabhängig von der Vertretung“, oder die Behauptung auf das Beispiel beschränken.
6. **§ 30 Abs 2 Satz 1, 6:00 Uhr**, `Mitwirkung27a.lean:309-311` `nachts30`, `:648` `vollzugszeit30_und_abgeo9_sechs_uhr`: § 9 AbgEO hat denselben Wortlaut („von 22 bis 6 Uhr“); `AbgEO/Vollzug.lean:117-118` rechnet 6:00 als „Modellentscheidung“ in die Sperrzeit, § 30 EO lässt es `offen`. Der „Abweichungs“-Satz belegt keine Rechtsabweichung, sondern eine Uneinheitlichkeit der Bibliothek; er trägt nur als Konsistenzhinweis. Richtig: AbgEO gleichziehen (6:00 `offen`/Lesart) oder den Satz als Hinweis auf die Modellentscheidung benennen. Die Behandlung ist auch asymmetrisch (22:00 fest, 6:00 offen), im Kopf begründet, aber nur durch „von 22“.
7. **§ 34 Abs 1 Satz 3, RS0000692**, `Verbindung33.lean:222-228` `antragsgericht34`: Spannung und Docstring heißen „Einschränkung … nur in dringenden Fällen“, der Code gibt ohne Dringlichkeit `nichtGeregelt` (`folgeWenn dringend`), also keine Einschränkung gegenüber „Wortlaut `besteht`“ im Sinn von `ausgeschlossen`. Entweder `notwendigeBedingung dringend` oder die Art „Ergänzung/Abweichung“ und den Satz „nur“ streichen. Auch fehlt ein `…Beide`-Zusammenzug (wie `fortfuehrungBeide34`).
8. **§ 23 Abs 2 Satz 2**, `Verbindung23.lean:153-158` `anordnung23`: Der Ausschluss einer Anordnung des Oberlandesgerichts von Amts wegen ist fest verdrahtet (`ausgeschlossen`); der Bericht nennt ihn eine Lesart („nur … auf Anzeige oder Antrag“). Hausregel: Lesarten als Eingabe. Richtig: Lesart-Parameter mit beiden Enden (`beide5b`), oder `nichtGeregelt` für Amtswegigkeit des OLG.
9. **§ 22**, `Exekutionspaket19.lean:338` `mehrerloes22`: Die Rechenregel „Erlös abzüglich Forderungen mit Pfandrechten im erweiterten Paket“ ist erfunden (kein Normtext; Nat-Subtraktion kappt bei null). Nur durch Beispiel (`kurator22_beispiele`) „bewiesen“. Richtig: Mehrerlös als Eingabe oder als `@nicht-modelliert` führen.
10. **Tautologische Sätze**, `Vollstreckungsorgan24.lean:405-409` `quittungen25a_unberuehrt` (`⟨rfl, rfl, rfl, rfl⟩`: `glaeubiger` ist die durchgereichte Eingabe, `anOrganGeleistet` ist für dieses Feld wirkungslos), `Vollzug16.lean:355-357` `beginn16_wie_6a` (erste Konjunktion `rfl` ist die Definition), `Exekutionspaket19.lean:359-365` `paket19_pfaendbar_wie_291a` (Konjunkte 1 bis 4 sind `rfl`, die Funktion ruft `Existenzminimum.pfaendbar` selbst auf). Hausregel „keine rfl über wirkungslose Parameter, keine reinen Entfaltungssätze“. Richtig: streichen oder durch Sätze mit Gehalt ersetzen (z. B. Gläubiger-Quittung hängt nicht von `anOrganGeleistet` ab, als Satz über zwei verschiedene Funktionen).
11. **§ 25a Abs 1**, `Vollstreckungsorgan24.lean:196-197` `aufforderung25a`: „genügt die Aufforderung“ gibt `ausgeschlossen`, wenn Ort, Zeit oder Adressat abweichen; der Text normiert nur die Pflicht, nicht die Unzulänglichkeit anderer Aufforderungen (Umkehrschluss ohne Textgrundlage). Richtig: `nichtGeregelt` statt `ausgeschlossen`.
12. **§ 33 Abs 1 und 3**, `Verbindung33.lean:147` `verbinden33`: Räumungskosten vor Räumung geben `ausgeschlossen`, auch wenn die Verpflichteten verschieden sind oder mehrere in einem Verfahren stehen (dort gilt Abs 1 ohnehin nicht, richtig `nichtGeregelt`). Folge gleich, Aussage zu weit.
13. **§ 27a Abs 4 Satz 2**, `Mitwirkung27a.lean:259-274` `sachverstaendiger27a`: `nachgeholt` vor der Aufforderung ist eine unmögliche Eingabe, liefert aber `nichtGeregelt` statt `none`.
14. **Konsistenz zwischen den Teil-Agenten:**
    * `Sicht27a` und `beide27a` (`Mitwirkung27a.lean:143,146`) sind identisch mit `Zustaendigkeit5b.Sicht5b` und `beide5b` (`Zustaendigkeit5b.lean:122,129`). Teil A (`Verbindung23`, `Exekutionspaket19`, `Vollzug16`) nimmt 5b, Teil B (`Vollzugsort25b`, `Verbindung33`) die Kopie 27a. Doppelte Begriffe; richtig: 5b nutzen.
    * Drei Konstruktionen des offenen Fristrahmens: `Bewilligung7.rahmen7 .keine .zpo126` (`Vollzug16.lean:258`, `Vollstreckungsorgan24.lean:169`), `ZPO.Bevollmaechtigte34.tagesfristEndeOffen` (`Mitwirkung27a.lean:255`, `Vollzugsort25b.lean:440`) und `Ende.aus t (Regel.zpo126.verschiebe k false t)` (`Vollzugsort25b.lean:256-258`). Gleichwertig, aber ohne Brückensatz.
    * Zuständigkeit: Die Module von Teil B (`Vollzugsort25b`, `Mitwirkung27a`, `Verbindung33`) importieren `Vollstreckungsorgan24` nicht. „Das handelnde Organ ist zuständig“ steht nur als Annahme im Kopf; Organ-Aufzählungen stehen getrennt (`Bediensteter24`, `Organ16`, `Empfaenger27a`, `Stelle32`, `Entscheider23`). Das ist kein falsches Recht, aber der Befund ist berechtigt: §§ 25b Abs 3, 26 Abs 2 und 32 Abs 2 sprechen vom „Vollstreckungsorgan“ und rechnen es nicht gegen § 24/§ 24 Abs 2 (Gebietsaufteilung: `ausserhalb25b` nimmt `vollzugsortImEigenenGebiet` als Bool). Mindestens ein Satz `vollstreckungsorgan24 … = besteht → …` fehlt.
15. **§ 18 Abs 1**, `Vollzug16.lean:244-251` `vonAmtsWegen18`: `ruht = besteht` gibt `ausgeschlossen`; Abs 1 sagt das nicht, es folgt nur aus Abs 3 („auf Antrag fortzusetzen“). Vertretbar (im Kopf nicht als Folgerung markiert); leichter Umkehrschluss.

Klasse 4 (Prosa)

16. `Vollzug16.lean:172` `begonnen16`: Docstring „Ab dem Tag nach `beginn16` einschließlich dieses Tages“ ist widersprüchlich; der Code rechnet ab `beginn16` selbst (`≤`).
17. `Mitwirkung27a.lean:120` `@nicht-modelliert p30/abs1/satz2`: trägt als Soll-Vorschrift ohne Zahl und Frist. Die Begründung „ohne Rechtsfolge macht sie einen Vollzug zu anderer Zeit nicht unzulässig“ ist eine Rechtsbehauptung ohne Beleg; `vollzugszeit30_ausserhalb` stützt sie nur für Zeiten außerhalb der Sperrzeit. Formulieren als Annahme („das Modell nimmt keine Rechtsfolge an“).

## Werkzeuge

* **stellen** (`--streng`, alle sieben Module): 64/64 Absätze, 118/118 Sätze zugeordnet, 0 Fehler, 0 Warnungen. Die eine `@nicht-modelliert`-Stelle (§ 30 Abs 1 Satz 2) trägt, mit Einschränkung Nr. 17. Weitere `@nicht-modelliert` gibt es im Paket nicht.
* **hinweise**: 0 Fehler, 0 Hinweise, 92 Rechtssatz-Zitate geprüft. Von Hand nachgeschaut und nicht gemeldet: wirkungsloser Parameter in `grund26a` (Nr. 4) und `quittungen25a` (Nr. 10).
* **mutiere**: nicht neu gelaufen (Worktree nicht gebaut). Endstände laut Bericht: Mutanten gültig/getötet/überlebt je Modul 53/50/3, 82/81/1, 45/44/1, 49/46/3, 89/80/9, 129/116/13, 22/22/0. Behandelt sind alle Überlebenden (gleichwertig begründet oder durch neue Teilsätze getötet, Nachläufe für `Verbindung23` und `Vollstreckungsorgan24`). Nicht nachgeprüft: `Mitwirkung27a` (13 Überlebende, zwei Tötungen ohne neuen Lauf, nur im Kopf behauptet). Die Handmutanten (A 34, B 16) liegen in `~/scratch/eo/tmp-*`, nicht prüfbar.

## Satz für Satz

(Texte aus `saetze.py EO 16-34 --offline` gelesen, Code je `@key` gelesen.)

* § 16: Abs 1 in Ordnung, Abs 2 in Ordnung, Abs 3 in Ordnung (Nr. 16 Prosa, Nr. 10 beginn16_wie_6a).
* § 17: in Ordnung.
* § 18: Abs 1 Befund 15 (leicht), Abs 2 in Ordnung (zwei Lesarten), Abs 3 in Ordnung (offener Rahmen, Wartefrist/Schweigen, „nach Ablauf“ mit `Ende` rechnet richtig), Abs 4 in Ordnung.
* § 19: Abs 1 und Abs 2 in Ordnung (Nr. 10 Tautologie bei Satz mit § 291a); § 20: Abs 1 und 2 in Ordnung (`≤ 10 000` richtig, notwendige Bedingung), Abs 3 Satz 2 in Ordnung (§ 49 Abs 1 Satz 1 und 3 richtig umgesetzt, Fassung-Zeile ohne § 49, Verweisziel im Kopf), Abs 4 in Ordnung (`≤` Ertrag/Kosten, mit AbgEO verglichen); § 21 in Ordnung; § 22 Befund 9.
* § 23: Abs 1 in Ordnung (oder-Verknüpfungen, Zwecke ‚oder‘ richtig), Abs 2 Befund 8, Abs 3 in Ordnung; § 23a in Ordnung.
* § 24: in Ordnung. § 25: Abs 1 in Ordnung (Nr. 14: Zuständigkeitsbezug), Abs 2 in Ordnung, Abs 3 in Ordnung (4/6 Wochen, offenes Fristende; `vollzugsfrist25_wie_125` für alle Eingaben). § 25a: Abs 1 Befund 11, Abs 2 und 3 in Ordnung (Nr. 10 `quittungen25a_unberuehrt`).
* § 25b: in Ordnung bis auf Befund 3. § 25c in Ordnung. § 25d: in Ordnung (Bericht an Verpflichteten nur zur Durchführung; Frist offen zwischen keiner Verschiebung und § 126 ZPO).
* § 26: Abs 1 bis 3 in Ordnung (Zeugenzahl 3: `offen`). § 26a: Abs 1 Befund 4, Abs 2 in Ordnung (Frist ist Eingabe, offener Rahmen), Abs 3 in Ordnung. § 27: Abs 1 bis 3 in Ordnung (RS0000572 `nur`-Lesart, RS0000681 Filter richtig).
* § 27a: Abs 1 in Ordnung, Abs 2 in Ordnung (RS0135334: beides notwendig), Abs 3 in Ordnung, Abs 4 Befund 13 (leicht) sonst in Ordnung.
* § 28 und § 29 in Ordnung (`nurWenn27a`, „erst … nachdem“ als notwendige Bedingung, gleicher Tag `offen`). § 30: Abs 1 Satz 1 in Ordnung, Satz 2 Nr. 17; Abs 2 in Ordnung (Z 1, Z 2, Samstag als Lesart, 22:00 ein, 6:00 offen), Abweichungssatz Nr. 6. § 31 in Ordnung. § 32: Abs 1 Befund 2, Abs 2 in Ordnung, Abs 3 Befund 1 (Satz 1, 3 und 4 in Ordnung).
* § 33: Abs 1 Befund 12 (leicht), Abs 2 bis 4 in Ordnung. § 34: Abs 1 und 2 Befund 5 und 7.

## Eigene Mutanten

Keine gelaufen: Im Worktree fehlen die Oleans der ZPO-Imports (`Revisionszulaessigkeit502`, `UebergangRegel`), also kein `lake env lean` ohne Vollbau. Gedankenmutanten ohne Lauf: `vollzugInAbwesenheit32` ohne `verstaendigt` würde `weitererTermin32` verletzen (getötet durch `abwesenheit32_oder_termin`); die Bedingung „nicht gekommen“ fehlt dagegen, und kein Test fragt sie (Befund 1).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

* Keine Gate-/Build-Läufe, keine RIS-Abfragen, keine Mutation.
* Rechtssatz-Inhalt gegen die geltende Fassung (RS0000692 von 1974, RGZ0000081 zur EO-Novelle 2008, RS0000668/669) nur gegen Kopfangaben gelesen.
* Fristen-Kalendereinzelheiten (Karfreitag, 24. 12.) nicht gegen ARG/FeiertagsRG nachgerechnet; AbgEO-Vergleiche nur an den Sätzen gelesen.
* Verweise auf § 78 Abs 1 EO und § 126 Abs 2 ZPO wurden als offener Rahmen belassen (kein Befund).
* Konsistenz mit `Exekutionstitel1`, `Zustaendigkeit3`: Paket 2 verwendet beide nicht (kein Import). `Zustaendigkeit5b` (`ersuchen6a`, `Sicht5b`, `beide5b`) und `Bewilligung7` (`rahmen7`, `fristAbgelaufen7`) werden von Teil A korrekt genutzt, von Teil B nicht (Nr. 14).

</details>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

