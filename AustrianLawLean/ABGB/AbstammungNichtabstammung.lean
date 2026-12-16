import AustrianLawLean.Grundlagen.Datum

/-!
# Feststellung der Nichtabstammung vom Ehemann der Mutter: Antrag, Zustimmung zur Fortpflanzung, Frist (§§ 151 bis 153 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 151 (`NOR40146738`), § 152 (`NOR40146739`), § 152a (`NOR40258359`), § 153 (`NOR40192982`). Das Anerkenntnis der Vaterschaft (§ 154) steht in `AnerkenntnisUnwirksam`; die Begründung der Abstammung (§§ 144 bis 150) ist nicht Teil dieses Moduls.

Zitate:
* **§ 151 Abs 1 ABGB:** „Stammt ein Kind, das während der Ehe der Mutter oder vor Ablauf von 300 Tagen nach dem Tod des Ehemanns der Mutter geboren worden ist, nicht von diesem ab, so hat das Gericht dies auf Antrag festzustellen.“
* **§ 151 Abs 2 ABGB:** „Der Antrag kann vom Kind gegen den Mann und von diesem gegen das Kind gestellt werden.“
* **§ 152 ABGB:** „Hat der Ehemann der Mutter einer medizinisch unterstützten Fortpflanzung mit dem Samen eines Dritten in Form eines Notariatsakts zugestimmt, so kann nicht die Feststellung begehrt werden, dass das mit dem Samen des Dritten gezeugte Kind nicht vom Ehemann der Mutter abstammt.“
* **§ 152a ABGB:** „Hat die Person, die mit der Mutter zu den in § 144 Abs. 1 und 2 angegebenen Zeitpunkten verheiratet ist oder in eingetragener Partnerschaft lebt, einer nicht-medizinisch unterstützten Fortpflanzung mit dem Samen einer dritten Person zugestimmt, so kann nicht die Feststellung begehrt werden, dass das mit dem Samen des Dritten gezeugte Kind nicht von ihr abstammt.“
* **§ 153 Abs 1 ABGB:** „Ein Antrag auf Feststellung, dass das Kind nicht vom Ehemann der Mutter abstammt, kann binnen zwei Jahren ab Kenntnis der hiefür sprechenden Umstände gestellt werden. Diese Frist beginnt frühestens mit der Geburt des Kindes, im Fall einer Änderung der Abstammung frühestens mit der Wirksamkeit der Änderung. Ein Antrag ist nicht zulässig, solange die Abstammung des Kindes von einem anderen Mann feststeht.“
* **§ 153 Abs 2 ABGB:** „Der Lauf der Frist ist gehemmt, solange die antragsberechtigte Person minderjährig oder nicht entscheidungsfähig ist oder innerhalb des letzten Jahres der Frist durch ein unvorhergesehenes oder unabwendbares Ereignis an der Antragstellung gehindert ist.“
* **§ 153 Abs 3 ABGB:** „Später als 30 Jahre nach der Geburt des Kindes oder nach einer Änderung der Abstammung kann nur das Kind die Feststellung der Nichtabstammung begehren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §151"` (33 Treffer), `"ABGB §152"` (12), `"ABGB §152a"` (0), `"ABGB §153"` (10); je die ersten zehn gelesen. Die meisten Treffer zu §§ 151 bis 153 sind Rechtssätze zu den alten Paragraphen gleicher Nummer (Geschäftsfähigkeit Minderjähriger, Deliktsfähigkeit, Dienstverträge) und betreffen die geltende Fassung nicht; sie sind nicht verwertet. Nicht abgefragt: VwGH, VfGH.
* **OGH RS0142696** (2Ob97/25s, 18. 9. 2025, `ECLI:AT:OGH0002:2025:RS0142696`, § 153 Abs 1): »Ein Antrag auf Feststellung der Nichtabstammung vom Ehemann der Mutter kann schon vor Beginn der Frist des § 153 Abs 1 ABGB gestellt werden. Für die Schlüssigkeit des Antrags reicht das Vorbringen aus, die rechtlich gegebene Vaterschaft entspreche nicht den wahren (biologischen) Verhältnissen.«
* **OGH RS0130937** (1Ob75/16k, 30. 8. 2016, `ECLI:AT:OGH0002:2016:RS0130937`, §§ 151 ff): ‚Ist der Ehemann der Mutter verstorben, kann bis zur Einantwortung ein Antrag auf Feststellung der Nichtabstammung vom Ehemann der Mutter gemäß §§ 151 ff ABGB (neu) nur vom ruhenden Nachlass als Gesamtrechtsnachfolger des verstorbenen Mannes, dessen Vaterschaft vermutet wird, gegen das Kind oder von diesem gegen den Nachlass des Mannes gestellt werden.‘ Das Modell nimmt in diesem Fall „den Mann“ als den Nachlass; die Vertretung durch den Verlassenschaftskurator (zweiter Satz des Rechtssatzes) ist nicht modelliert.
* **OGH RS0128912** (8Ob49/13h, `ECLI:AT:OGH0002:2013:RS0128912`, § 151 in der Zählung „nunmehr“): ‚Damit ist aber eine selbständige Beurteilung der ‑ durch Anerkenntnis oder gerichtliche Feststellung begründeten ‑ Abstammung oder Nichtabstammung im Rahmen einer Vorfragenprüfung ausgeschlossen.‘ (Auszug; der Rechtssatz zählt die Paragraphen der früheren Fassung mit „nunmehr“-Klammern um.) Die Nichtabstammung wird also nur im Verfahren nach §§ 151 ff festgestellt; das Modell führt das als Eingabe (die Abstammung von einem anderen Mann steht fest) und als Frist, nicht als eigenen Satz.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Annahme führt:**
* § 151 Abs 1 nennt Kinder, die „während der Ehe der Mutter“ oder „vor Ablauf von 300 Tagen nach dem Tod des Ehemanns der Mutter“ geboren wurden; wie die 300 Tage gezählt werden (Tag des Todes, Tag der Geburt), sagt der Wortlaut nicht. Das Modell führt es als Tatsache (Feld für die Geburt vor Ablauf der 300 Tage), ohne zu zählen.
* § 152 verlangt die Zustimmung „in Form eines Notariatsakts“, § 152a nennt keine Form. Das Modell folgt dem Wortlaut: Eine formlose Zustimmung genügt bei nicht-medizinisch unterstützter Fortpflanzung (§ 152a), nicht bei medizinisch unterstützter (§ 152); das zeigt `zustimmung_form_unterschied`.
* § 153 Abs 1 Satz 2 lässt die Frist „frühestens mit der Geburt“ beginnen. Ob ein Antrag schon vor Fristbeginn gestellt werden kann, sagt der Wortlaut nicht; RS0142696 bejaht es (`antrag_vor_fristbeginn_zulaessig`).
* § 153 Abs 2 spricht von der „gehemmten“ Frist, aber nicht davon, wie lange die Hemmung die Frist verlängert. Das Modell addiert die gehemmten Tage zum Fristende (Eingabe des Aufrufers); eine genauere Berechnung (Hemmung nur im letzten Jahr, Minderjährigkeit und Entscheidungsunfähigkeit des Antragsberechtigten) ist nicht modelliert.
* § 153 Abs 3 beschränkt die Antragsberechtigung nach 30 Jahren auf das Kind; nach der Geburt „oder nach einer Änderung der Abstammung“ zählt das Modell vom jüngeren der beiden Ereignisse.

## Befunde

* **§ 151: Antrag nur für Kinder aus der Ehe oder innerhalb der 300 Tage nach dem Tod; antragsberechtigt sind das Kind (gegen den Mann) und der Mann (gegen das Kind) (`pruefen_zulaessig_gdw`).**
* **§§ 152, 152a: Die Zustimmung zur Fortpflanzung mit fremdem Samen schließt den Antrag aus, bei medizinisch unterstützter Fortpflanzung nur in Form eines Notariatsakts, bei nicht-medizinisch unterstützter formlos (`zustimmung_schliesst_antrag_aus`, `zustimmung_form_unterschied`).**
* **§ 153 Abs 1: Der Antrag ist binnen zwei Jahren ab Kenntnis zu stellen (Ende am gleichen Kalendertag zwei Jahre später), nie vor der Geburt gerechnet; steht die Abstammung von einem anderen Mann fest, ist der Antrag nicht zulässig (`frist_zwei_jahre_grenze`, `anderer_mann_schliesst_aus`, `frist_beginnt_nicht_vor_geburt`).**
* **§ 153 Abs 3: Nach 30 Jahren nur noch das Kind (`nach_30_jahren_nur_kind`, `nach_30_jahren_kind_nicht_gefristet`).**

**Annahmen:** (1) Das Fristende nach „zwei Jahren“ ist der gleiche Kalendertag zwei Jahre nach dem Beginn (Klemmregel für den 29. Februar, `Grundlagen.Datum.plusJahre`), ohne Verschiebung bei Samstag, Sonntag und Feiertag. (2) Die Tatsachen (Geburt während der Ehe, Zustimmung, Form, Fortpflanzungsart, Abstammung von anderem Mann) sind Eingaben; die Rechtsfrage, ob die Person nach § 152a die in § 144 Abs 1 und 2 genannte ist, beantwortet der Aufrufer. (3) Ob das Kind tatsächlich nicht vom Mann abstammt, prüft das Modell nicht: Es sagt nur, ob der Antrag nach diesen Vorschriften zulässig ist.

## Nicht modelliert

* Die Begründung der Abstammung (§§ 144 bis 150), das Verfahren (AußStrG), die Feststellung selbst und ihre Wirkungen; der Verlassenschaftskurator (RS0130937).
* Die Hemmung im Einzelnen (Minderjährigkeit, Entscheidungsunfähigkeit, Ereignis im letzten Jahr, § 153 Abs 2); die Zählung der 300 Tage (§ 151 Abs 1).
* § 152a: ob die zustimmende Person zu den Zeitpunkten des § 144 Abs 1 und 2 mit der Mutter verheiratet war oder in eingetragener Partnerschaft lebte.
* Die Definition der nicht-medizinisch unterstützten Fortpflanzung (§ 154a) steht in `AnerkenntnisUnwirksam`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 151, 152, 152a, 153 ABGB, OGH RS0142696, RS0130937, RS0128912 | `frist_zwei_jahre_grenze`, `hemmung_verlaengert_frist`, `anderer_mann_schliesst_aus`, `nach_30_jahren_nur_kind`, `zustimmung_schliesst_antrag_aus`

namespace AustrianLawLean.ABGB.AbstammungNichtabstammung

open AustrianLawLean.Grundlagen

/-- Wer den Antrag nach § 151 Abs 2 stellt. -/
inductive Antragsteller where
  /-- Das Kind (gegen den Mann). -/
  | kind
  /-- Der Mann (gegen das Kind). -/
  | mann
  /-- Eine andere Person (nicht antragsberechtigt). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Lage eines Antrags auf Feststellung der Nichtabstammung (§§ 151 bis 153). Keine Voreinstellungen. -/
structure Lage where
  /-- § 151 Abs 1: Das Kind wurde während der Ehe der Mutter geboren. -/
  geborenWaehrendEhe : Bool
  /-- § 151 Abs 1: Das Kind wurde vor Ablauf von 300 Tagen nach dem Tod des Ehemanns der Mutter geboren. -/
  geborenVorAblauf300Tage : Bool
  /-- § 151 Abs 2: Wer den Antrag stellt. -/
  antragsteller : Antragsteller
  /-- §§ 152, 152a: Das Kind wurde mit dem Samen eines Dritten gezeugt. -/
  mitSamenDritten : Bool
  /-- § 152 und § 152a: Die Fortpflanzung war medizinisch unterstützt (sonst nicht-medizinisch unterstützt). -/
  medizinischUnterstuetzt : Bool
  /-- § 152: Die Zustimmung des Ehemanns erfolgte in Form eines Notariatsakts. -/
  zustimmungNotariatsakt : Bool
  /-- § 152a: Die verheiratete oder verpartnerte Person hat (formlos) zugestimmt. -/
  zustimmungFormfrei : Bool
  /-- § 153 Abs 1 Satz 3: Die Abstammung von einem anderen Mann steht fest. -/
  abstammungVonAnderemMannSteht : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Zeitpunkt der Wirksamkeit einer Änderung der Abstammung, falls es eine gab. -/
  aenderungAbstammung : Option Datum
  /-- Zeitpunkt der Kenntnis der für die Nichtabstammung sprechenden Umstände; `none`: noch keine Kenntnis. -/
  kenntnis : Option Datum
  /-- Zahl der Tage, um die der Fristlauf nach § 153 Abs 2 gehemmt war. -/
  gehemmteTage : Nat
  /-- Tag der Antragstellung. -/
  antrag : Datum

/-- § 153 Abs 3: Ausgangspunkt der 30 Jahre ist die Geburt, bei einer Änderung der Abstammung deren Wirksamkeit
    (das jüngere Ereignis). -/
def Lage.ausgangspunkt (l : Lage) : Datum :=
  match l.aenderungAbstammung with
  | none => l.geburt
  | some a => if l.geburt.lt a then a else l.geburt

/-- § 153 Abs 1 Satz 2: Beginn der Zwei-Jahres-Frist: die Kenntnis, frühestens die Geburt und im Fall einer Änderung der
    Abstammung frühestens deren Wirksamkeit; ohne Kenntnis läuft sie noch nicht (`none`). -/
def Lage.fristbeginn (l : Lage) : Option Datum :=
  match l.kenntnis with
  | none => none
  | some k => if k.lt l.ausgangspunkt then some l.ausgangspunkt else some k

/-- § 153 Abs 1 Satz 1 und Abs 2: Ende der Zwei-Jahres-Frist: zwei Jahre nach Beginn, verlängert um die gehemmten Tage. -/
def Lage.fristende (l : Lage) : Option Datum :=
  l.fristbeginn.map fun b => (b.plusJahre 2).plusTage l.gehemmteTage

/-- § 153 Abs 1: Der Antrag ist rechtzeitig, wenn die Frist nicht läuft (keine Kenntnis) oder er spätestens am Fristende gestellt wird. -/
def Lage.fristgerecht (l : Lage) : Bool :=
  match l.fristende with
  | none => true
  | some e => l.antrag.le e

/-- § 153 Abs 3: Der Antrag wird später als 30 Jahre nach dem Ausgangspunkt gestellt. -/
def Lage.spaeterAls30Jahre (l : Lage) : Bool :=
  (l.ausgangspunkt.plusJahre 30).lt l.antrag

/-- § 152 und § 152a: Die Zustimmung zur Fortpflanzung mit fremdem Samen schließt den Antrag aus. -/
def Lage.zugestimmt (l : Lage) : Bool :=
  l.mitSamenDritten && (if l.medizinischUnterstuetzt then l.zustimmungNotariatsakt else l.zustimmungFormfrei)

/-- Ausgang der Prüfung eines Antrags. -/
inductive Ergebnis where
  /-- Der Antrag ist nach §§ 151 bis 153 zulässig. -/
  | zulaessig
  /-- § 151 Abs 1: Das Kind gehört nicht zu den genannten Kindern. -/
  | keinKindDerEhe
  /-- § 151 Abs 2: Der Antragsteller ist nicht antragsberechtigt. -/
  | nichtAntragsberechtigt
  /-- §§ 152, 152a: Die Zustimmung schließt den Antrag aus. -/
  | zustimmungSchliesstAus
  /-- § 153 Abs 1 Satz 3: Die Abstammung von einem anderen Mann steht fest. -/
  | andererMannSteht
  /-- § 153 Abs 3: Nach 30 Jahren kann nur das Kind den Antrag stellen. -/
  | nurKindNach30Jahren
  /-- § 153 Abs 1: Die Zwei-Jahres-Frist ist abgelaufen. -/
  | fristVersaeumt
  deriving DecidableEq, Repr

/-- §§ 151 bis 153: Prüfung des Antrags auf Feststellung der Nichtabstammung. Die Reihenfolge der Prüfung ändert nur den
    genannten Grund, nicht, ob der Antrag zulässig ist (`pruefen_zulaessig_gdw`). -/
def Lage.pruefen (l : Lage) : Ergebnis :=
  if !(l.geborenWaehrendEhe || l.geborenVorAblauf300Tage) then .keinKindDerEhe
  else if l.antragsteller = .andere then .nichtAntragsberechtigt
  else if l.zugestimmt then .zustimmungSchliesstAus
  else if l.abstammungVonAnderemMannSteht then .andererMannSteht
  else if l.spaeterAls30Jahre && l.antragsteller != .kind then .nurKindNach30Jahren
  else if !l.spaeterAls30Jahre && !l.fristgerecht then .fristVersaeumt
  else .zulaessig

/-- Grundlage der Beispiele: Kind am 1. 3. 2020 während der Ehe geboren, Antrag des Mannes am 1. 3. 2022 nach Kenntnis am
    1. 3. 2021, ohne Zustimmung und ohne anderen Vater. -/
def beispiel : Lage where
  geborenWaehrendEhe := true
  geborenVorAblauf300Tage := false
  antragsteller := .mann
  mitSamenDritten := false
  medizinischUnterstuetzt := false
  zustimmungNotariatsakt := false
  zustimmungFormfrei := false
  abstammungVonAnderemMannSteht := false
  geburt := ⟨2020, 3, 1⟩
  aenderungAbstammung := none
  kenntnis := some ⟨2021, 3, 1⟩
  gehemmteTage := 0
  antrag := ⟨2023, 3, 1⟩

/-- **Befund (§ 153 Abs 1, Grenzfall beidseitig):** Der Antrag am letzten Tag der Zwei-Jahres-Frist (1. 3. 2023) ist
    zulässig, am Tag danach nicht. -/
theorem frist_zwei_jahre_grenze :
    beispiel.antrag = ⟨2023, 3, 1⟩ ∧ beispiel.pruefen = .zulaessig ∧
    { beispiel with antrag := ⟨2023, 3, 2⟩ }.pruefen = .fristVersaeumt ∧
    { beispiel with antrag := ⟨2023, 2, 28⟩ }.pruefen = .zulaessig := by
  decide

/-- **Befund (§ 153 Abs 2):** Gehemmte Tage verlängern die Frist: Mit 10 gehemmten Tagen ist der Antrag am 2. 3. 2023
    noch rechtzeitig, am 12. 3. 2023 (letzter Tag) ebenfalls und am 13. 3. 2023 nicht. -/
theorem hemmung_verlaengert_frist :
    { beispiel with gehemmteTage := 10, antrag := ⟨2023, 3, 2⟩ }.pruefen = .zulaessig ∧
    { beispiel with gehemmteTage := 10, antrag := ⟨2023, 3, 11⟩ }.pruefen = .zulaessig ∧
    { beispiel with gehemmteTage := 10, antrag := ⟨2023, 3, 12⟩ }.pruefen = .fristVersaeumt := by
  decide

/-- **Befund (§ 153 Abs 1 Satz 2):** Die Frist beginnt frühestens mit der Geburt: Kenntnis vor der Geburt (1. 1. 2020) führt zum
    Fristende am 1. 3. 2022, nicht am 1. 1. 2022. -/
theorem frist_beginnt_nicht_vor_geburt :
    { beispiel with kenntnis := some ⟨2020, 1, 1⟩, antrag := ⟨2022, 3, 1⟩ }.pruefen = .zulaessig ∧
    { beispiel with kenntnis := some ⟨2020, 1, 1⟩, antrag := ⟨2022, 3, 2⟩ }.pruefen = .fristVersaeumt ∧
    { beispiel with aenderungAbstammung := some ⟨2019, 1, 1⟩, kenntnis := some ⟨2020, 1, 1⟩, antrag := ⟨2022, 3, 2⟩ }.pruefen
      = .fristVersaeumt := by
  decide

/-- **Befund (§ 153 Abs 1 Satz 2):** Bei einer Änderung der Abstammung beginnt die Frist frühestens mit deren Wirksamkeit
    (hier 1. 6. 2021). -/
theorem frist_beginnt_nicht_vor_aenderung :
    { beispiel with aenderungAbstammung := some ⟨2021, 6, 1⟩, antrag := ⟨2023, 6, 1⟩ }.pruefen = .zulaessig ∧
    { beispiel with aenderungAbstammung := some ⟨2021, 6, 1⟩, antrag := ⟨2023, 6, 2⟩ }.pruefen = .fristVersaeumt := by
  decide

/-- **Befund (RS0142696):** Ein Antrag vor Beginn der Frist (hier ohne Kenntnis, die Frist läuft noch nicht) ist zulässig. -/
theorem antrag_vor_fristbeginn_zulaessig :
    { beispiel with kenntnis := none }.pruefen = .zulaessig := by
  decide

/-- **Befund (§ 153 Abs 1 Satz 3):** Steht die Abstammung von einem anderen Mann fest, ist der Antrag nicht zulässig,
    gleich wie die übrigen Voraussetzungen liegen. -/
theorem anderer_mann_schliesst_aus (l : Lage) (h1 : l.geborenWaehrendEhe = true) (h2 : l.antragsteller ≠ .andere)
    (h3 : l.zugestimmt = false) (h4 : l.abstammungVonAnderemMannSteht = true) :
    l.pruefen = .andererMannSteht := by
  simp [Lage.pruefen, h1, h2, h3, h4]

/-- **Befund (§ 151 Abs 2):** Nur das Kind und der Mann sind antragsberechtigt. -/
theorem nur_kind_und_mann (l : Lage) (h : l.geborenWaehrendEhe = true) (ha : l.antragsteller = .andere) :
    l.pruefen = .nichtAntragsberechtigt := by
  simp [Lage.pruefen, h, ha]

/-- **Befund (§ 151 Abs 1):** Ein Kind, das weder während der Ehe noch vor Ablauf der 300 Tage geboren wurde, ist nicht erfasst. -/
theorem kein_kind_der_ehe (l : Lage) (h1 : l.geborenWaehrendEhe = false) (h2 : l.geborenVorAblauf300Tage = false) :
    l.pruefen = .keinKindDerEhe := by
  simp [Lage.pruefen, h1, h2]

/-- **Befund (§ 153 Abs 3, Grenzfall beidseitig):** 30 Jahre nach der Geburt (1. 3. 2050) kann der Mann noch den Antrag
    stellen, am Tag danach nur noch das Kind. -/
theorem nach_30_jahren_nur_kind :
    { beispiel with kenntnis := none, antrag := ⟨2050, 3, 1⟩ }.pruefen = .zulaessig ∧
    { beispiel with kenntnis := none, antrag := ⟨2050, 3, 2⟩ }.pruefen = .nurKindNach30Jahren := by
  decide

/-- **Befund (§ 153 Abs 3):** Das Kind ist auch nach 30 Jahren antragsberechtigt und unterliegt keiner Zwei-Jahres-Frist mehr
    (hier: Kenntnis 2021, Antrag 2051). -/
theorem nach_30_jahren_kind_nicht_gefristet :
    { beispiel with antragsteller := .kind, antrag := ⟨2051, 3, 1⟩ }.pruefen = .zulaessig := by
  decide

/-- **Befund (§§ 152, 152a):** Die Zustimmung zur Fortpflanzung mit fremdem Samen schließt den Antrag aus, bei medizinisch
    unterstützter Fortpflanzung nur mit Notariatsakt, bei nicht-medizinisch unterstützter formlos. -/
theorem zustimmung_schliesst_antrag_aus :
    { beispiel with mitSamenDritten := true, medizinischUnterstuetzt := true, zustimmungNotariatsakt := true }.pruefen
      = .zustimmungSchliesstAus ∧
    { beispiel with mitSamenDritten := true, medizinischUnterstuetzt := false, zustimmungFormfrei := true }.pruefen
      = .zustimmungSchliesstAus ∧
    { beispiel with mitSamenDritten := false, medizinischUnterstuetzt := true, zustimmungNotariatsakt := true }.pruefen
      = .zulaessig := by
  decide

/-- **Befund (§ 152 gegen § 152a):** Eine formlose Zustimmung genügt nur bei nicht-medizinisch unterstützter Fortpflanzung, ein
    Notariatsakt nur bei medizinisch unterstützter. -/
theorem zustimmung_form_unterschied :
    { beispiel with mitSamenDritten := true, medizinischUnterstuetzt := true, zustimmungFormfrei := true }.pruefen = .zulaessig ∧
    { beispiel with mitSamenDritten := true, medizinischUnterstuetzt := false, zustimmungNotariatsakt := true }.pruefen
      = .zulaessig := by
  decide

/-- **Befund (Gesamtsatz):** Die Prüfung gibt genau dann „zulässig“, wenn alle Voraussetzungen erfüllt sind. -/
theorem pruefen_zulaessig_gdw (l : Lage) :
    l.pruefen = .zulaessig ↔
      ((l.geborenWaehrendEhe = true ∨ l.geborenVorAblauf300Tage = true) ∧ l.antragsteller ≠ .andere ∧
        l.zugestimmt = false ∧ l.abstammungVonAnderemMannSteht = false ∧
        (l.spaeterAls30Jahre = true → l.antragsteller = .kind) ∧
        (l.spaeterAls30Jahre = false → l.fristgerecht = true)) := by
  simp only [Lage.pruefen]
  generalize l.zugestimmt = z
  generalize l.spaeterAls30Jahre = s
  generalize l.fristgerecht = f
  cases l.antragsteller <;> cases z <;> cases s <;> cases f <;> cases l.geborenWaehrendEhe <;>
    cases l.geborenVorAblauf300Tage <;> cases l.abstammungVonAnderemMannSteht <;> simp

end AustrianLawLean.ABGB.AbstammungNichtabstammung
