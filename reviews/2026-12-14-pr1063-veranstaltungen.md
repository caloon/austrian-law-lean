# Review: PR #1063 (caterpillr), Veranstaltungsgesetze Niederösterreich, Steiermark und Kärnten (14. 12. 2026)

Drei neue Landesgesetze: `NOeVAG/Anzeige.lean` (§§ 4, 12, 14), `StmkVAG/Anzeige.lean` (§§ 2, 7, 8, 9, 29), `KtnVAG/Anzeige.lean` (§§ 6, 15, 30), dazu `Fragen/LandesVeranstaltungen.lean` (6 Fragen), ein Befund und 11 Normen in `stand.json`. Geprüft ist der PR-Stand 5dbaa131. Die drei Reviews im PR habe ich gelesen, aber nicht übernommen.

**Entscheidung: mergen, mit den Korrekturen auf diesem Branch.** Kein Fund der Klasse 1. Ein Fund der Klasse 2 (falsche Angaben zur Rechtsprechung) ist behoben. Die Lesart zum „oder“ in § 2 Z 9 Stmk. bleibt als ISSUE-A offen.

## Hindernisse und was geändert wurde
Hindernis am PR-Stand war nur Fund 1; er ist behoben. Keine bestehende Definition wurde geändert. Geändert:
* **Köpfe aller drei Module:** Rechtsprechung mit den Normkürzeln des RIS neu gesucht und eingetragen; Hinweis, dass die Gesetze nur für öffentliche Veranstaltungen gelten; Ausnahmen genauer.
* **`StmkVAG/Anzeige.lean`:** Gegenlesart `kleinTatsachenEineZahl`, Sätze `lesarten_klein_verschieden_gdw`, `klein_beide_dann_eine`, `klein_eine_zahl_und_gross`; Lesart im Befund und bei `verfahren` genannt; Felder für Beginn und Ende erklärt (angebrochene Stunden, Zählung nach Mitternacht).
* **`KtnVAG/Anzeige.lean`:** Annahme 3 (keine Verschiebung des Fristendes), § 16 Abs 3, zweite Alternative des § 6 Abs 1 lit b, VfGH zum Karfreitag; neuer Satz `versagungsfrist_werte`.
* **`NOeVAG/Anzeige.lean`:** Begründung der Reihenfolge der Stellen, § 33 statt § 32 AVG für die Verschiebung auf den nächsten Werktag; neuer Satz `nachreichungsfrist_werte` und ein Beispiel zu § 4 Abs 1 Z 2 lit c.
* **Fragen und `site/befunde.md`:** „öffentlich“, die offene Lesart, die Genehmigungsfiktion (§ 15 Abs 7 Ktn.); Code-Zeichen aus den Antworten entfernt, weil die Seite sie roh anzeigt.
* **`stand.json`:** § 16 Ktn. mit Hash und sieben Abfragen zur Rechtsprechung. **`site/build.py`:** Thema der drei Verzeichnisse und der Fragenseite (6, Strafe und Verwaltung), sonst stünden sie unter „Weitere“.
* **Konflikt** mit `main` eaf13f03 nur in `stand.json`, mit einem Dreiwege-Merge je Eintrag gelöst (12 Normen und 7 Judikatureinträge neu). In den übrigen Listen sind beide Seiten vollständig.

## Prüfung
* **Gate:** nach dem Merge mit `main` eaf13f03 alle 15 Schritte mit Ausgang 0.
* **Gesetzestext:** alle Paragraphen der drei Gesetze am 14. 12. 2026 frisch aus dem RIS geholt. Dokumentnummern wie im PR; `stand --hash-pruefen`: 11 Normen, 0 geändert. Alle Zahlen stimmen: 3 000 und 50 000, vier und acht, zwei und vier Wochen, 7 000 Euro und sechs Wochen (NÖ); 300 und 20 000, 8 bis 23 Uhr, drei Tage, zwei und sechs Wochen, drei Monate, 15 000 Euro (Stmk.); 14 Tage, ein und zwei Monate, 10 Tage, drei und sechs Wochen, 7 260 Euro (Ktn.). Sechs tragende Paragraphen haben auch zum Stichtag 1. 7. 2027 dieselbe Dokumentnummer, eine kundgemachte Änderung steht also nicht im RIS. Schlussbestimmungen: kein Übergangsrecht, das die modellierten Fristen ändert.
* **Verordnungen:** Steiermärkische Veranstaltungsverordnung 2026, LGBl. Nr. 72/2026 (in Kraft seit 30. Juli 2026), mit Erläuterungen und den Formularen 3 und 4; sie ändert keine Frist und keine Schwelle. In Niederösterreich und Kärnten unter dem Titel keine einschlägige gefunden.
* **Zitate:** 51 Stellen des PR (ab zwölf Zeichen) maschinell mit dem Gesetz verglichen; 49 stehen wörtlich dort, zwei sind Umschreibungen in Anführungszeichen. Nach den Änderungen stehen alle 49 wörtlich dort, auch `tools/zitate.py` ohne Fund.
* **Rechtsprechung im Volltext oder Rechtssatz:** VwGH 2007/05/0180, 2008/02/0416, Ra 2022/02/0217, Ra 2024/02/0025; VfGH G 110/2024, E 1396/2026, E 120/2024; LVwG Niederösterreich LVwG-S-2478/001-2023, LVwG-S-2024/001-2022, LVwG-S-1809/001-2021, LVwG-S-2545/001-2016, LVwG-AV-1260/001-2022, LVwG-AV-1184/001-2024, LVwG-AV-431/002-2026; LVwG Steiermark LVwG 30.15-3633/2023.
* **Fristen nachgerechnet:** Für jeden Beginn von 2024 bis 2060 sind ein Monat zurück mindestens 28 und zwei Monate mindestens 59 Tage. „Sicher verspätet“ (weniger als 28 oder 59 Tage) hat also die richtige Richtung, 28 und 59 sind scharf.
* **Semantik:** Gefährdung ist durchgehend Wertung; Feststehendes schlägt offen; 22 bis 2 Uhr ist nicht klein; genau 20 000 ist nicht groß.
* **Mutationstests auf Kopien:** 84 Mutationen der Definitionen (Grenzen ±1, Verknüpfungen, gestrichene Bedingungen). Am PR-Stand passen 78 davon, 72 abgelehnt; **überlebt** haben sechs (dreimal die Nachreichungsfrist in NÖ, die Schaumparty in § 4 Abs 1 Z 2 lit c, die Frist bei offener Verfahrensart, die Versagungsfrist für lit i und j). Nach den Änderungen 84 von 84 abgelehnt. Die Kontrolle ohne Mutation läuft in allen drei Dateien durch.
* **Verbotenes:** kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug.`, `implemented_by`.
* **Webseite:** gebaut und in hell, dunkel und 390 px geladen (nicht jede Kombination einzeln angesehen): Fragenseite, Befund, die drei Inhaltsseiten. Keine aus Zeilenanfängen entstandenen Listen, nichts breiter als der Schirm; 1370 lokale Links auf 19 Seiten, keiner defekt (ohne Links in die API-Dokumentation).

## Funde
1. **Klasse 2, behoben: Rechtsprechung.** Die Köpfe sagten „Lvwg und VwGH ohne Treffer“ und „Keine Entscheidung zu § 4, § 12 oder § 14 gefunden“. Gesucht war mit dem Gesetzestitel; das RIS führt die Gesetze als `VeranstaltungsG NÖ 2007` (VwGH 12, LVwG 37 Dokumente), `VeranstaltungsG Stmk 2012` (12 und 12) und `VeranstaltungsG Krnt 2010` (3 und 0). Zu § 12 Abs 1 Z 1 NÖ entschied der VwGH am 27. 5. 2009, 2007/05/0180. Zu Ra 2022/02/0217 hieß es, der Beschluss gehe nicht über den Wortlaut hinaus. Das stimmt nicht: Nach Rn 22 ist eine verspätete Anzeige zu behandeln, und erst die Zurückweisung macht daraus eine Veranstaltung ohne Anzeige (§ 29 Abs 1 Z 5).
2. **Klasse 3, ISSUE-A: „oder“ in § 2 Z 9 Stmk.** Das Modell verlangt beide Zahlen höchstens 300, gegen den näherliegenden Wortlaut. Im Kopf und in der Frage war das als Lesart oder „Offen“ gekennzeichnet, im Befund, bei `verfahren` und in `site/befunde.md` nicht. Das amtliche Formular (Anlage 3 zu LGBl. Nr. 72/2026) nennt nur die erwartete Zahl, ein Leitfaden auf der Website der Stadt Graz (2014) lässt eine Zahl genügen. Für die strengere Lesart spricht die sonst mögliche Überschneidung mit der Großveranstaltung. Rechtsprechung und Materialien habe ich nicht gefunden. Die Folge der strengeren Lesart ist eine längere Frist (sechs statt zwei Wochen), keine versäumte.
3. **Klasse 3, behoben: Öffentlichkeit.** Alle drei Gesetze gelten nur für öffentliche Veranstaltungen. Weder Köpfe noch Fragen (Kinderfest, Sommerfest) sagten das.
4. **Klasse 3, behoben: Versagungsfrist in Kärnten.** „Endet vor dem Beginn“ gilt nur ohne Verschiebung des Fristendes. Mit § 33 Abs 2 AVG endet die Frist für lit i und j zu Ostern oder Weihnachten am Tag des Beginns oder einen Tag danach (69 von 13 505 Tagen von 2024 bis 2060; Beispiel 19. März und 2. April 2024). Ob die Regel hier gilt, ist offen (vergleiche #934).
5. **Klasse 4, behoben:** die übrigen Änderungen oben (§ 8 Abs 3 Ktn. ohne Hinweis auf die Aufhebung durch VfGH G 110/2024, § 32 statt § 33 AVG, § 16 Abs 3 Ktn., „mehr als“ in § 6 Abs 1 lit b Ktn., Uhrzeit nach Mitternacht, sechs überlebende Mutanten).

## Grenzen
* Die Materialien zum Steiermärkischen Veranstaltungsgesetz 2012 (Landtag, EZ 1304/1 und 1304/5) habe ich nicht gefunden, Kommentare nicht gelesen. Formular und Leitfaden binden Gerichte nicht.
* Von den übrigen Entscheidungen zu den drei Gesetzen kenne ich nur die Normenliste (vor allem zu Betriebsstätten, Glücksspiel und Lärm).
* Nicht geprüft: die nicht modellierten Teile, vor allem § 7 Abs 1 Z 1 bis 3 Stmk. (Veranstaltungen in bewilligten Stätten), § 10 NÖ und §§ 9 bis 14 Ktn. Für solche Fälle ist das Ergebnis des Modells nicht belastbar; die Köpfe sagen es.
* Die Mutationen sind von Hand gewählt, kein vollständiger Lauf.
