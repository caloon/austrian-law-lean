# Pilot „Kleine Vorschriften formal erfassen“: Bericht (16. 12. 2026)

Branch `gruppen-pilot` (Worktree `austrian-law-lean-gp`), lokal committet, nicht gepusht. Zwei Gruppen als starres Schema mit
Instanzen: `bundesrechnungsabschluesse` (29 Gesetze) und `akademische-grade` (90 Verordnungen).

## Aufbau (und eine Abweichung vom Prompt)

Je Gruppe **drei** Lean-Dateien statt zwei, weil die erzeugten Daten das Schema brauchen und die Sätze die Daten:

| Datei | Inhalt | Von Hand? |
|---|---|---|
| `Gruppen/Fundstelle.lean` | `Bgbl` (Teil, Nummer, Jahr), gemeinsam | ja |
| `Gruppen/<Name>.lean` | Schema, Belege (wörtliche RIS-Zitate der Rechtsgrundlage), Prüffunktionen | ja |
| `Gruppen/<Name>Daten.lean` | die Instanzen | nein, erzeugt von `tools/gruppen_formal.py` |
| `Gruppen/<Name>Pruefung.lean` | Sätze über die ganze Liste, Gegenproben | ja |

Erzeuger `tools/gruppen_formal.py` (571 Zeilen): nutzt Gruppendefinition (`site/gesetzesgruppen.json`) und Zwischenspeicher,
höchstens 1 RIS-Abfrage je Sekunde, Option `--pruefen` (im Speicher erzeugen, mit Datei vergleichen, Exit 1 bei Abweichung,
Exit 2 bei unvollständigem Zwischenspeicher, offline). Felder, die kein Muster sicher trifft, werden `none` bzw. `offen`
und im Lauf aufgelistet, nie geraten. Tests: `verify/test_gruppen_formal.py`, 22 Tests mit echten RIS-Textproben.

## Gruppe 1: Genehmigung des Bundesrechnungsabschlusses

Rechtsgrundlage (wörtlich zitiert, `NOR`-Nummern im Modulkopf): Art. 121 Abs 2 B-VG (Rechnungshof verfasst und legt vor),
§ 9 Abs 1 RHG 1948 (Vorlage bis 30. Juni des folgenden Finanzjahres), § 4 BHG 2013 (Finanzjahr = Kalenderjahr),
Art. 49 Abs 1 B-VG (Inkrafttreten mit Ablauf des Kundmachungstages). Nicht gefunden: eine Norm, die die Genehmigung durch Gesetz ausdrücklich
vorschreibt (§ 119 BHG regelt sie nicht); die Gesetze selbst sagen „wird die Genehmigung erteilt“.

* **Instanzen:** 29 (Finanzjahre 1993, 1998 bis 2025). Alle mit Jahr, Fundstelle, Inkrafttreten, Gesetzesnummer, NOR.
  **24 vollständig** (zusätzlich Ausgabedatum des BGBl und Nationalratsbeschluss, ab 2004), **5 teilweise** (1993, 1998 bis 2001: Ausgabe- und
  Beschlussdatum stehen für Teil I vor 2004 nicht im RIS-Datensatz, daher `none`, nicht geraten).
* **Sätze** (alle `decide`, kein `native_decide`):
  * `lueckenlos_1993_bis_2025`: Für jedes Finanzjahr von 1993 bis 2025 gibt es genau eine Genehmigung, außer in den **eigens eingetragenen
    Lücken** (`luecken`, mit Grund), und dort keine. `luecken_genau_diese`: Die Jahre ohne Genehmigung sind genau 1994 bis 1997 (sichtbar gemacht,
    nicht wegdefiniert; die Lücken stehen ausdrücklich in der Liste und nicht im Prüfer). `lueckenlos_schlaegt_an`: Ein doppeltes Jahr, ein entferntes Jahr
    und eine eingetragene Lücke, für die es doch eine Genehmigung gibt, machen den Satz falsch.
  * `jedes_jahr_hoechstens_einmal`: keine Doppelten.
  * `alle_im_bereich`, `inkraft_nach_jahresende`: jede Genehmigung tritt nach dem Ende ihres Finanzjahres in Kraft.
  * `ausgabe_nach_jahresende`, `inkraft_folgetag_der_ausgabe`, `beschluss_vor_ausgabe`: je 24 erfüllt, 0 verletzt, 5 offen.
  * `abstand_beobachtet`, `abstand_grenzen_erreicht`: Abstand Inkrafttreten zu Jahresende 9 bis 22 Monate; Minimum 9 (2023, BGBl. I Nr. 141/2024), Maximum 22 (2005, BGBl. I Nr. 69/2007).
  * `inkraft_aufsteigend`, `pruefungen_erreichen_jeden_ausgang` (Muster mit allen drei Ausgängen).
* **Funde:** Lücke 1994 bis 1997 (4 Jahre, Grund „nicht geprüft“: ob es die Gesetze nie gab, sie nicht im RIS stehen oder ob der
  Bestand anders gebildet ist, ist offen). Keine Doppelten. Keine Verletzung. Kein Kandidat für `site/fehler/`.
* **Bauzeit:** Schema 0,9 s, Daten 0,9 s, Sätze 1,6 s (jeweils `lake build` des einzelnen Moduls inkl. Prozessstart).

## Gruppe 2: Akademische Grade von Universitätslehrgängen

Rechtsgrundlage (wörtlich im Modulkopf): § 26 Abs 1 UniStG in der Fassung bis 31. 8. 2001 (`NOR12128762`) und ab 1. 9. 2001
(`NOR40022708`), § 79a Abs 1 UniStG (`NOR40022743`), § 78 UniStG (`NOR12127938`), § 3 Abs 4 DUK-G (`NOR12127612`). Die Fassung, die
am Inkrafttreten der Verordnung galt, wird je Verordnung aus dem RIS (`Fassung.FassungVom`) geholt; der Ingress nennt das Stammgesetz selbst.

* **Instanzen:** 90 (BGBl. II 2000: 15, 2001: 15, 2002: 6, 2003: 30, 2004: 17, 2005: 1). Pflichtfelder in allen 90: Fundstelle,
  Inkrafttreten (stimmt mit dem Wortlaut „tritt mit … in Kraft“, `inkraft_stimmt` 90 ja), Grad (Wortlaut), Gesetzesnummer, NOR, Rechtsgrundlagen. **78 vollständig**
  (außer Umfang); **12 teilweise**: Einrichtung nicht eindeutig in 5 (`20000357`, `20000732`, `20000736`, `20001370`, `20001371`),
  Lehrgang nicht gelesen in 6 (`20000500`, `20001403`, `20001867`, `20001873`, `20002549`, `20002569`), Abkürzung fehlt in 1 (`20003961`).
  **Umfang: in allen 90 `none`**, keine Verordnung nennt ihn. Ersetzte Verordnungen: 4 (`20001803`, `20002103`, `20002411`, `20002564`).
* **Sätze:**
  * `grundlagen_ergebnis`: 89 ja, 1 nein, 0 offen (`grundlage_fehlt`: genau `20004112`).
  * `grad_ergebnis`: 34 ja, 3 nein, 53 offen (`grad_verletzt`: `20001403`, `20002551`, `20002561`). Die 53 `offen` sind Mastergrade nach § 26 Abs 1
    idF ab 1. 9. 2001 („international gebräuchlich“, unbestimmter Rechtsbegriff, nie `ja`).
  * `pruefung_ergebnis`: 34 ja, 4 nein, 52 offen (`pruefung_verletzt`: die drei und `20004112`).
  * `umfang_ueberall_offen`: 90 offen; die Gesamtprüfung mit Umfang ist 0 ja, 4 nein, 86 offen.
  * `inkraft_stimmt`, `ersetzungen_stimmen` (vier Ersetzungen, letzter Tag = Vortag des Inkrafttretens, ersetzte nicht mehr im Bestand),
    `fundstellen_eindeutig`, `nach_fundstelle_geordnet`, `alle_in_kraft`.
  * `pruefungen_erreichen_jeden_ausgang`, `ersetzung_schlaegt_an`: Muster erreichen jeden Ausgang, auch `offen` und die Grenzen (30./31. 8. 2003).
* **Verletzte Prüfungen, Kandidaten für `site/fehler/`** (benannt, **nicht angelegt**, keine gesicherten Funde):
  1. `20001403`, BGBl. II Nr. 248/2001, Inkrafttreten 1. 9. 2001: „Master of Advanced Studies (Medizinische Physik)“ nach § 26 Abs 1 UniStG.
     Die Fassung ab 1. 9. 2001 nennt den MAS dort nicht mehr (der Ingress zitiert noch die Fassung BGBl. I Nr. 142/2000). Möglicherweise trägt das
     Übergangsrecht in § 79a Abs 2 UniStG, das der Ingress nicht zitiert (nicht modelliert).
  2. `20002551`, BGBl. II Nr. 123/2003, und 3. `20002561`, BGBl. II Nr. 138/2003: „Master of Advanced Studies“ ohne den Klammerzusatz, den § 79a Abs 1 UniStG
     verlangt. Vorsicht: Beide Verordnungen sind später durch BGBl. II Nr. 539/2003 geändert worden; das RIS führt den geltenden Text, nicht die Erstfassung.
  4. `20004112`, BGBl. II Nr. 145/2005, Inkrafttreten 1. 6. 2005: „Master of Arts“ nach § 26 Abs 1 UniStG, den es am Inkrafttreten nicht mehr gab
     (§ 26 galt bis 31. 12. 2003). Der Ingress zitiert eine Bestimmung, die schon aufgehoben war.
* **Weiteres:** In BGBl. II Nr. 186/2003 § 1 fehlt die schließende Klammer im Grad („Master of Advanced Studies (Sicherheit, Umwelt- und Arbeitsmedizin“); der Titel ist richtig. Der Erzeuger behandelt es als MAS mit Zusatz. Ein Tippfehler im RIS-Text, kein Befund über die Rechtslage.
* **Bauzeit:** Schema 1,5 s, Daten 1,7 s, Sätze 5,7 s (gesamt je Modul inkl. Prozessstart, Ziel unter 60 s erreicht). `decide` über 90 Einträge mit Zeichenketten kostet im Satzmodul rund 4 s.

## Gegenproben (Mutanten)

Je Gruppe drei Mutanten an den erzeugten Daten (von Hand, danach zurückgesetzt, `--pruefen` wieder Exit 0), jeder lässt das Satzmodul scheitern:
RA: Jahr 2002 → 2001 (Doppelt und Lücke); Inkrafttreten auf 2002 (vor Jahresende); Ausgabe nach Inkrafttreten.
AG: Gradart MAS → Mastergrad; Inkrafttreten verschoben; Fundstelle doppelt. Das Werkzeug `mutiere.py` wurde nicht benutzt (CPU-Last).

## Geprüft (je einzeln, ohne Gate und Vollbau)

* `lake build` der sieben Module einzeln: grün, keine Warnungen. Kein `sorry`, `axiom`, `native_decide`, `#exit`, `implemented_by` (per `grep` geprüft).
* `python3 tools/zitate.py` auf den Gruppen-Modulen: OK. `python3 tools/hinweise.py`: 0 Fehler, 0 Hinweise.
* `python3 verify/test_gruppen_formal.py`: 22 Tests OK. `python3 tools/gruppen_formal.py --pruefen`: Exit 0 (beide Dateien wie erzeugt).
* `python3 tools/module_erzeugen.py --pruefen`: OK (vier neue Modultabellen-Zeilen).
* `bash verify/check_sources.sh`: bis auf die **Hash-Kennzahl** grün (siehe unten).
* Nicht gelaufen: Gate, `--schnell`-Gate, Vollbau, `tools/mutiere.py`, Seitenbau.

## Entscheidungen und Gate (Hauptagent, 16. 12. 2026)

* Harald: Hash-Obergrenze auf 273 (die fünf Normen der aufgehobenen Gesetze haben keine Gesamtfassung); `gruppen_formal.py --pruefen`
  läuft in `check_sources.sh` (Schritt 17, nur mit `.ris-cache`), die erzeugten `Gruppen/*Daten.lean` sind von der Fassungsprüfung ausgenommen.
* Erstes Gate rot nur in `ris` (`test_stand_json_konsistent`: § 26 UniStG zweimal). Harald: enge Ausnahme für historische Fassungen
  derselben Bestimmung (verschiedene Dokumentnummer, je eigenes `ausser_kraft`), Regel in AGENTS.md 3d.
* Volles Gate danach grün: build=0 src=0 ax=0 ris=0 richtlinien=0 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=0 golden=0
  karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0.
* Die Fehlerkandidaten der akademischen Grade werden vor einer Fehlerseite gegen die damals geltende Fassung geprüft.

## Zur Entscheidung des Hauptagenten

1. **Hash-Ratchet:** `verify/hash_gate.py` meldet 273 Normen ohne Hash bei höchstens 268 erlaubten. Die fünf neuen Normen ohne Hash sind UniStG § 26 (zwei Fassungen), § 78, § 79a
   und DUK-G § 3: Das UniStG und das DUK-G sind aufgehoben, das RIS liefert keine Gesamtfassung (HTTP 404), `ris.py stand --hash-nachtragen` kann keinen Hash bilden. Sie stehen mit
   `ausser_kraft` im Stand. Entweder die Obergrenze in `verify/hash_bestand.json` bewusst auf 273 setzen, oder die fünf Einträge streichen. Ich habe den Bestand nicht angefasst.
2. **Änderung an `verify/check_sources.sh`:** Die Prüfung „zitierte Fassung … fehlt in stand/“ überspringt die erzeugten Dateien `Gruppen/*Daten.lean`.
   Sonst müsste jede der 119 Instanz-Verordnungen einzeln in den Stand (der Prompt verbietet das), denn jede trägt ihre NOR. Das ist die einzige Änderung an bestehender Infrastruktur.
3. **Stand:** Neu `stand/RHG-10000217.json`, `stand/BHG-2013-20006632.json` (mit Hash), `stand/UniStG-10010060.json`, `stand/DUK-G-10009941.json` (ohne Hash, außer Kraft);
   in `stand/B-VG-10000138.json` nur `dateien` von Art. 49 und Art. 121 ergänzt. Eingetragen sind nur die Rechtsgrundlagen, **nicht** die Instanzen. `tools/integrieren.py --eintraege`
   konnte die Zeile „Fassung:“ nicht lesen (mehrere Gesetze in einem Absatz): Ich habe `stand_mergen` aus demselben Werkzeug direkt aufgerufen.
4. **Judikatur** zu den Kernnormen nicht abgefragt.

## Abdeckung der Gruppen zählen (Vorschlag)

Die Instanzen nicht einzeln in `stand/` aufnehmen. Statt dessen je Gruppe ein Eintrag im Stand mit Zähler: `instanzen` (Zahl in der Gruppe laut RIS),
`erfasst` (Zahl in `…Daten.lean`), `vollstaendig` (alle Pflichtfelder gesichert), `geprueft` (mit mindestens einem Satz über die Liste). Der Gate-Befehl
`gruppen_formal.py --pruefen` belegt `erfasst` offline. Die Seite „Kleine Vorschriften“ zeigt dann je Gruppe „29 von 29 erfasst, 24 vollständig, 4 Lücken“ statt Einzelzeilen.
Website-Spalten (Fundstelle, Prüfergebnis je Instanz als ja/nein/offen in Grün/Rot/Ocker) sind als Folgearbeit offen, nicht umgesetzt.

## Aufwand je weitere Gruppe

Erzeuger und Tests tragen: Quelle, Zwischenspeicher, Lean-Ausgabe, `--pruefen`. Je neue Gruppe: Schema und Belege von Hand (etwa 150 Zeilen), Muster im Erzeuger
(etwa 100 bis 200 Zeilen plus Tests mit echten Textproben), Satzmodul (etwa 100 Zeilen), Gegenproben. Grob **ein halber bis ein Tag** je Gruppe mit Textmustern (wie Grade),
**ein bis zwei Stunden** je Gruppe mit Titeln als einzigem Inhalt (wie Rechnungsabschlüsse). Der größte Aufwand liegt nicht im Code, sondern im Finden der Rechtsgrundlage und in der Frage, was der Satz wirklich prüft.

## Vorschlag für die übrigen 9 Gruppen

| Gruppe | Wert | Schema und Sätze |
|---|---|---|
| `kaufkraftausgleichszulagen` | hoch, billig | Monat, Land/Dienstort, Hundertsatz (Tabellenkopf); Sätze: jeder Monat genau einmal, Lücken sichtbar, Hundertsätze im Bereich, Inkrafttreten gleich Monatsanfang. Zahlen stehen im Text; Erzeuger muss die Tabelle lesen. |
| `scheidemuenzen` | mittel, billig | Nennwert, Münzmetall, Auflage, Jahr; Sätze: Nennwert in der Schillingreihe, Gewicht und Feingehalt gegen das Scheidemünzengesetz 1988. |
| `section-control` | mittel | Autobahn, Von/Bis-km, Länge, Geschwindigkeit; Sätze: Länge positiv, km von kleiner als bis, Geschwindigkeit zulässig, keine Überlappung je Straße. |
| `strassenverlauf` | mittel, aufwendig | Straße, Abschnitt, Gemeinden; Verlauf ist Prosa. Nur Metadaten (Straße, Abschnitt, Fundstelle) sauber erfassbar; Sätze schwach. Mit `section-control` und Straßenkarte zusammen. |
| `notare` | mittel | Sprengel, Stelle, Art (errichten, verlegen, auflassen); Sätze: Stellenzahl je Sprengel nie negativ, Reihenfolge. Hängt an Gruppenseite mit Österreich-Karte (siehe Seiten-Gruppierung). |
| `vfgh-kundmachungen` | mittel | Geschäftszahl, Norm, Art des Ausspruchs, Frist; Sätze: Frist höchstens 18 Monate (Art. 140 B-VG), Geschäftszahl und Kundmachungsdatum geordnet. Braucht Fristregel aus dem B-VG. |
| `adr-kundmachungen` | niedrig | Sondervereinbarung, Staaten, Datum, Widerruf; Sätze: Widerruf nach Abschluss. Kleiner Bestand. |
| `embleme` | niedrig | Organisation, Abkürzung, Datum; Sätze: Abkürzung eindeutig. Sehr kleiner Gewinn. |
| `gemeindewappen-noe` | niedrig | Gemeinde, Wappen, Farben; Landesrecht, Gemeinde gegen Gemeindeliste, Sätze: jede Gemeinde höchstens ein aktuelles Wappen. Karte vorhanden. |

Reihenfolge: `kaufkraftausgleichszulagen`, `scheidemuenzen`, `section-control`, dann `vfgh-kundmachungen`; die übrigen erst, wenn die Website-Spalten stehen.

## Nicht geprüft und nicht modelliert

* **Rechnungsabschlüsse:** Grund der Lücke 1994 bis 1997; Vorlagefrist 30. Juni (die Daten enthalten die Vorlage durch den Rechnungshof nicht); Finanzjahr vor 2013 (BHG 2013 gilt erst ab 2013;
  davor galt anderes Haushaltsrecht); Ausgabe- und Beschlussdatum vor 2004 nicht im RIS-Datensatz; Beschlussdatum des Bundesrats, Beschlussmehrheit.
* **Akademische Grade:** Mindestumfang (kein Umfang in den Verordnungen, daher überall offen); ob die vom Ingress zitierte Fassung die zuletzt vor der Verordnung kundgemachte war; die Änderung durch
  BGBl. II Nr. 539/2003 und der Übergang nach § 79a Abs 2 UniStG; Studienpläne, Zulassung, „international gebräuchlich“ (bleibt `offen`); Datum der Verleihung.
* **Werkzeug:** `--pruefen` braucht den Zwischenspeicher `.ris-cache/` (nicht im Repo, wird dort nicht eingecheckt); ohne ihn Exit 2, nicht grün. Das Gate sollte es daher nicht ohne Zwischenspeicher aufrufen.
  BgblAuth-Abfrage (Ausgabedatum) geht nur ab 2004 und nur für Teil I; `BgblAlt` ignoriert Suchparameter und wird nicht benutzt.
