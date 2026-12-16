---
titel: Kaufkraftausgleichszulagen Juni 2014: Kurztitel im RIS nennt Mai
fundstelle: [BGBl. II Nr. 124/2014](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2014_II_124/BGBLA_2014_II_124.pdfsig), ausgegeben am 4. Juni 2014
art: Falscher Monat im Kurztitel
ris: `NOR40162554` (Gesetzesnummer 20008853)
modul: AustrianLawLean/Gruppen/Kaufkraftzulagen.lean
kurz: Der Kurztitel im RIS lautet „… Kaufkraftausgleichszulagen - Mai 2014“, die Verordnung setzt die Hundertsätze aber „für den Monat Juni 2014“ fest.
---

## Text im RIS

Kurztitel: „Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen - Mai 2014“.
Der Text der Verordnung (`NOR40162554`) sagt dagegen „für den Monat Juni 2014“.

## Text im Bundesgesetzblatt

Der Titel im Bundesgesetzblatt nennt keinen Monat („Festsetzung von Hundertsätzen für die Bemessung von
Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und Vertragsbedienstete des Bundes“). Der Wortlaut nennt
„für den Monat Juni 2014“; ausgegeben wurde die Verordnung am 4. Juni 2014. Den Kurztitel mit Monat vergibt die RIS-Redaktion.
Die Verordnung für Mai 2014 ist eine andere.

## Was das Modell tut

Das Modell liest den Monat aus dem Wortlaut (`monat`) und den aus dem Kurztitel (`titelMonat`) getrennt. Der Satz
`titel_weicht_nur_einmal_ab` in `Gruppen/KaufkraftzulagenPruefung` zeigt, dass beide nur bei dieser Verordnung auseinandergehen.
