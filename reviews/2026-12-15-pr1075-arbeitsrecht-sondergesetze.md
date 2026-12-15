# Review PR #1075 (Hausbesorgergesetz, Heimarbeitsgesetz 1960, Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957, 15. 12. 2026)

`caterpillr` (vertrauter Committer) formalisiert drei Arbeitsrecht-Sondergesetze: das Hausbesorgergesetz (`HbG/Geltung`, `HbG/Entgelt`, `HbG/Beendigung`), das Heimarbeitsgesetz 1960 (`HeimarbG/Entgelt`, `HeimarbG/Pflichten`, `HeimarbG/Urlaub`) und das Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (`BSchEG/Anspruch`, `BSchEG/Hoehe`), dazu `Faelle/Heimarbeit`, `Faelle/Schlechtwetter` und `Fragen/Hausbesorger`, `Fragen/Heimarbeit`, `Fragen/Schlechtwetter`. 4 320 Zeilen, 24 Dateien. Eigene Berichte des Autors liegen bei.

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`; Konflikte in `stand.json` (Dreiwege-Merge) und `AustrianLawLean.lean` gelöst, `site/build.py` und `site/module.md` ohne Konflikt).
* **Gesetzestext am RIS** (Abfrage am 15. 12. 2026 mit `tools/ris.py`): BSchEG § 4 Abs 3 (höchstens 320 ausfallende Arbeitsstunden vom 1. November bis 31. Oktober, im Modul 640 Halbstunden) und § 6 Abs 1 (60 vH des Lohnes); HeimarbG § 20 Abs 3 (zweieinhalb Werktage je Monat, nach mehr als 300 Monaten drei Werktage, im Modul 5 oder 6 halbe Werktage) und § 15 (Beschränkung der Vergabe von Heimarbeit an Beschäftigte) stimmen mit den Modulen überein. Die Entschädigung im Modul rechnet in 30 Cent-Einheiten je 0,5 Stunden, sie folgt aus den 60 vH und der Halbstunden-Einheit.
* **Mutationstests auf Kopien** (3, alle abgelehnt): Höchstgrenze 641 statt 640 Halbstunden (1 Fehler), Erhöhung des Urlaubsausmaßes schon bei 300 statt mehr als 300 Monaten (5 Fehler), Entschädigungsfaktor 31 statt 30 (5 Fehler).
* **Nicht geprüft:** die übrigen Paragraphen Satz für Satz am RIS (Hausbesorgergesetz, BSchEG §§ 8, 10, 12, HeimarbG §§ 20a ff.), die Fälle- und Fragen-Dateien und die Lesarten des Autors. Rechtsprechung habe ich nicht nachgeprüft; das BSchEG-Modul nennt zu Höhe, Rückerstattung und Beitrag keine Entscheidung.

## Grenzen
* Die Lesarten zur Rundung und zu Teilen angefangener Stunden sowie zur Zusammenrechnung von Unterbrechungen beim Heimarbeitsurlaub sind in den Modulen gekennzeichnet und nicht entschieden.
