import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Unbefugter Gebrauch von Fahrzeugen (§ 136 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 136 (`NOR40173651`).

§ 136 bestraft, wer ein Fahrzeug mit Maschinenantrieb ohne Einwilligung des Berechtigten in Gebrauch nimmt (Abs 1). Abs 2 hebt den Rahmen, wenn sich der Täter die Gewalt über das Fahrzeug durch eine der in den §§ 129 bis 131 geschilderten
Handlungen verschafft; Abs 3 knüpft an den verursachten Schaden an (5 000 und 300 000 Euro, aus `StGB.Delikte`, in Cent); Abs 4 schließt die Strafbarkeit bei Angehörigen in Hausgemeinschaft und bei anvertrautem Dienstfahrzeug aus. Das Modell
trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen) und vom **Ausschluss der Strafbarkeit** (Abs 4). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung
sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden. Ein unbekannter Schaden ist `none`, nie 0.

Zitate:
* **§ 136 Abs 1 StGB:** „Wer ein Fahrzeug, das zum Antrieb mit Maschinenkraft eingerichtet ist, ohne Einwilligung des Berechtigten in Gebrauch nimmt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 136 Abs 2 StGB:** „Wer die Tat begeht, indem er sich die Gewalt über das Fahrzeug durch eine der in den §§ 129 bis 131 geschilderten Handlungen verschafft, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 136 Abs 3 StGB:** „Mit Freiheitsstrafe bis zu zwei Jahren ist der Täter zu bestrafen, wenn der durch die Tat verursachte Schaden am Fahrzeug, an der Ladung oder durch den Verbrauch von Betriebsmitteln insgesamt 5 000 Euro übersteigt; wenn jedoch der Schaden 300 000 Euro übersteigt, ist der Täter mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 136 Abs 4 StGB:** „Der Täter ist nicht zu bestrafen, wenn die Berechtigung, über das Fahrzeug zu verfügen, seinem Ehegatten, seinem eingetragenen Partner, einem Verwandten in gerader Linie, seinem Bruder oder seiner Schwester oder einem anderen Angehörigen zusteht, sofern er mit diesem in Hausgemeinschaft lebt, oder wenn ihm das Fahrzeug von seinem dazu berechtigten Dienstgeber anvertraut war. Eine bloß vorübergehende Berechtigung kommt nicht in Betracht. An einer solchen Tat Beteiligte (§ 12) sind ebenfalls nicht zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 136 (89 Treffer, 10 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 136, OGH RS0093826** (`ECLI:AT:OGH0002:1993:RS0093826`, 13Os125/92; 11Os17/21s (11Os34/21s); 2021-03-29): »Das unbefugte Fortbenützen eines Dienstautos nach Beendigung der Geschäftsführertätigkeit ist keine Rechtshandlung, sondern bloß ein Handeln faktischer Natur und begründet daher keinen Befugnismißbrauch im Sinne des § 153 StGB. Ein derartiges Verhalten kann aber auch nicht dem Tatbestand des unbefugten Gebrauches von Fahrzeugen nach dem § 136 StGB unterstellt werden, weil dieser nur einen Fahrzeuggebrauch ohne Wissen und Willen des Berechtigten, nicht aber auch einen solchen erfaßt, bei dem eine ordnungsgemäß erteilte Ermächtigung zur tatsächlichen Verfügung bloß überschritten wird.« Das trägt das Feld `ohneEinwilligung`: Ein bloßes Überschreiten einer erteilten Ermächtigung ist kein unbefugter Gebrauch im Sinn des § 136.
* **§ 136, OGH RS0093818** (`ECLI:AT:OGH0002:1982:RS0093818`, 10Os181/82; 11Os44/83; 9Os198/83; …; 2020-12-30): »Widerrechtlich erlangt ist ein Schlüssel, wenn er rechtswidrig in den Gewahrsam des Täters gelangt; so durch eigenmächtige Wegnahme (auch aus einem Versteck), Abnötigung oder listiges Herauslocken; nicht hingegen dann, wenn er vom Täter gefunden, vom Berechtigten (ohne Willensmangel) zur Verfügung gestellt oder - gleichsam für jedermann zur freien Verfügung bereit gehalten - allgemein sichtbar im Schloss oder in dessen unmittelbarer Nähe aufbewahrt wird. (Kein Naheverhältnis in dem Sinne bei der Verwahrung von Autoschlüsseln zu einem vor dem Haus abgestellten Personenkraftwagen auf einem Schlüsselbrett in einer Wohnung des Hauses.« Auslegung des widerrechtlich erlangten Schlüssels für die §§ 129 bis 131 (Wertung `gewaltDurchHandlungNach129bis131`).
* **§ 136, OGH RS0093593** (`ECLI:AT:OGH0002:1977:RS0093593`, 9Os93/77; 10Os196/78; 13Os151/78; …; 2019-05-21): »Diebstahl, nicht unbefugter Gebrauch, wenn der Vorsatz des Täters darauf gerichtet ist, sich ein Fahrzeug für eine zeitlich unbestimmte Dauer anzueignen.« Abgrenzung zum Diebstahl bei Aneignung auf zeitlich unbestimmte Dauer; nicht modelliert (die Prüfung steht in `StGB.Delikte`).
* **§ 136, OGH RS0132180** (`ECLI:AT:OGH0002:2018:RS0132180`, 14Os70/18b; 2018-08-03): »Anvertraut iSd § 136 Abs 4 StGB meint die Erteilung einer generellen Fahrerlaubnis, mag sie auch bestimmten Einschränkungen unterliegen, nicht aber die bloß fallweise oder vorübergehende, einem einzelnen Auftrag oder bestimmten Zweck dienende Überlassung eines Fahrzeugs. Besteht die Arbeitspflicht des Dienstnehmers im Lenken eines Fahrzeugs, das ihm vom – nicht bloß vorübergehend – verfügungsberechtigten Dienstgeber übergeben wurde, so ist es in der Regel anvertraut.« Das trägt das Feld `dienstgeberAnvertraut`: Anvertraut ist nur die generelle Fahrerlaubnis, nicht die bloß fallweise Überlassung.
* **§ 136, OGH RS0094235** (`ECLI:AT:OGH0002:1978:RS0094235`, 11Os144/78; 11Os70/81; 14Os78/94 (14Os80/94); …; 2017-05-18): »erfüllt nicht § 129 Z 3 StGB« Das trägt `gewaltDurchHandlungNach129bis131`: Kurzschließen ist keine Handlung nach § 129 Z 3.
* **§ 136, OGH RS0130727** (`ECLI:AT:OGH0002:2016:RS0130727`, 15Os25/16i; 2016-04-13): »Wird der Schaden nicht durch den unbefugten Gebrauch des Fahrzeugs, sondern erst nach der Fahrt mit Vorsatz herbeigeführt, besteht echte Konkurrenz von § 136 Abs 1 zu § 125 StGB.« Konkurrenz mit § 125; nicht modelliert.
* **§ 136, OGH RS0089517** (`ECLI:AT:OGH0002:1976:RS0089517`, 10Os166/75; 10Os164/76; 12Os10/79; …; 2011-07-14): »Das Tatbild des § 136 StGB wird nicht nur durch Personen verwirklicht, die das Fahrzeug unbefugt in Betrieb nehmen, sondern auch durch solche, die später zusteigen und sich in - auch erst während der Fahrt erlangter - Kenntnis dessen, daß das Fahrzeug unbefugt gebraucht wird, an der Lenkung beteiligen oder den deliktischen Willen derjenigen, die das Fahrzeug in Gebrauch genommen haben, beispielsweise dadurch bestärken, daß sie den Wunsch nach einem bestimmten Fahrziel äußern.« Beteiligung; nicht modelliert (siehe § 12).
* **§ 136, OGH RS0093922** (`ECLI:AT:OGH0002:1976:RS0093922`, 10Os166/75; 10Os164/76; 10Os80/77; …; 2010-11-18): »Die nach § 136 StGB als unbefugter Gebrauch von Fahrzeugen pönalisierte Handlung besteht in dem unbefugten Ingangsetzen eines zum Antrieb mit Maschinenkraft eingerichteten Fahrzeuges und dem anschließenden Gebrauch.« Das trägt das Feld `inGebrauchGenommen`: Ingangsetzen und anschließender Gebrauch.
* **§ 136, OGH RS0093985** (`ECLI:AT:OGH0002:1982:RS0093985`, 10Os97/81; 11Os96/83; 12Os104/85; …; 2010-11-18): »Das bloße Anlassen des Motors allein, ohne daß mit Fahrzeug eine auch nur geringfügige Ortsveränderung vorgenommen wird, ist noch kein Gebrauch des Fahrzeuges und kann daher (allenfalls) nur als Versuch gewertet werden.« Das trägt dasselbe Feld: Bloßes Anlassen des Motors ohne Ortsveränderung ist kein Gebrauch.
* **§ 136, OGH RS0094061** (`ECLI:AT:OGH0002:1983:RS0094061`, 11Os96/83; 13Os53/10h; 2010-01-18): »§ 136 Abs 2 StGB durch Einbruchshandlung nur dann, wenn die bezügliche Hindernisüberwindung noch vor der Ingebrauchnahme des Fahrzeuges stattfindet (daher keine Konsumtion einer durch Niederfahren einer Umzäumung bewirkten Sachbeschädigung).« Das trägt Abs 2: Die Hindernisüberwindung muss vor der Ingebrauchnahme liegen (Wertung `gewaltDurchHandlungNach129bis131`).

## Spannungen

* **Abs 4 Satz 2 und Satz 3:** Satz 2 (bloß vorübergehende Berechtigung kommt nicht in Betracht) steht hinter beiden Alternativen des Satzes 1; das Modell wendet ihn auf beide an. RS0132180 sagt für „anvertraut“ dasselbe (generelle Fahrerlaubnis). Satz 3 (Beteiligte sind ebenfalls nicht zu bestrafen) gilt nur „an einer solchen Tat“, also bei erfülltem Abs 4 für den Haupttäter; das Modell prüft das über eine eigene Wertung `taeterNachAbs4Straflos`.
* **Hausgemeinschaft in Abs 4 Satz 1:** Der Wortlaut nennt Ehegatten, eingetragenen Partner, Verwandten in gerader Linie, Bruder oder Schwester und einen weiteren Angehörigen, wobei die Hausgemeinschaft genannt wird, in der der Täter mit dem Angehörigen lebt. Ob die Hausgemeinschaft für alle genannten Personen oder nur für den zuletzt genannten Angehörigen verlangt wird, sagt der Wortlaut nicht, und eine Rechtsprechung dazu wurde nicht gelesen. Das Modell nimmt die Wertung `angehoerigerBerechtigt` als Ganzes vom Aufrufer; er entscheidet mit der Wertung auch die Lesart (bei der engeren Lesart ist sie nur `ja`, wenn die Hausgemeinschaft für alle Personen vorliegt).
* **Abs 2 und Abs 3 erster Fall:** Beide haben „bis zu zwei Jahren“; das Modell fasst sie zu einer Stufe zusammen (`rahmenZweiJahre`) und unterscheidet sie im Ergebnis nicht.

## Befunde

* **Vier Stufen (`beurteile136_ausgaenge`):** Grundrahmen bis sechs Monate oder 360 Tagessätze; Abs 2 oder Schaden über 5 000 Euro: bis zwei Jahre; Schaden über 300 000 Euro: bis drei Jahre. Alle Vergehen.
* **Abs 4 schließt die Strafbarkeit aus (`abs4_nie_strafbar`):** Der Täter ist nicht zu bestrafen, wenn ein Angehöriger in Hausgemeinschaft oder der Dienstgeber (mit genereller Berechtigung) die Berechtigung hat; das ist kein „kein Tatbestand“, sondern `nichtZuBestrafenAbs4`.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Fahrzeug, Maschinenkraft, Gebrauch, Einwilligung, Gewalt über das Fahrzeug, Hausgemeinschaft, Anvertrauen), sind Wertungen des Aufrufers.

## Nicht modelliert

* Die Handlungen der §§ 129 bis 131 im Einzelnen, Konkurrenz (RS0130727), Beteiligung (RS0089517, § 12), Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 136 StGB, OGH RS0093826, RS0093818, RS0093593, RS0132180, RS0094235, RS0130727, RS0089517, RS0093922 | `rahmen_grenzen`, `rahmen_deliktsart`, `schwelle_grenzen`, `beurteile136_ausgaenge`, `abs4_nie_strafbar`, `ohne_vorsatz_kein_tatbestand136`

namespace AustrianLawLean.StGB.Fahrzeuggebrauch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Strafrahmen der Freiheitsstrafe (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber welche Stufe gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  /-- Abs 4: Der Täter ist nicht zu bestrafen (der Tatbestand ist erfüllt). -/
  | nichtZuBestrafenAbs4
  deriving DecidableEq, Repr

/-- § 136 Abs 1: bis zu sechs Monaten oder bis zu 360 Tagessätzen.
    @key p136/abs1 -/
def rahmenGrund : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 136 Abs 2 und Abs 3 erster Fall: bis zu zwei Jahren.
    @key p136/abs2 -/
def rahmenZweiJahre : Strafrahmen := ⟨0, 24, none⟩

/-- § 136 Abs 3 zweiter Fall (Schaden über 300 000 Euro): bis zu drei Jahren.
    @key p136/abs3 -/
def rahmenDreiJahre : Strafrahmen := ⟨0, 36, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat noch einen Tagessatz darüber. -/
theorem rahmen_grenzen :
    rahmenGrund.zulaessig 6 = true ∧ rahmenGrund.zulaessig 7 = false ∧ rahmenGrund.geldstrafeZulaessig 360 = true ∧ rahmenGrund.geldstrafeZulaessig 361 = false ∧
    rahmenZweiJahre.zulaessig 24 = true ∧ rahmenZweiJahre.zulaessig 25 = false ∧ rahmenDreiJahre.zulaessig 36 = true ∧ rahmenDreiJahre.zulaessig 37 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmenGrund.zulaessig 0 = true ∧ rahmenZweiJahre.zulaessig 0 = true ∧ rahmenDreiJahre.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Alle drei Rahmen sind Vergehen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenGrund) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenZweiJahre) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenDreiJahre) = .vergehen := by
  decide

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- Aus einer Liste von Bedingungen mit Rahmen (höchster zuerst) wählt die Rechtsfolge: Der erste Rahmen, dessen Bedingung `ja` ist, gilt, wenn vorher keine Bedingung offen war; war vorher eine offen, ist
    der Rahmen offen; sonst gilt der Grundrahmen (auch hier `rahmenOffen`, wenn eine Bedingung offen war). -/
def waehleRahmen (stufen : List (Wertung × Strafrahmen)) (grund : Strafrahmen) (offenGesehen : Bool) : Ergebnis :=
  match stufen with
  | [] => if offenGesehen then .rahmenOffen else .strafbar grund
  | (.ja, r) :: _ => if offenGesehen then .rahmenOffen else .strafbar r
  | (.nein, _) :: rest => waehleRahmen rest grund offenGesehen
  | (.offen, _) :: rest => waehleRahmen rest grund true

/-- **Satz (Wirkung offener Bedingungen):** Eine offene Bedingung vor einer erfüllten macht den Rahmen offen; steht eine Bedingung offen, bleibt es auch ohne weitere Stufe offen; ohne offene Bedingung gilt die erste erfüllte Stufe, sonst der Grundrahmen. -/
theorem waehleRahmen_offen_wirkt (a b g : Strafrahmen) :
    waehleRahmen [(.offen, a), (.ja, b)] g false = .rahmenOffen ∧ waehleRahmen [(.nein, a)] g true = .rahmenOffen ∧ waehleRahmen [(.ja, a)] g true = .rahmenOffen ∧
    waehleRahmen [(.ja, a), (.ja, b)] g false = .strafbar a ∧ waehleRahmen [(.nein, a), (.ja, b)] g false = .strafbar b ∧ waehleRahmen [(.nein, a)] g false = .strafbar g := by
  simp [waehleRahmen]

/-- Der Schaden übersteigt die Grenze (in Cent): `ja`, wenn größer, `nein`, wenn nicht größer, `offen`, wenn der Schaden unbekannt ist. Genau die Grenze übersteigt sie nicht.
    @key p136/abs3 -/
def schwelle (grenzeCent : Nat) (schadenCent : Option Nat) : Wertung :=
  match schadenCent with
  | none => .offen
  | some n => ofBool (decide (grenzeCent < n))

/-- **Satz (Wertgrenzen, beidseitig):** 5 000 Euro übersteigen die Grenze nicht, 5 000,01 Euro schon; 300 000 Euro nicht, 300 000,01 Euro schon; ein unbekannter Schaden ist `offen`, nie `nein`. -/
theorem schwelle_grenzen :
    schwelle Delikte.wertgrenzeKleinCent (some 500000) = .nein ∧ schwelle Delikte.wertgrenzeKleinCent (some 500001) = .ja ∧
    schwelle Delikte.wertgrenzeGrossCent (some 30000000) = .nein ∧ schwelle Delikte.wertgrenzeGrossCent (some 30000001) = .ja ∧
    schwelle Delikte.wertgrenzeKleinCent none = .offen ∧ schwelle Delikte.wertgrenzeGrossCent none = .offen := by
  decide

/-- Der Sachverhalt für § 136. -/
structure Fahrzeug where
  /-- Das Fahrzeug ist zum Antrieb mit Maschinenkraft eingerichtet (Wertung). -/
  maschinenkraft : Wertung := .offen
  /-- Der Täter handelt ohne Einwilligung des Berechtigten (Wertung; RS0093826). -/
  ohneEinwilligung : Wertung := .offen
  /-- Der Täter nimmt das Fahrzeug in Gebrauch: Ingangsetzen und Gebrauch (Wertung; RS0093922, RS0093985). -/
  inGebrauchGenommen : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 2: Der Täter verschafft sich die Gewalt über das Fahrzeug durch eine der in den §§ 129 bis 131 geschilderten Handlungen (Wertung; RS0094061, RS0094235). -/
  gewaltDurchHandlungNach129bis131 : Wertung := .offen
  /-- Abs 3: Der Schaden am Fahrzeug, an der Ladung oder durch Verbrauch von Betriebsmitteln in Cent; `none`, wenn unbekannt. -/
  schadenCent : Option Nat := none
  /-- Abs 4: Die Berechtigung zur Verfügung steht dem Ehegatten, eingetragenen Partner, Verwandten in gerader Linie, Bruder oder Schwester oder einem anderen Angehörigen zu, wobei der Aufrufer die Hausgemeinschaft nach seiner Lesart berücksichtigt (Wertung; siehe Spannungen). -/
  angehoerigerBerechtigt : Wertung := .offen
  /-- Abs 4: Das Fahrzeug war dem Täter von seinem dazu berechtigten Dienstgeber anvertraut (Wertung; RS0132180). -/
  dienstgeberAnvertraut : Wertung := .offen
  /-- Abs 4 Satz 2: Die Berechtigung ist bloß vorübergehend (Wertung). -/
  berechtigungNurVorubergehend : Wertung := .offen
  /-- Abs 4 Satz 3: Der Täter ist Beteiligter (§ 12) an einer Tat, deren Haupttäter nach Abs 4 straflos ist (Wertung). -/
  beteiligterAnStraflosemTaeter : Wertung := .offen
  deriving Repr

/-- § 136 Abs 1 (Kleene-„und“).
    @key p136/abs1 -/
def tatbestand136 (s : Fahrzeug) : Wertung :=
  und (und s.maschinenkraft s.ohneEinwilligung) (und s.inGebrauchGenommen s.vorsatz)

/-- Der Ausschluss nach Abs 4: Berechtigung des Angehörigen in Hausgemeinschaft oder anvertraut vom Dienstgeber, jeweils nicht bloß vorübergehend; ebenso für Beteiligte (Satz 3).
    @key p136/abs4/satz1 @key p136/abs4/satz2 @key p136/abs4/satz3 -/
def ausschluss (s : Fahrzeug) : Wertung :=
  oder (und (oder s.angehoerigerBerechtigt s.dienstgeberAnvertraut) (nicht s.berechtigungNurVorubergehend)) s.beteiligterAnStraflosemTaeter

/-- § 136 mit den Stufen und dem Ausschluss nach Abs 4.
    @key p136/abs2 @key p136/abs3 -/
def beurteile136 (s : Fahrzeug) : Ergebnis :=
  match tatbestand136 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match ausschluss s with
    | .ja => .nichtZuBestrafenAbs4
    | .offen => .offen
    | .nein =>
      match waehleRahmen [(schwelle Delikte.wertgrenzeGrossCent s.schadenCent, rahmenDreiJahre),
                          (oder s.gewaltDurchHandlungNach129bis131 (schwelle Delikte.wertgrenzeKleinCent s.schadenCent), rahmenZweiJahre)] rahmenGrund false with
      | .strafbar r => .strafbar r
      | _ => .rahmenOffen

/-- Ein Sachverhalt, in dem § 136 Abs 1 voll erfüllt ist (Beispiel). -/
def voll136 : Fahrzeug :=
  { maschinenkraft := .ja, ohneEinwilligung := .ja, inGebrauchGenommen := .ja, vorsatz := .ja, gewaltDurchHandlungNach129bis131 := .nein, schadenCent := some 0,
    angehoerigerBerechtigt := .nein, dienstgeberAnvertraut := .nein, berechtigungNurVorubergehend := .nein, beteiligterAnStraflosemTaeter := .nein }

/-- Das Beispiel `voll136` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll136_entschieden :
    voll136.maschinenkraft ≠ .offen ∧ voll136.ohneEinwilligung ≠ .offen ∧ voll136.inGebrauchGenommen ≠ .offen ∧ voll136.vorsatz ≠ .offen ∧ voll136.gewaltDurchHandlungNach129bis131 ≠ .offen ∧ voll136.angehoerigerBerechtigt ≠ .offen ∧ voll136.dienstgeberAnvertraut ≠ .offen ∧ voll136.berechtigungNurVorubergehend ≠ .offen ∧ voll136.beteiligterAnStraflosemTaeter ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll136` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll136_beispieldaten :
    voll136.schadenCent = some 0 :=
  rfl

/-- Befund (§ 136, alle Ausgänge): vier Stufen mit Grenzfällen; unbekannter Schaden: `rahmenOffen`; Abs 4: `nichtZuBestrafenAbs4`, nicht bei bloß vorübergehender Berechtigung; ohne Fahrzeug, ohne Einwilligungsmangel, ohne Gebrauch oder ohne Vorsatz: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile136_ausgaenge :
    beurteile136 voll136 = .strafbar rahmenGrund ∧
    beurteile136 { voll136 with schadenCent := some 500000 } = .strafbar rahmenGrund ∧
    beurteile136 { voll136 with schadenCent := some 500001 } = .strafbar rahmenZweiJahre ∧
    beurteile136 { voll136 with schadenCent := some 30000000 } = .strafbar rahmenZweiJahre ∧
    beurteile136 { voll136 with schadenCent := some 30000001 } = .strafbar rahmenDreiJahre ∧
    beurteile136 { voll136 with schadenCent := none } = .rahmenOffen ∧
    beurteile136 { voll136 with gewaltDurchHandlungNach129bis131 := .ja } = .strafbar rahmenZweiJahre ∧
    beurteile136 { voll136 with gewaltDurchHandlungNach129bis131 := .offen } = .rahmenOffen ∧
    beurteile136 { voll136 with angehoerigerBerechtigt := .ja } = .nichtZuBestrafenAbs4 ∧
    beurteile136 { voll136 with dienstgeberAnvertraut := .ja } = .nichtZuBestrafenAbs4 ∧
    beurteile136 { voll136 with angehoerigerBerechtigt := .ja, berechtigungNurVorubergehend := .ja } = .strafbar rahmenGrund ∧
    beurteile136 { voll136 with beteiligterAnStraflosemTaeter := .ja } = .nichtZuBestrafenAbs4 ∧
    beurteile136 { voll136 with angehoerigerBerechtigt := .offen } = .offen ∧
    beurteile136 { voll136 with maschinenkraft := .nein } = .keinTatbestand ∧
    beurteile136 { voll136 with ohneEinwilligung := .nein } = .keinTatbestand ∧
    beurteile136 { voll136 with inGebrauchGenommen := .nein } = .keinTatbestand ∧
    beurteile136 { voll136 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile136 { voll136 with maschinenkraft := .offen } = .offen ∧
    beurteile136 { voll136 with ohneEinwilligung := .offen } = .offen ∧
    beurteile136 { voll136 with inGebrauchGenommen := .offen } = .offen ∧
    beurteile136 { voll136 with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Abs 4):** Steht der Ausschluss fest und ist der Tatbestand erfüllt, ist das Ergebnis `nichtZuBestrafenAbs4`, nie ein Rahmen. -/
theorem abs4_nie_strafbar (s : Fahrzeug) (ht : tatbestand136 s = .ja) (ha : ausschluss s = .ja) : beurteile136 s = .nichtZuBestrafenAbs4 := by
  unfold beurteile136
  rw [ht, ha]

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 136 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_vorsatz_kein_tatbestand136 (s : Fahrzeug) (h : s.vorsatz = .nein) : beurteile136 s = .keinTatbestand := by
  unfold beurteile136 tatbestand136
  simp [h, und_nein_rechts]

end AustrianLawLean.StGB.Fahrzeuggebrauch
