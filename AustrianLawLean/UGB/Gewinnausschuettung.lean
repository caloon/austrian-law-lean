import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGGewinnVertretung

/-!
# Kommanditist: Gewinnzuweisung, Gewinnausschüttung, Ausgleich (§§ 167, 168, 169 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 167 (`NOR40069907`), § 168 (`NOR40069908`), § 169 (`NOR40069909`).

Zitate:
* **§ 167 UGB:**
  * § 167 Satz 1: „Soweit der Gesellschaftsvertrag nichts anderes vorsieht, ist den unbeschränkt haftenden Gesellschaftern zunächst ein ihrer Haftung angemessener Betrag des Jahresgewinns zuzuweisen.“
  * § 167 Satz 2: „Im Übrigen ist für den diesen Betrag übersteigenden Teil des Jahresgewinns sowie für den Verlust eines Geschäftsjahrs § 121 anzuwenden.“
* **§ 168 UGB:**
  * § 168 Abs 1 Satz 1: „Der Kommanditist kann die Auszahlung des Gewinnes nicht verlangen, soweit die bedungene Einlage nicht geleistet ist oder durch dem Kommanditisten zugewiesene Verluste oder die Auszahlung des Gewinnes unter den auf sie geleisteten Betrag gemindert würde.“
  * § 168 Abs 1 Satz 2: „Im Übrigen findet § 122 Anwendung.“
  * § 168 Abs 2: „Der Kommanditist ist nicht verpflichtet, den bezogenen Gewinn wegen späterer Verluste zurückzuzahlen.“
* **§ 169 UGB:**
  * § 169: „Soweit der Kommanditist die bedungene Einlage geleistet hat, sind § 137 Abs. 4 und § 155 Abs. 4 auf ihn nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 167 (0 Treffer), § 168 (1 Treffer), § 169 (0). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 168, OGH **RS0132018** (`ECLI:AT:OGH0002:2018:RS0132018`, 6Ob128/17t; 2018-03-28): »Der Anspruch des Kommanditisten auf Entnahme des Gewinns richtet sich gegen die Gesellschaft und nicht gegen die Mitgesellschafter.« Das Modell setzt es um (`richtetSichGegen`).
* § 167 und § 169: keine Treffer unter den Normen „UGB §167“ und „UGB §169“; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 167 Satz 1: „ein ihrer Haftung angemessener Betrag des Jahresgewinns“ nennt keinen Maßstab für „angemessen“; das Modell nimmt den Betrag als Eingabe (Wertung des Aufrufers) und begrenzt ihn auf den Jahresgewinn, weil der Satz von einem Betrag „des Jahresgewinns“ spricht. Der Verweis auf § 121 (Satz 2) ist mit `restNachParagraph121` an `OGGewinnVertretung.verteilung` angeschlossen.
* § 168 Abs 1 Satz 1 sagt, der Kommanditist könne die Auszahlung nicht verlangen, „soweit“ die bedungene Einlage nicht geleistet ist. „Soweit“ lässt zwei Lesarten zu: Der Gewinn ist nur um den noch ausstehenden Einlageteil gesperrt (`SoweitLesart.anteiligSoweit`), oder bei jeder nicht voll geleisteten Einlage ganz (`SoweitLesart.ganzOderNichts`). Das Modell rechnet beide und gibt dazwischen ein offenes Ergebnis (`Auszahlungsgrenze.zwischen`).
* § 168 Abs 1 Satz 1 zweite Alternative: Wie die Minderung der Einlage „unter den auf sie geleisteten Betrag“ zu rechnen ist, sagt der Wortlaut nicht. Das Modell nimmt an, dass der Gewinnanteil dem Kapitalanteil zunächst zugeschrieben wird: Auszahlbar ist höchstens der Gewinn abzüglich der noch nicht durch spätere Gewinne ausgeglichenen Verluste (Annahme).
* § 168 Abs 1 Satz 2: „Im Übrigen findet § 122 Anwendung.“ § 122 ist über `auszahlbarNachParagraph122` an `OGGewinnVertretung.auszahlbar` angeschlossen; `Verlangen.nichtAusgeschlossenNachSatz1` sagt nur, dass Satz 1 die Auszahlung nicht ausschließt.
* § 168 Abs 2 regelt die Rückzahlungspflicht „wegen späterer Verluste“; ob der Kommanditist den Gewinn aus anderen Gründen zurückzahlen muss oder Gläubigern gegenüber haftet (§ 172 Abs 3, Modul `Personengesellschaften`), sagt Abs 2 nicht (`none`).
* § 169 sagt, § 137 Abs 4 und § 155 Abs 4 seien „soweit“ die Einlage geleistet ist, nicht anzuwenden; in welchem Umfang sie bei teilweise oder nicht geleisteter Einlage anzuwenden sind, sagt der Wortlaut nicht (`offen`): § 169 schließt nur aus und begründet keine Ausgleichspflicht.

## Befunde

* **Verteilung (`gewinnzuweisung`, `gewinn_zuweisung_beispiele`):** Zuerst erhalten die unbeschränkt Haftenden einen ihrer Haftung angemessenen Betrag des Jahresgewinns (höchstens den Gewinn), der Rest und jeder Verlust richten sich nach § 121; ein anderer Gesellschaftsvertrag geht vor.
* **Auszahlung (`auszahlungsgrenze`, `gewinn_auszahlung_beispiele`):** Der Kommanditist kann den Gewinn nur bis zur Grenze verlangen, die die Einlage und die ungedeckten Verluste lassen; bei teilweise nicht geleisteter Einlage liegt sie zwischen den beiden Lesarten, bei voll geleisteter Einlage und ohne Verlust ist der ganze Gewinn nicht gesperrt (`voll_geleistet_ohne_verlust`).
* **Rückzahlung (`rueckzahlungspflicht`):** Spätere Verluste verpflichten nicht zur Rückzahlung des bezogenen Gewinns; für andere Gründe sagt Abs 2 nichts.
* **Schuldner (`richtetSichGegen`):** Der Entnahmeanspruch richtet sich gegen die Gesellschaft, nicht gegen die Mitgesellschafter.
* **Ausgleich (`ausgleichspflichtNach137Abs4`):** Hat der Kommanditist die bedungene Einlage voll geleistet, trifft ihn weder die Ausgleichspflicht nach § 137 Abs 4 noch die Pflicht nach § 155 Abs 4; sonst sagt § 169 nichts (`offen`); bei Teilleistung ist der geleistete Teil befreit (`vonAusgleichBefreit`, `gewinn_ausgleich_teilleistung`).

**Annahmen:**
* Beträge in ganzen Cent. Die Einlage, die Verluste und der Gewinn werden als Beträge übergeben; negative Beträge gibt es nicht (ein Verlust steht in `Einlage.ungedeckteVerluste`).
* Der „angemessene Betrag“ des § 167 und der Jahresgewinn sind Tatsachen im Sachverhalt.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 51 Mutanten, 44 gültig, 44 getötet, 0 überlebt, 7 ungültig (Fehler in einer Definition). Der Mutant der Negation in `restNachParagraph121` überlebte zunächst und wird durch `gewinn_rest_zweifelsregel` (Zweifelsregel gegen Gesetzesverteilung des Verlusts) getötet.
* Keine Sätze ohne brechenden Mutanten.
* Definition ohne gültigen Mutanten: `Auszahlungsgrenze.spanne`; Handmutant getötet.

## Nicht modelliert

* Die Rechenart der Verteilung nach § 121 und § 122 selbst (sie liegt in `OGGewinnVertretung`), die Haftung des Kommanditisten gegenüber den Gläubigern bei Gewinnentnahme (§ 172 Abs 3, siehe `Personengesellschaften`) und die Durchsetzung des Entnahmeanspruchs gegen die Gesellschaft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 167 bis 169 UGB (Gewinn und Verlust, Auszahlung, Rückzahlung), OGH RS0132018 | `gewinn_zuweisung_beispiele`, `zuweisung_summe`, `gewinn_auszahlung_beispiele`, `voll_geleistet_ohne_verlust`, `verlangen_beispiele`, `rueckzahlung_und_gegner`

namespace AustrianLawLean.UGB.Gewinnausschuettung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 167: Berechnung von Gewinn und Verlust -/

/-- Zuweisung des Jahresergebnisses. -/
inductive Gewinnzuweisung where
  /-- Der Gesellschaftsvertrag sieht anderes vor; § 167 gilt nicht. -/
  | vertraglichAbweichend
  /-- Den unbeschränkt haftenden Gesellschaftern werden `anKomplementaere` Cent zugewiesen; der Rest (oder der Verlust, negativ) richtet sich nach § 121. -/
  | stufen (anKomplementaere : Nat) (restNach121 : Int)
  deriving DecidableEq, Repr

/-- § 167 Satz 1 und 2: Soweit der Gesellschaftsvertrag nichts anderes vorsieht, ist den unbeschränkt haftenden Gesellschaftern zunächst ein ihrer Haftung angemessener Betrag des Jahresgewinns zuzuweisen (höchstens der Jahresgewinn; bei Verlust nichts);
    für den übersteigenden Teil des Jahresgewinns und für den Verlust gilt § 121.
    @key p167/t1/satz1
    @key p167/t1/satz2 -/
def gewinnzuweisung (jahresergebnis : Int) (angemessenerBetrag : Nat) (vertraglichAnders : Bool) : Gewinnzuweisung :=
  if vertraglichAnders then .vertraglichAbweichend
  else if 0 < jahresergebnis then
    .stufen (min angemessenerBetrag jahresergebnis.toNat) (jahresergebnis - (min angemessenerBetrag jahresergebnis.toNat : Nat))
  else .stufen 0 jahresergebnis

open AustrianLawLean.UGB.OGGewinnVertretung (Abweichung Verteilung) in
/-- § 167 Satz 2: Für den übersteigenden Teil des Jahresgewinns und für den Verlust ist § 121 anzuwenden: Der Rest (oder Verlust) der Zuweisung wird nach `OGGewinnVertretung.verteilung` (§ 121 Abs 2) verteilt; bei vertraglicher Abweichung gilt § 167 nicht (`none`).
    Der Verlust wird mit seinem Betrag und dem Merkmal „nicht für den Gewinn“ verteilt.
    @key p167/t1/satz2 -/
def restNachParagraph121 (z : Gewinnzuweisung) (gleichesAusmassMitwirkung : Bool) (a : Abweichung) (kapitalanteile : List Nat) (nurFuerEinesGewollt : Bool) : Option Verteilung :=
  match z with
  | .vertraglichAbweichend => none
  | .stufen _ rest =>
    some (AustrianLawLean.UGB.OGGewinnVertretung.verteilung gleichesAusmassMitwirkung a kapitalanteile nurFuerEinesGewollt (decide (0 < rest)) rest.natAbs)

/-! ## § 168: Gewinnausschüttung -/

/-- Stand der Einlage eines Kommanditisten (Cent). -/
structure Einlage where
  /-- Die bedungene Einlage. -/
  bedungen : Nat
  /-- Der auf sie geleistete Betrag. -/
  geleistet : Nat
  /-- Zugewiesene Verluste, die noch nicht durch spätere Gewinne ausgeglichen sind. -/
  ungedeckteVerluste : Nat
  deriving DecidableEq, Repr

/-- Lesart von „soweit die bedungene Einlage nicht geleistet ist“. -/
inductive SoweitLesart where
  /-- Der Gewinn ist nur um den ausstehenden Einlageteil gesperrt. -/
  | anteiligSoweit
  /-- Bei nicht voll geleisteter Einlage ist der Gewinn ganz gesperrt. -/
  | ganzOderNichts
  deriving DecidableEq, Repr

/-- § 168 Abs 1 Satz 1, erste Alternative: Höchstens auszahlbarer Betrag wegen der nicht geleisteten Einlage. -/
def grenzeEinlage (l : SoweitLesart) (e : Einlage) (gewinn : Nat) : Nat :=
  match l with
  | .anteiligSoweit => gewinn - (e.bedungen - e.geleistet)
  | .ganzOderNichts => if e.geleistet < e.bedungen then 0 else gewinn

/-- § 168 Abs 1 Satz 1, zweite Alternative: Höchstens auszahlbarer Betrag, damit die Einlage nicht durch zugewiesene Verluste oder die Auszahlung unter den geleisteten Betrag gemindert wird (Annahme: Der Gewinn wird dem Kapitalanteil zugeschrieben). -/
def grenzeMinderung (e : Einlage) (gewinn : Nat) : Nat := gewinn - e.ungedeckteVerluste

/-- Die Obergrenze nach beiden Alternativen bei einer Lesart. -/
def obergrenze (l : SoweitLesart) (e : Einlage) (gewinn : Nat) : Nat := min (grenzeEinlage l e gewinn) (grenzeMinderung e gewinn)

/-- Ergebnis zur Grenze der Auszahlung. -/
inductive Auszahlungsgrenze where
  /-- Die Grenze steht fest (beide Lesarten ergeben denselben Betrag). -/
  | feststehend (betrag : Nat)
  /-- Die Grenze liegt zwischen `mindestens` (strengere Lesart) und `hoechstens` (mildere Lesart). -/
  | zwischen (mindestens hoechstens : Nat)
  deriving DecidableEq, Repr

/-- § 168 Abs 1 Satz 1: Der Kommanditist kann die Auszahlung des Gewinns nicht verlangen, soweit die bedungene Einlage nicht geleistet ist oder durch zugewiesene Verluste oder die Auszahlung unter den geleisteten Betrag gemindert würde:
    die Grenze, bis zu der Satz 1 die Auszahlung nicht ausschließt.
    @key p168/abs1/satz1 -/
def auszahlungsgrenze (e : Einlage) (gewinn : Nat) : Auszahlungsgrenze :=
  let a := obergrenze .anteiligSoweit e gewinn
  let b := obergrenze .ganzOderNichts e gewinn
  if a = b then .feststehend a else .zwischen b a

/-- Ob Satz 1 das Verlangen eines Betrags ausschließt. -/
inductive Verlangen where
  /-- Satz 1 schließt die Auszahlung dieses Betrags aus (über der Grenze). -/
  | ausgeschlossen
  /-- Satz 1 schließt sie nicht aus; im Übrigen findet § 122 Anwendung (ob er sie gewährt, ist nicht Teil des Modells). -/
  | nichtAusgeschlossenNachSatz1
  /-- Es hängt von der Lesart ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 168 Abs 1 Satz 2: Im Übrigen (innerhalb der Grenze nach Satz 1) findet § 122 Anwendung.
    @key p168/abs1/satz2 -/
def verlangenNachSatz1 (e : Einlage) (gewinn betrag : Nat) : Verlangen :=
  match auszahlungsgrenze e gewinn with
  | .feststehend g => if betrag ≤ g then .nichtAusgeschlossenNachSatz1 else .ausgeschlossen
  | .zwischen m h => if betrag ≤ m then .nichtAusgeschlossenNachSatz1 else if h < betrag then .ausgeschlossen else .offen

/-- Die Spanne (mindestens, höchstens) der Grenze. -/
def Auszahlungsgrenze.spanne : Auszahlungsgrenze → Nat × Nat
  | .feststehend g => (g, g)
  | .zwischen m h => (m, h)

/-- § 168 Abs 1 Satz 2: Im Übrigen findet § 122 Anwendung: Der auszahlbare Betrag ist die Spanne (mindestens, höchstens), die Satz 1 (`auszahlungsgrenze`) und § 122 Abs 1 (`OGGewinnVertretung.auszahlbar` mit den Sperrgründen `s`) zusammen lassen: jeweils der kleinere Wert.
    Beide Normen wirken als Obergrenzen; welchen Betrag der Kommanditist tatsächlich verlangen kann, sagt die Vorschrift nicht (höchstens dieser).
    @key p168/abs1/satz2 -/
def auszahlbarNachParagraph122 (e : Einlage) (gewinn : Nat) (s : AustrianLawLean.UGB.OGGewinnVertretung.Sperre) : Nat × Nat :=
  let g := (auszahlungsgrenze e gewinn).spanne
  let a := AustrianLawLean.UGB.OGGewinnVertretung.auszahlbar gewinn s
  (min g.1 a.1, min g.2 a.2)

/-- Grund für eine Rückzahlung bezogenen Gewinns. -/
inductive Rueckzahlungsgrund where
  /-- Spätere Verluste. -/
  | spaetereVerluste
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 168 Abs 2: Der Kommanditist ist nicht verpflichtet, den bezogenen Gewinn wegen späterer Verluste zurückzuzahlen (`some false`); für andere Gründe sagt der Absatz nichts (`none`).
    @key p168/abs2 -/
def rueckzahlungspflicht (g : Rueckzahlungsgrund) : Option Bool :=
  match g with
  | .spaetereVerluste => some false
  | .andererGrund => none

/-- Gegner des Entnahmeanspruchs. -/
inductive Gegner where
  /-- Die Gesellschaft. -/
  | gesellschaft
  /-- Die Mitgesellschafter. -/
  | mitgesellschafter
  deriving DecidableEq, Repr

/-- Rechtsprechung RS0132018: Der Anspruch des Kommanditisten auf Entnahme des Gewinns richtet sich gegen die Gesellschaft (`ja`) und nicht gegen die Mitgesellschafter (`nein`). -/
def richtetSichGegen (g : Gegner) : Wertung :=
  match g with
  | .gesellschaft => .ja
  | .mitgesellschafter => .nein

/-! ## § 169: Keine Teilnahme am Ausgleich -/

/-- § 169: Soweit der Kommanditist die bedungene Einlage geleistet hat, sind § 137 Abs 4 und § 155 Abs 4 auf ihn nicht anzuwenden: Bei voll geleisteter Einlage `nein`.
    § 169 schließt nur aus; ob und in welcher Höhe der Kommanditist, der die Einlage nicht oder nur teilweise geleistet hat, ausgleichspflichtig ist (Haftsumme, Innen- gegen Außenverhältnis), sagt die Vorschrift nicht (`offen`), auch bei `geleistet = 0`.
    @key p169/t1 -/
def ausgleichspflichtNach137Abs4 (bedungen geleistet : Nat) : Wertung :=
  if bedungen ≤ geleistet then .nein else .offen

/-- § 169 „soweit“ (Teilleistung, zu `ausgleichspflichtNach137Abs4`): Der geleistete Teil der bedungenen Einlage (höchstens diese) ist von § 137 Abs 4 und § 155 Abs 4 ausgenommen; für den nicht geleisteten Rest sagt § 169 nichts (`offen`). -/
def vonAusgleichBefreit (bedungen geleistet : Nat) : Nat := min geleistet bedungen

/-! ## Sätze -/

/-- § 167: Gewinn: der angemessene Betrag zuerst (höchstens der Gewinn), der Rest nach § 121; Verlust und Null ganz nach § 121; Vertrag geht vor. -/
theorem gewinn_zuweisung_beispiele :
    gewinnzuweisung 1000 300 false = .stufen 300 700 ∧ gewinnzuweisung 1000 1000 false = .stufen 1000 0 ∧ gewinnzuweisung 1000 1500 false = .stufen 1000 0 ∧
    gewinnzuweisung 1000 0 false = .stufen 0 1000 ∧ gewinnzuweisung 0 300 false = .stufen 0 0 ∧ gewinnzuweisung (-500) 300 false = .stufen 0 (-500) ∧
    gewinnzuweisung 1000 300 true = .vertraglichAbweichend := by decide

/-- § 167: Die Zuweisung an die Komplementäre übersteigt nie den Jahresgewinn, und Zuweisung plus Rest ergeben das Jahresergebnis. -/
theorem zuweisung_summe (ergebnis : Int) (betrag : Nat) :
    ∀ k r, gewinnzuweisung ergebnis betrag false = .stufen k r → (k : Int) + r = ergebnis ∧ (0 < ergebnis → (k : Int) ≤ ergebnis) := by
  intro k r h
  by_cases hp : 0 < ergebnis
  · simp only [gewinnzuweisung, hp, ite_true, Bool.false_eq_true, ite_false, Gewinnzuweisung.stufen.injEq] at h
    obtain ⟨hk, hr⟩ := h
    subst hk hr
    omega
  · simp only [gewinnzuweisung, hp, Bool.false_eq_true, ite_false, Gewinnzuweisung.stufen.injEq] at h
    obtain ⟨hk, hr⟩ := h
    subst hk hr
    omega

/-- Beispiel: Einlage 1000 bedungen, 600 geleistet, keine Verluste. -/
def beispielTeilweise : Einlage := ⟨1000, 600, 0⟩

/-- § 168 Abs 1 Satz 1 an Beispielen (Grenzfälle beidseitig): Voll geleistet ohne Verlust: der ganze Gewinn; teilweise geleistet: zwischen 0 (ganz gesperrt) und Gewinn minus Ausstand (Gewinn 500: 100); Verluste mindern.
    Gewinn 300 bei 400 ausstehend: anteilig 0, ganz-oder-nichts 0, also feststehend 0. -/
theorem gewinn_auszahlung_beispiele :
    auszahlungsgrenze ⟨1000, 1000, 0⟩ 500 = .feststehend 500 ∧ auszahlungsgrenze beispielTeilweise 500 = .zwischen 0 100 ∧ auszahlungsgrenze beispielTeilweise 300 = .feststehend 0 ∧
    auszahlungsgrenze beispielTeilweise 400 = .feststehend 0 ∧ auszahlungsgrenze ⟨1000, 1000, 200⟩ 500 = .feststehend 300 ∧ auszahlungsgrenze ⟨1000, 1000, 500⟩ 500 = .feststehend 0 ∧
    auszahlungsgrenze ⟨1000, 1000, 600⟩ 500 = .feststehend 0 ∧ auszahlungsgrenze ⟨1000, 800, 0⟩ 500 = .zwischen 0 300 := by decide

/-- § 168 Abs 1 Satz 1: Bei voll geleisteter Einlage ohne ungedeckte Verluste ist der ganze Gewinn nicht gesperrt. -/
theorem voll_geleistet_ohne_verlust (b gewinn : Nat) : auszahlungsgrenze ⟨b, b, 0⟩ gewinn = .feststehend gewinn := by
  simp [auszahlungsgrenze, obergrenze, grenzeEinlage, grenzeMinderung]

/-- § 168 Abs 1 Satz 2: Innerhalb der Grenze nicht ausgeschlossen, darüber ausgeschlossen, zwischen den Lesarten offen (Grenzfälle beidseitig an 0 und 100). -/
theorem verlangen_beispiele :
    verlangenNachSatz1 ⟨1000, 1000, 0⟩ 500 500 = .nichtAusgeschlossenNachSatz1 ∧ verlangenNachSatz1 ⟨1000, 1000, 0⟩ 500 501 = .ausgeschlossen ∧
    verlangenNachSatz1 beispielTeilweise 500 0 = .nichtAusgeschlossenNachSatz1 ∧ verlangenNachSatz1 beispielTeilweise 500 1 = .offen ∧
    verlangenNachSatz1 beispielTeilweise 500 100 = .offen ∧ verlangenNachSatz1 beispielTeilweise 500 101 = .ausgeschlossen := by decide

/-- § 168 Abs 2 und RS0132018. -/
theorem rueckzahlung_und_gegner :
    rueckzahlungspflicht .spaetereVerluste = some false ∧ rueckzahlungspflicht .andererGrund = none ∧
    richtetSichGegen .gesellschaft = .ja ∧ richtetSichGegen .mitgesellschafter = .nein := by decide

/-- § 169: Voll geleistet `nein`, nicht oder teilweise geleistet `offen` (Grenzfälle an der vollen Leistung, keine Pflicht aus der Ausschlussnorm). -/
theorem gewinn_ausgleich_beispiele :
    ausgleichspflichtNach137Abs4 1000 1000 = .nein ∧ ausgleichspflichtNach137Abs4 1000 1200 = .nein ∧ ausgleichspflichtNach137Abs4 1000 999 = .offen ∧
    ausgleichspflichtNach137Abs4 1000 1 = .offen ∧ ausgleichspflichtNach137Abs4 1000 0 = .offen ∧ ausgleichspflichtNach137Abs4 0 0 = .nein := by decide

/-- § 169 „soweit“: Bei Teilleistung (600 von 1000) sind 600 befreit, bei voller Leistung und Überzahlung höchstens die bedungenen 1000, ohne Leistung 0. -/
theorem gewinn_ausgleich_teilleistung :
    vonAusgleichBefreit 1000 600 = 600 ∧ vonAusgleichBefreit 1000 1000 = 1000 ∧ vonAusgleichBefreit 1000 1200 = 1000 ∧ vonAusgleichBefreit 1000 0 = 0 := by decide

/-- § 167 Satz 2 mit § 121 (OG-Modul): Der Rest von 700 wird bei gleichem Ausmaß der Mitwirkung nach den Kapitalanteilen 60 und 40 zugewiesen; ein Verlust von 500 mit dem Merkmal „Verlust“ ebenso; ungleiches Ausmaß ohne Abrede `offen`; vertragliche Abweichung `none`. -/
theorem gewinn_rest_nach_121_beispiele :
    restNachParagraph121 (gewinnzuweisung 1000 300 false) true .keine [60, 40] false = some (.zugewiesen [420, 280]) ∧
    restNachParagraph121 (gewinnzuweisung (-500) 300 false) true .keine [60, 40] false = some (.zugewiesen [300, 200]) ∧
    restNachParagraph121 (gewinnzuweisung 1000 300 false) false .keine [60, 40] false = some .offen ∧
    restNachParagraph121 (gewinnzuweisung 1000 300 true) true .keine [60, 40] false = none := by decide

/-- § 168 Abs 1 Satz 2 mit § 122 Abs 1 (OG-Modul): Beide Obergrenzen wirken: Satz 1 lässt bei der teilweise geleisteten Einlage 0 bis 100, § 122 sperrt bei offenbarem Schaden von 400 zusätzlich; bei einem Gesellschafterbeschluss gegen die Auszahlung ist nichts auszahlbar. -/
theorem gewinn_auszahlbar_122_beispiele :
    auszahlbarNachParagraph122 beispielTeilweise 500 ⟨.nein, false, 0, 0⟩ = (0, 100) ∧
    auszahlbarNachParagraph122 beispielTeilweise 500 ⟨.ja, false, 0, 450⟩ = (0, 50) ∧
    auszahlbarNachParagraph122 ⟨1000, 1000, 0⟩ 500 ⟨.nein, false, 0, 0⟩ = (500, 500) ∧
    auszahlbarNachParagraph122 ⟨1000, 1000, 0⟩ 500 ⟨.nein, true, 0, 0⟩ = (0, 0) ∧
    auszahlbarNachParagraph122 ⟨1000, 1000, 0⟩ 500 ⟨.ja, false, 0, 400⟩ = (100, 100) := by decide

/-- § 167 Satz 2 mit abweichender Verteilung für Gewinn und Verlust (`OGGewinnVertretung.Abweichung.beide`): Der Rest eines Gewinns folgt den Gewichten für den Gewinn, ein Verlust denen für den Verlust; ein Rest von null folgt den Gewichten des Verlusts (Länge der Liste); ein Rest von eins den Gewichten des Gewinns. -/
theorem gewinn_rest_gewinn_und_verlust :
    restNachParagraph121 (gewinnzuweisung 1000 300 false) false (.beide [1, 1] [1, 3]) [60, 40] false = some (.zugewiesen [350, 350]) ∧
    restNachParagraph121 (gewinnzuweisung (-400) 300 false) false (.beide [1, 1] [1, 3]) [60, 40] false = some (.zugewiesen [100, 300]) ∧
    restNachParagraph121 (gewinnzuweisung 301 300 false) true (.beide [1] [0]) [1] false = some (.zugewiesen [1]) ∧
    restNachParagraph121 (gewinnzuweisung 300 300 false) true (.beide [1, 1] [1]) [60, 40] false = some (.zugewiesen [0]) := by decide

/-- § 167 Satz 2 mit § 121 Abs 1 Satz 2 (OG-Modul): Bestimmt der Vertrag nur den Gewinn, gilt er im Zweifel auch für den Verlust (Gewichte 1 zu 1); steht fest, dass er nur für den Gewinn gewollt ist, gilt für den Verlust das Gesetz (Kapitalanteile 60 zu 40). -/
theorem gewinn_rest_zweifelsregel :
    restNachParagraph121 (gewinnzuweisung (-400) 300 false) true (.nurGewinn [1, 1]) [60, 40] false = some (.zugewiesen [200, 200]) ∧
    restNachParagraph121 (gewinnzuweisung (-400) 300 false) true (.nurGewinn [1, 1]) [60, 40] true = some (.zugewiesen [240, 160]) := by decide

end AustrianLawLean.UGB.Gewinnausschuettung
