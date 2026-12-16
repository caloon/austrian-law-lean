import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.Rechnungslegung

/-!
# Konzernlagebericht, konsolidierter Corporate Governance-Bericht und Zahlungsbericht (§§ 267, 267b, 267c UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 267 (`NOR40275568`), § 267b (`NOR40248505`), § 267c (`NOR40275570`).

Neunter und zehnter Titel des Dritten Abschnitts (§ 267a, die konsolidierte Nachhaltigkeitsberichterstattung, steht im eigenen Modul `KonsolidierteNachhaltigkeitsberichterstattung`). Modelliert ist, welche Angaben der Konzernlagebericht enthalten
muss (je Angabe `ja`, `nein` oder `offen`), wer einen konsolidierten Corporate Governance-Bericht aufzustellen hat und wer den Zahlungsbericht nach § 267c. Wiederverwendet sind die Größenklasse `Rechnungslegung.Klasse` und der Baustein `RechnungslegungBausteine.befugnis`.

Zitate:
* **§ 267 UGB:**
  * § 267 Abs 1: „Im Konzernlagebericht sind der Geschäftsverlauf, einschließlich des Geschäftsergebnisses, und die Lage des Konzerns so darzustellen, dass ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage vermittelt wird, und die wesentlichen Risiken und Ungewissheiten, denen der Konzern ausgesetzt ist, zu beschreiben.“
  * § 267 Abs 2 Satz 1: „Der Konzernlagebericht hat eine ausgewogene und umfassende, dem Umfang und der Komplexität der Geschäftstätigkeit angemessene Analyse des Geschäftsverlaufs, einschließlich des Geschäftsergebnisses, und der Lage des Konzerns zu enthalten.“
  * § 267 Abs 2 Satz 2: „Abhängig von der Größe des Konzerns und von der Komplexität des Geschäftsbetriebs der einbezogenen Unternehmen hat die Analyse auf die für die jeweilige Geschäftstätigkeit wichtigsten finanziellen und nichtfinanziellen Leistungsindikatoren, einschließlich Informationen über Umwelt- und Arbeitnehmerbelange, einzugehen und sie unter Bezugnahme auf die im Konzernabschluss ausgewiesenen Beträge und Angaben zu erläutern.“
  * § 267 Abs 2a: „Der Konzernlagebericht hat auch Informationen über die wichtigsten immateriellen Ressourcen (§ 243 Abs. 2a) zu enthalten und die Abhängigkeit von ihnen zu erläutern.“
  * § 267 Abs 3 Satz 1: „Der Konzernlagebericht hat auch einzugehen auf“
  * § 267 Abs 3 Z 1: „die voraussichtliche Entwicklung des Konzerns;“
  * § 267 Abs 3 Z 2: „Tätigkeiten des Konzerns im Bereich Forschung und Entwicklung;“
  * § 267 Abs 3 Z 3 Satz 1: „den Bestand an Aktien an dem Mutterunternehmen, die das Mutterunternehmen oder ein Tochterunternehmen oder eine andere Person für Rechnung eines dieser Unternehmen erworben oder als Pfand genommen hat; dabei sind die Zahl dieser Aktien, der auf sie entfallende Betrag des Grundkapitals sowie ihr Anteil am Grundkapital anzugeben.“
  * § 267 Abs 3 Z 3 Satz 2: „Sind solche Aktien im Geschäftsjahr erworben oder veräußert worden, so ist auch über den Erwerb oder die Veräußerung unter Angabe der Zahl dieser Aktien, des auf sie entfallenden Betrags des Grundkapitals, des Anteils am Grundkapital und des Erwerbs- oder Veräußerungspreises sowie über die Verwendung des Erlöses zu berichten;“
  * § 267 Abs 3 Z 4: „für das Verständnis der Lage der in den Konzernabschluss einbezogenen Unternehmen wesentliche Zweigniederlassungen des Mutterunternehmens und der Tochterunternehmen;“
  * § 267 Abs 3 Z 5 Satz 1: „die Verwendung von Finanzinstrumenten, sofern dies für die Beurteilung der Vermögens-, Finanz- und Ertragslage wesentlich (§ 189a Z 10) ist; diesfalls sind anzugeben“
  * § 267 Abs 3 Z 5 lit a: „die Risikomanagementziele und -methoden, einschließlich der Methoden zur Absicherung aller wichtigen Arten geplanter Transaktionen, die im Rahmen der Bilanzierung von Sicherungsgeschäften angewandt werden, und“
  * § 267 Abs 3 Z 5 lit b: „bestehende Preisänderungs-, Ausfall-, Liquiditäts- und Cashflow-Risiken.“
  * § 267 Abs 3a: „Bei einem Mutterunternehmen, dessen Aktien zum Handel auf einem geregelten Markt im Sinn des § 1 Z 2 BörseG 2018 zugelassen sind oder das ausschließlich andere Wertpapiere als Aktien auf einem solchen Markt emittiert und dessen Aktien mit Wissen der Gesellschaft über ein multilaterales Handelssystem im Sinne des § 1 Z 24 WAG 2018 gehandelt werden, hat der Konzernlagebericht auch die Angaben nach § 243a Abs. 1 zu enthalten.“
  * § 267 Abs 3b Satz 1: „Bei einem Mutterunternehmen nach § 189a Z 1 lit. a hat der Konzernlagebericht auch die Angaben nach § 243a Abs. 2 zu enthalten.“
  * § 267 Abs 3b Satz 2: „Diese haben sich auf das interne Kontroll- und das Risikomanagementsystem des Konzerns im Zusammenhang mit der Aufstellung des Konzernabschlusses zu beziehen.“
  * § 267 Abs 4: „Der Konzernlagebericht und der Lagebericht des Mutterunternehmens dürfen zusammengefasst werden.“
* **§ 267b UGB:**
  * § 267b Satz 1: „Ein Mutterunternehmen, dessen Aktien zum Handel auf einem geregelten Markt im Sinn des § 1 Z 2 BörseG 2018 zugelassen sind oder das ausschließlich andere Wertpapiere als Aktien auf einem solchen Markt emittiert und dessen Aktien mit Wissen des Unternehmens über ein multilaterales Handelssystem im Sinn des § 1 Z 24 WAG 2018 gehandelt werden, hat einen konsolidierten Corporate Governance-Bericht aufzustellen, der die in § 243c vorgeschriebenen Angaben enthält, wobei die erforderlichen Anpassungen vorzunehmen sind, um die Lage der insgesamt in die Konsolidierung einbezogenen Unternehmen bewerten zu können.“
  * § 267b Satz 2: „§ 251 Abs. 3 ist entsprechend anzuwenden.“
* **§ 267c UGB:**
  * § 267c Abs 1 Satz 1: „Die gesetzlichen Vertreter eines großen (§ 221 Abs. 3) Mutterunternehmens (§ 189a Z 6) haben, wenn es selbst oder eines seiner Tochterunternehmen in der mineralgewinnenden Industrie oder auf dem Gebiet des Holzeinschlags in Primärwäldern tätig ist, auch wenn die Aufstellung des Konzernabschlusses im Einzelfall wegen der Anwendung des § 249 unterbleibt, jährlich einen konsolidierten Bericht über Zahlungen an staatliche Stellen nach den Vorgaben des § 243d aufzustellen und dem Aufsichtsrat und der Hauptversammlung (Generalversammlung) des Mutterunternehmens innerhalb der für die Vorlage des Jahresabschlusses geltenden Fristen vorzulegen.“
  * § 267c Abs 1 Satz 2: „§ 222 Abs. 1 zweiter und dritter Satz sind anzuwenden.“
  * § 267c Abs 1 Satz 3: „Er hat sich nur auf Leistungen zu erstrecken, die sich aus der Geschäftstätigkeit in der mineralgewinnenden Industrie oder auf dem Gebiet des Holzeinschlags in Primärwäldern ergeben.“
  * § 267c Abs 2 Satz 1: „Von der Erstellung eines konsolidierten Berichts über Zahlungen an staatliche Stellen sind Mutterunternehmen befreit, die gemäß § 246 von der Aufstellung eines Konzernabschlusses befreit sind oder Tochterunternehmen eines Unternehmens sind, das dem Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum unterliegt.“
  * § 267c Abs 2 Satz 2: „Von der Einbeziehung eines Tochterunternehmens in den konsolidierten Bericht über Zahlungen an staatliche Stellen kann unter den Voraussetzungen des § 249 Abs. 1 abgesehen werden, wenn das Tochterunternehmen aus diesen Gründen auch nicht in den Konzernabschluss einbezogen wird.“
  * § 267c Abs 2 Satz 3: „Schließlich sind Mutterunternehmen befreit, die einen konsolidierten Bericht nach gleichwertigen Berichtspflichten eines Drittlands erstellen und gemäß § 277 in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache offenlegen.“
  * § 267c Abs 2 Satz 4: „Ob die Berichtspflichten eines Drittlands gleichwertig sind, ist nach den aufgrund des Art. 47 der Bilanz-Richtlinie ergangenen Durchführungsrechtsakten zu beurteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 267 (0 Treffer), § 267b (0 Treffer), § 267c (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Keine Rechtssätze: Unter der Norm „UGB §N“ ist im RIS (Justiz) nichts verzeichnet; das heißt nur, dass unter dieser Norm nichts steht, nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (Rechtsprechung zu diesen Paragraphen ist unter „UGB §N“ nicht verzeichnet):
* § 267 Abs 3 Z 3 Satz 1: „den Bestand an Aktien an dem Mutterunternehmen“: Ob bei einem Bestand von null Aktien eine Angabe nötig ist, sagt der Wortlaut nicht; das Modell verlangt die Angabe nur bei vorhandenem Bestand.
* § 267c Abs 1 Satz 1: „auch wenn die Aufstellung des Konzernabschlusses im Einzelfall wegen der Anwendung des § 249 unterbleibt“ nennt die Pflicht trotz § 249; die Befreiung des Abs 2 Satz 2 betrifft nur die Einbeziehung einzelner Tochterunternehmen in den Bericht.
* § 267c Abs 2 Satz 3: „gleichwertigen Berichtspflichten eines Drittlands“ ist nach Satz 4 an Durchführungsrechtsakten zu messen, die nicht im Gesetzestext stehen; das Modell führt die Gleichwertigkeit als Wertung.
* § 267c Abs 2 Satz 1: „dem Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum unterliegt“: Das Modell fasst das als ein Merkmal (`tochterEinesEuEwrUnternehmens`) zusammen.

## Befunde

* **Inhalt (`pflicht`, `lagebericht_pflicht_schlicht`, `lagebericht_pflicht_voll`, `lagebericht_243a_abstufung`, `lagebericht_pflicht_monoton`):** Lage, Risiken, immaterielle Ressourcen, voraussichtliche Entwicklung und Forschung sind immer anzugeben; die übrigen Angaben nur bei ihrer Tatsache oder Wertung (eigene Aktien, wesentliche Zweigniederlassungen, wesentliche Finanzinstrumente, Kapitalmarkt). Die Angaben nach § 243a Abs 2 verlangt Abs 3b nur bei einem Mutterunternehmen nach § 189a Z 1 lit a.
* **Kapitalmarkt (`kapitalmarktorientiert`, `lagebericht_kapitalmarkt`, `corporateGovernanceBerichtPflicht`, `lagebericht_cg_bericht`):** Die beiden Alternativen des geregelten Marktes und des multilateralen Handelssystems sind für § 267 Abs 3a und § 267b dieselben.
* **Zusammenfassen (`zusammenfassungErlaubt`, `lagebericht_zusammenfassung`):** Abs 4 ist eine Befugnis und setzt beide Berichte voraus.
* **Zahlungsbericht (`zahlungsberichtPflicht`, `lagebericht_zahlung_beispiele`, `lagebericht_zahlung_monoton`, `tochterWeglassbar`, `lagebericht_tochter_monoton`, `lagebericht_tochter_beispiele`, `leistungErfasst`):** Pflicht nur für große Mutterunternehmen in der Rohstoffbranche ohne die Befreiungen des Abs 2; bei offener Gleichwertigkeit bleibt die Pflicht `offen`.

**Annahmen:**
* Alle Tatsachen sind Eingaben; „wesentlich“, „wichtigsten finanziellen und nichtfinanziellen Leistungsindikatoren“ und „Gleichwertigkeit“ sind `Wertung`.
* Die Größenklasse „groß“ (§ 221 Abs 3) wird als `Rechnungslegung.Klasse.gross` übergeben; ihre Berechnung steht in `UGB/Rechnungslegung`.
* Ein Mutterunternehmen im Sinn des § 189a Z 6 ist Eingabe (`mutterunternehmen`).

## Mutationstest

`tools/mutiere.py` (43 Mutanten, alle gültig und getötet; ein Überlebender im ersten Lauf, das Feld `mutterNachZ1LitA` von `schlichterSachverhalt`, ist durch `lagebericht_mutationstest` festgehalten). Satz ohne brechenden Mutanten: `lagebericht_pflicht_monoton` (Monotoniesatz).

## Nicht modelliert

* @nicht-modelliert p267/abs3b/satz2: Inhaltsbestimmung der Angaben nach § 243a Abs 2 („haben sich auf das interne Kontroll- und das Risikomanagementsystem … zu beziehen“); der Satz setzt keinen prüfbaren Tatbestand und keine Frist, der Inhalt der Angaben steht in § 243a (anderes Paket).
* @nicht-modelliert p267b/t1/satz2: Verweis: „§ 251 Abs. 3 ist entsprechend anzuwenden.“ Der Inhalt liegt in § 251 (anderes Paket); hier gäbe es nur den Verweis.
* @nicht-modelliert p267c/abs1/satz2: Verweis: „§ 222 Abs. 1 zweiter und dritter Satz sind anzuwenden.“ Der Inhalt liegt in § 222 (Paket 5); hier gäbe es nur den Verweis.
* @nicht-modelliert p267c/abs2/satz4: Prüfmaßstab der Gleichwertigkeit verweist auf Durchführungsrechtsakte der EU zu Art. 47 der Bilanz-Richtlinie, die nicht Gegenstand des Gesetzestextes sind; die Gleichwertigkeit ist als `Wertung` Eingabe von `zahlungsberichtPflicht`.
* Der Inhalt der einzelnen Angaben (Analyse, Leistungsindikatoren, Risiken) und der Berichte (§§ 243a, 243c, 243d); modelliert ist nur, ob sie verlangt sind.
* Die Vorlagefrist an Aufsichtsrat und Hauptversammlung nach § 267c Abs 1 Satz 1 („innerhalb der für die Vorlage des Jahresabschlusses geltenden Fristen“): Sie folgt aus § 222 (Paket 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 267, 267b, 267c UGB (Konzernlagebericht, konsolidierter CG-Bericht, Zahlungsbericht; keine Rechtsprechung unter „UGB §N“) | `lagebericht_pflicht_schlicht`, `lagebericht_pflicht_voll`, `lagebericht_243a_abstufung`, `lagebericht_zahlung_beispiele`, `lagebericht_cg_bericht`

namespace AustrianLawLean.UGB.Konzernlagebericht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)

/-! ## Gemeinsames Merkmal: Kapitalmarktorientierung (§ 267 Abs 3a, § 267b) -/

/-- Das Mutterunternehmen ist kapitalmarktorientiert im Sinn der §§ 267 Abs 3a und 267b: Seine Aktien sind zum Handel auf einem geregelten Markt (§ 1 Z 2 BörseG 2018) zugelassen, oder es emittiert
    ausschließlich andere Wertpapiere als Aktien auf einem solchen Markt und seine Aktien werden mit seinem Wissen über ein multilaterales Handelssystem (§ 1 Z 24 WAG 2018) gehandelt.
    @key 10001702/p267/abs3a, 10001702/p267b/t1/satz1 -/
def kapitalmarktorientiert (aktienAmGeregeltenMarkt nurAndereWertpapiereAmGeregeltenMarkt aktienMitWissenImMtf : Bool) : Bool :=
  aktienAmGeregeltenMarkt || (nurAndereWertpapiereAmGeregeltenMarkt && aktienMitWissenImMtf)

theorem lagebericht_kapitalmarkt :
    kapitalmarktorientiert true false false = true ∧ kapitalmarktorientiert false true true = true ∧
    kapitalmarktorientiert false true false = false ∧ kapitalmarktorientiert false false true = false ∧
    kapitalmarktorientiert false false false = false := by decide

/-! ## § 267: Inhalt des Konzernlageberichts -/

/-- Eine Angabe im Konzernlagebericht. -/
inductive Angabe where
  /-- Abs 1 und Abs 2 Satz 1: Geschäftsverlauf, Geschäftsergebnis, Lage und wesentliche Risiken und Ungewissheiten. -/
  | lageUndRisiken
  /-- Abs 2 Satz 2: die wichtigsten finanziellen und nichtfinanziellen Leistungsindikatoren. -/
  | leistungsindikatoren
  /-- Abs 2a: die wichtigsten immateriellen Ressourcen und die Abhängigkeit von ihnen. -/
  | immaterielleRessourcen
  /-- Abs 3 Z 1: die voraussichtliche Entwicklung des Konzerns. -/
  | voraussichtlicheEntwicklung
  /-- Abs 3 Z 2: Forschung und Entwicklung. -/
  | forschungEntwicklung
  /-- Abs 3 Z 3 Satz 1: der Bestand an eigenen Aktien. -/
  | eigeneAktienBestand
  /-- Abs 3 Z 3 Satz 2: Erwerb oder Veräußerung eigener Aktien im Geschäftsjahr. -/
  | eigeneAktienGeschaefte
  /-- Abs 3 Z 4: wesentliche Zweigniederlassungen. -/
  | zweigniederlassungen
  /-- Abs 3 Z 5 Satz 1: die Verwendung von Finanzinstrumenten. -/
  | finanzinstrumente
  /-- Abs 3 Z 5 lit a: Risikomanagementziele und -methoden. -/
  | finanzinstrumenteRisikomanagement
  /-- Abs 3 Z 5 lit b: Preisänderungs-, Ausfall-, Liquiditäts- und Cashflow-Risiken. -/
  | finanzinstrumenteRisiken
  /-- Abs 3a: die Angaben nach § 243a Abs 1. -/
  | angabenNach243aAbs1
  /-- Abs 3b Satz 1: die Angaben nach § 243a Abs 2. -/
  | angabenNach243aAbs2
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen, von denen der Inhalt abhängt. -/
structure Sachverhalt where
  /-- Abs 2 Satz 2: Die Leistungsindikatoren sind nach Größe des Konzerns und Komplexität des Geschäftsbetriebs einzubeziehen (Wertung). -/
  leistungsindikatorenGefordert : Wertung
  /-- Abs 3 Z 3: Es gibt einen Bestand an eigenen Aktien des Mutterunternehmens. -/
  eigeneAktienBestand : Bool
  /-- Abs 3 Z 3 Satz 2: Solche Aktien wurden im Geschäftsjahr erworben oder veräußert. -/
  eigeneAktienGeschaeft : Bool
  /-- Abs 3 Z 4: Die Zweigniederlassungen sind für das Verständnis der Lage wesentlich. -/
  zweigniederlassungenWesentlich : Wertung
  /-- Abs 3 Z 5: Die Verwendung von Finanzinstrumenten ist wesentlich (§ 189a Z 10). -/
  finanzinstrumenteWesentlich : Wertung
  /-- Abs 3a und 3b: Das Mutterunternehmen ist kapitalmarktorientiert (`kapitalmarktorientiert`). -/
  kapitalmarkt : Bool
  /-- Abs 3b: Es ist ein Mutterunternehmen nach § 189a Z 1 lit a. -/
  mutterNachZ1LitA : Bool

/-- Ob der Konzernlagebericht die Angabe enthalten muss. Die Pflichtinhalte ohne Bedingung (Abs 1, 2 Satz 1, 2a, 3 Z 1 und 2) sind `ja`; die übrigen hängen von der Tatsache oder Wertung ab. Fehlt eine
    notwendige Bedingung, ist die Angabe nicht verlangt (`nein`); ist sie offen, bleibt die Pflicht `offen`.
    @key 10001702/p267/abs1, 10001702/p267/abs2/satz1, 10001702/p267/abs2/satz2, 10001702/p267/abs2a, 10001702/p267/abs3/satz1, 10001702/p267/abs3/z1, 10001702/p267/abs3/z2,
    @key 10001702/p267/abs3/z3/satz1, 10001702/p267/abs3/z3/satz2, 10001702/p267/abs3/z4, 10001702/p267/abs3/z5/satz1, 10001702/p267/abs3/z5/lita, 10001702/p267/abs3/z5/litb,
    @key 10001702/p267/abs3b/satz1 -/
def pflicht (s : Sachverhalt) : Angabe → Wertung
  | .lageUndRisiken => .ja
  | .leistungsindikatoren => s.leistungsindikatorenGefordert
  | .immaterielleRessourcen => .ja
  | .voraussichtlicheEntwicklung => .ja
  | .forschungEntwicklung => .ja
  | .eigeneAktienBestand => Wertung.ofBool s.eigeneAktienBestand
  | .eigeneAktienGeschaefte => Wertung.ofBool s.eigeneAktienGeschaeft
  | .zweigniederlassungen => s.zweigniederlassungenWesentlich
  | .finanzinstrumente => s.finanzinstrumenteWesentlich
  | .finanzinstrumenteRisikomanagement => s.finanzinstrumenteWesentlich
  | .finanzinstrumenteRisiken => s.finanzinstrumenteWesentlich
  | .angabenNach243aAbs1 => Wertung.ofBool s.kapitalmarkt
  | .angabenNach243aAbs2 => Wertung.ofBool (s.kapitalmarkt && s.mutterNachZ1LitA)

/-- Ein Konzern ohne Besonderheiten (alle Wertungen verneint). -/
def schlichterSachverhalt : Sachverhalt :=
  { leistungsindikatorenGefordert := .nein, eigeneAktienBestand := false, eigeneAktienGeschaeft := false, zweigniederlassungenWesentlich := .nein,
    finanzinstrumenteWesentlich := .nein, kapitalmarkt := false, mutterNachZ1LitA := false }

/-- Ein kapitalmarktorientierter Konzern mit allen Besonderheiten. -/
def vollerSachverhalt : Sachverhalt :=
  { leistungsindikatorenGefordert := .ja, eigeneAktienBestand := true, eigeneAktienGeschaeft := true, zweigniederlassungenWesentlich := .ja,
    finanzinstrumenteWesentlich := .ja, kapitalmarkt := true, mutterNachZ1LitA := true }

theorem lagebericht_pflicht_schlicht :
    pflicht schlichterSachverhalt .lageUndRisiken = .ja ∧ pflicht schlichterSachverhalt .immaterielleRessourcen = .ja ∧
    pflicht schlichterSachverhalt .voraussichtlicheEntwicklung = .ja ∧ pflicht schlichterSachverhalt .forschungEntwicklung = .ja ∧
    pflicht schlichterSachverhalt .leistungsindikatoren = .nein ∧ pflicht schlichterSachverhalt .eigeneAktienBestand = .nein ∧
    pflicht schlichterSachverhalt .eigeneAktienGeschaefte = .nein ∧ pflicht schlichterSachverhalt .zweigniederlassungen = .nein ∧
    pflicht schlichterSachverhalt .finanzinstrumente = .nein ∧ pflicht schlichterSachverhalt .finanzinstrumenteRisikomanagement = .nein ∧
    pflicht schlichterSachverhalt .finanzinstrumenteRisiken = .nein ∧ pflicht schlichterSachverhalt .angabenNach243aAbs1 = .nein ∧
    pflicht schlichterSachverhalt .angabenNach243aAbs2 = .nein := by decide

theorem lagebericht_pflicht_voll :
    pflicht vollerSachverhalt .leistungsindikatoren = .ja ∧ pflicht vollerSachverhalt .eigeneAktienBestand = .ja ∧
    pflicht vollerSachverhalt .eigeneAktienGeschaefte = .ja ∧ pflicht vollerSachverhalt .zweigniederlassungen = .ja ∧
    pflicht vollerSachverhalt .finanzinstrumente = .ja ∧ pflicht vollerSachverhalt .finanzinstrumenteRisikomanagement = .ja ∧
    pflicht vollerSachverhalt .finanzinstrumenteRisiken = .ja ∧ pflicht vollerSachverhalt .angabenNach243aAbs1 = .ja ∧
    pflicht vollerSachverhalt .angabenNach243aAbs2 = .ja := by decide

/-- Die Angaben nach § 243a Abs 2 verlangt Abs 3b nur bei einem Mutterunternehmen nach § 189a Z 1 lit a; Abs 3a verlangt die nach Abs 1 schon bei jedem kapitalmarktorientierten. -/
theorem lagebericht_243a_abstufung :
    pflicht { vollerSachverhalt with mutterNachZ1LitA := false } .angabenNach243aAbs1 = .ja ∧
    pflicht { vollerSachverhalt with mutterNachZ1LitA := false } .angabenNach243aAbs2 = .nein := by decide

/-- Verfeinert man die Wertungen im Sachverhalt, verfeinert sich jede Pflichtaussage (die Tatsachen bleiben gleich). -/
theorem lagebericht_pflicht_monoton (s s' : Sachverhalt) (a : Angabe)
    (h1 : Wertung.Verfeinert s.leistungsindikatorenGefordert s'.leistungsindikatorenGefordert)
    (h2 : Wertung.Verfeinert s.zweigniederlassungenWesentlich s'.zweigniederlassungenWesentlich)
    (h3 : Wertung.Verfeinert s.finanzinstrumenteWesentlich s'.finanzinstrumenteWesentlich)
    (e1 : s.eigeneAktienBestand = s'.eigeneAktienBestand) (e2 : s.eigeneAktienGeschaeft = s'.eigeneAktienGeschaeft)
    (e3 : s.kapitalmarkt = s'.kapitalmarkt) (e4 : s.mutterNachZ1LitA = s'.mutterNachZ1LitA) :
    Wertung.Verfeinert (pflicht s a) (pflicht s' a) := by
  cases a <;> simp only [pflicht, e1, e2, e3, e4] <;> first | exact Wertung.verfeinert_refl _ | exact h1 | exact h2 | exact h3

/-- § 267 Abs 4: Konzernlagebericht und Lagebericht des Mutterunternehmens dürfen zusammengefasst werden (Befugnis; sie setzt voraus, dass es beide Berichte gibt).
    @key 10001702/p267/abs4 -/
def zusammenfassungErlaubt (beideBerichteVorhanden : Bool) : Befugnis :=
  befugnis (Wertung.ofBool beideBerichteVorhanden)

theorem lagebericht_zusammenfassung :
    zusammenfassungErlaubt true = .besteht ∧ zusammenfassungErlaubt false = .ausgeschlossen := by decide

/-! ## § 267b: Konsolidierter Corporate Governance-Bericht -/

/-- § 267b Satz 1: Ein kapitalmarktorientiertes Mutterunternehmen hat einen konsolidierten Corporate Governance-Bericht aufzustellen. Jedes andere Mutterunternehmen hat ihn nicht (`false`): Die Norm
    knüpft die Pflicht ausschließlich an die Kapitalmarktorientierung.
    @key 10001702/p267b/t1/satz1 -/
def corporateGovernanceBerichtPflicht (kapitalmarkt : Bool) : Bool := kapitalmarkt

theorem lagebericht_cg_bericht :
    corporateGovernanceBerichtPflicht (kapitalmarktorientiert true false false) = true ∧
    corporateGovernanceBerichtPflicht (kapitalmarktorientiert false false false) = false := by decide

/-! ## § 267c: Konsolidierter Bericht über Zahlungen an staatliche Stellen -/

/-- § 267c Abs 1 Satz 1 und Abs 2 Satz 1 und 3: Der Bericht ist aufzustellen, wenn ein großes Mutterunternehmen selbst oder durch ein Tochterunternehmen in der mineralgewinnenden Industrie oder im Holzeinschlag
    in Primärwäldern tätig ist, es nicht nach § 246 befreit und nicht Tochterunternehmen eines Unternehmens nach dem Recht eines Mitgliedstaats der EU oder des EWR ist und nicht einen gleichwertigen
    Drittlandsbericht erstellt und nach § 277 offenlegt. Die Gleichwertigkeit ist eine Wertung; die Aufstellung trotz § 249 steht im Satz 1 (kein Hindernis).
    Mit „groß“ ist die Größenklasse `Klasse.gross` (§ 221 Abs 3) gemeint.
    @key 10001702/p267c/abs1/satz1, 10001702/p267c/abs2/satz1, 10001702/p267c/abs2/satz3 -/
def zahlungsberichtPflicht (klasse : Klasse) (mutterunternehmen taetigInRohstoffbranche befreitNach246 tochterEinesEuEwrUnternehmens
    drittlandBerichtOffengelegt : Bool) (drittlandGleichwertig : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool ((klasse == Klasse.gross) && mutterunternehmen && taetigInRohstoffbranche && !befreitNach246 && !tochterEinesEuEwrUnternehmens))
    (Wertung.nicht (Wertung.und drittlandGleichwertig (Wertung.ofBool drittlandBerichtOffengelegt)))

theorem lagebericht_zahlung_monoton (k : Klasse) (a b c d e : Bool) :
    Monoton (zahlungsberichtPflicht k a b c d e) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono (Wertung.und_mono h (Wertung.verfeinert_refl _)))

theorem lagebericht_zahlung_beispiele :
    zahlungsberichtPflicht .gross true true false false false .nein = .ja ∧
    zahlungsberichtPflicht .mittel true true false false false .nein = .nein ∧
    zahlungsberichtPflicht .gross false true false false false .nein = .nein ∧
    zahlungsberichtPflicht .gross true false false false false .nein = .nein ∧
    zahlungsberichtPflicht .gross true true true false false .nein = .nein ∧
    zahlungsberichtPflicht .gross true true false true false .nein = .nein ∧
    zahlungsberichtPflicht .gross true true false false true .ja = .nein ∧
    zahlungsberichtPflicht .gross true true false false false .ja = .ja ∧
    zahlungsberichtPflicht .gross true true false false true .nein = .ja ∧
    zahlungsberichtPflicht .gross true true false false true .offen = .offen := by decide

/-- § 267c Abs 1 Satz 3: Der Bericht erstreckt sich nur auf Leistungen aus der Geschäftstätigkeit in der mineralgewinnenden Industrie oder im Holzeinschlag in Primärwäldern.
    @key 10001702/p267c/abs1/satz3 -/
def leistungErfasst (ausRohstoffTaetigkeit : Bool) : Bool := ausRohstoffTaetigkeit

/-- § 267c Abs 2 Satz 2: Ein Tochterunternehmen kann im Bericht weggelassen werden, wenn die Voraussetzungen des § 249 Abs 1 vorliegen und es aus diesen Gründen auch nicht in den Konzernabschluss einbezogen wird
    (beides notwendig; Befugnis).
    @key 10001702/p267c/abs2/satz2 -/
def tochterWeglassbar (voraussetzungen249 : Wertung) (auchImKonzernabschlussNichtEinbezogen : Bool) : Befugnis :=
  befugnis (Wertung.und voraussetzungen249 (Wertung.ofBool auchImKonzernabschlussNichtEinbezogen))

theorem lagebericht_tochter_monoton (b : Bool) : Monoton (fun v => tochterWeglassbar v b) := by
  intro w w' h
  exact befugnis_monoton _ _ (Wertung.und_mono h (Wertung.verfeinert_refl _))

theorem lagebericht_tochter_beispiele :
    tochterWeglassbar .ja true = .besteht ∧ tochterWeglassbar .ja false = .ausgeschlossen ∧ tochterWeglassbar .nein true = .ausgeschlossen ∧
    tochterWeglassbar .offen true = .offen ∧ tochterWeglassbar .offen false = .ausgeschlossen := by decide

theorem lagebericht_leistung : leistungErfasst true = true ∧ leistungErfasst false = false := by decide


/-- Ergänzung aus dem Mutationstest: die Felder des schlichten Sachverhalts. -/
theorem lagebericht_mutationstest :
    schlichterSachverhalt.mutterNachZ1LitA = false ∧ schlichterSachverhalt.kapitalmarkt = false ∧ schlichterSachverhalt.eigeneAktienBestand = false ∧
    schlichterSachverhalt.eigeneAktienGeschaeft = false := by decide

end AustrianLawLean.UGB.Konzernlagebericht
