---
titel: B 1 Wiener Straße (2002): im Kurztitel „Prinzendorf“ statt „Prinzersdorf“
fundstelle: [BGBl. II Nr. 73/2002](https://www.ris.bka.gv.at/Dokumente/BgblPdf/2002_73_2/2002_73_2.pdf), ausgegeben am 15. Februar 2002
art: Schreibfehler im Kurztitel (steht so schon im Inhaltsverzeichnis des Stücks)
ris: Gesetzesnummer 20001810
modul: tools/gesetzesgruppen.py
kurz: Der Titel im RIS nennt die Gemeinde „Prinzendorf“; die Verordnung selbst schreibt „Prinzersdorf“ (Niederösterreich, Bezirk St. Pölten).
---

## Text im RIS

Kurztitel und Titel: „Bestimmung des Straßenverlaufes der B 1 Wiener Straße im Bereich der Gemeinden Gerersdorf, Hafnerbach,
Markersdorf-Haindorf und Prinzendorf“. Der Langtitel im Text der Verordnung und der Text selbst schreiben „Prinzersdorf“
(Abfrage im RIS am 17. 12. 2026).

## Text im Bundesgesetzblatt

Das Stück (Teil II, ausgegeben am 15. Februar 2002) führt die Verordnung zu Beginn der Seite auf als „73. Verordnung: Bestimmung
des Straßenverlaufes der B 1 Wiener Straße im Bereich der Gemeinden Gerersdorf, Hafnerbach, Markersdorf-Haindorf und Prinzendorf“.
Die Verordnung selbst trägt die Überschrift „… betreffend die Bestimmung des Straßenverlaufes der B 1 Wiener Straße im Bereich der
Gemeinden Gerersdorf, Hafnerbach, Markersdorf-Haindorf und Prinzersdorf“ und schreibt im Text „… im Zuge der Umfahrung von
Prinzersdorf …“ und „… bei den Gemeinden Gerersdorf, Hafnerbach, Markersdorf-Haindorf und Prinzersdorf aufliegenden Planunterlagen“.

Der Fehler liegt also schon in der Inhaltsangabe des Stücks, nicht erst im RIS: Das RIS hat den Titel von dort übernommen. Die
Überschrift der Verordnung und ihr Text schreiben die Gemeinde richtig. Die Gemeinde heißt Prinzersdorf (an der B 1 bei Hafnerbach,
Bezirk St. Pölten); die Gemeinde „Prinzendorf an der Zaya“ im Weinviertel ist nicht gemeint.

## Was das Modell tut

Die Gruppe [Bestimmungen des Straßenverlaufs](../gesetze/gruppen/strassenverlauf.html) nimmt die Verordnung wegen ihres Titels auf
und liest die Gemeinden aus dem Titel. `tools/gesetzesgruppen.py` führt „Prinzendorf“ in ihrer Tabelle der Titelabweichungen
und ordnet den Ort der Gemeinde Prinzersdorf zu (die anderen Gemeinden im Titel liegen in der Nähe, „Prinzendorf an der Zaya“
100 km entfernt). Der Titel bleibt unverändert; die Gruppenseite nennt beide Schreibweisen und begründet die Zuordnung unter
„Orte mit besonderer Zuordnung“.
