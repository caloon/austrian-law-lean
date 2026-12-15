# Review PR #1073 (Kriegsopferversorgungsgesetz, Opferfürsorgegesetz, Heimopferrentengesetz, 15. 12. 2026)

`caterpillr` (vertrauter Committer) formalisiert drei Sozialentschädigungsgesetze: das Kriegsopferversorgungsgesetz 1957 (`KOVG/Anspruch`, `KOVG/Minderung`, `KOVG/Rente`), das Opferfürsorgegesetz (`OFG/Anspruch`, `OFG/Leistungen`) und das Heimopferrentengesetz (`HOG/Anspruch`, `HOG/Rente`), dazu `Fragen/Kriegsopfer` und `Fragen/Heimopfer`. 2 074 Zeilen, 18 Dateien. Eigene Berichte des Autors liegen bei (`reviews/2026-12-14-*`).

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`; Konflikt in `stand.json` per Dreiwege-Merge gelöst, `site/build.py` und `site/befunde.md` ohne Konflikt).
* **Gesetzestext am RIS** (Abfrage am 15. 12. 2026 mit `tools/ris.py`): KOVG § 11 Abs 1 (Hundertsätze 10/20/30/40/50/60 und 80 aus 80, Stufen 20 bis 80 vH) und Abs 2 (Erhöhung ab dem Ersten des Monats nach dem 60. Lebensjahr bei Männern, dem 55. bei Frauen); OFG § 11 Abs 2 (Opferrente in Höhe der KOVG-Grundrente, Vermutung von 30 vH ab dem vollendeten 75. Lebensjahr); HOG § 2 Abs 1 und 2 (300 Euro, Rundung auf volle 10 Cent) stimmen mit den Modulen überein. Die Euro-Beträge des KOVG nennt das Modell nicht (nur die Hundertsätze), der HOG-Betrag ist als Stand 2017 gekennzeichnet; die jährliche Anpassung ist kein Wert im Modell.
* **Mutationstests auf Kopien** (4, alle abgelehnt): Hundertsatz 70 statt 80 bei Stufe 80 (2 Fehler), Altersgrenze 76 statt 75 für die Vermutung (2 Fehler), Grundbetrag 30010 statt 30000 Cent (3 Fehler), Altersgrenze 56 statt 55 für Frauen (1 Fehler).
* **Nicht geprüft:** die übrigen Paragraphen (KOVG §§ 1 bis 10, Minderung, OFG § 1 bis 4, HOG § 1 und 3 ff.) Satz für Satz am RIS, die Fragen-Dateien und die Lesarten des Autors.

## Grenzen
* Die Lesart zum Lebensalter (mit Ablauf des Tages vor dem Geburtstag vollendet, nach der Konvention des Repositoriums; Erhöhung ab dem Ersten des Folgemonats) ist im Modul gekennzeichnet und nicht entschieden. Rechtsprechung habe ich nicht nachgeprüft.
