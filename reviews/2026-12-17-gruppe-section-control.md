# Gruppe „Section-Control-Messstreckenverordnungen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-section-control` (Worktree `austrian-law-lean-sc`), lokal committet, nicht gepusht. Sechste Gruppe nach Pilot, Kaufkraft, Akademischen Graden, Scheidemünzen,
Notaren und VfGH-Kundmachungen: `section-control` (Typ V, Bund, Kurztitel beginnt mit „Section Control-Messstreckenverordnung“, auch mit Zählung davor: „2. Section Control-…“), **45 Verordnungen**
(BGBl. II Nr. 168/2007 bis 278/2026) mit 162 Bestimmungen (Kopf, § 1 Messstrecke, § 2 Ankündigung, teils § 3 und § 4). Kein Gate, kein Vollbau, kein Dev-Server, ein einziger Astro-Bau am Ende (für die Karte);
die Prüfungen sind einzeln gelaufen, siehe „Prüfungen“. Dieser Bericht ist nach dem Review (`reviews/2026-12-17-gruppe-section-control-review.md`) überarbeitet; was sich geändert hat, steht unter „Review und Fix“.

## Was die Gruppe ist

Rechtsgrundlage ist **§ 98a StVO 1960** in **drei Fassungen** (RIS): `NOR40104586` (26. 3. 2009 bis 24. 5. 2018, Abs 1 ohne Satz 4), `NOR40202088` (25. 5. 2018 bis 27. 12. 2019, Satz 4 neu) und `NOR40220070` (ab 28. 12. 2019,
geltend). Abs 1 Sätze 1 bis 3 und Abs 4 sind in allen drei Fassungen wortgleich (mit dem RIS-Text verglichen). Wörtlich (Kopf von `SectionControl.lean`): Abs 1 ‚… darf die Behörde zur automationsunterstützten
Feststellung einer Überschreitung einer ziffernmäßig festgesetzten zulässigen Höchstgeschwindigkeit bildverarbeitende technische Einrichtungen verwenden, mit denen die durchschnittliche Fahrgeschwindigkeit eines
Fahrzeuges auf einer festgelegten Wegstrecke gemessen werden kann. … **Die Messstrecke ist durch Verordnung festzulegen.**‘, seit 25. 5. 2018 dazu Satz 4 (‚Der Einsatz dieser technischen Einrichtungen ist der Landespolizeidirektion … sieben Tage vor
seinem Beginn … mitzuteilen‘); Abs 4 ‚**Beginn und Ende der … überwachten Messstrecke sind anzukündigen.**‘ Dazu **§ 100 StVO 1960** in den Fassungen `NOR40065127` (1. 7. 2005 bis 25. 3. 2009: Abs 5b ist die Tatortregel, die Messstrecke gilt als
Ort der Begehung), `NOR40175093` (6. 10. 2015 bis 16. 5. 2018: Abs 5b ist das Organmandat, die Tatortregel steht in Abs 5d) und `NOR40261458` (geltend, Abs 5d), und **§ 11 Abs 1 BGBlG 2004** (`NOR40045914`, Inkrafttreten mit Ablauf des Tages der Freigabe).
Die Fassung von § 100 zwischen 2009 und 2015 ist nicht gelesen (im Kopf gesagt).

**§ 98a hat in keiner Fassung eine Beschränkung auf Autobahnen oder Schnellstraßen und keine Mindest- oder Höchstlänge der Messstrecke.** Deshalb gibt es keinen Satz „die Strecke liegt auf einer erlaubten Straße“ und keinen Satz
„die Länge liegt zwischen Mindest- und Höchstlänge“: Beide hätten keinen Rechtswert. Keine der 45 Verordnungen nennt eine **Länge** oder eine **zulässige Höchstgeschwindigkeit** (§ 43 StVO, andere Verordnungen); das Schema hat ein Feld `laenge`
(immer `none`; die Funktion `laengeStimmt` ist an einer Mustervorlage geprüft, es gibt aber keinen Satz über den Bestand), aber keines für die Höchstgeschwindigkeit. Die Rechtsgrundlagen stehen in `site/gesetzesgruppen.json` (`rechtsgrundlagen`: StVO 1960, BGBlG).
**Vor dem 26. 3. 2009 gab es § 98a nicht:** Für BGBl. II Nr. 168/2007 sind die Sätze über § 98a und über die Ankündigung nach Abs 4 deshalb `offen` (nie `nein`).

## Aufbau

* `AustrianLawLean/Gruppen/SectionControl.lean`: Schema (`Verordnung`, `Abschnitt`, `Strasse`, `Grundlage`, `Aufhebung`, `AusserKraft`, `Ort`, `Einrichtung`, `Ankuendigung`) und Prüffunktionen. Tag der Wirkung („mit Ablauf des d“) rechnet der Kalender (`Datum.folgetag`). Der Kopf sagt, was ein `nein` bedeutet (Abschnitt „Art der Sätze“).
* `AustrianLawLean/Gruppen/SectionControlDaten.lean`: 45 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe section-control` (nicht von Hand); jede mit Gesetzesnummer, Dokumentnummer des Kopfs und aller Bestimmungen, neu mit dem Feld `ausserKraftText`.
* `AustrianLawLean/Gruppen/SectionControlPruefung.lean`: 31 Theoreme mit `decide +kernel`: 19 Sätze über die ganze Liste, 5 Gegenproben (Mustervorlage, Länge, Aufhebungen, Zählrichtung, Überlappung), 7 Mutantensätze (kein `native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`).
* `tools/gruppen_formal.py`: um die Gruppe erweitert (`sc_*`-Funktionen, `Sc`, `sc`, `section_control_lean`; neu `sc_ausser_kraft_text`, Titelmuster mit Zählung, allgemeines „Knoten“ in `SC_KOMPLEX`); `--pruefen` deckt sie ab (alle sieben Gruppen stimmen mit der Datei überein).
* `verify/test_gruppen_formal.py`: 126 Tests (neu: eigenes Außerkrafttreten, Titel mit Zählung und NBSP, „Knoten“ allgemein).
* Karte: `tools/gesetzesgruppen.py` (`section_control_instanzen` mit Streckenlänge, `sc_orte_zuordnen`, Zweig `section-control` in `gruppe_daten`), `site/gesetzesgruppen.json` (Titelregel und `karte: "section-control"`), `site/gruppen-geo.json` (Ortschaften 20 → 28, frühere Gemeinden 14 → 15),
  `web/src/content.config.ts` und `web/src/pages/gesetze/gruppen/[gruppe].astro` (Text der Karte), `verify/test_gesetzesgruppen.py` (60 Tests; neu: Titelregel, Zuordnungsregeln der Karte).
* `stand/StVO-1960-10011336.json`: § 98a mit drei und § 100 mit drei Einträgen (je eine Dokumentnummer, die älteren mit `ausser_kraft`; Hash der geltenden Fassungen nachgetragen); `stand/BGBlG-20002988.json` (§ 11): `dateien` ergänzt. Die einzelnen Verordnungen stehen nicht in `stand/`.
* `AustrianLawLean.lean`, `site/module.md`: erzeugt (`python3 tools/module_erzeugen.py`).

## Instanzen (45)

Je Instanz: Fundstelle (BGBl. II Nr./Jahr), Gesetzesnummer, Dokumentnummern, **Tag der Ausgabe aus ‚BGBl. authentisch‘** (nicht das Inkrafttreten des RIS), Inkrafttreten (RIS) und der Tag im Wortlaut, **Außerkrafttreten im Wortlaut**,
Ermächtigung aus dem Eingang (Paragraph, Absatz, Fundstelle der StVO, Fassung), Einrichtung, Ankündigung, Straße im Kurztitel und in § 1, Abschnitte (Richtungsfahrbahn, Fahrtrichtung, Beginn und Ende in Metern, beide Richtungen), Aufhebungen, Ortsangaben.

* **Vollständig erfasst: 37** (alle Felder gelesen, 59 Abschnitte, davon 12 für beide Richtungen, 42 Verordnungen mit genau einer Straße). Drei davon sind in geänderter Fassung (`geaendertDurch`; die Daten stammen aus der geänderten Fassung): 168/2007, 154/2015, 248/2025.
* **Teilweise erfasst: 8** (`abschnitte := none`, alle Sätze über Abschnitte `offen`, nicht geraten): BGBl. II Nr. 287/2014 (Linz-Hummelhof: Rampen), 273/2021 (S 33: Anmerkung des RIS und ‚k 2,745‘), **278/2022 (A 4 Fischamend–Bruck: ‚einschließlich des im Gegenverkehr zu befahrenden Abschnitts‘)**,
  12/2023 (A 7 Urfahr–Dornach: Rampen, ‚bzw.‘; zusätzlich in geänderter Fassung), 49/2023 (Nordbrücke: Rampe), 173/2024 (Stockerau: A 22 und S 3, Rampen), 95/2025 (Prater Hochstraße: Rampen), 278/2026 (A 7 Franzosenhausweg: Rampen).
  Straße, Eingang, Einrichtung, Ankündigung, Ausgabetag, Aufhebungen und Orte sind dort gelesen.
* **Außerkrafttreten im Wortlaut:** BGBl. II Nr. 273/2021 § 3: „… § 1 Z 1 lit. a tritt mit Ablauf des 22. August 2021 außer Kraft“ (nur ein Teil: `ausserKraftText := some ⟨22. 8. 2021, teilweise = true⟩`); sonst keine der 45 Verordnungen. Bei einem ganz befristeten Außerkrafttreten
  (`teilweise = false`) endet die Verordnung für die Überlappung mit diesem Tag.
* Nichts ist erraten: Was der Parser nicht sicher liest, ist `none` und steht im Lauf von `tools/gruppen_formal.py` unter ‚offen‘.

## Sätze (`SectionControlPruefung.lean`)

Drei Arten (Kopf von `SectionControl.lean`, „Art der Sätze“): **Rechtssatz** (`nein` ist ein Verstoß gegen das Gesetz), **Hinweis** (`nein` ist eine Auffälligkeit im Text, kein Verstoß), **Konsistenz des Bestands** (`nein` ist ein Datenfehler, nicht der Verordnung).
`offen` heißt hier „nicht gelesen“ oder „nicht anwendbar“ (im Docstring jedes Satzes gesagt: keine Aufhebung, keine Fundstelle im Eingang, nicht lesbare Abschnitte, nichts zu vergleichen).

| Satz | Art | ja | nein | offen | Inhalt |
|---|---|---|---|---|---|
| `bestand_zaehlt` | Zählsatz | | | | 45 Instanzen, Gesetzesnummern, Dokumentnummern und Fundstellen ohne Doppelte, 37 mit Abschnitten, 59 Abschnitte, 12 beide Richtungen, 42 mit genau einer Straße, 8 offene (Liste), keine genannte Länge |
| `inkraft_stimmt` | Rechtssatz (§ 11 BGBlG) | 45 | 0 | 0 | Inkrafttreten = Folgetag der Ausgabe oder der Tag im Wortlaut (4 Verordnungen) |
| `inkraft_nach_kundmachung` | Rechtssatz | 45 | 0 | 0 | Inkrafttreten nach dem Ausgabetag aus dem BGBl |
| `befristung_nach_inkraft` | Konsistenz | 1 | 0 | 44 | genanntes Außerkrafttreten nicht vor dem Inkrafttreten (273/2021) |
| `ermaechtigung_98a` | Hinweis | 43 | 1 | 1 | Eingang nennt § 98a Abs 1; `nein`: 307/2015 (§ 100 Abs 5b); `offen`: 168/2007 (vor 26. 3. 2009 gab es § 98a nicht) |
| `stvo_fundstelle` | Hinweis | 14 | 6 | 25 | StVO als BGBl. Nr. 159/1960 zitiert; `nein`: 159/1969 |
| `ankuendigung_wie_abs4` | Hinweis | 43 | 1 | 1 | ‚anzukündigen‘ wie § 98a Abs 4; `nein`: ‚anzuzeigen‘ (307/2015); `offen`: 168/2007 |
| `strasse_im_titel` | Hinweis | 18 | 0 | 27 | Straße des Kurztitels steht in § 1 |
| `strecke_positiv` | Konsistenz | 37 | 0 | 8 | Beginn ≠ Ende |
| `zaehlrichtung_einheitlich` | Hinweis | 14 | 1 | 30 | gleiche Straße und Richtung zählen wie die Mehrheit der anderen; `nein` nur für den Abweichler (33/2018) |
| `ueberlappung` | Hinweis | 28 | 2 | 15 | keine überlappende Strecke derselben Straße und Richtung zu gleicher Zeit; `nein`: 282/2014 und 374/2016 (A 8) |
| `aufhebung_aelter` | Konsistenz | 24 | 0 | 21 | jede aufgehobene Verordnung ist älter (26 Aufhebungen in 24 Verordnungen) |
| `ersatz_nahtlos` | Hinweis | 2 | 0 | 43 | ‚mit Ablauf des d‘ + 1 = Inkrafttreten **bei allen** Aufhebungen mit Tag (Monats-, Jahres-, Schaltjahresgrenzen als Gegenproben); ein Gebot ist es nicht |
| `ersetzt_nicht_im_bestand` | Konsistenz | 24 | 0 | 21 | keine aufgehobene Verordnung steht noch im Bestand der 45 |

Dazu `inkraft_text_vier`, `vor_beginn_98a`, `zaehlrichtung_ein_abweichler`, `ueberlappung_340_und_220`, `ueberlappung_beide_geltend` (Befunde als Sätze) und die Gegenproben (`muster_gegenproben`, `laenge_gegenproben`, `aufhebung_gegenproben`, `zaehlrichtung_gegenproben`, `ueberlappung_gegenproben`)
und Mutantensätze (`kundmachung_`, `befristung_`, `grundlage_`, `strecke_`, `zaehlrichtung_`, `ueberlappung_`, `aufhebung_mutanten`). Fristgrenzen und Stichtage (Folgetag am Monatsende, Jahresende, 29. 2., 25./26. 3. 2009) stehen als Gegenproben in `muster_gegenproben` und `aufhebung_gegenproben`.
Entfallen sind die Sätze ohne Rechtswert: `fassung_nicht_juenger` (nie `nein`), `einrichtung_wortlaut` (nur Wortlaut; die Beobachtung steht in `bestand_zaehlt`), `fassung_unveraendert` (nur `ja` oder `offen`) und `laenge_stimmt` als Theorem (leer erfüllt; die Funktion bleibt mit Gegenproben).

## Auffälligkeiten: nichts gemeldet, keine ist ein Verstoß

Fünf Auffälligkeiten sind am **authentischen BGBl-PDF** (RIS, `BgblAuth`) bestätigt: **Der Erzeuger liest in allen fünf Fällen richtig, das RIS gibt das BGBl richtig wieder; die Fehler stehen im BGBl.** Nichts davon ist an `site/fehler/`, NEOS, das RIS oder sonst jemanden gemeldet
(Auftrag: keine Meldung an Dritte). Wortlaut:

1. **A 8, Überlappung 282/2014 gegen 374/2016: kein Fehler, ein Textbefund ohne Rechtsverstoß.** BGBl. II 282/2014 („Ausgegeben am 10. November 2014“): „… wird für beide Fahrtrichtungen jeweils der Abschnitt zwischen km 37,6 und km 41,8 der im Gegenverkehr zu befahrenden Richtungsfahrbahn Voralpenkreuz
   der A 8 Innkreis Autobahn festgelegt.“ BGBl. II 374/2016 („Ausgegeben am 9. Dezember 2016“): „… werden folgende Abschnitte der im Gegenverkehr zu befahrenden Richtungsfahrbahn Voralpenkreuz der A 8 Innkreisautobahn festgelegt: 1. für die Fahrtrichtung Suben der Abschnitt von km 41,46 bis km 52,82 und 2. für die Fahrtrichtung
   Voralpenkreuz der Abschnitt von km 52,82 bis 41,58.“ (im PDF fehlt vor „41,58“ das Wort „km“, ein Tippfehler im BGBl; der Erzeuger liest es trotzdem richtig). Überlappung: **340 m** (Richtung Suben, km 41,46 bis 41,80) und **220 m** (Richtung Voralpenkreuz, km 41,58 bis 41,80); die Verordnung 374/2016 hebt 282/2014 nicht auf.
   § 98a verbietet keine Überlappung; `ueberlappung` meldet das als Hinweis (`nein` = überlappt), nicht als Verstoß.
2. **A 2, Tunnel Kollmann, BGBl. II 33/2018: wahrscheinlich ein Fehler im BGBl, der schon im Vorgänger steht.** „… 1. auf der Richtungsfahrbahn Wien für die Fahrtrichtung Italien der Abschnitt von km 272,52 bis km 271,67 und 2. auf der Richtungsfahrbahn Wien für die Fahrtrichtung Wien der Abschnitt von km 272,41 bis km 271,69.“
   Beide Abschnitte fallend, während alle anderen A-2-Verordnungen die Richtung Italien steigend zählen (z. B. 28/2018 „Fahrtrichtung Italien … von km 321,34 bis km 327,55“). **Dasselbe Muster im aufgehobenen Vorgänger** BGBl. II 262/2017: „1. auf der Richtungsfahrbahn Italien für die Fahrtrichtung Italien der Abschnitt von km 272,65 bis km 271,64
   und 2. auf der Richtungsfahrbahn Italien für die Fahrtrichtung Wien der Abschnitt von km 272,53 bis km 271,14.“ Wahrscheinlich sind Beginn und Ende des Italien-Abschnitts vertauscht; bewiesen ist das nur mit der Streckenführung des Tunnels (nicht im Projekt). `zaehlrichtung_einheitlich` meldet nur den einen Abweichler (33/2018) als `nein`
   (nicht mehr die drei anderen, die bei ihm stehen).
3. **‚BGBl. Nr. 159/1969‘ statt 159/1960 in der Fundstelle der StVO: Fehler im BGBl.** In allen sechs PDFs wörtlich: „Aufgrund § 98a Abs. 1 StVO 1960, BGBl. Nr. 159/1969, zuletzt geändert durch BGBl. I Nr. …“: BGBl. II 273/2021, 12/2023, 41/2023, 239/2024, 95/2025, 97/2025. Die StVO 1960 ist BGBl. Nr. 159/1960; die Zahl wird
   offenbar von Verordnung zu Verordnung kopiert (die Reihe beginnt mit 273/2021; 14 andere Eingänge schreiben 1960).
4. **§ 100 Abs 5b im Eingang von BGBl. II 307/2015 (A 2 Wechselabschnitt): Fehler im BGBl.** „Aufgrund § 100 Abs. 5b StVO 1960 wird verordnet: …“ (ausgegeben am 14. Oktober 2015). Zum Ausgabetag galt § 100 in der Fassung `NOR40175093`: Abs 5b ist dort das Organmandat („Bei mit Messgeräten festgestellten Überschreitungen der auf Autobahnen erlaubten Höchstgeschwindigkeit von 130 km/h …
   § 50 VStG …“), die Tatortregel steht in Abs 5d. Der Eingang, ‚automatisches Geschwindigkeitsmesssystem‘ und ‚anzuzeigen‘ sind aus den Wechselabschnitt-Verordnungen 169/2007 und 429/2008 übernommen (dort stimmte § 100 Abs 5b alt). **Richtig wäre § 98a Abs 1 gewesen.** Eine Aussage über die Rechtsfolge ist nicht Gegenstand
   (der Inhalt der Verordnung ist eindeutig).
5. **‚anzuzeigen‘ statt ‚anzukündigen‘ in 168/2007 und 307/2015: Alt-Formel, kein Tippfehler, im BGBl:** „Der Beginn und das Ende der Messstrecke sowie der Datenerhebung sind anzuzeigen.“ § 98a Abs 4 sagt ‚anzukündigen‘. Bei 168/2007 gab es § 98a noch nicht (also keine Abweichung); bei 307/2015 weicht der Text vom Gesetzeswortlaut ab,
   aber die Verordnung wiederholt nur das Gesetz, ohne Rechtsfolge.

Weitere Beobachtungen (nur Wortlaut, `offen` oder ohne Satz): ‚bildgebend‘ statt ‚bildverarbeitend‘ (41 Verordnungen schreiben ‚bildgebende technische Einrichtung‘, 2 ‚automatisches Geschwindigkeitsmesssystem‘, § 98a Abs 1 sagt ‚bildverarbeitende‘; nur BGBl. II Nr. 28/2018 sagt wie das Gesetz);
das steht jetzt als Zählung in `bestand_zaehlt`, nicht mehr als Satz. **Aufhebungen:** Alle 26 aufgehobenen Verordnungen sind älter und stehen nicht mehr im Bestand (kein Kandidat); bei BGBl. II Nr. 307/2015 und 224/2017 schließt die neue nahtlos an den Tag der alten an.
**Kaisermühlentunnel (BGBl. II Nr. 168/2007):** Die Daten haben km `1,530 bis 3,840` (aus der geänderten Fassung im RIS, nach BGBl. II 32/2018), der authentische Text vom 16. 7. 2007 sagt „zwischen km 1,450 und km 3,750“; Ausgabe (2007) und Abschnitt (2018) beschreiben verschiedene Rechtslagen. Der Satz
`fassung_unveraendert` ist deshalb entfallen; Zählrichtung und Überlappung dieser Verordnung beruhen auf der Fassung von 2018.

Lücken im Datenbestand: 8 Verordnungen ohne gelesene Abschnitte (siehe oben); eine Lücke zwischen den Verordnungen derselben Strecke (etwa Tunnel ohne Nachfolge) ist nicht Gegenstand eines Satzes (§ 98a verlangt keine Dauerregelung).

## Karte

Die Gruppenseite hat eine Österreich-Karte wie Notare und Straßenverlauf (`karte: "section-control"`, gleiche Geodaten `site/gruppen-geo.json`, Statistik Austria CC BY 4.0, schon im Impressum; nichts von fremden Servern zur Laufzeit; Farben nur über
die vorhandenen CSS-Variablen). Die Orte kommen aus den **Instanzen** (`SectionControlDaten.lean`: Kurztitel, Langtitel, § 1), nicht noch einmal aus dem RIS.

**Geodaten neu erzeugt aus den vorhandenen Rohdaten** (`~/scratch/strassen-orte/roh/`, kein neuer Download): `tools/gesetzesgruppen.py --ortsnamen` (628 Namen) und `tools/gruppen_geo.py … --namen … --ortschaften … --frueher …`. Alle bisherigen Felder (`laender`, `gemeinden`, `ursprung`, …) sind gleich; `ortschaften` 20 → 28 Namen,
`frueher` 14 → 15. **Die Daten aller anderen sieben Gruppen sind unverändert** (`alle_daten` mit altem und neuem Geodatensatz Gruppe für Gruppe verglichen).

Zuordnung (`sc_orte_zuordnen` in `tools/gesetzesgruppen.py`, nie geraten): Ein mehrdeutiger Name wird nur zugeordnet, wenn die Länder, durch die die Straße führt (`SC_STRASSE_LAENDER`: A 7, A 8, A 9, A 10, A 12, A 14, A 21, A 23, S 6, S 33, aus den Titeln der Gruppe Straßenverlauf), oder die Nähe zu den anderen,
sicheren Orten derselben Verordnung genau eine Gemeinde übrig lassen. Ein Treffer, der keine Gemeinde dieses Namens ist, wird **abgewiesen**, wenn er in einem Land liegt, durch das die Straße nicht führt, oder weiter von den sicheren Orten entfernt als die längste Messstrecke plus 10 km (Gemeindemittelpunkte liegen bis ~10 km neben der Strecke).

| | vorher (44 Verordnungen, alte Geodaten) | nachher (45 Verordnungen) |
|---|---|---|
| Ortsangaben (Namen) | 62 | 64 |
| zugeordnet | 16 (14 Gemeinden in 13 Verordnungen) | **26** Namen (19 heutige Gemeinden, 3 Kurzformen, 3 Ortschaften, 1 frühere Gemeinde); 21 Gemeinden in 18 Verordnungen |
| nicht zugeordnet | 46 (+ 1 Verordnung ohne Ort) | **38** (+ 1 Verordnung ohne Ort): 24 Bauwerke, 14 Namen |
| Verordnungen je Land | NÖ 6, OÖ 5, Stmk 1, Ktn 1 | NÖ 8, OÖ 5, Ktn 2, Stmk 2, Tirol 1 |
| Punkte auf der Karte | | 23 |

Neu zugeordnet: Amras (A 12) → Innsbruck, Mayerling (A 21) → Alland, Heiligenkreuz (A 21) → Heiligenkreuz (NÖ; nicht Steiermark oder Burgenland), Matzleinsdorf (A 1) → Zelking-Matzleinsdorf, Oberaich (S 6) → Bruck an der Mur (frühere Gemeinde), Bruck (S 6) → Bruck an der Mur,
Bruck (A 4, Fischamend) → Bruck an der Leitha, Gmünd (A 10) → Gmünd in Kärnten, Spittal/Millstätter See (A 10) → Spittal an der Drau (Name vor dem Schrägstrich, nur in der Nähe von Gmünd). **Abgewiesen:** Urfahr (A 7) → Leiben (Niederösterreich; die A 7 führt nur durch Oberösterreich), Hochstraß (A 21) → Stössing
(22 km von den sicheren Orten bei einer 8,6 km langen Messstrecke). Bleiben offen: Larzenbach, Prater, Urfahr, Dornach (vier Ortschaften, davon zwei in Oberösterreich), Schön, Hochstraß, Flughafen, Graz Ost, Hummelhof, Wienerstraße, Linz Zentrum, Franzosenhausweg, St. Pölten Nord, Wechselabschnitt (Ortsteile,
Anschlussstellen und Bezeichnungen ohne Gemeinde in den Datensätzen); sie stehen auf der Seite unter „nicht zugeordnet“. Bauwerke (Tunnel, Brücken, Hochstraßen) sind keine Gemeinden und werden nicht geraten.

Die Karte zeigt **nicht den Verlauf** der Messstrecken (Straßenkilometer sind keine Koordinaten) und sagt nicht, ob sie heute in Betrieb sind.

## Mutanten

**Prüffunktionen (neu):** `~/scratch/mut/sc-fix/mut.py` fügt die drei Module zu einer Datei zusammen (`merged.lean`, unverändert 1:1 übersetzt), mutiert je eine Stelle und baut mit einem Lean-Prozess (`-M 4096`, 11 bis 16 s je Mutante): **38 Mutanten der Prüffunktionen und 6 der Daten**
(Überlappung: `<` → `≤`, Richtung negiert, Zeitvergleich vertauscht, Ende des Folgetags, `unlesbar`-Zweig entfernt, Straßenvergleich entfernt, eigene Verordnung gezählt, späterer statt frühester Tag, `teilweise` ignoriert, `strasseUnlesbar` `&&` → `||`; Aufhebungen: `<` → `≤`, Negation, Jahr vertauscht, ‚nahtlos‘ `all` → `any`, `ofBool` → `ja`;
Zählrichtung: `anders < gleich` → `≤`, `und` → `oder`, ohne andere nicht `offen`, eigener Abschnitt nicht mitgezählt, eigene Verordnung mitgezählt, `unlesbar`-Regel entfernt, Zählung ‚keine‘ mitgezählt, Fahrbahn vor Fahrtrichtung; Ermächtigung: `&&` → `||`, `lt` → `le` am Grenztag 26. 3. 2009, Datumsregel entfernt, Konstante 26. → 27. 3. 2009;
Ankündigung: Datumsregel entfernt, ‚anzeigen‘ → `ja`; Kundmachung: `lt` → `le`, Folgetag → Ausgabetag, Tag im Wortlaut → `ja`; Befristung: Negation entfernt; Straße im Titel `contains` → `true`, `einzigeStrasse`, `streckePositiv`, `laengeBerechnet` +1, StVO-Fundstelle 1961). **Ergebnis: 43 von 44 sofort getötet; ein Überlebender (M33 ‚Zählung `keine` einer anderen Verordnung mitgezählt‘, neu entdeckt).**
Dafür gibt es jetzt eine Gegenprobe in `zaehlrichtung_gegenproben` (eine andere Verordnung mit Beginn = Ende auf derselben Straße und Richtung neben einer Gegenzählung); danach ist M33 getötet (`zaehlrichtung_gegenproben`). Der Überlebende des Reviews (`ersatzNahtlos` `all` → `any`, M09) ist getötet, und zwar von `aufhebung_gegenproben` und `aufhebung_mutanten`
(zwei Aufhebungen, nur eine nahtlos, in beiden Reihenfolgen). Wo nur der Gegenprobensatz tötet (die meisten Überlappungs-Mutanten, Grenztage), hat der Bestand nur ein Paar; die Funktion ist dort an der Mustervorlage geprüft. Die Datenmutanten (A 8 nur Berührung, A 8 bei km 41,20, ungelesene 12/2023 auf der A 8,
Kaisermühlentunnel mit § 98a im Eingang, Außerkrafttreten von 273/2021 ‚ganz‘ statt ‚teilweise‘, Italien-Abschnitt von Kollmann gedreht) sind alle von den passenden Sätzen getötet.

**Daten (aus dem ersten Lauf, 24 Handmutanten):** Inkrafttreten +1 Tag, Ausgabe = Inkrafttreten (zwei Varianten), falscher Tag im Wortlaut, Paragraph 98b, StVO-Fundstelle 1969 → 1960, Fassung im Jahr 2100, bildgebend statt bildverarbeitend, ankündigen ↔ anzeigen (beide Richtungen), andere Straße im Titel, Beginn = Ende, genannte Länge 100 m,
Beginn und Ende der Kollmann-Strecke vertauscht, Wien-Abschnitt gedreht, A-8-Strecke verschoben und verkürzt, aufgehobene Verordnung jünger, Tag der Aufhebung −1, eine aufgehobene Verordnung noch im Bestand, Änderung entfernt, eine Verordnung fehlt, Gesetzesnummer doppelt, falscher Teil des BGBl. **Ehrlich gezählt:** Zwei der 24 waren zunächst ungültig oder
äquivalent (Nr. 4 „1961“ blieb `nein`, Nr. 20 Syntaxfehler) und wurden durch gültige ersetzt; die Zahl „24, alle erkannt“ gilt für die zweite Fassung. Mit der Überarbeitung sind einige Sätze entfallen (`einrichtung_wortlaut`, `fassung_*`, `laenge_stimmt`), die Mutanten dazu entfallen mit; die Mutantensätze in der Prüfdatei decken die Stellen im Lean-Modul
ab (Fassung der Daten als Liste, kein zweiter Bau). `tools/mutiere.py` kann getrennte Module nicht, deshalb das lokale Skript (nicht im Repo).

## Annahmen und Grenzen (bitte beachten)

* Der **Tag der Kundmachung** ist der Ausgabetag aus dem BGBl-Kopf (‚BGBl. authentisch‘), nicht das Inkrafttreten des RIS; sonst wäre `inkraft_nach_kundmachung` trivial. Wo er fehlt, wäre er `none` (hier fehlt er nie).
* Alle 45 Verordnungen gelten laut RIS (das RIS führt aufgehobene nicht): Zwei überlappende Strecken sind damit zugleich geltend (`ueberlappung_beide_geltend`), es sei denn, eine nennt ihr Ende selbst (273/2021 nur teilweise, zählt nicht). Eine befristete Geltung, die nicht im Text der Verordnung steht (‚2017-2018‘ im Kurztitel), ist nicht modelliert.
* Richtung: Die Fahrtrichtung geht vor der Richtungsfahrbahn; ‚beide‘ gilt für beide Richtungen. Die Zählung (steigend/fallend) ist aus Beginn und Ende gelesen; die Sätze gelten für Verordnungen mit genau einer Straße in § 1 (42 von 45). Eine nicht gelesene Verordnung auf derselben oder einer unbekannten Straße macht den Satz `offen` (nie `nein`, wo vorher `ja` stand).
* 3 Verordnungen in geänderter Fassung (`geaendertDurch`); ob die Stammfassung dasselbe sagte, ist nicht geprüft.
* Ortsnamen sind die der Verordnung, wörtlich; Gemeinden sind aus den Geodaten zugeordnet, nicht aus dem Text.

## Prüfungen (einzeln, laut Auftrag)

* `lake build AustrianLawLean.Gruppen.SectionControl` (Schema), `…SectionControlDaten`, `…SectionControlPruefung`: 0,7 s, 0,4 s und 12,3 s (zusammen 13,4 s, weit unter 60 s).
* `python3 tools/zitate.py` und `python3 tools/hinweise.py` auf die drei Module: ohne Befund (Zitate: § 98a in drei Fassungen, § 100 in zwei Fassungen, § 11 Abs 1 BGBlG, 273/2021 § 3 im Wortlaut des RIS im Modulkopf).
* `python3 verify/test_gruppen_formal.py`: 126 Tests ok; `python3 verify/test_gesetzesgruppen.py`: 60 ok.
* `python3 tools/gruppen_formal.py --pruefen`: alle sieben Gruppen stimmen; `python3 tools/gruppen_erfasst.py`: 45 Instanzen, 162 Dokumente; `python3 tools/module_erzeugen.py --pruefen`: ok.
* `bash verify/check_sources.sh`: ohne Fehler; `python3 verify/hash_gate.py`: ok.
* Ein Astro-Bau (`npm run bau` in `web/`): 2721 Seiten in 5 s; die Daten der Gruppen frisch aus `tools/gesetzesgruppen.py --daten web/.daten` (`site/build.py --daten` lief nicht, es fehlt das Python-Paket `markdown` auf werk; die übrigen Daten in `web/.daten` stammen vom früheren Lauf); die Seite `gesetze/gruppen/section-control.html` hat die Karte mit dem neuen Text (23 Punkte).
* **Nicht geprüft:** Kein Gate, kein `lake build AustrianLawLean` (Vollbau), kein `verify/check_links.sh`, `check_astro.sh`, keine Negativkontrollen (kein Prüfcode im Sinn von `verify/check_negative.sh` geändert, aber `tools/`-Dateien schon: im PR das Label setzen, wenn gewünscht). Die Seite im Browser ist nicht angesehen.

## Review und Fix

Review: `reviews/2026-12-17-gruppe-section-control-review.md` (Commit `f85f91ed`). Befund → Fix:

| Nr. | Befund | Fix |
|---|---|---|
| 1 | § 98a hat drei Fassungen (Satz 4 seit 25. 5. 2018), Datierung im Kopf, in `stand/` und im Bericht falsch | Kopf nennt `NOR40104586` (26. 3. 2009–24. 5. 2018), `NOR40202088` (25. 5. 2018–27. 12. 2019), `NOR40220070`; `stand/` je Fassung ein Eintrag mit `ausser_kraft` (auch § 100: drei Fassungen); Bericht korrigiert; Zitate geprüft (`zitate.py`) |
| 2 | `nein` für 168/2007 bei § 98a und Ankündigung, obwohl § 98a erst seit 26. 3. 2009 existiert | Konstante `beginn98a`; `ermaechtigung98a` und `ankuendigungWieAbs4` sind davor `offen`; Gegenproben mit Ausgabe 25. 3. und 26. 3. 2009; Satz `vor_beginn_98a` |
| 3 | 278/2022 (‚2. Section Control-…‘) fehlt im Bestand | Titelregel `^(\d+\.\s)?Section Control-Messstreckenverordnung` (NBSP-fest) mit Test (trifft auch den Titel mit NBSP, weist Änderungsverordnung, Typ K und Tirol ab, alle Typ-V-Bund-Titel mit der Wortfolge in der Gruppe, die alte Regel scheitert); 45 Instanzen; in `umfang.json` haben nur diese 45 Titel ‚Section Control‘, keine weitere geltende Verordnung fehlt |
| 4 | Karte: ‚neue Downloads‘ nötig war falsch; falsche Treffer Urfahr→Leiben und Hochstraß→Stössing drohten | Geodaten aus vorhandenen Rohdaten neu erzeugt (andere Gruppen unverändert, verglichen); Zuordnung über Land der Straße, Nähe und Streckenlänge; Urfahr, Hochstraß abgewiesen; Gmünd, Heiligenkreuz, Bruck eindeutig; Tests; Zahlen siehe „Karte“; Behauptung zu ‚Downloads‘ im Bericht entfernt |
| 5 | Außerkrafttreten der Verordnung selbst nicht im Schema (273/2021) | `AusserKraft` und Feld `ausserKraftText` (mit `teilweise`), Erzeuger `sc_ausser_kraft_text` mit Test; Satz `befristung_nach_inkraft`; `endeTag` der Überlappung beachtet ein ganzes Außerkrafttreten |
| 6 | Sätze ohne Rechtswert; `nein` klingt nach Verstoß; Zählrichtung nicht monoton; leer erfüllte Sätze | Sätze entfernt: `fassung_nicht_juenger`, `einrichtung_wortlaut`, `fassung_unveraendert`, `laenge_stimmt` (Theorem); jeder Satz hat seine Art (Rechtssatz/Hinweis/Konsistenz) im Docstring und im Kopf; Überlappung und Zählrichtung sind Hinweise; `zaehlrichtung_einheitlich` meldet nur den Abweichler der Mehrheit und ist `offen` bei nicht gelesenen Verordnungen derselben Straße; Gegenprobe mit zwei Aufhebungen, eine nicht nahtlos (`ersatzNahtlos` gilt für alle) |
| 7 | `doppel_zwei` heißt ‚Doppel‘, `nein` klingt nach Verstoß | umbenannt `ueberlappung`, Docstring ‚überlappt, nicht verboten‘; beide Überlappungen (340 m und 220 m) als Satz |
| 8 | `zaehlrichtung` markiert drei unbeteiligte Verordnungen als `nein` | siehe 6: ein `nein` (33/2018), Gleichstand `offen` |
| 9 | Mutanten der Prüffunktionen fehlen im Bericht; M09 überlebt | siehe „Mutanten“: 38 + 6, M09 getötet, M33 nachgebessert |
| 10 | Stichtag im Kopf von Daten (16. 12.) und Prüfung (17. 12.) verschieden | beide ‚Fassung vom 16. 12. 2026‘ (Stichtag des Erzeugers) |
| 11 | § 100 Abs 5b/5d im Kopf falsch datiert | Kopf nennt die Fassungen und den Wechsel (spätestens 6. 10. 2015) |
| 12 | `SC_KOMPLEX` mit Eigennamen | allgemeines ‚Knoten X‘ (nicht nach ‚Richtungsfahrbahn‘/‚Fahrtrichtung‘); alle 45 Verordnungen unverändert, Test mit künstlichen Knoten |
| 13 | Kaisermühlentunnel: Zahlen aus der Fassung 2018 | im Bericht gesagt (siehe oben), `fassung_unveraendert` entfallen |
| 14 | Doppel A 8: 340 m und 220 m | beide im Satz `ueberlappung_340_und_220` und im Bericht |
| 15 | 24 Handmutanten: 2 ersetzt | im Bericht gesagt |

## Entscheidungen für den Hauptagenten

1. Die fünf Auffälligkeiten sind am BGBl-PDF bestätigt (Fehler im BGBl, nicht im RIS); ob etwas davon nach `site/fehler/` oder an offenesrecht.at geht, ist nicht entschieden und nichts ist gemeldet.
2. Die 8 teilweise erfassten Verordnungen (Rampen, Gegenverkehr) bräuchten ein Schema für Rampenabschnitte; sie sind jetzt ehrlich `offen`.
3. Die 14 offenen Ortsnamen (Anschlussstellen, Stadtteile) ließen sich nur mit anderen Quellen als den Statistik-Austria-Datensätzen zuordnen; nicht geraten.

## Gate (17. 12. 2026)

Nach Fix, Merge von `origin/main` und zwei Nachbesserungen (historische Fassungen von § 98a/§ 100 StVO unter `historisch`; Zitat aus BGBl. II 273/2021 als Umschreibung) grün: alle 19 Prüfungen 0.
