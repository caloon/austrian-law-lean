import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto

/-!
# Eltern-Kind-Pass-Untersuchungen (§§ 7, 24c KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 7 (`NOR40254086`), § 24c (`NOR40255889`).

Zitate:
* **§ 7 KBGG:**
  * § 7 Abs 1: „Für die Gewährung des Kinderbetreuungsgeldes in voller Höhe findet das mittels Verordnung des für das Gesundheitswesen zuständigen Bundesministers im Einvernehmen mit der für Familienagenden zuständigen Bundesministerin festgelegte Untersuchungsprogramm gemäß eEltern-Kind-Pass-Gesetz (EKPG), BGBl. I Nr. 82/2023, Anwendung.“
  * § 7 Abs 2 Satz 1: „Anspruch auf Kinderbetreuungsgeld in voller Höhe besteht nur, sofern“
  * § 7 Abs 2 Z 1: „die fünf Untersuchungen während der Schwangerschaft sowie die erste Untersuchung des Kindes nach der in Abs. 1 genannten Verordnung vorgenommen und bei der Beantragung des Kinderbetreuungsgeldes durch Vorlage der entsprechenden Untersuchungsbestätigungen nachgewiesen werden und“
  * § 7 Abs 2 Z 2: „die zweite bis fünfte Untersuchung des Kindes bis zur Vollendung des 14. Lebensmonates nach der in Abs. 1 genannten Verordnung vorgenommen und spätestens bis zur Vollendung des 15. Lebensmonates des Kindes durch Vorlage der entsprechenden Untersuchungsbestätigungen nachgewiesen werden.“
  * § 7 Abs 3 Satz 1: „Ungeachtet des Abs. 2 besteht Anspruch auf Kinderbetreuungsgeld in voller Höhe, wenn“
  * § 7 Abs 3 Z 1: „die Vornahme oder der Nachweis der Untersuchungen nur aus Gründen, die nicht von den Eltern zu vertreten sind, unterbleibt oder“
  * § 7 Abs 3 Z 2: „die jeweiligen Nachweise bis spätestens zur Vollendung des 18. Lebensmonates des Kindes nachgebracht werden.“
  * § 7 Abs 4: „In jenen Fällen, in denen die Nachweise erfolgreich elektronisch durch den eEKP gemäß § 6 Abs. 2 EKPG erfolgt sind, entfällt die Nachweispflicht der antragstellenden Elternteile, sofern seitens des Krankenversicherungsträgers keine gegenteilige Information ergeht.“
* **§ 24c KBGG:**
  * § 24c Abs 1 Satz 1: „Anspruch auf Kinderbetreuungsgeld in voller Höhe besteht nur, sofern“
  * § 24c Abs 1 Z 1: „die fünf Untersuchungen während der Schwangerschaft sowie die erste Untersuchung des Kindes nach der in § 7 Abs. 1 genannten Verordnung vorgenommen und bei der Beantragung des Kinderbetreuungsgeldes durch Vorlage der entsprechenden Untersuchungsbestätigungen nachgewiesen werden und“
  * § 24c Abs 1 Z 2: „die zweite bis fünfte Untersuchung des Kindes bis zur Vollendung des 14. Lebensmonates nach der in § 7 Abs. 1 genannten Verordnung vorgenommen und spätestens bis zur Vollendung des 15. Lebensmonates des Kindes durch Vorlage der entsprechenden Untersuchungsbestätigungen nachgewiesen werden.“
  * § 24c Abs 2 Satz 1: „Ungeachtet des Abs. 1 besteht Anspruch auf Kinderbetreuungsgeld in voller Höhe, wenn“
  * § 24c Abs 2 Z 1: „die Vornahme oder der Nachweis der Untersuchungen nur aus Gründen, die nicht von den Eltern zu vertreten sind, unterbleibt oder“
  * § 24c Abs 2 Z 2: „die jeweiligen Nachweise bis spätestens zur Vollendung des 18. Lebensmonates des Kindes nachgebracht werden.“
  * § 24c Abs 3: „In jenen Fällen, in denen die Nachweise erfolgreich elektronisch durch den eEKP gemäß § 6 Abs. 2 EKPG erfolgt sind, entfällt die Nachweispflicht der antragstellenden Elternteile, sofern seitens des Krankenversicherungsträgers keine gegenteilige Information ergeht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: § 7 gilt für das pauschale Kinderbetreuungsgeld als Konto, § 24c für das Kinderbetreuungsgeld als Ersatz des
Erwerbseinkommens; beide Texte lauten (bis auf die Verweise) gleich und werden von denselben Definitionen modelliert. Die Kürzung
um 1 300 Euro bei fehlendem Nachweis steht im älteren Modul `AustrianLawLean.KBGG.Kinderbetreuungsgeld` (`ekpAbzugCent`, § 3 Abs 4
und § 24a Abs 4); dieses Modul entscheidet, ob der Anspruch in voller Höhe besteht.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 7 (5 Treffer), § 24c (1 Treffer). Nicht abgefragt: VwGH und VfGH.
Die Rechtssätze betreffen § 7; der Treffer zu § 24c ist derselbe Rechtssatz wie bei § 7. Rechtssätze im Wortlaut:
* § 7 Abs 3 Z 1, OGH **RS0130213** (`ECLI:AT:OGH0002:2015:RS0130213`, 10ObS45/15p, 2025-07-10): »Die Frage, ob der das Kinderbetreuungsgeld beziehende Elternteil das Überschreiten der verordneten Untersuchungstermine zu vertreten hat, hängt von den Umständen des Einzelfalls ab (hier: allgemeines Ansteckungsrisiko bei einer Grippewelle im Warteraum eines Ki« Gelesen: Das Vertretenmüssen hängt von den Umständen des Einzelfalls ab; im Modell ist es eine Wertung (`nichtZuVertreten`, Voreinstellung offen).
* § 7 Abs 3 Z 2, OGH **RS0134872** (`ECLI:AT:OGH0002:2024:RS0134872`, 10ObS31/24t, 2024-07-09): »Die Regelung des § 7 Abs 3 Z 2 KBGG bezieht sich ausschließlich auf Nachweise von Untersuchungen, die rechtzeitig, dh innerhalb der in § 7 Abs 2 KBGG vorgesehenen Fristen, vorgenommen wurden.« Gelesen: siehe Spannungen (`nachbringenGenuegt`).
* § 7 Abs 3 Z 1, OGH **RS0133739** (`ECLI:AT:OGH0002:2021:RS0133739`, 10ObS58/21h, 2022-04-20): »Die außerhalb der Zurechnungssphäre der Eltern liegenden Hinderungsgründe gemäß § 7 Abs 3 Z 1 KBGG müssen innerhalb der in § 7 Abs 2 KBGG angeführten Nachweisfrist zum Tragen kommen.« Gelesen: siehe Spannungen (`unverschuldet`).
* § 7 Abs 2, OGH **RS0133136** (`ECLI:AT:OGH0002:2020:RS0133136`, 10ObS136/19a, 2021-05-19): »Besteht in einem anderen Mitgliedstaat ein vergleichbares System von Untersuchungen während der Schwangerschaft und der Geburt wie nach der österreichischen Mutter-Kind-Pass Verordnung 2002, schadet die Befolgung der nach dem vergleichbaren System erforderlichen Untersuchungen entsprechen der von Art« Gelesen: Unionsrecht (Tatbestandsgleichstellung, Verordnung (EG) 883/2004): vergleichbare Untersuchungen in einem anderen Mitgliedstaat; im Modell nicht abgebildet, die Vornahme der Untersuchungen ist Eingabe.
Nicht übernommen: RS0130843 betrifft »beziehender Elternteil« im früheren § 7 Abs 4 Z 1 und damit eine Bestimmung, die in der
geltenden Fassung (Abs 4 über den elektronischen Nachweis) so nicht mehr steht.

## Spannungen

### Der Nachweis nach Abs 3 Z 2 gilt nur für Untersuchungen, die rechtzeitig vorgenommen wurden, obwohl der Wortlaut davon nichts sagt
**Art:** Einschränkung

**Wortlaut:** § 7 Abs 3 Z 2 KBGG (NOR40254086): „die jeweiligen Nachweise bis spätestens zur Vollendung des 18. Lebensmonates des Kindes nachgebracht werden.“

**Rechtsprechung:** OGH 10ObS31/24t, 9. 7. 2024 (ECLI:AT:OGH0002:2024:RS0134872): »Die Regelung des § 7 Abs 3 Z 2 KBGG bezieht sich ausschließlich auf Nachweise von Untersuchungen, die rechtzeitig, dh innerhalb der in § 7 Abs 2 KBGG vorgesehenen Fristen, vorgenommen wurden.«

**Modell:** `nachbringenGenuegt` kennt beide Lesarten (`Auslegung.wortlaut`: jeder bis zum 18. Lebensmonat nachgebrachte Nachweis, `Auslegung.rechtsprechung`: nur für rechtzeitig vorgenommene Untersuchungen); `lesarten_nachbringen` zeigt den Unterschied an einer im 16. Lebensmonat vorgenommenen und im 17. nachgewiesenen Untersuchung. Für § 24c Abs 2 Z 2 ist die Übertragung nicht durch Rechtsprechung belegt; das Modell wendet bei gleichlautendem Text dieselbe Funktion an.

### Hinderungsgründe nach Abs 3 Z 1 müssen innerhalb der Nachweisfrist bestehen, obwohl der Wortlaut keine Frist nennt
**Art:** Einschränkung

**Wortlaut:** § 7 Abs 3 Z 1 KBGG (NOR40254086): „die Vornahme oder der Nachweis der Untersuchungen nur aus Gründen, die nicht von den Eltern zu vertreten sind, unterbleibt oder“

**Rechtsprechung:** OGH 10ObS58/21h, 20. 4. 2022 (ECLI:AT:OGH0002:2021:RS0133739): »Die außerhalb der Zurechnungssphäre der Eltern liegenden Hinderungsgründe gemäß § 7 Abs 3 Z 1 KBGG müssen innerhalb der in § 7 Abs 2 KBGG angeführten Nachweisfrist zum Tragen kommen.«

**Modell:** `unverschuldet` kennt beide Lesarten (`Auslegung.rechtsprechung` verlangt `hinderungInNachweisfrist`); `lesarten_hinderungsgrund` zeigt den Unterschied. Die Übertragung auf § 24c gilt wie oben als Annahme.

## Befunde

* **Voller Anspruch (`voller_anspruch_beispiele`):** Er besteht, wenn alle Untersuchungen rechtzeitig vorgenommen und nachgewiesen sind
  (Abs 2 Z 1 und 2), oder der Nachweis elektronisch erfolgt ist, oder eine Ausnahme des Abs 3 greift; fehlt alles, ist er „nein“,
  und bei einer offenen Wertung des Vertretenmüssens „offen“ (nicht „nein“).
* **Grenzfälle der Fristen (`fristen_grenzfaelle`):** 14 vollendete Lebensmonate bei der Vornahme und 15 beim Nachweis genügen, 15
  beziehungsweise 16 nicht; bis zum 18. Lebensmonat kann nachgebracht werden, nicht später.
* **Elektronischer Nachweis (`elektronischer_nachweis_beispiele`):** Er ersetzt die Vorlage der Bestätigungen, es sei denn, der
  Krankenversicherungsträger meldet Gegenteiliges.
* **Abzug (`abzug_stimmt_mit_altem_modul`):** Bei vollem Anspruch kein Abzug, sonst 1 300 Euro je Elternteil nach dem älteren Modul;
  bleibt der Anspruch offen, gibt es keinen Abzugsbetrag (`none`).
* **Zum Mutationstest:** In `vollerAnspruch` ist der Disjunkt `abs2Erfuellt` redundant (`abs2_impliziert_nachbringen`: wer Abs 2 erfüllt,
  erfüllt auch das Nachbringen nach Abs 3 Z 2 in beiden Auslegungen); der Mutant, der ihn ersetzt, ist äquivalent und überlebt zu Recht.

**Annahmen:** (1) „Bis zur Vollendung des 14. Lebensmonates“ ist als Alter in vollendeten Lebensmonaten höchstens 14 gelesen, ebenso 15 und
18. (2) `untersuchung2bis5AlterMonate` ist das Alter bei der letzten der Untersuchungen zwei bis fünf. (3) Für den elektronischen
Nachweis wird die rechtzeitige Vornahme der Untersuchungen als dort geprüft angenommen.

## Nicht modelliert

* @nicht-modelliert p7/abs1: Verweis auf eine Verordnung (Untersuchungsprogramm nach dem Eltern-Kind-Pass-Gesetz); das Programm im Einzelnen, welche Untersuchung wann, steht in der Verordnung und nicht in diesem Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 24c KBGG, OGH RS0130213, RS0134872, RS0133739, RS0133136 | `lesarten_nachbringen`, `lesarten_hinderungsgrund`, `voller_anspruch_beispiele`, `abzug_stimmt_mit_altem_modul`

namespace AustrianLawLean.KBGG.ElternKindPass

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KBGG.Kinderbetreuungsgeld (ekpAbzugCent)
open AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto (Auslegung)

/-- Die Nachweise zu den Eltern-Kind-Pass-Untersuchungen. -/
structure Nachweise where
  /-- Die fünf Untersuchungen in der Schwangerschaft und die erste Untersuchung des Kindes sind (rechtzeitig) vorgenommen. -/
  z1Vorgenommen : Bool
  /-- Diese Untersuchungen sind bei Beantragung durch Vorlage der Bestätigungen nachgewiesen. -/
  z1NachweisBeiAntrag : Bool
  /-- Alter des Kindes in vollendeten Lebensmonaten, als die Bestätigungen dazu nachgebracht wurden (`none`: nicht nachgebracht). -/
  z1NachweisSpaetAlterMonate : Option Nat
  /-- Alter des Kindes in vollendeten Lebensmonaten bei der letzten der Untersuchungen zwei bis fünf (`none`: nicht vorgenommen). -/
  untersuchung2bis5AlterMonate : Option Nat
  /-- Alter des Kindes in vollendeten Lebensmonaten bei Vorlage der Bestätigungen dazu (`none`: nie vorgelegt). -/
  nachweis2bis5AlterMonate : Option Nat
  /-- Die Nachweise sind erfolgreich elektronisch durch den elektronischen Eltern-Kind-Pass erfolgt. -/
  elektronischNachgewiesen : Bool
  /-- Der Krankenversicherungsträger hat Gegenteiliges mitgeteilt. -/
  gegenteiligeInformation : Bool
  /-- Vornahme oder Nachweis unterblieben nur aus Gründen, die nicht von den Eltern zu vertreten sind (Wertung). -/
  nichtZuVertreten : Wertung
  /-- Der Hinderungsgrund bestand innerhalb der Nachweisfrist des Abs 2. -/
  hinderungInNachweisfrist : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 2 Z 1, § 24c Abs 1 Z 1: Untersuchungen in der Schwangerschaft und erste des Kindes, bei Beantragung nachgewiesen.
    @key p7/abs2/z1
    @key p24c/abs1/z1 -/
def z1Erfuellt (n : Nachweise) : Bool := n.z1Vorgenommen && n.z1NachweisBeiAntrag

/-- § 7 Abs 2 Z 2, § 24c Abs 1 Z 2: Die zweite bis fünfte Untersuchung des Kindes bis zur Vollendung des 14. Lebensmonats vorgenommen
    und spätestens bis zur Vollendung des 15. Lebensmonats nachgewiesen.
    @key p7/abs2/z2
    @key p24c/abs1/z2 -/
def z2Erfuellt (n : Nachweise) : Bool :=
  match n.untersuchung2bis5AlterMonate, n.nachweis2bis5AlterMonate with
  | some u, some m => decide (u ≤ 14) && decide (m ≤ 15)
  | _, _ => false

/-- § 7 Abs 2 Satz 1, § 24c Abs 1 Satz 1: Anspruch in voller Höhe besteht nur, wenn beide Ziffern erfüllt sind.
    @key p7/abs2/satz1
    @key p24c/abs1/satz1 -/
def abs2Erfuellt (n : Nachweise) : Bool := z1Erfuellt n && z2Erfuellt n

/-- § 7 Abs 4, § 24c Abs 3: Ist der Nachweis erfolgreich elektronisch erfolgt, entfällt die Nachweispflicht, sofern der
    Krankenversicherungsträger nichts Gegenteiliges mitteilt.
    @key p7/abs4
    @key p24c/abs3 -/
def nachweispflichtEntfaellt (n : Nachweise) : Bool := n.elektronischNachgewiesen && !n.gegenteiligeInformation

/-- § 7 Abs 3 Z 2, § 24c Abs 2 Z 2: Nachgebrachte Nachweise bis spätestens zur Vollendung des 18. Lebensmonats. Nach dem Wortlaut
    genügt jeder bis dahin nachgebrachte Nachweis, nach OGH RS0134872 nur der für rechtzeitig vorgenommene Untersuchungen.
    Der Nachweis zu den Untersuchungen der Z 1 (Schwangerschaft und erste Untersuchung des Kindes) kann ebenfalls bis zur Vollendung des
    18. Lebensmonats nachgebracht werden; die Untersuchung selbst muss vorgenommen sein.
    @key p7/abs3/z2
    @key p24c/abs2/z2 -/
def nachbringenGenuegt (a : Auslegung) (n : Nachweise) : Bool :=
  (n.z1Vorgenommen &&
    (n.z1NachweisBeiAntrag ||
      match n.z1NachweisSpaetAlterMonate with
      | some m => decide (m ≤ 18)
      | none => false)) &&
  match n.untersuchung2bis5AlterMonate, n.nachweis2bis5AlterMonate with
  | some u, some m => decide (m ≤ 18) && (decide (a = .wortlaut) || decide (u ≤ 14))
  | _, _ => false

/-- § 7 Abs 3 Z 1, § 24c Abs 2 Z 1: Vornahme oder Nachweis unterbleiben nur aus Gründen, die nicht von den Eltern zu vertreten sind.
    Nach OGH RS0133739 müssen die Hinderungsgründe innerhalb der Nachweisfrist bestehen.
    @key p7/abs3/z1
    @key p24c/abs2/z1 -/
def unverschuldet (a : Auslegung) (n : Nachweise) : Wertung :=
  match a with
  | .wortlaut => n.nichtZuVertreten
  | .rechtsprechung => if n.hinderungInNachweisfrist then n.nichtZuVertreten else .nein

/-- § 7 Abs 3 Satz 1, § 24c Abs 2 Satz 1: Ungeachtet des Abs 2 besteht Anspruch in voller Höhe, wenn Z 1 oder Z 2 zutrifft.
    @key p7/abs3/satz1
    @key p24c/abs2/satz1 -/
def ausnahme (a : Auslegung) (n : Nachweise) : Wertung :=
  Wertung.oder (unverschuldet a n) (Wertung.ofBool (nachbringenGenuegt a n))

/-- Anspruch in voller Höhe: Abs 2 erfüllt, Nachweispflicht entfallen oder eine Ausnahme des Abs 3. Fehlt alles, ist das ein
    „nein“; ist die Wertung des Vertretenmüssens offen und nichts anderes entscheidet, ist es „offen“. -/
def vollerAnspruch (a : Auslegung) (n : Nachweise) : Wertung :=
  Wertung.oder (Wertung.ofBool (abs2Erfuellt n || nachweispflichtEntfaellt n)) (ausnahme a n)

/-- Befund: Was nach Abs 2 rechtzeitig nachgewiesen ist, genügt auch nach Abs 3 Z 2; `vollerAnspruch` führt Abs 2 trotzdem eigens an,
    weil Abs 2 die Regel und Abs 3 die Ausnahme ist (gleichwertige Mutation `abs2Erfuellt` gegen `nachweispflichtEntfaellt`). -/
theorem abs2_impliziert_nachbringen (a : Auslegung) (n : Nachweise) (h : abs2Erfuellt n = true) :
    nachbringenGenuegt a n = true := by
  unfold abs2Erfuellt z1Erfuellt z2Erfuellt at h
  unfold nachbringenGenuegt
  cases a <;> cases hu : n.untersuchung2bis5AlterMonate <;> cases hm : n.nachweis2bis5AlterMonate <;>
    simp_all <;> omega

/-- Muster: alle Untersuchungen rechtzeitig vorgenommen und nachgewiesen. -/
def musterVollstaendig : Nachweise :=
  ⟨true, true, none, some 14, some 15, false, false, .nein, true⟩

/-- Muster: nichts nachgewiesen, kein Hinderungsgrund. -/
def musterNichts : Nachweise :=
  ⟨false, false, none, none, none, false, false, .nein, false⟩

/-- Befund: Voller Anspruch bei vollständigem Nachweis, „nein“ bei fehlendem; „offen“ bei offenem Vertretenmüssen. -/
theorem voller_anspruch_beispiele (a : Auslegung) :
    vollerAnspruch a musterVollstaendig = .ja ∧ vollerAnspruch a musterNichts = .nein ∧
    vollerAnspruch a { musterNichts with nichtZuVertreten := .offen, hinderungInNachweisfrist := true } = .offen ∧
    vollerAnspruch a { musterNichts with nichtZuVertreten := .ja, hinderungInNachweisfrist := true } = .ja ∧
    vollerAnspruch a { musterVollstaendig with z1NachweisBeiAntrag := false } = .nein ∧
    vollerAnspruch a { musterVollstaendig with z1NachweisBeiAntrag := false, z1NachweisSpaetAlterMonate := some 18 } = .ja ∧
    vollerAnspruch a { musterVollstaendig with z1NachweisBeiAntrag := false, z1NachweisSpaetAlterMonate := some 19 } = .nein ∧
    vollerAnspruch a { musterVollstaendig with z1Vorgenommen := false, z1NachweisBeiAntrag := false, z1NachweisSpaetAlterMonate := some 17 } = .nein ∧
    vollerAnspruch a { musterVollstaendig with untersuchung2bis5AlterMonate := none } = .nein ∧
    vollerAnspruch a { musterVollstaendig with nachweis2bis5AlterMonate := none } = .nein := by
  cases a <;> decide

/-- Befund: Grenzfälle: 14 Monate bei der Vornahme und 15 beim Nachweis genügen, 15 und 16 nicht; nachgebracht bis zum 18. Monat. -/
theorem fristen_grenzfaelle :
    z2Erfuellt ⟨true, true, none, some 14, some 15, false, false, .nein, false⟩ = true ∧
    z2Erfuellt ⟨true, true, none, some 15, some 15, false, false, .nein, false⟩ = false ∧
    z2Erfuellt ⟨true, true, none, some 14, some 16, false, false, .nein, false⟩ = false ∧
    nachbringenGenuegt .rechtsprechung ⟨true, true, none, some 14, some 18, false, false, .nein, false⟩ = true ∧
    nachbringenGenuegt .rechtsprechung ⟨true, true, none, some 14, some 19, false, false, .nein, false⟩ = false ∧
    nachbringenGenuegt .wortlaut ⟨true, true, none, some 14, some 19, false, false, .nein, false⟩ = false := by decide

/-- Befund (Spannung): Eine im 16. Lebensmonat vorgenommene und im 17. nachgewiesene Untersuchung genügt nach dem Wortlaut des
    Abs 3 Z 2, nach der Rechtsprechung nicht; wurde sie rechtzeitig vorgenommen, ist die Lesart gleich. -/
theorem lesarten_nachbringen :
    nachbringenGenuegt .wortlaut ⟨true, true, none, some 16, some 17, false, false, .nein, false⟩ = true ∧
    nachbringenGenuegt .rechtsprechung ⟨true, true, none, some 16, some 17, false, false, .nein, false⟩ = false ∧
    nachbringenGenuegt .rechtsprechung ⟨true, true, none, some 14, some 17, false, false, .nein, false⟩ = true ∧
    nachbringenGenuegt .wortlaut ⟨true, true, none, some 14, some 17, false, false, .nein, false⟩ = true ∧
    nachbringenGenuegt .rechtsprechung ⟨true, true, none, some 15, some 17, false, false, .nein, false⟩ = false ∧
    nachbringenGenuegt .wortlaut ⟨true, true, none, some 15, some 17, false, false, .nein, false⟩ = true ∧
    nachbringenGenuegt .wortlaut ⟨true, true, none, none, some 17, false, false, .nein, false⟩ = false := by decide

/-- Befund (Spannung): Ein Hinderungsgrund außerhalb der Nachweisfrist zählt nach dem Wortlaut, nach der Rechtsprechung nicht. -/
theorem lesarten_hinderungsgrund :
    unverschuldet .wortlaut { musterNichts with nichtZuVertreten := .ja, hinderungInNachweisfrist := false } = .ja ∧
    unverschuldet .rechtsprechung { musterNichts with nichtZuVertreten := .ja, hinderungInNachweisfrist := false } = .nein ∧
    unverschuldet .rechtsprechung { musterNichts with nichtZuVertreten := .ja, hinderungInNachweisfrist := true } = .ja ∧
    unverschuldet .rechtsprechung { musterNichts with nichtZuVertreten := .offen, hinderungInNachweisfrist := true } = .offen := by
  decide

/-- Befund: Der elektronische Nachweis genügt ohne gegenteilige Information, mit ihr nicht. -/
theorem elektronischer_nachweis_beispiele (a : Auslegung) :
    vollerAnspruch a { musterNichts with elektronischNachgewiesen := true } = .ja ∧
    vollerAnspruch a { musterNichts with elektronischNachgewiesen := true, gegenteiligeInformation := true } = .nein ∧
    nachweispflichtEntfaellt { musterNichts with elektronischNachgewiesen := true } = true ∧
    nachweispflichtEntfaellt { musterNichts with gegenteiligeInformation := true } = false := by
  cases a <;> decide

/-- Abzug in Cent, wenn der Anspruch nicht in voller Höhe besteht (§ 3 Abs 4, § 24a Abs 4): `none`, wenn offen. -/
def abzugCent (a : Auslegung) (n : Nachweise) : Option Nat :=
  match vollerAnspruch a n with
  | .ja => some (ekpAbzugCent true)
  | .nein => some (ekpAbzugCent false)
  | .offen => none

/-- Befund: Voller Anspruch: kein Abzug; sonst 1 300 Euro; offen: kein Betrag. -/
theorem abzug_stimmt_mit_altem_modul (a : Auslegung) :
    abzugCent a musterVollstaendig = some 0 ∧ abzugCent a musterNichts = some 130000 ∧
    abzugCent a { musterNichts with nichtZuVertreten := .offen, hinderungInNachweisfrist := true } = none := by
  cases a <;> decide

end AustrianLawLean.KBGG.ElternKindPass
