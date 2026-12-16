import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Beschwerde gegen Erkenntnisse der Verwaltungsgerichte (Art 144 B-VG): Verfahren, Klaglosstellung, Erkenntnis, Kosten (§§ 83, 84, 86, 87, 88, 88a, 88b VfGG)

@@EIN
Das Modul erfasst, was nach der Einbringung einer Beschwerde nach Art 144 B-VG (§ 82 VfGG, anderes Paket) geschieht: Verlangen auf Ausnahme von der Akteneinsicht (§ 83 Abs 3), Anberaumung der Verhandlung und Ladung der Parteien (§ 84),
Klaglosstellung (§ 86), den Inhalt des Erkenntnisses, die Pflicht zur Herstellung des rechtmäßigen Zustandes und die Abtretung an den Verwaltungsgerichtshof (§ 87), den Ersatz der Prozesskosten (§ 88), die Beschlüsse der Verwaltungsgerichte
(§ 88a) und Beschwerden wegen Verletzung der DSGVO durch den Verfassungsgerichtshof (§ 88b). Art 144 B-VG selbst (Zulässigkeit, Stattgabe, Ablehnung, Abtretung) steht in `AustrianLawLean.BVG.Beschwerde`. Die aufschiebende Wirkung (§ 85) steht in `AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH`, die Musterverfahren (§ 86a) in
`AustrianLawLean.VfGG.MusterverfahrenVfGH`; die Bausteine stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 83 (`NOR40189033`), § 84 (`NOR40147899`), § 86 (`NOR40147873`), § 87 (`NOR40153312`), § 88 (`NOR40147876`), § 88a (`NOR40147877`), § 88b (`NOR40201335`).



Zitate:
* **§ 83 VfGG:**
  * § 83 Abs 2 Satz 1: „Der Verfassungsgerichtshof kann die Parteien auffordern, binnen angemessener Frist weitere schriftliche Äußerungen und Gegenäußerungen zu erstatten.“
  * § 83 Abs 2 Satz 2: „Die Parteien können auch unaufgefordert schriftliche Äußerungen und Gegenäußerungen erstatten.“
  * § 83 Abs 3: „§ 20 Abs. 4 ist sinngemäß mit der Maßgabe anzuwenden, dass die belangte Behörde, soweit sie dies nicht bereits bei Vorlage von Akten an das Verwaltungsgericht getan hat, anlässlich der Vorlage von Akten durch das Verwaltungsgericht an den Verfassungsgerichtshof verlangen kann, dass bestimmte Akten oder Aktenbestandteile im öffentlichen Interesse von der Akteneinsicht ausgenommen werden.“
* **§ 84 VfGG:**
  * § 84 Abs 1: „Nach Einlangen der Gegenschrift und allfälliger Äußerungen und Gegenäußerungen oder nach Ablauf der Fristen und wenn die Behandlung der Beschwerde nicht gemäß § 19 Abs. 3 Z 1 mit Beschluss, der durch eine kurze Angabe der dafür wesentlichen rechtlichen Gesichtspunkte zu begründen und den Parteien zuzustellen ist, abgelehnt wurde, beraumt der Präsident die Verhandlung an.“
  * § 84 Abs 2: „Zu dieser Verhandlung sind die Parteien zu laden.“
* **§ 86 VfGG:**
  * § 86: „Wird vor Schluss der Verhandlung über die Beschwerde der Nachweis erbracht, dass der Beschwerdeführer klaglos gestellt erscheint, so hat der Verfassungsgerichtshof nach Einvernehmung des Beschwerdeführers die Beschwerde als gegenstandslos geworden zu erklären und das Verfahren einzustellen.“
* **§ 87 VfGG:**
  * § 87 Abs 1: „Das Erkenntnis hat auszusprechen, ob der Beschwerdeführer durch das angefochtene Erkenntnis in einem verfassungsgesetzlich gewährleisteten Recht oder wegen Anwendung einer gesetzwidrigen Verordnung, einer gesetzwidrigen Kundmachung über die Wiederverlautbarung eines Gesetzes (Staatsvertrages), eines verfassungswidrigen Gesetzes oder eines rechtswidrigen Staatsvertrages in seinen Rechten verletzt worden ist, und bejahendenfalls das angefochtene Erkenntnis aufzuheben.“
  * § 87 Abs 2: „Wenn der Verfassungsgerichtshof einer Beschwerde stattgegeben hat, sind die Verwaltungsgerichte und die Verwaltungsbehörden verpflichtet, in der betreffenden Rechtssache mit den ihnen zu Gebote stehenden rechtlichen Mitteln unverzüglich den der Rechtsanschauung des Verfassungsgerichtshofes entsprechenden Rechtszustand herzustellen.“
  * § 87 Abs 3: „Lehnt der Verfassungsgerichtshof die Behandlung einer Beschwerde ab oder weist er die Beschwerde ab, so hat, wenn bis dahin ein darauf abzielender Antrag des Beschwerdeführers gestellt worden ist, der Verfassungsgerichtshof, wenn dieser Antrag innerhalb von zwei Wochen nach Zustellung der Entscheidung des Verfassungsgerichtshofes gestellt wird, der Referent, auszusprechen, dass die Beschwerde gemäß Art. 144 Abs. 3 B-VG dem Verwaltungsgerichtshof abgetreten wird.“
* **§ 88 VfGG:**
  * § 88 Satz 1: „Der Partei, die unterliegt oder die den Beschwerdeführer klaglos gestellt hat, kann auf Antrag der Ersatz der Prozesskosten auferlegt werden.“
  * § 88 Satz 2: „Das Gleiche gilt sinngemäß für den Fall, dass der Beschwerdeführer die Beschwerde vor der mündlichen Verhandlung zurückzieht, ohne klaglos gestellt worden zu sein.“
* **§ 88a VfGG:**
  * § 88a Abs 1: „Auf die Beschlüsse der Verwaltungsgerichte sind die für deren Erkenntnisse geltenden Bestimmungen dieses Abschnittes sinngemäß anzuwenden.“
  * § 88a Abs 2 Satz 1: „Eine Beschwerde ist nicht zulässig gegen:“
  * § 88a Abs 2 Z 1: „Aussprüche gemäß § 25a Abs. 1 des Verwaltungsgerichtshofgesetzes 1985 – VwGG, BGBl. Nr. 10/1985;“
  * § 88a Abs 2 Z 2: „Beschlüsse gemäß § 30a Abs. 1, 3, 8 und 9 VwGG;“
  * § 88a Abs 2 Z 3: „Beschlüsse gemäß § 30b Abs. 3 VwGG;“
  * § 88a Abs 2 Z 4: „Beschlüsse gemäß § 61 Abs. 2 VwGG.“
  * § 88a Abs 3 Satz 1: „Gegen verfahrensleitende Beschlüsse ist eine abgesonderte Beschwerde nicht zulässig.“
  * § 88a Abs 3 Satz 2: „Sie können erst in der Beschwerde gegen das die Rechtssache erledigende Erkenntnis angefochten werden.“
* **§ 88b VfGG:**
  * § 88b: „Die §§ 84 und 85 GOG gelten sinngemäß mit der Maßgabe, dass über behauptete Verletzungen solcher Rechte durch den Verfassungsgerichtshof der Gerichtshof in nichtöffentlicher Sitzung durch Beschluss nach den Bestimmungen dieses Bundesgesetzes entscheidet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): § 83, § 84, § 86, § 88, § 88a und § 88b VfGG ohne Treffer, § 87 VfGG zwei Treffer (das heißt bei 0 Treffern nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

Die zwei Rechtssätze, die das RIS unter „VfGG §87“ führt (RS0107362 und RS0107363, beide zu 6Bkd6/94), wurden gelesen und als nicht einschlägig gestrichen: Sie handeln von der Unabhängigkeit des Rechtsanwaltes bei der Berufsausübung (§ 5 RL-BA) und von der Freiheit der
Erwerbsbetätigung, nicht vom Erkenntnis des Verfassungsgerichtshofes über eine Beschwerde gegen ein Erkenntnis eines Verwaltungsgerichtes; warum sie unter dieser Norm geführt werden, ist im Text nicht erkennbar. Sie werden deshalb nicht zitiert.

## Spannungen

**Wortlautfragen:**

* § 87 Abs 3 ist im RIS-Text in sich nicht glatt gebaut („wenn dieser Antrag innerhalb von zwei Wochen nach Zustellung der Entscheidung des Verfassungsgerichtshofes gestellt wird, der Referent, auszusprechen“ nach „der Verfassungsgerichtshof,“). Das Modell liest den Absatz so:
  Ein bis zur Entscheidung gestellter Antrag wird vom Verfassungsgerichtshof (mit der Entscheidung) erledigt, ein innerhalb von zwei Wochen nach der Zustellung gestellter vom Referenten. Für einen Antrag, der nach der Entscheidung, aber vor der Zustellung gestellt wird,
  sagt der Text nichts (`Abtretungsausspruch.offen`). Der Tag der Zustellung zählt für die Frist nicht (§ 125 Abs 1 ZPO über § 35 VfGG); ein Ende auf einem freien Tag rückt nach § 126 Abs 2 ZPO (Hauptlesart); zwischen dem rechnerischen und dem verschobenen Ende ist es `offen`.
* § 86 verlangt, dass der Nachweis „vor Schluss der Verhandlung“ erbracht wird; am selben Tag ist die Reihenfolge nicht erkennbar (`offen`). Ob die Klaglosstellung „erscheint“, ist eine Wertung des Gerichtshofes.
* § 88 Satz 2 regelt das Zurückziehen vor der mündlichen Verhandlung ohne Klaglosstellung „sinngemäß“; das Modell führt es als eigenen Ausgang und sagt nicht, wer die Kosten trägt (der Satz nennt es nicht ausdrücklich; sinngemäß wohl der Beschwerdeführer, Lehrmeinung, nicht belegt).
* § 88a Abs 2 schließt die Beschwerde gegen bestimmte Beschlüsse aus; für andere Beschlüsse verweist Abs 1 nur „sinngemäß“ auf die für Erkenntnisse geltenden Bestimmungen. Was ein „verfahrensleitender“ Beschluss ist (Abs 3), sagt der Text nicht (der Aufrufer ordnet ein).
* § 88a Abs 2 Z 2 nennt die Absätze 1, 3, 8 und 9 des § 30a VwGG; für die übrigen Absätze (2, 4 bis 7) sagt der Text nichts, das Modell führt sie wie andere Beschlüsse (`Beschwerdeweg.wieBeiErkenntnissen`).
* § 83 Satz 1 („Anm.: Abs. 1 aufgehoben“) ist keine geltende Regel.

## Befunde

* **Verlangen (`verlangenAkteneinsicht`):** Die belangte Behörde kann bei der Vorlage der Akten durch das Verwaltungsgericht die Ausnahme von der Akteneinsicht verlangen, soweit sie es nicht schon bei der Vorlage an das Verwaltungsgericht getan hat.
* **Verhandlung (`verhandlungAnzuberaumen`, `ladungDerParteien`):** Der Präsident beraumt an, wenn Gegenschrift und Äußerungen eingelangt oder die Fristen abgelaufen sind und die Behandlung nicht abgelehnt wurde; die Parteien sind zu laden.
* **Klaglosstellung (`klaglosstellung`):** Vor Schluss der Verhandlung nachgewiesen und klaglos erscheinend: nach Einvernehmung des Beschwerdeführers gegenstandslos erklären und einstellen; ohne Einvernehmung zuerst einvernehmen.
* **Erkenntnis (`ausspruch`):** Der Spruch sagt, ob eine Rechtsverletzung (in einem verfassungsgesetzlich gewährleisteten Recht oder wegen Anwendung einer rechtswidrigen Norm) vorliegt, und hebt in diesem Fall auf; stattgebend folgt die Herstellungspflicht (`herstellungspflicht`).
* **Abtretung (`abtretung`):** Antrag bis zur Entscheidung: mit ihr; innerhalb von zwei Wochen nach Zustellung (am letzten Tag noch, am Tag danach nicht mehr): vom Referenten; dazwischen offen.
* **Kosten (`kostenersatz`):** Auf Antrag dem Unterliegenden, der klaglos gestellt hat, oder (sinngemäß) dem, der vor der Verhandlung zurückzieht; ohne Antrag nicht.
* **Beschlüsse der Verwaltungsgerichte (`beschwerdeweg`):** Ausgeschlossen: Aussprüche nach § 25a Abs 1 VwGG und Beschlüsse nach § 30a Abs 1, 3, 8, 9, § 30b Abs 3 und § 61 Abs 2 VwGG; verfahrensleitende Beschlüsse erst mit dem erledigenden Erkenntnis.
* **DSGVO (`dsgvoBeschwerde`):** Über Verletzungen durch den Verfassungsgerichtshof entscheidet er in nichtöffentlicher Sitzung durch Beschluss.

**Annahmen:**

* Zeiten sind ganze Tage; ein Antrag auf Abtretung, der am Tag der Zustellung gestellt wird, ist rechtzeitig (er liegt nicht vor dem Fristbeginn).
* Die Wertungen (Klaglosstellung erscheint, Verletzung eines gewährleisteten Rechts) liefert der Aufrufer.

## Mutationstest

`tools/mutiere.py`: 74 Mutanten, 63 gültig, 61 getötet, 2 überlebt, 11 ungültig. Sätze ohne brechenden Mutanten: keine. Die zwei Überlebenden tauschen die Argumente von `Wertung.und` (`klaglosstellung`) und `Wertung.oder` (`ausspruch`); beide Verknüpfungen sind vertauschbar (kommutativ), die Mutanten sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert p83/t1/satz1: Anmerkung („Abs. 1 aufgehoben durch BGBl. I Nr. 23/2015“), keine geltende Regel.
* @nicht-modelliert p83/abs2/satz1: Befugnis des Gerichtshofes, Parteien zu weiteren Äußerungen „binnen angemessener Frist“ aufzufordern; die Frist ist „angemessen“ (Wertung) und nicht beziffert, es gibt keine Voraussetzung oder Grenze.
* @nicht-modelliert p83/abs2/satz2: Recht der Parteien, auch unaufgefordert Äußerungen und Gegenäußerungen zu erstatten, ohne Voraussetzung, Frist oder Grenze; jede Äußerung ist zulässig (ein Modell hätte nur gleiche Zweige).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83, 84, 86, 87, 88, 88a, 88b VfGG (Beschwerde nach Art 144 B-VG: Akteneinsicht, Verhandlung, Klaglosstellung, Erkenntnis, Herstellung, Abtretung mit Zweiwochenfrist, Kosten, Beschlüsse der Verwaltungsgerichte, DSGVO) | `klaglosstellung_beispiele`, `nach_schluss_nichtGeregelt`, `abtretung_beispiele`, `abtretung_verschiebung`, `beschwerdeweg_beispiele`, `verfahrensleitend_nicht_abgesondert`

namespace AustrianLawLean.VfGG.BeschwerdeVerfahrenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Ladung Einbringung fristgerechtLesarten)

/-! ## Akteneinsicht, Verhandlung und Ladung (§ 83 Abs 3, § 84) -/

/-- **§ 83 Abs 3:** § 20 Abs 4 gilt sinngemäß mit der Maßgabe, dass die belangte Behörde, soweit sie dies nicht bereits bei Vorlage von Akten an das Verwaltungsgericht getan hat, anlässlich der Vorlage durch das Verwaltungsgericht an den
Verfassungsgerichtshof verlangen kann, dass bestimmte Akten oder Aktenbestandteile im öffentlichen Interesse von der Akteneinsicht ausgenommen werden. Das Verlangen besteht, solange sie es nicht schon bei der Vorlage an das Verwaltungsgericht gestellt hat.
@key p83/abs3 -/
def verlangenAkteneinsicht (schonBeiVorlageAnVerwaltungsgerichtGestellt : Bool) : Regelung :=
  if schonBeiVorlageAnVerwaltungsgerichtGestellt then .nichtGeregelt else .besteht

/-- **§ 84 Abs 1:** Nach Einlangen der Gegenschrift und allfälliger Äußerungen und Gegenäußerungen oder nach Ablauf der Fristen, und wenn die Behandlung der Beschwerde nicht gemäß § 19 Abs 3 Z 1 mit Beschluss abgelehnt wurde, beraumt der Präsident die Verhandlung an.
@key p84/abs1 -/
def verhandlungAnzuberaumen (schriftsaetzeEingelangtOderFristenAbgelaufen behandlungAbgelehnt : Bool) : Regelung :=
  if schriftsaetzeEingelangtOderFristenAbgelaufen && !behandlungAbgelehnt then .besteht else .nichtGeregelt

/-- **§ 84 Abs 2:** Zu dieser Verhandlung sind die Parteien zu laden: Ist keine Verhandlung angesetzt, sagt der Absatz nichts.
@key p84/abs2 -/
def ladungDerParteien (verhandlungAngesetzt : Bool) : Ladung :=
  if verhandlungAngesetzt then .pflicht else .nichtGeregelt

/-! ## Klaglosstellung (§ 86) -/

/-- Wie der Verfassungsgerichtshof bei Klaglosstellung vorgeht. -/
inductive Klaglosstellung where
  /-- Die Beschwerde ist als gegenstandslos geworden zu erklären und das Verfahren einzustellen. -/
  | gegenstandslosUndEinstellen
  /-- Zuerst ist der Beschwerdeführer einzuvernehmen. -/
  | zuerstEinvernehmen
  /-- Der Satz greift nicht (zu spät erbracht oder nicht klaglos). -/
  | nichtGeregelt
  /-- Es hängt von einer offenen Wertung (Zeitpunkt am selben Tag oder Klaglosstellung) ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 86:** Wird vor Schluss der Verhandlung über die Beschwerde der Nachweis erbracht, dass der Beschwerdeführer klaglos gestellt erscheint, hat der Verfassungsgerichtshof nach Einvernehmung des Beschwerdeführers die Beschwerde als gegenstandslos geworden zu erklären
und das Verfahren einzustellen. Vor Schluss: der Nachweis an einem früheren Tag; am selben Tag `offen`; danach greift der Satz nicht. Klaglosstellung ist eine Wertung.
@key p86/t1 -/
def klaglosstellung (nachweis schluss : Tag) (klaglosErscheint : Wertung) (beschwerdefuehrerEinvernommen : Bool) : Klaglosstellung :=
  if schluss < nachweis then .nichtGeregelt
  else
    let zeit : Wertung := if nachweis < schluss then .ja else .offen
    match Wertung.und zeit klaglosErscheint with
    | .ja => if beschwerdefuehrerEinvernommen then .gegenstandslosUndEinstellen else .zuerstEinvernehmen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-! ## Erkenntnis, Herstellung und Abtretung (§ 87) -/

/-- Der Inhalt des Erkenntnisses nach Abs 1. -/
inductive Ausspruch where
  /-- Der Beschwerdeführer ist verletzt: Das angefochtene Erkenntnis ist aufzuheben. -/
  | verletztUndAufheben
  /-- Er ist nicht verletzt. -/
  | nichtVerletzt
  /-- Es hängt von offenen Wertungen ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1:** Das Erkenntnis hat auszusprechen, ob der Beschwerdeführer durch das angefochtene Erkenntnis in einem verfassungsgesetzlich gewährleisteten Recht oder wegen Anwendung einer gesetzwidrigen Verordnung, einer gesetzwidrigen Kundmachung,
eines verfassungswidrigen Gesetzes oder eines rechtswidrigen Staatsvertrages in seinen Rechten verletzt worden ist, und bejahendenfalls das angefochtene Erkenntnis aufzuheben. Die Verletzung ist die Verbindung (oder) der beiden Wertungen.
@key p87/abs1 -/
def ausspruch (gewaehrleistetesRecht rechtswidrigeNormAngewendet : Wertung) : Ausspruch :=
  match Wertung.oder gewaehrleistetesRecht rechtswidrigeNormAngewendet with
  | .ja => .verletztUndAufheben
  | .nein => .nichtVerletzt
  | .offen => .offen

/-- **§ 87 Abs 2:** Hat der Verfassungsgerichtshof einer Beschwerde stattgegeben, sind die Verwaltungsgerichte und Verwaltungsbehörden verpflichtet, in der Rechtssache unverzüglich den der Rechtsanschauung des Verfassungsgerichtshofes entsprechenden Rechtszustand herzustellen.
@key p87/abs2 -/
def herstellungspflicht (stattgegeben : Bool) : Regelung :=
  if stattgegeben then .besteht else .nichtGeregelt

/-- Wer die Abtretung an den Verwaltungsgerichtshof ausspricht. -/
inductive Abtretungsausspruch where
  /-- Der Verfassungsgerichtshof spricht aus (Antrag bis zur Entscheidung). -/
  | durchGerichtshof
  /-- Der Referent spricht aus (Antrag innerhalb von zwei Wochen nach der Zustellung). -/
  | durchReferent
  /-- Kein Ausspruch nach Abs 3 (kein Antrag, verspätet oder weder abgelehnt noch abgewiesen). -/
  | keiner
  /-- Der Text sagt nichts (Antrag nach der Entscheidung, aber vor der Zustellung). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 87 Abs 3:** Lehnt der Verfassungsgerichtshof die Behandlung einer Beschwerde ab oder weist er sie ab, ist auszusprechen, dass sie gemäß Art 144 Abs 3 B-VG dem Verwaltungsgerichtshof abgetreten wird, wenn ein darauf abzielender Antrag bis dahin gestellt wurde (Ausspruch
des Gerichtshofes) oder innerhalb von zwei Wochen nach Zustellung der Entscheidung gestellt wird (Ausspruch des Referenten). Die Zweiwochenfrist ist nach Wochen bestimmt (ZPO § 125 Abs 2, § 126 Abs 2 über § 35 VfGG: Hauptlesart mit Verschiebung eines freien Fristendes, Gegenlesart ohne; zwischen den Lesarten `offen`); beim Postweg zählt der Tag der Aufgabe.
@key p87/abs3 -/
def abtretung (k : Fristkalender) (abgelehntOderAbgewiesen : Bool) (antrag : Option Einbringung) (entscheidung zustellung : Tag) : Abtretungsausspruch :=
  if !abgelehntOderAbgewiesen then .keiner
  else
    match antrag with
    | none => .keiner
    | some b =>
      if b.massgeblich ≤ entscheidung then .durchGerichtshof
      else if b.massgeblich < zustellung then .offen
      else
        match fristgerechtLesarten k zustellung 2 b with
        | .ja => .durchReferent
        | .nein => .keiner
        | .offen => .offen

/-! ## Kosten (§ 88) und Beschlüsse der Verwaltungsgerichte (§ 88a) -/

/-- Wie das Verfahren ausging (für den Kostenersatz). -/
inductive Ausgang where
  /-- Die Partei unterliegt (Satz 1). -/
  | unterliegt
  /-- Die Partei hat den Beschwerdeführer klaglos gestellt (Satz 1). -/
  | klaglosGestellt
  /-- Der Beschwerdeführer zieht die Beschwerde vor der mündlichen Verhandlung zurück, ohne klaglos gestellt worden zu sein (Satz 2). -/
  | zurueckgezogenVorVerhandlung
  /-- Jeder andere Ausgang. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ob Prozesskosten auferlegt werden können. -/
inductive Kostenersatz where
  /-- Der Ersatz der Prozesskosten kann auf Antrag auferlegt werden. -/
  | auferlegbar
  /-- Ohne Antrag nicht (der Antrag ist Voraussetzung). -/
  | ohneAntragNicht
  /-- Der Text sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 88:** Der Partei, die unterliegt oder die den Beschwerdeführer klaglos gestellt hat, kann auf Antrag der Ersatz der Prozesskosten auferlegt werden (Satz 1); das Gleiche gilt sinngemäß, wenn der Beschwerdeführer die Beschwerde vor der mündlichen Verhandlung zurückzieht,
ohne klaglos gestellt worden zu sein (Satz 2). Ohne Antrag ist die Auferlegung nicht möglich; für andere Ausgänge sagt der Text nichts. Ob sie auferlegt wird, steht im Ermessen.
@key p88/t1/satz1
@key p88/t1/satz2 -/
def kostenersatz (antrag : Bool) (a : Ausgang) : Kostenersatz :=
  match a with
  | .sonstiger => .nichtGeregelt
  | _ => if antrag then .auferlegbar else .ohneAntragNicht

/-- Die Art des Beschlusses eines Verwaltungsgerichts. -/
inductive Beschlussart where
  /-- Ausspruch gemäß § 25a Abs 1 VwGG. -/
  | ausspruchNach25a
  /-- Beschluss gemäß § 30a VwGG, mit der Nummer des Absatzes. -/
  | beschlussNach30a (abs : Nat)
  /-- Beschluss gemäß § 30b Abs 3 VwGG. -/
  | beschlussNach30bAbs3
  /-- Beschluss gemäß § 61 Abs 2 VwGG. -/
  | beschlussNach61Abs2
  /-- Ein verfahrensleitender Beschluss. -/
  | verfahrensleitend
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Welcher Weg der Beschwerde offensteht. -/
inductive Beschwerdeweg where
  /-- Die Beschwerde ist nicht zulässig. -/
  | ausgeschlossen
  /-- Eine abgesonderte Beschwerde ist nicht zulässig; er kann erst in der Beschwerde gegen das erledigende Erkenntnis angefochten werden. -/
  | erstMitErledigendemErkenntnis
  /-- Es gelten die für Erkenntnisse geltenden Bestimmungen sinngemäß (Abs 1). -/
  | wieBeiErkenntnissen
  deriving DecidableEq, Repr

/-- **§ 88a Abs 1 bis 3:** Auf Beschlüsse der Verwaltungsgerichte sind die für Erkenntnisse geltenden Bestimmungen sinngemäß anzuwenden (Abs 1); nicht zulässig ist die Beschwerde gegen Aussprüche nach § 25a Abs 1 VwGG, Beschlüsse nach § 30a Abs 1, 3, 8 und 9,
§ 30b Abs 3 und § 61 Abs 2 VwGG (Abs 2); gegen verfahrensleitende Beschlüsse ist eine abgesonderte Beschwerde nicht zulässig, sie können erst in der Beschwerde gegen das erledigende Erkenntnis angefochten werden (Abs 3).
@key p88a/abs1
@key p88a/abs2/satz1
@key p88a/abs2/z1
@key p88a/abs2/z2
@key p88a/abs2/z3
@key p88a/abs2/z4
@key p88a/abs3/satz1
@key p88a/abs3/satz2 -/
def beschwerdeweg (b : Beschlussart) : Beschwerdeweg :=
  match b with
  | .ausspruchNach25a => .ausgeschlossen
  | .beschlussNach30a abs => if abs = 1 || abs = 3 || abs = 8 || abs = 9 then .ausgeschlossen else .wieBeiErkenntnissen
  | .beschlussNach30bAbs3 => .ausgeschlossen
  | .beschlussNach61Abs2 => .ausgeschlossen
  | .verfahrensleitend => .erstMitErledigendemErkenntnis
  | .sonstiger => .wieBeiErkenntnissen

/-! ## Beschwerden wegen Verletzung der DSGVO (§ 88b) -/

/-- Wie über die Beschwerde wegen Verletzung der DSGVO durch den Verfassungsgerichtshof entschieden wird. -/
inductive Entscheidungsform where
  /-- Der Gerichtshof entscheidet in nichtöffentlicher Sitzung durch Beschluss nach den Bestimmungen des VfGG. -/
  | beschlussInNichtoeffentlicherSitzung
  /-- Der Satz sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 88b:** Die §§ 84 und 85 GOG gelten sinngemäß mit der Maßgabe, dass über behauptete Verletzungen solcher Rechte durch den Verfassungsgerichtshof der Gerichtshof in nichtöffentlicher Sitzung durch Beschluss nach den Bestimmungen dieses Bundesgesetzes entscheidet.
Der Verweis auf §§ 84 und 85 GOG ist nicht modelliert.
@key p88b/t1 -/
def dsgvoBeschwerde (verletzungDurchVerfassungsgerichtshof : Bool) : Entscheidungsform :=
  if verletzungDurchVerfassungsgerichtshof then .beschlussInNichtoeffentlicherSitzung else .nichtGeregelt

/-! ## Sätze -/

/-- **Verlangen, Anberaumung, Ladung:** alle Fälle. -/
theorem verfahren_beispiele :
    verlangenAkteneinsicht false = .besteht ∧ verlangenAkteneinsicht true = .nichtGeregelt ∧
    verhandlungAnzuberaumen true false = .besteht ∧ verhandlungAnzuberaumen true true = .nichtGeregelt ∧
    verhandlungAnzuberaumen false false = .nichtGeregelt ∧ verhandlungAnzuberaumen false true = .nichtGeregelt ∧
    ladungDerParteien true = .pflicht ∧ ladungDerParteien false = .nichtGeregelt := by decide

/-- **Klaglosstellung** beidseitig: Nachweis am Vortag des Schlusses (Tag 9 vor Tag 10) genügt; am selben Tag offen; danach greift der Satz nicht; ohne klaglos erscheinen nichts; offene Klaglosstellung offen;
ohne Einvernehmung zuerst einvernehmen. -/
theorem klaglosstellung_beispiele :
    klaglosstellung 9 10 .ja true = .gegenstandslosUndEinstellen ∧ klaglosstellung 9 10 .ja false = .zuerstEinvernehmen ∧
    klaglosstellung 10 10 .ja true = .offen ∧ klaglosstellung 11 10 .ja true = .nichtGeregelt ∧
    klaglosstellung 9 10 .nein true = .nichtGeregelt ∧ klaglosstellung 9 10 .offen true = .offen ∧
    klaglosstellung 10 10 .nein true = .nichtGeregelt ∧ klaglosstellung 11 10 .offen false = .nichtGeregelt := by decide

/-- Wer erst nach Schluss der Verhandlung klaglos gestellt wird, wird nie nach § 86 eingestellt: Das Ergebnis ist `nichtGeregelt`, auch bei offener Wertung (feststehend schlägt offen). -/
theorem nach_schluss_nichtGeregelt (n s : Nat) (h : s < n) (w : Wertung) (e : Bool) : klaglosstellung n s w e = .nichtGeregelt := by
  simp [klaglosstellung, h]

/-- **Erkenntnis:** Verletzung in einem gewährleisteten Recht oder durch eine rechtswidrige Norm genügt je für sich; beide verneint: nicht verletzt; sonst offen. -/
theorem ausspruch_beispiele :
    ausspruch .ja .nein = .verletztUndAufheben ∧ ausspruch .nein .ja = .verletztUndAufheben ∧ ausspruch .nein .nein = .nichtVerletzt ∧
    ausspruch .offen .nein = .offen ∧ ausspruch .nein .offen = .offen ∧ ausspruch .offen .ja = .verletztUndAufheben ∧
    ausspruch .ja .offen = .verletztUndAufheben ∧ herstellungspflicht true = .besteht ∧ herstellungspflicht false = .nichtGeregelt := by decide

/-- **Abtretung** (Beispielkalender; Zustellung am Mittwoch, 4. 11. 2026, Entscheidung am 2. 11. 2026): Antrag bis zur Entscheidung durch den Gerichtshof (auch am Tag der Entscheidung); zwischen Entscheidung und Zustellung offen;
ab der Zustellung bis zum Ende der Zweiwochenfrist (Mittwoch, 18. 11. 2026) durch den Referenten, am Tag danach nicht mehr; beim Postweg zählt die Aufgabe; kein Antrag oder keine Ablehnung: keiner. -/
theorem abtretung_beispiele :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let a (x : Tag) : Option Einbringung := some ⟨false, 0, x⟩
    abtretung k true (a (t 2026 10 30)) (t 2026 11 2) (t 2026 11 4) = .durchGerichtshof ∧
    abtretung k true (a (t 2026 11 2)) (t 2026 11 2) (t 2026 11 4) = .durchGerichtshof ∧
    abtretung k true (a (t 2026 11 3)) (t 2026 11 2) (t 2026 11 4) = .offen ∧
    abtretung k true (a (t 2026 11 4)) (t 2026 11 2) (t 2026 11 4) = .durchReferent ∧
    abtretung k true (a (t 2026 11 18)) (t 2026 11 2) (t 2026 11 4) = .durchReferent ∧
    abtretung k true (a (t 2026 11 19)) (t 2026 11 2) (t 2026 11 4) = .keiner ∧
    abtretung k true (some ⟨true, t 2026 11 18, t 2026 11 23⟩) (t 2026 11 2) (t 2026 11 4) = .durchReferent ∧
    abtretung k true none (t 2026 11 2) (t 2026 11 4) = .keiner ∧
    abtretung k false (a (t 2026 11 5)) (t 2026 11 2) (t 2026 11 4) = .keiner := by decide

/-- **Abtretung bei freiem Fristende:** Zustellung am Mittwoch, 11. 11. 2026: die zwei Wochen enden Mittwoch, 25. 11. 2026; Zustellung am Samstag, 7. 11. 2026: Ende Samstag, 21. 11. 2026, nach der Hauptlesart verschoben auf Montag, 23. 11. 2026: bis Samstag durch den Referenten, Sonntag und Montag `offen`, Dienstag nicht mehr. -/
theorem abtretung_verschiebung :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let a (x : Tag) : Option Einbringung := some ⟨false, 0, x⟩
    abtretung k true (a (t 2026 11 21)) (t 2026 11 2) (t 2026 11 7) = .durchReferent ∧
    abtretung k true (a (t 2026 11 22)) (t 2026 11 2) (t 2026 11 7) = .offen ∧
    abtretung k true (a (t 2026 11 23)) (t 2026 11 2) (t 2026 11 7) = .offen ∧
    abtretung k true (a (t 2026 11 24)) (t 2026 11 2) (t 2026 11 7) = .keiner ∧
    abtretung k true (a (t 2026 11 25)) (t 2026 11 2) (t 2026 11 11) = .durchReferent ∧
    abtretung k true (a (t 2026 11 26)) (t 2026 11 2) (t 2026 11 11) = .keiner := by decide

/-- **Kosten:** auf Antrag auferlegbar bei Unterliegen, Klaglosstellung und Zurückziehung; ohne Antrag nie; sonstiger Ausgang nichts. -/
theorem kosten_beispiele :
    kostenersatz true .unterliegt = .auferlegbar ∧ kostenersatz true .klaglosGestellt = .auferlegbar ∧
    kostenersatz true .zurueckgezogenVorVerhandlung = .auferlegbar ∧ kostenersatz false .unterliegt = .ohneAntragNicht ∧
    kostenersatz false .klaglosGestellt = .ohneAntragNicht ∧ kostenersatz false .zurueckgezogenVorVerhandlung = .ohneAntragNicht ∧
    kostenersatz true .sonstiger = .nichtGeregelt ∧ kostenersatz false .sonstiger = .nichtGeregelt := by decide

/-- **Beschlüsse der Verwaltungsgerichte:** die vier Ausschlüsse, die Absätze des § 30a VwGG (1, 3, 8, 9 ausgeschlossen; 2, 4, 7, 10 nicht), verfahrensleitend erst mit dem Erkenntnis, sonst wie bei Erkenntnissen. -/
theorem beschwerdeweg_beispiele :
    beschwerdeweg .ausspruchNach25a = .ausgeschlossen ∧ beschwerdeweg (.beschlussNach30a 1) = .ausgeschlossen ∧
    beschwerdeweg (.beschlussNach30a 3) = .ausgeschlossen ∧ beschwerdeweg (.beschlussNach30a 8) = .ausgeschlossen ∧
    beschwerdeweg (.beschlussNach30a 9) = .ausgeschlossen ∧ beschwerdeweg (.beschlussNach30a 2) = .wieBeiErkenntnissen ∧
    beschwerdeweg (.beschlussNach30a 4) = .wieBeiErkenntnissen ∧ beschwerdeweg (.beschlussNach30a 7) = .wieBeiErkenntnissen ∧
    beschwerdeweg (.beschlussNach30a 10) = .wieBeiErkenntnissen ∧ beschwerdeweg (.beschlussNach30a 0) = .wieBeiErkenntnissen ∧
    beschwerdeweg .beschlussNach30bAbs3 = .ausgeschlossen ∧ beschwerdeweg .beschlussNach61Abs2 = .ausgeschlossen ∧
    beschwerdeweg .verfahrensleitend = .erstMitErledigendemErkenntnis ∧ beschwerdeweg .sonstiger = .wieBeiErkenntnissen := by decide

/-- Ein verfahrensleitender Beschluss kann nie abgesondert, wohl aber mit dem erledigenden Erkenntnis angefochten werden: Er ist weder ausgeschlossen noch wie ein Erkenntnis anfechtbar. -/
theorem verfahrensleitend_nicht_abgesondert :
    beschwerdeweg .verfahrensleitend ≠ .ausgeschlossen ∧ beschwerdeweg .verfahrensleitend ≠ .wieBeiErkenntnissen := by decide

/-- **DSGVO:** nur bei Verletzung durch den Verfassungsgerichtshof. -/
theorem dsgvo_beispiele :
    dsgvoBeschwerde true = .beschlussInNichtoeffentlicherSitzung ∧ dsgvoBeschwerde false = .nichtGeregelt := by decide

end AustrianLawLean.VfGG.BeschwerdeVerfahrenVfGH
