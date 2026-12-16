<!-- ABSCHNITT einleitung -->
Ein erfundener Kaufvertrag über eine Eigentumswohnung, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei; ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung ist zweistufig: **Stufe 1** prüft den Kaufvertrag als zivilrechtlichen Titel (ABGB §§ 1053–1055), **Stufe 2** prüft die Voraussetzungen für die Einverleibung im Grundbuch (GBG §§ 26, 27, 31, 32, 33 samt OGH RS0010950 und RS0060642). Ein unbeglaubigter Vertrag kann als Titel gültig sein, taugt aber nicht für die Verbücherung.

<!-- ABSCHNITT formular_text -->
Ein Kaufvertragsentwurf über eine Eigentumswohnung ohne Ort/Datum, ohne Beglaubigung und ohne Aufsandungserklärung. Der Text wird direkt aus dem Lean-Wert (`formularText`) erzeugt:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Entwurf`). `formularText` erzeugt die lesbare Fassung oben direkt aus den Feldern von `beispielEntwurf`. Zusammen mit `entwurfWeitereMaengel`, `entwurfPreisUnbestimmt` und `entwurfNichtInGeld` kommen alle Grundbuch-Mängel und Titel-Ausgänge des Prüfers vor.

<!-- ABSCHNITT bericht_1 -->
Der Kaufvertrag ist als Titel gültig (Anspruch auf Eigentumsverschaffung besteht), scheitert aber in Stufe 2 an drei Grundbuch-Mängeln: Ort/Datum, Beglaubigung und Aufsandungserklärung fehlen (Satz `gegenbeispiel_mehrere_maengel`).

<!-- ABSCHNITT bericht_2 -->
Der Muster-Kaufvertrag mit allen Pflichtinhalten, Aufsandungserklärung und notarieller Beglaubigung samt Geburtsdatum im Vermerk: verbücherungsfähig (Satz `muster_kaufvertrag_zulaessig`).

<!-- ABSCHNITT bericht_3 -->
Die übrigen sechs Grundbuch-Mängel in einem Entwurf (`entwurfWeitereMaengel`): Form, sichtbare Mängel, Lesbarkeit, fehlendes Geburtsdatum des Käufers, fehlende Liegenschaftsbezeichnung und Beglaubigungsvermerk ohne Geburtsdatum (Satz `entwurf_weitere_sechs_gbg_maengel`).

<!-- ABSCHNITT bericht_4 -->
Stufe 1 greift vor Stufe 2: Bei unbestimmtem Kaufpreis ist schon der Kaufvertrag als Titel ungültig (§ 1054 Satz 2 ABGB, `gegenbeispiel_kaufpreis`).

<!-- ABSCHNITT bericht_5 -->
Stufe 1 bei Tausch statt Geld: Besteht der Kaufpreis nicht in Geld, liegt kein gültiger Kaufvertrag vor (§ 1054 Satz 2, § 1055 ABGB, `gegenbeispiel_kaufpreis`).

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Wohnungskaufvertrag` importiert, `musterKaufvertrag` mit `{ musterKaufvertrag with … }` abwandelt und `bericht` aufruft. Der Satz `ohne_aufsandung_nie_verbuecherungsfaehig` gilt für jeden Entwurf.
