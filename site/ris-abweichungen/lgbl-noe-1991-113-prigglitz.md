---
titel: Gemeindewappen Prigglitz (LGBl. NÖ 1991): im Kurztitel „Priglitz“ statt „Prigglitz“
fundstelle: [LGBl. Niederösterreich 1212/28-0](https://ogd.ris.bka.gv.at/Dokumente/LgblNO/LRNI_1991113/LRNI_1991113.html) (Landesgesetzblatt 113/1991, 113. Stück, ausgegeben am 4. Oktober 1991), Abschrift im RIS-Altbestand LgblNO
art: Schreibfehler im Kurztitel (Belegart: Abschrift des Landesgesetzblatts im RIS, Anwendung LgblNO)
ris: `LNO40002618` (Gesetzesnummer 20000324)
modul: AustrianLawLean/Gruppen/GemeindewappenDaten.lean
kurz: Der Kurztitel im RIS lautet „Wappen Gemeindefarben Priglitz“; Langtitel, Wortlaut und das Landesgesetzblatt schreiben „Prigglitz“.
---

## Text im RIS

Kurztitel in „Landesrecht konsolidiert“ (Dokument `LNO40002618`, Wortlaut `LNO40002617`): „Wappen Gemeindefarben Priglitz“. Der Langtitel („Kundmachung über die Verleihung
eines Gemeindewappens und die Genehmigung der Gemeindefarben für die Gemeinde Prigglitz“) und der Wortlaut („der Gemeinde Prigglitz das nachstehend
beschriebene Gemeindewappen verliehen“) schreiben die Gemeinde mit zwei „g“ (Abfrage am 18. 12. 2026).

## Text im Landesgesetzblatt

**Belegart:** Der Beleg ist die Abschrift des Landesgesetzblatts für Niederösterreich im RIS-Altbestand (Anwendung `LgblNO`, Dokument
[`LRNI_1991113`](https://ogd.ris.bka.gv.at/Dokumente/LgblNO/LRNI_1991113/LRNI_1991113.html)), nicht das gedruckte Blatt und kein PDF des Landesgesetzblatts.
Dort trägt die Kundmachung (Gliederungszahl 1212/28-0, Kundmachung 113/91, ausgegeben am 4. Oktober 1991, Jahrgang 1991, 113. Stück) den Titel
„Kundmachung über die Verleihung eines Gemeindewappens und die Genehmigung der Gemeindefarben für die Gemeinde Prigglitz“; im Text heißt es: „… der
Gemeinde Prigglitz das nachstehend beschriebene Gemeindewappen verliehen“.

Die Schreibung „Priglitz“ steht also nur im Kurztitel der konsolidierten Fassung im RIS. Die Gemeinde heißt Prigglitz.

## Was das Modell tut

Die Gruppe [Gemeindewappen und Gemeindefarben in Niederösterreich](../gesetze/gruppen/gemeindewappen-noe.html) führt den Ort aus dem Kurztitel („Priglitz“, `ort`) und die
Gemeinde aus dem Wortlaut („Prigglitz“, `gemeinde`); der Kurztitel bleibt in den Daten unverändert. Die Prüfung `gemeindeImTitel` zeigt den Unterschied als `nein`
(Hinweis, kein Verstoß). Die Zuordnung zur Gemeinde Prigglitz steht mit Beleg in `tools/gesetzesgruppen.py` (`GW_ZUORDNUNG`).
