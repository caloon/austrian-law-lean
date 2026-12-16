import AustrianLawLean.Grundlagen.Wertung

/-!
# Kuratel: Voraussetzungen und Wirkungsbereich (§§ 277, 278 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Siebentes Hauptstück „Von der Kuratel“: § 277 (`NOR40193032`, „Voraussetzungen“) und § 278 (`NOR40193033`, „Wirkungsbereich“). Die gerichtliche Erwachsenenvertretung (§§ 271 bis 276) steht in `ABGB.ErwachsenenvertretungBestellung` und `ABGB.ErwachsenenvertreterEntschaedigung`; die Vertretungsarten in `ABGB.Erwachsenenschutz`.

Zitate:
* **§ 277 ABGB:** „(1) Kann eine Person ihre Angelegenheiten selbst nicht besorgen, weil sie 1. noch nicht gezeugt, 2. ungeboren, 3. abwesend oder 4. unbekannt ist, können diese Angelegenheiten nicht durch einen anderen Vertreter wahrgenommen werden und sind hierdurch die Interessen dieser Person gefährdet, so ist für sie ein Kurator zu bestellen. (2) Ein Kurator ist auch dann zu bestellen, wenn die Interessen einer minderjährigen oder sonst im Sinn des § 21 Abs. 1 schutzberechtigten Person dadurch gefährdet sind, dass in einer bestimmten Angelegenheit ihre Interessen jenen ihres gesetzlichen Vertreters oder jenen einer ebenfalls von diesem vertretenen anderen minderjährigen oder sonst schutzberechtigten Person widerstreiten (Kollision). Im zweiten Fall darf der gesetzliche Vertreter keine der genannten Personen vertreten und hat das Gericht für jede von ihnen einen Kurator zu bestellen. (3) Im berechtigten Interesse einer dritten Person ist ein Kurator zu bestellen, wenn der Dritte ansonsten an der Durchsetzung seiner Rechte aus seinem Rechtsverhältnis mit einer abwesenden oder unbekannten Person dieser gegenüber gehindert wäre.“
* **§ 278 ABGB:** „Das Gericht hat den Kurator mit bestimmt zu bezeichnenden Angelegenheiten zu betrauen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 277 (20 Treffer, die ersten zehn gelesen), § 278 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Das RIS führt die Rechtssätze zur Kollision zum Teil unter „§ 271“ (der Zählung vor 2018) und „idF 2.ErwSchG § 277 Abs 2“; ihre Texte sprechen vom Sachwalter, Vormund und Minderjährigen der alten Zählung, die Aussagen zur Kollision im Kern sind dieselben; als verwertet sind sie mit diesem Vorbehalt geführt.
* **§ 277 Abs 2, OGH RS0058177** (Normenkette „§ 271, § 277 Abs 2“): »Voraussetzung für die Kuratorbestellung ist Kollision im formellen und materiellen Sinn. Kollision im formellen Sinn liegt vor, wenn ein zufolge Gesetz oder behördlicher Verfügung Vertretungsbefugter in bestimmten Angelegenheiten nicht nur zu vertreten, sondern auch im eigenen oder im Namen Dritter zu handeln hätte. Kollision im materiellen Sinn liegt vor, wenn bei Kollision im formellen Sinn zusätzlich noch ein Interessenwiderspruch besteht. Dieser kann sich auch aus den Interessen anderer Personen als des Vertretungsbefugten ergeben, wenn letzter geneigt sein könnte, diese Interessen denen des von ihm Vertretern vorzuziehen.«
* **§ 277 Abs 2, OGH RS0107600** (`ECLI:AT:OGH0002:1997:RS0107600`): »Die Bestellung eines Kurators setzt nicht voraus, dass der Interessenwiderspruch schon zu einer Schädigung des Minderjährigen geführt hat, vielmehr soll durch die Bestellung des Kurators eine derartige Schädigung hintangehalten werden. Ein Kurator ist also schon dann zu bestellen, wenn aufgrund eines objektiv gegebenen Interessenwiderspruches eine Gefährdung der Interessen des Minderjährigen möglich ist.«
* **§ 277 Abs 2, OGH RS0049039**: »Ein Kollisionskurator kann nicht nur auf Antrag, sondern auch von Amts wegen bestellt werden. Die Bestellung eines Kollisionskurators ist auch für die Aufteilung des Erlöses der Veräußerung einer Sache, an der dem Minderjährigen und seiner Vormünderin Miteigentumsanteile zustehen, erforderlich.«
* **§ 277 Abs 2, OGH RS0006257:** »Wird für einen Minderjährigen zur Erledigung eines bestimmten Geschäftes im Sinn des § 271 ABGB ein Kollisionskurator bestellt, so scheidet damit diese Angelegenheit aus dem Aufgabenkreis des gesetzlichen Vertreters aus und verliert dieser damit die Befugnis, für den Minderjährigen in dieser Angelegenheit einzuschreiten und ihn zu vertreten, solange der Kollisionskurator im Amte ist.« (`wirkungKurator`).
* **§ 277 Abs 2, OGH RS0087662** und **RS0079868** (Doppelfunktion der Eltern als Unterhaltsschuldner und gesetzliche Vertreter; Kollisionskurator auch von Amts wegen bei Unwirksamkeit einer Unterhaltsvereinbarung): als Anwendungsfälle des Interessenwiderspruchs gelesen, nicht eigens modelliert. **RS0049427:** »Der von der ehelichen Mutter gegen den Vater erhobene Anspruch auf Unterhaltsleistung für das in ihrer Obsorge stehende Kind bildet keinen Grund, für dieses einen Kurator aufzustellen.« (Fall ohne Doppelfunktion des Vertreters, siehe der Parameter formelleKollision von `kuratorAbs2`).
* **§ 277 Abs 2, OGH RS0127193:** Die Beurteilung, ob Anhaltspunkte für die Bestellung eines Kollisionskurators vorliegen, ist eine Frage des Einzelfalls; **RS0126884** (Anfechtbarkeit erst des Bestellungsbeschlusses) und **RS0006147** (Rekursrecht des Vaters): Verfahrensfragen, nicht modelliert.
* **§ 278:** **RS0117813** (Enthebung des Sachwalters), **RFE0100030** (LG Feldkirch, Rekursrecht des Verlassenschaftskurators) und **RS0049092** (Aufhebung einer früheren Norm durch das Verschollenheitsgesetz): betreffen nicht den heutigen Wortlaut; nicht verwertet.
* **Nicht gelesen:** Die zehn weiteren Treffer zu § 277.

## Spannungen

### § 277 Abs 2: Mögliche Gefährdung genügt, formelle Kollision ist nötig
**Art:** Ergänzung

**Wortlaut:** § 277 Abs 2 „Ein Kurator ist auch dann zu bestellen, wenn die Interessen einer minderjährigen oder sonst im Sinn des § 21 Abs. 1 schutzberechtigten Person dadurch gefährdet sind, dass in einer bestimmten Angelegenheit ihre Interessen jenen ihres gesetzlichen Vertreters oder jenen einer ebenfalls von diesem vertretenen anderen minderjährigen oder sonst schutzberechtigten Person widerstreiten (Kollision).“ (`NOR40193032`)

**Rechtsprechung:** OGH RS0107600: »Ein Kurator ist also schon dann zu bestellen, wenn aufgrund eines objektiv gegebenen Interessenwiderspruches eine Gefährdung der Interessen des Minderjährigen möglich ist.« OGH RS0058177: »Voraussetzung für die Kuratorbestellung ist Kollision im formellen und materiellen Sinn.«

**Modell:** `kuratorAbs2` hat zwei Lesarten (`LesartKollision`). Nach der Wortlaut-Lesart muss die Gefährdung konkret feststehen und der Interessenwiderspruch genügt; nach der Rechtsprechung genügt die mögliche Gefährdung, der Vertreter müsste aber auch im eigenen oder fremden Namen handeln (Parameter formelleKollision von `kuratorAbs2`). Die Lesarten gehen auseinander, wenn die Gefährdung möglich, aber nicht konkret ist (`lesarten_gefaehrdung_weichen_ab`), und wenn die formelle Kollision fehlt (`rechtsprechung_braucht_formelle`, `lesarten_formell_weichen_ab`). Ob die Wortlaut-Lesart (konkrete Gefährdung) eine vertretbare Lesart des Worts „gefährdet“ ist, ist eine Annahme dieses Modells.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 277 Abs 1 verlangt für den Kurator ausdrücklich, dass die Angelegenheiten „nicht durch einen anderen Vertreter wahrgenommen werden“ können; für die Kollision nach Abs 2 steht diese Voraussetzung nicht im Wortlaut (das Modell führt sie nur in Abs 1: `kuratorAbs1`).
* § 277 Abs 2 Satz 2 „Im zweiten Fall darf der gesetzliche Vertreter keine der genannten Personen vertreten“: Für den ersten Fall (Interessen gegen die des gesetzlichen Vertreters) sagt der Wortlaut dazu nichts; nach RS0006257 scheidet die Angelegenheit mit der Bestellung des Kurators aus dem Aufgabenkreis des gesetzlichen Vertreters aus. Ohne Bestellung bleibt es im ersten Fall offen (`darfVertreter`).
* § 278 verlangt „bestimmt zu bezeichnenden Angelegenheiten“; ob damit eine Art von Angelegenheiten gemeint sein darf (anders als § 272 Abs 1, der „einzelne oder Arten“ nennt), sagt der Wortlaut nicht; das Modell gibt dafür `offen` (`betrauungZulaessig278`).
* § 277 Abs 3 „im berechtigten Interesse“ und „ansonsten … gehindert“ sind Wertungen; das Modell nimmt sie als solche (`kuratorAbs3`).

## Befunde

* **§ 277 Abs 1: Der Kurator ist zu bestellen, wenn die Person aus einem der vier Gründe (noch nicht gezeugt, ungeboren, abwesend, unbekannt) ihre Angelegenheiten nicht besorgen kann, kein anderer Vertreter möglich ist und die Interessen gefährdet sind (`kuratorAbs1`, `abs1_gdw`, `abs1_anderer_vertreter_schliesst_aus`).**
* **§ 277 Abs 2: Kurator bei Kollision (Interessenwiderspruch mit Gefährdung); zwei Lesarten (`kuratorAbs2`, `lesarten_gefaehrdung_weichen_ab`, `rechtsprechung_braucht_formelle`, `lesarten_formell_weichen_ab`, `nicht_schutzberechtigt_kein_kurator`, `antrag_unerheblich`); im zweiten Fall ein eigener Kurator für jede Person und keine Vertretung durch den gesetzlichen Vertreter (`anzahlKuratoren`, `zweiter_fall_je_person`, `darfVertreter`, `zweiter_fall_vertreter_nie`, `erster_fall_mit_kurator_nicht`).**
* **§ 277 Abs 3: Kurator im berechtigten Interesse eines Dritten, wenn die Person abwesend oder unbekannt ist und der Dritte sonst an der Durchsetzung seiner Rechte gehindert wäre (`kuratorAbs3`, `abs3_nur_abwesend_oder_unbekannt`, `abs3_gdw`).**
* **§ 278: Der Kurator ist mit bestimmt zu bezeichnenden Angelegenheiten zu betrauen; die Betrauung mit einer einzelnen Angelegenheit ist zulässig, mit allen Angelegenheiten nicht, mit einer Art von Angelegenheiten ist es nicht geregelt (`betrauungZulaessig278`, `betrauung_beispiele`).**

**Annahmen:** (1) Wertungen (Fehlen eines anderen Vertreters, Gefährdung der Interessen, Interessenwiderspruch, berechtigtes Interesse, Verhinderung des Dritten) sind `Wertung`, nie vorbelegt; Tatsachen (Grund der Verhinderung, Schutzberechtigung, formelle Kollision, Zahl der Personen) sind Pflichteingaben. (2) Die Zahl der betroffenen Personen im zweiten Fall zählt die Person und die von demselben Vertreter vertretenen anderen Personen (mindestens zwei). (3) Die Rechtssätze zur Kollision aus der Zeit vor 2018 gelten auch für § 277 Abs 2 (siehe Rechtsprechung).

## Nicht modelliert

* Die Auswahl des Kurators und seine Pflichten (§ 277 ff verweisen auf die Bestimmungen über die gerichtliche Erwachsenenvertretung); die Bestellung eines Verlassenschafts- oder Abwesenheitskurators nach Sondergesetzen (Verschollenheitsgesetz, AußStrG); das Verfahren, die Anfechtung und das Rekursrecht (RS0126884, RS0006147); Anhaltspunkte im Einzelfall (RS0127193).
* § 21 Abs 1 ABGB (wer „schutzberechtigt“ ist): Das Modell nimmt die Schutzberechtigung als Tatsache der Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 277, 278 ABGB, OGH RS0058177, RS0107600, RS0006257 | `abs1_gdw`, `lesarten_gefaehrdung_weichen_ab`, `rechtsprechung_braucht_formelle`, `zweiter_fall_je_person`, `abs3_gdw`

namespace AustrianLawLean.ABGB.Kuratel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 277 Abs 1: Kurator für nicht handlungsfähige Personen -/

/-- Der Grund, aus dem eine Person ihre Angelegenheiten selbst nicht besorgen kann (§ 277 Abs 1 Z 1 bis 4). -/
inductive Verhinderung where
  /-- Z 1: noch nicht gezeugt. -/
  | nochNichtGezeugt
  /-- Z 2: ungeboren. -/
  | ungeboren
  /-- Z 3: abwesend. -/
  | abwesend
  /-- Z 4: unbekannt. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- § 277 Abs 1: Ein Kurator ist zu bestellen, wenn die Person ihre Angelegenheiten aus einem der vier Gründe selbst nicht besorgen kann (`none`: aus keinem dieser Gründe), die Angelegenheiten nicht
    durch einen anderen Vertreter wahrgenommen werden können und die Interessen dadurch gefährdet sind. -/
def kuratorAbs1 (grund : Option Verhinderung) (andererVertreterMoeglich interessenGefaehrdet : Wertung) : Wertung :=
  und (ofBool grund.isSome) (und (nicht andererVertreterMoeglich) interessenGefaehrdet)

/-- **Befund (§ 277 Abs 1):** Der Kurator ist feststehend zu bestellen genau dann, wenn einer der vier Gründe vorliegt, ein anderer Vertreter feststehend nicht möglich ist und die Gefährdung feststeht. -/
theorem abs1_gdw (g : Option Verhinderung) (a i : Wertung) :
    kuratorAbs1 g a i = ja ↔ (g.isSome = true ∧ a = nein ∧ i = ja) := by
  cases g <;> cases a <;> cases i <;> simp [kuratorAbs1, Wertung.und, Wertung.nicht, ofBool]

/-- **Befund (§ 277 Abs 1 „durch einen anderen Vertreter“):** Ist ein anderer Vertreter feststehend möglich, ist kein Kurator zu bestellen, aus welchem Grund auch immer und auch bei feststehender Gefährdung. -/
theorem abs1_anderer_vertreter_schliesst_aus (g : Option Verhinderung) (i : Wertung) : kuratorAbs1 g ja i = nein := by
  cases g <;> cases i <;> rfl

/-! ## § 277 Abs 2: Kollision -/

/-- Die beiden Lesarten des § 277 Abs 2 (Gefährdung konkret oder möglich, formelle Kollision erforderlich oder nicht). -/
inductive LesartKollision where
  /-- Wortlaut: Die Interessen müssen „gefährdet sein“ (konkret); der Wortlaut nennt keine formelle Kollision. -/
  | wortlaut
  /-- Rechtsprechung (RS0107600, RS0058177): Mögliche Gefährdung genügt; Kollision im formellen und im materiellen Sinn. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 277 Abs 2 Satz 1: Ein Kurator ist zu bestellen, wenn die Interessen einer minderjährigen oder sonst schutzberechtigten Person (`schutzberechtigt`) dadurch gefährdet sind, dass in einer bestimmten
    Angelegenheit ihre Interessen jenen ihres gesetzlichen Vertreters oder einer von ihm ebenfalls vertretenen Person widerstreiten (`widerstreit`). `formelleKollision`: Der Vertreter hätte in der
    Angelegenheit auch im eigenen oder fremden Namen zu handeln. Der Antrag ist unerheblich (RS0049039: auch von Amts wegen). -/
def kuratorAbs2 (l : LesartKollision) (schutzberechtigt formelleKollision : Bool) (widerstreit gefaehrdungMoeglich gefaehrdungKonkret : Wertung) (_antragGestellt : Bool) : Wertung :=
  let gef := match l with
    | .wortlaut => gefaehrdungKonkret
    | .rechtsprechung => gefaehrdungMoeglich
  let form := match l with
    | .wortlaut => true
    | .rechtsprechung => formelleKollision
  und (ofBool (schutzberechtigt && form)) (und widerstreit gef)

/-- **Befund (§ 277 Abs 2 „Kollision“):** Ist die Person nicht schutzberechtigt, ist in keiner Lesart ein Kurator zu bestellen. -/
theorem nicht_schutzberechtigt_kein_kurator (l : LesartKollision) (f : Bool) (w m k : Wertung) (a : Bool) : kuratorAbs2 l false f w m k a = nein := by
  cases l <;> cases w <;> cases m <;> cases k <;> rfl

/-- **Befund (§ 277 Abs 2, RS0049039):** Ein Antrag ist nicht Voraussetzung; das Ergebnis ist mit und ohne Antrag gleich. -/
theorem antrag_unerheblich (l : LesartKollision) (s f : Bool) (w m k : Wertung) : kuratorAbs2 l s f w m k true = kuratorAbs2 l s f w m k false := rfl

/-- **Befund (§ 277 Abs 2, Spannung Ergänzung):** Ist die Gefährdung möglich, aber nicht konkret, gehen die Lesarten auseinander: Der Wortlaut nach `nein`, die Rechtsprechung nach `ja`. -/
theorem lesarten_gefaehrdung_weichen_ab :
    kuratorAbs2 .wortlaut true true ja ja nein true = nein ∧ kuratorAbs2 .rechtsprechung true true ja ja nein true = ja := by
  decide

/-- **Befund (§ 277 Abs 2, RS0058177):** Ohne Kollision im formellen Sinn ist nach der Rechtsprechung kein Kurator zu bestellen, auch bei Interessenwiderspruch und feststehender Gefährdung. -/
theorem rechtsprechung_braucht_formelle (s : Bool) (w m k : Wertung) (a : Bool) : kuratorAbs2 .rechtsprechung s false w m k a = nein := by
  cases s <;> cases w <;> cases m <;> cases k <;> rfl

/-- **Befund (§ 277 Abs 2, Spannung):** Bei Interessenwiderspruch und konkreter Gefährdung ohne formelle Kollision gehen die Lesarten auseinander: Wortlaut `ja`, Rechtsprechung `nein`. -/
theorem lesarten_formell_weichen_ab :
    kuratorAbs2 .wortlaut true false ja ja ja true = ja ∧ kuratorAbs2 .rechtsprechung true false ja ja ja true = nein := by
  decide

/-- **Befund (§ 277 Abs 2, beide Lesarten gleich):** Bei formeller Kollision, Widerstreit und einer Gefährdung, die in beiden Lesarten feststeht, ist ein Kurator in beiden Lesarten zu bestellen; fehlt der
    Widerstreit feststehend, in keiner. -/
theorem lesarten_gleich_beispiele :
    kuratorAbs2 .wortlaut true true ja ja ja true = ja ∧ kuratorAbs2 .rechtsprechung true true ja ja ja true = ja ∧
    kuratorAbs2 .wortlaut true true nein ja ja true = nein ∧ kuratorAbs2 .rechtsprechung true true nein ja ja true = nein ∧
    kuratorAbs2 .rechtsprechung true true offen ja ja true = offen := by
  decide

/-- Der Fall des § 277 Abs 2: Kollision mit dem gesetzlichen Vertreter (erster Fall) oder mit einer von demselben Vertreter vertretenen anderen Person (zweiter Fall). -/
inductive FallKollision where
  /-- Erster Fall: Die Interessen widerstreiten denen des gesetzlichen Vertreters. -/
  | mitVertreter
  /-- Zweiter Fall: Die Interessen widerstreiten denen einer ebenfalls von ihm vertretenen anderen Person. -/
  | mitAndererVertretenerPerson
  deriving DecidableEq, Repr

/-- § 277 Abs 2 Satz 2: Im zweiten Fall hat das Gericht für jede der betroffenen Personen einen Kurator zu bestellen (`personen`: Zahl der betroffenen Personen, die der Vertreter vertritt), im ersten einen. -/
def anzahlKuratoren (f : FallKollision) (personen : Nat) : Nat :=
  match f with
  | .mitVertreter => 1
  | .mitAndererVertretenerPerson => personen

/-- **Befund (§ 277 Abs 2 Satz 2 „für jede von ihnen“):** Im zweiten Fall ein Kurator je Person, im ersten genau einer. -/
theorem zweiter_fall_je_person (n : Nat) : anzahlKuratoren .mitAndererVertretenerPerson n = n ∧ anzahlKuratoren .mitVertreter n = 1 := ⟨rfl, rfl⟩

/-- § 277 Abs 2 Satz 2 und RS0006257: Darf der gesetzliche Vertreter in der Angelegenheit vertreten? Im zweiten Fall nie; im ersten nicht mehr, wenn ein Kurator bestellt ist (Angelegenheit scheidet aus
    seinem Aufgabenkreis aus), davor ist es nicht geregelt. -/
def darfVertreter (f : FallKollision) (kuratorBestellt : Bool) : Wertung :=
  match f with
  | .mitAndererVertretenerPerson => nein
  | .mitVertreter => if kuratorBestellt then nein else offen

/-- **Befund (§ 277 Abs 2 Satz 2):** Im zweiten Fall darf der gesetzliche Vertreter keine der genannten Personen vertreten, mit oder ohne bestellten Kurator. -/
theorem zweiter_fall_vertreter_nie (b : Bool) : darfVertreter .mitAndererVertretenerPerson b = nein := rfl

/-- **Befund (RS0006257):** Mit der Bestellung des Kurators scheidet im ersten Fall die Angelegenheit aus dem Aufgabenkreis des gesetzlichen Vertreters aus; davor ist es offen. -/
theorem erster_fall_mit_kurator_nicht : darfVertreter .mitVertreter true = nein ∧ darfVertreter .mitVertreter false = offen := ⟨rfl, rfl⟩

/-! ## § 277 Abs 3: Kurator im Interesse eines Dritten -/

/-- § 277 Abs 3: Im berechtigten Interesse einer dritten Person ist ein Kurator zu bestellen, wenn der Dritte ansonsten an der Durchsetzung seiner Rechte aus seinem Rechtsverhältnis mit einer abwesenden
    oder unbekannten Person (`abwesendOderUnbekannt`) dieser gegenüber gehindert wäre. -/
def kuratorAbs3 (abwesendOderUnbekannt : Bool) (berechtigtesInteresse gehindert : Wertung) : Wertung :=
  und (ofBool abwesendOderUnbekannt) (und berechtigtesInteresse gehindert)

/-- **Befund (§ 277 Abs 3 „abwesenden oder unbekannten“):** Ist die Person weder abwesend noch unbekannt (etwa nur ungeboren), gibt es keinen Kurator im Interesse des Dritten, auch bei berechtigtem Interesse. -/
theorem abs3_nur_abwesend_oder_unbekannt (b g : Wertung) : kuratorAbs3 false b g = nein := by
  cases b <;> cases g <;> rfl

/-- **Befund (§ 277 Abs 3):** Der Kurator ist feststehend zu bestellen genau dann, wenn die Person abwesend oder unbekannt ist und das berechtigte Interesse und die Verhinderung feststehen. -/
theorem abs3_gdw (a : Bool) (b g : Wertung) : kuratorAbs3 a b g = ja ↔ (a = true ∧ b = ja ∧ g = ja) := by
  cases a <;> cases b <;> cases g <;> simp [kuratorAbs3, Wertung.und, ofBool]

/-! ## § 278: Wirkungsbereich -/

/-- Wie die Angelegenheiten des Kurators bezeichnet sind (§ 278). -/
inductive Bezeichnung where
  /-- Eine einzelne, bestimmte Angelegenheit. -/
  | einzelneAngelegenheit
  /-- Eine Art von Angelegenheiten. -/
  | artVonAngelegenheiten
  /-- Alle Angelegenheiten ohne nähere Bezeichnung. -/
  | alleAngelegenheiten
  deriving DecidableEq, Repr

/-- § 278: Das Gericht hat den Kurator mit bestimmt zu bezeichnenden Angelegenheiten zu betrauen. Eine einzelne Angelegenheit ist bestimmt, alle Angelegenheiten nicht; ob eine Art genügt, sagt
    der Wortlaut nicht (`offen`). -/
def betrauungZulaessig278 : Bezeichnung → Wertung
  | .einzelneAngelegenheit => ja
  | .artVonAngelegenheiten => offen
  | .alleAngelegenheiten => nein

/-- **Befund (§ 278):** Einzelne Angelegenheit zulässig, alle Angelegenheiten nicht, Art offen. -/
theorem betrauung_beispiele :
    betrauungZulaessig278 .einzelneAngelegenheit = ja ∧ betrauungZulaessig278 .artVonAngelegenheiten = offen ∧
    betrauungZulaessig278 .alleAngelegenheiten = nein := ⟨rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.Kuratel
