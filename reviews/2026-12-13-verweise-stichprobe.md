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
