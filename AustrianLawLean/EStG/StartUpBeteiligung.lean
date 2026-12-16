import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Start-Up-Mitarbeiterbeteiligung (§ 67a EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 67a (`NOR40258475`).
Das Modul prüft die Voraussetzungen der Start-Up-Mitarbeiterbeteiligung (Abs 2), bestimmt den Zufluss des geldwerten Vorteils (Abs 3), die Bemessung und den Satz (Abs 4) und die Behandlung der Sozialversicherungsbeiträge (Abs 5). Die festen Steuersätze für sonstige Bezüge nach § 67 Abs 1 stehen in `Sonderzahlungen`. Der Verweis des Abs 3 Z 5 auf §§ 76 bis 79, 84 und 87 betrifft das Lohnkonto (`LohnkontoEinbehaltung`), die Abfuhr (`AbfuhrHaftung`) und den Lohnzettel (`Lohnzettel`).

Zitate:
* **§ 67a EStG 1988:**
  * § 67a Abs 1: „Bei Start-Up-Mitarbeiterbeteiligungen (Abs. 2) gilt der geldwerte Vorteil (§ 15 Abs. 2 Z 1) aus der unentgeltlichen Abgabe von Kapitalanteilen (Beteiligungen) nicht im Zeitpunkt der Abgabe der Anteile, sondern erst bei Veräußerung oder dem Eintritt sonstiger Umstände (Abs. 3) als zugeflossen.“
  * § 67a Abs 2 Satz 1: „Eine Start-Up-Mitarbeiterbeteiligung liegt unter folgenden Voraussetzungen vor:“
  * § 67a Abs 2 Z 1: „Der Arbeitgeber oder ein Gesellschafter des Arbeitgebers gewährt einem oder mehreren Arbeitnehmern aus sachlichen, betriebsbezogenen Gründen unentgeltlich Anteile am Unternehmen des Arbeitgebers, wobei die Abgabe gegen eine Gegenleistung bis zur Höhe des Nennwerts für die Anwendung dieser Bestimmung als unentgeltliche Abgabe gilt.“
  * § 67a Abs 2 Z 2 Satz 1: „Das Unternehmen des Arbeitgebers erfüllt bezogen auf das dem Zeitpunkt der Abgabe der Anteile vorangegangene Wirtschaftsjahr folgende Voraussetzungen:“
  * § 67a Abs 2 Z 2 lit a: „Im Jahresdurchschnitt werden nicht mehr als 100 Arbeitnehmer beschäftigt.“
  * § 67a Abs 2 Z 2 lit b: „Die Umsatzerlöse (§ 189a Z 5 UGB) betragen nicht mehr als 40 Millionen Euro.“
  * § 67a Abs 2 Z 2 lit c: „Das Unternehmen ist nicht vollständig in einen Konzernabschluss einzubeziehen.“
  * § 67a Abs 2 Z 2 lit d: „Die Anteile am Kapital oder den Stimmrechten am Unternehmen werden nicht zu mehr als 25% durch Unternehmen gehalten, die in einen Konzernabschluss einzubeziehen sind.“
  * § 67a Abs 2 Z 2 Schlussteil: „Der Wert gemäß lit. b ist bei Vorliegen eines nicht zwölf Kalendermonate umfassenden Wirtschaftsjahres zu aliquotieren.“
  * § 67a Abs 2 Z 3 Satz 1: „Die Anteile werden dem Arbeitnehmer innerhalb von zehn Jahren nach Ablauf des Kalenderjahres der Gründung des Unternehmens gewährt.“
  * § 67a Abs 2 Z 3 Satz 2: „Als Gründung des Unternehmens gilt die Schaffung einer bisher nicht vorhandenen betrieblichen Struktur im Sinne des § 2 Z 1 des Neugründungs-Förderungsgesetzes.“
  * § 67a Abs 2 Z 4 Satz 1: „Der Arbeitnehmer hält im Zeitpunkt der Abgabe der Anteile weder unmittelbar noch mittelbar eine Beteiligung am Unternehmen des Arbeitgebers von 10% oder mehr am Kapital und hat auch davor zu keinem Zeitpunkt 10% oder mehr gehalten.“
  * § 67a Abs 2 Z 4 Satz 2: „Übersteigt durch die Abgabe der Anteile die Beteiligung am Unternehmen des Arbeitgebers 10% des Kapitals, liegt eine Start-Up-Mitarbeiterbeteiligung insoweit vor, als die Anteile diese Grenze nicht übersteigen.“
  * § 67a Abs 2 Z 5: „Der Arbeitnehmer und der Arbeitgeber vereinbaren schriftlich, dass eine Veräußerung oder Übertragung durch den Arbeitnehmer unter Lebenden nur mit Zustimmung des Arbeitgebers möglich ist (Vinkulierung).“
  * § 67a Abs 2 Z 6: „Der Arbeitnehmer erklärt dem Arbeitgeber bei Erhalt der Anteile schriftlich, die Regelung in Anspruch zu nehmen (Option zur Start-Up-Mitarbeiterbeteiligung) und diese Erklärung sowie die Höhe der Beteiligung werden in das Lohnkonto aufgenommen; in diesem Fall sind die Befreiungen gemäß § 3 Abs. 1 Z 15 lit. b und c nicht anwendbar und für Zwecke des § 20 Abs. 1 Z 7 ist das Entgelt mit den Anschaffungskosten des Arbeitgebers für die Kapitalanteile zu bemessen.“
  * § 67a Abs 3 Satz 1: „Der geldwerte Vorteil (§ 15 Abs. 2 Z 1) aus der unentgeltlichen Abgabe gilt als zugeflossen:“
  * § 67a Abs 3 Z 1: „soweit der Arbeitnehmer die Anteile veräußert, wobei die Rückübertragung der Anteile an den Arbeitgeber insbesondere in Zusammenhang mit der Beendigung des Dienstverhältnisses als Veräußerung gilt;“
  * § 67a Abs 3 Z 2 Satz 1: „bei Beendigung des Dienstverhältnisses; dies gilt nicht für Anteile, die kein Stimmrecht und kein generelles Recht auf Anfechtung oder Nichtigerklärung von Gesellschafterbeschlüssen vorsehen und deren Inhaber entweder individuell im Firmenbuch eingetragen oder in einem Anteilsbuch oder vergleichbaren Verzeichnis erfasst werden (insbesondere Unternehmenswert-Anteile gemäß § 9 des Flexible Kapitalgesellschafts-Gesetzes – FlexKapGG, BGBl. I Nr. 179/2023), wenn der Arbeitgeber bei Beendigung des Dienstverhältnisses am Lohnzettel des Arbeitnehmers erklärt, dass der Zufluss erst nach Maßgabe der Z 1 und 3 bis 5 erfolgen soll.“
  * § 67a Abs 3 Z 2 Satz 2: „Der Arbeitgeber hat in den Fällen der Z 1 und 3 den späteren Zufluss nach Beendigung des Dienstverhältnisses dem Finanzamt Österreich mitzuteilen und haftet dabei für die Entrichtung der Einkommensteuer;“
  * § 67a Abs 3 Z 3: „soweit die Vinkulierung (Abs. 2 Z 5) aufgehoben wird und im Kalenderjahr der Aufhebung keine Veräußerung (Z 1) oder Beendigung des Dienstverhältnisses (Z 2) stattfindet;“
  * § 67a Abs 3 Z 4: „im Falle der Liquidation des Arbeitgebers oder des Todes des Arbeitnehmers;“
  * § 67a Abs 3 Z 5: „wenn der Arbeitgeber die Pflichten gemäß § 76 bis § 79, § 84 und § 87 nicht mehr wahrnimmt.“
  * § 67a Abs 4 Satz 1: „Für die Besteuerung der Einkünfte gilt Folgendes:“
  * § 67a Abs 4 Z 1 Satz 1: „Der geldwerte Vorteil aus der unentgeltlichen Abgabe bemisst sich“
  * § 67a Abs 4 Z 1 Strich 1: „im Falle der Veräußerung nach dem Veräußerungserlös, wobei Anpassungen des Veräußerungserlöses in Folgejahren als rückwirkendes Ereignis gemäß § 295a BAO gelten;“
  * § 67a Abs 4 Z 1 Strich 2: „in allen anderen Fällen nach dem gemeinen Wert in dem nach Abs. 3 maßgeblichen Zeitpunkt; der gemeine Wert gilt in weiterer Folge als Anschaffungskosten“
  * § 67a Abs 4 Z 1 Schlussteil: „und ist um Zahlungen gemäß Abs. 2 Z 1 zu vermindern.“
  * § 67a Abs 4 Z 2 Satz 1: „Der geldwerte Vorteil ist als sonstiger Bezug zu 75% mit einem festen Satz von 27,5% zu erfassen, wenn das Dienstverhältnis zumindest zwei Jahre gedauert hat und der Zufluss in Fällen des Abs. 3 Z 1, 3, 4 und 5 nach Ablauf von drei Jahren ab dem Zeitpunkt der erstmaligen Abgabe einer Start-Up-Mitarbeiterbeteiligung an den Arbeitnehmer erfolgt.“
  * § 67a Abs 4 Z 2 Satz 2: „Im Fall des Todes des Arbeitnehmers sind diese Fristen nicht maßgeblich.“
  * § 67a Abs 4 Z 2 Satz 3: „Soweit der feste Satz auf den geldwerten Vorteil nicht anzuwenden ist, hat die steuerliche Erfassung nach § 67 Abs. 10 zu erfolgen.“
  * § 67a Abs 4 Z 3: „Die Besteuerung des geldwerten Vorteils hat in sinngemäßer Anwendung der Z 2 im Rahmen der Veranlagung als Einkünfte aus nichtselbständiger Arbeit zu erfolgen, wenn der geldwerte Vorteil gemäß Abs. 3 erst nach Beendigung des Dienstverhältnisses zufließt.“
  * § 67a Abs 4 Z 4: „Gewinnausschüttungen während der in Z 2 genannten Frist von drei Jahren gelten als Bezüge im Sinne des § 67 Abs. 10, soweit sie den Anspruch übersteigen, der sich aus dem quotenmäßigen Anteil am Kapital ergeben würde.“
  * § 67a Abs 4 Z 5 Satz 1: „Die Abgabe von Anteilen durch den Gesellschafter des Arbeitgebers stellt beim Arbeitnehmer unmittelbar einen Vorteil aus dem Dienstverhältnis von dritter Seite dar und die Anteile gelten nicht als in das Unternehmen des Arbeitgebers eingelegt und von diesem abgegeben.“
  * § 67a Abs 4 Z 5 Satz 2: „Beim abgebenden Gesellschafter erhöhen die Anschaffungskosten (Buchwerte) der abgegebenen Anteile die Anschaffungskosten (Buchwerte) der bestehenden Anteile; empfangene Zahlungen gemäß Abs. 2 Z 1 senken die Anschaffungskosten (Buchwerte) der bestehenden Anteile.“
  * § 67a Abs 5 Satz 1: „Die auf die Start-Up-Mitarbeiterbeteiligung entfallenden Sozialversicherungsbeiträge (§ 50a ASVG) sind beim Steuerabzug vom Arbeitslohn vor Anwendung des Lohnsteuertarifs (§ 66) vom Arbeitslohn abzuziehen.“
  * § 67a Abs 5 Satz 2: „§ 67 Abs. 12 ist nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 67a (0 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* Abs 2 Z 3: „innerhalb von zehn Jahren nach Ablauf des Kalenderjahres der Gründung“. Eine Abgabe im Gründungsjahr selbst liegt nach dem Wortlaut nicht „nach Ablauf“ des Jahres; das Modell lässt sie offen (`zehnjahresfrist_grenzen`), statt sie zu verneinen oder zu bejahen.
* Abs 2 Z 2 Schlussteil: Was „aliquotiert“ wird, sagt der Satz nur für „den Wert gemäß lit. b“ (40 Millionen Euro); die Kreuzmultiplikation im Modell ist gleichwertig zur Hochrechnung der Umsatzerlöse (`kurzes_wirtschaftsjahr_aliquot`).
* Abs 4 Z 2: Der Wortlaut erfasst „75 %“ mit dem festen Satz; die übrigen 25 % und alle Fälle, in denen der feste Satz nicht gilt, fallen nach Satz 3 unter § 67 Abs 10. Ob die übrigen 25 % bei Anwendung des festen Satzes „soweit“ nach Abs 10 erfasst werden, sagt der Text nicht ausdrücklich; das Modell nimmt es an (`rechenbeispiel_fest`).
* Abs 4 Z 2 Satz 1: „wenn das Dienstverhältnis zumindest zwei Jahre gedauert hat“ sagt nichts über ein noch bestehendes Dienstverhältnis; das Modell zählt dann bis zum Tag des Zuflusses. „Nach Ablauf von drei Jahren ab dem Zeitpunkt der erstmaligen Abgabe“: der dritte Jahrestag gehört noch zur Frist (`dreijahresfrist_grenze`).
* Abs 3 Z 1 und Abs 4 Z 2: In den Fällen Z 2 (Beendigung) verlangt der Satz keine Dreijahresfrist (nur „Z 1, 3, 4 und 5“); das Modell folgt dem Wortlaut (`zweijahresfrist_grenze`).
* Abs 3 Z 4: Liquidation und Tod stehen in derselben Ziffer; für den Tod gelten die Fristen nicht (Abs 4 Z 2 Satz 2), für die Liquidation schon; das Modell trennt die beiden Anlässe (`tod_ohne_fristen`).

## Befunde

* **Voraussetzungen (`muster_liegt_vor`, `jede_voraussetzung_noetig`, `feststehend_schlaegt_offen`):** Alle sieben Voraussetzungen müssen zusammentreffen; ein feststehendes Fehlen macht das Ergebnis `nein`, auch wenn eine Wertung (sachliche Gründe, Gründungsjahr) offen ist.
* **Grenzen (`unternehmen_grenzen`, `kurzes_wirtschaftsjahr_aliquot`, `gegenleistung_grenze`, `beteiligungsgrenze_grenze`, `begruenstigter_teil`, `umsatzgrenze_woertlich`, `umsatz_wirkt_auf_abgabe`):** 100 Arbeitnehmer, 40 Millionen Euro, 25 % Konzernanteil, Nennwert und 10 % Beteiligung sind je noch erfasst, eins darüber nicht; übersteigt die Abgabe die 10 %, ist nur der Teil bis zur Grenze begünstigt.
* **Zufluss (`abgabe_allein_ist_kein_zufluss`, `jeder_anlass_loest_zufluss_aus`, `beendigung_aufgeschoben`, `aufhebung_der_vinkulierung`, `mitteilung_und_dritte_seite`):** Die Abgabe allein löst keinen Zufluss aus; die fünf Anlässe des Abs 3 jeweils schon, mit den Ausnahmen bei Beendigung (stimmrechtslose, erfasste Anteile mit Erklärung am Lohnzettel) und Vinkulierungsaufhebung (Veräußerung oder Beendigung im selben Jahr).
* **Besteuerung (`dreijahresfrist_grenze`, `zweijahresfrist_grenze`, `dienstzeit_und_dreijahresfrist_getrennt`, `tod_ohne_fristen`, `rechenbeispiel_fest`, `fest_hoechstens`, `weg_nach_beendigung`):** Der feste Satz von 27,5 % auf 75 % gilt nach zwei Jahren Dienstzeit und, außer bei Beendigung und Tod, nach drei Jahren seit der ersten Abgabe; sonst § 67 Abs 10; nach Beendigung die Veranlagung.
* **Bemessung (`vorteil_bemessung`, `anschaffungskosten_beispiele`, `ausschuettung_beispiele`, `anschaffungskosten_gesellschafter`, `sv_vor_tarif`, `abs12_gilt_nicht`):** Erlös oder gemeiner Wert abzüglich der Zahlungen; Ausschüttungen über die Quote in den ersten drei Jahren nach Abs 10.

**Annahmen:**

Beträge in Cent, Beteiligungen in Basispunkten. Die Rundung (Prozentsätze abgerundet auf ganze Cent) sagt der Text nicht. Ob die Gewährung aus „sachlichen, betriebsbezogenen Gründen“ erfolgt, ist eine Wertung (Voreinstellung offen); alle anderen Voraussetzungen sind Tatsachen des Aufrufers. Das Gründungsjahr ist eine Tatsache des Aufrufers (`none`: nicht feststehend). Die Beteiligung des Arbeitnehmers (mittelbar eingerechnet) und seine höchste bisherige Beteiligung sind Eingaben; das Modell rechnet sie nicht aus Beteiligungsketten zusammen.

Nebenaussagen, die in Kommentaren stehen, aber nicht gerechnet werden: die Anpassung des Veräußerungserlöses in Folgejahren als rückwirkendes Ereignis nach § 295a BAO (§ 67a Abs 4 Z 1 Strich 1) und die Haftung des Arbeitgebers im Übrigen, soweit sie nicht in `arbeitgeberHaftetFuerEinkommensteuer` steht.

## Mutationstest

`tools/mutiere.py` (Stand der Korrekturrunde): 164 Mutanten, 151 gültig, 149 getötet, 2 überlebt, 13 ungültig (Fehler in einer Definition); Sätze ohne brechenden Mutanten: keine; Definitionen ohne Killer: keine; nicht mutiert: die Muster.
Überlebende Mutanten und ihre Behandlung:
* `litb` (`wirtschaftsjahrMonate < 12` zu `< 13` und zu `≤ 12`): gleichwertig; bei genau zwölf Monaten rechnen beide Zweige dasselbe (zwölf mal Umsatz gegen Grenze mal zwölf).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67a EStG 1988 (Start-Up-Mitarbeiterbeteiligung: Voraussetzungen, Zufluss, fester Satz 27,5 % auf 75 %) | `feststehend_schlaegt_offen`, `jede_voraussetzung_noetig`, `dreijahresfrist_grenze`, `tod_ohne_fristen`

namespace AustrianLawLean.EStG.StartUpBeteiligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Alle Wertungen müssen `ja` sein; ein `nein` entscheidet, sonst `offen` (Kleene-Und, ohne Kürzung). -/
def alle (l : List Wertung) : Wertung := l.foldl Wertung.und .ja

/-! ## Voraussetzungen (Abs 2) -/

/-- Das Unternehmen des Arbeitgebers im dem Zeitpunkt der Abgabe vorangegangenen Wirtschaftsjahr. -/
structure Unternehmen where
  /-- Im Jahresdurchschnitt beschäftigte Arbeitnehmer. -/
  arbeitnehmerImDurchschnitt : Nat
  /-- Umsatzerlöse (§ 189a Z 5 UGB) in Cent. -/
  umsatzerloeseCent : Nat
  /-- Die Monate des Wirtschaftsjahres (12 bei einem vollen Jahr). -/
  wirtschaftsjahrMonate : Nat
  /-- Das Unternehmen ist vollständig in einen Konzernabschluss einzubeziehen. -/
  vollInKonzernabschluss : Bool
  /-- Anteil am Kapital in Basispunkten (1 % = 100), der von Unternehmen gehalten wird, die in einen
      Konzernabschluss einzubeziehen sind. -/
  konzernanteilKapitalBp : Nat
  /-- Dasselbe für die Stimmrechte. -/
  konzernanteilStimmrechteBp : Nat

/-- 40 Millionen Euro in Cent. -/
def umsatzgrenzeCent : Nat := 4000000000

/-- @key p67a/abs2/z2/lita
    Höchstens 100 Arbeitnehmer im Jahresdurchschnitt. -/
def lita (u : Unternehmen) : Bool := u.arbeitnehmerImDurchschnitt ≤ 100

/-- @key p67a/abs2/z2/litb, p67a/abs2/z2/s1
    Umsatzerlöse höchstens 40 Millionen Euro; bei einem Wirtschaftsjahr unter zwölf Kalendermonaten wird der
    Wert aliquotiert (das Modell vergleicht über Kreuz: Umsatzerlöse mal zwölf gegen 40 Millionen Euro mal
    Monate; das ist gleichwertig, ob man die Grenze verkürzt oder den Umsatz auf zwölf Monate hochrechnet). -/
def litb (u : Unternehmen) : Bool :=
  if u.wirtschaftsjahrMonate < 12 then u.umsatzerloeseCent * 12 ≤ umsatzgrenzeCent * u.wirtschaftsjahrMonate
  else u.umsatzerloeseCent ≤ umsatzgrenzeCent

/-- @key p67a/abs2/z2/litc
    Das Unternehmen ist nicht vollständig in einen Konzernabschluss einzubeziehen. -/
def litc (u : Unternehmen) : Bool := !u.vollInKonzernabschluss

/-- @key p67a/abs2/z2/litd
    Nicht mehr als 25 % der Anteile am Kapital oder an den Stimmrechten gehören konzernabschlusspflichtigen
    Unternehmen (2 500 Basispunkte sind noch erlaubt). -/
def litd (u : Unternehmen) : Bool := u.konzernanteilKapitalBp ≤ 2500 && u.konzernanteilStimmrechteBp ≤ 2500

/-- @key p67a/abs2/z2/satz1
    Das Unternehmen erfüllt alle vier Voraussetzungen der lit a bis d. -/
def unternehmenErfuellt (u : Unternehmen) : Bool := lita u && litb u && litc u && litd u

/-- @key p67a/abs2/z1
    Die Abgabe gegen eine Gegenleistung bis zur Höhe des Nennwerts gilt als unentgeltlich (die
    Gegenleistung gleich dem Nennwert noch). Bei einer Gegenleistung über dem Nennwert (teilentgeltliche
    Abgabe) sagt der Text nichts: `offen`, nicht `nein`. -/
def gilltAlsUnentgeltlich (gegenleistungCent nennwertCent : Nat) : Wertung :=
  if gegenleistungCent ≤ nennwertCent then .ja else .offen

/-- @key p67a/abs2/z3/satz1, p67a/abs2/z3/satz2
    Die Anteile müssen innerhalb von zehn Jahren nach Ablauf des Kalenderjahres der Gründung gewährt werden.
    Ist das Gründungsjahr nicht feststehend (die Gründung ist die Schaffung einer neuen betrieblichen
    Struktur im Sinne des § 2 Z 1 NeuFöG, eine Wertung), ist das Ergebnis offen. Die Abgabe im
    Gründungsjahr selbst liegt nicht „nach Ablauf“ des Kalenderjahres: der Text sagt dazu nichts, das
    Ergebnis ist offen (nach dem Wortlaut nicht ja, nach dem Zweck kaum nein). Das zehnte Jahr nach dem
    Gründungsjahr ist noch erfasst, das elfte nicht. -/
def zehnJahresfrist (gruendungsjahr : Option Nat) (abgabe : Datum) : Wertung :=
  match gruendungsjahr with
  | none => .offen
  | some g =>
    if abgabe.jahr < g then .nein
    else if abgabe.jahr = g then .offen
    else if abgabe.jahr ≤ g + 10 then .ja
    else .nein

/-- Zehn Prozent in Basispunkten. -/
def zehnProzentBp : Nat := 1000

/-- @key p67a/abs2/z4/satz1
    Der Arbeitnehmer hielt im Zeitpunkt der Abgabe und auch davor nie 10 % oder mehr (die höchste bisher
    gehaltene Beteiligung, mittelbar eingerechnet, in Basispunkten, liegt unter 1 000). -/
def beteiligungsgrenzeEingehalten (hoechsteBeteiligungBisherBp : Nat) : Bool :=
  hoechsteBeteiligungBisherBp < zehnProzentBp

/-- @key p67a/abs2/z4/satz2
    Übersteigt die Beteiligung durch die Abgabe 10 % des Kapitals, liegt die Start-Up-Mitarbeiterbeteiligung
    insoweit vor, als die Anteile die Grenze nicht übersteigen: begünstigt ist der Teil bis zu 10 % (in
    Basispunkten). Hielt der Arbeitnehmer vorher schon 10 % oder mehr, ist nichts begünstigt. -/
def beguenstigterTeilBp (beteiligungVorherBp abgegebenBp : Nat) : Nat :=
  min abgegebenBp (zehnProzentBp - beteiligungVorherBp)

/-- Die Angaben zu einer Abgabe von Anteilen. -/
structure Abgabe where
  /-- Die Gewährung erfolgt aus sachlichen, betriebsbezogenen Gründen (Wertung). -/
  sachlicheGruende : Wertung := .offen
  gegenleistungCent : Nat
  nennwertCent : Nat
  unternehmen : Unternehmen
  /-- Das Kalenderjahr der Gründung des Unternehmens; `none`: nicht feststehend. -/
  gruendungsjahr : Option Nat
  abgabe : Datum
  /-- Die Beteiligung des Arbeitnehmers vor der Abgabe in Basispunkten (mittelbar eingerechnet). -/
  beteiligungVorherBp : Nat
  /-- Die höchste Beteiligung des Arbeitnehmers bis zur Abgabe in Basispunkten. -/
  hoechsteBeteiligungBisherBp : Nat
  /-- Schriftliche Vereinbarung der Vinkulierung (Veräußerung nur mit Zustimmung des Arbeitgebers). -/
  vinkuliertSchriftlich : Bool
  /-- Schriftliche Erklärung des Arbeitnehmers bei Erhalt der Anteile (Option). -/
  optionSchriftlich : Bool
  /-- Erklärung und Höhe der Beteiligung stehen im Lohnkonto. -/
  imLohnkonto : Bool

/-- @key p67a/abs2/satz1, p67a/abs2/z5, p67a/abs2/z6
    Liegt eine Start-Up-Mitarbeiterbeteiligung vor? Alle Voraussetzungen der Z 1 bis 6 müssen zusammentreffen:
    ein feststehendes Fehlen (`nein`) entscheidet, offene Wertungen lassen das Ergebnis offen, sonst `ja`. -/
def liegtVor (a : Abgabe) : Wertung :=
  alle [a.sachlicheGruende, gilltAlsUnentgeltlich a.gegenleistungCent a.nennwertCent,
        Wertung.ofBool (unternehmenErfuellt a.unternehmen), zehnJahresfrist a.gruendungsjahr a.abgabe,
        Wertung.ofBool (beteiligungsgrenzeEingehalten a.hoechsteBeteiligungBisherBp),
        Wertung.ofBool a.vinkuliertSchriftlich, Wertung.ofBool (a.optionSchriftlich && a.imLohnkonto)]

/-- @key p67a/abs2/z6
    Mit der Option sind die Befreiungen des § 3 Abs 1 Z 15 lit b und c nicht anwendbar; ohne Option sagt
    § 67a dazu nichts (`none`). -/
def befreiung3Z15bcAnwendbar (optionAusgeuebt : Bool) : Option Bool :=
  if optionAusgeuebt then some false else none

/-! ## Zufluss (Abs 1 und 3) -/

/-- Der Anlass, bei dem der geldwerte Vorteil als zugeflossen gilt. -/
inductive Zufluss where
  /-- Z 1: Veräußerung (auch die Rückübertragung an den Arbeitgeber, insbesondere bei Beendigung). -/
  | veraeusserung
  /-- Z 2: Beendigung des Dienstverhältnisses. -/
  | beendigung
  /-- Z 3: Aufhebung der Vinkulierung. -/
  | vinkulierungAufgehoben
  /-- Z 4: Liquidation des Arbeitgebers. -/
  | liquidation
  /-- Z 4: Tod des Arbeitnehmers. -/
  | tod
  /-- Z 5: der Arbeitgeber nimmt die Pflichten nach §§ 76 bis 79, 84 und 87 nicht mehr wahr. -/
  | pflichtenEntfallen
  deriving DecidableEq, Repr

/-- Die Ereignisse nach der Abgabe. -/
structure Ereignisse where
  veraeusserung : Bool
  dienstverhaeltnisBeendet : Bool
  /-- Die Anteile haben kein Stimmrecht und kein generelles Anfechtungs- oder Nichtigkeitsrecht, und ihr
      Inhaber ist im Firmenbuch oder in einem Anteilsbuch erfasst (Z 2 Satz 1 Halbsatz 2). -/
  anteileOhneStimmrechtUndErfasst : Bool
  /-- Der Arbeitgeber hat bei Beendigung am Lohnzettel erklärt, dass der Zufluss erst später erfolgen soll. -/
  erklaerungAmLohnzettel : Bool
  vinkulierungAufgehoben : Bool
  /-- Im Kalenderjahr der Aufhebung der Vinkulierung gab es eine Veräußerung oder eine Beendigung. -/
  veraeusserungOderBeendigungImJahrDerAufhebung : Bool
  liquidationArbeitgeber : Bool
  todArbeitnehmer : Bool
  pflichtenNichtMehrWahrgenommen : Bool

/-- @key p67a/abs1, p67a/abs3/satz1, p67a/abs3/z1, p67a/abs3/z2/satz1, p67a/abs3/z3, p67a/abs3/z4, p67a/abs3/z5
    Die Anlässe, bei denen der geldwerte Vorteil zufließt. Die bloße Abgabe der Anteile ist keiner. Bei
    Beendigung des Dienstverhältnisses fließt nichts zu, wenn die Anteile stimmrechtslos und erfasst sind und
    der Arbeitgeber die Erklärung am Lohnzettel abgegeben hat. -/
def zuflussAnlaesse (e : Ereignisse) : List Zufluss :=
  (if e.veraeusserung then [.veraeusserung] else [])
  ++ (if e.dienstverhaeltnisBeendet && !(e.anteileOhneStimmrechtUndErfasst && e.erklaerungAmLohnzettel)
      then [.beendigung] else [])
  ++ (if e.vinkulierungAufgehoben && !e.veraeusserungOderBeendigungImJahrDerAufhebung
      then [.vinkulierungAufgehoben] else [])
  ++ (if e.liquidationArbeitgeber then [.liquidation] else [])
  ++ (if e.todArbeitnehmer then [.tod] else [])
  ++ (if e.pflichtenNichtMehrWahrgenommen then [.pflichtenEntfallen] else [])

/-- Der geldwerte Vorteil ist zugeflossen, wenn es mindestens einen Anlass gibt. -/
def zugeflossen (e : Ereignisse) : Bool := !(zuflussAnlaesse e).isEmpty

/-! ## Besteuerung (Abs 4 und 5) -/

/-- Ein Zufluss und seine Fristen. -/
structure Zuflussfall where
  anlass : Zufluss
  dienstverhaeltnisBeginn : Datum
  /-- Das Ende des Dienstverhältnisses; `none`, solange es besteht. -/
  dienstverhaeltnisEnde : Option Datum
  /-- Der Zeitpunkt der erstmaligen Abgabe einer Start-Up-Mitarbeiterbeteiligung an den Arbeitnehmer. -/
  ersteAbgabe : Datum
  zuflussTag : Datum

/-- @key p67a/abs4/z2/satz1
    Das Dienstverhältnis hat zumindest zwei Jahre gedauert: der letzte Tag ist spätestens der Tag vor dem
    zweiten Jahrestag des Beginns. Besteht es noch, zählt der Tag des Zuflusses als letzter Tag (der Text
    sagt zu einem noch bestehenden Dienstverhältnis nichts; das ist eine Annahme des Modells). -/
def zweiJahreGedauert (f : Zuflussfall) : Bool :=
  Datum.le (Datum.plusJahre f.dienstverhaeltnisBeginn 2) (Datum.folgetag (f.dienstverhaeltnisEnde.getD f.zuflussTag))

/-- @key p67a/abs4/z2/satz1
    Der Zufluss erfolgt nach Ablauf von drei Jahren ab der erstmaligen Abgabe: erst der Tag nach dem dritten
    Jahrestag (der Jahrestag selbst gehört noch zur Frist; so rechnet das Modell Jahresfristen sonst auch). -/
def dreiJahreAbgelaufen (f : Zuflussfall) : Bool := Datum.lt (Datum.plusJahre f.ersteAbgabe 3) f.zuflussTag

/-- @key p67a/abs4/z2/satz1, p67a/abs4/z2/satz2
    Gilt der feste Satz von 27,5 % auf 75 %? Nach zwei Jahren Dienstverhältnis, und in den Fällen Z 1, 3, 4
    und 5 des Abs 3 nur bei Zufluss nach Ablauf von drei Jahren; bei Beendigung (Z 2) genügt die
    Dienstzeit; im Fall des Todes sind die Fristen nicht maßgeblich. -/
def festerSatzAnwendbar (f : Zuflussfall) : Bool :=
  match f.anlass with
  | .tod => true
  | .beendigung => zweiJahreGedauert f
  | _ => zweiJahreGedauert f && dreiJahreAbgelaufen f

/-- 75 % des geldwerten Vorteils werden mit dem festen Satz erfasst (abgerundet auf ganze Cent). -/
def festBasisCent (vorteilCent : Nat) : Nat := vorteilCent * 75 / 100

/-- Lohnsteuer auf den festen Teil: 27,5 % von 75 % (abgerundet). -/
def festSteuerCent (vorteilCent : Nat) : Nat := festBasisCent vorteilCent * 275 / 1000

/-- @key p67a/abs4/z2/satz3
    Soweit der feste Satz nicht anwendbar ist, wird nach § 67 Abs 10 (wie ein laufender Bezug) erfasst:
    der Rest des Vorteils nach Abzug des festen Teils. Wendet man den festen Satz gar nicht an, ist es
    der ganze Vorteil. Ob die übrigen 25 % bei Anwendung des festen Satzes ebenfalls nach Abs 10 zu
    erfassen sind, sagt der Wortlaut nur über „soweit“; das Modell nimmt das an. -/
def tarifBasisCent (f : Zuflussfall) (vorteilCent : Nat) : Nat :=
  if festerSatzAnwendbar f then vorteilCent - festBasisCent vorteilCent else vorteilCent

/-- Wie der Vorteil besteuert wird. -/
inductive Weg where
  | lohnsteuerabzug
  | veranlagung
  deriving DecidableEq, Repr

/-- @key p67a/abs4/z3
    Fließt der Vorteil erst nach Beendigung des Dienstverhältnisses zu, wird er in sinngemäßer Anwendung der
    Z 2 im Rahmen der Veranlagung erfasst. -/
def besteuerungsweg (f : Zuflussfall) : Weg :=
  match f.dienstverhaeltnisEnde with
  | some e => if Datum.lt e f.zuflussTag then .veranlagung else .lohnsteuerabzug
  | none => .lohnsteuerabzug

/-- @key p67a/abs4/satz1, p67a/abs4/z1/satz1, p67a/abs4/z1/strich1, p67a/abs4/z1/strich2, p67a/abs4/z1/s1
    Der geldwerte Vorteil bemisst sich bei Veräußerung nach dem Erlös, sonst nach dem gemeinen Wert im
    Zuflusszeitpunkt, jeweils vermindert um die Zahlungen nach Abs 2 Z 1 (nicht unter null). -/
def vorteilCent (anlass : Zufluss) (erloesCent gemeinerWertCent zahlungenCent : Nat) : Nat :=
  (if anlass = .veraeusserung then erloesCent else gemeinerWertCent) - zahlungenCent

/-- @key p67a/abs4/z1/strich2
    In den anderen Fällen als der Veräußerung gilt der gemeine Wert in weiterer Folge als Anschaffungskosten;
    bei Veräußerung sagt der Text zu den Anschaffungskosten nichts (`none`). -/
def anschaffungskosten (anlass : Zufluss) (gemeinerWertCent : Nat) : Option Nat :=
  if anlass = .veraeusserung then none else some gemeinerWertCent

/-- @key p67a/abs4/z4
    Gewinnausschüttungen in den drei Jahren ab der erstmaligen Abgabe gelten als Bezüge nach § 67 Abs 10,
    soweit sie den Anspruch aus dem quotenmäßigen Anteil am Kapital übersteigen. Danach sagt der Text nichts
    (`none`). Der quotenmäßige Anspruch ist die Quote (in Basispunkten) der gesamten Ausschüttung
    (abgerundet). -/
def ausschuettungNachAbs10 (ersteAbgabe ausschuettung : Datum) (erhaltenCent gesamtCent quoteBp : Nat) : Option Nat :=
  if Datum.le ausschuettung (Datum.plusJahre ersteAbgabe 3) then some (erhaltenCent - gesamtCent * quoteBp / 10000)
  else none

/-- @key p67a/abs4/z5/satz2
    Beim abgebenden Gesellschafter erhöhen die Anschaffungskosten der abgegebenen Anteile die der
    bestehenden Anteile; empfangene Zahlungen senken sie (mit Vorzeichen, in Cent). -/
def anschaffungskostenBestehend (bestehendCent abgegebenCent zahlungenCent : Int) : Int :=
  bestehendCent + abgegebenCent - zahlungenCent

/-- @key p67a/abs5/satz1
    Die Sozialversicherungsbeiträge (§ 50a ASVG) werden vor Anwendung des Lohnsteuertarifs vom Arbeitslohn
    abgezogen (nicht unter null). -/
def lohnVorTarifCent (arbeitslohnCent beitraegeCent : Nat) : Nat := arbeitslohnCent - beitraegeCent

/-- @key p67a/abs5/satz2
    § 67 Abs 12 ist nicht anzuwenden. -/
def abs12Anwendbar : Bool := false

/-- @key p67a/abs3/z2/satz2
    Der Arbeitgeber hat in den Fällen der Z 1 (Veräußerung) und Z 3 (Aufhebung der Vinkulierung) den späteren
    Zufluss nach Beendigung des Dienstverhältnisses dem Finanzamt mitzuteilen (`ja`); sonst sagt die Bestimmung
    nichts (`offen`). -/
def mitteilungAnFinanzamtPflicht (anlass : Zufluss) (zuflussNachBeendigung : Bool) : Wertung :=
  if zuflussNachBeendigung && (anlass == .veraeusserung || anlass == .vinkulierungAufgehoben) then .ja else .offen

/-- @key p67a/abs3/z2/satz2
    Der Arbeitgeber haftet dabei für die Entrichtung der Einkommensteuer: in denselben Fällen wie die Mitteilung
    (`ja`); sonst sagt die Bestimmung nichts (`offen`). Diese Haftung ist nicht die Lohnsteuerhaftung des § 82
    (Modul AbfuhrHaftung), sondern die für die Einkommensteuer aus dem späteren Zufluss. -/
def arbeitgeberHaftetFuerEinkommensteuer (anlass : Zufluss) (zuflussNachBeendigung : Bool) : Wertung :=
  mitteilungAnFinanzamtPflicht anlass zuflussNachBeendigung

/-- @key p67a/abs4/z5/satz1
    Gibt der Gesellschafter des Arbeitgebers die Anteile ab, ist das beim Arbeitnehmer unmittelbar ein Vorteil
    aus dem Dienstverhältnis von dritter Seite (`ja`); die Anteile gelten dann nicht als in das Unternehmen des
    Arbeitgebers eingelegt und von diesem abgegeben (`nein`). Bei einer Abgabe durch den Arbeitgeber sagt die
    Bestimmung nichts (`offen`). -/
def vorteilVonDritterSeite (abgabeDurchGesellschafter : Bool) : Wertung := if abgabeDurchGesellschafter then .ja else .offen

/-- @key p67a/abs4/z5/satz1
    Siehe `vorteilVonDritterSeite`: die Anteile gelten nicht als eingelegt und abgegeben (`nein`) bei Abgabe durch
    den Gesellschafter. -/
def giltAlsEingelegtUndAbgegeben (abgabeDurchGesellschafter : Bool) : Wertung := if abgabeDurchGesellschafter then .nein else .offen

/-! ## Sätze -/

/-- Ein Beispiel einer vollständigen Abgabe (Muster). -/
def musterUnternehmen : Unternehmen :=
  { arbeitnehmerImDurchschnitt := 100, umsatzerloeseCent := umsatzgrenzeCent, wirtschaftsjahrMonate := 12,
    vollInKonzernabschluss := false, konzernanteilKapitalBp := 2500, konzernanteilStimmrechteBp := 2500 }

/-- Ein Beispiel (Muster): alle Voraussetzungen knapp erfüllt. -/
def musterAbgabe : Abgabe :=
  { sachlicheGruende := .ja, gegenleistungCent := 100, nennwertCent := 100, unternehmen := musterUnternehmen,
    gruendungsjahr := some 2020, abgabe := ⟨2030, 6, 1⟩, beteiligungVorherBp := 0,
    hoechsteBeteiligungBisherBp := 999, vinkuliertSchriftlich := true, optionSchriftlich := true, imLohnkonto := true }

/-- Grenzfälle der Unternehmensmerkmale: 100 Arbeitnehmer und 40 Millionen Euro sind noch erfasst, 101
    und ein Cent mehr nicht. -/
theorem unternehmen_grenzen :
    unternehmenErfuellt musterUnternehmen = true ∧
    unternehmenErfuellt { musterUnternehmen with arbeitnehmerImDurchschnitt := 101 } = false ∧
    unternehmenErfuellt { musterUnternehmen with umsatzerloeseCent := umsatzgrenzeCent + 1 } = false ∧
    unternehmenErfuellt { musterUnternehmen with vollInKonzernabschluss := true } = false ∧
    unternehmenErfuellt { musterUnternehmen with konzernanteilKapitalBp := 2501 } = false ∧
    unternehmenErfuellt { musterUnternehmen with konzernanteilStimmrechteBp := 2501 } = false := by decide

/-- Ein kurzes Wirtschaftsjahr aliquotiert die Umsatzgrenze: bei sechs Monaten sind 20 Millionen Euro noch
    erlaubt, ein Cent mehr nicht. -/
theorem kurzes_wirtschaftsjahr_aliquot :
    litb { musterUnternehmen with wirtschaftsjahrMonate := 6, umsatzerloeseCent := 2000000000 } = true ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 6, umsatzerloeseCent := 2000000001 } = false ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 12, umsatzerloeseCent := 2000000001 } = true := by decide

/-- Gegenleistung bis zum Nennwert gilt als unentgeltlich, ein Cent mehr: offen (teilentgeltlich). -/
theorem gegenleistung_grenze :
    gilltAlsUnentgeltlich 100 100 = .ja ∧ gilltAlsUnentgeltlich 101 100 = .offen ∧ gilltAlsUnentgeltlich 0 100 = .ja := by
  decide

/-- Zehn-Jahres-Frist: im Gründungsjahr offen, ab dem Folgejahr bis zum zehnten Jahr danach ja, danach nein;
    ein nicht feststehendes Gründungsjahr bleibt offen. -/
theorem zehnjahresfrist_grenzen :
    zehnJahresfrist (some 2020) ⟨2019, 12, 31⟩ = .nein ∧ zehnJahresfrist (some 2020) ⟨2020, 6, 1⟩ = .offen ∧
    zehnJahresfrist (some 2020) ⟨2021, 1, 1⟩ = .ja ∧ zehnJahresfrist (some 2020) ⟨2030, 12, 31⟩ = .ja ∧
    zehnJahresfrist (some 2020) ⟨2031, 1, 1⟩ = .nein ∧ zehnJahresfrist none ⟨2025, 1, 1⟩ = .offen := by decide

/-- Beteiligungsgrenze: 9,99 % noch zulässig, 10 % nicht mehr. -/
theorem beteiligungsgrenze_grenze :
    beteiligungsgrenzeEingehalten 999 = true ∧ beteiligungsgrenzeEingehalten 1000 = false := by decide

/-- Übersteigt die Abgabe die 10 %, ist nur der Teil bis zur Grenze begünstigt; bei bereits erreichter
    Grenze nichts. -/
theorem begruenstigter_teil :
    beguenstigterTeilBp 900 100 = 100 ∧ beguenstigterTeilBp 900 101 = 100 ∧ beguenstigterTeilBp 900 50 = 50 ∧
    beguenstigterTeilBp 0 1500 = 1000 ∧ beguenstigterTeilBp 1000 100 = 0 ∧ beguenstigterTeilBp 1200 100 = 0 := by
  decide

/-- Das Muster erfüllt alle Voraussetzungen. -/
theorem muster_liegt_vor : liegtVor musterAbgabe = .ja := by decide

/-- Ein feststehendes Fehlen schlägt eine offene Wertung: Fehlt die Option, ist das Ergebnis `nein`, auch
    wenn die sachlichen Gründe offen sind. -/
theorem feststehend_schlaegt_offen :
    liegtVor { musterAbgabe with sachlicheGruende := .offen, optionSchriftlich := false } = .nein ∧
    liegtVor { musterAbgabe with sachlicheGruende := .offen } = .offen ∧
    liegtVor { musterAbgabe with sachlicheGruende := .nein } = .nein := by decide

/-- Jede einzelne Voraussetzung ist nötig: das Fehlen von Vinkulierung, Lohnkontoeintrag, Unentgeltlichkeit,
    Unternehmensmerkmal, Frist oder Beteiligungsgrenze macht das Ergebnis `nein` (eine Gegenleistung über dem Nennwert lässt es offen). -/
theorem jede_voraussetzung_noetig :
    liegtVor { musterAbgabe with vinkuliertSchriftlich := false } = .nein ∧
    liegtVor { musterAbgabe with imLohnkonto := false } = .nein ∧
    liegtVor { musterAbgabe with gegenleistungCent := 101 } = .offen ∧
    liegtVor { musterAbgabe with unternehmen := { musterUnternehmen with arbeitnehmerImDurchschnitt := 101 } } = .nein ∧
    liegtVor { musterAbgabe with abgabe := ⟨2031, 1, 1⟩ } = .nein ∧
    liegtVor { musterAbgabe with hoechsteBeteiligungBisherBp := 1000 } = .nein ∧
    liegtVor { musterAbgabe with gruendungsjahr := none } = .offen ∧
    liegtVor { musterAbgabe with abgabe := ⟨2020, 6, 1⟩ } = .offen := by decide

/-- Ohne Option in der Hand des Arbeitnehmers bleiben die Befreiungen außer Betracht des § 67a: der Text
    sagt dann nichts (`none`), mit Option sind sie ausgeschlossen. -/
theorem befreiung_ausgeschlossen :
    befreiung3Z15bcAnwendbar true = some false ∧ befreiung3Z15bcAnwendbar false = none := by decide

/-- Beispiel ohne jedes Ereignis. -/
def keineEreignisse : Ereignisse :=
  { veraeusserung := false, dienstverhaeltnisBeendet := false, anteileOhneStimmrechtUndErfasst := false,
    erklaerungAmLohnzettel := false, vinkulierungAufgehoben := false,
    veraeusserungOderBeendigungImJahrDerAufhebung := false, liquidationArbeitgeber := false,
    todArbeitnehmer := false, pflichtenNichtMehrWahrgenommen := false }

/-- Abs 1: Ohne Anlass (also bei bloßer Abgabe der Anteile) ist nichts zugeflossen. -/
theorem abgabe_allein_ist_kein_zufluss : zugeflossen keineEreignisse = false := by decide

/-- Jeder der fünf Anlässe des Abs 3 löst den Zufluss aus. -/
theorem jeder_anlass_loest_zufluss_aus :
    zuflussAnlaesse { keineEreignisse with veraeusserung := true } = [.veraeusserung] ∧
    zuflussAnlaesse { keineEreignisse with dienstverhaeltnisBeendet := true } = [.beendigung] ∧
    zuflussAnlaesse { keineEreignisse with vinkulierungAufgehoben := true } = [.vinkulierungAufgehoben] ∧
    zuflussAnlaesse { keineEreignisse with liquidationArbeitgeber := true } = [.liquidation] ∧
    zuflussAnlaesse { keineEreignisse with todArbeitnehmer := true } = [.tod] ∧
    zuflussAnlaesse { keineEreignisse with pflichtenNichtMehrWahrgenommen := true } = [.pflichtenEntfallen] := by
  decide

/-- Bei Beendigung fließt nichts zu, wenn Anteile stimmrechtslos und erfasst sind und der Arbeitgeber die
    Erklärung am Lohnzettel abgibt; fehlt eines von beiden, fließt der Vorteil zu. -/
theorem beendigung_aufgeschoben :
    zugeflossen { keineEreignisse with dienstverhaeltnisBeendet := true, anteileOhneStimmrechtUndErfasst := true, erklaerungAmLohnzettel := true } = false ∧
    zugeflossen { keineEreignisse with dienstverhaeltnisBeendet := true, anteileOhneStimmrechtUndErfasst := true } = true ∧
    zugeflossen { keineEreignisse with dienstverhaeltnisBeendet := true, erklaerungAmLohnzettel := true } = true := by
  decide

/-- Aufhebung der Vinkulierung löst den Zufluss nur aus, wenn im selben Kalenderjahr weder Veräußerung noch
    Beendigung stattfand (dann greift Z 1 oder Z 2). -/
theorem aufhebung_der_vinkulierung :
    zuflussAnlaesse { keineEreignisse with vinkulierungAufgehoben := true, veraeusserungOderBeendigungImJahrDerAufhebung := true } = [] := by decide

/-- Ein Fall mit Dienstverhältnis vom 1. 1. 2020, erster Abgabe am 1. 6. 2020. -/
def musterFall (anlass : Zufluss) (ende : Option Datum) (zufluss : Datum) : Zuflussfall :=
  { anlass, dienstverhaeltnisBeginn := ⟨2020, 1, 1⟩, dienstverhaeltnisEnde := ende, ersteAbgabe := ⟨2020, 6, 1⟩,
    zuflussTag := zufluss }

/-- Dreijahresfrist beidseitig: am dritten Jahrestag (1. 6. 2023) noch nicht, am Tag danach ja. -/
theorem dreijahresfrist_grenze :
    festerSatzAnwendbar (musterFall .veraeusserung none ⟨2023, 6, 1⟩) = false ∧
    festerSatzAnwendbar (musterFall .veraeusserung none ⟨2023, 6, 2⟩) = true ∧
    festerSatzAnwendbar (musterFall .liquidation none ⟨2023, 6, 2⟩) = true ∧
    festerSatzAnwendbar (musterFall .vinkulierungAufgehoben none ⟨2023, 6, 1⟩) = false ∧
    festerSatzAnwendbar (musterFall .pflichtenEntfallen none ⟨2023, 6, 1⟩) = false := by decide +kernel

/-- Zwei Jahre Dienstverhältnis beidseitig: Ende am 31. 12. 2021 genügt (zwei volle Jahre), am 30. 12. 2021
    nicht; bei Beendigung spielt die Dreijahresfrist keine Rolle. -/
theorem zweijahresfrist_grenze :
    festerSatzAnwendbar (musterFall .beendigung (some ⟨2021, 12, 31⟩) ⟨2021, 12, 31⟩) = true ∧
    festerSatzAnwendbar (musterFall .beendigung (some ⟨2021, 12, 30⟩) ⟨2021, 12, 30⟩) = false := by decide +kernel

/-- Im Fall des Todes sind die Fristen nicht maßgeblich (Zufluss schon im ersten Jahr). -/
theorem tod_ohne_fristen :
    festerSatzAnwendbar (musterFall .tod none ⟨2020, 8, 1⟩) = true ∧
    festerSatzAnwendbar (musterFall .veraeusserung none ⟨2020, 8, 1⟩) = false := by decide +kernel

/-- Rechenbeispiel: 100 000 Euro Vorteil: 75 000 Euro mit 27,5 % (20 625 Euro), 25 000 Euro nach Abs 10. -/
theorem rechenbeispiel_fest :
    festBasisCent 10000000 = 7500000 ∧ festSteuerCent 10000000 = 2062500 ∧
    tarifBasisCent (musterFall .tod none ⟨2020, 8, 1⟩) 10000000 = 2500000 ∧
    tarifBasisCent (musterFall .veraeusserung none ⟨2020, 8, 1⟩) 10000000 = 10000000 := by decide +kernel

/-- Der feste Teil ist nie mehr als 75 %, die Steuer darauf nie mehr als 20,625 % des Vorteils. -/
theorem fest_hoechstens (v : Nat) : festBasisCent v ≤ v ∧ festSteuerCent v ≤ v := by
  unfold festSteuerCent festBasisCent
  omega

/-- Nach Beendigung (Zufluss nach dem Ende) die Veranlagung, am Tag der Beendigung noch der Lohnsteuerabzug. -/
theorem weg_nach_beendigung :
    besteuerungsweg (musterFall .veraeusserung (some ⟨2022, 3, 31⟩) ⟨2022, 4, 1⟩) = .veranlagung ∧
    besteuerungsweg (musterFall .beendigung (some ⟨2022, 3, 31⟩) ⟨2022, 3, 31⟩) = .lohnsteuerabzug ∧
    besteuerungsweg (musterFall .veraeusserung none ⟨2022, 4, 1⟩) = .lohnsteuerabzug := by decide

/-- Bemessung: bei Veräußerung der Erlös, sonst der gemeine Wert, jeweils abzüglich der Zahlungen (nicht unter
    null). -/
theorem vorteil_bemessung :
    vorteilCent .veraeusserung 500 900 100 = 400 ∧ vorteilCent .tod 500 900 100 = 800 ∧
    vorteilCent .veraeusserung 50 900 100 = 0 := by decide

/-- Anschaffungskosten: bei Veräußerung nichts gesagt, sonst der gemeine Wert. -/
theorem anschaffungskosten_beispiele :
    anschaffungskosten .veraeusserung 900 = none ∧ anschaffungskosten .tod 900 = some 900 := by decide

/-- Gewinnausschüttung: 3 Jahre ab Abgabe (am Jahrestag noch), nur der Teil über der Quote; danach nicht
    geregelt. Beispiel: Quote 10 % von 1 000 Euro Gesamtausschüttung sind 100 Euro, erhalten 150: 50 Euro. -/
theorem ausschuettung_beispiele :
    ausschuettungNachAbs10 ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ 15000 100000 1000 = some 5000 ∧
    ausschuettungNachAbs10 ⟨2020, 6, 1⟩ ⟨2023, 6, 2⟩ 15000 100000 1000 = none ∧
    ausschuettungNachAbs10 ⟨2020, 6, 1⟩ ⟨2021, 1, 1⟩ 5000 100000 1000 = some 0 := by decide +kernel

/-- Anschaffungskosten beim Gesellschafter: bestehend 1 000, abgegeben 200, Zahlung 50: 1 150. -/
theorem anschaffungskosten_gesellschafter :
    anschaffungskostenBestehend 1000 200 50 = 1150 ∧ anschaffungskostenBestehend 100 0 150 = -50 := by decide

/-- SV-Beiträge werden vor dem Tarif abgezogen, nie unter null. -/
theorem sv_vor_tarif : lohnVorTarifCent 1000 200 = 800 ∧ lohnVorTarifCent 100 200 = 0 := by decide

/-- § 67 Abs 12 gilt für die Start-Up-Mitarbeiterbeteiligung nicht. -/
theorem abs12_gilt_nicht : abs12Anwendbar = false := rfl

/-- Die Umsatzgrenze in Cent und der Aliquotierungsrand bei elf Monaten (40 Millionen Euro mal 11/12 sind
    3 666 666 666,67 Cent). -/
theorem umsatzgrenze_woertlich :
    litb { musterUnternehmen with umsatzerloeseCent := 4000000000 } = true ∧
    litb { musterUnternehmen with umsatzerloeseCent := 4000000001 } = false ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 11, umsatzerloeseCent := 3666666666 } = true ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 11, umsatzerloeseCent := 3666666667 } = false := by decide

/-- Die Umsatzgrenze wirkt auch auf die Gesamtprüfung der Abgabe. -/
theorem umsatz_wirkt_auf_abgabe :
    liegtVor { musterAbgabe with unternehmen := { musterUnternehmen with umsatzerloeseCent := 4000000001 } } = .nein := by decide

/-- Dreijahresfrist und Dienstzeit sind zwei verschiedene Voraussetzungen: endet das Dienstverhältnis vor
    dem zweiten Jahrestag, hilft der Ablauf der drei Jahre bei Veräußerung nicht. -/
theorem dienstzeit_und_dreijahresfrist_getrennt :
    festerSatzAnwendbar (musterFall .veraeusserung (some ⟨2021, 6, 1⟩) ⟨2023, 6, 2⟩) = false := by decide +kernel

/-- Mitteilung und Haftung bei späterem Zufluss: nur bei Veräußerung oder Aufhebung der Vinkulierung nach der
    Beendigung; Abgabe durch den Gesellschafter: Vorteil von dritter Seite. -/
theorem mitteilung_und_dritte_seite :
    mitteilungAnFinanzamtPflicht .veraeusserung true = .ja ∧ mitteilungAnFinanzamtPflicht .vinkulierungAufgehoben true = .ja ∧
    mitteilungAnFinanzamtPflicht .veraeusserung false = .offen ∧ mitteilungAnFinanzamtPflicht .liquidation true = .offen ∧
    arbeitgeberHaftetFuerEinkommensteuer .veraeusserung true = .ja ∧ arbeitgeberHaftetFuerEinkommensteuer .tod true = .offen ∧
    vorteilVonDritterSeite true = .ja ∧ vorteilVonDritterSeite false = .offen ∧
    giltAlsEingelegtUndAbgegeben true = .nein ∧ giltAlsEingelegtUndAbgegeben false = .offen := by decide

end AustrianLawLean.EStG.StartUpBeteiligung
