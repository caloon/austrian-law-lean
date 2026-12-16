import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Obsorge

/-!
# Vermögen des minderjährigen Kindes: Verwaltung, Rechnungslegung, Zuwendung unter Ausschluss, Genehmigung nach Volljährigkeit (§§ 164 bis 166, 168 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 164 (`NOR40192986`), § 165 (`NOR40204921`), § 166 (`NOR40146778`), § 168 (`NOR40146780`). Die Vertretung des Kindes (§§ 167, 169) steht in `KindVertretung`, die Anlegung von Mündelgeld (§§ 215 bis 223) ist nicht Teil dieses Moduls.

Zitate:
* **§ 164 Abs 1 ABGB:** „Die Eltern haben das Vermögen eines minderjährigen Kindes mit der Sorgfalt ordentlicher Eltern zu verwalten. Sofern das Wohl des Kindes nichts anderes erfordert, haben sie es in seinem Bestand zu erhalten und nach Möglichkeit zu vermehren. Für die Anlegung von Bargeld und Geld auf Zahlungskonten des Kindes, den Wechsel der Anlageform und die Veräußerung von dessen Vermögen gelten die §§ 215 bis 223 sinngemäß.“
* **§ 164 Abs 2 ABGB:** „Aus dem Vermögen sind jedenfalls die Kosten der Verwaltung einschließlich der für die Erhaltung des Vermögens und den ordentlichen Wirtschaftsbetrieb nötigen Aufwendungen und die fälligen Zahlungen zu berichtigen; weiter auch die Kosten des Unterhalts, soweit das Kind nach den §§ 231 und 232 zur Heranziehung seines Vermögens verpflichtet ist oder die Bedürfnisse des Kindes nicht in anderer Weise gedeckt sind.“
* **§ 165 ABGB:** „Die Eltern haben über das Vermögen des minderjährigen Kindes dem Gericht Rechnung zu legen, soweit dies das Gericht aus besonderen Gründen verfügt; über die Erträgnisse jedoch nur, soweit sie nicht für den Unterhalt des Kindes verwendet worden sind. Näheres wird in den Verfahrensgesetzen bestimmt.“
* **§ 166 ABGB:** „Wird einem minderjährigen Kind ein Vermögen zugewendet und ein Elternteil von der Verwaltung ausgeschlossen, so ist der andere Elternteil mit der Verwaltung betraut. Sind beide Elternteile oder jener Elternteil, der mit der Obsorge allein betraut ist, ausgeschlossen, so hat das Gericht andere Personen mit der Verwaltung zu betrauen.“
* **§ 168 ABGB:** „Bedarf ein Rechtsgeschäft der Einwilligung des gesetzlichen Vertreters, der Zustimmung des anderen Elternteils oder der Genehmigung des Pflegschaftsgerichts, so ist bei deren Fehlen das volljährig gewordene Kind nur dann daraus wirksam verpflichtet, wenn es schriftlich erklärt, diese Verpflichtungen als rechtswirksam anzuerkennen. Fordert der Gläubiger den volljährig Gewordenen auf, sich nach dem ersten Satz zu erklären, so hat er ihm dafür eine angemessene Frist zu setzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §164"` (15 Treffer), `§165` (5), `§166` (112), `§168` (17); je die ersten zehn gelesen. Die Treffer zu §§ 165, 166 (Unterhalt des unehelichen Kindes, Namensgebung) und § 168 (Sicherstellung der unehelichen Mutter) und die meisten zu § 164 (Anerkenntnis der Vaterschaft) betreffen die gleichnumerierten Paragraphen der Fassung vor 2013 und sind nicht verwertet. Nicht abgefragt: VwGH, VfGH.
* **OGH RS0133259** (4Ob109/20p, 11. 8. 2020, `ECLI:AT:OGH0002:2020:RS0133259`, § 164 Abs 1): »Der Gesetzgeber hat auf die Rechtsprechung, wonach der Verweis in § 149 Abs 1 aF ABGB (nunmehr § 164 Abs 1 ABGB) nur die Anlegung von Mündelgeld und nicht auch die Entgegennahme von Zahlungen betrifft, reagiert, indem in § 164 Abs 1 ABGB nur mehr auf die §§ 215 bis 223 ABGB – und damit nicht auch auf § 224 ABGB über die Entgegennahme von Zahlungen – verwiesen wird.« Der Rechtssatz bestätigt den Wortlaut des Verweises; das Modell übernimmt ihn nicht als Satz.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Lesart führt:**
* § 164 Abs 2 nennt die Kosten des Unterhalts, „soweit das Kind nach den §§ 231 und 232 zur Heranziehung seines Vermögens verpflichtet ist oder die Bedürfnisse des Kindes nicht in anderer Weise gedeckt sind“. Das Modell liest das „oder“ als Auswahl: Es genügt eine der beiden Voraussetzungen (`unterhalt_aus_vermoegen_gdw`). Der Wortlaut sagt nicht, ob mit „soweit“ nur ein Teil des Unterhalts gemeint ist; das Modell rechnet ohne Teilbeträge.
* § 164 Abs 1 Satz 2: Ob „das Wohl des Kindes nichts anderes erfordert“, ist eine Wertung; das Modell führt sie als Wertung (`erhaltungspflicht`) und lässt die Pflicht offen, solange die Wertung offen ist.
* § 165: „aus besonderen Gründen“ ist unbestimmt; das Modell führt die Verfügung des Gerichts als Tatsache. Ob die Erträgnisse „soweit sie nicht für den Unterhalt des Kindes verwendet worden sind“ teilweise zu belegen sind, folgt dem Wortlaut: nur der nicht verwendete Betrag (`ertraege_rechnungspflichtig`).
* § 166 Satz 1 spricht davon, dass „der andere Elternteil“ betraut ist, wenn „ein Elternteil“ ausgeschlossen ist; Satz 2 nennt den Fall, dass der allein Obsorgebetraute ausgeschlossen ist. Das Modell wendet Satz 2 als besondere Regel auf den Alleinobsorgeberechtigten an (dann das Gericht, nicht der andere Elternteil), Satz 1 sonst (`verwalter_alleinige_obsorge`).
* § 168 nennt für den Gläubiger eine „angemessene Frist“, aber keine Folge, wenn sie ungenutzt verstreicht; das Modell kennt keine Folge des Schweigens: Ohne schriftliche Erklärung ist das volljährig gewordene Kind nicht verpflichtet (`volljaehrig_ohne_erklaerung`).

## Befunde

* **§ 164 Abs 2: Verwaltungskosten, Erhaltungsaufwand und fällige Zahlungen sind stets aus dem Vermögen zu bezahlen, die Unterhaltskosten nur bei Heranziehungspflicht oder nicht anders gedeckten Bedürfnissen (`unterhalt_aus_vermoegen_gdw`, `verwaltung_immer`).**
* **§ 164 Abs 1 Satz 2: Die Pflicht, das Vermögen zu erhalten und zu vermehren, entfällt, wenn das Wohl des Kindes etwas anderes erfordert; ist das offen, bleibt sie offen (`erhaltungspflicht_gdw`).**
* **§ 165: Über das Vermögen ist nur auf Verfügung des Gerichts Rechnung zu legen, über die Erträgnisse nur im Umfang, in dem sie nicht für den Unterhalt verwendet wurden (`ohne_verfuegung_keine_rechnung`, `ertraege_rechnungspflichtig`).**
* **§ 166: Ist ein Elternteil ausgeschlossen, verwaltet der andere; sind beide oder der allein Obsorgebetraute ausgeschlossen, betraut das Gericht andere Personen (`verwalter_ein_elternteil`, `verwalter_beide_ausgeschlossen`, `verwalter_alleinige_obsorge`).**
* **§ 168: Wer als Kind ohne die nötige Einwilligung oder Genehmigung ein Geschäft geschlossen hat, ist nach der Volljährigkeit nur bei schriftlicher Anerkennung verpflichtet (`volljaehrig_ohne_erklaerung`, `volljaehrig_mit_erklaerung`, `nachvolljaehrigkeit_sonst_nicht_geregelt`).**

**Annahmen:** (1) Beträge in Cent. (2) Ob das Kind nach §§ 231, 232 zur Heranziehung seines Vermögens verpflichtet ist und ob die Bedürfnisse anderweitig gedeckt sind, sind Eingaben. (3) § 168 trifft keine Aussage für den Fall, dass die Einwilligung oder Genehmigung vorlag oder das Kind noch minderjährig ist (Ergebnis „nicht geregelt“, nicht „verpflichtet“ oder „nicht verpflichtet“).

## Nicht modelliert

* § 164 Abs 1 Satz 1 und 3: die Sorgfalt ordentlicher Eltern (Wertung) und die sinngemäß geltenden §§ 215 bis 223 (Anlage von Mündelgeld).
* § 165 Satz 2: das Verfahren der Rechnungslegung (Verfahrensgesetze).
* § 166: wem das Vermögen zugewendet wird, wer „von der Verwaltung ausgeschlossen“ ist (Anordnung des Zuwendenden) und die Auswahl der anderen Personen durch das Gericht (§ 205, siehe `ObsorgeAnderePerson`).
* § 168: die Wirksamkeit des Geschäfts vor Volljährigkeit (§ 865, Geschäftsfähigkeit), Form der „schriftlichen“ Erklärung und die „angemessene“ Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 164, 165, 166, 168 ABGB, OGH RS0133259 | `unterhalt_aus_vermoegen_gdw`, `erhaltungspflicht_gdw`, `verwalter_beide_ausgeschlossen`, `verwalter_alleinige_obsorge`, `volljaehrig_ohne_erklaerung`

namespace AustrianLawLean.ABGB.KindVermoegen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.Obsorge (Obsorge)

/-! ## Verwaltung und Kosten (§ 164 ABGB) -/

/-- Die Kostenarten des § 164 Abs 2. -/
inductive Kosten where
  /-- Kosten der Verwaltung. -/
  | verwaltung
  /-- Aufwendungen für Erhaltung des Vermögens und ordentlichen Wirtschaftsbetrieb. -/
  | erhaltungWirtschaftsbetrieb
  /-- Fällige Zahlungen. -/
  | faelligeZahlung
  /-- Kosten des Unterhalts. -/
  | unterhalt
  deriving DecidableEq, Repr

/-- § 164 Abs 2: Welche Kosten aus dem Vermögen des Kindes zu berichtigen sind. Verwaltung, Erhaltung und fällige Zahlungen „jedenfalls“, der
    Unterhalt, soweit das Kind nach §§ 231, 232 zur Heranziehung des Vermögens verpflichtet ist oder die Bedürfnisse nicht in anderer
    Weise gedeckt sind. -/
def ausVermoegenZuBezahlen (k : Kosten) (heranziehungspflicht bedarfAnderweitigGedeckt : Bool) : Bool :=
  match k with
  | .unterhalt => heranziehungspflicht || !bedarfAnderweitigGedeckt
  | _ => true

/-- **Befund (§ 164 Abs 2, „jedenfalls“):** Verwaltungskosten, Erhaltungsaufwand und fällige Zahlungen sind in jeder Lage aus dem Vermögen
    zu bezahlen. -/
theorem verwaltung_immer (k : Kosten) (hk : k ≠ .unterhalt) (h b : Bool) : ausVermoegenZuBezahlen k h b = true := by
  cases k <;> simp_all [ausVermoegenZuBezahlen]

/-- **Befund (§ 164 Abs 2, Unterhalt):** Der Unterhalt ist genau dann aus dem Vermögen zu bezahlen, wenn das Kind zur Heranziehung verpflichtet
    ist oder die Bedürfnisse nicht anderweitig gedeckt sind. -/
theorem unterhalt_aus_vermoegen_gdw (h b : Bool) :
    ausVermoegenZuBezahlen .unterhalt h b = true ↔ (h = true ∨ b = false) := by
  cases h <;> cases b <;> simp [ausVermoegenZuBezahlen]

/-- **Beispiel (alle Ausgänge des Unterhalts):** nicht zu bezahlen nur bei fehlender Heranziehungspflicht und gedecktem Bedarf. -/
example : ausVermoegenZuBezahlen .unterhalt false true = false ∧ ausVermoegenZuBezahlen .unterhalt true true = true ∧
    ausVermoegenZuBezahlen .unterhalt false false = true := by
  decide

/-- § 164 Abs 1 Satz 2: Die Eltern haben das Vermögen zu erhalten und nach Möglichkeit zu vermehren, sofern das Wohl des Kindes nichts
    anderes erfordert. `wohlErfordertAnderes` ist eine Wertung; offen bleibt die Pflicht offen. -/
def erhaltungspflicht (wohlErfordertAnderes : Wertung) : Wertung := nicht wohlErfordertAnderes

/-- **Befund (§ 164 Abs 1 Satz 2):** Die Pflicht besteht (ja), wenn das Wohl nichts anderes erfordert, entfällt (nein), wenn es etwas anderes
    erfordert, und ist offen, solange das offen ist. -/
theorem erhaltungspflicht_gdw (w : Wertung) :
    (erhaltungspflicht w = ja ↔ w = nein) ∧ (erhaltungspflicht w = nein ↔ w = ja) ∧ (erhaltungspflicht w = offen ↔ w = offen) := by
  cases w <;> simp [erhaltungspflicht, nicht]

/-! ## Rechnungslegung (§ 165 ABGB) -/

/-- § 165 Satz 1: Über das Vermögen ist nur Rechnung zu legen, soweit das Gericht es aus besonderen Gründen verfügt. -/
def rechnungslegungVermoegen (verfuegt : Bool) : Bool := verfuegt

/-- § 165 Satz 1 zweiter Halbsatz: Über die Erträgnisse (Cent) ist, wenn das Gericht es verfügt hat, nur insoweit Rechnung zu legen, als sie
    nicht für den Unterhalt verwendet worden sind. -/
def ertraegeRechnungspflichtig (verfuegt : Bool) (ertraege verwendetFuerUnterhalt : Nat) : Nat :=
  if verfuegt then ertraege - verwendetFuerUnterhalt else 0

/-- **Befund (§ 165):** Ohne Verfügung des Gerichts ist weder über das Vermögen noch über die Erträgnisse Rechnung zu legen. -/
theorem ohne_verfuegung_keine_rechnung (e v : Nat) :
    rechnungslegungVermoegen false = false ∧ ertraegeRechnungspflichtig false e v = 0 := by
  simp [rechnungslegungVermoegen, ertraegeRechnungspflichtig]

/-- **Befund (§ 165):** Mit Verfügung sind die Erträgnisse im Umfang des nicht für den Unterhalt verwendeten Betrags rechnungspflichtig,
    nie mehr als die Erträgnisse. -/
theorem ertraege_rechnungspflichtig (e v : Nat) :
    ertraegeRechnungspflichtig true e v = e - v ∧ ertraegeRechnungspflichtig true e v ≤ e := by
  simp [ertraegeRechnungspflichtig]

/-- **Beispiele (Grenzen beidseitig):** Wird nichts verwendet, sind alle Erträgnisse rechnungspflichtig; wird alles oder mehr verwendet, keine. -/
example : ertraegeRechnungspflichtig true 1000 0 = 1000 ∧ ertraegeRechnungspflichtig true 1000 999 = 1 ∧
    ertraegeRechnungspflichtig true 1000 1000 = 0 ∧ ertraegeRechnungspflichtig true 1000 1500 = 0 := by
  decide

/-! ## Zuwendung unter Ausschluss eines Elternteils (§ 166 ABGB) -/

/-- Wer das zugewendete Vermögen verwaltet. -/
inductive Verwalter where
  /-- Beide Elternteile (keiner ausgeschlossen). -/
  | beideEltern
  /-- Die Mutter. -/
  | mutter
  /-- Der Vater. -/
  | vater
  /-- Das Gericht betraut andere Personen (§ 166 Satz 2). -/
  | gerichtBetrautAndere
  deriving DecidableEq, Repr

/-- § 166: Verwaltung des dem Kind zugewendeten Vermögens, wenn der Zuwendende Elternteile von der Verwaltung ausschließt. `o` ist die
    Verteilung der Obsorge, `mutterAus`, `vaterAus`: der Elternteil ist ausgeschlossen. Der ausgeschlossene Elternteil verwaltet nicht; ist
    der andere nicht ausgeschlossen, verwaltet dieser; sind beide oder der allein Obsorgebetraute ausgeschlossen, betraut das Gericht
    andere Personen. -/
def verwalter (o : Obsorge) (mutterAus vaterAus : Bool) : Verwalter :=
  match o, mutterAus, vaterAus with
  | .beide, false, false => .beideEltern
  | .beide, true, false => .vater
  | .beide, false, true => .mutter
  | .beide, true, true => .gerichtBetrautAndere
  | .nurMutter, false, _ => .mutter
  | .nurMutter, true, _ => .gerichtBetrautAndere
  | .nurVater, _, false => .vater
  | .nurVater, _, true => .gerichtBetrautAndere

/-- **Befund (§ 166 Satz 1):** Bei gemeinsamer Obsorge verwaltet der nicht ausgeschlossene Elternteil. -/
theorem verwalter_ein_elternteil :
    verwalter .beide true false = .vater ∧ verwalter .beide false true = .mutter ∧ verwalter .beide false false = .beideEltern := by
  decide

/-- **Befund (§ 166 Satz 2):** Sind beide Elternteile ausgeschlossen, betraut das Gericht andere Personen, bei jeder Verteilung der Obsorge. -/
theorem verwalter_beide_ausgeschlossen (o : Obsorge) : verwalter o true true = .gerichtBetrautAndere := by
  cases o <;> rfl

/-- **Befund (§ 166 Satz 2):** Ist der allein Obsorgebetraute ausgeschlossen, betraut das Gericht andere Personen, auch wenn der andere
    Elternteil nicht ausgeschlossen ist; ist nur der nicht Obsorgebetraute ausgeschlossen, verwaltet der Obsorgebetraute. -/
theorem verwalter_alleinige_obsorge :
    verwalter .nurMutter true false = .gerichtBetrautAndere ∧ verwalter .nurVater false true = .gerichtBetrautAndere ∧
    verwalter .nurMutter false true = .mutter ∧ verwalter .nurVater true false = .vater := by
  decide

/-- **Befund (§ 166):** Der ausgeschlossene Elternteil verwaltet nie: Wer verwaltet, ist nicht ausgeschlossen. -/
theorem ausgeschlossener_verwaltet_nie (o : Obsorge) (m v : Bool) :
    (verwalter o m v = .mutter → m = false) ∧ (verwalter o m v = .vater → v = false) := by
  cases o <;> cases m <;> cases v <;> simp [verwalter]

/-! ## Geschäfte des Kindes nach Volljährigkeit (§ 168 ABGB) -/

/-- Ausgang nach § 168. -/
inductive Verpflichtung where
  /-- Das volljährig gewordene Kind ist wirksam verpflichtet. -/
  | verpflichtet
  /-- Es ist nicht verpflichtet. -/
  | nichtVerpflichtet
  /-- § 168 trifft keine Aussage. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 168 Satz 1: Fehlt die erforderliche Einwilligung, Zustimmung oder Genehmigung, ist das volljährig gewordene Kind nur verpflichtet, wenn
    es schriftlich erklärt, die Verpflichtungen als rechtswirksam anzuerkennen. -/
def nachVolljaehrigkeit (erforderlichesFehlt volljaehrigGeworden schriftlichAnerkannt : Bool) : Verpflichtung :=
  if !erforderlichesFehlt || !volljaehrigGeworden then .nichtGeregelt
  else if schriftlichAnerkannt then .verpflichtet
  else .nichtVerpflichtet

/-- **Befund (§ 168, ohne Erklärung):** Ohne schriftliche Anerkennung ist das volljährig gewordene Kind nicht verpflichtet. -/
theorem volljaehrig_ohne_erklaerung : nachVolljaehrigkeit true true false = .nichtVerpflichtet := by decide

/-- **Befund (§ 168, mit Erklärung):** Mit schriftlicher Anerkennung ist es verpflichtet. -/
theorem volljaehrig_mit_erklaerung : nachVolljaehrigkeit true true true = .verpflichtet := by decide

/-- **Befund (§ 168, Grenze):** Lag die Zustimmung vor oder ist das Kind noch minderjährig, trifft § 168 keine Aussage. -/
theorem nachvolljaehrigkeit_sonst_nicht_geregelt (a : Bool) :
    nachVolljaehrigkeit false true a = .nichtGeregelt ∧ nachVolljaehrigkeit true false a = .nichtGeregelt := by
  cases a <;> decide

end AustrianLawLean.ABGB.KindVermoegen
