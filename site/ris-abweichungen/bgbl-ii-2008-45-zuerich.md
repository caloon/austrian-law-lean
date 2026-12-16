---
titel: Kaufkraftausgleichszulagen Februar 2008: Zürich ohne Wert, „Ammam“ und „Rio de Janeira“
fundstelle: [BGBl. II Nr. 45/2008](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2008_II_45/BGBLA_2008_II_45.pdfsig), ausgegeben am 4. Februar 2008
art: Wert fehlt im RIS-Text, Tippfehler in Ortsnamen
ris: `NOR40095413` (Gesetzesnummer 20005658)
modul: AustrianLawLean/Gruppen/Kaufkraftzulagen.lean
kurz: Im RIS-Text endet die Tabelle bei „Zürich“ ohne Hundertsatz; im Bundesgesetzblatt steht Zürich 18. Dazu „Ammam“ statt Amman und „Rio de Janeira“ statt Rio de Janeiro.
---

## Text im RIS

Die Verordnung setzt die Hundertsätze für den Monat Februar 2008 fest. Der Text im RIS (`NOR40095413`) endet so:

> „… Washington - Wilna - Yverdon-les-Bains 16 Zürich“

Nach „Zürich“ folgt kein Wert. Weiter oben steht „Algier - Ammam - Ankara 10“ und „Rio de Janeira 7“.

## Text im Bundesgesetzblatt

Im authentischen Bundesgesetzblatt ist die Tabelle als Bild gesetzt. Dort stehen **Zürich 18**, **Amman -** und
**Rio de Janeiro 7**. Die übrigen 129 Werte der Tabelle stimmen mit dem RIS-Text überein; im Folgemonat (BGBl. II Nr. 76/2008)
steht Zürich ebenfalls bei 18.

## Was das Modell tut

Der Erzeuger (`tools/gruppen_formal.py`) übernimmt die Zeile „Zürich“ als Ort ohne Wert. Der Satz
`wert_je_ort_im_ris_text` in `Gruppen/KaufkraftzulagenPruefung` zeigt, dass genau diese Verordnung im RIS-Text einen Ort ohne
Wert hat. Die Ortsnamen übernimmt das Modell so, wie sie im RIS stehen; dieselben Tippfehler „Ammam“ und „Rio de Janeira“
stehen auch im RIS-Text von BGBl. II Nr. 85/2008.
