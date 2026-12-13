# Verweise ins Leere im geltenden Text: Gesamtlauf über alle Gesetze aus stand.json

Issue #911 (Schritt 3) und #912 (Hash). Stand der RIS-Gesamtfassungen: 13. 12. 2026 (`FassungVom=2026-12-13`).
Erstellt mit `tools/verweise.py --stand-alle` (neu) auf Grundlage von `tools/gesamtfassung.py` (neu, von `verweise.py` und
`ris.py stand --hash-nachtragen` gemeinsam benutzt). Nichts davon ist im Gate; es wurde nichts gemeldet und keine Issues angelegt.

**Wichtig:** Jeder Befund unten ist ein **Hinweis**, keine Rechtsaussage. Gelesen wurden der Satz mit dem Verweis (Zitat in »…«) und
das Ziel im RIS-Text. Das Übergangsrecht (AGENTS.md 3.4) wurde nicht inhaltlich geprüft, nur automatisch auf Anmerkungen und
Außerkrafttreten gesucht (siehe Abschnitt 4). Vor einer Meldung (z. B. an offenesrecht.at) muss jede Stelle noch einmal gelesen werden.

## 1. Ergebnis in Zahlen

* **640** Gesetze (Gruppen aus Land und Gesetzesnummer) in `stand.json`: 356 Bund, 284 Land (der Auftrag nannte 630). **615** wurden
  geprüft; **25** liefern am RIS HTTP 404 (Abschnitt 2).
* In den 615 Gesetzen: 39,963 Bestimmungen, **174,235 Verweise** (ohne Verweise auf andere Gesetze:
  36,880 wurden als „anderes Gesetz“ übersprungen). Davon **existiert** 159,327, **existiert nicht** 502,
  **unsicher** 14,406. Die 502 Treffer „existiert nicht“ stehen in 143 Gesetzen.
* Einordnung der 502 Treffer (von Hand nach Lesen der Kontexte, Zeilen = einzelne Verweise):

| Einordnung | Zeilen | Bedeutung |
|---|---:|---|
| **E** | 90 | Verweis ins Leere ohne Spur im RIS-Text, **neu** (nicht in #1007 bis #1011, nicht in den Berichten zu Schritt 1 und 2); in 50 Gesetzen, Abschnitt 3 |
| **E2** | 21 | Ziffer oder Litera gibt es, aber in einem **anderen Absatz** derselben Bestimmung (falscher Absatz oder ungenaue Gliederung); in 12 Gesetzen, Abschnitt 3.2 |
| A | 149 | Ziel laut Anmerkung, Inhaltsverzeichnis oder Außerkrafttretensbestimmung aufgehoben/entfallen (kein Übersehen, aber der Verweis steht noch) |
| bekannt | 103 | in #1007 bis #1011 oder den Berichten zu Schritt 1/2 schon erfasst (gleiche Hosts), oder #909/#166 |
| F | 115 | Fehlalarm: anderes Gesetz, Schreibweise, Gliederung falsch erkannt (Abschnitt 5) |
| Ü | 20 | Übergangs-/Inkrafttretensbestimmung oder Ziel noch nicht in Kraft (ElWG §§ 128 bis 133 treten erst am 31. 12. 2026 in Kraft; VfGG § 5 „ist weiter anzuwenden“; GenG § 94, ZDG § 76b) |
| offen | 4 | nicht entschieden (KDV § 11, § 20, § 54: Ziffer/Litera nur im Fließtext; VKG § 8 Abs 2: „§ 7c iVm § 15f“, vermutlich anderes Gesetz) |

Die Zahlen in der Tabelle je Gesetz (Abschnitt 8) stammen aus demselben Lauf.

## 2. Ablauf des Laufs

* Je Gesetz **eine** Abfrage der „Gesamten Rechtsvorschrift“ (Bund: `GeltendeFassung.wxe?Abfrage=Bundesnormen`, Land: `Abfrage=<Landescode>`,
  jeweils mit `FassungVom=2026-12-13`), nacheinander, nichts parallel, Zwischenspeicher `.ris-cache/` (nicht im Repo; die Dateien dienen
  danach auch für die Hashes, es gab keinen zweiten Abruf). 554 Gesamtfassungen neu geholt, 61 lagen schon aus Schritt 1/2 vor,
  dazu 25 Abfragen mit 404: **rund 580 Abfragen**. Für die Suche der NOR der unten genannten Stellen weitere 97 (je Stelle eine), für Vorarbeiten
  (Landesadressen, Probelauf `--hash-pruefen` ABGB) rund 12.
* Pause: 3 Sekunden; für die letzten 49 Gesetze (Nr. 591 bis 639 der Reihenfolge: Rest von Vorarlberg und Wien) und die NOR-Abfragen nach Haralds Freigabe
  **1 Sekunde**, nur für das RIS (`ris.get`). **Keine** Fehler: kein Timeout, kein 5xx, kein 429; die Antworten kamen in unter einer Sekunde. Die eingebaute
  Wiederholung mit Wartezeit (20, 60, 180 s) und die Abbruchbedingung „Median der letzten fünf Antworten über 10 s“ wurden nie gebraucht.
* Der Lauf wurde in Tranchen zu etwa 100 Gesetzen gefahren; die Zwischenmeldung nach der ersten Tranche nannte 98 Gesetze, richtig sind
  99 Ergebnisse und 1 Gesetz mit 404.
* Zwei Auswertungsläufe: nach dem ersten Lauf (610 Treffer „existiert nicht“) wurden Fehlalarmursachen mit Test behoben (Abschnitt 5) und der
  gesamte Zwischenspeicher **ohne neue Abfrage** neu ausgewertet (502 Treffer).

### 25 Gesetze mit HTTP 404

| Gesetz | Land | Gesetzesnummer | Grund laut `stand.json` |
|---|---|---|---|
| KMG | Bund | 10003020 | außer Kraft seit 2019-07-20 |
| WaffG 1986 | Bund | 10005616 | außer Kraft seit 1997-06-30 |
| LAG 1984 | Bund | 10008554 | außer Kraft seit 2019-12-31 |
| LMG 1975 | Bund | 10010375 | außer Kraft seit 2006-01-20 |
| BVergG 2006 | Bund | 20004547 | außer Kraft seit 2018-08-20 |
| SKZG | Bund | 20012046 | außer Kraft seit 2025-12-31 |
| Vignettenpreisverordnung 2024 | Bund | 20012731 | außer Kraft seit 2025-11-30 |
| Treibstoffpreisabfederungsverordnung (April bis November 2026, 8 Verordnungen) | Bund | 20013142, 20013168, 20013183, 20013208, 20013260, 20013290, 20013305, 20013324 | je außer Kraft zum Monatsende (bis 2026-11-30) |
| Bgld. LAO 1977, K-LAO, NÖ LAO, Oö. LAO 1989, Sbg. LAO 1995, StLAO 2001, Tir. LAO 2000, Vbg. LFAG | Land | 10000119, 20000018, 20001036, 10000276, 10000929, 20000320, 20000236, 20000596 | außer Kraft seit 2021-06-30 |
| **K-ZWAG 2027** | Kärnten | 20001047 | **noch nicht in Kraft** (gilt ab 2027-01-01; Gesamtfassung zum 2026-12-13 gibt es nicht) |
| **Sbg. ZWAG-Höchstbeträge 2027** | Salzburg | 20001618 | **noch nicht in Kraft** (gilt ab 2027-01-01) |

23 der 25 sind außer Kraft (bei allen steht `ausser_kraft` vor dem 14. 12. 2026 in `stand.json`). Die beiden Gesetze „2027“ wurden **nicht
geprüft**, weil das Werkzeug einen einzigen Stichtag je Lauf nimmt; ein Lauf mit `--datum 2027-01-01` für diese beiden ist offen.

## 3. Neue Funde

Kriterien für E: Die Stelle mit dem Verweis steht im geltenden Text (Fassung 2026-12-13); das Ziel (Paragraph, Absatz, Ziffer oder Litera)
gibt es in diesem Gesetz nicht; der Satz verweist erkennbar auf dasselbe Gesetz; im Gesamttext des Gesetzes steht keine Anmerkung
„aufgehoben“/„entfallen“/„außer Kraft“ zu diesem Ziel (Textsuche, bei Paragraphen auch im Inhaltsverzeichnis und in den
Inkrafttretensbestimmungen). „NOR“ ist die Dokumentnummer der **Stelle mit dem Verweis** (Fassung vom 2026-12-13), nicht die des Ziels.
Die Zitate wurden maschinell gegen den RIS-Text der Stelle geprüft (stehen dort wörtlich, Leerraum vereinheitlicht; „…“ = gekürzt).

### 3.1 E: Ziel gibt es nicht (90 Stellen)

| Gesetz | Stelle im Text | NOR der Stelle | Verweis | Befund am Ziel | Zitat |
|---|---|---|---|---|---|
| ORF-G | § 4e Abs 4 Z 3 | NOR40254099 | § 3 Abs. 5 Z 2 lit. b | § 3 Abs 5 Z 2 hat keine Litera; lit b fehlt | »… Dokumentationen, Sendungen für die Zielgruppe der unmündigen Minderjährigen (§ 3 Abs. 5 Z 2 lit. b) und Sportsendungen gemäß § 4b Abs. 1 zeitlich unbefristet erfolgen. Im Fall …« |
| ORF-G | § 36 Abs 1 Z 3 lit b | NOR40277104 | 31 Abs. 17a | § 31 hat nur Abs 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10a, 10b, 10c, 10d, 10e, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 20a, 21, 22; Abs 17a fehlt (Gleiches Ziel wie ORF-G § 39c.) | »6, soweit der begründete Verdacht einer Verletzung der Bestimmungen der §§ 8a, 31 Abs. 17a, 31c und 39 bis 39b besteht.« |
| ORF-G | § 39c | NOR40164078 | § 31 Abs. 17a | § 31 hat nur Abs 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10a, 10b, 10c, 10d, 10e, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 20a, 21, 22; Abs 17a fehlt | »… Rundfunk hat ein Sperrkonto zur Erfassung der gemäß § 31 Abs. 6, § 31 Abs. 17a, § 38a, § 39 Abs. 2a sowie § 39a Abs. 5 zufließenden Mittel zu führen und diese« |
| ASGG | § 12 Abs 4 | NOR40124903 | § 35 Abs. 7 und 9 | § 35 gibt es nicht | »und Zweckmäßigkeit des einzelnen Verfahrens sowie – besonders in den Fällen des § 35 Abs. 7 und 9 – auf den Wohnsitz, gewöhnlichen Aufenthalt oder Beschäftigungsort der …« |
| StVG | § 106 Abs 1 | NOR40281224 | §§ 122 Abs. 3 | § 122 hat keine bezifferten Absätze; Abs 3 fehlt (Im Text steht ein stehengebliebenes Anführungszeichen („§§ 122 Abs. 3“ sowie 121 …).) | »… daß dieser sich dort aufhält. Für Durchsuchungen gelten die Bestimmungen der §§ 122 Abs. 3“ sowie 121 Abs. 2 und 3 sinngemäß. Auch beim Betreten von Grundstücken und …« |
| RichtWG | § 1 Abs 2 | NOR40022132 | § 7 | § 7 gibt es nicht | »… mietrechtliche Normwohnung unter Bedachtnahme auf das Gutachten des Beirates (§ 7) und die in § 3 genannten Grundsätze durch Verordnung festzusetzen.« |
| GrStG 1955 | § 20 Abs 3 | NOR40263133 | Abs. 1 Z 1 | § 20 Abs 1 hat keine Ziffern; Z 1 fehlt (Ähnlich gelagert wie die BewG-Funde aus #1011 (Verweis auf „Abs. 1 Z 1“, Abs 1 hat keine Ziffern).) | »… der Grundsteuermeßbeträge auch zu den Hauptfeststellungszeitpunkten gemäß Abs. 1 Z 1 durchzuführen.« |
| TabStG 2022 | § 31 Abs 2 Z 1 lit a | NOR40240692 | § 28a Abs. 1 | § 28a gibt es nicht | »das Verfahren nach § 26 Abs. 2 und nach § 28a Abs. 1 eingehalten wurde und dem Zollamt Österreich zusätzlich eine Eingangsmeldung …« |
| ErdgasAbgG | § 6 Abs 6 | NOR40258751 | § 3 Abs. 2 und 3 | § 3 hat nur Abs 1, 2; Abs 3 fehlt | »Anträge auf Vergütung oder Erstattung nach § 3 Abs. 2 und 3 sind nur für volle Kalendermonate zulässig und bei sonstigem Verlust des …« |
| StbG | § 55 | NOR12061403 | §§ 53 oder 54 | § 54 gibt es nicht | »… die in der Staatsbürgerschaftsevidenz anzumerken und die nicht schon nach den §§ 53 oder 54 mitzuteilen sind, so sind sie der Evidenzstelle mitzuteilen, wenn anzunehmen …« |
| ZDG | § 77 Abs 1 Z 7 | NOR40263265 | §§ 33 und 35 | § 35 gibt es nicht | »der §§ 33 und 35 der Bundesminister für Arbeit und Soziales im Einvernehmen mit dem …« |
| GelverkG | § 11 Abs 1 | NOR40229010 | §§ 2 und 7 | § 7 gibt es nicht | »innerhalb des Bundesgebietes liegenden Orten in das Ausland, ist außer den nach §§ 2 und 7 berechtigten Personen auch Unternehmern gestattet, die nach den im Staat des …« |
| VBG | § 49l Abs 1 | NOR40060278 | 27a Abs. 8 | § 27a hat nur Abs 1, 2, 3, 4, 5; Abs 8 fehlt | »… der §§ 4 Abs. 4, 4a, 10 bis 15a, 19, 22 Abs. 2 bis 4 und 6, 22a, 22b, 26, 27a Abs. 8, 27c sowie § 30 Abs. 5 und 6 insoweit anzuwenden, als sich aus den folgenden …« |
| VBG | § 49s Abs 2 Z 1 | NOR40060282 | 27a Abs. 8 | § 27a hat nur Abs 1, 2, 3, 4, 5; Abs 8 fehlt | »der Abschnitt I mit Ausnahme der §§ 10 bis 14, 22 Abs. 2 bis 4 und 6, 22a, 22b, 27a Abs. 8, 27c sowie 30 Abs. 5 und 6 insoweit, als sich aus den folgenden Bestimmungen …« |
| IESG | § 14a Abs 1 | NOR40128686 | § 5 Abs. 5 | § 5 hat nur Abs 1, 2; Abs 5 fehlt | »… Nach Maßgabe der technischen Möglichkeiten können entsprechende Daten gemäß § 5 Abs. 5 auch telegrafisch, fernschriftlich, mit Telefax, im Wege …« |
| LDG 1984 | § 95 Abs 1 | NOR40185764 | § 94a Abs. 4 | § 94a hat nur Abs 1, 2, 3; Abs 4 fehlt | »… ist, sowie auf eine allfällige Stellungnahme des Beschuldigten gemäß § 94a Abs. 4 Rücksicht zu nehmen. (2) Das Disziplinarerkenntnis hat auf Schuldspruch oder …« |
| AÜG | § 22c Abs 8 | NOR40217619 | § 17 Abs. 3 | § 17 hat nur Abs 1; Abs 3 fehlt | »… von Leistungen für vom Ausland überlassene Arbeitnehmer die Daten gemäß § 17 Abs. 3 zur Verfügung zu stellen.« |
| AMPFG | § 1 Abs 1 Z 3 | NOR40272314 | § 2b | § 2b gibt es nicht | »Abgaben der Dienstgeber gemäß § 2b,« |
| SchOG | § 1 Abs 2 | NOR40197604 | §§ 8a, 8b, 8e, 14, 21, 21h, 27, 33 und 51 | § 21 gibt es nicht | »(Verfassungsbestimmung) Die Bestimmungen der §§ 8a, 8b, 8e, 14, 21, 21h, 27, 33 und 51 gelten hinsichtlich der dort zu treffenden Festlegungen als unmittelbar …« |
| SchUG | § 68 lit b | NOR40212124 | § 6 Abs. 3 | § 6 hat nur Abs 1, 2; Abs 3 fehlt | »… oder Eignungsprüfung im Herbsttermin oder zu einem späteren Zeitpunkt (§ 6 Abs. 3),« |
| WRG | § 30g Abs 3 | NOR40044098 | 33c Abs. 8 | § 33c hat nur Abs 1, 2, 3, 4, 5, 6, 7; Abs 8 fehlt | »… (Abs. 1 Z 1) gilt dies nur unter den Voraussetzungen der §§ 33b Abs. 10 bzw. 33c Abs. 8.« |
| WRG | § 32 Abs 1 | NOR40127546 | Abs. 8 | § 32 hat nur Abs 1, 2, 3, 4, 5, 6, 7; Abs 8 fehlt | »… (§ 8) sowie die ordnungsgemäße land- und forstwirtschaftliche Bodennutzung (Abs. 8), gelten bis zum Beweis des Gegenteils nicht als Beeinträchtigung.« |
| WRG | § 55f Abs 8 | NOR40151490 | § 59g lit. b | § 59g hat keine Litera; lit b fehlt | »… sind die Überwachungsprogramme zu überprüfen und gegebenenfalls anzupassen (§ 59g lit. b) und hat die jeweils zuständige Behörde dafür zu sorgen, dass den Gründen …« |
| WRG | § 131 Abs 4 | NOR40044161 | § 140 Z 5 und 6 | § 140 hat Z 1, 2, 3, 4, 5; Z 6 fehlt | »vorgesehen werden; die ihnen in Wildbachgebieten nach besonderen Vorschriften (§ 140 Z 5 und 6) obliegenden Aufgaben bleiben unberührt.« |
| WRG | § 137 Abs 1 Z 1 | NOR40191823 | 56 Abs. 3 | § 56 hat nur Abs 1, 2; Abs 3 fehlt | »… 7, § 29a Abs. 3, 31 Abs. 2, 31a Abs. 4, 32 Abs. 2 lit. g, 32b Abs. 2 und 4, 56 Abs. 3, 112 Abs. 6 oder 121 Abs. 4 vorgeschriebene Anzeige, Meldung oder Mitteilung …« |
| AMG | § 85b | NOR40148032 | §§ 47 Abs. 6 | § 47 hat nur Abs 1, 2, 3, 4; Abs 6 fehlt | »nach § 76a über deren Ersuchen zur Sicherung der Ausübung der Befugnisse gemäß §§ 47 Abs. 6 und 7a, 56a, 67 bis 69, 75f, 76 bis 76b, 77 bis 78b im Rahmen ihres …« |
| UIG | § 13 Abs 1 | NOR12136659 | § 4 Abs. 3 | § 4 hat nur Abs 1, 2; Abs 3 fehlt | »… Diese Aufzeichnungen können zur Wahrung von geheimhaltungswürdigen Tatsachen (§ 4 Abs. 3) in Form von Massenstromangaben an gemessenen Schadstoffkomponenten in kg/Monat« |
| TNRSG | § 10 Abs 1 Z 1 | NOR40279778 | §§ 4 und 4a | § 4a gibt es nicht | »sie den §§ 4 und 4a und den auf ihrer Grundlage erlassenen Verordnungen entsprechen,« |
| GuKG | § 65 Abs 5 | NOR40185068 | § 50 Abs. 3 | § 50 gibt es nicht | »Spezialisierung erforderlichen Kenntnisse und Fertigkeiten gewährleistet sind. § 50 Abs. 3 ist anzuwenden.« |
| GuKG | § 105 Abs 1 Z 4 | NOR40193116 | § 50 Abs. 1 | § 50 gibt es nicht | »4 Abs. 3, § 6, § 11 Abs. 4, § 30a Abs. 3, § 37 Abs. 4, § 38, § 39 Abs. 2 und 3, § 50 Abs. 1, § 52 Abs. 3, § 64 Abs. 3, § 65 Abs. 5, § 84 Abs. 5, § 90, § 95 Abs. 3 oder § …« |
| GuKG | § 105 Abs 1 Z 4 | NOR40193116 | § 52 Abs. 3 | § 52 gibt es nicht | »… § 11 Abs. 4, § 30a Abs. 3, § 37 Abs. 4, § 38, § 39 Abs. 2 und 3, § 50 Abs. 1, § 52 Abs. 3, § 64 Abs. 3, § 65 Abs. 5, § 84 Abs. 5, § 90, § 95 Abs. 3 oder § 104a Abs. 3 …« |
| ÄrzteG 1998 | § 11b Abs 5 | NOR40250626 | Abs. 4b Z 1 lit. c | § 11b hat nur Abs 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12; Abs 4b fehlt | »Als Leistungszahlen gemäß Abs. 4b Z 1 lit. c sind zumindest aus dem zuletzt abgeschlossenen Kalenderjahr« |
| ÄrzteG 1998 | § 189 Abs 3 | NOR40150171 | § 169 Abs. 1 | § 169 gibt es nicht | »beim Disziplinarrat einzubringen, der darüber mit Beschluß zu entscheiden hat. § 169 Abs. 1 ist sinngemäß anzuwenden.« |
| ÄrzteG 1998 | § 199 Abs 3 | NOR40271134 | § 32 Abs. 3 | § 32 gibt es nicht | »… § 15 Abs. 1 zweiter Satz, § 15 Abs. 5, § 27 Abs. 2, § 29 Abs. 1, § 31 Abs. 3, § 32 Abs. 3, § 35 Abs. 7, § 36, § 37 Abs. 1 oder 8, § 43 Abs. 2, 3, 4 oder 6, § 45 Abs. 3 …« |
| EisbG | § 157 Abs 1 | NOR40241102 | § 130 Abs. 2 | § 130 hat keine bezifferten Absätze; Abs 2 fehlt | »… gemäß Art. 22 Abs. 4 der Richtlinie 2007/59/EG zu entsprechen. (2) Das gemäß § 130 Abs. 2 zuständige Eisenbahnunternehmen hat der Behörde unverzüglich eine Kopie einer …« |
| LFG | § 28 Abs 3 | NOR40236152 | § 44 Abs. 6 oder 7 | § 44 hat nur Abs 1, 2, 3, 4, 5, 6; Abs 7 fehlt | »… Befähigung von sonstigem zivilen Luftfahrtpersonal auch von einer gemäß § 44 Abs. 6 oder 7 bewilligten Schule für sonstiges ziviles Luftfahrtpersonal erstattet werden …« |
| LFG | § 62 Abs 4 | NOR40280138 | 77 Abs. 1 lit. f | § 77 Abs 1 hat keine Litera; lit f fehlt | »Benützung eines Militärflugplatzes gemäß Abs. 3 sind die §§ 63, 64, 66, 74, 75, 77 Abs. 1 lit. f, 78, 79, 80a, 93 Abs. 1 Z 1, 94, 96b bis 96d, 134a, 135 Abs. 2 und 3, 136 Abs.« |
| LFG | § 77 Abs 1 Z 2 | NOR40280144 | § 72 Abs. 1 lit. d | § 72 Abs 1 hat keine Litera; lit d fehlt (§ 72 Abs 1 ist in Ziffern 1 bis 9 gegliedert; „lit. d“ kann auf eine frühere Gliederung in Buchstaben zurückgehen.) | »der Inhaber der Zivilflugplatz-Bewilligung nicht innerhalb des gemäß § 72 Abs. 1 lit. d festgesetzten Zeitraumes um die Betriebsaufnahmebewilligung angesucht hat oder« |
| LFG | § 87 Abs 1 | NOR40236170 | § 72 Abs. 1 lit. b | § 72 Abs 1 hat keine Litera; lit b fehlt (Wie LFG § 77: § 72 Abs 1 hat Z 1 bis 9, keine lit.) | »Rechte Dritter nicht weitergehend eingeschränkt werden dürfen als in dem gemäß § 72 Abs. 1 lit. b beziehungsweise § 83 Abs. 1 vorgesehenen Ausmaß.« |
| KDV | § 3o Abs 3 | NOR40039768 | §§ 3f und 3m | § 3m gibt es nicht | »… so darf ebenso wie für die Erfüllung der Bestimmungen der §§ 3f und 3m keine automatische Einrichtung verwendet sein, deren in Ruhe befindliche Teile« |
| KDV | § 20 Abs 2 Z 3 | NOR40232528 | § 30a Abs. 5 | § 30a gibt es nicht | »… Umwelt, Energie, Mobilität, Innovation und Technologie im Sinne des § 30a Abs. 5 in die Genehmigungsdatenbank eingeben, müssen dem Antrag keine …« |
| KDV | § 22 Abs 3 lit b | NOR40232532 | § 7h | § 7h gibt es nicht | »Absperrventiles, der Erwärmungsvorrichtung und der Druckminderungsvorrichtung (§ 7h), oder ein Nachweis, daß diese Vorrichtungen hinsichtlich ihrer Bauart und …« |
| KDV | § 22a Abs 3 | NOR40232533 | § 20 Abs. 5 | § 20 hat nur Abs 1, 2, 3, 4; Abs 5 fehlt | »… 4 KFG 1967 eingeholt wird, kann die Beibringung eines Befundes im Sinne des § 20 Abs. 5 angeordnet werden.« |
| KDV | § 23 Abs 2 | NOR40039836 | § 20 Abs. 5 | § 20 hat nur Abs 1, 2, 3, 4; Abs 5 fehlt | »Teilen, Ausrüstungs- oder Ausstattungsgegenständen gelten die Bestimmungen des § 20 Abs. 5 und des § 21 sinngemäß.« |
| KDV | § 67a lit e | NOR40039913 | § 19b Abs. 1 oder 3 | § 19b hat nur Abs 1, 2; Abs 3 fehlt | »eine Zugmaschine keine Schutzvorrichtung gemäß § 19b Abs. 1 oder 3 aufweist und sie zu der im § 22b Z 6 lit. a lit. dd angeführten Verwendung …« |
| KDV | § 67a lit e | NOR40039913 | § 22b Z 6 lit. a | § 22b hat Z 1, 2, 3; Z 6 fehlt | »… keine Schutzvorrichtung gemäß § 19b Abs. 1 oder 3 aufweist und sie zu der im § 22b Z 6 lit. a lit. dd angeführten Verwendung bestimmt ist.« |
| KBGG | § 16 | NOR40021467 | § 18 | § 18 gibt es nicht | »… der zuständige Krankenversicherungsträger den anderen, zur Rückzahlung gemäß § 18 verpflichteten Elternteil zu verständigen.« |
| KBGG | § 17 | NOR40021468 | § 18 Abs. 1 Z 1 und 2 | § 18 gibt es nicht | »… und Sozialversicherungsnummer des zweiten Elternteils bei Abgabepflicht gemäß § 18 Abs. 1 Z 1 und 2.« |
| VerG 2002 | § 19 Abs 4 | NOR40239115 | Abs. 1a und 2 | § 19 hat nur Abs 1, 2, 3, 4, 5, 6, 7; Abs 1a fehlt | »Inneres durch Verordnung festzulegen, wobei für das Verarbeiten von Daten gemäß Abs. 1a und 2 insbesondere vorzusehen ist, dass seitens des Empfängers sichergestellt wird, …« |
| UG | § 54a Abs 1 | NOR40261556 | Abs. 2 oder 2a | § 68 hat nur Abs 1, 2, 3; Abs 2a fehlt | »… Erweiterung es dient, aufgrund des § 68 Abs. 1 Z 1, 2, 3, 4, 5, 7 oder 8, Abs. 2 oder 2a erlischt auch die Zulassung zum Erweiterungsstudium. Der Abschluss des …« |
| TSchG | § 28 Abs 1 Z 4 | NOR40263551 | § 23 Z 5 | § 23 hat Z 1, 2, 3, 4; Z 5 fehlt | »Wochen vor der Veranstaltung, anzuzeigen. Die Zuständigkeit für Maßnahmen nach § 23 Z 5 richtet sich nach dem jeweiligen Veranstaltungsort.« |
| InvFG 2011 | § 137 Abs 3b | NOR40275941 | Abs. 138 | § 137 hat nur Abs 1, 2, 3, 3a, 3b, 4; Abs 138 fehlt (Vermutlich Schreibversehen für „§ 138 Abs. 9“ (steht als „Abs. 138 Abs. 9“); § 137 hat nur Abs 1 bis 4.) | »für die Übermittlung der Daten gemäß Abs. 3a durch Verordnung, nach Maßgabe von Abs. 138 Abs. 9 ein bestimmtes Format, zusätzlich beizufügende Metadaten und die …« |
| InvFG 2011 | § 137 Abs 3b | NOR40275941 | Abs. 9 | § 137 hat nur Abs 1, 2, 3, 3a, 3b, 4; Abs 9 fehlt (Vermutlich Schreibversehen für „§ 138 Abs. 9“ (steht als „Abs. 138 Abs. 9“); § 137 hat nur Abs 1 bis 4.) | »… der Daten gemäß Abs. 3a durch Verordnung, nach Maßgabe von Abs. 138 Abs. 9 ein bestimmtes Format, zusätzlich beizufügende Metadaten und die …« |
| InvFG 2011 | § 190 Abs 2 Z 3 | NOR40279217 | 38a Abs. 1 | § 38a gibt es nicht | »die Pflichten gemäß §§ 10 bis 35, 38a Abs. 1 und 2, 39 Abs. 1, 42 oder 45 dieses Bundesgesetzes, Art. 3 Abs. 4, Art. 9, Art.« |
| BörseG | § 38 Abs 4 | NOR40276882 | § 2 Abs. 2 | § 2 hat keine bezifferten Absätze; Abs 2 fehlt | »… erschlichen wurde, oder wenn der Emittent seine Pflichten gemäß den § 1, § 2 Abs. 2, § 24 Abs. 1 und 5 bis 7, §§ 119 bis 125, §§ 130 bis 135 und § 140 nicht …« |
| BVergG 2018 | § 64 Abs 4 | NOR40276061 | 44 Abs. 2 Z 2 | § 44 Abs 2 hat keine Ziffern; Z 2 fehlt | »… insbesondere Abstand genommen werden, wenn eine der in den §§ 37 Abs. 1 bzw. 44 Abs. 2 Z 2 genannten Voraussetzungen vorliegt.« |
| BVergG 2018 | § 131 Abs 3 | NOR40206832 | 44 Abs. 2 Z 2 | § 44 Abs 2 hat keine Ziffern; Z 2 fehlt | »… gemäß den §§ 35 Abs. 1 Z 4, 36 Abs. 1 Z 4, 7 und 8, 37 Abs. 1 Z 4 und 5 und 44 Abs. 2 Z 2 sowie für beschleunigte Verfahren gemäß den §§ 74 und 77. Bei Verfahren im …« |
| BVergG 2018 | § 143 Abs 2 Z 2 | NOR40276076 | 44 Abs. 2 Z 2 | § 44 Abs 2 hat keine Ziffern; Z 2 fehlt | »gemäß den §§ 35 Abs. 1 Z 4, 36 Abs. 1 Z 4, 7 oder 8, 37 Abs. 1 Z 4 oder 5 oder 44 Abs. 2 Z 2 durchgeführt wurde, oder« |
| MinBestG | § 43 Abs 5 | NOR40258675 | § 73 Z 4 | § 73 hat Z 1, 2; Z 4 fehlt | »Das Wahlrecht gemäß Abs. 1 ist im Mindeststeuerbericht (§ 73 Z 4) für das erste Geschäftsjahr auszuüben, in dem die Unternehmensgruppe über eine« |
| MinBestG | § 47 Abs 2 | NOR40258679 | § 3 Z 15 | § 3 hat keine Ziffern; Z 15 fehlt | »… der positiven Differenz in Prozentpunkten zwischen dem Mindeststeuersatz (§ 3 Z 15) und dem Effektivsteuersatz gemäß § 46 Abs. 1.« |
| Bgld. KanalabgabeG (Burgenland) | § 11 Abs 2 | LBG40015022 | Abs. 1 lit. c | § 11 Abs 1 hat keine Litera; lit c fehlt | »Zu den Errichtungskosten im Sinne des Abs. 1 lit. c zählen nicht« |
| Bgld. NG 1990 (Burgenland) | § 50 Abs 4 | LBG40021023 | 8 Abs. 1 lit. b | § 8 Abs 1 hat keine Litera; lit b fehlt | »Bewertung des öffentlichen Interesses an der beantragten Maßnahme (§§ 6 Abs. 5, 8 Abs. 1 lit. b, 18 Abs. 3 lit. c) erforderlich sind. Aufgabe der Beurteilung der Auswirkungen« |
| Bgld. NG 1990 (Burgenland) | § 50 Abs 4 | LBG40021023 | 18 Abs. 3 lit. c | § 18 Abs 3 hat keine Litera; lit c fehlt | »… Interesses an der beantragten Maßnahme (§§ 6 Abs. 5, 8 Abs. 1 lit. b, 18 Abs. 3 lit. c) erforderlich sind. Aufgabe der Beurteilung der Auswirkungen auf die Natur ist« |
| Bgld. NG 1990 (Burgenland) | § 72 Abs 2 | LBG40023014 | 8 Abs. 1 lit. b | § 8 Abs 1 hat keine Litera; lit b fehlt | »… geben, soferne diese die Grundlage für eine Bewilligung nach den §§ 6 Abs. 5, 8 Abs. 1 lit. b und 18 Abs. 3 lit. c ist.« |
| Bgld. NG 1990 (Burgenland) | § 72 Abs 2 | LBG40023014 | 18 Abs. 3 lit. c | § 18 Abs 3 hat keine Litera; lit c fehlt | »… die Grundlage für eine Bewilligung nach den §§ 6 Abs. 5, 8 Abs. 1 lit. b und 18 Abs. 3 lit. c ist.« |
| Bgld. RPG 2019 (Burgenland) | § 40 Abs 5 | LBG40029740 | Abs. 2a | § 40 hat nur Abs 1, 2, 3, 4, 5; Abs 2a fehlt | »… kann durch Verordnung die einzelnen gesonderten Widmungen gemäß Abs. 2 und Abs. 2a sowie deren inhaltliche Bestimmung festlegen.« |
| K-MBAG (Kärnten) | § 3 Abs 3 | LKT40010567 | Abs. 2 lit. d | § 3 Abs 2 hat keine Litera; lit d fehlt | »… gewerbsmäßigen Verwendung eines Motorfahrzeugs erzielten Einnahmen (Abs. 2 lit. d Z 1 bis 3 erster Fall) sind nach den Grundsätzen des § 131 Abs. 1 der …« |
| K-MBAG (Kärnten) | § 3 Abs 3 | LKT40010567 | Abs. 2 lit d | § 3 Abs 2 hat keine Litera; lit d fehlt | »… BGBl. Nr. 194/1961, fortlaufend aufzuzeichnen. Die Betriebsstunden (Abs. 2 lit d Z 1 bis 3 zweiter Fall) sind mittels Betriebsstundenzähler nachzuweisen. Diese« |
| NÖ KAG (Niederösterreich) | § 21 Abs 3 | LNO40074735 | § 91 | § 91 gibt es nicht | »NÖ Gesundheits- und Sozialfonds oder der NÖ Patienten- und Pflegeanwaltschaft (§ 91), soweit dies zur Wahrnehmung der diesen obliegenden Aufgaben erforderlich ist,« |
| NÖ KAG (Niederösterreich) | § 57 Abs 3 | LNO40052557 | § 49 Abs. 5 | § 49 hat nur Abs 1, 2, 3, 4; Abs 5 fehlt | »Den zur Honorarvereinbarung berechtigten Ärzten (§ 49 Abs. 5), die in einem öffentlich-rechtlichen oder dienstvertraglichen Dienstverhältnis« |
| NÖ KAG (Niederösterreich) | § 57 Abs 3 | LNO40052557 | § 49 Abs. 5 | § 49 hat nur Abs 1, 2, 3, 4; Abs 5 fehlt | »… Prozentsätze von den 50 % des Sondergebührenanteils der berechtigten Ärzte (§ 49 Abs. 5). Für die Aufteilung auf die im § 45 Abs. 3 genannten Ärzte ist § 45 Abs. 4 …« |
| NÖ KAG (Niederösterreich) | § 71 Abs 1 | LNO40011588 | § 87 Abs. 2 | § 87 hat keine bezifferten Absätze; Abs 2 fehlt | »… von Fondskrankenanstalten, soweit es sich nicht um Gemeindeverbände gemäß § 87 Abs. 2 handelt, im Jahre 2005 als Beitrag an den NÖ Gesundheits- und Sozialfonds zu …« |
| NÖ KAG (Niederösterreich) | § 79 Abs 1 | LNO40074835 | § 93 Abs. 1 | § 93 gibt es nicht | »… E die Bestimmung des § 83 Abs. 2; das Hauptstück H zur Gänze, ausgenommen § 93 Abs. 1; die Bestimmungen des Hauptstückes C wie folgt:« |
| NÖ ROG 2014 (Niederösterreich) | § 25 Abs 2 | LNO40086872 | § 15 Abs. 3 Z 1 bis 3 und 5 | § 15 Abs 3 hat Z 1, 2, 3, 4; Z 5 fehlt | »eine als Bauland gewidmete und noch nicht bebaute Fläche von Gefährdungen gem. § 15 Abs. 3 Z 1 bis 3 und 5 tatsächlich betroffen ist und die Beseitigung dieser Gefährdungen nicht …« |
| Oö. GSpAutG (Oberösterreich) | § 23a Abs 2 | LOO40020417 | § 15 Abs. 1 Z 6 | § 15 Abs 1 hat keine Ziffern; Z 6 fehlt | »§ 23 Abs. 1 haben rechtskräftig verhängte Geldstrafen wegen Übertretungen gemäß § 15 Abs. 1 Z 6 und die Landesregierung hat rechtskräftige Aufsichtsmaßnahmen wegen …« |
| Oö. GSpAutG (Oberösterreich) | § 23a Abs 2 | LOO40020417 | § 15 Abs. 1 Z 6 | § 15 Abs 1 hat keine Ziffern; Z 6 fehlt | »Landesregierung hat rechtskräftige Aufsichtsmaßnahmen wegen Übertretungen gemäß § 15 Abs. 1 Z 6 mitsamt der Identität der sanktionierten bzw. von der Aufsichtsmaßnahme …« |
| Oö. TourismusG 2018 (Oberösterreich) | § 27 Abs 4 | LOO40018487 | § 28 Abs. 4 | § 28 hat nur Abs 1, 2, 3; Abs 4 fehlt | »Soweit in einer Verordnung nach § 28 Abs. 4 nicht anderes bestimmt wird,« |
| Sbg. BauPolG 1997 (Salzburg) | § 23 Abs 1 Z 21 | LSB40025190 | § 19 Abs 4 | § 19 hat nur Abs 1, 2, 3; Abs 4 fehlt | »eine nach § 19 Abs 4 vorgeschriebene Überprüfung nicht durchführt oder die Ergebnisse einer solchen« |
| Steiermärkisches Jagdabgabegesetz (Steiermark) | § 6 | LST40009803 | § 3 Abs. 1 lit. a | § 3 Abs 1 hat keine Litera; lit a fehlt | »… sowie insbesondere über dessen Ergänzungen in Form von Nebenleistungen (§ 3 Abs. 1 lit. a) sind von den Bezirksverwaltungsbehörden mit einer Geldstrafe von bis zu € …« |
| Vorarlberger Wohnbauförderungsgesetz (Vorarlberg) | § 18 Abs 3 lit a | LVB40033016 | 19 Abs. 7 | § 19 hat nur Abs 1, 2, 3, 4, 5; Abs 7 fehlt | »… Staatsbürgerschaft nach den §§ 3 Abs. 2 lit. a, 10 Abs. 2, 15 und 19 Abs. 7,« |
| BO für Wien (Wien) | § 63 Abs 1 lit e | LWI40018197 | § 118e Abs. 4 | § 118e hat nur Abs 1, 2, 3; Abs 4 fehlt | »Einsetzbarkeit der Energieformen nach § 118b Abs. 2, § 118c Abs. 2 und 3 sowie § 118e Abs. 4 berücksichtigt wird, sowie bei Neu-, Zu- und Umbauten sowie bei größeren …« |
| Wr. KAG 1987 (Wien) | § 33a Abs 17 | LWI40017580 | Abs. 15 und 16 | § 33a hat nur Abs 1, 2, 3, 4, 5, 6, 7, 7a, 8, 9, 10, 11, 12, 13, 13a, 14, 15, 17; Abs 16 fehlt | »Die Abs. 15 und 16 gelten nur für Arzneimittelkommissionen von Krankenanstalten, deren …« |
| Wr. LAO 1990 (Wien) | § 26d Abs 1 | LWI40010854 | §§ 26a bis 26c | § 26a gibt es nicht; § 26c gibt es nicht | »Anspruch auf Karenz unter den in §§ 26a bis 26c genannten Voraussetzungen und Bedingungen hat, sofern im Folgenden nicht …« |
| Wr. LAO 1990 (Wien) | § 26d Abs 3 | LWI40010854 | §§ 26a oder 26b | § 26a gibt es nicht; § 26b gibt es nicht | »… hat er seinem Dienstgeber unverzüglich Beginn und Dauer der Karenz nach §§ 26a oder 26b bekannt zu geben. Unbeschadet des Ablaufs dieser Frist kann Karenz nach den §§« |
| Wr. LAO 1990 (Wien) | § 26d Abs 3 | LWI40010854 | §§ 26a oder 26b | § 26a gibt es nicht; § 26b gibt es nicht | »26b bekannt zu geben. Unbeschadet des Ablaufs dieser Frist kann Karenz nach den §§ 26a oder 26b vereinbart werden.« |
| Wr. LAO 1990 (Wien) | § 26d Abs 5 | LWI40010854 | §§ 26a und 26b | § 26a gibt es nicht; § 26b gibt es nicht | »… Pflege Anspruch auf Karenz im Ausmaß von sechs Monaten. Im Übrigen gelten die §§ 26a und 26b.« |
| Wr. LAO 1990 (Wien) | § 26d Abs 6 | LWI40010854 | §§ 26b und 26c | § 26b gibt es nicht; § 26c gibt es nicht | »Die §§ 26b und 26c sind mit der Maßgabe anzuwenden, dass an die Stelle des Begriffs „die Mutter“ …« |
| Wr. LAO 1990 (Wien) | § 54 Abs 5 | LWI40007696 | § 137 | § 137 gibt es nicht | »Betriebsteil so zusammengeschlossen werden, daß ein neuer Betrieb im Sinne des § 137 entsteht.« |
| W-BedG (Wien) | § 3 Abs 8 | LWI40017967 | Abs. 3a | § 3 hat nur Abs 1, 2, 3, 3b, 4, 5, 5a, 6, 6a, 7, 8, 9, 10, 11, 12; Abs 3a fehlt | »… auf einer Änderung der Rechts- und Verwaltungsvorschriften auf die gemäß Abs. 3a verwiesen wird, beruhen.« |
| WWBG (Wien) | § 16 Abs 1 Z 5 | LWI40017481 | § 3 Abs. 2 Z 1 bis 5 | § 3 Abs 2 hat keine Ziffern; Z 1 fehlt; § 3 Abs 2 hat keine Ziffern; Z 5 fehlt | »aktuelle Staatsangehörigkeit, Aufenthaltsstatus gemäß § 3 Abs. 2 Z 1 bis 5;« |

**Nachprüfung 14. 12. 2026 (Claude, Maschinenprüfung der Zielparagraphen):** In der Tabelle 3.1 stehen fünf Zeilen, bei denen der Zielparagraph selbst eine Anmerkung „aufgehoben“ trägt; sie gehören zu **A**, nicht zu E: ORF-G § 36 Abs 1 Z 3 lit b und § 39c (→ § 31 Abs 17a, „Abs. 13a … aufgehoben“ steht im Zielparagraphen, Abs 17a fehlt trotzdem; Einordnung noch von Hand zu lesen), StbG § 55 (→ §§ 53 oder 54), AÜG § 22c Abs 8 (→ § 17 Abs 3, „Abs. 2 bis 7 aufgehoben“; das Werkzeug erkennt den Bereich „2 bis 7“ in der Anmerkung nicht) und WRG § 32 Abs 1 (→ Abs 8). Die übrigen Zeilen haben im Zielparagraphen keine Aufhebungsanmerkung. Zwei davon am RIS-Text bestätigt: ErdgasAbgG § 3 hat nur Abs 1 und 2 (Verweis in § 6 Abs 6 auf Abs 3), IESG § 5 hat nur Abs 1 und 2 (Verweis in § 14a Abs 1 auf Abs 5).

### 3.2 E2: Ziffer oder Litera gibt es, aber in einem anderen Absatz (21 Stellen)

Hier fehlt das Ziel nicht ganz: die Ziffer oder Litera steht in einem anderen Absatz derselben Bestimmung (in der Spalte „Befund“ der Absatz,
in dem das Werkzeug sie nicht gefunden hat). Das ist entweder ein falscher Absatz im Verweis (z. B. nach Einfügung eines Absatzes „1a“) oder
eine Gliederung, die das Werkzeug nicht richtig zerlegt. Jede Stelle muss gelesen werden; sicherer als E ist keine davon.

| Gesetz | Stelle im Text | NOR der Stelle | Verweis | Befund am Ziel | Zitat |
|---|---|---|---|---|---|
| ORF-G | § 21 Abs 1 Z 6a | NOR40254110 | § 23 Abs. 1 Z 1a | § 23 Abs 1 hat keine Ziffern; Z 1a fehlt | »die Genehmigung des Qualitätssicherungssystems (§ 23 Abs. 1 Z 1a);« |
| VBG | § 54a Abs 4 Z 2 | NOR40274547 | § 52 Abs. 2 Z 2 | § 52 Abs 2 hat keine Ziffern; Z 2 fehlt | »… aufweist, gebührt eine Dienstzulage, wenn sie oder er das Erfordernis nach § 52 Abs. 2 Z 2 erfüllt. Ab Erlangung der Lehrbefugnis als Universitätsdozentin oder …« |
| PG 1965 | § 17 Abs 2f Z 1 | NOR40265371 | § 6 Abs. 2 lit. a | § 6 Abs 2 hat keine Litera; lit a fehlt | »… verstorbenen Beamten, das das 27. Lebensjahr noch nicht vollendet hat, gemäß § 6 Abs. 2 lit. a oder« |
| BSVG | § 33d Abs 2 | NOR40050045 | § 107 Abs. 9 Z 2 | § 107 Abs 9 hat keine Ziffern; Z 2 fehlt | »… und für eine vorgeschriebene Ausbildung nach dem Hochschulstudium (§ 107 Abs. 9 Z 2) betreffen, den anderen Beiträgen nach § 107 Abs. 9 vor.« |
| BSVG | § 71 Abs 3 | NOR40204964 | 148y Abs. 1 Z 2 | § 148y Abs 1 hat keine Ziffern; Z 2 fehlt | »… gebühren, sowie Kosten(Teil)ersätze für Ersatzarbeitskräfte gemäß §§ 148u und 148y Abs. 1 Z 2 nach Arbeitsunfällen oder Berufskrankheiten von Versicherten gemäß § 3 Abs. 1 Z« |
| BSVG | § 73 Abs 2 | NOR40114618 | 148y Abs. 1 Z 2 | § 148y Abs 1 hat keine Ziffern; Z 2 fehlt | »… § 93 sowie auf Kosten(Teil)ersätze für Ersatzarbeitskräfte gemäß §§ 148u und 148y Abs. 1 Z 2 steht nach dem Tod eines Versicherten den im Abs. 1 genannten Personen bzw. …« |
| BSVG | § 148y Abs 4 | NOR40006224 | Abs. 1 Z 4 | § 148y Abs 1 hat keine Ziffern; Z 4 fehlt | »Bei der Durchführung der Maßnahmen nach Abs. 1 Z 4 bzw. nach Abs. 3 hat der Versicherungsträger, soweit er die Durchführung dieser« |
| VKG | § 8b Abs 3 Z 2 | NOR40178154 | § 2 Abs. 1 Z 2 | § 2 Abs 1 hat keine Ziffern; Z 2 fehlt | »… Wochen nach der Geburt, wenn die Mutter nicht Arbeitnehmerin ist (Fälle des § 2 Abs. 1 Z 2), angetreten werden. In diesem Fall hat der Arbeitnehmer dies dem Arbeitgeber …« |
| KAKuG | § 57 Abs 4 Z 1 | NOR40258578 | Abs. 2 Z 1 | § 57 Abs 2 hat keine Ziffern; Z 1 fehlt | »Mittel gemäß Abs. 1 Z 1 bzw. Abs. 2 Z 1,« |
| KAKuG | § 57 Abs 4 Z 2 | NOR40258578 | Abs. 2 Z 2 | § 57 Abs 2 hat keine Ziffern; Z 2 fehlt | »9,29% der Mittel gemäß Abs. 1 Z 2 bzw. Abs. 2 Z 2,« |
| KAKuG | § 57 Abs 4 Z 3 | NOR40258578 | Abs. 2 Z 2, 4 | § 57 Abs 2 hat keine Ziffern; Z 2 fehlt; § 57 Abs 2 hat keine Ziffern; Z 4 fehlt | »2,87% der Mittel gemäß Abs. 1 Z 2 bzw. Abs. 2 Z 2, 4. 83.573.759,29 Euro gemäß Abs. 3,« |
| KAKuG | § 57 Abs 4 Z 5 | NOR40258578 | Abs. 2 Z 2 | § 57 Abs 2 hat keine Ziffern; Z 2 fehlt | »49,14% der Mittel gemäß Abs. 1 Z 2 bzw. Abs. 2 Z 2 nach Maßgabe des § 59c und nach Abzug der Mittel zur Förderung des …« |
| KAKuG | § 57 Abs 4 Z 6 | NOR40258578 | Abs. 2 Z 2 | § 57 Abs 2 hat keine Ziffern; Z 2 fehlt | »38,70% der Mittel gemäß Abs. 1 Z 2 bzw. Abs. 2 Z 2.« |
| KAKuG | § 58 Abs 1 | NOR40093970 | § 57 Abs. 2 Z 1 | § 57 Abs 2 hat keine Ziffern; Z 1 fehlt | »… Bundesabgaben zu überweisen. Bis zur Ermittlung der Anteile gemäß § 57 Abs. 2 Z 1 sind vorläufige Werte auf Basis einer aktuellen Prognose heranzuziehen. Die …« |
| KAKuG | § 59 Abs 2 | NOR40258579 | § 57 Abs. 2 Z 1 | § 57 Abs 2 hat keine Ziffern; Z 1 fehlt | »… Bundesabgaben zu überweisen. Bis zur Ermittlung der Anteile gemäß § 57 Abs. 2 Z 1 sind vorläufige Werte auf Basis einer aktuellen Prognose heranzuziehen. Die …« |
| LFG | § 121a Z 3 | NOR40280162 | § 119 Abs. 1 Z 2 bis 4 | § 119 Abs 1 hat keine Ziffern; Z 2 fehlt; § 119 Abs 1 hat keine Ziffern; Z 4 fehlt | »die Übernahme von Aufgaben gemäß § 119 Abs. 1 Z 2 bis 4 oder von sonstigen Aufgaben der Luftraumorganisation für Lufträume außerhalb …« |
| UG | § 122 Abs 2 Z 11 | NOR40055872 | § 94 Abs. 3 Z 6 | § 94 Abs 3 hat Z 1, 2, 3, 4, 5; Z 6 fehlt | »… organisationsrechtlich als Ärztinnen und Ärzte in Facharztausbildung gemäß § 94 Abs. 3 Z 6 dieses Bundesgesetzes;« |
| BörseG | § 110 Abs 8 | NOR40275956 | Abs. 2 Z 3 | § 110 Abs 2 hat keine Ziffern; Z 3 fehlt | »Die FMA hat ESMA Sanktionen gemäß Abs. 1, die zwar verhängt, aber gemäß Abs. 2 Z 3 nicht bekanntgemacht wurden, sowie sämtliche Rechtsmittel im Zusammenhang mit …« |
| Bgld. RPG 2019 (Burgenland) | § 24 Abs 7 | LBG40029737 | Abs. 1 Z 2 | § 24 Abs 1 hat keine Ziffern; Z 2 fehlt | »erscheint, kann stattdessen eine Baulandmobilisierungsvereinbarung im Sinne des Abs. 1 Z 2 mit einer Bebauungs- und Optionsfrist von maximal drei Jahren abschließen. Die« |
| Oö. KAG 1997 (Oberösterreich) | § 12 Abs 5 | LOO40008558 | Abs. 4 Z 1 | § 12 Abs 4 hat keine Ziffern; Z 1 fehlt | »… Krankenanstalt sind jedenfalls überdies zum festgestellten Sachverhalt gemäß Abs. 4 Z 1 zu hören, wenn dieser vom Beschwerdevorbringen abweicht. Auf Verlangen ist die« |
| Oö. TourismusG 2018 (Oberösterreich) | § 68 Abs 1 | LOO40022324 | § 64 Abs. 1 Z 3 | § 64 Abs 1 hat keine Ziffern; Z 3 fehlt | »… eines deutlich gekennzeichneten Schischulbüros und eines im Sinn des § 64 Abs. 1 Z 3 geeigneten Sammelplatzes sowie der notwendigen Sicherungseinrichtungen, …« |

## 4. Grenzen der Einordnung

* Das Werkzeug prüft, ob die Stelle **da ist**, nicht, ob sie das Gemeinte ist (EPG § 5 Abs 2 bleibt unerkannt).
* Die Einordnung A/E/F/Ü ist von Hand nach Lesen der Kontexte entstanden, nicht von einem Regelwerk im Werkzeug; Unsicheres steht als
  F oder E2, nicht als E. Verweise, die das Werkzeug als „unsicher“ (14,406) führt, wurden nicht durchgesehen.
* Übergangsrecht: Bei E wurde nur nach Anmerkungen und Außerkrafttreten gesucht. Es ist denkbar, dass ein Verweis auf eine nicht mehr
  geltende Stelle nach einer Übergangsbestimmung („ist weiter anzuwenden“) gewollt ist (so bei VfGG § 5b → § 5, eingeordnet Ü).
  Zwei Funde aus der ersten Durchsicht (EuWO § 74 Abs 3 → § 70 Abs 2, LFG § 57a Abs 4 → § 120d Abs 2) sind **A**: das Ziel steht in der
  Inkrafttretensbestimmung als „tritt außer Kraft“.
* Zwei Gesetze (K-ZWAG 2027, Sbg. ZWAG-Höchstbeträge 2027) sind nicht in Kraft und wurden nicht geprüft.

## 5. Häufige Fehlalarmursachen (mehr als 5 Treffer im Erstlauf) und was daraus wurde

Erstlauf 610 Treffer, nach den Korrekturen 502. Mit Test behoben (`verify/test_verweise.py`, 74 Tests, vorher 69):

1. **Absätze der Tarifpost** (GebG 1957: 70 Treffer, danach 2): „Abs.“ nach „Tarifpost“ im selben Satz ist keine Absatzangabe der Bestimmung;
   Bestimmungen mit mindestens drei „Tarifpost n“ haben Absätze je Tarifpost (`test_absatz_einer_tarifpost`, `test_tarif_paragraph_hat_absaetze_je_tarifpost`).
2. **Ziffern ohne Listenzeichen im RIS** („1.“ als Absatztext, z. B. GrStG § 1 Abs 2, VoGrG, EStG): Parser erkennt „1.“ und „a)“ am Anfang eines
   Absatzes als Ziffer/Litera, wenn die Zählung passt (`test_ziffern_ohne_listenzeichen`).
3. **Ziffern oder Litera im Fließtext** („… 1. mit anderen als H-Lampen … 2. mit H-Lampen …“): Verweis wird „unsicher“ statt „existiert nicht“ (`test_ziffern_im_fliesstext`).
4. **Landeskürzel vor dem Gesetzesnamen** („§ 55 Z 8 Oö. LBG“ meint ein anderes Gesetz): `test_gesetz_eines_landes_mit_kuerzel`.

Nur dokumentiert (jede Ursache mit mehr als 5 Treffern, eine Heuristik ohne Gegenbeispiele ließ sich nicht sicher bauen):

| Ursache | Treffer (F) | Beispiele |
|---|---:|---|
| Verweis auf ein anderes Gesetz, das weit vor dem Verweis im Satz oder nur aus dem Sinn folgt (kein Gesetzeswort davor) | mindestens 59 | VBG → BDG/GehG (33), BPGG → EStG (7), VAbstG und VBefrG → NRWO (10), BKUVG → ASVG (5), BörseG und WAG → StPO („§ 102 Abs. 2 Z 2 bis 4“) |
| Ziffer oder Litera mit anderem Listenzeichen („a.“ statt „a)“, „4. 83.573 Euro“ ohne Absatzmarke, Litera unter Ziffer ohne Einrückung, Absatz „(2)“ mitten im Satz) | etwa 12 | KAKuG § 57 Abs 4 Z 4, NÖ Jagdgesetz § 95 Abs 1 Z 6, StROG § 30 Abs 1 Z 5 und § 39, VBO 1995 § 14, Sbg. NSchG § 5 Z 10 |
| Relativer „Abs.“ nach einem anderen Paragraphen in einer Aufzählung („§ 12 Abs. 1, Abs. 2 1. und 3. Punkt, Abs. 3 bis 6 …“) | 8 | NÖ Fischereigesetz § 2, GOG-NR § 74f, BMSVG § 1, StNAG |
| Kleinere Ursachen (je höchstens 5 Treffer): Zahlen nach „Abs.“ („Abs. 4 oder 15 Millionen Euro“), Fundstellenangaben in Anmerkungen, „bis einschließlich“, Verweis auf Anhang einer EU-Verordnung | 10 | BörseG § 156, GebG § 26, AbgEO § 53, BVergG § 86 („Anhang XI Abs. 2 Z 4“) |
| Nicht in Kraft befindliche Bestimmungen des Gesetzes selbst (Ü, nicht F) | 15 | ElWG §§ 128 bis 133 (Inkrafttreten 31. 12. 2026) |

Für die erste Ursache bräuchte es eine Satzanalyse („die §§ … des BDG“). Das wird erst mit dem Aufbau eines Verweisgraphen
über Gesetze hinweg sinnvoll; hier genügt die Auszeichnung von Hand.

## 6. Hash der Normtexte (#912)

* **Hash-Art `norm-text-v1`** (SHA-256 über den normalisierten Text der Bestimmung aus der Gesamtfassung; Normalisierung: RIS-Anmerkungen
  „(Anm.: …)“ entfernt, NFC, weiche Trennstriche weg, geschützte Leerzeichen und Gedankenstriche vereinheitlicht, Leerraum zusammengefasst).
* `python3 tools/ris.py stand --hash-nachtragen --datum 2026-12-13`: **4232 von 4509 Normen** haben jetzt `hash`, `hash_art`, `hash_stand`;
  `git diff --numstat stand.json` = 12696 hinzugefügte, 0 entfernte Zeilen (4232 × 3 Felder, sonst nichts verändert). Ein zweiter Aufruf ergibt
  „0 neu, 4232 unverändert, 0 abweichend“.
* **277 ohne Hash**: 222 ausgeschlossen (127 mit `bekannt`, d. h. der gespeicherte NOR ist nicht die aktuelle Fassung; 45 `ausser_kraft`
  vor dem Stichtag; 36 Anlagen; 14 `gilt_ab` nach dem Stichtag) und 55 nicht eindeutig zuordenbar (34 „§ 0“ ohne Paragraphen, z. B. MRK, BVG, WMG-VO;
  21 mit anderer Bezeichnung im RIS, z. B. „Art 1 § 2“ statt „§ 2“ bei „Aufwertung und Anpassung 2026“, WMG-VO 2026, BEinstG Art. 2 § 27,
  MRK Art 5/6; mehrdeutig: ASVG § 828, AbgEO § 2, IG-L § 2, GGG § 2 und § 6).
* Annahme: der gespeicherte NOR (Stand 2026-12-09) ist noch die aktuelle Fassung (Stichtag der Gesamtfassung 2026-12-13); wo `bekannt` steht, gibt es keinen Hash.
* Gate: `verify/hash_gate.py` (in `verify/check_sources.sh`, Abschnitt 9) prüft offline Format, bekannte Hash-Art und Alles-oder-nichts je Norm; Zählwerk
  `verify/hash_bestand.json` (`normen_ohne_hash`: 277, darf nur sinken). `python3 tools/ris.py stand --hash-pruefen` holt neu und meldet GEÄNDERT
  mit Wortvergleich; es ist **nicht** im Gate. Probelauf am ABGB: 255 Normen, 0 geändert, 1 Abfrage.

## 7. Anmerkungen

* Auffällig ist, dass viele E-Funde in Verweislisten stehen (Strafbestimmungen und Ausnahmekataloge: GuKG § 105, ÄrzteG § 199, InvFG § 190,
  VBG § 49l/§ 49s, WRG § 137, KDV § 67a), also in Aufzählungen, in denen bei der Aufhebung eines Paragraphen leicht ein Verweis stehen bleibt.
* Acht Treibstoffpreisabfederungsverordnungen und weitere 404-Gesetze sind in `stand.json` als außer Kraft geführt (Abschnitt 2); K-ZWAG 2027 und
  Sbg. ZWAG-Höchstbeträge 2027 sind für den Stichtag noch nicht in Kraft.
* Die Verweisprüfung läuft nur auf Wunsch (nicht im Gate, nicht in `lean.yml`); ein Gesamtlauf kostet rund 580 Abfragen und etwa eine Stunde bei 3 Sekunden Pause.

## 8. Tabelle je Gesetz (615 geprüfte Gesetze)

Spalten: Bestimmungen und Verweise im Gesetz; „existiert“, „existiert nicht“ (gesamt) und davon A, E, E2, bekannt, F, Ü, offen; „unsicher“.
Übersprungene Verweise (anderes Gesetz) sind nicht aufgeführt.

| Gesetz | Land | Gesetzesnummer | Bestimmungen | Verweise | existiert | existiert nicht | A | E | E2 | bekannt | F | Ü | offen | unsicher |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Abgabe von Zuwendungen | Bund | 10004219 | 3 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ABGB | Bund | 10001622 | 1380 | 586 | 541 | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 | 42 |
| AbgEO | Bund | 10003825 | 103 | 164 | 159 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 4 |
| AbglufBG | Bund | 10003917 | 11 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| AHG | Bund | 10000227 | 25 | 32 | 29 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| AKG | Bund | 10008787 | 105 | 240 | 225 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 15 |
| AktG | Bund | 10002070 | 317 | 986 | 949 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 36 |
| AlkStG 2022 | Bund | 10004876 | 97 | 437 | 414 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23 |
| ALSAG | Bund | 10010583 | 46 | 299 | 265 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 33 |
| AlVG 1977 | Bund | 10008407 | 93 | 1167 | 1024 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 143 |
| AMG | Bund | 10010441 | 187 | 1128 | 999 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 128 |
| AMPFG | Bund | 10008903 | 21 | 220 | 165 | 3 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 52 |
| AMSG | Bund | 10008905 | 94 | 300 | 270 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30 |
| AngG | Bund | 10008069 | 51 | 85 | 81 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| Anpassungsfaktor 2020 (BGBl. II Nr. 308/2019) | Bund | 20010783 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2021 (BGBl. II Nr. 481/2020) | Bund | 20011328 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2022 (BGBl. II Nr. 485/2021) | Bund | 20011702 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2023 (BGBl. II Nr. 371/2022) | Bund | 20012034 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2024 (BGBl. II Nr. 309/2023) | Bund | 20012380 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2025 (BGBl. II Nr. 291/2024) | Bund | 20012718 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2026 (BGBl. II Nr. 226/2025) | Bund | 20012989 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Anpassungsfaktor 2027 (BGBl. II Nr. 308/2026) | Bund | 20013319 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| APflG | Bund | 20009604 | 22 | 60 | 60 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| APG | Bund | 20003831 | 49 | 250 | 242 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| ApoG | Bund | 10010169 | 94 | 415 | 387 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 28 |
| APSG | Bund | 10008788 | 32 | 78 | 76 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| ArbVG | Bund | 10008329 | 284 | 1285 | 1258 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 26 |
| ARG | Bund | 10008541 | 50 | 191 | 175 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 16 |
| ASchG | Bund | 10008910 | 137 | 789 | 694 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 95 |
| ASGG | Bund | 10000813 | 123 | 295 | 281 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 13 |
| AStG | Bund | 20009242 | 36 | 46 | 45 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| ASVG | Bund | 10008147 | 1121 | 9061 | 7689 | 30 | 13 | 0 | 0 | 17 | 0 | 0 | 0 | 1342 |
| AsylG 2005 | Bund | 20004240 | 61 | 643 | 377 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 265 |
| Aufwertung und Anpassung 2026 (BGBl. II Nr. 263/2025) | Bund | 20013024 | 17 | 156 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 156 |
| AuslBG | Bund | 10008365 | 67 | 704 | 578 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 124 |
| AußStrG | Bund | 20003047 | 267 | 320 | 310 | 3 | 2 | 0 | 0 | 1 | 0 | 0 | 0 | 7 |
| AVG | Bund | 10005768 | 108 | 361 | 311 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 50 |
| AVRAG | Bund | 10008872 | 48 | 293 | 227 | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 | 63 |
| AWG 2002 | Bund | 20002086 | 170 | 1983 | 1915 | 4 | 1 | 0 | 0 | 0 | 3 | 0 | 0 | 64 |
| AZG | Bund | 10008238 | 79 | 660 | 605 | 9 | 1 | 0 | 0 | 8 | 0 | 0 | 0 | 46 |
| AÜG | Bund | 10008655 | 38 | 164 | 150 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 13 |
| B-VG | Bund | 10000138 | 223 | 978 | 878 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 100 |
| BAG | Bund | 10006276 | 80 | 592 | 570 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 22 |
| BAO | Bund | 10003940 | 397 | 1483 | 1397 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 86 |
| BauRG | Bund | 10001732 | 23 | 11 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| BBezG | Bund | 10001475 | 28 | 105 | 103 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| BBG | Bund | 10008713 | 66 | 269 | 237 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 32 |
| BDG 1979 | Bund | 10008470 | 517 | 3194 | 2743 | 4 | 2 | 0 | 0 | 2 | 0 | 0 | 0 | 447 |
| BehindertenpassV | Bund | 20008748 | 8 | 27 | 24 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| BEinstG | Bund | 10008253 | 73 | 509 | 483 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 26 |
| BewG 1955 | Bund | 10003860 | 132 | 341 | 308 | 5 | 0 | 0 | 0 | 5 | 0 | 0 | 0 | 28 |
| Bewährungshilfegesetz | Bund | 10002137 | 49 | 83 | 78 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| BezBegrBVG | Bund | 10001474 | 13 | 82 | 82 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BezügeG | Bund | 10000513 | 103 | 567 | 514 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 53 |
| BFA-VG | Bund | 20007944 | 64 | 335 | 297 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 38 |
| BGBlG | Bund | 20002988 | 18 | 34 | 34 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BierStG 2022 | Bund | 10004874 | 54 | 298 | 294 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| BKUVG | Bund | 10008215 | 373 | 1574 | 1387 | 6 | 1 | 0 | 0 | 0 | 5 | 0 | 0 | 181 |
| BMSVG | Bund | 20002088 | 94 | 634 | 568 | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 62 |
| BPGG | Bund | 10008859 | 79 | 580 | 548 | 7 | 0 | 0 | 0 | 0 | 7 | 0 | 0 | 25 |
| BPräsWG | Bund | 10000494 | 43 | 270 | 264 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| BSpG | Bund | 10004829 | 25 | 75 | 75 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BStMG 2002 | Bund | 20002090 | 48 | 374 | 366 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| BSVG | Bund | 10008431 | 531 | 3851 | 3277 | 7 | 2 | 0 | 4 | 0 | 1 | 0 | 0 | 567 |
| BTVG | Bund | 10003474 | 20 | 75 | 75 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BUAG | Bund | 10008275 | 96 | 823 | 761 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 61 |
| BUAG-Zuschlagsverordnung | Bund | 20007039 | 8 | 31 | 30 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| BVergG 2018 | Bund | 20010295 | 400 | 1222 | 1169 | 7 | 2 | 3 | 0 | 0 | 2 | 0 | 0 | 46 |
| BVG Altersgrenzen | Bund | 10008799 | 6 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BVG Beitritt Österreichs zur Europäischen Union | Bund | 10001317 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BVG Kinderrechte | Bund | 20007136 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BVG Rassendiskriminierung | Bund | 10000533 | 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BVwAbgV 1983 | Bund | 10005545 | 9 | 8 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| BWAG | Bund | 10003924 | 16 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BWG | Bund | 10004827 | 276 | 3925 | 3206 | 12 | 9 | 0 | 0 | 3 | 0 | 0 | 0 | 707 |
| BörseG | Bund | 20009944 | 192 | 989 | 931 | 7 | 1 | 1 | 1 | 0 | 4 | 0 | 0 | 51 |
| DBA-Entlastungsverordnung | Bund | 20004176 | 7 | 7 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| DHG | Bund | 10008209 | 12 | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| DiStG 2020 | Bund | 20010780 | 9 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Disziplinarstatut für Rechtsanwälte und Rechtsanwaltsanwärter | Bund | 10002940 | 97 | 152 | 143 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 9 |
| DMSG 1923 | Bund | 10009184 | 51 | 244 | 233 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| DSG | Bund | 10001597 | 77 | 398 | 326 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 72 |
| E-GovG | Bund | 20003230 | 44 | 319 | 300 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19 |
| EAG | Bund | 20011619 | 113 | 583 | 577 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| EAG-Investitionszuschüsseverordnung-Strom | Bund | 20012195 | 20 | 88 | 83 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| EAVG 2012 | Bund | 20007799 | 14 | 25 | 25 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ECG | Bund | 20001703 | 31 | 37 | 31 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| EFZG | Bund | 10008308 | 13 | 54 | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 14 |
| EheG | Bund | 10001871 | 120 | 115 | 91 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 23 |
| EinschätzungsV | Bund | 20006879 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| EinstV | Bund | 10009142 | 10 | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| EisbBFG | Bund | 20008278 | 35 | 48 | 35 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 13 |
| EisbG | Bund | 10011302 | 389 | 702 | 649 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 52 |
| EisbKrV 2012 | Bund | 20007888 | 117 | 268 | 266 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| EKBFG | Bund | 20012142 | 10 | 30 | 30 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| EKBSG | Bund | 20012141 | 13 | 57 | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| EKEG | Bund | 20002949 | 20 | 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| EKHG | Bund | 10001981 | 32 | 24 | 23 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| ElAbgG | Bund | 10005027 | 10 | 81 | 76 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| Elementarpädagogik für die Kindergartenjahre 2022/23 bis 2026/27 (Bund – Länder) | Bund | 20012012 | 29 | 64 | 62 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| ElWG | Bund | 20013066 | 191 | 884 | 854 | 16 | 0 | 0 | 0 | 0 | 1 | 15 | 0 | 14 |
| EnAbgVergG | Bund | 10005029 | 6 | 32 | 32 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Entgeltrichtlinienverordnung 1994 | Bund | 10012450 | 25 | 69 | 68 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| EO | Bund | 10001700 | 631 | 912 | 862 | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 48 |
| EPG | Bund | 20006586 | 48 | 61 | 60 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| ErbStG 1955 | Bund | 10003850 | 43 | 113 | 111 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| ErdgasAbgG | Bund | 10005028 | 10 | 41 | 36 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 4 |
| Erneuerbaren-Förderpauschale-Verordnung 2025 | Bund | 20012807 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ESAEG | Bund | 20009251 | 69 | 340 | 323 | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| EStG 1988 | Bund | 10004570 | 188 | 3350 | 3097 | 14 | 4 | 0 | 0 | 10 | 0 | 0 | 0 | 239 |
| EuWEG | Bund | 10001437 | 22 | 130 | 123 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 7 |
| EuWO | Bund | 10001436 | 97 | 512 | 501 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| EWG | Bund | 20012541 | 7 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F-VG 1948 | Bund | 10003819 | 19 | 32 | 32 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| FAG 2024 | Bund | 20012472 | 37 | 114 | 112 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| FAGG | Bund | 20008847 | 35 | 142 | 139 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| FamZeitbG | Bund | 20009586 | 13 | 34 | 34 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Feststellung der Ausgleichstaxe 2026 | Bund | 20013040 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Feuerschutzsteuergesetz 1952 | Bund | 10003831 | 10 | 29 | 24 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| Finanzielle Ansprüche der Anspruchsberechtigten 2026 | Bund | 20013253 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| FinStrG | Bund | 10003898 | 304 | 1010 | 967 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 43 |
| FLAG 1967 | Bund | 10008220 | 119 | 742 | 646 | 2 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 94 |
| FlexKapGG | Bund | 20012473 | 30 | 50 | 50 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| FlugAbgG | Bund | 20007051 | 19 | 55 | 53 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 |
| FM-GwG | Bund | 20009769 | 60 | 383 | 345 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 37 |
| ForstG | Bund | 10010371 | 157 | 1014 | 951 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 63 |
| FPG | Bund | 20004241 | 130 | 1128 | 941 | 3 | 1 | 0 | 0 | 2 | 0 | 0 | 0 | 184 |
| FreiwG | Bund | 20007753 | 52 | 134 | 126 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| FristenÜbk | Bund | 10000765 | 15 | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| FSG | Bund | 10012723 | 59 | 883 | 821 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 60 |
| FSG-GV | Bund | 10012726 | 29 | 87 | 81 | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 4 |
| GBG 1955 | Bund | 10001941 | 147 | 104 | 101 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| GebG 1957 | Bund | 10003882 | 54 | 518 | 297 | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 219 |
| GehG 1956 | Bund | 10008163 | 314 | 5382 | 4618 | 10 | 1 | 0 | 0 | 9 | 0 | 0 | 0 | 754 |
| GelverkG | Bund | 10007795 | 35 | 148 | 142 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 5 |
| GenG | Bund | 10001680 | 96 | 112 | 91 | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 19 |
| GenRevG | Bund | 10003456 | 58 | 118 | 115 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| GewO 1994 | Bund | 10007517 | 358 | 3413 | 3186 | 16 | 7 | 0 | 0 | 9 | 0 | 0 | 0 | 211 |
| GGG | Bund | 10002667 | 67 | 273 | 243 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30 |
| GKTG | Bund | 10002206 | 33 | 36 | 36 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| GKTG-Zuschlag 2010 | Bund | 20012553 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| GKTG-Zuschlag 2023 | Bund | 20012555 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| GlBG | Bund | 20003395 | 72 | 258 | 256 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| GmbHG | Bund | 10001720 | 154 | 191 | 173 | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 16 |
| GOG-NR | Bund | 10000576 | 160 | 558 | 540 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 17 |
| GRBG | Bund | 10001156 | 14 | 5 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| GrEStG 1987 | Bund | 10004531 | 21 | 206 | 176 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30 |
| GrStG 1955 | Bund | 10003845 | 43 | 80 | 79 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| GSchG | Bund | 10002954 | 24 | 41 | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| GSpG | Bund | 10004611 | 81 | 518 | 494 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24 |
| GSVG | Bund | 10008422 | 501 | 3765 | 3209 | 4 | 0 | 0 | 0 | 4 | 0 | 0 | 0 | 552 |
| GuKG | Bund | 10011026 | 108 | 501 | 420 | 5 | 2 | 3 | 0 | 0 | 0 | 0 | 0 | 76 |
| HausrG | Bund | 10000005 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| HBeG | Bund | 20005362 | 9 | 10 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| HeimAufG | Bund | 20003231 | 28 | 36 | 36 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| HeizKG | Bund | 10007277 | 37 | 143 | 141 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| HGG 2001 | Bund | 20001214 | 63 | 329 | 272 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 56 |
| HSG 2014 | Bund | 20008892 | 72 | 266 | 254 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 12 |
| Höhe der Arbeitsvergütung der Strafgefangenen | Bund | 20013082 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| IESG | Bund | 10008418 | 36 | 519 | 484 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 34 |
| IFG | Bund | 20012537 | 21 | 27 | 24 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| IG-L | Bund | 10011027 | 54 | 296 | 286 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| Inflationsanpassungsverordnung 2027 | Bund | 20013291 | 5 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| InvFG 2011 | Bund | 20007389 | 219 | 1531 | 1453 | 10 | 7 | 3 | 0 | 0 | 0 | 0 | 0 | 68 |
| IO | Bund | 10001736 | 399 | 551 | 539 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| JGG 1988 | Bund | 10002825 | 72 | 173 | 170 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 2 |
| JN | Bund | 10001697 | 160 | 130 | 106 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 23 |
| KAKuG | Bund | 10010285 | 146 | 644 | 610 | 12 | 2 | 0 | 7 | 0 | 3 | 0 | 0 | 22 |
| KartG | Bund | 20004174 | 119 | 264 | 256 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| KBGG | Bund | 20001474 | 62 | 438 | 399 | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 37 |
| KDD-G | Bund | 20012478 | 11 | 120 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 103 |
| KDV | Bund | 10011385 | 217 | 860 | 752 | 11 | 1 | 7 | 0 | 0 | 0 | 0 | 3 | 97 |
| KFG 1967 | Bund | 10011384 | 186 | 2273 | 2110 | 4 | 3 | 0 | 0 | 1 | 0 | 0 | 0 | 159 |
| KflG | Bund | 20000098 | 72 | 256 | 253 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| KfzStG 1992 | Bund | 10004742 | 11 | 64 | 58 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| KGG 1992 | Bund | 10001162 | 21 | 70 | 60 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| KHVG 1994 | Bund | 10012323 | 53 | 134 | 131 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Kinder-EinstV | Bund | 20009626 | 12 | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| KJBG 1987 | Bund | 10008632 | 43 | 157 | 150 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 7 |
| KMG | Bund | 20010729 | 38 | 138 | 130 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| KohleAbgG | Bund | 20002873 | 10 | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| KommStG 1993 | Bund | 10004841 | 21 | 54 | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| KPZÜV | Bund | 10012343 | 12 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| KryptowährungsVO | Bund | 20012106 | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| KSchG | Bund | 10002462 | 81 | 239 | 191 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 48 |
| KStG 1988 | Bund | 10004569 | 52 | 579 | 530 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 49 |
| LAG 2021 | Bund | 20011524 | 437 | 1520 | 1512 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| LDG 1984 | Bund | 10008549 | 194 | 1309 | 1121 | 4 | 3 | 1 | 0 | 0 | 0 | 0 | 0 | 184 |
| LFG | Bund | 10011306 | 221 | 1351 | 1301 | 6 | 1 | 4 | 1 | 0 | 0 | 0 | 0 | 44 |
| LMSVG | Bund | 20004546 | 109 | 380 | 358 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 21 |
| LVR 2014 | Bund | 20008992 | 64 | 135 | 120 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 15 |
| MaklerG | Bund | 10003415 | 46 | 54 | 51 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| MedienG | Bund | 10000719 | 79 | 356 | 351 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| MeldeG | Bund | 10005799 | 39 | 334 | 308 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 26 |
| MieWeG | Bund | 20013068 | 5 | 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| MinBestG | Bund | 20012474 | 90 | 708 | 703 | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 3 |
| MinStG 2022 | Bund | 10004908 | 64 | 400 | 390 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| MRG | Bund | 10002531 | 94 | 471 | 445 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 25 |
| MRK | Bund | 10000308 | 64 | 34 | 31 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| MRK 1. ZP | Bund | 10000309 | 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| MRK 13. ZP | Bund | 20003941 | 9 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| MRK 4. ZP | Bund | 10000465 | 8 | 6 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| MRK 6. ZP | Bund | 10000793 | 10 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| MRK 7. ZP | Bund | 10000970 | 11 | 9 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| MSchG (10002180) | Bund | 10002180 | 127 | 514 | 453 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 61 |
| MSchG (10008464) | Bund | 10008464 | 63 | 456 | 436 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 18 |
| NAG | Bund | 20004242 | 91 | 1173 | 998 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 175 |
| NEHG 2022 | Bund | 20011818 | 38 | 148 | 144 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| NEHG-Entlastungsmaßnahmenverordnung für die Land- und Forstwirtschaft | Bund | 20012667 | 13 | 28 | 28 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NeuFöG | Bund | 10005172 | 11 | 39 | 39 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NISG 2026 | Bund | 20013065 | 56 | 274 | 271 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| NO | Bund | 10001677 | 297 | 734 | 715 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19 |
| NoVAG 1991 | Bund | 10004698 | 22 | 172 | 157 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 15 |
| NRWO | Bund | 10001199 | 141 | 774 | 768 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| NVG | Bund | 20010533 | 116 | 244 | 242 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| NÄG 1988 | Bund | 10005648 | 14 | 66 | 43 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23 |
| ORF-Beitrags-Gesetz 2024 | Bund | 20012352 | 23 | 124 | 118 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| ORF-G | Bund | 10000785 | 98 | 672 | 639 | 6 | 2 | 3 | 1 | 0 | 0 | 0 | 0 | 27 |
| OTPG | Bund | 20008119 | 26 | 43 | 43 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PakStG | Bund | 20013257 | 18 | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PartFörG | Bund | 20007891 | 8 | 28 | 28 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PartG | Bund | 20007889 | 24 | 230 | 219 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| PassG | Bund | 10005798 | 38 | 231 | 192 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 39 |
| PassG-DV | Bund | 20004791 | 20 | 27 | 27 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PatVG | Bund | 20004723 | 25 | 43 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| PersFrBVG | Bund | 10000950 | 9 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PFAG | Bund | 20009167 | 13 | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PfandV | Bund | 20012363 | 29 | 38 | 38 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PG 1965 | Bund | 10008210 | 157 | 1080 | 842 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 237 |
| PHG | Bund | 10002864 | 23 | 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PKG | Bund | 10007055 | 109 | 934 | 842 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 90 |
| Preisgesetz 1992 | Bund | 10007215 | 27 | 103 | 102 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| PRG | Bund | 20009859 | 25 | 76 | 74 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| PrivSchG | Bund | 10009266 | 35 | 136 | 126 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| PSG | Bund | 10003154 | 47 | 50 | 49 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| PStG 2013 | Bund | 20008228 | 81 | 255 | 241 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 13 |
| PStG-DV 2013 | Bund | 20008627 | 81 | 67 | 65 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| PunzG 2000 | Bund | 20001211 | 37 | 229 | 216 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 13 |
| PunzGebV | Bund | 20001244 | 8 | 12 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 7 |
| RAO | Bund | 10001673 | 149 | 617 | 575 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 42 |
| RelKEG | Bund | 10009571 | 8 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| RezeptPG | Bund | 10010351 | 17 | 71 | 71 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Richtwerte 1.4.2023 | Bund | 20012215 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| RichtWG | Bund | 10003166 | 11 | 13 | 12 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| RUG | Bund | 10009217 | 18 | 51 | 51 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| SchaumwStG 1995 | Bund | 10004875 | 62 | 365 | 333 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 32 |
| SchBG | Bund | 10009531 | 39 | 272 | 221 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 51 |
| SchOG | Bund | 10009265 | 122 | 1117 | 864 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 252 |
| SchPflG | Bund | 10009576 | 34 | 269 | 242 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 27 |
| SchUG | Bund | 10009600 | 135 | 1651 | 1520 | 3 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 128 |
| SchutzbedürftigeV (BGBl. II 255/2016) | Bund | 20009635 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| SchZG | Bund | 10009575 | 25 | 155 | 142 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 13 |
| Schülerbeihilfen-ValorisierungsV 2025 | Bund | 20012951 | 2 | 27 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 27 |
| Schülerbeihilfen-ValorisierungsV 2026 | Bund | 20013316 | 2 | 27 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 27 |
| SGV | Bund | 10011056 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| SH-GG | Bund | 20010649 | 11 | 27 | 21 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| SMG | Bund | 10011040 | 63 | 501 | 417 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 84 |
| SPG | Bund | 10005792 | 137 | 897 | 816 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 80 |
| StabAbgG | Bund | 20007050 | 12 | 61 | 50 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| StbG | Bund | 10005579 | 76 | 423 | 380 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 42 |
| SteuerreportingVO | Bund | 20012661 | 7 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| StGB | Bund | 10002296 | 456 | 921 | 894 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 27 |
| StGG | Bund | 10000006 | 22 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| StiftEG 2008 | Bund | 20005867 | 7 | 11 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| StPO | Bund | 10002326 | 571 | 2290 | 2199 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 87 |
| StRegG | Bund | 10002116 | 33 | 207 | 192 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 15 |
| StudFG | Bund | 10009824 | 88 | 739 | 627 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 111 |
| StV St. Germain | Bund | 10000044 | 330 | 118 | 77 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41 |
| StV Wien | Bund | 10000265 | 40 | 40 | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| StVG | Bund | 10002135 | 233 | 1003 | 963 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 39 |
| StVO 1960 | Bund | 10011336 | 151 | 938 | 915 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 22 |
| TabMG 1996 | Bund | 10005006 | 48 | 299 | 287 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 12 |
| TabStG 2022 | Bund | 10004877 | 50 | 349 | 340 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 8 |
| TEG | Bund | 10001905 | 32 | 42 | 40 | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 0 |
| TilgG 1972 | Bund | 10002226 | 16 | 68 | 62 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 5 |
| TKG 2021 | Bund | 20011678 | 219 | 1056 | 1048 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 7 |
| TNG 2011 | Bund | 20007145 | 28 | 43 | 43 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| TNRSG | Bund | 10010907 | 48 | 293 | 263 | 2 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 28 |
| Treibstoffpreisabfederungsverordnung Dezember 2026 | Bund | 20013336 | 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| TSchG | Bund | 20003541 | 67 | 499 | 481 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 17 |
| UbG | Bund | 10002936 | 67 | 227 | 221 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| UG | Bund | 20002128 | 196 | 1028 | 948 | 6 | 3 | 1 | 1 | 0 | 1 | 0 | 0 | 74 |
| UGB | Bund | 10001702 | 774 | 1489 | 1414 | 7 | 0 | 0 | 0 | 7 | 0 | 0 | 0 | 68 |
| UGB-Schwellenwerte-Verordnung | Bund | 20012736 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| UIG | Bund | 10010766 | 22 | 89 | 84 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 4 |
| UmgrStG | Bund | 10004679 | 59 | 262 | 258 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| UmwG | Bund | 10003417 | 11 | 23 | 20 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Unv-Transparenz-G | Bund | 10000756 | 19 | 54 | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| URG | Bund | 10003479 | 35 | 26 | 25 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| UrhG | Bund | 10001848 | 193 | 730 | 709 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 19 |
| UrlG | Bund | 10008376 | 24 | 84 | 60 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 23 |
| UStG 1994 (10004873) | Bund | 10004873 | 44 | 1163 | 918 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 245 |
| UStG 1994 (10004929) | Bund | 10004929 | 23 | 232 | 159 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 73 |
| UVG | Bund | 10002710 | 48 | 104 | 100 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| UVP-G 2000 | Bund | 10010767 | 68 | 629 | 604 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 25 |
| UWG | Bund | 10002665 | 67 | 184 | 170 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 14 |
| VAbstG | Bund | 10000530 | 26 | 70 | 56 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 0 | 9 |
| VAG | Bund | 20009095 | 380 | 1934 | 1900 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 33 |
| VBefrG | Bund | 10001008 | 26 | 63 | 49 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 0 | 9 |
| VBG | Bund | 10008115 | 321 | 3604 | 3054 | 40 | 4 | 2 | 1 | 0 | 33 | 0 | 0 | 510 |
| VbVG | Bund | 20004425 | 33 | 43 | 43 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VerG 2002 | Bund | 20001917 | 37 | 152 | 151 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| Verordnung Einhebungsvergütung AK-Umlage | Bund | 20005948 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Verordnung zur Umsetzung des DiStG 2020 | Bund | 20010833 | 9 | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VersG | Bund | 10000249 | 25 | 27 | 27 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VersStG 1953 | Bund | 10003834 | 17 | 160 | 124 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 35 |
| VersVG | Bund | 10001979 | 258 | 425 | 395 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30 |
| VfGG 1953 | Bund | 10000245 | 140 | 387 | 355 | 2 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 30 |
| VGG | Bund | 20011654 | 34 | 49 | 46 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Vignettenpreisverordnung 2025 | Bund | 20012985 | 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VKG | Bund | 10008674 | 34 | 215 | 207 | 2 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 6 |
| VKrG 2026 | Bund | 20013188 | 50 | 220 | 220 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VoBeG | Bund | 20009719 | 33 | 61 | 61 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VOG 1972 | Bund | 10008273 | 53 | 243 | 217 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 26 |
| VoGrG | Bund | 10000602 | 30 | 55 | 53 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Vollzug von Strafen und der Untersuchungshaft durch elektronisch überwachten Hausarrest | Bund | 20006885 | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VStG | Bund | 10005770 | 89 | 365 | 326 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 39 |
| VwGG | Bund | 10000795 | 89 | 433 | 396 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 37 |
| VwGH-Aufwandersatzverordnung 2014 | Bund | 20008715 | 6 | 4 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| VwGVG | Bund | 20008255 | 64 | 119 | 114 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| VZKG | Bund | 20009550 | 40 | 106 | 103 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| WaffG | Bund | 10006016 | 82 | 729 | 704 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 24 |
| WAG | Bund | 20009943 | 124 | 729 | 700 | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 27 |
| WEG 2002 | Bund | 20001921 | 70 | 264 | 260 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| WerbeAbgG 2000 | Bund | 20000689 | 8 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WettbG | Bund | 20001898 | 30 | 156 | 135 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21 |
| WEviG | Bund | 20009720 | 21 | 54 | 52 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| WFBG 2018 | Bund | 20010012 | 11 | 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WG 2001 | Bund | 20001612 | 73 | 409 | 368 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41 |
| WGG | Bund | 10011509 | 83 | 996 | 948 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 48 |
| WiEReG | Bund | 20009980 | 33 | 545 | 533 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 12 |
| WKG | Bund | 10007962 | 181 | 441 | 424 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 16 |
| WRG | Bund | 10010290 | 219 | 1039 | 1010 | 13 | 8 | 5 | 0 | 0 | 0 | 0 | 0 | 16 |
| WTBG 2017 | Bund | 20009983 | 247 | 490 | 487 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| ZaDiG 2018 | Bund | 20010182 | 126 | 662 | 621 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41 |
| ZDG | Bund | 10005603 | 111 | 773 | 670 | 2 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 101 |
| ZollR-DG | Bund | 10004913 | 140 | 448 | 358 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 90 |
| ZPO | Bund | 10001699 | 636 | 673 | 657 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 16 |
| ZustG | Bund | 10005522 | 46 | 213 | 175 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 38 |
| ÄrzteG 1998 | Bund | 10011138 | 299 | 1777 | 1617 | 6 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 154 |
| Öffnungszeitengesetz 2003 | Bund | 20002816 | 15 | 25 | 25 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bemessungsgrundlage Windkraft- und Photovoltaikabgabe | Burgenland | 20001418 | 4 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bgld BA-VLT-Zuschlag | Burgenland | 20000810 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bgld. AWG 1993 | Burgenland | 10000365 | 79 | 175 | 163 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 12 |
| Bgld. BauG 1997 | Burgenland | 10000504 | 47 | 142 | 132 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| Bgld. FischG 2022 | Burgenland | 20001350 | 41 | 126 | 124 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Bgld. HundeAG | Burgenland | 10000022 | 11 | 8 | 7 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| Bgld. JagdG 2017 | Burgenland | 20001124 | 172 | 514 | 491 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23 |
| Bgld. JSchG 2002 | Burgenland | 20000152 | 17 | 42 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bgld. KanalabgabeG | Burgenland | 10000169 | 19 | 39 | 36 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 2 |
| Bgld. KFBG 2024 | Burgenland | 20001438 | 9 | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bgld. KPZGG | Burgenland | 10000297 | 15 | 9 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Bgld. L-VG | Burgenland | 10000141 | 100 | 149 | 140 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 9 |
| Bgld. LAG 1969 | Burgenland | 10000079 | 15 | 16 | 15 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| Bgld. Landschaftsschutzabgabe-Neufestsetzung | Burgenland | 20001394 | 3 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bgld. NG 1990 | Burgenland | 10000254 | 136 | 657 | 631 | 5 | 1 | 4 | 0 | 0 | 0 | 0 | 0 | 21 |
| Bgld. RPG 2019 | Burgenland | 20001224 | 84 | 443 | 421 | 2 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 20 |
| Bgld. TourismusG 2021 | Burgenland | 20001302 | 38 | 156 | 136 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 20 |
| Bgld. WasserleitungsabgabeG | Burgenland | 10000046 | 10 | 11 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Bgld. WbfbtG | Burgenland | 20001159 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Burgenländische Fischereikartenabgabenverordnung 2026 | Burgenland | 20001538 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Burgenländische Jagdkartenabgabenverordnung 2026 | Burgenland | 20001537 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Burgenländisches Landwirtschaftskammergesetz | Burgenland | 20000343 | 113 | 101 | 93 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| Gemeinde-Verwaltungsabgabenverordnung 2014 | Burgenland | 20000965 | 5 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Landes- und Gemeindeverwaltungsabgabengesetz | Burgenland | 10000075 | 15 | 9 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Landesumlagegesetz | Burgenland | 10000353 | 6 | 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| LVAV 2012 | Burgenland | 20000888 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Verordnung Grundbetrag Kammerumlagen (Bgld) | Burgenland | 20001548 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-AAG | Kärnten | 20001046 | 15 | 55 | 55 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-AWO | Kärnten | 20000168 | 69 | 103 | 103 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-BO 1996 | Kärnten | 10000201 | 61 | 254 | 253 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| K-GAbgG | Kärnten | 10000035 | 12 | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-GGBG | Kärnten | 10000019 | 5 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-GKG | Kärnten | 20000011 | 33 | 38 | 38 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-GVAV 2024 | Kärnten | 20000937 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-GWVG | Kärnten | 10000243 | 32 | 37 | 37 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-HAG | Kärnten | 10000042 | 13 | 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-JAG | Kärnten | 10000047 | 15 | 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-JSG | Kärnten | 10000260 | 30 | 64 | 63 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| K-LMFG 2024 | Kärnten | 20000697 | 9 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-LUG | Kärnten | 10000032 | 6 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-LVAG | Kärnten | 10000039 | 13 | 13 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| K-LVG | Kärnten | 10000208 | 93 | 443 | 408 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 35 |
| K-MBAG | Kärnten | 10000167 | 14 | 17 | 14 | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 1 |
| K-MBAG Verordnung Höhe der Abgabe | Kärnten | 20000955 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-NSG 2002 | Kärnten | 20000118 | 99 | 408 | 406 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| K-PStG | Kärnten | 10000200 | 21 | 73 | 62 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| K-ROG 2021 | Kärnten | 20000386 | 69 | 185 | 184 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| K-TAG | Kärnten | 10000171 | 23 | 27 | 27 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-VStG | Kärnten | 10000086 | 13 | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-WZG | Kärnten | 20000258 | 5 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-ZWAG | Kärnten | 20000191 | 10 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| K-ZwaHV | Kärnten | 20000530 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Kärntner Landarbeiterkammergesetz 1979 | Kärnten | 10000070 | 42 | 47 | 47 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Kärntner Landwirtschaftskammergesetz 1991 | Kärnten | 20000016 | 45 | 42 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Landesverwaltungsabgabenverordnung 2026 | Kärnten | 20001019 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ AWG 1992 | Niederösterreich | 20000752 | 38 | 50 | 49 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| NÖ BO 2014 | Niederösterreich | 20001079 | 88 | 734 | 710 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 22 |
| NÖ Fischereigesetz 2001 | Niederösterreich | 20001025 | 44 | 131 | 128 | 3 | 0 | 0 | 0 | 0 | 3 | 0 | 0 | 0 |
| NÖ GAG 1973 | Niederösterreich | 20000766 | 19 | 49 | 49 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Gebrauchsabgabetarif 2025 | Niederösterreich | 20001412 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Gemeinde-Verwaltungsabgabentarif 2026 | Niederösterreich | 20001473 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ GWLG 1978 | Niederösterreich | 20000614 | 25 | 37 | 37 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ HundeabgabeG 1979 | Niederösterreich | 20000565 | 13 | 24 | 24 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Hundehaltegesetz | Niederösterreich | 20000995 | 17 | 121 | 121 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Jagdgesetz 1974 | Niederösterreich | 20000559 | 164 | 596 | 588 | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 | 6 |
| NÖ JG | Niederösterreich | 20000556 | 35 | 57 | 57 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ JVO | Niederösterreich | 20001057 | 92 | 68 | 65 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| NÖ KAG | Niederösterreich | 20001038 | 169 | 531 | 518 | 8 | 2 | 5 | 0 | 0 | 1 | 0 | 0 | 5 |
| NÖ KanalG 1977 | Niederösterreich | 20000985 | 28 | 46 | 46 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ KfzAbstellabgabeG | Niederösterreich | 20000566 | 17 | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Kindergartengesetz 2006 | Niederösterreich | 20000776 | 48 | 195 | 190 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| NÖ Landarbeiterkammergesetz | Niederösterreich | 20000941 | 49 | 57 | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz | Niederösterreich | 20000568 | 12 | 7 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| NÖ Landes-Verwaltungsabgabentarif 2026 | Niederösterreich | 20001480 | 2 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 42 |
| NÖ LandschaftsabgabeG 2007 | Niederösterreich | 20000563 | 14 | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Landschaftsabgabeverordnung 2024 | Niederösterreich | 20000564 | 4 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Landwirtschaftskammergesetz | Niederösterreich | 20000558 | 57 | 133 | 129 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| NÖ LV 1979 | Niederösterreich | 20000038 | 72 | 41 | 41 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ ROG 2014 | Niederösterreich | 20001080 | 64 | 205 | 204 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ SeuchenvorsorgeabgabeG | Niederösterreich | 20000561 | 14 | 14 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| NÖ SpielautomatenG 2011 | Niederösterreich | 20000629 | 41 | 77 | 77 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ TourismusG 2023 | Niederösterreich | 20001381 | 31 | 35 | 35 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ WBFBTG | Niederösterreich | 20001174 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| NÖ Öffnungszeitenverordnung 2003 | Niederösterreich | 20000919 | 9 | 6 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Oö. AWG 2009 | Oberösterreich | 20000574 | 33 | 147 | 146 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Oö. BauO 1994 | Oberösterreich | 10000411 | 71 | 379 | 378 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Oö. BUG 1960 | Oberösterreich | 10000046 | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Einheitssatz-Verordnung 2011 | Oberösterreich | 20000619 | 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Fischereigesetz 2020 | Oberösterreich | 20001078 | 51 | 172 | 171 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Oö. GAG | Oberösterreich | 10000081 | 6 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. GSpAutG | Oberösterreich | 20000641 | 30 | 74 | 65 | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 7 |
| Oö. GVV 2012 | Oberösterreich | 20000683 | 7 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. HundehalteG 2024 | Oberösterreich | 20001317 | 24 | 166 | 166 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. IBG 1958 | Oberösterreich | 10000040 | 5 | 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Jagdabgabegesetz | Oberösterreich | 10000082 | 8 | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Jagdgesetz 2024 | Oberösterreich | 20001285 | 92 | 382 | 378 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| Oö. JSchG 2001 | Oberösterreich | 20000130 | 16 | 44 | 44 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. KAG 1997 | Oberösterreich | 10000568 | 141 | 442 | 438 | 2 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 2 |
| Oö. L-VG | Oberösterreich | 10000595 | 78 | 40 | 38 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Oö. LAbgG 2015 | Oberösterreich | 20000841 | 5 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Landarbeiterkammergesetz 1996 | Oberösterreich | 10000531 | 57 | 57 | 57 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Landesumlagegesetz 2008 | Oberösterreich | 20000497 | 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. LandschaftsabgabeG | Oberösterreich | 20000943 | 13 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. Landwirtschaftskammergesetz 1967 | Oberösterreich | 10000080 | 53 | 66 | 66 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. LVBG | Oberösterreich | 10000420 | 140 | 516 | 503 | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 11 |
| Oö. LVV 2011 | Oberösterreich | 20000669 | 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. NSchG 2001 | Oberösterreich | 20000147 | 70 | 424 | 415 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| Oö. ParkGebG | Oberösterreich | 10000265 | 17 | 34 | 34 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. ROG 1994 | Oberösterreich | 10000370 | 52 | 219 | 219 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Oö. SOHAG | Oberösterreich | 20001049 | 46 | 140 | 133 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 7 |
| Oö. TourismusG 2018 | Oberösterreich | 20000953 | 90 | 282 | 276 | 2 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 4 |
| Oö. Verwaltungsabgabengesetz 1974 | Oberösterreich | 10000113 | 9 | 8 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Oö. Wohnbauförderungsbeitragsgesetz | Oberösterreich | 20000979 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Allgemeines Landeshaushaltsgesetz 2018 | Salzburg | 20001146 | 49 | 144 | 141 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Festsetzung der Höhe des Wohnbauförderungsbeitrags | Salzburg | 20001130 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Fischereigesetz 2002 | Salzburg | 20000203 | 63 | 292 | 286 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| ROG 2009 | Salzburg | 20000615 | 103 | 466 | 458 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 7 |
| S. GSpAutG 2026 | Salzburg | 20001565 | 79 | 370 | 366 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| S. VuK-VO 2023 | Salzburg | 20001422 | 10 | 8 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| S.JG | Salzburg | 10001122 | 49 | 146 | 144 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Salzburger Landarbeiterkammergesetz 2000 | Salzburg | 20000033 | 51 | 69 | 69 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Salzburger Landes- und Gemeindeverwaltungsabgabengesetz 1969 | Salzburg | 10000180 | 14 | 44 | 43 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Salzburger Landwirtschaftskammergesetz 2000 | Salzburg | 20000032 | 62 | 193 | 190 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Sbg VLT-ZuschlagsabgabeG | Salzburg | 20000742 | 5 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. ALG | Salzburg | 10000256 | 22 | 49 | 48 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Sbg. AWG 1998 | Salzburg | 10001126 | 35 | 196 | 187 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 9 |
| Sbg. BauPolG 1997 | Salzburg | 10001005 | 40 | 409 | 383 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 25 |
| Sbg. BauTG 2015 | Salzburg | 20001000 | 67 | 91 | 91 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. BenützungsgebührenG | Salzburg | 10000111 | 24 | 54 | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. GAG | Salzburg | 10000685 | 10 | 23 | 22 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Sbg. IBG 2015 | Salzburg | 20000974 | 7 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. L-VG 1999 | Salzburg | 10001123 | 67 | 89 | 65 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24 |
| Sbg. NAG | Salzburg | 20001237 | 28 | 145 | 142 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Sbg. NAG-Betragsverordnung | Salzburg | 20001447 | 5 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| Sbg. Naturschutzabgabe-Neufestsetzung | Salzburg | 20001501 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. NSchG 1999 | Salzburg | 20000003 | 81 | 695 | 678 | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 | 13 |
| Sbg. ParkGebG | Salzburg | 10000656 | 15 | 55 | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Sbg. Rundfunkabgabegesetz | Salzburg | 20000046 | 9 | 18 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Sbg. TourismusG 2003 | Salzburg | 20000248 | 71 | 478 | 467 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 10 |
| Sbg. VStG 1998 | Salzburg | 10001115 | 23 | 33 | 33 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. ZWAG | Salzburg | 20001389 | 21 | 26 | 26 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. ZWAG-Höchstbeträge 2025 | Salzburg | 20001505 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Sbg. Öffnungszeitenverordnung 2008 | Salzburg | 20000537 | 15 | 43 | 39 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| Festsetzung der Höhe der Landesumlage | Steiermark | 20000436 | 3 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Höhe des Tarifs des Wohnbauförderungsbeitrags | Steiermark | 20001426 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| JKAG | Steiermark | 20000622 | 7 | 9 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Landes-Verwaltungsabgabenverordnung 2016 | Steiermark | 20001312 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Landesumlage | Steiermark | 20000712 | 8 | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| LGVAG 1968 | Steiermark | 20000643 | 14 | 29 | 29 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Steiermärkisches Fischereigesetz 2000 | Steiermark | 20000870 | 42 | 131 | 130 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Steiermärkisches Jagdabgabegesetz | Steiermark | 20000631 | 12 | 21 | 20 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| Steiermärkisches Landarbeiterkammergesetz 1991 | Steiermark | 20000316 | 42 | 161 | 148 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 13 |
| Steiermärkisches Landwirtschaftskammergesetz | Steiermark | 20000187 | 63 | 265 | 247 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 18 |
| StJG | Steiermark | 20000626 | 38 | 107 | 104 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| StKSAG | Steiermark | 20001782 | 10 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk BA-VLT-ZuschlagsG | Steiermark | 20001272 | 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. Anpassung der Bauabgabe | Steiermark | 20001882 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. AWG 2004 | Steiermark | 20000937 | 30 | 67 | 67 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. BauG | Steiermark | 20000070 | 147 | 751 | 681 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 70 |
| Stmk. BaumschutzG 1989 | Steiermark | 20000912 | 16 | 49 | 46 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Stmk. BenützungsabgabeG | Steiermark | 20000600 | 9 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. GWLG 1971 | Steiermark | 20000878 | 17 | 30 | 29 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Stmk. HundeabgabeG 2013 | Steiermark | 20000019 | 21 | 39 | 35 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| Stmk. KanalabgabenG 1955 | Steiermark | 20000656 | 15 | 15 | 15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. KurabgabeG 1980 | Steiermark | 20000710 | 9 | 10 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Stmk. L-VG 2010 | Steiermark | 20000229 | 91 | 189 | 180 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 9 |
| Stmk. LAG 2003 | Steiermark | 20000046 | 15 | 39 | 35 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| Stmk. Landes-Kurabgabeverordnung 2024 | Steiermark | 20001837 | 5 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. Nächtigungsabgabe-Festsetzungsverordnung | Steiermark | 20001947 | 3 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. ParkgebührenG 2006 | Steiermark | 20000629 | 17 | 37 | 37 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stmk. TourismusG 1992 | Steiermark | 20000407 | 57 | 321 | 297 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24 |
| Stmk. WasserleitungsbeitragsG | Steiermark | 20000655 | 14 | 24 | 21 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| Stmk. Öffnungszeitenverordnung 2008 | Steiermark | 20000709 | 14 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| StNAG | Steiermark | 20000711 | 19 | 97 | 68 | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 | 27 |
| StROG | Steiermark | 20000069 | 93 | 566 | 525 | 4 | 1 | 0 | 0 | 0 | 3 | 0 | 0 | 37 |
| StTIB-VO 2026 | Steiermark | 20001906 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| StWtAG | Steiermark | 20001419 | 8 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| StZWAG | Steiermark | 20001700 | 20 | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Fischereiabgabegesetz, Tiroler | Tirol | 20000167 | 12 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| GVAV | Tirol | 20001021 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Jagdabgabegesetz, Tiroler | Tirol | 20000166 | 13 | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Landesumlage, Einhebung, Gesetz | Tirol | 20000081 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| LVAV | Tirol | 20001022 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| TBO 2022 | Tirol | 20000911 | 83 | 688 | 683 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| TFLAG | Tirol | 20000923 | 15 | 48 | 48 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. AbfallgebührenG | Tirol | 10000122 | 9 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. AufenthaltsabgabeG 2003 | Tirol | 10000125 | 16 | 40 | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. GebrauchsabgabeG | Tirol | 10000142 | 9 | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. HundesteuerG | Tirol | 20000184 | 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. Höchstbeträge Freizeitwohnsitzabgabe | Tirol | 20001037 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. ParkabgabeG 2006 | Tirol | 20000185 | 18 | 51 | 50 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Tir. Spielplatz-Ausgleichsabgabe-Anpassung | Tirol | 20001013 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. Untersuchungsausschüsse-Gesetz | Tirol | 10000303 | 20 | 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tir. VAAG | Tirol | 20000475 | 31 | 55 | 55 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler KFAG 2006 | Tirol | 20000219 | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler Landesordnung 1989 | Tirol | 10000103 | 95 | 42 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler Landtag Geschäftsordnung 2015 | Tirol | 20000605 | 94 | 126 | 124 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Tiroler Landwirtschaftskammer- und Landarbeiterkammergesetz | Tirol | 20000183 | 119 | 214 | 214 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler Naturschutzabgabe 2026 | Tirol | 20001036 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler TourismusG 2006 | Tirol | 20000163 | 55 | 120 | 118 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Tiroler VergnügungssteuerG 2017 | Tirol | 20000687 | 6 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler Wohnbauförderungsbeitragsgesetz | Tirol | 20000762 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Tiroler ZuschlagsabgabeG | Tirol | 20000464 | 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| TJG | Tirol | 20000174 | 33 | 84 | 84 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| TNSchG 2005 | Tirol | 20000252 | 57 | 569 | 562 | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 | 5 |
| TROG 2022 | Tirol | 20000910 | 145 | 738 | 734 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4 |
| Verwaltungsabgabengesetz 2019, Tiroler | Tirol | 20000775 | 9 | 5 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Jagdabgabegesetz | Vorarlberg | 20000341 | 7 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Landesumlage 2026 | Vorarlberg | 20001834 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| LUmlG. | Vorarlberg | 20000350 | 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| RPG | Vorarlberg | 20000653 | 93 | 556 | 538 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 17 |
| Vbg GemeindevergnügungssteuerG | Vorarlberg | 20000348 | 14 | 13 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Vbg. BauG | Vorarlberg | 20000734 | 79 | 377 | 366 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| Vbg. KanalisationsG | Vorarlberg | 20000540 | 31 | 110 | 109 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Vbg. KJG | Vorarlberg | 20000423 | 26 | 32 | 32 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Vbg. Landes-AWG | Vorarlberg | 20000536 | 30 | 106 | 101 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 5 |
| Vbg. NatSchG | Vorarlberg | 20000466 | 78 | 261 | 260 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Vbg. ParkabgabeG | Vorarlberg | 20000353 | 13 | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Vbg. TourismusG | Vorarlberg | 20000639 | 24 | 43 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Vbg. Werktag-Öffnungszeitenverordnung | Vorarlberg | 20000647 | 7 | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Vbg. ZAG | Vorarlberg | 20001747 | 11 | 26 | 26 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Verwaltungsabgabengesetz | Vorarlberg | 20000344 | 12 | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Verwaltungsabgabenverordnung | Vorarlberg | 20000345 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Vlbg. LV | Vorarlberg | 20000001 | 85 | 45 | 45 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Vorarlberger Landwirtschaftskammergesetz | Vorarlberg | 20000614 | 80 | 169 | 168 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Vorarlberger Wohnbauförderungsgesetz | Vorarlberg | 20000363 | 32 | 99 | 77 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 21 |
| WGAG | Vorarlberg | 20001608 | 12 | 7 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| BO für Wien | Wien | 20000006 | 196 | 849 | 843 | 5 | 1 | 1 | 0 | 0 | 0 | 3 | 0 | 1 |
| HAG | Wien | 20000125 | 10 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| LBO Wien | Wien | 20000610 | 21 | 24 | 23 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Parkometergesetz 2006 | Wien | 20000136 | 12 | 20 | 20 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VBO 1995 | Wien | 20000045 | 144 | 638 | 625 | 5 | 2 | 0 | 0 | 0 | 3 | 0 | 0 | 8 |
| Verwaltungsabgaben und Kommissionsgebühren | Wien | 20000127 | 13 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| W-ANOP | Wien | 20000731 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| W-BedG | Wien | 20000547 | 175 | 918 | 912 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 5 |
| WDGAG | Wien | 20000133 | 13 | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wiener Fischereigesetz | Wien | 20000446 | 76 | 199 | 199 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wiener Landwirtschaftskammergesetz | Wien | 20000445 | 100 | 125 | 124 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| Wiener Tierhaltegesetz | Wien | 20000404 | 22 | 151 | 151 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wiener Verwaltungsabgabengesetz 1985 | Wien | 20000126 | 7 | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wiener Wohnbauförderungsbeitragstarif 2018 | Wien | 20000563 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG | Wien | 20000246 | 56 | 274 | 262 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 12 |
| WMG-VO | Wien | 20000554 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2017 | Wien | 20000546 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2018 | Wien | 20000553 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2019 | Wien | 20000576 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2020 | Wien | 20000591 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2021 | Wien | 20000625 | 6 | 10 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| WMG-VO 2022 | Wien | 20000652 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2023 | Wien | 20000670 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2024 | Wien | 20000693 | 7 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2025 | Wien | 20000717 | 7 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WMG-VO 2026 | Wien | 20000740 | 6 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr BA-VLT-ZuschlagsabgabenG | Wien | 20000124 | 3 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr GlücksspielautomatenabgabeG | Wien | 20000130 | 7 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. Anliegerbeitrag-Einheitssatz | Wien | 20000746 | 4 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. AWG | Wien | 20000141 | 79 | 175 | 167 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 8 |
| Wr. BaumschutzG | Wien | 20000294 | 23 | 69 | 68 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Wr. GarageG 2008 | Wien | 20000052 | 67 | 103 | 102 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Wr. GarageG-DV 2008 | Wien | 20000694 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. GebrauchsabgabeG 1966 | Wien | 20000131 | 29 | 152 | 152 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. KAG 1987 | Wien | 20000282 | 136 | 575 | 560 | 4 | 2 | 1 | 0 | 0 | 1 | 0 | 0 | 11 |
| Wr. KanalanlagenG | Wien | 20000025 | 20 | 23 | 21 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| Wr. KanalräumungsG | Wien | 20000142 | 33 | 40 | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. Kostenbeitragsverordnung | Wien | 20000739 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. LAO 1990 | Wien | 20000429 | 4 | 6 | 0 | 6 | 0 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. SportförderungsbeitragsG 2012 | Wien | 20000128 | 16 | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. TourismusförderungsG | Wien | 20000355 | 25 | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. UAG | Wien | 20000139 | 25 | 28 | 28 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Wr. WVG | Wien | 20000140 | 42 | 69 | 69 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WrJSchG 2002 | Wien | 20000267 | 17 | 42 | 42 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WStV | Wien | 20000308 | 220 | 293 | 292 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| WWAG | Wien | 20000514 | 11 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| WWBG | Wien | 20000697 | 21 | 38 | 37 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
