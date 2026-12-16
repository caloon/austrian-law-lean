import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.RechnungslegungBegriffe

/-!
# Konsolidierte Nachhaltigkeitsberichterstattung (§ 267a UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 267a (`NOR40275569`).

Modelliert sind die Pflicht (öffentliches Interesse, große Gruppe, mehr als 500 Arbeitnehmer), die Befreiung nach Abs 8 bis 10 mit der Sperre des Abs 10, die unbedingten und bedingten Pflichtinhalte nach Abs 2 bis 6 und
die Weglassensbefugnis des Abs 5. Wiederverwendet sind `RechnungslegungBegriffe.oeffentlichesInteresse` und `RechnungslegungBegriffe.grosseGruppe` sowie der Baustein `RechnungslegungBausteine.befugnis`. Die Größenklasse der Gruppe
und die Merkmale des § 246 bleiben Eingabe (`paragraph246Zutreffend`).

Zitate:
* **§ 267a UGB:**
  * § 267a Abs 1 Satz 1: „Unternehmen von öffentlichem Interesse, die Mutterunternehmen einer großen Gruppe sind, die am Abschlussstichtag das Kriterium erfüllt, im Jahresdurchschnitt (§ 221 Abs. 6) auf konsolidierter Basis mehr als 500 Arbeitnehmer zu beschäftigen, haben in den Konzernlagebericht Angaben zur Berichterstattung über Nachhaltigkeitsaspekte (konsolidierte Nachhaltigkeitsberichterstattung) klar erkennbar in einem dafür vorgesehenen Abschnitt aufzunehmen (konsolidierte Nachhaltigkeitserklärung).“
  * § 267a Abs 1 Satz 2: „Eine konsolidierte Nachhaltigkeitsberichterstattung nach den folgenden Absätzen ersetzt die Einzelberichterstattung nach § 243 Abs. 5 und § 243b.“
  * § 267a Abs 2 Satz 1: „Die konsolidierte Nachhaltigkeitsberichterstattung hat diejenigen Angaben zu enthalten, die für das Verständnis der Auswirkungen der Tätigkeiten der Gruppe auf Nachhaltigkeitsaspekte sowie das Verständnis der Auswirkungen von Nachhaltigkeitsaspekten auf Geschäftsverlauf, Geschäftsergebnis und Lage der Gruppe erforderlich sind.“
  * § 267a Abs 2 Satz 2: „Außerdem ist über das Verfahren zur Ermittlung der in den Konzernlagebericht aufgenommenen Informationen zu berichten.“
  * § 267a Abs 3 Satz 1: „Die konsolidierte Nachhaltigkeitsberichterstattung hat zu umfassen:“
  * § 267a Abs 3 Z 1 Satz 1: „eine kurze Beschreibung von Geschäftsmodell und Strategie der Gruppe, einschließlich Angaben“
  * § 267a Abs 3 Z 1 lit a: „zur Widerstandsfähigkeit von Geschäftsmodell und Strategie gegenüber Risiken im Zusammenhang mit Nachhaltigkeitsaspekten;“
  * § 267a Abs 3 Z 1 lit b: „zu den Chancen im Zusammenhang mit Nachhaltigkeitsaspekten;“
  * § 267a Abs 3 Z 1 lit c: „zu der Art und Weise, einschließlich Durchführungsmaßnahmen und zugehörigen Finanz- und Investitionsplänen, wie die Gruppe beabsichtigt sicherzustellen, dass ihr Geschäftsmodell und ihre Strategie mit dem Übergang zu einer nachhaltigen Wirtschaft und der Begrenzung der Erderwärmung auf 1,5 °C im Einklang mit dem Übereinkommen von Paris und dem in der Verordnung (EU) 2021/1119 verankerten Ziel der Verwirklichung der Klimaneutralität bis 2050 vereinbar sind, und gegebenenfalls die Exposition der Gruppe gegenüber Aktivitäten mit Bezug zu Kohle, Öl und Gas;“
  * § 267a Abs 3 Z 1 lit d: „zu der Art und Weise, wie die Gruppe den Belangen ihrer Interessenträger und den Auswirkungen ihrer Tätigkeiten auf Nachhaltigkeitsaspekte in ihrem Geschäftsmodell und ihrer Strategie Rechnung trägt;“
  * § 267a Abs 3 Z 1 lit e: „zu der Art und Weise, wie die Strategie im Hinblick auf Nachhaltigkeitsaspekte umgesetzt wird;“
  * § 267a Abs 3 Z 2: „eine Beschreibung der zeitgebundenen Nachhaltigkeitsziele, die sich die Gruppe gesetzt hat, gegebenenfalls einschließlich der absoluten Ziele für die Verringerung der Treibhausgasemissionen mindestens für 2030 und 2050, eine Beschreibung der Fortschritte, die die Gruppe im Hinblick auf die Erreichung dieser Ziele erzielt hat, und eine Erklärung, ob die auf Umweltfaktoren bezogenen Ziele der Gruppe auf schlüssigen wissenschaftlichen Beweisen beruhen;“
  * § 267a Abs 3 Z 3: „eine Beschreibung der Rolle der Verwaltungs-, Leitungs- und Aufsichtsorgane im Zusammenhang mit Nachhaltigkeitsaspekten sowie ihres Fachwissens und ihrer Fähigkeiten zur Wahrnehmung dieser Rolle oder ihres Zugangs zu solchem Fachwissen und solchen Fähigkeiten;“
  * § 267a Abs 3 Z 4: „eine Beschreibung der Unternehmenspolitik der Gruppe in Bezug auf Nachhaltigkeitsaspekte;“
  * § 267a Abs 3 Z 5: „Angaben über das Vorhandensein von mit Nachhaltigkeitsaspekten verknüpften Anreizsystemen, die Mitgliedern der Verwaltungs-, Leitungs- und Aufsichtsorgane angeboten werden;“
  * § 267a Abs 3 Z 6 Satz 1: „eine Beschreibung“
  * § 267a Abs 3 Z 6 lit a: „des von der Gruppe mit Blick auf Nachhaltigkeitsaspekte durchgeführten Due-Diligence-Prozesses;“
  * § 267a Abs 3 Z 6 lit b: „der wichtigsten tatsächlichen oder potenziellen negativen Auswirkungen, die mit der eigenen Geschäftstätigkeit der Gruppe und mit ihrer Wertschöpfungskette, einschließlich ihrer Produkte und Dienstleistungen, ihrer Geschäftsbeziehungen und ihrer Lieferkette, verknüpft sind, und der Maßnahmen zur Ermittlung und Überwachung dieser Auswirkungen;“
  * § 267a Abs 3 Z 6 lit c: „jeglicher Maßnahmen der Gruppe zur Verhinderung, Minderung, Behebung oder Beendigung tatsächlicher oder potenzieller negativer Auswirkungen und des Erfolgs dieser Maßnahmen;“
  * § 267a Abs 3 Z 7: „eine Beschreibung der wichtigsten Risiken, denen die Gruppe im Zusammenhang mit Nachhaltigkeitsaspekten ausgesetzt ist, einschließlich einer Beschreibung der wichtigsten Abhängigkeiten in diesem Bereich, und der Handhabung dieser Risiken durch die Gruppe;“
  * § 267a Abs 3 Z 8: „Indikatoren, die für die unter Z 1 bis 7 genannten Angaben relevant sind.“
  * § 267a Abs 3 Schlussteil: „Die in diesem Absatz genannten Angaben haben gegebenenfalls Informationen über kurz-, mittel- und langfristige Zeiträume zu umfassen.“
  * § 267a Abs 4 Satz 1: „Die in Abs. 2 und 3 genannten Informationen haben gegebenenfalls Angaben zur eigenen Geschäftstätigkeit der Gruppe und zu ihrer Wertschöpfungskette zu enthalten, einschließlich Angaben zu ihren Produkten und Dienstleistungen, ihren Geschäftsbeziehungen und ihrer Lieferkette.“
  * § 267a Abs 4 Satz 2: „§ 243ba gilt auch für Anfragen des Mutterunternehmens in Bezug auf die konsolidierte Nachhaltigkeitsberichterstattung.“
  * § 267a Abs 4 Satz 3: „Die Informationen haben gegebenenfalls auch Verweise auf andere gemäß § 267 in den Konzernlagebericht aufgenommene Angaben und auf die im Konzernabschluss ausgewiesenen Beträge zu enthalten, einschließlich zusätzlicher Erläuterungen dazu.“
  * § 267a Abs 5 Satz 1: „In Ausnahmefällen können Informationen über künftige Entwicklungen oder Belange, über die Verhandlungen geführt werden, weggelassen werden, soweit“
  * § 267a Abs 5 Z 1: „eine solche Angabe nach vernünftiger unternehmerischer Beurteilung geeignet ist, der Geschäftslage der Gruppe ernsthaft zu schaden, und“
  * § 267a Abs 5 Z 2: „eine solche Nichtaufnahme ein den tatsächlichen Verhältnissen entsprechendes Verständnis des Geschäftsverlaufs, des Geschäftsergebnisses, der Lage der Gruppe sowie der Auswirkungen ihrer Tätigkeit nicht verhindert.“
  * § 267a Abs 6 Satz 1: „Stellt das Mutterunternehmen erhebliche Unterschiede zwischen den Risiken für die Gruppe oder Auswirkungen der Gruppe und den Risiken für ein oder mehrere Tochterunternehmen oder Auswirkungen eines oder mehrerer Tochterunternehmen fest, so muss es gegebenenfalls ein hinreichendes Verständnis der Risiken für dieses oder diese Tochterunternehmen und der Auswirkungen dieses oder dieser Tochterunternehmen vermitteln.“
  * § 267a Abs 6 Satz 2: „Das Mutterunternehmen hat anzugeben, welche in die Konsolidierung einbezogenen Tochterunternehmen von der Einzelberichterstattung nach § 243b Abs. 7 bzw. Art. 19a Abs. 9 Bilanz-Richtlinie oder von der Konzernberichterstattung nach Abs. 9 bzw. Art. 29a Abs. 8 Bilanz-Richtlinie befreit sind.“
  * § 267a Abs 7: „Das Mutterunternehmen hat die in Abs. 2 bis 4 und 6 genannten Informationen nach den von der Europäischen Kommission im Einklang mit Art. 29b der Bilanz-Richtlinie erlassenen delegierten Rechtsakten (Standards für die Nachhaltigkeitsberichterstattung) zu berichten.“
  * § 267a Abs 8 Satz 1: „Ein Mutterunternehmen ist von der Pflicht zur konsolidierten Nachhaltigkeitsberichterstattung befreit, wenn es und seine wesentlichen Tochterunternehmen einbezogen sind“
  * § 267a Abs 8 Z 1: „in den Konzernlagebericht eines Mutterunternehmens, das dem Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum unterliegt, der nach den Anforderungen der Art. 29 und Art. 29a der Bilanz-Richtlinie erstellt wurde, oder“
  * § 267a Abs 8 Z 2 Satz 1: „in die konsolidierte Nachhaltigkeitsberichterstattung eines in einem Drittland niedergelassenen Mutterunternehmens, die gemäß den nach Art. 29b der Bilanz-Richtlinie erlassenen Standards für die Nachhaltigkeitsberichterstattung oder in einer Weise erstellt wurde, die diesen Standards gleichwertig ist.“
  * § 267a Abs 8 Z 2 Satz 2: „Die Gleichwertigkeit muss in einem gemäß Art. 23 Abs. 4 Unterabsatz 3 der Richtlinie 2004/109/EG erlassenen Durchführungsrechtsakt festgestellt sein.“
  * § 267a Abs 9 Satz 1: „Die Befreiung nach Abs. 8 tritt nur ein, wenn alle nachstehenden Voraussetzungen erfüllt sind:“
  * § 267a Abs 9 Z 1 Satz 1: „der Lagebericht des befreiten Mutterunternehmens enthält folgende Informationen:“
  * § 267a Abs 9 Z 1 lit a: „Namen und Sitz des Mutterunternehmens, dessen Konzernlagebericht oder dessen konsolidierte Nachhaltigkeitsberichterstattung die in Abs. 8 genannten Informationen enthält, samt Weblinks zu diesen Dokumenten und zu dem Prüfungsurteil nach Art. 34 Abs. 1 Unterabsatz 2 lit. aa der Bilanz-Richtlinie oder zum Prüfungsurteil nach Z 2;“
  * § 267a Abs 9 Z 1 lit b: „die Information, dass das Mutterunternehmen von der konsolidierten Nachhaltigkeitsberichterstattung befreit ist;“
  * § 267a Abs 9 Z 2: „im Fall des Abs. 8 Z 2 hat ein nach dem anzuwendenden Recht dazu befugter Prüfer über die konsolidierte Nachhaltigkeitsberichterstattung ein Prüfungsurteil abgegeben;“
  * § 267a Abs 9 Z 3: „im Fall des Abs. 8 Z 2 wird die konsolidierte Nachhaltigkeitsberichterstattung samt dem Prüfungsurteil nach Z 2 unverzüglich gemäß § 280 Abs. 2 offengelegt;“
  * § 267a Abs 9 Z 4: „im Fall des Abs. 8 Z 2 sind die in Art. 8 der Taxonomie-Verordnung festgelegten Offenlegungen über die Tätigkeiten der in der Europäischen Union oder in einem Vertragsstaat des Europäischen Wirtschaftsraum ansässigen Tochterunternehmen, die gemäß § 243b Abs. 7 oder Art. 19a Abs. 9 der Bilanz-Richtlinie von einer Einzelberichterstattung befreit sind, entweder in den Lagebericht des befreiten Mutterunternehmens oder in der konsolidierten Nachhaltigkeitsberichterstattung des im Drittland niedergelassenen Mutterunternehmens aufgenommen.“
  * § 267a Abs 10: „Die Befreiung nach Abs. 8 darf von kapitalmarktorientierten Mutterunternehmen (§ 189a Z 1 lit. a), die unter Anwendung des § 221 Abs. 4a groß im Sinne des § 221 Abs. 3 erster Satz sind, nicht in Anspruch genommen werden.“
  * § 267a Abs 11: „Mutterunternehmen, die zur konsolidierten Nachhaltigkeitsberichterstattung verpflichtet sind, haben ihren Konzernlagebericht im in Art. 3 der Delegierten Verordnung (EU) 2019/815 der Kommission festgelegten einheitlichen elektronischen Berichtsformat aufzustellen und ihre Nachhaltigkeitsberichterstattung, einschließlich der Angaben nach Art. 8 der Taxonomie-Verordnung, gemäß dem in dieser Delegierten Verordnung festgelegten elektronischen Berichtsformat auszuzeichnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 267a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Keine Rechtssätze: Unter der Norm „UGB §N“ ist im RIS (Justiz) nichts verzeichnet; das heißt nur, dass unter dieser Norm nichts steht, nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (Rechtsprechung zu § 267a ist unter „UGB §267a“ nicht verzeichnet):
* § 267a Abs 1 Satz 1: „im Jahresdurchschnitt (§ 221 Abs. 6) auf konsolidierter Basis mehr als 500 Arbeitnehmer“: Das Modell liest „mehr als 500“ als 501 und mehr; die Berechnung des Jahresdurchschnitts ist Eingabe.
* § 267a Abs 8 Satz 1: „wenn es und seine wesentlichen Tochterunternehmen einbezogen sind“: Ob die Tochterunternehmen wesentlich sind, ist eine Wertung (hier im Merkmal `einbezogen` zusammengefasst).
* § 267a Abs 9 Satz 1 verlangt „alle nachstehenden Voraussetzungen“; Z 2 bis 4 gelten aber nur „im Fall des Abs. 8 Z 2“: Das Modell verlangt sie nur im Drittlandsweg.
* § 267a Abs 8 Z 2 Satz 2 verlangt die Feststellung der Gleichwertigkeit im Durchführungsrechtsakt; ob das auch für nach den Standards selbst erstellte Berichte gilt, sagt der Satz nicht (das Modell: nur bei bloßer Gleichwertigkeit, Z 2 Satz 1 „oder in einer Weise … die diesen Standards gleichwertig ist“).
* § 267a Abs 10: „unter Anwendung des § 221 Abs. 4a groß“ ist als ein Merkmal (`kapitalmarktGrossNach221Abs4a`) geführt.

## Befunde

* **Pflicht (`pflichtGrundsatz`, `nachhaltig_grundsatz_grenzen`, `nachhaltig_grundsatz_monoton`, `einzelberichterstattungErsetzt`, `nachhaltig_ersetzt`):** Drei notwendige Merkmale; 500 Arbeitnehmer genügen nicht, 501 genügen.
* **Befreiung (`befreit`, `drittlandVoraussetzungen`, `nachhaltig_befreiung_beispiele`, `nachhaltig_berichtspflicht_beispiele`, `nachhaltig_befreit_monoton_einbezogen`, `nachhaltig_befreit_monoton_bericht`, `nachhaltig_pflicht_monoton`):** Die Sperre des Abs 10 steht vor allen offenen Wertungen; im EU-Weg entfallen Prüfungsurteil, Offenlegung und Taxonomie-Angaben.
* **Inhalt (`inhaltPflicht`, `nachhaltig_inhalt_beispiele`, `nachhaltig_inhalt_monoton`):** Abs 2 Satz 2 und Abs 3 sind unbedingt; Abs 6 hängt vom Sachverhalt ab.
* **Weglassen (`weglassenErlaubt`, `nachhaltig_weglassen_beispiele`, `nachhaltig_weglassen_monoton`):** Abs 5 verlangt Ausnahmefall sowie Z 1 und Z 2; fehlt eine, ist das Weglassen ausgeschlossen, auch wenn eine andere offen ist.

**Annahmen:**
* Die Merkmale des § 246 (große Gruppe), die Wesentlichkeit der Tochterunternehmen und die Gleichwertigkeit sind `Wertung`; Arbeitnehmerzahl und Handlungen (Offenlegung, Prüfungsurteil) sind Eingaben.
* Ein bloß gleichwertiger Drittlandsbericht braucht die Feststellung im Durchführungsrechtsakt; ein standardkonformer nicht (siehe Spannungen).
* Die Weglassensbefugnis liest „können … soweit“ wie der Baustein `befugnis`: Die Voraussetzungen sind notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (54 Mutanten, alle gültig und getötet). Im ersten Lauf überlebten 10, die die Felder der Ausgangsfälle (`borsennotiert`, `ohneInteresse`, `befreiungEu`) betrafen; `nachhaltig_mutationstest` hält sie fest. Satz ohne brechenden Mutanten: `nachhaltig_inhalt_monoton` (Monotoniesatz; ein Mutant bricht die Beispielsätze, nicht die Monotonie).

## Nicht modelliert

* @nicht-modelliert p267a/abs2/satz1: Maßstab der Erforderlichkeit („erforderlich sind“) ohne Zahl, Frist oder Merkmal; der Inhalt ergibt sich erst aus den Standards nach Abs 7 (nicht Gegenstand des Gesetzestextes). Die benannten Pflichtinhalte stehen in Abs 3 und sind modelliert (`inhaltPflicht`).
* @nicht-modelliert p267a/abs3/s1: Ergänzung „gegebenenfalls Informationen über kurz-, mittel- und langfristige Zeiträume“ ohne Kriterium für das „gegebenenfalls“; sie ändert keine Ja/Nein-Aussage über das Dass einer Pflicht, nur den Umfang der Inhalte.
* @nicht-modelliert p267a/abs4/satz1: Ergänzung „gegebenenfalls Angaben zur eigenen Geschäftstätigkeit der Gruppe und zu ihrer Wertschöpfungskette“ ohne Kriterium für das „gegebenenfalls“; sie bestimmt nur den Umfang der Inhalte.
* @nicht-modelliert p267a/abs4/satz2: Verweis: „§ 243ba gilt auch für Anfragen des Mutterunternehmens“; der Inhalt liegt in § 243ba (anderes Paket), hier gäbe es nur den Verweis.
* @nicht-modelliert p267a/abs4/satz3: Ergänzung „gegebenenfalls … Verweise auf andere … Angaben und auf die im Konzernabschluss ausgewiesenen Beträge“ ohne Kriterium für das „gegebenenfalls“; sie bestimmt nur die Darstellung.
* @nicht-modelliert p267a/abs7: Verweis auf die von der Europäischen Kommission erlassenen delegierten Rechtsakte (Standards für die Nachhaltigkeitsberichterstattung), die nicht im Gesetzestext stehen.
* @nicht-modelliert p267a/abs11: Technische Formatvorschrift (einheitliches elektronisches Berichtsformat nach Art. 3 der Delegierten Verordnung (EU) 2019/815, Auszeichnung der Angaben): kein Tatbestand, der sich als Ja/Nein-Aussage über Rechte oder Pflichten prüfen ließe.
* Der Inhalt der einzelnen Angaben (Beschreibung von Geschäftsmodell, Zielen, Due Diligence, Indikatoren) und die Standards nach Abs 7; modelliert ist nur, welche Inhalte verlangt sind.
* Die klare Erkennbarkeit „in einem dafür vorgesehenen Abschnitt“ (Abs 1 Satz 1, Schluss) als Darstellungsvorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 267a UGB (konsolidierte Nachhaltigkeitsberichterstattung: Pflicht, Befreiung, Inhalt, Weglassen; keine Rechtsprechung unter „UGB §N“) | `nachhaltig_grundsatz_grenzen`, `nachhaltig_befreiung_beispiele`, `nachhaltig_berichtspflicht_beispiele`, `nachhaltig_inhalt_beispiele`, `nachhaltig_weglassen_beispiele`

namespace AustrianLawLean.UGB.KonsolidierteNachhaltigkeitsberichterstattung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton)
open AustrianLawLean.UGB.RechnungslegungBegriffe (OeffentlichesInteresse oeffentlichesInteresse grosseGruppe)

/-! ## Abs 1: Wer berichten muss -/

/-- § 267a Abs 1 Satz 1: Ein Unternehmen von öffentlichem Interesse (§ 189a Z 1), das Mutterunternehmen einer großen Gruppe ist, die im Jahresdurchschnitt auf konsolidierter Basis mehr als 500 Arbeitnehmer beschäftigt,
    hat die konsolidierte Nachhaltigkeitserklärung in den Konzernlagebericht aufzunehmen. Alle drei Merkmale sind notwendig; ein verneintes macht die Pflicht `nein`, ein offenes `offen`. Die Grenze liegt bei 500
    (501 Arbeitnehmer genügen, 500 nicht). `paragraph246Zutreffend` ist die Wertung, ob die Merkmale des § 246 Abs 1 zutreffen (§ 189a Z 8a).
    @key 10001702/p267a/abs1/satz1 -/
def pflichtGrundsatz (u : OeffentlichesInteresse) (paragraph246Zutreffend : Wertung) (arbeitnehmerJahresdurchschnitt : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (oeffentlichesInteresse u))
    (Wertung.und (grosseGruppe paragraph246Zutreffend) (Wertung.ofBool (decide (500 < arbeitnehmerJahresdurchschnitt))))

/-- Ein Mutterunternehmen mit geregelten Markt als öffentlichem Interesse. -/
def borsennotiert : OeffentlichesInteresse :=
  { geregelterMarkt := true, kreditinstitutKapitalgesellschaft := false, ausnahmeArt2Abs5 := false, versicherungKapitalgesellschaft := false,
    gesetzlichBezeichnet := false }

/-- Ein Unternehmen ohne öffentliches Interesse. -/
def ohneInteresse : OeffentlichesInteresse :=
  { geregelterMarkt := false, kreditinstitutKapitalgesellschaft := false, ausnahmeArt2Abs5 := false, versicherungKapitalgesellschaft := false,
    gesetzlichBezeichnet := false }

theorem nachhaltig_grundsatz_grenzen :
    pflichtGrundsatz borsennotiert .nein 501 = .ja ∧ pflichtGrundsatz borsennotiert .nein 500 = .nein ∧
    pflichtGrundsatz ohneInteresse .nein 501 = .nein ∧ pflichtGrundsatz borsennotiert .ja 501 = .nein ∧
    pflichtGrundsatz borsennotiert .offen 501 = .offen ∧ pflichtGrundsatz borsennotiert .offen 500 = .nein := by decide

theorem nachhaltig_grundsatz_monoton (u : OeffentlichesInteresse) (n : Nat) : Monoton (fun w => pflichtGrundsatz u w n) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono (Wertung.nicht_mono h) (Wertung.verfeinert_refl _))

/-- § 267a Abs 1 Satz 2: Die konsolidierte Berichterstattung ersetzt die Einzelberichterstattung nach § 243 Abs 5 und § 243b: Genau wenn sie erstellt wird, entfällt die Einzelberichterstattung.
    @key 10001702/p267a/abs1/satz2 -/
def einzelberichterstattungErsetzt (konsolidiertErstellt : Bool) : Bool := konsolidiertErstellt

theorem nachhaltig_ersetzt : einzelberichterstattungErsetzt true = true ∧ einzelberichterstattungErsetzt false = false := by decide

/-! ## Abs 8 bis 10: Befreiung -/

/-- Der Weg der Befreiung nach Abs 8. -/
inductive Weg where
  /-- Abs 8 Z 1: einbezogen in den Konzernlagebericht eines Mutterunternehmens in der EU oder im EWR, der nach den Anforderungen der Art. 29 und 29a der Bilanz-Richtlinie erstellt wurde. -/
  | euKonzernlagebericht
  /-- Abs 8 Z 2: einbezogen in die konsolidierte Nachhaltigkeitsberichterstattung eines in einem Drittland niedergelassenen Mutterunternehmens. -/
  | drittland
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen der Befreiung. -/
structure Befreiung where
  weg : Weg
  /-- Abs 8 Satz 1: Das Mutterunternehmen und seine wesentlichen Tochterunternehmen sind einbezogen (Wertung, „wesentlich“). -/
  einbezogen : Wertung
  /-- Abs 8 Z 1: Der Konzernlagebericht wurde nach Art. 29 und 29a erstellt; Z 2 Satz 1: die Berichterstattung nach den Standards oder gleichwertig (Wertung). -/
  berichtNachAnforderungen : Wertung
  /-- Abs 8 Z 2: Der Bericht ist nicht nach den Standards, sondern nur in einer gleichwertigen Weise erstellt. -/
  nurGleichwertig : Bool
  /-- Abs 8 Z 2 Satz 2: Die Gleichwertigkeit ist in einem Durchführungsrechtsakt festgestellt. -/
  gleichwertigkeitFestgestellt : Bool
  /-- Abs 9 Z 1: Der Lagebericht des befreiten Mutterunternehmens enthält die Angaben nach lit a (Name, Sitz, Weblinks) und lit b (die Befreiungsinformation). -/
  angabenImLagebericht : Bool
  /-- Abs 9 Z 2: Ein befugter Prüfer hat über die konsolidierte Nachhaltigkeitsberichterstattung ein Prüfungsurteil abgegeben (nur im Fall Abs 8 Z 2). -/
  pruefungsurteil : Bool
  /-- Abs 9 Z 3: Bericht und Prüfungsurteil sind unverzüglich nach § 280 Abs 2 offengelegt (nur im Fall Abs 8 Z 2). -/
  unverzueglichOffengelegt : Bool
  /-- Abs 9 Z 4: Die Taxonomie-Offenlegungen der befreiten Tochterunternehmen sind aufgenommen (nur im Fall Abs 8 Z 2). -/
  taxonomieOffenlegungen : Bool
  /-- Abs 10: Das Mutterunternehmen ist kapitalmarktorientiert (§ 189a Z 1 lit a) und unter Anwendung des § 221 Abs 4a groß im Sinn des § 221 Abs 3 erster Satz. -/
  kapitalmarktGrossNach221Abs4a : Bool

/-- Abs 9 Z 2 bis 4 im Fall des Abs 8 Z 2; im Fall der Z 1 nicht verlangt. -/
def drittlandVoraussetzungen (b : Befreiung) : Bool :=
  b.weg == Weg.euKonzernlagebericht ||
    (b.pruefungsurteil && b.unverzueglichOffengelegt && b.taxonomieOffenlegungen && (!b.nurGleichwertig || b.gleichwertigkeitFestgestellt))

/-- § 267a Abs 8 bis 10: Das Mutterunternehmen ist von der Pflicht befreit, wenn Mutterunternehmen und wesentliche Tochterunternehmen einbezogen sind, der Bericht nach den Anforderungen erstellt ist (bei bloßer
    Gleichwertigkeit mit Feststellung im Durchführungsrechtsakt) und alle Voraussetzungen des Abs 9 erfüllt sind. Abs 10: Ein kapitalmarktorientiertes großes Mutterunternehmen darf die Befreiung nicht in Anspruch nehmen.
    @key 10001702/p267a/abs8/satz1, 10001702/p267a/abs8/z1, 10001702/p267a/abs8/z2/satz1, 10001702/p267a/abs8/z2/satz2, 10001702/p267a/abs9/satz1, 10001702/p267a/abs9/z1/satz1,
    @key 10001702/p267a/abs9/z1/lita, 10001702/p267a/abs9/z1/litb, 10001702/p267a/abs9/z2, 10001702/p267a/abs9/z3, 10001702/p267a/abs9/z4, 10001702/p267a/abs10 -/
def befreit (b : Befreiung) : Wertung :=
  Wertung.und (Wertung.ofBool (!b.kapitalmarktGrossNach221Abs4a))
    (Wertung.und b.einbezogen (Wertung.und b.berichtNachAnforderungen (Wertung.ofBool (b.angabenImLagebericht && drittlandVoraussetzungen b))))

/-- § 267a Abs 1 bis 10: Ob das Mutterunternehmen die konsolidierte Nachhaltigkeitserklärung aufnehmen muss: Pflichtgrund und nicht befreit. -/
def berichtspflicht (grundsatz : Wertung) (b : Befreiung) : Wertung :=
  Wertung.und grundsatz (Wertung.nicht (befreit b))

/-- Eine vollständig erfüllte Befreiung über den Weg des EU-Konzernlageberichts. -/
def befreiungEu : Befreiung :=
  { weg := .euKonzernlagebericht, einbezogen := .ja, berichtNachAnforderungen := .ja, nurGleichwertig := false, gleichwertigkeitFestgestellt := false,
    angabenImLagebericht := true, pruefungsurteil := false, unverzueglichOffengelegt := false, taxonomieOffenlegungen := false, kapitalmarktGrossNach221Abs4a := false }

/-- Eine vollständig erfüllte Befreiung über ein Drittland, gleichwertig und festgestellt. -/
def befreiungDrittland : Befreiung :=
  { weg := .drittland, einbezogen := .ja, berichtNachAnforderungen := .ja, nurGleichwertig := true, gleichwertigkeitFestgestellt := true,
    angabenImLagebericht := true, pruefungsurteil := true, unverzueglichOffengelegt := true, taxonomieOffenlegungen := true, kapitalmarktGrossNach221Abs4a := false }

theorem nachhaltig_befreiung_beispiele :
    befreit befreiungEu = .ja ∧ befreit befreiungDrittland = .ja ∧
    befreit { befreiungEu with pruefungsurteil := false, unverzueglichOffengelegt := false } = .ja ∧
    befreit { befreiungDrittland with pruefungsurteil := false } = .nein ∧
    befreit { befreiungDrittland with unverzueglichOffengelegt := false } = .nein ∧
    befreit { befreiungDrittland with taxonomieOffenlegungen := false } = .nein ∧
    befreit { befreiungDrittland with gleichwertigkeitFestgestellt := false } = .nein ∧
    befreit { befreiungDrittland with nurGleichwertig := false, gleichwertigkeitFestgestellt := false } = .ja ∧
    befreit { befreiungEu with angabenImLagebericht := false } = .nein ∧
    befreit { befreiungEu with einbezogen := .nein } = .nein ∧ befreit { befreiungEu with einbezogen := .offen } = .offen ∧
    befreit { befreiungEu with berichtNachAnforderungen := .nein } = .nein ∧
    befreit { befreiungEu with kapitalmarktGrossNach221Abs4a := true } = .nein ∧
    befreit { befreiungEu with kapitalmarktGrossNach221Abs4a := true, einbezogen := .offen } = .nein := by decide

theorem nachhaltig_berichtspflicht_beispiele :
    berichtspflicht .ja befreiungEu = .nein ∧ berichtspflicht .ja { befreiungEu with kapitalmarktGrossNach221Abs4a := true } = .ja ∧
    berichtspflicht .nein befreiungEu = .nein ∧ berichtspflicht .ja { befreiungEu with einbezogen := .offen } = .offen := by decide

theorem nachhaltig_befreit_monoton_einbezogen (b : Befreiung) : Monoton (fun w => befreit { b with einbezogen := w }) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h (Wertung.verfeinert_refl _))

theorem nachhaltig_befreit_monoton_bericht (b : Befreiung) : Monoton (fun w => befreit { b with berichtNachAnforderungen := w }) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h (Wertung.verfeinert_refl _)))

theorem nachhaltig_pflicht_monoton (b : Befreiung) : Monoton (fun g => berichtspflicht g b) := by
  intro g g' h
  exact Wertung.und_mono h (Wertung.verfeinert_refl _)

/-! ## Abs 2 bis 6: Inhalt -/

/-- Ein Pflichtinhalt der konsolidierten Nachhaltigkeitsberichterstattung. -/
inductive Inhalt where
  /-- Abs 2 Satz 2: das Verfahren zur Ermittlung der aufgenommenen Informationen. -/
  | ermittlungsverfahren
  /-- Abs 3 Z 1 Satz 1: eine kurze Beschreibung von Geschäftsmodell und Strategie. -/
  | geschaeftsmodellStrategie
  /-- Abs 3 Z 1 lit a: Widerstandsfähigkeit gegenüber Nachhaltigkeitsrisiken. -/
  | widerstandsfaehigkeit
  /-- Abs 3 Z 1 lit b: Chancen im Zusammenhang mit Nachhaltigkeitsaspekten. -/
  | chancen
  /-- Abs 3 Z 1 lit c: Vereinbarkeit mit dem Übergang zu einer nachhaltigen Wirtschaft und Klimaneutralität. -/
  | uebergangKlimaneutralitaet
  /-- Abs 3 Z 1 lit d: Belange der Interessenträger und Auswirkungen der Tätigkeiten. -/
  | interessentraeger
  /-- Abs 3 Z 1 lit e: Umsetzung der Strategie. -/
  | umsetzungStrategie
  /-- Abs 3 Z 2: zeitgebundene Nachhaltigkeitsziele und Fortschritte. -/
  | ziele
  /-- Abs 3 Z 3: Rolle der Verwaltungs-, Leitungs- und Aufsichtsorgane. -/
  | organrolle
  /-- Abs 3 Z 4: Unternehmenspolitik in Bezug auf Nachhaltigkeitsaspekte. -/
  | politik
  /-- Abs 3 Z 5: Anreizsysteme. -/
  | anreizsysteme
  /-- Abs 3 Z 6 Satz 1 und lit a: der Due-Diligence-Prozess. -/
  | dueDiligence
  /-- Abs 3 Z 6 lit b: die wichtigsten negativen Auswirkungen. -/
  | negativeAuswirkungen
  /-- Abs 3 Z 6 lit c: Maßnahmen gegen negative Auswirkungen. -/
  | massnahmen
  /-- Abs 3 Z 7: die wichtigsten Risiken und Abhängigkeiten. -/
  | risiken
  /-- Abs 3 Z 8: Indikatoren. -/
  | indikatoren
  /-- Abs 6 Satz 1: ein hinreichendes Verständnis der Risiken und Auswirkungen bei erheblichen Unterschieden zu Tochterunternehmen. -/
  | unterschiedeTochterunternehmen
  /-- Abs 6 Satz 2: Angabe der befreiten Tochterunternehmen. -/
  | befreiteTochterunternehmen
  deriving DecidableEq, Repr

/-- § 267a Abs 2 Satz 2, Abs 3 und Abs 6: Welche Inhalte die konsolidierte Nachhaltigkeitsberichterstattung enthalten muss. Die Inhalte nach Abs 2 Satz 2 und Abs 3 Z 1 bis 8 sind unbedingt (`ja`); Abs 6 Satz 1 nur bei
    festgestellten erheblichen Unterschieden (Wertung), Satz 2 nur, wenn es befreite Tochterunternehmen gibt.
    @key 10001702/p267a/abs2/satz2, 10001702/p267a/abs3/satz1, 10001702/p267a/abs3/z1/satz1, 10001702/p267a/abs3/z1/lita, 10001702/p267a/abs3/z1/litb, 10001702/p267a/abs3/z1/litc,
    @key 10001702/p267a/abs3/z1/litd, 10001702/p267a/abs3/z1/lite, 10001702/p267a/abs3/z2, 10001702/p267a/abs3/z3, 10001702/p267a/abs3/z4, 10001702/p267a/abs3/z5, 10001702/p267a/abs3/z6/satz1,
    @key 10001702/p267a/abs3/z6/lita, 10001702/p267a/abs3/z6/litb, 10001702/p267a/abs3/z6/litc, 10001702/p267a/abs3/z7, 10001702/p267a/abs3/z8, 10001702/p267a/abs6/satz1, 10001702/p267a/abs6/satz2 -/
def inhaltPflicht (erheblicheUnterschiede : Wertung) (befreiteTochterVorhanden : Bool) : Inhalt → Wertung
  | .unterschiedeTochterunternehmen => erheblicheUnterschiede
  | .befreiteTochterunternehmen => Wertung.ofBool befreiteTochterVorhanden
  | _ => .ja

theorem nachhaltig_inhalt_beispiele :
    inhaltPflicht .nein false .ermittlungsverfahren = .ja ∧ inhaltPflicht .nein false .geschaeftsmodellStrategie = .ja ∧
    inhaltPflicht .nein false .uebergangKlimaneutralitaet = .ja ∧ inhaltPflicht .nein false .indikatoren = .ja ∧
    inhaltPflicht .nein false .unterschiedeTochterunternehmen = .nein ∧ inhaltPflicht .ja false .unterschiedeTochterunternehmen = .ja ∧
    inhaltPflicht .offen false .unterschiedeTochterunternehmen = .offen ∧
    inhaltPflicht .nein false .befreiteTochterunternehmen = .nein ∧ inhaltPflicht .nein true .befreiteTochterunternehmen = .ja := by decide

theorem nachhaltig_inhalt_monoton (b : Bool) (i : Inhalt) : Monoton (fun w => inhaltPflicht w b i) := by
  intro w w' h
  cases i <;> first | exact h | exact Wertung.verfeinert_refl _

/-- § 267a Abs 5: In Ausnahmefällen können Informationen über künftige Entwicklungen oder Verhandlungsbelange weggelassen werden, soweit die Angabe nach vernünftiger unternehmerischer Beurteilung geeignet ist, der
    Geschäftslage ernsthaft zu schaden (Z 1), und die Nichtaufnahme ein den tatsächlichen Verhältnissen entsprechendes Verständnis nicht verhindert (Z 2). Alle drei Voraussetzungen sind notwendig (Befugnis).
    @key 10001702/p267a/abs5/satz1, 10001702/p267a/abs5/z1, 10001702/p267a/abs5/z2 -/
def weglassenErlaubt (ausnahmefall schadenGeeignet verstaendnisUnverhindert : Wertung) : Befugnis :=
  befugnis (Wertung.und (Wertung.und ausnahmefall schadenGeeignet) verstaendnisUnverhindert)

theorem nachhaltig_weglassen_monoton (a a' s s' v v' : Wertung) (h1 : Wertung.Verfeinert a a') (h2 : Wertung.Verfeinert s s')
    (h3 : Wertung.Verfeinert v v') : Verfeinerbar.Verfeinert (weglassenErlaubt a s v) (weglassenErlaubt a' s' v') :=
  befugnis_monoton _ _ (Wertung.und_mono (Wertung.und_mono h1 h2) h3)

theorem nachhaltig_weglassen_beispiele :
    weglassenErlaubt .ja .ja .ja = .besteht ∧ weglassenErlaubt .nein .ja .ja = .ausgeschlossen ∧ weglassenErlaubt .ja .nein .ja = .ausgeschlossen ∧
    weglassenErlaubt .ja .ja .nein = .ausgeschlossen ∧ weglassenErlaubt .ja .ja .offen = .offen ∧ weglassenErlaubt .offen .nein .ja = .ausgeschlossen := by decide


/-- Ergänzung aus dem Mutationstest: die Felder der Ausgangsfälle, auf denen die Beispiele aufbauen. -/
theorem nachhaltig_mutationstest :
    borsennotiert.geregelterMarkt = true ∧ borsennotiert.kreditinstitutKapitalgesellschaft = false ∧ borsennotiert.ausnahmeArt2Abs5 = false ∧
    borsennotiert.versicherungKapitalgesellschaft = false ∧ borsennotiert.gesetzlichBezeichnet = false ∧
    ohneInteresse.geregelterMarkt = false ∧ ohneInteresse.kreditinstitutKapitalgesellschaft = false ∧ ohneInteresse.ausnahmeArt2Abs5 = false ∧
    ohneInteresse.versicherungKapitalgesellschaft = false ∧ ohneInteresse.gesetzlichBezeichnet = false ∧
    befreiungEu.einbezogen = .ja ∧ befreiungEu.berichtNachAnforderungen = .ja ∧ befreiungEu.nurGleichwertig = false ∧
    befreiungEu.gleichwertigkeitFestgestellt = false ∧ befreiungEu.angabenImLagebericht = true ∧ befreiungEu.pruefungsurteil = false ∧
    befreiungEu.unverzueglichOffengelegt = false ∧ befreiungEu.taxonomieOffenlegungen = false ∧ befreiungEu.kapitalmarktGrossNach221Abs4a = false := by decide

end AustrianLawLean.UGB.KonsolidierteNachhaltigkeitsberichterstattung
