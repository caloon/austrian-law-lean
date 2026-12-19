# Review rs-anfuehrung (Rechtsprechung: »…« statt „…“), 19. 12. 2026

Worktree /home/hsy/p/austrian-law-lean-rsa, Branch rs-anfuehrung, `git diff main...HEAD`. Nur gelesen, nichts geändert.
Pfade unten relativ zu `AustrianLawLean/`.

## Befunde

Gesamturteil: Die Änderung ist sauber. Kein Lean-Code und kein Text außerhalb der Rechtsprechungs-Abschnitte verändert (777/777 Dateien:
alles vor und nach `## Rechtsprechung` zeilengleich). Von rund 1 220 neuen »…«-Stücken fand ich per Skript nur die unten genannten
als falsch. Es gibt keinen Befund, der den Merge blockiert; 1 bis 4 sollten vorher noch korrigiert werden.

1. **Mittel** `WrWettG/Spielerschutz.lean:55`: `Der Gesetzeswortlaut nimmt »Livewetten auf Teilergebnisse oder das Endergebnis« aus.`
   Das ist Normtext (§ 25 Wr WettenG), kein Rechtsprechungswortlaut, und vor dem Zitat steht keine Kennung. Richtig: `„Livewetten auf Teilergebnisse oder das Endergebnis“`
   (stand vorher so).
2. **Mittel** `StVO/HaltenParken.lean:111-112`: Zitat öffnet mit `»nicht auch das darüber hinausgehende Aufsuchen eines` und endet auf der
   Fortsetzungszeile mit `verstanden werden“`. Das schließende Zeichen blieb „“. Richtig: `werden«`. (Einziger solcher Fall; die Prüfung auf unausgewogene »«/„“ je Listenpunkt fand sonst nur Fehlalarme.)
3. **Mittel** `Faelle/Prothese.lean:100`: Das Zitat von RS0092466 endet jetzt mitten im Satz `…sondern Teil des Körpers des«`. Das Wort fehlt, weil
   der Zwischenspeicher einen RIS-Tippfehler hat (`des Verletzen.`) und der Korrekturlauf dort abgeschnitten hat. Vorher: `…des Verletzten.“`. Richtig: `des Verletzen [sic].«` oder
   ganz mit `Verletzten` und Hinweis. Im selben Zitat steht `implantierte Knochenspan` (RIS: `implantierte`, vorher `implantierter`) ohne `[sic]`.
4. **Niedrig-Mittel** `StbG/Lebensunterhalt.lean:127`: `…und mit »einzelnen Monaten unterschritten«: je 0 Treffer`. Das ist ein Suchwort der Gegenprobe (steht in
   derselben Zeile hinter `--suchworte "einzelnen Monaten"`), also eigene Wörter: `‚einzelnen Monaten unterschritten‘`.
5. **Niedrig** Tippfehler des RIS wörtlich übernommen, aber ohne `[sic]`, obwohl das Modul vorher richtig schrieb: `BEinstG/Diskriminierung.lean` (`Diskrimierung`, Zeile im
   Zitat zu RS0130640), `IO/InsolvenzGmbH.lean:39` (`beider GmbH`, vorher `bei der GmbH`). Wortlaut stimmt mit dem Zwischenspeicher; ein `[sic]` wäre Hausregel-konform. Gegenbeispiel: `ZPO/Kosten.lean` hat das vorhandene `[sic]` bei `denn [sic],` entfernt.
6. **Niedrig** `ABGB/VerjaehrungHemmung.lean:138`: `das Erstgericht hatte »die 30-jährige Verjährungsfrist« …` steht bei `OGH 3 Ob 107/95`. Im Zwischenspeicher liegt von 3 Ob 107/95 nur der
   Rechtssatz (209 Zeichen, JJR_19951011_…0030OB00107_95…), der die Wendung nicht enthält; sie steht nur in anderen Entscheidungen (2 Ob 116/16x, 4 Ob 178/20k). Das Zitat ist also für die genannte Entscheidung nicht belegt (der Satz davor steht ebenfalls noch in „…“).
7. **Niedrig** Satzzeichen im Zitat: Der Korrekturlauf setzt den Punkt vor `«` auch dort, wo das Original noch weitergeht, z. B. `ArbVG/Betriebsvereinbarung.lean:69` (`…möglich.«`, RIS: `möglich (§ 32 Abs 1 ArbVG).`),
   `BPraesWG/Ergebnis.lean:117` (`…1. ZPEMRK.«`, RIS: Klammerzusatz dahinter), `GSchG/Berufung.lean:93` (`…vorgenommen worden.«`, RIS: Verweis in Klammern), `VoGrG/Amtssprache.lean:30` (`…als erlassen.«`, RIS: `erlassen (mit Judikaturhinweisen).`). Inhalt gleich, Wortlaut nicht ganz.
8. **Niedrig** Kürzung zu `[…]`: `KFG/Strafen.lean`, `KHVG/Obliegenheit.lean` (`10.000,[…]` statt `10.000,--`; im Bericht erklärt), `BierStG/Steuer.lean:56` (`»[…]icht anders darf…`, vorher `[n]icht`; sieht
   wie ein Zeichenfehler aus, besser `[N]icht` wie im Original `Nicht`), mehrere `[erfüllt]`/`[ist]`/`[blieben]` zu `[…]` (VOG/Anspruch, WG/Aufschub, ZDG/Zivildiensterklaerung, UStG/Kleinunternehmer ...). Aussage bleibt, eine Einfügung des Moduls ging verloren.
9. **Niedrig** `BVG/KinderrechteAnspruch.lean:25`: `Normen u.a. »BVG über die Rechte von Kindern«` ist RIS-Metadatenfeld (Normenzeile), kein Rechtsprechungswortlaut; dabei wurde `Art2` aus dem Zitat entfernt. Besser ‚…‘ oder ohne Anführung.
10. **Niedrig** `ZPO/Urteilsfaellung412.lean:76`: In der eigenen Einordnung steht jetzt `»Entscheidung ergeht schriftlich«` (Wortlaut-Wendung aus RS0037024, aber im eigenen Satz); darauf folgt unverändert `nicht modelliert; nicht modelliert.` (doppelt, aus dem Bestand).
11. **Niedrig, Vollständigkeit** In `## Rechtsprechung` bleiben mindestens 33 Zitate ab 50 Zeichen in „…“, deren Text im Zwischenspeicher wörtlich steht und nicht im Normtext der Datei (Beispiele: `AVG/Entscheidungsfrist` 2x,
    `AbgEO/Einstellung`, `BVG/Individualantrag`, `FLAG/Kalender`, `GlBG/Verfassung` 3x, `StGG/Eigentum` 3x, `StGG/Freizuegigkeit`, `StGG/Grundrechte`, `StVWien/Minderheitenrechte`, `UStG/Vorsteuer` L03). Viele liegen über Zeilenumbrüche
    oder zählen als „Begriff“. Auch `ZPO/Verfahrensgang.lean:81` (`„unterliegen auch der absoluten Anwaltspflicht“ (RS0119921)`) und `GebG/Wettgebuehr` (`„unterschiedslos Online-Wetten…“`, `.J02`). Das widerspricht dem Bericht nicht (ist dort als Rest ausgewiesen), nur Hinweis, dass die Liste nicht vollständig ist.
12. **Formal** Zeilen wurden zusammengeführt: Das Diff hat 5 151 gelöschte gegen 3 827 neue Zeilen; die auf mehrere Zeilen umbrochenen Listenpunkte stehen jetzt teils in Zeilen bis 2 650 Zeichen (z. B. `UIG/Verfahren.lean:82`, `FSG/Entziehung.lean:28`). Markdown bleibt korrekt (siehe 4.), aber der Diff ist unlesbar für Review und die Fortsetzungszeilen sind nur teilweise erhalten. Kein Inhaltsfehler.

## Stichprobe

Methode: (a) Skript über **alle** 777 Dateien: aus dem Diff alle neu entstandenen einzeiligen »…«-Stücke (1 220) mit der nächsten davorstehenden
Kennung (RS-Nr., ECLI, JFR/JFT, Geschäftszahl) gegen den Zwischenspeicher geprüft (Teilstücke an `[…]`/`…` getrennt, `[..]`-Einfügungen entfernt, normalisiert):
962 gefunden im Dokument der genannten Kennung, 188 Kennung dort nicht auffindbar (Geschäftszahl ohne Dokument, Kennung steht im Satz davor), 70 zunächst nicht; davon bei Handprüfung 24 Zuordnungsfragen (Kennung steht in
Klammer oder im Satz, Zitat gehört zum nahen Entscheidungstext: in Ordnung) und die Befunde 3, 5, 6, 7 oben. Jedes der 1 220 Stücke wurde außerdem gegen den gesamten Zwischenspeicher gesucht: 10 ohne Treffer (die Fälle in 5, 7, 8, GKTG und StGB/Verhetzung: Handprüfung ok, Abweichungen nur
Satzzeichen, `[…]`-Klammern, geschütztes Bindestrich-Zeichen). (b) Von Hand gelesen (Wortdiff, Kontext, Cache-Text) mehr als 60 Punkte aus 40+ Gesetzen, davon:

- ABGB Auslegung (RS0008896, RS0008796, RS0008836, RS0008776, RS0008800, RS0008799, RS0008877, RS0008979, RS0008912): ok, nur Zeichen getauscht.
- ABGB Adoption (6 Ob 297/05b, `Sachlage` zu `Sach-`): ok, entspricht RIS. ABGB VerjaehrungHemmung (4 Ob 124/14k, 3 Ob 222/12m, 10 Ob 59/11s: ECLI ergänzt): ok; 3 Ob 107/95: Befund 6.
- StGB Imstichlassen (RS0093408, RS0093422, RS0093506, RS0093466, RS0093449): Kennung vor jedem Zitat, ok. StGB Verhetzung (RS0131087): ok, eckige Klammern stehen im Original. StGB Ehre, FahrlaessigeToetung, Koerperverletzung: ok.
- ZPO Verfahrensgang (7 Ob 10/05d, RS0119921): ok; zwei ECLI-Verweise stimmen. ZPO Kosten (RS0036203): ok bis auf `[sic]` (5). ZPO Urteilsfaellung412: 10.
- ASVG-Gruppe: Module enthielten nach Stichproben nur einfache RS-Zitate; ok. EStG Werbungskosten (Ro 2023/13/0009), EStG Pauschalierung (Ra 2025/15/0103, `die` zu `eine`: ok, RIS), EStG GeerbteWohnung: ok.
- AVG Bescheid (Ra 2025/10/0162): ok. B-VG/BVG: Gleichstellung (B803/2013), Gleichheit, Individualantrag, Beschwerde: ok bis auf 9.
- StVO Geschwindigkeit (RA2018110187.L04, RA2020110229.L01), StVO Unfall (Ra 2024/02/0212, `StVO 1960` zu `StVO`: ok laut RIS), StVO Verkehrsfremd, StVO HaltenParken: Befund 2.
- VwGG/VwGH-Einträge: ALSAG Beitrag, GSpG Abgabenschuld/Gluecksspielabgabe, LDG Disziplinar (JWR_1999090028 X04 ok), LDG Mehrdienst, GemeindeAbg Verkehrsflaechenbeitrag (Zitat aus JWR_2008170055 ok), FPG Einreiseverbot (Ra 2024/22/0050), IFG Verfahren (Fr 2026/09/0007 F02), UVPG, BVergG Schwellenwerte (Ra 2021/04/0127: `sind` entfernt, RIS ohne `sind`, ok), PStG Berichtigung (J03 `mitbeteiligten`: ok), StbG, UIG Verfahren (Ra 2026/09/0019).
- VfGH-Einträge: StGG Eigentum, Erwerbsfreiheit, Freizuegigkeit, Hausrecht, Meinung, BPraesWG Ergebnis (WI6/2016), GKTG Amtshandlungen (G 27/2014 zwei Zitate), VoGrG Amtssprache (B610/12), StVWien Minderheitenrechte, ErbStG (G23/07), EMRK-Module: ok bis auf 7, 11.
- Kleinere: BAO, BEinstG, BierStG (5, 8), GenG (`Geschäftsantheilen` zu `Geschäftsanteilen`: im RIS modernisiert, ok), GlBG (Belaestigung, Tatbestaende, Rechtsfolgen, Guetter), KSchG GemischterZweck, TNG Begriffe, UmgrStG Gesellschaftsrecht, WGG Finanzierungsbeitrag, VersVG Praemienverzug, PKG Information, VerG Gruendung, WaffG, WG Aufschub, FinStrG Zustaendigkeit, KFG (Lenkerauskunft, Strafen), KHVG, GSchG Berufung, IO InsolvenzGmbH, UStG Vorsteuer: ok bis auf die genannten Befunde.

**Zu Frage 2 (80 Korrekturen):** Ich habe das Wort-Diff aller Abweichungen über die 777 Module ausgewertet (235 Stellen jenseits von Anführungszeichen; davon ~110 reine Kennungs-Ergänzungen) und rund 60 Korrekturen von Hand gegen den Zwischenspeicher gelesen. Alles sind
Schreibweise, Wortform, Auslassung oder Ersatz von `[…]`, `VwG`/`VwGH`/`MRK` zu ausgeschrieben, `1960`/`1997`/`1967` nach Gesetzesnamen weggefallen, Leerstellen in Normzitaten (`§ 8 Abs 3` zu `§8 Abs3`), Groß/Klein des Anfangsworts, Verbformen (`zu` zu `zukommt`). Inhaltlich verändert wurde nichts außer
den in 3 und 8 genannten Verlusten. Auffällig, aber nicht falsch: `KSchG/GemischterZweck` `letztlich` zu `nur`, `StGG/Schranken` `taugliche` gelöscht, `TNG/Begriffe` `ist teilnichtig` zu `als teilnichtig` (alle laut Cache so).

**Zu Frage 3:** Außerhalb `## Rechtsprechung` unverändert in allen 777 Dateien; Lean-Code unverändert (kein `sorry`, keine Zeile außerhalb von `/-! … -/`-Blöcken im Diff). Einzige Änderungen auf einem Nicht-Lean-Pfad: `verify/zitate_bestand.json` (nur gesenkt, keine Datei erhöht oder neu, Summe 4 494 zu 1 599, 346 Dateien entfallen) und der Bericht.

**Zu Frage 5 (‚…‘):** Die neuen ‚…‘-Stücke durchgesehen (häufigste: `‚keine Rechtsprechung‘` 16x, Schlagwörter wie `‚Schonzeit‘`, `‚Mediator‘`, `‚GKTG‘`, Suchwörter in Abfragezeilen wie `‚todte Hand‘`, `‚um fünf geringerer‘`, `‚unablösbare Leistung‘`, `‚größere Zahl von Menschen‘`).
Fast alle sind Suchwörter, Formeln oder Kurzbegriffe: ok. Zwei Grenzfälle, beide innerhalb eines »…«-Zitats als verschachteltes Zitat und damit regelkonform: `FPG/Einreiseverbot` (`‚schwerwiegende Gefahr…‘`), `UIG/Verfahren:82` (`‚materieninhärenten Verschwiegenheitspflichten‘`). `‚nicht bloß potentiell, sondern aktuell beeinträchtigt‘` (VfGH-Volltext Rn 32, nur im Volltext, nicht im Cache prüfbar) ist ein Wortlaut-Zitat des Gerichts und müsste »…« sein, wenn es wörtlich ist (Datei mit `Vorwirkungen`/Individualantrag, Fundstelle über `grep` auffindbar); ich habe das nicht verifiziert.

## Werkzeuge

- `python3 tools/hinweise.py --nur-fehler`: **0 Fehler, 0 Hinweise**; 6 067 Rechtssatz-Zitate geprüft, 4 292 nicht prüfbar (kein Text im Zwischenspeicher oder keine Kennung davor). Exit 0.
- `python3 verify/zitate_gate.py`: **Exit 0**; 1 599 Fehlzitate in 448 Dateien (Bestand 1 599), 122 Dateien ohne Text offline übersprungen.
- `python3 verify/test_rechtsprechung.py`: **66 Tests, OK**.
- Eigene Hilfsskripte (nur lesend) liegen in `/tmp/claude-1000/w/`.

## Nicht geprüft

- Kein Gate, kein Vollbau, kein `lake build`, keine RIS-Abrufe (Vorgabe). Zitate ohne Text im Zwischenspeicher (4 292 laut `hinweise.py`, 188 Kennungen in meiner Stichprobe) bleiben ungeprüft; dort kann nur Form und Zeichenwahl beurteilt werden.
- Zitate über mehrere Zeilen (Anführung öffnet auf einer, schließt auf der nächsten) wurden von meinem Skript nicht gegen den Cache abgeglichen, nur auf Ausgewogenheit der Zeichen je Listenpunkt (Befund 2) und stichprobenartig von Hand (GKTG G 27/2014, FSG Entziehung, GlBG Guetter).
- Ob die 216 ‚…‘-Stücke einzeln wirklich eigene Wörter sind: nur Stichprobe (siehe oben), nicht alle 216 einzeln gelesen.
- Inhaltliche Richtigkeit der Modul-Aussagen selbst (Satznamen, Modell): nicht Gegenstand, nur auf Unverändertheit geprüft.
- Die Zahlen des Berichts (2 724 Stücke, 2 893 Zitate) nicht nachgezählt; mein Zähler: 1 220 neue einzeilige »…«-Stücke, plus mehrzeilige.
