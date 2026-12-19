import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Erlassung


/-!
# Kosten der Behörden (§§ 75, 76, 77, 78a, 79 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 75 (`NOR12063074`), § 76 (`NOR40272702`), § 77 (`NOR40095842`), § 78a (`NOR40254635`), § 79 (`NOR12063079`).

Zitate:
* **§ 75 AVG:**
  * § 75 Abs 1: „Sofern sich aus den §§ 76 bis 78 nicht anderes ergibt, sind die Kosten für die Tätigkeit der Behörden im Verwaltungsverfahren von Amts wegen zu tragen.“
  * § 75 Abs 2: „Die Heranziehung der Beteiligten zu anderen als den in den §§ 76 bis 78 vorgesehenen Leistungen, unter welchem Titel immer, ist unzulässig.“
  * § 75 Abs 3: „Die gesetzlichen Bestimmungen über die Stempel- und Rechtsgebühren des Bundes bleiben unberührt.“
* **§ 76 AVG:**
  * § 76 Abs 1 Satz 1: „Erwachsen der Behörde bei einer Amtshandlung Barauslagen, so hat dafür, sofern nach den Verwaltungsvorschriften nicht auch diese Auslagen von Amts wegen zu tragen sind, die Partei aufzukommen, die den verfahrenseinleitenden Antrag gestellt hat.“
  * § 76 Abs 1 Satz 2: „Als Barauslagen gelten auch die Gebühren, die den Sachverständigen und Dolmetschern zustehen.“
  * § 76 Abs 1 Satz 3: „Kosten, die der Behörde aus ihrer Verpflichtung nach § 17a erwachsen, sowie die einem Gehörlosendolmetscher zustehenden Gebühren gelten nicht als Barauslagen.“
  * § 76 Abs 1 Satz 4: „Im Fall des § 52 Abs. 2 Z 3 hat die Partei für die Gebühren, die den nichtamtlichen Sachverständigen zustehen, nur so weit aufzukommen, als sie den von ihr bestimmten Betrag nicht überschreiten.“
  * § 76 Abs 2 Satz 1: „Wurde jedoch die Amtshandlung durch das Verschulden eines anderen Beteiligten verursacht, so sind die Auslagen von diesem zu tragen.“
  * § 76 Abs 2 Satz 2: „Wurde die Amtshandlung von Amts wegen angeordnet, so belasten die Auslagen den Beteiligten dann, wenn sie durch sein Verschulden herbeigeführt worden sind.“
  * § 76 Abs 3: „Treffen die Voraussetzungen der vorangehenden Absätze auf mehrere Beteiligte zu, so sind die Auslagen auf die einzelnen Beteiligten angemessen zu verteilen.“
  * § 76 Abs 4: „Ist eine Amtshandlung nicht ohne größere Barauslagen durchführbar, so kann die Partei, die den verfahrenseinleitenden Antrag gestellt hat, zum Erlag eines entsprechenden Vorschusses verhalten werden.“
  * § 76 Abs 5: „Die Kosten, die der Behörde aus ihrer Verpflichtung nach § 17a erwachsen, sowie die den Sachverständigen und Dolmetschern zustehenden Gebühren sind – falls hiefür nicht die Beteiligten des Verfahrens aufzukommen haben – von jenem Rechtsträger zu tragen, in dessen Namen die Behörde in der Angelegenheit gehandelt hat.“
* **§ 77 AVG:**
  * § 77 Abs 1 Satz 1: „Für Amtshandlungen der Behörden außerhalb des Amtes können Kommissionsgebühren eingehoben werden.“
  * § 77 Abs 1 Satz 2: „Hinsichtlich der Verpflichtung zur Entrichtung dieser Gebühren ist § 76 sinngemäß anzuwenden.“
  * § 77 Abs 2 Satz 1: „Die Kommissionsgebühren sind in Pauschalbeträgen (nach Tarifen) oder, soweit keine Pauschalbeträge (Tarife) festgesetzt sind, als Barauslagen nach § 76 aufzurechnen.“
  * § 77 Abs 2 Satz 2: „Die Pauschalbeträge (Tarife) sind nach der für die Amtshandlung aufgewendeten Zeit, nach der Entfernung des Ortes der Amtshandlung vom Amt oder nach der Zahl der notwendigen Amtsorgane festzusetzen.“
  * § 77 Abs 3: „Die Festsetzung der Pauschalbeträge (Tarife) erfolgt durch Verordnung der Bundesregierung, für die Behörden der Länder und Gemeinden durch Verordnung der Landesregierung.“
  * § 77 Abs 4: „Die Kommissionsgebühren sind von der Behörde, die die Amtshandlung vorgenommen hat, einzuheben und fließen der Gebietskörperschaft zu, die den Aufwand dieser Behörde zu tragen hat.“
  * § 77 Abs 5: „Entsenden andere am Verfahren beteiligte Verwaltungsbehörden Amtsorgane, so sind von der die Amtshandlung führenden Behörde Kommissionsgebühren nach den für die entsendeten Organe geltenden Tarifen als Barauslagen einzuheben und dem Rechtsträger, dem die entsendeten Verwaltungsorgane zugehören, zu übermitteln.“
  * § 77 Abs 6: „§ 76 Abs. 4 gilt auch für die Kommissionsgebühren.“
* **§ 78a AVG:**
  * § 78a Satz 1: „Von den Bundesverwaltungsabgaben befreit sind“
  * § 78a Z 1: „die Erteilung von Rechtsbelehrungen und die Erstellung von Kopien oder Ausdrucken von Akten oder Aktenteilen,“
  * § 78a Z 2: „die Bestimmung der Gebühren der nichtamtlichen Sachverständigen und nichtamtlichen Dolmetscher und“
  * § 78a Z 3: „Amtshandlungen, die durch Katastrophenschäden (insbesondere Hochwasser-, Erdrutsch-, Vermurungs- und Lawinenschäden) veranlasst worden sind.“
* **§ 79 AVG:**
  * § 79: „Die in den §§ 76 bis 78 vorgesehenen Leistungen sind nur insoweit einzuheben, als dadurch der notwendige Unterhalt des Beteiligten und der Personen, für die er nach dem Gesetz zu sorgen hat, nicht gefährdet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 75 (0 Treffer), § 76 (0), § 77 (0), § 78a (0), § 79 (0). Nicht abgefragt: VwGH und VfGH (zu den Barauslagen und Kommissionsgebühren wären sie die einzige ergiebige Quelle; die Abfrage bei der Justiz ergab keinen Rechtssatz). Es gibt daher hier keine Rechtsprechungssätze im Modell; „keine Treffer“ heißt nicht ‚keine Rechtsprechung‘.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 75 Abs 1 sagt, die Kosten der Behörden seien von Amts wegen zu tragen, soweit sich aus §§ 76 bis 78 nichts anderes ergibt; § 75 Abs 2 erklärt jede andere Heranziehung der Beteiligten für unzulässig. Das Modell liefert für andere Leistungen `unzulaessig`, für die drei Leistungsarten „nach §§ 76 bis 78“ (die Voraussetzungen stehen dort).
* § 76 Abs 2 Satz 2 sagt, bei einer von Amts wegen angeordneten Amtshandlung belasten die Auslagen den Beteiligten „dann“, wenn sie durch sein Verschulden herbeigeführt worden sind. Das Modell liest „dann, wenn“ als Bedingung: Ohne Verschulden trägt die Behörde (§ 75 Abs 1), nicht der Antragsteller nach Abs 1 (`traeger_beispiele`). Eine Rechtsprechungsstelle dazu wurde nicht abgefragt.
* § 76 Abs 2 Satz 1 beginnt mit „jedoch“. Ob das Verschulden eines anderen Beteiligten auch dann den Verursacher belastet, wenn die Verwaltungsvorschriften die Auslagen nach Abs 1 Satz 1 von Amts wegen tragen lassen, sagt der Text nicht; das Modell lässt diesen Fall `offen` (`traeger_beispiele`), die Auslagen von Amts wegen stehen nur bei feststehend fehlendem Verschulden fest.
* § 76 Abs 1 Satz 1 und Abs 2 verteilen die Barauslagen zwischen Antragsteller und anderem Beteiligten; wer bei Verschulden mehrerer zahlt, regelt Abs 3 („angemessen zu verteilen“), ohne Maßstab. Das Modell prüft nur, dass die Teile den Betrag decken (`verteilung_beispiele`), die Angemessenheit ist eine Wertung.
* § 76 Abs 5 nennt den Rechtsträger, „in dessen Namen die Behörde in der Angelegenheit gehandelt hat“; wer das im Einzelfall ist, hängt von der Organisation ab. Das Modell führt ihn als Ergebnis `rechtstraeger`, ohne ihn zu bestimmen.
* § 77 Abs 1 Satz 1 lässt Kommissionsgebühren „für Amtshandlungen der Behörden außerhalb des Amtes“ zu; für Amtshandlungen im Amt sagt der Text nichts, das Modell liefert dort `none`, nicht „unzulässig“ (die Unzulässigkeit folgt aus § 75 Abs 2).
* § 79 spricht vom „notwendigen Unterhalt“ des Beteiligten und der Personen, für die er zu sorgen hat; die Höhe nennt der Text nicht. Das Modell nimmt sie als Beträge des Aufrufers.
* § 78a betrifft nur Bundesverwaltungsabgaben (§ 78 gehört nicht zu diesem Paket); „insbesondere Hochwasser-, Erdrutsch-, Vermurungs- und Lawinenschäden“ in Z 3 ist beispielhaft, das Modell fasst es als Wertung.

## Befunde

* **Leistungen der Beteiligten (`tragung_beispiele`, `heranziehung_beispiele`):** Außer den drei Leistungen der §§ 76 bis 78 darf kein Beteiligter herangezogen werden; sonst trägt die Behörde.
* **Barauslagen (`barauslage_art_beispiele`, `traeger_beispiele`, `traeger_monoton`):** Antragsteller; bei Verschulden eines anderen Beteiligten dieser; bei amtswegiger Anordnung nur bei Verschulden; Kosten nach § 17a und Gehörlosendolmetscher sind keine Barauslagen; Sachverständigen- und Dolmetschergebühren trägt, wenn kein Beteiligter aufkommt, der Rechtsträger (Abs 5).
* **Obergrenze bei der Gebühr nichtamtlicher Sachverständiger (`parteibetrag_beispiele`):** Im Fall des § 52 Abs 2 Z 3 trägt die Partei höchstens den von ihr bestimmten Betrag.
* **Verteilung und Vorschuss (`verteilung_beispiele`, `vorschuss_beispiele`):** Die Teile müssen den Betrag decken; der Vorschuss darf nur dem Antragsteller und höchstens in der Höhe der erwarteten Barauslagen abverlangt werden.
* **Kommissionsgebühren (`verrechnung_beispiele`, `verordnungsgeber_beispiele`, `betrag_beispiele`):** Pauschalbetrag, sonst Barauslage; Verordnung der Bundesregierung für Bundesbehörden, der Landesregierung für Behörden der Länder und Gemeinden; bei entsandten Organen nach deren Tarif.
* **Befreiung (`befreit_beispiele`):** Rechtsbelehrung, Kopien, Gebührenbestimmung und Katastrophenschäden.
* **Schutz des Unterhalts (`einzuheben_beispiele`, `einzuheben_nie_mehr_als_frei`):** Eingehoben wird nur, was nach Abzug des notwendigen Unterhalts bleibt.

**Annahmen:**
* Beträge in ganzen Cent; Verschulden, Angemessenheit, Katastrophenschaden und die Notwendigkeit der Barauslagen sind Wertungen oder Beträge des Aufrufers mit der Voreinstellung offen.
* „Von Amts wegen zu tragen“ (§ 75 Abs 1) heißt hier: vom Rechtsträger der Behörde getragen; die Verteilung innerhalb des Staates ist nicht Gegenstand.

## Nicht modelliert

* @nicht-modelliert p75/abs3: Vorbehaltsklausel zugunsten der Stempel- und Rechtsgebühren des Bundes (Verweis auf fremdes Recht ohne eigene Voraussetzung). Nur zitiert.
* @nicht-modelliert p77/abs2/satz2: Anweisung an den Verordnungsgeber, die Pauschalbeträge nach Zeit, Entfernung oder Zahl der Organe festzusetzen (Inhalt der Tarife, keine Rechenregel im Gesetz selbst). Nur zitiert.
* @nicht-modelliert p77/abs4: Einhebung durch die Behörde, die die Amtshandlung vorgenommen hat, und Zufluss an die Gebietskörperschaft, die deren Aufwand trägt (Zuordnung zwischen Rechtsträgern ohne Rechenregel). Nur zitiert.
* Die Höhe der Gebühren der Sachverständigen und Dolmetscher (Gebührenanspruchsgesetz), der Begriff der Barauslage im Einzelnen, die Bundesverwaltungsabgaben selbst (§ 78), die Tarife der Kommissionsgebühren (Verordnungen nach § 77 Abs 3), die Stempel- und Rechtsgebühren, die Gebühren nach § 76a (aufgehoben), die Rechtsbehelfe gegen die Kostenvorschreibung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75 bis 77, 78a, 79 AVG (Barauslagen, Kommissionsgebühren, Kosten der Behörde) | `heranziehung_beispiele`, `tragung_beispiele`, `tragung_monoton`

namespace AustrianLawLean.AVG.KostenBehoerden

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Erlassung (Pruefung)

/-! ## § 75 AVG: Grundsatz -/

/-- Die Leistungsart, zu der ein Beteiligter herangezogen werden soll. -/
inductive Leistung where
  /-- Ersatz von Barauslagen (§ 76). -/
  | barauslagen
  /-- Kommissionsgebühren (§ 77). -/
  | kommissionsgebuehren
  /-- Bundesverwaltungsabgaben (§ 78). -/
  | bundesverwaltungsabgaben
  /-- Jede andere Leistung. -/
  | andere
  deriving DecidableEq, Repr

/-- Zulässigkeit der Heranziehung eines Beteiligten. -/
inductive Heranziehung where
  /-- Unzulässig (§ 75 Abs 2). -/
  | unzulaessig
  /-- Nur unter den Voraussetzungen der §§ 76 bis 78 (dort geregelt). -/
  | nachParagraphen76bis78
  deriving DecidableEq, Repr

/-- § 75 Abs 2 AVG: Die Heranziehung der Beteiligten zu anderen als den in den §§ 76 bis 78 vorgesehenen Leistungen, unter welchem Titel immer, ist unzulässig.
    @key p75/abs2 -/
def heranziehung (l : Leistung) : Heranziehung :=
  match l with
  | .andere => .unzulaessig
  | _ => .nachParagraphen76bis78

/-- **Satz (Beispiele, beidseitig):** Andere Leistungen sind unzulässig, die drei Leistungen der §§ 76 bis 78 nicht. -/
theorem heranziehung_beispiele :
    heranziehung .andere = .unzulaessig ∧ heranziehung .barauslagen = .nachParagraphen76bis78 ∧
    heranziehung .kommissionsgebuehren = .nachParagraphen76bis78 ∧ heranziehung .bundesverwaltungsabgaben = .nachParagraphen76bis78 := by
  decide

/-- Wer die Kosten der Behörde trägt. -/
inductive Tragung where
  /-- Von Amts wegen (§ 75 Abs 1). -/
  | vonAmtsWegen
  /-- Ein Beteiligter nach den §§ 76 bis 78. -/
  | beteiligter
  /-- Hängt an der offenen Wertung, ob die Voraussetzungen der §§ 76 bis 78 vorliegen. -/
  | offen
  deriving DecidableEq, Repr

/-- `Tragung` als flacher Ergebnistyp. -/
instance : Verfeinerbar Tragung := Verfeinerbar.flach Tragung.offen

/-- § 75 Abs 1 AVG: Sofern sich aus den §§ 76 bis 78 nicht anderes ergibt, sind die Kosten für die Tätigkeit der Behörden im Verwaltungsverfahren von
    Amts wegen zu tragen. `voraussetzungen`: die Voraussetzungen, nach denen die §§ 76 bis 78 den Beteiligten belasten, liegen vor (Wertung); bei
    anderen Leistungen als jenen der §§ 76 bis 78 trägt immer die Behörde.
    @key p75/abs1 -/
def tragung (l : Leistung) (voraussetzungen : Wertung) : Tragung :=
  match l with
  | .andere => .vonAmtsWegen
  | _ =>
    match voraussetzungen with
    | .ja => .beteiligter
    | .nein => .vonAmtsWegen
    | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge, feststehend schlägt offen):** Bei anderen Leistungen trägt die Behörde, auch wenn die Wertung offen ist; sonst entscheidet sie. -/
theorem tragung_beispiele :
    tragung .andere .offen = .vonAmtsWegen ∧ tragung .andere .ja = .vonAmtsWegen ∧ tragung .barauslagen .ja = .beteiligter ∧
    tragung .barauslagen .nein = .vonAmtsWegen ∧ tragung .kommissionsgebuehren .offen = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Wertung, verfeinert sich die Tragung. -/
theorem tragung_monoton (l : Leistung) : Monoton (fun w : Wertung => tragung l w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show tragung l a = .offen ∨ tragung l a = tragung l a'
  rcases h' with rfl | rfl
  · cases l <;> cases a' <;> simp [tragung]
  · exact Or.inr rfl

/-! ## § 76 AVG: Barauslagen -/

/-- Die Art des Aufwands, den die Behörde bei einer Amtshandlung hat. -/
inductive Art where
  /-- Sonstige Barauslagen (etwa Reisekosten, Ersatz an Zeugen). -/
  | sonstige
  /-- Die Gebühr der Sachverständigen. -/
  | gutachter
  /-- Die Gebühr der Dolmetscher. -/
  | dolmetsch
  /-- Kosten aus der Verpflichtung der Behörde nach § 17a. -/
  | kostenNach17a
  /-- Die Gebühr eines Gehörlosendolmetschers. -/
  | gehoerlosendolmetscher
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 2 und 3 AVG: Als Barauslagen gelten auch die Gebühren der Sachverständigen und Dolmetscher; die Kosten aus der Verpflichtung nach § 17a und die
    Gebühren eines Gehörlosendolmetschers gelten nicht als Barauslagen.
    @key p76/abs1/satz2
    @key p76/abs1/satz3 -/
def istBarauslage (a : Art) : Bool :=
  match a with
  | .kostenNach17a => false
  | .gehoerlosendolmetscher => false
  | _ => true

/-- **Satz (Beispiele, beidseitig):** Sonstige Barauslagen, Gutachter und Dolmetscher gelten als Barauslagen; Kosten nach § 17a und Gehörlosendolmetscher nicht. -/
theorem barauslage_art_beispiele :
    istBarauslage .sonstige = true ∧ istBarauslage .gutachter = true ∧ istBarauslage .dolmetsch = true ∧
    istBarauslage .kostenNach17a = false ∧ istBarauslage .gehoerlosendolmetscher = false := by
  decide

/-- Wer die Barauslagen im Einzelfall trägt. -/
inductive Barauslagentraeger where
  /-- Die Behörde von Amts wegen (§ 75 Abs 1; keine Verwaltungsvorschrift oder keine Verschuldensfolge belastet einen Beteiligten). -/
  | vonAmtsWegen
  /-- Der Rechtsträger, in dessen Namen die Behörde gehandelt hat (§ 76 Abs 5). -/
  | rechtstraeger
  /-- Die Partei, die den verfahrenseinleitenden Antrag gestellt hat (Abs 1 Satz 1). -/
  | antragsteller
  /-- Der Beteiligte, durch dessen Verschulden die Amtshandlung verursacht wurde (Abs 2). -/
  | verursacher
  /-- Hängt an der offenen Wertung „Verschulden“. -/
  | offen
  deriving DecidableEq, Repr

/-- `Barauslagentraeger` als flacher Ergebnistyp. -/
instance : Verfeinerbar Barauslagentraeger := Verfeinerbar.flach Barauslagentraeger.offen

/-- Die Tatsachen für die Verteilung der Barauslagen. -/
structure Fall where
  /-- Die Art des Aufwands. -/
  art : Art
  /-- Nach den Verwaltungsvorschriften sind auch diese Auslagen von Amts wegen zu tragen (Abs 1 Satz 1). -/
  vonAmtsWegenNachVorschrift : Bool
  /-- Die Amtshandlung wurde von Amts wegen angeordnet (Abs 2 Satz 2); sonst auf Antrag. -/
  vonAmtsWegenAngeordnet : Bool
  /-- Die Beteiligten kommen anderweitig (nach anderen Vorschriften) für die Kosten auf (Abs 5). -/
  beteiligteKommenAuf : Bool
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 1, Abs 2 und Abs 5 AVG: Wer trägt den Aufwand? Gilt der Aufwand nicht als Barauslage (Kosten nach § 17a, Gehörlosendolmetscher), trägt ihn der Rechtsträger,
    falls nicht die Beteiligten aufkommen. Sonst: nach Verwaltungsvorschrift von Amts wegen; sonst bei Anordnung auf Antrag der Antragsteller, bei Verschulden eines anderen
    Beteiligten dieser; bei Anordnung von Amts wegen der Beteiligte nur bei Verschulden. Sachverständigen- und Dolmetschergebühren, die kein Beteiligter trägt, trägt
    der Rechtsträger. `verschulden`: die Amtshandlung wurde durch das Verschulden eines (anderen) Beteiligten verursacht (Wertung).
    @key p76/abs1/satz1
    @key p76/abs2/satz1
    @key p76/abs2/satz2
    @key p76/abs5 -/
def traeger (f : Fall) (verschulden : Wertung) : Barauslagentraeger :=
  if !istBarauslage f.art then
    (if f.beteiligteKommenAuf then .offen else .rechtstraeger)
  else
    let basis : Barauslagentraeger :=
      if f.vonAmtsWegenNachVorschrift then (match verschulden with | .nein => .vonAmtsWegen | _ => .offen)
      else match verschulden with
        | .ja => .verursacher
        | .nein => if f.vonAmtsWegenAngeordnet then .vonAmtsWegen else .antragsteller
        | .offen => .offen
    if basis == .vonAmtsWegen && (f.art == .gutachter || f.art == .dolmetsch) then .rechtstraeger else basis

/-- **Satz (Beispiele, alle Ausgänge):** Antrag ohne Verschulden: Antragsteller; mit Verschulden: Verursacher; von Amts wegen angeordnet ohne Verschulden: Behörde;
    nach Verwaltungsvorschrift von Amts wegen; Gutachtergebühren ohne Beteiligten: Rechtsträger; Kosten nach § 17a: Rechtsträger; offen. -/
theorem traeger_beispiele :
    traeger ⟨.sonstige, false, false, false⟩ .nein = .antragsteller ∧ traeger ⟨.sonstige, false, false, false⟩ .ja = .verursacher ∧
    traeger ⟨.sonstige, false, true, false⟩ .nein = .vonAmtsWegen ∧ traeger ⟨.sonstige, false, true, false⟩ .ja = .verursacher ∧
    traeger ⟨.sonstige, true, false, false⟩ .nein = .vonAmtsWegen ∧ traeger ⟨.sonstige, true, false, false⟩ .ja = .offen ∧
    traeger ⟨.sonstige, true, false, false⟩ .offen = .offen ∧ traeger ⟨.gutachter, true, false, false⟩ .nein = .rechtstraeger ∧
    traeger ⟨.dolmetsch, false, true, false⟩ .nein = .rechtstraeger ∧ traeger ⟨.kostenNach17a, false, false, false⟩ .ja = .rechtstraeger ∧
    traeger ⟨.kostenNach17a, false, false, true⟩ .nein = .offen ∧ traeger ⟨.sonstige, false, false, false⟩ .offen = .offen := by
  decide

/-- **Satz (feststehend schlägt offen):** Bei Aufwand, der keine Barauslage ist, bleibt das Ergebnis auch bei offenem Verschulden bestimmt; ebenso nach einer
    Verwaltungsvorschrift von Amts wegen, wenn das Verschulden eines anderen Beteiligten feststehend fehlt. -/
theorem traeger_feststehend (f : Fall) (w : Wertung) (h : istBarauslage f.art = false ∨ (f.vonAmtsWegenNachVorschrift = true ∧ w = .nein)) :
    traeger f w = traeger f .nein := by
  rcases f with ⟨a, v, an, b⟩
  rcases h with h | ⟨h1, rfl⟩
  · cases a <;> cases v <;> cases an <;> cases b <;> cases w <;> simp_all [traeger, istBarauslage]
  · rfl

/-- **Satz (Monotonie):** Entscheidet man das Verschulden, verfeinert sich der Träger. -/
theorem traeger_monoton (f : Fall) : Monoton (fun w : Wertung => traeger f w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show traeger f a = .offen ∨ traeger f a = traeger f a'
  rcases h' with rfl | rfl
  · rcases f with ⟨x, v, an, b⟩
    cases x <;> cases v <;> cases an <;> cases b <;> cases a' <;> simp [traeger, istBarauslage]
  · exact Or.inr rfl

/-- § 76 Abs 1 Satz 4 AVG: Im Fall des § 52 Abs 2 Z 3 hat die Partei für die Gebühren der nichtamtlichen Sachverständigen nur soweit aufzukommen, als sie den von ihr
    bestimmten Betrag nicht überschreiten (Beträge in Cent).
    @key p76/abs1/satz4 -/
def parteibetrag (fallZ3 : Bool) (gebuehr bestimmterBetrag : Nat) : Nat :=
  if fallZ3 then min gebuehr bestimmterBetrag else gebuehr

/-- **Satz (Beispiele, beidseitig):** Im Fall der Z 3 höchstens der bestimmte Betrag (Gebühr darüber: gekappt; darunter: voll; gleich: voll); sonst die volle Gebühr. -/
theorem parteibetrag_beispiele :
    parteibetrag true 50000 30000 = 30000 ∧ parteibetrag true 20000 30000 = 20000 ∧ parteibetrag true 30000 30000 = 30000 ∧
    parteibetrag false 50000 30000 = 50000 := by
  decide

/-- § 76 Abs 3 AVG: Treffen die Voraussetzungen der vorangehenden Absätze auf mehrere Beteiligte zu, sind die Auslagen angemessen zu verteilen. Die Teile (in Cent)
    müssen den Betrag decken; ob die Verteilung angemessen ist, ist eine Wertung.
    @key p76/abs3 -/
def verteilung (betrag : Nat) (teile : List Nat) (angemessen : Wertung) : Pruefung :=
  if teile.sum ≠ betrag then .verstoesst
  else match angemessen with
    | .ja => .entspricht
    | .nein => .verstoesst
    | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Die Teile decken den Betrag und sind angemessen: entspricht; decken sie ihn nicht, verstößt die Verteilung, auch bei offener Angemessenheit. -/
theorem verteilung_beispiele :
    verteilung 10000 [6000, 4000] .ja = .entspricht ∧ verteilung 10000 [6000, 3000] .offen = .verstoesst ∧
    verteilung 10000 [6000, 4000] .nein = .verstoesst ∧ verteilung 10000 [6000, 4000] .offen = .offen := by
  decide

/-- § 76 Abs 4 AVG: Ist eine Amtshandlung nicht ohne größere Barauslagen durchführbar, kann die Partei, die den verfahrenseinleitenden Antrag gestellt hat, zum Erlag
    eines entsprechenden Vorschusses verhalten werden. `ja`: möglich; `nein`: nach Abs 4 nicht; die Höhe prüft `vorschussEntspricht`.
    @key p76/abs4 -/
def vorschussMoeglich (groessereBarauslagen : Wertung) (istAntragsteller : Bool) : Wertung :=
  Wertung.und groessereBarauslagen (Wertung.ofBool istAntragsteller)

/-- Der Vorschuss entspricht den zu erwartenden Barauslagen, wenn er sie nicht übersteigt (Beträge in Cent). -/
def vorschussEntspricht (vorschuss erwarteteBarauslagen : Nat) : Bool := decide (vorschuss ≤ erwarteteBarauslagen)

/-- **Satz (Beispiele, beidseitig):** Nur der Antragsteller und nur bei größeren Barauslagen; fehlt eines feststehend, ist es `nein`, auch wenn das andere offen ist;
    der Vorschuss darf die erwarteten Barauslagen nicht übersteigen. -/
theorem vorschuss_beispiele :
    vorschussMoeglich .ja true = .ja ∧ vorschussMoeglich .ja false = .nein ∧ vorschussMoeglich .nein true = .nein ∧
    vorschussMoeglich .offen true = .offen ∧ vorschussMoeglich .offen false = .nein ∧
    vorschussEntspricht 5000 5000 = true ∧ vorschussEntspricht 5001 5000 = false := by
  decide

/-! ## § 77 AVG: Kommissionsgebühren -/

/-- § 77 Abs 1 Satz 1 AVG: Für Amtshandlungen der Behörden außerhalb des Amtes können Kommissionsgebühren eingehoben werden. Für Amtshandlungen im Amt sagt der Text
    nichts (`none`).
    @key p77/abs1/satz1 -/
def kommissionsgebuehrZulaessig (ausserhalbDesAmtes : Bool) : Option Bool :=
  if ausserhalbDesAmtes then some true else none

/-- **Satz (beidseitig):** Außerhalb des Amtes zulässig; im Amt keine Aussage. -/
theorem kommissionsgebuehr_beispiele :
    kommissionsgebuehrZulaessig true = some true ∧ kommissionsgebuehrZulaessig false = none := by
  decide

/-- Wie eine Kommissionsgebühr verrechnet wird. -/
inductive Verrechnung where
  /-- Als Pauschalbetrag nach dem Tarif. -/
  | pauschal
  /-- Als Barauslage nach § 76. -/
  | barauslage
  deriving DecidableEq, Repr

/-- § 77 Abs 2 Satz 1 AVG: Die Kommissionsgebühren sind in Pauschalbeträgen (nach Tarifen) oder, soweit keine Pauschalbeträge (Tarife) festgesetzt sind, als Barauslagen nach
    § 76 aufzurechnen. Abs 1 Satz 2: Hinsichtlich der Verpflichtung zur Entrichtung ist § 76 sinngemäß anzuwenden (`traeger`, `vorschussMoeglich`).
    @key p77/abs1/satz2
    @key p77/abs2/satz1 -/
def verrechnung (tarifFestgesetzt : Bool) : Verrechnung := if tarifFestgesetzt then .pauschal else .barauslage

/-- **Satz (Beispiele, beidseitig):** Mit Tarif pauschal, ohne Tarif als Barauslage. -/
theorem verrechnung_beispiele : verrechnung true = .pauschal ∧ verrechnung false = .barauslage := by decide

/-- Die Ebene, der die Behörde angehört. -/
inductive Ebene where
  /-- Eine Bundesbehörde. -/
  | bund
  /-- Eine Behörde des Landes. -/
  | land
  /-- Eine Behörde der Gemeinde. -/
  | gemeinde
  deriving DecidableEq, Repr

/-- Wer die Pauschalbeträge durch Verordnung festsetzt. -/
inductive Verordnungsgeber where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Die Landesregierung. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- § 77 Abs 3 AVG: Die Festsetzung der Pauschalbeträge erfolgt durch Verordnung der Bundesregierung, für die Behörden der Länder und Gemeinden durch Verordnung der
    Landesregierung.
    @key p77/abs3 -/
def verordnungsgeber (e : Ebene) : Verordnungsgeber :=
  match e with
  | .bund => .bundesregierung
  | .land => .landesregierung
  | .gemeinde => .landesregierung

/-- **Satz (Beispiele, beidseitig):** Bund: Bundesregierung; Länder und Gemeinden: Landesregierung. -/
theorem verordnungsgeber_beispiele :
    verordnungsgeber .bund = .bundesregierung ∧ verordnungsgeber .land = .landesregierung ∧ verordnungsgeber .gemeinde = .landesregierung := by
  decide

/-- § 77 Abs 5 AVG: Entsenden andere am Verfahren beteiligte Verwaltungsbehörden Amtsorgane, so sind Kommissionsgebühren nach den für die entsendeten Organe geltenden Tarifen als
    Barauslagen einzuheben und dem Rechtsträger der entsendeten Organe zu übermitteln. Der Betrag (in Cent) folgt dem Tarif der entsendeten Organe, nicht jenem der führenden
    Behörde.
    @key p77/abs5 -/
def betrag (entsandt : Bool) (tarifFuehrendeBehoerde tarifEntsandteOrgane : Nat) : Nat :=
  if entsandt then tarifEntsandteOrgane else tarifFuehrendeBehoerde

/-- **Satz (beidseitig):** Entsandte Organe: deren Tarif, auch wenn der der führenden Behörde höher oder niedriger ist; sonst jener der führenden Behörde. -/
theorem betrag_beispiele :
    betrag true 1000 800 = 800 ∧ betrag true 700 800 = 800 ∧ betrag false 1000 800 = 1000 := by
  decide

/-- § 77 Abs 6 AVG: § 76 Abs 4 (Vorschuss) gilt auch für die Kommissionsgebühren.
    @key p77/abs6 -/
def vorschussKommission (groessereBarauslagen : Wertung) (istAntragsteller : Bool) : Wertung :=
  vorschussMoeglich groessereBarauslagen istAntragsteller

/-- **Satz:** Für Kommissionsgebühren gilt dieselbe Regel wie für Barauslagen. -/
theorem vorschuss_gleich (g : Wertung) (a : Bool) : vorschussKommission g a = vorschussMoeglich g a := rfl

/-! ## § 78a AVG: Befreiung von Bundesverwaltungsabgaben -/

/-- § 78a AVG: Von den Bundesverwaltungsabgaben befreit sind Z 1 die Erteilung von Rechtsbelehrungen und die Erstellung von Kopien oder Ausdrucken von Akten, Z 2 die Bestimmung der Gebühren
    nichtamtlicher Sachverständiger und Dolmetscher, Z 3 Amtshandlungen, die durch Katastrophenschäden veranlasst worden sind (Wertung). `ja`: befreit; `nein`: nach § 78a nicht befreit
    (andere Befreiungen bleiben unberührt).
    @key p78a/t1/satz1
    @key p78a/z1
    @key p78a/z2
    @key p78a/z3 -/
def befreit (rechtsbelehrungOderKopien gebuehrenbestimmung : Bool) (katastrophenschaden : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (rechtsbelehrungOderKopien || gebuehrenbestimmung)) katastrophenschaden

/-- **Satz (Beispiele, alle Ausgänge):** Jede Ziffer genügt; ohne eine ist die Handlung nicht nach § 78a befreit; ein feststehender Grund schlägt die offene Katastrophe. -/
theorem befreit_beispiele :
    befreit true false .nein = .ja ∧ befreit false true .nein = .ja ∧ befreit false false .ja = .ja ∧ befreit false false .nein = .nein ∧
    befreit false false .offen = .offen ∧ befreit true false .offen = .ja := by
  decide

/-! ## § 79 AVG: Schutz des notwendigen Unterhalts -/

/-- § 79 AVG: Der nach Abzug des notwendigen Unterhalts des Beteiligten und der Personen, für die er nach dem Gesetz zu sorgen hat, verbleibende Betrag (in Cent; nie negativ). -/
def freierBetrag (verfuegbar unterhaltBeteiligter unterhaltSorgepflichtige : Nat) : Nat :=
  verfuegbar - (unterhaltBeteiligter + unterhaltSorgepflichtige)

/-- § 79 AVG: Die in den §§ 76 bis 78 vorgesehenen Leistungen sind nur insoweit einzuheben, als dadurch der notwendige Unterhalt nicht gefährdet wird: eingehoben wird höchstens der
    freie Betrag.
    @key p79/t1 -/
def einzuheben (forderung verfuegbar unterhaltBeteiligter unterhaltSorgepflichtige : Nat) : Nat :=
  min forderung (freierBetrag verfuegbar unterhaltBeteiligter unterhaltSorgepflichtige)

/-- **Satz (Grenzfälle, beidseitig):** Verfügbar 100000, Unterhalt 60000 und 20000 (frei 20000): eine Forderung von 20000 wird voll eingehoben, 20001 nur bis 20000, 5000 voll; ist der
    Unterhalt nicht gedeckt, wird nichts eingehoben. -/
theorem einzuheben_beispiele :
    einzuheben 20000 100000 60000 20000 = 20000 ∧ einzuheben 20001 100000 60000 20000 = 20000 ∧ einzuheben 5000 100000 60000 20000 = 5000 ∧
    einzuheben 5000 70000 60000 20000 = 0 := by
  decide

/-- **Satz:** Nie wird mehr eingehoben als gefordert, und nie mehr als der freie Betrag. -/
theorem einzuheben_nie_mehr_als_frei (f v u s : Nat) :
    einzuheben f v u s ≤ f ∧ einzuheben f v u s ≤ freierBetrag v u s := ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

end AustrianLawLean.AVG.KostenBehoerden
