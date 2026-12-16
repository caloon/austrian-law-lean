import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Datenbeschädigung, Störung von Computersystemen, Missbrauch von Programmen (§§ 126a, 126b, 126c StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 126a (`NOR40177260`), § 126b (`NOR40173643`), § 126c (`NOR40254204`).

§ 126a bestraft die Beschädigung fremder Daten, § 126b die schwere Störung der Funktionsfähigkeit eines Computersystems, § 126c den Umgang mit Programmen und Zugangsdaten, die zur Begehung solcher Taten bestimmt sind. Alle drei haben Stufen
nach der Schadenshöhe (5 000 und 300 000 Euro), nach der Zahl der betroffenen Computersysteme, nach der kritischen Infrastruktur und nach der kriminellen Vereinigung. Die Wertgrenzen kommen aus `StGB.Delikte` (Cent). Das Modell trennt den **Tatbestand**
(Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser
Rahmen ist anzuwenden. Die Verweise auf den Allgemeinen Teil (§ 74 Abs 1 Z 11 kritische Infrastruktur) sind Eingaben des Aufrufers. Ein unbekannter Schaden ist `none`, nie 0.

Zitate:
* **§ 126a Abs 1 StGB:** „Wer einen anderen dadurch schädigt, daß er automationsunterstützt verarbeitete, übermittelte oder überlassene Daten, über die er nicht oder nicht allein verfügen darf, verändert, löscht oder sonst unbrauchbar macht oder unterdrückt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 126a Abs 2 StGB:** „Wer durch die Tat an den Daten einen 5 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 126a Abs 3 StGB:** „Wer durch die Tat viele Computersysteme unter Verwendung eines Computerprogramms, eines Computerpasswortes, Zugangscodes oder vergleichbarer Daten, die den Zugriff auf ein Computersystem oder einen Teil davon ermöglichen, sofern diese Mittel nach ihrer besonderen Beschaffenheit ersichtlich dafür geschaffen oder adaptiert wurden, beeinträchtigt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 126a Abs 4 StGB:** „Mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren ist zu bestrafen, wer 1. durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, 2. durch die Tat wesentliche Bestandteile der kritischen Infrastruktur (§ 74 Abs. 1 Z 11) beeinträchtigt oder 3. die Tat als Mitglied einer kriminellen Vereinigung begeht.“
* **§ 126b Abs 1 StGB:** „Wer die Funktionsfähigkeit eines Computersystems, über das er nicht oder nicht allein verfügen darf, dadurch schwer stört, dass er Daten eingibt oder übermittelt, ist, wenn die Tat nicht nach § 126a mit Strafe bedroht ist, mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 126b Abs 2 StGB:** „Wer durch die Tat eine längere Zeit andauernde Störung der Funktionsfähigkeit eines Computersystems herbeiführt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 126b Abs 3 StGB:** „Wer durch die Tat viele Computersysteme unter Verwendung eines Computerprogramms, eines Computerpasswortes, eines Zugangscodes oder vergleichbarer Daten, die den Zugriff auf ein Computersystem oder einen Teil davon ermöglichen, sofern diese Mittel nach ihrer besonderen Beschaffenheit ersichtlich dafür geschaffen oder adaptiert wurden, schwer stört, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 126b Abs 4 StGB:** „Mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren ist zu bestrafen, wer 1. durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, 2. die Tat gegen ein Computersystem verübt, das ein wesentlicher Bestandteil der kritischen Infrastruktur (§ 74 Abs. 1 Z 11) ist, oder 3. die Tat als Mitglied einer kriminellen Vereinigung begeht.“
* **§ 126c Abs 1 StGB:** „Wer 1. ein Computerprogramm, das nach seiner besonderen Beschaffenheit ersichtlich zur Begehung einer Datenbeschädigung (§ 126a), einer Störung der Funktionsfähigkeit eines Computersystems (§ 126b) oder eines betrügerischen Datenverarbeitungsmissbrauchs (§ 148a) geschaffen oder adaptiert worden ist, oder eine vergleichbare solche Vorrichtung oder 2. ein Computerpasswort, einen Zugangscode oder vergleichbare Daten, die den Zugriff auf ein Computersystem oder einen Teil davon ermöglichen, mit dem Vorsatz herstellt, einführt, vertreibt, veräußert, sonst zugänglich macht, sich verschafft oder besitzt, dass sie zur Begehung einer der in Z 1 genannten strafbaren Handlungen gebraucht werden, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 126c Abs 1a StGB:** „Wer die Tat nach Abs. 1 in Bezug auf einen widerrechtlichen Zugriff auf ein Computersystem (§ 118a), eine Verletzung des Telekommunikationsgeheimnisses (§ 119) oder ein missbräuchliches Abfangen von Daten (§ 119a) begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. Ebenso ist zu bestrafen, wer die Tat nach Abs. 1 in Bezug auf eine Datenbeschädigung nach § 126a Abs. 2 bis Abs. 4, die Störung der Funktionsfähigkeit eines Computersystems nach § 126b Abs. 2 bis Abs. 4 oder einen betrügerischen Datenverarbeitungsmissbrauch nach § 148a Abs. 2 bis Abs. 4 begeht.“
* **§ 126c Abs 2 StGB:** „Nach Abs. 1 oder Abs. 1a ist nicht zu bestrafen, wer freiwillig verhindert, dass das in Abs. 1 genannte Computerprogramm oder die damit vergleichbare Vorrichtung oder das Passwort, der Zugangscode oder die damit vergleichbaren Daten in der in den §§ 118a, 119, 119a, 126a, 126b oder 148a bezeichneten Weise gebraucht werden. Besteht die Gefahr eines solchen Gebrauches nicht oder ist sie ohne Zutun des Täters beseitigt worden, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, sie zu beseitigen.“
* **§ 126c Abs 3 StGB:** „Mit Freiheitsstrafe bis zu drei Jahren ist zu bestrafen, wer die Tat nach Abs. 1 oder Abs. 1a in Bezug auf ein Computerprogramm oder eine damit vergleichbare Vorrichtung oder ein Computerpasswort, einen Zugangscode oder damit vergleichbare Daten begeht, die geeignet sind, eine Beeinträchtigung wesentlicher Bestandteile der kritischen Infrastruktur (§ 74 Abs. 1 Z 11) zu verursachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: §§ 126a, 126b, 126c (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen drei Paragraphen liegt im RIS keine Rechtsprechung vor; das Modell stützt sich allein auf den Wortlaut.

## Spannungen

* **„übersteigt“ bei Wertgrenzen:** Genau 5 000 Euro (500 000 Cent) übersteigen die Grenze nicht; erst 500 001 Cent tun es (`schwelle_grenzen`). Der Wortlaut sagt „5 000 Euro übersteigenden Schaden“; eine Auslegungsfrage zur Berechnung des Schadens (Zusammenrechnung mehrerer Taten) ist nicht abgefragt.
* **Subsidiarität in § 126b (Abs 1):** „wenn die Tat nicht nach § 126a mit Strafe bedroht ist“: Der Satz steht in Abs 1; das Modell wendet ihn auf das ganze Delikt (alle Stufen) an, weil Abs 2 bis 4 jeweils auf „die Tat“ verweisen. Das ist eine Lesart; eine Rechtsprechung dazu wurde nicht abgefragt. **Folge dieser Lesart:** Ist die Tat nach § 126a strafbar, verdrängt das auch die Stufen Abs 2 bis 4 des § 126b, deren Strafdrohung höher ist als die des § 126a Abs 1 (bis zu sechs Monaten, `abs126b_hoehere_stufe_verdraengt`); die mildere Bestimmung verdrängt so die strengere. Ob die Klausel nur die Grundstufe oder alle Stufen erfasst, sagt der Wortlaut nicht; wer die Klausel auf Abs 1 beschränkt liest, muss das Ergebnis `verdraengt` bei erfüllter Stufe nach Abs 2 bis 4 selbst anders behandeln.
* **§ 126c Abs 2 und Abs 3:** Die tätige Reue nennt „nach Abs. 1 oder Abs. 1a“, nicht Abs 3. Das Modell wendet sie auch auf die Stufe Abs 3 an (Lesart: Abs 3 stuft nur die Tat nach Abs 1 oder Abs 1a auf; ist deren Strafbarkeit aufgehoben, entfällt auch die Stufe); eine Rechtsprechung dazu liegt im RIS nicht vor (0 Treffer).
* **§ 126c Abs 1a Satz 2 verweist auf § 148a:** § 148a (betrügerischer Datenverarbeitungsmissbrauch) liegt nicht in diesem Paket; der Verweis ist eine Eingabe des Aufrufers (`bezugAbs1a`).

## Befunde

* **Vier Stufen bei § 126a und § 126b (`beurteile126a_ausgaenge`, `beurteile126b_ausgaenge`):** Abs 1 sechs Monate oder 360 Tagessätze (§ 126b: dasselbe), Abs 2 zwei Jahre (Schaden über 5 000 Euro; § 126b: länger andauernde Störung), Abs 3 drei Jahre (viele Computersysteme), Abs 4 sechs Monate bis fünf Jahre (Schaden über 300 000 Euro, kritische Infrastruktur, kriminelle Vereinigung). Nur Abs 4 ist ein Verbrechen.
* **Wertgrenzen zweiseitig (`schwelle_grenzen`):** 500 000 Cent übersteigen nicht, 500 001 übersteigen; 30 000 000 nicht, 30 000 001 ja. Ein unbekannter Schaden ist `offen`, nie `nein`.
* **§ 126b tritt hinter § 126a zurück (`abs126b_verdraengt`, `abs126b_verdraengt_auch_offen`, `abs126b_hoehere_stufe_verdraengt`):** Ist die Tat nach § 126a strafbar, ist das Ergebnis `verdraengt`, nie `keinTatbestand`; steht das fest, auch bei offenem Tatbestand des § 126b (feststehend schlägt offen). Das gilt nach der Lesart der Spannungen für alle Stufen, auch wenn die Stufe des § 126b höher bedroht ist als § 126a Abs 1.
* **Tätige Reue nach § 126c Abs 2 (`reue_nie_strafbar`):** Wer freiwillig den Gebrauch verhindert (oder sich in Unkenntnis, dass die Gefahr nicht besteht oder ohne Zutun beseitigt wurde, freiwillig und ernstlich um die Beseitigung bemüht), ist nicht zu bestrafen: `nichtZuBestrafenReue`, nicht „kein Tatbestand“.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Schädigung, Verfügungsbefugnis, schwere Störung, längere Zeit, viele Computersysteme, besondere Beschaffenheit, Vorsatz, Freiwilligkeit), sind Wertungen des Aufrufers. Die Mitgliedschaft in einer kriminellen Vereinigung ist eine Tatsache.

## Nicht modelliert

* Die Begriffe Computersystem und automationsunterstützte Verarbeitung (§ 74), § 148a, Konkurrenz, Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung, Zusammenrechnung mehrerer Schäden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 126a, 126b, 126c StGB | `rahmen_grenzen`, `rahmen_deliktsart`, `schwelle_grenzen`, `beurteile126a_ausgaenge`, `ohne_vorsatz_kein_tatbestand126a`, `beurteile126b_ausgaenge`

namespace AustrianLawLean.StGB.Computerdelikte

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
  /-- Tatbestand erfüllt, aber welche Stufe gilt, ist offen (eine Stufenwertung oder der Schaden ist unbekannt). Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  /-- Die Tat ist nach § 126a mit Strafe bedroht; § 126b tritt zurück. Nie „straflos“. -/
  | verdraengt
  /-- § 126c Abs 2: Wegen tätiger Reue ist der Täter nicht zu bestrafen (der Tatbestand ist erfüllt). -/
  | nichtZuBestrafenReue
  deriving DecidableEq, Repr

/-- § 126a Abs 1 und § 126b Abs 1: bis zu sechs Monaten oder bis zu 360 Tagessätzen; § 126c Abs 1: ebenso.
    @key p126a/abs1 @key p126b/abs1 @key p126c/abs1/s1 -/
def rahmenGrund : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 126a Abs 2, § 126b Abs 2 und § 126c Abs 1a: bis zu zwei Jahren.
    @key p126a/abs2 @key p126b/abs2 @key p126c/abs1a/satz1 @key p126c/abs1a/satz2 -/
def rahmenZweiJahre : Strafrahmen := ⟨0, 24, none⟩

/-- § 126a Abs 3, § 126b Abs 3 und § 126c Abs 3: bis zu drei Jahren.
    @key p126a/abs3 @key p126b/abs3 @key p126c/abs3 -/
def rahmenDreiJahre : Strafrahmen := ⟨0, 36, none⟩

/-- § 126a Abs 4 und § 126b Abs 4: sechs Monate bis fünf Jahre.
    @key p126a/abs4/satz1 @key p126b/abs4/satz1 -/
def rahmenAbs4 : Strafrahmen := ⟨6, 60, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat noch einen Tagessatz darüber; der Rahmen des Abs 4 beginnt bei sechs Monaten. -/
theorem rahmen_grenzen :
    rahmenGrund.zulaessig 6 = true ∧ rahmenGrund.zulaessig 7 = false ∧ rahmenGrund.geldstrafeZulaessig 360 = true ∧ rahmenGrund.geldstrafeZulaessig 361 = false ∧
    rahmenZweiJahre.zulaessig 24 = true ∧ rahmenZweiJahre.zulaessig 25 = false ∧ rahmenDreiJahre.zulaessig 36 = true ∧ rahmenDreiJahre.zulaessig 37 = false ∧
    rahmenAbs4.zulaessig 5 = false ∧ rahmenAbs4.zulaessig 6 = true ∧ rahmenAbs4.zulaessig 60 = true ∧ rahmenAbs4.zulaessig 61 = false ∧
    rahmenZweiJahre.geldstrafeZulaessig 1 = false ∧ rahmenAbs4.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmenGrund.zulaessig 0 = true ∧ rahmenZweiJahre.zulaessig 0 = true ∧ rahmenDreiJahre.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Nur der Rahmen des Abs 4 ist ein Verbrechen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenGrund) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenZweiJahre) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenDreiJahre) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenAbs4) = .verbrechen := by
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
    @key p126a/abs2 @key p126a/abs4/z1 @key p126b/abs4/z1 -/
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

/-! ## § 126a: Datenbeschädigung -/

/-- Der Sachverhalt für § 126a. -/
structure Datenbeschaedigung where
  /-- Der Täter schädigt einen anderen (Wertung). -/
  schaedigtAnderen : Wertung := .offen
  /-- Die Daten werden automationsunterstützt verarbeitet, übermittelt oder überlassen, und der Täter darf nicht oder nicht allein über sie verfügen (Wertung). -/
  fremdeDaten : Wertung := .offen
  /-- Der Täter verändert, löscht, macht unbrauchbar oder unterdrückt die Daten (Wertung). -/
  eingriff : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Der durch die Tat an den Daten herbeigeführte Schaden in Cent; `none`, wenn unbekannt. -/
  schadenCent : Option Nat := none
  /-- Abs 3: Der Täter beeinträchtigt viele Computersysteme unter Verwendung eines dafür geschaffenen oder adaptierten Mittels (Wertung). -/
  vieleSysteme : Wertung := .offen
  /-- Abs 4 Z 2: Die Tat beeinträchtigt wesentliche Bestandteile der kritischen Infrastruktur (Wertung). -/
  kritischeInfrastruktur : Wertung := .offen
  /-- Abs 4 Z 3: Der Täter handelt als Mitglied einer kriminellen Vereinigung (Tatsache). -/
  mitgliedKrimVereinigung : Bool
  deriving Repr

/-- § 126a Abs 1: Schädigung durch Eingriff in fremde Daten, vorsätzlich (Kleene-„und“).
    @key p126a/abs1 -/
def tatbestand126a (s : Datenbeschaedigung) : Wertung := und (und s.schaedigtAnderen s.fremdeDaten) (und s.eingriff s.vorsatz)

/-- § 126a: Stufen Abs 4 (Schaden über 300 000 Euro, kritische Infrastruktur oder Vereinigung), Abs 3 (viele Computersysteme), Abs 2 (Schaden über 5 000 Euro), Abs 1.
    @key p126a/abs4/z2 @key p126a/abs4/z3 -/
def beurteile126a (s : Datenbeschaedigung) : Ergebnis :=
  match tatbestand126a s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    waehleRahmen
      [(oder (oder (schwelle Delikte.wertgrenzeGrossCent s.schadenCent) s.kritischeInfrastruktur) (ofBool s.mitgliedKrimVereinigung), rahmenAbs4),
       (s.vieleSysteme, rahmenDreiJahre),
       (schwelle Delikte.wertgrenzeKleinCent s.schadenCent, rahmenZweiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 126a Abs 1 voll erfüllt ist (Beispiel): Schaden von 1 000 Euro. -/
def voll126a : Datenbeschaedigung :=
  { schaedigtAnderen := .ja, fremdeDaten := .ja, eingriff := .ja, vorsatz := .ja, schadenCent := some 100000, vieleSysteme := .nein,
    kritischeInfrastruktur := .nein, mitgliedKrimVereinigung := false }

/-- Das Beispiel `voll126a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll126a_entschieden :
    voll126a.schaedigtAnderen ≠ .offen ∧ voll126a.fremdeDaten ≠ .offen ∧ voll126a.eingriff ≠ .offen ∧ voll126a.vorsatz ≠ .offen ∧ voll126a.vieleSysteme ≠ .offen ∧ voll126a.kritischeInfrastruktur ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll126a` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll126a_beispieldaten :
    voll126a.schadenCent = some 100000 :=
  rfl

/-- Befund (§ 126a, alle Ausgänge): vier Stufen; Schaden genau 5 000 Euro: Abs 1, ein Cent mehr: Abs 2; genau 300 000 Euro: Abs 2, ein Cent mehr: Abs 4; unbekannter Schaden: `rahmenOffen`; ohne Schädigung, ohne fremde Daten, ohne Eingriff oder ohne Vorsatz: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile126a_ausgaenge :
    beurteile126a voll126a = .strafbar rahmenGrund ∧
    beurteile126a { voll126a with schadenCent := some 500000 } = .strafbar rahmenGrund ∧
    beurteile126a { voll126a with schadenCent := some 500001 } = .strafbar rahmenZweiJahre ∧
    beurteile126a { voll126a with schadenCent := some 30000000 } = .strafbar rahmenZweiJahre ∧
    beurteile126a { voll126a with schadenCent := some 30000001 } = .strafbar rahmenAbs4 ∧
    beurteile126a { voll126a with schadenCent := none } = .rahmenOffen ∧
    beurteile126a { voll126a with vieleSysteme := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile126a { voll126a with vieleSysteme := .ja, schadenCent := some 30000001 } = .strafbar rahmenAbs4 ∧
    beurteile126a { voll126a with kritischeInfrastruktur := .ja } = .strafbar rahmenAbs4 ∧
    beurteile126a { voll126a with mitgliedKrimVereinigung := true } = .strafbar rahmenAbs4 ∧
    beurteile126a { voll126a with vieleSysteme := .offen } = .rahmenOffen ∧
    beurteile126a { voll126a with kritischeInfrastruktur := .offen } = .rahmenOffen ∧
    beurteile126a { voll126a with schaedigtAnderen := .nein } = .keinTatbestand ∧
    beurteile126a { voll126a with fremdeDaten := .nein } = .keinTatbestand ∧
    beurteile126a { voll126a with eingriff := .nein } = .keinTatbestand ∧
    beurteile126a { voll126a with vorsatz := .nein } = .keinTatbestand ∧
    beurteile126a { voll126a with schaedigtAnderen := .offen } = .offen ∧
    beurteile126a { voll126a with fremdeDaten := .offen } = .offen ∧
    beurteile126a { voll126a with eingriff := .offen } = .offen ∧
    beurteile126a { voll126a with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 126a nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_vorsatz_kein_tatbestand126a (s : Datenbeschaedigung) (h : s.vorsatz = .nein) : beurteile126a s = .keinTatbestand := by
  unfold beurteile126a tatbestand126a
  simp [h, und_nein_rechts]

/-! ## § 126b: Störung der Funktionsfähigkeit eines Computersystems -/

/-- Der Sachverhalt für § 126b. -/
structure Stoerung where
  /-- Der Täter darf über das Computersystem nicht oder nicht allein verfügen (Wertung). -/
  fremdesSystem : Wertung := .offen
  /-- Der Täter stört die Funktionsfähigkeit schwer, indem er Daten eingibt oder übermittelt (Wertung). -/
  schwereStoerung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach § 126a mit Strafe bedroht (Wertung; Subsidiarität). -/
  tatNach126a : Wertung := .offen
  /-- Abs 2: Die Störung dauert eine längere Zeit an (Wertung). -/
  laengerAndauernd : Wertung := .offen
  /-- Abs 3: Die Tat stört viele Computersysteme unter Verwendung eines dafür geschaffenen oder adaptierten Mittels (Wertung). -/
  vieleSysteme : Wertung := .offen
  /-- Abs 4 Z 1: Der Schaden in Cent; `none`, wenn unbekannt. -/
  schadenCent : Option Nat := none
  /-- Abs 4 Z 2: Das Computersystem ist wesentlicher Bestandteil der kritischen Infrastruktur (Wertung). -/
  kritischeInfrastruktur : Wertung := .offen
  /-- Abs 4 Z 3: Der Täter handelt als Mitglied einer kriminellen Vereinigung (Tatsache). -/
  mitgliedKrimVereinigung : Bool
  deriving Repr

/-- § 126b Abs 1 (ohne die Subsidiarität; Kleene-„und“).
    @key p126b/abs1 -/
def tatbestand126b (s : Stoerung) : Wertung := und (und s.fremdesSystem s.schwereStoerung) s.vorsatz

/-- § 126b mit Subsidiarität gegenüber § 126a und den Stufen Abs 4, Abs 3, Abs 2, Abs 1.
    @key p126b/abs4/z2 @key p126b/abs4/z3 -/
def beurteile126b (s : Stoerung) : Ergebnis :=
  match tatbestand126b s, s.tatNach126a with
  | .nein, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | .offen, _ => .offen
  | .ja, .offen => .offen
  | .ja, .nein =>
      waehleRahmen
        [(oder (oder (schwelle Delikte.wertgrenzeGrossCent s.schadenCent) s.kritischeInfrastruktur) (ofBool s.mitgliedKrimVereinigung), rahmenAbs4),
         (s.vieleSysteme, rahmenDreiJahre),
         (s.laengerAndauernd, rahmenZweiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 126b Abs 1 voll erfüllt ist (Beispiel). -/
def voll126b : Stoerung :=
  { fremdesSystem := .ja, schwereStoerung := .ja, vorsatz := .ja, tatNach126a := .nein, laengerAndauernd := .nein, vieleSysteme := .nein,
    schadenCent := some 0, kritischeInfrastruktur := .nein, mitgliedKrimVereinigung := false }

/-- Das Beispiel `voll126b` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll126b_entschieden :
    voll126b.fremdesSystem ≠ .offen ∧ voll126b.schwereStoerung ≠ .offen ∧ voll126b.vorsatz ≠ .offen ∧ voll126b.tatNach126a ≠ .offen ∧ voll126b.laengerAndauernd ≠ .offen ∧ voll126b.vieleSysteme ≠ .offen ∧ voll126b.kritischeInfrastruktur ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll126b` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll126b_beispieldaten :
    voll126b.schadenCent = some 0 :=
  rfl

/-- Befund (§ 126b, alle Ausgänge): vier Stufen; § 126a strafbar: `verdraengt`; ohne fremdes System, ohne schwere Störung oder ohne Vorsatz: kein Tatbestand; offene Wertungen: `offen`, offene Stufe: `rahmenOffen`. -/
theorem beurteile126b_ausgaenge :
    beurteile126b voll126b = .strafbar rahmenGrund ∧
    beurteile126b { voll126b with laengerAndauernd := .ja } = .strafbar rahmenZweiJahre ∧
    beurteile126b { voll126b with vieleSysteme := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile126b { voll126b with schadenCent := some 30000000 } = .strafbar rahmenGrund ∧
    beurteile126b { voll126b with schadenCent := some 30000001 } = .strafbar rahmenAbs4 ∧
    beurteile126b { voll126b with schadenCent := none } = .rahmenOffen ∧
    beurteile126b { voll126b with kritischeInfrastruktur := .ja } = .strafbar rahmenAbs4 ∧
    beurteile126b { voll126b with mitgliedKrimVereinigung := true } = .strafbar rahmenAbs4 ∧
    beurteile126b { voll126b with laengerAndauernd := .offen } = .rahmenOffen ∧
    beurteile126b { voll126b with tatNach126a := .ja } = .verdraengt ∧
    beurteile126b { voll126b with tatNach126a := .offen } = .offen ∧
    beurteile126b { voll126b with tatNach126a := .ja, vorsatz := .offen } = .verdraengt ∧
    beurteile126b { voll126b with tatNach126a := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile126b { voll126b with tatNach126a := .offen, vorsatz := .offen } = .offen ∧
    beurteile126b { voll126b with fremdesSystem := .nein } = .keinTatbestand ∧
    beurteile126b { voll126b with schwereStoerung := .nein } = .keinTatbestand ∧
    beurteile126b { voll126b with vorsatz := .nein } = .keinTatbestand ∧
    beurteile126b { voll126b with fremdesSystem := .offen } = .offen ∧
    beurteile126b { voll126b with schwereStoerung := .offen } = .offen ∧
    beurteile126b { voll126b with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Subsidiarität ist nie „straflos“):** Ist § 126b erfüllt und die Tat nach § 126a strafbar, ist das Ergebnis `verdraengt`. -/
theorem abs126b_verdraengt (s : Stoerung) (ht : tatbestand126b s = .ja) (h : s.tatNach126a = .ja) : beurteile126b s = .verdraengt := by
  unfold beurteile126b
  rw [ht, h]

/-- **Satz (feststehend schlägt offen):** Steht fest, dass die Tat nach § 126a strafbar ist, und ist § 126b nicht feststehend verneint, ist das Ergebnis `verdraengt`, auch wenn der Tatbestand offen ist. -/
theorem abs126b_verdraengt_auch_offen (s : Stoerung) (ht : tatbestand126b s ≠ .nein) (h : s.tatNach126a = .ja) : beurteile126b s = .verdraengt := by
  unfold beurteile126b
  rw [h]
  cases hg : tatbestand126b s <;> simp_all

/-- **Satz (Folge der Lesart):** Auch eine Tat nach § 126b Abs 3 (viele Computersysteme, bis zu drei Jahren) oder Abs 4 ist `verdraengt`, wenn sie nach § 126a strafbar ist, obwohl § 126a Abs 1 nur bis zu sechs Monate vorsieht. -/
theorem abs126b_hoehere_stufe_verdraengt :
    beurteile126b { voll126b with tatNach126a := .ja, vieleSysteme := .ja } = .verdraengt ∧
    beurteile126b { voll126b with tatNach126a := .ja, kritischeInfrastruktur := .ja } = .verdraengt := by
  decide

/-! ## § 126c: Missbrauch von Computerprogrammen oder Zugangsdaten -/

/-- Der Sachverhalt für § 126c. -/
structure Missbrauch where
  /-- Z 1 oder Z 2: Das Mittel ist ein ersichtlich zur Begehung geschaffenes oder adaptiertes Computerprogramm oder eine vergleichbare Vorrichtung oder ein Computerpasswort, Zugangscode oder vergleichbare Daten (Wertung). -/
  tatmittel : Wertung := .offen
  /-- Der Täter stellt es her, führt es ein, vertreibt, veräußert, macht es sonst zugänglich, verschafft es sich oder besitzt es (Wertung). -/
  handlung : Wertung := .offen
  /-- Der Täter hat den Vorsatz, dass es zur Begehung der genannten Taten gebraucht wird (Wertung). -/
  vorsatzGebrauch : Wertung := .offen
  /-- Abs 1a: Die Tat bezieht sich auf §§ 118a, 119, 119a oder auf qualifizierte Taten nach §§ 126a, 126b, 148a (Wertung). -/
  bezugAbs1a : Wertung := .offen
  /-- Abs 3: Das Mittel ist geeignet, wesentliche Bestandteile der kritischen Infrastruktur zu beeinträchtigen (Wertung). -/
  geeignetKritischeInfrastruktur : Wertung := .offen
  /-- Abs 2 Satz 1: Der Täter verhindert freiwillig den Gebrauch (Wertung). -/
  verhindertFreiwillig : Wertung := .offen
  /-- Abs 2 Satz 2: Die Gefahr eines solchen Gebrauchs besteht nicht oder wurde ohne Zutun des Täters beseitigt (Wertung). -/
  gefahrFehltOderBeseitigt : Wertung := .offen
  /-- Abs 2 Satz 2: Der Täter bemüht sich in Unkenntnis dessen freiwillig und ernstlich, die Gefahr zu beseitigen (Wertung). -/
  bemuehtSichErnstlich : Wertung := .offen
  deriving Repr

/-- § 126c Abs 1: Tatmittel, Handlung, Gebrauchsvorsatz (Kleene-„und“).
    @key p126c/abs1/satz1 @key p126c/abs1/z1 @key p126c/abs1/z2 -/
def tatbestand126c (s : Missbrauch) : Wertung := und s.tatmittel (und s.handlung s.vorsatzGebrauch)

/-- Die tätige Reue (Abs 2 Satz 1 oder Satz 2; Kleene-„oder“ von Verhinderung und dem „und“ aus Wegfall der Gefahr und Bemühen). Nach dem Wortlaut gilt sie für Abs 1 und Abs 1a; das Modell wendet sie auch auf Abs 3 an (Lesart, siehe Spannungen).
    @key p126c/abs2/satz1 @key p126c/abs2/satz2 -/
def reue (s : Missbrauch) : Wertung := oder s.verhindertFreiwillig (und s.gefahrFehltOderBeseitigt s.bemuehtSichErnstlich)

/-- § 126c mit den Stufen Abs 3, Abs 1a, Abs 1 und der tätigen Reue.
    @key p126c/abs1a/satz1 @key p126c/abs3 -/
def beurteile126c (s : Missbrauch) : Ergebnis :=
  match tatbestand126c s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match reue s with
    | .ja => .nichtZuBestrafenReue
    | .offen => .offen
    | .nein => waehleRahmen [(s.geeignetKritischeInfrastruktur, rahmenDreiJahre), (s.bezugAbs1a, rahmenZweiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 126c Abs 1 voll erfüllt ist (Beispiel). -/
def voll126c : Missbrauch :=
  { tatmittel := .ja, handlung := .ja, vorsatzGebrauch := .ja, bezugAbs1a := .nein, geeignetKritischeInfrastruktur := .nein,
    verhindertFreiwillig := .nein, gefahrFehltOderBeseitigt := .nein, bemuehtSichErnstlich := .nein }

/-- Das Beispiel `voll126c` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll126c_entschieden :
    voll126c.tatmittel ≠ .offen ∧ voll126c.handlung ≠ .offen ∧ voll126c.vorsatzGebrauch ≠ .offen ∧ voll126c.bezugAbs1a ≠ .offen ∧ voll126c.geeignetKritischeInfrastruktur ≠ .offen ∧ voll126c.verhindertFreiwillig ≠ .offen ∧ voll126c.gefahrFehltOderBeseitigt ≠ .offen ∧ voll126c.bemuehtSichErnstlich ≠ .offen := by
  decide

/-- Befund (§ 126c, alle Ausgänge): drei Stufen; tätige Reue: `nichtZuBestrafenReue`; ohne Tatmittel, ohne Handlung oder ohne Vorsatz: kein Tatbestand; offene Wertungen: `offen`, offene Stufe: `rahmenOffen`. -/
theorem beurteile126c_ausgaenge :
    beurteile126c voll126c = .strafbar rahmenGrund ∧
    beurteile126c { voll126c with bezugAbs1a := .ja } = .strafbar rahmenZweiJahre ∧
    beurteile126c { voll126c with geeignetKritischeInfrastruktur := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile126c { voll126c with geeignetKritischeInfrastruktur := .ja, bezugAbs1a := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile126c { voll126c with bezugAbs1a := .offen } = .rahmenOffen ∧
    beurteile126c { voll126c with geeignetKritischeInfrastruktur := .offen } = .rahmenOffen ∧
    beurteile126c { voll126c with verhindertFreiwillig := .ja } = .nichtZuBestrafenReue ∧
    beurteile126c { voll126c with gefahrFehltOderBeseitigt := .ja, bemuehtSichErnstlich := .ja } = .nichtZuBestrafenReue ∧
    beurteile126c { voll126c with gefahrFehltOderBeseitigt := .ja } = .strafbar rahmenGrund ∧
    beurteile126c { voll126c with bemuehtSichErnstlich := .ja } = .strafbar rahmenGrund ∧
    beurteile126c { voll126c with gefahrFehltOderBeseitigt := .ja, bemuehtSichErnstlich := .offen } = .offen ∧
    beurteile126c { voll126c with geeignetKritischeInfrastruktur := .ja, verhindertFreiwillig := .ja } = .nichtZuBestrafenReue ∧
    beurteile126c { voll126c with verhindertFreiwillig := .offen } = .offen ∧
    beurteile126c { voll126c with tatmittel := .nein } = .keinTatbestand ∧
    beurteile126c { voll126c with handlung := .nein } = .keinTatbestand ∧
    beurteile126c { voll126c with vorsatzGebrauch := .nein } = .keinTatbestand ∧
    beurteile126c { voll126c with tatmittel := .offen } = .offen ∧
    beurteile126c { voll126c with handlung := .offen } = .offen ∧
    beurteile126c { voll126c with vorsatzGebrauch := .offen } = .offen := by
  decide

/-- **Satz (§ 126c Abs 2):** Steht tätige Reue fest und ist der Tatbestand nicht verneint, ist das Ergebnis `nichtZuBestrafenReue`, nie ein Rahmen. -/
theorem reue_nie_strafbar (s : Missbrauch) (hr : reue s = .ja) (ht : tatbestand126c s = .ja) : beurteile126c s = .nichtZuBestrafenReue := by
  unfold beurteile126c
  rw [ht, hr]

end AustrianLawLean.StGB.Computerdelikte
