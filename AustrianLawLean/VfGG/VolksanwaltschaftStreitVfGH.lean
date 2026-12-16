import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Meinungsverschiedenheiten über die Zuständigkeit der Volksanwaltschaft (Art 148f und Art 148i B-VG; §§ 89 bis 93 VfGG)

@@EIN
Das Modul erfasst den Abschnitt N des VfGG: Antragsrecht (§ 89 Abs 1) und Antragsfrist von vier Wochen mit ihrem je nach Seite verschiedenen Beginn (Abs 2), die Mitteilung des Antrags an die Gegenseite (Abs 3), den Aufschub der Amtshandlung der Volksanwaltschaft (§ 90),
die Parteien (§ 91), die Soll-Frist von sechs Monaten für das Erkenntnis und die Zustellung (§ 92) und die sinngemäße Anwendung auf Meinungsverschiedenheiten der Volksanwaltschaft mit einer Landesregierung und eines Landesvolksanwalts mit der Landesregierung (§ 93 Z 1 und 2).
Die Bausteine (`Regelung`, `Einbringung`, `fristgerechtAblauf`) stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 89 (`NOR40201333`), § 90 (`NOR40045962`), § 91 (`NOR40045963`), § 92 (`NOR40045964`), § 93 (`NOR40095773`).



Zitate:
* **§ 89 VfGG:**
  * § 89 Abs 1: „Bei Meinungsverschiedenheiten zwischen der Volksanwaltschaft und der Bundesregierung oder einem Bundesminister über die Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit der Volksanwaltschaft regeln, kann die Bundesregierung oder die Volksanwaltschaft den Antrag auf Entscheidung durch den Verfassungsgerichtshof stellen.“
  * § 89 Abs 2 Satz 1: „Der Antrag ist binnen der Frist von vier Wochen zu stellen.“
  * § 89 Abs 2 Satz 2: „Diese Frist beginnt für die Bundesregierung mit Ablauf des Tages, an dem sie amtlich Kenntnis davon erhält, dass die Volksanwaltschaft ihre Zuständigkeit zu einer in Angriff genommenen oder von ihr beabsichtigten Amtshandlung entgegen dem Einspruch der Bundesregierung oder des zuständigen Bundesministers für sich in Anspruch nimmt und auf der Fortsetzung der begonnenen oder auf dem Vollzug der beabsichtigten Amtshandlung besteht; für die Volksanwaltschaft beginnt die Frist mit Ablauf des Tages, an dem sie amtlich Kenntnis von der endgültigen ablehnenden Stellungnahme der Bundesregierung erhält oder an dem sie am Vollzug der strittigen Amtshandlung mit Kenntnis der Bundesregierung behindert wird.“
  * § 89 Abs 3: „Die antragstellende Bundesregierung hat den Antrag sofort der Volksanwaltschaft mitzuteilen, die antragstellende Volksanwaltschaft der Bundesregierung.“
* **§ 90 VfGG:**
  * § 90: „Die Anrufung des Verfassungsgerichtshofes hat den Aufschub oder die Unterbrechung der Amtshandlung der Volksanwaltschaft bis zur Entscheidung durch den Verfassungsgerichtshof zur Folge.“
* **§ 91 VfGG:**
  * § 91: „Parteien des Verfahrens sind die Bundesregierung und die Volksanwaltschaft.“
* **§ 92 VfGG:**
  * § 92: „Das Erkenntnis des Verfassungsgerichtshofes ist tunlichst binnen sechs Monaten nach Einlangen des Antrages zu fällen und sowohl der Bundesregierung als auch der Volksanwaltschaft zuzustellen.“
* **§ 93 VfGG:**
  * § 93 Satz 1: „Die vorstehenden Bestimmungen sind sinngemäß anzuwenden auf Verfahren bei Meinungsverschiedenheiten“
  * § 93 Z 1: „zwischen der Volksanwaltschaft und einer Landesregierung oder einem Mitglied der Landesregierung über die Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit der Volksanwaltschaft regeln (Art. 148i Abs. 1 B-VG);“
  * § 93 Z 2: „zwischen einem Landesvolksanwalt und der Landesregierung oder einem Mitglied der Landesregierung über die Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit des Landesvolksanwalts regeln (Art. 148i Abs. 2 B-VG).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): §§ 89 bis 93 VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 89 Abs 1 nennt als Streitparteien die Bundesregierung „oder“ einen Bundesminister einerseits und die Volksanwaltschaft andererseits, als Antragsteller aber nur „die Bundesregierung oder die Volksanwaltschaft“. Ein Bundesminister allein ist danach nicht antragsberechtigt (Antragsrecht `nichtBegruendet`).
  § 91 nennt als Parteien nur die Bundesregierung und die Volksanwaltschaft.
* § 93 ordnet an: „Die vorstehenden Bestimmungen sind sinngemäß anzuwenden“ auf die Landesfälle. Das Modell liest sinngemäß: Landesregierung wie Bundesregierung, Landesvolksanwalt wie Volksanwaltschaft; ob die Mitglieder der Landesregierung antrags- oder parteifähig sind, sagt der Text nicht (`offen`).
* § 89 Abs 2 Satz 2 nennt für die Volksanwaltschaft zwei Anlässe für den Fristbeginn („oder“): Kenntnis der endgültigen ablehnenden Stellungnahme der Bundesregierung oder Behinderung am Vollzug der strittigen Amtshandlung. Treffen beide zu, sagt der Text nicht, welcher gilt; das Modell nimmt den früheren (`fristbeginn`).
* § 89 Abs 2 Satz 2: Die Frist beginnt „mit Ablauf des Tages“ der Kenntnis; das Modell führt zwei Lesarten: den Kenntnistag als Ereignistag nach § 125 Abs 1 ZPO (er zählt nicht mit) oder als Beginntag der Frist (wie `FristberechnungVfGH.Beginn`); die vier Wochen sind nach Wochen bestimmt (Ende am gleich benannten Wochentag), ein freies Ende wird nach § 126 Abs 2 ZPO über § 35 VfGG verschoben
  oder nicht. Wo die Lesarten auseinandergehen, ist die Rechtzeitigkeit `offen`.
  Vor Eintritt des Anlasses beginnt die Frist nicht; für einen früheren Antrag sagt der Text nichts (`fristbeginn` liefert `none`, `antragRechtzeitig` dann `offen`).
* § 90: Der Aufschub dauert „bis zur Entscheidung“; was nach der Entscheidung gilt, sagt der Satz nicht (`Aufschub.nichtGeregelt`).
* § 92 sagt „tunlichst binnen sechs Monaten“: eine Soll-Frist ohne Rechtsfolge. Das Modell prüft nur, ob die Entscheidung innerhalb von sechs Kalendermonaten nach dem Einlangen liegt, und verschiebt das Ende nicht (die Frist ist kein Fristende, bis zu dem eine Partei eine Handlung vornehmen muss; ob § 126 ZPO auf sie anzuwenden wäre, sagt der Text nicht).

## Befunde

* **Antragsrecht (`antragsrecht`):** Bundesregierung und Volksanwaltschaft; im Landesfall (§ 93) Landesregierung und Volksanwaltschaft beziehungsweise Landesvolksanwalt.
* **Frist (`antragRechtzeitig`):** vier Wochen; für die Regierung ab Kenntnis der Inanspruchnahme der Zuständigkeit entgegen dem Einspruch, für die Volksanwaltschaft ab Kenntnis der ablehnenden Stellungnahme oder der Behinderung; ein Ende auf einem Samstag rückt nach der Hauptlesart auf den Montag; zwischen den Lesarten (Kenntnistag als Ereignistag oder als Beginn, mit und ohne Verschiebung) ist das Ergebnis `offen`; bei Aufgabe zur Post zählt der Tag der Aufgabe.
* **Mitteilung (`mitteilungsempfaenger`):** Die antragstellende Bundesregierung teilt der Volksanwaltschaft mit und umgekehrt.
* **Aufschub (`aufschubDerAmtshandlung`):** ab Anrufung bis zur Entscheidung.
* **Parteien (`parteistellung`):** Bundesregierung und Volksanwaltschaft; ihnen ist das Erkenntnis zuzustellen (`zuzustellenAn`); ist die Parteistellung offen (§ 93: Mitglieder der Landesregierung), ist auch die Zustellung `offen`.
* **Soll-Frist (`sollfristEnde`):** sechs Monate ab Einlangen; Monatsende wird abgeschnitten (31. 8. plus sechs Monate ist der 28. 2.).

**Annahmen:**

* Zeiten sind ganze Tage; „sinngemäß“ (§ 93) wird wie oben gelesen. Die Streitfälle der §§ 89 und 93 sind Eingaben (`Streitfall`).

## Mutationstest

`tools/mutiere.py`: 62 Mutanten, 48 gültig, 47 getötet, 1 überlebt, 14 ungültig. Der Überlebende vertauscht in `antragRechtzeitig` die Anlässe `kenntnisStellungnahme` und `behinderung` beim Aufruf von `fristbeginn`, das für die Volksanwaltschaft das Minimum bildet (symmetrisch): gleichwertig.
Sätze ohne brechenden Mutanten: `zustellung_offen_wenn_partei_offen`; Definitionen ohne gültigen Mutanten: `innerhalbSollfrist`. Handmutanten, alle getötet: `zuzustellenAn` mit `nichtGeregelt` statt `offen` bricht `partei_zustellung_beispiele` und `zustellung_offen_wenn_partei_offen`;
`innerhalbSollfrist` mit `Datum.lt` statt `Datum.le` bricht `sollfrist_beispiele`; `antragRechtzeitig` mit nur einer Lesart des Beginns bricht `volksanwaltschaft_antragsfrist_beispiele`.

## Nicht modelliert

* keine: alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89 bis 93 VfGG (Meinungsverschiedenheiten über die Zuständigkeit der Volksanwaltschaft: Antragsrecht, Vierwochenfrist, Mitteilung, Aufschub, Parteien, Soll-Frist von sechs Monaten, Landesfälle) | `antragsrecht_beispiele`, `parteistellung_gleich_antragsrecht`, `fristbeginn_beispiele`, `volksanwaltschaft_antragsfrist_beispiele`, `mitteilung_wechselseitig`, `sollfrist_beispiele`

namespace AustrianLawLean.VfGG.VolksanwaltschaftStreitVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Einbringung fristgerechtAblauf)

/-! ## Streitfälle, Antragsrecht und Parteien (§ 89 Abs 1, § 91, § 93) -/

/-- Um welche Meinungsverschiedenheit es geht. -/
inductive Streitfall where
  /-- Volksanwaltschaft gegen Bundesregierung oder Bundesminister, über die Zuständigkeit der Volksanwaltschaft (§ 89, Art 148f B-VG). -/
  | volksanwaltschaftGegenBund
  /-- Volksanwaltschaft gegen Landesregierung oder ein Mitglied (§ 93 Z 1, Art 148i Abs 1 B-VG). -/
  | volksanwaltschaftGegenLandesregierung
  /-- Landesvolksanwalt gegen Landesregierung oder ein Mitglied (§ 93 Z 2, Art 148i Abs 2 B-VG). -/
  | landesvolksanwaltGegenLandesregierung
  /-- Jede andere Meinungsverschiedenheit. -/
  | anderer
  deriving DecidableEq, Repr

/-- Wer beteiligt sein kann. -/
inductive Antragsteller where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Die Volksanwaltschaft. -/
  | volksanwaltschaft
  /-- Ein Bundesminister. -/
  | bundesminister
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Ein Mitglied der Landesregierung. -/
  | mitgliedLandesregierung
  /-- Ein Landesvolksanwalt. -/
  | landesvolksanwalt
  deriving DecidableEq, Repr

/-- Ob ein Antragsrecht besteht. -/
inductive Antragsrecht where
  /-- Der Text gibt das Antragsrecht. -/
  | berechtigt
  /-- Der Text gibt es nicht. -/
  | nichtBegruendet
  /-- Der Text sagt nicht, ob es besteht (sinngemäße Anwendung). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 89 Abs 1 und § 93 Z 1 und 2:** Bei Meinungsverschiedenheiten zwischen der Volksanwaltschaft und der Bundesregierung oder einem Bundesminister über die Auslegung der Bestimmungen, die die Zuständigkeit der Volksanwaltschaft regeln, kann die Bundesregierung oder die Volksanwaltschaft den Antrag
auf Entscheidung durch den Verfassungsgerichtshof stellen; ein Bundesminister allein nicht. Sinngemäß in den Landesfällen: Landesregierung und Volksanwaltschaft (Z 1), Landesregierung und Landesvolksanwalt (Z 2); die Mitglieder der Landesregierung offen.
@key p89/abs1
@key p93/t1/satz1
@key p93/z1
@key p93/z2 -/
def antragsrecht (s : Streitfall) (a : Antragsteller) : Antragsrecht :=
  match s with
  | .volksanwaltschaftGegenBund =>
    match a with
    | .bundesregierung => .berechtigt
    | .volksanwaltschaft => .berechtigt
    | _ => .nichtBegruendet
  | .volksanwaltschaftGegenLandesregierung =>
    match a with
    | .landesregierung => .berechtigt
    | .volksanwaltschaft => .berechtigt
    | .mitgliedLandesregierung => .offen
    | _ => .nichtBegruendet
  | .landesvolksanwaltGegenLandesregierung =>
    match a with
    | .landesregierung => .berechtigt
    | .landesvolksanwalt => .berechtigt
    | .mitgliedLandesregierung => .offen
    | _ => .nichtBegruendet
  | .anderer => .nichtBegruendet

/-- **§ 91:** Parteien des Verfahrens sind die Bundesregierung und die Volksanwaltschaft (abschließend gelesen: andere nicht); sinngemäß in den Landesfällen wie das Antragsrecht.
Die Tabelle ist unabhängig vom Antragsrecht angeschrieben (§ 91 und § 89 Abs 1 sind getrennte Stellen); dass beide übereinstimmen, zeigt der Satz `parteistellung_gleich_antragsrecht`.
@key p91/t1 -/
def parteistellung (s : Streitfall) (a : Antragsteller) : Wertung :=
  match s with
  | .volksanwaltschaftGegenBund =>
    match a with
    | .bundesregierung | .volksanwaltschaft => .ja
    | _ => .nein
  | .volksanwaltschaftGegenLandesregierung =>
    match a with
    | .landesregierung | .volksanwaltschaft => .ja
    | .mitgliedLandesregierung => .offen
    | _ => .nein
  | .landesvolksanwaltGegenLandesregierung =>
    match a with
    | .landesregierung | .landesvolksanwalt => .ja
    | .mitgliedLandesregierung => .offen
    | _ => .nein
  | .anderer => .nein

/-! ## Antragsfrist und Mitteilung (§ 89 Abs 2 und 3) -/

/-- Auf welcher Seite der Antragsteller steht: auf der der Regierung (Bundes- oder Landesregierung) oder der Volksanwaltschaft (Volksanwaltschaft oder Landesvolksanwalt). -/
inductive Seite where
  /-- Die Regierungsseite. -/
  | regierung
  /-- Die Seite der Volksanwaltschaft. -/
  | volksanwalt
  deriving DecidableEq, Repr

/-- Die Seite eines Antragstellers (Bundesminister und Mitglieder der Landesregierung haben nach dem Text keine eigene Frist). -/
def seite (a : Antragsteller) : Option Seite :=
  match a with
  | .bundesregierung => some .regierung
  | .landesregierung => some .regierung
  | .volksanwaltschaft => some .volksanwalt
  | .landesvolksanwalt => some .volksanwalt
  | _ => none

/-- **§ 89 Abs 2 Satz 2:** Die Frist beginnt für die Bundesregierung mit Ablauf des Tages, an dem sie amtlich Kenntnis davon erhält, dass die Volksanwaltschaft ihre Zuständigkeit entgegen dem Einspruch in Anspruch nimmt und auf der Fortsetzung der Amtshandlung besteht (`kenntnisInanspruchnahme`);
für die Volksanwaltschaft mit Ablauf des Tages, an dem sie amtlich Kenntnis von der endgültigen ablehnenden Stellungnahme der Bundesregierung erhält (`kenntnisStellungnahme`) oder an dem sie am Vollzug mit Kenntnis der Bundesregierung behindert wird (`behinderung`): der frühere der beiden Tage.
Ohne Anlass beginnt die Frist nicht (`none`).
@key p89/abs2/satz2 -/
def fristbeginn (a : Antragsteller) (kenntnisInanspruchnahme kenntnisStellungnahme behinderung : Option Tag) : Option Tag :=
  match seite a with
  | none => none
  | some .regierung => kenntnisInanspruchnahme
  | some .volksanwalt =>
    match kenntnisStellungnahme, behinderung with
    | some x, some y => some (min x y)
    | some x, none => some x
    | none, some y => some y
    | none, none => none

/-- **§ 89 Abs 2 Satz 1:** Der Antrag ist binnen der Frist von vier Wochen zu stellen (nach Wochen bestimmt, § 35 VfGG, § 125 Abs 2 und § 126 Abs 2 ZPO). Die Frist beginnt „mit Ablauf des Tages“ der Kenntnis: Der Kenntnistag zählt als Ereignistag oder als Beginn (zwei Lesarten),
und das Ende wird nach § 126 Abs 2 ZPO verschoben oder nicht (`fristgerechtAblauf`); gehen die Lesarten auseinander, ist es `offen`. Beginnt die Frist (noch) nicht, sagt der Text nichts (`offen`).
@key p89/abs2/satz1 -/
def antragRechtzeitig (k : Fristkalender) (a : Antragsteller) (kenntnisInanspruchnahme kenntnisStellungnahme behinderung : Option Tag) (b : Einbringung) : Wertung :=
  match fristbeginn a kenntnisInanspruchnahme kenntnisStellungnahme behinderung with
  | none => .offen
  | some beginn => fristgerechtAblauf k beginn 4 b

/-- **§ 89 Abs 3:** Die antragstellende Bundesregierung hat den Antrag sofort der Volksanwaltschaft mitzuteilen, die antragstellende Volksanwaltschaft der Bundesregierung. Für andere Antragsteller sagt der Absatz nichts (`none`).
@key p89/abs3 -/
def mitteilungsempfaenger (a : Antragsteller) : Option Antragsteller :=
  match a with
  | .bundesregierung => some .volksanwaltschaft
  | .volksanwaltschaft => some .bundesregierung
  | _ => none

/-! ## Aufschub, Soll-Frist und Zustellung (§§ 90 und 92) -/

/-- Ob die Amtshandlung aufgeschoben ist. -/
inductive Aufschub where
  /-- Die Amtshandlung der Volksanwaltschaft ist aufgeschoben oder unterbrochen. -/
  | aufgeschoben
  /-- Der Satz sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 90:** Die Anrufung des Verfassungsgerichtshofes hat den Aufschub oder die Unterbrechung der Amtshandlung der Volksanwaltschaft bis zur Entscheidung durch den Verfassungsgerichtshof zur Folge: ab der Anrufung bis zur Entscheidung; danach und ohne Anrufung sagt der Satz nichts.
@key p90/t1 -/
def aufschubDerAmtshandlung (angerufen entschieden : Bool) : Aufschub :=
  if angerufen && !entschieden then .aufgeschoben else .nichtGeregelt

/-- **§ 92 (Soll-Frist):** Das Erkenntnis ist tunlichst binnen sechs Monaten nach Einlangen des Antrages zu fällen: Ende sechs Kalendermonate nach dem Einlangen (bei fehlendem Tag der letzte des Monats).
@key p92/t1 -/
def sollfristEnde (einlangen : Datum) : Datum := einlangen.plusMonate 6

/-- Ob die Entscheidung innerhalb der Soll-Frist liegt (am Ende der Soll-Frist noch). -/
def innerhalbSollfrist (einlangen entscheidung : Datum) : Bool := entscheidung.le (sollfristEnde einlangen)

/-- Ob das Erkenntnis zuzustellen ist: ja, nichts geregelt (keine Partei) oder offen (die Parteistellung ist offen, § 93). -/
inductive Zustellpflicht where
  /-- Die Zustellung ist angeordnet. -/
  | besteht
  /-- Der Satz sagt dazu nichts. -/
  | nichtGeregelt
  /-- Es hängt von der offenen Parteistellung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 92 (Zustellung):** Das Erkenntnis ist sowohl der Bundesregierung als auch der Volksanwaltschaft zuzustellen: den Parteien; wer keine Partei ist, nennt der Satz nicht.
@key p92/t1 -/
def zuzustellenAn (s : Streitfall) (a : Antragsteller) : Zustellpflicht :=
  match parteistellung s a with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-! ## Sätze -/

/-- **Antragsrecht:** im Bundesfall nur Bundesregierung und Volksanwaltschaft, nicht der Bundesminister; in den Landesfällen sinngemäß; sonst nichts. -/
theorem antragsrecht_beispiele :
    antragsrecht .volksanwaltschaftGegenBund .bundesregierung = .berechtigt ∧ antragsrecht .volksanwaltschaftGegenBund .volksanwaltschaft = .berechtigt ∧
    antragsrecht .volksanwaltschaftGegenBund .bundesminister = .nichtBegruendet ∧ antragsrecht .volksanwaltschaftGegenBund .landesregierung = .nichtBegruendet ∧
    antragsrecht .volksanwaltschaftGegenLandesregierung .landesregierung = .berechtigt ∧ antragsrecht .volksanwaltschaftGegenLandesregierung .volksanwaltschaft = .berechtigt ∧
    antragsrecht .volksanwaltschaftGegenLandesregierung .mitgliedLandesregierung = .offen ∧ antragsrecht .volksanwaltschaftGegenLandesregierung .bundesregierung = .nichtBegruendet ∧
    antragsrecht .landesvolksanwaltGegenLandesregierung .landesregierung = .berechtigt ∧ antragsrecht .landesvolksanwaltGegenLandesregierung .landesvolksanwalt = .berechtigt ∧
    antragsrecht .landesvolksanwaltGegenLandesregierung .mitgliedLandesregierung = .offen ∧ antragsrecht .landesvolksanwaltGegenLandesregierung .volksanwaltschaft = .nichtBegruendet ∧
    antragsrecht .anderer .bundesregierung = .nichtBegruendet := by decide

/-- **Parteien und Zustellung:** wie das Antragsrecht; zugestellt wird nur den Parteien. -/
theorem partei_zustellung_beispiele :
    parteistellung .volksanwaltschaftGegenBund .bundesregierung = .ja ∧ parteistellung .volksanwaltschaftGegenBund .bundesminister = .nein ∧
    parteistellung .volksanwaltschaftGegenLandesregierung .mitgliedLandesregierung = .offen ∧ parteistellung .anderer .volksanwaltschaft = .nein ∧
    zuzustellenAn .volksanwaltschaftGegenBund .bundesregierung = .besteht ∧ zuzustellenAn .volksanwaltschaftGegenBund .volksanwaltschaft = .besteht ∧
    zuzustellenAn .volksanwaltschaftGegenBund .bundesminister = .nichtGeregelt ∧ zuzustellenAn .volksanwaltschaftGegenLandesregierung .mitgliedLandesregierung = .offen ∧
    zuzustellenAn .landesvolksanwaltGegenLandesregierung .landesvolksanwalt = .besteht := by decide

/-- Die beiden getrennt angeschriebenen Tabellen (§ 89 Abs 1 mit § 93 und § 91) stimmen in jedem Fall überein: Partei ist, wer antragsberechtigt ist; keine Partei, wer es nicht ist; offen ist beides zugleich. Das ist eine Lesart des Textes (§ 91 nennt die Parteien,
§ 89 die Antragsteller), keine ausdrückliche Anordnung. -/
theorem parteistellung_gleich_antragsrecht (s : Streitfall) (a : Antragsteller) :
    (parteistellung s a = .ja ↔ antragsrecht s a = .berechtigt) ∧ (parteistellung s a = .nein ↔ antragsrecht s a = .nichtBegruendet) ∧
    (parteistellung s a = .offen ↔ antragsrecht s a = .offen) := by
  cases s <;> cases a <;> decide

/-- Wo die Parteistellung offen ist, ist auch die Zustellung offen: Die offene Parteistellung wird nicht zu „nicht geregelt“. -/
theorem zustellung_offen_wenn_partei_offen (s : Streitfall) (a : Antragsteller) (h : parteistellung s a = .offen) :
    zuzustellenAn s a = .offen := by
  unfold zuzustellenAn
  simp [h]

/-- **Fristbeginn:** Regierungsseite aus der Kenntnis der Inanspruchnahme; Volksanwaltschaft aus dem früheren der beiden Anlässe; Bundesminister keiner; ohne Anlass keiner. -/
theorem fristbeginn_beispiele :
    fristbeginn .bundesregierung (some 5) (some 1) (some 2) = some 5 ∧ fristbeginn .bundesregierung none (some 1) (some 2) = none ∧
    fristbeginn .landesregierung (some 5) none none = some 5 ∧
    fristbeginn .volksanwaltschaft (some 9) (some 7) (some 3) = some 3 ∧ fristbeginn .volksanwaltschaft none (some 3) (some 7) = some 3 ∧
    fristbeginn .volksanwaltschaft none (some 7) none = some 7 ∧ fristbeginn .landesvolksanwalt none none (some 4) = some 4 ∧
    fristbeginn .volksanwaltschaft (some 9) none none = none ∧ fristbeginn .bundesminister (some 5) (some 1) (some 2) = none ∧
    fristbeginn .mitgliedLandesregierung (some 5) (some 1) (some 2) = none := by decide

/-- **Antragsfrist** (Beispielkalender): Kenntnis der Bundesregierung am Mittwoch, 4. 11. 2026: die vier Wochen enden am Mittwoch, 2. 12. 2026 (`ja`), beginnt die Frist erst am Tag nach der Kenntnis, am 3. 12. (`offen` am 3. 12., danach `nein`); Kenntnis am Samstag, 7. 11. 2026: Ende rechnerisch Samstag, 5. 12.,
verschoben auf Montag, 7. 12. 2026 (`ja` bis 5. 12., `offen` bis 7. 12., danach `nein`); Volksanwaltschaft ab dem früheren Anlass; bei Aufgabe zur Post zählt die Aufgabe; ohne Anlass offen. -/
theorem volksanwaltschaft_antragsfrist_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    antragRechtzeitig k .bundesregierung (some (t 2026 11 4)) none none ⟨false, 0, t 2026 12 2⟩ = .ja ∧
    antragRechtzeitig k .bundesregierung (some (t 2026 11 4)) none none ⟨false, 0, t 2026 12 3⟩ = .offen ∧
    antragRechtzeitig k .bundesregierung (some (t 2026 11 4)) none none ⟨false, 0, t 2026 12 4⟩ = .nein ∧
    antragRechtzeitig k .bundesregierung (some (t 2026 11 7)) none none ⟨false, 0, t 2026 12 5⟩ = .ja ∧
    antragRechtzeitig k .bundesregierung (some (t 2026 11 7)) none none ⟨false, 0, t 2026 12 7⟩ = .offen ∧
    antragRechtzeitig k .bundesregierung (some (t 2026 11 7)) none none ⟨false, 0, t 2026 12 8⟩ = .nein ∧
    antragRechtzeitig k .volksanwaltschaft none (some (t 2026 11 10)) (some (t 2026 11 4)) ⟨false, 0, t 2026 12 2⟩ = .ja ∧
    antragRechtzeitig k .volksanwaltschaft none (some (t 2026 11 10)) (some (t 2026 11 4)) ⟨false, 0, t 2026 12 3⟩ = .offen ∧
    antragRechtzeitig k .bundesregierung (some (t 2026 11 4)) none none ⟨true, t 2026 12 2, t 2026 12 5⟩ = .ja ∧
    antragRechtzeitig k .bundesregierung none none none ⟨false, 0, t 2026 12 2⟩ = .offen ∧
    antragRechtzeitig k .bundesminister (some (t 2026 11 4)) none none ⟨false, 0, t 2026 12 2⟩ = .offen := by decide

/-- **Mitteilung:** wechselseitig; sonst keine Aussage. -/
theorem mitteilung_beispiele :
    mitteilungsempfaenger .bundesregierung = some .volksanwaltschaft ∧ mitteilungsempfaenger .volksanwaltschaft = some .bundesregierung ∧
    mitteilungsempfaenger .bundesminister = none ∧ mitteilungsempfaenger .landesregierung = none := by decide

/-- Die Mitteilung ist wechselseitig: Der Empfänger der Mitteilung der Bundesregierung teilt der Bundesregierung mit. -/
theorem mitteilung_wechselseitig :
    (mitteilungsempfaenger .bundesregierung).bind mitteilungsempfaenger = some .bundesregierung ∧
    (mitteilungsempfaenger .volksanwaltschaft).bind mitteilungsempfaenger = some .volksanwaltschaft := by decide

/-- **Aufschub:** ab Anrufung bis zur Entscheidung; vorher und nachher nichts. -/
theorem aufschub_beispiele :
    aufschubDerAmtshandlung true false = .aufgeschoben ∧ aufschubDerAmtshandlung true true = .nichtGeregelt ∧
    aufschubDerAmtshandlung false false = .nichtGeregelt ∧ aufschubDerAmtshandlung false true = .nichtGeregelt := by decide

/-- **Soll-Frist:** Einlangen am 31. 8. 2026: Ende 28. 2. 2027 (Monatsende abgeschnitten); am Ende noch innerhalb, am Tag danach nicht; Einlangen am 4. 11. 2026: Ende 4. 5. 2027. -/
theorem sollfrist_beispiele :
    sollfristEnde ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ ∧ sollfristEnde ⟨2026, 11, 4⟩ = ⟨2027, 5, 4⟩ ∧
    innerhalbSollfrist ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = true ∧ innerhalbSollfrist ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = false ∧
    innerhalbSollfrist ⟨2026, 11, 4⟩ ⟨2027, 5, 4⟩ = true ∧ innerhalbSollfrist ⟨2026, 11, 4⟩ ⟨2027, 5, 5⟩ = false ∧
    innerhalbSollfrist ⟨2026, 11, 4⟩ ⟨2026, 11, 4⟩ = true := by decide

end AustrianLawLean.VfGG.VolksanwaltschaftStreitVfGH
