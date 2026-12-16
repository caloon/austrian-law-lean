# Review PR #1118: Ratsche für `Option … := none` (Teilumsetzung von Issue #951)

Stand 16. 12. 2026. Der PR führt `verify/option_defaults.json` ein (Ratsche, nur sinkend). Er erfasst **nur** `Option Bool` und Felder mit „ziel“ im Namen: 6 von 196 Vorkommen in `structure`-Feldern. Die übrigen 190 (78 `Option Nat`, 40 `Option Datum`, 15 `Option Tag`, `Option Verhinderung`, `Option Ausnahme` u. a.) sind **nicht gesichtet**. Das ist eine Teilumsetzung; **Issue #951 bleibt offen**. Gesichtet werden muss, welche der übrigen Felder eine vom Aufrufer anzugebende Tatsache still mit `none` vorbelegen.

## Umgesetzte Fixes

- Erkennung robust: Umbruch und Leerraum vor/nach `:=`, `:= .none`, `:= Option.none`, mehrzeilige Felder (`zielVorgabe : Option\n Ziel := none`), `Option ( Bool )`. Neu messen: unverändert 6 Treffer in 6 Dateien (Bestand 6), gesamt 196 in 88 Dateien; der Startbestand bleibt gleich.
- Tests (`verify/test_kernlogik.py`, 6 OK): jede Umgehung wird erkannt; Anstieg in bereits gelisteter Datei ist Fehler und `--aktualisieren` verweigert dann; gleicher Bestand besteht.
- AGENTS.md 3.2 nennt den Ratchet, die Beschränkung auf `Option Bool`/„ziel“, die ungesichteten rund 190 Vorkommen und die Teilumsetzung; 3.3 führt `verify/test_kernlogik.py` auf.

## Offen

- Sichtung der übrigen 190 Vorkommen und ggf. Erweiterung des Ratchets (#951).
- Namensheuristik „ziel“ erfasst auch unbeteiligte Felder (verträglich, solange der Bestand gilt).
- `verify/check_negative.sh` (Lean-Bau nötig) nicht ausgeführt; die Negativkontrolle prüft nur „neue Datei“.
