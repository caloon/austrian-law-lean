import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorkehrungen vor der Einantwortung: Verwaltung, Gläubiger, Absonderung, Aufforderung (§§ 810 bis 815 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Fünfzehntes Hauptstück „Von der Erbfolge“: § 810 (`NOR40173021`, ‚II. Vorkehrungen vor Einantwortung, 1. Verwaltung‘), § 811 (`NOR40173022`, „2. Sicherstellung oder Befriedigung der Gläubiger“), § 812 (`NOR40173023`, „3. Absonderung der Verlassenschaft vom Vermögen des Erben“), § 813 (`NOR40173024`, „4. Aufforderung der Verlassenschaftsgläubiger“), § 814 (`NOR40173025`, „Wirkung der Aufforderung oder ihrer Unterlassung“), § 815 (`NOR40173026`). Die Erbantrittserklärung und die Haftungsarten (§§ 797 bis 805) enthält `ABGB.Erbantritt`, Bindung und Inventar (§§ 806 bis 809) `ABGB.ErbantrittBindungInventar`, Testamentsvollstrecker und Einantwortung (§§ 816 bis 819) `ABGB.TestamentsvollstreckerEinantwortung`.

Zitate:
* **§ 810 Abs 1 ABGB:** „Der Erbe, der bei Antretung der Erbschaft sein Erbrecht hinreichend ausweist, hat das Recht, das Verlassenschaftsvermögen zu benützen, zu verwalten und die Verlassenschaft zu vertreten, solange das Verlassenschaftsgericht nichts anderes anordnet. Trifft dies auf mehrere Personen zu, so üben sie dieses Recht gemeinsam aus, soweit sie nichts anderes vereinbaren.“ **Abs 2:** „Verwaltungs- und Vertretungshandlungen vor Abgabe von Erbantrittserklärungen zur gesamten Verlassenschaft sowie alle Veräußerungen von Gegenständen aus dem Verlassenschaftsvermögen bedürfen der Genehmigung des Verlassenschaftsgerichts, wenn sie nicht zum ordentlichen Wirtschaftsbetrieb gehören. Die Genehmigung ist zu versagen, wenn die Handlung für die Verlassenschaft offenbar nachteilig wäre.“ **Abs 3:** „Ist nach der Aktenlage die Errichtung eines Inventars zu erwarten, so dürfen Vermögensgegenstände, deren Veräußerung nicht zum ordentlichen Wirtschaftsbetrieb gehört, erst veräußert werden, nachdem sie in ein Inventar (Teilinventar) aufgenommen worden sind.“
* **§ 811 ABGB:** „Die Gläubiger können die Befriedigung oder Sicherstellung ihrer Forderungen gegen die Verlassenschaft bereits vor Abgabe einer Erbantrittserklärung verlangen und zur Vertretung der Verlassenschaft die Bestellung eines Kurators beantragen.“
* **§ 812 Abs 1 ABGB:** „Wenn die Forderung eines Gläubigers der Verlassenschaft durch Vermengung der Verlassenschaft mit dem Vermögen des Erben gefährdet wäre, kann der Gläubiger vor der Einantwortung beantragen, dass ein seiner Forderung entsprechender Teil der Verlassenschaft vom Vermögen des Erben abgesondert, vom Gericht verwahrt oder von einem Kurator verwaltet wird, bis sein Anspruch berichtigt ist.“ **Abs 2:** „In einem solchen Fall haftet der Erbe den Separationsgläubigern auch nach Abgabe einer unbedingten Erbantrittserklärung nur mit der abgesonderten Verlassenschaft, den übrigen Gläubigern aber wie ein bedingt erbantrittserklärter Erbe.“ **Abs 3:** „Die Absonderung kann durch eine angemessene Sicherheitsleistung des Erben, die auch der Verlassenschaft entnommen werden kann, abgewendet oder aufgehoben werden. Die Absonderung ist weiters von Amts wegen oder auf Antrag aufzuheben, wenn sie zu Unrecht bewilligt wurde, ihre Voraussetzungen weggefallen sind oder die Separationsgläubiger ihre Ansprüche nicht ohne Verzug gehörig betreiben.“
* **§ 813 ABGB:** „Der Erbe oder Verlassenschaftskurator kann zur Feststellung des Schuldenstandes beantragen, dass mit Edikt alle Gläubiger aufgefordert werden, ihre Forderungen binnen einer zu bestimmenden angemessenen Frist anzumelden. Dieses Edikt hat den Hinweis zu enthalten, dass bis zum Ablauf der Frist mit der Befriedigung der Gläubiger innegehalten werden kann.“
* **§ 814 ABGB:** „Die gerichtliche Aufforderung bewirkt, dass den Gläubigern, die ihre Forderung nicht fristgerecht angemeldet haben, gegen die Verlassenschaft kein weiterer Anspruch zusteht, wenn sie durch Befriedigung der angemeldeten Forderungen erschöpft ist. Das gilt nicht, soweit die Forderung pfandrechtlich gesichert ist.“
* **§ 815 ABGB:** „Wenn der Erbe die Aufforderung unterlässt oder nur einige Gläubiger befriedigt, ohne auf die Rechte der anderen Rücksicht zu nehmen, und deshalb einige Gläubiger wegen Überschuldung der Verlassenschaft unbefriedigt bleiben, haftet der Erbe diesen Gläubigern, ungeachtet einer bedingten Erbantrittserklärung, mit seinem ganzen Vermögen für denjenigen Betrag, den sie bei gehöriger Aufforderung oder Befriedigung erhalten hätten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 810 (102 Treffer, die ersten zehn gelesen, 92 nicht abgefragt), § 811 (42 Treffer, die ersten zehn gelesen, 32 nicht abgefragt), § 812 (176 Treffer, die ersten zehn gelesen, 166 nicht abgefragt), § 813 (5 Treffer, alle gelesen), § 814 (5 Treffer, alle gelesen), § 815 (6 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu §§ 811 bis 815 sprechen vielfach von „Erbserklärung“ (Recht vor dem ErbRÄG 2015) und werden nur dort übertragen, wo ausdrücklich angemerkt. **Übertragung alter Rechtssätze:** RS0013049 (1983), RS0013076 (1955), RS0013073 (1976), RS0105648 (1996) zu § 812 und RS0122155 (2007, zuletzt 2025 bestätigt) zu § 810 sind ganz oder teilweise vor dem ErbRÄG 2015 ergangen; der Wortlaut des damaligen Paragraphen wurde nicht mit dem heutigen verglichen. Die jeweilige `Lesart.rechtsprechung` ist daher eine Übertragung, die das RIS durch die Zuordnung zu § 810 beziehungsweise § 812 stützt; RS0133697 (2021) zu § 811 ist zum heutigen Wortlaut ergangen.
* **§ 810, OGH RS0122155** (`ECLI:AT:OGH0002:2007:RS0122155`, 6Ob87/07y, zuletzt 2Ob203/24b): »Nach Vorliegen von Erbantrittserklärungen zum gesamten Nachlass bedürfen auch Maßnahmen der außerordentlichen Verwaltung keiner Genehmigung mehr. Anderes gilt lediglich für Veräußerungen von Gegenständen aus dem Verlassenschaftsvermögen.« Das Modell führt es (`Lesart.rechtsprechung`, `genehmigungNoetig810`), siehe Spannungen.
* **§ 810, OGH RS0135383** (`ECLI:AT:OGH0002:2025:RS0135383`, 2Ob203/24b): »Die Umschichtung von Buchgeld des Erblassers auf ein Anderkonto des Gerichtskommissärs durch nach § 810 ABGB verwaltende Erben bedarf keiner gerichtlichen Genehmigung. Hingegen bedarf die Veräußerung von Wertpapieren einer Genehmigung, wenn darin eine Maßnahme des außerordentlichen Wirtschaftsbetriebs liegt.« Das Modell nimmt die Zuordnung zum ordentlichen Wirtschaftsbetrieb als Eingabe. **RS0008167** (je zuletzt 2Ob203/24b): »Nach herrschender Ansicht hat der Erbe, der sein Erbrecht hinreichend ausgewiesen hat, ein subjektives Recht auf Einräumung der Verwaltung des Nachlasses.« Das Modell führt es (`recht810`).
* **§ 810, übrige gelesene Rechtssätze:** RS0129074 (Vertretung durch den Kurator richtet sich nach § 167 Abs 3, nicht nach § 810 Abs 2), RS0117034 (Amt des Verlassenschaftskurators), RS0115929 (Verlassenschaftsabhandlung bei bescheinigtem Anspruch), RS0007872 (Übernahmsvertrag), RS0022006 (Prüfung der Genehmigung einer Klage), RS0123138 (Uneinigkeit der gemeinsam Berechtigten, das Gericht regelt Benützung und Verwaltung neu), RS0134264 (Genehmigung durch das Pflegschaftsgericht bei minderjährigen Erben). Nicht modelliert.
* **§ 811, OGH RS0133697** (`ECLI:AT:OGH0002:2021:RS0133697`, 2Ob23/21b, zuletzt 2Ob207/22p): »Gläubiger iSd § 811 ABGB ist jeder, der gegen den Nachlass Rechte geltend machen will; einer Anspruchsbescheinigung bedarf es nicht. Es genügt somit die Behauptung eines Anspruchs gegen die Verlassenschaft.« Das Modell führt es (`Lesart.rechtsprechung`, `glaeubigerrecht811`), siehe Spannungen. **RS0000314** (je gelesen): Die Vollstreckung eines gegen die durch einen Kurator vertretene Verlassenschaft erwirkten Exekutionstitels in die Nachlassobjekte sei möglich; nicht modelliert. **RS0006604**, **RS0006611**, **RS0116631**, **RS0131964**, **RS0013041**, **RS0129074**, **RS0117034**, **RS0115929** (je gelesen): Parteistellung der Gläubiger im Abhandlungsverfahren, Kurator, Überlassung an Zahlungs statt, Vertretung bei Streit unter Miterben. Nicht modelliert.
* **§ 812, OGH RS0013049** (`ECLI:AT:OGH0002:1983:RS0013049`, 4Ob510/83): »Die in § 812 ABGB erwähnte Vermengung der Verlassenschaft mit dem Vermögen des Erben ist nur als Beispiel einer Gefährdung der Erbschaftsgläubiger anzusehen.« **RS0013076** (`ECLI:AT:OGH0002:1955:RS0013076`, 3Ob382/55): »Eine Gefährdung tatsächlicher Natur, die darin besteht, dass der Erbe den Nachlass und damit den Befriedigungsfonds für die Nachlassforderung schmälern könnte, genügt für den Antrag nach § 812 ABGB.« **RS0013073** (`ECLI:AT:OGH0002:1976:RS0013073`, 5Ob188/75): Das Recht auf Absonderung bezwecke, den Nachlass ‚schlechthin gegen alle Gefahren zu sichern, die sich aus der tatsächlichen Verfügungsgewalt der Erben ergeben‘. **RS0105648** (`ECLI:AT:OGH0002:1996:RS0105648`, 1Ob2222/96p): »Die Absonderung soll allen denkbaren Gefahren vorbeugen.« Das Modell führt sie (`Lesart.rechtsprechung`, `absonderungBeantragenKann812`), siehe Spannungen.
* **§ 812, OGH RS0013052** (`ECLI:AT:OGH0002:1976:RS0013052`, 5Ob188/75): »Das Recht, gemäß § 812 ABGB unter der dort angeführten Voraussetzung die Nachlassabsonderung zu begehren, steht allen Gläubigern zu, die auf die Erbschaft verwiesen sind; zu diesen zählt auch der Pflichtteilberechtigte.« Nicht modelliert (Kreis der Gläubiger). **RS0013067** (`ECLI:AT:OGH0002:1955:RS0013067`, 3Ob382/55): »Vom Gläubiger kann nicht der strikte Nachweis des Bestandes seiner Forderung verlangt werden.« Nicht modelliert (Beweismaß). **RS0106608**, **RS0006581**, **RS0112539**, **RS0013007** (je gelesen): Rekurslegitimation berufener Erben, Rechtsstellung von Legataren und Noterben im Verfahren; nicht modelliert.
* **§§ 813, 814, OGH RS0013112** (`ECLI:AT:OGH0002:1976:RS0013112`, 6Ob598/76): »Die verspätete Geltendmachung seiner Forderung schadet einem Gläubiger nur insoweit, als er nur im Rahmen der noch vorhandenen Nachlaßaktiven befriedigt wird. jedoch dürfen jene Gläubiger, die rechtzeitig angemeldet haben, nicht schlechter gestellt werden, als wenn sich ersterer innerhalb der Ediktalfirst gemeldet hätte.« Das Modell führt die Wirkung nach § 814 nur für die erschöpfte Verlassenschaft (`anspruch814`). **RS0013113** (`ECLI:AT:OGH0002:1982:RS0013113`, 8Ob537/82): Die Einberufung der Gläubiger habe ‚keine materiellrechtliche Wirkung hinsichtlich des Bestandes der gegen den Nachlaß erhobenen Forderungen‘; nicht modelliert. **RS0124124** (je gelesen): Die Anmeldung könne unterbleiben, wenn die Forderung dem Erben oder Kurator bekannt ist; nicht modelliert. **RS0008122**, **RS0007706** (je gelesen): Befriedigung einzelner Gläubiger nach der Einberufung, Kollisionskurator; **RS0013008**, **RS0064808** (je gelesen): Pfandrechte bei der Einantwortung und Konkurs. Nicht modelliert.
* **§ 815, OGH RS0015478** (`ECLI:AT:OGH0002:1954:RS0015478`, 2Ob68/54): »Es ist Sache der Nachlaßgläubiger, sich vor einer sie benachteiligenden ungleichmäßigen Befriedigung vor der Einantwortung durch rasche Stellung eines Separationsantrages, allenfalls eines Konkursantrages gegen die Verlassenschaft zu schützen.« **RS0013015**, **RS0013019**, **RS0015489**, **RS0049095** (je gelesen): quotenweise Befriedigung bei Überschuldung, Haftung des bedingt Erbserklärten, Vormund. Das Modell führt nur den Ausfall nach § 815 (`ausfall815Cent`); die Quotenbefriedigung ist nicht modelliert.

## Spannungen

### § 810 Abs 2: Genehmigung der Verwaltung nach Abgabe der Erbantrittserklärungen
**Art:** Ergänzung

**Wortlaut:** § 810 Abs 2 „Verwaltungs- und Vertretungshandlungen vor Abgabe von Erbantrittserklärungen zur gesamten Verlassenschaft sowie alle Veräußerungen … bedürfen der Genehmigung des Verlassenschaftsgerichts, wenn sie nicht zum ordentlichen Wirtschaftsbetrieb gehören“ (`NOR40173021`)

**Rechtsprechung:** OGH RS0122155 (6Ob87/07y): »Nach Vorliegen von Erbantrittserklärungen zum gesamten Nachlass bedürfen auch Maßnahmen der außerordentlichen Verwaltung keiner Genehmigung mehr. Anderes gilt lediglich für Veräußerungen von Gegenständen aus dem Verlassenschaftsvermögen.«

**Modell:** Der Wortlaut nennt die Verwaltungshandlungen nach Abgabe der Erbantrittserklärungen nicht (`Lesart.wortlaut` gibt `offen`); die Rechtsprechung sagt ausdrücklich, dass sie keiner Genehmigung bedürfen (`Lesart.rechtsprechung` gibt `nein`). Veräußerungen bedürfen in beiden Lesarten der Genehmigung, wenn sie außerordentlich sind. Die Lesarten gehen genau bei Verwaltungs- und Vertretungshandlungen nach Abgabe der Erklärungen zum gesamten Nachlass auseinander (`lesarten_weichen_ab_810`).

### § 811: Wer ist Gläubiger?
**Art:** Ergänzung

**Wortlaut:** § 811 „Die Gläubiger können die Befriedigung oder Sicherstellung ihrer Forderungen gegen die Verlassenschaft bereits vor Abgabe einer Erbantrittserklärung verlangen“ (`NOR40173022`)

**Rechtsprechung:** OGH RS0133697 (2Ob23/21b): »Gläubiger iSd § 811 ABGB ist jeder, der gegen den Nachlass Rechte geltend machen will; einer Anspruchsbescheinigung bedarf es nicht. Es genügt somit die Behauptung eines Anspruchs gegen die Verlassenschaft.«

**Modell:** Der Wortlaut spricht von „Forderungen gegen die Verlassenschaft“ und setzt damit das Bestehen der Forderung voraus (`Lesart.wortlaut`: ja, wenn die Forderung besteht). Die Rechtsprechung lässt die Behauptung genügen (`Lesart.rechtsprechung`: ja, wenn sie behauptet wird). Die Lesarten gehen auseinander, wenn die Forderung nur behauptet wird (`lesarten_weichen_ab_811`).

### § 812 Abs 1: Genügt jede Gefährdung oder nur die Vermengung?
**Art:** Ergänzung

**Wortlaut:** § 812 Abs 1 „Wenn die Forderung eines Gläubigers der Verlassenschaft durch Vermengung der Verlassenschaft mit dem Vermögen des Erben gefährdet wäre“ (`NOR40173023`)

**Rechtsprechung:** OGH RS0013049 (4Ob510/83): Die Vermengung sei »nur als Beispiel einer Gefährdung der Erbschaftsgläubiger anzusehen«; RS0013076: »Eine Gefährdung tatsächlicher Natur, die darin besteht, dass der Erbe den Nachlass und damit den Befriedigungsfonds für die Nachlassforderung schmälern könnte, genügt für den Antrag nach § 812 ABGB.«

**Modell:** Der Wortlaut nennt als Gefährdung nur die Vermengung (`Lesart.wortlaut`: ja bei Gefährdung durch Vermengung, sonst offen). Die Rechtsprechung lässt jede Gefährdung genügen (`Lesart.rechtsprechung`). Die Lesarten gehen bei einer anderen Gefährdung auseinander (`lesarten_weichen_ab_812`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 810 Abs 2 sagt „wenn sie nicht zum ordentlichen Wirtschaftsbetrieb gehören“; für Handlungen, die dazu gehören, sagt der Satz nichts. Das Modell gibt dort `offen`, nicht `nein` (`ausserordentlich`).
* § 810 Abs 1 sagt „solange das Verlassenschaftsgericht nichts anderes anordnet“; was bei einer anderen Anordnung gilt, regelt das Gericht. Das Modell gibt dann `offen`.
* § 810 Abs 1 verlangt, dass der Erbe sein Erbrecht „hinreichend ausweist“; ohne hinreichenden Ausweis sagt § 810 Abs 1 nichts. Das Modell gibt dann `offen`.
* § 810 Abs 2 Satz 2 sagt „offenbar nachteilig“; ob die Genehmigung sonst zu erteilen ist, sagt der Satz nicht. Das Modell gibt dann `offen`.
* § 810 Abs 3 sagt „erst veräußert werden, nachdem“; ob nach der Aufnahme in das Inventar die Veräußerung frei ist, sagt er nicht (die Genehmigung nach Abs 2 bleibt unberührt). Das Modell gibt dann keine Aussage.
* § 812 Abs 3 sagt „angemessene Sicherheitsleistung“; die Angemessenheit ist Wertung und Eingabe. Auch ohne angemessene Sicherheit sagt der Satz nichts.
* § 814 Satz 1 sagt „bewirkt“; ob auch nach der Erschöpfung mit angemeldeten Forderungen gegen den Erben persönlich gehaftet wird, regelt § 815. Das Modell sagt nur, dass gegen die Verlassenschaft kein weiterer Anspruch zusteht.
* § 815 sagt „einige Gläubiger“ und „Überschuldung der Verlassenschaft“; ob die Unterlassung für den Ausfall eines Gläubigers ursächlich war („deshalb“), ist eine Wertung und Eingabe (`ursaechlich`). Dass § 815 den Betrag nach Abzug des tatsächlich Erhaltenen berechnet, ist eine Auslegung des Modells (`ausfall815Cent`), kein Wortlaut.

## Befunde

* **§ 810 Abs 2: Außerordentliche Veräußerungen brauchen immer die Genehmigung; außerordentliche Verwaltungs- und Vertretungshandlungen nur vor den Erklärungen zum gesamten Nachlass (Spannung: nach der Rechtsprechung sicher nicht danach); die Genehmigung ist bei offenbarem Nachteil zu versagen (`genehmigungNoetig810_tabelle`, `versagung810_tabelle`).**
* **§ 810 Abs 1 und 3: Das Recht zu benützen, verwalten und vertreten hat der Erbe, der sein Erbrecht hinreichend ausweist, solange das Gericht nichts anderes anordnet; mehrere üben es gemeinsam aus, soweit sie nichts anderes vereinbaren; ein außerordentlicher Gegenstand darf bei zu erwartendem Inventar erst nach der Aufnahme veräußert werden (`recht810_tabelle`, `gemeinsam810_tabelle`, `inventarVeraeusserung810`).**
* **§ 811: Die Gläubigerstellung hängt nach dem Wortlaut vom Bestehen, nach der Rechtsprechung von der Behauptung der Forderung ab; nach der Erbantrittserklärung sagt § 811 nichts (`lesarten_weichen_ab_811`).**
* **§ 812: Absonderung nur vor der Einantwortung; nach der Rechtsprechung bei jeder Gefährdung (`lesarten_weichen_ab_812`); Haftung der Separationsgläubiger nur mit der abgesonderten Verlassenschaft, übrige wie bedingt (`haftung812_tabelle`); Aufhebungsgründe (`aufhebung812_tabelle`); Abwendung durch angemessene Sicherheit (`abwendung812`).**
* **§ 813: Antrag durch Erbe oder Kurator; über andere Personen keine Aussage (`antrag813_tabelle`).**
* **§ 814: Ist die Verlassenschaft durch die angemeldeten Forderungen erschöpft, steht den nicht fristgerecht anmeldenden Gläubigern kein weiterer Anspruch zu, außer bei pfandrechtlicher Sicherung (`anspruch814_tabelle`).**
* **§ 815: Der Erbe haftet für den Ausfall mit seinem ganzen Vermögen, höchstens in Höhe dessen, was bei gehöriger Aufforderung oder Befriedigung zu erhalten gewesen wäre (`ausfall815_grenze`, `ausfall815_hoechstens`).**
* **Nicht-Leerheit:** `beispiele_810`, `beispiele_811`, `beispiele_812`, `beispiele_813`, `beispiele_814`, `beispiele_815` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent. (2) Die Zuordnung einer Handlung zum ordentlichen Wirtschaftsbetrieb, die Gefährdung, die Angemessenheit der Sicherheit, die hinreichende Ausweisung des Erbrechts und die Offenbarkeit eines Nachteils sind Wertungen und Eingaben. (3) Der Betrag, den Gläubiger bei gehöriger Aufforderung oder Befriedigung erhalten hätten, ist Eingabe (er hängt von der Quote und der Rangordnung ab).

## Nicht modelliert

* § 810: Gerichtsverfahren der Genehmigung (Pflegschaftsgericht bei Minderjährigen, RS0134264), Kurator (RS0129074), Anordnungen des Gerichts im Einzelnen, Folgen eigenmächtiger Handlungen.
* § 811: Inhalt der Befriedigung oder Sicherstellung, Bestellung und Aufgaben des Kurators, die Parteistellung des Gläubigers (RS0006604, RS0006611).
* § 812 Abs 1 und 3: Art der Absonderung (Verwahrung durch das Gericht oder Verwaltung durch einen Kurator), Höhe des abgesonderten Teils („seiner Forderung entsprechend“), der Kreis der berechtigten Gläubiger (RS0013052), Verfahren, Sicherheit im Einzelnen; Abs 2: die Haftung nach den Arten der Erbantrittserklärung im Einzelnen (siehe `ABGB.Erbantritt`).
* § 813 Satz 2: der Pflichtinhalt des Edikts (Hinweis, dass bis zum Fristablauf mit der Befriedigung innegehalten werden kann); er ist keine Rechenregel und nicht modelliert.
* § 813: die Länge der „angemessenen Frist“, das Edikt im Einzelnen, die Wirkung der Aufforderung auf den Bestand der Forderungen (RS0013113).
* § 814: Verhältnis zur quotenweisen Befriedigung, Pfandrechte im Einzelnen (RS0013008), Rechtsstellung nach Erschöpfung.
* § 815: Berechnung des fiktiven Betrags im Einzelnen, quotenweise Befriedigung (RS0013015, RS0013019).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 810 bis 815 ABGB (Verwaltung, Gläubiger, Absonderung, Aufforderung der Verlassenschaftsgläubiger), OGH RS0122155, RS0133697, RS0013049, RS0013076 | `genehmigungNoetig810_tabelle`, `lesarten_weichen_ab_810`, `lesarten_weichen_ab_811`, `lesarten_weichen_ab_812`, `haftung812_tabelle`, `anspruch814_tabelle`, `ausfall815_grenze`

namespace AustrianLawLean.ABGB.VerlassenschaftVorkehrungenGlaeubiger

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Lesart: Wortlaut oder Rechtsprechung (RS0122155, RS0133697, RS0013049, RS0013076). -/
inductive Lesart where
  /-- Der Wortlaut des Gesetzes. -/
  | wortlaut
  /-- Die Rechtsprechung. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## § 810: Verwaltung -/

/-- § 810 Abs 2: Gehört die Handlung nicht zum ordentlichen Wirtschaftsbetrieb? Gehört sie nicht dazu (`ordentlich` ist `nein`): ja; sonst sagt § 810 Abs 2 nichts: offen. -/
def ausserordentlich (ordentlich : Wertung) : Wertung :=
  match ordentlich with
  | nein => ja
  | _ => offen

/-- Art der Handlung in § 810 Abs 2. -/
inductive Handlung where
  /-- Verwaltungs- oder Vertretungshandlung. -/
  | verwaltungOderVertretung
  /-- Veräußerung von Gegenständen aus dem Verlassenschaftsvermögen. -/
  | veraeusserung
  deriving DecidableEq, Repr

/-- § 810 Abs 2 Satz 1: Bedarf die Handlung der Genehmigung des Verlassenschaftsgerichts? Veräußerungen und Verwaltungs- und Vertretungshandlungen vor Abgabe der Erbantrittserklärungen zur gesamten Verlassenschaft, wenn sie außerordentlich sind (`ordentlich`: gehören zum ordentlichen Wirtschaftsbetrieb). Nach Abgabe der Erklärungen zum gesamten Nachlass: Wortlaut `offen`, Rechtsprechung (RS0122155) `nein` für Verwaltungs- und Vertretungshandlungen. -/
def genehmigungNoetig810 (l : Lesart) (h : Handlung) (erklaerungenZumGesamten : Bool) (ordentlich : Wertung) : Wertung :=
  match h with
  | .veraeusserung => ausserordentlich ordentlich
  | .verwaltungOderVertretung =>
    if erklaerungenZumGesamten then
      (match l with
       | .wortlaut => offen
       | .rechtsprechung => nein)
    else ausserordentlich ordentlich

/-- § 810 Abs 2 Satz 2: Ist die Genehmigung zu versagen? Ja, wenn die Handlung offenbar nachteilig wäre; sonst sagt der Satz nichts: offen. -/
def versagung810 (offenbarNachteilig : Wertung) : Wertung :=
  match offenbarNachteilig with
  | ja => ja
  | _ => offen

/-- § 810 Abs 1 Satz 1: Hat der Erbe das Recht, das Verlassenschaftsvermögen zu benützen, zu verwalten und die Verlassenschaft zu vertreten? Ja, wenn er sein Erbrecht hinreichend ausweist und das Gericht nichts anderes anordnet; sonst offen. -/
def recht810 (hinreichendAusgewiesen : Wertung) (gerichtAnders : Bool) : Wertung :=
  if gerichtAnders then offen
  else
    match hinreichendAusgewiesen with
    | ja => ja
    | _ => offen

/-- § 810 Abs 1 Satz 2: Üben mehrere Personen das Recht gemeinsam aus? Ja (`some true`), wenn es auf mehrere Personen zutrifft und sie nichts anderes vereinbaren; sonst keine Aussage (`none`). -/
def gemeinsameAusuebung810 (berechtigte : Nat) (andereVereinbarung : Bool) : Option Bool :=
  if 2 ≤ berechtigte && !andereVereinbarung then some true else none

/-- § 810 Abs 3: Darf ein Vermögensgegenstand veräußert werden? Ist nach der Aktenlage ein Inventar zu erwarten und die Veräußerung außerordentlich, darf er nicht veräußert werden (`some false`), solange er nicht in ein Inventar (Teilinventar) aufgenommen ist; sonst sagt Abs 3 nichts (`none`). -/
def veraeusserungErlaubt810Abs3 (inventarZuErwarten : Bool) (ordentlich : Wertung) (aufgenommen : Bool) : Option Bool :=
  if inventarZuErwarten && !aufgenommen && ausserordentlich ordentlich = ja then some false else none

/-- **Befund (§ 810 Abs 2):** Außerordentliche Veräußerungen brauchen die Genehmigung; ordentliche: offen; Verwaltung vor den Erklärungen wie die Veräußerung; danach Wortlaut offen, Rechtsprechung nein. -/
theorem genehmigungNoetig810_tabelle :
    genehmigungNoetig810 .wortlaut .veraeusserung false nein = ja ∧ genehmigungNoetig810 .rechtsprechung .veraeusserung true nein = ja ∧
    genehmigungNoetig810 .wortlaut .veraeusserung false ja = offen ∧ genehmigungNoetig810 .wortlaut .veraeusserung false offen = offen ∧
    genehmigungNoetig810 .wortlaut .verwaltungOderVertretung false nein = ja ∧
    genehmigungNoetig810 .rechtsprechung .verwaltungOderVertretung false nein = ja ∧
    genehmigungNoetig810 .wortlaut .verwaltungOderVertretung false ja = offen := by
  decide

/-- **Befund (Spannung, RS0122155):** Verwaltungs- und Vertretungshandlungen nach Abgabe der Erklärungen zum gesamten Nachlass: Wortlaut offen, Rechtsprechung nein; bei Veräußerungen stimmen sie überein. -/
theorem lesarten_weichen_ab_810 :
    genehmigungNoetig810 .wortlaut .verwaltungOderVertretung true nein = offen ∧
    genehmigungNoetig810 .rechtsprechung .verwaltungOderVertretung true nein = nein ∧
    genehmigungNoetig810 .wortlaut .veraeusserung true nein = genehmigungNoetig810 .rechtsprechung .veraeusserung true nein := by
  decide

/-- **Befund (§ 810 Abs 2 Satz 2):** Offenbarer Nachteil: zu versagen; sonst offen. -/
theorem versagung810_tabelle : versagung810 ja = ja ∧ versagung810 nein = offen ∧ versagung810 offen = offen := by
  decide

/-- **Befund (§ 810 Abs 1 Satz 1):** Hinreichend ausgewiesen und keine andere Anordnung: ja; sonst offen. -/
theorem recht810_tabelle :
    recht810 ja false = ja ∧ recht810 ja true = offen ∧ recht810 nein false = offen ∧ recht810 offen false = offen := by
  decide

/-- **Befund (§ 810 Abs 1 Satz 2, Grenze beidseitig):** Zwei Berechtigte üben gemeinsam aus, ein Berechtigter nicht; bei abweichender Vereinbarung keine Aussage. -/
theorem gemeinsam810_tabelle :
    gemeinsameAusuebung810 2 false = some true ∧ gemeinsameAusuebung810 3 false = some true ∧
    gemeinsameAusuebung810 1 false = none ∧ gemeinsameAusuebung810 0 false = none ∧ gemeinsameAusuebung810 2 true = none := by
  decide

/-- **Befund (§ 810 Abs 3):** Bei zu erwartendem Inventar darf ein außerordentlicher Gegenstand vor der Aufnahme nicht veräußert werden; sonst keine Aussage. -/
theorem inventarVeraeusserung810 :
    veraeusserungErlaubt810Abs3 true nein false = some false ∧ veraeusserungErlaubt810Abs3 true nein true = none ∧
    veraeusserungErlaubt810Abs3 false nein false = none ∧ veraeusserungErlaubt810Abs3 true ja false = none ∧
    veraeusserungErlaubt810Abs3 true offen false = none := by
  decide

/-- **Beispiele (§ 810, jeder Ausgang):** ja, nein und offen kommen vor. -/
theorem beispiele_810 :
    genehmigungNoetig810 .rechtsprechung .veraeusserung false nein = ja ∧
    genehmigungNoetig810 .rechtsprechung .verwaltungOderVertretung true nein = nein ∧
    genehmigungNoetig810 .rechtsprechung .veraeusserung false ja = offen ∧
    versagung810 ja = ja ∧ recht810 ja false = ja ∧ recht810 ja true = offen ∧
    gemeinsameAusuebung810 2 false = some true ∧ veraeusserungErlaubt810Abs3 true nein false = some false := by
  decide

/-! ## § 811: Gläubiger -/

/-- § 811: Hat der Gläubiger das Recht, vor Abgabe einer Erbantrittserklärung die Befriedigung oder Sicherstellung seiner Forderung zu verlangen und die Bestellung eines Kurators zu beantragen? Wortlaut: ja, wenn die Forderung gegen die Verlassenschaft besteht; Rechtsprechung (RS0133697): ja, wenn sie behauptet wird. Sonst (und nach Abgabe einer Erbantrittserklärung) sagt § 811 nichts: offen. -/
def glaeubigerrecht811 (l : Lesart) (vorErbantrittserklaerung : Bool) (forderungBesteht forderungBehauptet : Wertung) : Wertung :=
  if vorErbantrittserklaerung then
    (match (match l with | .wortlaut => forderungBesteht | .rechtsprechung => forderungBehauptet) with
     | ja => ja
     | _ => offen)
  else offen

/-- **Befund (Spannung, RS0133697):** Wird die Forderung nur behauptet, gibt der Wortlaut offen, die Rechtsprechung ja; besteht sie, stimmen beide überein; nach Abgabe einer Erklärung beide offen. -/
theorem lesarten_weichen_ab_811 :
    glaeubigerrecht811 .wortlaut true offen ja = offen ∧ glaeubigerrecht811 .rechtsprechung true offen ja = ja ∧
    glaeubigerrecht811 .wortlaut true ja ja = ja ∧ glaeubigerrecht811 .rechtsprechung true ja ja = ja ∧
    glaeubigerrecht811 .wortlaut true nein nein = offen ∧ glaeubigerrecht811 .rechtsprechung true nein nein = offen ∧
    glaeubigerrecht811 .wortlaut false ja ja = offen ∧ glaeubigerrecht811 .rechtsprechung false ja ja = offen := by
  decide

/-- **Beispiele (§ 811, jeder Ausgang):** ja und offen kommen vor (nein nicht: § 811 sagt nie, dass der Gläubiger das Recht nicht hat). -/
theorem beispiele_811 :
    glaeubigerrecht811 .rechtsprechung true ja ja = ja ∧ glaeubigerrecht811 .rechtsprechung true nein nein = offen := by
  decide

/-! ## § 812: Absonderung -/

/-- § 812 Abs 1: Kann der Gläubiger beantragen, dass ein Teil der Verlassenschaft abgesondert wird? Nur vor der Einantwortung; Wortlaut: ja, wenn die Forderung durch Vermengung gefährdet wäre; Rechtsprechung (RS0013049, RS0013076): auch bei anderer Gefährdung. Sonst sagt § 812 Abs 1 nichts: offen. -/
def absonderungBeantragenKann812 (l : Lesart) (vorEinantwortung : Bool) (vermengungGefaehrdet andereGefaehrdung : Wertung) : Wertung :=
  if vorEinantwortung then
    (match l with
     | .wortlaut =>
       (match vermengungGefaehrdet with
        | ja => ja
        | _ => offen)
     | .rechtsprechung =>
       (match oder vermengungGefaehrdet andereGefaehrdung with
        | ja => ja
        | _ => offen))
  else offen

/-- **Befund (Spannung, RS0013049, RS0013076):** Bei einer anderen Gefährdung als der Vermengung gibt der Wortlaut offen, die Rechtsprechung ja; bei Vermengung stimmen beide überein; nach der Einantwortung beide offen. -/
theorem lesarten_weichen_ab_812 :
    absonderungBeantragenKann812 .wortlaut true nein ja = offen ∧ absonderungBeantragenKann812 .rechtsprechung true nein ja = ja ∧
    absonderungBeantragenKann812 .wortlaut true ja nein = ja ∧ absonderungBeantragenKann812 .rechtsprechung true ja nein = ja ∧
    absonderungBeantragenKann812 .rechtsprechung true nein nein = offen ∧
    absonderungBeantragenKann812 .wortlaut false ja ja = offen ∧ absonderungBeantragenKann812 .rechtsprechung false ja ja = offen := by
  decide

/-- Haftung des Erben nach der Absonderung (§ 812 Abs 2). -/
inductive Haftung where
  /-- Nur mit der abgesonderten Verlassenschaft. -/
  | nurAbgesonderteVerlassenschaft
  /-- Wie ein bedingt erbantrittserklärter Erbe. -/
  | wieBedingtErklaerter
  deriving DecidableEq, Repr

/-- § 812 Abs 2: Haftung des Erben nach bewilligter Absonderung, auch nach Abgabe einer unbedingten Erbantrittserklärung: gegenüber den Separationsgläubigern nur mit der abgesonderten Verlassenschaft, gegenüber den übrigen Gläubigern wie ein bedingt erbantrittserklärter Erbe. Ohne bewilligte Absonderung sagt Abs 2 nichts (`none`). -/
def haftung812 (absonderungBewilligt separationsglaeubiger : Bool) : Option Haftung :=
  if absonderungBewilligt then
    (if separationsglaeubiger then some .nurAbgesonderteVerlassenschaft else some .wieBedingtErklaerter)
  else none

/-- § 812 Abs 3 Satz 1: Kann die Absonderung durch eine angemessene Sicherheitsleistung des Erben abgewendet oder aufgehoben werden? Ja bei angemessener Sicherheit; sonst sagt der Satz nichts: offen. -/
def abwendung812 (sicherheitAngemessen : Wertung) : Wertung :=
  match sicherheitAngemessen with
  | ja => ja
  | _ => offen

/-- § 812 Abs 3 Satz 2: Ist die Absonderung aufzuheben? Ja (`some true`), wenn sie zu Unrecht bewilligt wurde, ihre Voraussetzungen weggefallen sind oder die Separationsgläubiger ihre Ansprüche nicht ohne Verzug gehörig betreiben; sonst sagt der Satz nichts (`none`). -/
def aufhebung812 (zuUnrechtBewilligt voraussetzungenWeggefallen saeumig : Bool) : Option Bool :=
  if zuUnrechtBewilligt || voraussetzungenWeggefallen || saeumig then some true else none

/-- **Befund (§ 812 Abs 2):** Separationsgläubiger: nur abgesonderte Verlassenschaft; übrige: wie bedingt; ohne Absonderung keine Aussage. -/
theorem haftung812_tabelle :
    haftung812 true true = some .nurAbgesonderteVerlassenschaft ∧ haftung812 true false = some .wieBedingtErklaerter ∧
    haftung812 false true = none ∧ haftung812 false false = none := by
  decide

/-- **Befund (§ 812 Abs 3 Satz 2):** Jeder der drei Gründe genügt; ohne Grund keine Aussage. -/
theorem aufhebung812_tabelle :
    aufhebung812 true false false = some true ∧ aufhebung812 false true false = some true ∧
    aufhebung812 false false true = some true ∧ aufhebung812 false false false = none := by
  decide

/-- **Befund (§ 812 Abs 3 Satz 1):** Angemessene Sicherheit wendet ab; sonst offen. -/
theorem abwendung812_tabelle : abwendung812 ja = ja ∧ abwendung812 nein = offen ∧ abwendung812 offen = offen := by
  decide

/-- **Beispiele (§ 812, jeder Ausgang):** ja, offen, Haftungsarten und Aufhebung. -/
theorem beispiele_812 :
    absonderungBeantragenKann812 .rechtsprechung true nein ja = ja ∧
    absonderungBeantragenKann812 .wortlaut true nein ja = offen ∧
    haftung812 true true = some .nurAbgesonderteVerlassenschaft ∧ haftung812 false true = none ∧
    aufhebung812 true false false = some true ∧ aufhebung812 false false false = none ∧ abwendung812 ja = ja := by
  decide

/-! ## §§ 813 bis 815: Aufforderung der Gläubiger -/

/-- § 813 Satz 1: Kann der Antrag auf Aufforderung der Gläubiger mit Edikt gestellt werden? Vom Erben oder vom Verlassenschaftskurator (`some true`); über andere Personen sagt § 813 nichts (`none`). -/
def antrag813 (erbe kurator : Bool) : Option Bool :=
  if erbe || kurator then some true else none

/-- § 814: Steht den Gläubigern, die ihre Forderung nicht fristgerecht angemeldet haben, gegen die Verlassenschaft ein weiterer Anspruch zu? Kein weiterer Anspruch (`some false`) bei gerichtlicher Aufforderung, nicht fristgerechter Anmeldung und Erschöpfung der Verlassenschaft durch Befriedigung der angemeldeten Forderungen, nicht aber soweit die Forderung pfandrechtlich gesichert ist; sonst sagt § 814 nichts (`none`). -/
def anspruch814 (gerichtlicheAufforderung nichtFristgerechtAngemeldet erschoepft pfandrechtlichGesichert : Bool) : Option Bool :=
  if gerichtlicheAufforderung && nichtFristgerechtAngemeldet && erschoepft && !pfandrechtlichGesichert then some false else none

/-- § 815: Haftet der Erbe mit seinem ganzen Vermögen? Ja, wenn er die Aufforderung unterlässt oder nur einige Gläubiger befriedigt, ohne auf die Rechte der anderen Rücksicht zu nehmen, Gläubiger wegen Überschuldung der Verlassenschaft unbefriedigt bleiben und das „deshalb“ so ist (`ursaechlich`, Wertung), ungeachtet einer bedingten Erbantrittserklärung. Fehlt eine der Tatsachen (auch feststehend) oder ist die Ursächlichkeit nicht `ja`, sagt § 815 nichts; `offen` heißt hier § 815 trifft keine Aussage (kein Umkehrschluss auf „haftet nicht“), nicht „unentschieden“. -/
def haftet815 (aufforderungUnterlassen einigeOhneRuecksicht ueberschuldet glaeubigerUnbefriedigt : Bool) (ursaechlich : Wertung) : Wertung :=
  if (aufforderungUnterlassen || einigeOhneRuecksicht) && ueberschuldet && glaeubigerUnbefriedigt then
    (match ursaechlich with
     | ja => ja
     | _ => offen)
  else offen

/-- § 815: Betrag in Cent, für den der Erbe haftet: der Betrag, den der Gläubiger bei gehöriger Aufforderung oder Befriedigung erhalten hätte, abzüglich des tatsächlich Erhaltenen, nie unter null. Der Abzug ist eine Auslegung: der Wortlaut nennt „denjenigen Betrag, den sie bei gehöriger Aufforderung oder Befriedigung erhalten hätten“ und sagt nichts zu bereits Erhaltenem. -/
def ausfall815Cent (haetteErhaltenCent tatsaechlichErhaltenCent : Nat) : Nat :=
  haetteErhaltenCent - min haetteErhaltenCent tatsaechlichErhaltenCent

/-- **Befund (§ 813 Satz 1):** Erbe oder Kurator können den Antrag stellen; sonst keine Aussage. -/
theorem antrag813_tabelle :
    antrag813 true false = some true ∧ antrag813 false true = some true ∧ antrag813 false false = none := by
  decide

/-- **Befund (§ 814):** Nur wenn alle Voraussetzungen vorliegen und die Forderung nicht pfandrechtlich gesichert ist, steht kein weiterer Anspruch zu; fehlt eine, keine Aussage. -/
theorem anspruch814_tabelle :
    anspruch814 true true true false = some false ∧ anspruch814 true true true true = none ∧
    anspruch814 false true true false = none ∧ anspruch814 true false true false = none ∧
    anspruch814 true true false false = none := by
  decide

/-- **Befund (§ 815):** Unterlassen oder einseitige Befriedigung mit Ausfall begründet die Haftung; ohne Ausfall oder ohne Unterlassen keine Aussage. -/
theorem haftet815_tabelle :
    haftet815 true false true true ja = ja ∧ haftet815 false true true true ja = ja ∧
    haftet815 false false true true ja = offen ∧ haftet815 true true false true ja = offen ∧
    haftet815 true true true false ja = offen ∧ haftet815 true false true true nein = offen ∧
    haftet815 true false true true offen = offen := by
  decide

/-- **Befund (§ 815, Grenze beidseitig):** Der Ausfall ist der fehlende Betrag: Einen Cent weniger erhalten als hätte: ein Cent; genau gleich: null; mehr erhalten: null. -/
theorem ausfall815_grenze :
    ausfall815Cent 1000 999 = 1 ∧ ausfall815Cent 1000 1000 = 0 ∧ ausfall815Cent 1000 1001 = 0 ∧ ausfall815Cent 1000 0 = 1000 := by
  decide

/-- **Befund (§ 815):** Der Ausfall übersteigt nie den Betrag, den der Gläubiger bei gehöriger Aufforderung erhalten hätte. -/
theorem ausfall815_hoechstens (h t : Nat) : ausfall815Cent h t ≤ h := by
  unfold ausfall815Cent
  omega

/-- **Beispiele (§§ 813 bis 815, jeder Ausgang):** Antrag, Edikt, Wirkung der Aufforderung, Haftung und Ausfall. -/
theorem beispiele_813 :
    antrag813 true false = some true ∧ antrag813 false false = none := by
  decide

/-- **Beispiele (§ 814, jeder Ausgang):** Kein weiterer Anspruch und keine Aussage. -/
theorem beispiele_814 :
    anspruch814 true true true false = some false ∧ anspruch814 true true true true = none := by
  decide

/-- **Beispiele (§ 815, jeder Ausgang):** Haftung und Ausfall. -/
theorem beispiele_815 :
    haftet815 true false true true ja = ja ∧ haftet815 true false true true offen = offen ∧ ausfall815Cent 5000 2000 = 3000 := by
  decide

end AustrianLawLean.ABGB.VerlassenschaftVorkehrungenGlaeubiger
