# Bericht: GmbHG Paket 6 (Übergangsbestimmungen aus Änderungsgesetzen), 20. 12. 2026

Branch `gmbhg-paket-6`, frisch von `origin/main` (`ddea3e3b`, Merge von Paket 5). Das ist das letzte Paket der Paketliste `reviews/gmbhg-pakete.json`: 29 Bestimmungen aus Übergangsbestimmungen von Änderungsgesetzen.

Es gibt neun neue Module in `AustrianLawLean/GmbHG/`, je ein Änderungsgesetz, die reinen Umsetzungshinweise zusammengefasst:

| Modul | Bestimmungen | Absätze | Sätze | `theorem` | `@nicht-modelliert` |
|---|---|---|---|---|---|
| `Uebergang1980` | BGBl. Nr. 320/1980: Art. III §§ 2 bis 10, 12, 13; Art. IV §§ 1, 2 | 18/18 | 33/33 | 32 | 3 |
| `Uebergang1982` | BGBl. Nr. 371/1982: Art. 5, 6 | 4/4 | 4/4 | 8 | 0 |
| `Uebergang1990` | BGBl. Nr. 475/1990: Art. 10, 11 | 18/18 | 30/30 | 16 | 3 |
| `Uebergang1991` | BGBl. Nr. 10/1991: Art. 23 | 16/16 | 17/17 | 9 | 10 |
| `Uebergang1994` | BGBl. Nr. 153/1994: Art. 8 | 7/7 | 8/8 | 9 | 0 |
| `Uebergang1997` | BGBl. I Nr. 114/1997: Art. 12 | 13/13 | 13/13 | 11 | 11 |
| `Uebergang1998` | BGBl. I Nr. 125/1998: Art. 10 §§ 5, 6 | 8/8 | 8/8 | 21 | 0 |
| `Uebergang2001` | BGBl. I Nr. 98/2001: Art. 96 | 4/4 | 4/4 | 10 | 2 |
| `Umsetzungshinweise2004` | BGBl. I Nr. 161/2004, 70/2008, 53/2011, 43/2016, 186/2022, 178/2023 | 6/6 | 6/6 | 0 | 6 |

`stellen.py --streng` über alle neun Module: 94/94 Absätze, 123/123 Sätze, 0 Fehler, 0 Warnungen.

Gearbeitet wurde mit drei Teil-Agenten, höchstens zwei gleichzeitig:

* A: `Uebergang1980`, `Uebergang1982`
* B: `Uebergang1990`, `Uebergang1991`, `Uebergang1994`, `Uebergang1997`
* C: `Uebergang1998`, `Uebergang2001`, `Umsetzungshinweise2004`

Stand, Prüfungen und Durchsicht hat der Hauptagent des Pakets gemacht. Die Lehren aus den Reviews von Paket 1 bis 5 waren von Anfang an im Auftrag, dazu ein Abschnitt zum Übergangsrecht:

* Stichtage am Text belegen.
* Schilling als Schilling rechnen.
* Reine Umsetzungshinweise ohne Rechtsfolge als `@nicht-modelliert`.
* Keine NOR-Nummern nur zitierter fremder Paragraphen in der „Fassung:“-Zeile.

## Wichtigster Befund: Tage vor dem Jahr 2000

`Grundlagen.Datum.toTag` zählt ab dem 1. 1. 2000. Für frühere Jahre gibt es nur den Tag im Jahr (die Jahre werden abgeschnitten). Damit rechnen `Grundlagen.Fristende`, `Kapitalherabsetzung54.rahmenOffen54` und Wochentage für Tage vor 2000 still falsch. Das haben Teil-Agent A und B unabhängig gefunden; B durch einen Mutanten, der ein falsches Fristende im Jänner 1991 aufdeckte.

* **`Uebergang1980`** zählt jeden Tag 400 Jahre später: `tag1980`, `kalender1980`, `freierTag1980`. Der Wochentag stimmt, Fristen mit offenem Rahmen und Feiertage gehen so; Beispiel `kalender1980_karfreitag_verschoben`. Für die obere Grenze des Rahmens sind ARG-Feiertage und Karfreitag auch für die 1980er Jahre angenommen.
* **`Uebergang1990` bis `Uebergang1998`** vergleichen Tage vor 2000 nur über `Datum.lt` und `plusJahre`, nie über `toTag` oder `Fristende`. Ein Fristende-Beispiel an einem freien Tag ist für diese Jahre deshalb nicht möglich; die Annahmen in den Köpfen sagen das. `Uebergang1994` rechnet den Abgleich mit § 35 auf Tagen von 2025 (Grenze im Befund).
* **Vorschlag außerhalb des Pakets:** `toTag` und `ofTag` für Jahre vor 2000 eigens regeln (oder ablehnen), damit niemand still falsch rechnet. Das kann auch ältere Altfall-Module betreffen.

## Spannungen und Wortlautfragen

Rechtsprechung war für die Übergangsbestimmungen nicht vorbereitet. Die Teil-Agenten haben gezielt abgefragt:

* A: RS0087590, RS0060246, RS0087450 (1980); RS0059893, RS0059918 (1982).
* C: für 1998 drei Abfragen ohne Treffer.
* Sonst ‚nicht abgefragt‘. VwGH und VfGH sind nicht abgefragt.

Spannungen mit Rechtssatz (`**Art:** Ergänzung`):

* `Uebergang1980`: keine Fortsetzung mit nachgeholter Kapitalerhöhung nach der Auflösung (RS0060246).
* `Uebergang1982`: Zustimmungspflicht schon am 31. 12. 1983 und bis zur Festsetzung von Grenzen (RS0059893). Dass sie mit einer späteren Festsetzung endet, ist als Folgerung gekennzeichnet.

Wortlautfragen mit eigener Lesart (Auswahl):

* `Lesart8_10_90`: Lücke im Geschäftsjahr 1995.
* `Lesart23_91`: Abs 11 vor der Übertragung.
* `Lesart8_94`: frühere Verfahren.
* `LesartRundungA10p6`: Rundung bei der Umrechnung von 70 Euro.
* `LesartFruehereA96`: frühere Handlungen.

Dazu kommen weitere Wortlautfragen in den Köpfen, darunter:

* der im RIS verschmolzene Text ‚Z 1500 Millionen‘ in Art. 10 Abs 8 1990, gelesen als Z 1, 500 Mio S;
* die Lücke ‚angemeldet nach dem 31. 12. 1998, eingetragen nach dem 31. 12. 2001‘, die weder § 5 noch § 6 erfasst;
* doppelte Verweise in Art. 96 (Art 83 Z 2, Rohrleitungsgesetz).

## Befunde: Abgleich mit älteren Modulen

Die älteren Module sind nicht geändert. Jede Abweichung ist als Satz bewiesen und im Kopf als Befund eingetragen.

* **`Uebergang1980`** gegen `Vertragsaenderung49`, `Aufloesung84`, `Kapitalherabsetzung54`, `Anmeldung9`, `Gesellschaftsvertrag4` und `Schlussbestimmungen121`. `Schlussbestimmungen121` gibt für Tage vor der Euro-Umstellung 35 000 Euro.
* **`Uebergang1982`** gegen `Gesellschaftsvertrag4` und `Aufsichtsrat30h` (Art V GesRÄG, RS0059893).
* **`Uebergang1998`:**
  * gegen `Uebergang1980`: konsistent (500 000 S, 1 000 S, 250 000 S);
  * gegen `Schlussbestimmungen121`: Abweichung. § 127 rechnet für eine Gesellschaft nach Art. 10 § 5 im Jahr 2000 mit 35 000 Euro, nach Z 2 gelten bis zur Anpassung 500 000 S;
  * gegen `Gesellschaftsvertrag4`: `maengel6` meldet einen Vertrag in Schilling als Mangel, Z 1 erlaubt Schilling;
  * Abgleichssätze mit `Anmeldung9` und `Vertragsaenderung49`.
* **`Uebergang2001`:** `zwangsstrafeA96` stimmt für jeden Betrag mit `Schlussbestimmungen121.betrag125` überein. Art 96 ergänzt § 127 für einen Verstoß 2002. Gleiche Stichtage wie `ABGB.UebergangFundHaftung`.
* **`Uebergang1990`, `Uebergang1991`, `Uebergang1994`, `Uebergang1997`:** Abgleichssätze mit Rechnungslegungs-, Firmenbuch- und GmbHG-Modulen, je im Kopf.

## Mutationstest

`tools/mutiere.py`, A und B mit `-j 1`, C mit `-j 2`. Die Nachläufe gingen per `--def`.

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Uebergang1980` (Endstand) | 256 | 221 | 210 | 11 | 35 |
| `Uebergang1982` | 40 | 33 | 31 | 2 | 7 |
| `Uebergang1990` (voller Lauf) | 236 | 208 | 197 | 11 | 28 |
| `Uebergang1990` (Nachlauf) | 60 | 50 | 48 | 2 | 10 |
| `Uebergang1991` (Endstand) | 74 | 72 | 72 | 0 | 2 |
| `Uebergang1994` (Endstand) | 100 | 81 | 81 | 0 | 19 |
| `Uebergang1997` (voller Lauf) | 82 | 80 | 73 | 7 | 2 |
| `Uebergang1997` (Nachlauf) | 21 | 21 | 21 | 0 | 0 |
| `Uebergang1998` (zweiter Lauf) | 155 | 141 | 138 | 3 | 14 |
| `Uebergang2001` | 38 | 32 | 30 | 2 | 6 |
| `Uebergang2001` (Nachlauf) | 2 | 2 | 2 | 0 | 0 |

* **Gleichwertige Überlebende**, je im Kopf begründet:
  * vertauschte Argumente von Kleene-‚und‘/‚oder‘ und `anwenden73`;
  * Ziele mit gleicher Folge;
  * die Wortlaut-Sicht in `zustimmungA5` (1982);
  * `n < b` gegen `n ≤ b` in `aufloesung10_90`;
  * die Rundung bei 17 500 Euro.
* **Handmutanten** für Definitionen ohne gültige Werkzeug-Mutanten sind alle getötet (A: 7 + 1, B: 5, C: 2).
* `Umsetzungshinweise2004` hat keine Definitionen.

## Stand

* `stand/GmbHG-10001720.json`: 29 Übergangsbestimmungen über `integrieren.py --eintraege`, mit Hash.
* Ältere Fassungen, die Teil-Agent C wörtlich zitiert, sind per `integrieren.stand_mergen` als `historisch` eingetragen:
  * § 6 (`NOR12022991`);
  * § 10 (`NOR12037440`, `NOR12040498`);
  * § 125 (`NOR12023123`, `NOR40021730`).
  Sie stehen nicht in der „Fassung:“-Zeile. Jede wurde einzeln gemergt: In einem gemeinsamen Aufruf legt `stand_mergen` zwei Fassungen derselben Bezeichnung als eigene Einträge an, und dann scheitert `verify/test_gesetze.py`.
* KapBG § 2 (`NOR40109027`, Verweisziel des Art. III § 5 1980) in der neuen Datei `stand/KapBG-10002092.json`, mit Hash.

## Einzelprüfungen (kein Gate)

* **Build:** `lake build --wfail` der neun Module war erfolgreich; `lake build AustrianLawLean` (5861 Jobs) lief nach dem letzten Abgleich mit `origin/main` (kein neuer Commit auf main seit `ddea3e3b`).
* **`tools/zitate.py`:** OK, auch für die Zitate aus früheren Fassungen.
* **`tools/hinweise.py`:** 0 Fehler, 0 Hinweise, 7 Rechtssatz-Zitate geprüft.
* **Quellen:** `verify/check_sources.sh` endet mit Exit 0 (mit `hash_gate` und `test_gesetze`). `tools/module_erzeugen.py --pruefen` ist OK.
* **Richtlinien:** `verify/richtlinien_gate.py` meldet 0 Fehler.
* **Linkprüfung:** `verify/ApiIndex.lean` und `site/build.py --check-only` enden mit Exit 0. Die zwei Warnungen betreffen BPGG (Bestand).
* **Namen:** projektweit eindeutig. Es gibt kein `sorry`, kein `native_decide` und keine `rfl`-Sätze.
* **Geänderte Dateien:**
  * neun neue Module;
  * in `stand/` die Datei GmbHG und neu KapBG;
  * `AustrianLawLean.lean` und `site/module.md`, beide über `tools/module_erzeugen.py`;
  * `reviews/`.

  `PLAN.md` ist nicht angefasst.

## Offen und nicht geprüft

* **Gate und Vollbau sind nicht gelaufen** (nicht verlangt), auch `verify/zitate_gate.py` nicht.
* **Kein Mensch hat den Inhalt geprüft, und es gab noch kein unabhängiges Review.** Der Hauptagent des Pakets hat Berichte und Prüfungen durchgesehen und den Umweg für Tage vor 2000 gelesen, die Module aber nicht Zeile für Zeile gegen den Text.
* **Annahmen, die ein Review prüfen sollte:**
  * Kurs 13,7603: Art. 10 1998 nennt ihn nicht als Zahl. Er ist Annahme (`kursA10p6`), belegt nur in Art. II Abs. 7 BGBl. I Nr. 170/1999.
  * Bei § 10 in der Fassung vom 1. 6. 1998 (`NOR12037440`) ist das ändernde BGBl nicht geprüft.
  * In `Uebergang1980` sind die Ziffern des § 30j Abs 5 in der heutigen Zählung genommen; die Fassung von 1982 ist ungelesen. Das KapBG ist in der geltenden Fassung gelesen, nicht in der von 1980.
  * Die Zuordnung Ziffer → Paragraph in Art. 12 1997 ist nicht im BGBl nachgelesen.
  * Das Inkrafttreten des RLG und der Übergangsstichtag (1990) sind Eingaben.
  * Die Lesart des verschmolzenen RIS-Texts in Art. 10 Abs 8 1990.
* **Nicht gerechnet** (1998): die Beträge der übrigen in Art. 10 § 6 Z 2 genannten Paragraphen, § 10 Abs 1 Satz 1, die Ausnahme nach § 6a und der Verweis auf Art. I § 13 1. Euro-JuBeG. Für sie wird nur bestimmt, welche Fassung gilt.
* **Verweise, die nicht gelesen sind** (`@nicht-modelliert` in 1980): StruktVG 1969, KapErhStG (BGBl. 157/1966), Regeln der gemeinnützigen Bauvereinigungen.

## Vorschläge außerhalb des Pakets

* `Grundlagen.Datum.toTag`/`ofTag` für Jahre vor 2000 (siehe oben).
* `Schlussbestimmungen121.mindestStammkapital127` vor der Euro-Umstellung (Schilling) und für Gesellschaften nach Art. 10 § 5 1998.
* `Gesellschaftsvertrag4.maengel6`: ein Vertrag in Schilling ist nach Art. 10 § 5 Z 1 1998 zulässig.

## Review und Review-Commit (20. Dezember 2026)

Review: `reviews/2026-12-20-gmbhg-paket-6-review.md` (keine Befunde der Klassen 1 und 2; 5 der Klasse 3, 1 der Klasse 4). Im Review-Commit des Hauptagenten behoben:

* Befund 1: `ziffer12_zuordnung` ohne die sieben `rfl`-Teilsätze, nur noch der Allsatz über die Tabelle.
* Befund 4: `geschaeftsjahr11_90` gibt für Geschäftsjahre bis 31. 12. 1991 ‚nicht geregelt‘ statt `ausgeschlossen` (Art. 11 Abs 1 begründet keine Pflicht, verbietet aber nicht; die freiwillige Anwendung regelt Art. 10 Abs 11).
* Befund 6: „BGBl. Nr. 10/1991“ im Bericht.

Als offene Annahmen festgehalten (keine Änderung am Code):

* Befund 2: Art III § 5 (1980) verweist auf § 2 Abs 5 und 6 KapBG in der Fassung von 1980; gelesen und gehasht ist die geltende Fassung.
* Befund 3: Die Ziffern von § 30j Abs 5 sind in der heutigen Zählung gelesen; die Fassung von 1982 ist ungelesen.
* Befund 5: Art 55 (2001): Der Vorbehalt „soweit im Folgenden nichts anderes bestimmt ist“ ist nur durch Z 4 gedeckt; Z 2, 3 und 5 sind im Zwischenspeicher nur Bruchstücke.

Die Datumsrechnung vor 2000 (`Grundlagen.Datum.toTag` zählt erst ab 2000) rechnet in keinem Modul still falsch (Review); die allgemeine Frage steht in Issue #718.

## Gate (20. Dezember 2026)

Erstes Gate: alles grün bis auf `stellen` (Texte von NOR12160175, NOR12160299, NOR40130184, NOR40248467 fehlten im Zwischenspeicher; nachgeladen, danach 94/94, 123/123, 0/0). Nach dem Review-Commit bc187a3e volles Gate: alle Spalten grün, neg übersprungen.
