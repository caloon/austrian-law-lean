# Review PR #1076 (Campingplatzgesetze von Niederösterreich, Kärnten und Salzburg, 15. 12. 2026)

`caterpillr` (vertrauter Committer) formalisiert Anzeige, Ausstattung, Bewilligung, Begriff und Mobilheime nach dem NÖ Campingplatzgesetz 1999 (`NOeCPG/Errichtung`, `NOeCPG/Ausstattung`), dem Kärntner Campingplatzgesetz (`KtnCPG/Bewilligung`) und dem Salzburger Campingplatzgesetz (`SbgCampG/Begriff`, `SbgCampG/Stellplatz`), dazu `Fragen/Campingplatz`. 1 262 Zeilen, 13 Dateien. Eigene Berichte des Autors liegen bei.

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`; Konflikte in `stand.json` (Dreiwege-Merge), `AustrianLawLean.lean`, `site/befunde.md` und `site/build.py` gelöst, in `site/build.py` von Hand: die Ergänzungen von #1075 und #1076 stehen je einmal in den Listen).
* **Gesetzestext am RIS** (Abfrage am 15. 12. 2026 mit `tools/ris.py --land`): NÖ CPG 1999 § 3 Abs 1 (Anzeige mindestens 6 Wochen vorher, im Modul 42 Tage); S.CampG § 7b Abs 3 (höchstens 45 m² je Stellplatz) und § 7c Abs 1 bis 3 (Mobilheime auf höchstens 30 % der Stellplätze, höchstens 60 m² je Stellplatz); K-CPG § 1 Abs 1 (Bewilligung bei mehr als zehn Campinggästen), § 10 (zwei Jahre, höchstens zwei Verlängerungen um je zwei Jahre) und § 14 (Überprüfung mindestens alle fünf Jahre) stimmen mit den Zahlen der Module überein.
* **Mutationstests auf Kopien** (3, alle abgelehnt): Anzeigefrist 43 statt 42 Tage (2 Fehler), Zeltfläche 46 statt 45 m² (1 Fehler), Bewilligungspflicht schon ab zehn statt mehr als zehn Gästen (1 Fehler).
* **Nicht geprüft:** die übrigen Paragraphen Satz für Satz am RIS (NÖ CPG § 5 Abs 3, § 7 Abs 2 und Strafrahmen, Kärntner und Salzburger Strafrahmen, Salzburg § 5 Abs 2 Z 4), die Fragen-Datei und die Lesarten des Autors. Rechtsprechung habe ich nicht nachgeprüft; der Autor nennt keine einschlägige Entscheidung zu den modellierten Paragraphen.

## Grenzen
* Die Umrechnung von Wochen in Tage und die Zählung der Fristen sind Lesarten des Autors, im Modul gekennzeichnet und nicht entschieden.
