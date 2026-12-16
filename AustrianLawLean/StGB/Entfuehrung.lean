import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Entführung, erpresserische Entführung und Überlieferung an eine ausländische Macht (§§ 101, 102, 103 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 101 (`NOR40050379`), § 102 (`NOR12029645`), § 103 (`NOR12029646`).

Die drei Paragraphen stehen im Zehnten Abschnitt (Strafbare Handlungen gegen die Freiheit) und haben dieselbe Bauart: Eine Person wird entführt oder überliefert, und der Strafrahmen hängt
von einer Folge oder einem Umstand ab (Tod, freiwillige Freilassung, erhebliche Gefahr). Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung)
vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt im Modell nur: Tatbestand erfüllt, dieser
Rahmen ist anzuwenden.

Zitate:
* **§ 101 StGB:** „Wer eine unmündige Person in der Absicht entführt, dass sie von ihm oder einem Dritten sexuell missbraucht werde, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 102 Abs 1 StGB:** „Wer einen anderen ohne dessen Einwilligung mit Gewalt oder nachdem er die Einwilligung durch gefährliche Drohung oder List erlangt hat, entführt oder sich seiner sonst bemächtigt, um einen Dritten zu einer Handlung, Duldung oder Unterlassung zu nötigen, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 102 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer 1. in der im Abs. 1 genannten Absicht eine unmündige, geisteskranke oder wegen ihres Zustands zum Widerstand unfähige Person entführt oder sich ihrer sonst bemächtigt oder 2. unter Ausnützung einer ohne Nötigungsabsicht vorgenommenen Entführung oder sonstigen Bemächtigung einer Person einen Dritten zu einer Handlung, Duldung oder Unterlassung nötigt.“
* **§ 102 Abs 3 StGB:** „Hat die Tat den Tod der Person zur Folge, die entführt worden ist oder deren sich der Täter sonst bemächtigt hat, so ist der Täter mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 102 Abs 4 StGB:** „Läßt der Täter freiwillig unter Verzicht auf die begehrte Leistung die Person, die entführt worden ist oder deren sich der Täter sonst bemächtigt hat, ohne ernstlichen Schaden in ihren Lebenskreis zurückgelangen, so ist er mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 103 Abs 1 StGB:** „Wer einen anderen ohne dessen Einwilligung mit Gewalt oder nachdem er seine Einwilligung durch gefährliche Drohung oder List erlangt hat, ebenso wer eine unmündige, geisteskranke oder wegen ihres Zustands zum Widerstand unfähige Person einer ausländischen Macht überliefert, ist, wenn der Täter oder der Überlieferte ein Österreicher ist oder sich der Überlieferte zur Zeit der Tat im Inland aufgehalten hat, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 103 Abs 2 StGB:** „Wird das Opfer durch die Tat keiner erheblichen Gefahr ausgesetzt, so ist der Täter mit Freiheitsstrafe von fünf bis zu zehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 101 (3 Treffer, alle gelesen), § 102 (30 Treffer, 10 gelesen), § 103 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 101, § 102, OGH RS0092830** (`ECLI:AT:OGH0002:1986:RS0092830`, 10Os57/86; 13Os191/95; 1996-03-06): »"Entführung" als Tathandlung ist das Verbringen des Opfers von einem Ort an einen anderen, wenn dadurch das Opfer dem überwiegenden Einfluß des Täters (oder eines Dritten) ausgeliefert wird und die Tat ohne rechtserhebliche Einwilligung des Berechtigten geschieht.« Das trägt das Merkmal „entführt“ (Feld `entfuehrtOderBemaechtigt`, eine Wertung; das Modell entscheidet nicht, ob die Tat „Entführung“ ist).
* **§ 101, OGH RS0092862** (`ECLI:AT:OGH0002:1996:RS0092862`, 13Os191/95; 1996-03-06): »Bei einer Zeitdifferenz von mehr als zwei Stunden stellt sich das Verbrechen nach § 101 StGB jedoch nicht mehr als bloß unmittelbare Vorphase der Folgedelikte dar, weshalb echte Konkurrenz (mit §§ 201 Abs 2, 207 Abs 1 StGB) vorliegt.« Konkurrenzfrage, nicht modelliert.
* **§ 101, OGH RS0092835** (`ECLI:AT:OGH0002:1976:RS0092835`, 13Os81/76; 13Os167/77; 12Os133/86; …; 1990-06-07): »Der Inhalt des normativen Begriffs "Unzucht" wird nach den Wertmaßstäben eines sozial integrierten, kulturverbundenen Durchschnittsmenschen bestimmt; gleichgeschlechtliche Unzucht durch Handonanie zählt jedenfalls dazu.« Der Rechtssatz stammt aus der Zeit der Fassung mit dem Wort „Unzucht“; § 101 lautet heute „sexuell missbraucht“. Er wird hier nicht auf den heutigen Wortlaut übertragen (siehe Spannungen).
* **§ 102, OGH RS0120379** (`ECLI:AT:OGH0002:2005:RS0120379`, 13Os102/05g; 15Os6/11p; 15Os98/11t; …; 2026-05-19): »Der Einsatz betäubender Mittel ist als Gewalt (auch iSd § 201 Abs 1 StGB idgF) anzusehen.« Auslegung von „Gewalt“ (Feld `gewaltOhneEinwilligung`); der Rechtssatz fügt eine Schranke hinzu (tiefgreifende Bewusstseinsstörung), die das Modell dem Aufrufer überlässt. RS0093295 sagt Ähnliches kürzer.
* **§ 102, OGH RS0093295** (`ECLI:AT:OGH0002:1976:RS0093295`, 13Os51/76; 9Os146/76; 10Os12/77; …; 2015-04-15): »Gewalt ist auch Verabreichung eine Betäubungsmittels (hier: betäubendes Getränk).« Ebenfalls zu „Gewalt“, bestätigt RS0120379.
* **§ 102, OGH RS0093262** (`ECLI:AT:OGH0002:1989:RS0093262`, 12Os154/89; 15Os70/97; 13Os93/06k; …; 2019-10-15): »Das Tatbestandsmerkmal des "Sich-Bemächtigen" setzt die Herstellung einer (die Zufügung eines schweren Übels ermöglichenden) physischen Herrschaft des Täters über das Opfer voraus.« Auslegung von „sich bemächtigt“ (Feld `entfuehrtOderBemaechtigt`).
* **§ 102, OGH RS0092941** (`ECLI:AT:OGH0002:1993:RS0092941`, 15Os6/93; 13Os74/97 (13Os75/97); 1997-07-09): »Das Entführen oder sontige Sich-Bemächtigen muß entweder (1.Alternative) ohne Einwilligung des Opfers, aber mit Gewaltanwendungen gegen dieses, oder (2.Alternative) zwar mit Einwilligung des Opfers, aber derart erfolgt sein, daß der Täter diese Einwilligung durch gefährliche Drohung oder List erlangt hat. Diese verschiedenen Tatmodalitäten des § 102 Abs 1 StGB sind rechtlich gleichwertig.« Das trägt die Verknüpfung „oder“ zwischen den beiden Wegen des Abs 1 (Gewalt ohne Einwilligung; Einwilligung durch gefährliche Drohung oder List): `gewaltOderErlistet` ist ein Kleene-„oder“.
* **§ 102, OGH RS0132010** (`ECLI:AT:OGH0002:2018:RS0132010`, 13Os148/17i; 2018-03-14): »Die Privilegierung des § 102 Abs 4 StGB erfordert, dass der Täter auf die begehrte Leistung gleichzeitig mit der Entlassung der Geisel verzichtet.« Das trägt das Feld `verzichtGleichzeitigMitFreilassung` (Abs 4): Ohne gleichzeitigen Verzicht gilt die Privilegierung nicht (`verzicht_spaeter_keine_privilegierung`).
* **§ 102, OGH RS0119072** (`ECLI:AT:OGH0002:2004:RS0119072`, 14Os37/04; 13Os93/06k; 2006-12-20): »so ist er dennoch nur nach §102 Abs 2 Z 1 StGB zu bestrafen (Exklusivität)« Abgrenzung zwischen Abs 1 und Abs 2 Z 1; beide haben denselben Rahmen, das Modell stellt sie als ein Tatbestand (`tatbestand102`) dar. Die Schuldgewichtung nach § 32 ist nicht modelliert.
* **§ 102, OGH RS0127940** (`ECLI:AT:OGH0002:2012:RS0127940`, 11Os51/12b; 2012-06-28): »liegt keine Begleittat vor, sondern echte Konkurrenz« Konkurrenzfrage, nicht modelliert.
* **§ 102, OGH RS0090761** (`ECLI:AT:OGH0002:1984:RS0090761`, 11Os147/84; 10Os21/85; 11Os15/07a; 2007-03-27): »Beide Delikte können tateinheitlich zusammentreffen (Geiselnahme beim Bankraub).« Konkurrenz mit Raub, nicht modelliert.
* **§ 102, OGH RS0110268** (`ECLI:AT:OGH0002:1998:RS0110268`, 14Os55/98; 1998-06-23): »Das für eine Verdrängung schwerer Nötigung unter dem Typus (Scheinkonkurrenztypus) "Konsumtion" erforderliche kriminologische Naheverhältnis ist demnach nicht gegeben.« Konkurrenz mit schwerer Nötigung, nicht modelliert.

## Spannungen

* **„Unzucht“ und „sexuell missbraucht“ (§ 101):** RS0092835 legt „Unzucht“ aus, § 101 sagt heute „sexuell missbraucht“. Ob die Auslegung auf das neue Wort übergeht, sagt weder der Wortlaut noch der Rechtssatz; das Modell trägt die Absicht als Wertung `absichtSexuellerMissbrauch` und übernimmt aus dem Rechtssatz nichts.
* **Abs 3 gegen Abs 4 (§ 102):** Hat die Tat den Tod der Person zur Folge (Abs 3) und ließ der Täter sie vorher „ohne ernstlichen Schaden“ zurückgelangen (Abs 4)? Beides zugleich schließt sich nach dem Wortlaut aus. Das Modell liest den Tod als ernstlichen Schaden und wendet Abs 3 vor Abs 4 an (Lesart, Annahme unten).

## Befunde

* **Alle Rahmen sind Verbrechen (`alle_rahmen_verbrechen`):** Die Untergrenzen und Obergrenzen (§ 101: 6 Monate bis 5 Jahre; § 102 Abs 1 und 2: 10 bis 20 Jahre; Abs 4: 6 Monate bis 5 Jahre; § 103: 10 bis 20 Jahre, Abs 2 5 bis 10 Jahre) liegen über drei Jahren Höchststrafe (§ 17 Abs 1, `StGB.AllgemeinerTeil.deliktsart`).
* **Todesfolge (`todesfolge_lebenslang`):** Bei Todesfolge steht neben 10 bis 20 Jahren die lebenslange Freiheitsstrafe zur Wahl; das Ergebnis `strafbarLebenslang` trägt beides.
* **Ohne Nötigungsabsicht keine erpresserische Entführung (`ohne_absicht_kein_abs1`):** Wer entführt, ohne einen Dritten nötigen zu wollen, erfüllt Abs 1 nicht; Abs 2 Z 2 erfasst nur die spätere Ausnützung.
* **Grenzfälle der Unmündigkeit (`unmuendig_grenze`):** § 101 verlangt eine unmündige Person: 13 Jahre ja, 14 Jahre nein (§ 74 Abs 1 Z 1 StGB).
* **Rahmen nur bei feststehenden Wertungen:** Ist eine Wertung der Tatbestände `offen` und keine `nein`, ist das Ergebnis `offen`; ist der Tatbestand erfüllt, aber die Privilegierung (§ 102 Abs 4, § 103 Abs 2) offen, ist das Ergebnis `rahmenOffen`. Nie wird daraus ein Rahmen oder „straflos“.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (entführt, bemächtigt, Gewalt, gefährliche Drohung, List, Absicht, geisteskrank, zum Widerstand unfähig, ernstlicher Schaden, erhebliche Gefahr, ausländische Macht, Vorsatz), sind Wertungen des Aufrufers. „Unmündig“ ist nach § 74 Abs 1 Z 1 StGB berechnet (wer das vierzehnte Lebensjahr noch nicht vollendet hat). Vorsatz (§ 7 Abs 1) steht als Wertung `vorsatz` in jedem Tatbestand. Der Tod als Folge (§ 102 Abs 3) und seine Zurechnung (§ 7 Abs 2) sind Wertungen (`todesfolge`, `folgeZuzurechnen`); eine offene Folge gibt `rahmenOffen`. Die Todesfolge schlägt die Privilegierung des Abs 4 (Lesart, siehe Spannungen).

## Nicht modelliert

* Konkurrenz mit anderen Delikten (RS0092862, RS0127940, RS0090761, RS0110268), die Schuldgewichtung nach § 32 (RS0119072), Rechtswidrigkeit und Schuld, Strafzumessung innerhalb des Rahmens, Versuch (§ 15), Beteiligung (§ 12) und Verjährung.
* Die Begriffe „Gewalt“, „entführt“, „bemächtigt“, „List“, „geisteskrank“ und „ernstlicher Schaden“ im Einzelnen (nur als Wertungen des Aufrufers), die übrigen Rechtssätze zu § 102 (20 weitere Treffer, nicht abgefragt).
* Zu § 103, § 104 und den folgenden Paragraphen dieses Pakets, soweit sie hier nicht stehen: siehe die jeweiligen Module.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 101, 102, 103 StGB, OGH RS0092830, RS0092862, RS0092835, RS0120379, RS0093295, RS0093262, RS0092941, RS0132010 | `rahmen_grenzen`, `alle_rahmen_verbrechen`, `beurteile101_ausgaenge`, `unmuendig_grenze`, `ohne_absicht_kein_tatbestand101`, `beurteile102_ausgaenge`

namespace AustrianLawLean.StGB.Entfuehrung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung einer Entführungstat. `strafbar` heißt nur: Tatbestand erfüllt und dieser Rahmen anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen. -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen oder lebenslang (§ 102 Abs 3). -/
  | strafbarLebenslang (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob die Privilegierung gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 101: sechs Monate bis fünf Jahre Freiheitsstrafe, keine Geldstrafe.
    @key p101/t1 -/
def rahmen101 : Strafrahmen := ⟨6, 60, none⟩

/-- § 102 Abs 1, Abs 2 und Abs 3 (erste Alternative): zehn bis zwanzig Jahre.
    @key p102/abs1 @key p102/abs3 -/
def rahmen102 : Strafrahmen := ⟨120, 240, none⟩

/-- § 102 Abs 4: sechs Monate bis fünf Jahre.
    @key p102/abs4 -/
def rahmen102Abs4 : Strafrahmen := ⟨6, 60, none⟩

/-- § 103 Abs 1: zehn bis zwanzig Jahre.
    @key p103/abs1 -/
def rahmen103 : Strafrahmen := ⟨120, 240, none⟩

/-- § 103 Abs 2: fünf bis zehn Jahre, wenn das Opfer keiner erheblichen Gefahr ausgesetzt wird.
    @key p103/abs2 -/
def rahmen103Abs2 : Strafrahmen := ⟨60, 120, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Untergrenze und seine Obergrenze zu und weder einen Monat darunter noch einen darüber; für § 102 Abs 4 und § 103 Abs 2 steht der Rahmen unter dem der Hauptfälle. -/
theorem rahmen_grenzen :
    rahmen101.zulaessig 6 = true ∧ rahmen101.zulaessig 5 = false ∧ rahmen101.zulaessig 60 = true ∧ rahmen101.zulaessig 61 = false ∧
    rahmen102.zulaessig 120 = true ∧ rahmen102.zulaessig 119 = false ∧ rahmen102.zulaessig 240 = true ∧ rahmen102.zulaessig 241 = false ∧
    rahmen102Abs4.zulaessig 6 = true ∧ rahmen102Abs4.zulaessig 5 = false ∧ rahmen102Abs4.zulaessig 60 = true ∧ rahmen102Abs4.zulaessig 61 = false ∧
    rahmen103.zulaessig 120 = true ∧ rahmen103.zulaessig 119 = false ∧ rahmen103.zulaessig 240 = true ∧ rahmen103.zulaessig 241 = false ∧
    rahmen103Abs2.zulaessig 60 = true ∧ rahmen103Abs2.zulaessig 59 = false ∧ rahmen103Abs2.zulaessig 120 = true ∧ rahmen103Abs2.zulaessig 121 = false ∧
    rahmen101.geldstrafeZulaessig 1 = false ∧ rahmen102.geldstrafeZulaessig 1 = false ∧ rahmen103.geldstrafeZulaessig 1 = false := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17 Abs 1):** Alle Rahmen dieses Moduls sind Verbrechen, wenn die Tat vorsätzlich begangen wird; der Rahmen des § 101 und der des § 102 Abs 4 (je bis fünf Jahre) liegen knapp über der Grenze von drei Jahren. -/
theorem alle_rahmen_verbrechen :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen101) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen102) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen102Abs4) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen103) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen103Abs2) = .verbrechen := by
  decide

/-! ## § 101: Entführung einer unmündigen Person -/

/-- Der Sachverhalt für § 101. Wertungen haben die Voreinstellung `offen`, Tatsachen sind Pflichtfelder. -/
structure Sachverhalt101 where
  /-- Alter der Person in vollendeten Jahren (Tatsache); unmündig ist, wer unter 14 ist (§ 74 Abs 1 Z 1 StGB). -/
  alterOpfer : Nat
  /-- Die Person wurde entführt (Wertung, Auslegung RS0092830). -/
  entfuehrt : Wertung := .offen
  /-- Absicht, dass die Person von ihm oder einem Dritten sexuell missbraucht werde (Wertung). -/
  absichtSexuellerMissbrauch : Wertung := .offen
  /-- Vorsatz hinsichtlich der übrigen Merkmale (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Person ist unmündig: Sie hat das vierzehnte Lebensjahr noch nicht vollendet (§ 74 Abs 1 Z 1 StGB). -/
def unmuendig (alter : Nat) : Bool := alter < 14

/-- § 101: unmündige Person, entführt, in der Absicht des sexuellen Missbrauchs, vorsätzlich (Kleene-„und“).
    @key p101/t1 -/
def tatbestand101 (s : Sachverhalt101) : Wertung :=
  und (und (ofBool (unmuendig s.alterOpfer)) s.entfuehrt) (und s.absichtSexuellerMissbrauch s.vorsatz)

/-- § 101: Kein Tatbestand bei feststehendem Mangel, offen bei offener Wertung, sonst strafbar mit `rahmen101`.
    @key p101/t1 -/
def beurteile101 (s : Sachverhalt101) : Ergebnis :=
  match tatbestand101 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen101

/-- Ein Sachverhalt, in dem alle Merkmale des § 101 erfüllt sind (Beispiel). -/
def voll101 : Sachverhalt101 :=
  { alterOpfer := 13, entfuehrt := .ja, absichtSexuellerMissbrauch := .ja, vorsatz := .ja }

/-- Befund (§ 101, alle Ausgänge): Der volle Sachverhalt ist strafbar; jedes verneinte Merkmal ergibt `keinTatbestand`; eine offene Wertung ergibt `offen`; ein verneintes Merkmal schlägt ein offenes. -/
theorem beurteile101_ausgaenge :
    beurteile101 voll101 = .strafbar rahmen101 ∧
    beurteile101 { voll101 with entfuehrt := .nein } = .keinTatbestand ∧
    beurteile101 { voll101 with absichtSexuellerMissbrauch := .nein } = .keinTatbestand ∧
    beurteile101 { voll101 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile101 { voll101 with entfuehrt := .offen } = .offen ∧
    beurteile101 { voll101 with absichtSexuellerMissbrauch := .offen } = .offen ∧
    beurteile101 { voll101 with vorsatz := .offen } = .offen ∧
    beurteile101 { voll101 with entfuehrt := .offen, vorsatz := .nein } = .keinTatbestand ∧
    voll101.alterOpfer = 13 := by
  decide

/-- **Satz (Altersgrenze beidseitig, § 101):** Mit 13 Jahren ist der Tatbestand erfüllt, mit 14 nicht; auch dann nicht, wenn alle Wertungen `ja` sind. -/
theorem unmuendig_grenze :
    beurteile101 { voll101 with alterOpfer := 13 } = .strafbar rahmen101 ∧
    beurteile101 { voll101 with alterOpfer := 14 } = .keinTatbestand := by
  decide

/-- **Satz (nie ohne Absicht, § 101):** Ohne die Absicht des sexuellen Missbrauchs ist der Tatbestand nicht erfüllt, was die übrigen Wertungen auch sind (soweit sie nicht `nein` sind, bleibt es beim Mangel). -/
theorem ohne_absicht_kein_tatbestand101 (s : Sachverhalt101) (h : s.absichtSexuellerMissbrauch = .nein) :
    beurteile101 s = .keinTatbestand := by
  unfold beurteile101 tatbestand101
  cases s.entfuehrt <;> cases s.vorsatz <;> cases unmuendig s.alterOpfer <;> simp [h, und, ofBool]

/-! ## § 102: Erpresserische Entführung -/

/-- Der Sachverhalt für § 102. -/
structure Sachverhalt102 where
  /-- Abs 1, erster Weg: ohne Einwilligung des Opfers, mit Gewalt (Wertung; RS0120379 zur Gewalt). -/
  gewaltOhneEinwilligung : Wertung := .offen
  /-- Abs 1, zweiter Weg: Einwilligung durch gefährliche Drohung oder List erlangt (Wertung). -/
  einwilligungErlistet : Wertung := .offen
  /-- Das Opfer wurde entführt oder der Täter hat sich seiner sonst bemächtigt (Wertung; RS0092830, RS0093262). -/
  entfuehrtOderBemaechtigt : Wertung := .offen
  /-- Die Absicht, einen Dritten zu einer Handlung, Duldung oder Unterlassung zu nötigen (Wertung). -/
  noetigungsabsicht : Wertung := .offen
  /-- Abs 2 Z 1: Das Opfer ist unmündig, geisteskrank oder wegen seines Zustands zum Widerstand unfähig (Wertung). -/
  opferSchutzbeduerftig : Wertung := .offen
  /-- Abs 2 Z 2: Eine Entführung oder Bemächtigung ohne Nötigungsabsicht wurde vorgenommen (Wertung). -/
  entfuehrtOhneNoetigungsabsicht : Wertung := .offen
  /-- Abs 2 Z 2: Unter Ausnützung davon wird ein Dritter zu einer Handlung, Duldung oder Unterlassung genötigt (Wertung). -/
  noetigtDrittenUnterAusnuetzung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 3: Die Tat hat den Tod der entführten oder bemächtigten Person zur Folge (Wertung). -/
  todesfolge : Wertung := .offen
  /-- Abs 3: Der Tod ist dem Täter zuzurechnen (Wertung; § 7 Abs 2). -/
  folgeZuzurechnen : Wertung := .offen
  /-- Abs 4: Der Täter lässt die Person freiwillig zurückgelangen (Wertung). -/
  freiwilligZurueckgelassen : Wertung := .offen
  /-- Abs 4: Der Täter verzichtet auf die begehrte Leistung, und zwar gleichzeitig mit der Entlassung (RS0132010; Wertung). -/
  verzichtGleichzeitigMitFreilassung : Wertung := .offen
  /-- Abs 4: Die Person gelangt ohne ernstlichen Schaden in ihren Lebenskreis zurück (Wertung). -/
  ohneErnstlichenSchaden : Wertung := .offen
  deriving Repr

/-- Abs 1: Gewalt ohne Einwilligung oder Einwilligung durch gefährliche Drohung oder List (Kleene-„oder“, RS0092941: rechtlich gleichwertige Tatmodalitäten).
    @key p102/abs1 -/
def gewaltOderErlistet (s : Sachverhalt102) : Wertung := oder s.gewaltOhneEinwilligung s.einwilligungErlistet

/-- § 102 Abs 1: auf einem der beiden Wege entführt oder bemächtigt, in der Nötigungsabsicht.
    @key p102/abs1 -/
def tatbestandAbs1 (s : Sachverhalt102) : Wertung :=
  und (und (gewaltOderErlistet s) s.entfuehrtOderBemaechtigt) s.noetigungsabsicht

/-- § 102 Abs 2 Z 1: in der Nötigungsabsicht eine unmündige, geisteskranke oder zum Widerstand unfähige Person entführt oder sich ihrer bemächtigt; Gewalt ist nicht verlangt.
    @key p102/abs2/satz1 @key p102/abs2/z1 -/
def tatbestandAbs2Z1 (s : Sachverhalt102) : Wertung :=
  und (und s.opferSchutzbeduerftig s.entfuehrtOderBemaechtigt) s.noetigungsabsicht

/-- § 102 Abs 2 Z 2: unter Ausnützung einer ohne Nötigungsabsicht vorgenommenen Entführung oder Bemächtigung einen Dritten nötigen.
    @key p102/abs2/z2 -/
def tatbestandAbs2Z2 (s : Sachverhalt102) : Wertung :=
  und s.entfuehrtOhneNoetigungsabsicht s.noetigtDrittenUnterAusnuetzung

/-- § 102: Abs 1, Abs 2 Z 1 oder Abs 2 Z 2, jeweils vorsätzlich (Kleene-„oder“ der drei Wege, „und“ mit dem Vorsatz).
    @key p102/abs1 @key p102/abs2/satz1 -/
def tatbestand102 (s : Sachverhalt102) : Wertung :=
  und (oder (oder (tatbestandAbs1 s) (tatbestandAbs2Z1 s)) (tatbestandAbs2Z2 s)) s.vorsatz

/-- Abs 4: freiwillig, gleichzeitig mit dem Verzicht auf die Leistung, ohne ernstlichen Schaden (Kleene-„und“).
    @key p102/abs4 -/
def privilegierung102 (s : Sachverhalt102) : Wertung :=
  und (und s.freiwilligZurueckgelassen s.verzichtGleichzeitigMitFreilassung) s.ohneErnstlichenSchaden

/-- § 102: Der Tatbestand, dann die Rechtsfolge: Bei Todesfolge (Abs 3) zehn bis zwanzig Jahre oder lebenslang; sonst bei erfüllter Privilegierung (Abs 4) sechs Monate bis fünf Jahre;
    sonst zehn bis zwanzig Jahre; bei offener Privilegierung `rahmenOffen`.
    @key p102/abs3 @key p102/abs4 -/
def beurteile102 (s : Sachverhalt102) : Ergebnis :=
  match tatbestand102 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match und s.todesfolge s.folgeZuzurechnen with
    | .ja => .strafbarLebenslang rahmen102
    | .offen => .rahmenOffen
    | .nein =>
      match privilegierung102 s with
      | .ja => .strafbar rahmen102Abs4
      | .nein => .strafbar rahmen102
      | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem Abs 1 voll erfüllt ist und keine Folge und keine Privilegierung vorliegt (Beispiel). -/
def voll102 : Sachverhalt102 :=
  { gewaltOhneEinwilligung := .ja, einwilligungErlistet := .nein, entfuehrtOderBemaechtigt := .ja, noetigungsabsicht := .ja,
    opferSchutzbeduerftig := .nein, entfuehrtOhneNoetigungsabsicht := .nein, noetigtDrittenUnterAusnuetzung := .nein,
    vorsatz := .ja, todesfolge := .nein, folgeZuzurechnen := .nein, freiwilligZurueckgelassen := .nein, verzichtGleichzeitigMitFreilassung := .nein,
    ohneErnstlichenSchaden := .nein }

/-- Befund (§ 102, alle Ausgänge): Abs 1, die zweite Alternative des Abs 1, Abs 2 Z 1 und Abs 2 Z 2 ergeben denselben Rahmen; Todesfolge: Rahmen oder lebenslang; Privilegierung: Abs 4;
    offene Privilegierung: `rahmenOffen`; offene Wertung des Tatbestands: `offen`; fehlende Absicht: kein Tatbestand. -/
theorem beurteile102_ausgaenge :
    beurteile102 voll102 = .strafbar rahmen102 ∧
    beurteile102 { voll102 with gewaltOhneEinwilligung := .nein, einwilligungErlistet := .ja } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with gewaltOhneEinwilligung := .nein, einwilligungErlistet := .nein } = .keinTatbestand ∧
    beurteile102 { voll102 with noetigungsabsicht := .nein } = .keinTatbestand ∧
    beurteile102 { voll102 with noetigungsabsicht := .nein, gewaltOhneEinwilligung := .nein, opferSchutzbeduerftig := .ja } = .keinTatbestand ∧
    beurteile102 { voll102 with gewaltOhneEinwilligung := .nein, opferSchutzbeduerftig := .ja } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with noetigungsabsicht := .nein, entfuehrtOhneNoetigungsabsicht := .ja, noetigtDrittenUnterAusnuetzung := .ja } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with noetigungsabsicht := .nein, entfuehrtOhneNoetigungsabsicht := .ja, noetigtDrittenUnterAusnuetzung := .nein } = .keinTatbestand ∧
    beurteile102 { voll102 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile102 { voll102 with vorsatz := .offen } = .offen ∧
    beurteile102 { voll102 with entfuehrtOderBemaechtigt := .offen } = .offen ∧
    beurteile102 { voll102 with todesfolge := .ja, folgeZuzurechnen := .ja } = .strafbarLebenslang rahmen102 ∧
    beurteile102 { voll102 with todesfolge := .ja, folgeZuzurechnen := .nein } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with todesfolge := .nein, folgeZuzurechnen := .ja } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with todesfolge := .ja, folgeZuzurechnen := .offen } = .rahmenOffen ∧
    beurteile102 { voll102 with todesfolge := .offen, folgeZuzurechnen := .ja } = .rahmenOffen := by
  decide

/-- Das Beispiel `voll102` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll102_entschieden :
    voll102.gewaltOhneEinwilligung ≠ .offen ∧ voll102.einwilligungErlistet ≠ .offen ∧ voll102.entfuehrtOderBemaechtigt ≠ .offen ∧
    voll102.noetigungsabsicht ≠ .offen ∧ voll102.opferSchutzbeduerftig ≠ .offen ∧ voll102.entfuehrtOhneNoetigungsabsicht ≠ .offen ∧
    voll102.noetigtDrittenUnterAusnuetzung ≠ .offen ∧ voll102.vorsatz ≠ .offen ∧ voll102.freiwilligZurueckgelassen ≠ .offen ∧
    voll102.verzichtGleichzeitigMitFreilassung ≠ .offen ∧ voll102.ohneErnstlichenSchaden ≠ .offen ∧ voll102.todesfolge ≠ .offen ∧ voll102.folgeZuzurechnen ≠ .offen := by
  decide

/-- Befund (§ 102 Abs 4): Alle drei Voraussetzungen ergeben den milderen Rahmen; fehlt eine, gilt der Rahmen des Abs 1; ist eine offen und keine verneint, ist der Rahmen offen. -/
theorem privilegierung102_ausgaenge :
    beurteile102 { voll102 with freiwilligZurueckgelassen := .ja, verzichtGleichzeitigMitFreilassung := .ja, ohneErnstlichenSchaden := .ja } = .strafbar rahmen102Abs4 ∧
    beurteile102 { voll102 with freiwilligZurueckgelassen := .nein, verzichtGleichzeitigMitFreilassung := .ja, ohneErnstlichenSchaden := .ja } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with freiwilligZurueckgelassen := .ja, verzichtGleichzeitigMitFreilassung := .nein, ohneErnstlichenSchaden := .ja } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with freiwilligZurueckgelassen := .ja, verzichtGleichzeitigMitFreilassung := .ja, ohneErnstlichenSchaden := .nein } = .strafbar rahmen102 ∧
    beurteile102 { voll102 with freiwilligZurueckgelassen := .offen, verzichtGleichzeitigMitFreilassung := .ja, ohneErnstlichenSchaden := .ja } = .rahmenOffen ∧
    beurteile102 { voll102 with freiwilligZurueckgelassen := .offen, verzichtGleichzeitigMitFreilassung := .nein, ohneErnstlichenSchaden := .ja } = .strafbar rahmen102 := by
  decide

/-- **Satz (RS0132010):** Verzichtet der Täter nicht gleichzeitig mit der Entlassung der Geisel auf die Leistung, gilt Abs 4 nicht: Das Ergebnis ist der Rahmen des Abs 1, nie der des Abs 4. -/
theorem verzicht_spaeter_keine_privilegierung (s : Sachverhalt102) (h : s.verzichtGleichzeitigMitFreilassung = .nein)
    (hn : tatbestand102 s = .ja) (ht : und s.todesfolge s.folgeZuzurechnen = .nein) :
    beurteile102 s = .strafbar rahmen102 := by
  unfold beurteile102 privilegierung102
  rw [hn]
  rw [ht]
  cases s.freiwilligZurueckgelassen <;> cases s.ohneErnstlichenSchaden <;> simp [h, und]

/-- **Satz (Abs 3 vor Abs 4):** Bei Todesfolge gilt Abs 4 nie, auch wenn alle Merkmale der Privilegierung `ja` sind (Lesart). -/
theorem todesfolge_lebenslang (s : Sachverhalt102) (hn : tatbestand102 s = .ja) (ht : s.todesfolge = .ja) (hz : s.folgeZuzurechnen = .ja) :
    beurteile102 s = .strafbarLebenslang rahmen102 := by
  unfold beurteile102
  rw [hn]
  simp [ht, hz, und]

/-- **Satz (ohne Nötigungsabsicht kein Abs 1):** Ohne Nötigungsabsicht sind weder Abs 1 noch Abs 2 Z 1 erfüllt. -/
theorem ohne_absicht_kein_abs1 (s : Sachverhalt102) (h : s.noetigungsabsicht = .nein) :
    tatbestandAbs1 s = .nein ∧ tatbestandAbs2Z1 s = .nein := by
  unfold tatbestandAbs1 tatbestandAbs2Z1
  cases gewaltOderErlistet s <;> cases s.entfuehrtOderBemaechtigt <;> cases s.opferSchutzbeduerftig <;> simp [h, und]

/-- **Satz (offen schlägt nie zu `nein`):** Ist der Tatbestand offen, ist das Ergebnis `offen`, nie ein Rahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen102 (s : Sachverhalt102) (h : tatbestand102 s = .offen) : beurteile102 s = .offen := by
  unfold beurteile102
  rw [h]

/-! ## § 103: Überlieferung an eine ausländische Macht -/

/-- Der Sachverhalt für § 103. -/
structure Sachverhalt103 where
  /-- Ohne Einwilligung mit Gewalt, oder die Einwilligung durch gefährliche Drohung oder List erlangt (Wertung). -/
  gewaltOderListErlangt : Wertung := .offen
  /-- Die Person ist unmündig, geisteskrank oder wegen ihres Zustands zum Widerstand unfähig (Wertung). -/
  opferSchutzbeduerftig : Wertung := .offen
  /-- Die Person wurde einer ausländischen Macht überliefert (Wertung). -/
  ueberliefert : Wertung := .offen
  /-- Der Täter ist Österreicher (Tatsache). -/
  taeterOesterreicher : Bool
  /-- Der Überlieferte ist Österreicher (Tatsache). -/
  opferOesterreicher : Bool
  /-- Der Überlieferte hielt sich zur Zeit der Tat im Inland auf (Tatsache). -/
  opferImInland : Bool
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 2: Das Opfer wird durch die Tat einer erheblichen Gefahr ausgesetzt (Wertung; `nein` ergibt den milderen Rahmen). -/
  erheblicheGefahr : Wertung := .offen
  deriving Repr

/-- Die Anknüpfung des Abs 1: Der Täter oder der Überlieferte ist Österreicher, oder der Überlieferte hielt sich zur Zeit der Tat im Inland auf.
    @key p103/abs1 -/
def anknuepfung103 (s : Sachverhalt103) : Bool := s.taeterOesterreicher || s.opferOesterreicher || s.opferImInland

/-- § 103 Abs 1: auf dem Weg mit Gewalt oder List oder bei einer schutzbedürftigen Person überliefert, mit Inlandsanknüpfung, vorsätzlich.
    @key p103/abs1 -/
def tatbestand103 (s : Sachverhalt103) : Wertung :=
  und (und (oder s.gewaltOderListErlangt s.opferSchutzbeduerftig) s.ueberliefert) (und (ofBool (anknuepfung103 s)) s.vorsatz)

/-- § 103: Kein Tatbestand, offen oder strafbar; bei erheblicher Gefahr zehn bis zwanzig Jahre (Abs 1), ohne erhebliche Gefahr fünf bis zehn Jahre (Abs 2), bei offener Gefahr `rahmenOffen`.
    @key p103/abs1 @key p103/abs2 -/
def beurteile103 (s : Sachverhalt103) : Ergebnis :=
  match tatbestand103 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match s.erheblicheGefahr with
    | .ja => .strafbar rahmen103
    | .nein => .strafbar rahmen103Abs2
    | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 103 Abs 1 voll erfüllt ist (Beispiel; Täter Österreicher). -/
def voll103 : Sachverhalt103 :=
  { gewaltOderListErlangt := .ja, opferSchutzbeduerftig := .nein, ueberliefert := .ja, taeterOesterreicher := true,
    opferOesterreicher := false, opferImInland := false, vorsatz := .ja, erheblicheGefahr := .ja }

/-- Befund (§ 103, alle Ausgänge): Volle Erfüllung zehn bis zwanzig Jahre; ohne erhebliche Gefahr fünf bis zehn Jahre; offene Gefahr `rahmenOffen`; ohne Anknüpfung kein Tatbestand; offene Wertung `offen`;
    schutzbedürftiges Opfer ohne Gewalt genügt. -/
theorem beurteile103_ausgaenge :
    beurteile103 voll103 = .strafbar rahmen103 ∧
    beurteile103 { voll103 with erheblicheGefahr := .nein } = .strafbar rahmen103Abs2 ∧
    beurteile103 { voll103 with erheblicheGefahr := .offen } = .rahmenOffen ∧
    beurteile103 { voll103 with taeterOesterreicher := false } = .keinTatbestand ∧
    beurteile103 { voll103 with taeterOesterreicher := false, opferOesterreicher := true } = .strafbar rahmen103 ∧
    beurteile103 { voll103 with taeterOesterreicher := false, opferImInland := true } = .strafbar rahmen103 ∧
    beurteile103 { voll103 with gewaltOderListErlangt := .nein } = .keinTatbestand ∧
    beurteile103 { voll103 with gewaltOderListErlangt := .nein, opferSchutzbeduerftig := .ja } = .strafbar rahmen103 ∧
    beurteile103 { voll103 with ueberliefert := .nein } = .keinTatbestand ∧
    beurteile103 { voll103 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile103 { voll103 with ueberliefert := .offen } = .offen ∧
    beurteile103 { voll103 with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Inlandsanknüpfung, § 103 Abs 1):** Fehlt jede der drei Anknüpfungen, ist der Tatbestand nicht erfüllt, gleich wie die Wertungen ausfallen. -/
theorem ohne_anknuepfung_kein_tatbestand103 (s : Sachverhalt103) (h1 : s.taeterOesterreicher = false) (h2 : s.opferOesterreicher = false)
    (h3 : s.opferImInland = false) : beurteile103 s = .keinTatbestand := by
  unfold beurteile103 tatbestand103 anknuepfung103
  cases oder s.gewaltOderListErlangt s.opferSchutzbeduerftig <;> cases s.ueberliefert <;> cases s.vorsatz <;> simp [h1, h2, h3, und, ofBool]

end AustrianLawLean.StGB.Entfuehrung
