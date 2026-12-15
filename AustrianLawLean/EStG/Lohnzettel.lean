import AustrianLawLean.Grundlagen.Datum

/-!
# Lohnzettel und Lohnbescheinigung (§§ 84, 84a EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 84 (`NOR40263372`), § 84a (`NOR40230869`).
Das Modul rechnet die Stichtage der Übermittlung (Ende Jänner, Ende Februar, Insolvenz, Quartal, Berichtigung nach zwei Wochen) und zählt auf, wer den Lohnzettel ausstellt und was auf ihm stehen muss. Die Lohnsteuer selbst steht in `Lohnsteuer` und `Sonderzahlungen`; das Lohnkonto, aus dem der Lohnzettel ausgeschrieben wird (§ 84 Abs 3 Satz 1), steht in `LohnkontoEinbehaltung` (§ 76). Die Lohnzettel-Fristen der Pauschbesteuerungen (§ 69) stehen in `LohnsteuerBesondere`.

Zitate:
* **§ 84 EStG 1988:**
  * § 84 Abs 1 Z 1 Satz 1: „Der Arbeitgeber hat seinem Finanzamt oder der Österreichischen Gesundheitskasse ohne besondere Aufforderung die Lohnzettel aller im Kalenderjahr beschäftigten Arbeitnehmer zu übermitteln.“
  * § 84 Abs 1 Z 1 Satz 2: „Bei Auszahlung einer pflegebedingten Geldleistung (Pflegegeld, Pflegezulage, Blindengeld oder Blindenzulage), von Wochengeld und vergleichbaren Bezügen aus der gesetzlichen Sozialversicherung sowie dem Grunde und der Höhe nach gleichartigen Zuwendungen aus Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen ist ein Lohnzettel von der auszahlenden Stelle auszustellen.“
  * § 84 Abs 1 Z 2 Satz 1: „Der Lohnzettel hat alle im amtlichen Formular vorgesehenen für die Erhebung von Abgaben maßgeblichen Daten zu enthalten.“
  * § 84 Abs 1 Z 2 Satz 2: „Die Übermittlung der Lohnzettel hat elektronisch bis Ende Februar des folgenden Kalenderjahres zu erfolgen.“
  * § 84 Abs 1 Z 2 Satz 3: „Ist dem Arbeitgeber bzw. der auszahlenden Stelle die elektronische Übermittlung der Lohnzettel mangels technischer Voraussetzungen unzumutbar, hat die Übermittlung der Lohnzettel auf dem amtlichen Vordruck bis Ende Jänner des folgenden Kalenderjahres zu erfolgen.“
  * § 84 Abs 1 Z 3 Satz 1: „Abweichend vom Übermittlungsstichtag gemäß Z 2 ist ein Lohnzettel bei Eröffnung eines Insolvenzverfahrens über das Vermögen des Arbeitgebers bis zum Ende des zweitfolgenden Monats zu übermitteln.“
  * § 84 Abs 1 Z 3 Satz 2: „In diesem Fall ist ein Lohnzettel bis zum Tag der Eröffnung des Insolvenzverfahrens auszustellen.“
  * § 84 Abs 1 Z 3 Satz 3: „Der Bundesminister für Finanzen wird ermächtigt, im Einvernehmen mit dem für Angelegenheiten des Arbeitsrechts zuständigen Bundesminister durch Verordnung für diesen Lohnzettel zusätzliche Daten, die für die Ermittlung der Ansprüche nach dem Insolvenz-Entgeltsicherungsgesetz erforderlich sind, festzulegen.“
  * § 84 Abs 1 Z 3 Satz 4: „Der Lohnzettel ist vom Finanzamt des Arbeitgebers oder der Österreichischen Gesundheitskasse den Geschäftsstellen der IEF-Service GmbH gemäß § 5 Abs. 1 des Insolvenz-Entgeltsicherungsgesetzes elektronisch zur Verfügung zu stellen.“
  * § 84 Abs 1 Z 4: „Ist eine Zahlung oder Rückzahlung gemäß § 19 Abs. 1 Z 2 einem abgelaufenen Kalenderjahr zuzuordnen, ist abweichend vom Übermittlungsstichtag gemäß Z 2 der Lohnzettel bis zum Ende des Kalendermonats zu übermitteln, das dem Quartal der Zahlung oder Rückzahlung folgt.“
  * § 84 Abs 1 Z 5 Satz 1: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Lohnzettelübermittlung im Einvernehmen mit dem Bundesminister für soziale Sicherheit, Generationen und Konsumentenschutz mit Verordnung festzulegen.“
  * § 84 Abs 1 Z 5 Satz 2: „In der Verordnung kann vorgesehen werden, dass sich der Arbeitgeber einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 84 Abs 2: „Der Arbeitgeber (der Insolvenzverwalter) hat dem Arbeitnehmer in den Fällen des Abs. 1 Z 3 oder über dessen Verlangen für Zwecke der Einkommensteuerveranlagung einen Lohnzettel nach dem amtlichen Vordruck auszustellen.“
  * § 84 Abs 3 Satz 1: „Der Lohnzettel ist auf Grund der Eintragungen im Lohnkonto (§ 76) auszuschreiben.“
  * § 84 Abs 3 Satz 2: „Erfolgen nach Übermittlung eines Lohnzettels Ergänzungen des Lohnkontos, welche die Bemessungsgrundlagen oder die abzuführende Steuer betreffen, ist ein berichtigter Lohnzettel innerhalb von zwei Wochen ab erfolgter Ergänzung an das Finanzamt des Arbeitgebers zu übermitteln.“
  * § 84 Abs 3 Satz 3: „Ein in Folge einer Lohnsteuerprüfung gemäß § 86 erstellter Lohnzettel sowie ein nachträglich übermittelter oder berichtigter Lohnzettel stellt ein rückwirkendes Ereignis im Sinn des § 295a der Bundesabgabenordnung dar.“
  * § 84 Abs 4: „Ein Lohnzettel ist auch für Arbeitnehmer auszuschreiben, bei denen eine Pauschbesteuerung gemäß § 69 vorgenommen wurde, und für beschränkt steuerpflichtige Arbeitnehmer (§ 70).“
  * § 84 Abs 5 Satz 1: „Auf dem Lohnzettel sind“
  * § 84 Abs 5 Strich 1: „die Sozialversicherungsnummer des Arbeitnehmers,“
  * § 84 Abs 5 Strich 2: „die Sozialversicherungsnummer des (Ehe)Partners sowie die Anzahl der Kinder (§ 106 Abs. 1) des Arbeitnehmers, falls der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag berücksichtigt wurde,“
  * § 84 Abs 5 Strich 3: „die Sozialversicherungsnummer des Ehepartners oder eingetragenen Partners des Arbeitnehmers, falls der erhöhte Pensionistenabsetzbetrag berücksichtigt wurde,“
  * § 84 Abs 5 Strich 4: „die Anzahl, Name, Sozialversicherungsnummer und Geburtsdatum der Kinder, für die ein Familienbonus Plus berücksichtigt wurde, sowie die Monate und die Höhe des berücksichtigten Familienbonus Plus,“
  * § 84 Abs 5 Schlussteil Satz 1: „anzuführen.“
  * § 84 Abs 5 Schlussteil Satz 2: „Wurde eine Sozialversicherungsnummer nicht vergeben, ist jeweils das Geburtsdatum anstelle der Sozialversicherungsnummer anzuführen.“
  * § 84 Abs 5 Schlussteil Satz 3: „Auf der für die Finanzverwaltung bestimmten Ausfertigung ist zusätzlich die Steuernummer des Arbeitgebers anzuführen.“
  * § 84 Abs 6: „Dem Arbeitnehmer ist jede Änderung der vom Arbeitgeber vorgenommenen Eintragungen untersagt.“
* **§ 84a EStG 1988:**
  * § 84a Abs 1 Satz 1: „Bei Auszahlungen von Einkünften gemäß § 25 in Verbindung mit § 47 Abs. 1 lit. c hat der Arbeitgeber bis Ende Jänner des Folgejahres eine Lohnbescheinigung zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren auszustellen und an das Finanzamt zu übermitteln.“
  * § 84a Abs 1 Satz 2: „Bei elektronischer Übermittlung hat der Arbeitgeber die Lohnbescheinigung bis Ende Februar des Folgejahres zu übermitteln.“
  * § 84a Abs 2: „Die Lohnbescheinigung hat zumindest folgende für die Erhebung von Abgaben maßgeblichen Daten gemäß dem amtlichen Formular zu enthalten: Name, Wohnsitz, Geburtsdatum, Sozialversicherungsnummer und die Bruttobezüge.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 84 (0 Treffer), § 84a (0 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* § 84 Abs 1 Z 3 Satz 1 spricht vom „Ende des zweitfolgenden Monats“, ohne zu sagen, ab welchem Monat gezählt wird; das Modell zählt ab dem Monat der Eröffnung (`stichtagInsolvenz`). Satz 2 verlangt die Ausstellung „bis zum Tag der Eröffnung“; das Modell führt dafür keinen eigenen Stichtag (der Tag der Eröffnung ist Eingabe).
* § 84 Abs 3 Satz 2: „innerhalb von zwei Wochen ab erfolgter Ergänzung“ sagt nicht, ob der Tag der Ergänzung mitzählt; das Modell zählt ihn nicht mit (14 Tage danach), wie es Fristen nach Wochen sonst tut.
* § 84 Abs 5 Strich 2 knüpft die Sozialversicherungsnummer des (Ehe)Partners und die Kinderanzahl gemeinsam an den Alleinverdiener- oder den Alleinerzieherabsetzbetrag; ob bei Letzterem ein Partner anzugeben ist, sagt der Satz nicht, das Modell folgt dem Wortlaut (beides bei jedem der beiden Absetzbeträge).
* § 84a Abs 1 Satz 1 nennt „Ende Jänner“, Satz 2 bei elektronischer Übermittlung „Ende Februar“; eine Frist für die Unzumutbarkeit der elektronischen Übermittlung (anders als in § 84 Abs 1 Z 2 Satz 3) kennt § 84a nicht: bei nicht elektronischer Übermittlung gilt Ende Jänner.

## Befunde

* **Stichtage (`stichtage_beispiele`, `rechtzeitig_grenze`, `vordruck_frueher`):** Ende Februar ist 2027 der 28., 2028 der 29. Februar; am Stichtag selbst ist die Übermittlung noch rechtzeitig, am Tag danach nicht. Auf dem Vordruck gilt ein Monat früher.
* **Sonderstichtage (`insolvenz_beispiele`, `quartal_beispiele`, `berichtigung_grenze`):** Insolvenz: zweitfolgender Monat, mit Jahreswechsel; Quartal: Ende des Monats nach dem Quartal; Berichtigung: 14 Tage.
* **Wer ausstellt (`aussteller_beispiele`, `lohnzettel_auch_bei_pauschbesteuerung_und_beschraenkter_pflicht`, `ausfertigung_arbeitnehmer_faelle`):** Der Arbeitgeber für den Arbeitslohn, die auszahlende Stelle für Pflegegeld, Wochengeld und Ähnliches; auch Pauschbesteuerte und beschränkt Steuerpflichtige bekommen einen Lohnzettel; dem Arbeitnehmer nur bei Insolvenz oder auf Verlangen, sonst „nicht geregelt“.
* **Angaben (`pflichtangaben_beispiele`, `kennung_beispiele`):** Die Angaben hängen von Absetzbeträgen und vom Empfänger der Ausfertigung ab; ohne Sozialversicherungsnummer das Geburtsdatum.

**Annahmen:**

Beträge enthält das Modul nicht. Ob die elektronische Übermittlung unzumutbar ist, ob ein Absetzbetrag „berücksichtigt“ wurde und ob eine Sozialversicherungsnummer vergeben wurde, sind Tatsachen des Aufrufers. Die Stichtage rechnen ohne Verschiebung bei Wochenenden und Feiertagen (der Text von § 84 und § 84a regelt sie nicht). Die Stichtage gelten für das Kalenderjahr `kj`; für „abgelaufene“ Kalenderjahre vergleiche Abs 1 Z 4.

## Nicht modelliert

* @nicht-modelliert p84/abs1/z2/satz1: Inhalt des amtlichen Formulars, kein Modell der Formularfelder (die Pflichtangaben des Abs 5 stehen in `pflichtangaben`)
* @nicht-modelliert p84/abs1/z3/satz3: Verordnungsermächtigung (zusätzliche Daten für das Insolvenz-Entgeltsicherungsgesetz), keine Rechenregel
* @nicht-modelliert p84/abs1/z3/satz4: Pflicht des Finanzamts oder der Österreichischen Gesundheitskasse zur Weitergabe an die IEF-Service GmbH, keine Frist und keine Zahl
* @nicht-modelliert p84/abs1/z5: Verordnungsermächtigung für Inhalt und Verfahren der elektronischen Übermittlung, keine Rechenregel
* @nicht-modelliert p84/abs3/satz1: Verweis: der Lohnzettel wird aus dem Lohnkonto (§ 76) ausgeschrieben; das Lohnkonto steht in `LohnkontoEinbehaltung`
* @nicht-modelliert p84/abs3/satz3: Rechtsfolge nach der Bundesabgabenordnung (rückwirkendes Ereignis, § 295a BAO), die nicht Teil des Modells ist
* @nicht-modelliert p84/abs6: Verbot für den Arbeitnehmer, Eintragungen des Arbeitgebers zu ändern; ohne Zahl, Frist oder Ausnahme


Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Lohnzettel

open AustrianLawLean.Grundlagen (Datum)

/-! ## Stichtage -/

/-- Das Ende (letzter Tag) des Kalendermonats `m` (1 bis 12) im Jahr `j`. -/
def monatsende (j m : Nat) : Datum := ⟨j, m, Datum.tageImMonat j m⟩

/-- Das Ende des `n`-ten Kalendermonats nach dem Monat von `d` (mit Jahreswechsel). -/
def monatsendeNach (d : Datum) (n : Nat) : Datum :=
  monatsende (d.jahr + (d.monat - 1 + n) / 12) ((d.monat - 1 + n) % 12 + 1)

/-- Wie ein Lohnzettel übermittelt wird. -/
inductive Uebermittlung where
  /-- Elektronisch (Regelfall). -/
  | elektronisch
  /-- Auf dem amtlichen Vordruck, weil die elektronische Übermittlung mangels technischer
      Voraussetzungen unzumutbar ist (ob sie unzumutbar ist, ist hier Tatsache des Aufrufers). -/
  | amtlicherVordruck
  deriving DecidableEq, Repr

/-- Der Stichtag der Übermittlung für das Kalenderjahr `kj`: elektronisch Ende Februar, auf dem Vordruck
    Ende Jänner des folgenden Kalenderjahres (§ 84a Abs 1 sagt für die Lohnbescheinigung dasselbe:
    Ende Jänner, bei elektronischer Übermittlung Ende Februar).
    @key p84/abs1/z2/satz2, p84/abs1/z2/satz3, p84a/abs1/satz1, p84a/abs1/satz2 -/
def stichtag (art : Uebermittlung) (kj : Nat) : Datum :=
  match art with
  | .elektronisch => monatsende (kj + 1) 2
  | .amtlicherVordruck => monatsende (kj + 1) 1

/-- Der Lohnzettel (die Lohnbescheinigung) ist rechtzeitig, wenn er spätestens am Stichtag übermittelt wird. -/
def rechtzeitig (stichtag uebermittelt : Datum) : Bool := Datum.le uebermittelt stichtag

/-- Bei Eröffnung eines Insolvenzverfahrens über das Vermögen des Arbeitgebers: Übermittlung bis zum Ende
    des zweitfolgenden Monats nach dem Monat der Eröffnung, ausgestellt wird er bis zum Tag der Eröffnung
    (`eroeffnung` ist dieser Tag; er ist der letzte Tag der Ausstellung).
    @key p84/abs1/z3/satz1, p84/abs1/z3/satz2 -/
def stichtagInsolvenz (eroeffnung : Datum) : Datum := monatsendeNach eroeffnung 2

/-- Ist eine Zahlung oder Rückzahlung (§ 19 Abs 1 Z 2) einem abgelaufenen Kalenderjahr zuzuordnen: Stichtag
    ist das Ende des Kalendermonats, der auf das Quartal der Zahlung folgt.
    @key p84/abs1/z4 -/
def stichtagQuartal (zahlung : Datum) : Datum :=
  monatsendeNach ⟨zahlung.jahr, 3 * ((zahlung.monat - 1) / 3 + 1), 1⟩ 1

/-- Der berichtigte Lohnzettel ist innerhalb von zwei Wochen ab der Ergänzung des Lohnkontos zu übermitteln
    (der Tag der Ergänzung zählt nicht mit; so rechnet das Modell Fristen nach Wochen, der Text sagt es nicht).
    @key p84/abs3/satz2 -/
def stichtagBerichtigung (ergaenzung : Datum) : Datum := Datum.plusTage ergaenzung 14

/-! ## Wer einen Lohnzettel ausstellt -/

/-- Die Art der Auszahlung. -/
inductive Bezugsart where
  /-- Arbeitslohn aus einem Dienstverhältnis. -/
  | arbeitslohn
  /-- Pflegebedingte Geldleistung (Pflegegeld, Pflegezulage, Blindengeld, Blindenzulage). -/
  | pflegebedingteGeldleistung
  /-- Wochengeld und vergleichbare Bezüge aus der gesetzlichen Sozialversicherung. -/
  | wochengeld
  /-- Dem Grunde und der Höhe nach gleichartige Zuwendungen aus Versorgungs- und
      Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen. -/
  | kammerZuwendung
  deriving DecidableEq, Repr

/-- Wer den Lohnzettel ausstellt. -/
inductive Aussteller where
  | arbeitgeber
  | auszahlendeStelle
  deriving DecidableEq, Repr

/-- Der Arbeitgeber übermittelt die Lohnzettel aller im Kalenderjahr beschäftigten Arbeitnehmer, bei den
    übrigen genannten Bezügen die auszahlende Stelle.
    @key p84/abs1/z1/satz1, p84/abs1/z1/satz2 -/
def aussteller : Bezugsart → Aussteller
  | .arbeitslohn => .arbeitgeber
  | _ => .auszahlendeStelle

/-- Ein Lohnzettel ist auch auszuschreiben, wenn eine Pauschbesteuerung nach § 69 vorgenommen wurde oder
    der Arbeitnehmer beschränkt steuerpflichtig ist (§ 70). Ob ohne diese Umstände einer auszustellen ist,
    entscheidet der Fall des Abs 1 (`imKalenderjahrBeschaeftigt`).
    @key p84/abs4 -/
def lohnzettelAuszustellen (imKalenderjahrBeschaeftigt pauschbesteuert beschraenktSteuerpflichtig : Bool) : Bool :=
  imKalenderjahrBeschaeftigt || pauschbesteuert || beschraenktSteuerpflichtig

/-- Der Lohnzettel für den Arbeitnehmer. -/
inductive Ausfertigung where
  | pflicht
  /-- Der Text sagt nichts: weder Pflicht noch Verbot. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Arbeitgeber (Insolvenzverwalter) stellt dem Arbeitnehmer einen Lohnzettel aus, wenn ein Fall des
    Abs 1 Z 3 (Insolvenz) vorliegt oder der Arbeitnehmer es für die Einkommensteuerveranlagung verlangt.
    Sonst sagt der Text nichts.
    @key p84/abs2 -/
def ausfertigungArbeitnehmer (insolvenzfall verlangt : Bool) : Ausfertigung :=
  if insolvenzfall || verlangt then .pflicht else .nichtGeregelt

/-! ## Angaben auf dem Lohnzettel -/

/-- Wie ein Mensch auf dem Lohnzettel gekennzeichnet wird. -/
inductive Kennung where
  | sozialversicherungsnummer
  | geburtsdatum
  deriving DecidableEq, Repr

/-- Wurde keine Sozialversicherungsnummer vergeben, steht jeweils das Geburtsdatum an ihrer Stelle.
    @key p84/abs5/s1/satz2 -/
def kennung (svNummerVergeben : Bool) : Kennung :=
  if svNummerVergeben then .sozialversicherungsnummer else .geburtsdatum

/-- Die Pflichtangaben des Abs 5, soweit sie von Umständen abhängen. -/
inductive Angabe where
  | arbeitnehmer
  | partnerUndKinderanzahl
  | partnerErhoehterPensionistenabsetzbetrag
  | familienbonusKinder
  | familienbonusMonateUndHoehe
  | steuernummerArbeitgeber
  deriving DecidableEq, Repr

/-- Die Umstände, von denen die Angaben abhängen. -/
structure Fall where
  /-- Der Alleinverdiener- oder der Alleinerzieherabsetzbetrag wurde berücksichtigt. -/
  alleinverdienerOderAlleinerzieher : Bool
  /-- Der erhöhte Pensionistenabsetzbetrag wurde berücksichtigt. -/
  erhoehterPensionistenabsetzbetrag : Bool
  /-- Ein Familienbonus Plus wurde berücksichtigt. -/
  familienbonus : Bool
  /-- Die Ausfertigung ist für die Finanzverwaltung bestimmt. -/
  fuerFinanzverwaltung : Bool

/-- Die Angaben, die auf dem Lohnzettel stehen müssen.
    @key p84/abs5/satz1, p84/abs5/strich1, p84/abs5/strich2, p84/abs5/strich3, p84/abs5/strich4, p84/abs5/s1/satz1, p84/abs5/s1/satz3 -/
def pflichtangaben (f : Fall) : List Angabe :=
  [.arbeitnehmer]
  ++ (if f.alleinverdienerOderAlleinerzieher then [.partnerUndKinderanzahl] else [])
  ++ (if f.erhoehterPensionistenabsetzbetrag then [.partnerErhoehterPensionistenabsetzbetrag] else [])
  ++ (if f.familienbonus then [.familienbonusKinder, .familienbonusMonateUndHoehe] else [])
  ++ (if f.fuerFinanzverwaltung then [.steuernummerArbeitgeber] else [])

/-- Die Mindestangaben der Lohnbescheinigung nach § 84a Abs 2. -/
inductive Mindestangabe where
  | name
  | wohnsitz
  | geburtsdatum
  | sozialversicherungsnummer
  | bruttobezuege
  deriving DecidableEq, Repr

/-- Die Lohnbescheinigung enthält zumindest diese Angaben (daneben die weiteren Daten des amtlichen
    Formulars, die der Text nicht aufzählt).
    @key p84a/abs2 -/
def lohnbescheinigungMindestangaben : List Mindestangabe :=
  [.name, .wohnsitz, .geburtsdatum, .sozialversicherungsnummer, .bruttobezuege]

/-! ## Sätze -/

/-- Die Lohnbescheinigung nennt genau fünf Mindestangaben, anders als der Lohnzettel auch das
    Geburtsdatum und den Wohnsitz stets (nicht nur ersatzweise für die Sozialversicherungsnummer). -/
theorem lohnbescheinigung_fuenf_angaben :
    lohnbescheinigungMindestangaben.length = 5 ∧ Mindestangabe.geburtsdatum ∈ lohnbescheinigungMindestangaben ∧
    Mindestangabe.sozialversicherungsnummer ∈ lohnbescheinigungMindestangaben := by decide

/-- Grenzfälle der Stichtage: Ende Februar 2027 (kein Schaltjahr) und 2028 (Schaltjahr), Ende Jänner. -/
theorem stichtage_beispiele :
    stichtag .elektronisch 2026 = ⟨2027, 2, 28⟩ ∧ stichtag .elektronisch 2027 = ⟨2028, 2, 29⟩ ∧
    stichtag .amtlicherVordruck 2026 = ⟨2027, 1, 31⟩ := by decide

/-- Beidseitig: am Stichtag noch rechtzeitig, am Tag danach nicht. -/
theorem rechtzeitig_grenze :
    rechtzeitig (stichtag .elektronisch 2026) ⟨2027, 2, 28⟩ = true ∧
    rechtzeitig (stichtag .elektronisch 2026) ⟨2027, 3, 1⟩ = false := by decide

/-- Der Vordruck hat den früheren Stichtag: eine Übermittlung am 15. Februar ist auf dem Vordruck zu spät,
    elektronisch rechtzeitig. -/
theorem vordruck_frueher :
    rechtzeitig (stichtag .amtlicherVordruck 2026) ⟨2027, 2, 15⟩ = false ∧
    rechtzeitig (stichtag .elektronisch 2026) ⟨2027, 2, 15⟩ = true := by decide

/-- Insolvenz: Eröffnung im November 2026: Ende Jänner 2027; im Dezember: Ende Februar 2027; im Jänner 2027
    (kein Jahreswechsel): Ende März. -/
theorem insolvenz_beispiele :
    stichtagInsolvenz ⟨2026, 11, 15⟩ = ⟨2027, 1, 31⟩ ∧ stichtagInsolvenz ⟨2026, 12, 15⟩ = ⟨2027, 2, 28⟩ ∧
    stichtagInsolvenz ⟨2027, 1, 31⟩ = ⟨2027, 3, 31⟩ ∧ stichtagInsolvenz ⟨2026, 10, 1⟩ = ⟨2026, 12, 31⟩ := by
  decide

/-- Quartal: Zahlung am 30. 9. (Ende des 3. Quartals): Ende Oktober; am 1. 10. (4. Quartal): Ende Jänner
    des Folgejahres; am 1. 1. (1. Quartal): Ende April. -/
theorem quartal_beispiele :
    stichtagQuartal ⟨2026, 9, 30⟩ = ⟨2026, 10, 31⟩ ∧ stichtagQuartal ⟨2026, 10, 1⟩ = ⟨2027, 1, 31⟩ ∧
    stichtagQuartal ⟨2026, 12, 31⟩ = ⟨2027, 1, 31⟩ ∧ stichtagQuartal ⟨2026, 1, 1⟩ = ⟨2026, 4, 30⟩ ∧
    stichtagQuartal ⟨2026, 4, 1⟩ = ⟨2026, 7, 31⟩ := by decide

/-- Berichtigung: Ergänzung am 1. 3. 2027: der berichtigte Lohnzettel ist bis 15. 3. 2027 zu übermitteln
    (14 Tage), am 16. 3. wäre er zu spät. -/
theorem berichtigung_grenze :
    stichtagBerichtigung ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    rechtzeitig (stichtagBerichtigung ⟨2027, 3, 1⟩) ⟨2027, 3, 15⟩ = true ∧
    rechtzeitig (stichtagBerichtigung ⟨2027, 3, 1⟩) ⟨2027, 3, 16⟩ = false := by decide +kernel

/-- Arbeitslohn: der Arbeitgeber; die anderen genannten Bezüge: die auszahlende Stelle. -/
theorem aussteller_beispiele :
    aussteller .arbeitslohn = .arbeitgeber ∧ aussteller .pflegebedingteGeldleistung = .auszahlendeStelle ∧
    aussteller .wochengeld = .auszahlendeStelle ∧ aussteller .kammerZuwendung = .auszahlendeStelle := by decide

/-- Pauschbesteuerung oder beschränkte Steuerpflicht verlangt den Lohnzettel auch ohne Beschäftigung im
    Sinne des Abs 1; ohne alle drei Umstände entsteht keine Pflicht aus Abs 4 (und Abs 1 Z 1 greift nicht). -/
theorem lohnzettel_auch_bei_pauschbesteuerung_und_beschraenkter_pflicht :
    lohnzettelAuszustellen false true false = true ∧ lohnzettelAuszustellen false false true = true ∧
    lohnzettelAuszustellen true false false = true ∧ lohnzettelAuszustellen false false false = false := by
  decide

/-- Abs 2: Insolvenz oder Verlangen: Pflicht; sonst nicht geregelt (nicht „keine Pflicht“ als Verbot). -/
theorem ausfertigung_arbeitnehmer_faelle :
    ausfertigungArbeitnehmer true false = .pflicht ∧ ausfertigungArbeitnehmer false true = .pflicht ∧
    ausfertigungArbeitnehmer false false = .nichtGeregelt := by decide

/-- Ohne vergebene Sozialversicherungsnummer: das Geburtsdatum. -/
theorem kennung_beispiele :
    kennung true = .sozialversicherungsnummer ∧ kennung false = .geburtsdatum := by decide

/-- Ohne besondere Umstände steht nur der Arbeitnehmer auf dem Lohnzettel; alle Umstände zusammen ergeben
    alle sechs Angaben. -/
theorem pflichtangaben_beispiele :
    pflichtangaben ⟨false, false, false, false⟩ = [.arbeitnehmer] ∧
    pflichtangaben ⟨true, true, true, true⟩ =
      [.arbeitnehmer, .partnerUndKinderanzahl, .partnerErhoehterPensionistenabsetzbetrag, .familienbonusKinder,
       .familienbonusMonateUndHoehe, .steuernummerArbeitgeber] ∧
    pflichtangaben ⟨false, false, false, true⟩ = [.arbeitnehmer, .steuernummerArbeitgeber] ∧
    pflichtangaben ⟨false, false, true, false⟩ = [.arbeitnehmer, .familienbonusKinder, .familienbonusMonateUndHoehe] ∧
    pflichtangaben ⟨true, false, false, false⟩ = [.arbeitnehmer, .partnerUndKinderanzahl] ∧
    pflichtangaben ⟨false, true, false, false⟩ = [.arbeitnehmer, .partnerErhoehterPensionistenabsetzbetrag] := by
  decide

/-- Alle fünf Mindestangaben der Lohnbescheinigung stehen in der Liste. -/
theorem lohnbescheinigung_alle_angaben :
    Mindestangabe.name ∈ lohnbescheinigungMindestangaben ∧ Mindestangabe.wohnsitz ∈ lohnbescheinigungMindestangaben ∧
    Mindestangabe.geburtsdatum ∈ lohnbescheinigungMindestangaben ∧
    Mindestangabe.sozialversicherungsnummer ∈ lohnbescheinigungMindestangaben ∧
    Mindestangabe.bruttobezuege ∈ lohnbescheinigungMindestangaben := by decide

end AustrianLawLean.EStG.Lohnzettel
