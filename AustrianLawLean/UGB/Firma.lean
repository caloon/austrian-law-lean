import AustrianLawLean.UGB.Unternehmer
import AustrianLawLean.Grundlagen.Wertung

/-!
# Firma: Begriff, Eigenschaften, Rechtsformzusätze, fremde Namen (§§ 17 bis 20 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 17 (`NOR40069789`), § 18 (`NOR40069790`), § 19 (`NOR40069791`), § 20 (`NOR40069792`).

Zitate:
* **§ 17 UGB:**
  * § 17 Abs 1: „Die Firma ist der in das Firmenbuch eingetragene Name eines Unternehmers, unter dem er seine Geschäfte betreibt und die Unterschrift abgibt.“
  * § 17 Abs 2 Satz 1: „Ein Unternehmer kann in Verfahren vor Gerichten oder Verwaltungsbehörden seine Firma als Parteibezeichnung führen und mit seiner Firma als Partei bezeichnet werden.“
  * § 17 Abs 2 Satz 2: „Für Einzelunternehmer gilt dies nicht in Strafverfahren.“
* **§ 18 UGB:**
  * § 18 Abs 1: „Die Firma muss zur Kennzeichnung des Unternehmers geeignet sein und Unterscheidungskraft besitzen.“
  * § 18 Abs 2 Satz 1: „Die Firma darf keine Angaben enthalten, die geeignet sind, über geschäftliche Verhältnisse, die für die angesprochenen Verkehrskreise wesentlich sind, irrezuführen.“
  * § 18 Abs 2 Satz 2: „Im Verfahren vor dem Firmenbuchgericht wird die Eignung zur Irreführung nur berücksichtigt, wenn sie ersichtlich ist.“
* **§ 19 UGB:**
  * § 19 Abs 1 Satz 1: „Bei in das Firmenbuch eingetragenen Unternehmern muss die Firma, auch wenn sie nach den §§ 21, 22, 24 oder nach anderen gesetzlichen Vorschriften fortgeführt wird, enthalten:“
  * § 19 Abs 1 Z 1: „bei Einzelunternehmern die Bezeichnung … eingetragener Unternehmer … oder … eingetragene Unternehmerin … oder eine allgemein verständliche Abkürzung dieser Bezeichnung, insbesondere … e.U. … ;“
  * § 19 Abs 1 Z 2: „bei einer offenen Gesellschaft die Bezeichnung … offene Gesellschaft … oder eine allgemein verständliche Abkürzung dieser Bezeichnung, insbesondere … OG … ;“
  * § 19 Abs 1 Z 3: „bei einer Kommanditgesellschaft die Bezeichnung … Kommanditgesellschaft … oder eine allgemein verständliche Abkürzung dieser Bezeichnung, insbesondere … KG … ;“
  * § 19 Abs 1 Z 4 Satz 1: „bei Angehörigen eines freien Berufes, soweit die berufsrechtlichen Vorschriften für die Firma nichts anderes vorsehen, einen Hinweis auf den ausgeübten freien Beruf.“
  * § 19 Abs 1 Z 4 Satz 2: „An die Stelle der Bezeichnung … offene Gesellschaft … kann die Bezeichnung … Partnerschaft … oder – sofern die Firma nicht die Namen aller Gesellschafter enthält – der Zusatz … und (&) Partner … , an die Stelle der Bezeichnung … Kommanditgesellschaft … die Bezeichnung … Kommandit-Partnerschaft … treten.“
  * § 19 Abs 2: „Wenn in einer offenen Gesellschaft oder einer Kommanditgesellschaft keine natürliche Person unbeschränkt haftet, muss dieser Umstand aus der Firma erkennbar sein, auch wenn sie nach den §§ 21, 22, 24 oder nach anderen gesetzlichen Vorschriften fortgeführt wird.“
* **§ 20 UGB:**
  * § 20: „In die Firma eines Einzelunternehmers oder einer eingetragenen Personengesellschaft darf der Name einer anderen Person als des Einzelunternehmers oder eines unbeschränkt haftenden Gesellschafters nicht aufgenommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 17 (7 Treffer), § 18 (15 Treffer, davon die ersten 10 gelesen), § 19 (6 Treffer), § 20 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 17, OGH **RS0061904** (`ECLI:AT:OGH0002:1949:RS0061904`, 2Ob98/49; 7Ob113/70; 1Ob515/76; 3Ob23/79; 3Ob598/80; 1Ob749/81; 5Ob219/09f; 2010-03-25): »Die Firma eines Einzelkaufmannes ist weder Rechtssubjekt noch Rechtsobjekt, sondern nur Kennzeichen seines Unternehmens, dessen Rechtsträger der Kaufmann als physische Person ist.« Das Modell führt die Firma als Namen des Unternehmers, nicht als eigenen Träger (`istFirma`, `firma_ist_name_nicht_traeger`).
* § 17, OGH **RS0035318** (`ECLI:AT:OGH0002:1953:RS0035318`, 3Ob70/53; 4Ob13/74; 8Ob7/76; 1Ob515/76; 7Ob645/76; 5Ob906/76; 4Ob581/78; 4Ob528/79; 5Ob735/81; 1Ob749/81; 5Ob5/90; 4Ob45/91; 5Ob219/09f; 2010-03-25): »Die Firma schafft keinerlei Rechtssubjekt neben und außer dem Kaufmann. Der Einzelkaufmann kann auch unter seinem bürgerlichen Namen klagen und verklagt werden.« Wie vorher; das Modell gibt zur Parteibezeichnung nur § 17 Abs 2 wieder (`firmaAlsPartei`).
* § 17, OGH **RS0060673** (`ECLI:AT:OGH0002:1991:RS0060673`, 5Ob76/91; 5Ob219/09f; 5Ob71/18d; 2018-06-12): »Die grundbücherliche Eintragung von Einzelkaufleuten unter ihrer Firma ist unzulässig.« Grundbuchrecht; nicht modelliert (nur genannt, weil § 17 Abs 2 die Parteibezeichnung in „Verfahren vor Gerichten oder Verwaltungsbehörden“ regelt, nicht den Grundbuchsverkehr).
* § 17 und § 19, OGH **RS0125808**, **RS0061885**, **RS0039739**: sie wiederholen, dass die Firma kein eigenes Rechtssubjekt ist (die Einzelfirma fällt mit dem jeweiligen Inhaber zusammen) und gelten für Grundbuchs- und Parteiwechselfragen; sie tragen zu den modellierten Regeln nichts bei und sind nicht wörtlich übernommen.
* § 18, OGH **RS0122494** (`ECLI:AT:OGH0002:2007:RS0122494`, 6Ob188/07a; 6Ob242/08v; 6Ob133/09s; 6Ob30/13z; 6Ob28/22v; 2022-05-18): »Unter Kennzeichnungseignung wird die Eignung zur namentlichen Kennzeichnung eines Unternehmers (Namensfunktion) verstanden.« Dazu bleibt die Kennzeichnungseignung eine Wertung des Aufrufers (`Pruefung.kennzeichnungseignung`).
* § 18, OGH **RS0122544** (`ECLI:AT:OGH0002:2007:RS0122544`, 6Ob188/07a; 6Ob242/08v; 6Ob133/09s; 6Ob67/10m; 4Ob69/13w; 6Ob128/21y; 6Ob28/22v; 2022-05-18): »Unterscheidungskraft bedeutet, dass die Firma geeignet ist, bei Lesern und Hörern die Assoziation mit einem ganz bestimmten Unternehmen unter vielen anderen zu wecken.« Wertung des Aufrufers (`Pruefung.unterscheidungskraft`).
* § 18, OGH **RS0087525** (`ECLI:AT:OGH0002:1964:RS0087525`, 4Ob564/64; 1Ob174/70; 8Ob185/70; 6Ob16/77; 6Ob3/78; 6Ob8/78; 6Ob10/79; 6Ob11/81; 6Ob98/99a; 6Ob41/06g; 6Ob188/07a; 6Ob46/09x; 6Ob242/08v; 6Ob69/09d; 6Ob128/21y; 2021-11-15): »Die Frage, wann eine beantragte Eintragung geeignet ist, eine Täuschung über die Art und den Umfang des Geschäftes herbeizuführen, ist in keiner gesetzlichen Vorschrift ausdrücklich eindeutig gelöst.« Der Rechtssatz stützt, dass die Irreführung eine Wertung bleibt (`Pruefung.irrefuehrend`).
* § 18, OGH **RS0125002** (`ECLI:AT:OGH0002:2009:RS0125002`, 6Ob242/08v; 6Ob67/10m; 2011-03-16): »Im Irreführungsverbot kommt das Prinzip der Firmenwahrheit zum Ausdruck, das als Teil des Firmenordnungsrechts in erster Linie dem Schutz des Verkehrs, also Dritter, dient.« Zweck; keine Rechenregel.
* § 18, OGH **RS0061527** (`ECLI:AT:OGH0002:1974:RS0061527`, 6Ob106/74; 6Ob222/00s; 6Ob67/01y; 6Ob157/06s; 6Ob133/09s; 6Ob67/10m; 2011-03-16): »Der Grundsatz der Firmenwahrheit gilt nur bei der Neubildung einer Firma, nicht aber bei der abgeleiteten Firma.« Siehe Spannungen.
* § 18, OGH **RS0122546**, **RS0122547**, **RS0123005**, **RS0059807**, **RS0059876**: Schreibweise im Firmenbuch, Gesamteindruck zusammengesetzter Firmenwortlaute, Aussprechbarkeit von Bildzeichen, Anwendung auf die GmbH. Sie betreffen die Anwendung der Wertungen auf einzelne Firmen (und die Rechtsform GmbH) und werden nicht als Rechenregel modelliert; sie sind nicht wörtlich übernommen.
* § 19, OGH **RS0132498** (`ECLI:AT:OGH0002:2019:RS0132498`, 6Ob28/19i; 2019-02-27): »Ein haftungsbeschränkender Rechtsformzusatz nach § 19 Abs 2 UGB ist bei der Firma einer „mehrstöckigen OG“ nur dann erforderlich, wenn auf keiner Ebene eine natürliche Person unbeschränkt haftet.« Siehe Spannungen.
* § 19, OGH **RS0122802** (`ECLI:AT:OGH0002:2007:RS0122802`, 6Ob132/07s; 2007-09-13): »Der Gesetzgeber hat in § 19 Abs 2 UGB die Rechtsprechung des Obersten Gerichtshofs ausdrücklich kodifiziert, wonach bei Personengesellschaften der Umstand, dass keine natürliche Person unbeschränkt haftet, aus der Firma erkennbar sein muss.« Bestätigt den Wortlaut; kein Rechtsprechungssatz im Sinn von AGENTS.md.
* § 19, OGH **RS0061475** und **RS0049246** (GmbH & Co KG: Zeichnung der Firma, Hinweis auf die GmbH als einzigen Komplementär bei Fortführung): Sonderfälle der Zeichnung und der abgeleiteten Firma; nicht modelliert und nicht wörtlich übernommen.
* Gestrichen: § 17, OLG **RI0100015** (Prokura gemeinsam mit dem Obmann oder dem Obmannstellvertreter bei einer Genossenschaft; betrifft die Prokura und steht im Modul `ProkuraErteilungUmfang` dort, wo § 48 behandelt wird).

## Spannungen

### Die Firmenwahrheit gilt nur bei der Neubildung der Firma, obwohl § 18 Abs 2 UGB jede Firma erfasst
**Art:** Einschränkung

**Wortlaut:** § 18 Abs 2 Satz 1 UGB (NOR40069790): „Die Firma darf keine Angaben enthalten, die geeignet sind, über geschäftliche Verhältnisse, die für die angesprochenen Verkehrskreise wesentlich sind, irrezuführen.“

**Rechtsprechung:** OGH RS0061527 (6Ob67/10m, 2011-03-16): »Der Grundsatz der Firmenwahrheit gilt nur bei der Neubildung einer Firma, nicht aber bei der abgeleiteten Firma.«

**Modell:** `firmaOkWortlaut` prüft die Irreführung bei jeder Firma, `firmaOkRechtsprechung` nur bei der Neubildung (`Firmenbildung.neubildung`); `lesarten_gehen_auseinander` zeigt den Unterschied an einer abgeleiteten, irreführenden Firma.

### Ein haftungsbeschränkender Zusatz ist bei der mehrstöckigen OG nur nötig, wenn auf keiner Ebene eine natürliche Person unbeschränkt haftet
**Art:** Höchstgericht

**Wortlaut:** § 19 Abs 2 UGB (NOR40069791): „Wenn in einer offenen Gesellschaft oder einer Kommanditgesellschaft keine natürliche Person unbeschränkt haftet, muss dieser Umstand aus der Firma erkennbar sein, auch wenn sie nach den §§ 21, 22, 24 oder nach anderen gesetzlichen Vorschriften fortgeführt wird.“

**Rechtsprechung:** OGH RS0132498 (6Ob28/19i, 2019-02-27): »Ein haftungsbeschränkender Rechtsformzusatz nach § 19 Abs 2 UGB ist bei der Firma einer „mehrstöckigen OG“ nur dann erforderlich, wenn auf keiner Ebene eine natürliche Person unbeschränkt haftet.«

**Modell:** `haftungsumstandErkennbarNoetig` rechnet beide Lesarten (`Haftungsebene.unmittelbar` nach dem Wortlaut, `Haftungsebene.alleEbenen` nach der Rechtsprechung); `mehrstoeckig_lesarten` zeigt den Unterschied, wenn nur ein Gesellschafter auf einer tieferen Ebene eine natürliche Person ist.

**Wortlautfragen (ohne Rechtsprechung):**
* § 19 Abs 1 Z 4 Satz 1 verlangt „einen Hinweis auf den ausgeübten freien Beruf“ bei Angehörigen eines freien Berufes. Ob dieser Hinweis zum Zusatz nach Z 1 bis 3 hinzutritt oder ihn ersetzt, sagt Satz 1 nicht; Satz 2 lässt für OG und KG die Ersetzung durch „Partnerschaft“ und „Kommandit-Partnerschaft“ zu. Das Modell verlangt den Hinweis zusätzlich zum Zusatz der Rechtsform (`pflichtzusaetze`).
* § 19 Abs 1 Satz 1 spricht von „eingetragenen Unternehmern“: Für Kapitalgesellschaften gilt das Modell nicht (ihre Zusätze stehen in anderen Gesetzen).

## Befunde

* **Firma und Partei (§ 17; `firma_partei_beispiele`):** Die Firma als Parteibezeichnung ist in gerichtlichen und Verwaltungsverfahren möglich; der Einzelunternehmer nicht im Strafverfahren, sonstige Unternehmer dort schon. Für andere Verfahren sagt § 17 Abs 2 nichts (`none`).
* **Eigenschaften (§ 18; `pruefung_beispiele`):** Feststehende Mängel schlagen offene Wertungen (Kleene-Und). Vor dem Firmenbuchgericht zählt die Irreführung nur, wenn sie ersichtlich ist (`firmenbuchgericht_irrefuehrung_nur_ersichtlich`).
* **Rechtsformzusätze (§ 19 Abs 1; `zusaetze_beispiele`, `partnerschaft_beispiele`):** Einzelunternehmer „e.U.“, OG, KG; freier Beruf zusätzlich der Hinweis, außer wenn das Berufsrecht anderes vorsieht; für Partnerschaften gelten die Ersatzbezeichnungen, „und (&) Partner“ nur, wenn nicht alle Namen in der Firma stehen.
* **Haftungsumstand (§ 19 Abs 2; `haftungsumstand_beispiele`, `mehrstoeckig_lesarten`):** Nur bei OG und KG, und nur wenn keine natürliche Person unbeschränkt haftet.
* **Fremde Namen (§ 20; `fremde_namen_beispiele`):** Verboten ist die Aufnahme jeder anderen Person als des Einzelunternehmers (bei Einzelunternehmern) bzw. jedes anderen als eines unbeschränkt haftenden Gesellschafters (bei eingetragenen Personengesellschaften); der Name des Kommanditisten ist verboten. § 20 nennt Kapitalgesellschaften nicht.

**Annahmen:**
* Die Wertungen (Kennzeichnungseignung, Unterscheidungskraft, Irreführung) sind Eingaben des Aufrufers mit der Voreinstellung `offen`; das Modell entscheidet nicht, ob eine bestimmte Firma sie erfüllt.
* „Eingetragener Unternehmer“ ist, wer nach den §§ 1 bis 3 Unternehmer und im Firmenbuch eingetragen ist (`Unternehmer.istUnternehmer`).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 48 Mutanten, 41 gültig, 39 getötet, 2 überlebt, 7 ungültig (Fehler in einer Definition).
* Überlebende: `firmaOkWortlaut` und `firmaOkRechtsprechung` mit vertauschten Argumenten von `Wertung.und`: Vertauschen der Argumente eines kommutativen Operators ergibt dieselbe Funktion: gleichwertiger Mutant.
* Handmutanten (`und` zu `oder` für die abgeleitete Firma; `firmaOkVorFirmenbuchgericht` mit `firmaOkRechtsprechung`): beide GETÖTET durch `lesarten_gehen_auseinander` bzw. `firmenbuchgericht_irrefuehrung_nur_ersichtlich`. Dass das Firmenbuchgericht nach dem Wortlaut (`firmaOkWortlaut`) und nicht nach `RS0061527` prüft, ist eine Modellentscheidung und mit dem Beispiel für die abgeleitete Firma festgehalten.

## Nicht modelliert

* § 17 Abs 1: Der zweite Halbsatz („unter dem er seine Geschäfte betreibt und die Unterschrift abgibt“) beschreibt die Funktion der Firma, keine prüfbare Voraussetzung; geprüft wird nur, ob ein eingetragener Name eines Unternehmers vorliegt.
* Die Zusätze der Kapitalgesellschaften und Genossenschaften nach anderen Gesetzen (GmbHG, AktG).
* Die Zeichnung der Firma und die GmbH & Co KG (Rechtssätze `RS0061475`, `RS0049246`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 20 UGB (Firma, Firmenbildung, Rechtsformzusätze, Firmenwahrheit), OGH-Rechtsprechung | `firma_ist_name_nicht_traeger`, `firma_partei_beispiele`, `pruefung_beispiele`, `lesarten_gehen_auseinander`, `firmenbuchgericht_irrefuehrung_nur_ersichtlich`, `zusaetze_beispiele`

namespace AustrianLawLean.UGB.Firma

open AustrianLawLean.UGB
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 17: Begriff -/

/-- § 17 Abs 1: Eine Firma ist der in das Firmenbuch eingetragene Name eines Unternehmers (§§ 1 bis 3). Die Firma ist nur sein Name, kein eigener Träger von Rechten (`RS0061904`).
    @key p17/abs1 -/
def istFirma (eingetragenerName : Bool) (s : Unternehmer.Sachverhalt) : Bool := eingetragenerName && Unternehmer.istUnternehmer s

/-- Arten von Verfahren für die Parteibezeichnung (§ 17 Abs 2). -/
inductive Verfahren where
  /-- Zivilverfahren vor einem Gericht. -/
  | zivilverfahren
  /-- Strafverfahren. -/
  | strafverfahren
  /-- Verfahren vor einer Verwaltungsbehörde (ohne Verwaltungsstrafverfahren). -/
  | verwaltungsverfahren
  /-- Verwaltungsstrafverfahren: ob es unter „Strafverfahren“ in Satz 2 fällt, sagt die Norm nicht. -/
  | verwaltungsstrafverfahren
  /-- Jedes andere Verfahren (§ 17 Abs 2 sagt dazu nichts). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 17 Abs 2: In Verfahren vor Gerichten oder Verwaltungsbehörden kann der Unternehmer seine Firma als Parteibezeichnung führen (`some true`); für Einzelunternehmer gilt das nicht
    in Strafverfahren (`some false`). Für andere Verfahren und für das Verwaltungsstrafverfahren (ob es „Strafverfahren“ ist, sagt die Norm nicht) sagt die Vorschrift nichts (`none`).
    @key p17/abs2/satz1
    @key p17/abs2/satz2 -/
def firmaAlsPartei (v : Verfahren) (einzelunternehmer : Bool) : Option Bool :=
  match v with
  | .zivilverfahren => some true
  | .verwaltungsverfahren => some true
  | .verwaltungsstrafverfahren => none
  | .strafverfahren => if einzelunternehmer then some false else some true
  | .sonstiges => none

/-! ## § 18: Eigenschaften -/

/-- Wie die Firma gebildet wurde (Rechtssatz `RS0061527`). -/
inductive Firmenbildung where
  /-- Neubildung. -/
  | neubildung
  /-- Abgeleitete (fortgeführte) Firma (§§ 21, 22, 24). -/
  | abgeleitet
  deriving DecidableEq, Repr

/-- Die Prüfung einer Firma nach § 18; alle Wertungen sind Eingaben mit der Voreinstellung `offen`. -/
structure Pruefung where
  /-- Zur Kennzeichnung des Unternehmers geeignet (Abs 1). -/
  kennzeichnungseignung : Wertung := .offen
  /-- Besitzt Unterscheidungskraft (Abs 1). -/
  unterscheidungskraft : Wertung := .offen
  /-- Enthält Angaben, die geeignet sind, über wesentliche geschäftliche Verhältnisse irrezuführen (Abs 2). -/
  irrefuehrend : Wertung := .offen
  /-- Neubildung oder abgeleitete Firma. -/
  bildung : Firmenbildung

/-- § 18 Abs 1 und Abs 2 Satz 1 nach dem Wortlaut: Die Firma ist zulässig, wenn sie kennzeichnungsgeeignet und unterscheidungskräftig ist und nicht irreführt (Kleene-Und).
    @key p18/abs1
    @key p18/abs2/satz1 -/
def firmaOkWortlaut (p : Pruefung) : Wertung :=
  Wertung.und (Wertung.und p.kennzeichnungseignung p.unterscheidungskraft) (Wertung.nicht p.irrefuehrend)

/-- Wie `firmaOkWortlaut`, aber nach `RS0061527`: Das Irreführungsverbot (Firmenwahrheit) gilt nur bei der Neubildung. -/
def firmaOkRechtsprechung (p : Pruefung) : Wertung :=
  match p.bildung with
  | .neubildung => firmaOkWortlaut p
  | .abgeleitet => Wertung.und p.kennzeichnungseignung p.unterscheidungskraft

/-- § 18 Abs 2 Satz 2: Im Verfahren vor dem Firmenbuchgericht wird die Eignung zur Irreführung nur berücksichtigt, wenn sie ersichtlich ist. Ist sie nicht ersichtlich, bleibt das Merkmal
    außer Betracht (zählt als `nein`).
    @key p18/abs2/satz2 -/
def firmaOkVorFirmenbuchgericht (p : Pruefung) (irrefuehrungErsichtlich : Bool) : Wertung :=
  firmaOkWortlaut { p with irrefuehrend := if irrefuehrungErsichtlich then p.irrefuehrend else .nein }

/-! ## § 19: Rechtsformzusätze -/

/-- Form des eingetragenen Unternehmers (§ 19 Abs 1). -/
inductive Form where
  | einzelunternehmer
  | offeneGesellschaft
  | kommanditgesellschaft
  /-- Jede andere Form (etwa eine Kapitalgesellschaft; ihre Zusätze stehen in anderen Gesetzen). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Zwingende Bestandteile der Firma nach § 19 Abs 1. -/
inductive Zusatz where
  /-- „eingetragener Unternehmer“ oder „eingetragene Unternehmerin“ oder eine allgemein verständliche Abkürzung, insbesondere „e.U.“ (Z 1). -/
  | eingetragenerUnternehmer
  /-- „offene Gesellschaft“ oder „OG“ (Z 2). -/
  | offeneGesellschaft
  /-- „Kommanditgesellschaft“ oder „KG“ (Z 3). -/
  | kommanditgesellschaft
  /-- Hinweis auf den ausgeübten freien Beruf (Z 4 Satz 1). -/
  | hinweisFreierBeruf
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Die Firma muss den Zusatz der Rechtsform (Z 1 bis 3) und bei Angehörigen eines freien Berufes den Hinweis auf den freien Beruf enthalten, soweit die berufsrechtlichen
    Vorschriften für die Firma nichts anderes vorsehen (dann verlangt Z 4 den Hinweis nicht).
    @key p19/abs1/satz1
    @key p19/abs1/z1
    @key p19/abs1/z2
    @key p19/abs1/z3
    @key p19/abs1/z4/satz1 -/
def pflichtzusaetze (form : Form) (freierBeruf berufsrechtAnders : Bool) : List Zusatz :=
  (match form with
    | .einzelunternehmer => [Zusatz.eingetragenerUnternehmer]
    | .offeneGesellschaft => [Zusatz.offeneGesellschaft]
    | .kommanditgesellschaft => [Zusatz.kommanditgesellschaft]
    | .sonstige => []) ++
  (if freierBeruf && !berufsrechtAnders then [Zusatz.hinweisFreierBeruf] else [])

/-- Ersatzbezeichnungen bei freien Berufen (§ 19 Abs 1 Z 4 Satz 2). -/
inductive Ersatz where
  /-- „Partnerschaft“ statt „offene Gesellschaft“. -/
  | partnerschaft
  /-- „und (&) Partner“ statt „offene Gesellschaft“, sofern die Firma nicht die Namen aller Gesellschafter enthält. -/
  | undPartner
  /-- „Kommandit-Partnerschaft“ statt „Kommanditgesellschaft“. -/
  | kommanditPartnerschaft
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Z 4 Satz 2: Bei Angehörigen eines freien Berufes kann an die Stelle der Bezeichnung „offene Gesellschaft“ die Bezeichnung „Partnerschaft“ oder, sofern die Firma nicht die Namen aller
    Gesellschafter enthält, der Zusatz „und (&) Partner“, an die Stelle von „Kommanditgesellschaft“ die Bezeichnung „Kommandit-Partnerschaft“ treten (`some`). Für andere Fälle sagt die Vorschrift
    nichts (`none`).
    @key p19/abs1/z4/satz2 -/
def ersatzbezeichnungen (form : Form) (freierBeruf firmaEnthaeltAlleNamen : Bool) : Option (List Ersatz) :=
  if !freierBeruf then none
  else match form with
    | .offeneGesellschaft => some (Ersatz.partnerschaft :: (if firmaEnthaeltAlleNamen then [] else [Ersatz.undPartner]))
    | .kommanditgesellschaft => some [Ersatz.kommanditPartnerschaft]
    | _ => none

/-- Ebene, auf der nach § 19 Abs 2 nach einer natürlichen Person gesucht wird (Lesart). -/
inductive Haftungsebene where
  /-- Nur unmittelbare Gesellschafter (Wortlaut). -/
  | unmittelbar
  /-- Auf jeder Ebene (`RS0132498`, mehrstöckige OG). -/
  | alleEbenen
  deriving DecidableEq, Repr

/-- § 19 Abs 2: Bei OG und KG muss erkennbar sein, dass keine natürliche Person unbeschränkt haftet. `unmittelbarNatuerlich`: Ein unmittelbarer Gesellschafter ist eine unbeschränkt haftende
    natürliche Person; `mittelbarNatuerlich`: eine solche haftet auf einer tieferen Ebene. `true` heißt: der Umstand muss aus der Firma erkennbar sein; `false`: § 19 Abs 2 verlangt es nicht.
    @key p19/abs2 -/
def haftungsumstandErkennbarNoetig (form : Form) (lesart : Haftungsebene) (unmittelbarNatuerlich mittelbarNatuerlich : Bool) : Bool :=
  (form = .offeneGesellschaft || form = .kommanditgesellschaft) &&
    (match lesart with
      | .unmittelbar => !unmittelbarNatuerlich
      | .alleEbenen => !(unmittelbarNatuerlich || mittelbarNatuerlich))

/-! ## § 20: Fremde Namen -/

/-- Wessen Name in die Firma aufgenommen werden soll. -/
inductive Namensgeber where
  | einzelunternehmer
  | unbeschraenktHaftenderGesellschafter
  | kommanditist
  | andereMenschen
  deriving DecidableEq, Repr

/-- § 20: In die Firma eines Einzelunternehmers darf nur sein Name, in die Firma einer eingetragenen Personengesellschaft nur der Name eines unbeschränkt haftenden Gesellschafters aufgenommen
    werden; der Name jeder anderen Person ist verboten. Für andere Formen sagt § 20 nichts (`false`: § 20 verbietet es nicht).
    @key p20/t1 -/
def verbotenNach20 (form : Form) (n : Namensgeber) : Bool :=
  match form with
  | .einzelunternehmer => decide (n ≠ .einzelunternehmer)
  | .offeneGesellschaft => decide (n ≠ .unbeschraenktHaftenderGesellschafter)
  | .kommanditgesellschaft => decide (n ≠ .unbeschraenktHaftenderGesellschafter)
  | .sonstige => false

/-! ## Sätze -/

/-- Die Firma ist nur der Name: ohne Unternehmereigenschaft (§§ 1 bis 3) oder ohne Eintragung ist es keine Firma. -/
theorem firma_ist_name_nicht_traeger :
    istFirma true { dauerhafteOrganisation := true } = true ∧ istFirma false { dauerhafteOrganisation := true } = false ∧
    istFirma true {} = false := by decide

/-- Parteibezeichnung: erlaubt im Zivil- und Verwaltungsverfahren; im Strafverfahren nur nicht für Einzelunternehmer; sonst schweigt § 17. -/
theorem firma_partei_beispiele :
    firmaAlsPartei .zivilverfahren true = some true ∧ firmaAlsPartei .verwaltungsverfahren false = some true ∧
    firmaAlsPartei .strafverfahren true = some false ∧ firmaAlsPartei .strafverfahren false = some true ∧
    firmaAlsPartei .sonstiges true = none ∧ firmaAlsPartei .sonstiges false = none ∧
    firmaAlsPartei .verwaltungsstrafverfahren true = none ∧ firmaAlsPartei .verwaltungsstrafverfahren false = none := by decide

/-- Prüfung der Firma: Alles entschieden und gut ergibt `ja`; feststehende Mängel schlagen offene Wertungen; Offenes bleibt offen, wo es entscheidet. -/
theorem pruefung_beispiele :
    firmaOkWortlaut ⟨.ja, .ja, .nein, .neubildung⟩ = .ja ∧
    firmaOkWortlaut ⟨.nein, .offen, .offen, .neubildung⟩ = .nein ∧
    firmaOkWortlaut ⟨.ja, .ja, .ja, .neubildung⟩ = .nein ∧
    firmaOkWortlaut ⟨.ja, .ja, .offen, .neubildung⟩ = .offen ∧
    firmaOkWortlaut ({ bildung := .neubildung } : Pruefung) = .offen := by decide

/-- Beide Lesarten zur Firmenwahrheit: Bei einer abgeleiteten, irreführenden Firma verneint der Wortlaut, die Rechtsprechung bejaht; bei der Neubildung sind beide gleich. -/
theorem lesarten_gehen_auseinander :
    firmaOkWortlaut ⟨.ja, .ja, .ja, .abgeleitet⟩ = .nein ∧ firmaOkRechtsprechung ⟨.ja, .ja, .ja, .abgeleitet⟩ = .ja ∧
    firmaOkWortlaut ⟨.ja, .ja, .ja, .neubildung⟩ = firmaOkRechtsprechung ⟨.ja, .ja, .ja, .neubildung⟩ ∧
    firmaOkRechtsprechung ⟨.ja, .nein, .ja, .abgeleitet⟩ = .nein ∧ firmaOkRechtsprechung ⟨.nein, .ja, .nein, .abgeleitet⟩ = .nein := by decide

/-- Vor dem Firmenbuchgericht bleibt eine nicht ersichtliche Irreführung außer Betracht; eine ersichtliche zählt. -/
theorem firmenbuchgericht_irrefuehrung_nur_ersichtlich :
    firmaOkVorFirmenbuchgericht ⟨.ja, .ja, .ja, .neubildung⟩ false = .ja ∧
    firmaOkVorFirmenbuchgericht ⟨.ja, .ja, .ja, .neubildung⟩ true = .nein ∧
    firmaOkVorFirmenbuchgericht ⟨.ja, .ja, .offen, .neubildung⟩ true = .offen ∧
    firmaOkVorFirmenbuchgericht ⟨.ja, .ja, .ja, .abgeleitet⟩ true = .nein := by decide

/-- Zusätze: je Form der eigene, bei freiem Beruf der Hinweis (außer bei abweichendem Berufsrecht); die sonstige Form hat keinen aus § 19 Abs 1. -/
theorem zusaetze_beispiele :
    pflichtzusaetze .einzelunternehmer false false = [.eingetragenerUnternehmer] ∧
    pflichtzusaetze .offeneGesellschaft false false = [.offeneGesellschaft] ∧
    pflichtzusaetze .kommanditgesellschaft false false = [.kommanditgesellschaft] ∧
    pflichtzusaetze .offeneGesellschaft true false = [.offeneGesellschaft, .hinweisFreierBeruf] ∧
    pflichtzusaetze .offeneGesellschaft true true = [.offeneGesellschaft] ∧
    pflichtzusaetze .sonstige false false = [] ∧ pflichtzusaetze .sonstige true false = [.hinweisFreierBeruf] := by decide

/-- Ersatzbezeichnungen: nur bei freiem Beruf; „und (&) Partner“ nur, wenn nicht alle Namen in der Firma stehen. -/
theorem partnerschaft_beispiele :
    ersatzbezeichnungen .offeneGesellschaft true false = some [.partnerschaft, .undPartner] ∧
    ersatzbezeichnungen .offeneGesellschaft true true = some [.partnerschaft] ∧
    ersatzbezeichnungen .kommanditgesellschaft true false = some [.kommanditPartnerschaft] ∧
    ersatzbezeichnungen .offeneGesellschaft false false = none ∧ ersatzbezeichnungen .einzelunternehmer true false = none := by decide

/-- Haftungsumstand: bei OG und KG ohne natürliche Person erkennbar zu machen; bei Einzelunternehmern und sonstigen Formen verlangt § 19 Abs 2 nichts. -/
theorem haftungsumstand_beispiele :
    haftungsumstandErkennbarNoetig .offeneGesellschaft .unmittelbar false false = true ∧
    haftungsumstandErkennbarNoetig .kommanditgesellschaft .unmittelbar false false = true ∧
    haftungsumstandErkennbarNoetig .offeneGesellschaft .unmittelbar true false = false ∧
    haftungsumstandErkennbarNoetig .einzelunternehmer .unmittelbar false false = false ∧
    haftungsumstandErkennbarNoetig .sonstige .alleEbenen false false = false := by decide

/-- Mehrstöckige OG: Haftet nur auf tieferer Ebene eine natürliche Person, verlangt der Wortlaut den Hinweis, die Rechtsprechung nicht. Ohne natürliche Person auf irgendeiner Ebene verlangen es
    beide. -/
theorem mehrstoeckig_lesarten :
    haftungsumstandErkennbarNoetig .offeneGesellschaft .unmittelbar false true = true ∧
    haftungsumstandErkennbarNoetig .offeneGesellschaft .alleEbenen false true = false ∧
    haftungsumstandErkennbarNoetig .offeneGesellschaft .alleEbenen false false = true := by decide

/-- Fremde Namen: Verboten ist jeder andere als der eigene Name des Einzelunternehmers bzw. der Name eines unbeschränkt haftenden Gesellschafters; Kommanditisten und andere Personen sind verboten;
    bei sonstigen Formen verbietet § 20 nichts. -/
theorem fremde_namen_beispiele :
    verbotenNach20 .einzelunternehmer .einzelunternehmer = false ∧ verbotenNach20 .einzelunternehmer .andereMenschen = true ∧
    verbotenNach20 .offeneGesellschaft .unbeschraenktHaftenderGesellschafter = false ∧
    verbotenNach20 .offeneGesellschaft .kommanditist = true ∧ verbotenNach20 .kommanditgesellschaft .kommanditist = true ∧
    verbotenNach20 .kommanditgesellschaft .andereMenschen = true ∧ verbotenNach20 .sonstige .andereMenschen = false := by decide

end AustrianLawLean.UGB.Firma
