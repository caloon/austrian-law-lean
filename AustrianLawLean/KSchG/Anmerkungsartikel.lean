import AustrianLawLean.Grundlagen.Wertung

/-!
# Anmerkungsartikel des KSchG: Umsetzungshinweise, Widerspruchsregel, Anlage 1

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
Art. 1 (`NOR40090166`), Art. 1 (`NOR40107633`), Art. 1 (`NOR40123861`), Art. 1 (`NOR40130698`), Art. 4 (`NOR12161817`), Art. 5 (`NOR40018143`), Art. 9 (`NOR40148652`), Art. 4 (`NOR40237233`), Art. 4 (`NOR40245470`),
Art. 4 (`NOR40279538`), Art. 7 (`NOR40279531`), Art. 5 (`NOR40162303`), Art. 5 § 2 (`NOR40164065`), Art. 10 § 2 (`NOR40079155`), Anl. 1 (`NOR40279537`). Das RIS führt unter dem KSchG Artikel aus Änderungsgesetzen, die keine Bestimmung des Gesetzes selbst sind
(Umsetzungshinweise, Übergangsrecht). Die Artikelnummern kommen mehrfach vor; der Schlüssel trägt dann die Dokumentnummer (`art1@NOR…`). Dieses Modul behandelt 14 Dokumente und die Anlage 1; Übergang und Inkrafttreten (Art. 2, Art. 4 § 2, Art. 32 und die §§ 38 bis 42) stehen in `KSchG.Uebergangsrecht`.

| Dokument | Artikel | Kundmachung | Inhalt |
|---|---|---|---|
| `NOR40090166` | Art. 1 | BGBl. I Nr. 60/2007 | Umsetzung der Richtlinie 2004/39/EG (Märkte für Finanzinstrumente) |
| `NOR40107633` | Art. 1 | BGBl. I Nr. 66/2009 | Umsetzung der Richtlinien 2007/64/EG (Zahlungsdienste) und 2009/14/EG |
| `NOR40123861` | Art. 1 | BGBl. I Nr. 107/2010 | Umsetzung der Richtlinie 2009/110/EG (E-Geld-Institute) |
| `NOR40130698` | Art. 1 | BGBl. I Nr. 77/2011 | Umsetzung der Richtlinien über OGAW und weitere |
| `NOR12161817` | Art. 4 | BGBl. I Nr. 185/1999 | Umsetzung der Richtlinien 97/7/EG, 97/55/EG, 98/27/EG, 99/34/EG |
| `NOR40018143` | Art. 5 | BGBl. I Nr. 48/2001 | Umsetzung der Richtlinie 1999/44/EG (Verbrauchsgüterkauf) |
| `NOR40148652` | Art. 9 | BGBl. I Nr. 50/2013 | Umsetzung der Richtlinien 2011/7/EU und 2011/90/EU |
| `NOR40237233` | Art. 4 | BGBl. I Nr. 175/2021 | Umsetzung der Richtlinien (EU) 2019/770 und 2019/771 |
| `NOR40245470` | Art. 4 | BGBl. I Nr. 109/2022 | Umsetzung der Richtlinie (EU) 2019/2161 |
| `NOR40279538` | Art. 4 | BGBl. I Nr. 60/2026 | Umsetzung der Richtlinie (EU) 2024/1799 (Reparatur) |
| `NOR40279531` | Art. 7 | BGBl. I Nr. 59/2026 | Umsetzung der Richtlinien (EU) 2023/2673 und 2024/825 |
| `NOR40162303` | Art. 5 | BGBl. I Nr. 33/2014 | Umsetzung der Richtlinie 2011/83/EU |
| `NOR40164065` | Art. 5 § 2 | BGBl. I Nr. 33/2014 | Widerspruchsregel gegenüber sektorspezifischem Unionsrecht |
| `NOR40079155` | Art. 10 § 2 | BGBl. I Nr. 92/2006 | personenbezogene Bezeichnungen |
| `NOR40279537` | Anl. 1 | – | Anmerkung: Anhang I als PDF dokumentiert |

Zitate:
* **Art. 1 KSchG (BGBl. I Nr. 60/2007):**
  * Art 1: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie 2004/39/EG des Europäischen Parlaments und des Rates über Märkte für Finanzinstrumente, zur Änderung der Richtlinien 85/611/EWG und 93/6/EWG des Rates und der Richtlinie 2000/12/EG des Europäischen Parlaments und des Rates und zur Aufhebung der Richtlinie 93/22/EWG des Rates (ABl. Nr. L 145 vom 30.04.2004, S. 1) in der Fassung der Richtlinie 2006/31/EG des Europäischen Parlaments und des Rates zur Änderung der Richtlinie 2004/39/EG über Märkte für Finanzinstrumente in Bezug auf bestimmte Fristen (ABl. Nr. L 114 vom 27.04.2006, S. 60) und der Richtlinie 2006/73/EG der Kommission zur Durchführung der Richtlinie 2004/39/EG des Europäischen Parlaments und des Rates in Bezug auf die organisatorischen Anforderungen an Wertpapierfirmen und die Bedingungen für die Ausübung ihrer Tätigkeit sowie in Bezug auf die Definition bestimmter Begriffe für die Zwecke der genannten Richtlinie (ABl. Nr. L 241 vom 02.09.2006, S. 26).“
* **Art. 1 KSchG (BGBl. I Nr. 66/2009):**
  * Art 1 Satz 1: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie 2007/64/EG des Europäischen Parlaments und des Rates vom 13. November 2007 über Zahlungsdienste im Binnenmarkt, zur Änderung der Richtlinien 97/7/EG, 2002/65/EG, 2005/60/EG und 2006/48/EG sowie zur Aufhebung der Richtlinie 97/5/EG (ABl. Nr. L 319 vom 5.12.“
  * Art 1 Satz 2: „2007, S. 1) und der Richtlinie 2009/14/EG des Europäischen Parlaments und des Rates vom 11. März 2009 zur Änderung der Richtlinie 94/19/EG über Einlagensicherungssysteme im Hinblick auf die Deckungssumme und die Auszahlungsfrist (ABl. Nr. L 68 vom 13.3.2009, S. 3).“
* **Art. 1 KSchG (BGBl. I Nr. 107/2010):**
  * Art 1: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie 2009/110/EG des Europäischen Parlaments und des Rates vom 16. September 2009 über die Aufnahme, Ausübung und Beaufsichtigung der Tätigkeit von E-Geld-Instituten, zur Änderung der Richtlinien 2005/60/EG und 2006/48/EG sowie zur Aufhebung der Richtlinie 2000/46/EG (ABl. Nr. L 267 vom 10.10.2009, S. 7).“
* **Art. 1 KSchG (BGBl. I Nr. 77/2011):**
  * Art 1 Satz 1: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie 2009/65/EG zur Koordinierung der Rechts- und Verwaltungsvorschriften betreffend bestimmte Organismen für gemeinsame Anlagen in Wertpapieren (OGAW) (ABl. Nr. L 302 vom 17.11.2009, S. 32) sowie der Richtlinie 2010/43/EU zur Durchführung der Richtlinie 2009/65/EG im Hinblick auf organisatorische Anforderungen, Interessenkonflikte, Wohlverhalten, Risikomanagement und den Inhalt der Vereinbarung zwischen Verwahrstelle und Verwaltungsgesellschaft (ABl. L 176 vom 10.07.2010, S. 42) und der Richtlinie 2010/42/EU zur Durchführung der Richtlinie 2009/65/EG in Bezug auf Bestimmungen über Fondsverschmelzungen, Master-Feeder-Strukturen und das Anzeigeverfahren (ABl. L 176 vom 10.07.2010, S. 28) sowie der Richtlinie 2010/78/EU zur Änderung der Richtlinien 98/26/EG, 2002/87/EG, 2003/6/EG, 2003/41/EG, 2003/71/EG, 2004/39/EG, 2004/39/EG, 2004/109/EG, 2005/60/EG, 2006/48/EG, 2006/49/EG und 2009/65/EG im Hinblick auf die Befugnisse der Europäischen Aufsichtsbehörde (Europäische Bankenaufsichtsbehörde), der Europäischen Aufsichtsbehörde (Europäische Aufsichtsbehörde für das Versicherungswesen und die betriebliche Altersversorgung) und der Europäischen Aufsichtsbehörde (Europäische Wertpapier- und Marktaufsichtsbehörde) – ABl. Nr. L 331 vom 15.12.2010, S. 120).“
  * Art 1 Satz 2: „Im Rahmen der Neufassung des Investmentfondsgesetzes (Artikel 2) wird auch die bereits mit BGBl. I Nr. 69/2008 umgesetzte Richtlinie 2007/16/EG berücksichtigt.“
* **Art. 4 KSchG (BGBl. I Nr. 185/1999):**
  * Art 4: „Mit diesem Bundesgesetz werden die Richtlinie 97/7/EG über den Verbraucherschutz bei Vertragsabschlüssen im Fernabsatz, ABl. Nr. L 144 vom 4. Juni 1997, S 19, die Richtlinie 97/55/EG zur Änderung der Richtlinie 84/450/EWG über irreführende Werbung zwecks Einbeziehung der vergleichenden Werbung, ABl. Nr. L 290 vom 23. Oktober 1997, S 18, die Richtlinie 98/27/EG über Unterlassungsklagen zum Schutz der Verbraucherinteressen, ABl. Nr. L 166 vom 11. Juni 1998, S 51, und die Richtlinie 99/34/EG zur Änderung der Richtlinie 85/374/EWG des Rates zur Angleichung der Rechts- und Verwaltungsvorschriften der Mitgliedstaaten über die Haftung für fehlerhafte Produkte umgesetzt.“
* **Art. 5 KSchG (BGBl. I Nr. 48/2001):**
  * Art 5: „Mit diesem Bundesgesetz wird die Richtlinie 1999/44/EG zu bestimmten Aspekten des Verbrauchsgüterkaufs und der Garantien für Verbrauchsgüter, ABl. Nr. L 171 vom 7. Juli 1999, S 12, umgesetzt.“
* **Art. 9 KSchG (BGBl. I Nr. 50/2013):**
  * Art 9: „Mit diesem Bundesgesetz werden die Richtlinie 2011/7/EU zur Bekämpfung von Zahlungsverzug im Geschäftsverkehr, ABl. Nr. L 48 vom 23. Februar 2011, S. 1, und die Richtlinie 2011/90/EU zur Änderung von Anhang I Teil II der Richtlinie 2008/48/EG mit zusätzlichen Annahmen für die Berechnung des effektiven Jahreszinses, ABl. Nr. L 296 vom 15. November 2011, S. 35, umgesetzt.“
* **Art. 4 KSchG (BGBl. I Nr. 175/2021):**
  * Art 4: „Mit Artikel 2 und 3 dieses Bundesgesetzes werden die Richtlinie (EU) 2019/770 über bestimmte vertragsrechtliche Aspekte der Bereitstellung digitaler Inhalte und digitaler Dienstleistungen, ABl. Nr. L 136 vom 22.5.2019 S. 1, und die Richtlinie (EU) 2019/771 über bestimmte vertragsrechtliche Aspekte des Warenkaufs, zur Änderung der Verordnung (EU) 2017/2394 und der Richtlinie 2009/22/EG sowie zur Aufhebung der Richtlinie 1999/44/EG, ABl. Nr. L 136 vom 22.5.2019 S. 28, umgesetzt.“
* **Art. 4 KSchG (BGBl. I Nr. 109/2022):**
  * Art 4: „Mit Artikel 1, 2 und 3 dieses Bundesgesetzes wird die Richtlinie (EU) 2019/2161 zur Änderung der Richtlinien 93/13/EWG, 98/6/EG, 2005/29/EG und 2011/83/EU zur besseren Durchsetzung und Modernisierung der Verbraucherschutzvorschriften der Union, ABl. Nr. L 328 vom 18.12.2019 S. 7, umgesetzt.“
* **Art. 4 KSchG (BGBl. I Nr. 60/2026):**
  * Art 4: „Mit Artikel 1, 2 und 3 dieses Bundesgesetzes wird die Richtlinie (EU) 2024/1799 über gemeinsame Vorschriften zur Förderung der Reparatur von Waren und zur Änderung der Verordnung (EU) 2017/2394 und der Richtlinien (EU) 2019/771 und (EU) 2020/1828, ABl. Nr. L 2024/1799 vom 10.07.2024, umgesetzt.“
* **Art. 7 KSchG (BGBl. I Nr. 59/2026):**
  * Art 7 Satz 1: „Mit Artikel 1, 3 und 6 dieses Bundesgesetzes wird die Richtlinie (EU) 2023/2673 zur Änderung der Richtlinie 2011/83/EU in Bezug auf im Fernabsatz geschlossene Finanzdienstleistungsverträge und zur Aufhebung der Richtlinie 2002/65/EG, ABl. Nr. L 2023/2673 vom 28.11.2023, umgesetzt.“
  * Art 7 Satz 2: „Mit Artikel 1 und 2 dieses Bundesgesetzes wird die Richtlinie (EU) 2024/825 zur Änderung der Richtlinien 2005/29/EG und 2011/83/EU hinsichtlich der Stärkung der Verbraucher für den ökologischen Wandel durch besseren Schutz gegen unlautere Praktiken und durch bessere Informationen, ABl. Nr. L 2024/825 vom 06.03.2024, umgesetzt.“
* **Art. 5 KSchG (BGBl. I Nr. 33/2014):**
  * Art 5: „Mit Artikel 2 dieses Bundesgesetzes wird die Richtlinie 2011/83/EU über die Rechte der Verbraucher, zur Abänderung der Richtlinie 93/13/EWG und der Richtlinie 1999/44/EG sowie zur Aufhebung der Richtlinie 85/577/EWG und der Richtlinie 97/7/EG, ABl. Nr. L 304 vom 22.11.2011 S. 64, umgesetzt.“
* **Art. 5 § 2 KSchG (BGBl. I Nr. 33/2014):**
  * Art 5 § 2: „Soweit eine der mit Artikel 2 eingeführten oder geänderten Bestimmungen zu einer anderen Gesetzesbestimmung, die der Umsetzung eines sektorspezifischen Unionsrechtsakts dient, oder zu einem innerstaatlich unmittelbar anwendbaren Unionsrechtsakt in einem unlösbaren inhaltlichen Widerspruch steht, ist sie auf die von der kollidierenden Vorschrift erfassten Verträge nicht anzuwenden.“
* **Art. 10 § 2 KSchG (BGBl. I Nr. 92/2006):**
  * Art 10 § 2: „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **Anl. 1 KSchG:** Anl 1: „(Anm.: Anhang I als PDF dokumentiert)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Artikel 1, 4, 5, 7 und 9 sind Hinweise auf die Richtlinien, die das jeweilige Änderungsgesetz umsetzt; sie enthalten keine Rechtsfolge und werden nur zitiert. Modelliert ist die Widerspruchsregel des Art. 5 § 2.

## Rechtsprechung

Nicht abgefragt: Rechtsprechung zu diesen Artikeln wurde nicht gesucht (ob das RIS sie unter „KSchG Art. …“ oder unter dem jeweiligen Änderungsgesetz führt, ist nicht geprüft); das heißt nicht „keine Rechtsprechung“.
Für die Anlage 1 ergab die Abfrage des Pakets „KSchG §1“ zehn Rechtssätze zu § 1 KSchG (Unternehmer, Verbraucher; abgerufen von 67 Treffern). Sie betreffen den Geltungsbereich des § 1, nicht den Anhang, und wurden daher gelesen und nicht übernommen
(RS0122900, RS0112893, RS0120779, RS0065317, RS0065309, RS0121109, RS0065327, RS0117843, RS0065385, RS0065264); der Geltungsbereich steht in `KSchG.Geltungsbereich` und `KSchG.GemischterZweck`.
VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine Rechtsprechung gelesen, daher keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

**Wortlautfragen** (nicht als Spannung geführt):
* Art. 5 § 2 (BGBl. I Nr. 33/2014) spricht von einem „unlösbaren inhaltlichen Widerspruch“ zu einer anderen Gesetzesbestimmung, die einen sektorspezifischen Unionsrechtsakt umsetzt, oder zu einem unmittelbar anwendbaren Unionsrechtsakt.
  Ob ein solcher Widerspruch vorliegt, ist eine Rechtsfrage (Wertung); die Rechtsfolge gilt „auf die von der kollidierenden Vorschrift erfassten Verträge“. Für andere Verträge sagt die Bestimmung nichts.
* Art. 1 (BGBl. I Nr. 77/2011) nennt die Richtlinie 2004/39/EG zweimal in der Aufzählung; das Modell zitiert den Wortlaut, ohne sie zu bereinigen.
* Die Anlage 1 enthält nach dem RIS-Text nur den Hinweis, der Anhang sei als PDF dokumentiert; ihr Inhalt ist hier nicht gelesen.

## Befunde

* **Widerspruchsregel (Art. 5 § 2): Sie schließt die Anwendung nur aus, wenn der Vertrag von der kollidierenden Vorschrift erfasst ist und der Widerspruch unlösbar ist (`ausschluss_braucht_erfassung`, `ausschluss_braucht_widerspruch`, `ausschluss_beispiele`).**
  Ohne Erfassung ist der Ausschluss `nein`; ein Widerspruch, der sicher unlösbar und erfasst ist, schließt aus.
* **Nicht-Leerheit:** `ausschluss_beispiele` erreicht alle drei Ausgänge.

**Annahmen:** (1) Die Rechtsfolge des Art. 5 § 2 wird als Wertung ‚schließt die Anwendung der Bestimmung aus‘ geführt; `nein` heißt hier ‚Art. 5 § 2 schließt nicht aus‘, nicht ‚die Bestimmung gilt‘. (2) Ob die kollidierende
Vorschrift der Umsetzung eines sektorspezifischen Rechtsakts dient oder ein unmittelbar anwendbarer Rechtsakt ist, steckt in der Wertung `unloesbarerWiderspruch`.

## Nicht modelliert

* @nicht-modelliert art1@NOR40090166/t1: Umsetzungshinweis auf die Richtlinie 2004/39/EG (BGBl. I Nr. 60/2007), keine Rechtsfolge.
* @nicht-modelliert art1@NOR40107633/t1: Umsetzungshinweis auf die Richtlinien 2007/64/EG und 2009/14/EG (BGBl. I Nr. 66/2009), keine Rechtsfolge.
* @nicht-modelliert art1@NOR40123861/t1: Umsetzungshinweis auf die Richtlinie 2009/110/EG (BGBl. I Nr. 107/2010), keine Rechtsfolge.
* @nicht-modelliert art1@NOR40130698/t1: Umsetzungshinweis auf Richtlinien über OGAW und weitere Richtlinien (BGBl. I Nr. 77/2011), keine Rechtsfolge; der Satz 2 nennt die schon umgesetzte Richtlinie 2007/16/EG.
* @nicht-modelliert art4@NOR12161817/t1: Umsetzungshinweis auf die Richtlinien 97/7/EG, 97/55/EG, 98/27/EG und 99/34/EG (BGBl. I Nr. 185/1999), keine Rechtsfolge; die Unterlassungsklage der Richtlinie 98/27/EG steht in `KSchG.Verbandsklage`.
* @nicht-modelliert art5@NOR40018143/t1: Umsetzungshinweis auf die Richtlinie 1999/44/EG (BGBl. I Nr. 48/2001), keine Rechtsfolge.
* @nicht-modelliert art9/t1: Umsetzungshinweis auf die Richtlinien 2011/7/EU und 2011/90/EU (BGBl. I Nr. 50/2013), keine Rechtsfolge.
* @nicht-modelliert art4@NOR40237233/t1: Umsetzungshinweis auf die Richtlinien (EU) 2019/770 und 2019/771 (BGBl. I Nr. 175/2021), keine Rechtsfolge.
* @nicht-modelliert art4@NOR40245470/t1: Umsetzungshinweis auf die Richtlinie (EU) 2019/2161 (BGBl. I Nr. 109/2022), keine Rechtsfolge.
* @nicht-modelliert art4@NOR40279538/t1: Umsetzungshinweis auf die Richtlinie (EU) 2024/1799 (BGBl. I Nr. 60/2026), keine Rechtsfolge; die Reparaturinformation steht in `KSchG.Reparaturinformation`.
* @nicht-modelliert art7/t1/satz1: Umsetzungshinweis auf die Richtlinie (EU) 2023/2673 (BGBl. I Nr. 59/2026), keine Rechtsfolge.
* @nicht-modelliert art7/t1/satz2: Umsetzungshinweis auf die Richtlinie (EU) 2024/825 (BGBl. I Nr. 59/2026), keine Rechtsfolge.
* @nicht-modelliert art5@NOR40162303/t1: Umsetzungshinweis auf die Richtlinie 2011/83/EU (BGBl. I Nr. 33/2014), keine Rechtsfolge.
* @nicht-modelliert art10p2/t1: Auslegungsregel zu personenbezogenen Bezeichnungen (die gewählte Form gilt für beide Geschlechter); sie betrifft die Lesart des Gesetzestextes, nicht eine Rechenregel.
* @nicht-modelliert anl1/t1: Anmerkung des RIS, der Anhang I sei als PDF dokumentiert; der Inhalt der Anlage steht nicht im RIS-Text und ist hier nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anmerkungsartikel des KSchG (Umsetzungshinweise, Art. 5 § 2 Widerspruchsregel, Art. 10 § 2, Anlage 1) | `ausschluss_braucht_erfassung`, `ausschluss_braucht_widerspruch`, `ausschluss_beispiele`

namespace AustrianLawLean.KSchG.Anmerkungsartikel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Hilfssatz: Ein `nein` links macht jedes „und“ zu `nein` (Kleene). Er hat keine Konstante, die eine Mutation ändern könnte; `ausschluss_braucht_erfassung` verwendet ihn. -/
theorem und_nein_links (a : Wertung) : und .nein a = .nein := by cases a <;> rfl

/-- @key art5p2/t1

    Art. 5 § 2 (BGBl. I Nr. 33/2014): Schließt die Widerspruchsregel die Anwendung der mit Artikel 2 eingeführten oder geänderten Bestimmung auf den Vertrag aus? Nur wenn der Vertrag von der kollidierenden Vorschrift erfasst ist (`vertragErfasst`)
    und die Bestimmung zu dieser Vorschrift (einer Umsetzung eines sektorspezifischen Unionsrechtsakts oder einem unmittelbar anwendbaren Unionsrechtsakt) in einem unlösbaren inhaltlichen Widerspruch steht (Wertung). Sonst sagt die Bestimmung nichts. -/
def schliesstAnwendungAus (vertragErfasst : Bool) (unloesbarerWiderspruch : Wertung) : Wertung :=
  und (ofBool vertragErfasst) unloesbarerWiderspruch

/-- Befund (Art. 5 § 2): Ohne Erfassung des Vertrags durch die kollidierende Vorschrift schließt die Regel nicht aus, was immer der Widerspruch ist. -/
theorem ausschluss_braucht_erfassung (w : Wertung) : schliesstAnwendungAus false w = .nein := by
  simp [schliesstAnwendungAus, ofBool, und_nein_links]

/-- Befund (Art. 5 § 2): Steht fest, dass kein unlösbarer Widerspruch besteht, schließt die Regel nicht aus, auch wenn der Vertrag erfasst ist. -/
theorem ausschluss_braucht_widerspruch (e : Bool) : schliesstAnwendungAus e .nein = .nein := by
  cases e <;> rfl

/-- Beispiele (alle Ausgänge): Vertrag erfasst und Widerspruch unlösbar: ja. Nicht erfasst: nein. Erfasst, Widerspruch offen: offen. -/
theorem ausschluss_beispiele :
    schliesstAnwendungAus true .ja = .ja ∧ schliesstAnwendungAus false .ja = .nein ∧ schliesstAnwendungAus true .offen = .offen := by
  decide

end AustrianLawLean.KSchG.Anmerkungsartikel
