# Review PR #1133: ArbVG-Allaussagen (Kündigungsverfahren, Betriebsratsschutz, Betriebsrat)

Inoffiziell, keine Rechtsauskunft. Review durch Claude (Opus 5.5), Fixes durch Claude (Sonnet 5.5) am 16. 12. 2026. Autor: caterpillr.
Betroffene Module: `ArbVG/KuendigungsverfahrenAllaussagen.lean`, `ArbVG/Kuendigungsverfahren.lean`, `ArbVG/BetriebsratsschutzAllaussagen.lean`,
`ArbVG/BetriebsratAllaussagen.lean`, `Fragen/Betriebsratsschutz.lean`, `site/befunde.md`.

## Geprüft
- RIS-Wortlaut der §§ 50, 105, 106, 107, 117, 120, 121, 122 und 169 ArbVG sowie der §§ 32 und 33 AVG gegen die Zitate in den Modulköpfen.
- RS0111403 (Arbeitstage nur mit betrieblicher Tätigkeit) und RS0051590 (neu für den Fix 2.1, siehe unten; Wortlaut aus dem RIS gelesen,
  ECLI:AT:OGH0002:1990:RS0051590, 9 ObA 255/90, 10. 10. 1990).
- Handrechnungen: Fristen (Wochen- und Zwei-Wochen-Frist mit Verschiebung, Zugang 18., 19., 21. und 22. 12. 2026), Sprungstellen von § 50 Abs 1,
  Freistellung nach § 117.
- Nach den Fixes: Einzelbau der fünf geänderten Module (`lake build`, nacheinander), `verify/check_sources.sh` grün,
  `python3 tools/module_erzeugen.py --pruefen`, `python3 tools/stand_daten.py pruefen`, `python3 tools/hinweise.py --nur-fehler` (0 Fehler),
  `python3 tools/zitate.py --offline` für die geänderten Module (die neuen Zitate sind wörtlich; die übrigen Meldungen sind Bestand von
  `Kuendigungsverfahren`, Dokumente ohne Text im Zwischenspeicher) und `verify/zitate_gate.py` (Bestand nicht gestiegen).
  Kein Vollbau, kein Gate, keine Mutationstests (CPU-Last).

## Klasse 1 (Fehler im Modell oder falsche Aussage über das Recht)
Keine.

## Klasse 2
- **2.1 (behoben):** `kuendigung_nach_einundzwanzig_tagen` und `kuendigung_spaeter_bleibt_wirksam` sowie der Befund im Kopf lasen sich, als sei eine
  späte Kündigung nie wegen des Vorverfahrens unwirksam. Das Modell kennt aber keine zeitliche Obergrenze zwischen Vorverfahren und Kündigung;
  der OGH geht in RS0051590 von einem erforderlichen zeitlichen und sachlichen Zusammenhang aus (wie lang der Abstand sein darf, sagt der Rechtssatz
  nicht). Jetzt: Vorbehalt in den beiden Docstrings und im Kopf, Abschnitt „Nicht modelliert“ um den Punkt ergänzt (mit wörtlichem Zitat aus
  RS0051590), Befund in `site/befunde.md` auf „im Modell“ abgeschwächt.

## Klasse 3 (Formulierung, Zitat, Beispiel)
- **3.1 (behoben):** `Kuendigungsverfahren.lean`, Abschnitt „Nicht modelliert“: Klagsrücknahme ist § 105 Abs 4 Satz 5, der Vergleich sozialer
  Gesichtspunkte Satz 4 (vorher 4 und 3).
- **3.2 (behoben):** § 107-Zitat im Kopf von `KuendigungsverfahrenAllaussagen` als „(Auszug, Satz 1)“ gekennzeichnet (Satz 2 fehlt).
- **3.3 (behoben):** Beispiel zur Beratungsfrist über den 8. 12. 2026: Docstring weist darauf hin, dass der Kalender `montagBisFreitag` den Feiertag
  als Arbeitstag zählt, RS0111403 aber nur Tage mit betrieblicher Tätigkeit zählt; Verweis auf `montagBisFreitagOhneAchtenDezember`.
  Die Beispielwerte selbst sind unverändert.
- **3.4 (behoben):** „Der Schutz hat keine Lücke“ auf „für ein einzelnes Mandat“ eingeschränkt (Kopf, Befund, `site/befunde.md`); `schutz_intervall`
  als ausgewiesen gekennzeichnet (folgt aus den Definitionen, nichts über mehrere Mandate derselben Person).
- **3.5 (behoben):** Docstring von `anfechtung_zugang_mono` verweist auf das tatsächliche Beispiel (Fr 18., Sa 19., Mo 21. 12. 2026).
- **3.6 (behoben):** `klausel_wirkt_bei_z3_z4_z5` im Kopf, im Befund und im Docstring als Satz zu § 122 Abs 1 benannt; für die Kündigung (§ 121 Z 3)
  steht `klausel_schliesst_z3_aus_auch_bei_offenem_rest`.
- **3.7 (behoben):** `frage_nachtraegliche_zustimmung`: Prämisse realistisch (Entlassung ohne vorherige Zustimmung, Klage auf nachträgliche
  Zustimmung, bei Z 3 von § 122 Abs 3 nicht vorgesehen, angenommen das Gericht stimmt zu); Antwort bleibt Nein bei Untreue, Ja bei der Straftat.
  Der Fragentext steht nur in `Fragen/Betriebsratsschutz.lean`, nirgends sonst (geprüft mit Textsuche).
- **3.8 (behoben):** Kopf von `BetriebsratAllaussagen`: Abschnitt „Anwendung auf Gruppen (Lesart)“. Der Wortlaut nennt den Vierhunderterschritt nur für
  Betriebe, das Modell wendet ihn auch auf Arbeitnehmergruppen an.
- **3.9 (offen, nur belassen):** nicht nötig, Folgepaket.

## Offene Hinweise
- `verify/zitate_gate.py` meldet nach den Änderungen „Bestand kann in 1 Datei(en) gesenkt werden“ (4494 gegen 4495). Das kommt nicht von diesem PR
  (die Zahl der Fehlzitate in den geänderten Dateien ist nicht gesunken) und wurde nicht angefasst.
