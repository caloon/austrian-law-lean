import AustrianLawLean.Grundlagen.Wertung

/-!
# Vermächtnis der Möbel, des Hausrats und eines Behältnisses (§§ 674 bis 676 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 674 (`NOR40172905`), § 675 (`NOR40172906`), § 676 (`NOR40172907`). Das Vermächtnis im Allgemeinen und der Gegenstand (§ 653) stehen in `ABGB.TestamentVermaechtnis`, der Unterhalt in `VermaechtnisSchuldUnterhaltAusbildung` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 674 ABGB** (Überschrift „6. Vermächtnis der Möbel und des Hausrats“): „Unter den Möbeln oder der Einrichtung werden nur die zum gewöhnlichen Gebrauch der Wohnung, unter dem Hausrat die zur Führung des Haushalts erforderlichen Sachen verstanden. Sachen zum Betrieb eines Unternehmens fallen im Zweifel nicht darunter.“
* **§ 675 ABGB** (Überschrift „7. Vermächtnis eines Behältnisses“): „Wenn der Verstorbene ein Behältnis vermacht hat, das nicht für sich selbst besteht (etwa eine Schublade), so wird vermutet, dass nur diejenigen Sachen erfasst sind, die sich bei seinem Ableben darin befinden und zu deren Aufbewahrung das Behältnis seiner Natur nach bestimmt oder vom Verstorbenen gewöhnlich verwendet worden ist.“
* **§ 676 ABGB:** „Besteht das Behältnis dagegen für sich selbst (etwa ein Kasten), so hat der Vermächtnisnehmer im Zweifel nur auf das Behältnis, nicht aber auf die darin befindlichen Sachen Anspruch.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 674 (4 Treffer, alle gelesen), § 675 (1 Treffer, gelesen), § 676 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu § 674 betreffen den Begriff „Möbel“ im Sinn der Bestimmungen eines Gesetzes mit der Abkürzung NSG (Hauptstück XIV), nicht das Vermächtnis; sie sind Auslegungshilfen zum Wort und im Modell nicht abgebildet. Rechtssätze im Wortlaut:
* **§ 674, OGH RS0038304** (`ECLI:AT:OGH0002:1956:RS0038304`, 7 Ob 47/56; 22. 2. 1956): »Unter 'Möbel' sind alle zum normalen Gebrauch einer Wohnung nötigen oder den Gebrauch doch erleichternden Gerätschaften zu verstehen«; nicht Möbel seien u. a. »Polster und Tuchenten samt Überzug; Bettdecke, Küchenwaage, Besen und Bartwisch, Mistschaufel, Aschenkübel, Bücher«. **RS0038297** (`ECLI:AT:OGH0002:1954:RS0038297`, 3 Ob 479/54; 29. 9. 1954) und **RS0038318** (`ECLI:AT:OGH0002:1948:RS0038318`, 1 Ob 74/48; 3. 3. 1948): Der Begriff »Möbel« sei »im weiteren Sinn zu verstehen«, auch einfache Bilder, Beleuchtungskörper und Teppiche, die den normalen Gebrauch möglich machen oder erleichtern; ein Klavier sei »kein Möbelstück«, ein Radioapparat falle nicht darunter (RS0038318). **RS0038313** (`ECLI:AT:OGH0002:1956:RS0038313`, 1 Ob 113/56; 22. 2. 1956): »Ein Staubsauger gehört nicht zu den Möbeln im Sinne des NSG.« Alle vier Rechtssätze sind im RIS zu § 674 ABGB und zu Bestimmungen des NSG vermerkt; ob sie auf § 674 in der geltenden Fassung übertragbar sind, sagen sie nicht.
* **§ 675, OGH RS0015310** (`ECLI:AT:OGH0002:1953:RS0015310`, 3 Ob 257/53; 22. 4. 1953): nur ein Hinweis auf ein Kodizill, »mit welchem der Inhalt eines Behältnisses im Sinne der §§ 675 ff ABGB vermacht wurde«. Nicht modelliert.
* **§ 676:** keine Rechtsprechung im RIS (0 Treffer).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 674 Satz 1 enthält anders als Satz 2 kein „im Zweifel“: „werden nur … verstanden“. Ob Satz 1 einem abweichenden Willen des Verstorbenen weicht, sagt der Wortlaut nicht ausdrücklich. Das Modell nimmt Satz 1 als maßgeblichen Begriff und lässt einen abweichenden Willen nur bei Satz 2 zu.
* § 674 Satz 1 „nur die zum gewöhnlichen Gebrauch der Wohnung“ und „die zur Führung des Haushalts erforderlichen“: Beide Maßstäbe sind Wertungen; was „gewöhnlich“ und „erforderlich“ ist, sagt § 674 nicht (zu „Möbel“ siehe RS0038304 oben, die für ein anderes Gesetz ergangen sind).
* § 674 Satz 2 „Sachen zum Betrieb eines Unternehmens“: Ob eine Sache zugleich dem Haushalt und dem Betrieb dient, sagt der Wortlaut nicht; das Modell erfasst nur den Fall, dass die Sache dem Betrieb dient (Wertung).
* § 675 „das Behältnis seiner Natur nach bestimmt oder vom Verstorbenen gewöhnlich verwendet worden ist“: Das Modell liest „oder“ als Alternative (eine der beiden Eigenschaften genügt) und führt sie zusammen als Wertung; ob die Schublade nach ihrer Natur oder nach der Gewohnheit gemeint ist, bleibt der Auslegung überlassen.
* § 675 „vermutet, dass nur diejenigen Sachen erfasst sind“ ist eine Vermutung mit „nur“: eine notwendige, keine hinreichende Voraussetzung. Das Modell sagt deshalb nur, dass eine Sache ohne Voraussetzung nicht erfasst ist (some nein), und gibt für eine Sache, die sie erfüllt, keine Aussage aus (none, `vermutung_nie_ja`). Was bei abweichendem Willen gilt, ist nicht geregelt; das Modell lässt eine Anordnung des Verstorbenen vorgehen.
* § 674 Satz 1 „werden nur … verstanden“ ist als Begriffsbestimmung gelesen: Erfüllt die Sache das Merkmal (ja), ist sie vom Begriff erfasst; ob „nur“ allein eine notwendige Voraussetzung nennt, sagt der Wortlaut nicht (Annahme des Modells). Ob der Verstorbene die Betriebssache einbeziehen wollte, ist eine Tatsache (Eingabe), keine Wertung.
* § 675 und § 676 stellen auf „für sich selbst besteht“ ab; ob ein Behältnis „für sich selbst“ besteht, ist eine Wertung; das Gesetz nennt nur Beispiele (Schublade, Kasten).

## Befunde

* **Möbel, Einrichtung, Hausrat (`moebel_nur_gebrauch`, `hausrat_nur_erforderlich`, `betriebssache_im_zweifel_nicht`, `betriebssache_abweichender_wille`, `beispiel_674`):** Eine Sache gehört zu den Möbeln oder zur Einrichtung nur, wenn sie zum gewöhnlichen Gebrauch der Wohnung dient, zum Hausrat nur, wenn sie zur Führung des Haushalts erforderlich ist; Sachen zum Betrieb eines Unternehmens gehören im Zweifel nicht dazu, außer der Verstorbene wollte sie einbeziehen.
* **Behältnis (`schublade_inhalt`, `vermutung_nie_ja`, `kasten_inhalt`, `inhalt_nicht_darin_nie_erfasst`, `anordnung_geht_vor`, `beispiel_675_676`):** Beim Behältnis, das nicht für sich selbst besteht, sind im Zweifel nur Sachen erfasst, die sich bei Ableben darin befanden und zu deren Aufbewahrung das Behältnis bestimmt oder gewöhnlich verwendet war (notwendige Voraussetzung: fehlt sie, ist die Sache nicht erfasst; liegt sie vor, keine Aussage); beim Behältnis, das für sich selbst besteht, im Zweifel nur das Behältnis, nicht der Inhalt.

**Annahmen:** Der Gebrauch der Wohnung, die Erforderlichkeit, die Zweckbestimmung des Behältnisses und ob es für sich selbst besteht sind Wertungen (`Wertung`), das Ergebnis lässt `offen` zu. Ob sich eine Sache beim Ableben im Behältnis befand und ob der Verstorbene etwas anderes wollte, sind Tatsachen (Eingaben). „Vermutet“ und „im Zweifel“ sind als Regel für den Fall ohne abweichenden Willen modelliert, nicht als Beweisregel.

## Nicht modelliert

* § 674: was im Einzelnen Möbel, Einrichtung oder Hausrat ist (kein Katalog), die Auslegung von „Unternehmen“, Sachen, die Haushalt und Betrieb zugleich dienen.
* § 675 und § 676: dass das Behältnis selbst vermacht ist (Voraussetzung beider Normen), mehrere Behältnisse, ein Behältnis im Behältnis, der Wert des Inhalts, Besitz und Eigentum am Inhalt nach dem Erbfall (die Sachenrechtsregeln), Inhalt, der nach dem Ableben hineingelegt wurde.
* Was der Verstorbene wollte (Auslegung, Beweis); das Modell nimmt nur an, dass es angeordnet ist oder nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 674, 675, 676 ABGB, OGH RS0038304, RS0038297, RS0038318 | `moebel_nur_gebrauch`, `betriebssache_im_zweifel_nicht`, `inhalt_nicht_darin_nie_erfasst`

namespace AustrianLawLean.ABGB.VermaechtnisMoebelBehaeltnis

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 674: Möbel, Einrichtung und Hausrat -/

/-- Das Wort, mit dem der Verstorbene den Gegenstand des Vermächtnisses bezeichnet hat. -/
inductive Bezeichnung where
  /-- „Möbel“ oder „Einrichtung“ (§ 674 Satz 1, erster Teil). -/
  | moebelOderEinrichtung
  /-- „Hausrat“ (§ 674 Satz 1, zweiter Teil). -/
  | hausrat
  deriving DecidableEq, Repr

/-- § 674 Satz 1 ABGB: Entspricht die Sache dem Begriff? Möbel oder Einrichtung: nur, wenn sie zum gewöhnlichen Gebrauch der Wohnung dient; Hausrat: nur, wenn sie zur Führung des Haushalts erforderlich ist. -/
def entsprichtBegriff (b : Bezeichnung) (dientGewoehnlichemGebrauchDerWohnung erforderlichFuerHaushalt : Wertung) : Wertung :=
  match b with
  | .moebelOderEinrichtung => dientGewoehnlichemGebrauchDerWohnung
  | .hausrat => erforderlichFuerHaushalt

/-- § 674 ABGB: Fällt die Sache unter das Vermächtnis der Möbel, der Einrichtung oder des Hausrats? Sie muss dem Begriff entsprechen (Satz 1), und eine Sache zum Betrieb eines Unternehmens fällt im Zweifel nicht darunter (Satz 2). Wollte der Verstorbene die Betriebssache einbeziehen (willeEinbeziehung = true), greift Satz 2 nicht. -/
def faelltUnterVermaechtnis (b : Bezeichnung) (dientGewoehnlichemGebrauchDerWohnung erforderlichFuerHaushalt dientDemBetriebEinesUnternehmens : Wertung)
    (willeEinbeziehungBetriebssache : Bool) : Wertung :=
  und (entsprichtBegriff b dientGewoehnlichemGebrauchDerWohnung erforderlichFuerHaushalt)
    (nicht (und dientDemBetriebEinesUnternehmens (ofBool (!willeEinbeziehungBetriebssache))))

/-- **Befund (§ 674 Satz 1):** Eine Sache, die nicht zum gewöhnlichen Gebrauch der Wohnung dient, fällt nicht unter „Möbel“ oder „Einrichtung“, welche Wertungen auch zu den übrigen Merkmalen vorliegen. -/
theorem moebel_nur_gebrauch (e t : Wertung) (w : Bool) :
    faelltUnterVermaechtnis .moebelOderEinrichtung nein e t w = nein := by
  cases e <;> cases t <;> cases w <;> rfl

/-- **Befund (§ 674 Satz 1):** Eine Sache, die für die Führung des Haushalts nicht erforderlich ist, fällt nicht unter „Hausrat“, welche Wertungen auch zu den übrigen Merkmalen vorliegen. -/
theorem hausrat_nur_erforderlich (g t : Wertung) (w : Bool) :
    faelltUnterVermaechtnis .hausrat g nein t w = nein := by
  cases g <;> cases t <;> cases w <;> rfl

/-- **Befund (§ 674 Satz 2):** Steht fest, dass die Sache dem Betrieb eines Unternehmens dient, und wollte der Verstorbene sie nicht einbeziehen, fällt sie nicht darunter, auch wenn sie sonst dem Begriff entspricht. -/
theorem betriebssache_im_zweifel_nicht (b : Bezeichnung) (g e : Wertung) :
    faelltUnterVermaechtnis b g e ja false = nein := by
  cases b <;> cases g <;> cases e <;> rfl

/-- **Befund (§ 674 Satz 2 „im Zweifel“):** Wollte der Verstorbene die Betriebssache einbeziehen, kommt es nur auf Satz 1 an. -/
theorem betriebssache_abweichender_wille (b : Bezeichnung) (g e t : Wertung) :
    faelltUnterVermaechtnis b g e t true = entsprichtBegriff b g e := by
  cases b <;> cases g <;> cases e <;> cases t <;> rfl

/-- Nicht-Leerheit: Ein Sofa im Wohnzimmer: Möbel. Eine Hobelbank in der Werkstatt des Betriebs: nicht, außer der Verstorbene wollte sie einbeziehen. Ein Kochtopf: Hausrat, wenn erforderlich; unklar, ob erforderlich: offen. -/
theorem beispiel_674 :
    faelltUnterVermaechtnis .moebelOderEinrichtung ja nein nein false = ja ∧
    faelltUnterVermaechtnis .moebelOderEinrichtung ja nein ja false = nein ∧
    faelltUnterVermaechtnis .moebelOderEinrichtung ja nein ja true = ja ∧
    faelltUnterVermaechtnis .hausrat nein ja nein false = ja ∧
    faelltUnterVermaechtnis .hausrat nein offen nein false = offen ∧
    faelltUnterVermaechtnis .moebelOderEinrichtung ja nein offen false = offen := by
  decide

/-! ## §§ 675, 676: Vermächtnis eines Behältnisses -/

/-- Aus einer notwendigen Voraussetzung („nur“): Fehlt sie (nein), gilt die Folge nicht (some nein); ist sie offen, ist das Ergebnis offen; liegt sie vor (ja), trifft das Gesetz keine Aussage (none), weil „nur“ nichts darüber sagt, ob die Folge dann eintritt. -/
def nurAusschluss (voraussetzung : Wertung) : Option Wertung :=
  match voraussetzung with
  | nein => some nein
  | offen => some offen
  | ja => none

/-- §§ 675, 676 ABGB: Sind die Sachen im Behältnis vom Vermächtnis des Behältnisses erfasst? Die Vermutung der §§ 675, 676 sagt „nur“: Besteht das Behältnis nicht für sich selbst (§ 675), sind im Zweifel nur Sachen erfasst, die sich beim Ableben darin befanden und zu deren Aufbewahrung das Behältnis bestimmt oder gewöhnlich verwendet war; besteht es für sich selbst (§ 676), im Zweifel nur das Behältnis. Das ist eine notwendige Voraussetzung: Fehlt sie, ist die Sache nicht erfasst (some nein); liegt sie vor, sagt das Gesetz nichts (none). Ordnet der Verstorbene etwas an, gilt seine Anordnung: Er hat die Sache einbezogen (some ja) oder nicht (some nein). -/
def inhaltErfasst (bestehtFuerSichSelbst : Wertung) (sichBeiAblebenDarin : Bool) (zurAufbewahrungBestimmtOderGewoehnlich : Wertung)
    (angeordnet : Option Bool) : Option Wertung :=
  match angeordnet with
  | some w => some (ofBool w)
  | none => nurAusschluss (und (ofBool sichBeiAblebenDarin) (und zurAufbewahrungBestimmtOderGewoehnlich (nicht bestehtFuerSichSelbst)))

/-- **Befund (§ 675):** Beim Behältnis, das nicht für sich selbst besteht (Schublade), sagt die Vermutung ohne Anordnung nur etwas, wenn die Sache nicht darin war oder der Zweck oder die Gewohnheit nicht passt: dann ist sie nicht erfasst. War sie darin und passt der Zweck, trifft § 675 keine Aussage (none; die Vermutung nennt nur eine notwendige Voraussetzung). Ist die Zweckbestimmung offen, ist es auch das Ergebnis. -/
theorem schublade_inhalt (z : Wertung) :
    inhaltErfasst nein false z none = some nein ∧ inhaltErfasst nein true nein none = some nein ∧
    inhaltErfasst nein true ja none = none ∧ inhaltErfasst nein true offen none = some offen := by
  cases z <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund (§§ 675, 676):** Ohne Anordnung ist die Sache nie als erfasst festgestellt: die Vermutung nennt nur Voraussetzungen, nie eine hinreichende. -/
theorem vermutung_nie_ja (f z : Wertung) (b : Bool) : inhaltErfasst f b z none ≠ some ja := by
  cases f <;> cases b <;> cases z <;> simp [inhaltErfasst, nurAusschluss, und, nicht, ofBool]

/-- **Befund (§ 676):** Beim Behältnis, das für sich selbst besteht, ist der Inhalt im Zweifel nicht erfasst (Kasten), welche Wertungen auch zur Zweckbestimmung vorliegen und ob die Sache darin war. -/
theorem kasten_inhalt (b : Bool) (z : Wertung) : inhaltErfasst ja b z none = some nein := by
  cases b <;> cases z <;> rfl

/-- **Befund (§ 675):** Eine Sache, die sich beim Ableben nicht im Behältnis befand, ist im Zweifel nie erfasst. -/
theorem inhalt_nicht_darin_nie_erfasst (f z : Wertung) : inhaltErfasst f false z none = some nein := by
  cases f <;> cases z <;> rfl

/-- **Befund (§§ 675, 676 „vermutet“, „im Zweifel“):** Eine Anordnung des Verstorbenen geht der Vermutung vor, welche Wertungen auch vorliegen. -/
theorem anordnung_geht_vor (f z : Wertung) (b w : Bool) : inhaltErfasst f b z (some w) = some (ofBool w) := rfl

/-- Nicht-Leerheit: Schublade, die sich beim Ableben darin befindende Sache (bestimmt zur Aufbewahrung): keine Aussage (die Vermutung schließt sie nicht aus). Kasten: die Sache nicht, außer der Verstorbene hat sie einbezogen. Ist offen, ob das Behältnis für sich selbst besteht, und war die Sache darin, bleibt es offen. Eine Schublade, deren Zweckbestimmung offen ist: offen. -/
theorem beispiel_675_676 :
    inhaltErfasst nein true ja none = none ∧ inhaltErfasst ja true ja none = some nein ∧ inhaltErfasst ja true ja (some true) = some ja ∧
    inhaltErfasst offen true ja none = some offen ∧ inhaltErfasst nein true offen none = some offen ∧
    inhaltErfasst nein true nein none = some nein ∧ inhaltErfasst nein true ja (some false) = some nein := by
  decide

end AustrianLawLean.ABGB.VermaechtnisMoebelBehaeltnis
