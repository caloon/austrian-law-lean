import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Land- und forstwirtschaftliche Betriebe (§ 22 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 22 (`NOR40247505`).

Zitate:
* **§ 22 UStG 1994:**
  * § 22 Abs 1 Satz 1: „Bei nichtbuchführungspflichtigen Unternehmern, deren im Rahmen eines land- und forstwirtschaftlichen Betriebes ausgeführte Umsätze 600 000 Euro nicht übersteigen, wird die Steuer für diese Umsätze mit 10% der Bemessungsgrundlage festgesetzt.“
  * § 22 Abs 1 Satz 2: „Soweit diese Umsätze an einen Unternehmer für dessen Unternehmen erbracht werden oder der ermäßigte Steuersatz nach § 10 Abs. 3 anzuwenden ist, wird die Steuer für diese Umsätze mit 13% der Bemessungsgrundlage festgesetzt.“
  * § 22 Abs 1 Satz 3: „Die diesen Umsätzen zuzurechnenden Vorsteuerbeträge werden jeweils in gleicher Höhe festgesetzt.“
  * § 22 Abs 1 Satz 4: „Die Bestimmungen des § 6 Abs. 1 Z 8 bis 26, des § 11 und des § 12 Abs. 10 bis 12 sind anzuwenden.“
  * § 22 Abs 1 Satz 5: „Weiters sind Berichtigungen nach § 16 vorzunehmen, die Zeiträume betreffen, in denen die allgemeinen Vorschriften dieses Bundesgesetzes Anwendung gefunden haben.“
  * § 22 Abs 1a: „Für die Ermittlung der Umsatzgrenze von 600 000 Euro nach Abs. 1 und den Zeitpunkt des Eintritts der aus Über- oder Unterschreiten der Umsatzgrenze resultierenden umsatzsteuerlichen Folgen ist § 125 BAO sinngemäß anzuwenden.“
  * § 22 Abs 2 Satz 1: „Unternehmer im Sinne des Abs. 1 haben für die Lieferungen von Getränken und alkoholischen Flüssigkeiten, die weder in § 10 Abs. 3 Z 11, § 28 Abs. 51 Z 1 , § 28 Abs. 52 Z 1 lit. a noch in den Anlagen angeführt sind, eine zusätzliche Steuer von 10% der Bemessungsgrundlage, soweit diese Umsätze an einen Unternehmer für dessen Unternehmen erbracht werden, eine zusätzliche Steuer von 7% der Bemessungsgrundlage zu entrichten.“
  * § 22 Abs 2 Satz 2: „Für diese zusätzliche Steuer sowie für Steuerbeträge, die nach § 11 Abs. 12 und 14 oder § 12 Abs. 10 bis 12 geschuldet werden oder die sich nach § 16 ergeben, gelten die allgemeinen Vorschriften dieses Bundesgesetzes mit der Einschränkung sinngemäß, dass ein weiterer Vorsteuerabzug entfällt.“
  * § 22 Abs 3 Satz 1: „Als land- und forstwirtschaftlicher Betrieb ist ein Betrieb anzusehen, dessen Hauptzweck auf die Land- und Forstwirtschaft gerichtet ist.“
  * § 22 Abs 3 Satz 2: „Als Landwirtschaft gelten insbesondere der Acker-, Garten-, Gemüse-, Obst- und Weinbau, die Wiesen- und Weidewirtschaft einschließlich der Wanderschäferei, die Fischzucht einschließlich der Teichwirtschaft und die Binnenfischerei, die Imkerei sowie Tierzucht- und Tierhaltungsbetriebe im Sinne des § 30 des Bewertungsgesetzes 1955. Die Übertragung eines land- und forstwirtschaftlichen Betriebes oder Teilbetriebes gilt nicht als steuerbarer Umsatz.“
  * § 22 Abs 4: „Zum land- und forstwirtschaftlichen Betrieb gehören auch die Nebenbetriebe, die dem land- und forstwirtschaftlichen Hauptbetrieb zu dienen bestimmt sind.“
  * § 22 Abs 5: „Führt der Unternehmer neben den im Abs. 1 angeführten Umsätzen auch andere Umsätze aus, so ist der land- und forstwirtschaftliche Betrieb als gesondert geführter Betrieb im Sinne des § 12 Abs. 7 zu behandeln.“
  * § 22 Abs 6 Satz 1: „Der Unternehmer kann bis zum Ablauf des Veranlagungszeitraumes gegenüber dem Finanzamt schriftlich erklären, dass seine Umsätze vom Beginn dieses Kalenderjahres oder des vorangegangenen Kalenderjahres an nicht nach den Abs. 1 bis 5, sondern nach den allgemeinen Vorschriften dieses Bundesgesetzes besteuert werden sollen.“
  * § 22 Abs 6 Satz 2: „Wird die Erklärung für Umsätze von Beginn des vorangegangenen Kalenderjahres an ausgeübt, hat der Unternehmer in diesem Zeitpunkt eine Steuererklärung für das vorangegangene Kalenderjahr einzureichen.“
  * § 22 Abs 6 Satz 3: „Diese Erklärung bindet den Unternehmer für mindestens fünf Kalenderjahre.“
  * § 22 Abs 6 Satz 4: „Sie kann nur mit Wirkung vom Beginn eines Kalenderjahres an widerrufen werden.“
  * § 22 Abs 6 Satz 5: „Der Widerruf ist spätestens bis zum Ablauf des ersten Kalendermonates nach Beginn dieses Kalenderjahres zu erklären.“
  * § 22 Abs 7 Satz 1: „Die Bestimmungen der Abs. 1 bis 6 sind auch auf land- und forstwirtschaftliche Betriebe einer Körperschaft des öffentlichen Rechts anzuwenden, wenn die Umsätze der land- und forstwirtschaftlichen Betriebe gemäß § 1 Abs. 1 Z 1 in einem der dem Veranlagungsjahr vorangegangenen drei Kalenderjahre 600 000 Euro nicht überstiegen haben.“
  * § 22 Abs 7 Satz 2: „Wird diese Umsatzgrenze nicht überschritten, so gelten die Abs. 1 bis 6 nur für jene land- und forstwirtschaftlichen Betriebe, hinsichtlich welcher der nach den Grundsätzen des ersten Abschnittes des zweiten Teiles des Bewertungsgesetzes 1955 unter Berücksichtigung von Zupachtungen und Verpachtungen zum 1. Jänner eines Jahres ermittelte Wert der bei Unterhalten eines zum land- und forstwirtschaftlichen Vermögen gehörenden Betriebes selbstbewirtschafteten Fläche 150 000 Euro nicht übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die allgemeinen Steuersätze stehen in `UStG.Steuersatz`, die Kleinunternehmerregel (§ 6 Abs 1 Z 27) in `UStG.Kleinunternehmer`; § 22 ist eine Pauschalregelung und kennt keine Vorsteuer neben dem Pauschalsatz.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §22“, 2 Treffer.
* OGH **RS0126491** (4Ob193/10a, 2010-12-15; ein Landwirt nach § 22 darf Umsatzsteuer gesondert in Rechnung stellen und sie bei der Schadensberechnung berücksichtigen): gelesen, aber **nicht modelliert**; der Rechtssatz betrifft die Schadenersatzberechnung, nicht die Steuerfestsetzung des § 22.
* OGH **RS0038172** (7Ob39/24x u. a.; das Gericht behandelt die USt im Schadenersatz nicht gesondert): gelesen, aber **nicht modelliert**; er betrifft das Zivilverfahren, nicht § 22.
VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* § 22 Abs 2 Satz 1 nennt „10%“ und „7%“, ohne klar zu sagen, welcher Satz für welchen Fall gilt; die Satzstellung („10% …, soweit diese Umsätze an einen Unternehmer für dessen Unternehmen erbracht werden, … 7%“) lässt zwei Zuordnungen zu. Das Modell wählt 10 % allgemein und 7 % für Umsätze an Unternehmer für deren Unternehmen. Gestützt wird das durch den Aufbau von Abs 1 (10 % allgemein, 13 % an Unternehmer), denn beide Fälle ergeben jeweils zusammen 20 % (`zusaetzliche_steuer_summen`); der Wortlaut selbst sagt das nicht ausdrücklich.
* § 22 Abs 7 Satz 2 knüpft die Flächenwertgrenze an den Fall, dass die Umsatzgrenze „nicht überschritten“ wird. Das steht zu Satz 1 im Widerspruch oder bedeutet eine zusätzliche Voraussetzung. Das Modell bildet beide Lesarten ab (`koerperschaftAnwendbarWortlaut` und `koerperschaftAnwendbarUeberschritten`); sie unterscheiden sich (`lesarten_unterscheiden_sich`).
* § 22 Abs 6 Satz 3: „mindestens fünf Kalenderjahre“: Der Text sagt nicht, ob das Jahr der Erklärung mitzählt; das Modell zählt vom Beginn des ersten Wirkungsjahres.

## Befunde

* **Pauschale: 10 % der Bemessungsgrundlage, an Unternehmer für deren Unternehmen und bei ermäßigtem Satz 13 % (`pauschalPromille`);** die Vorsteuer wird in gleicher Höhe festgesetzt, die Zahllast der Pauschale ist also null (`pauschale_zahllast_null`).
* **Die Pauschale gilt nur bis 600 000 Euro Umsatz (`pauschaleAnwendbar`, `grenze_sechshunderttausend`).**
* **Die Option ist fünf Kalenderjahre bindend; der Widerruf wirkt nur ab Kalenderjahresbeginn und ist bis Ende des ersten Monats des Jahres zu erklären (`widerrufMoeglich`, `widerrufRechtzeitig`).**

**Annahmen:** Tatsachen sind Pflichtfelder; Beträge in Cent.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 76 Mutanten, 74 gültig, 72 getötet, 2 überlebt, 2 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.
* Überlebende: `optionWirksam` mit Monat 13 oder Tag 32 statt 12/31: gleichwertig, denn für gültige Kalendertage ist `erklaerung ≤ ⟨j, 13, 31⟩` dasselbe wie `erklaerung ≤ ⟨j, 12, 31⟩`; die Erklärung ist als gültiges Datum vorausgesetzt.

## Nicht modelliert

* @nicht-modelliert p22/abs1/satz4: Anwendung des § 6 Abs 1 Z 8 bis 26, § 11 und § 12 Abs 10 bis 12: Verweise auf Vorschriften außerhalb des Moduls.
* @nicht-modelliert p22/abs1/satz5: Berichtigungen nach § 16 für Zeiträume der allgemeinen Besteuerung: Verweis auf § 16 (`UStG.Bemessungsaenderung`).
* @nicht-modelliert p22/abs1a: Ermittlung der Umsatzgrenze und Eintritt der Folgen sinngemäß nach § 125 BAO: Verweis auf Verfahrensrecht.
* @nicht-modelliert p22/abs3: Hauptzweck der Land- und Forstwirtschaft, Aufzählung der Landwirtschaft und Übertragung des Betriebs als nicht steuerbarer Umsatz: unbestimmter Rechtsbegriff mit Beispielaufzählung ohne Rechenschritt.
* @nicht-modelliert p22/abs4: Zugehörigkeit der Nebenbetriebe zum land- und forstwirtschaftlichen Betrieb: Zuordnungsfrage ohne Rechenschritt.
* @nicht-modelliert p22/abs5: Der land- und forstwirtschaftliche Betrieb ist bei anderen Umsätzen als gesondert geführter Betrieb nach § 12 Abs 7 zu behandeln: Verweis auf § 12 Abs 7.
* @nicht-modelliert p22/abs6/satz2: Steuererklärung für das Vorjahr bei Option für das vorangegangene Jahr: Formpflicht.
* @nicht-modelliert p22/abs7/satz3: Nur Anmerkung zum aufgehobenen Abs 8.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 UStG 1994 | `grenze_sechshunderttausend`, `pauschale_zahllast_null`, `weitererVorsteuerabzug_null`, `zusaetzliche_steuer_summen`, `widerruf_grenze`

namespace AustrianLawLean.UStG.LandForst

open AustrianLawLean.Grundlagen

/-! ## Pauschalierung und Grenze (Abs 1 und 2) -/

/-- Umsatzgrenze in Cent: 600 000 Euro (Abs 1 Satz 1: „nicht übersteigen“). -/
def grenzeCent : Nat := 60000000

/-- Abs 1 Satz 1: Bei nichtbuchführungspflichtigen Unternehmern, deren im Rahmen eines land- und forstwirtschaftlichen Betriebes ausgeführte Umsätze 600 000 Euro nicht
    übersteigen, wird die Steuer für diese Umsätze pauschal festgesetzt. Ist der Unternehmer nach Abs 6 zu den allgemeinen Vorschriften optiert, gilt die Pauschale nicht.
    @key p22/abs1/satz1, p22/abs6/satz1 -/
def pauschaleAnwendbar (nichtBuchfuehrungspflichtig : Bool) (umsatzCent : Nat) (optiertAllgemein : Bool) : Bool :=
  nichtBuchfuehrungspflichtig && decide (umsatzCent ≤ grenzeCent) && !optiertAllgemein

/-- **Satz (Grenze):** Genau 600 000 Euro bleiben in der Pauschale, ein Cent mehr nicht; Buchführungspflicht und Option schließen sie aus. -/
theorem grenze_sechshunderttausend :
    pauschaleAnwendbar true 60000000 false = true ∧ pauschaleAnwendbar true 60000001 false = false ∧
    pauschaleAnwendbar false 100 false = false ∧ pauschaleAnwendbar true 100 true = false := by decide

/-- Abs 1 Satz 1 und 2: Die Pauschale in Promille der Bemessungsgrundlage: 100 (10 %), 130 (13 %), soweit die Umsätze an einen Unternehmer für dessen Unternehmen erbracht
    werden oder der ermäßigte Steuersatz nach § 10 Abs 3 anzuwenden ist.
    @key p22/abs1/satz2 -/
def pauschalPromille (anUnternehmerFuerUnternehmen ermaessigtNachAbs3 : Bool) : Nat :=
  if anUnternehmerFuerUnternehmen || ermaessigtNachAbs3 then 130 else 100

/-- Abs 1 Satz 1 und 2: Die festgesetzte Steuer (Cent). -/
def pauschaleSteuer (bemessungCent : Nat) (anUnternehmerFuerUnternehmen ermaessigtNachAbs3 : Bool) : Nat :=
  bemessungCent * pauschalPromille anUnternehmerFuerUnternehmen ermaessigtNachAbs3 / 1000

/-- Abs 1 Satz 3: Die den Umsätzen zuzurechnenden Vorsteuerbeträge werden in gleicher Höhe festgesetzt wie die Steuer.
    @key p22/abs1/satz3 -/
def pauschaleVorsteuer (bemessungCent : Nat) (anUnternehmerFuerUnternehmen ermaessigtNachAbs3 : Bool) : Nat :=
  pauschaleSteuer bemessungCent anUnternehmerFuerUnternehmen ermaessigtNachAbs3

/-- **Satz:** Die Zahllast der Pauschale (Steuer minus Vorsteuer) ist null. -/
theorem pauschale_zahllast_null (b : Nat) (u e : Bool) : pauschaleSteuer b u e - pauschaleVorsteuer b u e = 0 := by
  simp [pauschaleVorsteuer]

/-- Abs 2 Satz 1: Zusätzliche Steuer für Unternehmer im Sinn des Abs 1 auf Lieferungen von Getränken und alkoholischen Flüssigkeiten, die weder in § 10 Abs 3 Z 11, § 28 Abs 51 Z 1, § 28 Abs 52 Z 1 lit a noch in den
    Anlagen angeführt sind (`ausnahmeBefreitOderAufgefuehrt`: sie sind dort angeführt), in Promille (0: keine zusätzliche Steuer): 100 (10 %), soweit die Umsätze an einen
    Unternehmer für dessen Unternehmen erbracht werden dagegen 70 (7 %) (Lesart des Modells, siehe Spannungen).
    @key p22/abs2/satz1 -/
def zusaetzlichPromille (unternehmerNachAbs1 lieferungGetraenkOderAlkoholischeFluessigkeit ausnahmeBefreitOderAufgefuehrt anUnternehmerFuerUnternehmen : Bool) : Nat :=
  if unternehmerNachAbs1 && lieferungGetraenkOderAlkoholischeFluessigkeit && !ausnahmeBefreitOderAufgefuehrt then
    (if anUnternehmerFuerUnternehmen then 70 else 100)
  else 0

/-- Abs 2 Satz 2: Für die zusätzliche Steuer gelten die allgemeinen Vorschriften mit der Einschränkung, dass ein weiterer Vorsteuerabzug entfällt. Der abziehbare Vorsteuerbetrag
    beträgt für Vorsteuern, die der zusätzlichen Steuer zuzurechnen sind, null.
    @key p22/abs2/satz2 -/
def weitererVorsteuerabzug (vorsteuerCent : Nat) (zurechenbarZusaetzlicherSteuer : Bool) : Nat :=
  if zurechenbarZusaetzlicherSteuer then 0 else vorsteuerCent

/-- **Satz:** Vorsteuer, die der zusätzlichen Steuer zuzurechnen ist, ist nie abziehbar; sonstige bleibt, wie sie ist. -/
theorem weitererVorsteuerabzug_null (x : Nat) : weitererVorsteuerabzug x true = 0 ∧ weitererVorsteuerabzug x false = x := by simp [weitererVorsteuerabzug]

/-- **Satz:** Pauschale und zusätzliche Steuer ergeben in beiden Fällen 20 %. -/
theorem zusaetzliche_steuer_summen :
    pauschalPromille false false + zusaetzlichPromille true true false false = 200 ∧ pauschalPromille true false + zusaetzlichPromille true true false true = 200 ∧
    zusaetzlichPromille false true false false = 0 ∧ zusaetzlichPromille true false false false = 0 ∧ zusaetzlichPromille true true true false = 0 := by decide

/-- Nicht-Leerheit: Beispiele für Steuer und Vorsteuer bei 1000 Euro. -/
theorem pauschale_beispiele :
    pauschaleSteuer 100000 false false = 10000 ∧ pauschaleSteuer 100000 true false = 13000 ∧ pauschaleSteuer 100000 false true = 13000 ∧
    pauschaleVorsteuer 100000 false false = 10000 ∧ weitererVorsteuerabzug 5000 true = 0 ∧ weitererVorsteuerabzug 5000 false = 5000 := by decide

/-! ## Option und Widerruf (Abs 6) -/

/-- Abs 6 Satz 1: Der Unternehmer kann bis zum Ablauf des Veranlagungszeitraumes (Kalenderjahr `veranlagungsjahr`) erklären, dass seine Umsätze vom Beginn dieses oder des vorangegangenen
    Kalenderjahres an nach den allgemeinen Vorschriften besteuert werden. Wirksam ist die Erklärung, wenn sie in der Frist abgegeben wurde und das Wirkungsjahr dieses oder das Vorjahr ist.
    @key p22/abs6/satz1 -/
def optionWirksam (erklaerung : Datum) (veranlagungsjahr wirkungsjahr : Nat) : Bool :=
  Datum.le erklaerung ⟨veranlagungsjahr, 12, 31⟩ && decide (wirkungsjahr = veranlagungsjahr ∨ wirkungsjahr + 1 = veranlagungsjahr)

/-- Nicht-Leerheit: Grenzen der Frist und der Rückwirkung. -/
theorem option_beispiele :
    optionWirksam ⟨2026, 12, 31⟩ 2026 2026 = true ∧ optionWirksam ⟨2027, 1, 1⟩ 2026 2026 = false ∧
    optionWirksam ⟨2026, 5, 1⟩ 2026 2025 = true ∧ optionWirksam ⟨2026, 5, 1⟩ 2026 2024 = false ∧ optionWirksam ⟨2026, 5, 1⟩ 2026 2027 = false := by decide

/-- Abs 6 Satz 3: Die Erklärung bindet für mindestens fünf Kalenderjahre; der Widerruf mit Wirkung für das Jahr `j` ist erst ab dem fünften Jahr nach Beginn der Wirkung möglich.
    @key p22/abs6/satz3, p22/abs6/satz4 -/
def widerrufMoeglich (wirkungsbeginn j : Nat) : Bool := decide (wirkungsbeginn + 5 ≤ j)

/-- Abs 6 Satz 5: Der Widerruf ist spätestens bis zum Ablauf des ersten Kalendermonats nach Beginn des Kalenderjahres zu erklären, ab dem er wirkt (bis Ende Jänner).
    @key p22/abs6/satz5 -/
def widerrufRechtzeitig (erklaerungMonat : Nat) (imWirkungsjahr : Bool) : Bool :=
  imWirkungsjahr && decide (erklaerungMonat = 1)

/-- **Satz (Grenze):** Bindung genau fünf Kalenderjahre: Wirkung ab 2026 erlaubt den Widerruf frühestens für 2031. -/
theorem widerruf_grenze :
    widerrufMoeglich 2026 2030 = false ∧ widerrufMoeglich 2026 2031 = true ∧
    widerrufRechtzeitig 1 true = true ∧ widerrufRechtzeitig 2 true = false ∧ widerrufRechtzeitig 1 false = false := by decide

/-! ## Körperschaften des öffentlichen Rechts (Abs 7) -/

/-- Wertgrenze in Cent: 150 000 Euro (Abs 7 Satz 2: „nicht übersteigt“). -/
def flaechenwertGrenzeCent : Nat := 15000000

/-- Abs 7 Satz 1: Die Pauschale gilt auch für land- und forstwirtschaftliche Betriebe einer Körperschaft des öffentlichen Rechts, wenn die Umsätze in einem der drei dem
    Veranlagungsjahr vorangegangenen Kalenderjahre 600 000 Euro nicht überstiegen haben. Die drei Umsätze sind Eingabe.
    @key p22/abs7/satz1 -/
def umsatzGrenzeEingehalten (vorjahr1 vorjahr2 vorjahr3 : Nat) : Bool :=
  decide (vorjahr1 ≤ grenzeCent) || decide (vorjahr2 ≤ grenzeCent) || decide (vorjahr3 ≤ grenzeCent)

/-- Abs 7 Satz 2 nach dem Wortlaut („Wird diese Umsatzgrenze nicht überschritten, so gelten die Abs. 1 bis 6 nur für jene land- und forstwirtschaftlichen Betriebe“): zusätzlich muss der Flächenwert
    150 000 Euro nicht übersteigen.
    @key p22/abs7/satz2 -/
def koerperschaftAnwendbarWortlaut (umsatzGrenzeEingehalten : Bool) (flaechenwertCent : Nat) : Bool :=
  umsatzGrenzeEingehalten && decide (flaechenwertCent ≤ flaechenwertGrenzeCent)

/-- Abs 7 Satz 2 nach der anderen Lesart („überschritten“): Wird die Umsatzgrenze überschritten, gelten Abs 1 bis 6 nur für Betriebe mit Flächenwert bis 150 000 Euro. -/
def koerperschaftAnwendbarUeberschritten (umsatzGrenzeEingehalten : Bool) (flaechenwertCent : Nat) : Bool :=
  umsatzGrenzeEingehalten || decide (flaechenwertCent ≤ flaechenwertGrenzeCent)

/-- **Satz:** Die beiden Lesarten des Abs 7 Satz 2 führen zu verschiedenen Ergebnissen: Umsatzgrenze eingehalten, aber Flächenwert zu hoch. -/
theorem lesarten_unterscheiden_sich :
    koerperschaftAnwendbarWortlaut true 20000000 = false ∧ koerperschaftAnwendbarUeberschritten true 20000000 = true := by decide

/-- Nicht-Leerheit: Umsatzgrenze in einem der drei Jahre. -/
theorem koerperschaft_beispiele :
    umsatzGrenzeEingehalten 70000000 70000000 60000000 = true ∧ umsatzGrenzeEingehalten 70000000 70000000 60000001 = false ∧
    koerperschaftAnwendbarWortlaut true 15000000 = true ∧ koerperschaftAnwendbarUeberschritten false 15000000 = true ∧
    koerperschaftAnwendbarUeberschritten false 15000001 = false ∧
    umsatzGrenzeEingehalten 60000000 70000000 70000000 = true ∧ umsatzGrenzeEingehalten 70000000 60000000 70000000 = true ∧
    umsatzGrenzeEingehalten 60000001 70000000 70000000 = false ∧ umsatzGrenzeEingehalten 70000000 60000001 70000000 = false ∧
    umsatzGrenzeEingehalten 70000000 70000000 70000000 = false ∧ umsatzGrenzeEingehalten 15000000 15000000 15000000 = true := by decide

end AustrianLawLean.UStG.LandForst
