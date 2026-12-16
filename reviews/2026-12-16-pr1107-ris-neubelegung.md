# Review PR #1107 (RIS-Standabgleich: mögliche Neubelegung gesondert melden, 16. 12. 2026)

Beitrag von `franzelsner-blip` (Refs #510). Geändert sind `tools/ris.py` und `verify/test_ris.py`. Beginnt eine unbekannte Fassung erst nach dem dokumentierten Außerkrafttreten (`ausser_kraft`), meldet `ris.py stand` sie als Hinweis auf eine mögliche Neubelegung (INFO) und nicht als offenen Versionswechsel. Ist `bekannt` gesetzt, bleibt es bei OFFEN.

## Eigene Prüfung
* **Merge mit `main`:** Der Konflikt in `tools/ris.py` ist gelöst. Die neue Funktion `hinweis_neubelegung` bleibt erhalten, `stand()` nimmt die Signatur von `main` (`pfad: str | None`, Stand aus `stand/`).
* **Review** durch einen zweiten Agenten, der nur liest:
  * Die Bedingung ist konservativ. INFO gibt es nur bei gesetztem `ausser_kraft` und `ab` mit `ab > ausser_kraft`. Fehlt `ab`, ist es gleich oder ist `bekannt` gesetzt, bleibt es OFFEN.
  * Alle 47 Werte von `ausser_kraft` in `stand/` haben das Format JJJJ-MM-TT, wie `ab` aus dem RIS. Der Vergleich als Zeichenkette ist daher richtig.
  * Es gibt keine neuen Netzzugriffe und keine neuen Abhängigkeiten. `test_ris.py` (40 Tests) und `check_sources.sh` sind grün.
* **Review-Commit:**
  * Hinweise auf eine Neubelegung zählen weiter nicht als offen. Neu werden sie am Ende des Laufs gezählt und gemeldet, damit ein falsch gesetztes `ausser_kraft` keine echte Änderung still verdeckt.
  * Neu im Kommentar steht, was `ausser_kraft` bedeutet (letzter Geltungstag) und dass `bekannt` hier „schon gesichtet“ heißt.
* **Nebenwirkung:** Die Meldung „tritt außer Kraft, keine Folgefassung“ entfällt jetzt, wenn das Datum gleich `ausser_kraft` ist. Das ist gewollt und durch einen Test belegt.
* **Gate:** volles Gate grün.
* **Nicht geprüft:**
  * Ob die 45 Normen mit `ausser_kraft` und ohne `bekannt` im RIS tatsächlich neu belegt sind. Das ginge nur mit RIS-Abfragen.
  * Ob jedes `ausser_kraft` fachlich stimmt.
