import AustrianLawLean.Grundlagen.Wertung

/-!
# Kreditgeschäfte von Ehegatten, Interzession und Mäßigungsrecht (§§ 25a bis 25d KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 25a (`NOR12039275`), § 25b (`NOR12039276`), § 25c (`NOR12039277`), § 25d (`NOR12039278`).

Zitate:
* **§ 25a KSchG:** „Unternehmer, deren Unternehmensgegenstand die Gewährung oder die Vermittlung von Krediten ist, haben Ehegatten, die als Verbraucher gemeinsam einen Kredit aufnehmen, mag auch einer die Haftung nur als Bürge eingehen, oder einem Ehegatten, der als Verbraucher die Haftung für eine bestehende Kreditverbindlichkeit des anderen übernimmt,
  durch die Übergabe einer gesonderten Urkunde darüber zu belehren, 1. daß, falls die Ehegatten solidarisch haften, von jedem der Schuldner in beliebiger Reihenfolge der volle Schuldbetrag verlangt werden kann, ohne Rücksicht darauf, wem von ihnen die Kreditsumme zugekommen ist, 2. daß die Haftung auch bei Auflösung der Ehe aufrecht bleibt sowie 3. daß nur das Gericht
  im Fall der Scheidung die Haftung eines der Ehegatten gemäß § 98 Ehegesetz auf eine Ausfallsbürgschaft beschränken kann, was binnen eines Jahres nach Eintritt der Rechtskraft der Scheidung beantragt werden müßte.“
* **§ 25b Abs 1 KSchG:** „Ist ein Verbraucher Solidarschuldner eines von einem in § 25a genannten Unternehmer gewährten Kredites, so hat der Gläubiger jede Mahnung und sonstige Erklärung wegen einer Säumigkeit eines anderen Solidarschuldners auch dem Verbraucher zuzustellen.“
* **§ 25b Abs 2 KSchG:** „Ist ein Verbraucher Bürge oder Garant eines von einem in § 25a genannten Unternehmer gewährten Kredites und wird der Hauptschuldner säumig, so hat der Gläubiger den Verbraucher davon in angemessener Frist zu verständigen. Unterläßt er dies, so haftet ihm der Verbraucher nicht für die Zinsen und Kosten, die ab der Kenntnis des Gläubigers von der Säumigkeit des
  Hauptschuldners bis zu einem Verzug des Verbrauchers selbst entstehen.“
* **§ 25c KSchG:** „Tritt ein Verbraucher einer Verbindlichkeit als Mitschuldner, Bürge oder Garant bei (Interzession), so hat ihn der Gläubiger auf die wirtschaftliche Lage des Schuldners hinzuweisen, wenn er erkennt oder erkennen muß, daß der Schuldner seine Verbindlichkeit voraussichtlich nicht oder nicht vollständig erfüllen wird. Unterläßt der Unternehmer diese Information,
  so haftet der Interzedent nur dann, wenn er seine Verpflichtung trotz einer solchen Information übernommen hätte.“
* **§ 25d Abs 1 KSchG:** „Der Richter kann die Verbindlichkeit eines Interzedenten (§ 25c) insoweit mäßigen oder auch ganz erlassen, als sie in einem unter Berücksichtigung aller Umstände unbilligen Mißverhältnis zur Leistungsfähigkeit des Interzedenten steht, sofern die Tatsache, daß der Verbraucher bloß Interzedent ist, und die Umstände, die dieses Mißverhältnis
  begründet oder herbeigeführt haben, bei Begründung der Verbindlichkeit für den Gläubiger erkennbar waren.“
* **§ 25d Abs 2 KSchG:** „Bei der Entscheidung nach Abs. 1 ist insbesondere zu berücksichtigen: 1. das Interesse des Gläubigers an der Begründung der Haftung des Interzedenten, 2. das Verschulden des Interzedenten an den Umständen, die das in Abs. 1 genannte Mißverhältnis begründet oder herbeigeführt haben, 3. der Nutzen des Interzedenten aus der Leistung des Gläubigers sowie
  4. der Leichtsinn, die Zwangslage, die Unerfahrenheit, die Gemütsaufregung oder die Abhängigkeit des Interzedenten vom Schuldner bei Begründung der Verbindlichkeit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §25a"` (0 Treffer), `"KSchG §25b"` (1 Treffer), `"KSchG §25c"` (25 Treffer, die ersten 10 mit Text gelesen), `"KSchG §25d"` (14 Treffer, die ersten 10 mit Text gelesen), jeweils Justiz.
* **§ 25b Abs 2, OGH RS0014606** (`ECLI:AT:OGH0002:1989:RS0014606`, 1 Ob 558/89 u. a.; zuletzt 6 Ob 94/22z, 29. 8. 2022): Eine Klausel im Vertragsformblatt, wonach ein Bürge für einen begrenzten Kredit darüber hinaus für andere Kreditverträge hafte, sei ungewöhnlich im Sinne des § 864a ABGB. Das betrifft § 864a ABGB und wird nicht modelliert.
* **§ 25c, OGH RS0113880** (`ECLI:AT:OGH0002:2000:RS0113880`, 1 Ob 107/00t u. a.; zuletzt 1 Ob 200/24d, 25. 3. 2025): »Den Gläubiger, der bis zum Zeitpunkt der Interzession erkennt oder erkennen muss, dass der Hauptschuldner seine Verbindlichkeit voraussichtlich nicht (vollständig) erfüllen wird, trifft eine Informationspflicht. Er hat den interzedierenden Verbraucher auch dann auf die wirtschaftliche Lage des Schuldners
  hinzuweisen, wenn der Interzedent über dessen finanzielle Situation Bescheid weiß.«
* **§ 25c, OGH RS0115983** (`ECLI:AT:OGH0002:2001:RS0115983`, 1 Ob 132/01w u. a.; zuletzt 1 Ob 200/24d): »Die Haftungsbefreiung des Interzedenten tritt bei Unterbleiben der Information nicht schon jedenfalls, sondern nur dann ein, wenn der Kreditgeber bei Abschluss des Interzessionsvertrags erkannte oder erkennen musste, dass der Kredit wahrscheinlich notleidend werden wird.«
* **§ 25c, OGH RS0120350** (`ECLI:AT:OGH0002:2005:RS0120350`, 3 Ob 58/05h u. a.; zuletzt 1 Ob 200/24d): »Der Interzedent muss behaupten und beweisen, dass der Gläubiger die wirtschaftliche Notlage des Hauptschuldners [...] kannte oder kennen musste.« (Beweislast, nicht modelliert; das Modell führt die Erkennbarkeit als Wertung.)
* **§ 25c, OGH RS0116208** (`ECLI:AT:OGH0002:2002:RS0116208`, 9 Ob 33/02x u. a.; zuletzt 1 Ob 200/24d): Die Frage des Erkennens oder Erkennenmüssens »kann regelmäßig nur einzelfallbezogen beantwortet werden«. Dazu RS0112839 (ob ausreichend informiert wurde, hänge von konkreten Individualumständen ab), RS0115982 (Umstände wie Eigeninitiative des Bürgen und Geschäftserfahrung seien »besonders zu berücksichtigen«), RS0115984 (Bonitätsprüfung des Gläubigers im Umfang eines sorgfältigen
  Kreditgebers) und RS0113882 (wird der Kreditgeber selbst aktiv, um die Interzedentin einzubeziehen, weise dies »prima facie« darauf hin, dass er die Einbringung beim Hauptschuldner als nicht gesichert ansah). Nicht modelliert (Beweiswürdigung im Einzelfall).
* **§ 25c, OGH RS0126112, RS0126113** (`ECLI:AT:OGH0002:2010:RS0126112`, 4 Ob 205/09i; zuletzt 6 Ob 71/24w, 26. 3. 2025): Die Gleichstellung von Schuldbeitritt, Garantie und Bürgschaft führe zur analogen Anwendung des Schriftformerfordernisses auf alle Fälle der Interzession, auch beim Beitritt zu einer materiell fremden Schuld analog § 1346 Abs 2 ABGB. Der Wortlaut dieser Norm wurde nicht gelesen; nicht modelliert.
* **§ 25d, OGH RS0113938** (`ECLI:AT:OGH0002:2000:RS0113938`, 6 Ob 117/00z u. a.; zuletzt 4 Ob 112/25m, 26. 3. 2026): »Ein späteres, im Zeitpunkt des Vertragsabschlusses noch nicht vorhandenes Missverhältnis zwischen eingegangener Verpflichtung und Leistungsfähigkeit des Interzedenten löst mangels Erkennbarkeit für den Gläubiger im Zeitpunkt des Vertragsabschlusses eine Mäßigung im Sinn dieser Bestimmung nicht aus.« Weiter: »Eine entsprechende teleologische Reduktion
  der Bestimmung ist daher geboten.« Ebenso RS0113934 (Punkt c, mit demselben Inhalt; die wirtschaftlichen Verhältnisse zur Zeit der Inanspruchnahme seien aber für den Umfang der Mäßigung beachtlich).
* **§ 25d, OGH RS0123068** (`ECLI:AT:OGH0002:2007:RS0123068`, 6 Ob 192/07i u. a.; zuletzt 10 Ob 24/15z, 28. 4. 2015): »Eine Mäßigung ist nur möglich, wenn zusätzlich zum krassen Missverhältnis der Verbindlichkeiten des Interzedenten zu seinem Haftungsfonds weitere Umstände vorliegen.« Die Umstände seien beispielhaft angeführt; es genüge, wenn auch nur einzelne Kriterien verwirklicht sind, unter Umständen aber mit besonderer Intensität; die Kriterien stünden »in einem beweglichen System«.
* **§ 25d, OGH RS0116829** (`ECLI:AT:OGH0002:2002:RS0116829`, 9 Ob 85/02v u. a.; zuletzt 9 Ob 37/24t, 26. 6. 2024): »Eine analoge Anwendung der §§ 25c und 25d KSchG auf die Interzession durch bloße Pfandbestellung kommt mangels Vorliegens einer ungewollten Gesetzeslücke nicht in Betracht.«
* **§ 25d, OGH RS0143789** (`ECLI:AT:OGH0002:2026:RS0143789`, 4 Ob 112/25m, 26. 3. 2026): Jedenfalls vor Inanspruchnahme des Interzedenten sei die richterliche Mäßigung keinem vom Interzedenten angestrebten Feststellungsurteil nach § 228 ZPO zugänglich (Verfahrensrecht, nicht modelliert).
* **§ 25d, OGH RS0115165, RS0112840, RS0113936, RS0128816:** Die Mäßigung greife auch, wenn die Sittenwidrigkeit zu verneinen ist (RS0115165); das unbillige Missverhältnis hänge von den Umständen des Einzelfalls ab (RS0112840); § 25d gelte auch im Verhältnis zu einer juristischen Person öffentlichen Rechts (RS0113936); beim Kommanditisten sei die Anwendung nach dem Schutzzweck zu prüfen (RS0128816). Nicht modelliert.

## Spannungen

### § 25d Abs 1: Zeitpunkt des Missverhältnisses
**Art:** Einschränkung

**Wortlaut:** § 25d Abs 1 „… insoweit mäßigen oder auch ganz erlassen, als sie in einem unter Berücksichtigung aller Umstände unbilligen Mißverhältnis zur Leistungsfähigkeit des Interzedenten steht, sofern die Tatsache, daß der Verbraucher bloß Interzedent ist, und die Umstände, die dieses Mißverhältnis begründet oder herbeigeführt haben, bei Begründung der Verbindlichkeit für den Gläubiger erkennbar waren.“ (`NOR12039278`)

**Rechtsprechung:** OGH RS0113938, RS0113934: Ein erst später entstandenes Missverhältnis führe nicht zur Mäßigung; die Einschränkung sei eine »teleologische Reduktion«.

**Modell:** Der Wortlaut nennt den Zeitpunkt des Missverhältnisses nicht; die Rechtsprechung schränkt auf das bei Vertragsabschluss vorhandene ein. Beide Lesarten sind als `LesartZeit` geführt (`lesarten_zeit_weichen_nur_bei_spaeterem_missverhaeltnis_ab`).

### § 25d Abs 1 und 2: weitere Umstände
**Art:** Ergänzung

**Wortlaut:** § 25d Abs 1 nennt als Voraussetzungen das unbillige Missverhältnis unter Berücksichtigung aller Umstände und die Erkennbarkeit; Abs 2 nennt Umstände, die „insbesondere zu berücksichtigen“ sind (`NOR12039278`).

**Rechtsprechung:** OGH RS0123068: »Eine Mäßigung ist nur möglich, wenn zusätzlich zum krassen Missverhältnis [...] weitere Umstände vorliegen.«

**Modell:** Das Modell führt beide Lesarten (`LesartUmstaende`): nach dem Wortlaut genügen Missverhältnis und Erkennbarkeit; nach der Rechtsprechung kommen weitere Umstände (die Kriterien des Abs 2 oder andere) hinzu (`lesarten_umstaende_weichen_nur_ohne_weitere_umstaende_ab`).

## Befunde

* **§ 25a: Geschuldet ist eine gesonderte Urkunde mit den drei Belehrungsinhalten (`genuegt_gdw`); wer das ist und wann, regelt `belehrungspflichtig_gdw`. Ob Z 1 auch ohne solidarische Haftung zu belehren ist, ist nach dem Wortlaut offen (Lesarten `LesartZ1`, `lesarten_z1_weichen_nur_ohne_solidarhaftung_ab`).**
* **§ 25b: Zustellungspflicht bei Solidarschuld (`zustellung_gdw`); bei Bürgen und Garanten entfallen unterbliebene Verständigung Zinsen und Kosten im Zeitraum (`unterlassen_kuerzt_um_zeitraum`, `verstaendigt_keine_kuerzung`, `kuerzung_offen`, `kein_buerge_keine_kuerzung`).**
* **§ 25c: Der Interzedent haftet bei unterbliebener Information nur, wenn er trotz Information übernommen hätte (`unterlassen_haftung_nur_bei_uebernahme`); ohne Erkennbarkeit tritt keine Befreiung ein (`ohne_erkennbarkeit_keine_befreiung`, RS0115983); die Kenntnis des Interzedenten ersetzt den Hinweis nicht (`kenntnis_ersetzt_hinweis_nicht`, RS0113880); die Pfandbestellung ist nicht erfasst
  (`pfand_nicht_erfasst`, RS0116829), „nicht erfasst“ ist weder Haftung noch Befreiung (`nicht_erfasst_ist_eigener_ausgang`).**
* **§ 25d: Mäßigung ist möglich nur bei Missverhältnis, Erkennbarkeit und Interzedent (`maessigung_braucht_missverhaeltnis`, `maessigung_braucht_erkennbarkeit`); Lesarten zu Zeitpunkt und weiteren Umständen, siehe Spannungen. Das Modell sagt, ob die Mäßigung möglich ist, nicht in welchem Umfang (richterliches Ermessen).**
* **Nicht-Leerheit:** `belehrung_beispiele`, `kuerzung_beispiele`, `haftung_beispiele`, `maessigung_beispiele`.

**Annahmen:** (1) Die Kreditverhältnisse (Kredit, Interzession, Solidarschuld) sind Tatsachen als Eingaben; auch dass der Gläubiger ein Unternehmer ist, dessen Gegenstand Kreditgewährung oder -vermittlung ist. (2) „erkennt oder erkennen muß“ ist eine Wertung (`erkennbar`), ebenso, ob ausreichend informiert wurde, ob der Interzedent trotz Information übernommen hätte
und ob das Missverhältnis unbillig ist. (3) § 25b Abs 2: Der Betrag der im Zeitraum von der Kenntnis bis zum Verzug des Verbrauchers entstandenen Zinsen und Kosten ist Eingabe; das Modell berechnet den Zeitraum nicht. (4) § 25a: Die Rechtsfolge einer unterbliebenen Belehrung ist im Text nicht geregelt; das Modell sagt nur, ob die Pflicht erfüllt ist. (5) Rechtsprechung zur
Pfandbestellung (RS0116829) nur zu §§ 25c und 25d; bei § 25a und § 25b wurde nichts abgefragt, das Modell bildet dort nur den Wortlaut ab.

## Nicht modelliert

* § 25a: Rechtsfolge einer unterbliebenen oder mangelhaften Belehrung (im Text nicht geregelt), Gestaltung der „gesonderten Urkunde“ im Einzelnen, § 98 Ehegesetz.
* § 25b: Zeitraumberechnung (Kenntnis bis Verzug), „angemessene Frist“ im Einzelnen (als Wertung geführt), Rechtsfolge unterbliebener Zustellung nach Abs 1 (im Text nicht geregelt), Klauselkontrolle nach § 864a ABGB (RS0014606).
* § 25c: Beweislast (RS0120350), Beweiswürdigung im Einzelfall (RS0116208, RS0112839, RS0115982, RS0115984, RS0113882), Schriftform analog § 1346 Abs 2 ABGB (RS0126112, RS0126113).
* § 25d: Umfang der Mäßigung (Ermessen, Abs 2 Z 1 bis 4 nur als Eingaben zur Möglichkeit), Verfahrensfragen (RS0143789), Anwendung auf Sozialversicherungsträger und juristische Personen öffentlichen Rechts (RS0113934, RS0113936), Kommanditisten (RS0128816), Verhältnis zur Sittenwidrigkeit (RS0115165, RS0116606).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25a, 25b, 25c, 25d KSchG, OGH RS0113880, RS0115983, RS0113938, RS0123068, RS0116829 | `genuegt_gdw`, `lesarten_z1_weichen_nur_ohne_solidarhaftung_ab`, `unterlassen_kuerzt_um_zeitraum`, `ohne_erkennbarkeit_keine_befreiung`, `lesarten_zeit_weichen_nur_bei_spaeterem_missverhaeltnis_ab`, `lesarten_umstaende_weichen_nur_ohne_weitere_umstaende_ab`

namespace AustrianLawLean.KSchG.Interzession

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Belehrung bei Kreditgeschäften von Ehegatten (§ 25a KSchG) -/

/-- Welcher Fall des § 25a liegt vor? -/
inductive Fall25a where
  /-- Ehegatten nehmen als Verbraucher gemeinsam einen Kredit auf (auch wenn einer nur als Bürge haftet). -/
  | gemeinsamerKredit
  /-- Ein Ehegatte übernimmt als Verbraucher die Haftung für eine bestehende Kreditverbindlichkeit des anderen. -/
  | haftungsuebernahme
  /-- Jeder andere Fall (nicht genannt). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 25a: Ist der Unternehmer zur Belehrung verpflichtet? Er muss Kreditgewährung oder Kreditvermittlung zum Gegenstand haben, und einer der beiden genannten Fälle muss vorliegen. -/
def belehrungspflichtig (kreditUnternehmer : Bool) (fall : Fall25a) : Bool :=
  kreditUnternehmer && (fall != .sonstiger)

/-- Befund (§ 25a): Die Pflicht besteht genau dann, wenn der Unternehmer ein Kreditunternehmer ist und einer der beiden Fälle vorliegt. -/
theorem belehrungspflichtig_gdw (k : Bool) (f : Fall25a) :
    belehrungspflichtig k f = true ↔ k = true ∧ f ≠ .sonstiger := by
  simp [belehrungspflichtig]

/-- Die erteilte Belehrung. -/
structure Belehrung where
  /-- Durch Übergabe einer gesonderten Urkunde. -/
  gesonderteUrkunde : Bool
  /-- Z 1: Bei solidarischer Haftung kann von jedem Schuldner in beliebiger Reihenfolge der volle Schuldbetrag verlangt werden, unabhängig davon, wem die Kreditsumme zugekommen ist. -/
  z1Solidarhaftung : Bool
  /-- Z 2: Die Haftung bleibt auch bei Auflösung der Ehe aufrecht. -/
  z2AufloesungDerEhe : Bool
  /-- Z 3: Nur das Gericht kann im Fall der Scheidung die Haftung gemäß § 98 Ehegesetz auf eine Ausfallsbürgschaft beschränken, binnen eines Jahres nach Rechtskraft der Scheidung. -/
  z3Ausfallsbuergschaft : Bool
  deriving DecidableEq, Repr

/-- Lesarten zu Z 1: Der Wortlaut „daß, falls die Ehegatten solidarisch haften, …“ lässt offen, ob die Belehrung auch ohne solidarische Haftung den Inhalt der Z 1 haben muss. -/
inductive LesartZ1 where
  /-- Z 1 ist stets Teil der Belehrung. -/
  | stets
  /-- Z 1 ist nur Teil der Belehrung, wenn die Ehegatten solidarisch haften. -/
  | nurBeiSolidarhaftung
  deriving DecidableEq, Repr

/-- § 25a: Genügt die Belehrung? Gesonderte Urkunde, Z 2 und Z 3 stets; Z 1 nach der Lesart. -/
def genuegt (l : LesartZ1) (solidarisch : Bool) (b : Belehrung) : Bool :=
  b.gesonderteUrkunde && b.z2AufloesungDerEhe && b.z3Ausfallsbuergschaft &&
    (b.z1Solidarhaftung || (l == .nurBeiSolidarhaftung && !solidarisch))

/-- Befund (§ 25a): Nach der Lesart `stets` genügt die Belehrung genau dann, wenn alle vier Elemente vorliegen. -/
theorem genuegt_gdw (s : Bool) (b : Belehrung) :
    genuegt .stets s b = true ↔
      b.gesonderteUrkunde = true ∧ b.z1Solidarhaftung = true ∧ b.z2AufloesungDerEhe = true ∧ b.z3Ausfallsbuergschaft = true := by
  cases b with
  | mk a z1 z2 z3 => cases a <;> cases z1 <;> cases z2 <;> cases z3 <;> simp [genuegt]

/-- Befund (§ 25a): Die Lesarten zu Z 1 weichen nur ab, wenn die Ehegatten nicht solidarisch haften, Z 1 fehlt und der Rest der Belehrung vorliegt. -/
theorem lesarten_z1_weichen_nur_ohne_solidarhaftung_ab (s : Bool) (b : Belehrung) (h : genuegt .stets s b ≠ genuegt .nurBeiSolidarhaftung s b) :
    s = false ∧ b.z1Solidarhaftung = false := by
  cases b with
  | mk a z1 z2 z3 => cases s <;> cases a <;> cases z1 <;> cases z2 <;> cases z3 <;> simp_all [genuegt]

/-- Beispiele (alle Ausgänge): vollständige Belehrung genügt in beiden Lesarten; ohne Z 1 und ohne Solidarhaftung nur nach der zweiten Lesart; ohne Z 2 in keiner; ohne gesonderte Urkunde in keiner. -/
theorem belehrung_beispiele :
    genuegt .stets true ⟨true, true, true, true⟩ = true ∧ genuegt .nurBeiSolidarhaftung true ⟨true, true, true, true⟩ = true ∧
    genuegt .stets false ⟨true, false, true, true⟩ = false ∧ genuegt .nurBeiSolidarhaftung false ⟨true, false, true, true⟩ = true ∧
    genuegt .nurBeiSolidarhaftung true ⟨true, false, true, true⟩ = false ∧ genuegt .nurBeiSolidarhaftung false ⟨true, true, false, true⟩ = false ∧
    genuegt .stets true ⟨false, true, true, true⟩ = false := by
  decide

/-! ## Zustellung und Verständigung (§ 25b KSchG) -/

/-- § 25b Abs 1: Muss der Gläubiger Mahnungen und sonstige Erklärungen wegen Säumigkeit eines anderen Solidarschuldners auch dem Verbraucher zustellen? Der Verbraucher ist Solidarschuldner eines Kredits, den ein in § 25a genannter Unternehmer gewährt hat. -/
def zustellungspflicht (verbraucherSolidarschuldner kreditVonUnternehmer25a : Bool) : Bool :=
  verbraucherSolidarschuldner && kreditVonUnternehmer25a

/-- Befund (§ 25b Abs 1): Die Zustellungspflicht besteht genau, wenn der Verbraucher Solidarschuldner eines Kredits eines in § 25a genannten Unternehmers ist. -/
theorem zustellung_gdw (a b : Bool) : zustellungspflicht a b = true ↔ a = true ∧ b = true := by
  simp [zustellungspflicht]

/-- § 25b Abs 2: Um welchen Betrag (in Cent) entfällt die Haftung des Verbrauchers für Zinsen und Kosten? Nur wenn der Verbraucher Bürge oder Garant eines Kredits eines in § 25a genannten Unternehmers ist und der Hauptschuldner säumig wurde. `verstaendigt`: Der Gläubiger hat den Verbraucher in angemessener Frist verständigt (Wertung).
    `imZeitraumCent`: Zinsen und Kosten, die ab der Kenntnis des Gläubigers bis zu einem Verzug des Verbrauchers selbst entstehen. `none`, wenn die Verständigung offen ist. -/
def kuerzungCent (buergeOderGarant hauptschuldnerSaeumig : Bool) (verstaendigt : Wertung) (imZeitraumCent : Nat) : Option Nat :=
  if buergeOderGarant && hauptschuldnerSaeumig then
    (match verstaendigt with
      | .ja => some 0
      | .nein => some imZeitraumCent
      | .offen => none)
  else some 0

/-- Befund (§ 25b Abs 2): Unterbleibt die Verständigung, entfallen Zinsen und Kosten im Zeitraum. -/
theorem unterlassen_kuerzt_um_zeitraum (z : Nat) : kuerzungCent true true .nein z = some z := rfl

/-- Befund (§ 25b Abs 2): Wurde in angemessener Frist verständigt, entfällt nichts. -/
theorem verstaendigt_keine_kuerzung (z : Nat) : kuerzungCent true true .ja z = some 0 := rfl

/-- Befund (§ 25b Abs 2): Ist offen, ob in angemessener Frist verständigt wurde, ist auch die Kürzung offen. -/
theorem kuerzung_offen (z : Nat) : kuerzungCent true true .offen z = none := rfl

/-- Befund (§ 25b Abs 2): Ist der Verbraucher nicht Bürge oder Garant oder der Hauptschuldner nicht säumig, entfällt nach dieser Bestimmung nichts (feststehend schlägt offen). -/
theorem kein_buerge_keine_kuerzung (b s : Bool) (v : Wertung) (z : Nat) (h : (b && s) = false) : kuerzungCent b s v z = some 0 := by
  simp [kuerzungCent, h]

/-- Beispiele (alle Ausgänge): Unterbliebene Verständigung, 120 Cent im Zeitraum: 120. Verständigt: 0. Offen: offen. Nicht säumig: 0. -/
theorem kuerzung_beispiele :
    kuerzungCent true true .nein 120 = some 120 ∧ kuerzungCent true true .ja 120 = some 0 ∧ kuerzungCent true true .offen 120 = none ∧
    kuerzungCent true false .nein 120 = some 0 := by
  decide

/-! ## Informationspflicht und Haftung des Interzedenten (§ 25c KSchG) -/

/-- Art der Verpflichtung, die der Verbraucher übernimmt. -/
inductive Interzessionsart where
  /-- Beitritt als Mitschuldner. -/
  | mitschuldner
  /-- Bürgschaft. -/
  | buerge
  /-- Garantie. -/
  | garant
  /-- Pfandbestellung (RS0116829: §§ 25c und 25d nicht analog anwendbar). -/
  | pfandbestellung
  deriving DecidableEq, Repr

/-- Von § 25c erfasst: Mitschuldner, Bürge, Garant. Die Pfandbestellung nicht (RS0116829). -/
def erfasst : Interzessionsart → Bool
  | .pfandbestellung => false
  | _ => true

/-- Befund (§ 25c, RS0116829): Die Pfandbestellung ist nicht erfasst, die drei genannten Arten schon. -/
theorem pfand_nicht_erfasst :
    erfasst .pfandbestellung = false ∧ erfasst .mitschuldner = true ∧ erfasst .buerge = true ∧ erfasst .garant = true := by
  decide

/-- Ergebnis nach § 25c. -/
inductive Haftung where
  /-- Die Haftung ist von § 25c nicht berührt (andere Gründe sind nicht geprüft). -/
  | nichtBefreit
  /-- Der Interzedent haftet nach § 25c nicht. -/
  | befreit
  /-- Die Entscheidung hängt von einer offenen Wertung ab. -/
  | offen
  /-- § 25c erfasst diese Interzessionsart nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Ist der Hinweis erteilt worden? Die Kenntnis des Interzedenten über die wirtschaftliche Lage ersetzt den Hinweis nicht (RS0113880); `ausreichend` ist die Wertung, ob der erteilte Hinweis genügte (RS0112839). -/
def informiert (hinweisErteilt : Bool) (ausreichend : Wertung) : Wertung :=
  und (ofBool hinweisErteilt) ausreichend

/-- § 25c: Haftung des Interzedenten. `erkennbar`: Der Gläubiger erkannte oder musste erkennen, dass der Schuldner voraussichtlich nicht oder nicht vollständig erfüllen wird. `informiert`: Der Hinweis wurde (ausreichend) erteilt. `uebernahmeTrotzInformation`: Der Interzedent hätte die
    Verpflichtung trotz einer solchen Information übernommen. Befreit ist er, wenn der Gläubiger die Information unterließ, obwohl erkennbar, und der Interzedent nicht trotzdem übernommen hätte. -/
def haftung (art : Interzessionsart) (erkennbar informiert uebernahmeTrotzInformation : Wertung) : Haftung :=
  if erfasst art = false then .nichtErfasst
  else match oder (nicht (und erkennbar (nicht informiert))) uebernahmeTrotzInformation with
    | .ja => .nichtBefreit
    | .nein => .befreit
    | .offen => .offen

/-- Befund (§ 25c Satz 2): Wurde die Information unterlassen, obwohl erkennbar, haftet der Interzedent nur, wenn er trotz Information übernommen hätte. -/
theorem unterlassen_haftung_nur_bei_uebernahme (a : Interzessionsart) (h : erfasst a = true) :
    haftung a .ja .nein .ja = .nichtBefreit ∧ haftung a .ja .nein .nein = .befreit ∧ haftung a .ja .nein .offen = .offen := by
  cases a <;> simp_all [haftung, erfasst, und, oder, nicht]

/-- Befund (§ 25c, RS0115983): Ohne erkennbare Notlage des Hauptschuldners tritt keine Befreiung ein, auch wenn die Information unterblieb. -/
theorem ohne_erkennbarkeit_keine_befreiung (a : Interzessionsart) (i u : Wertung) (h : erfasst a = true) : haftung a .nein i u = .nichtBefreit := by
  cases a <;> cases i <;> cases u <;> simp_all [haftung, erfasst, und, oder, nicht]

/-- Befund (RS0113880): Die Kenntnis des Interzedenten über die finanzielle Situation ersetzt den Hinweis nicht: Ohne erteilten Hinweis gilt der Gläubiger als nicht informierend, unabhängig davon, ob der Interzedent Bescheid wusste (die Kenntnis ist keine Eingabe von `informiert`). -/
theorem kenntnis_ersetzt_hinweis_nicht (a : Wertung) : informiert false a = .nein := by
  cases a <;> rfl

/-- Befund (RS0116829): Bei der Pfandbestellung ist das Ergebnis „nicht erfasst“, nicht „befreit“ und nicht „nicht befreit“. -/
theorem nicht_erfasst_ist_eigener_ausgang (e i u : Wertung) :
    haftung .pfandbestellung e i u = .nichtErfasst ∧ Haftung.nichtErfasst ≠ .befreit ∧ Haftung.nichtErfasst ≠ .nichtBefreit := by
  refine ⟨?_, by decide, by decide⟩
  simp [haftung, erfasst]

/-- Beispiele (alle Ausgänge): Bürge, erkennbar, nicht informiert, nicht trotzdem übernommen: befreit. Informiert: nicht befreit. Pfand: nicht erfasst. Erkennbarkeit offen: offen. -/
theorem haftung_beispiele :
    haftung .buerge .ja .nein .nein = .befreit ∧ haftung .buerge .ja .ja .nein = .nichtBefreit ∧ haftung .pfandbestellung .ja .nein .nein = .nichtErfasst ∧
    haftung .garant .offen .nein .nein = .offen := by
  decide

/-! ## Mäßigungsrecht (§ 25d KSchG) -/

/-- Lesart zum Zeitpunkt des Missverhältnisses (siehe Spannungen). -/
inductive LesartZeit where
  /-- Rechtsprechung (RS0113938): Nur ein bei Vertragsabschluss vorhandenes Missverhältnis zählt. -/
  | beiAbschluss
  /-- Wortlaut ohne teleologische Reduktion: Auch ein erst später (bei Inanspruchnahme) entstandenes Missverhältnis zählt. -/
  | auchSpaeter
  deriving DecidableEq, Repr

/-- Lesart zu weiteren Umständen (siehe Spannungen). -/
inductive LesartUmstaende where
  /-- Wortlaut: Missverhältnis und Erkennbarkeit genügen. -/
  | wortlaut
  /-- Rechtsprechung (RS0123068): Zusätzlich müssen weitere Umstände vorliegen. -/
  | mitWeiterenUmstaenden
  deriving DecidableEq, Repr

/-- Die Umstände des Abs 2 Z 1 bis 4 und andere (beispielhaft angeführt, RS0123068); jede Wertung ist offen, solange sie nicht beurteilt ist. -/
structure Umstaende where
  /-- Z 1: Interesse des Gläubigers an der Haftung des Interzedenten. -/
  z1InteresseGlaeubiger : Wertung := .offen
  /-- Z 2: Verschulden des Interzedenten an den Umständen des Missverhältnisses. -/
  z2Verschulden : Wertung := .offen
  /-- Z 3: Nutzen des Interzedenten aus der Leistung des Gläubigers. -/
  z3Nutzen : Wertung := .offen
  /-- Z 4: Leichtsinn, Zwangslage, Unerfahrenheit, Gemütsaufregung oder Abhängigkeit. -/
  z4Schwaeche : Wertung := .offen
  /-- Andere Umstände. -/
  sonstige : Wertung := .offen

/-- Liegt mindestens einer der Umstände vor (auch einzelne Kriterien genügen, RS0123068)? -/
def Umstaende.weitere (u : Umstaende) : Wertung :=
  oder u.z1InteresseGlaeubiger (oder u.z2Verschulden (oder u.z3Nutzen (oder u.z4Schwaeche u.sonstige)))

/-- Die Lage für die Mäßigung. -/
structure Lage where
  /-- Der Verbraucher ist bloß Interzedent im Sinn des § 25c (Mitschuldner, Bürge oder Garant). -/
  interzedent : Bool
  /-- Die Tatsache, dass der Verbraucher bloß Interzedent ist, war bei Begründung der Verbindlichkeit für den Gläubiger erkennbar. -/
  interzedentErkennbar : Bool
  /-- Die Umstände, die das Missverhältnis begründet oder herbeigeführt haben, waren bei Begründung für den Gläubiger erkennbar. -/
  umstaendeErkennbar : Wertung := .offen
  /-- Unbilliges Missverhältnis zur Leistungsfähigkeit bei Vertragsabschluss. -/
  missverhaeltnisBeiAbschluss : Wertung := .offen
  /-- Unbilliges Missverhältnis erst später (bei Inanspruchnahme). -/
  missverhaeltnisSpaeter : Wertung := .offen
  /-- Die Umstände des Abs 2 und weitere. -/
  umstaende : Umstaende := {}

/-- Das Missverhältnis nach der Lesart zum Zeitpunkt. -/
def missverhaeltnis (l : LesartZeit) (g : Lage) : Wertung :=
  match l with
  | .beiAbschluss => g.missverhaeltnisBeiAbschluss
  | .auchSpaeter => oder g.missverhaeltnisBeiAbschluss g.missverhaeltnisSpaeter

/-- § 25d Abs 1: Ist die Mäßigung möglich? Das Gericht „kann“ mäßigen oder erlassen; das ist ein Ermessen, dessen Umfang das Modell nicht berechnet. -/
def maessigungMoeglich (lz : LesartZeit) (lu : LesartUmstaende) (g : Lage) : Wertung :=
  let basis := und (ofBool g.interzedent) (und (ofBool g.interzedentErkennbar) (und g.umstaendeErkennbar (missverhaeltnis lz g)))
  match lu with
  | .wortlaut => basis
  | .mitWeiterenUmstaenden => und basis g.umstaende.weitere

/-- Befund (§ 25d Abs 1): Ohne Missverhältnis keine Mäßigung. -/
theorem maessigung_braucht_missverhaeltnis (lz : LesartZeit) (lu : LesartUmstaende) (g : Lage) (h : missverhaeltnis lz g = .nein) :
    maessigungMoeglich lz lu g = .nein := by
  dsimp only [maessigungMoeglich] at *
  generalize missverhaeltnis lz g = m at *
  generalize g.umstaende.weitere = w
  generalize g.interzedent = i
  generalize g.interzedentErkennbar = e
  generalize g.umstaendeErkennbar = u
  subst h
  cases lu <;> cases i <;> cases e <;> cases u <;> cases w <;> decide

/-- Befund (§ 25d Abs 1): Ist die Tatsache, dass der Verbraucher bloß Interzedent ist, für den Gläubiger nicht erkennbar gewesen, ist die Mäßigung nicht möglich. -/
theorem maessigung_braucht_erkennbarkeit (lz : LesartZeit) (lu : LesartUmstaende) (g : Lage) (h : g.interzedentErkennbar = false) :
    maessigungMoeglich lz lu g = .nein := by
  dsimp only [maessigungMoeglich]
  generalize missverhaeltnis lz g = m
  generalize g.umstaende.weitere = w
  generalize g.interzedent = i
  generalize g.umstaendeErkennbar = u
  rw [h]
  cases lu <;> cases i <;> cases m <;> cases u <;> cases w <;> decide

/-- Befund (§ 25d, RS0113938): Die Lesarten zum Zeitpunkt weichen nur ab, wenn das Missverhältnis erst später entstand und zur Zeit des Abschlusses nicht feststeht. -/
theorem lesarten_zeit_weichen_nur_bei_spaeterem_missverhaeltnis_ab (lu : LesartUmstaende) (g : Lage)
    (h : maessigungMoeglich .beiAbschluss lu g ≠ maessigungMoeglich .auchSpaeter lu g) :
    g.missverhaeltnisBeiAbschluss ≠ .ja ∧ g.missverhaeltnisSpaeter ≠ .nein := by
  dsimp only [maessigungMoeglich, missverhaeltnis] at h
  generalize g.umstaende.weitere = w at h
  generalize g.interzedent = i at h
  generalize g.interzedentErkennbar = e at h
  generalize g.umstaendeErkennbar = u at h
  generalize g.missverhaeltnisBeiAbschluss = ma at h ⊢
  generalize g.missverhaeltnisSpaeter = ms at h ⊢
  revert h
  cases lu <;> cases i <;> cases e <;> cases u <;> cases w <;> cases ma <;> cases ms <;> decide

/-- Befund (§ 25d, RS0123068): Die Lesarten zu den weiteren Umständen weichen nur ab, wenn die weiteren Umstände nicht feststehen. -/
theorem lesarten_umstaende_weichen_nur_ohne_weitere_umstaende_ab (lz : LesartZeit) (g : Lage)
    (h : maessigungMoeglich lz .wortlaut g ≠ maessigungMoeglich lz .mitWeiterenUmstaenden g) : g.umstaende.weitere ≠ .ja := by
  dsimp only [maessigungMoeglich] at h
  generalize missverhaeltnis lz g = m at h
  generalize g.umstaende.weitere = w at h ⊢
  generalize g.interzedent = i at h
  generalize g.interzedentErkennbar = e at h
  generalize g.umstaendeErkennbar = u at h
  revert h
  cases i <;> cases e <;> cases u <;> cases m <;> cases w <;> decide

/-- Beispiele (alle Ausgänge): Missverhältnis bei Abschluss, erkennbar, mit Schwäche: in beiden Lesarten möglich. Nur späteres Missverhältnis: nach der Rechtsprechung nicht, nach dem Wortlaut möglich. Ohne weitere Umstände: nach dem Wortlaut möglich, nach der Rechtsprechung nicht. -/
theorem maessigung_beispiele :
    maessigungMoeglich .beiAbschluss .mitWeiterenUmstaenden
      { interzedent := true, interzedentErkennbar := true, umstaendeErkennbar := .ja, missverhaeltnisBeiAbschluss := .ja, umstaende := { z4Schwaeche := .ja } } = .ja ∧
    maessigungMoeglich .beiAbschluss .wortlaut
      { interzedent := true, interzedentErkennbar := true, umstaendeErkennbar := .ja, missverhaeltnisBeiAbschluss := .nein, missverhaeltnisSpaeter := .ja } = .nein ∧
    maessigungMoeglich .auchSpaeter .wortlaut
      { interzedent := true, interzedentErkennbar := true, umstaendeErkennbar := .ja, missverhaeltnisBeiAbschluss := .nein, missverhaeltnisSpaeter := .ja } = .ja ∧
    maessigungMoeglich .beiAbschluss .wortlaut
      { interzedent := true, interzedentErkennbar := true, umstaendeErkennbar := .ja, missverhaeltnisBeiAbschluss := .ja } = .ja ∧
    maessigungMoeglich .beiAbschluss .mitWeiterenUmstaenden
      { interzedent := true, interzedentErkennbar := true, umstaendeErkennbar := .ja, missverhaeltnisBeiAbschluss := .ja, umstaende := { z1InteresseGlaeubiger := .nein, z2Verschulden := .nein, z3Nutzen := .nein, z4Schwaeche := .nein, sonstige := .nein } } = .nein := by
  decide

end AustrianLawLean.KSchG.Interzession
