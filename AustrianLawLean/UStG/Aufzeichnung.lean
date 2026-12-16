import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufzeichnungspflichten und buchmäßiger Nachweis (§ 18 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 18 (`NOR40263529`).

Zitate:
* **§ 18 UStG 1994:**
  * § 18 Abs 1 Satz 1: „Der Unternehmer ist verpflichtet, zur Feststellung der Steuer und der Grundlagen ihrer Berechnung Aufzeichnungen zu führen.“
  * § 18 Abs 1 Satz 2: „Diese Verpflichtung gilt in den Fällen des § 11 Abs. 14 auch für Personen, die nicht Unternehmer sind.“
  * § 18 Abs 2 Satz 1: „Der Aufzeichnungspflicht ist genügt, wenn“
  * § 18 Abs 2 Z 1 Satz 1: „die vereinbarten, im Falle der Istbesteuerung die vereinnahmten Entgelte für die vom Unternehmer ausgeführten Lieferungen und sonstigen Leistungen fortlaufend, unter Angabe des Tages derart aufgezeichnet werden, dass zu ersehen ist, wie sich die Entgelte auf steuerpflichtige Umsätze, getrennt nach Steuersätzen, und auf steuerfreie Umsätze verteilen.“
  * § 18 Abs 2 Z 1 Satz 2: „Die Entgelte für Umsätze, bei denen die Steuer vom Empfänger der Leistung geschuldet wird, sind gesondert aufzuzeichnen;“
  * § 18 Abs 2 Z 2 Satz 1: „die vereinnahmten Entgelte für noch nicht ausgeführte Lieferungen und sonstige Leistungen fortlaufend, unter Angabe des Tages derart aufgezeichnet werden, dass zu ersehen ist, wie sich die Entgelte auf steuerpflichtige Umsätze, getrennt nach Steuersätzen, und auf steuerfreie Umsätze verteilen.“
  * § 18 Abs 2 Z 2 Satz 2: „Die Entgelte für Umsätze, bei denen die Steuer vom Empfänger der Leistung geschuldet wird, sind gesondert aufzuzeichnen;“
  * § 18 Abs 2 Z 3: „die Bemessungsgrundlagen für die Umsätze gemäß § 1 Abs. 1 Z 2, § 3 Abs. 2 und § 3a Abs. 1a aufgezeichnet werden. Z 1 gilt sinngemäß;“
  * § 18 Abs 2 Z 4 Strich 1: „die nach § 11 Abs. 12 und 14 sowie nach § 16 Abs. 2 geschuldeten Steuerbeträge und“
  * § 18 Abs 2 Z 4 Strich 2: „die Bemessungsgrundlagen für die Lieferungen und sonstigen Leistungen, für die die Steuer gemäß § 19 Abs. 1 zweiter Satz, Abs. 1a, Abs. 1b, Abs. 1c, Abs. 1d und Abs. 1e geschuldet wird, getrennt nach Steuersätzen, sowie die hierauf entfallenden Steuerbeträge“
  * § 18 Abs 2 Z 4 Schlussteil: „aufgezeichnet werden;“
  * § 18 Abs 2 Z 5 Satz 1: „– die Entgelte für steuerpflichtige Lieferungen und sonstige Leistungen, die an den Unternehmer für sein Unternehmen aus geführt worden sind,“
  * § 18 Abs 2 Z 5 Strich 1: „die vor Ausführung dieser Umsätze gezahlten Entgelte, soweit für sie die Steuerschuld gemäß § 19 Abs. 2 Z 1 lit. a entsteht,“
  * § 18 Abs 2 Z 5 Strich 2: „und die auf diese Entgelte entfallende Steuer fortlaufend aufgezeichnet werden;“
  * § 18 Abs 2 Z 6: „die Bemessungsgrundlage (§ 5) von eingeführten Gegenständen und die für ihre Einfuhr entrichtete Einfuhrumsatzsteuer unter Angabe des Tages der Entrichtung fortlaufend aufgezeichnet werden;“
  * § 18 Abs 2 Z 7: „die aufgezeichneten Entgelte (Z 1 und 2) und Steuerbeträge sowie die Bemessungsgrundlagen für die Umsätze gemäß § 1 Abs. 1 Z 2, § 3 Abs. 2 und § 3a Abs. 1a, mindestens zum Schluss jedes Voranmeldungszeitraumes, aufgerechnet werden.“
  * § 18 Abs 3 Satz 1: „Der Unternehmer kann die im Abs. 2 Z 1 und 2 festgelegte Aufzeichnungspflicht auch in der Weise erfüllen, daß er Entgelt und Steuerbetrag in einer Summe aufzeichnet.“
  * § 18 Abs 3 Satz 2: „Die Verpflichtung zur Trennung von Entgelten nach Steuersätzen und steuerfreien Umsätzen wird hiedurch nicht berührt.“
  * § 18 Abs 3 Satz 3: „Spätestens zum Schluß jedes Voranmeldungszeitraumes hat der Unternehmer die Summe der Entgelte zu errechnen und aufzuzeichnen.“
  * § 18 Abs 4 Satz 1: „Der Unternehmer kann die im Abs. 2 Z 5 festgelegte Aufzeichnungspflicht auch in der Weise erfüllen, daß er Entgelt und Steuerbetrag in einer Summe, getrennt nach den in den Eingangsrechnungen angewandten Steuersätzen, aufzeichnet.“
  * § 18 Abs 4 Satz 2: „Spätestens zum Schluß jedes Voranmeldungszeitraumes hat der Unternehmer die Summe der Entgelte und die Summe der Steuerbeträge zu errechnen und aufzuzeichnen.“
  * § 18 Abs 4 Satz 3: „Die Verpflichtung zur Aufzeichnung nach Abs. 2 Z 5 und 6 entfällt, wenn der Unternehmer nur Umsätze bewirkt, für die der Vorsteuerabzug nach 12 Abs. 1 ausgeschlossen ist; die Verpflichtung entfällt nicht, insoweit der Unternehmer gemäß § 6 Abs. 1 Z 9 lit. a steuerfreie Umsätze tätigt.“
  * § 18 Abs 5 Satz 1: „In den Fällen des § 12 Abs. 4 und 5 Z 2 müssen aus den Aufzeichnungen des Unternehmers jene Vorsteuerbeträge leicht nachprüfbar zu ersehen sein, welche den zum Vorsteuerabzug berechtigenden Umsätzen ganz oder teilweise zuzurechnen sind.“
  * § 18 Abs 5 Satz 2: „Außerdem hat der Unternehmer in diesen Fällen die Entgelte für die Umsätze, die nach § 12 Abs. 3 oder Art. 12 Abs. 5 den Vorsteuerabzug ausschließen, getrennt von den übrigen Entgelten aufzuzeichnen, wobei die Verpflichtung zur Trennung der Entgelte nach Abs. 2 Z 1 und 2 unberührt bleibt.“
  * § 18 Abs 6 Satz 1: „Macht der Unternehmer von der Vorschrift des § 12 Abs. 7 Gebrauch, so hat er die Aufzeichnungspflichten der Abs. 1 bis 5 für jeden Betrieb gesondert zu erfüllen.“
  * § 18 Abs 6 Satz 2: „In den Fällen des § 12 Abs. 10 bis 12 hat der Unternehmer die Berechnungsgrundlagen für den Ausgleich aufzuzeichnen, der von ihm in den in Betracht kommenden Kalenderjahren durchzuführen ist.“
  * § 18 Abs 7 Satz 1: „Unternehmern, denen nach Art und Umfang ihres Unternehmens eine Trennung der Entgelte nach Steuersätzen im Sinne des Abs. 2 Z 1, 2 und Abs. 3 nicht zumutbar ist, kann das Finanzamt auf Antrag gestatten, daß sie die Entgelte nachträglich unter Berücksichtigung des Wareneinganges trennen.“
  * § 18 Abs 7 Satz 2: „Das Finanzamt darf nur ein Verfahren zulassen, dessen steuerliches Ergebnis nicht wesentlich von dem Ergebnis einer Aufzeichnung der Entgelte, getrennt nach Steuersätzen, abweicht.“
  * § 18 Abs 8: „Hängt die Besteuerung von einem buchmäßigen Nachweis ab, so sind die diesem Nachweis dienenden Bücher oder Aufzeichnungen zu führen und mit den dazugehörigen Unterlagen aufzubewahren; die nachzuweisenden Voraussetzungen müssen daraus leicht nachprüfbar zu ersehen sein.“
  * § 18 Abs 9: „Wird die abziehbare Vorsteuer nach einem Durchschnittssatz gemäß § 14 Abs. 1 Z 1 berechnet, so ist der Unternehmer insoweit von der Aufzeichnungspflicht gemäß § 18 Abs. 2 Z 5 und 6 befreit.“
  * § 18 Abs 10 Satz 1: „Die Aufzeichnungen und Unterlagen, die Grundstücke im Sinne des § 6 Abs. 1 Z 9 lit. a betreffen, sind zweiundzwanzig Jahre aufzubewahren.“
  * § 18 Abs 10 Satz 2: „Aufzeichnungen und Unterlagen, die nur Eigentumsübertragungen – ausgenommen von Geschäftsräumen – aufgrund eines Anspruches gemäß § 15c WGG betreffen, sind hingegen zwölf Jahre aufzubewahren.“
  * § 18 Abs 11 Satz 1: „Unterstützt ein Unternehmer, der nicht selbst Steuerschuldner ist, die Lieferung von Gegenständen, deren Beförderung oder Versendung im Inland endet, an einen Abnehmer gemäß Art. 3 Abs. 4 oder sonstige Leistungen im Inland an einen Nichtunternehmer durch die Nutzung einer elektronischen Schnittstelle, beispielsweise eines Marktplatzes, einer Plattform, eines Portals oder Ähnlichem, muss dieser Unternehmer Aufzeichnungen über diese Umsätze führen.“
  * § 18 Abs 11 Satz 2: „Diese Aufzeichnungen müssen so ausführlich sein, dass die Abgabenbehörden feststellen können, ob die Steuer korrekt berücksichtigt worden ist.“
  * § 18 Abs 11 Satz 3: „Der Bundesminister für Finanzen kann mit Verordnung bestimmen, welche Informationen die Aufzeichnungen enthalten müssen.“
  * § 18 Abs 12 Satz 1: „Die Aufzeichnungen nach Abs. 11 sind auf Verlangen elektronisch zur Verfügung zu stellen.“
  * § 18 Abs 12 Satz 2: „Übersteigt der Gesamtwert der Umsätze, für die eine Aufzeichnungspflicht besteht, insgesamt 1.000.000 Euro pro Kalenderjahr, hat der Unternehmer diese Aufzeichnungen auch ohne Aufforderung bis zum 31. Jänner des Folgejahres elektronisch zu übermitteln.“
  * § 18 Abs 12 Satz 3: „Die Aufzeichnungen sind vom Ende des Jahres an, in dem der Umsatz bewirkt wurde, zehn Jahre lang aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Aufzeichnung der Zahlungsdienstleister (§ 18a) steht in `UStG.Zahlungsdienstleister`; Rechnungen (§ 11) in `UStG.Rechnung`; die Steuersätze, nach denen die Entgelte zu trennen sind, in `UStG.Steuersatz`.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §18“, 0 Treffer. Das heißt nur, dass unter dieser Norm im RIS (Justiz) nichts
verzeichnet ist; ob Rechtsprechung die Bestimmung anders zitiert, ist nicht geprüft. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* Abs 10 Satz 2 spricht von Unterlagen, die „nur“ WGG-Eigentumsübertragungen betreffen; für gemischte Unterlagen enthält der Text keine Rangregel.
* Abs 10 und Abs 12 Satz 3 nennen Aufbewahrungsfristen (22, 12 bzw. 10 Jahre), Abs 10 aber keinen Fristbeginn. Das Modell übernimmt für Abs 10 nur die Dauer; den Beginn (§ 132 BAO) nennt § 18 nicht und er ist nicht modelliert.
* Abs 4 Satz 3 Halbsatz 2 („die Verpflichtung entfällt nicht, insoweit der Unternehmer gemäß § 6 Abs. 1 Z 9 lit. a steuerfreie Umsätze tätigt“) lässt offen, wie „insoweit“ aufzuteilen ist, wenn nur ein Teil der Umsätze steuerfreie Grundstücksumsätze sind; das Modell behandelt das Vorliegen steuerfreier Grundstücksumsätze als Schalter für die ganze Pflicht (`z5z6Entfaellt`).

## Befunde

* **Die Aufzeichnungen der Z 5 und 6 entfallen nur für Unternehmer, die ausschließlich Umsätze ohne Vorsteuerabzug haben, nicht bei steuerfreien Grundstücksumsätzen (`z5z6Entfaellt`, `grundstuecksumsaetze_halten_pflicht`).** Auch beim Durchschnittssatz nach § 14 Abs 1 Z 1 entfallen sie (Abs 9, `durchschnittssatz_befreit`).
* **Aufbewahrung: 22 Jahre bei Grundstücksunterlagen, 12 Jahre bei Eigentumsübertragungen nach § 15c WGG (außer Geschäftsräume) (`aufbewahrung_beispiele`, `aufbewahrung_grundstuecke_und_wgg`).** Ob für Unterlagen, die zugleich Grundstücke und eine WGG-Eigentumsübertragung betreffen, 12 oder 22 Jahre gelten, sagt der Text nicht („nur“ in Satz 2); die Unterlagenart ist Eingabe.
* **Plattformen: Die Aufzeichnungen sind auf Verlangen vorzulegen, bei einem Gesamtwert über 1 000 000 Euro je Kalenderjahr ohne Aufforderung bis 31. Jänner des Folgejahres (`vorlage_ohne_aufforderung_grenze`).**
* **Das Netto je Steuersatz bleibt getrennt (`summe_je_satz_trennt`):** Wer Entgelt und Steuer in einer Summe aufzeichnet, muss weiter nach Sätzen trennen.

**Annahmen:** Tatsachen sind Pflichtfelder; die „wesentliche Abweichung“ (Abs 7 Satz 2) ist eine `Wertung` mit Voreinstellung `.offen`. Beträge in Cent.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 54 Mutanten, 52 gültig, 52 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.

## Nicht modelliert

* @nicht-modelliert p18/abs2/z1/satz2: Gesonderte Aufzeichnung der Entgelte bei Übergang der Steuerschuld: eine Untergliederung der Aufzeichnung, nicht eine Rechenregel.
* @nicht-modelliert p18/abs2/z2/satz2: ebenso für die Entgelte für noch nicht ausgeführte Leistungen.
* @nicht-modelliert p18/abs5: Leichte Nachprüfbarkeit der zuzurechnenden Vorsteuerbeträge bei Aufteilung (§ 12 Abs 4 und 5 Z 2) und gesonderte Aufzeichnung der Entgelte für Umsätze, die den Vorsteuerabzug ausschließen: Formvorschrift der Aufzeichnung ohne Rechenschritt; § 12 Abs 3, 4 und 5 sind nicht modelliert.
* @nicht-modelliert p18/abs6: Gesonderte Aufzeichnung für jeden Betrieb (§ 12 Abs 7) und Berechnungsgrundlagen des Ausgleichs (§ 12 Abs 10 bis 12): Verweis auf nicht modellierte Vorschriften.
* @nicht-modelliert p18/abs11/satz3: Verordnungsermächtigung für den Inhalt der Aufzeichnungen.
* @nicht-modelliert p18/abs11/satz2: Der Anforderungsmaßstab der ausreichenden Ausführlichkeit (Abgabenbehörden müssen die Steuer überprüfen können) ist ein unbestimmter Maßstab für den Inhalt der Aufzeichnung, kein Rechenschritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 UStG 1994 | `z5z6_entfallen`, `grundstuecksumsaetze_halten_pflicht`, `durchschnittssatz_befreit`, `summe_je_satz_trennt`

namespace AustrianLawLean.UStG.Aufzeichnung

open AustrianLawLean.UStG.Steuersatz AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Wer aufzeichnen muss und was (Abs 1, 2, 4, 9) -/

/-- Abs 1: Der Unternehmer ist verpflichtet, zur Feststellung der Steuer und der Grundlagen ihrer Berechnung Aufzeichnungen zu führen; die Verpflichtung gilt
    in den Fällen des § 11 Abs 14 auch für Personen, die nicht Unternehmer sind. `false` heißt nur, dass Abs 1 keine Pflicht begründet.
    @key p18/abs1 -/
def aufzeichnungspflichtig (unternehmer schuldetNachParagraph11Abs14 : Bool) : Bool := unternehmer || schuldetNachParagraph11Abs14

/-- Die einzelnen Aufzeichnungen des Abs 2. -/
inductive Aufzeichnung where
  /-- Z 1: vereinbarte (bei Istbesteuerung vereinnahmte) Entgelte für ausgeführte Lieferungen und sonstige Leistungen -/
  | z1
  /-- Z 2: vereinnahmte Entgelte für noch nicht ausgeführte Lieferungen und sonstige Leistungen -/
  | z2
  /-- Z 3: Bemessungsgrundlagen für Umsätze nach § 1 Abs 1 Z 2, § 3 Abs 2 und § 3a Abs 1a -/
  | z3
  /-- Z 4: geschuldete Steuerbeträge nach § 11 Abs 12 und 14 und § 16 Abs 2, Bemessungsgrundlagen bei Übergang der Steuerschuld -/
  | z4
  /-- Z 5: Entgelte und Steuer für Leistungen an den Unternehmer für sein Unternehmen -/
  | z5
  /-- Z 6: Bemessungsgrundlage und Einfuhrumsatzsteuer eingeführter Gegenstände -/
  | z6
  /-- Z 7: Aufrechnung der aufgezeichneten Entgelte, Steuerbeträge und Bemessungsgrundlagen zum Schluss jedes Voranmeldungszeitraumes -/
  | z7
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Unternehmers für die Aufzeichnungspflichten. -/
structure Lage where
  /-- Es gibt ausgeführte Lieferungen und sonstige Leistungen (Z 1). -/
  ausgefuehrteUmsaetze : Bool
  /-- Es werden Entgelte für noch nicht ausgeführte Leistungen vereinnahmt (Z 2). -/
  anzahlungen : Bool
  /-- Es gibt Umsätze nach § 1 Abs 1 Z 2, § 3 Abs 2 oder § 3a Abs 1a (Z 3). -/
  gleichgestellteUmsaetze : Bool
  /-- Es gibt Steuerbeträge nach § 11 Abs 12 und 14 oder § 16 Abs 2 oder einen Übergang der Steuerschuld nach § 19 (Z 4). -/
  geschuldeteSteuer : Bool
  /-- Es gibt Eingangsleistungen für das Unternehmen (Z 5). -/
  eingangsleistungen : Bool
  /-- Es gibt Einfuhren (Z 6). -/
  einfuhren : Bool
  /-- Abs 4 Satz 3: Der Unternehmer bewirkt nur Umsätze, für die der Vorsteuerabzug nach § 12 Abs 1 ausgeschlossen ist. -/
  nurAusgeschlosseneUmsaetze : Bool
  /-- Abs 4 Satz 3 Halbsatz 2: Der Unternehmer tätigt steuerfreie Umsätze nach § 6 Abs 1 Z 9 lit a (Grundstücke). -/
  steuerfreieGrundstuecksumsaetze : Bool
  /-- Abs 9: Die abziehbare Vorsteuer wird nach einem Durchschnittssatz gemäß § 14 Abs 1 Z 1 berechnet. -/
  durchschnittssatzParagraph14 : Bool

/-- Abs 4 Satz 3 und Abs 9: Die Aufzeichnungen nach Z 5 und 6 entfallen für Unternehmer mit ausschließlich vorsteuerabzugsausschließenden Umsätzen,
    nicht aber, soweit sie steuerfreie Grundstücksumsätze tätigen, und bei Berechnung der Vorsteuer nach dem Durchschnittssatz des § 14 Abs 1 Z 1.
    @key p18/abs4/satz3, p18/abs9 -/
def z5z6Entfaellt (l : Lage) : Bool :=
  (l.nurAusgeschlosseneUmsaetze && !l.steuerfreieGrundstuecksumsaetze) || l.durchschnittssatzParagraph14

/-- Abs 2: Welche Aufzeichnungen erforderlich sind. Z 7 (Aufrechnung) ist erforderlich, wenn überhaupt Entgelte, Bemessungsgrundlagen oder Steuerbeträge
    aufgezeichnet werden.
    @key p18/abs2/satz1, p18/abs2/z1/satz1, p18/abs2/z2/satz1, p18/abs2/z3, p18/abs2/z4, p18/abs2/z5, p18/abs2/z6, p18/abs2/z7 -/
def erforderlich (l : Lage) : List Aufzeichnung :=
  (if l.ausgefuehrteUmsaetze then [Aufzeichnung.z1] else []) ++
  (if l.anzahlungen then [Aufzeichnung.z2] else []) ++
  (if l.gleichgestellteUmsaetze then [Aufzeichnung.z3] else []) ++
  (if l.geschuldeteSteuer then [Aufzeichnung.z4] else []) ++
  (if l.eingangsleistungen && !z5z6Entfaellt l then [Aufzeichnung.z5] else []) ++
  (if l.einfuhren && !z5z6Entfaellt l then [Aufzeichnung.z6] else []) ++
  (if l.ausgefuehrteUmsaetze || l.anzahlungen || l.gleichgestellteUmsaetze || l.geschuldeteSteuer then [Aufzeichnung.z7] else [])

/-- Beispiel: Alle Sachverhalte liegen vor, kein Ausschluss. -/
def beispielLage : Lage where
  ausgefuehrteUmsaetze := true
  anzahlungen := true
  gleichgestellteUmsaetze := true
  geschuldeteSteuer := true
  eingangsleistungen := true
  einfuhren := true
  nurAusgeschlosseneUmsaetze := false
  steuerfreieGrundstuecksumsaetze := false
  durchschnittssatzParagraph14 := false

/-- **Satz (Abs 4 Satz 3):** Bewirkt der Unternehmer nur Umsätze ohne Vorsteuerabzug und keine steuerfreien Grundstücksumsätze, entfallen Z 5 und Z 6. -/
theorem z5z6_entfallen (l : Lage) (h1 : l.nurAusgeschlosseneUmsaetze = true) (h2 : l.steuerfreieGrundstuecksumsaetze = false) :
    z5z6Entfaellt l = true := by simp [z5z6Entfaellt, h1, h2]

/-- **Satz (Abs 4 Satz 3 Halbsatz 2):** Steuerfreie Grundstücksumsätze erhalten die Pflicht aufrecht (ohne Durchschnittssatz). -/
theorem grundstuecksumsaetze_halten_pflicht (l : Lage) (h1 : l.steuerfreieGrundstuecksumsaetze = true) (h2 : l.durchschnittssatzParagraph14 = false) :
    z5z6Entfaellt l = false := by simp [z5z6Entfaellt, h1, h2]

/-- **Satz (Abs 9):** Beim Durchschnittssatz nach § 14 Abs 1 Z 1 entfallen Z 5 und Z 6 auch bei Grundstücksumsätzen. -/
theorem durchschnittssatz_befreit (l : Lage) (h : l.durchschnittssatzParagraph14 = true) : z5z6Entfaellt l = true := by
  simp [z5z6Entfaellt, h]

/-- Nicht-Leerheit: vollständige Pflicht, Wegfall von Z 5 und 6, nur Z 5, keine Umsätze. -/
theorem aufzeichnung_beispiele :
    erforderlich beispielLage = [.z1, .z2, .z3, .z4, .z5, .z6, .z7] ∧
    erforderlich { beispielLage with nurAusgeschlosseneUmsaetze := true } = [.z1, .z2, .z3, .z4, .z7] ∧
    erforderlich { beispielLage with nurAusgeschlosseneUmsaetze := true, steuerfreieGrundstuecksumsaetze := true } = [.z1, .z2, .z3, .z4, .z5, .z6, .z7] ∧
    erforderlich { beispielLage with einfuhren := false, durchschnittssatzParagraph14 := true } = [.z1, .z2, .z3, .z4, .z7] ∧
    erforderlich { beispielLage with ausgefuehrteUmsaetze := false, anzahlungen := false, gleichgestellteUmsaetze := false, geschuldeteSteuer := false } =
      [.z5, .z6] ∧
    aufzeichnungspflichtig false true = true ∧ aufzeichnungspflichtig false false = false ∧ aufzeichnungspflichtig true false = true := by decide

/-- **Satz (Z 7):** Die Aufrechnung ist erforderlich, sobald ein einziger der Posten Z 1 bis 4 vorliegt, aber nicht allein wegen Z 5 und 6. -/
theorem aufrechnung_je_einzelposten :
    let leer : Lage := { beispielLage with ausgefuehrteUmsaetze := false, anzahlungen := false, gleichgestellteUmsaetze := false, geschuldeteSteuer := false }
    Aufzeichnung.z7 ∈ erforderlich { leer with ausgefuehrteUmsaetze := true } ∧
    Aufzeichnung.z7 ∈ erforderlich { leer with anzahlungen := true } ∧
    Aufzeichnung.z7 ∈ erforderlich { leer with gleichgestellteUmsaetze := true } ∧
    Aufzeichnung.z7 ∈ erforderlich { leer with geschuldeteSteuer := true } ∧
    Aufzeichnung.z7 ∉ erforderlich leer := by decide

/-! ## Aufzeichnung in einer Summe (Abs 3 und 4) -/

/-- Abs 3 Satz 1 bis 3 und Abs 4 Satz 1 und 2: Wer Entgelt und Steuerbetrag in einer Summe aufzeichnet, trennt die Summen nach Steuersätzen (Abs 4: den
    Sätzen der Eingangsrechnungen); die Summe je Satz in Cent.
    @key p18/abs3/satz1, p18/abs3/satz2, p18/abs3/satz3, p18/abs4/satz1, p18/abs4/satz2 -/
def summeJeSatz (eintraege : List (Satz × Nat)) (s : Satz) : Nat :=
  ((eintraege.filter (fun p => p.1 == s)).map (·.2)).foldl (· + ·) 0

/-- **Satz:** Die Summen der Sätze vermischen sich nicht. -/
theorem summe_je_satz_trennt :
    summeJeSatz [(.normal, 12000), (.zehn, 11000), (.normal, 6000)] .normal = 18000 ∧
    summeJeSatz [(.normal, 12000), (.zehn, 11000), (.normal, 6000)] .zehn = 11000 ∧
    summeJeSatz [(.normal, 12000)] .dreizehn = 0 := by decide

/-- Abs 7 Satz 2: Das Finanzamt darf nur ein Verfahren zulassen, dessen steuerliches Ergebnis nicht wesentlich von dem einer Aufzeichnung der Entgelte,
    getrennt nach Steuersätzen, abweicht. Ob die Abweichung wesentlich ist, ist eine Wertung.
    @key p18/abs7/satz1, p18/abs7/satz2 -/
def vereinfachtesVerfahrenZulaessig (abweichungWesentlich : Wertung) : Wertung := nicht abweichungWesentlich

/-- Nicht-Leerheit: wesentliche Abweichung schließt aus, keine lässt zu, offene bleibt offen. -/
theorem verfahren_beispiele :
    vereinfachtesVerfahrenZulaessig ja = nein ∧ vereinfachtesVerfahrenZulaessig nein = ja ∧ vereinfachtesVerfahrenZulaessig .offen = offen := by decide

/-! ## Buchmäßiger Nachweis (Abs 8) -/

/-- Abs 8: Hängt die Besteuerung von einem buchmäßigen Nachweis ab, sind die Bücher oder Aufzeichnungen zu führen, mit den Unterlagen aufzubewahren,
    und die nachzuweisenden Voraussetzungen müssen daraus leicht nachprüfbar zu ersehen sein.
    @key p18/abs8 -/
def buchmaessigerNachweis (gefuehrt aufbewahrt leichtNachpruefbar : Bool) : Bool := gefuehrt && aufbewahrt && leichtNachpruefbar

/-- Nicht-Leerheit: Alle drei Merkmale sind nötig. -/
theorem nachweis_beispiele :
    buchmaessigerNachweis true true true = true ∧ buchmaessigerNachweis false true true = false ∧
    buchmaessigerNachweis true false true = false ∧ buchmaessigerNachweis true true false = false := by decide

/-! ## Aufbewahrung (Abs 10, 11 und 12) -/

/-- Unterlagen, für die Abs 10 Fristen nennt. -/
inductive Unterlagenart where
  /-- Satz 1: Aufzeichnungen und Unterlagen, die Grundstücke im Sinne des § 6 Abs 1 Z 9 lit a betreffen -/
  | grundstuecke
  /-- Satz 2: Aufzeichnungen und Unterlagen, die nur Eigentumsübertragungen (ausgenommen von Geschäftsräumen) aufgrund eines Anspruches nach § 15c WGG betreffen -/
  | wggEigentumsuebertragung
  /-- alle anderen -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 10: Dauer der Aufbewahrung in Jahren: 22 Jahre für Grundstücke, hingegen 12 Jahre für Eigentumsübertragungen nach § 15c WGG; für andere
    Unterlagen nennt § 18 Abs 10 keine Dauer (`none`).
    @key p18/abs10/satz1, p18/abs10/satz2 -/
def aufbewahrungsjahre : Unterlagenart → Option Nat
  | .grundstuecke => some 22
  | .wggEigentumsuebertragung => some 12
  | .andere => none

/-- **Satz:** Die Frist für WGG-Eigentumsübertragungen ist kürzer als die allgemeine Grundstücksfrist („hingegen“). -/
theorem aufbewahrung_grundstuecke_und_wgg : aufbewahrungsjahre .wggEigentumsuebertragung = some 12 ∧ aufbewahrungsjahre .grundstuecke = some 22 := by decide

/-- Nicht-Leerheit: Sonstige Unterlagen ohne Aussage. -/
theorem aufbewahrung_beispiele :
    aufbewahrungsjahre .andere = none ∧ aufbewahrungsjahre .grundstuecke = some 22 ∧ aufbewahrungsjahre .wggEigentumsuebertragung = some 12 := by decide

/-- Abs 11 Satz 1: Unterstützt ein Unternehmer, der nicht selbst Steuerschuldner ist, die Lieferung von Gegenständen, deren Beförderung oder Versendung im Inland endet, an einen Abnehmer
    nach Art. 3 Abs. 4 oder sonstige Leistungen im Inland an einen Nichtunternehmer durch die Nutzung einer elektronischen Schnittstelle, muss er Aufzeichnungen über diese Umsätze führen.
    @key p18/abs11/satz1 -/
def plattformAufzeichnungspflicht (unterstuetztUeberSchnittstelle selbstSteuerschuldner lieferungBefoerderungEndetImInland sonstigeLeistungImInlandAnNichtunternehmer : Bool) : Bool :=
  unterstuetztUeberSchnittstelle && !selbstSteuerschuldner && (lieferungBefoerderungEndetImInland || sonstigeLeistungImInlandAnNichtunternehmer)

/-- Nicht-Leerheit: Jede Voraussetzung ist nötig, eine der beiden Umsatzarten genügt. -/
theorem plattform_pflicht_beispiele :
    plattformAufzeichnungspflicht true false true false = true ∧ plattformAufzeichnungspflicht true false false true = true ∧
    plattformAufzeichnungspflicht true false false false = false ∧ plattformAufzeichnungspflicht true true true true = false ∧
    plattformAufzeichnungspflicht false false true true = false := by decide

/-- Wertgrenze in Cent, ab der die Aufzeichnungen der Plattformunternehmer ohne Aufforderung zu übermitteln sind: 1 000 000 Euro je Kalenderjahr (Abs 12 Satz 2: „übersteigt“). -/
def vorlageGrenzeCent : Nat := 100000000

/-- Abs 12 Satz 2: Übersteigt der Gesamtwert der Umsätze, für die eine Aufzeichnungspflicht besteht, 1 000 000 Euro pro Kalenderjahr, sind die Aufzeichnungen auch
    ohne Aufforderung bis zum 31. Jänner des Folgejahres elektronisch zu übermitteln (Satz 1: sonst auf Verlangen).
    @key p18/abs12/satz1, p18/abs12/satz2 -/
def vorlageOhneAufforderung (gesamtwertCent : Nat) : Bool := decide (vorlageGrenzeCent < gesamtwertCent)

/-- Abs 12 Satz 2: Der Tag, bis zu dem zu übermitteln ist (31. Jänner des Folgejahres). -/
def uebermittlungBis (jahr : Nat) : Datum := ⟨jahr + 1, 1, 31⟩

/-- Abs 12 Satz 3: Die Aufzeichnungen sind vom Ende des Jahres an, in dem der Umsatz bewirkt wurde, zehn Jahre lang aufzubewahren: bis zum Ende des zehnten Folgejahres.
    @key p18/abs12/satz3 -/
def aufbewahrungBisPlattform (jahrDesUmsatzes : Nat) : Datum := ⟨jahrDesUmsatzes + 10, 12, 31⟩

/-- **Satz (Grenze):** Genau 1 000 000 Euro lösen die Übermittlung ohne Aufforderung nicht aus, ein Cent mehr schon. -/
theorem vorlage_ohne_aufforderung_grenze :
    vorlageOhneAufforderung 100000000 = false ∧ vorlageOhneAufforderung 100000001 = true := by decide

/-- Nicht-Leerheit: Tag der Übermittlung und Ende der Aufbewahrung. -/
theorem plattform_beispiele :
    uebermittlungBis 2026 = ⟨2027, 1, 31⟩ ∧ aufbewahrungBisPlattform 2026 = ⟨2036, 12, 31⟩ ∧
    Datum.gueltig (uebermittlungBis 2026) = true ∧ Datum.gueltig (aufbewahrungBisPlattform 2026) = true := by decide

end AustrianLawLean.UStG.Aufzeichnung
