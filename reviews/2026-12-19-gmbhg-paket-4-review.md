## Review GmbHG Paket 4

Danke! Gate: alles grün (die eine `hinweise`-Meldung kam aus einem ZPO-Modul auf main und ist mit 5dd27c2e behoben). Das unabhängige Review findet keinen Befund der Klasse 1, aber diese Punkte bitte noch:

1. **Klasse 2, § 82 Abs 1/2** – `Kapitalerhaltung82.lean:238` `anspruchAufGewinnanteil82`: Mit `besondereBestimmung = true` kommt immer `nichtGeregelt`. Abs 1 („nur Anspruch auf den … Bilanzgewinn“) begrenzt aber jeden Anspruch, auch bei anderem Verteilungsschlüssel: übersteigt `begehrt` den ganzen `verteilbar`, ist das `ausgeschlossen`; nur innerhalb bleibt es `nichtGeregelt`. Test in Zeile 428 anpassen.
2. **Klasse 3, § 73 Abs 1** – `Nachschuesse72.lean:225` `anwendbar73 .spaeter = .offen`: Der Wortlaut nimmt nur die *gleichzeitig* getroffene andere Bestimmung aus; wörtlich bleibt der Verweis bei späterer Bestimmung anwendbar (`besteht`). Bitte die Hauptlesart wörtlich (`besteht`) und die Gegenlesart (Vertragsänderung geht vor) als eigene Sicht oder Spannung mit Satz.
3. **Klasse 3, § 73** – `Nachschuesse72.lean:250` `verweisung73` wird von keinem rechnenden Baustein benutzt (die rechnen mit `anwendbar73`). Entweder die Bausteine über `verweisung73 b .p66` … rechnen lassen oder `verweisung73` streichen und den Umfang (§§ 70, 71 nicht erfasst) als Satz über die Bausteine festhalten.
4. **Klasse 3, § 80 Abs 1** – `Teilung79.lean:271` `personen80`: Zählsatz ohne Rechtsfolge; zählt Mitberechtigte an mehreren Anteilen doppelt. Bitte streichen oder als Rechtsfolge (gemeinsame Ausübung) modellieren.
5. **Klasse 4** – `Kaduzierung66.lean:102`: „nur zum Bilanzwert“, das „nur“ steht nicht in § 68 Abs 2 Satz 1. `Geschaeftsanteile75.lean:79`: NOR-Nummer hinter dem Wortlaut-Zitat fehlt.
6. **Bericht/Kopf**: „`verbot82` gestrichen“ – die Regel heißt `verbotNach82` und bleibt; bitte den Text richtigstellen.

Nach dem Fix-Commit hole ich den Stand, prüfe die Stellen, lasse das Gate laufen und merge.

<details><summary>Vollständiger Review-Bericht</summary>

# Review GmbHG Paket 4 (PR #1181, Head f21c9191), §§ 61 bis 83

## Befunde
1. **Klasse 2 (fehlende Stelle), § 82 Abs 1 und 2, `p82/abs1`, `p82/abs2`:** `Kapitalerhaltung82.lean:238` (`anspruchAufGewinnanteil82`) gibt mit `besondereBestimmung = true` immer ‚nicht geregelt‘, auch wenn der begehrte Betrag den gesamten verteilbaren Betrag übersteigt (Test `Kapitalerhaltung82.lean:428`). Abs 1 (‚nur Anspruch auf den … Bilanzgewinn‘) begrenzt jeden Anspruch durch den verteilbaren Betrag, unabhängig von einer besonderen Verteilung im Vertrag. Richtig wäre `ausgeschlossen`, wenn `verteilbar < begehrt`, auch mit besonderer Bestimmung; nur das Verhältnis (Abs 2) bleibt dann ungeregelt.
2. **Klasse 3 (Lesart statt Text), § 73 Abs 1, `p73/abs1`:** `Nachschuesse72.lean:225` (`anwendbar73`) gibt für eine später getroffene andere Bestimmung `offen` und begründet das mit ‚der Text sagt nicht‘ (Kopf `Nachschuesse72.lean:72`). Der Text nimmt nur eine ‚gleichzeitig mit der Festsetzung der Nachschußpflicht‘ getroffene Bestimmung aus; wörtlich bleibt der Verweis bei einer späteren Bestimmung anwendbar. Richtig wäre `besteht` im Wortlaut, die Gegenlesart als eigene Sicht oder die Begründung ‚Teleologie‘ benennen.
3. **Klasse 3 (schwacher Satz/Zählsatz), § 80 Abs 1 Satz 1, `p80/abs1/satz1`:** `Teilung79.lean:271` (`personen80`) summiert nur die Mitberechtigten je Anteil und hat keine Rechtsfolge; die Summe zählt Personen doppelt, wenn jemand an mehreren Anteilen mitberechtigt ist. Der Satz `mitberechtigte80_und_gruendung` (Teilung79 um Zeile 467) zeigt nur Rechenbeispiele. Das ist ein Zählsatz im Sinn der Hausregel. Richtig wäre: streichen und die Zuordnung `@key p80/abs1/satz1` bei `rechtsausuebung80` lassen, den Hinweis auf `GruendungAllaussagen` als Prosa im Kopf.
4. **Klasse 3 (unwirksamer Verweis-Baustein), § 73 Abs 1:** `Nachschuesse72.lean:250` (`verweisung73`) wird von keinem rechnenden Baustein benutzt (`androhung73`, `ausschluss73`, `verlust73`, `haftungDesVormanns73`, `verkauf73` rechnen mit `anwendbar73`); er kommt nur in `verweisung73_beispiele` vor. Der Verweis auf §§ 70/71 wird also nirgends gerechnet; die Aussage ‚§ 73 rechnet den Verweis‘ stimmt nur für §§ 66 bis 69. Richtig wäre: `Ziel73` als Parameter der Bausteine (oder `verweisung73` in ihnen verwenden) oder `verweisung73` als reinen Beleg kennzeichnen.
5. **Klasse 4 (Prosa), § 68 Abs 2 Satz 1, `Kaduzierung66.lean:102` (Kopf):** ‚Satz 1 erlaubt ihn binnen des Monats nur zum Bilanzwert‘; ‚nur‘ steht nicht im Text (Satz 1: ‚kann … zu einem Preise vorgenommen werden, der den Bilanzwert mindestens erreicht‘). Das Modell ist vorsichtig (`offen`), der Kopf überzeichnet.
6. **Klasse 4 (Prosa), § 76 Abs 2 Satz 2, `Geschaeftsanteile75.lean:79`:** In dieser Spannung fehlt hinter dem Wortlaut-Zitat die `NOR`-Nummer, die die anderen Spannungen haben (`(NOR…)`). Zu ergänzen.

## Werkzeuge
* **stellen --streng:** 68/68 Absätze, 94/94 Sätze, 0 Fehler, 0 Warnungen. `@nicht-modelliert`: `p61/abs3` (aufgehoben, kein Normtext, `Stammeinlagen61.lean:135`) und `p76/abs3/satz3` (RIS-Anmerkung ‚Abs. 4 aufgehoben‘, `Geschaeftsanteile75.lean:171`): beide tragen, keine Rechenregel nur zitiert.
* **hinweise:** 0 Fehler, 0 Hinweise, 158 Rechtssatz-Zitate geprüft.
* **mutiere:** MUTBERICHT keiner; eigener Lauf nicht möglich: Das Worktree ist nicht gebaut (`.lake/build` fehlt, `Revisionszulaessigkeit502.olean` nicht vorhanden), ein Vollbau war ausgeschlossen. Stattdessen die Endstände in den Modulköpfen gelesen: Stammeinlagen61 63/52/49/3 überlebt (gleichwertig, begründet), Kaduzierung66 185/135/132/3 (gleichwertig), Nachschuesse72 101/82/64/18 plus Nachlauf 21/17/16/1 (behandelt, neue Teilsätze), Geschaeftsanteile75 140/100/94/6 (gleichwertig oder begründet), Teilung79 90/73/67/6 plus Nachlauf 29/27/27/0, Kapitalerhaltung82 107/87/78/9 plus Nachlauf 19/17/14/3. Plausibel; keine unbehandelte Zeile gefunden. Auffällig ist nur, dass in `uebertragung76` zwei Überlebende (Sicht und Wertung der tatsächlichen Ausführung im Zweig Übertragung unter Lebenden) als gleichwertig gelten: Die dort übergebenen Konstanten (`.wortlaut`, `.nein`, `Geschaeftsanteile75.lean:296`) sind tote Argumente, begründet im Kopf.

## Satz für Satz
* § 61 (`faehigkeit61`, `haftetGlaeubigern61`): in Ordnung; Durchgriff und Muttergesellschaft tragen als Sicht der Rechtsprechung.
* § 63 (Abs 1 bis 6): in Ordnung (`offenerBetrag63`, `faelligerBetrag63`, `einforderungImVerhaeltnis63`, `erlassOderStundung63`, `aufrechnungGenuegt63`, `zurueckbehaltung63`, `befreit63`, `vorbehaltWirkt63`); Verweis auf § 54 nur als Satz, kein Widerspruch.
* § 64, § 65: in Ordnung (Fristen mit offenem Rahmen, `KalenderTag`).
* § 66: in Ordnung; Nachfrist mindestens ein Monat (`mindestnachfrist66`, `nachfristGenuegt66`, Klemmregel), Ausschluss `ausschluss66` rechnet mit Mindestfrist bei zu kurzer Nachfrist, Ende ≥ statt >: `≤` richtig geprüft; Gleichstand am Ende der Nachfrist: Erklärung am Endtag ist `nein` (nicht fruchtlos), richtig.
* § 67: in Ordnung; Fünfjahreszeitraum (`imZeitraum67`) und späterer-vor-früherem (`haftetVor69`) stimmen mit dem Text; unmittelbarer Vormann ohne Vorbehalt (RS0060046).
* § 68: in Ordnung (Verkauf, Monat, Versteigerung nur danach, acht Tage, Erlösverteilung; `erloes68_summe` ist echter Allsatz) bis auf Befund 5.
* § 69, § 70, § 71: in Ordnung; § 70 Abs 2 und 3 rechnen über `imVerhaeltnis52`; `verlust66` und `ausfallhaftung70` richtig.
* § 72: in Ordnung (Beschränkung, Verhältnis, Sicht der Rechtsprechung RS0131800 als zusätzliche notwendige Bedingung).
* § 73: Befunde 2 und 4. Preisgabe: der Text kennt keine, im Kopf so vermerkt, richtig. Abs 2 (Grenze bei Anmeldung des Austritts) als notwendige Bedingung und `min` im Betrag: in Ordnung.
* § 74: in Ordnung (Abs 1 bis 6; ‚kann nur‘ als notwendige Bedingungen, `<` gegen `≤` getestet, Abs 4 rechnet über §§ 25 und 83).
* § 75, § 76, § 77, § 78: in Ordnung. § 76 Abs 2 Satz 1 und 2 als notwendige Bedingung, Abs 3 Satz 2 ‚nicht geregelt‘; § 77 Satz 1 ohne Umkehrschluss; § 77 Satz 3 mit offenem Rahmen und rekommandiert als Tatbestand; § 78 Abs 3 zwischen `keine` und `art5`.
* § 79 (Abs 1 bis 4): in Ordnung (`teilungZulaessig79`, `zustimmungFormgerecht79`, `teileGenuegen79` mit § 6 Abs 1 und § 10 Abs 1).
* § 80: Befund 3. § 81: in Ordnung; die Verweise auf § 65 AktG rechnen: Z 3 ohne Bedingungen des Abs 2, Z 2 nur mit Satz 3 (voll eingezahlt), Z 5 mit Satz 2 und Satz 3, genau wie im AktG-Text; Rücklage nach § 229 Abs 1a UGB über `UGB.EigenkapitalGuV`.
* § 82: Befund 1; `verbotNach82` (beide Sichten) ist die Rechenregel des Verbots (Rückzahlung der Stammeinlage immer verboten, Gewinnverwendung nie, andere Leistung: Wortlaut `offen`, Rechtsprechung Kleene-‚und‘ aus keiner Gegenleistung und keinem Fremdvergleich); `verbot82_abweichung_offen` ist ein echter Allsatz und stimmt (nachgerechnet). Das Verbot ist damit weiter als Rechenregel modelliert und trägt; der Bericht und der Kopf sagen ‚`verbot82` gestrichen‘, die Rechenregel heißt aber `verbotNach82` und bleibt (Prosa, kein Befund). Die Verknüpfung von `verbotNach82` mit `rueckersatz83` (`gegenGesetz`) ist nur Eingabe, im Kopf so vermerkt (`Kapitalerhaltung82.lean:119`).
* § 83: in Ordnung. `rueckersatz83` (Satz 2 ‚in keinem Falle‘ schlägt offene Wertungen), `ausfallhaftung83`, `beitrag83` (= `beitrag70`, dokumentiert), `erlass83`, `verjaehrung83` (Beginn als Eingabe, bewiesene Kenntnis ‚nicht geregelt‘).
* Abgleich mit `Gesellschafter.ausschuettbar`, `anteil`, `wirkung` und Paketen 1 bis 3: keine Doppelung ohne Satz, die Abweichungen (Abs 5 ohne Voraussetzungen, Summe 0, mündliche Verpfändung) sind je durch einen Satz belegt (`verteilbar82_abweichung`, `anteil82_wie_gesellschafter`, `form76_abweichung_gesellschafter`); `verteilbar82_wie_ausschuettbar` hat Hypothese `a ≤ b.toNat` und ist echt. Kein Widerspruch zu `Haftung25`, `Anmeldung9`, `Kapitalherabsetzung54`, `Kapitalerhoehung52`.
* `stand/AktG-10002070.json`: § 65 AktG, Eintrag gleich aufgebaut wie die Nachbarn (kurz, gesetzesnummer, art, nummer, dokumentnummer, hash, hash_art `norm-text-v1`, hash_stand, dateien); Format in Ordnung. Zitierte Z 2, 3, 5, Abs 2 Satz 2 und 3 stimmen mit dem Text im Zwischenspeicher (`saetze.py AktG 65`).
* Schlusssatz ‚Keine Rechtsauskunft. Siehe README.‘ in allen sechs Modulen vorhanden. `rfl` kommt nur als Taktik in Beweisen von Allsätzen vor (`Stammeinlagen61.lean:333`, `Nachschuesse72.lean:433, 434, 459, 465`), kein Satz über wirkungslose Parameter. Namen: `einfuehrung72_nie_offen` ist ein echter Allsatz.
* Spannungen (Stichprobe: § 61 Durchgriff, § 63 Aufrechnung, § 66/70 Ausfallhaftung, § 76 Heilung und Treugeber, § 77 Teil, § 78 Legitimation, § 79 beide, § 81 Wirkungslosigkeit): Wortlaut und Rechtssatz stehen gegenüber, das Modell zeigt je einen unterscheidenden Satz. Keine Parameternamen in Code-Schrift in den Spannungstexten gefunden (nur Funktions-, Satz- und `Regel.`-Namen).

## Eigene Mutanten
* Keine: Die Module lassen sich im Worktree ohne Vollbau nicht übersetzen (fehlende `.olean`); Lauf von `mutiere.py` brach mit „Original übersetzt nicht“ ab.

## Gegenprobe Offenes Recht
nicht gemacht.

## Nicht geprüft
* Der Lean-Code der Sätze der Module wurde nicht gebaut oder neu bewiesen (kein Build verfügbar); Inhalt der Beweise nur gelesen, nicht ausgeführt.
* Nicht Zeile für Zeile gelesen: Beispielsätze und Grenzsätze der Teile `Stammeinlagen61` (nach Zeile 330), `Nachschuesse72` (nach Zeile 400), `Geschaeftsanteile75` (nach Zeile 580) und `Teilung79` (nach Zeile 330, `verfuegungWirksam81`, `Lesart81`).
* Rechtssatz-Einordnungen im Kopf (Zitate hat die Automatik geprüft), `UGB.EigenkapitalGuV.EigeneAnteile`-Rechnung in `ruecklageBildbar81` nur auf Plausibilität gelesen.
* `Anmeldung9.bareinzahlungGenuegt10` und `Gesellschaftsvertrag4.mindestStammeinlage6` (bestehende Module): nicht gegen § 10 Abs 1 und § 6 Abs 1 neu geprüft.

</details>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

