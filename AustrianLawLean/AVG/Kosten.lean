import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle


/-!
# Kosten der Beteiligten (§ 74 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 74 (`NOR40095839`).

Zitate:
* **§ 74 AVG:**
  * § 74 Abs 1: „Jeder Beteiligte hat die ihm im Verwaltungsverfahren erwachsenden Kosten selbst zu bestreiten.“
  * § 74 Abs 2 Satz 1: „Inwiefern einem Beteiligten ein Kostenersatzanspruch gegen einen anderen Beteiligten zusteht, bestimmen die Verwaltungsvorschriften.“
  * § 74 Abs 2 Satz 2: „Der Kostenersatzanspruch ist so zeitgerecht zu stellen, daß der Ausspruch über die Kosten in den Bescheid aufgenommen werden kann.“
  * § 74 Abs 2 Satz 3: „Die Höhe der zu ersetzenden Kosten wird von der Behörde bestimmt und kann von dieser auch in einem Pauschalbetrag festgesetzt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 74 (5 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH (zu den Kosten der Beteiligten wären sie die wichtigere Quelle). Gelesen und behalten, was zur Modellierung beiträgt; gestrichen wurden RS0049748 (Insolvenz-Entgelt, Einzelfall: kein Kostenersatz für das Verfahren beim Arbeitsamt) und RS0038522 (Vertretungskosten nach einem Landesgesetz, der Rechtssatz enthält nur die Frage).
* § 74, OGH **RS0049750** (`ECLI:AT:OGH0002:1956:RS0049750`, 7Ob43/56; 1956-02-01): »Der in § 74 AVG verankerte Grundsatz der Selbsttragung gilt ganz allgemein und ohne Rücksicht auf die Art der Kosten. Es fallen darunter auch die Kosten einer fachkundigen Rechtsverfolgung und Rechtsverteidigung.«
* § 74, OGH **RS0022786** (`ECLI:AT:OGH0002:1953:RS0022786`, 3Ob64/53; 1Ob198/53; 7Ob43/56; 2Ob157/36; 3Ob77/54; 3Ob529/37; 6Ob17/70; 3Ob551/94; 2Ob328/99w; 7Ob189/05b; 6Ob94/20x; 2Ob152/21y; 1Ob24/23w; 2023-03-21): »Der Ersatz von Kosten des Verwaltungsverfahrens kann im Zivilrechtswege nicht begehrt werden.«
* § 74, OGH **RL0000215** (`ECLI:AT:OLG0459:2021:RL0000215`, 2R149/21a; 2021-11-10): »Kosten einer erfolgreichen Rechtsvertretung im verwaltungsrechtlichen Beschwerdeverfahren nach Art 77 Abs 1 DSGVO fallen als Rettungsaufwand unter den allgemeinen Schadensbegriff des § 1293 ABGB iVm Art 82 DSGVO, § 29 DSG und sind nach schadenersatzrechtlichen Voraussetzungen zu ersetzen.«

`kostentragung_beispiele` folgt RS0049750 (Selbsttragung ohne Rücksicht auf die Art der Kosten, auch die Kosten fachkundiger Rechtsverfolgung); RS0022786 stützt, dass der Ersatz im Zivilrechtsweg nicht verlangt werden kann (nicht modelliert, das Zivilverfahren gehört nicht zu diesem Gesetz).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 74 Abs 2 Satz 1 sagt nicht, welche Verwaltungsvorschriften einen Kostenersatzanspruch gewähren; ohne eine solche Vorschrift bleibt es bei der Selbsttragung nach Abs 1. Das Modell führt die Gewährung als Wertung (`kostentragung`).
* § 74 Abs 2 Satz 2 (der Antrag muss so zeitgerecht sein, dass der Ausspruch noch in den Bescheid aufgenommen werden kann) nennt keine Frist in Tagen; das Modell nimmt den letzten Tag, an dem der Ausspruch noch aufgenommen werden kann, als Tatsache des Aufrufers (`zeitgerechtGestellt`). Welche Folgen ein verspäteter Antrag hat (Verlust des Anspruchs oder nur Erschwernis), sagt der Text nicht; das Modell sagt nur „nicht zeitgerecht“.
* § 74 Abs 2 Satz 3 lässt die Behörde die Höhe bestimmen und kennt den Pauschalbetrag, nennt aber keine Maßstäbe; das Modell rechnet nur, welcher Betrag gilt (`festgesetzt`).
* Abgrenzung (kein Widerspruch, Rechtsgrundlage ist eine andere): RL0000215 behandelt Kosten einer Rechtsvertretung im Verwaltungsbeschwerdeverfahren nach Art 77 Abs 1 DSGVO als ersatzfähigen Schaden nach § 1293 ABGB iVm Art 82 DSGVO, § 29 DSG; RS0022786 und RS0049750 betreffen den Kostenersatz im Verwaltungsverfahren selbst. Das Modell enthält nur § 74.

## Befunde

* **Selbsttragung als Regel (`kostentragung_beispiele`, `kostentragung_monoton`):** Ohne einen Ersatzanspruch nach den Verwaltungsvorschriften trägt jeder Beteiligte seine Kosten selbst; mit einem Anspruch trägt sie ein anderer Beteiligter; ist der Anspruch offen, ist auch das offen.
* **Zeitgerechter Antrag (`zeitgerecht_grenzen`):** Am letzten Tag, an dem der Ausspruch noch aufgenommen werden kann, ist der Antrag zeitgerecht, am Tag danach nicht.
* **Höhe (`festgesetzt_beispiele`, `festgesetzt_pauschal_ersetzt_summe`):** Ein Pauschalbetrag tritt an die Stelle der Summe der Einzelkosten.

**Annahmen:**
* Beträge in ganzen Cent; ob und in welcher Höhe ein Kostenersatzanspruch besteht, entscheiden die Verwaltungsvorschriften und die Behörde.
* Der Anspruch aus einer Verwaltungsvorschrift ist eine Wertung mit der Voreinstellung offen.

## Nicht modelliert

* Die Verwaltungsvorschriften, die einen Kostenersatzanspruch gewähren (sie gehören zu den jeweiligen Materiengesetzen), die Bestimmung der Höhe im Einzelnen (Tarife, Maßstäbe), der Rechtsweg bei Streit über Kosten, die Kosten der Behörden (§§ 75 bis 79, siehe `AVG.KostenBehoerden`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 74 AVG (Kosten der Beteiligten) | `kostentragung_beispiele`, `kostentragung_monoton`, `zeitgerecht_grenzen`

namespace AustrianLawLean.AVG.Kosten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Wer die Kosten eines Beteiligten im Verwaltungsverfahren trägt. -/
inductive Kostentragung where
  /-- Der Beteiligte trägt sie selbst (§ 74 Abs 1). -/
  | selbst
  /-- Ein anderer Beteiligter ersetzt sie (Anspruch nach den Verwaltungsvorschriften, § 74 Abs 2 Satz 1). -/
  | ersatzDurchAnderen
  /-- Hängt an der offenen Wertung, ob eine Verwaltungsvorschrift einen Ersatzanspruch gewährt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 74 Abs 1 und Abs 2 Satz 1 AVG: Jeder Beteiligte hat die ihm im Verwaltungsverfahren erwachsenden Kosten selbst zu bestreiten; inwiefern ihm ein
    Kostenersatzanspruch gegen einen anderen Beteiligten zusteht, bestimmen die Verwaltungsvorschriften. `anspruchNachVorschrift`: eine Verwaltungsvorschrift
    gewährt den Anspruch (Wertung).
    @key p74/abs1
    @key p74/abs2/satz1 -/
def kostentragung (anspruchNachVorschrift : Wertung) : Kostentragung :=
  match anspruchNachVorschrift with
  | .nein => .selbst
  | .ja => .ersatzDurchAnderen
  | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Kein Anspruch: selbst; Anspruch: Ersatz; offen: offen. -/
theorem kostentragung_beispiele :
    kostentragung .nein = .selbst ∧ kostentragung .ja = .ersatzDurchAnderen ∧ kostentragung .offen = .offen := by
  decide

/-- `Kostentragung` als flacher Ergebnistyp: nur `offen` ist offen. -/
instance : Verfeinerbar Kostentragung := Verfeinerbar.flach Kostentragung.offen

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich die Kostentragung: Nur `offen` ändert sich, Entschiedenes bleibt. -/
theorem kostentragung_monoton : Monoton kostentragung := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show kostentragung a = .offen ∨ kostentragung a = kostentragung a'
  rcases h' with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- § 74 Abs 2 Satz 2 AVG: Der Kostenersatzanspruch ist so zeitgerecht zu stellen, dass der Ausspruch über die Kosten in den Bescheid aufgenommen werden kann.
    `letzterTag`: der letzte Tag, an dem der Ausspruch noch aufgenommen werden kann (Tatsache des Aufrufers); `gestellt`: der Tag des Antrags.
    @key p74/abs2/satz2 -/
def zeitgerechtGestellt (gestellt letzterTag : Nat) : Bool := decide (gestellt ≤ letzterTag)

/-- **Satz (Grenzfälle, beidseitig):** Am letzten Tag zeitgerecht, am Tag danach nicht. -/
theorem zeitgerecht_grenzen :
    zeitgerechtGestellt 100 100 = true ∧ zeitgerechtGestellt 101 100 = false ∧ zeitgerechtGestellt 99 100 = true := by
  decide

/-- § 74 Abs 2 Satz 3 AVG: Die Höhe der zu ersetzenden Kosten wird von der Behörde bestimmt und kann von dieser auch in einem Pauschalbetrag festgesetzt
    werden. Der festgesetzte Betrag in Cent: der Pauschalbetrag, wenn die Behörde einen festsetzt, sonst die Summe der Einzelkosten.
    @key p74/abs2/satz3 -/
def festgesetzt (einzelkosten : List Nat) (pauschal : Option Nat) : Nat :=
  match pauschal with
  | some p => p
  | none => einzelkosten.sum

/-- **Satz (Pauschalbetrag ersetzt die Summe):** Mit Pauschalbetrag gilt dieser, unabhängig von den Einzelkosten. -/
theorem festgesetzt_pauschal_ersetzt_summe (e e' : List Nat) (p : Nat) : festgesetzt e (some p) = festgesetzt e' (some p) := rfl

/-- **Satz (Beispiele, beidseitig):** Ohne Pauschalbetrag die Summe, mit Pauschalbetrag dieser, auch wenn er kleiner oder größer ist als die Summe. -/
theorem festgesetzt_beispiele :
    festgesetzt [1000, 2500] none = 3500 ∧ festgesetzt [1000, 2500] (some 3000) = 3000 ∧ festgesetzt [1000, 2500] (some 4000) = 4000 ∧
    festgesetzt [] none = 0 := by
  decide

end AustrianLawLean.AVG.Kosten
