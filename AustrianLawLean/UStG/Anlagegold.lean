import AustrianLawLean.Grundlagen.Wertung

/-!
# Anlagegold (§ 24a UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 24a (`NOR40025070`).

Die Steuerbefreiung für Anlagegold steht in § 6 Abs 1 Z 8 lit j (anderes Paket); § 12 Abs 3 schließt den Vorsteuerabzug für steuerfreie Umsätze aus (anderes Paket). Hier steht, wo § 24a davon abweicht.

Zitate:
* **§ 24a UStG:**
  * § 24a Abs 1 Satz 1: „Der Unternehmer ist abweichend von § 12 Abs. 3 berechtigt, für gemäß § 6 Abs. 1 Z 8 lit. j steuerfreie Lieferungen folgende Vorsteuerbeträge abzuziehen:“
  * § 24a Abs 1 lit a: „Die Steuer für die Lieferung von Anlagegold, das von einem Unternehmer geliefert wird, der gemäß Abs. 5 oder 6 seinen Umsatz steuerpflichtig behandelt;“
  * § 24a Abs 1 lit b: „die Steuer für die Lieferung oder die Einfuhr von Gold, das kein Anlagegold ist und anschließend von ihm oder für ihn in Anlagegold umgewandelt wird;“
  * § 24a Abs 1 lit c: „die Steuer für sonstige Leistungen, die in der Veränderung der Form, des Gewichtes oder des Feingehaltes von Gold bestehen.“
  * § 24a Abs 2 Satz 1: „Der Unternehmer, der Anlagegold herstellt oder Gold in Anlagegold umwandelt, ist berechtigt, folgende Vorsteuerbeträge abzuziehen, so als wäre die gemäß § 6 Abs. 1 Z 8 lit. j steuerfreie Lieferung steuerpflichtig:“
  * § 24a Abs 2 lit a: „Die Steuer für die Lieferung oder die Einfuhr von Gegenständen, die mit der Herstellung oder Umwandlung von Anlagegold im Zusammenhang stehen;“
  * § 24a Abs 2 lit b: „die Steuer für eine mit der Herstellung oder Umwandlung dieses Goldes direkt im Zusammenhang stehende sonstige Leistung.“
  * § 24a Abs 3 Satz 1: „Der Unternehmer hat bei Umsätzen von Anlagegold, deren Bemessungsgrundlage 15 000 Euro überschreitet, eine Rechnung gemäß § 11 zu legen und die Identität des Abnehmers festzuhalten.“
  * § 24a Abs 3 Satz 2: „Unterlagen, die einer Identifizierung dienen, sind sieben Jahre aufzubewahren.“
  * § 24a Abs 3 Satz 3: „Im übrigen ist § 132 der Bundesabgabenordnung anzuwenden.“
  * § 24a Abs 5: „Unternehmer, die Anlagegold herstellen oder Gold in Anlagegold umwandeln, können eine gemäß § 6 Abs. 1 Z 8 lit. j steuerfreie Lieferung von Anlagegold an einen anderen Unternehmer als steuerpflichtig behandeln.“
  * § 24a Abs 6: „Unternehmer, die im Rahmen ihrer Tätigkeit üblicherweise Gold zu gewerblichen Zwecken liefern, können eine gemäß § 6 Abs. 1 Z 8 lit. j steuerfreie Lieferung von Anlagegold im Sinne des § 6 Abs. 1 Z 8 lit. j sublit. aa an einen anderen Unternehmer als steuerpflichtig behandeln.“
  * § 24a Abs 7: „Hat der Lieferer gemäß Abs. 5 oder 6 einen Umsatz steuerpflichtig behandelt, so kann auch der Unternehmer, der diesen Umsatz vermittelt hat, seinen Vermittlungsumsatz steuerpflichtig behandeln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 24a (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 24a Abs 1 und 2: Abs 1 spricht vom „Unternehmer“, Abs 2 vom Unternehmer, der Anlagegold herstellt oder Gold in Anlagegold umwandelt; die Posten lit a und b des Abs 2 überschneiden sich begrifflich mit lit b und c des Abs 1. Das Modell ordnet nach der Rolle.
* § 24a Abs 3 Satz 3: „Im übrigen ist § 132 der Bundesabgabenordnung anzuwenden“: der Beginn der Aufbewahrungsfrist von sieben Jahren ergibt sich erst aus der BAO (nicht modelliert).
* § 24a Abs 6: Verweis auf „Anlagegold im Sinne des § 6 Abs. 1 Z 8 lit. j sublit. aa“; die Untergliederung der lit j steht im anderen Paket.

## Befunde

* **Der Abzug trotz Befreiung ist eng (`Anlagegold.sonstiges_nicht_geregelt`):** Nur die genannten Eingangsleistungen berechtigen; alles andere regelt § 24a nicht.
* **Hersteller und Umwandler haben mehr (`Anlagegold.hersteller_zusaetzlich`):** Gegenstände und Leistungen für Herstellung oder Umwandlung nur für sie.
* **15 000 Euro beidseitig (`Anlagegold.identifizierung_beidseitig`):** Bei genau 15 000,00 Euro Bemessungsgrundlage ist die Identität noch nicht festzuhalten, bei 15 000,01 Euro schon.
* **Die Option zur Steuerpflicht (`Anlagegold.option_nur_an_unternehmer`, `Anlagegold.option_goldhaendler_braucht_sublit_aa`, `Anlagegold.option_hersteller_ohne_sublit`):** nur an andere Unternehmer; Goldhändler nur für Anlagegold der sublit aa.

**Annahmen:** Beträge in ganzen Cent. Ob die Ausgangslieferung nach § 6 Abs 1 Z 8 lit j steuerfrei ist, ist eine Eingabe; ohne sie regelt § 24a nichts (`Anlagegold.Abzug.nichtGeregelt`). Die Aufbewahrungsdauer ist die Zahl der Jahre, der Beginn offen.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 32 Mutanten, 30 gültig, 30 getötet, 0 überlebt, 2 ungültig. Keine Zeile offen.

## Nicht modelliert

* @nicht-modelliert p24a/abs3/satz3: Verweisung auf § 132 BAO (Aufbewahrungsfrist); die BAO ist nicht Gegenstand dieses Pakets.
* @nicht-modelliert p24a/abs3/satz4: Anmerkung des RIS zu einer aufgehobenen Bestimmung, ohne Regelungsgehalt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24a UStG 1994 | `hersteller_zusaetzlich`, `identifizierung_beidseitig`, `option_goldhaendler_braucht_sublit_aa`

namespace AustrianLawLean.UStG.Anlagegold

/-! ## Vorsteuerabzug trotz Steuerbefreiung (Abs 1 und 2) -/

/-- Wer eine Eingangsleistung bezogen hat (für Abs 1: jeder Unternehmer, für Abs 2: wer Anlagegold herstellt oder Gold in
    Anlagegold umwandelt). -/
inductive Rolle where
  /-- Irgendein Unternehmer (Abs 1). -/
  | unternehmer
  /-- Unternehmer, der Anlagegold herstellt oder Gold in Anlagegold umwandelt (Abs 2). -/
  | herstellerUmwandler
  deriving DecidableEq, Repr

/-- Die bezogene Leistung, soweit § 24a nach ihr unterscheidet. -/
inductive Eingang where
  /-- Abs 1 lit a: Lieferung von Anlagegold durch einen Unternehmer, der nach Abs 5 oder 6 steuerpflichtig behandelt. -/
  | anlagegoldVonOptierendemLieferer
  /-- Abs 1 lit b: Lieferung oder Einfuhr von Gold, das kein Anlagegold ist und anschließend in Anlagegold umgewandelt wird. -/
  | goldZurUmwandlung
  /-- Abs 1 lit c: sonstige Leistung, die in der Veränderung der Form, des Gewichts oder des Feingehalts von Gold besteht. -/
  | leistungFormGewichtFeingehalt
  /-- Abs 2 lit a: Lieferung oder Einfuhr von Gegenständen im Zusammenhang mit der Herstellung oder Umwandlung. -/
  | gegenstandFuerHerstellung
  /-- Abs 2 lit b: sonstige Leistung, die mit der Herstellung oder Umwandlung direkt zusammenhängt. -/
  | leistungFuerHerstellung
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 24a: Der Paragraph gewährt den Abzug, oder er regelt die Leistung nicht (dann gilt § 12 mit
    seinem Ausschluss für steuerfreie Umsätze; das ist hier nicht modelliert). -/
inductive Abzug where
  /-- § 24a berechtigt abweichend von § 12 Abs 3 zum Abzug. -/
  | berechtigt
  /-- § 24a regelt diesen Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Abs 1 (jeder Unternehmer: lit a bis c) und Abs 2 (Hersteller und Umwandler: lit a und lit b). Die Eingabe lieferungSteuerfreiNachLitJ sagt, dass die Ausgangslieferung nach § 6 Abs 1 Z 8 lit j
    steuerfrei ist (sonst kein Anwendungsfall des § 24a). Abs 2 lässt den Abzug zu, „so als wäre“ die Lieferung steuerpflichtig.
    @key p24a/abs1/satz1, p24a/abs1/lita, p24a/abs1/litb, p24a/abs1/litc, p24a/abs2/satz1, p24a/abs2/lita, p24a/abs2/litb -/
def abzug (rolle : Rolle) (e : Eingang) (lieferungSteuerfreiNachLitJ : Bool) : Abzug :=
  if !lieferungSteuerfreiNachLitJ then .nichtGeregelt
  else match e with
    | .anlagegoldVonOptierendemLieferer => .berechtigt
    | .goldZurUmwandlung => .berechtigt
    | .leistungFormGewichtFeingehalt => .berechtigt
    | .gegenstandFuerHerstellung => if rolle == .herstellerUmwandler then .berechtigt else .nichtGeregelt
    | .leistungFuerHerstellung => if rolle == .herstellerUmwandler then .berechtigt else .nichtGeregelt
    | .sonstiges => .nichtGeregelt

theorem hersteller_zusaetzlich (e : Eingang) (h : e = .gegenstandFuerHerstellung ∨ e = .leistungFuerHerstellung) :
    abzug .herstellerUmwandler e true = .berechtigt ∧ abzug .unternehmer e true = .nichtGeregelt := by
  rcases h with rfl | rfl <;> decide

theorem sonstiges_nicht_geregelt (r : Rolle) (b : Bool) : abzug r .sonstiges b = .nichtGeregelt := by
  cases b <;> simp [abzug]

/-! ## Identifizierung (Abs 3) -/

/-- 15 000 Euro in Cent. -/
def grenzeIdentifizierung : Nat := 1500000

/-- Abs 3 Satz 1: Bei Umsätzen von Anlagegold, deren Bemessungsgrundlage 15 000 Euro überschreitet (Cent), sind eine Rechnung
    nach § 11 zu legen und die Identität des Abnehmers festzuhalten.
    @key p24a/abs3/satz1 -/
def identifizierungNoetig (bemessungsgrundlage : Nat) : Bool := decide (grenzeIdentifizierung < bemessungsgrundlage)

/-- Abs 3 Satz 2: Aufbewahrungsdauer der Identifizierungsunterlagen in Jahren. Für den Beginn der Frist verweist Satz 3 auf § 132 BAO
    (nicht modelliert).
    @key p24a/abs3/satz2 -/
def aufbewahrungsjahre : Nat := 7

theorem identifizierung_beidseitig :
    identifizierungNoetig 1500000 = false ∧ identifizierungNoetig 1500001 = true := by
  decide

/-! ## Option zur Steuerpflicht (Abs 5 bis 7) -/

/-- Wer liefert. -/
inductive Lieferer where
  /-- Abs 5: Unternehmer, die Anlagegold herstellen oder Gold in Anlagegold umwandeln. -/
  | herstellerUmwandler
  /-- Abs 6: Unternehmer, die im Rahmen ihrer Tätigkeit üblicherweise Gold zu gewerblichen Zwecken liefern. -/
  | goldhaendlerGewerblich
  /-- Anderer Unternehmer. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 5 und 6: Die nach § 6 Abs 1 Z 8 lit j steuerfreie Lieferung an einen anderen Unternehmer kann als steuerpflichtig behandelt
    werden: von Herstellern und Umwandlern für Anlagegold (Abs 5), von Goldhändlern für Anlagegold im Sinn der lit j sublit aa
    (Abs 6; sublitAa).
    @key p24a/abs5, p24a/abs6 -/
def optionMoeglich (l : Lieferer) (anAnderenUnternehmer sublitAa : Bool) : Bool :=
  anAnderenUnternehmer && (l == .herstellerUmwandler || (l == .goldhaendlerGewerblich && sublitAa))

/-- Abs 7: Hat der Lieferer nach Abs 5 oder 6 steuerpflichtig behandelt, kann auch der Vermittler seinen Vermittlungsumsatz
    steuerpflichtig behandeln.
    @key p24a/abs7 -/
def vermittlerOptionMoeglich (liefererHatOptiert : Bool) : Bool := liefererHatOptiert

theorem option_nur_an_unternehmer (l : Lieferer) (s : Bool) : optionMoeglich l false s = false := by
  simp [optionMoeglich]

theorem option_goldhaendler_braucht_sublit_aa :
    optionMoeglich .goldhaendlerGewerblich true false = false ∧ optionMoeglich .goldhaendlerGewerblich true true = true := by
  decide

theorem option_hersteller_ohne_sublit (s : Bool) : optionMoeglich .herstellerUmwandler true s = true := by
  simp [optionMoeglich]

theorem abs1_faelle (r : Rolle) :
    abzug r .anlagegoldVonOptierendemLieferer true = .berechtigt ∧ abzug r .goldZurUmwandlung true = .berechtigt ∧
      abzug r .leistungFormGewichtFeingehalt true = .berechtigt ∧ abzug r .goldZurUmwandlung false = .nichtGeregelt := by
  cases r <;> decide

theorem aufbewahrung_sieben : aufbewahrungsjahre = 7 := rfl

theorem vermittler_folgt_lieferer : vermittlerOptionMoeglich true = true ∧ vermittlerOptionMoeglich false = false := by decide

end AustrianLawLean.UStG.Anlagegold