# Review PR #1129: Ziel-Felder der Grundrechtsprüfungen als Pflichtfeld, Option-Ratsche 6 → 3

Inoffiziell, keine Rechtsauskunft. Review durch Claude (Opus 5.5) am 16. 12. 2026.

## Inhalt
Die Felder `DSG.Beschraenkung.Lage.ziel`, `StGG.Freizuegigkeit.Fall.ziel` und `VersG.Untersagung.Untersagungsbescheid.genanntesZiel`
haben keine Voreinstellung `:= none` mehr. Wer einen Fall anlegt, muss also ausdrücklich sagen, ob ein Ziel genannt ist.
Die Ratsche `verify/option_defaults.json` ist von 6 auf 3 Felder gesenkt; übrig sind die drei `Option Bool := none`-Felder.

## Befunde
1. Text des PR (behoben): Dort stand „Fixes #951“. #951 verlangt die Sichtung aller `Option … := none`-Felder in
   Strukturen, heute 188 Vorkommen. Die Ratsche erfasst davon nur `Option Bool` und `*ziel*`. Der Text ist deshalb
   auf „Refs #951 (Teilumsetzung)“ geändert; #951 bleibt offen. #950 (`genanntesZiel` im VersG) ist erledigt.
2. Sonst keine Befunde. Ob die Beispiele und Aufrufe überall bauen, prüft das volle Gate.
