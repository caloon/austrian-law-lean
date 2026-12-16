import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung der mit der Obsorge betrauten Person: Verschulden, Gehilfen, Mäßigung (§§ 227, 228 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 227 (`NOR40146841`, Überschrift „Haftung“), § 228 (`NOR40193020`). Die Haftung des Erwachsenenvertreters (§ 249) steht in `ABGB.ErwachsenenvertreterPflichten`; die allgemeine Schadenersatzhaftung (§§ 1295 ff) in den Schadenersatzmodulen. Die Entschädigung und der Aufwandsersatz (§§ 229, 230) stehen in `ABGB.ObsorgeEntschaedigung`.

Zitate:
* **§ 227 Abs 1 ABGB:** „Die nach § 204 mit der Obsorge betrauten Personen haften dem Kind gegenüber für jeden durch ihr Verschulden verursachten Schaden.“
* **§ 227 Abs 2 ABGB:** „Soweit sich die mit der Obsorge betraute Person zu ihrer Ausübung rechtmäßig anderer Personen bedient, haftet sie nur insoweit, als sie schuldhaft eine untüchtige oder gefährliche Person ausgewählt, deren Tätigkeit nur unzureichend überwacht oder die Geltendmachung von Ersatzansprüchen des minderjährigen Kindes gegen diese Personen schuldhaft unterlassen hat.“
* **§ 228 ABGB:** „Der Richter kann die Ersatzpflicht nach § 227 insoweit mäßigen oder ganz erlassen, als sie die mit der Obsorge betraute Person unter Berücksichtigung aller Umstände, insbesondere des Grades des Verschuldens oder eines besonderen Naheverhältnisses zwischen dem Kind und der mit der Obsorge betrauten Person, unbillig hart träfe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 227 (kein Treffer), § 228 (6 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **Zu § 227 fand sich keine Entscheidung.** Zu § 228 betreffen die Treffer die Fassung vor 2013 (in der die Vorschrift den Sachwalter und den Vormund betraf). Der einzige Treffer mit Bezug zur Mäßigung ist **RS0048207** (`ECLI:AT:OGH0002:1989:RS0048207`): »Aus § 154 Abs 3 ABGB, der auch für die Rechte und Pflichten des (einstweiligen) Sachwalters gilt (§§ 228, 282 ABGB), ergibt sich nur, dass Vertretungshandlungen und Einwilligungen eines gesetzlichen Vertreters in Vermögensangelegenheiten zu ihrer Rechtswirksamkeit dann der Genehmigung des Gerichtes bedürfen, wenn die Vermögensangelegenheit nicht zum ordentlichen Wirtschaftsbetrieb gehört«; er betrifft die Genehmigung, nicht die Mäßigung, und ist nicht verwertet. **RS0049179**, **RS0107128**, **RS0107129**, **RS0049185**, **RS0048028** sind Entscheidungen zur früheren Fassung; nicht verwertet.

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): Es fand sich keine Entscheidung zum geltenden Text.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 227 Abs 2 gilt nur, „soweit sich die mit der Obsorge betraute Person … rechtmäßig anderer Personen bedient“; wie sie haftet, wenn sie sich nicht rechtmäßig anderer Personen bedient, sagt Abs 2 nicht. Das Modell gibt dafür keine Antwort (`none`) und verweist auf Abs 1.
* § 228 sagt „kann … mäßigen“: Ermessen des Gerichts (der Wortlaut sagt „Der Richter“), kein Anspruch auf Mäßigung. Das Modell setzt nur die Obergrenze des möglichen Erlasses und lässt die Höhe offen.

## Befunde

* **§ 227 Abs 1: Haftung nur bei Verschulden und Verursachung (`haftung_gdw`).**
* **§ 227 Abs 2: Wer sich rechtmäßig anderer Personen bedient, haftet nur bei Auswahl-, Überwachungs- oder Geltendmachungsverschulden (`gehilfenhaftung_gdw`, `ohne_eigenes_verschulden_keine_haftung`); der Gehilfe selbst ist nicht Gegenstand der Regel.** Bedient sich die Person nicht rechtmäßig anderer Personen, regelt Abs 2 nichts (`unrechtmaessig_nicht_geregelt`).
* **§ 228: Die Mäßigung geht höchstens so weit, wie die Ersatzpflicht unbillig hart träfe (`ersatz_nach_maessigung`, `erlass_hoechstens_haerte`, `ganz_erlassen_nur_bei_voller_haerte`, `ohne_haerte_voller_ersatz`).**

**Annahmen:** (1) „Verschulden“, „Verursachung“ und die Tatsachen der Gehilfenwahl sind Tatsachen der Eingabe ohne Voreinstellung. (2) Beträge sind ganze Cent; „insoweit unbillig hart“ wird als Betrag `haerte` (der Teil der Ersatzpflicht, der unbillig hart träfe) eingegeben, den das Gericht wertet; das Gericht erlässt `erlass` Cent.

## Nicht modelliert

* Die Bemessung des Schadens, das Mitverschulden des Kindes, die Verjährung und die Haftung mehrerer Obsorgeberechtigter.
* Wann ein Gehilfe „untüchtig oder gefährlich“ ist und wann eine Überwachung „unzureichend“ ist (Tatsachen und Wertungen der Eingabe).
* Wer „Richter“ im Sinn des § 228 ist (das Pflegschaftsgericht); das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 227, 228 ABGB | `haftung_gdw`, `gehilfenhaftung_gdw`, `erlass_hoechstens_haerte`, `ganz_erlassen_nur_bei_voller_haerte`, `mehr_erlass_weniger_ersatz`

namespace AustrianLawLean.ABGB.ObsorgeHaftung

/-! ## § 227: Haftung für Verschulden -/

/-- § 227 Abs 1: Haftung dem Kind gegenüber für jeden durch Verschulden verursachten Schaden. -/
def haftung (verschuldet verursacht : Bool) : Bool := verschuldet && verursacht

/-- **Befund (§ 227 Abs 1):** Die Person haftet genau dann, wenn sie schuldhaft den Schaden verursacht hat. -/
theorem haftung_gdw (v u : Bool) : haftung v u = true ↔ (v = true ∧ u = true) := by
  simp [haftung]

/-- Die Tatsachen des § 227 Abs 2. Keine Voreinstellungen. -/
structure Gehilfe where
  /-- Die Person bedient sich zur Ausübung der Obsorge rechtmäßig anderer Personen. -/
  rechtmaessigBedient : Bool
  /-- Sie hat schuldhaft eine untüchtige oder gefährliche Person ausgewählt. -/
  auswahlSchuldhaft : Bool
  /-- Sie hat die Tätigkeit der anderen Person nur unzureichend überwacht (schuldhaft). -/
  ueberwachungMangelhaft : Bool
  /-- Sie hat die Geltendmachung von Ersatzansprüchen gegen die andere Person schuldhaft unterlassen. -/
  geltendmachungUnterlassen : Bool
  deriving DecidableEq, Repr

/-- § 227 Abs 2: Wer sich rechtmäßig anderer Personen bedient, haftet nur bei Auswahl-, Überwachungs- oder Geltendmachungsverschulden. `none`: Abs 2 regelt
    den Fall nicht (die Person bedient sich nicht rechtmäßig anderer Personen). -/
def Gehilfe.haftet (g : Gehilfe) : Option Bool :=
  if g.rechtmaessigBedient then some (g.auswahlSchuldhaft || g.ueberwachungMangelhaft || g.geltendmachungUnterlassen) else none

/-- **Befund (§ 227 Abs 2):** Bei rechtmäßigem Gebrauch anderer Personen haftet die Person genau dann, wenn einer der drei Fälle vorliegt. -/
theorem gehilfenhaftung_gdw (g : Gehilfe) (h : g.rechtmaessigBedient = true) :
    g.haftet = some true ↔ (g.auswahlSchuldhaft = true ∨ g.ueberwachungMangelhaft = true ∨ g.geltendmachungUnterlassen = true) := by
  obtain ⟨r, a, u, e⟩ := g
  simp_all [Gehilfe.haftet, or_assoc]

/-- **Befund (§ 227 Abs 2):** Ohne eines der drei Verschulden haftet sie für das Handeln der anderen Person nicht. -/
theorem ohne_eigenes_verschulden_keine_haftung (g : Gehilfe) (h : g.rechtmaessigBedient = true) (ha : g.auswahlSchuldhaft = false)
    (hu : g.ueberwachungMangelhaft = false) (he : g.geltendmachungUnterlassen = false) : g.haftet = some false := by
  obtain ⟨r, a, u, e⟩ := g
  simp_all [Gehilfe.haftet]

/-- **Befund (§ 227 Abs 2):** Bedient sich die Person nicht rechtmäßig anderer Personen, trifft Abs 2 keine Aussage. -/
theorem unrechtmaessig_nicht_geregelt (g : Gehilfe) (h : g.rechtmaessigBedient = false) : g.haftet = none := by
  obtain ⟨r, a, u, e⟩ := g
  simp_all [Gehilfe.haftet]

/-- Beispiele (alle Ausgänge): Auswahlverschulden, kein Verschulden, nicht rechtmäßig bedient; `haftung` mit und ohne Verschulden. -/
theorem gehilfe_beispiele :
    (Gehilfe.mk true true false false).haftet = some true ∧ (Gehilfe.mk true false false false).haftet = some false ∧
    (Gehilfe.mk false true true true).haftet = none ∧ (Gehilfe.mk true false false true).haftet = some true ∧
    haftung true true = true ∧ haftung true false = false ∧ haftung false true = false := by
  decide

/-! ## § 228: Mäßigung der Ersatzpflicht -/

/-- § 228: Ersatz in Cent nach der Mäßigung. `schaden` ist die Ersatzpflicht nach § 227, `haerte` der Teil davon, der die Person unbillig hart träfe, `erlass` der vom
    Gericht erlassene Betrag. Erlassen wird nie mehr als die Härte und nie mehr als der Schaden („insoweit“). -/
def ersatzNachMaessigung (schaden haerte erlass : Nat) : Nat :=
  schaden - min erlass (min haerte schaden)

/-- **Befund (§ 228):** Der Ersatz ist nach der Mäßigung nie höher als der Schaden. -/
theorem ersatz_nach_maessigung (s h e : Nat) : ersatzNachMaessigung s h e ≤ s := by
  unfold ersatzNachMaessigung; omega

/-- **Befund (§ 228 „insoweit … unbillig hart“):** Erlassen wird höchstens die Härte: Der Schaden abzüglich des Ersatzes ist nie größer als die Härte. -/
theorem erlass_hoechstens_haerte (s h e : Nat) : s - ersatzNachMaessigung s h e ≤ h := by
  unfold ersatzNachMaessigung; omega

/-- **Befund (§ 228 „ganz erlassen“):** Der Ersatz entfällt ganz nur, wenn die Härte den ganzen Schaden erfasst (und das Gericht ihn ganz erlässt). -/
theorem ganz_erlassen_nur_bei_voller_haerte (s h e : Nat) (hn : ersatzNachMaessigung s h e = 0) : s ≤ h ∧ s ≤ e := by
  unfold ersatzNachMaessigung at hn; omega

/-- **Befund (§ 228):** Ohne Härte bleibt es beim vollen Ersatz, was immer das Gericht erlassen wollte. -/
theorem ohne_haerte_voller_ersatz (s e : Nat) : ersatzNachMaessigung s 0 e = s := by
  unfold ersatzNachMaessigung; omega

/-- **Befund (§ 228 „mäßigen“):** Je mehr das Gericht erlässt, desto weniger Ersatz ist zu leisten. -/
theorem mehr_erlass_weniger_ersatz (s h e e' : Nat) (hle : e ≤ e') : ersatzNachMaessigung s h e' ≤ ersatzNachMaessigung s h e := by
  unfold ersatzNachMaessigung; omega

/-- Beispiele (Grenzfälle beidseitig): teilweise Mäßigung, Härte begrenzt den Erlass, ganzer Erlass, kein Erlass. -/
theorem maessigung_beispiele :
    ersatzNachMaessigung 100000 40000 40000 = 60000 ∧ ersatzNachMaessigung 100000 40000 90000 = 60000 ∧
    ersatzNachMaessigung 100000 100000 100000 = 0 ∧ ersatzNachMaessigung 100000 100000 99999 = 1 ∧
    ersatzNachMaessigung 100000 40000 0 = 100000 := by
  decide

end AustrianLawLean.ABGB.ObsorgeHaftung
