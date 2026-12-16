# Review PR #1116: Richtlinienzitate gegen das Register (Issue #1044)

Stand 16. 12. 2026. Das Gate `verify/richtlinien_gate.py` vergleicht wörtliche Zitate hinter einer Richtlinienfundstelle mit dem Registerwortlaut. Die Mutation aus dem Issue (`GebG/Eingaben.lean:59`, 14,30 zu 14,40 Euro) und sechs weitere werden erkannt; der Bestand besteht ohne Fehlalarm.

## Umgesetzte Fixes

- Keine stillen Ausnahmen (AGENTS.md 3.3): `pruefe_zitate` zählt nicht geprüfte Zitate je Grund, die Schlusszeile nennt sie. Bestand: 144 Zitate geprüft, nicht geprüft: 20 Normverweis/Gericht im Text, 41 in Klammern, 12 zu kurz, 0 Register ohne Wortlaut.
- Klammer-Einschübe mit Normverweis im Zitat (`(§ 27 EStG)`) werden wie eine Auslassung behandelt; der Rest wird geprüft. Der Bestand erzeugt dadurch keine Fehlalarme (weiter 144 geprüft, 0 Fehler).
- Heuristik und ihre Grenzen stehen im Modulkopf (Punkt 6), auch Bruchstücke bis 5 Zeichen und `…` als Auslassung; AGENTS.md 3.2 erwähnt die Prüfung.
- Tests (`verify/test_richtlinien.py`, 46 OK): Zählung je Grund, Register ohne Wortlaut, Einschub herausgenommen (gut und verfälscht).

## Offen

- Zitate nach einem Normverweis im Text (20) und in Klammern (41) bleiben ungeprüft; das ist sichtbar, aber keine Prüfung. Zitate bis 25 Zeichen ebenso.
- Ein Registereintrag ohne Wortlaut gilt weiter als Zählung, nicht als Fehler (im Bestand 0 Fälle).
- `verify/check_negative.sh` braucht den Lean-Bau und wurde nicht ausgeführt.
