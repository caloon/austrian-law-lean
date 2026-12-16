import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Befangenheit

/-!
# Allgemeine Bestimmungen (§§ 1 bis 6 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 1 (`NOR40147914`), § 2 (`NOR40147915`), § 3 (`NOR40196843`), § 4 (`NOR40147917`), § 5 (`NOR40147918`), § 6 (`NOR40147919`).

Zitate:
* **§ 1 VwGVG:**
  * § 1: „Dieses Bundesgesetz regelt das Verfahren der Verwaltungsgerichte mit Ausnahme des Bundesfinanzgerichtes.“
* **§ 2 VwGVG:**
  * § 2: „Soweit die Bundes- oder Landesgesetze nicht die Entscheidung durch den Senat vorsehen, entscheidet das Verwaltungsgericht durch Einzelrichter (Rechtspfleger).“
* **§ 3 VwGVG:**
  * § 3 Abs 1: „Sofern die Rechtssache nicht zur Zuständigkeit des Bundesverwaltungsgerichtes gehört, ist in Rechtssachen in den Angelegenheiten, in denen die Vollziehung Landessache ist, das Verwaltungsgericht im Land zuständig.“
  * § 3 Abs 2 Satz 1: „Im Übrigen richtet sich die örtliche Zuständigkeit in Rechtssachen, die nicht zur Zuständigkeit des Bundesverwaltungsgerichtes gehören,“
  * § 3 Abs 2 Z 1: „in den Fällen des Art. 130 Abs. 1 Z 1 und 3 des Bundes-Verfassungsgesetzes – B-VG, BGBl. Nr. 1/1930, nach § 3 Z 1, 2 und 3 mit Ausnahme des letzten Halbsatzes des Allgemeinen Verwaltungsverfahrensgesetzes 1991 – AVG, BGBl. Nr. 51/1991, in Verwaltungsstrafsachen jedoch nach dem Sitz der Behörde, die den Bescheid erlassen bzw. nicht erlassen hat;“
  * § 3 Abs 2 Z 2: „in den Fällen des Art. 130 Abs. 1 Z 2 B-VG nach dem Ort, an dem die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt begonnen wurde, wenn diese jedoch im Ausland ausgeübt wurde, danach, wo das ausübende Organ die Bundesgrenze überschritten hat;“
  * § 3 Abs 2 Z 3: „in den Fällen des Art. 130 Abs. 2 Z 1 B-VG nach dem Ort, an dem das Verhalten gesetzt wurde.“
  * § 3 Abs 3: „Lässt sich die Zuständigkeit nicht gemäß Abs. 1 oder 2 bestimmen, ist das Verwaltungsgericht im Land Wien zuständig.“
* **§ 4 VwGVG:**
  * § 4 Abs 1: „Die Verwaltungsgerichte haben einander Rechtshilfe zu leisten.“
  * § 4 Abs 2 Satz 1: „Das Ersuchen um Rechtshilfe ist an das Verwaltungsgericht zu stellen, in dessen Sprengel die Amtshandlung vorgenommen werden soll.“
  * § 4 Abs 2 Satz 2: „Es ist abzulehnen, wenn das ersuchte Verwaltungsgericht zu der betreffenden Handlung örtlich unzuständig ist.“
  * § 4 Abs 3: „Wird ein Rechtshilfeersuchen an ein unzuständiges Verwaltungsgericht gerichtet und ist diesem die Bestimmung des zuständigen Verwaltungsgerichtes möglich, so hat es das Ersuchen an dieses weiterzuleiten.“
  * § 4 Abs 4: „Auf Rechtshilfeersuchen anderer inländischer Gerichte sind die Abs. 1 bis 3 sinngemäß anzuwenden.“
* **§ 5 VwGVG:**
  * § 5 Abs 1: „Ausländischen Gerichten und Behörden ist Rechtshilfe nach den bestehenden Staatsverträgen, mangels solcher unter der Voraussetzung der Gegenseitigkeit zu leisten.“
  * § 5 Abs 2 Satz 1: „Die Rechtshilfe ist abzulehnen:“
  * § 5 Abs 2 Z 1: „wenn die von dem ersuchenden Gericht oder der ersuchenden Behörde begehrte Handlung nicht in die Zuständigkeit der Verwaltungsgerichte fällt; sollte die begehrte Handlung in die Zuständigkeit anderer inländischer Behörden oder Gerichte fallen, kann das ersuchte Verwaltungsgericht das Ersuchen an die zuständige Behörde bzw. das zuständige Gericht weiterleiten;“
  * § 5 Abs 2 Z 2: „wenn sie unzulässig ist.“
  * § 5 Abs 2 Schlussteil: „Über die Ablehnung ist das ersuchende Gericht oder die ersuchende Behörde unter Angabe der Gründe zu unterrichten.“
* **§ 6 VwGVG:**
  * § 6: „Mitglieder des Verwaltungsgerichtes, fachkundige Laienrichter und Rechtspfleger haben sich unter Anzeige an den Präsidenten der Ausübung ihres Amtes wegen Befangenheit zu enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 1 bis § 6 je 0 Treffer. Nicht abgefragt: VwGH und VfGH. 0 Treffer
heißt nur, dass im RIS (Justiz) unter „VwGVG §1“ bis „VwGVG §6“ nichts verzeichnet ist. Zur Befangenheit nach § 6 führt das Modul
`AVG.Befangenheit` den VwGH-Rechtssatz Ra 2026/01/0124 an, wonach § 7 AVG auf die Verwaltungsgerichte sinngemäß anzuwenden ist; das
Modul bildet diese Verbindung für § 6 ab (`enthaltungNachAvg`).

## Spannungen

**Wortlautfragen, die das Modell nicht entscheidet:**
* **§ 4 Abs 2 Satz 2 gegen Abs 3:** Satz 2 verlangt, ein Ersuchen abzulehnen, wenn das ersuchte Verwaltungsgericht örtlich
  unzuständig ist; Abs 3 verlangt, ein Ersuchen an ein unzuständiges Verwaltungsgericht weiterzuleiten, wenn die Bestimmung des
  zuständigen möglich ist. Beide Regeln betreffen denselben Fall. Das Modul führt beide Lesarten als Parameter
  (`Lesart`) und beweist, wo sie sich unterscheiden (`lesarten_unterscheiden_sich_genau_bei_bestimmbarer_unzustaendigkeit`).
* **§ 3 Abs 2 Z 1 verweist auf § 3 AVG, § 17 schließt § 3 AVG aus:** § 17 VwGVG nimmt die §§ 1 bis 5 AVG von der Anwendung auf
  das Verfahren vor dem Verwaltungsgericht aus, § 3 Abs 2 Z 1 VwGVG bestimmt die örtliche Zuständigkeit aber „nach § 3 Z 1, 2 und
  3 mit Ausnahme des letzten Halbsatzes“ AVG. Das Modell liest das als Verweis auf den Ort, den diese Ziffern des AVG
  bezeichnen (Eingabe `ortNachAvg3`), nicht als Anwendung des AVG.
* **§ 2 „Einzelrichter (Rechtspfleger)“:** Der Klammerzusatz sagt nicht, ob der Rechtspfleger neben dem Einzelrichter oder an
  seiner Stelle entscheidet; das Modell trifft darüber keine Aussage.

## Befunde

* **Das Bundesfinanzgericht ist ausgenommen (`bundesfinanzgericht_ausgenommen`):** Für Bundesverwaltungsgericht und
  Landesverwaltungsgerichte regelt das Gesetz das Verfahren.
* **Ohne Sondergesetz entscheidet der Einzelrichter (`besetzung_beispiele`).**
* **Die örtliche Zuständigkeit der Landesverwaltungsgerichte (`zustaendigkeit_beispiele`):** Bei Landessachen entscheidet das
  Land der Vollziehung (Abs 1 geht Abs 2 vor, `landessache_geht_vor`), sonst der Ort nach Abs 2, und wo sich nichts
  bestimmen lässt, Wien (Abs 3, `ohne_anknuepfung_wien`). Hat die Rechtssache zum Bundesverwaltungsgericht zu gehören, sagt § 3
  nichts (`bvwg_schlaegt_alles`); ist das offen, bleibt es offen (`zustaendigkeit_monoton`).
* **Verwaltungsstrafsachen knüpfen am Sitz der Behörde an, nicht am AVG-Ort (`strafsache_sitz_der_behoerde`).**
* **Bei Auslandsbezug zählt der Grenzübertritt (`zwangsgewalt_im_ausland_grenze`).**
* **Rechtshilfe unter Verwaltungsgerichten:** Ein örtlich zuständiges Gericht leistet, ein unzuständiges lehnt ab oder leitet
  weiter, je nach Lesart; wer das Ersuchen stellt (Verwaltungsgericht oder anderes inländisches Gericht), ändert nichts
  (`ersuchender_unerheblich`).
* **Ausländische Rechtshilfe:** Feststehende Ablehnungsgründe gehen vor offenen Voraussetzungen
  (`unzustaendigkeit_schlaegt_offene_gegenseitigkeit`); fehlen Staatsvertrag und Gegenseitigkeit, besteht keine Pflicht,
  was das Gesetz nicht als „Ablehnung“ bezeichnet (`keine_leistungspflicht_ohne_vertrag_und_gegenseitigkeit`).
* **Befangenheit:** Wer befangen ist, enthält sich unter Anzeige an den Präsidenten; ob jemand befangen ist, beantwortet § 7
  AVG (`z1_genuegt_fuer_enthaltung`).

**Annahmen:** Welche Rechtssachen zum Bundesverwaltungsgericht gehören, ist Eingabe (Wertung `zustaendigBVwG`; Art 131 B-VG ist
nicht Teil des Moduls). Die Orte (Sitz der Behörde, Beginn der Zwangsgewalt, Grenzübertritt, Ort des Verhaltens, Ort nach § 3
AVG) liefert der Aufrufer als Land; wo ein Ort nicht bestimmbar ist, steht `none`.

## Nicht modelliert

Jede Stelle der §§ 1 bis 6 ist einer Definition zugeordnet (`@key`). Nicht mitgerechnet sind:
* Die Zuständigkeit des Bundesverwaltungsgerichts selbst (Art 131 B-VG, andere Gesetze): Eingabe `zustaendigBVwG`.
* Das Verfahren der Weiterleitung und der Unterrichtung (wer, wie, wann): § 4 Abs 3 und § 5 Abs 2 nennen keine Frist und keine
  Form; das Modell sagt nur, dass weitergeleitet bzw. unterrichtet wird.
* Der Rechtspfleger im Klammerzusatz des § 2 und die Anzeige an den Präsidenten (§ 6) als Vorgang.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 38 Mutanten, 26 gültig (12 ungültig, weil sie nicht übersetzen), alle 26 getötet, keiner überlebt. Sieben Sätze (`landessache_geht_vor`, `ohne_anknuepfung_wien`, `verhalten_ort_des_verhaltens`, `zustaendigkeit_monoton`, `ersuchender_unerheblich`, `auslaendischeRechtshilfe_monoton`, `person_unerheblich`) brechen für sich keinen Mutanten: Es sind für alle Eingaben geltende Aussagen (Vorrang, Unerheblichkeit, Monotonie), deren denkbare Fehler schon an den Beispielsätzen scheitern. `enthaltungNachAvg` hat keinen gültigen Mutanten, weil sie nur die Folgerung aus `AVG.Befangenheit.befangen` weiterreicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1–6 VwGVG (Zuständigkeit, Rechtshilfe, Enthaltung) | `landessache_geht_vor`, `bvwg_schlaegt_alles`, `zustaendigkeit_monoton`, `lesarten_unterscheiden_sich_genau_bei_bestimmbarer_unzustaendigkeit`, `enthaltung_monoton_exakt`, `z1_genuegt_fuer_enthaltung`

namespace AustrianLawLean.VwGVG.AllgemeineBestimmungen

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt flach_monoton_exakt exakt_wertung)

/-! ## Anwendungsbereich und Besetzung (§§ 1, 2) -/

/-- Die Verwaltungsgerichte des Bundes und der Länder samt dem Bundesfinanzgericht, soweit § 1 sie unterscheidet. -/
inductive Gericht where
  /-- Bundesverwaltungsgericht. -/
  | bundesverwaltungsgericht
  /-- Ein Landesverwaltungsgericht. -/
  | landesverwaltungsgericht
  /-- Bundesfinanzgericht. -/
  | bundesfinanzgericht
  deriving DecidableEq, Repr

/-- § 1 VwGVG: Das Gesetz regelt das Verfahren der Verwaltungsgerichte mit Ausnahme des Bundesfinanzgerichtes.
    @key p1/t1 -/
def regeltVerfahren : Gericht → Bool
  | .bundesverwaltungsgericht => true
  | .landesverwaltungsgericht => true
  | .bundesfinanzgericht => false

/-- Befund (§ 1): Bundesverwaltungsgericht und Landesverwaltungsgerichte sind erfasst, das Bundesfinanzgericht nicht. -/
theorem bundesfinanzgericht_ausgenommen :
    regeltVerfahren .bundesverwaltungsgericht = true ∧ regeltVerfahren .landesverwaltungsgericht = true ∧
    regeltVerfahren .bundesfinanzgericht = false := by
  decide

/-- Die Besetzung des Verwaltungsgerichts. -/
inductive Besetzung where
  /-- Einzelrichter. -/
  | einzelrichter
  /-- Senat. -/
  | senat
  deriving DecidableEq, Repr

/-- § 2 VwGVG: Sieht ein Bundes- oder Landesgesetz die Entscheidung durch den Senat vor (`senatVorgesehen`), entscheidet der
    Senat, sonst der Einzelrichter. Der Rechtspfleger im Klammerzusatz ist nicht modelliert (siehe Spannungen).
    @key p2/t1 -/
def besetzung (senatVorgesehen : Bool) : Besetzung :=
  if senatVorgesehen then .senat else .einzelrichter

/-- Befund (§ 2): Ohne Senatsvorschrift entscheidet der Einzelrichter, mit ihr der Senat. -/
theorem besetzung_beispiele : besetzung false = .einzelrichter ∧ besetzung true = .senat := by decide

/-! ## Örtliche Zuständigkeit (§ 3) -/

/-- Der Gegenstand der Beschwerde nach Art 130 B-VG (für die örtliche Zuständigkeit). -/
inductive Gegenstand where
  /-- Bescheid (Art 130 Abs 1 Z 1 B-VG). -/
  | bescheid
  /-- Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt (Art 130 Abs 1 Z 2 B-VG). -/
  | zwangsgewalt
  /-- Verletzung der Entscheidungspflicht (Art 130 Abs 1 Z 3 B-VG). -/
  | saeumnis
  /-- Verhalten einer Behörde in Vollziehung der Gesetze (Art 130 Abs 2 Z 1 B-VG). -/
  | verhalten
  deriving DecidableEq, Repr

/-- Ergebnis der Bestimmung der örtlichen Zuständigkeit. -/
inductive Zustaendigkeit where
  /-- Die Rechtssache gehört zum Bundesverwaltungsgericht; § 3 bestimmt nur die Zuständigkeit der Landesverwaltungsgerichte. -/
  | nichtNachParagraf3
  /-- Das Landesverwaltungsgericht des Landes ist zuständig. -/
  | landesverwaltungsgericht (land : Bundesland)
  /-- Ob die Rechtssache zum Bundesverwaltungsgericht gehört, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Zustaendigkeit := Verfeinerbar.flach Zustaendigkeit.offen

/-- Die Anknüpfungstatsachen des § 3. Keine Voreinstellung: alle Felder setzt der Aufrufer. -/
structure Lage where
  /-- Gehört die Rechtssache zum Bundesverwaltungsgericht (Wertung, außerhalb des Moduls)? -/
  zustaendigBVwG : Wertung
  /-- `some l`: Die Vollziehung ist Landessache (Abs 1), im Land `l`. -/
  landessache : Option Bundesland
  /-- Gegenstand der Beschwerde (Abs 2 Z 1 bis 3). -/
  gegenstand : Gegenstand
  /-- Es handelt sich um eine Verwaltungsstrafsache (Abs 2 Z 1 letzter Teil). -/
  verwaltungsstrafsache : Bool
  /-- Ort nach § 3 Z 1, 2 und 3 AVG (ohne letzten Halbsatz); `none`: nicht bestimmbar. -/
  ortNachAvg3 : Option Bundesland
  /-- Sitz der Behörde, die den Bescheid erlassen bzw. nicht erlassen hat; `none`: nicht bestimmbar. -/
  sitzDerBehoerde : Option Bundesland
  /-- Ort, an dem die Ausübung der Zwangsgewalt begonnen wurde; `none`: nicht bestimmbar. -/
  ortBeginnZwang : Option Bundesland
  /-- Die Zwangsgewalt wurde im Ausland ausgeübt (Abs 2 Z 2). -/
  imAusland : Bool
  /-- Ort, an dem das ausübende Organ die Bundesgrenze überschritten hat; `none`: nicht bestimmbar. -/
  ortGrenzuebertritt : Option Bundesland
  /-- Ort, an dem das Verhalten gesetzt wurde; `none`: nicht bestimmbar. -/
  ortVerhalten : Option Bundesland

/-- § 3 Abs 2 Z 1 bis 3 VwGVG: Der Ort, an den die Zuständigkeit im Übrigen anknüpft. Bescheid und Säumnis: Ort nach § 3 AVG, in
    Verwaltungsstrafsachen der Sitz der Behörde (Z 1); Zwangsgewalt: Beginn, im Ausland der Grenzübertritt (Z 2); Verhalten: Ort
    des Verhaltens (Z 3).
    @key p3/abs2/satz1
    @key p3/abs2/z1
    @key p3/abs2/z2
    @key p3/abs2/z3 -/
def ortNachAbs2 (l : Lage) : Option Bundesland :=
  match l.gegenstand with
  | .bescheid | .saeumnis => if l.verwaltungsstrafsache then l.sitzDerBehoerde else l.ortNachAvg3
  | .zwangsgewalt => if l.imAusland then l.ortGrenzuebertritt else l.ortBeginnZwang
  | .verhalten => l.ortVerhalten

/-- § 3 VwGVG: Örtliche Zuständigkeit der Landesverwaltungsgerichte. Gehört die Rechtssache zum Bundesverwaltungsgericht, gilt § 3
    nicht (Abs 1 und 2 „sofern nicht“); bei Landessachen entscheidet das Land der Vollziehung (Abs 1), sonst der Ort nach Abs 2, und
    lässt sich nichts bestimmen, ist das Verwaltungsgericht im Land Wien zuständig (Abs 3). Eine offene Zuständigkeit des
    Bundesverwaltungsgerichts bleibt offen.
    @key p3/abs1
    @key p3/abs3 -/
def zustaendigkeit (l : Lage) : Zustaendigkeit :=
  match l.zustaendigBVwG with
  | .ja => .nichtNachParagraf3
  | .offen => .offen
  | .nein =>
    match l.landessache with
    | some land => .landesverwaltungsgericht land
    | none =>
      match ortNachAbs2 l with
      | some land => .landesverwaltungsgericht land
      | none => .landesverwaltungsgericht .wien

/-- Beispiel für Tests und Beispiele: Bescheid in einer Bundessache, nicht beim Bundesverwaltungsgericht, Ort nach AVG in Tirol,
    Sitz der Behörde in Salzburg. Ausdrücklich gesetzte Annahmen, keine Voreinstellung des Gesetzes. -/
def musterBescheid : Lage where
  zustaendigBVwG := .nein
  landessache := none
  gegenstand := .bescheid
  verwaltungsstrafsache := false
  ortNachAvg3 := some .tirol
  sitzDerBehoerde := some .salzburg
  ortBeginnZwang := none
  imAusland := false
  ortGrenzuebertritt := none
  ortVerhalten := none

/-- Befund (Abs 1 bis 3, Grenzfälle): Bescheid ohne Landessache: Ort nach AVG; Landessache: Land der Vollziehung; ohne
    jeden Anknüpfungsort: Wien; Bundesverwaltungsgericht: § 3 gilt nicht; offen bleibt offen. -/
theorem zustaendigkeit_beispiele :
    zustaendigkeit musterBescheid = .landesverwaltungsgericht .tirol ∧
    zustaendigkeit { musterBescheid with landessache := some .kaernten } = .landesverwaltungsgericht .kaernten ∧
    zustaendigkeit { musterBescheid with ortNachAvg3 := none } = .landesverwaltungsgericht .wien ∧
    zustaendigkeit { musterBescheid with zustaendigBVwG := .ja } = .nichtNachParagraf3 ∧
    zustaendigkeit { musterBescheid with zustaendigBVwG := .offen } = .offen := by
  decide

/-- Befund (Abs 1 geht Abs 2 vor): Bei Landessachen entscheidet das Land der Vollziehung, gleich welche Orte nach Abs 2 bestehen. -/
theorem landessache_geht_vor (l : Lage) (land : Bundesland) (h : l.zustaendigBVwG = .nein) (hl : l.landessache = some land) :
    zustaendigkeit l = .landesverwaltungsgericht land := by
  simp [zustaendigkeit, h, hl]

/-- Befund (Abs 3): Ohne Landessache und ohne bestimmbaren Ort ist das Verwaltungsgericht im Land Wien zuständig. -/
theorem ohne_anknuepfung_wien (l : Lage) (h : l.zustaendigBVwG = .nein) (hl : l.landessache = none)
    (ho : ortNachAbs2 l = none) : zustaendigkeit l = .landesverwaltungsgericht .wien := by
  simp [zustaendigkeit, h, hl, ho]

/-- Befund (Abs 1 und 2 „sofern nicht“): Gehört die Rechtssache zum Bundesverwaltungsgericht, bestimmt § 3 nichts, gleich welche
    Orte und welche Landessache vorliegen. -/
theorem bvwg_schlaegt_alles (l : Lage) (h : l.zustaendigBVwG = .ja) : zustaendigkeit l = .nichtNachParagraf3 := by
  simp [zustaendigkeit, h]

/-- Befund (Abs 2 Z 1): In Verwaltungsstrafsachen knüpft die Zuständigkeit am Sitz der Behörde an, nicht am Ort nach § 3 AVG. -/
theorem strafsache_sitz_der_behoerde :
    zustaendigkeit { musterBescheid with verwaltungsstrafsache := true } = .landesverwaltungsgericht .salzburg := by
  decide

/-- Beispiel: Zwangsgewalt im Inland, begonnen in Wien; der Grenzübertritt läge in Vorarlberg. -/
def musterZwang : Lage :=
  { musterBescheid with
    gegenstand := .zwangsgewalt
    ortBeginnZwang := some .wien
    ortGrenzuebertritt := some .vorarlberg
    imAusland := false }

/-- Befund (Abs 2 Z 2): Wurde die Zwangsgewalt im Ausland ausgeübt, zählt der Ort des Grenzübertritts, sonst der Beginn. -/
theorem zwangsgewalt_im_ausland_grenze :
    zustaendigkeit musterZwang = .landesverwaltungsgericht .wien ∧
    zustaendigkeit { musterZwang with imAusland := true } = .landesverwaltungsgericht .vorarlberg := by
  decide

/-- Befund (Abs 2 Z 3): Beim Verhalten einer Behörde zählt der Ort des Verhaltens. -/
theorem verhalten_ort_des_verhaltens :
    zustaendigkeit { musterBescheid with gegenstand := .verhalten, ortVerhalten := some .steiermark } =
      .landesverwaltungsgericht .steiermark := by
  decide

/-- **Satz (Monotonie):** Wer die offene Zuständigkeit des Bundesverwaltungsgerichts entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem zustaendigkeit_monoton (l : Lage) : Monoton (fun w => zustaendigkeit { l with zustaendigBVwG := w }) := by
  intro a b h
  show zustaendigkeit { l with zustaendigBVwG := a } = .offen ∨
    zustaendigkeit { l with zustaendigBVwG := a } = zustaendigkeit { l with zustaendigBVwG := b }
  rcases h with rfl | rfl
  · left; simp [zustaendigkeit]
  · exact Or.inr rfl

/-! ## Rechtshilfe (§§ 4, 5) -/

/-- Wer um Rechtshilfe ersucht. -/
inductive Ersuchender where
  /-- Ein Verwaltungsgericht (Abs 1 bis 3). -/
  | verwaltungsgericht
  /-- Ein anderes inländisches Gericht (Abs 4: sinngemäß). -/
  | anderesInlaendischesGericht
  deriving DecidableEq, Repr

/-- Die Lesart des Verhältnisses von Abs 2 Satz 2 (ablehnen) zu Abs 3 (weiterleiten). -/
inductive Lesart where
  /-- Abs 3 ist die besondere Regel: Ist das zuständige Gericht bestimmbar, wird weitergeleitet, sonst abgelehnt. -/
  | weiterleitenVorrang
  /-- Abs 2 Satz 2 wörtlich: Ein unzuständiges Gericht lehnt ab; Abs 3 bleibt ohne Anwendungsfall. -/
  | ablehnenVorrang
  deriving DecidableEq, Repr

/-- Der Ausgang eines Rechtshilfeersuchens unter inländischen Gerichten. -/
inductive Rechtshilfe where
  /-- Das ersuchte Gericht leistet Rechtshilfe (Abs 1). -/
  | leisten
  /-- Das ersuchte Gericht lehnt ab (Abs 2 Satz 2). -/
  | ablehnen
  /-- Das ersuchte Gericht leitet an das zuständige weiter (Abs 3). -/
  | weiterleiten
  deriving DecidableEq, Repr

/-- § 4 Abs 1 bis 4 VwGVG: Ist das ersuchte Verwaltungsgericht örtlich zuständig, also in dessen Sprengel die Amtshandlung
    vorgenommen werden soll (`oertlichZustaendig`, Abs 2 Satz 1: dorthin ist das Ersuchen zu stellen), leistet es Rechtshilfe
    (Abs 1). Sonst lehnt es ab (Abs 2 Satz 2) oder leitet weiter, wenn ihm die Bestimmung des zuständigen Gerichts möglich ist
    (Abs 3); das Verhältnis beider ist die Lesart. Die Regeln gelten sinngemäß für Ersuchen anderer inländischer Gerichte
    (Abs 4); der Ersuchende ändert das Ergebnis nicht.
    @key p4/abs1
    @key p4/abs2/satz1
    @key p4/abs2/satz2
    @key p4/abs3
    @key p4/abs4 -/
def rechtshilfe (_wer : Ersuchender) (lesart : Lesart) (oertlichZustaendig zustaendigesBestimmbar : Bool) : Rechtshilfe :=
  if oertlichZustaendig then .leisten
  else match lesart with
    | .weiterleitenVorrang => if zustaendigesBestimmbar then .weiterleiten else .ablehnen
    | .ablehnenVorrang => .ablehnen

/-- Befund (Abs 4): Wer um Rechtshilfe ersucht, ist für das Ergebnis unerheblich. -/
theorem ersuchender_unerheblich (a b : Ersuchender) (l : Lesart) (z s : Bool) :
    rechtshilfe a l z s = rechtshilfe b l z s := rfl

/-- Befund (Abs 1): Ein örtlich zuständiges Gericht leistet in beiden Lesarten Rechtshilfe. -/
theorem zustaendig_leistet (w : Ersuchender) (l : Lesart) (s : Bool) : rechtshilfe w l true s = .leisten := by
  simp [rechtshilfe]

/-- Befund (Spannung Abs 2 Satz 2 und Abs 3): Die Lesarten unterscheiden sich genau dann, wenn das Gericht unzuständig ist und
    das zuständige bestimmbar. -/
theorem lesarten_unterscheiden_sich_genau_bei_bestimmbarer_unzustaendigkeit (w : Ersuchender) (z s : Bool) :
    rechtshilfe w .weiterleitenVorrang z s ≠ rechtshilfe w .ablehnenVorrang z s ↔ (z = false ∧ s = true) := by
  cases z <;> cases s <;> simp [rechtshilfe]

/-- Beispiele (alle Ausgänge): zuständig; unzuständig und bestimmbar (weiterleiten bzw. ablehnen je Lesart); unzuständig und nicht
    bestimmbar (ablehnen). -/
theorem rechtshilfe_beispiele :
    rechtshilfe .verwaltungsgericht .weiterleitenVorrang true false = .leisten ∧
    rechtshilfe .verwaltungsgericht .weiterleitenVorrang false true = .weiterleiten ∧
    rechtshilfe .verwaltungsgericht .ablehnenVorrang false true = .ablehnen ∧
    rechtshilfe .anderesInlaendischesGericht .weiterleitenVorrang false false = .ablehnen := by
  decide

/-- Der Ausgang eines Rechtshilfeersuchens ausländischer Gerichte und Behörden. -/
inductive AuslaendischeRechtshilfe where
  /-- Rechtshilfe ist zu leisten (Abs 1). -/
  | leisten
  /-- Rechtshilfe ist abzulehnen (Abs 2); `weiterleitungMoeglich`: Die Handlung fällt in die Zuständigkeit einer anderen
      inländischen Behörde oder eines Gerichts, an das das Ersuchen weitergeleitet werden kann (Z 1 zweiter Halbsatz). -/
  | ablehnen (weiterleitungMoeglich : Bool)
  /-- Weder ein Staatsvertrag noch Gegenseitigkeit: Abs 1 begründet keine Pflicht zur Rechtshilfe. Das Gesetz nennt das nicht
      „Ablehnung“. -/
  | keineLeistungspflicht
  /-- Die Gegenseitigkeit oder die Unzulässigkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar AuslaendischeRechtshilfe := Verfeinerbar.flach AuslaendischeRechtshilfe.offen

/-- § 5 Abs 1 und 2 VwGVG: Ausländischen Gerichten und Behörden ist Rechtshilfe nach den bestehenden Staatsverträgen
    (`staatsvertrag`), mangels solcher unter der Voraussetzung der Gegenseitigkeit (Wertung) zu leisten (Abs 1). Abzulehnen ist
    sie, wenn die Handlung nicht in die Zuständigkeit der Verwaltungsgerichte fällt (`imZustaendigkeitsbereich`, Z 1) oder wenn
    sie unzulässig ist (Z 2, Wertung). Feststehende Ablehnungsgründe gehen offenen Voraussetzungen vor.
    @key p5/abs1
    @key p5/abs2/satz1
    @key p5/abs2/z1
    @key p5/abs2/z2 -/
def auslaendischeRechtshilfe (staatsvertrag imZustaendigkeitsbereich andereStelleZustaendig : Bool)
    (gegenseitigkeit unzulaessig : Wertung) : AuslaendischeRechtshilfe :=
  if !imZustaendigkeitsbereich then .ablehnen andereStelleZustaendig
  else
    match unzulaessig with
    | .ja => .ablehnen false
    | .offen => .offen
    | .nein =>
      if staatsvertrag then .leisten
      else
        match gegenseitigkeit with
        | .ja => .leisten
        | .nein => .keineLeistungspflicht
        | .offen => .offen

/-- § 5 Abs 2 Schlussteil VwGVG: Über die Ablehnung ist das ersuchende Gericht oder die ersuchende Behörde unter Angabe der
    Gründe zu unterrichten; nur bei einer Ablehnung.
    @key p5/abs2/s1 -/
def unterrichtungMitGruenden : AuslaendischeRechtshilfe → Bool
  | .ablehnen _ => true
  | _ => false

/-- Befund (Abs 2 Z 1, feststehend schlägt offen): Fällt die Handlung nicht in die Zuständigkeit der Verwaltungsgerichte, wird
    abgelehnt, auch wenn die Gegenseitigkeit und die Zulässigkeit offen sind. -/
theorem unzustaendigkeit_schlaegt_offene_gegenseitigkeit (sv a : Bool) (g u : Wertung) :
    auslaendischeRechtshilfe sv false a g u = .ablehnen a := by
  simp [auslaendischeRechtshilfe]

/-- Befund (Abs 1): Ohne Staatsvertrag und bei verneinter Gegenseitigkeit besteht keine Leistungspflicht; sie ist keine
    „Ablehnung“ und löst die Unterrichtung nach Abs 2 Schlussteil nicht aus. -/
theorem keine_leistungspflicht_ohne_vertrag_und_gegenseitigkeit :
    auslaendischeRechtshilfe false true false .nein .nein = .keineLeistungspflicht ∧
    unterrichtungMitGruenden .keineLeistungspflicht = false := by
  decide

/-- Beispiele (alle Ausgänge): Staatsvertrag; Gegenseitigkeit ohne Staatsvertrag; Unzulässigkeit; Unzuständigkeit mit
    Weiterleitung; offene Gegenseitigkeit. -/
theorem auslaendische_rechtshilfe_beispiele :
    auslaendischeRechtshilfe true true false .nein .nein = .leisten ∧
    auslaendischeRechtshilfe false true false .ja .nein = .leisten ∧
    auslaendischeRechtshilfe true true false .nein .ja = .ablehnen false ∧
    auslaendischeRechtshilfe false false true .ja .nein = .ablehnen true ∧
    auslaendischeRechtshilfe false true false .offen .nein = .offen ∧
    auslaendischeRechtshilfe true true false .offen .offen = .offen ∧
    unterrichtungMitGruenden (.ablehnen true) = true ∧ unterrichtungMitGruenden .leisten = false := by
  decide

/-- **Satz (Monotonie):** Wer die Gegenseitigkeit oder die Unzulässigkeit entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem auslaendischeRechtshilfe_monoton (sv z a : Bool) :
    Monoton (fun p : Wertung × Wertung => auslaendischeRechtshilfe sv z a p.1 p.2) := by
  intro ⟨g, u⟩ ⟨g', u'⟩ h
  obtain ⟨hg, hu⟩ := h
  show auslaendischeRechtshilfe sv z a g u = .offen ∨ auslaendischeRechtshilfe sv z a g u = auslaendischeRechtshilfe sv z a g' u'
  have hg' : g = .offen ∨ g = g' := hg
  have hu' : u = .offen ∨ u = u' := hu
  clear hg hu
  cases g <;> cases g' <;> cases u <;> cases u' <;> cases sv <;> cases z <;>
    simp_all [auslaendischeRechtshilfe]

/-! ## Befangenheit (§ 6) -/

/-- Wer sich der Ausübung des Amtes zu enthalten hat. -/
inductive Person where
  /-- Mitglied des Verwaltungsgerichtes. -/
  | mitglied
  /-- Fachkundiger Laienrichter. -/
  | laienrichter
  /-- Rechtspfleger. -/
  | rechtspfleger
  deriving DecidableEq, Repr

/-- Die Pflicht nach § 6. -/
inductive Pflicht where
  /-- Enthaltung von der Ausübung des Amtes unter Anzeige an den Präsidenten. -/
  | enthaltenUnterAnzeige
  /-- Keine Pflicht nach § 6: nicht befangen. -/
  | keinePflicht
  /-- Ob Befangenheit vorliegt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Pflicht := Verfeinerbar.flach Pflicht.offen

/-- § 6 VwGVG: Mitglieder des Verwaltungsgerichtes, fachkundige Laienrichter und Rechtspfleger haben sich unter Anzeige an den
    Präsidenten wegen Befangenheit zu enthalten. Die Person ist für das Ergebnis unerheblich; ob Befangenheit vorliegt, ist
    eine Wertung (§ 7 AVG, siehe `enthaltungNachAvg`).
    @key p6/t1 -/
def enthaltung (_p : Person) (befangen : Wertung) : Pflicht :=
  match befangen with
  | .ja => .enthaltenUnterAnzeige
  | .nein => .keinePflicht
  | .offen => .offen

/-- Befund (§ 6): Alle drei Personengruppen sind gleich behandelt. -/
theorem person_unerheblich (p q : Person) (b : Wertung) : enthaltung p b = enthaltung q b := rfl

/-- Beispiele (alle Ausgänge). -/
theorem enthaltung_beispiele :
    enthaltung .mitglied .ja = .enthaltenUnterAnzeige ∧ enthaltung .laienrichter .nein = .keinePflicht ∧
    enthaltung .rechtspfleger .offen = .offen := by
  decide

/-- **Satz (Monotonie und Exaktheit):** Die Pflicht ist monoton in der Wertung; offen bleibt sie nur, solange die Befangenheit
    offen ist. -/
theorem enthaltung_monoton_exakt (p : Person) :
    letI := Verfeinerbar.flach Pflicht.offen
    Monoton (enthaltung p) ∧ Exakt (enthaltung p) := by
  exact flach_monoton_exakt Pflicht.offen (fun w : Wertung => w)
    (fun _ => Pflicht.enthaltenUnterAnzeige) (fun _ => Pflicht.keinePflicht)
    (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)

/-- § 6 VwGVG in Verbindung mit § 7 AVG: Ob sich ein Mitglied, ein Laienrichter oder ein Rechtspfleger zu enthalten hat, beurteilt
    sich nach der Befangenheit des § 7 AVG (`AVG.Befangenheit.befangen`).
    @key p6/t1 -/
def enthaltungNachAvg (p : Person) (l : AVG.Befangenheit.Lage) : Pflicht :=
  enthaltung p (AVG.Befangenheit.befangen l)

/-- Befund (§ 6, § 7 Abs 1 Z 1 AVG): Wer selbst an der Sache beteiligt ist, hat sich zu enthalten, gleich wie die Wertung der
    sonstigen wichtigen Gründe ausgeht. -/
theorem z1_genuegt_fuer_enthaltung (p : Person) (l : AVG.Befangenheit.Lage) (h : l.selbstBeteiligt = true) :
    enthaltungNachAvg p l = .enthaltenUnterAnzeige := by
  simp [enthaltungNachAvg, enthaltung, AVG.Befangenheit.z1_genuegt l h]

end AustrianLawLean.VwGVG.AllgemeineBestimmungen
