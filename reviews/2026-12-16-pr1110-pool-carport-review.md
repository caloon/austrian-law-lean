# Review PR #1110 (Bauordnungen: Schwimmbecken und Carport, kleineres Vorhaben nie strenger, 16. 12. 2026)

Beitrag eines vertrauten Committers: neues Modul `AustrianLawLean/Bauordnung/SchwimmbeckenCarportMonoton.lean` (zwei Allaussagen „kleiner nie strenger“ für Schwimmbecken und Carport in allen neun Bauordnungen, Folgerungen, Gegenbeispiel Steiermark), zwei Fragen in `AustrianLawLean/Fragen/Bauen.lean`, Hinweis im Kopf von `Bauordnung/GartenhausMonoton.lean`, Einträge in `site/befunde.md`, `site/module.md` und `AustrianLawLean.lean`, zwei Prüfberichte.

## Review-Ergebnis
* **Recht:** Die Schwellen für Becken und Carport in den neun Querschnitten stimmen mit den Texten im Zwischenspeicher überein (Wien § 62a Z 22 und Z 13, NÖ § 17 Z 2, Oö § 25 und § 26, Steiermark §§ 19, 20, 21, Tirol § 28 Abs 2 lit h, Kärnten § 7 Abs 1 lit a Z 6 und 17, Burgenland § 16 Abs 3 Z 2 und 3, Vorarlberg § 19 lit e). Richtung, Verknüpfung und `none` bei Schweigen des Textes sind richtig. Funde der Klassen 1 und 2: keine.
* **Sätze:** Die Allaussagen beweisen genau „nicht strenger“ (`rang` klein ≤ `rang` groß), die Voraussetzung ist erfüllbar, die Ordnung ist durch `strenger_beispiel_pool_carport` als echt belegt; Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* **Klasse 4 (sechs Prosa-Funde), im Review-Commit behoben:** Abstandsflächen-Aussage in `site/befunde.md` auf die Steiermark beschränkt und als Modelllücke gekennzeichnet, leere Länder genannt; Vorarlberger Carport (`none`) im Modulkopf ergänzt; Lücken der Beckenfrage vollständig (Burgenland); Verweis auf `StmkBauG.carport_einfriedung_randfaelle` in der Carport-Frage; überholte Zeile im zweiten Prüfbericht korrigiert.
* **Review-Commit:** siehe Verlauf des Zweigs `pr-1110` („Review PR 1110“).

## Nachfolgearbeit
* **Klasse 3:** Die Voraussetzung eingehaltener Abstandsflächen gilt für alle neun Länder, ist nach einer Stichprobe an sechs Grenzpaaren (Carport) aber nur in der Steiermark nötig. Ein stärkerer Satz: acht Länder ohne Voraussetzung, Steiermark mit. Nicht nötig für den Merge; das Gartenhaus-Modul hat dieselbe Form.

## Gate
Gate: volles Gate grün (wird nach dem Review-Commit vom Maintainer gefahren).

## Nicht geprüft
* Gate und Webseitenbau (`check_links`) im Review; Namen in Code-Schrift nur von Hand verglichen.
* Die übrigen Vorhaben und die Köpfe der Querschnitte (Fassungen, Dokumentnummern), die der PR nicht ändert.
* Ob ein Carport nach Landesrecht Gebäude, Schutzdach, Flugdach oder überdachter Stellplatz ist (unbestimmter Rechtsbegriff, in den Querschnitten als Anwendung offengelegt).
* Ob die Steiermark ohne eingehaltene Abstandsflächen rechtlich die Bewilligung ergäbe; keine RIS-Abfrage, keine Judikatur.
* Mutationsprüfung: nicht möglich, das neue Modul enthält keine Definitionen.
