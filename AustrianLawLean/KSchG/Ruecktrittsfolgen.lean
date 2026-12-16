import AustrianLawLean.Grundlagen.Wertung

/-!
# Folgen des Rücktritts und Rücktritt bei Vorauszahlungskäufen (§§ 4, 27 KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 4 (`NOR12039268`) und § 27 (`NOR12031509`). Verweise: § 1000 Abs 1 ABGB (`NOR40117762`).

Zitate:
* **§ 4 Abs 1 KSchG:** „Tritt der Verbraucher nach § 3 oder § 3a vom Vertrag zurück, so hat Zug um Zug 1. der Unternehmer
  alle empfangenen Leistungen samt gesetzlichen Zinsen vom Empfangstag an zurückzuerstatten und den vom Verbraucher auf die
  Sache gemachten notwendigen und nützlichen Aufwand zu ersetzen, 2. der Verbraucher die empfangenen Leistungen
  zurückzustellen und dem Unternehmer ein angemessenes Entgelt für die Benützung, einschließlich einer Entschädigung für
  eine damit verbundene Minderung des gemeinen Wertes der Leistung, zu zahlen; die Übernahme der Leistungen in die Gewahrsame
  des Verbrauchers ist für sich allein nicht als Wertminderung anzusehen.“
* **§ 4 Abs 2 KSchG:** „Ist die Rückstellung der vom Unternehmer bereits erbrachten Leistungen unmöglich oder untunlich,
  so hat der Verbraucher dem Unternehmer deren Wert zu vergüten, soweit sie ihm zum klaren und überwiegenden Vorteil
  gereichen.“
* **§ 4 Abs 3 KSchG:** „Die Abs. 1 und 2 lassen Schadenersatzansprüche unberührt.“
* **§ 27 KSchG:** „Von einem Vertrag über die Lieferung einer beweglichen körperlichen Sache, mit dem sich der Verbraucher
  verpflichtet, den Kaufpreis in Teilbeträgen vorauszuzahlen, kann er zurücktreten, sofern die Ware bloß durch Erklärung der
  Vertragspartner bestimmbar oder der Preis nicht nach den Preisverhältnissen zur Zeit der Vertragsschließung festgelegt und
  solange der Vertrag nicht beiderseits vollständig erfüllt ist. Für die Rückstellung bereits erbrachter Leistungen gilt der
  § 4 sinngemäß.“
* **§ 1000 Abs 1 ABGB:** „An Zinsen, die ohne Bestimmung der Höhe vereinbart worden sind oder aus dem Gesetz gebühren, sind,
  sofern gesetzlich nicht anderes bestimmt ist, vier vom Hundert auf ein Jahr zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §4"` (1 Treffer) und `ris.py judikatur "KSchG §27"` (5 Treffer), alle mit Text
gelesen.
* **§ 4 Abs 2, OGH RS0065450** (`ECLI:AT:OGH0002:1982:RS0065450`, 3 Ob 669/82, 24. 11. 1982): Besteht kein Rücktrittsrecht von einem
  Kaufvertrag, weil der Verkäufer nicht als Unternehmer handelte oder der Verbraucher die Verbindung selbst angebahnt hat, »so ist
  dennoch ein Rücktritt von dem mit dem gewerbsmäßigen Immobilienmakler geschlossenen Geschäft möglich«; dann müsse es, weil die
  Leistung des Maklers erbracht und nicht rückstellbar sei, »zu einer Vergütung nach § 4 Abs 2 KSchG kommen, soweit die Leistung
  dem Verbraucher zum klaren und überwiegenden Vorteil gereicht«. Das Modell bildet die Vergütung als `wertersatz` ab.
* **§ 27, OGH RS0114404** (`ECLI:AT:OGH0002:2000:RS0114404`, 7 Ob 23/00h, 27. 9. 2000; zuletzt 1 Ob 190/16x): »§ 27 KSchG räumt dem
  Käufer bei Vorauszahlungskäufen, bei denen der Käufer den Kaufpreis in Teilbeträgen vorauszuzahlen hat, dann ein Rücktrittsrecht
  ein, wenn entweder die Ware bloß durch Erklärung der Vertragspartner bestimmbar (1. Fall) oder der Preis nicht nach den
  Preisverhältnissen zur Zeit der Vertragsschließung festgelegt ist (2. Fall). Dieses Rücktrittsrecht besteht bis zur vollständigen
  Erfüllung des Vertrages.«
* **§ 27, 1. Fall, OGH RS0114406** (7 Ob 23/00h): »Für den Anwendungsbereich des § 27 KSchG 1. Fall ist ohne Belang, ob der Käufer oder
  der Verkäufer das Recht hat, den zu liefernden Kaufgegenstand zu konkretisieren.«
* **§ 27, 2. Fall, OGH RS0114408** (7 Ob 23/00h): Der zweite Fall gelange dort zur Anwendung, wo im Ansparvertrag »zwar Waren und ein
  Pauschalkaufpreis bestimmt sind, aber gleichzeitig festgelegt wird, dass dem Käufer das Recht zusteht, an deren Stelle andere
  Waren zu beziehen, ohne dass für diese ein Kaufpreis festgelegt wird«.
* **§ 27, OGH RS0131330** (`ECLI:AT:OGH0002:2017:RS0131330`, 1 Ob 190/16x, 16. 3. 2017): »§ 27 KSchG [...] ist auf Fremdwährungskredite
  nicht, auch nicht analog, anwendbar.« Das Modell bildet das als Gegenstand `fremdwaehrungskredit` ab; die Entscheidung bestätigt den Wortlaut („Lieferung einer beweglichen körperlichen Sache“) und schließt zusätzlich die Analogie aus.
* **§ 27, OGH RS0114405** (7 Ob 23/00h): Das Rücktrittsrecht diene dazu, dem Konsumenten »in einer spezifischen Vertragssituation allein
  schon wegen der mangelnden Bestimmtheit des Austauschverhältnisses und der Leistungen eine Auflösung des Vertrages zu ermöglichen«
  (Zweck; nicht modelliert).

## Spannungen

Keine belegt. RS0131330 (kein Rücktrittsrecht bei Fremdwährungskrediten) bestätigt, was der Wortlaut des § 27 („Vertrag über die
Lieferung einer beweglichen körperlichen Sache“) ohnehin sagt, und schließt auch die analoge Anwendung aus; das ist eine Quelle für
den Gegenstand des Vertrags, keine Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Gewahrsame allein mindert den Wert nicht (`gewahrsam_allein_keine_wertminderung`)**, Zinsen laufen ab dem Empfangstag und sind
  ohne vergangene Tage null (`zinsen_ohne_tage_null`, `zinsen_monoton_in_tagen`).
* **Wertersatz nach Abs 2 nur bei unmöglicher oder untunlicher Rückstellung und klarem und überwiegendem Vorteil
  (`wertersatz_kein_vorteil`, `wertersatz_rueckstellung_moeglich`, `wertersatz_nie_ueber_wert`).** Steht eine der beiden Voraussetzungen
  fest nicht vor, ist der Wertersatz null, auch wenn die andere offen ist (feststehend schlägt offen); sind beide gegeben, ist der volle Wert
  zu vergüten. Eine Entscheidung offener Wertungen verändert einen bereits bestimmten Wertersatz nicht (`wertersatz_bestimmt_bleibt`).
* **§ 27: Das Recht besteht nur bis zur beiderseits vollständigen Erfüllung und braucht Teilzahlung und einen der beiden Fälle
  (`vorauszahlungskauf_grenzen`, `erfuellt_kein_ruecktritt`, `erster_fall_genuegt`, `zweiter_fall_genuegt`).** Es gibt keines, wenn die Ware
  bestimmt und der Preis nach den Preisverhältnissen bei Vertragsschluss festgelegt ist (`beide_fest_kein_ruecktritt`), und keines für
  Fremdwährungskredite.
* **Nicht-Leerheit:** `abrechnung_beispiel` rechnet einen Rücktritt mit Zinsen, Aufwand, Benützungsentgelt und Wertminderung;
  `vorauszahlung_beispiele` erreicht alle Ausgänge von § 27.

**Annahmen:** (1) Das Jahr hat 365 Tage und die Zinsen sind auf ganze Cent abgerundet; der Wortlaut „vier vom Hundert auf ein Jahr“
sagt dazu nichts (Anwendung). (2) Die Beträge des angemessenen Benützungsentgelts und der Wertminderung sind Eingaben (Wertungen des
Gerichts, hier schon als Beträge entschieden). (3) Ob die Rückstellung „unmöglich oder untunlich“ ist und die Leistungen zum „klaren und überwiegenden Vorteil“ gereichen, sind
Wertungen (`Wertung`); ob sie vorliegen, entscheidet der Aufrufer oder bleibt offen.

## Nicht modelliert

* § 4 Abs 1: Die Einrede „Zug um Zug“ im Prozess (Reihenfolge der Leistungen), die Frage, wie das angemessene Entgelt für die Benützung
  zu bemessen ist, und der Begriff des „gemeinen Wertes“ sind Beträge oder Wertungen, die der Aufrufer liefert.
* § 4 Abs 3: Schadenersatzansprüche bleiben unberührt; sie sind nicht berechnet.
* § 27: Die Abgrenzung der „beweglichen körperlichen Sache“ und die Frage, wann der Preis „nach den Preisverhältnissen zur Zeit der
  Vertragsschließung festgelegt“ ist, sind Tatsachen im Eingabefeld; der Fall des Ansparvertrags mit Austauschrecht (RS0114408) ist als
  Beispiel für den zweiten Fall genannt, die Auslegung im Einzelfall nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 27 KSchG (Rückabwicklung, Vorauszahlungskauf), § 1000 ABGB, OGH RS0065450, RS0114404, RS0131330 | `gewahrsam_allein_keine_wertminderung`, `wertersatz_nie_ueber_wert`, `wertersatz_bestimmt_bleibt`, `erster_fall_genuegt`, `fremdwaehrungskredit_kein_ruecktritt`

namespace AustrianLawLean.KSchG.Ruecktrittsfolgen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Rückabwicklung nach dem Rücktritt (§ 4 KSchG) -/

/-- § 1000 Abs 1 ABGB: gesetzliche Zinsen, vier vom Hundert auf ein Jahr (Annahme 1: 365 Tage, abgerundet auf ganze Cent). -/
def gesetzlicheZinsenCent (kapitalCent tage : Nat) : Nat := kapitalCent * 4 * tage / (100 * 365)

/-- Sachverhalt der Rückabwicklung nach einem Rücktritt nach § 3 oder § 3a (§ 4 Abs 1 und 2). Alle Felder sind Tatsachen oder
    Beträge des Falles; die Wertungen haben die Voreinstellung `offen`. -/
structure Rueckabwicklung where
  /-- Vom Unternehmer empfangene Leistungen des Verbrauchers in Cent (Abs 1 Z 1). -/
  empfangenCent : Nat
  /-- Tage seit dem Empfangstag (Abs 1 Z 1: „vom Empfangstag an“). -/
  tageSeitEmpfang : Nat
  /-- Notwendiger und nützlicher Aufwand des Verbrauchers auf die Sache in Cent (Abs 1 Z 1). -/
  aufwandCent : Nat
  /-- Angemessenes Entgelt für die Benützung in Cent (Abs 1 Z 2). -/
  benuetzungCent : Nat
  /-- Entschädigung für die Minderung des gemeinen Wertes in Cent (Abs 1 Z 2). -/
  wertminderungCent : Nat
  /-- Die Wertminderung besteht allein darin, dass die Leistungen in die Gewahrsame des Verbrauchers gelangt sind
      (Abs 1 Z 2 letzter Halbsatz). -/
  nurGewahrsam : Bool
  /-- Abs 2: Die Rückstellung der bereits vom Unternehmer erbrachten Leistungen ist unmöglich oder untunlich. -/
  rueckstellungUnmoeglichOderUntunlich : Wertung := .offen
  /-- Abs 2: Die Leistungen gereichen dem Verbraucher zum klaren und überwiegenden Vorteil. -/
  klarerUeberwiegenderVorteil : Wertung := .offen
  /-- Wert der vom Unternehmer erbrachten, nicht rückstellbaren Leistungen in Cent (Abs 2). -/
  wertCent : Nat := 0

/-- § 4 Abs 1 Z 1: Der Unternehmer erstattet die empfangenen Leistungen samt gesetzlichen Zinsen vom Empfangstag an und ersetzt
    den notwendigen und nützlichen Aufwand. -/
def zuerstatten (r : Rueckabwicklung) : Nat :=
  r.empfangenCent + gesetzlicheZinsenCent r.empfangenCent r.tageSeitEmpfang + r.aufwandCent

/-- § 4 Abs 1 Z 2 letzter Halbsatz: Die Übernahme in die Gewahrsame ist für sich allein keine Wertminderung. -/
def wertminderungAnzusetzen (r : Rueckabwicklung) : Nat :=
  if r.nurGewahrsam then 0 else r.wertminderungCent

/-- § 4 Abs 1 Z 2: angemessenes Entgelt für die Benützung einschließlich Entschädigung für die Wertminderung. -/
def entgeltBenuetzung (r : Rueckabwicklung) : Nat := r.benuetzungCent + wertminderungAnzusetzen r

/-- § 4 Abs 2 mit den beiden Wertungen als Eingabe: `some 0` heißt, es ist nichts zu vergüten (eine Voraussetzung fehlt fest);
    `some wert` heißt, der Wert ist zu vergüten; `none` heißt, das hängt von einer offenen Wertung ab. -/
def wertersatzW (unmoeglichUntunlich klarerVorteil : Wertung) (wertCent : Nat) : Option Nat :=
  match und unmoeglichUntunlich klarerVorteil with
  | .ja => some wertCent
  | .nein => some 0
  | .offen => none

/-- § 4 Abs 2: Wertersatz für nicht rückstellbare Leistungen (siehe `wertersatzW`). -/
def wertersatz (r : Rueckabwicklung) : Option Nat :=
  wertersatzW r.rueckstellungUnmoeglichOderUntunlich r.klarerUeberwiegenderVorteil r.wertCent

/-- Saldo der Abrechnung in Cent: Was der Unternehmer dem Verbraucher mehr schuldet, als dieser ihm schuldet (negativ: der Verbraucher
    schuldet mehr). `none`, solange der Wertersatz nach Abs 2 offen ist. -/
def saldoZugunstenVerbraucher (r : Rueckabwicklung) : Option Int :=
  (wertersatz r).map fun w => (zuerstatten r : Int) - ((entgeltBenuetzung r + w : Nat) : Int)

/-- Befund (§ 4 Abs 1 Z 2): Beruht die Wertminderung allein auf der Übernahme in die Gewahrsame, wird sie nicht angesetzt. -/
theorem gewahrsam_allein_keine_wertminderung (r : Rueckabwicklung) (h : r.nurGewahrsam = true) :
    wertminderungAnzusetzen r = 0 := by
  simp [wertminderungAnzusetzen, h]

/-- Befund (§ 4 Abs 1 Z 2), Gegenstück: Ohne diese Einschränkung wird die ganze Wertminderung angesetzt. -/
theorem sonst_ganze_wertminderung (r : Rueckabwicklung) (h : r.nurGewahrsam = false) :
    wertminderungAnzusetzen r = r.wertminderungCent := by
  simp [wertminderungAnzusetzen, h]

/-- Befund (§ 4 Abs 1 Z 1): Ohne vergangene Tage seit dem Empfangstag fallen keine Zinsen an. -/
theorem zinsen_ohne_tage_null (k : Nat) : gesetzlicheZinsenCent k 0 = 0 := by
  simp [gesetzlicheZinsenCent]

/-- Befund (§ 4 Abs 1 Z 1): Je länger der Empfang zurückliegt, desto mehr Zinsen (nie weniger). -/
theorem zinsen_monoton_in_tagen (k t t' : Nat) (h : t ≤ t') :
    gesetzlicheZinsenCent k t ≤ gesetzlicheZinsenCent k t' := by
  unfold gesetzlicheZinsenCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Befund (§ 4 Abs 1 Z 1): Der Unternehmer erstattet mindestens das Empfangene. -/
theorem zuerstatten_mindestens_empfangen (r : Rueckabwicklung) : r.empfangenCent ≤ zuerstatten r := by
  unfold zuerstatten; omega

/-- Befund (§ 4 Abs 2): Ohne klaren und überwiegenden Vorteil ist nichts zu vergüten, gleichgültig, ob die Rückstellung
    unmöglich ist. -/
theorem wertersatz_kein_vorteil (u : Wertung) (n : Nat) : wertersatzW u .nein n = some 0 := by
  cases u <;> rfl

/-- Befund (§ 4 Abs 2): Ist die Rückstellung möglich und tunlich, ist nichts zu vergüten, gleichgültig, wie der Vorteil zu
    werten ist (feststehend schlägt offen). -/
theorem wertersatz_rueckstellung_moeglich (v : Wertung) (n : Nat) : wertersatzW .nein v n = some 0 := by
  cases v <;> rfl

/-- Befund (§ 4 Abs 2): Sind beide Voraussetzungen gegeben, ist der Wert zu vergüten. -/
theorem wertersatz_beide_voraussetzungen (n : Nat) : wertersatzW .ja .ja n = some n := rfl

/-- Befund (§ 4 Abs 2): Der Wertersatz ist nie höher als der Wert der Leistungen. -/
theorem wertersatz_nie_ueber_wert (u v : Wertung) (n w : Nat) (h : wertersatzW u v n = some w) : w ≤ n := by
  cases u <;> cases v <;> simp [wertersatzW, und] at h <;> omega

/-- Befund (§ 4 Abs 2): Der Wertersatz ist genau dann offen, wenn die Verknüpfung der Wertungen offen ist (er hängt dann an einer
    offenen Wertung und das Modell entscheidet nichts). -/
theorem wertersatz_offen_gdw (u v : Wertung) (n : Nat) : wertersatzW u v n = none ↔ und u v = .offen := by
  cases u <;> cases v <;> simp [wertersatzW, und]

/-- Satz (Monotonie): Ein bereits bestimmter Wertersatz bleibt, wie er ist, wenn man offene Wertungen entscheidet. -/
theorem wertersatz_bestimmt_bleibt (u u' v v' : Wertung) (n w : Nat) (hu : u ⊑ u') (hv : v ⊑ v')
    (h : wertersatzW u v n = some w) : wertersatzW u' v' n = some w := by
  cases u <;> cases u' <;> cases v <;> cases v' <;> simp_all [wertersatzW, und, Verfeinert]

/-- Beispiel: 1 000 Euro (100 000 Cent) wurden vor 90 Tagen gezahlt; der Verbraucher hatte 50 Euro Aufwand, schuldet 200 Euro für die
    Benützung und 100 Euro für die Wertminderung (keine bloße Gewahrsame); Rückstellung möglich. Zinsen: 100 000 · 4 · 90 / 36 500
    = 986 Cent (abgerundet). Der Unternehmer schuldet 100 000 + 986 + 5 000, der Verbraucher 20 000 + 10 000: Saldo 75 986 Cent
    zugunsten des Verbrauchers. Ist die Wertminderung nur Gewahrsame, steigt der Saldo um 10 000. Ist der Wertersatz offen,
    ist es auch der Saldo. -/
theorem abrechnung_beispiel :
    let r : Rueckabwicklung :=
      { empfangenCent := 100000, tageSeitEmpfang := 90, aufwandCent := 5000, benuetzungCent := 20000,
        wertminderungCent := 10000, nurGewahrsam := false, rueckstellungUnmoeglichOderUntunlich := .nein,
        wertCent := 40000 }
    gesetzlicheZinsenCent 100000 90 = 986 ∧ saldoZugunstenVerbraucher r = some 75986 ∧
      saldoZugunstenVerbraucher { r with nurGewahrsam := true } = some 85986 ∧
      saldoZugunstenVerbraucher { r with rueckstellungUnmoeglichOderUntunlich := .ja } = none ∧
      saldoZugunstenVerbraucher
        { r with rueckstellungUnmoeglichOderUntunlich := .ja, klarerUeberwiegenderVorteil := .ja } = some 35986 := by
  decide

/-! ## Rücktritt bei Vorauszahlungskäufen (§ 27 KSchG) -/

/-- Gegenstand des Vertrags (für OGH RS0131330). -/
inductive Gegenstand where
  /-- Lieferung einer beweglichen körperlichen Sache. -/
  | beweglicheSache
  /-- Ein endfälliger Fremdwährungskredit (RS0131330: § 27 gilt nicht, auch nicht analog). -/
  | fremdwaehrungskredit
  /-- Ein anderer Gegenstand (nicht abgefragt, vom Modell nicht beurteilt). -/
  | anderer
  deriving DecidableEq, Repr

/-- Sachverhalt eines Vorauszahlungskaufs (§ 27 Satz 1). Alle Felder sind Tatsachen. -/
structure Vorauszahlungskauf where
  gegenstand : Gegenstand
  /-- Der Verbraucher hat sich verpflichtet, den Kaufpreis in Teilbeträgen vorauszuzahlen. -/
  teilbetraegeVorauszuzahlen : Bool
  /-- 1. Fall: Die Ware ist bloß durch Erklärung der Vertragspartner bestimmbar (RS0114406: gleichgültig, wer konkretisiert). -/
  warePerErklaerungBestimmbar : Bool
  /-- 2. Fall: Der Preis ist nicht nach den Preisverhältnissen zur Zeit der Vertragsschließung festgelegt. -/
  preisNichtBeiAbschlussFestgelegt : Bool
  /-- Der Vertrag ist beiderseits vollständig erfüllt. -/
  beiderseitsVollstaendigErfuellt : Bool

/-- § 27 Satz 1 mit RS0114404 und RS0131330: Das Rücktrittsrecht besteht, wenn eine bewegliche Sache geliefert werden soll, der Preis
    in Teilbeträgen vorauszuzahlen ist, eine der beiden Unbestimmtheiten vorliegt und der Vertrag nicht beiderseits vollständig
    erfüllt ist. -/
def hatRuecktrittsrecht (v : Vorauszahlungskauf) : Bool :=
  decide (v.gegenstand = .beweglicheSache) && v.teilbetraegeVorauszuzahlen &&
    (v.warePerErklaerungBestimmbar || v.preisNichtBeiAbschlussFestgelegt) && !v.beiderseitsVollstaendigErfuellt

/-- Folge eines Vorauszahlungskaufs: kein Rücktrittsrecht, oder Rücktritt mit der Abrechnung nach § 4 (§ 27 Satz 2: „sinngemäß“;
    `none` heißt, die Abrechnung hängt an einer offenen Wertung). -/
inductive Folge27 where
  | keinRuecktritt
  | ruecktritt (saldo : Option Int)
  deriving DecidableEq, Repr

/-- § 27 Satz 2: Besteht das Recht, gilt für die Rückstellung bereits erbrachter Leistungen § 4 sinngemäß (hier: dieselbe
    Rechnung wie dort; ob jede Einzelheit des § 4 passt, ist nicht entschieden). -/
def folge (v : Vorauszahlungskauf) (r : Rueckabwicklung) : Folge27 :=
  if hatRuecktrittsrecht v then .ruecktritt (saldoZugunstenVerbraucher r) else .keinRuecktritt

/-- Befund (§ 27, RS0114404): Nach vollständiger Erfüllung durch beide Seiten besteht kein Rücktrittsrecht. -/
theorem erfuellt_kein_ruecktritt (v : Vorauszahlungskauf) (h : v.beiderseitsVollstaendigErfuellt = true) :
    hatRuecktrittsrecht v = false := by
  simp [hatRuecktrittsrecht, h]

/-- Befund (§ 27, RS0114404, RS0114406): Der erste Fall allein genügt, wenn die übrigen Voraussetzungen vorliegen. -/
theorem erster_fall_genuegt (v : Vorauszahlungskauf) (hg : v.gegenstand = .beweglicheSache)
    (ht : v.teilbetraegeVorauszuzahlen = true) (h1 : v.warePerErklaerungBestimmbar = true)
    (he : v.beiderseitsVollstaendigErfuellt = false) : hatRuecktrittsrecht v = true := by
  simp [hatRuecktrittsrecht, hg, ht, h1, he]

/-- Befund (§ 27, RS0114404, RS0114408): Der zweite Fall allein genügt ebenso. -/
theorem zweiter_fall_genuegt (v : Vorauszahlungskauf) (hg : v.gegenstand = .beweglicheSache)
    (ht : v.teilbetraegeVorauszuzahlen = true) (h2 : v.preisNichtBeiAbschlussFestgelegt = true)
    (he : v.beiderseitsVollstaendigErfuellt = false) : hatRuecktrittsrecht v = true := by
  simp [hatRuecktrittsrecht, hg, ht, h2, he]

/-- Befund (§ 27): Ist die Ware bestimmt und der Preis nach den Preisverhältnissen bei Vertragsschluss festgelegt, besteht kein
    Rücktrittsrecht. -/
theorem beide_fest_kein_ruecktritt (v : Vorauszahlungskauf) (h1 : v.warePerErklaerungBestimmbar = false)
    (h2 : v.preisNichtBeiAbschlussFestgelegt = false) : hatRuecktrittsrecht v = false := by
  simp [hatRuecktrittsrecht, h1, h2]

/-- Befund (§ 27): Ohne Vorauszahlung in Teilbeträgen besteht kein Rücktrittsrecht. -/
theorem ohne_teilbetraege_kein_ruecktritt (v : Vorauszahlungskauf) (h : v.teilbetraegeVorauszuzahlen = false) :
    hatRuecktrittsrecht v = false := by
  simp [hatRuecktrittsrecht, h]

/-- Befund (§ 27, bestätigt durch RS0131330, OGH 1 Ob 190/16x): Auf Fremdwährungskredite ist § 27 nicht anwendbar, auch wenn alle
    übrigen Voraussetzungen vorliegen (die Entscheidung schließt auch die analoge Anwendung aus; das Modell kennt keine Analogie). -/
theorem fremdwaehrungskredit_kein_ruecktritt (v : Vorauszahlungskauf) (hg : v.gegenstand = .fremdwaehrungskredit) :
    hatRuecktrittsrecht v = false := by
  simp [hatRuecktrittsrecht, hg]

/-- Befund (§ 27 Satz 2): Besteht das Recht, ist die Folge die Abrechnung nach § 4 (derselbe Saldo). -/
theorem folge_ist_abrechnung (v : Vorauszahlungskauf) (r : Rueckabwicklung) (h : hatRuecktrittsrecht v = true) :
    folge v r = .ruecktritt (saldoZugunstenVerbraucher r) := by
  simp [folge, h]

/-- Beispiele (alle Ausgänge): Ein Ansparvertrag über Waren mit späterer Wahl der Ware, Zahlung in Raten, noch nicht beiderseits erfüllt:
    Recht (erster Fall). Preis erst später festgelegt (zweiter Fall): Recht. Beides fest: kein Recht. Vollständig erfüllt: kein Recht.
    Fremdwährungskredit: kein Recht. -/
theorem vorauszahlung_beispiele :
    hatRuecktrittsrecht { gegenstand := .beweglicheSache, teilbetraegeVorauszuzahlen := true, warePerErklaerungBestimmbar := true,
                          preisNichtBeiAbschlussFestgelegt := false, beiderseitsVollstaendigErfuellt := false } = true ∧
    hatRuecktrittsrecht { gegenstand := .beweglicheSache, teilbetraegeVorauszuzahlen := true, warePerErklaerungBestimmbar := false,
                          preisNichtBeiAbschlussFestgelegt := true, beiderseitsVollstaendigErfuellt := false } = true ∧
    hatRuecktrittsrecht { gegenstand := .beweglicheSache, teilbetraegeVorauszuzahlen := true, warePerErklaerungBestimmbar := false,
                          preisNichtBeiAbschlussFestgelegt := false, beiderseitsVollstaendigErfuellt := false } = false ∧
    hatRuecktrittsrecht { gegenstand := .beweglicheSache, teilbetraegeVorauszuzahlen := true, warePerErklaerungBestimmbar := true,
                          preisNichtBeiAbschlussFestgelegt := true, beiderseitsVollstaendigErfuellt := true } = false ∧
    hatRuecktrittsrecht { gegenstand := .fremdwaehrungskredit, teilbetraegeVorauszuzahlen := true, warePerErklaerungBestimmbar := true,
                          preisNichtBeiAbschlussFestgelegt := true, beiderseitsVollstaendigErfuellt := false } = false := by
  decide

/-- Befund-Zusammenfassung (Grenzen, § 27): Jede einzelne Bedingung ist notwendig; fällt genau eine weg, entfällt das Recht. -/
theorem vorauszahlungskauf_grenzen :
    let v : Vorauszahlungskauf :=
      { gegenstand := .beweglicheSache, teilbetraegeVorauszuzahlen := true, warePerErklaerungBestimmbar := true,
        preisNichtBeiAbschlussFestgelegt := false, beiderseitsVollstaendigErfuellt := false }
    hatRuecktrittsrecht v = true ∧ hatRuecktrittsrecht { v with teilbetraegeVorauszuzahlen := false } = false ∧
      hatRuecktrittsrecht { v with warePerErklaerungBestimmbar := false } = false ∧
      hatRuecktrittsrecht { v with beiderseitsVollstaendigErfuellt := true } = false ∧
      hatRuecktrittsrecht { v with gegenstand := .anderer } = false := by
  decide

end AustrianLawLean.KSchG.Ruecktrittsfolgen
