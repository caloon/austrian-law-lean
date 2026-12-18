# Abweichungen im RIS

*Inoffiziell, keine Rechtsauskunft.*

Authentisch kundgemacht ist Bundesrecht im **Bundesgesetzblatt** (BGBl), seit 2004 elektronisch im RIS. Das Projekt liest
aber meist den Text aus „Bundesrecht konsolidiert“, der Datenbank im RIS, die Gesetze und Verordnungen in der jeweils
geltenden Fassung aufbereitet. Diese Seite sammelt Stellen, an denen dieser Text vom authentischen Bundesgesetzblatt abweicht:
ein fehlender Wert in einer Tabelle, ein Tippfehler, ein falscher Kurztitel, eine Verordnung, die im konsolidierten Bestand fehlt.
Für Landesrecht gilt dasselbe mit dem **Landesgesetzblatt** (LGBl) und „Landesrecht konsolidiert“.
Jede hat eine Unterseite mit dem Text im RIS, dem Text im Bundes- oder Landesgesetzblatt und dem Beleg.

Anders als bei den [Fehlern im Gesetz](fehler.html) ist hier das Recht selbst in Ordnung: Der Fehler liegt in der Aufbereitung.

<!-- RIS_ABWEICHUNGEN -->

## Was hier steht und was nicht

* **Aufgenommen** wird nur, was am authentischen Bundes- oder Landesgesetzblatt nachgeprüft ist (PDF, Ausgabe und Nummer auf der Unterseite).
  Jede Unterseite nennt die **Belegart**: das authentische Bundesgesetzblatt (`BgblAuth`), das PDF eines Stücks des Bundesgesetzblatts im RIS (`BgblPdf`),
  das PDF des Landesgesetzblatts der Landesregierung oder, für Niederösterreich, die Abschrift des Landesgesetzblatts im RIS-Altbestand (`LgblNO`).
  Die Abschrift im RIS ist nicht das gedruckte Blatt; ob das gedruckte Blatt selbst anders lautet, ist dort nicht geprüft.
* **Nicht aufgenommen** werden bloße Formatfragen ohne Folgen für den Inhalt (doppelte Leerzeichen, Zeilenumbrüche, die
  Reihenfolge von Unterschrift und Tabelle), solange alle Werte richtig zugeordnet bleiben.
* Die Funde stammen vor allem aus den [kleinen Vorschriften](gesetze/gruppen.html): Dort liest ein Erzeuger hunderte gleich
  gebaute Verordnungen, und was nicht ins Schema passt, fällt auf.
* **Titel und Text** können im Bundesgesetzblatt selbst auseinandergehen: Das RIS übernimmt den Kurztitel oft aus dem Inhaltsverzeichnis
  des Stücks. Steht dort ein Schreibfehler, die Verordnung selbst aber richtig, nennt die Unterseite beide Stellen und sagt es.
* **Modul** heißt bei den kleinen Vorschriften: Wo es für die Gruppe kein Lean-Modul gibt (etwa die Straßenverläufe), steht das
  Werkzeug `tools/gesetzesgruppen.py`, das die Gruppe liest; diese Funde stehen unter „Kleine Vorschriften“.
