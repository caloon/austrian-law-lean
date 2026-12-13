# Verweise ins Leere: Werkzeug `tools/verweise.py` und Stichprobe an 30 Bundesgesetzen (Issue #911, Schritt 1)

Stand der RIS-Texte: 13. Dezember 2026 (Fassung vom selben Tag). Review durch Claude-Subagent; die Befunde sind Hinweise,
keine Rechtsaussagen. Jeder Fund wurde am RIS-Text gelesen (die Gesamte Rechtsvorschrift, die das Werkzeug lädt, ist der RIS-Text).

## 1. Werkzeug

`python3 tools/verweise.py <Gesetz>` (Kurzname aus `stand.json`, Gesetzesnummer oder Titel) lädt den Text des Bundesgesetzes über
`tools/ris.py` (`ris.get`, `ris.abfrage`, kein zweiter Netzzugang) und zerlegt ihn in Paragraph, Absatz, Ziffer und Litera. Dazu
dient die Seite „Gesamte Rechtsvorschrift“ (`GeltendeFassung.wxe?Abfrage=Bundesnormen&Gesetzesnummer=…&FassungVom=…`, die URL steht in
jedem Bestimmungsdokument der API als `GesamteRechtsvorschriftUrl`). Sie liefert das ganze Gesetz in **einer** Abfrage; ein Gesetz kostet
also eine Abfrage (TEG 91 KB, ABGB 2,7 MB). Das Ergebnis liegt im Zwischenspeicher `.ris-cache/GF_<Gesetzesnummer>_<Datum>.html`
(gitignoriert), Wiederholungen kosten nichts. Höchstzahl der Abfragen je Lauf (`--max-abfragen`, Standard 5) und Pause
(`--pause`, Standard 2 s) wirken wie in `ris.py`; es gibt nichts Paralleles.

Erkannt werden Verweise der Form „§ n Abs m Z k lit a“ und „Art n“ auf dasselbe Gesetz: Bereiche („§§ 5 bis 7“, „Abs. 1 bis 3“),
Aufzählungen („§§ 5 und 6“, „Abs. 1, 2 und 4“), Buchstabenparagraphen (§ 12a), Ziffern wie 3a, Satzangaben, alte Schreibweisen
(„§. 193 Absatz 3“, „§ 366, Abs. 3“) und relative Verweise („Abs. 4“ ohne Paragraph, bezogen auf die Fundstelle). Verweise auf andere Gesetze
(„§ 7 ABGB“, „des Allgemeinen bürgerlichen Gesetzbuches“, „der Exekutionsordnung“) werden übersprungen, „dieses Bundesgesetz“ zählt als dasselbe
Gesetz. Der Befund heißt **existiert**, **existiert nicht** oder **unsicher**. Dazu kommt eine Einordnung („kein Fehlalarm-Verdacht“ oder
„Fehlalarm-Verdacht: …“). Treffer in Inkrafttretens- und Übergangsbestimmungen (Überschrift, Abschnitt, Datumsangaben, „in der Fassung …“), in
Artikeln eines Änderungsgesetzes, mit unklarem Gesetz, mit Verweis auf eine frühere Fassung oder auf „Art“ in Gesetzen ohne Artikelgliederung
werden von „existiert nicht“ auf **unsicher** zurückgestuft. Verweise auf Stellen, die im RIS-Text als aufgehoben vermerkt sind
(„(Anm.: Abs. 4 aufgehoben durch …)“), werden als „Ziel ist als entfallen gekennzeichnet“ geführt.

Grenzen: Das Werkzeug prüft nur, ob die Stelle **da ist**, nicht ob sie **das Gemeinte** ist (falscher Zielparagraph, wie bei EPG § 5 Abs 2
auf der Seite „Fehler“, bleibt unsichtbar). Verweise in Anlagen, Tabellen und Bildern, Verweise auf andere Gesetze ohne Gesetzesnamen im
Satz und Verweise, die nur aus dem Satzbau zu verstehen sind, erzeugen Fehlalarme (Abschnitt 4).
Tests: `python3 verify/test_verweise.py` (ohne Netz, 23 Tests; nicht im Gate).

## 2. Stichprobe

30 Bundesgesetze: EPG, KSchG, MRG, WEG 2002, TEG, ABGB, StVO 1960, EStG 1988, UStG 1994, AVG, BAO, VStG, StGB, StPO, ASVG, ZPO, EO, UGB,
GmbHG, IO, FSG, KFG 1967, AngG, ArbVG, GlBG, EheG, UrhG, AußStrG, B-VG, PStG 2013. **Abfragen: rund 80** (30 Gesetze, 1 Abfrage je
Gesetz; dazu je eine Abfrage für Vorarbeiten am TEG, ABGB und der Bestimmungsliste; 42 Abfragen für die Dokumentnummern der Fundstellen; 5 Abfragen
zur Gegenprobe „Ziel fehlt auch in der API“); Höchstgrenze war 150. Pause 2,5 bis 3 s, nichts parallel.

| Gesetz | Bestimmungen | Verweise (dasselbe Gesetz) | existiert | existiert nicht | davon echt (neu) | davon bekannt | davon aufgehobene Stelle | davon Fehlalarm | unsicher | auf andere Gesetze (übersprungen) |
|---|---|---|---|---|---|---|---|---|---|---|
| EPG | 48 | 61 | 60 | 1 | 0 | 1 | 0 | 0 | 0 | 29 |
| KSchG | 81 | 242 | 190 | 0 | 0 | 0 | 0 | 0 | 52 | 95 |
| MRG | 94 | 473 | 447 | 1 | 1 | 0 | 0 | 0 | 25 | 165 |
| WEG 2002 | 70 | 265 | 258 | 0 | 0 | 0 | 0 | 0 | 7 | 64 |
| TEG | 32 | 42 | 40 | 2 | 0 | 2 | 0 | 0 | 0 | 17 |
| ABGB | 1.380 | 590 | 543 | 3 | 3 | 0 | 0 | 0 | 44 | 126 |
| StVO 1960 | 151 | 939 | 914 | 5 | 1 | 0 | 0 | 4 | 20 | 86 |
| EStG 1988 | 188 | 3.365 | 3.099 | 18 | 12 | 0 | 5 | 1 | 248 | 591 |
| UStG 1994 | 44 | 1.165 | 917 | 0 | 0 | 0 | 0 | 0 | 248 | 129 |
| AVG | 108 | 357 | 290 | 0 | 0 | 0 | 0 | 0 | 67 | 26 |
| BAO | 397 | 1.484 | 1.375 | 4 | 0 | 0 | 0 | 4 | 105 | 334 |
| VStG | 89 | 365 | 324 | 0 | 0 | 0 | 0 | 0 | 41 | 31 |
| StGB | 456 | 925 | 898 | 0 | 0 | 0 | 0 | 0 | 27 | 120 |
| StPO | 571 | 2.290 | 2.157 | 9 | 0 | 0 | 2 | 7 | 124 | 472 |
| ASVG | 1.121 | 9.021 | 6.894 | 39 | 17 | 0 | 13 | 9 | 2.088 | 1.795 |
| ZPO | 636 | 703 | 656 | 1 | 0 | 0 | 0 | 1 | 46 | 386 |
| EO | 631 | 932 | 864 | 3 | 2 | 0 | 0 | 1 | 65 | 308 |
| UGB | 774 | 1.501 | 1.410 | 18 | 7 | 0 | 0 | 11 | 73 | 236 |
| GmbHG | 154 | 203 | 180 | 6 | 2 | 0 | 0 | 4 | 17 | 174 |
| IO | 399 | 558 | 540 | 1 | 0 | 0 | 1 | 0 | 17 | 259 |
| FSG | 59 | 891 | 826 | 11 | 0 | 0 | 2 | 9 | 54 | 143 |
| KFG 1967 | 186 | 2.277 | 2.107 | 13 | 1 | 0 | 2 | 10 | 157 | 240 |
| AngG | 51 | 85 | 78 | 0 | 0 | 0 | 0 | 0 | 7 | 29 |
| ArbVG | 284 | 1.281 | 1.235 | 11 | 1 | 0 | 0 | 10 | 35 | 77 |
| GlBG | 72 | 271 | 261 | 1 | 0 | 0 | 0 | 1 | 9 | 25 |
| EheG | 120 | 115 | 91 | 1 | 0 | 0 | 0 | 1 | 23 | 30 |
| UrhG | 193 | 735 | 710 | 4 | 0 | 0 | 2 | 2 | 21 | 61 |
| AußStrG | 267 | 326 | 306 | 5 | 1 | 0 | 2 | 2 | 15 | 138 |
| B-VG | 223 | 977 | 884 | 0 | 0 | 0 | 0 | 0 | 93 | 17 |
| PStG 2013 | 81 | 256 | 242 | 1 | 0 | 0 | 1 | 0 | 13 | 57 |
| **Summe** | **8.960** | **32.695** | **28.796** | **158** | **48** | **3** | **30** | **77** | **3.741** | **6.260** |

Lesehilfe: „echt (neu)“ = Ziel ist in der geltenden Fassung nicht vorhanden, nach dem Lesen des RIS-Textes weder Übergangsrecht noch anderes
Gesetz noch Verweis auf eine frühere Fassung, und weder auf der Seite „Fehler“ noch in einem Issue geführt; „bekannt“ = EPG § 19 Abs 2 Z 4 (Issue
#166), TEG § 21 Abs 2 und § 23 Abs 2 (#909); „aufgehobene Stelle“ = das Ziel steht im RIS-Text selbst als aufgehoben („Anm.“, „aufgehoben durch VfGH“);
„Fehlalarm“ = der Verweis ist in Ordnung, das Werkzeug versteht ihn nicht. Die Spalte „unsicher“ enthält zurückgestufte Treffer (siehe Abschnitt 4).

### Ergebnis in Zahlen

* 32.695 Verweise auf dasselbe Gesetz; 28.796 (88,1 %) existieren, 158 (0,5 %) „existiert nicht“, 3.741 (11,4 %) „unsicher“; 6.260 Verweise auf andere Gesetze übersprungen.
* Die 158 Treffer „existiert nicht“ wurden **alle** von Hand am RIS-Text gelesen: 48 echt (neu), 3 bekannt, 30 aufgehobene Stelle, 77 Fehlalarme.
  Fehlalarmquote in diesem Eimer: 77 von 158 = **48,7 %**. Echte Verweise ins Leere (neu, bekannt, aufgehobene Stelle): 81 von 158 = 51,3 %.
* „existiert“: 2 Stichproben je Gesetz (60) gegen den RIS-Text gelesen (Zielstelle samt Text angesehen): in allen 60 stimmt Ziel und Sinn mit dem Verweis
  überein, kein falsch-negativer Treffer. Die Liste steht im Anhang.
* „unsicher“: 40 zufällige Treffer gelesen, davon 0 echt: alle in Inkrafttretens-/Übergangsbestimmungen (Schlussbestimmungen des ASVG, § 124b EStG,
  § 514 StPO, § 28 UStG, Art. 79 Abs 1 …), mit Verweis auf eine frühere Fassung, auf eine als aufgehoben vermerkte Stelle oder in einem Änderungsgesetz.
  Die Fehlalarmquote dieses Eimers liegt nach der Stichprobe bei 100 % (Obergrenze der echten Funde etwa 7 % bei 95 % Sicherheit); er ist als Warteschlange
  gedacht, nicht als Fundliste.
* Bekannte Funde: TEG § 21 Abs 2 und § 23 Abs 2 → „§ 13 Abs. 2“ (§ 13 TEG hat keine bezifferten Absätze) und EPG § 19 Abs 2 Z 4 → „§ 5 Abs. 1 Z 3“
  (§ 5 Abs 1 hat nur Z 1 und 2) werden gefunden. Nicht gefunden wird EPG § 5 Abs 2 (richtige Stelle, falscher Inhalt), wie erwartet.

## 3. Neue echte Funde (Kandidaten)

Jede Zeile: Fundstelle samt Dokumentnummer (NOR der **verweisenden** Bestimmung in der Fassung vom 13. 12. 2026), das Zitat aus dem RIS-Text,
das fehlende Ziel. Zur Gegenprobe wurden MRG § 44, ABGB § 55, ASVG § 71, GmbHG § 10b und UGB § 136 zusätzlich über die API (`Fassung.FassungVom`)
abgefragt: jeweils keine Bestimmung. Übergangsrecht: Keine der Fundstellen liegt in einer Inkrafttretens- oder Übergangsbestimmung (diese werden
zurückgestuft); EStG § 108d ist als befristete Sonderprämie selbst eine Sonderbestimmung, dort ist zu prüfen, ob der Verweis auf § 10c absichtlich
einen aufgehobenen Wortlaut meint. Die Seite „Fehler“ (`site/fehler.md`, `site/fehler/*.md`) und `gh issue list --search` kennen keinen dieser Funde
(Suche nach Gesetz, Paragraph und „Verweis“; nur #166, #895, #896, #478 betreffen Verweise, keiner davon diese Stellen).

**Ziel falsch gegliedert (Absatz/Ziffer/Litera passt nicht), starke Kandidaten**

1. ArbVG § 237 Abs 6 (NOR40188844): »In den Fällen des Abs. 4 Z 2 bis 5 ist § 223 Abs. 3 anzuwenden.« Abs 4 (»Die Mitgliedschaft zum SE-Betriebsrat beginnt mit der Bekanntgabe des Entsendungsbeschlusses …«) hat keine Ziffern; die Ziffern 1 bis 5 stehen in
   Abs 5 (»Die Mitgliedschaft zum SE-Betriebsrat endet, wenn …«). Wohl Redaktionsversehen („Abs. 5“ gemeint).
2. AußStrG § 131c Abs 1 (NOR40192630): »Anerkennung einer Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1) und einer Maßnahme zum Schutz eines Erwachsenen
   (§ 131a Abs. 2) …«. § 131a hat keine Absätze, nur Z 1 und Z 2; gemeint ist wohl „§ 131a Z 2“.
3. EStG § 10 Abs 5 Z 2 und Z 3 (NOR40279887): »… sind als solche im Verzeichnis gemäß Abs. 7 Z 2 auszuweisen.« § 10 Abs 7 ist ein Absatz ohne Ziffern
   (»Abnutzbare Wirtschaftsgüter und Wertpapiere, die der Deckung eines investitionsbedingten Gewinnfreibetrages dienen, sind im Anlageverzeichnis … auszuweisen«).
   Hinweis: Für § 10 liegt auch eine Fassung ab 1. 1. 2027 vor (`bis` 31. 12. 2026), diese wurde nicht gelesen.
4. EStG § 93 Abs 6 Z 4 lit d (NOR40254915): »… sowie zur Durchführung des § 96 Abs. 4 Z 2 zu erlassen.« § 96 Abs 4 hat keine Ziffern (Bescheinigung für den Empfänger der Kapitalerträge).
5. EStG § 73 Abs 2 Z 2 (NOR12052255): »Beträge gemäß § 62 Abs. 2 Z 1 bis 5, 7 bis 9« und »nicht nach § 62 Abs. 2 Z 1 zu berücksichtigen waren«. § 62 hat keine Absätze; die Ziffern 1 bis 9
   stehen im Eingangssatz „Beim Steuerabzug vom Arbeitslohn sind … abzuziehen: 1. …“.
6. EStG § 49 Abs 1 (NOR12051431) und § 74 Abs 2 (NOR12050395): »Arbeitnehmer, die unter § 48 Abs. 3 fallen« und »Dauerlohnsteuerkarten im Sinne des § 48 Abs. 3«. § 48 ist jetzt das
   „Barzahlungsverbot von Arbeitslohn in der Bauwirtschaft“ ohne Absätze.
7. ASVG § 70b Abs 2 (NOR40049375): »nach dem Hochschulstudium (§ 227 Abs. 3 Z 2)«. § 227 Abs 3 hat keine Ziffern.
8. ASVG § 455 Abs 1 (NOR40264372) und § 460 Abs 4 (NOR40270832): »(§ 446 Abs. 3 Z 1 und 2)«. § 446 Abs 3 hat keine Ziffern.
9. ASVG § 307c (NOR40211082): »in den gemäß § 31 Abs. 5 Z 20 zu erlassenden Richtlinien«. § 31 ASVG ist ein einziger ungegliederter Absatz (Verordnung über Kostenbeiträge), ohne Absatz 5 und ohne Ziffern.
10. EO § 193 Abs 1 (NOR40237094): »unter den im § 190 Z 1 angegebenen Voraussetzungen«. § 190 EO („Einstweilige Verwaltung“) hat keine Ziffern.
11. EO § 391 Abs 2 (NOR40233909): »einstweiligen Verfügungen nach §§ 382b, 382e oder 382g Abs. 1 Z 1 bis 8«. § 382g EO („Abgabestelle des Antragsgegners“) hat keine Ziffern (nur ein Satz über die Abgabestelle).
12. GmbHG § 101 (NOR12038617): »§ 52 Abs. 2 bis 5 und § 53 Abs. 2 Z 1 sind nicht anwendbar«. § 53 Abs 2 GmbHG hat keine Ziffern.
13. KFG 1967 § 122a Abs 4 (NOR40213201): »über die im § 110 Abs. 1 lit. a angeführten sachlichen Voraussetzungen«. § 110 Abs 1 hat keine Litera.
14. StVO § 95 Abs 2 (NOR40276994): »… nicht auf die Gemeinde (§ 94 Abs. 3) übertragen.« § 94 StVO besteht nur aus einem Satz mit den Ziffern 1 bis 3 (Zuständigkeit des Bundesministers), einen Abs 3 gibt es nicht.

**Ziel (Paragraph) nicht mehr vorhanden**

15. MRG § 37 Abs 1 Z 8 (NOR40273696): »(§§ 12a, 16, 43, 44, 45, 46, 46a, 46c)«. Ein § 44 MRG gibt es nicht (§ 43 folgt unmittelbar § 45).
16. ABGB § 870 (NOR12018593): »durch ungerechte und gegründete Furcht (§ 55)«. Ein § 55 ABGB gibt es nicht.
17. ABGB § 904 (NOR12018628): »die Vorschriften, welche oben (§§ 704 – 706) … gegeben werden«. Die §§ 704 bis 706 ABGB gibt es nicht.
18. ABGB § 953 (NOR12018679): »Unter eben dieser (§. 952) Beschränkung …«. Ein § 952 ABGB gibt es nicht. Zu beachten: § 953 trägt den Vermerk, er sei durch § 29 IO und § 3 Anfechtungsordnung materiell derogiert.
19. EStG § 108d Abs 1 und Abs 2 Z 1, Z 2 (NOR40069485): »im Sinne des § 10c«, »(§ 10c Abs. 1)«, »gemäß § 10c Abs. 2«. Ein § 10c EStG gibt es nicht. Befristete Sonderprämien für Hochwasser 2005; Übergangsrecht prüfen.
20. ASVG § 31b Abs 2 Z 6 (NOR40264335): »in den Angelegenheiten des § 442d Abs. 2« und »ein Ausschuss nach § 442c Abs. 1«. §§ 442c und 442d ASVG gibt es nicht.
21. ASVG § 51 Abs 3 Z 1 lit a (NOR40264337): »(§ 474 Abs. 1 zweiter Satz)«. Ein § 474 ASVG gibt es nicht. Hinweis: Fassung ab 1. 1. 2027 vorhanden, nicht gelesen.
22. ASVG § 52 Abs 1 (NOR40182325): »unbeschadet der Sondervorschriften des § 71«. Ein § 71 ASVG gibt es nicht (API-Gegenprobe).
23. ASVG § 67b Abs 5 (NOR40211046): »Die §§ 422 bis 425, 438 und 456a sind sinngemäß anzuwenden.« Ein § 438 ASVG gibt es nicht.
24. ASVG § 108h Abs 5 (NOR40270809): »Abs. 4 gilt entsprechend bei der Anwendung des § 267.« Ein § 267 ASVG gibt es nicht.
25. ASVG § 204 Abs 2 (NOR40206230) und § 317 Abs 5 (NOR12093849): »(§ 472 Abs. 3 erster Satz)« und »In der Krankenversicherung nach § 472 Abs. 1 und 2«. Ein § 472 ASVG gibt es nicht.
26. ASVG § 230 Abs 2 lit e und lit g (NOR40070988), § 242 Abs 9 (NOR40060054): »soweit auf sie nicht § 56 Anwendung findet«, »Leistungen gemäß § 261b«, »Bemessungszeitpunkt nach § 261b«.
    §§ 56 und 261b ASVG gibt es nicht (§ 264 Abs 1 Z 5 nennt „§ 261b in der am 30. Juni 2004 geltenden Fassung“).
27. ASVG § 333 Abs 3 (NOR12093871): »unbeschadet der Bestimmungen des § 477«. Ein § 477 ASVG gibt es nicht.
28. ASVG § 471g Z 2 (NOR40172564): »Die Mitteilung ist einer Meldung gemäß § 56 gleichzuhalten.« Ein § 56 ASVG gibt es nicht.
29. UGB § 185 Abs 2 (NOR40181515): »§ 136 über die Fürsorgepflicht beim Tod oder Konkurs eines Gesellschafters ist sinngemäß anzuwenden.« Ein § 136 UGB gibt es nicht (API-Gegenprobe).
30. GmbHG § 11 (NOR40161277): »die Inanspruchnahme der Gründungsprivilegierung nach § 10b«. Ein § 10b GmbHG gibt es nicht (API-Gegenprobe).
31. UGB, 5. Buch (Seehandel, Fassung dRGBl. S 219/1897; NOR12022071, NOR12022157, NOR12022288, NOR12022296, NOR12022314): § 540 Abs 2 »(§ 680, Abs. 2)«,
    § 623 Abs 3 »§ 366, Abs. 3, § 368«, § 751 Abs 2 »§ 696«, § 759 Abs 1 und 2 »§ 679«, »§ 680«, § 777 Abs 1 »(§§ 623, 679, 725, 751)«. Die Ziele §§ 366, 679, 680, 696 UGB gibt es nicht.
    Altbestand des Seehandelsrechts; rechtlich ohne Bedeutung, aber derselbe Befundtyp.

Zusammen 31 Zeilen mit 48 Treffern (39 verweisende Bestimmungen). Die Nummern 1 und 2 sind die wertvollsten (klarer Ersatz im Text erkennbar); die ASVG-Funde
(Nr. 20 bis 28) betreffen Bestimmungen, die in den Reformen 2018 und 2020 oder schon früher wegfielen, der Verweis blieb stehen.

### Verweise auf als aufgehoben vermerkte Stellen (30 Treffer, kein Fehlalarm, aber redaktionell bekannt)

Das Ziel steht im RIS-Text selbst als aufgehoben („(Anm.: Abs. 4 aufgehoben durch …)“, „(Abs. 6 aufgehoben durch VfGH, BGBl. I Nr. 1/2023)“). Beispiele:
ASVG § 10 Abs 7 → § 8 Abs 1 Z 1 lit b; § 76a Abs 1, § 227a Abs 8 und § 581 Abs 2 → § 76b Abs 4; ASVG § 54 Abs 5 → Abs 2; EStG § 108a Abs 1, 3, 5 → § 108b Abs 2
(aufgehoben durch BGBl. I Nr. 103/2005); StPO § 431 Abs 1 → § 173 Abs 6 (VfGH); StPO § 471 → § 286 Abs 1a; KFG § 40a Abs 5 Z 3 → § 37 Abs 4; KFG § 100 → § 22 Abs 2;
FSG § 2 Abs 5 → Abs 2 Z 2 lit c; FSG § 6 Abs 5 → Abs 4; UrhG § 91 Abs 2 und 2a → Abs 1a; AußStrG § 46 Abs 2 und § 54 Abs 1 Z 1 → § 46 Abs 3; IO § 176 Z 1 → § 78 Abs 4;
PStG 2013 § 67 Abs 4 → Abs 2. Ob solche Verweise „Fehler“ sind, ist Geschmackssache (oft läuft eine Folgeänderung erst später); sie sind die billigsten Treffer
für eine Liste „Verweis auf aufgehobene Stelle“.

## 4. Ursachen der Fehlalarme

**Im Eimer „existiert nicht“ (77 Fehlalarme):**

* 36 × **anderes Gesetz nicht erkannt**: das Gesetz steht am Ende einer langen Aufzählung („§ 3 Z 2 bis 4, 5, 8 und 16, … in § 4 Z 2, 3, 5 und 7 FBG“, UGB § 28/106/162),
  in einem einleitenden Satz („Folgende Bestimmungen des AVG: … § 36a über Angehörige“, ASVG § 360b), in einer Klammer („nach § 243b Abs. 10 (§ 267a Abs. 11) UGB“, GmbHG § 30g),
  nach einer eingeschobenen Silbe („nach § 8 Abs. 4 bis 7 des Familienlastenausgleichsgesetzes 1967“) oder wird nur mit Kurzform genannt (StVO in der FSG-Aufzählung, KStG, VAG, ECG, FLAG, FBG, RVO, ASVG in der EO).
* 38 × **Verweis falsch zerlegt oder Gliederung nicht erkannt**: Absätze, die zu einem früheren Paragraphen derselben Aufzählung gehören („§ 342 Abs. 1 Z 1 in Verbindung mit den Abs. 1a und 3“,
  „§ 227 mit Ausnahme des Abs. 4“, „§ 506 mit Ausnahme der unter Abs. 1 Z 1 und 2 angegebenen“), Aufzählungen über mehrere Paragraphen („67 Abs. 1, 2 und 4, 68 Abs. 1“, ArbVG § 128),
  Aufzählung unterbrochen durch „(Anm. 1)“ (StPO § 471), Gliederung nur als Bild oder Tabelle („a) b)“ unter StVO § 52 Z 17a, § 53 Abs 1 Z 28; lit n bei § 54 Abs 5; Tabelle in KFG § 49 Abs 4),
  Absätze, die als Fließtext „Abs. 2b In …“ statt „(2b)“ ausgezeichnet sind (ArbVG § 110), Litera „a.“ statt „a)“ (UGB § 189), „oder 47 Abs. 1 Z 2“ als Ziffer 47 (GlBG § 51), „3a“ als Paragraph (UrhG § 76).
* 2 × **befristete Wendung**: StPO § 147 (Anmerkung: „tritt mit Ablauf des 31. März 2025 wieder außer Kraft“; Z 2a und die Wendung „oder nach § 135a“ stehen noch im Text).
* 1 × **Anmerkung des RIS**: EheG § 59 Abs 1 → § 58 (Vermerk „materiell derogiert durch StGBl. Nr. 31/1945“).

**Im Eimer „unsicher“ (3.741, im Wesentlichen gewollt):** Verweise in Inkrafttretens-/Übergangsbestimmungen und Schlussbestimmungen (3.583 Nennungen, z. B. ASVG §§ 559 bis 733,
EStG § 124b, UStG § 28, StPO § 514, B-VG Art. 151), auf frühere Fassungen („in der am 31. Dezember 2013 geltenden Fassung“, 1.023), auf als aufgehoben vermerkte Stellen im selben Block (514),
Artikel eines Änderungsgesetzes (462), „Art“ in einem Gesetz mit Anlagen oder ohne Artikelgliederung, also meist Unionsrecht (527), Gesetzesname im Satz davor (268), mehrdeutige Z/lit-Zuordnung (62).
Was hier verloren geht: echte Verweise ins Leere in Übergangsbestimmungen (sie stehen oft absichtlich auf alte Fassungen).

Bei der Entwicklung kamen weitere, inzwischen behobene Fehlalarmquellen vor (anfangs über 430 Treffer „existiert nicht“): Paragraph „§ 0“ (Titel, Promulgationsklausel), Text der Rubrik
„Beachte für folgende Bestimmung“, Absätze mit Beginn im Fließtext („§ 30b (1) …“), Aufzählungen mit „§ 212 a“, „Z 1 bis Z 3“, „iVm“, „Z 2. a)“ in einer Marke, erster Absatz ohne Bezifferung („(1)“ fehlt im RIS, z. B. ASVG § 255).

## 5. Empfehlung

Ein Lauf über **alle Bundesgesetze lohnt sich, aber nur gestuft und mit einer Regel für die Triage**:

* Aufwand: eine Abfrage je Gesetz (nicht je Bestimmung), mit 3 s Pause und Zwischenspeicher. Für 100 Gesetze eine Stunde, für 1.000 Gesetze etwa 1 bis 2 Tage Wanduhrzeit
  mit Pausen. Die OGD-FAQ bittet um sparsame Abfragen; ich würde in Tranchen zu 100 Gesetzen laufen lassen und vorher Haralds Freigabe einholen.
* Ertrag: In 30 Gesetzen 31 neue Kandidaten (39 verweisende Bestimmungen) und zwei klare Redaktionsversehen mit erkennbarer Ersetzung (ArbVG § 237 Abs 6, AußStrG § 131c Abs 1).
  Hochgerechnet liegen in den übrigen Bundesgesetzen noch einige Dutzend. Die Funde sind ein Nebenprodukt für die Seite „Fehler“, keine Rechtsfragen.
* Triage-Last: im Mittel 5 Treffer „existiert nicht“ je Gesetz (Median 1, ASVG 39, UGB 18, EStG 18), davon etwa die Hälfte Fehlalarm. Für 1.000 Gesetze wären das etwa 5.000 Treffer von Hand;
  das ist nur mit schärferen Filtern vertretbar. Zuerst die drei größten Fehlalarmquellen beheben: (1) Gesetz am Ende einer Aufzählung oder im einleitenden Satz erkennen, (2) relative Absatzverweise
  („mit Ausnahme des Abs. 4“) dem letzten genannten Paragraphen zuordnen, (3) Bilder, Tabellen und Marken „a.“ als Gliederung lesen. Das senkt die Fehlalarmquote geschätzt auf unter 25 %.
* Trennen: „Verweis auf aufgehobene Stelle“ (kein Fehlalarm, aber billiger Befundtyp) getrennt vom „echten“ Eimer führen, ebenso den Block „UGB 5. Buch“ (Altbestand).
* Unsicher-Eimer nicht von Hand lesen; er ist die Warteschlange für ein späteres Verfahren, das Übergangsrecht nach `Grundlagen.Verweispruefung` bzw. Lean-Beweisen prüft (AGENTS.md 3.4).
* Nicht erreichbar mit diesem Werkzeug: falsche Ziele (EPG § 5 Abs 2). Dafür ist weiterhin Lesen nötig; die Liste hier kann als Prüfvorrat für Fälle dienen, bei denen die Stelle da ist, aber etwas anderes meint.

## 6. Anhang: Stichproben „existiert“ (2 je Gesetz, gelesen)

Gelesen wurden Verweis und Zielstelle; jeweils stimmt die Gliederung und der Inhalt passt zum Zusammenhang.

- ABGB: § 276 Abs 4 → § 249 Abs. 1; § 466a Abs 1 → § 460a Abs. 1
- ASVG: § 120 Z 3 → § 4 Abs. 2; § 10 Abs 3 → § 8 Abs. 1 Z 3 lit. e
- AVG: § 53b → § 53a Abs. 1 letzter Satz; § 82 Abs 10 → § 53a Abs. 2 erster und letzter Satz
- AngG: Art. 1 § 9 Abs 2 → § 8, Absatz 5; Art. 10 Abs 2 Z 15 → § 9 Abs. 1
- ArbVG: § 236 → § 235 Abs. 4; § 17 Abs 6 → § 14 Abs. 5
- AußStrG: § 131e Abs 2 → § 131a Z 2; § 131f Abs 2 → § 131c Abs. 3 bis 6
- B-VG: Art. 94 Abs 2 → Art. 97 Abs. 2; Art. 10 Abs 2 → Art. 15 Abs. 6
- BAO: § 245 Abs 5 → § 85 Abs. 2; Art. 8 Z 31 → § 245 Abs. 1 erster Satz
- EO: § 501 → § 382e Abs. 1 bis 3; § 448 → § 447 Abs. 3
- EPG: § 21 Abs 2 → § 15 Abs. 5; § 21 Abs 2 → § 20 Abs. 2
- EStG 1988: § 27a Abs 1 Z 2 → § 2 Abs. 2; § 7a Z 7 → § 4 Abs. 3
- EheG: § 92 → § 81 Abs. 1; § 131 Abs 2 Z 1 → § 42 Abs. 2
- FSG: § 26 Abs 1 Z 2 → § 25 Abs. 3 zweiter Satz; § 43 Abs 23 → § 34a Abs. 4
- GlBG: § 12 Abs 11 → § 6 Abs. 1 Z 2; § 63 Abs 5 → § 46 Abs. 4
- GmbHG: § 41 Abs 4 → § 40 Abs. 2; § 127 Abs 4 → § 30e Abs. 1
- IO: § 88 Abs 3 → § 91 Abs. 1; § 20 Abs 3 → § 41, Absatz 2
- KFG 1967: § 103b Abs 2 → § 102d Abs. 7; Art. 2 Abs 2 → § 18 Abs. 2
- KSchG: § 41a Abs 3 → § 1 Abs. 4; § 41a Abs 38 → § 28a Abs. 1
- MRG: § 46a Abs 5 → § 16 Abs. 1; § 46 Abs 2 → § 16 Abs. 6
- PStG 2013: § 57 Abs 1 Z 6 → § 2 Abs. 2 Z 6 bis 8; § 11 Abs 1 Z 4 → § 67 Abs. 1 Z 1
- StGB: § 126c Abs 1a → § 126b Abs. 2 bis Abs. 4; § 298 Abs 1 → § 151 Abs. 3
- StPO: § 514 Abs 25 → §§ 1 Abs. 2; § 66 Abs 1 Z 8 → § 195 Abs. 1
- StVO 1960: § 103 Abs 29 Z 1 → § 65 Abs. 2; § 103 Abs 12 → § 90 Abs. 4
- TEG: § 10 → § 9 Abs. 3, 4; § 28 Abs 1 → § 18 Abs. 3
- UGB: § 239 Abs 1 Z 2 → § 231 Abs. 2 Z 6 lit. b; § 906 Abs 20 → § 189 Abs. 1 Z 2
- UStG 1994: § 5 Abs 1 → § 1 Abs. 1 Z 3; § 11 Abs 1a → § 19 Abs. 1c
- UrhG: § 99c Abs 1 → § 98 Abs. 2; § 87b Abs 1 → § 16 Abs. 3
- VStG: § 69 Abs 20 Z 2 → § 39 Abs. 2 erster Satz; § 37a Abs 1 Z 1 → § 35 Z 1 und 2
- WEG 2002: § 58 Abs 7 → § 43 Abs. 1 zweiter Satz; § 25 Abs 2 → § 24 Abs. 5
- ZPO: § 507a Abs 2 Z 1 → § 500 Abs. 2 Z 3; § 590 Abs 3 → § 588 Abs. 2

Das Werkzeug unterscheidet nicht zwischen „Stelle da, Inhalt passt“ und „Stelle da, Inhalt anders“; die Stichprobe prüft nur das erste.

## 7. Reproduktion

```
python3 tools/verweise.py "ASVG" --max-abfragen 5            # ein Gesetz, eine Abfrage (Zwischenspeicher .ris-cache/)
python3 tools/verweise.py TEG --alle                          # auch die Verweise, die es gibt
python3 tools/verweise.py "StVO 1960" --json > stvo.json     # maschinenlesbar
python3 tools/verweise.py --html datei.html                  # lokale Datei, keine Abfrage
python3 verify/test_verweise.py                              # Tests, ohne Netz
```

## 8. Schritt 2 (Issue #911): Fehlalarme senken und mit 30 anderen Gesetzen erneut prüfen

Stand 13. 12. 2026, Hauptbaum, nichts committet. Geändert: `tools/verweise.py`, `verify/test_verweise.py` (jetzt 69 Tests, alle ohne Netz), dieser Bericht.
Das Gate (`lean.yml`, `check_sources.sh`) ist unverändert; das Werkzeug bleibt Hinweisgeber, die Funde sind Hinweise, keine Rechtsaussagen.

### 8.1 Was geändert wurde (Ursache, Maßnahme, Test)

Jede Änderung hat einen Offline-Test mit einer verkleinerten Fixture aus einem echten Fehlalarm (Klasse `FehlalarmQuellen` aus Schritt 1, Klasse `FehlalarmQuellen2` aus der zweiten Stichprobe).
Mit dem Werkzeugstand von Schritt 1 (Commit 668c0740) scheitern 38 der 69 Tests, mit dem neuen Stand laufen alle.

1. **Gesetz am Ende einer Aufzählung oder im einleitenden Satz** (Schritt-1-Quelle Nr. 1, 36 Fehlalarme): das Gesetz hinter dem letzten Verweis gilt für die ganze Aufzählung (Lücken ohne Verb, Klammern ohne §),
   das Gesetz aus dem Eingangssatz („Bestimmungen des AVG: …“) oder unmittelbar davor („das AVG mit Ausnahme der §§ …“, „dessen § 231“) wird erkannt; Gesetzesnamen mit Bindestrich („Unv-Transparenz-G“, „SchUG-BKV“),
   „Z P. O.“, „E-Commerce–Gesetz“, „Art. XVII § 3“ (Änderungsgesetz), „in der bis zum … geltenden Fassung“, „in der Fassung der Dienstrechts-Novelle 2004“, „Anlage 3 zur Kundmachung“. Solche Zeilen werden „unsicher“ („Gesetz unklar“) oder übersprungen.
2. **Relative Absatzverweise** (Quelle Nr. 2, 38 Fehlalarme): „§ 227 mit Ausnahme des Abs. 4“, „§ 342 … in Verbindung mit den Abs. 1a und 3“, Fortsetzungen „Abs. 2 Z 7 und 11, Abs. 5, Abs. 5a“ und „Art. 129 Abs. 1 Buchstabe c, Abs. 1a und 3“
   gehören zum zuletzt genannten Paragraphen; neu: Absatz nach „mit der Maßgabe/Abweichung, dass …“ gehört zum Paragraphen am Satzanfang, auch wenn dieser im übergeordneten Text steht (BDG § 134a, GehG § 132);
   nackte Zahlen vor „Abs.“ („…, 19d Abs. 3“) sind Paragraphen. Zwei Lesarten werden geprüft, nur wenn keine passt, bleibt „existiert nicht“.
3. **Bilder und Tabellen** (Quelle Nr. 3): fehlt Z oder lit in einem Ziel mit Bild oder Tabelle, ist das „unsicher“ (StVO § 52 Z 17a, KFG § 49 Abs 4); „17a. „GEH- UND RADWEG“ a) b)“ wird als Ziffer mit Litera gelesen.
4. Weitere Zerlegungsfehler: Paragraph mit Ziffer im Namen („§ 365m1“), „§§ 81f“, Litera „b)“ bis „d)“ in der Ebene der Ziffer (UmgrStG § 4 Z 1), „1. a)“ am Anfang des Absatzes ohne eigenen Ziffernknoten (GrEStG § 7 Abs 1),
   „Abs. 2 und 22“ (Tippfehler für „§ 22“), „Z 2 bis 4 und 3b“, „zweiter Tatbestand“, „Buchstabe c“, „(Anm. 1)“ in Aufzählungen, Abs als Fließtext („….Abs. 2b In …“).

Geprüft und **verworfen**, weil es echte Funde kostete: (a) „Abs. N meint Ziffer N“ bei Paragraphen ohne bezifferte Absätze (verliert AußStrG § 131c und StVO § 95), (b) Verweise auf Paragraphen, deren Außerkrafttreten das Gesetz selbst anordnet, zurückstufen
(verliert 7 echte Funde in ASVG, MRG), (c) „derselbe Paragraph weiter vorn mit anderem Gesetz“ (trifft in den Daten nichts). Keine dieser drei Regeln steht im Quelltext.

### 8.2 Regression: unveränderte Trefferquote

* Erste 30 Gesetze (Schritt 1), offline mit demselben Zwischenspeicher: „existiert nicht“ **158 → 82**. Von den Zeilen der Handklassifikation bleiben **alle 3 bekannten, alle 48 neuen Funde (46 verschiedene Fundstelle-Ziel-Paare) und alle 30 Verweise auf aufgehobene Stellen**;
  von den 77 Fehlalarmen bleiben 4 (StPO § 147 ×2, EheG § 59 Abs 1, KFG § 103a; die letzte Zeile ist bei genauem Lesen ein Verweis auf eine laut Anmerkung aufgehobene Stelle, § 103 Abs 6). Das sind 4 von 82 = 4,9 %,
  **nicht unabhängig**, weil die Regeln an genau diesen Zeilen entwickelt wurden.
* Die fünf Funde aus der Aufgabe werden weiter gefunden: TEG § 21 Abs 2 und § 23 Abs 2 (→ „§ 13 Abs. 2“), ArbVG § 237 Abs 6 (→ „Abs. 4 Z 2 bis 5“), AußStrG § 131c Abs 1 (→ „§ 131a Abs. 2“), StVO § 95 Abs 2 (→ „§ 94 Abs. 3“);
  dafür gibt es eigene Tests (`BekannteFunde`).
* Ein Eintrag „verloren“ in der Auswertung (StPO § 471 → „§ 286 Abs. 1 und 1a“) ist ein Schlüsselwechsel: der Fund „§ 286 Abs 1a ist laut Anmerkung aufgehoben“ steht weiter in der Liste, nur mit anderem Verweistext („1a , 287“).

### 8.3 Neue Stichprobe: 30 andere Bundesgesetze

Gesetze: GewO 1994, FPG, AsylG 2005, NAG, BDG 1979, GehG 1956, KStG 1988, GrEStG 1987, UmgrStG, BewG 1955, FLAG 1967, GSVG, AlVG 1977, AuslBG, AZG, UrlG, ASchG, AVRAG, JN, AktG, GenG, VersVG, BWG, SPG, WaffG, DSG, VwGVG, UWG, FinStrG, ZustG
(keines davon in Schritt 1). **RIS-Anfragen: 52** (30 Gesamte Rechtsvorschrift, eine je Gesetz, dazu 22 Fassungsabfragen für die NOR der verweisenden Bestimmungen der echten Funde), nacheinander, 3 s Pause, Höchstgrenze 60 eingehalten.
Gegenproben über die API für einzelne fehlende Ziele (wie in Schritt 1) wurden aus Budgetgründen nicht gemacht; die Aussage „fehlt“ gilt für den RIS-Text der Gesamten Rechtsvorschrift vom 13. 12. 2026.

4.687 Bestimmungen, 40.474 Verweise, davon 33.654 auf dasselbe Gesetz.

| Gesetz | Bestimmungen | Verweise auf dasselbe Gesetz | „existiert nicht“ Stand Schritt 1 | vor den Änderungen dieser Stichprobe | jetzt | davon A | echt (E) | Fehlalarm | Übergang |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| GewO 1994 | 358 | 3413 | 42 | 33 | 16 | 7 | 6 | 3 | 0 |
| FPG | 130 | 1128 | 3 | 3 | 3 | 1 | 2 | 0 | 0 |
| AsylG 2005 | 61 | 643 | 1 | 1 | 1 | 0 | 1 | 0 | 0 |
| NAG | 91 | 1173 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BDG 1979 | 517 | 3194 | 14 | 13 | 4 | 2 | 2 | 0 | 0 |
| GehG 1956 | 314 | 5382 | 25 | 14 | 10 | 8 | 0 | 2 | 0 |
| KStG 1988 | 52 | 579 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| GrEStG 1987 | 21 | 206 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| UmgrStG | 59 | 262 | 6 | 5 | 1 | 1 | 0 | 0 | 0 |
| BewG 1955 | 132 | 341 | 6 | 6 | 5 | 0 | 5 | 0 | 0 |
| FLAG 1967 | 119 | 742 | 2 | 2 | 2 | 1 | 0 | 0 | 1 |
| GSVG | 501 | 3765 | 9 | 5 | 4 | 1 | 1 | 2 | 0 |
| AlVG 1977 | 93 | 1167 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| AuslBG | 67 | 704 | 3 | 2 | 2 | 2 | 0 | 0 | 0 |
| AZG | 79 | 660 | 10 | 10 | 9 | 1 | 6 | 2 | 0 |
| UrlG | 24 | 84 | 1 | 1 | 1 | 0 | 1 | 0 | 0 |
| ASchG | 137 | 789 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| AVRAG | 48 | 293 | 5 | 3 | 3 | 0 | 0 | 0 | 3 |
| JN | 160 | 130 | 4 | 2 | 1 | 0 | 1 | 0 | 0 |
| AktG | 317 | 986 | 8 | 2 | 1 | 0 | 1 | 0 | 0 |
| GenG | 96 | 112 | 4 | 3 | 2 | 0 | 0 | 1 | 1 |
| VersVG | 258 | 425 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| BWG | 276 | 3925 | 36 | 15 | 12 | 10 | 1 | 1 | 0 |
| SPG | 137 | 897 | 3 | 3 | 1 | 0 | 1 | 0 | 0 |
| WaffG | 82 | 729 | 1 | 1 | 1 | 0 | 0 | 1 | 0 |
| DSG | 77 | 398 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| VwGVG | 64 | 119 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| UWG | 67 | 184 | 5 | 2 | 0 | 0 | 0 | 0 | 0 |
| FinStrG | 304 | 1011 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ZustG | 46 | 213 | 2 | 1 | 0 | 0 | 0 | 0 | 0 |
| **Summe** | **4.687** | **33.654** | **194** | **128** | **79** | **34** | **28** | **12** | **5** |

„Stand Schritt 1“ = Werkzeug von Commit 668c0740; „vor den Änderungen dieser Stichprobe“ = Werkzeug nach den Änderungen aus 8.1, **bevor** diese Gesetze gelesen wurden (die unabhängige Messung); „jetzt“ = nach den Änderungen, die sich aus dem Lesen dieser Gesetze ergaben (nicht unabhängig).

**Alle** „existiert nicht“-Treffer wurden am RIS-Text gelesen (Zielparagraph und Umgebung des Verweises in der Gesamten Rechtsvorschrift). Einteilung: **A** Verweis auf eine laut Anmerkung oder Schlussbestimmung aufgehobene Stelle (kein Fehlalarm),
**E** echter Verweis ins Leere ohne Vermerk, **F** Fehlalarm, **Ü** Verweis auf einen Paragraphen, der laut Schlussbestimmung außer Kraft tritt und für Altfälle weitergilt (kein Fund; in der Rate wie ein Fehlalarm gezählt).

| Werkzeugstand | „existiert nicht“ | echt (A+E) | F | Ü | Fehlalarmquote (F) | Fehlalarmquote (F+Ü) |
|---|---:|---:|---:|---:|---:|---:|
| Schritt 1 (668c0740) | 194 | 62 | 127 | 5 | 65,5 % | 68,0 % |
| nach Schritt 2, vor Lesen dieser Gesetze (**unabhängig**) | 128 | 61 | 62 | 5 | **48,4 %** | **52,3 %** |
| nach Schritt 2, nach Lesen dieser Gesetze (nicht unabhängig) | 79 | 62 | 12 | 5 | 15,2 % | 21,5 % |

* **Das Ziel „unter 15 %“ ist nicht nachgewiesen.** Auf unbekannten Gesetzen blieb die Fehlalarmquote bei rund 50 % (Schritt 1: 48,7 % bei den ersten 30 Gesetzen, 65 % beim damaligen Werkzeug an den neuen). Die Änderungen
  aus Schritt 2 haben die Zahl der Treffer an den neuen Gesetzen von 194 auf 128 gesenkt; erst die Korrekturen, die aus dem Lesen dieser Gesetze folgten (55 weitere Fehlalarme, 16 davon Gliederung, 19 Gesetz nicht erkannt, 20 Paragraphen mit Ziffer im Namen oder „§§ 81f“),
  brachten 79 Treffer, und diese Zahl taugt nicht als Schätzung für das nächste Gesetz.
* **Trefferquote der echten Funde unverändert:** alle 62 echten Treffer (34 A, 28 E in 22 Funden) stehen im Lauf von Schritt 1 und im jetzigen Lauf; ebenso bleiben in den ersten 30 Gesetzen alle echten Treffer (8.2). Im mittleren (unabhängigen) Lauf fehlte eine echte Zeile (JN § 17 Abs 4: „Abs. 2 Z 1 bis 3 und 6“ wurde dort durch eine zu großzügige Zweitlesung als vorhanden gewertet), sie ist nach der Korrektur wieder da.
* 55 Fehlalarme, die in den Stufen wegfielen, und die 12 verbliebenen: Ursachen unten (8.5).

### 8.4 Neue echte Funde (22, in 28 Zeilen)

Jede Zeile: Fundstelle samt NOR der **verweisenden** Bestimmung (Fassung vom 13. 12. 2026), Zitat aus dem RIS-Text (jedes Zitat wurde als Zeichenkette gegen den RIS-Text geprüft), das Ziel.
Übergangsrecht (AGENTS.md 3.4): keine der Fundstellen liegt in einer Inkrafttretens- oder Übergangsbestimmung (diese stuft das Werkzeug zurück); bei BDG § 152c Abs 9 und BWG § 41 ordnet das Gesetz für Altfälle frühere Fassungen an,
das ist beim Lesen zu berücksichtigen. Die Stichwortsuche in `site/fehler.md`, `site/fehler/*.md` und in den Titeln von `gh issue list` ergab keinen dieser Funde (die Issues #1007 bis #1010 betreffen die Funde aus Schritt 1).

1. GewO 1994 § 14 Abs 5 (NOR40204189): »Die Voraussetzungen für die Ausübung eines Gewerbes gemäß § 121 Abs. 1 Z 2 und 3, § 135 Abs. 3 Z 1 und 2 und § 151a Abs. 2 werden auch erfüllt, wenn« § 121 Abs 1 hat nur Z 1 und 2. Frühere Inkrafttretensbestimmungen der GewO nennen „§ 121 Abs. 1 Z 3“; heute hat Abs 1 nur zwei Ziffern.
2. GewO 1994 § 50 Abs 1 Z 5 (NOR40140944): »in den Fällen des § 55 Abs. 2 zweiter Satz und Abs. 3 die dort bezeichneten Waren auch schon bei der Entgegennahme der Bestellung« § 55 fehlt (auf § 54 folgt § 57). Auch § 56 fehlt im Text.
3. GewO 1994 § 288 Abs 1 (NOR40168102): »Die §§ 286 bis 294, 368 Z 13 sowie Z 14, soweit Z 14 die §§ 286 bis 294 betrifft, gelten auch für die von den Bestimmungen dieses Bundesgesetzes ausgenommenen Tätigkeiten.« § 368 ist ein einziger Satz ohne Ziffern. Eine weitere Nennung „§ 368 Z 13a bis 13d und Z 14“ steht in einer Übergangsbestimmung (dort zurückgestuft).
4. GewO 1994 § 365a Abs 4 (NOR40263426): »gemäß § 37 Abs. 1, so hat die Partei der Behörde die Sozialversicherungsnummer« § 37 fehlt (auf § 34 folgt § 38).
5. FPG § 39 Abs 3c Z 2 (NOR40278236): »ob der Fremde seiner Verpflichtung aus dem gelinderen Mittel gemäß § 39 Abs. 7a oder 7b nicht nachkommt;« § 39 hat Abs 7 und 7a, aber keinen Abs 7b. Die Fundstelle gilt in dieser Fassung seit 12. 6. 2026 (BGBl. I Nr. 39/2026).
6. FPG § 57 Abs 4 Z 1 (NOR40278247): »die Rückkehrentscheidung gemäß § 59 Abs. 6 vorübergehend nicht durchführbar,« § 59 hat nur Abs 1 bis 4.
7. AsylG 2005 § 67 Abs 2 (NOR40180799): »Wird ein Verfahren zur Erlassung einer Rückkehrentscheidung gemäß § 10 Abs. 1 Z 4 oder 5 eingeleitet« § 10 besteht aus einem Absatz ohne Ziffern. § 10 ist heute ein einziger Absatz („Ist gemäß Art. 37 der Verfahrensverordnung, § 52 Abs. 1 bis 3 oder § 61 Abs. 1 Z 1 FPG eine aufenthaltsbeendende Maßnahme zu erlassen, …“); die Fundstelle gilt in dieser Fassung seit 1. 6. 2016.
8. BDG 1979 § 152c Abs 14 (NOR40250375): »mit einem im Abs. 9 Z 1 angeführten Arbeitsplatz angehört hat« § 152c Abs 9 hat keine Ziffern. Abs 9 nennt die Arbeitsplätze im Fließtext („Kompaniekommandant, Bataillonskommandant oder Regimentskommandant“); eine Übergangsbestimmung ordnet für Altfälle „§ 152c Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 123/1998“ weiter an.
9. BDG 1979 § 203d Abs 5 Z 4 (NOR40197722): »gemäß § 20 Abs. 1 Z 3, 3a, 3b oder 4 aufgelöst wurde.« § 20 Abs 1 kennt Z 3 und 3a, aber keine Z 3b.
10. BewG 1955 § 20 Abs 3 (NOR12052947): »Hauptfeststellungszeitpunkten gemäß Abs. 1 Z 1 durchzuführen.« § 20 Abs 1 hat keine Ziffern. *(mit Vorbehalt: die Gliederung des RIS-Textes kann vom Gesetzblatt abweichen)*
11. BewG 1955 § 59 Abs 2 (NOR12052944): »zum inländischen Betriebsvermögen gehören (§ 79 Abs. 2 Z 3).« § 79 Abs 2 hat keine Ziffern (die Aufzählung steht in Abs 1). Die Aufzählung des Inlandsvermögens steht in Abs 1 („das inländische Betriebsvermögen“ als dritter Posten); Abs 2 hat nur zwei Sätze. Naheliegend ist „§ 79 Abs. 1 Z 3“, das ist eine Vermutung. *(mit Vorbehalt: die Gliederung des RIS-Textes kann vom Gesetzblatt abweichen)*
12. BewG 1955 § 65 Abs 1 (NOR12051367): »gilt der Stichtag, der sich nach § 71 ergibt.« § 71 fehlt (auf § 70 folgt § 76). Ebenso § 65 Abs 5 Z 2 (»Stichtages, der sich nach § 71 ergibt«). Im RIS-Text folgt auf § 70 sofort § 76; §§ 71 bis 75 fehlen ohne Anmerkung.
13. BewG 1955 § 68 Abs 3 (NOR40168651): »in der jeweils geltenden Fassung, gilt § 72.« § 72 fehlt (auf § 70 folgt § 76). Auch hier folgt im RIS-Text auf § 70 der § 76.
14. GSVG § 33a Abs 2 (NOR40049997): »nach dem Hochschulstudium (§ 116 Abs. 9 Z 2) betreffen« § 116 Abs 9 hat keine Ziffern. Abs 9 hat keine Gliederung; Abs 7 behandelt die Ersatzzeiten für Schul- und Hochschulbesuch. *(mit Vorbehalt: die Gliederung des RIS-Textes kann vom Gesetzblatt abweichen)*
15. AZG § 15f Z 3 (NOR40090339): »oder des Abs. 4 Z 1 bis 3 genannten Bestimmungen« § 28 Abs 4 hat nur Z 1 und 2. Z 3 ist nicht als „aufgehoben“ vermerkt. *(mit Vorbehalt: die Gliederung des RIS-Textes kann vom Gesetzblatt abweichen)*
16. AZG § 19a Abs 9 (NOR40243245): »Der Abs. 8 Z 1 zweiter Satz und Z 2 zweiter Satz sind nicht anzuwenden.« § 19a Abs 8 hat keine Ziffern. Abs 8 besteht aus zwei Sätzen; „Z 1“ und „Z 2“ könnten diese Sätze meinen (Vermutung), eine Gliederung nach Ziffern gibt es nicht. *(mit Vorbehalt: die Gliederung des RIS-Textes kann vom Gesetzblatt abweichen)*
17. AZG § 28 Abs 2 Z 1 (NOR40269387): »§ 19a Abs. 2 oder 6 oder § 20a Abs. 2 Z 1 hinaus einsetzen« § 20a Abs 2 hat keine Ziffern. Abs 2 besteht aus zwei Sätzen, wieder vermutlich Sätze statt Ziffern. Dazu AZG § 28 Abs 2 Z 3 lit a und lit b mit demselben Ziel „§ 20a Abs. 2 Z 2“. *(mit Vorbehalt: die Gliederung des RIS-Textes kann vom Gesetzblatt abweichen)*
18. UrlG § 10a Abs 2 (NOR40144615): »§ 3 Abs. 2 bis 4, §§ 9, 10 und 14 finden auf den Zusatzurlaub keine Anwendung.« § 9 fehlt (auf § 8 folgt § 10).
19. JN § 17 Abs 4 (NOR40243722): »Über die Enthebung nach Abs. 2 Z 1 bis 3 und 6 hat das Gericht« § 17 Abs 2 hat Z 1 bis 5.
20. AktG § 228 Abs 1 (NOR40109387): »Antragsberechtigt sind nur Aktionäre, die auch gemäß § 225c Abs. 3 Z 2 antragsberechtigt wären.« § 225c Abs 3 hat nur Z 1 (lit a, b).
21. BWG § 3 Abs 3 Z 1 (NOR40278033): »mit Ausnahme von § 31 Abs. 2, § 38 Abs. 4, § 41 Abs. 1 bis 4, 6 und 7;« § 41 hat nur Abs 1 und 2. Frühere Inkrafttretensbestimmungen nennen „§ 41 Abs. 3, 3a und Abs. 4“ und „§ 41 Abs. 6“. Die Fassung der Fundstelle gilt bis 31. 12. 2027; eine spätere Fassung wurde nicht gelesen.
22. SPG § 38b Abs 4 (NOR40185376): »eine wiederholte Anordnung ist zulässig. § 49e Abs. 2 gilt.« § 49e fehlt (auf § 49c folgt § 50). Die §§ 49d und 49e stehen in der Inkrafttretensbestimmung zu BGBl. I Nr. 61/2016, sind im Text heute aber nicht mehr enthalten (auf § 49c folgt § 50), ohne Anmerkung.

**Verweise auf laut Anmerkung oder Schlussbestimmung aufgehobene Stellen (34 Zeilen, Klasse A; redaktionell bekannt, nicht als Fund gedacht):**

- GewO 1994: § 69 Abs 2 Z 5 → § 94 Z 1; § 73 Abs 5 → Abs. 4; § 150 Abs 5 → § 94 Z 20
- FPG: § 61 Abs 3 → Abs. 5
- BDG 1979: § 104a Abs 3 Z 1 → § 125b Abs. 3; § 140 Abs 3 → Abs. 1 und 2
- GehG 1956: § 12b Abs 3 Z 3 → §§ 49a, 105 und 160; § 57 Abs 3 → § 71 Abs. 4; § 59d → §§ 57 bis 59c, 71 und 71a; § 61 Abs 3 → § 59 Abs. 3 bis 12; § 77 Abs 8 → § 32; § 77 Abs 8 Z 6 → § 32 Abs. 4; § 117 → § 107; § 125 Z 4 → § 128
- UmgrStG: § 38e Abs 2 → § 38d Abs. 3 und 4
- FLAG 1967: § 3 Abs 5 → Abs. 4 letzter Satz
- GSVG: § 50 Abs 5 → § 148
- AuslBG: § 28a Abs 1 → § 28 Abs. 1 Z 1, 4 und 5; § 28a Abs 2 Z 1 → § 28 Abs. 1 Z 1, 4 und 5
- AZG: § 27 Abs 3 → § 7 Abs. 4
- BWG: § 20b Abs 1 Z 1 → § 5 Abs. 1 Z 6, 7 und 9; § 21 Abs 1a → Abs. 1 Z 1, 6 und 7; § 21 Abs 3 → Abs. 1 Z 1, 6 und 7; § 21b Abs 3 → Abs. 1 und 2; § 73a → Abs. 5; § 77 Abs 4 Z 15 → §§ 74 und 74a; § 98 Abs 3 Z 11a → § 35 Abs. 3; § 98 Abs 4 → § 78 Abs. 7; § 98 Abs 5b Z 8 → § 35 Abs. 3; § 98 Abs 5c Z 6 → § 35 Abs. 3

**Ü** (5 Zeilen, kein Fund): AVRAG § 1 Abs 4, § 11 Abs 3a, § 11a Abs 3 → § 12 („§ 12 tritt mit Ablauf des 31. März 2025 mit der Maßgabe außer Kraft, dass diese Bestimmung weiter …“); FLAG § 39g Abs 6 → § 8a („§ 8a entfällt rückwirkend ab 1. Jänner 2019 mit folgenden Maßgaben“);
GenG § 94 → § 93 („§ 93 tritt am 31. Dezember 1991 außer Kraft“, § 94a).

### 8.5 Ursachen der Fehlalarme in der zweiten Stichprobe

* **55 Fehlalarme, die durch die Korrekturen nach dem Lesen entfielen:** 20 Paragraphen mit Ziffer im Namen (GewO „§ 365m1“, „§ 365n1“) und „§§ 81f“; 19 Gesetz nicht erkannt (Gesetz hinter dem Verweis 13, früher Fassung 4, „Anlage 3 zur Kundmachung“ und „Art. XVII“ 2); 16 Gliederung (Maßgabe-Absätze 4, Litera in der Ebene der Ziffer 4, „1. a)“ im Absatz 1, Ketten 7: AZG § 9 „19a Abs. 2 und 6“, AktG „Abs. 2 und 22“, BWG Art. mit „Buchstabe“ 2, BWG § 99c, SPG „3b“, UWG „20 bis 26“).
* **12 verbliebene Fehlalarme:** GewO § 365a Abs 1 Z 20 und § 365b Abs 1 Z 17 (3 Zeilen; „Abs. 1 Z 3a“ gehört zu § 87, der in § 91 genannt wird), GehG § 94 Abs 10 Z 3 (2; „§ 152b … BDG 1979“ steht in einem anderen Absatz), GSVG § 27c Abs 4 (ASVG § 30a, Gesetzesname fehlt am Verweis),
  GSVG § 120 Abs 7 Z 2 (RIS-Restfassung eines aufgehobenen Abs 7, die Anmerkung dazu sagt das selbst), GenG § 48 Z 3 („Abs. 6“ meint die Ziffer 6, alte Schreibweise; die Regel „Abs. N = Ziffer N“ kostet echte Funde, siehe oben), BWG § 98 Abs 2 Z 7a („Abs. 7“ gehört zu § 30a BWG im selben Satz),
  AZG § 20 Abs 1 (2; Aufzählung „18d 18e“ ohne Komma), WaffG § 45 Z 5 („50 Abs. 1 Z 3, Abs. 2 und 3“ nach eingeschobenem Halbsatz).
* **Falsch bewertet, nach dem Lesen korrigiert:** BDG § 177 Abs 2 Z 2 → „Abs. 4 Z 1 und 5“ sah zunächst wie ein echter Fund aus; im Eingangssatz steht „§ 10 ist mit der Maßgabe anzuwenden, daß … die Kündigungsgründe des Abs. 4 Z 1 und 5 nicht gelten“, der Absatz gehört also zu § 10. Das ist die Maßgabe-Regel aus 8.1.

### 8.6 Stichproben „existiert“ und „unsicher“

* **„existiert“:** 2 zufällige Zeilen je Gesetz (60, Zufallssamen 20261213, nur Verweise mit Absatz, Ziffer oder Litera): Ziel und Zielstelle samt Anfang des Textes gelesen, in allen 60 passen Ziel und Sinn. Kein falsch-negativer Treffer
  (Obergrenze des Anteils verfehlter Funde bei 60 fehlerfreien Proben etwa 5 % bei 95 % Sicherheit). Das Werkzeug unterscheidet weiter nicht zwischen „Stelle da, Inhalt passt“ und „Stelle da, Inhalt anders“.
* **„unsicher“:** 4.377 Zeilen (Schritt 1: 3.741 bei weniger Verweisen); 20 zufällige Zeilen mit „fehlt“-Detail ohne Inkrafttretensvermerk gelesen: alle sind Unionsrecht („Art. 4 Abs. 1 der Verordnung (EU) Nr. 575/2013“), andere Gesetze („§ 83 Abs. 4 BAO“, „§ 186 BAO“)
  oder Zuordnungsfragen; ein echter Fund war nicht darunter (SPG § 91c „§ 53 Abs. 3a Z 2 bis 4 und 3b“ ist als „Abs 3b“ vorhanden).

### 8.7 Grenzen und Empfehlung

* Das Werkzeug ist auf die Gesetze zugeschnitten, an denen es entwickelt wurde: An den ersten 30 Gesetzen liegt die Quote bei 5 %, an den zweiten 30 nach Anpassung bei 15 bis 22 %, vor der Anpassung bei 48 bis 52 %. Die neuen Gesetze brachten jeweils eine Reihe
  eigener Schreibweisen (Paragraphen mit Ziffer, alte Schreibweise „Abs.“ für Ziffer, Aufzählungen ohne Komma, Maßgabe-Sätze). Ein weiterer Lauf über alle Bundesgesetze würde daher weiter etwa 50 % Fehlalarme in der Triage liefern, selbst wenn die bekannten Quellen behoben sind.
* Was hilft: (1) den Treffer nicht als Fundliste, sondern als Triage-Warteschlange führen, A und Ü getrennt ausweisen (A: 55 % der echten Zeilen); (2) Tranchen zu etwa 30 Gesetzen, nach jeder Tranche die neuen Ursachen beheben und nur die Treffer lesen, die unter den Regeln bleiben;
  (3) die echten Funde sind überwiegend alte Gliederungsfehler (Z/lit fehlt, Paragraph nicht mehr da); in dieser Stichprobe 22 Funde bei 79 Treffern, das ist von Hand tragbar.
* Entscheidung für die Koordination: Soll Schritt 3 (alle Bundesgesetze) vorbereitet werden, dann nur mit der Zielgröße „unter 15 % in der laufenden Tranche“ nach Anpassung an die Tranche und nicht als Garantie. Haralds Freigabe für die Last der RIS-Abfragen steht aus.
* Nicht geändert: Gate, `lean.yml`, `check_sources.sh`, `paper/`, `CORRECTIONS.md`, `PLAN.md`, `site/befunde.md`, `site/faelle.md`, Lean-Code. Keine Issues angelegt, nichts committet.

### 8.8 Reproduktion Schritt 2

```
python3 verify/test_verweise.py      # 69 Tests, ohne Netz
python3 tools/verweise.py "GewO 1994" FPG "AsylG 2005" NAG "BDG 1979" "GehG 1956" "KStG 1988" "GrEStG 1987" UmgrStG "BewG 1955" "FLAG 1967" GSVG "AlVG 1977" AuslBG AZG UrlG ASchG AVRAG JN AktG GenG VersVG BWG SPG WaffG DSG VwGVG UWG FinStrG ZustG --max-abfragen 30 --json
```
