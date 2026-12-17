# Gruppe „Markt- und Stadterhebungen“ formal erfasst: Bericht (17. 12. 2026)

Branch `gruppe-markt-stadt` (Worktree `austrian-law-lean-ms`), lokal committet, nicht gepusht. Gruppe `markt-stadterhebung` (Typ V, Länder): **66 Rechtsakte**
der Länder Burgenland (54), Salzburg (10), Tirol (1) und Vorarlberg (1), mit denen eine Gemeinde die Bezeichnung ‚Marktgemeinde‘ oder ‚Stadtgemeinde‘ (Salzburg: ‚Markt‘, ‚Stadt‘) erhält.
Die Instanzen verleihen zusammen 87 Bezeichnungen (die beiden Weiterverleihungen vom 24. 1. 1973 betreffen viele Gemeinden in einem Rechtsakt). Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen, siehe „Prüfungen“.
Issue #1143 ist nicht geändert.

## Was die Gruppe ist

Rechtsgrundlage sind die Gemeindeordnungen der Länder; wörtlich belegt (Kopf von `MarktStadt.lean`, mit Dokumentnummern des RIS, Stichtag 16. 12. 2026):

* **Burgenland:** § 3 Bgld. Gemeindeordnung 2003 (`LBG40004107`, in Kraft seit 13. 8. 2003): Abs 1 die Landesregierung kann durch Verordnung das Recht zur Führung der Bezeichnung ‚Marktgemeinde‘ verleihen, Abs 2 ‚Stadtgemeinde‘.
* **Salzburg:** § 2 Abs 2 Salzburger Gemeindeordnung 2019 (`LSB40023417`, seit 1. 1. 2020): Markt durch Verordnung der Landesregierung, Stadt durch Landesgesetz.
* **Tirol:** § 10 Abs 2 Tiroler Gemeindeordnung 2001 (`LTI40046668`, Fassung ab 1. 1. 2022): Marktgemeinde durch Verordnung, Stadtgemeinde durch Landesgesetz.
* **Vorarlberg:** § 13 Gemeindegesetz (`LVB40000617`, Fassung seit 31. 12. 1965): Stadt (Abs 1) und Marktgemeinde (Abs 2), beide durch Verordnung der Landesregierung.
* **Inkrafttreten (Folgetag der Kundmachung, wo der Wortlaut nichts anderes sagt):** Art 35 Abs 2 Bgld. L-VG (`LBG40015243`, ab 18. 12. 2013), § 9 Sbg. Landes-Verlautbarungsgesetz (`LSB40006566`, ab 1. 4. 2005),
  § 17 Abs 1 Tiroler Landes-Verlautbarungsgesetz 2021 (`LTI40046653`, ab 1. 1. 2022), § 9 Vorarlberger Kundmachungsgesetz (`LVB40000476`, ab 1. 1. 2015).

Im RIS steht von jeder Norm **nur die heutige Fassung**. Die Burgenländische Gemeindeordnung 1965 (LGBl. Nr. 37/1965; nach ihr ergingen die meisten Verordnungen), die Salzburger Gemeindeordnungen 1976 und 1994 und die Tiroler Fassungen
vor 2022 stehen nicht im RIS: Die Rechtssätze sind dort **`offen`**, nie `nein`. Die Verordnungen selbst stehen nicht einzeln unter `stand/`; neu unter `stand/` sind die Normen, auf die sich die Gruppe stützt (siehe „Aufbau“).

## Aufbau

* `AustrianLawLean/Gruppen/MarktStadt.lean`: Schema (`Land`, `Stufe`, `AktArt`, `LgblRef`, `Ordnung`, `InkraftText`, `Grundlage`, `Verleihung`, `Rechtsakt`), Belege im Kopf, Prüffunktionen; baut in unter 1 s.
* `AustrianLawLean/Gruppen/MarktStadtDaten.lean`: 66 Instanzen, **erzeugt** von `tools/gruppen_formal.py --gruppe markt-stadterhebung` (nicht von Hand); baut in unter 1 s.
* `AustrianLawLean/Gruppen/MarktStadtPruefung.lean`: 29 Theoreme mit `decide +kernel`: 15 Sätze über die ganze Liste (Bestand, Rechtssätze, Hinweise, Konsistenz) und 14 Gegenproben (je Prüfung `ja`, `nein`, `offen`; dazu die Beginndaten der Fassungen für alle vier Länder). Baut in 13 bis 18 s.
* `tools/gruppen_formal.py`: neuer Abschnitt „Markt- und Stadterhebungen“ (Eingang, Inkrafttreten, Verleihungen, Kundmachung, `ms`, `markt_stadt_lean`) und zwei Abfragen in `Quelle`: `bloecke` (Absätze der RIS-Seite des Rechtsakts) und `lgbl_kundmachung` (Ausgabetag aus RIS-App `Lgbl`/`LgblAuth`). `--pruefen` deckt die Gruppe ab.
* `tools/gesetzesgruppen.py`, `site/gesetzesgruppen.json`, `web/…`, `site/style.css`: Gruppenseite mit Karte (siehe „Karte“).
* `verify/test_gruppen_formal.py`: 11 neue Tests mit echten Wortlauten (insgesamt 137), `verify/test_gesetzesgruppen.py`: 4 neue Tests (insgesamt 64).
* `stand/`: neue Dateien `Bgld-GemO-2003-20000221.json`, `Sbg-GdO-2019-20001240.json`, `TGO-2001-20000101.json`, `Vbg-GG-20000047.json`, `Sbg-L-VerlautG-20000379.json`, `T-L-VerlautG-2021-20000888.json`, `Vbg-KundmG-20000033.json` und
  ein neuer Eintrag Art 35 in `Bgld-L-VG-10000141.json` (je eine Norm mit Hash, Stand 18. 12. 2026). Historische Fassungen gibt es nicht (das RIS führt nur die heutige); die Gesetzesnummer des Bgld. L-VG (`10000141`) ist gegen den RIS-Bestand geprüft.

## Instanzen (66)

Eine Instanz ist ein Rechtsakt: Land, Art, Fundstelle im LGBl, Tag der Erlassung (laut Titel), **Tag der Kundmachung (Ausgabetag des LGBl, nicht das Inkrafttreten im RIS)**, Inkrafttreten (RIS und Wortlaut), Gemeinde(n) mit Stufe und Bezeichnung, Rechtsgrundlage laut Eingang.

| Land | Rechtsakte | Art | vollständig |
|---|---|---|---|
| Burgenland | 54 | 53 Verordnungen der Landesregierung, 1 Beschluss (Mogersdorf 1964) | 10 |
| Salzburg | 10 | 8 Gesetze (Stadterhebungen), 2 Verordnungen/Kundmachungen (Eugendorf 1987, Mariapfarr 2023) | 1 |
| Tirol | 1 | Gesetz (Reutte 2024) | 0 |
| Vorarlberg | 1 | Verordnung (Egg 2019) | 0 |

„Vollständig“ heißt: Fundstelle, Erlassung, Kundmachung, Inkrafttreten (RIS und Wortlaut), Eingang und Verleihung sind gelesen. **11 von 66 sind vollständig, 55 teilweise.** Was fehlt, ist immer `none`, nie geraten:

* **Kundmachung (50):** Das RIS führt den Ausgabetag nur für 16 Rechtsakte (Burgenland 18/2000, 66/2002, 24/2003, 51/2004, 50/2004, 22/2006, 24/2007, 62/2007, 49/2009, 71/2012, 44/2025; Salzburg 44/2001, 33/2008, 53/2023; Tirol 20/2024; Vorarlberg 76/2019).
  Ohne Tag der Kundmachung sind: **Burgenland (43)** 19/1964, 19/1967, 20/1971, 5/1973, 4/1973, 16/1973, 15/1973, 15/1975, 10/1977, 12/1977, 13/1977, 36/1979, 47/1979, 6/1982, 7/1982, 5/1982, 8/1983, 7/1986, 59/1986, 26/1988, 46/1990, 47/1990, 48/1990, 74/1991, 79/1991, 81/1991, 80/1991,
  85/1991, 86/1991, 47/1992, 48/1992, 74/1992, 75/1992, 76/1992, 63/1993, 81/1993, 95/1993, 16/1994, 16/1997, 23/1997, 22/1997, 41/1997, 51/1998; **Salzburg (7)** 94/1987, 22/2000, 83/2000, 84/2000, 95/2000, 96/2000, 97/2000.
* **Eingang (Rechtsgrundlage laut Wortlaut) fehlt bei 11:** die 8 Salzburger Stadterhebungen und Reutte (Gesetze haben keinen Ermächtigungseingang), Steinbrunn (Burgenland 2006, Verordnung ohne Eingang, 20000487) und Mogersdorf (Beschluss 1964: ‚Auf Grund des § 1 Abs. 3 der burgenländischen Gemeindeordnung‘ ohne Fundstelle; nicht die von 1965 geraten, siehe Meldung unten).
* **Tag der Erlassung fehlt bei 1:** Egg (Vorarlberg 2019; der Titel nennt kein Datum).

## Sätze (`MarktStadtPruefung.lean`, alle mit `decide +kernel`)

Jede Prüfung ist dreiwertig (`ja`/`nein`/`offen`); `nein` nur bei Rechtssätzen für einen echten Verstoß gegen eine Norm, die im RIS steht. Keine Zählsätze ohne Rechtswert.

**Rechtssätze** (`nein` = Verstoß, Kandidat für die Prüfung am LGBl):

* `form_passt_daten` – Form des Rechtsakts je Stufe (Burgenland/Vorarlberg: Verordnung; Salzburg/Tirol: Markt Verordnung, Stadt Gesetz): **ja 10, nein 0, offen 56** (zehn Rechtsakte sind nach einer im RIS geführten Fassung ergangen).
* `bezeichnung_passt_daten` – verliehene Bezeichnung wie in der Gemeindeordnung: ja 10, nein 0, offen 56.
* `inkraft_regel_daten` – Inkrafttreten ohne eigenen Tag am Folgetag der Kundmachung: **ja 2** (Kemeten 2025, Reutte 2024), nein 0, offen 64; `inkraft_regel_luecke`: die 8 Burgenländischen Verordnungen 2002–2012 ohne eigenen Tag haben eine Kundmachung vor dem 18. 12. 2013 (Beginn der im RIS geführten Fassung), dort ist die Regel `offen`.

**Hinweise** (`nein` = auffällig, kein Verstoß): `absatz_passt_daten` (Absatz im Eingang für die Stufe: ja 9, nein 0, offen 57), `fundstelle_schreibfehler` (Fundstelle der Gemeindeordnung im Eingang: ja 46, **nein 2**, offen 18),
`inkraft_nach_kundmachung_daten` (ja 15, **nein 1**, offen 50), `inkraft_nach_erlass_daten` (ja 59, **nein 6**, offen 1), `gemeinde_im_titel_daten` (ja 61, **nein 3**, offen 2), `einzige_verleihung_daten` (ja 58, **nein 8**), `stadt_nach_markt_daten` (ja 3, **nein 12**, offen 51).

**Konsistenz des Bestands** (`nein` = Datenfehler oder Lücke): `inkraft_wie_wortlaut_daten` (53 ja, 0 nein, 13 offen), `erlassen_vor_kundmachung_daten` (15 ja, 0 nein, 51 offen), `stufe_wie_titel_daten` (66 ja), `bestand_eindeutig` (Gesetzesnummern, Dokumentnummern, Fundstellen ohne Doppelte; 66 Rechtsakte).

**Gegenproben** (14 Theoreme): je Prüfung ein erfundener Rechtsakt `muster` mit `ja`, `nein` und `offen`; `beginn_gegenproben` prüft die Beginndaten der Fassungen (Gemeindeordnung und Verlautbarungsnorm) für alle vier Länder am Tag selbst und am Tag davor.

## Lücken, Doppel, Auffälligkeiten

Keine ist ein belegter Verstoß; alles ist Hinweis oder Datenlücke und am Landesgesetzblatt zu prüfen.

* **Oberndorf bei Salzburg (LGBl. Nr. 44/2001):** wirkt ‚vom 30. April 2001‘, ausgegeben am 22. 5. 2001, also vor der Kundmachung (ein Gesetz; ob das zulässig ist, ist nicht Gegenstand).
* **Inkrafttreten vor dem Tag der Erlassung (6 Burgenländische):** Wolfau (75/1992), Neuhaus am Klausenbach (74/1992), Mariasdorf (26/1988), Frauenkirchen (5/1982; der Titel nennt den 23. Dezember **1982**, vermutlich Tippfehler für 1981), beide Weiterverleihungen 1973 (rückwirkend ‚mit 1.1.1971‘; in LGBl. Nr. 4/1973 fehlt im RIS-Text der Punkt: ‚1.1 1971‘).
* **Schreibfehler im Eingang:** Neufeld an der Leitha (23/1997) und Purbach am Neusiedler See (22/1997) nennen die Gemeindeordnung als ‚LGBl. Nr. 37/**2965**‘.
* **Namensabweichungen Titel/Wortlaut:** Heiligenkreuz im Lafnitztal (‚Heiligekreuz‘), Jennersdorf (‚Jennerdorf‘ im Titel), Sankt Michael im Burgenland (‚St. Michael‘).
* **Doppelverleihungen derselben Stufe (8 Rechtsakte):** Kohfidisch (Markt 1982 und 1993); Gemeinden der Weiterverleihung vom 24. 1. 1973, die später nochmals verliehen wurden: Mogersdorf (1964), Neuhaus am Klausenbach (1992), Großpetersdorf (2000), Eberau (1993), Kittsee (2009).
* **Stadt nach Markt:** Von 15 Rechtsakten, die eine Marktgemeinde zur Stadt machen, hat nur bei 3 (Güssing, Jennersdorf, Stadtschlaining) die Markterhebung im Bestand; bei 12 liegt sie vor dem ältesten Rechtsakt der Gruppe oder wurde durch ein Gesetz verfügt, das hier fehlt.
* **Mogersdorf (20000408):** Beschluss von 1964 mit ‚Auf Grund des § 1 Abs. 3 der burgenländischen Gemeindeordnung‘ ohne Fundstelle: Gemeindeordnung `none`, Meldung ‚im Eingang nicht erkannt‘, nicht geraten.
* **Egg (Vorarlberg 2019):** der Titel nennt keinen Tag der Erlassung (`none`).
* **Burgenland, Verordnungen 2002–2012 (8):** kein Satz über das Inkrafttreten im Wortlaut; die Regel des Verlautbarungsgesetzes gilt, ist aber `offen`, weil die Kundmachung vor dem Beginn der im RIS geführten Fassung (18. 12. 2013) liegt.
* **Andere Länder:** Kärnten, Steiermark, Niederösterreich, Oberösterreich und Wien haben im RIS-Bestand der Gruppe (`umfang.json`) keinen Titel dieser Art. Das heißt nicht, dass dort keine Erhebungen erfolgten, sondern dass das RIS sie nicht als eigene Vorschrift führt (etwa als Teil von Gemeindegesetzen).

## Karte

Die Gruppenseite hat eine Österreich-Karte wie bei `notare`: Karte `markt-stadt`, **Kreis = Marktgemeinde, Raute = Stadtgemeinde**, hat eine Gemeinde beide Stufen, steht die Stadt. Gemeinden stammen aus dem Wortlaut der Rechtsakte und werden gegen Statistik Austria (CC BY 4.0, schon im Repo, keine neuen Downloads) im Land des Rechtsakts gesucht.

* **Zugeordnet: 77 Gemeinden** (18 Städte, 59 Märkte), **nicht zugeordnet: 1** – ‚Sankt Martin im Burgenland‘ (20000402; keine Gemeinde dieses Namens im Verzeichnis). ‚Heiligekreuz‘ wird über den Titel zu Heiligenkreuz im Lafnitztal zugeordnet (mit Hinweis), ‚St Johann im Pongau‘ entspricht dem Statistik-Namen.
* Bau: ein einziger Astro-Bau (4,9 s, 2730 Seiten), danach `web/.daten` und `web/dist` gelöscht. Die gebaute Seite lädt keine Skripte, Bilder oder Daten von fremden Servern (nur Links). Farben im Karten-CSS nur über vorhandene CSS-Variablen.
* **Andere Gruppen unverändert:** die Daten aller 11 anderen Gruppen (`gruppe_daten`, vorher/nachher in getrennten Prozessen) sind gleich; Test `test_markt_stadt_karte` und die übrigen 60 Tests laufen.

## Mutanten

73 Handmutanten unter `/home/hsy/scratch/mut/ms/` (nicht im Repo): 57 in den Prüffunktionen und im Schema (Operatoren, `all`/`any`, Beginndaten der Fassungen, Bezeichnungen, Absätze, Folgetag), 16 in den Daten (Stufe im Titel, Gemeinde, Tag, Eingang u. a.); höchstens 2 Lean-Prozesse.
Erster Lauf (bei Mutant 47 abgebrochen, weil sich die Daten änderten: der Eingang ‚Gemäß § 2 Abs 2 …‘ ohne ‚des‘ wurde nicht gelesen, Mariapfarr hatte deshalb keine Rechtsgrundlage): **5 Überlebende**, alle fehlende Gegenproben:
`form: all → any` und `bezeichnung: all → any` (die Gegenproben hatten nur eine Verleihung je Rechtsakt), `Bgld Stadt: Wort`, `Beginn Verlautbarung Tirol +1`, `Beginn GemO Tirol +1`.
Behoben mit `beginn_gegenproben` (Beginndaten aller vier Länder am Tag selbst und am Tag davor), Gegenproben mit zwei Verleihungen und den Burgenländischen Wörtern. Zweiter, vollständiger Lauf: 72 getötet, **1 überlebt** (`stadtNachMarkt all → any`, nur eine Stadt je Rechtsakt in den Gegenproben);
mit einer Gegenprobe für zwei Städte in einem Rechtsakt behoben und einzeln nachgefahren: getötet. 0 ungültig. Die Mutanten sind nach Änderungen an Daten oder Funktionen mit `/home/hsy/scratch/mut/ms/mut.py` neu zu fahren.

## Annahmen und Grenzen (bitte beachten)

* **Tag der Kundmachung:** nur dort gesetzt, wo das RIS (Apps `Lgbl`/`LgblAuth`) genau einen Ausgabetag zur Fundstelle führt; sonst `none`. Das RIS-Inkrafttreten ist **nicht** der Tag der Kundmachung und wird nie dafür eingesetzt.
* **`offen` ist zweierlei:** ‚nicht gelesen‘ und ‚nicht anwendbar‘ (Norm nicht im RIS). Die 56 `offen` bei Form und Bezeichnung sind kein Befund.
* **Verleihungen im Wortlaut** sind per Muster gelesen (Weiterverleihungen als Absatzlisten mit Bezirksüberschriften). Wo kein Muster sicher trifft, ist die Liste leer und es gibt eine Meldung; kein Rechtsakt der Gruppe hat eine leere Verleihungsliste (Satz `bestand_eindeutig`).
* **Gemeinde = Name:** Gemeinden gelten als dieselben, wenn der Name wörtlich gleich ist (keine Gemeindevereinigungen, Namensänderungen).
* **Die Rechtsfolge** (wer wann welche Bezeichnung führt) und die Voraussetzungen (Bedeutung der Gemeinde, Antrag des Gemeinderats) sind nicht modelliert.
* Der Eingang `37/2965` wird, wie er im RIS steht, übernommen (Hinweis, nicht korrigiert).

## Prüfungen (einzeln, laut Auftrag)

* `lake build AustrianLawLean.Gruppen.MarktStadt` ✔ (<1 s), `…MarktStadtDaten` ✔ (<1 s), `…MarktStadtPruefung` ✔ (13 bis 18 s).
* `python3 tools/zitate.py` (drei Dateien): OK. `python3 tools/hinweise.py` (drei Dateien): 0 Fehler, 0 Hinweise.
* `python3 verify/test_gruppen_formal.py`: 137 Tests OK; `python3 verify/test_gesetzesgruppen.py`: 64 Tests OK.
* `python3 tools/gruppen_formal.py --pruefen`: OK (`MarktStadtDaten.lean` stimmt mit der erzeugten Fassung überein). `python3 tools/gruppen_erfasst.py`: 66 Instanzen, 180 Dokumente, ohne Rechtskreis 0.
* `python3 tools/module_erzeugen.py --pruefen`: OK (2711 Module). `bash verify/check_sources.sh`: OK. `python3 verify/hash_gate.py`: OK (ZPO-Gesamtfassung im Zwischenspeicher übersprungen). `python3 verify/test_ris.py`: 87 Tests OK.
* Verbotene Konstrukte (`native_decide`, `sorry`, `axiom`, `#exit`, `implemented_by`): in den drei Modulen keines.
* Ein Astro-Bau für die Karte (siehe oben), danach aufgeräumt.

**Nicht geprüft:** Gate und Vollbau (Auftrag), `verify/check_links.sh` und die Seitengröße der gebauten Seite, Typprüfung `astro check`, Anzeige der Karte im Browser (kein Dev-Server), der Wortlaut der Rechtsakte gegen das gedruckte Landesgesetzblatt, die Gemeindeordnungen vor ihrer heutigen Fassung.

## Entscheidungen für den Hauptagenten

* Ob die 50 fehlenden Tage der Kundmachung (Burgenland 1964–1999, Salzburg 1987–2000) aus anderen Quellen nachgetragen werden (gedrucktes LGBl, Landesarchive); das RIS führt sie nicht.
* Ob Gesetze der übrigen Länder (etwa Stadterhebungen in Kärnten, Steiermark, Niederösterreich, Oberösterreich) als eigene Rechtsakte aufgenommen werden sollen, wenn sie als Teile anderer Vorschriften im RIS stehen.
* Frauenkirchen (5/1982): Titel nennt ‚23. Dezember 1982‘, Inkrafttreten 1. 2. 1982; am LGBl zu prüfen, ob der Titel ein Tippfehler ist (die Instanz übernimmt den Titel unverändert).
