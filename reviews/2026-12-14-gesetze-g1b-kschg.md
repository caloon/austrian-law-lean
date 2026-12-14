# Review: Paket G1b, KSchG erste Hälfte (14. 12. 2026)

27 weitere KSchG-Dokumente sind erfasst (§§ 0, 4, 5a bis 5d, 6b, 6c, 7, 7a bis 7d, 8, 9d, 10 bis 12, 13a, 25a bis 25d, 26d, 27, 27a, 27c); der Auftrag nannte irrtümlich 31, die Liste hatte 27. Das KSchG steht damit bei 48 von 81 Dokumenten (vorher 21). 14 neue Module unter `AustrianLawLean/KSchG/`: `Gesetzeskopf`, `Ruecktrittsfolgen`, `Verzug`, `Angeld`, `Werkleistungen`, `Informationspflichten`, `Reparaturinformation`, `Gewinnzusagen`, `Zusatzzahlungen`, `Vertretungsmacht`, `Sicherungsverbote`, `Auslandsbezug`, `Interzession`, `Verbesserungsort`. Dazu fünf ABGB-Verweisnormen in `stand.json` (nur zitiert). Ein Sonnet-Agent hat das Paket gebaut.

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`).
* **Gesetzestext am RIS-Cache** (Gesamtfassung KSchG, 13. 12. 2026): § 7a, § 7b Satz 1 und 2, § 7d Abs 1 bis 3 (samt dem Wortlaut „kann der Verbraucher vom Vertrag zurückzutreten“, im RIS so), § 10 Abs 1 und 2, § 25d Abs 1 stimmen mit den Zitaten überein.
* **Mutationstests auf Kopien** (3, alle abgelehnt): `gesetzlicheFrist` 31 statt 30 (`Verzug`), Kürzung bei unterbliebener Verständigung 0 statt Zeitraum (`Interzession`), Anspruch ohne Abzug des bewiesenen Befreiungsbetrags (`Sicherungsverbote`). Die 366 Mutationen des Agenten (211 Sätze, alle gebrochen) habe ich nicht wiederholt.
* **Nicht geprüft:** Rechtsprechungs-Zitate im Einzelnen, Satz-für-Satz-Lesen der übrigen Module.

## Grenzen
* **Rechtsprechung:** bei § 10 (22 Treffer), § 25c (25), § 25d (14) und § 5c (13) nur die ersten zehn Rechtssätze gelesen; Entscheidungstexte nicht gelesen; zu §§ 5a, 6c, 7a bis 7d, 9d, 13a, 25a, 26d, 27c keine Treffer. § 5a bis 5d: Treffer betreffen großteils Vorfassungen.
* **§ 0** ist von Hand gehasht (wie ZustG § 0), `--hash-pruefen` meldet ihn als nicht zu finden.
* **Offene Lesarten** (beide ausgeführt, keine Entscheidung): § 7b „Auswahlmöglichkeit“, § 7c Abs 2 Satz 3, § 5d Tagzählung, § 8 „untunlich“, § 25a Z 1.
* **Seitengröße:** `spannungen.html` liegt knapp unter 60 KB; jede weitere Spannung mit Rechtsprechung (`###`-Eintrag) kann sie reißen. Beim ABGB deshalb Wortlautfragen als Aufzählungspunkte führen, bei Bedarf die Seite zerlegen.
* Die zweite Hälfte (§§ 28 ff., Artikel) fehlt noch.
