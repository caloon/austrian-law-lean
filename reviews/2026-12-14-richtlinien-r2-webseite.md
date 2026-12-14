# Review: agy-PR #1016 (Richtlinien R2, Webseite „Richtlinien“)

Stand 14. 12. 2026. Bezieht sich auf `konzepte/bmf-richtlinien.md`, Abschnitt 5e. Inoffiziell, keine Rechtsauskunft.

## Was der PR tut

- Neu: `site/richtlinien.md` (Oberseite: Rechtsstatus, Kennzeichnung „nach Gesetz / nach Richtlinie“, Abrufdatum, Hash und Prüfung, Gruppentabelle, Haftung und Lizenz), `site/richtlinien/bmf.md` (Gruppenseite mit Tabelle der verwendeten Stellen aus dem Register), je Richtlinie eine Unterseite ohne Wortlaut-Volltext (fünf Stück), `tools/richtlinien_seite.py` (Erzeugung und Bauprüfung), 6 neue Tests, Ein-Wort-Eintrag „Richtlinien“ in der Kopfnavigation, zwei Sätze in `README.md` (Haftungsausschluss unverändert oben).
- Eine neue Gruppe braucht nur einen Eintrag in `gruppen.json`, ihre Registerdatei und eine Textdatei.
- Bauprüfung bricht mit Fehler ab, wenn eine Datei aus `dateien` fehlt, ein Pflichtfeld fehlt oder ein Platzhalter eine unbekannte Gruppe nennt.

## Prüfung

- **Texte gelesen:** Rechtsstatus entspricht dem belegten Teil von Konzept Abschnitt 3; die genannten Rechtsprechungsstellen (OGH RS0109975, 9 ObA 96/22s, VwGH 2003/14/0053 und andere) stehen in `Grundlagen/Auslegungsquellen.lean`, Treu und Glauben und § 118 BAO sowie Unbilligkeitsverordnung stehen im Konzept. Lizenz wie in `gruppen.json` (CC0 1.0, Namensnennung „Quelle: Bundesministerium für Finanzen, Findok“). Der Stand der Lean-Modellierung ist ehrlich als „erster Baustein, Rest folgt“ beschrieben.
- **Seite im Browser angesehen** (lokal gebaut): Tabelle, Links und Kopfnavigation in Ordnung; die Navigation umbricht bei 1280 px in zwei Zeilen, wie schon vorher die letzten Einträge.
- **Gate, alle Exitcode 0:** build, Quellen, Axiome, RIS-, Richtlinien- (37), Verweise- und HTTP-Tests, Snapshots, Links, Kernlogik, Seitengröße, Dot, Negativkontrollen (25).
- **Mutationstests:** Dateiprüfung im Register mit fehlender Datei → Bauprüfung meldet Fehler; Dateiprüfung abgeschaltet → zwei Tests schlagen an.

## Anmerkung zu `verify/seitengroesse.json`

Der Navigationseintrag macht jede Seite um den Link „Richtlinien“ größer. Die Grenzen der 43 Seiten, die bereits Ausnahmen sind, wurden deshalb um genau diesen Zuwachs angehoben (+37 beziehungsweise +40 Byte), wie schon beim Eintrag „Einordnung“; neue Ausnahmen gibt es nicht, keine Seite unter der 60-KB-Grenze hat sie überschritten, die neuen Seiten liegen bei 4 bis 18 KB.

## Issue-Kandidaten, CORRECTIONS.md-Kandidat

Keine.
