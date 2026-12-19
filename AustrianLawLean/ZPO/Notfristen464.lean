import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.ZPO.Berufungsbeantwortung468
import AustrianLawLean.ZPO.Mahnverfahren245

/-!
# Einspruchsfrist und Berufungsfrist (§ 248 Abs 2, § 464 ZPO)

Das Modul rechnet die Einspruchsfrist gegen den Zahlungsbefehl (§ 248 Abs 2: vier Wochen, nicht verlängerbar, Beginn mit der Zustellung der schriftlichen Ausfertigung) und die Berufungsfrist (§ 464: vier Wochen, nicht verlängerbar, Beginn mit der Zustellung der schriftlichen Urteilsausfertigung, Verschiebung des Beginns durch den Antrag auf Beigebung eines Rechtsanwalts, neuerlicher Antrag nach § 73 Abs 3). Die Fristenbausteine kommen aus `Fristberechnung125` (§§ 125, 126, 222: Hemmung der Notfristen im Berufungsverfahren, Fristende, `notfristEndeTag` mit der `Notfristlage`) und der Verfahrenshilfe-Stand aus `Berufungsbeantwortung468` (`Antrag464`); die Einspruchsfrist ist `Mahnverfahren245.einspruchFristEnde` (keine zweite Fassung, Satz `einspruchsfrist_wie_mahnverfahren245`); die ältere Grundregel ohne Kalender in `Verfahrensgang` (`fristEnde`) bleibt als einfachster Fall bestehen. Die Fristen sind gesetzliche Fristen im Wortlaut von § 126 Abs 1 und 2: Sie rechnen fest nach `Regel.zpo126`, einen offenen Parameter für den Rahmen der Verschiebung gibt es nicht (Issue #1176 betrifft richterliche Leistungs- und Räumungsfristen, nicht diese).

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

* **Einspruchsfrist (`einspruch248_beispiele`, `einspruch248_verlaengerung_unerheblich`, `einspruchsfrist_wie_mahnverfahren245`):** Der Einspruch ist bis zum Ende der vier Wochen nach der Zustellung der Ausfertigung rechtzeitig, später nicht; ein Samstag als Ende rückt auf den Montag; eine gewährte Verlängerung ändert nichts; das Ende und die Rechtzeitigkeit sind die von `Mahnverfahren245` (`einspruchFristEnde`, `einspruchRechtzeitig`).
* **Berufungsfrist (`berufung464_beispiele`, `berufung464_verlaengerung_unerheblich`, `berufung464_hemmung_nur_bei_normalem_urteil`, `berufungsfrist_wie_notfristEndeImVerfahren`):** Die Frist rechnet wie die Einspruchsfrist, nur dass die Notfrist im Berufungsverfahren nach § 222 gehemmt wird, außer gegen Versäumungs- und Anerkenntnisurteile.
* **Beginn nach Verfahrenshilfeantrag (`beginn464_beispiele`):** Ein rechtzeitiger Antrag auf Beigebung eines Rechtsanwalts verschiebt den Beginn auf die spätere der Zustellungen von Bescheid und Ausfertigung an den Rechtsanwalt, bei Abweisung auf die Rechtskraft; ein verspäteter Antrag nicht; ein unentschiedener Antrag lässt den Beginn offen.
* **Neuerlicher Antrag (`neuerlicherAntrag464_beispiele`):** Nach der Rechtskraft des abweisenden Beschlusses bleibt der weitere Ablauf bei einem neuerlichen Antrag unberührt.

**Annahmen:** Die Frist beginnt am Zustellungstag und zählt ihn nicht mit (RS0036530). Die Zustellungstage der Parteien sind Eingaben (kein Postlauf). Ein Ende auf einem freien Tag rückt nach § 126 Abs 2 (`Regel.zpo126`, fest, kein Parameter); die Hemmung nach § 222 hängt von der Lage (`Fristberechnung125.Notfristlage`) ab, einer Eingabe ohne Voreinstellung. Die Verschiebung des Beginns der Einspruchsfrist durch einen Verfahrenshilfeantrag (§ 73 Abs 2) ist nicht eingerechnet.

## Mutationstest

`tools/mutiere.py` (Lauf nach dem Fix zum Review, 19. Dezember 2026, `-j 2`): 58 Mutanten, 38 gültig, 37 getötet, 1 überlebt, 20 ungültig. Der Überlebende negiert `bescheidDurchGericht` in `berufungsfristBeginnNachNeuerlichemAntrag`; das ist gleichwertig, weil die Regel nur für `gestelltAbgewiesen` gilt und dort das Merkmal nicht gelesen wird. Sätze ohne brechenden Mutanten (2 von 15): `einspruch248_verlaengerung_unerheblich`, `berufung464_verlaengerung_unerheblich` (Parameter ohne Wirkung). Im ersten Lauf überlebten zwei Grenzfälle in `berufungsfristBeginn464` (Antrag am letzten Tag der Frist, `<` gegen `≤`); die Sätze in `beginn464_zweige` (Antrag am 29. September bei Fristende 29. September) töten sie. `einspruchsfristEnde` hat keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (Zustellung plus 1: gültig, vom Satz `einspruchsfrist_wie_mahnverfahren245` gebrochen).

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
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)
open AustrianLawLean.ZPO.Fristberechnung125

/-- Die Rechtzeitigkeit als Ausgang: bis zum letzten Tag einschließlich `besteht`, danach `ausgeschlossen`. -/
def rechtzeitigBis (ende tag : Tag) : Ausgang :=
  if tag ≤ ende then .besteht else .ausgeschlossen

/-! ## § 248 Abs 2: Einspruchsfrist -/

/-- Das rechnerische Ende der Einspruchsfrist: der gleich benannte Tag vier Wochen nach der Zustellung der schriftlichen Ausfertigung des
    Zahlungsbefehls (§ 125 Abs 2 Satz 1). Der Beginn ist die Zustellung, nicht die Ausfertigung oder Erlassung.
    * @key p248/abs2/satz1
    * @key p248/abs2/satz2 -/
def einspruchsfristRechnerisch (zustellungDerAusfertigung : Tag) : Tag := zustellungDerAusfertigung + 28

/-- Das Ende der Einspruchsfrist: dieselbe Definition wie `Mahnverfahren245.einspruchFristEnde` (vier Wochen, nach § 126 Abs 2 verschoben, `Regel.zpo126`);
    eine Hemmung nach § 222 gibt es hier nicht (der Einspruch ist kein Rechtsmittel im Sinn des Abs 1). Eine eigene Fassung der Frist gibt es nicht
    mehr: Sie steht an einer Stelle (`Mahnverfahren245`), dieses Modul verweist darauf.
    * @key p248/abs2/satz1 -/
def einspruchsfristEnde (k : Fristkalender) (zustellungDerAusfertigung : Tag) : Tag :=
  Mahnverfahren245.einspruchFristEnde k zustellungDerAusfertigung

/-- Ist der Einspruch, der am Tag `einbringung` eingebracht wird, rechtzeitig? `none` für die Zustellung der Ausfertigung: Sie ist noch nicht
    erfolgt, die Frist hat nicht begonnen (‚nicht geregelt‘); vor der Zustellung regelt Abs 2 nichts. Eine gewährte Verlängerung
    (`_verlaengerungGewaehrt`) ändert nichts: Die Frist kann nicht verlängert werden (Satz `einspruch248_verlaengerung_unerheblich`).
    * @key p248/abs2/satz1
    * @key p248/abs2/satz2 -/
def einspruchRechtzeitig (k : Fristkalender) (zustellungDerAusfertigung : Option Tag) (einbringung : Tag)
    (_verlaengerungGewaehrt : Bool) : Ausgang :=
  match zustellungDerAusfertigung with
  | none => .nichtGeregelt
  | some z => if einbringung < z then .nichtGeregelt else rechtzeitigBis (einspruchsfristEnde k z) einbringung

/-- Die Einspruchsfrist beträgt vier Wochen: das rechnerische Ende ist 28 Tage nach dem Zustellungstag und hat denselben Wochentag. -/
theorem einspruch248_vier_wochen (z : Tag) : wochenfristEnde z 4 = some (einspruchsfristRechnerisch z) := by
  simp [einspruchsfristRechnerisch, wochenfristEnde]

/-- Brücke zu `Mahnverfahren245`: Das Ende der Einspruchsfrist ist dasselbe (`Mahnverfahren245.einspruchFristEnde`), und der Einspruch ist
    genau dann rechtzeitig (`besteht`), wenn `Mahnverfahren245.einspruchRechtzeitig` ihn rechtzeitig nennt; verspätet (`ausgeschlossen`) genau
    dann, wenn er nach der Zustellung und nach dem Fristende eingebracht wird. -/
theorem einspruchsfrist_wie_mahnverfahren245 (k : Fristkalender) (z t : Tag) (v : Bool) :
    einspruchsfristEnde k z = Mahnverfahren245.einspruchFristEnde k z ∧
    (einspruchRechtzeitig k (some z) t v = .besteht ↔ Mahnverfahren245.einspruchRechtzeitig k z t = true) ∧
    (einspruchRechtzeitig k (some z) t v = .ausgeschlossen ↔
      (z ≤ t ∧ Mahnverfahren245.einspruchRechtzeitig k z t = false)) := by
  refine ⟨rfl, ?_, ?_⟩
  · unfold einspruchRechtzeitig rechtzeitigBis einspruchsfristEnde Mahnverfahren245.einspruchRechtzeitig
    by_cases h1 : t < z <;> by_cases h2 : t ≤ Mahnverfahren245.einspruchFristEnde k z <;> simp [h1, h2] <;> exact Nat.not_lt.mp h1
  · unfold einspruchRechtzeitig rechtzeitigBis einspruchsfristEnde Mahnverfahren245.einspruchRechtzeitig
    by_cases h1 : t < z <;> by_cases h2 : t ≤ Mahnverfahren245.einspruchFristEnde k z <;> simp [h1, h2] <;> exact Nat.not_lt.mp h1

/-- Zustellung am Dienstag, 1. September 2026: Ende Dienstag, 29. September (rechtzeitig); am Samstag, 31. Oktober 2026: das rechnerische Ende
    ist Samstag, 28. November, es rückt auf Montag, den 30. November. -/
theorem einspruch248_beispiele :
    einspruchRechtzeitig kalender2026 (some (tagNr 2026 9 1)) (tagNr 2026 9 29) false = .besteht ∧
    einspruchRechtzeitig kalender2026 (some (tagNr 2026 9 1)) (tagNr 2026 9 30) false = .ausgeschlossen ∧
    einspruchRechtzeitig kalender2026 (some (tagNr 2026 10 31)) (tagNr 2026 11 30) false = .besteht ∧
    einspruchRechtzeitig kalender2026 (some (tagNr 2026 10 31)) (tagNr 2026 12 1) false = .ausgeschlossen ∧
    einspruchRechtzeitig kalender2026 none (tagNr 2026 9 29) false = .nichtGeregelt ∧
    einspruchRechtzeitig kalender2026 (some (tagNr 2026 9 1)) (tagNr 2026 8 31) false = .nichtGeregelt ∧
    einspruchRechtzeitig kalender2026 (some (tagNr 2026 9 1)) (tagNr 2026 9 1) false = .besteht := by
  decide

/-- Die Frist kann nicht verlängert werden: Ob eine Verlängerung gewährt wurde, ändert die Rechtzeitigkeit nicht. -/
theorem einspruch248_verlaengerung_unerheblich (k : Fristkalender) (z : Option Tag) (t : Tag) (v v' : Bool) :
    einspruchRechtzeitig k z t v = einspruchRechtzeitig k z t v' := rfl

/-! ## § 464: Berufungsfrist -/

/-- Das Ende der Berufungsfrist, die am Tag `zustellung` begonnen hat: vier Wochen, Hemmung der Notfrist im Berufungsverfahren nach § 222
    (außer gegen Versäumungs- und Anerkenntnisurteile und in den Verfahren des § 222 Abs 2 Satz 2, beides in der Lage `l`), danach Verschiebung
    nach § 126 Abs 2 (`Fristberechnung125.notfristEndeTag`).
    * @key p464/abs1 -/
def berufungsfristEnde464 (k : Fristkalender) (l : Notfristlage) (zustellung : Tag) : Tag :=
  notfristEndeTag k .berufung l zustellung 28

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
    einen rechtzeitigen Antrag noch nicht entschieden, steht der Beginn nicht fest (`none`).
    * @key p464/abs2
    * @key p464/abs3/satz1
    * @key p464/abs3/satz2 -/
def berufungsfristBeginn464 (k : Fristkalender) (l : Notfristlage) (zustellungDerAusfertigung : Option Tag)
    (a : Antrag464) (bescheidDurchGericht : Bool) : Option Tag :=
  match zustellungDerAusfertigung with
  | none => none
  | some z =>
    let frist := berufungsfristEnde464 k l z
    match a with
    | .keiner => some z
    | .gestelltUnentschieden t => if frist < t then some z else none
    | .gestelltBeigegeben t bescheid anwalt =>
        if frist < t then some z
        else if bescheidDurchGericht then some (max bescheid anwalt) else none
    | .gestelltAbgewiesen t rk => if frist < t then some z else some rk

/-- Das Ende der Berufungsfrist nach dem Beginn des Abs 2 und 3; `none`, solange der Beginn nicht feststeht.
    * @key p464/abs1
    * @key p464/abs3/satz1 -/
def berufungsfristEndeNachAntrag464 (k : Fristkalender) (l : Notfristlage) (zustellungDerAusfertigung : Option Tag)
    (a : Antrag464) (bescheidDurchGericht : Bool) : Option Tag :=
  (berufungsfristBeginn464 k l zustellungDerAusfertigung a bescheidDurchGericht).map
    fun b => berufungsfristEnde464 k l b

/-- Ist die Berufung, die am Tag `einbringung` eingebracht wird, rechtzeitig? Die Frist kann nicht verlängert werden (`_verlaengerungGewaehrt`
    ändert nichts, Satz `berufung464_verlaengerung_unerheblich`). Ist die Ausfertigung noch nicht zugestellt, hat die Frist nicht begonnen: bei
    einem gewöhnlichen Urteil ‚nicht geregelt‘, bei einem Urteil nach § 416 Abs 3 `offen` (siehe Spannungen). Steht der Beginn wegen eines
    unentschiedenen Antrags nicht fest, `besteht` die Rechtzeitigkeit bis zum Ende der unverschobenen Frist, danach `offen`.
    * @key p464/abs1
    * @key p464/abs2
    * @key p464/abs3/satz1
    * @key p464/abs3/satz2 -/
def berufungRechtzeitig464 (k : Fristkalender) (l : Notfristlage) (urteil : Urteilsart)
    (zustellungDerAusfertigung : Option Tag) (a : Antrag464) (bescheidDurchGericht : Bool) (einbringung : Tag)
    (_verlaengerungGewaehrt : Bool) : Ausgang :=
  match zustellungDerAusfertigung with
  | none => match urteil with | .gewoehnlich => .nichtGeregelt | .nachAbs3 => .offen
  | some z =>
    if einbringung < z then .nichtGeregelt
    else match berufungsfristEndeNachAntrag464 k l (some z) a bescheidDurchGericht with
      | some e => rechtzeitigBis e einbringung
      | none => if einbringung ≤ berufungsfristEnde464 k l z then .besteht else .offen

/-- Die Berufungsfrist kann nicht verlängert werden: Eine gewährte Verlängerung ändert die Rechtzeitigkeit nicht. -/
theorem berufung464_verlaengerung_unerheblich (k : Fristkalender) (l : Notfristlage) (u : Urteilsart)
    (z : Option Tag) (a : Antrag464) (b : Bool) (t : Tag) (v v' : Bool) :
    berufungRechtzeitig464 k l u z a b t v = berufungRechtzeitig464 k l u z a b t v' := rfl

/-- Die Lage eines Versäumungs- oder Anerkenntnisurteils in einem sonst gewöhnlichen Verfahren (Beispiel, keine Voreinstellung). -/
def lageVersaeumnisurteil : Notfristlage := ⟨.sonstige, true⟩

/-- Beispiele: Zustellung am Dienstag, 1. September 2026, Ende Dienstag, 29. September (kein Zeitraum berührt). Zustellung am 1. Juli 2026: die
    Notfrist wird um 34 Tage gehemmt, Ende Dienstag, 1. September; gegen ein Versäumungsurteil Mittwoch, 29. Juli. -/
theorem berufung464_beispiele :
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 9 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 9 30) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 9 1) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 9 2) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 lageVersaeumnisurteil .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 7 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 lageVersaeumnisurteil .gewoehnlich (some (tagNr 2026 7 1)) .keiner true (tagNr 2026 7 30) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich none .keiner true (tagNr 2026 9 1) false = .nichtGeregelt ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .nachAbs3 none .keiner true (tagNr 2026 9 1) false = .offen := by
  decide

/-- Die Hemmung nach § 222 wirkt nur bei einem Urteil, das kein Versäumungs- oder Anerkenntnisurteil ist: Dieselbe Zustellung am 1. Juli 2026
    ergibt ein um 34 Tage späteres Ende (1. September gegen 29. Juli). Das Ende ist dasselbe wie das von `Fristberechnung125.notfristEndeImVerfahren`
    (Satz `berufungsfrist_wie_notfristEndeImVerfahren`). -/
theorem berufung464_hemmung_nur_bei_normalem_urteil :
    berufungsfristEnde464 kalender2026 .gewoehnlich (tagNr 2026 7 1) = tagNr 2026 9 1 ∧
    berufungsfristEnde464 kalender2026 lageVersaeumnisurteil (tagNr 2026 7 1) = tagNr 2026 7 29 := by
  decide

/-- Brücke zu `Fristberechnung125`: Das Ende der Berufungsfrist ist das Ende, das `notfristEndeImVerfahren` für das Berufungsverfahren liefert. -/
theorem berufungsfrist_wie_notfristEndeImVerfahren (k : Fristkalender) (l : Notfristlage) (z : Tag) :
    notfristEndeImVerfahren k .berufung l.art l.gegenVersaeumnisOderAnerkenntnisurteil z 28 = .am (berufungsfristEnde464 k l z) :=
  notfristEndeTag_wie_im_verfahren k .berufung l z 28

/-- Verfahrenshilfe: Zustellung am 1. September 2026 (Ende 29. September). Ein Antrag am 10. September, Beigebung durch Bescheid am 20. September
    und Zustellung der Ausfertigung an den Rechtsanwalt am 22. September: Beginn am 22. September, Ende 20. Oktober. Abweisung, rechtskräftig am
    25. September: Beginn am 25. September. Ein Antrag am 30. September (verspätet) ändert nichts; ein unentschiedener Antrag am 10. September lässt
    den Beginn offen. Ist der Bescheid nicht durch das Gericht zugestellt, steht der Beginn nicht fest. -/
theorem beginn464_beispiele :
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true = some (tagNr 2026 9 22) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) true = some (tagNr 2026 9 25) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltAbgewiesen (tagNr 2026 9 30) (tagNr 2026 10 25)) true = some (tagNr 2026 9 1) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltUnentschieden (tagNr 2026 9 10)) true = none ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false = none ∧
    berufungsfristEndeNachAntrag464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true = some (tagNr 2026 10 20) := by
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
def berufungsfristBeginnNachNeuerlichemAntrag (k : Fristkalender) (l : Notfristlage) (z : Option Tag)
    (erster : Antrag464) (bescheidDurchGericht : Bool) (neuerAntragAm : Tag) : Option Tag :=
  match weitererAblaufUnberuehrt464 erster neuerAntragAm with
  | .besteht => berufungsfristBeginn464 k l z erster bescheidDurchGericht
  | _ => none

theorem neuerlicherAntrag464_beispiele :
    weitererAblaufUnberuehrt464 (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) (tagNr 2026 9 26) = .besteht ∧
    weitererAblaufUnberuehrt464 (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) (tagNr 2026 9 25) = .nichtGeregelt ∧
    weitererAblaufUnberuehrt464 (.gestelltUnentschieden (tagNr 2026 9 10)) (tagNr 2026 9 26) = .nichtGeregelt ∧
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltAbgewiesen (tagNr 2026 9 10) (tagNr 2026 9 25)) true (tagNr 2026 9 26) = some (tagNr 2026 9 25) := by
  decide

/-- Bei Anwendbarkeit von § 73 Abs 3 ändert der Zeitpunkt des neuerlichen Antrags den Beginn der Frist nicht. -/
theorem neuerlicher_antrag_aendert_beginn_nicht (k : Fristkalender) (l : Notfristlage) (z : Option Tag)
    (t rk : Tag) (b : Bool) (n n' : Tag) (h : rk < n) (h' : rk < n') :
    berufungsfristBeginnNachNeuerlichemAntrag k l z (.gestelltAbgewiesen t rk) b n =
      berufungsfristBeginnNachNeuerlichemAntrag k l z (.gestelltAbgewiesen t rk) b n' := by
  simp [berufungsfristBeginnNachNeuerlichemAntrag, weitererAblaufUnberuehrt464, h, h']

/-- Grenzen und Zweige: Einbringung am Zustellungstag ist rechtzeitig; ein verspäteter Antrag ändert den Beginn nicht; die Hemmung nach § 222
    entscheidet, ob ein Antrag rechtzeitig war (Zustellung 1. Juli 2026: mit Hemmung bis 1. September, gegen ein Versäumungsurteil bis
    29. Juli). -/
theorem berufung464_zweige :
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 9 1) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1)) .keiner true (tagNr 2026 8 31) false =
      .nichtGeregelt ∧
    -- unentschiedener Antrag: bis zum unverschobenen Ende besteht die Rechtzeitigkeit, danach offen
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 10)) true
      (tagNr 2026 9 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 10)) true
      (tagNr 2026 9 30) false = .offen ∧
    berufungRechtzeitig464 kalender2026 lageVersaeumnisurteil .gewoehnlich (some (tagNr 2026 7 1)) (.gestelltUnentschieden (tagNr 2026 7 10)) true
      (tagNr 2026 7 29) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 lageVersaeumnisurteil .gewoehnlich (some (tagNr 2026 7 1)) (.gestelltUnentschieden (tagNr 2026 7 10)) true
      (tagNr 2026 7 30) false = .offen ∧
    -- Beigebung: mit Bescheid des Gerichts neuer Beginn (22. September, Ende 20. Oktober), ohne ihn offen
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true (tagNr 2026 10 20) false = .besteht ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) true (tagNr 2026 10 21) false = .ausgeschlossen ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false (tagNr 2026 10 20) false = .offen ∧
    berufungRechtzeitig464 kalender2026 .gewoehnlich .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false (tagNr 2026 9 29) false = .besteht := by
  decide

theorem beginn464_zweige :
    -- verspäteter Antrag (nach dem Ende der Frist): Beginn bleibt die Zustellung, für jede Art des Antrags
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 30)) true =
      some (tagNr 2026 9 1) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 30) (tagNr 2026 10 5) (tagNr 2026 10 6)) true = some (tagNr 2026 9 1) ∧
    -- Antrag am letzten Tag der Frist (29. September) ist noch rechtzeitig
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltUnentschieden (tagNr 2026 9 29)) true = none ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 29) (tagNr 2026 10 5) (tagNr 2026 10 6)) true = some (tagNr 2026 10 6) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1)) (.gestelltAbgewiesen (tagNr 2026 9 29) (tagNr 2026 10 5)) true =
      some (tagNr 2026 10 5) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich none .keiner true = none ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1)) .keiner true = some (tagNr 2026 9 1) ∧
    -- Hemmung entscheidet, ob der Antrag rechtzeitig war: Zustellung 1. Juli, Antrag 10. August
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true = some (tagNr 2026 8 25) ∧
    berufungsfristBeginn464 kalender2026 lageVersaeumnisurteil (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true = some (tagNr 2026 7 1) ∧
    berufungsfristEndeNachAntrag464 kalender2026 .gewoehnlich (some (tagNr 2026 7 1)) .keiner true = some (tagNr 2026 9 1) ∧
    berufungsfristEndeNachAntrag464 kalender2026 lageVersaeumnisurteil (some (tagNr 2026 7 1)) .keiner true = some (tagNr 2026 7 29) ∧
    berufungsfristEndeNachAntrag464 kalender2026 .gewoehnlich (some (tagNr 2026 9 1))
      (.gestelltBeigegeben (tagNr 2026 9 10) (tagNr 2026 9 20) (tagNr 2026 9 22)) false = none ∧
    -- Fristende auf dem Karfreitag (Zustellung 6. März 2026, rechnerisches Ende Freitag, 3. April = Karfreitag, Ostermontag 6. April): das Ende
    -- rückt auf Dienstag, den 7. April; ein Antrag am 4. April ist rechtzeitig, einer am 8. April verspätet
    berufungsfristEnde464 kalender2026 .gewoehnlich (tagNr 2026 3 6) = tagNr 2026 4 7 ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 3 6)) (.gestelltUnentschieden (tagNr 2026 4 4)) true = none ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 3 6)) (.gestelltAbgewiesen (tagNr 2026 4 7) (tagNr 2026 4 10)) true =
      some (tagNr 2026 4 10) ∧
    berufungsfristBeginn464 kalender2026 .gewoehnlich (some (tagNr 2026 3 6)) (.gestelltAbgewiesen (tagNr 2026 4 8) (tagNr 2026 4 10)) true =
      some (tagNr 2026 3 6) := by
  decide

/-- Das Ende nach einem Antrag folgt dem Beginn, den die Hemmung bestimmt: Antrag am 10. August 2026 (bei Zustellung am 1. Juli noch rechtzeitig,
    die Hemmung verlängert bis 1. September), Abweisung rechtskräftig am 25. August: Beginn am 25. August, Ende 22. September 2026. -/
theorem ende_nach_antrag464_beispiel :
    berufungsfristEndeNachAntrag464 kalender2026 .gewoehnlich (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true = some (tagNr 2026 9 22) := by
  decide

theorem neuerlicherAntrag464_hemmung :
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 lageVersaeumnisurteil (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true (tagNr 2026 8 26) = some (tagNr 2026 7 1) ∧
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .gewoehnlich (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true (tagNr 2026 8 26) = some (tagNr 2026 8 25) ∧
    berufungsfristBeginnNachNeuerlichemAntrag kalender2026 .gewoehnlich (some (tagNr 2026 7 1))
      (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) true (tagNr 2026 8 25) = none := by
  decide

end AustrianLawLean.ZPO.Notfristen464
