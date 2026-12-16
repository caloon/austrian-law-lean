import AustrianLawLean.Grundlagen.Wertung

/-!
# Allgemeine Informationspflichten des Unternehmers und Information durch den Heimträger (§§ 5a, 27c KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 5a (`NOR40279527`, in der Fassung BGBl. I Nr. 59/2026 und 60/2026) und § 27c (`NOR40050343`).

Zitate:
* **§ 5a Abs 1 KSchG (Einleitung):** „Bevor der Verbraucher durch einen Vertrag oder seine Vertragserklärung gebunden ist, muss ihn der Unternehmer in klarer und verständlicher
  Weise über Folgendes informieren, soweit sich diese Informationen nicht bereits unmittelbar aus den Umständen ergeben:“
* **§ 5a Abs 1 Z 1 bis 3 KSchG:** „1. die wesentlichen Eigenschaften der Ware oder Dienstleistung in dem für das Kommunikationsmittel und die Ware oder Dienstleistung angemessenen Umfang, 2. den
  Namen oder die Firma und die Telefonnummer des Unternehmers sowie die Anschrift seiner Niederlassung, 3. den Gesamtpreis der Ware oder Dienstleistung einschließlich aller Steuern und Abgaben, wenn
  aber der Preis aufgrund der Beschaffenheit der Ware oder Dienstleistung vernünftigerweise nicht im Voraus berechnet werden kann, die Art der Preisberechnung und gegebenenfalls alle zusätzlichen
  Fracht-, Liefer- oder Versandkosten oder, wenn diese Kosten vernünftigerweise nicht im Voraus berechnet werden können, das allfällige Anfallen solcher zusätzlicher Kosten,“
* **§ 5a Abs 1 Z 4 bis 8 KSchG:** „4. gegebenenfalls die Zahlungs-, Liefer- und Leistungsbedingungen, den Zeitraum, innerhalb dessen nach der Zusage des Unternehmers die Ware geliefert oder die
  Dienstleistung erbracht wird, sowie ein allenfalls vorgesehenes Verfahren beim Umgang des Unternehmers mit Beschwerden, 5. das Bestehen eines gesetzlichen Gewährleistungsrechts für Waren und seine
  wichtigsten Elemente, einschließlich seiner Mindestdauer von zwei Jahren [...] in hervorgehobener Weise unter Verwendung der harmonisierten Mitteilung laut Anhang II des Fern- und
  Auswärtsgeschäfte-Gesetzes, 5a. wenn der Hersteller dem Verbraucher eine gewerbliche Haltbarkeitsgarantie für die gesamte Ware ohne zusätzliche Kosten und mit einer Dauer von mehr als zwei Jahren
  gewährt und diese Informationen dem Unternehmer zur Verfügung stellt, die Information, dass für diese Ware eine solche Garantie gilt, deren Dauer und einen Hinweis auf das Bestehen des gesetzlichen
  Gewährleistungsrechts, [...] 5b. das Bestehen eines gesetzlichen Gewährleistungsrechts für digitale Leistungen, 5c. gegebenenfalls das Bestehen und die Bedingungen von Kundendienstleistungen und
  gewerblichen Garantien, 5d. für Waren mit digitalen Elementen und für digitale Leistungen den Mindestzeitraum, ausgedrückt als Zeitraum oder durch Angabe eines Datums, in dem der Hersteller oder
  der Anbieter Softwareaktualisierungen (§ 3 Z 20 FAGG) bereitstellt, sofern der Hersteller oder der Anbieter dem Unternehmer die Informationen zur Verfügung stellt, 6. gegebenenfalls die Laufzeit des
  Vertrags oder die Bedingungen für die Kündigung unbefristeter Verträge oder sich automatisch verlängernder Verträge, 7. gegebenenfalls die Funktionalität von Waren mit digitalen Elementen (§ 2 Z 4
  VGG) und von digitalen Leistungen einschließlich anwendbarer technischer Schutzmaßnahmen und 8. gegebenenfalls – soweit wesentlich – die Kompatibilität und Interoperabilität von Waren mit digitalen
  Elementen und von digitalen Leistungen, soweit sie dem Unternehmer bekannt sind oder vernünftigerweise bekannt sein müssen,“
* **§ 5a Abs 1 Z 9 und 10 KSchG:** „9. gegebenenfalls den Reparierbarkeitswert der Waren, 10. wenn die Z 9 nicht anwendbar ist und sofern der Hersteller dem Unternehmer die Informationen zur
  Verfügung stellt, Informationen über die Verfügbarkeit, die geschätzten Kosten und das Verfahren für die Bestellung von Ersatzteilen, die für den Erhalt der Vertragsmäßigkeit der Waren erforderlich
  sind, über die Verfügbarkeit von Reparatur- und Wartungsanleitungen und über Reparatureinschränkungen.“
* **§ 5a Abs 2 KSchG (Einleitung und Z 1 bis 8):** „Die in Abs. 1 festgelegten Informationspflichten gelten nicht für Verträge 1. über Geschäfte des täglichen Lebens, die zum Zeitpunkt des
  Vertragsabschlusses sofort erfüllt werden, 2. die dem Fern- und Auswärtsgeschäfte-Gesetz unterliegen, 3. über soziale Dienstleistungen einschließlich der Bereitstellung und Vermietung von
  Sozialwohnungen, der Kinderbetreuung oder der Unterstützung von dauerhaft oder vorübergehend hilfsbedürftigen Familien oder Personen einschließlich Langzeitpflege, 4. über
  Gesundheitsdienstleistungen gemäß Artikel 3 Buchstabe a der Richtlinie 2011/24/EU [...] unabhängig davon, ob sie von einer Einrichtung des Gesundheitswesens erbracht werden, 5. über Glücksspiele,
  die einen geldwerten Einsatz verlangen, einschließlich Lotterien, Glücksspiele in Spielkasinos und Wetten, 6. über Finanzdienstleistungen, 7. über die Begründung, den Erwerb oder die Übertragung von
  Eigentum oder anderen Rechten an unbeweglichen Sachen, 8. über den Bau von neuen Gebäuden, erhebliche Umbaumaßnahmen an bestehenden Gebäuden oder die Vermietung von Wohnraum,“
* **§ 5a Abs 2 KSchG (Z 9 bis 16):** „9. über Pauschalreisen im Sinn von Art. 3 Z 2 der Richtlinie (EU) 2015/2302 [...] 10. die in den Geltungsbereich der Richtlinie 2008/122/EG [...] fallen, 11. die vor einem
  öffentlichen Amtsträger geschlossen werden, der gesetzlich zur Unabhängigkeit und Unparteilichkeit verpflichtet ist [...], 12. über die Lieferung von Lebensmitteln, Getränken oder sonstigen
  Haushaltsgegenständen des täglichen Bedarfs, die vom Unternehmer im Rahmen häufiger und regelmäßiger Fahrten am Wohnsitz, am Aufenthaltsort oder am Arbeitsplatz des Verbrauchers geliefert werden, 13. über die
  Beförderung von Personen, 14. die unter Verwendung von Warenautomaten oder automatisierten Geschäftsräumen geschlossen werden, 15. die mit Betreibern von Telekommunikationsmitteln mit Hilfe öffentlicher
  Fernsprecher zu deren Nutzung geschlossen werden oder die zur Nutzung einer einzelnen von einem Verbraucher hergestellten Telefon-, Internet- oder Faxverbindung geschlossen werden, 16. über Waren, die aufgrund von
  Zwangsvollstreckungsmaßnahmen oder anderen gerichtlichen Maßnahmen verkauft werden.“
* **§ 27c KSchG:** „Der Heimträger hat Interessenten, die er in seine Einrichtung aufnehmen kann, auf deren Verlangen schriftlich über alle für den Vertragsabschluss sowie die Unterkunft, die Betreuung und
  die Pflege im Heim wesentlichen Belange zu informieren. Er hat in jeder Werbung für seine Einrichtung anzugeben, wo diese Informationen angefordert werden können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §5a"` (Justiz, 4 Treffer, alle mit Text gelesen), `ris.py judikatur "KSchG §27c"` (0 Treffer). Zu `§ 5a` gilt eine **Warnung zur Fassung**: Das RIS ordnet die Rechtssätze
unter „KSchG §5a“ ein, aber die Fassung vom 1. 1. 2014 (`ris.py "Konsumentenschutzgesetz" § 5a --datum 2014-01-01`, `NOR12041201`) war eine andere Bestimmung („Vertragsabschlüsse im Fernabsatz“: „Die §§ 5c bis 5i gelten für Verträge, die unter
ausschließlicher Verwendung eines oder mehrerer Fernkommunikationsmittel geschlossen werden […]“). Welche Rechtssätze die heutige Fassung betreffen, steht deshalb jeweils dabei.
* **§ 5a Abs 1 Z 3, OGH RS0132914** (`ECLI:AT:OGH0002:2019:RS0132914`, 3 Ob 112/19w, 4. 11. 2019): »Mit dem bloßen Verweis darauf, dass der Rechtsanwalt mangels anderslautender Vereinbarung Anspruch auf angemessenes
  Honorar hat, wird der Informationspflicht nach § 5a Abs 1 Z 3 KSchG nicht entsprochen.« (Die Entscheidung stammt aus 2019 und nennt § 5a Abs 1 Z 3; sie passt inhaltlich zur heutigen Z 3, der Preisangabe; die damalige Fassung wurde nicht abgefragt.) Das Modell bildet das als
  Preisangabe `verweisAufAngemessenesHonorar` ab, die nie genügt.
* **§ 5a Abs 2 Z 7, OGH RS0132913** (3 Ob 112/19w, 4. 11. 2019): »Eine Honorarvereinbarung zwischen einem Verbraucher und einem Rechtsanwalt bezüglich der Errichtung eines Liegenschaftsschenkungsvertrags fällt nicht mehr unter den
  Ausnahmetatbestand des § 5a Abs 2 Z 7 KSchG.« Das Modell bildet das als Gegenstand `honorarvereinbarung` ab.
* **OGH RS0128569** (4 Ob 204/12x, 15. 1. 2013, zu § 5a Abs 1 in der damaligen Fassung, nicht der heutigen): ein Verkauf über eine von einem dritten Unternehmen eingerichtete Online-Plattform ist ein ‚Vertragsabschluss im Fernabsatz‘; **OGH RS0123547**
  (4 Ob 92/03p u. a.; zuletzt 2013): Zweck der Vorgängerbestimmungen §§ 5a bis 5j (Fernabsatz-RL). Beide betreffen nicht den Wortlaut der heutigen Fassung und sind nur genannt, nicht modelliert.

## Spannungen

Keine belegt. Die Einordnung der Rechtssätze zur Vorfassung (§§ 5a bis 5d) unter den heutigen Paragraphennummern ist ein Hinweis auf die Fassung, keine Spannung zwischen Wortlaut und Entscheidung.

## Befunde

* **Wer unter § 5a Abs 2 fällt, schuldet keine Informationen (`ausgenommen_keine_pflicht`); sonst sind es immer die Angaben der Z 1 bis 3 (`ohne_ausnahme_grundinformationen`)**, und die der Z 4 bis 10 nur unter den dort genannten
  Bedingungen („gegebenenfalls“, „sofern der Hersteller dem Unternehmer die Informationen zur Verfügung stellt“). Z 10 (Ersatzteile) nur, wenn Z 9 (Reparierbarkeitswert) nicht anwendbar ist (`ersatzteile_nur_ohne_reparierbarkeitswert`).
* **Verträge nach dem FAGG sind ausgenommen (`fagg_ausgenommen`); die Ausnahme des Abs 2 Z 7 gilt nicht für eine Honorarvereinbarung über einen Liegenschaftsvertrag (`honorarvereinbarung_nicht_z7`, OGH RS0132913).**
* **Preisangabe nach Z 3: Berechenbarer Preis ist als Gesamtpreis anzugeben, nicht berechenbarer durch die Art der Berechnung (`preis_info_grenzen`); der bloße Verweis auf ein angemessenes Honorar genügt nie
  (`honorarverweis_genuegt_nie`, RS0132914).**
* **§ 27c: Die schriftliche Information schuldet der Heimträger nur auf Verlangen und nur Interessenten, die er aufnehmen kann (`heim_info_nur_auf_verlangen`); in jeder Werbung ist anzugeben, wo sie angefordert werden kann
  (`werbung_ohne_angabe_verstoss`).**
* **Nicht-Leerheit:** `informationen_beispiele` (alle Ausgänge der Pflicht), `preis_beispiele`, `heim_beispiele`.

**Annahmen:** (1) Die Eingabe `ausnahmen` ist die Liste der Ausnahmen, die der Vertrag erfüllt (mehrere können zugleich zutreffen); die Pflicht entfällt schon bei einer (Wortlaut: „gelten nicht für Verträge“). (2) „Soweit sich diese Informationen nicht bereits unmittelbar aus den
Umständen ergeben“ (Abs 1 Einleitung) ist als Menge `ausDenUmstaenden` der Informationen geführt, die sich schon aus den Umständen ergeben; sie werden nicht geschuldet. (3) Die „gegebenenfalls“-Bedingungen sind Tatsachen der Lage (`Lage`).

## Nicht modelliert

* § 5a Abs 1: Die Form der Information („klarer und verständlicher Weise“, „in hervorgehobener Weise unter Verwendung der harmonisierten Mitteilung laut Anhang II des Fern- und Auswärtsgeschäfte-Gesetzes“), der Inhalt der einzelnen
  Informationen und die Rechtsfolge eines Verstoßes (der Wortlaut nennt keine); die Anhänge des FAGG, die Richtlinien, auf die verwiesen wird.
* § 5a Abs 2: Wann ein Vertrag unter eine der 16 Ausnahmen fällt, ist Eingabe (Tatsache oder Wertung des Falles); `Ausnahme` zählt sie nur auf.
* § 27c: Was „alle für den Vertragsabschluss sowie die Unterkunft, die Betreuung und die Pflege im Heim wesentlichen Belange“ sind; das Verhältnis zu § 27d (siehe `KSchG.Heimvertrag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 27c KSchG, OGH RS0132913, RS0132914 | `ausgenommen_keine_pflicht`, `ersatzteile_nur_ohne_reparierbarkeitswert`, `honorarverweis_genuegt_nie`, `heim_info_nur_auf_verlangen`, `werbung_ohne_angabe_verstoss`

namespace AustrianLawLean.KSchG.Informationspflichten

/-! ## Ausnahmen (§ 5a Abs 2 KSchG) -/

/-- Die 16 Ausnahmen des § 5a Abs 2 (Z 1 bis 16). -/
inductive Ausnahme where
  /-- Z 1: Geschäfte des täglichen Lebens, die zum Zeitpunkt des Vertragsabschlusses sofort erfüllt werden. -/
  | z1TaeglichesLeben
  /-- Z 2: Verträge, die dem Fern- und Auswärtsgeschäfte-Gesetz unterliegen. -/
  | z2Fagg
  /-- Z 3: Soziale Dienstleistungen. -/
  | z3SozialeDienstleistung
  /-- Z 4: Gesundheitsdienstleistungen. -/
  | z4Gesundheit
  /-- Z 5: Glücksspiele mit geldwertem Einsatz. -/
  | z5Gluecksspiel
  /-- Z 6: Finanzdienstleistungen. -/
  | z6Finanz
  /-- Z 7: Begründung, Erwerb oder Übertragung von Eigentum oder anderen Rechten an unbeweglichen Sachen. -/
  | z7Liegenschaft
  /-- Z 8: Bau von neuen Gebäuden, erhebliche Umbaumaßnahmen, Vermietung von Wohnraum. -/
  | z8BauUndWohnraum
  /-- Z 9: Pauschalreisen. -/
  | z9Pauschalreise
  /-- Z 10: Teilzeitnutzungsverträge und ähnliche (Richtlinie 2008/122/EG). -/
  | z10Teilzeitnutzung
  /-- Z 11: Verträge vor einem öffentlichen Amtsträger. -/
  | z11Amtstraeger
  /-- Z 12: Lieferung von Waren des täglichen Bedarfs bei häufigen und regelmäßigen Fahrten. -/
  | z12Haustuerlieferung
  /-- Z 13: Beförderung von Personen. -/
  | z13Personenbefoerderung
  /-- Z 14: Warenautomaten und automatisierte Geschäftsräume. -/
  | z14Automat
  /-- Z 15: Öffentliche Fernsprecher und einzelne Verbindungen. -/
  | z15Fernsprecher
  /-- Z 16: Waren, die aufgrund von Zwangsvollstreckungsmaßnahmen oder anderen gerichtlichen Maßnahmen verkauft werden. -/
  | z16Zwangsvollstreckung
  deriving DecidableEq, Repr

/-- Die Informationen des Abs 1 (Z 1 bis 10, mit 5a bis 5d). -/
inductive Info where
  | eigenschaften | unternehmer | gesamtpreis | bedingungen | gewaehrleistungWaren | haltbarkeitsgarantie
  | gewaehrleistungDigital | kundendienstUndGarantien | softwareaktualisierung | laufzeit | funktionalitaet
  | kompatibilitaet | reparierbarkeitswert | ersatzteile
  deriving DecidableEq, Repr

/-- Tatsachen der Lage, von denen die „gegebenenfalls“-Informationen abhängen (Annahme 3). Alle Felder sind Pflichtfelder. -/
structure Lage where
  /-- Z 4: Es gibt Zahlungs-, Liefer- oder Leistungsbedingungen, Zusagen zur Lieferzeit oder ein Beschwerdeverfahren. -/
  bedingungenVorhanden : Bool
  /-- Z 5: Vertrag über Waren. -/
  ware : Bool
  /-- Z 5a: Der Hersteller gewährt eine Haltbarkeitsgarantie über zwei Jahre ohne Zusatzkosten und stellt dem Unternehmer die Informationen zur Verfügung. -/
  haltbarkeitsgarantieMitInfo : Bool
  /-- Z 5b: Vertrag über digitale Leistungen. -/
  digitaleLeistung : Bool
  /-- Z 5c: Es gibt Kundendienstleistungen oder gewerbliche Garantien. -/
  kundendienstOderGarantie : Bool
  /-- Z 5d: Ware mit digitalen Elementen oder digitale Leistung, und der Hersteller oder Anbieter stellt die Informationen zur Verfügung. -/
  softwareaktualisierungMitInfo : Bool
  /-- Z 6: Vertrag mit Laufzeit, unbefristet oder sich automatisch verlängernd. -/
  laufzeitvertrag : Bool
  /-- Z 7: Ware mit digitalen Elementen oder digitale Leistung (Funktionalität). -/
  funktionalitaet : Bool
  /-- Z 8: Kompatibilität und Interoperabilität sind wesentlich und dem Unternehmer bekannt oder erkennbar. -/
  kompatibilitaet : Bool
  /-- Z 9: Es gibt einen Reparierbarkeitswert der Waren. -/
  reparierbarkeitswert : Bool
  /-- Z 10: Der Hersteller stellt die Informationen über Ersatzteile und Reparaturanleitungen zur Verfügung. -/
  ersatzteileMitInfo : Bool

/-- § 5a Abs 1: Welche Informationen schuldet der Unternehmer vor der Bindung des Verbrauchers? Keine, wenn eine Ausnahme des Abs 2 zutrifft; sonst Z 1 bis 3 immer, die übrigen unter ihren Bedingungen,
    ohne die, die sich schon unmittelbar aus den Umständen ergeben (Annahmen 1 und 2). -/
def geschuldet (l : Lage) (ausnahmen : List Ausnahme) (ausDenUmstaenden : List Info) : List Info :=
  if ausnahmen.isEmpty then
    ([Info.eigenschaften, Info.unternehmer, Info.gesamtpreis] ++
      (if l.bedingungenVorhanden then [Info.bedingungen] else []) ++
      (if l.ware then [Info.gewaehrleistungWaren] else []) ++
      (if l.haltbarkeitsgarantieMitInfo then [Info.haltbarkeitsgarantie] else []) ++
      (if l.digitaleLeistung then [Info.gewaehrleistungDigital] else []) ++
      (if l.kundendienstOderGarantie then [Info.kundendienstUndGarantien] else []) ++
      (if l.softwareaktualisierungMitInfo then [Info.softwareaktualisierung] else []) ++
      (if l.laufzeitvertrag then [Info.laufzeit] else []) ++
      (if l.funktionalitaet then [Info.funktionalitaet] else []) ++
      (if l.kompatibilitaet then [Info.kompatibilitaet] else []) ++
      (if l.reparierbarkeitswert then [Info.reparierbarkeitswert] else []) ++
      (if !l.reparierbarkeitswert && l.ersatzteileMitInfo then [Info.ersatzteile] else [])).filter
      (fun i => !ausDenUmstaenden.contains i)
  else []

/-- Befund (§ 5a Abs 2): Trifft eine Ausnahme zu, ist keine Information geschuldet. -/
theorem ausgenommen_keine_pflicht (l : Lage) (a : Ausnahme) (rest : List Ausnahme) (u : List Info) :
    geschuldet l (a :: rest) u = [] := by
  simp [geschuldet]

/-- Befund (§ 5a Abs 2 Z 2): Ein Vertrag, der dem FAGG unterliegt, löst die Informationspflichten des § 5a nicht aus. -/
theorem fagg_ausgenommen (l : Lage) (u : List Info) : geschuldet l [Ausnahme.z2Fagg] u = [] := by
  simp [geschuldet]

/-- Befund (§ 5a Abs 1): Ohne Ausnahme und wenn sich nichts aus den Umständen ergibt, sind Eigenschaften, Unternehmer und Gesamtpreis immer zu nennen. -/
theorem ohne_ausnahme_grundinformationen (l : Lage) :
    Info.eigenschaften ∈ geschuldet l [] [] ∧ Info.unternehmer ∈ geschuldet l [] [] ∧ Info.gesamtpreis ∈ geschuldet l [] [] := by
  simp [geschuldet]

/-- Befund (§ 5a Abs 1 Z 10): Die Information über Ersatzteile wird nur geschuldet, wenn Z 9 (Reparierbarkeitswert) nicht anwendbar ist. -/
theorem ersatzteile_nur_ohne_reparierbarkeitswert (l : Lage) (ausn : List Ausnahme) (u : List Info)
    (h : Info.ersatzteile ∈ geschuldet l ausn u) : l.reparierbarkeitswert = false := by
  unfold geschuldet at h
  split at h
  · simp only [List.mem_filter, List.mem_append] at h
    obtain ⟨h, -⟩ := h
    rcases l with ⟨_, _, _, _, _, _, _, _, _, r, _⟩
    cases r <;> simp_all
  · simp at h

/-- Befund (§ 5a Abs 1 Einleitung): Was sich schon unmittelbar aus den Umständen ergibt, wird nicht geschuldet. -/
theorem aus_umstaenden_nicht_geschuldet (l : Lage) (ausn : List Ausnahme) (u : List Info) (i : Info) (h : i ∈ u) :
    i ∉ geschuldet l ausn u := by
  unfold geschuldet
  split
  · simp [List.mem_filter, h]
  · simp

/-- Beispiele (alle Ausgänge): Ein Online-Verkauf einer Ware mit Garantie: Eigenschaften, Unternehmer, Gesamtpreis, Gewährleistung für Waren und Kundendienst. Ein Vertrag, der dem FAGG unterliegt: keine.
    Ergibt sich der Unternehmer aus den Umständen (etwa Ladenschild), entfällt diese Angabe. Mit Reparierbarkeitswert statt Ersatzteilinformation. -/
theorem informationen_beispiele :
    let l : Lage :=
      { bedingungenVorhanden := false, ware := true, haltbarkeitsgarantieMitInfo := false, digitaleLeistung := false,
        kundendienstOderGarantie := true, softwareaktualisierungMitInfo := false, laufzeitvertrag := false, funktionalitaet := false,
        kompatibilitaet := false, reparierbarkeitswert := false, ersatzteileMitInfo := false }
    geschuldet l [] [] = [Info.eigenschaften, Info.unternehmer, Info.gesamtpreis, Info.gewaehrleistungWaren, Info.kundendienstUndGarantien] ∧
    geschuldet l [Ausnahme.z2Fagg] [] = [] ∧
    geschuldet l [] [Info.unternehmer] = [Info.eigenschaften, Info.gesamtpreis, Info.gewaehrleistungWaren, Info.kundendienstUndGarantien] ∧
    geschuldet { l with reparierbarkeitswert := true, ersatzteileMitInfo := true } [] [] =
      [Info.eigenschaften, Info.unternehmer, Info.gesamtpreis, Info.gewaehrleistungWaren, Info.kundendienstUndGarantien, Info.reparierbarkeitswert] ∧
    geschuldet { l with ersatzteileMitInfo := true } [] [] =
      [Info.eigenschaften, Info.unternehmer, Info.gesamtpreis, Info.gewaehrleistungWaren, Info.kundendienstUndGarantien, Info.ersatzteile] := by
  decide

/-! ## Preisangabe (§ 5a Abs 1 Z 3 KSchG, OGH RS0132914) -/

/-- Wie der Unternehmer den Preis angibt. -/
inductive Preisangabe where
  /-- Der Gesamtpreis einschließlich aller Steuern und Abgaben. -/
  | gesamtpreis
  /-- Die Art der Preisberechnung (und gegebenenfalls die zusätzlichen Kosten). -/
  | artDerBerechnung
  /-- Der bloße Verweis darauf, dass mangels anderer Vereinbarung ein angemessenes Honorar gebührt (RS0132914). -/
  | verweisAufAngemessenesHonorar
  /-- Keine Angabe. -/
  | keine
  deriving DecidableEq, Repr

/-- § 5a Abs 1 Z 3: Genügt die Angabe? Ist der Preis vernünftigerweise im Voraus berechenbar, genügt nur der Gesamtpreis; sonst die Art der Preisberechnung. Der bloße Verweis auf ein
    angemessenes Honorar genügt in keinem Fall (RS0132914). -/
def preisInfoGenuegt (p : Preisangabe) (preisVorausBerechenbar : Bool) : Bool :=
  match p, preisVorausBerechenbar with
  | .gesamtpreis, true => true
  | .artDerBerechnung, false => true
  | _, _ => false

/-- Rechtsprechungssatz (RS0132914): Der bloße Verweis auf ein angemessenes Honorar genügt weder bei berechenbarem noch bei nicht berechenbarem Preis. -/
theorem honorarverweis_genuegt_nie (b : Bool) : preisInfoGenuegt .verweisAufAngemessenesHonorar b = false := by
  cases b <;> rfl

/-- Befund (§ 5a Abs 1 Z 3), Grenzen: Beim berechenbaren Preis genügt der Gesamtpreis, die Art der Berechnung allein nicht; beim nicht berechenbaren Preis umgekehrt; keine Angabe nie. -/
theorem preis_info_grenzen :
    preisInfoGenuegt .gesamtpreis true = true ∧ preisInfoGenuegt .artDerBerechnung true = false ∧
    preisInfoGenuegt .artDerBerechnung false = true ∧ preisInfoGenuegt .gesamtpreis false = false ∧
    preisInfoGenuegt .keine true = false ∧ preisInfoGenuegt .keine false = false := by
  decide

/-- Beispiele (alle Ausgänge der Preisangabe), siehe `preis_info_grenzen` und `honorarverweis_genuegt_nie`: Ein Rechtsanwalt nennt ein Pauschalhonorar (Gesamtpreis, berechenbar): genügt. Er verweist nur auf das
    angemessene Honorar: genügt nicht. -/
theorem preis_beispiele :
    preisInfoGenuegt .gesamtpreis true = true ∧ preisInfoGenuegt .verweisAufAngemessenesHonorar true = false := by
  decide

/-! ## Ausnahme Z 7 und Honorarvereinbarung (OGH RS0132913) -/

/-- Worüber der Vertrag geschlossen wird (für Z 7). -/
inductive Gegenstand where
  /-- Begründung, Erwerb oder Übertragung von Eigentum oder anderen Rechten an unbeweglichen Sachen selbst. -/
  | liegenschaftsrecht
  /-- Eine Honorarvereinbarung zwischen Verbraucher und Rechtsanwalt über die Errichtung eines Liegenschaftsvertrags (RS0132913). -/
  | honorarvereinbarung
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Fällt der Vertrag unter die Ausnahme des Abs 2 Z 7? Nur die Liegenschaftsverträge selbst, nicht die Honorarvereinbarung darüber (RS0132913). -/
def ausnahmeZ7Anwendbar : Gegenstand → Bool
  | .liegenschaftsrecht => true
  | _ => false

/-- Rechtsprechungssatz (RS0132913): Die Honorarvereinbarung über einen Liegenschaftsschenkungsvertrag fällt nicht unter Z 7. -/
theorem honorarvereinbarung_nicht_z7 :
    ausnahmeZ7Anwendbar .honorarvereinbarung = false ∧ ausnahmeZ7Anwendbar .liegenschaftsrecht = true ∧ ausnahmeZ7Anwendbar .anderes = false := by
  decide

/-! ## Information durch den Heimträger (§ 27c KSchG) -/

/-- § 27c Satz 1: Schuldet der Heimträger die schriftliche Information? Interessenten, die er aufnehmen kann, auf deren Verlangen. -/
def heimInfoGeschuldet (aufnehmenKann verlangt : Bool) : Bool := aufnehmenKann && verlangt

/-- § 27c Satz 2: Genügt die Werbung? In jeder Werbung ist anzugeben, wo die Informationen angefordert werden können (ohne Werbung: nichts zu prüfen). -/
def werbungGenuegt (istWerbung angabeWoAnzufordern : Bool) : Bool := !istWerbung || angabeWoAnzufordern

/-- Befund (§ 27c Satz 1): Ohne Verlangen oder bei einem Interessenten, den er nicht aufnehmen kann, besteht keine Pflicht. -/
theorem heim_info_nur_auf_verlangen (a v : Bool) :
    heimInfoGeschuldet a false = false ∧ heimInfoGeschuldet false v = false ∧ heimInfoGeschuldet true true = true := by
  simp [heimInfoGeschuldet]

/-- Befund (§ 27c Satz 2): Eine Werbung ohne Angabe, wo die Informationen angefordert werden können, genügt nicht; mit Angabe oder ohne Werbung ist alles in Ordnung. -/
theorem werbung_ohne_angabe_verstoss :
    werbungGenuegt true false = false ∧ werbungGenuegt true true = true ∧ werbungGenuegt false false = true := by
  decide

/-- Beispiele (alle Ausgänge von § 27c). -/
theorem heim_beispiele :
    heimInfoGeschuldet true true = true ∧ heimInfoGeschuldet true false = false ∧ heimInfoGeschuldet false true = false ∧
    werbungGenuegt true false = false ∧ werbungGenuegt true true = true := by
  decide

end AustrianLawLean.KSchG.Informationspflichten
