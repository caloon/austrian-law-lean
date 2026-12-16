import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Beteiligung mehrerer: Einheitstäter, eigene Schuld, persönliche Merkmale (§§ 12, 13, 14 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 12 (`NOR12029553`), § 13 (`NOR12029554`), § 14 (`NOR12029555`).

Jeder Beteiligte wird mit den Prüfstufen aus `StGB.Bausteine` (`Bausteine.Pruefung`) für sich geprüft; der Strafrahmen des
Delikts gilt für jede Täterform.

Zitate:
* **§ 12 StGB:** „Nicht nur der unmittelbare Täter begeht die strafbare Handlung, sondern auch jeder, der einen anderen dazu bestimmt, sie auszuführen, oder der sonst zu ihrer Ausführung beiträgt.“
* **§ 13 StGB:** „Waren an der Tat mehrere beteiligt, so ist jeder von ihnen nach seiner Schuld zu bestrafen.“
* **§ 14 Abs 1 StGB:** „Macht das Gesetz die Strafbarkeit oder die Höhe der Strafe von besonderen persönlichen Eigenschaften oder Verhältnissen des Täters abhängig, die das Unrecht der Tat betreffen, so ist das Gesetz auf alle Beteiligten anzuwenden, wenn diese Eigenschaften oder Verhältnisse auch nur bei einem von ihnen vorliegen. Hängt das Unrecht der Tat jedoch davon ab, daß der Träger der besonderen persönlichen Eigenschaften oder Verhältnisse die Tat unmittelbar ausführt oder sonst in bestimmter Weise an ihr mitwirkt, so muß auch diese Voraussetzung erfüllt sein.“
* **§ 14 Abs 2 StGB:** „Betreffen die besonderen persönlichen Eigenschaften oder Verhältnisse hingegen ausschließlich die Schuld, so ist das Gesetz nur auf die Beteiligten anzuwenden, bei denen diese Eigenschaften oder Verhältnisse vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 12 (387 Treffer), § 13 (29 Treffer), § 14
(34 Treffer); mehr als zehn Treffer, nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 12, OGH **RS0117320** (`ECLI:AT:OGH0002:2003:RS0117320`, 12Os1/03, zuletzt 2026-09-15): »Unmittelbarer Täter nach § 12 erster Fall StGB ist, wer eine dem Wortlaut des Tatbestandes entsprechende Ausführungshandlung setzt« (`Taeterform.unmittelbar`)
* § 12, OGH **RS0089483** (`ECLI:AT:OGH0002:1978:RS0089483`, 10Os186/77, zuletzt 2026-09-22): »Mittelbarer Täter (§ 12 StGB zweiter Fall) ist, wer sich einem schuldlosen, fahrlässig handelnden, qualifikationslosen oder tendenzlosen Werkzeuge bedient.« (`werkzeug_schuldlos_bestimmer_strafbar`)
* § 12, OGH **RS0090508** (`ECLI:AT:OGH0002:1992:RS0090508`, 14Os122/92, zuletzt 2026-07-01): »Beitragstäter nach § 12 dritter Fall StGB ist, wer sonst zur Ausführung einer strafbaren Handlung eines anderen beiträgt, indem er dessen Tatbildverwirklichung ermöglicht, erleichtert, absichert oder sonst wie fördert.« (`Taeterform.beitrag`)
* § 12, OGH **RS0090006** (`ECLI:AT:OGH0002:1995:RS0090006`, 11Os31/95, zuletzt 2026-07-22): »Im Falle der Mittäterschaft nach § 12 erster Fall StGB haften alle Mittäter für ihre Mitwirkung an der Tatausführung wechselseitig, sodass jedem die Tatbeiträge der anderen zugerechnet werden.« (Zurechnung, nicht modelliert)
* § 12, OGH **RS0089562** (`ECLI:AT:OGH0002:1976:RS0089562`, 9Os88/76, zuletzt 2026-07-01): »Der "sonstige Beitrag zur Tat" muss zur Tat in ihrer individuellen Erscheinungsform in einer kausalen Beziehung stehen.« (Wertung `beitrag`)
* § 13, OGH **RS0106089** (`ECLI:AT:OGH0002:1996:RS0106089`, 11Os75/96, zuletzt 2021-01-14): »verantwortet jeder Beteiligte ausschließlich eigenes Unrecht und eigene Schuld, das heißt, es haftet jeder Täter unabhängig von der Strafbarkeit eines anderen Mitwirkenden« (`Beteiligter.ergebnis`, `werkzeug_schuldlos_bestimmer_strafbar`)
* § 13, OGH **RS0134414** (`ECLI:AT:OGH0002:2023:RS0134414`, 15Os63/23p, zuletzt 2023-06-21): »Verwirklicht der unmittelbare Täter mehr an Unrecht (quantitativer Exzess) oder aber anderes Unrecht (qualitativer Exzess), als der Beitragstäter in seinen Vorsatz aufgenommen hat, scheidet eine strafrechtliche Verantwortlichkeit des Beitragstäters nach der vom unmittelbaren Täter verwirklichten strafbaren Handlung aus.« (`exzess_nicht_zugerechnet`)
* § 13, OGH **RS0089637** (`ECLI:AT:OGH0002:1977:RS0089637`, 12Os28/77, zuletzt 2011-03-29): »Richtet sich der Vorsatz eines Täters bei Wegnahme eines Fahrzeuges auf dessen Diebstahl, der seines Begleiters jedoch nur auf unbefugten Gebrauch (allenfalls auf dauernde Sachentziehung), ist gemäß § 13 StGB dieser nach § 135 (allenfalls § 136) StGB, jener aber nach § 127 StGB« (verschiedene Delikte bei einer Tat)
* § 14, OGH **RS0103984** (`ECLI:AT:OGH0002:1996:RS0103984`, 15Os124/96, zuletzt 2026-03-17): »Bestimmungstäter und Beitragstäter (§ 12 zweiter und dritter Fall StGB) müssen grundsätzlich mit dem für das angesonnene Delikt geforderten Tatvorsatz handeln« (Vorsatz je Beteiligtem)
* § 14, OGH **RS0089726** (`ECLI:AT:OGH0002:1979:RS0089726`, 9Os125/78, zuletzt 2017-07-04): »Die Krida ist ein Sonderdelikt, bei dem Schuldnereigenschaft des Haupttäters und Gläubigermehrheit das Unrecht der Tat betreffen.« (Abs 1: `beispiel_sonderdelikt`)
* § 14, OGH **RS0132289** (`ECLI:AT:OGH0002:2017:RS0132289`, 11Os126/16p, zuletzt 2022-08-30): »Wenn der Intraneus seine Befugnis vorsatzlos fehlgebraucht (also nicht „missbraucht“), wirkt er nicht in der von § 153 StGB geforderten „bestimmten Weise“ (§ 14 Abs 1 zweiter Satz zweiter Fall StGB) mit.« (Abs 1 Satz 2: `bestimmte_mitwirkung_noetig`)
* § 14, OGH **RS0089772** (`ECLI:AT:OGH0002:1977:RS0089772`, 9Os138/77, zuletzt 2014-08-26): »Gewerbsmäßigkeit betrifft die Schuld.« (Spannung unten)
* § 14, OGH **RS0086543** (`ECLI:AT:OGH0002:1977:RS0086543`, 12Os13/76, zuletzt 2023-11-15): »Kenntnis vom gewerbsmäßigen Handeln des unmittelbaren Täters genügt für gleichartige strafrechtliche Beurteilung der übrigen Beteiligten nicht.« (Spannung unten)
* § 14, OGH **RS0083584** (`ECLI:AT:OGH0002:1973:RS0083584`, 11Os170/72, zuletzt 2017-09-06): »Gewerbsmäßigkeit verantwortet auch, wem zwar gewerbsmäßige Absicht fehlt, wer sich aber an der gewerbsmäßigen Tat anderer in Kenntnis dieses Merkmals beteiligt.« (Spannung unten)
* Gelesen und gestrichen (Verfahrensrecht, Einzelfall oder Wiederholung): § 12 RS0089094 (Beitrag durch Unterlassen, siehe `StGB.Strafbarkeit`), RS0090386, RS0013731, RS0089886, RS0089420; § 13 RS0089884, RS0089670, RS0089470, RS0132243, RS0089533, RS0089900, RS0089029; § 14 RS0090558, RS0090382, RS0089670, RS0129627.

## Spannungen

### Gewerbsmäßigkeit: Schuldmerkmal oder genügt die Kenntnis vom gewerbsmäßigen Handeln des anderen?
**Art:** Gerichte

**Wortlaut:** § 14 Abs 2 StGB „Betreffen die besonderen persönlichen Eigenschaften oder Verhältnisse hingegen ausschließlich die Schuld, so ist das Gesetz nur auf die Beteiligten anzuwenden, bei denen diese Eigenschaften oder Verhältnisse vorliegen.“ (`NOR12029555`)

**Rechtsprechung:** OGH RS0089772 (9Os138/77, zuletzt 2014-08-26): »Gewerbsmäßigkeit betrifft die Schuld.« und RS0086543 (12Os13/76, zuletzt 2023-11-15): »Kenntnis vom gewerbsmäßigen Handeln des unmittelbaren Täters genügt für gleichartige strafrechtliche Beurteilung der übrigen Beteiligten nicht.« Dagegen RS0083584 (11Os170/72, zuletzt 2017-09-06): »Gewerbsmäßigkeit verantwortet auch, wem zwar gewerbsmäßige Absicht fehlt, wer sich aber an der gewerbsmäßigen Tat anderer in Kenntnis dieses Merkmals beteiligt.«

**Modell:** Beide Lesarten (`Gewerbslesart`); `gewerbsmaessigkeit_lesarten_weichen_ab` zeigt den Unterschied bei einem Beitragstäter ohne eigene Absicht, aber mit Kenntnis. Voreingestellt ist `Gewerbslesart.schuldmerkmal` (`rechtsprechungGewerbs`), weil zwei Rechtssätze (RS0089772, RS0086543) gegen einen (RS0083584) stehen und sie dem Wortlaut des § 14 Abs 2 folgt; das Datum der letzten Bestätigung sagt über die Linie nichts, die Lesart ist wählbar.

## Befunde

* **Einheitstäter (`gleicher_rahmen_jede_form`):** Bestimmung und Beitrag sind Täterschaft; der Strafrahmen des Delikts gilt für
  jede Form (§ 12).
* **Eigene Schuld (`werkzeug_schuldlos_bestimmer_strafbar`):** Ist der unmittelbare Täter schuldlos (etwa zurechnungsunfähig), bleibt
  der Bestimmungstäter strafbar (§ 13, RS0089483, RS0106089).
* **Exzess (`exzess_nicht_zugerechnet`):** Was der unmittelbare Täter über den Vorsatz des Beitragstäters hinaus verwirklicht, trifft
  diesen nicht (RS0134414).
* **Unrechtsmerkmale wirken für alle, Schuldmerkmale nur für ihren Träger (`unrecht_wirkt_fuer_alle`,
  `schuldmerkmal_nur_traeger`):** § 14 Abs 1 und 2; bei eigenhändigen Sonderdelikten muss der Träger in der bestimmten Weise
  mitwirken (`bestimmte_mitwirkung_noetig`).

**Annahmen:**
* Ob ein persönliches Merkmal das Unrecht oder die Schuld betrifft, ist eine Eingabe (Rechtsfrage des jeweiligen Delikts).

## Nicht modelliert

* Die wechselseitige Zurechnung bei Mittäterschaft (RS0090006), die versuchte Beteiligung (§ 15 Abs 2) und die Abgrenzung der
  Täterformen im Einzelnen (Ausführungshandlung, Kausalität des Beitrags) als Wertungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13, 14 StGB (Einheitstäter, eigene Schuld, persönliche Merkmale), OGH RS0089483, RS0134414, RS0132289; Spannung zur Gewerbsmäßigkeit (RS0089772, RS0083584) | `gleicher_rahmen_jede_form`, `werkzeug_schuldlos_bestimmer_strafbar`, `exzess_nicht_zugerechnet`, `schuldmerkmal_nur_traeger`, `gewerbsmaessigkeit_lesarten_weichen_ab`

namespace AustrianLawLean.StGB.Beteiligung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Bausteine

/-! ## Täterformen (§ 12) -/

/-- Die drei Täterformen des § 12 StGB. -/
inductive Taeterform where
  /-- Unmittelbarer Täter: setzt eine dem Tatbild entsprechende Ausführungshandlung (RS0117320). -/
  | unmittelbar
  /-- Bestimmungstäter: bestimmt einen anderen, die Tat auszuführen. -/
  | bestimmung
  /-- Beitragstäter: trägt sonst zur Ausführung bei (RS0090508). -/
  | beitrag
  deriving DecidableEq, Repr

/-- § 12 StGB: Jede Täterform „begeht die strafbare Handlung“; der Strafrahmen des Delikts gilt für jede Form. Die Form ist für den
    Rahmen unerheblich (`gleicher_rahmen_jede_form`); sie bleibt Eingabe, weil sie für Versuch und Unterlassung zählt.
    @key p12/t1 -/
def strafrahmenFuer (tatRahmen : Strafrahmen) (_form : Taeterform) : Strafrahmen := tatRahmen

/-- **Befund (§ 12):** Bestimmungs- und Beitragstäter haben denselben Strafrahmen wie der unmittelbare Täter. -/
theorem gleicher_rahmen_jede_form (r : Strafrahmen) (f g : Taeterform) : strafrahmenFuer r f = strafrahmenFuer r g := rfl

/-- **Satz (§ 12):** Es ist der Rahmen des Delikts selbst. -/
theorem rahmen_des_delikts (r : Strafrahmen) (f : Taeterform) : strafrahmenFuer r f = r := rfl

/-! ## Jeder nach seiner Schuld (§ 13) -/

/-- Ein Beteiligter mit eigenen Prüfstufen. -/
structure Beteiligter where
  form : Taeterform
  /-- Liegt der eigene Tatbeitrag vor (Ausführung, Bestimmung oder kausaler sonstiger Beitrag, RS0089562)? -/
  beitrag : Wertung := .offen
  /-- Umfasst der eigene Vorsatz die verwirklichte Tat (`nein` beim Exzess des anderen, RS0134414)? -/
  vorsatzUmfasstTat : Wertung := .offen
  rechtswidrig : Wertung := .offen
  /-- Eigene Schuld (§ 13). -/
  schuldhaft : Wertung := .offen
  strafaufhebungsgrund : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Prüfung eines Beteiligten: Tatbestand aus eigenem Beitrag und eigenem Vorsatz, dazu eigene Rechtswidrigkeit, Schuld und
    Strafaufhebung.
    @key p13/t1 -/
def Beteiligter.pruefung (b : Beteiligter) : Pruefung :=
  { tatbestand := Wertung.und b.beitrag b.vorsatzUmfasstTat, rechtswidrig := b.rechtswidrig, schuldhaft := b.schuldhaft,
    strafaufhebungsgrund := b.strafaufhebungsgrund }

/-- Ergebnis eines Beteiligten. -/
def Beteiligter.ergebnis (b : Beteiligter) : Ergebnis := b.pruefung.ergebnis

/-- **Befund (§ 13, RS0089483):** Ein schuldloses Werkzeug ist entschuldigt, der Bestimmungstäter mit eigener Schuld strafbar. -/
theorem werkzeug_schuldlos_bestimmer_strafbar :
    ({ form := .unmittelbar, beitrag := .ja, vorsatzUmfasstTat := .ja, rechtswidrig := .ja, schuldhaft := .nein,
       strafaufhebungsgrund := .nein } : Beteiligter).ergebnis = .entschuldigt ∧
    ({ form := .bestimmung, beitrag := .ja, vorsatzUmfasstTat := .ja, rechtswidrig := .ja, schuldhaft := .ja,
       strafaufhebungsgrund := .nein } : Beteiligter).ergebnis = .strafbar := by
  decide

/-- **Befund (RS0134414):** Umfasst der Vorsatz des Beitragstäters die verwirklichte Tat nicht, ist für ihn der Tatbestand nicht
    erfüllt, gleich wie die übrigen Stufen stehen. -/
theorem exzess_nicht_zugerechnet (b : Beteiligter) (hv : b.vorsatzUmfasstTat = .nein) :
    b.ergebnis = .tatbestandNichtErfuellt := by
  cases hb : b.beitrag <;>
    simp [Beteiligter.ergebnis, Beteiligter.pruefung, Pruefung.ergebnis, hv, hb, Wertung.und]

/-! ## Besondere persönliche Eigenschaften oder Verhältnisse (§ 14) -/

/-- Betrifft ein persönliches Merkmal das Unrecht (Abs 1) oder ausschließlich die Schuld (Abs 2)? -/
inductive Merkmalsbezug where
  | unrecht
  | schuld
  deriving DecidableEq, Repr

/-- Ein besonderes persönliches Merkmal. -/
structure Merkmal where
  bezug : Merkmalsbezug
  /-- § 14 Abs 1 Satz 2: Hängt das Unrecht davon ab, dass der Träger die Tat unmittelbar ausführt oder sonst in bestimmter Weise
      mitwirkt? -/
  traegerMussMitwirken : Bool
  deriving DecidableEq, Repr

/-- Ein Beteiligter in Bezug auf ein Merkmal. -/
structure Person where
  /-- Liegt das Merkmal bei ihm vor? -/
  traegt : Bool
  /-- Führt er die Tat unmittelbar aus oder wirkt er in der vom Delikt verlangten bestimmten Weise mit? -/
  wirktInBestimmterWeiseMit : Bool
  deriving DecidableEq, Repr

/-- § 14 StGB: Ist das Gesetz (die Strafbarkeit oder Strafhöhe, die vom Merkmal abhängt) auf die Person `p` anzuwenden, wenn
    `beteiligte` alle Beteiligten sind?
    @key p14/abs1/satz1-2, p14/abs2 -/
def gesetzAnwendbar (m : Merkmal) (beteiligte : List Person) (p : Person) : Bool :=
  match m.bezug with
  | .schuld => p.traegt
  | .unrecht =>
    if m.traegerMussMitwirken then beteiligte.any (fun q => q.traegt && q.wirktInBestimmterWeiseMit)
    else beteiligte.any (fun q => q.traegt)

/-- **Satz (§ 14 Abs 1 Satz 1):** Ein Unrechtsmerkmal bei einem Beteiligten wirkt für alle Beteiligten, auch für den, der es
    nicht trägt. -/
theorem unrecht_wirkt_fuer_alle (m : Merkmal) (hm : m.bezug = .unrecht) (hk : m.traegerMussMitwirken = false)
    (beteiligte : List Person) (q p : Person) (hq : q ∈ beteiligte) (ht : q.traegt = true) :
    gesetzAnwendbar m beteiligte p = true := by
  simp only [gesetzAnwendbar, hm, hk, Bool.false_eq_true, ite_false, List.any_eq_true]
  exact ⟨q, hq, ht⟩

/-- **Satz (§ 14 Abs 2):** Ein Schuldmerkmal wirkt nur für seinen Träger. -/
theorem schuldmerkmal_nur_traeger (m : Merkmal) (hm : m.bezug = .schuld) (beteiligte : List Person) (p : Person) :
    gesetzAnwendbar m beteiligte p = p.traegt := by
  simp [gesetzAnwendbar, hm]

/-- **Befund (§ 14 Abs 1 Satz 2, RS0132289):** Bei einem eigenhändig geprägten Sonderdelikt genügt die bloße Beteiligung des
    Trägers nicht; er muss in der bestimmten Weise mitwirken. -/
theorem bestimmte_mitwirkung_noetig :
    let traeger : Person := ⟨true, false⟩
    let extraneus : Person := ⟨false, true⟩
    gesetzAnwendbar ⟨.unrecht, true⟩ [traeger, extraneus] extraneus = false ∧
    gesetzAnwendbar ⟨.unrecht, true⟩ [{ traeger with wirktInBestimmterWeiseMit := true }, extraneus] extraneus = true ∧
    gesetzAnwendbar ⟨.unrecht, false⟩ [traeger, extraneus] extraneus = true := by
  decide

/-- **Beispiel (RS0089726, Krida):** Die Schuldnereigenschaft betrifft das Unrecht; der Beitragstäter, der nicht Schuldner ist,
    wird nach dem Sonderdelikt beurteilt, wenn der Schuldner beteiligt ist; ohne Schuldner unter den Beteiligten nicht. -/
theorem beispiel_sonderdelikt :
    gesetzAnwendbar ⟨.unrecht, false⟩ [⟨true, true⟩, ⟨false, false⟩] ⟨false, false⟩ = true ∧
    gesetzAnwendbar ⟨.unrecht, false⟩ [⟨false, true⟩, ⟨false, false⟩] ⟨false, false⟩ = false := by
  decide

/-! ## Gewerbsmäßigkeit: die zwei Lesarten -/

/-- Die Lesarten zur Gewerbsmäßigkeit eines Beteiligten (siehe Spannungen). -/
inductive Gewerbslesart where
  /-- Gewerbsmäßigkeit betrifft die Schuld (§ 14 Abs 2): nur wer selbst gewerbsmäßig handelt (RS0089772, RS0086543). -/
  | schuldmerkmal
  /-- Auch wer sich in Kenntnis an der gewerbsmäßigen Tat anderer beteiligt (RS0083584). -/
  | kenntnisGenuegt
  deriving DecidableEq, Repr

/-- Ist die Gewerbsmäßigkeit einem Beteiligten zuzurechnen? -/
def gewerbsmaessigZuzurechnen (l : Gewerbslesart) (eigeneAbsicht kenntnisVomAnderen : Bool) : Bool :=
  match l with
  | .schuldmerkmal => eigeneAbsicht
  | .kenntnisGenuegt => eigeneAbsicht || kenntnisVomAnderen

/-- Voreingestellte Lesart: zwei Rechtssätze (RS0089772, RS0086543) gegen einen (RS0083584), im Einklang mit § 14 Abs 2; wählbar. -/
def rechtsprechungGewerbs : Gewerbslesart := .schuldmerkmal

/-- **Befund (RS0086543):** In der voreingestellten Lesart genügt die bloße Kenntnis nicht. -/
theorem rechtsprechung_kenntnis_genuegt_nicht : gewerbsmaessigZuzurechnen rechtsprechungGewerbs false true = false := by
  decide

/-- **Befund (Spannung):** Die Lesarten weichen genau beim Beteiligten ohne eigene Absicht, aber mit Kenntnis ab. -/
theorem gewerbsmaessigkeit_lesarten_weichen_ab (a k : Bool) :
    gewerbsmaessigZuzurechnen .schuldmerkmal a k ≠ gewerbsmaessigZuzurechnen .kenntnisGenuegt a k ↔ (a = false ∧ k = true) := by
  cases a <;> cases k <;> decide

/-- Die Lesart `schuldmerkmal` ist § 14 Abs 2 mit der Gewerbsmäßigkeit als Schuldmerkmal. -/
theorem schuldmerkmal_ist_abs2 (a k : Bool) (beteiligte : List Person) :
    gewerbsmaessigZuzurechnen .schuldmerkmal a k = gesetzAnwendbar ⟨.schuld, false⟩ beteiligte ⟨a, k⟩ := by
  simp [gewerbsmaessigZuzurechnen, gesetzAnwendbar]

end AustrianLawLean.StGB.Beteiligung
