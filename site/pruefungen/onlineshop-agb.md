<!-- ABSCHNITT einleitung -->
Ein erfundener Entwurf von Online-Shop-AGB gegenüber Verbrauchern, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei; ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung ist zweistufig: **Pflichtinhalte** (§ 4 Abs 1 Z 8 und Z 9, §§ 12, 15 FAGG) und **Rechtskonformität** (§§ 11, 14, 15, 18 FAGG, §§ 3, 10, 12 VGG, § 9 KSchG; einschlägig sind OGH RS0065562 und RS0135514). Der Bericht nennt je Mangel die Stufe und die einschlägige Norm mit RIS-Dokumentnummer.

<!-- ABSCHNITT formular_text -->
Ein Elektronik-Onlineshop verwendet einen AGB-Entwurf mit verbreiteten unzulässigen Klauseln (Gutscheinzwang, Bearbeitungsgebühr, Originalverpackung). Die Feldübersicht wird direkt aus dem Lean-Wert (`formularText`) erzeugt:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`FAGG.Verbraucherkauf.OnlineShopAGB`). `formularText` erzeugt die Feldübersicht oben direkt aus denselben Feldern. `entwurfGutscheinUndGebuehr`, `entwurfGewaehrleistungGekuerzt` und `entwurfWeitere` zeigen zusammen alle zehn Mangelarten des Prüfers (Satz `entwuerfe_alle_mangelarten`).

<!-- ABSCHNITT bericht_1 -->
Drei Verstöße in Stufe 2 gegen §§ 11, 14 und 15 FAGG: Gutscheinzwang, Bearbeitungsgebühr und Zwang zur ungeöffneten Originalverpackung (Satz `gegenbeispiel_gutschein_und_gebuehr`).

<!-- ABSCHNITT bericht_2 -->
Die zulässigen Muster-AGB der frei erfundenen „AlpenKlang Elektronik GmbH“: weder in Stufe 1 noch in Stufe 2 ein Mangel (Satz `muster_agb_zulaessig`).

<!-- ABSCHNITT bericht_3 -->
Zwei Verstöße gegen zwingendes Gewährleistungsrecht (§§ 3, 10, 12 VGG, § 9 KSchG; einschlägig: OGH RS0065562): Verkürzung der Gewährleistung und Einschränkung des Wahlrechts zwischen Verbesserung und Austausch (`gegenbeispiel_gewaehrleistung_gekuerzt`).

<!-- ABSCHNITT bericht_4 -->
Die übrigen fünf Mängel in einem Entwurf (`entwurfWeitere`): fehlende Widerrufsbelehrung, fehlende Rücksendekosten-Information, Rücktrittsfrist unter 14 Tagen, Rückzahlungsfrist über 14 Tagen und unzulässiger Ausschluss wegen Produktinformationen (OGH RS0135514, Satz `entwurf_weitere_fuenf_maengel`).

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.OnlineShopAGB` importiert, `musterAGB` mit `{ musterAGB with … }` abwandelt und `bericht` aufruft.
