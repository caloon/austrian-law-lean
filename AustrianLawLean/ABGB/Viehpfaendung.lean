import AustrianLawLean.Grundlagen.Wertung

/-!
# Fremdes Vieh auf eigenem Grund: Verjagen, Privatpfändung, Rückstellung (§§ 1321, 1322 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1321 (`NOR12019065`), § 1322 (`NOR12019066`).

Zitate:
* **§ 1321 ABGB:** „Wer auf seinem Grund und Boden fremdes Vieh antrifft, ist deßwegen noch nicht berechtiget, es zu töten. Er kann es durch anpassende Gewalt verjagen, oder wenn er dadurch Schaden gelitten hat, das Recht der Privat-Pfändung über so viele Stücke Viehes ausüben, als zu seiner Entschädigung hinreichet. Doch muß er binnen acht Tagen sich mit dem Eigenthümer abfinden, oder seine Klage vor den Richter bringen; widrigen Falls aber das gepfändete Vieh zurückstellen.“
* **§ 1322 ABGB:** „Das gepfändete Vieh muß auch zurückgestellet werden, wenn der Eigenthümer eine andere angemessene Sicherheit leistet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1321 (5 Treffer) und § 1322 (2 Treffer): alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 1321, OGH RS0030040** (`ECLI:AT:OGH0002:1958:RS0030040`, 2 Ob 121/58, 7 Ob 625/80): Zur „anpassenden Gewalt“: »Die Verjagung eines Tieres darf nur auf eine solche Art und mit solchen Mitteln durchgeführt werden, die der Größe und Gefährlichkeit des Tieres entsprechen. Durch die Anwendung ungeeigneter Mittel wird die aus § 1304 ABGB abzuleitende Sorgfaltspflicht verletzt.«
* **§ 1321, OGH RS0030045** (`ECLI:AT:OGH0002:1961:RS0030045`, 3 Ob 429/61): Schadenersatzpflicht des Grundeigentümers, der fremde Hühner, die auf sein Grundstück kommen, mit Giftkörnern vertilgt. **RS0030131** (`ECLI:AT:OGH0002:1924:RS0030131`, 2 Ob 843/24): Haftung des Grundeigentümers für den durch das Ausstreuen von Gift an fremdem Vieh verursachten Schaden. Beide Rechtssätze sind kurz gefasst; die Entscheidungen wurden nicht gelesen.
* **§ 1321, OGH RS0030042** (`ECLI:AT:OGH0002:1975:RS0030042`, 6 Ob 33/75): »Im Falle eines Schadens auf eigenem Grund durch fremdes Vieh gibt es keine vom Verschulden des Vieheigentümers unabhängige Haftung.« Die persönliche Haftung ergebe sich nach den Grundsätzen des § 1320 (Umkehr der Beweislast). **RS0022779** (`ECLI:AT:OGH0002:1957:RS0022779`, 1 Ob 643/57, 6 Ob 33/75): Der Vieheigentümer hafte auch ohne Verschulden für den Schaden, den sein Vieh auf fremdem Grund verursacht, aber auf Grund einer landesrechtlichen Vorschrift (Tiroler Feldschutzgesetz, LGBl 13/1903). Nicht modelliert.
* **§ 1322:** Die zwei Treffer (**RS0010212**, **RS0030136**) betreffen Kraftwagenkauf und entgangenen Urlaubsgenuss; sie nennen § 1322 nur in der Normliste und sagen nichts zur Rückstellung gepfändeten Viehs. Nicht verwertet.

## Spannungen

Keine belegt. RS0030040 füllt den Ausdruck „anpassende Gewalt“ des Wortlauts (Mittel entsprechend Größe und Gefährlichkeit) und verlangt keine weiteren Voraussetzungen; RS0030045 und RS0030131 betreffen das Töten mit Gift, das § 1321 ohnehin nicht erlaubt. Die Aussagen zur Haftung des Vieheigentümers (RS0030042, RS0022779) betreffen nicht den Inhalt der §§ 1321 und 1322, sondern Haftungsgrundlagen anderer Vorschriften.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1321 sagt „deßwegen noch nicht berechtiget, es zu töten“: Er verneint die Berechtigung aus dem bloßen Antreffen; andere Rechtfertigungsgründe (Notwehr, Notstand) schließt er nicht aus. Das Modell sagt nur, dass das Antreffen allein nicht berechtigt.
* § 1321 sagt „als zu seiner Entschädigung hinreichet“; das Modell liest das so, dass nur so viele Stücke gepfändet werden dürfen, dass der Wert der übrigen noch nicht für die Entschädigung reicht (Annahme).
* § 1321 sagt „binnen acht Tagen“; das Modell zählt ab dem Tag der Pfändung (Tag 0) und rechnet den achten Tag noch als rechtzeitig (Annahme, ohne Rechtsprechung).
* § 1321 sagt „sich mit dem Eigenthümer abfinden, oder seine Klage vor den Richter bringen“; das Modell nimmt Abfindung und Klage als Tage der Handlung (Eingabe).
* § 1322 sagt „eine andere angemessene Sicherheit“; das Modell führt die Angemessenheit als Wertung.

## Befunde

* **§ 1321: Aus dem bloßen Antreffen fremden Viehs folgt kein Recht zum Töten; Verjagen ist erlaubt mit angepasster Gewalt; die Privatpfändung nur, wenn Schaden entstanden ist (`reaktion_gdw`).**
* **§ 1321: Es dürfen nur so viele Stücke gepfändet werden, dass die übrigen den Schaden noch nicht decken (`pfand_umfang_gdw`).**
* **§§ 1321, 1322: Das gepfändete Vieh ist zurückzustellen, wenn die acht Tage ohne Abfindung und Klage verstrichen sind oder der Eigentümer angemessene Sicherheit leistet (`rueckstellung_nach_frist_gdw`, `am_achten_tag_noch_keine_rueckstellung`, `sicherheit_rueckstellung`).**

**Annahmen:** (1) Beträge in ganzen Cent, Zeit in Tagen ab dem Tag der Pfändung. (2) Die Angemessenheit der Gewalt und der Sicherheit sind Wertungen als Eingabe. (3) Die Zeit des Zurückstellens selbst ist nicht modelliert.

## Nicht modelliert

* § 1321: das Töten mit Gift (RS0030045, RS0030131) und die Haftung des Vieheigentümers (RS0030042, RS0022779; landesrechtlich beziehungsweise § 1320), die Folgen der Pfändung für die Entschädigung (Höhe des Schadens, Verwertung des Pfandes), die Frage, wer als „Eigenthümer“ des Viehs gilt, und die Abgrenzung zu den Feldschutzgesetzen der Länder.
* § 1322: die Höhe der Sicherheit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1321, 1322 ABGB, OGH RS0030040, RS0030045, RS0030131, RS0030042, RS0022779, RS0010212 | `reaktion_gdw`, `pfand_umfang_gdw`, `rueckstellung_nach_frist_gdw`, `am_achten_tag_noch_keine_rueckstellung`, `sicherheit_rueckstellung`

namespace AustrianLawLean.ABGB.Viehpfaendung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Töten, Verjagen, Pfänden (§ 1321 ABGB) -/

/-- Was der Grundeigentümer mit fremdem Vieh auf seinem Grund tun will. -/
inductive Reaktion where
  | toeten
  | verjagen
  | pfaenden
  deriving DecidableEq, Repr

/-- § 1321: Erlaubt die Rechtsfolge aus dem bloßen Antreffen die Reaktion? Töten: nein; Verjagen: wenn die Gewalt anpassend ist (RS0030040: Mittel entsprechend Größe und Gefährlichkeit);
    Pfänden: wenn der Grundeigentümer Schaden gelitten hat. -/
def erlaubt (r : Reaktion) (schadenGelitten : Bool) (gewaltAnpassend : Wertung) : Wertung :=
  match r with
  | .toeten => nein
  | .verjagen => gewaltAnpassend
  | .pfaenden => ofBool schadenGelitten

/-- **Befund (§ 1321):** Töten ist aus dem bloßen Antreffen nie erlaubt; Verjagen erlaubt genau, wenn die Gewalt anpassend ist; Pfänden genau, wenn Schaden gelitten wurde. -/
theorem reaktion_gdw (s : Bool) (g : Wertung) :
    (∀ r : Reaktion, r = .toeten → erlaubt r s g = nein) ∧
    (erlaubt .verjagen s g = ja ↔ g = ja) ∧ (erlaubt .pfaenden s g = ja ↔ s = true) := by
  refine ⟨?_, ?_, ?_⟩
  · intro r h
    subst h
    rfl
  · simp [erlaubt]
  · cases s <;> simp [erlaubt, ofBool]

/-- § 1321 „so viele Stücke Viehes …, als zu seiner Entschädigung hinreichet“: Gepfändet werden darf, solange die vor dem letzten gepfändeten Stück gepfändeten Stücke den Schaden noch nicht
    decken. `stuecke`: Wert der gepfändeten Stücke in Cent, in der Reihenfolge der Pfändung. -/
def pfandUmfangOk (stuecke : List Nat) (schadenCent : Nat) : Bool :=
  decide (stuecke.dropLast.sum < schadenCent)

/-- **Befund (§ 1321):** Der Umfang der Pfändung ist in Ordnung genau dann, wenn die Stücke vor dem letzten den Schaden noch nicht decken; ein Stück allein ist immer in Ordnung, wenn überhaupt Schaden entstanden ist. -/
theorem pfand_umfang_gdw (stuecke : List Nat) (schaden : Nat) :
    pfandUmfangOk stuecke schaden = true ↔ stuecke.dropLast.sum < schaden := by
  simp [pfandUmfangOk]

/-- **Befund (§ 1321):** Ein einzelnes gepfändetes Stück ist bei jedem Schaden über null im Umfang in Ordnung; zwei Stücke, wenn das erste den Schaden nicht deckt. -/
theorem pfand_umfang_beispiele :
    pfandUmfangOk [500] 1 = true ∧ pfandUmfangOk [500] 0 = false ∧ pfandUmfangOk [400, 300] 500 = true ∧
    pfandUmfangOk [500, 300] 500 = false ∧ pfandUmfangOk [499, 300] 500 = true := by
  decide

/-! ## Rückstellung (§§ 1321, 1322 ABGB) -/

/-- Frist des § 1321 in Tagen. -/
def fristTage : Nat := 8

/-- Wurde die Frist gewahrt? Binnen acht Tagen ab der Pfändung (Tag 0) Abfindung oder Klage; `abfindungTag` und `klageTag` sind die Tage der Abfindung beziehungsweise der Klage. -/
def fristGewahrt (abfindungTag klageTag : Option Nat) : Bool :=
  (match abfindungTag with | some t => decide (t ≤ fristTage) | none => false) ||
  (match klageTag with | some t => decide (t ≤ fristTage) | none => false)

/-- § 1321 Satz 3 und § 1322: Das gepfändete Vieh ist zurückzustellen, wenn die Frist verstrichen ist (`heute` ist größer als acht) und weder Abfindung noch Klage rechtzeitig waren, oder wenn der
    Eigentümer eine angemessene Sicherheit leistet (Wertung). -/
def rueckstellung (heute : Nat) (abfindungTag klageTag : Option Nat) (sicherheitAngemessen : Wertung) : Wertung :=
  oder (ofBool (decide (fristTage < heute) && !fristGewahrt abfindungTag klageTag)) sicherheitAngemessen

/-- **Befund (§ 1321):** Ohne angemessene Sicherheit ist das Vieh genau dann zurückzustellen, wenn die Frist verstrichen ist und weder Abfindung noch Klage rechtzeitig erfolgten. -/
theorem rueckstellung_nach_frist_gdw (heute : Nat) (a k : Option Nat) :
    rueckstellung heute a k nein = ja ↔ fristTage < heute ∧ fristGewahrt a k = false := by
  simp only [rueckstellung, oder]
  cases hh : (decide (fristTage < heute) && !fristGewahrt a k) <;> simp [ofBool] <;> simp_all

/-- **Befund (§ 1321):** Am achten Tag, und davor, besteht ohne Sicherheit noch keine Pflicht zur Rückstellung. -/
theorem am_achten_tag_noch_keine_rueckstellung (heute : Nat) (a k : Option Nat) (h : heute ≤ 8) :
    rueckstellung heute a k nein = nein := by
  have : ¬ fristTage < heute := by simp [fristTage]; omega
  simp [rueckstellung, this, ofBool, oder]

/-- **Befund (§ 1322):** Leistet der Eigentümer eine angemessene Sicherheit, ist das Vieh jedenfalls zurückzustellen, auch innerhalb der Frist. -/
theorem sicherheit_rueckstellung (heute : Nat) (a k : Option Nat) :
    rueckstellung heute a k ja = ja := by
  simp [rueckstellung, oder]
  cases (decide (fristTage < heute) && !fristGewahrt a k) <;> rfl

/-- Beispiele: Am achten Tag keine Rückstellungspflicht, am neunten ohne Abfindung und Klage schon; mit Klage am achten Tag nicht; Klage am neunten Tag zu spät; angemessene Sicherheit: sofort. -/
theorem rueckstellung_beispiele :
    rueckstellung 8 none none nein = nein ∧ rueckstellung 9 none none nein = ja ∧
    rueckstellung 9 none (some 8) nein = nein ∧ rueckstellung 12 (some 3) none nein = nein ∧
    rueckstellung 12 none (some 9) nein = ja ∧ rueckstellung 2 none none ja = ja ∧
    rueckstellung 2 none none offen = offen ∧
    rueckstellung 12 (some 8) none nein = nein ∧ rueckstellung 12 (some 9) none nein = ja ∧
    fristGewahrt (some 8) none = true ∧ fristGewahrt (some 9) none = false ∧
    fristGewahrt none (some 8) = true ∧ fristGewahrt none (some 9) = false ∧ fristGewahrt none none = false := by
  decide

end AustrianLawLean.ABGB.Viehpfaendung
