import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.ZPO.Berufungsbeantwortung468

/-!
# Einspruchsfrist und Berufungsfrist (§ 248 Abs 2, § 464 ZPO)

Das Modul rechnet die Einspruchsfrist gegen den Zahlungsbefehl (§ 248 Abs 2: vier Wochen, nicht verlängerbar, Beginn mit der Zustellung der schriftlichen Ausfertigung) und die Berufungsfrist (§ 464: vier Wochen, nicht verlängerbar, Beginn mit der Zustellung der schriftlichen Urteilsausfertigung, Verschiebung des Beginns durch den Antrag auf Beigebung eines Rechtsanwalts, neuerlicher Antrag nach § 73 Abs 3). Die Fristenbausteine kommen aus `Fristberechnung125` (§§ 125, 126, 222: Hemmung der Notfristen im Berufungsverfahren, Fristende) und der Verfahrenshilfe-Stand aus `Berufungsbeantwortung468` (`Antrag464`); die ältere Grundregel ohne Kalender in `Verfahrensgang` (`fristEnde`) bleibt als einfachster Fall bestehen.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 248 (`NOR40030230`), § 464 (`NOR12039811`). Verweisziele ohne eigene Stelle: § 73 Abs 3 und § 416 Abs 3.

Zitate:
* **§ 248 ZPO:**
  * § 248 Abs 2 Satz 1: „Die Einspruchsfrist beträgt vier Wochen; sie kann nicht verlängert werden.“
  * § 248 Abs 2 Satz 2: „Sie beginnt mit der Zustellung der schriftlichen Ausfertigung des Zahlungsbefehls an den Beklagten.“
* **§ 464 ZPO:**
  * § 464 Abs 1: „Die Berufungsfrist beträgt vier Wochen, sie kann nicht verlängert werden.“
  * § 464 Abs 2: „Sie beginnt für jede Partei mit der an sie erfolgten Zustellung der schriftlichen Ausfertigung des Urteils; § 416 Abs. 3 bleibt jedoch unberührt.“
  * § 464 Abs 3 Satz 1: „Hat eine die Verfahrenshilfe genießende oder beantragende Partei innerhalb dieser Frist die Beigebung eines Rechtsanwalts beantragt, so beginnt für sie die Berufungsfrist mit der Zustellung des Bescheides über die Bestellung des Rechtsanwalts und einer schriftlichen Urteilsausfertigung an ihn; der Bescheid ist durch das Gericht zuzustellen.“
  * § 464 Abs 3 Satz 2: „Wird der rechtzeitig gestellte Antrag auf Beigebung eines Rechtsanwalts abgewiesen, so beginnt die Berufungsfrist mit dem Eintritt der Rechtskraft des abweisenden Beschlusses.“
  * § 464 Abs 3 Satz 3: „Der § 73 Abs. 3 gilt sinngemäß.“
* **§ 73 Abs 3 ZPO** (Verweisziel, Inhalt wiedergegeben, nicht wörtlich zitiert): Stellt dieselbe Partei nach dem Eintritt der Rechtskraft des Beschlusses, der die Beigebung eines Rechtsanwalts versagt, neuerlich einen Antrag auf kostenlose Beigebung, bleibt der weitere Ablauf der schon einmal nach Abs 2 unterbrochenen Frist davon unberührt.
* **§ 416 Abs 3 ZPO** (Verweisziel, Inhalt wiedergegeben, nicht wörtlich zitiert): Ein in Anwesenheit beider Parteien verkündetes Urteil auf Grund von Verzicht oder Anerkenntnis wird mit der Verkündung wirksam und ist schriftlich nur auf Verlangen der Parteien zuzustellen; das dem Klagebegehren stattgebende Versäumungsurteil wird dem Kläger mit der Verkündung wirksam, eine Ausfertigung wird ihm nur auf Verlangen behändigt.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "ZPO §248"` (6 Rechtssätze, gelesen) und `"ZPO §464"` (109 Treffer, die ersten zehn gespeichert, davon die zu § 464 Abs 2 und 3 gelesen; VwGH und VfGH nicht abgefragt).

* **OGH RS0036530** (`ECLI:AT:OGH0002:1984:RS0036530`): »§ 125 ZPO enthält für nach Wochen, Monaten oder Jahren bestimmte Fristen keine Regelung über den Beginn, sondern nur über den Ablauf der Frist und sagt nichts darüber aus, ob der Tag, mit dem die Frist beginnt, mitzuzählen ist. Für den Beginn der Berufungsfrist ist die Aussage aber im § 464 Abs 2 ZPO enthalten: Sie beginnt am Tag der Zustellung der schriftlichen Ausfertigung des Urteils und endet an einem gleich bezeichneten Tag.« Das Modell rechnet vom Zustellungstag, ohne ihn mitzuzählen: Ende ist der gleich benannte Tag vier Wochen später.
* **OLG Wien RW0000502** (`ECLI:AT:OLG0009:2011:RW0000502`, zweite Instanz): »Auch ein Einspruch, der nur die Information enthält, dass Einspruch erhoben werde („leerer Einspruch“), setzt den bedingten Zahlungsbefehl außer Kraft.« Das betrifft die Wirkung des Einspruchs (§ 248 Abs 1, Modul `Zahlungsbefehl244`), nicht die Frist.
* **OGH RS0117835:** nicht erneut abgefragt; zu den Wirkungen der Beigebung für die Revisionsfrist siehe `Revisionserhebung505`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚§ 416 Abs 3 bleibt unberührt‘ (§ 464 Abs 2):** Bei einem Urteil auf Grund von Verzicht oder Anerkenntnis oder einem stattgebenden Versäumungsurteil wird die Ausfertigung nur auf Verlangen zugestellt; ob die Berufungsfrist ohne Zustellung der Ausfertigung schon mit der Verkündung beginnt, sagt § 464 Abs 2 nicht. Das Modell führt den Beginn nur über die Zustellung der Ausfertigung (Wortlaut) und lässt die Rechtzeitigkeit ohne Zustellung in diesen Fällen `offen`.
* **‚Der Bescheid ist durch das Gericht zuzustellen‘ (§ 464 Abs 3 Satz 1):** Der Text nennt keine Rechtsfolge einer Zustellung durch eine andere Stelle. Das Modell setzt den Beginn der Frist erst mit einer Zustellung durch das Gericht an (Lesart) und lässt ihn sonst nicht feststehen (`none`).
* **‚Innerhalb dieser Frist‘ (§ 464 Abs 3 Satz 1):** Gemeint ist die Berufungsfrist; ob ihre Hemmung nach § 222 mitgerechnet wird, sagt der Text nicht. Das Modell rechnet sie mit (Lesart), das Ende steht in `berufungsfristEnde464`.
* **‚Sinngemäß‘ (§ 464 Abs 3 Satz 3 mit § 73 Abs 3):** § 73 Abs 3 spricht von der Frist, die ‚nach dem Abs. 2‘ unterbrochen wurde; für die Berufungsfrist liest das Modell das als die nach Satz 1 oder 2 verschobene Frist.

## Befunde

* **Einspruchsfrist (`einspruch248_beispiele`, `einspruch248_verlaengerung_unerheblich`):** Der Einspruch ist bis zum Ende der vier Wochen nach der Zustellung der Ausfertigung rechtzeitig, später nicht; ein Samstag als Ende rückt auf den Montag; eine gewährte Verlängerung ändert nichts.
* **Berufungsfrist (`berufung464_beispiele`, `berufung464_verlaengerung_unerheblich`, `berufung464_hemmung_nur_bei_normalem_urteil`):** Die Frist rechnet wie die Einspruchsfrist, nur dass die Notfrist im Berufungsverfahren nach § 222 gehemmt wird, außer gegen Versäumungs- und Anerkenntnisurteile.
* **Beginn nach Verfahrenshilfeantrag (`beginn464_beispiele`):** Ein rechtzeitiger Antrag auf Beigebung eines Rechtsanwalts verschiebt den Beginn auf die spätere der Zustellungen von Bescheid und Ausfertigung an den Rechtsanwalt, bei Abweisung auf die Rechtskraft; ein verspäteter Antrag nicht; ein unentschiedener Antrag lässt den Beginn offen.
* **Neuerlicher Antrag (`neuerlicherAntrag464_beispiele`):** Nach der Rechtskraft des abweisenden Beschlusses bleibt der weitere Ablauf bei einem neuerlichen Antrag unberührt.

**Annahmen:** Die Frist beginnt am Zustellungstag und zählt ihn nicht mit (RS0036530). Die Zustellungstage der Parteien sind Eingaben (kein Postlauf). Als Rahmen der Verschiebung eines Endes auf einem freien Tag dient `Regel.zpo126` in den Beispielen, der Aufrufer wählt die Regel (Issue #1176). Die Verschiebung des Beginns der Einspruchsfrist durch einen Verfahrenshilfeantrag (§ 73 Abs 2) ist nicht eingerechnet.

## Mutationstest

`tools/mutiere.py`: 59 Mutanten, 33 gültig, 32 getötet, 1 überlebt, 26 ungültig (nach Ergänzung der Sätze `berufung464_zweige`, `beginn464_zweige`, `ende_nach_antrag464_beispiel` und `neuerlicherAntrag464_hemmung`, die im ersten Lauf 15 Überlebende töten; `einspruchsfristRechnerisch` hat keinen unerreichbaren Standardwert mehr). Der Überlebende negiert ‚bescheidDurchGericht‘ in `berufungsfristBeginnNachNeuerlichemAntrag`; das ist gleichwertig, weil die Regel nur für `gestelltAbgewiesen` gilt und dort das Merkmal nicht gelesen wird. Sätze ohne brechenden Mutanten (2 von 13): `einspruch248_verlaengerung_unerheblich`, `berufung464_verlaengerung_unerheblich` (Parameter ohne Wirkung). Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig geändert) und von einem Satz des Moduls gebrochen: `rechtzeitigAls`, `einspruchsfristEnde`.

## Nicht modelliert

* Der Inhalt des Einspruchs (§ 248 Abs 1 Satz 2) und die Wirkung eines leeren Einspruchs: siehe `Zahlungsbefehl244`.
* Die Zustellung selbst (Zustellfiktionen, Hinterlegung): siehe `ZustellungZivilprozess`.
* Die Wirkung der Verkündung bei Urteilen nach § 416 Abs 3 im Übrigen (Wirksamkeit, Anspruch auf Ausfertigung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 248, 464 ZPO, OGH RS0036530 | `berufung464_beispiele`, `beginn464_beispiele`, `neuerlicherAntrag464_beispiele`

namespace AustrianLawLean.ZPO.Notfristen464

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)
open AustrianLawLean.ZPO.Fristberechnung125

/-- Die Rechtzeitigkeit als Ausgang: bis zum letzten Tag `besteht`, danach `ausgeschlossen`, zwischen zwei möglichen Enden `offen`. -/
def rechtzeitigAls (e : Ende) (tag : Tag) : Ausgang :=
  match e.rechtzeitig tag with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## § 248 Abs 2: Einspruchsfrist -/

/-- Das rechnerische Ende der Einspruchsfrist: der gleich benannte Tag vier Wochen nach der Zustellung der schriftlichen Ausfertigung des
    Zahlungsbefehls (§ 125 Abs 2 Satz 1). Der Beginn ist die Zustellung, nicht die Ausfertigung oder Erlassung.
    * @key p248/abs2/satz1
    * @key p248/abs2/satz2 -/
def einspruchsfristRechnerisch (zustellungDerAusfertigung : Tag) : Tag := zustellungDerAusfertigung + 28

/-- Das Ende der Einspruchsfrist nach dem Rahmen `r` der Verschiebung (im Regelfall `Regel.zpo126`); eine Hemmung nach § 222 gibt es hier nicht (der
    Einspruch ist kein Rechtsmittel im Sinn des Abs 1).
    * @key p248/abs2/satz1 -/
def einspruchsfristEnde (k : Fristkalender) (r : Regel) (zustellungDerAusfertigung : Tag) : Ende :=
  r.ende k (einspruchsfristRechnerisch zustellungDerAusfertigung)

/-- Ist der Einspruch, der am Tag `einbringung` eingebracht wird, rechtzeitig? `none` für die Zustellung der Ausfertigung: Sie ist noch nicht
    erfolgt, die Frist hat nicht begonnen (‚nicht geregelt‘); vor der Zustellung regelt Abs 2 nichts. Eine gewährte Verlängerung
    (`_verlaengerungGewaehrt`) ändert nichts: Die Frist kann nicht verlängert werden (Satz `einspruch248_verlaengerung_unerheblich`).
    * @key p248/abs2/satz1
    * @key p248/abs2/satz2 -/
def einspruchRechtzeitig (k : Fristkalender) (r : Regel) (zustellungDerAusfertigung : Option Tag) (einbringung : Tag)
    (_verlaengerungGewaehrt : Bool) : Ausgang :=
  match zustellungDerAusfertigung with
  | none => .nichtGeregelt
  | some z => if einbringung < z then .nichtGeregelt else rechtzeitigAls (einspruchsfristEnde k r z) einbringung

/-- Die Einspruchsfrist beträgt vier Wochen: das rechnerische Ende ist 28 Tage nach dem Zustellungstag und hat denselben Wochentag. -/
theorem einspruch248_vier_wochen (z : Tag) : wochenfristEnde z 4 = some (einspruchsfristRechnerisch z) := by
  simp [einspruchsfristRechnerisch, wochenfristEnde]

/-- Zustellung am Dienstag, 1. September 2026: Ende Dienstag, 29. September (rechtzeitig); am Samstag, 31. Oktober 2026: das rechnerische Ende
    ist Samstag, 28. November, es rückt auf Montag, den 30. November. -/
theorem einspruch248_beispiele :
    einspruchRechtzeitig kalender2026 .zpo126 (some (tagNr 2026 9 1)) (tagNr 2026 9 29) false = .besteht ∧
    einspruchRechtzeitig kalender2026 .zpo126 (some (tagNr 2026 9 1)) (tagNr 2026 9 30) false = .ausgeschlossen ∧
    einspruchRechtzeitig kalender2026 .zpo126 (some (tagNr 2026 10 31)) (tagNr 2026 11 30) false = .besteht ∧
    einspruchRechtzeitig kalender2026 .zpo126 (some (tagNr 2026 10 31)) (tagNr 2026 12 1) false = .ausgeschlossen ∧
    einspruchRechtzeitig kalender2026 .zpo126 none (tagNr 2026 9 29) false = .nichtGeregelt ∧
    einspruchRechtzeitig kalender2026 .zpo126 (some (tagNr 2026 9 1)) (tagNr 2026 8 31) false = .nichtGeregelt ∧
    einspruchRechtzeitig kalender2026 .zpo126 (some (tagNr 2026 9 1)) (tagNr 2026 9 1) false = .besteht := by
  decide

/-- Die Frist kann nicht verlängert werden: Ob eine Verlängerung gewährt wurde, ändert die Rechtzeitigkeit nicht. -/
theorem einspruch248_verlaengerung_unerheblich (k : Fristkalender) (r : Regel) (z : Option Tag) (t : Tag) (v v' : Bool) :
    einspruchRechtzeitig k r z t v = einspruchRechtzeitig k r z t v' := rfl

/-! ## § 464: Berufungsfrist -/

/-- Das Ende der Berufungsfrist, die am Tag `zustellung` begonnen hat: vier Wochen, Hemmung der Notfrist im Berufungsverfahren nach § 222
    (außer gegen Versäumungs- und Anerkenntnisurteile und in den Verfahren des § 222 Abs 2 Satz 2), danach Verschiebung nach dem Rahmen `r`.
    * @key p464/abs1 -/
def berufungsfristEnde464 (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (gegenVersaeumnisOderAnerkenntnisurteil : Bool)
    (zustellung : Tag) : Ende :=
  notfristEndeImVerfahren k r .berufung art gegenVersaeumnisOderAnerkenntnisurteil zustellung 28

/-- Ein Urteil, bei dem § 416 Abs 3 die Zustellung der Ausfertigung nur auf Verlangen vorsieht (Verzicht, Anerkenntnis, stattgebendes
    Versäumungsurteil gegenüber dem Kläger), oder ein anderes Urteil. -/
inductive Urteilsart where
  /-- Ein gewöhnliches Urteil: Die Ausfertigung wird zugestellt (§ 416 Abs 1). -/
  | gewoehnlich
  /-- Ein Urteil nach § 416 Abs 3: Ausfertigung nur auf Verlangen. -/
  | nachAbs3
  deriving DecidableEq, Repr

/-- Beginn der Berufungsfrist nach Abs 2 und 3: Ohne Antrag auf Beigebung eines Rechtsanwalts die Zustellung der Ausfertigung (`none`, wenn sie
    noch nicht zugestellt ist). Ein rechtzeitiger Antrag (bis zum Ende der Frist, Satz 1 „innerhalb dieser Frist“) verschiebt den Beginn: bei
    Beigebung auf die spätere der Zustellungen von Bescheid und Urteilsausfertigung an den Rechtsanwalt, wenn das Gericht den Bescheid zugestellt hat
    (‚bescheidDurchGericht‘), bei Abweisung auf die Rechtskraft des abweisenden Beschlusses (Satz 2); ein verspäteter Antrag ändert nichts; ist über
    einen rechtzeitigen Antrag noch nicht entschieden oder die Rechtzeitigkeit offen, steht der Beginn nicht fest (`none`).
    * @key p464/abs2
    * @key p464/abs3/satz1
    * @key p464/abs3/satz2 -/
def berufungsfristBeginn464 (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (g : Bool) (zustellungDerAusfertigung : Option Tag)
    (a : Antrag464) (bescheidDurchGericht : Bool) : Option Tag :=
  match zustellungDerAusfertigung with
  | none => none
  | some z =>
    let frist := berufungsfristEnde464 k r art g z
    match a with
    | .keiner => some z
    | .gestelltUnentschieden t => match frist.rechtzeitig t with | .nein => some z | _ => none
    | .gestelltBeigegeben t bescheid anwalt =>
        match frist.rechtzeitig t with
        | .nein => some z
        | .ja => if bescheidDurchGericht then some (max bescheid anwalt) else none
        | .offen => none
    | .gestelltAbgewiesen t rk =>
        match frist.rechtzeitig t with
        | .nein => some z
        | .ja => some rk
        | .offen => none

/-- Das Ende der Berufungsfrist nach dem Beginn des Abs 2 und 3; `none`, solange der Beginn nicht feststeht.
    * @key p464/abs1
    * @key p464/abs3/satz1 -/
def berufungsfristEndeNachAntrag464 (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (g : Bool) (zustellungDerAusfertigung : Option Tag)
    (a : Antrag464) (bescheidDurchGericht : Bool) : Option Ende :=
  (berufungsfristBeginn464 k r art g zustellungDerAusfertigung a bescheidDurchGericht).map
    fun b => berufungsfristEnde464 k r art g b

/-- Ist die Berufung, die am Tag `einbringung` eingebracht wird, rechtzeitig? Die Frist kann nicht verlängert werden (`_verlaengerungGewaehrt`
    ändert nichts, Satz `berufung464_verlaengerung_unerheblich`). Ist die Ausfertigung noch nicht zugestellt, hat die Frist nicht begonnen: bei
    einem gewöhnlichen Urteil ‚nicht geregelt‘, bei einem Urteil nach § 416 Abs 3 `offen` (siehe Spannungen). Steht der Beginn wegen eines
    unentschiedenen Antrags nicht fest, `besteht` die Rechtzeitigkeit bis zum Ende der unverschobenen Frist, danach `offen`.
    * @key p464/abs1
    * @key p464/abs2
    * @key p464/abs3/satz1
    * @key p464/abs3/satz2 -/
def berufungRechtzeitig464 (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (g : Bool) (urteil : Urteilsart)
    (zustellungDerAusfertigung : Option Tag) (a : Antrag464) (bescheidDurchGericht : Bool) (einbringung : Tag)
    (_verlaengerungGewaehrt : Bool) : Ausgang :=
  match zustellungDerAusfertigung with
  | none => match urteil with | .gewoehnlich => .nichtGeregelt | .nachAbs3 => .offen
  | some z =>
    if einbringung < z then .nichtGeregelt
    else match berufungsfristEndeNachAntrag464 k r art g (some z) a bescheidDurchGericht with
      | some e => rechtzeitigAls e einbringung
      | none => if (berufungsfristEnde464 k r art g z).rechtzeitig einbringung = .ja then .besteht else .offen

/-- Die Berufungsfrist kann nicht verlängert werden: Eine gewährte Verlängerung ändert die Rechtzeitigkeit nicht. -/
theorem berufung464_verlaengerung_unerheblich (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (g : Bool) (u : Urteilsart)
    (z : Option Tag) (a : Antrag464) (b : Bool) (t : Tag) (v v' : Bool) :
    berufungRechtzeitig464 k r art g u z a b t v = berufungRechtzeitig464 k r art g u z a b t v' := rfl

/-- Beispiele: Zustellung am Dienstag, 1. September 2026, Ende Dienstag, 29. September (kein Zeitraum berührt). Zustellung am 1. Juli 2026: die
    Notfrist wird um 34 Tage gehemmt, Ende Dienstag, 1. September; gegen ein Versäumungsurteil Mittwoch, 29. Juli. -/
theorem berufung464_beispiele :
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 9 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 9 30) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 9 1) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 9 2) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige true .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 7 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige true .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 7 30) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich none .keiner true (tagNr 2026 9 1) false = .nichtGeregelt ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .nachAbs3 none .keiner true (tagNr 2026 9 1) false = .offen := by
  decide

/-- Die Hemmung nach § 222 wirkt nur bei einem Urteil, das kein Versäumungs- oder Anerkenntnisurteil ist: Dieselbe Zustellung am 1. Juli 2026
    ergibt ein um 34 Tage späteres Ende (1. September gegen 29. Juli). -/
theorem berufung464_hemmung_nur_bei_normalem_urteil :
    berufungsfristEnde464 kalender2026 .zpo126 .sonstige false (tagNr 2026 7 1) = .am (tagNr 2026 9 1) ∧
    berufungsfristEnde464 kalender2026 .zpo126 .sonstige true (tagNr 2026 7 1) = .am (tagNr 2026 7 29) := by
  decide

/-- Verfahrenshilfe: Zustellung am 1. September 2026 (Ende 29. September). Ein Antrag am 10. September, Beigebung durch Bescheid am 20. September
    und Zustellung der Ausfertigung an den Rechtsanwalt am 22. September: Beginn am 22. September, Ende 20. Oktober. Abweisung, rechtskräftig am
    25. September: Beginn am 25. September. Ein Antrag am 30. September (verspätet) ändert nichts; ein unentschiedener Antrag am 10. September lässt
    den Beginn offen. Ist der Bescheid nicht durch das Gericht zugestellt, steht der Beginn nicht fest. -/
theorem beginn464_beispiele :
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true = some (tagNr 2026 9 22) ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) true = some (tagNr 2026 9 25) ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltAbgewiesen (tagNr 2026 9 30) (tagNr 2026 10 25)) true = some (tagNr 2026 9 1) ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltUnentschieden (tagNr 2026 9 10)) true = none ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false = none ∧
    berufungsfristEndeNachAntrag464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true = some (.am (tagNr 2026 10 20)) := by
  decide

/-- § 73 Abs 3 sinngemäß: Stellt dieselbe Partei nach dem Eintritt der Rechtskraft des abweisenden Beschlusses neuerlich einen Antrag, bleibt
    der weitere Ablauf der Berufungsfrist unberührt (`besteht`: der Beginn bleibt der des ersten Antrags); ein Antrag vor der Rechtskraft oder ohne
    vorangegangene Abweisung fällt nicht darunter (‚nicht geregelt‘).
    * @key p464/abs3/satz3 -/
def weitererAblaufUnberuehrt464 (erster : Antrag464) (neuerAntragAm : Tag) : Ausgang :=
  match erster with
  | .gestelltAbgewiesen _ rechtskraft => if rechtskraft < neuerAntragAm then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Der Beginn der Berufungsfrist nach neuerlichem Antrag: Unberührt (der Beginn des ersten Antrags), soweit § 73 Abs 3 gilt; sonst steht er
    nach dem Wortlaut nicht fest.
    * @key p464/abs3/satz3 -/
def berufungsfristBeginnNachNeuerlichemAntrag (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (g : Bool) (z : Option Tag)
    (erster : Antrag464) (bescheidDurchGericht : Bool) (neuerAntragAm : Tag) : Option Tag :=
  match weitererAblaufUnberuehrt464 erster neuerAntragAm with
  | .besteht => berufungsfristBeginn464 k r art g z erster bescheidDurchGericht
  | _ => none

theorem neuerlicherAntrag464_beispiele :
    weitererAblaufUnberuehrt464 (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) (tagNr 2026 9 26) = .besteht ∧
    weitererAblaufUnberuehrt464 (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) (tagNr 2026 9 25) = .nichtGeregelt ∧
    weitererAblaufUnberuehrt464 (.gestelltUnentschieden (tagNr 2026 9 10)) (tagNr 2026 9 26) = .nichtGeregelt ∧
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) true (tagNr 2026 9 26) = some (tagNr 2026 9 25) := by
  decide

/-- Bei Anwendbarkeit von § 73 Abs 3 ändert der Zeitpunkt des neuerlichen Antrags den Beginn der Frist nicht. -/
theorem neuerlicher_antrag_aendert_beginn_nicht (k : Fristkalender) (r : Regel) (art : Verfahrensart222) (g : Bool) (z : Option Tag)
    (t rk : Tag) (b : Bool) (n n' : Tag) (h : rk < n) (h' : rk < n') :
    berufungsfristBeginnNachNeuerlichemAntrag k r art g z (.gestelltAbgewiesen t rk) b n =
      berufungsfristBeginnNachNeuerlichemAntrag k r art g z (.gestelltAbgewiesen t rk) b n' := by
  simp [berufungsfristBeginnNachNeuerlichemAntrag, weitererAblaufUnberuehrt464, h, h']

/-- Grenzen und Zweige: Einbringung am Zustellungstag ist rechtzeitig; ein am Ende der Frist offenes Fristende (Karfreitag, Notifikation offen,
    Regel `art5`) macht die Rechtzeitigkeit zwischen den Enden offen; ein verspäteter Antrag ändert den Beginn nicht; die Hemmung nach § 222
    entscheidet, ob ein Antrag rechtzeitig war (Zustellung 1. Juli 2026: mit Hemmung bis 1. September, gegen ein Versäumungsurteil bis
    29. Juli). -/
theorem berufung464_zweige :
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 9 1) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 8 31) false =
      .nichtGeregelt ∧
    -- unentschiedener Antrag: bis zum unverschobenen Ende besteht die Rechtzeitigkeit, danach offen
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 10)) true
      (tagNr 2026 9 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 10)) true
      (tagNr 2026 9 30) false = .offen ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige true .gewoehnlich (some (tagNr 2026 7 1)) (.gestelltUnentschieden (tagNr 2026 7 10)) true
      (tagNr 2026 7 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige true .gewoehnlich (some (tagNr 2026 7 1)) (.gestelltUnentschieden (tagNr 2026 7 10)) true
      (tagNr 2026 7 30) false = .offen ∧
    -- Beigebung: mit Bescheid des Gerichts neuer Beginn (22. September, Ende 20. Oktober), ohne ihn offen
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true (tagNr 2026 10 20) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true (tagNr 2026 10 21) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false (tagNr 2026 10 20) false = .offen ∧
    berufungRechtzeitig464 kalender2026 .zpo126 .sonstige false .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false (tagNr 2026 9 29) false = .besteht := by
  decide

theorem beginn464_zweige :
    -- verspäteter Antrag (nach dem Ende der Frist): Beginn bleibt die Zustellung, für jede Art des Antrags
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 30)) true =
      some (tagNr 2026 9 1) ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 30) (tagNr 2026 10 5) (tagNr 2026 10 6)) true = some (tagNr 2026 9 1) ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false none .keiner true = none ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1)) .keiner true = some (tagNr 2026 9 1) ∧
    -- Hemmung entscheidet, ob der Antrag rechtzeitig war: Zustellung 1. Juli, Antrag 10. August
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true = some (tagNr 2026 8 25) ∧
    berufungsfristBeginn464 kalender2026 .zpo126 .sonstige true (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true = some (tagNr 2026 7 1) ∧
    berufungsfristEndeNachAntrag464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 7 1)) .keiner true = some (.am (tagNr 2026 9 1)) ∧
    berufungsfristEndeNachAntrag464 kalender2026 .zpo126 .sonstige true (some (tagNr 2026 7 1)) .keiner true = some (.am (tagNr 2026 7 29)) ∧
    berufungsfristEndeNachAntrag464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false = none ∧
    -- Fristende offen (Karfreitag 2026-04-03, Regel Art 5 EuFrÜb, Notifikation offen): der Antrag am 4. April ist weder rechtzeitig noch verspätet
    berufungsfristBeginn464 kalender2026 .art5 .sonstige false (some (tagNr 2026 3 6)) (.gestelltUnentschieden (tagNr 2026 4 4)) true = none ∧
    berufungsfristBeginn464 kalender2026 .art5 .sonstige false (some (tagNr 2026 3 6))
      (.gestelltBeigegeben (tagNr 2026 4 4) (tagNr 2026 4 10) (tagNr 2026 4 11)) true = none ∧
    berufungsfristBeginn464 kalender2026 .art5 .sonstige false (some (tagNr 2026 3 6)) (.gestelltAbgewiesen (tagNr 2026 4 4) (tagNr 2026 4 10)) true = none := by
  decide

/-- Das Ende nach einem Antrag folgt dem Beginn, den die Hemmung bestimmt: Antrag am 10. August 2026 (bei Zustellung am 1. Juli noch rechtzeitig,
    die Hemmung verlängert bis 1. September), Abweisung rechtskräftig am 25. August: Beginn am 25. August, Ende 22. September 2026. -/
theorem ende_nach_antrag464_beispiel :
    berufungsfristEndeNachAntrag464 kalender2026 .zpo126 .sonstige false (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true = some (.am (tagNr 2026 9 22)) := by
  decide

theorem neuerlicherAntrag464_hemmung :
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .zpo126 .sonstige true (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true (tagNr 2026 8 26) = some (tagNr 2026 7 1) ∧
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .zpo126 .sonstige false (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true (tagNr 2026 8 26) = some (tagNr 2026 8 25) ∧
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .zpo126 .sonstige false (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true (tagNr 2026 8 25) = none := by
  decide

end AustrianLawLean.ZPO.Notfristen464
