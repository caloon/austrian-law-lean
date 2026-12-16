import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Betrugsdelikte

/-!
# Tätige Reue bei Vermögensdelikten (§ 167 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 167 (`NOR40177267`).

Das Modul prüft die tätige Reue nach § 167 als **Strafaufhebungsgrund**: Es setzt auf den Prüfausgang eines Tatbestands auf
(`Vermoegensrahmen.Ergebnis`, etwa aus `StGB.Betrugsdelikte`, `StGB.Untreue`, `StGB.Krida`, `StGB.Hehlerei`) und macht aus „strafbar“
„strafaufgehoben“, wenn die tätige Reue wirkt (`mitTaetigerReue`). Der Tatbestand bleibt dabei erfüllt; die tätige Reue wirkt nie
auf einen nicht erfüllten Tatbestand (`mitTaetigerReue_nichtErfuellt`). Die „Behörde“ ist die des § 151 Abs 3
(`Betrugsdelikte.Stelle`); die Tatbestände des Kataloges (Abs 1) sind als `Delikt167` benannt, ihre Prüfung liegt in den
jeweiligen Modulen. Geld spielt hier keine Rolle (der „ganze Schaden“ ist ein Merkmal, kein Betrag).

Zitate:
* **§ 167 StGB Abs 1:** „Die Strafbarkeit wegen Sachbeschädigung, Datenbeschädigung, Störung der Funktionsfähigkeit eines Computersystems, Diebstahls, Entziehung von Energie, Veruntreuung, Unterschlagung, dauernder Sachentziehung, Eingriffs in fremdes Jagd- oder Fischereirecht, Entwendung, Betrugs, betrügerischen Datenverarbeitungsmißbrauchs, Erschleichung einer Leistung, Notbetrugs, Untreue, Geschenkannahme durch Machthaber, Förderungsmißbrauchs, betrügerischen Anmeldens zur Sozialversicherung oder Bauarbeiter- Urlaubs- und Abfertigungskasse, Wuchers, betrügerischer Krida, Schädigung fremder Gläubiger, Begünstigung eines Gläubigers, grob fahrlässiger Beeinträchtigung von Gläubigerinteressen, Vollstreckungsvereitelung und Hehlerei wird durch tätige Reue aufgehoben.“
* **§ 167 StGB Abs 2:** „Dem Täter kommt tätige Reue zustatten, wenn er, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, wenngleich auf Andringen des Verletzten, so doch ohne hiezu gezwungen zu sein, […] den ganzen aus seiner Tat entstandenen Schaden gutmacht oder […] sich vertraglich verpflichtet, dem Verletzten binnen einer bestimmten Zeit solche Schadensgutmachung zu leisten. […] In letzterem Fall lebt die Strafbarkeit wieder auf, wenn der Täter seine Verpflichtung nicht einhält.“
* **§ 167 StGB Abs 3:** „Der Täter ist auch nicht zu bestrafen, wenn er den ganzen aus seiner Tat entstandenen Schaden im Zug einer Selbstanzeige, die der Behörde (§ 151 Abs. 3) sein Verschulden offenbart, durch Erlag bei dieser Behörde gutmacht.“
* **§ 167 StGB Abs 4:** „Der Täter, der sich um die Schadensgutmachung ernstlich bemüht hat, ist auch dann nicht zu bestrafen, wenn ein Dritter in seinem Namen oder wenn ein anderer an der Tat Mitwirkender den ganzen aus der Tat entstandenen Schaden unter den im Abs. 2 genannten Voraussetzungen gutmacht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 167 (137 Treffer); alle zehn gelesen, die übrigen nicht. Nicht
abgefragt: VwGH und VfGH. Eingeordnet:
* **Freiwilligkeit (Abs 2):** OGH RS0095085: »Freiwilligkeit liegt nur dann vor, wenn die Gutmachung des Schadens unter Umständen erfolgt, unter denen es dem Täter unbenommen ist, die Schadensgutmachung mit Erfolg zu verweigern.« OGH RS0095070: »Keine Freiwilligkeit, wenn der Täter mit einem zur Überführung ausreichenden Verdacht konfrontiert wird und die Schadensgutmachung genötigterweise unter Druck der Verhältnisse vornimmt.« OGH RS0095274: »Mit der Wendung "ohne hiezu gezwungen zu sein" stellt § 167 Abs 2 StGB nicht auf eine Willensbeeinflussung wegen drohender Anzeigeerstattung und strafgerichtlicher Verfolgung, sondern auf die Unvermeidbarkeit der Schadensgutmachung ab.« Das ist die Wertung `gezwungen`.
* **Vertragliche Verpflichtung (Abs 2 Z 2):** OGH RS0112227: »Tätige Reue kommt nach § 167 Abs 2 Z 2 StGB dem Täter nur zugute, wenn er sich gegenüber dem Geschädigten vertraglich (schriftlich oder mündlich) zur Gutmachung des ganzen aus der Tat entstandenen Schadens verpflichtet und diese Verpflichtung auch einhält.« OGH RS0095387: »Tätige Reue nach § 167 Abs 2 Z 2 StGB verlangt Gutmachung des ganzen aus der Tat entstandenen Schadens binnen einer bestimmten Zeit.« Das ist `Gutmachung.verpflichtet`.
* **Gutmachung durch den Verletzten, Dritte (Abs 4):** OGH RS0095360: Schadensgutmachung auch durch freiwilligen Verzicht des Verletzten auf die angebotene Schadenssumme (ähnlich einer Entsagung nach § 1444 ABGB); nicht eigens modelliert (zählt als Gutmachung `ganz`). OGH RS0095524: »Bloße Schadensgutmachung durch einen Dritten ohne ernstliches Bemühen des Täters macht diesen nicht straflos.« OGH RS0095505: »Voraussetzung für die tätige Reue nach § 167 Abs 4 StGB ist, dass sich der Täter um die Schadensgutmachung ernstlich bemüht hat. Es ist somit ein aktives Mitwirken an der Schadensgutmachung zumindest in der Form einer konkludenten Handlung erforderlich.« (`ernstlichBemueht`)
* **Kenntnis der Behörde:** OGH RS0095184: »Der Ausschluss der tätigen Reue setzt lediglich voraus, dass die Behörde vom Verschulden des Täters erfahren hat; eines Tätigwerdens, insbesondere der Vornahme von Erhebungen in bestimmter Form, bedarf es nicht.« Daher genügt die Kenntnis (`Betrugsdelikte.Stelle.istBehoerde`). OGH RS0119506, RS0094809, RS0094812 zur Behörde stehen bei `StGB.Betrugsdelikte` (§ 151 Abs 3).
* **Gesamttat:** OGH RS0090642: »Waren die einzelnen Angriffe des Täters nur Teile einer Gesamttat und in Ausführung eines einheitlichen Willensentschlusses unternommen worden, kommt tätige Reue dem Angeklagten nur dann zustatten, wenn er den gesamten aus seinen Straftaten entstandenen Schaden, noch bevor die Obrigkeit von seinem Versch…« (das Feld `ganzerSchaden` meint den ganzen Schaden der Gesamttat; die Abgrenzung der Gesamttat ist nicht modelliert).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 167 Abs 1 führt einen Katalog von Tatbeständen auf; das Vorenthalten von Dienstnehmerbeiträgen (§ 153c) kommt darin nicht vor
  (§ 153c Abs 3 hat eigene Regeln, `StGB.Untreue`), ebenso nicht Raub, Erpressung, Geldwäscherei (§ 165a hat eigene Regeln) und
  Brandstiftung. Das Modell folgt der Aufzählung (`Delikt167.imKatalog`).
* § 167 Abs 3 nennt den Erlag „im Zug“ der Selbstanzeige; wann das noch im Zug der Selbstanzeige geschieht, sagt der Text nicht. Das Modell führt dafür eine Wertung (`selbstanzeigeMitErlag`), die offen sein kann; „binnen einer bestimmten Zeit“ (Abs 2 Z 2) ist die Wertung `binnenBestimmterZeit` der Verpflichtung.

## Befunde

* **Katalog (`katalog_grenzen`):** Hehlerei, Betrug, Untreue, Wucher und Krida sind im Katalog; Raub, Erpressung, Geldwäscherei und das
  Vorenthalten von Dienstnehmerbeiträgen nicht.
* **Die tätige Reue ändert den Tatbestand nie (`mitTaetigerReue_nichtErfuellt`):** Wo der Tatbestand nicht erfüllt ist, bleibt er es.
* **Kenntnis der Behörde schließt aus (`reue_pruefung`), Selbstanzeige mit Erlag nicht (`selbstanzeige_erlag`).**
* **Vertragliche Verpflichtung lebt wieder auf (`reue_verpflichtung`).**
* **Dritte (`reue_dritter`):** Gutmachung durch einen Dritten wirkt nur, wenn der Täter sich ernstlich bemüht hat.

**Annahmen:**
* Der „ganze Schaden“ und der Katalog sind Eingaben; die Prüfung des Tatbestands geschieht in den anderen Modulen.
* Ob die Gutmachung unter Druck erfolgte, ist eine Wertung (`gezwungen`), die offen bleiben kann.

## Nicht modelliert

* Die Gesamttat (RS0090642), Verjährung, Beteiligung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 167 StGB, OGH RS0095085, RS0095070, RS0095274, RS0112227, RS0095387, RS0095360, RS0095524, RS0095505 | `katalog_grenzen`, `reue_pruefung`, `selbstanzeige_erlag`, `reue_verpflichtung`

namespace AustrianLawLean.StGB.TaetigeReue

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Ergebnis)
open AustrianLawLean.StGB.Betrugsdelikte (Stelle)

/-- Die Tatbestände des Kataloges in Abs 1 (nur benannt). -/
inductive Delikt167 where
  | sachbeschaedigung | datenbeschaedigung | stoerungComputersystem | diebstahl | entziehungEnergie | veruntreuung | unterschlagung
  | dauerndeSachentziehung | eingriffJagdFischerei | entwendung | betrug | betruegerischerDatenverarbeitungsmissbrauch
  | erschleichungLeistung | notbetrug | untreue | geschenkannahmeMachthaber | foerderungsmissbrauch | betruegerischesAnmelden
  | wucher | betruegerischeKrida | schaedigungFremderGlaeubiger | beguenstigungGlaeubiger | grobFahrlaessigeBeeintraechtigung
  | vollstreckungsvereitelung | hehlerei
  /-- Ein Tatbestand, der im Katalog nicht genannt ist (etwa Raub, Erpressung, Geldwäscherei, Vorenthalten von
      Dienstnehmerbeiträgen, Brandstiftung). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 167 Abs 1: Die Strafbarkeit wegen der aufgezählten Tatbestände wird durch tätige Reue aufgehoben.
    @key p167/abs1 -/
def Delikt167.imKatalog : Delikt167 → Bool
  | .anderes => false
  | _ => true

/-- Grenzfälle des Kataloges. -/
theorem katalog_grenzen :
    Delikt167.hehlerei.imKatalog = true ∧ Delikt167.betrug.imKatalog = true ∧ Delikt167.untreue.imKatalog = true ∧
    Delikt167.wucher.imKatalog = true ∧ Delikt167.betruegerischeKrida.imKatalog = true ∧ Delikt167.anderes.imKatalog = false := by decide

/-- Wie wird der Schaden gutgemacht? -/
inductive Gutmachung where
  /-- Keine Gutmachung. -/
  | keine
  /-- Abs 2 Z 1: den ganzen aus der Tat entstandenen Schaden gutgemacht. -/
  | ganz
  /-- Abs 2 Z 2: sich vertraglich verpflichtet, dem Verletzten Gutmachung zu leisten, und zwar binnen einer bestimmten Zeit
      (`binnenBestimmterZeit`, OGH RS0095387; Satz 1); hält er die Verpflichtung nicht ein (`eingehalten`), lebt die Strafbarkeit
      wieder auf (Satz 2). -/
  | verpflichtet (binnenBestimmterZeit : Wertung) (eingehalten : Bool)
  deriving DecidableEq, Repr

/-- Wer hat gutgemacht? (Abs 4) -/
inductive Gutmacher where
  /-- Der Täter selbst. -/
  | taeter
  /-- Ein Dritter in seinem Namen oder ein anderer an der Tat Mitwirkender (Abs 4). -/
  | dritter
  deriving DecidableEq, Repr

/-- Sachverhalt der tätigen Reue. -/
structure Reue where
  delikt : Delikt167
  /-- Die Stelle, die vom Verschulden des Täters schon erfahren hat (`none`: noch keine). -/
  kenntnisVon : Option Stelle
  /-- Der Täter war gezwungen (Unvermeidbarkeit der Gutmachung, OGH RS0095274); `nein`: freiwillig, auch auf Andringen des
      Verletzten. -/
  gezwungen : Wertung
  gutmachung : Gutmachung
  gutmacher : Gutmacher
  /-- Abs 4: Der Täter hat sich um die Schadensgutmachung ernstlich bemüht. -/
  ernstlichBemueht : Bool
  /-- Abs 3: Der ganze Schaden wurde im Zug einer Selbstanzeige, die der Behörde das Verschulden offenbart, durch Erlag bei dieser
      Behörde gutgemacht. „Im Zug“ ist ein unbestimmter Rechtsbegriff, daher eine Wertung (`offen` möglich). -/
  selbstanzeigeMitErlag : Wertung

/-- Vor der Kenntnis der Behörde (§ 151 Abs 3). -/
def vorKenntnis (k : Option Stelle) : Bool :=
  match k with
  | none => true
  | some s => !s.istBehoerde

/-- Wirkt die Gutmachung (Abs 2 Z 1 und 2, Abs 4)? Die vertragliche Verpflichtung wirkt nur, solange sie eingehalten wird.
    Gutmachung durch einen Dritten wirkt nur, wenn der Täter sich ernstlich bemüht hat.
    @key p167/abs2/z1 p167/abs2/z2/satz1 p167/abs2/z2/satz2 p167/abs4 -/
def gutmachungWirkt (r : Reue) : Wertung :=
  Wertung.und
    (match r.gutmachung with
     | .keine => .nein
     | .ganz => .ja
     | .verpflichtet frist e => Wertung.und frist (Wertung.ofBool e))
    (match r.gutmacher with
     | .taeter => .ja
     | .dritter => Wertung.ofBool r.ernstlichBemueht)

/-- § 167: Wirkt die tätige Reue? Abs 2: vor der Kenntnis der Behörde, ohne gezwungen zu sein, mit wirksamer Gutmachung; Abs 3:
    Selbstanzeige mit Erlag. Nur für Tatbestände des Kataloges.
    @key p167/abs2/satz1 p167/abs3 -/
def reueWirkt (r : Reue) : Wertung :=
  if !r.delikt.imKatalog then .nein
  else
    Wertung.oder r.selbstanzeigeMitErlag
      (Wertung.und (Wertung.ofBool (vorKenntnis r.kenntnisVon)) (Wertung.und (gutmachungWirkt r) (Wertung.nicht r.gezwungen)))

/-- Die tätige Reue wird auf das Ergebnis eines Tatbestands angewendet: Aus „strafbar“ wird bei wirksamer Reue „strafaufgehoben“, bei
    offener Reue „offen“; alle anderen Ausgänge bleiben. -/
def mitTaetigerReue (e : Ergebnis) (r : Reue) : Ergebnis :=
  match e with
  | .strafbar rahmen =>
    match reueWirkt r with
    | .ja => .strafaufgehoben rahmen
    | .nein => .strafbar rahmen
    | .offen => .offen
  | andere => andere

/-- Beispiel: Ein Täter macht den ganzen Schaden gut, bevor eine Behörde davon erfahren hat. -/
def beispielReue : Reue :=
  { delikt := .betrug, kenntnisVon := none, gezwungen := .nein, gutmachung := .ganz, gutmacher := .taeter,
    ernstlichBemueht := false, selbstanzeigeMitErlag := .nein }

/-- **Satz:** Die tätige Reue wirkt vor der Kenntnis der Behörde, nicht danach; das Konkursgericht ist keine Behörde (OGH RS0119506);
    ein gezwungener Täter hat keine tätige Reue; ist das Gezwungensein offen, ist der Ausgang offen. -/
theorem reue_pruefung :
    reueWirkt beispielReue = .ja ∧
    reueWirkt { beispielReue with kenntnisVon := some .strafverfolgungsbehoerde } = .nein ∧
    reueWirkt { beispielReue with kenntnisVon := some .sicherheitsorgan } = .nein ∧
    reueWirkt { beispielReue with kenntnisVon := some .konkursOderAusgleichsgericht } = .ja ∧
    reueWirkt { beispielReue with gezwungen := .ja } = .nein ∧
    reueWirkt { beispielReue with gezwungen := .offen } = .offen ∧
    reueWirkt { beispielReue with gutmachung := .keine } = .nein := by decide

/-- **Satz (Selbstanzeige mit Erlag, Abs 3):** Auch nach der Kenntnis der Behörde, wenn der Schaden im Zug der Selbstanzeige durch
    Erlag gutgemacht wird. -/
theorem selbstanzeige_erlag :
    reueWirkt { beispielReue with kenntnisVon := some .strafverfolgungsbehoerde, gutmachung := .keine, selbstanzeigeMitErlag := .ja } =
      .ja ∧
    reueWirkt { beispielReue with delikt := .anderes, selbstanzeigeMitErlag := .ja } = .nein ∧
    reueWirkt { beispielReue with kenntnisVon := some .strafverfolgungsbehoerde, selbstanzeigeMitErlag := .offen } = .offen ∧
    reueWirkt { beispielReue with kenntnisVon := some .strafverfolgungsbehoerde, selbstanzeigeMitErlag := .nein } = .nein := by decide

/-- **Satz (Verpflichtung, Abs 2 Z 2):** Die vertragliche Verpflichtung wirkt, solange sie eingehalten wird; ein Bruch lässt die
    Strafbarkeit wieder aufleben. -/
theorem reue_verpflichtung :
    reueWirkt { beispielReue with gutmachung := .verpflichtet .ja true } = .ja ∧
    reueWirkt { beispielReue with gutmachung := .verpflichtet .ja false } = .nein ∧
    reueWirkt { beispielReue with gutmachung := .verpflichtet .nein true } = .nein ∧
    reueWirkt { beispielReue with gutmachung := .verpflichtet .offen true } = .offen := by decide

/-- **Satz (Dritte, Abs 4):** Gutmachung durch einen Dritten wirkt nur bei ernstlichem Bemühen des Täters. -/
theorem reue_dritter :
    reueWirkt { beispielReue with gutmacher := .dritter, ernstlichBemueht := true } = .ja ∧
    reueWirkt { beispielReue with gutmacher := .dritter, ernstlichBemueht := false } = .nein := by decide

/-- **Satz (Der Tatbestand bleibt):** Wo der Tatbestand nicht erfüllt oder offen ist, ändert die tätige Reue nichts. -/
theorem mitTaetigerReue_nichtErfuellt (r : Reue) :
    mitTaetigerReue .nichtErfuellt r = .nichtErfuellt ∧ mitTaetigerReue .offen r = .offen := by
  constructor <;> rfl

/-- **Satz:** Aus „strafbar“ wird mit wirksamer Reue „strafaufgehoben“, ohne Reue bleibt es „strafbar“; ist die Reue offen, bleibt
    der Ausgang offen. -/
theorem mitTaetigerReue_strafbar (rahmen : Vermoegensrahmen.Rahmen) :
    mitTaetigerReue (.strafbar rahmen) beispielReue = .strafaufgehoben rahmen ∧
    mitTaetigerReue (.strafbar rahmen) { beispielReue with gutmachung := .keine } = .strafbar rahmen ∧
    mitTaetigerReue (.strafbar rahmen) { beispielReue with gezwungen := .offen } = .offen :=
  ⟨rfl, rfl, rfl⟩

/-- **Satz (ernstliches Bemühen betrifft nur Dritte):** Hat der Täter selbst gutgemacht, ist das Bemühen ohne Bedeutung. -/
theorem bemuehen_nur_dritte :
    reueWirkt { beispielReue with ernstlichBemueht := true } = .ja ∧
    gutmachungWirkt { beispielReue with gutmacher := .dritter } = .nein ∧
    gutmachungWirkt { beispielReue with gutmacher := .dritter, ernstlichBemueht := true } = .ja := by decide

end AustrianLawLean.StGB.TaetigeReue
