# Review PR #1119 (zitate.py prüft Rechtssatz- und Entscheidungszitate offline, Fixes #670, 16. 12. 2026)

Der PR lässt `tools/zitate.py` auch Texte aus dem Rechtsprechungs-Zwischenspeicher (RS, ECLI, JJx) lesen. Review ohne RIS-Abfragen, ohne Lean-Build.

## Befunde
1. **Gate rot (hoch):** Dateien, die nur eine RS-Nummer nennen und ihre Gesetze über die Gesetzesnummer zitieren, wurden durch `jud_texte` neu geprüft: `UGB/RechnungslegungFristen.lean` 0 auf 9, `Faelle/Papamonat.lean` 0 auf 1, alles Fehlalarme (Exit 1, `check_sources.sh` ruft das Gate nicht auf).
2. **Stilles OK bei fehlendem Text (hoch):** Nicht gespeicherte RS/ECLI/JJx wurden still übersprungen, `NICHT_PRUEFBAR` blieb leer.
3. **»…« nicht gelesen (hoch):** `zitate.py` prüft nur „…“; »…« prüft weiter `tools/hinweise.py`. Dokumentation fehlte.
4. **Ratsche nicht nachgezogen (mittel):** `zitate_bestand.json` unverändert.
5. **Gemeinsamer Textpool (mittel):** Ein Zitat gilt als belegt, wenn es irgendwo in einem Text der Datei steht (Gesetz, Richtlinie, Rechtssatz), nicht nur hinter der eigenen RS-Nummer.
6. **Doku veraltet (niedrig):** AGENTS.md sprach noch von „prüft nur Normtexte“.
7. **Tests dünn (niedrig):** Nichts zu fehlendem Text, Dateien ohne NOR-Nummer und Verschachtelung.

## Umgesetzt (ein Review-Commit)
* Befund 1: Rechtsprechungstexte sind nur noch Zusatz. Eine Datei ohne NOR-/L??-Nummer und ohne Richtlinientext gilt wie vor dem PR als nicht prüfbar. Gate Exit 0, keine neuen Meldungen in den beiden Dateien.
* Befund 2: `judikatur_texte(..., fehlend=[...])` sammelt Kennungen ohne gespeicherten Text; `pruefen` trägt sie in `NICHT_PRUEFBAR` ein. Das Gate zählt als „übersprungen“ weiter nur Dateien mit fehlendem NOR-/L??-Text.
* Befund 3 und 6: Docstring von `tools/zitate.py` und AGENTS.md (Abschnitt „Offene Punkte“, Eintrag zu zitate.py) nennen jetzt, was geprüft wird („…“ gegen Normtexte, Richtlinienregister und gespeicherte Rechtsprechung) und dass »…« weiter `tools/hinweise.py` prüft.
* Befund 4: `python3 verify/zitate_gate.py --aktualisieren`, `verify/zitate_bestand.json` mitcommittet.
* Befund 7: drei neue Tests in `verify/test_zitate.py` (fehlender Text wird vermerkt, Datei ohne NOR-Nummer, »…«-Verschachtelung nach RS0125342/RS0130930-Muster).

## Abweichung vom Auftrag
Eine Datei mit NOR-Text und einer nicht gespeicherten RS wird nicht übersprungen (auf einer Probe sank die Zahl der geprüften Fehlzitate von 4505 auf 292 und die übersprungenen Dateien stiegen von 127 auf 1259, das hätte die Ratsche ausgehöhlt). Der fehlende Text wird nur vermerkt; ein Zitat aus ihm kann weiter als Altbestand gemeldet werden, wie auf main.

## Offen
* Befund 5 (gemeinsamer Textpool) nicht umgebaut; Zitate hinter einer RS-Nummer nur gegen deren Text zu prüfen, wäre strenger (wie `hinweise.py`).
* Die Meldung „nicht gefunden“ bei nicht gespeichertem Text bleibt ein möglicher Fehlalarm im Altbestand.
