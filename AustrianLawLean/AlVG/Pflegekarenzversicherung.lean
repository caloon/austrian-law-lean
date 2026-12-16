import AustrianLawLean.Grundlagen.Wertung

/-!
# Kranken- und Pensionsversicherung bei Pflegekarenz und Pflegeteilzeit (Art. 2 §§ 29 und 30 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 29 (`NOR40254029`), Art. 2 § 30 (`NOR40254030`).

§ 29 AlVG lässt Personen, die Pflegekarenz oder Pflegeteilzeit nach dem AVRAG in Anspruch nehmen, kranken- und pensionsversichert bleiben, mit festen Beitragsgrundlagen, die der Bund trägt. § 30 ordnet für Dienstverhältnisse ohne Pensionsversicherung (etwa Beamte) Beitragsleistungen an die Versorgungsträger an und erklärt die Zeit als ruhegenussfähig. Die Höhe der Beitragsgrundlagen (§ 293 und § 44 ASVG) ist Eingabe. Zuständigkeit, Kostentragung und Durchführungsvereinbarungen bleiben außen.

Zitate:
* **Art. 2 § 29 AlVG:**
  * § 29 Abs 1: „Personen, die in einem privatrechtlichen oder öffentlich-rechtlichen Dienstverhältnis stehen und gemäß § 14a bis § 14e AVRAG oder einer gleichartigen Regelung eine Herabsetzung, eine Änderung der Lage der Normalarbeitszeit oder eine Freistellung gegen Entfall des Arbeitsentgelts zum Zwecke der Sterbebegleitung eines nahen Verwandten, der Begleitung eines schwerst erkrankten Kindes oder der Pflege eines nahen Angehörigen (Pflegekarenz, Pflegeteilzeit) in Anspruch nehmen, bleiben jedenfalls nach den jeweils auf Grund dieses Dienstverhältnisses anzuwendenden Rechtsvorschriften kranken- und pensionsversichert.“
  * § 29 Abs 2 Satz 1: „Besteht die Pflichtversicherung nur auf Grund des Abs. 1 weiter, so ist als Beitragsgrundlage für die Krankenversicherung der Richtsatz gemäß § 293 Abs. 1 lit. a sublit. bb ASVG und als Beitragsgrundlage für die Pensionsversicherung der im § 44 Abs. 1 Z 18 ASVG genannte Betrag heranzuziehen.“
  * § 29 Abs 2 Satz 2: „In der Krankenversicherung besteht nur Anspruch auf Sachleistungen, in der Pensionsversicherung werden Beitragszeiten der Pflichtversicherung erworben.“
  * § 29 Abs 3: „Zuständig für die Durchführung der Versicherung ist entsprechend der Meldung des Dienstgebers der auf Grund des Dienstverhältnisses jeweils zuständige Kranken- oder Pensionsversicherungsträger.“
  * § 29 Abs 4: „Die nach Abs. 2 zu berechnenden Beiträge zur Kranken- und Pensionsversicherung gemäß Abs. 1 sind vom Bund zu tragen und jährlich im Nachhinein abzurechnen.“
  * § 29 Abs 5: „Der Dachverband und die anderen betroffenen Rechtsträger sind berechtigt, geeignete Vereinbarungen zur Durchführung dieser Bestimmungen zu treffen.“
* **Art. 2 § 30 AlVG:**
  * § 30 Abs 1 Satz 1: „Abweichend von § 29 treten für Personen, die in einem privatrechtlichen oder öffentlich-rechtlichen Dienstverhältnis stehen und auf Grund des Dienstverhältnisses nicht der Pensionsversicherung unterliegen, an die Stelle der Beiträge zur Pensionsversicherung entsprechende Beitragsleistungen an jene Rechtsträger, die die Versorgungsleistungen tragen.“
  * § 30 Abs 1 Satz 2: „Die Zeit einer Herabsetzung der Normalarbeitszeit oder einer Freistellung gegen Entfall des Arbeitsentgelts im Sinne der §§ 14a bis 14c und 14e AVRAG gilt als ruhegenussfähige Dienstzeit.“
  * § 30 Abs 2: „Der Beitragssatz gemäß Abs. 1 entspricht dem Prozentsatz des jeweils gesetzlich vorgesehenen Beitrages zur Deckung des Pensionsaufwandes oder eines gleichartigen Beitrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §29“ und „AlVG §30“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 30 Abs 1 Satz 2: Der Text nennt die §§ 14a bis 14c und 14e AVRAG, nicht § 14d; ob die Auslassung Absicht ist, sagt er nicht. Das Modell lässt § 14d offen (`Pflegekarenzversicherung.ruhegenuss_beispiele`).
* § 29 Abs 2 Satz 2: Der Text sagt nichts dazu, was gilt, wenn die Pflichtversicherung auch aus anderem Grund besteht; das Modell gibt dann `none` (`Pflegekarenzversicherung.grundlagen_beispiele`). Beiträge sind Bruchzahlen (Zähler, Nenner), weil der Text keine Rundung nennt; der Beitragssatz ist Eingabe (§ 30 Abs 2: der gesetzlich vorgesehene Satz liegt in anderen Gesetzen).

## Befunde

* **Weiterversicherung und Beitragsgrundlagen (`Pflegekarenzversicherung.versichert_beispiele`, `Pflegekarenzversicherung.grundlagen_beispiele`).**
* **Ruhegenussfähige Dienstzeit und Beitragsleistungen an Versorgungsträger (`Pflegekarenzversicherung.ruhegenuss_beispiele`, `Pflegekarenzversicherung.versorgung_beispiele`).
* **Der Bund trägt die Beiträge (`Pflegekarenzversicherung.bund_beispiele`).**

**Annahmen:** (1) Die Beträge sind Cent und stammen aus § 293 Abs 1 lit a sublit bb und § 44 Abs 1 Z 18 ASVG. (2) Ob eine Maßnahme nach den §§ 14a bis 14e AVRAG oder einer gleichartigen Regelung vorliegt, ist feststehende Eingabe.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 38 Mutanten, 30 gültig, 30 getötet, 0 überlebt, 8 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert art2p29/abs3: Zuständigkeit des Versicherungsträgers nach der Meldung des Dienstgebers: Verwaltungszuständigkeit ohne Rechenfolge.
* @nicht-modelliert art2p29/abs5: Ermächtigung zu Vereinbarungen zur Durchführung: keine Rechtsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30 AlVG | `versichert_beispiele`, `grundlagen_beispiele`, `ruhegenuss_beispiele`, `versorgung_beispiele`

namespace AustrianLawLean.AlVG.Pflegekarenzversicherung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 29: Weiterversicherung bei Pflegekarenz und Pflegeteilzeit -/

/-- Abs 1: Wer in einem privatrechtlichen oder öffentlich-rechtlichen Dienstverhältnis steht und nach den §§ 14a bis 14e AVRAG oder einer gleichartigen Regelung eine Herabsetzung,
    eine Änderung der Lage der Normalarbeitszeit oder eine Freistellung gegen Entfall des Entgelts zur Sterbebegleitung, Begleitung eines schwerst erkrankten Kindes oder Pflege eines
    nahen Angehörigen in Anspruch nimmt, bleibt kranken- und pensionsversichert.
    @key art2p29/abs1 -/
def versichertBleibt (dienstverhaeltnis massnahmeNachAvragOderGleichartig : Bool) : Bool :=
  dienstverhaeltnis && massnahmeNachAvragOderGleichartig

/-- Die Beitragsgrundlagen (Cent) der Krankenversicherung und der Pensionsversicherung. -/
structure Beitragsgrundlagen where
  krankenversicherung : Nat
  pensionsversicherung : Nat
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1: Besteht die Pflichtversicherung nur auf Grund des Abs 1 weiter, ist die Beitragsgrundlage der Krankenversicherung der Richtsatz nach § 293 Abs 1 lit a sublit bb ASVG,
    die der Pensionsversicherung der Betrag nach § 44 Abs 1 Z 18 ASVG (beide Eingaben). Besteht die Versicherung auch aus anderem Grund, sagt der Text nichts (`none`).
    @key art2p29/abs2/satz1 -/
def beitragsgrundlagen (nurAufGrundAbs1 : Bool) (richtsatz betragZ18 : Nat) : Option Beitragsgrundlagen :=
  if nurAufGrundAbs1 then some ⟨richtsatz, betragZ18⟩ else none

/-- Der Umfang der Krankenversicherungsleistungen. -/
inductive Umfang where
  | nurSachleistungen
  deriving DecidableEq, Repr

/-- Abs 2 Satz 2: In der Krankenversicherung besteht nur Anspruch auf Sachleistungen (bei Pflichtversicherung nur auf Grund des Abs 1; sonst sagt der Text nichts). -/
def krankenversicherungUmfang (nurAufGrundAbs1 : Bool) : Option Umfang :=
  if nurAufGrundAbs1 then some .nurSachleistungen else none

/-- Abs 2 Satz 2: In der Pensionsversicherung werden Beitragszeiten der Pflichtversicherung erworben (bei Pflichtversicherung nur auf Grund des Abs 1; sonst sagt der Text nichts).
    @key art2p29/abs2/satz2 -/
def beitragszeitErworben (nurAufGrundAbs1 : Bool) : Option Bool :=
  if nurAufGrundAbs1 then some true else none

/-- Der Beitrag aus einer Beitragsgrundlage (Cent) und einem Beitragssatz in Prozent, als Bruch (Zähler, Nenner), weil der Text keine Rundung nennt. -/
def beitrag (grundlage satzProzent : Nat) : Nat × Nat := (grundlage * satzProzent, 100)

/-- Abs 4: Die nach Abs 2 zu berechnenden Beiträge (Pflichtversicherung nur auf Grund des Abs 1) trägt der Bund; die jährliche Abrechnung im Nachhinein
    ist Verwaltung. Besteht die Versicherung auch aus anderem Grund, sagt der Text nichts (`none`).
    @key art2p29/abs4 -/
def bundTraegt (nurAufGrundAbs1 : Bool) (grundlage satzProzent : Nat) : Option (Nat × Nat) :=
  if nurAufGrundAbs1 then some (beitrag grundlage satzProzent) else none

/-! ## § 30: Dienstverhältnisse ohne Pensionsversicherung -/

/-- Die Karenzarten der §§ 14a bis 14e AVRAG. -/
inductive Avrag where
  | p14a
  | p14b
  | p14c
  | p14d
  | p14e
  deriving DecidableEq, Repr

/-- Abs 1 Satz 2: Die Zeit einer Herabsetzung der Normalarbeitszeit oder einer Freistellung gegen Entfall des Entgelts im Sinne der §§ 14a bis 14c und 14e AVRAG gilt als ruhegenussfähige
    Dienstzeit; zu § 14d sagt der Text nichts (offen).
    @key art2p30/abs1/satz2 -/
def ruhegenussfaehig : Avrag → Wertung
  | .p14a => .ja
  | .p14b => .ja
  | .p14c => .ja
  | .p14d => .offen
  | .p14e => .ja

/-- Abs 1 Satz 1 und Abs 2: Für Personen im Dienstverhältnis, die auf Grund des Dienstverhältnisses nicht der Pensionsversicherung unterliegen, treten an die Stelle der
    Beiträge zur Pensionsversicherung entsprechende Beitragsleistungen an die Rechtsträger der Versorgungsleistungen. Der Beitragssatz entspricht dem Prozentsatz des
    jeweils gesetzlich vorgesehenen Beitrags zur Deckung des Pensionsaufwands oder eines gleichartigen Beitrags (Eingabe). Sonst `none`.
    @key art2p30/abs1/satz1, art2p30/abs2 -/
def beitragsleistungAnVersorgungstraeger (dienstverhaeltnis nichtPensionsversichert : Bool) (grundlage gesetzlicherSatzProzent : Nat) : Option (Nat × Nat) :=
  if dienstverhaeltnis && nichtPensionsversichert then some (beitrag grundlage gesetzlicherSatzProzent) else none

/-! ## Beispiele und Sätze -/

/-- Befund: Die Weiterversicherung braucht Dienstverhältnis und Maßnahme. -/
theorem versichert_beispiele :
    versichertBleibt true true = true ∧ versichertBleibt true false = false ∧
    versichertBleibt false true = false ∧ versichertBleibt false false = false := by decide

/-- Befund: Die Beitragsgrundlagen gelten nur bei Pflichtversicherung allein auf Grund des Abs 1. -/
theorem grundlagen_beispiele :
    beitragsgrundlagen true 100000 40000 = some ⟨100000, 40000⟩ ∧ beitragsgrundlagen false 100000 40000 = none ∧
    krankenversicherungUmfang true = some .nurSachleistungen ∧ krankenversicherungUmfang false = none ∧
    beitragszeitErworben true = some true ∧ beitragszeitErworben false = none := by decide

/-- Befund: Ruhegenussfähig sind die Zeiten nach den §§ 14a bis 14c und 14e AVRAG; § 14d nennt der Text nicht. -/
theorem ruhegenuss_beispiele :
    ruhegenussfaehig .p14a = .ja ∧ ruhegenussfaehig .p14b = .ja ∧ ruhegenussfaehig .p14c = .ja ∧
    ruhegenussfaehig .p14d = .offen ∧ ruhegenussfaehig .p14e = .ja := by decide

/-- Befund: Beitragsleistungen an die Versorgungsträger nur bei Dienstverhältnis ohne Pensionsversicherung, mit dem gesetzlichen Satz auf die Grundlage. -/
theorem versorgung_beispiele :
    beitragsleistungAnVersorgungstraeger true true 40000 22 = some (880000, 100) ∧
    beitragsleistungAnVersorgungstraeger true false 40000 22 = none ∧
    beitragsleistungAnVersorgungstraeger false true 40000 22 = none ∧
    beitragsleistungAnVersorgungstraeger true true 40000 0 = some (0, 100) := by decide

/-- Befund: Der Bund trägt den Beitrag nur bei Pflichtversicherung allein auf Grund des Abs 1. -/
theorem bund_beispiele :
    bundTraegt true 100000 7 = some (700000, 100) ∧ bundTraegt false 100000 7 = none ∧ bundTraegt true 0 7 = some (0, 100) := by decide

end AustrianLawLean.AlVG.Pflegekarenzversicherung
