# Review: Paket G1a, ZustG vollständig erfasst (14. 12. 2026)

Alle 46 geltenden Dokumente des ZustG sind jetzt „erfasst“ (vorher 13). Sieben neue Module unter `AustrianLawLean/ZustG/`: `Grundsaetze` (§§ 0, 3 bis 7), `Ersatzzustellung` (§§ 14 bis 16), `Sonderzustellung` (§§ 18, 19, 20, 23, 24a), `Ausland` (§§ 11, 12), `ElektronischeZustellung` (§§ 28, 28b, 34, 36, 37, 37a), `Zustelldienste` (§§ 28a, 29, 30, 31, 37b) und `Schlussbestimmungen` (§§ 27, 38 bis 41, Art. 5). Modelliert ist, was der Text als Rechenregel hergibt (etwa § 6 früheste Zustellung, § 7 Heilung, § 16 Ersatzempfänger, § 12 Abs 2 Annahmefrist, § 28b Abs 6 und § 36 Abs 3 Fristen, § 40 Abs 11 und 12); Organisationsvorschriften und der Kopf sind nur zitiert, jeweils mit Begründung unter „Nicht modelliert“. Lesarten mit Beweis zu § 12 Abs 2 (Zustelltag mitgezählt oder nicht), § 16 Abs 1, § 28b Abs 6, § 36 Abs 3. Ein Sonnet-Agent hat das Paket gebaut.

## Eigene Prüfung
* **Gate:** alle 15 Schritte grün (nach dem Merge mit `main`).
* **Gesetzestext am RIS-Cache** (Gesamtfassung ZustG, 13. 12. 2026): § 39, § 40 Abs 11 und 12 samt Anmerkung (Kundmachung 28. 5. 2019), § 27, § 12 Abs 2 und 3, § 16 Abs 1 bis 5, § 36 Abs 1 stimmen mit den Zitaten und den Annahmen der Module überein.
* **Mutationstests auf Kopien** (3, alle abgelehnt): `kostenfrei` mit `<` statt `≤` (Grenze 25 Millionen), Höchstentgelt 8 statt 7 Cent (`Schlussbestimmungen`), Frist in `Ausland.letzterTag` +4 statt +3. Die 82 Mutationen des Agenten habe ich nicht wiederholt.
* **Nicht geprüft:** die Rechtsprechungs-Zitate im Einzelnen (Wortvergleich laut Agent), die übrigen Module Satz für Satz.

## Grenzen
* **Hash von § 0:** `tools/gesamtfassung.py` hasht Kopfdokumente („§ 0“) absichtlich nicht; der Agent hat den Hash von Hand mit `normalisiere_text` über den RIS-Text von `NOR40211382` eingetragen (Hinweis in der `notiz`). Folge: `ris.py stand --hash-pruefen` meldet diesen Eintrag als nicht zu finden. Sauberer wäre, das Werkzeug den Kopf hashen zu lassen; dann entfällt die Handarbeit (offene Folgearbeit). Ich habe den Hash nicht unabhängig nachgerechnet.
* **Rechtsprechung** nicht abgefragt zu §§ 14, 15, 18, 19, 38, 41; die sieben Rechtssätze zu § 40 betreffen ältere Fassungen und sind nicht modelliert.
* **Offen gelassen** (beide Lesarten ausgeführt, keine Entscheidung): „Grund zur Annahme“ in § 16 Abs 1; „übernächstes Jahr“ in § 40 Abs 11; die Fristberechnung nach § 12 Abs 2 verschiebt bei Wochenende oder Feiertag nichts (nicht geprüft).
* **Spannungen** im Text festgehalten: § 39 nennt den aufgehobenen § 32; Zustellzeitpunkt bei Hinterlegung nach § 20; Einlangen gegen Zugriff bei der elektronischen Zustellung.
