<!-- ABSCHNITT einleitung -->
Ein erfundener GmbH-Gesellschaftsvertrag, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei; ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung ist zweistufig: **Stufe 1** prüft Mindestinhalt, Stammkapital, Stammeinlagen, Baranteil, Einzahlung und Notariatsaktform (§§ 3, 4, 6, 6a, 9a, 10 GmbHG); **Stufe 2** ordnet zwingend unzulässige Klauseln ihren jeweiligen Rechtsfolgen zu (§ 4 Abs 2, §§ 15, 20, 39, 76, 82 GmbHG; zur formlosen Abtretung OGH RS0060256, nach dem ein Rechtsgeschäft ohne Notariatsform „nicht rechtswirksam“ ist).

<!-- ABSCHNITT formular_text -->
Ein Praxis-Entwurf für die frei erfundene „Donaustahl Werkzeuge GmbH“ ohne Notariatsakt und mit vier unzulässigen Klauseln. Die Feldübersicht wird direkt aus dem Lean-Wert (`formularText`) erzeugt, mit den Einlagen und den beiden Parametern zu § 6a und § 9a:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Entwurf`). `formularText` erzeugt die Feldübersicht oben direkt aus `beispielEntwurf`. Zusammen mit `entwurfKapitalMaengel` und `entwurfLeer` treten alle elf Mängel der Stufe 1 auf (Satz `entwuerfe_alle_elf_mangelarten`), mit `entwurfAlleKlauseln` alle sechs Klauselarten der Stufe 2 (Satz `alle_klauselarten`).

<!-- ABSCHNITT bericht_1 -->
Formmangel in Stufe 1 (nur schriftlich statt Notariatsakt) und vier unzulässige Klauseln in Stufe 2 mit ihren unterschiedlichen Rechtsfolgen (`gegenbeispiel_formmangel`, `gegenbeispiel_zwingende_klauseln`).

<!-- ABSCHNITT bericht_2 -->
Der zulässige Muster-Gesellschaftsvertrag der „Donaustahl Werkzeuge GmbH“: tauglich in Stufe 1, keine beanstandete Klausel in Stufe 2 (Satz `muster_ist_tauglich`).

<!-- ABSCHNITT bericht_3 -->
Alle Kapital-, Einlagen- und Baranteil-Mängel der Stufe 1 in einem Entwurf (`entwurfKapitalMaengel`, Satz `entwuerfe_kapital_und_leer`).

<!-- ABSCHNITT bericht_4 -->
Ein unvollständiger Entwurf ohne Firma, Sitz, Gegenstand, Stammkapital und Stammeinlagen (`entwurfLeer`, Satz `entwuerfe_kapital_und_leer`).

<!-- ABSCHNITT bericht_5 -->
Stufe 1 tauglich, aber alle sechs zwingend unzulässigen Klauseln der Stufe 2 mit den drei Rechtsfolgen (wirkungslos, nur im Innenverhältnis, Bestellung nicht möglich; Satz `entwurf_alle_klauseln`). Bei der formlosen Abtretung nennt der Bericht die Rechtsfolge für die Übertragung selbst: ohne Notariatsakt unwirksam (§ 76 Abs 2 GmbHG, OGH RS0060256).

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Gesellschaftsvertrag` importiert, `musterVertrag` oder `muster` abwandelt und `bericht` aufruft. Der Satz `klauseln_aendern_stufe1_nicht` gilt für jeden Vertrag.
