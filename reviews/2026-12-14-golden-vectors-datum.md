# Review: Vergleichsrechnung (Golden Vectors) für Datum, Fristen und Fristende (#914 Schritt 1, 14. 12. 2026)

Neu: `verify/check_golden.sh`, `verify/golden/DatumJahre.lean` (gibt die Lean-Ergebnisse als Tabelle aus), `verify/golden/datum_ref.py` (unabhängige Python-Rechnung nur mit `datetime` und `calendar`), `verify/golden/ausnahmen.tsv` (leer), Zeile in der Gate-Liste in `AGENTS.md`, Schritt in `lean.yml`. Keine Änderung an `AustrianLawLean/`.

## Was verglichen wird
494 366 Fälle: Fristen nach Tagen, Wochen, Monaten und Jahren für 8 767 Starttage (2000 bis 2005, 2096 bis 2104, 2396 bis 2404), Wochentag, Folge- und Vortag, Schaltjahre 2000 bis 2500, Schranken für Jahresfristen, Ostern 2000 bis 2500, die 13 Feiertage nach § 7 Abs 2 ARG, Fristende nach § 903 ABGB, Art 5 EuFrÜb (Karfreitag ja, nein, offen), § 33 AVG und § 126 ZPO. Lean und Python stimmen überein, keine Ausnahme nötig.

## Eigene Prüfung
* Wortlaut von § 33 Abs 2 AVG, § 126 Abs 2 ZPO und Art 5 EuFrÜb am RIS gelesen und mit den Zitaten in `datum_ref.py` verglichen: stimmen (ein Tippfehler „verlaengert“ im Zitat habe ich zu „verlängert“ berichtigt).
* Unabhängigkeit: Die Python-Rechnung nutzt die Gaußsche Osterformel (Lean: Meeus/Jones/Butcher) und leitet Pfingsten, Himmelfahrt und Fronleichnam aus dem Kirchenjahr ab, nicht aus Lean-Offsets. Selbsttest an sieben Osterdaten.
* Volles Gate inklusive `check_golden.sh` grün (Lauf etwa 12 Sekunden).
* Mutationstest (eigener, zusätzlich zu den sieben des Agenten): Karfreitag aus der ZPO-Regel der Python-Rechnung entfernt, Ausgang 1 mit 37 Abweichungen (z. B. 10. 4. 2009).

## Grenzen (vom Agenten benannt, übernommen)
Nur der Rechenkern; Fachmodule mit eigenen Fristen fehlen. Nicht verglichen: Fristen vor 2000, die Kalenderliste `kalender2026`, rückberechnete Fristen, Jahresfristen über 103 Jahre. Die Annahme, dass `argKalender` die 13 Feiertage ohne Landesfeiertage meint, teilen beide Seiten. Die Karfreitagsfrage zu Art 5 EuFrÜb (#832) bleibt offen und wird nicht entschieden.

## Nächste Schritte
Gleiches Verfahren für Geldrechnungen: Valorisierungen (PartG), Staffeln und Sprungstellen (BSVG, AMPFG, FLAG).
