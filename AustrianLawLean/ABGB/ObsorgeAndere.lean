import AustrianLawLean.Grundlagen.Wertung

/-!
# Obsorge anderer Personen: Genehmigung, Ende beim Kinder- und Jugendhilfeträger, Übertragung (§§ 213, 225, 225a, 226 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 213 (`NOR40193007`, Überschrift „Besondere Pflichten und Rechte anderer mit der Obsorge betrauter Personen a) in Angelegenheiten der Pflege und Erziehung“), § 225 (`NOR40193019`, „Änderungen in der Obsorge“), § 225a (`NOR40277958`), § 226 (`NOR40146840`). Die Obsorge einer anderen Person (§§ 204 bis 212) und die Obsorge des Kinder- und Jugendhilfeträgers (§§ 207, 207a) stehen in anderen Paketen und werden hier nur im Text erwähnt; die Genehmigung nach § 167 Abs 2 und 3 betrifft die Eltern. Die Verwaltung des Kindesvermögens (§§ 214, 222 bis 224) steht in `ABGB.KindesvermoegenAufsicht`, die Anlegung von Mündelgeld (§§ 215 bis 217, 221) in `ABGB.MuendelgeldAnlage`, Haftung und Entschädigung (§§ 227 bis 230) in `ABGB.ObsorgeHaftung` und `ABGB.ObsorgeEntschaedigung`.

Zitate:
* **§ 213 Abs 1 ABGB:** „Ist eine andere Person mit der Obsorge betraut, so hat sie, soweit nicht anderes bestimmt ist, in wichtigen, die Person des Kindes betreffenden Angelegenheiten, insbesondere in den Angelegenheiten des § 167 Abs. 2, die Genehmigung des Gerichtes einzuholen. Ohne Genehmigung getroffene Maßnahmen oder Vertretungshandlungen sind unzulässig und unwirksam, sofern nicht Gefahr im Verzug vorliegt.“
* **§ 213 Abs 2 ABGB:** „Einer medizinischen Behandlung, die gewöhnlich mit einer schweren oder nachhaltigen Beeinträchtigung der körperlichen Unversehrtheit oder der Persönlichkeit verbunden ist, kann die mit der Obsorge betraute Person nur zustimmen, wenn ein vom behandelnden Arzt unabhängiger Arzt in einem ärztlichen Zeugnis bestätigt, dass das Kind nicht über die erforderliche Entscheidungsfähigkeit verfügt und die Vornahme der Behandlung zur Wahrung seines Wohles erforderlich ist. Wenn ein solches Zeugnis nicht vorliegt oder das Kind zu erkennen gibt, dass es die Behandlung ablehnt, bedarf die Zustimmung der Genehmigung des Gerichts. Erteilt die mit der Obsorge betraute Person die Zustimmung zu einer medizinischen Behandlung nicht und wird dadurch das Wohl des Kindes gefährdet, so kann das Gericht die Zustimmung ersetzen oder die Obsorge an eine andere Person übertragen.“
* **§ 225 ABGB:** „Die Obsorge des Kinder- und Jugendhilfeträgers (§ 207) endet, sofern der Umstand, der die Eltern von der Ausübung der Obsorge ausgeschlossen hat, weggefallen ist; im ersten Fall des § 207 bedarf es hiezu jedoch der Übertragung der Obsorge an die Eltern durch das Gericht.“
* **§ 225a ABGB:** „(1) Die Obsorge des Kinder- und Jugendhilfeträgers nach § 207a endet, wenn 1. das Kind an eine andere mit der Obsorge betraute Person übergeben wird; 2. sich das Kind nicht nur vorübergehend im Ausland aufhält und der Aufenthaltsort dem Kinder- und Jugendhilfeträger bekannt ist oder 3. der Kinder- und Jugendhilfeträger konkrete Anhaltspunkte dafür hat, dass sich das Kind im Ausland aufhält und die Sicherheitsbehörden um die Ermittlung des Aufenthaltsortes des Kindes ersucht hat. (2) Die Obsorge des Kinder- und Jugendhilfeträgers nach § 207a endet nicht, weil das minderjährige Kind einen Aufenthaltstitel erhält. (3) Der Kinder- und Jugendhilfeträger hat die Übergabe nach Abs. 1 Z 1 zu verweigern, wenn er Zweifel hat, dass sie dem Kindeswohl entspricht. In diesem Fall hat er unverzüglich, jedenfalls innerhalb von acht Tagen, die Übertragung der alleinigen Obsorge an ihn oder eine geeignete dritte Person bei Gericht zu beantragen.“
* **§ 226 ABGB:** „Das Gericht hat die Obsorge an eine andere Person zu übertragen, wenn das Wohl des minderjährigen Kindes dies erfordert, insbesondere wenn die mit der Obsorge betraute Person ihre Verpflichtungen aus § 159 nicht erfüllt, einer der Umstände des § 205 Abs. 2 eintritt oder bekannt wird oder die Person, die bisher mit der Obsorge betraut war, stirbt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 213 (9 Treffer, alle gelesen), § 225, § 225a, § 226 (je kein Treffer), zu § 228 siehe `ABGB.ObsorgeHaftung`. Nicht abgefragt: VwGH und VfGH.
* **Alle Treffer zu § 213 betreffen die Fassung vor dem Kindschafts- und Namensrechts-Änderungsgesetz 2013**, in der § 213 den Jugendwohlfahrtsträger als Sachwalter regelte (zum Beispiel **RS0049050**: »hat gemäß § 213 ABGB das Gericht mangels einer dafür geeigneten Person den Jugendwohlfahrtsträger zu bestellen«; **RS0118441**, **RS0117868**, **RS0118898**, **RS0058522**, **RS0049122**, **RS0047441**). Sie sagen nichts zum geltenden Wortlaut (Genehmigung durch das Gericht, ärztliches Zeugnis) und sind nicht verwertet. **RS0123509** (`ECLI:AT:OGH0002:2008:RS0123509`): »Der Jugendwohlfahrtsträger ist nur subsidiär zu Verwandten, anderen nahestehenden Personen oder sonst besonders geeigneten Personen mit der (Teil-)Obsorge zu betrauen.« Das RIS ordnet ihn den §§ 204 und 209 in der Fassung 2013 zu (nicht dem geltenden § 213); er betrifft die Auswahl und ist nicht Gegenstand dieses Moduls.
* Zu den §§ 225, 225a und 226 fand sich keine Entscheidung; das heißt nicht, dass es keine gibt (nur eine Abfrage zur Norm).

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): Es fand sich keine Entscheidung zum geltenden Text.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 226 sagt „insbesondere wenn“: Ob ein genannter Fall das Erfordernis des Kindeswohls ersetzt oder nur anzeigt, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`LesartBeispiel`) und beweist, wann sie auseinandergehen (`lesarten226_weichen_ab_gdw`).
* § 226 nennt als Fall, dass „die Person, die bisher mit der Obsorge betraut war, stirbt“; ob das auch gilt, wenn eine andere Person weiterhin mit der Obsorge betraut ist, sagt der Wortlaut nicht (das Modell kennt nur die Wertung des Kindeswohls).
* § 225 sagt „im ersten Fall des § 207“; § 207 hat zwei Sätze mit zwei Fällen (das gefundene Kind mit unbekannten Eltern, die minderjährige unverheiratete Mutter). Das Modell liest den ersten Satz als ersten Fall (`Fall207`); nur dafür verlangt § 225 die gerichtliche Übertragung.
* § 213 Abs 2 Satz 2 verbindet das fehlende Zeugnis und die Ablehnung durch das Kind mit „oder“; ob die Ablehnung auch dann zur Genehmigung führt, wenn das Zeugnis vorliegt, sagt der Satz nicht ausdrücklich. Das Modell liest „oder“ wörtlich (`zustimmungsweg`, `ablehnung_fuehrt_zum_gericht`).

## Befunde

* **§ 213 Abs 1: Eine wichtige Maßnahme ohne Genehmigung ist unwirksam, außer bei Gefahr im Verzug (`ohne_genehmigung_unwirksam`, `gefahr_im_verzug_wirksam`, `genehmigt_ist_wirksam`).** Ob die Angelegenheit wichtig ist, ist eine Wertung; steht Genehmigung oder Gefahr im Verzug fest, ist das Ergebnis nie offen (`feststehend_nie_offen`).
* **§ 213 Abs 2: Bei schwerer Behandlung genügt die Zustimmung nur mit Zeugnis und ohne Ablehnung des Kindes, sonst braucht sie das Gericht (`zustimmungsweg`, `ohne_zeugnis_gericht`, `ablehnung_fuehrt_zum_gericht`, `mit_zeugnis_ohne_ablehnung_genuegt`);** das Gericht kann nur bei Verweigerung und Gefährdung des Kindeswohls eingreifen (`gericht_kann_eingreifen`).
* **§ 225: Die Obsorge des Trägers endet bei Wegfall des Umstands; beim gefundenen Kind erst mit gerichtlicher Übertragung (`endet225_ohne_wegfall_nie`, `gefunden_braucht_gericht`, `minderjaehrige_mutter_endet_mit_wegfall`).**
* **§ 225a: Die Obsorge nach § 207a endet bei Übergabe, bei bekanntem Aufenthalt im Ausland oder bei Anhaltspunkten samt Ersuchen; der Aufenthaltstitel ändert nichts (`endet225a_gdw`, `aufenthaltstitel_beendet_nicht`); die Antragsfrist des Abs 3 ist höchstens acht Tage (`antragsfrist_grenze`).**
* **§ 226: Die Übertragung ist bei Erfordernis des Kindeswohls geboten (Pflicht, kein Ermessen); die Lesarten zu „insbesondere“ gehen genau dann auseinander, wenn ein genannter Fall vorliegt und das Erfordernis nicht feststeht (`lesarten226_weichen_ab_gdw`).**

**Annahmen:** (1) Ob eine Angelegenheit wichtig ist, ob eine Behandlung gewöhnlich schwer oder nachhaltig beeinträchtigt, ob das Kindeswohl eine Übertragung erfordert und ob es gefährdet ist, sind Wertungen (`Wertung`), nie vorbelegt. (2) Zeugnis, Ablehnung, Genehmigung, Gefahr im Verzug und die Tatsachen der §§ 225, 225a sind Tatsachen der Eingabe ohne Voreinstellung. (3) „Eine Frist von acht Tagen“ wird als ganze Tage gezählt.

## Nicht modelliert

* § 213: Welche Angelegenheiten „wichtig“ sind (außer der Verweisung auf § 167 Abs 2), das Verfahren der gerichtlichen Genehmigung, die Ersetzung der Zustimmung im Einzelnen (Abs 2 Satz 3) und der Inhalt des ärztlichen Zeugnisses; die Entscheidungsfähigkeit des Kindes selbst (siehe die Module zur Einwilligung des Kindes und zur Behandlung im Erwachsenenschutz).
* § 225: Das Verfahren der Übertragung an die Eltern. § 225a: der Begriff des Aufenthaltsortes und der Aufenthaltstitel nach dem Fremdenrecht; die Folgen der Antragstellung.
* § 226: Die Auswahl der anderen Person (§ 205), das Verfahren und die Auswirkung auf Unterhalt und Kontakte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 213, 225, 225a, 226 ABGB | `ohne_genehmigung_unwirksam`, `gefahr_im_verzug_wirksam`, `ohne_zeugnis_gericht`, `endet225a_gdw`, `antragsfrist_grenze`, `lesarten226_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.ObsorgeAndere

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 213 Abs 1: Genehmigung des Gerichts in wichtigen Angelegenheiten -/

/-- Eine Maßnahme der mit der Obsorge betrauten anderen Person in einer Angelegenheit der Pflege und Erziehung (§ 213 Abs 1). Keine Voreinstellungen. -/
structure Massnahme where
  /-- Wichtige, die Person des Kindes betreffende Angelegenheit (insbesondere die des § 167 Abs 2). Wertung. -/
  wichtig : Wertung
  /-- Das Gesetz bestimmt für diese Angelegenheit anderes („soweit nicht anderes bestimmt ist“). -/
  anderesBestimmt : Bool
  /-- Das Gericht hat die Maßnahme genehmigt. -/
  genehmigt : Bool
  /-- Gefahr im Verzug liegt vor. -/
  gefahrImVerzug : Bool
  deriving DecidableEq, Repr

/-- Wirkung der Maßnahme nach § 213 Abs 1 Satz 2. -/
inductive Wirkung where
  /-- Die Maßnahme ist wirksam (und zulässig). -/
  | wirksam
  /-- Die Maßnahme ist unzulässig und unwirksam. -/
  | unwirksam
  /-- Es hängt davon ab, ob die Angelegenheit wichtig ist (Wertung offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 213 Abs 1: Genehmigung ist nötig in wichtigen Angelegenheiten, soweit nicht anderes bestimmt ist. -/
def Massnahme.genehmigungNoetig (m : Massnahme) : Wertung :=
  if m.anderesBestimmt then nein else m.wichtig

/-- § 213 Abs 1 Satz 2: Ohne Genehmigung getroffene Maßnahmen sind unwirksam, sofern nicht Gefahr im Verzug vorliegt. Feststehende Genehmigung oder Gefahr im Verzug
    geht vor einer offenen Wertung. -/
def Massnahme.wirkung (m : Massnahme) : Wirkung :=
  if m.genehmigt || m.gefahrImVerzug then .wirksam
  else match m.genehmigungNoetig with
    | .ja => .unwirksam
    | .nein => .wirksam
    | .offen => .offen

/-- **Befund (§ 213 Abs 1):** Eine wichtige Maßnahme ohne Genehmigung und ohne Gefahr im Verzug ist unwirksam. -/
theorem ohne_genehmigung_unwirksam (m : Massnahme) (hw : m.wichtig = ja) (ha : m.anderesBestimmt = false)
    (hg : m.genehmigt = false) (hv : m.gefahrImVerzug = false) : m.wirkung = .unwirksam := by
  obtain ⟨w, a, g, v⟩ := m
  simp_all [Massnahme.wirkung, Massnahme.genehmigungNoetig]

/-- **Befund (§ 213 Abs 1):** Bei Gefahr im Verzug ist die Maßnahme auch ohne Genehmigung wirksam. -/
theorem gefahr_im_verzug_wirksam (m : Massnahme) (hv : m.gefahrImVerzug = true) : m.wirkung = .wirksam := by
  obtain ⟨w, a, g, v⟩ := m
  simp_all [Massnahme.wirkung]

/-- **Befund (§ 213 Abs 1):** Mit Genehmigung ist die Maßnahme wirksam. -/
theorem genehmigt_ist_wirksam (m : Massnahme) (hg : m.genehmigt = true) : m.wirkung = .wirksam := by
  obtain ⟨w, a, g, v⟩ := m
  simp_all [Massnahme.wirkung]

/-- **Befund (feststehend schlägt offen):** Steht Genehmigung oder Gefahr im Verzug fest, ist das Ergebnis nie offen, auch wenn die Wichtigkeit offen ist. -/
theorem feststehend_nie_offen (m : Massnahme) (h : m.genehmigt = true ∨ m.gefahrImVerzug = true) : m.wirkung ≠ .offen := by
  obtain ⟨w, a, g, v⟩ := m
  rcases h with h | h <;> simp_all [Massnahme.wirkung]

/-- **Befund (§ 213 Abs 1):** Wo das Gesetz anderes bestimmt, braucht die Maßnahme diese Genehmigung nicht; ist die Angelegenheit nicht wichtig, ebenso nicht. -/
theorem nicht_wichtig_wirksam (m : Massnahme) (h : m.wichtig = nein ∨ m.anderesBestimmt = true) : m.wirkung = .wirksam := by
  obtain ⟨w, a, g, v⟩ := m
  rcases h with h | h <;> cases g <;> cases v <;> simp_all [Massnahme.wirkung, Massnahme.genehmigungNoetig]

/-- Beispiele (alle Ausgänge): unwirksam, wirksam durch Genehmigung, wirksam bei Gefahr im Verzug, offen. -/
theorem massnahme_beispiele :
    (Massnahme.mk ja false false false).wirkung = .unwirksam ∧
    (Massnahme.mk ja false true false).wirkung = .wirksam ∧
    (Massnahme.mk ja false false true).wirkung = .wirksam ∧
    (Massnahme.mk offen false false false).wirkung = .offen ∧
    (Massnahme.mk ja true false false).wirkung = .wirksam := by
  decide

/-! ## § 213 Abs 2: Zustimmung zu einer schweren medizinischen Behandlung -/

/-- Wie die Zustimmung der mit der Obsorge betrauten Person zu einer Behandlung zustande kommt (§ 213 Abs 2). -/
inductive Zustimmungsweg where
  /-- Die Zustimmung der mit der Obsorge betrauten Person genügt. -/
  | zustimmungGenuegt
  /-- Die Zustimmung bedarf der Genehmigung des Gerichts. -/
  | gerichtsgenehmigung
  /-- Es hängt davon ab, ob die Behandlung gewöhnlich schwer oder nachhaltig beeinträchtigt (Wertung offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 213 Abs 2 Satz 1 und 2: Bei einer Behandlung, die gewöhnlich mit schwerer oder nachhaltiger Beeinträchtigung verbunden ist, kann die Person nur mit einem
    Zeugnis des unabhängigen Arztes zustimmen; fehlt es oder lehnt das Kind ab, bedarf die Zustimmung der Genehmigung des Gerichts. -/
def zustimmungsweg (schwer : Wertung) (zeugnis ablehnung : Bool) : Zustimmungsweg :=
  if zeugnis && !ablehnung then .zustimmungGenuegt
  else match schwer with
    | .ja => .gerichtsgenehmigung
    | .nein => .zustimmungGenuegt
    | .offen => .offen

/-- **Befund (§ 213 Abs 2 Satz 2):** Ohne Zeugnis braucht die Zustimmung zu einer schweren Behandlung das Gericht. -/
theorem ohne_zeugnis_gericht (ablehnung : Bool) : zustimmungsweg ja false ablehnung = .gerichtsgenehmigung := by
  cases ablehnung <;> rfl

/-- **Befund (§ 213 Abs 2 Satz 2):** Lehnt das Kind die schwere Behandlung ab, braucht die Zustimmung das Gericht, auch mit Zeugnis. -/
theorem ablehnung_fuehrt_zum_gericht (zeugnis : Bool) : zustimmungsweg ja zeugnis true = .gerichtsgenehmigung := by
  cases zeugnis <;> rfl

/-- **Befund (§ 213 Abs 2 Satz 1):** Mit Zeugnis und ohne Ablehnung genügt die Zustimmung (auch wenn offen ist, ob die Behandlung schwer ist). -/
theorem mit_zeugnis_ohne_ablehnung_genuegt (s : Wertung) : zustimmungsweg s true false = .zustimmungGenuegt := by
  cases s <;> rfl

/-- **Befund (§ 213 Abs 2):** Eine nicht schwere Behandlung braucht keine besonderen Voraussetzungen. -/
theorem nicht_schwer_genuegt (z a : Bool) : zustimmungsweg nein z a = .zustimmungGenuegt := by
  cases z <;> cases a <;> rfl

/-- § 213 Abs 2 Satz 3: Verweigert die Person die Zustimmung und wird dadurch das Wohl des Kindes gefährdet, kann das Gericht die Zustimmung ersetzen oder die
    Obsorge übertragen. Ob das Wohl gefährdet wird, ist eine Wertung. -/
def gerichtKannEingreifen (verweigert : Bool) (gefaehrdet : Wertung) : Wertung :=
  und (ofBool verweigert) gefaehrdet

/-- **Befund (§ 213 Abs 2 Satz 3):** Ohne Verweigerung kann das Gericht nicht nach Satz 3 eingreifen; bei Verweigerung und feststehender Gefährdung kann es. -/
theorem gericht_kann_eingreifen (g : Wertung) :
    gerichtKannEingreifen false g = nein ∧ gerichtKannEingreifen true ja = ja ∧ gerichtKannEingreifen true nein = nein := by
  cases g <;> exact ⟨rfl, rfl, rfl⟩

/-- Beispiele (alle Ausgänge von `zustimmungsweg`). -/
theorem zustimmungsweg_beispiele :
    zustimmungsweg ja true false = .zustimmungGenuegt ∧ zustimmungsweg ja false false = .gerichtsgenehmigung ∧
    zustimmungsweg offen false false = .offen ∧ zustimmungsweg nein false true = .zustimmungGenuegt := by
  decide

/-! ## § 225: Ende der Obsorge des Kinder- und Jugendhilfeträgers (§ 207) -/

/-- Die zwei Fälle des § 207, in denen der Träger mit der Obsorge betraut ist. -/
inductive Fall207 where
  /-- Satz 1: Ein minderjähriges Kind wird im Inland gefunden und die Eltern sind unbekannt. -/
  | kindGefunden
  /-- Satz 2: Ein Kind wird im Inland geboren und die unverheiratete Mutter ist minderjährig (Vermögensverwaltung und Vertretung). -/
  | mutterMinderjaehrig
  deriving DecidableEq, Repr

/-- § 225: Die Obsorge des Trägers endet, wenn der Umstand weggefallen ist; im ersten Fall des § 207 bedarf es der gerichtlichen Übertragung an die Eltern. -/
def endet225 (f : Fall207) (umstandWeggefallen gerichtUebertragt : Bool) : Bool :=
  umstandWeggefallen && (match f with
    | .kindGefunden => gerichtUebertragt
    | .mutterMinderjaehrig => true)

/-- **Befund (§ 225):** Solange der Umstand besteht, endet die Obsorge des Trägers nicht. -/
theorem endet225_ohne_wegfall_nie (f : Fall207) (g : Bool) : endet225 f false g = false := by
  cases f <;> rfl

/-- **Befund (§ 225):** Beim gefundenen Kind endet die Obsorge erst mit der gerichtlichen Übertragung an die Eltern, auch wenn der Umstand weggefallen ist. -/
theorem gefunden_braucht_gericht : endet225 .kindGefunden true false = false ∧ endet225 .kindGefunden true true = true := by
  decide

/-- **Befund (§ 225):** Bei der minderjährigen Mutter endet die Obsorge mit dem Wegfall des Umstands, ohne gerichtliche Übertragung. -/
theorem minderjaehrige_mutter_endet_mit_wegfall (g : Bool) : endet225 .mutterMinderjaehrig true g = true := by
  cases g <;> rfl

/-! ## § 225a: Ende der Obsorge des Trägers nach § 207a -/

/-- Die Tatsachen des § 225a Abs 1 und 2. Keine Voreinstellungen. -/
structure Lage225a where
  /-- Z 1: Das Kind wird an eine andere mit der Obsorge betraute Person übergeben. -/
  uebergeben : Bool
  /-- Z 2: Das Kind hält sich nicht nur vorübergehend im Ausland auf. -/
  imAuslandDauernd : Bool
  /-- Z 2: Der Aufenthaltsort ist dem Träger bekannt. -/
  ortBekannt : Bool
  /-- Z 3: Der Träger hat konkrete Anhaltspunkte, dass sich das Kind im Ausland aufhält. -/
  anhaltspunkteAusland : Bool
  /-- Z 3: Der Träger hat die Sicherheitsbehörden um die Ermittlung des Aufenthaltsortes ersucht. -/
  behoerdenErsucht : Bool
  /-- Abs 2: Das Kind hat einen Aufenthaltstitel erhalten. -/
  aufenthaltstitel : Bool
  deriving DecidableEq, Repr

/-- § 225a Abs 1 Z 1 bis 3: Die Obsorge des Trägers endet bei Übergabe, bei dauerndem Auslandsaufenthalt mit bekanntem Ort oder bei Anhaltspunkten und Ersuchen. -/
def Lage225a.endet (l : Lage225a) : Bool :=
  l.uebergeben || (l.imAuslandDauernd && l.ortBekannt) || (l.anhaltspunkteAusland && l.behoerdenErsucht)

/-- **Befund (§ 225a Abs 1):** Die Obsorge endet genau dann, wenn eine der drei Ziffern erfüllt ist. -/
theorem endet225a_gdw (l : Lage225a) :
    l.endet = true ↔ (l.uebergeben = true ∨ (l.imAuslandDauernd = true ∧ l.ortBekannt = true) ∨
      (l.anhaltspunkteAusland = true ∧ l.behoerdenErsucht = true)) := by
  simp [Lage225a.endet, Bool.or_eq_true, Bool.and_eq_true, or_assoc]

/-- **Befund (§ 225a Abs 2):** Ein Aufenthaltstitel beendet die Obsorge nicht und verhindert das Ende auch nicht: Das Ergebnis hängt nicht von ihm ab. -/
theorem aufenthaltstitel_beendet_nicht (l : Lage225a) (b : Bool) : { l with aufenthaltstitel := b }.endet = l.endet := rfl

/-- **Befund (§ 225a Abs 1 Z 2 und 3):** Ohne bekannten Ort und ohne Ersuchen endet die Obsorge durch den Auslandsaufenthalt allein nicht. -/
theorem ausland_allein_beendet_nicht (l : Lage225a) (hu : l.uebergeben = false) (ho : l.ortBekannt = false) (hb : l.behoerdenErsucht = false) :
    l.endet = false := by
  simp [Lage225a.endet, hu, ho, hb]

/-- § 225a Abs 3: Der Träger hat die Übergabe zu verweigern, wenn er Zweifel hat, dass sie dem Kindeswohl entspricht. -/
def uebergabeZuVerweigern (zweifel : Bool) : Bool := zweifel

/-- § 225a Abs 3 Satz 2: Der Antrag auf Übertragung der alleinigen Obsorge ist unverzüglich, jedenfalls innerhalb von acht Tagen zu stellen (ganze Tage). -/
def antragRechtzeitig (tage : Nat) : Bool := decide (tage ≤ 8)

/-- **Befund (§ 225a Abs 3):** Acht Tage sind noch rechtzeitig, neun nicht (Grenzfall beidseitig). -/
theorem antragsfrist_grenze : antragRechtzeitig 8 = true ∧ antragRechtzeitig 9 = false ∧ antragRechtzeitig 0 = true := by
  decide

/-- Beispiele (Nicht-Leerheit): jede Ziffer allein beendet, keine tut es nicht; die Verweigerung folgt dem Zweifel. -/
theorem lage225a_beispiele :
    (Lage225a.mk true false false false false false).endet = true ∧
    (Lage225a.mk false true true false false false).endet = true ∧
    (Lage225a.mk false false false true true true).endet = true ∧
    (Lage225a.mk false true false true false true).endet = false ∧
    uebergabeZuVerweigern true = true ∧ uebergabeZuVerweigern false = false := by
  decide

/-! ## § 226: Übertragung der Obsorge an eine andere Person -/

/-- Die in § 226 genannten Fälle („insbesondere wenn …“). -/
inductive Anlass where
  /-- Die mit der Obsorge betraute Person erfüllt ihre Verpflichtungen aus § 159 nicht. -/
  | pflichtverletzung
  /-- Einer der Umstände des § 205 Abs 2 tritt ein oder wird bekannt. -/
  | ausschlussgrund205
  /-- Die Person, die bisher mit der Obsorge betraut war, stirbt. -/
  | tod
  /-- Kein genannter Fall. -/
  | keiner
  deriving DecidableEq, Repr

/-- Wie „insbesondere“ in § 226 gelesen wird (siehe Wortlautfragen). -/
inductive LesartBeispiel where
  /-- Die genannten Fälle zeigen das Erfordernis des Kindeswohls nur an; es muss feststehen. -/
  | indiz
  /-- Ein genannter Fall genügt für die Pflicht zur Übertragung. -/
  | genuegt
  deriving DecidableEq, Repr

/-- § 226: Das Gericht hat die Obsorge zu übertragen, wenn das Wohl des Kindes dies erfordert (`ja`: Pflicht; `nein`: keine Pflicht nach § 226; `offen`). -/
def uebertragung226 (l : LesartBeispiel) (erfordert : Wertung) (a : Anlass) : Wertung :=
  match l with
  | .indiz => erfordert
  | .genuegt => if a = .keiner then erfordert else ja

/-- **Befund (§ 226):** Die Lesarten gehen genau dann auseinander, wenn ein genannter Fall vorliegt und das Erfordernis des Kindeswohls nicht feststeht als `ja`. -/
theorem lesarten226_weichen_ab_gdw (erfordert : Wertung) (a : Anlass) :
    uebertragung226 .indiz erfordert a ≠ uebertragung226 .genuegt erfordert a ↔ (a ≠ .keiner ∧ erfordert ≠ ja) := by
  cases a <;> cases erfordert <;> simp [uebertragung226]

/-- **Befund (§ 226):** Steht das Erfordernis des Kindeswohls fest, gehen die Lesarten nicht auseinander. -/
theorem erfordert_feststehend_lesarten_gleich (a : Anlass) :
    uebertragung226 .indiz ja a = uebertragung226 .genuegt ja a ∧ uebertragung226 .indiz nein .keiner = uebertragung226 .genuegt nein .keiner := by
  cases a <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 226):** In beiden Lesarten besteht keine Pflicht, wenn feststeht, dass das Wohl keine Übertragung erfordert und kein Fall genannt ist. -/
theorem kein_anlass_kein_erfordernis (l : LesartBeispiel) : uebertragung226 l nein .keiner = nein := by
  cases l <;> rfl

/-- Beispiele: Ein Todesfall mit offenem Erfordernis ist nach der Lesart `genuegt` eine Pflicht, nach `indiz` offen. -/
theorem uebertragung226_beispiele :
    uebertragung226 .genuegt offen .tod = ja ∧ uebertragung226 .indiz offen .tod = offen ∧
    uebertragung226 .indiz ja .keiner = ja ∧ uebertragung226 .genuegt nein .pflichtverletzung = ja := by
  decide

end AustrianLawLean.ABGB.ObsorgeAndere
