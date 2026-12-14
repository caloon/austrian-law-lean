---
titel: AktG § 228 Abs 1 verweist auf „§ 225c Abs. 3 Z 2“, die Ziffer ist seit 10. 11. 2011 weg
bestimmung: § 228 Abs 1 Aktiengesetz (AktG), besonderer Vertreter für Schadenersatzansprüche bei Verschmelzung, mit § 225c Abs 3 AktG (Antragsberechtigung bei der Überprüfung des Umtauschverhältnisses)
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: 1011
modul: AustrianLawLean/AktG/Grundzuege.lean
kurz: Antragsberechtigt sind nur Aktionäre, die auch „gemäß § 225c Abs. 3 Z 2“ antragsberechtigt wären; die Z 2 (Mindestbeteiligung) wurde 2011 aus § 225c Abs 3 gestrichen, § 228 blieb.
---

## Wortlaut vorher und nachher

Heute (`NOR40109387`, Fassung vom 14. 12. 2026, seit 1. 8. 2009; RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 71/2009):

> § 228 Abs. 1 (Satz 3): „Antragsberechtigt sind nur Aktionäre, die auch gemäß § 225c Abs. 3 Z 2 antragsberechtigt wären.“

Der Satz steht in dem Absatz, der regelt, wer den besonderen Vertreter für die Geltendmachung von Ansprüchen nach § 227 Abs 1 und 2 beantragen kann („Das Gericht des Sitzes der übertragenden Gesellschaft hat einen Vertreter auf Antrag eines Aktionärs oder eines Gläubigers dieser Gesellschaft zu bestellen.“).

§ 225c Abs 3 heute (`NOR40132743`, Fassung vom 14. 12. 2026, seit 10. 11. 2011; RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 98/2011):

> § 225c Abs. 3: „Antragsberechtigt sind nur Aktionäre, die 1. a) vom Zeitpunkt der Beschlußfassung der Hauptversammlung der übertragenden Gesellschaft bis zur Antragstellung Aktionäre waren und b) nicht auf Zuzahlungen und zusätzliche Aktien gemäß § 225d verzichtet haben.“

Der Absatz hat nur eine Z 1 (mit lit a und b). Bis 9. November 2011 (Fassung vom 9. 11. 2011, `NOR40109374`, gültig 1. 8. 2009 bis 9. 11. 2011; RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 71/2009) hatte der Absatz eine zweite Ziffer:

> § 225c Abs. 3 (alt): „Antragsberechtigt sind nur Aktionäre, die 1. a) vom Zeitpunkt der Beschlußfassung der Hauptversammlung der übertragenden Gesellschaft bis zur Antragstellung Aktionäre waren und b) nicht auf Zuzahlungen und zusätzliche Aktien gemäß § 225d verzichtet haben, und 2. entweder a) bei einer der beteiligten Gesellschaften, sei es auch nur gemeinsam, insgesamt jeweils über mindestens eins vom Hundert des Grundkapitals oder über Aktien im anteiligen Betrag von mindestens 70 000 Euro oder b) gemeinsam über alle Aktien verfügen, für die die Voraussetzungen gemäß Z 1 erfüllt sind.“

Die Z 2 war also eine Mindestbeteiligung für die Antragsberechtigung (ein Hundertstel des Grundkapitals oder 70 000 Euro Anteilsbetrag, gemeinsam gerechnet). Genau auf sie nahm § 228 Abs 1 Bezug.

## Fassungsgeschichte

* **Bis 31. 7. 2009** (`NOR12040545` für § 225c, RIS-Kopf: zuletzt geändert durch BGBl. Nr. 125/1998, gültig 1. 1. 1999 bis 31. 7. 2009; `NOR12038747` für § 228, RIS-Kopf: zuletzt geändert durch BGBl. Nr. 304/1996): § 225c Abs 3 hat Z 1 und Z 2 (Fassung vom 1. 1. 2005 gelesen); § 228 Abs 1 enthält den Satz „Antragsberechtigt sind nur Aktionäre, die auch gemäß § 225c Abs. 3 Z 2 antragsberechtigt wären.“ (Fassung vom 31. 7. 2009 gelesen).
* **1. 8. 2009 bis 9. 11. 2011** (`NOR40109374` für § 225c, `NOR40109387` für § 228, jeweils BGBl. I Nr. 71/2009): beide Stellen passen zusammen; der Verweis traf die Z 2.
* **Ab 10. 11. 2011** (`NOR40132743`, RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 98/2011): § 225c Abs 3 hat nur noch die Z 1; die Z 2 ist weg. § 228 hat in dieser Zeit keine Änderung (dieselbe Dokumentnummer `NOR40109387` von 1. 8. 2009 bis heute).
* **Ursprung des Fehlers:** belegt für den Zeitpunkt (10. 11. 2011, Neufassung des § 225c Abs 3 durch BGBl. I Nr. 98/2011 nach dem RIS-Kopf). Warum § 228 nicht mitgeändert wurde und ob die Mindestbeteiligung im Zusammenhang mit § 228 bewusst entfallen sollte, ist nicht belegt (Materialien nicht durchgesehen).

## Was ungereimt ist

§ 228 Abs 1 bindet die Antragsberechtigung der Aktionäre an § 225c Abs 3 Z 2, die Mindestbeteiligung. § 225c Abs 3 hat seit 10. November 2011 keine Z 2. Nach dem Zusammenhang gibt es mehrere Lesarten: Der Verweis geht ins Leere und die Mindestbeteiligung entfällt auch bei § 228; oder gemeint ist jetzt § 225c Abs 3 insgesamt (oder nur dessen Z 1). Welche Lesart gilt, ist nicht belegt und wird hier nicht entschieden. Sicher ist nur: Das Ziel „Z 2“ gibt es im geltenden Text nicht.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: nicht ausgewertet.

## Was das Modell tut

`AktG.Grundzuege` modelliert Grundkapital, Organe und Mehrheiten (§§ 1, 7, 8, 28a, 34, 70, 75, 84, 86, 90, 105, 121, 146 AktG), nicht die Verschmelzung nach §§ 225a ff. AktG. Das Modul ist das thematisch nächste, trägt die Stelle nicht. Das Modell ändert den Gesetzestext nicht. Issue #1011 (gefunden mit dem Verweis-Prüfwerkzeug, zweite Stichprobe zu #911, `reviews/2026-12-13-verweise-stichprobe.md`, Abschnitt 8.4 Nr. 20).
