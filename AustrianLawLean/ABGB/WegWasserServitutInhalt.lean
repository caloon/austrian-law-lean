import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstbarkeiten: Fußsteig, Viehtrieb, Fahrweg, Raum, Wasserschöpfen und Wasserleitung (§§ 492, 493, 495, 496, 497 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 492 (`NOR12018220`, „Recht des Fußsteiges, Viehtriebes und Fahrweges.“), § 493 (`NOR12018221`), § 495 (`NOR12018223`, „Raum hierzu.“), § 496 (`NOR12018224`, „Recht, Wasser zu schöpfen.“), § 497 (`NOR12018225`, „Recht der Wasserleitung.“). Die Erhaltungskosten der Wege, Brücken und Stege (§ 494) stehen in `ABGB.DienstbarkeitKostenErhaltung`, der Begriff der Dienstbarkeit und ihr Regelinhalt in `ABGB.Dienstbarkeiten`.

Zitate:
* **§ 492 ABGB:** „Das Recht des Fußsteiges begreift das Recht in sich, auf diesem Steige zu gehen, sich von Menschen tragen, oder andere Menschen zu sich kommen zu lassen. Mit dem Viehtriebe ist das Recht, einen Schiebkarren zu gebrauchen; und mit dem Fahrwege das Recht, mit Einem oder mehreren Zügen zu fahren, verbunden.“
* **§ 493 ABGB:** „Hingegen kann, ohne besondere Bewilligung, das Recht zu gehen, nicht auf das Recht, zu reiten, oder sich durch Thiere tragen zu lassen; weder das Recht des Viehtriebes auf das Recht, schwere Lasten über den dienstbaren Grund zu schleifen; noch das Recht zu fahren, auf das Recht, frey gelassenes Vieh darüber zu treiben, ausgedehnet werden.“
* **§ 495 ABGB:** „Der Raum für diese drey Servituten muß dem nöthigen Gebrauche und den Umständen des Ortes angemessen seyn. Werden Wege und Steige durch Ueberschwemmung oder durch einen andern Zufall unbrauchbar; so muß, bis zu der Herstellung in den vorigen Stand, wenn nicht schon die politische Behörde eine Vorkehrung getroffen hat, ein neuer Raum angewiesen werden.“
* **§ 496 ABGB:** „Mit dem Rechte, fremdes Wasser zu schöpfen, wird auch der Zugang zu demselben gestattet.“
* **§ 497 ABGB:** „Wer das Recht hat, Wasser von fremdem Grunde auf den seinigen; oder von seinem Grunde auf fremden zu leiten, ist auch berechtigt, die dazu nöthigen Röhren, Rinnen und Schleußen auf eigene Kosten anzulegen. Das nicht zu überschreitende Maß dieser Anlagen wird durch das Bedürfniß des herrschenden Grundes festgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 492 (70 Treffer, die ersten zehn gelesen), § 493 (2 Treffer, alle gelesen), § 495 (6 Treffer, alle gelesen), § 496 (7 Treffer, alle gelesen), § 497 (15 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen 60 Treffer zu § 492 und 5 zu § 497, VwGH und VfGH.
* **§ 493, OGH RS0011795** (`ECLI:AT:OGH0002:1968:RS0011795`): »Mit der Dienstbarkeit des Fahrweges ist das Recht verbunden, schwere Lasten zu schleifen.« Ist eine schonendere Art des Holztransports möglich, könne der Berechtigte auf dem Schleifen nicht beharren. Siehe Spannungen. Im Modell: `Lesart493`.
* **§ 493, OGH RS0011791** (`ECLI:AT:OGH0002:1970:RS0011791`): Im Zweifel sei nur ein einfaches, also nicht ausschließliches Geh- und Wegrecht anzunehmen. Nicht modelliert.
* **§ 492, OGH RS0011741** (`ECLI:AT:OGH0002:1952:RS0011741`, auch § 495): Werden Maß und Umfang des Fahr- und Gehrechtes im Bestellungsvertrag nicht näher festgelegt, entscheide der jeweilige Bedarf des herrschenden Gutes unter Bedacht auf den ursprünglichen Bestand und die ursprüngliche Bewirtschaftungsart. **RS0011725**: Das Recht, mit allen Wirtschaftsfuhren eines landwirtschaftlichen Betriebes zu fahren, könne nicht auf eine gewerbliche Nutzung ausgedehnt werden; ob Pferdefuhrwerk oder Lastkraftwagen, falle nicht ins Gewicht. **RS0016367**: Eine erheblich schwerere Belastung sei insbesondere anzunehmen, wenn die Beschaffenheit des Weges geändert werden muss. **RS0011733**: Der Widerstreit der Interessen sei in ein billiges Verhältnis zu setzen, ohne erhebliche Mehrbelastung des dienenden Grundstückes. Nicht modelliert (Umfang der Dienstbarkeit im Einzelnen).
* **§ 492, OGH RS0011563**, **RS0011528**, **RS0011661**, **RS0011574**, **RS0011542**: Wegerecht als unregelmäßige Servitut und Ersitzung, Dienstbarkeit eines Miteigentümers, Duldung der Zufahrt keine schlüssige Einräumung eines Fahrrechts, Erlöschen, Ersitzung einer Skiabfahrt. Nicht modelliert.
* **§ 495, OGH RS0011755** (`ECLI:AT:OGH0002:1961:RS0011755`): Zur Frage, wann § 495 anwendbar ist (Anweisung eines anderen Weges bis zur Wiederherstellung des vorübergehend unbrauchbar gewordenen Servitutswegs): »Dauernde Unbrauchbarkeit schließt die Ersatzstellung nach § 495 ABGB aus.« **RS0015250** (`ECLI:AT:OGH0002:1963:RS0015250`): Die Verlegung einer Servitut könne nicht auf § 495 gegründet werden, wenn sie nicht bloß vorübergehend, sondern eine dauernde Maßnahme wäre. Siehe Spannungen. Im Modell: `Lesart495`.
* **§ 495, OGH RS0011758**, **RS0015248**, **RS0011674**: Räumlich genau abgegrenzter Teil des Grundstücks bei eindeutig festgelegter Lage, keine Verlegung wegen geänderter Straßenplanung, Begriff der „Herstellung“. Nicht modelliert.
* **§ 496, OGH RS0038553** (`ECLI:AT:OGH0002:1981:RS0038553`): Die Dienstbarkeit des Wasserschöpfens unterscheide sich vom Wasserleitungsrecht durch das Fehlen einer den Zufluss bewirkenden Leitung; mit dem Wasserschöpfrecht sei in aller Regel ein Wegerecht als Felddienstbarkeit verbunden (so der Rechtssatz). Das stützt die Lesart, dass § 496 den Zugang meint (Modell: `zugangGestattet496`). **RS0011761**, **RS0011760**, **RS0016619**, **RS0009010**, **RS0011762**, **RS0015254**: Wasserbezug trotz Gemeindeleitung, Ableitung der gesamten Quellschüttung, Beschaffenheit des Grundwassers, Jedermann als Berechtigter, Ansaugrohr, wasserrechtliches Verfahren. Nicht modelliert.
* **§ 497, OGH RS0011812** (`ECLI:AT:OGH0002:1982:RS0011812`): »Das Recht der Wasserleitung nach § 497 ABGB umfasst auch das Recht, das dienende Grundstück zur Reinigung und Instandhaltung, wozu auch die Überprüfung ihrer Funktionstüchtigkeit zählt, zu betreten; wie aber aus § 484 ABGB abzuleiten ist, ist von einer solchen Maßnahme, sofern nicht Gefahr im Verzug ist, der Eigentümer des dienenden Grundstückes zu verständigen.« **RS0011764** (`ECLI:AT:OGH0002:1970:RS0011764`): Wer Wasser von fremdem Grund auf den seinigen leiten darf, könne die erforderlichen Arbeiten auf dem dienstbaren Grund vornehmen und einen Dritten beauftragen. Siehe Spannungen. Im Modell: `Lesart497`.
* **§ 497, OGH RS0015186**, **RS0011679**, **RS0015017**, **RS0011606**, **RS0011519**, **RS0011659**: Pflicht, die Anlagen in gutem Stand zu erhalten, Beitrag zur Instandhaltung trotz unentgeltlichen Bezugs, natürlicher Wasserablauf kein Inhalt des Leitungsrechts, Zwecklosigkeit der Dienstbarkeit, Abstehen vom Vertrag, obligatorische Einräumung. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 492: Das Modell liest die Aufzählung als die drei genannten Verbindungen (Fußsteig mit Gehen, Tragenlassen und Besuch; Viehtrieb mit dem Schiebkarren; Fahrweg mit dem Fahren mit Zügen). Ob der Viehtrieb auch das Gehen und der Fahrweg auch das Gehen umfasst, sagt der Wortlaut nicht; das Modell trifft dafür keine Aussage (`none`).
* § 493: „ohne besondere Bewilligung“ nennt nicht, wer sie erteilt und in welcher Form; das Modell nimmt sie als Tatsache der Eingabe, die genau die geprüfte Befugnis deckt. „schwere Lasten“ und „frey gelassenes Vieh“ sind Tatsachenfragen der Eingabe.
* § 495 Satz 1: „nöthigen Gebrauche“ und „Umständen des Ortes“ sind unbestimmte Rechtsbegriffe; das Modell führt sie als zwei Wertungen mit Kleene-Verknüpfung (`angemessen_nach_massstaeben`): Die Eingaben sagen, ob der Raum dem nötigen Gebrauch beziehungsweise den Umständen des Ortes genügt, nicht, wie der Gebrauch oder der Ort beschaffen ist. „Diese drey Servituten“ sind Fußsteig, Viehtrieb und Fahrweg (`Wegart`); die Funktionen haben keinen Wegart-Parameter, weil sie für alle drei gleich rechnen.
* § 495 Satz 2: „Zufall“ und „Vorkehrung“ der politischen Behörde sind Tatsachen der Eingabe; „bis zu der Herstellung in den vorigen Stand“ begrenzt den Raum zeitlich und ist hier nicht gerechnet.
* § 496: Der Zugang ist „gestattet“; ob er unentgeltlich ist und welchen Weg er nimmt, sagt der Wortlaut nicht.
* § 497 Satz 1: „ist auch berechtigt, … anzulegen“ ist eine Befugnis des Leitungsberechtigten (`anlageBefugt497`); „auf eigene Kosten“ legt den Kostenträger fest (`anlagenKosten497`).
* § 497 Satz 2: „Bedürfniß des herrschenden Grundes“ ist als Zahl in gemeinsamer Einheit geführt (`masszulaessig497`); wie das Bedürfnis bestimmt wird, ist offen.

### Schleifen schwerer Lasten auf dem Fahrweg
**Art:** Ergänzung

**Wortlaut:** § 493 ABGB (`NOR12018221`): Ohne besondere Bewilligung kann weder das Recht des Viehtriebes „auf das Recht, schwere Lasten über den dienstbaren Grund zu schleifen“, noch das Recht zu fahren „auf das Recht, frey gelassenes Vieh darüber zu treiben“, ausgedehnt werden.

**Rechtsprechung:** OGH RS0011795 (`ECLI:AT:OGH0002:1968:RS0011795`): »Mit der Dienstbarkeit des Fahrweges ist das Recht verbunden, schwere Lasten zu schleifen.«

**Modell:** Der Wortlaut nennt das Schleifen nur für den Viehtrieb (nicht ausgedehnt) und lässt für den Fahrweg offen, ob es dazugehört; die Rechtsprechung bejaht es für den Fahrweg. `Lesart493` führt beide; sie weichen nur beim Schleifen auf dem Fahrweg ohne besondere Bewilligung ab (`lesarten_493_weichen_nur_ab`, `beispiele_weg_wasser_servitut`).

### Ersatzraum bei dauernder Unbrauchbarkeit
**Art:** Einschränkung

**Wortlaut:** § 495 ABGB Satz 2 (`NOR12018223`): Werden Wege und Steige durch Überschwemmung oder einen anderen Zufall unbrauchbar, muss „bis zu der Herstellung in den vorigen Stand“, wenn nicht schon die politische Behörde eine Vorkehrung getroffen hat, ein neuer Raum angewiesen werden.

**Rechtsprechung:** OGH RS0011755 (`ECLI:AT:OGH0002:1961:RS0011755`): »Dauernde Unbrauchbarkeit schließt die Ersatzstellung nach § 495 ABGB aus.« OGH RS0015250 (`ECLI:AT:OGH0002:1963:RS0015250`): Die Verlegung könne nicht auf § 495 gegründet werden, wenn sie nicht bloß vorübergehend, sondern dauernd wäre.

**Modell:** Der Wortlaut unterscheidet nicht nach der Dauer der Unbrauchbarkeit (die zeitliche Grenze „bis zu der Herstellung“ setzt eine Herstellung voraus); die Rechtsprechung schließt die dauernde Unbrauchbarkeit aus. `Lesart495` führt beide; sie weichen nur bei dauernder Unbrauchbarkeit durch Zufall ohne Vorkehrung der Behörde ab (`lesarten_495_weichen_nur_ab`, `ersatzraum_gdw`).

### Betreten des dienenden Grundes bei der Wasserleitung
**Art:** Ergänzung

**Wortlaut:** § 497 ABGB (`NOR12018225`): Wer das Recht hat, Wasser zu leiten, ist „auch berechtigt, die dazu nöthigen Röhren, Rinnen und Schleußen auf eigene Kosten anzulegen“. Vom Betreten zur Reinigung und Instandhaltung spricht der Wortlaut nicht.

**Rechtsprechung:** OGH RS0011812 (`ECLI:AT:OGH0002:1982:RS0011812`): Das Wasserleitungsrecht umfasse das Betreten des dienenden Grundstücks zur Reinigung und Instandhaltung; der Eigentümer sei zu verständigen, sofern nicht Gefahr im Verzug ist. RS0011764 (`ECLI:AT:OGH0002:1970:RS0011764`) sagt nur, der Leitungsberechtigte dürfe die zur Reinigung und Instandhaltung erforderlichen Arbeiten auf dem dienstbaren Grund vornehmen und einen Dritten damit beauftragen.

**Modell:** Der Wortlaut trifft keine Aussage; die Rechtsprechung gibt dem Leitungsberechtigten das Betretungsrecht zur Reinigung und Instandhaltung und legt ihm die Pflicht auf, den Eigentümer zu verständigen, sofern nicht Gefahr im Verzug ist. `Lesart497` führt beide (`wortlaut_schweigt_zum_betreten`, `betretungsrecht_nach_rechtsprechung`, `verstaendigungspflicht_ausser_gefahr`). Die Verständigung ist nach dem Rechtssatz eine Pflicht, keine Bedingung des Betretungsrechts; das Modell sagt nicht, das Betreten ohne Verständigung sei unzulässig (der Rechtssatz sagt es nicht ausdrücklich).

## Befunde

* **§ 492: Ausdrücklich verbunden sind das Gehen, Tragenlassen und der Besuch mit dem Fußsteig, der Schiebkarren mit dem Viehtrieb und das Fahren mit Zügen mit dem Fahrweg (`ausdruecklich_verbunden_492`).**
* **§ 493: Ohne besondere Bewilligung gehören Reiten, Tragenlassen durch Tiere, Schleifen schwerer Lasten beim Viehtrieb und das Treiben freien Viehs beim Fahrweg nicht dazu (`ohne_bewilligung_nicht_ausgedehnt_493`); mit besonderer Bewilligung ist die Befugnis Inhalt des eingeräumten Rechts (Annahme 3, `mit_bewilligung_umfasst`; das ist die Einräumung selbst, keine eigene Aussage des § 493); die Lesarten weichen nur beim Schleifen auf dem Fahrweg ab (`lesarten_493_weichen_nur_ab`).**
* **§ 495: Der Ersatzraum ist anzuweisen, wenn der Weg zufällig unbrauchbar ist und die Behörde nicht vorgesorgt hat (`ersatzraum_gdw`); ohne Zufall trifft § 495 keine Aussage (`ohne_zufall_keine_aussage`); die Lesarten weichen nur bei dauernder Unbrauchbarkeit ab (`lesarten_495_weichen_nur_ab`); die Angemessenheit folgt aus zwei Wertungen (`angemessen_nach_massstaeben`).**
* **§ 496: Mit dem Schöpfrecht ist der Zugang gestattet (`zugang_mit_schoepfrecht`).**
* **§ 497: Der Leitungsberechtigte ist berechtigt, die Anlagen auf eigene Kosten anzulegen (`anlagen_eigene_kosten`); das Maß ist durch den Bedarf des herrschenden Grundes begrenzt (`mass497_gdw`); nach der Rechtsprechung umfasst das Leitungsrecht das Betreten zur Reinigung und Instandhaltung (`betretungsrecht_nach_rechtsprechung`), und der Eigentümer ist zu verständigen, sofern nicht Gefahr im Verzug ist (`verstaendigungspflicht_ausser_gefahr`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung; Angemessenheit ist eine Wertung. (2) `none` und keineAussage heißen nur: Die Vorschrift regelt den Fall nicht; sie heißen nicht „nein“. (3) „Besondere Bewilligung“ deckt in `umfasst492` genau die geprüfte Befugnis. (4) Maße und Bedürfnisse sind Zahlen in einer gemeinsamen Einheit; das Bedürfnis des herrschenden Grundes ist eine Eingabe.

## Nicht modelliert

* § 492, § 493: Umfang und Maß der Wegedienstbarkeit im Einzelnen, Interessenabwägung (RS0011741, RS0011725, RS0016367, RS0011733), Ersitzung, Miteigentum und Duldung (RS0011563, RS0011528, RS0011661, RS0011574, RS0011542), nicht ausschließliches Recht (RS0011791).
* § 495: Lage des Weges, Verlegung, Begriff der Herstellung (RS0011758, RS0015248, RS0011674), Zeitgrenze „bis zu der Herstellung“.
* § 496: Beschaffenheit des Wassers, Wasserbezug neben Gemeindeleitung, Wasserrecht (RS0011761, RS0011760, RS0016619, RS0009010, RS0011762, RS0015254).
* § 497: Die Befugnis zum Betreten außerhalb der Reinigung und Instandhaltung, die Folge unterlassener Verständigung (die Rechtssätze nennen keine), Instandhaltungspflicht und Beitrag (RS0015186, RS0011679), Zwecklosigkeit, Abstehen vom Vertrag, obligatorische Einräumung (RS0011606, RS0011519, RS0011659), natürlicher Wasserablauf (RS0015017).
* Rechtsprechung zu diesen Paragraphen jenseits der ersten zehn gelesenen Treffer (§§ 492, 497), VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 492, 493, 495 bis 497 ABGB (Fußsteig, Viehtrieb, Fahrweg, Raum und Ersatzraum, Wasserschöpfen, Wasserleitung, Lesarten), OGH RS0011795, RS0011755, RS0011812 | `ausdruecklich_verbunden_492`, `ohne_bewilligung_nicht_ausgedehnt_493`, `lesarten_493_weichen_nur_ab`, `ersatzraum_gdw`, `lesarten_495_weichen_nur_ab`, `mass497_gdw`, `betretungsrecht_nach_rechtsprechung`, `verstaendigungspflicht_ausser_gefahr`

namespace AustrianLawLean.ABGB.WegWasserServitutInhalt

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Fußsteig, Viehtrieb und Fahrweg (§§ 492, 493 ABGB) -/

/-- Die drei Wegedienstbarkeiten des § 492. -/
inductive Wegart where
  | fusssteig
  | viehtrieb
  | fahrweg
  deriving DecidableEq, Repr

/-- Befugnisse, die auf dem Weg ausgeübt werden können. -/
inductive Befugnis where
  /-- Auf dem Steig gehen. -/
  | gehen
  /-- Sich von Menschen tragen lassen. -/
  | vonMenschenTragenLassen
  /-- Andere Menschen zu sich kommen lassen. -/
  | besucherEmpfangen
  /-- Einen Schiebkarren gebrauchen. -/
  | schiebkarren
  /-- Mit einem oder mehreren Zügen fahren. -/
  | mitZuegenFahren
  /-- Reiten. -/
  | reiten
  /-- Sich durch Tiere tragen lassen. -/
  | durchTiereTragenLassen
  /-- Schwere Lasten über den dienstbaren Grund schleifen. -/
  | schwereLastenSchleifen
  /-- Frei gelassenes Vieh darüber treiben. -/
  | freiesViehTreiben
  deriving DecidableEq, Repr

/-- Lesart zum Schleifen schwerer Lasten auf dem Fahrweg: nur der Wortlaut der §§ 492, 493 oder auch die Rechtsprechung (RS0011795; siehe Spannungen). -/
inductive Lesart493 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- §§ 492, 493 ABGB: Ob die Wegedienstbarkeit die Befugnis umfasst. `some true`: ausdrücklich verbunden (§ 492) oder besonders bewilligt; `some false`: ohne besondere
    Bewilligung ausdrücklich nicht (§ 493); `none`: die Vorschriften regeln die Frage nicht. `bewilligt`: Die Befugnis ist besonders bewilligt. -/
def umfasst492 (l : Lesart493) (art : Wegart) (b : Befugnis) (bewilligt : Bool) : Option Bool :=
  if bewilligt then some true else
  match art, b with
  | .fusssteig, .gehen => some true
  | .fusssteig, .vonMenschenTragenLassen => some true
  | .fusssteig, .besucherEmpfangen => some true
  | .viehtrieb, .schiebkarren => some true
  | .fahrweg, .mitZuegenFahren => some true
  | .fusssteig, .reiten => some false
  | .fusssteig, .durchTiereTragenLassen => some false
  | .viehtrieb, .schwereLastenSchleifen => some false
  | .fahrweg, .freiesViehTreiben => some false
  | .fahrweg, .schwereLastenSchleifen => (match l with | .wortlaut => none | .rechtsprechung => some true)
  | _, _ => none

/-- **Befund (§ 492):** Ausdrücklich verbunden sind: mit dem Fußsteig gehen, sich tragen lassen und Besuch empfangen, mit dem Viehtrieb der Schiebkarren, mit dem
    Fahrweg das Fahren mit Zügen. -/
theorem ausdruecklich_verbunden_492 (l : Lesart493) :
    umfasst492 l .fusssteig .gehen false = some true ∧ umfasst492 l .fusssteig .vonMenschenTragenLassen false = some true ∧
    umfasst492 l .fusssteig .besucherEmpfangen false = some true ∧ umfasst492 l .viehtrieb .schiebkarren false = some true ∧
    umfasst492 l .fahrweg .mitZuegenFahren false = some true := by
  cases l <;> decide

/-- **Befund (§ 493):** Ohne besondere Bewilligung ist das Recht zu gehen nicht auf Reiten und Tragen durch Tiere, der Viehtrieb nicht auf das Schleifen schwerer Lasten und das
    Fahren nicht auf das Treiben freien Viehs ausgedehnt. -/
theorem ohne_bewilligung_nicht_ausgedehnt_493 (l : Lesart493) :
    umfasst492 l .fusssteig .reiten false = some false ∧ umfasst492 l .fusssteig .durchTiereTragenLassen false = some false ∧
    umfasst492 l .viehtrieb .schwereLastenSchleifen false = some false ∧ umfasst492 l .fahrweg .freiesViehTreiben false = some false := by
  cases l <;> decide

/-- **Befund (§ 493):** Mit besonderer Bewilligung umfasst die Wegedienstbarkeit die bewilligte Befugnis. -/
theorem mit_bewilligung_umfasst (l : Lesart493) (a : Wegart) (b : Befugnis) : umfasst492 l a b true = some true := by
  simp [umfasst492]

/-- **Befund (Lesarten zu §§ 492, 493):** Die Lesarten weichen nur beim Schleifen schwerer Lasten auf dem Fahrweg ohne Bewilligung ab. -/
theorem lesarten_493_weichen_nur_ab (a : Wegart) (b : Befugnis) (w : Bool)
    (h : umfasst492 .wortlaut a b w ≠ umfasst492 .rechtsprechung a b w) :
    a = .fahrweg ∧ b = .schwereLastenSchleifen ∧ w = false := by
  cases a <;> cases b <;> cases w <;> simp_all [umfasst492]

/-! ## Raum und Ersatzraum (§ 495 ABGB) -/

/-- Lesart zum Ersatzraum: nur der Wortlaut des § 495 oder mit der Einschränkung auf vorübergehende Unbrauchbarkeit (RS0011755, RS0015250; siehe Spannungen). -/
inductive Lesart495 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Tatsachen des Ersatzraums. -/
structure Lage495 where
  /-- Der Weg oder Steig ist durch Überschwemmung oder einen anderen Zufall unbrauchbar geworden. -/
  unbrauchbarDurchZufall : Bool
  /-- Die Unbrauchbarkeit ist dauernd. -/
  dauernd : Bool
  /-- Die politische Behörde hat schon eine Vorkehrung getroffen. -/
  behoerdeVorkehrung : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Frage nach dem neuen Raum. -/
inductive Ersatzraum495 where
  /-- Ein neuer Raum muss angewiesen werden. -/
  | anweisen
  /-- Nicht anzuweisen, weil die Behörde schon eine Vorkehrung getroffen hat. -/
  | behoerdeHatVorgesorgt
  /-- Nicht nach § 495 anzuweisen, weil die Unbrauchbarkeit dauernd ist (nur Lesart der Rechtsprechung). -/
  | dauerndKeinErsatz
  /-- § 495 regelt den Fall nicht (der Weg ist nicht durch Zufall unbrauchbar geworden). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 495 ABGB Satz 2: Werden Wege und Steige durch Überschwemmung oder einen anderen Zufall unbrauchbar, muss bis zur Herstellung in den vorigen Stand, wenn nicht schon
    die politische Behörde eine Vorkehrung getroffen hat, ein neuer Raum angewiesen werden. In der Lesart der Rechtsprechung gilt das nur bei vorübergehender Unbrauchbarkeit. -/
def ersatzraum495 (l : Lesart495) (x : Lage495) : Ersatzraum495 :=
  if x.unbrauchbarDurchZufall = false then .keineAussage
  else if x.behoerdeVorkehrung = true then .behoerdeHatVorgesorgt
  else if l = .rechtsprechung ∧ x.dauernd = true then .dauerndKeinErsatz
  else .anweisen

/-- § 495 ABGB Satz 1: Der Raum muss dem nötigen Gebrauch und den Umständen des Ortes angemessen sein. Der Raum ist angemessen, wenn beide Maßstäbe erfüllt sind; ein offener
    Maßstab lässt das Ergebnis offen, sofern der andere nicht verneint (Kleene-Verknüpfung). -/
def raumAngemessen495 (genuegtDemNoetigenGebrauch genuegtDenUmstaendenDesOrtes : Wertung) : Wertung :=
  und genuegtDemNoetigenGebrauch genuegtDenUmstaendenDesOrtes

/-- **Befund (§ 495):** Ersatzraum ist anzuweisen, wenn der Weg zufällig unbrauchbar ist und keine Behörde vorgesorgt hat; die Lesart der Rechtsprechung nimmt dauernde Unbrauchbarkeit aus. -/
theorem ersatzraum_gdw (l : Lesart495) (x : Lage495) :
    ersatzraum495 l x = .anweisen ↔
      (x.unbrauchbarDurchZufall = true ∧ x.behoerdeVorkehrung = false ∧ (l = .rechtsprechung → x.dauernd = false)) := by
  obtain ⟨a, b, c⟩ := x
  cases l <;> cases a <;> cases b <;> cases c <;> decide

/-- **Befund (§ 495):** Ist der Weg nicht durch Zufall unbrauchbar, trifft § 495 keine Aussage. -/
theorem ohne_zufall_keine_aussage (l : Lesart495) (d b : Bool) :
    ersatzraum495 l ⟨false, d, b⟩ = .keineAussage := by
  simp [ersatzraum495]

/-- **Befund (Lesarten zu § 495):** Die Lesarten weichen nur bei dauernder Unbrauchbarkeit durch Zufall ohne Vorkehrung der Behörde ab. -/
theorem lesarten_495_weichen_nur_ab (x : Lage495) (h : ersatzraum495 .wortlaut x ≠ ersatzraum495 .rechtsprechung x) :
    x.unbrauchbarDurchZufall = true ∧ x.dauernd = true ∧ x.behoerdeVorkehrung = false := by
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> simp_all [ersatzraum495]

/-- **Befund (§ 495):** Ein Maßstab, der verneint, verneint die Angemessenheit; offen bleibt offen, solange keiner verneint. -/
theorem angemessen_nach_massstaeben (a b : Wertung) :
    (raumAngemessen495 a b = ja ↔ (a = ja ∧ b = ja)) ∧ (raumAngemessen495 a b = nein ↔ (a = nein ∨ b = nein)) := by
  cases a <;> cases b <;> simp [raumAngemessen495, und]

/-! ## Wasser schöpfen und leiten (§§ 496, 497 ABGB) -/

/-- § 496 ABGB: Mit dem Recht, fremdes Wasser zu schöpfen, wird auch der Zugang zu demselben gestattet (`some true`). Ohne das Schöpfrecht regelt § 496 den Zugang nicht (`none`). -/
def zugangGestattet496 (hatSchoepfrecht : Bool) : Option Bool :=
  if hatSchoepfrecht then some true else none

/-- Wer die Kosten der Anlagen trägt. -/
inductive Traeger497 where
  | leitungsberechtigter
  | eigentuemerDesDienendenGrundes
  deriving DecidableEq, Repr

/-- § 497 ABGB Satz 1 erster Teil: Wer das Recht hat, Wasser von fremdem Grund auf den seinigen oder von seinem Grund auf fremden zu leiten, ist auch berechtigt, die nötigen Röhren,
    Rinnen und Schleusen anzulegen (`some true`). Ohne Leitungsrecht regelt § 497 die Befugnis nicht (`none`). -/
def anlageBefugt497 (hatLeitungsrecht : Bool) : Option Bool :=
  if hatLeitungsrecht then some true else none

/-- § 497 ABGB Satz 1 zweiter Teil: Der Leitungsberechtigte legt die Anlagen „auf eigene Kosten“ an: Er trägt sie, nicht der Eigentümer des dienenden Grundes. Ohne Leitungsrecht
    regelt § 497 die Anlagen nicht (`none`). -/
def anlagenKosten497 (hatLeitungsrecht : Bool) : Option Traeger497 :=
  if hatLeitungsrecht then some .leitungsberechtigter else none

/-- § 497 ABGB Satz 2: Das nicht zu überschreitende Maß der Anlagen wird durch das Bedürfnis des herrschenden Grundes festgesetzt; Maße in einer gemeinsamen Einheit. -/
def masszulaessig497 (anlage bedarfHerrschenderGrund : Nat) : Bool :=
  decide (anlage ≤ bedarfHerrschenderGrund)

/-- Lesart zum Betreten des dienenden Grundes zur Instandhaltung: der Wortlaut des § 497 schweigt, die Rechtsprechung gibt das Betretungsrecht (RS0011812; die Arbeiten selbst RS0011764). -/
inductive Lesart497 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 497 mit RS0011812: Das Wasserleitungsrecht umfasst nach der Rechtsprechung auch das Recht, das dienende Grundstück zur Reinigung und Instandhaltung (auch zur Überprüfung der
    Funktionstüchtigkeit) zu betreten (`some true`). Der Wortlaut des § 497 trifft keine Aussage (`none`), ebenso wenig der Rechtssatz für andere Zwecke des Betretens. -/
def betretungsrecht497 (l : Lesart497) (zweckReinigungOderInstandhaltung : Bool) : Option Bool :=
  match l with
  | .wortlaut => none
  | .rechtsprechung => if zweckReinigungOderInstandhaltung then some true else none

/-- RS0011812: Von einer solchen Maßnahme ist, sofern nicht Gefahr im Verzug ist, der Eigentümer des dienenden Grundstücks zu verständigen. Die Verständigung ist eine Pflicht des
    Berechtigten, keine Bedingung seines Betretungsrechts (`some true`: Pflicht besteht; `some false`: bei Gefahr im Verzug besteht sie nicht). Der Wortlaut des § 497 und der Rechtssatz
    für andere Zwecke sagen dazu nichts (`none`). -/
def verstaendigungspflicht497 (l : Lesart497) (zweckReinigungOderInstandhaltung gefahrImVerzug : Bool) : Option Bool :=
  match l with
  | .wortlaut => none
  | .rechtsprechung => if zweckReinigungOderInstandhaltung then some (!gefahrImVerzug) else none

/-- **Befund (§ 496):** Mit dem Schöpfrecht ist der Zugang gestattet. -/
theorem zugang_mit_schoepfrecht : zugangGestattet496 true = some true ∧ zugangGestattet496 false = none := by
  simp [zugangGestattet496]

/-- **Befund (§ 497):** Der Leitungsberechtigte ist zur Anlage berechtigt und legt die Anlagen auf eigene Kosten an, nicht der Eigentümer des dienenden Grundes. -/
theorem anlagen_eigene_kosten :
    anlageBefugt497 true = some true ∧ anlageBefugt497 false = none ∧
    anlagenKosten497 true = some .leitungsberechtigter ∧ anlagenKosten497 true ≠ some .eigentuemerDesDienendenGrundes ∧ anlagenKosten497 false = none := by
  simp [anlagenKosten497, anlageBefugt497]

/-- **Befund (§ 497):** Das Maß ist zulässig, solange es den Bedarf nicht übersteigt. -/
theorem mass497_gdw (a b : Nat) : masszulaessig497 a b = true ↔ a ≤ b := by
  simp [masszulaessig497]

/-- **Befund (§ 497, RS0011812):** Nach der Rechtsprechung umfasst das Leitungsrecht das Betreten zur Reinigung und Instandhaltung; zu anderen Zwecken sagt der Rechtssatz nichts. -/
theorem betretungsrecht_nach_rechtsprechung :
    betretungsrecht497 .rechtsprechung true = some true ∧ betretungsrecht497 .rechtsprechung false = none := by
  decide

/-- **Befund (§ 497, RS0011812):** Der Eigentümer ist zu verständigen, sofern nicht Gefahr im Verzug ist; bei Gefahr im Verzug entfällt die Pflicht. Die Verständigung ist Pflicht, nicht
    Bedingung des Betretungsrechts: Das Betretungsrecht hängt von der Verständigung nicht ab. -/
theorem verstaendigungspflicht_ausser_gefahr (z : Bool) :
    verstaendigungspflicht497 .rechtsprechung true false = some true ∧ verstaendigungspflicht497 .rechtsprechung true true = some false ∧
    verstaendigungspflicht497 .rechtsprechung false z = none ∧ betretungsrecht497 .rechtsprechung true = some true := by
  cases z <;> decide

/-- **Befund (§ 497):** Der Wortlaut trifft keine Aussage über das Betreten und die Verständigung. -/
theorem wortlaut_schweigt_zum_betreten (z g : Bool) :
    betretungsrecht497 .wortlaut z = none ∧ verstaendigungspflicht497 .wortlaut z g = none := ⟨rfl, rfl⟩

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_weg_wasser_servitut :
    umfasst492 .wortlaut .fusssteig .gehen false = some true ∧ umfasst492 .wortlaut .fusssteig .reiten false = some false ∧
    umfasst492 .wortlaut .fusssteig .reiten true = some true ∧ umfasst492 .wortlaut .fusssteig .schiebkarren false = none ∧
    umfasst492 .wortlaut .fahrweg .schwereLastenSchleifen false = none ∧ umfasst492 .rechtsprechung .fahrweg .schwereLastenSchleifen false = some true ∧
    ersatzraum495 .wortlaut ⟨true, true, false⟩ = .anweisen ∧ ersatzraum495 .rechtsprechung ⟨true, true, false⟩ = .dauerndKeinErsatz ∧
    ersatzraum495 .wortlaut ⟨true, false, true⟩ = .behoerdeHatVorgesorgt ∧ ersatzraum495 .wortlaut ⟨false, false, false⟩ = .keineAussage ∧
    raumAngemessen495 ja ja = ja ∧ raumAngemessen495 ja nein = nein ∧ raumAngemessen495 ja offen = offen ∧
    zugangGestattet496 true = some true ∧ zugangGestattet496 false = none ∧
    anlagenKosten497 true = some .leitungsberechtigter ∧ anlagenKosten497 false = none ∧
    anlageBefugt497 true = some true ∧ anlageBefugt497 false = none ∧
    masszulaessig497 5 5 = true ∧ masszulaessig497 6 5 = false ∧
    betretungsrecht497 .wortlaut true = none ∧ betretungsrecht497 .rechtsprechung true = some true ∧ betretungsrecht497 .rechtsprechung false = none ∧
    verstaendigungspflicht497 .rechtsprechung true false = some true ∧ verstaendigungspflicht497 .rechtsprechung true true = some false ∧
    verstaendigungspflicht497 .rechtsprechung false false = none ∧ verstaendigungspflicht497 .wortlaut true false = none := by
  decide

end AustrianLawLean.ABGB.WegWasserServitutInhalt
