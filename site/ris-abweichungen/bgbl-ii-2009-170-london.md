---
titel: Kaufkraftausgleichszulagen Juni 2009: London ohne Wert
fundstelle: [BGBl. II Nr. 170/2009](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2009_II_170/BGBLA_2009_II_170.pdfsig), ausgegeben am 8. Juni 2009
art: Wert fehlt im RIS-Text
ris: `NOR40105798` (Gesetzesnummer 20006303)
modul: AustrianLawLean/Gruppen/Kaufkraftzulagen.lean
kurz: Im RIS-Text steht „London“ ohne Hundertsatz direkt vor „Rio de Janeiro 5“; im Bundesgesetzblatt steht London 4.
---

## Text im RIS

> „… Dakar 20 London   Rio de Janeiro 5 …“

Zwischen „London“ und „Rio de Janeiro“ fehlt ein Wert. Wer den Text zeilenweise liest, erhält einen Ort „London Rio de Janeiro“
mit 5 und keinen Wert für London.

## Text im Bundesgesetzblatt

> „Dakar 20 London 4 Rio de Janeiro 5“

Für den Monat Juni 2009 gilt also in London ein Hundertsatz von 4.

## Was das Modell tut

Der Erzeuger (`tools/gruppen_formal.py`, `kaufkraft_verschmolzen`) erkennt den Namen „London Rio de Janeiro“ als aus zwei
bekannten Orten zusammengesetzt und nimmt die Tabelle dieser Verordnung nicht auf (`zeilen := none`, Meldung „offen“), statt
einen Wert zu raten.
