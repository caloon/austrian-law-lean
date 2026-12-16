import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Erlassung


/-!
# § 60 (§§ 60, 62 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 60 (`NOR12063050`), § 62 (`NOR40280801`).

Zitate:
* **§ 60 AVG:**
  * § 60: „In der Begründung sind die Ergebnisse des Ermittlungsverfahrens, die bei der Beweiswürdigung maßgebenden Erwägungen und die darauf gestützte Beurteilung der Rechtsfrage klar und übersichtlich zusammenzufassen.“
* **§ 62 AVG:**
  * § 62 Abs 1: „Wenn in den Verwaltungsvorschriften nicht anderes bestimmt ist, können Bescheide sowohl schriftlich als auch mündlich erlassen werden.“
  * § 62 Abs 2: „Der Inhalt und die Verkündung eines mündlichen Bescheides ist, wenn die Verkündung bei einer mündlichen Verhandlung erfolgt, am Schluß der Verhandlungsschrift, in anderen Fällen in einer besonderen Niederschrift zu beurkunden.“
  * § 62 Abs 3: „Eine schriftliche Ausfertigung des mündlich verkündeten Bescheides ist den bei der Verkündung nicht anwesenden und jenen Parteien zuzustellen, die spätestens drei Tage nach der Verkündung eine Ausfertigung verlangen; über dieses Recht ist die Partei bei Verkündung des mündlichen Bescheides zu belehren.“
  * § 62 Abs 4: „Schreib- und Rechenfehler oder diesen gleichzuhaltende, offenbar auf einem Versehen oder offenbar ausschließlich auf technisch mangelhaftem Betrieb einer elektronischen Datenverarbeitungsanlage beruhende Unrichtigkeiten in Bescheiden kann die Behörde jederzeit von Amts wegen berichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, jeweils die ersten 10 Treffer: § 60 (3 Treffer), § 62 (7 Treffer). Nicht abgefragt: VwGH und VfGH (die Rechtssätze des OGH geben die Rechtsprechung des VwGH nur mittelbar wieder). Gelesen und behalten, was zur Modellierung der Begründung und der Erlassung beiträgt; gestrichen wurden RS0049506 (Aufhebung nach § 68 liegt im Ermessen, hier ohne Bezug), RS0049512 (ASVG verweist nicht auf § 62 Abs 1 bis 3, betrifft nur diese Verwaltungsvorschrift), RS0049508 und RS0036962 und RS0037172 (Wirksamkeit gegenüber Gerichten, Beurkundung als Beweis, kein Beitrag über RS0049510 und RS0049514 hinaus).
* § 60, OGH **RS0049505** (`ECLI:AT:OGH0002:1982:RS0049505`, 1Ob53/81; 1Ob272/99b; 1Ob47/05a; 4Ob5/11f; 2011-02-15): »Auch Ermessensbescheide bedürfen der Begründung; die Behörde darf die Ermessensentscheidung nur treffen, wenn eine die besonderen Verhältnisse des Einzelfalles voll berücksichtigende Interessensabwägung Platz gegriffen hat (VwSlgNF 7022 A) und vom Ermessen nur "im Sinne des Gesetzes", also im eingeräumten Ermessensspielraum, Gebrauch machen (Art 130 Abs 2 B - VG).«
* § 60, OGH **RS0016172** (`ECLI:AT:OGH0002:1954:RS0016172`, 1Ob359/54; 1954-07-14): »Ein Bescheid muß gegenüber allen jenen schriftliche oder mündlich kundgemacht werden, die in dem Verfahren Parteistellung haben. Eine Verkündung außerhalb einer Verhandlung ohne Anwesenheit auch nur einer der am Verfahren beteiligten Personen ist keine mündliche Verkündigung. Eine bloß konkludente Erlassung eines Bescheides gibt es nicht.«
* § 62, OGH **RS0049510** (`ECLI:AT:OGH0002:1984:RS0049510`, 4Ob21/84; 5Ob512/86; 1Ob2191/96d; 1996-06-25): »Schriftliche Bescheide sind erst im Zeitpunkt erlassen, ab dem eine rechtswirksame Zustellung vorliegt.«
* § 62, OGH **RS0049514** (`ECLI:AT:OGH0002:1964:RS0049514`, 6Ob162/64; 1964-06-10): »a) Von einer rechtswirksamen Erlassung eines Bescheides kann nicht gesprochen werden, wenn die mündliche Verkündung des Bescheides und dessen Inhalt entgegen der Vorschrift des § 62 Abs 2 AVG 1950 nicht in der Verhandlungsschrift beurkundet worden ist; in einem solchen Fall liegt kein rechtswirksamer Akt vor. b) Auf eine solcherart mündlich erteilte Bewilligung (zB Baubewilligung) kann sich daher niemand berufen. VwGH vom 19.12.1961, Zl 2092/60; Veröff: ÖA 1962,125«
* § 56, OGH **RS0105554** (`ECLI:AT:OGH0002:1996:RS0105554`, 1Ob2191/96d; 1996-06-25): »Jedenfalls bei den von einem monokratischen Organ erlassenen Bescheiden ist nach der Rechtsprechung des Verwaltungsgerichtshofs der Zustellzeitpunkt und nicht das Datum des Bescheids maßgeblich, sodaß auch die zwischen Unterfertigung eines Bescheids und dessen Zustellung eingetretene Änderung der Rechtslage im allgemeinen zu berücksichtigen ist«
* § 56, OGH **RS0105556** (`ECLI:AT:OGH0002:1996:RS0105556`, 1Ob2191/96d; 1996-06-25): »Lediglich im Mehrparteienverfahren gilt der Bescheid bereits mit seiner Zustellung an eine der Verfahrensparteien als erlassen und ist damit auch bei der Prüfung der Zuständigkeit auf diesen Zeitpunkt abzustellen (VwGH 94/02/0424; 94/03/0058).«

Die Rechtssätze stützen `schriftlichErlassen_beispiele` (RS0049510, RS0105556), `muendlichErlassen_beispiele` (RS0049514) und die Begründung von Ermessensbescheiden (RS0049505, siehe Spannungen). RS0105554 und RS0105556 sprechen von der Rechtsprechung des VwGH und von Bescheiden monokratischer Organe; das Modell verallgemeinert nicht auf Kollegialorgane.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 60 verlangt die Zusammenfassung dreier Teile „klar und übersichtlich“; wann das erfüllt ist, sagt der Text nicht. Das Modell macht daraus eine Wertung (`begruendung`), die nur zählt, wenn alle drei Teile enthalten sind.
* § 62 Abs 3 sagt „spätestens drei Tage nach der Verkündung“; die Zählung des Verkündungstags und die Verschiebung eines freien letzten Tags regeln § 32 Abs 1 und § 33 Abs 2 AVG. Das Modell rechnet so (`ausfertigungFristEnde`).
* § 62 Abs 4 nennt keine Frist („jederzeit“) und keinen Antrag; ein Anspruch der Partei auf Berichtigung steht nicht im Text, das Modell prüft nur die Befugnis der Behörde.
* § 62 Abs 3 erwähnt die Belehrung über das Verlangensrecht, aber nicht ihre Folgen, wenn sie fehlt; das Modell sagt dazu nichts.

## Befunde

* **Begründung (`begruendung_beispiele`, `begruendung_fehlt_schlaegt_offen`):** Fehlt einer der drei Teile (Ergebnisse des Ermittlungsverfahrens, Erwägungen der Beweiswürdigung, rechtliche Beurteilung), verstößt die Begründung gegen § 60, auch wenn „klar und übersichtlich“ offen ist.
* **Form (`form_zulaessig_beispiele`):** Ohne abweichende Verwaltungsvorschrift sind beide Formen zulässig; schreibt eine Vorschrift eine Form vor, ist die andere ausgeschlossen.
* **Beurkundung und Wirksamkeit (`muendlichErlassen_beispiele`, `schriftlichErlassen_beispiele`):** Ein mündlich verkündeter Bescheid ist nur mit Beurkundung rechtswirksam erlassen (RS0049514); ein schriftlicher Bescheid ist erlassen, sobald er einer Partei zugestellt wurde (RS0049510, RS0105556), nicht vorher.
* **Ausfertigung (`ausfertigung_grenzen`, `ausfertigung_abwesende_immer`):** Nicht anwesenden Parteien ist stets zuzustellen; anwesenden nur, wenn sie spätestens drei Tage nach der Verkündung verlangen; am dritten Tag genügt, am vierten nicht (Grenzfall beidseitig, auch bei Verschiebung über freie Tage).
* **Berichtigung (`berichtigbar_beispiele`, `berichtigbar_monoton`):** Schreib- und Rechenfehler sind immer berichtigbar; gleichgestellte Versehen nur bei Offenkundigkeit; inhaltliche Fehler fallen nicht unter Abs 4.

**Annahmen:**
* Fristen laufen in ganzen Tagen (`AVG.Fristen`); die Verlangensfrist nach § 62 Abs 3 ist eine Frist für ein Anbringen (§ 33 Abs 2 AVG), der Verkündungstag zählt nicht mit (§ 32 Abs 1).
* Ob eine Verwaltungsvorschrift eine Form vorschreibt, bringt der Aufrufer als Tatsache mit (`Option Form`).
* Ob ein Teil der Begründung „enthalten“ ist, ist eine Tatsache des Aufrufers; nur die Güte („klar und übersichtlich“) ist eine Wertung.

## Nicht modelliert

* Inhalt und Umfang der Begründung im Einzelnen, die Begründungspflicht selbst (§ 58 Abs 2, siehe `AVG.Bescheid`), die Anforderungen an Beweiswürdigung und Rechtsbeurteilung, die Belehrung nach § 62 Abs 3 (Inhalt, Zeitpunkt und Folgen des Fehlens), die Zustellung der Ausfertigung (Zustellgesetz), die Berichtigung in Verfahren mit Rechtsmittelfrist (Wirkung auf den Fristlauf), die Form und Wirkung eines Berichtigungsbescheids.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 62 AVG (Begründung, mündliche Verkündung, Ausfertigung, Berichtigung) | `begruendung_fehlt_schlaegt_offen`, `begruendung_beispiele`, `begruendung_monoton`

namespace AustrianLawLean.AVG.BegruendungVerkuendung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AVG.Erlassung (Pruefung)

/-! ## § 60 AVG: Begründung -/

/-- Welche der drei in § 60 genannten Teile die Begründung enthält (Tatsachen), dazu die Wertung „klar und übersichtlich“. -/
structure Begruendung where
  /-- Die Ergebnisse des Ermittlungsverfahrens sind zusammengefasst. -/
  ergebnisse : Bool
  /-- Die bei der Beweiswürdigung maßgebenden Erwägungen sind zusammengefasst. -/
  beweiswuerdigung : Bool
  /-- Die darauf gestützte Beurteilung der Rechtsfrage ist zusammengefasst. -/
  rechtsfrage : Bool
  /-- Die Zusammenfassung ist klar und übersichtlich (Wertung). -/
  klarUebersichtlich : Wertung
  deriving DecidableEq, Repr

/-- § 60 AVG: In der Begründung sind die Ergebnisse des Ermittlungsverfahrens, die bei der Beweiswürdigung maßgebenden Erwägungen und die
    darauf gestützte Beurteilung der Rechtsfrage klar und übersichtlich zusammenzufassen. Fehlt ein Teil, verstößt die Begründung; sonst
    entscheidet die Wertung.
    @key p60/t1 -/
def begruendung (b : Begruendung) : Pruefung :=
  if !(b.ergebnisse && b.beweiswuerdigung && b.rechtsfrage) then .verstoesst
  else match b.klarUebersichtlich with
    | .ja => .entspricht
    | .nein => .verstoesst
    | .offen => .offen

/-- **Satz (feststehend schlägt offen):** Fehlt ein Teil, ist das Ergebnis `verstoesst`, auch wenn die Wertung offen ist. -/
theorem begruendung_fehlt_schlaegt_offen (e w r : Bool) (h : (e && w && r) = false) :
    begruendung ⟨e, w, r, .offen⟩ = .verstoesst := by
  simp [begruendung, h]

/-- **Satz (Beispiele, alle Ausgänge):** Vollständig und klar entspricht; vollständig und unklar verstößt; vollständig und offen bleibt offen;
    ein fehlender Teil verstößt auch bei klarer Darstellung der übrigen. -/
theorem begruendung_beispiele :
    begruendung ⟨true, true, true, .ja⟩ = .entspricht ∧ begruendung ⟨true, true, true, .nein⟩ = .verstoesst ∧
    begruendung ⟨true, true, true, .offen⟩ = .offen ∧ begruendung ⟨true, false, true, .ja⟩ = .verstoesst := by
  decide

/-- **Satz (Monotonie):** Entscheidet man „klar und übersichtlich“, verfeinert sich die Prüfung. -/
theorem begruendung_monoton (e w r : Bool) :
    Monoton (fun v : Wertung => begruendung ⟨e, w, r, v⟩) := by
  letI : Verfeinerbar Pruefung := Verfeinerbar.flach Pruefung.offen
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show begruendung ⟨e, w, r, a⟩ = .offen ∨ begruendung ⟨e, w, r, a⟩ = begruendung ⟨e, w, r, a'⟩
  rcases h' with rfl | rfl
  · cases e <;> cases w <;> cases r <;> cases a' <;> simp [begruendung]
  · exact Or.inr rfl

/-! ## § 62 AVG: Erlassung, Verkündung, Berichtigung -/

/-- Die Form eines Bescheids. -/
inductive Form where
  /-- Schriftlich. -/
  | schriftlich
  /-- Mündlich. -/
  | muendlich
  deriving DecidableEq, Repr

/-- § 62 Abs 1 AVG: Wenn in den Verwaltungsvorschriften nicht anderes bestimmt ist, können Bescheide sowohl schriftlich als auch mündlich
    erlassen werden. `vorgeschrieben`: die Form, die eine Verwaltungsvorschrift vorschreibt (`none`: keine Vorschrift).
    @key p62/abs1 -/
def formZulaessig (vorgeschrieben : Option Form) (f : Form) : Bool :=
  match vorgeschrieben with
  | none => true
  | some g => decide (f = g)

/-- **Satz (Beispiele, beidseitig):** Ohne Vorschrift sind beide Formen zulässig; mit Schriftform ist die mündliche Form ausgeschlossen und
    umgekehrt. -/
theorem form_zulaessig_beispiele :
    formZulaessig none .schriftlich = true ∧ formZulaessig none .muendlich = true ∧
    formZulaessig (some .schriftlich) .schriftlich = true ∧ formZulaessig (some .schriftlich) .muendlich = false ∧
    formZulaessig (some .muendlich) .schriftlich = false := by
  decide

/-- Wo ein mündlich verkündeter Bescheid zu beurkunden ist. -/
inductive Beurkundung where
  /-- Am Schluss der Verhandlungsschrift. -/
  | schlussVerhandlungsschrift
  /-- In einer besonderen Niederschrift. -/
  | besondereNiederschrift
  deriving DecidableEq, Repr

/-- § 62 Abs 2 AVG: Inhalt und Verkündung eines mündlichen Bescheides sind, wenn die Verkündung bei einer mündlichen Verhandlung erfolgt, am Schluss
    der Verhandlungsschrift, in anderen Fällen in einer besonderen Niederschrift zu beurkunden.
    @key p62/abs2 -/
def beurkundung (beiVerhandlung : Bool) : Beurkundung :=
  if beiVerhandlung then .schlussVerhandlungsschrift else .besondereNiederschrift

/-- Rechtsprechung RS0049514 (zu § 62 Abs 2): Von einer rechtswirksamen Erlassung kann nicht gesprochen werden, wenn die mündliche
    Verkündung und ihr Inhalt nicht beurkundet worden sind. Ein mündlicher Bescheid ist hier erlassen, wenn er verkündet und beurkundet ist. -/
def muendlichErlassen (verkuendet beurkundet : Bool) : Bool := verkuendet && beurkundet

/-- **Satz (RS0049514, beidseitig):** Verkündet und beurkundet ist erlassen; ohne Beurkundung oder ohne Verkündung nicht; die Beurkundungsform
    hängt nur davon ab, ob die Verkündung bei einer Verhandlung erfolgt. -/
theorem muendlichErlassen_beispiele :
    muendlichErlassen true true = true ∧ muendlichErlassen true false = false ∧ muendlichErlassen false true = false ∧
    beurkundung true = .schlussVerhandlungsschrift ∧ beurkundung false = .besondereNiederschrift := by
  decide

/-- Rechtsprechung RS0049510 und RS0105556: Ein schriftlicher Bescheid ist erst mit einer rechtswirksamen Zustellung erlassen; im
    Mehrparteienverfahren genügt die Zustellung an eine der Parteien (`zugestellt`: je Partei, ob ihr rechtswirksam zugestellt wurde). -/
def schriftlichErlassen (zugestellt : List Bool) : Bool := zugestellt.any id

/-- **Satz (RS0049510, RS0105556, beidseitig):** Ohne rechtswirksame Zustellung keine Erlassung; die Zustellung an eine von mehreren Parteien
    genügt. -/
theorem schriftlichErlassen_beispiele :
    schriftlichErlassen [false, false] = false ∧ schriftlichErlassen [] = false ∧ schriftlichErlassen [false, true] = true ∧
    schriftlichErlassen [true] = true := by
  decide

/-- § 62 Abs 3 AVG: Ende der Frist von drei Tagen nach der Verkündung, innerhalb der eine anwesende Partei die Ausfertigung verlangen kann
    (§ 32 Abs 1, § 33 Abs 2 AVG). -/
def ausfertigungFristEnde (k : Kalender) (verkuendung : Tag) : Tag := fristEndeTage k verkuendung 3

/-- § 62 Abs 3 AVG: Eine schriftliche Ausfertigung des mündlich verkündeten Bescheides ist den bei der Verkündung nicht anwesenden und jenen
    Parteien zuzustellen, die spätestens drei Tage nach der Verkündung eine Ausfertigung verlangen. `verlangt`: Tag des Verlangens
    (`none`: nicht verlangt). Geschuldet heißt: Abs 3 verpflichtet zur Zustellung; für anwesende Parteien ohne rechtzeitiges Verlangen
    schreibt er sie nicht vor, verbietet sie aber auch nicht.
    @key p62/abs3 -/
def ausfertigungGeschuldet (k : Kalender) (verkuendung : Tag) (anwesend : Bool) (verlangt : Option Tag) : Bool :=
  !anwesend || (match verlangt with
    | some t => decide (t ≤ ausfertigungFristEnde k verkuendung)
    | none => false)

/-- **Satz (Abwesende immer):** Einer nicht anwesenden Partei ist stets zuzustellen, gleichgültig, ob und wann sie verlangt. -/
theorem ausfertigung_abwesende_immer (k : Kalender) (v : Tag) (l : Option Tag) :
    ausfertigungGeschuldet k v false l = true := rfl

/-- **Satz (Grenzfälle, beidseitig):** Verkündung Montag, 7. 12. 2026: Ende Donnerstag, 10. 12. 2026; am Endtag genügt das Verlangen, einen Tag
    später nicht; ohne Verlangen ist einer anwesenden Partei nicht zuzustellen. Verkündung Mittwoch, 23. 12. 2026: Der dritte Tag, Samstag, 26. 12.
    ist frei, das Ende verschiebt sich auf Montag, den 28. 12. 2026 (Verlangen am 28. 12. rechtzeitig, am 29. 12. nicht). -/
theorem ausfertigung_grenzen :
    ausfertigungFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 10 ∧
    ausfertigungGeschuldet kalender2026 (tagNr 2026 12 7) true (some (tagNr 2026 12 10)) = true ∧
    ausfertigungGeschuldet kalender2026 (tagNr 2026 12 7) true (some (tagNr 2026 12 11)) = false ∧
    ausfertigungGeschuldet kalender2026 (tagNr 2026 12 7) true none = false ∧
    ausfertigungFristEnde kalender2026 (tagNr 2026 12 23) = tagNr 2026 12 28 ∧
    ausfertigungGeschuldet kalender2026 (tagNr 2026 12 23) true (some (tagNr 2026 12 28)) = true ∧
    ausfertigungGeschuldet kalender2026 (tagNr 2026 12 23) true (some (tagNr 2026 12 29)) = false := by
  decide +kernel

/-- Die Art des Fehlers im Bescheid (für § 62 Abs 4). -/
inductive Fehler where
  /-- Ein Schreibfehler. -/
  | schreibfehler
  /-- Ein Rechenfehler. -/
  | rechenfehler
  /-- Eine diesen gleichzuhaltende Unrichtigkeit, die offenbar auf einem Versehen beruht. -/
  | versehen
  /-- Eine diesen gleichzuhaltende Unrichtigkeit, die offenbar ausschließlich auf technisch mangelhaftem Betrieb einer elektronischen
      Datenverarbeitungsanlage beruht. -/
  | technisch
  /-- Jede andere Unrichtigkeit (etwa ein inhaltlicher Fehler). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 62 Abs 4 AVG: Schreib- und Rechenfehler oder diesen gleichzuhaltende, offenbar auf einem Versehen oder offenbar ausschließlich auf
    technisch mangelhaftem Betrieb einer elektronischen Datenverarbeitungsanlage beruhende Unrichtigkeiten in Bescheiden kann die Behörde
    jederzeit von Amts wegen berichtigen. Das Modell hat daher keinen Zeitparameter. `offenbar`: die Unrichtigkeit beruht offenbar auf dem Versehen
    oder dem technischen Mangel (Wertung). `ja`: Berichtigungsbefugnis; `nein`: Abs 4 deckt die Berichtigung nicht.
    @key p62/abs4 -/
def berichtigbar (f : Fehler) (offenbar : Wertung) : Wertung :=
  match f with
  | .schreibfehler => .ja
  | .rechenfehler => .ja
  | .versehen => offenbar
  | .technisch => offenbar
  | .sonstiger => .nein

/-- **Satz (Beispiele, alle Ausgänge):** Schreib- und Rechenfehler stets, gleichgestellte Unrichtigkeiten nach der Wertung, sonstige nie. -/
theorem berichtigbar_beispiele :
    berichtigbar .schreibfehler .offen = .ja ∧ berichtigbar .rechenfehler .nein = .ja ∧ berichtigbar .versehen .ja = .ja ∧
    berichtigbar .technisch .nein = .nein ∧ berichtigbar .versehen .offen = .offen ∧ berichtigbar .sonstiger .ja = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Offenkundigkeit, verfeinert sich das Ergebnis. -/
theorem berichtigbar_monoton (f : Fehler) {a a' : Wertung} (h : Wertung.Verfeinert a a') :
    Wertung.Verfeinert (berichtigbar f a) (berichtigbar f a') := by
  cases f <;> simp [berichtigbar, h, Wertung.verfeinert_refl]

/-- **Satz (Grenzfälle, beidseitig):** Verkündung Montag, 7. 12. 2026: Das Ende der Dreitagesfrist ist Donnerstag, 10. 12. 2026. -/
theorem ausfertigungFristEnde_beispiel :
    ausfertigungFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 10 := by
  decide +kernel

end AustrianLawLean.AVG.BegruendungVerkuendung
