# USA, Kanada und Italien: das Recht eines ganzen Landes in Lean

[← Verwandte Projekte](verwandte.md)

Anfang Dezember 2026 sind drei Projekte erschienen, die das Recht eines ganzen Landes in Lean 4 schreiben. Stand: 9. 12. 2026,
gelesen wurden die Repositorien, ihre Beschreibungen und Teile des Codes, nicht jede Ergebnisdatei. Was sie gemeinsam von diesem
Projekt unterscheidet, steht auf der Übersicht unter [Was anders ist](verwandte.md#was-anders-ist).

**USA: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)**, mit dem Beitrag
[Logical errors in US law](https://lexifina.com/blog/logical-errors-in-us-law). Das Vorbild der beiden anderen.
Erfasst ist das geltende Bundesrecht (Verfassung, United States Code, Code of Federal Regulations, Gesetze außerhalb
des Code, Rechtsakte des Präsidenten, Leitsätze des Supreme Court, Verwaltungsleitlinien), zusammen 3,2 Millionen
Bestimmungen, dazu 27 Bundesstaaten. Vier Schichten: Struktur (jede Bestimmung als Lean-Wert), Verweise (je Liste ein
Satz, dass jeder Verweis auf eine bestehende, geltende Bestimmung zeigt), Fehler, Regeln. Die 65 288 Fehler sind in
fünf Familien geordnet: Verweis, Nummerierung, Wortlaut, Logik, überholt. 26 199 davon sind in Lean bewiesen, die
übrigen mechanisch gefunden oder beim Lesen (darunter 1 516 Logikfehler, jeweils von einer zweiten Lesung bestätigt,
aber nicht bewiesen). Die Regelschicht hält jede Regel als typisierte Norm (Pflicht, Verbot, Erlaubnis, Befugnis,
Recht, Ausnahme, Definition, Strafe …) mit wörtlichem Zitat fest; ein Satz je Paragraph prüft, dass jeder Unterabsatz
mit eigenem Text eine Eintragung hat oder als „nicht gelesen“ markiert ist. Lean 4.35 ohne Mathlib; der Bau braucht
etwa 30 GB Speicher.

**Kanada: [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law).** Alle konsolidierten
Bundesgesetze und Verordnungen, englisch und französisch (11 748 Rechtsakte, 269 084 Sections). Grundlage ist das
amtliche XML, in dem Verweise schon ausgezeichnet sind. Je Rechtsakt beweist ein Satz mit decide die genaue Liste
der Verweise, die ins Leere gehen; 132 solche Verweise sind bewiesen. Dazu kommen ausführbare Prüfungen, ausdrücklich
als „nicht bewiesen“ beschriftet: doppelte Nummern, Abweichungen zwischen englischer und französischer Fassung, Verweise
im Fließtext. Bemerkenswert sind drei Dinge. Erstens wird die Präzision jeder Prüfung an einer geschichteten
Zufallsstichprobe von Hand gemessen und mit allen Urteilen veröffentlicht (Verweise im Fließtext: 232 von 240 richtig,
Schwelle 95 %). Zweitens hat ein Leser in der ersten veröffentlichten Fassung Fehler im Modell gefunden; alle Zahlen
haben sich geändert, und [CORRECTIONS.md](https://github.com/richardsondx/lean-canadian-law/blob/main/CORRECTIONS.md)
stellt alte und neue Zahlen nebeneinander. Drittens wurde ein Gesetzentwurf vor dem Beschluss geprüft (Bill C-43,
Budgetbegleitgesetz): 276 Änderungsanordnungen auf das Modell des Einkommensteuergesetzes angewandt, dann geprüft,
ob die Ziele existieren und die neuen Verweise auflösbar sind. Ein Pilot der Regelschicht (Strafgesetzbuch,
Einkommensteuergesetz) kennt Kanten zwischen Bestimmungen: „subject to“, „notwithstanding“, „for greater certainty“,
Ausnahme, Fiktion; Beträge als exakte Brüche, Formeln als Ausdrücke. Erzeuger, Prüfer und Richter sind getrennte
Agenten. Seit 9. 12. 2026 gibt es eine erste Stufe dieser Regelschicht für eine ganze Leistung, den Canada Workers
Benefit (41 Regeln mit Formeln): Eine unabhängige zweite Lesung fand in 5,2 % der Felder Fehler, die danach behoben
wurden, und neun Fälle, die unabhängig aus dem Gesetz gerechnet sind, gehen in Lean genau auf.

**Italien: [dg996/dvns-law](https://github.com/dg996/dvns-law)**, mit der Seite
[dovevannoinostrisoldi.com/studi/dvns-law](https://dovevannoinostrisoldi.com/studi/dvns-law). Staatliches Recht seit
1861 und Regionalrecht, 245 190 Rechtsakte (96,9 % des Bestands). In Lean steht eine einzige Regel: Ein Verweis muss
auf eine Bestimmung zeigen, die existiert und gilt. Jeder der 1 658 veröffentlichten Fehler ist ein Satz, der mit
decide geprüft wird, und jeder ist am amtlichen Text nachgesehen. Die Fehler sind „sicher“ oder „wahrscheinlich“
eingestuft, je nach gemessener Präzision der Klasse und danach, ob es einen konsolidierten Text gibt. Neben Verweisen
auf Aufgehobenes gibt es billige Textprüfungen: wiederholte Wörter („di di“), unmögliche Daten („31 aprile“), Fristen,
die bei der Kundmachung schon abgelaufen waren, und Verweise, die 2027 brechen, weil ihr Ziel schon mit einem
Ablaufdatum aufgehoben ist. Die Hochrechnung (rund 17 400 Absätze mit Fehler, 9 000 bis 32 900) stammt aus einer
Doppellesung von 400 Absätzen, die beide Male derselbe KI-Agent gemacht hat; das Projekt sagt selbst, dass die
Unabhängigkeit der Lesungen begrenzt ist.

[← Verwandte Projekte](verwandte.md)
