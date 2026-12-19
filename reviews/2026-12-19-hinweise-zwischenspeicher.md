# `tools/hinweise.py`: 13 Fehler nach neuem Zwischenspeicher (19. 12. 2026)

Im Zwischenspeicher liegen inzwischen neuere Rechtssatz-Dokumente; Stellen, die vorher „nicht prüfbar“ waren, wurden
geprüft und meldeten 13 Fehler. Alle 13 sind Fehlalarme des Werkzeugs oder ein Zuordnungsfehler in der Prosa, keine
falsche Rechtsprechung. Ergebnis: `python3 tools/hinweise.py --nur-fehler` meldet 0 Fehler. Kein RIS-Abruf.

| Stelle | Ursache | Änderung |
|---|---|---|
| `ABGB/VerjaehrungHemmung.lean:121` RS0127198, 8 ObA 250/95 | Der Rechtssatz nennt die Entscheidung selbst („Die gegenteilige Entscheidung 8 ObA 250/95 ist vereinzelt geblieben“); sie gehört nicht zur Kette (nur 10 Ob 59/11s), steht aber im Text. | Werkzeug: Eine Geschäftszahl, die im Rechtssatztext steht, ist kein Fehler. |
| `EFZG/Krankenstand.lean:99` RS0124306, 10 ObS 261/95 | Die Geschäftszahl steht nach einem Satzende („(RS0124306, siehe oben). OGH 10 ObS 261/95 (…, RS0104901)“) und gehört zu RS0104901 (Kette 10ObS261/95, stimmt). | Werkzeug: Die Angaben zu einer RS-Nummer enden am Satzende vor einer neuen Gerichtsangabe (`. OGH …`). |
| `EKHG/Haftung.lean:256` RS0153202, 2 Ob 224/65, 2 Ob 25/78, 2 Ob 252/03b | Modultabelle: Liste „OGH RS…, RS…, RS…, RS0153202, 2 Ob 224/65, …“. Die Geschäftszahlen sind eigene Listeneinträge, nicht Angaben zu RS0153202 (2 Ob 25/78 steht in RS0058840, 2 Ob 252/03b in RS0058467; 2 Ob 224/65 ist eine Entscheidung ohne Rechtssatz). | Werkzeug: Folgt auf eine Liste von RS-Nummern (`RS1, RS2, …`) ein Komma und eine Geschäftszahl, wird sie nicht der letzten RS-Nummer zugeordnet. |
| `Faelle/Papamonat.lean:58` RS0132835, 10 ObS 60/25h (und 118/25p, 44/26g) | Wie EKHG: Liste „RS…, RS0132835, 10 ObS 60/25h, …“ (Verwendete Normen). | Dieselbe Werkzeugänderung. |
| `FamZeitbG/Anspruch.lean:283` RS0133955, 10 ObS 51/26m | Schreibvariante: Das RIS führt „10Obs51/26m“ (kleines s), das Modul „10 ObS 51/26m“. Die Kette enthält die Entscheidung. | Werkzeug: Registerbuchstaben `Ob`/`ObA`/`ObS` werden ohne Rücksicht auf Groß/Klein verglichen (Modul bleibt wie es ist). |
| `FamZeitbG/Anspruch.lean:349` RS0133088 (drei GZ) | Modultabelle-Liste wie bei EKHG und Papamonat. | Dieselbe Werkzeugänderung. |
| `GlBG/Rechtsfolgen.lean:34` RS0123960 | Das Zitat »Erst wenn der klagenden Partei …« stammt aus dem **Entscheidungstext** 9 ObA 177/07f, nicht aus dem Rechtssatz. Die Zeile nannte zuletzt RS0123960 („die Entscheidung zu RS0123960“), das Werkzeug verglich daher mit dem Rechtssatztext (nur der Leitsatz-Satz), der den Wortlaut nicht enthält. Der Entscheidungstext liegt nicht im Zwischenspeicher. | Modul: Die ECLI der Entscheidung (`ECLI:AT:OGH0002:2008:009OBA00177.07F.0709.000`) steht jetzt vor dem Zitat, „zu RS0123960“ davor. Das Zitat ist damit „nicht prüfbar“ statt falsch geprüft. Wortlaut und Aussage unverändert. |
| `LAG/Abfertigung.lean:105` RS0017517, 9 ObA 149/15z | Echte Fehlzuordnung in der Prosa: 9 ObA 149/15z stützt § 903 Satz 3 ABGB bei Erklärungsfristen (RS0017537, Kette enthält die Entscheidung; Zeile 58 des Moduls), nicht RS0017517 (2 Ob 213/77). | Modul: „nach OGH RS0017537 (u. a. 9 ObA 149/15z; …)“. |
| `UWG/Ansprueche.lean:255` RS0079736, 4 Ob 163/89 | Modultabelle-Liste wie bei EKHG. 4 Ob 163/89 ist eine Entscheidung (Zeilen 98, 166 des Moduls), kein Rechtssatz der Kette. | Dieselbe Werkzeugänderung. |

## Werkzeug (`tools/hinweise.py`)

* `GZ` erkennt `Ob`, `ObA`, `ObS` auch mit kleinem Registerbuchstaben („Obs“, „Oba“); der Vergleich der Geschäftszahlen
  (`_gz`) ist ohne Rücksicht auf Groß/Klein.
* Nach `. OGH`/`. VwGH`/`. VfGH`/`. EuGH`/`. OLG`/`. LG`/`. BVwG` endet der Bereich einer RS-Nummer.
* Geschäftszahlen direkt nach einer Liste von RS-Nummern (`RS1, RS2, GZ`) werden nicht geprüft. Eine einzelne RS-Nummer
  mit folgendem „, GZ“ wird weiter geprüft.
* Eine Geschäftszahl, die im Text des Rechtssatzes selbst vorkommt, ist kein Fehler.
* Tests in `verify/test_hinweise.py` (Schreibweise, Fremde GZ bleibt Fehler, Liste, einzelne RS, Satzende, vom Rechtssatz
  genannte GZ, nicht genannte GZ bleibt Fehler).

## Prüfungen

`python3 tools/hinweise.py --nur-fehler` (0 Fehler), `python3 verify/test_hinweise.py` (OK), `python3 verify/zitate_gate.py`
(Ausgang 0), `lake build --wfail AustrianLawLean.GlBG.Rechtsfolgen AustrianLawLean.LAG.Abfertigung` (grün). Kein Gate,
kein Vollbau.
