# Review: Richtlinien R1 Teil 4 (agy-PR #1042, 14. 12. 2026)

28 neue Randzahlen aus UStR 2000 (6), KStR 2013 (4), RAE (4), GebR 2025 (5), UmgrStR 2002 (5) und LStR 2002 (4), damit 50 Stellen aus neun Richtlinien im Register. In 15 Modulköpfen steht ein Absatz „Verwaltungspraxis (Richtlinie, kein Gesetz)“ mit wörtlichem Zitat, Fassung, Abrufdatum und Verhältnis zum Gesetz. Das Gate kennt jetzt `GebR 2025` und `RAE`. An Lean-Definitionen, Sätzen und Beweisen ist nichts geändert (nur Kommentare). Das volle Gate lief grün, einschließlich `check_golden.sh` und Karten-Prüfung.

## Eigene Prüfung
* **Hashes:** Für alle 28 neuen Einträge habe ich den Hash aus dem gespeicherten Wortlaut neu gerechnet (`rz-text-v1`): alle stimmen, alle Wortlaute sind vollständig, Abrufdatum 14. 12. 2026.
* **Unabhängiger Neuabruf** der vier auffälligen Stellen bei der Findok (GebR 2025 Rz 440 und 1492, KStR 2013 Rz 1514, RAE Rz 291): Wortlaut und Kapitelfassung stimmen mit dem Register überein.
* **Gesetzesstand am RIS** für die behaupteten Abweichungen: § 22 Abs 1 KStG (23 % ab 2024), § 24 Abs 4 KStG (Anmerkung „Z 3 aufgehoben durch Art. 2 Z 1, BGBl. I Nr. 200/2023“), § 14 TP 6 Abs 1 GebG (21 Euro), § 33 TP 17 Abs 1 Z 1 GebG (5 vH, Z 2 und 3 je 2 vH), § 212 Abs 2 BAO (keine 750-Euro-Grenze mehr; in den Fassungen vom 1. 1. 2012 und vom 1. 1. 2018 steht „den Betrag von insgesamt 750 Euro übersteigen“; die Fassung von 2024 hat sie nicht): bestätigt. UStG § 6 Abs 1 Z 27 (Toleranz 10 %, nicht auf unterstellte Steuerpflicht abzustellen) bestätigt die Sätze zu UStR Rz 995 und 996.
* **Zitate in den Modulköpfen:** `tools/zitate.py` über alle 15 geänderten Module vor und nach dem PR: keine neu nicht gefundenen Zitate (Einbringung.lean sogar eines weniger, weil das neue Richtlinienzitat im Register steht).
* **Mutationstests:** (1) Register-Wortlaut von GebR 2025 Rz 440 verändert: `verify/test_richtlinien.py` schlägt fehl (Gate lehnt ab). (2) Zitat im Modulkopf (`14,30` zu `14,40`) verändert: `tools/zitate.py` meldet ein Zitat mehr nicht gefunden (6 statt 5), aber weder `check_sources.sh` noch `verify/richtlinien_gate.py` schlagen an. **Lücke:** Richtlinienzitate in Lean-Köpfen werden vom Gate nicht gegen das Register geprüft, nur ad hoc von `zitate.py`. Das war schon vorher so und ist nicht Teil dieses PR.

## Befunde
* Sieben Richtlinienstellen hinken dem Gesetz hinterher (KStR 2013 Rz 1514, 1563, 1567; GebR 2025 Rz 440 und 1492; RAE Rz 291) oder sind ein Grenzfall zur Unionsrechtsprechung (UStR 2000 Rz 1828). Dafür habe ich ein Sammel-Issue angelegt (siehe PLAN-Eintrag). Die Module rechnen nach dem Gesetz und führen die Richtlinie als Verwaltungspraxis mit „weicht ab“.
* Die vier RAE-Stellen gehören zu § 212 BAO (in `BAO/Saeumnis.lean` modelliert), nicht zu §§ 236, 237 (noch nicht modelliert); das sagt der PR selbst.

## Offen
Gate-Prüfung der Richtlinienzitate in Lean-Köpfen gegen das Register (Kandidat für ein Issue); Formatfrage „Richtlinie überholt“ gegenüber „Spannung“ (aus R3).
