import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Hausfriedensbruch (§ 109 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 109 (`NOR40173632`).

§ 109 schützt das Hausrecht gegen gewaltsames Eindringen. Abs 1 erfasst das Erzwingen des Eintritts in eine fremde Wohnstätte mit Gewalt oder durch Drohung mit Gewalt; Abs 3 das Eindringen auf dieselbe Weise in ein Haus, eine
Wohnstätte, einen abgeschlossenen Raum (öffentlicher Dienst, Beruf, Gewerbe) oder einen zu einem Haus gehörenden umfriedeten Raum, wenn eine von drei Erschwerungen hinzukommt. Das Modell trennt den **Tatbestand**
(Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen) und von der **Verfolgbarkeit** (Ermächtigungsdelikt, Abs 2). Rechtswidrigkeit und Schuld, Konkurrenz und
Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.

Zitate:
* **§ 109 Abs 1 StGB:** „Wer den Eintritt in die Wohnstätte eines anderen mit Gewalt oder durch Drohung mit Gewalt erzwingt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 109 Abs 2 StGB:** „Der Täter ist nur mit Ermächtigung des in seinen Rechten Verletzten zu verfolgen.“
* **§ 109 Abs 3 StGB:** „Wer auf die im Abs. 1 geschilderte Weise in ein Haus, eine Wohnstätte, einen abgeschlossenen Raum, der zum öffentlichen Dienst bestimmt ist oder zur Ausübung eines Berufes oder Gewerbes dient, oder in einen unmittelbar zu einem Haus gehörenden umfriedeten Raum eindringt, wobei 1. er gegen eine dort befindliche Person oder Sache Gewalt zu üben beabsichtigt, 2. er oder mit seinem Wissen ein anderer Beteiligter (§ 12) eine Waffe oder ein anderes Mittel bei sich führt, um den Widerstand einer Person zu überwinden oder zu verhindern, oder 3. das Eindringen mehrerer Personen erzwungen wird, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 109 (40 Treffer, 10 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 109, OGH RS0109115** (`ECLI:AT:OGH0002:1997:RS0109115`, 15Os174/97; 11Os8/02; 13Os68/05g; …; 2019-10-17): »schließen daher einander aus; erfüllt der Täter die Voraussetzungen des Abs 3, so kann er nicht (auch) nach Abs 1 bestraft werden« Das trägt, dass bei erfülltem Abs 3 nur dessen Rahmen gilt (`abs3_schliesst_abs1_aus`).
* **§ 109, OGH RS0093034** (`ECLI:AT:OGH0002:1981:RS0093034`, 11Os173/80; 15Os103/03; 2003-09-04): »Gewalt ist Anwendung nicht ganz unerheblicher Kraft (hier: durch Aufbrechen der Türe).« Auslegung von „Gewalt“ (Feld `gewalt`); das Modell entscheidet sie nicht.
* **§ 109, OGH RS0105917** (`ECLI:AT:OGH0002:1996:RS0105917`, 14Os110/96 (14Os114/96); 1996-10-08): »Jede Drohung mit Gewalt ist tatbestandsmäßig, die auf die Erzwingung des Eintritts bzw das Eindringen in die Wohnstätte eines anderen zielt und mit Rücksicht auf die Verhältnisse und die persönliche Beschaffenheit des Bedrohten oder das Gewicht des angedrohten Übels diesem begründete Besorgnis einflößt.« Auslegung von „Drohung mit Gewalt“ (Feld `drohungMitGewalt`).
* **§ 109, OGH RS0105915** (`ECLI:AT:OGH0002:1996:RS0105915`, 14Os110/96 (14Os114/96); 1996-10-08): »stellt auf die Einflößung begründeter Besorgnis durch die Ankündigung von Gewalt gegen eine Person oder eine Sache ab« Bestätigt RS0105917.
* **§ 109, OGH RS0093029** (`ECLI:AT:OGH0002:1987:RS0093029`, 11Os32/87; 14Os110/96 (14Os140/96); 1996-10-08): »ist schon dann gegeben, wenn der Täter jemandem, der ihm den Eintritt verwehren will, ankündigt, er werde sich unter Einsatz physischer Gewalt durch eine Sachbeschädigung Zugang zur Wohnung verschaffen« Beispiel für „Drohung mit Gewalt“; nicht weiter modelliert.
* **§ 109, OGH RS0093038** (`ECLI:AT:OGH0002:1985:RS0093038`, 10Os10/85; 14Os110/96 (14Os140/96); 1996-10-08): »Dritten gegenüber genießt auch der unechte Besitzer (§ 345 ABGB) den strafrechtlichen Schutz des Hausrechtes.« Das trägt das Merkmal „eines anderen“ (Feld `fremd`) und die Wohnstätte (Feld `wohnstaette`): Ein versperrbarer Dachbodenraum, den sich ein Unterstandsloser als Behausung eingerichtet hat, ist eine Wohnstätte; auch der Ermächtigungsberechtigte ist Tatobjekt (siehe Spannungen).
* **§ 109, OGH RS0105918** (`ECLI:AT:OGH0002:1996:RS0105918`, 14Os110/96 (14Os114/96); 1996-10-08): »werden unabhängig von der rechtlichen Position der das Hausrecht in Anspruch nehmenden Person (die nur in den wenigsten Fällen auch Eigentümerin des Objekts ist) geschützt« Das trägt, dass es für `fremd` auf die rechtliche Position des Hausrechtsinhabers nicht ankommt; die Wertung bleibt beim Aufrufer.
* **§ 109, OGH RS0090673** (`ECLI:AT:OGH0002:1980:RS0090673`, 12Os162/80; 9Os32/85; 9Os159/85; …; 2004-09-09): »Idealkonkurrenz zwischen Hausfriedensbruch und Sachbeschädigung, weil für den Tatbestand des § 109 Abs 3 - auch in der Begehungsform der Z 1 - der Eintritt eines Sachschadens nicht wesentlich ist.« Konkurrenz; nicht modelliert. Der Rechtssatz belegt zugleich, dass für Abs 3 kein Sachschaden verlangt wird (das Modell hat kein solches Feld).
* **§ 109, OGH RS0090771** (`ECLI:AT:OGH0002:1977:RS0090771`, 12Os21/77; 11Os173/80; 13Os177/84; …; 2004-09-09): »Hausfriedensbruch konsumiert nicht die dabei vorgenommene Körperverletzung.« Konkurrenz; nicht modelliert.
* **§ 109, OGH RS0009019** (`ECLI:AT:OGH0002:1967:RS0009019`, 10Os188/66; 9Os61/73; 3Ob548/91; …; 2025-06-12): »Selbsthilfe (d.h. eigenmächtige Herstellung eines dem Rechte entsprechenden Zustandes) ist im allgemeinen nicht gestattet.« Zur Rechtswidrigkeit (Selbsthilfe als Rechtfertigung), nicht modelliert; die Rechtswidrigkeit ist nicht Teil des Ergebnisses.

## Spannungen

* **Abs 1 und Abs 3 schließen einander aus (RS0109115):** Der Wortlaut des Abs 3 („Wer auf die im Abs. 1 geschilderte Weise … eindringt, wobei …“) lässt offen, ob Abs 3 ein Qualifikationstatbestand zu Abs 1 ist. Der Rechtssatz sagt: eigenständige Delikte, einander ausschließend. Das Modell folgt dem Rechtssatz (`abs3_schliesst_abs1_aus`); bei Qualifikationsverhältnis hätte derselbe Sachverhalt beide Rahmen.
* **„Eines anderen“ in Abs 3 (`ohne_fremd_kein_tatbestand`):** Der Wortlaut des Abs 3 nennt das Merkmal „eines anderen“ nicht; § 109 Abs 1 verlangt die „Wohnstätte eines anderen“. Das Modell verlangt `fremd` auch bei Abs 3, weil Abs 3 „auf die im Abs. 1 geschilderte Weise“ eindringt und der Schutz das Hausrecht eines anderen betrifft (RS0105918: Schutz unabhängig von der rechtlichen Position der Person, die das Hausrecht in Anspruch nimmt). Das ist eine Lesart; eine Rechtsprechung dazu, ob der Abs 3 das Merkmal ausdrücklich fordert, wurde nicht gelesen.
* **Tatobjekt und Ermächtigung (RS0093038):** Der Rechtssatz nennt als Tatobjekt „auch“ den Ermächtigungsberechtigten im Sinn des Abs 2. Der Wortlaut des Abs 2 kennt nur die Ermächtigung „des in seinen Rechten Verletzten“; wer das ist, entscheidet der Aufrufer (`ermaechtigung`).

## Befunde

* **Abs 3 gilt für vier Raumarten, Abs 1 nur für die Wohnstätte (`beurteile_ausgaenge`):** Dringt der Täter in ein Haus (nicht Wohnstätte), einen Berufsraum oder einen umfriedeten Raum ein, ist nur Abs 3 möglich und braucht eine der drei Erschwerungen; ohne sie fehlt der Tatbestand.
* **Die drei Erschwerungen sind gleichwertig (`beurteile_ausgaenge`):** Z 1 (Gewaltabsicht), Z 2 (Waffe oder Mittel) und Z 3 (mehrere Personen) genügen je allein.
* **Abs 3 verdrängt Abs 1 (`abs3_schliesst_abs1_aus`):** Erfüllt der Sachverhalt beide, gilt nur der Rahmen bis zu drei Jahren, nie der des Abs 1.
* **Rahmen (`rahmen_grenzen`, `rahmen_deliktsart`):** Abs 1: bis zu einem Jahr oder bis zu 720 Tagessätzen; Abs 3: bis zu drei Jahren, keine Geldstrafe; beide sind Vergehen (§ 17 Abs 2).
* **Verfolgbarkeit (`verfolgbarkeit_ausgaenge`):** Ohne Ermächtigung des Verletzten ist die Tat nicht zu verfolgen (Abs 2); das ist ein Prozesshindernis und ändert den Tatbestand nicht.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Wohnstätte, Gewalt, Drohung mit Gewalt, Eintritt erzwingen, „eines anderen“, Beteiligter, Waffe oder anderes Mittel, Widerstand, Vorsatz, Ermächtigung), sind Wertungen des Aufrufers. Wer als „Beteiligter“ mit Wissen eine Waffe mitführt (§ 12), ist in der Wertung `waffeOderMittel` aufgenommen.

## Nicht modelliert

* Konkurrenz (RS0090673, RS0090771), Rechtfertigung durch Selbsthilfe (RS0009019), Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung.
* Die Einzelheiten der Raumarten des Abs 3 (öffentlicher Dienst, Beruf, Gewerbe, umfriedet, „unmittelbar zu einem Haus gehörend“) und die Rechtsprechung zu § 109, soweit sie nicht in den zehn gelesenen Rechtssätzen steht (30 weitere Treffer, nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 109 StGB, OGH RS0109115, RS0093034, RS0105917, RS0105915, RS0093029, RS0093038, RS0105918, RS0090673 | `rahmen_grenzen`, `rahmen_deliktsart`, `beurteile_ausgaenge`, `abs3_schliesst_abs1_aus`, `ohne_vorsatz_kein_tatbestand`, `offen_bleibt_offen`

namespace AustrianLawLean.StGB.Hausfriedensbruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 109 Abs 1: bis zu einem Jahr oder bis zu 720 Tagessätzen.
    @key p109/abs1 -/
def rahmenAbs1 : Strafrahmen := ⟨0, 12, some 720⟩

/-- § 109 Abs 3: bis zu drei Jahren, keine Geldstrafe.
    @key p109/abs3/z3 -/
def rahmenAbs3 : Strafrahmen := ⟨0, 36, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat noch einen Tagessatz darüber; Geldstrafe gibt es nur nach Abs 1. -/
theorem rahmen_grenzen :
    rahmenAbs1.zulaessig 12 = true ∧ rahmenAbs1.zulaessig 13 = false ∧ rahmenAbs1.geldstrafeZulaessig 720 = true ∧ rahmenAbs1.geldstrafeZulaessig 721 = false ∧
    rahmenAbs3.zulaessig 36 = true ∧ rahmenAbs3.zulaessig 37 = false ∧ rahmenAbs3.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmenAbs1.zulaessig 0 = true ∧ rahmenAbs3.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17 Abs 2):** Beide Rahmen sind auch bei Vorsatz Vergehen (nicht mehr als drei Jahre). -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenAbs1) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenAbs3) = .vergehen := by
  decide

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

/-- Der Sachverhalt für § 109. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Der Täter erzwingt den Eintritt oder das Eindringen mit Gewalt (Wertung; RS0093034). -/
  gewalt : Wertung := .offen
  /-- Der Täter erzwingt den Eintritt oder das Eindringen durch Drohung mit Gewalt (Wertung; RS0105917, RS0105915). -/
  drohungMitGewalt : Wertung := .offen
  /-- Das Ziel ist die Wohnstätte (Wertung; RS0093038). -/
  wohnstaette : Wertung := .offen
  /-- Das Ziel ist ein Haus, ein abgeschlossener Raum (öffentlicher Dienst, Beruf oder Gewerbe) oder ein zu einem Haus gehörender umfriedeter Raum (Wertung; nur für Abs 3). -/
  anderesGeschuetztesObjekt : Wertung := .offen
  /-- Das Objekt gehört einem anderen: Der Hausrechtsinhaber ist eine andere Person (Wertung; RS0093038, RS0105918). -/
  fremd : Wertung := .offen
  /-- Z 1: Der Täter beabsichtigt, gegen eine dort befindliche Person oder Sache Gewalt zu üben (Wertung). -/
  gewaltAbsicht : Wertung := .offen
  /-- Z 2: Der Täter oder mit seinem Wissen ein anderer Beteiligter (§ 12) führt eine Waffe oder ein anderes Mittel bei sich, um den Widerstand einer Person zu überwinden oder zu verhindern (Wertung). -/
  waffeOderMittel : Wertung := .offen
  /-- Z 3: Das Eindringen mehrerer Personen wird erzwungen (Wertung). -/
  mehrerePersonen : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Weise des Abs 1: mit Gewalt oder durch Drohung mit Gewalt (Kleene-„oder“).
    @key p109/abs1 -/
def weise (s : Sachverhalt) : Wertung := oder s.gewalt s.drohungMitGewalt

/-- § 109 Abs 1: Eintritt in die fremde Wohnstätte mit Gewalt oder durch Drohung mit Gewalt erzwingen, vorsätzlich (Kleene-„und“).
    @key p109/abs1 -/
def tatbestandAbs1 (s : Sachverhalt) : Wertung :=
  und (und (weise s) (und s.wohnstaette s.fremd)) s.vorsatz

/-- § 109 Abs 3: auf die Weise des Abs 1 in ein Haus, eine Wohnstätte, einen abgeschlossenen Raum oder einen umfriedeten Raum eindringen, wobei Z 1, Z 2 oder Z 3 hinzukommt (Kleene-„und“ mit „oder“ der Ziffern).
    @key p109/abs3/satz1 @key p109/abs3/z1 @key p109/abs3/z2 @key p109/abs3/z3 -/
def tatbestandAbs3 (s : Sachverhalt) : Wertung :=
  und (und (weise s) (und (oder s.wohnstaette s.anderesGeschuetztesObjekt) s.fremd))
    (und (oder (oder s.gewaltAbsicht s.waffeOderMittel) s.mehrerePersonen) s.vorsatz)

/-- § 109: Der Tatbestand des Abs 1 oder des Abs 3; bei erfülltem Abs 3 gilt nur dessen Rahmen (RS0109115), bei offenem Abs 3 und erfülltem Abs 1 ist der Rahmen offen.
    @key p109/abs1 @key p109/abs3/satz1 -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  match oder (tatbestandAbs1 s) (tatbestandAbs3 s) with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(tatbestandAbs3 s, rahmenAbs3)] rahmenAbs1 false

/-- Die Verfolgbarkeit nach Abs 2: Die Tat ist nur mit Ermächtigung des in seinen Rechten Verletzten zu verfolgen. -/
inductive Verfolgbarkeit where
  /-- Die Ermächtigung liegt vor (feststehend): Die Tat ist zu verfolgen. -/
  | verfolgbar
  /-- Die Ermächtigung fehlt (feststehend): Die Tat ist nicht zu verfolgen. Das sagt nichts über den Tatbestand. -/
  | nichtVerfolgbarOhneErmaechtigung
  /-- Nicht entschieden, ob die Ermächtigung vorliegt. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 2: Verfolgbarkeit je nach Ermächtigung des Verletzten (Wertung des Aufrufers).
    @key p109/abs2 -/
def verfolgbarkeit (ermaechtigung : Wertung) : Verfolgbarkeit :=
  match ermaechtigung with
  | .ja => .verfolgbar
  | .nein => .nichtVerfolgbarOhneErmaechtigung
  | .offen => .offen

/-- Ein Sachverhalt, in dem Abs 1 voll erfüllt ist (Beispiel): Eintritt in die fremde Wohnstätte mit Gewalt, ohne Erschwerung. -/
def voll : Sachverhalt :=
  { gewalt := .ja, drohungMitGewalt := .nein, wohnstaette := .ja, anderesGeschuetztesObjekt := .nein, fremd := .ja,
    gewaltAbsicht := .nein, waffeOderMittel := .nein, mehrerePersonen := .nein, vorsatz := .ja }

/-- Das Beispiel `voll` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll_entschieden :
    voll.gewalt ≠ .offen ∧ voll.drohungMitGewalt ≠ .offen ∧ voll.wohnstaette ≠ .offen ∧ voll.anderesGeschuetztesObjekt ≠ .offen ∧ voll.fremd ≠ .offen ∧ voll.gewaltAbsicht ≠ .offen ∧ voll.waffeOderMittel ≠ .offen ∧ voll.mehrerePersonen ≠ .offen ∧ voll.vorsatz ≠ .offen := by
  decide

/-- Befund (§ 109, alle Ausgänge): Abs 1: bis zu einem Jahr; Drohung statt Gewalt genügt; jede der drei Erschwerungen: Abs 3; Haus, Berufsraum oder umfriedeter Raum: nur mit Erschwerung (Abs 3), sonst kein Tatbestand;
    ohne Gewalt oder Drohung, ohne fremdes Objekt oder ohne Vorsatz: kein Tatbestand; offene Wertung: `offen`; offene Erschwerung bei Abs 1: `rahmenOffen`. -/
theorem beurteile_ausgaenge :
    beurteile voll = .strafbar rahmenAbs1 ∧
    beurteile { voll with gewalt := .nein, drohungMitGewalt := .ja } = .strafbar rahmenAbs1 ∧
    beurteile { voll with gewalt := .nein } = .keinTatbestand ∧
    beurteile { voll with gewaltAbsicht := .ja } = .strafbar rahmenAbs3 ∧
    beurteile { voll with waffeOderMittel := .ja } = .strafbar rahmenAbs3 ∧
    beurteile { voll with mehrerePersonen := .ja } = .strafbar rahmenAbs3 ∧
    beurteile { voll with wohnstaette := .nein, anderesGeschuetztesObjekt := .ja } = .keinTatbestand ∧
    beurteile { voll with wohnstaette := .nein, anderesGeschuetztesObjekt := .ja, mehrerePersonen := .ja } = .strafbar rahmenAbs3 ∧
    beurteile { voll with wohnstaette := .nein, anderesGeschuetztesObjekt := .nein, mehrerePersonen := .ja } = .keinTatbestand ∧
    beurteile { voll with fremd := .nein } = .keinTatbestand ∧
    beurteile { voll with fremd := .nein, mehrerePersonen := .ja } = .keinTatbestand ∧
    beurteile { voll with fremd := .nein, gewaltAbsicht := .ja, wohnstaette := .nein, anderesGeschuetztesObjekt := .ja } = .keinTatbestand ∧
    beurteile { voll with fremd := .offen, mehrerePersonen := .ja } = .offen ∧
    beurteile { voll with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with gewalt := .offen } = .offen ∧
    beurteile { voll with wohnstaette := .offen } = .offen ∧
    beurteile { voll with fremd := .offen } = .offen ∧
    beurteile { voll with vorsatz := .offen } = .offen ∧
    beurteile { voll with mehrerePersonen := .offen } = .rahmenOffen ∧
    beurteile { voll with waffeOderMittel := .offen } = .rahmenOffen ∧
    beurteile { voll with waffeOderMittel := .offen, mehrerePersonen := .ja } = .strafbar rahmenAbs3 ∧
    beurteile { voll with gewalt := .offen, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- **Satz (RS0109115):** Ist Abs 3 erfüllt, gilt nur der Rahmen des Abs 3, nie der des Abs 1, auch wenn Abs 1 ebenfalls erfüllt ist. -/
theorem abs3_schliesst_abs1_aus (s : Sachverhalt) (h3 : tatbestandAbs3 s = .ja) :
    beurteile s = .strafbar rahmenAbs3 := by
  unfold beurteile
  rw [h3]
  cases tatbestandAbs1 s <;> simp [oder, waehleRahmen]

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 109 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_vorsatz_kein_tatbestand (s : Sachverhalt) (h : s.vorsatz = .nein) : beurteile s = .keinTatbestand := by
  unfold beurteile tatbestandAbs1 tatbestandAbs3
  simp [h, und_nein_rechts, oder]

/-- **Satz (nie ohne fremdes Objekt):** Ist das Objekt nicht fremd, ist § 109 nicht erfüllt, auch nicht in der Erschwerung des Abs 3, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_fremd_kein_tatbestand (s : Sachverhalt) (h : s.fremd = .nein) : beurteile s = .keinTatbestand := by
  unfold beurteile tatbestandAbs1 tatbestandAbs3
  cases weise s <;> cases s.wohnstaette <;> cases s.anderesGeschuetztesObjekt <;> simp [h, und, oder]

/-- **Satz (offen bleibt offen):** Ist der Tatbestand offen, ist das Ergebnis `offen`, nie ein Rahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen (s : Sachverhalt) (h : oder (tatbestandAbs1 s) (tatbestandAbs3 s) = .offen) : beurteile s = .offen := by
  unfold beurteile
  rw [h]

/-- Befund (Abs 2, Verfolgbarkeit): Ermächtigung ja, nein, offen. -/
theorem verfolgbarkeit_ausgaenge :
    verfolgbarkeit .ja = .verfolgbar ∧ verfolgbarkeit .nein = .nichtVerfolgbarOhneErmaechtigung ∧ verfolgbarkeit .offen = .offen := by
  decide

end AustrianLawLean.StGB.Hausfriedensbruch
