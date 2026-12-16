import AustrianLawLean.BPGG.Anpassung
import AustrianLawLean.BPGG.AusgleichBPGG
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen für das Ausland, 1996, 1999 und 1995 (§§ 46 bis 48 und Art. 2 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 46 (`NOR40033662`), § 47 (`NOR40168014`), § 47a (`NOR40019300`), § 48 (`NOR12114993`), Art. 2 (`NOR12161597`).

Das Modul erfasst die Übergangsbestimmungen für Personen mit Aufenthalt im Ausland (§ 46), die Änderungen von 1996 (§ 47 Abs 1 bis 3: Stufe 1, Verfahren, Ruhen und Anspruchsübergang), den Vorschuss zum Jahreswechsel 1996/97 (Abs 4), die Zuständigkeit bei den Änderungen 2008 (Abs 5), die Umrechnung auf Euro (§ 47a), die Änderungen von 1999 (§ 48: Stufe 3 wird Stufe 4, Verschlechterungsverbot) und die Übergangsbestimmung aus BGBl. Nr. 131/1995 für Pflegegeld der Stufen 3 bis 7 (Art. 2). Die Bausteine (`Anordnung`, `verfahrensstand`, `bisherigeBestimmungen`) kommen aus `AustrianLawLean.BPGG.Uebergang1993BPGG`, die Anpassungsrechnung aus `AustrianLawLean.BPGG.AusgleichBPGG` und `AustrianLawLean.BPGG.Anpassung`. Hier entstehen drei Bausteine, die die späteren Übergangsbestimmungen (§ 48b, § 48c, § 48d, § 48f) wiederverwenden: das Verschlechterungsverbot (`minderung`), der Vorschuss zum Jahreswechsel (`vorschuss`, `leistungImErloeschensmonat`) und das laufende Verfahren (`laufendesVerfahren`).

Stichtage: 1. Mai 1996 (Novelle BGBl. Nr. 201/1996), 1. Jänner 1999, 1. Jänner 2009 und 1. Juli 1995, jeweils mit dem Tag davor, dem Tag selbst und dem Tag danach in den Sätzen. Kein Verweis auf § 24: Die Verfahrensfristen der §§ 46 bis 48 hängen nicht an der Verfahrensordnung der Träger, sondern an den genannten Stichtagen.

Zitate:
* **§ 46 BPGG:**
  * § 46 Abs 1 Satz 1: „Personen, denen zum 30. Juni 1993 eine bisherige pflegebezogene Leistung rechtskräftig zuerkannt ist und die am 1. Juli 1993 ihren gewöhnlichen Aufenthalt im Ausland haben, sind diese Leistungen für die Dauer dieses Aufenthaltes im bisherigen Ausmaß weiterhin zu erbringen; diese Leistungen gelten als rechtskräftig zuerkannt.“
  * § 46 Abs 1 Satz 2: „Die Beträge sind mit Wirkung vom 1. Jänner 2002 und in weiterer Folge mit Wirkung vom 1. Jänner jeden Jahres mit dem Anpassungsfaktor des § 108f ASVG zu vervielfachen und gemäß § 18 Abs. 4 auf Beträge von vollen 10 Cent zu runden.“
  * § 46 Abs 1 Satz 3: „Der Vervielfachung sind die für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
  * § 46 Abs 1 Satz 4: „Im übrigen gelten die jeweiligen Bestimmungen der im § 3 genannten Normen in der bis zum 30. Juni 1993 geltenden Fassung.“
  * § 46 Abs 2 Satz 1: „Allen am 1. Juli 1993 noch nicht rechtskräftig abgeschlossenen Verfahren auf bisherige pflegebezogene Leistungen jener Personen, die am 1. Juli 1993 ihren gewöhnlichen Aufenthalt im Ausland haben, sind für die Zeit bis zum 30. Juni 1993 die bis zu diesem Zeitpunkt jeweils geltenden Bestimmungen der im § 3 genannten Normen zugrunde zu legen.“
  * § 46 Abs 2 Satz 2: „Wird festgestellt, daß zum 30. Juni 1993 eine bisherige pflegebezogene Leistung gebührt, gilt Abs. 1 sinngemäß.“
  * § 46 Abs 3: „Für einen Zeitraum, in dem Ansprüche auf eine Leistung gemäß Abs. 1 und ein Pflegegeld nach diesem Bundesgesetz bestehen, gebührt nur die höhere Leistung.“
* **§ 47 BPGG:**
  * § 47 Abs 1 Satz 1: „§ 5 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 ist nicht anzuwenden, wenn die Antragstellung oder die Einleitung des amtswegigen Verfahrens vor dem 1. Mai 1996 erfolgt ist und das Verfahren noch nicht rechtskräftig abgeschlossen ist.“
  * § 47 Abs 1 Satz 2: „Dies gilt auch für gerichtliche Verfahren.“
  * § 47 Abs 1 Satz 3: „Personen, denen vor dem 1. Mai 1996 ein Pflegegeld in Höhe der Stufe 1 bereits rechtskräftig zuerkannt wurde, ist dieses weiterhin im Betrag von monatlich 207,20 Euro … zu erbringen.“
  * § 47 Abs 2 Satz 1: „§ 9 Abs. 1 erster Satz und Abs. 3 Z 2 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 sind nicht anzuwenden, wenn die Antragstellung oder die Einleitung des amtswegigen Verfahrens vor dem 1. Mai 1996 erfolgt ist und das Verfahren noch nicht rechtskräftig abgeschlossen ist.“
  * § 47 Abs 2 Satz 2: „Dies gilt auch für gerichtliche Verfahren.“
  * § 47 Abs 3: „§ 12 Abs. 6 und § 13 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 sind nicht anzuwenden, wenn die Rentenumwandlung, die Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher oder der Anspruchsübergang bereits vor dem 1. Mai 1996 erfolgt sind.“
  * § 47 Abs 4 Satz 1: „Ist in den in Vollziehung der im § 3 genannten Normen eine Vorschußzahlung zur Pension (Rente) gesetzlich angeordnet, so ist Personen, die im Dezember 1996 ein Pflegegeld beziehen und bei denen der Leistungsanspruch am 31. Dezember 1996 aufrecht ist, auch ein Vorschuß an Pflegegeld zu leisten.“
  * § 47 Abs 4 Satz 2: „Dieser Vorschuß gebührt anstelle des verhältnismäßigen Teiles des Pflegegeldes gemäß § 9 Abs. 1 letzter Satz in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 für den Kalendermonat, in dem der Anspruch auf Pflegegeld erlischt.“
  * § 47 Abs 4 Satz 3: „Die Vorschußzahlung ist in der Höhe des für Dezember 1996 ausgezahlten Pflegegeldes spätestens am 1. Jänner 1997 flüssig zu machen.“
  * § 47 Abs 4 Satz 4: „Alle auf das Pflegegeld anzuwendenden Bestimmungen gelten auch für die Vorschußzahlung.“
  * § 47 Abs 5 Satz 1: „§ 22 Abs. 1 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2008 ist nicht anzuwenden, wenn die Antragstellung oder die Einleitung des amtswegigen Verfahrens vor dem 1. Jänner 2009 erfolgt ist und das Verfahren noch nicht rechtskräftig abgeschlossen ist.“
  * § 47 Abs 5 Satz 2: „Das Verfahren ist von jenem Entscheidungsträger zu Ende zu führen, der bis zum 31. Dezember 2008 zuständig war.“
  * § 47 Abs 5 Satz 3: „(________________ Anm.: 1: gemäß BGBl. II Nr. 348/2019 für 2020: 210,90 € gemäß BGBl. II Nr. 576/2020 für 2021: 214,10 € gemäß BGBl. II Nr. 590/2021 für 2022: 218,00 € gemäß BGBl. II Nr. 459/2022 für 2023: 230,60 € gemäß BGBl. II Nr. 407/2023 für 2024: 253,00 € gemäß BGBl. II Nr. 417/2024 für 2025: 264,60 € gemäß BGBl. II Nr. 263/2025 für 2026: 271,70 €)“
* **§ 47a BPGG:**
  * § 47a: „Bezüglich der Umrechnung auf Euro-Beträge für vor dem 1. Jänner 2002 gebührende Geldleistungen gelten die beim jeweiligen Entscheidungsträger in Vollziehung der im § 3 genannten Normen anzuwendenden Bestimmungen.“
* **§ 48 BPGG:**
  * § 48 Abs 1 Satz 1: „Allen am 1. Jänner 1999 noch nicht bescheidmäßig abgeschlossenen Verfahren sind für die Zeit bis zum 31. Dezember 1998 die bis zu diesem Zeitpunkt für die Beurteilung des Anspruches geltenden Bestimmungen des § 4 und der Einstufungsverordnung zum Bundespflegegeldgesetz, BGBl. Nr. 314/1993, zugrunde zu legen.“
  * § 48 Abs 1 Satz 2: „Dies gilt sinngemäß auch für gerichtliche Verfahren.“
  * § 48 Abs 2: „Personen, denen zum 31. Dezember 1998 ein Pflegegeld in Höhe der Stufe 3 rechtskräftig zuerkannt ist, ist von Amts wegen mit Wirkung vom 1. Jänner 1999 ein Pflegegeld in Höhe der Stufe 4 zu gewähren, sofern die dafür erforderlichen Anspruchsvoraussetzungen gemäß § 4 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 111/1998 erfüllt sind.“
  * § 48 Abs 3: „Die Entscheidung in Verfahren nach Abs. 2 hat ohne neuerliche ärztliche Untersuchung zu erfolgen, wenn durch die aktenkundigen Tatsachen und die in früheren Verfahren eingeholten Gutachten der Sachverhalt ausreichend geklärt ist.“
  * § 48 Abs 4 Satz 1: „Eine Minderung eines rechtskräftig zuerkannten Pflegegeldes wegen der gesetzlichen Änderung der Anspruchsvoraussetzungen gemäß § 4 Abs. 2 oder wegen des Außerkrafttretens der §§ 7 und 8 der Einstufungsverordnung ist nur dann zulässig, wenn auch eine wesentliche Veränderung im Ausmaß des Pflegebedarfes eingetreten ist.“
  * § 48 Abs 4 Satz 2: „Dies gilt sinngemäß auch für Fälle, in denen die Antragstellung oder die Einleitung des amtswegigen Verfahrens vor dem 1. Jänner 1999 erfolgt ist und das Verfahren noch nicht rechtskräftig abgeschlossen ist.“
  * § 48 Abs 4 Satz 3: „Diese Bestimmungen sind auch im gerichtlichen Verfahren anzuwenden.“
  * § 48 Abs 5 Satz 1: „In den Fällen des § 9 Abs. 1 zweiter Satz ist eine niedrigere Einstufung gegenüber der Einstufung nach dem jeweiligen Landespflegegeldgesetz wegen der gesetzlichen Änderung der Anspruchsvoraussetzungen gemäß § 4 Abs. 2 oder wegen des Außerkrafttretens der §§ 7 und 8 der Einstufungsverordnung nur dann zulässig, wenn auch eine wesentliche Veränderung im Ausmaß des Pflegebedarfes eingetreten ist.“
  * § 48 Abs 5 Satz 2: „Dies gilt sinngemäß auch für Fälle, in denen die Antragstellung oder die Einleitung des amtswegigen Verfahrens vor dem 1. Jänner 1999 erfolgt ist und das Verfahren noch nicht rechtskräftig abgeschlossen ist.“
  * § 48 Abs 5 Satz 3: „Diese Bestimmungen sind auch im gerichtlichen Verfahren anzuwenden.“
* **Art. 2 BPGG (BGBl. Nr. 131/1995):**
  * Art 2 Abs 1 Satz 1: „Allen Verfahren in bezug auf Pflegegeld in Höhe der Stufen 3 bis 7 sind für die Zeit bis zum 30. Juni 1995 die bis zu diesem Zeitpunkt geltenden Bestimmungen des Bundespflegegeldgesetzes, BGBl. Nr. 110/1993, zugrunde zu legen.“
  * Art 2 Abs 1 Satz 2: „Der Rechtsweg ist in bezug auf Pflegegeld in Höhe der Stufen 3 bis 7 für die Zeit vor dem 1. Juli 1995 ausgeschlossen.“
  * Art 2 Abs 2: „Wurde in der Zeit vom 1. Juli 1994 bis 30. Juni 1995 mittels Mitteilung ein Pflegegeld in Höhe der Stufen 3 bis 6 gewährt, ist § 25 Abs. 2 des Bundespflegegeldgesetzes nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 46 (1 Treffer), § 47 (3 Treffer), § 47a (0 Treffer), § 48 (1 Treffer). Art. 2: nicht abgefragt (das RIS führt Rechtsprechung dazu nicht unter ‚BPGG Art. 2‘; eine solche Abfrage ergäbe 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 46, OGH **RS0112556** (`ECLI:AT:OGH0002:1999:RS0112556`, 10ObS240/99p; 1999-10-05): »§ 46 ASGG sichert im Ausland wohnenden Personen, die im Zeitpunkt des Inkrafttretens des Bundespflegegeldgesetz eine pflegebezogene Leistung bezogen, den weiteren Bezug dieser Leistung in der jeweils mit dem Anpassungsfaktor aufgewerteten Höhe. Im übrigen gelten die jeweiligen Bestimmungen der in § 3 BPGG genannten Normen in der zum 30. 6. 1993 geltenden Fassung.«
  * Einordnung: Der Rechtssatz nennt ‚§ 46 ASGG‘, meint nach Inhalt (Bezieher im Ausland, Anpassungsfaktor, Bestimmungen des § 3 in der Fassung vom 30. 6. 1993) offensichtlich § 46 BPGG; die Bezeichnung ist ein Schreibfehler im Rechtssatz, kein Fehler im Gesetz. Bestätigt § 46 Abs 1 Satz 2 bis 4 (`auslandBetrag`, `uebrigesRecht`).
* § 47, OGH **RS0131385** (`ECLI:AT:OGH0002:2017:RS0131385`, 10ObS36/17t; 2017-04-25): »Der Anwendungsbereich des § 47 Abs 1 Satz 3 BPGG erfasst ausschließlich diejenigen Pflegegeldbezieher, die schon vor dem 1. 5. 1996 Anspruch auf Pflegegeld der Stufe 1 hatten, solange der Anspruch auf diese Pflegegeldstufe bestand und weiterbesteht, nicht aber den Fall einer späteren, sei es auch neuerlichen, Zuerkennung von Pflegegeld der Stufe 1 nach zwischenzeitigem Bezug eines Pflegegelds anderer Stufe.«
  * Einordnung: Einschränkung des Anwendungsbereichs des Satzes 3: nur wer schon vor dem 1. Mai 1996 Anspruch auf Stufe 1 hatte, solange er besteht, nicht aber bei späterer, auch neuerlicher Zuerkennung nach zwischenzeitlichem Bezug einer anderen Stufe. Als Rechtsprechungssatz modelliert (`altbetragStufe1`, `Stufe1Verlauf`).
* § 47, OGH **RS0112659** (`ECLI:AT:OGH0002:1999:RS0112659`, 10ObS114/99h; 10ObS260/99d; 10ObS229/99w; 10ObS18/00w; 10ObS44/00v; 10ObS2/09f; 2009-05-12): »Auf Grund der in dieser Bestimmung vorgesehenen (einmaligen) Vorschußzahlung in der Höhe des für Dezember 1996 ausgezahlten Pflegegeldes ist der Anspruch des Pflegebedürftigen beziehungsweise Eintrittsberechtigten auf den aliquoten Teil der Leistung im Sterbemonat pauschaliert abgegolten. Im Sterbemonat gebührt keine weitere Leistung mehr.«
  * Einordnung: Der Vorschuss pauschaliert den aliquoten Anspruch im Sterbemonat ab; im Sterbemonat gebührt keine weitere Leistung. Modelliert (`leistungImErloeschensmonat`, Satz `erloeschensmonat`).
* § 47, OGH **RS0112660** (`ECLI:AT:OGH0002:1999:RS0112660`, 10ObS114/99h; 10ObS260/99d; 10ObS229/99w; 10ObS18/00w; 10ObS44/00v; 2000-03-21): »Gegen die Anwendung der Übergangsbestimmung des § 47 Abs 4 BPGG bestehen keine Bedenken aus dem Grunde der Verfassungswidrigkeit.«
  * Einordnung: Keine verfassungsrechtlichen Bedenken gegen § 47 Abs 4. Verfassungsrechtliche Würdigung, nicht modelliert.
* § 48, OGH **RS0111535** (`ECLI:AT:OGH0002:1999:RS0111535`, 10ObS372/97x; 10ObS389/98y; 10ObS405/98a; 10ObS370/98d; 10ObS165/99h; 10ObS367/99i; 10ObS356/99x; 10ObS304/99z; 2000-05-23): »Ab 1. Jänner 1999 sind - auch in gerichtlichen Verfahren - die Bestimmungen des Bundespflegegeldgesetzes in der Fassung BGBl I 1998/111 anzuwenden.«
  * Einordnung: Ab 1. Jänner 1999 sind, auch in gerichtlichen Verfahren, die Bestimmungen in der Fassung BGBl. I 1998/111 anzuwenden. Modelliert als Aussage der Rechtsprechung über Zeitpunkte ab dem 1. Jänner 1999 (`neueFassungAb1999`), getrennt vom Wortlaut des Abs 1.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. RS0131385 schränkt den Wortlaut des § 47 Abs 1 Satz 3 ein (‚Personen, denen vor dem 1. Mai 1996 ein Pflegegeld in Höhe der Stufe 1 bereits rechtskräftig zuerkannt wurde‘ erfasst nach dem Rechtssatz nicht die spätere neuerliche Zuerkennung nach zwischenzeitlichem Bezug einer anderen Stufe); das Modell folgt dem Rechtssatz, der den Wortlaut auslegt und ihm nicht widerspricht (`altbetrag_beispiele`). Wortlautfragen zu den Stichtagen stehen unter den Annahmen.

## Befunde

* **Vorschuss nur bei angeordneter Vorschusszahlung zur Pension (`vorschuss47_beispiele`):** § 47 Abs 4 Satz 1 macht den Vorschuss für Dezember 1996 von einer gesetzlich angeordneten Vorschusszahlung zur Pension abhängig (`vorschussParagraph47`); bei § 48b Abs 5, § 48c Abs 9 und § 48d Abs 1 fehlt diese Bedingung.
* **Altbetrag der Stufe 1 je Jahr (`altbetrag_im_jahr`):** `altbetragImJahr` verbindet die Anordnung (Zuerkennung vor dem 1. Mai 1996, durchgehender Anspruch) mit den festgestellten Beträgen 2020 bis 2026; für 2027 ist noch nichts festgestellt.
* **Weitergewährung im Ausland endet mit dem Aufenthalt (`weitergewaehrung_beispiele`):** § 46 Abs 1 nennt die Weitergewährung ‚für die Dauer dieses Aufenthaltes‘; das Modell unterscheidet ‚gebührt‘, ‚endet mit dem Aufenthalt‘ und ‚nicht erfasst‘ und gibt nie ein stilles ‚kein Anspruch‘ aus.
* **Anpassung im Ausland nur vom Vorjahresbetrag aus (`ausland_betrag_beispiele`):** Vor 2002 wird nicht angepasst, danach Jahr für Jahr gerundet; das Modell kennt Faktoren erst ab 2020 (`none`, wenn einer fehlt).
* **Die festgestellten Beträge der Stufe 1 folgen der Rechnung (`altbetrag_folgt_regel`):** Von 207,20 Euro aus ergeben die Anpassungsfaktoren 2020 bis 2026, Jahr für Jahr gerundet, genau die sieben Beträge der Anmerkung 1 (210,90 bis 271,70 Euro).
* **Vorschuss ersetzt den Teilbetrag, unabhängig von dessen Höhe (`erloeschensmonat`):** Im Monat des Erlöschens gebührt der Vorschuss, auch wenn der Teilbetrag höher oder niedriger wäre (RS0112659).
* **Randtage (`fassung1996_grenzen`, `abs5_grenzen`, `recht1998_grenzen`, `art2_abs1_grenzen`, `art2_abs2_grenzen`):** Jeder Stichtag ist mit dem Tag davor, dem Tag selbst und dem Tag danach geprüft; fällt der Abschluss eines Verfahrens auf den Stichtag, ist das Ergebnis offen.
* **Das Verschlechterungsverbot ist nur eine notwendige Bedingung (`minderung_rechtskraeftig`):** Ohne wesentliche Veränderung ist die Minderung unzulässig; mit ihr steht die Norm der Minderung nicht entgegen, ob sie zulässig ist, entscheidet § 9 Abs 2 (Ausgang `bedingungErfuellt`, nicht ‚zulässig‘).

## Annahmen

**Annahmen:**

* **Abschluss am Stichtag:** ‚Noch nicht rechtskräftig (bescheidmäßig) abgeschlossen‘ am Stichtag lässt den Tag der Rechtskraft (des Bescheids) selbst offen; das Modell liefert dort `offen`, kein Ja oder Nein.
* **Bescheidmäßig oder rechtskräftig:** § 48 Abs 1 stellt auf den Bescheid, die anderen Stellen auf die Rechtskraft ab; das Modell nimmt jeweils den entsprechenden Tag als Eingabe.
* **Frist des Vorschusses (§ 47 Abs 4 Satz 3):** ‚Spätestens am 1. Jänner 1997 flüssig zu machen‘ rechnet das Modell als Tag der Zahlung bis einschließlich 1. Jänner (`rechtzeitigFluessig`). Was bei Verspätung folgt, sagt die Norm nicht. Verfahrensfristen nach AVG stellen sich nicht, weil keine Rechtsmittel- oder Entscheidungsfrist berechnet wird.
* **Satz 3 und Anmerkung (§ 47 Abs 1):** Der Wortlaut nennt 207,20 Euro, die Anmerkung die Beträge ab 2020; das Modell hält beide fest und beweist, dass die Anmerkung der Anpassungsregel folgt. Den Betrag 207,20 Euro für die Zeit vor 2020 übernimmt es nur als Wortlautzahl (`altbetragWortlaut`).
* **Stufe in Art 2:** ‚Pflegegeld in Höhe der Stufen 3 bis 7‘ nimmt das Modell als die Stufe des Pflegegeldes, um das das Verfahren geht.
* **Tatsachen:** Tag der Zuerkennung, der Einleitung, des Abschlusses, Aufenthalt und Beträge bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p47a/t1: Verweis: Für die Umrechnung auf Euro-Beträge für vor dem 1. Jänner 2002 gebührende Geldleistungen gelten die beim jeweiligen Entscheidungsträger anzuwendenden Bestimmungen (§ 3); keine eigene Rechenregel, die Umrechnung steht in anderen Gesetzen.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 169 Mutanten, 133 gültig, 133 getötet, 0 überlebt, 36 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `altbetrag_ohne_andere_jahre` (prüft nur `none` außerhalb von 2020 bis 2026; die Werte prüft `altbetrag_folgt_regel`), `erloeschensmonat` (Beweis durch `simp` über alle Eingaben), `abs3_wie_paragraph40` (`rfl`), `abs3_beispiele` (die Definition `ohneNeueUntersuchung48` hat keinen gültigen Mutanten), `befristet_wie_unbefristet` (Beweis über alle Eingaben; ein Mutant, der den Fall `rechtskraeftigBefristet` abweichend behandelt, ist ein unvollständiges Muster und damit ungültig).
* Definitionen ohne gültigen Mutanten: `leistungImErloeschensmonat`, `fassung1996Ausgeschlossen`, `altbetragImJahr`, `alterTraegerFuehrtZuEnde`, `bisherigesRecht1998`, `ohneNeueUntersuchung48` (Umwege über Wertungen und Bausteine, jeder Mutant ist ein Typfehler; `altbetragImJahr` wird über `altbetrag_im_jahr` und die Bausteine geprüft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46, 47, 47a, 48 BPGG, Art. 2 BGBl. Nr. 131/1995 | `weitergewaehrung_beispiele`, `ausland_betrag_beispiele`, `ausland_verfahren_beispiele`, `hoehere_leistung`, `fassung1996_grenzen`, `altbetrag_beispiele`

namespace AustrianLawLean.BPGG.UebergangBis1999BPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.BPGG.Anpassung (faktor)
open AustrianLawLean.BPGG.AusgleichBPGG (fortschreibenMit)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung Beginn Verfahrensstand verfahrensstand bisherigeBestimmungen beginnNeuesRecht ausWertung
  ohneNeueUntersuchung)

/-! ## Bausteine für laufende Verfahren, Minderung und Vorschuss -/

/-- **Laufendes Verfahren am Stichtag:** ‚Wenn die Antragstellung oder die Einleitung des amtswegigen Verfahrens vor dem Stichtag erfolgt ist und das Verfahren noch nicht
rechtskräftig abgeschlossen ist.‘ Angeordnet, wenn die Einleitung vor dem Stichtag liegt und das Verfahren am Stichtag nicht abgeschlossen war; fällt der Abschluss auf den
Stichtag selbst, ist es offen (Lesart wie in `Uebergang1993BPGG.verfahrensstand`). Gilt für § 47 Abs 1, 2 und 5 und die entsprechenden Wendungen in § 48 Abs 4 und 5.
@key p47/abs1/satz1
@key p47/abs2/satz1
@key p47/abs5/satz1 -/
def laufendesVerfahren (stichtag einleitung : Datum) (abschluss : Option Datum) : Anordnung :=
  if Datum.lt einleitung stichtag then
    match verfahrensstand stichtag abschluss with
    | .nichtAbgeschlossen => .angeordnet
    | .abgeschlossenVorStichtag => .nichtAngeordnet
    | .amStichtagOffen => .offen
  else .nichtAngeordnet

/-- Ob eine Minderung zulässig ist, wenn sie auf einer gesetzlichen Änderung der Anspruchsvoraussetzungen beruht. `unzulaessig`: ohne wesentliche Veränderung im Ausmaß des
Pflegebedarfs ausgeschlossen; `bedingungErfuellt`: die notwendige Bedingung ist erfüllt, ob die Minderung zulässig ist, entscheiden dann die allgemeinen Regeln (§ 9 Abs 2);
`nichtErfasst`: die Norm gilt nicht (kein Grund in der Rechtsänderung, Verfahren nicht erfasst); `offen`: hängt von einer offenen Wertung ab. -/
inductive Zulaessigkeit where
  /-- Die Minderung ist nach dieser Norm unzulässig. -/
  | unzulaessig
  /-- Die Norm steht nicht entgegen; weitere Voraussetzungen der allgemeinen Regeln bleiben. -/
  | bedingungErfuellt
  /-- Die Norm ist nicht einschlägig. -/
  | nichtErfasst
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Bestand, auf den sich ein Verschlechterungsverbot bezieht: ein rechtskräftig zuerkanntes Pflegegeld oder ein laufendes Verfahren. -/
inductive Bestand where
  /-- Ein rechtskräftig zuerkanntes, unbefristetes Pflegegeld. -/
  | rechtskraeftigZuerkannt
  /-- Ein rechtskräftig zuerkanntes, befristetes Pflegegeld (§ 9 Abs 2); für das Verschlechterungsverbot gleich behandelt (§ 48b Abs 2 Satz 2, § 48f Abs 2 Satz 3, RS0129038). -/
  | rechtskraeftigBefristet
  /-- Ein Verfahren, das am Stichtag eingeleitet war (Einleitungstag und Tag des Abschlusses, falls abgeschlossen). -/
  | verfahren (einleitung : Datum) (abschluss : Option Datum)
  deriving DecidableEq, Repr

/-- **Verschlechterungsverbot** (‚Eine Minderung ... wegen der gesetzlichen Änderung der Anspruchsvoraussetzungen ... ist nur dann zulässig, wenn auch eine wesentliche Veränderung
im Ausmaß des Pflegebedarfes eingetreten ist‘): § 48 Abs 4 Satz 1 (rechtskräftiges Pflegegeld) und Satz 2 (laufende Verfahren zum Stichtag), ebenso § 48b Abs 2, § 48f Abs 2.
Die wesentliche Veränderung ist eine Wertung. Eine Minderung aus einem anderen Grund erfasst die Norm nicht.
@key p48/abs4/satz1
@key p48/abs4/satz2 -/
def minderung (stichtag : Datum) (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  if wegenRechtsaenderung = false then .nichtErfasst
  else
    let erfasst : Anordnung :=
      match b with
      | .rechtskraeftigZuerkannt | .rechtskraeftigBefristet => .angeordnet
      | .verfahren e a => laufendesVerfahren stichtag e a
    match erfasst with
    | .nichtAngeordnet => .nichtErfasst
    | .offen => .offen
    | .angeordnet =>
      match wesentlicheVeraenderung with
      | .nein => .unzulaessig
      | .ja => .bedingungErfuellt
      | .offen => .offen

/-- Die Vorschusszahlung an Beziehende am Jahresende (§ 47 Abs 4, § 48b Abs 5, § 48c Abs 8 und 9, § 48d Abs 1). Beträge in Cent. -/
structure Vorschusslage where
  /-- Die Person bezieht im Dezember Pflegegeld. -/
  bezogenImDezember : Bool
  /-- Der Leistungsanspruch ist am 31. Dezember aufrecht. -/
  aufrechtAm31Dezember : Bool
  /-- Das im Dezember ausgezahlte Pflegegeld. -/
  dezemberbetrag : Nat
  deriving DecidableEq, Repr

/-- **Vorschuss in der Höhe des für Dezember ausgezahlten Pflegegeldes** für Personen, die im Dezember Pflegegeld beziehen und deren Anspruch am 31. Dezember aufrecht ist
(§ 47 Abs 4 Satz 1 für Dezember 1996 über `vorschussParagraph47`, § 48b Abs 5 Satz 1 und 3 für 2011, § 48d Abs 1 für 2013). Sonst ordnen die Normen keinen Vorschuss an (`none`).
@key p47/abs4/satz3 -/
def vorschuss (v : Vorschusslage) : Option Nat :=
  if v.bezogenImDezember = true && v.aufrechtAm31Dezember = true then some v.dezemberbetrag else none

/-- **§ 47 Abs 4 Satz 1:** Der Vorschuss für Dezember 1996 ist nur zu leisten, wenn in den in Vollziehung der Normen des § 3 anzuwendenden Bestimmungen eine Vorschusszahlung zur Pension (Rente) gesetzlich angeordnet ist
(Tatsache des Aufrufers); sonst ordnet die Norm keinen Vorschuss an (`none`). Bei § 48b Abs 5, § 48c Abs 9 und § 48d Abs 1 gibt es diese Bedingung nicht (dort `vorschuss` unmittelbar).
@key p47/abs4/satz1 -/
def vorschussParagraph47 (vorschussZurPensionAngeordnet : Bool) (v : Vorschusslage) : Option Nat :=
  if vorschussZurPensionAngeordnet = true then vorschuss v else none
/-- Der späteste Tag, an dem der Vorschuss flüssig zu machen ist: der 1. Jänner des Folgejahres (‚spätestens am 1. Jänner 1997‘ usw.).
@key p47/abs4/satz3 -/
def spaetestensFluessig (dezemberJahr : Nat) : Datum := ⟨dezemberJahr + 1, 1, 1⟩

/-- Ob eine Zahlung am `tag` für den Vorschuss des Dezembers `dezemberJahr` rechtzeitig ist (am 1. Jänner noch, danach nicht mehr).
@key p47/abs4/satz3 -/
def rechtzeitigFluessig (dezemberJahr : Nat) (tag : Datum) : Bool := Datum.le tag (spaetestensFluessig dezemberJahr)

/-- **Vorschuss anstelle des Teilbetrags** (‚Dieser Vorschuss gebührt anstelle des verhältnismäßigen Teiles des Pflegegeldes gemäß § 9 Abs. 1 letzter Satz [Abs. 3] für den
Kalendermonat, in dem der Anspruch auf Pflegegeld erlischt‘): Im Monat des Erlöschens gebührt der Vorschuss, nicht der Teilbetrag; fehlt ein Vorschuss, bleibt es beim Teilbetrag.
RS0112659: im Sterbemonat gebührt keine weitere Leistung mehr.
@key p47/abs4/satz2 -/
def leistungImErloeschensmonat (v : Option Nat) (teilbetrag : Nat) : Nat :=
  match v with
  | some b => b
  | none => teilbetrag

/-- **Alle auf das Pflegegeld anzuwendenden Bestimmungen gelten auch für die Vorschusszahlung** (§ 47 Abs 4 Satz 4 ohne Ausnahme, § 48c Abs 9 Satz 4 und § 48d Abs 1 Satz 4 mit
Ausnahme des § 12). `ausgenommen`: Paragraphen, die die Norm ausnimmt; für sie ordnet die Norm die Geltung nicht an.
@key p47/abs4/satz4 -/
def giltFuerVorschuss (ausgenommen : List Nat) (paragraph : Nat) : Anordnung :=
  if paragraph ∈ ausgenommen then .nichtAngeordnet else .angeordnet

/-! ## § 46: Personen mit Aufenthalt im Ausland -/

/-- Wie die bisherige Leistung zum 30. Juni 1993 feststeht. -/
inductive GrundZum30Juni where
  /-- Rechtskräftig zuerkannt (Abs 1 Satz 1). -/
  | rechtskraeftigZuerkannt
  /-- Im am 1. Juli 1993 offenen Verfahren festgestellt, dass sie zum 30. Juni 1993 gebührt (Abs 2 Satz 2, Abs 1 sinngemäß). -/
  | imVerfahrenFestgestellt
  /-- Weder noch. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 46 Abs 1 und 2. -/
structure Auslandsfall where
  /-- Wie die Leistung zum 30. Juni 1993 feststeht. -/
  grund : GrundZum30Juni
  /-- Gewöhnlicher Aufenthalt im Ausland am 1. Juli 1993. -/
  auslandAm1Juli : Bool
  /-- Der Auslandsaufenthalt dauert an. -/
  aufenthaltDauert : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Weitergewährung. -/
inductive Weitergewaehrung where
  /-- Die bisherige Leistung ist im bisherigen Ausmaß weiter zu erbringen (gilt als rechtskräftig zuerkannt). -/
  | gebuehrt
  /-- Die Leistung war weiterzugewähren, aber nur für die Dauer des Aufenthalts, der beendet ist. -/
  | endetMitAufenthalt
  /-- Von § 46 nicht erfasst. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 Satz 1 und Abs 2 Satz 2:** Wem zum 30. Juni 1993 eine bisherige Leistung rechtskräftig zuerkannt ist (oder im Verfahren als gebührend festgestellt wird) und
wer am 1. Juli 1993 im Ausland seinen gewöhnlichen Aufenthalt hat, dem ist die Leistung für die Dauer dieses Aufenthalts im bisherigen Ausmaß weiter zu erbringen; sie gilt als
rechtskräftig zuerkannt.
@key p46/abs1/satz1
@key p46/abs2/satz2 -/
def weitergewaehrung (f : Auslandsfall) : Weitergewaehrung :=
  if f.auslandAm1Juli = false then .nichtErfasst
  else
    match f.grund with
    | .keiner => .nichtErfasst
    | .rechtskraeftigZuerkannt | .imVerfahrenFestgestellt => if f.aufenthaltDauert = true then .gebuehrt else .endetMitAufenthalt

/-- **§ 46 Abs 1 Satz 4:** Im Übrigen gelten die Normen des § 3 in der bis 30. Juni 1993 geltenden Fassung, soweit die Leistung nach Satz 1 weitergewährt wird.
@key p46/abs1/satz4 -/
def uebrigesRecht (f : Auslandsfall) : Anordnung := if weitergewaehrung f = .gebuehrt then .angeordnet else .nichtAngeordnet

/-- **§ 46 Abs 1 Satz 2 und 3:** Der Betrag wird ab 1. Jänner 2002 und jedes Jahr mit dem Anpassungsfaktor nach § 108f ASVG vervielfacht und auf volle 10 Cent gerundet,
Jahr für Jahr vom gerundeten Vorjahresbetrag aus. `faktorVonJahr` liefert den Faktor (in Tausendsteln) eines Jahres, `none` wenn er fehlt (das Modell kennt die Faktoren erst ab 2020).
Vor 2002 wird nicht angepasst.
@key p46/abs1/satz2
@key p46/abs1/satz3 -/
def auslandBetrag (faktorVonJahr : Nat → Option Nat) (jahr0 b0 n : Nat) : Option Nat :=
  fortschreibenMit (fun j => if 2002 ≤ j then faktorVonJahr j else none) jahr0 b0 n

/-- **§ 46 Abs 2 Satz 1:** In Verfahren, die am 1. Juli 1993 nicht rechtskräftig abgeschlossen waren und Personen mit gewöhnlichem Aufenthalt im Ausland am 1. Juli 1993
betreffen, sind für die Zeit bis 30. Juni 1993 die bis dahin geltenden Bestimmungen zugrunde zu legen.
@key p46/abs2/satz1 -/
def bisherigesRechtAusland (auslandAm1Juli : Bool) (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung :=
  if auslandAm1Juli = true then bisherigeBestimmungen beginnNeuesRecht abschluss zeitpunkt else .nichtAngeordnet

/-- **§ 46 Abs 3:** Für einen Zeitraum, in dem Ansprüche auf die Leistung nach Abs 1 und auf Pflegegeld bestehen, gebührt nur die höhere Leistung (in Cent).
@key p46/abs3 -/
def gebuehrendeLeistung (leistungAbs1 pflegegeld : Nat) : Nat := max leistungAbs1 pflegegeld

/-! ## § 47: Änderungen 1996 und 2008 -/

/-- Der 1. Mai 1996 (Inkrafttreten der Novelle BGBl. Nr. 201/1996). -/
def mai1996 : Datum := ⟨1996, 5, 1⟩

/-- **§ 47 Abs 1 Satz 1 und 2 und Abs 2:** § 5 bzw. § 9 Abs 1 erster Satz und Abs 3 Z 2 in der Fassung BGBl. Nr. 201/1996 sind nicht anzuwenden, wenn die Antragstellung oder die
Einleitung des amtswegigen Verfahrens vor dem 1. Mai 1996 erfolgt ist und das Verfahren noch nicht rechtskräftig abgeschlossen ist; auch für gerichtliche Verfahren (der Satz
unterscheidet nicht nach Verfahrensart, die Funktion deshalb auch nicht).
@key p47/abs1/satz1
@key p47/abs1/satz2
@key p47/abs2/satz1
@key p47/abs2/satz2 -/
def fassung1996Ausgeschlossen (einleitung : Datum) (abschluss : Option Datum) : Anordnung := laufendesVerfahren mai1996 einleitung abschluss

/-- Wie die Stufe 1 seit der Zuerkennung verlaufen ist (RS0131385). -/
inductive Stufe1Verlauf where
  /-- Der Anspruch auf Stufe 1 besteht seit der Zuerkennung durchgehend. -/
  | durchgehend
  /-- Zwischenzeitlich bestand ein Pflegegeld anderer Stufe; die Stufe 1 wurde später (neuerlich) zuerkannt. -/
  | zwischenzeitlichAndereStufe
  deriving DecidableEq, Repr

/-- **§ 47 Abs 1 Satz 3:** Wem vor dem 1. Mai 1996 Pflegegeld der Stufe 1 rechtskräftig zuerkannt wurde, dem ist es weiterhin im Betrag von 207,20 Euro zu erbringen. Nach
RS0131385 gilt das nur für den, der schon vor dem 1. Mai 1996 Anspruch auf Stufe 1 hatte, solange der Anspruch auf diese Stufe besteht, nicht für eine spätere, auch neuerliche,
Zuerkennung nach zwischenzeitlichem Bezug einer anderen Stufe.
@key p47/abs1/satz3 -/
def altbetragStufe1 (zuerkanntRechtskraeftigAm : Datum) (verlauf : Stufe1Verlauf) : Anordnung :=
  if Datum.lt zuerkanntRechtskraeftigAm mai1996 then
    match verlauf with
    | .durchgehend => .angeordnet
    | .zwischenzeitlichAndereStufe => .nichtAngeordnet
  else .nichtAngeordnet

/-- Der Betrag des Satzes 3 im Wortlaut: 207,20 Euro (Cent). -/
def altbetragWortlaut : Nat := 20720

/-- **§ 47 Abs 1, Anmerkung 1:** Die festgestellten Beträge des Satzes 3 für 2020 bis 2026 (Cent): 210,90; 214,10; 218,00; 230,60; 253,00; 264,60; 271,70 Euro.
@key p47/abs5/satz3 -/
def altbetragFestgestellt : Nat → Option Nat
  | 2020 => some 21090
  | 2021 => some 21410
  | 2022 => some 21800
  | 2023 => some 23060
  | 2024 => some 25300
  | 2025 => some 26460
  | 2026 => some 27170
  | _ => none

/-- **§ 47 Abs 1 Satz 3 mit Anmerkung 1:** Der Betrag der Stufe 1 im Jahr `jahr` für jemanden mit Altbetrag: angeordnet (Zuerkennung vor dem 1. Mai 1996, durchgehender Anspruch) und für das Jahr festgestellt (2020 bis 2026), sonst `none`
(2027 und später: noch nicht festgestellt; vor 2020 nennt die Anmerkung keinen Betrag; ohne Anordnung kein Altbetrag).
@key p47/abs1/satz3
@key p47/abs5/satz3 -/
def altbetragImJahr (zuerkanntRechtskraeftigAm : Datum) (verlauf : Stufe1Verlauf) (jahr : Nat) : Option Nat :=
  match altbetragStufe1 zuerkanntRechtskraeftigAm verlauf with
  | .angeordnet => altbetragFestgestellt jahr
  | .nichtAngeordnet => none
  | .offen => none

/-- **§ 47 Abs 3:** § 12 Abs 6 und § 13 Abs 1 in der Fassung BGBl. Nr. 201/1996 sind nicht anzuwenden, wenn die Rentenumwandlung, die Unterbringung in einer Anstalt für geistig
abnorme Rechtsbrecher oder der Anspruchsübergang bereits vor dem 1. Mai 1996 erfolgt sind (`ereignis`: der Tag des Ereignisses).
@key p47/abs3 -/
def abs12Abs6Abs13Abs1Ausgeschlossen (ereignis : Datum) : Anordnung := if Datum.lt ereignis mai1996 then .angeordnet else .nichtAngeordnet

/-- Der 1. Jänner 2009 (Inkrafttreten der Novelle BGBl. I Nr. 128/2008). -/
def jaenner2009 : Datum := ⟨2009, 1, 1⟩

/-- **§ 47 Abs 5 Satz 1 und 2:** § 22 Abs 1 Z 4 in der Fassung BGBl. I Nr. 128/2008 ist nicht anzuwenden, wenn Antragstellung oder Einleitung vor dem 1. Jänner 2009 erfolgt sind und
das Verfahren noch nicht rechtskräftig abgeschlossen ist; es ist von dem Entscheidungsträger zu Ende zu führen, der bis 31. Dezember 2008 zuständig war (dieselbe Bedingung).
@key p47/abs5/satz1
@key p47/abs5/satz2 -/
def alterTraegerFuehrtZuEnde (einleitung : Datum) (abschluss : Option Datum) : Anordnung := laufendesVerfahren jaenner2009 einleitung abschluss

/-! ## § 48: Änderungen 1999 -/

/-- Der 1. Jänner 1999 (Inkrafttreten der Novelle BGBl. I Nr. 111/1998). -/
def jaenner1999 : Datum := ⟨1999, 1, 1⟩

/-- **§ 48 Abs 1 Satz 1 und 2:** Allen am 1. Jänner 1999 noch nicht bescheidmäßig abgeschlossenen Verfahren sind für die Zeit bis 31. Dezember 1998 die bis dahin geltenden
Bestimmungen des § 4 und der Einstufungsverordnung zugrunde zu legen (sinngemäß auch für gerichtliche Verfahren). `bescheidAm`: Tag des Bescheids, falls erlassen.
@key p48/abs1/satz1
@key p48/abs1/satz2 -/
def bisherigesRecht1998 (bescheidAm : Option Datum) (zeitpunkt : Datum) : Anordnung := bisherigeBestimmungen jaenner1999 bescheidAm zeitpunkt

/-- **RS0111535:** Ab 1. Jänner 1999 sind, auch in gerichtlichen Verfahren, die Bestimmungen des BPGG in der Fassung BGBl. I Nr. 111/1998 anzuwenden. Eine Aussage der
Rechtsprechung (nicht des Gesetzes) über Zeitpunkte ab dem 1. Jänner 1999; für frühere Zeitpunkte sagt sie nichts.
@key p48/abs1/satz1 -/
def neueFassungAb1999 (zeitpunkt : Datum) : Anordnung := if Datum.le jaenner1999 zeitpunkt then .angeordnet else .nichtAngeordnet

/-- Ergebnis der Überleitung von Stufe 3 auf Stufe 4. -/
inductive UeberleitungStufe where
  /-- Pflegegeld in Höhe der Stufe 4, ab diesem Tag, von Amts wegen. -/
  | stufe4Ab (tag : Datum)
  /-- Nicht erfasst. -/
  | nichtErfasst
  /-- Hängt von den Anspruchsvoraussetzungen ab (Wertung offen). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 48 Abs 2:** Wem zum 31. Dezember 1998 Pflegegeld der Stufe 3 rechtskräftig zuerkannt ist, dem ist von Amts wegen mit Wirkung vom 1. Jänner 1999 Pflegegeld der Stufe 4
zu gewähren, sofern die Anspruchsvoraussetzungen des § 4 Abs 2 in der Fassung BGBl. I Nr. 111/1998 erfüllt sind (Wertung).
@key p48/abs2 -/
def stufe3Zu4 (zuerkannteStufe : Stufe) (rechtskraeftigAm31Dezember : Bool) (voraussetzungen : Wertung) : UeberleitungStufe :=
  if zuerkannteStufe = .s3 && rechtskraeftigAm31Dezember = true then
    match voraussetzungen with
    | .ja => .stufe4Ab jaenner1999
    | .nein => .nichtErfasst
    | .offen => .offen
  else .nichtErfasst

/-- **§ 48 Abs 3:** wie § 40 Abs 2: ohne neuerliche ärztliche Untersuchung, wenn der Sachverhalt ausreichend geklärt ist (Wertung).
@key p48/abs3 -/
def ohneNeueUntersuchung48 (sachverhaltAusreichendGeklaert : Wertung) : Anordnung := ohneNeueUntersuchung sachverhaltAusreichendGeklaert

/-- **§ 48 Abs 4 Satz 1 bis 3** (Verschlechterungsverbot bei Änderung des § 4 Abs 2 und Wegfall der §§ 7 und 8 der Einstufungsverordnung): siehe `minderung` mit dem Stichtag
1. Jänner 1999.
@key p48/abs4/satz3 -/
def minderung1999 (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  minderung jaenner1999 b wegenRechtsaenderung wesentlicheVeraenderung

/-- **§ 48 Abs 5 Satz 1 bis 3:** Dasselbe Verschlechterungsverbot gilt für eine niedrigere Einstufung gegenüber der Einstufung nach dem jeweiligen Landespflegegeldgesetz (§ 9 Abs 1
zweiter Satz); sinngemäß für Verfahren, die vor dem 1. Jänner 1999 eingeleitet wurden, und im gerichtlichen Verfahren.
@key p48/abs5/satz1
@key p48/abs5/satz2
@key p48/abs5/satz3 -/
def niedrigereEinstufungLandesrecht (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  minderung jaenner1999 b wegenRechtsaenderung wesentlicheVeraenderung

/-! ## Art. 2 (BGBl. Nr. 131/1995): Stufen 3 bis 7 -/

/-- Der 30. Juni 1995, letzter Tag der bisherigen Bestimmungen (Art 2 Abs 1). -/
def letzterTag1995 : Datum := ⟨1995, 6, 30⟩

/-- **Art 2 Abs 1 Satz 1:** Allen Verfahren in Bezug auf Pflegegeld der Stufen 3 bis 7 sind für die Zeit bis 30. Juni 1995 die bis dahin geltenden Bestimmungen des BPGG,
BGBl. Nr. 110/1993, zugrunde zu legen.
@key art2/abs1/satz1 -/
def bisherigesRecht1995 (stufe : Stufe) (zeitpunkt : Datum) : Anordnung :=
  if 3 ≤ stufe.nr && Datum.le zeitpunkt letzterTag1995 then .angeordnet else .nichtAngeordnet

/-- **Art 2 Abs 1 Satz 2:** Der Rechtsweg ist in Bezug auf Pflegegeld der Stufen 3 bis 7 für die Zeit vor dem 1. Juli 1995 ausgeschlossen.
@key art2/abs1/satz2 -/
def rechtswegAusgeschlossen (stufe : Stufe) (zeitraumTag : Datum) : Anordnung :=
  if 3 ≤ stufe.nr && Datum.lt zeitraumTag ⟨1995, 7, 1⟩ then .angeordnet else .nichtAngeordnet

/-- **Art 2 Abs 2:** Wurde in der Zeit vom 1. Juli 1994 bis 30. Juni 1995 mittels Mitteilung Pflegegeld der Stufen 3 bis 6 gewährt, ist § 25 Abs 2 nicht anzuwenden.
@key art2/abs2 -/
def abs25Abs2Mitteilung (stufe : Stufe) (mitteilungAm : Datum) : Anordnung :=
  if 3 ≤ stufe.nr && stufe.nr ≤ 6 && Datum.le ⟨1994, 7, 1⟩ mitteilungAm && Datum.le mitteilungAm letzterTag1995 then .angeordnet else .nichtAngeordnet

/-! ## Sätze und Beispiele -/

/-- § 46 Abs 1 und 2: Weitergewährung nur mit Zuerkennung (oder Feststellung) zum 30. Juni 1993 und Auslandsaufenthalt am 1. Juli 1993; sie endet mit dem Aufenthalt. -/
theorem weitergewaehrung_beispiele :
    weitergewaehrung ⟨.rechtskraeftigZuerkannt, true, true⟩ = .gebuehrt ∧ weitergewaehrung ⟨.imVerfahrenFestgestellt, true, true⟩ = .gebuehrt ∧
    weitergewaehrung ⟨.rechtskraeftigZuerkannt, true, false⟩ = .endetMitAufenthalt ∧ weitergewaehrung ⟨.rechtskraeftigZuerkannt, false, true⟩ = .nichtErfasst ∧
    weitergewaehrung ⟨.keiner, true, true⟩ = .nichtErfasst ∧
    uebrigesRecht ⟨.rechtskraeftigZuerkannt, true, true⟩ = .angeordnet ∧ uebrigesRecht ⟨.rechtskraeftigZuerkannt, true, false⟩ = .nichtAngeordnet := by decide

/-- § 46 Abs 1 Satz 2: Fortschreibung ab 2002 mit einem Beispielfaktor; vor 2002 keine Anpassung (das Jahr 2001 liefert keinen Faktor). -/
theorem ausland_betrag_beispiele :
    auslandBetrag (fun _ => some 1010) 2001 10000 1 = some 10100 ∧ auslandBetrag (fun _ => some 1010) 2000 10000 1 = none ∧
    auslandBetrag (fun _ => some 1010) 2001 10000 2 = some 10200 ∧ auslandBetrag (fun _ => some 1010) 2001 10000 0 = some 10000 ∧
    auslandBetrag faktor 2019 10000 1 = some 10180 ∧ auslandBetrag faktor 2019 10000 2 = some 10330 := by decide

/-- § 46 Abs 2 Satz 1: Bisheriges Recht für den 30. Juni 1993 nur bei Auslandsaufenthalt und offenem Verfahren. -/
theorem ausland_verfahren_beispiele :
    bisherigesRechtAusland true none ⟨1993, 6, 30⟩ = .angeordnet ∧ bisherigesRechtAusland true none ⟨1993, 7, 1⟩ = .nichtAngeordnet ∧
    bisherigesRechtAusland false none ⟨1993, 6, 30⟩ = .nichtAngeordnet ∧ bisherigesRechtAusland true (some ⟨1993, 6, 30⟩) ⟨1993, 6, 30⟩ = .nichtAngeordnet := by decide

/-- § 46 Abs 3: Nur die höhere Leistung gebührt; bei Gleichheit derselbe Betrag. -/
theorem hoehere_leistung :
    gebuehrendeLeistung 20000 30000 = 30000 ∧ gebuehrendeLeistung 30000 20000 = 30000 ∧ gebuehrendeLeistung 25000 25000 = 25000 := by decide

/-- § 47 Abs 1 und 2: Einleitung am 30. April 1996 (noch erfasst), am 1. Mai 1996 (nicht mehr); abgeschlossen vor dem Stichtag: nicht erfasst; Abschluss am Stichtag: offen. -/
theorem fassung1996_grenzen :
    fassung1996Ausgeschlossen ⟨1996, 4, 30⟩ none = .angeordnet ∧ fassung1996Ausgeschlossen ⟨1996, 5, 1⟩ none = .nichtAngeordnet ∧
    fassung1996Ausgeschlossen ⟨1996, 4, 30⟩ (some ⟨1996, 4, 30⟩) = .nichtAngeordnet ∧ fassung1996Ausgeschlossen ⟨1996, 4, 30⟩ (some ⟨1996, 5, 1⟩) = .offen ∧
    fassung1996Ausgeschlossen ⟨1996, 4, 30⟩ (some ⟨1996, 5, 2⟩) = .angeordnet := by decide

/-- § 47 Abs 1 Satz 3 und RS0131385: Der Altbetrag gilt bei Zuerkennung bis 30. April 1996 und durchgehender Stufe 1, nicht bei zwischenzeitlicher anderer Stufe, nicht bei Zuerkennung ab 1. Mai 1996. -/
theorem altbetrag_beispiele :
    altbetragStufe1 ⟨1996, 4, 30⟩ .durchgehend = .angeordnet ∧ altbetragStufe1 ⟨1996, 5, 1⟩ .durchgehend = .nichtAngeordnet ∧
    altbetragStufe1 ⟨1996, 4, 30⟩ .zwischenzeitlichAndereStufe = .nichtAngeordnet := by decide

/-- Die Anmerkung 1 zu § 47 Abs 1 folgt der Anpassungsregel: Vom Wortlautbetrag 207,20 Euro aus ergibt die Anpassung mit den Faktoren der Jahre 2020 bis 2026, Jahr für Jahr gerundet,
genau die festgestellten Beträge (kein Jahr weicht ab). -/
theorem altbetrag_folgt_regel :
    ∀ n : Fin 8, n.val = 0 ∨ fortschreibenMit faktor 2019 altbetragWortlaut n.val = altbetragFestgestellt (2019 + n.val) := by decide

/-- Kein festgestellter Betrag vor 2020 und nach 2026. -/
theorem altbetrag_ohne_andere_jahre : altbetragFestgestellt 2019 = none ∧ altbetragFestgestellt 2027 = none := by decide

/-- § 47 Abs 3: Ereignis am 30. April 1996 (angeordnet), am 1. Mai 1996 (nicht). -/
theorem abs3_grenzen :
    abs12Abs6Abs13Abs1Ausgeschlossen ⟨1996, 4, 30⟩ = .angeordnet ∧ abs12Abs6Abs13Abs1Ausgeschlossen ⟨1996, 5, 1⟩ = .nichtAngeordnet := by decide

/-- § 47 Abs 4: Der Vorschuss gebührt nur bei Bezug im Dezember und aufrechtem Anspruch am 31. Dezember; sonst ordnet die Norm keinen an (`none`, nicht 0). -/
theorem vorschuss_beispiele :
    vorschuss ⟨true, true, 45000⟩ = some 45000 ∧ vorschuss ⟨true, false, 45000⟩ = none ∧ vorschuss ⟨false, true, 45000⟩ = none ∧
    vorschuss ⟨false, false, 45000⟩ = none ∧ vorschuss ⟨true, true, 0⟩ = some 0 := by decide

/-- § 47 Abs 4 Satz 1: Ohne gesetzlich angeordnete Vorschusszahlung zur Pension kein Vorschuss; mit ihr wie `vorschuss`. -/
theorem vorschuss47_beispiele :
    vorschussParagraph47 true ⟨true, true, 45000⟩ = some 45000 ∧ vorschussParagraph47 false ⟨true, true, 45000⟩ = none ∧
    vorschussParagraph47 true ⟨true, false, 45000⟩ = none ∧ vorschussParagraph47 true ⟨false, true, 45000⟩ = none := by decide

/-- Der Vorschuss ist spätestens am 1. Jänner 1997 flüssig zu machen: am 1. Jänner noch rechtzeitig, am 2. Jänner nicht. -/
theorem fluessig_grenzen :
    spaetestensFluessig 1996 = ⟨1997, 1, 1⟩ ∧ rechtzeitigFluessig 1996 ⟨1996, 12, 31⟩ = true ∧ rechtzeitigFluessig 1996 ⟨1997, 1, 1⟩ = true ∧
    rechtzeitigFluessig 1996 ⟨1997, 1, 2⟩ = false := by decide

/-- § 47 Abs 4 Satz 2 und RS0112659: Im Monat des Erlöschens gebührt der Vorschuss anstelle des Teilbetrags, unabhängig von dessen Höhe; ohne Vorschuss der Teilbetrag. -/
theorem erloeschensmonat (b a a' : Nat) :
    leistungImErloeschensmonat (some b) a = leistungImErloeschensmonat (some b) a' ∧ leistungImErloeschensmonat none a = a ∧
    leistungImErloeschensmonat (some b) a = b := by
  simp [leistungImErloeschensmonat]

/-- § 47 Abs 4 Satz 4: Alle Bestimmungen gelten auch für den Vorschuss, außer den ausgenommenen (§ 12 bei § 48c Abs 9, § 48d Abs 1). -/
theorem gilt_fuer_vorschuss_beispiele :
    giltFuerVorschuss [] 12 = .angeordnet ∧ giltFuerVorschuss [12] 12 = .nichtAngeordnet ∧ giltFuerVorschuss [12] 13 = .angeordnet := by decide

/-- § 47 Abs 5: Einleitung am 31. Dezember 2008 (erfasst), am 1. Jänner 2009 (nicht). -/
theorem abs5_grenzen :
    alterTraegerFuehrtZuEnde ⟨2008, 12, 31⟩ none = .angeordnet ∧ alterTraegerFuehrtZuEnde ⟨2009, 1, 1⟩ none = .nichtAngeordnet ∧
    alterTraegerFuehrtZuEnde ⟨2008, 12, 31⟩ (some ⟨2009, 1, 1⟩) = .offen ∧ alterTraegerFuehrtZuEnde ⟨2008, 12, 31⟩ (some ⟨2008, 12, 31⟩) = .nichtAngeordnet := by decide

/-- § 48 Abs 1: Bisheriges Recht für den 31. Dezember 1998, nicht für den 1. Jänner 1999; ab 1. Jänner 1999 die neue Fassung (RS0111535). -/
theorem recht1998_grenzen :
    bisherigesRecht1998 none ⟨1998, 12, 31⟩ = .angeordnet ∧ bisherigesRecht1998 none ⟨1999, 1, 1⟩ = .nichtAngeordnet ∧
    bisherigesRecht1998 (some ⟨1998, 12, 31⟩) ⟨1998, 12, 31⟩ = .nichtAngeordnet ∧ bisherigesRecht1998 (some ⟨1999, 1, 1⟩) ⟨1998, 12, 31⟩ = .offen ∧
    neueFassungAb1999 ⟨1998, 12, 31⟩ = .nichtAngeordnet ∧ neueFassungAb1999 ⟨1999, 1, 1⟩ = .angeordnet ∧ neueFassungAb1999 ⟨1999, 1, 2⟩ = .angeordnet := by decide

/-- § 48 Abs 2: Stufe 3 wird zu Stufe 4 ab 1. Jänner 1999, wenn die Voraussetzungen erfüllt sind; sonst nichts; bei offener Wertung offen; andere Stufen oder nicht rechtskräftig: nicht erfasst. -/
theorem stufe3_zu_4 :
    stufe3Zu4 .s3 true .ja = .stufe4Ab ⟨1999, 1, 1⟩ ∧ stufe3Zu4 .s3 true .nein = .nichtErfasst ∧ stufe3Zu4 .s3 true .offen = .offen ∧
    stufe3Zu4 .s2 true .ja = .nichtErfasst ∧ stufe3Zu4 .s4 true .ja = .nichtErfasst ∧ stufe3Zu4 .s3 false .ja = .nichtErfasst := by decide

/-- § 48 Abs 3: wie § 40 Abs 2. -/
theorem abs3_wie_paragraph40 (w : Wertung) : ohneNeueUntersuchung48 w = ohneNeueUntersuchung w := rfl

/-- § 48 Abs 3: ausreichend geklärt, nicht geklärt, offen. -/
theorem abs3_beispiele :
    ohneNeueUntersuchung48 .ja = .angeordnet ∧ ohneNeueUntersuchung48 .nein = .nichtAngeordnet ∧ ohneNeueUntersuchung48 .offen = .offen := by decide

/-- § 48 Abs 4: Rechtskräftiges Pflegegeld, Minderung wegen der Rechtsänderung: ohne wesentliche Veränderung unzulässig, mit wesentlicher Veränderung nicht ausgeschlossen, offen bleibt
offen; aus anderem Grund nicht erfasst. -/
theorem minderung_rechtskraeftig :
    minderung1999 .rechtskraeftigZuerkannt true .nein = .unzulaessig ∧ minderung1999 .rechtskraeftigZuerkannt true .ja = .bedingungErfuellt ∧
    minderung1999 .rechtskraeftigZuerkannt true .offen = .offen ∧ minderung1999 .rechtskraeftigZuerkannt false .nein = .nichtErfasst := by decide

/-- § 48 Abs 4 Satz 2: Verfahren, eingeleitet vor dem 1. Jänner 1999 und nicht abgeschlossen: erfasst; eingeleitet am 1. Jänner 1999: nicht erfasst; abgeschlossen: nicht erfasst. -/
theorem minderung_verfahren :
    minderung1999 (.verfahren ⟨1998, 12, 31⟩ none) true .nein = .unzulaessig ∧ minderung1999 (.verfahren ⟨1999, 1, 1⟩ none) true .nein = .nichtErfasst ∧
    minderung1999 (.verfahren ⟨1998, 12, 31⟩ (some ⟨1998, 12, 31⟩)) true .nein = .nichtErfasst ∧
    minderung1999 (.verfahren ⟨1998, 12, 31⟩ (some ⟨1999, 1, 1⟩)) true .nein = .offen := by decide

/-- Ein befristet zuerkanntes Pflegegeld ist wie ein unbefristetes erfasst (Grundlage für § 48b Abs 2 Satz 2 und § 48f Abs 2 Satz 3). -/
theorem befristet_wie_unbefristet (st : Datum) (w : Bool) (x : Wertung) :
    minderung st .rechtskraeftigBefristet w x = minderung st .rechtskraeftigZuerkannt w x := by
  cases w <;> simp [minderung]

/-- § 48 Abs 5: dieselbe Regel für die Einstufung gegenüber dem Landespflegegeldgesetz. -/
theorem landesrecht_wie_abs4 (b : Bestand) (w : Bool) (x : Wertung) :
    niedrigereEinstufungLandesrecht b w x = minderung1999 b w x := rfl

/-- Art 2 Abs 1: Stufe 3 bis 7 und Zeit bis 30. Juni 1995; Stufe 2 und 1. Juli 1995 nicht. -/
theorem art2_abs1_grenzen :
    bisherigesRecht1995 .s3 ⟨1995, 6, 30⟩ = .angeordnet ∧ bisherigesRecht1995 .s3 ⟨1995, 7, 1⟩ = .nichtAngeordnet ∧
    bisherigesRecht1995 .s7 ⟨1995, 6, 30⟩ = .angeordnet ∧ bisherigesRecht1995 .s2 ⟨1995, 6, 30⟩ = .nichtAngeordnet ∧
    rechtswegAusgeschlossen .s3 ⟨1995, 6, 30⟩ = .angeordnet ∧ rechtswegAusgeschlossen .s3 ⟨1995, 7, 1⟩ = .nichtAngeordnet ∧
    rechtswegAusgeschlossen .s2 ⟨1995, 6, 30⟩ = .nichtAngeordnet ∧ rechtswegAusgeschlossen .keine ⟨1995, 6, 30⟩ = .nichtAngeordnet := by decide

/-- Art 2 Abs 2: Mitteilung vom 1. Juli 1994 bis 30. Juni 1995 mit Stufen 3 bis 6; Randtage beidseitig; Stufe 7 und Stufe 2 nicht. -/
theorem art2_abs2_grenzen :
    abs25Abs2Mitteilung .s3 ⟨1994, 7, 1⟩ = .angeordnet ∧ abs25Abs2Mitteilung .s3 ⟨1994, 6, 30⟩ = .nichtAngeordnet ∧
    abs25Abs2Mitteilung .s6 ⟨1995, 6, 30⟩ = .angeordnet ∧ abs25Abs2Mitteilung .s6 ⟨1995, 7, 1⟩ = .nichtAngeordnet ∧
    abs25Abs2Mitteilung .s7 ⟨1995, 1, 1⟩ = .nichtAngeordnet ∧ abs25Abs2Mitteilung .s2 ⟨1995, 1, 1⟩ = .nichtAngeordnet ∧
    abs25Abs2Mitteilung .s3 ⟨1995, 1, 1⟩ = .angeordnet := by decide

/-- Der Betrag im Wortlaut des § 47 Abs 1 (Anmerkung 1): 207,20 Euro. -/
theorem altbetrag_wortlaut_wert : altbetragWortlaut = 20720 := by decide

/-- Altbetrag der Stufe 1 im Jahr: mit durchgehendem Anspruch und Zuerkennung am 30. April 1996 die festgestellten Beträge 2020 bis 2026 (2019 und 2027 keiner); bei Zuerkennung am 1. Mai 1996 oder nach zwischenzeitlicher anderer Stufe keiner. -/
theorem altbetrag_im_jahr :
    altbetragImJahr ⟨1996, 4, 30⟩ .durchgehend 2020 = some 21090 ∧ altbetragImJahr ⟨1996, 4, 30⟩ .durchgehend 2026 = some 27170 ∧
    altbetragImJahr ⟨1996, 4, 30⟩ .durchgehend 2027 = none ∧ altbetragImJahr ⟨1996, 4, 30⟩ .durchgehend 2019 = none ∧
    altbetragImJahr ⟨1996, 5, 1⟩ .durchgehend 2024 = none ∧ altbetragImJahr ⟨1996, 4, 30⟩ .zwischenzeitlichAndereStufe 2024 = none := by decide

end AustrianLawLean.BPGG.UebergangBis1999BPGG
