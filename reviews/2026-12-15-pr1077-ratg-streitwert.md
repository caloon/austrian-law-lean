# Review PR #1077 (RATG: Streitwert bei Störungsklagen mit Kraftfahrzeug, 15. 12. 2026)

Beitrag von `caterpillr`: neues Modul `AustrianLawLean/RATG/Tarif.lean` (§ 10 Z 1 und Z 1a, § 26a Abs 8 Z 1 RATG), `AustrianLawLean/Fragen/Rechtsanwaltstarif.lean` (drei Fragen), Einträge in `stand.json`, `site/module.md`, `site/befunde.md` und `site/build.py` (Fragen-Gruppe), zwei Gemini-Berichte.

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (auf dem Review-Zweig nach dem Merge mit `main`; Konflikte in `stand.json` und `AustrianLawLean.lean` gelöst).
* **Zahlen am RIS** (`tools/ris.py`, Fassung vom 15. 12. 2026): § 10 Z 1 mit 800 Euro, Z 1a mit 40 Euro (erste Tagsatzung, vor Erörterung, Versäumungs- oder Anerkenntnisurteil, Endbeschluss oder Vergleich), § 26a Abs 8 Z 1 (Klage nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031) und Z 2 (Außerkrafttreten mit Ablauf des 31. Dezember 2033) stimmen mit Code (80 000 und 4 000 Cent, beide Grenzen ausschließend) und Zitaten überein.
* **Mutationstests auf Kopien** (3, alle abgelehnt): obere Grenze 2032 statt 2031 (1 Fehler), untere Grenze 2024 statt 2025 (1 Fehler), 700 statt 800 Euro (4 Fehler).
* **Nicht geprüft:** das VfGH-Erkenntnis G129/2026 im Volltext, die Fragen Satz für Satz, die Aussage, dass der OGH nichts zu § 10 Z 1a entschieden hat.
