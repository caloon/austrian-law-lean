---
titel: Jennersdorf (LGBl. Nr. 10/1977): im Titel „Jennerdorf“ statt „Jennersdorf“
fundstelle: [LGBl. Burgenland Nr. 10/1977](https://apps.bgld.gv.at/web/landesrecht.nsf/0/A30019B9ABB2BEBEC1257FB20030015D/%24FILE/5%20St%C3%BCck%201977%20LGBl%2010.pdf?Open), 5. Stück, ausgegeben und versendet am 23. Feber 1977
art: Schreibfehler im Kurztitel und im Langtitel (im Wortlaut § 1 richtig)
ris: Gesetzesnummer 20000424 (Dokument LBG30000453)
modul: AustrianLawLean/Gruppen/MarktStadtDaten.lean
kurz: Kurz- und Langtitel im RIS schreiben die Stadt „Jennerdorf“; der Wortlaut in § 1 und das Landesgesetzblatt schreiben „Jennersdorf“.
---

## Text im RIS

Der Kurztitel lautet „Verleihung des Rechtes zur Führung der Bezeichnung „Stadtgemeinde“ an die Marktgemeinde Jennerdorf“, ebenso der Langtitel ([RIS, Dokument LBG30000453](https://www.ris.bka.gv.at/eli/lgbl/BU/1977/10/P0/LBG30000453)); § 1 (Dokument LBG40006258) schreibt dagegen: „Der Marktgemeinde Jennersdorf wird das Recht zur Führung der Bezeichnung „Stadtgemeinde“ verliehen“ (Abfrage am 18. 12. 2026).

## Text im Landesgesetzblatt

Das 5. Stück 1977 ([PDF der Landesregierung](https://apps.bgld.gv.at/web/landesrecht.nsf/0/A30019B9ABB2BEBEC1257FB20030015D/%24FILE/5%20St%C3%BCck%201977%20LGBl%2010.pdf?Open)) ist am 23. Feber 1977 ausgegeben und versendet worden. Nummer 10 heißt dort „Verordnung der Burgenländischen Landesregierung vom 26. Jänner 1977 betreffend die Verleihung des Rechtes zur Führung der Bezeichnung „Stadtgemeinde“ an die Marktgemeinde Jennersdorf“ (so schon im Inhaltsverzeichnis); § 1 lautet „Der Marktgemeinde Jennersdorf wird das Recht zur Führung der Bezeichnung „Stadtgemeinde“ verliehen.“ § 2: in Kraft mit 1. März 1977.

Der Fehler „Jennerdorf“ steht nur im Titel des RIS.

## Was das Modell tut

Die Gruppe [Markt- und Stadterhebungen der Länder](../gesetze/gruppen/markt-stadterhebung.html) liest die Gemeinde aus dem Wortlaut (§ 1: Jennersdorf); der Titel des RIS steht unverändert daneben (`titelGemeinde`). Die Prüfung `gemeindeImTitel` zeigt den Unterschied als `nein` (Hinweis, kein Verstoß); die Karte ordnet die Stadt der Gemeinde Jennersdorf zu.
