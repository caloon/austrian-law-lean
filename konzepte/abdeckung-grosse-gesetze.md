# Abdeckung der großen, wichtigen Gesetze (zuerst ABGB, StGB, AVG, ZustG, KSchG)

*Inoffiziell, keine Rechtsauskunft.* Stand: 14. Dezember 2026. Entscheidung des Maintainers: Die Abdeckung der Gesetze, auf die „von außen“ geschaut wird, soll drastisch steigen, zuerst beim ABGB.

## Ausgangslage (Zählung nach `stand.json` und `site/umfang.json`, 14. 12. 2026)

| Gesetz | Dokumente im RIS | im Modell | Anteil |
|---|---:|---:|---:|
| ABGB | 1 380 | 258 | 19 % |
| StGB | 456 | 48 | 11 % |
| AVG | 108 | 7 | 6 % |
| ZustG | 46 | 7 | 15 % |
| KSchG | 81 | 21 | 26 % |

Das ABGB ist nach Teilen ungleich abgedeckt (Paragraphen im Modell, Stand 14. 12. 2026): Personenrecht §§ 1 bis 284: 61, Sachenrecht §§ 285 bis 530: 42, Erbrecht §§ 531 bis 824: 86, Gemeinschaft des Eigentums §§ 825 bis 858: 12, Vertragsrecht §§ 859 bis 1292: nur 28, Schadenersatz §§ 1293 bis 1341: 14, Gemeinsame Bestimmungen §§ 1342 bis 1503: 19. Das Vertragsrecht ist die größte Lücke.

Die fünf Gesetze sind der Anfang, nicht die Grenze: Das Projekt deckt bereits mehr als 600 Gesetze teilweise ab, und die Auswahl richtet sich nach Bedeutung und Nutzen, nicht nach anderen Projekten. Weitere große Gesetze (etwa BAO, EStG, UStG, UGB, ZPO, ASVG, B-VG, MRG) kommen nach demselben Muster dazu. Wir wählen weiter Qualität vor Menge: Jede Norm wird am RIS-Text gelesen, jede rechtliche Aussage belegt (Wortvergleich, Rechtssatz), Unklarheiten als Lesarten ausgewiesen. Ziel ist, bei den hervorgehobenen Gesetzen jeden Paragraphen mindestens zu **erfassen**, das heißt: Wortlaut zitiert, Aussage im Modell oder ausdrücklich als nicht modelliert begründet.

## 1. Webseite: wo die erfassten Regeln breit sichtbar werden

Empfehlung: ein Einstieg **„Gesetze“** (ein Wort im Menü) mit je einer Seite pro Gesetz und Unterseiten je Teil oder Hauptstück:

* **Gesetze (Übersicht):** eine Tabelle der Gesetze, die im Modell vorkommen (die Karten der hervorgehobenen Gesetze oben gibt es seit 17. 12. 2026 nicht mehr); das Kürzel (erste Spalte) führt auf die Seite des Gesetzes, wo es eine gibt, und das RIS-Gesetz steht als Link am Titel (zweite Spalte). Regel des Projektinhabers (17. 12. 2026) für alle Gesetzestabellen; die Übersicht auf `gesetze.html` ist seit 17. 12. 2026 die Tabelle der Sachgebiete (keine Top-40-Tabelle mehr), und bei einem Gesetz ohne eigene Seite steht das Kürzel ohne Link. Die Liste der Gesetze mit Detailseite steht in einer Datei; ein weiteres Gesetz aufzunehmen heißt Eintrag plus einmaliges Abholen der Gliederung, ohne Codeänderung.
* **Seite je Gesetz** (z. B. ABGB): Gliederung nach Teilen und Hauptstücken des Gesetzes, je Eintrag ein Farbbalken mit dem Anteil der erfassten Paragraphen, dazu der Gesamtanteil und der Link ins RIS.
* **Unterseite je Hauptstück:** Tabelle aller Paragraphen: Nummer, Überschrift, Status (modelliert / zitiert / nicht erfasst), Link zum Lean-Modul und zur API-Dokumentation, Link ins RIS, Hinweis auf Fragen, Fälle, Spannungen und Befunde, die den Paragraphen berühren. Die Seiten bleiben unter den 60 KB (AGENTS.md 3b); bei großen Hauptstücken wird in Unterseiten geteilt.
* **Karte:** Ein Klick auf ein Gesetz führt zur Seite des Gesetzes (für die fünf Gesetze) statt nur zum Info-Feld.
* **Inhalt** bleibt die Liste der Module; die neuen Seiten sind die Sicht „nach Paragraph“.

Die Seiten werden beim Bau erzeugt (Quellen: `stand.json`, die Gliederung und Überschriften aus dem RIS über ein Werkzeug, das sie einmal abholt und ablegt, ähnlich `tools/ris_umfang.py`). Nichts davon ist von Hand zu pflegen.

## 2. Reihenfolge der Arbeit

1. **Seiten und Werkzeug (Paket G0):** Gliederung und Überschriften der fünf Gesetze aus dem RIS ablegen, Generator, Seiten, Navigation, Prüfung im Gate (Seitengröße, Links, Zahl stimmt mit `stand.json`).
2. **Kleine Gesetze vollständig (G1):** ZustG (39 fehlende Paragraphen), KSchG (60), AVG (101): Ziel je Gesetz alle Paragraphen erfasst.
3. **B-VG und MRG (G1b):** als weitere Gesetze mit Detailseite, weil sie viele Menschen betreffen (Entscheidung des Maintainers 14. 12. 2026); zuerst Gliederung und Seiten, dann die Lücken schließen.
4. **StGB (G2):** Allgemeiner Teil vollständig, Besonderer Teil nach Abschnitten (Delikte nach dem Muster der vorhandenen Module).
5. **ABGB (G3), in Paketen nach Hauptstücken**, mit Priorität auf das Vertragsrecht: Vertragsabschluss und Willensmängel (§§ 859 bis 879), Kauf, Tausch, Schenkung, Bestandvertrag, Werkvertrag, Dienstvertrag (§§ 1151 ff), Darlehen, Bürgschaft und weitere; danach Sachenrecht, Familienrecht, Erbrecht (Rest), Schadenersatz (Rest), Gemeinsame Bestimmungen.

Jedes Paket: höchstens etwa 40 Paragraphen, ein Modul je zusammenhängender Gruppe, Wortlaut zitiert, Modellierung nur, soweit der Text es hergibt (sonst „zitiert, nicht modelliert“ mit Grund), Lesarten bei Mehrdeutigkeit, Rechtsprechung am RIS gegenprüfen, Mutationstest je bewiesenem Satz.

## 3. Qualitätsregeln für die breite Erfassung

* Nie eine rechtliche Aussage ohne Belegstelle (Gesetzestext oder Rechtssatz, Wortvergleich).
* Ein Paragraph gilt als **erfasst**, wenn er in `stand.json` mit Hash steht und ein Modul ihn zitiert; **modelliert**, wenn das Modul eine Rechenregel oder Wertung mit Satz enthält. Die Seiten zeigen beide Stufen getrennt, damit die Zahl nicht mehr sagt, als sie darf.
* Keine Massenerzeugung ohne Lesen: lieber weniger Paragraphen je Paket, dafür mit Prüfung.
* Das Gate bleibt unverändert streng (Zitate, Hashes, Seitengröße, Mutationstests); es wird nicht gelockert, um die Zahl zu erhöhen.
