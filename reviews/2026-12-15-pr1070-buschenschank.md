# Review PR #1070 (Buschenschankgesetze von fünf Ländern, 15. 12. 2026)

`caterpillr` (vertrauter Committer) formalisiert Ausschankzeit, Dauer, Anmeldung und Untersagung nach den Buschenschankgesetzen von Wien (mit Verordnung zur Ausschankzeit), Niederösterreich, Burgenland, Steiermark und Kärnten: Module `WrBuG/Ausschank`, `NOeBuG/Ausschank`, `BgldBuG/Ausschank`, `StmkBuG/Ausschank`, `KtnBuG/Ausschank` und `Fragen/Buschenschank`; 1 262 Zeilen, 12 Dateien. Eigene Berichte des Autors liegen bei (`reviews/2026-12-14-buschenschank-fuenf-laender*.md`).

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`; Konflikte in `stand.json` (Dreiwege-Merge, 4 923 Normen) und `AustrianLawLean.lean` gelöst).
* **Gesetzestext am RIS** (Abfrage am 15. 12. 2026 über `tools/ris.py --land`): Wien § 7 (tägliche Ausschankzeit durch Verordnung) und § 11 (Anmeldung drei Wochen vorher, Untersagung binnen zwei Wochen), NÖ § 8 (zwei Wochen) und § 9 (Untersagung binnen einer Woche), Burgenland § 8 (zwei Wochen), Steiermark § 3 (Untersagung binnen vier Wochen) stimmen mit den Fristen der Module überein. Kärnten: die Frist von vier Wochen steht im Modul, die genaue Paragraphenabfrage habe ich nicht wiederholt.
* **Mutationstests auf Kopien** (5, alle abgelehnt): Wien Anmeldefrist 20 statt 21 Tage, NÖ Untersagungsfrist 8 statt 7 Tage, Steiermark 27 statt 28, Kärnten 29 statt 28, Burgenland Anmeldefrist 15 statt 14.
* **Nicht geprüft:** Zeitfenster (Uhrzeiten) und Dauer am Stück Satz für Satz am RIS, die Fragen-Datei, die Lesarten (Fristzählung nach § 32 Abs 2 AVG, Endpunkte der Zeitfenster eingeschlossen).

## Grenzen
* Die Lesarten des Autors (Fristende nach § 32 Abs 2 AVG unter der Annahme eines Werktags, § 33 Abs 2 AVG nicht modelliert; Endpunkte der Zeitfenster) sind im Modul gekennzeichnet und nicht entschieden. Zu den modellierten Bestimmungen fand der Autor keine auslegende Entscheidung eines Höchstgerichts; ich habe das nicht nachgeprüft.
