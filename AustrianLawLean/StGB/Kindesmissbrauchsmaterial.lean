import AustrianLawLean.Grundlagen.Wertung

/-!
# Bildliches sexualbezogenes Kindesmissbrauchsmaterial und bildliche sexualbezogene Darstellungen minderjähriger Personen (§ 207a StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 207a (`NOR40256405`).

Zitat:
* **§ 207a StGB:** „Wer eine Abbildung oder Darstellung nach Abs. 4 […] herstellt oder […] einem anderen anbietet, verschafft, überlässt, vorführt oder sonst zugänglich macht, […] ist mit Freiheitsstrafe von sechs Monaten bis zu drei Jahren zu bestrafen. […] Mit Freiheitsstrafe von einem bis zu fünf Jahren ist zu bestrafen, wer die Tat nach Abs. 1 in Bezug auf viele Abbildungen oder Darstellungen nach Abs. 4 begeht. […] Mit Freiheitsstrafe von einem bis zu fünf Jahren ist zu bestrafen, wer eine Abbildung oder Darstellung nach Abs. 4 zum Zweck der Verbreitung herstellt, einführt, befördert oder ausführt oder eine Tat nach Abs. 1 gewerbsmäßig begeht. Mit Freiheitsstrafe von einem bis zu zehn Jahren ist zu bestrafen, wer die Tat als Mitglied einer kriminellen Vereinigung oder so begeht, dass sie einen besonders schweren Nachteil der minderjährigen Person zur Folge hat; ebenso ist zu bestrafen, wer eine Abbildung oder Darstellung nach Abs. 4 unter Anwendung schwerer Gewalt herstellt oder bei der Herstellung das Leben der dargestellten minderjährigen Person vorsätzlich oder grob fahrlässig (§ 6 Abs. 3) gefährdet. […] Mit Freiheitsstrafe von einem bis zu zehn Jahren ist zu bestrafen, wer die Tat nach Abs. 2 erster Satz in Bezug auf viele Abbildungen oder Darstellungen nach Abs. 4 begeht. […] Wer sich eine Abbildung oder Darstellung einer mündigen minderjährigen Person nach Abs. 4 Z 3 und 4 verschafft oder eine solche besitzt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. Mit Freiheitsstrafe bis zu drei Jahren ist zu bestrafen, wer sich eine Abbildung oder Darstellung einer unmündigen Person nach Abs. 4 verschafft oder eine solche besitzt. […] Nach Abs. 3 wird auch bestraft, wer im Internet wissentlich auf eine Abbildung oder Darstellung nach Abs. 4 zugreift. […] Wer die Tat nach Abs. 3 oder Abs. 3a in Bezug auf viele Abbildungen oder Darstellungen einer mündigen minderjährigen Person nach Abs. 4 begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu drei Jahren zu bestrafen, jedoch mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, wenn es sich dabei auch oder ausschließlich um viele Abbildungen oder Darstellungen einer unmündigen Person nach Abs. 4 handelt. […] Bildliches sexualbezogenes Kindesmissbrauchsmaterial und bildliche sexualbezogene Darstellungen minderjähriger Personen sind eine oder mehrere […] wirklichkeitsnahe Abbildungen einer geschlechtlichen Handlung an einer unmündigen Person oder einer unmündigen Person an sich selbst, an einer anderen Person oder mit einem Tier, […] wirklichkeitsnahe Abbildungen eines Geschehens mit einer unmündigen Person, dessen Betrachtung nach den Umständen den Eindruck vermittelt, dass es sich dabei um eine geschlechtliche Handlung an der unmündigen Person oder der unmündigen Person an sich selbst, an einer anderen Person oder mit einem Tier handelt, […] wirklichkeitsnahe Abbildungen […] einer geschlechtlichen Handlung im Sinne der Z 1 oder eines Geschehens im Sinne der Z 2, jedoch mit mündigen Minderjährigen, oder […] der Genitalien oder der Schamgegend Minderjähriger, […] soweit es sich um reißerisch verzerrte, auf sich selbst reduzierte und von anderen Lebensäußerungen losgelöste Abbildungen handelt, die der sexuellen Erregung des Betrachters dienen; […] bildliche Darstellungen, deren Betrachtung – zufolge Veränderung einer Abbildung oder ohne Verwendung einer solchen – nach den Umständen den Eindruck vermittelt, es handle sich um eine Abbildung nach den Z 1 bis 3. […] Nach Abs. 1, Abs. 1a, Abs. 3, Abs. 3a und Abs. 3b ist nicht zu bestrafen, wer […] eine Abbildung einer mündigen minderjährigen Person nach Abs. 4 Z 3 mit deren Einwilligung und zu deren oder seinem eigenen Gebrauch herstellt oder besitzt oder […] eine Darstellung einer mündigen minderjährigen Person nach Abs. 4 Z 4 zu seinem eigenen Gebrauch herstellt oder besitzt, sofern mit der Tat keine Gefahr der Verbreitung der Darstellung verbunden ist. […] Nicht zu bestrafen ist ferner, wer […] in den Fällen des Abs. 1, Abs. 1a, Abs. 2 erster Fall, Abs. 2a in Verbindung mit Abs. 2 erster Fall, Abs. 3 und Abs. 3b eine Abbildung oder Darstellung einer mündigen minderjährigen Person nach Abs. 4 Z 3 oder 4 von sich selbst herstellt, besitzt, oder anderen zu deren eigenem Gebrauch anbietet, verschafft, überlässt, vorführt oder sonst zugänglich macht oder […] eine Abbildung oder Darstellung einer unmündigen minderjährigen Person nach Abs. 4 von sich selbst besitzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt zu einem Sachverhalt an, ob der Tatbestand erfüllt ist, welche Strafdrohung nach den Stufen der Absätze 1 bis 3b gilt und ob ein Strafausschluss nach Abs 5 oder 6 eingreift.
„Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“; fehlende Angaben (Wertungen) führen zu `offen`, eine offene Stufe zu „strafbar, Rahmen offen“. Das Modul legt keinen
allgemeinen Baustein an; `Rahmen`, `Ergebnis` und die Stufenauswahl `waehle` sind lokal und schmal (später ersetzbar durch `Strafrahmen` und `qualifiziere` des Allgemeinen Teils, Paket 1).
Es enthält keine Beratung zu Straftaten, nur ein Modell der Rechtslage und beschreibt kein Material.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 207a (11 Treffer, zehn gelesen, ein Treffer nicht gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 207a, OGH **RS0128662** (`ECLI:AT:OGH0002:2013:RS0128662`, 14Os26/13z; 14Os44/14y; 13Os62/14p; 15Os51/15m; 11Os54/21g; 12Os22/23m; 11Os59/25y; 2025-09-09): »§ 207a StGB pönalisiert den Besitz pornographischer Darstellungen (mündiger und unmündiger) Minderjähriger, deren Definition sich in Abs 4 dieser Bestimmung findet. Zur Subsumtion von Lichtbildern und Videos unter den Tatbestand des § 207a StGB bedarf es daher jeweils den Kriterien dieses normativen Tatbestandsmerkmals entsprechender (deskriptiver) Sachverhaltsfeststellungen, die jedoch einer Entscheidung, die sich insoweit in der bloßen Anführung der verba legalia […] erschöpft, nicht zu entnehmen sind.« Zur Subsumtion unter Abs 4: Es braucht Feststellungen zu den Kriterien der Begriffsbestimmung, die bloße Wiederholung ‚pornographische Darstellungen Minderjähriger‘ genügt nicht. Im Modell die Wertung `abs4Erfuellt`, die der Aufrufer nach den Kriterien des Abs 4 entscheidet.
* § 207a, OGH **RS0132691** (`ECLI:AT:OGH0002:2019:RS0132691`, 11Os60/19m; 15Os22/26p; 2026-03-25): »Strafbarer Besitz von Gegenständen ist idR als Dauerdelikt konzipiert.« Besitz ist idR Dauerdelikt: Das Modell beurteilt den Besitz zu einem Zeitpunkt (Tat zur Zeit des Besitzes); die Dauer ist nicht modelliert.
* § 207a, OGH **RS0132692** (`ECLI:AT:OGH0002:2019:RS0132692`, 11Os60/19m; 13Os71/19v; 12Os145/24a; 11Os150/24d; 11Os13/25h; 11Os59/25y; 14Os71/25k; 14Os8/26x; 2026-03-17): »Mehrere Begehungsformen eines alternativen Mischdelikts können - weil sie eine strafbare Handlung bilden - nicht in (Konkurrenz oder) Scheinkonkurrenz zueinander stehen. Verschafft sich der Täter eine verpönte Darstellung (als Tatobjekt des § 207a Abs 3 erster Satz StGB) und besitzt er sie anschließend, wird diese - eine strafbare Handlung begründende - eine Tat demnach bis zu dem Zeitpunkt begangen (§ 67 Abs 1 StGB), in dem der Besitz endet. Erstreckt sich die Tat über den zeitlichen Geltungsbereich verschiedener Normenlagen, ist das für den Günstigkeitsvergleich (§ 61 StGB) maßgebliche Tatzeitrecht jenes, das zu dem Zeitpunkt in Geltung stand, als sie zuletzt begangen wurde.« Verschaffen und Besitzen bilden eine Tat (alternatives Mischdelikt); das Modell führt beides als getrennte Tatformen mit gleichem Rahmen (`Tat207a.verschaffen`, `Tat207a.besitzen`), weil die Ausschlüsse nur das Besitzen nennen.
* § 207a, OGH **RS0130262** (`ECLI:AT:OGH0002:2015:RS0130262`, 15Os51/15m; 13Os139/17s; 11Os59/25y; 14Os142/25a; 2026-02-17): »Der Besitz (§ 207a Abs 3 StGB) pornographischer Darstellungen Minderjähriger wird nur insoweit von der Herstellung dieses Materials (§ 207a Abs 1 Z 1 StGB) konsumiert, als er bereits mit der Herstellung notwendig einhergeht. Denn der (darüber hinausgehende) Besitz einer solchen Darstellung prolongiert die Verletzung der Interessen der konkret betroffenen minderjährigen Personen und erhöht auch die Gefahr, dass das Material weitere Verbreitung findet.« Konkurrenz: Besitz wird von der Herstellung nur insoweit konsumiert, als er mit ihr notwendig einhergeht. Nicht modelliert.
* § 207a, OGH **RS0127379** (`ECLI:AT:OGH0002:2011:RS0127379`, 11Os152/11d; 15Os103/13f; 15Os51/15m; 13Os139/17s; 14Os53/21g; 13Os1/23f; 14Os71/25k; 2025-09-04): »Der Besitz (§ 207a Abs 3 StGB) einer zuvor selbst hergestellten pornografischen Darstellung mit Unmündigen ist eine vorbestrafte Nachtat zu § 207a Abs 1 Z 1 StGB.« Konkurrenz: Besitz einer selbst hergestellten Darstellung ist mitbestrafte Nachtat zu Abs 1 Z 1 (frühere Fassung). Nicht modelliert.
* § 207a, OGH **RS0123352** (`ECLI:AT:OGH0002:2008:RS0123352`, 11Os21/08k (11Os22/08g); 2008-04-01): »§ 207a Abs 1 Z 3 StGB ist als alternatives Mischdelikt konzipiert. Es sollen im Sinne eines umfassenden Rechtsgutschutzes alle Handlungen umfasst werden, durch die das verpönte Material zur Kenntnis Dritter gelangen kann, vor allem die Verbreitung im Wege aktueller Informationstechnologie (WK-StGB - 2 § 207a Rz 1, 5, 18, 19). Wer also etwa einschlägige Inhalte auf einer einschränkungslos erreichbaren Internetseite abrufbar macht, handelt tatbildlich im Sinn von § 207a Abs 1 Z 3 StGB. Wurden durch die Veröffentlichung der Bilder auf der Website die pornographischen Darstellungen lediglich einem bewusst auf die Website zugreifenden Personenkreis zugänglich gemacht, verwirklicht das Versenden eines Hyperlinks dieser Homepage an eine weitere Person den empfängerorientierten (arg […]) Tatbestand des § 207a Abs 1 Z 3 StGB neuerlich - wegen des quantitativ und qualitativ höheren Unrechtgehalts in echter Realkonkurrenz.« Zum früheren Abs 1 Z 3 (Zugänglichmachen im Internet) als alternatives Mischdelikt; das heutige Abs 1 Z 2 nennt „zugänglich macht“. Das Modell führt `Tat207a.zugaenglichMachen`.
* § 207a, OGH **RI0100025** (`ECLI:AT:OLG0819:2015:RI0100025`, 6Bs309/14p; 2015-01-16): »Auch jugendliche Darsteller können durch das Herstellen pornografischer Aufnahmen von sich selbst die Tatbestände des § 207a Abs 2 erster Fall und Abs 1 Z 2 StGB erfüllen.« OLG-Rechtssatz (kein OGH) von 2015. Das Modell folgt dem Wortlaut des geltenden Abs 6 (`ausschluss207a`); ob der Rechtssatz auf die geltende Fassung noch passt, ist nicht geprüft (keine belegte Spannung).
* Gelesen und gestrichen (frühere Fassung des Begriffs der Unzucht, Einziehung oder bloße Rechtsfolgen, kein Merkmal des Modells): RS0110455, RS0110454 (Unzucht, Nacktaufnahmen: frühere Fassung), RL0000170 (Einziehung eines Mobiltelefons).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* Abs 2 Satz 2 beginnt mit „die Tat“ (als Mitglied einer kriminellen Vereinigung oder mit besonders schwerem Nachteil). Der Wortlaut sagt nicht, ob „die Tat“ nur die Taten des Abs 2 Satz 1 oder auch die des Abs 1 meint; das Modell
  liest „die Tat“ als Tat nach Abs 2 Satz 1 (Zweck der Verbreitung oder gewerbsmäßige Tat nach Abs 1; qualifikationAbs2Satz2). Die zweite Alternative („ebenso … unter Anwendung schwerer Gewalt herstellt“) gilt für das Herstellen.
* Abs 3b nennt für die „viele Abbildungen“ keine Zahl; das Modell führt „viele“ als Wertung viele.
* Abs 6 Z 1 umfasst „Abs. 3“ und „Abs. 3b“, nicht „Abs. 3a“ (Zugreifen im Internet); das Modell wendet Abs 6 daher auf Tat207a.internetZugriff nicht an.
* Abs 5 nennt „Abs. 1, Abs. 1a, Abs. 3, Abs. 3a und Abs. 3b“, nicht Abs 2; die Ausschlüsse des Abs 5 greifen im Modell daher nicht bei der Verbreitungsvorbereitung. Abs 6 Z 1 nennt Abs 2 nur im „ersten Fall“; bei gewerbsmäßigem Herstellen oder Zugänglichmachen (Abs 2 zweiter Fall) greifen Abs 5 und Abs 6 Z 1 im Modell nicht.
* Abs 5 und Abs 6 Z 2 nennen nur „herstellt oder besitzt“ beziehungsweise „besitzt“, nicht „sich verschafft“; das Modell trennt deshalb Verschaffen und Besitzen (gleicher Rahmen nach Abs 3).

## Befunde

* **Stufen (`beispiele_207a`):** Herstellen und Zugänglichmachen sechs Monate bis drei Jahre (Abs 1), viele Abbildungen ein bis fünf Jahre (Abs 1a), Verbreitungszweck oder gewerbsmäßig ein bis fünf Jahre (Abs 2), viele nach Abs 2 oder kriminelle Vereinigung, besonders schwerer Nachteil, schwere Gewalt ein bis zehn Jahre.
  Besitz und Verschaffen bis zwei Jahre (mündig) oder bis drei Jahre (unmündig), viele sechs Monate bis drei beziehungsweise fünf Jahre (Abs 3b).
* **Strafausschlüsse (`ausschluesse_207a`):** Abs 5 (Einwilligung, eigener Gebrauch) und Abs 6 (Abbildung von sich selbst) gelten nur bei mündigen Minderjährigen (Abs 6 Z 2: Besitz einer Abbildung der unmündigen Person von sich selbst).

**Annahmen:**
* Alle unbestimmten Begriffe (Abbildung nach Abs 4, viele, gewerbsmäßig, Verbreitungszweck, kriminelle Vereinigung, besonders schwerer Nachteil, schwere Gewalt, Lebensgefährdung, Vorsatz) sind Wertungen mit der Voreinstellung `offen`.
* Das Modell prüft das Alter der dargestellten Person nicht selbst, sondern nimmt es als Eingabe (`Dargestellter`).

## Nicht modelliert

* Versuch, Beteiligung, Konkurrenz, Strafzumessung, Verjährung, Tagessatzhöhe (§ 19), Einziehung (§ 26), Übergangsrecht; der Inhalt der Abbildungen (nicht beschrieben).
* Abs 4 Satz 1 und die Ziffern 1 bis 4 werden als Begriffsbestimmung in der Eingabe `abs4Erfuellt` geführt, nicht Merkmal für Merkmal ausgewertet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 207a StGB (Stufen, Strafausschlüsse Abs 5 und 6), OGH RS0128662, RS0132691, RS0132692, RS0130262, RS0127379, RS0123352 | `beispiele_207a`, `ausschluesse_207a`

namespace AustrianLawLean.StGB.Kindesmissbrauchsmaterial

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe von … bis … Monaten (Untergrenze 0: keine besondere). -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  deriving DecidableEq, Repr

/-- Ergebnis einer Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt. -/
  | keinTatbestand
  /-- Ein Strafausschluss (Abs 5 oder 6) greift ein: der Täter ist nicht zu bestrafen (gleich, ob der Tatbestand erfüllt wäre). -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; eine strengere Stufe ist offen, mindestens gilt der angegebene Rahmen. -/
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

/-- Stufenauswahl: Die Stufen stehen von der strengsten zur mildesten; die erste erfüllte (`ja`) bestimmt den Rahmen; eine offene Stufe lässt den Rahmen offen (mindestens der Rahmen der folgenden Stufen). -/
def waehle : List (Wertung × Rahmen) → Rahmen → Rahmen × Bool
  | [], grund => (grund, false)
  | (w, r) :: rest, grund =>
    match w with
    | ja => (r, false)
    | nein => waehle rest grund
    | offen => ((waehle rest grund).1, true)

/-- Ergebnis der Stufenauswahl: genauer Rahmen oder „strafbar, Rahmen offen“. -/
def stufenErgebnis (stufen : List (Wertung × Rahmen)) (grund : Rahmen) : Ergebnis :=
  if (waehle stufen grund).2 then .strafbarRahmenOffen (waehle stufen grund).1 else .strafbar (waehle stufen grund).1

/-- Die Tat nach § 207a. -/
inductive Tat207a where
  /-- Herstellen (Abs 1 Z 1). -/
  | herstellen
  /-- Einem anderen anbieten, verschaffen, überlassen, vorführen oder sonst zugänglich machen (Abs 1 Z 2). -/
  | zugaenglichMachen
  /-- Zum Zweck der Verbreitung herstellen, einführen, befördern oder ausführen (Abs 2 Satz 1). -/
  | verbreitungsvorbereitung
  /-- Sich verschaffen (Abs 3). -/
  | verschaffen
  /-- Besitzen (Abs 3). -/
  | besitzen
  /-- Im Internet wissentlich zugreifen (Abs 3a). -/
  | internetZugriff
  deriving DecidableEq, Repr

/-- Die dargestellte Person: unmündig oder mündig minderjährig (Eingabe). -/
inductive Dargestellter where
  /-- Unmündige Person (unter 14 Jahren). -/
  | unmuendig
  /-- Mündige minderjährige Person (14 bis 17 Jahre). -/
  | muendig
  deriving DecidableEq, Repr

/-- Welche Ziffer des Abs 4 auf die Abbildung oder Darstellung zutrifft (Eingabe). -/
inductive Ziffer where
  /-- Z 1: wirklichkeitsnahe Abbildung einer geschlechtlichen Handlung. -/
  | z1
  /-- Z 2: wirklichkeitsnahe Abbildung eines Geschehens, das den Eindruck einer geschlechtlichen Handlung vermittelt. -/
  | z2
  /-- Z 3: Abbildung mit mündigen Minderjährigen oder von Genitalien oder Schamgegend Minderjähriger (reißerisch verzerrt). -/
  | z3
  /-- Z 4: bildliche Darstellung, die den Eindruck einer Abbildung nach den Z 1 bis 3 vermittelt. -/
  | z4
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 207a. -/
structure Material where
  /-- Die Tat. -/
  tat : Tat207a
  /-- Die dargestellte Person. -/
  dargestellt : Dargestellter
  /-- Die Ziffer des Abs 4. -/
  ziffer : Ziffer
  /-- Die Abbildung oder Darstellung erfüllt die Kriterien des Abs 4 (Wertung; RS0128662). -/
  abs4Erfuellt : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; bei Abs 3a wissentlich; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat bezieht sich auf viele Abbildungen oder Darstellungen (Abs 1a, 2a, 3b; Wertung). -/
  viele : Wertung := .offen
  /-- Der Täter handelt gewerbsmäßig (Abs 2 Satz 1; Wertung). -/
  gewerbsmaessig : Wertung := .offen
  /-- Der Täter handelt als Mitglied einer kriminellen Vereinigung (Abs 2 Satz 2; Wertung). -/
  kriminelleVereinigung : Wertung := .offen
  /-- Die Tat hat einen besonders schweren Nachteil der minderjährigen Person zur Folge (Abs 2 Satz 2; Wertung). -/
  besondersSchwererNachteil : Wertung := .offen
  /-- Das Herstellen erfolgt unter Anwendung schwerer Gewalt oder gefährdet das Leben der Person vorsätzlich oder grob fahrlässig (Abs 2 Satz 2; Wertung). -/
  schwereGewaltOderLebensgefahr : Wertung := .offen
  /-- Abs 5 Z 1: mit Einwilligung der mündigen Person und zu deren oder seinem eigenen Gebrauch hergestellt oder besessen (Wertung). -/
  einwilligungEigenerGebrauch : Wertung := .offen
  /-- Abs 5 Z 2: zu seinem eigenen Gebrauch hergestellt oder besessen, ohne Gefahr der Verbreitung (Wertung). -/
  eigenerGebrauchOhneVerbreitung : Wertung := .offen
  /-- Abs 6: Die Abbildung oder Darstellung zeigt den Täter selbst (Wertung). -/
  vonSichSelbst : Wertung := .offen
  /-- Abs 6 Z 1: Die Abbildung wird anderen nur zu deren eigenem Gebrauch angeboten, verschafft, überlassen, vorgeführt oder zugänglich gemacht (Wertung). -/
  nurEigenerGebrauchDerAnderen : Wertung := .offen
  deriving Repr

/-- Gehört die Tat zu den Taten des Abs 1 oder 2 (Herstellen, Zugänglichmachen, Verbreitungsvorbereitung)? -/
def istAbs12 (t : Tat207a) : Bool :=
  match t with
  | .herstellen => true
  | .zugaenglichMachen => true
  | .verbreitungsvorbereitung => true
  | .verschaffen => false
  | .besitzen => false
  | .internetZugriff => false

/-- Ist die Tat eine Tat nach Abs 2 Satz 1: zum Zweck der Verbreitung herstellen, einführen, befördern, ausführen, oder gewerbsmäßig nach Abs 1?
    @key p207a/abs2/satz1 -/
def abs2Satz1 (s : Material) : Wertung :=
  match s.tat with
  | .verbreitungsvorbereitung => ja
  | .herstellen => s.gewerbsmaessig
  | .zugaenglichMachen => s.gewerbsmaessig
  | _ => nein

/-- Qualifikation des Abs 2 Satz 2: Mitglied einer kriminellen Vereinigung oder besonders schwerer Nachteil bei einer Tat des Abs 2 Satz 1, oder schwere Gewalt oder Lebensgefährdung beim Herstellen.
    @key p207a/abs2/satz2 -/
def qualifikationAbs2Satz2 (s : Material) : Wertung :=
  oder (und (abs2Satz1 s) (oder s.kriminelleVereinigung s.besondersSchwererNachteil))
    (if s.tat == .herstellen then s.schwereGewaltOderLebensgefahr else nein)

/-- Tatbestand: Abbildung nach Abs 4 (die Ziffern 1 und 2 betreffen nur unmündige Personen), Tat, Vorsatz. Bei Abs 3 Satz 1 genügt jede Abbildung einer mündigen minderjährigen Person nach Z 3 und 4.
    @key p207a/abs1/satz1
    @key p207a/abs1/z1
    @key p207a/abs1/z2
    @key p207a/abs1/s1
    @key p207a/abs3a
    @nicht-modelliert p207a/abs4/satz1: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z1: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z2: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z3/satz1: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z3/lita: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z3/litb: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z3/s1: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet
    @nicht-modelliert p207a/abs4/z4: Die Merkmale der Abbildung oder Darstellung sind als eine Wertung (`abs4Erfuellt`) zusammengefasst, die der Aufrufer nach Abs 4 entscheidet -/
def tatbestand207a (s : Material) : Wertung :=
  und (ofBool (!(s.dargestellt == .muendig && (s.ziffer == .z1 || s.ziffer == .z2)))) (und s.abs4Erfuellt s.vorsatz)

/-- Strafrahmen: Abs 1 sechs Monate bis drei Jahre; Abs 1a (viele) ein bis fünf Jahre; Abs 2 Satz 1 ein bis fünf Jahre; Abs 2a (viele nach Abs 2 Satz 1) und Abs 2 Satz 2 ein bis zehn Jahre;
    Abs 3: Besitz oder Verschaffen bis zwei Jahre (mündig) oder bis drei Jahre (unmündig), Abs 3a wie Abs 3; Abs 3b (viele) sechs Monate bis drei Jahre, bei unmündigen sechs Monate bis fünf Jahre.
    @key p207a/abs1
    @key p207a/abs1a
    @key p207a/abs2a
    @key p207a/abs3/satz1
    @key p207a/abs3/satz2
    @key p207a/abs3b -/
def strafe207a (s : Material) : Ergebnis :=
  if istAbs12 s.tat then
    stufenErgebnis
      [(oder (qualifikationAbs2Satz2 s) (und (abs2Satz1 s) s.viele), ⟨12, 120⟩), (oder (abs2Satz1 s) s.viele, ⟨12, 60⟩)]
      ⟨6, 36⟩
  else
    stufenErgebnis
      [(und s.viele (ofBool (s.dargestellt == .unmuendig)), ⟨6, 60⟩), (s.viele, ⟨6, 36⟩)]
      (match s.dargestellt with
       | .unmuendig => ⟨0, 36⟩
       | .muendig => ⟨0, 24⟩)

/-- Strafausschlüsse des Abs 5 (Herstellen oder Besitzen einer Abbildung nach Z 3 mit Einwilligung zum eigenen Gebrauch oder einer Darstellung nach Z 4 zum eigenen Gebrauch ohne Verbreitungsgefahr, jeweils mündig)
    und des Abs 6 (Abbildung von sich selbst, mündig und nach Z 3 oder 4; Z 2: Besitz einer Abbildung der unmündigen Person von sich selbst).
    @key p207a/abs5/satz1
    @key p207a/abs5/z1
    @key p207a/abs5/z2
    @key p207a/abs6/satz1
    @key p207a/abs6/z1
    @key p207a/abs6/z2 -/
def ausschluss207a (s : Material) : Wertung :=
  let muendig := s.dargestellt == .muendig
  -- Abs 5 nennt Abs 2 nicht, Abs 6 Z 1 nur den ersten Fall: Bei gewerbsmäßigem Herstellen oder Zugänglichmachen (Abs 1 gewerbsmäßig = Abs 2 zweiter Fall) greifen sie nicht.
  let nichtGewerbsmaessig := nicht (und (ofBool (s.tat == .herstellen || s.tat == .zugaenglichMachen)) s.gewerbsmaessig)
  let herstellenOderBesitzen := s.tat == .herstellen || s.tat == .besitzen
  let abs5z1 := und nichtGewerbsmaessig (und (ofBool (muendig && herstellenOderBesitzen && s.ziffer == .z3)) s.einwilligungEigenerGebrauch)
  let abs5z2 := und nichtGewerbsmaessig (und (ofBool (muendig && herstellenOderBesitzen && s.ziffer == .z4)) s.eigenerGebrauchOhneVerbreitung)
  -- Abs 6 Z 1 nennt nur Herstellen, Besitzen und das Zugänglichmachen an andere zu deren eigenem Gebrauch; Sich-Verschaffen und Internetzugriff
  -- nicht. Die Verbreitungsvorbereitung (Abs 2 erster Fall) fasst Herstellen (erfasst) mit Einführen, Befördern und Ausführen (nicht genannt) zusammen: offen.
  let handlung6z1 : Wertung := match s.tat with
    | .herstellen | .besitzen => ja
    | .zugaenglichMachen => s.nurEigenerGebrauchDerAnderen
    | .verbreitungsvorbereitung => offen
    | .verschaffen | .internetZugriff => nein
  let abs6z1 := und nichtGewerbsmaessig (und (ofBool (muendig && (s.ziffer == .z3 || s.ziffer == .z4))) (und s.vonSichSelbst handlung6z1))
  let abs6z2 := und (ofBool (s.dargestellt == .unmuendig && s.tat == .besitzen)) s.vonSichSelbst
  oder (oder abs5z1 abs5z2) (oder abs6z1 abs6z2)

/-- Prüfung von § 207a.
    @key p207a/abs1 -/
def beurteile207a (s : Material) : Ergebnis :=
  entscheide (tatbestand207a s) (ausschluss207a s) (strafe207a s)

/-- Ein Sachverhalt, in dem der Tatbestand des Abs 1 (Herstellen) voll erfüllt ist, ohne Qualifikation und ohne Ausschluss (Beispiel). -/
def voll207a : Material :=
  { tat := .herstellen, dargestellt := .unmuendig, ziffer := .z1, abs4Erfuellt := .ja, vorsatz := .ja, viele := .nein, gewerbsmaessig := .nein,
    kriminelleVereinigung := .nein, besondersSchwererNachteil := .nein, schwereGewaltOderLebensgefahr := .nein, einwilligungEigenerGebrauch := .nein,
    eigenerGebrauchOhneVerbreitung := .nein, vonSichSelbst := .nein, nurEigenerGebrauchDerAnderen := .nein }

/-- Befund (§ 207a, Stufen): Abs 1 sechs Monate bis drei Jahre; viele ein bis fünf Jahre; Verbreitungszweck oder gewerbsmäßig ein bis fünf Jahre; viele nach Abs 2 sowie Qualifikationen ein bis zehn Jahre;
    Besitz bis zwei (mündig) oder drei Jahre (unmündig), viele sechs Monate bis drei beziehungsweise fünf Jahre; offene Stufen ergeben „Rahmen offen“. -/
theorem beispiele_207a :
    beurteile207a voll207a = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .zugaenglichMachen } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with viele := .ja } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with gewerbsmaessig := .ja } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with tat := .verbreitungsvorbereitung } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with tat := .verbreitungsvorbereitung, viele := .ja } = .strafbar ⟨12, 120⟩ ∧
    beurteile207a { voll207a with gewerbsmaessig := .ja, viele := .ja } = .strafbar ⟨12, 120⟩ ∧
    beurteile207a { voll207a with tat := .verbreitungsvorbereitung, kriminelleVereinigung := .ja } = .strafbar ⟨12, 120⟩ ∧
    beurteile207a { voll207a with tat := .verbreitungsvorbereitung, besondersSchwererNachteil := .ja } = .strafbar ⟨12, 120⟩ ∧
    beurteile207a { voll207a with kriminelleVereinigung := .ja } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with schwereGewaltOderLebensgefahr := .ja } = .strafbar ⟨12, 120⟩ ∧
    beurteile207a { voll207a with tat := .zugaenglichMachen, schwereGewaltOderLebensgefahr := .ja } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with viele := .offen } = .strafbarRahmenOffen ⟨6, 36⟩ ∧
    beurteile207a { voll207a with viele := .offen, gewerbsmaessig := .ja } = .strafbarRahmenOffen ⟨12, 60⟩ ∧
    beurteile207a { voll207a with gewerbsmaessig := .offen } = .strafbarRahmenOffen ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .besitzen } = .strafbar ⟨0, 36⟩ ∧
    beurteile207a { voll207a with tat := .besitzen, dargestellt := .muendig, ziffer := .z3 } = .strafbar ⟨0, 24⟩ ∧
    beurteile207a { voll207a with tat := .internetZugriff, dargestellt := .muendig, ziffer := .z4 } = .strafbar ⟨0, 24⟩ ∧
    beurteile207a { voll207a with tat := .besitzen, viele := .ja } = .strafbar ⟨6, 60⟩ ∧
    beurteile207a { voll207a with tat := .besitzen, viele := .ja, dargestellt := .muendig, ziffer := .z3 } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .besitzen, viele := .offen, dargestellt := .muendig, ziffer := .z3 } = .strafbarRahmenOffen ⟨0, 24⟩ ∧
    beurteile207a { voll207a with tat := .besitzen, viele := .offen } = .strafbarRahmenOffen ⟨0, 36⟩ ∧
    beurteile207a { voll207a with dargestellt := .muendig, ziffer := .z1 } = .keinTatbestand ∧
    beurteile207a { voll207a with dargestellt := .muendig, ziffer := .z2 } = .keinTatbestand ∧
    beurteile207a { voll207a with dargestellt := .muendig, ziffer := .z3 } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with abs4Erfuellt := .nein } = .keinTatbestand ∧
    beurteile207a { voll207a with vorsatz := .nein } = .keinTatbestand ∧
    beurteile207a { voll207a with abs4Erfuellt := .offen } = .offen := by
  decide

/-- Befund (§ 207a Abs 5 und 6): Die Ausschlüsse gelten nur bei mündigen Minderjährigen (Abs 5, Abs 6 Z 1) beziehungsweise für den Besitz der eigenen Abbildung (Abs 6 Z 2); nicht bei der Verbreitungsvorbereitung (Abs 5; bei Abs 6 Z 1 offen, weil sie Herstellen mit Einführen, Befördern und Ausführen zusammenfasst) und nicht beim Sich-Verschaffen und beim Zugreifen im Internet (Abs 6). -/
theorem ausschluesse_207a :
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .besitzen, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .verbreitungsvorbereitung, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .muendig, ziffer := .z4, eigenerGebrauchOhneVerbreitung := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .muendig, ziffer := .z3, eigenerGebrauchOhneVerbreitung := .ja } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .unmuendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .muendig, ziffer := .z4, vonSichSelbst := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .zugaenglichMachen, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .zugaenglichMachen, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja, nurEigenerGebrauchDerAnderen := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .internetZugriff, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja } = .strafbar ⟨0, 24⟩ ∧
    beurteile207a { voll207a with tat := .verschaffen, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja } = .strafbar ⟨0, 24⟩ ∧
    beurteile207a { voll207a with tat := .verbreitungsvorbereitung, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja } = .offen ∧
    beurteile207a { voll207a with tat := .besitzen, dargestellt := .unmuendig, vonSichSelbst := .ja } = .nichtZuBestrafen ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .unmuendig, vonSichSelbst := .ja } = .strafbar ⟨6, 36⟩ ∧
    beurteile207a { voll207a with tat := .besitzen, dargestellt := .unmuendig, vonSichSelbst := .offen } = .offen ∧
    beurteile207a { voll207a with tat := .herstellen, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .offen } = .offen ∧
    beurteile207a { voll207a with tat := .verschaffen, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .strafbar ⟨0, 24⟩ ∧
    beurteile207a { voll207a with tat := .verschaffen, dargestellt := .unmuendig, vonSichSelbst := .ja } = .strafbar ⟨0, 36⟩ ∧
    beurteile207a { voll207a with tat := .herstellen, gewerbsmaessig := .ja, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with tat := .herstellen, gewerbsmaessig := .ja, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with tat := .zugaenglichMachen, gewerbsmaessig := .ja, dargestellt := .muendig, ziffer := .z3, vonSichSelbst := .ja, nurEigenerGebrauchDerAnderen := .ja } = .strafbar ⟨12, 60⟩ ∧
    beurteile207a { voll207a with tat := .herstellen, gewerbsmaessig := .offen, dargestellt := .muendig, ziffer := .z3, einwilligungEigenerGebrauch := .ja } = .offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`): jede Form der Strafbarkeit ist `ja`, fehlender Tatbestand und Strafausschluss sind `nein`, offen bleibt offen. -/
theorem strafbarW_ausgaenge :
    strafbarW (.keinTatbestand) = nein ∧
    strafbarW (.nichtZuBestrafen) = nein ∧
    strafbarW (.strafbar ⟨0, 12⟩) = ja ∧
    strafbarW (.strafbarRahmenOffen ⟨0, 12⟩) = ja ∧
    strafbarW .offen = offen := by
  decide

/-- Befund (Abs 2 Satz 1): Nur Verbreitungsvorbereitung oder gewerbsmäßiges Herstellen und Zugänglichmachen; Besitz und Internetzugriff nie (auch bei Gewerbsmäßigkeit). -/
theorem abs2_satz1_grenzen :
    abs2Satz1 { voll207a with tat := .besitzen, gewerbsmaessig := .ja } = nein ∧
    abs2Satz1 { voll207a with tat := .verschaffen, gewerbsmaessig := .ja } = nein ∧
    abs2Satz1 { voll207a with tat := .internetZugriff, gewerbsmaessig := .ja } = nein ∧
    abs2Satz1 { voll207a with tat := .herstellen, gewerbsmaessig := .ja } = ja ∧
    abs2Satz1 { voll207a with tat := .zugaenglichMachen, gewerbsmaessig := .nein } = nein ∧
    abs2Satz1 { voll207a with tat := .verbreitungsvorbereitung, gewerbsmaessig := .nein } = ja := by
  decide

end AustrianLawLean.StGB.Kindesmissbrauchsmaterial
