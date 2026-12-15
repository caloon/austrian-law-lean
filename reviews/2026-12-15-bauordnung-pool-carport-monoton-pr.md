# Zweite semantische Prüfung: `SchwimmbeckenCarportMonoton` und zwei Fragen in `Fragen/Bauen`

Prüfer: Claude-Subagent (Gemini nicht verfügbar für diese Prüfung: Gemini sieht nur die geänderten Dateien, nicht die
neun Querschnitte, gegen die die Länderaussagen zu prüfen sind). Geprüft gegen `WrBO`, `NOeBO`, `OoeBauO`,
`SbgBauPolG`, `StmkBauG`, `TBO`, `VbgBauG`, `KBO`, `BgldBauG` (jeweils `Querschnitt.lean`),
`Bauordnung/GartenhausMonoton.lean` und `Bauordnung.lean`; Sätze und Beispiele von Hand gegen `verfahren` nachgerechnet.

Gesamtbild: Kein Fund der Klassen 1 und 2. Alle Länderaussagen, Grenzwerte (Wien 60 m³, Oberösterreich 1,50 m,
Kärnten 40 m² und 3,50 m) und die Steiermark-Gegenbeispiele stimmen mit den Definitionen überein.

## Funde und Erledigung

| Nr | Klasse | Fund | Erledigung |
|----|--------|------|------------|
| 1 | 3 | Kopf, Befund „Carport“: Vorarlberg liefere für jeden Carport `none`, widerspricht dem Zusatz „bei Verstoß: Bewilligung“ | Kopf: nur Niederösterreich und Salzburg für jeden Carport `none`, Vorarlberg getrennt genannt |
| 2 | 3 | `laender_ohne_groessenabhaengigkeit`, Docstring: Vorarlberg „für keinen Carport“ eine Antwort | Docstring: nur Salzburg und Niederösterreich; Vorarlberg im Rest des Satzes unverändert |
| 3 | 4 | `steiermark_carport_ohne_abstand_offen` (Frage): Prämisse „mitteilungspflichtig“ ohne Abstandsflächen, Annahmen fehlen, Antwort „Nein“ gemischt mit „Offen“ | Prämisse „bei eingehaltenen Abstandsflächen“, Annahmen (Hausgarten, 2,50 m, keine Schutzzone) genannt, Antwort „Offen“ |
| 4 | 4 | `GartenhausMonoton`, „Nicht modelliert“: Schwimmbecken/Carport „nicht untersucht“ überholt | Nicht geändert: das Modul bleibt unberührt (kleine Beitragsgröße, keine bestehende Datei ändern); der Verweis steht im neuen Modul |
| 5 | 4 | Frage 1: Annahme allgemeiner als genannt, Rang von `none` nicht erwähnt | Kein Mangel; Lesart und Salzburg/Tirol sind genannt |
