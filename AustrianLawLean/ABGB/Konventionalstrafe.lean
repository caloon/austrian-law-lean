import AustrianLawLean.Grundlagen.Wertung

/-!
# Konventionalstrafe: Vereinbarung, Erfüllung daneben, richterliche Mäßigung, Mehrschaden (§ 1336 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1336 (`NOR40070132`, Überschrift „Bedingung des Vergütungsvertrages (Conventional-Strafe)“). Die Mäßigung von Angeld und Reugeld im Verbrauchergeschäft (§ 7 KSchG, sinngemäß nach § 1336 Abs 2) steht im Modul KSchG.Angeld; dort ist § 1336 Abs 2 nur zitiert, hier wird er modelliert.

Zitate:
* **§ 1336 Abs 1 ABGB:** „Die vertragschließenden Teile können eine besondere Übereinkunft treffen, daß auf den Fall des entweder gar nicht oder nicht auf gehörige Art oder zu spät erfüllten Versprechens ein bestimmter Geld- oder anderer Betrag entrichtet werden solle (§ 912). Der Schuldner erlangt mangels besonderer Vereinbarung nicht das Recht, sich durch Bezahlung des Vergütungsbetrages von der Erfüllung zu befreien. Wurde die Konventionalstrafe für die Nichteinhaltung der Erfüllungszeit oder des Erfüllungsortes versprochen, so kann sie neben der Erfüllung gefordert werden.“
* **§ 1336 Abs 2 ABGB:** „In allen Fällen ist der Vergütungsbetrag, wenn er vom Schuldner als übermäßig erwiesen wird, von dem Richter, allenfalls nach Einvernehmung von Sachverständigen, zu mäßigen.“
* **§ 1336 Abs 3 ABGB:** „Der Gläubiger kann neben einer Konventionalstrafe den Ersatz eines diese übersteigenden Schadens geltend machen. Ist der Schuldner ein Verbraucher im Sinne des § 1 Abs. 1 Z 2 und Abs. 3 KSchG, so muss dies im Einzelnen ausgehandelt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1336" --text --anzahl 10`: 166 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0017471** (`ECLI:AT:OGH0002:1981:RS0017471`, 1 Ob 725/80, 7 Ob 503/82 und weitere, zuletzt 1 Ob 120/25s): »Wurde eine Konventionalstrafe nicht ausdrücklich auch für den Fall unverschuldeter Nichterfüllung vereinbart, ist sie nur bei Verschulden zu zahlen; mangelndes Verschulden hat der Nichterfüllende zu beweisen«. Ebenso **RS0016558** (`ECLI:AT:OGH0002:1950:RS0016558`, zuletzt 7 Ob 176/24v): »Ein Vergütungsbetrag ist im Zweifel nur bei verschuldeter Nichterfüllung des Vertrages zu bezahlen. Der Verfall der Vertragsstrafe kann aber auch für den Fall vereinbart werden, dass kein allgemeiner Haftungsgrund vorliegt.« Siehe Spannungen.
* **OGH RS0032103** (`ECLI:AT:OGH0002:1952:RS0032103`, 2 Ob 749/52, 1 Ob 318/53 und weitere, zuletzt 2 Ob 66/26h): »Die Bezahlung der Konventionalstrafe ist vom Eintritt oder dem Nachweis eines Schadens nicht abhängig.« **RS0029839** (`ECLI:AT:OGH0002:1993:RS0029839`, zuletzt 2 Ob 66/26h): Dass aus der Verletzung einer Konkurrenzklausel kein fassbarer Schaden erwachsen ist, führe nicht zum Entfall der Konventionalstrafe, »weil sie auch der Verstärkung und Befestigung der Verpflichtung dienen soll«.
* **OGH RS0032138** (`ECLI:AT:OGH0002:1973:RS0032138`, 2 Ob 144/73, 4 Ob 586/76 und weitere, zuletzt 5 Ob 32/25d): »Eine Übermäßigkeit der Vertragsstrafe liegt insbesonders dann vor, wenn der erlittene Schaden unverhältnismäßig kleiner ist als der bedungene Vergütungsbetrag.« **RS0016913** (`ECLI:AT:OGH0002:1983:RS0016913`, 1 Ob 581/83, 1 Ob 546/84 und weitere, zuletzt 1 Ob 145/26v): Bei der Angemessenheitskontrolle nach § 879 Abs 3 sei objektiv auf den Zeitpunkt des Vertragsabschlusses abzustellen; bei einer Konventionalstrafe komme es darauf an, ob sich die Höhe an jenem durchschnittlichen Schaden orientiert, der nach der Schätzung eines redlichen Beobachters normalerweise eintritt; »Ist im konkreten Fall nur ein geringerer oder gar kein Schaden eingetreten, bilden die Bestimmungen über das richterliche Mäßigungsrecht das Regulativ.«
* **OGH RS0032156** (`ECLI:AT:OGH0002:1966:RS0032156`, 5 Ob 300/66, 6 Ob 44/69 und weitere, zuletzt 5 Ob 32/25d): »Die Vertragsstrafe kann nicht unter die Höhe des tatsächlichen Schadens herabgesetzt werden.« Siehe Spannungen.
* **OGH RS0032013** (`ECLI:AT:OGH0002:1976:RS0032013`, 4 Ob 587/76, 4 Ob 586/76 und weitere, zuletzt 5 Ob 32/25d): »Die Vertragsstrafe ist ein pauschalierter Schadenersatz, der an die Stelle des Schadenersatzes wegen Nichterfüllung oder Schlechterfüllung tritt.« **RS0108739** (`ECLI:AT:OGH0002:1997:RS0108739`, 6 Ob 271/97i, zuletzt 2 Ob 66/26h): Der durch die vereinbarte Vertragsstrafe pauschalierte Verzögerungsschaden könne nur dann neben Nichterfüllungsschäden begehrt werden, wenn die zu ersetzenden Interessen nicht ident sind. Nicht modelliert.
* **OGH RS0016563** (`ECLI:AT:OGH0002:1975:RS0016563`, 7 Ob 188/75, 7 Ob 559/84 und weitere, zuletzt 1 Ob 177/24x): »Konventionalstrafe und Verzugszinsen können auch nebeneinander vereinbart werden; eine solche Vereinbarung wird nur durch § 879 ABGB begrenzt.« Nicht modelliert.

## Spannungen

### Konventionalstrafe ist nach der Rechtsprechung im Zweifel nur bei Verschulden zu zahlen
**Art:** Ergänzung

**Wortlaut:** § 1336 Abs 1 „auf den Fall des entweder gar nicht oder nicht auf gehörige Art oder zu spät erfüllten Versprechens ein bestimmter Geld- oder anderer Betrag entrichtet werden solle“ (`NOR40070132`): Der Wortlaut knüpft die Strafe an die Nichterfüllung, nicht an Verschulden.

**Rechtsprechung:** OGH RS0017471 (`ECLI:AT:OGH0002:1981:RS0017471`): »Wurde eine Konventionalstrafe nicht ausdrücklich auch für den Fall unverschuldeter Nichterfüllung vereinbart, ist sie nur bei Verschulden zu zahlen«; ebenso RS0016558.

**Modell:** `LesartStrafeVerschulden` führt beide: Nach dem Wortlaut genügt die Nichterfüllung, nach der Rechtsprechung braucht es Verschulden, wenn nichts anderes vereinbart ist. Sie weichen nur ab, wenn die Nichterfüllung unverschuldet war und die Strafe nicht ausdrücklich auch für diesen Fall vereinbart wurde (`lesarten_strafe_verschulden_weichen_nur_ab`).

### Mäßigung nie unter den tatsächlichen Schaden
**Art:** Einschränkung

**Wortlaut:** § 1336 Abs 2 „In allen Fällen ist der Vergütungsbetrag, wenn er vom Schuldner als übermäßig erwiesen wird, von dem Richter, allenfalls nach Einvernehmung von Sachverständigen, zu mäßigen.“ (`NOR40070132`): Der Wortlaut nennt keine Untergrenze der Mäßigung.

**Rechtsprechung:** OGH RS0032156 (`ECLI:AT:OGH0002:1966:RS0032156`): »Die Vertragsstrafe kann nicht unter die Höhe des tatsächlichen Schadens herabgesetzt werden.«

**Modell:** `LesartUntergrenze` führt beide: Nach dem Wortlaut gilt der vom Richter gemäßigte Betrag, nach der Rechtsprechung mindestens der tatsächliche Schaden (höchstens der vereinbarte Betrag). Sie weichen nur ab, wenn der gemäßigte Betrag unter dem tatsächlichen Schaden liegt (`lesarten_untergrenze_weichen_nur_ab`). Das Zusammenspiel mit RS0032138 (Mäßigung liegt vor allem bei unverhältnismäßig kleinem Schaden nahe) lässt der Rechtssatz offen.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1336 Abs 1 Satz 3 sagt, die Strafe für Zeit oder Ort könne „neben der Erfüllung gefordert werden“; für andere Strafen sagt der Wortlaut nichts. Das Modell gibt dann `none` zurück und entscheidet nicht.
* § 1336 Abs 1 Satz 2 sagt „mangels besonderer Vereinbarung“ kein Befreiungsrecht; bei Vereinbarung sagt der Wortlaut nichts über Voraussetzungen. Das Modell gibt dann `none`.
* § 1336 Abs 2 nennt „übermäßig“ ohne Maßstab; RS0032138 und RS0016913 nennen Anhaltspunkte, die als Wertung (`uebermaessig`) Eingabe bleiben.
* § 1336 Abs 3 Satz 1 sagt „den Ersatz eines diese übersteigenden Schadens“; das Modell rechnet den Mehrschaden als Schaden minus Strafe, nicht unter null. Ob der Mehrschaden gegenüber dem gemäßigten oder dem vereinbarten Betrag gerechnet wird, sagt der Wortlaut nicht; das Modell rechnet gegenüber dem geschuldeten Strafbetrag.
* § 1336 Abs 3 Satz 2 sagt „im Einzelnen ausgehandelt“; eine Rechtsprechung dazu wurde nicht gelesen. Das Modell nimmt das Aushandeln als Tatsache (Eingabe).

## Befunde

* **§ 1336 Abs 1: Die Strafe ist geschuldet, wenn sie vereinbart ist und der Fall eintritt; nach der Rechtsprechung im Zweifel nur bei Verschulden (`geschuldet_gdw`, `lesarten_strafe_verschulden_weichen_nur_ab`); die Erfüllung neben der Strafe nur bei Zeit oder Ort (`neben_erfuellung_gdw`); ohne Vereinbarung kein Befreiungsrecht (`befreiung_ohne_vereinbarung_nein`).**
* **§ 1336 Abs 2: Gemäßigt wird nur, was als übermäßig erwiesen ist (`maessigung_gdw`); der zu zahlende Betrag übersteigt nie den vereinbarten (`betrag_nie_ueber_strafe`), ohne Mäßigung wird der volle Betrag unabhängig vom Schaden geschuldet (`ohne_maessigung_voller_betrag`); nach der Rechtsprechung nie unter dem tatsächlichen Schaden, soweit dieser den vereinbarten Betrag nicht übersteigt (`betrag_mindestens_schaden`).**
* **§ 1336 Abs 3: Neben der Strafe kann der übersteigende Schaden verlangt werden, gegenüber Verbrauchern nur, wenn das im Einzelnen ausgehandelt wurde (`mehrschaden_geltend_gdw`, `gesamt_ist_max_bei_mehrschaden`, `verbraucher_nicht_ausgehandelt_nur_strafe`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Die Übermäßigkeit ist eine Wertung als Eingabe; den gemäßigten Betrag setzt der Richter, das Modell nimmt ihn als Eingabe. (3) Nach Mäßigung wird der Mehrschaden gegenüber dem geschuldeten (gemäßigten) Betrag gerechnet.

## Nicht modelliert

* § 1336 Abs 1: das Verhältnis zu Reugeld und Angeld (§§ 908, 909; im Modul KSchG.Angeld für Verbraucher nur die Mäßigung), die Strafe als Verstärkung der Verpflichtung (RS0029839) und die Abgrenzung zum pauschalierten Schadenersatz (RS0032013), das Nebeneinander mit Verzugszinsen (RS0016563) und mit Nichterfüllungsschäden (RS0108739), die Sittenwidrigkeit nach § 879 und die Angemessenheitskontrolle (RS0016913); die Beweislast für mangelndes Verschulden (RS0017471).
* § 1336 Abs 2: der Maßstab der Übermäßigkeit im Einzelnen (RS0032138, RS0016913), die Mitwirkung von Sachverständigen (Wortlaut), die Verbraucherklauseln (§ 6 Abs 1 Z 13 KSchG).
* § 1336 Abs 3: die Einzelheiten des Aushandelns (Wortlaut „im Einzelnen ausgehandelt“), der Verbraucherbegriff (§ 1 KSchG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1336 ABGB, OGH RS0017471, RS0016558, RS0032103, RS0029839, RS0032138, RS0016913 | `geschuldet_gdw`, `lesarten_strafe_verschulden_weichen_nur_ab`, `maessigung_gdw`, `betrag_nie_ueber_strafe`, `gesamt_ist_max_bei_mehrschaden`

namespace AustrianLawLean.ABGB.Konventionalstrafe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vereinbarung und Fälligkeit (§ 1336 Abs 1 ABGB) -/

/-- Zwei Lesarten der Voraussetzungen der Strafe: Nach dem Wortlaut genügt die Nichterfüllung, nach der Rechtsprechung (RS0017471, RS0016558) im Zweifel nur Verschulden. -/
inductive LesartStrafeVerschulden where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist die Konventionalstrafe geschuldet? `vereinbart`: eine Strafe für den eingetretenen Fall ist vereinbart; `fall`: das Versprechen wurde gar nicht, nicht gehörig oder zu spät
    erfüllt; `verschuldet`: Die Nichterfüllung ist verschuldet; `auchUnverschuldetVereinbart`: Die Strafe gilt nach der Vereinbarung ausdrücklich auch bei unverschuldeter Nichterfüllung. -/
def geschuldet (l : LesartStrafeVerschulden) (vereinbart fall verschuldet auchUnverschuldetVereinbart : Bool) : Bool :=
  vereinbart && fall &&
    (match l with
     | .wortlaut => true
     | .rechtsprechung => verschuldet || auchUnverschuldetVereinbart)

/-- **Befund (§ 1336 Abs 1):** Die Strafe ist geschuldet, wenn sie vereinbart und der Fall eingetreten ist; nach der Rechtsprechung außerdem bei Verschulden oder ausdrücklicher Vereinbarung auch für Unverschuldetes. -/
theorem geschuldet_gdw (l : LesartStrafeVerschulden) (v f s a : Bool) :
    geschuldet l v f s a = true ↔
      v = true ∧ f = true ∧ (l = .wortlaut ∨ s = true ∨ a = true) := by
  cases l <;> simp [geschuldet, and_assoc]

/-- **Befund (§ 1336 Abs 1):** Die Lesarten weichen nur ab, wenn Strafe vereinbart und Fall eingetreten sind, die Nichterfüllung unverschuldet ist und die Strafe nicht ausdrücklich auch für diesen Fall vereinbart wurde. -/
theorem lesarten_strafe_verschulden_weichen_nur_ab (v f s a : Bool) :
    geschuldet .wortlaut v f s a ≠ geschuldet .rechtsprechung v f s a ↔
      (v = true ∧ f = true ∧ s = false ∧ a = false) := by
  cases v <;> cases f <;> cases s <;> cases a <;> simp [geschuldet]

/-- Zweck der Strafe: Nichteinhaltung der Erfüllungszeit oder des Erfüllungsortes oder ein anderer Zweck. -/
inductive Strafzweck where
  | zeitOderOrt
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1336 Abs 1 Satz 3: Die Strafe für Zeit oder Ort kann neben der Erfüllung gefordert werden (`some true`); für andere Strafen sagt der Wortlaut nichts (`none`). -/
def nebenErfuellung (z : Strafzweck) : Option Bool :=
  match z with
  | .zeitOderOrt => some true
  | .sonstiger => none

/-- **Befund (§ 1336 Abs 1 Satz 3):** Nur bei der Strafe für Zeit oder Ort sagt das Gesetz, dass sie neben der Erfüllung gefordert werden kann. -/
theorem neben_erfuellung_gdw (z : Strafzweck) :
    nebenErfuellung z = some true ↔ z = .zeitOderOrt := by
  cases z <;> simp [nebenErfuellung]

/-- § 1336 Abs 1 Satz 2: Ohne besondere Vereinbarung kann sich der Schuldner nicht durch Bezahlung der Strafe von der Erfüllung befreien (`some false`); bei Vereinbarung sagt der Wortlaut
    nichts über die Voraussetzungen (`none`). -/
def befreiungsrecht (besondereVereinbarung : Bool) : Option Bool :=
  if besondereVereinbarung then none else some false

/-- **Befund (§ 1336 Abs 1 Satz 2):** Ohne Vereinbarung gibt es kein Befreiungsrecht. -/
theorem befreiung_ohne_vereinbarung_nein : befreiungsrecht false = some false := by
  simp [befreiungsrecht]

/-! ## Mäßigung (§ 1336 Abs 2 ABGB) -/

/-- Muss gemäßigt werden? Wenn die Strafe übermäßig ist (Wertung) und der Schuldner das erwiesen hat. -/
def maessigung (uebermaessig : Wertung) (erwiesen : Bool) : Wertung :=
  und uebermaessig (ofBool erwiesen)

/-- **Befund (§ 1336 Abs 2):** Gemäßigt wird genau, wenn die Übermäßigkeit bejaht und erwiesen ist; ist sie verneint oder nicht erwiesen, wird nicht gemäßigt, auch wenn die andere Voraussetzung offen ist. -/
theorem maessigung_gdw (u : Wertung) (e : Bool) :
    (maessigung u e = ja ↔ u = ja ∧ e = true) ∧ (u = nein → maessigung u e = nein) ∧ (e = false → maessigung u e = nein) := by
  cases u <;> cases e <;> simp [maessigung, und, ofBool]

/-- Zwei Lesarten der Untergrenze: Nach dem Wortlaut gilt der vom Richter gemäßigte Betrag, nach RS0032156 nie weniger als der tatsächliche Schaden (soweit dieser den vereinbarten Betrag
    nicht übersteigt). -/
inductive LesartUntergrenze where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Zu zahlender Betrag nach der Mäßigung: vereinbarte Strafe, tatsächlicher Schaden, vom Richter gemäßigter Betrag. Der gemäßigte Betrag wird durch den vereinbarten begrenzt („mäßigen“). -/
def zuZahlenCent (l : LesartUntergrenze) (strafeCent schadenCent gemaessigtCent : Nat) : Nat :=
  match l with
  | .wortlaut => min strafeCent gemaessigtCent
  | .rechtsprechung => max (min strafeCent gemaessigtCent) (min strafeCent schadenCent)

/-- **Befund (§ 1336 Abs 2):** Der zu zahlende Betrag übersteigt nie die vereinbarte Strafe. -/
theorem betrag_nie_ueber_strafe (l : LesartUntergrenze) (s a g : Nat) : zuZahlenCent l s a g ≤ s := by
  cases l <;> simp [zuZahlenCent] <;> omega

/-- **Befund (§ 1336 Abs 2):** Wird nicht gemäßigt (der Richter setzt den vereinbarten Betrag an), ist der volle Betrag zu zahlen, gleich wie hoch der Schaden ist, auch ohne Schaden (RS0032103). -/
theorem ohne_maessigung_voller_betrag (l : LesartUntergrenze) (s a : Nat) : zuZahlenCent l s a s = s := by
  cases l <;> simp [zuZahlenCent] <;> omega

/-- **Befund (§ 1336 Abs 2, nach RS0032156):** Nach der Rechtsprechung liegt der Betrag nie unter dem tatsächlichen Schaden, soweit dieser den vereinbarten Betrag nicht übersteigt. -/
theorem betrag_mindestens_schaden (s a g : Nat) (h : a ≤ s) : a ≤ zuZahlenCent .rechtsprechung s a g := by
  simp [zuZahlenCent]
  omega

/-- **Befund (§ 1336 Abs 2):** Die Lesarten weichen nur ab, wenn der gemäßigte Betrag unter dem tatsächlichen Schaden (höchstens aber der Strafe) liegt. -/
theorem lesarten_untergrenze_weichen_nur_ab (s a g : Nat) :
    zuZahlenCent .wortlaut s a g ≠ zuZahlenCent .rechtsprechung s a g ↔ g < min s a := by
  simp [zuZahlenCent]
  omega

/-! ## Mehrschaden (§ 1336 Abs 3 ABGB) -/

/-- Kann der Gläubiger neben der Strafe den übersteigenden Schaden geltend machen? Gegenüber Verbrauchern nur, wenn das im Einzelnen ausgehandelt wurde. -/
def mehrschadenGeltend (verbraucher ausgehandelt : Bool) : Bool := !verbraucher || ausgehandelt

/-- **Befund (§ 1336 Abs 3):** Der Mehrschaden ist geltend zu machen, wenn der Schuldner kein Verbraucher ist oder das Geltendmachen ausgehandelt wurde. -/
theorem mehrschaden_geltend_gdw (v a : Bool) : mehrschadenGeltend v a = true ↔ v = false ∨ a = true := by
  cases v <;> cases a <;> simp [mehrschadenGeltend]

/-- Gesamtanspruch in Cent: Strafe, bei zulässigem Mehrschaden zuzüglich des die Strafe übersteigenden Schadens (nicht unter null). -/
def gesamtCent (strafeCent schadenCent : Nat) (geltend : Bool) : Nat :=
  strafeCent + (if geltend then schadenCent - strafeCent else 0)

/-- **Befund (§ 1336 Abs 3):** Mit zulässigem Mehrschaden ist der Gesamtanspruch das Größere aus Strafe und Schaden. -/
theorem gesamt_ist_max_bei_mehrschaden (s a : Nat) : gesamtCent s a true = max s a := by
  simp [gesamtCent]
  omega

/-- **Befund (§ 1336 Abs 3):** Gegenüber einem Verbraucher, bei dem das Geltendmachen nicht ausgehandelt wurde, gebührt nur die Strafe. -/
theorem verbraucher_nicht_ausgehandelt_nur_strafe (s a : Nat) :
    gesamtCent s a (mehrschadenGeltend true false) = s := by
  simp [gesamtCent, mehrschadenGeltend]

/-- Beispiele: Strafe 1000, Schaden 1500: Gesamtanspruch 1500, gegenüber nichtausgehandeltem Verbraucher 1000; Schaden 400: bleibt bei 1000; Mäßigung: Strafe 1000, Schaden 600, Richter
    setzt 300 an: nach dem Wortlaut 300, nach der Rechtsprechung 600; setzt er 700 an: beide 700; kein Schaden und keine Mäßigung: 1000. -/
theorem strafe_beispiele :
    gesamtCent 1000 1500 (mehrschadenGeltend false false) = 1500 ∧ gesamtCent 1000 1500 (mehrschadenGeltend true false) = 1000 ∧
    gesamtCent 1000 400 true = 1000 ∧
    zuZahlenCent .wortlaut 1000 600 300 = 300 ∧ zuZahlenCent .rechtsprechung 1000 600 300 = 600 ∧
    zuZahlenCent .wortlaut 1000 600 700 = 700 ∧ zuZahlenCent .rechtsprechung 1000 600 700 = 700 ∧
    zuZahlenCent .rechtsprechung 1000 0 1000 = 1000 ∧ zuZahlenCent .rechtsprechung 1000 5000 300 = 1000 := by
  decide

end AustrianLawLean.ABGB.Konventionalstrafe
