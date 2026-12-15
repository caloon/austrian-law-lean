/-!
# Angaben auf Geschäftsbriefen und Bestellscheinen (§ 14 UGB)

Fassung: RIS, geltende Fassung am 15. Dezember 2026 (abgefragt mit `ris.py "Unternehmensgesetzbuch" § 14`),
CC BY 4.0. UGB § 14 (`NOR40263725`, „Geschäftspapiere und Bestellscheine“).

Zitate:
* **§ 14 Abs 1 UGB:** „In das Firmenbuch eingetragene Unternehmer haben auf allen Geschäftsbriefen und
  Bestellscheinen, die auf Papier oder in sonstiger Weise an einen bestimmten Empfänger gerichtet sind,
  sowie auf ihren Webseiten die Firma, die Rechtsform, den Sitz und die Firmenbuchnummer des
  Unternehmers, gegebenenfalls den Hinweis, dass sich der Unternehmer in Liquidation befindet, sowie das
  Firmenbuchgericht anzugeben. Bei einer offenen Gesellschaft oder Kommanditgesellschaft, bei der kein
  unbeschränkt haftender Gesellschafter eine natürliche Person ist, sind diese Angaben auf den
  Geschäftsbriefen, Bestellscheinen und Webseiten der Gesellschaft auch über die unbeschränkt haftenden
  Gesellschafter zu machen. Einzelunternehmer haben auch ihren Namen anzugeben, wenn er sich von der
  Firma unterscheidet.“
* **§ 14 Abs 2 UGB:** „Werden bei einer Kapitalgesellschaft auf Geschäftsbriefen, Bestellscheinen und
  Webseiten Angaben über das Kapital der Gesellschaft gemacht, so müssen in jedem Fall das Grund- und
  Stammkapital sowie bei der Aktiengesellschaft, wenn auf die Aktien der Ausgabebetrag nicht vollständig,
  bei der Gesellschaft mit beschränkter Haftung, wenn nicht alle in Geld zu leistenden Einlagen
  eingezahlt sind, der Gesamtbetrag der ausstehenden Einlagen angegeben werden.“
* **§ 14 Abs 3 UGB:** „Auf Geschäftsbriefen, Bestellscheinen und Webseiten, die von einer inländischen
  Zweigniederlassung eines Unternehmers mit ausländischer Hauptniederlassung oder mit ausländischem Sitz
  benützt werden, sind außer den Angaben nach Abs. 1 und 2 die Firma, die Firmenbuchnummer der
  Zweigniederlassung und das Firmenbuchgericht anzugeben.“
* **§ 14 Abs 4 UGB:** „Der Angaben nach Abs. 1 und 2 bedarf es nicht bei Mitteilungen oder Berichten, die
  im Rahmen einer bestehenden Geschäftsverbindung ergehen und für die üblicherweise Vordrucke verwendet
  werden, in denen lediglich die im Einzelfall erforderlichen besonderen Angaben eingefügt zu werden
  brauchen. Diese Regelung gilt nicht für Bestellscheine.“
* **§ 14 Abs 5 UGB:** „Wer als Unternehmer diesen Verpflichtungen nicht nachkommt, ist dazu vom
  Firmenbuchgericht durch eine Zwangsstrafe anzuhalten. § 24 FBG findet sinngemäß Anwendung. Ist der
  Unternehmer keine natürliche Person, so richtet sich die Zwangsstrafe gegen die Mitglieder des
  vertretungsbefugten Organs, im Falle einer inländischen Zweigniederlassung eines Unternehmers mit
  ausländischer Hauptniederlassung oder mit ausländischem Sitz gegen die für diese vertretungsbefugten
  Personen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UGB §14" --gericht Justiz` und `--gericht Vwgh` (je 0 Treffer);
`ris.py judikatur --suchworte "Geschäftspapiere Bestellscheine"` und `--suchworte "Geschäftsbriefe
Firmenbuchnummer Zwangsstrafe"` (Justiz, je 0 Treffer). **Keine Rechtsprechung gefunden** (nicht: es
gibt keine). Die Treffer zu `FBG §24` betreffen die Zwangsstrafe im Allgemeinen und wurden nicht
gelesen (**nicht abgefragt**: Höhe und Verfahren der Zwangsstrafe nach § 24 FBG).

## Befunde

* **Nur eingetragene Unternehmer (`nicht_eingetragen_nicht_erfasst`):** Abs 1 knüpft an die Eintragung
  ins Firmenbuch. Für nicht eingetragene Unternehmer sagt § 14 nichts; das Modell antwortet
  `.nichtErfasst`, nicht „keine Pflicht“ (andere Vorschriften, etwa § 63 GewO, sind nicht gelesen).
* **Sechs Angaben für jeden eingetragenen Unternehmer (`vollstaendig_gmbh`, `ohne_firmenbuchnummer`):**
  Firma, Rechtsform, Sitz, Firmenbuchnummer, Firmenbuchgericht und, gegebenenfalls, der Hinweis auf die
  Liquidation. Fehlt eine, ist die Folge, die § 14 nennt, die Zwangsstrafe des Firmenbuchgerichts (Abs 5);
  eine andere Folge (etwa für die Wirksamkeit des Papiers) nennt § 14 nicht.
* **Kapitalangaben ziehen Pflichten nach sich (`kapital_nur_wenn_angegeben`):** Wer das Stammkapital
  nennt, muss bei offenen Einlagen auch deren Gesamtbetrag nennen; wer kein Kapital nennt, muss weder
  das Kapital noch die Einlagen nennen (Abs 2).
* **Bestellscheine sind nie ausgenommen (`bestellschein_nie_vordruck`):** Die Ausnahme für Vordrucke
  (Abs 4) gilt für Mitteilungen und Berichte, nicht für Bestellscheine.
* **Webseiten (`webseite_braucht_keinen_empfaenger`):** Der Wortlaut verlangt die Angaben „auf ihren
  Webseiten“ ohne die Einschränkung auf einen bestimmten Empfänger.
* **Zweigniederlassung (`zweigniederlassung_zusaetzlich`):** Zusätzlich Firma, Firmenbuchnummer und
  Firmenbuchgericht der Zweigniederlassung (Abs 3).

**Annahmen und Lesarten (ohne Rechtsprechung):**
* Ob eine Rechnung ein „Geschäftsbrief“ ist, sagt der Text nicht ausdrücklich. Der Wortlaut („Papier oder
  in sonstiger Weise an einen bestimmten Empfänger gerichtet“) ist weit; das Modell lässt es als
  Parameter `anBestimmtenEmpfaenger` und behandelt die Rechnung in der Prüfung 7 als Geschäftsbrief
  (**Lesart**, keine Rechtsprechung gefunden).
* Ob ein Rechnungsformular ein „Vordruck“ im Sinn des Abs 4 ist (Mitteilungen oder Berichte im Rahmen einer
  bestehenden Geschäftsverbindung), ist offen und steht als Parameter `vordruck`.
* Abs 3 sagt „außer den Angaben nach Abs. 1 und 2“: Das Modell verlangt die Angaben des Abs 1 auch von
  der Zweigniederlassung eines ausländischen Unternehmers, wenn sie im Firmenbuch eingetragen ist
  (`eingetragen`); ob bei einer nicht eingetragenen Zweigniederlassung Abs 1 gilt, sagt der Text nicht
  (das Modell antwortet dann `.nichtErfasst`, außer Abs 3 verlangt die Angaben).
* Die Höhe der Zwangsstrafe und das Verfahren (§ 24 FBG) sind nicht gelesen.

## Nicht modelliert

* Die Zwangsstrafe selbst (Höhe, Verfahren, Frist; § 24 FBG), andere Pflichtangaben auf Geschäftspapieren
  (§ 63 GewO, § 5 ECG, § 11 UStG: siehe die Prüfung 7), die Frage, was ein „Geschäftsbrief“ ist, und
  Rechtsformen außer Einzelunternehmer, offener Gesellschaft, Kommanditgesellschaft, GmbH, Aktiengesellschaft
  (andere Kapitalgesellschaften wie Genossenschaften stehen unter `sonstige`).
* Ob die Angaben inhaltlich richtig sind (stimmt die Firmenbuchnummer?), nur ob sie vorhanden sind.

@nicht-modelliert 10001702/p14/abs5/satz2: Die Höhe und das Verfahren der Zwangsstrafe (§ 24 FBG) sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.Geschaeftsbriefe

/-! ## Der Unternehmer und das Schriftstück -/

/-- Die Rechtsform des eingetragenen Unternehmers, soweit § 14 UGB sie unterscheidet (Abs 1 Satz 2 und
    3, Abs 2). -/
inductive Rechtsform where
  | einzelunternehmer
  | offeneGesellschaft
  | kommanditgesellschaft
  | gmbh
  | aktiengesellschaft
  /-- Jede andere Rechtsform: § 14 unterscheidet sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Unternehmer, von dessen Eigenschaften die Angaben abhängen (§ 14 Abs 1 bis 3 UGB).
    @key 10001702/p14/abs1/satz1-3, 10001702/p14/abs2/satz1, 10001702/p14/abs3/satz1 -/
structure Unternehmer where
  rechtsform : Rechtsform
  /-- Abs 1: Der Unternehmer ist in das Firmenbuch eingetragen. -/
  eingetragen : Bool
  /-- Abs 1: Der Unternehmer befindet sich in Liquidation. -/
  inLiquidation : Bool
  /-- Abs 1 Satz 2: Bei einer offenen Gesellschaft oder Kommanditgesellschaft ist mindestens ein
      unbeschränkt haftender Gesellschafter eine natürliche Person. -/
  vollhafterNatuerlichePerson : Bool
  /-- Abs 1 Satz 3: Der Name des Einzelunternehmers unterscheidet sich von der Firma. -/
  nameUnterscheidetSichVonFirma : Bool
  /-- Abs 3: Das Schriftstück stammt von einer inländischen Zweigniederlassung eines Unternehmers mit
      ausländischer Hauptniederlassung oder ausländischem Sitz. -/
  zweigniederlassungAuslaendisch : Bool
  /-- Abs 2: Der Ausgabebetrag der Aktien (Aktiengesellschaft) ist nicht vollständig bzw. nicht alle in
      Geld zu leistenden Einlagen (GmbH) sind eingezahlt. -/
  einlagenAusstehend : Bool
  deriving DecidableEq, Repr

/-- Die Art des Schriftstücks (Abs 1 und 4).
    @key 10001702/p14/abs1/satz1, 10001702/p14/abs4/satz2 -/
inductive Art where
  | geschaeftsbrief
  | bestellschein
  | webseite
  deriving DecidableEq, Repr

/-- Das Schriftstück, auf dem die Angaben stehen müssen. -/
structure Schriftstueck where
  art : Art
  /-- Abs 1: Brief oder Bestellschein ist „an einen bestimmten Empfänger gerichtet“ (für Webseiten
      ohne Bedeutung). -/
  anBestimmtenEmpfaenger : Bool
  /-- Abs 4: Eine Mitteilung oder ein Bericht im Rahmen einer bestehenden Geschäftsverbindung, für die
      üblicherweise Vordrucke verwendet werden. -/
  vordruck : Bool
  /-- Abs 2: Das Schriftstück macht Angaben über das Kapital der Gesellschaft. -/
  kapitalAngegeben : Bool
  deriving DecidableEq, Repr

/-- Welche Angaben auf dem Schriftstück stehen. -/
structure Angaben where
  /-- Abs 1: Firma. -/
  firma : Bool
  /-- Abs 1: Rechtsform. -/
  rechtsform : Bool
  /-- Abs 1: Sitz. -/
  sitz : Bool
  /-- Abs 1: Firmenbuchnummer. -/
  firmenbuchnummer : Bool
  /-- Abs 1: Firmenbuchgericht. -/
  firmenbuchgericht : Bool
  /-- Abs 1: Hinweis auf die Liquidation. -/
  liquidationshinweis : Bool
  /-- Abs 1 Satz 2: dieselben Angaben über die unbeschränkt haftenden Gesellschafter. -/
  vollhafter : Bool
  /-- Abs 1 Satz 3: Name des Einzelunternehmers. -/
  name : Bool
  /-- Abs 2: Grund- bzw. Stammkapital. -/
  kapital : Bool
  /-- Abs 2: Gesamtbetrag der ausstehenden Einlagen. -/
  ausstehendeEinlagen : Bool
  /-- Abs 3: Firma der Zweigniederlassung. -/
  zweigFirma : Bool
  /-- Abs 3: Firmenbuchnummer der Zweigniederlassung. -/
  zweigFirmenbuchnummer : Bool
  /-- Abs 3: Firmenbuchgericht der Zweigniederlassung. -/
  zweigFirmenbuchgericht : Bool
  deriving DecidableEq, Repr

/-- Der Grundfall eines Unternehmers der Rechtsform `r`: im Firmenbuch eingetragen, nicht in Liquidation,
    ein Vollhafter ist eine natürliche Person, Name gleich Firma, keine ausländische Zweigniederlassung, keine
    ausstehenden Einlagen. Jede Abweichung steht im Beispiel ausdrücklich. -/
def unternehmerVon (r : Rechtsform) : Unternehmer where
  rechtsform := r
  eingetragen := true
  inLiquidation := false
  vollhafterNatuerlichePerson := true
  nameUnterscheidetSichVonFirma := false
  zweigniederlassungAuslaendisch := false
  einlagenAusstehend := false

/-- Ein gewöhnlicher Geschäftsbrief an einen bestimmten Empfänger, kein Vordruck, ohne Kapitalangaben. -/
def brief : Schriftstueck where
  art := .geschaeftsbrief
  anBestimmtenEmpfaenger := true
  vordruck := false
  kapitalAngegeben := false

/-- Die fünf Angaben des Abs 1 Satz 1 (Firma, Rechtsform, Sitz, Firmenbuchnummer, Firmenbuchgericht); keine
    Sonderangaben. -/
def alleAngaben : Angaben where
  firma := true
  rechtsform := true
  sitz := true
  firmenbuchnummer := true
  firmenbuchgericht := true
  liquidationshinweis := false
  vollhafter := false
  name := false
  kapital := false
  ausstehendeEinlagen := false
  zweigFirma := false
  zweigFirmenbuchnummer := false
  zweigFirmenbuchgericht := false

/-- Was auf dem Schriftstück fehlt. -/
inductive Fehlt where
  | firma
  | rechtsform
  | sitz
  | firmenbuchnummer
  | firmenbuchgericht
  | liquidationshinweis
  | vollhafter
  | name
  | kapital
  | ausstehendeEinlagen
  | zweigFirma
  | zweigFirmenbuchnummer
  | zweigFirmenbuchgericht
  deriving DecidableEq, Repr

/-- @key 10001702/p14/abs5/satz1, 10001702/p14/abs5/satz3
    Die Folge nach § 14 Abs 5 UGB: Das Firmenbuchgericht hält den Unternehmer durch eine Zwangsstrafe an;
    ist er keine natürliche Person, richtet sie sich gegen die Mitglieder des vertretungsbefugten Organs.
    Die Höhe steht nicht im Text (§ 24 FBG, nicht gelesen). -/
inductive Folge where
  /-- Zwangsstrafe gegen den Unternehmer (natürliche Person). -/
  | zwangsstrafeGegenUnternehmer
  /-- Zwangsstrafe gegen die Mitglieder des vertretungsbefugten Organs. -/
  | zwangsstrafeGegenOrgan
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung: ehrlich dreigeteilt, nicht „ja oder nein“. -/
inductive Ergebnis where
  /-- § 14 Abs 1 erfasst das Schriftstück nicht (nicht eingetragen, oder Brief bzw. Bestellschein ohne
      bestimmten Empfänger): Der Text sagt hier nichts weiter. -/
  | nichtErfasst
  /-- Abs 4: Vordruck-Mitteilung im Rahmen einer Geschäftsverbindung, kein Bestellschein. -/
  | ausgenommen
  /-- Alle verlangten Angaben stehen auf dem Schriftstück. -/
  | vollstaendig
  /-- Angaben fehlen; Folge nach Abs 5. -/
  | mangelhaft (fehlt : List Fehlt) (folge : Folge)
  deriving DecidableEq, Repr

/-! ## Die Rechenregel -/

/-- Liste nach dem Muster: wenn Bedingung, dann Eintrag. -/
def wenn (b : Bool) (f : Fehlt) : List Fehlt := if b then [f] else []

/-- Ob § 14 das Schriftstück erfasst: Abs 1 knüpft an die Eintragung ins Firmenbuch (bzw. Abs 3 an die
    Zweigniederlassung) und bei Brief und Bestellschein an einen bestimmten Empfänger; Webseiten
    brauchen keinen Empfänger. -/
def erfasst (u : Unternehmer) (s : Schriftstueck) : Bool :=
  (u.eingetragen || u.zweigniederlassungAuslaendisch) &&
    (s.art == .webseite || s.anBestimmtenEmpfaenger)

/-- @key 10001702/p14/abs4/satz1-2
    Ob die Ausnahme des Abs 4 gilt: Vordruck-Mitteilung, aber nie bei einem Bestellschein. Sie nimmt die
    Angaben nach Abs 1 und 2 aus, nicht die der Zweigniederlassung nach Abs 3 (Wortlaut: „Der Angaben nach
    Abs. 1 und 2“; **Lesart**: Abs 3 ist nicht ausgenommen). -/
def vordruckAusnahme (s : Schriftstueck) : Bool := s.vordruck && s.art != .bestellschein

/-- § 14 Abs 1 bis 3: die Angaben, die fehlen. In der Reihenfolge des Gesetzes.
    @key 10001702/p14/abs1/satz1-3, 10001702/p14/abs2/satz1, 10001702/p14/abs3/satz1 -/
def fehlend (u : Unternehmer) (s : Schriftstueck) (a : Angaben) : List Fehlt :=
  let abs12 := !vordruckAusnahme s
  let abs1 := abs12 && (u.eingetragen || u.zweigniederlassungAuslaendisch)
  let kapital := abs12 && s.kapitalAngegeben &&
    (u.rechtsform == .gmbh || u.rechtsform == .aktiengesellschaft)
  wenn (abs1 && !a.firma) .firma ++
  wenn (abs1 && !a.rechtsform) .rechtsform ++
  wenn (abs1 && !a.sitz) .sitz ++
  wenn (abs1 && !a.firmenbuchnummer) .firmenbuchnummer ++
  wenn (abs1 && u.inLiquidation && !a.liquidationshinweis) .liquidationshinweis ++
  wenn (abs1 && !a.firmenbuchgericht) .firmenbuchgericht ++
  wenn (abs1 && (u.rechtsform == .offeneGesellschaft || u.rechtsform == .kommanditgesellschaft) &&
      !u.vollhafterNatuerlichePerson && !a.vollhafter) .vollhafter ++
  wenn (abs1 && u.rechtsform == .einzelunternehmer && u.nameUnterscheidetSichVonFirma && !a.name) .name ++
  wenn (kapital && !a.kapital) .kapital ++
  wenn (kapital && u.einlagenAusstehend && !a.ausstehendeEinlagen) .ausstehendeEinlagen ++
  wenn (u.zweigniederlassungAuslaendisch && !a.zweigFirma) .zweigFirma ++
  wenn (u.zweigniederlassungAuslaendisch && !a.zweigFirmenbuchnummer) .zweigFirmenbuchnummer ++
  wenn (u.zweigniederlassungAuslaendisch && !a.zweigFirmenbuchgericht) .zweigFirmenbuchgericht

/-- § 14 Abs 5: Die Zwangsstrafe richtet sich gegen den Unternehmer, wenn er eine natürliche Person ist
    (Einzelunternehmer), sonst gegen die Mitglieder des vertretungsbefugten Organs. -/
def folge (u : Unternehmer) : Folge :=
  if u.rechtsform == .einzelunternehmer then .zwangsstrafeGegenUnternehmer else .zwangsstrafeGegenOrgan

/-- Die Prüfung nach § 14 UGB. -/
def pruefe (u : Unternehmer) (s : Schriftstueck) (a : Angaben) : Ergebnis :=
  if !erfasst u s then .nichtErfasst
  else
    let f := fehlend u s a
    if f.isEmpty then
      (if vordruckAusnahme s && !u.zweigniederlassungAuslaendisch then .ausgenommen else .vollstaendig)
    else .mangelhaft f (folge u)

/-! ## Beispiele: eine GmbH -/

/-- Eine GmbH mit Firmenbucheintrag, ohne ausstehende Einlagen. -/
def gmbh : Unternehmer := unternehmerVon .gmbh

/-- Eine GmbH mit den Angaben des Abs 1 auf einem Geschäftsbrief ist in Ordnung. -/
theorem vollstaendig_gmbh : pruefe gmbh brief alleAngaben = .vollstaendig := by decide

/-- Fehlt die Firmenbuchnummer, ist das Schriftstück mangelhaft; die Folge nach Abs 5 trifft bei der GmbH
    die Mitglieder des vertretungsbefugten Organs. -/
theorem ohne_firmenbuchnummer :
    pruefe gmbh brief { alleAngaben with firmenbuchnummer := false } =
      .mangelhaft [.firmenbuchnummer] .zwangsstrafeGegenOrgan ∧
    pruefe (unternehmerVon .einzelunternehmer) brief { alleAngaben with firmenbuchnummer := false } =
      .mangelhaft [.firmenbuchnummer] .zwangsstrafeGegenUnternehmer := by decide

/-- Jede der fünf Angaben des Abs 1 Satz 1 für sich: Fehlt genau eine, meldet die Prüfung genau diese. -/
theorem jede_grundangabe_einzeln :
    fehlend gmbh brief { alleAngaben with firma := false } = [.firma] ∧
    fehlend gmbh brief { alleAngaben with rechtsform := false } = [.rechtsform] ∧
    fehlend gmbh brief { alleAngaben with sitz := false } = [.sitz] ∧
    fehlend gmbh brief { alleAngaben with firmenbuchnummer := false } = [.firmenbuchnummer] ∧
    fehlend gmbh brief { alleAngaben with firmenbuchgericht := false } = [.firmenbuchgericht] := by decide

/-- Die Beispielgesellschaft ist eine GmbH. -/
theorem gmbh_ist_gmbh : gmbh.rechtsform = .gmbh := rfl

/-- Abs 2 gilt für Aktiengesellschaft und GmbH, nicht für andere Rechtsformen; bei der offenen Gesellschaft
    und der Kommanditgesellschaft verlangt Abs 1 Satz 2 die Angaben über die Vollhafter, wenn keiner von
    ihnen eine natürliche Person ist. -/
theorem rechtsformen_unterschieden :
    fehlend (unternehmerVon .aktiengesellschaft) { brief with kapitalAngegeben := true } alleAngaben = [.kapital] ∧
    fehlend (unternehmerVon .sonstige) { brief with kapitalAngegeben := true } alleAngaben = [] ∧
    fehlend (unternehmerVon .einzelunternehmer) { brief with kapitalAngegeben := true } alleAngaben = [] ∧
    fehlend { unternehmerVon .offeneGesellschaft with vollhafterNatuerlichePerson := false } brief alleAngaben =
      [.vollhafter] ∧
    fehlend (unternehmerVon .offeneGesellschaft) brief alleAngaben = [] ∧
    fehlend { unternehmerVon .offeneGesellschaft with vollhafterNatuerlichePerson := true } brief alleAngaben = [] ∧
    fehlend { unternehmerVon .gmbh with vollhafterNatuerlichePerson := false } brief alleAngaben = [] := by decide

/-- Nicht eingetragene Unternehmer erfasst § 14 Abs 1 nicht; das Modell sagt `.nichtErfasst`, nicht
    „keine Pflicht“. -/
theorem nicht_eingetragen_nicht_erfasst :
    pruefe { gmbh with eingetragen := false } brief { alleAngaben with firma := false } = .nichtErfasst := by decide

/-- Die Sonderangaben je Rechtsform und Umstand (Abs 1 Satz 1 bis 3): Liquidation, haftende
    Gesellschafter ohne natürliche Person, abweichender Name des Einzelunternehmers. -/
theorem sonderangaben :
    pruefe { gmbh with inLiquidation := true } brief alleAngaben = .mangelhaft [.liquidationshinweis] .zwangsstrafeGegenOrgan ∧
    pruefe { gmbh with inLiquidation := true } brief { alleAngaben with liquidationshinweis := true } = .vollstaendig ∧
    pruefe { unternehmerVon .kommanditgesellschaft with vollhafterNatuerlichePerson := false } brief alleAngaben =
      .mangelhaft [.vollhafter] .zwangsstrafeGegenOrgan ∧
    pruefe { unternehmerVon .kommanditgesellschaft with vollhafterNatuerlichePerson := true } brief alleAngaben =
      .vollstaendig ∧
    pruefe { unternehmerVon .einzelunternehmer with nameUnterscheidetSichVonFirma := true } brief alleAngaben =
      .mangelhaft [.name] .zwangsstrafeGegenUnternehmer ∧
    pruefe { unternehmerVon .einzelunternehmer with nameUnterscheidetSichVonFirma := false } brief alleAngaben =
      .vollstaendig := by decide

/-- Abs 2: Kapitalangaben nur, wenn sie überhaupt gemacht werden; bei ausstehenden Einlagen dann auch deren
    Gesamtbetrag. Wer kein Kapital nennt, braucht es nicht. -/
theorem kapital_nur_wenn_angegeben :
    pruefe { gmbh with einlagenAusstehend := true } brief alleAngaben = .vollstaendig ∧
    pruefe { gmbh with einlagenAusstehend := true } { brief with kapitalAngegeben := true } alleAngaben =
      .mangelhaft [.kapital, .ausstehendeEinlagen] .zwangsstrafeGegenOrgan ∧
    pruefe { gmbh with einlagenAusstehend := true } { brief with kapitalAngegeben := true }
      { alleAngaben with kapital := true } = .mangelhaft [.ausstehendeEinlagen] .zwangsstrafeGegenOrgan ∧
    pruefe { gmbh with einlagenAusstehend := true } { brief with kapitalAngegeben := true }
      { alleAngaben with kapital := true, ausstehendeEinlagen := true } = .vollstaendig := by decide

/-- Abs 4 und Abs 1: Die Vordruck-Ausnahme gilt für Mitteilungen, nie für Bestellscheine; Webseiten und
    Briefe an einen bestimmten Empfänger sind erfasst, ein Brief ohne bestimmten Empfänger nicht. -/
theorem bestellschein_nie_vordruck (u : Unternehmer) (a : Angaben) :
    vordruckAusnahme { brief with art := .bestellschein, vordruck := true } = false ∧
    pruefe u { brief with art := .bestellschein, vordruck := true } a = pruefe u { brief with art := .bestellschein } a := by
  refine ⟨rfl, ?_⟩
  simp [pruefe, erfasst, vordruckAusnahme, fehlend]

/-- Ein Vordruck-Brief ist ausgenommen, ein Bestellschein mit demselben Mangel nicht (Abs 4). -/
theorem vordruck_ausnahme_brief :
    pruefe gmbh { brief with vordruck := true } { alleAngaben with firma := false } = .ausgenommen ∧
    pruefe gmbh { brief with art := .bestellschein, vordruck := true } { alleAngaben with firma := false } =
      .mangelhaft [.firma] .zwangsstrafeGegenOrgan := by decide

/-- Eine Webseite braucht keinen bestimmten Empfänger; ein Brief an die Allgemeinheit ist von Abs 1 nicht
    erfasst. -/
theorem webseite_braucht_keinen_empfaenger :
    pruefe gmbh { brief with art := .webseite, anBestimmtenEmpfaenger := false } { alleAngaben with sitz := false } =
      .mangelhaft [.sitz] .zwangsstrafeGegenOrgan ∧
    pruefe gmbh { brief with anBestimmtenEmpfaenger := false } { alleAngaben with sitz := false } = .nichtErfasst := by decide

/-- Abs 3: Eine inländische Zweigniederlassung eines Unternehmers mit ausländischem Sitz braucht zusätzlich
    Firma, Firmenbuchnummer und Firmenbuchgericht der Zweigniederlassung. -/
theorem zweigniederlassung_zusaetzlich :
    pruefe { unternehmerVon .sonstige with zweigniederlassungAuslaendisch := true } brief alleAngaben =
      .mangelhaft [.zweigFirma, .zweigFirmenbuchnummer, .zweigFirmenbuchgericht] .zwangsstrafeGegenOrgan ∧
    pruefe { unternehmerVon .sonstige with zweigniederlassungAuslaendisch := true } brief
      { alleAngaben with zweigFirma := true, zweigFirmenbuchnummer := true, zweigFirmenbuchgericht := true } =
      .vollstaendig := by decide

/-- Alle Angaben, die § 14 überhaupt kennt. -/
def jedeAngabe : Angaben where
  firma := true
  rechtsform := true
  sitz := true
  firmenbuchnummer := true
  firmenbuchgericht := true
  liquidationshinweis := true
  vollhafter := true
  name := true
  kapital := true
  ausstehendeEinlagen := true
  zweigFirma := true
  zweigFirmenbuchnummer := true
  zweigFirmenbuchgericht := true

/-- Wer jede Angabe macht, dem fehlt nie etwas, gleich welcher Unternehmer und welches Schriftstück.
    Nicht-Leerheit: `vollstaendig_gmbh` erfüllt die Annahmen. -/
theorem jede_angabe_genuegt (u : Unternehmer) (s : Schriftstueck) :
    fehlend u s jedeAngabe = [] := by
  simp [fehlend, wenn, jedeAngabe]

end AustrianLawLean.UGB.Geschaeftsbriefe
