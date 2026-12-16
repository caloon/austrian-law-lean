import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Leitung, Personalsenat, Mitarbeiter, Geschäftsordnung und Referate des Verfassungsgerichtshofes (§§ 3, 3a, 13, 13a, 13b, 14, 16 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 3 (`NOR40270773`), § 3a (`NOR40263281`),
§ 13 (`NOR40034300`), § 13a (`NOR40263287`), § 13b (`NOR40263283`), § 14 (`NOR40147803`), § 16 (`NOR12004570`).

Das Modul erfasst die Vertretung des Präsidenten in der Leitung (§ 3: Vizepräsident, sonst das in Wien anwesende an Jahren älteste Mitglied;
ein Aufenthalt in einem anderen EU-Mitgliedstaat gilt nicht als Verhinderung), die Anhörungspflicht des Personalsenates (§ 13 Abs 2), die
Verlängerung befristeter Dienstverhältnisse der verfassungsrechtlichen Mitarbeiter (§ 13a Abs 2), den Jahresbericht (§ 14 Abs 3) und die
Zuweisung der Rechtssachen (§ 16). Die Urlaubserteilung (§ 9) steht in `AustrianLawLean.VfGG.Amtspflichten`, die Entschädigung des Leiters
des Evidenzbüros (§ 13b Abs 1 Satz 2) in `AustrianLawLean.VfGG.Geldentschaedigung`. Das Evidenzbüro selbst (§ 13b Abs 1 Satz 1 und Abs 2) ist nur zitiert.

Zitate:
* **§ 3 VfGG:**
  * § 3 Abs 1: „Die Leitung des Verfassungsgerichtshofes steht dem Präsidenten zu; er führt den Vorsitz bei den Verhandlungen und Beratungen.“
  * § 3 Abs 2 Satz 1: „Im Fall seiner Verhinderung hat ihn der Vizepräsident zu vertreten.“
  * § 3 Abs 2 Satz 2: „Ein Aufenthalt in einem anderen Mitgliedstaat der Europäischen Union gilt nicht als Verhinderung.“
  * § 3 Abs 3: „Ist auch der Vizepräsident verhindert, so übernimmt die Leitung das in Wien anwesende an Jahren älteste Mitglied des Verfassungsgerichtshofes.“
  * § 3 Abs 4: „Die Bestimmungen der Abs. 2 und 3 gelten auch, wenn die Stelle des Präsidenten unbesetzt ist.“
  * § 3 Abs 5 Satz 1: „Der Präsident kann dem Vizepräsidenten auch, abgesehen vom Fall des Abs. 2, den Vorsitz bei Verhandlungen und Beratungen übertragen.“
  * § 3 Abs 5 Satz 2: „Der Vizepräsident ist berechtigt, an den Verhandlungen, in denen er nicht den Vorsitz führt, als Stimmführer teilzunehmen.“
* **§ 3a VfGG:**
  * § 3a: „Die §§ 1 bis 14 und 15a bis 16 des Gerichtsorganisationsgesetzes – GOG, RGBl. Nr. 217/1896, gelten sinngemäß mit der Maßgabe, dass die Hausordnung durch Bereitstellung im Internet kundzumachen ist.“
* **§ 13 VfGG:**
  * § 13 Abs 1: „Unbeschadet des Art. 65 Abs. 2 lit. a B-VG werden die Angelegenheiten, die das dem Verfassungsgerichtshof angehörende Verwaltungspersonal und die sachlichen Erfordernisse betreffen, vom Präsidenten geführt.“
  * § 13 Abs 2: „Vor wichtigen Personalmaßnahmen, insbesondere vor Aufnahmen in den Personalstand und vor der Betrauung von Angehörigen des Verwaltungspersonals mit leitenden Funktionen, ist der aus dem Präsidenten, dem Vizepräsidenten und den ständigen Referenten des Verfassungsgerichtshofes bestehende Personalsenat zu hören.“
* **§ 13a VfGG:**
  * § 13a Abs 1 Satz 1: „Die Mitglieder des Verfassungsgerichtshofes werden bei der Ausübung ihres Amtes von verfassungsrechtlichen Mitarbeiterinnen und Mitarbeitern unterstützt.“
  * § 13a Abs 1 Satz 2: „Diese müssen das Studium der Rechtswissenschaften abgeschlossen haben.“
  * § 13a Abs 2 Satz 1: „Ein auf bestimmte Zeit eingegangenes Dienstverhältnis einer verfassungsrechtlichen Mitarbeiterin bzw. eines verfassungsrechtlichen Mitarbeiters verlängert sich um Zeiten eines Beschäftigungsverbotes gemäß den §§ 3 bis 5 des Mutterschutzgesetzes 1979 – MSchG, BGBl. Nr. 221/1979, und um Zeiten einer Karenz gemäß dem MSchG bzw. dem Väter-Karenzgesetz – VKG, BGBl. Nr. 651/1989.“
  * § 13a Abs 2 Satz 2: „Eine solche Verlängerung gilt nicht als Verlängerung gemäß § 4 Abs. 4 des Vertragsbedienstetengesetzes 1948 – VBG, BGBl. Nr. 86/1948.“
* **§ 13b VfGG:**
  * § 13b Abs 1 Satz 1: „Beim Verfassungsgerichtshof ist ein Evidenzbüro einzurichten.“
  * § 13b Abs 1 Satz 2: „Betraut der Präsident ein Mitglied des Verfassungsgerichtshofes mit der Leitung des Evidenzbüros, so ist jenes hinsichtlich der geldentschädigungs- und pensionsrechtlichen Ansprüche einem ständigen Referenten gleichgestellt.“
  * § 13b Abs 2: „Dem Evidenzbüro obliegt insbesondere die übersichtliche Erfassung der Erkenntnisse des Verfassungsgerichtshofes, im Bedarfsfall auch der Entscheidungen anderer oberster Gerichte und des einschlägigen Schrifttums.“
* **§ 14 VfGG:**
  * § 14 Abs 1 Satz 1: „Der Verfassungsgerichtshof beschließt seine Geschäftsordnung selbst.“
  * § 14 Abs 1 Satz 2: „Sie ist durch den Bundeskanzler kundzumachen.“
  * § 14 Abs 2: „In der Geschäftsordnung wird auch geregelt, welche Mittel – abgesehen von der Verhängung von Mutwillens- und Ordnungsstrafen nach § 28 – dem Präsidenten bei der Handhabung der Geschäftsordnung und zur Aufrechterhaltung der Ruhe und Ordnung bei den Verhandlungen und Beratungen des Verfassungsgerichtshofes zur Verfügung stehen.“
  * § 14 Abs 3: „Der Verfassungsgerichtshof verfasst nach Abschluss eines jeden Jahres einen Bericht über seine Tätigkeit und die hiebei gesammelten Erfahrungen und teilt diesen Bericht dem Bundeskanzler mit.“
* **§ 16 VfGG:**
  * § 16 Satz 1: „Der Präsident weist jede anfallende Rechtssache einem ständigen Referenten zu.“
  * § 16 Satz 2: „Er kann aber ausnahmsweise auch ein anderes Mitglied des Verfassungsgerichtshofes mit einem Referat betrauen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 3, 3a, 13, 13a, 13b, 14 und 16
VfGG ohne Treffer. Das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt.
Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des VfGH und des VwGH
wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* § 3 Abs 3 nennt das in Wien anwesende „an Jahren älteste“ Mitglied. Bei gleichem Geburtsdatum sagt der Text nichts; das Modell sagt
  `gleichstand`, nicht „irgendeines“. Ob Ersatzmitglieder „Mitglieder“ im Sinn des Abs 3 sind, sagt § 3 nicht (die Eingabe ist die Liste der
  in Wien anwesenden Mitglieder; wer dazugehört, bestimmt der Aufrufer).
* § 3 Abs 5 Satz 2 spricht dem Vizepräsidenten die Teilnahme „als Stimmführer“ zu, wenn er nicht den Vorsitz führt. Daraus folgt, dass der
  Vorsitzende selbst nicht als Stimmführer gezählt wird; das hat Folgen für die Beschlussfähigkeit (`AustrianLawLean.VfGG.Beschlussfaehigkeit`).
* § 16 lässt eine Zuweisung an ein anderes Mitglied „ausnahmsweise“ zu; wann der Ausnahmefall vorliegt, ist eine Wertung (`zulaessigeZuweisung`).

## Befunde

* **Wer leitet (`leitender`):** der Präsident; ist er verhindert oder die Stelle unbesetzt, der Vizepräsident; ist auch dieser verhindert (oder
  unbesetzt, Abs 4), das in Wien anwesende an Jahren älteste Mitglied. Ist niemand in Wien anwesend, sagt § 3 nichts (`nichtGeregelt`), nicht
  „niemand leitet“. Ist eine der beiden Verhinderungen offen, bleibt das Ergebnis offen; ein entschiedenes „nicht verhindert“ des Präsidenten
  entscheidet, auch wenn die Lage des Vizepräsidenten offen ist (feststehend schlägt offen).
* **Der EU-Aufenthalt allein ist keine Verhinderung (`istVerhinderung`, Abs 2 Satz 2):** Der Aufenthalt in einem anderen Mitgliedstaat der EU
  macht den Präsidenten nicht verhindert; ein anderer Grund ist eine Wertung des Aufrufers.
* **Der Vizepräsident kann den Vorsitz auch bei anwesendem Präsidenten übernehmen (`vorsitzFuehrt`, Abs 5 Satz 1):** nur durch Übertragung des
  Präsidenten; ist der Vizepräsident selbst ausgefallen, bleibt der Präsident Vorsitzender, auch bei erklärter Übertragung.
* **Der Personalsenat ist bei den ausdrücklich genannten Maßnahmen immer zu hören (`personalsenatAnzuhoeren`):** bei Aufnahmen in den Personalstand
  und bei der Betrauung mit leitenden Funktionen; bei anderen Maßnahmen nur, wenn sie „wichtig“ sind (Wertung). Der Senat besteht aus dem Präsidenten,
  dem Vizepräsidenten und den ständigen Referenten (`personalsenatGroesse`).
* **Das befristete Dienstverhältnis verlängert sich um Verbotszeiten und Karenzzeiten (`verlaengertesEnde`, § 13a Abs 2):** Die Tage werden
  zusammengezählt; die Verlängerung zählt nicht als Verlängerung nach § 4 Abs 4 VBG (`verlaengerung_ist_keine_vbg_verlaengerung`).
* **Der Jahresbericht kann erst nach Ablauf des Jahres abgeschlossen sein (`berichtAbgeschlossen`, § 14 Abs 3):** am 31. Dezember selbst noch nicht;
  der Paragraph nennt keine Frist für die Mitteilung, das Modell erfindet keine (kein „verspätet“).
* **Zuweisung (`zulaessigeZuweisung`):** an einen ständigen Referenten immer; an ein anderes Mitglied nur ausnahmsweise (Wertung).

**Annahmen:**

* Die Eingabe in Wien anwesende Mitglieder enthält nur Mitglieder, die für die Leitung in Betracht kommen; ob ein Ersatzmitglied dazugehört, entscheidet der Aufrufer.
* Die Tage der Verlängerung nach § 13a Abs 2 sind Kalendertage; § 13a nennt keine andere Einheit.

## Mutationstest

`tools/mutiere.py`: 39 Mutanten, 34 gültig, 31 getötet, 3 überlebt, 5 ungültig. `aeltestesAnwesendes` mit `Datum.le` statt `Datum.lt` wählt bei gleichem Geburtsdatum den späteren statt den früheren Eintrag; da bei gleichem Geburtsdatum der Ältesten ohnehin `gleichstand` herauskommt, ist der Mutant gleichwertig. `berichtAbgeschlossen` mit Monat 13 oder Tag 32 vergleicht dasselbe, weil jeder gültige Tag nach dem 31. Dezember desselben Jahres auch nach diesen Grenzen liegt (gleichwertig für gültige Daten).

## Nicht modelliert

* @nicht-modelliert p3a/t1: Verweisung auf die §§ 1 bis 14 und 15a bis 16 GOG (Sicherheit im Gebäude); der Inhalt steht im GOG, einzige Besonderheit ist die Kundmachung der Hausordnung im Internet ohne messbare Voraussetzung.
* @nicht-modelliert p13/abs1: Zuständigkeitsnorm für Verwaltungspersonal und Sachaufwand (Präsident) ohne Zahl, Frist oder Voraussetzung; der Vorbehalt zu Art 65 Abs 2 lit a B-VG betrifft den Bundespräsidenten und steht in den BVG-Modulen.
* @nicht-modelliert p13a/abs1/satz1: Statusaussage (Unterstützung der Mitglieder durch verfassungsrechtliche Mitarbeiter) ohne Voraussetzung oder Rechenregel; die Qualifikation steht in `mitarbeiterQualifiziert`.
* @nicht-modelliert p13b/abs1/satz1: Organisationspflicht (Evidenzbüro einzurichten) ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert p13b/abs2: Aufgabenbeschreibung des Evidenzbüros ohne prüfbare Größe.
* @nicht-modelliert p14/abs1/satz1: Selbstgeschäftsordnung: Befugnis ohne Voraussetzung oder Frist; der Inhalt der Geschäftsordnung ist nicht Teil des Gesetzes.
* @nicht-modelliert p14/abs1/satz2: Pflicht des Bundeskanzlers zur Kundmachung ohne Frist und ohne Aussage über die Wirksamkeit der Geschäftsordnung; das Modell erfindet keine Rechtsfolge.
* @nicht-modelliert p14/abs2: Verweisung auf die Geschäftsordnung (Mittel des Präsidenten zur Aufrechterhaltung der Ordnung) ohne eigenen Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 3a, 13, 13a, 13b Abs 1 Satz 1 und Abs 2, 14, 16 VfGG (Vertretung des Vorsitzenden, Verhinderung, Personalsenat, Mitarbeiter, Verlängerung nach VBG, Zuweisung) | `leitender_beispiele`, `stimmfuehrer_beispiele`, `verlaengerung_beispiele`

namespace AustrianLawLean.VfGG.Leitung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Leitung (§ 3) -/

/-- Ein Mitglied des Gerichtshofes, das für die Leitung in Betracht kommt: Kennung, Geburtsdatum und Anwesenheit in Wien. -/
structure Mitglied where
  /-- Kennung (nur zur Unterscheidung). -/
  kennung : Nat
  /-- Geburtsdatum („an Jahren älteste“). -/
  geburt : Datum
  /-- Ist das Mitglied in Wien anwesend? -/
  inWienAnwesend : Bool
  deriving DecidableEq, Repr

/-- Gründe, aus denen der Präsident oder der Vizepräsident die Leitung nicht ausübt. -/
inductive Verhinderungsgrund where
  /-- Aufenthalt in einem anderen Mitgliedstaat der Europäischen Union (§ 3 Abs 2 Satz 2). -/
  | aufenthaltEuMitgliedstaat
  /-- Ein anderer Grund; ob er eine Verhinderung ist, ist die Wertung. -/
  | sonstiger (verhindert : Wertung)
  deriving DecidableEq, Repr

/-- **§ 3 Abs 2 Satz 2:** Ein Aufenthalt in einem anderen Mitgliedstaat der Union gilt nicht als Verhinderung (`nein`); bei anderen Gründen
entscheidet die Wertung des Aufrufers.
@key p3/abs2/satz2 -/
def istVerhinderung : Verhinderungsgrund → Wertung
  | .aufenthaltEuMitgliedstaat => .nein
  | .sonstiger w => w

/-- Ob der Präsident (oder Vizepräsident) ausgefallen ist: Eine unbesetzte Stelle steht der Verhinderung gleich (§ 3 Abs 4); sonst entscheidet der
Verhinderungsgrund, ohne Grund ist niemand verhindert.
@key p3/abs4 -/
def ausgefallen (unbesetzt : Bool) (grund : Option Verhinderungsgrund) : Wertung :=
  if unbesetzt then .ja
  else match grund with
    | none => .nein
    | some g => istVerhinderung g

/-- Wer die Leitung übernimmt. -/
inductive Leitender where
  /-- Der Präsident. -/
  | praesident
  /-- Der Vizepräsident. -/
  | vizepraesident
  /-- Das in Wien anwesende an Jahren älteste Mitglied (Kennung). -/
  | aeltestes (kennung : Nat)
  /-- Mehrere Mitglieder haben dasselbe Geburtsdatum; der Text sagt nicht, wer leitet. -/
  | gleichstand
  /-- Kein Mitglied ist in Wien anwesend; der Text sagt nichts. -/
  | nichtGeregelt
  /-- Die Antwort hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Das an Jahren älteste unter den in Wien anwesenden Mitgliedern (§ 3 Abs 3): `aeltestes`, bei gleichem Geburtsdatum der Ältesten `gleichstand`,
ohne anwesendes Mitglied `nichtGeregelt`. -/
def aeltestesAnwesendes (ms : List Mitglied) : Leitender :=
  let da := ms.filter (·.inWienAnwesend)
  match da with
  | [] => .nichtGeregelt
  | m :: rest =>
    let aelt := rest.foldl (fun a x => if Datum.lt x.geburt a.geburt then x else a) m
    let gleichAlt := (da.filter (fun x => x.geburt = aelt.geburt)).length
    if 1 < gleichAlt then .gleichstand else .aeltestes aelt.kennung

/-- **§ 3 Abs 1 bis 4:** Der Präsident leitet und führt den Vorsitz; im Fall seiner Verhinderung vertritt ihn der Vizepräsident (Abs 2), ist auch dieser
verhindert, übernimmt die Leitung das in Wien anwesende an Jahren älteste Mitglied (Abs 3); beides gilt auch bei unbesetzter Stelle (Abs 4).
Ein entschiedenes „nicht verhindert“ entscheidet vor einer offenen Lage des Nachfolgers.
@key p3/abs1
@key p3/abs2/satz1
@key p3/abs3 -/
def leitender (praesidentAusgefallen vizepraesidentAusgefallen : Wertung) (anwesende : List Mitglied) : Leitender :=
  match praesidentAusgefallen with
  | .nein => .praesident
  | .offen => .offen
  | .ja =>
    match vizepraesidentAusgefallen with
    | .nein => .vizepraesident
    | .offen => .offen
    | .ja => aeltestesAnwesendes anwesende

/-- **§ 3 Abs 5 Satz 1:** Der Präsident kann dem Vizepräsidenten auch außerhalb der Verhinderung den Vorsitz bei Verhandlungen und Beratungen
übertragen. Wer den Vorsitz führt: Ist der Präsident ausgefallen, gilt `leitender`; sonst führt der Vizepräsident den Vorsitz, wenn der Präsident
übertragen hat und der Vizepräsident nicht ausgefallen ist, andernfalls der Präsident.
@key p3/abs5/satz1 -/
def vorsitzFuehrt (praesidentAusgefallen vizepraesidentAusgefallen : Wertung) (uebertragen : Bool) (anwesende : List Mitglied) :
    Leitender :=
  match praesidentAusgefallen with
  | .ja => leitender .ja vizepraesidentAusgefallen anwesende
  | .offen => .offen
  | .nein =>
    if uebertragen then
      match vizepraesidentAusgefallen with
      | .nein => .vizepraesident
      | .ja => .praesident
      | .offen => .offen
    else .praesident

/-- **§ 3 Abs 5 Satz 2:** Der Vizepräsident ist berechtigt, an Verhandlungen, in denen er nicht den Vorsitz führt, als Stimmführer
teilzunehmen. Wer den Vorsitz führt, nimmt nicht als Stimmführer teil (Folgerung aus dem Satz; siehe Spannungen).
@key p3/abs5/satz2 -/
def vizepraesidentStimmfuehrer (fuehrtVorsitz : Bool) : Bool := !fuehrtVorsitz

/-! ## Personalsenat und Mitarbeiter (§§ 13, 13a) -/

/-- Maßnahmen im Personalbereich. -/
inductive Personalmassnahme where
  /-- Aufnahme in den Personalstand. -/
  | aufnahmeInPersonalstand
  /-- Betrauung von Angehörigen des Verwaltungspersonals mit leitenden Funktionen. -/
  | betrauungLeitendeFunktion
  /-- Eine andere Maßnahme; `wichtig` ist die Wertung, ob sie „wichtig“ ist. -/
  | sonstige (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- **§ 13 Abs 2:** Vor wichtigen Personalmaßnahmen, insbesondere vor Aufnahmen und vor der Betrauung mit leitenden Funktionen, ist der Personalsenat
zu hören: bei den beiden genannten Maßnahmen immer, bei anderen, wenn sie wichtig sind.
@key p13/abs2 -/
def personalsenatAnzuhoeren : Personalmassnahme → Wertung
  | .aufnahmeInPersonalstand => .ja
  | .betrauungLeitendeFunktion => .ja
  | .sonstige w => w

/-- **§ 13 Abs 2 (Zusammensetzung):** Der Personalsenat besteht aus dem Präsidenten, dem Vizepräsidenten und den ständigen Referenten.
@key p13/abs2 -/
def personalsenatGroesse (staendigeReferenten : Nat) : Nat := 2 + staendigeReferenten

/-- **§ 13a Abs 1 Satz 2:** Die verfassungsrechtlichen Mitarbeiter müssen das Studium der Rechtswissenschaften abgeschlossen haben.
@key p13a/abs1/satz2 -/
def mitarbeiterQualifiziert (studiumAbgeschlossen : Bool) : Bool := studiumAbgeschlossen

/-- **§ 13a Abs 2 Satz 1:** Ein auf bestimmte Zeit eingegangenes Dienstverhältnis verlängert sich um Zeiten eines Beschäftigungsverbotes (§§ 3 bis 5
MSchG) und einer Karenz (MSchG, VKG): Das neue Ende ist das alte plus die Tage beider Zeiten.
@key p13a/abs2/satz1 -/
def verlaengertesEnde (ende : Datum) (verbotsTage karenzTage : Nat) : Datum := ende.plusTage (verbotsTage + karenzTage)

/-- **§ 13a Abs 2 Satz 2:** Eine solche Verlängerung gilt nicht als Verlängerung nach § 4 Abs 4 VBG.
@key p13a/abs2/satz2 -/
def zaehltAlsVerlaengerungNachVbg : Bool := false

/-! ## Jahresbericht (§ 14 Abs 3) und Zuweisung (§ 16) -/

/-- **§ 14 Abs 3:** Der Bericht über ein Jahr wird „nach Abschluss“ des Jahres verfasst: Er kann am 1. Jänner des Folgejahres abgeschlossen
sein, nicht am 31. Dezember. Mitteilung an den Bundeskanzler (Adressat): eine Frist nennt § 14 nicht.
@key p14/abs3 -/
def berichtAbgeschlossen (jahr : Nat) (tag : Datum) : Bool := Datum.lt ⟨jahr, 12, 31⟩ tag

/-- Wem der Präsident eine Rechtssache zuweist. -/
inductive Referent where
  /-- Einem ständigen Referenten (Regel). -/
  | staendiger
  /-- Einem anderen Mitglied (nur ausnahmsweise). -/
  | anderesMitglied
  deriving DecidableEq, Repr

/-- **§ 16:** Der Präsident weist jede Rechtssache einem ständigen Referenten zu; ein anderes Mitglied nur ausnahmsweise (Wertung).
@key p16/t1/satz1
@key p16/t1/satz2 -/
def zulaessigeZuweisung (r : Referent) (ausnahmefall : Wertung) : Wertung :=
  match r with
  | .staendiger => .ja
  | .anderesMitglied => ausnahmefall

/-! ## Sätze und Beispiele -/

/-- Ein EU-Aufenthalt ist nie Verhinderung; sonstige Gründe laufen durch die Wertung; Unbesetzung geht vor. -/
theorem verhinderung_beispiele :
    istVerhinderung .aufenthaltEuMitgliedstaat = .nein ∧ istVerhinderung (.sonstiger .ja) = .ja ∧
    istVerhinderung (.sonstiger .offen) = .offen ∧ istVerhinderung (.sonstiger .nein) = .nein ∧
    ausgefallen true none = .ja ∧ ausgefallen true (some .aufenthaltEuMitgliedstaat) = .ja ∧ ausgefallen false none = .nein ∧
    ausgefallen false (some .aufenthaltEuMitgliedstaat) = .nein ∧ ausgefallen false (some (.sonstiger .ja)) = .ja := by decide

/-- Der Aufenthalt in einem EU-Mitgliedstaat ändert nichts: Mit und ohne ihn ist der Präsident gleich ausgefallen. -/
theorem eu_aufenthalt_unerheblich (unbesetzt : Bool) :
    ausgefallen unbesetzt (some .aufenthaltEuMitgliedstaat) = ausgefallen unbesetzt none := by
  cases unbesetzt <;> rfl

/-- Der Aufenthalt in einem EU-Mitgliedstaat gilt nicht als Verhinderung: Der Präsident leitet weiter. -/
theorem eu_aufenthalt_praesident_leitet (ms : List Mitglied) :
    leitender (ausgefallen false (some .aufenthaltEuMitgliedstaat)) .ja ms = .praesident := by
  rfl

/-- Beispieldaten: drei Mitglieder, davon eines nicht in Wien. -/
def beispielMitglieder : List Mitglied :=
  [⟨1, ⟨1950, 5, 5⟩, true⟩, ⟨2, ⟨1948, 3, 3⟩, false⟩, ⟨3, ⟨1962, 7, 7⟩, true⟩]

/-- Leitung: alle Ausgänge. Das älteste Mitglied (Kennung 2, 1948) ist nicht in Wien, also leitet Kennung 1 (1950). -/
theorem leitender_beispiele :
    leitender .nein .nein beispielMitglieder = .praesident ∧ leitender .ja .nein beispielMitglieder = .vizepraesident ∧
    leitender .ja .ja beispielMitglieder = .aeltestes 1 ∧ leitender .ja .ja [] = .nichtGeregelt ∧
    leitender .ja .ja [⟨2, ⟨1948, 3, 3⟩, false⟩] = .nichtGeregelt ∧
    leitender .ja .ja [⟨1, ⟨1950, 5, 5⟩, true⟩, ⟨4, ⟨1950, 5, 5⟩, true⟩] = .gleichstand ∧
    leitender .ja .ja [⟨1, ⟨1950, 5, 5⟩, true⟩, ⟨4, ⟨1951, 5, 5⟩, true⟩] = .aeltestes 1 ∧
    leitender .offen .ja beispielMitglieder = .offen ∧ leitender .ja .offen beispielMitglieder = .offen ∧
    leitender .nein .offen beispielMitglieder = .praesident := by decide

/-- Der Präsident leitet, sobald feststeht, dass er nicht ausgefallen ist, gleichgültig, wie es um den Vizepräsidenten steht. -/
theorem praesident_leitet (v : Wertung) (ms : List Mitglied) : leitender .nein v ms = .praesident := rfl

/-- Der Vizepräsident übernimmt, sobald feststeht, dass der Präsident, nicht aber er ausgefallen ist. -/
theorem vizepraesident_vertritt (ms : List Mitglied) : leitender .ja .nein ms = .vizepraesident := rfl

/-- Vorsitz bei Übertragung: Der Präsident überträgt, der Vizepräsident führt; ohne Übertragung oder bei Ausfall des Vizepräsidenten bleibt der Präsident;
fällt der Präsident aus, gilt die Leitung des § 3 Abs 2 und 3. -/
theorem vorsitz_beispiele :
    vorsitzFuehrt .nein .nein true beispielMitglieder = .vizepraesident ∧ vorsitzFuehrt .nein .nein false beispielMitglieder = .praesident ∧
    vorsitzFuehrt .nein .ja true beispielMitglieder = .praesident ∧ vorsitzFuehrt .nein .offen true beispielMitglieder = .offen ∧
    vorsitzFuehrt .nein .offen false beispielMitglieder = .praesident ∧ vorsitzFuehrt .ja .nein true beispielMitglieder = .vizepraesident ∧
    vorsitzFuehrt .ja .ja false beispielMitglieder = .aeltestes 1 ∧ vorsitzFuehrt .offen .nein true beispielMitglieder = .offen := by decide

/-- Der Vorsitzende nimmt nicht als Stimmführer teil, der Vizepräsident ohne Vorsitz schon. -/
theorem stimmfuehrer_beispiele : vizepraesidentStimmfuehrer true = false ∧ vizepraesidentStimmfuehrer false = true := by decide

/-- Personalsenat: Die ausdrücklichen Maßnahmen verlangen immer die Anhörung, die anderen nur nach der Wertung. -/
theorem personalsenat_beispiele :
    personalsenatAnzuhoeren .aufnahmeInPersonalstand = .ja ∧ personalsenatAnzuhoeren .betrauungLeitendeFunktion = .ja ∧
    personalsenatAnzuhoeren (.sonstige .ja) = .ja ∧ personalsenatAnzuhoeren (.sonstige .nein) = .nein ∧
    personalsenatAnzuhoeren (.sonstige .offen) = .offen ∧ personalsenatGroesse 0 = 2 ∧ personalsenatGroesse 6 = 8 := by decide

/-- Mitarbeiter: Ohne abgeschlossenes Studium nicht qualifiziert. -/
theorem mitarbeiter_beispiele : mitarbeiterQualifiziert true = true ∧ mitarbeiterQualifiziert false = false := by decide

/-- Verlängerung: 30 Tage Beschäftigungsverbot und 60 Tage Karenz verlängern ein Ende am 30. 6. 2027 auf den 28. 9. 2027; ohne Zeiten bleibt
es beim Ende. -/
theorem verlaengerung_beispiele :
    verlaengertesEnde ⟨2027, 6, 30⟩ 30 60 = ⟨2027, 9, 28⟩ ∧ verlaengertesEnde ⟨2027, 6, 30⟩ 0 0 = ⟨2027, 6, 30⟩ ∧
    verlaengertesEnde ⟨2027, 6, 30⟩ 1 0 = ⟨2027, 7, 1⟩ ∧ verlaengertesEnde ⟨2027, 6, 30⟩ 0 1 = ⟨2027, 7, 1⟩ := by decide +kernel

/-- Die Verlängerung zählt nicht als Verlängerung nach § 4 Abs 4 VBG. -/
theorem verlaengerung_ist_keine_vbg_verlaengerung : zaehltAlsVerlaengerungNachVbg = false := rfl

/-- Der Bericht über 2026 kann am 31. 12. 2026 noch nicht abgeschlossen sein, am 1. 1. 2027 schon; ein früherer Tag nie. -/
theorem bericht_grenzen :
    berichtAbgeschlossen 2026 ⟨2026, 12, 31⟩ = false ∧ berichtAbgeschlossen 2026 ⟨2027, 1, 1⟩ = true ∧
    berichtAbgeschlossen 2026 ⟨2026, 12, 30⟩ = false ∧ berichtAbgeschlossen 2026 ⟨2027, 6, 1⟩ = true := by decide

/-- Zuweisung: Der ständige Referent ist immer zulässig, ein anderes Mitglied nur im Ausnahmefall. -/
theorem zuweisung_beispiele :
    zulaessigeZuweisung .staendiger .nein = .ja ∧ zulaessigeZuweisung .staendiger .offen = .ja ∧
    zulaessigeZuweisung .anderesMitglied .ja = .ja ∧ zulaessigeZuweisung .anderesMitglied .nein = .nein ∧
    zulaessigeZuweisung .anderesMitglied .offen = .offen := by decide

end AustrianLawLean.VfGG.Leitung
