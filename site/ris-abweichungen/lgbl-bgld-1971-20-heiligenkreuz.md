---
titel: Heiligenkreuz im Lafnitztal (LGBl. Nr. 20/1971): im Wortlaut „Heiligekreuz“ statt „Heiligenkreuz“
fundstelle: [LGBl. Burgenland Nr. 20/1971](https://apps.bgld.gv.at/web/landesrecht.nsf/0/EAD2F8FE16D9A152C1257FB000335811/%24FILE/7%20St%C3%BCck%201971%20LGBl%2015-23.pdf?Open), 7. Stück, Seite 53, ausgegeben und versendet am 25. Juni 1971
art: Schreibfehler im Wortlaut (§ 1), nicht im Titel
ris: Gesetzesnummer 20000410 (Dokument LBG40006226, § 1)
modul: AustrianLawLean/Gruppen/MarktStadtDaten.lean
kurz: Der Titel im RIS nennt die Gemeinde „Heiligenkreuz im Lafnitztal“, § 1 schreibt „Heiligekreuz im Lafnitztal“.
---

## Text im RIS

Kurztitel und Langtitel nennen „Heiligenkreuz im Lafnitztal“. § 1 ([RIS, Dokument LBG40006226](https://www.ris.bka.gv.at/eli/lgbl/BU/1971/20/P0/LBG30000439)) lautet im RIS: „Der Gemeinde Heiligekreuz im Lafnitztal wird das Recht zur Führung der Bezeichnung „Marktgemeinde“ verliehen“ (Abfrage am 18. 12. 2026).

## Text im Landesgesetzblatt

Auf Seite 53 des 7. Stücks 1971 ([PDF der Landesregierung](https://apps.bgld.gv.at/web/landesrecht.nsf/0/EAD2F8FE16D9A152C1257FB000335811/%24FILE/7%20St%C3%BCck%201971%20LGBl%2015-23.pdf?Open)) steht unter Nummer 20: ‚Verordnung der Burgenländischen Landesregierung vom 12. Mai 1971, betreffend die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die Gemeinde Heiligenkreuz im Lafnitztal‘ und in § 1: ‚Der Gemeinde Heiligenkreuz im Lafnitztal wird das Recht zur Führung der Bezeichnung „Marktgemeinde“ verliehen.‘ Die Verordnung tritt mit 1. Juni 1971 in Kraft.

Der Fehler „Heiligekreuz“ steht also nur im RIS (ein Fehler bei der Übernahme in das RIS), nicht im Landesgesetzblatt.

## Was das Modell tut

Der Wortlaut des RIS bleibt in den Daten der Gruppe [Markt- und Stadterhebungen der Länder](../gesetze/gruppen/markt-stadterhebung.html) unverändert (`gemeinde := "Heiligekreuz im Lafnitztal"`); daneben steht die Lesart „Heiligenkreuz im Lafnitztal“ (`lesarten`). Mit ihr zählt die Gemeinde in den Sätzen über doppelte Verleihungen und auf der Karte als Heiligenkreuz im Lafnitztal. Die Prüfung `gemeindeImTitel` zeigt den Unterschied als `nein` (Hinweis, kein Verstoß).
