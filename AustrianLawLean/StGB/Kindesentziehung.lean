import AustrianLawLean.Grundlagen.Wertung

/-!
# Verbotene Adoptionsvermittlung, Kindesentziehung, Vereitelung behördlich angeordneter Erziehungshilfen (§§ 194, 195, 196 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 194 (`NOR40152321`), § 195 (`NOR40173694`), § 196 (`NOR40194047`).

Zitate:
* **§ 194 StGB:** „Wer […] bewirkt, dass eine zustimmungsberechtigte Person gegen Gewährung eines Vorteils für sich oder einen Dritten der Adoption einer minderjährigen Person durch eine andere Person zustimmt, oder […] sonst als Vermittler die Zustimmung einer zustimmungsberechtigten Person zur Adoption einer minderjährigen Person entgegen Art. 4 des Haager Übereinkommens über den Schutz von Kindern und die Zusammenarbeit auf dem Gebiet der internationalen Adoption, BGBl. III 145/1999, herbeiführt, […] ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Handelt der Täter, um sich oder einem Dritten einen Vermögensvorteil zu verschaffen, so ist er mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Annehmende und Wahlkinder, zwischen denen die Adoption vermittelt wird, sind nicht als Beteiligte (§ 12 StGB) zu bestrafen.“
* **§ 195 StGB:** „Wer eine Person unter sechzehn Jahren dem Erziehungsberechtigten entzieht, sie vor ihm verborgen hält, sie verleitet, sich ihm zu entziehen oder sich vor ihm verborgen zu halten, oder ihr dazu Hilfe leistet, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Wer die Tat in Beziehung auf eine unmündige Person begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Der Täter ist nur mit Ermächtigung des Erziehungsberechtigten zu verfolgen. Entzieht er diesem eine Person, die das vierzehnte Lebensjahr vollendet hat, so bedarf die Verfolgung überdies der Ermächtigung des Jugendwohlfahrtsträgers. […] Der Täter ist nicht zu bestrafen, wenn er Grund zur Annahme hatte, daß ohne sein Handeln das körperliche oder seelische Wohl der Person unter sechzehn Jahren ernstlich gefährdet wäre, und er - soweit erforderlich - deren Aufenthalt dem Erziehungsberechtigten, dem Jugendwohlfahrtsträger oder einer Sicherheitsbehörde ohne unnötigen Aufschub bekanntgegeben hat. […] Eine Person unter sechzehn Jahren, die einen anderen dazu verleitet, sie dem Erziehungsberechtigten zu entziehen oder ihr Hilfe zu leisten, sich selbst dem Erziehungsberechtigten zu entziehen, ist nicht zu bestrafen.“
* **§ 196 StGB:** „Wer eine minderjährige Person einer behördlich angeordneten Erziehungshilfe entzieht, sie verleitet, sich einer solchen zu entziehen, oder ihr dazu Hilfe leistet, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. […] Der Täter ist nur mit Ermächtigung der Behörde zu verfolgen, die über die Fortsetzung der Erziehungshilfe zu entscheiden hat. […] § 195 Abs. 5 gilt entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt je Paragraph an, ob der Tatbestand erfüllt ist, welche Strafdrohung gilt, ob ein Strafausschluss eingreift und ob die
Verfolgung nach den Ermächtigungsregeln zulässig ist. „Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“; fehlende
Angaben (Wertungen) führen zu `offen`. Das Modul legt keinen allgemeinen Baustein an; `Rahmen` und `Ergebnis` sind lokal und schmal
(später ersetzbar durch den Baustein `Strafrahmen` des Allgemeinen Teils, Paket 1).

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 194 (1 Treffer), § 195 (16 Treffer; zehn gespeichert und gelesen, die
übrigen sechs nicht gelesen), § 196 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 195, OGH **RS0095066** (`ECLI:AT:OGH0002:1992:RS0095066`, 12Os94/92 (12Os95/92); 1992-10-22): »Das im § 195 Abs 1 StGB vorausgesetzte Schutzverhältnis endet erst, sobald sich die minderjährige Person von ihren Erziehungsberechtigten vollständig gelöst hat.« Das ist eine Auslegung der Tathandlung („entzieht“, „verborgen hält“): Solange sich die minderjährige Person nicht vollständig gelöst hat, besteht das Schutzverhältnis. Das Modell führt sie als Wertung `tathandlung`.
* § 195, OGH **RS0095033** (`ECLI:AT:OGH0002:1987:RS0095033`, 10Os42/87; 1987-05-05): »Auch durch die nur einige Tage dauernde Abwesenheit eines Kindes aus dem Elternhaus ohne Verlassen des Wohnorts kann der durch § 195 StGB geschützte Kontakt zwischen ihm und dem Erziehungsberechtigten entscheidend unterbrochen werden.« Auslegung der Tathandlung: Auch eine kurze Abwesenheit kann den Kontakt entscheidend unterbrechen. Das Modell entscheidet das nicht (Wertung `tathandlung`).
* § 195, OGH **RS0047738** (`ECLI:AT:OGH0002:1976:RS0047738`, 1Ob509/76; 11Os88/77; 12Os149/78; 12Os40/79; 1979-09-27): »Die Bestimmung des § 195 StGB hat nicht so sehr den Schutz der Erziehungsgewalt, sondern den Schutz des Minderjährigen im Auge, von einem Entzug der Erziehungsgewalt kann dann nicht gesprochen werden, wenn der Erziehungsberechtigte über den Aufenthaltsort des Kindes unterrichtet und in der Lage ist, mit dem Kind Kontakt aufzunehmen.« Auslegung: Schutzgut ist (auch) der Minderjährige; kein Entzug, wenn der Erziehungsberechtigte unterrichtet und kontaktfähig ist. Spannung zu RS0095033 (siehe unten); Wertung `tathandlung`.
* § 195, OGH **RS0095038** (`ECLI:AT:OGH0002:1987:RS0095038`, 10Os42/87; 1987-05-05): »Zur Verwirklichung des letzten Deliktsfalles des § 195 Abs 1 StGB ist eine auf eigenem Antrieb des Minderjährigen beruhende Rückkehrunwilligkeit seinerseits vorauszusetzen; jede kausal wirksame Hilfeleistung dazu, daß er sich der Erziehungsmacht des Berechtigten so entzieht oder sich vor jenem so verborgen hält, wie dies tatsächlich geschieht, erfüllt den Tatbestand.« Auslegung des Falls der Hilfeleistung (Abs 1): kausale Hilfe zum Entziehen oder Verborgenhalten genügt, wenn die Rückkehrunwilligkeit auf eigenem Antrieb beruht. Wertung `tathandlung`.
* § 195, OGH **RS0095080** (`ECLI:AT:OGH0002:1978:RS0095080`, 10Os191/77; 12Os149/78; 13Os92/80; 12Os170/84; 1985-02-28): »Vertiefung oder Verlängerung des rechtswidrigen Zustands der Aufhebung der Macht des Erziehungsberechtigten reicht aus.« Auslegung (Abs 1): Auch die Vertiefung oder Verlängerung des rechtswidrigen Zustands genügt. Wertung `tathandlung`.
* § 195, OGH **RS0095076** (`ECLI:AT:OGH0002:1985:RS0095076`, 12Os170/84; 1985-02-28): »Dieser Tatbestand ist nicht nur dann erfüllt, wenn die minderjährige Person erst über Einwirken des Täters den Erziehungsberechtigten oder den von diesem mit der Erziehung Beauftragten verläßt, sondern auch dann, wenn der Täter es dem Erziehungsberechtigten sonst unmöglich macht, die Erziehungsrechte über die minderjährige Person auszuüben, indem er dieser etwa (nicht bloß vorübergehend) Unterkunft gewährt.« Auslegung (Abs 1): Auch wer dem Minderjährigen nicht bloß vorübergehend Unterkunft gewährt und es dem Erziehungsberechtigten so unmöglich macht, die Erziehungsrechte auszuüben, erfüllt den Tatbestand. Wertung `tathandlung`.
* § 195, OGH **RS0095068** (`ECLI:AT:OGH0002:1981:RS0095068`, 10Os187/80; 1981-05-05): »Schon das Bestärken einer minderjährigen Person in ihrem Vorhaben, nicht mehr in die Macht der Erziehungsberechtigten zurückzukehren, ist tatbildlich und nur dann nicht dem § 195 Abs 1 StGB zu unterstellen, wenn im Zeitpunkt des Handelns die Muntgewalt faktisch wirklich beendet war.« Auslegung (Abs 1): Schon das Bestärken im Vorhaben genügt, solange die Muntgewalt nicht faktisch beendet war. Wertung `tathandlung`.
* § 195, OGH **RS0089463** (`ECLI:AT:OGH0002:1980:RS0089463`, 13Os92/80; 1980-08-28): »Die Rechtswidrigkeit des Verbergens eines gegen den Willen der Erziehungsberechtigten aus denen Muntgewalt entwichenen Minderjährigen ist für jedermann (auch für einen gerade noch Jugendlichen) leicht erkennbar.« Zur Erkennbarkeit der Rechtswidrigkeit; das Modell prüft keine Schuldfragen (nicht modelliert).
* § 195, OGH **RS0048132** (`ECLI:AT:OGH0002:1980:RS0048132`, 9Os7/80; 13Os140/05w; 2006-02-15): »Jeder Erziehungsberechtigte ist für sich allein zur Stellung des Antrags auf Strafverfolgung gemäß dem § 195 Abs 4 StGB legitimiert.« Verfahrensrecht (Antragslegitimation; die Absatzzahl „Abs 4“ im Rechtssatz entspricht dem früheren Aufbau, heute regelt Abs 3 die Ermächtigung). Das Modell führt die Ermächtigung als Tatsache (Pflichtfelder von `verfolgbar195`); wer sie erteilen darf, ist nicht modelliert.
* § 195, OGH **RL0000191** (`ECLI:AT:OLG0459:2017:RL0000191`, 7Bs182/17i; 2017-12-14): »Auch wenn es sich beim Verborgenhalten eines Kindes nach § 195 Abs 1 StGB um ein Dauerdelikt handelt, muss vor Einbringung eines weiteren "neuen" Strafantrags eine sich auf diese "neue" Tat beziehende Ermächtigung erteilt werden.« OLG-Rechtssatz (kein OGH): Bei einem Dauerdelikt ist für jeden neuen Strafantrag eine neue Ermächtigung nötig. Verfahrensrecht, nicht modelliert.
* § 196, OGH **RS0095088** (`ECLI:AT:OGH0002:1987:RS0095088`, 14Os104/87; 1987-08-12): »Mag auch eine Hilfeleistung zur Selbstentziehung einer minderjährigen Person im Hinblick darauf, daß die Entziehung aus einer Erziehungsmaßnahme solange währt, bis der Zweck der Erziehungsmaßnahme vereitelt ist, auch durch Unterkunftsgewährung nach einer Entweichung der minderjährigen Person begangen werden können, so hat doch für den Fall, daß sich die entwichene (minderjährige) Person aus eigenem Entschluß zu einem Dritten begeben hat und ohne psychische Beeinflussung durch ihn nicht rückkehrwillig ist, sich vielmehr nur auf der Straße herumtreiben würde (und unter keinen Umständen in das Erziehungsheim zurückgekehrt wäre), dieser nicht aktiv zur Schaffung oder Aufrechterhaltung des rechtswidrigen Zustandes beigetragen.« Auslegung der Hilfeleistung (Abs 1): Wer einer Entwichenen, die aus eigenem Entschluss und ohne Beeinflussung nicht rückkehrwillig ist, bloß Unterkunft gibt, trägt nicht aktiv zur Aufrechterhaltung des rechtswidrigen Zustands bei. Wertung `tathandlung196`.
* § 196, OGH **RS0006253** (`ECLI:AT:OGH0002:1984:RS0006253`, 1Ob786/83; 1984-01-25): »Im Verfahren vor dem Pflegschaftsgericht, in dem über den Verfolgungsantrag der Behörde nach § 196 Abs 2 StGB (Vereitelung behördlich angeordneter Erziehungsmaßnahmen) befunden wird, steht dem strafgerichtlich zu Verfolgenden keine Parteistellung zu.« Pflegschaftsverfahren (Parteistellung); nicht modelliert.
* Gelesen und gestrichen: § 194, RS0022977 (Ersatz von Detektivkosten bei Ehegattenüberwachung; kein Bezug zu § 194 StGB).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen und Spannungen unter den Rechtssätzen:**
* RS0095033 (kurze Abwesenheit kann den Kontakt entscheidend unterbrechen) und RS0047738 (kein Entzug, wenn der Erziehungsberechtigte über den
  Aufenthalt unterrichtet und kontaktfähig ist) betonen unterschiedliche Gesichtspunkte; wie sie zusammenspielen, bleibt der Wertung des Aufrufers überlassen.
* § 195 Abs 3 Satz 2 spricht nur vom Entziehen („Entzieht er diesem eine Person, die das vierzehnte Lebensjahr vollendet hat“). Ob auch die
  übrigen Tathandlungen (Verborgenhalten, Verleiten, Hilfeleistung) die zusätzliche Ermächtigung erfordern, sagt der Wortlaut nicht; das Modell folgt dem
  Wortlaut (verfolgbar195, Satz 2 nur bei Tat195.entziehen).
* § 194 Abs 3 nimmt Annehmende und Wahlkinder nur „als Beteiligte (§ 12 StGB)“ aus. Als unmittelbare Täter bleiben sie nach dem Wortlaut erfasst.
* § 194 Abs 1 Z 1 verlangt, dass eine „zustimmungsberechtigte Person gegen Gewährung eines Vorteils … der Adoption … zustimmt“; ob jeder Vorteil
  genügt oder ein Vermögensvorteil, unterscheidet erst Abs 2 (Absicht, einen Vermögensvorteil zu verschaffen).

## Befunde

* **Alterstufen bei Kindesentziehung (`beispiele195`):** Unter 16 Jahren gilt Abs 1 (12 Monate oder 720 Tagessätze), unter 14 Jahren (unmündig) Abs 2 (36 Monate);
  mit 16 Jahren ist der Tatbestand nicht mehr erfüllt, mit 14 Jahren gilt Abs 1 (Grenzfälle beidseitig).
* **Zusätzliche Ermächtigung ab 14 (`ermaechtigung_ab_14`):** Beim Entziehen einer Person ab 14 Jahren genügt die Ermächtigung des Erziehungsberechtigten allein nicht; unter 14 Jahren genügt sie.
* **Strafausschlüsse (`ausschluesse195`):** Abs 4 (Grund zur Annahme einer ernstlichen Gefährdung und Bekanntgabe) und Abs 5 (die Person unter 16 selbst) führen zu „nicht zu bestrafen“,
  auch bei offenem Tatbestand (feststehend schlägt offen).
* **Adoptionsvermittlung (`beispiele194`):** Grundrahmen 24 Monate, bei Absicht eines Vermögensvorteils 36 Monate; Annehmende und Wahlkinder sind als Beteiligte nicht zu bestrafen, als
  unmittelbare Täter schon.

**Annahmen:**
* Alle unbestimmten Begriffe (Tathandlungen, Vorteil, Vorsatz, Grund zur Annahme, Bekanntgabe ohne unnötigen Aufschub) sind Wertungen mit der Voreinstellung `offen`.
  Das Alter ist eine Tatsache in vollendeten Lebensjahren (unmündig: unter 14, § 1 JGG, vgl. `JGG.Strafmuendigkeit`; minderjährig: unter 18).
* Vorsatz: § 7 Abs 1 StGB (nur vorsätzliches Handeln ist strafbar, wenn das Gesetz nichts anderes bestimmt).

## Nicht modelliert

* Wer „Erziehungsberechtigter“ ist, der Jugendwohlfahrtsträger (heute Kinder- und Jugendhilfeträger) und das Verfahren der Ermächtigung (Form, Frist, Dauerdelikt).
* Der Haager Adoptionsübereinkommen-Verweis in § 194 Abs 1 Z 2 (Art 4 des Übereinkommens) wird als Wertung geführt, nicht ausgewertet.
* Schuld im Einzelnen, Konkurrenz, Verjährung, Tagessatzhöhe (§ 19 StGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 194, 195, 196 StGB (Verletzung der Unterhaltspflicht, Entziehung, Ermächtigung, Strafausschluss), OGH RS0095066, RS0095033, RS0047738, RS0095038, RS0095080, RS0095076, RS0095068, RS0089463 | `entscheide_feststehend`, `beispiele195`, `ausschluesse195`, `ermaechtigung_ab_14`

namespace AustrianLawLean.StGB.Kindesentziehung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen (`none`: keine Geldstrafe). -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis einer Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt. -/
  | keinTatbestand
  /-- Ein Strafausschluss greift ein: der Täter ist nicht zu bestrafen (gleich, ob der Tatbestand erfüllt wäre). -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; die Qualifikation ist offen, mindestens gilt der Grundrahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Strafausschluss ja: nicht zu bestrafen; Tatbestand ja und Ausschluss nein: die Strafe; sonst offen. -/
def entscheide (tatbestand ausschluss : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand, ausschluss with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => strafe
  | _, _ => .offen

/-- Antwort auf „strafbar?“ als Wertung: `ja` bei jeder Strafbarkeit (auch mit offenem Rahmen), `nein` bei keinem Tatbestand und Ausschluss, sonst `offen`. -/
def strafbarW : Ergebnis → Wertung
  | .strafbar _ => ja
  | .strafbarRahmenOffen _ => ja
  | .offen => offen
  | .keinTatbestand => nein
  | .nichtZuBestrafen => nein

/-- **Satz (feststehend schlägt offen):** Ein Strafausschluss gilt auch bei offenem Tatbestand, ein fehlender Tatbestand auch bei offenem Ausschluss. -/
theorem entscheide_feststehend (s : Ergebnis) :
    entscheide offen ja s = .nichtZuBestrafen ∧ entscheide nein offen s = .keinTatbestand ∧ entscheide ja offen s = .offen := by
  simp [entscheide]

/-! ## § 194: Verbotene Adoptionsvermittlung -/

/-- Rolle des Täters bei der Tat (§ 12 StGB: unmittelbarer Täter oder Beteiligter). -/
inductive Rolle where
  /-- Unmittelbarer Täter. -/
  | unmittelbar
  /-- Beteiligter nach § 12 (Bestimmung oder sonstiger Beitrag). -/
  | beteiligt
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 194. -/
structure Sachverhalt194 where
  /-- Der Täter bewirkt, dass eine zustimmungsberechtigte Person gegen Gewährung eines Vorteils der Adoption einer minderjährigen Person zustimmt (Abs 1 Z 1; Wertung). -/
  zustimmungGegenVorteil : Wertung := .offen
  /-- Der Täter führt als Vermittler die Zustimmung entgegen Art 4 des Haager Adoptionsübereinkommens herbei (Abs 1 Z 2; Wertung). -/
  vermittlerEntgegenHaager : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Der Täter handelt, um sich oder einem Dritten einen Vermögensvorteil zu verschaffen (Abs 2; Wertung). -/
  vermoegensvorteilAbsicht : Wertung := .offen
  /-- Rolle des Täters (Abs 3: Beteiligte). -/
  rolle : Rolle
  /-- Der Täter gehört zu den Annehmenden oder Wahlkindern, zwischen denen die Adoption vermittelt wird (Abs 3). -/
  annehmenderOderWahlkind : Bool
  deriving Repr

/-- Tatbestand des Abs 1: Z 1 oder Z 2, mit Vorsatz.
    @key p194/abs1/satz1
    @key p194/abs1/z1
    @key p194/abs1/z2 -/
def tatbestand194 (s : Sachverhalt194) : Wertung :=
  und (oder s.zustimmungGegenVorteil s.vermittlerEntgegenHaager) s.vorsatz

/-- Der Strafrahmen: Freiheitsstrafe bis zu zwei Jahren (Abs 1 Schlussteil); mit Absicht eines Vermögensvorteils bis zu drei Jahren (Abs 2); ist die Absicht offen, gilt mindestens der Grundrahmen.
    @key p194/abs1/s1
    @key p194/abs2 -/
def strafe194 (s : Sachverhalt194) : Ergebnis :=
  match s.vermoegensvorteilAbsicht with
  | ja => .strafbar ⟨36, none⟩
  | nein => .strafbar ⟨24, none⟩
  | offen => .strafbarRahmenOffen ⟨24, none⟩

/-- Strafausschluss des Abs 3: Annehmende und Wahlkinder sind „nicht als Beteiligte (§ 12 StGB) zu bestrafen“; als unmittelbare Täter nicht ausgenommen.
    @key p194/abs3 -/
def ausschluss194 (s : Sachverhalt194) : Wertung :=
  ofBool (s.rolle == .beteiligt && s.annehmenderOderWahlkind)

/-- Prüfung von § 194.
    @key p194/abs1/s1 -/
def beurteile194 (s : Sachverhalt194) : Ergebnis :=
  entscheide (tatbestand194 s) (ausschluss194 s) (strafe194 s)

/-- Ein Sachverhalt, in dem alles erfüllt ist, ohne Vermögensvorteil (Beispiel). -/
def voll194 : Sachverhalt194 :=
  { zustimmungGegenVorteil := .ja, vermittlerEntgegenHaager := .nein, vorsatz := .ja, vermoegensvorteilAbsicht := .nein,
    rolle := .unmittelbar, annehmenderOderWahlkind := false }

/-- Befund (§ 194): Z 1 oder Z 2 genügen; Grundrahmen 24 Monate, mit Vermögensvorteil 36 Monate; Annehmende als Beteiligte nicht zu bestrafen, als unmittelbare Täter schon;
    ohne Vorsatz kein Tatbestand; offene Absicht lässt den Rahmen offen. -/
theorem beispiele194 :
    beurteile194 voll194 = .strafbar ⟨24, none⟩ ∧
    beurteile194 { voll194 with zustimmungGegenVorteil := .nein, vermittlerEntgegenHaager := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile194 { voll194 with zustimmungGegenVorteil := .nein } = .keinTatbestand ∧
    beurteile194 { voll194 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile194 { voll194 with vermoegensvorteilAbsicht := .ja } = .strafbar ⟨36, none⟩ ∧
    beurteile194 { voll194 with vermoegensvorteilAbsicht := .offen } = .strafbarRahmenOffen ⟨24, none⟩ ∧
    beurteile194 { voll194 with rolle := .beteiligt, annehmenderOderWahlkind := true } = .nichtZuBestrafen ∧
    beurteile194 { voll194 with rolle := .unmittelbar, annehmenderOderWahlkind := true } = .strafbar ⟨24, none⟩ ∧
    beurteile194 { voll194 with rolle := .beteiligt, annehmenderOderWahlkind := false } = .strafbar ⟨24, none⟩ ∧
    beurteile194 { voll194 with vorsatz := .offen } = .offen ∧
    beurteile194 { voll194 with vorsatz := .offen, rolle := .beteiligt, annehmenderOderWahlkind := true } = .nichtZuBestrafen := by
  decide

/-! ## § 195: Kindesentziehung -/

/-- Welche Tathandlung des Abs 1 vorliegt (für die Ermächtigung nach Abs 3 Satz 2). -/
inductive Tat195 where
  /-- Entziehen. -/
  | entziehen
  /-- Verborgenhalten. -/
  | verborgenHalten
  /-- Verleiten, sich zu entziehen oder zu verbergen. -/
  | verleiten
  /-- Hilfeleistung dazu. -/
  | hilfe
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 195. -/
structure Sachverhalt195 where
  /-- Alter der Person in vollendeten Lebensjahren. -/
  alter : Nat
  /-- Die Art der Tathandlung. -/
  art : Tat195
  /-- Die Tathandlung ist verwirklicht (Entziehen, Verborgenhalten, Verleiten oder Hilfe; Wertung nach den Rechtssätzen oben). -/
  tathandlung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Der Täter hatte Grund zur Annahme, dass ohne sein Handeln das körperliche oder seelische Wohl der Person unter sechzehn Jahren ernstlich gefährdet wäre (Abs 4; Wertung). -/
  grundZurAnnahmeGefaehrdung : Wertung := .offen
  /-- Der Täter hat, soweit erforderlich, den Aufenthalt ohne unnötigen Aufschub bekanntgegeben (Abs 4; Wertung). -/
  aufenthaltBekanntgegeben : Wertung := .offen
  /-- Der Täter ist die Person unter sechzehn Jahren selbst, die einen anderen verleitet oder sich Hilfe leisten lässt (Abs 5). -/
  taeterIstDiePersonSelbst : Bool
  deriving Repr

/-- Unmündig: noch nicht vierzehn Jahre alt (§ 1 JGG; vgl. Abs 3 Satz 2 „das vierzehnte Lebensjahr vollendet“). -/
def unmuendig (alter : Nat) : Bool := decide (alter < 14)

/-- Tatbestand des Abs 1: Person unter sechzehn, Tathandlung, Vorsatz.
    @key p195/abs1 -/
def tatbestand195 (s : Sachverhalt195) : Wertung :=
  und (und (ofBool (decide (s.alter < 16))) s.tathandlung) s.vorsatz

/-- Strafrahmen: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen (Abs 1); in Beziehung auf eine unmündige Person bis zu drei Jahren (Abs 2).
    @key p195/abs2 -/
def strafe195 (s : Sachverhalt195) : Ergebnis :=
  if unmuendig s.alter then .strafbar ⟨36, none⟩ else .strafbar ⟨12, some 720⟩

/-- Strafausschlüsse: Abs 4 (Grund zur Annahme einer ernstlichen Gefährdung und Bekanntgabe; beide Merkmale müssen erfüllt sein) und Abs 5 (die Person unter sechzehn selbst).
    @key p195/abs4
    @key p195/abs5 -/
def ausschluss195 (s : Sachverhalt195) : Wertung :=
  oder (und s.grundZurAnnahmeGefaehrdung s.aufenthaltBekanntgegeben) (ofBool s.taeterIstDiePersonSelbst)

/-- Prüfung von § 195.
    @key p195/abs1 -/
def beurteile195 (s : Sachverhalt195) : Ergebnis :=
  entscheide (tatbestand195 s) (ausschluss195 s) (strafe195 s)

/-- Verfolgbarkeit nach Abs 3: nur mit Ermächtigung des Erziehungsberechtigten (Satz 1); beim Entziehen einer Person, die das vierzehnte Lebensjahr vollendet hat, überdies mit Ermächtigung des Jugendwohlfahrtsträgers (Satz 2, Wortlaut).
    @key p195/abs3/satz1
    @key p195/abs3/satz2 -/
def verfolgbar195 (s : Sachverhalt195) (ermaechtigtErziehungsberechtigter ermaechtigtJugendwohlfahrtstraeger : Bool) : Wertung :=
  if ermaechtigtErziehungsberechtigter && (!(s.art == .entziehen && 14 ≤ s.alter) || ermaechtigtJugendwohlfahrtstraeger) then
    strafbarW (beurteile195 s)
  else nein

/-- Ein Sachverhalt, in dem alles erfüllt ist (Beispiel): dreizehnjährig, Entziehen. -/
def voll195 : Sachverhalt195 :=
  { alter := 13, art := .entziehen, tathandlung := .ja, vorsatz := .ja, grundZurAnnahmeGefaehrdung := .nein,
    aufenthaltBekanntgegeben := .nein, taeterIstDiePersonSelbst := false }

/-- Befund (§ 195, Altersstufen): unter 14 36 Monate, 14 und 15 Jahre ein Jahr oder 720 Tagessätze, ab 16 kein Tatbestand; Grenzfälle beidseitig. -/
theorem beispiele195 :
    beurteile195 voll195 = .strafbar ⟨36, none⟩ ∧
    beurteile195 { voll195 with alter := 0 } = .strafbar ⟨36, none⟩ ∧
    beurteile195 { voll195 with alter := 14 } = .strafbar ⟨12, some 720⟩ ∧
    beurteile195 { voll195 with alter := 15 } = .strafbar ⟨12, some 720⟩ ∧
    beurteile195 { voll195 with alter := 16 } = .keinTatbestand ∧
    beurteile195 { voll195 with tathandlung := .nein } = .keinTatbestand ∧
    beurteile195 { voll195 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile195 { voll195 with tathandlung := .offen } = .offen ∧
    beurteile195 { voll195 with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 195 Abs 4 und 5): Der Strafausschluss braucht beide Merkmale des Abs 4; Abs 5 genügt allein; beides gilt auch bei offenem Tatbestand. -/
theorem ausschluesse195 :
    beurteile195 { voll195 with grundZurAnnahmeGefaehrdung := .ja, aufenthaltBekanntgegeben := .ja } = .nichtZuBestrafen ∧
    beurteile195 { voll195 with grundZurAnnahmeGefaehrdung := .ja, aufenthaltBekanntgegeben := .nein } = .strafbar ⟨36, none⟩ ∧
    beurteile195 { voll195 with grundZurAnnahmeGefaehrdung := .nein, aufenthaltBekanntgegeben := .ja } = .strafbar ⟨36, none⟩ ∧
    beurteile195 { voll195 with grundZurAnnahmeGefaehrdung := .ja, aufenthaltBekanntgegeben := .offen } = .offen ∧
    beurteile195 { voll195 with taeterIstDiePersonSelbst := true } = .nichtZuBestrafen ∧
    beurteile195 { voll195 with taeterIstDiePersonSelbst := true, vorsatz := .offen } = .nichtZuBestrafen ∧
    beurteile195 { voll195 with taeterIstDiePersonSelbst := true, tathandlung := .nein } = .keinTatbestand := by
  decide

/-- **Satz (Abs 3):** Ohne Ermächtigung des Erziehungsberechtigten ist die Tat nie verfolgbar; beim Entziehen einer Person ab vierzehn Jahren braucht es überdies die Ermächtigung
    des Jugendwohlfahrtsträgers, unter vierzehn Jahren nicht. -/
theorem ermaechtigung_ab_14 :
    verfolgbar195 voll195 false true = nein ∧
    verfolgbar195 voll195 true false = ja ∧
    verfolgbar195 { voll195 with alter := 13 } true false = ja ∧
    verfolgbar195 { voll195 with alter := 14 } true false = nein ∧
    verfolgbar195 { voll195 with alter := 14 } true true = ja ∧
    verfolgbar195 { voll195 with alter := 14 } false true = nein ∧
    verfolgbar195 { voll195 with alter := 15, art := .verborgenHalten } true false = ja ∧
    verfolgbar195 { voll195 with alter := 15, vorsatz := .offen } true true = offen := by
  decide

/-! ## § 196: Vereitelung behördlich angeordneter Erziehungshilfen -/

/-- Sachverhalt zu § 196. -/
structure Sachverhalt196 where
  /-- Alter der Person in vollendeten Lebensjahren. -/
  alter : Nat
  /-- Die Person wird einer behördlich angeordneten Erziehungshilfe entzogen, verleitet, sich zu entziehen, oder erhält dazu Hilfe (Abs 1; Wertung nach RS0095088). -/
  tathandlung196 : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Der Täter ist die minderjährige Person selbst (Abs 3 mit § 195 Abs 5). -/
  taeterIstDiePersonSelbst : Bool
  deriving Repr

/-- Tatbestand des Abs 1: minderjährige Person (unter achtzehn), Tathandlung, Vorsatz.
    @key p196/abs1 -/
def tatbestand196 (s : Sachverhalt196) : Wertung :=
  und (und (ofBool (decide (s.alter < 18))) s.tathandlung196) s.vorsatz

/-- Strafausschluss: § 195 Abs 5 gilt entsprechend (Abs 3).
    @key p196/abs3 -/
def ausschluss196 (s : Sachverhalt196) : Wertung := ofBool s.taeterIstDiePersonSelbst

/-- Prüfung von § 196: Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen.
    @key p196/abs1 -/
def beurteile196 (s : Sachverhalt196) : Ergebnis :=
  entscheide (tatbestand196 s) (ausschluss196 s) (.strafbar ⟨6, some 360⟩)

/-- Verfolgbarkeit nach Abs 2: nur mit Ermächtigung der Behörde, die über die Fortsetzung der Erziehungshilfe zu entscheiden hat.
    @key p196/abs2 -/
def verfolgbar196 (s : Sachverhalt196) (ermaechtigtBehoerde : Bool) : Wertung :=
  if ermaechtigtBehoerde then strafbarW (beurteile196 s) else nein

/-- Ein Sachverhalt, in dem alles erfüllt ist (Beispiel). -/
def voll196 : Sachverhalt196 :=
  { alter := 17, tathandlung196 := .ja, vorsatz := .ja, taeterIstDiePersonSelbst := false }

/-- Befund (§ 196): sechs Monate oder 360 Tagessätze; mit achtzehn Jahren ist die Person nicht mehr minderjährig (Grenzfall); die Person selbst ist nicht zu bestrafen;
    die Verfolgung braucht die Ermächtigung. -/
theorem beispiele196 :
    beurteile196 voll196 = .strafbar ⟨6, some 360⟩ ∧
    beurteile196 { voll196 with alter := 18 } = .keinTatbestand ∧
    beurteile196 { voll196 with alter := 0 } = .strafbar ⟨6, some 360⟩ ∧
    beurteile196 { voll196 with tathandlung196 := .nein } = .keinTatbestand ∧
    beurteile196 { voll196 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile196 { voll196 with tathandlung196 := .offen } = .offen ∧
    beurteile196 { voll196 with taeterIstDiePersonSelbst := true } = .nichtZuBestrafen ∧
    verfolgbar196 voll196 true = ja ∧
    verfolgbar196 voll196 false = nein ∧
    verfolgbar196 { voll196 with vorsatz := .offen } true = offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`): jede Form der Strafbarkeit ist `ja`, fehlender Tatbestand und Strafausschluss sind `nein`, offen bleibt offen. -/
theorem strafbarW_ausgaenge :
    strafbarW (.keinTatbestand) = nein ∧
    strafbarW (.nichtZuBestrafen) = nein ∧
    strafbarW (.strafbar ⟨12, none⟩) = ja ∧
    strafbarW (.strafbarRahmenOffen ⟨12, none⟩) = ja ∧
    strafbarW .offen = offen := by
  decide

end AustrianLawLean.StGB.Kindesentziehung
