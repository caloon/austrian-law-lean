---
titel: Gemeindewappen Altenmarkt an der Triesting (LGBl. NÖ 1983): im Wortlaut fehlt das Leerzeichen („an derTriesting“)
fundstelle: [LGBl. Niederösterreich 1211/53-0](https://ogd.ris.bka.gv.at/Dokumente/LgblNO/LRNI_1983123/LRNI_1983123.html) (Landesgesetzblatt 123/1983, 123. Stück, ausgegeben am 14. Oktober 1983), Abschrift im RIS-Altbestand LgblNO
art: Fehlendes Leerzeichen im Wortlaut (Belegart: Abschrift des Landesgesetzblatts im RIS, Anwendung LgblNO)
ris: `LNO40002359`, Wortlaut `LNO40002358` (Gesetzesnummer 20000250)
modul: AustrianLawLean/Gruppen/GemeindewappenDaten.lean
kurz: Der Wortlaut im RIS schreibt „Marktgemeinde Altenmarkt an derTriesting“; das Landesgesetzblatt schreibt „an der Triesting“.
---

## Text im RIS

Im Wortlaut der Kundmachung in „Landesrecht konsolidiert“ (Wortlaut `LNO40002358`, Kurz- und Langtitel `LNO40002359`, Gesetzesnummer 20000250) steht: „… der Marktgemeinde Altenmarkt an
derTriesting, Verwaltungsbezirk Baden, das nachstehend beschriebene Wappen verliehen“ (Abfrage am 18. 12. 2026). Kurztitel und Langtitel schreiben „Altenmarkt
an der Triesting“.

## Text im Landesgesetzblatt

**Belegart:** Der Beleg ist die Abschrift des Landesgesetzblatts für Niederösterreich im RIS-Altbestand (Anwendung `LgblNO`, Dokument
[`LRNI_1983123`](https://ogd.ris.bka.gv.at/Dokumente/LgblNO/LRNI_1983123/LRNI_1983123.html)), nicht das gedruckte Blatt und kein PDF des Landesgesetzblatts.
Dort (Gliederungszahl 1211/53-0, Kundmachung 123/83, ausgegeben am 14. Oktober 1983, Jahrgang 1983, 123. Stück) lautet derselbe Satz: „… der Marktgemeinde
Altenmarkt an der Triesting, Verwaltungsbezirk Baden, das nachstehend beschriebene Wappen verliehen“; auch Titel und Kopf nennen „Altenmarkt an der Triesting“.

Das Leerzeichen fehlt also nur in der konsolidierten Fassung im RIS. Der Fehler ändert nichts am Inhalt; er fällt auf, weil der Name als Zeichenkette gelesen wird.

## Was das Modell tut

Die Gruppe [Gemeindewappen und Gemeindefarben in Niederösterreich](../gesetze/gruppen/gemeindewappen-noe.html) liest den Namen der Gemeinde aus dem Wortlaut
unverändert („Altenmarkt an derTriesting“, `gemeinde`) und führt daneben den Namen aus dem Titel („Altenmarkt an der Triesting“, `gemeindeTitel`). Die Prüfung des
Namens im Wortlaut zeigt den Unterschied als Hinweis (kein Verstoß); die Zuordnung zur Gemeinde läuft über den Namen im Titel (`gemeindeImTitel` ist `nein`).
