# Review: Fehler-Seiten, Runde 2 (Funde aus #1010 und #1011)

Stand 14. 12. 2026. Arbeit: Sonnet-Agent im eigenen Worktree, Review und Gate von mir. Nach AGENTS.md Punkt 8a, Muster: Runde 1 (`reviews/2026-12-14-fehler-seiten-1007-1009.md`). Nichts nach außen gesendet. Inoffiziell, keine Rechtsauskunft.

## Was neu ist

Sechs Seiten unter `site/fehler/`: EStG § 10 Abs 5 Z 2 und 3 (Verweis auf „Abs. 7 Z 2“; Abs 7 hat seit 22. 7. 2023 keine Ziffern, die Bereinigung zum 1. 1. 2027 ist auf der Seite vermerkt), GmbHG § 101 (Verweis auf „§ 53 Abs. 2 Z 1“; Ziffern seit 1. 7. 2006 weg), EO § 193 Abs 1 (Verweis auf „§ 190 Z 1“; § 190 hat keine Ziffern; zwei Lesarten, Ursprung nicht belegt), EO § 391 Abs 2 (Verweis auf „§§ 382b, 382e oder 382g Abs. 1 Z 1 bis 8“, seit der Reform zum 1. 7. 2021 stehen die Verfügungen in §§ 382b, 382c und 382d), KFG § 122a Abs 4 (Verweis auf „§ 110 Abs. 1 lit. a“, die Litera sind seit 2013 weg), FPG § 57 Abs 4 Z 1 (Verweis auf „§ 59 Abs. 6“, seit 12. 6. 2026 nicht mehr im Text). Bei allen sechs steht, dass das Modul die Stelle nicht trägt, und „mutmaßlich“; Materialien und Rechtsprechung nicht ausgewertet (so auf den Seiten).

## Fehlalarme und Grenzfälle, die der Agent aussortiert hat (keine Seite)

EStG § 73 Abs 2 Z 2, § 49 Abs 1, § 74 Abs 2 (nach § 127 Abs 1 EStG für Lohnzahlungszeiträume nach 1993 nicht mehr anzuwenden), MRG § 37 Abs 1 Z 8 (§ 44 gilt nach § 49c Abs 8 für Altverfahren weiter, Übergangsrecht), ABGB § 870 (§ 55 im RIS nicht belegt), § 904 (§§ 705, 706 gibt es, nur § 704 ist aufgehoben), § 953 (materielle Derogation vermerkt), GmbHG § 11 (§ 10b gilt nach § 127 Abs 29, 30 weiter), UrlG § 10a (§ 9 im RIS nicht geführt, RIS-Lücke nicht auszuschließen).

## Prüfung

- **Selbst am RIS nachgelesen:** EO § 391 Abs 2 (heute und am 30. 6. 2021 derselbe Wortlaut „§§ 382b, 382e oder 382g Abs. 1 Z 1 bis 8“; § 382e war am 30. 6. 2021 „Allgemeiner Schutz vor Gewalt“, ist heute „Dauer“; § 382g heute „Abgabestelle des Antragsgegners“ ohne Absätze; § 382c heute „Allgemeiner Schutz vor Gewalt“): der stärkste Fund der Runde bestätigt. KFG § 110 Abs 1: am 25. 2. 2013 mit lit a und b, heute ohne Litera: bestätigt.
- **Zitate:** `tools/zitate.py` findet alle Zitate aller sechs Seiten (Exit 0); Mutationsprobe des Agenten (Zitat in § 391 verändert): von `tools/zitate.py` gemeldet.
- **Gate, alle Exitcode 0:** build, Quellen, Axiome, RIS-, Richtlinien-, Verweise- und HTTP-Tests, Snapshots, Links, Kernlogik, Seitengröße, Dot, Negativkontrollen (25); 21 Fehler-Unterseiten insgesamt.

## Offene Punkte

- **MRG § 37 Abs 1 Z 8:** Grenzfall wegen § 49c Abs 8 (Übergangsrecht); auf Wunsch nachholbar.
- **EStG-Seite:** bleibt, auch wenn der Verweis zum 1. 1. 2027 bereinigt wird; sie hält den Zeitraum 22. 7. 2023 bis 31. 12. 2026 fest.
- Nicht ausgewertet: Rechtsprechung zu EStG § 10, EO § 391 und FPG § 59; die übrigen Kandidaten aus #1010, #1011 und #1013 (etwa JN § 17 Abs 4, EStG § 93 Abs 6 Z 4, § 108d, UGB § 185) sind offen.
- Die Meldung an offenesrecht.at bleibt wie vereinbart bei Harald.

## CORRECTIONS.md-Kandidat

Keiner.
