import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Ladungen und Benachrichtigung der vorgesetzten Stelle (§§ 19, 20 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 19 (`NOR40148216`), § 20 (`NOR12066790`).

Zitate:
* **§ 19 AVG:**
  * § 19 Abs 1: „Die Behörde ist berechtigt, Personen, die in ihrem Amtsbereich ihren Aufenthalt (Sitz) haben und deren Erscheinen nötig ist, vorzuladen.“
  * § 19 Abs 2 Satz 1: „In der Ladung ist außer Ort und Zeit der Amtshandlung auch anzugeben, was den Gegenstand der Amtshandlung bildet, in welcher Eigenschaft der Geladene vor der Behörde erscheinen soll (als Beteiligter, Zeuge usw.) und welche Behelfe und Beweismittel mitzubringen sind.“
  * § 19 Abs 2 Satz 2: „In der Ladung ist ferner bekanntzugeben, ob der Geladene persönlich zu erscheinen hat oder ob die Entsendung eines Vertreters genügt und welche Folgen an ein Ausbleiben geknüpft sind.“
  * § 19 Abs 3 Satz 1: „Wer nicht durch Krankheit, Behinderung oder sonstige begründete Hindernisse vom Erscheinen abgehalten ist, hat die Verpflichtung, der Ladung Folge zu leisten und kann zur Erfüllung dieser Pflicht durch Zwangsstrafen verhalten oder vorgeführt werden.“
  * § 19 Abs 3 Satz 2: „Die Anwendung dieser Zwangsmittel ist nur zulässig, wenn sie in der Ladung angedroht waren und die Ladung zu eigenen Handen zugestellt war; sie obliegt den Vollstreckungsbehörden.“
  * § 19 Abs 4: „Eine einfache Ladung erfolgt durch Verfahrensanordnung.“
* **§ 20 AVG:**
  * § 20: „Steht die zu ladende Person in einem öffentlichen Amt oder Dienst oder im Dienst eines dem öffentlichen Verkehr dienenden Unternehmens und muß voraussichtlich zur Wahrung der Sicherheit oder anderer öffentlicher Interessen eine Stellvertretung während der Verhinderung dieser Person eintreten, so ist gleichzeitig deren vorgesetzte Stelle von der Ladung zu benachrichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 19 (1 Treffer), § 20 (0 Treffer; das heißt nur: unter „AVG §20“ ist im RIS Justiz nichts verzeichnet). VwGH: `ris.py judikatur "AVG §19" --gericht Vwgh --text` (638 Treffer, die ersten zehn gelesen); zu § 20 beim VwGH nicht abgefragt. VfGH: nicht abgefragt.
* § 19, OGH **RS0038794** (`ECLI:AT:OGH0002:1981:RS0038794`, 5Ob680/81; 9Ob104/00k; 6Ob238/12m; 4Ob197/13v; 2014-02-27): »Die die Erscheinenspflicht und Aussagepflicht der Zeugen normierenden Vorschriften des zivilgerichtlichen und strafgerichtlichen Verfahrens sowie der Verfahren vor den Verwaltungsbehörden sind, wenn und insoweit es in diesen Verfahren (auch) um die Feststellung und Durchsetzung der Rechte einzelner geht, Schutzgesetze im Sinne des § 1311 ABGB. Daher zivilrechtlicher Haftung eines Zeugen, der in einem derartigen Verfahren ungerechtfertigt sein Erscheinen oder die Aussage verweigert, für den dadurch schuldhaft verursachten Schaden.« Einordnung: zivilrechtliche Haftung eines Zeugen, der sein Erscheinen ungerechtfertigt verweigert (Schutzgesetz nach § 1311 ABGB). Das ist keine Regel des § 19, sondern eine des Schadenersatzrechts; das Modell fragt nur, ob ein rechtfertigendes Hindernis vorliegt (`erscheinenspflicht`).
* **VwGH Ra 2025/04/0197** (21. April 2026, ECLI:AT:VWGH:2026:RA2025040197.L03, Stammrechtssatz): »Eine berufliche Verhinderung kann dabei nur dann ein sonstiges begründetes Hindernis im Sinn des § 19 Abs. 3 AVG bilden, wenn sie nicht etwa durch zumutbare Dispositionen hätte beseitigt werden können« Ob ein Hindernis vorliegt, ist im Modell eine Wertung des Aufrufers (`erscheinenspflicht`); die Rechtsprechung legt ihren Maßstab fest, das Modell rechnet ihn nicht nach.
* **VwGH Ra 2025/12/0021** (2. April 2026, ECLI:AT:VWGH:2026:RA2025120021.L01, Stammrechtssatz): »Liegt ein Rechtfertigungsgrund im Sinne des § 19 Abs. 3 AVG vor, darf das VwG die mündliche Verhandlung nicht in Abwesenheit der Partei durchführen.« Das Verfahren vor dem Verwaltungsgericht ist nicht modelliert.
* **VwGH Ra 2025/14/0122** (12. Februar 2026, ECLI:AT:VWGH:2026:RA2025140122.L01, Stammrechtssatz): »Die Rechtfertigungsgründe haben auch für einen geladenen Vertreter Geltung« Das Modell fragt nur, ob ein Hindernis vorliegt, gleich bei wem.
* **VwGH Ra 2025/14/0122** (ECLI:AT:VWGH:2026:RA2025140122.L02, Stammrechtssatz): »Es kommt darauf an, dass ein "begründetes Hindernis" im Sinn des § 19 Abs. 3 AVG konkretisiert und unter Angabe von Bescheinigungsmitteln dargelegt wurde« Die Darlegung ist Sache des Aufrufers; das Modell nimmt das Ergebnis als Wertung.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (die Rechtsprechung füllt den unbestimmten Begriff „sonstige begründete Hindernisse“ aus, widerspricht dem Wortlaut aber nicht). Eine Wortlautfrage, die das Modell nicht entscheidet:

**Wortlautfragen, die das Modell offen lässt:**
* § 19 Abs 3 Satz 2 sagt, die Zwangsmittel seien „nur zulässig, wenn“ sie angedroht waren und die Ladung zu eigenen Handen zugestellt war; das sind notwendige, keine hinreichenden Bedingungen. Das Modell sagt deshalb bei erfüllten Bedingungen nur „nicht ausgeschlossen“, nicht „zulässig“: ob Zwangsstrafe oder Vorführung tatsächlich verhängt werden, entscheidet die Vollstreckungsbehörde.

## Befunde

* **Inhalt der Ladung (`fehlend_satz1_gdw`, `fehlend_satz2_gdw`):** Die Ladung ist vollständig genau dann, wenn keine der vorgeschriebenen Angaben fehlt; die Rechenregel nennt die fehlenden Angaben.
* **Erscheinenspflicht (`erscheinenspflicht_beispiele`):** Sie besteht, wenn kein Hindernis vorliegt, und entfällt bei einem feststehenden Hindernis; ist das Hindernis offen, bleibt auch die Pflicht offen.
* **Zwangsmittel (`zwangsmittel_beispiele`, `ohne_androhung_oder_zustellung_nie`):** Ohne Androhung in der Ladung oder ohne Zustellung zu eigenen Handen sind sie ausgeschlossen, in jedem Fall; sonst hängt es vom Hindernis ab (`zwangsmittel_monoton`).
* **Benachrichtigung (`benachrichtigung_beispiele`):** Die Pflicht besteht nur, wenn die Person im öffentlichen Amt oder Dienst steht und eine Stellvertretung nötig ist; ob sie nötig ist, ist eine Wertung.

**Annahmen:** „Erscheinen nötig“, „begründete Hindernisse“ und „Stellvertretung nötig“ sind Wertungen ohne Voreinstellung. Dass die Behörde „in ihrem Amtsbereich“ handelt und der Geladene dort seinen Aufenthalt (Sitz) hat, ist eine Tatsache des Aufrufers. Ob die Ladung als solche „einfach“ ist, setzt der Aufrufer.

## Nicht modelliert

* Die Zwangsmittel selbst (Zwangsstrafe, Vorführung), ihre Anwendung durch die Vollstreckungsbehörden (Abs 3 Satz 2 zweiter Teil), das Verfahren vor dem Verwaltungsgericht und die zivilrechtliche Haftung des ungerechtfertigt Ausbleibenden.
* Die Zustellung zu eigenen Handen im Einzelnen (`AustrianLawLean.AVG.Zustellung`, § 22 AVG; ZustG).
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20 AVG (Ladung, Inhalt, Erscheinenspflicht, Zwangsmittel, Benachrichtigung) | `fehlend_satz1_gdw`, `ohne_androhung_oder_zustellung_nie`, `zwangsmittel_monoton`, `benachrichtigungErfuellt_beispiele`

namespace AustrianLawLean.AVG.Ladung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Berechtigung zur Ladung (§ 19 Abs 1) -/

/-- § 19 Abs 1 AVG: Die Behörde ist berechtigt, Personen, die in ihrem Amtsbereich ihren Aufenthalt (Sitz) haben (`imAmtsbereich`) und deren Erscheinen nötig ist (`erscheinenNoetig`, Wertung), vorzuladen. Beides muss vorliegen
    (Kleene-`und`); ein feststehendes „nein“ schlägt ein offenes.
    @key p19/abs1 -/
def ladungsberechtigt (imAmtsbereich : Bool) (erscheinenNoetig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool imAmtsbereich) erscheinenNoetig

/-- **Grenzfälle (Abs 1):** Im Amtsbereich und nötig: berechtigt; außerhalb des Amtsbereichs: nicht berechtigt, auch wenn „nötig“ offen ist; im Amtsbereich und „nötig“ offen: offen. -/
theorem ladungsberechtigt_beispiele :
    ladungsberechtigt true .ja = .ja ∧ ladungsberechtigt false .ja = .nein ∧ ladungsberechtigt false .offen = .nein ∧
    ladungsberechtigt true .offen = .offen ∧ ladungsberechtigt true .nein = .nein := by
  decide

/-! ## Inhalt der Ladung (§ 19 Abs 2) -/

/-- Eine Angabe, die die Ladung enthalten muss. -/
inductive Angabe where
  | ort
  | zeit
  | gegenstand
  | eigenschaft
  | behelfeUndBeweismittel
  | persoenlichesErscheinen
  | folgenDesAusbleibens
  deriving DecidableEq, Repr

/-- Welche der Angaben die Ladung enthält (je Feld `true`: angegeben). -/
structure Ladungsinhalt where
  ort : Bool
  zeit : Bool
  gegenstand : Bool
  eigenschaft : Bool
  behelfe : Bool
  persoenlich : Bool
  folgen : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Satz 1 AVG: In der Ladung ist außer Ort und Zeit der Amtshandlung auch anzugeben, was den Gegenstand bildet, in welcher Eigenschaft der Geladene erscheinen soll und welche Behelfe und Beweismittel mitzubringen sind.
    Ergebnis: die Angaben, die fehlen.
    @key p19/abs2/satz1 -/
def fehlendSatz1 (l : Ladungsinhalt) : List Angabe :=
  (if l.ort then [] else [Angabe.ort]) ++ (if l.zeit then [] else [Angabe.zeit]) ++
  (if l.gegenstand then [] else [Angabe.gegenstand]) ++ (if l.eigenschaft then [] else [Angabe.eigenschaft]) ++
  (if l.behelfe then [] else [Angabe.behelfeUndBeweismittel])

/-- § 19 Abs 2 Satz 2 AVG: In der Ladung ist ferner bekanntzugeben, ob der Geladene persönlich zu erscheinen hat oder ob die Entsendung eines Vertreters genügt, und welche Folgen an ein Ausbleiben geknüpft sind.
    Ergebnis: die Angaben, die fehlen.
    @key p19/abs2/satz2 -/
def fehlendSatz2 (l : Ladungsinhalt) : List Angabe :=
  (if l.persoenlich then [] else [Angabe.persoenlichesErscheinen]) ++ (if l.folgen then [] else [Angabe.folgenDesAusbleibens])

/-- **Satz (Abs 2 Satz 1):** Es fehlt keine Angabe genau dann, wenn alle fünf Angaben des Satzes 1 gemacht sind. -/
theorem fehlend_satz1_gdw (l : Ladungsinhalt) :
    fehlendSatz1 l = [] ↔ (l.ort && l.zeit && l.gegenstand && l.eigenschaft && l.behelfe) = true := by
  rcases l with ⟨a, b, c, d, e, f, g⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [fehlendSatz1]

/-- **Satz (Abs 2 Satz 2):** Es fehlt keine Angabe genau dann, wenn beide Angaben des Satzes 2 gemacht sind. -/
theorem fehlend_satz2_gdw (l : Ladungsinhalt) : fehlendSatz2 l = [] ↔ (l.persoenlich && l.folgen) = true := by
  rcases l with ⟨a, b, c, d, e, f, g⟩
  cases f <;> cases g <;> simp [fehlendSatz2]

/-- **Satz (Abs 2, je Angabe):** Fehlt genau eine der sieben Angaben, wird genau sie gemeldet. -/
theorem fehlend_je_angabe :
    fehlendSatz1 ⟨false, true, true, true, true, true, true⟩ = [Angabe.ort] ∧
    fehlendSatz1 ⟨true, false, true, true, true, true, true⟩ = [Angabe.zeit] ∧
    fehlendSatz1 ⟨true, true, false, true, true, true, true⟩ = [Angabe.gegenstand] ∧
    fehlendSatz1 ⟨true, true, true, false, true, true, true⟩ = [Angabe.eigenschaft] ∧
    fehlendSatz1 ⟨true, true, true, true, false, true, true⟩ = [Angabe.behelfeUndBeweismittel] ∧
    fehlendSatz2 ⟨true, true, true, true, true, false, true⟩ = [Angabe.persoenlichesErscheinen] ∧
    fehlendSatz2 ⟨true, true, true, true, true, true, false⟩ = [Angabe.folgenDesAusbleibens] := by
  decide

/-- **Beispiel (Abs 2):** Fehlen Ort und Folgen, werden genau diese gemeldet. -/
theorem fehlend_beispiel :
    fehlendSatz1 ⟨false, true, true, true, true, true, false⟩ = [Angabe.ort] ∧
    fehlendSatz2 ⟨false, true, true, true, true, true, false⟩ = [Angabe.folgenDesAusbleibens] ∧
    fehlendSatz1 ⟨true, true, true, true, true, true, true⟩ = [] := by
  decide

/-! ## Erscheinenspflicht und Zwangsmittel (§ 19 Abs 3) -/

/-- § 19 Abs 3 Satz 1 AVG (erster Teil): Wer nicht durch Krankheit, Behinderung oder sonstige begründete Hindernisse vom Erscheinen abgehalten ist, hat die Verpflichtung, der Ladung Folge zu leisten. `hindernis` ist die Wertung, ob ein
    solches Hindernis vorliegt; die Pflicht ist deren Verneinung.
    @key p19/abs3/satz1 -/
def erscheinenspflicht (hindernis : Wertung) : Wertung :=
  Wertung.nicht hindernis

/-- **Grenzfälle (Abs 3 Satz 1):** Ohne Hindernis besteht die Pflicht, mit feststehendem Hindernis nicht, bei offenem Hindernis ist die Pflicht offen. -/
theorem erscheinenspflicht_beispiele :
    erscheinenspflicht .nein = .ja ∧ erscheinenspflicht .ja = .nein ∧ erscheinenspflicht .offen = .offen := by
  decide

/-- Ob Zwangsmittel (Zwangsstrafen, Vorführung) nach Abs 3 in Betracht kommen. -/
inductive Zwangsmittel where
  /-- Abs 3 steht entgegen: nicht angedroht, nicht zu eigenen Handen zugestellt oder die Pflicht besteht nicht. -/
  | ausgeschlossen
  /-- Abs 3 schließt sie nicht aus; ob sie angewendet werden, sagt Abs 3 nicht (Sache der Vollstreckungsbehörde). -/
  | nichtAusgeschlossen
  /-- Es ist offen, ob ein rechtfertigendes Hindernis vorliegt. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Zwangsmittel := Verfeinerbar.flach Zwangsmittel.offen

/-- § 19 Abs 3 Satz 1 und 2 AVG: Wer der Ladung ohne begründetes Hindernis nicht folgt, kann durch Zwangsstrafen verhalten oder vorgeführt werden. Das ist nur zulässig, wenn die Zwangsmittel in der Ladung angedroht waren (`angedroht`) und die Ladung zu eigenen
    Handen zugestellt war (`eigeneHaende`). Ohne das eine oder das andere ist Abs 3 nie erfüllt, auch wenn das Hindernis offen ist (feststehend schlägt offen).
    @key p19/abs3/satz1
    @key p19/abs3/satz2 -/
def zwangsmittel (angedroht eigeneHaende : Bool) (hindernis : Wertung) : Zwangsmittel :=
  if angedroht && eigeneHaende then
    match hindernis with
    | .ja => .ausgeschlossen
    | .nein => .nichtAusgeschlossen
    | .offen => .offen
  else .ausgeschlossen

/-- **Grenzfälle (Abs 3):** Angedroht und zu eigenen Handen zugestellt, ohne Hindernis: nicht ausgeschlossen; mit Hindernis: ausgeschlossen; offenes Hindernis: offen; fehlt Androhung oder Zustellung: ausgeschlossen. -/
theorem zwangsmittel_beispiele :
    zwangsmittel true true .nein = .nichtAusgeschlossen ∧ zwangsmittel true true .ja = .ausgeschlossen ∧
    zwangsmittel true true .offen = .offen ∧ zwangsmittel false true .nein = .ausgeschlossen ∧
    zwangsmittel true false .nein = .ausgeschlossen := by
  decide

/-- **Satz (feststehend schlägt offen, Abs 3 Satz 2):** Ohne Androhung oder ohne Zustellung zu eigenen Handen sind Zwangsmittel ausgeschlossen, auch wenn das Hindernis offen ist. -/
theorem ohne_androhung_oder_zustellung_nie (a e : Bool) (h : Wertung) (hn : (a && e) = false) :
    zwangsmittel a e h = .ausgeschlossen := by
  simp [zwangsmittel, hn]

/-- **Satz (Monotonie):** Wer das Hindernis entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem zwangsmittel_monoton (a e : Bool) : Monoton (zwangsmittel a e) := by
  intro x y h
  show zwangsmittel a e x = .offen ∨ zwangsmittel a e x = zwangsmittel a e y
  rcases h with rfl | rfl
  · cases a <;> cases e <;> simp [zwangsmittel]
  · exact Or.inr rfl

/-! ## Einfache Ladung (§ 19 Abs 4) -/

/-- Die Form der einfachen Ladung. -/
inductive Ladungsform where
  | verfahrensanordnung
  deriving DecidableEq, Repr

/-- § 19 Abs 4 AVG: Eine einfache Ladung erfolgt durch Verfahrensanordnung. Ergebnis: die Form; `none`, wenn die Ladung nicht „einfach“ ist (das Gesetz sagt dann an dieser Stelle nichts zur Form).
    @key p19/abs4 -/
def einfacheLadungForm (einfach : Bool) : Option Ladungsform :=
  if einfach then some .verfahrensanordnung else none

/-- **Satz (Abs 4):** Einfache Ladung: Verfahrensanordnung; sonst keine Aussage. -/
theorem einfacheLadungForm_beispiele :
    einfacheLadungForm true = some .verfahrensanordnung ∧ einfacheLadungForm false = none := by
  decide

/-! ## Benachrichtigung der vorgesetzten Stelle (§ 20) -/

/-- § 20 AVG: Steht die zu ladende Person in einem öffentlichen Amt oder Dienst oder im Dienst eines dem öffentlichen Verkehr dienenden Unternehmens (`imDienst`) und muss voraussichtlich zur Wahrung der Sicherheit oder anderer öffentlicher
    Interessen eine Stellvertretung eintreten (`stellvertretungNoetig`, Wertung), ist gleichzeitig deren vorgesetzte Stelle von der Ladung zu benachrichtigen. Ergebnis: Besteht die Pflicht?
    @key p20/t1 -/
def benachrichtigungspflicht (imDienst : Bool) (stellvertretungNoetig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool imDienst) stellvertretungNoetig

/-- **Grenzfälle (§ 20):** Im Dienst und Stellvertretung nötig: Pflicht; nicht im Dienst: keine Pflicht, auch wenn „nötig“ offen ist; im Dienst und „nötig“ offen: offen. -/
theorem benachrichtigung_beispiele :
    benachrichtigungspflicht true .ja = .ja ∧ benachrichtigungspflicht false .offen = .nein ∧
    benachrichtigungspflicht true .offen = .offen ∧ benachrichtigungspflicht true .nein = .nein := by
  decide

/-- § 20 AVG (Erfüllung): Die Pflicht ist erfüllt, wenn keine besteht oder die Benachrichtigung gleichzeitig mit der Ladung erfolgt ist (`gleichzeitig`). Das ist die Kleene-Verknüpfung von „keine Pflicht“ und „erfolgt“.
    @key p20/t1 -/
def benachrichtigungErfuellt (imDienst : Bool) (stellvertretungNoetig : Wertung) (gleichzeitig : Bool) : Wertung :=
  Wertung.oder (Wertung.nicht (benachrichtigungspflicht imDienst stellvertretungNoetig)) (Wertung.ofBool gleichzeitig)

/-- **Grenzfälle (§ 20, Erfüllung):** Keine Pflicht: erfüllt; Pflicht und nicht gleichzeitig: nicht erfüllt; offene Pflicht, aber erfolgt: erfüllt; offene Pflicht und nicht erfolgt: offen. -/
theorem benachrichtigungErfuellt_beispiele :
    benachrichtigungErfuellt false .ja false = .ja ∧ benachrichtigungErfuellt true .ja false = .nein ∧
    benachrichtigungErfuellt true .offen true = .ja ∧ benachrichtigungErfuellt true .offen false = .offen := by
  decide

end AustrianLawLean.AVG.Ladung

