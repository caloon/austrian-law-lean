import AustrianLawLean.Grundlagen.Wertung

/-!
# Krankenversicherung der Leistungsbezieher: Zuständigkeit (§ 28 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, KBGG (Gesetzesnummer `20001474`): § 28 (`NOR40210509`).

Zitate:
* **§ 28 KBGG:**
  * § 28 Abs 1 Satz 1: „Die Bezieher von Kinderbetreuungsgeld sind in der gesetzlichen Krankenversicherung teilversichert, sofern nicht eine Leistungszugehörigkeit zu einer Krankenfürsorgeeinrichtung im Sinne des § 2 Abs. 1 Z 2 B-KUVG besteht.“
  * § 28 Abs 1 Satz 2: „Zur Durchführung der Krankenversicherung sind in folgender Reihenfolge zuständig:“
  * § 28 Abs 1 Z 1: „jener Krankenversicherungsträger, der dem Kinderbetreuungsgeldbezieher Wochengeld oder Betriebshilfe leistet oder geleistet hat;“
  * § 28 Abs 1 Z 2: „jener Krankenversicherungsträger, bei dem der Kinderbetreuungsgeldbezieher versichert ist oder zuletzt versichert war;“
  * § 28 Abs 1 Z 3: „sonst die Österreichische Gesundheitskasse.“
  * § 28 Abs 1 Schlussteil: „Als versichert im Sinne der Z 2 gelten auch Angehörige, für die Anspruch auf Leistungen der Krankenversicherung besteht oder bestanden hat oder die selbst anspruchsberechtigt sind oder selbst anspruchsberechtigt waren.“
  * § 28 Abs 2: „Unterliegt ein Kinderbetreuungsgeldbezieher der Krankenversicherung nach zwei oder mehreren Bundesgesetzen, so ist jener Krankenversicherungsträger zuständig, bei dem der Antrag auf Kinderbetreuungsgeld gestellt wird.“
  * § 28 Abs 3: „Ist die Zuständigkeit eines Krankenversicherungsträgers begründet, dann besteht sie so lange, als Kinderbetreuungsgeld bezogen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text: § 28 (0 Treffer; das heißt nur, dass unter der Norm KBGG § 28 nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH. Das Modell stützt sich auf den Wortlaut.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 28 Abs 1 Satz 1 schließt die Teilversicherung bei Leistungszugehörigkeit zu einer Krankenfürsorgeeinrichtung aus; welche Versicherung dann an die Stelle tritt und wer sie durchführt, sagt § 28 nicht. Das Modell gibt in diesem Fall nur den Ausgang „ausgenommen“ aus und ordnet keinen Träger zu.
* § 28 Abs 3 sagt, die Zuständigkeit bestehe, „so lange, als Kinderbetreuungsgeld bezogen wird“. Was nach dem Ende des Bezugs gilt (etwa bei einem späteren Bezug für ein weiteres Kind), regelt die Bestimmung nicht; das Modell gibt dann keinen Träger vor.
* § 28 Abs 1 Z 1 verlangt, dass der Träger „Wochengeld oder Betriebshilfe leistet oder geleistet hat“. Was gilt, wenn mehrere Träger in Frage kommen, sagt der Text nicht; die Eingabe nennt genau einen Träger je Ziffer.

## Befunde

* **Teilversicherung (§ 28 Abs 1 Satz 1; versicherung_beispiele):** Wer Kinderbetreuungsgeld bezieht, ist teilversichert, außer bei Leistungszugehörigkeit zu einer Krankenfürsorgeeinrichtung.
* **Reihenfolge der Träger (§ 28 Abs 1, 2; reihenfolge_beispiele, abs2_antragstraeger, versichert_z2_grenzen):** Z 1 vor Z 2 vor Österreichischer Gesundheitskasse; bei Versicherung nach mehreren Bundesgesetzen entscheidet der Träger, bei dem der Antrag gestellt wird.
* **Beständigkeit (§ 28 Abs 3; abs3_beispiele):** Einmal begründet, bleibt die Zuständigkeit, solange der Bezug läuft.

**Annahmen:** (1) Die Träger sind als Nummern oder als Österreichische Gesundheitskasse angegeben; welche Einrichtung hinter einer Nummer steht, ist Eingabe. (2) Die Tatsachen (wer Wochengeld leistete, wo versichert) sind Eingaben und werden nicht geprüft. (3) Die Reihenfolge gilt ohne Rücksicht auf die Teilversicherung nach Satz 1; ihr Zusammenspiel mit der Ausnahme für Krankenfürsorgeeinrichtungen ist nicht modelliert.

## Mutationstest

`python3 tools/mutiere.py` (16 Mutanten, 14 übersetzbar, 14 getötet, 0 überlebt, 2 nicht übersetzbar). Keine Überlebenden. Satz ohne brechenden Mutanten: `reihenfolge_beispiele`; `traegerNachReihenfolge` hat keinen übersetzbaren Mutanten (Fallunterscheidung über Konstruktoren). Definitionen ohne Killer: keine.

## Nicht modelliert

* Welche Träger es gibt und wofür sie zuständig sind, der Inhalt der Teilversicherung (Leistungen) und die Versicherung nach den anderen Bundesgesetzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 KBGG | `versichert_z2_grenzen`, `reihenfolge_beispiele`, `abs2_antragstraeger`

namespace AustrianLawLean.KBGG.KrankenversicherungZustaendigkeit

/-- Der Träger, der die Krankenversicherung des Beziehers durchführt: ein bestimmter Krankenversicherungsträger (Nummer als
    Eingabe) oder die Österreichische Gesundheitskasse (§ 28 Abs 1 Z 3). -/
inductive Traeger where
  | krankenversicherungstraeger (nr : Nat)
  | oesterreichischeGesundheitskasse
  deriving DecidableEq, Repr

/-- Ergebnis zu § 28 Abs 1 Satz 1: teilversichert oder nicht nach dieser Bestimmung. -/
inductive Versicherung where
  /-- Der Bezieher ist in der gesetzlichen Krankenversicherung teilversichert. -/
  | teilversichert
  /-- Wegen der Leistungszugehörigkeit zu einer Krankenfürsorgeeinrichtung (§ 2 Abs 1 Z 2 B-KUVG) gilt die Teilversicherung nicht. -/
  | ausgenommenKrankenfuersorge
  deriving DecidableEq, Repr

/-- § 28 Abs 1 Satz 1 KBGG: Die Bezieher von Kinderbetreuungsgeld sind in der gesetzlichen Krankenversicherung teilversichert, sofern
    nicht eine Leistungszugehörigkeit zu einer Krankenfürsorgeeinrichtung im Sinne des § 2 Abs 1 Z 2 B-KUVG besteht.
    @key p28/abs1/satz1 -/
def versicherung (krankenfuersorgeeinrichtung : Bool) : Versicherung :=
  if krankenfuersorgeeinrichtung then .ausgenommenKrankenfuersorge else .teilversichert

/-- Befund: Beide Ausgänge der Ausnahme. -/
theorem versicherung_beispiele :
    versicherung false = .teilversichert ∧ versicherung true = .ausgenommenKrankenfuersorge := by decide

/-- § 28 Abs 1 Schlussteil KBGG: Als versichert im Sinne der Z 2 gelten auch Angehörige, für die Anspruch auf Leistungen der
    Krankenversicherung besteht oder bestanden hat, oder die selbst anspruchsberechtigt sind oder waren. Die drei Umstände stehen
    als Eingaben; `selbstVersichert` ist die Versicherung des Beziehers selbst (jetzt oder früher).
    @key p28/abs1/s1 -/
def versichertImSinneZ2 (selbstVersichert angehoerigenanspruch selbstAnspruchsberechtigt : Bool) : Bool :=
  selbstVersichert || angehoerigenanspruch || selbstAnspruchsberechtigt

/-- Befund: Jeder der drei Umstände genügt; ohne alle drei gilt der Bezieher nicht als versichert im Sinne der Z 2. -/
theorem versichert_z2_grenzen :
    versichertImSinneZ2 true false false = true ∧ versichertImSinneZ2 false true false = true ∧
    versichertImSinneZ2 false false true = true ∧ versichertImSinneZ2 false false false = false := by decide

/-- Die Tatsachen für die Reihenfolge in Abs 1 Satz 2 (Pflichtfelder). Die Träger sind als Nummer angegeben. -/
structure Tatsachen where
  /-- Z 1: Träger, der Wochengeld oder Betriebshilfe leistet oder geleistet hat. -/
  wochengeldOderBetriebshilfe : Option Nat
  /-- Z 2: Träger, bei dem der Bezieher versichert ist oder zuletzt versichert war (einschließlich der Fälle des Schlussteils). -/
  versichertBei : Option Nat
  deriving DecidableEq, Repr

/-- § 28 Abs 1 Satz 2 und Z 1 bis 3 KBGG: Zuständig ist in dieser Reihenfolge der Träger, der Wochengeld oder Betriebshilfe leistet oder
    geleistet hat (Z 1), der, bei dem der Bezieher versichert ist oder zuletzt war (Z 2), sonst die Österreichische Gesundheitskasse (Z 3).
    @key p28/abs1/satz2
    @key p28/abs1/z1
    @key p28/abs1/z2
    @key p28/abs1/z3 -/
def traegerNachReihenfolge (t : Tatsachen) : Traeger :=
  match t.wochengeldOderBetriebshilfe with
  | some n => .krankenversicherungstraeger n
  | none =>
    match t.versichertBei with
    | some n => .krankenversicherungstraeger n
    | none => .oesterreichischeGesundheitskasse

/-- Befund: Z 1 geht vor Z 2, Z 2 vor Z 3. -/
theorem reihenfolge_beispiele :
    traegerNachReihenfolge ⟨some 1, some 2⟩ = .krankenversicherungstraeger 1 ∧
    traegerNachReihenfolge ⟨none, some 2⟩ = .krankenversicherungstraeger 2 ∧
    traegerNachReihenfolge ⟨none, none⟩ = .oesterreichischeGesundheitskasse ∧
    traegerNachReihenfolge ⟨some 1, none⟩ = .krankenversicherungstraeger 1 := by decide

/-- § 28 Abs 2 KBGG: Unterliegt der Bezieher der Krankenversicherung nach zwei oder mehreren Bundesgesetzen, ist der Träger zuständig,
    bei dem der Antrag auf Kinderbetreuungsgeld gestellt wird; sonst gilt die Reihenfolge des Abs 1.
    @key p28/abs2 -/
def zustaendigerTraeger (mehrereBundesgesetze : Bool) (antragstraeger : Traeger) (t : Tatsachen) : Traeger :=
  if mehrereBundesgesetze then antragstraeger else traegerNachReihenfolge t

/-- Befund: Bei mehreren Bundesgesetzen entscheidet der Antragsträger, auch wenn die Reihenfolge einen anderen nennt; sonst die Reihenfolge. -/
theorem abs2_antragstraeger :
    zustaendigerTraeger true (.krankenversicherungstraeger 9) ⟨some 1, some 2⟩ = .krankenversicherungstraeger 9 ∧
    zustaendigerTraeger false (.krankenversicherungstraeger 9) ⟨some 1, some 2⟩ = .krankenversicherungstraeger 1 := by decide

/-- § 28 Abs 3 KBGG: Ist die Zuständigkeit eines Trägers begründet, besteht sie so lange, als Kinderbetreuungsgeld bezogen wird.
    `some t`: Der Träger bleibt zuständig; `none`: Der Bezug läuft nicht mehr, Abs 3 sagt dann nichts über die Zuständigkeit.
    @key p28/abs3 -/
def zustaendigkeitBleibt (t : Traeger) (bezugLaeuft : Bool) : Option Traeger :=
  if bezugLaeuft then some t else none

/-- Befund: Solange der Bezug läuft, ändert auch eine neue Reihenfolge nichts; ohne laufenden Bezug sagt Abs 3 nichts. -/
theorem abs3_beispiele :
    zustaendigkeitBleibt (.krankenversicherungstraeger 4) true = some (.krankenversicherungstraeger 4) ∧
    zustaendigkeitBleibt (.krankenversicherungstraeger 4) false = none := by decide

end AustrianLawLean.KBGG.KrankenversicherungZustaendigkeit
