import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Anklagen gegen oberste Organe (Art 142 und 143 B-VG): Erhebung, Voruntersuchung und Vorbereitung der Verhandlung (§§ 72 bis 77 VfGG)

@@EIN
Das Modul erfasst den Abschnitt K des VfGG bis zum Beginn der Verhandlung: die Erhebung der Anklage (§ 72: Übermittlung der beglaubigten Abschrift des Protokolls durch den Vertretungskörper, Einbringung durch den Bundeskanzler bei der Bundesregierung, Beilage
des Ministerratsprotokolls), den Inhalt der Anklageschrift bei Art 143 B-VG (§ 73), die Voruntersuchung (§ 74: Reihenfolge, Untersuchungsrichter, Entbindung von der Geheimhaltung, Einstellung bei Zurückziehung), die Anordnung der Verhandlung mit der
Vorbereitungsfrist von wenigstens zwei Wochen und die Ladungen (§ 75), den Ausschluss des Untersuchungsrichters (§ 76) und den Ausschluss der Öffentlichkeit (§ 77). Die Frist des § 80 und die Verhandlung selbst (§§ 78 bis 81) stehen in
`AustrianLawLean.VfGG.AnklageVerhandlungVfGH`; die Bausteine (`Regelung`, `Pflichtlage`, `Sperre`, `Ladung`) stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 72 (`NOR40166686`), § 73 (`NOR40147864`), § 74 (`NOR40270778`), § 75 (`NOR40147865`), § 76 (`NOR12004630`), § 77 (`NOR12004631`).



Zitate:
* **§ 72 VfGG:**
  * § 72 Abs 1: „Die von der Bundesversammlung, von dem Nationalrat oder von einem Landtag beschlossenen Anklagen werden beim Verfassungsgerichtshof durch Übermittlung einer beglaubigten Abschrift des Protokolls über die Sitzung erhoben, in der der Anklagebeschluss gefasst worden ist.“
  * § 72 Abs 2: „Der betreffende Vertretungskörper hat zugleich die Mitglieder zu bezeichnen, die mit der Vertretung der Anklage vor dem Verfassungsgerichtshof beauftragt sind.“
  * § 72 Abs 3 Satz 1: „Die von der Bundesregierung beschlossenen Anklagen sind vom Bundeskanzler einzubringen.“
  * § 72 Abs 3 Satz 2: „Der Anklage muss die beglaubigte Abschrift der Stellen des Ministerratsprotokolls beigelegt werden, aus denen der Beschluss der Bundesregierung auf Erhebung der Anklage hervorgeht.“
  * § 72 Abs 3 Satz 3: „Dies gilt sinngemäß auch für den Fall der nachträglichen Ausdehnung der Anklage auf ein nach Art. 103 Abs. 2 B-VG mit Angelegenheiten der mittelbaren Bundesverwaltung befasstes Mitglied der Landesregierung.“
* **§ 73 VfGG:**
  * § 73: „Wird eine Anklage auch gemäß Art. 143 B-VG erhoben, so sind in der Anklageschrift die dem Beschuldigten zur Last gelegten strafbaren Handlungen nach allen ihren gesetzlichen, die Anwendung eines bestimmten Strafsatzes bedingenden Merkmalen, ihre gesetzliche Benennung und die Stellen des Strafgesetzes, deren Anwendung beantragt wird, anzuführen.“
* **§ 74 VfGG:**
  * § 74 Abs 1: „Der Anordnung der öffentlichen mündlichen Verhandlung hat eine Voruntersuchung voranzugehen.“
  * § 74 Abs 2: „Diese Voruntersuchung führt ein vom Präsidenten aus den Mitgliedern des Verfassungsgerichtshofes bestellter Untersuchungsrichter.“
  * § 74 Abs 3: „Öffentlich Bedienstete sind bei ihrer Vernehmung durch den Untersuchungsrichter und in der öffentlichen mündlichen Verhandlung von einer gesetzlichen Pflicht zur Geheimhaltung entbunden.“
  * § 74 Abs 4: „Die Untersuchung ist mit tunlichster Beschleunigung durchzuführen.“
  * § 74 Abs 5 Satz 1: „Die Voruntersuchung ist einzustellen, wenn der Vertretungskörper (die Vertretungskörper) oder die Bundesregierung ihre Anklage zurückziehen.“
  * § 74 Abs 5 Satz 2: „Hierüber entscheidet der Verfassungsgerichtshof in nichtöffentlicher Sitzung.“
* **§ 75 VfGG:**
  * § 75 Abs 1: „Nach geschlossener Voruntersuchung legt der Untersuchungsrichter die Akten dem Präsidenten vor, der die öffentliche mündliche Verhandlung anzuordnen hat.“
  * § 75 Abs 2: „Der Tag der öffentlichen mündlichen Verhandlung ist derart zu bestimmen, dass dem Angeklagten insoweit er nicht selbst eine Abkürzung begehrt, zur Vorbereitung seiner Verteidigung eine Frist von wenigstens zwei Wochen bleibt.“
  * § 75 Abs 3: „Zur öffentlichen mündlichen Verhandlung sind sowohl der Angeklagte als auch dessen Verteidiger sowie die mit der Vertretung der Anklage Beauftragten zu laden.“
* **§ 76 VfGG:**
  * § 76: „Der Untersuchungsrichter ist von der Mitwirkung bei der öffentlichen mündlichen Verhandlung ausgeschlossen.“
* **§ 77 VfGG:**
  * § 77: „Die Öffentlichkeit der mündlichen Verhandlung darf nur wegen Gefährdung der Sicherheit des Staates ausgeschlossen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): §§ 72 bis 77 VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 72 Abs 3 Satz 3 sagt, „Dies“ gelte sinngemäß auch für die nachträgliche Ausdehnung der Anklage auf ein Mitglied der Landesregierung. Ob sich „Dies“ nur auf die Beilage nach Satz 2 oder auch auf die Einbringung durch den Bundeskanzler (Satz 1) bezieht, sagt der Text nicht. Das Modell nimmt an, dass es die Beilage betrifft (`beilage`) und dass die Ausdehnung von der Bundesregierung ausgeht.
* § 74 Abs 1 verlangt, dass die Voruntersuchung der Anordnung der Verhandlung „voranzugehen“ hat. Ob sie vollständig geschlossen sein muss (§ 75 Abs 1 spricht von „geschlossener Voruntersuchung“) oder eine eingestellte genügt, sagt der Text nicht: Das Modell sperrt die Anordnung, solange die Voruntersuchung nicht geschlossen ist, und sagt sonst nichts (`verhandlungAnordenbar`).
* § 74 Abs 5 Satz 1 stellt die Voruntersuchung bei Zurückziehung der Anklage ein; für die Zeit nach Schluss der Voruntersuchung sagt der Satz nichts (`naechsterSchritt`).
* § 75 Abs 2: Von wann die Frist von „wenigstens zwei Wochen“ läuft, sagt der Satz nicht (Anordnung, Ladung oder Zustellung), und ob der Verhandlungstag selbst schon zur Frist zählt. Das Modell rechnet vom Tag, den der Aufrufer nennt (der Tag, von dem die Frist ausgeht, also Anordnung, Ladung oder Zustellung), und führt die beiden Lesarten als Wertung:
  Verhandlung mindestens 15 Tage danach: `ja`; genau 14 Tage danach: `offen`; früher: `nein` (`vorbereitungsfrist`).
* § 77: „nur wegen Gefährdung der Sicherheit des Staates“ lässt für andere Gründe keinen Ausschluss; die Gefährdung selbst ist eine Wertung.

## Befunde

* **Erhebung (`erhebungsweg`):** Bundesversammlung, Nationalrat und Landtag erheben durch die beglaubigte Abschrift des Sitzungsprotokolls, die Bundesregierung durch den Bundeskanzler.
* **Beilage (`beilage`):** Die Anklage der Bundesregierung braucht die beglaubigte Abschrift der Stellen des Ministerratsprotokolls; dasselbe gilt (nach der Annahme oben) für die nachträgliche Ausdehnung.
* **Inhalt (`anklageschrift`):** Bei Anklage auch nach Art 143 B-VG müssen die strafbaren Handlungen mit allen Merkmalen, die gesetzliche Benennung und die Stellen des Strafgesetzes angeführt sein.
* **Voruntersuchung (`verhandlungAnordenbar`, `naechsterSchritt`):** Solange sie läuft, ist die Anordnung gesperrt; nach Schluss legt der Untersuchungsrichter die Akten vor, der Präsident ordnet an. Zieht der Vertretungskörper oder die Bundesregierung die Anklage zurück, ist sie in nichtöffentlicher Sitzung einzustellen.
* **Vorbereitungsfrist (`vorbereitungsfrist`):** Auf Verlangen des Angeklagten darf sie unterschritten werden; sonst `ja` ab 15 Tagen, `offen` bei genau 14, `nein` darunter.
* **Ladung (`ladung75`):** Der Angeklagte, der Verteidiger und die Vertreter der Anklage sind zu laden; der Untersuchungsrichter wirkt an der Verhandlung nicht mit (`mitwirkung`).
* **Öffentlichkeit (`oeffentlichkeitAusschliessbar`):** nur wegen Gefährdung der Sicherheit des Staates.

**Annahmen:**

* Zeiten sind ganze Tage. Die Vorbereitungsfrist des § 75 Abs 2 ist ein Mindestabstand vor der Verhandlung, keine Frist zur Vornahme einer Handlung durch eine Partei: Ihr Ende wird deshalb nicht nach § 126 Abs 2 ZPO verschoben (sie wird vom Verhandlungstag zurückgerechnet).
* Die Zuständigkeit des Präsidenten und des Untersuchungsrichters wird so geführt, wie der Text sie nennt; die Zusammensetzung des Gerichtshofes steht in anderen Modulen.

## Mutationstest

`tools/mutiere.py`: 53 Mutanten, 49 gültig, 49 getötet, 0 überlebt, 4 ungültig. Sätze ohne brechenden Mutanten: `zurueckziehung_nach_schluss` (die Mutationsarten ändern keinen Zweig der Fallunterscheidung `naechsterSchritt` so, dass die Zurückziehung nach Schluss wirkt).
Definitionen ohne gültigen Mutanten: `ladung75`. Handmutanten, alle getötet: `ladung75` ohne Ladung des Verteidigers bricht `ladung_mitwirkung_beispiele`, mit Ladung des Untersuchungsrichters ebenso; `naechsterSchritt` mit Einstellung auch nach Schluss der Voruntersuchung bricht `verlauf_beispiele` und `zurueckziehung_nach_schluss`.

## Nicht modelliert

* @nicht-modelliert p74/abs4: Programmsatz („mit tunlichster Beschleunigung“) ohne messbare Größe oder Frist; „tunlichst“ ist eine Wertung ohne Maßstab im Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72 bis 77 VfGG (Anklagen nach Art 142 und 143 B-VG: Erhebung, Beilage, Anklageschrift, Voruntersuchung, Vorbereitungsfrist von zwei Wochen in zwei Lesarten, Ladung, Ausschluss der Öffentlichkeit) | `formpflichten_beispiele`, `anklageschrift_alle_drei`, `verlauf_beispiele`, `zurueckziehung_nach_schluss`, `vorbereitungsfrist_grenzen`, `vorbereitungsfrist_lesarten`, `anderer_grund_nie`

namespace AustrianLawLean.VfGG.AnklageErhebungVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Pflichtlage Sperre Ladung)

/-! ## Erhebung der Anklage (§ 72) und Anklageschrift (§ 73) -/

/-- Wer die Anklage beschlossen hat. -/
inductive Anklagender where
  /-- Die Bundesversammlung. -/
  | bundesversammlung
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Ein Landtag. -/
  | landtag
  /-- Die Bundesregierung. -/
  | bundesregierung
  deriving DecidableEq, Repr

/-- Wie die Anklage erhoben wird. -/
inductive Erhebungsweg where
  /-- Übermittlung einer beglaubigten Abschrift des Protokolls über die Sitzung, in der der Anklagebeschluss gefasst wurde. -/
  | protokollabschrift
  /-- Einbringung durch den Bundeskanzler. -/
  | durchBundeskanzler
  deriving DecidableEq, Repr

/-- **§ 72 Abs 1 und Abs 3 Satz 1:** Die von der Bundesversammlung, vom Nationalrat oder von einem Landtag beschlossenen Anklagen werden durch Übermittlung einer beglaubigten Abschrift des Sitzungsprotokolls erhoben;
die von der Bundesregierung beschlossenen sind vom Bundeskanzler einzubringen.
@key p72/abs1
@key p72/abs3/satz1 -/
def erhebungsweg (a : Anklagender) : Erhebungsweg :=
  match a with
  | .bundesversammlung => .protokollabschrift
  | .nationalrat => .protokollabschrift
  | .landtag => .protokollabschrift
  | .bundesregierung => .durchBundeskanzler

/-- **§ 72 Abs 2:** Der Vertretungskörper hat zugleich die Mitglieder zu bezeichnen, die mit der Vertretung der Anklage vor dem Verfassungsgerichtshof beauftragt sind. Die Bundesregierung ist kein Vertretungskörper im Sinn des Absatzes (keine Pflicht aus Abs 2).
@key p72/abs2 -/
def vertreterBezeichnung (a : Anklagender) (bezeichnet : Bool) : Pflichtlage :=
  match a with
  | .bundesregierung => .keinePflicht
  | _ => if bezeichnet then .erfuellt else .verletzt

/-- Der Anlass der Einbringung. -/
inductive Anlass where
  /-- Die erste Anklage. -/
  | erstanklage
  /-- Die nachträgliche Ausdehnung auf ein nach Art 103 Abs 2 B-VG mit Angelegenheiten der mittelbaren Bundesverwaltung befasstes Mitglied der Landesregierung. -/
  | ausdehnungAufLandesregierungsmitglied
  deriving DecidableEq, Repr

/-- **§ 72 Abs 3 Satz 2 und 3:** Der Anklage der Bundesregierung muss die beglaubigte Abschrift der Stellen des Ministerratsprotokolls beigelegt werden, aus denen der Beschluss hervorgeht; dies gilt sinngemäß auch für die nachträgliche Ausdehnung
auf ein Mitglied der Landesregierung (Annahme: von der Bundesregierung ausgehend). Bei Anklagen der Vertretungskörper in der Erstanklage sagt Abs 3 nichts.
@key p72/abs3/satz2
@key p72/abs3/satz3 -/
def beilage (a : Anklagender) (anlass : Anlass) (abschriftBeigelegt : Bool) : Pflichtlage :=
  if a = .bundesregierung || anlass = .ausdehnungAufLandesregierungsmitglied then
    if abschriftBeigelegt then .erfuellt else .verletzt
  else .keinePflicht

/-- **§ 73:** Wird eine Anklage auch gemäß Art 143 B-VG erhoben, sind in der Anklageschrift die zur Last gelegten strafbaren Handlungen nach allen ihren gesetzlichen, die Anwendung eines bestimmten Strafsatzes bedingenden Merkmalen,
ihre gesetzliche Benennung und die Stellen des Strafgesetzes, deren Anwendung beantragt wird, anzuführen. Ohne Art 143 B-VG gilt die Pflicht nicht.
@key p73/t1 -/
def anklageschrift (auchNachArt143 merkmale benennung strafgesetzstellen : Bool) : Pflichtlage :=
  if !auchNachArt143 then .keinePflicht
  else if merkmale && benennung && strafgesetzstellen then .erfuellt else .verletzt

/-! ## Voruntersuchung (§ 74) und Anordnung der Verhandlung (§ 75) -/

/-- **§ 74 Abs 1:** Der Anordnung der öffentlichen mündlichen Verhandlung hat eine Voruntersuchung voranzugehen: Solange sie nicht geschlossen ist, ist die Anordnung gesperrt; danach sagt der Absatz nichts.
@key p74/abs1 -/
def verhandlungAnordenbar (voruntersuchungGeschlossen : Bool) : Sperre :=
  if voruntersuchungGeschlossen then .nichtGeregelt else .gesperrt

/-- **§ 74 Abs 2:** Die Voruntersuchung führt ein vom Präsidenten aus den Mitgliedern des Verfassungsgerichtshofes bestellter Untersuchungsrichter: erfüllt, wenn ihn der Präsident bestellt hat und er Mitglied ist.
@key p74/abs2 -/
def bestellungUntersuchungsrichter (vomPraesidentenBestellt ausDenMitgliedern : Bool) : Pflichtlage :=
  if vomPraesidentenBestellt && ausDenMitgliedern then .erfuellt else .verletzt

/-- Wo die Aussage stattfindet. -/
inductive Situation where
  /-- Vernehmung durch den Untersuchungsrichter. -/
  | vernehmungDurchUntersuchungsrichter
  /-- Öffentliche mündliche Verhandlung. -/
  | oeffentlicheVerhandlung
  /-- Jede andere Gelegenheit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 74 Abs 3:** Öffentlich Bedienstete sind bei ihrer Vernehmung durch den Untersuchungsrichter und in der öffentlichen mündlichen Verhandlung von einer gesetzlichen Pflicht zur Geheimhaltung entbunden. Für andere Gelegenheiten und
andere Personen sagt der Absatz nichts.
@key p74/abs3 -/
def entbindungVonGeheimhaltung (oeffentlichBediensteter : Bool) (s : Situation) : Regelung :=
  match s with
  | .sonstige => .nichtGeregelt
  | _ => if oeffentlichBediensteter then .besteht else .nichtGeregelt

/-- Der Stand des Verfahrens vor der Verhandlung. -/
inductive Stand where
  /-- Die Voruntersuchung läuft. -/
  | voruntersuchungLaeuft
  /-- Die Voruntersuchung ist geschlossen, die Akten sind noch nicht dem Präsidenten vorgelegt. -/
  | voruntersuchungGeschlossen
  /-- Die Akten sind dem Präsidenten vorgelegt. -/
  | aktenVorgelegt
  /-- Die Verhandlung ist angeordnet. -/
  | verhandlungAngeordnet
  deriving DecidableEq, Repr

/-- Der nächste Schritt nach dem Text. -/
inductive Schritt where
  /-- Weiter untersuchen (Abs 4: tunlichst beschleunigt). -/
  | weiterUntersuchen
  /-- Der Untersuchungsrichter legt die Akten dem Präsidenten vor (§ 75 Abs 1). -/
  | aktenVorlegen
  /-- Der Präsident ordnet die öffentliche mündliche Verhandlung an (§ 75 Abs 1). -/
  | verhandlungAnordnen
  /-- Der Verfassungsgerichtshof stellt die Voruntersuchung in nichtöffentlicher Sitzung ein (§ 74 Abs 5). -/
  | voruntersuchungEinstellen
  /-- Der Text nennt keinen weiteren Schritt dieses Abschnitts. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 74 Abs 5 und § 75 Abs 1:** Die Voruntersuchung ist einzustellen, wenn der Vertretungskörper oder die Bundesregierung ihre Anklage zurückziehen; darüber entscheidet der Verfassungsgerichtshof in nichtöffentlicher Sitzung.
Nach geschlossener Voruntersuchung legt der Untersuchungsrichter die Akten dem Präsidenten vor, der die Verhandlung anzuordnen hat. Zurückziehung nach Schluss der Voruntersuchung regelt Abs 5 nicht.
@key p74/abs5/satz1
@key p74/abs5/satz2
@key p75/abs1 -/
def naechsterSchritt (s : Stand) (anklageZurueckgezogen : Bool) : Schritt :=
  match s with
  | .voruntersuchungLaeuft => if anklageZurueckgezogen then .voruntersuchungEinstellen else .weiterUntersuchen
  | .voruntersuchungGeschlossen => .aktenVorlegen
  | .aktenVorgelegt => .verhandlungAnordnen
  | .verhandlungAngeordnet => .keiner

/-- **§ 75 Abs 2:** Der Tag der Verhandlung ist so zu bestimmen, dass dem Angeklagten, soweit er nicht selbst eine Abkürzung begehrt, zur Vorbereitung eine Frist von wenigstens zwei Wochen bleibt. Lesarten (Spannung oben):
Verhandlung frühestens 15 Tage nach `ausgang` (die Frist endet vor dem Verhandlungstag): `ja`; genau 14 Tage: `offen`; früher: `nein`. Begehrt der Angeklagte die Abkürzung, ist die Mindestfrist kein Maßstab (`ja`).
Die Frist ist ein zurückgerechneter Mindestabstand und wird nicht verschoben.
@key p75/abs2 -/
def vorbereitungsfrist (ausgang verhandlung : Tag) (abkuerzungBegehrt : Bool) : Wertung :=
  if abkuerzungBegehrt then .ja
  else if ausgang + 15 ≤ verhandlung then .ja
  else if ausgang + 14 ≤ verhandlung then .offen
  else .nein

/-- Wer an der Verhandlung beteiligt sein kann. -/
inductive Rolle where
  /-- Der Angeklagte. -/
  | angeklagter
  /-- Der Verteidiger des Angeklagten. -/
  | verteidiger
  /-- Ein mit der Vertretung der Anklage Beauftragter. -/
  | anklagevertreter
  /-- Der Untersuchungsrichter der Voruntersuchung. -/
  | untersuchungsrichter
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 75 Abs 3:** Zur öffentlichen mündlichen Verhandlung sind sowohl der Angeklagte als auch dessen Verteidiger sowie die mit der Vertretung der Anklage Beauftragten zu laden.
@key p75/abs3 -/
def ladung75 (r : Rolle) : Ladung :=
  match r with
  | .angeklagter => .pflicht
  | .verteidiger => .pflicht
  | .anklagevertreter => .pflicht
  | _ => .nichtGeregelt

/-- Ob jemand an der Verhandlung mitwirken darf. -/
inductive Mitwirkung where
  /-- Ausgeschlossen. -/
  | ausgeschlossen
  /-- Der Text sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 76:** Der Untersuchungsrichter ist von der Mitwirkung bei der öffentlichen mündlichen Verhandlung ausgeschlossen.
@key p76/t1 -/
def mitwirkung (r : Rolle) : Mitwirkung :=
  match r with
  | .untersuchungsrichter => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Aus welchem Grund die Öffentlichkeit ausgeschlossen werden soll. -/
inductive Ausschlussgrund where
  /-- Gefährdung der Sicherheit des Staates. -/
  | sicherheitDesStaates
  /-- Jeder andere Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- **§ 77:** Die Öffentlichkeit der mündlichen Verhandlung darf nur wegen Gefährdung der Sicherheit des Staates ausgeschlossen werden. Aus jedem anderen Grund ist der Ausschluss unzulässig (`nein`, das Wort „nur“ trägt den Umkehrschluss);
aus Gründen der Staatssicherheit hängt er von der Wertung der Gefährdung ab.
@key p77/t1 -/
def oeffentlichkeitAusschliessbar (g : Ausschlussgrund) (gefaehrdung : Wertung) : Wertung :=
  match g with
  | .sicherheitDesStaates => gefaehrdung
  | .andererGrund => .nein

/-! ## Sätze -/

/-- **Erhebung:** je Anklagender. -/
theorem erhebung_beispiele :
    erhebungsweg .bundesversammlung = .protokollabschrift ∧ erhebungsweg .nationalrat = .protokollabschrift ∧
    erhebungsweg .landtag = .protokollabschrift ∧ erhebungsweg .bundesregierung = .durchBundeskanzler := by decide

/-- **Vertreter, Beilage, Anklageschrift:** Pflichten und ihre Verletzung. Die Bundesregierung bezeichnet keine Vertreter (keine Pflicht aus Abs 2); ihre Anklage und jede Ausdehnung brauchen die Beilage. -/
theorem formpflichten_beispiele :
    vertreterBezeichnung .nationalrat true = .erfuellt ∧ vertreterBezeichnung .landtag false = .verletzt ∧
    vertreterBezeichnung .bundesregierung false = .keinePflicht ∧
    beilage .bundesregierung .erstanklage true = .erfuellt ∧ beilage .bundesregierung .erstanklage false = .verletzt ∧
    beilage .landtag .erstanklage false = .keinePflicht ∧ beilage .landtag .ausdehnungAufLandesregierungsmitglied false = .verletzt ∧
    beilage .bundesregierung .ausdehnungAufLandesregierungsmitglied true = .erfuellt ∧
    anklageschrift false false false false = .keinePflicht ∧ anklageschrift true true true true = .erfuellt ∧
    anklageschrift true false true true = .verletzt ∧ anklageschrift true true false true = .verletzt ∧
    anklageschrift true true true false = .verletzt := by decide

/-- Die Anklageschrift braucht alle drei Angaben: Fehlt eine, ist die Pflicht verletzt. -/
theorem anklageschrift_alle_drei (m b s : Bool) (h : (m && b && s) = false) : anklageschrift true m b s = .verletzt := by
  simp [anklageschrift, h]

/-- **Voruntersuchung:** Anordnung gesperrt, solange sie nicht geschlossen ist; Bestellung nur durch den Präsidenten aus den Mitgliedern; Entbindung nur bei öffentlich Bediensteten in den zwei Situationen. -/
theorem voruntersuchung_beispiele :
    verhandlungAnordenbar false = .gesperrt ∧ verhandlungAnordenbar true = .nichtGeregelt ∧
    bestellungUntersuchungsrichter true true = .erfuellt ∧ bestellungUntersuchungsrichter false true = .verletzt ∧
    bestellungUntersuchungsrichter true false = .verletzt ∧
    entbindungVonGeheimhaltung true .vernehmungDurchUntersuchungsrichter = .besteht ∧
    entbindungVonGeheimhaltung true .oeffentlicheVerhandlung = .besteht ∧
    entbindungVonGeheimhaltung true .sonstige = .nichtGeregelt ∧
    entbindungVonGeheimhaltung false .oeffentlicheVerhandlung = .nichtGeregelt := by decide

/-- **Verlauf:** Laufende Voruntersuchung: weiter untersuchen, bei Zurückziehung einstellen; nach Schluss Aktenvorlage, danach Anordnung; nach Anordnung kein weiterer Schritt. Nach Schluss der Voruntersuchung ändert eine Zurückziehung den Schritt nicht. -/
theorem verlauf_beispiele :
    naechsterSchritt .voruntersuchungLaeuft false = .weiterUntersuchen ∧ naechsterSchritt .voruntersuchungLaeuft true = .voruntersuchungEinstellen ∧
    naechsterSchritt .voruntersuchungGeschlossen false = .aktenVorlegen ∧ naechsterSchritt .voruntersuchungGeschlossen true = .aktenVorlegen ∧
    naechsterSchritt .aktenVorgelegt false = .verhandlungAnordnen ∧ naechsterSchritt .verhandlungAngeordnet true = .keiner := by decide

/-- Eine Zurückziehung nach Schluss der Voruntersuchung stellt nach Abs 5 nichts ein: Der nächste Schritt bleibt derselbe. -/
theorem zurueckziehung_nach_schluss (s : Stand) (h : s ≠ .voruntersuchungLaeuft) :
    naechsterSchritt s true = naechsterSchritt s false := by
  cases s <;> simp_all [naechsterSchritt]

/-- **Vorbereitungsfrist** beidseitig: 14 Tage `offen`, 15 Tage `ja`, 13 Tage `nein`; mit Abkürzung auf Verlangen immer `ja`. -/
theorem vorbereitungsfrist_grenzen :
    vorbereitungsfrist 100 115 false = .ja ∧ vorbereitungsfrist 100 114 false = .offen ∧ vorbereitungsfrist 100 113 false = .nein ∧
    vorbereitungsfrist 100 100 false = .nein ∧ vorbereitungsfrist 100 116 false = .ja ∧
    vorbereitungsfrist 100 101 true = .ja ∧ vorbereitungsfrist 100 100 true = .ja := by decide

/-- Die beiden Lesarten der Vorbereitungsfrist: Die milde (ab 14 Tagen) und die strenge (ab 15 Tagen) unterscheiden sich genau am Tag 14. -/
theorem vorbereitungsfrist_lesarten (a v : Nat) :
    (vorbereitungsfrist a v false = .offen ↔ v = a + 14) := by
  by_cases h1 : a + 15 ≤ v <;> by_cases h2 : a + 14 ≤ v <;> simp [vorbereitungsfrist, h1, h2]
  all_goals omega

/-- **Ladung und Mitwirkung:** Angeklagter, Verteidiger und Anklagevertreter sind zu laden; der Untersuchungsrichter wird nicht geladen und ist ausgeschlossen. -/
theorem ladung_mitwirkung_beispiele :
    ladung75 .angeklagter = .pflicht ∧ ladung75 .verteidiger = .pflicht ∧ ladung75 .anklagevertreter = .pflicht ∧
    ladung75 .untersuchungsrichter = .nichtGeregelt ∧ ladung75 .andere = .nichtGeregelt ∧
    mitwirkung .untersuchungsrichter = .ausgeschlossen ∧ mitwirkung .angeklagter = .nichtGeregelt ∧
    mitwirkung .verteidiger = .nichtGeregelt ∧ mitwirkung .anklagevertreter = .nichtGeregelt ∧ mitwirkung .andere = .nichtGeregelt := by decide

/-- **Öffentlichkeit:** nur bei Gefährdung der Staatssicherheit; andere Gründe nie, auch nicht bei offener Wertung. -/
theorem oeffentlichkeit_beispiele :
    oeffentlichkeitAusschliessbar .sicherheitDesStaates .ja = .ja ∧ oeffentlichkeitAusschliessbar .sicherheitDesStaates .nein = .nein ∧
    oeffentlichkeitAusschliessbar .sicherheitDesStaates .offen = .offen ∧ oeffentlichkeitAusschliessbar .andererGrund .ja = .nein ∧
    oeffentlichkeitAusschliessbar .andererGrund .offen = .nein := by decide

/-- Aus einem anderen Grund als der Sicherheit des Staates ist der Ausschluss nie zulässig, gleich was die Wertung sagt. -/
theorem anderer_grund_nie (w : Wertung) : oeffentlichkeitAusschliessbar .andererGrund w = .nein := rfl

end AustrianLawLean.VfGG.AnklageErhebungVfGH
