import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.GesbRBeteiligung

/-!
# Gesellschaft bürgerlichen Rechts: Gesellschafternachfolge, Ausscheiden, Fortsetzung mit den Erben (§§ 1201, 1203, 1204, 1205 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1201 (`NOR40165247`, „Rechtsübergang“, unter der Überschrift „4. Abschnitt Gesellschafternachfolge“), § 1203 (`NOR40165249`, „Auseinandersetzung mit dem ausscheidenden Gesellschafter“),
§ 1204 (`NOR40165250`, „Beteiligung des Ausscheidenden an schwebenden Geschäften“), § 1205 (`NOR40173052`, „Fortsetzung mit den Erben“). Die Haftung des Eintretenden und des
Ausscheidenden (§ 1202) steht in `ABGB.Gesellschaft`; zur Auflösung `ABGB.GesbRAufloesung`, zur Liquidation `ABGB.GesbRLiquidation`, zum Anteil `ABGB.GesbRBeteiligung`, zur Erbenhaftung
und Einantwortung siehe `ABGB.Erbantritt`.

Zitate:
* **§ 1201 ABGB:** „(1) Sofern nichts anderes vereinbart wurde, gehen zum Zeitpunkt des Eintritts oder Ausscheidens eines Gesellschafters sowie zum Zeitpunkt des Gesellschafterwechsels durch Rechtsgeschäft unter Lebenden die gesellschaftsbezogenen, nicht höchstpersönlichen Rechtsverhältnisse im Verhältnis der Beteiligungen von den bisherigen Gesellschaftern auf den eintretenden Gesellschafter, vom ausscheidenden auf die verbleibenden Gesellschafter oder beim Gesellschafterwechsel vom ausscheidenden auf den eintretenden Gesellschafter über (Gesellschafternachfolge). Für gesellschaftsbezogene Verbindlichkeiten bestellte Sicherheiten bleiben für diese Verbindlichkeiten aufrecht. Der ausscheidende Gesellschafter haftet nach Maßgabe des § 1202 Abs. 2 für die gesellschaftsbezogenen Verbindlichkeiten weiter. (2) Bei Sachen des Gesellschaftsvermögens, die im Miteigentum der Gesellschafter stehen, gilt die Übergabe als vollzogen, sobald der Eintritt, Austritt oder Wechsel wirksam geworden ist. Bücherliche Rechte sind nach den dafür geltenden Vorschriften zu übertragen. (3) Ein Dritter kann der im Zuge einer Gesellschafternachfolge von Gesetzes wegen eintretenden Übernahme seines Vertragsverhältnisses binnen dreier Monate nach Verständigung davon durch einen Gesellschafter gegenüber dem ausscheidenden, dem eintretenden oder einem anderen vom Vertragsverhältnis erfassten Gesellschafter widersprechen; in der Verständigung ist auf das Widerspruchsrecht hinzuweisen. Dies gilt auch für den Besteller einer für gesellschaftsbezogene Verbindlichkeiten gewährten Sicherheit. Im Fall eines wirksamen Widerspruchs besteht das Vertragsverhältnis auch noch mit dem ausgeschiedenen Gesellschafter fort. (4) Wurde dem Dritten nicht nachweislich mitgeteilt, ob das Vertragsverhältnis vom Erwerber übernommen wurde, oder kann der Dritte dieser Übernahme noch widersprechen, so kann er sowohl gegenüber dem ausscheidenden als auch gegenüber dem nachfolgenden Gesellschafter auf das Vertragsverhältnis bezogene Erklärungen abgeben und seine Verbindlichkeiten erfüllen. Dies gilt auch für den Besteller einer für gesellschaftsbezogene Verbindlichkeiten gewährten Sicherheit.“
* **§ 1203 ABGB:** „(1) Dem ausscheidenden Gesellschafter sind die Sachen, die er den Gesellschaftern zur Benutzung überlassen hat, zurückzugeben. Für eine durch Zufall abhanden gekommene oder verschlechterte Sache kann er keinen Ersatz verlangen. (2) Dem ausscheidenden Gesellschafter ist in Geld auszuzahlen, was er bei der Auseinandersetzung erhielte, wenn die Gesellschaft zur Zeit seines Ausscheidens aufgelöst worden wäre. Der Wert des Gesellschaftsvermögens ist, soweit erforderlich, durch Schätzung zu ermitteln. (3) Der ausscheidende Gesellschafter ist von den gesellschaftsbezogenen Verbindlichkeiten zu befreien, für die er den Gläubigern haftet. Ist eine Schuld noch nicht fällig, so können ihm die anderen Gesellschafter Sicherheit leisten, statt ihn zu befreien. (4) Verbleibt dem ausscheidenden Gesellschafter eine Verbindlichkeit aus dem Gesellschaftsverhältnis, so ist er verpflichtet, einen Ausgleich in entsprechender Höhe an die Gesellschafter zu zahlen.“
* **§ 1204 ABGB:** „(1) Der ausgeschiedene Gesellschafter nimmt am Gewinn und am Verlust teil, der sich aus den zur Zeit seines Ausscheidens schwebenden Geschäften ergibt. Die übrigen Gesellschafter sind berechtigt, diese Geschäfte so zu beenden, wie es ihnen am vorteilhaftesten erscheint. (2) Der ausgeschiedene Gesellschafter kann am Schluss jedes Geschäftsjahres Rechenschaft über die inzwischen beendeten Geschäfte, Auszahlung des ihm gebührenden Betrags und Auskunft über den Stand der noch schwebenden Geschäfte verlangen.“
* **§ 1205 ABGB:** „(1) Ist im Gesellschaftsvertrag bestimmt, dass im Fall des Todes eines Gesellschafters die Gesellschaft mit seinen Erben fortgesetzt werden soll, so besteht sie nach dem Tod dieses Gesellschafters mit seiner Verlassenschaft und nach deren Einantwortung mit den Erben fort. Jeder Erbe kann sein Verbleiben in der Gesellschaft davon abhängig machen, dass ihm unter Belassung des bisherigen Gewinnanteils die Stellung eines Kommanditisten in einer neu zu gründenden Kommanditgesellschaft (§ 1206) eingeräumt und der auf ihn fallende Teil der Einlage des Verstorbenen als seine Kommanditeinlage anerkannt wird. (2) Nehmen die übrigen Gesellschafter einen dahingehenden Antrag des Erben nicht an, so ist dieser befugt, ohne Einhaltung einer Kündigungsfrist sein Ausscheiden aus der Gesellschaft zu erklären. (3) Die in Abs. 1 und 2 bezeichneten Rechte können von den Erben nur innerhalb einer Frist von drei Monaten nach der Einantwortung der Verlassenschaft geltend gemacht werden. Ist ein Erbe geschäftsunfähig und ist für ihn kein gesetzlicher Vertreter bestellt, so läuft diese Frist erst ab der Bestellung eines solchen oder ab dem Eintritt der Geschäftsfähigkeit des Erben. (4) Scheidet innerhalb der Frist des Abs. 3 der Erbe aus der Gesellschaft aus oder wird innerhalb der Frist die Gesellschaft aufgelöst oder dem Erben die Stellung eines Kommanditisten eingeräumt, so haftet er für die bis dahin entstandenen gesellschaftsbezogenen Verbindlichkeiten nur nach Maßgabe der die Haftung des Erben für Verbindlichkeiten der Verlassenschaft betreffenden Vorschriften. (5) Der Gesellschaftsvertrag kann die Anwendung der Vorschriften der Abs. 1 bis 4 nicht ausschließen; es kann jedoch für den Fall, dass der Erbe sein Verbleiben von der Einräumung der Stellung eines Kommanditisten abhängig macht, sein Gewinnanteil anders als der des Verstorbenen bestimmt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1201 (8 Treffer, alle gelesen), § 1203 (35 Treffer, die ersten zehn gelesen), § 1204 (0 Treffer),
§ 1205 (11 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen 25 Treffer zu § 1203 und der eine zu § 1205, VwGH und VfGH.
* **§ 1203 Abs 2, OGH RS0131780** (`ECLI:AT:OGH0002:2017:RS0131780`, 6 Ob 140/17g): »Im Fall des Ausscheidens eines Gesellschafters aus einer GesbR steht diesem ein Abfindungsanspruch zu. Ihm ist in Geld auszuzahlen, was er bei der
  Auseinandersetzung erhielte, wenn die Gesellschaft zur Zeit seines Ausscheidens aufgelöst worden wäre. Die Höhe des Abfindungsanspruchs ergibt sich im Rahmen der gesetzlichen Regelung aus zwei Faktoren, dem Wert des Gesellschaftsvermögens
  einerseits, dem Anteil des Ausscheidenden an diesem Vermögen andererseits. Die erste dieser Bezugsgrößen ist im Wege einer Abschichtungsbilanz (Auseinandersetzungsbilanz) zu ermitteln. […]« Das gibt den Wortlaut wieder und trägt die
  Rechnung `abfindung` (Wert mal Anteil).
* **§ 1203, OGH RS0034714** (`ECLI:AT:OGH0002:1995:RS0034714`): Abfindungsklauseln seien unzulässig und unwirksam, soweit sie mit zwingenden gesetzlichen Vorschriften oder außergesetzlichen Regeln unvereinbar seien, die ein Minimum an
  Chancengleichheit zwischen den Verbleibenden und dem Ausgeschiedenen gewährleisten; Gläubigerbeeinträchtigung könne eine Abfindungsklausel sittenwidrig machen. Nicht modelliert (Grenzen vertraglicher Abfindungsklauseln).
* **Keine Übernahme:** Die übrigen gelesenen Rechtssätze zu §§ 1201, 1203 und 1205 (etwa RS0022160: Umfang der Vertretungsmacht nach der Geschäftsführerbefugnis, RS0017326: Klagslegitimation bei Gesamthandforderungen,
  RS0022193: Ausscheiden lasse die Haftung unberührt, RS0014552: Auflösung durch Übereinkunft, RS0022149: Ende bei Unmöglichkeit der Weiterführung) beziehen sich auf die frühere Fassung der Paragraphen und auf andere Gegenstände als den heutigen Text;
  für § 1188 nennt OGH RS0131121 den 1. 1. 2015 als Zeitpunkt der neuen Fassung. Sie werden nicht als Beleg verwendet.

## Befunde

* **§ 1201 Abs 1: Beim Ausscheiden gehen die gesellschaftsbezogenen Rechtsverhältnisse im Verhältnis der Beteiligungen auf die Verbleibenden über, zusammen höchstens ganz (`uebergang_hoechstens_ganz`, `uebergang_beispiele`).**
* **§ 1201 Abs 3: Der Widerspruch des Dritten ist binnen dreier Monate nach der Verständigung möglich; ob die Frist auch ohne den vorgeschriebenen Hinweis läuft, ist eine Wortlautfrage mit zwei Lesarten
  (`widerspruch_mit_hinweis_in_frist`, `lesarten_ohne_hinweis_nach_frist_verschieden`, `lesarten_mit_hinweis_gleich`, `widerspruch_beispiele`).**
* **§ 1201 Abs 4: Solange nicht nachweislich mitgeteilt ist oder der Widerspruch noch möglich ist, kann der Dritte an beide leisten (`leistung_an_beide_gdw`, `leistung_an_beide_beispiele`).**
* **§ 1203 Abs 2: Die Abfindung ist, was der Ausscheidende bei Auflösung zum selben Stichtag erhielte; sie ist nie höher als das Vermögen (`abfindung_ist_auseinandersetzungsguthaben`, `abfindung_hoechstens_vermoegen`,
  `abfindung_beispiele`).**
* **§ 1203 Abs 1 und 3: Kein Ersatz für zufällig Verlorenes; bei nicht fälliger Schuld genügt Sicherheit statt Befreiung (`zufall_kein_ersatz`, `fallige_schuld_befreiung`, `nicht_fallige_schuld_wahl`).**
* **§ 1204 Abs 1: Der Ausgeschiedene nimmt an Gewinn und Verlust der schwebenden Geschäfte teil, nie mit mehr als dem Ergebnis, und ein Gewinn bleibt ein Gewinn, ein Verlust ein Verlust
  (`gewinnanteil_bleibt_gewinn`, `verlustanteil_bleibt_verlust`); Rechenschaft kann er zum Schluss des Geschäftsjahres verlangen (`rechenschaft_ab_geschaeftsjahresende`).**
* **§ 1205 Abs 3: Die Dreimonatsfrist der Erben läuft ab Einantwortung; bei einem geschäftsunfähigen Erben ohne gesetzlichen Vertreter erst ab Bestellung oder Eintritt der Geschäftsfähigkeit
  (`frist_ab_einantwortung`, `unfaehig_ohne_ereignis_laeuft_nicht`, `unfaehig_ereignis_nach_einantwortung`, `unfaehig_ereignis_vor_einantwortung`, `erben_beispiele`).**
* **§ 1205 Abs 4: Scheidet der Erbe in der Frist aus, haftet er nur nach den Vorschriften über die Erbenhaftung (`erbenhaftung_nur_in_frist`, `erbenhaftung_beispiele`).**

**Annahmen:** (1) Beträge in ganzen Cent, Anteile abgerundet (siehe `ABGB.GesbRBeteiligung`). (2) „Binnen dreier Monate nach“ einem Ereignis endet am gleichnamigen Tag des dritten Folgemonats (bei fehlendem Tag am Monatsletzten, `plusMonate`); der Endtag zählt noch
zur Frist. Der Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert. (3) Der Wert des Gesellschaftsvermögens zum Ausscheiden ist Eingabe (Schätzung nach § 1203 Abs 2 Satz 2; Abschichtungsbilanz nach RS0131780). (4) Als Ereignis nach § 1205 Abs 3 Satz 2
gilt das frühere von Bestellung eines gesetzlichen Vertreters und Eintritt der Geschäftsfähigkeit (Eingabe: `ereignis`); liegt es vor der Einantwortung, läuft die Frist ab der Einantwortung.

## Nicht modelliert

* **Wortlautfragen ohne gesicherten Rechtssatz zum heutigen Text:**
  * § 1201 Abs 3 Satz 1: Die Frist läuft „binnen dreier Monate nach Verständigung“, „in der Verständigung ist auf das Widerspruchsrecht hinzuweisen“. Was gilt, wenn der Hinweis fehlt, sagt der Wortlaut nicht; beide Lesarten sind geführt
    (`LesartFristbeginn`).
  * § 1205 Abs 3 Satz 2 nennt die Bestellung „oder“ den Eintritt der Geschäftsfähigkeit; ob der frühere oder der spätere Zeitpunkt zählt, sagt der Wortlaut nicht. Das Modell lässt die Eingabe zu und nimmt den früheren (Annahme 4).
  * § 1203 Abs 2 Satz 1 sagt, was der Ausscheidende „bei der Auseinandersetzung erhielte“; wie Guthaben und Verbindlichkeiten aus dem Gesellschaftsverhältnis (§ 1216e Abs 1) in den Betrag eingehen, bleibt Eingabe (Wert des Vermögens, Anteil).
* Die Haftung nach § 1201 Abs 1 Satz 3 und § 1202 (`ABGB.Gesellschaft`), Sicherheiten, die Übergabe bei Miteigentum und bücherliche Rechte (§ 1201 Abs 2), die Rückgabe der überlassenen Sachen im Einzelnen (§ 1203 Abs 1 Satz 1, siehe `ABGB.GesbRVermoegen`),
  der Ausgleich nach § 1203 Abs 4 (Zahlung „in entsprechender Höhe“, kein eigener Rechenschritt), das Recht, die Geschäfte schwebender Geschäfte „am vorteilhaftesten“ zu beenden (§ 1204 Abs 1 Satz 2), die Einräumung der Kommanditistenstellung (§ 1205 Abs 1 Satz 2),
  die Unabdingbarkeit des § 1205 (Abs 5; siehe `ABGB.GesbRBeteiligung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1201, 1203 bis 1205 ABGB, OGH RS0131780 | `uebergang_hoechstens_ganz`, `lesarten_ohne_hinweis_nach_frist_verschieden`, `leistung_an_beide_gdw`, `abfindung_hoechstens_vermoegen`, `erbenhaftung_nur_in_frist`

namespace AustrianLawLean.ABGB.GesbRNachfolge

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.GesbRBeteiligung (anteilsbetrag teile_zusammen_hoechstens_ganzes anteil_hoechstens_ganzes)

/-! ## Rechtsübergang beim Ausscheiden (§ 1201) -/

/-- § 1201 Abs 1: Beim Ausscheiden gehen die gesellschaftsbezogenen, nicht höchstpersönlichen Rechtsverhältnisse vom Ausscheidenden im Verhältnis der Beteiligungen auf die verbleibenden Gesellschafter über. Anteil eines Verbleibenden
(`beteiligung`) am Wert (`wert`) der übergehenden Rechtsverhältnisse; `gesamtVerbleibende`: Summe der Beteiligungen der Verbleibenden. -/
def uebergang (wert beteiligung gesamtVerbleibende : Nat) : Nat := anteilsbetrag wert beteiligung gesamtVerbleibende

/-- **Befund (§ 1201 Abs 1):** Zwei Verbleibende erhalten zusammen höchstens den ganzen Wert. -/
theorem uebergang_hoechstens_ganz (wert a b : Nat) : uebergang wert a (a + b) + uebergang wert b (a + b) ≤ wert :=
  teile_zusammen_hoechstens_ganzes wert a b

/-- Beispiele (Grenzen): Wert 1 000 Cent, Beteiligungen der Verbleibenden 1 und 3: 250 und 750; ein einziger Verbleibender erhält alles. -/
theorem uebergang_beispiele :
    uebergang 1000 1 4 = 250 ∧ uebergang 1000 3 4 = 750 ∧ uebergang 1000 5 5 = 1000 := by
  decide

/-- Lesarten zum Beginn der Widerspruchsfrist (§ 1201 Abs 3): Die Frist läuft ab der Verständigung, oder nur ab einer Verständigung mit dem vorgeschriebenen Hinweis auf das Widerspruchsrecht. -/
inductive LesartFristbeginn where
  /-- Die Verständigung genügt (Wortlaut „nach Verständigung“). -/
  | verstaendigungGenuegt
  /-- Die Frist läuft nur, wenn die Verständigung den Hinweis enthält (Wortlaut „in der Verständigung ist … hinzuweisen“). -/
  | nurMitHinweis
  deriving DecidableEq, Repr

/-- Letzter Tag der Widerspruchsfrist: drei Monate nach der Verständigung (Annahme 2). -/
def widerspruchsfristEnde (verstaendigtAm : Datum) : Datum := Datum.plusMonate verstaendigtAm 3

/-- § 1201 Abs 3 Satz 1: Kann der Dritte am Stichtag noch widersprechen? Ohne Verständigung läuft keine Frist. -/
def widerspruchMoeglich (l : LesartFristbeginn) (verstaendigtAm : Option Datum) (hinweisErteilt : Bool) (stichtag : Datum) : Bool :=
  match verstaendigtAm with
  | none => true
  | some v =>
    match l with
    | .verstaendigungGenuegt => Datum.le stichtag (widerspruchsfristEnde v)
    | .nurMitHinweis => if hinweisErteilt then Datum.le stichtag (widerspruchsfristEnde v) else true

/-- **Befund (§ 1201 Abs 3):** Mit Hinweis ist der Widerspruch genau bis zum letzten Tag der Dreimonatsfrist möglich, in beiden Lesarten. -/
theorem widerspruch_mit_hinweis_in_frist (l : LesartFristbeginn) (v st : Datum) :
    widerspruchMoeglich l (some v) true st = Datum.le st (widerspruchsfristEnde v) := by
  cases l <;> simp [widerspruchMoeglich]

/-- **Befund (§ 1201 Abs 3):** Ohne Hinweis und nach Fristablauf weichen die Lesarten ab: Nach der ersten ist der Widerspruch ausgeschlossen, nach der zweiten noch möglich. -/
theorem lesarten_ohne_hinweis_nach_frist_verschieden (v st : Datum) (h : Datum.le st (widerspruchsfristEnde v) = false) :
    widerspruchMoeglich .verstaendigungGenuegt (some v) false st = false ∧ widerspruchMoeglich .nurMitHinweis (some v) false st = true := by
  simp [widerspruchMoeglich, h]

/-- **Befund (§ 1201 Abs 3):** Mit Hinweis oder vor Fristablauf stimmen beide Lesarten überein. -/
theorem lesarten_mit_hinweis_gleich (v st : Datum) :
    widerspruchMoeglich .verstaendigungGenuegt (some v) true st = widerspruchMoeglich .nurMitHinweis (some v) true st := by
  simp [widerspruchMoeglich]

/-- Beispiele (Grenzen): Verständigung am 15. 1. 2027: Fristende 15. 4. 2027; mit Hinweis am 15. 4. noch möglich, am 16. 4. nicht; ohne Hinweis am 16. 4.: nach der ersten Lesart nicht, nach der zweiten ja; ohne Verständigung immer möglich. -/
theorem widerspruch_beispiele :
    widerspruchMoeglich .verstaendigungGenuegt (some ⟨2027, 1, 15⟩) true ⟨2027, 4, 15⟩ = true ∧
    widerspruchMoeglich .verstaendigungGenuegt (some ⟨2027, 1, 15⟩) true ⟨2027, 4, 16⟩ = false ∧
    widerspruchMoeglich .verstaendigungGenuegt (some ⟨2027, 1, 15⟩) false ⟨2027, 4, 16⟩ = false ∧
    widerspruchMoeglich .nurMitHinweis (some ⟨2027, 1, 15⟩) false ⟨2027, 4, 16⟩ = true ∧
    widerspruchMoeglich .nurMitHinweis (some ⟨2027, 1, 15⟩) true ⟨2027, 4, 16⟩ = false ∧
    widerspruchMoeglich .verstaendigungGenuegt none true ⟨2030, 1, 1⟩ = true := by
  decide +kernel

/-- § 1201 Abs 4: Wurde dem Dritten nicht nachweislich mitgeteilt, ob das Vertragsverhältnis vom Erwerber übernommen wurde, oder kann er der Übernahme noch widersprechen, kann er Erklärungen sowohl dem ausscheidenden als auch dem nachfolgenden
Gesellschafter gegenüber abgeben und seine Verbindlichkeiten erfüllen. -/
def leistungAnBeideMoeglich (nachweislichMitgeteilt widerspruchNochMoeglich : Bool) : Bool :=
  !nachweislichMitgeteilt || widerspruchNochMoeglich

/-- **Befund (§ 1201 Abs 4):** Der Dritte kann an beide leisten genau dann, wenn nicht nachweislich mitgeteilt wurde oder der Widerspruch noch möglich ist. -/
theorem leistung_an_beide_gdw (m w : Bool) :
    leistungAnBeideMoeglich m w = true ↔ m = false ∨ w = true := by
  cases m <;> cases w <;> simp [leistungAnBeideMoeglich]

/-- Beispiele (Grenzen): nachweislich mitgeteilt und Frist abgelaufen: nur noch an den Nachfolger; nicht mitgeteilt: beide; mitgeteilt, aber Widerspruch noch möglich: beide. -/
theorem leistung_an_beide_beispiele :
    leistungAnBeideMoeglich true false = false ∧ leistungAnBeideMoeglich false false = true ∧ leistungAnBeideMoeglich true true = true := by
  decide

/-! ## Auseinandersetzung mit dem Ausscheidenden (§§ 1203, 1204) -/

/-- Auseinandersetzungsguthaben bei Auflösung: Anteil (`beteiligung` von `gesamt`) am Wert des Gesellschaftsvermögens (`vermoegenswert`), in ganzen Cent abgerundet. -/
def auseinandersetzungsguthaben (vermoegenswert beteiligung gesamt : Nat) : Nat := anteilsbetrag vermoegenswert beteiligung gesamt

/-- § 1203 Abs 2: Dem Ausscheidenden ist in Geld auszuzahlen, was er bei der Auseinandersetzung erhielte, wenn die Gesellschaft zur Zeit seines Ausscheidens aufgelöst worden wäre. -/
def abfindung (vermoegenswertBeiAusscheiden beteiligung gesamt : Nat) : Nat :=
  auseinandersetzungsguthaben vermoegenswertBeiAusscheiden beteiligung gesamt

/-- **Befund (§ 1203 Abs 2):** Die Abfindung ist das Auseinandersetzungsguthaben zum Zeitpunkt des Ausscheidens. -/
theorem abfindung_ist_auseinandersetzungsguthaben (v b g : Nat) : abfindung v b g = auseinandersetzungsguthaben v b g := rfl

/-- **Befund (§ 1203 Abs 2):** Die Abfindung übersteigt nie den Wert des Vermögens. -/
theorem abfindung_hoechstens_vermoegen (v b g : Nat) (h : b ≤ g) : abfindung v b g ≤ v :=
  anteil_hoechstens_ganzes v b g h

/-- Beispiele (Grenzen): Vermögen 90 000 Cent; Beteiligung 1 von 3: 30 000; Beteiligung 1 von 4: 22 500; Beteiligung null: 0; allein: alles. -/
theorem abfindung_beispiele :
    abfindung 90000 1 3 = 30000 ∧ abfindung 90000 1 4 = 22500 ∧ abfindung 90000 0 3 = 0 ∧ abfindung 90000 3 3 = 90000 := by
  decide

/-- § 1203 Abs 1 Satz 2: Für eine durch Zufall abhanden gekommene oder verschlechterte Sache kann der Ausscheidende keinen Ersatz verlangen. `true`: Ersatz ausgeschlossen; `false` heißt nur: § 1203 Abs 1 schließt ihn nicht aus
(ob er nach den allgemeinen Regeln besteht, ist nicht modelliert). -/
def ersatzAusgeschlossen (durchZufall : Bool) : Bool := durchZufall

/-- Art der Sicherung des Ausscheidenden für Gesellschaftsschulden (§ 1203 Abs 3). -/
inductive Sicherung where
  /-- Befreiung von der Verbindlichkeit. -/
  | befreiung
  /-- Befreiung oder, bei noch nicht fälliger Schuld, Sicherheitsleistung nach Wahl der anderen Gesellschafter. -/
  | befreiungOderSicherheit
  deriving DecidableEq, Repr

/-- § 1203 Abs 3: Der Ausscheidende ist von den gesellschaftsbezogenen Verbindlichkeiten zu befreien, für die er den Gläubigern haftet; ist eine Schuld noch nicht fällig, können die anderen Gesellschafter Sicherheit leisten, statt zu befreien. -/
def sicherung (schuldFaellig : Bool) : Sicherung := if schuldFaellig then .befreiung else .befreiungOderSicherheit

/-- **Befund (§ 1203 Abs 1):** Für Zufall gibt es keinen Ersatz. -/
theorem zufall_kein_ersatz : ersatzAusgeschlossen true = true ∧ ersatzAusgeschlossen false = false := by decide

/-- **Befund (§ 1203 Abs 3):** Bei einer fälligen Schuld bleibt nur die Befreiung. -/
theorem fallige_schuld_befreiung : sicherung true = .befreiung := rfl

/-- **Befund (§ 1203 Abs 3):** Bei einer noch nicht fälligen Schuld können die anderen Sicherheit statt Befreiung leisten. -/
theorem nicht_fallige_schuld_wahl : sicherung false = .befreiungOderSicherheit := rfl

/-- Ergebnis eines schwebenden Geschäfts (§ 1204 Abs 1). -/
inductive Ergebnis where
  | gewinn (betrag : Nat)
  | verlust (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 1204 Abs 1 Satz 1: Der Ausgeschiedene nimmt am Gewinn und am Verlust der zur Zeit seines Ausscheidens schwebenden Geschäfte teil, nach seiner Beteiligung (`beteiligung` von `gesamt`). -/
def ergebnisanteil (e : Ergebnis) (beteiligung gesamt : Nat) : Ergebnis :=
  match e with
  | .gewinn b => .gewinn (anteilsbetrag b beteiligung gesamt)
  | .verlust b => .verlust (anteilsbetrag b beteiligung gesamt)

/-- § 1204 Abs 2: Der Ausgeschiedene kann am Schluss jedes Geschäftsjahres Rechenschaft über die inzwischen beendeten Geschäfte, Auszahlung und Auskunft über die noch schwebenden verlangen: ab dem Ende des Geschäftsjahres. -/
def rechenschaftVerlangbar (geschaeftsjahresEnde stichtag : Datum) : Bool := Datum.le geschaeftsjahresEnde stichtag

/-- **Befund (§ 1204 Abs 1):** Ein Gewinn bleibt ein Gewinn (höchstens in Höhe des Gewinns), wenn die Beteiligung nicht größer als das Ganze ist. -/
theorem gewinnanteil_bleibt_gewinn (b a g : Nat) (h : a ≤ g) :
    ∃ n, ergebnisanteil (.gewinn b) a g = .gewinn n ∧ n ≤ b :=
  ⟨anteilsbetrag b a g, rfl, anteil_hoechstens_ganzes b a g h⟩

/-- **Befund (§ 1204 Abs 1):** Ein Verlust bleibt ein Verlust (höchstens in Höhe des Verlusts), wenn die Beteiligung nicht größer als das Ganze ist. -/
theorem verlustanteil_bleibt_verlust (b a g : Nat) (h : a ≤ g) :
    ∃ n, ergebnisanteil (.verlust b) a g = .verlust n ∧ n ≤ b :=
  ⟨anteilsbetrag b a g, rfl, anteil_hoechstens_ganzes b a g h⟩

/-- **Befund (§ 1204 Abs 2):** Rechenschaft ab dem Schluss des Geschäftsjahres, nicht früher. -/
theorem rechenschaft_ab_geschaeftsjahresende :
    rechenschaftVerlangbar ⟨2027, 12, 31⟩ ⟨2027, 12, 30⟩ = false ∧ rechenschaftVerlangbar ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = true := by
  decide +kernel

/-- Beispiele: Gewinn 1 200 Cent mit Beteiligung 1 von 4 ergibt 300; Verlust 1 200 ebenso 300 Verlust. -/
theorem ergebnis_beispiele :
    ergebnisanteil (.gewinn 1200) 1 4 = .gewinn 300 ∧ ergebnisanteil (.verlust 1200) 1 4 = .verlust 300 := by
  decide

/-! ## Fortsetzung mit den Erben (§ 1205) -/

/-- § 1205 Abs 3: Beginn der Dreimonatsfrist der Erben. Normal die Einantwortung; ist der Erbe geschäftsunfähig und kein gesetzlicher Vertreter bestellt, ab der Bestellung oder dem Eintritt der Geschäftsfähigkeit (`ereignis`, Annahme 4),
frühestens ab der Einantwortung. `none`: Die Frist läuft noch nicht. -/
def fristbeginn (einantwortung : Datum) (geschaeftsunfaehig : Bool) (ereignis : Option Datum) : Option Datum :=
  if geschaeftsunfaehig then
    ereignis.map (fun e => if Datum.le e einantwortung then einantwortung else e)
  else some einantwortung

/-- § 1205 Abs 3 Satz 1: Können die Erben ihre Rechte am Stichtag noch geltend machen? Läuft die Frist noch nicht, ja. -/
def erbenRechteMoeglich (einantwortung : Datum) (geschaeftsunfaehig : Bool) (ereignis : Option Datum) (stichtag : Datum) : Bool :=
  match fristbeginn einantwortung geschaeftsunfaehig ereignis with
  | none => true
  | some b => Datum.le stichtag (Datum.plusMonate b 3)

/-- § 1205 Abs 4: Scheidet innerhalb der Frist des Abs 3 der Erbe aus der Gesellschaft aus, wird die Gesellschaft aufgelöst oder die Kommanditistenstellung eingeräumt, haftet er für die bis dahin entstandenen Verbindlichkeiten nur nach den
Vorschriften über die Erbenhaftung. `true`: Abs 4 greift; `false` heißt: Abs 4 trifft keine Aussage (siehe `ABGB.Gesellschaft` zu § 1202). -/
def erbenhaftungBeschraenkt (innerhalbFrist ausgeschieden aufgeloest kommanditistEingeraeumt : Bool) : Bool :=
  innerhalbFrist && (ausgeschieden || aufgeloest || kommanditistEingeraeumt)

/-- **Befund (§ 1205 Abs 3 Satz 1):** Bei einem geschäftsfähigen Erben läuft die Frist ab Einantwortung und endet drei Monate danach. -/
theorem frist_ab_einantwortung (e : Datum) (ereignis : Option Datum) (st : Datum) :
    erbenRechteMoeglich e false ereignis st = Datum.le st (Datum.plusMonate e 3) := by
  simp [erbenRechteMoeglich, fristbeginn]

/-- **Befund (§ 1205 Abs 3 Satz 2):** Ist der Erbe geschäftsunfähig und gibt es weder Bestellung noch Eintritt der Geschäftsfähigkeit, läuft die Frist nicht, die Rechte bleiben jederzeit möglich. -/
theorem unfaehig_ohne_ereignis_laeuft_nicht (e st : Datum) : erbenRechteMoeglich e true none st = true := by
  simp [erbenRechteMoeglich, fristbeginn]

/-- **Befund (§ 1205 Abs 3 Satz 2):** Tritt das Ereignis erst nach der Einantwortung ein, läuft die Frist ab dem Ereignis. -/
theorem unfaehig_ereignis_nach_einantwortung (e z st : Datum) (h : Datum.le z e = false) :
    erbenRechteMoeglich e true (some z) st = Datum.le st (Datum.plusMonate z 3) := by
  simp [erbenRechteMoeglich, fristbeginn, h]

/-- **Befund (§ 1205 Abs 3 Satz 2):** Liegt das Ereignis vor oder an der Einantwortung, läuft die Frist ab der Einantwortung. -/
theorem unfaehig_ereignis_vor_einantwortung (e z st : Datum) (h : Datum.le z e = true) :
    erbenRechteMoeglich e true (some z) st = Datum.le st (Datum.plusMonate e 3) := by
  simp [erbenRechteMoeglich, fristbeginn, h]

/-- **Befund (§ 1205 Abs 4):** Außerhalb der Frist greift die Beschränkung der Erbenhaftung nicht. -/
theorem erbenhaftung_nur_in_frist (a b c : Bool) : erbenhaftungBeschraenkt false a b c = false := by
  simp [erbenhaftungBeschraenkt]

/-- Beispiele (Grenzen): Einantwortung am 1. 3. 2027: Rechte bis 1. 6. 2027, am 2. 6. nicht mehr; geschäftsunfähiger Erbe, Vertreter am 10. 5. 2027 bestellt: Frist bis 10. 8. 2027; Erbe vor Einantwortung geschäftsfähig geworden: Frist ab Einantwortung;
Haftungsbeschränkung nur bei Ausscheiden, Auflösung oder Kommanditistenstellung in der Frist. -/
theorem erben_beispiele :
    erbenRechteMoeglich ⟨2027, 3, 1⟩ false none ⟨2027, 6, 1⟩ = true ∧ erbenRechteMoeglich ⟨2027, 3, 1⟩ false none ⟨2027, 6, 2⟩ = false ∧
    erbenRechteMoeglich ⟨2027, 3, 1⟩ true (some ⟨2027, 5, 10⟩) ⟨2027, 8, 10⟩ = true ∧ erbenRechteMoeglich ⟨2027, 3, 1⟩ true (some ⟨2027, 5, 10⟩) ⟨2027, 8, 11⟩ = false ∧
    erbenRechteMoeglich ⟨2027, 3, 1⟩ true (some ⟨2027, 2, 1⟩) ⟨2027, 6, 2⟩ = false := by
  decide +kernel

/-- Beispiele zur Haftung: in der Frist ausgeschieden: beschränkt; in der Frist, aber nichts davon: Abs 4 greift nicht. -/
theorem erbenhaftung_beispiele :
    erbenhaftungBeschraenkt true true false false = true ∧ erbenhaftungBeschraenkt true false true false = true ∧
    erbenhaftungBeschraenkt true false false true = true ∧ erbenhaftungBeschraenkt true false false false = false := by
  decide

end AustrianLawLean.ABGB.GesbRNachfolge
