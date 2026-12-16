import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Absetzung für Abnutzung und geringwertige Wirtschaftsgüter (§§ 7, 7a, 13 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 7 (`NOR40225593`), § 7a (`NOR40246517`), § 13 (`NOR40241821`).

Das Modul rechnet die lineare und die degressive Absetzung für Abnutzung (§ 7), die vorzeitige Absetzung (§ 7a) und geringwertige Wirtschaftsgüter (§ 13). Ob eine Sonderform nach § 8 vorgesehen ist oder ein Bereich zutrifft, ist Eingabe.

Zitate:
* **§ 7 EStG 1988:**
  * § 7 Abs 1 Satz 1: „Bei Wirtschaftsgütern, deren Verwendung oder Nutzung durch den Steuerpflichtigen zur Erzielung von Einkünften sich erfahrungsgemäß auf einen Zeitraum von mehr als einem Jahr erstreckt (abnutzbares Anlagevermögen), sind die Anschaffungs- oder Herstellungskosten gleichmäßig verteilt auf die betriebsgewöhnliche Nutzungsdauer abzusetzen (lineare Absetzung für Abnutzung).“
  * § 7 Abs 1 Satz 2: „Die betriebsgewöhnliche Nutzungsdauer bemißt sich nach der Gesamtdauer der Verwendung oder Nutzung.“
  * § 7 Abs 1a Satz 1: „Die Absetzung für Abnutzung kann auch in fallenden Jahresbeträgen nach einem unveränderlichen Prozentsatz von höchstens 30% erfolgen (degressive Absetzung für Abnutzung).“
  * § 7 Abs 1a Satz 2: „Dieser Prozentsatz ist auf den jeweiligen Buchwert (Restbuchwert) anzuwenden und ergibt den jeweiligen Jahresbetrag.“
  * § 7 Abs 1a Satz 3: „Dabei gilt Folgendes:“
  * § 7 Abs 1a Z 1 Satz 1: „Von der degressiven Absetzung für Abnutzung sind ausgenommen:“
  * § 7 Abs 1a Z 1 lit a: „Wirtschaftsgüter, für die in § 8 ausdrücklich eine Sonderform der Absetzung für Abnutzung vorgesehen ist, ausgenommen Kraftfahrzeuge mit einem […] -Emissionswert von 0 Gramm pro Kilometer,“
  * § 7 Abs 1a Z 1 lit b: „unkörperliche Wirtschaftsgüter, die nicht den Bereichen Digitalisierung, Ökologisierung und Gesundheit/Life-Science zuzuordnen sind; ausgenommen bleiben jedoch jene unkörperliche Wirtschaftsgüter, die zur entgeltlichen Überlassung bestimmt sind oder von einem konzernzu-gehörigen Unternehmen bzw. von einem einen beherrschenden Einfluss ausübenden Gesell-schafter erworben werden,“
  * § 7 Abs 1a Z 1 lit c: „gebrauchte Wirtschaftsgüter,“
  * § 7 Abs 1a Z 1 lit d Satz 1: „Anlagen, die der Förderung, dem Transport oder der Speicherung fossiler Energieträger dienen sowie Anlagen, die fossile Energieträger direkt nutzen.“
  * § 7 Abs 1a Z 1 lit d Satz 2: „Diese sind:“
  * § 7 Abs 1a Z 1 lit d Strich 1: „Energieerzeugungsanlagen, sofern diese mit fossiler Energie betrieben werden,“
  * § 7 Abs 1a Z 1 lit d Strich 2: „Tank- und Zapfanlagen für Treib- und Schmierstoffe sowie Brennstofftanks, wenn diese der energetischen Nutzung fossiler Kraft- und Brennstoffe dienen,“
  * § 7 Abs 1a Z 1 lit d Strich 3: „Luftfahrzeuge.“
  * § 7 Abs 1a Z 2 Satz 1: „Der Übergang von der degressiven Absetzung für Abnutzung zur linearen Absetzung für Abnutzung ist mit Beginn eines Wirtschaftsjahres zulässig.“
  * § 7 Abs 1a Z 2 Satz 2: „In diesem Fall bemisst sich die lineare Absetzung für Abnutzung vom Zeitpunkt des Übergangs an nach dem dann noch vorhandenen Restbuchwert und der Restnutzungsdauer des einzelnen Wirtschaftsguts.“
  * § 7 Abs 1a Z 2 Satz 3: „Der Übergang von der linearen Absetzung für Abnutzung zur degressiven Absetzung für Abnutzung ist nicht zulässig.“
  * § 7 Abs 2: „Wird das Wirtschaftsgut im Wirtschaftsjahr mehr als sechs Monate genutzt, dann ist der gesamte auf ein Jahr entfallende Betrag abzusetzen, sonst die Hälfte dieses Betrages.“
  * § 7 Abs 3 Satz 1: „Steuerpflichtige, die den Gewinn gemäß § 4 Abs. 3 ermitteln, müssen ein Verzeichnis (Anlagekartei) der im Betrieb verwendeten Wirtschaftsgüter des abnutzbaren Anlagevermögens führen.“
  * § 7 Abs 3 Satz 2: „Das Verzeichnis hat unter genauer Bezeichnung jedes einzelnen Anlagegutes zu enthalten:“
  * § 7 Abs 3 Strich 1: „Anschaffungstag,“
  * § 7 Abs 3 Strich 2: „Anschaffungs- oder Herstellungskosten,“
  * § 7 Abs 3 Strich 3: „Name und Anschrift des Lieferanten,“
  * § 7 Abs 3 Strich 4: „voraussichtliche Nutzungsdauer,“
  * § 7 Abs 3 Strich 5: „Betrag der jährlichen Absetzung für Abnutzung und“
  * § 7 Abs 3 Strich 6: „den noch absetzbaren Betrag (Restbuchwert).“
* **§ 7a EStG 1988:**
  * § 7a Satz 1: „Bei abnutzbaren, körperlichen Wirtschaftsgütern des Anlagevermögens, für die nach dem 31. Dezember 2008 und vor dem 1. Jänner 2011 Anschaffungs- oder Herstellungskosten anfallen, kann im Jahr der Anschaffung oder Herstellung eine vorzeitige Absetzung für Abnutzung von 30% der Anschaffungs- oder Herstellungskosten vorgenommen werden.“
  * § 7a Satz 2: „Erfolgt im Wirtschaftsjahr der Anschaffung oder Herstellung auch die Inbetriebnahme des Wirtschaftsgutes, umfasst der Prozentsatz von 30% auch die nach § 7 zustehende Absetzung für Abnutzung.“
  * § 7a Satz 3: „Die Abschreibung nach § 7 und die vorzeitige Absetzung für Abnutzung dürfen in Summe nicht die Anschaffungs- oder Herstellungskosten übersteigen.“
  * § 7a Satz 4: „Von der vorzeitigen Absetzung für Abnutzung sind ausgenommen:“
  * § 7a Z 1: „Gebäude und Herstellungsaufwendungen eines Mieters oder sonstigen Nutzungsberechtigten auf ein Gebäude.“
  * § 7a Z 2: „Personen- und Kombinationskraftfahrzeuge, ausgenommen Fahrschulkraftfahrzeuge sowie Kraftfahrzeuge, die zu mindestens 80% der gewerblichen Personenbeförderung dienen.“
  * § 7a Z 3: „Luftfahrzeuge.“
  * § 7a Z 4: „Geringwertige Wirtschaftsgüter, die gemäß § 13 abgesetzt werden.“
  * § 7a Z 5: „Gebrauchte Wirtschaftsgüter.“
  * § 7a Z 6: „Wirtschaftsgüter, die von einem Unternehmen erworben werden, das unter beherrschendem Einfluss des Steuerpflichtigen steht.“
  * § 7a Z 7: „Wirtschaftsgüter, mit deren Anschaffung oder Herstellung vor dem 1. Jänner 2009 begonnen worden ist.“
  * § 7a Schlussteil Satz 1: „Für Wirtschaftsgüter, deren Anschaffung oder Herstellung sich über mehr als ein Wirtschaftsjahr erstreckt, ist die vorzeitige Absetzung für Abnutzung von den auf die einzelnen Jahre entfallenden Teilbeträgen der Anschaffungs- oder Herstellungskosten vorzunehmen.“
  * § 7a Schlussteil Satz 2: „Wurde für ein Wirtschaftsgut die vorzeitige Absetzung für Abnutzung in Anspruch genommen, ist die Übertragung stiller Reserven gemäß § 12 von diesem Wirtschaftsgut auf ein neu angeschafftes oder hergestelltes Wirtschaftsgut insoweit ausgeschlossen.“
  * § 7a Schlussteil Satz 3: „Steuerpflichtige, die ihren Gewinn gemäß § 4 Abs. 3 ermitteln, müssen die vorzeitige Absetzung für Abnutzung im Verzeichnis gemäß § 7 Abs. 3 ausweisen.“
* **§ 13 EStG 1988:**
  * § 13 Satz 1: „Die Anschaffungs- oder Herstellungskosten von abnutzbaren Anlagegütern können als Betriebsausgaben abgesetzt werden, wenn diese Kosten für das einzelne Anlagegut 1 000 Euro nicht übersteigen (geringwertige Wirtschaftsgüter).“
  * § 13 Satz 2: „Dies kann unabhängig von der Behandlung im unternehmensrechtlichen Jahresabschluss erfolgen.“
  * § 13 Satz 3: „Bei Gewinnermittlung gemäß § 4 Abs. 3 kann dieser Betrag im Jahr der Verausgabung voll abgesetzt werden.“
  * § 13 Satz 4: „Wirtschaftsgüter, die aus Teilen bestehen, sind als Einheit aufzufassen, wenn sie nach ihrem wirtschaftlichen Zweck oder nach der Verkehrsauffassung eine Einheit bilden.“
  * § 13 Satz 5: „Die vorstehenden Sätze gelten nicht für Wirtschaftsgüter, die zur entgeltlichen Überlassung bestimmt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt im Rechtsinformationssystem (Justiz) am 15. Dezember 2026, jeweils die ersten zehn Treffer. VwGH und VfGH: nicht abgefragt. Zu §§ 7, 7a, 13: Ein Ergebnis von null Treffern heißt nur: Unter dieser Norm ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.

## Spannungen

Keine belegten Spannungen. Wortlautfragen stehen unter den Befunden.

## Befunde

* **Halbjahresregel (`halbjahr_grenze`):** Mehr als sechs Monate Nutzung im Jahr ergeben den vollen Jahresbetrag, genau sechs nicht.
* **Grenze des geringwertigen Wirtschaftsguts (`gwg_grenze`):** 1 000 Euro sind noch geringwertig, 1 000 Euro und ein Cent nicht.
* **Unabhängigkeit vom Jahresabschluss (`absetzung_unabhaengig_vom_jahresabschluss`):** Der Parameter für die Aktivierung hat gewollt keine Wirkung.
* **Unkörperliche Wirtschaftsgüter (`unkoerperlich_beispiele`):** Die zweite Gruppe des § 7 Abs 1a Z 1 lit b („ausgenommen bleiben“) ist als immer ausgenommen gelesen.

**Annahmen:** Beträge in Cent; der Höchstsatz der degressiven Absetzung ist 30 Prozent; Rundung abgerundet. Rundung: Der Wortlaut sagt zur Rundung nichts; durchgehend wird abgerundet (ganzzahlige Division, Cent). Grenzfallsätze unterscheiden Ab- von Aufrundung.

## Mutationstest

Kein Mutant überlebt. Definitionen ohne gültigen Mutanten (`betriebsgewoehnlicheNutzungsdauerJahre`, `ausgenommenGebraucht`, `ausgenommenFossil`) sind bewusste Durchreichungen eines Merkmals; `ausgenommenFossil` unterscheidet die Merkmale Energieerzeugungsanlage mit fossiler Energie, Tank- und Zapfanlage und Luftfahrzeug nicht, der Aufrufer gibt das Ergebnis ein.

## Nicht modelliert

* @nicht-modelliert p7/abs1a/satz3: Einleitungssatz zu Z 1 und Z 2 (Ausnahmen und Übergang bei der degressiven Absetzung).
* @nicht-modelliert p7/abs3: Pflicht zur Führung einer Anlagekartei bei Gewinnermittlung nach § 4 Abs 3 mit sechs Pflichtangaben: Aufzeichnungspflicht ohne Rechenfolge und ohne Frist.
* @nicht-modelliert p7a/s1: Teilbeträge bei mehrjähriger Anschaffung oder Herstellung (Satz 1), Ausschluss der Übertragung stiller Reserven nach § 12 insoweit (Satz 2) und Ausweis im Verzeichnis nach § 7 Abs 3 (Satz 3): Satz 1 und 2 sind Verteilungs- und Ausschlussregeln, deren Rechenschritt von der Anschaffungsfolge abhängt, die nicht Eingabe ist; Satz 3 ist Aufzeichnungspflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 7a, 13 EStG 1988 (lineare und degressive AfA, GWG) | `anlagevermoegen_grenze`, `linear_summe`, `linear_beispiele`

namespace AustrianLawLean.EStG.AbsetzungAbnutzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Lineare Absetzung für Abnutzung (§ 7 Abs 1) -/

/-- Abnutzbares Anlagevermögen: Wirtschaftsgüter, deren Verwendung oder Nutzung zur Erzielung von Einkünften sich
    erfahrungsgemäß auf einen Zeitraum von mehr als einem Jahr erstreckt. Nutzungsdauer in Monaten.
    @key p7/abs1/satz1 -/
def abnutzbaresAnlagevermoegen (erfahrungsgemaessNutzungsdauerMonate : Nat) : Bool :=
  decide (12 < erfahrungsgemaessNutzungsdauerMonate)

/-- Grenzfall: genau ein Jahr genügt nicht, ein Monat mehr schon. -/
theorem anlagevermoegen_grenze :
    abnutzbaresAnlagevermoegen 12 = false ∧ abnutzbaresAnlagevermoegen 13 = true ∧ abnutzbaresAnlagevermoegen 0 = false := by
  decide

/-- Die betriebsgewöhnliche Nutzungsdauer bemisst sich nach der Gesamtdauer der Verwendung oder Nutzung (Satz 2); hier die
    Gesamtdauer in Jahren als Eingabe, ohne Schätzung durch das Modell.
    @key p7/abs1/satz2 -/
def betriebsgewoehnlicheNutzungsdauerJahre (gesamtdauerDerNutzungJahre : Nat) : Nat := gesamtdauerDerNutzungJahre

/-- Der lineare Jahresbetrag in Cent: die Anschaffungs- oder Herstellungskosten gleichmäßig auf die Nutzungsdauer verteilt
    (abgerundet; bei Nutzungsdauer null kein Betrag). Annahme: Der Rundungsrest `ak % n` wird vom Wortlaut nicht verteilt.
    @key p7/abs1/satz1 -/
def linearJahrCent (anschaffungskostenCent nutzungsdauerJahre : Nat) : Nat :=
  if nutzungsdauerJahre = 0 then 0 else anschaffungskostenCent / nutzungsdauerJahre

/-- Über die Nutzungsdauer verteilt ergibt sich höchstens der Anschaffungswert; der Rest ist der Rundungsrest. -/
theorem linear_summe (ak n : Nat) (h : 0 < n) : n * linearJahrCent ak n + ak % n = ak := by
  unfold linearJahrCent
  have : n ≠ 0 := by omega
  simp only [this, ite_false]
  have := Nat.div_add_mod ak n
  rw [Nat.mul_comm] at this ⊢
  omega

/-- Beispiel: 12 000 Euro auf vier Jahre ergibt 3 000 Euro jährlich; bei 10 000 Euro auf drei Jahre 3 333,33 Euro. -/
theorem linear_beispiele :
    linearJahrCent 1200000 4 = 300000 ∧ linearJahrCent 1000000 3 = 333333 ∧ linearJahrCent 1000000 0 = 0 := by decide

/-! ## Degressive Absetzung für Abnutzung (§ 7 Abs 1a) -/

/-- Der unveränderliche Prozentsatz der degressiven Absetzung beträgt höchstens 30 Prozent (Satz 1). Ein Satz von null
    Prozent ist kein Satz im Sinne der Bestimmung (Annahme).
    @key p7/abs1a/satz1 -/
def degressiverSatzZulaessig (prozent : Nat) : Bool := decide (0 < prozent ∧ prozent ≤ 30)

/-- Grenzfälle: 30 Prozent zulässig, 31 nicht, null nicht. -/
theorem degressiver_satz_grenze :
    degressiverSatzZulaessig 30 = true ∧ degressiverSatzZulaessig 31 = false ∧ degressiverSatzZulaessig 0 = false := by decide

/-- Der Jahresbetrag ist der Prozentsatz vom jeweiligen Restbuchwert (Satz 2), abgerundet auf ganze Cent.
    @key p7/abs1a/satz2 -/
def degressivJahrCent (restbuchwertCent prozent : Nat) : Nat := restbuchwertCent * prozent / 100

/-- Restbuchwert nach `n` Jahren degressiver Absetzung mit dem Satz `prozent`. Ohne Halbjahresregel: Das erste Jahr
    wird mit dem ganzen Jahresbetrag gerechnet; die Halbjahresregel des Abs 2 (`jahresbetragImNutzungsjahrCent`) ist mit der
    degressiven Absetzung nicht verbunden (der Aufrufer rechnet das erste Jahr selbst). -/
def restbuchwertNachJahren (anschaffungskostenCent prozent : Nat) : Nat → Nat
  | 0 => anschaffungskostenCent
  | n + 1 =>
    let rest := restbuchwertNachJahren anschaffungskostenCent prozent n
    rest - rest * prozent / 100

/-- Jeder Schritt zieht den Jahresbetrag der degressiven Absetzung vom Restbuchwert ab. -/
theorem restbuchwert_schritt (ak p n : Nat) :
    restbuchwertNachJahren ak p (n + 1) = restbuchwertNachJahren ak p n - degressivJahrCent (restbuchwertNachJahren ak p n) p := rfl

/-- Der Restbuchwert sinkt nie. -/
theorem restbuchwert_sinkt (ak p n : Nat) : restbuchwertNachJahren ak p (n + 1) ≤ restbuchwertNachJahren ak p n := by
  simp only [restbuchwertNachJahren]; omega

/-- Die Jahresbeträge fallen: Der Betrag des Folgejahres ist nie größer (bei Satz höchstens 100 Prozent). -/
theorem jahresbetrag_faellt (ak p n : Nat) :
    degressivJahrCent (restbuchwertNachJahren ak p (n + 1)) p ≤ degressivJahrCent (restbuchwertNachJahren ak p n) p := by
  unfold degressivJahrCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_right p (restbuchwert_sinkt ak p n))

/-- Beispiel: 100 000 Euro bei 30 Prozent: 30 000 Euro im ersten, 21 000 Euro im zweiten, 14 700 Euro im dritten Jahr. -/
theorem degressiv_beispiel :
    degressivJahrCent (restbuchwertNachJahren 10000000 30 0) 30 = 3000000 ∧
      degressivJahrCent (restbuchwertNachJahren 10000000 30 1) 30 = 2100000 ∧
      degressivJahrCent (restbuchwertNachJahren 10000000 30 2) 30 = 1470000 := by decide

/-- Merkmale eines Wirtschaftsguts für die Ausschlüsse von der degressiven Absetzung (und, gleichlautend, vom
    Investitionsfreibetrag, siehe das Modul `AustrianLawLean.EStG.Gewinnfreibetrag`). Jede Tatsache ist ein
    Pflichtfeld; „den Bereichen zuzuordnen“ ist eine Wertung.
    @key p7/abs1a/z1/satz1 -/
structure Wirtschaftsgut where
  /-- Für das Wirtschaftsgut ist in § 8 ausdrücklich eine Sonderform der Absetzung vorgesehen. -/
  sonderformParagraph8 : Bool
  /-- Kraftfahrzeug mit einem CO2-Emissionswert von 0 Gramm pro Kilometer. -/
  kraftfahrzeugNullCo2 : Bool
  /-- Unkörperliches Wirtschaftsgut. -/
  unkoerperlich : Bool
  /-- Das unkörperliche Wirtschaftsgut ist den Bereichen Digitalisierung, Ökologisierung oder Gesundheit/Life-Science
      zuzuordnen. -/
  bereichDigitalOekoGesundheit : Wertung
  /-- Zur entgeltlichen Überlassung bestimmt. -/
  entgeltlichUeberlassen : Bool
  /-- Von einem konzernzugehörigen Unternehmen oder einem einen beherrschenden Einfluss ausübenden Gesellschafter
      erworben. -/
  vonKonzernOderBeherrschendem : Bool
  /-- Gebrauchtes Wirtschaftsgut. -/
  gebraucht : Bool
  /-- Anlage, die der Förderung, dem Transport oder der Speicherung fossiler Energieträger dient oder fossile
      Energieträger direkt nutzt (Energieerzeugungsanlagen mit fossiler Energie, Tank- und Zapfanlagen, Luftfahrzeuge). -/
  fossileAnlage : Bool

/-- lit a: Wirtschaftsgüter mit Sonderform der Absetzung nach § 8, ausgenommen Kraftfahrzeuge mit CO2-Emissionswert null.
    @key p7/abs1a/z1/lita -/
def ausgenommenSonderform (w : Wirtschaftsgut) : Bool := w.sonderformParagraph8 && !w.kraftfahrzeugNullCo2

/-- lit b: unkörperliche Wirtschaftsgüter, die nicht den drei Bereichen zuzuordnen sind; ausgenommen bleiben außerdem
    jene unkörperlichen Wirtschaftsgüter, die zur entgeltlichen Überlassung bestimmt sind oder von einem Konzernunternehmen
    oder beherrschenden Gesellschafter erworben werden. Lesart: Auch diese zweite Gruppe ist von der degressiven Absetzung
    ausgeschlossen, auch wenn sie einem der Bereiche angehört; das Wort „ausgenommen bleiben“ steht in einer Aufzählung
    von Ausnahmen von der degressiven Absetzung. Das Ergebnis ist eine Wertung, weil die Bereichszuordnung offen sein kann.
    @key p7/abs1a/z1/litb -/
def ausgenommenUnkoerperlich (w : Wirtschaftsgut) : Wertung :=
  if w.unkoerperlich then
    if w.entgeltlichUeberlassen || w.vonKonzernOderBeherrschendem then Wertung.ja
    else Wertung.nicht w.bereichDigitalOekoGesundheit
  else Wertung.nein

/-- lit c: gebrauchte Wirtschaftsgüter.
    @key p7/abs1a/z1/litc -/
def ausgenommenGebraucht (w : Wirtschaftsgut) : Bool := w.gebraucht

/-- lit d: Anlagen, die der Förderung, dem Transport oder der Speicherung fossiler Energieträger dienen, sowie Anlagen,
    die fossile Energieträger direkt nutzen (Aufzählung: Energieerzeugungsanlagen mit fossiler Energie, Tank- und
    Zapfanlagen, Luftfahrzeuge).
    @key p7/abs1a/z1/litd/satz1
    @key p7/abs1a/z1/litd/satz2
    @key p7/abs1a/z1/litd/strich1
    @key p7/abs1a/z1/litd/strich2
    @key p7/abs1a/z1/litd/strich3 -/
def ausgenommenFossil (w : Wirtschaftsgut) : Bool := w.fossileAnlage

/-- Ob die degressive Absetzung zusteht: ja, wenn keiner der Ausschlüsse a bis d vorliegt; nein, sobald einer feststeht (auch
    wenn die Bereichszuordnung offen ist); sonst offen. -/
def degressivMoeglich (w : Wirtschaftsgut) : Wertung :=
  Wertung.nicht
    (Wertung.oder (Wertung.ofBool (ausgenommenSonderform w))
      (Wertung.oder (ausgenommenUnkoerperlich w)
        (Wertung.oder (Wertung.ofBool (ausgenommenGebraucht w)) (Wertung.ofBool (ausgenommenFossil w)))))

/-- Beispielgut: körperlich, neu, kein Sonderfall (zum Prüfen der Ausgänge). -/
def musterNeuesGut : Wirtschaftsgut :=
  ⟨false, false, false, .offen, false, false, false, false⟩

/-- Ein neues körperliches Gut ohne Besonderheit: degressive Absetzung möglich. Ein gebrauchtes oder fossiles Gut: nicht.
    Ein Kraftfahrzeug mit CO2-Wert null mit Sonderform nach § 8 ist von lit a nicht ausgenommen. -/
theorem degressiv_beispiele :
    degressivMoeglich musterNeuesGut = .ja ∧ degressivMoeglich { musterNeuesGut with gebraucht := true } = .nein ∧
      degressivMoeglich { musterNeuesGut with fossileAnlage := true } = .nein ∧
      degressivMoeglich { musterNeuesGut with sonderformParagraph8 := true } = .nein ∧
      degressivMoeglich { musterNeuesGut with sonderformParagraph8 := true, kraftfahrzeugNullCo2 := true } = .ja := by
  decide

/-- Ein unkörperliches Gut, dessen Bereichszuordnung offen ist, ist offen; ist es aber gebraucht, steht „nein“ fest. Zur
    entgeltlichen Überlassung bestimmt: nein, auch wenn es zu den Bereichen gehört. -/
theorem unkoerperlich_beispiele :
    degressivMoeglich { musterNeuesGut with unkoerperlich := true } = .offen ∧
      degressivMoeglich { musterNeuesGut with unkoerperlich := true, gebraucht := true } = .nein ∧
      degressivMoeglich { musterNeuesGut with unkoerperlich := true, bereichDigitalOekoGesundheit := .ja } = .ja ∧
      degressivMoeglich { musterNeuesGut with unkoerperlich := true, bereichDigitalOekoGesundheit := .ja, entgeltlichUeberlassen := true } = .nein ∧
      degressivMoeglich { musterNeuesGut with unkoerperlich := true, bereichDigitalOekoGesundheit := .nein } = .nein := by
  decide

/-- Die Methode der Absetzung. -/
inductive Methode where
  | linear
  | degressiv
  deriving DecidableEq, Repr

/-- Der Übergang von der degressiven zur linearen Absetzung ist mit Beginn eines Wirtschaftsjahres zulässig (Z 2 Satz 1);
    der Übergang von der linearen zur degressiven ist nicht zulässig (Z 2 Satz 3). `none`: kein Übergang, wenn die Methode
    gleich bleibt.
    @key p7/abs1a/z2/satz1
    @key p7/abs1a/z2/satz3 -/
def uebergangZulaessig (von nach : Methode) (mitBeginnEinesWirtschaftsjahres : Bool) : Option Bool :=
  match von, nach with
  | .degressiv, .linear => some mitBeginnEinesWirtschaftsjahres
  | .linear, .degressiv => some false
  | _, _ => none

/-- Nach dem Übergang bemisst sich die lineare Absetzung nach dem Restbuchwert und der Restnutzungsdauer (Cent).
    @key p7/abs1a/z2/satz2 -/
def uebergangLinearJahrCent (restbuchwertCent restnutzungsdauerJahre : Nat) : Nat :=
  linearJahrCent restbuchwertCent restnutzungsdauerJahre

/-- Der Übergang zurück zur degressiven Absetzung ist nie zulässig; der Übergang zur linearen nur zum Beginn eines
    Wirtschaftsjahres. -/
theorem uebergang_beispiele :
    uebergangZulaessig .linear .degressiv true = some false ∧ uebergangZulaessig .degressiv .linear true = some true ∧
      uebergangZulaessig .degressiv .linear false = some false ∧ uebergangZulaessig .linear .linear true = none := by decide

/-! ## Halbjahresregel (§ 7 Abs 2) -/

/-- Wird das Wirtschaftsgut im Wirtschaftsjahr mehr als sechs Monate genutzt, ist der gesamte auf ein Jahr entfallende
    Betrag abzusetzen, sonst die Hälfte (abgerundet).
    @key p7/abs2 -/
def jahresbetragImNutzungsjahrCent (jahresbetragCent monateGenutzt : Nat) : Nat :=
  if 6 < monateGenutzt then jahresbetragCent else jahresbetragCent / 2

/-- Grenzfall: Bei genau sechs Monaten die Hälfte, bei sieben der volle Betrag. -/
theorem halbjahr_grenze :
    jahresbetragImNutzungsjahrCent 100000 6 = 50000 ∧ jahresbetragImNutzungsjahrCent 100000 7 = 100000 ∧
      jahresbetragImNutzungsjahrCent 100000 1 = 50000 := by decide

/-! ## Vorzeitige Absetzung für Abnutzung (§ 7a) -/

/-- Zeitraum der Anschaffungs- oder Herstellungskosten: nach dem 31. Dezember 2008 und vor dem 1. Jänner 2011.
    @key p7a/t1/satz1 -/
def imBeguenstigtenZeitraum (kostenAnfall : Datum) : Bool :=
  Datum.lt ⟨2008, 12, 31⟩ kostenAnfall && Datum.lt kostenAnfall ⟨2011, 1, 1⟩

/-- Grenzfälle beidseitig: der 31. Dezember 2008 und der 1. Jänner 2011 liegen außerhalb, der 1. Jänner 2009 und der
    31. Dezember 2010 innerhalb. -/
theorem zeitraum_grenzfaelle :
    imBeguenstigtenZeitraum ⟨2008, 12, 31⟩ = false ∧ imBeguenstigtenZeitraum ⟨2009, 1, 1⟩ = true ∧
      imBeguenstigtenZeitraum ⟨2010, 12, 31⟩ = true ∧ imBeguenstigtenZeitraum ⟨2011, 1, 1⟩ = false := by decide

/-- Im Jahr der Anschaffung oder Herstellung können 30 Prozent der Kosten abgesetzt werden (Cent, abgerundet). Erfolgt
    im selben Wirtschaftsjahr die Inbetriebnahme, umfasst der Satz auch die Absetzung nach § 7; sonst kommt diese hinzu.
    Die Summe darf die Kosten nicht übersteigen.
    @key p7a/t1/satz2
    @key p7a/t1/satz3 -/
def vorzeitigeAbsetzungGesamtCent (kostenCent afaNachParagraph7Cent : Nat) (inbetriebnahmeImSelbenWirtschaftsjahr : Bool) : Nat :=
  min kostenCent
    (if inbetriebnahmeImSelbenWirtschaftsjahr then kostenCent * 30 / 100 else kostenCent * 30 / 100 + afaNachParagraph7Cent)

/-- Die Summe übersteigt nie die Kosten. -/
theorem vorzeitig_hoechstens_kosten (k a : Nat) (b : Bool) : vorzeitigeAbsetzungGesamtCent k a b ≤ k := by
  unfold vorzeitigeAbsetzungGesamtCent; omega

/-- Mit Inbetriebnahme im selben Jahr ist die Absetzung nach § 7 im Satz von 30 Prozent enthalten. -/
theorem inbetriebnahme_schliesst_afa_ein (k a a' : Nat) :
    vorzeitigeAbsetzungGesamtCent k a true = vorzeitigeAbsetzungGesamtCent k a' true := rfl

/-- Beispiel: Kosten 100 000 Euro: mit Inbetriebnahme 30 000 Euro; ohne Inbetriebnahme mit 5 000 Euro Absetzung nach § 7
    35 000 Euro. -/
theorem vorzeitig_beispiele :
    vorzeitigeAbsetzungGesamtCent 10000000 500000 true = 3000000 ∧
      vorzeitigeAbsetzungGesamtCent 10000000 500000 false = 3500000 := by decide

/-- Ausgeschlossen von der vorzeitigen Absetzung sind (Z 1 bis 7) Gebäude und Herstellungsaufwendungen eines Mieters,
    Personen- und Kombinationskraftfahrzeuge (außer Fahrschulkraftfahrzeuge und Fahrzeuge mit mindestens 80 Prozent
    gewerblicher Personenbeförderung), Luftfahrzeuge, geringwertige Wirtschaftsgüter nach § 13, gebrauchte
    Wirtschaftsgüter, Erwerb von einem beherrschten Unternehmen und Wirtschaftsgüter, mit deren Anschaffung oder
    Herstellung vor dem 1. Jänner 2009 begonnen wurde.
    @key p7a/t1/satz4
    @key p7a/z1
    @key p7a/z2
    @key p7a/z3
    @key p7a/z4
    @key p7a/z5
    @key p7a/z6
    @key p7a/z7 -/
structure Ausschluss7a where
  gebaeudeOderMieterHerstellung : Bool
  personenOderKombiKfz : Bool
  fahrschulKfz : Bool
  gewerblichePersonenbefoerderungProzent : Nat
  luftfahrzeug : Bool
  geringwertigNachParagraph13 : Bool
  gebraucht : Bool
  vonBeherrschtemUnternehmen : Bool
  begonnenVor2009 : Bool

/-- Das Personen- oder Kombinationskraftfahrzeug ist ausgeschlossen, außer Fahrschulkraftfahrzeug oder zu mindestens
    80 Prozent der gewerblichen Personenbeförderung dienend. -/
def Ausschluss7a.kfzAusgeschlossen (a : Ausschluss7a) : Bool :=
  a.personenOderKombiKfz && !a.fahrschulKfz && decide (a.gewerblichePersonenbefoerderungProzent < 80)

/-- Die vorzeitige Absetzung steht zu, wenn keiner der Ausschlüsse vorliegt. -/
def vorzeitigeAbsetzungMoeglich (a : Ausschluss7a) : Bool :=
  !(a.gebaeudeOderMieterHerstellung || a.kfzAusgeschlossen || a.luftfahrzeug || a.geringwertigNachParagraph13 ||
    a.gebraucht || a.vonBeherrschtemUnternehmen || a.begonnenVor2009)

/-- Beispielgut ohne Ausschluss. -/
def musterVorzeitig : Ausschluss7a := ⟨false, false, false, 0, false, false, false, false, false⟩

/-- Grenzfall der 80 Prozent: Ein Pkw mit genau 80 Prozent gewerblicher Personenbeförderung ist nicht ausgeschlossen, mit
    79 Prozent schon; ein Fahrschulkraftfahrzeug nie. -/
theorem vorzeitig_beispiele_ausschluss :
    vorzeitigeAbsetzungMoeglich musterVorzeitig = true ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with personenOderKombiKfz := true, gewerblichePersonenbefoerderungProzent := 80 } = true ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with personenOderKombiKfz := true, gewerblichePersonenbefoerderungProzent := 79 } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with personenOderKombiKfz := true, fahrschulKfz := true } = true ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with gebraucht := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with begonnenVor2009 := true } = false := by decide

/-! ## Geringwertige Wirtschaftsgüter (§ 13) -/

/-- Die Anschaffungs- oder Herstellungskosten abnutzbarer Anlagegüter können als Betriebsausgaben abgesetzt werden, wenn die
    Kosten für das einzelne Anlagegut 1 000 Euro nicht übersteigen; die Regel gilt nicht für Wirtschaftsgüter, die zur
    entgeltlichen Überlassung bestimmt sind (Satz 5). Cent.
    @key p13/t1/satz1
    @key p13/t1/satz5 -/
def geringwertigesWirtschaftsgut (kostenCent : Nat) (zurEntgeltlichenUeberlassungBestimmt : Bool) : Bool :=
  decide (kostenCent ≤ 100000) && !zurEntgeltlichenUeberlassungBestimmt

/-- Grenzfälle: genau 1 000 Euro sind geringwertig, ein Cent mehr nicht; zur Überlassung bestimmte nie. -/
theorem gwg_grenze :
    geringwertigesWirtschaftsgut 100000 false = true ∧ geringwertigesWirtschaftsgut 100001 false = false ∧
      geringwertigesWirtschaftsgut 100 true = false := by decide

/-- Wirtschaftsgüter, die aus Teilen bestehen, sind als Einheit aufzufassen, wenn sie nach ihrem wirtschaftlichen Zweck oder
    nach der Verkehrsauffassung eine Einheit bilden: Dann zählen die Kosten der Teile zusammen. Ob eine Einheit vorliegt, ist
    eine Wertung; `none`, wenn sie offen ist.
    @key p13/t1/satz4 -/
def kostenDesGuts (teileCent : List Nat) (bildenEinheit : Wertung) : Option (List Nat) :=
  match bildenEinheit with
  | .ja => some [teileCent.foldl (· + ·) 0]
  | .nein => some teileCent
  | .offen => none

/-- Beispiel: Zwei Teile zu je 600 Euro sind als Einheit 1 200 Euro und damit nicht geringwertig, getrennt je 600 Euro. -/
theorem einheit_beispiel :
    kostenDesGuts [60000, 60000] .ja = some [120000] ∧ kostenDesGuts [60000, 60000] .nein = some [60000, 60000] ∧
      kostenDesGuts [60000, 60000] .offen = none ∧
      geringwertigesWirtschaftsgut 120000 false = false ∧ geringwertigesWirtschaftsgut 60000 false = true := by decide

/-- Bei Gewinnermittlung nach § 4 Abs 3 kann der Betrag im Jahr der Verausgabung voll abgesetzt werden (Satz 3); Betriebsausgabe
    im Jahr (Cent). Die Absetzung kann nach Satz 2 unabhängig von der Behandlung im unternehmensrechtlichen Jahresabschluss
    erfolgen: Der Parameter für die handelsrechtliche Aktivierung ist daher gewollt ohne Wirkung (siehe
    `absetzung_unabhaengig_vom_jahresabschluss`). Die Funktion hat keinen Parameter für die Gewinnermittlungsart: Der Aufrufer
    wendet sie nur bei Gewinnermittlung nach § 4 Abs 3 an; für andere Gewinnermittlungen sagt Satz 3 nichts.
    @key p13/t1/satz2
    @key p13/t1/satz3 -/
def betriebsausgabeImJahrCent (kostenCent : Nat) (_handelsrechtlichAktiviert : Bool) (verausgabungsJahr jahr : Nat) : Nat :=
  if verausgabungsJahr = jahr then kostenCent else 0

/-- Die handelsrechtliche Behandlung ändert die steuerliche Absetzung nicht (Satz 2). -/
theorem absetzung_unabhaengig_vom_jahresabschluss (kosten j j' : Nat) :
    betriebsausgabeImJahrCent kosten true j j' = betriebsausgabeImJahrCent kosten false j j' ∧
      betriebsausgabeImJahrCent 100 true 2026 2026 = 100 ∧ betriebsausgabeImJahrCent 100 false 2026 2025 = 0 := ⟨rfl, by decide, by decide⟩

/-- Grenzfall: Im Jahr der Verausgabung voll, im Jahr davor und danach nichts. -/
theorem betriebsausgabe_jahre :
    betriebsausgabeImJahrCent 90000 false 2026 2026 = 90000 ∧ betriebsausgabeImJahrCent 90000 false 2026 2027 = 0 ∧
      betriebsausgabeImJahrCent 90000 true 2026 2025 = 0 := by decide

/-- Ein Prozent ist ein zulässiger Satz der degressiven Absetzung. -/
theorem degressiver_satz_ein_prozent : degressiverSatzZulaessig 1 = true := by decide

/-- Restbuchwert nach zwei Jahren mit zehn Prozent: 1 000, dann 900, dann 810 (Cent). -/
theorem restbuchwert_zehn_prozent :
    restbuchwertNachJahren 1000 10 0 = 1000 ∧ restbuchwertNachJahren 1000 10 1 = 900 ∧ restbuchwertNachJahren 1000 10 2 = 810 := by
  decide

/-- Nach dem Übergang verteilt sich der Restbuchwert auf die Restnutzungsdauer. -/
theorem uebergang_linear_beispiele :
    uebergangLinearJahrCent 1000 4 = 250 ∧ uebergangLinearJahrCent 1000 5 = 200 ∧ uebergangLinearJahrCent 900 3 = 300 := by decide

/-- Jeder einzelne Ausschluss der vorzeitigen Absetzung genügt, um sie zu versagen. -/
theorem vorzeitig_jeder_ausschluss :
    vorzeitigeAbsetzungMoeglich { musterVorzeitig with gebaeudeOderMieterHerstellung := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with personenOderKombiKfz := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with luftfahrzeug := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with geringwertigNachParagraph13 := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with gebraucht := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with vonBeherrschtemUnternehmen := true } = false ∧
      vorzeitigeAbsetzungMoeglich { musterVorzeitig with begonnenVor2009 := true } = false := by decide

end AustrianLawLean.EStG.AbsetzungAbnutzung
