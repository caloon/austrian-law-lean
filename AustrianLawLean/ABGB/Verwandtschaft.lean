import AustrianLawLean.Grundlagen.Wertung

/-!
# Familie, Verwandtschaft und Schwägerschaft; Eltern und Kinder im Sinn des Gesetzes (§§ 40, 42 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 40 (`NOR12017730`), § 42 (`NOR12017732`). Der Grad der Verwandtschaft (§ 41) ist schon in einem anderen Modul erfasst; die Abstammung von Mutter und Vater (§§ 143, 144) in `AbstammungAllgemein` und `VaterschaftAnerkenntnis`.

Zitate:
* **§ 40 ABGB:** „Unter Familie werden die Stammältern mit allen ihren Nachkommen verstanden. Die Verbindung zwischen diesen Personen wird Verwandtschaft; die Verbindung aber, welche zwischen einem Ehegatten und den Verwandten des andern Ehegatten entsteht, Schwägerschaft genannt.“
* **§ 42 ABGB:** „Unter den Nahmen Aeltern werden in der Regel ohne Unterschied des Grades alle Verwandte in der aufsteigenden; und unter dem Nahmen Kinder, alle Verwandte in der absteigenden Linie begriffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 40 (6 Treffer, alle gelesen), § 42 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 40, OGH RS0116994** (`ECLI:AT:OGH0002:2002:RS0116994`): »Das Schwägerschaftsverhältnis erlischt mit der Auflösung der sie begründenden Ehe, sofern das Gesetz nicht anderes anordnet.« Siehe Spannungen.
* **§ 40, OGH RS0124550** (`ECLI:AT:OGH0002:2009:RS0124550`): Das Angehörigenverhältnis zwischen Stiefeltern und Stiefkindern beruhe für § 364c »auf einem durch Analogie gewonnenen, erweiterten Verständnis« und ende »jedenfalls mit dem Ende der die Schwägerschaft vermittelnden Ehe.« **RS0087918** (`ECLI:AT:OGH0002:1979:RS0087918`): Keine Legitimation der Verwandten des einen Ehegatten zum Antrag auf Entmündigung des anderen; dem § 26 Abs 1 EntmO sei nicht ausdrücklich zu entnehmen, »daß die Schwägerschaft und die von ihr ausgelösten Rechtsfolgen nicht mit der Auflösung der sie begründenden Ehe erlöschen.«
* **§ 40, OGH RS0120546** (`ECLI:AT:OGH0002:2006:RS0120546`): Der Stiefvater der Ehegattin des Angeklagten sei nicht dessen Angehöriger im Sinn des § 72 Abs 1 StGB. **RS0009303**: Das Verhältnis der Verwandtschaft zwischen Vater und Kind knüpfe an die biologisch bedingte Abstammung an (zur früheren Fassung des § 138 Abs 1). **RS0028337** betrifft nach seiner Normenkette die Beendigung eines Arbeitsverhältnisses (AngG, § 1380) und nicht die Verwandtschaft: nicht verwertet. Nicht modelliert.
* **§ 42, OGH RS0009306** (`ECLI:AT:OGH0002:1981:RS0009306`): Die Bestimmung »Kinder von Juroren sind von der Teilnahme ausgeschlossen« in den Bedingungen eines Architektenwettbewerbs sei nach dem Zweck der Regelung weit auszulegen, so dass sie auch Stiefkinder umfasse. **RS0062431**: Gestattungsverträge beseitigen grundsätzlich die Rechtswidrigkeit des Gebrauches eines fremden Namens. **RS0009310**: In den §§ 5 JWG und 186 ABGB werde keine Definition des Pflegekindes gegeben. Nicht modelliert.

## Spannungen

### Die Schwägerschaft erlischt nach der Rechtsprechung mit der Auflösung der Ehe
**Art:** Ergänzung

**Wortlaut:** § 40 „die Verbindung aber, welche zwischen einem Ehegatten und den Verwandten des andern Ehegatten entsteht, Schwägerschaft genannt.“ (`NOR12017730`): Der Wortlaut sagt, wie die Schwägerschaft entsteht, nicht, ob und wann sie endet.

**Rechtsprechung:** OGH RS0116994 (`ECLI:AT:OGH0002:2002:RS0116994`): »Das Schwägerschaftsverhältnis erlischt mit der Auflösung der sie begründenden Ehe, sofern das Gesetz nicht anderes anordnet.«

**Modell:** `LesartSchwaegerschaft` führt beide: Der Wortlaut trifft zum Ende keine Aussage (`offen`, wenn die Ehe aufgelöst ist), die Rechtsprechung lässt die Schwägerschaft enden, es sei denn, das Gesetz ordnet etwas anderes an. Sie weichen nur ab, wenn die vermittelnde Ehe aufgelöst ist (`lesarten_schwaegerschaft_weichen_nur_ab`, `schwaegerschaft_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 40 sagt „Stammältern mit allen ihren Nachkommen“; ob Stiefkinder, Wahlkinder oder durch Adoption Verbundene zur „Familie“ im Sinn des § 40 zählen, sagt der Wortlaut nicht. Das Modell führt nur die gemeinsame Abstammung von einem Stammelternteil (`istVerwandt40`); RS0009303 knüpft die Verwandtschaft von Vater und Kind an die biologisch bedingte Abstammung (zur früheren Fassung).
* § 42 sagt „in der Regel“; Ausnahmen nennt der Wortlaut nicht; RS0009306 legt eine Vertragsbestimmung („Kinder von Juroren“) nach ihrem Zweck weit aus. Das Modell führt die Regel (`sindEltern42`, `sindKinder42`) und lässt die Auslegung einzelner Vertragsklauseln offen.

## Befunde

* **§ 40: Verwandt sind Personen, die von denselben Stammältern abstammen (`verwandt40_gdw`); schwägern sind der Ehegatte und die Verwandten des anderen Ehegatten (`schwaegerschaft40_entstehung`); die Ehegatten selbst sind damit nicht verwandt (`ehegatten_nicht_aus_ehe_verwandt`); das Ende der Schwägerschaft regelt der Wortlaut nicht, die Rechtsprechung lässt sie mit der Ehe enden (`lesarten_schwaegerschaft_weichen_nur_ab`).**
* **§ 42: Eltern sind in der Regel alle Verwandten in aufsteigender, Kinder alle in absteigender Linie, ohne Unterschied des Grades (`sindEltern42_gdw`, `sindKinder42_gdw`, `grad_unerheblich`); Seitenverwandte sind weder Eltern noch Kinder (`seitenverwandte_weder_noch`).**

**Annahmen:** (1) Ob zwei Personen von denselben Stammältern abstammen, ob eine Person Ehegatte eines Verwandten ist und ob die Ehe besteht, sind Tatsachen der Eingabe ohne Voreinstellung. (2) „Besteht die Ehe“ meint die vermittelnde Ehe; ob das Gesetz ausnahmsweise ein Fortbestehen anordnet (RS0116994), ist Eingabe. (3) „In der Regel“ in § 42 heißt hier: ohne Abweichung durch Gesetz oder Vertrag.

## Nicht modelliert

* § 40: Der Begriff der „Familie“ als Verband (Satz 1) ist nur zitiert; Stiefverhältnis und Angehörigenbegriffe anderer Gesetze (RS0124550, RS0120546, RS0087918).
* § 42: Die Auslegung vertraglicher Klauseln mit den Wörtern „Eltern“ oder „Kinder“ (RS0009306), Pflegekinder (RS0009310).
* § 40 und § 42: Keine Rechtsprechung zur Abstammung ohne gemeinsamen Stammelternteil, zur Adoption (siehe die Adoptionsmodule) und zur Verwandtschaft nach der Reform 2013 gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 42 ABGB, OGH RS0116994, RS0124550, RS0087918 | `verwandt40_gdw`, `schwaegerschaft40_entstehung`, `lesarten_schwaegerschaft_weichen_nur_ab`, `grad_unerheblich`

namespace AustrianLawLean.ABGB.Verwandtschaft

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verwandtschaft und Schwägerschaft (§ 40 ABGB) -/

/-- Die Verbindung zwischen zwei Personen A und B (§ 40). Keine Voreinstellungen. -/
structure Verbindung40 where
  /-- A und B stammen von denselben Stammältern ab (Verwandtschaft). -/
  gemeinsameStammaeltern : Bool
  /-- A ist Ehegatte eines Verwandten von B (oder umgekehrt). -/
  ehegatteEinesVerwandten : Bool
  /-- Die Ehe, die diese Verbindung vermittelt, besteht. -/
  vermittelndeEheBesteht : Bool
  /-- Das Gesetz ordnet ausnahmsweise an, dass die Schwägerschaft nach Auflösung der Ehe fortbesteht (RS0116994). -/
  gesetzOrdnetFortbestandAn : Bool
  deriving DecidableEq, Repr

/-- § 40 Satz 2: Die Verbindung zwischen Personen, die von denselben Stammältern abstammen, wird Verwandtschaft genannt. -/
def Verbindung40.istVerwandt40 (v : Verbindung40) : Bool := v.gemeinsameStammaeltern

/-- Wie die Schwägerschaft (§ 40 Satz 2 Halbsatz 2) gelesen wird (siehe Spannungen). -/
inductive LesartSchwaegerschaft where
  /-- Wortlaut: Er sagt, wie die Schwägerschaft entsteht, nicht, ob und wann sie endet. -/
  | wortlaut
  /-- Rechtsprechung (RS0116994): Sie erlischt mit der Auflösung der Ehe, sofern das Gesetz nicht anderes anordnet. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 40 Satz 2: Die Verbindung zwischen einem Ehegatten und den Verwandten des anderen Ehegatten wird Schwägerschaft genannt. `ja`: Schwägerschaft
    besteht, `nein`: besteht nicht, `offen`: Der Wortlaut sagt zum Ende der Schwägerschaft nichts. -/
def Verbindung40.schwaegerschaft (l : LesartSchwaegerschaft) (v : Verbindung40) : Wertung :=
  if !v.ehegatteEinesVerwandten then nein
  else if v.vermittelndeEheBesteht then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => ofBool v.gesetzOrdnetFortbestandAn

/-- **Befund (§ 40):** Verwandt sind genau die Personen mit gemeinsamen Stammältern. -/
theorem verwandt40_gdw (v : Verbindung40) : v.istVerwandt40 = true ↔ v.gemeinsameStammaeltern = true := Iff.rfl

/-- **Befund (§ 40):** Solange die vermittelnde Ehe besteht, entsteht die Schwägerschaft zwischen dem Ehegatten und den Verwandten des anderen Ehegatten, in
    beiden Lesarten. -/
theorem schwaegerschaft40_entstehung (l : LesartSchwaegerschaft) (g : Bool) :
    (Verbindung40.mk false true true g).schwaegerschaft l = ja := by
  cases l <;> rfl

/-- **Befund (§ 40):** Wer nicht Ehegatte eines Verwandten ist, ist nicht verschwägert; die Ehegatten selbst werden durch die Ehe nicht verwandt. -/
theorem ehegatten_nicht_aus_ehe_verwandt (l : LesartSchwaegerschaft) (b g : Bool) :
    (Verbindung40.mk false false b g).schwaegerschaft l = nein ∧ (Verbindung40.mk false true b g).istVerwandt40 = false := by
  cases l <;> cases b <;> cases g <;> exact ⟨rfl, rfl⟩

/-- **Befund (Lesarten zu § 40):** Die Lesarten weichen nur ab, wenn eine Ehegattenverbindung besteht und die vermittelnde Ehe aufgelöst ist. -/
theorem lesarten_schwaegerschaft_weichen_nur_ab (v : Verbindung40)
    (h : v.schwaegerschaft .wortlaut ≠ v.schwaegerschaft .rechtsprechung) :
    v.ehegatteEinesVerwandten = true ∧ v.vermittelndeEheBesteht = false := by
  obtain ⟨a, b, c, d⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [Verbindung40.schwaegerschaft]

/-- Beispiele (alle Ausgänge): Bestehende Ehe, aufgelöste Ehe in beiden Lesarten, gesetzlich angeordneter Fortbestand, keine Ehegattenverbindung. -/
theorem schwaegerschaft_beispiele :
    (Verbindung40.mk false true true false).schwaegerschaft .rechtsprechung = ja ∧
    (Verbindung40.mk false true false false).schwaegerschaft .wortlaut = offen ∧
    (Verbindung40.mk false true false false).schwaegerschaft .rechtsprechung = nein ∧
    (Verbindung40.mk false true false true).schwaegerschaft .rechtsprechung = ja ∧
    (Verbindung40.mk true false true false).schwaegerschaft .wortlaut = nein := by
  decide

/-! ## Eltern und Kinder im Sinn des Gesetzes (§ 42 ABGB) -/

/-- Die Linie der Verwandtschaft zu einer Person. -/
inductive Linie where
  /-- Verwandte in der aufsteigenden Linie. -/
  | aufsteigend
  /-- Verwandte in der absteigenden Linie. -/
  | absteigend
  /-- Verwandte in der Seitenlinie. -/
  | seitenlinie
  deriving DecidableEq, Repr

/-- § 42: Unter dem Namen Eltern werden in der Regel ohne Unterschied des Grades alle Verwandten in der aufsteigenden Linie begriffen. -/
def sindEltern42 (l : Linie) (_grad : Nat) : Bool := decide (l = .aufsteigend)

/-- § 42: Unter dem Namen Kinder werden alle Verwandten in der absteigenden Linie begriffen. -/
def sindKinder42 (l : Linie) (_grad : Nat) : Bool := decide (l = .absteigend)

/-- **Befund (§ 42):** Eltern sind genau die Verwandten in der aufsteigenden Linie. -/
theorem sindEltern42_gdw (l : Linie) (g : Nat) : sindEltern42 l g = true ↔ l = .aufsteigend := by
  simp [sindEltern42]

/-- **Befund (§ 42):** Kinder sind genau die Verwandten in der absteigenden Linie. -/
theorem sindKinder42_gdw (l : Linie) (g : Nat) : sindKinder42 l g = true ↔ l = .absteigend := by
  simp [sindKinder42]

/-- **Befund (§ 42 „ohne Unterschied des Grades“):** Der Grad ändert nichts. -/
theorem grad_unerheblich (l : Linie) (g g' : Nat) :
    sindEltern42 l g = sindEltern42 l g' ∧ sindKinder42 l g = sindKinder42 l g' := ⟨rfl, rfl⟩

/-- **Befund (§ 42):** Seitenverwandte sind weder Eltern noch Kinder im Sinn des § 42. -/
theorem seitenverwandte_weder_noch (g : Nat) :
    sindEltern42 .seitenlinie g = false ∧ sindKinder42 .seitenlinie g = false := by
  simp [sindEltern42, sindKinder42]

/-- Beispiele (Nicht-Leerheit): Großeltern (Grad 2) sind „Eltern“, Enkel (Grad 2) sind „Kinder“, Geschwister sind keines von beiden. -/
theorem eltern_kinder_beispiele :
    sindEltern42 .aufsteigend 2 = true ∧ sindKinder42 .absteigend 2 = true ∧
    sindEltern42 .seitenlinie 2 = false ∧ sindKinder42 .aufsteigend 1 = false := by
  decide

end AustrianLawLean.ABGB.Verwandtschaft
