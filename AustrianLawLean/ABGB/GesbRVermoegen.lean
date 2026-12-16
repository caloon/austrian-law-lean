import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesellschaft bürgerlichen Rechts: Name, Gesellschaftsvermögen, Einbringung, Vermögensordnung (§§ 1177 bis 1180 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1177 (`NOR40165224`, „Gesellschaftsname“), § 1178 (`NOR40165225`, „Gesellschaftsvermögen“), § 1179 (`NOR40165226`, „Einbringung des Gesellschaftsvermögens“),
§ 1180 (`NOR40165227`, „Vermögensordnung“). Zur Gründung, Außengesellschaft und Haftung siehe `ABGB.Gesellschaft`, zum Miteigentum `ABGB.Miteigentum`, zur Rückgabe überlassener
Sachen bei Ausscheiden und Liquidation `ABGB.GesbRNachfolge` und `ABGB.GesbRLiquidation`.

Zitate:
* **§ 1177 ABGB:** „(1) Wenn die Gesellschafter unter einem gemeinsamen Namen auftreten, muss dieser auf das Bestehen einer solchen Gesellschaft hindeuten, zur Kennzeichnung der Gesellschaft geeignet sein und Unterscheidungskraft besitzen. Er darf über die Verhältnisse der Gesellschaft nicht in die Irre führen. (2) Wer in Angelegenheiten der Gesellschaft für alle Gesellschafter gemeinsam auftritt, hat jedem, der ein rechtliches Interesse daran hat, die Identität und die Anschrift der Gesellschafter offenzulegen.“
* **§ 1178 ABGB:** „(1) Zum Gesellschaftsvermögen gehören das der Gesellschaft gewidmete Eigentum, die sonstigen gesellschaftsbezogenen Sachenrechte, die gesellschaftsbezogenen Vertragsverhältnisse, Forderungen und Verbindlichkeiten und die gesellschaftsbezogenen Immaterialgüterrechte sowie der jeweils daraus verschaffte Nutzen, die daraus gewonnenen Früchte und alles, was an Stelle bestehender Vermögenswerte zufließt. (2) Vom Gesellschaftsvermögen zu unterscheiden ist das sonstige Vermögen der einzelnen Gesellschafter. Gegen eine Forderung, die zum Gesellschaftsvermögen gehört, kann der Schuldner nicht mit einer ihm gegen einen einzelnen Gesellschafter zustehenden Forderung aufrechnen.“
* **§ 1179 ABGB:** „(1) Der Gesellschaftsvertrag ist ein Titel für die Bildung und den Erwerb von Gesellschaftsvermögen. Dessen Einbringung bedarf der jeweils allgemein erforderlichen Übergabe oder Verfügung. (2) Wenn nach dem Gesellschaftsvertrag das ganze Vermögen einzubringen ist, so ist darunter nur das gegenwärtige zu verstehen. Soll aber auch das künftige Vermögen eingebracht werden, so ist darunter nicht das geerbte oder das geschenkte zu verstehen.“
* **§ 1180 ABGB:** „(1) Soweit nichts anderes vereinbart ist, stehen körperliche Sachen, die von Gesellschaftern in das Gesellschaftsvermögen übertragen oder für das Gesellschaftsvermögen (§ 1178 Abs. 1) erworben worden sind, im Miteigentum der Gesellschafter; unkörperliche Sachen, insbesondere schuldrechtliche Forderungen, sind den Gesellschaftern zur gesamten Hand zugeordnet. (2) Im Gesellschaftsvertrag können der Gesellschaft Sachen auch bloß zum Gebrauch zur Verfügung gestellt oder im Innenverhältnis so behandelt werden, als ob sie allen gemeinsam gehörten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1177 (2 Treffer, beide gelesen), § 1178 (1 Treffer, gelesen), § 1179 (0 Treffer), § 1180 (2 Treffer, beide gelesen).
Nicht abgefragt: VwGH und VfGH.
* **Keine Übernahme:** **OGH RS0099294** (`ECLI:AT:OGH0002:1986:RS0099294`) und **RS0026100** (`ECLI:AT:OGH0002:1961:RS0026100`) betreffen die Gütergemeinschaft zwischen Ehegatten und die Erwerbsgesellschaft nach den
  früheren §§ 1177, 1178 und 1180 (RS0026100: aus § 1180 ergebe sich, dass bei der Gütergemeinschaft nur die Vorschriften der §§ 1177 und 1178 über Umfang und Form anzuwenden seien). Das ist ein anderer Regelungsgegenstand als
  der heutige Text über Name, Vermögen und Vermögensordnung; die Rechtssätze sind zum alten Text ergangen und werden nicht übernommen. **OGH RS0109668** (`ECLI:AT:OGH0002:1998:RS0109668`): »§ 914 ABGB gilt auch für die
  Auslegung von Gesellschaftsverträgen. Dabei ist insbesondere der dem Gesellschaftsrecht eigene Treuegedanke unter Bedachtnahme auf die berechtigten Belange aller Beteiligten zu berücksichtigen.« Das betrifft die Auslegung, nicht die
  Regeln dieses Moduls.
* **Zur Einbringung unter § 1182 abgefragt (und dem heutigen § 1180 Abs 2 nahe):** **OGH RS0022088** (`ECLI:AT:OGH0002:1986:RS0022088`, Normen § 1182, § 1215 in alter Zählung): Werde eine körperliche Sache »quoad sortem« eingebracht, falle sie bei Auflösung im
  Zweifel nicht an den Eigentümer, sondern in die Liquidationsmasse; nur Sachen, die bloß »quoad usum« zur Verfügung gestellt wurden, fielen an den Eigentümer zurück. Das ist eine **Analogie** zum heutigen § 1180 Abs 2 (der Rechtssatz
  ist zum alten Text ergangen); das Modell lässt die Einbringung im Innenverhältnis wie gemeinsame Sachen ausdrücklich offen (`rueckgabeAnEigentuemer`).

## Befunde

* **§ 1177 Abs 1: Der Name ist zulässig, wenn er auf die Gesellschaft hindeutet, zur Kennzeichnung geeignet ist, Unterscheidungskraft hat und nicht irreführt (`name_zulaessig_gdw`, `irrefuehrender_name_unzulaessig`, `namen_beispiele`).**
* **§ 1178 Abs 2 Satz 2: Gegen eine Forderung des Gesellschaftsvermögens kann der Schuldner nicht mit einer Forderung gegen einen einzelnen Gesellschafter aufrechnen (`aufrechnung_nicht_ohne_gesellschaftsforderung`,
  `aufrechnung_ausgeschlossen_beispiele`).**
* **§ 1178 Abs 1: Eine ausdrücklich genannte Art von Gegenständen gehört nur dazu, wenn sie gesellschaftsbezogen oder gewidmet ist; eine nicht genannte Art ist offen (`nicht_gesellschaftsbezogen_nicht_vermoegen`, `sonstiges_offen`).**
* **§ 1179 Abs 1: Der Gesellschaftsvertrag allein bringt kein Vermögen ein; es braucht Titel und Übergabe oder Verfügung (`ohne_modus_nicht_eingebracht`, `titel_und_modus_genuegen`).**
* **§ 1179 Abs 2: „Ganzes Vermögen“ meint das gegenwärtige; wird auch das künftige eingebracht, fällt Geerbtes und Geschenktes aus (`ganzes_vermoegen_nur_gegenwaertiges`, `kuenftiges_ohne_erbe_und_geschenk`, `einbringung_beispiele`).**
* **§ 1180 Abs 1: Ohne Abrede stehen körperliche Sachen im Miteigentum, unkörperliche zur gesamten Hand; eine Abrede geht vor (`abrede_geht_vor`, `ohne_abrede_koerperlich_miteigentum`, `ohne_abrede_unkoerperlich_gesamte_hand`).**
* **§ 1180 Abs 2: Zum Gebrauch überlassene Sachen sind zurückzugeben; zur Behandlung im Innenverhältnis als gemeinsame Sachen sagt der Wortlaut nichts, das Modell lässt es offen (`gebrauch_rueckgabe_ja`,
  `innenverhaeltnis_rueckgabe_offen`, `rueckgabe_beispiele`).**

**Annahmen:** (1) Ob ein Gegenstand „gesellschaftsbezogen“ oder „der Gesellschaft gewidmet“ ist, ob der Name auf die Gesellschaft hindeutet, geeignet ist, Unterscheidungskraft hat oder irreführt, und ob ein rechtliches Interesse
besteht, sind Wertungen (`ja`, `nein`, `offen`). (2) Die Aufzählung des § 1178 Abs 1 wird als Aufzählung geführt; ob sie abschließend ist, sagt der Wortlaut nicht (`sonstiges` ist offen). (3) Die Rückgabe nach § 1180 Abs 2
folgt den Vorschriften über die Auseinandersetzung (§ 1203 Abs 1, § 1216c Abs 2), die „zur Benutzung überlassene“ Sachen betreffen.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * § 1177 Abs 2 verlangt, dass offengelegt wird, wer „in Angelegenheiten der Gesellschaft für alle Gesellschafter gemeinsam auftritt“; die Rechtsfolge einer unterlassenen Offenlegung nennt der Wortlaut nicht, das Modell antwortet nur, ob eine Pflicht besteht.
  * § 1178 Abs 1 nennt „das der Gesellschaft gewidmete Eigentum“ und „sonstigen gesellschaftsbezogenen Sachenrechte“; was „gewidmet“ oder „gesellschaftsbezogen“ heißt, sagt der Wortlaut nicht.
  * § 1180 Abs 2 nennt zwei Möglichkeiten (zum Gebrauch überlassen; im Innenverhältnis wie gemeinsame Sachen behandelt); die zweite hat im Wortlaut keine Rückgabefolge; das Modell lässt sie offen. Die Analogie zum alten Text (RS0022088) steht oben.
* Die Form der Einbringung im Einzelnen (Notariatsakt, Grundbuch) und Bewertungsfragen; die Gesamtrechtsnachfolge nach den §§ 1206, 1215 (siehe `ABGB.GesbRUmwandlung`, `ABGB.GesbRAufloesung`); die Gesellschafterhaftung (siehe `ABGB.Gesellschaft`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1177 bis 1180 ABGB | `name_zulaessig_gdw`, `aufrechnung_nicht_ohne_gesellschaftsforderung`, `titel_und_modus_genuegen`, `ganzes_vermoegen_nur_gegenwaertiges`, `ohne_abrede_koerperlich_miteigentum`

namespace AustrianLawLean.ABGB.GesbRVermoegen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gesellschaftsname und Offenlegung (§ 1177) -/

/-- § 1177 Abs 1: Der gemeinsame Name muss auf das Bestehen einer solchen Gesellschaft hindeuten (`hinweis`), zur Kennzeichnung geeignet sein (`kennzeichnung`) und Unterscheidungskraft besitzen
(`unterscheidung`); er darf über die Verhältnisse der Gesellschaft nicht in die Irre führen (`irrefuehrend`). Ergebnis: Ist der Name zulässig? -/
def namenZulaessig (hinweis kennzeichnung unterscheidung irrefuehrend : Wertung) : Wertung :=
  ((hinweis.und kennzeichnung).und unterscheidung).und irrefuehrend.nicht

/-- § 1177 Abs 2: Wer in Angelegenheiten der Gesellschaft für alle Gesellschafter gemeinsam auftritt, hat jedem, der ein rechtliches Interesse daran hat, Identität und Anschrift der Gesellschafter offenzulegen.
Ergebnis: Besteht die Pflicht gegenüber dieser Person? -/
def offenlegungspflicht (trittFuerAlleAuf : Bool) (rechtlichesInteresse : Wertung) : Wertung :=
  (ofBool trittFuerAlleAuf).und rechtlichesInteresse

/-- **Befund (§ 1177 Abs 1):** Der Name ist genau dann feststehend zulässig, wenn alle drei Eigenschaften feststehen und er nicht irreführt. -/
theorem name_zulaessig_gdw (a b c d : Wertung) :
    namenZulaessig a b c d = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja ∧ d = .nein := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [namenZulaessig, Wertung.und, Wertung.nicht]

/-- **Befund (§ 1177 Abs 1 Satz 2):** Ein Name, der feststehend in die Irre führt, ist unzulässig, auch wenn er sonst alle Anforderungen erfüllt. -/
theorem irrefuehrender_name_unzulaessig : namenZulaessig .ja .ja .ja .ja = .nein := by decide

/-- Beispiele (Grenzen): ein Name ohne Hinweis auf die Gesellschaft ist unzulässig; ist die Unterscheidungskraft offen, bleibt das Ergebnis offen; Offenlegung nur, wenn jemand für alle auftritt und ein rechtliches Interesse besteht. -/
theorem namen_beispiele :
    namenZulaessig .ja .ja .ja .nein = .ja ∧ namenZulaessig .nein .ja .ja .nein = .nein ∧
    namenZulaessig .ja .ja .offen .nein = .offen ∧
    offenlegungspflicht true .ja = .ja ∧ offenlegungspflicht false .ja = .nein ∧ offenlegungspflicht true .nein = .nein := by
  decide

/-! ## Gesellschaftsvermögen (§ 1178) -/

/-- Arten von Gegenständen nach § 1178 Abs 1. -/
inductive Gegenstand where
  /-- Das der Gesellschaft gewidmete Eigentum. -/
  | gewidmetesEigentum
  /-- Sonstige gesellschaftsbezogene Sachenrechte. -/
  | sachenrecht
  /-- Gesellschaftsbezogene Vertragsverhältnisse. -/
  | vertragsverhaeltnis
  /-- Gesellschaftsbezogene Forderungen. -/
  | forderung
  /-- Gesellschaftsbezogene Verbindlichkeiten. -/
  | verbindlichkeit
  /-- Gesellschaftsbezogene Immaterialgüterrechte. -/
  | immaterialgueterrecht
  /-- Der daraus verschaffte Nutzen und die daraus gewonnenen Früchte. -/
  | nutzenOderFrucht
  /-- Was an Stelle bestehender Vermögenswerte zufließt. -/
  | ersatz
  /-- Ein Gegenstand, der in der Aufzählung nicht genannt ist. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 1178 Abs 1 und 2 Satz 1: Gehört der Gegenstand zum Gesellschaftsvermögen? `bezug`: Ist er gewidmet bzw. gesellschaftsbezogen (bei Nutzen, Früchten und Ersatz: stammt er aus Gesellschaftsvermögen)?
`ja`: gehört dazu; `nein`: sonstiges Vermögen des Gesellschafters (Abs 2 Satz 1); `offen`: nicht entschieden. Ein nicht aufgezählter Gegenstand bleibt offen. -/
def gehoertZumGesellschaftsvermoegen (g : Gegenstand) (bezug : Wertung) : Wertung :=
  match g with
  | .sonstiges => .offen
  | _ => bezug

/-- § 1178 Abs 2 Satz 2: Gegen eine Forderung, die zum Gesellschaftsvermögen gehört, kann der Schuldner nicht mit einer Forderung gegen einen einzelnen Gesellschafter aufrechnen. Ergebnis: Ist die Aufrechnung nach
dieser Vorschrift ausgeschlossen? (`nein` heißt nur: nicht nach § 1178 Abs 2; die sonstigen Voraussetzungen der Aufrechnung sind nicht modelliert.) -/
def aufrechnungAusgeschlossen (forderungImGesellschaftsvermoegen : Wertung) (gegenforderungGegenEinzelnenGesellschafter : Bool) : Wertung :=
  forderungImGesellschaftsvermoegen.und (ofBool gegenforderungGegenEinzelnenGesellschafter)

/-- **Befund (§ 1178 Abs 1):** Ist ein aufgezählter Gegenstand nicht gesellschaftsbezogen, gehört er nicht zum Gesellschaftsvermögen. -/
theorem nicht_gesellschaftsbezogen_nicht_vermoegen (g : Gegenstand) (h : g ≠ .sonstiges) :
    gehoertZumGesellschaftsvermoegen g .nein = .nein := by
  cases g <;> simp_all [gehoertZumGesellschaftsvermoegen]

/-- **Befund (§ 1178 Abs 1):** Ein nicht aufgezählter Gegenstand bleibt offen, was immer zum Bezug gesagt wird. -/
theorem sonstiges_offen (b : Wertung) : gehoertZumGesellschaftsvermoegen .sonstiges b = .offen := rfl

/-- **Befund (§ 1178 Abs 2 Satz 2):** Gehört die Forderung nicht zum Gesellschaftsvermögen oder richtet sich die Gegenforderung nicht gegen einen einzelnen Gesellschafter, ist die Aufrechnung nicht nach § 1178 Abs 2 ausgeschlossen. -/
theorem aufrechnung_nicht_ohne_gesellschaftsforderung (b : Bool) :
    aufrechnungAusgeschlossen .nein b = .nein ∧ aufrechnungAusgeschlossen .ja false = .nein := by
  cases b <;> decide

/-- Beispiele (Grenzen): Forderung im Gesellschaftsvermögen und Gegenforderung gegen einen Gesellschafter: ausgeschlossen; ob die Forderung dazugehört, offen: offen. -/
theorem aufrechnung_ausgeschlossen_beispiele :
    aufrechnungAusgeschlossen .ja true = .ja ∧ aufrechnungAusgeschlossen .offen true = .offen := by
  decide

/-! ## Einbringung (§ 1179) -/

/-- § 1179 Abs 1: Der Gesellschaftsvertrag ist ein Titel für die Bildung und den Erwerb von Gesellschaftsvermögen; die Einbringung bedarf der allgemein erforderlichen Übergabe oder Verfügung. Ergebnis: Ist die Sache eingebracht? -/
def eingebracht (titelGesellschaftsvertrag uebergabeOderVerfuegung : Bool) : Bool :=
  titelGesellschaftsvertrag && uebergabeOderVerfuegung

/-- Zeitlicher Umfang einer Zusage, „das ganze Vermögen“ einzubringen (§ 1179 Abs 2). -/
inductive Zusage where
  /-- Das ganze Vermögen ist einzubringen (Satz 1). -/
  | ganzesVermoegen
  /-- Das ganze Vermögen ist einzubringen und auch das künftige (Satz 2). -/
  | ganzesVermoegenMitKuenftigem
  deriving DecidableEq, Repr

/-- Wie ein Vermögenswert zum Gesellschafter kam. -/
inductive Erwerbsart where
  /-- Zum Zeitpunkt der Zusage schon vorhanden. -/
  | gegenwaertig
  /-- Später durch Arbeit, Kauf oder Ähnliches erworben. -/
  | kuenftigSonst
  /-- Später geerbt. -/
  | kuenftigGeerbt
  /-- Später geschenkt. -/
  | kuenftigGeschenkt
  deriving DecidableEq, Repr

/-- § 1179 Abs 2: Ist der Vermögenswert nach der Zusage einzubringen? -/
def einzubringen (z : Zusage) (e : Erwerbsart) : Bool :=
  match z, e with
  | _, .gegenwaertig => true
  | .ganzesVermoegen, _ => false
  | .ganzesVermoegenMitKuenftigem, .kuenftigSonst => true
  | .ganzesVermoegenMitKuenftigem, .kuenftigGeerbt => false
  | .ganzesVermoegenMitKuenftigem, .kuenftigGeschenkt => false

/-- **Befund (§ 1179 Abs 1):** Ohne Übergabe oder Verfügung ist nichts eingebracht, auch wenn der Gesellschaftsvertrag besteht. -/
theorem ohne_modus_nicht_eingebracht (t : Bool) : eingebracht t false = false := by
  cases t <;> rfl

/-- **Befund (§ 1179 Abs 1):** Mit Titel und Übergabe oder Verfügung ist die Sache eingebracht. -/
theorem titel_und_modus_genuegen : eingebracht true true = true := rfl

/-- **Befund (§ 1179 Abs 2 Satz 1):** Mit „das ganze Vermögen“ ist nur das gegenwärtige gemeint. -/
theorem ganzes_vermoegen_nur_gegenwaertiges (e : Erwerbsart) :
    einzubringen .ganzesVermoegen e = true ↔ e = .gegenwaertig := by
  cases e <;> simp [einzubringen]

/-- **Befund (§ 1179 Abs 2 Satz 2):** Wird auch das künftige Vermögen eingebracht, gehören das Geerbte und das Geschenkte nicht dazu, wohl aber sonst später Erworbenes. -/
theorem kuenftiges_ohne_erbe_und_geschenk :
    einzubringen .ganzesVermoegenMitKuenftigem .kuenftigGeerbt = false ∧
    einzubringen .ganzesVermoegenMitKuenftigem .kuenftigGeschenkt = false ∧
    einzubringen .ganzesVermoegenMitKuenftigem .kuenftigSonst = true := by
  decide

/-- Beispiele (Grenzen): Gegenwärtiges ist immer einzubringen; später Erworbenes nur bei Zusage des Künftigen. -/
theorem einbringung_beispiele :
    einzubringen .ganzesVermoegen .gegenwaertig = true ∧ einzubringen .ganzesVermoegen .kuenftigSonst = false ∧
    einzubringen .ganzesVermoegenMitKuenftigem .gegenwaertig = true ∧ eingebracht true false = false := by
  decide

/-! ## Vermögensordnung (§ 1180) -/

/-- Wem die Gegenstände des Gesellschaftsvermögens zugeordnet sind (§ 1180 Abs 1). -/
inductive Zuordnung where
  /-- Im Miteigentum der Gesellschafter (körperliche Sachen). -/
  | miteigentum
  /-- Zur gesamten Hand (unkörperliche Sachen, insbesondere schuldrechtliche Forderungen). -/
  | gesamteHand
  /-- Wie vereinbart. -/
  | wieVereinbart
  deriving DecidableEq, Repr

/-- § 1180 Abs 1: Soweit nichts anderes vereinbart ist, stehen körperliche Sachen im Miteigentum, unkörperliche zur gesamten Hand der Gesellschafter. -/
def zuordnung (koerperlich andersVereinbart : Bool) : Zuordnung :=
  if andersVereinbart then .wieVereinbart
  else if koerperlich then .miteigentum
  else .gesamteHand

/-- Wie die Sache der Gesellschaft zur Verfügung steht (§ 1180 Abs 2). -/
inductive Einbringungsart where
  /-- In das Gesellschaftsvermögen übertragen (§ 1180 Abs 1). -/
  | uebertragen
  /-- Bloß zum Gebrauch zur Verfügung gestellt (§ 1180 Abs 2, „quoad usum“). -/
  | gebrauch
  /-- Im Innenverhältnis so behandelt, als ob sie allen gemeinsam gehörten (§ 1180 Abs 2, „quoad sortem“). -/
  | innenverhaeltnisGemeinsam
  deriving DecidableEq, Repr

/-- Ist die Sache bei der Auseinandersetzung dem Eigentümer zurückzugeben? Zum Gebrauch Überlassenes ja (§ 1203 Abs 1, § 1216c Abs 2: „zur Benutzung überlassen“); Übertragenes nein (es gehört zum Gesellschaftsvermögen);
das Innenverhältnis-Gemeinsame nennt der Wortlaut nicht: offen (siehe oben, RS0022088 als Analogie). -/
def rueckgabeAnEigentuemer : Einbringungsart → Wertung
  | .uebertragen => .nein
  | .gebrauch => .ja
  | .innenverhaeltnisGemeinsam => .offen

/-- **Befund (§ 1180 Abs 1):** Eine Abrede geht der gesetzlichen Zuordnung vor, gleich ob die Sache körperlich ist. -/
theorem abrede_geht_vor (k : Bool) : zuordnung k true = .wieVereinbart := by
  cases k <;> rfl

/-- **Befund (§ 1180 Abs 1):** Ohne Abrede stehen körperliche Sachen im Miteigentum. -/
theorem ohne_abrede_koerperlich_miteigentum : zuordnung true false = .miteigentum := rfl

/-- **Befund (§ 1180 Abs 1):** Ohne Abrede sind unkörperliche Sachen, insbesondere schuldrechtliche Forderungen, den Gesellschaftern zur gesamten Hand zugeordnet. -/
theorem ohne_abrede_unkoerperlich_gesamte_hand : zuordnung false false = .gesamteHand := rfl

/-- **Befund (§ 1180 Abs 2):** Eine nur zum Gebrauch überlassene Sache ist zurückzugeben. -/
theorem gebrauch_rueckgabe_ja : rueckgabeAnEigentuemer .gebrauch = .ja := rfl

/-- **Befund (§ 1180 Abs 2):** Bei Behandlung im Innenverhältnis wie gemeinsame Sachen sagt der Wortlaut nichts über die Rückgabe; das Ergebnis bleibt offen. -/
theorem innenverhaeltnis_rueckgabe_offen : rueckgabeAnEigentuemer .innenverhaeltnisGemeinsam = .offen := rfl

/-- Beispiele (Grenzen): übertragene Sache: keine Rückgabe; Gebrauch: Rückgabe; Innenverhältnis: offen. -/
theorem rueckgabe_beispiele :
    rueckgabeAnEigentuemer .uebertragen = .nein ∧ rueckgabeAnEigentuemer .gebrauch = .ja ∧
    rueckgabeAnEigentuemer .innenverhaeltnisGemeinsam = .offen := by
  decide

end AustrianLawLean.ABGB.GesbRVermoegen
