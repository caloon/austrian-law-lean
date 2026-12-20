import AustrianLawLean.StPO.Akteneinsicht
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Akteneinsicht der Opfer und privatrechtliche Ansprüche (§§ 68, 69 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 68 (`NOR40217875`), § 69 (`NOR40267164`).
Die Akteneinsicht des Beschuldigten und seines Verteidigers (§§ 51 bis 54) steht in `StPO.Akteneinsicht`, die Begriffe Opfer und Privatbeteiligter (§ 65) und die Rechte der Opfer (§§ 66, 67) stehen in `StPO.Rechte`, die Schutzbedürftigkeit und die Information der Opfer (§§ 66a, 66b, 70) in `StPO.OpferSchutzInformation`.

Das Modul rechnet, **wer als Opfer, Privatbeteiligter oder Privatankläger Akteneinsicht hat und wann sie beschränkt werden darf** (§ 68), **welche Ansprüche der Privatbeteiligte geltend machen kann, wie ein Vergleich zu behandeln ist und wann Sachen an das Opfer zurückzugeben sind** (§ 69).

Zitate:
* **§ 68 StPO:**
  * § 68 Abs 1 Satz 1: „Privatbeteiligte und Privatankläger sind zur Akteneinsicht berechtigt, soweit ihre Interessen betroffen sind; hiefür gelten die §§ 51, 52 Abs. 1, Abs. 2 Z 1, 3 und 4 sowie 53 sinngemäß.“
  * § 68 Abs 1 Satz 2: „Im Übrigen darf die Akteneinsicht nur verweigert oder beschränkt werden, soweit durch sie der Zweck der Ermittlungen oder eine unbeeinflusste Aussage als Zeuge gefährdet wäre.“
  * § 68 Abs 2: „Dieses Recht auf Akteneinsicht steht auch Opfern zu, die nicht als Privatbeteiligte am Verfahren mitwirken.“
  * § 68 Abs 3: „Das Verbot der Veröffentlichung nach § 54 gilt für Opfer, Privatbeteiligte und Privatankläger sinngemäß.“
* **§ 69 StPO:**
  * § 69 Abs 1 Satz 1: „Der Privatbeteiligte kann einen aus der Straftat abgeleiteten, auf Leistung, Feststellung oder Rechtsgestaltung gerichteten Anspruch gegen den Beschuldigten geltend machen.“
  * § 69 Abs 1 Satz 2: „Die Gültigkeit einer Ehe oder eingetragenen Partnerschaft kann im Strafverfahren jedoch immer nur als Vorfrage (§ 15) beurteilt werden.“
  * § 69 Abs 2 Satz 1: „Das Gericht hat im Hauptverfahren jederzeit einen Vergleich über privatrechtliche Ansprüche zu Protokoll zu nehmen.“
  * § 69 Abs 2 Satz 2: „Es kann den Privatbeteiligten und den Beschuldigten auch auf Antrag oder von Amts wegen zu einem Vergleichsversuch laden und einen Vorschlag für einen Vergleich unterbreiten.“
  * § 69 Abs 2 Satz 3: „Kommt ein Vergleich zustande, so sind dem Privatbeteiligten, der Staatsanwaltschaft und dem Beschuldigten Vergleichsausfertigungen auszufolgen.“
  * § 69 Abs 3: „Im Fall einer Sicherstellung nach § 110 Abs. 1 Z 2 hat die Staatsanwaltschaft die Rückgabe des Gegenstandes oder Vermögenswertes an das Opfer anzuordnen, wenn eine Beschlagnahme aus Beweisgründen nicht erforderlich ist und in die Rechte Dritter dadurch nicht eingegriffen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 68 (81 Treffer), § 69 (21 Treffer). Nicht abgefragt: VwGH und VfGH. Es fehlen 71 (§ 68) und 11 (§ 69) Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: die Rechtssätze zu § 68 und § 69 **in der früheren Gliederung** (Ausschluss von Richtern: RS0109958, RS0115283, RS0097408, RS0102097), RS0129845 (§ 54, steht in `StPO.Akteneinsicht`).

* **OGH RS0143727** (`ECLI:AT:OGH0002:2026:RS0143727`, 14Os33/26y, Normen StPO § 68, § 71): »Im Verfahren zur Ausforschung des Beschuldigten auf Verlangen des Opfers nach § 71 Abs 1 und 2 StPO steht dem Opfer das Recht auf Akteneinsicht gemäß § 68 Abs 2 (iVm Abs 1) StPO zu.« Das bildet `akteneinsichtAusforschung` ab.
* **OGH RS0130256** (`ECLI:AT:OGH0002:2015:RS0130256`, 11Os2/15a, Norm StPO § 69 Abs 1): »Privatbeteiligter (§ 65 Z 2 StPO) kann nur sein, wer Opfer (§ 65 Z 1 StPO) ist.« Das bildet `anspruchGeltendMachbar` ab (über `Rechte.istPrivatbeteiligter`).
* **OGH RS0128153** (`ECLI:AT:OGH0002:2012:RS0128153`, 12Os83/12s, Norm StPO § 69 Abs 2): »Protokolliert das Gericht im Hauptverfahren gemäß § 69 Abs 2 StPO einen Vergleich über privatrechtliche Ansprüche, verliert der Privatbeteiligte ipso iure seine Parteistellung, ohne dass es einer Gerichtsentscheidung bedarf.« Das bildet `parteistellungNachVergleich` ab.
* **OGH RS0134321** (`ECLI:AT:OGH0002:2023:RS0134321`, 14Os137/22m, Norm StPO § 69 Abs 3): »Die Möglichkeit einer Übertragung von (anderen) Vermögenswerten (als in behördlicher Verwahrung befindlichen körperlichen Gegenständen) an Opfer oder Privatbeteiligte schon im Ermittlungsverfahren oder vor einer die Anklage erledigenden Gerichtsentscheidung ist weder aus § 114 Abs 2 StPO noch aus § 69 Abs 3 oder § 367 Abs 2 StPO abzuleiten.« Das bildet `rechtsgrundlageAbs3` ab.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit ihre Interessen betroffen sind‘ (§ 68 Abs 1 Satz 1):** Die Berechtigung besteht, soweit die Interessen betroffen sind, und nur dann; ob das der Fall ist, ist eine Wertung (Eingabe).
* **‚Im Übrigen‘ (§ 68 Abs 1 Satz 2):** Der vorangehende Satz erklärt die §§ 51 bis 53 für sinngemäß anwendbar, darunter § 51 Abs 2 mit eigenen Beschränkungsgründen (siehe `StPO.Akteneinsicht`). ‚Im Übrigen‘ heißt: außerhalb dieser Gründe darf die Einsicht nur bei Gefährdung des Zwecks der Ermittlungen oder einer unbeeinflussten Zeugenaussage verweigert oder beschränkt werden. Das Modell trennt beides (`einsichtVerweigernOderBeschraenken`): Greift ein Beschränkungsgrund der sinngemäß geltenden §§ 51 bis 53, regeln diese Vorschriften den Fall und Satz 2 sagt nichts (`nichtGeregelt`); sonst gilt für den Rest die notwendige Bedingung (ohne beide Gefährdungen ausgeschlossen). Ob ein Beschränkungsgrund der §§ 51 bis 53 vorliegt, ist eine Wertung (Eingabe).
* **‚Sinngemäß‘ (§ 68 Abs 1 Satz 1, Abs 3):** Für die Kopien gelten die Gebührenfreiheiten des § 52 Abs 2 Z 1, 3 und 4, nicht die der Z 2 (Haft des Beschuldigten); das Modell ruft `Akteneinsicht.gebuehrenfrei` mit ‚nicht in Haft‘ auf. Das Veröffentlichungsverbot ruft `Akteneinsicht.veroeffentlichungUntersagt` auf.
* **‚Jederzeit‘ (§ 69 Abs 2 Satz 1):** In jedem Stadium des Hauptverfahrens; im Ermittlungsverfahren sagt der Satz nichts.
* **‚Immer nur als Vorfrage‘ (§ 69 Abs 1 Satz 2):** Notwendige Bedingung für die Beurteilung der Gültigkeit einer Ehe oder eingetragenen Partnerschaft.

## Befunde

* **Akteneinsicht (`akteneinsicht_beispiele`):** Privatbeteiligte, Privatankläger und Opfer ohne Beteiligung haben Einsicht, soweit ihre Interessen betroffen sind; Kopien sind bei Verfahrenshilfe, für Befunde und Gutachten sowie für das Protokoll der eigenen Vernehmung gebührenfrei; verweigert oder beschränkt wird nur bei Gefährdung.
* **Ansprüche (`anspruch_beispiele`):** Nur ein Opfer, das als Privatbeteiligter mitwirkt, kann einen aus der Straftat abgeleiteten Anspruch auf Leistung, Feststellung oder Rechtsgestaltung geltend machen; die Gültigkeit einer Ehe nur als Vorfrage.
* **Vergleich (`vergleich_beispiele`):** Im Hauptverfahren jederzeit zu Protokoll; Ausfertigungen an Privatbeteiligten, Staatsanwaltschaft und Beschuldigten; der Privatbeteiligte verliert dadurch seine Parteistellung.
* **Rückgabe (`rueckgabe_beispiele`):** Bei Sicherstellung nach § 110 Abs 1 Z 2 ordnet die Staatsanwaltschaft die Rückgabe an, wenn keine Beschlagnahme aus Beweisgründen und kein Eingriff in Rechte Dritter; andere Vermögenswerte als verwahrte körperliche Gegenstände trägt Abs 3 nicht.

**Annahmen:** Alle Wertungen sind Eingaben. Die Verweise auf §§ 15, 110, 114 StPO werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

Nichts; alle Absätze und Sätze der §§ 68 und 69 sind einer Rechenregel zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68, 69 StPO, OGH RS0143727, RS0130256, RS0128153, RS0134321 | `akteneinsicht_beispiele`, `anspruch_beispiele`, `vergleich_beispiele`, `rueckgabe_beispiele`

namespace AustrianLawLean.StPO.OpferAkteneinsichtAnsprueche

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 68: Akteneinsicht -/

/-- Wer Akteneinsicht begehrt (§ 68 Abs 1 und 2). -/
inductive Stellung where
  | privatbeteiligter
  | privatanklaeger
  /-- Ein Opfer, das nicht als Privatbeteiligter am Verfahren mitwirkt. -/
  | opferOhneBeteiligung
  | sonstige
  deriving DecidableEq, Repr

/-- § 68 Abs 1 Satz 1 und Abs 2: Privatbeteiligte und Privatankläger (Abs 1) und Opfer, die nicht als Privatbeteiligte mitwirken (Abs 2), sind zur Akteneinsicht berechtigt, soweit ihre Interessen betroffen sind. Die Berechtigung
    besteht genau soweit (`Wertung`); für sonstige Personen sagt § 68 nichts (`nichtGeregelt`).
    * @key p68/abs1/satz1
    * @key p68/abs2 -/
def akteneinsichtBerechtigt (s : Stellung) (interessenBetroffen : Wertung) : Ausgang :=
  match s with
  | .sonstige => .nichtGeregelt
  | _ => vonWertungAusloesend interessenBetroffen

/-- Rechtsprechung (RS0143727): Im Verfahren zur Ausforschung des Beschuldigten auf Verlangen des Opfers nach § 71 Abs 1 und 2 steht dem Opfer das Recht auf Akteneinsicht nach § 68 Abs 2 in Verbindung mit Abs 1 zu. Für ein Opfer
    gilt die Regel des § 68 Abs 2; für andere Personen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 68. -/
def akteneinsichtAusforschung (opfer : Bool) (interessenBetroffen : Wertung) : Ausgang :=
  if opfer then akteneinsichtBerechtigt .opferOhneBeteiligung interessenBetroffen else .nichtGeregelt

/-- § 68 Abs 1 Satz 1 (sinngemäß § 52 Abs 2 Z 1, 3, 4): Kopien sind gebührenfrei, wenn Verfahrenshilfe bewilligt wurde, für Befunde und Gutachten und für das Protokoll der eigenen Vernehmung. Die Gebührenfreiheit der Z 2 (Haft des
    Beschuldigten) gilt nicht; sie wird mit ‚nicht in Haft‘ ausgeschlossen. Nur für Berechtigte (`akteneinsichtBerechtigt` besteht).
    * @key p68/abs1/satz1 -/
def kopienGebuehrenfrei (s : Stellung) (interessenBetroffen : Wertung) (verfahrenshilfeBewilligt : Bool) (k : AustrianLawLean.StPO.Akteneinsicht.Kopieart) : Ausgang :=
  if akteneinsichtBerechtigt s interessenBetroffen = .besteht then AustrianLawLean.StPO.Akteneinsicht.gebuehrenfrei verfahrenshilfeBewilligt false true k else .nichtGeregelt

/-- § 68 Abs 1 Satz 2: Im Übrigen darf die Akteneinsicht nur verweigert oder beschränkt werden, soweit durch sie der Zweck der Ermittlungen oder eine unbeeinflusste Aussage als Zeuge gefährdet wäre. ‚Im Übrigen‘ kommt nach Satz 1, der die §§ 51, 52 und 53 sinngemäß für anwendbar erklärt:
    Greift ein Beschränkungsgrund dieser Vorschriften (`beschraenkungsgrundNach51Bis53`), regeln sie den Fall und Satz 2 sagt nichts (`nichtGeregelt`). Sonst gilt die notwendige Bedingung: ohne eine der beiden Gefährdungen ausgeschlossen; mit Gefährdung entscheidet der Satz allein
    nichts (`nichtGeregelt`). Ist offen, ob ein Beschränkungsgrund der §§ 51 bis 53 vorliegt, ist das Ergebnis offen, außer beide Wege führen zu `nichtGeregelt`.
    * @key p68/abs1/satz2 -/
def einsichtVerweigernOderBeschraenken (beschraenkungsgrundNach51Bis53 zweckDerErmittlungenGefaehrdet unbeeinflussteZeugenaussageGefaehrdet : Wertung) : Ausgang :=
  let rest := vonWertungNotwendig (Wertung.oder zweckDerErmittlungenGefaehrdet unbeeinflussteZeugenaussageGefaehrdet)
  match beschraenkungsgrundNach51Bis53 with
  | .ja => .nichtGeregelt
  | .nein => rest
  | .offen => if rest = .nichtGeregelt then .nichtGeregelt else .offen

/-- § 68 Abs 3: Das Verbot der Veröffentlichung nach § 54 gilt für Opfer, Privatbeteiligte und Privatankläger sinngemäß. Für diese ruft die Funktion `Akteneinsicht.veroeffentlichungUntersagt` auf; für sonstige Personen sagt § 68 nichts.
    * @key p68/abs3 -/
def veroeffentlichungUntersagtFuer (s : Stellung) (enthaeltPersonenbezogeneDatenAnderer bereitsOeffentlich breiteOeffentlichkeit : Bool) (geheimhaltungsinteressenUeberwiegen : Wertung) : Ausgang :=
  match s with
  | .sonstige => .nichtGeregelt
  | _ => AustrianLawLean.StPO.Akteneinsicht.veroeffentlichungUntersagt enthaeltPersonenbezogeneDatenAnderer bereitsOeffentlich breiteOeffentlichkeit geheimhaltungsinteressenUeberwiegen

theorem akteneinsicht_beispiele :
    akteneinsichtBerechtigt .privatbeteiligter .ja = .besteht ∧ akteneinsichtBerechtigt .privatanklaeger .ja = .besteht ∧ akteneinsichtBerechtigt .opferOhneBeteiligung .ja = .besteht ∧
    akteneinsichtBerechtigt .privatbeteiligter .nein = .ausgeschlossen ∧ akteneinsichtBerechtigt .privatbeteiligter .offen = .offen ∧ akteneinsichtBerechtigt .sonstige .ja = .nichtGeregelt ∧
    akteneinsichtAusforschung true .ja = .besteht ∧ akteneinsichtAusforschung false .ja = .nichtGeregelt ∧
    kopienGebuehrenfrei .privatbeteiligter .ja true .sonstiges = .besteht ∧ kopienGebuehrenfrei .privatbeteiligter .ja false .befundOderGutachten = .besteht ∧
    kopienGebuehrenfrei .privatbeteiligter .ja false .vernehmungsprotokoll = .besteht ∧ kopienGebuehrenfrei .privatbeteiligter .ja false .aktenstueckFuerTatverdachtOderHaftgruende = .nichtGeregelt ∧
    kopienGebuehrenfrei .sonstige .ja true .sonstiges = .nichtGeregelt ∧
    einsichtVerweigernOderBeschraenken .nein .nein .nein = .ausgeschlossen ∧ einsichtVerweigernOderBeschraenken .nein .ja .nein = .nichtGeregelt ∧ einsichtVerweigernOderBeschraenken .nein .nein .ja = .nichtGeregelt ∧
    einsichtVerweigernOderBeschraenken .nein .offen .nein = .offen ∧
    einsichtVerweigernOderBeschraenken .ja .nein .nein = .nichtGeregelt ∧ einsichtVerweigernOderBeschraenken .ja .ja .nein = .nichtGeregelt ∧ einsichtVerweigernOderBeschraenken .ja .offen .offen = .nichtGeregelt ∧
    einsichtVerweigernOderBeschraenken .offen .nein .nein = .offen ∧ einsichtVerweigernOderBeschraenken .offen .ja .nein = .nichtGeregelt ∧ einsichtVerweigernOderBeschraenken .offen .offen .nein = .offen ∧
    veroeffentlichungUntersagtFuer .opferOhneBeteiligung true false true .ja = .ausgeschlossen ∧ veroeffentlichungUntersagtFuer .sonstige true false true .ja = .nichtGeregelt ∧
    veroeffentlichungUntersagtFuer .privatanklaeger true true true .ja = .nichtGeregelt := by
  decide

/-! ## § 69: Privatrechtliche Ansprüche -/

/-- Die Art des Anspruchs (§ 69 Abs 1 Satz 1). -/
inductive Anspruchsart where
  | leistung
  | feststellung
  | rechtsgestaltung
  | andere
  deriving DecidableEq, Repr

/-- § 69 Abs 1 Satz 1 mit RS0130256: Der Privatbeteiligte kann einen aus der Straftat abgeleiteten, auf Leistung, Feststellung oder Rechtsgestaltung gerichteten Anspruch gegen den Beschuldigten geltend machen. Privatbeteiligter ist nur, wer Opfer ist und
    sich beteiligt (`Rechte.istPrivatbeteiligter`). Hinreichend: Privatbeteiligter, Ableitung aus der Straftat (`Wertung`) und eine der drei Anspruchsarten; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p69/abs1/satz1 -/
def anspruchGeltendMachbar (b : AustrianLawLean.StPO.Rechte.Betroffener) (ausDerStraftatAbgeleitet : Wertung) (art : Anspruchsart) : Ausgang :=
  vonWertungHinreichend
    (Wertung.und (Wertung.ofBool (AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b))
      (Wertung.und ausDerStraftatAbgeleitet (Wertung.ofBool (art != .andere))))

/-- § 69 Abs 1 Satz 2: Die Gültigkeit einer Ehe oder eingetragenen Partnerschaft kann im Strafverfahren immer nur als Vorfrage (§ 15) beurteilt werden. Notwendige Bedingung: Wird sie nicht als Vorfrage beurteilt, ist die Beurteilung
    ausgeschlossen; als Vorfrage sagt der Satz allein nichts.
    * @key p69/abs1/satz2 -/
def eheGueltigkeitBeurteilbar (alsVorfrage : Bool) : Ausgang := if alsVorfrage then .nichtGeregelt else .ausgeschlossen

/-- § 69 Abs 2 Satz 1: Das Gericht hat im Hauptverfahren jederzeit einen Vergleich über privatrechtliche Ansprüche zu Protokoll zu nehmen. Im Hauptverfahren `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p69/abs2/satz1 -/
def vergleichZuProtokoll (imHauptverfahren : Bool) : Ausgang := if imHauptverfahren then .besteht else .nichtGeregelt

/-- § 69 Abs 2 Satz 2: Das Gericht kann den Privatbeteiligten und den Beschuldigten auf Antrag oder von Amts wegen zu einem Vergleichsversuch laden und einen Vorschlag unterbreiten. Befugnis, wenn es einen Privatbeteiligten und
    einen Beschuldigten gibt; sonst sagt der Satz nichts.
    * @key p69/abs2/satz2 -/
def vergleichsversuchBefugt (privatbeteiligterVorhanden beschuldigterVorhanden : Bool) : Ausgang :=
  if privatbeteiligterVorhanden && beschuldigterVorhanden then .besteht else .nichtGeregelt

/-- Die Empfänger der Vergleichsausfertigungen (§ 69 Abs 2 Satz 3). -/
inductive Empfaenger where
  | privatbeteiligter
  | staatsanwaltschaft
  | beschuldigter
  deriving DecidableEq, Repr

/-- § 69 Abs 2 Satz 3: Kommt ein Vergleich zustande, sind dem Privatbeteiligten, der Staatsanwaltschaft und dem Beschuldigten Vergleichsausfertigungen auszufolgen. Ohne Vergleich: keine Aussage (`none`).
    * @key p69/abs2/satz3 -/
def vergleichsausfertigungen (vergleichZustandegekommen : Bool) : Option (List Empfaenger) :=
  if vergleichZustandegekommen then some [.privatbeteiligter, .staatsanwaltschaft, .beschuldigter] else none

/-- Rechtsprechung (RS0128153): Protokolliert das Gericht im Hauptverfahren einen Vergleich, verliert der Privatbeteiligte ipso iure seine Parteistellung; nach Protokollierung ist die Stellung `ausgeschlossen`, sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 69 Abs 2. -/
def parteistellungNachVergleich (vergleichImHauptverfahrenProtokolliert : Bool) : Ausgang :=
  if vergleichImHauptverfahrenProtokolliert then .ausgeschlossen else .nichtGeregelt

/-- § 69 Abs 3: Im Fall einer Sicherstellung nach § 110 Abs 1 Z 2 hat die Staatsanwaltschaft die Rückgabe des Gegenstandes oder Vermögenswertes an das Opfer anzuordnen, wenn eine Beschlagnahme aus Beweisgründen nicht erforderlich ist und in die
    Rechte Dritter dadurch nicht eingegriffen wird. Hinreichende Voraussetzungen; fehlt eine, sagt der Absatz nichts.
    * @key p69/abs3 -/
def rueckgabeAnzuordnen (sicherstellungNach110Abs1Z2 : Bool) (beschlagnahmeAusBeweisgruendenErforderlich eingriffInRechteDritter : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool sicherstellungNach110Abs1Z2) (Wertung.und (Wertung.nicht beschlagnahmeAusBeweisgruendenErforderlich) (Wertung.nicht eingriffInRechteDritter)))

/-- Rechtsprechung (RS0134321): Die Übertragung anderer Vermögenswerte als in behördlicher Verwahrung befindlicher körperlicher Gegenstände an Opfer oder Privatbeteiligte schon im Ermittlungsverfahren ist nicht aus § 69 Abs 3 abzuleiten. Für
    verwahrte körperliche Gegenstände gilt Abs 3 (`nichtGeregelt`: es entscheidet `rueckgabeAnzuordnen`); für andere Vermögenswerte trägt Abs 3 die Übertragung nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 69 Abs 3. -/
def rechtsgrundlageAbs3 (koerperlicherGegenstandInBehoerdlicherVerwahrung : Bool) : Ausgang :=
  if koerperlicherGegenstandInBehoerdlicherVerwahrung then .nichtGeregelt else .ausgeschlossen

theorem anspruch_beispiele :
    anspruchGeltendMachbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja .leistung = .besteht ∧
    anspruchGeltendMachbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja .feststellung = .besteht ∧
    anspruchGeltendMachbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja .rechtsgestaltung = .besteht ∧
    anspruchGeltendMachbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja .andere = .nichtGeregelt ∧
    anspruchGeltendMachbar { schadenOderBeeintraechtigung := true } .ja .leistung = .nichtGeregelt ∧
    anspruchGeltendMachbar { erklaerungWirksam := true } .ja .leistung = .nichtGeregelt ∧
    anspruchGeltendMachbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .offen .leistung = .offen ∧
    eheGueltigkeitBeurteilbar false = .ausgeschlossen ∧ eheGueltigkeitBeurteilbar true = .nichtGeregelt := by
  decide

theorem vergleich_beispiele :
    vergleichZuProtokoll true = .besteht ∧ vergleichZuProtokoll false = .nichtGeregelt ∧
    vergleichsversuchBefugt true true = .besteht ∧ vergleichsversuchBefugt true false = .nichtGeregelt ∧ vergleichsversuchBefugt false true = .nichtGeregelt ∧
    vergleichsausfertigungen true = some [.privatbeteiligter, .staatsanwaltschaft, .beschuldigter] ∧ vergleichsausfertigungen false = none ∧
    parteistellungNachVergleich true = .ausgeschlossen ∧ parteistellungNachVergleich false = .nichtGeregelt := by
  decide

theorem rueckgabe_beispiele :
    rueckgabeAnzuordnen true .nein .nein = .besteht ∧ rueckgabeAnzuordnen true .ja .nein = .nichtGeregelt ∧ rueckgabeAnzuordnen true .nein .ja = .nichtGeregelt ∧
    rueckgabeAnzuordnen false .nein .nein = .nichtGeregelt ∧ rueckgabeAnzuordnen true .offen .nein = .offen ∧
    rechtsgrundlageAbs3 true = .nichtGeregelt ∧ rechtsgrundlageAbs3 false = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.OpferAkteneinsichtAnsprueche
