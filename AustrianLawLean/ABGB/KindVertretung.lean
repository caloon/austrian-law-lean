import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Obsorge

/-!
# Gesetzliche Vertretung des Kindes: Alleinvertretung, Zustimmung des anderen Elternteils, Genehmigung, Vertretung im Zivilverfahren (§§ 167, 169 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 167 (`NOR40146779`), § 169 (`NOR40146781`). Wer mit der Obsorge betraut ist, steht in `ABGB.Obsorge`; das Vermögen des Kindes in `KindVermoegen`; die Vertretung durch den Kinder- und Jugendhilfeträger in `KjhtAufgaben`.

Zitate:
* **§ 167 Abs 1 ABGB:** „Sind beide Eltern mit der Obsorge betraut, so ist jeder Elternteil für sich allein berechtigt und verpflichtet, das Kind zu vertreten; seine Vertretungshandlung ist selbst dann rechtswirksam, wenn der andere Elternteil mit ihr nicht einverstanden ist.“
* **§ 167 Abs 2 ABGB:** „Vertretungshandlungen und Einwilligungen eines Elternteils, die die Änderung des Vornamens oder des Familiennamens, den Eintritt in eine Kirche oder Religionsgesellschaft und den Austritt aus einer solchen, die Übergabe in fremde Pflege, den Erwerb einer Staatsangehörigkeit oder den Verzicht auf eine solche, die vorzeitige Lösung eines Lehr-, Ausbildungs- oder Dienstvertrags und die Anerkennung der Vaterschaft zu einem unehelichen Kind betreffen, bedürfen zu ihrer Rechtswirksamkeit der Zustimmung des anderen obsorgebetrauten Elternteils. Dies gilt nicht für die Entgegennahme von Willenserklärungen und Zustellstücken.“
* **§ 167 Abs 3 ABGB:** „Vertretungshandlungen und Einwilligungen eines Elternteils in Vermögensangelegenheiten bedürfen zu ihrer Rechtswirksamkeit der Zustimmung des anderen obsorgebetrauten Elternteils und der Genehmigung des Gerichtes, sofern die Vermögensangelegenheit nicht zum ordentlichen Wirtschaftsbetrieb gehört. Unter dieser Voraussetzung gehören dazu besonders die Veräußerung oder Belastung von Liegenschaften, die Gründung, der, auch erbrechtliche, Erwerb, die Umwandlung, Veräußerung oder Auflösung sowie die Änderung des Gegenstandes eines Unternehmens, der, auch erbrechtliche, Eintritt in eine oder die Umwandlung einer Gesellschaft oder Genossenschaft, der Verzicht auf ein Erbrecht, die unbedingte Annahme oder die Ausschlagung einer Erbschaft, die Annahme einer mit Belastungen verbundenen Schenkung oder die Ablehnung eines Schenkungsanbots, die Anlegung von Geld mit Ausnahme der in den §§ 216 und 217 geregelten Arten sowie die Erhebung einer Klage und alle verfahrensrechtlichen Verfügungen, die den Verfahrensgegenstand an sich betreffen. Dies gilt nicht für die Entgegennahme von Willenserklärungen und Zustellstücken.“
* **§ 169 Abs 1 ABGB:** „In zivilgerichtlichen Verfahren ist nur ein obsorgebetrauter Elternteil allein zur Vertretung des Kindes berechtigt; solange sich die Eltern nicht auf den anderen Elternteil einigen oder das Gericht nach § 181 diesen oder einen Dritten als Vertreter bestimmt, ist Vertreter derjenige Elternteil, der die erste Verfahrenshandlung setzt.“
* **§ 169 Abs 2 ABGB:** „Die nach § 167 erforderliche Zustimmung des anderen Elternteils und Genehmigung des Gerichtes gelten für das ganze Verfahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §167"` (41 Treffer, die ersten zehn gelesen) und `"ABGB §169"` (14 Treffer, die ersten zehn gelesen; alle zum § 169 der Fassung vor 2013, Erziehungsrecht der unehelichen Mutter, nicht verwertet). Zu § 167 sind die Rechtssätze mit „idF KindNamRÄG 2013“ in der Normenzeile verwertet; sie führen den früheren § 154 Abs 3 als „nunmehr § 167 Abs 3“. Nicht abgefragt: VwGH, VfGH.
* **OGH RS0048176** (3Ob522/92, zuletzt 8Ob36/26s, `ECLI:AT:OGH0002:1992:RS0048176`, § 167 Abs 3 idF KindNamRÄG 2013): »Ein Rechtsgeschäft darf durch das Pflegschaftsgericht nur genehmigt werden, wenn der Abschluss im Interesse des Pflegebefohlenen liegt und somit dem Wohl des Pflegebefohlenen entspricht. Dies ist der Fall, wenn das Vermögen des Pflegebefohlenen vermehrt wird (vgl § 149 Abs 1 ABGB). Die angeführte Voraussetzung ist aber nicht erfüllt, wenn eine Verminderung des Vermögens des Pflegebefohlenen nicht ausgeschlossen werden kann.«
* **OGH RS0048142** (3Ob563/86, zuletzt 6Ob64/25t, `ECLI:AT:OGH0002:1986:RS0048142`, § 167 Abs 3 idF KindNamRÄG 2013): »Bei der durch das Gesetz nicht ausdrücklich geregelten Frage, wann die Erhebung der Klage zu genehmigen oder die Genehmigung zu versagen ist, ist auf den Einzelfall abzustellen, eine grobe Vorprüfung der Erfolgsaussichten anzustellen und vor allem das Wohl des Kindes bestimmend.«
* **OGH RS0129074** (1Ob245/12d, zuletzt 2Ob129/24w, `ECLI:AT:OGH0002:2013:RS0129074`): ‚Für Vertretungshandlungen des Kurators ist nicht die ‑ auf die Vertretung durch die Erben (Gesamtrechtsnachfolger) zugeschnittene ‑ Regelung des § 810 Abs 2 ABGB einschlägig, sondern vielmehr § 167 Abs 3 ABGB idF KindNamRÄG 2013 (sinngemäß) anzuwenden, der die Fremdvertretung nicht (ausreichend) Geschäftsfähiger regelt.‘
* **OGH RS0134264** (6Ob143/22f, 25. 1. 2023, `ECLI:AT:OGH0002:2023:RS0134264`, § 167 Abs 3 idF KindNamRÄG 2013): ‚Bei Vermögensangelegenheiten, die nicht zum ordentlichen Wirtschaftsbetrieb gehören, bedürfen Vertretungshandlungen minderjähriger Erben für den ruhenden Nachlass unabhängig von der verlassenschaftsgerichtlichen Genehmigung der Genehmigung durch das Pflegschaftsgericht.‘ (Nachlassfälle, nicht modelliert.)
* **OGH RS0048110** (6Ob541/93, zuletzt 6Ob120/25b, `ECLI:AT:OGH0002:1993:RS0048110`; die Normenzeile nennt § 154a der früheren Fassung, § 212 Abs 4 und § 208 Abs 4 idF KindNamRÄG 2013; Verfahrensvertretung nach dem Muster des § 169 Abs 1): ‚Das durch Zuvorkommen begründete alleinige Vertretungsrecht gilt in einer Pflegschaft für das Verfahren über einen Antrag bis zu dessen rechtskräftiger Beendigung.‘ Der Rechtssatz sagt weiter, dass der Vertretungsmangel eines ausgeschlossenen Vertreters durch Einigung nachträglich saniert werden kann (nicht modelliert).

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Lesart führt:**
* § 167 Abs 3 verlangt für Vermögensangelegenheiten „der Zustimmung des anderen obsorgebetrauten Elternteils und der Genehmigung des Gerichtes“. Ob die Genehmigung des Gerichts auch erforderlich ist, wenn nur ein Elternteil mit der Obsorge betraut ist (also kein anderer obsorgebetrauter Elternteil zustimmen kann), sagt der Wortlaut nicht ausdrücklich. Das Modell führt beide Lesarten (`LesartGenehmigung`); sie weichen nur bei Alleinobsorge und außerordentlichen Vermögensangelegenheiten ab (`lesarten_weichen_nur_ab`).
* § 167 Abs 2 und 3 sagen „bedürfen zu ihrer Rechtswirksamkeit“; das Modell führt „wirksam“ als Ergebnis, ohne zwischen schwebender Unwirksamkeit und Nichtigkeit zu unterscheiden (das Gesetz sagt es nicht).
* § 167 Abs 3: Ob eine Vermögensangelegenheit „zum ordentlichen Wirtschaftsbetrieb gehört“, ist unbestimmt; das Modell führt es als Tatsache. Die aufgezählten Beispiele (Liegenschaft, Unternehmen, Erbrecht, Klage) stehen unter der Voraussetzung („unter dieser Voraussetzung“), nicht als eigener Tatbestand; das Modell zählt sie nicht auf.
* § 167 Abs 3 nennt keinen Maßstab für die Genehmigung. RS0048176 verlangt, dass der Abschluss im Interesse und zum Wohl des Kindes liegt, und führt die Vermehrung des Vermögens als Beispiel an; das Modell führt es in `genehmigungsfaehig`.
* § 169 Abs 1: Treffen die Einigung der Eltern und die Bestimmung durch das Gericht zusammen, sagt der Wortlaut nicht, welche vorgeht; das Modell lässt nur eine der beiden Bestimmungen je Fall zu (`Bestimmung`).

## Befunde

* **§ 167 Abs 1: Bei gemeinsamer Obsorge vertritt jeder Elternteil allein; die Vertretungshandlung ist selbst dann wirksam, wenn der andere nicht einverstanden ist (`alltag_wirksam_ohne_zustimmung`).**
* **§ 167 Abs 2: Die genannten Angelegenheiten (Namen, Religion, fremde Pflege, Staatsangehörigkeit, vorzeitige Lösung eines Lehr-, Ausbildungs- oder Dienstvertrags, Vaterschaftsanerkennung) brauchen bei gemeinsamer Obsorge die Zustimmung des anderen Elternteils, nicht die des Gerichts; die Entgegennahme von Erklärungen und Zustellstücken nicht (`katalog_braucht_zustimmung`, `entgegennahme_ohne_erfordernis`).**
* **§ 167 Abs 3: Außerordentliche Vermögensangelegenheiten brauchen Zustimmung des anderen Elternteils und Genehmigung des Gerichts; ordentliche nicht (`vermoegen_ausserordentlich`, `vermoegen_ordentlich_ohne_erfordernis`, `lesarten_weichen_nur_ab`).**
* **RS0048176: Genehmigungsfähig ist ein Geschäft nur, wenn es dem Wohl des Kindes entspricht; ist eine Verminderung des Vermögens nicht ausgeschlossen, ist das nicht der Fall (`genehmigung_nein_bei_minderung`, `genehmigung_ja_bei_vermehrung`).**
* **§ 169 Abs 1: Im Zivilverfahren vertritt bei gemeinsamer Obsorge der Elternteil, der die erste Verfahrenshandlung setzt, bis die Eltern sich auf den anderen einigen oder das Gericht einen Vertreter bestimmt; bei Alleinobsorge der Obsorgebetraute (`verfahren_zuvorkommen`, `verfahren_einigung_oder_gericht`, `verfahren_alleinobsorge`).**

**Annahmen:** (1) Wer mit der Obsorge betraut ist, ist eine Eingabe (`ABGB.Obsorge.Obsorge`). (2) „Zustimmung“ und „Genehmigung“ sind Tatsachen (liegt vor oder nicht); was das Gericht genehmigt, entscheidet es. (3) Fehlt die Zustimmung bei Alleinobsorge, gibt es keinen anderen obsorgebetrauten Elternteil; das Modell verlangt dann nichts.

## Nicht modelliert

* § 167 Abs 3 Satz 2: die aufgezählten Beispiele außerordentlicher Vermögensangelegenheiten (Liegenschaften, Unternehmen, Gesellschaft, Erbrecht, Schenkung, Anlage von Geld außer §§ 216, 217, Klage).
* Die Vertretung bei Gefahr im Verzug und die gerichtliche Entscheidung, wenn die Eltern nicht einig sind (§ 181, Wertung).
* § 169 Abs 2: Die Zustimmung und Genehmigung nach § 167 gelten für das ganze Verfahren; das Modell zählt keine einzelnen Verfahrenshandlungen. Nachlass und Kurator (RS0129074, RS0134264), nachträgliche Sanierung des Vertretungsmangels (RS0048110).
* § 167 Abs 2: die Frage, ob Wohnsitzwechsel oder andere Angelegenheiten ähnlich bedeutsam sind (der Katalog ist im Wortlaut abgeschlossen aufgezählt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 167, 169 ABGB, OGH RS0048176, RS0048142, RS0129074, RS0134264, RS0048110 | `katalog_braucht_zustimmung`, `vermoegen_ausserordentlich`, `lesarten_weichen_nur_ab`, `genehmigung_nein_bei_minderung`, `verfahren_zuvorkommen`

namespace AustrianLawLean.ABGB.KindVertretung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.Obsorge (Obsorge)

/-! ## Alleinvertretung und Zustimmungserfordernisse (§ 167 ABGB) -/

/-- Die in § 167 Abs 2 aufgezählten Angelegenheiten. -/
inductive Katalog where
  /-- Änderung des Vornamens oder des Familiennamens. -/
  | namensaenderung
  /-- Eintritt in eine Kirche oder Religionsgesellschaft und Austritt. -/
  | religion
  /-- Übergabe in fremde Pflege. -/
  | fremdePflege
  /-- Erwerb einer Staatsangehörigkeit oder Verzicht. -/
  | staatsangehoerigkeit
  /-- Vorzeitige Lösung eines Lehr-, Ausbildungs- oder Dienstvertrags. -/
  | vorzeitigeLoesung
  /-- Anerkennung der Vaterschaft zu einem unehelichen Kind. -/
  | vaterschaftsanerkennung
  deriving DecidableEq, Repr

/-- Die Art der Angelegenheit, in der ein Elternteil das Kind vertritt (§ 167). -/
inductive Angelegenheit where
  /-- Sonstige Angelegenheit (Abs 1): jeder Elternteil allein. -/
  | alltag
  /-- Angelegenheit des Katalogs in Abs 2. -/
  | katalogAbs2 (k : Katalog)
  /-- Vermögensangelegenheit, die zum ordentlichen Wirtschaftsbetrieb gehört (Abs 3, ausgenommen). -/
  | vermoegenOrdentlich
  /-- Vermögensangelegenheit, die nicht zum ordentlichen Wirtschaftsbetrieb gehört (Abs 3). -/
  | vermoegenAusserordentlich
  /-- Entgegennahme von Willenserklärungen und Zustellstücken (Abs 2 Satz 2, Abs 3 Satz 3: ausgenommen). -/
  | entgegennahme
  deriving DecidableEq, Repr

/-- Was zur Rechtswirksamkeit der Vertretungshandlung nötig ist. -/
structure Erfordernis where
  /-- Zustimmung des anderen obsorgebetrauten Elternteils. -/
  zustimmung : Bool
  /-- Genehmigung des Gerichts. -/
  genehmigung : Bool
  deriving DecidableEq, Repr

/-- Ob die Genehmigung des Gerichts (§ 167 Abs 3) auch bei Alleinobsorge nötig ist (siehe Spannungen). -/
inductive LesartGenehmigung where
  /-- Die Genehmigung ist nur nötig, wenn beide Elternteile obsorgebetraut sind. -/
  | nurBeiGemeinsamerObsorge
  /-- Die Genehmigung ist bei außerordentlichen Vermögensangelegenheiten stets nötig. -/
  | auchBeiAlleinobsorge
  deriving DecidableEq, Repr

/-- Ob beide Elternteile mit der Obsorge betraut sind. -/
def beideBetraut (o : Obsorge) : Bool :=
  match o with
  | .beide => true
  | _ => false

/-- § 167 Abs 1 bis 3: Was zur Rechtswirksamkeit der Vertretungshandlung eines Elternteils erforderlich ist. -/
def erfordernis (l : LesartGenehmigung) (o : Obsorge) : Angelegenheit → Erfordernis
  | .alltag => ⟨false, false⟩
  | .katalogAbs2 _ => ⟨beideBetraut o, false⟩
  | .vermoegenOrdentlich => ⟨false, false⟩
  | .vermoegenAusserordentlich =>
      ⟨beideBetraut o, match l with | .nurBeiGemeinsamerObsorge => beideBetraut o | .auchBeiAlleinobsorge => true⟩
  | .entgegennahme => ⟨false, false⟩

/-- § 167: Die Vertretungshandlung ist rechtswirksam, wenn die erforderliche Zustimmung des anderen Elternteils und die erforderliche
    Genehmigung des Gerichts vorliegen. -/
def vertretungWirksam (l : LesartGenehmigung) (o : Obsorge) (a : Angelegenheit) (zugestimmt genehmigt : Bool) : Bool :=
  (!(erfordernis l o a).zustimmung || zugestimmt) && (!(erfordernis l o a).genehmigung || genehmigt)

/-- **Befund (§ 167 Abs 1):** In sonstigen Angelegenheiten ist die Vertretungshandlung eines Elternteils wirksam, auch wenn der andere nicht
    einverstanden ist (keine Zustimmung, keine Genehmigung). -/
theorem alltag_wirksam_ohne_zustimmung (l : LesartGenehmigung) (o : Obsorge) :
    vertretungWirksam l o .alltag false false = true := by
  cases l <;> cases o <;> rfl

/-- **Befund (§ 167 Abs 2):** Bei gemeinsamer Obsorge braucht jede Angelegenheit des Katalogs die Zustimmung des anderen Elternteils, nicht die
    Genehmigung des Gerichts; ohne Zustimmung ist die Handlung nicht wirksam, mit ihr schon. -/
theorem katalog_braucht_zustimmung (l : LesartGenehmigung) (k : Katalog) :
    vertretungWirksam l .beide (.katalogAbs2 k) false false = false ∧ vertretungWirksam l .beide (.katalogAbs2 k) true false = true ∧
      (erfordernis l .beide (.katalogAbs2 k)).genehmigung = false := by
  cases l <;> cases k <;> decide

/-- **Befund (§ 167 Abs 2 Satz 2, Abs 3 Satz 3):** Die Entgegennahme von Willenserklärungen und Zustellstücken braucht weder Zustimmung noch
    Genehmigung, in jeder Lage. -/
theorem entgegennahme_ohne_erfordernis (l : LesartGenehmigung) (o : Obsorge) :
    erfordernis l o .entgegennahme = ⟨false, false⟩ := by
  cases l <;> cases o <;> rfl

/-- **Befund (§ 167 Abs 3):** Eine außerordentliche Vermögensangelegenheit braucht bei gemeinsamer Obsorge Zustimmung und Genehmigung (beide
    Lesarten); mit nur einer von beiden ist sie nicht wirksam. -/
theorem vermoegen_ausserordentlich (l : LesartGenehmigung) :
    erfordernis l .beide .vermoegenAusserordentlich = ⟨true, true⟩ ∧
    vertretungWirksam l .beide .vermoegenAusserordentlich true false = false ∧
    vertretungWirksam l .beide .vermoegenAusserordentlich false true = false ∧
    vertretungWirksam l .beide .vermoegenAusserordentlich true true = true := by
  cases l <;> decide

/-- **Befund (§ 167 Abs 3, ordentlicher Wirtschaftsbetrieb):** Zum ordentlichen Wirtschaftsbetrieb gehörende Vermögensangelegenheiten
    brauchen weder Zustimmung noch Genehmigung. -/
theorem vermoegen_ordentlich_ohne_erfordernis (l : LesartGenehmigung) (o : Obsorge) :
    erfordernis l o .vermoegenOrdentlich = ⟨false, false⟩ := by
  cases l <;> cases o <;> rfl

/-- **Befund (Lesarten zu § 167 Abs 3):** Die Lesarten weichen nur bei Alleinobsorge und außerordentlichen Vermögensangelegenheiten ab. -/
theorem lesarten_weichen_nur_ab (o : Obsorge) (a : Angelegenheit)
    (h : erfordernis .nurBeiGemeinsamerObsorge o a ≠ erfordernis .auchBeiAlleinobsorge o a) :
    o ≠ .beide ∧ a = .vermoegenAusserordentlich := by
  cases o <;> cases a <;> simp_all [erfordernis, beideBetraut]

/-- **Beispiel (Lesarten, Nicht-Leerheit):** Die Lesarten weichen bei Alleinobsorge tatsächlich ab. -/
example : erfordernis .nurBeiGemeinsamerObsorge .nurMutter .vermoegenAusserordentlich = ⟨false, false⟩ ∧
    erfordernis .auchBeiAlleinobsorge .nurMutter .vermoegenAusserordentlich = ⟨false, true⟩ := by
  decide

/-- RS0048176: Ein Rechtsgeschäft darf nur genehmigt werden, wenn es dem Wohl des Kindes entspricht; das ist der Fall, wenn das Vermögen vermehrt
    wird, und nicht der Fall, wenn eine Verminderung nicht ausgeschlossen werden kann. `sonstigesWohl` ist die Wertung des Wohls, wenn
    weder das eine noch das andere zutrifft. -/
def genehmigungsfaehig (vermoegenVermehrt minderungNichtAusgeschlossen : Bool) (sonstigesWohl : Wertung) : Wertung :=
  if minderungNichtAusgeschlossen then nein else if vermoegenVermehrt then ja else sonstigesWohl

/-- **Befund (RS0048176):** Ist eine Verminderung des Vermögens nicht ausgeschlossen, ist das Geschäft nicht genehmigungsfähig, auch bei
    sonstigem Vorteil. -/
theorem genehmigung_nein_bei_minderung (v : Bool) (w : Wertung) : genehmigungsfaehig v true w = nein := by
  simp [genehmigungsfaehig]

/-- **Befund (RS0048176):** Wird das Vermögen vermehrt und ist keine Verminderung zu besorgen, ist das Geschäft genehmigungsfähig. -/
theorem genehmigung_ja_bei_vermehrung (w : Wertung) : genehmigungsfaehig true false w = ja := by
  simp [genehmigungsfaehig]

/-- **Beispiele (alle Ausgänge):** ja, nein und offen kommen vor. -/
example : genehmigungsfaehig true false offen = ja ∧ genehmigungsfaehig false true ja = nein ∧
    genehmigungsfaehig false false offen = offen := by
  decide

/-! ## Vertretung im Zivilverfahren (§ 169 ABGB) -/

/-- Die Elternteile. -/
inductive Elternteil where
  /-- Die Mutter. -/
  | mutter
  /-- Der Vater. -/
  | vater
  deriving DecidableEq, Repr

/-- Wer das Kind im Verfahren vertritt. -/
inductive Vertreter where
  /-- Ein Elternteil. -/
  | elternteil (e : Elternteil)
  /-- Ein Dritter, den das Gericht bestimmt hat. -/
  | dritter
  deriving DecidableEq, Repr

/-- Wodurch der Vertreter im Verfahren bestimmt ist. -/
inductive Bestimmung where
  /-- Weder eine Einigung der Eltern noch eine Bestimmung des Gerichts. -/
  | keine
  /-- Die Eltern haben sich auf den Elternteil geeinigt. -/
  | einigung (e : Elternteil)
  /-- Das Gericht hat nach § 181 den Vertreter bestimmt (einen Elternteil oder einen Dritten). -/
  | gericht (v : Vertreter)
  deriving DecidableEq, Repr

/-- § 169 Abs 1: Der Vertreter des Kindes im Zivilverfahren. Mit Einigung oder Bestimmung durch das Gericht: der Bestimmte. Sonst bei
    Alleinobsorge der Obsorgebetraute, bei gemeinsamer Obsorge der Elternteil, der die erste Verfahrenshandlung setzt. -/
def verfahrensvertreter (o : Obsorge) (b : Bestimmung) (erste : Elternteil) : Vertreter :=
  match b with
  | .gericht v => v
  | .einigung e => .elternteil e
  | .keine =>
    match o with
    | .beide => .elternteil erste
    | .nurMutter => .elternteil .mutter
    | .nurVater => .elternteil .vater

/-- **Befund (§ 169 Abs 1, Zuvorkommen):** Bei gemeinsamer Obsorge und ohne Einigung und Bestimmung vertritt, wer die erste Verfahrenshandlung setzt. -/
theorem verfahren_zuvorkommen (e : Elternteil) : verfahrensvertreter .beide .keine e = .elternteil e := by
  rfl

/-- **Befund (§ 169 Abs 1, Einigung und Gericht):** Eine Einigung auf den anderen Elternteil und eine Bestimmung des Gerichts gehen dem
    Zuvorkommen vor. -/
theorem verfahren_einigung_oder_gericht :
    verfahrensvertreter .beide (.einigung .vater) .mutter = .elternteil .vater ∧
    verfahrensvertreter .beide (.gericht .dritter) .mutter = .dritter ∧
    verfahrensvertreter .beide (.gericht (.elternteil .vater)) .mutter = .elternteil .vater := by
  decide

/-- **Befund (§ 169 Abs 1, Alleinobsorge):** Bei Alleinobsorge vertritt der Obsorgebetraute, auch wenn der andere Elternteil zuerst handelt. -/
theorem verfahren_alleinobsorge (e : Elternteil) :
    verfahrensvertreter .nurMutter .keine e = .elternteil .mutter ∧ verfahrensvertreter .nurVater .keine e = .elternteil .vater := by
  cases e <;> decide

end AustrianLawLean.ABGB.KindVertretung
