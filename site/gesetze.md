# Gesetze

*Inoffiziell, keine Rechtsauskunft (siehe [Haftungsausschluss](index.html#haftungsausschluss)).*

Diese Seite zeigt, **welche Paragraphen eines Gesetzes das Projekt erfasst hat**, und zwar Paragraph für Paragraph. Oben
stehen die Gesetze, die das Projekt besonders breit abdecken will, mit Anteil im Modell; ein Klick führt zur Gliederung
des Gesetzes mit Anteilsbalken und von dort zu den Tabellen aller Paragraphen mit Überschrift, Status und Lean-Modul.
Darunter stehen die 40 Gesetze mit den meisten erfassten Dokumenten und der Link zur [Übersicht aller Gesetze im Modell nach Sachgebieten](gesetze/alle.html).

Sehr viele kleine Vorschriften derselben Art (etwa rund 240 Verordnungen, die je eine Notarstelle errichten) stehen gesammelt auf
eigenen Seiten: [Gruppen kleiner Gesetze und Verordnungen](gesetze/gruppen.html), je Gruppe eine Tabelle, bei räumlichem Bezug mit
Österreich-Karte ([Notarstellen](gesetze/gruppen/notare.html), [Gemeindewappen in Niederösterreich](gesetze/gruppen/gemeindewappen-noe.html)).

<!-- GESETZE_KARTEN -->

## Die Top 40

<!-- GESETZE_TABELLE -->

## Wie gezählt wird

* Gezählt wird jedes **geltende Dokument des [RIS](https://www.ris.bka.gv.at)** (Paragraph, Artikel, Anlage; das Kopfdokument
  „§ 0“ mit dem Titel des Gesetzes zählt mit), genau wie auf der [Karte](karte.html).
* **Erfasst** heißt: Der Paragraph steht in [`stand.json`](stand.json) mit Hash, und mindestens ein Lean-Modul zitiert ihn
  (Wortlaut am RIS-Text geprüft). **Nicht erfasst** ist alles andere.
* Ob zu einem erfassten Paragraphen eine Definition oder ein Satz im Modell steht („modelliert“), lässt sich aus den Daten
  nicht sauber feststellen und wird darum nicht behauptet; das verlinkte Modul zeigt es. Neben dem Modul steht, ob
  Fälle, Fragen, Prüfungen oder Befunde den Paragraphen zitieren.
* Überschriften und Gliederung der Gesetze stammen aus den RIS-Dokumenten selbst (`tools/gesetze_gliederung.py`, einmal
  abgeholt und im Repository abgelegt). Die Zahl zeigt **Umfang, nicht Qualität**: Ein erfasster Paragraph ist ein Versuch
  mit Beweisen im Modell und kein geprüftes Recht.
