<!-- ABSCHNITT einleitung -->
Eine erfundene Abgaben-Aufstellung eines Haushalts im Vergleich zur Lebenslage des Modells, der Befehl, der sie prüft, und die vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei; ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung vergleicht eine Liste von Posten (`List Eintrag`) gegen `Abgaben.Lebenslage.abgaben` für die Beispiel-Familie aus `Faelle.Abgabenjahr` und unterscheidet fünf Befundarten: `Befund.fehlt`, `Befund.ueberzaehlig`, `Befund.abweichend`, `Befund.doppelt` und `Befund.nichtPruefbar` (kein Fehler, wenn das Modell für eine Gemeindeabgabe keinen Betrag nennt).

<!-- ABSCHNITT formular_text -->
Eine Aufstellung für das Jahr 2026, in der die Vignette fehlt, die Hundeabgabe abweicht und doppelt vorkommt und eine nicht einschlägige Einfuhrumsatzsteuer steht. Der Text wird direkt aus dem Lean-Wert (`formularText`) erzeugt:

<!-- ABSCHNITT lean_text -->
Geprüft wird die Liste `beispielAufstellung` bzw. `muster` gegen `Faelle.Abgabenjahr.familie`. `formularText` erzeugt die lesbare Aufstellung oben direkt aus der Liste `beispielAufstellung`.

<!-- ABSCHNITT bericht_1 -->
Alle fünf Befundarten in einem Bericht: fehlende Vignette, abweichende und doppelte Hundeabgabe, überzählige Einfuhrumsatzsteuer sowie zwei nicht prüfbare Gemeindeabgaben (Grundsteuer und Abfallgebühr; Satz `beispiel_alle_fuenf_befundarten`).

<!-- ABSCHNITT bericht_2 -->
Die Muster-Aufstellung der Familie aus `Faelle.Abgabenjahr`: alle berechenbaren Posten stimmen überein, nur Grundsteuer und Abfallgebühr sind mangels Gemeindesatz-Eingabe nicht prüfbar (Satz `muster_besteht`).

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Abgabenliste` importiert, eine eigene `List Eintrag` zusammenstellt und `bericht` gegen eine `Abgaben.Lebenslage.Lebenslage` aufruft. Der Satz `ueberzaehlig_nicht_in_liste` gilt für jede Aufstellung und Lebenslage.
