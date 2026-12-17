---
titel: A 12 Anschlußstelle Zirl/Ost (1990): im Kurztitel „Keniaten in Tirol“ statt „Kematen in Tirol“
fundstelle: [BGBl. Nr. 757/1990](https://www.ris.bka.gv.at/Dokumente/BgblPdf/1990_757_0/1990_757_0.pdf), ausgegeben am 14. Dezember 1990
art: Schreibfehler im Kurztitel (steht so schon im Inhaltsverzeichnis des Stücks)
ris: Gesetzesnummer 10012009
modul: tools/gesetzesgruppen.py
kurz: Der Titel im RIS nennt die Gemeinde „Keniaten in Tirol“; die Verordnung selbst schreibt „Kematen in Tirol“.
---

## Text im RIS

Kurztitel und Titel: „Bestimmung des Straßenverlaufes der A 12 Inntal Autobahn – Anschlußstelle Zirl/Ost-Auffahrt Kematen im
Bereich der Gemeinde Keniaten in Tirol“. Der Langtitel im Text der Verordnung und der Text selbst schreiben „Kematen in Tirol“
(Abfrage im RIS am 17. 12. 2026).

## Text im Bundesgesetzblatt

Das Stück (294. Stück, ausgegeben am 14. Dezember 1990) führt die Verordnung im Inhaltsverzeichnis auf der ersten Seite als
„757. Verordnung: Bestimmung des Straßenverlaufes der A 12 Inntal Autobahn — Anschlußstelle Zirl/Ost-Auffahrt Kematen im Bereich
der Gemeinde Keniaten in Tirol“. Die Verordnung selbst, auf dem PDF im Stück, trägt die Überschrift „… Auffahrt Kematen im Bereich
der Gemeinde Kematen in Tirol“ und bestimmt im Text den Straßenverlauf „im Bereich der Gemeinde Kematen in Tirol“; die Auflage der
Planunterlagen nennt ebenfalls „der Gemeinde Kematen in Tirol“.

Der Fehler liegt also schon im Inhaltsverzeichnis des Stücks, nicht erst im RIS: Das RIS hat den Titel von dort übernommen. Die
Überschrift der Verordnung und ihr Text schreiben die Gemeinde richtig. Die Gemeinde heißt Kematen in Tirol (Bezirk Innsbruck-Land).

## Was das Modell tut

Die Gruppe [Bestimmungen des Straßenverlaufs](../gesetze/gruppen/strassenverlauf.html) nimmt die Verordnung wegen ihres Titels auf
und liest die Gemeinden aus dem Titel. `tools/gesetzesgruppen.py` führt „Keniaten in Tirol“ in ihrer Tabelle der Titelabweichungen
und ordnet den Ort der Gemeinde Kematen in Tirol zu. Der Titel bleibt unverändert; die Gruppenseite nennt beide Schreibweisen
und begründet die Zuordnung unter „Orte mit besonderer Zuordnung“.
