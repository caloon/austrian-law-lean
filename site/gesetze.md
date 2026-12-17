# Gesetze

*Inoffiziell, keine Rechtsauskunft (siehe [Haftungsausschluss](index.html#haftungsausschluss)).*

Diese Seite zeigt, **welche Paragraphen eines Gesetzes das Projekt erfasst hat**, und zwar Paragraph für Paragraph. Die Tabelle unten
nennt die 40 Gesetze mit den meisten erfassten Dokumenten und ihren Anteil im Modell; ein Klick auf das Kürzel führt, wo es eine gibt,
zur Seite des Gesetzes mit der Gliederung und den Anteilen und von dort zu den Tabellen aller Paragraphen mit Überschrift, Status und
Lean-Modul. Dazu der Link zur [Übersicht aller Gesetze im Modell nach Sachgebieten](gesetze/alle.html); [was die Zahlen heißen](#wie-gezahlt-wird), steht darunter.

Sehr viele kleine Vorschriften derselben Art (etwa rund 240 Verordnungen, die je eine Notarstelle errichten) stehen gesammelt auf
eigenen Seiten: [Gruppen kleiner Gesetze und Verordnungen](gesetze/gruppen.html), je Gruppe eine Tabelle, bei räumlichem Bezug mit
Österreich-Karte ([Notarstellen](gesetze/gruppen/notare.html), [Gemeindewappen in Niederösterreich](gesetze/gruppen/gemeindewappen-noe.html)).

## Die Top 40

<!-- GESETZE_TABELLE -->

## Wie gezählt wird

* Gezählt wird jedes **geltende Dokument des [RIS](https://www.ris.bka.gv.at)** (Paragraph, Artikel, Anlage; das Kopfdokument
  „§ 0“ mit dem Titel des Gesetzes zählt mit), genau wie auf der [Karte](karte.html).
* **Erfasst** heißt: Der Paragraph steht in [`stand.json`](stand.json) mit Hash, und mindestens ein Lean-Modul zitiert ihn
  (Wortlaut am RIS-Text geprüft). **Nicht erfasst** ist alles andere.
* Auf den Seiten der Paragraphen zeigt ein **grüner Punkt**, dass der Paragraph erfasst ist: im Modell zitiert, Wortlaut am RIS-Text geprüft.
  Das garantiert keinen Satz im Modell. **Formalisiert** (im Tooltip des Punkts) heißt mehr: Mindestens eine Stelle des Paragraphen
  (Absatz, Satz) ist in einem Lean-Modul mit `@key` einer Definition oder einem Satz zugeordnet (`tools/stellen.py`); die Zuordnung ist
  freiwillig, ihr Fehlen heißt nicht, dass nichts modelliert ist. Ein **grün umrandeter Punkt** ist ein erfasster, aber nicht
  formalisierter Paragraph: seine Stellen stehen nur mit `@nicht-modelliert` (nur zitiert, Normgeschichte, bewusst nicht), er ist außer Kraft
  oder es gibt statt eines Normtexts nur einen Vermerk. Ein **grauer Punkt** ist unklar: Module nennen den Paragraphen, aber es ist kein
  Hash des Normtexts gespeichert (etwa weil eine künftige Fassung angekündigt ist, dann steht das im Tooltip). Kein Punkt heißt nicht erfasst.
  Das verlinkte Modul zeigt, was genau im Modell steht. Neben dem Modul stehen die Fälle, Fragen, Prüfungen und Befunde, die den Paragraphen
  zitieren, als Links.
* Überschriften und Gliederung der Gesetze stammen aus den RIS-Dokumenten selbst (`tools/gesetze_gliederung.py`, einmal
  abgeholt und im Repository abgelegt). Die Zahl zeigt **Umfang, nicht Qualität**: Ein erfasster Paragraph ist ein Versuch
  mit Beweisen im Modell und kein geprüftes Recht.
