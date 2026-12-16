import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mitwirkung an der Europäischen Union: Mandat, Vorschläge, Länder, Nationalrat und Bundesrat, Subsidiarität (Art 23b bis 23h B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 23b (`NOR40024399`), Art. 23c (`NOR40119803`), Art. 23d (`NOR40119804`), Art. 23e (`NOR40119805`), Art. 23f (`NOR40139664`), Art. 23g (`NOR40119809`), Art. 23h (`NOR40119810`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Grenze von 25 % für die Dienstbezüge der Universitätslehrer im Europäischen
Parlament (Art 23b), die Schritte bei der Erstellung der Vorschläge für die Ernennung von Mitgliedern (Art 23c), die Bindung des Bundes an die
Stellungnahmen der Länder (Art 23d) und des Nationalrates und Bundesrates (Art 23e) mit der Wertung der zwingenden integrations- und
außenpolitischen Gründe, die Regelfrist von 14 Tagen für die Äußerung zur Subsidiarität (Art 23g) und die Voraussetzungen der Stellungnahme und Klage
(Art 23g und 23h). Die Beschlüsse nach Art 23i bis 23k stehen im Modul `BVG.EUBeschluesse`.

Zitate:
* **Art. 23b B-VG:**
  * Art 23b Abs 1 Satz 1: „Öffentlich Bediensteten ist, wenn sie sich um ein Mandat im Europäischen Parlament bewerben, die für die Bewerbung um das Mandat erforderliche freie Zeit zu gewähren.“
  * Art 23b Abs 1 Satz 2: „Öffentlich Bedienstete, die zu Mitgliedern des Europäischen Parlaments gewählt wurden, sind für die Dauer der Mandatsausübung unter Entfall der Dienstbezüge außer Dienst zu stellen.“
  * Art 23b Abs 1 Satz 3: „Das Nähere wird durch Gesetz geregelt.“
  * Art 23b Abs 2 Satz 1: „Universitätslehrer können eine Tätigkeit in Forschung und Lehre und die Prüfungstätigkeit auch während der Zugehörigkeit zum Europäischen Parlament fortsetzen.“
  * Art 23b Abs 2 Satz 2: „Die Dienstbezüge für diese Tätigkeit sind entsprechend den tatsächlich erbrachten Leistungen zu bemessen, dürfen aber 25% der Bezüge eines Universitätslehrers nicht übersteigen.“
  * Art 23b Abs 3: „Insoweit dieses Bundesverfassungsgesetz die Unvereinbarkeit von Funktionen mit der Zugehörigkeit oder mit der ehemaligen Zugehörigkeit zum Nationalrat vorsieht, sind diese Funktionen auch mit der Zugehörigkeit oder mit der ehemaligen Zugehörigkeit zum Europäischen Parlament unvereinbar.“
* **Art. 23c B-VG:**
  * Art 23c Abs 1: „Die Erstellung der österreichischen Vorschläge für die Ernennung von Mitgliedern der Europäischen Kommission, von Mitgliedern des Gerichtshofes der Europäischen Union, von Mitgliedern des Rechnungshofes, von Mitgliedern des Wirtschafts- und Sozialausschusses, von Mitgliedern des Ausschusses der Regionen und deren Stellvertretern und von Mitgliedern des Verwaltungsrates der Europäischen Investitionsbank obliegt der Bundesregierung.“
  * Art 23c Abs 2 Satz 1: „Vor der Erstellung der Vorschläge für die Ernennung von Mitgliedern der Europäischen Kommission, des Gerichtshofes der Europäischen Union, des Rechnungshofes und des Verwaltungsrates der Europäischen Investitionsbank hat die Bundesregierung dem Nationalrat und dem Bundespräsidenten mitzuteilen, wen sie vorzuschlagen beabsichtigt.“
  * Art 23c Abs 2 Satz 2: „Die Bundesregierung hat über die Vorschläge das Einvernehmen mit dem Hauptausschuss des Nationalrates herzustellen.“
  * Art 23c Abs 3: „Vor der Erstellung der Vorschläge für die Ernennung von Mitgliedern des Wirtschafts- und Sozialausschusses hat die Bundesregierung Vorschläge der gesetzlichen und sonstigen beruflichen Vertretungen der verschiedenen Gruppen des wirtschaftlichen und sozialen Lebens einzuholen.“
  * Art 23c Abs 4 Satz 1: „Die Vorschläge für die Ernennung von Mitgliedern des Ausschusses der Regionen und deren Stellvertretern hat die Bundesregierung auf Grund von Vorschlägen der Länder sowie des Österreichischen Gemeindebundes und des Österreichischen Städtebundes zu erstellen.“
  * Art 23c Abs 4 Satz 2: „Jedes Land hat ein Mitglied und dessen Stellvertreter vorzuschlagen; die sonstigen Mitglieder und deren Stellvertreter sind vom Österreichischen Gemeindebund und vom Österreichischen Städtebund gemeinsam vorzuschlagen.“
  * Art 23c Abs 5: „Die Bundesregierung hat dem Nationalrat mitzuteilen, wen sie nach Abs. 3 und 4 vorgeschlagen hat, und dem Bundesrat mitzuteilen, wen sie nach Abs. 2, 3 und 4 vorgeschlagen hat.“
* **Art. 23d B-VG:**
  * Art 23d Abs 1 Satz 1: „Der Bund hat die Länder unverzüglich über alle Vorhaben im Rahmen der Europäischen Union, die den selbständigen Wirkungsbereich der Länder berühren oder sonst für sie von Interesse sein könnten, zu unterrichten und ihnen Gelegenheit zur Stellungnahme zu geben.“
  * Art 23d Abs 1 Satz 2: „Solche Stellungnahmen sind an das Bundeskanzleramt zu richten.“
  * Art 23d Abs 1 Satz 3: „Gleiches gilt für die Gemeinden, soweit der eigene Wirkungsbereich oder sonstige wichtige Interessen der Gemeinden berührt werden.“
  * Art 23d Abs 1 Satz 4: „Die Vertretung der Gemeinden obliegt in diesen Angelegenheiten dem Österreichischen Städtebund und dem Österreichischen Gemeindebund (Art. 115 Abs. 3).“
  * Art 23d Abs 2 Satz 1: „Haben die Länder eine einheitliche Stellungnahme zu einem Vorhaben erstattet, das Angelegenheiten betrifft, in denen die Gesetzgebung Landessache ist, so darf der Bund bei Verhandlungen und Abstimmungen in der Europäischen Union nur aus zwingenden integrations- und außenpolitischen Gründen von dieser Stellungnahme abweichen.“
  * Art 23d Abs 2 Satz 2: „Der Bund hat den Ländern diese Gründe unverzüglich mitzuteilen.“
  * Art 23d Abs 3 Satz 1: „Betrifft ein Vorhaben auch Angelegenheiten, in denen die Gesetzgebung Landessache ist, so kann die Bundesregierung die Befugnis, an den Tagungen des Rates teilzunehmen und in diesem Rahmen zu diesem Vorhaben die Verhandlungen zu führen und die Stimme abzugeben, einem von den Ländern namhaft gemachten Mitglied einer Landesregierung übertragen.“
  * Art 23d Abs 3 Satz 2: „Die Wahrnehmung dieser Befugnis durch den Vertreter der Länder erfolgt unter Beteiligung des zuständigen Bundesministers und in Abstimmung mit diesem; Abs. 2 gilt auch für ihn.“
  * Art 23d Abs 3 Satz 3: „Der Vertreter der Länder ist dabei in Angelegenheiten der Bundesgesetzgebung dem Nationalrat, in Angelegenheiten der Landesgesetzgebung den Landtagen gemäß Art. 142 verantwortlich.“
  * Art 23d Abs 4: „Die näheren Bestimmungen zu den Abs. 1 bis 3 sind in einer Vereinbarung zwischen dem Bund und den Ländern (Art. 15a Abs. 1) festzulegen.“
  * Art 23d Abs 5 Satz 1: „Die Länder sind verpflichtet, Maßnahmen zu treffen, die in ihrem selbständigen Wirkungsbereich zur Durchführung von Rechtsakten im Rahmen der Europäischen Union erforderlich werden; kommt ein Land dieser Verpflichtung nicht rechtzeitig nach und wird dies vom Gerichtshof der Europäischen Union gegenüber Österreich festgestellt, so geht die Zuständigkeit zu solchen Maßnahmen, insbesondere zur Erlassung der notwendigen Gesetze, auf den Bund über.“
  * Art 23d Abs 5 Satz 2: „Eine gemäß dieser Bestimmung vom Bund getroffene Maßnahme, insbesondere ein solcherart erlassenes Gesetz oder eine solcherart erlassene Verordnung, tritt außer Kraft, sobald das Land die erforderlichen Maßnahmen getroffen hat.“
* **Art. 23e B-VG:**
  * Art 23e Abs 1: „Der zuständige Bundesminister hat den Nationalrat und den Bundesrat unverzüglich über alle Vorhaben im Rahmen der Europäischen Union zu unterrichten und ihnen Gelegenheit zur Stellungnahme zu geben.“
  * Art 23e Abs 2 Satz 1: „Der zuständige Bundesminister hat den Nationalrat und den Bundesrat über einen bevorstehenden Beschluss des Europäischen Rates oder des Rates betreffend“
  * Art 23e Abs 2 Z 1: „den Übergang von der Einstimmigkeit zur qualifizierten Mehrheit oder“
  * Art 23e Abs 2 Z 2: „den Übergang von einem besonderen Gesetzgebungsverfahren zum ordentlichen Gesetzgebungsverfahren“
  * Art 23e Abs 2 Schlussteil: „ausdrücklich und so rechtzeitig zu unterrichten, dass dem Nationalrat und dem Bundesrat die Wahrnehmung der Zuständigkeiten nach diesem Artikel ermöglicht wird.“
  * Art 23e Abs 3 Satz 1: „Hat der Nationalrat eine Stellungnahme zu einem Vorhaben erstattet, das auf die Erlassung eines verbindlichen Rechtsaktes gerichtet ist, der sich auf die Erlassung von Bundesgesetzen auf dem im Rechtsakt geregelten Gebiet auswirken würde, so darf der zuständige Bundesminister bei Verhandlungen und Abstimmungen in der Europäischen Union nur aus zwingenden integrations- und außenpolitischen Gründen von dieser Stellungnahme abweichen.“
  * Art 23e Abs 3 Satz 2: „Beabsichtigt der zuständige Bundesminister, von der Stellungnahme des Nationalrates abzuweichen, so hat er den Nationalrat neuerlich zu befassen.“
  * Art 23e Abs 3 Satz 3: „Ist das Vorhaben auf die Erlassung eines verbindlichen Rechtsaktes gerichtet, der entweder die Erlassung bundesverfassungsgesetzlicher Bestimmungen erfordern würde oder Regelungen enthält, die nur durch solche Bestimmungen getroffen werden könnten, so ist eine Abweichung jedenfalls nur zulässig, wenn ihr der Nationalrat innerhalb angemessener Frist nicht widerspricht.“
  * Art 23e Abs 3 Satz 4: „Der zuständige Bundesminister hat dem Nationalrat nach der Abstimmung in der Europäischen Union unverzüglich Bericht zu erstatten und ihm gegebenenfalls die Gründe mitzuteilen, aus denen er von der Stellungnahme abgewichen ist.“
  * Art 23e Abs 4 Satz 1: „Hat der Bundesrat eine Stellungnahme zu einem Vorhaben erstattet, das auf die Erlassung eines verbindlichen Rechtsaktes gerichtet ist, der entweder die Erlassung bundesverfassungsgesetzlicher Bestimmungen erfordern würde, durch die die Zuständigkeit der Länder in Gesetzgebung oder Vollziehung gemäß Art. 44 Abs. 2 eingeschränkt wird, oder Regelungen enthält, die nur durch solche Bestimmungen getroffen werden könnten, so darf der zuständige Bundesminister bei Verhandlungen und Abstimmungen in der Europäischen Union nur aus zwingenden integrations- und außenpolitischen Gründen von dieser Stellungnahme abweichen.“
  * Art 23e Abs 4 Satz 2: „Eine Abweichung ist jedenfalls nur zulässig, wenn ihr der Bundesrat innerhalb angemessener Frist nicht widerspricht.“
  * Art 23e Abs 4 Satz 3: „Der zuständige Bundesminister hat dem Bundesrat nach der Abstimmung in der Europäischen Union unverzüglich Bericht zu erstatten und ihm gegebenenfalls die Gründe mitzuteilen, aus denen er von der Stellungnahme abgewichen ist.“
* **Art. 23f B-VG:**
  * Art 23f Abs 1: „Der Nationalrat und der Bundesrat üben die im Vertrag über die Europäische Union, im Vertrag über die Arbeitsweise der Europäischen Union und in den diesen Verträgen beigegebenen Protokollen in der jeweils geltenden Fassung vorgesehenen Zuständigkeiten der nationalen Parlamente aus.“
  * Art 23f Abs 2: „Jeder Bundesminister berichtet dem Nationalrat und dem Bundesrat zu Beginn jedes Jahres über die in diesem Jahr zu erwartenden Vorhaben des Rates und der Europäischen Kommission sowie über die voraussichtliche österreichische Position zu diesen Vorhaben.“
  * Art 23f Abs 3: „Weitere Unterrichtungsverpflichtungen sind durch Bundesgesetz vorzusehen.“
  * Art 23f Abs 4: „Der Nationalrat und der Bundesrat können ihren Wünschen über Vorhaben der Europäischen Union in Mitteilungen an die Organe der Europäischen Union Ausdruck geben.“
* **Art. 23g B-VG:**
  * Art 23g Abs 1: „Der Nationalrat und der Bundesrat können zu einem Entwurf eines Gesetzgebungsakts im Rahmen der Europäischen Union in einer begründeten Stellungnahme darlegen, weshalb der Entwurf nicht mit dem Subsidiaritätsprinzip vereinbar ist.“
  * Art 23g Abs 2: „Der Nationalrat und der Bundesrat können vom zuständigen Bundesminister eine Äußerung zur Vereinbarkeit von Entwürfen gemäß Abs. 1 mit dem Subsidiaritätsprinzip verlangen, die im Regelfall innerhalb von zwei Wochen nach Einlangen des Verlangens vorzulegen ist.“
  * Art 23g Abs 3 Satz 1: „Der Bundesrat hat die Landtage unverzüglich über alle Entwürfe gemäß Abs. 1 zu unterrichten und ihnen Gelegenheit zur Stellungnahme zu geben.“
  * Art 23g Abs 3 Satz 2: „Bei Beschlussfassung einer begründeten Stellungnahme gemäß Abs. 1 hat der Bundesrat die Stellungnahmen der Landtage zu erwägen und die Landtage über solche Beschlüsse zu unterrichten.“
* **Art. 23h B-VG:**
  * Art 23h Abs 1: „Der Nationalrat und der Bundesrat können beschließen, dass gegen einen Gesetzgebungsakt im Rahmen der Europäischen Union beim Gerichtshof der Europäischen Union Klage wegen Verstoßes gegen das Subsidiaritätsprinzip erhoben wird.“
  * Art 23h Abs 2: „Das Bundeskanzleramt übermittelt die Klage im Namen des Nationalrates oder des Bundesrates unverzüglich an den Gerichtshof der Europäischen Union.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 23b, 23c, 23d, 23e, 23f, 23g und 23h (je 0 Treffer unter „B-VG Art23b“ bis „B-VG Art23h“; das heißt nur: unter diesen Normen ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 23e Abs 3 Satz 3 sagt, dass eine Abweichung „jedenfalls nur zulässig“ ist, wenn der Nationalrat nicht widerspricht. Ob das zu den zwingenden Gründen des Satzes 1 hinzukommt oder an ihre Stelle tritt, sagt der Text nicht; das Modell liest es als zusätzliche Bedingung. Ein Widerspruch sperrt die Abweichung in beiden Lesarten (`EUMitwirkung.widerspruch_sperrt_immer`).
* Art 23e Abs 3 Satz 2 verlangt die neuerliche Befassung des Nationalrates, „wenn“ der Minister abweichen will; ob die Abweichung ohne sie unzulässig ist, sagt der Text nicht. Das Modell führt sie als Pflicht (`EUMitwirkung.neuBefassen`), nicht als Voraussetzung. Bericht und Mitteilung der Gründe nach der Abstimmung (Satz 4, Abs 4 Satz 3) sind getrennt modelliert (`EUMitwirkung.berichtspflicht`, `EUMitwirkung.abweichungsgruendeMitteilen`).
* Art 23g Abs 2 sagt „im Regelfall“; was Ausnahmefälle sind und welche Frist dann gilt, sagt der Text nicht (`offen`).
* Art 23c Abs 4 Satz 2: Die Gesamtzahl der Mitglieder des Ausschusses der Regionen steht nicht im B-VG; sie ist Eingabe.
* Art 23b Abs 2 Satz 2 verlangt, die Bezüge „entsprechend den tatsächlich erbrachten Leistungen“ zu bemessen; das Modell prüft nur die Obergrenze.

## Befunde

* **Bezüge im Europäischen Parlament (`hoechstbezug`, `bezugZulaessig`, `universitaetslehrer_ein_viertel`, `viertel_beispiele`, `sonst_entfaellt_der_bezug`):** Öffentlich Bedienstete beziehen nichts, Universitätslehrer, die die Lehre fortsetzen, höchstens 25 %; die Grenze ist beidseitig geprüft.
* **Unvereinbarkeit (`unvereinbarMitEuropaparlament`, `ep_wie_nationalrat`):** Dieselbe Regel wie beim Nationalrat, für Zugehörigkeit und frühere Zugehörigkeit.
* **Vorschläge (`schritte`, `schritte_tabelle`, `bundesrat_immer`, `vorschlaegeAdr`, `adr_aufteilung`):** Welche Einrichtung welche Schritte braucht; ein Mitglied je Land beim Ausschuss der Regionen.
* **Länder und Gemeinden (`unterrichtungDerLaender`, `unterrichtungDerGemeinden`, `abweichungVonLaenderstellungnahme`, `gruendeMitteilen`, `uebertragungAufLandesregierungsmitglied`, `verantwortlichGegenueber`, `zustaendigFuerMassnahmen`, `bundesmassnahmeGilt`, `zustaendigkeitsuebergang`):** Die Bindung an die einheitliche Stellungnahme besteht nur bei Landesgesetzgebung; der Bund wird für die Durchführung nur zuständig, wenn das Land zu spät handelt und der Gerichtshof es feststellt.
* **Nationalrat und Bundesrat (`abweichungVomNationalrat`, `abweichungVomBundesrat`, `nationalrat_zwingende_gruende`, `nationalrat_widerspruch_sperrt`, `bundesrat_faelle`, `ausdruecklicheUnterrichtung`, `unterrichtungUndGelegenheit`, `neuBefassen`, `berichtspflicht`, `abweichungsgruendeMitteilen`, `bericht_nach_abstimmung`):** Abweichung braucht zwingende Gründe, bei Bundesverfassungsrecht zusätzlich keinen Widerspruch; ohne Stellungnahme keine Bindung.
* **Subsidiarität (`regelfristTage`, `aeusserungRechtzeitig`, `regelfrist_grenzen`, `begruendeteStellungnahmeMoeglich`, `klageBeschlussMoeglich`, `subsidiaritaet_faelle`):** 14 Tage im Regelfall, beidseitig geprüft.

**Annahmen:** (1) Alle Merkmale, die Wertungen sind (zwingende integrations- und außenpolitische Gründe, Wirkung auf Bundesgesetze, Widerspruch in angemessener Frist, Verstoß gegen das Subsidiaritätsprinzip), haben keine Voreinstellung; der Aufrufer nennt die Entscheidung. (2) Ob und wann der Nationalrat oder Bundesrat eine Stellungnahme erstattet hat, ist Eingabe; die Zuständigkeit des Hauptausschusses (Art 23k) ist nicht Gegenstand dieses Moduls. (3) Ergebnisse der Form `Option` sind `none`, wenn die Norm den Fall nicht erfasst; das ist kein „nein“.

**Mutationstest:** `unvereinbarMitEuropaparlament` ist die Identität auf der Nationalratsregel (Art 23b Abs 3 verweist ohne Abweichung) und hat keinen gültigen Mutanten; `ep_folgt_jeder_nationalratsregel` und `ep_wie_nationalrat` haben daher keinen brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert art23b/abs1/satz3: Gesetzesvorbehalt („Das Nähere wird durch Gesetz geregelt“) ohne eigenen Inhalt.
* @nicht-modelliert art23d/abs1/satz2: Adressat der Stellungnahmen (das Bundeskanzleramt): Organisationsregel ohne Voraussetzung und Frist.
* @nicht-modelliert art23d/abs1/satz4: Vertretung der Gemeinden durch Städtebund und Gemeindebund (Verweis auf Art 115 Abs 3): Organisationsregel ohne Voraussetzung.
* @nicht-modelliert art23d/abs4: Verweis auf die Vereinbarung zwischen Bund und Ländern nach Art 15a Abs 1 für die näheren Bestimmungen; der Inhalt steht in der Vereinbarung (zur Form siehe `BVG.Vereinbarungen`).
* @nicht-modelliert art23f/abs1: Zuweisung der Zuständigkeiten der nationalen Parlamente aus den Verträgen an Nationalrat und Bundesrat ohne Tatbestand; die Zuständigkeiten selbst stehen in den Verträgen.
* @nicht-modelliert art23f/abs2: Berichtspflicht der Bundesminister zu Beginn jedes Jahres: unbedingte Pflicht ohne Tatbestandsmerkmal und Rechenschritt, die der Text vollständig nennt (anders als Art 23e Abs 1, wo das Vorhaben im Rahmen der Union Voraussetzung ist und modelliert wird).
* @nicht-modelliert art23f/abs3: Gesetzesvorbehalt für weitere Unterrichtungspflichten ohne eigenen Inhalt.
* @nicht-modelliert art23f/abs4: Befugnis von Nationalrat und Bundesrat, Wünsche in Mitteilungen an die Organe der Union auszudrücken, ohne Voraussetzung und Rechtsfolge.
* @nicht-modelliert art23g/abs3: Pflichten des Bundesrates gegenüber den Landtagen (unverzüglich unterrichten, Gelegenheit zur Stellungnahme, Stellungnahmen erwägen, unterrichten) unbedingte Pflichten ohne Tatbestandsmerkmal, Zahl oder Rechenschritt; der Text nennt sie vollständig.
* @nicht-modelliert art23h/abs2: Übermittlung der Klage durch das Bundeskanzleramt „unverzüglich“ im Namen von Nationalrat oder Bundesrat: Organisationsregel ohne Tatbestandsmerkmal und Rechenschritt (die Frist heißt nur „unverzüglich“).
* Die Beschlussmehrheiten im Nationalrat und Bundesrat (Geschäftsordnungen, Art 23k), die Verträge der Union im Einzelnen (Subsidiaritätsprinzip, Fristen der Protokolle), die Haftung des Bundes gegenüber der Union.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 23b bis 23h B-VG: Bezüge im Europäischen Parlament (25 %), Vorschläge für Ernennungen, Mitwirkung der Länder, des Nationalrates und Bundesrates (zwingende Gründe, Widerspruch), Subsidiarität (14 Tage) | `universitaetslehrer_ein_viertel`, `schritte_tabelle`, `laenderstellungnahme_faelle`, `nationalrat_widerspruch_sperrt`, `regelfrist_grenzen`

namespace AustrianLawLean.BVG.EUMitwirkung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.BVG.Kompetenz (Gebietskoerperschaft)

/-! ### Art 23b: Mandat im Europäischen Parlament -/

/-- Das Dienstverhältnis eines öffentlich Bediensteten, der Mitglied des Europäischen Parlaments ist. -/
inductive Dienstverhaeltnis where
  /-- Ein öffentlich Bediensteter (Art 23b Abs 1). -/
  | oeffentlichBediensteter
  /-- Ein Universitätslehrer (Art 23b Abs 2). -/
  | universitaetslehrer
  deriving DecidableEq, Repr

/-- Art 23b Abs 1 Satz 1: Öffentlich Bediensteten ist, wenn sie sich um ein Mandat im Europäischen Parlament bewerben, die für die Bewerbung
    erforderliche freie Zeit zu gewähren (`some true`); sonst sagt Satz 1 nichts (`none`).
    @key art23b/abs1/satz1 -/
def freieZeitPflicht (oeffentlichBediensteter bewirbtSichUmMandat : Bool) : Option Bool :=
  if oeffentlichBediensteter && bewirbtSichUmMandat then some true else none

/-- Art 23b Abs 1 Satz 2 und Abs 2: Der höchste Dienstbezug während der Zugehörigkeit zum Europäischen Parlament. Öffentlich Bedienstete, die zu
    Mitgliedern gewählt wurden, sind unter Entfall der Dienstbezüge außer Dienst zu stellen. Universitätslehrer können Forschung, Lehre und
    Prüfungstätigkeit fortsetzen; ihre Dienstbezüge dürfen 25 % der Bezüge eines Universitätslehrers nicht übersteigen. Die Bemessung nach den
    tatsächlich erbrachten Leistungen ist nicht modelliert.
    @key art23b/abs1/satz2, art23b/abs2 -/
def hoechstbezug (d : Dienstverhaeltnis) (setztLehreFort : Bool) (vollerBezug : Nat) : Nat :=
  match d with
  | .oeffentlichBediensteter => 0
  | .universitaetslehrer => if setztLehreFort then vollerBezug / 4 else 0

/-- Ob der Bezug zulässig ist. -/
def bezugZulaessig (d : Dienstverhaeltnis) (setztLehreFort : Bool) (vollerBezug bezug : Nat) : Bool :=
  decide (bezug ≤ hoechstbezug d setztLehreFort vollerBezug)

/-- Die Grenze von 25 %: Bei einem Universitätslehrer, der die Lehre fortsetzt, ist ein Bezug zulässig, wenn er höchstens ein Viertel des vollen
    Bezuges beträgt (beide Seiten der Grenze, ohne Rundung). -/
theorem universitaetslehrer_ein_viertel (v b : Nat) :
    bezugZulaessig .universitaetslehrer true v b = true ↔ 4 * b ≤ v := by
  simp only [bezugZulaessig, hoechstbezug, ite_true, decide_eq_true_eq]
  omega

/-- Grenzfälle: 25 % genau zulässig, ein Cent mehr nicht. -/
theorem viertel_beispiele :
    bezugZulaessig .universitaetslehrer true 400000 100000 = true ∧ bezugZulaessig .universitaetslehrer true 400000 100001 = false ∧
    bezugZulaessig .universitaetslehrer true 400000 0 = true := by decide

/-- Ohne Fortsetzung der Lehre oder als sonstiger öffentlich Bediensteter entfällt der Dienstbezug ganz (Abs 1 Satz 2). -/
theorem sonst_entfaellt_der_bezug (v b : Nat) :
    bezugZulaessig .oeffentlichBediensteter true v b = decide (b = 0) ∧ bezugZulaessig .universitaetslehrer false v b = decide (b = 0) := by
  simp only [bezugZulaessig, hoechstbezug]
  constructor <;> simp

/-- Der Zeitraum, in dem eine Funktion mit einer Zugehörigkeit zum Nationalrat unvereinbar ist. -/
inductive Zugehoerigkeit where
  /-- Gegenwärtige Zugehörigkeit. -/
  | gegenwaertig
  /-- Frühere (ehemalige) Zugehörigkeit. -/
  | ehemalig
  deriving DecidableEq, Repr

/-- Art 23b Abs 3: Soweit das B-VG die Unvereinbarkeit von Funktionen mit der Zugehörigkeit oder der ehemaligen Zugehörigkeit zum Nationalrat
    vorsieht (`nrRegel`), sind diese Funktionen auch mit der Zugehörigkeit oder der ehemaligen Zugehörigkeit zum Europäischen Parlament
    unvereinbar.
    @key art23b/abs3 -/
def unvereinbarMitEuropaparlament (nrRegel : Zugehoerigkeit → Bool) (z : Zugehoerigkeit) : Bool := nrRegel z

/-- Die Regel gilt für jede Regel des Nationalrates unverändert (Art 23b Abs 3 verweist ohne Abweichung). Die Definition ist die Identität auf der
    Regel; der Mutationstest findet daher keinen gültigen Mutanten. -/
theorem ep_folgt_jeder_nationalratsregel (r : Zugehoerigkeit → Bool) (z : Zugehoerigkeit) : unvereinbarMitEuropaparlament r z = r z := rfl

/-- Ein Beispiel einer Regel des Nationalrates: nur bei gegenwärtiger Zugehörigkeit unvereinbar; für das Europäische Parlament gilt dasselbe, auch
    bei ehemaliger Zugehörigkeit (keine Unvereinbarkeit). -/
theorem ep_wie_nationalrat :
    unvereinbarMitEuropaparlament (fun z => decide (z = .gegenwaertig)) .gegenwaertig = true ∧
    unvereinbarMitEuropaparlament (fun z => decide (z = .gegenwaertig)) .ehemalig = false := by decide

/-! ### Art 23c: Vorschläge für die Ernennung von Mitgliedern -/

/-- Die Einrichtungen der Europäischen Union, für die die Bundesregierung Vorschläge erstellt. -/
inductive Gremium where
  /-- Die Europäische Kommission. -/
  | kommission
  /-- Der Gerichtshof der Europäischen Union. -/
  | gerichtshof
  /-- Der Rechnungshof (der Union). -/
  | rechnungshof
  /-- Der Wirtschafts- und Sozialausschuss. -/
  | wirtschaftsUndSozialausschuss
  /-- Der Ausschuss der Regionen. -/
  | ausschussDerRegionen
  /-- Der Verwaltungsrat der Europäischen Investitionsbank. -/
  | investitionsbank
  deriving DecidableEq, Repr

/-- Die Schritte der Vorschlagserstellung. -/
structure Schritte where
  /-- Die Bundesregierung erstellt den Vorschlag (Abs 1). -/
  vorschlagDerBundesregierung : Bool
  /-- Vorab-Mitteilung an Nationalrat und Bundespräsidenten, wen sie vorzuschlagen beabsichtigt (Abs 2 Satz 1). -/
  mitteilungVorabAnNationalratUndBundespraesident : Bool
  /-- Einvernehmen mit dem Hauptausschuss des Nationalrates (Abs 2 Satz 2). -/
  einvernehmenMitHauptausschuss : Bool
  /-- Vorschläge der gesetzlichen und sonstigen beruflichen Vertretungen einholen (Abs 3). -/
  vorschlaegeDerVertretungenEinholen : Bool
  /-- Vorschläge der Länder, des Gemeindebundes und des Städtebundes (Abs 4). -/
  vorschlaegeDerLaenderUndBundeUnterlagen : Bool
  /-- Nachträgliche Mitteilung an den Nationalrat (Abs 5, nach Abs 3 und 4). -/
  mitteilungAnNationalrat : Bool
  /-- Nachträgliche Mitteilung an den Bundesrat (Abs 5, nach Abs 2, 3 und 4). -/
  mitteilungAnBundesrat : Bool
  deriving DecidableEq, Repr

/-- Art 23c Abs 1 bis 5: Was bei der Erstellung der österreichischen Vorschläge für welche Einrichtung geschieht.
    @key art23c/abs1, art23c/abs2, art23c/abs3, art23c/abs4/satz1, art23c/abs5 -/
def schritte : Gremium → Schritte
  | .kommission | .gerichtshof | .rechnungshof | .investitionsbank => ⟨true, true, true, false, false, false, true⟩
  | .wirtschaftsUndSozialausschuss => ⟨true, false, false, true, false, true, true⟩
  | .ausschussDerRegionen => ⟨true, false, false, false, true, true, true⟩

/-- Die vier Einrichtungen des Abs 2 brauchen die Vorab-Mitteilung und das Einvernehmen, der Wirtschafts- und Sozialausschuss die Vorschläge der
    Vertretungen, der Ausschuss der Regionen die der Länder und Bünde; der Bundesrat wird in allen Fällen unterrichtet, der Nationalrat nur
    bei Abs 3 und 4. -/
theorem schritte_tabelle :
    schritte .kommission = ⟨true, true, true, false, false, false, true⟩ ∧
    schritte .gerichtshof = ⟨true, true, true, false, false, false, true⟩ ∧
    schritte .rechnungshof = ⟨true, true, true, false, false, false, true⟩ ∧
    schritte .investitionsbank = ⟨true, true, true, false, false, false, true⟩ ∧
    schritte .wirtschaftsUndSozialausschuss = ⟨true, false, false, true, false, true, true⟩ ∧
    schritte .ausschussDerRegionen = ⟨true, false, false, false, true, true, true⟩ := by decide

/-- Der Bundesrat wird bei jeder Einrichtung unterrichtet, die Bundesregierung schlägt immer vor. -/
theorem bundesrat_immer (g : Gremium) :
    (schritte g).mitteilungAnBundesrat = true ∧ (schritte g).vorschlagDerBundesregierung = true := by
  cases g <;> exact ⟨rfl, rfl⟩

/-- Die neun Länder. -/
def alleLaender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Jedes Land kommt in der Liste vor. -/
theorem alle_laender_vollstaendig (l : Bundesland) : l ∈ alleLaender := by
  cases l <;> decide

/-- Art 23c Abs 4 Satz 2: Jedes Land schlägt ein Mitglied vor, die sonstigen Mitglieder schlagen der Gemeindebund und der Städtebund gemeinsam
    vor. Bei `gesamt` Mitgliedern sind das (Länder, Gemeinde- und Städtebund); hat der Ausschuss weniger Mitglieder als Länder, ist die Frage
    nicht beantwortet (`none`). Die Gesamtzahl steht nicht im B-VG.
    @key art23c/abs4/satz2 -/
def vorschlaegeAdr (gesamt : Nat) : Option (Nat × Nat) :=
  if alleLaender.length ≤ gesamt then some (alleLaender.length, gesamt - alleLaender.length) else none

/-- Bei zwölf Mitgliedern (Beispiel): neun der Länder, drei von Gemeinde- und Städtebund; genau neun: keines von diesen; acht: offen. -/
theorem adr_aufteilung :
    vorschlaegeAdr 12 = some (9, 3) ∧ vorschlaegeAdr 9 = some (9, 0) ∧ vorschlaegeAdr 8 = none := by decide

/-! ### Art 23d: Mitwirkung der Länder und Gemeinden -/

/-- Art 23d Abs 1 Satz 1: Der Bund hat die Länder über alle Vorhaben im Rahmen der Europäischen Union zu unterrichten, die ihren selbständigen
    Wirkungsbereich berühren oder sonst für sie von Interesse sein könnten (eine der beiden Wertungen genügt).
    @key art23d/abs1/satz1 -/
def unterrichtungDerLaender (beruehrtWirkungsbereich vonInteresse : Wertung) : Wertung := oder beruehrtWirkungsbereich vonInteresse

/-- Art 23d Abs 1 Satz 3: Gleiches gilt für die Gemeinden, soweit der eigene Wirkungsbereich oder sonstige wichtige Interessen der Gemeinden
    berührt werden.
    @key art23d/abs1/satz3 -/
def unterrichtungDerGemeinden (beruehrtEigenerWirkungsbereich sonstigeWichtigeInteressen : Wertung) : Wertung :=
  oder beruehrtEigenerWirkungsbereich sonstigeWichtigeInteressen

/-- Die Unterrichtung der Länder und der Gemeinden: eine bejahte Wertung genügt, eine offene lässt es offen, nur zwei verneinte schließen sie aus. -/
theorem unterrichtung_faelle :
    unterrichtungDerLaender ja offen = ja ∧ unterrichtungDerLaender offen nein = offen ∧ unterrichtungDerLaender nein nein = nein ∧
    unterrichtungDerGemeinden nein ja = ja ∧ unterrichtungDerGemeinden offen offen = offen ∧
    unterrichtungDerGemeinden nein nein = nein := by decide

/-- Art 23d Abs 2 Satz 1 und Abs 3 Satz 2: Haben die Länder eine einheitliche Stellungnahme zu einem Vorhaben erstattet, das Angelegenheiten betrifft, in
    denen die Gesetzgebung Landessache ist, darf der Bund bei Verhandlungen und Abstimmungen nur aus zwingenden integrations- und
    außenpolitischen Gründen von ihr abweichen. `none`: Abs 2 bindet nicht (keine einheitliche Stellungnahme oder keine Landesgesetzgebung).
    `some w`: ob die Abweichung zulässig ist. Für das von den Ländern namhaft gemachte Mitglied der Landesregierung gilt Abs 2 ebenso.
    @key art23d/abs2/satz1, art23d/abs3/satz2 -/
def abweichungVonLaenderstellungnahme (einheitlicheStellungnahme betrifftLandesgesetzgebung : Bool) (zwingendeGruende : Wertung) :
    Option Wertung :=
  if einheitlicheStellungnahme && betrifftLandesgesetzgebung then some zwingendeGruende else none

/-- Art 23d Abs 2 Satz 2: Der Bund hat den Ländern die Gründe unverzüglich mitzuteilen, wenn er abgewichen ist (`some true`); sonst keine Pflicht
    (`none`).
    @key art23d/abs2/satz2 -/
def gruendeMitteilen (abgewichen : Bool) : Option Bool := if abgewichen then some true else none

/-- Ohne einheitliche Stellungnahme oder ohne Landesgesetzgebung bindet Abs 2 nicht; sonst entscheiden die zwingenden Gründe. -/
theorem laenderstellungnahme_faelle :
    abweichungVonLaenderstellungnahme true true ja = some ja ∧ abweichungVonLaenderstellungnahme true true nein = some nein ∧
    abweichungVonLaenderstellungnahme true true offen = some offen ∧ abweichungVonLaenderstellungnahme false true ja = none ∧
    abweichungVonLaenderstellungnahme true false ja = none := by decide

/-- Die Gründe sind nur nach einer Abweichung mitzuteilen. -/
theorem gruende_nur_nach_abweichung : gruendeMitteilen true = some true ∧ gruendeMitteilen false = none := ⟨rfl, rfl⟩

/-- Art 23d Abs 3 Satz 1: Betrifft ein Vorhaben auch Angelegenheiten, in denen die Gesetzgebung Landessache ist, kann die Bundesregierung die Befugnis,
    an den Tagungen des Rates teilzunehmen, zu verhandeln und die Stimme abzugeben, einem von den Ländern namhaft gemachten Mitglied einer
    Landesregierung übertragen (`some true`: die Übertragung ist möglich; sonst trägt Abs 3 sie nicht, `none`).
    @key art23d/abs3/satz1 -/
def uebertragungAufLandesregierungsmitglied (betrifftLandesgesetzgebung namhaftGemachtVonDenLaendern : Bool) : Option Bool :=
  if betrifftLandesgesetzgebung && namhaftGemachtVonDenLaendern then some true else none

/-- Die Angelegenheit, in der der Vertreter der Länder tätig wird. -/
inductive Angelegenheit where
  /-- Eine Angelegenheit der Bundesgesetzgebung. -/
  | bundesgesetzgebung
  /-- Eine Angelegenheit der Landesgesetzgebung. -/
  | landesgesetzgebung
  deriving DecidableEq, Repr

/-- Gegenüber wem der Vertreter der Länder verantwortlich ist. -/
inductive Verantwortung where
  /-- Dem Nationalrat. -/
  | nationalrat
  /-- Den Landtagen gemäß Art 142. -/
  | landtage
  deriving DecidableEq, Repr

/-- Art 23d Abs 3 Satz 3: Der Vertreter der Länder ist in Angelegenheiten der Bundesgesetzgebung dem Nationalrat, in Angelegenheiten der Landesgesetzgebung
    den Landtagen gemäß Art 142 verantwortlich.
    @key art23d/abs3/satz3 -/
def verantwortlichGegenueber : Angelegenheit → Verantwortung
  | .bundesgesetzgebung => .nationalrat
  | .landesgesetzgebung => .landtage

/-- Die Übertragung braucht beides; die Verantwortung folgt der Gesetzgebung. -/
theorem uebertragung_und_verantwortung :
    uebertragungAufLandesregierungsmitglied true true = some true ∧ uebertragungAufLandesregierungsmitglied true false = none ∧
    uebertragungAufLandesregierungsmitglied false true = none ∧
    verantwortlichGegenueber .bundesgesetzgebung = .nationalrat ∧ verantwortlichGegenueber .landesgesetzgebung = .landtage := by decide

/-- Art 23d Abs 5 Satz 1: Die Länder sind verpflichtet, Maßnahmen zur Durchführung von Rechtsakten im Rahmen der Europäischen Union zu treffen, die in ihrem
    selbständigen Wirkungsbereich erforderlich werden. Kommt ein Land der Verpflichtung nicht rechtzeitig nach und wird dies vom Gerichtshof
    der Europäischen Union gegenüber Österreich festgestellt, geht die Zuständigkeit zu solchen Maßnahmen auf den Bund über.
    @key art23d/abs5/satz1 -/
def zustaendigFuerMassnahmen (nichtRechtzeitig vomGerichtshofFestgestellt : Bool) : Gebietskoerperschaft :=
  if nichtRechtzeitig && vomGerichtshofFestgestellt then .bund else .land

/-- Art 23d Abs 5 Satz 2: Eine vom Bund getroffene Maßnahme tritt außer Kraft, sobald das Land die erforderlichen Maßnahmen getroffen hat.
    @key art23d/abs5/satz2 -/
def bundesmassnahmeGilt (zustaendigkeitAmBund landHatMassnahmenGetroffen : Bool) : Bool :=
  zustaendigkeitAmBund && !landHatMassnahmenGetroffen

/-- Der Bund wird nur zuständig, wenn das Land zu spät handelt und der Gerichtshof das feststellt (alle Fälle); die Maßnahme des Bundes endet mit der
    des Landes. -/
theorem zustaendigkeitsuebergang :
    zustaendigFuerMassnahmen true true = .bund ∧ zustaendigFuerMassnahmen true false = .land ∧
    zustaendigFuerMassnahmen false true = .land ∧ zustaendigFuerMassnahmen false false = .land ∧
    bundesmassnahmeGilt true false = true ∧ bundesmassnahmeGilt true true = false ∧ bundesmassnahmeGilt false false = false := by decide

/-! ### Art 23e: Mitwirkung des Nationalrates und des Bundesrates -/

/-- Beschlüsse, über die Nationalrat und Bundesrat unterrichtet werden. -/
inductive Beschlussart where
  /-- Übergang von der Einstimmigkeit zur qualifizierten Mehrheit (Abs 2 Z 1). -/
  | uebergangZurQualifiziertenMehrheit
  /-- Übergang von einem besonderen Gesetzgebungsverfahren zum ordentlichen Gesetzgebungsverfahren (Abs 2 Z 2). -/
  | uebergangZumOrdentlichenVerfahren
  /-- Jeder andere Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 23e Abs 2: Über einen bevorstehenden Beschluss des Europäischen Rates oder des Rates, der einen der beiden Übergänge betrifft, ist ausdrücklich
    und so rechtzeitig zu unterrichten, dass Nationalrat und Bundesrat ihre Zuständigkeiten wahrnehmen können (`some true`); für andere Beschlüsse
    verlangt Abs 2 das nicht (`none`; es bleibt bei der allgemeinen Unterrichtung).
    @key art23e/abs2 -/
def ausdruecklicheUnterrichtung : Beschlussart → Option Bool
  | .uebergangZurQualifiziertenMehrheit => some true
  | .uebergangZumOrdentlichenVerfahren => some true
  | .sonstiger => none

/-- Beide Übergänge verlangen die ausdrückliche Unterrichtung, andere Beschlüsse nicht. -/
theorem unterrichtung_beschluesse :
    ausdruecklicheUnterrichtung .uebergangZurQualifiziertenMehrheit = some true ∧
    ausdruecklicheUnterrichtung .uebergangZumOrdentlichenVerfahren = some true ∧ ausdruecklicheUnterrichtung .sonstiger = none := by decide

/-- Art 23e Abs 3 Satz 1 und 3: Ob der zuständige Bundesminister von einer Stellungnahme des Nationalrates abweichen darf, ohne dass Abs 3
    entgegensteht (`ja`: steht nicht entgegen; `nein`: steht entgegen). Hat der Nationalrat keine Stellungnahme erstattet, bindet Abs 3 nicht
    (`ja`). Wirkt der Rechtsakt auf Bundesgesetze, braucht die Abweichung zwingende integrations- und außenpolitische Gründe (Satz 1). Erfordert
    er bundesverfassungsgesetzliche Bestimmungen, darf der Nationalrat innerhalb angemessener Frist nicht widersprochen haben (Satz 3, als
    zusätzliche Bedingung gelesen).
    @key art23e/abs3/satz1, art23e/abs3/satz3 -/
def abweichungVomNationalrat (stellungnahmeErstattet : Bool)
    (wirktAufBundesgesetze verlangtBundesverfassungsrecht zwingendeGruende nationalratWidersprichtInAngemessenerFrist : Wertung) : Wertung :=
  if stellungnahmeErstattet = false then ja
  else und (oder (nicht wirktAufBundesgesetze) zwingendeGruende)
        (oder (nicht verlangtBundesverfassungsrecht) (nicht nationalratWidersprichtInAngemessenerFrist))

/-- Art 23e Abs 4 Satz 1 und 2: Dasselbe für den Bundesrat, wenn der Rechtsakt Bundesverfassungsrecht erfordern würde, das die Zuständigkeit der Länder
    nach Art 44 Abs 2 einschränkt: zwingende Gründe (Satz 1) und kein Widerspruch des Bundesrates innerhalb angemessener Frist (Satz 2).
    @key art23e/abs4/satz1, art23e/abs4/satz2 -/
def abweichungVomBundesrat (stellungnahmeErstattet : Bool)
    (schraenktLaenderzustaendigkeitEin zwingendeGruende bundesratWidersprichtInAngemessenerFrist : Wertung) : Wertung :=
  if stellungnahmeErstattet = false then ja
  else oder (nicht schraenktLaenderzustaendigkeitEin) (und zwingendeGruende (nicht bundesratWidersprichtInAngemessenerFrist))

/-- Art 23e Abs 3 Satz 2: Beabsichtigt der zuständige Bundesminister, von der Stellungnahme des Nationalrates abzuweichen, hat er den Nationalrat
    neuerlich zu befassen (`some true`); sonst sagt Satz 2 nichts (`none`).
    @key art23e/abs3/satz2 -/
def neuBefassen (willAbweichen : Bool) : Option Bool := if willAbweichen then some true else none

/-- Art 23e Abs 3 Satz 4 (Nationalrat) und Abs 4 Satz 3 (Bundesrat), erster Teil: Nach der Abstimmung in der Europäischen Union ist dem Nationalrat
    beziehungsweise dem Bundesrat, der eine Stellungnahme erstattet hat, unverzüglich Bericht zu erstatten (`some true`). Ohne Abstimmung sagt der Text nichts (`none`).
    @key art23e/abs3/satz4, art23e/abs4/satz3 -/
def berichtspflicht (abgestimmtInDerUnion : Bool) : Option Bool := if abgestimmtInDerUnion then some true else none

/-- Art 23e Abs 3 Satz 4 und Abs 4 Satz 3, zweiter Teil: Die Gründe der Abweichung sind „gegebenenfalls“ mitzuteilen, nämlich nur nach einer Abweichung
    (`some true`); ohne Abstimmung oder ohne Abweichung nichts (`none`).
    @key art23e/abs3/satz4, art23e/abs4/satz3 -/
def abweichungsgruendeMitteilen (abgestimmtInDerUnion abgewichen : Bool) : Option Bool :=
  if abgestimmtInDerUnion && abgewichen then some true else none

/-- Die Berichtspflicht entsteht erst mit der Abstimmung; die Gründe nur bei Abweichung (alle Kombinationen). -/
theorem bericht_nach_abstimmung :
    berichtspflicht true = some true ∧ berichtspflicht false = none ∧
    abweichungsgruendeMitteilen true true = some true ∧ abweichungsgruendeMitteilen true false = none ∧
    abweichungsgruendeMitteilen false true = none := by decide

/-- Art 23e Abs 1: Der zuständige Bundesminister hat Nationalrat und Bundesrat über alle Vorhaben im Rahmen der Europäischen Union unverzüglich zu
    unterrichten und ihnen Gelegenheit zur Stellungnahme zu geben (`some true`); für anderes sagt Abs 1 nichts (`none`). Das ist die Voraussetzung der
    Stellungnahmen, an die Abs 3 und 4 anknüpfen.
    @key art23e/abs1 -/
def unterrichtungUndGelegenheit (vorhabenImRahmenDerUnion : Bool) : Option Bool :=
  if vorhabenImRahmenDerUnion then some true else none

/-- Bei jedem Vorhaben im Rahmen der Union besteht die Pflicht, sonst nicht. -/
theorem unterrichtung_vorhaben :
    unterrichtungUndGelegenheit true = some true ∧ unterrichtungUndGelegenheit false = none := ⟨rfl, rfl⟩

/-- Keine Stellungnahme: keine Bindung. -/
theorem ohne_stellungnahme_abweichung_zulaessig (a b c d : Wertung) :
    abweichungVomNationalrat false a b c d = ja ∧ abweichungVomBundesrat false a b c = ja := ⟨rfl, rfl⟩

/-- Nationalrat, Satz 1: Wirkt der Rechtsakt auf Bundesgesetze, braucht die Abweichung zwingende Gründe; wirkt er nicht, bindet Satz 1 nicht. -/
theorem nationalrat_zwingende_gruende :
    abweichungVomNationalrat true ja nein ja nein = ja ∧ abweichungVomNationalrat true ja nein nein nein = nein ∧
    abweichungVomNationalrat true ja nein offen nein = offen ∧ abweichungVomNationalrat true nein nein nein nein = ja := by decide

/-- Nationalrat, Satz 3: Ein Widerspruch innerhalb angemessener Frist sperrt die Abweichung, auch bei zwingenden Gründen; ohne Widerspruch bleibt es
    bei Satz 1. Ein offener Widerspruch lässt das Ergebnis offen, solange die Gründe feststehen. -/
theorem nationalrat_widerspruch_sperrt :
    abweichungVomNationalrat true ja ja ja ja = nein ∧ abweichungVomNationalrat true ja ja ja nein = ja ∧
    abweichungVomNationalrat true ja ja ja offen = offen ∧ abweichungVomNationalrat true ja ja nein offen = nein ∧
    abweichungVomNationalrat true ja nein ja ja = ja := by decide

/-- Ein Widerspruch des Nationalrates sperrt die Abweichung bei Bundesverfassungsrecht in jeder Lesart des Satzes 3. -/
theorem widerspruch_sperrt_immer (w g : Wertung) :
    abweichungVomNationalrat true w ja g ja = nein := by
  cases w <;> cases g <;> rfl

/-- Bundesrat: nur bei einer Einschränkung der Länderzuständigkeit gebunden; dann zwingende Gründe und kein Widerspruch (Satz 1 und 2). -/
theorem bundesrat_faelle :
    abweichungVomBundesrat true nein nein ja = ja ∧ abweichungVomBundesrat true ja ja nein = ja ∧
    abweichungVomBundesrat true ja ja ja = nein ∧ abweichungVomBundesrat true ja nein nein = nein ∧
    abweichungVomBundesrat true ja offen nein = offen ∧ abweichungVomBundesrat true ja ja offen = offen := by decide

/-- Die neuerliche Befassung nur bei beabsichtigter Abweichung. -/
theorem neu_befassen_faelle : neuBefassen true = some true ∧ neuBefassen false = none := ⟨rfl, rfl⟩

/-! ### Art 23g: Subsidiarität -/

/-- Art 23g Abs 2: Die Äußerung zur Vereinbarkeit mit dem Subsidiaritätsprinzip ist im Regelfall innerhalb von zwei Wochen (14 Tage) nach Einlangen des
    Verlangens vorzulegen.
    @key art23g/abs2 -/
def regelfristTage : Nat := 14

/-- Ob die Äußerung rechtzeitig ist: bis zum 14. Tag `ja`; danach `nein`, wenn der Regelfall vorliegt, `offen`, wenn ein Ausnahmefall vorliegt oder
    das offen ist (der Text nennt keine andere Frist).
    @key art23g/abs2 -/
def aeusserungRechtzeitig (tageSeitVerlangen : Nat) (regelfall : Wertung) : Wertung :=
  if tageSeitVerlangen ≤ regelfristTage then ja
  else match regelfall with
    | ja => nein
    | nein => offen
    | offen => offen

/-- Grenzfälle der Regelfrist: der 14. Tag ist rechtzeitig, der 15. im Regelfall nicht, im Ausnahmefall offen. -/
theorem regelfrist_grenzen :
    aeusserungRechtzeitig 14 ja = ja ∧ aeusserungRechtzeitig 15 ja = nein ∧ aeusserungRechtzeitig 15 nein = offen ∧
    aeusserungRechtzeitig 15 offen = offen ∧ aeusserungRechtzeitig 0 offen = ja ∧ aeusserungRechtzeitig 14 nein = ja := by decide

/-- Art 23g Abs 1: Der Nationalrat und der Bundesrat können zu einem Entwurf eines Gesetzgebungsakts in einer begründeten Stellungnahme darlegen, weshalb der
    Entwurf nicht mit dem Subsidiaritätsprinzip vereinbar ist: Möglich ist das nur zu einem Entwurf eines Gesetzgebungsakts; die Unvereinbarkeit
    ist eine Wertung.
    @key art23g/abs1 -/
def begruendeteStellungnahmeMoeglich (entwurfEinesGesetzgebungsakts : Bool) (unvereinbarMitSubsidiaritaet : Wertung) : Wertung :=
  if entwurfEinesGesetzgebungsakts = false then nein else unvereinbarMitSubsidiaritaet

/-- Art 23h Abs 1: Der Nationalrat und der Bundesrat können beschließen, dass gegen einen Gesetzgebungsakt im Rahmen der Europäischen Union beim Gerichtshof
    Klage wegen Verstoßes gegen das Subsidiaritätsprinzip erhoben wird: Voraussetzung sind ein Gesetzgebungsakt und der Verstoß (Wertung).
    @key art23h/abs1 -/
def klageBeschlussMoeglich (gesetzgebungsakt : Bool) (verstossGegenSubsidiaritaet : Wertung) : Wertung :=
  if gesetzgebungsakt = false then nein else verstossGegenSubsidiaritaet

/-- Stellungnahme und Klage gibt es nur gegen Entwürfe und Gesetzgebungsakte; ein feststehender Mangel schlägt die offene Wertung. -/
theorem subsidiaritaet_faelle :
    begruendeteStellungnahmeMoeglich false offen = nein ∧ begruendeteStellungnahmeMoeglich true offen = offen ∧
    begruendeteStellungnahmeMoeglich true ja = ja ∧ begruendeteStellungnahmeMoeglich true nein = nein ∧
    klageBeschlussMoeglich false ja = nein ∧ klageBeschlussMoeglich true offen = offen ∧
    klageBeschlussMoeglich true ja = ja ∧ klageBeschlussMoeglich true nein = nein := by decide

/-- Art 23b Abs 1 Satz 1: Die freie Zeit gebührt nur öffentlich Bediensteten, die sich bewerben (alle vier Kombinationen). -/
theorem freie_zeit_faelle :
    freieZeitPflicht true true = some true ∧ freieZeitPflicht true false = none ∧
    freieZeitPflicht false true = none ∧ freieZeitPflicht false false = none := by decide

end AustrianLawLean.BVG.EUMitwirkung
