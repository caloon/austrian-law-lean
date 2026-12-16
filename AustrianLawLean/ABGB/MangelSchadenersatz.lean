import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Schadenersatz wegen eines Mangels (§ 933a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 933a (`NOR40018132`, Überschrift „Schadenersatz“). Zu den Gewährleistungsbehelfen (§ 932) und zu den Verjährungsfristen siehe `ABGB.Verjaehrung`, `ABGB.VerjaehrungHemmung` und `ABGB.Kauf`.

Zitate:
* **§ 933a Abs 1 ABGB:** „Hat der Übergeber den Mangel verschuldet, so kann der Übernehmer auch Schadenersatz fordern.“
* **§ 933a Abs 2 ABGB:** „Wegen des Mangels selbst kann der Übernehmer auch als Schadenersatz zunächst nur die Verbesserung oder den Austausch verlangen. Er kann jedoch Geldersatz verlangen, wenn sowohl die Verbesserung als auch der Austausch unmöglich ist oder für den Übergeber mit einem unverhältnismäßig hohen Aufwand verbunden wäre. Dasselbe gilt, wenn der Übergeber die Verbesserung oder den Austausch verweigert oder nicht in angemessener Frist vornimmt, wenn diese Abhilfen für den Übernehmer mit erheblichen Unannehmlichkeiten verbunden wären oder wenn sie ihm aus triftigen, in der Person des Übergebers liegenden Gründen unzumutbar sind.“
* **§ 933a Abs 3 ABGB:** „Nach Ablauf von zehn Jahren ab der Übergabe der Sache obliegt für einen Ersatzanspruch wegen der Mangelhaftigkeit selbst und wegen eines durch diese verursachten weiteren Schadens dem Übernehmer der Beweis des Verschuldens des Übergebers.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026, Justiz: `ris.py judikatur "ABGB §933a"` (19 Treffer, die ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen neun Treffer, VwGH und VfGH.
* **Abs 1, OGH RS0122651** (`ECLI:AT:OGH0002:2007:RS0122651`, 16 Entscheidungen, zuletzt 2025): Abs 1 schreibe als lex specialis, die den §§ 1295 ff vorgeht, den Grundsatz der vollen Konkurrenz zwischen Gewährleistung und Schadenersatz im Gesetz fest; der Übernehmer habe wegen der vom Übergeber verschuldeten (schuldhaft nicht vor Übergabe beseitigten) Mängel auch Anspruch auf Schadenersatz, Geldersatzansprüche seien auch neben dem Recht auf Wandlung nicht ausgeschlossen. Das Modell führt das als Anspruch bei Verschulden (`schadenersatz933a1`).
* **Abs 2, OGH RS0126731** (`ECLI:AT:OGH0002:2011:RS0126731`, 11 Entscheidungen, zuletzt 2025): »Die Voraussetzungen für den Geldersatz entsprechen jenen, unter denen der Übernehmer gemäß § 932 Abs 4 ABGB Preisminderung und Wandlung verlangen kann.« Das Modell rechnet die Voraussetzungen aus dem Wortlaut des Abs 2 (`behelf933a2`); die Voraussetzungen des § 932 Abs 4 sind nicht Teil dieses Moduls.
* **Abs 2, OGH RS0126732** (`ECLI:AT:OGH0002:2011:RS0126732`, 10 Entscheidungen, zuletzt 2025): »Ist der Mangel behebbar, steht dem Übernehmer der Anspruch auf das Erfüllungsinteresse zu; dasselbe gilt, wenn nach Vertragsabschluss ein vom Schuldner zu vertretender unbehebbarer Mangel entsteht.« **RS0086353** (`ECLI:AT:OGH0002:1995:RS0086353`, 28 Entscheidungen, zuletzt 2026): Unterlässt der Werkunternehmer die Verbesserung, müsse er den Gläubiger so stellen, wie er bei ordnungsgemäßer Erfüllung stünde; der Ersatzanspruch sei primär auf Naturalersatz gerichtet, als Schaden kämen die Kosten der Ersatzvornahme in Betracht, wenn die Naturalrestitution untunlich ist (insbesondere nach Verzug mit der Verbesserung). Beide Sätze betreffen die Höhe des Ersatzes (zum Erfüllungsinteresse siehe `ABGB.RuecktrittVereitelung`) und sind nicht modelliert.
* **Abs 3, OGH RS0122652** (`ECLI:AT:OGH0002:2007:RS0122652`, 5 Entscheidungen, zuletzt 2025): »Die Beweislast für mangelndes Verschulden an einer (positiven) Vertragsverletzung obliegt dem Übergeber.« Es genüge, dass die mangelhafte Erfüllung feststeht, wobei § 924 zur Anwendung komme. Das Modell nimmt das für die Zeit vor Ablauf der zehn Jahre (`vorAblauf`); der Rechtssatz selbst nennt die zehn Jahre nicht. **RS0028091** (`ECLI:AT:OGH0002:1972:RS0028091`, 9 Entscheidungen, zuletzt 2024): Die Beweislastumkehrung des § 1298 gelte nur für die Frage des Vorliegens eines Verschuldens überhaupt, nicht für die Art des Verschuldens. Nicht modelliert.
* **Gelesen, nicht modelliert:** **RS0022885** (`ECLI:AT:OGH0002:1968:RS0022885`, 30 Entscheidungen, zuletzt 2026): »Ein Schadenersatzanspruch nach § 932 ABGB ist nur dann gegeben, wenn durch den Mangel ein weiterer Schaden verursacht wurde, der Schaden also nicht nur im Vorhandensein des Mangels besteht.« **RS0117792** (Sowieso-Kosten) und **RS0014811** (Aufklärungspflicht).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung, die sich aus den gelesenen Rechtssätzen belegen ließe. Wortlautfragen, nicht als Spannung geführt:
* RS0022885 verneint nach seinem Wortlaut einen Schadenersatzanspruch nach § 932, wenn der Schaden nur im Vorhandensein des Mangels besteht. Abs 2 Satz 1 nennt dagegen Schadenersatz „wegen des Mangels selbst“. Ob der Rechtssatz auf die geltende Fassung des § 932 und des § 933a noch zutrifft, ist aus dem Rechtssatz allein nicht erkennbar und wurde nicht geprüft. Das Modell folgt dem Wortlaut des § 933a.
* Abs 2 Satz 2 sagt ‚sowohl die Verbesserung als auch der Austausch unmöglich ist oder für den Übergeber mit einem unverhältnismäßig hohen Aufwand verbunden wäre‘. Das Modell führt zwei Lesarten (`LesartAufwand`): Jede der beiden Abhilfen für sich unmöglich oder unverhältnismäßig aufwendig (`jeweils`), oder beide aus demselben Grund (`gleichartig`). Die zweite folgt aus der ersten (`gleichartig_impliziert_jeweils`); sie weichen nur ab, wenn beide aus verschiedenen Gründen ausfallen (`lesarten_aufwand_weichen_nur_ab`, `aufwand_beispiele`). Die gelesenen Rechtssätze entscheiden das nicht.
* Abs 3 „Nach Ablauf von zehn Jahren ab der Übergabe“: Das Modell lässt die Frist am gleichnamigen Tag des zehnten Jahres enden (`plusJahre`, Annahme 4) und rechnet die Beweislast des Übernehmers vom Tag danach.

## Befunde

* **§ 933a Abs 1: Hat der Übergeber den Mangel verschuldet, kann der Übernehmer auch Schadenersatz fordern; fehlt das Verschulden, folgt der Anspruch nicht aus Abs 1 (`schadenersatz_bei_verschulden`, `ohne_verschulden_nicht_erfasst`).**
* **§ 933a Abs 2: Wegen des Mangels selbst kann der Übernehmer als Schadenersatz zunächst nur Verbesserung oder Austausch verlangen, Geldersatz erst bei Unmöglichkeit oder unverhältnismäßigem Aufwand beider Abhilfen oder bei Verweigerung, verspäteter Vornahme, erheblichen Unannehmlichkeiten oder unzumutbaren Gründen (`zunaechst_nur_verbesserung`, `geldersatz_unmoeglich`, `geldersatz_verweigert`, `folgeschaden_nicht_beschraenkt`, `gleichartig_impliziert_jeweils`, `lesarten_aufwand_weichen_nur_ab`).**
* **§ 933a Abs 3: Nach Ablauf von zehn Jahren ab der Übergabe trägt der Übernehmer die Beweislast für das Verschulden; davor liegt sie beim Übergeber (RS0122652) (`beweislast_nach_zehn_jahren`, `beweislast_am_letzten_tag`, `beweislast_beispiele`).**

**Annahmen:** (1) Ob der Mangel vom Übergeber verschuldet ist, ob Verbesserung und Austausch unmöglich oder unverhältnismäßig aufwendig sind, ob der Übergeber sie verweigert oder nicht in angemessener Frist vornimmt, ob sie erhebliche Unannehmlichkeiten bringen oder aus triftigen Gründen unzumutbar sind, sind Wertungen (`ja`, `nein`, `offen`). (2) Ob es um den Mangel selbst oder um einen weiteren Schaden geht, ist eine Eingabe; für den weiteren Schaden beschränkt Abs 2 Satz 1 nicht. (3) Die Beweislast vor Ablauf der zehn Jahre folgt RS0122652, nicht dem Wortlaut. (4) Die Frist von zehn Jahren ab der Übergabe endet am gleichnamigen Tag des zehnten Jahres (bei fehlendem Tag am Monatsletzten); der Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert (siehe `Grundlagen.Fristende`). (5) `nichtErfasst` heißt nur: Die Vorschrift trifft dazu keine Aussage.

## Nicht modelliert

* Abs 1: Der Beweis des Verschuldens im Einzelfall, das Verhältnis zu den §§ 1295 ff (RS0122651), die Art des Verschuldens (RS0028091).
* Abs 2: Die Höhe des Geldersatzes, Erfüllungsinteresse und Ersatzvornahme (RS0086353, RS0126732), Sowieso-Kosten (RS0117792), die Voraussetzungen des § 932 Abs 4 (RS0126731), Aufklärungspflichten (RS0014811).
* Abs 3: Die Beweislast im Einzelfall, § 924 und § 1298, Fristablauf an freien Tagen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 933a ABGB, OGH RS0122651, RS0126731, RS0122652 | `schadenersatz_bei_verschulden`, `lesarten_aufwand_weichen_nur_ab`, `geldersatz_unmoeglich`, `beweislast_nach_zehn_jahren`

namespace AustrianLawLean.ABGB.MangelSchadenersatz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Schadenersatz bei Verschulden (Abs 1) -/

/-- § 933a Abs 1: Hat der Übergeber den Mangel verschuldet (`verschuldet`), kann der Übernehmer auch Schadenersatz fordern. -/
def schadenersatz933a1 (verschuldet : Wertung) : Wertung := verschuldet

/-- **Befund (§ 933a Abs 1):** Bei Verschulden kann der Übernehmer auch Schadenersatz fordern. -/
theorem schadenersatz_bei_verschulden : schadenersatz933a1 .ja = .ja := by decide

/-- **Befund (§ 933a Abs 1):** Ohne Verschulden folgt der Anspruch nicht aus Abs 1 (die Vorschrift trifft keine Aussage; Gewährleistung bleibt). -/
theorem ohne_verschulden_nicht_erfasst : schadenersatz933a1 .nein = .nein ∧ schadenersatz933a1 .offen = .offen := by decide

/-! ## Verbesserung, Austausch und Geldersatz (Abs 2) -/

/-- Lesart zu Abs 2 Satz 2 (‚sowohl die Verbesserung als auch der Austausch‘, ‚unmöglich‘ oder ‚unverhältnismäßig hoher Aufwand‘). -/
inductive LesartAufwand where
  /-- Jede der beiden Abhilfen für sich unmöglich oder unverhältnismäßig aufwendig. -/
  | jeweils
  /-- Beide aus demselben Grund (beide unmöglich oder beide unverhältnismäßig aufwendig). -/
  | gleichartig
  deriving DecidableEq, Repr

/-- Die Umstände zu Abs 2. -/
structure Lage where
  /-- Die Verbesserung ist unmöglich. -/
  verbesserungUnmoeglich : Wertung
  /-- Der Austausch ist unmöglich. -/
  austauschUnmoeglich : Wertung
  /-- Die Verbesserung wäre für den Übergeber mit unverhältnismäßig hohem Aufwand verbunden. -/
  verbesserungUnverhaeltnismaessig : Wertung
  /-- Der Austausch wäre mit unverhältnismäßig hohem Aufwand verbunden. -/
  austauschUnverhaeltnismaessig : Wertung
  /-- Der Übergeber verweigert die Verbesserung oder den Austausch. -/
  verweigert : Wertung
  /-- Der Übergeber nimmt sie nicht in angemessener Frist vor. -/
  nichtInFrist : Wertung
  /-- Die Abhilfen wären für den Übernehmer mit erheblichen Unannehmlichkeiten verbunden. -/
  erheblicheUnannehmlichkeiten : Wertung
  /-- Die Abhilfen sind aus triftigen, in der Person des Übergebers liegenden Gründen unzumutbar. -/
  unzumutbar : Wertung
  deriving DecidableEq, Repr

/-- Satz 2: beide Abhilfen fallen aus. -/
def satz2 (l : LesartAufwand) (x : Lage) : Wertung :=
  match l with
  | .jeweils =>
    (x.verbesserungUnmoeglich.oder x.verbesserungUnverhaeltnismaessig).und (x.austauschUnmoeglich.oder x.austauschUnverhaeltnismaessig)
  | .gleichartig =>
    (x.verbesserungUnmoeglich.und x.austauschUnmoeglich).oder (x.verbesserungUnverhaeltnismaessig.und x.austauschUnverhaeltnismaessig)

/-- Satz 3 („Dasselbe gilt“): Verweigerung, keine Vornahme in angemessener Frist, erhebliche Unannehmlichkeiten oder Unzumutbarkeit. -/
def satz3 (x : Lage) : Wertung :=
  x.verweigert.oder (x.nichtInFrist.oder (x.erheblicheUnannehmlichkeiten.oder x.unzumutbar))

/-- Ergebnis zu Abs 2. -/
inductive Behelf where
  /-- Zunächst nur Verbesserung oder Austausch. -/
  | verbesserungOderAustausch
  /-- Auch Geldersatz. -/
  | geldersatz
  /-- Abs 2 beschränkt nicht (kein Mangel selbst, sondern ein weiterer Schaden). -/
  | nichtBeschraenkt
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 933a Abs 2: Wegen des Mangels selbst (`mangelSelbst`) kann der Übernehmer als Schadenersatz zunächst nur Verbesserung oder Austausch verlangen, Geldersatz aber, wenn Satz 2 oder Satz 3 erfüllt ist. -/
def behelf933a2 (l : LesartAufwand) (mangelSelbst : Bool) (x : Lage) : Behelf :=
  if !mangelSelbst then .nichtBeschraenkt
  else
    match (satz2 l x).oder (satz3 x) with
    | .ja => .geldersatz
    | .nein => .verbesserungOderAustausch
    | .offen => .offen

/-- Eine Lage, in der nichts vorliegt. -/
def keinGrund : Lage := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- **Befund (§ 933a Abs 2 Satz 1):** Ist weder Satz 2 noch Satz 3 erfüllt, kann der Übernehmer wegen des Mangels selbst zunächst nur Verbesserung oder Austausch verlangen. -/
theorem zunaechst_nur_verbesserung (l : LesartAufwand) : behelf933a2 l true keinGrund = .verbesserungOderAustausch := by
  cases l <;> decide

/-- **Befund (§ 933a Abs 2 Satz 2):** Sind Verbesserung und Austausch beide unmöglich, kann er Geldersatz verlangen (beide Lesarten). -/
theorem geldersatz_unmoeglich (l : LesartAufwand) :
    behelf933a2 l true { keinGrund with verbesserungUnmoeglich := .ja, austauschUnmoeglich := .ja } = .geldersatz := by
  cases l <;> decide

/-- **Befund (§ 933a Abs 2 Satz 3):** Verweigert der Übergeber die Abhilfe, kann er Geldersatz verlangen (beide Lesarten). -/
theorem geldersatz_verweigert (l : LesartAufwand) :
    behelf933a2 l true { keinGrund with verweigert := .ja } = .geldersatz := by
  cases l <;> decide

/-- **Befund (§ 933a Abs 2 Satz 1):** Geht es nicht um den Mangel selbst, sondern um einen weiteren Schaden, beschränkt Abs 2 nicht. -/
theorem folgeschaden_nicht_beschraenkt (l : LesartAufwand) (x : Lage) : behelf933a2 l false x = .nichtBeschraenkt := by
  simp [behelf933a2]

/-- **Befund (Lesarten zu Abs 2 Satz 2):** Fallen beide aus demselben Grund aus, folgt es auch aus der Lesart `jeweils`. -/
theorem gleichartig_impliziert_jeweils (x : Lage) (h : satz2 .gleichartig x = .ja) : satz2 .jeweils x = .ja := by
  obtain ⟨a, b, c, d, e, f, g, i⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [satz2, Wertung.oder, Wertung.und]

/-- **Befund (Lesarten zu Abs 2 Satz 2):** Die Lesarten weichen nur ab, wenn Verbesserung und Austausch aus verschiedenen Gründen ausfallen: Es steht dann weder beides Unmöglichkeit noch beides Unverhältnismäßigkeit fest. -/
theorem lesarten_aufwand_weichen_nur_ab (x : Lage) (h : satz2 .jeweils x ≠ satz2 .gleichartig x) :
    (x.verbesserungUnmoeglich ≠ .nein ∨ x.verbesserungUnverhaeltnismaessig ≠ .nein) ∧
    (x.austauschUnmoeglich ≠ .nein ∨ x.austauschUnverhaeltnismaessig ≠ .nein) := by
  obtain ⟨a, b, c, d, e, f, g, i⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [satz2, Wertung.oder, Wertung.und]

/-- Beispiele: Verbesserung unmöglich, Austausch unverhältnismäßig aufwendig: nur in der Lesart `jeweils` Geldersatz; beide unmöglich: beide. -/
theorem aufwand_beispiele :
    behelf933a2 .jeweils true { keinGrund with verbesserungUnmoeglich := .ja, austauschUnverhaeltnismaessig := .ja } = .geldersatz ∧
    behelf933a2 .gleichartig true { keinGrund with verbesserungUnmoeglich := .ja, austauschUnverhaeltnismaessig := .ja } = .verbesserungOderAustausch ∧
    behelf933a2 .gleichartig true { keinGrund with verbesserungUnmoeglich := .ja, austauschUnmoeglich := .ja } = .geldersatz := by
  decide

/-! ## Beweislast nach zehn Jahren (Abs 3) -/

/-- Wer trägt die Beweislast für das Verschulden des Übergebers? -/
inductive Beweislast where
  /-- Nach Ablauf von zehn Jahren ab der Übergabe: der Übernehmer (Abs 3). -/
  | uebernehmer
  /-- Davor: Der Übergeber trägt die Beweislast für mangelndes Verschulden (RS0122652). -/
  | uebergeber
  deriving DecidableEq, Repr

/-- § 933a Abs 3: Nach Ablauf von zehn Jahren ab der Übergabe trägt der Übernehmer die Beweislast (`stichtag` nach `plusJahre uebergabe 10`); davor der Übergeber (RS0122652). -/
def beweislast933a3 (uebergabe stichtag : Datum) : Beweislast :=
  if Datum.lt (Datum.plusJahre uebergabe 10) stichtag then .uebernehmer else .uebergeber

/-- **Befund (§ 933a Abs 3):** Nach Ablauf von zehn Jahren trägt der Übernehmer die Beweislast, genau dann, wenn der Stichtag nach dem Ablauftag liegt. -/
theorem beweislast_nach_zehn_jahren (u s : Datum) :
    beweislast933a3 u s = .uebernehmer ↔ Datum.lt (Datum.plusJahre u 10) s = true := by
  simp [beweislast933a3]

/-- **Befund (§ 933a Abs 3):** Am letzten Tag der Frist liegt die Beweislast noch beim Übergeber. -/
theorem beweislast_am_letzten_tag (u : Datum) : beweislast933a3 u (Datum.plusJahre u 10) = .uebergeber := by
  have h : Datum.lt (Datum.plusJahre u 10) (Datum.plusJahre u 10) = false := by
    simp [Datum.lt]
  simp [beweislast933a3, h]

/-- Beispiele (Grenzen): Übergabe am 15. 3. 2020: am 15. 3. 2030 noch der Übergeber, am 16. 3. 2030 der Übernehmer; Übergabe am 29. 2. 2020: der Ablauftag ist der 28. 2. 2030 (Annahme 4). -/
theorem beweislast_beispiele :
    beweislast933a3 ⟨2020, 3, 15⟩ ⟨2030, 3, 15⟩ = .uebergeber ∧ beweislast933a3 ⟨2020, 3, 15⟩ ⟨2030, 3, 16⟩ = .uebernehmer ∧
    beweislast933a3 ⟨2020, 3, 15⟩ ⟨2029, 12, 31⟩ = .uebergeber ∧
    beweislast933a3 ⟨2020, 2, 29⟩ ⟨2030, 2, 28⟩ = .uebergeber ∧ beweislast933a3 ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ = .uebernehmer := by
  decide +kernel

/-- **Befund (§ 933a Abs 2 Satz 3):** Jeder der vier Gründe des Satzes 3 (Verweigerung, keine Vornahme in angemessener Frist, erhebliche Unannehmlichkeiten, Unzumutbarkeit
    aus der Person des Übergebers) eröffnet für sich den Geldersatz (beide Lesarten). -/
theorem geldersatz_satz3_jeder_grund (l : LesartAufwand) :
    behelf933a2 l true { keinGrund with nichtInFrist := .ja } = .geldersatz ∧
    behelf933a2 l true { keinGrund with erheblicheUnannehmlichkeiten := .ja } = .geldersatz ∧
    behelf933a2 l true { keinGrund with unzumutbar := .ja } = .geldersatz := by
  cases l <;> decide

/-- **Befund (§ 933a Abs 2 Satz 2):** Sind Verbesserung und Austausch beide unverhältnismäßig aufwendig, ist Geldersatz möglich (beide Lesarten). -/
theorem geldersatz_unverhaeltnismaessig (l : LesartAufwand) :
    behelf933a2 l true { keinGrund with verbesserungUnverhaeltnismaessig := .ja, austauschUnverhaeltnismaessig := .ja } = .geldersatz := by
  cases l <;> decide

/-- **Befund (§ 933a Abs 2):** Steht nicht fest, ob ein Grund für Geldersatz vorliegt, ist auch der Behelf offen. -/
theorem geldersatz_offen_bleibt_offen (l : LesartAufwand) :
    behelf933a2 l true { keinGrund with verweigert := .offen } = .offen := by
  cases l <;> decide

/-- **Befund (§ 933a Abs 2 Satz 2):** Ist nur eine der beiden Abhilfen unmöglich oder unverhältnismäßig aufwendig, die andere aber möglich, bleibt es bei Verbesserung oder Austausch
    (beide Lesarten). -/
theorem einzelne_abhilfe_genuegt_nicht (l : LesartAufwand) :
    behelf933a2 l true { keinGrund with verbesserungUnmoeglich := .ja } = .verbesserungOderAustausch ∧
    behelf933a2 l true { keinGrund with austauschUnverhaeltnismaessig := .ja } = .verbesserungOderAustausch := by
  cases l <;> decide

end AustrianLawLean.ABGB.MangelSchadenersatz
