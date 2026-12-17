---
titel: A 1 Anschlußstelle Schwarzenbergkaserne (1993): im Kurztitel „Wels-Siezenheim“ statt „Wals-Siezenheim“
fundstelle: [BGBl. Nr. 593/1993](https://www.ris.bka.gv.at/Dokumente/BgblPdf/1993_593_0/1993_593_0.pdf), ausgegeben am 26. August 1993
art: Schreibfehler im Kurztitel (steht so schon im Inhaltsverzeichnis des Stücks)
ris: Gesetzesnummer 10012216
modul: tools/gesetzesgruppen.py
kurz: Der Titel im RIS nennt die Gemeinde „Wels-Siezenheim“; die Verordnung selbst schreibt „Wals-Siezenheim“ (Salzburg).
---

## Text im RIS

Kurztitel und Titel: „Bestimmung des Straßenverlaufes der A 1 West Autobahn – Anschlußstelle Schwarzenbergkaserne im Bereich
der Gemeinden Salzburg und Wels-Siezenheim“. Der Langtitel im Text der Verordnung und der Text selbst schreiben dagegen
„Wals-Siezenheim“ (Abfrage im RIS am 17. 12. 2026).

## Text im Bundesgesetzblatt

Das Stück (216. Stück, ausgegeben am 26. August 1993) führt die Verordnung im Inhaltsverzeichnis auf der ersten Seite als
„593. Verordnung: Bestimmung des Straßenverlaufes der A 1 West Autobahn — Anschlußstelle Schwarzenbergkaserne im Bereich der
Gemeinden Salzburg und Wels-Siezenheim“. Die Verordnung selbst, auf dem PDF im Stück, schreibt in der Überschrift
„… im Bereich der Gemeinden Salzburg und Wals-Siezenheim“ und im Text „Die Anschlußstelle Schwarzenbergkaserne der A 1 West Autobahn wird im
Bereich der Gemeinden Salzburg und Wals-Siezenheim wie folgt bestimmt“; auch die Auflage der Planunterlagen nennt „die Gemeinden Salzburg
und Wals-Siezenheim“.

Der Fehler liegt also schon im Inhaltsverzeichnis des Stücks, nicht erst im RIS: Das RIS hat den Titel von dort übernommen. Die
Überschrift der Verordnung und ihr Text, die Teil der Kundmachung sind, schreiben die Gemeinde richtig. Die Gemeinde heißt
Wals-Siezenheim (Salzburg-Umgebung).

## Was das Modell tut

Die Gruppe [Bestimmungen des Straßenverlaufs](../gesetze/gruppen/strassenverlauf.html) nimmt die Verordnung wegen ihres Titels auf
und liest die Gemeinden aus dem Titel. `tools/gesetzesgruppen.py` führt „Wels-Siezenheim“ in ihrer Tabelle der Titelabweichungen
und ordnet den Ort der Gemeinde Wals-Siezenheim zu. Der Titel bleibt unverändert; die Gruppenseite nennt beide Schreibweisen
und begründet die Zuordnung unter „Orte mit besonderer Zuordnung“.
