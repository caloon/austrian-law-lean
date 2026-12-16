import AustrianLawLean.Grundlagen.Wertung

/-!
# Prokura: Umfang, Zeichnung, Widerruf und Eintragung (§§ 50 bis 53 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 50 (`NOR40069812`), § 51 (`NOR40069813`), § 52 (`NOR40069814`), § 53 (`NOR40069815`).

Die §§ 50 bis 53 regeln, was die Prokura Dritten gegenüber bedeutet: ihren unbeschränkbaren Umfang (§ 50), die Zeichnung des Prokuristen (§ 51), Widerruf, Übertragung und Tod des Unternehmers (§ 52) und die Anmeldung zum Firmenbuch (§ 53). Wer Prokura erteilen kann und was sie ist, regeln die §§ 48 und 49 UGB (anderes Paket, hier weder importiert noch verlinkt). Die Handlungsvollmacht der §§ 54 bis 58 steht im Modul `HandlungsvollmachtLaden`; dort wird auch die Zeichnung des Handlungsbevollmächtigten (§ 57) mit der hier definierten `Zeichnung` geprüft. Die Vertretungsmacht der Gesellschafter einer offenen Gesellschaft (§ 126 Abs 2 und 3, entsprechend § 50 Abs 1 bis 3) verwendet die Regeln dieses Moduls im Modul `OGGewinnVertretung`.

Zitate:
* **§ 50 UGB:**
  * § 50 Abs 1: „Eine Beschränkung des Umfanges der Prokura ist Dritten gegenüber unwirksam.“
  * § 50 Abs 2: „Dies gilt insbesondere von der Beschränkung, daß die Prokura nur für gewisse Geschäfte oder gewisse Arten von Geschäften oder nur unter gewissen Umständen oder für eine gewisse Zeit oder an einzelnen Orten ausgeübt werden soll.“
  * § 50 Abs 3 Satz 1: „Eine Beschränkung der Prokura auf den Betrieb einer von mehreren Niederlassungen des Unternehmers ist Dritten gegenüber nur wirksam, wenn die Niederlassungen unter verschiedenen Firmen betrieben werden.“
  * § 50 Abs 3 Satz 2: „Eine Verschiedenheit der Firmen im Sinne dieser Vorschrift wird auch dadurch begründet, daß für eine Zweigniederlassung der Firma ein Zusatz beigefügt wird, der sie als Firma der Zweigniederlassung bezeichnet.“
* **§ 51 UGB:**
  * § 51: „Der Prokurist hat in der Weise zu zeichnen, daß er der Firma seinen Namen mit einem die Prokura andeutenden Zusatze beifügt.“
* **§ 52 UGB:**
  * § 52 Abs 1: „Die Prokura ist ohne Rücksicht auf das der Erteilung zu Grunde liegende Rechtsverhältnis jederzeit widerruflich, unbeschadet des Anspruchs auf die vertragsmäßige Vergütung.“
  * § 52 Abs 2: „Die Prokura ist nicht übertragbar.“
  * § 52 Abs 3: „Die Prokura erlischt nicht durch den Tod des Unternehmers.“
* **§ 53 UGB:**
  * § 53 Abs 1 Satz 1: „Die Erteilung der Prokura ist vom Unternehmer zur Eintragung in das Firmenbuch anzumelden.“
  * § 53 Abs 1 Satz 2: „Ist die Prokura als Gesamtprokura erteilt, so muß auch dies zur Eintragung angemeldet werden.“
  * § 53 Abs 2: „Der Prokurist hat seine Namensunterschrift mit einem die Prokura andeutenden Zusatz zur Aufbewahrung bei Gericht zu zeichnen.“
  * § 53 Abs 3: „Das Erlöschen der Prokura ist in gleicher Weise wie die Erteilung zur Eintragung anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: „UGB §50“, „UGB §51“, „UGB §52“ und „UGB §53“ je 0 Treffer; das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH. Zu § 126 UGB (entsprechende Anwendung von § 50) und zur Eintragungsfähigkeit der Prokura steht ein Rechtssatz im Modul `OGGewinnVertretung`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 50 Abs 1: „Dritten gegenüber“: Der Text sagt nichts über die Wirkung einer Beschränkung im Innenverhältnis zwischen Unternehmer und Prokurist; das Modell trifft dazu keine Aussage (der Ergebnistyp heißt `Wirkung` und gilt nur Dritten gegenüber).
* § 50 Abs 3 Satz 1: „nur wirksam, wenn“ nennt eine notwendige Bedingung. Das Modell gibt bei verschiedenen Firmen „wirksam“, weil der Text keine weitere Voraussetzung nennt und § 50 Abs 1 der Beschränkung dann nicht entgegensteht; eine Gegenlesart, die weitere Voraussetzungen verlangt, ist nicht belegt.
* § 50 Abs 3 Satz 2: Der Zusatz, der eine Niederlassung als Firma der Zweigniederlassung bezeichnet, begründet die Verschiedenheit nur, wenn er auf einer Seite steht; tragen beide Niederlassungen den Zusatz bei gleicher Firma, sind die Firmen gleich (Annahme).
* § 52 Abs 1: „unbeschadet des Anspruchs auf die vertragsmäßige Vergütung“: Die Höhe nennt der Text nicht; sie ist Eingabe (`ProkuraUmfangWiderruf.widerruf_beispiele`).
* § 53 Abs 3: „in gleicher Weise wie die Erteilung“: Das Modell nimmt den Unternehmer als Anmeldepflichtigen und, anders als bei der Erteilung, keine Zeichnung der Unterschrift an (Abs 2 knüpft nur an die Erteilung an).
* § 53 Abs 1 Satz 2: Die Anmeldung der Gesamtprokura tritt zur Anmeldung der Erteilung hinzu („auch dies“); das Modell gibt beide Pflichten nebeneinander.

## Befunde

* **Beschränkungen des Umfangs sind Dritten gegenüber unwirksam, die Niederlassungsbeschränkung nur bei verschiedenen Firmen (`ProkuraUmfangWiderruf.wirkung_beispiele`, `ProkuraUmfangWiderruf.umfang_nie_wirksam`).**
* **Zeichnung des Prokuristen mit Firma, Namen und Prokurazusatz (`ProkuraUmfangWiderruf.zeichnung_beispiele`).**
* **Widerruf unabhängig vom Grundverhältnis, Vergütung bleibt, keine Übertragung, kein Erloeschen durch Tod (`ProkuraUmfangWiderruf.widerruf_beispiele`, `ProkuraUmfangWiderruf.widerruf_unabhaengig_vom_grundverhaeltnis`, `ProkuraUmfangWiderruf.uebertragung_beispiele`, `ProkuraUmfangWiderruf.tod_beispiele`).**
* **Anmeldepflichten bei Erteilung, Gesamtprokura und Erloeschen mit dem jeweils Pflichtigen (`ProkuraUmfangWiderruf.anmeldepflichten_beispiele`).**

**Annahmen:** (1) Ob eine Beschränkung den „Umfang“ betrifft und welche Art sie hat, ist feststehende Eingabe. (2) Firmen werden als Zeichenketten verglichen; ob zwei Bezeichnungen dieselbe Firma sind, ist Eingabe. (3) Beträge sind Cent. (4) Anmeldepflichtiger beim Erloeschen ist der Unternehmer (Abs 3, „in gleicher Weise“).

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 27 Mutanten, 27 gültig, 26 getötet, 1 überlebt. Der Überlebende vertauscht in `wirkungGegenDritte` die Argumente von `firmenVerschieden`; er ist gleichwertig, weil `firmen_verschieden_symmetrisch` die Symmetrie beweist. Satz ohne brechenden Mutanten: `widerruf_unabhaengig_vom_grundverhaeltnis` (allgemeine Aussage über einen bewusst wirkungslosen Parameter, der zur Kennzeichnung mit Unterstrich benannt ist). Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 50 bis 53 sind einer Definition zugeordnet. Das Firmenbuchverfahren selbst (Zuständigkeit, Eintragung, Wirkung der Eintragung) regeln andere Vorschriften; hier ist nur die Anmeldepflicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.ProkuraUmfangWiderruf

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 50: Unbeschränkbarkeit -/

/-- Die Arten der Umfangsbeschränkung, die § 50 Abs 2 nennt, und sonstige Beschränkungen des Umfangs (Abs 1). -/
inductive Umfangsbeschraenkung where
  /-- Prokura nur für gewisse Geschäfte. -/
  | gewisseGeschaefte
  /-- Prokura nur für gewisse Arten von Geschäften. -/
  | gewisseGeschaeftsarten
  /-- Prokura nur unter gewissen Umständen. -/
  | gewisseUmstaende
  /-- Prokura nur für eine gewisse Zeit. -/
  | gewisseZeit
  /-- Prokura nur an einzelnen Orten. -/
  | einzelneOrte
  /-- Eine andere Beschränkung des Umfangs. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Niederlassung des Unternehmers mit ihrer Firma; `zweigZusatz` sagt, ob der Firma ein Zusatz beigefügt ist, der sie als Firma der
    Zweigniederlassung bezeichnet. -/
structure Niederlassung where
  /-- Die Firma der Niederlassung (ohne den Zweigzusatz). -/
  firma : String
  /-- Ob der Firma ein Zusatz beigefügt ist, der sie als Firma der Zweigniederlassung bezeichnet. -/
  zweigZusatz : Bool
  deriving DecidableEq, Repr

/-- § 50 Abs 3: Die Niederlassungen werden unter verschiedenen Firmen betrieben, wenn die Firmen verschieden sind (Satz 1) oder wenn für eine
    Zweigniederlassung der Firma ein Zusatz beigefügt wird, der sie als Firma der Zweigniederlassung bezeichnet (Satz 2): `zweigZusatz` auf einer
    Seite, aber nicht auf der anderen.
    @key p50/abs3/satz1, p50/abs3/satz2 -/
def firmenVerschieden (a b : Niederlassung) : Bool :=
  a.firma != b.firma || a.zweigZusatz != b.zweigZusatz

/-- Was beschränkt werden soll: der Umfang der Prokura nach einer Art, oder die Prokura auf den Betrieb einer von mehreren Niederlassungen. -/
inductive Gegenstand where
  /-- Beschränkung des Umfangs (Abs 1 und 2). -/
  | umfang (art : Umfangsbeschraenkung)
  /-- Beschränkung auf den Betrieb der Niederlassung `a`, wenn der Unternehmer auch die Niederlassung `b` betreibt (Abs 3). -/
  | niederlassung (a b : Niederlassung)
  deriving DecidableEq, Repr

/-- Wirkung einer Beschränkung Dritten gegenüber. -/
inductive Wirkung where
  /-- Die Beschränkung gilt Dritten gegenüber. -/
  | wirksam
  /-- Die Beschränkung ist Dritten gegenüber unwirksam. -/
  | unwirksam
  deriving DecidableEq, Repr

/-- § 50 Abs 1 und 2: Eine Beschränkung des Umfangs der Prokura, insbesondere auf gewisse Geschäfte, Geschäftsarten, Umstände, eine Zeit oder Orte, ist
    Dritten gegenüber unwirksam. Abs 3: Die Beschränkung auf den Betrieb einer von mehreren Niederlassungen ist nur wirksam, wenn die Niederlassungen unter
    verschiedenen Firmen betrieben werden (`firmenVerschieden`).
    @key p50/abs1, p50/abs2, p50/abs3/satz1 -/
def wirkungGegenDritte : Gegenstand → Wirkung
  | .umfang _ => .unwirksam
  | .niederlassung a b => if firmenVerschieden a b then .wirksam else .unwirksam

/-- Beispielfirma. -/
def hauptsitz : Niederlassung := { firma := "Huber KG", zweigZusatz := false }

/-- Zweigniederlassung mit gleicher Firma, mit und ohne Zweigzusatz, und mit anderer Firma. -/
def zweigOhneZusatz : Niederlassung := { firma := "Huber KG", zweigZusatz := false }
def zweigMitZusatz : Niederlassung := { firma := "Huber KG", zweigZusatz := true }
def zweigAndereFirma : Niederlassung := { firma := "Huber Wien KG", zweigZusatz := false }

theorem wirkung_beispiele :
    -- jede Art der Umfangsbeschränkung ist unwirksam
    wirkungGegenDritte (.umfang .gewisseGeschaefte) = .unwirksam ∧
    wirkungGegenDritte (.umfang .gewisseGeschaeftsarten) = .unwirksam ∧
    wirkungGegenDritte (.umfang .gewisseUmstaende) = .unwirksam ∧
    wirkungGegenDritte (.umfang .gewisseZeit) = .unwirksam ∧
    wirkungGegenDritte (.umfang .einzelneOrte) = .unwirksam ∧
    wirkungGegenDritte (.umfang .sonstige) = .unwirksam ∧
    -- Niederlassung: gleiche Firma unwirksam, verschiedene Firma oder Zweigzusatz wirksam (beidseitig)
    wirkungGegenDritte (.niederlassung hauptsitz zweigOhneZusatz) = .unwirksam ∧
    wirkungGegenDritte (.niederlassung hauptsitz zweigAndereFirma) = .wirksam ∧
    -- die andere Firma entscheidet allein, auch mit Zweigzusatz
    wirkungGegenDritte (.niederlassung hauptsitz { zweigAndereFirma with zweigZusatz := true }) = .wirksam ∧
    zweigAndereFirma.zweigZusatz = false ∧
    wirkungGegenDritte (.niederlassung hauptsitz zweigMitZusatz) = .wirksam ∧
    wirkungGegenDritte (.niederlassung zweigMitZusatz hauptsitz) = .wirksam ∧
    -- beide mit demselben Zusatz bei gleicher Firma: gleiche Firma
    wirkungGegenDritte (.niederlassung zweigMitZusatz zweigMitZusatz) = .unwirksam := by
  decide

/-- Jede Beschränkung des Umfangs ist unwirksam, gleich welcher Art. -/
theorem umfang_nie_wirksam (art : Umfangsbeschraenkung) : wirkungGegenDritte (.umfang art) = .unwirksam := rfl

/-- Die Firmen sind verschieden, gleich in welcher Reihenfolge man sie prüft. -/
theorem firmen_verschieden_symmetrisch (a b : Niederlassung) : firmenVerschieden a b = firmenVerschieden b a := by
  rcases a with ⟨f1, z1⟩
  rcases b with ⟨f2, z2⟩
  unfold firmenVerschieden
  by_cases h : f1 = f2
  · subst h
    cases z1 <;> cases z2 <;> simp
  · have h' : f2 ≠ f1 := fun e => h e.symm
    have e1 : (f1 != f2) = true := bne_iff_ne.mpr h
    have e2 : (f2 != f1) = true := bne_iff_ne.mpr h'
    simp [e1, e2]

/-! ## § 51: Zeichnung des Prokuristen -/

/-- Die Bestandteile einer Zeichnung: Firma, Name und Zusätze, die ein Prokuraverhältnis (§ 51) oder ein Vollmachtsverhältnis (§ 57) ausdrücken. -/
structure Zeichnung where
  /-- Der Zeichnende hat der Firma seinen Namen beigefügt: die Firma ist Teil der Zeichnung. -/
  firmaBeigefuegt : Bool
  /-- Der Name des Zeichnenden steht dabei. -/
  nameBeigefuegt : Bool
  /-- Ein Zusatz, der die Prokura andeutet. -/
  prokuraZusatz : Bool
  /-- Ein Zusatz, der das Vollmachtsverhältnis (Handlungsvollmacht) ausdrückt. -/
  vollmachtsZusatz : Bool
  deriving DecidableEq, Repr

/-- § 51: Der Prokurist hat in der Weise zu zeichnen, dass er der Firma seinen Namen mit einem die Prokura andeutenden Zusatz beifügt. Das Ergebnis sagt nur,
    ob die Zeichnung der Vorschrift entspricht; eine Rechtsfolge der abweichenden Zeichnung nennt § 51 nicht.
    @key p51/t1 -/
def zeichnungEntsprichtP51 (z : Zeichnung) : Bool := z.firmaBeigefuegt && z.nameBeigefuegt && z.prokuraZusatz

theorem zeichnung_beispiele :
    zeichnungEntsprichtP51 ⟨true, true, true, false⟩ = true ∧
    -- jedes fehlende Merkmal verfehlt die Vorschrift
    zeichnungEntsprichtP51 ⟨false, true, true, false⟩ = false ∧
    zeichnungEntsprichtP51 ⟨true, false, true, false⟩ = false ∧
    zeichnungEntsprichtP51 ⟨true, true, false, false⟩ = false ∧
    -- ein Vollmachtszusatz ersetzt den Prokurazusatz nicht
    zeichnungEntsprichtP51 ⟨true, true, false, true⟩ = false := by
  decide

/-! ## § 52: Widerruf, Übertragung, Tod -/

/-- Die Folge eines Widerrufs: die Prokura endet, der Vergütungsanspruch bleibt in Höhe der vertragsmäßigen Vergütung (Cent). -/
structure Widerrufsfolge where
  /-- Die Prokura ist beendet. -/
  prokuraEndet : Bool
  /-- Der Anspruch auf die vertragsmäßige Vergütung (Cent). -/
  verguetungsanspruch : Nat
  deriving DecidableEq, Repr

/-- § 52 Abs 1: Die Prokura ist ohne Rücksicht auf das der Erteilung zugrunde liegende Rechtsverhältnis (Dienstvertrag, Auftrag, ...) jederzeit widerruflich,
    unbeschadet des Anspruchs auf die vertragsmäßige Vergütung. Das Grundverhältnis (`_vertragSchliesstWiderrufAus`: eine Abrede, die den Widerruf ausschließen
    soll) ist unerheblich, und das zeigt `widerruf_unabhaengig_vom_grundverhaeltnis`.
    @key p52/abs1 -/
def widerruf (_vertragSchliesstWiderrufAus : Bool) (vertraglicheVerguetung : Nat) : Widerrufsfolge :=
  { prokuraEndet := true, verguetungsanspruch := vertraglicheVerguetung }

theorem widerruf_beispiele :
    widerruf false 500000 = ⟨true, 500000⟩ ∧ widerruf true 500000 = ⟨true, 500000⟩ ∧ widerruf false 0 = ⟨true, 0⟩ := by
  decide

/-- Eine Abrede im Grundverhältnis ändert am Widerruf nichts. -/
theorem widerruf_unabhaengig_vom_grundverhaeltnis (v : Nat) : widerruf true v = widerruf false v := rfl

/-- § 52 Abs 2: Die Prokura ist nicht übertragbar; auch die Zustimmung des Unternehmers (`_unternehmerStimmtZu`) ändert daran nichts (anders als bei der
    Handlungsvollmacht, § 58 Abs 2, Modul `HandlungsvollmachtLaden`).
    @key p52/abs2 -/
def uebertragbar (_unternehmerStimmtZu : Bool) : Bool := false

theorem uebertragung_beispiele : uebertragbar false = false ∧ uebertragbar true = false := by decide

/-- § 52 Abs 3: Die Prokura erlischt nicht durch den Tod des Unternehmers. Andere Erloeschensgründe regelt die Vorschrift nicht (`nichtGeregelt`);
    der Widerruf endet sie (Abs 1).
    @key p52/abs3 -/
inductive Erloeschen where
  /-- Die Prokura erlischt. -/
  | erlischt
  /-- Die Prokura erlischt nicht. -/
  | bleibt
  /-- Die Vorschrift sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Ereignisse, nach denen § 52 fragt. -/
inductive Ereignis where
  /-- Der Unternehmer stirbt. -/
  | todDesUnternehmers
  /-- Die Prokura wird widerrufen. -/
  | widerruf
  /-- Ein anderes Ereignis. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Erloeschen nach § 52 Abs 1 und 3. -/
def erlischtBei : Ereignis → Erloeschen
  | .todDesUnternehmers => .bleibt
  | .widerruf => .erlischt
  | .sonstiges => .nichtGeregelt

theorem tod_beispiele :
    erlischtBei .todDesUnternehmers = .bleibt ∧ erlischtBei .widerruf = .erlischt ∧ erlischtBei .sonstiges = .nichtGeregelt := by
  decide

/-! ## § 53: Anmeldung -/

/-- Was zum Firmenbuch anzumelden oder bei Gericht zu zeichnen ist. -/
inductive Anmeldegegenstand where
  /-- Die Erteilung der Prokura (Abs 1 Satz 1). -/
  | erteilung
  /-- Die Erteilung als Gesamtprokura (Abs 1 Satz 2). -/
  | gesamtprokura
  /-- Die Namensunterschrift mit Prokurazusatz zur Aufbewahrung bei Gericht (Abs 2). -/
  | zeichnungDerUnterschrift
  /-- Das Erloeschen der Prokura (Abs 3). -/
  | erloeschen
  deriving DecidableEq, Repr

/-- Wer die Pflicht trifft. -/
inductive Pflichtiger where
  /-- Der Unternehmer. -/
  | unternehmer
  /-- Der Prokurist. -/
  | prokurist
  deriving DecidableEq, Repr

/-- Das Ereignis, das eine Pflicht auslöst. -/
inductive Prokuraereignis where
  /-- Die Prokura wird erteilt; `gesamtprokura` sagt, ob als Gesamtprokura. -/
  | erteilt (gesamtprokura : Bool)
  /-- Die Prokura erlischt. -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 53: Die Erteilung ist vom Unternehmer zur Eintragung anzumelden (Abs 1 Satz 1), bei Gesamtprokura auch dies (Satz 2); der Prokurist hat seine
    Namensunterschrift mit einem die Prokura andeutenden Zusatz bei Gericht zu zeichnen (Abs 2); das Erloeschen ist in gleicher Weise wie die Erteilung
    zur Eintragung anzumelden (Abs 3), hier durch den Unternehmer.
    @key p53/abs1/satz1, p53/abs1/satz2, p53/abs2, p53/abs3 -/
def anmeldepflichten : Prokuraereignis → List (Anmeldegegenstand × Pflichtiger)
  | .erteilt gesamt =>
      [(.erteilung, .unternehmer)] ++ (if gesamt then [(.gesamtprokura, .unternehmer)] else []) ++
        [(.zeichnungDerUnterschrift, .prokurist)]
  | .erloschen => [(.erloeschen, .unternehmer)]

theorem anmeldepflichten_beispiele :
    anmeldepflichten (.erteilt false) = [(.erteilung, .unternehmer), (.zeichnungDerUnterschrift, .prokurist)] ∧
    anmeldepflichten (.erteilt true) =
      [(.erteilung, .unternehmer), (.gesamtprokura, .unternehmer), (.zeichnungDerUnterschrift, .prokurist)] ∧
    anmeldepflichten .erloschen = [(.erloeschen, .unternehmer)] := by
  decide

end AustrianLawLean.UGB.ProkuraUmfangWiderruf
