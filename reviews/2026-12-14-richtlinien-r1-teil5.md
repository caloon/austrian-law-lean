# Review: Richtlinien R1 Teil 5 (14. 12. 2026)

26 neue Randzahlen (Register jetzt 76 Stellen aus neun Richtlinien): EStR 2000 (6), KfzBStR 2021 (5), StiftR 2009 (4), VereinsR 2001 (4), LRL 2012 (3) und je eine aus GebR 2025, LStR 2002, UmgrStR 2002 und UStR 2000. 15 Modulköpfe haben einen Absatz „Verwaltungspraxis (Richtlinie, kein Gesetz)“. agy hat die Arbeit bei der Kontingentgrenze unfertig hinterlassen (13 Stellen im Register, aber nicht im Lean-Text); ein Sonnet-Agent hat die 13 Absätze fertiggeschrieben, kein Registereintrag musste entfallen. An Lean-Definitionen, Sätzen und Beweisen ist nichts geändert (nur Kommentare). Außerdem standen BAO § 41 und LVO §§ 1, 2, 8 nicht in `stand.json`; die vier Einträge sind ergänzt (Hashes über `ris.py stand --hash-nachtragen`). Das volle Gate lief grün, einschließlich `check_golden.sh` und Karten-Prüfung.

## Eigene Prüfung
* **Hashes:** Für alle 26 neuen Einträge den Hash aus dem Wortlaut neu gerechnet: alle stimmen, alle Wortlaute vollständig, Abrufdatum 14. 12. 2026.
* **Neuabruf bei der Findok** (GebR 2025 Rz 536, StiftR 2009 Rz 327, KfzBStR 2021 Rz 1419): Hash und Kapitelfassung stimmen mit dem Register überein.
* **Gesetzesstand am RIS** zu den überholten Stellen: § 14 TP 9 GebG (112 Euro für den gewöhnlichen Reisepass seit 1. 7. 2025, 75,90 Euro in der Fassung vom 1. 3. 2025), § 2 Abs 1 Z 9 KfzStG (heute „Elektrisch angetriebene Kraftfahrzeuge … 4 Kilowatt“), § 2 Abs 1 StiftEG (3,5 vH, 25 vH in den Ausnahmefällen), § 1 Abs 5 StiftEG (Bewertung nach dem Ersten Teil des BewG): bestätigt. § 11 Abs 6 UStG: der letzte Satz fehlt im Modell, siehe unten.
* **Zitate in den Modulköpfen:** Die Zahl der von `tools/zitate.py` nicht gefundenen Zitate ist gegenüber dem Stand vor dem PR unverändert (laut Agent; zwei historische Wortlaute sind bewusst als Paraphrase ohne Anführungszeichen geschrieben).

## Befunde
* **Überholte Richtlinienstellen (vier neue):** GebR 2025 Rz 536 (Reisedokumente, Beträge vor BGBl. I Nr. 20/2025), KfzBStR 2021 Rz 1419 (Befreiung nach CO2-Wert 0 g/km, seit 1. 4. 2025 anders gefasst), StiftR 2009 Rz 317 zweiter Satz (Dreifacher Einheitswert, seit 1. 1. 2012 nicht mehr im Gesetz) und StiftR 2009 Rz 327 (2,5 Prozent, seit 1. 1. 2026 3,5 vH). Sie sind im Modulkopf als „weicht ab (überholt)“ vermerkt und wie die sieben aus Teil 4 in Issue #1043 aufgenommen.
* **Modelllücke UStG § 11 Abs 6:** Issue #1045.
* **Gate-Lücke Richtlinienzitate in Lean-Köpfen:** Issue #1044 (bleibt offen).
