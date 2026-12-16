import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstverhältnis, Lohnsteuerabzug und Barzahlungsverbot am Bau (§§ 47, 48 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 47 (`NOR40230861`), § 48 (`NOR40174046`).

§ 47 bestimmt, wer Arbeitnehmer und Arbeitgeber ist, wann ein Dienstverhältnis vorliegt und wann die Einkommensteuer durch Abzug vom Arbeitslohn (Lohnsteuer) erhoben wird; § 48 verbietet in der Bauwirtschaft die Barzahlung von Arbeitslohn, wenn der Arbeitnehmer ein Girokonto hat oder darauf Anspruch hat. Der Lohnsteuerabzug selbst (Tarif, Bemessung) steht in `EStG.Lohnsteuer`. Das Modul rechnet die Voraussetzungen des Dienstverhältnisses als Wertung (ja, nein, offen) und die Abzugsart nach.

Zitate:
* **§ 47 EStG 1988:**
  * § 47 Abs 1 Satz 1: „Arbeitnehmer ist eine natürliche Person, die Einkünfte aus nichtselbständiger Arbeit bezieht.“
  * § 47 Abs 1 Satz 2: „Arbeitgeber ist, wer Arbeitslohn im Sinne des § 25 auszahlt.“
  * § 47 Abs 1 Satz 3: „Besteht im Inland eine Betriebsstätte (§ 81) des Arbeitgebers, wird bei Einkünften aus nichtselbständiger Arbeit (§ 25) die Einkommensteuer durch Abzug vom Arbeitslohn erhoben (Lohnsteuer).“
  * § 47 Abs 1 Satz 4: „Besteht im Inland keine Betriebsstätte (§ 81) des Arbeitgebers gilt Folgendes:“
  * § 47 Abs 1 lit a: „für Bezüge und Vorteile aus ausländischen Einrichtungen im Sinne des § 5 Z 4 des Pensionskassengesetzes (§ 25) ist die Einkommensteuer durch Abzug vom Arbeitslohn (Lohnsteuer) zu erheben.“
  * § 47 Abs 1 lit b Satz 1: „für Einkünfte aus nichtselbständiger Arbeit (§ 25) kann die Einkommensteuer durch Abzug vom Arbeitslohn (Lohnsteuer) erhoben werden.“
  * § 47 Abs 1 lit b Satz 2: „Wenn die Abfuhr der Lohnsteuer erfolgt, sind die Einkünfte wie lohnsteuerpflichtige Einkünfte zu behandeln und der Arbeitgeber hat die Pflichten gemäß § 76 bis § 79, § 84 und § 87 wahrzunehmen;“
  * § 47 Abs 1 lit c Satz 1: „für Einkünfte aus nichtselbständiger Arbeit (§ 25) von unbeschränkt steuerpflichtigen Arbeitnehmern, die ihren Mittelpunkt der Tätigkeit für mehr als sechs Monate im Kalenderjahr in Österreich haben, hat der Arbeitgeber dem Finanzamt eine Lohnbescheinigung gemäß § 84a zu übermitteln, außer es kommt lit. b zur Anwendung.“
  * § 47 Abs 2 Satz 1: „Ein Dienstverhältnis liegt vor, wenn der Arbeitnehmer dem Arbeitgeber seine Arbeitskraft schuldet.“
  * § 47 Abs 2 Satz 2: „Dies ist der Fall, wenn die tätige Person in der Betätigung ihres geschäftlichen Willens unter der Leitung des Arbeitgebers steht oder im geschäftlichen Organismus des Arbeitgebers dessen Weisungen zu folgen verpflichtet ist.“
  * § 47 Abs 2 Satz 3: „Ein Dienstverhältnis ist weiters dann anzunehmen, wenn bei einer Person, die an einer Kapitalgesellschaft nicht wesentlich im Sinne des § 22 Z 2 beteiligt ist, die Voraussetzungen des § 25 Abs. 1 Z 1 lit. b vorliegen.“
  * § 47 Abs 2 Satz 4: „Ein Dienstverhältnis ist weiters bei Personen anzunehmen, die Bezüge gemäß § 25 Abs. 1 Z 4 und 5 beziehen.“
  * § 47 Abs 3 Satz 1: „Werden Pensionen aus der gesetzlichen Sozialversicherung sowie Bezüge oder Vorteile aus einem früheren Dienstverhältnis im Sinne des § 25 Abs. 1 Z 1 bis 4 gemeinsam mit anderen gesetzlichen Pensionen oder Bezügen und Vorteilen aus einem früheren Dienstverhältnis ausgezahlt, dann sind die Pflichten des Arbeitgebers hinsichtlich des Steuerabzugs vom Arbeitslohn für die gemeinsam ausgezahlten Beträge ausschließlich von der auszahlenden Stelle wahrzunehmen.“
  * § 47 Abs 3 Satz 2: „Über die ausgezahlten Bezüge ist ein einheitlicher Lohnzettel auszustellen.“
  * § 47 Abs 4 Satz 1: „Der Bundesminister für Finanzen kann anordnen, dass bei getrennter Auszahlung von zwei oder mehreren Pensionen aus der gesetzlichen Sozialversicherung, gleichartigen Bezügen aus Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen, von inländischen Pensionskassen, von Bezügen aus betrieblichen Kollektivversicherungen im Sinne des § 93 des VAG 2016, von Bezügen oder Vorteilen aus einem früheren Dienstverhältnis bei Körperschaften öffentlichen Rechts im Sinne des § 25 Abs. 1 Z 1 bis 4 sowie von Bezügen aus einer gesetzlichen Unfallversorgung und dem Grunde und der Höhe nach gleichartigen Bezügen aus Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen eine der auszahlenden Stellen die gemeinsame Versteuerung dieser Bezüge vornimmt.“
  * § 47 Abs 4 Satz 2: „In diesem Fall hat die die gemeinsame Versteuerung durchführende auszahlende Stelle einen einheitlichen Lohnzettel auszustellen.“
  * § 47 Abs 5 Satz 1: „Werden Bezüge oder Vorteile aus einem früheren Dienstverhältnis neben einer Pension aus der gesetzlichen Sozialversicherung ausbezahlt, so kann der Sozialversicherungsträger eine gemeinsame Versteuerung dieser Bezüge vornehmen.“
  * § 47 Abs 5 Satz 2: „In diesem Fall hat der Sozialversicherungsträger einen einheitlichen Lohnzettel auszustellen.“
* **§ 48 EStG 1988:**
  * § 48: „Geldzahlungen von Arbeitslohn gemäß § 25 Abs. 1 Z 1 lit. a an zur Erbringung von Bauleistungen nach § 19 Abs. 1a UStG 1994 beschäftigte Arbeitnehmer dürfen nicht in bar geleistet oder entgegengenommen werden, wenn der Arbeitnehmer über ein bei einem Kreditinstitut geführtes Girokonto verfügt oder einen Rechtsanspruch auf ein solches hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 47 (0 Treffer), § 48 (0 Treffer). 0 Treffer heißt nur, dass das RIS unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung.

## Befunde

* Ob ein Dienstverhältnis vorliegt, hängt an zwei unbestimmten Merkmalen (Leitung des Arbeitgebers, Weisungsbindung im Organismus); sind beide offen, bleibt das Ergebnis offen, genügt eines mit „ja“, ist es „ja“ (`dienstverhaeltnis_beispiele`).
* Ohne inländische Betriebsstätte ist der Lohnsteuerabzug bei Bezügen aus ausländischen Pensionskassen Pflicht, sonst nur möglich (`lohnsteuerabzug_beispiele`).

**Annahmen:** Der Mittelpunkt der Tätigkeit in Österreich „für mehr als sechs Monate im Kalenderjahr“ ist in vollen Monaten gerechnet (mehr als 6 Monate); eine tagegenaue Rechnung ist nicht modelliert. Die Merkmale der Weisungsbindung, der wesentlichen Beteiligung (§ 22 Z 2), der Voraussetzungen des § 25 Abs 1 Z 1 lit b und der Bauleistung sind Eingaben als Wertung.

## Nicht modelliert

* @nicht-modelliert p47/abs1/satz1: Begriffsbestimmung Arbeitnehmer („natürliche Person, die Einkünfte aus nichtselbständiger Arbeit bezieht“): bloße Definition, die als Eingabe in `dienstverhaeltnis` steht; keine eigene Rechenregel.
* @nicht-modelliert p47/abs1/satz2: Begriffsbestimmung Arbeitgeber („wer Arbeitslohn im Sinne des § 25 auszahlt“): bloße Definition ohne eigene Rechenregel.
* @nicht-modelliert p47/abs1/litc/satz2: Anmerkung: lit d außer Kraft getreten, kein Normtext.
* @nicht-modelliert p47/abs3: Bei gemeinsamer Auszahlung mehrerer Pensionen oder Bezüge nimmt allein die auszahlende Stelle die Pflichten des Arbeitgebers wahr; einheitlicher Lohnzettel: Zuständigkeits- und Formvorschrift ohne Rechenregel.
* @nicht-modelliert p47/abs4: Ermächtigung des Bundesministers für Finanzen, bei getrennter Auszahlung eine gemeinsame Versteuerung anzuordnen: Anordnungsbefugnis („kann“), kein Rechenschritt.
* @nicht-modelliert p47/abs5: Der Sozialversicherungsträger kann Bezüge aus früherem Dienstverhältnis gemeinsam mit der Pension versteuern: Kannvorschrift der Zuständigkeit ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47, 48 EStG 1988 | `dienstverhaeltnis_beispiele`, `lohnsteuerabzug_beispiele`, `barzahlung_beispiele`

namespace AustrianLawLean.EStG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 47: Dienstverhältnis und Lohnsteuerabzug -/

/-- § 47 Abs 2 Satz 1 und 2: Ein Dienstverhältnis liegt vor, wenn der Arbeitnehmer dem Arbeitgeber seine
    Arbeitskraft schuldet; das ist der Fall, wenn die tätige Person in der Betätigung ihres
    geschäftlichen Willens unter der Leitung des Arbeitgebers steht „oder“ im geschäftlichen Organismus
    des Arbeitgebers dessen Weisungen zu folgen verpflichtet ist. Beide Merkmale sind unbestimmt und
    daher Wertungen.
    @key p47/abs2/satz1, p47/abs2/satz2 -/
def arbeitskraftGeschuldet (unterLeitung weisungsgebunden : Wertung) : Wertung :=
  Wertung.oder unterLeitung weisungsgebunden

/-- § 47 Abs 2 Satz 3: Bei einer Person, die an einer Kapitalgesellschaft nicht wesentlich im Sinn des
    § 22 Z 2 beteiligt ist, ist weiters ein Dienstverhältnis anzunehmen, wenn die Voraussetzungen des
    § 25 Abs 1 Z 1 lit b vorliegen.
    @key p47/abs2/satz3 -/
def nichtWesentlichBeteiligt (wesentlichBeteiligt voraussetzungenLitB : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht wesentlichBeteiligt) voraussetzungenLitB

/-- § 47 Abs 2: Dienstverhältnis insgesamt: Arbeitskraft geschuldet (Satz 1 und 2), die nicht wesentlich
    beteiligte Person (Satz 3) oder Bezüge nach § 25 Abs 1 Z 4 und 5 (Satz 4).
    @key p47/abs2/satz4 -/
def dienstverhaeltnis (arbeitskraft nichtWesentlichBeteiligtLitB bezuegeZ4Z5 : Wertung) : Wertung :=
  Wertung.oder arbeitskraft (Wertung.oder nichtWesentlichBeteiligtLitB bezuegeZ4Z5)

/-- Ein Merkmal der Weisungsbindung genügt; sind beide Merkmale offen, bleibt es offen. -/
theorem dienstverhaeltnis_beispiele :
    dienstverhaeltnis (arbeitskraftGeschuldet .ja .nein) .nein .nein = .ja ∧
    dienstverhaeltnis (arbeitskraftGeschuldet .nein .ja) .nein .nein = .ja ∧
    dienstverhaeltnis (arbeitskraftGeschuldet .nein .nein) .nein .nein = .nein ∧
    dienstverhaeltnis (arbeitskraftGeschuldet .offen .nein) .nein .nein = .offen ∧
    dienstverhaeltnis (arbeitskraftGeschuldet .nein .nein) (nichtWesentlichBeteiligt .nein .ja) .nein = .ja ∧
    dienstverhaeltnis (arbeitskraftGeschuldet .nein .nein) (nichtWesentlichBeteiligt .ja .ja) .nein = .nein ∧
    dienstverhaeltnis (arbeitskraftGeschuldet .nein .nein) .nein .ja = .ja := by
  decide

/-- Wie die Lohnsteuer erhoben wird (Abs 1 Satz 3 und 4). -/
inductive Lohnsteuerabzug where
  /-- Die Einkommensteuer wird durch Abzug vom Arbeitslohn erhoben (Betriebsstätte im Inland oder
      Bezüge aus einer ausländischen Pensionskasse). -/
  | pflicht
  /-- Ohne inländische Betriebsstätte „kann“ der Abzug erfolgen (lit b). -/
  | wahlrecht
  deriving DecidableEq, Repr

/-- § 47 Abs 1: Mit einer inländischen Betriebsstätte des Arbeitgebers wird die Einkommensteuer „durch
    Abzug vom Arbeitslohn erhoben“ (Satz 3). Ohne inländische Betriebsstätte (Satz 4) ist der Abzug
    für Bezüge aus ausländischen Einrichtungen im Sinn des § 5 Z 4 PKG zu erheben (lit a), sonst
    kann er erhoben werden (lit b).
    @key p47/abs1/satz3, p47/abs1/satz4, p47/abs1/lita, p47/abs1/litb/satz1 -/
def lohnsteuerabzug (betriebsstaetteInland auslaendischePensionskasse : Bool) : Lohnsteuerabzug :=
  if betriebsstaetteInland || auslaendischePensionskasse then .pflicht else .wahlrecht

/-- Abs 1 lit b Satz 2: Erfolgt die Abfuhr, sind die Einkünfte wie lohnsteuerpflichtige zu behandeln und
    der Arbeitgeber hat die Pflichten nach §§ 76 bis 79, 84 und 87 wahrzunehmen. Bei Pflicht zum
    Abzug gelten diese Pflichten ohnehin.
    @key p47/abs1/litb/satz2 -/
def lohnsteuerPflichtenGelten (abzug : Lohnsteuerabzug) (abfuhrErfolgt : Bool) : Bool :=
  match abzug with
  | .pflicht => true
  | .wahlrecht => abfuhrErfolgt

/-- Abs 1 lit c: Ein Arbeitgeber ohne inländische Betriebsstätte muss für unbeschränkt Steuerpflichtige,
    deren Mittelpunkt der Tätigkeit für mehr als sechs Monate im Kalenderjahr in Österreich liegt, dem
    Finanzamt eine Lohnbescheinigung nach § 84a übermitteln, „außer es kommt lit. b zur Anwendung“
    (also der Lohnsteuerabzug erfolgt). Der Zeitraum ist in vollen Monaten (mehr als sechs) gerechnet.
    @key p47/abs1/litc/satz1 -/
def lohnbescheinigungPflicht (betriebsstaetteInland unbeschraenktSteuerpflichtig : Bool)
    (monateMittelpunktInOesterreich : Nat) (abfuhrNachLitB : Bool) : Bool :=
  !betriebsstaetteInland && unbeschraenktSteuerpflichtig && 6 < monateMittelpunktInOesterreich &&
    !abfuhrNachLitB

theorem lohnsteuerabzug_beispiele :
    lohnsteuerabzug true false = .pflicht ∧ lohnsteuerabzug false true = .pflicht ∧
    lohnsteuerabzug false false = .wahlrecht ∧
    lohnsteuerPflichtenGelten .wahlrecht true = true ∧ lohnsteuerPflichtenGelten .wahlrecht false = false ∧
    lohnsteuerPflichtenGelten .pflicht false = true ∧
    lohnbescheinigungPflicht false true 7 false = true ∧ lohnbescheinigungPflicht false true 6 false = false ∧
    lohnbescheinigungPflicht false true 12 true = false ∧ lohnbescheinigungPflicht true true 12 false = false ∧
    lohnbescheinigungPflicht false false 12 false = false := by
  decide

/-! ## § 48: Barzahlungsverbot in der Bauwirtschaft -/

/-- § 48: Geldzahlungen von Arbeitslohn nach § 25 Abs 1 Z 1 lit a an zur Erbringung von Bauleistungen nach
    § 19 Abs 1a UStG 1994 beschäftigte Arbeitnehmer dürfen nicht in bar geleistet oder entgegengenommen
    werden, wenn der Arbeitnehmer über ein bei einem Kreditinstitut geführtes Girokonto verfügt oder einen
    Rechtsanspruch auf ein solches hat. Ob eine Bauleistung vorliegt, ist eine Wertung.
    @key p48/t1 -/
def barzahlungVerboten (bauleistung : Wertung) (arbeitslohnZ1LitA girokonto rechtsanspruchAufGirokonto : Bool) :
    Wertung :=
  Wertung.und (Wertung.ofBool (arbeitslohnZ1LitA && (girokonto || rechtsanspruchAufGirokonto))) bauleistung

theorem barzahlung_beispiele :
    barzahlungVerboten .ja true true false = .ja ∧ barzahlungVerboten .ja true false true = .ja ∧
    barzahlungVerboten .ja true false false = .nein ∧ barzahlungVerboten .nein true true true = .nein ∧
    barzahlungVerboten .ja false true true = .nein ∧ barzahlungVerboten .offen true true false = .offen := by
  decide

end AustrianLawLean.EStG.Dienstverhaeltnis
