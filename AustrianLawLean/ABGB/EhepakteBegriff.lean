import AustrianLawLean.Grundlagen.Wertung

/-!
# Ehepakte: Begriff (§ 1217 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 28. Hauptstück „Von den Ehepakten und dem Anspruch auf Ausstattung“:
§ 1217 (`NOR40112787`, „Ehepakte“). Die §§ 1218 ff. sind nicht Teil dieses Moduls.

Zitat:
* **§ 1217 ABGB:** „(1) Ehepakte heißen diejenigen Verträge, welche in der Absicht auf die eheliche Verbindung über das Vermögen geschlossen werden. Sie haben vorzüglich die Gütergemeinschaft und den Erbvertrag zum Gegenstand. (2) Die Bestimmungen dieses Hauptstücks sind auf eingetragene Partner sinngemäß anzuwenden.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, `ris.py judikatur "ABGB §1217" --text --anzahl 10`: 24 Treffer, die ersten zehn gelesen; nicht gelesen sind die übrigen 14 und VwGH, VfGH.
* **OGH RS0022215** (`ECLI:AT:OGH0002:1954:RS0022215`): »Zur Annahme eines Ehepaktes reicht es nicht aus, dass die Eheschließung den Anlass zu einem Vertrag bildete. Es muss vielmehr ausdrücklich bedungen werden, dass durch die Vereinbarung der Güterstand zwischen den Ehegatten im allgemeinen geordnet werden soll.
  Soll bloß ein beschränkter wirtschaftlicher Zweck erreicht werden, wie der Erwerb eines Hauses mit gemeinsamen Beiträgen zum gemeinsamen Wohnen und zum Zwecke des Betriebes einer Bäckerei durch den Ehemann, so liegt kein Ehepakt vor.«
* **OGH RS0022203** (`ECLI:AT:OGH0002:1964:RS0022203`): »Ehepakte müssen nicht immer das ganze Vermögen betreffen, sondern können auch zB bloß ein Eigentumswohnungsrecht an einer bestimmten Wohnung zum Gegenstand haben, doch ist dazu Voraussetzung, dass der Vertrag ‚in der Absicht auf die eheliche Verbindung geschlossen wurde‘,
  also vermögensrechtliche Verhältnisse während und nach der Ehe geregelt werden sollen.«
* **OGH RS0078905** (`ECLI:AT:OGH0002:1995:RS0078905`): »Die Definition des § 1217 ABGB besagt lediglich, daß von der Ehe unabhängige Geschäfte ausscheiden. Es fehlt die güterrechtliche Natur, wenn der Hauptzweck des Vertrages bloß eine Vermögensverschiebung zwischen den Parteien herbeiführt, für welche der Bestand der Ehe bloß Anlaß oder Bedingung ist.«
* **OGH RS0022201** (`ECLI:AT:OGH0002:1980:RS0022201`): »Nicht jedes Geschäft, das im Zusammenhang mit einer Ehe steht, kann den Ehepakten zugerechnet werden.«
* Gelesen, nicht modelliert: **RS0017245** (`ECLI:AT:OGH0002:1961:RS0017245`: Abänderung oder einverständliche Auflösung nur durch Notariatsakt; das ist eine Frage des Notariatszwangsgesetzes, nicht des § 1217), **RS0018957** (`ECLI:AT:OGH0002:1960:RS0018957`: Ehepakte sind nie Schenkung), **RS0022284**
  (`ECLI:AT:OGH0002:1980:RS0022284`: Heiratsgut eines Dritten; beide Ehegatten müssen Rechtsträger werden), **RS0015280** (`ECLI:AT:OGH0002:1949:RS0015280`: Fruchtgenuss kann Gegenstand sein), **RS0022275** (`ECLI:AT:OGH0002:1976:RS0022275`: Parteien dürfen Vertragstypen abwandeln), **RS0018887**
  (`ECLI:AT:OGH0002:1979:RS0018887`: gemeinsamer Liegenschaftskauf der Ehegatten, Einzelfall).

## Spannungen

### Der Wortlaut genügt die Absicht auf die eheliche Verbindung, die Rechtsprechung verlangt ausdrücklich die allgemeine Ordnung des Güterstands und schließt bloße Vermögensverschiebungen aus
**Art:** Einschränkung

**Wortlaut:** § 1217 Abs 1 „Ehepakte heißen diejenigen Verträge, welche in der Absicht auf die eheliche Verbindung über das Vermögen geschlossen werden.“ (`NOR40112787`)

**Rechtsprechung:** OGH RS0022215 (3Ob211/54 u. a., zuletzt 5Ob117/99p, 15. 2. 2000): »Zur Annahme eines Ehepaktes reicht es nicht aus, dass die Eheschließung den Anlass zu einem Vertrag bildete. Es muss vielmehr ausdrücklich bedungen werden, dass durch die Vereinbarung der Güterstand zwischen den Ehegatten im allgemeinen geordnet werden soll.« Ebenso OGH RS0078905
(7Ob561/95, 18. 10. 1995): »Es fehlt die güterrechtliche Natur, wenn der Hauptzweck des Vertrages bloß eine Vermögensverschiebung zwischen den Parteien herbeiführt, für welche der Bestand der Ehe bloß Anlaß oder Bedingung ist.«

**Modell:** `istEhepakt .wortlaut` prüft Absicht auf die eheliche Verbindung und Vermögensbezug; `istEhepakt .mitRechtsprechung` verlangt zusätzlich, dass die Ehe nicht bloß Anlass oder Bedingung ist und dass die Ordnung der vermögensrechtlichen Verhältnisse ausdrücklich bedungen wurde.
`wortlaut_ja_rechtsprechung_nein` zeigt den Unterschied am Hauskauf mit gemeinsamen Beiträgen (nur Anlass der Ehe); `rechtsprechung_ja_dann_wortlaut_ja` zeigt, dass die Rechtsprechung nur einschränkt. RS0022203 stellt klar, dass nicht das ganze Vermögen betroffen sein muss (`ein_gegenstand_genuegt`); ob RS0022215 („im allgemeinen“) und RS0022203 sich in jedem Fall vertragen, bleibt eine Frage der Auslegung des Einzelfalls und
ist nicht entschieden.

## Befunde

* **§ 1217 Abs 1: Der Wortlaut verlangt die Absicht auf die eheliche Verbindung und den Vermögensbezug; fehlt eines, liegt in keiner Lesart ein Ehepakt vor (`ohne_absicht_kein_ehepakt`, `ohne_vermoegensbezug_kein_ehepakt`).**
* **§ 1217 Abs 1 mit Rechtsprechung: Bloß Anlass oder Bedingung der Ehe genügt nicht; ein einzelner Vermögensgegenstand genügt, wenn die Ordnung ausdrücklich bedungen ist (`wortlaut_ja_rechtsprechung_nein`, `rechtsprechung_ja_dann_wortlaut_ja`, `ein_gegenstand_genuegt`).**
* **§ 1217 Abs 2: Auf eingetragene Partner sind die Bestimmungen sinngemäß anzuwenden (`ehe_unmittelbar`, `eingetragene_partner_sinngemaess`, `lebensgemeinschaft_nicht_geregelt`).**

**Annahmen:** (1) „Absicht auf die eheliche Verbindung“ und „über das Vermögen“ sind Tatsachen, die der Sachverhalt liefert (Wahrheitswerte); ob die Ordnung des Güterstands ausdrücklich bedungen wurde, ist eine Wertung der Vertragsauslegung (`ja`, `nein`, `offen`). (2) Das Modell prüft nur den Begriff, nicht Form (Notariatsakt, RS0017245) oder Inhalt der Ehepakte.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * Abs 1 Satz 2 („Sie haben vorzüglich die Gütergemeinschaft und den Erbvertrag zum Gegenstand“) ist keine abschließende Aufzählung; das Modell lässt jeden Gegenstand zu (siehe `ein_gegenstand_genuegt`, RS0015280, RS0022275).
  * Abs 2 sagt nicht, welche Bestimmungen des Hauptstücks „sinngemäß“ anders gelten; das Modell führt nur die Art der Anwendung.
  * Der Wortlaut sagt nicht, ob Verträge zwischen Lebensgefährten (Lebensgemeinschaft ohne Ehe oder eingetragene Partnerschaft) unter die Vorschrift fallen; das Modell führt dies als nicht geregelt.
* Die Form (Notariatsakt, siehe Notariatszwangsgesetz), Schenkungsrecht (RS0018957), Heiratsgut Dritter (RS0022284) und die Rechtsfolgen der Ehepakte (§§ 1218 ff.).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1217 ABGB, OGH RS0022215, RS0022203, RS0078905 | `wortlaut_ja_rechtsprechung_nein`, `rechtsprechung_ja_dann_wortlaut_ja`, `ein_gegenstand_genuegt`, `eingetragene_partner_sinngemaess`

namespace AustrianLawLean.ABGB.EhepakteBegriff

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Lesarten des Begriffs: allein der Wortlaut des § 1217 Abs 1 oder der Wortlaut mit der Rechtsprechung (RS0022215, RS0078905, RS0022201). -/
inductive Lesart where
  /-- Nur der Wortlaut des § 1217 Abs 1. -/
  | wortlaut
  /-- Der Wortlaut mit den genannten Rechtssätzen. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1217 Abs 1: Ist der Vertrag ein Ehepakt?
`inAbsichtAufEhe`: Der Vertrag wird in der Absicht auf die eheliche Verbindung geschlossen. `ueberVermoegen`: Er betrifft das Vermögen (ganz oder einen einzelnen Gegenstand, RS0022203).
`eheNurAnlassOderBedingung`: Die Ehe ist bloß Anlass oder Bedingung einer Vermögensverschiebung (RS0078905).
`ordnungAusdruecklichBedungen`: Es wurde ausdrücklich bedungen, dass die vermögensrechtlichen Verhältnisse der Ehegatten geordnet werden sollen (RS0022215, RS0022203). -/
def istEhepakt (l : Lesart) (inAbsichtAufEhe ueberVermoegen eheNurAnlassOderBedingung : Bool) (ordnungAusdruecklichBedungen : Wertung) : Wertung :=
  let wortlaut := ofBool (inAbsichtAufEhe && ueberVermoegen)
  match l with
  | .wortlaut => wortlaut
  | .mitRechtsprechung => (wortlaut.und (ofBool !eheNurAnlassOderBedingung)).und ordnungAusdruecklichBedungen

/-- **Befund (§ 1217 Abs 1):** Fehlt die Absicht auf die eheliche Verbindung, liegt in keiner Lesart ein Ehepakt vor. -/
theorem ohne_absicht_kein_ehepakt (l : Lesart) (v a : Bool) (o : Wertung) : istEhepakt l false v a o = .nein := by
  cases l <;> cases o <;> simp [istEhepakt, Wertung.und, ofBool]

/-- **Befund (§ 1217 Abs 1):** Fehlt der Vermögensbezug, liegt in keiner Lesart ein Ehepakt vor. -/
theorem ohne_vermoegensbezug_kein_ehepakt (l : Lesart) (b a : Bool) (o : Wertung) : istEhepakt l b false a o = .nein := by
  cases l <;> cases o <;> simp [istEhepakt, Wertung.und, ofBool]

/-- **Befund (Spannung zu § 1217 Abs 1):** Ein Hauskauf mit gemeinsamen Beiträgen, bei dem die Ehe nur Anlass ist und nichts über die allgemeine Ordnung bedungen wurde, ist nach dem Wortlaut ein Ehepakt, nach der Rechtsprechung nicht. -/
theorem wortlaut_ja_rechtsprechung_nein :
    istEhepakt .wortlaut true true true .nein = .ja ∧ istEhepakt .mitRechtsprechung true true true .nein = .nein := by decide

/-- **Befund (Spannung zu § 1217 Abs 1):** Die Rechtsprechung schränkt nur ein: Ist der Vertrag nach ihr ein Ehepakt, ist er es auch nach dem Wortlaut. -/
theorem rechtsprechung_ja_dann_wortlaut_ja (b v a : Bool) (o : Wertung) (h : istEhepakt .mitRechtsprechung b v a o = .ja) :
    istEhepakt .wortlaut b v a o = .ja := by
  cases b <;> cases v <;> cases a <;> cases o <;> simp_all [istEhepakt, Wertung.und, ofBool]

/-- **Befund (RS0022203):** Auch ein Vertrag über nur einen Vermögensgegenstand (etwa eine bestimmte Wohnung) ist ein Ehepakt, wenn die Ordnung bedungen und die Ehe nicht bloß Anlass ist. -/
theorem ein_gegenstand_genuegt : istEhepakt .mitRechtsprechung true true false .ja = .ja := by decide

/-- **Beispiel (beide Richtungen, Lesart mit Rechtsprechung):** Bleibt offen, ob die Ordnung ausdrücklich bedungen wurde, bleibt auch der Ehepakt offen; ist die Ehe bloß Anlass, ist es entschieden. -/
theorem ehepakt_beispiele :
    istEhepakt .mitRechtsprechung true true false .offen = .offen ∧ istEhepakt .mitRechtsprechung true true true .offen = .nein := by decide

/-- Art der Verbindung der Vertragspartner (§ 1217 Abs 2). -/
inductive Verbindung where
  /-- Ehe. -/
  | ehe
  /-- Eingetragene Partnerschaft. -/
  | eingetragenePartnerschaft
  /-- Lebensgemeinschaft ohne Ehe oder eingetragene Partnerschaft. -/
  | lebensgemeinschaft
  deriving DecidableEq, Repr

/-- Art der Anwendung der Bestimmungen des 28. Hauptstücks. -/
inductive Anwendung where
  /-- Unmittelbar. -/
  | unmittelbar
  /-- Sinngemäß (§ 1217 Abs 2). -/
  | sinngemaess
  /-- Der Wortlaut regelt es nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1217 Abs 2: Auf eingetragene Partner sind die Bestimmungen des Hauptstücks sinngemäß anzuwenden. -/
def anwendung : Verbindung → Anwendung
  | .ehe => .unmittelbar
  | .eingetragenePartnerschaft => .sinngemaess
  | .lebensgemeinschaft => .nichtGeregelt

/-- **Befund (§ 1217 Abs 2):** Bei Ehegatten gilt das Hauptstück unmittelbar. -/
theorem ehe_unmittelbar : anwendung .ehe = .unmittelbar := rfl

/-- **Befund (§ 1217 Abs 2):** Bei eingetragenen Partnern gilt es sinngemäß. -/
theorem eingetragene_partner_sinngemaess : anwendung .eingetragenePartnerschaft = .sinngemaess := rfl

/-- **Befund (Wortlautfrage zu § 1217 Abs 2):** Für die Lebensgemeinschaft sagt der Wortlaut nichts. -/
theorem lebensgemeinschaft_nicht_geregelt : anwendung .lebensgemeinschaft = .nichtGeregelt := rfl

end AustrianLawLean.ABGB.EhepakteBegriff
