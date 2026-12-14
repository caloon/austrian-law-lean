# Review: Richtlinien R1 Teil 6 (14. 12. 2026)

29 neue Randzahlen (Register jetzt 105 Stellen aus 13 Richtlinien): EStR 2000 (11), KfzBStR 2021 (5), LStR 2002 (4), UmgrStR 2002 (3), UStR 2000 (2), RAE (2), StiftR 2009 (2). 18 Modulköpfe haben einen Absatz „Verwaltungspraxis (Richtlinie, kein Gesetz)“. Ein Sonnet-Agent hat die Arbeit gemacht (agy hat sein Kontingent erreicht), rund 32 Findok-Anfragen. An Lean-Definitionen, Sätzen und Beweisen ist nichts geändert, nur Kommentare. Keine neuen Richtlinienkürzel (EnAbgR, FlugAbgR, KRL 2012 u. a. kennt das Gate noch nicht). Das volle Gate lief nach dem Merge mit `main` grün (alle 15 Schritte).

## Eigene Prüfung
* **Hashes:** Für alle 29 neuen Einträge den Hash aus dem gespeicherten Wortlaut neu gerechnet: alle stimmen, alle Wortlaute vollständig, Abrufdatum 14. 12. 2026.
* **Neuabruf bei der Findok** (`tools/richtlinien.py pruefen`) für StiftR 2009, KfzBStR 2021, RAE und UmgrStR 2002 (36 Stellen): alle unverändert. Die vom Agenten von Hand bereinigten Kapitelangaben (UmgrStR Rz 1899 und 1900, HTML aus der Findok) sind im Register frei von Markup.
* **Gesetzesstand am RIS:** § 30 Abs 4 EStG (bis 29. 7. 2026 40 % und 86 %, seit 30. 7. 2026 30 % und 80 %; mit `--datum` abgefragt), § 1 Abs 6 Z 5 StiftEG (Grundstückszuwendungen steuerfrei), § 7 Abs 2 GrEStG (Stiftungseingangssteueräquivalent 3,5 %) und § 5 KfzStG (Abzugsbetrag 65 kW im Jahr 2020, 59 kW im Jahr 2026): bestätigt.
* **Zitate:** `tools/zitate.py` meldet je geänderter Datei gleich viele nicht gefundene Zitate wie vor dem PR (Altbestand: mehrzeilige Zitate); die neuen Zitate hat der Agent maschinell gegen das Register geprüft.

## Befunde
* **Überholt (neu gekennzeichnet mit `ueberholt`):** EStR 2000 Rz 6668 (nur Wert: 86 und 40 statt 80 und 30 Prozent) und StiftR 2009 Rz 335 (Regel: Grundstücke seit 2012 nicht mehr in der Stiftungseingangssteuer). Zusammen mit den zehn früheren sind damit zwölf Stellen gekennzeichnet; Ergänzung in #1043.
* **Unvollständig oder ungenau, nicht überholt:** KfzBStR 2021 Rz 1513 nennt nur die Abzüge für 2020 (65 kW, 115 g), Rz 1690 vertauscht die Stichtage 30. September und 1. Oktober 2020, UmgrStR 2002 Rz 337 kennt die Immobiliengesellschaft nicht. Sie stehen im Modulkopf („enger“ bzw. „weicht ab“), aber nicht im Feld `ueberholt`.
* **Lesartfrage EStR 2000 Rz 6668:** Die Richtlinie nimmt die Kosten der Mitteilung oder Selbstberechnung bei der Pauschale aus, das Modell zieht sie nach § 30 Abs 3 letzter Satz bei jeder Ermittlung ab. Im Modulkopf als „offen“ vermerkt, Rechtsprechung nicht gelesen.
* **Spalte „Abrufdatum“** der Gruppentabelle entfällt (der Agent musste die Seite unter 60 KB halten; die Spalte ist fast überall gleich, passt zu deinem Feedback zu Hash und Status). Das Abrufdatum steht auf den Unterseiten und im Register; die Erklärtexte sind angepasst. Die Seite `richtlinien/bmf.html` bleibt dicht an der Grenze: Bei weiteren Stellen sollte die Tabelle auf Unterseiten je Richtlinie umgebaut werden.
* **Werkzeugfehler (offen):** `tools/richtlinien.py rz --speichern` übernimmt HTML-Markup (`<span class="deleted">`) aus der Findok ungeprüft in `kapitel`.
* **Gate-Lücke Richtlinienzitate in Lean-Köpfen:** Issue #1044 (bleibt offen).
