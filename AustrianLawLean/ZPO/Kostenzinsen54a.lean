import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Verzugszinsen auf Prozesskosten und Anfechtung der Kostenentscheidung (§§ 54a, 55 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 54a (`NOR12020187`), § 55 (`NOR12020188`).

Das Modul erfasst die Verzugszinsen auf den zugesprochenen Kostenbetrag (§ 54a) und den Weg der Anfechtung der Kostenentscheidung im Urteil (§ 55). Der gesetzliche Zinssatz steht nicht in § 54a („gesetzlichen Verzugszinsen“); das Modell nimmt ihn als Eingabe. Am Tag des Eintritts der Vollstreckbarkeit lässt der Text offen, ob noch „vor“ Eintritt gezahlt wurde; dort ist das Ergebnis `offen`.

Zitate:
* **§ 54a ZPO:**
  * § 54a Abs 1 Satz 1: „Wird der zugesprochene Kostenbetrag nicht vor Eintritt der Vollstreckbarkeit der Entscheidung über die Ersatzpflicht gezahlt, so ist die ersatzpflichtige Partei zur Vergütung der gesetzlichen Verzugszinsen vom Kostenbetrag ab dem Datum der Kostenentscheidung verpflichtet.“
  * § 54a Abs 1 Satz 2: „Dies bedarf keines Ausspruchs in der Kostenentscheidung.“
  * § 54a Abs 2: „Auf Verlangen der ersatzberechtigten Partei ist in dem Beschluß, mit dem auf Grund der Kostenentscheidung die Exekution bewilligt wird, auch die Exekution zur Hereinbringung der Zinsen zu bewilligen.“
* **§ 55 ZPO:**
  * § 55: „Die in einem Urtheile des Processgerichtes erster Instanz oder des Berufungsgerichtes enthaltene Entscheidung über den Kostenpunkt kann ohne gleichzeitige Anfechtung der in der Hauptsache ergangenen Entscheidung nur mittels Recurs angefochten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 54a (6 Treffer), § 55 (18 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 54a, OGH **RS0111340** (`ECLI:AT:OGH0002:1998:RS0111340`, 3Ob287/98x; 1Ob276/06d; 3Ob103/07d; 3Ob119/10m; 2010-09-01): »§ 54a ZPO ist auch auf Kostenbeträge anzuwenden, die in einem Schiedsspruch zuerkannt wurden.« Einordnung: § 54a gilt auch für Kosten aus einem Schiedsspruch; nicht modelliert.
* § 54a, OGH **RS0036081** (`ECLI:AT:OGH0002:1993:RS0036081`, 9ObS25/93; 1993-10-29): »Prozeßkosten und (akzessorische) Verzugszinsen für offene Prozeßkosten (§ 54 a ZPO) erwachsen nicht aus dem den Arbeitsvertrag begründeten Rechtsverhältnis, sondern leiten sich grundsätzlich nur aus dem Prozeßrecht ab. Sie gehören daher nicht zu den sonstigen Ansprüchen des § 1 Abs 2 Z 3 IESG und sind daher nicht gesichert.« Einordnung: Prozesskosten und Verzugszinsen nach § 54a leiten sich aus dem Prozessrecht ab (nicht aus dem Arbeitsvertrag); nicht modelliert.
* § 55, OGH **RS0036080** (`ECLI:AT:OGH0002:1972:RS0036080`, 4Ob46/72; 1Ob659/83; 5Ob650/89; 6Ob619/93; 7Ob527/94; 4Ob31/95; 2Ob142/99t; 7Ob274/00w; 7Ob7/02h; 8ObA24/04v; 7Ob134/06s; 8Ob9/09w; 8Ob45/09i; 8ObA68/14d; 9Ob73/22h; 9Ob44/26z; 2026-05-27): »Die Anfechtung der in Urteilsform ergangenen Entscheidung über die Prozesskosten mit Rekurs ist im § 55 ZPO begründet und entspricht ständiger Rechtsprechung.« Einordnung: zu § 55: die Anfechtung der Kostenentscheidung eines Urteils mit Rekurs entspricht ständiger Rechtsprechung (`anfechtungswegKostenpunkt`).
* § 55, OGH **RS0132026** (`ECLI:AT:OGH0002:2018:RS0132026`, 1Ob26/18g; 2018-03-21): »Dass die Kostenentscheidung des Erstgerichts, gegen die ansonsten der Kostenrekurs binnen vierzehn Tagen einzubringen ist, bei gleichzeitiger Bekämpfung auch der Hauptsache binnen einer Frist von vier Wochen angefochten werden kann, kann nur für eine zulässige Berufung in der Hauptsache gelten. Ist aber die Berufung in der Hauptsache nicht zulässig und dient sie nur der Inanspruchnahme der längeren Rechtsmittelfrist zur Ausführung des bereits wegen Verspätung zurückgewiesenen Kostenrekurses, bleibt für die Behandlung der „Berufung im Kostenpunkt“ kein Raum.« Einordnung: zu § 55: Fristen des Kostenrekurses (14 Tage) und der Berufung (vier Wochen) bei gleichzeitiger Bekämpfung der Hauptsache; die Fristen stehen nicht in § 55 und sind nicht modelliert.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Zeitpunkt „vor Eintritt der Vollstreckbarkeit“ (§ 54a Abs 1 Satz 1):** Der Text unterscheidet nicht nach Tageszeit; am Tag des Eintritts der Vollstreckbarkeit bleibt offen, ob die Zahlung noch davor liegt (`verzugszinsenGeschuldet`).
* **„nur mittels Recurs“ (§ 55):** Der Text sagt, die Kostenentscheidung kann ohne gleichzeitige Anfechtung der Hauptsache nur mit Rekurs angefochten werden; wie sie bei gleichzeitiger Anfechtung anzufechten ist, steht nicht darin (`anfechtungswegKostenpunkt` liefert `none`). Der OGH nennt dafür die Berufung im Kostenpunkt (RS0132026), ohne dass der Wortlaut es sagt.

## Befunde

* **Verzugszinsen vom Tag der Kostenentscheidung, wenn nicht vor der Vollstreckbarkeit gezahlt (`zinsen_grenzen`, `zinsbetrag_beispiele`):** Die Zahlung davor schließt Zinsen aus, die danach oder keine Zahlung begründen sie rückwirkend ab der Entscheidung; der Zinsbetrag wächst mit den Tagen (`zinsbetrag_monoton`).
* **Kein Ausspruch nötig, Exekution auf Verlangen (`abs1_satz2_und_abs2`):** Die Zinsen sind ohne Ausspruch geschuldet; die Exekutionsbewilligung umfasst sie auf Verlangen.
* **Kostenpunkt im Urteil nur mit Rekurs anfechtbar, wenn die Hauptsache nicht mitangefochten wird (`anfechtung55_beispiele`).**

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Beträge in Cent; der Zinssatz ist als Promille je Jahr Eingabe, das Jahr hat 365 Tage, Zinsen werden abgerundet.
* Zeitpunkte sind Tage seit einem Bezugstag; die Tage zählen ab dem Tag der Entscheidung einschließlich (Annahme, in `zinstage` entschieden; der Text sagt „ab dem Datum der Kostenentscheidung“ und lässt offen, ob der Tag selbst zählt).

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 30 Mutanten, 24 gültig, 23 getötet, 1 überlebt, 6 ungültig. Der Überlebende vertauscht `promille` und `tage` in `zinsenBetrag` (das Produkt ist gleich). `zinsbetrag_ohne_kosten` hat keinen brechenden Mutanten; Handmutant `(kosten + 1) * …` getötet. `verzugszinsenGeschuldet` liefert `Ausgang` (Zahlung vor der Vollstreckbarkeit: `nichtGeregelt`), gebunden durch `zinsen_grenzen`.

## Nicht modelliert

* Der gesetzliche Zinssatz (§ 1000 ABGB, § 456 UGB) ist nicht Teil dieses Pakets und hier Eingabe.
* Die Fristen des Kostenrekurses (nicht in § 55) und die Berufung im Kostenpunkt: nur in der Rechtsprechung genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54a, 55 ZPO (Verzugszinsen auf Prozesskosten, Anfechtung der Kostenentscheidung) | `zinsen_grenzen`, `zinsbetrag_beispiele`

namespace AustrianLawLean.ZPO.Kostenzinsen54a

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 54a: Verzugszinsen auf den Kostenbetrag -/

/-- **§ 54a Abs 1 Satz 1:** Wird der zugesprochene Kostenbetrag nicht vor Eintritt der Vollstreckbarkeit der Entscheidung über die
Ersatzpflicht gezahlt, schuldet die ersatzpflichtige Partei Verzugszinsen. Nach dem Eintritt oder gar nicht gezahlt: sie schuldet sie
(`besteht`). Wurde vor dem Eintritt gezahlt, knüpft der Satz keine Rechtsfolge an (`nichtGeregelt`; es ist kein Umkehrschluss auf „keine
Zinsen“ gezogen); am Tag des Eintritts selbst sagt der Text nicht, ob die Zahlung noch „vor“ Eintritt der Vollstreckbarkeit liegt
(`offen`; Tagesgenauigkeit). `zahlung = none`: noch nicht gezahlt.
@key p54a/abs1/satz1 -/
def verzugszinsenGeschuldet (vollstreckbarAb : Tag) (zahlung : Option Tag) : Ausgang :=
  match zahlung with
  | none => .besteht
  | some z => if z < vollstreckbarAb then .nichtGeregelt else if z = vollstreckbarAb then .offen else .besteht

/-- **§ 54a Abs 1 Satz 1:** Die Zinsen laufen vom Datum der Kostenentscheidung an: Anzahl der Tage von der Kostenentscheidung bis zum
Zahltag (der Tag der Entscheidung zählt als erster Zinstag; Annahme, der Text sagt nur „ab dem Datum“). -/
def zinstage (kostenentscheidung zahltag : Tag) : Nat := zahltag + 1 - kostenentscheidung

/-- Der Zinsbetrag in Cent bei einem Satz von `promille` je Jahr (gesetzlicher Satz als Eingabe, ein Jahr zu 365 Tagen, abgerundet). -/
def zinsbetrag (kosten promille tage : Nat) : Nat := kosten * promille * tage / 365000

/-- Der Zinsbetrag, wenn die Zinsen geschuldet sind (`besteht`); sonst keine Zahl (`none`: nicht geregelt oder offen). -/
def zinsenBetrag (vollstreckbarAb kostenentscheidung zahltag : Tag) (kosten promille : Nat) : Option Nat :=
  match verzugszinsenGeschuldet vollstreckbarAb (some zahltag) with
  | .besteht => some (zinsbetrag kosten promille (zinstage kostenentscheidung zahltag))
  | _ => none

/-- **§ 54a Abs 1 Satz 2:** Die Zinsen bedürfen keines Ausspruchs in der Kostenentscheidung.
@key p54a/abs1/satz2 -/
def zinsenBrauchenAusspruch : Bool := false

/-- **§ 54a Abs 2:** Auf Verlangen der ersatzberechtigten Partei ist im Beschluss, mit dem aufgrund der Kostenentscheidung die Exekution
bewilligt wird, auch die Exekution zur Hereinbringung der Zinsen zu bewilligen (`some true`); ohne Verlangen sagt der Absatz nichts
(`none`).
@key p54a/abs2 -/
def zinsenInExekutionsbewilligung (verlangt : Bool) : Option Bool :=
  if verlangt then some true else none

/-! ## § 55: Anfechtung der Kostenentscheidung im Urteil -/

/-- Rechtsmittel gegen die Kostenentscheidung. -/
inductive Anfechtung55 where
  /-- Der Rekurs. -/
  | rekurs
  deriving DecidableEq, Repr

/-- **§ 55:** Die im Urteil des Prozessgerichts erster Instanz oder des Berufungsgerichts enthaltene Entscheidung über den Kostenpunkt
kann ohne gleichzeitige Anfechtung der Entscheidung in der Hauptsache nur mit Rekurs angefochten werden (`some .rekurs`). Wird die
Hauptsache zugleich angefochten oder liegt keine solche Entscheidung vor, trifft § 55 keine Aussage (`none`).
@key p55/t1 -/
def anfechtungswegKostenpunkt (urteilErsterInstanzOderBerufungsgericht hauptsacheMitangefochten : Bool) : Option Anfechtung55 :=
  if urteilErsterInstanzOderBerufungsgericht && !hauptsacheMitangefochten then some .rekurs else none

/-! ## Sätze -/

/-- § 54a Abs 1 Satz 1, beidseitig: Vollstreckbar ab Tag 100: Zahlung am Tag 99 nicht geregelt, am Tag 100 offen, am Tag 101 und ohne Zahlung
Zinsen. -/
theorem zinsen_grenzen :
    verzugszinsenGeschuldet 100 (some 99) = .nichtGeregelt ∧ verzugszinsenGeschuldet 100 (some 100) = .offen ∧
    verzugszinsenGeschuldet 100 (some 101) = .besteht ∧ verzugszinsenGeschuldet 100 none = .besteht := by decide

/-- § 54a Abs 1 Satz 1: Zinsbetrag: 1 000 Euro Kosten, 4 % im Jahr (40 Promille), Entscheidung Tag 10, Zahlung Tag 130 (121 Zinstage):
1 326 Cent; vor der Vollstreckbarkeit gezahlt oder am Tag des Eintritts (offen): keine Zahl. -/
theorem zinsbetrag_beispiele :
    zinstage 10 130 = 121 ∧ zinsbetrag 100000 40 121 = 1326 ∧
    zinsenBetrag 100 10 130 100000 40 = some 1326 ∧ zinsenBetrag 100 10 99 100000 40 = none ∧
    zinsenBetrag 100 10 100 100000 40 = none ∧
    zinsbetrag 1000 73 5 = 1 ∧ zinsbetrag 364999 1 1 = 0 := by decide

/-- § 54a: Ohne Kosten keine Zinsen; mehr Tage, nie weniger Zinsen. -/
theorem zinsbetrag_monoton (k p t t' : Nat) (h : t ≤ t') : zinsbetrag k p t ≤ zinsbetrag k p t' := by
  unfold zinsbetrag
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

theorem zinsbetrag_ohne_kosten (p t : Nat) : zinsbetrag 0 p t = 0 := by simp [zinsbetrag]

/-- § 54a Abs 1 Satz 2 und Abs 2. -/
theorem abs1_satz2_und_abs2 :
    zinsenBrauchenAusspruch = false ∧ zinsenInExekutionsbewilligung true = some true ∧
    zinsenInExekutionsbewilligung false = none := by decide

/-- § 55: Alle Ausgänge. -/
theorem anfechtung55_beispiele :
    anfechtungswegKostenpunkt true false = some .rekurs ∧ anfechtungswegKostenpunkt true true = none ∧
    anfechtungswegKostenpunkt false false = none ∧ anfechtungswegKostenpunkt false true = none := by decide

end AustrianLawLean.ZPO.Kostenzinsen54a
