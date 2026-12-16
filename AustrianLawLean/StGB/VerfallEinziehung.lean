import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Vermögensrechtliche Anordnungen: Konfiskation, Verfall, erweiterter Verfall, Einziehung (§§ 19a, 20, 20a, 20b, 20c, 26 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 19a (`NOR40173603`), § 20 (`NOR40123656`), § 20a (`NOR40123657`),
§ 20b (`NOR40235978`), § 20c (`NOR40123659`), § 26 (`NOR12039032`).

Konfiskation ist eine Strafe (sie setzt eine vorsätzliche, rechtswidrige und schuldhafte Tat voraus, RS0129178), Verfall eine
vermögensrechtliche Maßnahme eigener Art (RS0133931), Einziehung eine vorbeugende Maßnahme, die keine strafbare, nur eine mit Strafe
bedrohte Handlung braucht (§ 26 Abs 3, RS0090501). Geld in Cent.

Zitate:
* **§ 19a Abs 1 StGB:** „Gegenstände, die der Täter zur Begehung einer vorsätzlichen Straftat verwendet hat, die von ihm dazu bestimmt worden waren, bei der Begehung dieser Straftat verwendet zu werden, oder die durch diese Handlung hervorgebracht worden sind, sind zu konfiszieren, wenn sie zur Zeit der Entscheidung erster Instanz im Eigentum des Täters stehen.“
* **§ 19a Abs 1a StGB:** „Die Konfiskation erstreckt sich auch auf die zur Zeit der Entscheidung erster Instanz im Eigentum des Täters stehenden Ersatzwerte der in Abs. 1 bezeichneten Gegenstände.“
* **§ 19a Abs 2 StGB:** „Von der Konfiskation ist abzusehen, soweit sie zur Bedeutung der Tat oder zu dem den Täter treffenden Vorwurf außer Verhältnis steht.“
* **§ 20 Abs 1 StGB:** „Das Gericht hat Vermögenswerte, die für die Begehung einer mit Strafe bedrohten Handlung oder durch sie erlangt wurden, für verfallen zu erklären.“
* **§ 20 Abs 2 StGB:** „Der Verfall erstreckt sich auch auf Nutzungen und Ersatzwerte der nach Abs. 1 für verfallen zu erklärenden Vermögenswerte.“
* **§ 20 Abs 3 StGB:** „Soweit die dem Verfall nach Abs. 1 oder 2 unterliegenden Vermögenswerte nicht sichergestellt oder beschlagnahmt sind (§§ 110 Abs. 1 Z 3, 115 Abs. 1 Z 3 StPO), hat das Gericht einen Geldbetrag für verfallen zu erklären, der den nach Abs. 1 und Abs. 2 erlangten Vermögenswerten entspricht.“
* **§ 20 Abs 4 StGB:** „Soweit der Umfang der für verfallen zu erklärenden Vermögenswerte nicht oder nur mit unverhältnismäßigem Aufwand ermittelt werden kann, hat das Gericht ihn nach seiner Überzeugung festzusetzen.“
* **§ 20a Abs 1 StGB:** „Der Verfall gegenüber einem Dritten nach § 20 Abs. 2 und 3 ist ausgeschlossen, soweit dieser die Vermögenswerte in Unkenntnis der mit Strafe bedrohten Handlung erworben hat.“
* **§ 20a Abs 2 StGB:** „Der Verfall ist überdies ausgeschlossen: 1. gegenüber einem Dritten, soweit dieser die Vermögenswerte in Unkenntnis der mit Strafe bedrohten Handlung entgeltlich erworben hat, 2. soweit der Betroffene zivilrechtliche Ansprüche aus der Tat befriedigt oder für sie Sicherheit geleistet hat, oder 3. soweit seine Wirkung durch andere rechtliche Maßnahmen erreicht wird.“
* **§ 20a Abs 3 StGB:** „Vom Verfall ist abzusehen, soweit der für verfallen zu erklärende Vermögenswert oder die Aussicht auf dessen Einbringung außer Verhältnis zum Verfahrensaufwand steht, den der Verfall oder die Einbringung erfordern würde.“
* **§ 20b Abs 1 StGB:** „Vermögenswerte, die der Verfügungsmacht einer kriminellen Organisation (§ 278a) oder einer terroristischen Vereinigung (§ 278b) unterliegen oder als Mittel der Terrorismusfinanzierung (§ 278d) bereitgestellt oder gesammelt wurden, sind für verfallen zu erklären.“
* **§ 20b Abs 2 StGB:** „Ist eine rechtswidrige Tat nach den §§ 278 oder 278c, für deren Begehung oder durch die Vermögenswerte erlangt wurden, oder ein solches Verbrechen begangen worden, sind auch jene Vermögenswerte für verfallen zu erklären, die in einem zeitlichen Zusammenhang mit dieser Tat erlangt wurden, sofern die Annahme naheliegt, dass sie aus einer rechtswidrigen Tat stammen und ihre rechtmäßige Herkunft nicht glaubhaft gemacht werden kann.“
* **§ 20b Abs 2a StGB** (gekürzt): „Darüber hinaus sind auch Vermögenswerte, die aus einer mit Strafe bedrohten Handlung stammen und in einem Verfahren wegen einer Straftat nach […] sichergestellt oder beschlagnahmt wurden, für verfallen zu erklären, wenn der Betroffene nicht wegen dieser Straftat verfolgt oder verurteilt werden kann. Bei der Entscheidung über den Verfall kann das Gericht seine Überzeugung davon, dass der Vermögenswert aus einer mit Strafe bedrohten Handlung stammt, insbesondere auf einen auffallenden Widerspruch zwischen dem Vermögenswert und den rechtmäßigen Einkünften des Betroffenen stützen“
* **§ 20b Abs 3 StGB:** „§ 20 Abs. 2 bis Abs. 4 StGB gilt entsprechend.“
* **§ 20c Abs 1 StGB:** „Der erweiterte Verfall nach § 20b Abs. 1 StGB ist ausgeschlossen, soweit an den betroffenen Vermögenswerten Rechtsansprüche von Personen bestehen, die an der kriminellen Organisation oder terroristischen Vereinigung oder Terrorismusfinanzierung nicht beteiligt sind.“
* **§ 20c Abs 2 StGB:** „§ 20a StGB gilt entsprechend.“
* **§ 26 Abs 1 StGB:** „Gegenstände, die der Täter zur Begehung der mit Strafe bedrohten Handlung verwendet hat, die von ihm dazu bestimmt worden waren, bei Begehung dieser Handlung verwendet zu werden, oder die durch diese Handlung hervorgebracht worden sind, sind einzuziehen, wenn dies nach der besonderen Beschaffenheit der Gegenstände geboten erscheint, um der Begehung mit Strafe bedrohter Handlungen entgegenzuwirken.“
* **§ 26 Abs 2 StGB:** „Von der Einziehung ist abzusehen, wenn der Berechtigte die besondere Beschaffenheit der Gegenstände beseitigt, insbesondere indem er Vorrichtungen oder Kennzeichnungen entfernt oder unbrauchbar macht, die die Begehung mit Strafe bedrohter Handlungen erleichtern. Gegenstände, auf die eine an der strafbaren Handlung nicht beteiligte Person Rechtsansprüche hat, dürfen nur eingezogen werden, wenn die betreffende Person keine Gewähr dafür bietet, daß die Gegenstände nicht zur Begehung strafbarer Handlungen verwendet werden.“
* **§ 26 Abs 3 StGB:** „Liegen die Voraussetzungen der Einziehung vor, so sind die Gegenstände auch dann einzuziehen, wenn keine bestimmte Person wegen der mit Strafe bedrohten Handlung verfolgt oder verurteilt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 19a (12 Treffer), § 20 (54 Treffer), § 20a
(18 Treffer), § 20b (2 Treffer), § 20c (1 Treffer), § 26 (52 Treffer); bei mehr als zehn Treffern nur die ersten zehn gelesen.
Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 19a, OGH **RS0129178** (`ECLI:AT:OGH0002:2013:RS0129178`, 14Os169/13d, zuletzt 2026-10-19): »§ 19a StGB verlangt als wesentliche Voraussetzung der Konfiskation, dass die Tat vorsätzlich, rechtswidrig und schuldhaft begangen wurde.« (Feld `straftatVorsaetzlichSchuldhaft`, `zurechnungsunfaehig_keine_konfiskation_aber_einziehung`)
* § 19a, OGH **RS0133668** (`ECLI:AT:OGH0002:2021:RS0133668`, 14Os29/21b, zuletzt 2024-10-09): »Gegenstände im Sinn des § 19a Abs 1 StGB sind nur körperliche Sachen, und zwar bewegliche und unbewegliche Sachen, demnach auch Grundstücke und Gebäude.«
* § 19a, OGH **RS0134931** (`ECLI:AT:OGH0002:2024:RS0134931`, 15Os99/24h, zuletzt 2024-10-09): »Der Konfiskationsausspruch setzt Feststellungen voraus, nach denen die betreffenden Gegenstände zur - und nicht bloß anlässlich der - Tatbegehung verwendet wurden.« (`Tatbezug`)
* § 19a, OGH **RS0134932** (`ECLI:AT:OGH0002:2024:RS0134932`, 15Os99/24h, zuletzt 2024-10-09): »Gegenstände, die mit der Raubbeute angeschafft wurden, können nicht konfisziert werden, aber - als Ersatzwerte der durch die Tat erlangten (nicht hervorgebrachten) Vermögenswerte - dem Verfall nach § 20 Abs 2 StGB unterliegen.« (`raubbeute_kauf_verfall_statt_konfiskation`)
* § 19a, OGH **RS0130616** (`ECLI:AT:OGH0002:2016:RS0130616`, 15Os187/15m, zuletzt 2026-04-28): »Die Verhältnismäßigkeitsklausel des § 19a Abs 2 StGB ist eine Strafbemessungsbestimmung« (Wertung `ausserVerhaeltnis`)
* § 19a, OGH **RS0153215** (`ECLI:AT:OGH0002:2026:RS0153215`, 14Os106/26h, zuletzt 2026-10-20): »„Zur Begehung“ Verwenden im Sinn des § 19a Abs 1 StGB meint nicht bloß die vom jeweiligen Tatbild (der begangenen Straftat) erfasste Tathandlung«
* § 20, OGH **RS0134603** (`ECLI:AT:OGH0002:2023:RS0134603`, 11Os127/23w, zuletzt 2026-10-20): »iSd § 20 StGB bedeutet, dass der Täter einen Vermögenswert in seine faktische und wirtschaftliche Verfügungsmacht bringt und ihn wirtschaftlich ausnutzen kann.« (Eingabe `erlangtCent`)
* § 20, OGH **RS0129964** (`ECLI:AT:OGH0002:2015:RS0129964`, 15Os13/15y, zuletzt 2026-09-23): »Sind daher Vermögenswerte mehreren Personen zugekommen, so ist bei jedem Empfänger nur der dem jeweils tatsächlich rechtswidrig erlangten Vermögenswert entsprechende Betrag für verfallen zu erklären.« (`verfall_je_empfaenger`)
* § 20, OGH **RS0133116** (`ECLI:AT:OGH0002:2020:RS0133116`, 13Os6/20m, zuletzt 2026-07-15): »Ein Verfallsausspruch nach § 20 StGB setzt eine unrechtmäßige Bereicherung des Täters nicht voraus.« (Bruttoprinzip: Aufwendungen werden nicht abgezogen)
* § 20, OGH **RS0130833** (`ECLI:AT:OGH0002:2016:RS0130833`, 14Os29/16w, zuletzt 2026-07-22): »Durch mit Strafe bedrohte Handlungen erlangte geldwerte Dienstleistungen sind vom Begriff „Vermögenswerte“ daher ebenso erfasst wie ersparte Aufwendungen oder Nutzungen von Gebrauchsvorteilen.« (solche Werte können nie sichergestellt sein, es bleibt der Wertersatz nach Abs 3)
* § 20a, OGH **RS0129916** (`ECLI:AT:OGH0002:2014:RS0129916`, 14Os110/14d, zuletzt 2026-07-15): »Der Ausschluss des Verfalls wird durch § 20a Abs 2 Z 2 StGB idgF auf Fälle beschränkt, in denen der Betroffene zivilrechtliche Ansprüche aus der Tat befriedigt oder für sie Sicherheit geleistet hat.« (bloßer Zuspruch an den Privatbeteiligten mindert nicht)
* § 20a, OGH **RS0132362** (`ECLI:AT:OGH0002:2018:RS0132362`, 13Os124/18m, zuletzt 2023-05-09): »Durch die Ausfolgung einer räuberisch erlangten (§§ 142 f StGB) und sodann sichergestellten Sache an das Opfer (§ 114 Abs 2 zweiter Satz StPO) wird dessen Rückforderungsanspruch in Betreff des durch die Tat erlangten Vermögenswerts (§ 20 Abs 1 StGB) befriedigt, die Wirkung des Verfalls demnach iSd § 20a Abs 2 Z 3 StGB erreicht.«
* § 20a, OGH **RS0131561** (`ECLI:AT:OGH0002:2017:RS0131561`, 14Os33/17k, zuletzt 2026-07-28): »Die Vermögenslosigkeit des Angeklagten stellt keinen Anwendungsfall des § 20a Abs 3 zweiter Fall StGB dar.«
* § 20a, OGH **RS0133931** (`ECLI:AT:OGH0002:2022:RS0133931`, 14Os133/21x, zuletzt 2022-02-22): »Der Verfall ist keine (Schuld voraussetzende) Strafe, sondern eine vermögensrechtliche Maßnahme eigener Art, sodass eine Anwendung der §§ 43 ff StGB von vornherein nicht in Betracht kommt.«
* § 20c, OGH **RS0128305** (`ECLI:AT:OGH0002:2012:RS0128305`, 3Ob121/12h, zuletzt 2024-12-18): »Beim strafgerichtlichen Verfall erfolgt der originäre Erwerb des lastenfreien Eigentums durch den Bund mit Eintritt der Rechtskraft des Verfallserkenntnisses ex lege.« (Wirkung, nicht modelliert)
* § 26, OGH **RS0121298** (`ECLI:AT:OGH0002:2006:RS0121298`, 13Os83/06i, zuletzt 2026-08-05): (zum Wort *geboten*) »die Deliktstauglichkeit des Gegenstands an« (Wertung `beschaffenheitGebietet`)
* § 26, OGH **RS0090389** (`ECLI:AT:OGH0002:1978:RS0090389`, 9Os15/78, zuletzt 2026-07-28): »Die Einziehung setzt voraus, dass das Tatwerkzeug nach seiner besonderen Beschaffenheit spezifisch in erster Linie zur Verwendung bei der Verübung von strafbaren Handlungen bestimmt sein muss.«
* § 26, OGH **RS0121299** (`ECLI:AT:OGH0002:2006:RS0121299`, 13Os83/06i, zuletzt 2026-08-05): »Bei in Beschlag genommenen Gegenständen ist dem Berechtigten vor deren Einziehung angemessen Gelegenheit zu geben, die besondere Deliktstauglichkeit des Gegenstands zu beseitigen.« (Abs 2 Satz 1)
* § 26, OGH **RS0090501** (`ECLI:AT:OGH0002:1976:RS0090501`, 13Os65/76, zuletzt 2024-11-19): »müssen die Voraussetzungen des § 26 Abs 1 StGB, somit eine konkrete mit Strafe bedrohte, - nicht allerdings auch eine in concreto strafbare Handlung - vorliegen« (`einziehung_ohne_verfolgung`)
* § 26, OGH **RS0088201** (`ECLI:AT:OGH0002:1976:RS0088201`, 9Os79/76, zuletzt 2026-10-19): »Einziehung und Verfall sind sachbezogene Unrechtsfolgen; es gilt für sie das Analogieverbot.« (siehe `StGB.Analogieverbot`)
* Gelesen und gestrichen (Verfahrensrecht, frühere Fassung oder Nebengesetze): § 19a RS0088035, RS0130617, RS0131448, RS0130619; § 20 RS0132346, RS0117920, RS0114233, RS0134391, RS0134949, RS0133834; § 20a RS0117920, RS0090556, RS0114746, RS0117919 (Wertgrenze einer früheren Fassung), RS0107361; § 20b RS0119545 (Günstigkeitsvergleich), RS0118463; § 26 RS0088115, RS0088184, RS0133343, RS0107294, RS0134101.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Konfiskation braucht Schuld, Einziehung nicht (`zurechnungsunfaehig_keine_konfiskation_aber_einziehung`):** Bei einem
  zurechnungsunfähigen Täter scheidet die Konfiskation aus (RS0129178), die Einziehung eines deliktstauglichen Gegenstands nicht
  (§ 26 Abs 3).
* **Wertersatz für das nicht Sichergestellte (`wertersatz_ergaenzt`):** Verfall der sichergestellten Werte und Wertersatz ergeben
  zusammen genau die erlangten Werte samt Nutzungen und Ersatzwerten (§ 20 Abs 1 bis 3), solange § 20a nichts ausschließt.
* **Gutgläubiger Dritter (`dritter_unkenntnis_kein_wertersatz`, `dritter_entgeltlich_kein_verfall`):** Wer in Unkenntnis
  erworben hat, verliert nur die sichergestellten ursprünglichen Werte (keine Nutzungen, kein Wertersatz); wer in Unkenntnis
  entgeltlich erworben hat, gar nichts.
* **Befriedigte Ansprüche mindern den Verfall (`ansprueche_mindern`):** „soweit“ heißt Abzug, nicht Ausschluss (§ 20a Abs 2 Z 2).

**Annahmen:**
* Werte in Cent; „soweit“ ist bei § 20a Abs 2 Z 2 und Z 3 ein Abzug mit Untergrenze null. Bei § 20a Abs 1, Abs 2 Z 1 und
  Abs 3 und bei § 20c Abs 1 setzt das Modell „soweit“ ganz oder gar nicht um (der Aufrufer gibt nur den betroffenen Teil ein);
  der erweiterte Verfall (`erweiterterVerfallW`) rechnet keinen Umfang, `verfallUmfang` gilt dort nur nach dem Verweis.
* Unbestimmte Begriffe (außer Verhältnis, Deliktstauglichkeit, Gewähr, naheliegende rechtswidrige Herkunft) sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p20b/abs2a/satz2: Beweiswürdigungsregel (worauf das Gericht seine Überzeugung stützen kann), keine Rechenregel.
* Der Katalog der Anlasstaten des § 20b Abs 2a im Einzelnen (Eingabe `katalogtat`), die Sicherstellung und Beschlagnahme nach der
  StPO und der Eigentumserwerb des Bundes (RS0128305).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19a, 20, 20a, 20b, 20c, 26 StGB (Konfiskation, Verfall, erweiterter Verfall, Einziehung), OGH RS0129178 | `dritter_unkenntnis_kein_wertersatz`, `ansprueche_mindern`, `einziehung_ohne_verfolgung`, `zurechnungsunfaehig_keine_konfiskation_aber_einziehung`

namespace AustrianLawLean.StGB.VerfallEinziehung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Tatbezug eines Gegenstands (§ 19a Abs 1, § 26 Abs 1) -/

/-- Wie ein Gegenstand mit der Tat zusammenhängt (§ 19a Abs 1, § 26 Abs 1). -/
inductive Tatbezug where
  /-- Zur Begehung verwendet (nicht bloß anlässlich, RS0134931). -/
  | verwendet
  /-- Zur Verwendung bei der Begehung bestimmt. -/
  | bestimmt
  /-- Durch die Handlung hervorgebracht. -/
  | hervorgebracht
  /-- Kein solcher Bezug (etwa mit der Beute gekauft, RS0134932). -/
  | keiner
  deriving DecidableEq, Repr

/-- Hat der Gegenstand einen der drei Bezüge? -/
def Tatbezug.erfasst : Tatbezug → Bool
  | .keiner => false
  | _ => true

/-! ## Konfiskation (§ 19a) -/

/-- Sachverhalt einer Konfiskation. -/
structure Konfiskation where
  bezug : Tatbezug
  /-- Ersatzwert eines solchen Gegenstands (Abs 1a) statt des Gegenstands selbst. -/
  ersatzwert : Bool
  /-- Ist die Tat eine vorsätzliche Straftat, rechtswidrig und schuldhaft begangen (RS0129178)? -/
  straftatVorsaetzlichSchuldhaft : Wertung := .offen
  /-- Steht der Gegenstand (Ersatzwert) zur Zeit der Entscheidung erster Instanz im Eigentum des Täters? -/
  eigentumDesTaeters : Bool
  /-- Abs 2: Steht die Konfiskation außer Verhältnis zur Bedeutung der Tat oder zum Vorwurf? -/
  ausserVerhaeltnis : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis einer vermögensrechtlichen Anordnung über einen Gegenstand. -/
inductive Anordnung where
  /-- Anzuordnen (konfiszieren, einziehen). -/
  | anordnen
  /-- Voraussetzungen erfüllt, aber davon abzusehen. -/
  | absehen
  /-- Eine Voraussetzung fehlt fest (nicht: „Gegenstand ist frei“; andere Anordnungen bleiben zu prüfen). -/
  | voraussetzungFehlt
  | offen
  deriving DecidableEq, Repr

/-- § 19a StGB: Konfiskation. Ersatzwerte (Abs 1a) werden wie der Gegenstand behandelt; Eigentum zur Zeit der Entscheidung erster
    Instanz für beide.
    @key p19a/abs1, p19a/abs1a, p19a/abs2 -/
def konfiskation (k : Konfiskation) : Anordnung :=
  if !k.bezug.erfasst || !k.eigentumDesTaeters then .voraussetzungFehlt
  else match k.straftatVorsaetzlichSchuldhaft with
    | .nein => .voraussetzungFehlt
    | .offen => .offen
    | .ja =>
      match k.ausserVerhaeltnis with
      | .ja => .absehen
      | .nein => .anordnen
      | .offen => .offen

/-- § 19a Abs 1a: Ein Ersatzwert ist wie der Gegenstand selbst zu behandeln (das Feld ändert das Ergebnis nicht). -/
theorem ersatzwert_wie_gegenstand (k : Konfiskation) :
    konfiskation { k with ersatzwert := true } = konfiskation { k with ersatzwert := false } := rfl

/-! ## Verfall (§§ 20, 20a) -/

/-- Sachverhalt eines Verfalls gegenüber einem Betroffenen (Täter oder Dritter). Werte in Cent; nach RS0129964 nur, was dieser
    Betroffene tatsächlich erlangt hat. -/
structure Verfall where
  /-- § 20 Abs 1: für oder durch die Tat erlangte Vermögenswerte. `none`: Umfang nicht oder nur mit unverhältnismäßigem Aufwand
      ermittelbar (Abs 4). -/
  erlangtCent : Option Nat
  /-- § 20 Abs 4: Umfang nach der Überzeugung des Gerichts, falls nicht ermittelbar. -/
  festgesetztCent : Nat
  /-- § 20 Abs 2: Nutzungen und Ersatzwerte. -/
  nutzungenErsatzCent : Nat
  /-- Wert der davon sichergestellten oder beschlagnahmten Vermögenswerte (§ 20 Abs 3). -/
  sichergestelltCent : Nat
  /-- Ist der Betroffene ein Dritter (nicht der Täter)? -/
  dritter : Bool
  /-- Hat der Dritte in Unkenntnis der mit Strafe bedrohten Handlung erworben (§ 20a Abs 1)? -/
  inUnkenntnis : Bool
  /-- Hat er entgeltlich erworben (§ 20a Abs 2 Z 1)? -/
  entgeltlich : Bool
  /-- § 20a Abs 2 Z 2: befriedigte oder besicherte zivilrechtliche Ansprüche aus der Tat. -/
  befriedigtCent : Nat
  /-- § 20a Abs 2 Z 3: durch andere rechtliche Maßnahmen erreichte Wirkung. -/
  andereMassnahmenCent : Nat
  /-- § 20a Abs 3: Steht der Wert oder die Aussicht auf Einbringung außer Verhältnis zum Verfahrensaufwand? -/
  ausserVerhaeltnisZumAufwand : Wertung := .offen
  deriving DecidableEq, Repr

/-- Was der Verfall umfasst: die Verfallssumme der sichergestellten Werte und den Geldbetrag (Wertersatz). -/
structure Verfallsumfang where
  sichergestelltCent : Nat
  wertersatzCent : Nat
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 4: der Umfang des Erlangten (ermittelt oder festgesetzt).
    @key p20/abs1, p20/abs4 -/
def Verfall.erlangt (v : Verfall) : Nat := v.erlangtCent.getD v.festgesetztCent

/-- § 20 Abs 2 und § 20a Abs 1: Umfasst der Verfall Nutzungen und Ersatzwerte und den Wertersatz? Nicht gegenüber einem Dritten,
    der in Unkenntnis erworben hat.
    @key p20/abs2, p20a/abs1 -/
def Verfall.erweitert (v : Verfall) : Bool := !(v.dritter && v.inUnkenntnis)

/-- §§ 20, 20a StGB: Umfang des Verfalls. Grundlage sind das Erlangte und, wo zulässig, Nutzungen und Ersatzwerte; davon gehen die
    befriedigten Ansprüche und die durch andere Maßnahmen erreichte Wirkung ab („soweit“); sichergestellte Werte verfallen selbst,
    der Rest als Geldbetrag (Abs 3), außer gegenüber dem gutgläubigen Dritten. `none`, wenn die Verhältnismäßigkeit zum Aufwand
    offen ist.
    @key p20/abs3, p20a/abs2/satz1, p20a/abs2/z1-3, p20a/abs3 -/
def verfallUmfang (v : Verfall) : Option Verfallsumfang :=
  if v.dritter && v.inUnkenntnis && v.entgeltlich then some ⟨0, 0⟩
  else
    let basis := if v.erweitert then v.erlangt + v.nutzungenErsatzCent else v.erlangt
    let rest := basis - v.befriedigtCent - v.andereMassnahmenCent
    let gesichert := min v.sichergestelltCent rest
    let ersatz := if v.erweitert then rest - gesichert else 0
    match v.ausserVerhaeltnisZumAufwand with
    | .ja => some ⟨0, 0⟩
    | .offen => none
    | .nein => some ⟨gesichert, ersatz⟩

/-- Ein Muster: Täter mit 10 000 Euro Beute und 500 Euro Zinsen, davon 4 000 Euro sichergestellt. -/
def musterTaeter : Verfall :=
  { erlangtCent := some 1000000, festgesetztCent := 0, nutzungenErsatzCent := 50000, sichergestelltCent := 400000,
    dritter := false, inUnkenntnis := false, entgeltlich := false, befriedigtCent := 0, andereMassnahmenCent := 0,
    ausserVerhaeltnisZumAufwand := .nein }

/-- **Befund (§ 20 Abs 3):** Sichergestelltes und Wertersatz ergeben zusammen das Erlangte samt Nutzungen. -/
theorem wertersatz_ergaenzt : verfallUmfang musterTaeter = some ⟨400000, 650000⟩ := by decide

/-- **Satz (§ 20 Abs 3):** Beim Täter ohne Abzüge ist die Summe aus Sichergestelltem und Wertersatz genau das Erlangte samt
    Nutzungen und Ersatzwerten. -/
theorem summe_ist_erlangtes (v : Verfall) (hd : v.dritter = false) (hb : v.befriedigtCent = 0)
    (ha : v.andereMassnahmenCent = 0) (hv : v.ausserVerhaeltnisZumAufwand = .nein) :
    ∃ u, verfallUmfang v = some u ∧ u.sichergestelltCent + u.wertersatzCent = v.erlangt + v.nutzungenErsatzCent := by
  refine ⟨⟨min v.sichergestelltCent (v.erlangt + v.nutzungenErsatzCent),
    v.erlangt + v.nutzungenErsatzCent - min v.sichergestelltCent (v.erlangt + v.nutzungenErsatzCent)⟩, ?_, ?_⟩
  · simp [verfallUmfang, Verfall.erweitert, hd, hb, ha, hv]
  · simp only
    have := Nat.min_le_right v.sichergestelltCent (v.erlangt + v.nutzungenErsatzCent)
    omega

/-- **Befund (§ 20a Abs 1):** Der Dritte, der in Unkenntnis (unentgeltlich) erworben hat, verliert nur die sichergestellten
    ursprünglichen Werte, keine Nutzungen und keinen Wertersatz. -/
theorem dritter_unkenntnis_kein_wertersatz :
    verfallUmfang { musterTaeter with dritter := true, inUnkenntnis := true } = some ⟨400000, 0⟩ := by decide

/-- **Befund (§ 20a Abs 2 Z 1):** Der Dritte, der in Unkenntnis entgeltlich erworben hat, verliert nichts. -/
theorem dritter_entgeltlich_kein_verfall :
    verfallUmfang { musterTaeter with dritter := true, inUnkenntnis := true, entgeltlich := true } = some ⟨0, 0⟩ ∧
    verfallUmfang { musterTaeter with dritter := true, inUnkenntnis := false, entgeltlich := true } =
      some ⟨400000, 650000⟩ := by
  decide

/-- **Befund (§ 20a Abs 2 Z 2):** Befriedigte Ansprüche mindern den Verfall um ihren Betrag. -/
theorem ansprueche_mindern :
    verfallUmfang { musterTaeter with befriedigtCent := 300000 } = some ⟨400000, 350000⟩ ∧
    verfallUmfang { musterTaeter with befriedigtCent := 2000000 } = some ⟨0, 0⟩ := by
  decide

/-- **Satz (§ 20a Abs 2):** Auch die durch andere Maßnahmen erreichte Wirkung mindert den Verfall. -/
theorem andere_massnahmen_mindern :
    verfallUmfang { musterTaeter with andereMassnahmenCent := 300000 } = some ⟨400000, 350000⟩ := by
  decide

/-- Das Muster ist der Täter selbst, ohne festgesetzten Betrag. -/
theorem muster_taeter_daten :
    musterTaeter.dritter = false ∧ musterTaeter.inUnkenntnis = false ∧ musterTaeter.festgesetztCent = 0 := ⟨rfl, rfl, rfl⟩

/-- **§ 20 Abs 4:** Ist der Umfang nicht ermittelbar, gilt der vom Gericht festgesetzte; § 20a Abs 3: offene Verhältnismäßigkeit
    lässt den Umfang offen, Unverhältnismäßigkeit führt zum Absehen. -/
theorem schaetzung_und_aufwand :
    verfallUmfang { musterTaeter with erlangtCent := none, festgesetztCent := 800000 } = some ⟨400000, 450000⟩ ∧
    verfallUmfang { musterTaeter with ausserVerhaeltnisZumAufwand := .offen } = none ∧
    verfallUmfang { musterTaeter with ausserVerhaeltnisZumAufwand := .ja } = some ⟨0, 0⟩ := by
  decide

/-- **Befund (RS0129964):** Jeder Empfänger verliert nur, was er selbst erlangt hat: Zwei Empfänger je 5 000 Euro ergeben je
    5 000 Euro, nicht je 10 000 Euro. -/
theorem verfall_je_empfaenger :
    verfallUmfang { musterTaeter with erlangtCent := some 500000, nutzungenErsatzCent := 0, sichergestelltCent := 0 } =
      some ⟨0, 500000⟩ := by
  decide

/-- **Befund (RS0134932):** Mit der Raubbeute gekaufte Gegenstände sind nicht zu konfiszieren (kein Tatbezug), unterliegen aber
    als Ersatzwerte dem Verfall. -/
theorem raubbeute_kauf_verfall_statt_konfiskation :
    konfiskation { bezug := .keiner, ersatzwert := false, straftatVorsaetzlichSchuldhaft := .ja, eigentumDesTaeters := true,
                   ausserVerhaeltnis := .nein } = .voraussetzungFehlt ∧
    verfallUmfang { musterTaeter with erlangtCent := some 0, nutzungenErsatzCent := 200000, sichergestelltCent := 200000 } =
      some ⟨200000, 0⟩ := by
  decide

/-! ## Erweiterter Verfall (§§ 20b, 20c) -/

/-- Sachverhalt eines erweiterten Verfalls. -/
structure ErweiterterVerfall where
  /-- Abs 1: Verfügungsmacht einer kriminellen Organisation oder terroristischen Vereinigung oder Mittel der
      Terrorismusfinanzierung. -/
  organisationsvermoegen : Bool
  /-- § 20c Abs 1: Bestehen Rechtsansprüche Unbeteiligter? -/
  anspruecheUnbeteiligter : Bool
  /-- Abs 2: rechtswidrige Tat nach §§ 278 oder 278c (oder ein solches Verbrechen) begangen. -/
  vereinigungstat : Bool
  /-- Abs 2: Vermögenswerte in zeitlichem Zusammenhang mit dieser Tat erlangt. -/
  zeitlicherZusammenhang : Bool
  /-- Abs 2: Liegt die Annahme nahe, dass sie aus einer rechtswidrigen Tat stammen? -/
  herkunftRechtswidrigNaheliegend : Wertung := .offen
  /-- Abs 2: Ist die rechtmäßige Herkunft glaubhaft gemacht? -/
  rechtmaessigGlaubhaft : Wertung := .offen
  /-- Abs 2a: in einem Verfahren wegen einer Katalogtat sichergestellt oder beschlagnahmt. -/
  katalogtat : Bool
  /-- Abs 2a: Stammen sie aus einer mit Strafe bedrohten Handlung (Überzeugung des Gerichts)? -/
  stammtAusTat : Wertung := .offen
  /-- Abs 2a: Kann der Betroffene nicht wegen dieser Straftat verfolgt oder verurteilt werden? -/
  nichtVerfolgbar : Bool
  deriving DecidableEq, Repr

/-- § 20b Abs 1 mit § 20c Abs 1: Organisationsvermögen ist zu verfallen, soweit keine Rechtsansprüche Unbeteiligter bestehen.
    @key p20b/abs1, p20c/abs1 -/
def ErweiterterVerfall.abs1 (e : ErweiterterVerfall) : Bool := e.organisationsvermoegen && !e.anspruecheUnbeteiligter

/-- § 20b Abs 2: zeitlicher Zusammenhang mit einer Vereinigungstat, naheliegende rechtswidrige Herkunft, keine glaubhafte
    rechtmäßige Herkunft.
    @key p20b/abs2 -/
def ErweiterterVerfall.abs2W (e : ErweiterterVerfall) : Wertung :=
  Wertung.und (Wertung.ofBool (e.vereinigungstat && e.zeitlicherZusammenhang))
    (Wertung.und e.herkunftRechtswidrigNaheliegend (Wertung.nicht e.rechtmaessigGlaubhaft))

/-- § 20b Abs 2a Satz 1: sichergestellte Werte aus einer Katalogtat, wenn der Betroffene nicht verfolgt oder verurteilt werden kann.
    @key p20b/abs2a/satz1 -/
def ErweiterterVerfall.abs2aW (e : ErweiterterVerfall) : Wertung :=
  Wertung.und (Wertung.ofBool (e.katalogtat && e.nichtVerfolgbar)) e.stammtAusTat

/-- §§ 20b, 20c StGB: Sind die Werte nach einem der drei Absätze für verfallen zu erklären? Für den Umfang gelten § 20 Abs 2 bis 4
    (§ 20b Abs 3) und § 20a (§ 20c Abs 2) entsprechend, also `verfallUmfang`.
    @key p20b/abs3, p20c/abs2 -/
def erweiterterVerfallW (e : ErweiterterVerfall) : Wertung :=
  Wertung.oder (Wertung.ofBool e.abs1) (Wertung.oder e.abs2W e.abs2aW)

/-- Beispiele: Organisationsvermögen (ohne Ansprüche Dritter) verfällt; mit Ansprüchen Unbeteiligter nicht nach Abs 1; nach Abs 2
    nur, wenn die rechtmäßige Herkunft nicht glaubhaft ist; nach Abs 2a nur bei Nichtverfolgbarkeit. -/
theorem beispiele_erweitert :
    let leer : ErweiterterVerfall :=
      { organisationsvermoegen := false, anspruecheUnbeteiligter := false, vereinigungstat := false,
        zeitlicherZusammenhang := false, herkunftRechtswidrigNaheliegend := .nein, rechtmaessigGlaubhaft := .nein,
        katalogtat := false, stammtAusTat := .nein, nichtVerfolgbar := false }
    erweiterterVerfallW { leer with organisationsvermoegen := true } = .ja ∧
    erweiterterVerfallW { leer with organisationsvermoegen := true, anspruecheUnbeteiligter := true } = .nein ∧
    erweiterterVerfallW { leer with vereinigungstat := true, zeitlicherZusammenhang := true,
                                    herkunftRechtswidrigNaheliegend := .ja, rechtmaessigGlaubhaft := .ja } = .nein ∧
    erweiterterVerfallW { leer with vereinigungstat := true, zeitlicherZusammenhang := true,
                                    herkunftRechtswidrigNaheliegend := .ja, rechtmaessigGlaubhaft := .offen } = .offen ∧
    erweiterterVerfallW { leer with vereinigungstat := true, zeitlicherZusammenhang := false,
                                    herkunftRechtswidrigNaheliegend := .ja, rechtmaessigGlaubhaft := .nein } = .nein ∧
    erweiterterVerfallW { leer with vereinigungstat := true, zeitlicherZusammenhang := true,
                                    herkunftRechtswidrigNaheliegend := .ja, rechtmaessigGlaubhaft := .nein } = .ja ∧
    erweiterterVerfallW { leer with katalogtat := true, stammtAusTat := .ja, nichtVerfolgbar := true } = .ja ∧
    erweiterterVerfallW { leer with katalogtat := true, stammtAusTat := .ja, nichtVerfolgbar := false } = .nein := by
  decide

/-! ## Einziehung (§ 26) -/

/-- Sachverhalt einer Einziehung. -/
structure Einziehung where
  bezug : Tatbezug
  /-- Liegt eine mit Strafe bedrohte Handlung vor (nicht notwendig eine strafbare, RS0090501)? -/
  mitStrafeBedroht : Bool
  /-- Abs 1: Ist die Einziehung nach der besonderen Beschaffenheit geboten (Deliktstauglichkeit, RS0121298)? -/
  beschaffenheitGebietet : Wertung := .offen
  /-- Abs 2 Satz 1: Hat der Berechtigte die besondere Beschaffenheit beseitigt? -/
  beschaffenheitBeseitigt : Bool
  /-- Abs 2 Satz 2: Hat eine an der strafbaren Handlung nicht beteiligte Person Rechtsansprüche auf den Gegenstand? -/
  unbeteiligterBerechtigter : Bool
  /-- Abs 2 Satz 2: Bietet diese Person keine Gewähr gegen die Verwendung zu strafbaren Handlungen? -/
  keineGewaehr : Wertung := .offen
  /-- Abs 3: Kann eine bestimmte Person verfolgt oder verurteilt werden (für die Einziehung unerheblich)? -/
  personVerfolgbar : Bool
  deriving DecidableEq, Repr

/-- § 26 StGB: Einziehung. Die Verfolgbarkeit einer Person ist nach Abs 3 unerheblich (`einziehung_ohne_verfolgung`).
    @key p26/abs1, p26/abs2/satz1-2, p26/abs3 -/
def einziehung (e : Einziehung) : Anordnung :=
  if !e.bezug.erfasst || !e.mitStrafeBedroht then .voraussetzungFehlt
  else match e.beschaffenheitGebietet with
    | .nein => .voraussetzungFehlt
    | .offen => .offen
    | .ja =>
      if e.beschaffenheitBeseitigt then .absehen
      else if e.unbeteiligterBerechtigter then
        match e.keineGewaehr with
        | .ja => .anordnen
        | .nein => .voraussetzungFehlt
        | .offen => .offen
      else .anordnen

/-- **Satz (§ 26 Abs 3):** Ob eine bestimmte Person verfolgt oder verurteilt werden kann, ändert nichts. -/
theorem einziehung_ohne_verfolgung (e : Einziehung) :
    einziehung { e with personVerfolgbar := true } = einziehung { e with personVerfolgbar := false } := rfl

/-- **Befund:** Ein zurechnungsunfähiger Täter (Tat nicht schuldhaft) verliert seinen Gegenstand nicht durch Konfiskation, wohl aber
    einen deliktstauglichen Gegenstand durch Einziehung. -/
theorem zurechnungsunfaehig_keine_konfiskation_aber_einziehung :
    konfiskation { bezug := .verwendet, ersatzwert := false, straftatVorsaetzlichSchuldhaft := .nein,
                   eigentumDesTaeters := true, ausserVerhaeltnis := .nein } = .voraussetzungFehlt ∧
    einziehung { bezug := .verwendet, mitStrafeBedroht := true, beschaffenheitGebietet := .ja, beschaffenheitBeseitigt := false,
                 unbeteiligterBerechtigter := false, personVerfolgbar := false } = .anordnen := by
  decide

/-- **Satz (§ 26 Abs 1):** Ohne erfassten Tatbezug, ohne mit Strafe bedrohte Handlung oder ohne Gebotenheit fehlt die
    Voraussetzung. -/
theorem einziehung_voraussetzungen :
    einziehung { bezug := .verwendet, mitStrafeBedroht := false, beschaffenheitGebietet := .ja, beschaffenheitBeseitigt := false,
                 unbeteiligterBerechtigter := false, personVerfolgbar := true } = .voraussetzungFehlt ∧
    einziehung { bezug := .verwendet, mitStrafeBedroht := true, beschaffenheitGebietet := .nein, beschaffenheitBeseitigt := false,
                 unbeteiligterBerechtigter := false, personVerfolgbar := true } = .voraussetzungFehlt := by
  decide

/-- Nicht-Leerheit: alle Ausgänge der Einziehung und der Konfiskation. -/
theorem beispiele_einziehung_konfiskation :
    einziehung { bezug := .bestimmt, mitStrafeBedroht := true, beschaffenheitGebietet := .ja, beschaffenheitBeseitigt := true,
                 unbeteiligterBerechtigter := false, personVerfolgbar := true } = .absehen ∧
    einziehung { bezug := .bestimmt, mitStrafeBedroht := true, beschaffenheitGebietet := .ja, beschaffenheitBeseitigt := false,
                 unbeteiligterBerechtigter := true, keineGewaehr := .nein, personVerfolgbar := true } = .voraussetzungFehlt ∧
    einziehung { bezug := .bestimmt, mitStrafeBedroht := true, beschaffenheitGebietet := .ja, beschaffenheitBeseitigt := false,
                 unbeteiligterBerechtigter := true, keineGewaehr := .ja, personVerfolgbar := true } = .anordnen ∧
    einziehung { bezug := .bestimmt, mitStrafeBedroht := true, beschaffenheitBeseitigt := false,
                 unbeteiligterBerechtigter := false, personVerfolgbar := true } = .offen ∧
    konfiskation { bezug := .hervorgebracht, ersatzwert := true, straftatVorsaetzlichSchuldhaft := .ja,
                   eigentumDesTaeters := true, ausserVerhaeltnis := .ja } = .absehen ∧
    konfiskation { bezug := .hervorgebracht, ersatzwert := true, straftatVorsaetzlichSchuldhaft := .ja,
                   eigentumDesTaeters := true, ausserVerhaeltnis := .nein } = .anordnen ∧
    konfiskation { bezug := .hervorgebracht, ersatzwert := false, straftatVorsaetzlichSchuldhaft := .ja,
                   eigentumDesTaeters := false, ausserVerhaeltnis := .nein } = .voraussetzungFehlt ∧
    konfiskation { bezug := .hervorgebracht, ersatzwert := false, eigentumDesTaeters := true } = .offen := by
  decide

end AustrianLawLean.StGB.VerfallEinziehung
