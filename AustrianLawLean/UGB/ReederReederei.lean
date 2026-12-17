import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AllgemeineVorschriften

/-!
# Seehandel: Reeder, Haftung für die Besatzung, beschränkte Haftung und Gerichtsstand (§§ 484 bis 488 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 484 (`NOR12022015`), § 485 (`NOR12022016`), § 486 (`NOR12022017`), § 486a (`NOR40070075`), § 487 (`NOR12022018`), § 488 (`NOR12022019`).

Fünftes Buch „Seehandel“, Zweiter Abschnitt „Reeder und Reederei“. Der RIS-Text der §§ 484 bis 488 trägt keinen Aufhebungsvermerk (Inkrafttreten 1. 3. 1939; § 486a als eigene Bestimmung); wie weit die Aufhebung von 1940 (nur bei § 474 vermerkt) reicht, ist nicht geprüft, und die Seite „Fehler im Gesetz“ zu § 5 UGB (`ugb-5-satz-2-fuenftes-buch`) nennt das Fünfte Buch aufgehoben. Das Modell rechnet nach dem RIS-Text, ohne Aussage zur Geltung. Modelliert ist, wer Reeder ist (§ 484), wann der Reeder für das Verschulden der Besatzung verantwortlich ist und dass er gegenüber Ladungsbeteiligten nur soweit haftet, wie der Verfrachter zu haften hat (§ 485), wann die Haftung auf Schiff und Fracht beschränkt ist und wann nicht (§ 486, mit der Ausnahme in Absatz 2), die Erstreckung auf nicht erwerbsmäßige Verwendung (§ 486a), die persönliche Haftung für Forderungen der Besatzung (§ 487) und der Gerichtsstand am Heimatshafen (§ 488). Wo der Text schweigt, ist das Ergebnis `offen`, nie `nein`; „nein“ steht nur, wo der Text es ausdrücklich ausschließt (§ 487) oder eine notwendige Bedingung feststehend fehlt (§ 485 Satz 2).

Zitate:
* **§ 484 UGB:**
  * § 484: „Reeder ist der Eigentümer eines ihm zum Erwerbe durch die Seefahrt dienenden Schiffes.“
* **§ 485 UGB:**
  * § 485 Satz 1: „Der Reeder ist für den Schaden verantwortlich, den eine Person der Schiffsbesatzung einem Dritten durch ihr Verschulden in Ausführung ihrer Dienstverrichtungen zufügt.“
  * § 485 Satz 2: „Er haftet den Ladungsbeteiligten jedoch nur soweit, wie der Verfrachter ein Verschulden der Schiffsbesatzung zu vertreten hat.“
* **§ 486 UGB:**
  * § 486 Abs 1 Satz 1: „Der Reeder haftet für den Anspruch eines Dritten nicht persönlich, sondern nur mit Schiff und Fracht:“
  * § 486 Abs 1 Z 1: „wenn der Anspruch auf ein Rechtsgeschäft gegründet wird, welches der Schiffer als solcher kraft seiner gesetzlichen Befugnisse und nicht mit Bezug auf eine besondere Vollmacht geschlossen hat;“
  * § 486 Abs 1 Z 2: „wenn der Anspruch auf die Nichterfüllung oder auf die unvollständige oder mangelhafte Erfüllung eines von dem Reeder abgeschlossenen Vertrags gegründet wird, sofern die Ausführung des Vertrags zu den Dienstobliegenheiten des Schiffers gehört hat, ohne Unterschied, ob die Nichterfüllung oder die unvollständige oder mangelhafte Erfüllung von einer Person der Schiffsbesatzung verschuldet ist oder nicht;“
  * § 486 Abs 1 Z 3: „wenn der Anspruch auf das Verschulden einer Person der Schiffsbesatzung gegründet wird.“
  * § 486 Abs 2: „Diese Vorschrift findet in den Fällen der Nr. 1, 2 keine Anwendung, wenn den Reeder selbst in Ansehung der Vertragserfüllung ein Verschulden trifft oder wenn er die Vertragserfüllung besonders gewährleistet hat.“
* **§ 486a UGB:**
  * § 486a: „Die Vorschriften der § 485 und § 486 Abs. 1 Z 3 dieses Gesetzbuches finden auch Anwendung, wenn die Verwendung eines Schiffes zur Seefahrt nicht des Erwerbes wegen erfolgt.“
* **§ 487 UGB:**
  * § 487: „Der Reeder haftet für die Forderungen der zur Schiffsbesatzung gehörenden Personen aus den Dienst- und Heuerverträgen nicht nur mit Schiff und Fracht, sondern persönlich.“
* **§ 488 UGB:**
  * § 488: „Der Reeder als solcher kann wegen eines jeden Anspruchs, ohne Unterschied, ob er persönlich oder nur mit Schiff und Fracht haftet, vor dem Gerichte des Heimatshafens (§ 480) belangt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 484, § 485, § 486, § 486a, § 487 und § 488 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §484“ usw. ist im RIS nichts verzeichnet).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 484 nennt als Reeder den Eigentümer eines „ihm zum Erwerbe durch die Seefahrt dienenden Schiffes“. § 486a erstreckt die §§ 485 und 486 Abs 1 Z 3 auf die Verwendung „nicht des Erwerbes wegen“. Ob der Eigentümer eines nicht erwerbsmäßig verwendeten Schiffes „Reeder“ im Sinne des § 484 ist, sagt der Text nicht; das Modell behandelt ihn als offen und rechnet § 486a als Erstreckung der beiden genannten Vorschriften.
* § 485 Satz 2 sagt, der Reeder hafte Ladungsbeteiligten „nur soweit“, wie der Verfrachter ein Verschulden der Besatzung zu vertreten hat. Ob „soweit“ den Umfang (teilweise Haftung) oder nur das Ob betrifft, sagt der Text nicht; das Modell rechnet nur das Ob (wenn der Verfrachter nicht haftet, haftet der Reeder den Ladungsbeteiligten nicht; wenn offen, bleibt es offen).
* § 485 Satz 1 verlangt Schaden eines „Dritten“, Verschulden einer „Person der Schiffsbesatzung“ und „Ausführung ihrer Dienstverrichtungen“; fehlt eines davon feststehend, sagt der Text nichts zur Verantwortung des Reeders (`offen`).
* § 486 Abs 1 verwendet die Z 1 bis 3 mit „wenn“; ob die Beschränkung auf Schiff und Fracht in anderen Fällen ebenfalls gilt, sagt der Text nicht (`offen`). § 486 Abs 2 gilt nur für Z 1 und 2; wie sich Z 1 und 2 zu § 487 verhalten (Besatzungsforderungen aus Dienst- und Heuerverträgen), sagt der Text nicht ausdrücklich: Das Modell lässt § 487 vorgehen, weil er Besatzungsforderungen ausdrücklich persönlich nennt.
* § 488 sagt „kann … belangt werden“: das ist eine Zuständigkeit, keine ausschließliche. Ob andere Gerichte zuständig sind, sagt § 488 nicht (`offen`).

## Befunde

* **Reeder (`reeder_gdw`, `reeder_beispiele`):** Reeder ist, wer Eigentümer eines ihm zum Erwerb durch die Seefahrt dienenden Schiffes ist; wer eines von beidem nicht erfüllt, ist nicht damit ausgeschlossen (`offen`).
* **Verantwortung für die Besatzung (`verantwortung_gdw`, `ladung_nur_wenn_verfrachter`, `verantwortung_beispiele`):** Der Reeder ist verantwortlich, wenn alle drei Voraussetzungen vorliegen; gegenüber Ladungsbeteiligten zusätzlich nur, wenn der Verfrachter haftet, sonst nicht.
* **Beschränkung auf Schiff und Fracht (`beschraenkung_z3_immer`, `beschraenkung_ausnahme`, `beschraenkung_besatzung_nie`, `beschraenkung_beispiele`):** Bei Verschulden einer Person der Besatzung (Z 3) haftet der Reeder nur mit Schiff und Fracht; bei Z 1 und 2 nur, solange ihn kein eigenes Verschulden trifft und er die Erfüllung nicht besonders gewährleistet hat; für Besatzungsforderungen nicht beschränkt.
* **Nicht erwerbsmäßige Verwendung (`erstreckung_beispiele`):** § 486a erstreckt nur § 485 und § 486 Abs 1 Z 3 auf Schiffe, die nicht des Erwerbes wegen verwendet werden; Z 1, Z 2 und § 487 bleiben offen.
* **Besatzungsforderungen (`persoenlich_beispiele`):** Für Forderungen der Besatzung aus Dienst- und Heuerverträgen haftet der Reeder persönlich.
* **Gerichtsstand (`gerichtsstand_art_unerheblich`, `gerichtsstand_beispiele`):** Der Reeder kann am Gericht des Heimatshafens belangt werden, gleichgültig ob persönlich oder nur mit Schiff und Fracht; ein anderes Gericht lässt § 488 offen.

**Annahmen:**
* Tatsachen (Eigentum, Schaden, Verschulden, Ausführung der Dienstverrichtungen, Gewährleistung) sind Eingaben; unbestimmte Rechtsbegriffe sind Wertungen mit Voreinstellung `offen`.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; die Geltung des Fünften Buches ist nicht geprüft (siehe Kopf).

## Nicht modelliert

* Die Berechnung der Haftungssumme, der Umfang von Schiff und Fracht, die Haftung des Verfrachters und die Beweislast, die Rechtsfolgen einer persönlichen Haftung im Einzelnen und die Abgrenzung der Reederei von anderen Beteiligten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 484 bis 488 UGB (Seehandel: Reeder, Verantwortung für die Schiffsbesatzung, Haftung nur mit Schiff und Fracht samt Ausnahme, Besatzungsforderungen persönlich, Gerichtsstand Heimatshafen) | `reeder_gdw`, `verantwortung_gdw`, `ladung_nur_wenn_verfrachter`, `beschraenkung_z3_immer`, `beschraenkung_ausnahme`, `beschraenkung_besatzung_nie`, `gerichtsstand_art_unerheblich`

namespace AustrianLawLean.UGB.ReederReederei

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AllgemeineVorschriften (Hafen)

/-- `ja`, wenn die Bedingung erfüllt ist, sonst `offen` (eine hinreichende Bedingung, kein Umkehrschluss). -/
def jaOderOffen (b : Bool) : Wertung := if b then .ja else .offen

/-- `ja` nur, wenn die Wertung `ja` ist, sonst `offen`. -/
def nurJa (w : Wertung) : Wertung := if w = .ja then .ja else .offen

/-! ## § 484: Reeder -/

/-- § 484: Reeder ist der Eigentümer eines ihm zum Erwerbe durch die Seefahrt dienenden Schiffes: Ist er Eigentümer und dient das Schiff dem Erwerb durch die Seefahrt (`ja`), ist er Reeder (`ja`); sonst sagt § 484 nichts (`offen`).
    @key p484/t1 -/
def istReeder (eigentuemer : Bool) (schiffDientZumErwerbDurchSeefahrt : Wertung := .offen) : Wertung :=
  if eigentuemer then nurJa schiffDientZumErwerbDurchSeefahrt else .offen

/-- **Befund (§ 484):** Reeder ist (feststehend) genau dann, wenn der Eigentümer das Schiff zum Erwerb durch die Seefahrt verwendet; sonst bleibt es offen, nie `nein`. -/
theorem reeder_gdw (e : Bool) (w : Wertung) :
    (istReeder e w = .ja ↔ e = true ∧ w = .ja) ∧ istReeder e w ≠ .nein := by
  cases e <;> cases w <;> simp [istReeder, nurJa]

theorem reeder_beispiele :
    istReeder true .ja = .ja ∧ istReeder true .nein = .offen ∧ istReeder true .offen = .offen ∧
    istReeder false .ja = .offen := by decide

/-! ## § 485: Verantwortung für die Schiffsbesatzung -/

/-- § 485 Satz 1 und 2: Der Reeder ist für den Schaden verantwortlich, den eine Person der Schiffsbesatzung einem Dritten durch ihr Verschulden in Ausführung ihrer Dienstverrichtungen zufügt (`ja` nur, wenn alle drei Voraussetzungen `ja` sind, sonst `offen`); den Ladungsbeteiligten haftet er nur soweit, wie der Verfrachter ein Verschulden der Besatzung zu vertreten hat: gegenüber Ladungsbeteiligten ist die Verantwortung zusätzlich an das Vertretenmüssen des Verfrachters gebunden (Kleene-Verknüpfung: fehlt es feststehend, steht `nein` fest; ist es offen, bleibt es offen).
    @key p485/t1/satz1, p485/t1/satz2 -/
def verantwortlich (schadenEinesDritten verschuldenEinerBesatzungsperson inAusfuehrungDerDienstverrichtungen : Wertung)
    (gegenueberLadungsbeteiligten : Bool) (verfrachterHatVerschuldenZuVertreten : Wertung := .offen) : Wertung :=
  let satz1 := nurJa (Wertung.und (Wertung.und schadenEinesDritten verschuldenEinerBesatzungsperson) inAusfuehrungDerDienstverrichtungen)
  if gegenueberLadungsbeteiligten then Wertung.und satz1 verfrachterHatVerschuldenZuVertreten else satz1

/-- **Befund (§ 485 Satz 1):** Gegenüber einem Dritten außerhalb der Ladungsbeteiligten ist der Reeder genau dann verantwortlich, wenn alle drei Voraussetzungen feststehen. -/
theorem verantwortung_gdw (a b c v : Wertung) :
    verantwortlich a b c false v = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja := by
  cases a <;> cases b <;> cases c <;> simp [verantwortlich, nurJa, Wertung.und]

/-- **Befund (§ 485 Satz 2):** Haftet der Verfrachter feststehend nicht, haftet der Reeder den Ladungsbeteiligten nicht. -/
theorem ladung_nur_wenn_verfrachter (a b c : Wertung) :
    verantwortlich a b c true .nein = .nein := by
  cases a <;> cases b <;> cases c <;> simp [verantwortlich, nurJa, Wertung.und]

theorem verantwortung_beispiele :
    verantwortlich .ja .ja .ja false = .ja ∧ verantwortlich .ja .nein .ja false = .offen ∧
    verantwortlich .ja .ja .ja true .ja = .ja ∧ verantwortlich .ja .ja .ja true .nein = .nein ∧
    verantwortlich .ja .ja .ja true .offen = .offen ∧ verantwortlich .ja .ja .offen true .ja = .offen := by decide

/-! ## § 486: Haftung nur mit Schiff und Fracht -/

/-- Der Grund des Anspruchs eines Dritten (die Fälle des § 486 Abs 1 und der Anspruch nach § 487). -/
inductive Anspruchsgrund where
  /-- § 486 Abs 1 Z 1: Rechtsgeschäft des Schiffers kraft gesetzlicher Befugnisse. -/
  | schiffergeschaeft
  /-- § 486 Abs 1 Z 2: Nichterfüllung oder mangelhafte Erfüllung eines Vertrags des Reeders, wenn die Ausführung zu den Dienstobliegenheiten des Schiffers gehörte. -/
  | vertragDesReeders
  /-- § 486 Abs 1 Z 3: Verschulden einer Person der Schiffsbesatzung. -/
  | besatzungsverschulden
  /-- § 487: Forderung einer zur Besatzung gehörenden Person aus Dienst- oder Heuervertrag. -/
  | besatzungsforderung
  /-- Jeder andere Anspruchsgrund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 486 Abs 1 und 2 (mit § 487): Der Reeder haftet für den Anspruch eines Dritten nicht persönlich, sondern nur mit Schiff und Fracht, in den Fällen der Z 1 und Z 2 (Abs 2: nicht, wenn den Reeder selbst in Ansehung der Vertragserfüllung ein Verschulden trifft oder er die Vertragserfüllung besonders gewährleistet hat: Kleene-`nicht (oder …)`) und der Z 3 (ohne Ausnahme); für Forderungen der Besatzung aus Dienst- und Heuerverträgen gilt die Beschränkung nach § 487 nicht (`nein`); für andere Ansprüche sagt § 486 nichts (`offen`).
    @key p486/abs1/satz1, p486/abs1/z1, p486/abs1/z2, p486/abs1/z3, p486/abs2 -/
def nurMitSchiffUndFracht (grund : Anspruchsgrund) (reederVerschuldetInAnsehungDerVertragserfuellung : Wertung := .offen)
    (reederHatBesondersGewaehrleistet : Wertung := .offen) : Wertung :=
  match grund with
  | .schiffergeschaeft | .vertragDesReeders =>
    Wertung.nicht (Wertung.oder reederVerschuldetInAnsehungDerVertragserfuellung reederHatBesondersGewaehrleistet)
  | .besatzungsverschulden => .ja
  | .besatzungsforderung => .nein
  | .sonstiger => .offen

/-- **Befund (§ 486 Abs 1 Z 3):** Bei Verschulden einer Person der Besatzung haftet der Reeder nur mit Schiff und Fracht, unabhängig von Verschulden und Gewährleistung beim Vertrag. -/
theorem beschraenkung_z3_immer (v g : Wertung) : nurMitSchiffUndFracht .besatzungsverschulden v g = .ja := rfl

/-- **Befund (§ 486 Abs 2):** Bei Z 1 und Z 2 entfällt die Beschränkung, wenn den Reeder ein Verschulden trifft oder er besonders gewährleistet hat; sie gilt feststehend nur, wenn beides ausgeschlossen ist. -/
theorem beschraenkung_ausnahme (z : Anspruchsgrund) (hz : z = .schiffergeschaeft ∨ z = .vertragDesReeders) (v g : Wertung) :
    (nurMitSchiffUndFracht z v g = .nein ↔ v = .ja ∨ g = .ja) ∧ (nurMitSchiffUndFracht z v g = .ja ↔ v = .nein ∧ g = .nein) := by
  rcases hz with rfl | rfl <;> cases v <;> cases g <;> simp [nurMitSchiffUndFracht, Wertung.nicht, Wertung.oder]

/-- **Befund (§ 487):** Für Forderungen der Besatzung gilt die Beschränkung nie. -/
theorem beschraenkung_besatzung_nie (v g : Wertung) : nurMitSchiffUndFracht .besatzungsforderung v g = .nein := rfl

theorem beschraenkung_beispiele :
    nurMitSchiffUndFracht .schiffergeschaeft .nein .nein = .ja ∧ nurMitSchiffUndFracht .schiffergeschaeft .ja .nein = .nein ∧
    nurMitSchiffUndFracht .vertragDesReeders .nein .ja = .nein ∧ nurMitSchiffUndFracht .vertragDesReeders .offen .nein = .offen ∧
    nurMitSchiffUndFracht .sonstiger .nein .nein = .offen := by decide

/-! ## § 486a: Verwendung nicht des Erwerbes wegen -/

/-- Die Vorschriften, die § 486a nennt oder die an ihm gemessen werden. -/
inductive Vorschrift where
  | par485
  | par486Abs1Z1
  | par486Abs1Z2
  | par486Abs1Z3
  | par487
  | par488
  deriving DecidableEq, Repr

/-- § 486a: Die Vorschriften des § 485 und des § 486 Abs 1 Z 3 finden auch Anwendung, wenn die Verwendung eines Schiffes zur Seefahrt nicht des Erwerbes wegen erfolgt: Bei erwerbsmäßiger Verwendung gelten sie (`ja`); bei nicht erwerbsmäßiger Verwendung gelten genau diese beiden (`ja`), für die übrigen Vorschriften sagt § 486a nichts (`offen`).
    @key p486a/t1 -/
def anwendbar (v : Vorschrift) (erwerbswegen : Bool) : Wertung :=
  if erwerbswegen then .ja else
  match v with
  | .par485 | .par486Abs1Z3 => .ja
  | _ => .offen

theorem erstreckung_beispiele :
    anwendbar .par485 false = .ja ∧ anwendbar .par486Abs1Z3 false = .ja ∧ anwendbar .par486Abs1Z1 false = .offen ∧
    anwendbar .par486Abs1Z2 false = .offen ∧ anwendbar .par487 false = .offen ∧ anwendbar .par488 false = .offen ∧
    anwendbar .par486Abs1Z1 true = .ja := by decide

/-! ## § 487: Forderungen der Besatzung -/

/-- § 487: Der Reeder haftet für die Forderungen der zur Schiffsbesatzung gehörenden Personen aus den Dienst- und Heuerverträgen nicht nur mit Schiff und Fracht, sondern persönlich: Bei einer solchen Forderung haftet er persönlich (`ja`); sonst sagt § 487 nichts (`offen`).
    @key p487/t1 -/
def haftetPersoenlich (forderungEinerBesatzungspersonAusDienstOderHeuervertrag : Bool) : Wertung :=
  jaOderOffen forderungEinerBesatzungspersonAusDienstOderHeuervertrag

theorem persoenlich_beispiele :
    haftetPersoenlich true = .ja ∧ haftetPersoenlich false = .offen ∧
    nurMitSchiffUndFracht .besatzungsforderung .offen .offen = .nein := by decide

/-! ## § 488: Gerichtsstand -/

/-- Die Art der Haftung des Reeders. -/
inductive Haftungsart where
  | persoenlich
  | nurMitSchiffUndFracht
  deriving DecidableEq, Repr

/-- § 488: Der Reeder als solcher kann wegen eines jeden Anspruchs, ohne Unterschied, ob er persönlich oder nur mit Schiff und Fracht haftet, vor dem Gerichte des Heimatshafens belangt werden: Ist er Reeder und ist das angerufene Gericht das des Heimatshafens, ist es zuständig (`ja`); sonst sagt § 488 nichts (`offen`, es ist keine ausschließliche Zuständigkeit).
    @key p488/t1 -/
def belangbarAmGericht (_art : Haftungsart) (reeder : Wertung) (gerichtshafen : Hafen) (heimatshafen : Option Hafen) : Wertung :=
  if reeder = .ja && heimatshafen = some gerichtshafen then .ja else .offen

/-- **Befund (§ 488):** Die Art der Haftung ist für den Gerichtsstand unerheblich. -/
theorem gerichtsstand_art_unerheblich (a b : Haftungsart) (r : Wertung) (g : Hafen) (h : Option Hafen) :
    belangbarAmGericht a r g h = belangbarAmGericht b r g h := rfl

theorem gerichtsstand_beispiele :
    belangbarAmGericht .persoenlich .ja "Triest" (some "Triest") = .ja ∧
    belangbarAmGericht .nurMitSchiffUndFracht .ja "Triest" (some "Triest") = .ja ∧
    belangbarAmGericht .persoenlich .ja "Pola" (some "Triest") = .offen ∧
    belangbarAmGericht .persoenlich .offen "Triest" (some "Triest") = .offen ∧
    belangbarAmGericht .persoenlich .ja "Triest" none = .offen := by decide

/-- Voreinstellungen (offen) als Gegenprobe zur Mutationsprüfung. -/
theorem voreinstellungen_offen :
    istReeder true = .offen ∧ verantwortlich .ja .ja .ja true = .offen ∧ nurMitSchiffUndFracht .schiffergeschaeft = .offen ∧
    nurMitSchiffUndFracht .schiffergeschaeft .nein = .offen ∧ nurMitSchiffUndFracht .vertragDesReeders .offen .nein = .offen := by decide

end AustrianLawLean.UGB.ReederReederei
