import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 147/1999 (Art. 9 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 9 (`NOR12160372`).

Zitate:
* **Art. 9 MRG (BGBl. I Nr. 147/1999):**
  * Art 9 Z 1: „Artikel I Z 24, 25, 34, 36 und 39, Artikel II Z 1 bis 9, Artikel III Z 5 lit. a, Z 6, 7, 8 lit. a und Z 9, Artikel V Z 1 sowie Artikel VI Z 3 und 6 treten mit 1. Jänner 2000 in Kraft.“
  * Art 9 Z 2: „Artikel VII und VIII treten mit 1. Jänner 1999 in Kraft.“
  * Art 9 Z 3 Satz 1: „Im übrigen treten die Bestimmungen dieses Bundesgesetzes mit 1. September 1999 in Kraft.“
  * Art 9 Z 6 Satz 1: „Auf am 1. Jänner 2000 anhängige Verfahren gemäß § 22 Abs. 1 Z 7 WGG oder § 37 Abs. 1 Z 9 MRG sind § 16 Abs. 2 WGG, § 17 Abs. 2 MRG und § 24 Abs. 2a MRG jeweils in der Fassung dieses Bundesgesetzes anzuwenden, wenn die Entscheidung erster Instanz nicht bis zum Ablauf des 31. Dezember 1999 ergangen ist.“
  * Art 9 Z 6 Satz 2: „Wenn in einem solchen Verfahren ein Mieter oder sonstiger Nutzungsberechtigter nur wegen der durch Art. I Z 34 oder Art. II Z 3 lit. b dieses Bundesgesetzes vorgesehenen Änderungen unterliegt, hat die Bauvereinigung beziehungsweise der Vermieter dem Mieter oder sonstigen Nutzungsberechtigten ungeachtet dieses Verfahrensausgangs die Kosten des Verfahrens mit Ausnahme der Kosten rechtsfreundlicher Vertretung zu ersetzen.“
  * Art 9 Z 7 Satz 1: „Auf am 1. Jänner 2000 anhängige Verfahren ist nicht § 33a MRG, sondern weiterhin der bisherige § 34 Abs. 3 MRG anzuwenden.“
  * Art 9 Z 11: „Im übrigen sind die Bestimmungen dieses Bundesgesetzes ab dem jeweiligen Zeitpunkt ihres Inkrafttretens auch auf Verträge anzuwenden, die vor diesem Zeitpunkt geschlossen worden sind.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Zu dieser Übergangsbestimmung wurde die Rechtsprechung nicht abgefragt (das Paket nennt sie nicht). VwGH und VfGH nicht abgefragt.
* Art. 9: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 147/1999. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 9“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 147/1999" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 6 Satz 1 wendet die neue Fassung an, wenn die Entscheidung erster Instanz „nicht bis zum Ablauf des 31. Dezember 1999 ergangen ist“. Ob »ergangen« die Fällung oder die Zustellung meint, sagt der Wortlaut nicht; das Modell nimmt das Datum der Entscheidung als Eingabe.
* Z 6 Satz 2 nennt die Verfahrenskosten »mit Ausnahme der Kosten rechtsfreundlicher Vertretung«; ob Barauslagen darunter fallen, ist offen und nicht modelliert.

## Befunde

* **Inkrafttreten und frühere Verträge (Z 1 bis 3, 11; `grenzen`):** Je Gruppe 1. Jänner 2000, 1. Jänner 1999 und 1. September 1999; die Bestimmungen gelten ab diesem Tag auch für frühere Verträge.
* **Verfahren (Z 6, 7; `grenzen`):** Neue Fassung nur, wenn bis 31. Dezember 1999 keine Entscheidung erster Instanz ergangen ist; § 33a nicht in anhängigen Verfahren.

**Annahmen:** Die Tage sind Eingaben ohne Voreinstellung. Die Zuordnung eines Verfahrens zu § 22 Abs. 1 Z 7 WGG oder § 37 Abs. 1 Z 9 MRG wird vorausgesetzt (nicht modelliert).

## Nicht modelliert

* @nicht-modelliert art9@NOR12160372/z3/satz2: Anmerkung des RIS (Z 3a bis 5 betreffen andere Rechtsvorschriften), kein Normtext.
* @nicht-modelliert art9@NOR12160372/z7/satz2: Anmerkung des RIS (Z 8 bis 10 betreffen andere Rechtsvorschriften), kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. I Nr. 147/1999 (Art. 9 MRG) (Übergang, Stichtage) | `grenzen`

namespace AustrianLawLean.MRG.Uebergang1999Nr147

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (auchVorherBegruendet anhaengigZumStichtag)

/-- Die Gruppen von Bestimmungen nach Art. 9 Z 1 bis 3. -/
inductive Gruppe where
  /-- Z 1: Art. I Z 24, 25, 34, 36 und 39 usw. -/
  | z1
  /-- Z 2: Art. VII und VIII. -/
  | z2
  /-- Z 3: Alle übrigen Bestimmungen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Art. 9 Z 1, Z 2 und Z 3 Satz 1:
    @key art9@NOR12160372/z1
    @key art9@NOR12160372/z2
    @key art9@NOR12160372/z3/satz1
    Der Tag des Inkrafttretens je Gruppe: 1. Jänner 2000, 1. Jänner 1999, 1. September 1999. -/
def inkraft : Gruppe → Datum
  | .z1 => ⟨2000, 1, 1⟩
  | .z2 => ⟨1999, 1, 1⟩
  | .uebrige => ⟨1999, 9, 1⟩

/-- Art. 9 Z 11:
    @key art9@NOR12160372/z11
    Die Bestimmungen gelten ab ihrem jeweiligen Inkrafttreten auch für Verträge, die vor diesem Zeitpunkt geschlossen wurden (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege (g : Gruppe) (abschluss tag : Datum) : Anwendung :=
  auchVorherBegruendet (inkraft g) abschluss tag false

/-- Art. 9 Z 6 Satz 1:
    @key art9@NOR12160372/z6/satz1
    Auf am 1. Jänner 2000 anhängige Verfahren nach § 22 Abs. 1 Z 7 WGG oder § 37 Abs. 1 Z 9 MRG gilt die neue Fassung von § 17 Abs. 2 und § 24 Abs. 2a MRG, wenn die Entscheidung erster Instanz nicht bis 31. Dezember 1999 ergangen ist (`entscheidungErsterInstanz`). Ist sie ergangen, sagt Z 6 nichts (`.ungeregelt`); nicht anhängig am 1. Jänner 2000: `.ungeregelt`. -/
def anhaengigeVerfahren (anhaengigGemacht : Datum) (beendet entscheidungErsterInstanz : Option Datum) : Anwendung :=
  let ergangen := match entscheidungErsterInstanz with | none => false | some e => Datum.le e ⟨1999, 12, 31⟩
  if anhaengigZumStichtag ⟨2000, 1, 1⟩ anhaengigGemacht beendet == .bisherig && !ergangen then .neu else .ungeregelt

/-- Art. 9 Z 6 Satz 2:
    @key art9@NOR12160372/z6/satz2
    Unterliegt der Mieter in einem solchen Verfahren nur wegen der Änderungen durch Art. I Z 34 oder Art. II Z 3 lit. b (`nurWegenAenderung`), hat der Vermieter ihm die Verfahrenskosten zu ersetzen, ausgenommen die Kosten rechtsfreundlicher Vertretung (`vertretung`). -/
def kostenersatz (nurWegenAenderung vertretungskosten : Bool) : Wertung :=
  if nurWegenAenderung then (if vertretungskosten then nein else ja) else offen

/-- Art. 9 Z 7 Satz 1:
    @key art9@NOR12160372/z7/satz1
    Auf am 1. Jänner 2000 anhängige Verfahren ist nicht § 33a MRG, sondern weiterhin der bisherige § 34 Abs. 3 MRG anzuwenden (`.bisherig`). -/
def p33aVerfahren (anhaengigGemacht : Datum) (beendet : Option Datum) : Anwendung :=
  anhaengigZumStichtag ⟨2000, 1, 1⟩ anhaengigGemacht beendet

/-- **Befund:** Die Inkrafttretenstage; Verträge vom 31. Dezember 1999 sind von den Z-1-Bestimmungen erfasst, vom 1. Jänner 2000 nicht;
    Verfahren am 1. Jänner 2000 neu, wenn bis 31. Dezember 1999 keine Entscheidung erster Instanz; Kostenersatz ohne Vertretungskosten; § 33a nicht in anhängigen Verfahren. -/
theorem grenzen :
    inkraft .z1 = ⟨2000, 1, 1⟩ ∧ inkraft .z2 = ⟨1999, 1, 1⟩ ∧ inkraft .uebrige = ⟨1999, 9, 1⟩ ∧
    auchFruehereVertraege .z1 ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .neu ∧ auchFruehereVertraege .z1 ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ungeregelt ∧
    anhaengigeVerfahren ⟨1999, 5, 1⟩ none none = .neu ∧
    anhaengigeVerfahren ⟨1999, 5, 1⟩ none (some ⟨1999, 12, 31⟩) = .ungeregelt ∧
    anhaengigeVerfahren ⟨1999, 5, 1⟩ none (some ⟨2000, 1, 1⟩) = .neu ∧
    anhaengigeVerfahren ⟨2000, 1, 1⟩ none none = .ungeregelt ∧
    anhaengigeVerfahren ⟨1999, 5, 1⟩ (some ⟨1999, 12, 31⟩) none = .ungeregelt ∧
    kostenersatz true false = ja ∧ kostenersatz true true = nein ∧ kostenersatz false false = offen ∧
    p33aVerfahren ⟨1999, 12, 31⟩ none = .bisherig ∧ p33aVerfahren ⟨2000, 1, 1⟩ none = .ungeregelt ∧
    p33aVerfahren ⟨1999, 6, 1⟩ (some ⟨1999, 12, 31⟩) = .ungeregelt ∧ p33aVerfahren ⟨1999, 6, 1⟩ (some ⟨2000, 1, 1⟩) = .bisherig ∧
    p33aVerfahren ⟨1999, 6, 1⟩ (some ⟨2000, 3, 1⟩) = .bisherig := by
  decide

end AustrianLawLean.MRG.Uebergang1999Nr147
