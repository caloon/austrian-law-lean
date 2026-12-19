import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen aus BGBl. Nr. 232/1988 (Art. 2 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AlVG (Gesetzesnummer `10008407`): Art. 2 (`NOR12161260`).

Zitate:
* **Art. 2 AlVG (BGBl. Nr. 232/1988):**
  * Art 2 Abs 1: „Dieses Bundesgesetz tritt mit 1. Jänner 1988 in Kraft.“
  * Art 2 Abs 2: „Die Bestimmungen des Art. I sind auch auf Ansprüche von Arbeitslosengeld anzuwenden, die im Falle des § 18 Abs. 5 im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes und im Falle des § 18 Abs. 2 lit. c im Zeitpunkt des Inkrafttretens einer Verordnung gemäß § 18 Abs. 4 bestehen oder gemäß § 16 AlVG ruhen.“
  * Art 2 Abs 3: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Arbeit und Soziales betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz und VwGH, Abfrage zur Norm „AlVG 1977“ mit dem Suchwort ‚BGBl. Nr. 232/1988‘ im Volltext, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: so nicht auffindbar; die Übergangsbestimmung steht im RIS nicht unter einem eigenen Paragrafen des AlVG). Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfrage ohne Rechtssatz (nicht entschieden):
* **„bestehen oder … ruhen“ (Abs 2):** Der Text knüpft an Ansprüche an, die im Zeitpunkt des Inkrafttretens bestehen oder nach § 16 AlVG ruhen; ob damit auch Ansprüche gemeint sind, die an diesem Tag erlöschen, sagt er nicht. Das Modell nimmt `bestehtOderRuht` als Tatsache.

## Befunde

* **Inkrafttreten (`inkraft_beispiele`):** Das Gesetz tritt mit 1. Jänner 1988 in Kraft; am Vortag noch nicht.
* **Stichtag der Anwendung (`stichtag_beispiele`):** Im Fall des § 18 Abs 5 ist der Stichtag der 1. Jänner 1988, im Fall des § 18 Abs 2 lit c der Tag, an dem die Verordnung nach § 18 Abs 4 in Kraft tritt (`none`, solange diese Tag nicht feststeht).

**Annahmen:** (1) Die Übergangsregel hat heute keine laufenden Anwendungsfälle mehr (die Ansprüche bestanden oder ruhten 1988 oder am Tag der Verordnung); sie wird als Stichtagsregel abgebildet. (2) Der Tag des Inkrafttretens der Verordnung nach § 18 Abs 4 ist Eingabe, weil er nicht in diesem Text steht.

## Mutationstest

`tools/mutiere.py`, 9 Mutanten, 8 gültig, 8 getötet, 0 überlebt, 1 ungültig. Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer.

## Nicht modelliert

* @nicht-modelliert art2/abs3: Vollzugsklausel (Betrauung des Bundesministers für Arbeit und Soziales mit der Vollziehung); keine Zahl, Frist oder Ausnahme, keine prüfbare Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 2 BGBl. Nr. 232/1988 (Inkrafttreten, § 18 Abs 2 lit c und Abs 5) | `inkraft_beispiele`, `stichtag_beispiele`

namespace AustrianLawLean.AlVG.Uebergang1988

open AustrianLawLean.Grundlagen (Datum)

/-- Der Tag des Inkrafttretens: 1. Jänner 1988.
    @key art2/abs1 -/
def inkraft : Datum := ⟨1988, 1, 1⟩

/-- Gilt das Gesetz am Tag? Es gilt ab dem Inkrafttreten. -/
def inKraft (tag : Datum) : Bool := Datum.le inkraft tag

/-- Die Fälle des Abs 2, in denen die Ansprüche an einem Stichtag bestehen oder ruhen müssen. -/
inductive Fall where
  /-- Fall des § 18 Abs 5: Stichtag ist das Inkrafttreten dieses Bundesgesetzes. -/
  | paragraf18Abs5
  /-- Fall des § 18 Abs 2 lit c: Stichtag ist das Inkrafttreten einer Verordnung nach § 18 Abs 4. -/
  | paragraf18Abs2litC
  deriving DecidableEq, Repr

/-- Der Stichtag, an dem der Anspruch bestehen oder ruhen muss; `none`, solange der Tag des Inkrafttretens der Verordnung nicht feststeht. -/
def stichtag (f : Fall) (verordnungInKraft : Option Datum) : Option Datum :=
  match f with
  | .paragraf18Abs5 => some inkraft
  | .paragraf18Abs2litC => verordnungInKraft

/-- Abs 2 AlVG: Die Bestimmungen des Art. I sind auch auf Ansprüche auf Arbeitslosengeld anzuwenden, die am Stichtag bestehen oder nach § 16 AlVG ruhen (`bestehtOderRuht`: Tatsache am Stichtag).
    `none`: der Stichtag steht noch nicht fest.
    @key art2/abs2 -/
def artIAnwendbar (f : Fall) (verordnungInKraft : Option Datum) (bestehtOderRuht : Bool) : Option Bool :=
  (stichtag f verordnungInKraft).map (fun _ => bestehtOderRuht)

/-- **Satz (Beispiele, beidseitig):** Das Gesetz gilt am 31. 12. 1987 noch nicht, am 1. 1. 1988 schon. -/
theorem inkraft_beispiele : inKraft ⟨1987, 12, 31⟩ = false ∧ inKraft ⟨1988, 1, 1⟩ = true := by
  decide

/-- **Satz (Beispiele, alle Fälle):** Im Fall des § 18 Abs 5 steht der Stichtag fest und die Tatsache entscheidet; im Fall des § 18 Abs 2 lit c erst, wenn die Verordnung in Kraft ist. -/
theorem stichtag_beispiele :
    stichtag .paragraf18Abs5 none = some ⟨1988, 1, 1⟩ ∧ artIAnwendbar .paragraf18Abs5 none true = some true ∧ artIAnwendbar .paragraf18Abs5 none false = some false ∧
    stichtag .paragraf18Abs2litC none = none ∧ artIAnwendbar .paragraf18Abs2litC none true = none ∧
    stichtag .paragraf18Abs2litC (some ⟨1988, 3, 1⟩) = some ⟨1988, 3, 1⟩ ∧ artIAnwendbar .paragraf18Abs2litC (some ⟨1988, 3, 1⟩) true = some true := by
  decide

end AustrianLawLean.AlVG.Uebergang1988
