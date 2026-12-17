# Review Gruppe „Section-Control-Messstrecken“ (Branch `gruppe-section-control`, Commit f85f91ed), 17. 12. 2026

Worktree `/home/hsy/p/austrian-law-lean-sc` nur gelesen (`git status` am Ende: sauber). Kein Gate, kein Vollbau, kein npm. Python-Tests laufen grün (`test_gruppen_formal` 123, `test_gesetzesgruppen` 58), `gruppen_formal.py --pruefen`: section-control „stimmt überein“.

Arbeitsdateien (alle außerhalb des Repos):
* `/tmp/claude-1000/sc-rev/all.json`: alle 44 Verordnungen aus dem Zwischenspeicher mit dem Erzeuger neu geparst (Kopf, § 1 bis § 4, Ergebnis)
* `/tmp/claude-1000/sc-rev/bgbl/`: authentische BGBl-PDFs (RIS, `BgblAuth`, 1 Abruf je 1,2 s): II 168/2007, 262/2017, 282/2014, 307/2015, 374/2016, 33/2018, 273/2021, 12/2023, 41/2023, 239/2024, 95/2025, 97/2025
* `/tmp/claude-1000/sc-rev/geo/` (Karte), `/home/hsy/scratch/mut/sc-review/` (Mutation: `merged.lean`, `mut.py`, `mut3.log`)

## Befunde

### Klasse 1 – falsch

**1. § 98a StVO hat drei Fassungen, nicht zwei; die Datierungen im Modulkopf und in `stand/` sind falsch.**
`AustrianLawLean/Gruppen/SectionControl.lean:17–18` („`NOR40104586`, Fassung vom 1. Jänner 2012, ohne den vierten Satz“), `stand/StVO-1960-10011336.json:379` („Fassung bis 2019 ohne Satz 4 in Abs 1: NOR40104586“), Bericht Z. 10 und 17 („im RIS beide Fassungen gelesen“), Z. 120 („§ 98a (beide Fassungen)“).
Beim RIS nachgefragt (`Fassung.FassungVom`, Dokumente gelesen):
* `NOR40104586`: **26. 3. 2009 bis 24. 5. 2018** („zuletzt geändert durch BGBl. I Nr. 16/2009“), Abs 1 ohne Satz 4, Abs 2 „Die dabei gewonnenen Daten …“. „1. 1. 2012“ ist nur das Abrufdatum der Quellzeile in `~/scratch/mut/sc/s98a_alt.txt`, keine Fassung.
* `NOR40202088`: **25. 5. 2018 bis 27. 12. 2019** („zuletzt geändert durch BGBl. I Nr. 29/2018“): **Satz 4 steht schon hier** („Der Einsatz dieser technischen Einrichtungen ist der Landespolizeidirektion … sieben Tage vor seinem Beginn für Zwecke des Abs. 2 erster Satz mitzuteilen.“), Abs 2 neu („Die Behörde, in deren örtlichem Wirkungsbereich die festgelegte Messstrecke endet, hat die nach Abs. 1 ermittelten Daten der Landespolizeidirektion …“). Diese Fassung fehlt im Kopf, in `stand/` und im Bericht.
* `NOR40220070`: ab 28. 12. 2019 (geltend), Abs 1 wie 2018.
Abs 1 Satz 1–3 und Abs 4 sind in allen drei Fassungen wortgleich; die im Kopf zitierten Sätze sind wörtlich richtig (mit dem RIS-Text verglichen). **Vorschlag:** Kopf: „`NOR40104586` (26. 3. 2009 bis 24. 5. 2018), `NOR40202088` (25. 5. 2018 bis 27. 12. 2019, Satz 4 neu), `NOR40220070` (ab 28. 12. 2019)“; `stand/` `historisch` um `NOR40202088` ergänzen, Notiz berichtigen („Satz 4 seit 25. 5. 2018“), die `ausser_kraft`-Tage wie AGENTS.md 3d es für mehrfach zitierte Fassungen verlangt; Hash nachtragen.

**2. `ermaechtigung_98a` und `ankuendigung_abs4` melden für BGBl. II Nr. 168/2007 ein `nein`, obwohl § 98a damals nicht existierte.**
`SectionControlPruefung.lean:119–121` und `:138–140`, `SectionControl.lean:189–192`, `:213–218`; Bericht Z. 69 („§ 98a erscheint in den Verordnungen ab 2009“ / „stand noch nicht in dieser Form“).
Die erste Fassung von § 98a gilt im RIS ab **26. 3. 2009** (BGBl. I Nr. 16/2009). Die Verordnung vom 16. 7. 2007 konnte sich auf § 98a Abs 1 nicht stützen und das „anzuzeigen“ statt „anzukündigen“ (Abs 4) nicht verfehlen: ein Maßstab, den es noch nicht gab. Bei § 100 Abs 5b nennt der Eingang zum Zeitpunkt der Verordnung eine gültige Bestimmung (`NOR40065127`, 1. 7. 2005 bis 25. 3. 2009: „Werden zur Feststellung einer Überschreitung einer ziffernmäßig festgesetzten Höchstgeschwindigkeit automatische Geschwindigkeitsmesssysteme verwendet … gilt die Messstrecke als Ort der Begehung“). Das Ergebnis `nein` ist ein Anachronismus; `offen` (oder „nicht anwendbar“) wäre richtig. Das ist ein echter Satzfehler, kein Kandidat. **Vorschlag:** Beginn der Fassung als Konstante (`98a seit 2009-03-26`), `ermaechtigung98a` und `ankuendigungAbs4` ergeben vor diesem Tag `offen`; Gegenprobe an der Mustervorlage mit `ausgabe := 2009-03-25` / `2009-03-27`. Damit hat § 100 Abs 5b nur noch bei 307/2015 ein `nein` (Kandidat 4 unten, hier belegt).

### Klasse 2 – fehlende Stelle / unehrlicher Ergebnistyp

**3. Der Bestand ist unvollständig: BGBl. II Nr. 278/2022 (Gesetzesnummer `20011962`) fehlt.**
`site/gesetzesgruppen.json:105` (`"titel": "^Section Control-Messstreckenverordnung"`).
„2. Section Control-Messstreckenverordnung A 4 Fischamend-Bruck 2022“ steht in `site/umfang.json` (Typ V, Bund), ist im RIS geltend (Fassung 17. 12. 2026: 4 Dokumente, Inkrafttreten 14. 7. 2022) und beginnt mit „2. “, daher trifft die Regel sie nicht. Wortlaut § 1: „… werden folgende Abschnitte der A 4 Ost Autobahn festgelegt: 1. in Fahrtrichtung Staatsgrenze Ungarn auf der Richtungsfahrbahn Staatsgrenze Ungarn der Abschnitt von km 28,0 bis km 34,93 einschließlich des im Gegenverkehr zu befahrenden Abschnitts der Richtungsfahrbahn Wien zwischen km 28,075 und km 34,820; 2. in Fahrtrichtung Wien auf der Richtungsfahrbahn Wien der Abschnitt von km 34,93 bis 28,12.“, § 3 hebt BGBl. II Nr. 147/2022 auf. Es ist also dieselbe Art Verordnung wie die 44 (kein Doppel mit „Flughafen-Fischamend“, A 4 km 12,0–18,8, das ist eine andere Strecke). Es ist die einzige solche Verordnung in `umfang.json`: Geprüft habe ich alle Titel mit „Section Control“ dort; die RIS-Suche (`BgblAuth`, Titel „Section Control“) liefert 103 BGBl-II-Dokumente (44 in der Gruppe, 25 aufgehobene, Änderungs-/Aufhebungsverordnungen, die „1./2.“-Verordnungen von 2021/2022). Von diesen „1./2.“ ist nur 278/2022 noch geltend (Voestbrücke 279/2022 hebt 12/2023 auf). **Vorschlag:** Regel auf `^(\d\.\s*)?Section Control-Messstreckenverordnung` ändern, der Test für die Regel fehlt ohnehin (AGENTS.md: „die Titelregel der Gruppe hat einen Test, der ohne sie bricht“; `verify/test_gesetzesgruppen.py` hat keinen); Bestand 45, Bericht, Zählsätze (`bestand_zaehlt` 44 → 45) und Karte nachziehen. Der Bericht sagt „alle … Verordnungen“ (Z. 4) und nennt nirgends, wie die Vollständigkeit geprüft wurde.

**4. Der Bericht behauptet, die Karte brauche „neue Downloads“ und ändere „die Geodaten aller Gruppen“. Beides stimmt nicht, 8 der 19 Namen (und 2 der 3 mehrdeutigen) lassen sich mit vorhandenen Daten zuordnen. Zwei der automatisch gefundenen Zuordnungen wären aber falsch.**
Bericht Z. 130 („Entscheidungen“ 2), Z. 85–89; `tools/gesetzesgruppen.py:717–748`, `site/gruppen-geo.json` (`ortschaften` hat nur 20 Namen).
Die Ursache der 19 Nicht-Zuordnungen: `ortschaften`/`frueher` in `site/gruppen-geo.json` enthalten nur die Namen, die beim letzten Lauf (`--ortsnamen`) schon gesammelt waren. Die Rohdaten liegen noch: `~/scratch/strassen-orte/roh/` (ORT_MP, NUTS2, GEM 2011/2014/2026). Ich habe den Lauf der Projektwerkzeuge in einem Scratch-Ordner wiederholt, ohne Download und ohne das Repo zu ändern: `python3 tools/gesetzesgruppen.py --ortsnamen > NAMEN.txt` (628 Namen, mit dem neuen Bestand), dann `tools/gruppen_geo.py … --aus /tmp/claude-1000/sc-rev/geo/neu.json --namen … --ortschaften … --frueher …`. Ergebnis: alle bisherigen Felder (`laender`, `gemeinden`, `ursprung`, …) **gleich**, `ortschaften` 20 → 28 Namen, `frueher` 14 → 15, die Daten **aller anderen sieben Gruppen unverändert** (`alle_daten` mit altem und neuem `Orte` verglichen). Mit dem neuen `neu.json` ordnet das Verfahren 7 Namen zu (`nicht zugeordnet` 47 → 40), darunter zwei **falsche**:

| Name (Verordnung) | neu zugeordnet | Bewertung |
|---|---|---|
| Amras (A 12, 421/2010) | Ortschaft Amras in **Innsbruck** (Tirol), einzige | richtig (A 12 liegt laut Straßenverlauf nur in Tirol) |
| Mayerling (A 21, 232/2026) | Ortschaft Mayerling in **Alland** (NÖ), einzige | richtig |
| Matzleinsdorf (A 1, 272/2017) | Ortschaft in **Zelking-Matzleinsdorf** (NÖ), einzige; Pöchlarn daneben | richtig |
| Bruck, Oberaich (S 6, 154/2015) | **Bruck an der Mur**; Oberaich: frühere Gemeinde/Ortschaft in Bruck an der Mur (3 Kandidaten: Ktn, Stmk, OÖ) | richtig, S 6 endet in Bruck an der Mur; die beiden lösen sich nur gegenseitig (Bruck hat 4 Gemeinden, Oberaich 3 Ortschaften; nur Bruck an der Mur liegt 3 km neben der steirischen Oberaich) |
| Pichl (A 8, 440/2009) | Pichl bei Wels (Kurzform), schon vorher | plausibel; 15 Ortschaften „Pichl“, nur 1 Gemeinde beginnt mit „Pichl “; die A 8 liegt laut Straßenverlauf bei Wels, Sattledt, Steinhaus |
| **Urfahr** (A 7, 12/2023) | Ortschaft **Leiben (NÖ)** | **falsch**: gemeint ist Linz-Urfahr (Stadtteil); A 7 ist laut Straßenverlauf nur in OÖ (Linz, Engerwitzdorf) |
| **Hochstraß** (A 21, 113/2025) | Ortschaft in **Stössing** (NÖ), „bei Alland“ | **zweifelhaft**: 23 km von Alland, die ganze Messstrecke ist 8,6 km lang (km 5,70–14,27); eine Ortschaft 23 km vom anderen Endpunkt kann nicht an der Strecke liegen |
| Dornach (A 7) | 4 Ortschaften (Ktn, 2× OÖ, Stmk) | bleibt mehrdeutig, keine an der A 7: Linz-Dornach (Stadtteil) |

Die Ursache der beiden Fehlgriffe: Die Nähe-Regel (`NAEHE_KM = 30`) und „einzige Ortschaft dieses Namens in ganz Österreich“ genügen nicht. Zwei vorhandene Angaben lösen es: die **Länge der Strecke** (Ende minus Beginn, liegt in jeder lesbaren Instanz vor, höchstens ein paar km Abstand zwischen den genannten Orten, hier 8,6 km für Alland–Hochstraß) und die **Straße → Länder/Gemeinden** aus der Gruppe Straßenverlauf (`web/.daten/gruppen/strassenverlauf.json`: A 7 → Linz, Engerwitzdorf; A 10 → nur Salzburg und Kärnten; A 12 → nur Tirol; A 14 → nur Vorarlberg; A 21 → nur NÖ; A 23 → Wien; S 33 → NÖ).
Die **drei mehrdeutigen**: Heiligenkreuz (A 21, 232/2026) wird eindeutig, sobald Mayerling zugeordnet ist (Alland ↔ Heiligenkreuz NÖ 5,4 km; Heiligenkreuz am Waasen/im Lafnitztal 100 km und mehr entfernt, und A 21 liegt nur in NÖ); `tools/gesetzesgruppen.py:723–734` berechnet `naehe` nur einmal vor dem zweiten Durchgang, ein dritter Durchgang mit den Ergebnissen des zweiten genügt. Gmünd (A 10, 199/2023) und „Spittal/Millstätter See“ (Anschlussstelle, im Namen ein Schrägstrich): die Straße A 10 liegt nur in Salzburg/Kärnten (also Gmünd in Kärnten, nicht Gmünd NÖ); gemeinsam geprüft, gibt es unter den Paaren (Gmünd, Spittal am Pyhrn / an der Drau / am Semmering) nur eines innerhalb von 30 km: Gmünd in Kärnten ↔ Spittal an der Drau (15 km; Gmünd NÖ ist 150 km weg). Bruck: siehe oben.
Nicht aus den Daten zuordenbar: St. Pölten Nord (hat dieselbe Gemeinde wie „Knoten St. Pölten“ in derselben Verordnung, also St. Pölten; das ist ein Namensbestandteil, aber kein Treffer in Ortschaften), Linz Zentrum, Wienerstraße, Hummelhof, Franzosenhausweg (Linz-Stadtteile oder Anschlussstellen; „Linz“ steht in denselben Verordnungen, A 7 liegt nur in Linz/Engerwitzdorf, aber keine Quelle nennt den Stadtteil), Flughafen, Graz Ost, Prater, Wechselabschnitt, Schön, Larzenbach.
**Vorschlag:** Lauf wiederholen (`--ortsnamen`, dann `gruppen_geo.py`; kein Download, die anderen Gruppen ändern sich nicht); Urfahr und Hochstraß mit einer Prüfung „Abstand ≤ Streckenlänge + 3 km“ und der Länderliste der Straße ausschließen; dritten Durchgang für Heiligenkreuz; Gmünd/Spittal gemeinsam lösen. Der Test `verify/test_gesetzesgruppen.py:437` („`assertFalse(… Gmünd … gemeinde)`“, nie zuordnen) hält den alten Zustand fest und ist dann zu ändern.
**Bauwerke (24 Namen in 36 Verordnungen, die Namen ohne Gemeinde haben):** Eine Gemeinde ist aus Straße und Kilometer nicht ableitbar: Das Projekt hat keine Koordinaten der Straßenkilometer, und die Straßenverlauf-Titel nennen Gemeinden ohne km. Aus dem Text allein: Der Name enthält einen Ortsnamen nur bei wenigen (Tunnel **Selzthal** → Gemeinde Selzthal, A 9; Tunnelkette **Pack** → Hirschegg-Pack, A 2; **Herzogberg** → Ortschaft in St. Georgen im Lavanttal, A 2; **Aurach**brücke → Aurach am Hongar/Aurach bei Kitzbühel, mehrdeutig; Kaisermühlen, Plabutsch, Bosruck, Pfänder, Lueg, Donnersberg, Kollmann … stehen nicht in den Ortschaften). Das wären Namensvermutungen, keine Zuordnung; ich würde sie nicht automatisch setzen. Auf Bundesland-Ebene (Zähler je Land, kein Punkt) bestimmt die Länderliste der Straße 8 Verordnungen eindeutig (A 7 Linz → OÖ, A 12 Tirol, A 14 Pfändertunnel → Vorarlberg, A 21 NÖ, A 23 Prater Hochstraße → Wien, S 33 NÖ), die übrigen laufen durch mehrere Länder (A 1, A 2, A 9, A 10) oder haben keine Straßenverlauf-Verordnung in der Gruppe (A 13, A 221, S 3).

**5. `inkraft_nach_kundmachung` und Ausgabetag: Der „Tag der Kundmachung“ stimmt, aber das Schema kennt ein Außerkrafttreten der Verordnung selbst nicht.**
`SectionControl.lean:136–154` (`Verordnung` hat kein Feld dafür), Bericht Z. 100 („befristete Geltung, die nicht im Text der Verordnung steht“).
Ausgabetage gegen die BGBl-PDFs (11 Stück, siehe Kopf): alle 11 stimmen (`ausgabe` und Inkrafttreten; z. B. II 282/2014 „Ausgegeben am 10. November 2014“, 33/2018 „1. März 2018“, 307/2015 „14. Oktober 2015“). Die Aussage, es gebe keine Befristung im Text, stimmt für 273/2021 nicht: § 3 „§ 1 Z 1 lit. a und Z 2 sowie § 2 tritt mit Ablauf des Tages der Kundmachung in Kraft. § 1 Z 1 lit. b tritt mit 25. August 2021 in Kraft; § 1 Z 1 lit. a tritt mit Ablauf des 22. August 2021 außer Kraft.“ Das RIS führt dafür ein einziges Inkrafttreten (26. 6. 2021), `inkraftText` bleibt `none`, die Verordnung ist wegen Rampen/„k 2,745“ ohnehin `abschnitte := none`. Auftrag war „Inkrafttreten, ggf. Außerkrafttreten“. **Vorschlag:** `ausserKraftText : Option Datum` (und Kennzeichen „teilweise“) ins Schema, Erzeuger `tools/gruppen_formal.py` (`sc_inkraft_text`, Z. 2515) für „tritt mit Ablauf des d außer Kraft“ ohne „BGBl.“ davor erweitern; oder im Bericht korrigieren (Bestand der „nicht modellierten“ Fälle: 273/2021).

### Klasse 3 – schwacher Satz / Test

**6. Rechtswert der Sätze (Frage 3).**
| Satz | Rechtswert | Anmerkung |
|---|---|---|
| `bestand_zaehlt` | keiner | Zählsatz (selbst so gekennzeichnet); als Ratsche in Ordnung; 44 → 45 (Befund 3) |
| `inkraft_stimmt` | ja (§ 11 Abs 1 BGBlG) | 44/0/0; nicht zirkulär, `ausgabe` (BgblAuth) und `inkraft` (konsolidiert) sind zwei RIS-Felder, die Verletzung wäre ein RIS-Datenfehler; ein `nein` kann praktisch nur dort auftreten |
| `inkraft_nach_kundmachung` | folgt aus `inkraft_stimmt` | bei den 40 ohne eigenen Tag aus § 11 BGBlG (Folgetag) bereits bewiesen; eigenständig nur bei den 4 mit Tag im Text (seit 3. 9. 2024 etc.) |
| `ermaechtigung_98a` | ja, aber zeitlos | Befund 2; ansonsten sinnvoll (§ 98a Abs 1 Satz 3, Ermächtigung durch Verordnung) |
| `stvo_fundstelle` | Zitierprüfung | zeigt echte BGBl-Fehler (Befund Kandidat 3); kein Recht |
| `fassung_nicht_juenger` | gering | nur Jahre; kann nie `nein` werden (alle 19 `ja`); keine Prüfung, dass die Fassung zur Zeit galt |
| `einrichtung_wortlaut` | keiner | `ja` oder `offen`, nie `nein` (die Funktion kann es nicht); 1 ja / 43 offen |
| `ankuendigung_abs4` | Wortlaut | die Verordnung wiederholt nur das Gesetz; `nein` bei „anzuzeigen“ ist keine Rechtswidrigkeit (und bei 168/2007 anachronistisch, Befund 2) |
| `strasse_im_titel` | keiner | Konsistenz RIS-Kurztitel/Text |
| `strecke_positiv` | trivial | Beginn ≠ Ende |
| `laenge_stimmt` | **leer** | 44 × `offen`; keine Verordnung nennt eine Länge; nur die Gegenproben tragen |
| `zaehlrichtung` | Konsistenz, nützlich | fängt Schreibfehler, nicht Recht; `nein` für 3 unschuldige Verordnungen (Befund 8) |
| `doppel_zwei` | keiner | § 98a verbietet keine Überlappung (Befund 7) |
| `aufhebung_aelter`, `ersatz_nahtlos`, `ersetzt_nicht_im_bestand` | gering | Aufhebung der älteren; „nahtlos“ ist kein Gebot (kann nie `nein` werden); „nicht im Bestand“ ist per Konstruktion erfüllt, weil das RIS aufgehobene Verordnungen nicht führt (nur ein RIS-Fehler könnte es brechen) |
| `fassung_unveraendert` | keiner | `ja` oder `offen` |
Zählsätze im Sinn von AGENTS.md: nur `bestand_zaehlt` (offen gekennzeichnet). **Leer erfüllt:** `laenge_stimmt`; **nie `nein`**: `einrichtung_wortlaut`, `fassung_unveraendert`, `ersatz_nahtlos` (nur Gegenproben). Die Ergebnisse `offen` mischen „nicht gelesen“ und „nicht anwendbar“ (`aufhebung_aelter`: 21 `offen`, weil die Verordnung nichts aufhebt; `stvo_fundstelle`: 25, weil der Eingang keine Fundstelle nennt); `Wertung` hat keinen vierten Wert, im Docstring sollte stehen, was `offen` hier bedeutet.

**7. `doppel_zwei` nennt eine echte Überlappung ein „Doppel“, `nein` klingt nach Verstoß.**
`SectionControlPruefung.lean:164–168`, `SectionControl.lean:351–360`; Bericht Z. 74. § 98a (alle drei Fassungen) sagt nichts über Überlappungen; die Auftragsregel ist eine Erfindung des Projekts. Die Überlappung existiert im Text (siehe Kandidat 1). Der Satz sollte `nein` als „überlappt“ beschreiben (oder eine eigene Stufe), nicht als Verletzung; der Bericht nennt als einziges Maß „340 m“, tatsächlich sind es zwei Überlappungen (siehe Kandidat 1, Befund 14).

**8. `zaehlrichtung` markiert 3 unbeteiligte Verordnungen als `nein`, und `ja` ist nicht monoton bei vollständigeren Daten.**
`SectionControlPruefung.lean:155–157`, `SectionControl.lean:285–293`. (a) 28/2018, 243/2018 und 244/2018 sind `nein`, weil sie gegen den Ausreißer (33/2018) stehen; der Satz bildet keine Mehrheit. Besser: Abweichler von der Mehrheit melden (hier eine). (b) Die Funktion zählt nur die gelesenen Verordnungen; wird eine der 7 ungelesenen (z. B. 278/2026, A 1) später gelesen und weicht ab, wird aus dem `ja` eines anderen ein `nein`, im Gegensatz zu `doppelFrei`, das `unlesbarMit` auf `offen` setzt. `ja` heißt hier „kein bekannter Widerspruch“, kein `ja` im Sinn von `und_mono` („bestimmt bleibt bestimmt“). Vorschlag: gleiche `offen`-Regel wie bei `doppelFrei`, oder im Docstring benennen.

**9. Mutanten der Prüffunktionen fehlen im Bericht (Frage 6).** Siehe Abschnitt Mutation: Die 24 Handmutanten ändern nur Daten, die 6 `…_mutanten`-Sätze nur Daten über Funktionen; von 22 Mutanten der Prüffunktionen überlebt einer (`ersatzNahtlos`: `all` → `any`).

### Klasse 4 – Kleinigkeiten

**10.** `SectionControlDaten.lean:1`: „Fassung vom 16. 12. 2026“; `SectionControlPruefung.lean:6`: „Fassung vom 17. 12. 2026“, derselbe Bestand.

**11.** `SectionControl.lean:25`: „heute steht diese Regel in Abs 5d“: Schon am 6. 10. 2015 (`NOR40175093`, bis 16. 5. 2018) ist Abs 5b etwas anderes (siehe Kandidat 4); 2009 (`NOR40104593`, 26. 3. bis 31. 8. 2009) stand die Regel noch in Abs 5b. Das Datum des Wechsels (spätestens 6. 10. 2015) im Kopf nennen.

**12.** `tools/gruppen_formal.py:2379` (`SC_KOMPLEX`) enthält Eigennamen (`Knotens? (?:Linz|Stockerau|Prater)`): Das ist keine Mustererkennung, sondern eine Liste der heute bekannten Fälle; eine neue Verordnung mit „Knoten X“ und Rampen würde zerlegt statt `none`. Ehrlicher wäre ein allgemeines „Knoten“ (dann bleiben mehr `none`) oder ein Test mit einer künstlichen neuen Rampenverordnung.

**13.** Kaisermühlentunnel (BGBl. II 168/2007): Die Daten haben `1530, 3840`, der authentische BGBl-Text vom 16. 7. 2007 sagt „zwischen km 1,450 und km 3,750“; die Zahlen stammen aus der Fassung nach 32/2018 (RIS), und `fassung_unveraendert` meldet das als `offen`. Im Bericht fehlt, dass sich die Zahlen unterscheiden; die Ausgabe (2007) und Abschnitt (2018) beschreiben verschiedene Rechtslagen.

**14.** Doppel A 8: beide Richtungen überlappen: Suben-Richtung km 41,46–41,80 = 340 m, Voralpenkreuz-Richtung km 41,58–41,80 = 220 m (die Daten halten das als `(41460, 52820), (41580, 52820)` fest); der Bericht und `doppel_ueberlappung_340` nennen nur 340 m.

**15.** Zwei der 24 Handmutanten waren zunächst ungültig oder äquivalent (`~/scratch/mut/sc/mutieren.log`: Nr. 4 „1961“ bleibt `nein`, Nr. 20 Syntaxfehler) und wurden ersetzt; der Bericht sagt nur „24, alle erkannt“. Richtig, aber die Zahl gilt für die zweite Fassung.

## Fehlerkandidaten am authentischen BGBl-PDF (Frage 4)

Alle am PDF des RIS gelesen (`/tmp/claude-1000/sc-rev/bgbl/*.pdf`); **der Erzeuger liest in allen fünf Fällen richtig, das RIS gibt das BGBl richtig wieder; die Fehler stehen im BGBl.**

1. **A 8 Überlappung 282/2014 gegen 374/2016. Kein Fehler im BGBl, im RIS oder im Erzeuger; ein Textbefund ohne Rechtsverstoß.**
   BGBl. II 282/2014 („Ausgegeben am 10. November 2014“): „… wird für beide Fahrtrichtungen jeweils der Abschnitt zwischen km 37,6 und km 41,8 der im Gegenverkehr zu befahrenden Richtungsfahrbahn Voralpenkreuz der A 8 Innkreis Autobahn festgelegt. … § 3. Die Section Control-Messstreckenverordnung Aistersheim-Weibern 2013, BGBl. II Nr. 59/2013, wird aufgehoben.“
   BGBl. II 374/2016 („Ausgegeben am 9. Dezember 2016“): „… werden folgende Abschnitte der im Gegenverkehr zu befahrenden Richtungsfahrbahn Voralpenkreuz der A 8 Innkreisautobahn festgelegt: 1. für die Fahrtrichtung Suben der Abschnitt von km 41,46 bis km 52,82 und 2. für die Fahrtrichtung Voralpenkreuz der Abschnitt von km 52,82 bis 41,58.“ (im PDF fehlt vor „41,58“ das Wort „km“, ein Tippfehler im BGBl; der Erzeuger liest es trotzdem richtig.)
   Überlappung: 340 m (Richtung Suben, km 41,46–41,80) und 220 m (Richtung Voralpenkreuz, km 41,58–41,80). Die Verordnung 374/2016 hat keinen § 3 (keine Aufhebung), die Vorgängerverordnungen von 2014 und 2013 haben ihn. Ob der Verordnungsgeber das so wollte, geht aus dem Text nicht hervor; § 98a verbietet es nicht. Kein Satz-Verstoß, ein Hinweis (Befund 7).
2. **A 2 Tunnel Kollmann, BGBl. II 33/2018. Wahrscheinlich Fehler im BGBl, der schon im Vorgänger steht; RIS und Erzeuger lesen richtig.**
   BGBl. II 33/2018 („Ausgegeben am 1. März 2018“): „… werden folgende Abschnitte der A 2 Süd Autobahn festgelegt: 1. auf der Richtungsfahrbahn Wien für die Fahrtrichtung Italien der Abschnitt von km 272,52 bis km 271,67 und 2. auf der Richtungsfahrbahn Wien für die Fahrtrichtung Wien der Abschnitt von km 272,41 bis km 271,69.“ (Beide fallend: ein Widerspruch, wenn Italien steigende Kilometer heißt, wie bei allen anderen A-2-Verordnungen, z. B. 28/2018 „Fahrtrichtung Italien … von km 321,34 bis km 327,55“.)
   **Dasselbe Muster im aufgehobenen Vorgänger** BGBl. II 262/2017 („Ausgegeben am 22. September 2017“): „1. auf der Richtungsfahrbahn Italien für die Fahrtrichtung Italien der Abschnitt von km 272,65 bis km 271,64 und 2. auf der Richtungsfahrbahn Italien für die Fahrtrichtung Wien der Abschnitt von km 272,53 bis km 271,14.“ Beide Richtungen fallend, die Wien-Abschnitte decken sich fast mit den Italien-Abschnitten, wenn man Beginn und Ende der Italien-Abschnitte vertauscht (271,64–272,65 gegen 272,53–271,14; 271,67–272,52 gegen 272,41–271,69). Das spricht stark für einen Schreibfehler, der 2018 übernommen wurde, bewiesen ist er nur mit der Streckenführung des Tunnels (nicht im Projekt). Alles 4 `nein` der Prüfung folgen daraus (Befund 8).
3. **„BGBl. Nr. 159/1969“ statt 159/1960. Fehler im BGBl.** In allen sechs PDFs wörtlich: „Aufgrund § 98a Abs. 1 StVO 1960, BGBl. Nr. 159/1969, zuletzt geändert durch BGBl. I Nr. …“ (II 273/2021 mit „161/2020“, 12/2023 und 41/2023 „122/2022“, 239/2024, 95/2025 und 97/2025 „52/2024“). Die StVO 1960 ist BGBl. Nr. 159/1960. Die Zahl in den Eingängen wird offenbar von Verordnung zu Verordnung kopiert (die Reihe beginnt mit 273/2021); RIS und Erzeuger stimmen mit dem BGBl überein. Eine Berichtigung im RIS habe ich nicht gefunden (RIS-Suche `BgblAuth` Titel „Section Control“ lieferte 103 Dokumente, keines mit „Berichtigung“ im Titel; nicht erschöpfend, nur die ersten 100 geprüft und die 3 übrigen Titel gelesen).
4. **§ 100 Abs 5b in 307/2015. Fehler im BGBl, bestätigt.** BGBl. II 307/2015 („Ausgegeben am 14. Oktober 2015“): „Aufgrund § 100 Abs. 5b StVO 1960 wird verordnet: § 1. Als Wegstrecke, … mit einem automatischen Geschwindigkeitsmesssystem, … wird der Abschnitt von km 73,05 bis km 67,09 der Richtungsfahrbahn Wien der A 2 Süd Autobahn festgelegt. § 2. Der Beginn und das Ende der Messstrecke sowie der Datenerhebung sind anzuzeigen. § 3. (1) Diese Verordnung tritt mit 16. Oktober 2015 in Kraft. (2) … BGBl. II Nr. 169/2007, in der Fassung … BGBl. II Nr. 429/2008, tritt mit Ablauf des 15. Oktober 2015 außer Kraft.“ Zum Ausgabetag war § 100 die Fassung `NOR40175093` (6. 10. 2015 bis 16. 5. 2018): dort ist **Abs 5b** „Bei mit Messgeräten festgestellten Überschreitungen der auf Autobahnen erlaubten Höchstgeschwindigkeit von 130 km/h können … die Bestimmungen des § 50 VStG mit der Maßgabe angewendet werden, dass 1. … 20 Euro …“ (Organmandat), und die Tatortregel steht in **Abs 5d** („… gilt die Messstrecke als Ort der Begehung der Übertretung“). Eingang, „automatisches Geschwindigkeitsmesssystem“ und „anzuzeigen“ sind aus den Wechselabschnitt-Verordnungen 169/2007 und 429/2008 übernommen (die ebenso lauten; 2007 stimmt es). **Richtig wäre § 98a Abs 1 gewesen**, Satz und Bericht dazu (Kandidat) sind bestätigt. Auswirkung ist rechtlich schwer zu beurteilen (der Inhalt der Verordnung ist eindeutig; ob ein falscher Eingang die Verordnung angreifbar macht, ist keine Frage dieses Reviews).
5. **„anzuzeigen“ statt „anzukündigen“. Alt-Formel, kein Tippfehler.** 168/2007 und 307/2015: „Der Beginn und das Ende der Messstrecke sowie der Datenerhebung sind anzuzeigen.“ (mit „sowie der Datenerhebung“; § 98a Abs 4 sagt „Beginn und Ende der … überwachten Messstrecke sind anzukündigen“). Bei 168/2007 gibt es keinen Abs 4 (Befund 2), nur bei 307/2015 ist es eine Abweichung vom Gesetzeswortlaut, aber keine Rechtsfolge (die Verordnung wiederholt das Gesetz nur). Fehler im BGBl, soweit überhaupt einer.

## Erzeuger-Stichprobe (Frage 2)

Zwölf Verordnungen aus 2007, 2009, 2010, 2014, 2015, 2016, 2017, 2018, 2023, 2026 aus dem Zwischenspeicher gegen die Daten gelesen (Straße, Richtungsfahrbahn, Fahrtrichtung, km, Ausgabetag, Aufhebung, Inkrafttreten): 168/2007, 179/2009, 421/2010, 282/2014, 307/2015, 212/2016, 374/2016, 224/2017, 272/2017, 33/2018, 232/2026, 27/2026 (und 199/2023, 233/2026, 277/2026, 243/2018 am Text); **keine Abweichung**. Zusätzlich für alle 37 gelesenen Verordnungen die Zahlen „x,y“ im Text unabhängig mit einem eigenen Muster gelesen und mit den Meterwerten verglichen: gleich (zwei scheinbare Abweichungen waren mein Muster bei „138,53,“). Ausgabetage: 11 Stück gegen das PDF, alle gleich. Aufhebungen: 25 Fundstellen in 23 Verordnungen aus den Texten nachgezählt: 25 ✓ (305/2015: „in der Fassung 429/2008“ wird zu Recht nicht gezählt; 224/2017 „tritt mit Ablauf des 23.8.2017 außer Kraft“ ✓).
Auffällig: 12/2023 (A 7 Urfahr–Dornach) ist „geändert durch 39/2023“ (Änderungsverordnung, 10. 2. 2023, einen Tag vor… das ist der RIS-Titel „Änderungsverordnung Section Control-Messstreckenverordnung A 7 Urfahr-Dornach 2023“); die Daten sind aus der geänderten Fassung, das Ergebnis `offen` ist richtig.

## Mutation (Frage 6)

**Die 24 Handmutanten des Agenten** (`~/scratch/mut/sc/mutieren.py`, `mutieren2.log`): alle 24 gültigen Mutanten sind getötet (23 von 23 gültig; Nr. 20/22 siehe Befund 15). **Sie verändern nur Daten, nicht die Prüffunktionen** in `SectionControl.lean`. Zwei Beispiele für die Wirkung: Nr. 15 („Haag–Ried verschoben“) wird nur von `doppel_ueberlappung_340` (hart auf die Daten gebaut) erkannt, nicht von `doppel_zwei`.

**Meine Mutanten:** `tools/mutiere.py` kann das Daten-/Prüfmodul nicht, daher habe ich die drei Module zu einer Datei zusammengefügt (`/home/hsy/scratch/mut/sc-review/merged.lean`, 1221 Zeilen, übersetzt in 10 s, unverändert 1:1 aus den drei Modulen) und mit `lake env lean -M 4096` je einen Prozess gebaut (`mut.py`, 24 Mutanten, alle 8–13 s). 22 Mutanten der **Prüffunktionen**, 3 der Daten:

| Mutante | Ergebnis |
|---|---|
| M01 `abschnittUeberlappt`: `<` → `≤` | getötet: `doppel_gegenproben` |
| M02 Richtung negiert | getötet: `doppel_gegenproben` |
| M03 `zeitlichUeberlappt` vertauscht | getötet: `doppel_gegenproben` |
| M04 `endeTag`: Folgetag → d | getötet: `doppel_gegenproben` |
| M05 `doppelFrei`: `unlesbarMit`-Zweig entfernt | getötet: `doppel_gegenproben`, `doppel_zwei` |
| M06 `aelterAls`: `<` → `≤` | getötet: `aufhebung_gegenproben`, `aufhebung_mutanten` |
| M07 `zaehlrichtungStimmt`: `all` → `any` | getötet: `zaehlrichtung`, `zaehlrichtung_gegenproben` |
| M08 `inkraftStimmt`: Folgetag → Ausgabetag | getötet: `inkraft_stimmt`, `muster_gegenproben` |
| **M09 `ersatzNahtlos`: `all` → `any`** | **überlebt** |
| M10 `richtungsname`: Fahrbahn vor Fahrtrichtung | getötet: `zaehlrichtung`, `…_ein_ausreisser`, `…_gegenproben` |
| M11 `ersetztNichtImBestand`: Negation weg | getötet: `aufhebung_gegenproben`, `aufhebung_mutanten`, `ersetzt_nicht_im_bestand` |
| M12 `streckePositiv`: leere Liste erlaubt | getötet: `laenge_gegenproben` |
| M13 `einzigeStrasse`: erste von mehreren | getötet: `bestand_zaehlt`, `doppel_gegenproben` |
| M14 `ermaechtigung98a`: `&&` → `||` | getötet: `grundlage_mutanten`, `muster_gegenproben` |
| M15 `fassungNichtJuenger`: `≤` → `<` | getötet: `fassung_nicht_juenger`, `muster_gegenproben` |
| M16 `laengeBerechnet` +1 | getötet: `laenge_gegenproben` |
| M17 `doppeltMit`: Straßenvergleich entfernt | getötet: `doppel_gegenproben`, `doppel_zwei` |
| M18 `inkraftNachKundmachung`: `lt` → `le` | getötet: `kundmachung_mutanten`, `muster_gegenproben` |
| X01 `unlesbarMit`: Straßenprüfung → `true` | getötet: `doppel_gegenproben`, `doppel_zwei` |
| X02 `zaehlrichtungStimmt`: Zählung `keine` mitgezählt | getötet: `zaehlrichtung_gegenproben` |
| X03 `laengeStimmt`: ohne genannte Länge → `ja` | getötet: `laenge_gegenproben`, `laenge_stimmt` |
| X04 `ersatzNahtlos`: keine Tage → `ja` | getötet: `aufhebung_gegenproben`, `ersatz_nahtlos` |
| D01 Daten: A 8 282/2014 endet bei km 41,46 (nur Berührung) | getötet: `doppel_mutanten`, `doppel_ueberlappung_340`, `doppel_zwei` |
| D02 Daten: A 8 282/2014 endet bei km 41,20 | getötet: dieselben drei |
| D03 Daten: ungelesene 12/2023 liegt auf A 8 statt A 7 | getötet: `doppel_zwei`, `strasse_im_titel` |
| D04 Daten: Kollmann Wien-Abschnitt auch vertauscht | getötet: `zaehlrichtung`, `zaehlrichtung_ein_ausreisser` |
(D05, „Ausgabe nach Inkrafttreten“, hat meine Zeichenkette dreimal getroffen; nicht gebaut, in `kundmachung_mutanten` im Projekt aber schon abgedeckt.)
**Einzige Lücke: `ersatzNahtlos` mit `all` statt `any`** (M09). Alle 25 Aufhebungen im Bestand haben höchstens einen Tag, und die Gegenproben (`aufhebung_gegenproben`, `SectionControlPruefung.lean:251–272`) haben nie zwei Aufhebungen mit Tag, von denen eine nahtlos ist und eine nicht. Vorschlag: eine Gegenprobe `ersatzNahtlos { muster with ersetzt := [⟨…, some ⟨2020,1,10⟩⟩, ⟨…, some ⟨2020,1,5⟩⟩] } = nein`.
Bei M01 bis M04 und M13 tötet nur der Gegenprobensatz, nicht der Satz über die echten Daten; das ist hier unbedenklich (die Daten haben nur ein Paar), die echten Sätze binden die Funktion nicht stark.

## Nicht geprüft

* Die BGBl-PDFs der übrigen 32 Verordnungen (nur 11 + 262/2017; die Texte im RIS stimmen mit den 12 PDFs überein, bei 168/2007 abgesehen von der geänderten Fassung, Befund 13).
* Die Streckenführung des Tunnels Kollmann (km-Angaben) und ob Verordnungen weiterhin tatsächlich in Betrieb sind.
* Ob eine falsche Rechtsgrundlage im Eingang (307/2015) rechtliche Folgen hat; keine Rechtsauskunft.
* Das Datum, ab dem § 100 Abs 5d die Tatortregel trägt (zwischen 1. 9. 2009 und 6. 10. 2015 nicht eingegrenzt); der Wortlaut der Fassungen dazwischen.
* Ob unter den 103 BGBl-II-Dokumenten außer 278/2022 weitere geltende Verordnungen fehlen: Die konsolidierte RIS-Suche lieferte 28 verschiedene Gesetzesnummern auf der ersten Seite (100 von 162 Treffern), die zweite Seite habe ich nicht gelesen.
* Astro-Bau und Aussehen der Karte (nicht gebaut, kein Browser); die Gültigkeit von Pichl bei Wels als Ort der A 8 km 21–28 (plausibel, nicht belegt).
* `hash_gate`, `check_sources.sh`, Lean-Build des ganzen Projekts (laut Auftrag nicht).

Urteil: **Daten und Erzeuger sind sauber (12 PDF-Proben, 37 Abschnittslesungen unabhängig nachgerechnet, kein Lesefehler), die fünf Kandidaten sind echt, aber alle fünf stehen im BGBl und nicht im RIS oder im Erzeuger; nicht in Ordnung sind die Rechtsgrundlage-Datierungen (§ 98a hat drei Fassungen, die erste gilt erst seit 26. 3. 2009: Befund 1 und 2, ein Satz meldet für 2007 ein `nein` über eine Norm, die es nicht gab), der Bestand (278/2022 fehlt, Befund 3) und die Karte (8 von 19 Namen lassen sich mit vorhandenen Daten zuordnen, ohne Download; Urfahr und Hochstraß dürfen so nicht übernommen werden, Befund 4). Der Satzteil ist ehrlich gekennzeichnet, aber nur ein Teil der Sätze hat Rechtswert (Befund 6); die Mutation ist bis auf eine Lücke (`ersatzNahtlos`) dicht. Nach Befund 1 bis 4 (und der Gegenprobe zu M09) zum Zusammenführen geeignet.**
