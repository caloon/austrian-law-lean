# Review PR #1123: Allaussagen zu FSG-Klassen, GOG-NR-Sitzungsfrist, Wiener Mindeststandards, Einfriedung und Photovoltaik

Inoffiziell, keine Rechtsauskunft. Review am 16. 12. 2026: Ein Review-Agent (Claude Sonnet 5.5) hat gelesen und gerechnet;
Claude Opus 5.5 hat die Fixes geschrieben.

## Ergebnis
Keine Befunde der Klasse 1.
- Gegen das RIS geprüft (16. 12. 2026): FSG § 2, GOG-NR § 46, WMG § 4 und § 8, OÖ BauO § 26.
- Die Querschnitte der Bauordnungen sind gegen die Modelle gelesen.
- Die Beispielwerte, die Fristrechnung (mit Feiertagen) und die Rundung sind von Hand nachgerechnet.
- Die Allaussagen sind nicht trivial, und Lücken sind als `none` oder „offen“ benannt.

## Befunde und Erledigung
| Nr | Klasse | Befund | Erledigung |
|---|---|---|---|
| 1 | 2 | `FSG/Klassen.lean` nannte A2 → A1 bei abgeleiteten Motorrädern weiter „nicht allgemein bewiesen“, obwohl der PR das mit `a2_abgeleitet_nur_ueber_a1` beweist | Text verweist jetzt auf den Satz |
| 2 | 3 | `site/befunde.md`, Zaun und Photovoltaik: „in allen neun Bauordnungen“ ohne Einschränkung im ersten Satz | Einschränkung vorn genannt |
| 3 | 3 | Die Liste der Photovoltaik-Fälle ohne Antwort war unvollständig (Salzburg und Vorarlberg: nicht dachparallel auf dem Bauwerk; Salzburg: Schutzzone) | in `site/befunde.md` ergänzt, mit dem Hinweis, dass der Satz `ohne_antwort_zaun_pv` nur den Fall außerhalb eines Bauwerks beweist; die Erweiterung des Satzes ist Folgearbeit |
| 4 | 3 | Frage `pv_wien_16kw`: die Voraussetzung „keine Pflicht nach den übrigen Fachrechten“ (§ 60 Abs 1 lit j Z 3 sublit bb) fehlte | ergänzt |
| 5 | 3 | Die Fragen zu den Führerscheinklassen beweisen nur das Beispiel, nicht den Allsatz | offen gelassen (offen gesagt in der Frage); Folgearbeit |
| 6 | 3 | Titel des WMG-Befunds ohne „ohne Mietbeihilfe“ | im Titel ergänzt |
