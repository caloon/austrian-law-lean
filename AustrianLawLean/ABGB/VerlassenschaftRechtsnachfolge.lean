import AustrianLawLean.Grundlagen.Wertung

/-!
# Verlassenschaft als juristische Person, Gesamtrechtsnachfolge, Verbindlichkeiten, Begräbniskosten, Erbengemeinschaft (§§ 546 bis 550 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Achtes Hauptstück „Vom Erbrecht allgemein“: § 546 (`NOR40172828`, „Verlassenschaft als juristische Person“), § 547 (`NOR40172829`, „Gesamtrechtsnachfolge“), § 548 (`NOR40172830`, „Verbindlichkeiten“), § 549 (`NOR40172831`, „Begräbniskosten“), § 550 (`NOR40172832`, „Erbengemeinschaft“). Die Begriffe des Erbrechts (§§ 531 bis 535) stehen in `ABGB.ErbrechtBegriffeTitel`, Erbeserben und Erbfähigkeit (§§ 537, 543) in `ABGB.ErbeserbenErbfaehigkeit`, Erbantrittserklärung und Einantwortung (§§ 797 ff) in `ABGB.Erbantritt`, die Haftung von Erben bei überschuldetem Nachlass im Einzelnen ebenda. Die Gemeinschaft des Eigentums (§§ 825 ff) steht in `ABGB.Miteigentum`.

Zitate:
* **§ 546 ABGB:** „Mit dem Tod setzt die Verlassenschaft als juristische Person die Rechtsposition des Verstorbenen fort.“
* **§ 547 ABGB:** „Mit der Einantwortung folgt der Erbe der Rechtsposition der Verlassenschaft nach; dasselbe gilt mit Übergabebeschluss für die Aneignung durch den Bund.“
* **§ 548 ABGB:** „Verbindlichkeiten, die der Verstorbene aus seinem Vermögen zu leisten gehabt hätte, übernimmt sein Erbe. Geldstrafen gehen nicht auf den Erben über.“
* **§ 549 ABGB:** „Zu den auf einer Verlassenschaft haftenden Lasten gehören auch die Kosten für ein ortsübliches und den Lebensverhältnissen sowie dem Vermögen des Verstorbenen angemessenes Begräbnis.“
* **§ 550 ABGB:** „Mehrere Erben bilden in Ansehung ihres gemeinschaftlichen Erbrechts eine Erbengemeinschaft. Der Anteil eines dieser Miterben richtet sich nach seiner Erbquote. Im Übrigen sind die Bestimmungen des Fünfzehnten und Sechzehnten Hauptstücks entsprechend anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 546 (1 Treffer, gelesen), § 547 (48 Treffer, die ersten zehn gelesen, die übrigen 38 nicht abgefragt), § 548 (18 Treffer, die ersten zehn gelesen, die übrigen acht nicht abgefragt), § 549 (27 Treffer, die ersten zehn gelesen, die übrigen 17 nicht abgefragt), § 550 (35 Treffer, die ersten zehn gelesen, die übrigen 25 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Etliche Rechtssätze sind vor dem ErbRÄG 2015 ergangen (es spricht dort etwa die Rechtsprechung vom „ruhenden Nachlass“ und von „Erbserklärungen“); sie sind bis in die jüngere Zeit bestätigt, ihre Übertragbarkeit auf den geltenden Wortlaut ist an den Rechtssätzen selbst nicht geprüft.
* **§ 546, OGH RS0008131** (`ECLI:AT:OGH0002:1962:RS0008131`, zuletzt 5 Ob 7/22y, 1. 6. 2022): »Solange die Verlassenschaft nicht durch Einantwortung rechtskräftig beendet ist, besteht der ruhende Nachlass, und diesen kann einer von mehreren erbserklärten Erben nur dann vertreten, wenn er von den anderen Erben als ihr Organ aufgestellt und ihm von diesen die Vertretung eingeräumt wurde oder wenn ihm das Verlassenschaftsgericht gemäß § 810 ABGB und § 145 AußStrG die Verwaltung und Besorgung des Nachlasses überlassen hat.« Das Modell führt nur den Rechtsträger (`rechtstraeger`), nicht die Vertretung.
* **§ 547, OGH RS0012287** (`ECLI:AT:OGH0002:1984:RS0012287`, zuletzt 6 Ob 114/25w, 29. 9. 2026): »Die Rechtskraft der Einantwortungsurkunde bewirkt ex lege einen in jeder Lage des Verfahrens von Amts wegen zu berücksichtigenden Parteiwechsel, durch welchen der Erbe ( Sämtliche Erben ) anstelle der verstorbenen Prozesspartei in das Verfahren eintritt ( eintreten ).« **RS0012288** (`ECLI:AT:OGH0002:1981:RS0012288`, zuletzt 2018): »Einer Verlassenschaft kommt im Zivilverfahren Parteifähigkeit zu.« **RS0008181** (`ECLI:AT:OGH0002:1975:RS0008181`, zuletzt 2022): Der Nachlass stelle sich vor der Einantwortung nicht als Vermögen der Erben dar, die Erben stünden dem Nachlass »als einem ihnen fremden Vermögen« gegenüber. **RS0012283:** Vor der Einantwortung könne auf Leistung eines Legats nur die Verlassenschaft geklagt werden. **RS0012284, RS0012285, RS0012295, RS0008114, RS0000737** (je gelesen): Prozessverhältnis, Vertretung des Nachlasses, Absonderungskurator, Anfechtung, Exekutionsantrag. Nicht modelliert.
* **§ 548, OGH RS0012203** (`ECLI:AT:OGH0002:1988:RS0012203`, 5 Ob 620/88, 25. 10. 1988): »Vor der Einantwortung des Nachlasses haftet für Nachlaßverbindlichkeiten […] ohne Rücksicht auf Erbserklärungen nur der ruhende Nachlaß, nicht aber der (erbserklärte) Erbe. Die Universalsukzession tritt erst mit der Einantwortung des Nachlasses ein.« **RS0012315** (`ECLI:AT:OGH0002:1960:RS0012315`, zuletzt 2025): »Auch der unbedingt erbserklärte Erbe haftet erst nach der Einantwortung für die Verlassenschaftsschulden«. Siehe Spannungen.
* **§ 548, OGH RS0012194** (`ECLI:AT:OGH0002:1984:RS0012194`, zuletzt 2018): »Vermögensrechtliche Rechte und Pflichten sind im allgemeinen vererblich.« **RS0114350** (`ECLI:AT:OGH0002:2000:RS0114350`): Höchstpersönliche Verbindlichkeiten gingen auf die Erben über, wenn sie sich vermögensrechtlich konkretisiert hätten (siehe `ABGB.ErbrechtBegriffeTitel`, § 531). **RS0011594:** Das Wohnrecht werde im Zweifel als höchstpersönliche Befugnis für die Lebensdauer des Berechtigten eingeräumt, das Schuldverhältnis auf Seite des Verpflichteten gehe nach § 548 auf den Erben über. **RS0012217, RS0002521, RFE0100032, RS0048535, RS0008163, RS0012299** (je gelesen): Kosten der Verwaltung, Nacherben, Verfahrenshelfer, Unterhalt, Verwaltung durch die Erben, Streitanmerkung. Nicht modelliert.
* **§ 549, OGH RS0074355** (`ECLI:AT:OGH0002:1995:RS0074355`, 7 Ob 1684/95, 18. 10. 1995): »Die Begräbniskosten gehören zu den Nachlaßverbindlichkeiten, werden vom Gesetz (§ 549 ABGB) also so behandelt, als ob sie vom Erblasser selbst zu tragen wären«. **RS0012308** (`ECLI:AT:OGH0002:1969:RS0012308`, 1998): »Der Umfang der zu ersetzenden Begräbniskosten richtet sich nach der Ortsgewohnheit sowie dem Stand und dem Vermögen des Verstorbenen«. **RS0014952** (Kosten des Totenmahls gehören dazu), **RS0014950** (Kosten der Errichtung einer Gruft samt Gruftdenkmal und der Erwerb der Grabstelle), **RS0007664** (ortsüblicher Grabstein der einfachen Bestattung), **RS0111213** (Trauerkleidung, wenn die Kosten den Vermögensverhältnissen des Verstorbenen angemessen sind): Das Modell führt die Voraussetzungen des Wortlauts (`begraebnisLast`) und nicht die einzelnen Kostenarten. **RS0012310, RS0012302, RS0014955, RS0014951** (je gelesen): Kosten der Grabpflege (zu § 1327), Rückgriff auf den eingeantworteten Erben, Bestellung durch Dritte, Verfügung über die Beisetzung. Nicht modelliert.
* **§ 550, OGH RS0012311** (`ECLI:AT:OGH0002:1990:RS0012311`, zuletzt 2026): »Die Rechtsgemeinschaft der Erben wird durch Erbteilung aufgehoben, die von jedem Miterben vor oder nach der Einantwortung verlangt werden kann. Sie erfolgt durch Erbteilungsübereinkommen, das der Einstimmigkeit bedarf. Kommt keine Einigung zustande, ist die Aufhebung mit Erbteilungsklage (Leistungsklage) durchzusetzen.« Das Modell führt es (`teilungsweg`). **RS0012313** (`ECLI:AT:OGH0002:1993:RS0012313`, zuletzt 2026): Mit dem Tod entstehe zwischen mehreren Erben bis zur Einantwortung eine auf das Erbrecht bezogene schlichte Rechtsgemeinschaft nach den §§ 825 ff. **RS0125696:** Auch ein privates Erbteilungsübereinkommen sei der Verlassenschaftsabhandlung zugrunde zu legen. **RS0012312, RS0127899, RS0012830, RS0017122, RS0008124, RS0008273, RS0012315** (je gelesen): Erbteilungsklage, Aufgriffsrecht, Verwaltung der Verlassenschaft, Haftung des erbserklärten Erben. Nicht modelliert.

## Spannungen

### § 548: Haftung des Erben vor der Einantwortung
**Art:** Ergänzung

**Wortlaut:** § 548 „Verbindlichkeiten, die der Verstorbene aus seinem Vermögen zu leisten gehabt hätte, übernimmt sein Erbe.“ (`NOR40172830`)

**Rechtsprechung:** OGH RS0012203 (5 Ob 620/88, 25. 10. 1988): »Vor der Einantwortung des Nachlasses haftet für Nachlaßverbindlichkeiten […] ohne Rücksicht auf Erbserklärungen nur der ruhende Nachlaß, nicht aber der (erbserklärte) Erbe.« Dazu RS0012315: Auch der unbedingt erbserklärte Erbe hafte erst nach der Einantwortung.

**Modell:** Der Wortlaut nennt keinen Zeitpunkt der Übernahme (`Lesart548.wortlaut` gibt vor der Einantwortung `offen`), der Rechtssatz verneint die Haftung des Erben vor der Einantwortung (`Lesart548.rechtsprechung` gibt `nein`). § 547 knüpft die Rechtsnachfolge an die Einantwortung; die Lesart der Rechtsprechung folgt daraus. Die Lesarten gehen genau vor der Einantwortung auseinander (`lesarten_548_weichen_ab`). Die Rechtssätze sind vor dem ErbRÄG 2015 ergangen; ob sie mit § 801 (unbedingte Erbantrittserklärung, siehe `ABGB.Erbantritt`) in der geltenden Fassung vereinbar sind, ist hier nicht geprüft.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 546 sagt „setzt die Verlassenschaft als juristische Person die Rechtsposition des Verstorbenen fort“; welche Rechtsposition das im Einzelnen ist, sagt der Wortlaut nicht (siehe § 531 in `ABGB.ErbrechtBegriffeTitel`). Das Modell führt nur den Rechtsträger.
* § 547 sagt „Mit der Einantwortung“; die Rechtsprechung stellt auf die Rechtskraft der Einantwortungsurkunde ab (RS0012287). Das Modell nimmt den Einantwortungstag als Eingabe.
* § 547 sagt „dasselbe gilt mit Übergabebeschluss für die Aneignung durch den Bund“; das Modell setzt den Bund als Nachfolger an den Tag des Übergabebeschlusses.
* § 548 sagt „aus seinem Vermögen zu leisten gehabt hätte“ und „Geldstrafen“; was alles dazu zählt (Verwaltungsstrafen, Geldbußen), sagt der Wortlaut nicht. Das Modell führt nur die beiden Arten „Geldstrafe“ und „andere“.
* § 549 sagt „ortsüblich“ und „angemessen“; das sind Wertungen (Wertung), die das Modell nicht entscheidet.
* § 550 sagt „entsprechend anzuwenden“ ohne Bestimmung der Paragraphen; die Rechtsprechung nennt die §§ 825 ff und die Teilungsklage nach § 830 (RS0012313, RS0127899). Das Modell führt die Teilung als Weg, nicht die Rechtsfolgen im Einzelnen.

## Befunde

* **§§ 546, 547: Mit dem Tod setzt die Verlassenschaft die Rechtsposition fort, mit der Einantwortung (oder dem Übergabebeschluss bei Aneignung durch den Bund) folgt der Erbe oder der Bund nach; es gibt zu jedem Tag genau einen Rechtsträger (`rechtstraeger`, `verstorbener_gdw_vor_tod`, `rechtstraeger_gdw_phase`, `erbe_gdw_phase`).**
* **§ 548: Geldstrafen gehen in keiner Lesart auf den Erben über; andere Verbindlichkeiten übernimmt der Erbe mit der Einantwortung, davor weichen Wortlaut und Rechtsprechung ab (`geldstrafe_nie`, `nach_einantwortung_uebernommen`, `lesarten_548_weichen_ab`).**
* **§ 549: Das Begräbnis ist Last der Verlassenschaft feststehend genau dann, wenn Ortsüblichkeit, Angemessenheit zu den Lebensverhältnissen und Angemessenheit zum Vermögen feststehen; fehlt eine, sagt § 549 nichts, ein `nein` spricht die Norm nie aus (`begraebnis_last_gdw`, `begraebnis_ohne_angemessenheit_keine_aussage`, `begraebnis_nie_nein`).**
* **§ 550: Mehrere Erben bilden eine Erbengemeinschaft; der Anteil eines Miterben richtet sich nach seiner Erbquote und übersteigt nie die Verlassenschaft (`erbengemeinschaft_gdw`, `erbteil_hoechstens_nachlass`, `erbteile_summe_hoechstens`). Nach RS0012311 (nicht dem Wortlaut des § 550) brauchen Erbteilungsübereinkommen Einstimmigkeit, sonst gibt es die Erbteilungsklage (`teilungsweg_gdw`).**
* **Nicht-Leerheit:** `beispiele_546_547`, `beispiele_548`, `beispiele_549`, `beispiele_550` erreichen jeden Ausgang.

**Annahmen:** (1) Zeitpunkte sind Tage als natürliche Zahlen; die Verlassenschaft besteht ab dem Todestag, der Erbe tritt ab dem Einantwortungstag (Rechtskraft) ein. (2) Beträge sind ganze Cent, Teile werden abgerundet. (3) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (4) Die Lesart der Rechtsprechung zu § 548 ist auf die geltende Fassung nicht geprüft.

## Nicht modelliert

* §§ 546, 547: die Vertretung der Verlassenschaft (RS0008131, RS0012285, RS0012295), Partei- und Prozessfähigkeit (RS0012288), der Parteiwechsel (RS0012287), das Verlassenschaftsverfahren (Außerstreitgesetz), die Vermächtnisse vor der Einantwortung (RS0012283).
* § 548: die Höhe der Haftung (siehe `ABGB.Erbantritt`), die Abgrenzung der Vererblichkeit (siehe `ABGB.ErbrechtBegriffeTitel`), das Wohnrecht (RS0011594).
* § 549: die Kostenarten im Einzelnen (RS0014952, RS0014950, RS0007664, RS0111213), die Haftung gegenüber Dritten (RS0014955), die Verfügung über die Beisetzung (RS0014951).
* § 550: die Rechtsfolgen der Gemeinschaft im Einzelnen (siehe `ABGB.Miteigentum`), die Erbteilungsklage und das Aufgriffsrecht (RS0012312, RS0012830, RS0008273), Teilungsanordnung (RS0127906).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 546 bis 550 ABGB (Verlassenschaft, Gesamtrechtsnachfolge, Verbindlichkeiten, Begräbniskosten, Erbengemeinschaft), OGH RS0008131, RS0012287, RS0012203, RS0012315, RS0074355, RS0012308, RS0012311 | `rechtstraeger`, `verstorbener_gdw_vor_tod`, `rechtstraeger_gdw_phase`, `geldstrafe_nie`, `nach_einantwortung_uebernommen`, `lesarten_548_weichen_ab`, `begraebnis_last_gdw`, `begraebnis_ohne_angemessenheit_keine_aussage`, `erbteil_hoechstens_nachlass`, `erbteile_summe_hoechstens`

namespace AustrianLawLean.ABGB.VerlassenschaftRechtsnachfolge

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 546 und 547: Rechtsträger der Rechtsposition -/

/-- Wer die Rechtsposition des Verstorbenen zu einem Tag innehat. -/
inductive Rechtstraeger where
  /-- Der Verstorbene selbst, vor seinem Tod. -/
  | verstorbener
  /-- Die Verlassenschaft als juristische Person (§ 546). -/
  | verlassenschaft
  /-- Der Erbe, ab der Einantwortung (§ 547). -/
  | erbe
  /-- Der Bund, ab dem Übergabebeschluss bei Aneignung (§ 547 zweiter Halbsatz). -/
  | bund
  deriving DecidableEq, Repr

/-- Der Gang der Rechtsnachfolge. Zeitpunkte sind Tage als natürliche Zahlen. -/
structure Nachfolge where
  /-- Der Todestag. -/
  todestag : Nat
  /-- Der Tag der Einantwortung (Rechtskraft) oder des Übergabebeschlusses; `none`, wenn noch nicht erfolgt. -/
  einantwortungstag : Option Nat
  /-- Der Bund eignet sich die Verlassenschaft an (Übergabebeschluss statt Einantwortung). -/
  aneignungDurchBund : Bool
  deriving DecidableEq, Repr

/-- §§ 546, 547: Wer hat die Rechtsposition am Tag `heute`? Vor dem Tod der Verstorbene, ab dem Todestag die Verlassenschaft, ab dem Einantwortungstag der Erbe (bei Aneignung der Bund). -/
def rechtstraeger (n : Nachfolge) (heute : Nat) : Rechtstraeger :=
  if heute < n.todestag then .verstorbener
  else match n.einantwortungstag with
    | none => .verlassenschaft
    | some e => if heute < e then .verlassenschaft else if n.aneignungDurchBund then .bund else .erbe

/-- **Befund (§ 546):** Ab dem Todestag und bis zur Einantwortung ist die Verlassenschaft der Rechtsträger. -/
theorem verlassenschaft_ab_tod (t : Nat) (a : Bool) (h : Nat) (h1 : t ≤ h) :
    rechtstraeger ⟨t, none, a⟩ h = .verlassenschaft := by
  unfold rechtstraeger
  simp; omega

/-- **Befund (§ 547, Grenze beidseitig):** Am Einantwortungstag ist der Erbe Rechtsträger, am Tag davor noch die Verlassenschaft. -/
theorem erbe_ab_einantwortung (t e : Nat) (hte : t ≤ e) (h : 0 < e) :
    rechtstraeger ⟨t, some e, false⟩ e = .erbe ∧ rechtstraeger ⟨t, some e, false⟩ (e - 1) ≠ .erbe := by
  unfold rechtstraeger
  constructor
  · simp; omega
  · by_cases h1 : e - 1 < t <;> simp [h1] <;> omega

/-- **Befund (§ 547 zweiter Halbsatz):** Bei Aneignung tritt der Bund an die Stelle des Erben. -/
theorem bund_bei_aneignung (t e : Nat) (hte : t ≤ e) : rechtstraeger ⟨t, some e, true⟩ e = .bund := by
  unfold rechtstraeger
  simp; omega

/-- **Befund (§ 546):** Der Verstorbene ist genau vor seinem Tod der Rechtsträger, ab dem Todestag nie mehr. -/
theorem verstorbener_gdw_vor_tod (n : Nachfolge) (h : Nat) :
    rechtstraeger n h = .verstorbener ↔ h < n.todestag := by
  obtain ⟨t, e, a⟩ := n
  unfold rechtstraeger
  cases e with
  | none => by_cases h1 : h < t <;> simp [h1]
  | some e =>
    by_cases h1 : h < t <;> by_cases h2 : h < e <;> cases a <;> simp [h1, h2]

/-- **Befund (§§ 546, 547):** Der Rechtsträger ist genau dann die Verlassenschaft, wenn der Tod eingetreten und die Einantwortung nicht erfolgt ist. -/
theorem rechtstraeger_gdw_phase (n : Nachfolge) (h : Nat) :
    rechtstraeger n h = .verlassenschaft ↔
      (n.todestag ≤ h ∧ (n.einantwortungstag = none ∨ ∃ e, n.einantwortungstag = some e ∧ h < e)) := by
  obtain ⟨t, e, a⟩ := n
  unfold rechtstraeger
  cases e with
  | none => by_cases h1 : h < t <;> simp [h1] <;> omega
  | some e =>
    by_cases h1 : h < t <;> by_cases h2 : h < e <;> cases a <;> simp [h1, h2] <;> omega

/-- **Befund (§ 547):** Der Erbe ist genau dann der Rechtsträger, wenn der Todestag erreicht, die Einantwortung (nicht durch den Bund) erfolgt und ihr Tag erreicht ist. -/
theorem erbe_gdw_phase (n : Nachfolge) (h : Nat) :
    rechtstraeger n h = .erbe ↔
      (n.todestag ≤ h ∧ n.aneignungDurchBund = false ∧ ∃ e, n.einantwortungstag = some e ∧ e ≤ h) := by
  obtain ⟨t, e, a⟩ := n
  unfold rechtstraeger
  cases e with
  | none => by_cases h1 : h < t <;> simp [h1] <;> omega
  | some e =>
    by_cases h1 : h < t <;> by_cases h2 : h < e <;> cases a <;> simp [h1, h2] <;> omega

/-- **Beispiele (§§ 546, 547, jeder Ausgang):** Todestag 10, Einantwortung 20: Tag 9 der Verstorbene, 10 und 19 die Verlassenschaft, 20 der Erbe (bei Aneignung der Bund); ohne Einantwortung bleibt es bei der Verlassenschaft. -/
theorem beispiele_546_547 :
    rechtstraeger ⟨10, some 20, false⟩ 9 = .verstorbener ∧ rechtstraeger ⟨10, some 20, false⟩ 10 = .verlassenschaft ∧
    rechtstraeger ⟨10, some 20, false⟩ 19 = .verlassenschaft ∧ rechtstraeger ⟨10, some 20, false⟩ 20 = .erbe ∧
    rechtstraeger ⟨10, some 20, true⟩ 20 = .bund ∧ rechtstraeger ⟨10, none, false⟩ 1000 = .verlassenschaft := by
  decide

/-! ## § 548: Verbindlichkeiten -/

/-- Art der Verbindlichkeit (§ 548). -/
inductive Verbindlichkeit where
  /-- Eine Geldstrafe. -/
  | geldstrafe
  /-- Jede andere Verbindlichkeit, die der Verstorbene aus seinem Vermögen zu leisten gehabt hätte. -/
  | andere
  deriving DecidableEq, Repr

/-- Lesarten zur Haftung vor der Einantwortung (siehe Spannungen). -/
inductive Lesart548 where
  /-- Wortlaut: § 548 nennt keinen Zeitpunkt. -/
  | wortlaut
  /-- OGH RS0012203, RS0012315: vor der Einantwortung haftet nur der Nachlass. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 548: Übernimmt der Erbe die Verbindlichkeit? Eine Geldstrafe nie. Eine andere Verbindlichkeit nach der Einantwortung `ja`; davor Wortlaut `offen`, Rechtsprechung `nein`. -/
def erbeUebernimmt (l : Lesart548) (v : Verbindlichkeit) (eingeantwortet : Bool) : Wertung :=
  match v with
  | .geldstrafe => nein
  | .andere =>
      if eingeantwortet then ja
      else match l with
        | .wortlaut => offen
        | .rechtsprechung => nein

/-- **Befund (§ 548 Satz 2):** Geldstrafen gehen in keiner Lesart und zu keinem Zeitpunkt auf den Erben über. -/
theorem geldstrafe_nie (l : Lesart548) (e : Bool) : erbeUebernimmt l .geldstrafe e = nein := by
  cases l <;> cases e <;> rfl

/-- **Befund (§ 548 Satz 1, § 547):** Nach der Einantwortung übernimmt der Erbe jede andere Verbindlichkeit in beiden Lesarten. -/
theorem nach_einantwortung_uebernommen (l : Lesart548) : erbeUebernimmt l .andere true = ja := by
  cases l <;> rfl

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau bei anderen Verbindlichkeiten vor der Einantwortung auseinander. -/
theorem lesarten_548_weichen_ab (v : Verbindlichkeit) (e : Bool) :
    erbeUebernimmt .wortlaut v e ≠ erbeUebernimmt .rechtsprechung v e ↔ (v = .andere ∧ e = false) := by
  cases v <;> cases e <;> decide

/-- **Beispiele (§ 548, jeder Ausgang):** Geldstrafe `nein`; andere Verbindlichkeit nach der Einantwortung `ja`, davor Wortlaut `offen`, Rechtsprechung `nein`. -/
theorem beispiele_548 :
    erbeUebernimmt .wortlaut .geldstrafe true = nein ∧ erbeUebernimmt .wortlaut .andere true = ja ∧
    erbeUebernimmt .wortlaut .andere false = offen ∧ erbeUebernimmt .rechtsprechung .andere false = nein := by
  decide

/-! ## § 549: Begräbniskosten -/

/-- § 549: Gehören die Begräbniskosten zu den auf der Verlassenschaft haftenden Lasten? `ja`, wenn das Begräbnis ortsüblich und den Lebensverhältnissen sowie dem Vermögen des Verstorbenen angemessen ist. Fehlt eine dieser Voraussetzungen oder steht sie nicht fest, sagt § 549 nichts (`offen`): Der Wortlaut nennt nur die Kosten eines solchen Begräbnisses, nicht, ob Kosten eines nicht ortsüblichen oder unangemessenen Begräbnisses ganz oder bis zur Angemessenheit Last sind (zum Umfang RS0012308, nicht modelliert). -/
def begraebnisLast (ortsueblich angemessenLebensverhaeltnisse angemessenVermoegen : Wertung) : Wertung :=
  if und ortsueblich (und angemessenLebensverhaeltnisse angemessenVermoegen) = ja then ja else offen

/-- **Befund (§ 549):** Die Begräbniskosten sind feststehend Last genau dann, wenn alle drei Voraussetzungen feststehen. -/
theorem begraebnis_last_gdw (a b c : Wertung) :
    begraebnisLast a b c = ja ↔ (a = ja ∧ b = ja ∧ c = ja) := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Befund (§ 549, Grenze):** Steht eine Voraussetzung feststehend nicht vor, sagt § 549 nichts: Das Ergebnis ist nie `nein`, was immer die anderen sind. -/
theorem begraebnis_ohne_angemessenheit_keine_aussage (a c : Wertung) :
    begraebnisLast a nein c = offen := by
  cases a <;> cases c <;> decide

/-- **Befund (§ 549):** Die Norm spricht nie ein `nein` aus: Kosten, die sie nicht nennt, sind nicht ausgeschlossen. -/
theorem begraebnis_nie_nein (a b c : Wertung) : begraebnisLast a b c ≠ nein := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Beispiele (§ 549, jeder Ausgang):** Alles gegeben `ja`; unangemessen zum Vermögen `offen`; offene Ortsüblichkeit bei sonst gegebenen Voraussetzungen `offen`. -/
theorem beispiele_549 :
    begraebnisLast ja ja ja = ja ∧ begraebnisLast ja ja nein = offen ∧ begraebnisLast offen ja ja = offen ∧
    begraebnisLast offen nein ja = offen := by
  decide

/-! ## § 550: Erbengemeinschaft -/

/-- § 550 Satz 1: Bilden die Erben eine Erbengemeinschaft? „Mehrere Erben“ bilden sie: Bei mindestens zwei Erben `ja`; bei weniger sagt der Satz nichts (`offen`). -/
def bildenErbengemeinschaft (anzahlErben : Nat) : Wertung :=
  if 2 ≤ anzahlErben then ja else offen

/-- **Befund (§ 550 Satz 1, Grenze beidseitig):** Zwei Erben bilden eine Erbengemeinschaft, ein einziger Erbe nicht feststehend. -/
theorem erbengemeinschaft_gdw (n : Nat) : bildenErbengemeinschaft n = ja ↔ 2 ≤ n := by
  unfold bildenErbengemeinschaft
  by_cases h : 2 ≤ n <;> simp [h]

/-- § 550 Satz 2: Der Anteil eines Miterben am Nachlass (in ganzen Cent, abgerundet) richtet sich nach seiner Erbquote `zaehler / nenner`. -/
def erbteilCent (nachlassCent zaehler nenner : Nat) : Nat := nachlassCent * zaehler / nenner

/-- **Befund (§ 550 Satz 2):** Ein Erbteil übersteigt den Nachlass nie, solange die Quote höchstens eins ist. -/
theorem erbteil_hoechstens_nachlass (n z q : Nat) (h : z ≤ q) : erbteilCent n z q ≤ n := by
  unfold erbteilCent
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm q n]
  exact Nat.mul_le_mul_left n h

/-- **Befund (§ 550 Satz 2):** Die abgerundeten Teile zweier Miterben ergeben zusammen höchstens den Teil der zusammengezählten Quote, also nie mehr als der Nachlass hergibt. -/
theorem erbteile_summe_hoechstens (n z1 z2 q : Nat) (h : z1 + z2 ≤ q) :
    erbteilCent n z1 q + erbteilCent n z2 q ≤ n := by
  by_cases hq : q = 0
  · have h1 : z1 = 0 := by omega
    have h2 : z2 = 0 := by omega
    subst h1; subst h2; subst hq
    simp [erbteilCent]
  · have hpos : 0 < q := Nat.pos_of_ne_zero hq
    have ha : erbteilCent n z1 q * q ≤ n * z1 := Nat.div_mul_le_self _ _
    have hb : erbteilCent n z2 q * q ≤ n * z2 := Nat.div_mul_le_self _ _
    have hc : (erbteilCent n z1 q + erbteilCent n z2 q) * q ≤ n * q := by
      calc (erbteilCent n z1 q + erbteilCent n z2 q) * q
          = erbteilCent n z1 q * q + erbteilCent n z2 q * q := Nat.add_mul _ _ _
        _ ≤ n * z1 + n * z2 := Nat.add_le_add ha hb
        _ = n * (z1 + z2) := (Nat.mul_add _ _ _).symm
        _ ≤ n * q := Nat.mul_le_mul_left n h
    exact Nat.le_of_mul_le_mul_right hc hpos

/-- Der Weg der Aufhebung der Erbengemeinschaft (RS0012311). -/
inductive Teilungsweg where
  /-- Erbteilungsübereinkommen, das der Einstimmigkeit bedarf. -/
  | uebereinkommen
  /-- Erbteilungsklage. -/
  | klage
  deriving DecidableEq, Repr

/-- RS0012311: Kommt ein Erbteilungsübereinkommen zustande, wenn alle Miterben zustimmen? Dann `uebereinkommen`, sonst die Erbteilungsklage. Ein einziger Widerspruch genügt für die Klage. -/
def teilungsweg (zustimmungen : List Bool) : Teilungsweg :=
  if zustimmungen.all id then .uebereinkommen else .klage

/-- **Befund (RS0012311):** Das Übereinkommen besteht genau bei Einstimmigkeit; jeder Widerspruch führt zur Klage. -/
theorem teilungsweg_gdw (z : List Bool) :
    teilungsweg z = .uebereinkommen ↔ z.all id = true := by
  unfold teilungsweg
  cases h : z.all id <;> simp

/-- **Beispiele (§ 550, jeder Ausgang):** Zwei Miterben zu je einem Drittel von 1000 Cent erhalten 333 Cent und ein Drittel bleibt offen; einstimmig `uebereinkommen`, ein Widerspruch `klage`. -/
theorem beispiele_550 :
    bildenErbengemeinschaft 2 = ja ∧ bildenErbengemeinschaft 1 = offen ∧
    erbteilCent 1000 1 3 = 333 ∧ erbteilCent 1000 3 3 = 1000 ∧ erbteilCent 1000 0 3 = 0 ∧
    teilungsweg [true, true] = .uebereinkommen ∧ teilungsweg [true, false] = .klage ∧ teilungsweg [] = .uebereinkommen := by
  decide

end AustrianLawLean.ABGB.VerlassenschaftRechtsnachfolge
