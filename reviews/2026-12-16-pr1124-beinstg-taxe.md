# Review PR #1124: BEinstG Ausgleichstaxe, Aussagen für jede Betriebsgröße

Inoffiziell, keine Rechtsauskunft. Review am 16. 12. 2026: ein Review-Agent (Claude Sonnet 5.5) hat gelesen und gerechnet,
Claude Opus 5.5 hat die Fixes geschrieben.

## Ergebnis
Keine Befunde der Klassen 1 und 2.
- Zitate aus § 1, § 4, § 5 und § 9 BEinstG frisch gegen das RIS geprüft (Stand 16. 12. 2026); sie sind wörtlich, `zitate.py` OK.
- Beträge 2024 bis 2027 stimmen.
- Die Stufengrenzen (99/100, 399/400) sind mit ≥ modelliert.
- Die Beispielzahlen und die Ungleichungen des Hauptsatzes an den Stufengrenzen sind für alle vier Jahre nachgerechnet.

## Befunde der Klasse 3 und Erledigung
| Nr | Befund | Erledigung |
|---|---|---|
| 1 | Prüfdatum; 2027 steht inzwischen in den Anmerkungen zu § 9 Abs 2 | Kopf von `TaxeAllaussagen` ergänzt; die veraltete Aussage im Basismodul, die Modultabelle („2024 bis 2027“) und die `notiz` in `stand/BEinstG-10008253.json` sind berichtigt |
| 2 | VwGH 2013/11/0130 ohne ECLI | ECLI ergänzt |
| 3 | Docstring von `satz_stufen_steigen` übertreibt („Verallgemeinerung“) | umformuliert |
| 4 | `stufe_gdw` ist nur das Ausrollen der Definition, stand aber als Schlüsselsatz in der Modultabelle | aus der Modultabelle genommen, als Hilfssatz bezeichnet |
| 5 | Annahme 5 (Stufe ohne Lehrlinge) ist im Gesetz nicht ausdrücklich so geregelt | offen gelassen; der Hauptsatz ist nicht betroffen, die Frage sagt „im Modell“ |
| 6 | Frage `frage_einstellung_ueber_stufe` gilt nur unter den Modellannahmen | bereits in der Antwort genannt, keine Änderung |
