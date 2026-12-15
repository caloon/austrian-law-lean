# Review PR #1074 (Grundverkehrsgesetze und Wohnbauförderungsgesetze von sechs Ländern, 15. 12. 2026)

`caterpillr` (vertrauter Committer) formalisiert die Genehmigungspflicht nach den Grundverkehrsgesetzen von Oberösterreich, Burgenland, Niederösterreich und Kärnten (`OoeGVG/Genehmigung`, `BglGVG/Genehmigung`, `NoeGVG/Genehmigung`, `KGVG/Genehmigung`, `Fragen/Grundverkehr4`) sowie die Fördervoraussetzungen nach den Wohnbauförderungsgesetzen der Steiermark, Oberösterreichs und des Burgenlandes (`StmkWFG/Foerderungswerber`, `OoeWBFG/Foerderungswerber`, `BgldWFG/Grundsaetze`, `Fragen/WohnbaufoerderungLaender`). 3 298 Zeilen, 19 Dateien. Eigene Berichte des Autors liegen bei (`reviews/2026-12-14-*`, `reviews/2026-12-15-grundverkehr-wohnbau-*`).

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`; der Merge lief ohne Konflikt, `stand.json` wurde automatisch zusammengeführt).
* **Gesetzestext am RIS** (Abfrage am 15. 12. 2026 mit `tools/ris.py --land`): Oö. Grundverkehrsgesetz 1994 § 4 Abs 1 lit e (nicht mehr als 1.000 m² innerhalb von zehn Jahren, angrenzend, Ausnahme nicht bereits von einem anderen Miteigentümer genutzt) und Burgenländisches Wohnbauförderungsgesetz 2018 § 4 Abs 1 Z 5 und 6 (Eigenmittel zumindest 10 % der Gesamtbaukosten, höchstens zwei laufende Förderungsdarlehen pro Wohneinheit mit den Ausnahmen) stimmen mit Zitaten und Zahlen der Module überein.
* **Mutationstests auf Kopien** (3, alle abgelehnt): Eigenmittelgrenze `<` statt `≤` (2 Fehler), drei statt zwei Förderungsdarlehen (3 Fehler), Flächengrenze 1.001 statt 1.000 m² (2 Fehler).
* **Nicht geprüft:** die übrigen Paragraphen Satz für Satz am RIS (Grundverkehr Burgenland, Niederösterreich, Kärnten; Wohnbauförderung Steiermark und Oberösterreich), die Fragen-Dateien und die Lesarten des Autors. Rechtsprechung habe ich nicht nachgeprüft; das Burgenland-Modul nennt keine einschlägige Entscheidung.

## Grenzen
* Die Lesart „das neue Darlehen wird zu den bestehenden gezählt“ (Burgenland, Z 6) ist im Modul gekennzeichnet und nicht entschieden; die Gegenlesart zählt nur die Darlehen vor der Förderung.
