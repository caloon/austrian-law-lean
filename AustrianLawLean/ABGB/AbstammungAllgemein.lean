import AustrianLawLean.Grundlagen.Wertung

/-!
# Abstammung: Eingriffe Dritter, Wirkung, Handlungsfähigkeit, Rechtsnachfolge und Mutterschaft (§§ 139 bis 143 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 139 (`NOR40146726`), § 140 (`NOR40146727`), § 141 (`NOR40192977`), § 142 (`NOR40192978`), § 143 (`NOR40146730`). Die Vaterschaft und der andere Elternteil (§§ 144 bis 147) stehen in `VaterschaftAnerkenntnis`, die gerichtliche Feststellung (§§ 148 bis 150) in `VaterschaftFeststellung`.

Zitate:
* **§ 139 ABGB:** „(1) Dritte dürfen in die elterlichen Rechte nur insoweit eingreifen, als ihnen dies durch die Eltern selbst, unmittelbar auf Grund des Gesetzes oder durch eine behördliche Verfügung gestattet ist. (2) Eine mit einem Elternteil und dessen minderjährigem Kind nicht nur vorübergehend im gemeinsamen Haushalt lebende volljährige Person, die in einem familiären Verhältnis zum Elternteil steht, hat alles den Umständen nach Zumutbare zu tun, um das Kindeswohl zu schützen. Soweit es die Umstände erfordern, vertritt sie den Elternteil auch in Obsorgeangelegenheiten des täglichen Lebens.“
* **§ 140 ABGB:** „Die nach diesem Gesetzbuch begründete Abstammung und deren Änderung sowie die Feststellung der Nichtabstammung wirken gegenüber jedermann.“
* **§ 141 ABGB:** „(1) Eine Person kann in Angelegenheiten ihrer Abstammung und der Abstammung von ihr rechtswirksam handeln, wenn sie entscheidungsfähig ist. Im Zweifel wird das Vorliegen der Entscheidungsfähigkeit bei mündigen Minderjährigen vermutet. (2) Minderjährige bedürfen darüber hinaus der Zustimmung ihres gesetzlichen Vertreters. Handelt der gesetzliche Vertreter selbst, so bedarf er der Zustimmung des Minderjährigen. (3) Ist eine Person in Angelegenheiten der Abstammung nicht entscheidungsfähig, so kann ihr gesetzlicher Vertreter für sie handeln. Ist die vertretene Person volljährig, so gilt § 250 Abs. 2 sinngemäß. Die Vaterschaft oder Elternschaft kann eine Person jedoch nur selbst anerkennen. (4) Der gesetzliche Vertreter hat sich vom Wohl der vertretenen Person leiten zu lassen. Seine Vertretungshandlungen in Angelegenheiten der Abstammung bedürfen nicht der Genehmigung des Gerichts.“
* **§ 142 ABGB:** „Nach dem Tod der betroffenen Person kann die Feststellung der Abstammung, deren Änderung oder die Feststellung der Nichtabstammung von den Rechtsnachfolgern oder gegen diese bewirkt werden.“
* **§ 143 ABGB:** „Mutter ist die Frau, die das Kind geboren hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 139 (35 Treffer), § 140 (768 Treffer), § 141 (170 Treffer), § 142 (263 Treffer), § 143 (56 Treffer), jeweils die ersten zehn gelesen; zusätzlich mit dem Suchwort „Abstammung“: § 140 (4 Treffer, alle gelesen), § 141 und § 142 (je 0 Treffer). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 139, OGH RS0133568** (`ECLI:AT:OGH0002:2021:RS0133568`): »Eine rechtswidrige „Kindesabnahme“ verstößt gegen § 139 ABGB.« **RS0133567** (`ECLI:AT:OGH0002:2021:RS0133567`): Trifft der Kinder- und Jugendhilfeträger bei Annahme von Gefahr in Verzug Maßnahmen der Pflege und Erziehung selbst, werde er privatrechtlich und nicht hoheitlich tätig. Beide Rechtssätze betreffen die Gestattung eines Eingriffs in die elterlichen Rechte durch eine behördliche Verfügung; nicht modelliert.
* **§ 139, übrige gelesene Rechtssätze** (etwa RS0009696, RS0009681, RS0009676, RS0009673): beziehen sich nach ihren Normenketten auf die vor dem KindNamRÄG 2013 geltende Fassung (Pflege, Erziehung und Beistandspflicht); nicht verwertet.
* **§ 140, OGH RS0128912** (`ECLI:AT:OGH0002:2013:RS0128912`): Das durch Anerkenntnis oder gerichtliche Feststellung begründete Abstammungsverhältnis bleibe »solange bestehen, als es nicht auf dem gesetzlich vorgesehenen Weg beseitigt wird«; eine selbständige Beurteilung der Abstammung oder Nichtabstammung im Rahmen einer Vorfragenprüfung sei ausgeschlossen. Nicht modelliert, siehe Wortlautfragen. Die übrigen gelesenen Treffer zu § 140 betreffen den Unterhalt nach der früheren Fassung und sind nicht verwertet.
* **§ 141 und § 143:** Die gelesenen Rechtssätze betreffen den Unterhalt und die Obsorge nach der früheren Fassung oder andere Paragrafen; nicht verwertet.
* **§ 142, OGH RS0048402** (`ECLI:AT:OGH0002:1977:RS0048402`): Der Rechtsnachfolger des als Vater in Anspruch genommenen Mannes sei berechtigt, dessen Vaterschaft anzuerkennen; der Rechtssatz nennt § 163c ABGB in der früheren Fassung neben § 142 in der Fassung des KindNamRÄG 2013. Die übrigen gelesenen Treffer betreffen die frühere Fassung (Besuchsrecht, Obsorge); nicht verwertet.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Die gelesenen Rechtssätze zu den §§ 139 bis 143 weichen vom Wortlaut nicht ab oder betreffen die frühere Fassung.

**Wortlautfragen und Nachbarfragen, die das Modell offenlässt:**
* § 139 Abs 1 sagt „nur insoweit, als“ Gestattung vorliegt. Das ist eine notwendige Bedingung; ob jede Gestattung den Eingriff auch zulässig macht, sagt der Satz nicht. Das Modell folgt dem Wortlaut und sagt nur: Ohne Gestattung ist der Eingriff unzulässig, mit Gestattung keine Aussage (`eingriffDritter139`).
* § 139 Abs 2 sagt „familiären Verhältnis zum Elternteil“, „nicht nur vorübergehend“ und „alles den Umständen nach Zumutbare“; der Wortlaut bestimmt keinen davon näher. Das Modell führt die ersten beiden als Tatsachen der Eingabe und das Zumutbare nicht (`Hausgenosse139`). „Soweit es die Umstände erfordern“ führt es als Wertung.
* § 141 Abs 2 Satz 2 sagt, handelt der gesetzliche Vertreter selbst, bedürfe er der Zustimmung des Minderjährigen; Abs 3 Satz 1 lässt den gesetzlichen Vertreter handeln, wenn die Person nicht entscheidungsfähig ist. Der Wortlaut sagt nicht, ob die Zustimmung des Minderjährigen auch verlangt ist, wenn der Minderjährige nicht entscheidungsfähig ist und deshalb gar nicht zustimmen kann. Das Modell bildet Abs 2 Satz 2 deshalb nicht ab.
* § 141 Abs 3 Satz 2 verweist für Volljährige sinngemäß auf § 250 Abs 2; diese Vorschrift gehört nicht zu diesem Paket und ist nicht gelesen. § 141 Abs 4 verlangt, sich vom Wohl der vertretenen Person leiten zu lassen, und befreit von der gerichtlichen Genehmigung: Das Modell hat keine Genehmigung als Eingabe, das Wohl ist nicht modelliert.
* § 142 sagt „Rechtsnachfolgern“, ohne zu sagen, wer das ist (etwa Erben); das Modell führt es als Tatsache der Eingabe.
* § 140 sagt „wirken gegenüber jedermann“; RS0128912 schließt die selbständige Beurteilung als Vorfrage aus. Beides sind Wirkungen auf Dritte und Verfahren, die das Modell ohne ein Verfahrensmodell nicht abbilden kann.

## Befunde

* **§ 139 Abs 1: Dritte dürfen nur eingreifen, wenn es die Eltern, das Gesetz oder eine Behörde gestattet; ohne Gestattung ist der Eingriff unzulässig (`eingriff139_ohne_gestattung_unzulaessig`, `eingriff139_gestattet_keine_aussage`).**
* **§ 139 Abs 2: Die Pflicht trifft genau die volljährige, nicht nur vorübergehend im Haushalt lebende Person in familiärem Verhältnis zum Elternteil mit minderjährigem Kind; vertreten wird nur, soweit die Umstände es erfordern (`pflicht139_gdw`, `vertritt139_gdw`, `vertritt139_ohne_pflicht_nein`).**
* **§ 141: Wer entscheidungsfähig ist, handelt wirksam, Minderjährige zusätzlich mit Zustimmung; bei mündigen Minderjährigen wird die Entscheidungsfähigkeit im Zweifel vermutet; ein gesetzlicher Vertreter handelt nur bei Entscheidungsunfähigkeit und kann die Vaterschaft oder Elternschaft nicht anerkennen (`vermutung141_zweifel`, `vermutung141_nur_muendige`, `vermutung141_gegenbeweis`, `handeln141_gdw`, `handeln141_minderjaehrig_ohne_zustimmung_nein`, `vertreter141_gdw`, `vertreter141_anerkenntnis_nein`, `selbst_und_vertreter_schliessen_sich_aus`).**
* **§ 142: Nach dem Tod können Rechtsnachfolger bewirken oder gegen sie bewirkt werden; zu Lebzeiten sagt § 142 nichts (`rechtsnachfolge142_gdw`, `rechtsnachfolge142_lebend_keine_aussage`).**
* **§ 143: Mutter ist die Frau, die das Kind geboren hat, gleich ob die Eizelle von ihr stammt (`mutter143_unabhaengig_von_eizelle`, `mutter143_beispiele`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung; die Entscheidungsfähigkeit ist eine Wertung (`ja`, `nein`, `offen`), „im Zweifel“ ist `offen`. (2) „Mündiger Minderjähriger“ ist eine Tatsache der Eingabe; das Alter wird nicht gerechnet, weil die Mündigkeit außerhalb dieses Pakets liegt und nicht gelesen ist. (3) Die Vermutung des § 141 Abs 1 Satz 2 ändert nur `offen` zu `ja`; ein feststehendes `nein` oder `ja` bleibt (Gegenbeweis). (4) „Anerkennen“ ist in § 141 Abs 3 Satz 3 ein Ja oder Nein der Eingabe, ob die Handlung eine Anerkennung der Vaterschaft oder Elternschaft ist.

## Nicht modelliert

* § 139: Inhalt der elterlichen Rechte, Gestaltung der behördlichen Verfügung, Rechtswidrigkeit einer Kindesabnahme (RS0133568, RS0133567), Inhalt des Zumutbaren und der Vertretung im Einzelfall.
* § 140: die Wirkung gegenüber jedermann und die Bindung bei Vorfragen (RS0128912) mangels Verfahrensmodell. Das Verfahren steht in `VaterschaftFeststellung`.
* § 141: Wohl der vertretenen Person (Abs 4 Satz 1), sinngemäße Geltung des § 250 Abs 2 (Abs 3 Satz 2), Zustimmung des Minderjährigen zum Handeln des Vertreters (Abs 2 Satz 2), Mündigkeit und Alter.
* § 142: wer Rechtsnachfolger ist, und der Inhalt der Rechtsnachfolge im Einzelnen (RS0048402, bezogen auf die frühere Fassung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 139–143 ABGB, OGH RS0133568, RS0128912, RS0048402 | `pflicht139_gdw`, `vermutung141_zweifel`, `vertreter141_anerkenntnis_nein`, `mutter143_unabhaengig_von_eizelle`

namespace AustrianLawLean.ABGB.AbstammungAllgemein

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Eingriffe Dritter in die elterlichen Rechte (§ 139 ABGB) -/

/-- § 139 Abs 1: Dritte dürfen nur insoweit eingreifen, als es die Eltern, das Gesetz oder eine behördliche Verfügung gestattet.
    Die Bedingung ist notwendig: Ohne Gestattung ist der Eingriff unzulässig (`some false`), mit Gestattung sagt der Satz nichts (`none`). -/
def eingriffDritter139 (durchEltern durchGesetz durchBehoerde : Bool) : Option Bool :=
  if durchEltern || durchGesetz || durchBehoerde then none else some false

/-- **Befund (§ 139 Abs 1):** Ist der Eingriff weder durch die Eltern noch durch das Gesetz noch durch eine behördliche Verfügung gestattet, ist er unzulässig. -/
theorem eingriff139_ohne_gestattung_unzulaessig : eingriffDritter139 false false false = some false := rfl

/-- **Befund (§ 139 Abs 1):** Ist der Eingriff gestattet, sagt § 139 Abs 1 nichts darüber, ob er zulässig ist. -/
theorem eingriff139_gestattet_keine_aussage (e g b : Bool) (h : (e || g || b) = true) : eingriffDritter139 e g b = none := by
  simp [eingriffDritter139, h]

/-- Die volljährige Person im Haushalt eines Elternteils (§ 139 Abs 2). Keine Voreinstellungen. -/
structure Hausgenosse139 where
  /-- Die Person ist volljährig. -/
  volljaehrig : Bool
  /-- Sie lebt nicht nur vorübergehend im gemeinsamen Haushalt mit dem Elternteil und dessen Kind. -/
  nichtNurVorUebergehend : Bool
  /-- Das Kind ist minderjährig. -/
  kindMinderjaehrig : Bool
  /-- Sie steht in einem familiären Verhältnis zum Elternteil. -/
  familiaeresVerhaeltnis : Bool
  deriving DecidableEq, Repr

/-- § 139 Abs 2 Satz 1: Die Pflicht, alles den Umständen nach Zumutbare zu tun, um das Kindeswohl zu schützen, trifft die volljährige Person, die nicht nur vorübergehend mit dem
    Elternteil und dessen minderjährigem Kind im gemeinsamen Haushalt lebt und zum Elternteil in einem familiären Verhältnis steht. -/
def Hausgenosse139.pflicht (h : Hausgenosse139) : Bool :=
  h.volljaehrig && h.nichtNurVorUebergehend && h.kindMinderjaehrig && h.familiaeresVerhaeltnis

/-- § 139 Abs 2 Satz 2: Soweit es die Umstände erfordern, vertritt sie den Elternteil auch in Obsorgeangelegenheiten des täglichen Lebens. -/
def Hausgenosse139.vertritt (h : Hausgenosse139) (umstaendeErfordern : Wertung) : Wertung :=
  und (ofBool h.pflicht) umstaendeErfordern

/-- **Befund (§ 139 Abs 2 Satz 1):** Die Pflicht besteht genau dann, wenn alle vier Voraussetzungen vorliegen. -/
theorem pflicht139_gdw (h : Hausgenosse139) :
    h.pflicht = true ↔ h.volljaehrig = true ∧ h.nichtNurVorUebergehend = true ∧ h.kindMinderjaehrig = true ∧ h.familiaeresVerhaeltnis = true := by
  obtain ⟨a, b, c, d⟩ := h
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Hausgenosse139.pflicht]

/-- **Befund (§ 139 Abs 2 Satz 2):** Die Vertretung besteht genau dann, wenn die Pflicht besteht und die Umstände es erfordern. -/
theorem vertritt139_gdw (h : Hausgenosse139) (w : Wertung) :
    h.vertritt w = ja ↔ h.pflicht = true ∧ w = ja := by
  unfold Hausgenosse139.vertritt
  cases hp : h.pflicht <;> cases w <;> simp [und, ofBool]

/-- **Befund (§ 139 Abs 2):** Ohne die Pflicht besteht keine Vertretung, auch wenn die Umstände sie erfordern. -/
theorem vertritt139_ohne_pflicht_nein (h : Hausgenosse139) (w : Wertung) (hp : h.pflicht = false) : h.vertritt w = nein := by
  unfold Hausgenosse139.vertritt
  cases w <;> simp [hp, und, ofBool]

/-- Beispiele (alle Ausgänge): Eine minderjährige Person trifft die Pflicht nicht, ein nur vorübergehender Aufenthalt auch nicht. -/
theorem hausgenosse139_beispiele :
    (Hausgenosse139.mk true true true true).pflicht = true ∧ (Hausgenosse139.mk false true true true).pflicht = false ∧
    (Hausgenosse139.mk true false true true).pflicht = false ∧ (Hausgenosse139.mk true true false true).pflicht = false ∧
    (Hausgenosse139.mk true true true false).pflicht = false ∧
    (Hausgenosse139.mk true true true true).vertritt offen = offen ∧ (Hausgenosse139.mk true true true true).vertritt ja = ja ∧
    (Hausgenosse139.mk false true true true).vertritt ja = nein := by
  decide

/-! ## Handlungsfähigkeit in Abstammungsangelegenheiten (§ 141 ABGB) -/

/-- § 141 Abs 1 Satz 2: Im Zweifel wird die Entscheidungsfähigkeit bei mündigen Minderjährigen vermutet. -/
def entscheidungsfaehig141 (muendigMinderjaehrig : Bool) (e : Wertung) : Wertung :=
  match e with
  | ja => ja
  | nein => nein
  | offen => if muendigMinderjaehrig then ja else offen

/-- § 141 Abs 1 und 2 Satz 1: Eine Person handelt in Angelegenheiten der Abstammung rechtswirksam, wenn sie entscheidungsfähig ist; Minderjährige bedürfen darüber hinaus der
    Zustimmung ihres gesetzlichen Vertreters. -/
def handeln141 (minderjaehrig muendig : Bool) (e : Wertung) (zustimmungVertreter : Bool) : Wertung :=
  und (entscheidungsfaehig141 (minderjaehrig && muendig) e) (ofBool (!minderjaehrig || zustimmungVertreter))

/-- § 141 Abs 3 Satz 1 und 3: Ist die Person nicht entscheidungsfähig, kann der gesetzliche Vertreter für sie handeln; die Vaterschaft oder Elternschaft kann sie aber nur selbst anerkennen. -/
def vertreter141 (minderjaehrig muendig : Bool) (e : Wertung) (istAnerkenntnis : Bool) : Wertung :=
  und (nicht (entscheidungsfaehig141 (minderjaehrig && muendig) e)) (ofBool (!istAnerkenntnis))

/-- **Befund (§ 141 Abs 1 Satz 2):** Im Zweifel (`offen`) wird die Entscheidungsfähigkeit bei mündigen Minderjährigen vermutet. -/
theorem vermutung141_zweifel : entscheidungsfaehig141 true offen = ja := rfl

/-- **Befund (§ 141 Abs 1 Satz 2):** Bei anderen Personen wird im Zweifel nichts vermutet. -/
theorem vermutung141_nur_muendige : entscheidungsfaehig141 false offen = offen := rfl

/-- **Befund (§ 141 Abs 1 Satz 2):** Die Vermutung ändert nur den Zweifel, ein feststehendes Ergebnis bleibt (Gegenbeweis). -/
theorem vermutung141_gegenbeweis (m : Bool) (e : Wertung) (h : e ≠ offen) : entscheidungsfaehig141 m e = e := by
  cases e <;> simp_all [entscheidungsfaehig141]

/-- **Befund (§ 141 Abs 1 und 2):** Die Person handelt genau dann wirksam, wenn sie entscheidungsfähig ist (mit der Vermutung) und, wenn sie minderjährig ist, ihr gesetzlicher Vertreter zustimmt. -/
theorem handeln141_gdw (mi mu : Bool) (e : Wertung) (z : Bool) :
    handeln141 mi mu e z = ja ↔ entscheidungsfaehig141 (mi && mu) e = ja ∧ (mi = false ∨ z = true) := by
  unfold handeln141
  cases hf : entscheidungsfaehig141 (mi && mu) e <;> cases mi <;> cases z <;> simp [und, ofBool]

/-- **Befund (§ 141 Abs 2 Satz 1):** Ein Minderjähriger handelt ohne Zustimmung des gesetzlichen Vertreters nicht wirksam, auch wenn er entscheidungsfähig ist. -/
theorem handeln141_minderjaehrig_ohne_zustimmung_nein (mu : Bool) (e : Wertung) : handeln141 true mu e false = nein := by
  unfold handeln141
  cases hf : entscheidungsfaehig141 (true && mu) e <;> simp [und, ofBool]

/-- **Befund (§ 141 Abs 3):** Der gesetzliche Vertreter handelt genau dann für die Person, wenn sie nicht entscheidungsfähig ist und es sich nicht um die Anerkennung der Vaterschaft oder Elternschaft handelt. -/
theorem vertreter141_gdw (mi mu : Bool) (e : Wertung) (a : Bool) :
    vertreter141 mi mu e a = ja ↔ entscheidungsfaehig141 (mi && mu) e = nein ∧ a = false := by
  unfold vertreter141
  cases hf : entscheidungsfaehig141 (mi && mu) e <;> cases a <;> simp [und, nicht, ofBool]

/-- **Befund (§ 141 Abs 3 Satz 3):** Die Vaterschaft oder Elternschaft kann der gesetzliche Vertreter nie für die Person anerkennen. -/
theorem vertreter141_anerkenntnis_nein (mi mu : Bool) (e : Wertung) : vertreter141 mi mu e true = nein := by
  unfold vertreter141
  cases hf : entscheidungsfaehig141 (mi && mu) e <;> simp [und, nicht, ofBool]

/-- **Befund (§ 141 Abs 1 und 3):** Die Person und ihr gesetzlicher Vertreter können nicht beide wirksam handeln: Handelt die Person selbst, handelt nicht der Vertreter. -/
theorem selbst_und_vertreter_schliessen_sich_aus (mi mu : Bool) (e : Wertung) (z a : Bool)
    (h : handeln141 mi mu e z = ja) : vertreter141 mi mu e a ≠ ja := by
  unfold handeln141 at h
  unfold vertreter141
  cases hf : entscheidungsfaehig141 (mi && mu) e <;> cases a <;> simp_all [und, nicht, ofBool]

/-- Beispiele (alle Ausgänge): mündiger Minderjähriger im Zweifel mit und ohne Zustimmung, Unmündiger im Zweifel, Volljähriger, Anerkenntnis durch den Vertreter. -/
theorem handeln141_beispiele :
    handeln141 true true offen true = ja ∧ handeln141 true true offen false = nein ∧
    handeln141 true false offen true = offen ∧ handeln141 true true nein true = nein ∧
    handeln141 false false ja false = ja ∧ handeln141 false false nein false = nein ∧
    vertreter141 true false nein false = ja ∧ vertreter141 true false nein true = nein ∧
    vertreter141 true true offen false = nein ∧ vertreter141 true false offen false = offen := by
  decide

/-! ## Rechtsnachfolge in Abstammungsangelegenheiten (§ 142 ABGB) -/

/-- § 142: Nach dem Tod der betroffenen Person kann die Feststellung der Abstammung, deren Änderung oder die Feststellung der Nichtabstammung von den Rechtsnachfolgern oder gegen diese
    bewirkt werden. Gegeben sind, ob die betroffene Person tot ist und ob die handelnde oder in Anspruch genommene Person ihr Rechtsnachfolger ist. Zu Lebzeiten und für Dritte sagt § 142 nichts. -/
def rechtsnachfolge142 (betroffeneTot istRechtsnachfolger : Bool) : Option Bool :=
  if betroffeneTot && istRechtsnachfolger then some true else none

/-- **Befund (§ 142):** Die Rechtsnachfolge nach § 142 besteht genau dann, wenn die betroffene Person tot ist und die Person ihr Rechtsnachfolger ist. -/
theorem rechtsnachfolge142_gdw (t r : Bool) : rechtsnachfolge142 t r = some true ↔ t = true ∧ r = true := by
  cases t <;> cases r <;> simp [rechtsnachfolge142]

/-- **Befund (§ 142):** Lebt die betroffene Person, sagt § 142 nichts über die Rechtsnachfolger. -/
theorem rechtsnachfolge142_lebend_keine_aussage (r : Bool) : rechtsnachfolge142 false r = none := by
  simp [rechtsnachfolge142]

/-! ## Mutter (§ 143 ABGB) -/

/-- Die Frau, die in Betracht kommt (§ 143). -/
structure Frau143 where
  /-- Sie hat das Kind geboren. -/
  hatGeboren : Bool
  /-- Die Eizelle stammt von ihr. -/
  eizelleVonIhr : Bool
  deriving DecidableEq, Repr

/-- § 143: Mutter ist die Frau, die das Kind geboren hat. -/
def Frau143.istMutter (f : Frau143) : Bool := f.hatGeboren

/-- **Befund (§ 143):** Ob die Eizelle von der Frau stammt, ändert nichts: Der Wortlaut knüpft nur an die Geburt. -/
theorem mutter143_unabhaengig_von_eizelle (g a b : Bool) : (Frau143.mk g a).istMutter = (Frau143.mk g b).istMutter := rfl

/-- Beispiele (alle Ausgänge): Gebärende mit und ohne eigene Eizelle, Eizellspenderin ohne Geburt. -/
theorem mutter143_beispiele :
    (Frau143.mk true true).istMutter = true ∧ (Frau143.mk true false).istMutter = true ∧
    (Frau143.mk false true).istMutter = false ∧ (Frau143.mk false false).istMutter = false := by
  decide

end AustrianLawLean.ABGB.AbstammungAllgemein
