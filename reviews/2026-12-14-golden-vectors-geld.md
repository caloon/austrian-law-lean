# Review: Vergleichsrechnung (Golden Vectors) für Geld, #914 Schritt 3 (14. 12. 2026)

Neu: `verify/golden/GeldPartG.lean` und `geld_partg_ref.py` (Valorisierung nach § 14 Abs 2 PartG: `aufrunden5`, `fortschreiben`, strikte Lesart, Beträge des Gesetzes und der Verlautbarung 2022 bis 2026), `GeldAMPFG.lean` und `geld_ampfg_ref.py` (Sätze und Beiträge nach § 2, § 2a und § 11 Abs 6 AMPFG, Übergangsstaffel 2027 bis 2031), `check_golden.sh` mit Modulliste und gemeinsamer Vergleichsroutine (Ausnahmen-Schlüssel mit Modulkürzel). Keine Änderung an `AustrianLawLean/`. Ich habe die Beschreibung in `AGENTS.md` und `lean.yml` nachgezogen.

## Umfang
792 158 Fälle (Datum 494 366, PartG 287 103, AMPFG 10 689): Lean und Python stimmen überein, keine Ausnahme, kein Fund. Die Python-Rechnungen nutzen nur `fractions` und schreiben die Regel aus dem Gesetzestext.

## Eigene Prüfung
* § 14 Abs 2 PartG und § 11 Abs 6 AMPFG am RIS gelesen: Die Zitate in den Referenzrechnungen stimmen.
* Volles Gate inklusive `check_golden.sh` grün.
* Eigener Mutationstest (zusätzlich zu den acht des Agenten): `satzHaelfte .uebrige + 1` in der Lean-Ausgabe von `GeldAMPFG.lean`, Ausgang 1 mit einer Abweichung.
* Die abgeschriebenen Verlautbarungsbeträge (PDF von Statistik Austria) habe ich nicht neu gelesen; sie stimmen mit den schon vorhandenen Modulwerten überein, sonst gäbe es Abweichungen.

## Grenzen (vom Agenten benannt, übernommen)
„Nächsthöherer 5-Euro-Betrag“: Der Wortlaut entscheidet nicht, ob ein schon teilbarer Betrag aufgerundet wird. Python und Lean rechnen „nicht unter“, gestützt durch die Verlautbarung (Sponsoring 2024: 8 085 €); die strikte Lesart läuft als eigene Zeilenart mit. Die Veränderung wird als ganzzahlige Promille gelesen. AMPFG: Abrundung auf Cent und die Lesart für nicht genannte Jahre (2,95 vH) sind Annahmen des Modells; der Vergleich prüft nur die Umsetzung. Nicht verglichen: `bglSelbst`, `beitragSelbstStaffel`, `bgl`, die Aufwertung nach § 2a Abs 2 und BSVG `aufwerten`.

## Nächste Schritte
BSVG `aufwerten`, FLAG-Beträge und weitere Staffeln nach dem gleichen Muster.
