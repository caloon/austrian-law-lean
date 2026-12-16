import AustrianLawLean.Grundlagen.Datum

/-!
# Aufzeichnungspflichten der Zahlungsdienstleister (§ 18a UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 18a (`NOR40254360`).

Zitate:
* **§ 18a UStG 1994:**
  * § 18a Abs 1 Satz 1: „Zahlungsdienstleister sind verpflichtet in Bezug auf grenzüberschreitende Zahlungen hinreichend detaillierte Aufzeichnungen über Zahlungsempfänger und Zahlungen in Bezug auf die von ihnen in jedem Kalendervierteljahr erbrachten Zahlungsdienste zu führen, aufzubewahren und zu übermitteln.“
  * § 18a Abs 1 Satz 2: „Dies gilt für Zahlungsdienstleister, deren Herkunfts- oder Aufnahmemitgliedstaat Österreich ist.“
  * § 18a Abs 2 Satz 1: „Für Zwecke dieser Bestimmung gilt als:“
  * § 18a Abs 2 Z 1: „Zahlungsdienstleister, ein Zahlungsdienstleister gemäß § 1 Abs. 3 Z 1 bis 4 des Zahlungsdienstegesetzes 2018 – ZaDiG 2018, BGBl. I Nr. 17/2018, oder eine natürliche oder juristische Person, für die eine Ausnahme gemäß Art. 32 der Richtlinie (EU) 2015/2366 über Zahlungsdienste im Binnenmarkt gilt;“
  * § 18a Abs 2 Z 2: „Zahlungsdienst, eine Tätigkeit gemäß § 1 Abs. 2 Z 3 bis 6 ZaDiG 2018;“
  * § 18a Abs 2 Z 3: „Zahlung, vorbehaltlich der Ausnahmen in § 3 Abs. 3 ZaDiG 2018, ein Zahlungsvorgang gemäß § 4 Z 5 ZaDiG 2018 oder ein Finanztransfer gemäß § 1 Abs. 2 Z 6 ZaDiG 2018;“
  * § 18a Abs 2 Z 4: „Zahler, ein Zahler gemäß der Definition in § 4 Z 8 ZaDiG 2018;“
  * § 18a Abs 2 Z 5: „Zahlungsempfänger, ein Zahlungsempfänger gemäß der Definition in § 4 Z 9 ZaDiG 2018;“
  * § 18a Abs 2 Z 6: „grenzüberschreitende Zahlung, eine Zahlung, wenn sich der Ort des Zahlers in einem Mitgliedstaat und der Ort des Zahlungsempfängers in einem anderen Mitgliedstaat oder einem Drittland befindet;“
  * § 18a Abs 2 Z 7: „Herkunftsmitgliedstaat, der Herkunftsmitgliedstaat gemäß der Definition in § 4 Z 1 ZaDiG 2018;“
  * § 18a Abs 2 Z 8: „Aufnahmemitgliedstaat, der Aufnahmemitgliedstaat gemäß der Definition in § 4 Z 2 ZaDiG 2018;“
  * § 18a Abs 2 Z 9: „Zahlungskonto, ein Zahlungskonto gemäß der Definition in § 4 Z 12 ZaDiG 2018;“
  * § 18a Abs 2 Z 10: „IBAN, eine IBAN gemäß der Definition in Art. 2 Nummer 15 der Verordnung (EU) 260/2012 zur Festlegung der technischen Vorschriften und der Geschäftsanforderungen für Überweisungen und Lastschriften in Euro und zur Änderung der Verordnung (EG) Nr. 924/2009, ABl. Nr. L 94 vom 30.03.2012 S 22;“
  * § 18a Abs 2 Z 11: „BIC, ein BIC gemäß der Definition in Art. 2 Nummer 16 der Verordnung (EU) 260/2012.“
  * § 18a Abs 3 Satz 1: „Als Ort des Zahlers gilt der Mitgliedstaat:“
  * § 18a Abs 3 Z 1: „dem die IBAN des Zahlungskontos des Zahlers oder jedes andere Kennzeichen, das eindeutig den Zahler identifiziert und seinen Ort angibt, zugeordnet werden kann, oder, falls keine solchen Kennzeichen vorliegen,“
  * § 18a Abs 3 Z 2: „dem der BIC oder ein anderes Geschäftskennzeichen, das eindeutig den Zahlungsdienstleister, der im Namen des Zahlers handelt, identifiziert und seinen Ort angibt, zugeordnet werden kann.“
  * § 18a Abs 4 Satz 1: „Als Ort des Zahlungsempfängers gilt der Mitgliedstaat oder das Drittland:“
  * § 18a Abs 4 Z 1: „dem die IBAN des Zahlungskontos des Zahlungsempfängers oder jedes andere Kennzeichen, das eindeutig den Zahlungsempfänger identifiziert und seinen Ort angibt, zugeordnet werden kann, oder, falls keine solchen Kennzeichen vorliegen,“
  * § 18a Abs 4 Z 2: „dem der BIC oder ein anderes Geschäftskennzeichen, das eindeutig den Zahlungsdienstleister, der im Namen des Zahlungsempfängers handelt, identifiziert und seinen Ort angibt, zugeordnet werden kann.“
  * § 18a Abs 5 Satz 1: „Die Anforderung nach Abs. 1 an die Zahlungsdienstleister gilt lediglich, wenn ein Zahlungsdienstleister während eines Kalendervierteljahres im Rahmen seiner Zahlungsdienste mehr als 25 grenzüberschreitende Zahlungen an denselben Zahlungsempfänger tätigt.“
  * § 18a Abs 5 Satz 2: „Die Anzahl der grenzüberschreitenden Zahlungen ist unter Zugrundelegung der Zahlungsdienste zu berechnen, die der Zahlungsdienstleister pro Mitgliedstaat und pro Kennzeichen gemäß Abs. 4 erbringt.“
  * § 18a Abs 5 Satz 3: „Wenn der Zahlungsdienstleister über die Information verfügt, dass der Zahlungsempfänger mehrere Kennzeichen hat, hat die Berechnung pro Zahlungsempfänger zu erfolgen.“
  * § 18a Abs 6 Satz 1: „Die Anforderung nach Abs. 1 gilt nicht für Zahlungsdienste, die von den Zahlungsdienstleistern des Zahlers in Bezug auf jegliche Zahlung erbracht werden, bei der mindestens einer der Zahlungsdienstleister des Zahlungsempfängers gemäß seiner BIC oder eines anderen Geschäftskennzeichens, die bzw. das den Zahlungsdienstleister und dessen Ort eindeutig identifiziert, in einem Mitgliedstaat ansässig ist.“
  * § 18a Abs 6 Satz 2: „Die Zahlungsdienstleister des Zahlers müssen diese Zahlungsdienste jedoch in die Berechnung nach Abs. 5 aufnehmen.“
  * § 18a Abs 7 Satz 1: „Die Aufzeichnungen der Zahlungsdienstleister gemäß Abs. 1 haben folgende Informationen zu umfassen:“
  * § 18a Abs 7 Z 1: „den BIC oder ein anderes Geschäftskennzeichen, das den Zahlungsdienstleister eindeutig identifiziert;“
  * § 18a Abs 7 Z 2: „den Namen oder die Bezeichnung des Unternehmens des Zahlungsempfängers gemäß den Aufzeichnungen des Zahlungsdienstleisters;“
  * § 18a Abs 7 Z 3: „falls vorhanden, jegliche Umsatzsteuer-Identifikationsnummer oder sonstige nationale Steuernummer des Zahlungsempfängers;“
  * § 18a Abs 7 Z 4: „die IBAN oder, falls diese nicht vorhanden ist, jedes andere Kennzeichen, das eindeutig den Zahlungsempfänger identifiziert und seinen Ort angibt;“
  * § 18a Abs 7 Z 5: „den BIC oder ein anderes Geschäftskennzeichen, das eindeutig den Zahlungsdienstleister, der im Namen des Zahlungsempfängers handelt, identifiziert und seinen Ort angibt, wenn der Zahlungsempfänger Geldmittel erhält, jedoch kein Zahlungskonto hat;“
  * § 18a Abs 7 Z 6: „falls vorhanden, die Adresse des Zahlungsempfängers gemäß den Aufzeichnungen des Zahlungsdienstleisters;“
  * § 18a Abs 7 Z 7 Satz 1: „genaue Angaben zu allen grenzüberschreitenden Zahlungen sowie genaue Angaben zu allen als mit diesen grenzüberschreitenden Zahlungen zusammenhängend ermittelten Zahlungserstattungen.“
  * § 18a Abs 7 Z 7 Satz 2: „Folgende Angaben sind davon umfasst:“
  * § 18a Abs 7 Z 7 lit a: „Datum und Uhrzeit der Zahlung oder der Zahlungserstattung;“
  * § 18a Abs 7 Z 7 lit b: „Betrag und Währung der Zahlung oder der Zahlungserstattung;“
  * § 18a Abs 7 Z 7 lit c: „Mitgliedstaat, aus dem die vom Zahlungsempfänger oder in seinem Namen erhaltenen Zahlung stammt, sowie der Mitgliedstaat, in dem die Zahlungserstattung erfolgt, sowie die Informationen, die zur Ermittlung des Ursprungs oder des Bestimmungsortes der Zahlung oder der Zahlungserstattung gemäß Abs. 3 und 4 notwendig sind;“
  * § 18a Abs 7 Z 7 lit d: „jede Bezugnahme, die die Zahlung eindeutig ausweist;“
  * § 18a Abs 7 Z 7 lit e: „gegebenenfalls die Angabe, dass die Zahlung in den Räumlichkeiten des leistenden Unternehmers eingeleitet wird.“
  * § 18a Abs 8 Satz 1: „Findet die Anforderung nach Abs. 1 auf die Zahlungsdienstleister Anwendung, so gilt für die Aufzeichnungen Folgendes:“
  * § 18a Abs 8 Z 1: „Sie werden gemäß Art. 24b der Verordnung (EU) Nr. 904/2010 dem Herkunftsmitgliedstaat des Zahlungsdienstleisters oder den Aufnahmemitgliedstaaten, wenn der Zahlungsdienstleister Zahlungsdienste in anderen Mitgliedstaaten als dem Herkunftsmitgliedstaat erbringt, zur Verfügung gestellt.“
  * § 18a Abs 8 Z 2: „Der Zahlungsdienstleister hat diese mittels eines elektronischen Standardformulars spätestens bis zum Ende des Kalendermonats, das auf das Kalendervierteljahr folgt, auf das sich die Informationen beziehen, an die Abgabenbehörden zu übermitteln.“
  * § 18a Abs 8 Z 3: „Der Zahlungsdienstleister hat, sofern er im Nachhinein erkennt, dass die übermittelten Informationen unrichtig oder unvollständig sind, diese innerhalb eines Monats ab Erkennen, zu berichtigen oder zu vervollständigen.“
  * § 18a Abs 8 Z 4: „Der Zahlungsdienstleister hat diese in elektronischer Form für einen Zeitraum von drei Kalenderjahren ab Ende des Kalenderjahres, in dem die Zahlung ausgeführt wurde, aufzubewahren.“
  * § 18a Abs 8 Z 5 Satz 1: „Der Bundesminister für Finanzen kann mit Verordnung festlegen, unter welchen Voraussetzungen welche Arten der Datenübertragung an Abgabenbehörden zugelassen sind.“
  * § 18a Abs 8 Z 5 Satz 2: „Dies umfasst auch die technischen bzw. organisatorischen Maßnahmen hinsichtlich der Übermittlung.“
  * § 18a Abs 8 Z 5 Satz 3: „In der Verordnung kann vorgesehen werden, dass sich der Unternehmer einer Übermittlungsstelle bedienen kann.“
  * § 18a Abs 9 Satz 1: „Die Bundesfinanzverwaltung ist berechtigt, die von den Zahlungsdienstleistern übermittelten Informationen und personenbezogenen Daten zu verarbeiten und zur Erhebung der Abgaben und für Zwecke der Finanzstrafrechtspflege zu verwenden.“
  * § 18a Abs 9 Satz 2: „Die Bundesfinanzverwaltung speichert die personenbezogenen Daten und Informationen für höchstens zehn Jahre nach Ende des Jahres, in dem die Daten und Informationen dem System übermittelt wurden.“
  * § 18a Abs 9 Satz 3: „Die Fristen nach § 57d FinStrG werden hievon nicht berührt.“
  * § 18a Abs 10 Satz 1: „Die Kontrolle der Einhaltung der Vorschriften des § 18a obliegt dem zuständigen Finanzamt.“
  * § 18a Abs 10 Satz 2: „Hiebei sind die für die Erhebung der Abgaben geltenden Bestimmungen, wie insbesondere die BAO, sinngemäß anzuwenden.“
  * § 18a Abs 10 Satz 3: „Die Übermittlungen (Abs. 8 Z 2 und Z 3) gelten als Abgabenerklärungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die allgemeinen Aufzeichnungspflichten des Unternehmers (§ 18) stehen in `UStG.Aufzeichnung`.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §18a“, 0 Treffer. Das heißt nur, dass unter dieser Norm im RIS (Justiz) nichts
verzeichnet ist. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* Abs 5 Satz 1 nennt die Schwelle „mehr als 25“ je Kalendervierteljahr und „denselben Zahlungsempfänger“; Satz 3 fasst mehrere Kennzeichen eines Zahlungsempfängers zusammen, aber nur, wenn der Zahlungsdienstleister davon weiß. Das Modell zählt je Zahlungsempfänger; die Zusammenfassung mehrerer Kennzeichen ist Eingabe (das Wissen des Zahlungsdienstleisters).
* Abs 8 Z 2 nennt als Frist das „Ende des Kalendermonats, das auf das Kalendervierteljahr folgt“; die Fristverlängerung bei Wochenenden oder Feiertagen (§ 108 BAO) ist nicht modelliert.

## Befunde

* **Die Pflicht entsteht erst bei mehr als 25 grenzüberschreitenden Zahlungen je Vierteljahr an denselben Zahlungsempfänger (`schwelle_grenze`).** Genau 25 lösen sie nicht aus.
* **Abs 6 nimmt Zahlungen aus der Aufzeichnung aus, zählt sie aber für die Schwelle mit (`ausnahme_zaehlt_mit`).**
* **Übermittlung bis Ende des Folgemonats des Vierteljahres (`uebermittlungBis`):** 30. April, 31. Juli, 31. Oktober, 31. Jänner des Folgejahres.
* **Der Ort ergibt sich zuerst aus der IBAN oder einem anderen Kennzeichen, erst ohne solches aus dem BIC (`ortAus`, `kennzeichen_geht_vor`).**

**Annahmen:** Tatsachen sind Pflichtfelder; fehlt eine Angabe, ist der Ort `none`. Beträge und Zahlen als natürliche Zahlen.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 50 Mutanten, 48 gültig, 48 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.

## Nicht modelliert

* @nicht-modelliert p18a/abs2: Begriffsbestimmungen (Zahlungsdienstleister, Zahlungsdienst, Zahlung, Zahler, Zahlungsempfänger, Mitgliedstaaten, Zahlungskonto, IBAN, BIC) verweisen auf das ZaDiG 2018 und Unionsrecht, die nicht modelliert sind; nur Z 6 (grenzüberschreitende Zahlung) ist modelliert.
* @nicht-modelliert p18a/abs7: Inhalt der Aufzeichnung (Z 1 bis 7: Kennzeichen, Namen, Steuernummern, Adressen, Zahlungsdaten): eine Aufzählung von Datenfeldern ohne Rechenschritt.
* @nicht-modelliert p18a/abs8/z1: Zur-Verfügung-Stellung an die Mitgliedstaaten gemäß der Verordnung (EU) Nr. 904/2010: Verweis auf Unionsrecht.
* @nicht-modelliert p18a/abs8/z5: Verordnungsermächtigung zur Datenübertragung und zur Übermittlungsstelle.
* @nicht-modelliert p18a/abs9/satz1: Datenverarbeitung der Bundesfinanzverwaltung (Befugnis, kein Rechenschritt).
* @nicht-modelliert p18a/abs9/satz3: Verweis auf § 57d FinStrG.
* @nicht-modelliert p18a/abs10: Zuständigkeit und sinngemäße Anwendung der BAO; die Übermittlungen gelten als Abgabenerklärungen: Verfahrensrecht ohne Rechenschritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18a UStG 1994 | `kennzeichen_geht_vor`, `schwelle_grenze`, `ausnahme_zaehlt_mit`

namespace AustrianLawLean.UStG.Zahlungsdienstleister

open AustrianLawLean.Grundlagen

/-! ## Ort und grenzüberschreitende Zahlung (Abs 2 Z 6, Abs 3 und 4) -/

/-- Ort im Sinn des Abs 3 und 4: ein Mitgliedstaat (mit Kennzahl) oder ein Drittland. -/
inductive Staat where
  | mitgliedstaat (kennzahl : Nat)
  | drittland
  deriving DecidableEq, Repr

/-- Abs 3 und 4: Der Ort ergibt sich aus dem Kennzeichen (IBAN oder anderes eindeutiges Kennzeichen); nur falls keines vorliegt, aus dem BIC oder
    einem anderen Geschäftskennzeichen des handelnden Zahlungsdienstleisters. Liegt keines von beiden vor, ist der Ort nicht bestimmt (`none`).
    @key p18a/abs3/satz1, p18a/abs3/z1, p18a/abs3/z2, p18a/abs4/satz1, p18a/abs4/z1, p18a/abs4/z2 -/
def ortAus (kennzeichenOrt bicOrt : Option Staat) : Option Staat :=
  match kennzeichenOrt with
  | some s => some s
  | none => bicOrt

/-- **Satz:** Ein vorhandenes Kennzeichen geht dem BIC vor. -/
theorem kennzeichen_geht_vor (a b : Staat) : ortAus (some a) (some b) = some a := rfl

/-- Abs 2 Z 6: Grenzüberschreitend ist eine Zahlung, wenn sich der Ort des Zahlers in einem Mitgliedstaat und der Ort des Zahlungsempfängers in einem
    anderen Mitgliedstaat oder einem Drittland befindet. Ist einer der Orte unbekannt, steht das nicht fest (`none`).
    @key p18a/abs2/z6 -/
def grenzueberschreitend (zahler empfaenger : Option Staat) : Option Bool :=
  match zahler, empfaenger with
  | some (.mitgliedstaat a), some e => some (decide (e ≠ .mitgliedstaat a))
  | some .drittland, some _ => some false
  | _, _ => none

/-- Nicht-Leerheit: Mitgliedstaat zu anderem Mitgliedstaat, zu Drittland, im selben Staat, Drittland als Zahlerort, unbekannt. -/
theorem grenz_beispiele :
    grenzueberschreitend (some (.mitgliedstaat 1)) (some (.mitgliedstaat 2)) = some true ∧
    grenzueberschreitend (some (.mitgliedstaat 1)) (some .drittland) = some true ∧
    grenzueberschreitend (some (.mitgliedstaat 1)) (some (.mitgliedstaat 1)) = some false ∧
    grenzueberschreitend (some .drittland) (some (.mitgliedstaat 1)) = some false ∧
    grenzueberschreitend none (some .drittland) = none ∧
    ortAus none (some .drittland) = some .drittland ∧ ortAus none none = none := by decide

/-! ## Schwelle und Ausnahme (Abs 1, 5 und 6) -/

/-- Abs 5 Satz 1: Anzahl grenzüberschreitender Zahlungen an denselben Zahlungsempfänger je Kalendervierteljahr, ab der (mehr als) die Pflicht gilt. -/
def schwelle : Nat := 25

/-- Abs 5 Satz 1: Die Anforderung gilt nur bei mehr als 25 grenzüberschreitenden Zahlungen an denselben Zahlungsempfänger im Kalendervierteljahr. Die Zahl ist
    nach Abs 5 Satz 2 und 3 je Mitgliedstaat und Kennzeichen, bei bekannter Mehrfachkennung je Zahlungsempfänger zu bilden; das Ergebnis dieser Zählung ist Eingabe.
    @key p18a/abs5/satz1, p18a/abs5/satz2, p18a/abs5/satz3 -/
def schwelleErreicht (anzahl : Nat) : Bool := decide (schwelle < anzahl)

/-- Abs 6: Zahlungen, bei denen mindestens ein Zahlungsdienstleister des Zahlungsempfängers in einem Mitgliedstaat ansässig ist, sind von den Zahlungsdienstleistern des
    Zahlers nicht aufzuzeichnen, aber in die Berechnung nach Abs 5 einzurechnen. `ausgenommen` gibt an, ob die Ausnahme für die Zahlungen vorliegt.
    @key p18a/abs6/satz1, p18a/abs6/satz2 -/
structure Zahlungen where
  /-- Anzahl der grenzüberschreitenden Zahlungen ohne Abs 6 -/
  ohneAusnahme : Nat
  /-- Anzahl der grenzüberschreitenden Zahlungen, für die die Ausnahme des Abs 6 gilt -/
  mitAusnahme : Nat

/-- Für die Schwelle zählen auch die ausgenommenen Zahlungen mit (Abs 6 Satz 2). -/
def zaehlerFuerSchwelle (z : Zahlungen) : Nat := z.ohneAusnahme + z.mitAusnahme

/-- Abs 1, 5 und 6: Aufzeichnungspflichtig sind die Zahlungen ohne Ausnahme, wenn die Schwelle (mit allen Zahlungen gezählt) erreicht ist und Österreich Herkunfts- oder Aufnahmemitgliedstaat ist.
    @key p18a/abs1/satz1, p18a/abs1/satz2 -/
def aufzuzeichnen (herkunftOderAufnahmeOesterreich : Bool) (z : Zahlungen) : Nat :=
  if herkunftOderAufnahmeOesterreich && schwelleErreicht (zaehlerFuerSchwelle z) then z.ohneAusnahme else 0

/-- **Satz (Grenze):** 25 Zahlungen lösen die Pflicht nicht aus, 26 schon. -/
theorem schwelle_grenze : schwelleErreicht 25 = false ∧ schwelleErreicht 26 = true := by decide

/-- **Satz:** Ausgenommene Zahlungen werden nicht aufgezeichnet, zählen aber für die Schwelle: 20 aufzuzeichnende und 6 ausgenommene Zahlungen führen zur Pflicht für die 20. -/
theorem ausnahme_zaehlt_mit :
    aufzuzeichnen true ⟨20, 6⟩ = 20 ∧ aufzuzeichnen true ⟨20, 5⟩ = 0 ∧ aufzuzeichnen false ⟨30, 0⟩ = 0 := by decide

/-! ## Fristen (Abs 8 und 9) -/

/-- Abs 8 Z 2: Die Informationen sind spätestens bis zum Ende des Kalendermonats zu übermitteln, der auf das Kalendervierteljahr folgt.
    @key p18a/abs8/satz1, p18a/abs8/z2 -/
def uebermittlungBis (jahr vierteljahr : Nat) : Option Datum :=
  match vierteljahr with
  | 1 => some ⟨jahr, 4, 30⟩
  | 2 => some ⟨jahr, 7, 31⟩
  | 3 => some ⟨jahr, 10, 31⟩
  | 4 => some ⟨jahr + 1, 1, 31⟩
  | _ => none

/-- Abs 8 Z 3: Unrichtige oder unvollständige Informationen sind innerhalb eines Monats ab Erkennen zu berichtigen oder zu vervollständigen.
    @key p18a/abs8/z3 -/
def berichtigungBis (erkannt : Datum) : Datum := erkannt.plusMonate 1

/-- Abs 8 Z 4: Aufbewahrung in elektronischer Form drei Kalenderjahre ab Ende des Kalenderjahres, in dem die Zahlung ausgeführt wurde.
    @key p18a/abs8/z4 -/
def aufbewahrungBis (jahrDerZahlung : Nat) : Datum := ⟨jahrDerZahlung + 3, 12, 31⟩

/-- Abs 9 Satz 2: Höchstdauer der Speicherung durch die Bundesfinanzverwaltung: zehn Jahre nach Ende des Jahres der Übermittlung.
    @key p18a/abs9/satz2 -/
def speicherHoechstensBis (jahrDerUebermittlung : Nat) : Datum := ⟨jahrDerUebermittlung + 10, 12, 31⟩

/-- Nicht-Leerheit: Fristende je Quartal, Berichtigungsfrist, Aufbewahrung und Speicherhöchstdauer. -/
theorem uebermittlung_beispiele :
    uebermittlungBis 2026 1 = some ⟨2026, 4, 30⟩ ∧ uebermittlungBis 2026 2 = some ⟨2026, 7, 31⟩ ∧
    uebermittlungBis 2026 3 = some ⟨2026, 10, 31⟩ ∧ uebermittlungBis 2026 4 = some ⟨2027, 1, 31⟩ ∧
    uebermittlungBis 2026 5 = none ∧ berichtigungBis ⟨2026, 3, 15⟩ = ⟨2026, 4, 15⟩ ∧
    aufbewahrungBis 2026 = ⟨2029, 12, 31⟩ ∧ speicherHoechstensBis 2026 = ⟨2036, 12, 31⟩ := by decide

end AustrianLawLean.UStG.Zahlungsdienstleister
