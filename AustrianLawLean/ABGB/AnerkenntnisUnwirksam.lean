import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsunwirksamerklärung des Vaterschaftsanerkenntnisses und nicht-medizinisch unterstützte Fortpflanzung (§§ 154, 154a ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 154 (`NOR40258358`), § 154a (`NOR40258360`). Der Antrag auf Feststellung der Nichtabstammung vom Ehemann der Mutter (§§ 151 bis 153) steht in `AbstammungNichtabstammung`; das Anerkenntnis selbst (§ 147) und die medizinisch unterstützte Fortpflanzung (FMedG) sind nicht Teil dieses Moduls.

Zitate:
* **§ 154 Abs 1 Z 1 ABGB:** „Das Gericht hat das Anerkenntnis für rechtsunwirksam zu erklären 1. von Amts wegen, wenn a) das Anerkenntnis oder – im Fall des § 147 Abs. 2 – die Zustimmung des Kindes oder die Bezeichnung des Anerkennenden als Vater durch die Mutter nicht den Formvorschriften entspricht oder b) der Anerkennende oder – im Fall des § 147 Abs. 2 – die Mutter oder das Kind nicht entscheidungsfähig war oder der gesetzliche Vertreter des Kindes nicht zugestimmt hat, es sei denn, dass der Mangel der gesetzlichen Vertretung nachträglich behoben wurde oder dass der Anerkennende nach Erreichen der Entscheidungsfähigkeit sein Anerkenntnis gebilligt hat;“
* **§ 154 Abs 1 Z 2 ABGB:** „2. aufgrund eines Widerspruchs, es sei denn, es ist erwiesen, dass das Kind vom Anerkennenden abstammt oder – wenn das Kind mit dem Samen eines Dritten gezeugt wurde – dass der Anerkennende dem zugestimmt hat, im Fall einer medizinisch unterstützten Fortpflanzung in Form eines Notariatsakts;“
* **§ 154 Abs 1 Z 3 ABGB:** „3. auf Antrag des Anerkennenden, wenn er beweist, a. dass sein Anerkenntnis durch List, ungerechte und gegründete Furcht oder Irrtum darüber veranlasst worden ist, dass das Kind von ihm abstammt oder dass an der Mutter eine medizinisch unterstützte Fortpflanzung mit seinem Samen oder eine (nicht-)medizinisch unterstützte Fortpflanzung mit seiner Zustimmung mit dem Samen eines Dritten vorgenommen wurde oder b) dass das Kind nicht von ihm abstammt und er erst nachträglich von Umständen Kenntnis erlangt hat, die für die Nichtabstammung des Kindes sprechen.“
* **§ 154 Abs 2 ABGB:** „Der Antrag nach Abs. 1 Z 3 kann längstens bis zum Ablauf von zwei Jahren nach Entdeckung der Täuschung, des Irrtums oder der genannten Umstände oder nach Wegfall der Zwangslage erhoben werden. Die Frist beginnt frühestens mit der Geburt des Kindes.“
* **§ 154a Abs 1 ABGB:** „Eine nicht-medizinisch unterstützte Fortpflanzung ist die Anwendung von nicht von § 1 Abs. 2 FMedG, BGBl. Nr. 275/1992, erfassten Methoden zur Herbeiführung einer Schwangerschaft mit dem Samen einer dritten Person, die ihren Samen wissentlich zu diesem Zweck überlässt.“
* **§ 154a Abs 2 ABGB:** „Es ist ratsam, aber nicht zwingend notwendig, dass die Mutter und die zustimmende Person die Identität des Samenspenders kennen und dass sie diese oder Informationen zur Identifizierbarkeit schriftlich festhalten.“
* **§ 154a Abs 3 ABGB:** „Die § 16 und § 22 Abs. 1 Z 4 und Abs. 2 Z 1 sowie § 25 FMedG sind auf jede nicht-medizinisch unterstützte Fortpflanzung sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §154"` (157 Treffer) und `"ABGB §154a"` (20 Treffer); je die ersten zehn gelesen. Die meisten Treffer betreffen die gleichnumerierten Paragraphen der früheren Fassung (Genehmigung durch das Pflegschaftsgericht, Vertretung des Kindes); sie sind nicht verwertet. Nicht abgefragt: VwGH, VfGH.
* **OGH RS0124234** (2Ob182/08s, `ECLI:AT:OGH0002:2008:RS0124234`; die Normenzeile nennt § 154 Abs 1 Z 3 lit b idF KindNamRÄG 2013, der Text zählt § 164 der Fassung vor 2013): »Die nachträglich eingetretene Änderung des Kenntnisstands des Antragstellers über die gegen seine Vaterschaft sprechenden Umstände ist anders als in Ehelichkeitsbestreitungsfällen nicht nur für die Auslösung der materiell-rechtlichen Ausschlussfrist für die Antragstellung (früher: Klage) von Bedeutung, sondern tatbestandsmäßige Voraussetzung für die Anwendung des § 164 Abs 1 Z 3 lit b ABGB idF FamErbRÄG 2004«. Das Modell führt das „nachträglich“ der Z 3 lit b als Voraussetzung (`antrag_braucht_nachtraegliche_kenntnis`).
* Zu § 154a: keine einschlägige Rechtsprechung gefunden (die gelesenen Treffer betreffen die frühere Vertretung des Kindes und das Zuvorkommen im Verfahren).

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Lesart führt:**
* § 154 Abs 1 Z 1 lit b nennt zwei Mängel (fehlende Entscheidungsfähigkeit; fehlende Zustimmung des gesetzlichen Vertreters des Kindes) und zwei Ausnahmen („es sei denn, dass der Mangel der gesetzlichen Vertretung nachträglich behoben wurde oder dass der Anerkennende nach Erreichen der Entscheidungsfähigkeit sein Anerkenntnis gebilligt hat“). Die Ausnahmen lassen sich den Mängeln zuordnen (Behebung des Vertretungsmangels zum Vertretungsmangel, Billigung zur Entscheidungsunfähigkeit) oder auf beide Mängel beziehen. Das Modell führt beide Lesarten (`Lesart154`), sie weichen nur ab, wenn eine der Ausnahmen vorliegt und der andere Mangel allein besteht (`lesarten_weichen_nur_ab`, `zugeordnet_strenger_wortlaut`).
* § 154 Abs 1 Z 2 lässt den Widerspruch scheitern, wenn „erwiesen“ ist, dass das Kind vom Anerkennenden abstammt oder dass er der Zeugung mit fremdem Samen zugestimmt hat; wer die Beweislast trägt und welcher Beweismaßstab gilt, sagt der Wortlaut nicht. Das Modell führt den Beweis als Tatsache („erwiesen“).
* § 154 Abs 2: Die Frist läuft „nach Entdeckung der Täuschung, des Irrtums oder der genannten Umstände oder nach Wegfall der Zwangslage“; der Wortlaut sagt nicht, welcher Zeitpunkt maßgeblich ist, wenn mehrere zusammentreffen. Das Modell nimmt den Zeitpunkt als Eingabe des Aufrufers.
* § 154a Abs 2 nennt Ratschläge, keine Voraussetzungen („ratsam, aber nicht zwingend notwendig“); das Modell verlangt weder Kenntnis der Identität des Spenders noch schriftliche Festhaltung.

## Befunde

* **§ 154 Abs 1 Z 1: Von Amts wegen ist das Anerkenntnis für rechtsunwirksam zu erklären, wenn die Form verletzt ist oder Entscheidungsfähigkeit oder Zustimmung des gesetzlichen Vertreters fehlen und keine der Ausnahmen greift (`von_amts_wegen_form`, `von_amts_wegen_ohne_mangel_nie`, `lesarten_weichen_nur_ab`).**
* **§ 154 Abs 1 Z 2: Ein Widerspruch führt zur Rechtsunwirksamerklärung, außer es ist erwiesen, dass das Kind abstammt oder dass der Anerkennende der Zeugung mit fremdem Samen zugestimmt hat, bei medizinisch unterstützter Fortpflanzung nur in Form eines Notariatsakts (`widerspruch_gdw`, `widerspruch_notariatsakt`).**
* **§ 154 Abs 1 Z 3 und Abs 2: Der Anerkennende hat die Täuschung (lit a) oder die Nichtabstammung samt nachträglicher Kenntnis (lit b) zu beweisen und innerhalb von zwei Jahren nach Entdeckung, frühestens ab der Geburt, zu beantragen (`antrag_grenze`, `antrag_braucht_nachtraegliche_kenntnis`, `antrag_beginnt_nicht_vor_geburt`).**
* **§ 154a Abs 1: Nicht-medizinisch unterstützt ist die Fortpflanzung mit Samen einer dritten Person, die ihn wissentlich zu diesem Zweck überlässt, mit Methoden außerhalb des § 1 Abs 2 FMedG (`nicht_medizinisch_gdw`).**

**Annahmen:** (1) Alle Tatsachen (Form, Entscheidungsfähigkeit, Zustimmung, Widerspruch, Beweis, Zeitpunkte) sind Eingaben; was „erwiesen“ ist, entscheidet der Aufrufer. (2) Die Frist des Abs 2 endet am gleichen Kalendertag zwei Jahre nach dem Beginn (`Grundlagen.Datum.plusJahre`, Klemmregel für den 29. Februar), ohne Verschiebung bei Samstag, Sonntag und Feiertag. (3) Ein Antrag ohne Entdeckung des Anlasses hat keinen Fristbeginn: Wer ohne Entdeckung beantragt, ist nicht verspätet (die Beweisvoraussetzung nach Z 3 bleibt).

## Nicht modelliert

* Das Verfahren (AußStrG), die Wirkung der Rechtsunwirksamerklärung (rückwirkend oder nicht), das Anerkenntnis selbst (§ 147: Form, Zustimmung des Kindes) und die Fälle des § 147 Abs 2.
* Wer „List, ungerechte und gegründete Furcht oder Irrtum“ bewiesen hat (§ 154 Abs 1 Z 3 lit a); das Modell nimmt den Beweis als Tatsache.
* § 154a Abs 3: die Verweise auf §§ 16, 22 und 25 FMedG (Aufklärung, Strafbestimmungen) sind nicht übernommen; das FMedG steht in `FMedG/Zulaessigkeit.lean`, `FMedG/Spende.lean` und `FMedG/Verfahren.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154, 154a ABGB, OGH RS0124234 | `antrag_grenze`, `widerspruch_gdw`, `entscheidungsunfaehig_ohne_ausnahme`, `lesarten_weichen_nur_ab`, `unwirksam_gdw`

namespace AustrianLawLean.ABGB.AnerkenntnisUnwirksam

open AustrianLawLean.Grundlagen

/-- Wie die Ausnahmen des § 154 Abs 1 Z 1 lit b den beiden Mängeln zugeordnet werden (siehe Spannungen). -/
inductive Lesart154 where
  /-- Beide Ausnahmen gelten für beide Mängel (wörtlich: ein „es sei denn“ für den ganzen Satz). -/
  | beideFuerBeide
  /-- Die Behebung gilt für den Vertretungsmangel, die Billigung für die Entscheidungsunfähigkeit. -/
  | zugeordnet
  deriving DecidableEq, Repr

/-- § 154 Abs 1 Z 1 lit a und lit b: Von Amts wegen ist das Anerkenntnis für rechtsunwirksam zu erklären, wenn die Form
    verletzt ist (lit a) oder (lit b) der Anerkennende nicht entscheidungsfähig war oder die Zustimmung des gesetzlichen Vertreters
    fehlt und nicht die Ausnahme greift. `behoben`: Der Mangel der gesetzlichen Vertretung wurde nachträglich behoben;
    `gebilligt`: Der Anerkennende hat nach Erreichen der Entscheidungsfähigkeit gebilligt. -/
def vonAmtsWegen (l : Lesart154) (formVerletzt nichtEntscheidungsfaehig zustimmungFehlt behoben gebilligt : Bool) : Bool :=
  formVerletzt ||
    match l with
    | .beideFuerBeide => (nichtEntscheidungsfaehig || zustimmungFehlt) && !(behoben || gebilligt)
    | .zugeordnet => (nichtEntscheidungsfaehig && !gebilligt) || (zustimmungFehlt && !behoben)

/-- § 154 Abs 1 Z 2: Aufgrund eines Widerspruchs ist das Anerkenntnis für rechtsunwirksam zu erklären, es sei denn, es ist erwiesen,
    dass das Kind vom Anerkennenden abstammt, oder dass er (bei Zeugung mit fremdem Samen) zugestimmt hat, bei medizinisch
    unterstützter Fortpflanzung in Form eines Notariatsakts. -/
def widerspruchFuehrtZurUnwirksamkeit (widerspruch abstammungErwiesen mitSamenDritten zugestimmt medizinisch notariatsakt : Bool) :
    Bool :=
  widerspruch && !(abstammungErwiesen || (mitSamenDritten && zugestimmt && (!medizinisch || notariatsakt)))

/-- § 154 Abs 2 Satz 1 und 2: Der Beginn der Frist ist die Entdeckung, frühestens die Geburt; das Ende liegt zwei Jahre danach. -/
def fristende (entdeckung geburt : Datum) : Datum :=
  (if entdeckung.lt geburt then geburt else entdeckung).plusJahre 2

/-- § 154 Abs 1 Z 3 und Abs 2: Antrag des Anerkennenden. `taeuschung`: er beweist lit a (List, Furcht oder Irrtum);
    `nichtAbstammung`: er beweist, dass das Kind nicht von ihm abstammt (lit b); `nachtraeglicheKenntnis`: er hat von den Umständen erst
    nachträglich Kenntnis erlangt (lit b); `entdeckung`: Zeitpunkt der Entdeckung (oder des Wegfalls der Zwangslage), `none`, wenn sie
    noch nicht stattgefunden hat. -/
def antragZulaessig (taeuschung nichtAbstammung nachtraeglicheKenntnis : Bool) (entdeckung : Option Datum) (geburt antrag : Datum) :
    Bool :=
  (taeuschung || (nichtAbstammung && nachtraeglicheKenntnis)) &&
    match entdeckung with
    | none => true
    | some e => antrag.le (fristende e geburt)

/-- Das Anerkenntnis ist für rechtsunwirksam zu erklären, wenn einer der drei Gründe des § 154 Abs 1 vorliegt. -/
def unwirksamZuErklaeren (vonAmtsWegen widerspruch antrag : Bool) : Bool := vonAmtsWegen || widerspruch || antrag

/-- § 154a Abs 1: Nicht-medizinisch unterstützt ist die Fortpflanzung, wenn die Methode nicht unter § 1 Abs 2 FMedG fällt und der
    Samen einer dritten Person stammt, die ihn wissentlich zu diesem Zweck überlässt. -/
def nichtMedizinischUnterstuetzt (methodeNachFMedG samenDritterUeberlassen wissentlich : Bool) : Bool :=
  !methodeNachFMedG && samenDritterUeberlassen && wissentlich

/-- **Befund (§ 154 Abs 1 Z 1 lit a):** Eine Formverletzung führt in beiden Lesarten zur Rechtsunwirksamerklärung, auch wenn
    sonst nichts fehlt. -/
theorem von_amts_wegen_form (l : Lesart154) (a b c d : Bool) : vonAmtsWegen l true a b c d = true := by
  simp [vonAmtsWegen]

/-- **Befund (§ 154 Abs 1 Z 1):** Ohne Formverletzung und ohne Mangel an Entscheidungsfähigkeit oder Zustimmung gibt es keinen Grund
    von Amts wegen, in beiden Lesarten. -/
theorem von_amts_wegen_ohne_mangel_nie (l : Lesart154) (a b : Bool) : vonAmtsWegen l false false false a b = false := by
  cases l <;> simp [vonAmtsWegen]

/-- **Befund (lit b):** Fehlt die Entscheidungsfähigkeit und liegt keine Ausnahme vor, ist das Anerkenntnis in beiden Lesarten von Amts
    wegen für rechtsunwirksam zu erklären. -/
theorem entscheidungsunfaehig_ohne_ausnahme (l : Lesart154) (z : Bool) :
    vonAmtsWegen l false true z false false = true := by
  cases l <;> simp [vonAmtsWegen]

/-- **Befund (Lesarten zu lit b):** Die beiden Lesarten weichen nur ab, wenn kein Formmangel vorliegt, ein Mangel besteht und mindestens
    eine der Ausnahmen gegeben ist. -/
theorem lesarten_weichen_nur_ab (f e z b g : Bool)
    (h : vonAmtsWegen .beideFuerBeide f e z b g ≠ vonAmtsWegen .zugeordnet f e z b g) :
    f = false ∧ (e = true ∨ z = true) ∧ (b = true ∨ g = true) := by
  revert f e z b g; decide

/-- **Befund (Lesarten zu lit b):** Die zugeordnete Lesart ist nie milder: Was nach der Lesart „beide für beide“ rechtsunwirksam ist, ist es auch nach
    der zugeordneten. -/
theorem zugeordnet_strenger_wortlaut (f e z b g : Bool) (h : vonAmtsWegen .beideFuerBeide f e z b g = true) :
    vonAmtsWegen .zugeordnet f e z b g = true := by
  revert f e z b g; decide

/-- **Befund (Beispiele zu den Lesarten):** Fehlt nur die Entscheidungsfähigkeit und wurde der Vertretungsmangel behoben, gilt das Anerkenntnis
    nach der Lesart „beide für beide“ als geheilt, nach der zugeordneten nicht; umgekehrt bei der Billigung ohne Vertretungsmangel. -/
theorem lesarten_beispiele :
    vonAmtsWegen .beideFuerBeide false true false true false = false ∧
    vonAmtsWegen .zugeordnet false true false true false = true ∧
    vonAmtsWegen .beideFuerBeide false false true false true = false ∧
    vonAmtsWegen .zugeordnet false false true false true = true := by
  decide

/-- **Befund (§ 154 Abs 1 Z 2):** Ein Widerspruch führt genau dann zur Rechtsunwirksamerklärung, wenn weder erwiesen ist, dass das Kind
    abstammt, noch (bei Zeugung mit fremdem Samen) die formgerechte Zustimmung. -/
theorem widerspruch_gdw (w a s z m n : Bool) :
    widerspruchFuehrtZurUnwirksamkeit w a s z m n = true ↔
      (w = true ∧ a = false ∧ (s = false ∨ z = false ∨ (m = true ∧ n = false))) := by
  revert w a s z m n; decide

/-- **Befund (Z 2, Notariatsakt):** Bei medizinisch unterstützter Fortpflanzung mit fremdem Samen genügt die formlose Zustimmung nicht, bei
    nicht-medizinisch unterstützter genügt sie. -/
theorem widerspruch_notariatsakt :
    widerspruchFuehrtZurUnwirksamkeit true false true true true false = true ∧
    widerspruchFuehrtZurUnwirksamkeit true false true true true true = false ∧
    widerspruchFuehrtZurUnwirksamkeit true false true true false false = false := by
  decide

/-- **Befund (Z 2):** Ohne Widerspruch ist das Anerkenntnis aus diesem Grund nie für rechtsunwirksam zu erklären. -/
theorem ohne_widerspruch_nie (a s z m n : Bool) : widerspruchFuehrtZurUnwirksamkeit false a s z m n = false := by
  simp [widerspruchFuehrtZurUnwirksamkeit]

/-- Beispiel: Geburt am 1. 3. 2020, Entdeckung am 1. 5. 2021. -/
def geburtBsp : Datum := ⟨2020, 3, 1⟩

/-- **Befund (Abs 2, Grenzfall beidseitig):** Der Antrag am letzten Tag der Frist (1. 5. 2023) ist zulässig, am Tag danach nicht. -/
theorem antrag_grenze :
    antragZulaessig true false false (some ⟨2021, 5, 1⟩) geburtBsp ⟨2023, 5, 1⟩ = true ∧
    antragZulaessig true false false (some ⟨2021, 5, 1⟩) geburtBsp ⟨2023, 5, 2⟩ = false ∧
    antragZulaessig true false false (some ⟨2021, 5, 1⟩) geburtBsp ⟨2023, 4, 30⟩ = true := by
  decide

/-- **Befund (Abs 2 Satz 2):** Die Frist beginnt frühestens mit der Geburt: Entdeckung vor der Geburt (1. 1. 2020) heißt Fristende am
    1. 3. 2022, nicht am 1. 1. 2022. -/
theorem antrag_beginnt_nicht_vor_geburt :
    antragZulaessig true false false (some ⟨2020, 1, 1⟩) geburtBsp ⟨2022, 3, 1⟩ = true ∧
    antragZulaessig true false false (some ⟨2020, 1, 1⟩) geburtBsp ⟨2022, 3, 2⟩ = false := by
  decide

/-- **Befund (Z 3 lit b, RS0124234):** Wer nur die Nichtabstammung beweist, aber nicht erst nachträglich Kenntnis erlangt hat, hat
    keinen Antrag; mit nachträglicher Kenntnis hat er einen. Die Täuschung (lit a) braucht keine nachträgliche Kenntnis. -/
theorem antrag_braucht_nachtraegliche_kenntnis :
    antragZulaessig false true false none geburtBsp ⟨2021, 1, 1⟩ = false ∧
    antragZulaessig false true true none geburtBsp ⟨2021, 1, 1⟩ = true ∧
    antragZulaessig true false false none geburtBsp ⟨2021, 1, 1⟩ = true ∧
    antragZulaessig false false true none geburtBsp ⟨2021, 1, 1⟩ = false := by
  decide

/-- **Befund (Gesamtsatz):** Das Anerkenntnis ist genau dann für rechtsunwirksam zu erklären, wenn einer der drei Gründe vorliegt. -/
theorem unwirksam_gdw (a w t : Bool) : unwirksamZuErklaeren a w t = true ↔ (a = true ∨ w = true ∨ t = true) := by
  revert a w t; decide

/-- **Befund (§ 154a Abs 1):** Eine Fortpflanzung ist genau dann nicht-medizinisch unterstützt, wenn die Methode nicht unter § 1 Abs 2 FMedG
    fällt und der Samen einer dritten Person wissentlich zu diesem Zweck überlassen wird. -/
theorem nicht_medizinisch_gdw (m s w : Bool) :
    nichtMedizinischUnterstuetzt m s w = true ↔ (m = false ∧ s = true ∧ w = true) := by
  revert m s w; decide

/-- **Beispiele (§ 154a):** Eine Methode nach FMedG ist nicht „nicht-medizinisch“; ohne Wissentlichkeit ebenfalls nicht. -/
example :
    nichtMedizinischUnterstuetzt false true true = true ∧ nichtMedizinischUnterstuetzt true true true = false ∧
    nichtMedizinischUnterstuetzt false true false = false ∧ nichtMedizinischUnterstuetzt false false true = false := by
  decide

end AustrianLawLean.ABGB.AnerkenntnisUnwirksam
