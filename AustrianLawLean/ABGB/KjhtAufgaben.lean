import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufgaben des Kinder- und Jugendhilfeträgers: Information, Vertretung, Unterhaltsvereinbarung, Eilmaßnahmen (§§ 208, 210, 211 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 208 (`NOR40193002`), § 210 (`NOR40193004`), § 211 (`NOR40233200`). Die Obsorge kraft Gesetzes (§§ 207, 207a) und die Zuständigkeit der Länder (§ 212) stehen in `KjhtObsorgeGesetz`, der Nachrang des Trägers bei der Betrauung (§ 209) in `ObsorgeAnderePerson`, die Unterhaltsvereinbarung vor Gericht (§ 190 Abs 3) in `KontakteInformation`, das Zuvorkommen mehrerer Vertreter im Verfahren (§ 169, auf das § 208 Abs 4 verweist) in `KindVertretung`.

Zitate:
* **§ 208 Abs 1 ABGB:** „Der Kinder- und Jugendhilfeträger hat, soweit es nach den Umständen geboten scheint, den gesetzlichen Vertreter eines im Inland geborenen Kindes innerhalb angemessener Frist nach der Geburt über die elterlichen Rechte und Pflichten, besonders über den Unterhaltsanspruch des Kindes, gegebenenfalls auch über die Feststellung der Vaterschaft, in Kenntnis zu setzen und ihm für die Wahrnehmung der Rechte des Kindes seine Hilfe anzubieten.“
* **§ 208 Abs 2 ABGB:** „Für die Festsetzung oder Durchsetzung der Unterhaltsansprüche des Kindes sowie gegebenenfalls in Abstammungsangelegenheiten ist der Kinder- und Jugendhilfeträger Vertreter des Kindes, wenn die schriftliche Zustimmung des sonstigen gesetzlichen Vertreters vorliegt.“
* **§ 208 Abs 3 ABGB:** „Für andere Angelegenheiten ist der Kinder- und Jugendhilfeträger Vertreter des Kindes, wenn er sich zur Vertretung bereit erklärt und die schriftliche Zustimmung des sonstigen gesetzlichen Vertreters vorliegt.“
* **§ 208 Abs 4 ABGB:** „Durch die Vertretungsbefugnis des Kinder- und Jugendhilfeträgers wird die Vertretungsbefugnis des sonstigen gesetzlichen Vertreters nicht eingeschränkt, jedoch gilt § 169 sinngemäß. Der Kinder- und Jugendhilfeträger und der sonstige gesetzliche Vertreter haben einander über ihre Vertretungshandlungen in Kenntnis zu setzen.“
* **§ 208 Abs 5 ABGB:** „Die Vertretungsbefugnis des Kinder- und Jugendhilfeträgers endet, wenn der sonstige gesetzliche Vertreter seine Zustimmung schriftlich widerruft, der Kinder- und Jugendhilfeträger seine Erklärung nach Abs. 3 zurücknimmt oder das Gericht den Kinder- und Jugendhilfeträger auf dessen Antrag als Vertreter enthebt, weil er zur Wahrung der Rechte und zur Durchsetzung der Ansprüche des Kindes nach Lage des Falles nichts mehr beizutragen vermag.“
* **§ 210 Abs 1 ABGB:** „Die § 213, 224, 228, 229 und 230 gelten für den Kinder- und Jugendhilfeträger nicht. Dieser ist vor der Anlegung des Vermögens eines Minderjährigen nur im Fall des § 220 verpflichtet, die Zustimmung des Gerichtes einzuholen.“
* **§ 210 Abs 2 ABGB:** „Der Kinder- und Jugendhilfeträger bedarf zum Abschluß von Vereinbarungen über die Höhe gesetzlicher Unterhaltsleistungen nicht der Genehmigung des Gerichtes. Vereinbarungen über die Leistung des Unterhalts eines Minderjährigen, die vor dem Kinder- und Jugendhilfeträger oder von ihm geschlossen und von ihm beurkundet werden, haben die Wirkung eines gerichtlichen Vergleiches.“
* **§ 210 Abs 3 ABGB:** „Der Kinder- und Jugendhilfeträger hat Personen, die ein Kind pflegen und erziehen oder gesetzlich vertreten, über seine Vertretungstätigkeit bezüglich dieses Kindes Auskünfte zu erteilen, soweit das Wohl des Kindes hiedurch nicht gefährdet wird.“
* **§ 211 Abs 1 ABGB:** „Der Kinder- und Jugendhilfeträger hat die zur Wahrung des Wohles eines Minderjährigen erforderlichen gerichtlichen Verfügungen im Bereich der Obsorge zu beantragen. Bei Gefahr im Verzug kann er die erforderlichen Maßnahmen der Pflege und Erziehung vorläufig mit Wirksamkeit bis zur gerichtlichen Entscheidung selbst treffen; er hat diese Entscheidung unverzüglich, jedenfalls innerhalb von acht Tagen, zu beantragen. Im Umfang der getroffenen Maßnahmen ist der Kinder- und Jugendhilfeträger vorläufig mit der Obsorge betraut.“
* **§ 211 Abs 2 ABGB:** „Eine einstweilige Verfügung nach den §§ 382b, 382c und 382d EO sowie deren Vollzug kann der Kinder- und Jugendhilfeträger als Vertreter des Minderjährigen beantragen, wenn der sonstige gesetzliche Vertreter einen erforderlichen Antrag nicht unverzüglich gestellt hat; § 208 Abs. 4 gilt hiefür entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §208"` (4 Treffer), `§210` (2), `§211` (16); je die ersten zehn gelesen. VwGH und VfGH nicht abgefragt. Die Treffer zu § 208 stammen aus der Fassung vor 2013 (dort § 212 Abs 2, 4); ihre Normenkette nennt aber auch § 208 Abs 2 und 4 idF KindNamRÄG 2013.
* **OGH RS0049097** (3Ob123/18m, 24. 10. 2018, `ECLI:AT:OGH0002:1990:RS0049097`, § 208 Abs 4, zu § 212 Abs 4 der Fassung vor 2013): »Der § 212 Abs 4 ABGB ist auch auf den Fall anzuwenden, dass die Bezirksverwaltungsbehörde auf Antrag der Mutter gemäß § 198 Abs 3 (alt) ABGB zum Unterhaltssachwalter des Kindes bestellt wurde. Es besteht daher konkurrierende Vertretungsbefugnis.«
* **OGH RS0047441** (10Ob35/25g, 10. 7. 2025, `ECLI:AT:OGH0002:1991:RS0047441`, Normenkette nennt § 208 Abs 2 idF KindNamRÄG 2013 und § 9 UVG): »Mit Zustellung des Beschlusses, mit dem die Vorschüsse gewährt werden, wird der Jugendwohlfahrtsträger Sachwalter des minderjährigen Kindes zur Durchsetzung von Unterhaltsansprüchen.« Der Rechtssatz sagt weiter, ab der Gewährung der Vorschüsse stehe die Befugnis zur Rechtsdurchsetzung hinsichtlich sämtlicher Unterhaltsansprüche nur mehr dem Träger zu und der bisherige gesetzliche Vertreter verliere im Umfang der Bestellung seine Vertretungsbefugnis.
* **OGH RS0048110** (6Ob120/25b, 16. 9. 2025, `ECLI:AT:OGH0002:1993:RS0048110`, § 208 Abs 4): »Das durch Zuvorkommen begründete alleinige Vertretungsrecht gilt in einer Pflegschaft für das Verfahren über einen Antrag bis zu dessen rechtskräftiger Beendigung.« (Siehe auch `KindVertretung`.)
* **OGH RS0133412** (3Ob82/25t, 28. 10. 2025, `ECLI:AT:OGH0002:2020:RS0133412`, § 190 Abs 3, § 210 Abs 3 [sic: in der Normenkette; der Text nennt § 210 Abs 2]): »§ 190 Abs 3 ABGB ist auch auf Vereinbarungen vor dem Kinder- und Jugendhilfeträger nach § 210 Abs 2 ABGB anzuwenden, weil nicht anzunehmen ist, dass der Gesetzgeber Unterhaltsvereinbarungen beim Kinder- und Jugendhilfeträger hinsichtlich der (Nicht-)Verbindlichkeit für das Kind schlechter ausgestalten wollte als vor Gericht geschlossene Unterhaltsvereinbarungen.«
* **OGH RS0131091** (7Ob179/16y, 9. 11. 2016, `ECLI:AT:OGH0002:2016:RS0131091`, § 211): »Ein Antrag des Kinder‑ und Jugendhilfeträgers auf Obsorgeübertragung ist auch dann, wenn dieser die Frist des § 211 Abs 1 ABGB nicht gewahrt hat, inhaltlich zu prüfen und nicht allein wegen Fristversäumnis zurückzuweisen.«
* **OGH RS0143719** (6Ob202/25m, 24. 2. 2026, `ECLI:AT:OGH0002:2026:RS0143719`, § 211 Abs 1, § 177 Abs 2): »Die Obsorge über ein Kind ist als "bereits gerichtlich geregelt" im Sinn des § 177 Abs 2 ABGB anzusehen, wenn der KJHT in Wahrnehmung seiner Interimskompetenz nach § 211 Abs 1 zweiter Satz ABGB wegen Gefahr im Verzug bereits die erforderlichen Maßnahmen im Bereich der Pflege und Erziehung vorläufig wirksam getroffen hat.«
* **OGH RS0133567** (9Ob127/25d, 23. 4. 2026, `ECLI:AT:OGH0002:2021:RS0133567`, § 211): »Trifft der Kinder- und Jugendhilfeträger (bei Annahme von Gefahr in Verzug) Maßnahmen der Pflege und Erziehung selbst, wird er privatrechtlich (und nicht hoheitlich) tätig.« Das Modell trifft dazu keine Aussage.
* **OGH RS0132277** (7Ob93/26s, 24. 6. 2026, `ECLI:AT:OGH0002:2018:RS0132277`, § 211 Abs 2): »Der Kinder- und Jugendhilfeträger kann eine einstweilige Verfügung nach den §§ 382b und 382e EO sowie deren Vollzug als Vertreter des Minderjährigen beantragen, wenn der sonstige gesetzliche Vertreter einen erforderlichen Antrag nicht unverzüglich gestellt hat.« Der Rechtssatz nennt §§ 382b und 382e EO; der geltende Wortlaut des § 211 Abs 2 nennt §§ 382b, 382c und 382d EO. Warum die Paragraphen abweichen, ergab die Abfrage nicht.
* **OGH RS0129490** (8Ob127/19p, 16. 12. 2019, `ECLI:AT:OGH0002:2014:RS0129490`, § 211 Abs 1): »Anträge eines (obsorgeberechtigten) Elternteils, die auf ein umgehendes Rückgängigmachen einer Maßnahme des Jugendwohlfahrtsträgers nach § 211 Abs 1 Satz 2 ABGB abzielen, müssen innerhalb der Frist des § 107a Abs 1 Satz 2 AußStrG gestellt werden.« Die Frist selbst wurde nicht abgefragt.
* **OGH RS0130950** (3Ob135/16y, 22. 9. 2016, `ECLI:AT:OGH0002:2016:RS0130950`, § 211 Abs 1): »Ein Antrag auf Feststellung gemäß § 107a Abs 2 AußStrG, dass eine Maßnahme iSd § 211 Abs 1 ABGB unzulässig war, kann auch gestellt werden, wenn die Unzulässigkeit erst nachträglich (ab einem bestimmten Zeitpunkt) eingetreten ist.« Verfahrensrecht, nicht modelliert.
* **OGH RS0130067** (5Ob33/15m, 28. 4. 2015, `ECLI:AT:OGH0002:2016:RS0130067`, § 211): »Die durch § 215 Abs 1 ABGB aF gegebene Rechtslage erfuhr durch das KindNamRÄG 2013 keine materielle Änderung. Die wortgleiche Regelung findet sich nunmehr in § 211 ABGB idF KindNamRÄG 2013 BGBl I 2013/15.«
* RS0131472 (Gefährdungsabklärung nach dem Bundes-Kinder- und Jugendhilfegesetz, 5Ob17/17m) wurde gelesen und nicht verwertet; er betrifft die Voraussetzungen von Verfügungen nach § 181 und nicht den Wortlaut des § 211.
* Zu § 210 wurde ein zweiter Treffer (RS0048986, Fassung vor 2013) gelesen und nicht verwertet.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Lesart führt:**
* § 208 Abs 2 und 3 setzen „die schriftliche Zustimmung des sonstigen gesetzlichen Vertreters“ voraus. Wer das ist, wenn es keinen sonstigen gesetzlichen Vertreter gibt (etwa bei alleiniger Obsorge des Trägers), sagt der Wortlaut nicht; das Modell führt die Zustimmung als Tatsache (`vertreter_gdw`).
* § 208 Abs 4 Satz 1: Die Vertretungsbefugnis des sonstigen Vertreters wird „nicht eingeschränkt“; RS0047441 (zur Fassung vor 2013 und zu § 9 UVG) lässt den bisherigen Vertreter mit der Bestellung des Trägers zum Sachwalter für Unterhaltsansprüche die Vertretungsbefugnis verlieren; RS0049097 nimmt dagegen für den Fall der Bestellung auf Antrag der Mutter konkurrierende Vertretungsbefugnis an. Die beiden Rechtssätze betreffen unterschiedliche Bestellungsgründe (Unterhaltsvorschüsse einerseits, Sachwalterbestellung auf Antrag andererseits) und die Fassung vor 2013; ob § 208 Abs 4 Satz 1 den Wegfall der Vertretungsbefugnis bei Gewährung von Unterhaltsvorschüssen ausschließt, ist damit nicht entschieden. Das Modell bildet die Vertretungsbefugnis des sonstigen Vertreters nicht ab.
* § 208 Abs 5: „seine Erklärung nach Abs. 3 zurücknimmt“. Eine Erklärung nach Abs 3 gibt es nur für „andere Angelegenheiten“; das Modell lässt die Rücknahme deshalb nur dort wirken (`ruecknahme_nur_andere`). Der Widerruf der Zustimmung wirkt nur, wenn er schriftlich ist (`muendlicher_widerruf_beendet_nicht`).
* § 208 Abs 5 letzter Fall: „weil er ... nach Lage des Falles nichts mehr beizutragen vermag“ ist die Begründung der gerichtlichen Enthebung; das Modell führt die Enthebung als Tatsache und prüft die Begründung nicht.
* § 210 Abs 2 Satz 2: „die vor dem Kinder- und Jugendhilfeträger oder von ihm geschlossen und von ihm beurkundet werden“. Ob die Beurkundung auch für die vor dem Träger geschlossenen Vereinbarungen verlangt ist oder nur für die von ihm geschlossenen, sagt der Wortlaut nicht; das Modell führt beide Lesarten und beweist, dass sie nur abweichen, wenn die Vereinbarung vor dem Träger geschlossen, aber nicht von ihm beurkundet ist (`lesarten210_weichen_nur_ab`, `lesarten210_beispiel`).
* § 210 Abs 2 Satz 1: „Vereinbarungen über die Höhe gesetzlicher Unterhaltsleistungen“. Die Rechtsprechung RS0133412 wendet § 190 Abs 3 auf solche Vereinbarungen vor dem Träger an (siehe `KontakteInformation`); das Modell trifft hier nur die Aussage zur Genehmigung (`keine_genehmigung_hoehe`).
* § 211 Abs 1 Satz 2: „unverzüglich, jedenfalls innerhalb von acht Tagen“. Das Modell liest beides als zusätzliche Voraussetzungen: Der Antrag ist rechtzeitig, wenn er unverzüglich (Wertung) gestellt wird und nicht später als am achten Tag (`antrag_rechtzeitig_gdw`, `antrag_nach_acht_tagen_verspaetet`). Wie die acht Tage zu zählen sind (Beginn, Fristende), sagt der Wortlaut nicht; das Modell zählt volle Tage ab dem Zeitpunkt der Maßnahme und führt keinen Fristbeginn.
* § 211 Abs 1 Satz 2: Die Frist ist nach RS0131091 keine Ausschlussfrist für den Antrag; ein verspäteter Antrag ist inhaltlich zu prüfen (`verspaeteter_antrag_wird_geprueft`). Das ist eine Folge der Rechtsprechung, nicht des Wortlauts.
* § 211 Abs 2: „der sonstige gesetzliche Vertreter einen erforderlichen Antrag nicht unverzüglich gestellt hat“. „Erforderlich“ und „unverzüglich“ sind Wertungen; das Modell führt „erforderlich“ als Tatsache und „unverzüglich“ als Wertung (`ev_befugnis_gdw`). RS0132277 nennt andere Paragraphen der Exekutionsordnung als der Wortlaut (siehe oben).
* § 211 Abs 1 Satz 3: „Im Umfang der getroffenen Maßnahmen ist der Kinder- und Jugendhilfeträger vorläufig mit der Obsorge betraut.“ Das Modell führt nur die Folge aus RS0143719 für § 177 Abs 2 (`geregelt_nach_177_abs2`).

## Befunde

* **§ 208 Abs 1: Der Träger hat bei einem im Inland geborenen Kind den gesetzlichen Vertreter zu informieren, soweit es geboten scheint (`information_gdw`).**
* **§ 208 Abs 2, 3, 5: Der Träger ist Vertreter in Unterhalts- und Abstammungsangelegenheiten mit schriftlicher Zustimmung, in anderen Angelegenheiten zusätzlich bei Bereiterklärung; die Befugnis endet durch schriftlichen Widerruf, Rücknahme der Erklärung oder Enthebung (`vertreter_gdw`, `andere_braucht_bereiterklaerung`, `endet_gdw`, `ruecknahme_nur_andere`, `muendlicher_widerruf_beendet_nicht`).**
* **§ 210: Zur Anlegung des Vermögens braucht der Träger die Zustimmung des Gerichts nur im Fall des § 220; für Vereinbarungen über die Höhe gesetzlicher Unterhaltsleistungen braucht er keine Genehmigung; Auskünfte schuldet er, soweit das Kindeswohl nicht gefährdet wird (`zustimmung_nur_fall_220`, `keine_genehmigung_hoehe`, `auskunft_gdw`).**
* **§ 211 Abs 1: Bei Gefahr im Verzug darf der Träger vorläufig Maßnahmen treffen und muss die gerichtliche Entscheidung unverzüglich, spätestens innerhalb von acht Tagen beantragen; ein verspäteter Antrag wird dennoch inhaltlich geprüft (`befugnis_gefahr_im_verzug`, `antrag_nach_acht_tagen_verspaetet`, `verspaeteter_antrag_wird_geprueft`).**
* **§ 211 Abs 2: Der Träger kann die einstweilige Verfügung beantragen, wenn der sonstige gesetzliche Vertreter einen erforderlichen Antrag nicht unverzüglich gestellt hat (`ev_befugnis_gdw`).**

**Annahmen:** (1) Wertungen (geboten, Gefahr im Verzug, unverzüglich, Gefährdung des Kindeswohls) kommen als Eingabe; „feststehend schlägt offen“. (2) Tage der Frist sind volle Tage seit der Maßnahme. (3) Die Zustimmung des sonstigen gesetzlichen Vertreters, die Bereiterklärung des Trägers und die Beurkundung sind Tatsachen mit Pflichtfeld.

## Nicht modelliert

* § 208 Abs 1: die angemessene Frist nach der Geburt; der Umfang der Information und der Hilfe.
* § 208 Abs 4: die sinngemäße Geltung des § 169 (siehe `KindVertretung`) und die gegenseitige Verständigungspflicht; die Vertretungsbefugnis des sonstigen Vertreters.
* § 210 Abs 1 Satz 1: die Nichtanwendbarkeit der §§ 213, 224, 228, 229, 230 (nur zitiert; deren Inhalt ist nicht Teil dieses Moduls); die Wirkung des gerichtlichen Vergleichs (Exekutionstitel); die Vereinbarungen über den Unterhalt im Einzelnen.
* § 211 Abs 1 Satz 3: Umfang der vorläufigen Obsorge im Einzelnen; die Rechtsstellung des Trägers bei Maßnahmen (RS0133567: privatrechtliches Handeln); Rechtsschutz der Eltern (RS0129490, RS0130950, AußStrG).
* § 211 Abs 2: der Inhalt der einstweiligen Verfügungen (§§ 382b, 382c, 382d EO); der Vollzug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 208, 210, 211 ABGB, OGH RS0131091, RS0143719, RS0133412, RS0132277, RS0049097 | `vertreter_gdw`, `endet_gdw`, `lesarten210_weichen_nur_ab`, `antrag_nach_acht_tagen_verspaetet`, `verspaeteter_antrag_wird_geprueft`

namespace AustrianLawLean.ABGB.KjhtAufgaben

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Information und Vertretung (§ 208 ABGB) -/

/-- § 208 Abs 1: Muss der Träger den gesetzlichen Vertreter informieren? Bei einem im Inland
geborenen Kind, soweit es nach den Umständen geboten scheint (Wertung). -/
def informationspflicht (imInlandGeboren : Bool) (geboten : Wertung) : Wertung :=
  und (ofBool imInlandGeboren) geboten

theorem information_gdw (i : Bool) (g : Wertung) :
    informationspflicht i g = ja ↔ i = true ∧ g = ja := by
  cases i <;> cases g <;> simp [informationspflicht, und, ofBool]

/-- Die Angelegenheiten nach Abs 2 und 3. -/
inductive Angelegenheit208 where
  /-- Festsetzung oder Durchsetzung der Unterhaltsansprüche (Abs 2). -/
  | unterhalt
  /-- Abstammungsangelegenheiten (Abs 2). -/
  | abstammung
  /-- Andere Angelegenheiten (Abs 3). -/
  | andere
  deriving DecidableEq, Repr

/-- § 208 Abs 2, 3: Ist der Träger Vertreter des Kindes? In Unterhalts- und
Abstammungsangelegenheiten mit schriftlicher Zustimmung des sonstigen gesetzlichen Vertreters, in
anderen Angelegenheiten zusätzlich, wenn er sich zur Vertretung bereit erklärt hat. -/
def traegerIstVertreter (a : Angelegenheit208) (zustimmungSchriftlich bereitErklaert : Bool) : Bool :=
  zustimmungSchriftlich &&
    (match a with
     | .andere => bereitErklaert
     | _ => true)

theorem vertreter_gdw (a : Angelegenheit208) (z b : Bool) :
    traegerIstVertreter a z b = true ↔
      z = true ∧ (a = .andere → b = true) := by
  cases a <;> cases z <;> cases b <;> simp [traegerIstVertreter]

theorem unterhalt_ohne_zustimmung_nicht (b : Bool) :
    traegerIstVertreter .unterhalt false b = false := by
  simp [traegerIstVertreter]

theorem unterhalt_mit_zustimmung (b : Bool) :
    traegerIstVertreter .unterhalt true b = true := by
  simp [traegerIstVertreter]

theorem andere_braucht_bereiterklaerung :
    traegerIstVertreter .andere true false = false ∧ traegerIstVertreter .andere true true = true := by
  decide

/-- § 208 Abs 5: Endet die Vertretungsbefugnis des Trägers? Durch schriftlichen Widerruf der
Zustimmung, durch Rücknahme der Erklärung nach Abs 3 (nur bei anderen Angelegenheiten) oder
durch Enthebung durch das Gericht. -/
def vertretungsbefugnisEndet (a : Angelegenheit208) (widerruf widerrufSchriftlich ruecknahme
    enthoben : Bool) : Bool :=
  (widerruf && widerrufSchriftlich) ||
    (match a with
     | .andere => ruecknahme
     | _ => false) ||
    enthoben

theorem endet_gdw (a : Angelegenheit208) (w s r e : Bool) :
    vertretungsbefugnisEndet a w s r e = true ↔
      (w = true ∧ s = true) ∨ (a = .andere ∧ r = true) ∨ e = true := by
  cases a <;> cases w <;> cases s <;> cases r <;> cases e <;> simp [vertretungsbefugnisEndet]

theorem muendlicher_widerruf_beendet_nicht (a : Angelegenheit208) :
    vertretungsbefugnisEndet a true false false false = false := by
  cases a <;> simp [vertretungsbefugnisEndet]

theorem ruecknahme_nur_andere (a : Angelegenheit208) (h : a ≠ .andere) :
    vertretungsbefugnisEndet a false false true false = false := by
  cases a <;> simp_all [vertretungsbefugnisEndet]

theorem enthebung_beendet (a : Angelegenheit208) (w s r : Bool) :
    vertretungsbefugnisEndet a w s r true = true := by
  simp [vertretungsbefugnisEndet]

/-! ## Vermögen, Vereinbarungen, Auskunft (§ 210 ABGB) -/

/-- § 210 Abs 1 Satz 2: Der Träger muss vor der Anlegung des Vermögens eines Minderjährigen
nur im Fall des § 220 die Zustimmung des Gerichts einholen. -/
def zustimmungVorAnlegung (anlegung fall220 : Bool) : Bool := anlegung && fall220

theorem zustimmung_nur_fall_220 :
    zustimmungVorAnlegung true true = true ∧ zustimmungVorAnlegung true false = false := by
  decide

theorem ohne_anlegung_keine_zustimmung (f : Bool) : zustimmungVorAnlegung false f = false := by
  simp [zustimmungVorAnlegung]

/-- § 210 Abs 2 Satz 1: Bedarf der Träger zum Abschluss der Vereinbarung der Genehmigung des
Gerichts? Für Vereinbarungen über die Höhe gesetzlicher Unterhaltsleistungen nein; sonst keine
Aussage. -/
def bedarfGenehmigung (hoeheGesetzlicherUnterhalt : Bool) : Option Bool :=
  if hoeheGesetzlicherUnterhalt then some false else none

theorem keine_genehmigung_hoehe : bedarfGenehmigung true = some false := rfl

theorem genehmigung_andere_keine_aussage : bedarfGenehmigung false = none := rfl

/-- Lesarten von Abs 2 Satz 2: Muss auch die vor dem Träger geschlossene Vereinbarung von ihm
beurkundet sein? -/
inductive Lesart210 where
  | beurkundungImmer
  | beurkundungNurBeiVonIhmGeschlossen
  deriving DecidableEq, Repr

/-- § 210 Abs 2 Satz 2: Hat die Vereinbarung die Wirkung eines gerichtlichen Vergleichs? -/
def wirkungGerichtlicherVergleich (l : Lesart210) (vorTraegerGeschlossen vonTraegerGeschlossen
    vonTraegerBeurkundet : Bool) : Bool :=
  (vorTraegerGeschlossen &&
    (match l with
     | .beurkundungImmer => vonTraegerBeurkundet
     | .beurkundungNurBeiVonIhmGeschlossen => true)) ||
  (vonTraegerGeschlossen && vonTraegerBeurkundet)

theorem von_ihm_geschlossen_und_beurkundet (l : Lesart210) (v : Bool) :
    wirkungGerichtlicherVergleich l v true true = true := by
  cases l <;> cases v <;> simp [wirkungGerichtlicherVergleich]

theorem von_ihm_ohne_beurkundung_nicht (l : Lesart210) :
    wirkungGerichtlicherVergleich l false true false = false := by
  cases l <;> simp [wirkungGerichtlicherVergleich]

theorem lesarten210_weichen_nur_ab (v n b : Bool)
    (hne : wirkungGerichtlicherVergleich .beurkundungImmer v n b ≠
      wirkungGerichtlicherVergleich .beurkundungNurBeiVonIhmGeschlossen v n b) :
    v = true ∧ b = false := by
  cases v <;> cases n <;> cases b <;> simp_all [wirkungGerichtlicherVergleich]

theorem lesarten210_beispiel :
    wirkungGerichtlicherVergleich .beurkundungImmer true false false = false ∧
    wirkungGerichtlicherVergleich .beurkundungNurBeiVonIhmGeschlossen true false false = true := by
  decide

/-- § 210 Abs 3: Muss der Träger der Person, die das Kind pflegt und erzieht oder gesetzlich
vertritt, Auskunft über seine Vertretungstätigkeit erteilen? Soweit das Wohl des Kindes nicht
gefährdet wird. -/
def auskunftspflicht (berechtigtePerson : Bool) (gefaehrdet : Wertung) : Wertung :=
  und (ofBool berechtigtePerson) (nicht gefaehrdet)

theorem auskunft_gdw (b : Bool) (g : Wertung) :
    auskunftspflicht b g = ja ↔ b = true ∧ g = nein := by
  cases b <;> cases g <;> simp [auskunftspflicht, und, nicht, ofBool]

/-! ## Eilmaßnahmen (§ 211 ABGB) -/

/-- § 211 Abs 1 Satz 2: Darf der Träger bei Gefahr im Verzug vorläufig Maßnahmen der Pflege und
Erziehung selbst treffen? Nur die erforderlichen Maßnahmen und nur bei Gefahr im Verzug. -/
def befugnisGefahrImVerzug (gefahrImVerzug massnahmeErforderlich : Wertung) : Wertung :=
  und gefahrImVerzug massnahmeErforderlich

theorem befugnis_gefahr_im_verzug (g m : Wertung) :
    befugnisGefahrImVerzug g m = ja ↔ g = ja ∧ m = ja := by
  cases g <;> cases m <;> simp [befugnisGefahrImVerzug, und]

theorem ohne_gefahr_im_verzug_keine_befugnis (m : Wertung) :
    befugnisGefahrImVerzug nein m = nein := by
  cases m <;> simp [befugnisGefahrImVerzug, und]

/-- § 211 Abs 1 Satz 2: Ist der Antrag auf die gerichtliche Entscheidung rechtzeitig? Er muss
unverzüglich (Wertung) und jedenfalls innerhalb von acht Tagen gestellt werden. -/
def antragRechtzeitig (tage : Nat) (unverzueglich : Wertung) : Wertung :=
  und unverzueglich (ofBool (tage ≤ 8))

theorem antrag_rechtzeitig_gdw (t : Nat) (u : Wertung) :
    antragRechtzeitig t u = ja ↔ u = ja ∧ t ≤ 8 := by
  cases u <;> by_cases h : t ≤ 8 <;> simp [antragRechtzeitig, und, ofBool, h]

/-- Nach acht Tagen ist der Antrag verspätet, gleich wie die Wertung der Unverzüglichkeit
ausfällt. -/
theorem antrag_nach_acht_tagen_verspaetet (t : Nat) (h : 8 < t) (u : Wertung) :
    antragRechtzeitig t u = nein := by
  have h' : ¬ t ≤ 8 := by omega
  cases u <;> simp [antragRechtzeitig, und, ofBool, h']

/-- Am achten Tag ist die Frist gewahrt, wenn der Antrag unverzüglich gestellt wird. -/
theorem antrag_am_achten_tag : antragRechtzeitig 8 ja = ja ∧ antragRechtzeitig 9 ja = nein := by
  decide

/-- Die Behandlung des Antrags des Trägers nach der Maßnahme. -/
structure Behandlung where
  /-- Die Frist wurde nicht gewahrt. -/
  fristVerletzt : Bool
  /-- Der Antrag wird inhaltlich geprüft. -/
  inhaltlichGeprueft : Bool
  deriving DecidableEq, Repr

/-- RS0131091: Auch ein nach Fristablauf gestellter Antrag wird inhaltlich geprüft. -/
def behandlung (tage : Nat) : Behandlung := ⟨decide (8 < tage), true⟩

theorem verspaeteter_antrag_wird_geprueft (t : Nat) (h : 8 < t) :
    behandlung t = ⟨true, true⟩ := by
  simp [behandlung, h]

theorem rechtzeitiger_antrag_wird_geprueft (t : Nat) (h : t ≤ 8) :
    behandlung t = ⟨false, true⟩ := by
  have h' : ¬ 8 < t := by omega
  simp [behandlung, h']

/-- RS0143719: Hat der Träger bei Gefahr im Verzug die erforderlichen Maßnahmen der Pflege und
Erziehung vorläufig getroffen, so ist die Obsorge als bereits gerichtlich geregelt im Sinn des
§ 177 Abs 2 anzusehen; sonst trifft die Entscheidung dazu keine Aussage. -/
def geregeltNach177Abs2 (massnahmenGetroffen : Bool) : Option Bool :=
  if massnahmenGetroffen then some true else none

theorem geregelt_nach_177_abs2 : geregeltNach177Abs2 true = some true := rfl

theorem nicht_getroffen_keine_aussage : geregeltNach177Abs2 false = none := rfl

/-- § 211 Abs 2: Kann der Träger die einstweilige Verfügung als Vertreter beantragen? Wenn ein
Antrag erforderlich ist und der sonstige gesetzliche Vertreter ihn nicht unverzüglich gestellt
hat. -/
def evBefugnis (antragErforderlich : Bool) (vertreterUnverzueglichGestellt : Wertung) : Wertung :=
  und (ofBool antragErforderlich) (nicht vertreterUnverzueglichGestellt)

theorem ev_befugnis_gdw (e : Bool) (u : Wertung) :
    evBefugnis e u = ja ↔ e = true ∧ u = nein := by
  cases e <;> cases u <;> simp [evBefugnis, und, nicht, ofBool]

/-! ## Beispiele -/

example : informationspflicht true ja = ja ∧ informationspflicht false ja = nein := by decide
example : informationspflicht true offen = offen := by decide
example : traegerIstVertreter .abstammung true false = true := by decide
example : vertretungsbefugnisEndet .unterhalt false false true false = false := by decide
example : vertretungsbefugnisEndet .andere false false true false = true := by decide
example : antragRechtzeitig 7 ja = ja ∧ antragRechtzeitig 9 ja = nein := by decide
example : antragRechtzeitig 7 nein = nein := by decide
example : antragRechtzeitig 7 offen = offen := by decide
example : antragRechtzeitig 9 offen = nein := by decide
example : behandlung 9 = ⟨true, true⟩ := by decide
example : behandlung 8 = ⟨false, true⟩ := by decide
example : auskunftspflicht true nein = ja := by decide
example : auskunftspflicht true ja = nein := by decide
example : evBefugnis true nein = ja := by decide
example : evBefugnis true ja = nein := by decide

end AustrianLawLean.ABGB.KjhtAufgaben
