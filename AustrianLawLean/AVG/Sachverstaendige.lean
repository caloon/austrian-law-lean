import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Zeugen

/-!
# Sachverständige: Beiziehung, Ausschluss und Befangenheit, Geheimhaltung (§§ 52, 53 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 52 (`NOR40272701`), § 53 (`NOR40270754`).
Der Verweis auf § 7 (Befangenheit der Verwaltungsorgane) und die Gründe des § 7 Abs 1 Z 1, 2 und 4 stehen im AVG-Text, der in diesem Paket nicht modelliert ist; sie werden hier als Eingaben geführt. Die Aussageverweigerung und die Belehrung (§§ 49, 50) stehen in `AVG.Zeugen`, die Gebühren in `AVG.SachverstaendigenGebuehren`, die Geheimhaltung nach dem Informationsfreiheitsgesetz in `IFG.Geheimhaltung`.

Zitate:
* **§ 52 AVG:**
  * § 52 Abs 1: „Wird die Aufnahme eines Beweises durch Sachverständige notwendig, so sind die der Behörde beigegebenen oder zur Verfügung stehenden amtlichen Sachverständigen (Amtssachverständige) beizuziehen.“
  * § 52 Abs 2 Satz 1: „Die Behörde kann ausnahmsweise andere geeignete Personen als Sachverständige (nichtamtliche Sachverständige) heranziehen, wenn“
  * § 52 Abs 2 Z 1: „Amtssachverständige nicht zur Verfügung stehen,“
  * § 52 Abs 2 Z 2: „es mit Rücksicht auf die Besonderheit des Falles geboten ist oder“
  * § 52 Abs 2 Z 3: „davon eine wesentliche Beschleunigung des Verfahrens zu erwarten ist, die Heranziehung von der Partei, die den verfahrenseinleitenden Antrag gestellt hat, angeregt wird und die daraus entstehenden Kosten einen von dieser Partei bestimmten Betrag voraussichtlich nicht überschreiten.“
  * § 52 Abs 3 Satz 1: „Der Bestellung zum nichtamtlichen Sachverständigen hat Folge zu leisten, wer zur Erstattung von Gutachten der erforderten Art öffentlich bestellt ist oder wer die Wissenschaft, die Kunst oder das Gewerbe, deren Kenntnis die Voraussetzung der geforderten Begutachtung ist, öffentlich als Erwerb ausübt oder zu deren Ausübung öffentlich angestellt oder ermächtigt ist.“
  * § 52 Abs 3 Satz 2: „Nichtamtliche Sachverständige sind zu beeiden, wenn sie nicht schon für die Erstattung von Gutachten der erforderten Art im allgemeinen beeidet sind.“
  * § 52 Abs 3 Satz 3: „Die §§ 49 und 50 gelten auch für nichtamtliche Sachverständige.“
* **§ 53 AVG:**
  * § 53 Abs 1 Satz 1: „Auf Amtssachverständige ist § 7 anzuwenden.“
  * § 53 Abs 1 Satz 2: „Andere Sachverständige sind ausgeschlossen, wenn einer der Gründe des § 7 Abs. 1 Z 1, 2 und 4 zutrifft; außerdem können sie von einer Partei abgelehnt werden, wenn diese Umstände glaubhaft macht, die die Unbefangenheit oder Fachkunde des Sachverständigen in Zweifel stellen.“
  * § 53 Abs 1 Satz 3: „Die Ablehnung kann vor der Vernehmung des Sachverständigen, später aber nur dann erfolgen, wenn die Partei glaubhaft macht, daß sie den Ablehnungsgrund vorher nicht erfahren oder wegen eines für sie unüberwindbaren Hindernisses nicht rechtzeitig geltend machen konnte.“
  * § 53 Abs 2: „Die Entscheidung über den Ablehnungsantrag erfolgt durch Verfahrensanordnung.“
  * § 53 Abs 3: „Die Sachverständigen sind zur Geheimhaltung aller ihnen ausschließlich aus ihrer Tätigkeit bekannt gewordenen Tatsachen verpflichtet, soweit und solange dies aus den in § 6 Abs. 1 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 52 (5 Treffer), § 53 (1 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 53 Abs 1, Rechtsprechungssatz:** RS0040656 (OGH 3Ob545/88 u. a., 23. 6. 2022): »Die ständige oder häufige Abgabe von Gutachten gegen Bezahlung für eine Partei des Verwaltungsverfahrens ist geeignet, einen privaten Sachverständigen als befangen im Sinn des § 53 Abs 1 AVG erscheinen zu lassen.« Das Modell setzt das um: Dieser Umstand ist ein geeigneter Umstand für die Ablehnung (`staendige_gutachten_geeignet`); er geht über den Wortlaut hinaus.
* **§ 52, Stellung des Sachverständigen:** RS0049751 (OGH 4Ob306/86 u. a., 24. 5. 2016): »Der nichtamtliche Sachverständige ist nicht Teil der hoheitlichen Entscheidungsfindung, sondern lediglich ein Beweismittel« (das Gutachten »unterliegt der freien Beweiswürdigung der Behörde«). RS0049749 (OGH 4Ob306/86 u. a.): Der nichtamtliche Sachverständige ist »nach herrschender Lehre kein weisungsgebundenes Verwaltungsorgan«. RS0049746 (OGH 12Os111/94 u. a., 26. 1. 2016): »Nur der Amtssachverständige ist in den Bereich der Hoheitsverhaltung einbezogen und wird als integraler Bestandteil des behördlichen Verfahrens tätig«. RS0103741 (OGH 1Ob6/96 u. a., 24. 5. 2016): Der Amtssachverständige übt bei einem zwingend vorgesehenen Gutachten als Grundlage der Erteilung der Lenkerberechtigung hoheitliche Tätigkeit aus. Diese Sätze betreffen die Amtshaftung und die Einordnung; sie sind für die Rechenregel nicht einschlägig und nicht modelliert.
* **§ 52, ohne Umsetzung:** RS0049744 (OGH 4Ob306/86, 17. 11. 1987) betrifft das Bekanntwerden eines Gutachtens in den Medien (Indiskretion) und trägt zur Rechenregel nichts bei.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Beiziehung (`amtssv_beizuziehen`, `nichtamtlich_ausnahmsweise`):** Amtssachverständige sind beizuziehen, wenn sie zur Verfügung stehen; nichtamtliche nur ausnahmsweise in den drei Fällen, im dritten nur mit Beschleunigung, Anregung des Antragstellers und Kosten im Rahmen des von der Partei bestimmten Betrags (Betrag beidseitig geprüft).
* **Pflicht und Beeidigung (`bestellung_folgepflicht`, `beeidigung_nur_ohne_allgemeine`):** Wer öffentlich bestellt ist oder das Fach öffentlich als Erwerb ausübt oder öffentlich angestellt ist, muss der Bestellung Folge leisten; zu beeiden sind nichtamtliche Sachverständige, die nicht allgemein beeidet sind.
* **Ausschluss und Ablehnung (`ausschluss_gruende`, `amtssv_z3_nichtamtlicher_nicht`, `ablehnung_rechtzeitig`):** Bei Amtssachverständigen gelten alle Befangenheitsgründe des § 7, bei den anderen nur Z 1, 2 und 4; Z 3 (sonstige wichtige Gründe) wirkt dort nur über die Ablehnung durch die Partei, die vor der Vernehmung möglich ist, später nur mit Glaubhaftmachung.
* **Weigerung und Belehrung (`sachverstaendiger_wie_zeuge`):** Nichtamtliche Sachverständige haben das Weigerungsrecht und die Belehrung nach §§ 49 und 50 wie Zeugen (Rolle `nichtamtlicherSachverstaendiger` in `AVG.Zeugen`).
* **Geheimhaltung (`geheimhaltung_alle_drei`):** Die Pflicht besteht, soweit und solange ein Grund nach § 6 Abs 1 IFG vorliegt und sie erforderlich und verhältnismäßig ist.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob die Voraussetzungen in § 52 Abs 2 Z 3 (Beschleunigung, Anregung, Kosten) alle zusammen vorliegen müssen oder ob nur die Beschleunigung zu erwarten sein muss und das Übrige Folge ist, sagt der Wortlaut nicht ausdrücklich; das Modell verlangt alle drei.
* Ob in § 52 Abs 2 die „andere geeignete Personen“ bereits mit der Eignung feststehen müssen oder nur vor der Bestellung, sagt der Wortlaut nicht; das Modell nimmt die Eignung als Eingabe.
* Ob die Ablehnung „später“ (§ 53 Abs 1 Satz 3) an eine Frist gebunden ist, sagt der Wortlaut nicht; das Modell verlangt die Glaubhaftmachung.

**Annahmen:**
* Die Gründe des § 7 Abs 1 Z 1, 2 und 4 (selbst oder Angehörige beteiligt, Bevollmächtigter einer Partei, Mitwirkung am angefochtenen Bescheid im Berufungsverfahren) und Z 3 (sonstige wichtige Gründe) sind Eingaben; Angehörige sind nach `AVG.Angehoerige` zu bestimmen. Eignung, Zweckmäßigkeit, Verhältnismäßigkeit sind Wertungen mit der Voreinstellung offen.

## Nicht modelliert

* @nicht-modelliert p53/abs2: Die Entscheidung über die Ablehnung ergeht durch Verfahrensanordnung, eine Formvorschrift ohne Rechenregel.
* Die Wahl des Sachverständigen, sein Gutachten und dessen Beweiswürdigung, die Zusammensetzung des Kreises der öffentlich Bestellten und das Verfahren der Beeidigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53 AVG (Amts- und nichtamtliche Sachverständige, Ausschluss, Ablehnung, Geheimhaltung), OGH RS0040656 | `nichtamtlich_ausnahmsweise`, `ausschluss_gruende`, `amtssv_z3_nichtamtlicher_nicht`, `ablehnung_rechtzeitig`, `staendige_gutachten_geeignet`

namespace AustrianLawLean.AVG.Sachverstaendige

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Zeugen (Weigerung Rolle Belehrung)

/-- § 52 Abs 1: Ist die Aufnahme eines Beweises durch Sachverständige notwendig, sind die der Behörde beigegebenen oder zur
    Verfügung stehenden Amtssachverständigen beizuziehen (`ja`); stehen keine zur Verfügung, gilt Abs 2 (`nein`).
    @key p52/abs1 -/
def amtssvBeizuziehen (notwendig : Wertung) (amtlicheZurVerfuegung : Bool) : Wertung :=
  und notwendig (ofBool amtlicheZurVerfuegung)

/-- § 52 Abs 2 Z 3: die Beschleunigung, die Anregung des Antragstellers und die Kosten. -/
structure Beschleunigung where
  /-- Von der Heranziehung ist eine wesentliche Beschleunigung des Verfahrens zu erwarten. -/
  wesentlicheBeschleunigung : Wertung := .offen
  /-- Die Partei, die den verfahrenseinleitenden Antrag gestellt hat, regt die Heranziehung an. -/
  angeregtVonAntragsteller : Bool
  /-- Die voraussichtlichen Kosten in Cent. -/
  kostenCent : Nat
  /-- Der von der Partei bestimmte Betrag in Cent. -/
  parteiBetragCent : Nat

/-- Z 3 ist erfüllt: wesentliche Beschleunigung, Anregung und voraussichtlich keine Überschreitung des bestimmten Betrags.
    @key p52/abs2/z3 -/
def Beschleunigung.erfuellt (b : Beschleunigung) : Wertung :=
  und (und b.wesentlicheBeschleunigung (ofBool b.angeregtVonAntragsteller)) (ofBool (decide (b.kostenCent ≤ b.parteiBetragCent)))

/-- § 52 Abs 2: Die Behörde kann ausnahmsweise andere geeignete Personen als nichtamtliche Sachverständige heranziehen, wenn
    Amtssachverständige nicht zur Verfügung stehen (Z 1), es mit Rücksicht auf die Besonderheit des Falles geboten ist (Z 2) oder
    Z 3 erfüllt ist.
    @key p52/abs2/satz1, p52/abs2/z1, p52/abs2/z2, p52/abs2/z3 -/
def nichtamtlicherZulaessig (geeignetePerson : Wertung) (amtlicheNichtVerfuegbar : Bool) (besonderheitGeboten : Wertung)
    (z3 : Beschleunigung) : Wertung :=
  und geeignetePerson (oder (ofBool amtlicheNichtVerfuegbar) (oder besonderheitGeboten z3.erfuellt))

/-- § 52 Abs 3 Satz 1: Der Bestellung zum nichtamtlichen Sachverständigen hat Folge zu leisten, wer für Gutachten der erforderten
    Art öffentlich bestellt ist, die Wissenschaft, die Kunst oder das Gewerbe öffentlich als Erwerb ausübt oder zu deren Ausübung
    öffentlich angestellt oder ermächtigt ist.
    @key p52/abs3/satz1 -/
def folgepflicht (oeffentlichBestellt oeffentlichAlsErwerb oeffentlichAngestelltOderErmaechtigt : Bool) : Bool :=
  oeffentlichBestellt || oeffentlichAlsErwerb || oeffentlichAngestelltOderErmaechtigt

/-- § 52 Abs 3 Satz 2: Nichtamtliche Sachverständige sind zu beeiden, wenn sie nicht schon für Gutachten der erforderten Art im
    allgemeinen beeidet sind.
    @key p52/abs3/satz2 -/
def beeidigungNoetig (allgemeinBeeidet : Bool) : Bool := !allgemeinBeeidet

/-- Die Gründe des § 7 Abs 1 Z 1, 2 und 4, die für Sachverständige gelten.

    Hinweis zur Pflege: Diese Gründe sind hier vorläufig selbst definiert. Sie sind später auf AVG.Befangenheit (Paket 1 des
    AVG, noch nicht im Hauptzweig; hier bewusst nicht importiert) umzustellen. -/
structure Ausschlussgruende where
  /-- Z 1: Der Sachverständige ist an der Sache selbst beteiligt. -/
  selbstBeteiligt : Bool
  /-- Z 1: Ein Angehöriger (§ 36a) oder eine von ihm vertretene schutzberechtigte Person ist beteiligt. -/
  angehoerigerOderSchutzberechtigterBeteiligt : Wertung := .offen
  /-- Z 2: Er war in der Sache Bevollmächtigter einer Partei oder ist es noch. -/
  bevollmaechtigterEinerPartei : Bool
  /-- Z 4: Er hat im Berufungsverfahren an der Erlassung des angefochtenen Bescheides oder der Berufungsvorentscheidung mitgewirkt. -/
  imBerufungsverfahrenMitgewirkt : Bool

/-- Einer der Gründe der Z 1, 2 und 4 trifft zu (später auf das Befangenheitsmodul des AVG umzustellen, siehe `Ausschlussgruende`).
    @key p53/abs1/satz2 -/
def Ausschlussgruende.ausgeschlossen (g : Ausschlussgruende) : Wertung :=
  oder (oder (ofBool g.selbstBeteiligt) g.angehoerigerOderSchutzberechtigterBeteiligt)
    (oder (ofBool g.bevollmaechtigterEinerPartei) (ofBool g.imBerufungsverfahrenMitgewirkt))

/-- § 53 Abs 1 Satz 1: Auf Amtssachverständige ist § 7 anzuwenden (später auf das Befangenheitsmodul des AVG umzustellen, siehe `Ausschlussgruende`): Zu den Gründen der Z 1, 2 und 4 kommt Z 3 (sonstige wichtige
    Gründe, die die volle Unbefangenheit in Zweifel ziehen).
    @key p53/abs1/satz1 -/
def amtssachverstaendigerAusgeschlossen (g : Ausschlussgruende) (sonstigeWichtigeGruende : Wertung) : Wertung :=
  oder g.ausgeschlossen sonstigeWichtigeGruende

/-- § 53 Abs 1 Satz 2, erster Teil: Andere Sachverständige sind ausgeschlossen, wenn einer der Gründe des § 7 Abs 1 Z 1, 2 und 4
    zutrifft.
    @key p53/abs1/satz2 -/
def nichtamtlicherAusgeschlossen (g : Ausschlussgruende) : Wertung := g.ausgeschlossen

/-- Ein Umstand, der die Unbefangenheit oder Fachkunde in Zweifel stellen kann. Die ständige oder häufige Abgabe von Gutachten gegen
    Bezahlung für eine Partei ist ein solcher Umstand (RS0040656). Sonst entscheidet die Wertung des Aufrufers.
    @key p53/abs1/satz2 -/
def umstandGeeignet (staendigeGutachtenFuerPartei : Bool) (sonstigerUmstand : Wertung) : Wertung :=
  if staendigeGutachtenFuerPartei then ja else sonstigerUmstand

/-- § 53 Abs 1 Satz 2, zweiter Teil: Andere Sachverständige können von einer Partei abgelehnt werden, wenn diese Umstände glaubhaft
    macht, die die Unbefangenheit oder Fachkunde in Zweifel stellen.
    @key p53/abs1/satz2 -/
def ablehnbar (umstandGeeignetWertung : Wertung) (glaubhaftGemacht : Bool) : Wertung :=
  und umstandGeeignetWertung (ofBool glaubhaftGemacht)

/-- § 53 Abs 1 Satz 3: Die Ablehnung kann vor der Vernehmung erfolgen, später nur, wenn die Partei glaubhaft macht, dass sie den
    Grund vorher nicht erfahren oder wegen eines unüberwindbaren Hindernisses nicht rechtzeitig geltend machen konnte.
    @key p53/abs1/satz3 -/
def ablehnungRechtzeitig (vorVernehmung : Bool) (spaeterGlaubhaft : Wertung) : Wertung :=
  if vorVernehmung then ja else spaeterGlaubhaft

/-- Die Ablehnung ist möglich, wenn der Umstand geeignet ist, die Partei ihn glaubhaft macht und sie rechtzeitig erfolgt.
    @key p53/abs1/satz2, p53/abs1/satz3 -/
def ablehnungMoeglich (umstandGeeignetWertung : Wertung) (glaubhaftGemacht vorVernehmung : Bool) (spaeterGlaubhaft : Wertung) : Wertung :=
  und (ablehnbar umstandGeeignetWertung glaubhaftGemacht) (ablehnungRechtzeitig vorVernehmung spaeterGlaubhaft)

/-- § 53 Abs 3: Die Sachverständigen sind zur Geheimhaltung der ihnen ausschließlich aus ihrer Tätigkeit bekannt gewordenen
    Tatsachen verpflichtet, soweit und solange dies aus den in § 6 Abs 1 IFG genannten Gründen erforderlich und verhältnismäßig ist.
    @key p53/abs3 -/
def geheimhaltungspflicht (grundNachIFG erforderlich verhaeltnismaessig : Wertung) : Wertung :=
  und grundNachIFG (und erforderlich verhaeltnismaessig)

/-- § 52 Abs 3 Satz 3: Die §§ 49 und 50 gelten auch für nichtamtliche Sachverständige. Das Weigerungsrecht richtet sich daher nach
    `AVG.Zeugen.Weigerung` mit der Rolle `nichtamtlicherSachverstaendiger`; die Belehrung ist `AVG.Zeugen.Belehrung`.
    @key p52/abs3/satz3 -/
def weigerungsrecht (w : Weigerung) : Wertung := Weigerung.recht { w with rolle := Rolle.nichtamtlicherSachverstaendiger }

/-- Ein Beispiel für eine Beschleunigung: erwartet, angeregt, Kosten im Rahmen. -/
def musterBeschleunigung : Beschleunigung where
  wesentlicheBeschleunigung := .ja
  angeregtVonAntragsteller := true
  kostenCent := 100000
  parteiBetragCent := 100000

/-- Ein Beispiel ohne Ausschlussgrund. -/
def musterGruende : Ausschlussgruende where
  selbstBeteiligt := false
  angehoerigerOderSchutzberechtigterBeteiligt := .nein
  bevollmaechtigterEinerPartei := false
  imBerufungsverfahrenMitgewirkt := false

theorem amtssv_beizuziehen :
    amtssvBeizuziehen .ja true = ja ∧ amtssvBeizuziehen .ja false = nein ∧ amtssvBeizuziehen .nein true = nein ∧
    amtssvBeizuziehen .offen true = offen := by decide

/-- Die Ausnahme: Z 1, Z 2 oder Z 3; Z 3 verlangt alle drei Merkmale, der Betrag ist beidseitig geprüft. -/
theorem nichtamtlich_ausnahmsweise :
    nichtamtlicherZulaessig .ja true .nein { musterBeschleunigung with angeregtVonAntragsteller := false } = ja ∧
    nichtamtlicherZulaessig .ja false .ja { musterBeschleunigung with angeregtVonAntragsteller := false } = ja ∧
    nichtamtlicherZulaessig .ja false .nein musterBeschleunigung = ja ∧
    nichtamtlicherZulaessig .ja false .nein { musterBeschleunigung with kostenCent := 100001 } = nein ∧
    nichtamtlicherZulaessig .ja false .nein { musterBeschleunigung with angeregtVonAntragsteller := false } = nein ∧
    nichtamtlicherZulaessig .ja false .nein { musterBeschleunigung with wesentlicheBeschleunigung := .nein } = nein ∧
    nichtamtlicherZulaessig .nein true .ja musterBeschleunigung = nein ∧
    nichtamtlicherZulaessig .ja false .nein { musterBeschleunigung with wesentlicheBeschleunigung := .offen } = offen := by decide

theorem bestellung_folgepflicht :
    folgepflicht true false false = true ∧ folgepflicht false true false = true ∧ folgepflicht false false true = true ∧
    folgepflicht false false false = false := by decide

theorem beeidigung_nur_ohne_allgemeine : beeidigungNoetig false = true ∧ beeidigungNoetig true = false := by decide

/-- Jeder der Gründe der Z 1, 2 und 4 schließt aus; ein offener Grund bleibt offen, ein feststehender schlägt ihn. -/
theorem ausschluss_gruende :
    musterGruende.ausgeschlossen = nein ∧
    { musterGruende with selbstBeteiligt := true }.ausgeschlossen = ja ∧
    { musterGruende with angehoerigerOderSchutzberechtigterBeteiligt := .ja }.ausgeschlossen = ja ∧
    { musterGruende with bevollmaechtigterEinerPartei := true }.ausgeschlossen = ja ∧
    { musterGruende with imBerufungsverfahrenMitgewirkt := true }.ausgeschlossen = ja ∧
    { musterGruende with angehoerigerOderSchutzberechtigterBeteiligt := .offen }.ausgeschlossen = offen ∧
    { musterGruende with angehoerigerOderSchutzberechtigterBeteiligt := .offen, selbstBeteiligt := true }.ausgeschlossen = ja := by
  decide

/-- Z 3 (sonstige wichtige Gründe) schließt nur Amtssachverständige aus, nicht andere Sachverständige; diese können abgelehnt werden. -/
theorem amtssv_z3_nichtamtlicher_nicht :
    amtssachverstaendigerAusgeschlossen musterGruende .ja = ja ∧ nichtamtlicherAusgeschlossen musterGruende = nein ∧
    nichtamtlicherAusgeschlossen { musterGruende with selbstBeteiligt := true } = ja ∧
    nichtamtlicherAusgeschlossen { musterGruende with imBerufungsverfahrenMitgewirkt := true } = ja := by decide

/-- RS0040656: Ständige Gutachten für eine Partei ist ein geeigneter Umstand. -/
theorem staendige_gutachten_geeignet :
    umstandGeeignet true .nein = ja ∧ umstandGeeignet false .nein = nein ∧ umstandGeeignet false .offen = offen := by decide

/-- Ablehnung: vor der Vernehmung ohne weiteres, später nur mit Glaubhaftmachung, und nur bei geeignetem, glaubhaft gemachtem
    Umstand. -/
theorem ablehnung_rechtzeitig :
    ablehnungMoeglich .ja true true .nein = ja ∧ ablehnungMoeglich .ja true false .ja = ja ∧
    ablehnungMoeglich .ja true false .nein = nein ∧ ablehnungMoeglich .ja false true .ja = nein ∧
    ablehnungMoeglich .nein true true .ja = nein ∧ ablehnungMoeglich .offen true true .ja = offen := by decide

/-- § 52 Abs 3 Satz 3: Der nichtamtliche Sachverständige hat dasselbe Weigerungsrecht wie ein Zeuge (Vermögensnachteil zählt, anders
    als beim Beteiligten nach § 51), und die Belehrung nach § 50 verlangt dieselben sechs Bestandteile. -/
theorem sachverstaendiger_wie_zeuge (w : Weigerung) :
    weigerungsrecht w = Weigerung.recht { w with rolle := Rolle.zeuge } ∧
    (Belehrung.mk true true true true true true).vollstaendig = true ∧
    (Belehrung.mk true true true true true false).vollstaendig = false := by
  refine ⟨?_, by decide, by decide⟩
  simp [weigerungsrecht, Weigerung.recht, Weigerung.grundZ1, Weigerung.grundZ2, Weigerung.grundZ3, Weigerung.grundAbs2]

theorem geheimhaltung_alle_drei :
    geheimhaltungspflicht .ja .ja .ja = ja ∧ geheimhaltungspflicht .nein .ja .ja = nein ∧
    geheimhaltungspflicht .ja .nein .ja = nein ∧ geheimhaltungspflicht .ja .ja .nein = nein ∧
    geheimhaltungspflicht .ja .offen .ja = offen := by decide

end AustrianLawLean.AVG.Sachverstaendige
