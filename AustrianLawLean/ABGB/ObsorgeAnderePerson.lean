import AustrianLawLean.Grundlagen.Wertung

/-!
# Obsorge einer anderen Person: Betrauung, Auswahl, Ungeeignete, Mitteilungspflicht, Ablehnung, Nachrang des Kinder- und Jugendhilfeträgers (§§ 204, 205, 206, 209 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 204 (`NOR40251857`), § 205 (`NOR40193000`), § 206 (`NOR40146820`), § 209 (`NOR40193003`). Die Obsorge kraft Gesetzes (§ 207) und die Obsorge für unbegleitete minderjährige Fremde (§ 207a, § 212) stehen in `KjhtObsorgeGesetz`, die übrigen Aufgaben des Kinder- und Jugendhilfeträgers (§§ 208, 210, 211) in `KjhtAufgaben`; die Vermögensverwaltung bei Zuwendung (§ 166) in `KindVermoegen`.

Zitate:
* **§ 204 ABGB:** „Soweit nach dem dritten Hauptstück weder Eltern mit der Obsorge betraut sind und kein Fall des § 207 vorliegt, hat das Gericht unter Beachtung des Wohles des Kindes eine andere geeignete Person mit der Obsorge zu betrauen.“
* **§ 205 Abs 1 ABGB:** „Bei der Auswahl einer anderen Person für die Obsorge ist besonders auf das Wohl des Kindes Bedacht zu nehmen. Wünsche des Kindes und der Eltern, im Falle des § 166 des Zuwendenden, sind zu berücksichtigen, sofern sie dem Wohl des Kindes entsprechen.“
* **§ 205 Abs 2 ABGB:** „Mit der Obsorge dürfen nicht betraut werden 1. im Sinn des § 21 Abs. 1 schutzberechtigte Personen; 2. Personen, von denen, besonders auch wegen der durch eine strafgerichtliche Verurteilung zutage getretenen Veranlagung oder Eigenschaft, eine dem Wohl des minderjährigen Kindes förderliche Ausübung der Obsorge nicht zu erwarten ist.“
* **§ 206 Abs 1 ABGB:** „Derjenige, den das Gericht mit der Obsorge betrauen will, hat alle Umstände, die ihn dafür ungeeignet erscheinen lassen, dem Gericht mitzuteilen. Unterlässt er diese Mitteilung schuldhaft, so haftet er für alle dem minderjährigen Kind daraus entstehenden Nachteile.“
* **§ 206 Abs 2 ABGB:** „Eine besonders geeignete Person kann die Betrauung mit der Obsorge nur ablehnen, wenn ihr diese unzumutbar wäre.“
* **§ 209 ABGB:** „Ist eine andere Person mit der Obsorge für einen Minderjährigen ganz oder teilweise zu betrauen und lassen sich dafür Verwandte oder andere nahe stehende oder sonst besonders geeignete Personen nicht finden, so hat das Gericht die Obsorge dem Kinder- und Jugendhilfeträger zu übertragen. Gleiches gilt, wenn einem Minderjährigen ein Kurator zu bestellen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §204"` (2 Treffer), `§205` (2), `§206` (0), `§209` (2); alle Treffer gelesen. Zu § 204 zusätzlich Vfgh abgefragt (1 Treffer, gelesen). VwGH nicht abgefragt. Zu § 206 gibt es keine Rechtsprechung im RIS (Justiz).
* **VfGH G223/2022** (9. 3. 2023, `ECLI:AT:VFGH:2023:G223.2022`, § 204): »Verfassungswidrigkeit des §178 Abs1 zweiter und dritter Satz sowie der Wortfolgen ‚noch Großeltern oder Pflegeeltern‘ und ‚oder betraut werden können‘ in §204 ABGB idF BGBl I 15/2013. Fristsetzung: Inkrafttreten der Aufhebung mit Ablauf des 30.09.2024.« (Anführungszeichen im Zitat angepasst.) Die Entscheidung stützt sich auf das Bundesverfassungsgesetz über die Rechte von Kindern. Der geltende Wortlaut des § 204 enthält die genannten Wortfolgen nicht mehr; das Modell folgt dem geltenden Wortlaut.
* **OGH RS0134138** (2Ob42/22y, 30. 5. 2022, `ECLI:AT:OGH0002:2022:RS0134138`, § 178 Abs 1, § 204): Antrag des Obersten Gerichtshofs an den Verfassungsgerichtshof, die zuvor genannten Wortfolgen in § 178 Abs 1 und § 204 aufzuheben. Das Modell verwertet den Antrag nicht für eine eigene Regel; die Aufhebung ist durch G223/2022 belegt.
* **OGH RS0123509** (8Ob35/26v, 19. 5. 2026, `ECLI:AT:OGH0002:2008:RS0123509`, Normenkette nennt § 204 und § 209 idF KindNamRÄG 2013): »Der Jugendwohlfahrtsträger ist nur subsidiär zu Verwandten, anderen nahestehenden Personen oder sonst besonders geeigneten Personen mit der (Teil-)Obsorge zu betrauen.«
* **OGH RS0134069** (6Ob96/22v, 22. 6. 2022, `ECLI:AT:OGH0002:2022:RS0134069`, § 209): »Mit ‚besonders geeigneten Personen‘ iSd § 209 ABGB, die bei der Betrauung mit der Obsorge dem Kinder- und Jugendhilfeträger vorgehen, sind solche Personen gemeint, die über die für die im konkreten (Ausnahms-)Fall zu besorgenden besonderen Angelegenheiten erforderliche Fachkenntnis verfügen.« Der Rechtssatz nennt weiter als Beispiel aus den Materialien die Fachkenntnisse eines Hausverwalters für ein vom Kind geerbtes Mietshaus. Das Modell führt „besonders geeignet“ als Wertung und bildet den Maßstab nicht ab.
* **OGH RS0130763** (10Ob30/16h, 13. 4. 2016, `ECLI:AT:OGH0002:2016:RS0130763`, § 205 Abs 1): »Vereinbarungen im Vorfeld eines Verhinderungsfalls darüber, wem die Obsorge nach Hinderung des Obsorgeberechtigten an ihrer Ausübung zukommen soll, sind nach dem klaren Wortlaut des Gesetzes nicht möglich. Sie sind allenfalls vom Pflegschaftsgericht als Wünsche der Eltern iSd § 205 ABGB zu berücksichtigen.« (Zu § 178; siehe `Obsorge`.)

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Lesart führt:**
* § 204 sagt „Soweit nach dem dritten Hauptstück weder Eltern mit der Obsorge betraut sind und kein Fall des § 207 vorliegt“. Wenn die Eltern betraut sind und zugleich ein Fall des § 207 vorläge, regelt der Wortlaut nichts; das Modell antwortet dann nicht (`weder_noch_beide_keine_aussage`).
* § 204 verlangt eine „andere geeignete Person“; § 209 verweist auf „Verwandte oder andere nahe stehende oder sonst besonders geeignete Personen“. Ob jede geeignete Person auch zu diesem Kreis zählt, sagt der Wortlaut nicht; das Modell führt eine Eingabe, ob eine solche Person gefunden wurde (Wertung).
* § 205 Abs 1 Satz 2: „Wünsche des Kindes und der Eltern, im Falle des § 166 des Zuwendenden“. Das Modell liest den Wunsch des Zuwendenden nur im Fall des § 166 (Zuwendung von Vermögen an das Kind unter Ausschluss eines Elternteils, siehe `KindVermoegen`) als beachtlich (`wunsch_zuwendender_nur_im_fall_166`). Die Beachtlichkeit hängt davon ab, dass der Wunsch dem Wohl des Kindes entspricht (Wertung).
* § 205 Abs 2 Z 2: Ob von einer Person „eine dem Wohl des minderjährigen Kindes förderliche Ausübung der Obsorge nicht zu erwarten ist“, ist eine Wertung; das Modell führt sie als Eingabe. Z 1 verweist auf § 21 Abs 1 (schutzberechtigte Personen); das Modell führt das Merkmal als Tatsache.
* § 206 Abs 1: Der Wortlaut sagt „schuldhaft“; ob ein bloß leicht fahrlässiges Unterlassen genügt, sagt er nicht. Das Modell führt das Verschulden als Wertung. Der Umfang der Haftung („alle dem minderjährigen Kind daraus entstehenden Nachteile“) ist nicht berechnet.
* § 206 Abs 2: „Eine besonders geeignete Person kann die Betrauung mit der Obsorge nur ablehnen, wenn ihr diese unzumutbar wäre.“ Für Personen, die nicht besonders geeignet sind, sagt der Wortlaut nichts; das Modell trifft dafür keine Aussage (`ablehnung_nicht_besonders_geeignet_keine_aussage`).
* § 209 Satz 2: „Gleiches gilt, wenn einem Minderjährigen ein Kurator zu bestellen ist.“ Ob damit gemeint ist, dass der Kinder- und Jugendhilfeträger auch dann nur nachrangig in Betracht kommt, oder dass er für die Kuratorenbestellung stets zum Zug kommt, sagt der Wortlaut nicht. Das Modell führt beide Lesarten und beweist, dass sie nur dort abweichen, wo eine geeignete Person gefunden wurde und ein Kurator zu bestellen ist (`lesarten209_weichen_nur_ab`, `lesarten209_beispiel`).

## Befunde

* **§ 204: Sind weder die Eltern betraut noch ein Fall des § 207 gegeben, so hat das Gericht eine andere geeignete Person zu betrauen; ist keine zu finden, geht die Obsorge nach § 209 an den Kinder- und Jugendhilfeträger (`betrauung_eltern`, `betrauung_kraft_gesetzes`, `betrauung_andere_person`, `betrauung_kjht_nachrangig`).**
* **§ 205 Abs 1: Wünsche des Kindes und der Eltern sind beachtlich, soweit sie dem Wohl des Kindes entsprechen; der Wunsch des Zuwendenden nur im Fall des § 166 (`wunsch_gdw`, `wunsch_zuwendender_nur_im_fall_166`).**
* **§ 205 Abs 2: Schutzberechtigte und Personen, von denen keine förderliche Ausübung zu erwarten ist, dürfen nicht betraut werden (`darf_betraut_werden_gdw`, `schutzberechtigter_nie`).**
* **§ 206 Abs 1: Wer schuldhaft eine Mitteilung unterlässt, haftet für die Nachteile (`haftung_gdw`, `haftung_ohne_unterlassen_nie`); Abs 2: Die besonders geeignete Person kann nur bei Unzumutbarkeit ablehnen (`ablehnung_nur_bei_unzumutbarkeit`).**
* **§ 209: Der Kinder- und Jugendhilfeträger wird nur betraut, wenn keine geeigneten nahestehenden Personen zu finden sind; Gleiches gilt bei der Bestellung eines Kurators (`kjht_nur_nachrangig`, `kjht_wenn_keine_gefunden`).**

**Annahmen:** (1) Alle Wertungen sind Eingaben; „feststehend schlägt offen“. (2) `none` heißt bei den Option-Ergebnissen: Das Modell trifft keine Aussage. (3) Die Obsorge ist je nach Ausgang ganz oder teilweise übertragen; die Aufteilung ist nicht modelliert.

## Nicht modelliert

* § 204: die Auswahl der „anderen geeigneten Person“ im Einzelfall und die Beachtung des Kindeswohls; die Rangfolge nach § 178 (siehe `Obsorge`).
* § 205 Abs 1 Satz 1: die besondere Bedachtnahme auf das Kindeswohl (Wertung).
* § 206 Abs 1: der Umfang der Haftung in Geld; Verfahren der Mitteilung.
* § 209: Fachkenntnis als Maßstab der besonderen Eignung (RS0134069); das Verfahren der Bestellung eines Kurators und die Übertragung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 204, 205, 206, 209 ABGB, VfGH G223/2022, OGH RS0123509, RS0134069, RS0130763 | `betrauung_kjht_nachrangig`, `wunsch_zuwendender_nur_im_fall_166`, `darf_betraut_werden_gdw`, `ablehnung_nur_bei_unzumutbarkeit`, `lesarten209_weichen_nur_ab`

namespace AustrianLawLean.ABGB.ObsorgeAnderePerson

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Betrauung einer anderen Person (§ 204 und § 209 ABGB) -/

/-- Wer mit der Obsorge betraut wird. -/
inductive Betrauung where
  /-- Die Eltern sind betraut; keine andere Person nötig. -/
  | elternBetraut
  /-- Fall des § 207: Obsorge des Kinder- und Jugendhilfeträgers kraft Gesetzes. -/
  | kjhtKraftGesetzes
  /-- Eine andere geeignete Person (§ 204). -/
  | andereGeeignetePerson
  /-- Der Kinder- und Jugendhilfeträger durch Übertragung des Gerichts (§ 209). -/
  | kjhtDurchGericht
  deriving DecidableEq, Repr

/-- § 204, § 209: Wer mit der Obsorge betraut wird. `geeigneteGefunden`: Es lassen sich
Verwandte, nahe stehende oder besonders geeignete Personen finden (Wertung). Ergebnis `none`:
Das Modell weiß es nicht. -/
def betrauung (elternBetraut fall207 : Bool) (geeigneteGefunden : Wertung) : Option Betrauung :=
  match elternBetraut, fall207 with
  | true, true => none
  | true, false => some .elternBetraut
  | false, true => some .kjhtKraftGesetzes
  | false, false =>
      match geeigneteGefunden with
      | ja => some .andereGeeignetePerson
      | nein => some .kjhtDurchGericht
      | offen => none

theorem betrauung_eltern (g : Wertung) : betrauung true false g = some .elternBetraut := by
  simp [betrauung]

theorem betrauung_kraft_gesetzes (g : Wertung) : betrauung false true g = some .kjhtKraftGesetzes := by
  simp [betrauung]

theorem betrauung_andere_person : betrauung false false ja = some .andereGeeignetePerson := rfl

/-- RS0123509: Der Kinder- und Jugendhilfeträger folgt erst, wenn keine geeigneten Personen
zu finden sind. -/
theorem betrauung_kjht_nachrangig : betrauung false false nein = some .kjhtDurchGericht := rfl

theorem weder_noch_beide_keine_aussage (g : Wertung) : betrauung true true g = none := by
  simp [betrauung]

theorem betrauung_offen_keine_aussage : betrauung false false offen = none := rfl

/-- Lesarten von § 209 Satz 2: Der Kinder- und Jugendhilfeträger ist auch bei der Bestellung
eines Kurators nur nachrangig (Lesart 1) oder stets zuständig (Lesart 2). -/
inductive Lesart209 where
  | kuratorNachrangig
  | kuratorImmer
  deriving DecidableEq, Repr

/-- § 209: Muss das Gericht die Obsorge dem Kinder- und Jugendhilfeträger übertragen?
`gefunden`: Es lassen sich Verwandte, nahe stehende oder besonders geeignete Personen finden. -/
def uebertragungAnKjht (l : Lesart209) (kuratorZuBestellen : Bool) (gefunden : Wertung) : Wertung :=
  match l, kuratorZuBestellen with
  | .kuratorImmer, true => ja
  | _, _ => nicht gefunden

theorem kjht_wenn_keine_gefunden (l : Lesart209) (k : Bool) :
    uebertragungAnKjht l k nein = ja := by
  cases l <;> cases k <;> simp [uebertragungAnKjht, nicht]

/-- RS0123509: Ohne Kurator ist der Kinder- und Jugendhilfeträger nur nachrangig. -/
theorem kjht_nur_nachrangig (l : Lesart209) :
    uebertragungAnKjht l false ja = nein := by
  cases l <;> simp [uebertragungAnKjht, nicht]

theorem lesarten209_weichen_nur_ab (k : Bool) (g : Wertung)
    (hne : uebertragungAnKjht .kuratorNachrangig k g ≠ uebertragungAnKjht .kuratorImmer k g) :
    k = true ∧ g ≠ nein := by
  cases k <;> cases g <;> simp_all [uebertragungAnKjht, nicht]

theorem lesarten209_beispiel :
    uebertragungAnKjht .kuratorNachrangig true ja = nein ∧
    uebertragungAnKjht .kuratorImmer true ja = ja := by
  decide

/-! ## Auswahl (§ 205 ABGB) -/

/-- Von wem ein Wunsch stammt. -/
inductive Wunschgeber where
  | kind
  | eltern
  | zuwendender
  deriving DecidableEq, Repr

/-- § 205 Abs 1 Satz 2: Ist der Wunsch zu berücksichtigen? Er ist es, sofern er dem Wohl des
Kindes entspricht; der des Zuwendenden nur im Fall des § 166. -/
def wunschZuBeruecksichtigen (w : Wunschgeber) (fall166 : Bool) (entsprichtWohl : Wertung) :
    Wertung :=
  match w with
  | .kind => entsprichtWohl
  | .eltern => entsprichtWohl
  | .zuwendender => und (ofBool fall166) entsprichtWohl

theorem wunsch_gdw (w : Wunschgeber) (f : Bool) (e : Wertung) (h : w ≠ .zuwendender) :
    wunschZuBeruecksichtigen w f e = ja ↔ e = ja := by
  cases w <;> simp_all [wunschZuBeruecksichtigen]

theorem wunsch_zuwendender_nur_im_fall_166 (e : Wertung) :
    wunschZuBeruecksichtigen .zuwendender false e = nein := by
  cases e <;> simp [wunschZuBeruecksichtigen, und, ofBool]

theorem wunsch_zuwendender_im_fall_166 (e : Wertung) :
    wunschZuBeruecksichtigen .zuwendender true e = e := by
  cases e <;> simp [wunschZuBeruecksichtigen, und, ofBool]

/-- § 205 Abs 2: Darf die Person mit der Obsorge betraut werden? Nicht, wenn sie
schutzberechtigt ist (Z 1) oder wenn eine förderliche Ausübung nicht zu erwarten ist (Z 2). -/
def darfBetrautWerden (schutzberechtigt : Bool) (foerderlichNichtZuErwarten : Wertung) : Wertung :=
  und (ofBool (!schutzberechtigt)) (nicht foerderlichNichtZuErwarten)

theorem darf_betraut_werden_gdw (s : Bool) (w : Wertung) :
    darfBetrautWerden s w = ja ↔ s = false ∧ w = nein := by
  cases s <;> cases w <;> simp [darfBetrautWerden, und, nicht, ofBool]

theorem schutzberechtigter_nie (w : Wertung) : darfBetrautWerden true w = nein := by
  cases w <;> simp [darfBetrautWerden, und, nicht, ofBool]

/-- Steht die Ungeeignetheit fest, so darf die Person nicht betraut werden. -/
theorem ungeeignet_nie (s : Bool) : darfBetrautWerden s ja = nein := by
  cases s <;> simp [darfBetrautWerden, und, nicht, ofBool]

/-! ## Mitteilung und Ablehnung (§ 206 ABGB) -/

/-- § 206 Abs 1: Haftet die Person für die Nachteile? Wenn sie die Mitteilung der
Ungeeignetheit begründenden Umstände unterlassen hat und das schuldhaft ist. -/
def haftung (mitteilungUnterlassen : Bool) (schuldhaft : Wertung) : Wertung :=
  und (ofBool mitteilungUnterlassen) schuldhaft

theorem haftung_gdw (m : Bool) (s : Wertung) :
    haftung m s = ja ↔ m = true ∧ s = ja := by
  cases m <;> cases s <;> simp [haftung, und, ofBool]

theorem haftung_ohne_unterlassen_nie (s : Wertung) : haftung false s = nein := by
  cases s <;> simp [haftung, und, ofBool]

/-- § 206 Abs 2: Kann die Person die Betrauung ablehnen? Nur eine besonders geeignete Person
und nur bei Unzumutbarkeit; für andere Personen trifft der Wortlaut keine Aussage. -/
def ablehnungMoeglich (besondersGeeignet : Bool) (unzumutbar : Wertung) : Option Bool :=
  if besondersGeeignet then
    match unzumutbar with
    | ja => some true
    | nein => some false
    | offen => none
  else none

theorem ablehnung_nur_bei_unzumutbarkeit :
    ablehnungMoeglich true ja = some true ∧ ablehnungMoeglich true nein = some false := by
  decide

theorem ablehnung_nicht_besonders_geeignet_keine_aussage (u : Wertung) :
    ablehnungMoeglich false u = none := by
  simp [ablehnungMoeglich]

theorem ablehnung_offen_keine_aussage : ablehnungMoeglich true offen = none := rfl

/-! ## Beispiele -/

example : betrauung false false ja = some .andereGeeignetePerson := by decide
example : betrauung false false nein = some .kjhtDurchGericht := by decide
example : uebertragungAnKjht .kuratorNachrangig false nein = ja := by decide
example : uebertragungAnKjht .kuratorNachrangig false ja = nein := by decide
example : wunschZuBeruecksichtigen .kind false ja = ja := by decide
example : wunschZuBeruecksichtigen .zuwendender false ja = nein := by decide
example : darfBetrautWerden false nein = ja := by decide
example : darfBetrautWerden true nein = nein := by decide
example : darfBetrautWerden false offen = offen := by decide
example : haftung true nein = nein := by decide

end AustrianLawLean.ABGB.ObsorgeAnderePerson
