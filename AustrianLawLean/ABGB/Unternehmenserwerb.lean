import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung des Erwerbers eines Vermögens oder Unternehmens (§§ 1409, 1409a ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1409 (`NOR40118646`), § 1409a (`NOR40120167`). Die Schuldübernahme im Allgemeinen steht im Modul ABGB.SchuldUebernahme. Die arbeitsrechtliche Haftung beim Betriebsübergang (§§ 3, 6 AVRAG) steht im Modul AVRAG.Betriebsuebergang, dort ist § 1409 nur genannt.

Zitate:
* **§ 1409 ABGB:** „(1) Übernimmt jemand ein Vermögen oder ein Unternehmen, so ist er unbeschadet der fortdauernden Haftung des Veräußerers den Gläubigern aus den zum Vermögen oder Unternehmen gehörigen Schulden, die er bei der Übergabe kannte oder kennen mußte, unmittelbar verpflichtet. Er wird aber von der Haftung insoweit frei, als er an solchen Schulden schon so viel berichtigt hat, wie der Wert des übernommenen Vermögens oder Unternehmens beträgt. (2) Ist jedoch ein naher Angehöriger des Veräußerers (§ 32 IO) der Übernehmer, so trifft ihn diese Verpflichtung, soweit er nicht beweist, daß ihm die Schulden bei der Übergabe weder bekannt waren noch bekannt sein mußten. (3) Entgegenstehende Vereinbarungen zwischen Veräußerer und Übernehmer zum Nachteile der Gläubiger sind diesen gegenüber unwirksam.“
* **§ 1409a ABGB:** „Wer ein Vermögen oder ein Unternehmen im Weg eines Zwangsvollstreckungsverfahrens, eines Insolvenzverfahrens oder einer Überwachung des Schuldners durch einen Treuhänder der Gläubiger erwirbt, haftet nicht nach § 1409 Abs. 1 und 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1409" --text --anzahl 10`: 203 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1409a: 2 Treffer, beide gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0054838** (`ECLI:AT:OGH0002:1995:RS0054838`, 7 Ob 547/95 und weitere, zuletzt 5 Ob 87/20k): »Der Übernehmer eines Vermögens ist nicht (Gesamtsrechtsnachfolger) Nachfolger des Urschuldners und haftet infolge des gesetzlichen Schuldbeitrittes beim Erwerb eines Vermögens neben dem ursprünglichen Schuldner nur für die Erfüllung von Geldverpflichtungen.« Siehe Spannungen.
* **OGH RS0033168** (`ECLI:AT:OGH0002:1957:RS0033168`, 4 Ob 144/56 und weitere, zuletzt 8 ObA 87/23m): »Keine Anwendung des § 1409 ABGB bei Übernahme eines Betriebes im Pachtweg.« Siehe Spannungen.
* **OGH RS0125157** (`ECLI:AT:OGH0002:2009:RS0125157`, 3 Ob 53/09d bis 8 Ob 4/21b): Den Erwerber treffe bei Übergabe einer einzelnen, im Wesentlichen das ganze Vermögen des Veräußerers darstellenden Sache nur dann eine Haftung analog § 1409 Abs 1, wenn ihm die konkrete Gläubigerforderung bekannt war oder bekannt sein musste. Siehe Spannungen.
* **OGH RS0112978** (`ECLI:AT:OGH0002:1999:RS0112978`, 9 ObA 213/99k bis 8 ObA 87/23m): Die scheinbar im Umfang der Haftung widersprüchlichen §§ 3 Abs 1 und 6 Abs 1 AVRAG ließen sich bei richtlinienkonformer Auslegung harmonisieren; eine Einschränkung der Haftung des Erwerbers im Sinne des § 1409 durch § 6 Abs 1 AVRAG würde den Grundsätzen der Richtlinie widersprechen. Nicht modelliert.
* **OGH RS0010033** (`ECLI:AT:OGH0002:1976:RS0010033`, 6 Ob 149/75 und weitere, zuletzt 2 Ob 50/24b): Das Unternehmen sei eine selbständige, ständig organisierte Erwerbsgelegenheit; die Miete von Betriebsflächen und der Kauf von Warenvorräten komme einem Übergang des gesamten Unternehmens nicht gleich. **RS0010048** (`ECLI:AT:OGH0002:1963:RS0010048`, zuletzt 5 Ob 113/20h): Mietrechte als Unternehmenszubehör träten im Zweifel gegenüber den immateriellen Unternehmenswerten zurück. Nicht modelliert.
* **OGH RS0107355** (`ECLI:AT:OGH0002:1997:RS0107355`, 7 Ob 2047/96x bis 9 ObA 89/24i): Der Übernehmer müsse die im Zeitpunkt der Übernahme bereits eingetretene Unterbrechung der Verjährung durch Prozessführung gegen den Übergeber gegen sich gelten lassen. **RS0015489** (`ECLI:AT:OGH0002:1955:RS0015489`, zuletzt 2 Ob 169/24b): Zur Haftung des bedingt erbserklärten Miterben bei Übernahme einer Liegenschaft. **RS0003028** (`ECLI:AT:OGH0002:1950:RS0003028`, zuletzt 8 Ob 11/23k) und **RS0013593** (`ECLI:AT:OGH0002:1959:RS0013593`, zuletzt 5 Ob 125/20y): unverbücherte Dienstbarkeiten und Benützungsrechte gegenüber dem Rechtsnachfolger. Nicht modelliert.
* **OGH RS0125194** (`ECLI:AT:OGH0002:2009:RS0125194`, 2 Ob 44/09y): Wer ein Unternehmen im Weg des Konkurses erwirbt, hafte mangels ausdrücklicher Übernahme von Mietzinsschulden des Veräußerers gemäß § 1409a dafür auch dann nicht, wenn er als Bestandnehmer in das Bestandverhältnis eintritt. **RS0019058** (`ECLI:AT:OGH0002:1958:RS0019058`, 1 Ob 584/57, 8 Ob 525/80) betrifft nur die Revisionsbeschränkung und wird nicht verwendet.

## Spannungen

### Die Haftung trifft nach der Rechtsprechung nur Geldverpflichtungen
**Art:** Einschränkung

**Wortlaut:** § 1409 Abs 1 Satz 1 „Übernimmt jemand ein Vermögen oder ein Unternehmen, so ist er unbeschadet der fortdauernden Haftung des Veräußerers den Gläubigern aus den zum Vermögen oder Unternehmen gehörigen Schulden, die er bei der Übergabe kannte oder kennen mußte, unmittelbar verpflichtet.“ (`NOR40118646`): Der Wortlaut spricht von „Schulden“ ohne Einschränkung auf Geldschulden.

**Rechtsprechung:** OGH RS0054838 (`ECLI:AT:OGH0002:1995:RS0054838`): Der Übernehmer »haftet infolge des gesetzlichen Schuldbeitrittes beim Erwerb eines Vermögens neben dem ursprünglichen Schuldner nur für die Erfüllung von Geldverpflichtungen«.

**Modell:** `LesartErwerb` führt beide: Nach dem Wortlaut gilt die Haftung für alle Schulden, nach der Rechtsprechung nur für Geldschulden (`lesarten_erwerb_weichen_nur_ab`).

### Beim Betrieb im Pachtweg gilt § 1409 nach der Rechtsprechung nicht
**Art:** Einschränkung

**Wortlaut:** § 1409 Abs 1 Satz 1 „Übernimmt jemand ein Vermögen oder ein Unternehmen“ (`NOR40118646`): Der Wortlaut sagt nicht, auf welchem Rechtsgrund die Übernahme beruht.

**Rechtsprechung:** OGH RS0033168 (`ECLI:AT:OGH0002:1957:RS0033168`): »Keine Anwendung des § 1409 ABGB bei Übernahme eines Betriebes im Pachtweg.«

**Modell:** `LesartErwerb`: Für die Pacht lässt der Wortlaut die Anwendung offen, die Rechtsprechung verneint sie (`lesarten_erwerb_weichen_nur_ab`).

### Eine einzelne Sache, die das ganze Vermögen darstellt, wird nach der Rechtsprechung analog erfasst
**Art:** Analogie

**Wortlaut:** § 1409 Abs 1 Satz 1 „ein Vermögen oder ein Unternehmen“ (`NOR40118646`): Der Wortlaut nennt keine einzelne Sache.

**Rechtsprechung:** OGH RS0125157 (`ECLI:AT:OGH0002:2009:RS0125157`): Die Haftung treffe den Erwerber »bei Übergabe einer einzelnen, im Wesentlichen das ganze Vermögen des Veräußerers darstellenden Sache« analog § 1409 Abs 1, wenn ihm die konkrete Gläubigerforderung bekannt war oder bekannt sein musste.

**Modell:** `LesartErwerb`: Der Wortlaut erfasst die Einzelsache nicht, die Rechtsprechung bejaht die Anwendung analog; die Voraussetzung der Kenntnis der konkreten Forderung prüft das Modell vereinfachend wie die Kenntnis nach Abs 1 (`lesarten_erwerb_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1409 Abs 1 sagt „kannte oder kennen mußte“; die Kenntnis ist eine Tatsache (Eingabe), das Kennenmüssen eine Wertung (Eingabe, `offen` möglich).
* § 1409 Abs 1 Satz 2 sagt „insoweit frei, als er ... schon so viel berichtigt hat, wie der Wert ... beträgt“; das Modell rechnet den Rahmen als Wert des Übernommenen abzüglich des schon Berichtigten, nicht unter null.
* § 1409 Abs 2 sagt „soweit er nicht beweist“; das Modell nimmt den Beweis als Tatsache (Eingabe). Der Kreis der nahen Angehörigen (§ 32 IO) wird nicht geprüft.
* § 1409 Abs 3 sagt „zum Nachteile der Gläubiger“; das Modell gibt für sonstige Vereinbarungen `none`.
* § 1409a sagt „haftet nicht nach § 1409 Abs. 1 und 2“; ob andere Haftungsgründe bleiben (etwa vertragliche Übernahme, RS0125194), sagt der Wortlaut nicht; das Modell trifft nur die Aussage zu § 1409.

## Befunde

* **§ 1409 Abs 1: Der Erwerber haftet, wenn die Norm anwendbar ist und er die Schuld kannte oder kennen musste (`haftet_gdw`); ein feststehender Ausschluss schlägt eine offene Anwendung (`feststehend_schlaegt_offen`); die Haftung ist durch den Wert des Übernommenen abzüglich des schon Berichtigten begrenzt (`haftung_nie_ueber_rahmen`, `haftung_null_bei_ausschoepfung`).**
* **§ 1409 Abs 2: Ein naher Angehöriger haftet, wenn er den Entlastungsbeweis nicht erbringt (`naher_angehoeriger_haftet_ohne_beweis`).**
* **§ 1409 Abs 3: Eine nachteilige Vereinbarung ist den Gläubigern gegenüber unwirksam (`nachteilige_vereinbarung_unwirksam`).**
* **§ 1409a: Wer im Weg der Zwangsvollstreckung, eines Insolvenzverfahrens oder einer Überwachung erwirbt, haftet nicht nach § 1409 Abs 1 und 2 (`gerichtlicher_erwerb_haftet_nicht`).**
* **Spannungen: Wortlaut und Rechtsprechung weichen nur bei Pacht, Einzelsache und Nicht-Geldschulden ab (`lesarten_erwerb_weichen_nur_ab`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Die fortdauernde Haftung des Veräußerers wird nicht berechnet; sie bleibt nach dem Wortlaut unberührt. (3) „Insoweit“ in Abs 1 Satz 2 wird als Obergrenze der Haftung gelesen. (4) Die Einzelsache wird in der Lesart der Rechtsprechung wie ein Vermögen behandelt; die Voraussetzung der Kenntnis der konkreten Forderung prüft das Modell vereinfachend wie die Kenntnis nach Abs 1.

## Nicht modelliert

* § 1409 Abs 1: der Begriff des Unternehmens und die Abgrenzung von Teilübertragungen (RS0010033, RS0010048), die Rechtsfolgen für Dienstverhältnisse (RS0112978, siehe Modul AVRAG.Betriebsuebergang), die Wirkung der Verjährungsunterbrechung (RS0107355), die Miterben (RS0015489), die unverbücherten Rechte (RS0003028, RS0013593).
* § 1409 Abs 2: der Begriff des nahen Angehörigen (§ 32 IO).
* § 1409a: die Einzelheiten der Erwerbstatbestände und sonstige Haftungsgründe (RS0125194).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1409, 1409a ABGB, OGH RS0033168, RS0010033 | `lesarten_erwerb_weichen_nur_ab`, `haftet_gdw`, `haftung_nie_ueber_rahmen`, `nachteilige_vereinbarung_unwirksam`

namespace AustrianLawLean.ABGB.Unternehmenserwerb

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Anwendbarkeit (§ 1409 Abs 1 ABGB) -/

/-- Art des Erwerbs: Übernahme eines Vermögens oder Unternehmens, Übernahme eines Betriebs im Pachtweg oder Übergabe einer einzelnen, im Wesentlichen das ganze Vermögen darstellenden Sache. -/
inductive Erwerbsform where
  | vermoegenOderUnternehmen
  | betriebImPachtweg
  | einzelsacheGanzesVermoegen
  deriving DecidableEq, Repr

/-- Art der Schuld: Geldverpflichtung oder andere Schuld. -/
inductive Schuldart where
  | geld
  | andere
  deriving DecidableEq, Repr

/-- Zwei Lesarten: Wortlaut und Rechtsprechung (RS0054838: nur Geldverpflichtungen; RS0033168: nicht bei Pacht; RS0125157: analog bei Einzelsache). -/
inductive LesartErwerb where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist § 1409 Abs 1 auf Erwerbsform und Schuldart anwendbar? -/
def erwerbAnwendbar (l : LesartErwerb) (f : Erwerbsform) (s : Schuldart) : Wertung :=
  let form : Wertung :=
    match f with
    | .vermoegenOderUnternehmen => ja
    | .betriebImPachtweg => (match l with
                             | .wortlaut => offen
                             | .rechtsprechung => nein)
    | .einzelsacheGanzesVermoegen => (match l with
                                      | .wortlaut => nein
                                      | .rechtsprechung => ja)
  let schuld : Wertung :=
    match s with
    | .geld => ja
    | .andere => (match l with
                  | .wortlaut => ja
                  | .rechtsprechung => nein)
  und form schuld

/-- **Befund (Spannungen zu § 1409):** Die Lesarten weichen genau bei einer Nicht-Geldschuld des Vermögens oder Unternehmens, bei der Pacht und bei einer Geldschuld der Einzelsache ab. -/
theorem lesarten_erwerb_weichen_nur_ab (f : Erwerbsform) (s : Schuldart) :
    erwerbAnwendbar .wortlaut f s ≠ erwerbAnwendbar .rechtsprechung f s ↔
      ((f = .vermoegenOderUnternehmen ∧ s = .andere) ∨ f = .betriebImPachtweg ∨ (f = .einzelsacheGanzesVermoegen ∧ s = .geld)) := by
  cases f <;> cases s <;> simp [erwerbAnwendbar, und]

/-! ## Haftung dem Grunde nach (§§ 1409, 1409a ABGB) -/

/-- Ein Erwerb: Form und Schuldart, gerichtlicher Erwerb nach § 1409a, naher Angehöriger des Veräußerers (§ 1409 Abs 2), ob der Erwerber die Schuld bei der Übergabe kannte, ob er sie kennen musste
    (Wertung) und ob der nahe Angehörige beweist, dass ihm die Schulden weder bekannt waren noch bekannt sein mussten. -/
structure Erwerb where
  form : Erwerbsform
  schuld : Schuldart
  gerichtlicherErwerb : Bool
  naherAngehoeriger : Bool
  kannteSchuld : Bool
  kennenMusste : Wertung
  entlastungsbeweisErbracht : Bool
  deriving DecidableEq, Repr

/-- Kenntnis nach Abs 1 und Abs 2: Ein naher Angehöriger haftet, soweit er nicht beweist, dass ihm die Schulden weder bekannt waren noch bekannt sein mussten; sonst kommt es auf Kenntnis oder
    Kennenmüssen an. -/
def kenntnisW (e : Erwerb) : Wertung :=
  if e.naherAngehoeriger then (if e.entlastungsbeweisErbracht then nein else ja)
  else if e.kannteSchuld then ja
  else e.kennenMusste

/-- Haftet der Erwerber nach § 1409 Abs 1 und 2 (`ja`), nicht (`nein`) oder ist das offen? Nach § 1409a haftet nicht, wer im Weg einer Zwangsvollstreckung, eines Insolvenzverfahrens oder einer
    Überwachung erwirbt. Sonst müssen Anwendbarkeit und Kenntnis feststehen; ein feststehender Mangel schlägt Offenes. -/
def haftetNach1409 (l : LesartErwerb) (e : Erwerb) : Wertung :=
  if e.gerichtlicherErwerb then nein
  else und (erwerbAnwendbar l e.form e.schuld) (kenntnisW e)

/-- **Befund (§ 1409a):** Wer im Weg eines Zwangsvollstreckungs-, Insolvenzverfahrens oder einer Überwachung erwirbt, haftet nicht nach § 1409 Abs 1 und 2. -/
theorem gerichtlicher_erwerb_haftet_nicht (l : LesartErwerb) (e : Erwerb) (h : e.gerichtlicherErwerb = true) :
    haftetNach1409 l e = nein := by
  simp [haftetNach1409, h]

/-- **Befund (§ 1409 Abs 1, 2):** Der Erwerber haftet genau, wenn kein gerichtlicher Erwerb vorliegt, die Anwendbarkeit und die Kenntnis feststehen. -/
theorem haftet_gdw (l : LesartErwerb) (e : Erwerb) :
    haftetNach1409 l e = ja ↔ (e.gerichtlicherErwerb = false ∧ erwerbAnwendbar l e.form e.schuld = ja ∧ kenntnisW e = ja) := by
  unfold haftetNach1409
  cases e.gerichtlicherErwerb <;> cases h1 : erwerbAnwendbar l e.form e.schuld <;> cases h2 : kenntnisW e <;> simp [und]

/-- **Befund (§ 1409 Abs 1):** Steht ein Ausschluss fest (Anwendbarkeit verneint, keine Kenntnis), ist das Ergebnis „nein“, auch wenn die andere Voraussetzung offen ist. -/
theorem feststehend_schlaegt_offen (l : LesartErwerb) (e : Erwerb) (h : e.gerichtlicherErwerb = false)
    (g : erwerbAnwendbar l e.form e.schuld = nein ∨ kenntnisW e = nein) : haftetNach1409 l e = nein := by
  unfold haftetNach1409
  rw [h]
  rcases g with g | g <;> cases h2 : kenntnisW e <;> cases h3 : erwerbAnwendbar l e.form e.schuld <;> simp_all [und]

/-- **Befund (§ 1409 Abs 2):** Ein naher Angehöriger, der den Entlastungsbeweis nicht erbringt, haftet, soweit die Norm anwendbar ist. -/
theorem naher_angehoeriger_haftet_ohne_beweis (l : LesartErwerb) (e : Erwerb) (g : e.gerichtlicherErwerb = false)
    (n : e.naherAngehoeriger = true) (b : e.entlastungsbeweisErbracht = false) (a : erwerbAnwendbar l e.form e.schuld = ja) :
    haftetNach1409 l e = ja := by
  simp [haftetNach1409, g, a, kenntnisW, n, b, und]

/-! ## Umfang und Vereinbarungen (§ 1409 Abs 1 Satz 2, Abs 3 ABGB) -/

/-- § 1409 Abs 1 Satz 2: Die Haftung ist durch den Wert des übernommenen Vermögens oder Unternehmens begrenzt: Der Erwerber wird frei, soweit er an solchen Schulden schon so viel berichtigt hat, wie der
    Wert beträgt (Beträge in Cent). -/
def haftungsrahmenCent (wertCent schonBerichtigtCent : Nat) : Nat := wertCent - schonBerichtigtCent

/-- Betrag, für den der Erwerber einer bestimmten Schuld haftet: höchstens die Schuld und höchstens der verbleibende Rahmen. -/
def haftungsbetragCent (schuldCent wertCent schonBerichtigtCent : Nat) : Nat :=
  min schuldCent (haftungsrahmenCent wertCent schonBerichtigtCent)

/-- **Befund (§ 1409 Abs 1 Satz 2):** Die Haftung übersteigt weder die Schuld noch den Wert des Übernommenen. -/
theorem haftung_nie_ueber_rahmen (s w b : Nat) :
    haftungsbetragCent s w b ≤ s ∧ haftungsbetragCent s w b ≤ w := by
  simp only [haftungsbetragCent, haftungsrahmenCent]
  omega

/-- **Befund (§ 1409 Abs 1 Satz 2):** Hat der Erwerber schon so viel berichtigt, wie der Wert beträgt, haftet er nicht mehr; mit einem Cent weniger haftet er noch mit höchstens einem Cent. -/
theorem haftung_null_bei_ausschoepfung (s w : Nat) :
    haftungsbetragCent s w w = 0 ∧ (0 < w → haftungsbetragCent s w (w - 1) = min s 1) := by
  constructor
  · simp [haftungsbetragCent, haftungsrahmenCent]
  · intro h
    simp only [haftungsbetragCent, haftungsrahmenCent]
    have : w - (w - 1) = 1 := by omega
    rw [this]

/-- § 1409 Abs 3: Entgegenstehende Vereinbarungen zwischen Veräußerer und Übernehmer zum Nachteil der Gläubiger sind diesen gegenüber unwirksam (`some false`); für sonstige Vereinbarungen sagt der
    Wortlaut nichts (`none`). -/
def vereinbarungWirksamGegenGlaeubiger (nachteilig : Bool) : Option Bool :=
  if nachteilig then some false else none

/-- **Befund (§ 1409 Abs 3):** Eine nachteilige Vereinbarung ist den Gläubigern gegenüber unwirksam. -/
theorem nachteilige_vereinbarung_unwirksam :
    vereinbarungWirksamGegenGlaeubiger true = some false ∧ vereinbarungWirksamGegenGlaeubiger false = none := by
  simp [vereinbarungWirksamGegenGlaeubiger]

/-- Beispiele: Käufer eines Unternehmens, der eine Geldschuld bei der Übergabe kannte, haftet; kannte er sie nicht und musste er sie nicht kennen, nicht; beim Erwerb in der Versteigerung nicht; ein
    naher Angehöriger ohne Beweis haftet; im Pachtweg: Wortlaut offen, Rechtsprechung nein. Wert 1000, schon 400 berichtigt, Schuld 800: Haftung 600; schon 1000 berichtigt: 0. -/
theorem unternehmenserwerb_beispiele :
    haftetNach1409 .wortlaut ⟨.vermoegenOderUnternehmen, .geld, false, false, true, nein, false⟩ = ja ∧
    haftetNach1409 .wortlaut ⟨.vermoegenOderUnternehmen, .geld, false, false, false, nein, false⟩ = nein ∧
    haftetNach1409 .wortlaut ⟨.vermoegenOderUnternehmen, .geld, false, false, false, offen, false⟩ = offen ∧
    haftetNach1409 .wortlaut ⟨.vermoegenOderUnternehmen, .geld, true, false, true, ja, false⟩ = nein ∧
    haftetNach1409 .wortlaut ⟨.vermoegenOderUnternehmen, .geld, false, true, false, nein, false⟩ = ja ∧
    haftetNach1409 .wortlaut ⟨.vermoegenOderUnternehmen, .geld, false, true, false, nein, true⟩ = nein ∧
    haftetNach1409 .wortlaut ⟨.betriebImPachtweg, .geld, false, false, true, ja, false⟩ = offen ∧
    haftetNach1409 .rechtsprechung ⟨.betriebImPachtweg, .geld, false, false, true, ja, false⟩ = nein ∧
    haftetNach1409 .rechtsprechung ⟨.vermoegenOderUnternehmen, .andere, false, false, true, ja, false⟩ = nein ∧
    haftetNach1409 .rechtsprechung ⟨.einzelsacheGanzesVermoegen, .geld, false, false, true, ja, false⟩ = ja ∧
    haftungsbetragCent 800 1000 400 = 600 ∧ haftungsbetragCent 800 1000 1000 = 0 := by
  decide

end AustrianLawLean.ABGB.Unternehmenserwerb
